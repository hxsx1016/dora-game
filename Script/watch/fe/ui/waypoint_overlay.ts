/**
 * 《向西守望》「游戏辅助」类原神空间信标与边缘追踪渲染器（waypoint_overlay.ts）。
 *
 * 视觉体系（宋明铜针菱标，零荧光刺眼）：
 * 1. 视野内（In-View）：目标上方轻柔悬浮双层铜针菱标 + 竖丝引针 + 贴地脉冲光环；
 *    当玩家横坐标接近但纵深错位时自动弹出「往里道 / 往近道」纵深对齐微标；
 *    当玩家进入就近 `[E]` 交互胶囊半径时自动淡隐信标文字，避免双标签叠字。
 * 2. 视野外（Offscreen）：支持 2D / 2.5D / 小满真 3D（含相机背面安全向量），
 *    360° 精准求交吸附至安全视口边缘，绘出暗墨菱徽 + 旋转双翼箭角 + 目标短名 + 「约 N 步」。
 */

import { Color, DrawNode, Rect, TextAlign, Vec2 } from "Dora";
import { AssetSlotHost } from "Script/watch/fe/assets";
import { CameraDirector } from "Script/watch/fe/camera";
import {
    ObjectiveWaypoint,
    WaypointCategory,
    formatStepsDistance,
} from "Script/watch/fe/objective_guide";
import {
    PALETTE,
    RGBA,
    drawBlossomDot,
    drawDiamond,
    drawSilkVeil,
    fillRadialGlow,
    toColor,
    visualTextWidth,
} from "Script/watch/fe/theme";
import { TextPool } from "Script/watch/fe/ui/textpool";
import type { Play } from "Script/watch/play";
import { InputMode, SafeInsets, ZERO_SAFE_INSETS } from "Script/watch/target_types";

export interface WaypointDebugItem {
    id: string;
    label: string;
    category: WaypointCategory;
    offscreen: boolean;
    screenX: number;
    screenY: number;
    angleRad: number;
    distanceText: string;
    depthHint: "" | "deeper" | "nearer";
}

function categoryColor(cat: WaypointCategory, urgent: boolean): RGBA {
    if (urgent || cat === "defend") return PALETTE.rouge;
    if (cat === "combat") return PALETTE.crimsonCore;
    if (cat === "interact") return PALETTE.amberCore;
    if (cat === "throw") return PALETTE.amber;
    if (cat === "companion") return PALETTE.emerald;
    return PALETTE.cyanCore;
}

function categoryCoreColor(cat: WaypointCategory, urgent: boolean): RGBA {
    if (urgent || cat === "defend" || cat === "combat") return PALETTE.crimsonCore;
    if (cat === "interact" || cat === "throw") return PALETTE.amberCore;
    if (cat === "companion") return PALETTE.emerald;
    return PALETTE.moonPale;
}

function depthHintText(dir: "deeper" | "nearer", inputMode: InputMode): string {
    if (inputMode === "kbm") {
        return dir === "deeper" ? "按 W 往里道" : "按 S 往近道";
    }
    if (inputMode === "gamepad") {
        return dir === "deeper" ? "摇杆上推 · 里道" : "摇杆下推 · 近道";
    }
    return dir === "deeper" ? "摇杆上推 · 里道" : "摇杆下推 · 近道";
}

export class WaypointOverlay {
    private time = 0;
    private debugItems: WaypointDebugItem[] = [];

    reset(): void {
        this.time = 0;
        this.debugItems = [];
    }

    getDebugWaypoints(): readonly WaypointDebugItem[] {
        return this.debugItems;
    }

    draw(
        dt: number,
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiArt: AssetSlotHost,
        uiGlow: DrawNode.Type,
        texts: TextPool,
        p: Play,
        cam: CameraDirector,
        waypoints: readonly ObjectiveWaypoint[],
        uiW: number,
        uiH: number,
        uiScale: number,
        inputMode: InputMode,
        safe: SafeInsets = ZERO_SAFE_INSETS,
        touchLandscape: boolean = false,
        worldPromptActive: boolean = false,
        alpha: number = 1,
        worldPromptUiPos?: { x: number; y: number },
    ): void {
        if (!p.paused && dt > 0) {
            this.time += Math.min(0.05, dt);
        }
        this.debugItems = [];
        if (waypoints.length === 0 || alpha <= 0.02) {
            return;
        }

        const safeMinX = 52 + safe.left;
        const safeMaxX = Math.max(safeMinX + 40, uiW - 52 - safe.right);
        const safeMinY = (touchLandscape ? 142 : 102) + safe.bottom;
        const safeMaxY = Math.max(safeMinY + 40, uiH - 122 - safe.top);
        const cx = (safeMinX + safeMaxX) * 0.5;
        const cy = (safeMinY + safeMaxY) * 0.5;

        let offscreenPrimaryShown = false;
        let offscreenUrgentShown = false;

        let i = 0;
        for (i = 0; i < waypoints.length; i++) {
            const wp = waypoints[i];
            const urgent = wp.urgent === true;
            const proj = cam.worldToScreenEx(wp.worldX, wp.worldY, wp.depth);
            const sx = proj.x / uiScale;
            const sy = proj.y / uiScale;
            const insideView = proj.inFront
                && sx >= safeMinX && sx <= safeMaxX
                && sy >= safeMinY && sy <= safeMaxY;

            const dxW = wp.worldX - p.player.x;
            const dyW = wp.worldY - (p.player.y + p.player.h * 0.5);
            const dzW = p.room.depth !== undefined ? (wp.depth - p.player.depth) : 0;
            const distWorld = Math.sqrt(dxW * dxW + dyW * dyW * 0.4 + dzW * dzW);
            const distText = formatStepsDistance(distWorld);

            if (!insideView) {
                // 视野外边缘追踪：同屏最多 1 个主目标 + 1 个紧急目标，杜绝堆叠杂乱
                if (!wp.primary && !urgent) {
                    continue;
                }
                if (urgent) {
                    if (offscreenUrgentShown && offscreenPrimaryShown) continue;
                    offscreenUrgentShown = true;
                } else {
                    if (offscreenPrimaryShown) continue;
                    offscreenPrimaryShown = true;
                }
                const dirX = proj.inFront ? (sx - cx) : proj.dirX;
                const dirY = proj.inFront ? (sy - cy) : proj.dirY;
                const edge = this.intersectSafeRect(cx, cy, dirX, dirY, safeMinX, safeMaxX, safeMinY, safeMaxY);
                this.drawOffscreenBeacon(
                    uiDraw, uiInkDraw, uiArt, uiGlow, texts,
                    wp, edge.x, edge.y, edge.angle,
                    cx, cy, distText, alpha, i,
                );
                this.debugItems.push({
                    id: wp.id,
                    label: wp.label,
                    category: wp.category,
                    offscreen: true,
                    screenX: edge.x,
                    screenY: edge.y,
                    angleRad: edge.angle,
                    distanceText: distText,
                    depthHint: "",
                });
                continue;
            }

            // 视野内地面光环（城门绞盘、轮窝、暗渠、铁盆、倒柜口等空间区域目标）
            if (wp.groundRingRadius !== undefined && wp.groundRingRadius > 0) {
                this.drawGroundRing(uiInkDraw, uiGlow, cam, wp, uiScale, alpha);
            }

            // 纵深对齐微标判定（当水平靠近但前后车道不对时主动教玩家按 W/S 或推摇杆上下）
            let depthHint: "" | "deeper" | "nearer" = "";
            const depthTol = wp.depthAlignTolerance ?? 24;
            if (p.room.depth !== undefined && depthTol > 0 && Math.abs(dxW) <= 130 && Math.abs(dzW) > depthTol) {
                depthHint = dzW > 0 ? "deeper" : "nearer";
            }

            const yieldR = wp.promptYieldRadius ?? 72;
            const overlapsPrompt = worldPromptUiPos !== undefined
                ? (Math.abs(sx - worldPromptUiPos.x) <= 96 && Math.abs(sy - worldPromptUiPos.y) <= 58)
                : (worldPromptActive && Math.abs(dxW) <= yieldR);
            const yieldToPrompt = worldPromptActive && yieldR > 0 && overlapsPrompt && depthHint === "";
            this.drawInViewBeacon(
                uiDraw, uiInkDraw, uiArt, uiGlow, texts,
                wp, sx, sy, uiW, uiH, safe,
                depthHint, inputMode, yieldToPrompt, alpha, i,
            );
            this.debugItems.push({
                id: wp.id,
                label: wp.label,
                category: wp.category,
                offscreen: false,
                screenX: sx,
                screenY: sy,
                angleRad: 0,
                distanceText: distText,
                depthHint,
            });
        }
    }

    private intersectSafeRect(
        cx: number, cy: number,
        rawDx: number, rawDy: number,
        minX: number, maxX: number,
        minY: number, maxY: number,
    ): { x: number; y: number; angle: number } {
        let dx = rawDx;
        let dy = rawDy;
        const len = Math.sqrt(dx * dx + dy * dy);
        if (len < 0.0001) {
            dx = 1;
            dy = 0;
        } else {
            dx /= len;
            dy /= len;
        }
        let tMin = 1e9;
        if (dx > 0.0001) {
            const t = (maxX - cx) / dx;
            if (t > 0 && t < tMin) tMin = t;
        } else if (dx < -0.0001) {
            const t = (minX - cx) / dx;
            if (t > 0 && t < tMin) tMin = t;
        }
        if (dy > 0.0001) {
            const t = (maxY - cy) / dy;
            if (t > 0 && t < tMin) tMin = t;
        } else if (dy < -0.0001) {
            const t = (minY - cy) / dy;
            if (t > 0 && t < tMin) tMin = t;
        }
        if (tMin >= 1e8) tMin = 0;
        const ex = Math.max(minX, Math.min(maxX, cx + dx * tMin));
        const ey = Math.max(minY, Math.min(maxY, cy + dy * tMin));
        return { x: ex, y: ey, angle: Math.atan2(dy, dx) };
    }

    private drawGroundRing(
        uiInkDraw: DrawNode.Type,
        uiGlow: DrawNode.Type,
        cam: CameraDirector,
        wp: ObjectiveWaypoint,
        uiScale: number,
        alpha: number,
    ): void {
        const radius = wp.groundRingRadius ?? 30;
        const gy = wp.groundY ?? 0;
        const center = cam.worldToScreenEx(wp.worldX, gy + 2, wp.depth);
        if (!center.inFront) return;
        const edgeX = cam.worldToScreenEx(wp.worldX + radius, gy + 2, wp.depth);
        const cx = center.x / uiScale;
        const cy = center.y / uiScale;
        const rx = Math.max(14, Math.min(96, Math.abs(edgeX.x - center.x) / uiScale));
        const ry = Math.max(6, rx * 0.34);

        const urgent = wp.urgent === true;
        const pulse = 0.72 + 0.28 * Math.sin(this.time * (urgent ? 6.4 : 3.2));
        const col = categoryColor(wp.category, urgent);

        fillRadialGlow(
            uiGlow, cx, cy, rx * 1.18, ry * 1.25,
            toColor(col, 46 * pulse * alpha),
            Color(col.r, col.g, col.b, 0),
            16,
        );

        const segs = 20;
        const step = (Math.PI * 2) / segs;
        const isDashed = wp.category === "throw";
        let k = 0;
        for (k = 0; k < segs; k++) {
            if (isDashed && k % 2 === 1) continue;
            const a0 = k * step;
            const a1 = (k + 1) * step;
            uiInkDraw.drawSegment(
                Vec2(cx + Math.cos(a0) * rx, cy + Math.sin(a0) * ry),
                Vec2(cx + Math.cos(a1) * rx, cy + Math.sin(a1) * ry),
                urgent ? 1.8 : 1.3,
                toColor(col, (145 + 65 * pulse) * alpha),
            );
        }
        // 外圈轻涟漪
        const wave = (this.time * (urgent ? 1.15 : 0.65)) % 1;
        const wrx = rx * (0.95 + wave * 0.42);
        const wry = ry * (0.95 + wave * 0.42);
        const wAlpha = (1 - wave) * 0.55 * alpha;
        if (wAlpha > 0.04) {
            for (k = 0; k < segs; k += 2) {
                const a0 = k * step;
                const a1 = (k + 1) * step;
                uiInkDraw.drawSegment(
                    Vec2(cx + Math.cos(a0) * wrx, cy + Math.sin(a0) * wry),
                    Vec2(cx + Math.cos(a1) * wrx, cy + Math.sin(a1) * wry),
                    1.0,
                    toColor(col, 165 * wAlpha),
                );
            }
        }
    }

    private drawInViewBeacon(
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiArt: AssetSlotHost,
        uiGlow: DrawNode.Type,
        texts: TextPool,
        wp: ObjectiveWaypoint,
        sx: number,
        sy: number,
        uiW: number,
        uiH: number,
        safe: SafeInsets,
        depthHint: "" | "deeper" | "nearer",
        inputMode: InputMode,
        yieldToPrompt: boolean,
        alpha: number,
        slotIdx: number,
    ): void {
        const urgent = wp.urgent === true;
        const speed = urgent ? 6.2 : 3.2;
        const pulse = 0.72 + 0.28 * Math.sin(this.time * speed + slotIdx * 0.9);
        const bob = Math.sin(this.time * (urgent ? 5.2 : 2.8) + slotIdx) * (wp.primary ? 3.5 : 2.2);
        const col = categoryColor(wp.category, urgent);
        const coreCol = categoryCoreColor(wp.category, urgent);
        const a = (wp.primary || urgent ? 1.0 : 0.78) * alpha;

        // 当与 [E] 就近交互胶囊重叠时，收敛为一枚轻盈铜针微光点，彻底消除叠字
        if (yieldToPrompt) {
            fillRadialGlow(uiGlow, sx, sy, 14, 14, toColor(col, 72 * pulse * a), Color(col.r, col.g, col.b, 0), 10);
            drawDiamond(uiInkDraw, sx, sy, 5.5, 5.5, toColor(coreCol, 220 * a), 1.0, toColor(col, 235 * a));
            return;
        }

        const beaconY = Math.min(uiH - 96 - safe.top, sy + 18 + bob);
        const scale = wp.primary || urgent ? 1.0 : 0.80;

        // 竖丝引针指向实体锚点
        uiInkDraw.drawSegment(Vec2(sx, sy + 2), Vec2(sx, beaconY - 10 * scale), 0.9, toColor(col, 150 * a));
        drawBlossomDot(uiInkDraw, uiArt, "wp_tip_" + slotIdx, sx, sy + 1, 6 * scale, col, 0.85 * a, 4);

        // 柔和辉光底
        fillRadialGlow(
            uiGlow, sx, beaconY, 20 * scale, 20 * scale,
            toColor(col, (urgent ? 95 : 64) * pulse * a),
            Color(col.r, col.g, col.b, 0),
            12,
        );

        // 战斗目标使用紧凑倒三角锁定标，避免遮挡准星；其余使用双层铜针菱标
        if (wp.category === "combat") {
            const r = 8.5 * scale;
            uiInkDraw.drawPolygon(
                [Vec2(sx - r, beaconY + r * 0.7), Vec2(sx + r, beaconY + r * 0.7), Vec2(sx, beaconY - r * 0.95)],
                Color(18, 12, 16, Math.round(210 * a)),
                1.35,
                toColor(col, 235 * a),
            );
            uiInkDraw.drawPolygon(
                [Vec2(sx - r * 0.45, beaconY + r * 0.42), Vec2(sx + r * 0.45, beaconY + r * 0.42), Vec2(sx, beaconY - r * 0.35)],
                toColor(coreCol, 235 * a),
            );
        } else {
            const outerR = (10.5 + (urgent ? 1.8 * pulse : 0.8 * pulse)) * scale;
            const innerR = 4.6 * scale;
            drawDiamond(uiInkDraw, sx, beaconY, outerR, outerR, Color(14, 18, 26, Math.round(205 * a)), urgent ? 1.5 : 1.2, toColor(col, 235 * a));
            drawDiamond(uiInkDraw, sx, beaconY, innerR, innerR, toColor(coreCol, 240 * a));
            if (wp.primary || urgent) {
                const haloR = outerR + 3.5 + (1 - pulse) * 3.0;
                drawDiamond(uiInkDraw, sx, beaconY, haloR, haloR, Color(0, 0, 0, 0), 0.75, toColor(col, 110 * pulse * a));
            }
        }

        // 目标短名胶囊（仅在主目标或紧急目标，或非战斗次目标上方轻柔展示）
        if (wp.label !== "" && (wp.primary || urgent || wp.category !== "combat")) {
            const tw = visualTextWidth(wp.label, 14);
            const pillW = Math.max(54, tw + 22);
            const lx = Math.max(safe.left + pillW * 0.5 + 12, Math.min(uiW - safe.right - pillW * 0.5 - 12, sx));
            const ly = Math.min(uiH - 76 - safe.top, beaconY + 21 * scale);
            drawSilkVeil(uiDraw, uiArt, "wp_lbl_" + slotIdx, lx, ly, pillW + 18, 22, urgent ? PALETTE.inkWarm : PALETTE.inkWash, 0.78 * a, 1);
            uiInkDraw.drawSegment(Vec2(lx - pillW * 0.42, ly - 9), Vec2(lx + pillW * 0.42, ly - 9), 0.7, toColor(col, 115 * a));
            texts.put("xs", wp.label, lx, ly, toColor(urgent ? PALETTE.crimsonCore : PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 0.5, 0.96 * a, 0.08);
        }

        // 纵深错位微标（核心痛点修复：一眼看清该按 W 往里道还是 S 往近道）
        if (depthHint !== "") {
            const hint = depthHintText(depthHint, inputMode);
            const hw = visualTextWidth(hint, 14);
            const pillW = hw + 34;
            const hx = Math.max(safe.left + pillW * 0.5 + 12, Math.min(uiW - safe.right - pillW * 0.5 - 12, sx));
            const hy = Math.max(safe.bottom + 84, beaconY - 26);
            uiDraw.drawRect(Rect(hx - pillW * 0.5, hy - 11, pillW, 22), Color(14, 18, 26, Math.round(226 * a)), 1.0, toColor(PALETTE.amberCore, 210 * a));
            // 矢量上下三角箭头（0 缺字风险）
            const ax = hx - pillW * 0.5 + 12;
            if (depthHint === "deeper") {
                uiInkDraw.drawPolygon([Vec2(ax, hy + 5), Vec2(ax - 5, hy - 4), Vec2(ax + 5, hy - 4)], toColor(PALETTE.amberCore, 240 * a));
            } else {
                uiInkDraw.drawPolygon([Vec2(ax, hy - 5), Vec2(ax - 5, hy + 4), Vec2(ax + 5, hy + 4)], toColor(PALETTE.amberCore, 240 * a));
            }
            texts.put("xs", hint, ax + 10, hy, toColor(PALETTE.amberCore), 0, 0.5, TextAlign.Left, 0.4, 0.98 * a, 0.08);
        }
    }

    private drawOffscreenBeacon(
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiArt: AssetSlotHost,
        uiGlow: DrawNode.Type,
        texts: TextPool,
        wp: ObjectiveWaypoint,
        ex: number,
        ey: number,
        angle: number,
        cx: number,
        cy: number,
        distText: string,
        alpha: number,
        slotIdx: number,
    ): void {
        const urgent = wp.urgent === true;
        const pulse = 0.70 + 0.30 * Math.sin(this.time * (urgent ? 6.8 : 3.6) + slotIdx);
        const col = categoryColor(wp.category, urgent);
        const coreCol = categoryCoreColor(wp.category, urgent);
        const cosA = Math.cos(angle);
        const sinA = Math.sin(angle);
        const perpX = -sinA;
        const perpY = cosA;

        // 1. 徽章底辉光与暗墨双层菱徽（30×30）
        fillRadialGlow(
            uiGlow, ex, ey, 26, 26,
            toColor(col, (urgent ? 105 : 72) * pulse * alpha),
            Color(col.r, col.g, col.b, 0),
            14,
        );
        drawDiamond(uiDraw, ex, ey, 16, 16, Color(13, 17, 25, Math.round(228 * alpha)), 1.4, toColor(col, 238 * alpha));
        drawDiamond(uiInkDraw, ex, ey, 11.5, 11.5, Color(0, 0, 0, 0), 0.75, toColor(col, 130 * alpha));
        drawDiamond(uiInkDraw, ex, ey, 4.5, 4.5, toColor(coreCol, 245 * alpha));

        // 2. 沿指向角 theta 脉动的外缘双翼箭角（类原神追踪强指向）
        const tipShift = 20 + Math.sin(this.time * (urgent ? 7.5 : 4.2)) * 3.2;
        const tipX = ex + cosA * (tipShift + 8);
        const tipY = ey + sinA * (tipShift + 8);
        const baseX = ex + cosA * (tipShift - 2);
        const baseY = ey + sinA * (tipShift - 2);
        const notchX = ex + cosA * (tipShift + 1.5);
        const notchY = ey + sinA * (tipShift + 1.5);
        const wingL = Vec2(baseX + perpX * 8.5, baseY + perpY * 8.5);
        const wingR = Vec2(baseX - perpX * 8.5, baseY - perpY * 8.5);
        uiInkDraw.drawPolygon(
            [Vec2(tipX, tipY), wingL, Vec2(notchX, notchY), wingR],
            toColor(col, 242 * alpha),
            0.8,
            toColor(coreCol, 210 * alpha),
        );

        // 3. 内侧信息卡（始终朝屏幕中心偏移，绝不截断出屏）：目标短名 + 「约 N 步」
        const toCenterX = cx - ex;
        const toCenterY = cy - ey;
        const horizontalEdge = Math.abs(toCenterX) >= Math.abs(toCenterY) * 0.75;
        const line1W = visualTextWidth(wp.label, 14);
        const line2W = visualTextWidth(distText, 13);
        const boxW = Math.max(66, Math.max(line1W, line2W) + 20);
        const boxH = 38;

        let lx = ex;
        let ly = ey;
        if (horizontalEdge) {
            const signX = toCenterX >= 0 ? 1 : -1;
            lx = ex + signX * (22 + boxW * 0.5);
            ly = ey;
        } else {
            const signY = toCenterY >= 0 ? 1 : -1;
            lx = ex;
            ly = ey + signY * (24 + boxH * 0.5);
        }

        drawSilkVeil(uiDraw, uiArt, "wp_off_bg_" + slotIdx, lx, ly, boxW + 16, boxH, urgent ? PALETTE.inkWarm : PALETTE.inkWash, 0.84 * alpha, 1);
        uiInkDraw.drawRect(Rect(lx - boxW * 0.5, ly - boxH * 0.5, boxW, boxH), Color(0, 0, 0, 0), 0.75, toColor(col, 145 * alpha));
        texts.put("xs", wp.label, lx, ly + 8, toColor(urgent ? PALETTE.crimsonCore : PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 0.4, 0.98 * alpha, 0.08);
        texts.put("xs", distText, lx, ly - 9, toColor(urgent ? PALETTE.amberCore : col), 0.5, 0.5, TextAlign.Center, 0.3, 0.90 * alpha, 0.08);
    }
}
