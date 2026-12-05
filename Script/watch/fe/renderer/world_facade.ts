/**
 * 1:1 世界空间明代建筑立面与室内剖面屋顶渲染器（WorldFacadeRenderer）。
 *
 * 彻底取代旧版“全屏 16:9 静图仅 8% 缓滚”的贴纸背景，将城西民居、院墙月亮门、
 * 集市铺面、染布行、三间石牌楼、候检院、军粮棚、北城门与城外北塔山道按真实
 * 人房比例（周戍 88u vs 门洞 110u / 屋檐 195u / 城墙 280u）以 parallax=1.0 锚死在
 * 2.5D 路面后缘 `backRoadY` 上，配合共享远景天幕（西城火光、冷月、远方渐近北塔微灯）
 * 与进出室内的剖面屋顶淡入淡出，实现“不看文字一眼认出在哪、从屋里走进集市再到城门”。
 */

import { Color, DrawNode, Rect, Vec2 } from "Dora";
import { Play } from "Script/watch/play";
import { CameraDirector } from "Script/watch/fe/camera";
import { AssetSlotHost } from "Script/watch/fe/assets";
import { PALETTE, fillRadialGlow, fillVGradRect, toColor } from "Script/watch/fe/theme";

export interface FacadeSegment {
    id: string;
    clip: string;
    worldX: number;
    worldW: number;
    worldH: number;
    /** 可选水平翻转，避免相邻同源贴图雷同 */
    facing?: number;
    /** 微调暗度/氛围着色 */
    tint?: Color.Type;
    /** 固定锚定的暖灯发光点（相对本段 worldX 偏移与距地高度） */
    lanterns?: { dx: number; dy: number; radius: number; warm?: boolean }[];
}

export interface CutawayInteriorZone {
    id: string;
    x0: number;
    x1: number;
    roofH: number;
    eaveY: number;
    label: string;
}

/** 第一幕无缝古城（city_night，0..7200）1:1 建筑立面序列 */
const CITY_NIGHT_FACADES: FacadeSegment[] = [
    // Zone 0: 周家后屋（室内剖面，x=0..640）+ 后院砖墙月亮门（x=640..960）
    {
        id: "cn_house",
        clip: "assets/art/world_facades.clip|facade_prologue",
        worldX: 0,
        worldW: 640,
        worldH: 268,
        lanterns: [{ dx: 452, dy: 142, radius: 66, warm: true }],
    },
    {
        id: "cn_courtyard",
        clip: "assets/art/world_facades.clip|facade_courtyard",
        worldX: 640,
        worldW: 320,
        worldH: 230,
        lanterns: [{ dx: 158, dy: 118, radius: 52, warm: true }],
    },
    // Zone 1: 城西集市铺面（960..1560）→ 集市布行与染布架（1560..2180）→ 集市东巷（2180..2740）
    {
        id: "cn_market_west",
        clip: "assets/art/world_facades.clip|facade_street",
        worldX: 960,
        worldW: 600,
        worldH: 248,
        lanterns: [
            { dx: 72, dy: 108, radius: 46, warm: true },
            { dx: 302, dy: 104, radius: 50, warm: true },
            { dx: 554, dy: 108, radius: 46, warm: true },
        ],
    },
    {
        id: "cn_drygoods",
        clip: "assets/art/world_facades.clip|facade_drygoods",
        worldX: 1560,
        worldW: 620,
        worldH: 268,
        lanterns: [
            { dx: 215, dy: 96, radius: 62, warm: true },
            { dx: 575, dy: 112, radius: 54, warm: true },
        ],
    },
    {
        id: "cn_market_east",
        clip: "assets/art/world_facades.clip|facade_street",
        worldX: 2180,
        worldW: 560,
        worldH: 244,
        facing: -1,
        tint: Color(230, 232, 240, 255),
        lanterns: [
            { dx: 278, dy: 102, radius: 46, warm: true },
        ],
    },
    // Zone 2A: 三间石牌楼过道（2740..3320）→ 候检院与城垛木吊（3320..3880）
    {
        id: "cn_archway",
        clip: "assets/art/world_facades.clip|facade_archway",
        worldX: 2740,
        worldW: 580,
        worldH: 286,
        lanterns: [
            { dx: 156, dy: 106, radius: 50, warm: true },
            { dx: 424, dy: 106, radius: 50, warm: true },
        ],
    },
    {
        id: "cn_checkpoint",
        clip: "assets/art/world_facades.clip|facade_checkpoint",
        worldX: 3320,
        worldW: 560,
        worldH: 258,
        lanterns: [
            { dx: 318, dy: 112, radius: 52, warm: true },
            { dx: 528, dy: 104, radius: 44, warm: true },
        ],
    },
    // Zone 2B: 军粮棚室内剖面（3880..5340，两跨大木梁与月光破瓦）
    {
        id: "cn_granary_w",
        clip: "assets/art/world_facades.clip|facade_granary",
        worldX: 3880,
        worldW: 730,
        worldH: 268,
        lanterns: [
            { dx: 124, dy: 122, radius: 48, warm: true },
            { dx: 454, dy: 112, radius: 52, warm: true },
        ],
    },
    {
        id: "cn_granary_e",
        clip: "assets/art/world_facades.clip|facade_granary",
        worldX: 4610,
        worldW: 730,
        worldH: 268,
        facing: -1,
        tint: Color(238, 236, 232, 255),
        lanterns: [
            { dx: 266, dy: 112, radius: 52, warm: true },
            { dx: 604, dy: 122, radius: 48, warm: true },
        ],
    },
    // Zone 3: 城墙马道过渡（5340..5880）→ 北城门与城楼（5880..6840，门洞中心正好落于 x=6620！）→ 城外山脊远景（6840..7360）
    {
        id: "cn_rampart",
        clip: "assets/art/world_facades.clip|facade_checkpoint",
        worldX: 5340,
        worldW: 540,
        worldH: 266,
        facing: -1,
        tint: Color(216, 210, 220, 255),
        lanterns: [{ dx: 210, dy: 108, radius: 48, warm: true }],
    },
    {
        id: "cn_north_gate",
        clip: "assets/art/world_facades.clip|facade_gate",
        worldX: 5880,
        worldW: 960,
        worldH: 332,
        lanterns: [
            { dx: 82, dy: 254, radius: 92, warm: true },
            { dx: 492, dy: 248, radius: 74, warm: true },
        ],
    },
    {
        id: "cn_outside_peek",
        clip: "assets/art/world_facades.clip|facade_ridge",
        worldX: 6840,
        worldW: 540,
        worldH: 256,
    },
];

const CITY_NIGHT_INTERIORS: CutawayInteriorZone[] = [
    { id: "house", x0: 0, x1: 640, roofH: 112, eaveY: 174, label: "周家后屋" },
    { id: "granary", x0: 3880, x1: 5340, roofH: 118, eaveY: 168, label: "军粮棚" },
];

/** 第二幕男主线连续北山道（north_road，0..5600）1:1 建筑与山道立面序列 */
const NORTH_ROAD_FACADES: FacadeSegment[] = [
    // Segment A: 城外残坊与古松石坡（0..1900）
    {
        id: "nr_out_1",
        clip: "assets/art/world_facades.clip|facade_ridge",
        worldX: -60,
        worldW: 680,
        worldH: 262,
    },
    {
        id: "nr_out_2",
        clip: "assets/art/world_facades.clip|facade_ridge",
        worldX: 620,
        worldW: 660,
        worldH: 258,
        facing: -1,
        tint: Color(235, 240, 248, 255),
    },
    {
        id: "nr_out_3",
        clip: "assets/art/world_facades.clip|facade_ridge",
        worldX: 1280,
        worldW: 640,
        worldH: 260,
    },
    // Segment B: 山腰暖灯避风棚与工台（1900..3600）
    {
        id: "nr_mid_l",
        clip: "assets/art/world_facades.clip|facade_ridge",
        worldX: 1920,
        worldW: 580,
        worldH: 254,
        facing: -1,
    },
    {
        id: "nr_shelter",
        clip: "assets/art/world_facades.clip|facade_shelter",
        worldX: 2500,
        worldW: 440,
        worldH: 238,
        lanterns: [{ dx: 220, dy: 128, radius: 96, warm: true }],
    },
    {
        id: "nr_mid_r",
        clip: "assets/art/world_facades.clip|facade_ridge",
        worldX: 2940,
        worldW: 680,
        worldH: 260,
    },
    // Segment C: 危崖破晓与北塔石阶（3600..5660）
    {
        id: "nr_cliff_1",
        clip: "assets/art/world_facades.clip|facade_ridge",
        worldX: 3620,
        worldW: 680,
        worldH: 268,
        facing: -1,
        tint: Color(242, 236, 230, 255),
    },
    {
        id: "nr_cliff_2",
        clip: "assets/art/world_facades.clip|facade_ridge",
        worldX: 4300,
        worldW: 680,
        worldH: 274,
        tint: Color(248, 238, 224, 255),
    },
    {
        id: "nr_cliff_3",
        clip: "assets/art/world_facades.clip|facade_ridge",
        worldX: 4980,
        worldW: 720,
        worldH: 282,
        facing: -1,
        tint: Color(255, 242, 224, 255),
    },
];

/** 室内与室外衔接门洞框（在世界空间绘制实木门框与门槛，消除建筑拼接硬边） */
const CITY_NIGHT_THRESHOLDS: { x: number; h: number; arch: boolean }[] = [
    { x: 640, h: 176, arch: false },   // 周家后屋出院门
    { x: 3880, h: 184, arch: false },  // 候检院进军粮棚侧门
    { x: 5340, h: 192, arch: true },   // 军粮棚出北城门广场
];

export class WorldFacadeRenderer {
    /** 每个室内剖面区域的屋顶覆盖透明度（0=玩家在屋内完全掀开；0.90=玩家在屋外合拢屋顶） */
    private roofAlphas: Record<string, number> = {
        house: 0,
        granary: 0.9,
    };

    supports(roomKey: string): boolean {
        return roomKey === "city_night" || roomKey === "north_road";
    }

    /** 绘制 L0 共享远景天幕（冷月、西城余火、渐近北塔孤灯）与 L1 1:1 世界空间建筑立面 */
    drawBackdrop(
        bgDraw: DrawNode.Type,
        bgGlow: DrawNode.Type,
        backdropArt: AssetSlotHost,
        p: Play,
        cam: CameraDirector,
        time: number,
    ): boolean {
        const key = p.room.key;
        if (!this.supports(key)) {
            return false;
        }
        const w = cam.viewW;
        const h = cam.viewH;
        const span = Math.max(1, p.room.maxX - p.room.minX);
        const prog = Math.max(0, Math.min(1, (cam.x - p.room.minX) / span));
        const backRoadY = cam.sy(0, p.room.depth !== undefined ? p.room.depth.max : 0);

        // 1. L0 共享渐变夜空 / 破晓天幕
        const isDawn = key === "north_road" ? Math.max(0, (prog - 0.55) / 0.45) : 0;
        const skyTop = Color(
            Math.round(8 + isDawn * 20),
            Math.round(13 + isDawn * 22),
            Math.round(24 + isDawn * 26),
            255,
        );
        const skyMid = Color(
            Math.round(17 + isDawn * 48),
            Math.round(26 + isDawn * 36),
            Math.round(44 + isDawn * 28),
            255,
        );
        const skyHorizon = Color(
            Math.round(26 + isDawn * 76),
            Math.round(35 + isDawn * 50),
            Math.round(52 + isDawn * 24),
            255,
        );
        const splitY = Math.max(backRoadY + 12, h * 0.46);
        fillVGradRect(bgDraw, 0, splitY, w, h - splitY, skyMid, skyTop);
        fillVGradRect(bgDraw, 0, 0, w, splitY, skyHorizon, skyMid);

        // 2. 西城战火微光（左侧远景，城内愈近城西愈明、出城后渐远）
        const fireStrength = key === "city_night"
            ? (0.55 + 0.35 * (1 - prog) + (prog > 0.72 ? 0.38 : 0))
            : Math.max(0.08, 0.42 * (1 - prog));
        const firePulse = 0.88 + 0.12 * Math.sin(time * 2.3);
        fillRadialGlow(
            bgGlow,
            w * (key === "city_night" && prog > 0.72 ? 0.22 : 0.14),
            backRoadY + h * 0.18,
            w * 0.36,
            h * 0.30,
            Color(178, 66, 36, Math.round(42 * fireStrength * firePulse)),
            Color(120, 32, 18, 0),
            16,
        );

        // 3. 共享冷月（极慢视差 0.04，走出周家屋檐后始终悬在头顶）
        const moonX = w * (0.34 - prog * 0.12);
        const moonY = h * (0.78 + isDawn * 0.06);
        const moonR = Math.max(18, h * 0.040);
        const moonAlpha = Math.round(215 * (1 - isDawn * 0.45));
        fillRadialGlow(
            bgGlow,
            moonX,
            moonY,
            moonR * 4.8,
            moonR * 4.8,
            Color(148, 178, 212, Math.round(30 * (1 - isDawn * 0.4))),
            Color(18, 30, 52, 0),
            16,
        );
        bgDraw.drawCircle(Vec2(moonX, moonY), moonR, Color(224, 234, 244, moonAlpha));

        // 4. 远山轮廓与渐近的「北塔微灯」（让玩家从出周家门起就能看见远方最终去处）
        const towerScale = key === "north_road"
            ? (0.78 + prog * 0.72)
            : (0.46 + prog * 0.36);
        const towerSx = w * (key === "north_road" ? (0.86 - prog * 0.10) : (0.88 - prog * 0.06));
        const towerSy = backRoadY + h * (key === "north_road" ? 0.18 : 0.24);
        const tw = 116 * towerScale;
        const th = 148 * towerScale;
        backdropArt.tryPlacePath(
            "assets/art/diorama_cutouts.clip|north_tower_distant",
            "wf_distant_tower",
            towerSx,
            towerSy,
            tw,
            th,
            {
                anchorX: 0.5,
                anchorY: 0,
                preserveAspect: true,
                opacity: key === "north_road" ? 0.82 : 0.56,
                layer: 0,
            },
        );
        // 北塔西窗一豆暖灯（恒定微闪，不炫光、却一眼可辨）
        const lampX = towerSx + tw * 0.02;
        const lampY = towerSy + th * 0.72;
        const lampPulse = 0.82 + 0.18 * Math.sin(time * 2.8);
        fillRadialGlow(
            bgGlow,
            lampX,
            lampY,
            18 * towerScale,
            18 * towerScale,
            Color(248, 198, 114, Math.round(92 * lampPulse)),
            Color(248, 180, 90, 0),
            10,
        );
        bgDraw.drawRect(
            Rect(lampX - 2 * towerScale, lampY - 2.5 * towerScale, 4 * towerScale, 5 * towerScale),
            Color(255, 226, 158, 235),
        );

        // 5. L1 1:1 世界空间建筑立面（严格按世界坐标与路面后缘锚定，parallax = 1.0）
        const list = key === "city_night" ? CITY_NIGHT_FACADES : NORTH_ROAD_FACADES;
        const halfViewWorld = (w * 0.5) / Math.max(0.1, cam.ppu) + 280;
        const visLeft = cam.x - halfViewWorld;
        const visRight = cam.x + halfViewWorld;
        const baseY = backRoadY - cam.len(6);

        let i = 0;
        for (i = 0; i < list.length; i++) {
            const seg = list[i];
            if (seg.worldX + seg.worldW < visLeft || seg.worldX > visRight) {
                continue;
            }
            const sx = cam.sx(seg.worldX);
            const sw = cam.len(seg.worldW + 2);
            const sh = cam.len(seg.worldH);
            const anchorX = seg.facing === -1 ? 1 : 0;
            backdropArt.tryPlacePath(
                seg.clip,
                seg.id,
                sx,
                baseY,
                sw,
                sh,
                {
                    anchorX,
                    anchorY: 0,
                    preserveAspect: false,
                    facing: seg.facing ?? 1,
                    color: seg.tint,
                    opacity: 1,
                    layer: 2,
                },
            );
            // 锚定在建筑立面上的微暖油灯晕光（随世界滚动，彻底消除贴纸感）
            if (seg.lanterns !== undefined) {
                let li = 0;
                for (li = 0; li < seg.lanterns.length; li++) {
                    const lt = seg.lanterns[li];
                    const lx = cam.sx(seg.worldX + lt.dx);
                    const ly = baseY + cam.len(lt.dy);
                    const r = cam.len(lt.radius);
                    const fl = 0.86 + 0.14 * Math.sin(time * 3.1 + seg.worldX * 0.02 + li * 1.9);
                    fillRadialGlow(
                        bgGlow,
                        lx,
                        ly,
                        r,
                        r,
                        Color(238, 158, 72, Math.round(44 * fl)),
                        Color(238, 128, 42, 0),
                        12,
                    );
                }
            }
        }

        // 6. 室内外实木/青砖门框过渡柱（消除不同立面拼接硬边）
        if (key === "city_night") {
            let ti = 0;
            for (ti = 0; ti < CITY_NIGHT_THRESHOLDS.length; ti++) {
                const thd = CITY_NIGHT_THRESHOLDS[ti];
                if (thd.x + 80 < visLeft || thd.x - 80 > visRight) {
                    continue;
                }
                const tx = cam.sx(thd.x);
                const pw = cam.len(16);
                const ph = cam.len(thd.h);
                // 厚重暗木门柱与檐口过梁，形成真实的“迈出门槛”视觉锚点
                bgDraw.drawRect(Rect(tx - pw * 0.5, baseY, pw, ph), Color(32, 22, 16, 250), 1.0, Color(10, 8, 8, 255));
                bgDraw.drawRect(Rect(tx - pw * 1.4, baseY + ph - cam.len(14), pw * 2.8, cam.len(14)), Color(40, 26, 18, 250), 1.0, Color(12, 9, 8, 255));
            }
        }

        // 7. 路面后缘极轻月雾接地（使立面墙脚自然坐实于 2.5D 石板路）
        fillVGradRect(bgGlow, 0, backRoadY - 4, w, h * 0.10, Color(38, 48, 66, 26), Color(38, 48, 66, 0));
        return true;
    }

    /**
     * L4 室内剖面屋顶淡入淡出：
     * 玩家在屋内时屋顶自动掀开（alpha → 0）露清室内陈设；走出门外后缓缓合拢为青瓦屋顶，
     * 回头望去能清晰看到刚刚走出的屋舍与军粮棚轮廓。
     */
    drawInteriorCutaways(
        overlayDraw: DrawNode.Type,
        worldArt: AssetSlotHost,
        p: Play,
        cam: CameraDirector,
        dt: number,
    ): void {
        if (p.room.key !== "city_night") {
            return;
        }
        const px = p.player.x;
        const backRoadY = cam.sy(0, p.room.depth !== undefined ? p.room.depth.max : 0);
        const halfViewWorld = (cam.viewW * 0.5) / Math.max(0.1, cam.ppu) + 220;
        const visLeft = cam.x - halfViewWorld;
        const visRight = cam.x + halfViewWorld;

        let i = 0;
        for (i = 0; i < CITY_NIGHT_INTERIORS.length; i++) {
            const z = CITY_NIGHT_INTERIORS[i];
            const inside = px >= z.x0 - 20 && px <= z.x1 + 18;
            const target = inside ? 0.0 : 0.88;
            const cur = this.roofAlphas[z.id] ?? target;
            const next = cur + (target - cur) * Math.min(1, dt * 4.2);
            this.roofAlphas[z.id] = next;

            if (next <= 0.02 || z.x1 < visLeft || z.x0 > visRight) {
                continue;
            }
            const sx0 = cam.sx(z.x0);
            const sw = cam.len(z.x1 - z.x0);
            const roofBottomY = backRoadY + cam.len(z.eaveY);
            const roofH = cam.len(z.roofH);

            // 下半截轻微暗化室内剖面（仍隐约透出屋里轮廓，保留空间记忆）
            overlayDraw.drawRect(
                Rect(sx0, backRoadY - cam.len(6), sw, cam.len(z.eaveY + 8)),
                Color(12, 16, 26, Math.round(115 * next)),
            );
            // 顶部瓦顶屋盖
            worldArt.tryPlacePath(
                "assets/art/world_facades.clip|facade_cutaway_roof",
                "wf_roof_" + z.id,
                sx0,
                roofBottomY,
                sw,
                roofH,
                {
                    anchorX: 0,
                    anchorY: 0,
                    preserveAspect: false,
                    opacity: next,
                    layer: 22,
                },
            );
        }
    }
}
