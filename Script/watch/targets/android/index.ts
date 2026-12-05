/**
 * 《向西守望》Android 通用目标（触屏 + 键鼠 + 手柄全三模，支持横竖屏自适应）。
 *
 * 特性：
 * - 与 Web 共用 TriModeInputDriver（Minecraft 基岩版式 Last-Active-Wins 热切、同帧重同步零闪烁）；
 * - 默认触屏模式，连接外接 USB/蓝牙键鼠、平板键盘保护套或游戏手柄时触发即实时切换对应操作模式；
 * - 键鼠 / 手柄模式下横竖屏均自动隐藏虚拟摇杆与触控按钮，轻触屏幕即刻切回触屏操控台；
 * - 执器要诀含「触屏 / 键鼠 / 手柄」三页签；操作模式循环「自动 / 键鼠 / 触屏 / 手柄」。
 */

import { App } from "Dora";
import {
    TriModeInputDriver,
    TRI_MODE_SETTINGS_ROWS_ANDROID,
    triAdaptHintSentence,
    triAdaptWorldKeyTag,
    triApplySettingsDelta,
    triControlsGuideRows,
    triKeyTagFor,
    triSettingsHeaderSummary,
    triSettingsValueText,
} from "Script/watch/input/tri_mode_driver";
import { computeAdaptiveViewport, triggerMobileHaptics } from "Script/watch/platform_mobile";
import { ANDROID_MODE_PREF_ORDER, modePauseBadgeOf } from "Script/watch/controls_config";
import type { Input } from "Script/watch/input";
import {
    ControlSettings,
    ControlsGuidePage,
    GamepadLayout,
    InputMode,
    KeyActionId,
    PlatformCaps,
    SettingsRowDef,
    StageAspectMode,
    StageViewport,
    TargetInputDriver,
    TargetRuntime,
    getReleaseConfig,
} from "Script/watch/target_types";

function isStandaloneApk(): boolean {
    const cfg = getReleaseConfig();
    return cfg !== undefined && cfg.platform === "Android";
}

export const TARGET: TargetRuntime = {
    id: "android",
    supportsKbm: true,
    supportsTouch: true,
    supportsGamepad: true,
    supportsPortrait: true,
    defaultInputMode: "touch",
    supportedModes: ["touch", "kbm", "gamepad"],
    modePrefOrder: ANDROID_MODE_PREF_ORDER,
    controlsGuideTabs: [
        { mode: "touch", label: "触屏" },
        { mode: "kbm", label: "键鼠" },
        { mode: "gamepad", label: "手柄" },
    ],

    getPlatformCaps(): PlatformCaps {
        const standaloneApk = isStandaloneApk();
        const cfg = getReleaseConfig();
        return {
            kind: "android",
            target: "android",
            isDesktop: false,
            isMobile: true,
            isWeb: false,
            isStandaloneAndroidApk: standaloneApk,
            canToggleFullscreen: false,
            canQuit: standaloneApk,
            hasBackButton: true,
            supportsHaptics: typeof App.vibrate === "function",
            needsAudioUnlock: false,
            isRelease: cfg !== undefined && cfg.isRelease === true,
            defaultInputMode: "touch",
            // 安卓手机/平板：默认铺满全屏（20:9 横屏不再两侧留黑边）；仍可在设置里切回标准 16:9。
            defaultAspectMode: "fill",
        };
    },

    canToggleFullscreen(): boolean {
        return false;
    },

    canQuitApp(): boolean {
        return isStandaloneApk();
    },

    isReleaseMode(): boolean {
        const cfg = getReleaseConfig();
        return cfg !== undefined && cfg.isRelease === true;
    },

    computeStageViewport(fullW: number, fullH: number, aspectMode?: StageAspectMode): StageViewport {
        return computeAdaptiveViewport(fullW, fullH, aspectMode);
    },

    triggerHaptics(seconds: number, enabled: boolean): void {
        triggerMobileHaptics(seconds, enabled);
    },

    keyTagFor(action: KeyActionId, mode: InputMode, layout: GamepadLayout): string {
        return triKeyTagFor(action, mode, layout);
    },

    adaptWorldKeyTag(rawKeyTag: string, mode: InputMode, _layout: GamepadLayout): string {
        return triAdaptWorldKeyTag(rawKeyTag, mode);
    },

    adaptHintSentence(text: string, mode: InputMode, layout: GamepadLayout): string {
        return triAdaptHintSentence(text, mode, layout);
    },

    controlsGuideRows(tab: InputMode): ControlsGuidePage {
        return triControlsGuideRows(tab);
    },

    splashSkipHint(mode: InputMode, layout: GamepadLayout): string {
        if (mode === "gamepad") {
            return triKeyTagFor("confirm", "gamepad", layout) + " / START  跳过";
        }
        if (mode === "kbm") {
            return "点击 / ESC / SPACE  跳过";
        }
        return "轻触跳过";
    },

    titleFooterHint(mode: InputMode, layout: GamepadLayout): string {
        if (mode === "gamepad") {
            return "左摇杆 / 十字键择项   ·   " + triKeyTagFor("confirm", "gamepad", layout) + " 或点选启程";
        }
        if (mode === "kbm") {
            return "上下/滚轮择项   ·   回车或左键启程";
        }
        return isStandaloneApk()
            ? "轻触择项启程   ·   双击返回键退出"
            : "轻触择项启程   ·   支持触屏、键鼠与手柄";
    },

    chapterFooterHint(mode: InputMode, confirmTag: string): string {
        if (mode === "gamepad") {
            return "摇杆/十字键选择   ·   " + confirmTag + " 或点选进入";
        }
        if (mode === "kbm") {
            return "方向键/滚轮选择   ·   回车或左键进入   ·   Esc/右键返回";
        }
        return "轻触驿站预览   ·   再点或轻触入此卷章";
    },

    pauseFooterHint(mode: InputMode, layout: GamepadLayout): string {
        if (mode === "gamepad") {
            return triKeyTagFor("back", "gamepad", layout) + " / START 续行   ·   " + triKeyTagFor("confirm", "gamepad", layout) + " 确认";
        }
        if (mode === "kbm") {
            return "Esc 续行   ·   滚轮/上下择项   ·   Enter 或左键确认";
        }
        return "轻触确认   ·   点「继续游戏」续行";
    },

    settingsFooterHint(mode: InputMode, layout: GamepadLayout): string {
        if (mode === "gamepad") {
            return "左右或 " + triKeyTagFor("confirm", "gamepad", layout) + " 切换   ·   " + triKeyTagFor("back", "gamepad", layout) + " 返回暂停";
        }
        if (mode === "kbm") {
            return "←/→ · 滚轮 · 点击 ‹/› 调节   ·   Esc / 右键返回   ·   自动保存";
        }
        return "轻触任意条目切换   ·   设置自动保存";
    },

    controlsFooterRightHint(mode: InputMode): string {
        if (mode === "gamepad") return "LB / RB 或左右切换键位图";
        if (mode === "kbm") return "←/→ 切页   ·   外接键鼠实时热切 · 鼠标右键返回";
        return "轻触右上页签切图 · 暂歇菜单可调操控设置";
    },

    epilogueFooterHint(mode: InputMode, layout: GamepadLayout): string {
        if (mode === "gamepad") {
            return triKeyTagFor("confirm", "gamepad", layout) + " 确认   ·   " + triKeyTagFor("back", "gamepad", layout) + " 返回标题";
        }
        if (mode === "kbm") {
            return "↑/↓ 或滚轮选择   ·   Enter / 左键确认   ·   Esc / 右键返回标题";
        }
        return "轻触任一入口继续";
    },

    settingsRows(): SettingsRowDef[] {
        return TRI_MODE_SETTINGS_ROWS_ANDROID;
    },

    settingsPauseLabel(settings: ControlSettings): string {
        return "操控设置 · " + modePauseBadgeOf(settings.modePref);
    },

    settingsHeaderTitle(): string {
        return "操控与声音";
    },

    settingsHeaderSummary(activeMode: InputMode, settings?: ControlSettings): string {
        return triSettingsHeaderSummary(activeMode, settings);
    },

    settingsValueText(rowId: string, settings: ControlSettings, activeMode: InputMode): string {
        return triSettingsValueText(rowId, settings, activeMode, "开");
    },

    applySettingsDelta(
        rowId: string,
        delta: number,
        settings: ControlSettings,
        input: Input,
    ): "none" | "audio" | "back" | "control" | "display" | "assist" | "viewport" {
        return triApplySettingsDelta(rowId, delta, settings, input, true);
    },

    createDriver(settings: ControlSettings): TargetInputDriver {
        return new TriModeInputDriver(settings, {
            defaultMode: "touch",
            showWebTopPills: false,
            canToggleFullscreen: false,
        });
    },
};
