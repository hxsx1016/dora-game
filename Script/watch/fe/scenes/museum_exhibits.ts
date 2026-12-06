/**
 * 《向西守望》现代宁村海防抗战纪念展厅 · 展品陈列与观展特写卡模块。
 *
 * 严格对齐 `assets/art/bg_museum_hall.png`（铺设范围 worldX = -100..1460，底线 floorY = 148）实测锚点：
 * - 展位 01（x = 113）：左幅《东南海防舆图》挂画 + 航海测绘展签
 * - 展位 02（x = 283）：左墙留白间独立玻璃展柜（明代鸟铳、海防藤牌、军粮棚/城外旧红布）
 * - 展位 03（x = 456）：中幅《宁村所筑城巡海图》版画（唤醒 `sh_museum_plate_wall`）
 * - 展位 04（x = 638）：大厅正中主玻璃展柜（母亲红布袋、宁村所周氏铜腰牌、家书、六针补线青布袖）
 * - 展位 05（x = 810）：右幅《北塔西窗夜灯》版画（唤醒 `sh_museum_plate_lamp`）+ 矮台收籍簿玻璃柜
 *
 * 分层纪律：
 * - 展柜底座/背景/文物全部落在 `uiArt` layer -4..-1（严格位于周戍 layer 3 之下），人物自然从展柜前走过；
 * - 观展特写卡底板落在 `uiArt` layer 20..26，高精展品图落在 layer 24，边框与针脚描线落在 `uiInkDraw`（仅镂空边框不遮挡贴图）。
 */

import { Color, DrawNode, Rect, TextAlign, Vec2 } from "Dora";
import { AssetSlotHost } from "Script/watch/fe/assets";
import { ArchiveSnapshot } from "Script/watch/fe/contract";
import { CUFF_PALETTE } from "Script/watch/fe/cutscenes/cuff_shots";
import { TextPool } from "Script/watch/fe/ui/textpool";
import {
    PALETTE,
    drawBlossomDot,
    drawFiligreeCorners,
    drawHairline,
    fillGradQuad,
    fillRadialGlow,
    toColor,
} from "Script/watch/fe/theme";
import { getActiveTarget } from "Script/watch/target";
import { GamepadLayout, InputMode } from "Script/watch/controls_config";

export type MuseumExhibitArtKind =
    | "coastal_map"
    | "garrison_case"
    | "plate_wall"
    | "master_vitrine"
    | "tower_ledger";

export interface MuseumExhibitSpec {
    id: string;
    indexNum: string;
    code: string;
    plaqueLabel: string;
    shortName: string;
    title: string;
    era: string;
    worldX: number;
    reach: number;
    artKind: MuseumExhibitArtKind;
    isMasterCase?: boolean;
    lines: readonly string[];
}

export interface MuseumInspectHitRects {
    panel: Rect.Type;
    prevBtn: Rect.Type;
    nextBtn: Rect.Type;
    closeBtn: Rect.Type;
}

export const MUSEUM_EXHIBITS: readonly MuseumExhibitSpec[] = [
    {
        id: "coastal_map",
        indexNum: "01",
        code: "馆藏 01",
        plaqueLabel: "01 · 东南海防舆图",
        shortName: "海防舆图",
        title: "东南海防舆图与宁村所建置",
        era: "明洪武二十年 · 温州宁村千户所",
        worldX: 113,
        reach: 74,
        artKind: "coastal_map",
        lines: [
            "洪武二十年，信国公汤和奉诏筑温州宁村所城，",
            "扼浙南江海要冲，置兵房、水门与北路望塔。",
            "白日晒网补桶，入夜登城望海；同一道海塘，",
            "自明初卫所烽烟一路守至近现代浙南海防抗战。",
        ],
    },
    {
        id: "garrison_relics",
        indexNum: "02",
        code: "馆藏 02",
        plaqueLabel: "02 · 守城器物与旧红布",
        shortName: "守城器物",
        title: "明代守城鸟铳、藤牌与旧红布",
        era: "明代海防遗存 · 军粮棚与城外栈台",
        worldX: 283,
        reach: 74,
        artKind: "garrison_case",
        lines: [
            "柜内陈列明式火绳鸟铳残件、藤牌与旧红布。",
            "红布边角犹存细密补针，昔年城内军粮棚与",
            "城外检修板车柄上皆系此布——危夜出城时，",
            "认准这抹暗红借势推车，替孩子护出一条生道。",
        ],
    },
    {
        id: "ming_fort_print",
        indexNum: "03",
        code: "馆藏 03",
        plaqueLabel: "03 · 筑城巡海版画",
        shortName: "筑城版画",
        title: "《宁村所筑城巡海图》木刻版画",
        era: "宋明雕版复刻 · 浙南海防史迹",
        worldX: 456,
        reach: 74,
        artKind: "plate_wall",
        lines: [
            "据浙南地方志与海防图谱复刻。灰砖所城依山",
            "临海，十字街、牌楼与候检院串联城中南北。",
            "画中无名戍卒与渔户军户并肩守海；岁月更迭，",
            "近现代烽火再起时，仍有人彻夜望海不退。",
        ],
    },
    {
        id: "waist_token_case",
        indexNum: "04",
        code: "馆藏 04",
        plaqueLabel: "04 · 宁村所铜腰牌",
        shortName: "铜腰牌展柜",
        title: "宁村所周氏铜腰牌、红布袋与补线青袖",
        era: "明初温州宁村所 · 主展柜核心藏品",
        worldX: 638,
        reach: 82,
        artKind: "master_vitrine",
        isMasterCase: true,
        lines: [
            "母亲手缝的暗红布袋，内盛父辈所传",
            "「宁村所周」铜腰牌与一纸泛黄短书；",
            "旁侧平放一截留有六针斜补线的暗靛青布袖。",
            "城破那夜，周戍在倒柜边把布袋递进妹妹掌心，",
            "门后二十声数罢，便成跨夜不灭的信约。",
        ],
    },
    {
        id: "tower_ledger",
        indexNum: "05",
        code: "馆藏 05",
        plaqueLabel: "05 · 北塔夜灯与收籍簿",
        shortName: "北塔收籍簿",
        title: "北塔西窗夜灯版画与收籍簿复刻件",
        era: "明初北山望塔 · 守望史迹陈列",
        worldX: 810,
        reach: 78,
        artKind: "tower_ledger",
        lines: [
            "北山望塔值夜室宣纸收籍簿与西窗油灯版画。",
            "拂晓前，塔中老卒蘸墨落笔，写下「小满」；",
            "那盏挪去西窗的油灯，替未归之人亮到天明。",
            "附记：末页第二行随归途而定，留待观者印证。",
        ],
    },
];

function placeSolidPanel(
    uiArt: AssetSlotHost,
    id: string,
    cx: number,
    cy: number,
    w: number,
    h: number,
    col: Color.Type,
    opacity: number,
    layer: number,
): boolean {
    return uiArt.tryPlace("ink_frame_mask", id, cx, cy, w, h, {
        color: col,
        opacity,
        layer,
    });
}

/** 在展柜或特写卡内绘制平放折好的「六针补线暗靛青布袖」（不画断手，保持文物实录庄重感）。 */
function drawFoldedPatchedSleeve(
    uiArt: AssetSlotHost,
    uiInkDraw: DrawNode.Type,
    idPrefix: string,
    cx: number,
    cy: number,
    w: number,
    h: number,
    layer: number,
    drawStitches: boolean,
): void {
    placeSolidPanel(uiArt, idPrefix + "_base", cx, cy, w, h, toColor(CUFF_PALETTE.indigoBase), 0.96, layer);
    placeSolidPanel(uiArt, idPrefix + "_fold", cx + w * 0.18, cy + h * 0.04, w * 0.42, h * 0.84, toColor(CUFF_PALETTE.indigoFold), 0.88, layer + 1);
    if (drawStitches) {
        const stitchCol = toColor(CUFF_PALETTE.stitchThread, 220);
        const startX = cx - w * 0.08;
        const stepX = (w * 0.28) / 5;
        let i = 0;
        for (i = 0; i < 6; i++) {
            const sx = startX + i * stepX;
            uiInkDraw.drawSegment(
                Vec2(sx - 1.5, cy - h * 0.22),
                Vec2(sx + 1.5, cy + h * 0.22),
                1.2,
                stitchCol,
            );
        }
    }
}

/** 查找距离玩家最近的展品索引（无命中返回 -1）。 */
export function findNearestExhibit(hallWalkX: number): number {
    let bestIdx = -1;
    let bestDist = 99999;
    let i = 0;
    for (i = 0; i < MUSEUM_EXHIBITS.length; i++) {
        const ex = MUSEUM_EXHIBITS[i];
        const dist = Math.abs(hallWalkX - ex.worldX);
        if (dist <= ex.reach && dist < bestDist) {
            bestDist = dist;
            bestIdx = i;
        }
    }
    return bestIdx;
}

/**
 * 渲染大厅内全部 5 处实体展陈、挂画版画镶嵌、独立玻璃展柜与展签铭牌。
 * 返回本帧可点击的展品屏幕热区（供键鼠/触屏直接点击打开观展卡）。
 */
export function renderMuseumHallExhibits(
    uiDraw: DrawNode.Type,
    uiInkDraw: DrawNode.Type,
    uiArt: AssetSlotHost,
    uiGlow: DrawNode.Type,
    texts: TextPool,
    toScreenX: (hx: number) => number,
    floorY: number,
    w: number,
    h: number,
    nearExhibitIdx: number,
    inspected: Record<string, boolean>,
    inLampTurn: boolean,
    animTime: number,
    paintedHall: boolean,
    suppressOverlays: boolean = false,
): { idx: number; rect: Rect.Type }[] {
    const hitBoxes: { idx: number; rect: Rect.Type }[] = [];
    const breathe = 0.78 + 0.22 * Math.sin(animTime * 2.6);

    // ── 0. 序厅顶部建筑题壁（落在左墙挂画上方留白处，绝不遮压挂画） ──
    const headerSx = toScreenX(116);
    if (headerSx > -220 && headerSx < w + 220) {
        const hw = 252;
        const hh = 56;
        const hy = 556;
        placeSolidPanel(uiArt, "fe06_header_plate", headerSx, hy, hw, hh, Color(16, 20, 27, 255), 0.78, -3);
        if (!suppressOverlays) {
            drawHairline(uiInkDraw, uiArt, "fe06_header_rule", headerSx, hy - 22, hw - 36, PALETTE.amber, 0.42, false, -2);
            texts.put("xs", "宁村海防抗战纪念展厅", headerSx, hy + 10, toColor(PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 1.8, 0.92, 0.10);
            texts.put("xs", "温州宁村 · 明初至近现代守望史迹", headerSx, hy - 11, toColor(PALETTE.amber), 0.5, 0.5, TextAlign.Center, 0.6, 0.80, 0.08);
        }
    }

    // ── 1. 展位 01：左幅《东南海防舆图》挂画（保留原画不被遮挡，画框正下置馆藏展签） ──
    const ex0Sx = toScreenX(113);
    if (ex0Sx > -180 && ex0Sx < w + 180) {
        const active0 = !inLampTurn && !suppressOverlays && nearExhibitIdx === 0;
        if (!suppressOverlays) {
            drawMuseumPlaque(uiArt, uiInkDraw, texts, "ex0", ex0Sx, 234, "01 · 东南海防舆图", active0, inspected["coastal_map"] === true, breathe);
            if (active0) {
                fillRadialGlow(uiGlow, ex0Sx, 385, 118, 128, Color(236, 212, 168, 34), Color(236, 212, 168, 0), 16);
            }
        }
        hitBoxes.push({ idx: 0, rect: Rect(ex0Sx - 98, 214, 196, 286) });
    }

    // ── 2. 展位 02：左墙空挡（x=283）新增独立实体玻璃展柜（明代鸟铳 + 藤牌 + 旧红布） ──
    const ex1Sx = toScreenX(283);
    if (ex1Sx > -180 && ex1Sx < w + 180) {
        const active1 = !inLampTurn && !suppressOverlays && nearExhibitIdx === 1;
        const caseW = 132;
        const pedBottom = 132;
        const pedTop = 242;
        const glassTop = 352;
        const pedH = pedTop - pedBottom;
        const glassH = glassTop - pedTop;

        // 落地微影 + 磨石倒影（layer -4）
        placeSolidPanel(uiArt, "fe06_ex1_shadow", ex1Sx, pedBottom - 4, caseW + 18, 12, Color(6, 8, 12, 255), 0.65, -4);
        // 深青石展柜底座（layer -3）
        placeSolidPanel(uiArt, "fe06_ex1_ped", ex1Sx, pedBottom + pedH * 0.5, caseW, pedH, Color(30, 35, 43, 255), 0.96, -3);
        placeSolidPanel(uiArt, "fe06_ex1_ped_top", ex1Sx, pedTop - 4, caseW - 8, 12, Color(48, 54, 64, 255), 0.94, -2);
        // 玻璃罩内冷调空气底与暗绒托板（layer -2）
        placeSolidPanel(uiArt, "fe06_ex1_glass_bg", ex1Sx, pedTop + glassH * 0.5, caseW - 6, glassH, Color(128, 148, 170, 255), 0.24, -2);
        placeSolidPanel(uiArt, "fe06_ex1_velvet", ex1Sx, pedTop + 10, caseW - 22, 14, Color(20, 24, 31, 255), 0.92, -2);
        // 馆藏实件：明式鸟铳 + 藤牌 + 旧红布（layer -1，人物从展柜前经过）
        uiArt.tryPlace("fe_weapon_echo_gun", "fe06_ex1_gun", ex1Sx - 2, pedTop + 62, 108, 38, {
            angle: -8,
            opacity: 0.96,
            layer: -1,
        });
        uiArt.tryPlace("fe_gear_rattan_shield", "fe06_ex1_shield", ex1Sx - 34, pedTop + 34, 34, 44, {
            opacity: 0.95,
            layer: -1,
        });
        uiArt.tryPlace("fe_red_cloth", "fe06_ex1_cloth", ex1Sx + 30, pedTop + 26, 40, 28, {
            angle: 6,
            opacity: 0.96,
            layer: -1,
        });
        if (!suppressOverlays) {
            // 顶部柔和射灯与玻璃棱线（玻璃线条克制半透明）
            fillRadialGlow(uiGlow, ex1Sx, glassTop - 10, 82, 118, Color(238, 224, 194, active1 ? 66 : 42), Color(200, 180, 142, 0), 14);
            uiInkDraw.drawRect(
                Rect(ex1Sx - (caseW - 6) * 0.5, pedTop, caseW - 6, glassH),
                Color(0, 0, 0, 0),
                1.1,
                Color(190, 206, 224, active1 ? 155 : 108),
            );
            fillGradQuad(
                uiInkDraw,
                ex1Sx - 26, glassTop - 4, Color(224, 238, 252, 26),
                ex1Sx + 8, glassTop - 4, Color(240, 248, 255, 44),
                ex1Sx - 12, pedTop + 4, Color(224, 238, 252, 10),
                ex1Sx - 42, pedTop + 4, Color(224, 238, 252, 0),
            );
            // 底座正面小铜牌
            drawMuseumPlaque(uiArt, uiInkDraw, texts, "ex1", ex1Sx, 192, "02 · 守城器物与旧红布", active1, inspected["garrison_relics"] === true, breathe);
        }
        hitBoxes.push({ idx: 1, rect: Rect(ex1Sx - caseW * 0.5 - 6, pedBottom, caseW + 12, glassTop - pedBottom + 10) });
    }

    // ── 3. 展位 03：中幅《宁村所筑城巡海图》版画（精确嵌在 Frame 2 黑框内口：x=357..555, y=275..515） ──
    const ex2Sx = toScreenX(456);
    if (ex2Sx > -180 && ex2Sx < w + 180) {
        const active2 = !inLampTurn && !suppressOverlays && nearExhibitIdx === 2;
        // 宣纸内衬横向铺满画框内口遮净底图，纵向严守黑框内沿不外溢
        placeSolidPanel(uiArt, "fe06_ex2_mat", ex2Sx, 395, 178, 198, Color(226, 220, 206, 255), 0.96, -4);
        uiArt.tryPlace("sh_museum_plate_wall", "fe06_ex2_plate", ex2Sx, 395, 152, 184, {
            opacity: 0.96,
            layer: -3,
        });
        if (!suppressOverlays) {
            if (active2) {
                fillRadialGlow(uiGlow, ex2Sx, 395, 118, 134, Color(238, 214, 170, 38), Color(238, 214, 170, 0), 16);
            }
            drawMuseumPlaque(uiArt, uiInkDraw, texts, "ex2", ex2Sx, 234, "03 · 筑城巡海版画", active2, inspected["ming_fort_print"] === true, breathe);
        }
        hitBoxes.push({ idx: 2, rect: Rect(ex2Sx - 100, 214, 200, 306) });
    }

    // ── 4. 展位 04：大厅正中主玻璃展柜（精确对齐 bg_museum_hall.png 玻璃柜 x=566..711, cx=638.5, 玻璃 y=248..360） ──
    const ex3Sx = toScreenX(638);
    if (ex3Sx > -220 && ex3Sx < w + 220) {
        const active3 = !inLampTurn && !suppressOverlays && nearExhibitIdx === 3;
        const pedW = 145;
        const pedTop = 256;
        const glassH = 104;
        if (!paintedHall) {
            uiDraw.drawRect(Rect(ex3Sx - pedW * 0.5, floorY, pedW, pedTop - floorY), Color(26, 31, 39, 252), 1.2, Color(96, 106, 118, 185));
            uiDraw.drawRect(Rect(ex3Sx - pedW * 0.48, pedTop, pedW * 0.96, glassH), Color(16, 22, 30, 165), 1.4, Color(180, 196, 214, 195));
        }
        // 深色丝绒托台（稳稳落在玻璃柜台面 y=256 上，layer -3）
        placeSolidPanel(uiArt, "fe06_ex3_velvet", ex3Sx, pedTop + 8, 112, 16, Color(20, 24, 32, 255), 0.94, -3);
        // 核心馆藏实件：母亲红布袋 + 宁村所周氏铜腰牌（高清手绘）+ 泛黄短书 + 叠放整齐的六针补线青布袖（layer -2..-1）
        uiArt.tryPlacePath(
            "assets/art/cutscene_cuff_rig.clip|needle_pouch_compass",
            "fe06_hall_pouch_token",
            ex3Sx - 16,
            pedTop + 44,
            60,
            62,
            {
                anchorX: 0.5,
                anchorY: 0.5,
                angle: -4,
                opacity: 0.98,
                smooth: true,
                layer: -1,
            },
        );
        uiArt.tryPlace("fe_tower_pouch_note", "fe06_hall_letter", ex3Sx + 28, pedTop + 36, 40, 32, {
            opacity: 0.94,
            layer: -2,
        });
        drawFoldedPatchedSleeve(uiArt, uiInkDraw, "fe06_hall_sleeve", ex3Sx + 22, pedTop + 17, 44, 16, -1, false);
        if (!suppressOverlays) {
            // 玻璃柜内清冷射灯与斜向高光
            fillGradQuad(
                uiInkDraw,
                ex3Sx - 28, pedTop + glassH - 2, Color(230, 240, 252, 30),
                ex3Sx + 14, pedTop + glassH - 2, Color(242, 248, 255, 56),
                ex3Sx - 10, pedTop + 4, Color(230, 240, 252, 14),
                ex3Sx - 48, pedTop + 4, Color(230, 240, 252, 0),
            );
            fillRadialGlow(uiGlow, ex3Sx, pedTop + glassH - 12, 92, 134, Color(232, 238, 248, active3 ? 72 : 48), Color(168, 192, 220, 0), 16);
            drawMuseumPlaque(uiArt, uiInkDraw, texts, "ex3", ex3Sx, 186, "04 · 宁村所铜腰牌", active3, inspected["waist_token_case"] === true, breathe);
        }
        hitBoxes.push({ idx: 3, rect: Rect(ex3Sx - 78, 108, 156, 260) });
    }

    // ── 5. 展位 05：右幅《北塔西窗夜灯》版画（精确嵌在 Frame 3 黑框内口：x=716..904, y=275..492）+ 下方低台收籍簿玻璃柜 ──
    const ex4Sx = toScreenX(810);
    if (ex4Sx > -200 && ex4Sx < w + 200) {
        const active4 = !inLampTurn && !suppressOverlays && nearExhibitIdx === 4;
        // 上方 Frame 3 镶嵌北塔夜灯版画（唤醒 sh_museum_plate_lamp）
        placeSolidPanel(uiArt, "fe06_ex4_mat", ex4Sx, 384, 166, 188, Color(224, 220, 208, 255), 0.96, -4);
        uiArt.tryPlace("sh_museum_plate_lamp", "fe06_ex4_plate", ex4Sx, 384, 144, 174, {
            opacity: 0.96,
            layer: -3,
        });
        // 下方独立低台玻璃柜（陈列北塔收籍簿复刻页 + 西窗小油灯，不挡画框）
        const lecW = 148;
        const lecBot = 132;
        const lecPedTop = 198;
        const lecGlassTop = 256;
        placeSolidPanel(uiArt, "fe06_ex4_shadow", ex4Sx, lecBot - 4, lecW + 16, 10, Color(6, 8, 12, 255), 0.62, -4);
        placeSolidPanel(uiArt, "fe06_ex4_ped", ex4Sx, (lecBot + lecPedTop) * 0.5, lecW, lecPedTop - lecBot, Color(30, 35, 43, 255), 0.96, -3);
        placeSolidPanel(uiArt, "fe06_ex4_glass", ex4Sx, (lecPedTop + lecGlassTop) * 0.5, lecW - 8, lecGlassTop - lecPedTop, Color(134, 152, 174, 255), 0.22, -2);
        // 摊开的宣纸收籍簿 + 守塔油灯（layer -1）
        uiArt.tryPlace("ink_song_paper", "fe06_ex4_ledger", ex4Sx - 20, lecPedTop + 20, 62, 34, {
            color: Color(238, 232, 218, 255),
            opacity: 0.96,
            layer: -1,
        });
        uiArt.tryPlace("fe_tower_lantern_detail", "fe06_ex4_lantern", ex4Sx + 34, lecPedTop + 28, 30, 50, {
            opacity: 0.96,
            layer: -1,
        });
        if (!suppressOverlays) {
            uiInkDraw.drawRect(
                Rect(ex4Sx - (lecW - 8) * 0.5, lecPedTop, lecW - 8, lecGlassTop - lecPedTop),
                Color(0, 0, 0, 0),
                1.0,
                Color(194, 208, 224, active4 ? 150 : 100),
            );
            fillRadialGlow(uiGlow, ex4Sx + 34, lecPedTop + 30, 44, 48, Color(248, 214, 156, active4 ? 76 : 48), Color(248, 214, 156, 0), 14);
            drawMuseumPlaque(uiArt, uiInkDraw, texts, "ex4", ex4Sx, 162, "05 · 北塔夜灯与收籍簿", active4, inspected["tower_ledger"] === true, breathe);
        }
        hitBoxes.push({ idx: 4, rect: Rect(ex4Sx - 96, lecBot, 192, 370) });
    }

    return hitBoxes;
}

function drawMuseumPlaque(
    uiArt: AssetSlotHost,
    uiInkDraw: DrawNode.Type,
    texts: TextPool,
    key: string,
    cx: number,
    cy: number,
    label: string,
    active: boolean,
    seen: boolean,
    breathe: number,
): void {
    const pw = 176;
    const ph = 26;
    placeSolidPanel(
        uiArt,
        "fe06_plq_" + key,
        cx,
        cy,
        pw,
        ph,
        active ? Color(34, 29, 24, 255) : Color(18, 22, 29, 255),
        active ? 0.90 : 0.78,
        -1,
    );
    uiInkDraw.drawRect(
        Rect(cx - pw * 0.5, cy - ph * 0.5, pw, ph),
        Color(0, 0, 0, 0),
        active ? 1.1 : 0.7,
        active
            ? toColor(PALETTE.amber, Math.round(215 * breathe))
            : Color(134, 144, 158, seen ? 135 : 95),
    );
    // 左缘小状态点：琥珀（当前靠近）/ 青玉（已阅）/ 素银（未阅）
    const dotCol = active ? PALETTE.amberCore : (seen ? PALETTE.emerald : PALETTE.silkDim);
    drawBlossomDot(uiInkDraw, uiArt, "fe06_plq_dot_" + key, cx - pw * 0.5 + 11, cy, active ? 7 : 5.5, dotCol, active ? 0.95 : 0.72, 0);
    texts.put(
        "xs",
        label,
        cx + 6,
        cy,
        toColor(active ? PALETTE.amberCore : (seen ? PALETTE.textMid : PALETTE.textDim)),
        0.5,
        0.5,
        TextAlign.Center,
        0.4,
        active ? 0.98 : 0.84,
        0.08,
    );
}

/** 渲染观展特写卡（高可读宋明馆藏风居中展卡，键鼠/手柄/触屏三端可翻阅关闭）。 */
export function renderMuseumExhibitModal(
    uiDraw: DrawNode.Type,
    uiInkDraw: DrawNode.Type,
    uiArt: AssetSlotHost,
    uiGlow: DrawNode.Type,
    texts: TextPool,
    exhibitIdx: number,
    archive: ArchiveSnapshot,
    inspected: Record<string, boolean>,
    w: number,
    h: number,
    inputMode: InputMode,
    gamepadLayout: GamepadLayout,
    pointerUi?: Vec2.Type,
    pointerInside: boolean = false,
): MuseumInspectHitRects {
    const ex = MUSEUM_EXHIBITS[exhibitIdx] ?? MUSEUM_EXHIBITS[0];

    // 1. 全屏沉静墨纱（尺寸外扩 35% 推离羽化边缘，确保四角均匀压暗）
    placeSolidPanel(uiArt, "fe06_modal_scrim", w * 0.5, h * 0.5, w * 1.35, h * 1.35, Color(7, 9, 14, 255), 0.84, 20);

    // 2. 居中馆藏特写主卡（860×476，窄屏自动按比例收缩）
    const cardW = Math.min(860, w - 72);
    const cardH = Math.min(476, h - 92);
    const cardX = (w - cardW) * 0.5;
    const cardY = (h - cardH) * 0.5;
    const panel = Rect(cardX, cardY, cardW, cardH);

    // 外扩底衬抵消 ink_frame_mask 柔边，使金框内部 100% 实色利落
    placeSolidPanel(uiArt, "fe06_modal_bg", w * 0.5, h * 0.5, cardW + 44, cardH + 44, Color(15, 19, 27, 255), 0.96, 21);
    placeSolidPanel(uiArt, "fe06_modal_bg_core", w * 0.5, h * 0.5, cardW + 16, cardH + 16, Color(17, 21, 29, 255), 0.98, 22);
    uiInkDraw.drawRect(panel, Color(0, 0, 0, 0), 1.3, toColor(PALETTE.amber, 165));
    uiInkDraw.drawRect(Rect(cardX + 7, cardY + 7, cardW - 14, cardH - 14), Color(0, 0, 0, 0), 0.7, toColor(PALETTE.silkDim, 85));
    drawFiligreeCorners(uiInkDraw, uiArt, "fe06_modal_corner", cardX + 12, cardY + 12, cardW - 24, cardH - 24, PALETTE.amber, 0.72, 22, false, 23);

    // 3. 左侧文物展龛（约占卡宽 40%）
    const artW = Math.round(cardW * 0.39);
    const artH = cardH - 84;
    const artX = cardX + 28;
    const artY = cardY + 46;
    const artCx = artX + artW * 0.5;
    const artCy = artY + artH * 0.5;
    placeSolidPanel(uiArt, "fe06_modal_art_well", artCx, artCy, artW + 18, artH + 18, Color(11, 14, 20, 255), 0.96, 23);
    uiInkDraw.drawRect(Rect(artX, artY, artW, artH), Color(0, 0, 0, 0), 0.9, Color(122, 134, 148, 128));
    fillRadialGlow(uiGlow, artCx, artCy + artH * 0.12, artW * 0.58, artH * 0.52, Color(232, 212, 174, 44), Color(232, 212, 174, 0), 18);

    renderExhibitModalArt(uiArt, uiInkDraw, texts, ex, archive, artCx, artCy, artW, artH);

    // 4. 右侧馆藏展签说明（编号、标题、年代、正文、已阅计数）
    const infoX = artX + artW + 30;
    const infoW = cardX + cardW - infoX - 28;
    const topY = cardY + cardH - 44;

    let seenCount = 0;
    let i = 0;
    for (i = 0; i < MUSEUM_EXHIBITS.length; i++) {
        if (inspected[MUSEUM_EXHIBITS[i].id]) {
            seenCount += 1;
        }
    }

    // 编号与进度角标
    texts.put("xs", ex.code + "  ·  " + (exhibitIdx + 1) + " / " + MUSEUM_EXHIBITS.length, infoX, topY, toColor(PALETTE.amber), 0, 0.5, TextAlign.Left, 1.4, 0.94, 0.08);
    texts.put("xs", "已观展 " + seenCount + " / " + MUSEUM_EXHIBITS.length, infoX + infoW, topY, toColor(PALETTE.textDim), 1, 0.5, TextAlign.Right, 0.8, 0.86, 0.08);

    // 展品标题
    texts.put("md", ex.title, infoX, topY - 38, toColor(PALETTE.textBright), 0, 0.5, TextAlign.Left, 1.2, 0.98, 0.12);
    // 年代出处
    texts.put("xs", ex.era, infoX, topY - 68, toColor(PALETTE.jadeMist), 0, 0.5, TextAlign.Left, 0.8, 0.88, 0.08);
    // 细分隔线
    drawHairline(uiInkDraw, uiArt, "fe06_modal_div", infoX + infoW * 0.5, topY - 88, infoW, PALETTE.silkDim, 0.48, false, 23);

    // 策展正文（每行 <= 21 字，逐行排布，零裁切零出界）
    const bodyLines = resolveExhibitLines(ex, archive);
    const bodyTopY = topY - 116;
    const lineStep = 31;
    for (i = 0; i < bodyLines.length; i++) {
        const isNoteLine = ex.artKind === "tower_ledger" && i === bodyLines.length - 1;
        texts.put(
            "sm",
            bodyLines[i],
            infoX,
            bodyTopY - i * lineStep,
            toColor(isNoteLine ? PALETTE.amberCore : PALETTE.textMid),
            0,
            0.5,
            TextAlign.Left,
            0.5,
            isNoteLine ? 0.96 : 0.92,
            0.08,
        );
    }

    // 5. 底部翻阅与收起操作栏
    const btnH = 36;
    const btnY = cardY + 24;
    const prevW = 112;
    const nextW = 112;
    const closeW = 136;
    const prevBtn = Rect(infoX, btnY, prevW, btnH);
    const nextBtn = Rect(infoX + prevW + 14, btnY, nextW, btnH);
    const closeBtn = Rect(infoX + infoW - closeW, btnY, closeW, btnH);

    const prevHover = pointerInside && pointerUi !== undefined && prevBtn.containsPoint(pointerUi);
    const nextHover = pointerInside && pointerUi !== undefined && nextBtn.containsPoint(pointerUi);
    const closeHover = pointerInside && pointerUi !== undefined && closeBtn.containsPoint(pointerUi);

    drawModalButton(uiArt, uiInkDraw, texts, "prev", prevBtn, "‹ 上一件", prevHover, false);
    drawModalButton(uiArt, uiInkDraw, texts, "next", nextBtn, "下一件 ›", nextHover, false);
    const closeLabel = getActiveTarget().adaptHintSentence("[E] 收起展签", inputMode, gamepadLayout);
    drawModalButton(uiArt, uiInkDraw, texts, "close", closeBtn, closeLabel, closeHover, true);

    // 轻量快捷键角注
    const navTip = inputMode === "touch"
        ? "轻触左右按钮切换馆藏，点卡外收起"
        : getActiveTarget().adaptHintSentence("[A/D] 切换展品  ·  [Esc] 收起", inputMode, gamepadLayout);
    texts.put("xs", navTip, artCx, cardY + 24, toColor(PALETTE.textDim), 0.5, 0.5, TextAlign.Center, 0.5, 0.78, 0.06);

    return { panel, prevBtn, nextBtn, closeBtn };
}

function resolveExhibitLines(ex: MuseumExhibitSpec, archive: ArchiveSnapshot): string[] {
    if (ex.artKind !== "tower_ledger") {
        return ex.lines.slice();
    }
    const base = ex.lines.slice(0, 3);
    if (archive.childCleared && archive.soldierCleared) {
        base.push("附记：留灯与团圆俱全，簿页两行皆有回响。");
    } else if (archive.childCleared) {
        base.push("附记：已记「留灯」一卷，簿页末行尚待归人。");
    } else if (archive.soldierCleared) {
        base.push("附记：已记「团圆」一卷，簿页并书「小满」「周戍」。");
    } else {
        base.push("附记：末页第二行或空悬待归、或并书「周戍」。");
    }
    return base;
}

function drawModalButton(
    uiArt: AssetSlotHost,
    uiInkDraw: DrawNode.Type,
    texts: TextPool,
    id: string,
    rect: Rect.Type,
    label: string,
    hover: boolean,
    primary: boolean,
): void {
    const cx = rect.x + rect.width * 0.5;
    const cy = rect.y + rect.height * 0.5;
    const bgCol = primary
        ? (hover ? Color(78, 54, 34, 255) : Color(46, 36, 26, 255))
        : (hover ? Color(38, 46, 58, 255) : Color(24, 30, 40, 255));
    const borderCol = primary
        ? toColor(PALETTE.amber, hover ? 235 : 175)
        : toColor(PALETTE.silkLine, hover ? 210 : 125);
    placeSolidPanel(uiArt, "fe06_mbtn_" + id, cx, cy, rect.width, rect.height, bgCol, 0.94, 26);
    uiInkDraw.drawRect(rect, Color(0, 0, 0, 0), hover ? 1.3 : 0.9, borderCol);
    texts.put("xs", label, cx, cy, toColor(primary ? PALETTE.amberCore : PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 0.8, 0.96, 0.08);
}

function renderExhibitModalArt(
    uiArt: AssetSlotHost,
    uiInkDraw: DrawNode.Type,
    texts: TextPool,
    ex: MuseumExhibitSpec,
    archive: ArchiveSnapshot,
    cx: number,
    cy: number,
    aw: number,
    ah: number,
): void {
    if (ex.artKind === "coastal_map") {
        // 左侧海防碑幡 + 航海仪轨实件（同时启用 sh_museum_compass_relic 消除死槽）
        uiArt.tryPlace("sh_stele_banner", "fe06_mart_stele", cx - 58, cy + 44, 108, 118, {
            opacity: 0.96,
            layer: 24,
        });
        uiArt.tryPlace("sh_museum_plate_wall", "fe06_mart_map_plate", cx + 48, cy + 46, 128, 166, {
            opacity: 0.95,
            layer: 24,
        });
        uiArt.tryPlace("sh_museum_compass_relic", "fe06_mart_compass_relic", cx, cy - 96, 178, 108, {
            opacity: 0.96,
            layer: 25,
        });
        texts.put("xs", "宁村所海防图谱与测海仪轨", cx, cy - ah * 0.5 + 22, toColor(PALETTE.textDim), 0.5, 0.5, TextAlign.Center, 0.6, 0.84, 0.06);
        return;
    }

    if (ex.artKind === "garrison_case") {
        // 丝绒台面 + 明式鸟铳 + 藤牌 + 旧红布特写
        placeSolidPanel(uiArt, "fe06_mart_g_velvet", cx, cy - 58, aw - 44, 24, Color(28, 32, 42, 255), 0.94, 24);
        uiArt.tryPlace("fe_weapon_echo_gun", "fe06_mart_gun", cx + 6, cy + 56, 224, 82, {
            angle: -6,
            opacity: 0.98,
            layer: 25,
        });
        uiArt.tryPlace("fe_gear_rattan_shield", "fe06_mart_shield", cx - 64, cy - 22, 74, 96, {
            opacity: 0.96,
            layer: 25,
        });
        uiArt.tryPlace("fe_red_cloth", "fe06_mart_cloth", cx + 52, cy - 30, 88, 62, {
            angle: 6,
            opacity: 0.98,
            layer: 25,
        });
        texts.put("xs", "火绳鸟铳 · 藤牌 · 补针旧红布", cx, cy - ah * 0.5 + 22, toColor(PALETTE.textDim), 0.5, 0.5, TextAlign.Center, 0.6, 0.84, 0.06);
        return;
    }

    if (ex.artKind === "plate_wall") {
        // 宣纸宽裱《宁村所筑城巡海图》版画
        const pw = Math.min(aw - 42, 240);
        const ph = Math.min(ah - 64, Math.round(pw * (256 / 196)));
        placeSolidPanel(uiArt, "fe06_mart_pw_mat", cx, cy + 8, pw + 18, ph + 18, Color(232, 226, 212, 255), 0.94, 24);
        uiArt.tryPlace("sh_museum_plate_wall", "fe06_mart_pw_img", cx, cy + 8, pw, ph, {
            opacity: 0.98,
            layer: 25,
        });
        texts.put("xs", "洪武筑城 · 汤和巡海刻本复原", cx, cy - ah * 0.5 + 22, toColor(PALETTE.textDim), 0.5, 0.5, TextAlign.Center, 0.6, 0.84, 0.06);
        return;
    }

    if (ex.artKind === "master_vitrine") {
        // 主展柜核心文物高清合展：母亲红布袋与宁村所周氏铜腰牌 + 家书 + 六针补线青布袖
        placeSolidPanel(uiArt, "fe06_mart_mv_velvet", cx, cy - 78, aw - 46, 22, Color(26, 30, 40, 255), 0.94, 24);
        uiArt.tryPlacePath(
            "assets/art/cutscene_cuff_rig.clip|needle_pouch_compass",
            "fe06_mart_pouch",
            cx - 40,
            cy + 40,
            154,
            158,
            {
                anchorX: 0.5,
                anchorY: 0.5,
                angle: -4,
                opacity: 0.98,
                smooth: true,
                layer: 25,
            },
        );
        uiArt.tryPlace("fe_tower_pouch_note", "fe06_mart_note", cx + 68, cy + 28, 92, 72, {
            opacity: 0.96,
            layer: 25,
        });
        drawFoldedPatchedSleeve(uiArt, uiInkDraw, "fe06_mart_sleeve", cx + 18, cy - 66, 144, 42, 25, true);
        texts.put("xs", "红布袋 · 宁村所铜腰牌 · 六针青袖", cx, cy - ah * 0.5 + 22, toColor(PALETTE.textDim), 0.5, 0.5, TextAlign.Center, 0.6, 0.84, 0.06);
        return;
    }

    // tower_ledger：北塔夜灯版画 + 宣纸收籍簿复刻页（随双结局存档映出「小满 / 周戍」或空行）
    uiArt.tryPlace("sh_museum_plate_lamp", "fe06_mart_lamp_plate", cx - 54, cy + 48, 128, 166, {
        opacity: 0.96,
        layer: 24,
    });
    uiArt.tryPlace("fe_tower_lantern_detail", "fe06_mart_tower_lamp", cx + 70, cy + 54, 54, 92, {
        opacity: 0.96,
        layer: 25,
    });
    const bookW = Math.min(aw - 28, 252);
    const bookH = 98;
    const bookCy = cy - 92;
    uiArt.tryPlace("ink_song_paper", "fe06_mart_book", cx, bookCy, bookW, bookH, {
        color: Color(236, 230, 214, 255),
        opacity: 0.96,
        layer: 25,
    });
    uiInkDraw.drawRect(Rect(cx - bookW * 0.5, bookCy - bookH * 0.5, bookW, bookH), Color(0, 0, 0, 0), 1.0, Color(108, 96, 80, 170));
    uiInkDraw.drawSegment(Vec2(cx, bookCy - bookH * 0.5 + 8), Vec2(cx, bookCy + bookH * 0.5 - 8), 0.8, Color(138, 122, 102, 145));
    texts.put("xs", "北塔收籍", cx - bookW * 0.25, bookCy + 20, toColor(PALETTE.xuanInkSub), 0.5, 0.5, TextAlign.Center, 0.8, 0.92, 0);
    texts.put("sm", "小满", cx - bookW * 0.25, bookCy - 14, toColor(PALETTE.xuanInk), 0.5, 0.5, TextAlign.Center, 2.0, 0.95, 0);
    const line2 = archive.soldierCleared ? "周戍" : "（待归）";
    texts.put("sm", line2, cx + bookW * 0.25, bookCy - 14, toColor(archive.soldierCleared ? PALETTE.xuanInk : PALETTE.xuanInkSub), 0.5, 0.5, TextAlign.Center, 1.4, archive.soldierCleared ? 0.95 : 0.72, 0);
}
