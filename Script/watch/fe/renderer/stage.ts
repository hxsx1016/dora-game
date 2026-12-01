/** 远景、视差装饰和按碰撞尺寸绘制的场景贴图。 */

import { Color, DrawNode, Rect, Vec2 } from "Dora";
import { Play } from "Script/watch/play";
import { LANE_DEPTH } from "Script/watch/depth";
import { DepthRange, DRYGOODS_WINDOW, SolidSpec } from "Script/watch/rooms";
import { CameraDirector } from "Script/watch/fe/camera";
import { AssetSlotHost, AssetSlotKey } from "Script/watch/fe/assets";
import { DepthOcclusion, depthOrder, occlusionTint } from "Script/watch/fe/occlusion";
import {
    PALETTE,
    RoomTheme,
    drawHazardStripes,
    fillGradQuad,
    fillRadialGlow,
    fillVGradRect,
    lerpRGBA,
    themeOf,
    toColor,
} from "Script/watch/fe/theme";

/** 确定性伪随机（避免跨帧闪烁） */
function hash01(seed: number): number {
    const x = Math.sin(seed * 127.1 + 311.7) * 43758.5453;
    return x - Math.floor(x);
}

/** 根据房间名取一个稳定数值种子 */
function roomSeed(key: string): number {
    let h = 17;
    let i = 0;
    for (i = 0; i < key.length; i++) {
        h = (h * 31 + key.charCodeAt(i)) % 9973;
    }
    return h;
}

/** 牌楼后巷的条石与旧木：只给 S3 的整段台基、装卸台和候检门用。 */
const ALLEY_STONE = {
    fill: Color(54, 59, 68, 255),
    block: Color(78, 85, 96, 255),
    lit: Color(112, 120, 130, 255),
    top: Color(120, 128, 136, 255),
    joint: Color(30, 34, 42, 255),
    moss: Color(60, 76, 58, 205),
    wood: Color(60, 45, 35, 255),
    woodLit: Color(104, 82, 60, 255),
    woodDark: Color(36, 28, 22, 255),
    roof: Color(38, 44, 54, 255),
    roofLit: Color(84, 94, 106, 255),
    straw: Color(150, 128, 88, 255),
};

interface DedicatedPropArt {
    clip: string;
    natAR: number;
    heightMul: number;
    tileable: boolean;
}

/** S3 牌楼后巷的一级台面：一段条石台基或一级踏步。 */
interface AlleyTier {
    x0: number;
    x1: number;
    level: number;
    timber: boolean;
}

/** 将特定明代场景道具（空筐墙/粮袋堆/木帘/窗板/石井栏）映射至专属 props_ming.clip 手绘精灵，避免退化为通用砖木块 */
function dedicatedSolidProp(solid: SolidSpec): DedicatedPropArt | undefined {
    if (solid.art === "basket_wall") {
        return { clip: "basket_wall", natAR: 144 / 90, heightMul: 1.08, tileable: true };
    }
    if (solid.art === "curtain") {
        return { clip: "curtain", natAR: 144 / 126, heightMul: 1.06, tileable: false };
    }
    if (solid.art === "board") {
        return { clip: "window_board", natAR: 88 / 144, heightMul: 1.04, tileable: false };
    }
    if (solid.id === "s1_well" || solid.art === "well" || solid.label.indexOf("井背") >= 0) {
        return { clip: "well_curb", natAR: 144 / 120, heightMul: 1.12, tileable: false };
    }
    if (solid.art === "grain_sack" || solid.label.indexOf("粮台") >= 0 || solid.label.indexOf("粮袋") >= 0) {
        return { clip: "grain_sack", natAR: 144 / 74, heightMul: 1.12, tileable: true };
    }
    return undefined;
}

function coverArt(solid: SolidSpec): AssetSlotKey {
    if (solid.art === "gate_post" || solid.art === "wall" || solid.art === "latch") {
        return "wall";
    }
    if (solid.art === "thin_wood" || solid.art === "board" || solid.art === "cover_wood") {
        return "cover_wood";
    }
    if (solid.art === "fence") {
        return "fence";
    }
    return solid.label.indexOf("柜") >= 0 || solid.label.indexOf("货") >= 0 ? "cover_wood" : "cover_stone";
}

export class StageRenderer {
    /** 绘制背景三层（天穹 + 月亮/探照灯/北塔灯标 + 远景 + 中景 + 底部雾气） */
    drawBackdrop(
        bgDraw: DrawNode.Type,
        bgGlow: DrawNode.Type,
        assets: AssetSlotHost,
        p: Play,
        cam: CameraDirector,
        time: number,
    ): void {
        const w = cam.viewW;
        const h = cam.viewH;
        const theme = themeOf(p.room.key);
        const seed = roomSeed(p.room.key);

        const span = Math.max(1, p.room.maxX - p.room.minX);
        const progress = (cam.x - p.room.minX) / span - 0.5;
        const backdropKey = theme.backdropKey ?? p.room.key;
        const farSlot = ("bgFar_" + backdropKey) as AssetSlotKey;
        // 校准背景底图尺度与地平线：适当放大背景建筑比例（1.24×）并将底图地平线锚在 groundScreenY，
        // 避免背景门框与楼层比前景角色还矮。
        const artW = Math.max(w, h * 16 / 9) * 1.24;
        const artH = artW * 9 / 16;
        const artY = Math.min(0, Math.max(h - artH, cam.groundScreenY - artH * 0.24));
        if (assets.tryPlace(farSlot, "scene", w * (0.5 - progress * 0.08), artY, artW, artH)) {
            this.drawDressing(assets, backdropKey, cam, progress);
            const y = cam.groundScreenY;
            fillVGradRect(bgDraw, 0, 0, w, h, toColor(PALETTE.voidDark), toColor(theme.skyMid));
            fillVGradRect(bgGlow, 0, y - 1, w, h * 0.14, Color(43, 49, 63, 15), Color(43, 49, 63, 0));
            return;
        }

        // 1. 多段垂直渐变天穹
        const splitY = h * 0.46;
        fillVGradRect(bgDraw, 0, splitY, w, h - splitY, toColor(theme.skyMid), toColor(theme.skyTop));
        fillVGradRect(bgDraw, 0, 0, w, splitY, toColor(theme.skyHorizon), toColor(theme.skyMid));

        // 2. 霜月微晕（仅无底图时兜底）
        if (theme.showMoon) {
            const mx = w * theme.moonXFrac - (cam.x - p.room.minX) * 0.015;
            const my = h * theme.moonYFrac;
            const mr = Math.max(18, h * 0.044);
            fillRadialGlow(bgGlow, mx, my, mr * 5.2, mr * 5.2, Color(156, 186, 212, 26), Color(20, 32, 52, 0), 20);
            fillRadialGlow(bgGlow, mx, my, mr * 2.2, mr * 2.2, Color(210, 226, 238, 56), Color(64, 96, 134, 0), 18);
            bgDraw.drawCircle(Vec2(mx, my), mr, Color(224, 236, 244, 220));
            bgDraw.drawCircle(Vec2(mx + mr * 0.28, my + mr * 0.16), mr * 0.84, toColor(theme.skyTop, 118));
        }

        if (p.room.key === "forest") {
            this.drawFarForest(bgDraw, w, h, cam, theme, seed);
            this.drawMidForest(bgDraw, bgGlow, w, h, cam, theme, time, seed);
        } else {
            this.drawFarMingTown(bgDraw, w, h, cam, theme, seed);
        }
        if (theme.showTowerBeacon) {
            this.drawDistantNorthTower(bgDraw, bgGlow, w, h, cam, p, time);
        }

        // 3. 底部夜雾渐变
        const fogH = h * 0.34;
        fillVGradRect(
            bgGlow,
            0,
            cam.groundScreenY - 10,
            w,
            fogH,
            toColor(theme.fogBottom),
            Color(theme.fogBottom.r, theme.fogBottom.g, theme.fogBottom.b, 0),
        );
    }

    private drawDressing(assets: AssetSlotHost, backdropKey: string, cam: CameraDirector, progress: number): void {
        const w = cam.viewW;
        const ground = cam.groundScreenY;
        const x = w * (0.76 - progress * 0.22);
        // 严格按精灵固有宽高比放置中景装饰（pine 82×72, eaves 106×58, cover_stone 64×28），消除非等比变形
        if (backdropKey === "forest" || backdropKey === "outside" || backdropKey === "tower") {
            assets.tryPlace("pine", "mid_pine", x, ground - cam.len(6), cam.len(122), cam.len(107),
                { layer: 1, opacity: 0.50 });
        } else if (backdropKey === "village" || backdropKey === "checkpoint") {
            assets.tryPlace("eaves", "mid_eaves", x, ground - cam.len(4), cam.len(176), cam.len(96),
                { layer: 1, opacity: 0.44 });
        } else if (backdropKey !== "prologue") {
            assets.tryPlace("cover_stone", "mid_ruin", x, ground - cam.len(4), cam.len(114), cam.len(50),
                { layer: 1, opacity: 0.44 });
        }
        if (backdropKey === "street" || backdropKey === "checkpoint" || backdropKey === "prologue") {
            assets.tryPlace("prop_lantern", "mid_lantern", w * (0.27 - progress * 0.18),
                ground + cam.len(96), cam.len(20), cam.len(28), { layer: 2, opacity: 0.82 });
        }
    }

    /** 标题菜单专用动态背景（底图缺失时以宋明水墨冷月孤城与远山北塔兜底，零现代霓虹/探照灯） */
    drawMenuBackdrop(
        bgDraw: DrawNode.Type,
        bgGlow: DrawNode.Type,
        w: number,
        h: number,
        time: number,
    ): void {
        const theme = themeOf("checkpoint");
        const splitY = h * 0.44;
        fillVGradRect(bgDraw, 0, splitY, w, h - splitY, toColor(theme.skyMid), toColor(theme.skyTop));
        fillVGradRect(bgDraw, 0, 0, w, splitY, toColor(theme.skyHorizon), toColor(theme.skyMid));

        // 霜月淡晕（与右侧北塔孤灯对角呼应）
        const mx = w * 0.61;
        const my = h * 0.74;
        const mr = h * 0.072;
        fillRadialGlow(bgGlow, mx, my, mr * 4.4, mr * 4.4, Color(164, 184, 198, 28), Color(16, 22, 34, 0), 22);
        fillRadialGlow(bgGlow, mx, my, mr * 1.9, mr * 1.9, Color(214, 224, 232, 62), Color(36, 48, 64, 0), 18);
        bgDraw.drawCircle(Vec2(mx, my), mr, Color(234, 238, 236, 225));
        bgDraw.drawCircle(Vec2(mx + mr * 0.24, my + mr * 0.14), mr * 0.85, Color(14, 18, 28, 118));

        // 远景明代海防青砖城垛与民居歇山屋脊剪影
        const groundY = h * 0.19;
        let i = 0;
        for (i = 0; i < 14; i++) {
            const bx = i * (w / 12) - 24 + Math.sin(time * 0.06) * 4;
            const bw = 58 + hash01(i * 13 + 3) * 82;
            const bh = h * (0.14 + hash01(i * 29 + 7) * 0.22);
            const ridgeH = 14 + hash01(i * 19) * 18;
            bgDraw.drawPolygon([
                Vec2(bx, groundY),
                Vec2(bx + bw, groundY),
                Vec2(bx + bw, groundY + bh),
                Vec2(bx + bw * 0.5, groundY + bh + ridgeH),
                Vec2(bx, groundY + bh),
            ], Color(14, 18, 26, 255));
        }

        // 远景北塔重檐望塔与西窗一豆暖灯
        const tx = w * 0.83;
        const ty0 = groundY;
        const ty1 = h * 0.58;
        bgDraw.drawPolygon([
            Vec2(tx - 24, ty0),
            Vec2(tx + 24, ty0),
            Vec2(tx + 15, ty1),
            Vec2(tx - 15, ty1),
        ], Color(18, 23, 34, 255), 1.1, Color(72, 84, 98, 130));
        bgDraw.drawPolygon([
            Vec2(tx - 32, ty1),
            Vec2(tx + 32, ty1),
            Vec2(tx, ty1 + 26),
        ], Color(24, 30, 42, 255));
        const pulse = 0.82 + 0.18 * Math.sin(time * 2.2);
        const lampY = ty1 - 14;
        fillRadialGlow(bgGlow, tx, lampY, 64 * pulse, 64 * pulse, Color(238, 198, 128, 118), Color(214, 162, 86, 0), 18);
        bgGlow.drawDot(Vec2(tx, lampY), 4.2, Color(252, 240, 206, 245));

        // 底部青石路与夜雾渐变
        fillVGradRect(bgDraw, 0, 0, w, groundY, Color(9, 11, 17, 255), Color(20, 24, 34, 255));
        bgDraw.drawSegment(Vec2(0, groundY), Vec2(w, groundY), 1.4, toColor(PALETTE.silkDim, 145));
        fillVGradRect(bgGlow, 0, groundY, w, h * 0.18, Color(46, 56, 72, 42), Color(20, 26, 38, 0));

        // 右下兄妹逆光剪影（周戍笠盔短袄鸟铳 + 小满旧布斗篷提灯微光）
        const sx = w * 0.64;
        bgDraw.drawPolygon([
            Vec2(sx - 24, groundY + 14),
            Vec2(sx + 14, groundY + 18),
            Vec2(sx + 16, groundY + 116),
            Vec2(sx - 16, groundY + 116),
        ], Color(14, 18, 26, 255), 1.1, Color(118, 132, 144, 125));
        bgDraw.drawSegment(Vec2(sx - 5, groundY + 46), Vec2(sx - 10, groundY + 2), 5.5, Color(12, 16, 24, 255));
        bgDraw.drawSegment(Vec2(sx + 6, groundY + 46), Vec2(sx + 12, groundY + 2), 5.5, Color(16, 20, 30, 255));
        bgDraw.drawCircle(Vec2(sx + 1, groundY + 132), 11, Color(18, 22, 32, 255));
        bgDraw.drawPolygon([
            Vec2(sx - 18, groundY + 135),
            Vec2(sx + 20, groundY + 135),
            Vec2(sx + 1, groundY + 148),
        ], Color(44, 50, 58, 250));
        bgDraw.drawSegment(Vec2(sx + 4, groundY + 96), Vec2(sx + 46, groundY + 88), 3.0, Color(78, 56, 40, 255));

        const cx = w * 0.725;
        bgDraw.drawPolygon([
            Vec2(cx - 18, groundY + 14),
            Vec2(cx + 16, groundY + 14),
            Vec2(cx + 11, groundY + 78),
            Vec2(cx - 11, groundY + 78),
        ], Color(148, 108, 66, 236), 1.2, Color(214, 186, 146, 195));
        bgDraw.drawSegment(Vec2(cx - 4, groundY + 22), Vec2(cx - 5, groundY + 2), 3.8, Color(24, 20, 24, 255));
        bgDraw.drawSegment(Vec2(cx + 4, groundY + 22), Vec2(cx + 5, groundY + 2), 3.8, Color(30, 26, 30, 255));
        bgDraw.drawCircle(Vec2(cx + 1, groundY + 88), 10, Color(212, 192, 168, 240));
        fillRadialGlow(bgGlow, cx + 10, groundY + 52, 26, 26, Color(238, 198, 128, 96), Color(214, 162, 86, 0), 14);
        bgGlow.drawDot(Vec2(cx + 10, groundY + 52), 2.8, Color(252, 238, 202, 240));
    }

    /** 绘制逻辑平面建筑（地板、悬空平台、建筑实体、拱洞、台阶、城门闸门） */
    drawPlayableWorld(
        fgDraw: DrawNode.Type,
        fgGlow: DrawNode.Type,
        assets: AssetSlotHost,
        p: Play,
        cam: CameraDirector,
        time: number,
        occlusion: DepthOcclusion,
        fadeDt: number,
    ): void {
        const theme = themeOf(p.room.key);
        this.drawFloors(fgDraw, assets, p, cam, theme);
        this.drawStairs(fgDraw, fgGlow, assets, p, cam, theme);
        // 影戏盘投在墙上的暖光与人影要先于场景实体，让装卸面、立柱正常遮挡。
        if (p.room.key === "s2-drygoods") {
            this.drawShadowPlay(fgDraw, p, cam);
        }
        this.drawSolids(fgDraw, fgGlow, assets, p, cam, theme, time, occlusion, fadeDt);
        if (p.room.key === "s3-archway") {
            this.drawArchwayAlley(fgDraw, fgGlow, p, cam, time);
        }
        if (p.room.key === "s2-drygoods") {
            this.drawDrygoodsWindow(fgDraw, assets, p, cam, occlusion, fadeDt);
        }
        if (p.room.key === "gate") {
            this.drawGateShutter(fgDraw, fgGlow, assets, p, cam, time);
        }
        this.drawArch(fgDraw, assets, p, cam);
    }

    /** 绘制柔和电影暗角（移除早期科幻钢梁/黑梯形压边，保持明代画面通透干净） */
    drawForegroundFraming(
        fgDraw: DrawNode.Type,
        w: number,
        h: number,
        _p: Play,
        _cam: CameraDirector,
    ): void {
        // 柔和电影暗角（顶部与底部微暗渐变，聚焦主体与字幕）
        fillVGradRect(fgDraw, 0, h - h * 0.15, w, h * 0.15, Color(4, 6, 12, 0), Color(4, 6, 12, 126));
        fillVGradRect(fgDraw, 0, 0, w, h * 0.12, Color(4, 6, 12, 165), Color(4, 6, 12, 0));
    }

    /** 兜底远景：明代海防青砖城垛与民居歇山屋脊剪影（肃清遗留探照灯/屋顶天线/钢桁架/电缆） */
    private drawFarMingTown(
        bgDraw: DrawNode.Type,
        w: number,
        h: number,
        cam: CameraDirector,
        theme: RoomTheme,
        seed: number,
    ): void {
        const baseY = cam.groundScreenY - 8;
        const shift = -cam.x * 0.20 * cam.ppu;
        const colW = 112;
        const first = Math.floor((-shift - colW) / colW);
        const count = Math.ceil(w / colW) + 3;
        let i = 0;
        for (i = 0; i < count; i++) {
            const idx = first + i;
            const r1 = hash01(seed + idx * 13.7);
            const r2 = hash01(seed + idx * 29.3);
            const x = idx * colW + shift;
            const bw = colW * (0.72 + r1 * 0.42);
            const bh = h * (0.14 + r2 * 0.24);
            const ridgeH = 14 + r1 * 18;
            bgDraw.drawPolygon([
                Vec2(x, baseY),
                Vec2(x + bw, baseY),
                Vec2(x + bw, baseY + bh),
                Vec2(x + bw * 0.5, baseY + bh + ridgeH),
                Vec2(x, baseY + bh),
            ], toColor(theme.farBuilding));
        }
    }

    private drawFarForest(
        bgDraw: DrawNode.Type,
        w: number,
        h: number,
        cam: CameraDirector,
        theme: RoomTheme,
        seed: number,
    ): void {
        const baseY = cam.groundScreenY - 8;
        const shift = -cam.x * 0.22 * cam.ppu;
        const step = 76;
        const first = Math.floor((-shift - step) / step);
        const count = Math.ceil(w / step) + 4;
        let i = 0;
        for (i = 0; i < count; i++) {
            const idx = first + i;
            const r1 = hash01(seed + idx * 11.3);
            const r2 = hash01(seed + idx * 23.9);
            const cx = idx * step + shift;
            const tw = 34 + r1 * 38;
            const th = h * (0.24 + r2 * 0.34);
            bgDraw.drawPolygon([
                Vec2(cx - tw, baseY),
                Vec2(cx + tw, baseY),
                Vec2(cx, baseY + th),
            ], toColor(theme.farBuilding));
            bgDraw.drawPolygon([
                Vec2(cx - tw * 0.72, baseY + th * 0.32),
                Vec2(cx + tw * 0.72, baseY + th * 0.32),
                Vec2(cx, baseY + th * 1.12),
            ], toColor(theme.farBuilding));
        }
    }

    private drawMidForest(
        bgDraw: DrawNode.Type,
        bgGlow: DrawNode.Type,
        w: number,
        h: number,
        cam: CameraDirector,
        theme: RoomTheme,
        time: number,
        seed: number,
    ): void {
        const baseY = cam.groundScreenY - 4;
        const shift = -cam.x * 0.52 * cam.ppu;
        const span = 156;
        const first = Math.floor((-shift - span) / span);
        const count = Math.ceil(w / span) + 3;
        const col = toColor(theme.midBuilding);

        let i = 0;
        for (i = 0; i < count; i++) {
            const idx = first + i;
            const r = hash01(seed + idx * 19.7);
            const x = idx * span + shift;
            const trunkW = 14 + r * 14;
            const sway = Math.sin(time * 0.9 + idx) * 4;
            bgDraw.drawPolygon([
                Vec2(x - trunkW * 0.5, baseY),
                Vec2(x + trunkW * 0.5, baseY),
                Vec2(x + trunkW * 0.25 + sway, h),
                Vec2(x - trunkW * 0.3 + sway, h),
            ], col);
            // 月光斜切林隙
            if ((idx % 3) === 0) {
                bgGlow.drawVertices([
                    [Vec2(x + 40, h), Color(110, 232, 200, 26)],
                    [Vec2(x + 115, h), Color(110, 232, 200, 0)],
                    [Vec2(x - 60, baseY), Color(110, 232, 200, 0)],
                ]);
            }
        }
    }

    private drawDistantNorthTower(
        bgDraw: DrawNode.Type,
        bgGlow: DrawNode.Type,
        w: number,
        h: number,
        cam: CameraDirector,
        p: Play,
        time: number,
    ): void {
        // 越靠近北塔（outside → village → forest → tower），远方塔影越高越明晰
        let scale = 0.55;
        if (p.room.key === "village") {
            scale = 0.72;
        } else if (p.room.key === "forest") {
            scale = 0.92;
        } else if (p.room.key === "tower") {
            scale = 1.15;
        }
        const tx = w * 0.84 - (cam.x - p.room.minX) * 0.04;
        const baseY = cam.groundScreenY - 8;
        const towerH = h * 0.42 * scale;
        const bw = 20 * scale;
        bgDraw.drawPolygon([
            Vec2(tx - bw, baseY),
            Vec2(tx + bw, baseY),
            Vec2(tx + bw * 0.45, baseY + towerH),
            Vec2(tx - bw * 0.45, baseY + towerH),
        ], Color(14, 24, 38, 240));
        bgDraw.drawSegment(Vec2(tx, baseY + towerH), Vec2(tx, baseY + towerH + 28 * scale), 1.8, Color(180, 210, 238, 200));

        const topY = baseY + towerH + 24 * scale;
        const pulse = 0.78 + 0.22 * Math.sin(time * 2.2);
        fillRadialGlow(bgGlow, tx, topY, 56 * scale * pulse, 56 * scale * pulse, Color(255, 224, 152, 118), Color(255, 190, 96, 0), 18);
        bgGlow.drawDot(Vec2(tx, topY), 3.6 * scale, Color(255, 246, 220, 255));
    }

    private drawFloors(
        fgDraw: DrawNode.Type,
        assets: AssetSlotHost,
        p: Play,
        cam: CameraDirector,
        theme: RoomTheme,
    ): void {
        const grass = p.room.key === "forest" || p.room.key === "outside";
        for (let i = 0; i < p.room.floors.length; i++) {
            const floor = p.room.floors[i];
            const left = cam.sx(floor.x0);
            const right = cam.sx(floor.x1);
            const isMain = floor.y <= 0.1;
            const road = isMain ? p.room.depth : undefined;
            const top = cam.sy(floor.y, road?.min ?? 0);
            if (road !== undefined) {
                this.drawRoad(fgDraw, assets, i, left, right, top, cam.sy(floor.y, road.max), cam, theme);
            }
            const height = cam.len(isMain ? 22 : 12);
            const bottom = top - height;
            if (isMain && bottom > 0) {
                fillVGradRect(fgDraw, left, 0, right - left, bottom + 1,
                    toColor(PALETTE.voidDark), toColor(theme.groundBody));
            }
            fgDraw.drawRect(Rect(left, bottom, right - left, height), toColor(PALETTE.steelDark));
            const step = cam.len(96);
            const start = Math.max(0, Math.floor(-left / step));
            for (let j = start; left + j * step < Math.min(right, cam.viewW); j++) {
                const x = left + j * step;
                const width = Math.min(step, right - x);
                assets.tryPlace("slab", "deck_" + i + "_" + j, x + width * 0.5, bottom, width, height);
                if (grass && isMain && j % 3 === 1) {
                    assets.tryPlace("grass_low", "edge_" + i + "_" + j, x + width * 0.5,
                        top - cam.len(3), width * 0.74, cam.len(13), { opacity: 0.83, layer: 1 });
                }
            }
            fgDraw.drawSegment(Vec2(left, top), Vec2(right, top), 1, toColor(theme.groundRim, 140));
        }
    }

    private drawRoad(
        draw: DrawNode.Type, _assets: AssetSlotHost, _floor: number,
        left: number, right: number, front: number, back: number,
        cam: CameraDirector, theme: RoomTheme,
    ): void {
        const width = right - left;
        const height = back - front;
        if (width <= 1 || height <= 1) {
            return;
        }
        // 透视压扁后的青石板路面（不再误用竖墙贴图 wall 压扁铺地）
        const nearCol = lerpRGBA(theme.groundBody, PALETTE.steelMid, 0.42);
        const farCol = lerpRGBA(theme.groundBody, PALETTE.voidDark, 0.42);
        fillVGradRect(draw, left, front, width, height, toColor(nearCol), toColor(farCol));

        const bands = [0, 0.30, 0.58, 0.81, 1];
        const jointDark = Color(14, 17, 22, 115);
        const jointHi = toColor(theme.groundRim, 36);
        const visLeft = Math.max(left, -40);
        const visRight = Math.min(right, cam.viewW + 40);
        for (let row = 0; row < bands.length - 1; row++) {
            const y0 = front + bands[row] * height;
            const y1 = front + bands[row + 1] * height;
            const rowH = y1 - y0;
            const slabWidth = Math.max(24, cam.len(84 - row * 10));
            const offset = left - (row % 2) * slabWidth * 0.5;
            const start = Math.max(0, Math.floor((visLeft - offset) / slabWidth));
            for (let col = start; offset + col * slabWidth < visRight; col++) {
                const sx0 = Math.max(left, offset + col * slabWidth);
                const sx1 = Math.min(right, offset + (col + 1) * slabWidth);
                const sw = sx1 - sx0;
                if (sw <= 2) {
                    continue;
                }
                const shade = ((col * 7 + row * 13) % 3) * 0.04;
                const stoneCol = lerpRGBA(nearCol, farCol, bands[row] * 0.85 + shade);
                draw.drawRect(Rect(sx0 + 0.5, y0 + 0.5, sw - 1, Math.max(1, rowH - 1)), toColor(stoneCol, 195));
                draw.drawSegment(Vec2(sx0, y0), Vec2(sx0, y1), 0.8, jointDark);
            }
            draw.drawSegment(Vec2(left, y0), Vec2(right, y0), 0.9, jointDark);
            draw.drawSegment(Vec2(left, y0 + 1), Vec2(right, y0 + 1), 0.6, jointHi);
        }
        // 前后路缘清晰边界线（明确提示 2.5D 可通行纵深边界）
        draw.drawSegment(Vec2(left, front), Vec2(right, front), 1.4, toColor(theme.groundRim, 135));
        draw.drawSegment(Vec2(left, back), Vec2(right, back), 1.3, toColor(theme.groundRim, 92));

        // 叠一层极轻的明代青石板纹理（位于全部 2.5D 角色与掩体之下，仅增质感不抢前景与影）
        const texTileW = Math.max(88, cam.len(128));
        const texStart = Math.max(0, Math.floor((visLeft - left) / texTileW));
        const stoneTint = toColor(lerpRGBA(theme.groundTop, PALETTE.rimSilver, 0.25), 255);
        for (let tcol = texStart; left + tcol * texTileW < visRight; tcol++) {
            const tx0 = left + tcol * texTileW;
            const tw = Math.min(texTileW, right - tx0);
            if (tw <= 4) {
                continue;
            }
            _assets.tryPlacePath(
                "assets/art/tex_diorama_ming.clip|ming_stone",
                "road_stone_" + _floor + "_" + tcol,
                tx0 + tw * 0.5,
                front,
                tw + 0.5,
                height,
                {
                    anchorX: 0.5,
                    anchorY: 0,
                    opacity: 0.14,
                    color: stoneTint,
                    smooth: true,
                    layer: -18,
                },
            );
        }
    }

    private drawStairs(
        fgDraw: DrawNode.Type,
        fgGlow: DrawNode.Type,
        assets: AssetSlotHost,
        p: Play,
        cam: CameraDirector,
        theme: RoomTheme,
    ): void {
        let i = 0;
        for (i = 0; i < p.room.stairs.length; i++) {
            const st = p.room.stairs[i];
            if (p.room.key === "s3-archway") {
                // 后巷台基与装卸坡由 drawArchwayAlley 连成一条条石立面统一绘制
                continue;
            }
            const n = st.steps + 1;
            const stepW = (st.x1 - st.x0) / n;
            const dMin = p.room.depth !== undefined
                ? (st.depth !== undefined ? st.depth.min : p.room.depth.min)
                : 0;
            const dMax = p.room.depth !== undefined
                ? (st.depth !== undefined ? st.depth.max : p.room.depth.max)
                : 0;
            const flatTop = Math.abs(st.y1 - st.y0) < 0.01;
            const streetLanding = p.room.key === "s1-crossroad";
            const baseWorldY = flatTop || streetLanding ? 0 : Math.max(0, st.y0);
            const stairLayer = p.room.depth !== undefined ? depthOrder(dMin, 0) : 0;
            let k = 0;
            for (k = 0; k < n; k++) {
                const wy = n <= 1 ? st.y1 : (st.y0 + (st.y1 - st.y0) * k / (n - 1));
                const wx0 = st.x0 + stepW * k;
                const wx1 = wx0 + stepW;
                const x0 = cam.sx(wx0);
                const x1 = cam.sx(wx1);
                if (x1 < 0 || x0 > cam.viewW) {
                    continue;
                }
                const y1 = cam.sy(wy, dMin);
                const y0 = cam.sy(baseWorldY, dMin);
                const yRear = cam.sy(wy, dMax);
                if (streetLanding) {
                    // 一级的正面和踏面是两块连续的石料，不再给每个纵深盒描框。
                    const sw = x1 - x0;
                    const center = (x0 + x1) * 0.5;
                    const tint = Color(169, 171, 169, 255);
                    if (y1 > y0 + 2) {
                        fgDraw.drawRect(Rect(x0, y0, sw, y1 - y0), Color(55, 59, 65, 255));
                        assets.tryPlace("wall", "s1_stone_riser_" + i + "_" + k, center, y0,
                            sw + 0.5, y1 - y0, { layer: stairLayer, color: tint });
                    }
                    if (yRear > y1 + 1) {
                        fgDraw.drawRect(Rect(x0, y1, sw, yRear - y1), Color(84, 89, 94, 255));
                        assets.tryPlace("fe_ground_brick", "s1_stone_tread_" + i + "_" + k, center, y1,
                            sw + 0.5, yRear - y1, { layer: stairLayer + 1, color: Color(150, 157, 161, 255) });
                    }
                    if (wy > 0) {
                        assets.tryPlace("slab", "s1_stone_nosing_" + i + "_" + k, center, y1 - cam.len(3),
                            sw + 0.5, cam.len(4), { layer: stairLayer + 2, color: tint });
                    }
                    continue;
                }
                if (yRear > y1 + 1) {
                    fgDraw.drawRect(Rect(x0, y1, x1 - x0, yRear - y1), toColor(lerpRGBA(theme.groundTop, PALETTE.steelMid, 0.35), 235), 0.7, toColor(theme.groundRim, 95));
                }
                if (y1 > y0 + 2) {
                    fgDraw.drawRect(Rect(x0, y0, x1 - x0, y1 - y0), toColor(PALETTE.steelDark, 235));
                    fgDraw.drawRect(Rect(x0, y1 - 4, x1 - x0, 4), toColor(theme.groundTop));
                    assets.tryPlace("wall", "stairs_" + i + "_" + k, (x0 + x1) * 0.5, y0,
                        x1 - x0, y1 - y0, { opacity: 0.76, layer: stairLayer });
                    assets.tryPlace("slab", "step_top_" + i + "_" + k, (x0 + x1) * 0.5, y1 - cam.len(4),
                        x1 - x0, cam.len(4), { layer: stairLayer + 1 });
                }
                fgDraw.drawSegment(Vec2(x0, y1), Vec2(x1, y1), 1.6, toColor(theme.groundRim));
                fgGlow.drawSegment(Vec2(x0, y1 + 1), Vec2(x1, y1 + 1), 0.9, toColor(theme.accent, 50));
            }
        }
    }

    /** 布行门牌：两柱一门板，未拉开时封住整条巷口；拉开后门板向右滑入柱后。 */
    private drawDrygoodsWindow(draw: DrawNode.Type, art: AssetSlotHost, p: Play, cam: CameraDirector,
        occlusion: DepthOcclusion, dt: number): void {
        const gate = DRYGOODS_WINDOW;
        const x0 = p.ox + gate.x;
        const x1 = x0 + gate.width;
        const left = cam.sx(x0);
        const right = cam.sx(x1);
        const n = cam.len(1);
        if (right + n * 30 < 0 || left - n * 30 > cam.viewW) return;
        const box = p.boxes.find(b => b.id === "s2_board");
        // 门牌 sealsRoad：box.depth 为空，用整条路面的纵深来定位与遮挡。
        const span = box?.depth ?? p.room.depth;
        if (span === undefined) return;
        const drawDepth = (span.min + span.max) * 0.5;
        const foot = cam.sy(0, drawDepth);
        const layer = depthOrder(drawDepth, 0);
        const cx = (left + right) * 0.5;
        const width = right - left;
        const top = gate.sill + gate.height;
        const open = p.run.props["s2_board"]?.broken === true;
        const progress = open ? Math.max(0, Math.min(1, p.drygoodsBoardLift() / gate.lift)) : 0;
        const boardX = cx + width * progress * 1.12;
        const boardAlpha = 1 - progress * 0.86;
        const boardTop = foot + top * n;
        const boardBottom = foot + gate.sill * n;
        const boardH = boardTop - boardBottom;
        const occlDepth = { min: drawDepth - 16, max: drawDepth + 16 };
        const boardOpacity = open
            ? boardAlpha * occlusion.update("drygoods_gate", {
                x0: boardX - width * 0.5, x1: boardX + width * 0.5,
                y0: gate.sill, y1: top, depth: occlDepth,
            }, p, dt)
            : occlusion.update("drygoods_gate", { x0, x1, y0: gate.sill, y1: top, depth: occlDepth }, p, dt);
        const darkWood = Color(74, 56, 42, 255);

        draw.drawEllipse(Vec2(cx, foot + 2 * n), width * 0.7, 3.4 * n, Color(11, 12, 16, 140));
        // 门槛石与两侧柱础，保证门板落地而不是悬空
        art.tryPlace("slab", "s2_gate_threshold", cx, foot - 1 * n, width + 24 * n, 7 * n,
            { layer, color: Color(126, 130, 134, 255) });
        draw.drawRect(Rect(left - gate.jamb * n, foot, gate.jamb * 1.4 * n, 9 * n), Color(74, 80, 86, 255));
        draw.drawRect(Rect(right - gate.jamb * 0.4 * n, foot, gate.jamb * 1.4 * n, 9 * n), Color(70, 76, 82, 255));

        // 门板：竖板拼成的整扇木门；关着时封住净空，拉开后滑到右柱背后并淡出。
        if (boardH > 2) {
            const doorLeft = boardX - width * 0.5;
            const planks = 5;
            const plankW = width / planks;
            const alpha = Math.round(255 * boardOpacity);
            for (let i = 0; i < planks; i++) {
                const shade = 0.9 + hash01(gate.x * 0.13 + i * 2.7) * 0.16;
                const px = doorLeft + plankW * i;
                fillVGradRect(draw, px, boardBottom, plankW + 0.7, boardH,
                    Color(Math.round(58 * shade), Math.round(44 * shade), Math.round(33 * shade), alpha),
                    Color(Math.round(132 * shade), Math.round(108 * shade), Math.round(82 * shade), alpha));
                if (i > 0) {
                    draw.drawSegment(Vec2(px, boardBottom + n), Vec2(px, boardTop - n), 0.8,
                        Color(46, 35, 27, Math.round(200 * boardOpacity)));
                }
            }
            // 上下两道横枨，把竖板勒成一扇门
            for (const t of [0.14, 0.8] as const) {
                const y = boardBottom + boardH * t;
                const bh = Math.max(2.2, n * 4.2);
                fillVGradRect(draw, doorLeft, y, width, bh,
                    Color(60, 46, 35, Math.round(235 * boardOpacity)),
                    Color(104, 83, 62, Math.round(235 * boardOpacity)));
                draw.drawSegment(Vec2(doorLeft, y), Vec2(doorLeft + width, y), 0.7,
                    Color(150, 124, 92, Math.round(150 * boardOpacity)));
            }
            // 门钉
            for (let i = 0; i < planks; i++) {
                const px = doorLeft + plankW * (i + 0.5);
                for (const t of [0.24, 0.7] as const) {
                    draw.drawCircle(Vec2(px, boardBottom + boardH * t), Math.max(0.8, 1.3 * n),
                        Color(40, 34, 30, Math.round(230 * boardOpacity)));
                }
            }
            draw.drawSegment(Vec2(doorLeft, boardBottom), Vec2(doorLeft + width, boardBottom), 0.9,
                Color(38, 28, 21, alpha));
            if (progress < 0.02) {
                // 门板下缘的旧纸与污迹，只作近看细节
                draw.drawSegment(Vec2(left + width * 0.06, boardBottom + boardH * 0.12),
                    Vec2(right - width * 0.06, boardBottom + boardH * 0.12), 1.2, Color(196, 190, 174, 150));
            }
        }

        // 立柱与门楣压在门板之上，形成门洞
        for (const side of [-1, 1]) {
            const px = side < 0 ? left : right;
            const key = side < 0 ? "s2_gate_post_l" : "s2_gate_post_r";
            for (let segment = 0; segment < 3; segment++) {
                const h = (top + 15) / 3;
                art.tryPlace("fe_pillar_wood", key + "_" + segment, px, foot + h * segment * n,
                    gate.jamb * n, h * n + 0.5, { layer: layer + 2, color: darkWood });
            }
        }
        art.tryPlace("fe_beam_wood", "s2_gate_lintel", cx, foot + (top + 6) * n, width + 30 * n, 12 * n,
            { layer: layer + 3, color: darkWood });
        draw.drawSegment(Vec2(left, foot + (top + 6) * n), Vec2(right, foot + (top + 6) * n), 1, Color(116, 96, 74, 230));
        if (progress < 0.02) {
            // 门板中央的旧门环，提示这是能拉开的门
            const ring = Vec2(cx + width * 0.28, boardTop - boardH * 0.58);
            draw.drawCircle(ring, Math.max(1.6, 2.6 * n), Color(112, 100, 86, 220));
            draw.drawCircle(ring, Math.max(0.9, 1.4 * n), Color(38, 34, 33, 240));
            draw.drawSegment(Vec2(cx + width * 0.28, boardTop - boardH * 0.58),
                Vec2(cx + width * 0.28, boardTop - boardH * 0.58 - 5 * n), 1.2, Color(92, 82, 72, 220));
        }
    }

    /** 布行影戏盘：柜角小转盘 + 墙上的暖光与两道人影；转动后合拢，小满影子短暂迈进光里。 */
    private drawShadowPlay(draw: DrawNode.Type, p: Play, cam: CameraDirector): void {
        if (p.run.props["s2_board"]?.broken !== true) return;
        const n = cam.len(1);
        const on = p.shadowDiscOn || p.run.props["opt_shadowdisc"]?.broken === true;
        const t = p.shadowDiscT;
        const merge = on ? Math.max(0, Math.min(1, t / 1.2)) : 0;
        const ease = merge * merge * (3 - 2 * merge);

        // 墙面投影：转盘后亮起，合拢时最暖。
        const wallX = cam.sx(p.ox + 860);
        const wallFoot = cam.sy(42, 20);
        const lit = on ? 0.55 + 0.45 * Math.min(1, t / 1.2) : 0.28;
        fillRadialGlow(draw, wallX, wallFoot - 34 * n, 76 * n, 58 * n,
            Color(255, 210, 152, Math.round(46 * lit)), Color(255, 182, 116, 0), 20);
        fillRadialGlow(draw, wallX, wallFoot - 30 * n, 42 * n, 34 * n,
            Color(255, 226, 178, Math.round(62 * lit)), Color(255, 198, 138, 0), 16);

        // 地面上的两道长影，把人和墙连起来。
        draw.drawEllipse(Vec2(wallX, wallFoot + 1.5 * n), 62 * n, 3 * n, Color(36, 26, 20, on ? 70 : 46));

        // 两道人影：开转前左右错开，转后向中间合拢并肩。
        const tallX = wallX - (54 - 24 * ease) * n;
        const smallX = wallX + (56 - 26 * ease) * n;
        const shade = on ? 142 : 116;
        this.drawShadowFigure(draw, tallX, wallFoot, 78 * n, 1.0, Color(36, 26, 21, shade));
        this.drawShadowFigure(draw, smallX, wallFoot, 54 * n, 0.92, Color(36, 26, 21, shade));

        // 小满迈进光晕里试着站一下，旋即退出：合拢后短暂出现第三道小影。
        let kidIn = 0;
        if (on && t > 1.1 && t < 3.4) {
            const u = (t - 1.1) / 2.3;
            kidIn = u < 0.3 ? u / 0.3 : (u > 0.7 ? Math.max(0, (1 - u) / 0.3) : 1);
        }
        if (kidIn > 0.01) {
            const kidX = wallX + (28 - 22 * kidIn) * n;
            this.drawShadowFigure(draw, kidX, wallFoot, 44 * n, 0.9, Color(44, 29, 23, Math.round(128 * kidIn)));
        }

        this.drawShadowDisc(draw, cam.sx(p.ox + 730), cam.sy(0, 12), n, on, t);
    }

    /** 墙上的人影：头 + 袍身，脚底落在 foot 上。 */
    private drawShadowFigure(draw: DrawNode.Type, x: number, foot: number, h: number,
        scale: number, col: Color.Type): void {
        const headR = Math.max(1.6, h * 0.105);
        const shoulderY = foot - h + headR * 2.1;
        const bodyW = Math.max(2.4, h * 0.23 * scale);
        draw.drawCircle(Vec2(x, foot - h + headR), headR, col);
        draw.drawPolygon([
            Vec2(x - bodyW * 0.52, shoulderY),
            Vec2(x + bodyW * 0.52, shoulderY),
            Vec2(x + bodyW * 0.46, foot - h * 0.22),
            Vec2(x + bodyW * 0.34, foot),
            Vec2(x + bodyW * 0.06, foot),
            Vec2(x - bodyW * 0.12, foot - h * 0.2),
            Vec2(x - bodyW * 0.3, foot),
            Vec2(x - bodyW * 0.58, foot),
        ], col);
    }

    /** 柜角的纸影戏盘：木架、圆盘和转柄；转动后盘面透出暖光。 */
    private drawShadowDisc(draw: DrawNode.Type, x: number, foot: number, n: number, on: boolean, t: number): void {
        draw.drawEllipse(Vec2(x, foot + 1 * n), 15 * n, 2.6 * n, Color(9, 9, 12, 125));
        draw.drawRect(Rect(x - 9 * n, foot - 8 * n, 18 * n, 8 * n), Color(70, 52, 39, 245));
        draw.drawSegment(Vec2(x - 9 * n, foot - 8 * n), Vec2(x + 9 * n, foot - 8 * n), 1, Color(122, 98, 74, 225));
        const cy = foot - 20 * n;
        const r = 12 * n;
        const spin = on ? Math.min(1, t / 1.2) : 0;
        draw.drawCircle(Vec2(x, cy), r, Color(226, 208, 172, on ? 240 : 218));
        draw.drawRing(Vec2(x, cy), r * 0.72, r * 0.98, Color(0, 0, 0, 0), 1.4, Color(72, 56, 42, 232));
        for (let i = 0; i < 6; i++) {
            const ang = (i / 6) * Math.PI * 2 + spin * Math.PI * 1.6;
            draw.drawCircle(Vec2(x + Math.cos(ang) * r * 0.5, cy + Math.sin(ang) * r * 0.5),
                Math.max(0.7, 1.1 * n), Color(88, 68, 50, 200));
        }
        draw.drawSegment(Vec2(x + r * 0.92, cy), Vec2(x + r * 1.5, cy + 4 * n), 1.4 * n, Color(94, 72, 52, 240));
        draw.drawCircle(Vec2(x + r * 1.5, cy + 4 * n), Math.max(1, 1.6 * n), Color(58, 44, 33, 245));
        if (on) {
            fillRadialGlow(draw, x, cy, r * 1.9, r * 1.9,
                Color(255, 214, 156, Math.round(18 + 10 * Math.min(1, t / 1.2))), Color(255, 192, 124, 0), 16);
        }
    }

    /** 牌楼后巷：条石台基 + 装卸台 + 仓棚 + 候检门。全部手绘，不复用通用砖块与掩体贴图。 */
    private drawArchwayAlley(
        draw: DrawNode.Type,
        glow: DrawNode.Type,
        p: Play,
        cam: CameraDirector,
        time: number,
    ): void {
        const tiers: AlleyTier[] = [];
        let dMin = LANE_DEPTH.upper - 12;
        let dMax = LANE_DEPTH.upper + 12;
        let i = 0;
        for (i = 0; i < p.room.solids.length; i++) {
            const s = p.room.solids[i];
            if (s.id !== "s3_entry_platform" && s.id !== "s3_dock") {
                continue;
            }
            if (s.depth !== undefined) {
                dMin = s.depth.min;
                dMax = s.depth.max;
            }
            tiers.push({ x0: s.x, x1: s.x + s.w, level: s.h, timber: s.id === "s3_dock" });
        }
        for (i = 0; i < p.room.stairs.length; i++) {
            const st = p.room.stairs[i];
            const n = Math.max(1, st.steps + 1);
            const stepW = (st.x1 - st.x0) / n;
            let k = 0;
            for (k = 0; k < n; k++) {
                const level = n <= 1 ? st.y1 : st.y0 + (st.y1 - st.y0) * k / (n - 1);
                tiers.push({ x0: st.x0 + stepW * k, x1: st.x0 + stepW * (k + 1), level, timber: false });
            }
        }
        if (tiers.length === 0) {
            return;
        }
        tiers.sort((a, b) => a.x0 - b.x0);
        this.drawAlleyWharf(draw, cam, tiers, dMin, dMax);
        this.drawAlleyCanopy(draw, cam, tiers, dMin, dMax);
        this.drawAlleyYardWall(draw, glow, cam, p, time);
        this.drawAlleyGate(draw, glow, p, cam, time);
        this.drawAlleyDressing(draw, glow, cam, p);
    }

    /** 条石台基：连续石砌立面（按台阶轮廓裁顶）+ 透视踏面 + 墙脚潮痕。 */
    private drawAlleyWharf(
        draw: DrawNode.Type,
        cam: CameraDirector,
        tiers: AlleyTier[],
        dMin: number,
        dMax: number,
    ): void {
        const footY = cam.sy(0, dMin);
        const leftPx = cam.sx(tiers[0].x0);
        const rightPx = cam.sx(tiers[tiers.length - 1].x1);
        const shoeY = cam.sy(0, dMin - 18);
        if (footY - shoeY > 1) {
            fillVGradRect(draw, leftPx, shoeY, rightPx - leftPx, footY - shoeY,
                Color(6, 8, 13, 0), Color(6, 8, 13, 168));
        }

        let topLevel = 0;
        let i = 0;
        for (i = 0; i < tiers.length; i++) {
            topLevel = Math.max(topLevel, tiers[i].level);
        }
        const faceTop = cam.sy(topLevel, dMin);
        const courseH = Math.max(6, cam.len(8.5));
        const rows = Math.max(1, Math.ceil((faceTop - footY) / courseH) + 1);
        const endX = tiers[tiers.length - 1].x1;
        const tones = [0.74, 0.82, 0.89, 0.96, 1.03, 1.1];
        let row = 0;
        for (row = 0; row < rows; row++) {
            const yb = footY + row * courseH;
            const yt = yb + courseH;
            if (yb > faceTop + 1) {
                break;
            }
            // 每层整体冷暖略有差，避免整面一个色
            const rowShade = 0.94 + hash01(row * 12.3) * 0.12;
            let bx = tiers[0].x0 - 12 - (row % 2) * 15;
            let guard = 0;
            while (bx < endX && guard < 110) {
                guard++;
                const bw = 18 + hash01(row * 31.7 + bx * 0.21) * 22;
                const bLeft = bx;
                bx = bLeft + bw;
                const tone = tones[Math.floor(hash01(row * 5.9 + bLeft * 0.13) * tones.length) % tones.length] * rowShade;
                const warm = hash01(row * 2.1 + bLeft * 0.37) > 0.8 ? 9 : 0;
                const base = ALLEY_STONE.block;
                const cr = Math.min(255, Math.round(base.r * tone) + warm);
                const cg = Math.min(255, Math.round(base.g * tone) + warm);
                const cb = Math.min(255, Math.round(base.b * tone) + Math.round(warm * 0.6));
                let t = 0;
                for (t = 0; t < tiers.length; t++) {
                    const tier = tiers[t];
                    const cx0 = Math.max(bLeft, tier.x0);
                    const cx1 = Math.min(bx, tier.x1);
                    if (cx1 - cx0 < 0.8) {
                        continue;
                    }
                    const tierTop = cam.sy(tier.level, dMin);
                    if (tierTop <= yb + 0.6) {
                        continue;
                    }
                    const px0 = cam.sx(cx0);
                    const px1 = cam.sx(cx1);
                    if (px1 < -4 || px0 > cam.viewW + 4) {
                        continue;
                    }
                    const top = Math.min(yt, tierTop);
                    draw.drawRect(Rect(px0, yb, px1 - px0, top - yb), Color(cr, cg, cb, 255));
                    // 灰缝很淡：靠面差与凿痕出形，不靠黑边勾砖
                    if (hash01(row * 7.3 + bLeft * 0.61) > 0.16) {
                        draw.drawSegment(Vec2(px0, yb + 0.5), Vec2(px1, yb + 0.5), 0.6, Color(50, 55, 64, 110));
                    }
                    if (hash01(row * 9.1 + bLeft * 0.5) > 0.3) {
                        draw.drawSegment(Vec2(px0 + 0.5, yb + 1.5), Vec2(px0 + 0.5, top - 1.5), 0.6,
                            Color(50, 55, 64, 100));
                    }
                    if (top - yb > 4) {
                        draw.drawSegment(Vec2(px0 + 0.8, top - 1), Vec2(px1 - 0.8, top - 1), 0.6,
                            Color(122, 128, 136, 85));
                    }
                    if (top - yb > 7 && hash01(row * 3.3 + bLeft * 1.9) > 0.45) {
                        const gy = yb + (top - yb) * (0.34 + hash01(bLeft * 2.2) * 0.42);
                        draw.drawSegment(Vec2(px0 + 1.6, gy), Vec2(px1 - 2, gy), 0.5, Color(40, 45, 54, 80));
                    }
                }
            }
        }

        // 大块深浅补丁：像历年修补与湿痕，打散整面网格感
        for (i = 0; i < tiers.length; i++) {
            const tier = tiers[i];
            if (tier.level <= 0.5) {
                continue;
            }
            const px0 = cam.sx(tier.x0);
            const px1 = cam.sx(tier.x1);
            const tierTop = cam.sy(tier.level, dMin);
            const spanH = tierTop - footY;
            if (spanH < 10 || px1 - px0 < 14) {
                continue;
            }
            const count = Math.max(1, Math.min(4, Math.round((px1 - px0) / Math.max(8, cam.len(64)))));
            let q = 0;
            for (q = 0; q < count; q++) {
                const pw = Math.min(px1 - px0, cam.len(14 + hash01(i * 3.1 + q * 5.7) * 28));
                const ph = Math.min(spanH, cam.len(9 + hash01(i * 7.3 + q * 2.1) * 26));
                const patchX = px0 + (px1 - px0 - pw) * hash01(i * 1.7 + q * 9.1);
                const patchY = footY + (spanH - ph) * hash01(i * 4.9 + q * 3.3);
                if (hash01(i * 8.1 + q * 6.5) > 0.45) {
                    draw.drawRect(Rect(patchX, patchY, pw, ph), Color(30, 34, 42, 26));
                } else {
                    draw.drawRect(Rect(patchX, patchY, pw, ph), Color(132, 136, 140, 20));
                }
            }
        }

        // 墙脚潮气：一层很淡的暗压 + 几处苔斑，不做整条绿带
        fillVGradRect(draw, leftPx, footY, rightPx - leftPx, Math.max(2, cam.len(15)),
            Color(12, 16, 20, 92), Color(12, 16, 20, 0));
        for (i = 0; i < tiers.length; i++) {
            const tier = tiers[i];
            if (tier.level <= 0.5) {
                continue;
            }
            const px0 = cam.sx(tier.x0);
            const px1 = cam.sx(tier.x1);
            draw.drawSegment(Vec2(px0, footY + 1), Vec2(px1, footY + 1), 1.2, Color(18, 22, 22, 170));
            const patches = Math.max(1, Math.round((px1 - px0) / Math.max(8, cam.len(28))));
            let m = 0;
            for (m = 0; m < patches; m++) {
                if (hash01(tier.x0 * 0.9 + m * 3.7) < 0.34) {
                    continue;
                }
                const mx = px0 + (px1 - px0) * hash01(tier.x0 * 0.3 + m * 5.3);
                const mw = cam.len(4 + hash01(m * 2.3) * 9);
                const mh = cam.len(1.6 + hash01(m * 5.1) * 3.2);
                draw.drawEllipse(Vec2(mx, footY + 2 + mh * 0.5), mw, mh, Color(58, 72, 56, 120));
            }
        }

        // 透视踏面（石面 / 装卸台木板面）
        for (i = 0; i < tiers.length; i++) {
            const tier = tiers[i];
            if (tier.level <= 0.5) {
                continue;
            }
            const yF = cam.sy(tier.level, dMin);
            const yB = cam.sy(tier.level, dMax);
            const capH = yB - yF;
            if (capH <= 1) {
                continue;
            }
            const px0 = cam.sx(tier.x0);
            const px1 = cam.sx(tier.x1);
            if (px1 < -4 || px0 > cam.viewW + 4) {
                continue;
            }
            if (tier.timber) {
                fillVGradRect(draw, px0, yF, px1 - px0, capH,
                    Color(64, 48, 36, 255), Color(44, 33, 25, 255));
                let k = 1;
                for (k = 1; k < 3; k++) {
                    const y = yF + capH * k / 3;
                    draw.drawSegment(Vec2(px0, y), Vec2(px1, y), 1, Color(28, 21, 16, 190));
                }
                let px = px0 + cam.len(9);
                while (px < px1 - 2) {
                    draw.drawSegment(Vec2(px, yF + 1), Vec2(px, yB - 1), 0.7, Color(30, 22, 16, 160));
                    px += cam.len(13 + hash01(px) * 6);
                }
                // 前沿挡木
                draw.drawRect(Rect(px0, yF - cam.len(5), px1 - px0, cam.len(5)), Color(38, 28, 21, 255));
                draw.drawSegment(Vec2(px0, yF - cam.len(5)), Vec2(px1, yF - cam.len(5)), 1, Color(96, 76, 54, 225));
            } else {
                // 踏步前缘的投影：给每一级压出踢面转折
                draw.drawRect(Rect(px0, yF - cam.len(3), px1 - px0, cam.len(3)), Color(18, 22, 28, 95));
                fillVGradRect(draw, px0, yF, px1 - px0, capH,
                    Color(104, 110, 118, 255), Color(82, 88, 96, 255));
                draw.drawSegment(Vec2(px0, yB + 0.5), Vec2(px1, yB + 0.5), 1.2, Color(30, 34, 42, 225));
                let k = 1;
                for (k = 1; k <= 2; k++) {
                    const y = yF + capH * k / 3;
                    draw.drawSegment(Vec2(px0, y), Vec2(px1, y), 0.9, Color(58, 63, 72, 170));
                    let px = px0 + cam.len(11 + (k % 2) * 13);
                    while (px < px1 - 2) {
                        draw.drawSegment(Vec2(px, y - (k === 1 ? 0 : capH / 3)), Vec2(px, y), 0.7,
                            Color(58, 63, 72, 150));
                        px += cam.len(20 + hash01(px + k) * 9);
                    }
                }
                // 踏步前沿见光
                draw.drawRect(Rect(px0, yF, px1 - px0, Math.min(capH, cam.len(2))), Color(120, 127, 135, 255));
            }
            // 逐级踢面暗线，台阶轮廓才立得住
            draw.drawSegment(Vec2(px0, yF - 0.8), Vec2(px1, yF - 0.8), 1.2, Color(22, 26, 33, 200));
            draw.drawSegment(Vec2(px0, yF + 0.4), Vec2(px1, yF + 0.4), 1.2, ALLEY_STONE.lit);
        }
    }

    /** 装卸台上的仓棚：两根旧木柱、横梁、滑轮与瓦檐。 */
    private drawAlleyCanopy(
        draw: DrawNode.Type,
        cam: CameraDirector,
        tiers: AlleyTier[],
        dMin: number,
        dMax: number,
    ): void {
        let dock: AlleyTier | undefined;
        let i = 0;
        for (i = 0; i < tiers.length; i++) {
            if (tiers[i].timber) {
                dock = tiers[i];
            }
        }
        if (dock === undefined || dock.level <= 1) {
            return;
        }
        const baseY = dock.level;
        const depth = dMax - 4;
        const beamY = baseY + 82;
        const px0 = cam.sx(dock.x0);
        const px1 = cam.sx(dock.x1);
        if (px1 < -80 || px0 > cam.viewW + 80) {
            return;
        }
        // 柱：石柱础 + 收分木柱 + 梁托
        const postW = Math.max(4, cam.len(10));
        const posts = [dock.x0 + 16, dock.x1 - 16];
        let p = 0;
        for (p = 0; p < posts.length; p++) {
            const cx = cam.sx(posts[p]);
            const foot = cam.sy(baseY, depth);
            const head = cam.sy(beamY, depth);
            draw.drawRect(Rect(cx - postW * 0.9, foot, postW * 1.8, cam.len(6)), Color(74, 80, 88, 255));
            draw.drawSegment(Vec2(cx - postW * 0.9, foot + cam.len(6)), Vec2(cx + postW * 0.9, foot + cam.len(6)), 1,
                Color(32, 36, 43, 210));
            fillVGradRect(draw, cx - postW * 0.5, foot + cam.len(5), postW, head - foot - cam.len(5),
                Color(36, 28, 22, 255), Color(76, 58, 43, 255));
            draw.drawSegment(Vec2(cx - postW * 0.5, foot), Vec2(cx - postW * 0.5, head), 0.9, Color(22, 17, 13, 215));
            draw.drawSegment(Vec2(cx + postW * 0.5, foot), Vec2(cx + postW * 0.5, head), 0.9, Color(94, 73, 53, 190));
            draw.drawSegment(Vec2(cx - postW * 0.1, foot + cam.len(10)), Vec2(cx - postW * 0.1, head - cam.len(8)), 0.6,
                Color(28, 21, 16, 120));
            draw.drawRect(Rect(cx - postW * 1.3, head - cam.len(3), postW * 2.6, cam.len(3)), Color(52, 40, 30, 255));
            // 短斜撑，收在柱子上段
            const braceY = cam.sy(baseY + 62, depth);
            const side = p === 0 ? -1 : 1;
            draw.drawSegment(Vec2(cx, braceY), Vec2(cx + side * cam.len(18), cam.sy(beamY - 3, depth)), 2.4,
                Color(48, 36, 28, 255));
        }
        // 横梁
        const beamBottom = cam.sy(beamY, depth);
        const beamTop = cam.sy(beamY + 8, depth);
        const beamX0 = px0 + cam.len(2);
        const beamX1 = px1 - cam.len(2);
        draw.drawRect(Rect(beamX0, beamBottom, beamX1 - beamX0, beamTop - beamBottom), Color(44, 34, 26, 255));
        draw.drawSegment(Vec2(beamX0, beamTop), Vec2(beamX1, beamTop), 1.2, Color(112, 92, 66, 235));
        draw.drawSegment(Vec2(beamX0, beamBottom + 0.5), Vec2(beamX1, beamBottom + 0.5), 1, Color(20, 15, 12, 200));
        // 滑轮与吊绳
        const pulleyX = cam.sx((dock.x0 + dock.x1) * 0.5);
        draw.drawRect(Rect(pulleyX - cam.len(5), beamBottom - cam.len(8), cam.len(10), cam.len(7)), Color(34, 28, 22, 255));
        draw.drawEllipse(Vec2(pulleyX, beamBottom - cam.len(4)), cam.len(3.4), cam.len(3.4), Color(88, 73, 54, 255));
        const ropeTop = beamBottom - cam.len(6);
        const ropeBottom = cam.sy(baseY + 30, depth);
        draw.drawSegment(Vec2(pulleyX, ropeTop), Vec2(pulleyX, ropeBottom), 1.2, Color(140, 116, 82, 225));
        draw.drawEllipse(Vec2(pulleyX, ropeBottom), cam.len(3), cam.len(5), Color(118, 98, 70, 235));

        // 瓦檐：檐口在前、屋脊在后；瓦垄按列排，檐头压瓦当
        const eaveY = cam.sy(beamY + 9, dMin + 2);
        const ridgeY = cam.sy(beamY + 23, dMax + 8);
        const over = cam.len(13);
        const ex0 = px0 - over;
        const ex1 = px1 + over;
        const rx0 = px0 + cam.len(6);
        const rx1 = px1 - cam.len(6);
        const cols = Math.max(6, Math.min(46, Math.round((ex1 - ex0) / Math.max(6, cam.len(7)))));
        let m = 0;
        for (m = 0; m < cols; m++) {
            const f0 = m / cols;
            const f1 = (m + 1) / cols;
            const shade = m % 2 === 0 ? 1.13 : 0.8;
            draw.drawPolygon([
                Vec2(ex0 + (ex1 - ex0) * f0, eaveY),
                Vec2(ex0 + (ex1 - ex0) * f1, eaveY),
                Vec2(rx0 + (rx1 - rx0) * f1, ridgeY),
                Vec2(rx0 + (rx1 - rx0) * f0, ridgeY),
            ], Color(Math.round(46 * shade), Math.round(52 * shade), Math.round(63 * shade), 255));
        }
        for (m = 1; m < 4; m++) {
            const f = m / 4;
            draw.drawSegment(
                Vec2(ex0 + (rx0 - ex0) * f, eaveY + (ridgeY - eaveY) * f),
                Vec2(ex1 + (rx1 - ex1) * f, eaveY + (ridgeY - eaveY) * f),
                0.7, Color(26, 31, 39, 185));
        }
        // 封檐板
        draw.drawRect(Rect(ex0, eaveY - cam.len(4), ex1 - ex0, cam.len(4)), Color(48, 36, 27, 255));
        draw.drawSegment(Vec2(ex0, eaveY - cam.len(4)), Vec2(ex1, eaveY - cam.len(4)), 1, Color(104, 84, 60, 210));
        draw.drawSegment(Vec2(ex0, eaveY), Vec2(ex1, eaveY), 1.2, Color(96, 104, 116, 210));
        // 檐头瓦当
        for (m = 0; m <= cols; m += 2) {
            const f = m / cols;
            const wx = ex0 + (ex1 - ex0) * f;
            draw.drawEllipse(Vec2(wx, eaveY - cam.len(1.1)), cam.len(2.1), cam.len(1.9), Color(72, 80, 91, 255));
            draw.drawEllipse(Vec2(wx, eaveY - cam.len(1.4)), cam.len(1.0), cam.len(0.9), Color(36, 42, 52, 255));
        }
        // 屋脊压顶
        draw.drawRect(Rect(rx0 - cam.len(2), ridgeY - cam.len(1), rx1 - rx0 + cam.len(4), cam.len(5)),
            Color(34, 39, 48, 255));
        draw.drawSegment(Vec2(rx0 - cam.len(2), ridgeY + cam.len(4)), Vec2(rx1 + cam.len(2), ridgeY + cam.len(4)), 1.4,
            Color(102, 110, 122, 225));
    }

    /** 巷里的院墙：夯土墙身、石裙、瓦顶，沿巷一路接进候检门左柱。 */
    private drawAlleyYardWall(
        draw: DrawNode.Type,
        glow: DrawNode.Type,
        cam: CameraDirector,
        p: Play,
        time: number,
    ): void {
        let gateLeft: SolidSpec | undefined;
        let dock: SolidSpec | undefined;
        let i = 0;
        for (i = 0; i < p.room.solids.length; i++) {
            const s = p.room.solids[i];
            if (s.id === "s3_gate_left") {
                gateLeft = s;
            } else if (s.id === "s3_dock") {
                dock = s;
            }
        }
        if (gateLeft === undefined) {
            return;
        }
        const depth = LANE_DEPTH.upper + 10;
        const x1 = gateLeft.x - 6;
        const x0 = (dock !== undefined ? dock.x + dock.w : gateLeft.x - 520) + 48;
        if (x1 - x0 < 140) {
            return;
        }
        const base = cam.sy(0, depth);
        const wallH = 86;
        const top = cam.sy(wallH, depth);
        const px0 = cam.sx(x0);
        const px1 = cam.sx(x1);
        if (px1 < -40 || px0 > cam.viewW + 40) {
            return;
        }
        // 夯土墙身：偏暖的土黄灰，按夯实层压暗
        fillVGradRect(draw, px0, base, px1 - px0, top - base,
            Color(58, 54, 47, 255), Color(92, 86, 74, 255));
        const bandH = Math.max(3, cam.len(7));
        let band = 0;
        while (base + bandH * band < top) {
            const y = base + bandH * band;
            draw.drawSegment(Vec2(px0, y), Vec2(px1, y), 0.8, Color(42, 38, 33, 70));
            if (band % 2 === 0) {
                draw.drawSegment(Vec2(px0, y + 1), Vec2(px1, y + 1), 0.7, Color(106, 99, 86, 42));
            }
            band++;
        }
        // 石砌墙裙
        const plinthH = cam.len(18);
        draw.drawRect(Rect(px0, base, px1 - px0, plinthH), Color(66, 70, 76, 255));
        let x = px0 + cam.len(7);
        while (x < px1 - 3) {
            draw.drawSegment(Vec2(x, base), Vec2(x, base + plinthH), 0.6, Color(38, 42, 49, 160));
            x += cam.len(14 + hash01(x) * 9);
        }
        draw.drawSegment(Vec2(px0, base + plinthH), Vec2(px1, base + plinthH), 1, Color(96, 100, 106, 150));
        // 雨痕与墙皮脱落
        let s = 0;
        for (s = 0; s < 11; s++) {
            const wx = px0 + (px1 - px0) * hash01(s * 7.7 + 3);
            const hh = cam.len(16 + hash01(s * 3.1) * 32);
            draw.drawSegment(Vec2(wx, top - 3), Vec2(wx + cam.len(1.6), top - 3 - hh), 1.4, Color(38, 33, 27, 60));
            if (s % 3 === 0) {
                draw.drawRect(Rect(wx - cam.len(3), top - hh - cam.len(6), cam.len(7), cam.len(5)),
                    Color(98, 90, 76, 90));
            }
        }
        // 大大小小的补墙灰皮与脱落土色，打散整面土墙
        const wallHpx = top - base;
        let patch = 0;
        const patchCount = Math.max(4, Math.round((px1 - px0) / Math.max(10, cam.len(90))));
        for (patch = 0; patch < patchCount; patch++) {
            const cx = px0 + (px1 - px0) * hash01(patch * 5.3 + 1.7);
            const pw = cam.len(20 + hash01(patch * 2.9) * 46);
            const ph = cam.len(12 + hash01(patch * 7.1) * 26);
            const cy = base - wallHpx * (0.16 + hash01(patch * 3.7) * 0.62);
            const jitter = cam.len(3);
            const light = hash01(patch * 6.1) > 0.45;
            draw.drawPolygon([
                Vec2(cx - pw * 0.5 + jitter * hash01(patch + 1), cy - ph * 0.5),
                Vec2(cx + pw * 0.5, cy - ph * 0.5 + jitter * hash01(patch + 2)),
                Vec2(cx + pw * 0.5 - jitter * hash01(patch + 3), cy + ph * 0.5),
                Vec2(cx - pw * 0.5, cy + ph * 0.5 - jitter * hash01(patch + 4)),
            ], light ? Color(116, 108, 94, 96) : Color(50, 45, 37, 92));
        }
        // 墙上的壁柱：把长墙分成段落
        let pilaster = x0 + 110;
        while (pilaster < x1 - 100) {
            const px = cam.sx(pilaster);
            draw.drawRect(Rect(px - cam.len(7), base, cam.len(14), top - base), Color(52, 48, 42, 255));
            draw.drawSegment(Vec2(px - cam.len(7), base), Vec2(px - cam.len(7), top), 1, Color(34, 31, 27, 190));
            draw.drawSegment(Vec2(px + cam.len(7), base), Vec2(px + cam.len(7), top), 1, Color(104, 97, 84, 120));
            draw.drawRect(Rect(px - cam.len(9), top - cam.len(3), cam.len(18), cam.len(4)), Color(48, 44, 39, 255));
            pilaster += 176;
        }
        // 墙脚苔痕
        let mossX2 = px0 + cam.len(6);
        while (mossX2 < px1 - cam.len(4)) {
            if (hash01(mossX2 * 0.7) > 0.42) {
                draw.drawEllipse(Vec2(mossX2, base + cam.len(1.2)), cam.len(6 + hash01(mossX2) * 8), cam.len(2.2),
                    Color(56, 66, 54, 118));
            }
            mossX2 += cam.len(13 + hash01(mossX2 * 1.9) * 14);
        }
        // 瓦帽：檐口一道瓦当 + 檐下压影，让墙头不是一个平面
        const capX0 = px0 - cam.len(9);
        const capX1 = px1 + cam.len(9);
        const capH = cam.len(9);
        draw.drawRect(Rect(capX0, top, capX1 - capX0, capH), Color(38, 44, 54, 255));
        let t = capX0 + cam.len(3);
        while (t < capX1) {
            draw.drawSegment(Vec2(t, top), Vec2(t, top + capH), 0.6, Color(22, 26, 33, 165));
            if (hash01(t * 0.37) > 0.3) {
                draw.drawSegment(Vec2(t + cam.len(1.4), top + cam.len(1)), Vec2(t + cam.len(1.4), top + capH - cam.len(1)),
                    0.7, Color(74, 84, 96, 105));
            }
            t += cam.len(6.5);
        }
        // 檐头瓦当
        t = capX0 + cam.len(2);
        while (t < capX1) {
            draw.drawEllipse(Vec2(t, top + capH * 0.62), cam.len(2.1), cam.len(1.9), Color(74, 82, 94, 255));
            draw.drawEllipse(Vec2(t, top + capH * 0.62), cam.len(1), cam.len(0.9), Color(32, 38, 47, 255));
            t += cam.len(8);
        }
        draw.drawSegment(Vec2(capX0, top + capH), Vec2(capX1, top + capH), 1.4, Color(110, 118, 130, 225));
        draw.drawSegment(Vec2(capX0, top - 0.4), Vec2(capX1, top - 0.4), 1.2, Color(16, 19, 24, 210));
        fillVGradRect(draw, capX0, top + capH, capX1 - capX0, cam.len(9),
            Color(10, 12, 16, 88), Color(10, 12, 16, 0));
        // 墙头收端：左右端垛 + 瓦帽，避免墙面直切在空中
        draw.drawRect(Rect(px0 - cam.len(13), base, cam.len(14), top - base + cam.len(6)),
            Color(62, 56, 47, 255));
        draw.drawSegment(Vec2(px0 - cam.len(13), base), Vec2(px0 - cam.len(13), top + cam.len(6)), 1.1,
            Color(36, 32, 26, 190));
        draw.drawSegment(Vec2(px0, base), Vec2(px0, top + cam.len(6)), 1, Color(94, 86, 72, 120));
        draw.drawRect(Rect(px0 - cam.len(17), top + cam.len(5), cam.len(20), cam.len(6)),
            Color(36, 42, 51, 255));
        draw.drawSegment(Vec2(px0 - cam.len(17), top + cam.len(11)), Vec2(px0 + cam.len(3), top + cam.len(11)), 1.3,
            Color(106, 114, 126, 215));
        draw.drawSegment(Vec2(px0 - cam.len(17), top + cam.len(5)), Vec2(px0 - cam.len(17), top + cam.len(11)), 1,
            Color(26, 30, 37, 200));
        draw.drawRect(Rect(px1 - cam.len(2), base, cam.len(12), top - base + cam.len(6)),
            Color(66, 60, 50, 255));
        draw.drawSegment(Vec2(px1 - cam.len(2), base), Vec2(px1 - cam.len(2), top + cam.len(6)), 1,
            Color(38, 34, 28, 170));
        draw.drawRect(Rect(px1 + cam.len(6), base, cam.len(4), top - base + cam.len(6)),
            Color(46, 41, 34, 255));
        draw.drawRect(Rect(px1 - cam.len(6), top + cam.len(5), cam.len(20), cam.len(6)),
            Color(36, 42, 51, 255));
        draw.drawSegment(Vec2(px1 - cam.len(6), top + cam.len(11)), Vec2(px1 + cam.len(14), top + cam.len(11)), 1.3,
            Color(106, 114, 126, 215));
        draw.drawSegment(Vec2(px1 + cam.len(14), top + cam.len(11)), Vec2(px1 + cam.len(14), top + cam.len(5)), 1,
            Color(26, 30, 37, 200));
        // 侧门：门洞、门框、门板与门槛石
        const doorL = cam.sx(x0 + 158);
        const doorR = cam.sx(x0 + 222);
        const sill = base;
        const head = cam.sy(58, depth);
        draw.drawRect(Rect(doorL - cam.len(5), sill - cam.len(1), doorR - doorL + cam.len(10), head - sill + cam.len(12)),
            Color(30, 25, 21, 255));
        fillVGradRect(draw, doorL, sill, doorR - doorL, head - sill,
            Color(42, 32, 24, 255), Color(58, 45, 33, 255));
        let dl = 1;
        for (dl = 1; dl < 4; dl++) {
            const dx = doorL + (doorR - doorL) * dl / 4;
            draw.drawSegment(Vec2(dx, sill + 1), Vec2(dx, head - 1), 0.8, Color(30, 23, 18, 150));
        }
        draw.drawSegment(Vec2((doorL + doorR) * 0.5, sill), Vec2((doorL + doorR) * 0.5, head), 1.4,
            Color(22, 17, 14, 210));
        draw.drawRect(Rect((doorL + doorR) * 0.5 - cam.len(14), head - cam.len(3), cam.len(28), cam.len(3)),
            Color(62, 48, 35, 255));
        draw.drawEllipse(Vec2(doorL + (doorR - doorL) * 0.28, sill + (head - sill) * 0.48), cam.len(1.6), cam.len(1.6),
            Color(146, 118, 78, 235));
        draw.drawEllipse(Vec2(doorL + (doorR - doorL) * 0.72, sill + (head - sill) * 0.48), cam.len(1.6), cam.len(1.6),
            Color(146, 118, 78, 235));
        draw.drawRect(Rect(doorL - cam.len(3), sill - cam.len(3), doorR - doorL + cam.len(6), cam.len(3)),
            Color(84, 88, 94, 255));
        // 门头小雨搭
        const eaveX0 = doorL - cam.len(9);
        const eaveX1 = doorR + cam.len(9);
        const eaveY = head + cam.len(8);
        draw.drawRect(Rect(eaveX0, eaveY, eaveX1 - eaveX0, cam.len(4)), Color(38, 44, 53, 255));
        let r = eaveX0 + cam.len(3);
        while (r < eaveX1) {
            draw.drawSegment(Vec2(r, eaveY), Vec2(r, eaveY + cam.len(4)), 0.6, Color(22, 26, 33, 150));
            r += cam.len(7);
        }
        draw.drawSegment(Vec2(eaveX0, eaveY + cam.len(4)), Vec2(eaveX1, eaveY + cam.len(4)), 1.2,
            Color(104, 112, 124, 210));
        draw.drawRect(Rect(eaveX0 + cam.len(2), eaveY - cam.len(3), eaveX1 - eaveX0 - cam.len(4), cam.len(3)),
            Color(50, 39, 29, 255));
        // 门边靠墙的扫帚
        const broomX = cam.sx(x0 + 146);
        draw.drawSegment(Vec2(broomX, base), Vec2(broomX + cam.len(4), base + cam.len(30)), 1.3,
            Color(96, 74, 48, 240));
        draw.drawSegment(Vec2(broomX + cam.len(1), base + cam.len(6)), Vec2(broomX + cam.len(9), base + cam.len(2)), 1.1,
            Color(116, 92, 58, 220));
        // 门侧的陶罐与挑臂夜灯
        const jarX = cam.sx(x0 + 238);
        draw.drawEllipse(Vec2(jarX, base + cam.len(5)), cam.len(4.6), cam.len(6), Color(52, 48, 44, 255));
        draw.drawEllipse(Vec2(jarX, base + cam.len(11)), cam.len(2.2), cam.len(1.2), Color(26, 24, 22, 255));
        const lx = cam.sx(x0 + 246);
        const armY = cam.sy(64, depth);
        const ly = cam.sy(54, depth);
        // 挑臂与吊杆
        draw.drawSegment(Vec2(lx - cam.len(14), armY), Vec2(lx, armY), 1.5, Color(52, 40, 30, 255));
        draw.drawSegment(Vec2(lx - cam.len(14), armY), Vec2(lx - cam.len(14), armY + cam.len(7)), 1.1,
            Color(56, 43, 32, 235));
        draw.drawSegment(Vec2(lx, armY), Vec2(lx, ly + cam.len(8)), 1, Color(48, 38, 28, 255));
        const flick = 0.84 + 0.16 * Math.sin(time * 2.1 + 0.7);
        fillRadialGlow(glow, lx, ly, cam.len(21) * flick, cam.len(21) * flick,
            Color(255, 202, 138, 44), Color(255, 180, 96, 0), 10);
        // 小风灯：铁罩 + 灯纸
        draw.drawPolygon([
            Vec2(lx - cam.len(6), ly + cam.len(7)), Vec2(lx + cam.len(6), ly + cam.len(7)),
            Vec2(lx + cam.len(4), ly + cam.len(10)), Vec2(lx - cam.len(4), ly + cam.len(10)),
        ], Color(44, 36, 29, 255));
        draw.drawRect(Rect(lx - cam.len(5), ly - cam.len(2), cam.len(10), cam.len(9)), Color(226, 178, 114, 235));
        draw.drawRect(Rect(lx - cam.len(3), ly + cam.len(2), cam.len(6), cam.len(4)), Color(255, 228, 174, 245));
        draw.drawSegment(Vec2(lx - cam.len(5), ly - cam.len(2)), Vec2(lx + cam.len(5), ly - cam.len(2)), 1,
            Color(142, 102, 64, 225));
        draw.drawSegment(Vec2(lx - cam.len(5), ly - cam.len(2)), Vec2(lx - cam.len(5), ly + cam.len(6)), 1,
            Color(142, 102, 64, 205));
        draw.drawSegment(Vec2(lx + cam.len(5), ly - cam.len(2)), Vec2(lx + cam.len(5), ly + cam.len(6)), 1,
            Color(142, 102, 64, 205));

        // 靠墙披檐：两柱托一段瓦棚，棚下堆柴与竹筐
        const shedA = x0 + 276;
        const shedB = x0 + 396;
        const shedX0 = cam.sx(shedA);
        const shedX1 = cam.sx(shedB);
        const shedEave = cam.sy(60, depth - 14);
        const shedAttach = cam.sy(80, depth);
        const shedL = cam.sx(shedA - 14);
        const shedR = cam.sx(shedB + 14);
        const shedBL = cam.sx(shedA + 5);
        const shedBR = cam.sx(shedB - 5);
        const postW = Math.max(3, cam.len(7));
        for (const postX of [shedA + 1, shedB - 1]) {
            const cx = cam.sx(postX);
            fillVGradRect(draw, cx - postW * 0.5, base, postW, shedEave - base,
                Color(38, 30, 23, 255), Color(78, 60, 44, 255));
            draw.drawSegment(Vec2(cx - postW * 0.5, base), Vec2(cx - postW * 0.5, shedEave), 0.8,
                Color(24, 18, 14, 215));
            draw.drawSegment(Vec2(cx + postW * 0.5, base), Vec2(cx + postW * 0.5, shedEave), 0.8,
                Color(92, 72, 52, 180));
        }
        // 单坡瓦棚：檐口朝外低、贴墙一侧高，按瓦垄分块
        const shedCols = Math.max(6, Math.min(30, Math.round((shedR - shedL) / Math.max(5, cam.len(7)))));
        let sc = 0;
        for (sc = 0; sc < shedCols; sc++) {
            const f0 = sc / shedCols;
            const f1 = (sc + 1) / shedCols;
            const shade = sc % 2 === 0 ? 1.14 : 0.82;
            draw.drawPolygon([
                Vec2(shedL + (shedR - shedL) * f0, shedEave),
                Vec2(shedL + (shedR - shedL) * f1, shedEave),
                Vec2(shedBL + (shedBR - shedBL) * f1, shedAttach),
                Vec2(shedBL + (shedBR - shedBL) * f0, shedAttach),
            ], Color(Math.round(44 * shade), Math.round(50 * shade), Math.round(61 * shade), 255));
        }
        // 檐口封板与瓦当
        draw.drawRect(Rect(shedL, shedEave - cam.len(3.4), shedR - shedL, cam.len(3.4)), Color(50, 38, 28, 255));
        draw.drawSegment(Vec2(shedL, shedEave), Vec2(shedR, shedEave), 1.2, Color(104, 112, 124, 210));
        draw.drawSegment(Vec2(shedL, shedEave - cam.len(3.4)), Vec2(shedR, shedEave - cam.len(3.4)), 0.9,
            Color(26, 20, 16, 200));
        let tile = shedL + cam.len(2);
        while (tile < shedR) {
            draw.drawEllipse(Vec2(tile, shedEave - cam.len(0.8)), cam.len(1.7), cam.len(1.4), Color(74, 82, 93, 255));
            tile += cam.len(7);
        }
        draw.drawSegment(Vec2(shedBL, shedAttach), Vec2(shedBR, shedAttach), 1.1, Color(24, 27, 33, 210));
        // 柴堆：端面朝外的干柴堆
        let logRow = 0;
        for (logRow = 0; logRow < 4; logRow++) {
            const logY = base + cam.len(4.2) + cam.len(6.4) * logRow;
            const count = 10 - logRow;
            const span = (shedX1 - shedX0) - cam.len(24);
            let n = 0;
            for (n = 0; n < count; n++) {
                const f = count <= 1 ? 0.5 : n / (count - 1);
                const cx = shedX0 + cam.len(12) + span * f + (logRow % 2) * cam.len(2);
                draw.drawEllipse(Vec2(cx, logY), cam.len(4.2), cam.len(4.0), Color(96, 75, 50, 255));
                draw.drawEllipse(Vec2(cx, logY), cam.len(2.9), cam.len(2.8), Color(74, 56, 38, 255));
                draw.drawEllipse(Vec2(cx, logY), cam.len(1.5), cam.len(1.5), Color(48, 36, 26, 255));
                draw.drawEllipse(Vec2(cx + cam.len(0.9), logY + cam.len(0.9)), cam.len(0.6), cam.len(0.6),
                    Color(128, 104, 74, 190));
            }
        }
        // 竹筐
        const basketX = cam.sx(x0 + 262);
        draw.drawEllipse(Vec2(basketX, base + cam.len(4)), cam.len(7), cam.len(7), Color(126, 104, 66, 255));
        draw.drawEllipse(Vec2(basketX, base + cam.len(9.5)), cam.len(5), cam.len(2), Color(58, 46, 30, 255));
        draw.drawSegment(Vec2(basketX - cam.len(6), base + cam.len(5.6)), Vec2(basketX + cam.len(6), base + cam.len(5.6)),
            0.8, Color(92, 74, 46, 200));

        // 壁龛：墙上的小神位
        const nicheX = cam.sx(x0 + 446);
        const nicheW = cam.len(18);
        draw.drawRect(Rect(nicheX - nicheW * 0.5, cam.sy(30, depth), nicheW, cam.sy(52, depth) - cam.sy(30, depth)),
            Color(30, 25, 20, 255));
        draw.drawRect(Rect(nicheX - nicheW * 0.5 - cam.len(2), cam.sy(52, depth), nicheW + cam.len(4), cam.len(3)),
            Color(44, 46, 50, 255));
        draw.drawRect(Rect(nicheX - cam.len(4), cam.sy(36, depth), cam.len(8), cam.len(10)), Color(150, 60, 42, 225));
        draw.drawEllipse(Vec2(nicheX, cam.sy(31, depth) + cam.len(1)), cam.len(3.4), cam.len(1.6), Color(120, 108, 84, 255));
    }

    /** 候检门：石础门柱、木枋、匾、瓦顶与半开的门扇。 */
    private drawAlleyGate(
        draw: DrawNode.Type,
        glow: DrawNode.Type,
        p: Play,
        cam: CameraDirector,
        time: number,
    ): void {
        let left: SolidSpec | undefined;
        let right: SolidSpec | undefined;
        let i = 0;
        for (i = 0; i < p.room.solids.length; i++) {
            const s = p.room.solids[i];
            if (s.id === "s3_gate_left") {
                left = s;
            } else if (s.id === "s3_gate_right") {
                right = s;
            }
        }
        if (left === undefined || right === undefined) {
            return;
        }
        const d = left.depth !== undefined ? (left.depth.min + left.depth.max) * 0.5 : LANE_DEPTH.upper;
        const lx0 = cam.sx(left.x);
        const lx1 = cam.sx(left.x + left.w);
        const rx0 = cam.sx(right.x);
        const rx1 = cam.sx(right.x + right.w);
        if (rx1 < -40 || lx0 > cam.viewW + 40) {
            return;
        }
        const py = (h: number): number => cam.sy(h, d);
        const flick = 0.86 + 0.14 * Math.sin(time * 2.4);
        const midX = (lx1 + rx0) * 0.5;

        // 门洞：内退的暗巷，尽头透出暖光
        fillVGradRect(draw, lx1, py(4), rx0 - lx1, py(112) - py(4),
            Color(9, 9, 12, 255), Color(28, 24, 22, 255));
        draw.drawRect(Rect(lx1 + cam.len(3), py(4), rx0 - lx1 - cam.len(6), cam.len(3)),
            Color(46, 37, 30, 255));
        fillRadialGlow(glow, (lx1 + rx0) * 0.5, py(44), cam.len(38), cam.len(52),
            Color(255, 198, 132, Math.round(58 * flick)), Color(255, 170, 92, 0), 12);
        // 门槛石
        draw.drawRect(Rect(lx1 - cam.len(2), py(0), rx0 - lx1 + cam.len(4), cam.len(5)), Color(64, 68, 74, 255));
        draw.drawSegment(Vec2(lx1 - cam.len(2), py(5)), Vec2(rx0 + cam.len(2), py(5)), 1.2, Color(122, 128, 134, 205));
        draw.drawSegment(Vec2(lx1 - cam.len(2), py(0) + 0.5), Vec2(rx0 + cam.len(2), py(0) + 0.5), 1.2,
            Color(20, 23, 28, 220));

        // 门柱：石础、暗红漆木柱、铁箍、柱头斗
        for (const post of [left, right]) {
            const px0 = cam.sx(post.x);
            const px1 = cam.sx(post.x + post.w);
            const w = px1 - px0;
            draw.drawRect(Rect(px0 - cam.len(3), py(0), w + cam.len(6), cam.len(15)), Color(74, 80, 88, 255));
            draw.drawRect(Rect(px0 - cam.len(1), py(12), w + cam.len(2), cam.len(4)), Color(88, 94, 102, 255));
            draw.drawSegment(Vec2(px0 - cam.len(3), py(15)), Vec2(px1 + cam.len(3), py(15)), 1.4,
                Color(112, 118, 126, 230));
            draw.drawSegment(Vec2(px0 - cam.len(3), py(0) + 1), Vec2(px1 + cam.len(3), py(0) + 1), 1.4,
                Color(20, 23, 28, 220));
            fillVGradRect(draw, px0, py(14), w, py(110) - py(14),
                Color(52, 32, 25, 255), Color(94, 58, 43, 255));
            draw.drawSegment(Vec2(px0, py(14)), Vec2(px0, py(110)), 1, Color(26, 16, 12, 225));
            draw.drawSegment(Vec2(px0 + 1.5, py(14)), Vec2(px0 + 1.5, py(110)), 1.4, Color(120, 76, 55, 150));
            draw.drawSegment(Vec2(px1, py(14)), Vec2(px1, py(110)), 1, Color(30, 18, 13, 215));
            for (const band of [46, 78]) {
                draw.drawRect(Rect(px0 - cam.len(1), py(band), w + cam.len(2), cam.len(2.6)), Color(44, 42, 44, 255));
                draw.drawSegment(Vec2(px0 - cam.len(1), py(band) + 1), Vec2(px1 + cam.len(1), py(band) + 1), 0.8,
                    Color(108, 104, 100, 160));
            }
            draw.drawRect(Rect(px0 - cam.len(5), py(110), w + cam.len(10), cam.len(8)), Color(64, 47, 35, 255));
            draw.drawSegment(Vec2(px0 - cam.len(5), py(118)), Vec2(px1 + cam.len(5), py(118)), 1.2,
                Color(114, 90, 63, 235));
            draw.drawSegment(Vec2(px0 - cam.len(5), py(110) + 1), Vec2(px1 + cam.len(5), py(110) + 1), 1,
                Color(24, 16, 12, 200));
        }

        // 额枋与门簪
        const beamL = lx0 - cam.len(7);
        const beamR = rx1 + cam.len(7);
        draw.drawRect(Rect(beamL, py(118), beamR - beamL, cam.len(9)), Color(46, 32, 24, 255));
        draw.drawSegment(Vec2(beamL, py(127)), Vec2(beamR, py(127)), 1.3, Color(116, 88, 60, 235));
        draw.drawSegment(Vec2(beamL, py(118) + 1), Vec2(beamR, py(118) + 1), 1, Color(18, 12, 10, 215));
        draw.drawRect(Rect(midX - cam.len(9), py(104), cam.len(18), cam.len(4)), Color(58, 42, 30, 255));
        // 匾位：额枋正中挂一块窄匾，三枚淡金字迹
        const plaqueL = lx1 + cam.len(2);
        const plaqueR = rx0 - cam.len(2);
        if (plaqueR - plaqueL > cam.len(10)) {
            draw.drawRect(Rect(plaqueL, py(112), plaqueR - plaqueL, cam.len(15)), Color(32, 26, 22, 255));
            draw.drawSegment(Vec2(plaqueL, py(127)), Vec2(plaqueR, py(127)), 1, Color(146, 122, 88, 210));
            draw.drawSegment(Vec2(plaqueL, py(112)), Vec2(plaqueR, py(112)), 0.8, Color(14, 11, 9, 200));
            let g = 0;
            for (g = 0; g < 3; g++) {
                const gx = plaqueL + (plaqueR - plaqueL) * (g + 1) / 4;
                draw.drawRect(Rect(gx - cam.len(1.6), py(115.5), cam.len(3.2), cam.len(7)),
                    Color(172, 140, 92, 165));
            }
        }

        // 瓦顶：瓦垄、瓦当、起翘檐角与正脊
        const eaveY = cam.sy(134, d - 7);
        const ridgeY = cam.sy(166, d + 7);
        const ex0 = lx0 - cam.len(22);
        const ex1 = rx1 + cam.len(22);
        const rx0w = lx0 + cam.len(6);
        const rx1w = rx1 - cam.len(6);
        draw.drawRect(Rect(lx0 - cam.len(4), py(127), rx1 - lx0 + cam.len(8), eaveY - py(127)),
            Color(20, 16, 14, 205));
        const cols = Math.max(8, Math.min(40, Math.round((ex1 - ex0) / Math.max(6, cam.len(8)))));
        let m = 0;
        for (m = 0; m < cols; m++) {
            const f0 = m / cols;
            const f1 = (m + 1) / cols;
            const shade = m % 2 === 0 ? 1.12 : 0.8;
            draw.drawPolygon([
                Vec2(ex0 + (ex1 - ex0) * f0, eaveY),
                Vec2(ex0 + (ex1 - ex0) * f1, eaveY),
                Vec2(rx0w + (rx1w - rx0w) * f1, ridgeY),
                Vec2(rx0w + (rx1w - rx0w) * f0, ridgeY),
            ], Color(Math.round(46 * shade), Math.round(52 * shade), Math.round(63 * shade), 255));
        }
        for (m = 1; m < 4; m++) {
            const f = m / 4;
            draw.drawSegment(
                Vec2(ex0 + (rx0w - ex0) * f, eaveY + (ridgeY - eaveY) * f),
                Vec2(ex1 + (rx1w - ex1) * f, eaveY + (ridgeY - eaveY) * f),
                0.7, Color(26, 31, 39, 185));
        }
        // 封檐板与檐头瓦当
        draw.drawRect(Rect(ex0, eaveY - cam.len(4), ex1 - ex0, cam.len(4)), Color(48, 36, 27, 255));
        draw.drawSegment(Vec2(ex0, eaveY - cam.len(4)), Vec2(ex1, eaveY - cam.len(4)), 1, Color(104, 84, 60, 210));
        draw.drawSegment(Vec2(ex0, eaveY), Vec2(ex1, eaveY), 1.3, Color(98, 106, 118, 215));
        for (m = 0; m <= cols; m += 2) {
            const f = m / cols;
            const wx = ex0 + (ex1 - ex0) * f;
            draw.drawEllipse(Vec2(wx, eaveY - cam.len(1.1)), cam.len(1.9), cam.len(1.7), Color(72, 80, 91, 255));
            draw.drawEllipse(Vec2(wx, eaveY - cam.len(1.4)), cam.len(0.9), cam.len(0.8), Color(36, 42, 52, 255));
        }
        // 檐角起翘
        draw.drawPolygon([
            Vec2(ex0, eaveY), Vec2(ex0 - cam.len(11), eaveY + cam.len(10)), Vec2(ex0 - cam.len(3), eaveY + cam.len(6)),
            Vec2(ex0 + cam.len(6), eaveY + cam.len(1)),
        ], Color(40, 46, 56, 255));
        draw.drawPolygon([
            Vec2(ex1, eaveY), Vec2(ex1 + cam.len(11), eaveY + cam.len(10)), Vec2(ex1 + cam.len(3), eaveY + cam.len(6)),
            Vec2(ex1 - cam.len(6), eaveY + cam.len(1)),
        ], Color(40, 46, 56, 255));
        // 正脊
        draw.drawRect(Rect(rx0w - cam.len(2), ridgeY - cam.len(1), rx1w - rx0w + cam.len(4), cam.len(5)),
            Color(34, 39, 48, 255));
        draw.drawSegment(Vec2(rx0w - cam.len(2), ridgeY + cam.len(4)), Vec2(rx1w + cam.len(2), ridgeY + cam.len(4)), 1.5,
            Color(104, 112, 124, 225));

        // 门扇：左扇贴柱、右扇向门内退开，中间留出通行的门洞
        const leafTopY = py(102);
        const leafBotY = py(2);
        // 左扇侧影
        draw.drawPolygon([
            Vec2(lx1 + cam.len(1), leafBotY), Vec2(lx1 + cam.len(7), leafBotY),
            Vec2(lx1 + cam.len(5), leafTopY), Vec2(lx1 + cam.len(1), leafTopY),
        ], Color(38, 27, 21, 255));
        draw.drawSegment(Vec2(lx1 + cam.len(1), leafBotY), Vec2(lx1 + cam.len(1), leafTopY), 0.9,
            Color(22, 15, 11, 230));
        draw.drawSegment(Vec2(lx1 + cam.len(7), leafBotY), Vec2(lx1 + cam.len(5), leafTopY), 0.8,
            Color(84, 62, 44, 190));
        // 右扇半开：门轴向内、门边朝前
        draw.drawPolygon([
            Vec2(rx0 - cam.len(12), leafBotY), Vec2(rx0 - cam.len(1), leafBotY),
            Vec2(rx0 - cam.len(3), leafTopY), Vec2(rx0 - cam.len(9), leafTopY),
        ], Color(54, 39, 29, 255));
        draw.drawSegment(Vec2(rx0 - cam.len(12), leafBotY), Vec2(rx0 - cam.len(9), leafTopY), 0.9,
            Color(26, 18, 13, 225));
        draw.drawSegment(Vec2(rx0 - cam.len(1), leafBotY), Vec2(rx0 - cam.len(3), leafTopY), 0.9,
            Color(112, 82, 58, 200));
        let dr = 0;
        for (dr = 1; dr < 3; dr++) {
            const yy = leafBotY + (leafTopY - leafBotY) * dr / 3;
            draw.drawSegment(Vec2(rx0 - cam.len(11), yy), Vec2(rx0 - cam.len(2), yy), 0.8,
                Color(32, 23, 17, 200));
        }
        // 门钉与门环
        draw.drawEllipse(Vec2(rx0 - cam.len(6), py(56)), cam.len(1.5), cam.len(1.5), Color(150, 124, 84, 240));
        draw.drawEllipse(Vec2(rx0 - cam.len(6), py(78)), cam.len(0.9), cam.len(0.9), Color(120, 98, 68, 200));
        draw.drawEllipse(Vec2(rx0 - cam.len(6), py(34)), cam.len(0.9), cam.len(0.9), Color(120, 98, 68, 200));

        // 门槛前的暖光外溢
        fillRadialGlow(glow, (lx1 + rx0) * 0.5, py(7), cam.len(48), cam.len(13),
            Color(255, 200, 138, Math.round(30 * flick)), Color(255, 186, 104, 0), 10);
        // 额枋下挂一盏红纸灯笼
        const lampX = lx1 - cam.len(4);
        const lampY = py(96);
        draw.drawSegment(Vec2(lampX, py(118)), Vec2(lampX, lampY + cam.len(7)), 1, Color(40, 32, 26, 255));
        fillRadialGlow(glow, lampX, lampY, cam.len(30) * flick, cam.len(30) * flick,
            Color(255, 200, 132, 58), Color(255, 170, 88, 0), 10);
        draw.drawEllipse(Vec2(lampX, lampY), cam.len(5), cam.len(6.4), Color(198, 80, 58, 245));
        draw.drawRect(Rect(lampX - cam.len(2.4), lampY + cam.len(5), cam.len(4.8), cam.len(1.8)),
            Color(200, 162, 94, 245));
        draw.drawRect(Rect(lampX - cam.len(2.4), lampY - cam.len(7), cam.len(4.8), cam.len(1.8)),
            Color(200, 162, 94, 245));
        draw.drawSegment(Vec2(lampX, lampY - cam.len(6)), Vec2(lampX, lampY + cam.len(7)), 0.6, Color(152, 54, 42, 200));
        draw.drawSegment(Vec2(lampX - cam.len(4), lampY + cam.len(2)), Vec2(lampX - cam.len(4), lampY - cam.len(4)), 0.6,
            Color(152, 54, 42, 170));
        draw.drawSegment(Vec2(lampX + cam.len(4), lampY + cam.len(2)), Vec2(lampX + cam.len(4), lampY - cam.len(4)), 0.6,
            Color(152, 54, 42, 170));
    }

    /** 后巷小陈设：稻草、积水、靠墙破车轮、水缸与墙根影。 */
    private drawAlleyDressing(
        draw: DrawNode.Type,
        glow: DrawNode.Type,
        cam: CameraDirector,
        p: Play,
    ): void {
        // 巷底墙根柔影，给后沿一个落点
        const ox = p.ox;
        const backY = cam.sy(0, p.room.depth !== undefined ? p.room.depth.max : 44);
        const bandX0 = cam.sx(ox + 540);
        const bandX1 = cam.sx(ox + 1240);
        if (bandX1 > bandX0) {
            fillVGradRect(draw, bandX0, backY - cam.len(20), bandX1 - bandX0, cam.len(20),
                Color(6, 8, 12, 132), Color(6, 8, 12, 0));
        }

        // 粮袋脚下的散稻草
        let i = 0;
        for (i = 0; i < 16; i++) {
            const wx = 540 + hash01(i * 4.3 + 1) * 200;
            const dep = -40 + hash01(i * 9.1 + 2) * 26;
            const sx = cam.sx(ox + wx);
            const sy = cam.sy(1, dep);
            const dir = hash01(i * 2.7) > 0.5 ? 1 : -1;
            draw.drawSegment(Vec2(sx, sy), Vec2(sx + dir * cam.len(5 + hash01(i) * 4), sy + cam.len(1.4)),
                0.9, Color(146, 126, 88, 170));
        }

        // 院墙外的积水
        const px = cam.sx(ox + 800);
        const py = cam.sy(0, -12);
        draw.drawEllipse(Vec2(px, py), cam.len(46), cam.len(8), Color(20, 28, 38, 200));
        draw.drawSegment(Vec2(px - cam.len(30), py + cam.len(1.5)), Vec2(px + cam.len(16), py + cam.len(1.5)),
            1, Color(126, 150, 168, 90));
        draw.drawSegment(Vec2(px - cam.len(8), py + cam.len(3.4)), Vec2(px + cam.len(30), py + cam.len(3.4)),
            0.8, Color(126, 150, 168, 54));
        fillRadialGlow(glow, px, py, cam.len(30), cam.len(9), Color(120, 150, 178, 26), Color(120, 150, 178, 0), 8);

        // 靠装卸台斜放的破车轮
        const wx0 = ox + 524;
        const cxp = cam.sx(wx0);
        const cyp = cam.sy(17, 0);
        draw.drawEllipse(Vec2(cxp, cyp), cam.len(19), cam.len(19), Color(44, 34, 26, 255));
        draw.drawEllipse(Vec2(cxp, cyp), cam.len(14), cam.len(14), Color(19, 21, 28, 255));
        let sp = 0;
        for (sp = 0; sp < 6; sp++) {
            const a = sp * Math.PI / 3 + 0.3;
            draw.drawSegment(Vec2(cxp, cyp),
                Vec2(cxp + Math.cos(a) * cam.len(16), cyp + Math.sin(a) * cam.len(16)), 1.1,
                Color(72, 56, 42, 255));
        }
        draw.drawRect(Rect(cxp - cam.len(3), cyp - cam.len(3), cam.len(6), cam.len(6)), Color(88, 70, 50, 255));

        // 装卸台脚下的货堆：木桶、货箱、盘绳，压住大片空白石面
        const barrel = (wx: number, scale: number): void => {
            const cx = cam.sx(ox + wx);
            const foot = cam.sy(0, 3);
            const bw = cam.len(9 * scale);
            const bh = cam.len(15 * scale);
            fillVGradRect(draw, cx - bw * 0.5, foot, bw, bh,
                Color(42, 32, 25, 255), Color(74, 55, 41, 255));
            draw.drawEllipse(Vec2(cx, foot + bh), bw * 0.5, cam.len(2.1), Color(64, 49, 36, 255));
            draw.drawEllipse(Vec2(cx, foot), bw * 0.52, cam.len(1.8), Color(30, 24, 19, 255));
            draw.drawSegment(Vec2(cx - bw * 0.5, foot + bh * 0.26), Vec2(cx + bw * 0.5, foot + bh * 0.26),
                Math.max(1.4, cam.len(1.5)), Color(28, 22, 17, 235));
            draw.drawSegment(Vec2(cx - bw * 0.5, foot + bh * 0.7), Vec2(cx + bw * 0.5, foot + bh * 0.7),
                Math.max(1.4, cam.len(1.5)), Color(28, 22, 17, 235));
            draw.drawSegment(Vec2(cx - bw * 0.5 + 1, foot + 1), Vec2(cx - bw * 0.5 + 1, foot + bh - 1), 0.8,
                Color(26, 20, 16, 210));
        };
        const crate = (wx: number, wy: number, ww: number, hh: number, dep: number): void => {
            const x0 = cam.sx(ox + wx);
            const y0 = cam.sy(wy, dep);
            const pw = cam.len(ww);
            const ph = cam.len(hh);
            fillVGradRect(draw, x0, y0, pw, ph, Color(56, 42, 30, 255), Color(86, 65, 46, 255));
            draw.drawRect(Rect(x0, y0 + ph - cam.len(1.8), pw, cam.len(1.8)), Color(100, 77, 54, 255));
            draw.drawSegment(Vec2(x0, y0), Vec2(x0, y0 + ph), 0.9, Color(30, 23, 17, 225));
            draw.drawSegment(Vec2(x0 + pw, y0), Vec2(x0 + pw, y0 + ph), 0.9, Color(30, 23, 17, 225));
            draw.drawSegment(Vec2(x0, y0 + ph * 0.52), Vec2(x0 + pw, y0 + ph * 0.52), 0.7, Color(42, 31, 22, 175));
            draw.drawSegment(Vec2(x0 + 1, y0 + 1), Vec2(x0 + pw - 1, y0 + ph - 1), 0.7, Color(46, 34, 24, 130));
        };
        barrel(412, 1);
        barrel(429, 0.9);
        crate(458, 0, 26, 19, 4);
        crate(463, 19, 21, 16, 4);
        crate(486, 64, 24, 17, 24);
        crate(492, 81, 19, 14, 24);
        // 盘绳
        const rx = cam.sx(ox + 516);
        const ry = cam.sy(0, 4);
        draw.drawEllipse(Vec2(rx, ry + cam.len(1.6)), cam.len(10), cam.len(4.4), Color(96, 77, 52, 255));
        draw.drawEllipse(Vec2(rx, ry + cam.len(2.4)), cam.len(7), cam.len(2.8), Color(30, 27, 25, 255));
        draw.drawEllipse(Vec2(rx, ry + cam.len(3.2)), cam.len(3.6), cam.len(1.2), Color(96, 77, 52, 255));

        // 巷尾水缸
        const jx = cam.sx(ox + 1150);
        const jy = cam.sy(0, 34);
        draw.drawEllipse(Vec2(jx, jy + cam.len(1)), cam.len(13), cam.len(16), Color(54, 60, 68, 255));
        draw.drawEllipse(Vec2(jx + cam.len(3), jy + cam.len(1)), cam.len(9), cam.len(13), Color(40, 46, 54, 255));
        draw.drawEllipse(Vec2(jx, jy + cam.len(16)), cam.len(10.5), cam.len(4.2), Color(76, 82, 90, 255));
        draw.drawEllipse(Vec2(jx, jy + cam.len(16)), cam.len(8), cam.len(3), Color(24, 30, 37, 255));
        draw.drawSegment(Vec2(jx - cam.len(9), jy + cam.len(8)), Vec2(jx - cam.len(4), jy + cam.len(12)), 1.4,
            Color(98, 106, 114, 120));
        draw.drawEllipse(Vec2(jx, jy), cam.len(13), cam.len(3), Color(30, 36, 44, 210));
    }

    /** 检查实体在运行时 p.boxes 中是否已打碎或仍处于隐藏状态，避免出现「破墙不消失 / 隐帘提前画」穿帮。 */
    private isSolidActive(p: Play, s: SolidSpec): boolean {
        let matched = false;
        let anyVisible = false;
        let i = 0;
        for (i = 0; i < p.boxes.length; i++) {
            const b = p.boxes[i];
            const sameId = s.id !== undefined && b.id === s.id;
            const sameGeom = Math.abs(b.x0 - s.x) < 0.5 && Math.abs(b.y0 - s.y) < 0.5
                && Math.abs((b.x1 - b.x0) - s.w) < 0.5 && Math.abs((b.y1 - b.y0) - s.h) < 0.5
                && (s.depth === undefined || (b.depth !== undefined && Math.abs(b.depth.min - s.depth.min) < 0.5));
            if (sameId || sameGeom) {
                matched = true;
                if (b.broken !== true && b.hidden !== true) {
                    anyVisible = true;
                }
            }
        }
        return !matched || anyVisible;
    }

    private drawSolids(
        fgDraw: DrawNode.Type,
        fgGlow: DrawNode.Type,
        assets: AssetSlotHost,
        p: Play,
        cam: CameraDirector,
        theme: RoomTheme,
        time: number,
        occlusion: DepthOcclusion,
        fadeDt: number,
    ): void {
        let i = 0;
        for (i = 0; i < p.room.solids.length; i++) {
            const s = p.room.solids[i];
            // 1) 装饰性实体（无碰撞）：不画成实心墙/掩体，避免出现能穿过去的假墙
            if (s.decorative === true || s.id === "e3_bench" || s.id === "tower_desk" || s.id === "prologue_yard_well"
                || s.id === "s2_board" || s.id === "s2_board_cover" || s.id?.indexOf("s2_window_") === 0
                || s.id === "s3_entry_platform" || s.id === "s3_dock"
                || s.id === "s3_gate_left" || s.id === "s3_gate_right") {
                continue;
            }
            // 2) 同步运行时破碎/隐藏态（如薄木挡打碎、侧门抬闩、木帘未放落）
            if (!this.isSolidActive(p, s)) {
                continue;
            }
            // 3) 村口瓶架由 PropRenderer / VillageUndertablePlugin 专属镂空木架绘制，不叠画拉伸砖块
            if (p.room.key === "village" && s.label.indexOf("瓶架") >= 0) {
                continue;
            }
            const x0 = cam.sx(s.x);
            const x1 = cam.sx(s.x + s.w);
            if (p.room.depth !== undefined && s.depth !== undefined) {
                const opacity = occlusion.update("solid_" + i, {
                    x0: s.x, x1: s.x + s.w, y0: s.y, y1: s.y + s.h,
                    depth: s.depth, passThrough: s.passable === true || s.soft === true,
                }, p, fadeDt);
                if (x1 > 0 && x0 < cam.viewW) {
                    this.drawDepthSolid(fgDraw, assets, s, s.depth, x0, x1, cam, theme, opacity, p);
                }
                continue;
            }
            const y0 = cam.sy(s.y);
            const y1 = cam.sy(s.y + s.h);
            const sw = x1 - x0;
            const sh = y1 - y0;
            if (sw <= 1 || sh <= 1 || x1 < 0 || x0 > cam.viewW) {
                continue;
            }

            // 城外悬空城墙（y > 10）：补全背景支撑砖墩，消除空中悬浮灰块感（不给补丁红布车画砖墩）
            if (p.room.key === "outside" && s.y > 10 && s.id !== "outside_red_cart") {
                const groundY = cam.sy(0);
                const pierW = cam.len(16);
                fgDraw.drawRect(Rect(x0, groundY, pierW, y0 - groundY), Color(32, 37, 46, 215), 0.9, Color(68, 76, 88, 140));
                fgDraw.drawRect(Rect(x1 - pierW, groundY, pierW, y0 - groundY), Color(32, 37, 46, 215), 0.9, Color(68, 76, 88, 140));
            }

            // 1) 森林草丛（可穿过潜行植被）
            if (s.passable === true) {
                if (!assets.tryPlace("grass", "hide_grass_" + i, (x0 + x1) * 0.5, y0, sw, sh * 1.55,
                    { opacity: 0.79, layer: 7 })) {
                    this.drawGrassCluster(fgDraw, fgGlow, x0, y0, sw, sh, p.player.x, s.x + s.w * 0.5, time);
                }
                continue;
            }

            // 2) 城门绞盘
            if (s.label.indexOf("绞盘") >= 0) {
                this.drawWinch(fgDraw, assets, x0, y0, sw, sh, p, 2);
                continue;
            }

            // 3) 北塔塔身与门楣
            if (p.room.key === "tower") {
                this.drawTowerStructure(fgDraw, fgGlow, assets, x0, y0, sw, sh, s, p, cam, time);
                continue;
            }

            // 4) 补丁红布车（像素路线；低模路线由 lowpoly_world 插件画同一实体，不叠）
            if (s.art === "red_cart") {
                this.drawRedCartPixel(fgDraw, x0, y0, sw, sh, cam);
                continue;
            }

            // 4) 矮掩体（柜台 / 街垒 / 倒柜 / 矮墙 / 队栏）
            if (s.h <= 64 && s.y <= 2) {
                this.drawCoverBlock(fgDraw, fgGlow, assets, x0, y0, sw, sh, s, p, theme);
                continue;
            }

            fillVGradRect(fgDraw, x0, y0, sw, sh, toColor(PALETTE.steelDark), toColor(PALETTE.steelMid));
            this.tileMasonry(assets, s, x0, y0, sw, sh);
        }
    }

    private drawDepthSolid(
        draw: DrawNode.Type, assets: AssetSlotHost, solid: SolidSpec, depth: DepthRange,
        left: number, right: number, cam: CameraDirector, theme: RoomTheme, opacity: number, p: Play,
    ): void {
        const width = right - left;
        const base = cam.sy(solid.y, depth.min);
        const rearBase = cam.sy(solid.y, depth.max);
        const top = cam.sy(solid.y + solid.h, depth.min);
        const rear = cam.sy(solid.y + solid.h, depth.max);
        const frontH = top - base;
        const slot = coverArt(solid);
        const layer = depthOrder(depth.min, 1);
        const key = "depth_solid_" + solid.x + "_" + depth.min;
        const capHeight = rear - top;
        const center = (left + right) * 0.5;

        // 城门绞盘（带 middle 纵深）
        if (solid.label.indexOf("绞盘") >= 0) {
            this.drawWinch(draw, assets, left, base, width, frontH, p, layer);
            return;
        }

        // 候检木栏：立帖、两道横杆与风化细部，不把一张木栅贴图横拉成整条木板
        if (solid.art === "fence") {
            this.drawWoodFence(draw, cam.len(1), solid, left, right, base, top, capHeight, opacity);
            return;
        }

        if (solid.art === "gate_post" && depth.min > LANE_DEPTH.middle) {
            assets.tryPlace("slab", "gate_sill_" + solid.x, center, cam.sy(solid.y, LANE_DEPTH.middle - 6),
                width + cam.len(34), cam.len(12), { layer: 1, color: Color(180, 169, 150, 255) });
        }
        draw.drawEllipse(Vec2(center, base + cam.len(2)), width * 0.50,
            Math.max(2, cam.len(2.5)), Color(10, 10, 14, 128 * opacity));

        // Phase 3 专属明代场景道具（空筐墙 / 粮袋堆 / 木帘 / 窗板 / 石井栏）：采用独立手绘轮廓，保留 key 兼容遮挡与破碎巡检
        const propArt = dedicatedSolidProp(solid);
        if (propArt !== undefined) {
            const propPath = "assets/art/props_ming.clip|" + propArt.clip;
            const drawH = frontH * propArt.heightMul;
            const cols = propArt.tileable
                ? Math.max(1, Math.min(6, Math.round((solid.w / Math.max(1, solid.h)) / propArt.natAR)))
                : 1;
            const colW = width / cols;
            const tint = occlusionTint(opacity);
            let placedProp = false;
            for (let col = 0; col < cols; col++) {
                const tileKey = col === 0 ? key : key + "_c" + col;
                if (assets.tryPlacePath(propPath, tileKey, left + (col + 0.5) * colW, base, colW + 1, drawH, {
                    anchorX: 0.5,
                    anchorY: 0,
                    preserveAspect: !propArt.tileable && cols === 1 && solid.art === "board",
                    opacity,
                    color: tint,
                    layer,
                })) {
                    placedProp = true;
                }
            }
            if (placedProp) {
                return;
            }
        }

        const timber = slot === "cover_wood" || solid.art === "thin_wood" || solid.art === "board" || solid.art === "curtain";

        // 透视压扁后的顶面：沿用该实体自身材质贴图（柜沿/砖沿同纹），不再铺一整块带描边的纯色矩形
        if (slot !== "fence" && capHeight > 1) {
            const capTop = top + capHeight;
            if (!assets.tryPlace(slot, "cap_" + solid.x, center, top, width, capHeight,
                { opacity: Math.min(1, opacity), layer: layer })) {
                const capFill = occlusionTint(opacity, timber
                    ? Color(74, 56, 42, Math.round(232 * opacity))
                    : Color(74, 78, 86, Math.round(232 * opacity)));
                fillVGradRect(draw, left, top, width, capHeight,
                    capFill, occlusionTint(opacity, Color(44, 46, 52, Math.round(220 * opacity))));
            }
            draw.drawSegment(Vec2(left + width * 0.04, capTop - 0.5), Vec2(right - width * 0.04, capTop - 0.5),
                0.9, occlusionTint(opacity, timber
                    ? Color(122, 96, 72, Math.round(150 * opacity))
                    : Color(118, 124, 132, Math.round(140 * opacity))));
        }

        // 特例 1：细长竖木柱（檐柱/棚柱等 h > w*1.6 的木构）——使用像素竖木柱 fe_pillar_wood 分段平铺
        if (timber && solid.h > solid.w * 1.6) {
            const segs = Math.max(1, Math.min(6, Math.round(solid.h / Math.max(24, solid.w * 3.5))));
            const segH = frontH / segs;
            const colTint = occlusionTint(opacity);
            for (let pi = 0; pi < segs; pi++) {
                const tk = pi === 0 ? key : key + "_p" + pi;
                assets.tryPlace("fe_pillar_wood", tk, center, base + pi * segH, width + 0.5, segH + 0.5, {
                    layer, opacity, color: colTint,
                });
            }
            return;
        }

        // 特例 2：细长横向棚架木梁（w > h*5，如二段粮棚 600×8）——使用像素木梁 fe_beam_wood 分段平铺
        if (solid.w > solid.h * 5) {
            const segs = Math.max(2, Math.min(12, Math.round(solid.w / 64)));
            const segW = width / segs;
            const beamH = Math.max(5, frontH);
            const beamTint = occlusionTint(opacity);
            for (let bi = 0; bi < segs; bi++) {
                const tk = bi === 0 ? key : key + "_b" + bi;
                assets.tryPlace("fe_beam_wood", tk, left + (bi + 0.5) * segW, base, segW + 0.5, beamH, {
                    layer, opacity, color: beamTint,
                });
            }
            return;
        }

        // 通用等比平铺（按贴图固有长宽比拆分列与行，最大失真控制在 ~1.35× 内，同时保留 key 兼容 verify-depth.lua）
        const natAR = slot === "cover_wood" ? 2.52 : (slot === "cover_stone" ? 2.29 : 1.52);
        const cols = slot === "wall"
            ? Math.max(1, Math.min(10, Math.round(solid.w / 72)))
            : Math.max(1, Math.min(10, Math.round((solid.w / Math.max(1, solid.h)) / natAR)));
        const colW = width / cols;
        const rows = slot === "wall"
            ? Math.max(1, Math.min(10, Math.ceil((solid.h * 1.25) / Math.max(1, solid.w / cols))))
            : Math.max(1, Math.min(6, Math.round((solid.h / Math.max(1, solid.w / cols)) * natAR)));
        const rowHeight = frontH / rows;
        const masonryColor = slot === "wall" ? Color(181, 176, 167, 255) : undefined;
        const color = occlusionTint(opacity, masonryColor);
        let placedAny = false;
        for (let row = 0; row < rows; row++) {
            for (let col = 0; col < cols; col++) {
                const tileKey = (row === 0 && col === 0) ? key : key + "_r" + row + "_c" + col;
                if (assets.tryPlace(slot, tileKey, left + (col + 0.5) * colW, base + row * rowHeight, colW + 0.5, rowHeight + 0.5, {
                    layer, opacity, color, facing: (row + col) % 2 === 0 ? 1 : -1,
                })) {
                    placedAny = true;
                }
            }
        }
        if (!placedAny) {
            draw.drawRect(Rect(left, base, width, frontH),
                occlusionTint(opacity, toColor(PALETTE.steelMid, 255 * opacity)),
                1, toColor(theme.groundRim, 150 * opacity));
        }
    }

    private tileMasonry(
        assets: AssetSlotHost, s: SolidSpec,
        x: number, y: number, width: number, height: number,
    ): void {
        // 按 wall 贴图固有比例（82×54 ≈ 1.52）与合理单砖尺度（约 58×38 世界单位）等比切分，避免巨砖与竖拉畸变
        const columns = Math.max(1, Math.min(10, Math.round(s.w / 58)));
        const cellWorldW = s.w / columns;
        const targetCellH = Math.max(24, Math.min(48, cellWorldW / 1.52));
        const rows = Math.max(1, Math.min(12, Math.round(s.h / targetCellH)));
        const tileW = width / columns;
        const tileH = height / rows;
        for (let row = 0; row < rows; row++) {
            for (let column = 0; column < columns; column++) {
                assets.tryPlace("wall", "masonry_" + s.x + "_" + s.y + "_" + row + "_" + column,
                    x + (column + 0.5) * tileW, y + row * tileH, tileW + 0.5, tileH + 0.5,
                    { opacity: 0.86, facing: (row + column) % 2 === 0 ? 1 : -1 });
            }
        }
    }

    /** 明代候检木栏：木帖落进夯土地面，两道横杆与风蚀缺口，透出后景。 */
    private drawWoodFence(
        draw: DrawNode.Type,
        unit: number,
        solid: SolidSpec,
        left: number, right: number,
        base: number, top: number, capH: number, opacity: number,
    ): void {
        const n = unit;
        const width = right - left;
        const h = Math.max(6, top - base);
        const railH = Math.max(2, n * 6.2);
        const postW = Math.max(3, n * 5.6);
        const posts = Math.max(2, Math.round(width / Math.max(10, n * 54)) + 1);
        const railA = base + h * 0.58;
        const railB = base + h * 0.84;
        const dark = (c: number, a = 1): Color.Type => Color(
            Math.round(40 * c), Math.round(31 * c), Math.round(24 * c), Math.round(255 * a * opacity));
        const light = (c: number, a = 1): Color.Type => Color(
            Math.round(78 * c), Math.round(61 * c), Math.round(46 * c), Math.round(255 * a * opacity));
        const rim = (c: number, a = 1): Color.Type => Color(
            Math.round(110 * c), Math.round(90 * c), Math.round(68 * c), Math.round(255 * a * opacity));

        // 木帖落影：只在柱脚压一点，不铺整条深色带
        for (let i = 0; i < posts; i++) {
            const px = posts === 1 ? left + width * 0.5 : left + width * i / (posts - 1);
            draw.drawEllipse(Vec2(px, base + n * 1.4), n * 7, n * 2.0, Color(9, 10, 13, Math.round(88 * opacity)));
        }

        // 两道横杆先穿透所有柱间，再压柱面，读作同一排木栏
        const bays = posts - 1;
        for (let i = 0; i < bays; i++) {
            const x0 = left + width * i / bays;
            const x1 = left + width * (i + 1) / bays;
            for (const [y, shade] of [[railA, 1], [railB, 0.94]] as const) {
                fillVGradRect(draw, x0, y, x1 - x0, railH,
                    dark(shade * 0.92), light(shade * 0.9));
                draw.drawRect(Rect(x0, y + railH * 0.62, x1 - x0, railH * 0.34), light(shade, 0.55));
                draw.drawSegment(Vec2(x0, y), Vec2(x1, y), 0.8, rim(shade, 0.75));
                draw.drawSegment(Vec2(x0, y + railH * 0.98), Vec2(x1, y + railH * 0.98), 0.7, dark(shade * 0.8));
                // 风蚀与木纹：短缝、浅裂
                let gx = x0 + n * (7 + hash01(solid.x + i * 3.7 + y) * 10);
                while (gx < x1 - n * 5) {
                    if (hash01(gx * 0.7 + i) > 0.55) {
                        draw.drawSegment(Vec2(gx, y + railH * 0.2), Vec2(gx + n * (4 + hash01(gx) * 9), y + railH * 0.24),
                            0.6, dark(0.7, 0.7));
                    }
                    gx += n * (16 + hash01(gx * 1.3) * 22);
                }
            }
        }

        // 立柱：收分木帖、柱头斜面、柱脚石与苔痕
        for (let i = 0; i < posts; i++) {
            const px = posts === 1 ? left + width * 0.5 : left + width * i / (posts - 1);
            const shade = 0.9 + hash01(solid.x * 0.11 + i * 2.3) * 0.18;
            const leak = hash01(solid.x + i * 7.9) > 0.82 ? 0.72 : 1;
            const postTop = top + n * (4.2 + hash01(i * 5.1) * 1.6);
            fillVGradRect(draw, px - postW * 0.5, base, postW, postTop - base,
                dark(shade * leak), light(shade * leak));
            draw.drawSegment(Vec2(px - postW * 0.5, base), Vec2(px - postW * 0.5, postTop), 0.7, dark(0.65));
            draw.drawSegment(Vec2(px + postW * 0.5 - 0.5, base), Vec2(px + postW * 0.5 - 0.5, postTop), 0.7, rim(shade, 0.8));
            // 柱头：略斜的削角面
            draw.drawPolygon([
                Vec2(px - postW * 0.55, postTop),
                Vec2(px + postW * 0.55, postTop),
                Vec2(px + postW * 0.34, postTop + n * 2.2),
                Vec2(px - postW * 0.34, postTop + n * 1.5),
            ], light(shade * 1.06));
            draw.drawSegment(Vec2(px - postW * 0.34, postTop + n * 1.5), Vec2(px + postW * 0.34, postTop + n * 2.2),
                0.7, rim(shade, 0.7));
            // 柱脚石墩
            draw.drawRect(Rect(px - postW * 0.78, base - n * 0.6, postW * 1.56, n * 2.4), dark(0.66));
            draw.drawSegment(Vec2(px - postW * 0.78, base + n * 1.8), Vec2(px + postW * 0.78, base + n * 1.8), 0.7, rim(0.7, 0.55));
            if (hash01(i * 3.3 + solid.x) > 0.4) {
                draw.drawEllipse(Vec2(px + postW * 0.3, base + n * 0.8), n * 2.4, n * 1.1,
                    Color(56, 72, 54, Math.round(110 * opacity)));
            }
            // 木纹
            draw.drawSegment(Vec2(px - postW * 0.12, base + n * 3), Vec2(px - postW * 0.18, postTop - n * 3),
                0.6, dark(0.62, 0.85));
        }

        // 顶部沿口加深，提示这条欄只是半身高的实体
        draw.drawSegment(Vec2(left, base), Vec2(right, base), 1.0, dark(0.55, 0.9));
        if (capH > 1) {
            fillVGradRect(draw, left, top, width, Math.min(capH, n * 4), light(0.9, 0.55), light(1.0, 0.25));
        }
    }

    private drawCoverBlock(
        fgDraw: DrawNode.Type,
        fgGlow: DrawNode.Type,
        assets: AssetSlotHost,
        x0: number, y0: number, sw: number, sh: number,
        s: SolidSpec, p: Play, theme: RoomTheme,
    ): void {
        if (s.art === "fence") {
            // 像素房间没有纵深，用栏高反推像素单位，保持同样的立柱与横杆比例。
            this.drawWoodFence(fgDraw, Math.max(0.8, sh / 28), s, x0, x0 + sw, y0, y0 + sh, 0, 1);
            return;
        }
        const slot = coverArt(s);
        const natAR = slot === "cover_wood" ? 2.52 : (slot === "cover_stone" ? 2.29 : 1.52);
        const cols = Math.max(1, Math.min(8, Math.round((s.w / Math.max(1, s.h)) / natAR)));
        const tileW = sw / cols;
        let placed = false;
        for (let c = 0; c < cols; c++) {
            const k = c === 0 ? ("cover_" + s.x) : ("cover_" + s.x + "_" + c);
            if (assets.tryPlace(slot, k, x0 + (c + 0.5) * tileW, y0, tileW + 0.5, sh, { layer: 1 })) {
                placed = true;
            }
        }
        if (!placed) {
            fillVGradRect(fgDraw, x0, y0, sw, sh, toColor(PALETTE.steelDark), toColor(PALETTE.steelMid));
            fgDraw.drawSegment(Vec2(x0, y0 + sh), Vec2(x0 + sw, y0 + sh), 1.4, toColor(theme.groundRim));
        }

        // 明初写实贴靠提示：克制木沿/砖沿微亮边线（M1 清理冰青全息护盾光晕，兼顾静音与灰度可读）
        if (!p.childMode && (p.coverHug || p.coverNear)) {
            const plx = p.player.x;
            const nearLeft = Math.abs(plx - s.x) < 42;
            const nearRight = Math.abs(plx - (s.x + s.w)) < 42;
            if (nearLeft || nearRight) {
                const edgeX = nearLeft ? x0 - 1.5 : x0 + sw + 1.5;
                const isWood = slot === "cover_wood";
                const col = p.coverHug ? (isWood ? PALETTE.amberCore : PALETTE.moonPale) : PALETTE.silkDim;
                fgDraw.drawSegment(Vec2(edgeX, y0 + 4), Vec2(edgeX, y0 + sh + 2), p.coverHug ? 2.0 : 1.2, toColor(col, p.coverHug ? 205 : 120));
            }
        }
    }




    /** 补丁红布车（像素路线）：木车板、红布补丁、车柄与木轮。 */
    private drawRedCartPixel(
        draw: DrawNode.Type, x0: number, y0: number, sw: number, sh: number, cam: CameraDirector,
    ): void {
        const bodyH = Math.max(6, sh * 0.62);
        const bodyY = y0 + sh - bodyH;
        draw.drawRect(Rect(x0, bodyY, sw, bodyH), Color(92, 70, 52, 248), 1.0, Color(150, 118, 86, 215));
        draw.drawRect(Rect(x0 - cam.len(3), bodyY + cam.len(1), sw + cam.len(8), bodyH * 0.92),
            toColor(PALETTE.clothRed), 1.0, toColor(PALETTE.clothRedHighlight));
        draw.drawRect(Rect(x0 + sw * 0.16, bodyY + bodyH * 0.36, sw * 0.24, bodyH * 0.32),
            Color(214, 206, 188, 215));
        draw.drawRect(Rect(x0 + sw * 0.58, bodyY + bodyH * 0.52, sw * 0.18, bodyH * 0.22),
            Color(196, 188, 172, 200));
        draw.drawSegment(Vec2(x0 + sw - cam.len(2), bodyY + bodyH * 0.72),
            Vec2(x0 + sw + cam.len(26), bodyY + bodyH * 1.36),
            Math.max(2, cam.len(2.6)), Color(126, 98, 68, 240));
        draw.drawEllipse(Vec2(x0 + sw * 0.26, y0 + sh - cam.len(1)), cam.len(5.2), cam.len(5.2),
            Color(40, 34, 30, 235));
        draw.drawEllipse(Vec2(x0 + sw * 0.26, y0 + sh - cam.len(1)), cam.len(2.1), cam.len(2.1),
            Color(150, 126, 92, 220));
    }

    private drawWinch(
        draw: DrawNode.Type,
        assets: AssetSlotHost,
        x0: number, y0: number, sw: number, sh: number,
        p: Play,
        layer: number = 2,
    ): void {
        const cx = x0 + sw * 0.5;
        const cy = y0 + sh * 0.55;
        const ropeWidth = Math.max(1, sw * 0.023);
        const ropeTop = Vec2(cx + sw * 0.16, y0 + sh * 2.45);
        const drum = Vec2(cx + sw * 0.12, cy + sh * 0.18);
        const slack = p.phase === "gate-idle" ? sw * 0.09 : 0;
        const bend = Vec2((drum.x + ropeTop.x) * 0.5 + slack, (drum.y + ropeTop.y) * 0.5);
        draw.drawEllipse(Vec2(cx, y0), sw * 0.53, sh * 0.07, Color(10, 8, 9, 150));
        draw.drawSegment(drum, bend, ropeWidth, Color(111, 86, 57, 239));
        draw.drawSegment(bend, ropeTop, ropeWidth, Color(111, 86, 57, 239));
        if (assets.tryPlace("prop_winch", "gate_winch", cx, y0 + sh * 0.5, sw, sh, { layer })) {
            return;
        }
        const timber = Color(75, 51, 34, 255);
        draw.drawSegment(Vec2(x0 + sw * 0.15, y0 + sh * 0.07), Vec2(cx, y0 + sh * 0.86), sw * 0.06, timber);
        draw.drawSegment(Vec2(x0 + sw * 0.85, y0 + sh * 0.07), Vec2(cx, y0 + sh * 0.86), sw * 0.06, timber);
        draw.drawRect(Rect(x0, y0, sw, sh * 0.12), timber);
        const radius = Math.min(sw, sh) * 0.21;
        draw.drawCircle(Vec2(cx, cy), radius, Color(48, 41, 37, 255));
        for (let i = -2; i <= 2; i++) {
            const x = cx + i * radius * 0.28;
            draw.drawSegment(Vec2(x, cy - radius * 0.62), Vec2(x, cy + radius * 0.62), ropeWidth,
                Color(135, 103, 68, 240));
        }
    }

    private drawGateShutter(
        fgDraw: DrawNode.Type,
        fgGlow: DrawNode.Type,
        assets: AssetSlotHost,
        p: Play,
        cam: CameraDirector,
        time: number,
    ): void {
        const g = p.room.story !== undefined ? p.room.story.gate : undefined;
        if (g === undefined) {
            return;
        }
        // 门洞位置 840..1040，门楣底 y=160；守点越接近结束、或关门数数时重型闸门缓缓降下
        let closeFrac = 0.08;
        if (p.phase === "gate-hold") {
            closeFrac = 0.08 + 0.36 * Math.min(1, p.gateTick / Math.max(1, g.holdTicks));
        } else if (p.phase === "gate-send") {
            closeFrac = 0.44;
        } else if (p.phase === "gate-count") {
            closeFrac = 0.44 + 0.56 * Math.min(1, p.countTick / 360);
        } else if (p.phase === "gate-walk" || p.phase === "gate-wait" || p.phase === "gate-hand") {
            closeFrac = 1.0;
        }
        const gx0 = cam.sx(848);
        const gx1 = cam.sx(1032);
        const topY = cam.sy(160);
        const botY = cam.sy(160 * (1 - closeFrac));
        const shutterW = gx1 - gx0;
        const shutterH = topY - botY;
        if (shutterH > 2) {
            fillVGradRect(fgDraw, gx0, botY, shutterW, shutterH, toColor(PALETTE.steelDark), toColor(PALETTE.steelMid));
            // 分排木闸条平铺，避免将横向 cover_wood 暴力拉伸成竖门
            const rows = Math.max(1, Math.min(6, Math.ceil(shutterH / Math.max(18, shutterW / 2.6))));
            const rowH = shutterH / rows;
            for (let r = 0; r < rows; r++) {
                assets.tryPlace("cover_wood", "gate_shutter_" + r, (gx0 + gx1) * 0.5, botY + r * rowH,
                    shutterW, rowH + 0.5, { layer: 6 });
            }
        }
        // 门洞外溢的冷月光缝（送别与未关门前，象征城外的生路）
        if (closeFrac < 0.98) {
            const gapH = Math.max(8, botY - cam.sy(0));
            const pulse = 0.8 + 0.2 * Math.sin(time * 2.5);
            fillVGradRect(fgGlow, gx0, cam.sy(0), gx1 - gx0, gapH, Color(140, 210, 255, Math.round(52 * pulse)), Color(80, 160, 230, 0));
        }
    }

    private drawTowerStructure(
        fgDraw: DrawNode.Type,
        fgGlow: DrawNode.Type,
        assets: AssetSlotHost,
        x0: number, y0: number, sw: number, sh: number,
        s: SolidSpec, p: Play, cam: CameraDirector, time: number,
    ): void {
        fillVGradRect(fgDraw, x0, y0, sw, sh, Color(15, 21, 34, 255), Color(32, 44, 66, 255));
        fgDraw.drawRect(Rect(x0, y0, sw, sh), Color(0, 0, 0, 0), 1.4, toColor(PALETTE.rimSilver, 165));

        if (s.label.indexOf("塔身") >= 0) {
            this.tileMasonry(assets, s, x0, y0, sw, sh);
            // 纪念碑式北塔墙面：竖向石肋、横梁与狭长暖光观察窗缝
            const ribs = 4;
            let r = 1;
            for (r = 1; r < ribs; r++) {
                const rx = x0 + (sw * r) / ribs;
                fgDraw.drawSegment(Vec2(rx, y0), Vec2(rx, y0 + sh), 2, Color(10, 15, 24, 210));
                fgDraw.drawSegment(Vec2(rx + 2, y0), Vec2(rx + 2, y0 + sh), 1, Color(68, 86, 114, 130));
            }
            // 横向石砌分层线
            const bands = 4;
            let b = 1;
            for (b = 1; b < bands; b++) {
                const by = y0 + (sh * b) / bands;
                fgDraw.drawSegment(Vec2(x0 + 4, by), Vec2(x0 + sw - 4, by), 1.2, Color(52, 68, 92, 135));
            }
            // 塔壁狭长暖灯观察窗
            const slitX = s.x < 400 ? x0 + sw * 0.62 : x0 + sw * 0.34;
            const slitY = y0 + sh * 0.56;
            const slitH = sh * 0.22;
            fgDraw.drawRect(Rect(slitX - 5, slitY, 10, slitH), Color(8, 12, 20, 245), 1.2, toColor(PALETTE.amberDim, 190));
            fgGlow.drawRect(Rect(slitX - 2, slitY + 4, 4, slitH - 8), toColor(PALETTE.amber, 190));
            fillRadialGlow(fgGlow, slitX, slitY + slitH * 0.5, 44, slitH * 0.7, Color(255, 206, 128, 52), Color(255, 180, 86, 0), 14);
        }

        // 门楣下方温暖圣殿灯火（开门时灯光骤然敞开铺满门廊！）
        if (s.label.indexOf("门楣") >= 0) {
            const opened = p.towerDoorOpen
                || p.phase === "tower-enter"
                || p.phase === "tower-desk"
                || p.phase === "tower-given"
                || p.phase === "tower-end";
            const cx = x0 + sw * 0.5;
            const lampY = y0 - 8;
            const doorHeight = y0 - Math.max(0, y0 - sh * 3.8);
            if (!opened) {
                assets.tryPlace("prop_tower_door", "tower_door", cx, y0 - doorHeight, sw, doorHeight, { layer: 2 });
            }
            assets.tryPlace("prop_lantern", "tower_lantern", cx + sw * 0.43, lampY - sh * 0.36,
                sw * 0.17, sh * 0.84, { layer: 3 });
            const pulse = 0.85 + 0.15 * Math.sin(time * 3);
            const alpha = opened ? 58 : 42;
            // 门框重型立柱与门板纹理
            fgDraw.drawSegment(Vec2(x0 + 4, y0), Vec2(x0 + 4, y0 - sh * 3.8), 4, Color(42, 52, 70, 255));
            fgDraw.drawSegment(Vec2(x0 + sw - 4, y0), Vec2(x0 + sw - 4, y0 - sh * 3.8), 4, Color(42, 52, 70, 255));
            fgDraw.drawSegment(Vec2(x0, y0), Vec2(x0 + sw, y0), 2.5, toColor(PALETTE.amber, 210));
            // 门洞暖光溢出（克制暖黄透雾，避免加法混合过曝惨白）
            fillVGradRect(
                fgGlow,
                x0 + 6,
                y0 - sh * 3.8,
                sw - 12,
                sh * 3.8,
                Color(246, 196, 118, Math.round((opened ? alpha : alpha * 0.35) * pulse)),
                Color(246, 206, 142, opened ? 74 : 38),
            );
            fillRadialGlow(fgGlow, cx, lampY, opened ? 78 : 54, opened ? 72 : 52, Color(252, 218, 152, Math.round(92 * pulse)), Color(255, 180, 86, 0), 18);
            fgDraw.drawCircle(Vec2(cx, lampY), 4.5, toColor(PALETTE.amberCore));

            // 门开后渲染值夜室木案、守卒剪影、油灯、登记簿与渐进交物（针套 / 指南针 / 纸条）
            if (opened) {
                const deskCx = cam.sx(p.ox + 605);
                const groundY = cam.sy(0);
                const deskW = cam.len(84);
                const deskH = cam.len(34);
                const deskTop = groundY + deskH;
                const writing = p.deskHold >= 24 || p.towerHanded;
                // 值夜室暖光背景
                fillRadialGlow(fgGlow, deskCx, deskTop + cam.len(26), cam.len(96), cam.len(74),
                    Color(255, 198, 114, Math.round(52 * pulse)), Color(255, 168, 72, 0), 16);
                // 值夜守卒手绘精灵（立于木案右后方；交物后切换伏案登记姿态）
                const guardX = deskCx + cam.len(26);
                const guardClip = writing
                    ? "assets/art/actors_extra.clip|tower_guard_write"
                    : "assets/art/actors_extra.clip|tower_guard_lantern";
                if (!assets.tryPlacePath(guardClip, "tower_guard_npc", guardX, groundY, cam.len(54), cam.len(84), {
                    anchorX: 0.44,
                    anchorY: 0,
                    preserveAspect: true,
                    facing: -1,
                    opacity: 0.96,
                    layer: 3,
                })) {
                    fgDraw.drawRect(Rect(guardX - cam.len(11), groundY, cam.len(22), cam.len(68)), Color(34, 42, 54, 240));
                    fgDraw.drawCircle(Vec2(guardX, groundY + cam.len(76)), cam.len(9.5), Color(42, 50, 62, 245));
                }
                // 木案本体与案面（优先用透明镂空桌腿 prop_table，保证守卒鞋靴自然可见无暗板遮挡）
                if (!assets.tryPlace("prop_table", "tower_guard_desk", deskCx, groundY, deskW * 1.06, deskH * 1.04, {
                    color: Color(214, 188, 158, 255),
                    opacity: 0.98,
                    layer: 4,
                })) {
                    fgDraw.drawRect(Rect(deskCx - deskW * 0.5, groundY, cam.len(6), deskH), Color(78, 52, 34, 255));
                    fgDraw.drawRect(Rect(deskCx + deskW * 0.5 - cam.len(6), groundY, cam.len(6), deskH), Color(78, 52, 34, 255));
                    fgDraw.drawRect(Rect(deskCx - deskW * 0.52, deskTop - cam.len(6), deskW * 1.04, cam.len(8)), Color(108, 74, 46, 255), 1, Color(148, 108, 68, 220));
                }
                // 案头摊开的收籍薄册；仅伏案写簿时案角置油灯，提灯立守时直接以手中纸灯作光源防重灯
                fgDraw.drawRect(Rect(deskCx + cam.len(4), deskTop + cam.len(1), cam.len(22), cam.len(4.5)), Color(232, 222, 198, 245));
                if (writing) {
                    assets.tryPlace("prop_lantern", "tower_desk_lamp", deskCx + cam.len(34), deskTop + cam.len(10), cam.len(14), cam.len(20), { layer: 5 });
                    fillRadialGlow(fgGlow, deskCx + cam.len(34), deskTop + cam.len(12), cam.len(24), cam.len(22), Color(255, 214, 134, Math.round(88 * pulse)), Color(255, 180, 86, 0), 12);
                } else {
                    fillRadialGlow(fgGlow, deskCx + cam.len(3), deskTop + cam.len(18), cam.len(30), cam.len(28), Color(255, 214, 134, Math.round(78 * pulse)), Color(255, 180, 86, 0), 12);
                }
                // 渐进交物视觉（12 拍针套、24 拍指南针与纸条）
                if (p.deskHold >= 12 || p.towerHanded) {
                    if (!assets.tryPlacePath("assets/art/cutscene_cuff_rig.clip|needle_pouch_compass", "tower_desk_pouch", deskCx - cam.len(22), deskTop + cam.len(8), cam.len(18), cam.len(18), {
                        anchorX: 0.5,
                        anchorY: 0.5,
                        smooth: true,
                        layer: 5,
                    })) {
                        fgDraw.drawRect(Rect(deskCx - cam.len(28), deskTop + cam.len(2), cam.len(14), cam.len(6)), Color(156, 62, 48, 245));
                    }
                }
                if (writing) {
                    fgDraw.drawRect(Rect(deskCx - cam.len(6), deskTop + cam.len(2), cam.len(10), cam.len(3)), Color(236, 228, 206, 240));
                }
            }
        }
    }

    private drawGrassCluster(
        fgDraw: DrawNode.Type,
        fgGlow: DrawNode.Type,
        x0: number, y0: number, sw: number, sh: number,
        playerX: number, centerWorldX: number, time: number,
    ): void {
        // 丰茂及腰深青芦苇草丛（同时自然包裹踩在草丛上方的角色脚踝，消除悬空感）
        const blades = Math.max(12, Math.floor(sw / 8));
        const nearPlayer = Math.abs(playerX - centerWorldX) < 62;
        let k = 0;
        for (k = 0; k < blades; k++) {
            const t = (k + 0.5) / blades;
            const bx = x0 + sw * t;
            const hRatio = 0.78 + 0.52 * hash01(k * 17.3 + x0 * 0.01);
            const bh = sh * hRatio * 1.95;
            const sway = Math.sin(time * 2.1 + k * 0.8) * 6 + (nearPlayer ? (t < 0.5 ? -9 : 9) : 0);
            const col = (k & 1) === 0 ? Color(20, 58, 54, 235) : Color(34, 88, 76, 240);
            fgDraw.drawPolygon([
                Vec2(bx - 7, y0),
                Vec2(bx + 7, y0),
                Vec2(bx + sway, y0 + bh),
            ], col);
        }
        if (nearPlayer) {
            fgGlow.drawSegment(Vec2(x0, y0 + 2), Vec2(x0 + sw, y0 + 2), 2.0, toColor(PALETTE.emerald, 145));
        }
    }

    private drawArch(
        draw: DrawNode.Type,
        assets: AssetSlotHost,
        p: Play,
        cam: CameraDirector,
    ): void {
        const a = p.room.arch;
        if (p.room.key !== "outside" || a.h <= 0 || a.x1 <= a.x0) {
            return;
        }
        const x0 = cam.sx(a.x0);
        const x1 = cam.sx(a.x1);
        const y0 = cam.sy(a.y);
        const y1 = cam.sy(a.y + a.h);
        const cx = (x0 + x1) * 0.5;
        const aw = x1 - x0;
        const ah = y1 - y0;
        draw.drawRect(Rect(x0, y0, aw, ah + cam.len(8)), Color(13, 15, 20, 242));
        if (!assets.tryPlace("fe_outside_arch", "outside_arch_vault", cx, y0, aw + cam.len(24), ah + cam.len(22), { layer: 2 })) {
            draw.drawRect(Rect(x0 - cam.len(7), y0, cam.len(7), ah), Color(62, 63, 67, 255));
            draw.drawRect(Rect(x1, y0, cam.len(7), ah), Color(72, 72, 74, 255));
        }
        // 城外板车未入窝时，在拱口内绘制连至上层板车的像素阻挡木栓，入窝后自动收回
        if (!p.cartDocked) {
            const bx0 = cam.sx(Math.max(a.x0 + 4, p.cartAxle - 18));
            const bx1 = cam.sx(Math.min(a.x1 - 4, p.cartAxle + 18));
            if (bx1 > bx0 + 4) {
                const deckY = cam.sy(p.room.cart.baseY);
                assets.tryPlace("fe_pillar_wood", "outside_arch_bolt", (bx0 + bx1) * 0.5, y0 + 2, bx1 - bx0, ah - 2, { layer: 3 });
                draw.drawSegment(Vec2((bx0 + bx1) * 0.5, y1), Vec2((bx0 + bx1) * 0.5, deckY), 2.4, Color(96, 102, 110, 220));
            }
        }
    }
}
