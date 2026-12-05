/**
 * 《向西守望》Web 浏览器目标（全三模：键鼠 + 触屏 + 手柄 + 横竖屏自适应）。
 *
 * 与 Android 共用 TriModeInputDriver（Minecraft 基岩版式 Last-Active-Wins 热切、
 * 原生 onMouseMove + fromMouse 隔离假鼠标、同帧重同步零闪烁、横竖屏非触控隐藏虚拟控件）。
 */

import {
    TriModeInputDriver,
    TRI_MODE_SETTINGS_ROWS_WEB,
    triAdaptHintSentence,
    triAdaptWorldKeyTag,
    triApplySettingsDelta,
    triControlsGuideRows,
    triKeyTagFor,
    triSettingsHeaderSummary,
    triSettingsValueText,
} from "Script/watch/input/tri_mode_driver";
import { computeAdaptiveViewport, triggerMobileHaptics } from "Script/watch/platform_mobile";
import { MODE_PREF_ORDER, modePauseBadgeOf } from "Script/watch/controls_config";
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

export const TARGET: TargetRuntime = {
    id: "web",
    supportsKbm: true,
    supportsTouch: true,
    supportsGamepad: true,
    supportsPortrait: true,
    defaultInputMode: "kbm",
    supportedModes: ["kbm", "touch", "gamepad"],
    modePrefOrder: MODE_PREF_ORDER,
    controlsGuideTabs: [
        { mode: "kbm", label: "键鼠" },
        { mode: "gamepad", label: "手柄" },
        { mode: "touch", label: "触屏" },
    ],

    getPlatformCaps(): PlatformCaps {
        const cfg = getReleaseConfig();
        return {
            kind: "web",
            target: "web",
            isDesktop: false,
            isMobile: false,
            isWeb: true,
            isStandaloneAndroidApk: false,
            canToggleFullscreen: true,
            canQuit: false,
            hasBackButton: false,
            supportsHaptics: false,
            needsAudioUnlock: true,
            isRelease: cfg !== undefined && cfg.isRelease === true,
            defaultInputMode: "kbm",
            defaultAspectMode: "standard16x9",
        };
    },

    canToggleFullscreen(): boolean {
        return true;
    },

    canQuitApp(): boolean {
        return false;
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
        if (mode === "touch") return "轻触跳过";
        if (mode === "gamepad") return triKeyTagFor("confirm", "gamepad", layout) + " / START  跳过";
        return "点击 / ESC / SPACE  跳过";
    },

    titleFooterHint(mode: InputMode, layout: GamepadLayout): string {
        if (mode === "gamepad") {
            return "左摇杆 / 十字键择项   ·   " + triKeyTagFor("confirm", "gamepad", layout) + " 或点选启程";
        }
        if (mode === "touch") return "轻触择项启程   ·   支持键鼠与手柄";
        return "上下/滚轮择项   ·   回车或左键启程";
    },

    chapterFooterHint(mode: InputMode, confirmTag: string): string {
        if (mode === "gamepad") return "摇杆/十字键选择   ·   " + confirmTag + " 或点选进入";
        if (mode === "touch") return "轻触驿站预览   ·   再点或轻触入此卷章";
        return "方向键/滚轮选择   ·   回车或左键进入   ·   Esc/右键返回";
    },

    pauseFooterHint(mode: InputMode, layout: GamepadLayout): string {
        if (mode === "gamepad") {
            return triKeyTagFor("back", "gamepad", layout) + " / START 续行   ·   " + triKeyTagFor("confirm", "gamepad", layout) + " 确认";
        }
        if (mode === "touch") return "轻触确认   ·   点「继续游戏」续行";
        return "Esc 续行   ·   滚轮/上下择项   ·   Enter 或左键确认";
    },

    settingsFooterHint(mode: InputMode, layout: GamepadLayout): string {
        if (mode === "gamepad") {
            return "左右或 " + triKeyTagFor("confirm", "gamepad", layout) + " 切换   ·   " + triKeyTagFor("back", "gamepad", layout) + " 返回暂停";
        }
        if (mode === "touch") return "轻触任意条目切换   ·   设置自动保存";
        return "←/→ · 滚轮 · 点击 ‹/› 调节   ·   Esc / 右键返回   ·   自动保存";
    },

    controlsFooterRightHint(mode: InputMode): string {
        if (mode === "gamepad") return "LB / RB 或左右切换键位图";
        if (mode === "touch") return "轻触右上页签切图 · 暂歇菜单可调操控设置";
        return "←/→ 切页   ·   F11 / Alt+Enter 全屏 · 鼠标右键返回";
    },

    epilogueFooterHint(mode: InputMode, layout: GamepadLayout): string {
        if (mode === "gamepad") {
            return triKeyTagFor("confirm", "gamepad", layout) + " 确认   ·   " + triKeyTagFor("back", "gamepad", layout) + " 返回标题";
        }
        if (mode === "touch") return "轻触任一入口继续";
        return "↑/↓ 或滚轮选择   ·   Enter / 左键确认   ·   Esc / 右键返回标题";
    },

    settingsRows(): SettingsRowDef[] {
        return TRI_MODE_SETTINGS_ROWS_WEB;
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
        return triSettingsValueText(rowId, settings, activeMode, "开（仅移动端生效）");
    },

    applySettingsDelta(
        rowId: string,
        delta: number,
        settings: ControlSettings,
        input: Input,
    ): "none" | "audio" | "back" | "control" | "display" | "assist" | "viewport" {
        return triApplySettingsDelta(rowId, delta, settings, input, false);
    },

    createDriver(settings: ControlSettings): TargetInputDriver {
        return new TriModeInputDriver(settings, {
            defaultMode: "kbm",
            showWebTopPills: true,
            canToggleFullscreen: true,
        });
    },
};
