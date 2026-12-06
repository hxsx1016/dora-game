/**
 * 《向西守望》Web 与 Android 共享三模热切驱动底座（键鼠 + 触屏 + 手柄 + 横竖屏自适应）。
 *
 * 设计要点：
 * - Minecraft 基岩版式 Last-Active-Wins 仲裁：三源共享单调事件序号，任意合法触发即时切入对应模式；
 * - 彻底隔离鼠标与触屏：auto 模式下严禁鼠标操作虚拟触控浮层，三模 KbmPoller 仅认原生 fromMouse/onMouseMove；
 * - 切模瞬间同帧清场并重同步 TouchControls（零 1 帧闪烁/滞后），横竖屏在键鼠/手柄态均隐藏虚拟摇杆与按钮；
 * - 键鼠模式同步补齐桌面级打磨：0.65s 长按 R 防误触重试、crouchToggle 蹲伏切换、右键取消投瓶与开换弹盘。
 *
 * 注意：Windows 纯键鼠发行包不引入、不打包本模块。
 */

import { App, Node, Vec2 } from "Dora";
import { AimTargetCandidate, collectAimTargets, projectMuzzle } from "Script/watch/input/aim_assist";
import { GamepadFrameContext, GamepadRawState, GamepadRouter } from "Script/watch/input/gamepad_core";
import { KbmPoller } from "Script/watch/input/kbm_core";
import { TouchRouter } from "Script/watch/input/touch_core";
import { TouchControls } from "Script/watch/input/touch_hud_landscape";
import { PORTRAIT_TOUCH_DELEGATE } from "Script/watch/input/touch_hud_portrait";
import { KbmAssistState, arbitrateInputMode } from "Script/watch/input/tri_mode_arbiter";
import { isCutsceneBlockingPlay } from "Script/watch/fe/ui/play_prompts";
import {
    DEADZONE_STEPS,
    TOUCH_OPACITY_STEPS,
    TOUCH_SCALE_STEPS,
    applyVolumeSetting,
    aspectModeLabelOf,
    deadzoneLabelOf,
    inputModeLabelOf,
    layoutLabelOf,
    modeLockLabelOf,
    modePrefLabelOf,
    nextStepValue,
    opacityLabelOf,
    saveControlSettings,
    scaleLabelOf,
    volumeSettingText,
} from "Script/watch/controls_config";
import type { Input } from "Script/watch/input";
import {
    ControlSettings,
    ControlsGuidePage,
    GamepadLayout,
    InputMode,
    KeyActionId,
    SettingsRowDef,
    StageViewport,
    TargetAttachHooks,
    TargetFrameSync,
    TargetInputDriver,
} from "Script/watch/target_types";

const TRI_SUPPORTED_MODES: readonly InputMode[] = ["kbm", "touch", "gamepad"];

export interface TriModeDriverConfig {
    defaultMode: InputMode;
    showWebTopPills: boolean;
    canToggleFullscreen: boolean;
}

export const TRI_MODE_SETTINGS_ROWS_ANDROID: SettingsRowDef[] = [
    { id: "modeLock", title: "锁定操作模式" },
    { id: "modeSelect", title: "操作模式" },
    { id: "aimAssist", title: "瞄准磁吸" },
    { id: "gpLayout", title: "手柄确认键" },
    { id: "crouchMode", title: "蹲伏方式" },
    { id: "deadzone", title: "摇杆死区" },
    { id: "touchOpacity", title: "触控按键透度" },
    { id: "touchScale", title: "触控按键大小" },
    { id: "haptics", title: "触觉震动反馈" },
    { id: "masterVol", title: "主音量" },
    { id: "bgmVol", title: "音乐音量" },
    { id: "sfxVol", title: "音效与环境" },
    { id: "voiceVol", title: "人声音量" },
    { id: "aspectMode", title: "画面比例" },
    { id: "assistHints", title: "游戏辅助" },
    { id: "back", title: "返回暂歇菜单" },
];

export const TRI_MODE_SETTINGS_ROWS_WEB: SettingsRowDef[] = [
    { id: "modeLock", title: "锁定操作模式" },
    { id: "modeSelect", title: "操作模式" },
    { id: "aimAssist", title: "瞄准磁吸" },
    { id: "gpLayout", title: "手柄确认键" },
    { id: "crouchMode", title: "蹲伏方式" },
    { id: "deadzone", title: "摇杆死区" },
    { id: "touchOpacity", title: "触控按键透度" },
    { id: "touchScale", title: "触控按键大小" },
    { id: "haptics", title: "触觉震动反馈" },
    { id: "masterVol", title: "主音量" },
    { id: "bgmVol", title: "音乐音量" },
    { id: "sfxVol", title: "音效与环境" },
    { id: "voiceVol", title: "人声音量" },
    { id: "aspectMode", title: "画面比例" },
    { id: "fullscreen", title: "显示模式" },
    { id: "assistHints", title: "游戏辅助" },
    { id: "back", title: "返回暂歇菜单" },
];

export const TRI_GUIDE_KBM: ControlsGuidePage = {
    subtitle: "键鼠操作说明 · 键鼠 / 触屏 / 手柄实时热切",
    soldierRows: [
        ["WASD / 方向键", "左右、前后纵深自由移动"],
        ["鼠标 + 左键 / Q·右键", "瞄准发射火铳 · Q/右键开换弹盘"],
        ["按住 SHIFT / SPACE", "贴靠掩体挡弹 · 平地翻滚或翻越"],
        ["E / 1·2·3 / 点提示", "交互推车工台 · 数字键或点击选本领"],
        ["拖线 / 方向+回车", "慢时 3×3 换弹盘 · 右键/退格重画"],
        ["ESC / 长按R / V / T", "暂歇 · 重试检查点 · 札记 · 切神器"],
    ],
    childRows: [
        ["WASD / 方向键", "前后左右纵深潜行"],
        ["按住 SHIFT", "轻步慢走（压低脚步声）"],
        ["C / CTRL", "蹲伏隐蔽 · 穿低拱与桌底（可改切换）"],
        ["SPACE", "跳跃攀上石阶与矮台"],
        ["E / 点世界提示", "拾瓶 / 敲塔门 / 按住+D 拉车"],
        ["F / 左键 按住→松开", "瞄准砖地/铁盆投瓶 · 右键取消"],
    ],
};

export const TRI_GUIDE_GAMEPAD: ControlsGuidePage = {
    subtitle: "手柄操作说明 · 键鼠 / 触屏 / 手柄实时热切",
    soldierRows: [
        ["左摇杆 / 十字键", "左右、前后纵深移动"],
        ["右摇杆 + RT / X", "360° 瞄准与发射火铳（含轻磁吸）"],
        ["按住 LT / LB", "贴靠柜台 / 街垒挡下铅丸"],
        ["A 键", "平地翻滚 / 靠近矮柜翻越"],
        ["Y / RB 键", "递物 / 轻敲安抚 / 按住推车"],
        ["B / R3 · 摇杆连线", "开 3×3 慢时换弹盘 · 盘内 B 清空重画"],
        ["START / BACK / L3", "暂歇 / 长按重试 / 取得神器后切换"],
    ],
    childRows: [
        ["左摇杆轻推", "内圈轻步慢走（LT/LB 亦可）"],
        ["B 键", "蹲伏隐蔽 · 穿低拱与桌底"],
        ["A 键", "跳跃攀上石阶与矮台"],
        ["Y / RB 键", "拾瓶 / 敲塔门 / 握柄拉车"],
        ["RT/X 按住→松开", "右摇杆调落点投瓶 · B 取消"],
        ["START / BACK", "暂歇 / 长按重试检查点"],
    ],
};

export const TRI_GUIDE_TOUCH: ControlsGuidePage = {
    subtitle: "触屏操作说明 · 横屏全屏 / 竖屏掌机台",
    soldierRows: [
        ["左水墨摇杆", "全向走位与里外道切线"],
        ["点屏 / 开火钮", "拖屏或开火钮瞄准松手射，拖取消圈放弃"],
        ["掩体开关", "轻点贴靠掩体，再点或翻滚离掩"],
        ["翻滚 / 翻越", "平地翻滚，贴近矮柜自动翻越"],
        ["交互 / 战备", "推车锁定、长按牵手，战备道具独立直点"],
        ["换弹 / 九宫格", "单指一笔划连，盘底可收起或用备用弹包"],
    ],
    childRows: [
        ["摇杆内圈 / 轻步", "轻推内圈或点轻步压低脚步声"],
        ["蹲伏开关", "点按蹲下钻桌穿拱，矮顶外点跳顺滑起身"],
        ["跳跃钮", "攀上石阶、红布车与矮台"],
        ["投瓶拖瞄", "直接拖屏或按住投瓶瞄准，拖取消圈放弃"],
        ["交互 / 拉车", "拾瓶、敲塔门、点拉车锁定握柄"],
        ["右上暂歇 / 竖屏", "顶栏随时暂歇，触屏即展竖屏掌机台"],
    ],
};

export function triKeyTagFor(action: KeyActionId, mode: InputMode, layout: GamepadLayout): string {
    if (mode === "gamepad") {
        const confirmBtn = layout === "nintendo" ? "B" : "A";
        const backBtn = layout === "nintendo" ? "A" : "B";
        if (action === "interact") return "Y / RB";
        if (action === "jump") return "A";
        if (action === "crouch") return "B";
        if (action === "cover") return "LT / LB";
        if (action === "fire") return "RT / X";
        if (action === "aim") return "RT / X";
        if (action === "pause") return "START";
        if (action === "retry") return "长按 BACK";
        if (action === "confirm") return confirmBtn;
        if (action === "back") return backBtn;
        return "L3";
    }
    if (mode === "touch") {
        if (action === "interact") return "点按";
        if (action === "jump") return "跳/滚";
        if (action === "crouch") return "蹲伏";
        if (action === "cover") return "掩体";
        if (action === "fire") return "开火";
        if (action === "aim") return "拖投瓶";
        if (action === "pause") return "暂歇";
        if (action === "retry") return "重试";
        if (action === "confirm") return "点选";
        if (action === "back") return "返回";
        return "穿梭";
    }
    if (action === "interact") return "E";
    if (action === "jump") return "SPACE";
    if (action === "crouch") return "C / CTRL";
    if (action === "cover") return "SHIFT";
    if (action === "fire") return "左键";
    if (action === "aim") return "F / 左键";
    if (action === "pause") return "ESC";
    if (action === "retry") return "长按 R";
    if (action === "confirm") return "ENTER";
    if (action === "back") return "ESC";
    return "T";
}

export function triAdaptWorldKeyTag(rawKeyTag: string, mode: InputMode): string {
    if (mode === "kbm") {
        if (rawKeyTag === "按住 F") return "按住 F / 左键";
        if (rawKeyTag === "松开 F") return "松开 F / 左键";
        if (rawKeyTag === "按住 Ctrl") return "C / CTRL";
        return rawKeyTag;
    }
    if (mode === "gamepad") {
        if (rawKeyTag === "E") return "Y";
        if (rawKeyTag === "按住 E") return "按住 Y";
        if (rawKeyTag === "松开再按住 E") return "松开再按 Y";
        if (rawKeyTag === "按住 E + D") return "按住 Y + 右";
        if (rawKeyTag === "E 握柄 + D") return "Y 握柄 + 右";
        if (rawKeyTag === "F" || rawKeyTag === "左键") return "RT / X";
        if (rawKeyTag === "按住 F") return "按住 RT";
        if (rawKeyTag === "松开 F") return "松开 RT";
        if (rawKeyTag === "按住 Ctrl") return "按住 B";
        if (rawKeyTag === "按住 Shift") return "按住 LT";
        if (rawKeyTag === "连线") return "摇杆/触屏连线";
        if (rawKeyTag === "→") return "右推摇杆";
        return rawKeyTag;
    }
    if (rawKeyTag === "E") return "轻触";
    if (rawKeyTag === "按住 E") return "长按交互";
    if (rawKeyTag === "松开再按住 E") return "松开再长按";
    if (rawKeyTag === "按住 E + D" || rawKeyTag === "E 握柄 + D") return "点推车+摇杆";
    if (rawKeyTag === "F" || rawKeyTag === "左键") return "开火";
    if (rawKeyTag === "按住 F") return "拖投瓶";
    if (rawKeyTag === "松开 F") return "松手投";
    if (rawKeyTag === "按住 Ctrl") return "点蹲伏";
    if (rawKeyTag === "按住 Shift") return "点掩体";
    if (rawKeyTag === "连线") return "一笔划连";
    return rawKeyTag;
}

export function triAdaptHintSentence(text: string, mode: InputMode, layout: GamepadLayout): string {
    if (mode === "kbm" || text === "") return text;
    if (mode === "gamepad") {
        const backBtn = layout === "nintendo" ? "A" : "B";
        return text
            .split("[SHIFT]").join("[LT/LB]")
            .split("[CTRL]").join("[B]")
            .split("[E]+[D]").join("[Y]+右推")
            .split("[E]").join("[Y]")
            .split("[F]").join("[RT/X]")
            .split("[SPACE]").join("[A]")
            .split("[W/S]").join("左摇杆上下")
            .split("[A/D]").join("左摇杆左右")
            .split("[W]").join("左摇杆向上")
            .split("[S]").join("左摇杆向下")
            .split("[ESC]").join("[START]")
            .split("[R]").join("长按 [BACK]")
            .split("鼠标瞄准，左键发射火铳").join("右摇杆瞄准，按 [RT/X] 发射火铳")
            .split("左键先手击倒").join("按 [RT/X] 先手击倒")
            .split("左键发射火铳").join("按 [RT/X] 发射火铳")
            .split("左键发铳").join("按 [RT/X] 发铳")
            .split("按 E 再次启程").join("按 Y 再次启程")
            .split("按住 E").join("按住 Y")
            .split("点按 E").join("按 Y")
            .split("点 E").join("按 Y")
            .split("按 E").join("按 Y")
            .split("按住 F").join("按住 RT")
            .split("按 F").join("按 RT/X")
            .split("点 F").join("按 RT/X")
            .split("按空格").join("按 A")
            .split("空格").join("A")
            .split("按左键").join("按 RT/X")
            .split("点左键").join("按 RT/X")
            .split("左键").join("RT/X")
            .split("按 Q").join("按 B / R3")
            .split("点 Q").join("按 B / R3")
            .split("按 T").join("按 L3")
            .split("方向键").join("左摇杆")
            .split("Esc 暂歇").join("START 暂歇")
            .split("返回").join("按 " + backBtn + " 返回");
    }
    return text
        .split("按住 [E]+[D]").join("点按推/拉车并推摇杆")
        .split("[E]+[D]").join("推/拉车并推摇杆")
        .split("速按 [CTRL]").join("点按「蹲伏」")
        .split("按住 [CTRL]").join("点按「蹲伏」")
        .split("按 [CTRL]").join("点按「蹲伏」")
        .split("[CTRL]").join("「蹲伏」")
        .split("按住 [SHIFT]").join("点按「轻步/掩体」")
        .split("[SHIFT]").join("「轻步/掩体」")
        .split("按住 [F]").join("按住「投瓶」拖拽")
        .split("[F]").join("「投瓶」")
        .split("按住 E").join("长按「交互」")
        .split("按 [E]").join("点按「交互」")
        .split("[E]").join("「交互」")
        .split("方向键").join("左下摇杆")
        .split("按 [ESC]").join("轻触右上「暂歇」")
        .split("[ESC]").join("右上「暂歇」")
        .split("按 [SPACE]").join("点按「翻滚/跳跃」")
        .split("[SPACE]").join("「翻滚/跳跃」")
        .split("按 [R]").join("在暂歇菜单重试")
        .split("[A/D]").join("左下摇杆")
        .split("[W/S]").join("摇杆上下")
        .split("[W]").join("摇杆向上")
        .split("[S]").join("摇杆向下")
        .split("鼠标瞄准，左键发射火铳").join("点屏或拖「开火」发射火铳")
        .split("左键先手击倒").join("点屏或「开火」先手击倒")
        .split("左键发射火铳").join("点屏或「开火」发射火铳")
        .split("左键发铳").join("点屏或「开火」发铳")
        .split("左键").join("点屏或「开火」")
        .split("鼠标").join("触屏")
        .split("按 E 再次启程").join("轻触屏幕再次启程")
        .split("点按 E").join("点按「交互」")
        .split("点 E").join("点按「交互」")
        .split("按 E").join("点按「交互」")
        .split("按住 F").join("按住「投瓶」")
        .split("按 F").join("「开火」")
        .split("点 F").join("「开火」")
        .split("按空格").join("「跳跃」")
        .split("空格").join("「跳跃」")
        .split("按 Q").join("「换弹」")
        .split("按 T").join("「穿梭」")
        .split("Esc 暂歇").join("轻触右上暂歇");
}

export function triControlsGuideRows(tab: InputMode): ControlsGuidePage {
    if (tab === "gamepad") return TRI_GUIDE_GAMEPAD;
    if (tab === "touch") return TRI_GUIDE_TOUCH;
    return TRI_GUIDE_KBM;
}

export function triSettingsHeaderSummary(activeMode: InputMode, settings?: ControlSettings): string {
    const stateText = settings !== undefined && settings.modePref !== "auto" ? "已锁定" : "自动切换";
    return "当前模式：" + inputModeLabelOf(activeMode) + "（" + stateText + "） · 操控与音量实时生效";
}

export function triSettingsValueText(
    rowId: string,
    settings: ControlSettings,
    activeMode: InputMode,
    hapticsOnLabel: string,
): string {
    if (rowId === "modeLock") {
        return modeLockLabelOf(settings.modePref);
    }
    if (rowId === "modeSelect") {
        return settings.modePref === "auto"
            ? ("自动 · " + inputModeLabelOf(activeMode))
            : modePrefLabelOf(settings.modePref);
    }
    if (rowId === "modePref") {
        return settings.modePref === "auto"
            ? ("自动切换（" + inputModeLabelOf(activeMode) + "）")
            : ("锁定 · " + modePrefLabelOf(settings.modePref));
    }
    if (rowId === "aimAssist") return settings.aimAssist ? "开（触屏与手柄共用）" : "关";
    if (rowId === "gpLayout") return layoutLabelOf(settings.gamepadLayout);
    if (rowId === "crouchMode") return settings.crouchToggle ? "点按切换" : "按住蹲伏";
    if (rowId === "deadzone") return deadzoneLabelOf(settings.deadzoneLeft);
    if (rowId === "touchOpacity") return opacityLabelOf(settings.touchOpacity);
    if (rowId === "touchScale") return scaleLabelOf(settings.touchScale);
    if (rowId === "haptics") return settings.haptics ? hapticsOnLabel : "关";
    if (rowId === "aspectMode") return aspectModeLabelOf(settings.aspectMode);
    if (rowId === "fullscreen") return App.fullScreen ? "全屏" : "窗口";
    if (rowId === "assistHints") return settings.assistHints ? "开" : "关";
    return volumeSettingText(rowId, settings);
}

export function triApplySettingsDelta(
    rowId: string,
    delta: number,
    settings: ControlSettings,
    input: Input,
    vibrateOnHapticsToggle: boolean,
): "none" | "audio" | "back" | "control" | "display" | "assist" | "viewport" {
    if (rowId === "back") return "back";
    if (rowId === "fullscreen") return "display";
    const step = delta >= 2 ? 1 : (delta <= -2 ? -1 : delta);
    const wrap = Math.abs(delta) >= 2;
    if (rowId === "modeLock") {
        input.toggleModeLock();
        return "control";
    }
    if (rowId === "modeSelect") {
        input.cycleLockedMode(step);
        return "control";
    }
    if (rowId === "modePref") {
        input.cycleModePref(step);
        return "control";
    }
    if (rowId === "aimAssist") {
        settings.aimAssist = !settings.aimAssist;
        saveControlSettings(settings);
        return "control";
    }
    if (rowId === "gpLayout") {
        settings.gamepadLayout = settings.gamepadLayout === "xbox" ? "nintendo" : "xbox";
        input.gamepadLayout = settings.gamepadLayout;
        saveControlSettings(settings);
        return "control";
    }
    if (rowId === "crouchMode") {
        settings.crouchToggle = !settings.crouchToggle;
        saveControlSettings(settings);
        return "control";
    }
    if (rowId === "deadzone") {
        settings.deadzoneLeft = nextStepValue(settings.deadzoneLeft, DEADZONE_STEPS, step);
        settings.deadzoneRight = Math.max(0.08, Math.round((settings.deadzoneLeft - 0.04) * 100) / 100);
        saveControlSettings(settings);
        return "control";
    }
    if (rowId === "touchOpacity") {
        settings.touchOpacity = nextStepValue(settings.touchOpacity, TOUCH_OPACITY_STEPS, step);
        saveControlSettings(settings);
        return "control";
    }
    if (rowId === "touchScale") {
        settings.touchScale = nextStepValue(settings.touchScale, TOUCH_SCALE_STEPS, step);
        saveControlSettings(settings);
        return "control";
    }
    if (rowId === "haptics") {
        settings.haptics = !settings.haptics;
        saveControlSettings(settings);
        if (vibrateOnHapticsToggle && settings.haptics) {
            input.vibrate(0.018);
        }
        return "control";
    }
    if (rowId === "aspectMode") {
        settings.aspectMode = settings.aspectMode === "fill" ? "standard16x9" : "fill";
        settings.aspectModeExplicit = true;
        saveControlSettings(settings);
        return "viewport";
    }
    if (rowId === "assistHints") {
        settings.assistHints = !settings.assistHints;
        saveControlSettings(settings);
        return "assist";
    }
    if (applyVolumeSetting(rowId, step, settings, wrap)) return "audio";
    return "none";
}

export class TriModeInputDriver implements TargetInputDriver {
    readonly defaultMode: InputMode;
    private readonly config: TriModeDriverConfig;
    private readonly kbm = new KbmPoller();
    private readonly touchRouter: TouchRouter;
    private readonly gamepadRouter: GamepadRouter;
    private readonly kbmAssist = new KbmAssistState();
    private touchControls: TouchControls | undefined;
    private settings: ControlSettings;

    private lastSyncCtx: TargetFrameSync | undefined;
    private lastEnemyTargets: AimTargetCandidate[] = [];

    constructor(settings: ControlSettings, config: TriModeDriverConfig) {
        this.settings = settings;
        this.config = config;
        this.defaultMode = config.defaultMode;
        this.touchRouter = new TouchRouter(settings, {
            enableMouseCompat: true,
            enablePortrait: true,
        });
        this.gamepadRouter = new GamepadRouter(settings);
    }

    attach(parent: Node.Type, hooks: TargetAttachHooks): void {
        this.kbm.attach(parent, hooks, {
            latchTouchEvents: false,
            disableIme: false,
        });
        this.touchRouter.attach(parent);
        this.gamepadRouter.attach(parent);
        if (this.touchControls === undefined) {
            this.touchControls = new TouchControls(parent, PORTRAIT_TOUCH_DELEGATE);
        }
    }

    private shouldShowTouchControlsForMode(mode: InputMode): boolean {
        if (this.settings.modePref === "touch") return true;
        if (this.settings.modePref === "kbm" || this.settings.modePref === "gamepad") return false;
        return mode === "touch";
    }

    private syncTouchOverlay(ctx: TargetFrameSync, modeOverride?: InputMode, dtOverride?: number): void {
        if (this.touchControls === undefined) {
            return;
        }
        const activeMode = modeOverride ?? ctx.input.inputMode;
        const pref = this.settings.modePref;
        const modeLocked = pref !== "auto";
        const inMenuScreen = ctx.screen !== "play" || ctx.play === undefined || ctx.play.paused;
        this.touchControls.syncContext({
            viewport: ctx.viewport,
            mode: ctx.mode,
            screen: ctx.screen,
            play: ctx.play,
            run: ctx.run,
            cam: ctx.cam,
            router: this.touchRouter,
            overlayActive: this.shouldShowTouchControlsForMode(activeMode),
            activeInputMode: activeMode,
            modeLocked,
            inMenuScreen,
            allowAutoGameplayTouch: pref === "auto" || pref === "touch",
            // 严禁鼠标操作触控浮层，彻底杜绝鼠标点击被吞成触控
            allowMouseOnOverlay: false,
            showWebTopPills: this.config.showWebTopPills,
            canToggleFullscreen: this.config.canToggleFullscreen,
            assistHintsEnabled: ctx.assistHintsEnabled,
            isMuted: ctx.isMuted,
            isFullscreen: ctx.isFullscreen,
            storyTalentBoxes: ctx.storyTalentBoxes,
            escortDeathBoxes: ctx.escortDeathBoxes,
            ledgerOpen: ctx.ledgerOpen,
            ledgerBox: ctx.ledgerBox,
            talentToggleBox: ctx.talentToggleBox,
            hudPauseBox: ctx.hudPauseBox,
            tutorialQuick: ctx.tutorialQuick,
            jitTipClose: ctx.jitTipClose,
            reloadWheelLayout: ctx.reloadWheelLayout,
            craftSelectedIdx: ctx.craftSelectedIdx,
            enemyTargets: this.lastEnemyTargets,
            dt: dtOverride !== undefined ? dtOverride : ctx.dt,
        });
    }

    syncFrame(ctx: TargetFrameSync): void {
        const vp = ctx.viewport;
        const p = ctx.play;
        const isPlayMode = ctx.mode === 1 && ctx.screen === "play" && p !== undefined;
        const gameplayActive = isPlayMode;
        const modal = !gameplayActive || p === undefined || p.paused || p.reloadOpen || p.craftBench.active
            || p.escortFailed || p.talentModalActive || ctx.ledgerOpen === true
            || p.tutorialGuide?.completed === true;
        const reloadActive = isPlayMode && p !== undefined && !p.paused && p.reloadOpen;
        const craftActive = isPlayMode && p !== undefined && !p.paused && p.craftBench.active;
        const talentOfferCount = ctx.storyTalentBoxes.length;
        const cutsceneBlocking = isPlayMode && p !== undefined ? isCutsceneBlockingPlay(p) : false;
        const allowDepth = p !== undefined && p.room.depth !== undefined;
        const peacefulRoom = p !== undefined && (p.room.key === "museum" || p.room.key === "tower");
        const canShoot = gameplayActive && p !== undefined && !p.childMode && !peacefulRoom && !p.gripping
            && !modal && !cutsceneBlocking && p.escort.state !== "calming";
        const canBottleAim = isPlayMode && p !== undefined && p.childMode && (p.room.key === "village" || p.room.key === "tutorial")
            && p.hasBottle && !p.passed && !modal && !cutsceneBlocking;
        const inLowArch = p !== undefined && (
            p.isUnderLowCeiling()
            || (p.room.arch.h > 0
                && p.player.x >= p.room.arch.x0 - 10 && p.player.x <= p.room.arch.x1 + 10
                && p.player.y <= p.room.arch.y + p.room.arch.h)
        );
        const inTowerEnd = isPlayMode && p !== undefined && p.room.key === "tower" && p.phase === "tower-end";

        // 单帧仅采集一次敌兵磁吸目标，供触屏与手柄复用
        const enemyTargets: AimTargetCandidate[] = canShoot && this.settings.aimAssist && p !== undefined
            ? collectAimTargets(p, ctx.cam, vp.stageW, vp.stageH)
            : [];

        this.lastSyncCtx = ctx;
        this.lastEnemyTargets = enemyTargets;
        this.syncTouchOverlay(ctx);

        const muzzle = p !== undefined ? projectMuzzle(p, ctx.cam) : undefined;
        const playerScreenX = muzzle?.x ?? vp.stageW * 0.5;
        const playerScreenY = muzzle?.y ?? vp.stageH * 0.38;

        const gpCtx: GamepadFrameContext = {
            stageW: vp.stageW,
            stageH: vp.stageH,
            uiScale: vp.uiScale,
            modal,
            gameplayActive,
            reloadActive,
            craftActive,
            talentOfferCount,
            childMode: p !== undefined && p.childMode,
            allowDepth,
            canShoot,
            canBottleAim,
            playerRolling: p !== undefined && p.player.rollT > 0,
            inLowArch,
            inTowerEnd,
            playerFacing: p !== undefined ? p.player.facing : 1,
            playerScreenX,
            playerScreenY,
            enemyTargets,
        };
        this.gamepadRouter.setFrameContext(gpCtx, ctx.dt);
    }

    renderOverlay(): void {
        this.touchControls?.render(this.touchRouter);
    }

    clearTransient(keepTouchToggles: boolean): void {
        this.kbm.clearTransient();
        this.kbmAssist.reset(keepTouchToggles);
        this.touchRouter.releaseAll(keepTouchToggles);
        this.gamepadRouter.clearTransient();
    }

    vibrate(seconds: number): void {
        this.touchRouter.vibrate(seconds);
    }

    onInputModeChanged(mode: InputMode): void {
        // 清理已切离旧设备的瞬态按住态，保留新切入设备本帧触发动作，避免粘键或丢首击
        if (mode !== "touch") {
            this.touchRouter.releaseAll(false);
        }
        if (mode !== "gamepad") {
            this.gamepadRouter.clearTransient();
        }
        if (mode !== "kbm") {
            this.kbm.clearTransient();
            this.kbmAssist.reset(false);
        }
        // 同帧立刻重同步 TouchControls，消除切模瞬间的 1 帧闪烁与命中框滞后
        if (this.lastSyncCtx !== undefined) {
            this.syncTouchOverlay(this.lastSyncCtx, mode, 0);
        }
    }

    shouldShowTouchControls(input: Input, _vp: StageViewport): boolean {
        return this.shouldShowTouchControlsForMode(input.inputMode);
    }

    getKbmPoller(): KbmPoller {
        return this.kbm;
    }

    getTouchRouter(): TouchRouter {
        return this.touchRouter;
    }

    getGamepadRouter(): GamepadRouter {
        return this.gamepadRouter;
    }

    getTouchControls(): TouchControls | undefined {
        return this.touchControls;
    }

    injectTouch(phase: "began" | "moved" | "ended", id: number, x: number, y: number, fromMouse?: boolean): void {
        this.touchRouter.injectTouch(phase, id, x, y, fromMouse === true);
    }

    injectMouseEvent(phase: "began" | "ended" | "move" | "wheel", x: number, y: number, button: number = 1): void {
        this.kbm.injectMouseEvent(phase, x, y, button);
    }

    setGamepadSim(state?: unknown): void {
        this.gamepadRouter.setSimulatedState(state as GamepadRawState | undefined);
    }

    pollInto(input: Input, dt: number = 1 / 60): void {
        const safeDt = Math.min(0.05, Math.max(0.001, dt));
        input.gamepadLayout = this.settings.gamepadLayout;

        const touch = this.touchRouter.consumeSnapshot();
        const gp = this.gamepadRouter.consumeSnapshot();
        const kbm = this.kbm.sample(input.getStageViewport(), safeDt);

        // 仅由确定需要前台焦点的键鼠离散动作（按键/点击）递增，避免后台鼠标划过/滚轮/触屏误触发焦点恢复
        if (kbm.kbPressed || kbm.mouseClicked) {
            input.kbmActivitySeq += 1;
        }
        if (kbm.anyKb || kbm.anyRealMouseEvent || gp.hadGamepadInput || touch.hadRealTouch) {
            input.userInteracted = true;
        }

        // MC 基岩版式三模仲裁：三源单调序号 Last-Active-Wins（离散触发压制同帧连续运动）
        const arb = arbitrateInputMode({
            modePref: this.settings.modePref,
            currentMode: input.inputMode,
            supportedModes: TRI_SUPPORTED_MODES,
            kbmActionSeq: kbm.kbmActionSeq,
            kbmMotionSeq: kbm.kbmMotionSeq,
            touchActionSeq: touch.touchActionSeq,
            gamepadActionSeq: gp.gamepadActionSeq,
            gamepadMotionSeq: gp.gamepadMotionSeq,
        });
        if (arb.switched) {
            input.setInputMode(arb.nextMode);
        }

        const activeMode = input.inputMode;
        const kbmCrouchHeld = activeMode === "kbm"
            ? this.kbmAssist.stepCrouch(kbm.crouch, kbm.crouchPressed, kbm.jump, this.settings.crouchToggle)
            : false;
        const kbmRetry = activeMode === "kbm"
            ? this.kbmAssist.stepRetryHold(kbm.retry, safeDt)
            : { triggered: false, progress: 0 };

        if (activeMode === "kbm") {
            input.moveX = kbm.moveX;
            input.moveY = kbm.moveY;
        } else if (activeMode === "gamepad") {
            input.moveX = gp.moveX;
            input.moveY = gp.moveY;
        } else {
            input.moveX = touch.moveX;
            input.moveY = touch.moveY;
        }

        const allowMouseFire = activeMode === "kbm" && kbm.mouseInsideStage;
        const rawFireHeld = (allowMouseFire && kbm.mouseLeft)
            || (activeMode === "gamepad" && gp.fireHeld)
            || (activeMode === "touch" && touch.fireHeld);

        input.applyKeyHeld(
            (activeMode === "kbm" && kbm.jump) || (activeMode === "gamepad" && gp.jumpHeld) || (activeMode === "touch" && touch.jumpHeld),
            kbmCrouchHeld || (activeMode === "gamepad" && gp.crouchHeld) || (activeMode === "touch" && touch.crouchHeld),
            (activeMode === "kbm" && kbm.cover) || (activeMode === "gamepad" && gp.coverHeld) || (activeMode === "touch" && touch.coverHeld),
            (activeMode === "kbm" && kbm.interact) || (activeMode === "gamepad" && gp.interactHeld) || (activeMode === "touch" && touch.interactHeld),
            (activeMode === "kbm" && kbm.aim) || (activeMode === "gamepad" && gp.aimHeld) || (activeMode === "touch" && touch.aimHeld),
            rawFireHeld,
            (activeMode === "kbm" && kbm.flare) || (activeMode === "gamepad" && gp.flareHeld),
            activeMode === "kbm" && kbm.pause,
            false,
            activeMode === "kbm" && kbm.toggleView,
            activeMode === "kbm" && kbm.tab,
        );

        input.resetFrameSignals();

        // KBM 边沿信号
        if (activeMode === "kbm") {
            input.uiWheelY = kbm.mouseWheelY;
            input.ledgerTogglePressed = kbm.ledgerTogglePressed;
            input.retryTapPressed = kbm.retryTapPressed;
            if (kbm.pausePressed) input.pause.pressed = true;
            if (kbmRetry.triggered) input.retry.pressed = true;
            if (kbm.mouseClicked) input.splashSkipPressed = true;

            input.navUp = kbm.navUp;
            input.navDown = kbm.navDown;
            input.navLeft = kbm.navLeft;
            input.navRight = kbm.navRight;
            input.navConfirm = kbm.navConfirm;
            input.craftConfirm = kbm.uiConfirmWithE;
            input.craftCancel = kbm.uiBackSpace;
            const kCol = (kbm.navRight ? 1 : 0) - (kbm.navLeft ? 1 : 0);
            const kRow = (kbm.navUp ? 1 : 0) - (kbm.navDown ? 1 : 0);
            if (kCol !== 0 || kRow !== 0) {
                input.reloadDirCol = kCol;
                input.reloadDirRow = kRow;
                input.reloadStepEdge = true;
                input.reloadAutoStep = false;
            }
            input.reloadConfirm = kbm.uiConfirmWithE;
            input.reloadReset = kbm.uiBackSpace;
            if ((input.aim.held || input.fire.held) && kbm.mouseRightPressed) {
                input.bottleCanceled = true;
            }
            input.applyPickRoom(kbm.pick);
        } else {
            input.applyPickRoom(0);
        }

        // 手柄边沿信号
        if (activeMode === "gamepad") {
            if (gp.jumpPressed) input.jump.pressed = true;
            if (gp.crouchPressed) input.crouch.pressed = true;
            if (gp.interactPressed) input.interact.pressed = true;
            if (gp.aimPressed) input.aim.pressed = true;
            if (gp.firePressed) input.fire.pressed = true;
            if (gp.flarePressed) input.flare.pressed = true;
            if (gp.pausePressed) input.pause.pressed = true;
            if (gp.retryPressed) input.retry.pressed = true;
            if (gp.artifactPressed) input.artifactTogglePressed = true;
            if (gp.anyActionEdge) input.splashSkipPressed = true;
            if (gp.bottleCanceled) {
                input.bottleCanceled = true;
                input.aim.held = false;
                input.aim.pressed = false;
                input.aim.released = false;
            }
            if (gp.navUp) input.navUp = true;
            if (gp.navDown) input.navDown = true;
            if (gp.navLeft) input.navLeft = true;
            if (gp.navRight) input.navRight = true;
            if (gp.navConfirm) {
                input.navConfirm = true;
                input.craftConfirm = true;
            }
            if (gp.navBack) {
                input.navBack = true;
                input.craftCancel = true;
            }
            input.navPrevTab = gp.navPrevTab;
            input.navNextTab = gp.navNextTab;
            if (gp.reloadStepEdge) {
                input.reloadDirCol = gp.reloadDirCol;
                input.reloadDirRow = gp.reloadDirRow;
                input.reloadStepEdge = true;
                input.reloadAutoStep = gp.reloadAutoStep;
            }
            if (gp.reloadConfirm) input.reloadConfirm = true;
            if (gp.reloadReset) input.reloadReset = true;
            input.talentDelta = gp.talentDelta;
            input.talentConfirm = gp.talentConfirm;
            input.talentToggle = gp.talentToggle;
        }

        input.retryHoldProgress = Math.max(
            activeMode === "gamepad" ? gp.retryHoldProgress : 0,
            kbmRetry.progress,
        );

        // 触屏边沿信号
        if (activeMode === "touch") {
            if (touch.jumpPressed) input.jump.pressed = true;
            if (touch.interactPressed) input.interact.pressed = true;
            if (touch.firePressed) input.fire.pressed = true;
            if (touch.flarePressed) input.flare.pressed = true;
            if (touch.pausePressed) input.pause.pressed = true;
            if (touch.retryPressed) input.retry.pressed = true;
            if (touch.artifactPressed) input.artifactTogglePressed = true;
            if (touch.mutePressed) input.muteTogglePressed = true;
            if (touch.fullscreenPressed) input.fullscreenTogglePressed = true;
            if (touch.anyTapBegan) input.splashSkipPressed = true;
            if (touch.zoneTap !== "") input.touchZoneTap = touch.zoneTap;
            if (touch.navUp) input.navUp = true;
            if (touch.navDown) input.navDown = true;
            if (touch.navLeft) input.navLeft = true;
            if (touch.navRight) input.navRight = true;
            if (touch.navConfirm) {
                input.navConfirm = true;
                input.craftConfirm = true;
            }
            if (touch.navBack) {
                input.navBack = true;
                input.craftCancel = true;
            }
            if (touch.bottleCanceled) {
                input.bottleCanceled = true;
                input.aim.held = false;
                input.aim.pressed = false;
                input.aim.released = false;
            }
        }

        input.frameInteractPressed = input.interact.pressed;

        const modeLocked = this.settings.modePref !== "auto";
        const syncCtx = this.lastSyncCtx;
        const inMenuScreen = syncCtx === undefined || syncCtx.screen !== "play" || syncCtx.play === undefined || syncCtx.play.paused;
        const inSettingsScreen = syncCtx !== undefined && syncCtx.settingsOpen === true;
        const inActivePlay = syncCtx !== undefined && syncCtx.screen === "play" && syncCtx.play !== undefined && !syncCtx.play.paused;

        // 锁定态局内应急呼出暂歇：防外设中途断连无法进菜单解锁，绝不切模、绝不触发玩法动作
        if (modeLocked && inActivePlay) {
            if (activeMode !== "touch" && touch.emergencyPausePressed) {
                input.pause.pressed = true;
            }
            const uiScale = Math.max(0.25, input.getStageViewport().uiScale);
            const pauseBox = syncCtx !== undefined ? syncCtx.hudPauseBox : undefined;
            const mouseHitHudPause = kbm.mouseLeftPressed && kbm.mouseInsideStage
                && pauseBox !== undefined && pauseBox.width > 0
                && pauseBox.containsPoint(Vec2(kbm.mouseStageX / uiScale, kbm.mouseStageY / uiScale));
            if (activeMode === "gamepad" && mouseHitHudPause) {
                input.pause.pressed = true;
            } else if (activeMode === "touch" && kbm.mouseLeftPressed
                && (this.touchRouter.hitsPauseButton(kbm.mouseViewX, kbm.mouseViewY) || mouseHitHudPause)) {
                input.pause.pressed = true;
            }
        }

        // 锁定态设置页防死锁离散导航逃生（仅设置页，绝不切模；手柄仅认十字键/确认/返回防摇杆漂移）
        if (modeLocked && inSettingsScreen) {
            if (activeMode !== "kbm") {
                if (kbm.navUp) input.navUp = true;
                if (kbm.navDown) input.navDown = true;
                if (kbm.navLeft) input.navLeft = true;
                if (kbm.navRight) input.navRight = true;
                if (kbm.navConfirm) input.navConfirm = true;
                if (kbm.pausePressed) input.navBack = true;
            }
            if (activeMode !== "gamepad") {
                if (gp.dpadUp) input.navUp = true;
                if (gp.dpadDown) input.navDown = true;
                if (gp.dpadLeft) input.navLeft = true;
                if (gp.dpadRight) input.navRight = true;
                if (gp.navConfirm) input.navConfirm = true;
                if (gp.navBack) input.navBack = true;
            }
        }

        // 指针与 UI 指针按当前活跃模式清晰分流；锁定态仅在菜单/暂停页允许跨设备点击逃生防锁死，局内严格隔离
        const allowMenuPointerEscape = modeLocked && inMenuScreen;

        if (activeMode === "touch") {
            if (touch.uiHeld || touch.uiPressed || touch.uiReleased || touch.uiInside) {
                input.uiX = touch.uiX;
                input.uiY = touch.uiY;
                input.uiDx = touch.uiDx;
                input.uiDy = touch.uiDy;
                input.uiInside = touch.uiInside;
                input.uiHeld = touch.uiHeld;
                input.uiPressed = touch.uiPressed;
                input.uiReleased = touch.uiReleased;
                input.uiRightPressed = false;
                if (touch.uiHeld || touch.uiPressed) {
                    input.mdx = touch.uiDx;
                    input.mdy = touch.uiDy;
                    input.mx = touch.uiX;
                    input.my = touch.uiY;
                    input.inside = true;
                } else if (touch.hasAim) {
                    input.mdx = touch.aimX - input.mx;
                    input.mdy = touch.aimY - input.my;
                    input.mx = touch.aimX;
                    input.my = touch.aimY;
                    input.inside = true;
                } else {
                    input.mdx = 0;
                    input.mdy = 0;
                    input.inside = touch.uiInside;
                }
                return;
            }
            if (touch.hasAim) {
                input.mdx = touch.aimX - input.mx;
                input.mdy = touch.aimY - input.my;
                input.mx = touch.aimX;
                input.my = touch.aimY;
                input.inside = true;
            } else {
                input.mdx = 0;
                input.mdy = 0;
                input.inside = false;
            }
            if (allowMenuPointerEscape && kbm.mouseInsideStage
                && (kbm.mouseLeft || kbm.mouseLeftPressed || kbm.mouseLeftReleased)) {
                input.uiDx = kbm.mouseStageX - input.uiX;
                input.uiDy = kbm.mouseStageY - input.uiY;
                input.uiX = kbm.mouseStageX;
                input.uiY = kbm.mouseStageY;
                input.uiInside = true;
                input.uiHeld = kbm.mouseLeft;
                input.uiPressed = kbm.mouseLeftPressed;
                input.uiReleased = kbm.mouseLeftReleased;
                input.uiRightPressed = kbm.mouseRightPressed;
            } else {
                input.uiDx = 0;
                input.uiDy = 0;
                input.uiInside = false;
                input.uiHeld = false;
                input.uiPressed = false;
                input.uiReleased = false;
                input.uiRightPressed = false;
            }
            return;
        }

        if (activeMode === "gamepad") {
            if (gp.hasAim) {
                input.mdx = gp.aimX - input.mx;
                input.mdy = gp.aimY - input.my;
                input.mx = gp.aimX;
                input.my = gp.aimY;
                input.inside = true;
            } else {
                input.mdx = 0;
                input.mdy = 0;
                input.inside = false;
            }
            if (allowMenuPointerEscape && (touch.uiHeld || touch.uiPressed || touch.uiReleased)) {
                input.uiX = touch.uiX;
                input.uiY = touch.uiY;
                input.uiDx = touch.uiDx;
                input.uiDy = touch.uiDy;
                input.uiInside = touch.uiInside;
                input.uiHeld = touch.uiHeld;
                input.uiPressed = touch.uiPressed;
                input.uiReleased = touch.uiReleased;
                input.uiRightPressed = false;
            } else if (allowMenuPointerEscape && kbm.mouseInsideStage
                && (kbm.mouseLeft || kbm.mouseLeftPressed || kbm.mouseLeftReleased)) {
                input.uiDx = kbm.mouseStageX - input.uiX;
                input.uiDy = kbm.mouseStageY - input.uiY;
                input.uiX = kbm.mouseStageX;
                input.uiY = kbm.mouseStageY;
                input.uiInside = true;
                input.uiHeld = kbm.mouseLeft;
                input.uiPressed = kbm.mouseLeftPressed;
                input.uiReleased = kbm.mouseLeftReleased;
                input.uiRightPressed = kbm.mouseRightPressed;
            } else {
                input.uiX = input.mx;
                input.uiY = input.my;
                input.uiDx = 0;
                input.uiDy = 0;
                input.uiInside = false;
                input.uiHeld = false;
                input.uiPressed = false;
                input.uiReleased = false;
                input.uiRightPressed = false;
            }
            return;
        }

        // 键鼠模式（kbm）：锁定态在菜单/暂停页允许触屏点击逃生防手机误锁死，局内严格仅认键鼠
        input.mdx = kbm.mouseStageX - input.mx;
        input.mdy = kbm.mouseStageY - input.my;
        input.mx = kbm.mouseStageX;
        input.my = kbm.mouseStageY;
        input.inside = kbm.mouseInsideStage;

        if (allowMenuPointerEscape && (touch.uiHeld || touch.uiPressed || touch.uiReleased)) {
            input.uiX = touch.uiX;
            input.uiY = touch.uiY;
            input.uiDx = touch.uiDx;
            input.uiDy = touch.uiDy;
            input.uiInside = touch.uiInside;
            input.uiHeld = touch.uiHeld;
            input.uiPressed = touch.uiPressed;
            input.uiReleased = touch.uiReleased;
            input.uiRightPressed = false;
            return;
        }

        input.uiX = kbm.mouseStageX;
        input.uiY = kbm.mouseStageY;
        input.uiDx = input.mdx;
        input.uiDy = input.mdy;
        input.uiInside = kbm.mouseInsideStage;
        input.uiHeld = kbm.mouseLeft && kbm.mouseInsideStage;
        input.uiPressed = kbm.mouseLeftPressed && kbm.mouseInsideStage;
        input.uiReleased = kbm.mouseLeftReleased;
        input.uiRightPressed = kbm.mouseRightPressed && kbm.mouseInsideStage;
    }
}
