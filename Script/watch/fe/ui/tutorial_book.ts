/**
 * 《向西守望》5 页三模动态图文指南（tutorial_book.ts）。
 *
 * 设计要点：
 * - 严格保持四端隔离：零引入 touch_* / gamepad_core / tri_mode_* / platform_mobile，
 *   仅按纯 InputMode 枚举与 TargetRuntime.controlsGuideTabs 动态渲染对应端示意图与要点；
 * - 5 页体系：
 *   1. 操控模式全览（实时切换 键鼠键鼠位图 / 手柄轮廓图（含 Xbox & 日系布局）/ 触屏摇杆手势图）；
 *   2. 双主角、三道纵深与「游戏辅助」铜针信标图例；
 *   3. 周戍：掩体正面挡弹 vs 背向受敌、翻滚翻越、安抚受惊小满与战备；
 *   4. 小满：三姿态声波半径、矮拱桌底蹲行与投瓶三材质（软土/砖地/铁盆）声学对照；
 *   5. 慢时 3×3 换弹盘实时连线演示、安全工台改制与城门 80% 血量双线分叉。
 * - 支持标题页进入（带醒目「开始新手演练」朱砂按钮）与暂停菜单进入（只读图鉴查阅）。
 */

import { Color, DrawNode, Rect, TextAlign, Vec2 } from "Dora";
import { AssetSlotHost } from "Script/watch/fe/assets";
import {
    PALETTE,
    RGBA,
    drawBlossomDot,
    drawDiamond,
    drawFiligreeCorners,
    drawHairline,
    drawSilkKeycap,
    drawSilkVeil,
    fillHGradRect,
    fillRadialGlow,
    toColor,
    visualTextWidth,
} from "Script/watch/fe/theme";
import { drawReloadPatternGlyph } from "Script/watch/fe/ui/reload_glyph";
import { TextPool } from "Script/watch/fe/ui/textpool";
import { getActiveTarget } from "Script/watch/target";
import { GamepadLayout, InputMode, SafeInsets } from "Script/watch/target_types";

export type TutorialBookResult = "none" | "back" | "startTutorial";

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
}

export const TUTORIAL_BOOK_PAGES = [
    { id: "controls", shortTitle: "一 操控", fullTitle: "操控模式全览" },
    { id: "basics", shortTitle: "二 纵深", fullTitle: "双主角、纵深与游戏辅助" },
    { id: "combat", shortTitle: "三 交锋", fullTitle: "周戍 · 掩体交锋与护送" },
    { id: "stealth", shortTitle: "四 潜行", fullTitle: "小满 · 潜行声响与投瓶" },
    { id: "advanced", shortTitle: "五 进阶", fullTitle: "换弹盘、工台与双线分叉" },
] as const;

interface GuideCardItem {
    title: string;
    line1: string;
    line2: string;
    accent: RGBA;
}

function hitRectIndex(boxes: Rect.Type[], ptr: Vec2.Type, inside: boolean): number {
    if (!inside) return -1;
    let i = 0;
    for (i = 0; i < boxes.length; i++) {
        if (boxes[i].containsPoint(ptr)) return i;
    }
    return -1;
}

function drawKeyBox(
    draw: DrawNode.Type,
    texts: TextPool,
    x: number,
    y: number,
    w: number,
    h: number,
    label: string,
    accent: RGBA,
    highlight: boolean = false,
): void {
    const bg = highlight ? Color(34, 42, 56, 232) : Color(16, 20, 30, 218);
    draw.drawRect(Rect(x, y, w, h), bg, highlight ? 1.3 : 0.85, toColor(accent, highlight ? 235 : 155));
    texts.put("xs", label, x + w * 0.5, y + h * 0.5, toColor(highlight ? PALETTE.textBright : PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 0, 0.96, 0.08);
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

export class TutorialBookRenderer {
    page = 0;
    modeTab: InputMode = "kbm";
    modeTabManual = false;
    private time = 0;

    reset(defaultMode?: InputMode): void {
        this.page = 0;
        if (defaultMode !== undefined) {
            this.modeTab = defaultMode;
        }
        this.modeTabManual = false;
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

        const marginX = Math.max(64, 48 + Math.max(inp.safe.left, inp.safe.right));
        const topHeadY = h - 54 - inp.safe.top * 0.35;

        // 1. 操控模式页签（LB / RB 或点击切换，保持与掌机/安卓既有验证完全兼容）
        const modeTabW = 74;
        const modeTabH = 26;
        const modeTabGap = 8;
        const modeBoxes: Rect.Type[] = [];
        const ctaW = canLaunchStage ? 156 : 0;
        const ctaH = 34;
        const ctaX = w - marginX - ctaW;
        const ctaY = topHeadY - ctaH * 0.5;
        const ctaBox = Rect(ctaX, ctaY, ctaW, ctaH);
        const ctaHover = canLaunchStage && inp.inside && ctaBox.containsPoint(inp.pointer);

        if (hasMultiModes) {
            const totalModeW = modeTabW * modeTabs.length + modeTabGap * (modeTabs.length - 1);
            const rightAnchor = canLaunchStage ? (ctaX - 18) : (w - marginX);
            const modeStartX = rightAnchor - totalModeW;
            const modeY = topHeadY - modeTabH * 0.5;
            let k = 0;
            for (k = 0; k < modeTabs.length; k++) {
                modeBoxes.push(Rect(modeStartX + (modeTabW + modeTabGap) * k, modeY, modeTabW, modeTabH));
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

        // 2. 5 页图文页签热区
        const pageBarY = topHeadY - 58;
        const pageCount = TUTORIAL_BOOK_PAGES.length;
        const pageGap = 10;
        const pageBarW = Math.min(w - marginX * 2, 760);
        const pageTabW = (pageBarW - pageGap * (pageCount - 1)) / pageCount;
        const pageStartX = marginX;
        const pageBoxes: Rect.Type[] = [];
        let pi = 0;
        for (pi = 0; pi < pageCount; pi++) {
            pageBoxes.push(Rect(pageStartX + pi * (pageTabW + pageGap), pageBarY, pageTabW, 30));
        }
        const hitPage = hitRectIndex(pageBoxes, inp.pointer, inp.inside);

        // 3. 底部导航热区（返回 / 上一页 / 下一页 / 立即演练）
        const footerY = 34 + inp.safe.bottom * 0.4;
        const backBox = Rect(marginX - 4, footerY - 6, 216, 40);
        const backHover = inp.inside && backBox.containsPoint(inp.pointer);
        const navBtnW = 108;
        const navBtnH = 32;
        const prevBox = Rect(w * 0.5 - navBtnW - 36, footerY - 2, navBtnW, navBtnH);
        const nextBox = Rect(w * 0.5 + 36, footerY - 2, navBtnW, navBtnH);
        const prevHover = inp.inside && prevBox.containsPoint(inp.pointer);
        const nextHover = inp.inside && nextBox.containsPoint(inp.pointer);

        // 4. 输入响应（严格维持：Esc/B/右键返回；←/→/滚轮/滑动翻页；点击「开始新手演练」启动演练关）
        if (inp.back || inp.rightClick || (inp.click && backHover)) {
            if (onSound !== undefined) onSound("back");
            return "back";
        }
        if (canLaunchStage && inp.click && ctaHover) {
            if (onSound !== undefined) onSound("start");
            return "startTutorial";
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
        } else if (inp.confirm && !(inp.click && (hitMode >= 0 || hitPage >= 0 || prevHover || nextHover || ctaHover))) {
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

        // 5. 渲染背景烟墨与页眉
        uiDraw.drawRect(Rect(0, 0, w, h), Color(9, 12, 19, 224));
        texts.put("banner", "新手教程", marginX, topHeadY, toColor(PALETTE.textBright), 0, 0.5, TextAlign.Left, 4.0, 0.98, 0.10);
        const curPageMeta = TUTORIAL_BOOK_PAGES[this.page];
        const modeCaption = this.modeTab === "touch" ? "触屏" : (this.modeTab === "gamepad" ? "手柄" : "键鼠");
        texts.put(
            "xs",
            curPageMeta.fullTitle + " · 当前图解：" + modeCaption,
            marginX + 190,
            topHeadY - 3,
            toColor(PALETTE.amberCore),
            0,
            0.5,
            TextAlign.Left,
            1.2,
            0.90,
            0.08,
        );
        drawHairline(uiInkDraw, uiArt, "tut_top_line", w * 0.5, topHeadY - 24, w - marginX * 2, PALETTE.silkDim, 0.55, false, 2);

        // 右上角模式页签
        if (hasMultiModes) {
            let ti = 0;
            for (ti = 0; ti < modeBoxes.length; ti++) {
                const tb = modeBoxes[ti];
                const active = this.modeTab === modeTabs[ti].mode;
                const hover = hitMode === ti;
                uiInkDraw.drawRect(
                    tb,
                    active ? toColor(PALETTE.cyanDim, 145) : Color(14, 18, 28, hover ? 190 : 135),
                    0.9,
                    toColor(active ? PALETTE.cyanCore : (hover ? PALETTE.textBright : PALETTE.silkDim), active ? 230 : 150),
                );
                texts.put("xs", modeTabs[ti].label, tb.x + tb.width * 0.5, tb.y + tb.height * 0.5, toColor(active ? PALETTE.textBright : PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 0.6, active ? 0.98 : 0.84, 0.08);
            }
        }

        // 右上角醒目朱砂按钮「开始新手演练」
        if (canLaunchStage) {
            const breathe = 0.78 + 0.22 * Math.sin(this.time * 3.0);
            fillRadialGlow(uiGlow, ctaX + ctaW * 0.5, ctaY + ctaH * 0.5, ctaW * 0.62, 28, toColor(PALETTE.rouge, (ctaHover ? 85 : 48) * breathe), Color(182, 58, 56, 0), 12);
            uiDraw.drawRect(ctaBox, toColor(ctaHover ? PALETTE.rouge : PALETTE.rougeSoft, ctaHover ? 235 : 205), 1.2, toColor(PALETTE.crimsonCore, 235));
            texts.put("sm", "开始新手演练", ctaX + ctaW * 0.5, ctaY + ctaH * 0.5, toColor(PALETTE.sealText), 0.5, 0.5, TextAlign.Center, 1.4, 1.0, 0.08);
        }

        // 5 页切换栏
        for (pi = 0; pi < pageCount; pi++) {
            const pb = pageBoxes[pi];
            const active = this.page === pi;
            const hover = hitPage === pi;
            uiDraw.drawRect(
                pb,
                active ? toColor(PALETTE.rougeSoft, 160) : Color(14, 18, 28, hover ? 185 : 138),
                active ? 1.2 : 0.8,
                toColor(active ? PALETTE.rouge : (hover ? PALETTE.silkLine : PALETTE.silkDim), active ? 235 : 145),
            );
            texts.put("xs", TUTORIAL_BOOK_PAGES[pi].shortTitle, pb.x + pb.width * 0.5, pb.y + pb.height * 0.5, toColor(active ? PALETTE.textBright : PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 0.8, active ? 1.0 : 0.84, 0.08);
        }

        // 6. 主内容区（左半宣纸示意图框 + 右半要点卡）
        const areaY = 86 + inp.safe.bottom * 0.4;
        const areaH = Math.max(300, pageBarY - 14 - areaY);
        const areaW = w - marginX * 2;
        const leftW = Math.round(areaW * 0.48);
        const gapW = 24;
        const rightW = areaW - leftW - gapW;
        const leftRect = Rect(marginX, areaY, leftW, areaH);
        const rightRect = Rect(marginX + leftW + gapW, areaY, rightW, areaH);

        // 左图框底板
        uiDraw.drawRect(leftRect, Color(15, 19, 28, 224));
        drawFiligreeCorners(uiInkDraw, uiArt, "tut_left_box", leftRect.x, leftRect.y, leftRect.width, leftRect.height, PALETTE.silkDim, 0.65, 24, true, 2);

        if (this.page === 0) {
            this.drawPage1Controls(uiDraw, uiInkDraw, uiArt, uiGlow, texts, leftRect, rightRect, this.modeTab, inp.layout, hasMultiModes);
        } else if (this.page === 1) {
            this.drawPage2Basics(uiDraw, uiInkDraw, uiArt, uiGlow, texts, leftRect, rightRect, this.modeTab);
        } else if (this.page === 2) {
            this.drawPage3Combat(uiDraw, uiInkDraw, uiArt, uiGlow, texts, leftRect, rightRect, this.modeTab, inp.layout);
        } else if (this.page === 3) {
            this.drawPage4Stealth(uiDraw, uiInkDraw, uiArt, uiGlow, texts, leftRect, rightRect, this.modeTab, inp.layout);
        } else {
            this.drawPage5Advanced(uiDraw, uiInkDraw, uiArt, uiGlow, texts, leftRect, rightRect, this.modeTab, inp.layout);
        }

        // 7. 底部导航条
        const backKey = inp.mode === "gamepad"
            ? target.keyTagFor("back", "gamepad", inp.layout)
            : (inp.mode === "touch" ? "返回" : "ESC / 右键");
        const backKeyW = inp.mode === "touch" ? 64 : 96;
        drawSilkKeycap(uiInkDraw, texts, marginX, footerY + 2, backKeyW, 24, backKey, backHover ? PALETTE.rouge : PALETTE.silkDim, 0.94, backHover);
        texts.put("sm", backLabel, marginX + backKeyW + 10, footerY + 14, toColor(backHover ? PALETTE.textBright : PALETTE.textMid), 0, 0.5, TextAlign.Left, 1.4, 0.94, 0.08);

        // 上一页 / 页码 / 下一页
        uiInkDraw.drawRect(prevBox, Color(16, 20, 30, prevHover ? 220 : 165), 0.9, toColor(prevHover ? PALETTE.amberCore : PALETTE.silkDim, prevHover ? 225 : 145));
        texts.put("xs", "< 上一页", prevBox.x + prevBox.width * 0.5, prevBox.y + prevBox.height * 0.5, toColor(prevHover ? PALETTE.amberCore : PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 0.6, 0.95, 0.08);
        texts.put("sm", (this.page + 1) + " / " + pageCount, w * 0.5, footerY + 14, toColor(PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 0.8, 0.95, 0.08);
        uiInkDraw.drawRect(nextBox, Color(16, 20, 30, nextHover ? 220 : 165), 0.9, toColor(nextHover ? PALETTE.amberCore : PALETTE.silkDim, nextHover ? 225 : 145));
        texts.put("xs", "下一页 >", nextBox.x + nextBox.width * 0.5, nextBox.y + nextBox.height * 0.5, toColor(nextHover ? PALETTE.amberCore : PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 0.6, 0.95, 0.08);

        const rightNote = canLaunchStage
            ? (hasMultiModes ? "左右键翻页 · LB/RB 切端 · 随时点右上进入实操" : "左右键或滚轮翻页 · 随时点右上进入实操演练")
            : "暂停中可随时查阅 · 返回标题页可进入实操演练";
        texts.put("xs", rightNote, w - marginX, footerY + 14, toColor(PALETTE.textDim), 1, 0.5, TextAlign.Right, 0.6, 0.86, 0.08);

        return "none";
    }

    // ==================== 辅助：右侧 4 张结构化要点卡 ====================
    private drawRightCards(
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        texts: TextPool,
        box: Rect.Type,
        sectionTitle: string,
        cards: readonly GuideCardItem[],
    ): void {
        const topY = box.y + box.height - 16;
        texts.put("md", sectionTitle, box.x + 6, topY, toColor(PALETTE.textBright), 0, 0.5, TextAlign.Left, 1.8, 0.98, 0.08);
        const listTop = topY - 28;
        const availH = Math.max(220, listTop - box.y);
        const gap = 12;
        const cardH = Math.floor((availH - gap * (cards.length - 1)) / cards.length);

        let i = 0;
        for (i = 0; i < cards.length; i++) {
            const c = cards[i];
            const cy = listTop - (i + 1) * cardH - i * gap;
            uiDraw.drawRect(Rect(box.x, cy, box.width, cardH), Color(15, 19, 29, 214), 0.85, toColor(c.accent, 118));
            uiDraw.drawRect(Rect(box.x, cy, 3.5, cardH), toColor(c.accent, 235));
            const titleY = cy + cardH - 22;
            const line1Y = cy + cardH * 0.44;
            const line2Y = cy + 20;
            drawDiamond(uiInkDraw, box.x + 17, titleY, 4.2, 4.2, toColor(c.accent, 235));
            texts.put("sm", c.title, box.x + 28, titleY, toColor(c.accent), 0, 0.5, TextAlign.Left, 0.8, 0.98, 0.08);
            texts.put("xs", c.line1, box.x + 16, line1Y, toColor(PALETTE.textBright), 0, 0.5, TextAlign.Left, 0.4, 0.94, 0.08);
            if (c.line2 !== "") {
                texts.put("xs", c.line2, box.x + 16, line2Y, toColor(PALETTE.textMid), 0, 0.5, TextAlign.Left, 0.4, 0.88, 0.08);
            }
        }
    }

    // ==================== 第 1 页：操控模式全览 ====================
    private drawPage1Controls(
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        _uiArt: AssetSlotHost,
        uiGlow: DrawNode.Type,
        texts: TextPool,
        left: Rect.Type,
        right: Rect.Type,
        mode: InputMode,
        layout: GamepadLayout,
        hasMultiModes: boolean,
    ): void {
        const cx = left.x + left.width * 0.5;
        const cy = left.y + left.height * 0.5;

        if (mode === "kbm") {
            texts.put("sm", "键鼠区位示意图（左手位移机关 · 右手瞄射换弹）", cx, left.y + left.height - 26, toColor(PALETTE.cyanCore), 0.5, 0.5, TextAlign.Center, 0.8, 0.96, 0.08);

            // 左侧键盘核心区
            const kbX = left.x + 28;
            const kbY = cy - 66;
            const ks = 44;
            const kg = 7;
            drawKeyBox(uiInkDraw, texts, kbX, kbY + (ks + kg) * 2, ks, ks, "Q", PALETTE.amber, true);
            drawKeyBox(uiInkDraw, texts, kbX + ks + kg, kbY + (ks + kg) * 2, ks, ks, "W", PALETTE.cyanCore, true);
            drawKeyBox(uiInkDraw, texts, kbX + (ks + kg) * 2, kbY + (ks + kg) * 2, ks, ks, "E", PALETTE.amberCore, true);
            drawKeyBox(uiInkDraw, texts, kbX + (ks + kg) * 3, kbY + (ks + kg) * 2, ks, ks, "R", PALETTE.silkDim, false);

            drawKeyBox(uiInkDraw, texts, kbX, kbY + ks + kg, ks, ks, "A", PALETTE.cyanCore, true);
            drawKeyBox(uiInkDraw, texts, kbX + ks + kg, kbY + ks + kg, ks, ks, "S", PALETTE.cyanCore, true);
            drawKeyBox(uiInkDraw, texts, kbX + (ks + kg) * 2, kbY + ks + kg, ks, ks, "D", PALETTE.cyanCore, true);
            drawKeyBox(uiInkDraw, texts, kbX + (ks + kg) * 3, kbY + ks + kg, ks, ks, "F", PALETTE.amber, true);

            drawKeyBox(uiInkDraw, texts, kbX, kbY, ks * 1.45, ks - 4, "SHIFT", PALETTE.cyan, true);
            drawKeyBox(uiInkDraw, texts, kbX + ks * 1.45 + kg, kbY, ks * 1.15, ks - 4, "CTRL", PALETTE.emerald, true);
            drawKeyBox(uiInkDraw, texts, kbX + ks * 2.6 + kg * 2, kbY, ks * 1.4, ks - 4, "SPACE", PALETTE.silkLine, true);

            // 右侧鼠标示意图
            const mx = left.x + left.width - 134;
            const my = cy - 42;
            const mw = 86;
            const mh = 128;
            uiDraw.drawRect(Rect(mx, my, mw, mh), Color(20, 25, 36, 224), 1.3, toColor(PALETTE.silkLine, 195));
            uiDraw.drawRect(Rect(mx + 2, my + mh * 0.52, mw * 0.5 - 3, mh * 0.46), toColor(PALETTE.rougeSoft, 145), 1.0, toColor(PALETTE.rouge, 225));
            uiDraw.drawRect(Rect(mx + mw * 0.5 + 1, my + mh * 0.52, mw * 0.5 - 3, mh * 0.46), toColor(PALETTE.amberDim, 125), 1.0, toColor(PALETTE.amberCore, 210));
            uiInkDraw.drawRect(Rect(mx + mw * 0.5 - 5, my + mh * 0.68, 10, 22), Color(12, 15, 22, 235), 1.0, toColor(PALETTE.silkLine, 210));
            texts.put("xs", "左射/投", mx + mw * 0.25, my + mh * 0.74, toColor(PALETTE.sealText), 0.5, 0.5, TextAlign.Center, 0, 0.96, 0.08);
            texts.put("xs", "右换弹", mx + mw * 0.75, my + mh * 0.74, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0, 0.96, 0.08);
            texts.put("xs", "移动准星", mx + mw * 0.5, my + 26, toColor(PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 0, 0.90, 0.08);

            // 图底简注
            texts.put("xs", "WASD 左右与里外纵深  ·  E 交互/推车  ·  Q/右键 换弹盘", cx, left.y + 48, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0.5, 0.92, 0.08);
            texts.put("xs", "SHIFT 掩体/轻步  ·  CTRL/C 蹲伏  ·  SPACE 翻滚/跳  ·  长按 R 重试", cx, left.y + 24, toColor(PALETTE.textDim), 0.5, 0.5, TextAlign.Center, 0.4, 0.88, 0.08);
        } else if (mode === "gamepad") {
            const isNin = layout === "nintendo";
            const confirmBtn = isNin ? "B" : "A";
            const cancelBtn = isNin ? "A" : "B";
            texts.put("sm", "手柄区位示意图（" + (isNin ? "日系 B确认" : "标准 A确认") + "）", cx, left.y + left.height - 26, toColor(PALETTE.cyanCore), 0.5, 0.5, TextAlign.Center, 0.8, 0.96, 0.08);

            // 手柄主体轮廓
            const gx = cx - 156;
            const gy = cy - 68;
            const gw = 312;
            const gh = 148;
            uiDraw.drawRect(Rect(gx, gy + 26, gw, gh - 26), Color(22, 27, 38, 224), 1.3, toColor(PALETTE.silkLine, 185));
            uiDraw.drawRect(Rect(gx + 14, gy + gh + 4, 86, 22), Color(24, 34, 48, 220), 1.0, toColor(PALETTE.cyan, 210));
            uiDraw.drawRect(Rect(gx + gw - 100, gy + gh + 4, 86, 22), toColor(PALETTE.rougeSoft, 180), 1.0, toColor(PALETTE.rouge, 225));
            texts.put("xs", "LT/LB 掩体/轻步", gx + 57, gy + gh + 15, toColor(PALETTE.cyanCore), 0.5, 0.5, TextAlign.Center, 0, 0.95, 0.08);
            texts.put("xs", "RT 开火/投瓶", gx + gw - 57, gy + gh + 15, toColor(PALETTE.sealText), 0.5, 0.5, TextAlign.Center, 0, 0.95, 0.08);

            // 左摇杆（位移+纵深）
            uiInkDraw.drawRing(Vec2(gx + 70, gy + 88), 24, 28, Color(0, 0, 0, 0), 1.4, toColor(PALETTE.cyanCore, 225));
            uiInkDraw.drawRing(Vec2(gx + 70, gy + 88), 11, 13, Color(0, 0, 0, 0), 1.0, toColor(PALETTE.emerald, 175));
            texts.put("xs", "左摇杆", gx + 70, gy + 44, toColor(PALETTE.cyanCore), 0.5, 0.5, TextAlign.Center, 0, 0.94, 0.08);

            // 右摇杆（360 瞄准）
            uiInkDraw.drawRing(Vec2(cx + 38, gy + 58), 20, 24, Color(0, 0, 0, 0), 1.3, toColor(PALETTE.amberCore, 215));
            texts.put("xs", "右摇杆瞄", cx + 38, gy + 24, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0, 0.92, 0.08);

            // 右侧 ABXY 四键
            const fx = gx + gw - 62;
            const fy = gy + 94;
            drawKeyBox(uiInkDraw, texts, fx - 14, fy + 16, 28, 22, "Y", PALETTE.amberCore, true);
            drawKeyBox(uiInkDraw, texts, fx - 44, fy - 10, 28, 22, "X", PALETTE.rouge, true);
            drawKeyBox(uiInkDraw, texts, fx + 16, fy - 10, 28, 22, "B", isNin ? PALETTE.cyanCore : PALETTE.emerald, true);
            drawKeyBox(uiInkDraw, texts, fx - 14, fy - 36, 28, 22, "A", isNin ? PALETTE.emerald : PALETTE.cyanCore, true);

            texts.put("xs", "Y/RB 交互安抚  ·  " + confirmBtn + " 翻滚/跳  ·  " + cancelBtn + " 蹲伏/换弹", cx, left.y + 48, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0.4, 0.94, 0.08);
            texts.put("xs", "左摇杆轻推内圈自动轻步  ·  START 暂歇  ·  长按 BACK 重试", cx, left.y + 24, toColor(PALETTE.textDim), 0.5, 0.5, TextAlign.Center, 0.4, 0.88, 0.08);
        } else {
            texts.put("sm", "触屏水墨掌机布局示意图（左手走位 · 右手瞄射交互）", cx, left.y + left.height - 26, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0.8, 0.96, 0.08);
            const sx = left.x + 26;
            const sy = left.y + 72;
            const sw = left.width - 52;
            const sh = left.height - 122;
            uiDraw.drawRect(Rect(sx, sy, sw, sh), Color(12, 16, 24, 232), 1.2, toColor(PALETTE.silkDim, 170));
            // 左下双圈摇杆
            const jx = sx + 74;
            const jy = sy + 64;
            uiInkDraw.drawRing(Vec2(jx, jy), 42, 46, Color(0, 0, 0, 0), 1.3, toColor(PALETTE.cyanCore, 210));
            uiInkDraw.drawRing(Vec2(jx, jy), 20, 22, Color(0, 0, 0, 0), 1.0, toColor(PALETTE.emerald, 180));
            uiInkDraw.drawDot(Vec2(jx + 10, jy + 6), 11, toColor(PALETTE.cyanCore, 220));
            texts.put("xs", "内圈轻步/外圈跑", jx, sy + 122, toColor(PALETTE.cyanCore), 0.5, 0.5, TextAlign.Center, 0, 0.92, 0.08);

            // 右上拖屏瞄准提示弧
            const ax = sx + sw * 0.56;
            const ay = sy + sh * 0.62;
            fillRadialGlow(uiGlow, ax, ay, 34, 24, toColor(PALETTE.rouge, 56), Color(182, 58, 56, 0), 10);
            drawArrowSegment(uiInkDraw, ax - 32, ay - 14, ax + 34, ay + 16, toColor(PALETTE.amberCore, 225), 1.5);
            texts.put("xs", "拖屏瞄准松手射/投", ax, ay + 30, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0, 0.92, 0.08);

            // 右下情景按键扇区
            const bx = sx + sw - 66;
            const by = sy + 52;
            uiInkDraw.drawRing(Vec2(bx, by), 24, 27, toColor(PALETTE.rougeSoft, 155), 1.2, toColor(PALETTE.rouge, 235));
            texts.put("xs", "开火/投", bx, by, toColor(PALETTE.sealText), 0.5, 0.5, TextAlign.Center, 0, 0.96, 0.08);
            uiInkDraw.drawRing(Vec2(bx - 56, by + 18), 18, 20, Color(20, 26, 38, 210), 1.0, toColor(PALETTE.amberCore, 220));
            texts.put("xs", "交互", bx - 56, by + 18, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0, 0.94, 0.08);
            uiInkDraw.drawRing(Vec2(bx - 16, by + 58), 17, 19, Color(20, 26, 38, 210), 1.0, toColor(PALETTE.cyan, 210));
            texts.put("xs", "掩体/蹲", bx - 16, by + 58, toColor(PALETTE.cyanCore), 0.5, 0.5, TextAlign.Center, 0, 0.94, 0.08);

            texts.put("xs", "竖屏手机自动切为「上画面 + 下掌机台」 · 推车点一次即可锁柄", cx, left.y + 44, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0.4, 0.92, 0.08);
            texts.put("xs", "拖瞄时滑入取消圈可放弃发射/投瓶，零误触消耗", cx, left.y + 22, toColor(PALETTE.textDim), 0.5, 0.5, TextAlign.Center, 0.4, 0.88, 0.08);
        }

        // 右侧：当前模式速查与核心规则
        const guide = getActiveTarget().controlsGuideRows(mode);
        const cards: GuideCardItem[] = [
            {
                title: "周戍核心操作（战斗 · 掩体 · 机关）",
                line1: guide.soldierRows[0][0] + "：" + guide.soldierRows[0][1],
                line2: guide.soldierRows[1][0] + "：" + guide.soldierRows[1][1],
                accent: PALETTE.cyan,
            },
            {
                title: "掩体、翻滚与交互",
                line1: guide.soldierRows[2][0] + "：" + guide.soldierRows[2][1],
                line2: guide.soldierRows[3][0] + "：" + guide.soldierRows[3][1],
                accent: PALETTE.amber,
            },
            {
                title: "小满潜行操作（轻步 · 蹲伏 · 投瓶）",
                line1: guide.childRows[1][0] + " / " + guide.childRows[2][0] + "：轻步控声与蹲伏钻行",
                line2: guide.childRows[4][0] + " / " + guide.childRows[5][0] + "：拾瓶瞄投与交互拉车",
                accent: PALETTE.emerald,
            },
            {
                title: hasMultiModes ? "多模式热切换与自定义" : "桌面端专属手感优化",
                line1: hasMultiModes
                    ? "支持触屏 / 手柄 / 键鼠随时直接操作切换，或去「操控设置」锁定"
                    : "已自动防 Shift 弹中文输入法；可在「游戏设置」切换蹲伏点按/按住",
                line2: "右上「开始新手演练」可立刻进场实操，练完不污染任何正式存档",
                accent: PALETTE.rouge,
            },
        ];
        this.drawRightCards(uiDraw, uiInkDraw, texts, right, "当前操控要诀", cards);
    }

    // ==================== 第 2 页：双主角、纵深与游戏辅助 ====================
    private drawPage2Basics(
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiArt: AssetSlotHost,
        uiGlow: DrawNode.Type,
        texts: TextPool,
        left: Rect.Type,
        right: Rect.Type,
        mode: InputMode,
    ): void {
        const cx = left.x + left.width * 0.5;
        // 1. 顶部双主角立绘对照
        const topY = left.y + left.height - 70;
        const cardW = (left.width - 54) * 0.5;
        const leftCardX = left.x + 20;
        const rightCardX = leftCardX + cardW + 14;
        uiDraw.drawRect(Rect(leftCardX, topY - 40, cardW, 92), Color(18, 24, 34, 215), 1.0, toColor(PALETTE.cyan, 165));
        uiArt.tryPlacePath("assets/art/actors-hd.clip|soldier_idle", "tut_p2_zs", leftCardX + 36, topY + 6, 40, 74, { opacity: 0.96, layer: 4, smooth: false });
        texts.put("sm", "周戍（守城兵）", leftCardX + 68, topY + 20, toColor(PALETTE.cyanCore), 0, 0.5, TextAlign.Left, 0.8, 0.98, 0.08);
        texts.put("xs", "掩体挡弹 · 火铳交锋", leftCardX + 68, topY - 6, toColor(PALETTE.textMid), 0, 0.5, TextAlign.Left, 0.4, 0.90, 0.08);
        texts.put("xs", "推车抬闩 · 护送小满", leftCardX + 68, topY - 26, toColor(PALETTE.textDim), 0, 0.5, TextAlign.Left, 0.4, 0.86, 0.08);

        uiDraw.drawRect(Rect(rightCardX, topY - 40, cardW, 92), Color(26, 22, 20, 215), 1.0, toColor(PALETTE.amber, 165));
        uiArt.tryPlacePath("assets/art/actors-hd.clip|child_idle", "tut_p2_xm", rightCardX + 36, topY + 2, 34, 62, { opacity: 0.96, layer: 4, smooth: false });
        texts.put("sm", "小满（八岁童）", rightCardX + 66, topY + 20, toColor(PALETTE.amberCore), 0, 0.5, TextAlign.Left, 0.8, 0.98, 0.08);
        texts.put("xs", "轻步蹲伏 · 钻桌穿拱", rightCardX + 66, topY - 6, toColor(PALETTE.textMid), 0, 0.5, TextAlign.Left, 0.4, 0.90, 0.08);
        texts.put("xs", "投瓶声诱 · 独赴北塔", rightCardX + 66, topY - 26, toColor(PALETTE.textDim), 0, 0.5, TextAlign.Left, 0.4, 0.86, 0.08);

        // 2. 中部：三道纵深绕障示意图
        const laneTop = topY - 62;
        const laneH = 114;
        const laneX = left.x + 20;
        const laneW = left.width - 40;
        const laneY = laneTop - laneH;
        uiDraw.drawRect(Rect(laneX, laneY, laneW, laneH), Color(13, 17, 25, 224), 0.9, toColor(PALETTE.silkDim, 125));
        const rowH = laneH / 3;
        uiInkDraw.drawSegment(Vec2(laneX + 6, laneY + rowH), Vec2(laneX + laneW - 6, laneY + rowH), 0.7, toColor(PALETTE.silkDim, 90));
        uiInkDraw.drawSegment(Vec2(laneX + 6, laneY + rowH * 2), Vec2(laneX + laneW - 6, laneY + rowH * 2), 0.7, toColor(PALETTE.silkDim, 90));
        texts.put("xs", "远道（里）", laneX + 12, laneY + rowH * 2.5, toColor(PALETTE.amberCore), 0, 0.5, TextAlign.Left, 0.4, 0.92, 0.08);
        texts.put("xs", "中道（主路）", laneX + 12, laneY + rowH * 1.5, toColor(PALETTE.textMid), 0, 0.5, TextAlign.Left, 0.4, 0.88, 0.08);
        texts.put("xs", "近道（外）", laneX + 12, laneY + rowH * 0.5, toColor(PALETTE.textDim), 0, 0.5, TextAlign.Left, 0.4, 0.84, 0.08);

        // 中道障碍 + 绕行折线箭头指向远道机关
        const obsX = laneX + laneW * 0.46;
        uiDraw.drawRect(Rect(obsX, laneY + rowH + 6, 62, rowH - 12), Color(74, 52, 38, 225), 1.0, toColor(PALETTE.amber, 195));
        texts.put("xs", "倒柜/粮袋", obsX + 31, laneY + rowH * 1.5, toColor(PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 0, 0.92, 0.08);
        const startX = obsX - 52;
        const midY = laneY + rowH * 1.5;
        const farY = laneY + rowH * 2.5;
        const endX = obsX + 114;
        uiInkDraw.drawSegment(Vec2(startX, midY), Vec2(obsX - 18, farY), 1.7, toColor(PALETTE.cyanCore, 235));
        drawArrowSegment(uiInkDraw, obsX - 18, farY, endX, farY, toColor(PALETTE.cyanCore, 235), 1.7);
        drawDiamond(uiInkDraw, endX + 16, farY, 8, 8, Color(16, 20, 30, 220), 1.2, toColor(PALETTE.amberCore, 240));
        texts.put("xs", "机关/暗渠", endX + 28, farY, toColor(PALETTE.amberCore), 0, 0.5, TextAlign.Left, 0, 0.94, 0.08);

        // 3. 底部：游戏辅助信标图例（3 种实机信标）
        const legY = left.y + 44;
        const colW = (left.width - 36) / 3;
        const x1 = left.x + 18 + colW * 0.5;
        const x2 = x1 + colW;
        const x3 = x2 + colW;
        // 视野内菱标
        fillRadialGlow(uiGlow, x1, legY + 18, 18, 18, toColor(PALETTE.amberCore, 52), Color(244, 234, 214, 0), 10);
        drawDiamond(uiInkDraw, x1, legY + 18, 10, 10, Color(14, 18, 26, 220), 1.3, toColor(PALETTE.amberCore, 240));
        drawDiamond(uiInkDraw, x1, legY + 18, 4.5, 4.5, toColor(PALETTE.amberCore, 245));
        texts.put("xs", "视野内目标标", x1, legY - 12, toColor(PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 0.3, 0.92, 0.08);
        // 视野外边缘箭标
        drawDiamond(uiInkDraw, x2 - 14, legY + 18, 11, 11, Color(14, 18, 26, 220), 1.3, toColor(PALETTE.cyanCore, 235));
        drawArrowSegment(uiInkDraw, x2 - 2, legY + 18, x2 + 22, legY + 18, toColor(PALETTE.cyanCore, 240), 1.8);
        texts.put("xs", "视野外 · 约12步", x2, legY - 12, toColor(PALETTE.cyanCore), 0.5, 0.5, TextAlign.Center, 0.3, 0.92, 0.08);
        // 纵深错位微标
        uiDraw.drawRect(Rect(x3 - 46, legY + 7, 92, 22), Color(14, 18, 26, 226), 1.0, toColor(PALETTE.amberCore, 210));
        uiInkDraw.drawPolygon([Vec2(x3 - 34, legY + 23), Vec2(x3 - 39, legY + 14), Vec2(x3 - 29, legY + 14)], toColor(PALETTE.amberCore, 240));
        texts.put("xs", mode === "kbm" ? "按 W 里道" : "上推里道", x3 + 8, legY + 18, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0, 0.94, 0.08);
        texts.put("xs", "纵深错位提示", x3, legY - 12, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0.3, 0.92, 0.08);

        const depthKey = mode === "kbm" ? "W / S（或上下方向键）" : "左摇杆上下推";
        this.drawRightCards(uiDraw, uiInkDraw, texts, right, "怎么看懂这款游戏", [
            {
                title: "双线交互叙事玩法",
                line1: "本作融合了「机关解谜、掩体交锋、潜行声诱」与双主角叙事。",
                line2: "顶部目标卡左侧印章（戍·周戍 / 满·小满）会实时标明你正操控谁。",
                accent: PALETTE.cyan,
            },
            {
                title: "善用前后三道纵深绕行",
                line1: "按 " + depthKey + " 可在近道、中道、远道间自由穿行。",
                line2: "许多窗板、门背横闩、粮袋绕路与暗渠都藏在远道，走不进时试着切道！",
                accent: PALETTE.amber,
            },
            {
                title: "「游戏辅助」全程空间引路",
                line1: "默认开启：目标在视野内亮起铜针菱标，在视野外贴边显示箭头与步距。",
                line2: "走到目标横坐标附近但前后纵深不对时，还会自动弹出里道/近道提醒。",
                accent: PALETTE.emerald,
            },
            {
                title: "随时切换沉浸模式",
                line1: "熟悉玩法后，可在「暂歇菜单 → 游戏辅助」或「设置」中随时关闭。",
                line2: "关闭后隐藏空间信标与按键胶囊，只留纯粹宋明水墨画面与对白。",
                accent: PALETTE.silkLine,
            },
        ]);
    }

    // ==================== 第 3 页：周戍战斗、掩体与护送 ====================
    private drawPage3Combat(
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        _uiArt: AssetSlotHost,
        uiGlow: DrawNode.Type,
        texts: TextPool,
        left: Rect.Type,
        right: Rect.Type,
        mode: InputMode,
        layout: GamepadLayout,
    ): void {
        const cx = left.x + left.width * 0.5;
        const pad = 20;
        const innerW = left.width - pad * 2;

        // 1. 掩体正面 vs 背向示意图
        const covY = left.y + left.height - 146;
        const covH = 120;
        uiDraw.drawRect(Rect(left.x + pad, covY, innerW, covH), Color(13, 17, 25, 224), 0.9, toColor(PALETTE.cyanDim, 145));
        texts.put("xs", "掩体朝向判定：站在来敌相反一侧贴靠才挡弹", cx, covY + covH - 16, toColor(PALETTE.cyanCore), 0.5, 0.5, TextAlign.Center, 0.4, 0.94, 0.08);
        const barX = cx - 22;
        const barY = covY + 20;
        uiDraw.drawRect(Rect(barX, barY, 44, 48), Color(78, 84, 92, 235), 1.1, toColor(PALETTE.silkLine, 195));
        texts.put("xs", "石垒", cx, barY + 24, toColor(PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 0, 0.92, 0.08);
        // 来敌弹道（右侧向左飞）
        drawArrowSegment(uiInkDraw, left.x + left.width - 36, barY + 34, barX + 48, barY + 34, toColor(PALETTE.rouge, 240), 2.0);
        texts.put("xs", "敌方火铳", left.x + left.width - 66, barY + 52, toColor(PALETTE.crimsonCore), 0.5, 0.5, TextAlign.Center, 0, 0.92, 0.08);
        // 左侧挡弹护弧（安全）
        uiInkDraw.drawArc(Vec2(barX - 18, barY + 24), 22, -60, 60, 2.2, toColor(PALETTE.emerald, 240));
        texts.put("xs", "正面挡弹", barX - 58, barY + 24, toColor(PALETTE.emerald), 0.5, 0.5, TextAlign.Center, 0, 0.95, 0.08);
        // 右侧背向红叉（暴露）
        const badX = barX + 66;
        uiInkDraw.drawSegment(Vec2(badX - 8, barY + 8), Vec2(badX + 8, barY + 22), 1.8, toColor(PALETTE.rouge, 235));
        uiInkDraw.drawSegment(Vec2(badX - 8, barY + 22), Vec2(badX + 8, barY + 8), 1.8, toColor(PALETTE.rouge, 235));
        texts.put("xs", "暴露无效", badX + 42, barY + 14, toColor(PALETTE.crimsonCore), 0.5, 0.5, TextAlign.Center, 0, 0.90, 0.08);

        // 2. 底部两张小示意卡：安抚受惊小满 + 随身战备
        const subY = left.y + 22;
        const subH = covY - subY - 14;
        const halfW = (innerW - 12) * 0.5;
        // 左小卡：安抚小满
        uiDraw.drawRect(Rect(left.x + pad, subY, halfW, subH), Color(24, 18, 22, 220), 0.9, toColor(PALETTE.rougeSoft, 155));
        const lx = left.x + pad + halfW * 0.5;
        texts.put("sm", "安抚受惊小满", lx, subY + subH - 22, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0.6, 0.96, 0.08);
        let d = 0;
        for (d = 0; d < 3; d++) {
            drawDiamond(uiInkDraw, lx - 22 + d * 22, subY + subH * 0.54, 6, 6, toColor(PALETTE.rouge, 230));
        }
        fillRadialGlow(uiGlow, lx, subY + subH * 0.54, 34, 14, toColor(PALETTE.rouge, 38), Color(182, 58, 56, 0), 10);
        texts.put("xs", "枪声惊吓满 3 点会停步", lx, subY + 42, toColor(PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 0.3, 0.92, 0.08);
        texts.put("xs", "走近轻敲两下交互即安抚", lx, subY + 20, toColor(PALETTE.emerald), 0.5, 0.5, TextAlign.Center, 0.3, 0.92, 0.08);

        // 右小卡：战备与翻越
        const rxBox = left.x + pad + halfW + 12;
        uiDraw.drawRect(Rect(rxBox, subY, halfW, subH), Color(16, 21, 30, 220), 0.9, toColor(PALETTE.amberDim, 155));
        const rx = rxBox + halfW * 0.5;
        texts.put("sm", "随身战备与推车", rx, subY + subH - 22, toColor(PALETTE.cyanCore), 0.5, 0.5, TextAlign.Center, 0.6, 0.96, 0.08);
        texts.put("xs", "木楔：加固薄木挡多扛枪", rx, subY + subH * 0.56, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0.3, 0.92, 0.08);
        texts.put("xs", "残盾：开阔处临时挡一弹", rx, subY + 42, toColor(PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 0.3, 0.90, 0.08);
        texts.put("xs", "红布车：握车柄推入轮窝", rx, subY + 20, toColor(PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 0.3, 0.88, 0.08);

        const target = getActiveTarget();
        const coverKey = target.keyTagFor("cover", mode, layout);
        const fireKey = target.keyTagFor("fire", mode, layout);
        const jumpKey = target.keyTagFor("jump", mode, layout);
        const interKey = target.keyTagFor("interact", mode, layout);
        this.drawRightCards(uiDraw, uiInkDraw, texts, right, "周戍战斗与护送要诀", [
            {
                title: "看红线预警 · 正面贴掩体挡弹",
                line1: "敌兵举铳前会亮起红线预警，靠近掩体用「" + coverKey + "」贴靠即可挡弹。",
                line2: "切记站在来敌相反一侧——背向敌兵贴掩体无法挡下子弹！",
                accent: PALETTE.cyan,
            },
            {
                title: "翻滚闪避与矮柜翻越",
                line1: "按「" + jumpKey + "」在平地可迅速翻滚躲开红线，贴近矮栏/柜台则直接翻越。",
                line2: "用「" + fireKey + "」瞄准击倒举铳敌兵，击倒持盾/破障敌兵会掉落战备。",
                accent: PALETTE.rouge,
            },
            {
                title: "推车机关与门背横闩",
                line1: "遇到红布板车，走到车柄处按「" + interKey + "」握柄推动至轮窝落锁。",
                line2: "木帘、窗板、门背横闩走近亮起交互提示后按「" + interKey + "」触发。",
                accent: PALETTE.amber,
            },
            {
                title: "照看小满 · 两下轻敲安抚",
                line1: "密集交火会让小满受惊停步，此时顶部与视野边缘都会出现红色警标。",
                line2: "快步回到她身旁，连按两次「" + interKey + "」轻敲安抚后即可继续同行。",
                accent: PALETTE.emerald,
            },
        ]);
    }

    // ==================== 第 4 页：小满潜行、声响与投瓶 ====================
    private drawPage4Stealth(
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        _uiArt: AssetSlotHost,
        uiGlow: DrawNode.Type,
        texts: TextPool,
        left: Rect.Type,
        right: Rect.Type,
        mode: InputMode,
        layout: GamepadLayout,
    ): void {
        const cx = left.x + left.width * 0.5;
        const pad = 20;
        const innerW = left.width - pad * 2;

        // 1. 上半：三姿态声波半径对比 + 矮拱穿行
        const topH = 128;
        const topY = left.y + left.height - 20 - topH;
        uiDraw.drawRect(Rect(left.x + pad, topY, innerW, topH), Color(13, 17, 25, 224), 0.9, toColor(PALETTE.emeraldDim, 165));
        texts.put("xs", "脚步声波范围与低矮通道（净高 44 仅蹲伏可过）", cx, topY + topH - 16, toColor(PALETTE.emerald), 0.5, 0.5, TextAlign.Center, 0.4, 0.94, 0.08);
        const rx1 = left.x + pad + innerW * 0.25;
        const ry = topY + 52;
        uiInkDraw.drawRing(Vec2(rx1, ry), 38, 40, Color(0, 0, 0, 0), 1.1, toColor(PALETTE.rouge, 185));
        uiInkDraw.drawRing(Vec2(rx1, ry), 24, 26, Color(0, 0, 0, 0), 1.1, toColor(PALETTE.amber, 200));
        uiInkDraw.drawRing(Vec2(rx1, ry), 11, 13, Color(0, 0, 0, 0), 1.2, toColor(PALETTE.emerald, 235));
        texts.put("xs", "跑(大) · 轻(中) · 蹲(静)", rx1, topY + 14, toColor(PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 0.2, 0.90, 0.08);

        // 右侧矮拱/木桌剖面
        const ax0 = left.x + pad + innerW * 0.58;
        const aw = innerW * 0.34;
        uiDraw.drawRect(Rect(ax0, topY + 58, aw, 18), Color(86, 62, 44, 230), 1.0, toColor(PALETTE.amber, 200));
        uiDraw.drawRect(Rect(ax0 + 4, topY + 24, 8, 34), Color(66, 48, 36, 220));
        uiDraw.drawRect(Rect(ax0 + aw - 12, topY + 24, 8, 34), Color(66, 48, 36, 220));
        drawArrowSegment(uiInkDraw, ax0 - 16, topY + 38, ax0 + aw + 16, topY + 38, toColor(PALETTE.emerald, 235), 1.6);
        texts.put("xs", "蹲伏穿桌底/矮拱", ax0 + aw * 0.5, topY + 14, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0.2, 0.94, 0.08);

        // 2. 下半：投瓶抛物线 + 三材质声学对比（软土 / 砖地 / 铁盆）
        const botY = left.y + 22;
        const botH = topY - botY - 14;
        uiDraw.drawRect(Rect(left.x + pad, botY, innerW, botH), Color(15, 19, 28, 224), 0.9, toColor(PALETTE.amberDim, 160));
        texts.put("xs", "投瓶抛物线与三材质声响对比", cx, botY + botH - 18, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0.4, 0.94, 0.08);

        const groundY = botY + 46;
        const startX = left.x + pad + 32;
        const sxSoft = left.x + pad + innerW * 0.36;
        const sxBrick = left.x + pad + innerW * 0.62;
        const sxIron = left.x + pad + innerW * 0.85;
        uiInkDraw.drawSegment(Vec2(left.x + pad + 12, groundY), Vec2(left.x + pad + innerW - 12, groundY), 1.1, toColor(PALETTE.silkDim, 145));

        // 绘制至铁盆的弧线轨迹
        const arcSteps = 12;
        let k = 0;
        for (k = 0; k < arcSteps; k++) {
            const t0 = k / arcSteps;
            const t1 = (k + 1) / arcSteps;
            const px0 = startX + (sxIron - startX) * t0;
            const py0 = groundY + 18 + Math.sin(t0 * Math.PI) * (botH - 96);
            const px1 = startX + (sxIron - startX) * t1;
            const py1 = groundY + 18 + Math.sin(t1 * Math.PI) * (botH - 96);
            if (k % 2 === 0) {
                uiInkDraw.drawSegment(Vec2(px0, py0), Vec2(px1, py1), 1.6, toColor(PALETTE.amberCore, 215));
            }
        }
        // 三材质标识
        uiDraw.drawRect(Rect(sxSoft - 24, groundY - 6, 48, 8), Color(72, 62, 52, 220));
        texts.put("xs", "软土 · 无声", sxSoft, groundY - 22, toColor(PALETTE.textDim), 0.5, 0.5, TextAlign.Center, 0, 0.86, 0.08);

        uiDraw.drawRect(Rect(sxBrick - 24, groundY - 6, 48, 8), Color(110, 114, 122, 230));
        uiInkDraw.drawRing(Vec2(sxBrick, groundY + 6), 12, 14, Color(0, 0, 0, 0), 1.1, toColor(PALETTE.cyan, 195));
        texts.put("xs", "砖地 · 单响", sxBrick, groundY - 22, toColor(PALETTE.cyanCore), 0.5, 0.5, TextAlign.Center, 0, 0.92, 0.08);

        uiDraw.drawRect(Rect(sxIron - 22, groundY - 4, 44, 14), Color(138, 124, 102, 235), 1.0, toColor(PALETTE.amberCore, 230));
        fillRadialGlow(uiGlow, sxIron, groundY + 8, 28, 22, toColor(PALETTE.amberCore, 65), Color(244, 234, 214, 0), 10);
        uiInkDraw.drawRing(Vec2(sxIron, groundY + 8), 16, 18, Color(0, 0, 0, 0), 1.2, toColor(PALETTE.amberCore, 230));
        uiInkDraw.drawRing(Vec2(sxIron, groundY + 8), 25, 27, Color(0, 0, 0, 0), 0.9, toColor(PALETTE.amber, 165));
        texts.put("xs", "铁盆 · 双响最久", sxIron, groundY - 22, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0, 0.98, 0.08);

        const target = getActiveTarget();
        const crouchKey = target.keyTagFor("crouch", mode, layout);
        const interKey = target.keyTagFor("interact", mode, layout);
        const aimKey = target.keyTagFor("aim", mode, layout);
        this.drawRightCards(uiDraw, uiInkDraw, texts, right, "小满潜行与诱敌要诀", [
            {
                title: "控声避耳 · 轻步与蹲伏",
                line1: "拾荒者与巡逻猎犬对脚步声极敏感，靠近时放慢步子或按「" + crouchKey + "」伏低。",
                line2: "猎犬竖耳警觉时立刻蹲伏不动，等它回线再稳步穿过林径。",
                accent: PALETTE.emerald,
            },
            {
                title: "钻桌底、穿矮拱与后墙暗渠",
                line1: "所有净高 44 的木桌底、石拱、树根窄洞与后墙暗渠必须蹲伏才能钻过。",
                line2: "遇到进不去的暗渠，先看信标上的里道提示，走到后墙深处再蹲伏！",
                accent: PALETTE.cyan,
            },
            {
                title: "拾瓶瞄投 · 巧用铁盆双响",
                line1: "在瓶架旁按「" + interKey + "」拾起陶瓶，按住「" + aimKey + "」瞄准落点松手投出。",
                line2: "软土砸不出声；砖地引开片刻；砸中铁盆双响余振最久，最易脱身。",
                accent: PALETTE.amber,
            },
            {
                title: "取消投掷与脱险保底",
                line1: mode === "kbm"
                    ? "瞄准时点击右键可取消投瓶；若被拾荒者追击，速按蹲伏钻入桌底甩开视线。"
                    : (mode === "touch"
                        ? "拖瞄时滑入取消圈可放弃投瓶；被追击时立刻点蹲伏钻入桌底。"
                        : "瞄准时按取消键可放弃投瓶；被追击时立刻蹲伏钻入桌底甩开视线。"),
                line2: "小满篇（城外/村庄/森林/北塔）为真 3D 视角，同样支持全程空间信标。",
                accent: PALETTE.rouge,
            },
        ]);
    }

    // ==================== 第 5 页：慢时 3×3 换弹盘、工台与双线分叉 ====================
    private drawPage5Advanced(
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiArt: AssetSlotHost,
        uiGlow: DrawNode.Type,
        texts: TextPool,
        left: Rect.Type,
        right: Rect.Type,
        mode: InputMode,
        layout: GamepadLayout,
    ): void {
        const cx = left.x + left.width * 0.5;
        const pad = 20;
        const innerW = left.width - pad * 2;

        // 1. 上半：实时动态演示迷你 3×3 换弹盘（循环演示 灯纹 / 铃纹 / 推退 3 条路线）
        const wheelH = 162;
        const wheelY = left.y + left.height - 20 - wheelH;
        uiDraw.drawRect(Rect(left.x + pad, wheelY, innerW, wheelH), Color(13, 17, 26, 228), 0.9, toColor(PALETTE.amberDim, 165));

        const demoCycle = 3.0;
        const demoIdx = Math.floor(this.time / demoCycle) % 3;
        const demoProg = (this.time % demoCycle) / demoCycle;
        const demoPaths: { name: string; col: RGBA; cells: number[] }[] = [
            { name: "演示一：经灯纹 → 穿掩体破障弹", col: PALETTE.amberCore, cells: [0, 1, 2, 5, 8] },
            { name: "演示二：经铃纹 → 声波震慑回声弹", col: PALETTE.cyanCore, cells: [0, 3, 4, 5, 8] },
            { name: "演示三：经推退 → 强击击退弹", col: PALETTE.rouge, cells: [0, 3, 6, 7, 8] },
        ];
        const activeDemo = demoPaths[demoIdx];
        texts.put("xs", activeDemo.name, cx, wheelY + wheelH - 16, toColor(activeDemo.col), 0.5, 0.5, TextAlign.Center, 0.4, 0.96, 0.08);

        // 九宫格绘制（cell 0=左下，cell 8=右上，与实机 reload_wheel.ts 完全一致！）
        const gridStep = 40;
        const gcx = left.x + pad + 92;
        const gcy = wheelY + wheelH * 0.46;
        const cellPos = (id: number): { x: number; y: number } => {
            const col = id % 3;
            const row = Math.floor(id / 3);
            return { x: gcx + (col - 1) * gridStep, y: gcy + (row - 1) * gridStep };
        };

        // 绘制动态连线轨迹
        const segTotal = activeDemo.cells.length - 1;
        const drawnSegs = Math.min(segTotal, demoProg * (segTotal + 1.2));
        let s = 0;
        for (s = 0; s < segTotal; s++) {
            const frac = Math.max(0, Math.min(1, drawnSegs - s));
            if (frac <= 0.01) break;
            const p0 = cellPos(activeDemo.cells[s]);
            const p1 = cellPos(activeDemo.cells[s + 1]);
            const ex = p0.x + (p1.x - p0.x) * frac;
            const ey = p0.y + (p1.y - p0.y) * frac;
            uiInkDraw.drawSegment(Vec2(p0.x, p0.y), Vec2(ex, ey), 2.8, toColor(activeDemo.col, 235));
            fillRadialGlow(uiGlow, ex, ey, 14, 14, toColor(activeDemo.col, 62), Color(244, 234, 214, 0), 8);
        }

        // 9 个格点 + 纹样图标
        let cid = 0;
        for (cid = 0; cid < 9; cid++) {
            const pt = cellPos(cid);
            const inPath = activeDemo.cells.indexOf(cid) >= 0;
            const col = cid === 0 ? PALETTE.emerald : (cid === 8 ? PALETTE.amberCore : (inPath ? activeDemo.col : PALETTE.silkDim));
            uiDraw.drawRect(Rect(pt.x - 13, pt.y - 13, 26, 26), Color(16, 20, 30, 230), inPath ? 1.3 : 0.8, toColor(col, inPath ? 235 : 135));
            if (cid === 4) {
                drawReloadPatternGlyph(uiInkDraw, pt.x, pt.y, 10, "echo", PALETTE.cyanCore, 0.95, uiArt, "tut_gl_echo", 5);
            } else if (cid === 2) {
                drawReloadPatternGlyph(uiInkDraw, pt.x, pt.y, 10, "light", PALETTE.amberCore, 0.95, uiArt, "tut_gl_light", 5);
            } else if (cid === 6) {
                drawReloadPatternGlyph(uiInkDraw, pt.x, pt.y, 10, "knockback", PALETTE.rouge, 0.95, uiArt, "tut_gl_push", 5);
            } else if (cid === 0 || cid === 8) {
                drawDiamond(uiInkDraw, pt.x, pt.y, 4.5, 4.5, toColor(col, 240));
            }
        }

        // 右侧图例说明（起/终 + 3 纹样）
        const lx = gcx + 82;
        texts.put("xs", "左下起笔 → 一笔连至右上", lx, wheelY + wheelH - 46, toColor(PALETTE.textBright), 0, 0.5, TextAlign.Left, 0.3, 0.94, 0.08);
        texts.put("xs", "铃纹（中）：震慑敌兵", lx, wheelY + wheelH - 76, toColor(PALETTE.cyanCore), 0, 0.5, TextAlign.Left, 0.3, 0.92, 0.08);
        texts.put("xs", "灯纹（右下）：穿透掩体", lx, wheelY + wheelH - 104, toColor(PALETTE.amberCore), 0, 0.5, TextAlign.Left, 0.3, 0.92, 0.08);
        texts.put("xs", "推退（左上）：击退破阵", lx, wheelY + wheelH - 132, toColor(PALETTE.crimsonCore), 0, 0.5, TextAlign.Left, 0.3, 0.92, 0.08);

        // 2. 下半：城门 45 秒 · 80% 血量双线分叉图
        const forkY = left.y + 22;
        const forkH = wheelY - forkY - 14;
        uiDraw.drawRect(Rect(left.x + pad, forkY, innerW, forkH), Color(15, 19, 28, 224), 0.9, toColor(PALETTE.rougeSoft, 155));
        texts.put("xs", "城门 45 秒守点 · 血量决定双线走向", cx, forkY + forkH - 16, toColor(PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 0.4, 0.94, 0.08);

        const hubX = left.x + pad + 56;
        const hubY = forkY + forkH * 0.44;
        uiDraw.drawRect(Rect(hubX - 42, hubY - 18, 84, 36), toColor(PALETTE.rougeSoft, 165), 1.1, toColor(PALETTE.rouge, 230));
        texts.put("xs", "城门守点", hubX, hubY, toColor(PALETTE.sealText), 0.5, 0.5, TextAlign.Center, 0, 0.96, 0.08);

        const branchX = hubX + 76;
        const upY = hubY + 26;
        const dnY = hubY - 26;
        drawArrowSegment(uiInkDraw, hubX + 42, hubY + 6, branchX, upY, toColor(PALETTE.cyanCore, 220), 1.5);
        drawArrowSegment(uiInkDraw, hubX + 42, hubY - 6, branchX, dnY, toColor(PALETTE.amberCore, 220), 1.5);

        const boxW = Math.max(150, left.x + pad + innerW - branchX - 18);
        uiDraw.drawRect(Rect(branchX + 6, upY - 15, boxW, 30), Color(18, 28, 38, 220), 0.9, toColor(PALETTE.cyan, 195));
        texts.put("xs", "满血(>=80%) → 双人同行(2D)", branchX + 14, upY, toColor(PALETTE.cyanCore), 0, 0.5, TextAlign.Left, 0.2, 0.94, 0.08);
        uiDraw.drawRect(Rect(branchX + 6, dnY - 15, boxW, 30), Color(32, 24, 18, 220), 0.9, toColor(PALETTE.amber, 195));
        texts.put("xs", "负伤(<80%) → 小满独行(3D)", branchX + 14, dnY, toColor(PALETTE.amberCore), 0, 0.5, TextAlign.Left, 0.2, 0.94, 0.08);

        const reloadKey = mode === "kbm"
            ? "Q 或鼠标右键"
            : (mode === "touch" ? "换弹钮" : (layout === "nintendo" ? "A / R3" : "B / R3"));
        this.drawRightCards(uiDraw, uiInkDraw, texts, right, "护送进阶与双线机制", [
            {
                title: "慢时 3×3 连线换弹（护送段启用）",
                line1: "进入城外护送段后，按「" + reloadKey + "」展开 3×3 盘，世界立即降速至 1/4。",
                line2: "从左下起笔一笔相邻连到右上，经过铃纹/灯纹/推退即可强化下一发火铳！",
                accent: PALETTE.amber,
            },
            {
                title: "沿途取材与安全工台改制",
                line1: "护送第二段（粮棚）沿途收集木纹筹与铃纹筹，抵达第三段山腰工台。",
                line2: "按交互打开工台，可改制「引路灯铳」或「回声铳」并当场试射体验。",
                accent: PALETTE.cyan,
            },
            {
                title: "城门守点双线分叉",
                line1: "共通篇抵达城门后，周戍需贴街垒挡弹并守满 45 秒。",
                line2: "满血（80% 以上）触发牵手走 2D 双人护送；负伤则进入 3D 小满独行线。",
                accent: PALETTE.rouge,
            },
            {
                title: "双线通关开启隐藏终章",
                line1: "任意通关一条路线后，可直接在「选择章节」城门枢纽一键选血量体验另一线。",
                line2: "双线皆通关后，序章后院旧井将开启隐藏纪念厅番外篇！",
                accent: PALETTE.emerald,
            },
        ]);
    }
}
