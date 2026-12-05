/**
 * 《向西守望》竖屏宋明水墨掌机操控台布局与外框绘制（仅安卓手机/平板与 Web 引入）。
 *
 * 注意：Windows 与 Android 掌机（锁定横屏）发行包不引入、不打包本模块。
 */

import { DrawNode, Rect, TextAlign, Vec2 } from "Dora";
import { Play } from "Script/watch/play";
import { TouchButtonSpec, TouchFrameContext, TouchRouter } from "Script/watch/input/touch_core";
import { InteractActionMeta, StageViewport } from "Script/watch/target_types";
import { TextPool } from "Script/watch/fe/ui/textpool";
import { PALETTE, drawDiamond, fillVGradRect, toColor } from "Script/watch/fe/theme";

function clamp(v: number, lo: number, hi: number): number {
    return v < lo ? lo : (v > hi ? hi : v);
}

/** 竖屏操控台可见高度（dp）：新全屏布局用「操控台顶边−底安全区」，紧凑旧布局沿用 deckH。 */
function controlDeckDp(vp: StageViewport): number {
    const ps = Math.max(0.25, vp.portraitScale);
    if (vp.portraitUi && vp.controlDeckTop > vp.safe.bottom) {
        return Math.max(120, (vp.controlDeckTop - vp.safe.bottom) / ps);
    }
    return Math.max(120, vp.deckH / ps);
}

export interface PortraitStickGeom {
    unitPortrait: number;
    stickMaxR: number;
    stickDefaultX: number;
    stickDefaultY: number;
    stickZoneMaxX: number;
    stickZoneMaxY: number;
}

export interface PortraitTouchDelegate {
    computeStickGeom(vp: StageViewport, ovW: number, safeL: number, safeB: number, sc: number): PortraitStickGeom;
    pushTopButtons(
        buttons: TouchButtonSpec[],
        vp: StageViewport,
        ovW: number,
        ovH: number,
        safeR: number,
        gameplayActive: boolean,
        p: Play | undefined,
        isMuted: boolean,
        isFullscreen: boolean,
        allowFullscreen: boolean,
    ): void;
    pushMenuNavButtons(
        buttons: TouchButtonSpec[],
        vp: StageViewport,
        ovW: number,
        safeL: number,
        safeR: number,
        safeB: number,
    ): void;
    pushActionButtons(
        buttons: TouchButtonSpec[],
        vp: StageViewport,
        ovW: number,
        safeR: number,
        safeB: number,
        geom: PortraitStickGeom,
        sc: number,
        p: Play,
        isPlayMode: boolean,
        canBottleAim: boolean,
        nearLedge: boolean,
        interactMeta: InteractActionMeta,
        router: TouchRouter,
    ): { x: number; y: number; r: number };
    drawFrame(
        deckDraw: DrawNode.Type,
        padInkDraw: DrawNode.Type,
        texts: TextPool,
        ctx: TouchFrameContext,
        lastPlay: Play | undefined,
        w: number,
        h: number,
    ): void;
}

export const PORTRAIT_TOUCH_DELEGATE: PortraitTouchDelegate = {
    computeStickGeom(vp, ovW, safeL, safeB, sc) {
        const ps = Math.max(0.25, vp.portraitScale);
        const deckH = controlDeckDp(vp);
        const unitPortrait = clamp(Math.min(ovW / 400, Math.max(180, deckH) / 340), 0.78, 1.25);
        const stickMaxR = Math.round(52 * unitPortrait * sc);
        return {
            unitPortrait,
            stickMaxR,
            stickDefaultX: safeL + Math.max(stickMaxR + 26, Math.round(ovW * 0.24)),
            stickDefaultY: Math.max(safeB + stickMaxR + 24, deckH * 0.52),
            stickZoneMaxX: ovW * 0.50,
            stickZoneMaxY: Math.max(40, deckH - 8),
        };
    },

    pushTopButtons(buttons, vp, ovW, ovH, safeR, gameplayActive, p, isMuted, isFullscreen, allowFullscreen) {
        const ps = Math.max(0.25, vp.portraitScale);
        const bandLayout = vp.isPortrait && vp.topBarH <= 0;
        if (bandLayout && (!gameplayActive || (p !== undefined && p.paused))) {
            // 全屏菜单态：菜单页眉由 menus 自己负责，触控层不再叠胶囊钮。
            return;
        }
        const topBarH = vp.topBarH / ps;
        const safeT = vp.safe.top / ps;
        const barContentH = Math.max(32, topBarH - safeT);
        // 新布局没有独立顶栏：暂歇/有声胶囊落在信息带内容区右上角（与体力/章节徽章同一行），
        // 信息带内容有 236 设计单位上限并垂直居中，这里按同一公式取内容区顶边。
        let bandPillY = ovH - safeT - barContentH * 0.5;
        if (bandLayout && vp.infoBandY1 > vp.infoBandY0) {
            const bandDesignH = Math.min((vp.infoBandY1 - vp.infoBandY0) / Math.max(0.25, vp.uiFullScale), 286);
            const bandPx = bandDesignH * Math.max(0.25, vp.uiFullScale);
            const contentTop = vp.infoBandY1 - Math.max(0, (vp.infoBandY1 - vp.infoBandY0 - bandPx) * 0.5);
            bandPillY = contentTop / ps - 26;
        }
        const topY = bandLayout ? bandPillY : ovH - safeT - barContentH * 0.5;
        const pillH = bandLayout ? 28 : Math.min(30, Math.max(26, Math.round(barContentH * 0.68)));
        let rx = ovW - safeR - 10;

        if (gameplayActive && p !== undefined && !p.paused) {
            const pw = 62;
            rx -= pw;
            buttons.push({
                id: "pause",
                x: rx + pw * 0.5,
                y: topY,
                r: 24,
                shape: "pill",
                rect: Rect(rx, topY - pillH * 0.5, pw, pillH),
                label: "暂歇",
                accent: "silk",
                active: false,
                highlighted: false,
                progress: 0,
                dimmed: false,
            });
            rx -= 8;
        }

        const mw = 58;
        rx -= mw;
        buttons.push({
            id: "mute",
            x: rx + mw * 0.5,
            y: topY,
            r: 22,
            shape: "pill",
            rect: Rect(rx, topY - pillH * 0.5, mw, pillH),
            label: isMuted ? "静音" : "有声",
            accent: isMuted ? "rouge" : "cyan",
            active: isMuted,
            highlighted: false,
            progress: 0,
            dimmed: false,
        });
        rx -= 8;

        if (allowFullscreen) {
            const fw = 58;
            rx -= fw;
            buttons.push({
                id: "fullscreen",
                x: rx + fw * 0.5,
                y: topY,
                r: 22,
                shape: "pill",
                rect: Rect(rx, topY - pillH * 0.5, fw, pillH),
                label: isFullscreen ? "窗口" : "全屏",
                accent: "silk",
                active: isFullscreen,
                highlighted: false,
                progress: 0,
                dimmed: false,
            });
        }
    },

    pushMenuNavButtons(buttons, vp, ovW, safeL, safeR, safeB) {
        const ps = Math.max(0.25, vp.portraitScale);
        const deckH = controlDeckDp(vp);
        const cy = Math.max(safeB + 84, deckH * 0.50);
        const leftX = safeL + Math.max(82, ovW * 0.25);
        const step = Math.min(56, Math.max(44, ovW * 0.13));
        const nr = Math.min(28, Math.max(22, ovW * 0.065));
        buttons.push({ id: "nav_up", x: leftX, y: cy + step, r: nr, label: "上", accent: "silk", active: false, highlighted: false, progress: 0, dimmed: false });
        buttons.push({ id: "nav_down", x: leftX, y: cy - step, r: nr, label: "下", accent: "silk", active: false, highlighted: false, progress: 0, dimmed: false });
        buttons.push({ id: "nav_left", x: leftX - step, y: cy, r: nr, label: "左", accent: "silk", active: false, highlighted: false, progress: 0, dimmed: false });
        buttons.push({ id: "nav_right", x: leftX + step, y: cy, r: nr, label: "右", accent: "silk", active: false, highlighted: false, progress: 0, dimmed: false });

        const rightX = ovW - safeR - Math.max(78, ovW * 0.23);
        buttons.push({
            id: "nav_confirm",
            x: rightX,
            y: cy + 28,
            r: 28,
            shape: "pill",
            rect: Rect(rightX - 50, cy + 6, 100, 44),
            label: "确认",
            accent: "rouge",
            active: false,
            highlighted: true,
            progress: 0,
            dimmed: false,
        });
        buttons.push({
            id: "nav_back",
            x: rightX,
            y: cy - 30,
            r: 26,
            shape: "pill",
            rect: Rect(rightX - 50, cy - 50, 100, 42),
            label: "返回",
            accent: "silk",
            active: false,
            highlighted: false,
            progress: 0,
            dimmed: false,
        });
    },

    pushActionButtons(buttons, vp, ovW, safeR, safeB, geom, sc, p, isPlayMode, canBottleAim, nearLedge, interactMeta, router) {
        const ps = Math.max(0.25, vp.portraitScale);
        const deckH = controlDeckDp(vp);
        const u = geom.unitPortrait * sc;
        const rightX = ovW - safeR - Math.round(64 * u);
        const bottomY = Math.max(safeB + Math.round(68 * u), deckH * 0.44);
        // 取消圈固定在下屏顶部中偏左，彻底避开投瓶钮向右上拖拽的自然路径
        const bottleCancelCenter = {
            x: Math.round(ovW * 0.44),
            y: Math.min(deckH - Math.round(34 * u), bottomY + Math.round(112 * u)),
            r: Math.round(32 * u),
        };

        const peacefulRoom = p.room.key === "museum" || p.room.key === "tower";
        const gateWait = isPlayMode && p.phase === "gate-wait";
        const inLowCeiling = p.isUnderLowCeiling()
            || (p.room.arch.h > 0 && p.player.x >= p.room.arch.x0 - 10 && p.player.x <= p.room.arch.x1 + 10 && p.player.y <= p.room.arch.y + p.room.arch.h);
        const fireVis = router.getFireStickVisual();

        if (gateWait) {
            buttons.push({
                id: "interact",
                x: ovW * 0.5,
                y: Math.max(safeB + Math.round(78 * u), deckH * 0.58),
                r: Math.round(48 * u),
                label: interactMeta.label,
                subLabel: interactMeta.subLabel !== "" ? interactMeta.subLabel : "按住不放",
                accent: "amber",
                active: router.isButtonHeld("interact"),
                highlighted: true,
                progress: interactMeta.progress,
                dimmed: false,
            });
        } else if (!p.childMode) {
            // 竖屏与横屏统一双手分工：左手仅负责移动摇杆，右手内弧承载掩体/翻滚/开火/交互
            if (!peacefulRoom) {
                buttons.push({
                    id: "fire",
                    x: rightX,
                    y: bottomY + Math.round(8 * u),
                    r: Math.round(36 * u),
                    label: fireVis.dragging ? (fireVis.cancelHover ? "松手取消" : "松手射") : "开火",
                    subLabel: fireVis.dragging ? "" : "拖瞄",
                    accent: "rouge",
                    active: router.isButtonHeld("fire"),
                    highlighted: p.reloadPendingEffect !== "",
                    progress: 0,
                    dimmed: p.gripping,
                });
                buttons.push({
                    id: "cover",
                    x: rightX - Math.round(88 * u),
                    y: bottomY + Math.round(62 * u),
                    r: Math.round(25 * u),
                    label: router.coverToggled ? "离掩" : "掩体",
                    accent: "cyan",
                    active: router.coverToggled || p.coverHug,
                    highlighted: p.coverNear && !router.coverToggled,
                    progress: 0,
                    dimmed: !p.coverNear && !router.coverToggled,
                });
            }
            if (!peacefulRoom || p.phase !== "tower-end") {
                buttons.push({
                    id: "jump",
                    x: peacefulRoom ? rightX : (rightX - Math.round(84 * u)),
                    y: peacefulRoom ? (bottomY + Math.round(8 * u)) : (bottomY - Math.round(16 * u)),
                    r: Math.round(28 * u),
                    label: nearLedge ? "翻越" : (peacefulRoom ? "跳跃" : "翻滚"),
                    accent: "cyan",
                    active: router.isButtonHeld("jump"),
                    highlighted: nearLedge,
                    progress: 0,
                    dimmed: p.gripping,
                });
            }
            buttons.push({
                id: "interact",
                x: rightX - Math.round(8 * u),
                y: bottomY + Math.round(88 * u),
                r: Math.round(30 * u),
                label: interactMeta.label,
                subLabel: interactMeta.subLabel,
                accent: interactMeta.urgent ? "rouge" : "amber",
                active: router.isButtonHeld("interact"),
                highlighted: interactMeta.available,
                progress: interactMeta.progress,
                dimmed: !interactMeta.available,
            });
            if (isPlayMode && !peacefulRoom
                && p.room.campaign?.reloadPuzzle === true
                && p.reloadPendingEffect === "" && !p.reloadOpen) {
                const fw = Math.round(62 * u);
                const fh = Math.round(30 * u);
                const fx = rightX - Math.round(92 * u);
                const fy = Math.min(deckH - Math.round(24 * u), bottomY + Math.round(120 * u));
                buttons.push({
                    id: "flare",
                    x: fx,
                    y: fy,
                    r: Math.round(22 * u),
                    shape: "pill",
                    rect: Rect(fx - fw * 0.5, fy - fh * 0.5, fw, fh),
                    label: "换弹",
                    accent: "amber",
                    active: false,
                    highlighted: false,
                    progress: 0,
                    dimmed: p.gripping,
                });
            }
            if (isPlayMode && p.archive.artifactOwned) {
                const eq = p.equippedWeapon === "time_shuttler";
                const aw = Math.round(62 * u);
                const ah = Math.round(30 * u);
                const ax = rightX - Math.round(160 * u);
                const ay = Math.min(deckH - Math.round(24 * u), bottomY + Math.round(120 * u));
                buttons.push({
                    id: "artifact",
                    x: ax,
                    y: ay,
                    r: Math.round(22 * u),
                    shape: "pill",
                    rect: Rect(ax - aw * 0.5, ay - ah * 0.5, aw, ah),
                    label: eq ? "收器" : "穿梭",
                    accent: "amber",
                    active: eq,
                    highlighted: eq,
                    progress: 0,
                    dimmed: false,
                });
            }
        } else {
            // 小满线竖屏：同样把蹲伏与轻步归入右手弧，左手摇杆全程免松手
            buttons.push({
                id: "jump",
                x: rightX,
                y: bottomY + Math.round(8 * u),
                r: Math.round(32 * u),
                label: "跳跃",
                accent: "amber",
                active: router.isButtonHeld("jump"),
                highlighted: false,
                progress: 0,
                dimmed: p.gripping || inLowCeiling,
            });
            buttons.push({
                id: "crouch",
                x: rightX - Math.round(82 * u),
                y: bottomY - Math.round(14 * u),
                r: Math.round(27 * u),
                label: router.crouchToggled ? "起身" : "蹲伏",
                accent: "emerald",
                active: router.crouchToggled || p.player.crouch,
                highlighted: (p.scavChase && !p.player.crouch) || (router.crouchToggled && !inLowCeiling),
                progress: 0,
                dimmed: false,
            });
            const sw = Math.round(60 * u);
            const sh = Math.round(30 * u);
            const sx = rightX - Math.round(148 * u);
            const sy = bottomY - Math.round(14 * u);
            buttons.push({
                id: "cover",
                x: sx,
                y: sy,
                r: Math.round(22 * u),
                shape: "pill",
                toggle: true,
                rect: Rect(sx - sw * 0.5, sy - sh * 0.5, sw, sh),
                label: router.slowToggled ? "常步" : "轻步",
                accent: "silk",
                active: router.slowToggled,
                highlighted: false,
                progress: 0,
                dimmed: false,
            });
            buttons.push({
                id: "interact",
                x: rightX - Math.round(8 * u),
                y: bottomY + Math.round(86 * u),
                r: Math.round(31 * u),
                label: interactMeta.label,
                subLabel: interactMeta.subLabel,
                accent: interactMeta.urgent ? "rouge" : "amber",
                active: router.isButtonHeld("interact"),
                highlighted: interactMeta.available,
                progress: interactMeta.progress,
                dimmed: !interactMeta.available,
            });
            if (canBottleAim) {
                buttons.push({
                    id: "bottle",
                    x: rightX - Math.round(86 * u),
                    y: bottomY + Math.round(58 * u),
                    r: Math.round(31 * u),
                    label: "投瓶",
                    subLabel: "拖瞄",
                    accent: "amber",
                    active: router.isButtonHeld("bottle"),
                    highlighted: true,
                    progress: Math.min(1, p.aimHold / 0.12),
                    dimmed: false,
                });
            }
        }
        return bottleCancelCenter;
    },

    drawFrame(deckDraw, padInkDraw, texts, ctx, lastPlay, w, h) {
        const vp = ctx.viewport;
        const sc = Math.max(0.25, ctx.overlayScale);
        const stageX = vp.stageX / sc;
        const stageY = vp.stageY / sc;
        const stageW = vp.stageW / sc;
        const stageH = vp.stageH / sc;
        const deckH = vp.portraitUi && vp.controlDeckTop > vp.safe.bottom
            ? Math.max(120, (vp.controlDeckTop - vp.safe.bottom) / sc)
            : vp.deckH / sc;
        const safeL = vp.safe.left / sc;
        const safeT = vp.safe.top / sc;
        const safeB = vp.safe.bottom / sc;
        const topY = stageY + stageH;

        if (topY < h) {
            deckDraw.drawRect(Rect(0, topY, w, h - topY), toColor(PALETTE.inkVoid, 255));
            deckDraw.drawSegment(Vec2(0, topY), Vec2(w, topY), 1.0, toColor(PALETTE.silkDim, 140));
            const barContentH = Math.max(32, (h - topY) - safeT);
            const labelY = h - safeT - barContentH * 0.5;
            const lockSuffix = ctx.modeLocked === true ? " · 已锁" : "";
            const topTitle = ctx.overlayActive
                ? ("向西守望 · 掌机竖屏" + lockSuffix)
                : ((ctx.activeInputMode === "gamepad" ? "向西守望 · 手柄竖屏" : "向西守望 · 键鼠竖屏") + lockSuffix);
            texts.put("xs", topTitle, safeL + 12, labelY, toColor(PALETTE.amberCore), 0, 0.5, TextAlign.Left, 0.8, 0.88, 0.08);
        }

        if (stageX > 0) {
            deckDraw.drawRect(Rect(0, stageY, stageX, stageH), toColor(PALETTE.inkVoid, 255));
            deckDraw.drawRect(Rect(stageX + stageW, stageY, w - stageX - stageW, stageH), toColor(PALETTE.inkVoid, 255));
        }

        if (deckH > 0) {
            fillVGradRect(deckDraw, 0, 0, w, deckH, toColor(PALETTE.voidDark, 255), toColor(PALETTE.inkWash, 255));
            deckDraw.drawSegment(Vec2(0, deckH), Vec2(w, deckH), 1.2, toColor(PALETTE.silkLine, 165));
            deckDraw.drawSegment(Vec2(18, deckH - 4), Vec2(w - 18, deckH - 4), 0.6, toColor(PALETTE.silkDim, 85));
            drawDiamond(padInkDraw, w * 0.5, deckH, 5, 5, toColor(PALETTE.rouge, 220), 0.9, toColor(PALETTE.silkLine, 180));

            if (!ctx.overlayActive) {
                // 键鼠/手柄模式下竖屏隐藏虚拟摇杆与触控钮，仅保留净墨底与极简状态提示；轻触屏幕即刻唤出触控台
                const isGp = ctx.activeInputMode === "gamepad";
                const inMenu = !ctx.gameplayActive || (lastPlay !== undefined && lastPlay.paused);
                const centerY = Math.max(safeB + 48, deckH * 0.52);
                const modeTitle = isGp ? "手柄操控中" : "键鼠操控中";
                const subHint = isGp
                    ? (inMenu ? "摇杆 / 十字键择项 · 确认进入" : "左摇杆移动 · 右摇杆瞄准 · RT / X 开火")
                    : (inMenu ? "方向键 / 滚轮择项 · 左键确认 · 右键返回" : "WASD 移动 · 鼠标瞄射 · Q / 右键换弹");
                texts.put("sm", modeTitle, w * 0.5, centerY + 14, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 1.0, 0.78, 0.08);
                texts.put("xs", subHint, w * 0.5, centerY - 14, toColor(PALETTE.textDim), 0.5, 0.5, TextAlign.Center, 0.8, 0.82, 0.06);
                const footY = Math.max(safeB + 14, 16);
                const footHint = ctx.modeLocked === true
                    ? "操作模式已锁定 · 可在设置中解锁"
                    : "轻触屏幕切回触屏操控台";
                texts.put("xs", footHint, w * 0.5, footY, toColor(PALETTE.silkDim), 0.5, 0.5, TextAlign.Center, 0.8, 0.72, 0.06);
                return;
            }

            const footY = Math.max(safeB + 14, 16);
            let hint = "左摇杆走位 · 拖上屏或「开火」松手瞄射";
            if (!ctx.gameplayActive || (lastPlay !== undefined && lastPlay.paused)) {
                hint = "可点上屏菜单或用下方导航键";
            } else if (lastPlay !== undefined && lastPlay.reloadOpen) {
                hint = "单指一笔滑连九宫格至「终」 · 可重画或收起";
            } else if (lastPlay !== undefined && lastPlay.craftBench.active) {
                hint = "点选下方兵器方案预看 · 再点「确认打造」";
            } else if (lastPlay !== undefined && lastPlay.escortFailed) {
                hint = "折返山道 · 选择重整再赴或返回标题";
            } else if (lastPlay !== undefined && lastPlay.talentModalActive) {
                hint = "轻触下方军筹卡直接落印 · 或点「收束」观察地形";
            } else if (ctx.modal) {
                hint = "行军札记阅览中 · 点下方「合卷返回」";
            } else if (lastPlay !== undefined && lastPlay.phase === "gate-wait") {
                hint = "按住「牵手」不放 · 护小满过城门";
            } else if (ctx.childMode) {
                hint = "左摇杆内圈轻步 · 右手蹲伏/跳跃/直接拖屏投瓶";
            }
            texts.put("xs", hint, w * 0.5, footY, toColor(PALETTE.textDim), 0.5, 0.5, TextAlign.Center, 0.8, 0.78, 0.06);
        }
    },
};
