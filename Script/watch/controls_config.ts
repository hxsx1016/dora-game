/**
 * 《向西守望》统一配置持久化（便携版 saves/settings.ini，常规端 watch-save/controls.txt）。
 *
 * 保持与旧版 controls.txt / touch.txt / gamepad.txt 的完全兼容，
 * 各端只向玩家展示与修改本端支持的设置项，落盘时采用 .tmp 回读校验原子替换并保留全部字段防跨端覆盖丢失。
 */

import { Content } from "Dora";
import {
    ControlSettings,
    GamepadLayout,
    InputMode,
    InputModePref,
    StageAspectMode,
    TOUCH_OPACITY_STEPS,
    TOUCH_SCALE_STEPS,
    VOLUME_STEPS,
    getReleaseConfig,
} from "Script/watch/target_types";

export {
    ControlSettings,
    GamepadLayout,
    InputMode,
    InputModePref,
    StageAspectMode,
    TOUCH_OPACITY_STEPS,
    TOUCH_SCALE_STEPS,
    VOLUME_STEPS,
};

export const MODE_PREF_ORDER: InputModePref[] = ["auto", "kbm", "touch", "gamepad"];
export const ANDROID_MODE_PREF_ORDER: InputModePref[] = ["auto", "touch", "kbm", "gamepad"];

const DEFAULT_CONTROLS_FILE = "watch-save/controls.txt";
const PORTABLE_SETTINGS_FILE = "settings.ini";
const LEGACY_TOUCH_FILE = "watch-save/touch.txt";
const LEGACY_GAMEPAD_FILE = "watch-save/gamepad.txt";

let customControlsFile = "";

function isPortableLayout(): boolean {
    const cfg = getReleaseConfig();
    return cfg !== undefined && cfg.saveLayout === "portable";
}

export function setControlSettingsFile(path: string): void {
    customControlsFile = path;
}

export function getControlSettingsFile(): string {
    if (customControlsFile !== "") {
        return customControlsFile;
    }
    return isPortableLayout() ? PORTABLE_SETTINGS_FILE : DEFAULT_CONTROLS_FILE;
}

function isAbsolutePath(p: string): boolean {
    if (p.length === 0) return false;
    if (p.charAt(0) === "/" || p.charAt(0) === "\\") return true;
    return p.length >= 2 && p.charAt(1) === ":";
}

function resolvePath(rel: string): string {
    if (isAbsolutePath(rel)) {
        return rel;
    }
    const base = Content.writablePath;
    const sep = base.indexOf("\\") >= 0 && base.indexOf("/") < 0 ? "\\" : "/";
    const normRel = sep === "\\" ? rel.split("/").join("\\") : rel;
    const trimmed = (base.endsWith("/") || base.endsWith("\\")) ? base.slice(0, -1) : base;
    return trimmed + sep + normRel;
}

function parentDirOf(p: string): string {
    let i = p.length - 1;
    for (; i >= 0; i--) {
        const ch = p.charAt(i);
        if (ch === "/" || ch === "\\") {
            return p.slice(0, i);
        }
    }
    return "";
}

export function defaultControlSettings(): ControlSettings {
    return {
        modePref: "auto",
        aimAssist: true,
        crouchToggle: false,
        gamepadLayout: "xbox",
        deadzoneLeft: 0.22,
        deadzoneRight: 0.18,
        touchOpacity: 0.78,
        touchScale: 1.0,
        haptics: true,
        masterVol: 1.0,
        bgmVol: 0.8,
        sfxVol: 0.9,
        voiceVol: 1.0,
        fullscreen: false,
        winWidth: 0,
        winHeight: 0,
        muted: false,
        assistHints: true,
        aspectMode: "standard16x9",
        aspectModeExplicit: false,
        tutorialPrompted: false,
        reloadTipSeen: false,
        craftTipSeen: false,
    };
}

function readBool(value: string, fallback: boolean): boolean {
    if (value === "1" || value === "true") return true;
    if (value === "0" || value === "false") return false;
    return fallback;
}

function applyKvLines(raw: string, out: ControlSettings): void {
    const lines = raw.split("\n");
    let sawAspectMode = false;
    let sawAspectModeExplicit = false;
    let i = 0;
    for (i = 0; i < lines.length; i++) {
        const line = lines[i].trim();
        if (line === "" || line.charAt(0) === "#" || line.charAt(0) === ";") continue;
        const eq = line.indexOf("=");
        if (eq <= 0) continue;
        const k = line.slice(0, eq).trim();
        const v = line.slice(eq + 1).trim();
        if (v === "") continue;
        if (k === "modePref") {
            if (v === "auto" || v === "kbm" || v === "touch" || v === "gamepad") {
                out.modePref = v;
            }
        } else if (k === "aimAssist") {
            out.aimAssist = readBool(v, out.aimAssist);
        } else if (k === "crouchToggle") {
            out.crouchToggle = readBool(v, out.crouchToggle);
        } else if (k === "gamepadLayout" || k === "layout") {
            if (v === "xbox" || v === "nintendo") out.gamepadLayout = v;
        } else if (k === "deadzoneLeft") {
            const n = Number(v);
            if (n >= 0.08 && n <= 0.45) out.deadzoneLeft = n;
        } else if (k === "deadzoneRight") {
            const n = Number(v);
            if (n >= 0.08 && n <= 0.45) out.deadzoneRight = n;
        } else if (k === "touchOpacity" || k === "opacity") {
            const n = Number(v);
            if (n >= 0.3 && n <= 1.0) out.touchOpacity = n;
        } else if (k === "touchScale" || k === "scale") {
            const n = Number(v);
            if (n >= 0.75 && n <= 1.35) out.touchScale = n;
        } else if (k === "haptics") {
            out.haptics = readBool(v, out.haptics);
        } else if (k === "masterVol") {
            const n = Number(v);
            if (n >= 0 && n <= 1) out.masterVol = n;
        } else if (k === "bgmVol") {
            const n = Number(v);
            if (n >= 0 && n <= 1) out.bgmVol = n;
        } else if (k === "sfxVol") {
            const n = Number(v);
            if (n >= 0 && n <= 1) out.sfxVol = n;
        } else if (k === "voiceVol") {
            const n = Number(v);
            if (n >= 0 && n <= 1) out.voiceVol = n;
        } else if (k === "fullscreen") {
            out.fullscreen = readBool(v, out.fullscreen);
        } else if (k === "winWidth") {
            const n = Math.round(Number(v));
            if (n >= 640 && n <= 7680) out.winWidth = n;
        } else if (k === "winHeight") {
            const n = Math.round(Number(v));
            if (n >= 360 && n <= 4320) out.winHeight = n;
        } else if (k === "muted") {
            out.muted = readBool(v, out.muted);
        } else if (k === "assistHints") {
            out.assistHints = readBool(v, out.assistHints);
        } else if (k === "aspectMode") {
            if (v === "standard16x9" || v === "fill") {
                out.aspectMode = v;
                sawAspectMode = true;
            }
        } else if (k === "aspectModeExplicit") {
            out.aspectModeExplicit = readBool(v, out.aspectModeExplicit);
            sawAspectModeExplicit = true;
        } else if (k === "tutorialPrompted") {
            out.tutorialPrompted = readBool(v, out.tutorialPrompted);
        } else if (k === "reloadTipSeen") {
            out.reloadTipSeen = readBool(v, out.reloadTipSeen);
        } else if (k === "craftTipSeen") {
            out.craftTipSeen = readBool(v, out.craftTipSeen);
        }
    }
    // 兼容旧版未写 aspectModeExplicit 的配置文件：旧版默认是 standard16x9，因此若旧档已含 aspectMode=fill
    // 说明用户曾手动切到铺满，应保留显式意图，避免被新端默认策略静默覆盖。
    if (sawAspectMode && !sawAspectModeExplicit && out.aspectMode === "fill") {
        out.aspectModeExplicit = true;
    }
}

function readSettingsText(path: string): string | undefined {
    if (!Content.exist(path) || Content.isdir(path)) return undefined;
    const raw = Content.load(path);
    return raw !== undefined && raw.trim() !== "" ? raw : undefined;
}

export function loadControlSettings(): ControlSettings {
    const out = defaultControlSettings();
    try {
        const mainPath = resolvePath(getControlSettingsFile());
        const raw = readSettingsText(mainPath) ?? readSettingsText(mainPath + ".tmp");
        if (raw !== undefined) {
            applyKvLines(raw, out);
            return out;
        }
        if (customControlsFile === "") {
            if (isPortableLayout()) {
                const legacy = readSettingsText(resolvePath(DEFAULT_CONTROLS_FILE));
                if (legacy !== undefined) {
                    applyKvLines(legacy, out);
                    return out;
                }
            }
            for (const file of [LEGACY_TOUCH_FILE, LEGACY_GAMEPAD_FILE]) {
                const legacy = readSettingsText(resolvePath(file));
                if (legacy !== undefined) applyKvLines(legacy, out);
            }
        }
    } catch {
        // 读取配置失败时回退默认值
    }
    return out;
}

export function saveControlSettings(s: ControlSettings): void {
    try {
        const target = resolvePath(getControlSettingsFile());
        const dir = parentDirOf(target);
        if (dir !== "" && !Content.exist(dir)) {
            Content.mkdir(dir);
        }
        const text =
            "modePref=" + s.modePref + "\n"
            + "aimAssist=" + (s.aimAssist ? "1" : "0") + "\n"
            + "crouchToggle=" + (s.crouchToggle ? "1" : "0") + "\n"
            + "gamepadLayout=" + s.gamepadLayout + "\n"
            + "deadzoneLeft=" + s.deadzoneLeft.toFixed(2) + "\n"
            + "deadzoneRight=" + s.deadzoneRight.toFixed(2) + "\n"
            + "touchOpacity=" + s.touchOpacity.toFixed(2) + "\n"
            + "touchScale=" + s.touchScale.toFixed(2) + "\n"
            + "haptics=" + (s.haptics ? "1" : "0") + "\n"
            + "masterVol=" + s.masterVol.toFixed(2) + "\n"
            + "bgmVol=" + s.bgmVol.toFixed(2) + "\n"
            + "sfxVol=" + s.sfxVol.toFixed(2) + "\n"
            + "voiceVol=" + s.voiceVol.toFixed(2) + "\n"
            + "fullscreen=" + (s.fullscreen ? "1" : "0") + "\n"
            + "winWidth=" + Math.round(s.winWidth) + "\n"
            + "winHeight=" + Math.round(s.winHeight) + "\n"
            + "muted=" + (s.muted ? "1" : "0") + "\n"
            + "assistHints=" + (s.assistHints ? "1" : "0") + "\n"
            + "aspectMode=" + s.aspectMode + "\n"
            + "aspectModeExplicit=" + (s.aspectModeExplicit ? "1" : "0") + "\n"
            + "tutorialPrompted=" + (s.tutorialPrompted ? "1" : "0") + "\n"
            + "reloadTipSeen=" + (s.reloadTipSeen ? "1" : "0") + "\n"
            + "craftTipSeen=" + (s.craftTipSeen ? "1" : "0") + "\n";
        const tmp = target + ".tmp";
        if (Content.isdir(tmp) || Content.isdir(target)) return;
        // 若临时件是仅有的配置，先恢复旧内容，再复用该路径。
        if (Content.exist(tmp) && readSettingsText(target) === undefined) {
            const previous = readSettingsText(tmp);
            if (previous !== undefined && (!Content.copy(tmp, target) || Content.load(target) !== previous)) return;
        }
        if (!Content.save(tmp, text)) return;
        const readBack = Content.load(tmp);
        if (readBack !== undefined && readBack.split("\r\n").join("\n") === text) {
            Content.move(tmp, target);
        }
    } catch {
        // 只读环境下静默忽略落盘失败
    }
}

export function nextPrefInList(cur: InputModePref, list: InputModePref[], delta: number = 1): InputModePref {
    if (list.length === 0) return "auto";
    const idx = list.indexOf(cur);
    const base = idx >= 0 ? idx : 0;
    const len = list.length;
    return list[(base + delta + len) % len];
}

export function nextModePref(cur: InputModePref, delta: number = 1): InputModePref {
    return nextPrefInList(cur, MODE_PREF_ORDER, delta);
}

export function nextStepValue(cur: number, steps: number[], delta: number = 1): number {
    let bestIdx = 0;
    let bestDist = 999;
    let i = 0;
    for (i = 0; i < steps.length; i++) {
        const d = Math.abs(steps[i] - cur);
        if (d < bestDist) {
            bestDist = d;
            bestIdx = i;
        }
    }
    const len = steps.length;
    return steps[(bestIdx + delta + len) % len];
}

export function modePrefLabelOf(pref: InputModePref): string {
    if (pref === "kbm") return "键鼠";
    if (pref === "touch") return "触屏";
    if (pref === "gamepad") return "手柄";
    return "自动";
}

export function modeLockLabelOf(pref: InputModePref): string {
    return pref === "auto" ? "关（自动切换）" : "开（已锁定）";
}

export function modePauseBadgeOf(pref: InputModePref): string {
    return pref === "auto" ? "自动" : ("锁定" + modePrefLabelOf(pref));
}

export function inputModeLabelOf(mode: InputMode): string {
    if (mode === "touch") return "触屏";
    if (mode === "gamepad") return "手柄";
    return "键鼠";
}

export function layoutLabelOf(layout: GamepadLayout): string {
    return layout === "nintendo" ? "日系 B确认" : "标准 A确认";
}

export function aspectModeLabelOf(mode: StageAspectMode): string {
    return mode === "fill" ? "铺满全屏" : "标准 16:9";
}

export function opacityLabelOf(opacity: number): string {
    if (opacity <= 0.62) return "轻";
    if (opacity >= 0.88) return "浓";
    return "中";
}

export function scaleLabelOf(scale: number): string {
    if (scale <= 0.93) return "小";
    if (scale >= 1.07) return "大";
    return "中";
}

export function volumeLabelOf(vol: number): string {
    const pct = Math.round(Math.max(0, Math.min(1, vol)) * 100);
    return pct <= 0 ? "静音" : (pct + "%");
}

/** 手柄摇杆死区档位（仅左摇杆可调，右摇杆自动取左摇杆 -0.04，用于掌机漂移手柄自救）。 */
export const DEADZONE_STEPS: number[] = [0.10, 0.14, 0.18, 0.22, 0.28];

export function deadzoneLabelOf(value: number): string {
    const pct = Math.round(Math.max(0, Math.min(0.45, value)) * 100);
    if (pct >= 26) return pct + "% · 大";
    if (pct <= 12) return pct + "% · 小";
    return pct + "% · 标准";
}

export function nextClampedStepValue(cur: number, steps: number[], delta: number = 1): number {
    let bestIdx = 0;
    let bestDist = 999;
    let i = 0;
    for (i = 0; i < steps.length; i++) {
        const d = Math.abs(steps[i] - cur);
        if (d < bestDist) {
            bestDist = d;
            bestIdx = i;
        }
    }
    const clamped = Math.max(0, Math.min(steps.length - 1, bestIdx + delta));
    return steps[clamped];
}

export function applyVolumeSetting(
    rowId: string,
    delta: number,
    s: ControlSettings,
    wrap: boolean = false,
): boolean {
    const stepFn = wrap ? nextStepValue : nextClampedStepValue;
    if (rowId === "masterVol") {
        s.masterVol = stepFn(s.masterVol, VOLUME_STEPS, delta);
        saveControlSettings(s);
        return true;
    }
    if (rowId === "bgmVol") {
        s.bgmVol = stepFn(s.bgmVol, VOLUME_STEPS, delta);
        saveControlSettings(s);
        return true;
    }
    if (rowId === "sfxVol") {
        s.sfxVol = stepFn(s.sfxVol, VOLUME_STEPS, delta);
        saveControlSettings(s);
        return true;
    }
    if (rowId === "voiceVol") {
        s.voiceVol = stepFn(s.voiceVol, VOLUME_STEPS, delta);
        saveControlSettings(s);
        return true;
    }
    return false;
}

export function volumeSettingText(rowId: string, s: ControlSettings): string {
    if (rowId === "masterVol") return volumeLabelOf(s.masterVol);
    if (rowId === "bgmVol") return volumeLabelOf(s.bgmVol);
    if (rowId === "sfxVol") return volumeLabelOf(s.sfxVol);
    if (rowId === "voiceVol") return volumeLabelOf(s.voiceVol);
    return "";
}
