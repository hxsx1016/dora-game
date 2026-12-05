/**
 * 《向西守望》移动端 / 掌机 / Web 共享安全区、竖屏掌机视口与震动工具。
 *
 * 注意：Windows 发行包不引入、不打包本模块。
 */

import { App, PlatformType, Rect, View } from "Dora";
import { SafeInsets, StageAspectMode, StageViewport } from "Script/watch/target_types";

const TARGET_ASPECT = 16 / 9;
const ASPECT_EPS = 0.006;

/** 判断舞台是否接近 KTR1/KTR2 等紧凑非 16:9 掌机屏（3:2 或 4:3）。 */
export function isCompactAspect(stageW: number, stageH: number): boolean {
    if (stageW <= 0 || stageH <= 0) return false;
    return (stageW / stageH) < 1.62;
}

/** 触发短促触觉微震动反馈（仅移动设备支持且用户开启震动时生效）。 */
export function triggerMobileHaptics(seconds: number, enabled: boolean): void {
    if (!enabled) {
        return;
    }
    const plat = App.platform;
    if (plat !== PlatformType.Android && plat !== PlatformType.iOS) {
        return;
    }
    if (typeof App.vibrate === "function") {
        try {
            App.vibrate(seconds);
        } catch {
            // 忽略不支持震动的模拟器或设备
        }
    }
}

/** 读取安全区内缩（容错无 safeArea 的旧引擎/测试环境，换算为 View 逻辑像素）。 */
export function readSafeInsets(fullW: number, fullH: number): SafeInsets {
    if (fullW <= 0 || fullH <= 0) {
        return { left: 0, right: 0, top: 0, bottom: 0 };
    }
    const appObj = App as unknown as { safeArea?: Rect.Type; visualSize?: { width: number; height: number } };
    const safe = appObj.safeArea;
    const vis = appObj.visualSize;
    if (safe === undefined || vis === undefined || vis.width <= 0 || vis.height <= 0) {
        return { left: 0, right: 0, top: 0, bottom: 0 };
    }
    if (safe.width <= 0 || safe.height <= 0) {
        return { left: 0, right: 0, top: 0, bottom: 0 };
    }
    // 旋转过渡瞬间若 visualSize 尚未同步翻面，跳过本帧旧方向安全区，避免把竖屏刘海错误套到横屏顶边
    if (Math.abs(fullW - fullH) > 32 && Math.abs(vis.width - vis.height) > 32
        && (fullW > fullH) !== (vis.width > vis.height)) {
        return { left: 0, right: 0, top: 0, bottom: 0 };
    }
    const sx = fullW / vis.width;
    const sy = fullH / vis.height;
    const left = Math.max(0, Math.min(fullW * 0.12, safe.x * sx));
    const right = Math.max(0, Math.min(fullW * 0.12, (vis.width - (safe.x + safe.width)) * sx));
    const bottom = Math.max(0, Math.min(fullH * 0.12, safe.y * sy));
    const top = Math.max(0, Math.min(fullH * 0.12, (vis.height - (safe.y + safe.height)) * sy));
    return {
        left: Math.round(left),
        right: Math.round(right),
        top: Math.round(top),
        bottom: Math.round(bottom),
    };
}

function buildLandscapeViewport(
    w: number,
    h: number,
    safe: SafeInsets,
    aspectMode: StageAspectMode = "standard16x9",
): StageViewport {
    let stageX = 0;
    let stageY = 0;
    let stageW = w;
    let stageH = h;
    if (aspectMode !== "fill") {
        const aspect = w / h;
        if (aspect > TARGET_ASPECT + ASPECT_EPS) {
            stageH = h;
            stageW = Math.min(w, Math.round(h * TARGET_ASPECT));
            stageX = Math.round((w - stageW) * 0.5);
        } else if (aspect < TARGET_ASPECT - ASPECT_EPS) {
            stageW = w;
            stageH = Math.min(h, Math.round(w / TARGET_ASPECT));
            stageY = Math.round((h - stageH) * 0.5);
        }
    }
    const uiScale = Math.max(0.25, Math.min(stageW / 1280, stageH / 720));
    const rightMargin = w - (stageX + stageW);
    const topMargin = h - (stageY + stageH);
    const safeUi: SafeInsets = {
        left: Math.min(140, Math.max(0, safe.left - stageX) / uiScale),
        right: Math.min(140, Math.max(0, safe.right - rightMargin) / uiScale),
        top: Math.min(90, Math.max(0, safe.top - topMargin) / uiScale),
        bottom: Math.min(90, Math.max(0, safe.bottom - stageY) / uiScale),
    };
    return {
        fullW: w,
        fullH: h,
        stageX,
        stageY,
        stageW,
        stageH,
        deckH: 0,
        topBarH: 0,
        isPortrait: false,
        portraitScale: 1,
        uiScale,
        uiW: stageW / uiScale,
        uiH: stageH / uiScale,
        safe,
        safeUi,
        portraitUi: false,
        uiFullScale: uiScale,
        uiFullW: stageW / uiScale,
        uiFullH: stageH / uiScale,
        infoBandY0: 0,
        infoBandY1: 0,
        controlDeckTop: 0,
    };
}

/** 仅横屏安全区视口计算（用于安卓掌机等锁定横屏设备，零竖屏分支）。 */
export function computeLandscapeSafeViewport(
    fullW: number,
    fullH: number,
    aspectMode: StageAspectMode = "standard16x9",
): StageViewport {
    const w = Math.max(320, fullW > 0 ? fullW : View.size.width);
    const h = Math.max(180, fullH > 0 ? fullH : View.size.height);
    const safe = readSafeInsets(w, h);
    return buildLandscapeViewport(w, h, safe, aspectMode);
}

/** 计算竖屏覆盖层逻辑缩放：高 DPI 安卓全屏按 devicePixelRatio 放大，低 DPR 桌面/Web 平滑连续过渡（消除 w=720 断崖）。 */
function computePortraitScale(w: number): number {
    let dpr = 1;
    try {
        const rawDpr = App.devicePixelRatio;
        if (typeof rawDpr === "number" && rawDpr > 1.05) {
            dpr = Math.max(1, Math.min(4, rawDpr));
        }
    } catch {
        dpr = 1;
    }
    let viewMatchesBuffer = false;
    try {
        const bufW = App.bufferSize.width;
        if (bufW > 0 && Math.abs(w - bufW) <= 8) {
            viewMatchesBuffer = true;
        }
    } catch {
        viewMatchesBuffer = false;
    }
    if (dpr > 1.05 && (viewMatchesBuffer || w >= 640)) {
        return dpr;
    }
    if (w > 480) {
        return Math.max(1, Math.min(3.5, w / 480));
    }
    return 1;
}

/** 支持横竖屏自适应的视口计算（用于安卓手机/平板与 Web）。 */
export function computeAdaptiveViewport(
    fullW: number,
    fullH: number,
    aspectMode: StageAspectMode = "standard16x9",
): StageViewport {
    const w = Math.max(320, fullW > 0 ? fullW : View.size.width);
    const h = Math.max(180, fullH > 0 ? fullH : View.size.height);
    const safe = readSafeInsets(w, h);
    // 只要高度大于宽度即进入竖屏掌机布局，避免 1080x1100 等分屏/近方形折叠屏跌入横屏小按键区
    const isPortrait = h > w;

    if (!isPortrait) {
        return buildLandscapeViewport(w, h, safe, aspectMode);
    }

    const portraitScale = computePortraitScale(w);
    const uiFullScale = Math.max(0.5, portraitScale / 1.5);
    const uiFullW = w / uiFullScale;
    const uiFullH = h / uiFullScale;
    // 竖屏全屏 UI 生效门槛：足够高、够大的画布才启用；分屏 / 近方形折叠屏退回紧凑舞台布局。
    const portraitUi = (h / w) >= 1.35 && uiFullH >= 800 && uiFullW >= 480;
    if (!portraitUi) {
        return buildPortraitCompactViewport(w, h, safe, portraitScale);
    }

    const safeTop = Math.max(0, safe.top);
    const safeBottom = Math.max(0, safe.bottom);
    // 舞台：16:9 满宽、顶贴状态栏（顶部状态条并入舞台图层，不再单独占高）。
    const stageW = w;
    const stageH = Math.min(Math.round(w * 9 / 16), Math.max(120, h - safeTop - 40));
    const stageY = Math.max(0, h - safeTop - stageH);
    // 舞台下方「信息带 + 掌机操控台」：操控台固定 280~380dp 拇指预算，信息带吃剩余高度。
    const dpH = h / portraitScale;
    const availDp = Math.max(0, dpH - safeTop / portraitScale - stageH / portraitScale);
    let controlDp = Math.min(380, Math.max(160, Math.round(availDp * 0.62)));
    if (controlDp > availDp) {
        controlDp = availDp;
    }
    const infoDp = Math.max(0, availDp - controlDp);
    const controlDeckTop = Math.max(safeBottom, stageY - Math.round(infoDp * portraitScale));
    const uiScale = Math.max(0.25, Math.min(stageW / 1280, stageH / 720));
    const safeUi: SafeInsets = {
        left: Math.min(140, Math.max(0, safe.left) / uiScale),
        right: Math.min(140, Math.max(0, safe.right) / uiScale),
        top: 0,
        bottom: 0,
    };

    return {
        fullW: w,
        fullH: h,
        stageX: 0,
        stageY,
        stageW,
        stageH,
        deckH: stageY,
        topBarH: 0,
        isPortrait: true,
        portraitScale,
        uiScale,
        uiW: stageW / uiScale,
        uiH: stageH / uiScale,
        safe,
        safeUi,
        portraitUi: true,
        uiFullScale,
        uiFullW,
        uiFullH,
        infoBandY0: controlDeckTop,
        infoBandY1: stageY,
        controlDeckTop,
    };
}

/** 分屏 / 近方形竖屏的紧凑布局（沿用旧版掌机台公式，不做全屏 UI 重排）。 */
function buildPortraitCompactViewport(
    w: number,
    h: number,
    safe: SafeInsets,
    portraitScale: number,
): StageViewport {
    const availAfterSafe = Math.max(120, h - safe.top - safe.bottom);
    const topBarContentDp = Math.max(40, Math.min(52, Math.round((h / portraitScale) * 0.055)));
    const topBarContentH = Math.min(
        Math.round(topBarContentDp * portraitScale),
        Math.max(Math.round(32 * portraitScale), Math.round(availAfterSafe * 0.14)),
    );
    const topBarH = Math.min(Math.round(h * 0.30), Math.round(safe.top + topBarContentH));
    const availH = Math.max(100, h - topBarH);
    const desiredDeckH = Math.max(Math.round(safe.bottom + 148 * portraitScale), Math.round(h * 0.34));
    const minDeckH = Math.min(desiredDeckH, Math.round(availH * 0.54));
    const maxStageH = Math.max(80, availH - minDeckH);
    const ideal16x9H = Math.round(w * 9 / 16);
    const stageH = Math.min(ideal16x9H, maxStageH);
    const stageW = stageH < ideal16x9H ? Math.min(w, Math.round(stageH * 16 / 9)) : w;
    const stageX = Math.round((w - stageW) * 0.5);
    const stageY = Math.max(0, h - topBarH - stageH);
    const uiScale = Math.max(0.25, Math.min(stageW / 1280, stageH / 720));
    const rightMargin = w - (stageX + stageW);
    const safeUi: SafeInsets = {
        left: Math.min(140, Math.max(0, safe.left - stageX) / uiScale),
        right: Math.min(140, Math.max(0, safe.right - rightMargin) / uiScale),
        top: 0,
        bottom: 0,
    };
    return {
        fullW: w,
        fullH: h,
        stageX,
        stageY,
        stageW,
        stageH,
        deckH: stageY,
        topBarH,
        isPortrait: true,
        portraitScale,
        uiScale,
        uiW: stageW / uiScale,
        uiH: stageH / uiScale,
        safe,
        safeUi,
        portraitUi: false,
        uiFullScale: uiScale,
        uiFullW: stageW / uiScale,
        uiFullH: stageH / uiScale,
        infoBandY0: 0,
        infoBandY1: 0,
        controlDeckTop: 0,
    };
}

/** 把竖屏舞台视口换算为「全屏菜单/暂停」UI 视口（stage 覆盖整个 View，deck 归零）。 */
export function computeMenuViewport(vp: StageViewport): StageViewport {
    const scale = Math.max(0.25, vp.uiFullScale);
    const safe = vp.safe;
    return {
        fullW: vp.fullW,
        fullH: vp.fullH,
        stageX: 0,
        stageY: 0,
        stageW: vp.fullW,
        stageH: vp.fullH,
        deckH: 0,
        topBarH: 0,
        isPortrait: vp.isPortrait,
        portraitScale: vp.portraitScale,
        uiScale: scale,
        uiW: vp.uiFullW,
        uiH: vp.uiFullH,
        safe,
        safeUi: {
            left: Math.min(160, Math.max(0, safe.left) / scale),
            right: Math.min(160, Math.max(0, safe.right) / scale),
            top: Math.min(160, Math.max(0, safe.top) / scale),
            bottom: Math.min(160, Math.max(0, safe.bottom) / scale),
        },
        portraitUi: false,
        uiFullScale: scale,
        uiFullW: vp.uiFullW,
        uiFullH: vp.uiFullH,
        infoBandY0: 0,
        infoBandY1: 0,
        controlDeckTop: 0,
    };
}

/** 将全屏 View 坐标（左下原点）换算为主舞台局部坐标。 */
export function viewToStage(
    viewX: number,
    viewY: number,
    vp: StageViewport,
): { x: number; y: number; inside: boolean } {
    const x = viewX - vp.stageX;
    const y = viewY - vp.stageY;
    return {
        x,
        y,
        inside: x >= 0 && x <= vp.stageW && y >= 0 && y <= vp.stageH,
    };
}
