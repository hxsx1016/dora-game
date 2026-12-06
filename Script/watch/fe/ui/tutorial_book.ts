/**
 * 《向西守望》4 页动态小剧场新手图解 + 局内随用随教轻示范卡（tutorial_book.ts）。
 *
 * 设计要点：
 * - 严格保持四端隔离：零引入 touch_* / gamepad_core / tri_mode_* / platform_mobile，
 *   仅按纯 InputMode 枚举与 TargetRuntime.controlsGuideTabs 动态渲染对应端图示与键帽；
 * - 4 页视觉优先体系（砍掉长文卡片，全页实机精灵循环动画，每页正文约 45~60 字，零中后期剧透）：
 *   1. 一 按键：大画幅引线直标键鼠 / 手柄 / 触屏图 + 右侧互动动作预览窗（悬停/点击/上下键即时演练动作）；
 *   2. 二 走位：2.5D 透视路面实机绕障动画（遇木栏按 W/上推切里侧绕过）+ 角色印章/视野内外路标动效图例；
 *   3. 三 周戍：左侧大画幅「背靠掩体挡枪 ✓ vs 正面暴露 ✕」实机动画对比 + 右侧翻滚反击 / 推车与连按两下安抚；
 *   4. 四 小满：左侧三档脚步声圈 + 真实蹲伏钻桌底动画 + 右侧瓶架投瓶砸铁盆双响引开守卫实机演示。
 * - 随用随教轻示范卡（JitTipCardRenderer）：
 *   - 「reload」：首次进入护送段（reloadPuzzle）且选完本领后在右侧非阻塞浮现 3×3 换弹盘动态示范（可点切三纹样）；
 *   - 「craft」：首次走近第三段山腰工台时在右侧非阻塞浮现筹码→引路灯铳/回声铳对照轻卡；
 *   - 局内暂歇打开新手教程且处于护送段/已解锁换弹时，右下角提供「换弹图解」速查入口。
 */

import { Color, DrawNode, Rect, TextAlign, Vec2 } from "Dora";
import { AssetSlotHost } from "Script/watch/fe/assets";
import {
    PALETTE,
    RGBA,
    drawDiamond,
    drawFiligreeCorners,
    drawHairline,
    drawSilkKeycap,
    fillRadialGlow,
    toColor,
} from "Script/watch/fe/theme";
import { drawReloadPatternGlyph } from "Script/watch/fe/ui/reload_glyph";
import { TextPool } from "Script/watch/fe/ui/textpool";
import { getActiveTarget } from "Script/watch/target";
import { GamepadLayout, InputMode, SafeInsets } from "Script/watch/target_types";

export type TutorialBookResult = "none" | "back" | "startTutorial";

export type TutorialActionId = "move" | "cover" | "fire" | "interact" | "jump" | "crouch";

export interface TutorialBookInput {
    dt: number;
    left: boolean;
    right: boolean;
    up: boolean;
    down: boolean;
    confirm: boolean;
    back: boolean;
    prevTab: boolean;
    nextTab: boolean;
    click: boolean;
    rightClick: boolean;
    inside: boolean;
    pointer: Vec2.Type;
    wheelY: number;
    swipeLeft: boolean;
    swipeRight: boolean;
    mode: InputMode;
    layout: GamepadLayout;
    safe: SafeInsets;
    /** 局内暂歇查阅且处于护送段/已学换弹时，允许一键展开 3×3 换弹速查浮层 */
    allowReloadCheatSheet?: boolean;
}

export const TUTORIAL_BOOK_PAGES = [
    { id: "controls", shortTitle: "一 按键", fullTitle: "按键速查 · 点击或悬停看动作" },
    { id: "basics", shortTitle: "二 走位", fullTitle: "切道绕路与看懂路标" },
    { id: "combat", shortTitle: "三 周戍", fullTitle: "挡枪、反击与照看小满" },
    { id: "stealth", shortTitle: "四 小满", fullTitle: "轻步钻桌与丢瓶引怪" },
] as const;

interface ActionPreviewSpec {
    id: TutorialActionId;
    title: string;
    shortNote: string;
    accent: RGBA;
}

const ACTION_SPECS: readonly ActionPreviewSpec[] = [
    { id: "move", title: "移动与切道", shortNote: "左右赶路 · 上下绕障", accent: PALETTE.cyanCore },
    { id: "cover", title: "贴掩体 / 轻步", shortNote: "周戍挡枪 · 小满放轻步", accent: PALETTE.emerald },
    { id: "fire", title: "射击 / 丢瓶", shortNote: "瞄准击敌 · 投瓶声诱", accent: PALETTE.rouge },
    { id: "interact", title: "交互 / 安抚", shortNote: "推车拾瓶 · 连按安抚", accent: PALETTE.amberCore },
    { id: "jump", title: "翻滚 / 跳跃", shortNote: "翻滚躲红线 · 翻越矮台", accent: PALETTE.cyan },
    { id: "crouch", title: "蹲下钻低处", shortNote: "小满静音钻桌底矮洞", accent: PALETTE.emerald },
];

interface KeyHotspot {
    rect: Rect.Type;
    actionIdx: number;
}

interface ReloadDemoPath {
    shortTag: string;
    title: string;
    col: RGBA;
    cells: number[];
}

const RELOAD_DEMO_PATHS: readonly ReloadDemoPath[] = [
    { shortTag: "铃·震晕", title: "过铃纹 → 震慑周围敌兵", col: PALETTE.cyanCore, cells: [0, 3, 4, 5, 8] },
    { shortTag: "灯·穿墙", title: "过灯纹 → 穿透掩体破障", col: PALETTE.amberCore, cells: [0, 1, 2, 5, 8] },
    { shortTag: "推·击退", title: "绕边缘 → 强力击退破阵", col: PALETTE.rouge, cells: [0, 3, 6, 7, 8] },
];

function hitRectIndex(boxes: Rect.Type[], ptr: Vec2.Type, inside: boolean): number {
    if (!inside) return -1;
    let i = 0;
    for (i = 0; i < boxes.length; i++) {
        if (boxes[i].containsPoint(ptr)) return i;
    }
    return -1;
}

function drawKeyBox(
    bgDraw: DrawNode.Type,
    borderDraw: DrawNode.Type,
    texts: TextPool,
    x: number,
    y: number,
    w: number,
    h: number,
    label: string,
    accent: RGBA,
    active: boolean,
): void {
    const bg = active ? Color(34, 46, 64, 240) : Color(16, 20, 30, 224);
    bgDraw.drawRect(Rect(x, y, w, h), bg);
    borderDraw.drawRect(
        Rect(x, y, w, h),
        Color(0, 0, 0, 0),
        active ? 1.8 : 0.9,
        toColor(accent, active ? 250 : 155),
    );
    texts.put(
        "xs",
        label,
        x + w * 0.5,
        y + h * 0.5,
        toColor(active ? PALETTE.textBright : PALETTE.textMid),
        0.5,
        0.5,
        TextAlign.Center,
        0,
        active ? 1.0 : 0.92,
        0.08,
    );
}

function drawArrowSegment(
    draw: DrawNode.Type,
    x0: number,
    y0: number,
    x1: number,
    y1: number,
    col: Color.Type,
    width: number = 1.6,
): void {
    draw.drawSegment(Vec2(x0, y0), Vec2(x1, y1), width, col);
    const dx = x1 - x0;
    const dy = y1 - y0;
    const len = Math.sqrt(dx * dx + dy * dy);
    if (len < 4) return;
    const ux = dx / len;
    const uy = dy / len;
    const px = -uy;
    const py = ux;
    const head = 7;
    draw.drawPolygon([
        Vec2(x1, y1),
        Vec2(x1 - ux * head + px * 4.5, y1 - uy * head + py * 4.5),
        Vec2(x1 - ux * head - px * 4.5, y1 - uy * head - py * 4.5),
    ], col);
}

/** 细锐单边空心环（直接填充极薄环带且 borderWidth=0，避免 Dora drawRing 双边加粗成厚圈） */
function drawThinRing(
    draw: DrawNode.Type,
    center: Vec2.Type,
    radius: number,
    thickness: number,
    col: Color.Type,
): void {
    const inner = Math.max(0.5, radius - thickness * 0.5);
    const outer = radius + thickness * 0.5;
    draw.drawRing(center, inner, outer, col, 0);
}

/** 矢量绿色对勾（零缺字风险，清晰醒目） */
function drawCheckMark(draw: DrawNode.Type, cx: number, cy: number, r: number, col: Color.Type): void {
    draw.drawSegment(Vec2(cx - r * 0.85, cy - r * 0.05), Vec2(cx - r * 0.18, cy - r * 0.72), 2.4, col);
    draw.drawSegment(Vec2(cx - r * 0.18, cy - r * 0.72), Vec2(cx + r * 0.92, cy + r * 0.72), 2.4, col);
}

/** 矢量朱砂叉号（零缺字风险） */
function drawCrossMark(draw: DrawNode.Type, cx: number, cy: number, r: number, col: Color.Type): void {
    draw.drawSegment(Vec2(cx - r * 0.72, cy - r * 0.72), Vec2(cx + r * 0.72, cy + r * 0.72), 2.3, col);
    draw.drawSegment(Vec2(cx - r * 0.72, cy + r * 0.72), Vec2(cx + r * 0.72, cy - r * 0.72), 2.3, col);
}

/** 绘制带图标的对/错小徽章 */
function drawVerdictBadge(
    uiDraw: DrawNode.Type,
    uiInkDraw: DrawNode.Type,
    texts: TextPool,
    x: number,
    y: number,
    w: number,
    h: number,
    ok: boolean,
    label: string,
    alpha: number = 1,
): void {
    const col = ok ? PALETTE.emerald : PALETTE.rouge;
    const bg = ok ? Color(18, 34, 28, Math.round(225 * alpha)) : Color(42, 18, 22, Math.round(228 * alpha));
    uiDraw.drawRect(Rect(x, y, w, h), bg);
    uiInkDraw.drawRect(Rect(x, y, w, h), Color(0, 0, 0, 0), 1.2, toColor(col, Math.round(235 * alpha)));
    if (ok) {
        drawCheckMark(uiInkDraw, x + 15, y + h * 0.5, 6.5, toColor(col, Math.round(248 * alpha)));
    } else {
        drawCrossMark(uiInkDraw, x + 15, y + h * 0.5, 6.0, toColor(col, Math.round(248 * alpha)));
    }
    texts.put("xs", label, x + 28, y + h * 0.5, toColor(ok ? PALETTE.textBright : PALETTE.crimsonCore, Math.round(248 * alpha)), 0, 0.5, TextAlign.Left, 0.4, 0.96, 0.08);
}

/** 明代《武备志》木刻墨线小人（取代旧 2D 像素贴片，用于图解动态演练） */
function drawInkTacticalFigure(
    bgDraw: DrawNode.Type,
    inkDraw: DrawNode.Type,
    x: number,
    y: number,
    h: number,
    role: "zhoushu" | "xiaoman" | "enemy" | "scavenger",
    pose: "idle" | "run" | "cover" | "fire" | "roll" | "crouch" | "fear" | "down" | "hit" | "push" | "knock" = "idle",
    facing: number = 1,
    alpha: number = 1,
    stepPhase: number = 0,
): void {
    const a = Math.round(240 * Math.max(0.15, Math.min(1, alpha)));
    const accent = role === "zhoushu"
        ? PALETTE.cyanCore
        : role === "xiaoman"
            ? PALETTE.amberCore
            : role === "scavenger"
                ? PALETTE.amber
                : PALETTE.rouge;
    const fillCol = role === "zhoushu"
        ? Color(24, 38, 52, Math.round(220 * alpha))
        : role === "xiaoman"
            ? Color(42, 30, 26, Math.round(220 * alpha))
            : Color(34, 22, 26, Math.round(220 * alpha));
    const lineCol = toColor(pose === "hit" ? PALETTE.rouge : accent, a);
    const f = facing >= 0 ? 1 : -1;

    if (pose === "down") {
        bgDraw.drawRect(Rect(x - h * 0.42, y + 3, h * 0.84, h * 0.18), fillCol);
        inkDraw.drawRect(Rect(x - h * 0.42, y + 3, h * 0.84, h * 0.18), Color(0, 0, 0, 0), 1.3, lineCol);
        inkDraw.drawDot(Vec2(x + f * h * 0.34, y + h * 0.15), h * 0.10, lineCol);
        return;
    }
    if (pose === "roll") {
        bgDraw.drawDot(Vec2(x, y + h * 0.28), h * 0.24, fillCol);
        drawThinRing(inkDraw, Vec2(x, y + h * 0.28), h * 0.24, 1.8, lineCol);
        inkDraw.drawArc(Vec2(x, y + h * 0.28), h * 0.32, -40, 120, 1.4, toColor(PALETTE.cyanCore, Math.round(180 * alpha)));
        return;
    }

    const crouchScale = (pose === "crouch" || pose === "cover" || pose === "fear") ? 0.68 : 1.0;
    const hh = h * crouchScale;
    const bodyW = h * (role === "xiaoman" ? 0.28 : 0.30);
    const headR = h * (role === "xiaoman" ? 0.125 : 0.115);
    const hipY = y + hh * 0.34;
    const shY = y + hh * 0.72;
    const headY = y + hh * 0.88;
    const stride = pose === "run" || pose === "push" ? Math.sin(stepPhase * Math.PI * 2) * h * 0.14 : h * 0.08;

    // 腿足
    inkDraw.drawSegment(Vec2(x - bodyW * 0.2, hipY), Vec2(x - stride, y + 2), 2.1, lineCol);
    inkDraw.drawSegment(Vec2(x + bodyW * 0.2, hipY), Vec2(x + stride, y + 2), 2.1, lineCol);
    // 明代曳撒 / 袄裙躯干剪影
    bgDraw.drawPolygon([
        Vec2(x - bodyW * 0.52, hipY - hh * 0.06),
        Vec2(x + bodyW * 0.52, hipY - hh * 0.06),
        Vec2(x + bodyW * 0.42, shY),
        Vec2(x - bodyW * 0.42, shY),
    ], fillCol);
    inkDraw.drawSegment(Vec2(x - bodyW * 0.48, hipY - hh * 0.04), Vec2(x - bodyW * 0.40, shY), 1.5, lineCol);
    inkDraw.drawSegment(Vec2(x + bodyW * 0.48, hipY - hh * 0.04), Vec2(x + bodyW * 0.40, shY), 1.5, lineCol);
    inkDraw.drawSegment(Vec2(x - bodyW * 0.42, shY), Vec2(x + bodyW * 0.42, shY), 1.5, lineCol);
    // 小满标志性母缝红布包点缀
    if (role === "xiaoman") {
        bgDraw.drawRect(Rect(x - f * bodyW * 0.56 - 4, hipY + hh * 0.06, 8, 9), toColor(PALETTE.rouge, a));
    }
    // 头部与明代帽饰（斗笠/头巾/网巾）
    bgDraw.drawDot(Vec2(x, headY), headR, fillCol);
    drawThinRing(inkDraw, Vec2(x, headY), headR, 1.5, lineCol);
    if (role === "enemy") {
        inkDraw.drawSegment(Vec2(x - headR * 1.45, headY + headR * 0.45), Vec2(x + headR * 1.45, headY + headR * 0.45), 1.8, lineCol);
    }
    // 臂与鸟铳/提灯
    if (pose === "fire") {
        inkDraw.drawSegment(Vec2(x + f * bodyW * 0.2, shY - 2), Vec2(x + f * h * 0.56, shY + 1), 2.4, toColor(PALETTE.amberCore, a));
    } else if (pose === "push" || pose === "knock") {
        inkDraw.drawSegment(Vec2(x + f * bodyW * 0.25, shY - 2), Vec2(x + f * h * 0.36, shY - 4), 2.0, lineCol);
    } else if (role === "scavenger") {
        inkDraw.drawSegment(Vec2(x + f * bodyW * 0.3, shY - 3), Vec2(x + f * h * 0.32, shY - 10), 1.6, lineCol);
        inkDraw.drawDot(Vec2(x + f * h * 0.32, shY - 15), 4.2, toColor(PALETTE.amberCore, a));
    }
}

/** 明代木刻道具图解（石掩体、木栏、红布车、长木桌、瓶架、铁盆） */
function drawInkTacticalProp(
    bgDraw: DrawNode.Type,
    inkDraw: DrawNode.Type,
    x: number,
    y: number,
    w: number,
    h: number,
    kind: "stone" | "wood" | "cart" | "table" | "rack" | "basin" | "basin_tilt" | "bottle" | "soft" | "brick",
): void {
    if (kind === "stone" || kind === "wood") {
        const col = kind === "stone" ? Color(48, 56, 68, 232) : Color(66, 46, 30, 232);
        const bd = kind === "stone" ? PALETTE.silkLine : PALETTE.amber;
        bgDraw.drawRect(Rect(x - w * 0.5, y, w, h), col);
        inkDraw.drawRect(Rect(x - w * 0.5, y, w, h), Color(0, 0, 0, 0), 1.4, toColor(bd, 215));
        inkDraw.drawSegment(Vec2(x - w * 0.42, y + h * 0.5), Vec2(x + w * 0.42, y + h * 0.5), 0.9, toColor(bd, 125));
    } else if (kind === "cart") {
        bgDraw.drawRect(Rect(x - w * 0.45, y + h * 0.24, w * 0.9, h * 0.52), Color(62, 42, 28, 230));
        bgDraw.drawPolygon([
            Vec2(x - w * 0.42, y + h * 0.72),
            Vec2(x + w * 0.42, y + h * 0.72),
            Vec2(x + w * 0.34, y + h * 1.02),
            Vec2(x - w * 0.32, y + h * 0.98),
        ], toColor(PALETTE.rouge, 232));
        inkDraw.drawRect(Rect(x - w * 0.45, y + h * 0.24, w * 0.9, h * 0.52), Color(0, 0, 0, 0), 1.3, toColor(PALETTE.amberCore, 220));
        drawThinRing(inkDraw, Vec2(x - w * 0.24, y + h * 0.18), h * 0.18, 1.8, toColor(PALETTE.silkLine, 225));
        drawThinRing(inkDraw, Vec2(x + w * 0.24, y + h * 0.18), h * 0.18, 1.8, toColor(PALETTE.silkLine, 225));
    } else if (kind === "table") {
        bgDraw.drawRect(Rect(x - w * 0.5, y + h * 0.76, w, h * 0.22), Color(64, 46, 32, 234));
        inkDraw.drawRect(Rect(x - w * 0.5, y + h * 0.76, w, h * 0.22), Color(0, 0, 0, 0), 1.3, toColor(PALETTE.amber, 215));
        inkDraw.drawSegment(Vec2(x - w * 0.42, y), Vec2(x - w * 0.42, y + h * 0.76), 2.6, toColor(PALETTE.amber, 205));
        inkDraw.drawSegment(Vec2(x + w * 0.42, y), Vec2(x + w * 0.42, y + h * 0.76), 2.6, toColor(PALETTE.amber, 205));
    } else if (kind === "rack") {
        bgDraw.drawRect(Rect(x - w * 0.4, y - h * 0.4, w * 0.8, h * 0.8), Color(46, 36, 28, 220));
        inkDraw.drawRect(Rect(x - w * 0.4, y - h * 0.4, w * 0.8, h * 0.8), Color(0, 0, 0, 0), 1.2, toColor(PALETTE.amberCore, 200));
        inkDraw.drawDot(Vec2(x - 5, y), 3.2, toColor(PALETTE.cyanCore, 220));
        inkDraw.drawDot(Vec2(x + 5, y), 3.2, toColor(PALETTE.cyanCore, 220));
    } else if (kind === "basin" || kind === "basin_tilt") {
        const tilt = kind === "basin_tilt" ? 6 : 0;
        bgDraw.drawPolygon([
            Vec2(x - w * 0.44, y + tilt),
            Vec2(x + w * 0.44, y - tilt),
            Vec2(x + w * 0.34, y - h * 0.42 - tilt * 0.4),
            Vec2(x - w * 0.34, y - h * 0.42 + tilt * 0.4),
        ], Color(72, 76, 86, 232));
        inkDraw.drawSegment(Vec2(x - w * 0.44, y + tilt), Vec2(x + w * 0.44, y - tilt), 2.0, toColor(PALETTE.amberCore, 235));
    } else if (kind === "bottle") {
        bgDraw.drawDot(Vec2(x, y), 5.5, toColor(PALETTE.cyanCore, 235));
        inkDraw.drawSegment(Vec2(x, y + 3), Vec2(x + 3, y + 9), 2.2, toColor(PALETTE.textBright, 240));
    } else if (kind === "soft" || kind === "brick") {
        const col = kind === "soft" ? Color(48, 56, 42, 220) : Color(64, 68, 78, 226);
        bgDraw.drawRect(Rect(x - w * 0.5, y - h * 0.5, w, h), col);
        inkDraw.drawRect(Rect(x - w * 0.5, y - h * 0.5, w, h), Color(0, 0, 0, 0), 0.9, toColor(kind === "soft" ? PALETTE.emeraldDim : PALETTE.silkDim, 180));
    }
}

/** 迷你浮空键帽标签（绘制在 uiInkDraw + texts 上） */
function drawFloatingKeyBadge(
    uiInkDraw: DrawNode.Type,
    texts: TextPool,
    cx: number,
    cy: number,
    label: string,
    accent: RGBA,
    pulse: number = 1,
): void {
    const w = Math.max(36, Math.min(118, label.length * 11 + 18));
    const h = 23;
    drawSilkKeycap(uiInkDraw, texts, cx - w * 0.5, cy - h * 0.5, w, h, label, accent, 0.95, pulse > 0.55);
}

function drawLeaderCallout(
    uiInkDraw: DrawNode.Type,
    texts: TextPool,
    ax: number,
    ay: number,
    tx: number,
    ty: number,
    label: string,
    accent: RGBA,
    align: TextAlign,
    active: boolean,
): void {
    const col = toColor(accent, active ? 245 : 175);
    uiInkDraw.drawDot(Vec2(ax, ay), active ? 3.2 : 2.2, col);
    uiInkDraw.drawSegment(Vec2(ax, ay), Vec2(tx, ty), active ? 1.5 : 0.95, col);
    const anchorX = align === TextAlign.Left ? 0 : (align === TextAlign.Right ? 1 : 0.5);
    const ox = align === TextAlign.Left ? 6 : (align === TextAlign.Right ? -6 : 0);
    const oy = align === TextAlign.Center ? (ty >= ay ? 10 : -10) : 0;
    texts.put(
        "xs",
        label,
        tx + ox,
        ty + oy,
        toColor(active ? PALETTE.textBright : accent, active ? 255 : 225),
        anchorX,
        0.5,
        align,
        0.4,
        active ? 1.0 : 0.90,
        0.08,
    );
}

/** 绘制通用 3×3 动态连线换弹盘（供局内轻示范卡与暂歇速查浮层共用） */
function drawReloadGridDemo(
    uiDraw: DrawNode.Type,
    uiInkDraw: DrawNode.Type,
    uiArt: AssetSlotHost,
    uiGlow: DrawNode.Type,
    texts: TextPool,
    gcx: number,
    gcy: number,
    gridStep: number,
    demoIdx: number,
    demoProg: number,
    keyPrefix: string,
): void {
    const activeDemo = RELOAD_DEMO_PATHS[demoIdx % RELOAD_DEMO_PATHS.length];
    const cellPos = (id: number): { x: number; y: number } => {
        const col = id % 3;
        const row = Math.floor(id / 3);
        return { x: gcx + (col - 1) * gridStep, y: gcy + (row - 1) * gridStep };
    };

    // 9 个格底框
    let cid = 0;
    for (cid = 0; cid < 9; cid++) {
        const pt = cellPos(cid);
        const inPath = activeDemo.cells.indexOf(cid) >= 0;
        const col = cid === 0 ? PALETTE.emerald : (cid === 8 ? PALETTE.amberCore : (inPath ? activeDemo.col : PALETTE.silkDim));
        uiDraw.drawRect(Rect(pt.x - 14, pt.y - 14, 28, 28), Color(16, 20, 30, 232));
        uiInkDraw.drawRect(Rect(pt.x - 14, pt.y - 14, 28, 28), Color(0, 0, 0, 0), inPath ? 1.4 : 0.85, toColor(col, inPath ? 240 : 140));
    }

    // 动态连线轨迹
    const segTotal = activeDemo.cells.length - 1;
    const drawnSegs = Math.min(segTotal, demoProg * (segTotal + 1.15));
    let s = 0;
    for (s = 0; s < segTotal; s++) {
        const frac = Math.max(0, Math.min(1, drawnSegs - s));
        if (frac <= 0.01) break;
        const p0 = cellPos(activeDemo.cells[s]);
        const p1 = cellPos(activeDemo.cells[s + 1]);
        const ex = p0.x + (p1.x - p0.x) * frac;
        const ey = p0.y + (p1.y - p0.y) * frac;
        uiInkDraw.drawSegment(Vec2(p0.x, p0.y), Vec2(ex, ey), 2.8, toColor(activeDemo.col, 240));
        fillRadialGlow(uiGlow, ex, ey, 14, 14, toColor(activeDemo.col, 68), Color(244, 234, 214, 0), 8);
    }

    // 格内纹样与起终标识
    for (cid = 0; cid < 9; cid++) {
        const pt = cellPos(cid);
        if (cid === 4) {
            drawReloadPatternGlyph(uiInkDraw, pt.x, pt.y, 9.5, "echo", PALETTE.cyanCore, 0.96, uiArt, keyPrefix + "_bell", 5);
        } else if (cid === 2) {
            drawReloadPatternGlyph(uiInkDraw, pt.x, pt.y, 9.5, "light", PALETTE.amberCore, 0.96, uiArt, keyPrefix + "_lamp", 5);
        } else if (cid === 6) {
            drawReloadPatternGlyph(uiInkDraw, pt.x, pt.y, 9.5, "knockback", PALETTE.rouge, 0.96, uiArt, keyPrefix + "_push", 5);
        } else if (cid === 0) {
            drawDiamond(uiInkDraw, pt.x, pt.y, 5, 5, toColor(PALETTE.emerald, 245));
            texts.put("xs", "起", pt.x - 22, pt.y, toColor(PALETTE.emerald), 1, 0.5, TextAlign.Right, 0, 0.90, 0.08);
        } else if (cid === 8) {
            drawDiamond(uiInkDraw, pt.x, pt.y, 5, 5, toColor(PALETTE.amberCore, 245));
            texts.put("xs", "终", pt.x + 22, pt.y, toColor(PALETTE.amberCore), 0, 0.5, TextAlign.Left, 0, 0.90, 0.08);
        }
    }
}

function reloadKeyTextFor(mode: InputMode, layout: GamepadLayout): string {
    if (mode === "touch") return "换弹钮";
    if (mode === "gamepad") return layout === "nintendo" ? "A / R3" : "B / R3";
    return "Q / 右键";
}

function actionKeyTextFor(action: TutorialActionId, mode: InputMode, layout: GamepadLayout): string {
    const target = getActiveTarget();
    if (action === "move") return mode === "kbm" ? "WASD" : "左摇杆";
    if (action === "cover") {
        if (mode === "touch") return "掩体 / 内圈";
        return target.keyTagFor("cover", mode, layout);
    }
    if (action === "fire") {
        if (mode === "kbm") return "鼠标左键";
        if (mode === "touch") return "拖屏 / 开火";
        return target.keyTagFor("fire", mode, layout);
    }
    if (action === "interact") return target.keyTagFor("interact", mode, layout);
    if (action === "jump") return target.keyTagFor("jump", mode, layout);
    return target.keyTagFor("crouch", mode, layout);
}

// ============================================================================
// 1. 4 页动态小剧场新手图解（TutorialBookRenderer）
// ============================================================================

export class TutorialBookRenderer {
    page = 0;
    modeTab: InputMode = "kbm";
    modeTabManual = false;
    /** 第 1 页当前高亮演示的动作索引（0..5，悬停/点击键帽或上下键即时切换） */
    selectedActionIdx = 0;
    private actionManual = false;
    /** 局内暂歇查阅换弹速查浮层 */
    showReloadOverlay = false;
    private reloadDemoIdx = 0;
    private reloadDemoManual = false;
    private time = 0;

    reset(defaultMode?: InputMode): void {
        this.page = 0;
        if (defaultMode !== undefined) {
            this.modeTab = defaultMode;
        }
        this.modeTabManual = false;
        this.selectedActionIdx = 0;
        this.actionManual = false;
        this.showReloadOverlay = false;
        this.reloadDemoIdx = 0;
        this.reloadDemoManual = false;
    }

    updateAndDraw(
        inp: TutorialBookInput,
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiArt: AssetSlotHost,
        uiGlow: DrawNode.Type,
        texts: TextPool,
        w: number,
        h: number,
        canLaunchStage: boolean,
        backLabel: string = "返回标题",
        onSound?: (kind: "hover" | "confirm" | "back" | "start" | "toggle") => void,
    ): TutorialBookResult {
        this.time += Math.min(0.05, Math.max(0, inp.dt));
        const target = getActiveTarget();
        const modeTabs = target.controlsGuideTabs;
        const hasMultiModes = modeTabs.length > 1;
        if (!this.modeTabManual || modeTabs.findIndex(t => t.mode === this.modeTab) < 0) {
            this.modeTab = modeTabs.findIndex(t => t.mode === inp.mode) >= 0 ? inp.mode : modeTabs[0].mode;
        }

        // 若正展开暂歇态「换弹图解」速查浮层，优先响应浮层交互（不渲染底层小剧场精灵防透穿）
        if (this.showReloadOverlay) {
            this.drawReloadCheatSheetOverlay(inp, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, onSound);
            return "none";
        }

        const portrait = h >= w * 1.35;
        const marginX = portrait
            ? Math.max(18, Math.min(44, 10 + Math.max(inp.safe.left, inp.safe.right)))
            : Math.max(56, 44 + Math.max(inp.safe.left, inp.safe.right));
        const topHeadY = portrait ? (h - Math.max(10, inp.safe.top * 0.55) - 26) : (h - 50 - inp.safe.top * 0.35);

        // 1. 操控模式页签（LB / RB 或点击切换；竖屏改为通栏等分）
        const modeTabW = portrait ? 0 : 72;
        const modeTabH = portrait ? 30 : 26;
        const modeTabGap = portrait ? 8 : 8;
        const modeBoxes: Rect.Type[] = [];
        const ctaW = canLaunchStage ? (portrait ? Math.min(150, Math.floor(w * 0.30)) : 162) : 0;
        const ctaH = portrait ? 36 : 34;
        const ctaX = w - marginX - ctaW;
        const ctaY = topHeadY - ctaH * 0.5;
        const ctaBox = Rect(ctaX, ctaY, ctaW, ctaH);
        const ctaHover = canLaunchStage && inp.inside && ctaBox.containsPoint(inp.pointer);

        if (hasMultiModes) {
            const n = modeTabs.length;
            const portraitTabW = Math.floor((w - marginX * 2 - modeTabGap * (n - 1)) / n);
            const totalModeW = portrait
                ? (portraitTabW * n + modeTabGap * (n - 1))
                : (modeTabW * n + modeTabGap * (n - 1));
            const rightAnchor = portrait ? (marginX + totalModeW) : (canLaunchStage ? (ctaX - 16) : (w - marginX));
            const modeStartX = portrait ? marginX : (rightAnchor - totalModeW);
            const modeY = topHeadY - (portrait ? 84 : modeTabH * 0.5);
            let k = 0;
            for (k = 0; k < n; k++) {
                modeBoxes.push(Rect(modeStartX + ((portrait ? portraitTabW : modeTabW) + modeTabGap) * k, modeY, portrait ? portraitTabW : modeTabW, modeTabH));
            }
        }
        const hitMode = hitRectIndex(modeBoxes, inp.pointer, inp.inside);
        if (hasMultiModes) {
            if (inp.click && hitMode >= 0) {
                if (this.modeTab !== modeTabs[hitMode].mode && onSound !== undefined) onSound("toggle");
                this.modeTab = modeTabs[hitMode].mode;
                this.modeTabManual = true;
            } else if (inp.prevTab) {
                const cur = modeTabs.findIndex(t => t.mode === this.modeTab);
                this.modeTab = modeTabs[((cur >= 0 ? cur : 0) + modeTabs.length - 1) % modeTabs.length].mode;
                this.modeTabManual = true;
                if (onSound !== undefined) onSound("toggle");
            } else if (inp.nextTab) {
                const cur = modeTabs.findIndex(t => t.mode === this.modeTab);
                this.modeTab = modeTabs[((cur >= 0 ? cur : 0) + 1) % modeTabs.length].mode;
                this.modeTabManual = true;
                if (onSound !== undefined) onSound("toggle");
            }
        }

        // 2. 4 页动态图解页签热区（竖屏通栏 4 等分）
        const pageBarY = topHeadY - (portrait ? 138 : 56);
        const pageCount = TUTORIAL_BOOK_PAGES.length;
        const pageGap = portrait ? 8 : 12;
        const pageBarW = portrait ? (w - marginX * 2) : Math.min(w - marginX * 2, 640);
        const pageTabW = (pageBarW - pageGap * (pageCount - 1)) / pageCount;
        const pageStartX = marginX;
        const pageTabH = portrait ? 34 : 30;
        const pageBoxes: Rect.Type[] = [];
        let pi = 0;
        for (pi = 0; pi < pageCount; pi++) {
            pageBoxes.push(Rect(pageStartX + pi * (pageTabW + pageGap), pageBarY, pageTabW, pageTabH));
        }
        const hitPage = hitRectIndex(pageBoxes, inp.pointer, inp.inside);

        // 3. 底部导航热区（竖屏：上一页 / 页码 / 下一页 三钮一行，返回行在其上）
        const footerY = portrait
            ? (Math.max(268, inp.safe.bottom + 268) + 8)
            : (32 + inp.safe.bottom * 0.4);
        const backRowY = portrait ? (footerY + 56) : footerY;
        const backBox = Rect(marginX - 4, backRowY - 6, 210, 38);
        const backHover = inp.inside && backBox.containsPoint(inp.pointer);
        const navBtnW = portrait ? Math.floor((w - marginX * 2 - 20) / 3) : 104;
        const navBtnH = portrait ? 44 : 30;
        const prevBox = portrait
            ? Rect(marginX, footerY, navBtnW, navBtnH)
            : Rect(w * 0.5 - navBtnW - 34, footerY - 2, navBtnW, navBtnH);
        const nextBox = portrait
            ? Rect(w - marginX - navBtnW, footerY, navBtnW, navBtnH)
            : Rect(w * 0.5 + 34, footerY - 2, navBtnW, navBtnH);
        const prevHover = inp.inside && prevBox.containsPoint(inp.pointer);
        const nextHover = inp.inside && nextBox.containsPoint(inp.pointer);

        // 暂歇查阅且处于护送段 / 已看过换弹时，右下显示「换弹图解」速查按钮
        const showReloadBtn = !canLaunchStage && inp.allowReloadCheatSheet === true;
        const reloadBtnW = portrait ? 128 : 122;
        const reloadBtnBox = portrait
            ? Rect(w - marginX - reloadBtnW, backRowY - 2, reloadBtnW, 30)
            : Rect(w - marginX - reloadBtnW, footerY - 2, reloadBtnW, 30);
        const reloadBtnHover = showReloadBtn && inp.inside && reloadBtnBox.containsPoint(inp.pointer);

        // 4. 输入响应（保持既有约定：Esc/B/右键返回；←/→/滚轮/滑动翻页；末页确认启演练）
        if (inp.back || inp.rightClick || (inp.click && backHover)) {
            if (onSound !== undefined) onSound("back");
            return "back";
        }
        if (canLaunchStage && inp.click && ctaHover) {
            if (onSound !== undefined) onSound("start");
            return "startTutorial";
        }
        // 手柄/键盘：↑ 或确认键在「换弹图解」钮上可打开速查（触屏仍用直点）
        if (showReloadBtn && ((inp.click && reloadBtnHover) || inp.up)) {
            this.showReloadOverlay = true;
            this.reloadDemoManual = false;
            if (onSound !== undefined) onSound("confirm");
            return "none";
        }
        if (inp.click && hitPage >= 0) {
            if (this.page !== hitPage && onSound !== undefined) onSound("hover");
            this.page = hitPage;
        } else if (inp.left || inp.swipeRight || inp.wheelY > 0.25 || (inp.click && prevHover)) {
            this.page = (this.page + pageCount - 1) % pageCount;
            if (onSound !== undefined) onSound("hover");
        } else if (inp.right || inp.swipeLeft || inp.wheelY < -0.25 || (inp.click && nextHover)) {
            this.page = (this.page + 1) % pageCount;
            if (onSound !== undefined) onSound("hover");
        } else if (inp.confirm && !(inp.click && (hitMode >= 0 || hitPage >= 0 || prevHover || nextHover || ctaHover || reloadBtnHover))) {
            // 第 1 页点击键帽/预览点只切换预览动作，不直接翻页
            const suppressPage1ClickConfirm = this.page === 0 && inp.click;
            if (!suppressPage1ClickConfirm) {
                if (this.page < pageCount - 1) {
                    this.page += 1;
                    if (onSound !== undefined) onSound("hover");
                } else if (canLaunchStage) {
                    if (onSound !== undefined) onSound("start");
                    return "startTutorial";
                } else {
                    if (onSound !== undefined) onSound("back");
                    return "back";
                }
            }
        }

        // 5. 页眉与烟墨底幕
        uiDraw.drawRect(Rect(0, 0, w, h), Color(9, 12, 19, 228));
        texts.put("banner", "新手教程", marginX, topHeadY, toColor(PALETTE.textBright), 0, 0.5, TextAlign.Left, portrait ? 2.6 : 4.0, 0.98, 0.10);
        const curPageMeta = TUTORIAL_BOOK_PAGES[this.page];
        if (portrait) {
            texts.put("xs", curPageMeta.fullTitle, marginX, topHeadY - (portrait ? 24 : 30), toColor(PALETTE.amberCore), 0, 0.5, TextAlign.Left, 1.0, 0.92, 0.08);
        } else {
            texts.put("xs", curPageMeta.fullTitle, marginX + 208, topHeadY - 3, toColor(PALETTE.amberCore), 0, 0.5, TextAlign.Left, 1.0, 0.92, 0.08);
        }
        drawHairline(uiInkDraw, uiArt, "tut_top_line", w * 0.5, topHeadY - (portrait ? 56 : 23), w - marginX * 2, PALETTE.silkDim, 0.55, false, 2);

        // 右上角模式页签
        if (hasMultiModes) {
            let ti = 0;
            for (ti = 0; ti < modeBoxes.length; ti++) {
                const tb = modeBoxes[ti];
                const active = this.modeTab === modeTabs[ti].mode;
                const hover = hitMode === ti;
                uiDraw.drawRect(tb, active ? toColor(PALETTE.cyanDim, 145) : Color(14, 18, 28, hover ? 190 : 135));
                uiInkDraw.drawRect(
                    tb,
                    Color(0, 0, 0, 0),
                    0.95,
                    toColor(active ? PALETTE.cyanCore : (hover ? PALETTE.textBright : PALETTE.silkDim), active ? 235 : 150),
                );
                texts.put("xs", modeTabs[ti].label, tb.x + tb.width * 0.5, tb.y + tb.height * 0.5, toColor(active ? PALETTE.textBright : PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 0.6, active ? 0.98 : 0.84, 0.08);
            }
        }

        // 右上角朱砂主按钮「开始新手演练」
        if (canLaunchStage) {
            const breathe = 0.78 + 0.22 * Math.sin(this.time * 3.0);
            fillRadialGlow(uiGlow, ctaX + ctaW * 0.5, ctaY + ctaH * 0.5, ctaW * 0.62, 28, toColor(PALETTE.rouge, (ctaHover ? 88 : 50) * breathe), Color(182, 58, 56, 0), 12);
            uiDraw.drawRect(ctaBox, toColor(ctaHover ? PALETTE.rouge : PALETTE.rougeSoft, ctaHover ? 238 : 208));
            uiInkDraw.drawRect(ctaBox, Color(0, 0, 0, 0), 1.25, toColor(PALETTE.crimsonCore, 238));
            texts.put("sm", "开始新手演练", ctaX + ctaW * 0.5, ctaY + ctaH * 0.5, toColor(PALETTE.sealText), 0.5, 0.5, TextAlign.Center, 1.4, 1.0, 0.08);
        }

        // 4 页切换栏
        for (pi = 0; pi < pageCount; pi++) {
            const pb = pageBoxes[pi];
            const active = this.page === pi;
            const hover = hitPage === pi;
            uiDraw.drawRect(pb, active ? toColor(PALETTE.rougeSoft, 168) : Color(14, 18, 28, hover ? 185 : 138));
            uiInkDraw.drawRect(
                pb,
                Color(0, 0, 0, 0),
                active ? 1.3 : 0.8,
                toColor(active ? PALETTE.rouge : (hover ? PALETTE.silkLine : PALETTE.silkDim), active ? 240 : 145),
            );
            texts.put("xs", TUTORIAL_BOOK_PAGES[pi].shortTitle, pb.x + pb.width * 0.5, pb.y + pb.height * 0.5, toColor(active ? PALETTE.textBright : PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 0.8, active ? 1.0 : 0.86, 0.08);
        }

        // 6. 主画幅内容区（竖屏：纵向单列堆叠，矮屏按实际余量缩放防压过页签栏）
        const areaY = portrait ? (backRowY + 50) : (78 + inp.safe.bottom * 0.4);
        const areaH = Math.max(portrait ? 220 : 300, pageBarY - (portrait ? 10 : 12) - areaY);
        const areaW = w - marginX * 2;
        const stageRect = Rect(marginX, areaY, areaW, areaH);

        if (this.page === 0) {
            this.drawPage1Controls(inp, uiDraw, uiInkDraw, uiArt, uiGlow, texts, stageRect, this.modeTab, inp.layout, onSound, portrait);
        } else if (this.page === 1) {
            this.drawPage2Basics(uiDraw, uiInkDraw, uiArt, uiGlow, texts, stageRect, this.modeTab, portrait);
        } else if (this.page === 2) {
            this.drawPage3Combat(uiDraw, uiInkDraw, uiArt, uiGlow, texts, stageRect, this.modeTab, inp.layout, portrait);
        } else {
            this.drawPage4Stealth(uiDraw, uiInkDraw, uiArt, uiGlow, texts, stageRect, this.modeTab, inp.layout, portrait);
        }

        // 7. 底部导航条
        const backKey = inp.mode === "gamepad"
            ? target.keyTagFor("back", "gamepad", inp.layout)
            : (inp.mode === "touch" ? "返回" : "ESC / 右键");
        const backKeyW = inp.mode === "touch" ? 64 : 96;
        const backTextY = portrait ? (backRowY + 13) : (footerY + 13);
        drawSilkKeycap(uiInkDraw, texts, marginX, backRowY + 1, backKeyW, 24, backKey, backHover ? PALETTE.rouge : PALETTE.silkDim, 0.94, backHover);
        texts.put("sm", backLabel, marginX + backKeyW + 10, backTextY, toColor(backHover ? PALETTE.textBright : PALETTE.textMid), 0, 0.5, TextAlign.Left, 1.2, 0.94, 0.08);

        uiDraw.drawRect(prevBox, Color(16, 20, 30, prevHover ? 220 : 165));
        uiInkDraw.drawRect(prevBox, Color(0, 0, 0, 0), 0.9, toColor(prevHover ? PALETTE.amberCore : PALETTE.silkDim, prevHover ? 225 : 145));
        texts.put("xs", "< 上一页", prevBox.x + prevBox.width * 0.5, prevBox.y + prevBox.height * 0.5, toColor(prevHover ? PALETTE.amberCore : PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 0.6, 0.95, 0.08);
        if (portrait) {
            // 竖屏页码独立成中钮，与上一页/下一页同排三等分
            uiDraw.drawRect(Rect(prevBox.x + prevBox.width + 10, footerY, navBtnW, navBtnH), Color(16, 20, 30, 200));
            uiInkDraw.drawRect(Rect(prevBox.x + prevBox.width + 10, footerY, navBtnW, navBtnH), Color(0, 0, 0, 0), 0.9, toColor(PALETTE.silkDim, 175));
            texts.put("sm", (this.page + 1) + " / " + pageCount, prevBox.x + prevBox.width + 10 + navBtnW * 0.5, footerY + navBtnH * 0.5, toColor(PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 0.8, 0.95, 0.08);
        } else {
            texts.put("sm", (this.page + 1) + " / " + pageCount, w * 0.5, footerY + 13, toColor(PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 0.8, 0.95, 0.08);
        }
        uiDraw.drawRect(nextBox, Color(16, 20, 30, nextHover ? 220 : 165));
        uiInkDraw.drawRect(nextBox, Color(0, 0, 0, 0), 0.9, toColor(nextHover ? PALETTE.amberCore : PALETTE.silkDim, nextHover ? 225 : 145));
        texts.put("xs", "下一页 >", nextBox.x + nextBox.width * 0.5, nextBox.y + nextBox.height * 0.5, toColor(nextHover ? PALETTE.amberCore : PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 0.6, 0.95, 0.08);

        if (showReloadBtn) {
            uiDraw.drawRect(reloadBtnBox, Color(26, 24, 20, reloadBtnHover ? 235 : 190));
            uiInkDraw.drawRect(reloadBtnBox, Color(0, 0, 0, 0), 1.0, toColor(reloadBtnHover ? PALETTE.amberCore : PALETTE.amber, 220));
            const reloadBtnLabel = inp.mode === "touch" ? "3×3 换弹图解" : "↑ 换弹图解";
            texts.put("xs", reloadBtnLabel, reloadBtnBox.x + reloadBtnBox.width * 0.5, reloadBtnBox.y + reloadBtnBox.height * 0.5, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0.4, 0.96, 0.08);
        } else if (portrait) {
            texts.put("xs", canLaunchStage ? "左右翻页 · 顶部页签直选" : "暂歇可随时查阅", w - marginX, backTextY, toColor(PALETTE.textDim), 1, 0.5, TextAlign.Right, 0.5, 0.86, 0.08);
        } else {
            const rightNote = canLaunchStage
                ? (hasMultiModes ? "左右翻页 · LB/RB 切端 · 随时点右上实操" : "左右键或滚轮翻页 · 点右上立刻实操")
                : "暂歇可随时查阅 · 返回标题可进演练";
            texts.put("xs", rightNote, w - marginX, footerY + 13, toColor(PALETTE.textDim), 1, 0.5, TextAlign.Right, 0.5, 0.86, 0.08);
        }

        return "none";
    }

    // ==================== 暂歇态「3×3 换弹图解」单焦点速查浮层 ====================
    private drawReloadCheatSheetOverlay(
        inp: TutorialBookInput,
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiArt: AssetSlotHost,
        uiGlow: DrawNode.Type,
        texts: TextPool,
        w: number,
        h: number,
        onSound?: (kind: "hover" | "confirm" | "back" | "start" | "toggle") => void,
    ): void {
        const cardW = Math.min(620, w - 96);
        const cardH = Math.min(390, h - 120);
        const cx = (w - cardW) * 0.5;
        const cy = (h - cardH) * 0.5;
        const closeBox = Rect(cx + cardW - 102, cy + cardH - 46, 82, 28);
        const closeHover = inp.inside && closeBox.containsPoint(inp.pointer);

        // 底部 3 个纹样按钮（可点击切换连线演示）
        const pillW = Math.floor((cardW - 88) / 3);
        const pillH = 30;
        const pillY = cy + 62;
        const pillBoxes: Rect.Type[] = [];
        let i = 0;
        for (i = 0; i < RELOAD_DEMO_PATHS.length; i++) {
            pillBoxes.push(Rect(cx + 32 + i * (pillW + 12), pillY, pillW, pillH));
        }
        const hitPill = hitRectIndex(pillBoxes, inp.pointer, inp.inside);

        if (inp.back || inp.rightClick || (inp.click && closeHover)) {
            this.showReloadOverlay = false;
            if (onSound !== undefined) onSound("back");
            return;
        }
        if (inp.click && hitPill >= 0) {
            this.reloadDemoIdx = hitPill;
            this.reloadDemoManual = true;
            if (onSound !== undefined) onSound("hover");
        } else if (inp.left) {
            this.reloadDemoIdx = (this.reloadDemoIdx + RELOAD_DEMO_PATHS.length - 1) % RELOAD_DEMO_PATHS.length;
            this.reloadDemoManual = true;
            if (onSound !== undefined) onSound("hover");
        } else if (inp.right) {
            this.reloadDemoIdx = (this.reloadDemoIdx + 1) % RELOAD_DEMO_PATHS.length;
            this.reloadDemoManual = true;
            if (onSound !== undefined) onSound("hover");
        }

        const cycle = 2.8;
        if (!this.reloadDemoManual) {
            this.reloadDemoIdx = Math.floor(this.time / cycle) % RELOAD_DEMO_PATHS.length;
        }
        const demoProg = (this.time % cycle) / cycle;
        const activeDemo = RELOAD_DEMO_PATHS[this.reloadDemoIdx];

        uiDraw.drawRect(Rect(0, 0, w, h), Color(7, 10, 16, 210));
        uiDraw.drawRect(Rect(cx, cy, cardW, cardH), Color(14, 18, 28, 246));
        drawFiligreeCorners(uiInkDraw, uiArt, "tut_reload_ov", cx, cy, cardW, cardH, PALETTE.amberCore, 0.85, 26, true, 5);

        texts.put("md", "慢时 3×3 换弹盘速查", cx + 28, cy + cardH - 32, toColor(PALETTE.textBright), 0, 0.5, TextAlign.Left, 1.4, 0.98, 0.08);
        uiDraw.drawRect(closeBox, Color(24, 28, 40, closeHover ? 235 : 185));
        uiInkDraw.drawRect(closeBox, Color(0, 0, 0, 0), 0.95, toColor(closeHover ? PALETTE.amberCore : PALETTE.silkDim, 220));
        texts.put("xs", "返回图解", closeBox.x + closeBox.width * 0.5, closeBox.y + closeBox.height * 0.5, toColor(PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 0.4, 0.94, 0.08);
        drawHairline(uiInkDraw, uiArt, "tut_reload_div", w * 0.5, cy + cardH - 54, cardW - 56, PALETTE.silkDim, 0.55, false, 2);

        // 居中放大 3×3 换弹盘演示
        texts.put("sm", activeDemo.title, w * 0.5, cy + cardH - 78, toColor(activeDemo.col), 0.5, 0.5, TextAlign.Center, 0.6, 0.98, 0.08);
        drawReloadGridDemo(uiDraw, uiInkDraw, uiArt, uiGlow, texts, w * 0.5, cy + cardH * 0.5 + 4, 46, this.reloadDemoIdx, demoProg, "tut_ov_gl");

        // 3 个纹样切换钮
        for (i = 0; i < RELOAD_DEMO_PATHS.length; i++) {
            const pb = pillBoxes[i];
            const active = i === this.reloadDemoIdx;
            const d = RELOAD_DEMO_PATHS[i];
            uiDraw.drawRect(pb, active ? Color(28, 34, 48, 238) : Color(16, 20, 30, 190));
            uiInkDraw.drawRect(pb, Color(0, 0, 0, 0), active ? 1.35 : 0.85, toColor(d.col, active ? 240 : 135));
            texts.put("xs", d.shortTag, pb.x + pb.width * 0.5, pb.y + pb.height * 0.5, toColor(active ? PALETTE.textBright : d.col), 0.5, 0.5, TextAlign.Center, 0.4, 0.96, 0.08);
        }

        const rKey = reloadKeyTextFor(this.modeTab, inp.layout);
        texts.put("xs", "按 [" + rKey + "] 开盘降速 · 一笔从左下连至右上", w * 0.5, cy + 28, toColor(PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 0.4, 0.92, 0.08);
    }

    // ==================== 第 1 页：按键速查（大画幅直标 + 右侧互动动作预览窗） ====================
    private drawPage1Controls(
        inp: TutorialBookInput,
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiArt: AssetSlotHost,
        uiGlow: DrawNode.Type,
        texts: TextPool,
        stage: Rect.Type,
        mode: InputMode,
        layout: GamepadLayout,
        onSound?: (kind: "hover" | "confirm" | "back" | "start" | "toggle") => void,
        portrait: boolean = false,
    ): void {
        const gap = 18;
        let left: Rect.Type;
        let right: Rect.Type;
        if (portrait) {
            // 竖屏单列：上键位图、下动作预览
            const topH = Math.round(stage.height * 0.56);
            left = Rect(stage.x, stage.y + stage.height - topH, stage.width, topH);
            right = Rect(stage.x, stage.y, stage.width, stage.height - topH - gap);
        } else {
            const leftW = Math.round(stage.width * 0.64);
            const rightW = stage.width - leftW - gap;
            left = Rect(stage.x, stage.y, leftW, stage.height);
            right = Rect(stage.x + leftW + gap, stage.y, rightW, stage.height);
        }

        // 键盘/手柄上下键也可以切换右侧动作预览
        if (inp.up) {
            this.selectedActionIdx = (this.selectedActionIdx + ACTION_SPECS.length - 1) % ACTION_SPECS.length;
            this.actionManual = true;
            if (onSound !== undefined) onSound("hover");
        } else if (inp.down) {
            this.selectedActionIdx = (this.selectedActionIdx + 1) % ACTION_SPECS.length;
            this.actionManual = true;
            if (onSound !== undefined) onSound("hover");
        } else if (!this.actionManual) {
            this.selectedActionIdx = Math.floor(this.time / 3.4) % ACTION_SPECS.length;
        }

        // 底框
        uiDraw.drawRect(left, Color(14, 18, 27, 224));
        drawFiligreeCorners(uiInkDraw, uiArt, "tut_p1_l", left.x, left.y, left.width, left.height, PALETTE.silkDim, 0.65, 22, true, 2);
        uiDraw.drawRect(right, Color(14, 18, 27, 232));
        drawFiligreeCorners(uiInkDraw, uiArt, "tut_p1_r", right.x, right.y, right.width, right.height, PALETTE.amberDim, 0.72, 22, true, 2);

        const hotspots: KeyHotspot[] = [];
        const cx = left.x + left.width * 0.5;
        const cy = left.y + left.height * 0.5;

        // 先收集当前端硬件图热区并判定悬停/点击
        if (mode === "kbm") {
            const ks = Math.max(40, Math.min(50, Math.floor(left.width * 0.068)));
            const kg = 8;
            const kbX = left.x + Math.max(28, Math.round(left.width * 0.06));
            const kbY = cy - ks * 1.45;
            const wasdRect = Rect(kbX, kbY + ks + kg, (ks + kg) * 3 - kg, (ks + kg) * 2 - kg);
            const eRect = Rect(kbX + (ks + kg) * 2, kbY + (ks + kg) * 2, ks, ks);
            const fRect = Rect(kbX + (ks + kg) * 3, kbY + ks + kg, ks, ks);
            const shiftRect = Rect(kbX, kbY, Math.round(ks * 1.55), ks - 4);
            const ctrlRect = Rect(kbX + Math.round(ks * 1.55) + kg, kbY, Math.round(ks * 1.25), ks - 4);
            const spaceRect = Rect(kbX + Math.round(ks * 2.8) + kg * 2, kbY, Math.round(ks * 1.5), ks - 4);
            const mx = left.x + left.width - Math.max(194, Math.round(left.width * 0.28));
            const my = cy - 68;
            const mw = 96;
            const mh = 142;
            const lmbRect = Rect(mx + 2, my + mh * 0.50, mw * 0.5 - 3, mh * 0.48);
            const rmbRect = Rect(mx + mw * 0.5 + 1, my + mh * 0.50, mw * 0.5 - 3, mh * 0.48);

            // E/F 与 W/A/S/D 细分热区（E 优先于 WASD 框）
            hotspots.push({ rect: eRect, actionIdx: 3 });
            hotspots.push({ rect: fRect, actionIdx: 2 });
            hotspots.push({ rect: wasdRect, actionIdx: 0 });
            hotspots.push({ rect: shiftRect, actionIdx: 1 });
            hotspots.push({ rect: ctrlRect, actionIdx: 5 });
            hotspots.push({ rect: spaceRect, actionIdx: 4 });
            hotspots.push({ rect: lmbRect, actionIdx: 2 });
            hotspots.push({ rect: rmbRect, actionIdx: 3 });

            this.applyPage1Hotspots(inp, hotspots, onSound);
            const sel = this.selectedActionIdx;

            // 绘制键盘区
            const moveOn = sel === 0;
            const covOn = sel === 1;
            const fireOn = sel === 2;
            const intOn = sel === 3;
            const jmpOn = sel === 4;
            const crcOn = sel === 5;

            drawKeyBox(uiDraw, uiInkDraw, texts, kbX + ks + kg, kbY + (ks + kg) * 2, ks, ks, "W", PALETTE.cyanCore, moveOn);
            drawKeyBox(uiDraw, uiInkDraw, texts, kbX, kbY + ks + kg, ks, ks, "A", PALETTE.cyanCore, moveOn);
            drawKeyBox(uiDraw, uiInkDraw, texts, kbX + ks + kg, kbY + ks + kg, ks, ks, "S", PALETTE.cyanCore, moveOn);
            drawKeyBox(uiDraw, uiInkDraw, texts, kbX + (ks + kg) * 2, kbY + ks + kg, ks, ks, "D", PALETTE.cyanCore, moveOn);
            drawKeyBox(uiDraw, uiInkDraw, texts, eRect.x, eRect.y, eRect.width, eRect.height, "E", PALETTE.amberCore, intOn);
            drawKeyBox(uiDraw, uiInkDraw, texts, fRect.x, fRect.y, fRect.width, fRect.height, "F", PALETTE.rouge, fireOn);
            drawKeyBox(uiDraw, uiInkDraw, texts, shiftRect.x, shiftRect.y, shiftRect.width, shiftRect.height, "SHIFT", PALETTE.emerald, covOn);
            drawKeyBox(uiDraw, uiInkDraw, texts, ctrlRect.x, ctrlRect.y, ctrlRect.width, ctrlRect.height, "CTRL", PALETTE.emerald, crcOn);
            drawKeyBox(uiDraw, uiInkDraw, texts, spaceRect.x, spaceRect.y, spaceRect.width, spaceRect.height, "SPACE", PALETTE.cyan, jmpOn);

            // 鼠标本体 + 左右键
            uiDraw.drawRect(Rect(mx, my, mw, mh), Color(20, 25, 36, 228));
            uiInkDraw.drawRect(Rect(mx, my, mw, mh), Color(0, 0, 0, 0), 1.3, toColor(PALETTE.silkLine, 190));
            uiDraw.drawRect(lmbRect, toColor(fireOn ? PALETTE.rouge : PALETTE.rougeSoft, fireOn ? 205 : 130));
            uiInkDraw.drawRect(lmbRect, Color(0, 0, 0, 0), fireOn ? 1.8 : 1.0, toColor(PALETTE.rouge, fireOn ? 250 : 195));
            uiDraw.drawRect(rmbRect, toColor(PALETTE.amberDim, 105));
            uiInkDraw.drawRect(rmbRect, Color(0, 0, 0, 0), 1.0, toColor(PALETTE.amberCore, 185));
            uiDraw.drawRect(Rect(mx + mw * 0.5 - 3, my + mh * 0.72, 6, 18), Color(12, 15, 22, 238));
            uiInkDraw.drawRect(Rect(mx + mw * 0.5 - 3, my + mh * 0.72, 6, 18), Color(0, 0, 0, 0), 0.9, toColor(PALETTE.silkLine, 200));
            texts.put("xs", "左键", lmbRect.x + lmbRect.width * 0.44, lmbRect.y + lmbRect.height * 0.44, toColor(PALETTE.sealText), 0.5, 0.5, TextAlign.Center, 0, 0.95, 0.08);
            texts.put("xs", "右键", rmbRect.x + rmbRect.width * 0.56, rmbRect.y + rmbRect.height * 0.44, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0, 0.92, 0.08);
            texts.put("xs", "移动瞄准", mx + mw * 0.5, my + 28, toColor(PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 0, 0.90, 0.08);

            // 直接引线标注（扫一眼即懂，零查表）
            drawLeaderCallout(uiInkDraw, texts, kbX + ks * 1.5 + kg, kbY + (ks + kg) * 3 - 4, kbX + ks * 1.5 + kg, kbY + (ks + kg) * 3 + 36, "移动 · 上下切道", PALETTE.cyanCore, TextAlign.Center, moveOn);
            drawLeaderCallout(uiInkDraw, texts, eRect.x + eRect.width * 0.5, eRect.y + eRect.height, eRect.x + eRect.width + 24, eRect.y + eRect.height + 30, "交互 · 推车 · 安抚", PALETTE.amberCore, TextAlign.Left, intOn);
            drawLeaderCallout(uiInkDraw, texts, shiftRect.x + shiftRect.width * 0.45, shiftRect.y, shiftRect.x + shiftRect.width * 0.45, shiftRect.y - 38, "贴掩体 / 轻步", PALETTE.emerald, TextAlign.Center, covOn);
            drawLeaderCallout(uiInkDraw, texts, ctrlRect.x + ctrlRect.width * 0.5, ctrlRect.y, ctrlRect.x + ctrlRect.width * 0.5, ctrlRect.y - 68, "蹲下钻桌底", PALETTE.emerald, TextAlign.Center, crcOn);
            drawLeaderCallout(uiInkDraw, texts, spaceRect.x + spaceRect.width * 0.5, spaceRect.y, spaceRect.x + spaceRect.width * 0.5, spaceRect.y - 38, "翻滚 / 跳跃", PALETTE.cyan, TextAlign.Center, jmpOn);
            drawLeaderCallout(uiInkDraw, texts, lmbRect.x + lmbRect.width * 0.5, lmbRect.y + lmbRect.height, mx + 20, my + mh + 36, "射击 / 丢瓶", PALETTE.rouge, TextAlign.Center, fireOn);
            drawLeaderCallout(uiInkDraw, texts, rmbRect.x + rmbRect.width * 0.72, my, mx + mw * 0.65, my - 34, "取消 / 换弹", PALETTE.amberCore, TextAlign.Center, false);

            texts.put("xs", "长按 R 重试检查点 · ESC 暂歇", cx, left.y + 22, toColor(PALETTE.textDim), 0.5, 0.5, TextAlign.Center, 0.4, 0.86, 0.08);
        } else if (mode === "gamepad") {
            const isNin = layout === "nintendo";
            const gw = Math.max(250, Math.min(316, left.width - 230));
            const gh = 152;
            const gx = cx - gw * 0.5;
            const gy = cy - gh * 0.5 - 6;

            const ltRect = Rect(gx + 16, gy + gh + 6, 94, 26);
            const rtRect = Rect(gx + gw - 110, gy + gh + 6, 94, 26);
            const lStickRect = Rect(gx + 38, gy + 56, 68, 68);
            const rStickRect = Rect(cx + 8, gy + 24, 58, 58);
            const fx = gx + gw - 66;
            const fy = gy + 94;
            const yRect = Rect(fx - 15, fy + 18, 30, 24);
            const xRect = Rect(fx - 47, fy - 10, 30, 24);
            const bRect = Rect(fx + 17, fy - 10, 30, 24);
            const aRect = Rect(fx - 15, fy - 38, 30, 24);

            hotspots.push({ rect: lStickRect, actionIdx: 0 });
            hotspots.push({ rect: ltRect, actionIdx: 1 });
            hotspots.push({ rect: rtRect, actionIdx: 2 });
            hotspots.push({ rect: rStickRect, actionIdx: 2 });
            hotspots.push({ rect: yRect, actionIdx: 3 });
            hotspots.push({ rect: xRect, actionIdx: 3 });
            hotspots.push({ rect: isNin ? bRect : aRect, actionIdx: 4 });
            hotspots.push({ rect: isNin ? aRect : bRect, actionIdx: 5 });

            this.applyPage1Hotspots(inp, hotspots, onSound);
            const sel = this.selectedActionIdx;

            // 手柄主体
            uiDraw.drawRect(Rect(gx, gy + 22, gw, gh - 22), Color(20, 25, 36, 228));
            uiInkDraw.drawRect(Rect(gx, gy + 22, gw, gh - 22), Color(0, 0, 0, 0), 1.3, toColor(PALETTE.silkLine, 185));
            drawKeyBox(uiDraw, uiInkDraw, texts, ltRect.x, ltRect.y, ltRect.width, ltRect.height, "LT / LB", PALETTE.emerald, sel === 1);
            drawKeyBox(uiDraw, uiInkDraw, texts, rtRect.x, rtRect.y, rtRect.width, rtRect.height, "RT", PALETTE.rouge, sel === 2);

            // 左摇杆
            const lsx = lStickRect.x + lStickRect.width * 0.5;
            const lsy = lStickRect.y + lStickRect.height * 0.5;
            drawThinRing(uiInkDraw, Vec2(lsx, lsy), 28, sel === 0 ? 2.4 : 1.6, toColor(PALETTE.cyanCore, sel === 0 ? 250 : 210));
            drawThinRing(uiInkDraw, Vec2(lsx, lsy), 13, 1.3, toColor(PALETTE.emerald, 195));
            texts.put("xs", "L", lsx, lsy, toColor(PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 0, 0.94, 0.08);

            // 右摇杆
            const rsx = rStickRect.x + rStickRect.width * 0.5;
            const rsy = rStickRect.y + rStickRect.height * 0.5;
            drawThinRing(uiInkDraw, Vec2(rsx, rsy), 22, sel === 2 ? 2.2 : 1.5, toColor(PALETTE.amberCore, sel === 2 ? 245 : 200));
            texts.put("xs", "R", rsx, rsy, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0, 0.92, 0.08);

            // ABXY
            drawKeyBox(uiDraw, uiInkDraw, texts, yRect.x, yRect.y, yRect.width, yRect.height, "Y", PALETTE.amberCore, sel === 3);
            drawKeyBox(uiDraw, uiInkDraw, texts, xRect.x, xRect.y, xRect.width, xRect.height, "X", PALETTE.amber, sel === 3);
            drawKeyBox(uiDraw, uiInkDraw, texts, bRect.x, bRect.y, bRect.width, bRect.height, "B", isNin ? PALETTE.cyan : PALETTE.emerald, isNin ? sel === 4 : sel === 5);
            drawKeyBox(uiDraw, uiInkDraw, texts, aRect.x, aRect.y, aRect.width, aRect.height, "A", isNin ? PALETTE.emerald : PALETTE.cyan, isNin ? sel === 5 : sel === 4);

            // 引线直标（竖屏窄画布内收引线末端，防文字探出左右框边）
            const callLeftX = portrait ? Math.max(left.x + 110, gx - 12) : (gx - 26);
            const callRightX = portrait ? Math.min(left.x + left.width - 104, gx + gw + 12) : (gx + gw + 22);
            drawLeaderCallout(uiInkDraw, texts, ltRect.x + ltRect.width * 0.5, ltRect.y + ltRect.height, ltRect.x + ltRect.width * 0.5, ltRect.y + ltRect.height + (portrait ? 24 : 34), "贴掩体 / 轻步", PALETTE.emerald, TextAlign.Center, sel === 1);
            drawLeaderCallout(uiInkDraw, texts, rtRect.x + rtRect.width * 0.5, rtRect.y + rtRect.height, rtRect.x + rtRect.width * 0.5, rtRect.y + rtRect.height + (portrait ? 24 : 34), "射击 / 丢瓶", PALETTE.rouge, TextAlign.Center, sel === 2);
            drawLeaderCallout(uiInkDraw, texts, lsx - 28, lsy, callLeftX, lsy, "移动 / 轻推慢走", PALETTE.cyanCore, TextAlign.Right, sel === 0);
            drawLeaderCallout(uiInkDraw, texts, rsx, rsy - 24, rsx, gy - 24, "右摇杆瞄准", PALETTE.amberCore, TextAlign.Center, sel === 2);
            drawLeaderCallout(uiInkDraw, texts, yRect.x + yRect.width, yRect.y + 12, callRightX, yRect.y + 20, "Y/RB 交互安抚", PALETTE.amberCore, TextAlign.Left, sel === 3);
            if (isNin) {
                drawLeaderCallout(uiInkDraw, texts, bRect.x + bRect.width, bRect.y + 12, callRightX, bRect.y + 10, "B 翻滚/跳", PALETTE.cyan, TextAlign.Left, sel === 4);
                drawLeaderCallout(uiInkDraw, texts, aRect.x + aRect.width, aRect.y + 12, callRightX, aRect.y - 6, "A 蹲伏/换弹", PALETTE.emerald, TextAlign.Left, sel === 5);
            } else {
                drawLeaderCallout(uiInkDraw, texts, bRect.x + bRect.width, bRect.y + 12, callRightX, bRect.y + 10, "B 蹲伏/换弹", PALETTE.emerald, TextAlign.Left, sel === 5);
                drawLeaderCallout(uiInkDraw, texts, aRect.x + aRect.width, aRect.y + 12, callRightX, aRect.y - 6, "A 翻滚/跳", PALETTE.cyan, TextAlign.Left, sel === 4);
            }

            texts.put("xs", (isNin ? "日系布局" : "标准布局") + " · START 暂歇 · 长按 BACK 重试", cx, left.y + 22, toColor(PALETTE.textDim), 0.5, 0.5, TextAlign.Center, 0.4, 0.86, 0.08);
        } else {
            // 触屏掌机大画幅直标
            const sx = left.x + 28;
            const sy = left.y + 62;
            const sw = left.width - 56;
            const sh = left.height - 110;
            uiDraw.drawRect(Rect(sx, sy, sw, sh), Color(12, 16, 24, 232));
            uiInkDraw.drawRect(Rect(sx, sy, sw, sh), Color(0, 0, 0, 0), 1.2, toColor(PALETTE.silkDim, 175));

            const jx = sx + Math.max(92, sw * 0.18);
            const jy = sy + Math.max(82, sh * 0.34);
            const aimX = sx + sw * 0.52;
            const aimY = sy + sh * 0.64;
            const bx = sx + sw - Math.max(76, sw * 0.13);
            const by = sy + Math.max(62, sh * 0.24);

            const joyRect = Rect(jx - 50, jy - 50, 100, 100);
            const aimRect = Rect(aimX - 68, aimY - 36, 136, 72);
            const fireBtnRect = Rect(bx - 30, by - 30, 60, 60);
            const intBtnRect = Rect(bx - 92, by - 6, 48, 48);
            const covBtnRect = Rect(bx - 42, by + 48, 48, 48);
            const jmpBtnRect = Rect(bx - 102, by + 56, 48, 48);

            hotspots.push({ rect: joyRect, actionIdx: 0 });
            hotspots.push({ rect: aimRect, actionIdx: 2 });
            hotspots.push({ rect: fireBtnRect, actionIdx: 2 });
            hotspots.push({ rect: intBtnRect, actionIdx: 3 });
            hotspots.push({ rect: covBtnRect, actionIdx: 1 });
            hotspots.push({ rect: jmpBtnRect, actionIdx: 4 });

            this.applyPage1Hotspots(inp, hotspots, onSound);
            const sel = this.selectedActionIdx;

            // 左侧双圈摇杆
            drawThinRing(uiInkDraw, Vec2(jx, jy), 46, sel === 0 ? 2.4 : 1.6, toColor(PALETTE.cyanCore, sel === 0 ? 248 : 210));
            drawThinRing(uiInkDraw, Vec2(jx, jy), 23, 1.4, toColor(PALETTE.emerald, 195));
            uiInkDraw.drawDot(Vec2(jx + 10, jy + 6), 11, toColor(PALETTE.cyanCore, 230));
            drawLeaderCallout(uiInkDraw, texts, jx, jy + 48, jx, jy + 82, "内圈轻步 · 外圈奔跑", PALETTE.cyanCore, TextAlign.Center, sel === 0);

            // 中上拖屏瞄准
            fillRadialGlow(uiGlow, aimX, aimY, 38, 26, toColor(PALETTE.rouge, sel === 2 ? 78 : 48), Color(182, 58, 56, 0), 10);
            drawArrowSegment(uiInkDraw, aimX - 36, aimY - 14, aimX + 38, aimY + 14, toColor(PALETTE.amberCore, 235), 1.8);
            texts.put("xs", "拖屏瞄准 · 滑入取消圈放弃", aimX, aimY + 34, toColor(sel === 2 ? PALETTE.textBright : PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0.3, 0.94, 0.08);

            // 右下四圆钮
            uiDraw.drawDot(Vec2(bx, by), 28, toColor(PALETTE.rougeSoft, sel === 2 ? 205 : 150));
            drawThinRing(uiInkDraw, Vec2(bx, by), 28, sel === 2 ? 2.2 : 1.5, toColor(PALETTE.rouge, 240));
            texts.put("xs", "射/投", bx, by, toColor(PALETTE.sealText), 0.5, 0.5, TextAlign.Center, 0, 0.96, 0.08);

            uiDraw.drawDot(Vec2(bx - 72, by + 18), 23, Color(20, 26, 38, sel === 3 ? 240 : 205));
            drawThinRing(uiInkDraw, Vec2(bx - 72, by + 18), 23, sel === 3 ? 2.0 : 1.4, toColor(PALETTE.amberCore, 225));
            texts.put("xs", "交互", bx - 72, by + 18, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0, 0.94, 0.08);

            uiDraw.drawDot(Vec2(bx - 16, by + 76), 24, Color(20, 26, 38, sel === 1 || sel === 5 ? 240 : 205));
            drawThinRing(uiInkDraw, Vec2(bx - 16, by + 76), 24, sel === 1 || sel === 5 ? 2.0 : 1.4, toColor(PALETTE.emerald, 225));
            texts.put("xs", "掩/蹲", bx - 16, by + 76, toColor(PALETTE.emerald), 0.5, 0.5, TextAlign.Center, 0, 0.94, 0.08);

            uiDraw.drawDot(Vec2(bx - 82, by + 84), 24, Color(20, 26, 38, sel === 4 ? 240 : 205));
            drawThinRing(uiInkDraw, Vec2(bx - 82, by + 84), 24, sel === 4 ? 2.0 : 1.4, toColor(PALETTE.cyan, 225));
            texts.put("xs", "滚/跳", bx - 82, by + 84, toColor(PALETTE.cyanCore), 0.5, 0.5, TextAlign.Center, 0, 0.94, 0.08);

            texts.put("xs", "竖屏自动切为上画面 + 下掌机台 · 推车点一次即锁柄", cx, left.y + 24, toColor(PALETTE.textDim), 0.5, 0.5, TextAlign.Center, 0.3, 0.88, 0.08);
        }

        // 下方（竖屏）/ 右侧（横屏）：互动动作演示小窗（实时用真精灵演练当前选中的按键动作）
        this.drawPage1ActionPreview(inp, uiDraw, uiInkDraw, uiArt, uiGlow, texts, right, mode, layout, onSound, portrait);
    }

    private applyPage1Hotspots(
        inp: TutorialBookInput,
        hotspots: readonly KeyHotspot[],
        onSound?: (kind: "hover" | "confirm" | "back" | "start" | "toggle") => void,
    ): void {
        if (!inp.inside) return;
        let i = 0;
        for (i = 0; i < hotspots.length; i++) {
            if (hotspots[i].rect.containsPoint(inp.pointer)) {
                const nextIdx = hotspots[i].actionIdx;
                if (nextIdx !== this.selectedActionIdx) {
                    this.selectedActionIdx = nextIdx;
                    if (onSound !== undefined) onSound("hover");
                }
                this.actionManual = true;
                return;
            }
        }
    }

    private drawPage1ActionPreview(
        inp: TutorialBookInput,
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiArt: AssetSlotHost,
        uiGlow: DrawNode.Type,
        texts: TextPool,
        box: Rect.Type,
        mode: InputMode,
        layout: GamepadLayout,
        onSound?: (kind: "hover" | "confirm" | "back" | "start" | "toggle") => void,
        portrait: boolean = false,
    ): void {
        const spec = ACTION_SPECS[this.selectedActionIdx];
        const keyStr = actionKeyTextFor(spec.id, mode, layout);
        const cx = box.x + box.width * 0.5;

        // 顶部高亮键帽 + 动作大名
        const topY = box.y + box.height - (portrait ? 26 : 34);
        drawFloatingKeyBadge(uiInkDraw, texts, cx, topY, keyStr, spec.accent, 1);
        texts.put("md", spec.title, cx, topY - (portrait ? 28 : 34), toColor(PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 1.2, 0.98, 0.08);

        // 中部实机精灵微舞台
        const stagePad = 18;
        const stX = box.x + stagePad;
        const stY = box.y + (portrait ? 66 : 92);
        const stW = box.width - stagePad * 2;
        const stH = Math.max(portrait ? 132 : 150, topY - (portrait ? 44 : 56) - stY);
        uiDraw.drawRect(Rect(stX, stY, stW, stH), Color(10, 14, 22, 238));
        uiInkDraw.drawRect(Rect(stX, stY, stW, stH), Color(0, 0, 0, 0), 0.9, toColor(spec.accent, 140));

        const gY = stY + 26;
        uiInkDraw.drawSegment(Vec2(stX + 10, gY), Vec2(stX + stW - 10, gY), 1.1, toColor(PALETTE.silkDim, 145));

        const t = (this.time % 2.4) / 2.4;
        const runFrame = Math.floor(this.time * 6) % 2;

        if (spec.id === "move") {
            // 演示左右走 + 上下切道微缩
            const walkX = stX + stW * (0.24 + 0.52 * (0.5 - 0.5 * Math.cos(t * Math.PI * 2)));
            const facing = t < 0.5 ? 1 : -1;
            const depthShift = t > 0.35 && t < 0.75 ? 20 : 0;
            const scale = depthShift > 0 ? 0.88 : 1.0;
            uiInkDraw.drawSegment(Vec2(stX + 18, gY + 22), Vec2(stX + stW - 18, gY + 22), 0.7, toColor(PALETTE.cyanDim, 110));
            drawInkTacticalFigure(uiDraw, uiInkDraw, walkX, gY + depthShift, 86 * scale, "zhoushu", "run", facing, 1, this.time * 1.6);
            if (depthShift > 0) {
                drawArrowSegment(uiInkDraw, walkX, gY + 6, walkX, gY + 24, toColor(PALETTE.cyanCore, 220), 1.6);
            }
        } else if (spec.id === "cover") {
            const covX = cx + 8;
            drawInkTacticalProp(uiDraw, uiInkDraw, covX, gY, 50, 44, "stone");
            drawInkTacticalFigure(uiDraw, uiInkDraw, covX - 38, gY, 84, "zhoushu", "cover", 1);
            if (t > 0.35 && t < 0.75) {
                drawArrowSegment(uiInkDraw, stX + stW - 14, gY + 34, covX + 26, gY + 34, toColor(PALETTE.rouge, 235), 2.0);
                fillRadialGlow(uiGlow, covX + 24, gY + 34, 18, 18, toColor(PALETTE.amberCore, 110), Color(244, 234, 214, 0), 8);
                drawDiamond(uiInkDraw, covX + 24, gY + 34, 7, 7, toColor(PALETTE.amberCore, 240));
            }
            uiInkDraw.drawArc(Vec2(covX - 10, gY + 32), 24, -55, 55, 2.0, toColor(PALETTE.emerald, 235));
        } else if (spec.id === "fire") {
            const sx = stX + stW * 0.30;
            const ex = stX + stW * 0.76;
            const firing = t > 0.35 && t < 0.72;
            const enemyDown = t > 0.52;
            drawInkTacticalFigure(uiDraw, uiInkDraw, sx, gY, 86, "zhoushu", firing ? "fire" : "idle", 1);
            drawInkTacticalFigure(uiDraw, uiInkDraw, ex, gY, 82, "enemy", enemyDown ? "down" : "fire", -1);
            if (firing) {
                drawDiamond(uiInkDraw, sx + 48, gY + 62, 6, 4, toColor(PALETTE.amberCore, 245));
                uiInkDraw.drawSegment(Vec2(sx + 50, gY + 62), Vec2(ex - 12, gY + (enemyDown ? 20 : 58)), 2.0, toColor(PALETTE.amberCore, 235));
                fillRadialGlow(uiGlow, sx + 48, gY + 62, 18, 14, toColor(PALETTE.amberCore, 95), Color(244, 234, 214, 0), 8);
            }
        } else if (spec.id === "interact") {
            const pushPhase = t < 0.5;
            if (pushPhase) {
                const shift = (t / 0.5) * 44;
                drawInkTacticalProp(uiDraw, uiInkDraw, stX + stW * 0.44 + shift, gY, 58, 42, "cart");
                drawInkTacticalFigure(uiDraw, uiInkDraw, stX + stW * 0.25 + shift, gY, 84, "zhoushu", "push", 1, 1, this.time * 1.4);
            } else {
                const sub = (t - 0.5) / 0.5;
                drawInkTacticalFigure(uiDraw, uiInkDraw, cx - 28, gY, 84, "zhoushu", "knock", 1);
                drawInkTacticalFigure(uiDraw, uiInkDraw, cx + 28, gY, 64, "xiaoman", sub > 0.6 ? "idle" : "fear", -1);
                if (sub > 0.6) {
                    drawCheckMark(uiInkDraw, cx + 28, gY + 74, 7, toColor(PALETTE.emerald, 240));
                }
            }
        } else if (spec.id === "jump") {
            const dash = t < 0.6 ? (t / 0.6) : 1;
            const px = stX + stW * (0.24 + 0.48 * dash);
            const rolling = t > 0.12 && t < 0.58;
            drawInkTacticalFigure(uiDraw, uiInkDraw, px, gY, 84, "zhoushu", rolling ? "roll" : "idle", 1);
            if (rolling) {
                uiInkDraw.drawSegment(Vec2(stX + 18, gY + 56), Vec2(stX + stW - 18, gY + 56), 1.6, toColor(PALETTE.rouge, 210));
            }
        } else {
            // crouch under table
            drawInkTacticalProp(uiDraw, uiInkDraw, cx, gY, 106, 56, "table");
            const px = stX + stW * (0.16 + 0.68 * t);
            const under = px > cx - 64 && px < cx + 64;
            drawInkTacticalFigure(uiDraw, uiInkDraw, px, gY, 64, "xiaoman", under ? "crouch" : "run", 1, 1, this.time * 1.8);
            drawThinRing(uiInkDraw, Vec2(px, gY + 8), under ? 15 : 25, 1.5, toColor(PALETTE.emerald, 205));
        }

        // 一行极简说明（<= 12 字）
        texts.put("sm", spec.shortNote, cx, box.y + (portrait ? 48 : 62), toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0.6, 0.96, 0.08);

        // 底部 6 个可点击小圆点（切换 6 个核心动作）
        const dotGap = 24;
        const dotStartX = cx - (ACTION_SPECS.length - 1) * dotGap * 0.5;
        const dotY = box.y + (portrait ? 22 : 26);
        let di = 0;
        for (di = 0; di < ACTION_SPECS.length; di++) {
            const dx = dotStartX + di * dotGap;
            const dBox = Rect(dx - 10, dotY - 10, 20, 20);
            const dHit = inp.inside && dBox.containsPoint(inp.pointer);
            if (inp.click && dHit) {
                this.selectedActionIdx = di;
                this.actionManual = true;
                if (onSound !== undefined) onSound("hover");
            }
            const active = di === this.selectedActionIdx;
            const col = ACTION_SPECS[di].accent;
            if (active) {
                uiInkDraw.drawDot(Vec2(dx, dotY), 5.5, toColor(col, 245));
            } else {
                drawThinRing(uiInkDraw, Vec2(dx, dotY), 4.2, 1.4, toColor(dHit ? PALETTE.textBright : PALETTE.silkDim, 195));
            }
        }
    }

    // ==================== 第 2 页：切道绕路与看懂路标（2.5D 透视实机小剧场） ====================
    private drawPage2Basics(
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiArt: AssetSlotHost,
        uiGlow: DrawNode.Type,
        texts: TextPool,
        stage: Rect.Type,
        mode: InputMode,
        portrait: boolean = false,
    ): void {
        const gap = 16;
        const topH = Math.round(stage.height * (portrait ? 0.58 : 0.64));
        const botH = stage.height - topH - gap;
        const topRect = Rect(stage.x, stage.y + botH + gap, stage.width, topH);

        // 1. 上方大画幅：2.5D 透视路面绕障实机动画
        uiDraw.drawRect(topRect, Color(13, 17, 26, 232));
        drawFiligreeCorners(uiInkDraw, uiArt, "tut_p2_top", topRect.x, topRect.y, topRect.width, topRect.height, PALETTE.cyanDim, 0.7, 24, true, 2);

        const depthKey = mode === "kbm" ? "W / S" : "左摇杆上下";
        texts.put("md", "遇障挡路 · 按 [" + depthKey + "] 往里侧绕过", topRect.x + 26, topRect.y + topRect.height - 28, toColor(PALETTE.textBright), 0, 0.5, TextAlign.Left, 1.2, 0.98, 0.08);

        // 透视三层石路（梯形地面：外侧宽，里侧略窄且靠上，一眼懂 2.5D 纵深）
        const roadBot = topRect.y + 26;
        const roadH = Math.min(186, topRect.height - 96);
        const roadTop = roadBot + roadH;
        const inset = Math.min(82, topRect.width * 0.08);
        const rL = topRect.x + 36;
        const rR = topRect.x + topRect.width - 36;

        uiDraw.drawPolygon([
            Vec2(rL, roadBot),
            Vec2(rR, roadBot),
            Vec2(rR - inset, roadTop),
            Vec2(rL + inset, roadTop),
        ], Color(22, 26, 36, 220), 1.0, toColor(PALETTE.silkDim, 120));

        const yMidLine = roadBot + roadH * 0.36;
        const yFarLine = roadBot + roadH * 0.68;
        uiInkDraw.drawSegment(Vec2(rL + inset * 0.36, yMidLine), Vec2(rR - inset * 0.36, yMidLine), 0.85, toColor(PALETTE.silkDim, 110));
        uiInkDraw.drawSegment(Vec2(rL + inset * 0.68, yFarLine), Vec2(rR - inset * 0.68, yFarLine), 0.85, toColor(PALETTE.cyanDim, 130));

        // 左侧三道极简标签
        texts.put("xs", "里侧", rL + inset * 0.82 + 12, (yFarLine + roadTop) * 0.5, toColor(PALETTE.amberCore), 0, 0.5, TextAlign.Left, 0.4, 0.94, 0.08);
        texts.put("xs", "主路", rL + inset * 0.52 + 12, (yMidLine + yFarLine) * 0.5, toColor(PALETTE.textMid), 0, 0.5, TextAlign.Left, 0.4, 0.86, 0.08);
        texts.put("xs", "外侧", rL + inset * 0.18 + 12, (roadBot + yMidLine) * 0.5, toColor(PALETTE.textDim), 0, 0.5, TextAlign.Left, 0.4, 0.80, 0.08);

        // 中道挡路木栏 + 里侧发光铜针目标
        const laneMidY = (yMidLine + yFarLine) * 0.5 - 6;
        const laneFarY = (yFarLine + roadTop) * 0.5 - 4;
        const barX = topRect.x + topRect.width * 0.47;
        const goalX = topRect.x + topRect.width * 0.74;

        drawInkTacticalProp(uiDraw, uiInkDraw, barX, laneMidY, 68, 48, "wood");
        // 发光目标圈 + 青铜司南菱标
        const pulse = 0.72 + 0.28 * Math.sin(this.time * 4.2);
        fillRadialGlow(uiGlow, goalX, laneFarY + 26, 30 * pulse, 24 * pulse, toColor(PALETTE.amberCore, 72), Color(244, 234, 214, 0), 10);
        drawThinRing(uiInkDraw, Vec2(goalX, laneFarY + 4), 21, 1.8, toColor(PALETTE.amberCore, 220));
        drawDiamond(uiInkDraw, goalX, laneFarY + 42, 10, 10, Color(14, 18, 26, 225), 1.4, toColor(PALETTE.amberCore, 248));
        drawDiamond(uiInkDraw, goalX, laneFarY + 42, 4.5, 4.5, toColor(PALETTE.amberCore, 250));

        // 绕行折线路径虚影
        const startX = topRect.x + topRect.width * 0.22;
        const turnX = barX - 96;
        uiInkDraw.drawSegment(Vec2(startX, laneMidY + 6), Vec2(turnX, laneMidY + 6), 1.2, toColor(PALETTE.cyanDim, 130));
        uiInkDraw.drawSegment(Vec2(turnX, laneMidY + 6), Vec2(turnX + 36, laneFarY + 6), 1.4, toColor(PALETTE.cyan, 185));
        drawArrowSegment(uiInkDraw, turnX + 36, laneFarY + 6, goalX - 24, laneFarY + 6, toColor(PALETTE.cyan, 195), 1.4);

        // 实机周戍循环走位演示（4.2s 周期）
        const p = (this.time % 4.2) / 4.2;
        const runFrame = Math.floor(this.time * 7) % 2;
        let zx = startX;
        let zy = laneMidY;
        let zScale = 1.0;
        let moving = true;
        let showUpKey = false;
        let reached = false;

        if (p < 0.24) {
            const k = p / 0.24;
            zx = startX + (turnX - startX) * k;
            zy = laneMidY;
        } else if (p < 0.42) {
            const k = (p - 0.24) / 0.18;
            zx = turnX + 36 * k;
            zy = laneMidY + (laneFarY - laneMidY) * k;
            zScale = 1.0 - 0.14 * k;
            showUpKey = true;
        } else if (p < 0.78) {
            const k = (p - 0.42) / 0.36;
            zx = (turnX + 36) + (goalX - (turnX + 36)) * k;
            zy = laneFarY;
            zScale = 0.86;
        } else {
            zx = goalX;
            zy = laneFarY;
            zScale = 0.86;
            moving = false;
            reached = true;
        }

        drawInkTacticalFigure(uiDraw, uiInkDraw, zx, zy, 88 * zScale, "zhoushu", moving ? "run" : "idle", 1, 1, this.time * 1.7);

        if (showUpKey) {
            drawFloatingKeyBadge(uiInkDraw, texts, zx, zy + 114 * zScale, mode === "kbm" ? "按 W 切里侧" : "上推切里侧", PALETTE.cyanCore, 1);
        }
        if (reached) {
            drawVerdictBadge(uiDraw, uiInkDraw, texts, goalX - 50, laneFarY + 88, 100, 26, true, "绕过抵达");
        }

        // 2. 底部三枚实机徽章（竖屏单列三行；横屏三列并排）
        const cardGap = 16;
        const cardW = (stage.width - cardGap * 2) / 3;
        const by = stage.y;
        if (portrait) {
            const rowGap = 10;
            const rowH = Math.floor((botH - rowGap * 2) / 3);
            const rowW = stage.width;
            let bi = 0;
            for (bi = 0; bi < 3; bi++) {
                const ry = stage.y + (2 - bi) * (rowH + rowGap);
                const rowBox = Rect(stage.x, ry, rowW, rowH);
                uiDraw.drawRect(rowBox, Color(14, 18, 28, 224));
                uiInkDraw.drawRect(rowBox, Color(0, 0, 0, 0), 0.9, toColor(bi === 0 ? PALETTE.cyanDim : (bi === 1 ? PALETTE.amberDim : PALETTE.cyanDim), 158));
                const icy = ry + rowH * 0.46;
                if (bi === 0) {
                    const roleFlip = Math.floor(this.time / 2.2) % 2 === 0;
                    drawInkTacticalFigure(uiDraw, uiInkDraw, stage.x + 40, icy - 20, 48, "zhoushu", "idle", 1, roleFlip ? 1.0 : 0.42);
                    drawInkTacticalFigure(uiDraw, uiInkDraw, stage.x + 82, icy - 18, 38, "xiaoman", "idle", 1, roleFlip ? 0.42 : 1.0);
                    texts.put("sm", roleFlip ? "当前控周戍" : "当前控小满", stage.x + 118, icy + 12, toColor(roleFlip ? PALETTE.cyanCore : PALETTE.amberCore), 0, 0.5, TextAlign.Left, 0.6, 0.98, 0.08);
                    texts.put("xs", "顶栏印章标当前主角", stage.x + 118, icy - 12, toColor(PALETTE.textMid), 0, 0.5, TextAlign.Left, 0.3, 0.90, 0.08);
                } else if (bi === 1) {
                    const m2x = stage.x + 52;
                    fillRadialGlow(uiGlow, m2x, icy, 24 * pulse, 24 * pulse, toColor(PALETTE.amberCore, 65), Color(244, 234, 214, 0), 10);
                    drawDiamond(uiInkDraw, m2x, icy, 11, 11, Color(14, 18, 26, 225), 1.4, toColor(PALETTE.amberCore, 245));
                    drawDiamond(uiInkDraw, m2x, icy, 4.5, 4.5, toColor(PALETTE.amberCore, 250));
                    texts.put("sm", "画面内 · 青铜菱标", stage.x + 88, icy + 12, toColor(PALETTE.amberCore), 0, 0.5, TextAlign.Left, 0.6, 0.98, 0.08);
                    texts.put("xs", "走到发光处即可交互", stage.x + 88, icy - 12, toColor(PALETTE.textMid), 0, 0.5, TextAlign.Left, 0.3, 0.90, 0.08);
                } else {
                    const m3x = stage.x + 46;
                    const nudge = Math.sin(this.time * 4.5) * 4;
                    drawDiamond(uiInkDraw, m3x - 8, icy, 10, 10, Color(14, 18, 26, 225), 1.3, toColor(PALETTE.cyanCore, 235));
                    drawArrowSegment(uiInkDraw, m3x + 6, icy, m3x + 30 + nudge, icy, toColor(PALETTE.cyanCore, 245), 2.0);
                    texts.put("sm", "画面外 · 约 12 步", stage.x + 88, icy + 12, toColor(PALETTE.cyanCore), 0, 0.5, TextAlign.Left, 0.6, 0.98, 0.08);
                    texts.put("xs", "暂歇可随时开关辅助", stage.x + 88, icy - 12, toColor(PALETTE.textMid), 0, 0.5, TextAlign.Left, 0.3, 0.88, 0.08);
                }
            }
            return;
        }

        // 徽章 1：双主角与角色印
        const c1 = Rect(stage.x, by, cardW, botH);
        uiDraw.drawRect(c1, Color(14, 18, 28, 224));
        uiInkDraw.drawRect(c1, Color(0, 0, 0, 0), 0.9, toColor(PALETTE.cyanDim, 155));
        const roleFlip = Math.floor(this.time / 2.2) % 2 === 0;
        drawInkTacticalFigure(uiDraw, uiInkDraw, c1.x + 48, c1.y + 20, 58, "zhoushu", "idle", 1, roleFlip ? 1.0 : 0.45);
        drawInkTacticalFigure(uiDraw, uiInkDraw, c1.x + 98, c1.y + 20, 46, "xiaoman", "idle", 1, roleFlip ? 0.45 : 1.0);
        // 角色印章
        const sealX = c1.x + 144;
        const sealY = c1.y + botH - 44;
        uiDraw.drawRect(Rect(sealX, sealY - 13, 26, 26), toColor(roleFlip ? PALETTE.cyanDim : PALETTE.amberDim, 185));
        uiInkDraw.drawRect(Rect(sealX, sealY - 13, 26, 26), Color(0, 0, 0, 0), 1.1, toColor(roleFlip ? PALETTE.cyanCore : PALETTE.amberCore, 240));
        texts.put("xs", roleFlip ? "戍" : "满", sealX + 13, sealY, toColor(PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 0, 1.0, 0.08);
        texts.put("sm", roleFlip ? "当前控周戍" : "当前控小满", sealX + 36, sealY, toColor(roleFlip ? PALETTE.cyanCore : PALETTE.amberCore), 0, 0.5, TextAlign.Left, 0.6, 0.98, 0.08);
        texts.put("xs", "顶栏印章标当前主角", sealX, c1.y + 42, toColor(PALETTE.textMid), 0, 0.5, TextAlign.Left, 0.3, 0.90, 0.08);

        // 徽章 2：画面内铜针菱标
        const c2 = Rect(stage.x + cardW + cardGap, by, cardW, botH);
        uiDraw.drawRect(c2, Color(14, 18, 28, 224));
        uiInkDraw.drawRect(c2, Color(0, 0, 0, 0), 0.9, toColor(PALETTE.amberDim, 160));
        const m2x = c2.x + 54;
        const m2y = c2.y + botH * 0.54;
        fillRadialGlow(uiGlow, m2x, m2y, 24 * pulse, 24 * pulse, toColor(PALETTE.amberCore, 65), Color(244, 234, 214, 0), 10);
        drawDiamond(uiInkDraw, m2x, m2y, 12, 12, Color(14, 18, 26, 225), 1.4, toColor(PALETTE.amberCore, 245));
        drawDiamond(uiInkDraw, m2x, m2y, 5, 5, toColor(PALETTE.amberCore, 250));
        texts.put("sm", "画面内 · 青铜菱标", c2.x + 96, c2.y + botH - 44, toColor(PALETTE.amberCore), 0, 0.5, TextAlign.Left, 0.6, 0.98, 0.08);
        texts.put("xs", "走到发光处即可交互", c2.x + 96, c2.y + 42, toColor(PALETTE.textMid), 0, 0.5, TextAlign.Left, 0.3, 0.90, 0.08);

        // 徽章 3：画面外边缘箭标
        const c3 = Rect(stage.x + (cardW + cardGap) * 2, by, cardW, botH);
        uiDraw.drawRect(c3, Color(14, 18, 28, 224));
        uiInkDraw.drawRect(c3, Color(0, 0, 0, 0), 0.9, toColor(PALETTE.cyanDim, 160));
        const m3x = c3.x + 48;
        const m3y = c3.y + botH * 0.54;
        const nudge = Math.sin(this.time * 4.5) * 4;
        drawDiamond(uiInkDraw, m3x - 8, m3y, 11, 11, Color(14, 18, 26, 225), 1.3, toColor(PALETTE.cyanCore, 235));
        drawArrowSegment(uiInkDraw, m3x + 6, m3y, m3x + 30 + nudge, m3y, toColor(PALETTE.cyanCore, 245), 2.0);
        texts.put("sm", "画面外 · 约 12 步", c3.x + 96, c3.y + botH - 44, toColor(PALETTE.cyanCore), 0, 0.5, TextAlign.Left, 0.6, 0.98, 0.08);
        texts.put("xs", "暂歇可随时开关辅助", c3.x + 96, c3.y + 42, toColor(PALETTE.textMid), 0, 0.5, TextAlign.Left, 0.3, 0.88, 0.08);
    }

    // ==================== 第 3 页：周戍 · 挡枪对比、反击与护送（全实机动画剧场） ====================
    private drawPage3Combat(
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiArt: AssetSlotHost,
        uiGlow: DrawNode.Type,
        texts: TextPool,
        stage: Rect.Type,
        mode: InputMode,
        layout: GamepadLayout,
        portrait: boolean = false,
    ): void {
        const target = getActiveTarget();
        const coverKey = target.keyTagFor("cover", mode, layout);
        const fireKey = target.keyTagFor("fire", mode, layout);
        const jumpKey = target.keyTagFor("jump", mode, layout);
        const interKey = target.keyTagFor("interact", mode, layout);

        const gap = portrait ? 14 : 18;
        let left: Rect.Type;
        let rTop: Rect.Type;
        let rBot: Rect.Type;
        if (portrait) {
            // 竖屏单列三块：挡枪对比（上）→ 翻滚反击（中）→ 推车安抚（下）
            const topH = Math.round(stage.height * 0.46);
            const rest = stage.height - topH - gap * 2;
            const midH = Math.floor(rest * 0.5);
            left = Rect(stage.x, stage.y + stage.height - topH, stage.width, topH);
            rTop = Rect(stage.x, stage.y + stage.height - topH - gap - midH, stage.width, midH);
            rBot = Rect(stage.x, stage.y, stage.width, midH);
        } else {
            const leftW = Math.round(stage.width * 0.53);
            const rightW = stage.width - leftW - gap;
            left = Rect(stage.x, stage.y, leftW, stage.height);
            const halfH = Math.floor((stage.height - gap) * 0.5);
            rTop = Rect(stage.x + leftW + gap, stage.y + halfH + gap, rightW, stage.height - halfH - gap);
            rBot = Rect(stage.x + leftW + gap, stage.y, rightW, halfH);
        }

        // ---------- 左侧大格：掩体挡枪 ✓ vs ✕ 同步循环动画（3.4s 周期） ----------
        uiDraw.drawRect(left, Color(13, 17, 26, 232));
        drawFiligreeCorners(uiInkDraw, uiArt, "tut_p3_l", left.x, left.y, left.width, left.height, PALETTE.cyanDim, 0.72, 22, true, 2);
        texts.put("md", "红线亮起 · 背靠掩体挡枪", left.x + 22, left.y + left.height - 26, toColor(PALETTE.textBright), 0, 0.5, TextAlign.Left, 1.0, 0.98, 0.08);

        const cyc = (this.time % 3.4) / 3.4;
        const aiming = cyc < 0.48;
        const firing = cyc >= 0.48 && cyc < 0.66;
        const hitPhase = cyc >= 0.54;

        const pad = 20;
        const innerW = left.width - pad * 2;
        const sceneH = Math.floor((left.height - 102) * 0.5);
        const topSceneY = left.y + 46 + sceneH + 12;
        const botSceneY = left.y + 46;

        // 上分屏：✓ 站在来敌相反一侧（安全挡弹）
        uiDraw.drawRect(Rect(left.x + pad, topSceneY, innerW, sceneH), Color(12, 22, 22, 220));
        uiInkDraw.drawRect(Rect(left.x + pad, topSceneY, innerW, sceneH), Color(0, 0, 0, 0), 1.0, toColor(PALETTE.emeraldDim, 180));
        const gTop = topSceneY + 18;
        uiInkDraw.drawSegment(Vec2(left.x + pad + 10, gTop), Vec2(left.x + pad + innerW - 10, gTop), 1.0, toColor(PALETTE.silkDim, 130));

        const covX1 = left.x + pad + innerW * 0.46;
        const enX1 = left.x + pad + innerW * 0.84;
        const zsX1 = covX1 - 44;
        drawInkTacticalProp(uiDraw, uiInkDraw, covX1, gTop, 52, 46, "stone");
        drawInkTacticalFigure(uiDraw, uiInkDraw, zsX1, gTop, 82, "zhoushu", "cover", 1);
        drawInkTacticalFigure(uiDraw, uiInkDraw, enX1, gTop, 78, "enemy", "fire", -1);

        if (aiming) {
            uiInkDraw.drawSegment(Vec2(enX1 - 32, gTop + 56), Vec2(covX1 + 26, gTop + 34), 1.5, toColor(PALETTE.rouge, 215));
        } else if (firing) {
            drawDiamond(uiInkDraw, enX1 - 34, gTop + 56, 6, 4, toColor(PALETTE.amberCore, 245));
            uiInkDraw.drawSegment(Vec2(enX1 - 34, gTop + 56), Vec2(covX1 + 26, gTop + 34), 2.4, toColor(PALETTE.amberCore, 245));
            drawDiamond(uiInkDraw, covX1 + 24, gTop + 34, 7, 7, toColor(PALETTE.amberCore, 240));
            fillRadialGlow(uiGlow, covX1 + 24, gTop + 34, 22, 22, toColor(PALETTE.amberCore, 120), Color(244, 234, 214, 0), 8);
        }
        uiInkDraw.drawArc(Vec2(covX1 - 12, gTop + 36), 24, -55, 55, 2.2, toColor(PALETTE.emerald, hitPhase ? 250 : 175));
        drawFloatingKeyBadge(uiInkDraw, texts, zsX1, gTop + 88, coverKey, PALETTE.emerald, aiming ? 1 : 0.4);
        drawVerdictBadge(uiDraw, uiInkDraw, texts, left.x + pad + 10, topSceneY + sceneH - 34, 118, 26, true, "背面挡住", hitPhase ? 1 : 0.78);

        // 下分屏：✕ 站在来敌同一侧（暴露挨枪）
        uiDraw.drawRect(Rect(left.x + pad, botSceneY, innerW, sceneH), Color(24, 14, 18, 220));
        uiInkDraw.drawRect(Rect(left.x + pad, botSceneY, innerW, sceneH), Color(0, 0, 0, 0), 1.0, toColor(PALETTE.rougeSoft, 185));
        const gBot = botSceneY + 18;
        uiInkDraw.drawSegment(Vec2(left.x + pad + 10, gBot), Vec2(left.x + pad + innerW - 10, gBot), 1.0, toColor(PALETTE.silkDim, 130));

        const covX2 = left.x + pad + innerW * 0.34;
        const zsX2 = covX2 + 46;
        const enX2 = left.x + pad + innerW * 0.84;
        drawInkTacticalProp(uiDraw, uiInkDraw, covX2, gBot, 52, 46, "stone");
        drawInkTacticalFigure(uiDraw, uiInkDraw, zsX2, gBot, 82, "zhoushu", hitPhase ? "hit" : "cover", 1);
        drawInkTacticalFigure(uiDraw, uiInkDraw, enX2, gBot, 78, "enemy", "fire", -1);

        if (aiming) {
            uiInkDraw.drawSegment(Vec2(enX2 - 32, gBot + 56), Vec2(zsX2 + 12, gBot + 48), 1.6, toColor(PALETTE.rouge, 235));
        } else if (firing) {
            drawDiamond(uiInkDraw, enX2 - 34, gBot + 56, 6, 4, toColor(PALETTE.amberCore, 245));
            uiInkDraw.drawSegment(Vec2(enX2 - 34, gBot + 56), Vec2(zsX2 + 10, gBot + 48), 2.6, toColor(PALETTE.rouge, 250));
            fillRadialGlow(uiGlow, zsX2 + 8, gBot + 48, 26, 26, toColor(PALETTE.rouge, 140), Color(182, 58, 56, 0), 8);
        }
        drawVerdictBadge(uiDraw, uiInkDraw, texts, left.x + pad + 10, botSceneY + sceneH - 34, 118, 26, false, "正面挨枪", hitPhase ? 1 : 0.78);

        texts.put("xs", "站掩体背面按 [" + coverKey + "] 贴靠 · 城门守住 4/5 血入双人线", left.x + left.width * 0.5, left.y + 22, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0.4, 0.94, 0.08);

        // ---------- 右上小格：全向无敌翻滚 + 瞄射火药桶 ----------
        uiDraw.drawRect(rTop, Color(13, 17, 26, 232));
        drawFiligreeCorners(uiInkDraw, uiArt, "tut_p3_rt", rTop.x, rTop.y, rTop.width, rTop.height, PALETTE.rougeSoft, 0.72, 18, true, 2);
        texts.put("sm", "全向翻滚躲线 · 3D 瞄准反击", rTop.x + 20, rTop.y + rTop.height - 24, toColor(PALETTE.textBright), 0, 0.5, TextAlign.Left, 0.8, 0.98, 0.08);

        const gRT = rTop.y + 46;
        uiInkDraw.drawSegment(Vec2(rTop.x + 20, gRT), Vec2(rTop.x + rTop.width - 20, gRT), 1.0, toColor(PALETTE.silkDim, 130));
        const rc = (this.time % 3.6) / 3.6;
        const rEnX = rTop.x + rTop.width * 0.78;
        let rZsX = rTop.x + rTop.width * 0.24;
        if (rc < 0.26) {
            uiInkDraw.drawSegment(Vec2(rEnX - 30, gRT + 56), Vec2(rZsX + 12, gRT + 56), 1.6, toColor(PALETTE.rouge, 225));
            drawInkTacticalFigure(uiDraw, uiInkDraw, rZsX, gRT, 80, "zhoushu", "idle", 1);
            drawInkTacticalFigure(uiDraw, uiInkDraw, rEnX, gRT, 76, "enemy", "fire", -1);
            drawFloatingKeyBadge(uiInkDraw, texts, rZsX, gRT + 94, jumpKey, PALETTE.cyan, 1);
        } else if (rc < 0.54) {
            const k = (rc - 0.26) / 0.28;
            rZsX = rTop.x + rTop.width * (0.24 + 0.18 * k);
            uiInkDraw.drawSegment(Vec2(rEnX - 30, gRT + 56), Vec2(rTop.x + 26, gRT + 56), 1.4, toColor(PALETTE.rouge, 170));
            drawInkTacticalFigure(uiDraw, uiInkDraw, rZsX, gRT, 80, "zhoushu", "roll", 1);
            drawInkTacticalFigure(uiDraw, uiInkDraw, rEnX, gRT, 76, "enemy", "fire", -1);
        } else {
            rZsX = rTop.x + rTop.width * 0.42;
            const shot = rc < 0.74;
            const down = rc > 0.64;
            drawInkTacticalFigure(uiDraw, uiInkDraw, rZsX, gRT, 80, "zhoushu", shot ? "fire" : "idle", 1);
            drawInkTacticalFigure(uiDraw, uiInkDraw, rEnX, gRT, 76, "enemy", down ? "down" : "fire", -1);
            if (shot) {
                drawDiamond(uiInkDraw, rZsX + 46, gRT + 56, 6, 4, toColor(PALETTE.amberCore, 245));
                uiInkDraw.drawSegment(Vec2(rZsX + 48, gRT + 56), Vec2(rEnX - 12, gRT + (down ? 20 : 54)), 2.2, toColor(PALETTE.amberCore, 245));
            }
            drawFloatingKeyBadge(uiInkDraw, texts, rZsX, gRT + 94, fireKey, PALETTE.rouge, shot ? 1 : 0.4);
        }
        texts.put("xs", "[" + jumpKey + "] 无敌翻滚  ·  [" + fireKey + "] 瞄射敌兵/火药桶", rTop.x + rTop.width * 0.5, rTop.y + 20, toColor(PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 0.4, 0.92, 0.08);

        // ---------- 右下小格：推红布车 + 连按两下安抚小满 ----------
        uiDraw.drawRect(rBot, Color(13, 17, 26, 232));
        drawFiligreeCorners(uiInkDraw, uiArt, "tut_p3_rb", rBot.x, rBot.y, rBot.width, rBot.height, PALETTE.amberDim, 0.72, 18, true, 2);
        const subGap = 12;
        const subW = (rBot.width - 32 - subGap) * 0.5;
        const subX1 = rBot.x + 16;
        const subX2 = subX1 + subW + subGap;
        const gRB = rBot.y + 46;
        uiInkDraw.drawSegment(Vec2(subX1 + subW + subGap * 0.5, rBot.y + 16), Vec2(subX1 + subW + subGap * 0.5, rBot.y + rBot.height - 16), 0.8, toColor(PALETTE.silkDim, 110));

        // 左半：推红布车入发光轮窝
        texts.put("sm", "推红布车入窝", subX1 + subW * 0.5, rBot.y + rBot.height - 22, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0.6, 0.96, 0.08);
        uiInkDraw.drawSegment(Vec2(subX1 + 8, gRB), Vec2(subX1 + subW - 8, gRB), 1.0, toColor(PALETTE.silkDim, 130));
        const pc = (this.time % 3.2) / 3.2;
        const pushFrac = Math.min(1, pc / 0.68);
        const dockX = subX1 + subW * 0.76;
        drawThinRing(uiInkDraw, Vec2(dockX, gRB + 8), 15, 1.6, toColor(PALETTE.amberCore, 215));
        const cartX = subX1 + subW * 0.44 + (dockX - (subX1 + subW * 0.44)) * pushFrac;
        drawInkTacticalProp(uiDraw, uiInkDraw, cartX, gRB, 54, 38, "cart");
        drawInkTacticalFigure(uiDraw, uiInkDraw, cartX - 38, gRB, 74, "zhoushu", "push", 1, 1, this.time * 1.4);
        if (pushFrac >= 0.98) {
            drawCheckMark(uiInkDraw, dockX, gRB + 54, 7, toColor(PALETTE.emerald, 245));
        }
        texts.put("xs", "握柄 [" + interKey + "] 推入", subX1 + subW * 0.5, rBot.y + 20, toColor(PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 0.3, 0.90, 0.08);

        // 右半：安抚受惊小满（3 颗红惊标 -> 连按 2 下 E -> 起身）
        texts.put("sm", "安抚受惊小满", subX2 + subW * 0.5, rBot.y + rBot.height - 22, toColor(PALETTE.emerald), 0.5, 0.5, TextAlign.Center, 0.6, 0.96, 0.08);
        uiInkDraw.drawSegment(Vec2(subX2 + 8, gRB), Vec2(subX2 + subW - 8, gRB), 1.0, toColor(PALETTE.silkDim, 130));
        const cc = (this.time % 3.2) / 3.2;
        const calmed = cc > 0.65;
        const xmX = subX2 + subW * 0.68;
        const czsX = subX2 + subW * 0.32;
        drawInkTacticalFigure(uiDraw, uiInkDraw, xmX, gRB, 56, "xiaoman", calmed ? "idle" : "fear", -1);
        drawInkTacticalFigure(uiDraw, uiInkDraw, czsX, gRB, 74, "zhoushu", calmed ? "idle" : "knock", 1);
        if (!calmed) {
            let d = 0;
            for (d = 0; d < 3; d++) {
                drawDiamond(uiInkDraw, xmX - 16 + d * 16, gRB + 86, 4.5, 4.5, toColor(PALETTE.rouge, 235));
            }
            const tapFlash = (Math.floor(cc * 10) % 2) === 0 ? 1 : 0.3;
            drawFloatingKeyBadge(uiInkDraw, texts, czsX + 18, gRB + 104, interKey + " x2", PALETTE.amberCore, tapFlash);
        } else {
            drawCheckMark(uiInkDraw, xmX, gRB + 86, 7.5, toColor(PALETTE.emerald, 245));
        }
        texts.put("xs", "走近连按两下 [" + interKey + "]", subX2 + subW * 0.5, rBot.y + 20, toColor(PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 0.3, 0.90, 0.08);
    }

    // ==================== 第 4 页：小满 · 轻步钻桌与丢瓶引怪（左右双实机剧场） ====================
    private drawPage4Stealth(
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiArt: AssetSlotHost,
        uiGlow: DrawNode.Type,
        texts: TextPool,
        stage: Rect.Type,
        mode: InputMode,
        layout: GamepadLayout,
        portrait: boolean = false,
    ): void {
        const target = getActiveTarget();
        const crouchKey = target.keyTagFor("crouch", mode, layout);
        const interKey = target.keyTagFor("interact", mode, layout);
        const aimKey = target.keyTagFor("aim", mode, layout);

        const gap = 18;
        let left: Rect.Type;
        let right: Rect.Type;
        if (portrait) {
            // 竖屏单列：上「压下脚步」、下「丢瓶引怪」
            const halfH = Math.floor((stage.height - gap) * 0.5);
            left = Rect(stage.x, stage.y + halfH + gap, stage.width, stage.height - halfH - gap);
            right = Rect(stage.x, stage.y, stage.width, halfH);
        } else {
            const halfW = Math.floor((stage.width - gap) * 0.5);
            left = Rect(stage.x, stage.y, halfW, stage.height);
            right = Rect(stage.x + halfW + gap, stage.y, stage.width - halfW - gap, stage.height);
        }

        // ---------- 左半：三档脚步声圈 + 真实小满蹲着钻桌底 ----------
        uiDraw.drawRect(left, Color(13, 17, 26, 232));
        drawFiligreeCorners(uiInkDraw, uiArt, "tut_p4_l", left.x, left.y, left.width, left.height, PALETTE.emeraldDim, 0.72, 22, true, 2);
        texts.put("md", "压低脚步 · 蹲下钻低处", left.x + 22, left.y + left.height - 26, toColor(PALETTE.textBright), 0, 0.5, TextAlign.Left, 1.0, 0.98, 0.08);

        // 上子格：三档姿态声圈实机对比（跑 / 轻步 / 蹲走）
        const pad = 20;
        const innerW = left.width - pad * 2;
        const topSubH = Math.floor((left.height - 96) * 0.48);
        const topSubY = left.y + left.height - 50 - topSubH;
        uiDraw.drawRect(Rect(left.x + pad, topSubY, innerW, topSubH), Color(11, 15, 22, 224));
        uiInkDraw.drawRect(Rect(left.x + pad, topSubY, innerW, topSubH), Color(0, 0, 0, 0), 0.9, toColor(PALETTE.emeraldDim, 145));

        const gNoise = topSubY + 56;
        const activePose = Math.floor(this.time / 1.4) % 3;
        const pulse = 0.85 + 0.15 * Math.sin(this.time * 6.0);
        const colW = innerW / 3;
        const poses: { pose: "run" | "idle" | "crouch"; r: number; col: RGBA; label: string }[] = [
            { pose: "run", r: 34, col: PALETTE.rouge, label: "跑 · 易惊敌" },
            { pose: "idle", r: 22, col: PALETTE.amber, label: mode === "kbm" ? "SHIFT 轻步" : "轻推摇杆" },
            { pose: "crouch", r: 12, col: PALETTE.emerald, label: crouchKey + " 蹲走" },
        ];
        let pi = 0;
        for (pi = 0; pi < 3; pi++) {
            const pSpec = poses[pi];
            const px = left.x + pad + colW * (pi + 0.5);
            const focus = pi === activePose;
            const rr = pSpec.r * (focus ? pulse : 0.92);
            drawThinRing(uiInkDraw, Vec2(px, gNoise + 6), rr, focus ? 2.0 : 1.3, toColor(pSpec.col, focus ? 245 : 140));
            drawInkTacticalFigure(uiDraw, uiInkDraw, px, gNoise + 4, 56, "xiaoman", pSpec.pose, 1, focus ? 1.0 : 0.62, this.time * 1.5);
            texts.put("xs", pSpec.label, px, topSubY + 14, toColor(focus ? PALETTE.textBright : pSpec.col), 0.5, 0.5, TextAlign.Center, 0.2, focus ? 0.98 : 0.86, 0.08);
        }

        // 下子格：真实小满蹲着钻过木桌
        const botSubY = left.y + 44;
        const botSubH = topSubY - botSubY - 14;
        uiDraw.drawRect(Rect(left.x + pad, botSubY, innerW, botSubH), Color(11, 15, 22, 224));
        uiInkDraw.drawRect(Rect(left.x + pad, botSubY, innerW, botSubH), Color(0, 0, 0, 0), 0.9, toColor(PALETTE.cyanDim, 145));

        const gDuck = botSubY + 26;
        const tableCx = left.x + left.width * 0.5;
        uiInkDraw.drawSegment(Vec2(left.x + pad + 14, gDuck), Vec2(left.x + pad + innerW - 14, gDuck), 1.0, toColor(PALETTE.silkDim, 130));
        drawInkTacticalProp(uiDraw, uiInkDraw, tableCx, gDuck, 136, 66, "table");

        const dc = (this.time % 3.6) / 3.6;
        const xStart = left.x + pad + 54;
        const xEnd = left.x + pad + innerW - 54;
        const mx = xStart + (xEnd - xStart) * Math.min(1, dc / 0.82);
        const under = mx > tableCx - 86 && mx < tableCx + 86;
        drawInkTacticalFigure(uiDraw, uiInkDraw, mx, gDuck, 62, "xiaoman", under ? "crouch" : "run", 1, 1, this.time * 1.8);
        if (under) {
            drawFloatingKeyBadge(uiInkDraw, texts, mx, gDuck + 82, crouchKey, PALETTE.emerald, 1);
        } else if (dc >= 0.82) {
            drawCheckMark(uiInkDraw, mx, gDuck + 86, 7.5, toColor(PALETTE.emerald, 245));
        }

        texts.put("xs", "按 [" + crouchKey + "] 蹲下钻桌底 / 矮洞，避开敌人视线", left.x + left.width * 0.5, left.y + 20, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0.3, 0.92, 0.08);

        // ---------- 右半：瓶架拾瓶 → 砸铁盆双响 → 守卫冒问号走开 ----------
        uiDraw.drawRect(right, Color(13, 17, 26, 232));
        drawFiligreeCorners(uiInkDraw, uiArt, "tut_p4_r", right.x, right.y, right.width, right.height, PALETTE.amberDim, 0.72, 22, true, 2);
        texts.put("md", "丢瓶砸铁盆 · 声东击西", right.x + 22, right.y + right.height - 26, toColor(PALETTE.textBright), 0, 0.5, TextAlign.Left, 1.0, 0.98, 0.08);

        const rPad = 20;
        const rInW = right.width - rPad * 2;
        const sceneY = right.y + 114;
        const sceneH = right.height - 166;
        uiDraw.drawRect(Rect(right.x + rPad, sceneY, rInW, sceneH), Color(11, 15, 22, 224));
        uiInkDraw.drawRect(Rect(right.x + rPad, sceneY, rInW, sceneH), Color(0, 0, 0, 0), 0.9, toColor(PALETTE.amberDim, 150));

        const gThrow = sceneY + 38;
        uiInkDraw.drawSegment(Vec2(right.x + rPad + 12, gThrow), Vec2(right.x + rPad + rInW - 12, gThrow), 1.1, toColor(PALETTE.silkDim, 145));

        const xmX = right.x + rPad + rInW * 0.14;
        const softX = right.x + rPad + rInW * 0.34;
        const brickX = right.x + rPad + rInW * 0.51;
        const basinX = right.x + rPad + rInW * 0.68;
        const guardHomeX = right.x + rPad + rInW * 0.87;

        // 地面三材质实物
        drawInkTacticalProp(uiDraw, uiInkDraw, xmX - 28, gThrow + 16, 32, 28, "rack");
        drawInkTacticalProp(uiDraw, uiInkDraw, softX, gThrow - 2, 52, 12, "soft");
        drawInkTacticalProp(uiDraw, uiInkDraw, brickX, gThrow - 2, 52, 12, "brick");

        const tc = (this.time % 4.4) / 4.4;
        const landed = tc >= 0.46;
        drawInkTacticalProp(uiDraw, uiInkDraw, basinX, gThrow + 10, 44, 24, landed ? "basin_tilt" : "basin");

        // 抛物线虚线（始终微弱可见）
        const arcPeak = Math.min(130, sceneH - 96);
        let k = 0;
        for (k = 0; k < 12; k++) {
            if (k % 2 !== 0) continue;
            const t0 = k / 12;
            const t1 = (k + 1) / 12;
            const px0 = (xmX + 16) + (basinX - (xmX + 16)) * t0;
            const py0 = gThrow + 46 + Math.sin(t0 * Math.PI) * arcPeak;
            const px1 = (xmX + 16) + (basinX - (xmX + 16)) * t1;
            const py1 = gThrow + 46 + Math.sin(t1 * Math.PI) * arcPeak;
            uiInkDraw.drawSegment(Vec2(px0, py0), Vec2(px1, py1), 1.4, toColor(PALETTE.amberCore, tc < 0.46 ? 215 : 80));
        }

        // 小满动作：瞄准 -> 投出 -> 溜走
        if (tc < 0.24) {
            drawInkTacticalFigure(uiDraw, uiInkDraw, xmX, gThrow, 62, "xiaoman", "idle", 1);
            drawFloatingKeyBadge(uiInkDraw, texts, xmX + 24, gThrow + 84, aimKey, PALETTE.amberCore, 1);
        } else if (tc < 0.46) {
            drawInkTacticalFigure(uiDraw, uiInkDraw, xmX, gThrow, 62, "xiaoman", "fire", 1);
            const fly = (tc - 0.24) / 0.22;
            const bx = (xmX + 16) + (basinX - (xmX + 16)) * fly;
            const by = gThrow + 46 + Math.sin(fly * Math.PI) * arcPeak;
            drawInkTacticalProp(uiDraw, uiInkDraw, bx, by, 14, 18, "bottle");
        } else {
            drawInkTacticalFigure(uiDraw, uiInkDraw, xmX + 20 * Math.min(1, (tc - 0.46) / 0.35), gThrow, 62, "xiaoman", "crouch", 1, 1, this.time * 1.6);
            // 砸中铁盆双层金波纹！
            const ringT = Math.min(1, (tc - 0.46) / 0.40);
            const r1 = 12 + ringT * 38;
            const r2 = 6 + Math.max(0, ringT - 0.22) * 34;
            const alpha = Math.round(235 * (1 - ringT * 0.72));
            fillRadialGlow(uiGlow, basinX, gThrow + 12, 34, 24, toColor(PALETTE.amberCore, Math.round(95 * (1 - ringT * 0.6))), Color(244, 234, 214, 0), 10);
            drawThinRing(uiInkDraw, Vec2(basinX, gThrow + 12), r1, 2.0, toColor(PALETTE.amberCore, alpha));
            if (ringT > 0.22) {
                drawThinRing(uiInkDraw, Vec2(basinX, gThrow + 12), r2, 1.6, toColor(PALETTE.amber, alpha));
            }
        }

        // 右侧巡逻守卫反应：听到铁盆双响 -> 冒「？」转身走向铁盆
        let gX = guardHomeX;
        let gPose: "idle" | "run" = "idle";
        let gFacing = -1;
        if (tc >= 0.52 && tc < 0.66) {
            texts.put("md", "?", gX, gThrow + 92, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0, 1.0, 0.08);
        } else if (tc >= 0.66) {
            const walk = Math.min(1, (tc - 0.66) / 0.28);
            gX = guardHomeX - (guardHomeX - (basinX + 34)) * walk;
            gPose = "run";
            texts.put("sm", "?", gX, gThrow + 92, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0, 0.92, 0.08);
        }
        drawInkTacticalFigure(uiDraw, uiInkDraw, gX, gThrow, 74, "scavenger", gPose, gFacing, 1, this.time * 1.4);

        // 三材质极简对照条（直接压在地面下方）
        const legY = right.y + 68;
        const legW = (rInW - 16) / 3;
        const drawMatPill = (idx: number, title: string, accent: RGBA, best: boolean): void => {
            const px = right.x + rPad + idx * (legW + 8);
            uiDraw.drawRect(Rect(px, legY, legW, 34), best ? Color(34, 28, 18, 232) : Color(16, 20, 30, 210));
            uiInkDraw.drawRect(Rect(px, legY, legW, 34), Color(0, 0, 0, 0), best ? 1.35 : 0.85, toColor(accent, best ? 240 : 145));
            texts.put("xs", title, px + legW * 0.5, legY + 17, toColor(best ? PALETTE.amberCore : accent), 0.5, 0.5, TextAlign.Center, 0.3, best ? 0.98 : 0.90, 0.08);
        };
        drawMatPill(0, "软土 · 无声", PALETTE.textDim, false);
        drawMatPill(1, "砖地 · 响一声", PALETTE.cyanCore, false);
        drawMatPill(2, "铁盆 · 双响最久", PALETTE.amberCore, true);

        texts.put("xs", "[" + interKey + "] 拾瓶  ·  按住 [" + aimKey + "] 瞄准松手投出", right.x + right.width * 0.5, right.y + 26, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0.3, 0.94, 0.08);
    }
}

// ============================================================================
// 2. 局内随用随教轻示范卡（JitTipCardRenderer — 非阻塞滑入，用即自动完成）
// ============================================================================

export type JitTipKind = "reload" | "craft";

/** 随用随教轻示范卡「知道了」按钮的舞台 UI 坐标矩形（供绘制与触屏直点热区共用同一几何）。 */
export function computeJitTipCloseRect(uiW: number, uiH: number, safe: SafeInsets, kind: JitTipKind): Rect.Type {
    const cardW = 316;
    const cardH = kind === "reload" ? 252 : 220;
    const cardX = uiW - cardW - 22 - safe.right;
    const cardY = uiH - 76 - safe.top - cardH;
    return Rect(cardX + cardW - 74, cardY + cardH - 34, 62, 22);
}

export interface JitTipInput {
    dt: number;
    inside: boolean;
    pointer: Vec2.Type;
    click: boolean;
    mode: InputMode;
    layout: GamepadLayout;
    safe: SafeInsets;
}

export type JitTipResult = "none" | "consumed" | "dismissed";

export class JitTipCardRenderer {
    activeKind: JitTipKind | undefined = undefined;
    private elapsed = 0;
    private demoIdx = 0;
    private demoManual = false;

    show(kind: JitTipKind): void {
        if (this.activeKind === kind) return;
        this.activeKind = kind;
        this.elapsed = 0;
        this.demoIdx = 0;
        this.demoManual = false;
    }

    dismiss(): void {
        this.activeKind = undefined;
        this.elapsed = 0;
    }

    updateAndDraw(
        inp: JitTipInput,
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiArt: AssetSlotHost,
        uiGlow: DrawNode.Type,
        texts: TextPool,
        uiW: number,
        uiH: number,
        onSound?: (kind: "hover" | "confirm" | "back" | "start" | "toggle") => void,
    ): JitTipResult {
        if (this.activeKind === undefined) return "none";

        this.elapsed += Math.min(0.05, Math.max(0, inp.dt));
        // 超过 18 秒无干扰自动收起
        if (this.elapsed >= 18.0) {
            this.dismiss();
            return "dismissed";
        }

        const isReload = this.activeKind === "reload";
        const cardW = 316;
        const cardH = isReload ? 252 : 220;
        const slideT = Math.min(1, this.elapsed / 0.24);
        const ease = 1 - (1 - slideT) * (1 - slideT);
        const targetX = uiW - cardW - 22 - inp.safe.right;
        const cardX = targetX + (1 - ease) * 72;
        const cardY = uiH - 76 - inp.safe.top - cardH;
        const cardRect = Rect(cardX, cardY, cardW, cardH);

        const closeBox = computeJitTipCloseRect(uiW, uiH, inp.safe, this.activeKind);
        const closeHover = inp.inside && closeBox.containsPoint(inp.pointer);

        if (inp.click && closeHover) {
            if (onSound !== undefined) onSound("confirm");
            this.dismiss();
            return "dismissed";
        }

        // 底卡
        uiDraw.drawRect(cardRect, Color(13, 17, 27, 236));
        drawFiligreeCorners(uiInkDraw, uiArt, "jit_tip_frame", cardX, cardY, cardW, cardH, PALETTE.amberCore, 0.82, 18, true, 5);

        // 关闭小钮
        uiDraw.drawRect(closeBox, Color(26, 32, 46, closeHover ? 240 : 195));
        uiInkDraw.drawRect(closeBox, Color(0, 0, 0, 0), 0.9, toColor(closeHover ? PALETTE.amberCore : PALETTE.silkDim, 220));
        texts.put("xs", "知道了", closeBox.x + closeBox.width * 0.5, closeBox.y + closeBox.height * 0.5, toColor(closeHover ? PALETTE.amberCore : PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 0.2, 0.92, 0.08);

        if (isReload) {
            texts.put("sm", "新招 · 慢时换弹", cardX + 16, cardY + cardH - 23, toColor(PALETTE.amberCore), 0, 0.5, TextAlign.Left, 0.8, 0.98, 0.08);
            drawHairline(uiInkDraw, uiArt, "jit_div", cardX + cardW * 0.5, cardY + cardH - 42, cardW - 28, PALETTE.silkDim, 0.5, false, 2);

            const pillW = Math.floor((cardW - 40) / 3);
            const pillY = cardY + 42;
            const pillBoxes: Rect.Type[] = [];
            let i = 0;
            for (i = 0; i < RELOAD_DEMO_PATHS.length; i++) {
                pillBoxes.push(Rect(cardX + 14 + i * (pillW + 6), pillY, pillW, 24));
            }
            const hitPill = hitRectIndex(pillBoxes, inp.pointer, inp.inside);
            let consumed = false;
            if (inp.click && hitPill >= 0) {
                this.demoIdx = hitPill;
                this.demoManual = true;
                consumed = true;
                if (onSound !== undefined) onSound("hover");
            }

            const cycle = 2.6;
            if (!this.demoManual) {
                this.demoIdx = Math.floor(this.elapsed / cycle) % RELOAD_DEMO_PATHS.length;
            }
            const demoProg = (this.elapsed % cycle) / cycle;

            drawReloadGridDemo(uiDraw, uiInkDraw, uiArt, uiGlow, texts, cardX + cardW * 0.5, cardY + 134, 36, this.demoIdx, demoProg, "jit_gl");

            for (i = 0; i < RELOAD_DEMO_PATHS.length; i++) {
                const pb = pillBoxes[i];
                const d = RELOAD_DEMO_PATHS[i];
                const active = i === this.demoIdx;
                uiDraw.drawRect(pb, active ? Color(28, 34, 48, 238) : Color(16, 20, 30, 195));
                uiInkDraw.drawRect(pb, Color(0, 0, 0, 0), active ? 1.25 : 0.8, toColor(d.col, active ? 240 : 140));
                texts.put("xs", d.shortTag, pb.x + pb.width * 0.5, pb.y + pb.height * 0.5, toColor(active ? PALETTE.textBright : d.col), 0.5, 0.5, TextAlign.Center, 0.2, 0.94, 0.08);
            }

            const rKey = reloadKeyTextFor(inp.mode, inp.layout);
            texts.put("xs", "按 [" + rKey + "] 开盘 · 左下连到右上", cardX + cardW * 0.5, cardY + 20, toColor(PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 0.3, 0.92, 0.08);
            if (consumed || (inp.click && inp.inside && cardRect.containsPoint(inp.pointer))) {
                return "consumed";
            }
            return "none";
        }

        // 工台轻示范卡（实机道具对照：木纹筹 -> 引路灯铳 / 铃纹筹 -> 回声铳）
        texts.put("sm", "山腰工台 · 改制火铳", cardX + 16, cardY + cardH - 23, toColor(PALETTE.amberCore), 0, 0.5, TextAlign.Left, 0.8, 0.98, 0.08);
        drawHairline(uiInkDraw, uiArt, "jit_div", cardX + cardW * 0.5, cardY + cardH - 42, cardW - 28, PALETTE.silkDim, 0.5, false, 2);

        const row1Y = cardY + cardH - 86;
        const row2Y = cardY + cardH - 144;
        const drawRecipeRow = (ry: number, matGlyph: "light" | "echo", tag: string, label: string, accent: RGBA, key: string): void => {
            uiDraw.drawRect(Rect(cardX + 14, ry - 22, cardW - 28, 46), Color(18, 22, 32, 220));
            uiInkDraw.drawRect(Rect(cardX + 14, ry - 22, cardW - 28, 46), Color(0, 0, 0, 0), 0.9, toColor(accent, 155));
            drawReloadPatternGlyph(uiInkDraw, cardX + 38, ry, 10, matGlyph, accent, 0.96, uiArt, key + "_m", 4);
            drawArrowSegment(uiInkDraw, cardX + 58, ry, cardX + 82, ry, toColor(accent, 230), 1.6);
            // 鸟铳墨线简图
            uiInkDraw.drawSegment(Vec2(cardX + 94, ry - 2), Vec2(cardX + 148, ry + 1), 3.0, toColor(accent, 230));
            uiInkDraw.drawSegment(Vec2(cardX + 94, ry - 2), Vec2(cardX + 88, ry - 9), 2.8, toColor(PALETTE.amber, 210));
            texts.put("xs", tag, cardX + 122, ry + 11, toColor(PALETTE.textDim), 0.5, 0.5, TextAlign.Center, 0.2, 0.85, 0.06);
            texts.put("xs", label, cardX + 162, ry, toColor(accent), 0, 0.5, TextAlign.Left, 0.3, 0.96, 0.08);
        };
        drawRecipeRow(row1Y, "light", "木筹", "引路灯铳 · 强灯纹", PALETTE.amberCore, "jit_cr_1");
        drawRecipeRow(row2Y, "echo", "铃筹", "回声铳 · 强铃纹", PALETTE.cyanCore, "jit_cr_2");

        const interKey = getActiveTarget().keyTagFor("interact", inp.mode, inp.layout);
        texts.put("xs", "走近工台按 [" + interKey + "] 改制并当场试射", cardX + cardW * 0.5, cardY + 24, toColor(PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 0.3, 0.92, 0.08);

        if (inp.click && inp.inside && cardRect.containsPoint(inp.pointer)) {
            return "consumed";
        }
        return "none";
    }
}
