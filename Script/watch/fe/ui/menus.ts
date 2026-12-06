/**
 * 《向西守望》宋明清雅水墨菜单体系（全平台 × 三模统一解耦版）：
 * - 开机序幕（splash）：4.65s 局外人团队标 → 向西守望主标 → 柔化进入标题页，0.25s 后键鼠/手柄/触屏/返回键任意跳过；
 * - 标题页：竖版品牌主标（缺图自动回退龙藏体 + 朱砂孤印）+ 右下角团队微光角标 + 按平台能力过滤「退出游戏」；
 * - 选章页：千里驿道长卷，支持安全区内缩、3:2/4:3 纵向舒展与触屏两段防误触确认；
 * - 执器要诀：键鼠 / 手柄 / 触屏三页统一说明（左右 / LB / RB / 点击自由切换）；
 * - 局内暂停：桌面严格保持原 0..7 索引零回归（4=fullscreen，7=quit），末尾追加「操控设置」原地二级页，
 *   让所有平台都能随时选择操作模式（自动/键鼠/触屏/手柄）及共享磁吸、手柄布局与触控参数。
 */

import { App, Color, DrawNode, Rect, TextAlign, Vec2 } from "Dora";
import { ROOMS, roomIndexByKey } from "Script/watch/rooms";
import type { StoryRoute } from "Script/watch/run";
import { Input } from "Script/watch/input";
import { GamepadLayout, InputMode, saveControlSettings } from "Script/watch/controls_config";
import { TutorialBookRenderer } from "Script/watch/fe/ui/tutorial_book";
import {
    SaveSlotId,
    SaveSlotSummary,
    formatPlayDuration,
    formatSavedAt,
    listSaveSlots,
} from "Script/watch/save";
import {
    SafeInsets,
    ZERO_SAFE_INSETS,
    canQuitApp,
    canToggleFullscreen,
} from "Script/watch/platform";
import { getActiveTarget } from "Script/watch/target";
import { HISTORY_CARDS } from "Script/watch/dialogues";
import { TextPool } from "Script/watch/fe/ui/textpool";
import { wrapBlock } from "Script/watch/fe/ui/text_layout";
import { ASSET_SLOTS, AssetSlotHost, AssetSlotKey } from "Script/watch/fe/assets";
import { StageRenderer } from "Script/watch/fe/renderer/stage";
import {
    PALETTE,
    RGBA,
    drawBlossomDot,
    drawFiligreeCorners,
    drawHairline,
    drawLoneSeal,
    drawMistCurve,
    drawSilkKeycap,
    drawSilkRibbon,
    drawSilkVeil,
    fillHGradRect,
    fillRadialGlow,
    fillVGradRect,
    themeOf,
    toColor,
    visualTextWidth,
} from "Script/watch/fe/theme";

export type ScreenKind = "splash" | "title" | "chapters" | "controls" | "saves" | "settings" | "epilogue" | "history" | "play";

export type UiSoundKind = "hover" | "confirm" | "back" | "start" | "pauseOpen" | "pauseClose" | "toggle";

/** 城门分叉枢纽试玩起手血量：full=满血 3/3（≥80% 易进双人线），injured=负伤 2/3（<80% 进小满 3D 线）。 */
export type GatePreviewPreset = "full" | "injured";

export interface MenuAction {
    type:
        | "none"
        | "splashDone"
        | "continue"
        | "start"
        | "startTutorial"
        | "tutorialSkipStep"
        | "tutorialResetStep"
        | "replayStory"
        | "jump"
        | "resume"
        | "retry"
        | "toTitle"
        | "openChapters"
        | "openControls"
        | "openSaves"
        | "openSettings"
        | "loadSlot"
        | "saveSlot"
        | "deleteSlot"
        | "openHistory"
        | "backTitle"
        | "backEpilogue"
        | "backPause"
        | "toggleFullscreen"
        | "quit";
    discardUnsaved?: boolean;
    roomIndex?: number;
    zoneIdx?: number;
    route?: "child" | "soldier";
    gatePreset?: GatePreviewPreset;
    slot?: SaveSlotId;
}

const TITLE_ITEMS = [
    { id: "start", zh: "开始游戏" },
    { id: "chapters", zh: "选择章节" },
    { id: "controls", zh: "新手教程" },
    { id: "saves", zh: "读取存档" },
    { id: "settings", zh: "游戏设置" },
    { id: "quit", zh: "退出游戏" },
];

type ChapterTrack = "common" | "soldier" | "child" | "extra";

interface ChapterEntry {
    room: (typeof ROOMS)[number];
    roomIndex: number;
    zoneIdx?: number;
    track: ChapterTrack;
    /** 轨道列位：common/soldier/child 均为 0/2/4/6（三轨上下对齐），extra 为 7。 */
    col: number;
    route?: "child" | "soldier";
    visualMode: "2d" | "3d";
    isHub?: boolean;
    isEnding?: boolean;
    isMuseum?: boolean;
    actCodeOverride?: string;
    titleOverride?: string;
    shortNameOverride?: string;
    lineTagOverride?: string;
    volumeTagOverride?: string;
    whisperOverride?: string;
    ruleHint?: string;
    previewSlotOverride?: AssetSlotKey;
}

interface ChapterBlueprint {
    key: string;
    zoneIdx?: number;
    track: ChapterTrack;
    col: number;
    visualMode: "2d" | "3d";
    route?: "child" | "soldier";
    isHub?: boolean;
    isEnding?: boolean;
    isMuseum?: boolean;
    actCodeOverride?: string;
    titleOverride?: string;
    shortNameOverride?: string;
    lineTagOverride?: string;
    volumeTagOverride?: string;
    whisperOverride?: string;
    ruleHint?: string;
    previewSlotOverride?: AssetSlotKey;
}

// 真实剧情分叉拓扑（无缝长卷版 · 13 站）：
// 共通长卷「孤城夜行」（4 锚点，一镜走穿周宅→西市→牌楼官仓→北城门，2D 1:1 立面）→ 城门「四十五秒」80% 血量分线 →
// 上轨：满血(≥80%)双人同行线（北山长道 3 锚点 + 北塔团圆，2D）；下轨：受伤(<80%)小满独行线（4 站，真 3D）；
// 右端双结局汇流至「博物馆·西厅」（双通关经序章旧井开启，看过后可直达重温）。
const CHAPTER_BLUEPRINTS: readonly ChapterBlueprint[] = [
    // ── 共通篇 · 孤城夜行（无缝大地图 city_night，索引 0..3） ──
    {
        key: "city_night", zoneIdx: 0, track: "common", col: 0, visualMode: "2d",
        actCodeOverride: "序章",
        titleOverride: "序章 · 周宅夜起",
        shortNameOverride: "周宅夜起",
        lineTagOverride: "共通", volumeTagOverride: "共通篇 · 孤城夜行",
        whisperOverride: "周戍交付宁村所铜腰牌与家书，推门步入火光映照的青石院。",
        ruleHint: "无缝长卷起点：从屋内交托一镜走穿西市、官仓直抵北城门，血量全程继承。",
        previewSlotOverride: "bgFar_prologue",
    },
    {
        key: "city_night", zoneIdx: 1, track: "common", col: 2, visualMode: "2d",
        actCodeOverride: "城中·一",
        titleOverride: "城中 · 西市街市",
        shortNameOverride: "西市街市",
        lineTagOverride: "共通", volumeTagOverride: "共通篇 · 孤城夜行",
        whisperOverride: "酒旗与干货布招在夜风里翻飞，兄妹借摊架穿出西市。",
        ruleHint: "无缝长卷中段：清开商铺街流寇后直通牌楼过道与官仓，无切房黑屏。",
        previewSlotOverride: "bgFar_crossroad_drygoods",
    },
    {
        key: "city_night", zoneIdx: 2, track: "common", col: 4, visualMode: "2d",
        actCodeOverride: "城中·二",
        titleOverride: "城中 · 牌楼官仓",
        shortNameOverride: "牌楼官仓",
        lineTagOverride: "共通", volumeTagOverride: "共通篇 · 孤城夜行",
        whisperOverride: "断门闩、推红布粮车护住小满，穿过官仓直抵北城门下。",
        ruleHint: "无缝长卷后段：推车破门后无缝步入北城门广场，保持满血可进双人线。",
        previewSlotOverride: "bgFar_granary",
    },
    {
        key: "city_night", zoneIdx: 3, track: "common", col: 6, visualMode: "2d", isHub: true,
        actCodeOverride: "分叉枢纽",
        titleOverride: "城门 · 四十五秒",
        shortNameOverride: "北城门",
        lineTagOverride: "分叉枢纽", volumeTagOverride: "共通终章 · 血量分叉枢纽",
        whisperOverride: "摇起绞盘、死守四十五秒；城门升起之时，生死去路由此分岔。",
        ruleHint: "分叉判定：守满 45 秒结束时满血(≥80%)入双人 2D 线，受伤(<80%)入小满 3D 线。",
        previewSlotOverride: "bgFar_gate",
    },
    // ── 双人同行线 · 北山长道（无缝长道 north_road + 北塔团圆，满血 ≥80%，索引 4..7） ──
    {
        key: "north_road", zoneIdx: 0, track: "soldier", col: 0, visualMode: "2d",
        actCodeOverride: "双人·一",
        titleOverride: "北道 · 城外入山",
        shortNameOverride: "城外北道",
        lineTagOverride: "双人线", volumeTagOverride: "双人同行线 · 北山长道",
        whisperOverride: "回身牵起小满的手出北门，踏上山阶即背起她边护边退。",
        ruleHint: "分支条件：城门满血(≥80%)牵手出城，一镜走穿城外山阶、风灯棚与破晓绝壁。",
        previewSlotOverride: "bgFar_outside",
    },
    {
        key: "north_road", zoneIdx: 1, track: "soldier", col: 2, visualMode: "2d",
        actCodeOverride: "双人·二",
        titleOverride: "北道 · 山腰风灯棚",
        shortNameOverride: "山腰风灯棚",
        lineTagOverride: "双人线", volumeTagOverride: "双人同行线 · 北山长道",
        whisperOverride: "暂歇风灯棚下，与小满言明去处并在工台改制护身火铳。",
        ruleHint: "分支条件：山腰歇脚互动对话后可在工台改制长铳，章节直达已预置材料。",
        previewSlotOverride: "slide_m02_lantern_gun",
    },
    {
        key: "north_road", zoneIdx: 2, track: "soldier", col: 4, visualMode: "2d",
        actCodeOverride: "双人·三",
        titleOverride: "北道 · 破晓绝壁",
        shortNameOverride: "破晓绝壁",
        lineTagOverride: "双人线", volumeTagOverride: "双人同行线 · 北山长道",
        whisperOverride: "东天渐白、北塔西窗灯火近在眼前，闯过最后一程山道。",
        ruleHint: "分支条件：城门满血(≥80%)开启，闯过破晓绝壁即可抵达「北塔·团圆」。",
        previewSlotOverride: "bgFar_escort_ridge",
    },
    {
        key: "tower", track: "soldier", col: 6, visualMode: "2d", route: "soldier", isEnding: true,
        titleOverride: "终章 · 北塔团圆",
        shortNameOverride: "北塔·团圆",
        lineTagOverride: "双人终章",
        volumeTagOverride: "双人同行线 · 终章",
        whisperOverride: "兄妹并肩跨过塔门，两行姓名同落登记簿。",
        ruleHint: "双人线结局（2D 像素）：正式局由此线抵达北塔，即记入「团圆」通关档案。",
        previewSlotOverride: "slide_tower_room_m03_warm",
    },
    // ── 小满独行线 · 独赴北塔（真 3D 视角，无缝合体大世界 xiaoman_journey，受伤 <80%，索引 8..11） ──
    {
        key: "xiaoman_journey", zoneIdx: 0, track: "child", col: 0, visualMode: "3d", route: "child",
        actCodeOverride: "独行·一",
        titleOverride: "城外 · 栈台与低拱",
        shortNameOverride: "城外栈台",
        lineTagOverride: "小满线", volumeTagOverride: "小满独行线 · 独赴北塔",
        whisperOverride: "城门已合。跨过木栈道上石阶拉车抬栓，一镜走入荒村与密林。",
        ruleHint: "分支条件：城门守点结束血量 < 80%（默认掉血即入），视角切换为无缝真 3D 大世界。",
        previewSlotOverride: "bgFar_outside",
    },
    {
        key: "xiaoman_journey", zoneIdx: 1, track: "child", col: 2, visualMode: "3d", route: "child",
        actCodeOverride: "独行·二",
        titleOverride: "空村 · 桌下与暗渠",
        shortNameOverride: "废弃空村",
        lineTagOverride: "小满线", volumeTagOverride: "小满独行线 · 独赴北塔",
        whisperOverride: "掷瓶引开拾荒者，俯身钻过木桌与右墙砖拱暗渠，直出北塔密林。",
        ruleHint: "分支条件：城门受伤(<80%)进入小满 3D 无缝独行线，掷瓶引响钻过右墙暗渠。",
        previewSlotOverride: "bgFar_village",
    },
    {
        key: "xiaoman_journey", zoneIdx: 2, track: "child", col: 4, visualMode: "3d", route: "child",
        actCodeOverride: "独行·三",
        titleOverride: "密林 · 夜松与溪湾",
        shortNameOverride: "北塔密林",
        lineTagOverride: "小满线", volumeTagOverride: "小满独行线 · 独赴北塔",
        whisperOverride: "伏草听风避开林中猎犬，过溪湾松窗遥望北塔暖灯。",
        ruleHint: "分支条件：城门受伤(<80%)进入小满 3D 无缝独行线，伏草听风避犬前行直上塔道。",
        previewSlotOverride: "bgFar_forest",
    },
    {
        key: "xiaoman_journey", zoneIdx: 3, track: "child", col: 6, visualMode: "3d", route: "child", isEnding: true,
        actCodeOverride: "独行·终",
        titleOverride: "终章 · 北塔留灯",
        shortNameOverride: "北塔·留灯",
        lineTagOverride: "小满终章",
        volumeTagOverride: "小满独行线 · 终章",
        whisperOverride: "孤身叩响北塔门，西窗留一盏向西的灯。",
        ruleHint: "小满线结局（真 3D）：正式局由此线抵达北塔，即记入「留灯」通关档案。",
        previewSlotOverride: "slide_tower_room_f03_lit",
    },
    // ── 双通关番外 · 博物馆西厅（索引 12） ──
    {
        key: "museum", track: "extra", col: 7, visualMode: "2d", isMuseum: true,
        titleOverride: "番外 · 博物馆西厅",
        shortNameOverride: "博物馆",
        lineTagOverride: "双通关番外",
        volumeTagOverride: "双结局汇流 · 番外",
        whisperOverride: "玻璃柜静立晨光之中，那枚宁村所铜腰牌仍在等待回响。",
        previewSlotOverride: "bgFar_museum",
    },
];

const CHAPTERS: ChapterEntry[] = (() => {
    const out: ChapterEntry[] = [];
    let i = 0;
    for (i = 0; i < CHAPTER_BLUEPRINTS.length; i++) {
        const bp = CHAPTER_BLUEPRINTS[i];
        const idx = roomIndexByKey(bp.key);
        if (idx >= 0 && ROOMS[idx] !== undefined) {
            out.push({
                room: ROOMS[idx],
                roomIndex: idx,
                zoneIdx: bp.zoneIdx,
                track: bp.track,
                col: bp.col,
                route: bp.route,
                visualMode: bp.visualMode,
                isHub: bp.isHub,
                isEnding: bp.isEnding,
                isMuseum: bp.isMuseum,
                actCodeOverride: bp.actCodeOverride,
                titleOverride: bp.titleOverride,
                shortNameOverride: bp.shortNameOverride,
                lineTagOverride: bp.lineTagOverride,
                volumeTagOverride: bp.volumeTagOverride,
                whisperOverride: bp.whisperOverride,
                ruleHint: bp.ruleHint,
                previewSlotOverride: bp.previewSlotOverride,
            });
        }
    }
    return out;
})();

const COMMON_START = 0;
const GATE_CHAPTER_IDX = CHAPTERS.findIndex(c => c.isHub === true);
const SOLDIER_START = CHAPTERS.findIndex(c => c.track === "soldier");
const SOLDIER_END_IDX = CHAPTERS.findIndex(c => c.track === "soldier" && c.isEnding === true);
const CHILD_START = CHAPTERS.findIndex(c => c.track === "child");
const CHILD_END_IDX = CHAPTERS.findIndex(c => c.track === "child" && c.isEnding === true);
const MUSEUM_CHAPTER_IDX = CHAPTERS.findIndex(c => c.isMuseum === true);

// 桌面端严格保持 0..9 既有顺序（4 = fullscreen，7 = quit，8 = settings，9 = ledger），末项追加「存取档案」。
const PAUSE_ITEMS = [
    { id: "resume", zh: "继续游戏" },
    { id: "retry", zh: "重试检查点" },
    { id: "controls", zh: "新手教程" },
    { id: "assist", zh: "游戏辅助：开" },
    { id: "fullscreen", zh: "显示：窗口" },
    { id: "chapters", zh: "选择章节" },
    { id: "title", zh: "返回标题" },
    { id: "quit", zh: "退出游戏" },
    { id: "settings", zh: "操控设置" },
    { id: "ledger", zh: "行军札记" },
    { id: "saves", zh: "存取档案" },
];

const VERTICAL_TITLE = ["向", "西", "守", "望"];
const EPIGRAPH_RIGHT = ["城", "破", "那", "天", "", "他", "留", "下", "断", "后"];
const EPIGRAPH_LEFT = ["她", "独", "自", "走", "向", "北", "塔"];

interface MenuKeys {
    up: boolean;
    down: boolean;
    left: boolean;
    right: boolean;
    confirm: boolean;
}

interface MenuFrame {
    keys: MenuKeys;
    back: boolean;
    prevTab: boolean;
    nextTab: boolean;
    skipInput: boolean;
    pointer: Vec2.Type;
    inside: boolean;
    click: boolean;
    rightClick: boolean;
    wheelY: number;
    pointerMoved: boolean;
    touchHeld: boolean;
    swipeLeft: boolean;
    swipeRight: boolean;
    mode: InputMode;
    layout: GamepadLayout;
    safe: SafeInsets;
}

function hitIndex(boxes: Rect.Type[], pointer: Vec2.Type, inside: boolean): number {
    if (!inside) {
        return -1;
    }
    return boxes.findIndex(box => box.containsPoint(pointer));
}

interface ChapterStationLayout {
    x: number;
    y: number;
    box: Rect.Type;
}

interface ChapterMapLayout {
    marginX: number;
    headerX: number;
    headerW: number;
    spineX: number;
    trackX0: number;
    trackX1: number;
    stepX: number;
    rowY: [number, number, number];
    conduitY: number;
    joinX: number;
    museumX: number;
    museumY: number;
    veilY: number;
    veilH: number;
    winX: number;
    winY: number;
    winW: number;
    winH: number;
    stations: ChapterStationLayout[];
}

function computeChapterLayout(w: number, h: number, safe: SafeInsets): ChapterMapLayout {
    const extraH = Math.max(0, h - 720);
    const marginX = Math.max(80, 48 + Math.max(safe.left, safe.right));
    const usableW = Math.max(640, w - marginX * 2);
    const headerW = Math.min(174, Math.max(142, usableW * 0.16));
    const extraColW = Math.min(112, Math.max(84, usableW * 0.10));
    const headerX = marginX;
    const spineX = headerX + headerW + 14;
    const trackX0 = spineX + 46;
    const trackX1 = w - marginX - extraColW - 14;
    const stepX = (trackX1 - trackX0) / 6;
    const museumX = w - marginX - extraColW * 0.36;
    const joinX = trackX1 + (museumX - trackX1) * 0.48;

    const mapShiftY = extraH * 0.26 + safe.bottom * 0.35;
    const row2Y = 132 + mapShiftY;
    const row1Y = 216 + mapShiftY;
    const row0Y = 302 + mapShiftY;
    const conduitY = 260 + mapShiftY;
    const museumY = (row1Y + row2Y) * 0.5;
    const veilY = row2Y - 46;
    const veilH = (row0Y + 46) - veilY;

    const winX = marginX;
    const winY = Math.max(veilY + veilH + 16, 362 + extraH * 0.45);
    const topHeadY = h - 54 - safe.top * 0.35;
    const maxWinH = Math.max(196, (topHeadY - 42) - winY);
    const winH = Math.min(248, maxWinH);
    const winW = Math.min(462, Math.max(336, usableW * 0.415));

    const stations: ChapterStationLayout[] = [];
    let i = 0;
    for (i = 0; i < CHAPTERS.length; i++) {
        const entry = CHAPTERS[i];
        let sx = trackX0;
        let sy = row0Y;
        let hitW = Math.min(118, stepX * 0.90);
        let hitH = 62;
        if (entry.track === "common") {
            sx = trackX0 + entry.col * stepX;
            sy = row0Y;
            hitW = Math.min(148, stepX * 1.35);
        } else if (entry.track === "soldier") {
            sx = trackX0 + entry.col * stepX;
            sy = row1Y;
            hitW = Math.min(148, stepX * 1.35);
        } else if (entry.track === "child") {
            sx = trackX0 + entry.col * stepX;
            sy = row2Y;
            hitW = Math.min(148, stepX * 1.35);
        } else {
            sx = museumX;
            sy = museumY;
            hitW = Math.max(76, extraColW * 0.86);
            hitH = 74;
        }
        if (entry.track !== "extra" && entry.col === 6) {
            hitW = Math.min(hitW, Math.max(36, (joinX - 3 - sx) * 2));
        } else if (entry.track === "extra") {
            hitW = Math.min(hitW, Math.max(36, (sx - (joinX + 3)) * 2));
        }
        stations.push({
            x: sx,
            y: sy,
            box: Rect(sx - hitW * 0.5, sy - hitH * 0.5, hitW, hitH),
        });
    }

    return {
        marginX,
        headerX,
        headerW,
        spineX,
        trackX0,
        trackX1,
        stepX,
        rowY: [row0Y, row1Y, row2Y],
        conduitY,
        joinX,
        museumX,
        museumY,
        veilY,
        veilH,
        winX,
        winY,
        winW,
        winH,
        stations,
    };
}

/** 竖屏全屏画布门槛（与 platform_mobile.computeAdaptiveViewport 的 portraitUi 门槛一致）。 */
function isPortraitCanvas(w: number, h: number): boolean {
    return h >= w * 1.35;
}

/** 按视觉宽度裁剪单行文本（超宽补「…」），竖屏窄画布下替代整行溢出。 */
function fitVisualText(text: string, maxWidth: number, fontSize: number): string {
    if (visualTextWidth(text, fontSize) <= maxWidth) {
        return text;
    }
    const ellipse = "…";
    let out = "";
    let i = 0;
    while (i < text.length) {
        const b = text.charCodeAt(i);
        const step = b < 128 ? 1 : (b < 224 ? 2 : (b < 240 ? 3 : 4));
        const next = out + text.slice(i, i + step);
        if (visualTextWidth(next + ellipse, fontSize) > maxWidth) {
            break;
        }
        out = next;
        i += step;
    }
    return out + ellipse;
}

/**
 * 竖屏底部预留：触摸 overlay（方向键/确认/返回 + 提示条）绘制在菜单之上，
 * 其纵向占用约 168dp ≈ 252 设计单位，正文与页脚一律不占用此区。
 */
const PORTRAIT_BOTTOM_RESERVE = 268;

interface PortraitFrame {
    marginX: number;
    centerX: number;
    contentW: number;
    /** 页眉基线（顶部安全区之下的第一行文字中心）。 */
    topY: number;
    /** 正文可用下边界（底部 overlay 预留之上）。 */
    bottomY: number;
}

function computePortraitFrame(w: number, h: number, safe: SafeInsets): PortraitFrame {
    const marginX = Math.max(18, Math.min(44, 10 + Math.max(safe.left, safe.right)));
    const topY = h - Math.max(10, safe.top * 0.55) - 26;
    const bottomY = PORTRAIT_BOTTOM_RESERVE + Math.max(0, safe.bottom * 0.4);
    return {
        marginX,
        centerX: w * 0.5,
        contentW: w - marginX * 2,
        topY,
        bottomY,
    };
}

/** 竖屏 13 站选章：顶部 16:9 预览窗 + 标题文本块 + 竖排站点时间线 + 底部操作条。 */
interface ChapterPortraitLayout {
    marginX: number;
    headerY: number;
    winX: number;
    winY: number;
    winW: number;
    winH: number;
    infoTitleY: number;
    infoVolY: number;
    infoWhisperY: number;
    infoRuleY: number;
    listTop: number;
    listBottom: number;
    rowH: number;
    /** 9 行视觉行：0..3 共通、4..7 双轨并排、8 博物馆。 */
    rowY: [number, number, number, number, number, number, number, number, number];
    halfW: number;
    actionY: number;
    actionH: number;
    stations: ChapterStationLayout[];
}

function computeChapterPortraitLayout(w: number, h: number, safe: SafeInsets): ChapterPortraitLayout {
    const fr = computePortraitFrame(w, h, safe);
    const m = fr.marginX;
    const headerY = fr.topY;
    const winMaxW = w - m * 2;
    const winTop = headerY - 34;
    const winHMax = Math.round(winMaxW * 9 / 16);
    const actionH = Math.max(96, Math.min(128, Math.round(h * 0.10)));
    const listBottomFixed = fr.bottomY + actionH + 6;
    // 预览窗保持 16:9：空间不足时先缩窗、再压行高，确保 9 行站点与底部操作条不互相压叠。
    let winH = winHMax;
    let listTop = 0;
    let space = 0;
    let rowH = 0;
    let guard = 0;
    while (guard < 14) {
        const winY = winTop - winH;
        const infoTitleY = winY - 26;
        const infoVolY = infoTitleY - 26;
        const infoWhisperY = infoVolY - 24;
        const infoRuleY = infoWhisperY - 24;
        listTop = infoRuleY - 42;
        space = Math.max(60, listTop - listBottomFixed);
        rowH = Math.floor(space / 9);
        if (rowH >= 40 || winH <= 150) {
            break;
        }
        winH = Math.max(150, winH - 16);
        guard++;
    }
    const winW = Math.min(winMaxW, Math.round(winH * 16 / 9));
    const winX = m + Math.round((winMaxW - winW) * 0.5);
    const winY = winTop - winH;
    const infoTitleY = winY - 26;
    const infoVolY = infoTitleY - 26;
    const infoWhisperY = infoVolY - 24;
    const infoRuleY = infoWhisperY - 24;
    rowH = Math.max(20, Math.min(58, rowH));
    const rowsSlack = Math.max(0, space - rowH * 9);
    const top = listTop - Math.floor(rowsSlack * 0.5);
    const rows: [number, number, number, number, number, number, number, number, number] = [
        top - rowH * 0.5,
        top - rowH * 1.5,
        top - rowH * 2.5,
        top - rowH * 3.5,
        top - rowH * 4.5,
        top - rowH * 5.5,
        top - rowH * 6.5,
        top - rowH * 7.5,
        top - rowH * 8.5,
    ];
    const halfW = winMaxW * 0.5;
    const stations: ChapterStationLayout[] = [];
    let i = 0;
    for (i = 0; i < CHAPTERS.length; i++) {
        const entry = CHAPTERS[i];
        let rowIdx = 0;
        let boxX = m;
        let boxW = winMaxW;
        if (entry.track === "soldier") {
            rowIdx = 4 + Math.min(3, Math.floor(entry.col / 2));
            boxX = m;
            boxW = halfW;
        } else if (entry.track === "child") {
            rowIdx = 4 + Math.min(3, Math.floor(entry.col / 2));
            boxX = m + halfW;
            boxW = halfW;
        } else if (entry.track === "extra") {
            rowIdx = 8;
        } else {
            rowIdx = Math.min(3, Math.floor(entry.col / 2));
        }
        const cy = rows[rowIdx];
        stations.push({
            x: boxX + 26,
            y: cy,
            box: Rect(boxX, cy - rowH * 0.5, boxW, rowH),
        });
    }
    return {
        marginX: m,
        headerY,
        winX,
        winY,
        winW,
        winH,
        infoTitleY,
        infoVolY,
        infoWhisperY,
        infoRuleY,
        listTop: top,
        listBottom: listBottomFixed,
        rowH,
        rowY: rows,
        halfW,
        actionY: fr.bottomY + 6,
        actionH,
        stations,
    };
}

function drawDiamond(
    draw: DrawNode.Type,
    cx: number,
    cy: number,
    r: number,
    fill: Color.Type,
    borderW: number = 0,
    borderCol?: Color.Type,
): void {
    const pts = [
        Vec2(cx, cy + r),
        Vec2(cx + r, cy),
        Vec2(cx, cy - r),
        Vec2(cx - r, cy),
    ];
    if (borderW > 0 && borderCol !== undefined) {
        draw.drawPolygon(pts, fill, borderW, borderCol);
    } else {
        draw.drawPolygon(pts, fill);
    }
}

function drawDashedSegment(
    draw: DrawNode.Type,
    x0: number,
    y0: number,
    x1: number,
    y1: number,
    width: number,
    color: Color.Type,
    dash: number = 6,
    gap: number = 5,
): void {
    const dx = x1 - x0;
    const dy = y1 - y0;
    const len = Math.sqrt(dx * dx + dy * dy);
    if (len < 1) {
        return;
    }
    const ux = dx / len;
    const uy = dy / len;
    let d = 0;
    while (d < len) {
        const end = Math.min(len, d + dash);
        draw.drawSegment(
            Vec2(x0 + ux * d, y0 + uy * d),
            Vec2(x0 + ux * end, y0 + uy * end),
            width,
            color,
        );
        d += dash + gap;
    }
}

function drawChevron(
    draw: DrawNode.Type,
    cx: number,
    cy: number,
    size: number,
    dirX: number,
    dirY: number,
    width: number,
    color: Color.Type,
): void {
    // 沿方向 (dirX, dirY) 绘制精巧小箭角，清晰表达路径流向。
    const px = -dirY;
    const py = dirX;
    const tip = Vec2(cx + dirX * size * 0.55, cy + dirY * size * 0.55);
    const wingA = Vec2(cx - dirX * size * 0.45 + px * size * 0.55, cy - dirY * size * 0.45 + py * size * 0.55);
    const wingB = Vec2(cx - dirX * size * 0.45 - px * size * 0.55, cy - dirY * size * 0.45 - py * size * 0.55);
    draw.drawSegment(wingA, tip, width, color);
    draw.drawSegment(wingB, tip, width, color);
}

function nearestOnTrack(track: ChapterTrack, col: number): number {
    let best = -1;
    let bestDist = 999;
    let i = 0;
    for (i = 0; i < CHAPTERS.length; i++) {
        const c = CHAPTERS[i];
        if (c.track !== track) {
            continue;
        }
        const dist = Math.abs(c.col - col);
        if (dist < bestDist) {
            bestDist = dist;
            best = i;
        }
    }
    return best;
}

export class MenuRenderer {
    selected = 0;
    chapterSelected = 0;
    /** 城门分叉枢纽试玩起手血量：默认满血 3/3，可切负伤 2/3 直接体验小满 3D 分线。 */
    gatePreviewPreset: GatePreviewPreset = "full";
    pauseSelected = 0;
    settingsSelected = 0;
    saveSelected = 0;
    saveActionSelected = 0;
    epilogueSelected = 0;
    epilogueEnding: "lamp" | "reunion" = "lamp";
    epilogueBothCleared = false;
    historyCardIndex = 0;
    private historyFromEpilogue = false;
    private touchPressActive = false;
    private touchStartX = 0;
    private touchStartY = 0;
    private touchMovedDist = 0;
    /** 存在有效局中存档时，标题页首项显示「继续游戏」，无存档时保持原索引。 */
    hasSession = false;
    /** 局中存档所在章节短名（显示于「继续游戏」右侧，便于分辨续读落点） */
    sessionLabel = "";
    /** 局中自动档所在房间键与路线（用于选章地图标出「当前存档」） */
    sessionRoomKey = "";
    sessionRoute: StoryRoute = "";
    /** 跨局正式通关状态（用于选章地图双结局印记与博物馆番外回看解锁） */
    archiveChildCleared = false;
    archiveSoldierCleared = false;
    archiveMuseumSeen = false;
    /** 存档管理页当前缓存的四槽位摘要（自动档 + 档位 1..3） */
    saveSlots: SaveSlotSummary[] = [];

    setSessionRoomKey(roomKey: string): void {
        this.sessionRoomKey = roomKey;
        this.sessionLabel = roomKey !== "" ? themeOf(roomKey).shortNameZh : "";
    }

    setArchiveState(archive: { childCleared: boolean; soldierCleared: boolean; museumSeen: boolean; museumPhase?: string }): void {
        this.archiveChildCleared = archive.childCleared === true;
        this.archiveSoldierCleared = archive.soldierCleared === true;
        this.archiveMuseumSeen = archive.museumSeen === true;
        const mp = archive.museumPhase;
        this.archiveMuseumInProgress = mp === "well_reflect" || mp === "hall_walk" || mp === "lamp_turn" || mp === "return_cabinet";
        this.syncContinueState();
    }

    getChapterCount(): number {
        return CHAPTERS.length;
    }

    getChapterStationBox(index: number, w: number, h: number, safe: SafeInsets = ZERO_SAFE_INSETS): Rect.Type | undefined {
        if (index < 0 || index >= CHAPTERS.length) {
            return undefined;
        }
        if (isPortraitCanvas(w, h)) {
            return computeChapterPortraitLayout(w, h, safe).stations[index]?.box;
        }
        return computeChapterLayout(w, h, safe).stations[index]?.box;
    }
    /** 5 页三模动态图文指南渲染器（标题页含演练入口，暂停菜单只读查阅） */
    readonly tutorialBook = new TutorialBookRenderer();
    /** 操作说明/新手教程页当前操控模式分页（与 tutorialBook.modeTab 双向同步，兼容掌机/安卓测试） */
    controlsTab: InputMode = "kbm";
    /** 可选水墨 UI 交互音效回调（由 WatchFrontend 挂载，测试直调零耦合） */
    onUiSound?: (kind: UiSoundKind) => void;
    /** 音量设置项实时变化回调 */
    onAudioSettingsChanged?: (input: Input) => void;
    /** 按键辅助设置项实时变化回调 */
    onAssistSettingsChanged?: (input: Input) => void;
    /** 操控设置项实时变化回调（如锁定/切换操作模式时提示用户） */
    onControlSettingsChanged?: (input: Input, rowId: string) => void;
    /** 画面比例设置项实时变化回调（由 app.ts 挂载以立刻重算视口与留白遮幅） */
    onViewportSettingsChanged?: (input: Input) => void;
    /** 显示模式全屏切换回调（由 app.ts 挂载以同步持久化配置） */
    onToggleFullscreen?: () => void;

    private emitSound(kind: UiSoundKind): void {
        if (this.onUiSound !== undefined) {
            this.onUiSound(kind);
        }
    }

    private chaptersFromPause = false;
    private lastEndingSelected = SOLDIER_END_IDX >= 0 ? SOLDIER_END_IDX : 0;
    private chapterMuseumConfirm = false;
    private chapterMuseumConfirmSel = 1;
    private pauseShowControls = false;
    private pauseShowSettings = false;
    private pauseShowSaves = false;
    private unsavedExit?: MenuAction;
    private unsavedExitSel = 1;
    private archiveMuseumInProgress = false;
    private titleConfirmNewGame = false;
    private titleConfirmSel = 1;
    private titleTutorialPrompt = false;
    private titleTutorialSel = 0;
    /** 设置页「清除全部存档」确认状态（由 app 注入 onClearAllSaves 执行）。 */
    private settingsClearConfirm = false;
    private settingsClearSel = 1;
    onClearAllSaves?: () => void;
    private saveConfirmKind: "" | "overwrite" | "delete" = "";
    private saveConfirmSlot: SaveSlotId = 1;
    private saveConfirmSel = 1;
    private controlsTabManual = false;
    private queuedKeys: Partial<MenuKeys> = {};
    private queuedBack = false;
    private queuedSkip = false;
    private queuedPrevTab = false;
    private queuedNextTab = false;
    private splashTime = 0;
    private splashGuardT = 0;
    private time = 0;

    resetSplash(): void {
        this.splashTime = 0;
        this.splashGuardT = 0;
        this.queuedSkip = false;
        this.resetInput();
    }

    /** 将焦点定位到当前页的「退出游戏」项（供窗口关闭按钮连击引导使用）。 */
    focusQuit(screen: ScreenKind): void {
        if (screen === "title") {
            const baseItems = canQuitApp()
                ? TITLE_ITEMS
                : TITLE_ITEMS.filter(it => it.id !== "quit");
            const items = this.hasSession
                ? [{ id: "continue", zh: "继续游戏" }, ...baseItems]
                : baseItems;
            const qIdx = items.findIndex(it => it.id === "quit");
            if (qIdx >= 0) {
                this.selected = qIdx;
            }
            this.titleConfirmNewGame = false;
        } else if (screen === "play") {
            this.unsavedExit = undefined;
            this.pauseShowControls = false;
            this.pauseShowSettings = false;
            this.pauseShowSaves = false;
            this.saveConfirmKind = "";
            const allowFs = canToggleFullscreen();
            const allowQuit = canQuitApp();
            const pauseItems = PAUSE_ITEMS.filter(item =>
                (item.id !== "fullscreen" || allowFs)
                && (item.id !== "quit" || allowQuit)
                && item.id !== "ledger",
            );
            const qIdx = pauseItems.findIndex(item => item.id === "quit");
            if (qIdx >= 0) {
                this.pauseSelected = qIdx;
            }
        }
        this.resetInput();
    }

    isShowingPauseControls(): boolean {
        return this.pauseShowControls;
    }

    isShowingPauseSettings(): boolean {
        return this.pauseShowSettings;
    }

    isShowingPauseSaves(): boolean {
        return this.pauseShowSaves;
    }

    isShowingTitleConfirm(): boolean {
        return this.titleConfirmNewGame;
    }

    isShowingTitleTutorialPrompt(): boolean {
        return this.titleTutorialPrompt;
    }

    isShowingChapterMuseumConfirm(): boolean {
        return this.chapterMuseumConfirm;
    }

    private syncContinueState(): void {
        // 「继续游戏」对齐主流单机：自动档或手动槽取最近一次保存；无局中档但馆内中途退出过则接续博物馆。
        let best: SaveSlotSummary | undefined;
        let i = 0;
        for (i = 0; i < this.saveSlots.length; i++) {
            const slot = this.saveSlots[i];
            if (!slot.exists) {
                continue;
            }
            if (best === undefined || slot.savedAt > best.savedAt) {
                best = slot;
            }
        }
        if (best !== undefined) {
            this.hasSession = true;
            this.sessionRoute = best.route;
            this.setSessionRoomKey(best.roomKey);
        } else if (this.archiveMuseumInProgress) {
            this.hasSession = true;
            this.sessionRoute = "";
            this.setSessionRoomKey("museum");
        } else {
            this.hasSession = false;
            this.sessionRoute = "";
            this.setSessionRoomKey("");
        }
    }

    refreshSaveSlots(): void {
        this.saveSlots = listSaveSlots();
        this.syncContinueState();
    }

    openSaves(fromPause: boolean = false): void {
        this.refreshSaveSlots();
        this.saveSelected = fromPause ? 1 : 0;
        this.saveActionSelected = 0;
        this.saveConfirmKind = "";
        this.saveConfirmSel = 1;
        this.pauseShowControls = false;
        this.pauseShowSettings = false;
        this.pauseShowSaves = fromPause;
        this.resetInput();
    }

    openSettings(): void {
        this.settingsSelected = 0;
        this.settingsClearConfirm = false;
        this.settingsClearSel = 1;
        this.titleConfirmNewGame = false;
        this.resetInput();
    }

    openPauseSettings(): void {
        this.pauseShowControls = false;
        this.pauseShowSaves = false;
        this.pauseShowSettings = true;
        this.settingsSelected = 0;
        this.resetInput();
    }

    isChoosingChapterFromPause(): boolean {
        return this.chaptersFromPause;
    }

    openChapters(roomIndex?: number, route: StoryRoute = "", zoneIdx?: number): void {
        this.unsavedExit = undefined;
        this.chaptersFromPause = roomIndex !== undefined;
        this.chapterMuseumConfirm = false;
        this.chapterMuseumConfirmSel = 1;
        const targetKey = roomIndex !== undefined && ROOMS[roomIndex] !== undefined ? ROOMS[roomIndex].key : "";
        const desiredRoute: StoryRoute = route !== ""
            ? route
            : (targetKey === "tower" || targetKey === "xiaoman_journey" ? "child" : "");
        let lookupRoomIndex = roomIndex;
        let lookupZoneIdx = zoneIdx;
        if (targetKey === "outside") {
            lookupRoomIndex = roomIndexByKey("xiaoman_journey");
            lookupZoneIdx = 0;
        } else if (targetKey === "village") {
            lookupRoomIndex = roomIndexByKey("xiaoman_journey");
            lookupZoneIdx = 1;
        } else if (targetKey === "forest") {
            lookupRoomIndex = roomIndexByKey("xiaoman_journey");
            lookupZoneIdx = 2;
        } else if (targetKey === "tower" && desiredRoute === "child") {
            lookupRoomIndex = roomIndexByKey("xiaoman_journey");
            lookupZoneIdx = 3;
        }
        let found = CHAPTERS.findIndex(chapter => chapter.roomIndex === lookupRoomIndex
            && (lookupZoneIdx === undefined || chapter.zoneIdx === undefined || chapter.zoneIdx === lookupZoneIdx)
            && (chapter.route === undefined || desiredRoute === "" || chapter.route === desiredRoute));
        if (found < 0 && lookupRoomIndex !== undefined) {
            found = CHAPTERS.findIndex(chapter => chapter.roomIndex === lookupRoomIndex
                && (chapter.route === undefined || desiredRoute === "" || chapter.route === desiredRoute));
        }
        this.chapterSelected = Math.max(0, found);
        if (CHAPTERS[this.chapterSelected]?.isEnding) {
            this.lastEndingSelected = this.chapterSelected;
        }
        this.pauseShowControls = false;
        this.pauseShowSettings = false;
        this.pauseShowSaves = false;
        this.titleConfirmNewGame = false;
        this.resetInput();
    }

    confirmUnsavedExit(action: MenuAction): void {
        this.unsavedExit = action;
        this.unsavedExitSel = 1;
        this.chapterMuseumConfirm = false;
        this.chapterMuseumConfirmSel = 1;
        this.resetInput();
    }

    openPause(): void {
        this.unsavedExit = undefined;
        this.chapterMuseumConfirm = false;
        this.chapterMuseumConfirmSel = 1;
        this.pauseSelected = 0;
        this.pauseShowControls = false;
        this.pauseShowSettings = false;
        this.pauseShowSaves = false;
        this.saveConfirmKind = "";
        this.resetInput();
    }

    openEpilogue(ending: "lamp" | "reunion" = "lamp", bothCleared: boolean = false): void {
        this.epilogueEnding = ending;
        this.epilogueBothCleared = bothCleared;
        this.epilogueSelected = 0;
        this.resetInput();
    }

    openHistory(fromEpilogue: boolean = true): void {
        this.historyFromEpilogue = fromEpilogue;
        this.historyCardIndex = 0;
        this.resetInput();
    }

    /** 外部注入返回边沿（供 Android 系统返回键 BackButton 调用）。 */
    triggerBack(): void {
        this.queuedBack = true;
    }

    /** 页面切换后清空待消费边沿，避免切页串键。 */
    resetInput(): void {
        this.queuedKeys = {};
        this.queuedBack = false;
        this.queuedSkip = false;
        this.queuedPrevTab = false;
        this.queuedNextTab = false;
        this.controlsTabManual = false;
        this.touchPressActive = false;
        this.touchMovedDist = 0;
    }

    /** 锁存两个渲染帧之间的键盘短按（仅在含键鼠端或自动化测试中调用）。 */
    onKeyEvent(key: string): void {
        this.queuedSkip = true;
        if (key === "Up" || key === "W") {
            this.queuedKeys.up = true;
        } else if (key === "Down" || key === "S") {
            this.queuedKeys.down = true;
        } else if (key === "Left" || key === "A") {
            this.queuedKeys.left = true;
        } else if (key === "Right" || key === "D") {
            this.queuedKeys.right = true;
        } else if (key === "Return" || key === "Space") {
            this.queuedKeys.confirm = true;
        } else if (key === "Escape") {
            this.queuedBack = true;
        } else if (key === "Q" || key === "Tab") {
            this.queuedPrevTab = true;
        } else if (key === "E") {
            this.queuedNextTab = true;
        }
    }

    private readFrame(input: Input, scale: number, safe: SafeInsets): MenuFrame {
        const queued = this.queuedKeys;
        const guarded = this.splashGuardT > 0;

        // 优先使用规范化渲染帧 UI 指针；保留直接写 input.mx/fire.pressed 的验收脚本兼容
        const touchMode = input.isTouchMode();
        const useUiPtr = input.uiInside || input.uiPressed || input.uiReleased;
        const rawX = useUiPtr ? input.uiX : input.mx;
        const rawY = useUiPtr ? input.uiY : input.my;
        const rawDx = useUiPtr ? input.uiDx : input.mdx;
        const rawDy = useUiPtr ? input.uiDy : input.mdy;
        const inside = useUiPtr ? input.uiInside : input.inside;
        const ptrX = rawX / scale;
        const ptrY = rawY / scale;

        let click = false;
        let swipeLeft = false;
        let swipeRight = false;
        if (touchMode && useUiPtr) {
            // 触屏菜单改为「按下高亮预选、原位松手确认、滑离自动取消」+ 横滑翻页识别
            if (input.uiPressed) {
                this.touchPressActive = true;
                this.touchStartX = ptrX;
                this.touchStartY = ptrY;
                this.touchMovedDist = 0;
            }
            if (input.uiHeld && this.touchPressActive) {
                const d = Math.sqrt((ptrX - this.touchStartX) * (ptrX - this.touchStartX) + (ptrY - this.touchStartY) * (ptrY - this.touchStartY));
                if (d > this.touchMovedDist) {
                    this.touchMovedDist = d;
                }
            }
            if (input.uiReleased) {
                const sdx = ptrX - this.touchStartX;
                const sdy = ptrY - this.touchStartY;
                if (this.touchPressActive && Math.abs(sdx) >= 56 && Math.abs(sdx) > Math.abs(sdy) * 1.4) {
                    swipeLeft = sdx < 0;
                    swipeRight = sdx > 0;
                } else if (!this.touchPressActive || this.touchMovedDist <= 26) {
                    click = input.uiInside;
                }
                this.touchPressActive = false;
                this.touchMovedDist = 0;
            }
        } else {
            click = useUiPtr ? (input.uiInside && input.uiPressed) : (input.inside && input.fire.pressed);
        }

        const frame: MenuFrame = {
            keys: {
                up: queued.up === true || input.navUp,
                down: queued.down === true || input.navDown,
                left: queued.left === true || input.navLeft,
                right: queued.right === true || input.navRight,
                confirm: !guarded && (queued.confirm === true || input.navConfirm),
            },
            back: this.queuedBack || input.pause.pressed || input.navBack,
            prevTab: this.queuedPrevTab || input.navPrevTab,
            nextTab: this.queuedNextTab || input.navNextTab,
            skipInput: this.queuedSkip || input.splashSkipPressed,
            pointer: Vec2(ptrX, ptrY),
            inside,
            click: !guarded && click,
            rightClick: !guarded && input.uiRightPressed,
            wheelY: input.uiWheelY,
            pointerMoved: !touchMode && inside && Math.abs(rawDx) + Math.abs(rawDy) >= scale,
            touchHeld: touchMode && input.uiHeld && inside,
            swipeLeft: !guarded && swipeLeft,
            swipeRight: !guarded && swipeRight,
            mode: input.inputMode,
            layout: input.gamepadLayout,
            safe,
        };
        this.queuedKeys = {};
        this.queuedBack = false;
        this.queuedSkip = false;
        this.queuedPrevTab = false;
        this.queuedNextTab = false;
        return frame;
    }

    private verticalSelection(selected: number, boxes: Rect.Type[], frame: MenuFrame, allowWheel: boolean = true): number {
        const hit = hitIndex(boxes, frame.pointer, frame.inside);
        if ((frame.click || frame.touchHeld) && hit >= 0) {
            return hit;
        }
        if (frame.keys.up || (allowWheel && frame.wheelY > 0.1)) {
            return (selected + boxes.length - 1) % boxes.length;
        }
        if (frame.keys.down || (allowWheel && frame.wheelY < -0.1)) {
            return (selected + 1) % boxes.length;
        }
        return frame.pointerMoved && hit >= 0 && !frame.keys.confirm ? hit : selected;
    }

    updateAndDrawScreen(
        dt: number,
        screen: ScreenKind,
        input: Input,
        stage: StageRenderer,
        bgDraw: DrawNode.Type,
        bgGlow: DrawNode.Type,
        backdropArt: AssetSlotHost,
        uiArt: AssetSlotHost,
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiGlow: DrawNode.Type,
        texts: TextPool,
        w: number,
        h: number,
        uiScale: number,
        safeUi: SafeInsets = ZERO_SAFE_INSETS,
    ): MenuAction {
        this.time += dt;
        if (this.splashGuardT > 0) {
            this.splashGuardT = Math.max(0, this.splashGuardT - Math.min(0.05, Math.max(0, dt)));
        }
        const splashDissolving = screen === "splash" && this.splashTime >= 4.15;
        if (screen !== "splash" || splashDissolving) {
            if (isPortraitCanvas(w, h)) {
                // 竖屏海报式背景：16:9 主视觉贴顶安全区通栏居中，下方接墨色渐变，避免 16:9 素材被 4 倍放大裁切。
                const artW = w;
                const artH = Math.round(artW * 9 / 16);
                const artCy = h - Math.max(0, safeUi.top * uiScale) - artH * 0.5;
                if (!backdropArt.tryPlace("title_backdrop", "menu_landscape", w * 0.5, artCy, artW, artH)) {
                    stage.drawMenuBackdrop(bgDraw, bgGlow, w, h, this.time);
                }
                const inkBottom = Math.max(0, artCy - artH * 0.5);
                fillVGradRect(bgDraw, 0, 0, w, inkBottom + artH * 0.2, Color(8, 10, 16, 242), Color(8, 10, 16, 0));
            } else {
                const artW = Math.max(w, h * 16 / 9);
                const artH = artW * 9 / 16;
                if (!backdropArt.tryPlace("title_backdrop", "menu_landscape", w * 0.5, (h - artH) * 0.5, artW, artH)) {
                    stage.drawMenuBackdrop(bgDraw, bgGlow, w, h, this.time);
                }
            }
        }

        const frame = this.readFrame(input, uiScale, safeUi);
        w /= uiScale;
        h /= uiScale;

        if (screen === "splash") {
            return this.drawSplash(dt, frame, uiDraw, uiArt, texts, w, h);
        }
        if (screen === "title") {
            return this.drawTitle(frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h);
        }
        if (screen === "chapters") {
            if (this.unsavedExit !== undefined) {
                return this.drawUnsavedExit(this.unsavedExit, frame, uiDraw, uiInkDraw, uiArt, texts, w, h);
            }
            return this.drawChapters(frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h);
        }
        if (screen === "saves") {
            return this.drawSavesPanel(frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, false, false);
        }
        if (screen === "settings") {
            if (this.drawPauseSettings(frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, true)) {
                return { type: "backTitle" };
            }
            return { type: "none" };
        }
        if (screen === "epilogue") {
            return this.drawEpilogue(frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h);
        }
        if (screen === "history") {
            return this.drawHistory(frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h);
        }
        return this.drawControls(dt, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, "返回标题", true);
    }

    /**
     * 开机品牌序幕（4.65s，支持 0.25s 后键鼠、手柄、触屏或返回键任意跳过）：
     * - 0.00–2.20s：团队「局外人」Logo（T2 六边暖灯）+ Powered by Dora SSR
     * - 2.20–4.20s：游戏主标《向西守望》（G2 水墨题签）
     * - 4.20–4.65s：鸦青轻幕柔化淡出，无缝衔接标题页
     */
    private drawSplash(
        dt: number,
        frame: MenuFrame,
        uiDraw: DrawNode.Type,
        uiArt: AssetSlotHost,
        texts: TextPool,
        w: number,
        h: number,
    ): MenuAction {
        const safeDt = Math.min(0.1, Math.max(0, dt));
        this.splashTime += safeDt;
        const t = this.splashTime;

        const wantSkip = t >= 0.25 && (frame.skipInput || frame.click || frame.keys.confirm || frame.back);
        if (wantSkip || t >= 4.65) {
            this.splashTime = 0;
            if (wantSkip) {
                this.splashGuardT = 0.18;
            }
            return { type: "splashDone" };
        }

        const fadeOutCurtain = t >= 4.20 ? Math.max(0, 1 - (t - 4.20) / 0.45) : 1;
        const bgR = t < 2.20 ? 13 : 11;
        const bgG = t < 2.20 ? 16 : 13;
        const bgB = t < 2.20 ? 24 : 19;
        uiDraw.drawRect(Rect(0, 0, w, h), Color(bgR, bgG, bgB, Math.round(255 * fadeOutCurtain)));

        const smoothEnvelope = (localT: number, fadeIn: number, holdEnd: number, endT: number): number => {
            if (localT <= 0 || localT >= endT) return 0;
            if (localT < fadeIn) {
                const u = localT / fadeIn;
                return u * u * (3 - 2 * u);
            }
            if (localT <= holdEnd) return 1;
            const u = (localT - holdEnd) / Math.max(0.01, endT - holdEnd);
            return 1 - u * u * (3 - 2 * u);
        };

        const portrait = isPortraitCanvas(w, h);
        const mistW = portrait ? Math.min(w * 0.86, 520) : 560;
        if (t < 2.20) {
            const alpha = smoothEnvelope(t, 0.42, 1.72, 2.20);
            const scaleBreath = 0.985 + 0.03 * (t / 2.20);
            // 竖屏按宽度再钳一次，避免 2:1 团队标横撑出画布。
            const logoH = (portrait ? Math.min(384, h * 0.50, w * 0.92 * 0.5) : Math.min(384, h * 0.54)) * scaleBreath;
            if (!uiArt.tryPlace("brand_team_logo", "splash_team_logo", w * 0.5, h * 0.54, logoH * 2, logoH, { opacity: alpha, layer: 2 })) {
                texts.put("banner", "OUTSIDER", w * 0.5, h * 0.52, toColor(PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 6.0, alpha, 0);
            }
            texts.put("xs", "Powered by Dora SSR", w * 0.5, portrait ? 184 + frame.safe.bottom * 0.4 : 58 + frame.safe.bottom * 0.4, toColor(PALETTE.textDim), 0.5, 0.5, TextAlign.Center, 1.8, alpha * 0.62, 0);
        } else if (t < 4.25) {
            const localT = t - 2.20;
            const alpha = smoothEnvelope(localT, 0.45, 1.60, 2.05);
            const sway = Math.sin(localT * 1.1) * (portrait ? 5 : 8);
            drawMistCurve(uiArt, "splash_game_mist", w * 0.5 + sway, h * 0.46, mistW, 110, PALETTE.jadeMist, 0.16 * alpha, 1);
            const scaleBreath = 0.985 + 0.028 * (localT / 2.05);
            const logoH = (portrait
                ? Math.min(310, h * 0.44, w * 0.92 / 2.4)
                : Math.min(310, h * 0.44)) * scaleBreath;
            if (!uiArt.tryPlace("brand_game_logo_h", "splash_game_logo", w * 0.5, h * 0.52, logoH * 2.4, logoH, { opacity: alpha, layer: 2 })) {
                texts.put("title", "向西守望", w * 0.5, h * 0.52, toColor(PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 8.0, alpha, 0);
            }
        }

        if (t >= 0.35 && t < 4.15) {
            const hintA = Math.min(1, (t - 0.35) / 0.35) * 0.52;
            const skipText = getActiveTarget().splashSkipHint(frame.mode, frame.layout);
            if (portrait) {
                texts.put("xs", skipText, w * 0.5, 120 + frame.safe.bottom * 0.4, toColor(PALETTE.textDim), 0.5, 0.5, TextAlign.Center, 1.4, hintA, 0);
            } else {
                texts.put("xs", skipText, w - 48 - frame.safe.right * 0.6, 36 + frame.safe.bottom * 0.4, toColor(PALETTE.textDim), 1, 0.5, TextAlign.Right, 1.4, hintA, 0);
            }
        }

        return { type: "none" };
    }

    private drawTitle(
        frame: MenuFrame,
        input: Input,
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiArt: AssetSlotHost,
        uiGlow: DrawNode.Type,
        texts: TextPool,
        w: number,
        h: number,
    ): MenuAction {
        if (isPortraitCanvas(w, h)) {
            return this.drawTitlePortrait(frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h);
        }
        fillHGradRect(uiDraw, 0, 0, w * 0.22 + frame.safe.left * 0.5, h, Color(9, 11, 18, 192), Color(9, 11, 18, 116));
        fillHGradRect(uiDraw, w * 0.22 + frame.safe.left * 0.5, 0, w * 0.28, h, Color(9, 11, 18, 116), Color(9, 11, 18, 0));
        fillVGradRect(uiDraw, 0, 0, w, 78, Color(8, 10, 16, 138), Color(8, 10, 16, 0));

        const extraH = Math.max(0, h - 720);
        const titleX = 148 + frame.safe.left * 0.6;
        const topY = h - 104 - frame.safe.top * 0.4;
        const charStep = 66;
        const sway = Math.sin(this.time * 0.7) * 5;
        drawMistCurve(uiArt, "title_mist_wisp", titleX + 86 + sway, topY - 122, 340, 82, PALETTE.jadeMist, 0.20, -1);
        uiArt.tryPlace("ink_petal_mist", "title_petals", titleX + 12, topY - 102, 230, 210, {
            color: toColor(PALETTE.inkMist), opacity: 0.40, layer: -1,
        });

        // 主标题区：优先使用定稿竖版水墨题签主标，缺失时回退至龙藏体逐字竖排 + 朱砂孤印
        const placedBrandTitle = uiArt.tryPlace("brand_game_logo_v", "title_brand_v", titleX + 22, topY - 106, 240, 304, {
            opacity: 0.98, layer: 3,
        });
        if (!placedBrandTitle) {
            uiArt.tryPlace("ink_vstream", "title_vstream", titleX - 48, topY - 100, 34, 290, {
                color: toColor(PALETTE.silkDim), opacity: 0.48, layer: 1,
            });
            let c = 0;
            for (c = 0; c < VERTICAL_TITLE.length; c++) {
                texts.put(
                    "title",
                    VERTICAL_TITLE[c],
                    titleX,
                    topY - c * charStep,
                    toColor(PALETTE.textBright),
                    0.5,
                    0.5,
                    TextAlign.Center,
                    0,
                    0.98,
                    0.10,
                    Color(8, 10, 16, 210),
                );
            }
            drawLoneSeal(
                uiInkDraw,
                uiArt,
                texts,
                "title_lone_seal",
                titleX + 46,
                topY - 3 * charStep + 8,
                26,
                52,
                "守",
                "望",
                PALETTE.sealRed,
                PALETTE.sealText,
                0.94,
                4,
            );
        }

        // 古画错落竖排题跋
        const colRightX = placedBrandTitle ? titleX + 190 : titleX + 132;
        const colLeftX = placedBrandTitle ? titleX + 160 : titleX + 102;
        const poemStep = 22;
        let p = 0;
        for (p = 0; p < EPIGRAPH_RIGHT.length; p++) {
            const ch = EPIGRAPH_RIGHT[p];
            if (ch !== "") {
                texts.put("xs", ch, colRightX, topY - 22 - p * poemStep, toColor(PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 0, 0.86, 0.08);
            }
        }
        for (p = 0; p < EPIGRAPH_LEFT.length; p++) {
            texts.put("xs", EPIGRAPH_LEFT[p], colLeftX, topY - 68 - p * poemStep, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0, 0.90, 0.08);
        }

        // 按平台能力决定是否显示「退出游戏」（桌面原生与独立 Android APK 显示，Web / Dora Go 隐藏）
        const baseItems = canQuitApp()
            ? TITLE_ITEMS
            : TITLE_ITEMS.filter(it => it.id !== "quit");
        const items = this.hasSession
            ? [{ id: "continue", zh: "继续游戏" }, ...baseItems]
            : baseItems;
        if (this.selected >= items.length) {
            this.selected = 0;
        }
        const denseTitle = items.length >= 6;
        const veryDenseTitle = items.length >= 7;
        const menuX = 112 + frame.safe.left * 0.6;
        const btnW = 280;
        const btnH = veryDenseTitle ? 34 : (denseTitle ? 36 : (frame.mode === "touch" ? 44 : 40));
        const gap = veryDenseTitle ? 5 : (denseTitle ? 5 : 8);
        const startY = (veryDenseTitle ? 306 : (denseTitle ? 274 : 268)) + extraH * 0.35;
        const boxes: Rect.Type[] = [];
        let i = 0;
        for (i = 0; i < items.length; i++) {
            boxes.push(Rect(menuX - 10, startY - i * (btnH + gap), btnW + 10, btnH));
        }

        if (!this.titleConfirmNewGame) {
            const prevTitleSel = this.selected;
            this.selected = this.verticalSelection(this.selected, boxes, frame);
            if (this.selected !== prevTitleSel) {
                this.emitSound("hover");
            }
        }

        for (i = 0; i < items.length; i++) {
            const by = boxes[i].y;
            const active = !this.titleConfirmNewGame && this.selected === i;
            const cy = by + btnH * 0.5;
            const shiftX = active ? 10 : 0;

            if (active) {
                const breathe = 0.84 + 0.16 * Math.sin(this.time * 2.2);
                drawSilkRibbon(uiDraw, uiArt, "title_rib_red_" + i, menuX + 124, cy, 290, btnH, PALETTE.rougeSoft, 0.52 * breathe, 0);
                drawHairline(uiInkDraw, uiArt, "title_rib_line_" + i, menuX + 114, by + 4, 230, PALETTE.silkLine, 0.42 * breathe, false, 2);
                drawBlossomDot(uiInkDraw, uiArt, "title_dot_" + i, menuX + 14, cy, 15, PALETTE.rouge, 0.96, 4);
                fillRadialGlow(uiGlow, menuX + 14, cy, 22, 16, toColor(PALETTE.rouge, 28 * breathe), Color(182, 58, 56, 0), 10);
            } else {
                drawBlossomDot(uiInkDraw, uiArt, "title_dot_" + i, menuX + 14, cy, 8, PALETTE.silkDim, 0.40, 3);
            }

            texts.put(
                veryDenseTitle ? "sm" : "md",
                items[i].zh,
                menuX + 34 + shiftX,
                cy,
                toColor(active ? PALETTE.textBright : PALETTE.textMid),
                0,
                0.5,
                TextAlign.Left,
                active ? 4.0 : 2.6,
                active ? 1.0 : 0.88,
                0.10,
            );
            if (items[i].id === "continue" && this.sessionLabel !== "") {
                texts.put(
                    "xs",
                    "· " + this.sessionLabel,
                    menuX + 168 + shiftX,
                    cy,
                    toColor(active ? PALETTE.amberCore : PALETTE.textDim),
                    0,
                    0.5,
                    TextAlign.Left,
                    1.2,
                    active ? 0.92 : 0.72,
                    0.08,
                );
            }
        }

        const titleHint = getActiveTarget().titleFooterHint(frame.mode, frame.layout);
        texts.put("xs", titleHint, menuX + 12, 34 + frame.safe.bottom * 0.45, toColor(PALETTE.textDim), 0, 0.5, TextAlign.Left, 1.4, 0.88, 0.08);

        // 右下角克制团队落款（局外人 T2 微光角标）
        const badgeRight = w - frame.safe.right * 0.5;
        const badgeY = 42 + frame.safe.bottom * 0.4;
        fillHGradRect(uiDraw, badgeRight - 270, 0, 270 + frame.safe.right * 0.5, 86, Color(8, 10, 16, 0), Color(8, 10, 16, 204));
        uiArt.tryPlace("brand_team_badge", "title_team_badge", badgeRight - 118, badgeY, 168, 54, {
            opacity: 0.95, layer: 3,
        });

        if (this.titleConfirmNewGame) {
            const dlgRes = this.drawConfirmDialog(
                frame,
                uiDraw,
                uiInkDraw,
                uiArt,
                texts,
                w,
                h,
                "开启新旅程",
                "开始新游戏会从序章重新开始并覆盖自动存档；手动槽位与已解锁内容（通关记录、时间穿梭器、博物馆）保留。",
                "确认开始",
                "取消返回",
                this.titleConfirmSel,
                (sel: number) => {
                    this.titleConfirmSel = sel;
                },
            );
            if (dlgRes === "confirm") {
                this.titleConfirmNewGame = false;
                this.emitSound("start");
                this.resetInput();
                return { type: "start" };
            }
            if (dlgRes === "cancel") {
                this.titleConfirmNewGame = false;
                this.emitSound("back");
                this.resetInput();
            }
            return { type: "none" };
        }

        if (this.titleTutorialPrompt) {
            return this.drawFirstStartTutorialPrompt(frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h);
        }

        const hit = frame.click ? hitIndex(boxes, frame.pointer, frame.inside) : -1;
        if (hit >= 0 || frame.keys.confirm) {
            const idx = hit >= 0 ? hit : this.selected;
            const id = items[idx].id;
            if (id === "continue") { this.emitSound("start"); return { type: "continue" }; }
            if (id === "start") {
                if (this.saveSlots.length > 0 && this.saveSlots[0].status !== "missing") {
                    this.titleConfirmNewGame = true;
                    this.titleConfirmSel = 1;
                    this.emitSound("confirm");
                    this.resetInput();
                    return { type: "none" };
                }
                if (this.saveSlots.length > 0 && !input.settings.tutorialPrompted) {
                    this.titleTutorialPrompt = true;
                    this.titleTutorialSel = 0;
                    this.emitSound("confirm");
                    this.resetInput();
                    return { type: "none" };
                }
                this.emitSound("start");
                return { type: "start" };
            }
            if (id === "chapters") { this.emitSound("confirm"); return { type: "openChapters" }; }
            if (id === "saves") {
                this.openSaves(false);
                this.emitSound("confirm");
                return { type: "openSaves" };
            }
            if (id === "settings") {
                this.openSettings();
                this.emitSound("confirm");
                return { type: "openSettings" };
            }
            if (id === "quit") { this.emitSound("back"); return { type: "quit" }; }
            this.tutorialBook.reset(frame.mode);
            this.controlsTab = this.tutorialBook.modeTab;
            this.controlsTabManual = false;
            this.emitSound("confirm");
            return { type: "openControls" };
        }
        return { type: "none" };
    }

    /** 竖屏标题页：竖向居中主标 + 底部全宽菜单列表（每项 52~72 高），题跋仅在宽画布显示。 */
    private drawTitlePortrait(
        frame: MenuFrame,
        input: Input,
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiArt: AssetSlotHost,
        uiGlow: DrawNode.Type,
        texts: TextPool,
        w: number,
        h: number,
    ): MenuAction {
        const fr = computePortraitFrame(w, h, frame.safe);
        const cx = fr.centerX;
        const marginX = fr.marginX;
        // 底部 58% 通栏暗幕：竖屏标题改为「上画下山」竖向构图，替代横屏左列暗幕。
        fillVGradRect(uiDraw, 0, 0, w, h * 0.58, Color(9, 11, 18, 232), Color(9, 11, 18, 0));
        fillVGradRect(uiDraw, 0, h - 96, w, 96, Color(8, 10, 16, 150), Color(8, 10, 16, 0));

        const shortCanvas = h < 900;
        const charStep = Math.min(66, h * 0.052);
        const titleTop = h - Math.max(16, frame.safe.top * 0.55) - (shortCanvas ? 70 : 96);
        const sway = Math.sin(this.time * 0.7) * 5;
        drawMistCurve(uiArt, "title_mist_wisp", cx + sway, titleTop - charStep * 1.8, Math.min(w * 0.82, 360), 92, PALETTE.jadeMist, 0.20, -1);
        uiArt.tryPlace("ink_petal_mist", "title_petals", cx, titleTop - charStep * 2.2, 240, 230, {
            color: toColor(PALETTE.inkMist), opacity: 0.36, layer: -1,
        });

        // 主标题：优先竖版题签；缺失时龙藏体逐字竖排 + 朱砂孤印
        const brandW = Math.min(240, w * 0.52, shortCanvas ? Math.max(150, Math.round(h * 0.19)) : 240);
        const brandH = Math.round(brandW * 304 / 240);
        const brandCy = titleTop - charStep * 1.5;
        const placedBrandTitle = uiArt.tryPlace("brand_game_logo_v", "title_brand_v", cx, brandCy, brandW, brandH, {
            opacity: 0.98, layer: 3,
        });
        if (!placedBrandTitle) {
            let c = 0;
            for (c = 0; c < VERTICAL_TITLE.length; c++) {
                texts.put(
                    "title",
                    VERTICAL_TITLE[c],
                    cx,
                    titleTop - c * charStep,
                    toColor(PALETTE.textBright),
                    0.5,
                    0.5,
                    TextAlign.Center,
                    0,
                    0.98,
                    0.10,
                    Color(8, 10, 16, 210),
                );
            }
            drawLoneSeal(
                uiInkDraw,
                uiArt,
                texts,
                "title_lone_seal_p",
                cx + Math.min(48, w * 0.10),
                titleTop - 3 * charStep - 28,
                26,
                52,
                "守",
                "望",
                PALETTE.sealRed,
                PALETTE.sealText,
                0.94,
                4,
            );
        }

        // 题跋竖列仅在宽画布（平板/桌面竖屏）显示，手机宽度下省略避免与主标重叠。
        const titleAreaBottom = placedBrandTitle
            ? brandCy - brandH * 0.5 - 18
            : titleTop - 3 * charStep - 92;
        if (w >= 600) {
            const colRightX = cx + Math.min(150, w * 0.22);
            const colLeftX = cx - Math.min(150, w * 0.22);
            const poemStep = 22;
            let p = 0;
            for (p = 0; p < EPIGRAPH_RIGHT.length; p++) {
                const ch = EPIGRAPH_RIGHT[p];
                if (ch !== "") {
                    texts.put("xs", ch, colRightX, titleTop - 22 - p * poemStep, toColor(PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 0, 0.86, 0.08);
                }
            }
            for (p = 0; p < EPIGRAPH_LEFT.length; p++) {
                texts.put("xs", EPIGRAPH_LEFT[p], colLeftX, titleTop - 68 - p * poemStep, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0, 0.90, 0.08);
            }
        }

        // 菜单：底部全宽列表
        const baseItems = canQuitApp()
            ? TITLE_ITEMS
            : TITLE_ITEMS.filter(it => it.id !== "quit");
        const items = this.hasSession
            ? [{ id: "continue", zh: "继续游戏" }, ...baseItems]
            : baseItems;
        if (this.selected >= items.length) {
            this.selected = 0;
        }
        const footerY = fr.bottomY + 18;
        const minBottom = footerY + 40;
        const maxTop = titleAreaBottom - 18;
        const itemGap = Math.max(6, Math.min(14, Math.round(h * 0.011)));
        const fitH = Math.floor((maxTop - minBottom - itemGap * (items.length - 1)) / Math.max(1, items.length));
        const btnH = Math.max(30, Math.min(64, fitH));
        const totalH = items.length * btnH + (items.length - 1) * itemGap;
        const slack = Math.max(0, maxTop - minBottom - totalH);
        const listTop = maxTop - Math.floor(slack * 0.45);
        const btnX = marginX;
        const btnW = w - marginX * 2;
        const boxes: Rect.Type[] = [];
        let i = 0;
        for (i = 0; i < items.length; i++) {
            boxes.push(Rect(btnX, listTop - (i + 1) * btnH - i * itemGap, btnW, btnH));
        }

        const titleModalOpen = this.titleConfirmNewGame || this.titleTutorialPrompt;
        if (!titleModalOpen) {
            const prevTitleSel = this.selected;
            this.selected = this.verticalSelection(this.selected, boxes, frame);
            if (this.selected !== prevTitleSel) {
                this.emitSound("hover");
            }
        }

        for (i = 0; i < items.length; i++) {
            const box = boxes[i];
            const active = !titleModalOpen && this.selected === i;
            const cy = box.y + btnH * 0.5;
            if (active) {
                const breathe = 0.84 + 0.16 * Math.sin(this.time * 2.2);
                drawSilkRibbon(uiDraw, uiArt, "title_rib_p_" + i, cx, cy, btnW + 20, btnH - 4, PALETTE.rougeSoft, 0.52 * breathe, 0);
                drawHairline(uiInkDraw, uiArt, "title_rib_line_p_" + i, cx, box.y + 5, btnW - 60, PALETTE.silkLine, 0.42 * breathe, false, 2);
                drawBlossomDot(uiInkDraw, uiArt, "title_dot_p_" + i, box.x + 28, cy, 15, PALETTE.rouge, 0.96, 4);
                fillRadialGlow(uiGlow, box.x + 28, cy, 22, 16, toColor(PALETTE.rouge, 28 * breathe), Color(182, 58, 56, 0), 10);
            } else {
                drawBlossomDot(uiInkDraw, uiArt, "title_dot_p_" + i, box.x + 28, cy, 8, PALETTE.silkDim, 0.40, 3);
            }
            texts.put(
                "md",
                items[i].zh,
                box.x + 54,
                cy,
                toColor(active ? PALETTE.textBright : PALETTE.textMid),
                0,
                0.5,
                TextAlign.Left,
                active ? 4.0 : 2.6,
                active ? 1.0 : 0.88,
                0.10,
            );
            if (items[i].id === "continue" && this.sessionLabel !== "") {
                texts.put(
                    "xs",
                    "· " + this.sessionLabel,
                    box.x + btnW - 18,
                    cy,
                    toColor(active ? PALETTE.amberCore : PALETTE.textDim),
                    1,
                    0.5,
                    TextAlign.Right,
                    1.2,
                    active ? 0.92 : 0.72,
                    0.08,
                );
            }
        }

        const titleHint = getActiveTarget().titleFooterHint(frame.mode, frame.layout);
        const badgeW = Math.min(150, w * 0.28);
        const badgeH = Math.round(badgeW * 54 / 168);
        texts.put(
            "xs",
            fitVisualText(titleHint, w - marginX * 2 - badgeW - 24, 15),
            marginX,
            footerY,
            toColor(PALETTE.textDim),
            0,
            0.5,
            TextAlign.Left,
            1.2,
            0.88,
            0.08,
        );
        // 右下团队角标（与底部提示同行，贴右侧安全区）
        uiArt.tryPlace("brand_team_badge", "title_team_badge", w - marginX - badgeW * 0.5, footerY, badgeW, badgeH, {
            opacity: 0.92, layer: 3,
        });

        if (this.titleConfirmNewGame) {
            const dlgRes = this.drawConfirmDialog(
                frame,
                uiDraw,
                uiInkDraw,
                uiArt,
                texts,
                w,
                h,
                "开启新旅程",
                "开始新游戏会从序章重新开始并覆盖自动存档；手动槽位与已解锁内容（通关记录、时间穿梭器、博物馆）保留。",
                "确认开始",
                "取消返回",
                this.titleConfirmSel,
                (sel: number) => {
                    this.titleConfirmSel = sel;
                },
            );
            if (dlgRes === "confirm") {
                this.titleConfirmNewGame = false;
                this.emitSound("start");
                this.resetInput();
                return { type: "start" };
            }
            if (dlgRes === "cancel") {
                this.titleConfirmNewGame = false;
                this.emitSound("back");
                this.resetInput();
            }
            return { type: "none" };
        }

        if (this.titleTutorialPrompt) {
            return this.drawFirstStartTutorialPrompt(frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h);
        }

        const hit = frame.click ? hitIndex(boxes, frame.pointer, frame.inside) : -1;
        if (hit >= 0 || frame.keys.confirm) {
            const idx = hit >= 0 ? hit : this.selected;
            const id = items[idx].id;
            if (id === "continue") { this.emitSound("start"); return { type: "continue" }; }
            if (id === "start") {
                if (this.saveSlots.length > 0 && this.saveSlots[0].status !== "missing") {
                    this.titleConfirmNewGame = true;
                    this.titleConfirmSel = 1;
                    this.emitSound("confirm");
                    this.resetInput();
                    return { type: "none" };
                }
                if (this.saveSlots.length > 0 && !input.settings.tutorialPrompted) {
                    this.titleTutorialPrompt = true;
                    this.titleTutorialSel = 0;
                    this.emitSound("confirm");
                    this.resetInput();
                    return { type: "none" };
                }
                this.emitSound("start");
                return { type: "start" };
            }
            if (id === "chapters") { this.emitSound("confirm"); return { type: "openChapters" }; }
            if (id === "saves") {
                this.openSaves(false);
                this.emitSound("confirm");
                return { type: "openSaves" };
            }
            if (id === "settings") {
                this.openSettings();
                this.emitSound("confirm");
                return { type: "openSettings" };
            }
            if (id === "quit") { this.emitSound("back"); return { type: "quit" }; }
            this.tutorialBook.reset(frame.mode);
            this.controlsTab = this.tutorialBook.modeTab;
            this.controlsTabManual = false;
            this.emitSound("confirm");
            return { type: "openControls" };
        }
        return { type: "none" };
    }

    /** 首次点击「开始游戏」的一次性轻引导弹窗（推荐先试 4 节演练，也支持看图文指南或直接进正篇）。 */
    private drawFirstStartTutorialPrompt(
        frame: MenuFrame,
        input: Input,
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiArt: AssetSlotHost,
        uiGlow: DrawNode.Type,
        texts: TextPool,
        w: number,
        h: number,
    ): MenuAction {
        if (frame.back || frame.rightClick) {
            this.titleTutorialPrompt = false;
            this.emitSound("back");
            this.resetInput();
            return { type: "none" };
        }
        const portrait = isPortraitCanvas(w, h);
        const dlgW = portrait
            ? w - Math.max(48, Math.min(120, Math.max(frame.safe.left, frame.safe.right) * 2))
            : Math.min(620, w - 96);
        const dlgH = portrait ? 384 : 278;
        const dlgX = (w - dlgW) * 0.5;
        const dlgY = (h - dlgH) * 0.5;
        const btnW = portrait ? dlgW - 48 : dlgW - 88;
        const btnH = portrait ? 52 : 40;
        const btnGap = portrait ? 12 : 10;
        const btnX = portrait ? dlgX + 24 : dlgX + 44;
        const firstBtnY = portrait ? (dlgY + 30 + (btnH + btnGap) * 2) : (dlgY + 124);
        const boxes = [
            Rect(btnX, firstBtnY, btnW, btnH),
            Rect(btnX, firstBtnY - (btnH + btnGap), btnW, btnH),
            Rect(btnX, firstBtnY - (btnH + btnGap) * 2, btnW, btnH),
        ];

        const hit = hitIndex(boxes, frame.pointer, frame.inside);
        let cur = this.titleTutorialSel;
        if (frame.click && hit >= 0) {
            cur = hit;
        } else if (frame.keys.up || frame.keys.left || frame.wheelY > 0.25) {
            cur = (cur + 2) % 3;
        } else if (frame.keys.down || frame.keys.right || frame.wheelY < -0.25) {
            cur = (cur + 1) % 3;
        } else if (frame.pointerMoved && hit >= 0 && !frame.keys.confirm) {
            cur = hit;
        }
        if (cur !== this.titleTutorialSel) {
            this.titleTutorialSel = cur;
            this.emitSound("hover");
        }

        uiDraw.drawRect(Rect(0, 0, w, h), Color(6, 8, 14, 194));
        uiDraw.drawRect(Rect(dlgX, dlgY, dlgW, dlgH), Color(14, 18, 28, 246));
        drawFiligreeCorners(uiInkDraw, uiArt, "tut_prompt_frame", dlgX, dlgY, dlgW, dlgH, PALETTE.amberCore, 0.85, 28, true, 5);
        const promptTitle = portrait ? "初次启程 · 先熟悉操控？" : "初次启程 · 先熟悉操控与玩法？";
        texts.put("lg", promptTitle, w * 0.5, dlgY + dlgH - (portrait ? 48 : 38), toColor(PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 2.2, 0.98, 0.10);
        drawHairline(uiInkDraw, uiArt, "tut_prompt_div", w * 0.5, dlgY + dlgH - (portrait ? 76 : 64), dlgW - 88, PALETTE.silkDim, 0.58, true, 4);
        if (portrait) {
            texts.put("xs", "实战演练约 1 分钟，不留存档", w * 0.5, dlgY + dlgH - 104, toColor(PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 0.5, 0.92, 0.08);
            texts.put("xs", "随时可在标题页「新手教程」重看", w * 0.5, dlgY + dlgH - 126, toColor(PALETTE.textDim), 0.5, 0.5, TextAlign.Center, 0.5, 0.86, 0.08);
        } else {
            texts.put("xs", "实战演练约 1 分钟，不留存档；随时可在标题页「新手教程」重看。", w * 0.5, dlgY + dlgH - 86, toColor(PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 0.5, 0.92, 0.08);
        }

        const options: { label: string; accent: RGBA; primary?: boolean }[] = [
            { label: "进入新手演练（1 分钟上手 · 推荐）", accent: PALETTE.rouge, primary: true },
            { label: "先看 4 页动态图解", accent: PALETTE.amberCore },
            { label: "直接进入正篇", accent: PALETTE.silkLine },
        ];
        let bi = 0;
        for (bi = 0; bi < 3; bi++) {
            const bx = boxes[bi];
            const opt = options[bi];
            const isSel = cur === bi;
            if (isSel && opt.primary) {
                fillRadialGlow(uiGlow, bx.x + bx.width * 0.5, bx.y + bx.height * 0.5, bx.width * 0.48, 28, toColor(PALETTE.rouge, 52), Color(182, 58, 56, 0), 12);
            }
            const fillCol = isSel
                ? (opt.primary ? toColor(PALETTE.rougeSoft, 210) : Color(28, 36, 52, 224))
                : Color(18, 22, 32, 175);
            uiInkDraw.drawRect(bx, fillCol, isSel ? 1.3 : 0.85, toColor(isSel ? opt.accent : PALETTE.silkDim, isSel ? 235 : 140));
            texts.put(
                "sm",
                opt.label,
                bx.x + bx.width * 0.5,
                bx.y + bx.height * 0.5,
                toColor(isSel ? PALETTE.textBright : PALETTE.textMid),
                0.5,
                0.5,
                TextAlign.Center,
                1.4,
                isSel ? 1.0 : 0.86,
                0.08,
            );
        }

        if ((frame.click && hit >= 0) || frame.keys.confirm) {
            this.titleTutorialPrompt = false;
            input.settings.tutorialPrompted = true;
            saveControlSettings(input.settings);
            this.resetInput();
            if (cur === 0) {
                this.emitSound("start");
                return { type: "startTutorial" };
            }
            if (cur === 1) {
                this.tutorialBook.reset(frame.mode);
                this.controlsTab = this.tutorialBook.modeTab;
                this.controlsTabManual = false;
                this.emitSound("confirm");
                return { type: "openControls" };
            }
            this.emitSound("start");
            return { type: "start" };
        }
        return { type: "none" };
    }

    /** 居中水墨二次确认弹窗（用于覆盖自动存档 / 覆盖槽位 / 删除槽位 / 隐藏关卡进入确认，默认选中「取消」防误触）。 */
    private drawConfirmDialog(
        frame: MenuFrame,
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiArt: AssetSlotHost,
        texts: TextPool,
        w: number,
        h: number,
        heading: string,
        message: string,
        confirmLabel: string,
        cancelLabel: string,
        selected: number,
        setSelected: (next: number) => void,
        subMessage?: string,
    ): "none" | "confirm" | "cancel" {
        if (frame.back || frame.rightClick) {
            return "cancel";
        }
        const hasSub = subMessage !== undefined && subMessage !== "";
        const portrait = isPortraitCanvas(w, h);
        const dlgW = portrait
            ? w - Math.max(48, Math.min(120, Math.max(frame.safe.left, frame.safe.right) * 2))
            : Math.min(540, w - 120);
        const dlgH = portrait ? (hasSub ? 328 : 292) : (hasSub ? 248 : 224);
        const dlgX = (w - dlgW) * 0.5;
        const dlgY = (h - dlgH) * 0.5;
        const btnW = portrait ? dlgW - 56 : 166;
        const btnH = portrait ? 52 : 40;
        const btnGap = portrait ? 12 : 28;
        const btnY = portrait ? (dlgY + 26) : (dlgY + 28);
        const btn0X = portrait ? (dlgX + 28) : (w * 0.5 - btnW - btnGap * 0.5);
        const btn1X = portrait ? (dlgX + 28) : (w * 0.5 + btnGap * 0.5);
        // 竖屏两钮上下堆叠：确认在上、取消在下（与「上/左=确认、下/右=取消」的导航语义一致）
        const btn0Y = portrait ? (btnY + btnH + btnGap) : btnY;
        const boxes = [Rect(btn0X, btn0Y, btnW, btnH), Rect(btn1X, btnY, btnW, btnH)];

        const hit = hitIndex(boxes, frame.pointer, frame.inside);
        let cur = selected;
        if (frame.click && hit >= 0) {
            cur = hit;
        } else if (frame.keys.left || frame.keys.up) {
            cur = 0;
        } else if (frame.keys.right || frame.keys.down) {
            cur = 1;
        } else if (frame.pointerMoved && hit >= 0 && !frame.keys.confirm) {
            cur = hit;
        }
        if (cur !== selected) {
            setSelected(cur);
            this.emitSound("hover");
        }

        uiDraw.drawRect(Rect(0, 0, w, h), Color(6, 8, 14, 186));
        uiDraw.drawRect(Rect(dlgX, dlgY, dlgW, dlgH), Color(14, 17, 26, 244));
        drawFiligreeCorners(uiInkDraw, uiArt, "confirm_dlg_frame", dlgX, dlgY, dlgW, dlgH, PALETTE.silkLine, 0.85, 28, true, 5);
        const headY = portrait ? (dlgY + dlgH - 52) : (dlgY + dlgH - 44);
        texts.put(portrait ? "lg" : "lg", heading, w * 0.5, headY, toColor(PALETTE.textBright), 0.5, 0.5, TextAlign.Center, portrait ? 1.6 : 3.0, 0.98, 0.10);
        drawHairline(uiInkDraw, uiArt, "confirm_dlg_div", w * 0.5, headY - 28, dlgW - 84, PALETTE.silkDim, 0.56, true, 4);
        if (hasSub) {
            if (portrait) {
                const msgWrap = wrapBlock(message, dlgW - 56, 18, 0.8);
                let mi = 0;
                for (mi = 0; mi < msgWrap.lines.length; mi += 1) {
                    texts.put("sm", msgWrap.lines[mi], w * 0.5, headY - 56 - mi * 23, toColor(PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 0.8, 0.96, 0.08);
                }
                const subWrap = wrapBlock(subMessage, dlgW - 56, 15, 0.6);
                const subStartY = headY - 56 - msgWrap.lines.length * 23 - 6;
                for (mi = 0; mi < subWrap.lines.length; mi += 1) {
                    texts.put("xs", subWrap.lines[mi], w * 0.5, subStartY - mi * 19, toColor(PALETTE.textDim), 0.5, 0.5, TextAlign.Center, 0.6, 0.90, 0.08);
                }
            } else {
                texts.put("sm", message, w * 0.5, dlgY + dlgH - 104, toColor(PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 0.8, 0.96, 0.08);
                texts.put("xs", subMessage, w * 0.5, dlgY + dlgH - 136, toColor(PALETTE.textDim), 0.5, 0.5, TextAlign.Center, 0.6, 0.90, 0.08);
            }
        } else {
            if (portrait) {
                const msgWrap = wrapBlock(message, dlgW - 56, 18, 0.8);
                const startY = headY - (msgWrap.lines.length > 1 ? 58 : 66);
                let mi = 0;
                for (mi = 0; mi < msgWrap.lines.length; mi += 1) {
                    texts.put("sm", msgWrap.lines[mi], w * 0.5, startY - mi * 24, toColor(PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 0.8, 0.94, 0.08);
                }
            } else {
                texts.put("sm", message, w * 0.5, dlgY + dlgH - 110, toColor(PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 0.8, 0.94, 0.08);
            }
        }

        const labels = [confirmLabel, cancelLabel];
        let bi = 0;
        for (bi = 0; bi < 2; bi++) {
            const bx = boxes[bi];
            const isSel = cur === bi;
            const fillCol = isSel
                ? (bi === 0 ? toColor(PALETTE.rougeSoft, 185) : Color(32, 40, 56, 215))
                : Color(18, 22, 32, 165);
            const borderCol = isSel
                ? (bi === 0 ? PALETTE.rouge : PALETTE.amberCore)
                : PALETTE.silkDim;
            uiInkDraw.drawRect(bx, fillCol, 1.1, toColor(borderCol, isSel ? 235 : 145));
            texts.put(
                "sm",
                labels[bi],
                bx.x + bx.width * 0.5,
                bx.y + bx.height * 0.5,
                toColor(isSel ? PALETTE.textBright : PALETTE.textMid),
                0.5,
                0.5,
                TextAlign.Center,
                2.0,
                isSel ? 1.0 : 0.84,
                0.08,
            );
        }

        if ((frame.click && hit >= 0) || frame.keys.confirm) {
            return cur === 0 ? "confirm" : "cancel";
        }
        return "none";
    }

    private drawUnsavedExit(
        action: MenuAction, frame: MenuFrame, uiDraw: DrawNode.Type, uiInkDraw: DrawNode.Type,
        uiArt: AssetSlotHost, texts: TextPool, w: number, h: number,
    ): MenuAction {
        let label = "仍要返回标题";
        if (action.type === "quit") label = "仍要退出";
        if (action.type === "jump") label = "仍要进入章节";
        const decision = this.drawConfirmDialog(
            frame, uiDraw, uiInkDraw, uiArt, texts, w, h,
            "自动存档失败", "现在离开会丢失上次存档后的进度。", label, "留在游戏",
            this.unsavedExitSel, sel => { this.unsavedExitSel = sel; },
        );
        if (decision !== "none") {
            this.unsavedExit = undefined;
            this.emitSound(decision === "confirm" ? "confirm" : "back");
            this.resetInput();
        }
        return decision === "confirm" ? { ...action, discardUnsaved: true } : { type: "none" };
    }

    /** 多槽位存档管理页（自动存档 + 档案一/二/三；支持标题页读删与暂停页存取删及覆盖/删除确认）。 */
    private drawSavesPanel(
        frame: MenuFrame,
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiArt: AssetSlotHost,
        uiGlow: DrawNode.Type,
        texts: TextPool,
        w: number,
        h: number,
        fromPause: boolean,
        canSave: boolean,
    ): MenuAction {
        const backAction: MenuAction = { type: fromPause ? "backPause" : "backTitle" };
        if (this.saveSlots.length === 0) {
            this.refreshSaveSlots();
        }
        const slots = this.saveSlots;
        if (this.saveSelected >= slots.length) {
            this.saveSelected = 0;
        }

        if (this.saveConfirmKind === "" && (frame.back || frame.rightClick)) {
            this.emitSound("back");
            return backAction;
        }

        uiDraw.drawRect(Rect(0, 0, w, h), Color(10, 12, 19, 208));

        const target = getActiveTarget();
        const portrait = isPortraitCanvas(w, h);
        const pfr = computePortraitFrame(w, h, frame.safe);
        const marginX = portrait ? pfr.marginX : Math.max(96, 56 + Math.max(frame.safe.left, frame.safe.right));
        const topHeadY = portrait ? pfr.topY : h - 58 - frame.safe.top * 0.35;
        texts.put("lg", fromPause ? "存取档案" : "读取存档", marginX, topHeadY, toColor(PALETTE.textBright), 0, 0.5, TextAlign.Left, 4.0, 0.98, 0.10);
        const subDesc = fromPause
            ? (canSave ? "自动存档随进度更新 · 可存入或读取三处手动槽位" : "当前段落仅可读取或清理已有存档")
            : "存档保存在本机 · 支持自动存档与三处独立槽位";
        if (portrait) {
            texts.put("xs", subDesc, marginX, topHeadY - 28, toColor(PALETTE.amberCore), 0, 0.5, TextAlign.Left, 1.2, 0.86, 0.08);
        } else {
            texts.put("xs", subDesc, marginX + 168, topHeadY - 2, toColor(PALETTE.amberCore), 0, 0.5, TextAlign.Left, 1.2, 0.86, 0.08);
        }
        drawHairline(uiInkDraw, uiArt, "saves_top_line", w * 0.5, topHeadY - (portrait ? 48 : 30), w - marginX * 2, PALETTE.silkDim, 0.60, true, 2);

        const panelW = portrait ? w - marginX * 2 : Math.min(880, w - marginX * 2);
        const panelX = (w - panelW) * 0.5;
        const cardGap = portrait ? 14 : 16;
        const footerBase = portrait ? (pfr.bottomY + 10) : (38 + frame.safe.bottom * 0.45);
        const listTop = portrait ? topHeadY - 66 : topHeadY - 58;
        const listBottom = portrait ? footerBase + 72 : 0;
        let cardH = 92;
        if (portrait) {
            const avail = Math.max(slots.length * 104, listTop - listBottom);
            cardH = Math.max(104, Math.min(168, Math.floor((avail - cardGap * (slots.length - 1)) / Math.max(1, slots.length))));
        }
        const cardsTotalH = slots.length * cardH + Math.max(0, slots.length - 1) * cardGap;
        const cardsSlack = portrait ? Math.max(0, listTop - listBottom - cardsTotalH) : 0;
        const firstTop = listTop - Math.floor(cardsSlack * 0.5);
        const cardBoxes: Rect.Type[] = [];
        let i = 0;
        for (i = 0; i < slots.length; i++) {
            const cyBottom = firstTop - (i + 1) * cardH - i * cardGap;
            cardBoxes.push(Rect(panelX, cyBottom, panelW, cardH));
        }

        const actionsForSlot = (slot: SaveSlotSummary): { id: "save" | "load" | "delete"; zh: string }[] => {
            const acts: { id: "save" | "load" | "delete"; zh: string }[] = [];
            if (fromPause && canSave && slot.id !== "auto" && slot.status !== "unsupported") {
                acts.push({ id: "save", zh: slot.status !== "missing" ? "覆盖保存" : "存入此档" });
            }
            if (slot.exists) {
                acts.push({ id: "load", zh: "读取" });
            }
            if (slot.status !== "missing") {
                acts.push({ id: "delete", zh: "删除" });
            }
            return acts;
        };

        if (this.saveConfirmKind === "") {
            const prevSel = this.saveSelected;
            this.saveSelected = this.verticalSelection(this.saveSelected, cardBoxes, frame);
            if (this.saveSelected !== prevSel) {
                this.saveActionSelected = 0;
                this.emitSound("hover");
            }
        }

        const slotTitleOf = (id: SaveSlotId): string => {
            if (id === "auto") return "自动存档";
            if (id === 1) return "档案一";
            if (id === 2) return "档案二";
            return "档案三";
        };

        let activeActionBoxes: Rect.Type[] = [];
        let activeActions: { id: "save" | "load" | "delete"; zh: string }[] = [];

        for (i = 0; i < slots.length; i++) {
            const slot = slots[i];
            const box = cardBoxes[i];
            const active = this.saveSelected === i && this.saveConfirmKind === "";
            const acts = actionsForSlot(slot);
            if (this.saveSelected === i) {
                activeActions = acts;
                if (this.saveActionSelected >= acts.length) {
                    this.saveActionSelected = 0;
                }
            }

            const cardBg = active ? Color(22, 26, 38, 224) : Color(13, 16, 24, 182);
            const cardBorder = active ? PALETTE.rouge : PALETTE.silkDim;
            uiInkDraw.drawRect(box, cardBg, active ? 1.3 : 0.8, toColor(cardBorder, active ? 225 : 120));
            // 竖屏卡内两行：第一行名称 + 章标签，第二行血量/时长；动作钮改卡内底部整行三等分。
            const touchBtn = frame.mode === "touch";
            const portraitBtnH = Math.max(32, Math.min(touchBtn ? 44 : 36, Math.round(cardH * 0.28)));
            const portraitActY = box.y + 8;
            const portraitTitleY = box.y + cardH - Math.round(cardH * 0.26);
            const portraitPartsY = portrait ? (portraitActY + portraitBtnH + 14) : (box.y + 26);
            const dotY = portrait ? portraitTitleY : (box.y + box.height - 28);
            if (active) {
                const breathe = 0.84 + 0.16 * Math.sin(this.time * 2.2);
                drawSilkRibbon(uiDraw, uiArt, "save_rib_" + i, panelX + panelW * 0.5, box.y + box.height * 0.5, panelW + 10, box.height - 6, PALETTE.rougeSoft, 0.24 * breathe, 0);
                drawBlossomDot(uiInkDraw, uiArt, "save_dot_" + i, box.x + 22, dotY, 13, PALETTE.rouge, 0.96, 4);
                fillRadialGlow(uiGlow, box.x + 22, dotY, 18, 14, toColor(PALETTE.rouge, 24 * breathe), Color(182, 58, 56, 0), 10);
            } else {
                drawBlossomDot(uiInkDraw, uiArt, "save_dot_" + i, box.x + 22, dotY, 7, PALETTE.silkDim, 0.48, 3);
            }

            const titleX = box.x + 44;
            const titleY = portrait ? portraitTitleY : (box.y + box.height - 28);
            const tagX = portrait ? (box.x + Math.min(170, panelW * 0.36)) : (titleX + 118);
            texts.put("md", slotTitleOf(slot.id), titleX, titleY, toColor(active ? PALETTE.textBright : PALETTE.textMid), 0, 0.5, TextAlign.Left, 2.2, active ? 1.0 : 0.88, 0.08);

            if (slot.exists) {
                const rt = themeOf(slot.roomKey);
                const routeZh = slot.route === "soldier" ? "周戍线" : (slot.route === "child" ? "小满线" : "序章");
                const chapTag = rt.shortNameZh + " · " + routeZh;
                texts.put("sm", chapTag, tagX, titleY, toColor(slot.route === "soldier" ? PALETTE.cyanCore : PALETTE.amberCore), 0, 0.5, TextAlign.Left, 1.4, 0.94, 0.08);

                const parts: string[] = [];
                parts.push("血量 " + slot.hp + "/" + slot.maxHp);
                const dur = formatPlayDuration(slot.playSeconds);
                if (dur !== "") {
                    parts.push("时长 " + dur);
                }
                const savedStr = formatSavedAt(slot.savedAt);
                if (savedStr !== "") {
                    parts.push("保存于 " + savedStr);
                }
                if (slot.recovered) {
                    parts.push("备份恢复");
                }
                const partsStr = parts.join("   ·   ");
                texts.put("xs", portrait ? fitVisualText(partsStr, panelW - 88, 15) : partsStr, titleX, portraitPartsY, toColor(PALETTE.textDim), 0, 0.5, TextAlign.Left, 0.8, 0.88, 0.08);
            } else if (slot.status === "corrupt" || slot.status === "unsupported") {
                texts.put("sm", slot.status === "corrupt" ? "存档已损坏" : "版本不兼容", tagX, titleY, toColor(PALETTE.rouge), 0, 0.5, TextAlign.Left, 1.4, 0.94, 0.08);
                texts.put("xs", slot.status === "unsupported" ? "请用保存时的游戏版本读取，或删除此档" : "可删除此档后重新保存", titleX, portraitPartsY, toColor(PALETTE.textDim), 0, 0.5, TextAlign.Left, 0.8, 0.82, 0.08);
            } else {
                texts.put("sm", "空档", tagX, titleY, toColor(PALETTE.textDim), 0, 0.5, TextAlign.Left, 1.4, 0.72, 0.08);
                const emptyTip = slot.id === "auto"
                    ? "推进剧情、切房或暂停时自动记录"
                    : (fromPause && canSave
                        ? (frame.mode === "touch"
                            ? (portrait ? "轻触下方「存入此档」保存当前进度" : "轻触右侧「存入此档」保存当前进度")
                            : (frame.mode === "gamepad"
                                ? ("按 " + target.keyTagFor("confirm", "gamepad", frame.layout) + (portrait ? " 或点下方「存入此档」保存进度" : " 或点右侧「存入此档」保存进度"))
                                : (portrait ? "按回车或点击下方「存入此档」保存当前进度" : "按回车或点击右侧「存入此档」保存当前进度")))
                        : "游玩中可在暂歇菜单手动保存");
                texts.put("xs", emptyTip, titleX, portraitPartsY, toColor(PALETTE.textDim), 0, 0.5, TextAlign.Left, 0.8, 0.70, 0.08);
            }

            // 操作按钮组：横屏右贴、竖屏卡内底部整行三等分
            const btnW = touchBtn ? 102 : 88;
            const btnH = touchBtn ? 38 : 30;
            const btnGap = touchBtn ? 10 : 8;
            const totalActW = acts.length > 0 ? (acts.length * btnW + (acts.length - 1) * btnGap) : 0;
            const actStartX = portrait
                ? box.x + Math.round(panelW * 0.04)
                : box.x + box.width - 18 - totalActW;
            const actY = portrait ? portraitActY : (box.y + (box.height - btnH) * 0.5);
            const portraitColW = Math.floor((panelW - Math.round(panelW * 0.08) - 20) / 3);
            const rowBtnBoxes: Rect.Type[] = [];
            let ai = 0;
            for (ai = 0; ai < acts.length; ai++) {
                const bx = Rect(
                    portrait ? (actStartX + ai * (portraitColW + 10)) : (actStartX + ai * (btnW + btnGap)),
                    actY,
                    portrait ? portraitColW : btnW,
                    portrait ? portraitBtnH : btnH,
                );
                rowBtnBoxes.push(bx);
                const btnFocused = active && this.saveActionSelected === ai;
                const btnHover = this.saveConfirmKind === "" && frame.inside && bx.containsPoint(frame.pointer);
                const highlight = btnFocused || btnHover;
                const isDel = acts[ai].id === "delete";
                const bg = highlight
                    ? (isDel ? Color(118, 36, 36, 210) : toColor(PALETTE.rougeSoft, 195))
                    : Color(18, 22, 32, 168);
                const bd = highlight
                    ? (isDel ? PALETTE.rouge : PALETTE.amberCore)
                    : PALETTE.silkDim;
                uiInkDraw.drawRect(bx, bg, 1.0, toColor(bd, highlight ? 235 : 135));
                texts.put(
                    "xs",
                    acts[ai].zh,
                    bx.x + bx.width * 0.5,
                    bx.y + bx.height * 0.5,
                    toColor(highlight ? PALETTE.textBright : PALETTE.textMid),
                    0.5,
                    0.5,
                    TextAlign.Center,
                    0.8,
                    highlight ? 1.0 : 0.86,
                    0.08,
                );
            }
            if (this.saveSelected === i) {
                activeActionBoxes = rowBtnBoxes;
            }
        }

        const backX = marginX;
        const backY = portrait ? footerBase : (38 + frame.safe.bottom * 0.45);
        const backBox = Rect(backX - 6, backY - 6, 210, 44);
        const backHover = this.saveConfirmKind === "" && frame.inside && backBox.containsPoint(frame.pointer);
        const savesBackKey = frame.mode === "gamepad"
            ? target.keyTagFor("back", "gamepad", frame.layout)
            : (frame.mode === "touch" ? "返回" : "ESC");
        const savesKeyW = frame.mode === "touch" ? 58 : 52;
        drawSilkKeycap(uiInkDraw, texts, backX, backY + 4, savesKeyW, 24, savesBackKey, backHover ? PALETTE.rouge : PALETTE.silkDim, 0.92, backHover);
        texts.put("sm", fromPause ? "返回暂停" : "返回标题", backX + savesKeyW + 12, backY + 16, toColor(backHover ? PALETTE.textBright : PALETTE.textMid), 0, 0.5, TextAlign.Left, 1.8, 0.90, 0.08);
        const savesRightHint = frame.mode === "touch"
            ? (portrait ? "轻触槽位或下方按钮操作" : "轻触槽位或右侧按钮操作")
            : (frame.mode === "gamepad"
                ? ("上下选槽位   ·   左右选动作   ·   " + target.keyTagFor("confirm", "gamepad", frame.layout) + " 确认")
                : "上下选槽位   ·   左右选动作   ·   回车或点击确认");
        if (portrait) {
            // 竖屏：返回块与操作提示拆成上下两行，避免右侧提示挤压返回键
            texts.put("xs", savesRightHint, marginX, backY + 46, toColor(PALETTE.textDim), 0, 0.5, TextAlign.Left, 1.2, 0.78, 0.08);
        } else {
            texts.put("xs", savesRightHint, w - marginX, backY + 16, toColor(PALETTE.textDim), 1, 0.5, TextAlign.Right, 1.2, 0.78, 0.08);
        }

        if (this.saveConfirmKind !== "") {
            const isDel = this.saveConfirmKind === "delete";
            const dlgRes = this.drawConfirmDialog(
                frame,
                uiDraw,
                uiInkDraw,
                uiArt,
                texts,
                w,
                h,
                isDel ? "删除存档" : "覆盖存档",
                isDel
                    ? ("确定删除「" + slotTitleOf(this.saveConfirmSlot) + "」？删除后无法恢复。")
                    : ("确定覆盖「" + slotTitleOf(this.saveConfirmSlot) + "」？原存档进度将被替换。"),
                isDel ? "确认删除" : "确认覆盖",
                "取消",
                this.saveConfirmSel,
                (sel: number) => {
                    this.saveConfirmSel = sel;
                },
            );
            if (dlgRes === "confirm") {
                const kind = this.saveConfirmKind;
                const slotId = this.saveConfirmSlot;
                this.saveConfirmKind = "";
                this.resetInput();
                this.emitSound(kind === "delete" ? "back" : "confirm");
                return { type: kind === "delete" ? "deleteSlot" : "saveSlot", slot: slotId };
            }
            if (dlgRes === "cancel") {
                this.saveConfirmKind = "";
                this.emitSound("back");
                this.resetInput();
            }
            return { type: "none" };
        }

        if (frame.click && backHover) {
            this.emitSound("back");
            return backAction;
        }

        if (activeActions.length > 0) {
            const hitAct = hitIndex(activeActionBoxes, frame.pointer, frame.inside);
            if (frame.pointerMoved && hitAct >= 0 && !frame.keys.confirm && hitAct !== this.saveActionSelected) {
                this.saveActionSelected = hitAct;
                this.emitSound("hover");
            }
            if (frame.keys.left) {
                this.saveActionSelected = (this.saveActionSelected + activeActions.length - 1) % activeActions.length;
                this.emitSound("hover");
            } else if (frame.keys.right) {
                this.saveActionSelected = (this.saveActionSelected + 1) % activeActions.length;
                this.emitSound("hover");
            }

            let triggerIdx = -1;
            if (frame.click && hitAct >= 0) {
                this.saveActionSelected = hitAct;
                triggerIdx = hitAct;
            } else if (frame.keys.confirm) {
                triggerIdx = this.saveActionSelected;
            }

            if (triggerIdx >= 0 && triggerIdx < activeActions.length) {
                const chosen = activeActions[triggerIdx];
                const slot = slots[this.saveSelected];
                if (chosen.id === "load") {
                    this.emitSound("start");
                    this.resetInput();
                    return { type: "loadSlot", slot: slot.id };
                }
                if (chosen.id === "save") {
                    if (slot.status !== "missing") {
                        this.saveConfirmKind = "overwrite";
                        this.saveConfirmSlot = slot.id;
                        this.saveConfirmSel = 1;
                        this.emitSound("confirm");
                        this.resetInput();
                        return { type: "none" };
                    }
                    this.emitSound("confirm");
                    this.resetInput();
                    return { type: "saveSlot", slot: slot.id };
                }
                if (chosen.id === "delete") {
                    this.saveConfirmKind = "delete";
                    this.saveConfirmSlot = slot.id;
                    this.saveConfirmSel = 1;
                    this.emitSound("confirm");
                    this.resetInput();
                    return { type: "none" };
                }
            }
        }

        return { type: "none" };
    }

    private navigateChapter(cur: number, keys: MenuKeys): number {
        const entry = CHAPTERS[cur];
        if (entry === undefined) {
            return 0;
        }
        if (keys.left) {
            if (cur === COMMON_START) {
                if (this.archiveMuseumSeen && MUSEUM_CHAPTER_IDX >= 0) {
                    return MUSEUM_CHAPTER_IDX;
                }
                return CHILD_END_IDX >= 0 ? CHILD_END_IDX : CHAPTERS.length - 1;
            }
            if (cur === SOLDIER_START || cur === CHILD_START) {
                return GATE_CHAPTER_IDX >= 0 ? GATE_CHAPTER_IDX : Math.max(0, cur - 1);
            }
            if (cur === MUSEUM_CHAPTER_IDX) {
                return this.lastEndingSelected >= 0 ? this.lastEndingSelected : Math.max(0, cur - 1);
            }
            return Math.max(0, cur - 1);
        }
        if (keys.right) {
            if (cur === GATE_CHAPTER_IDX) {
                if (this.gatePreviewPreset === "injured" && CHILD_START >= 0) {
                    return CHILD_START;
                }
                return SOLDIER_START >= 0 ? SOLDIER_START : Math.min(CHAPTERS.length - 1, cur + 1);
            }
            if (cur === SOLDIER_END_IDX || cur === CHILD_END_IDX) {
                this.lastEndingSelected = cur;
                return MUSEUM_CHAPTER_IDX >= 0 ? MUSEUM_CHAPTER_IDX : COMMON_START;
            }
            if (cur === MUSEUM_CHAPTER_IDX) {
                return COMMON_START;
            }
            return Math.min(CHAPTERS.length - 1, cur + 1);
        }
        if (keys.down) {
            if (entry.track === "common") {
                const next = nearestOnTrack("soldier", entry.col);
                return next >= 0 ? next : cur;
            }
            if (entry.track === "soldier") {
                const next = nearestOnTrack("child", entry.col);
                return next >= 0 ? next : cur;
            }
            if (entry.track === "extra" && CHILD_END_IDX >= 0) {
                return CHILD_END_IDX;
            }
            return cur;
        }
        if (keys.up) {
            if (entry.track === "child") {
                const next = nearestOnTrack("soldier", entry.col);
                return next >= 0 ? next : cur;
            }
            if (entry.track === "soldier") {
                const next = nearestOnTrack("common", entry.col);
                return next >= 0 ? next : cur;
            }
            if (entry.track === "extra" && SOLDIER_END_IDX >= 0) {
                return SOLDIER_END_IDX;
            }
            return cur;
        }
        return cur;
    }

    /** 竖屏 9 行纵向时间线导航：上/下顺沿时间线推进，左/右在并行双轨（双人/小满）间切换。 */
    private navigateChapterPortrait(cur: number, keys: MenuKeys): number {
        const entry = CHAPTERS[cur];
        if (entry === undefined) {
            return 0;
        }
        if (keys.up) {
            if (cur === COMMON_START) {
                if (this.archiveMuseumSeen && MUSEUM_CHAPTER_IDX >= 0) {
                    return MUSEUM_CHAPTER_IDX;
                }
                return CHILD_END_IDX >= 0 ? CHILD_END_IDX : CHAPTERS.length - 1;
            }
            if (cur === SOLDIER_START || cur === CHILD_START) {
                return GATE_CHAPTER_IDX >= 0 ? GATE_CHAPTER_IDX : Math.max(0, cur - 1);
            }
            if (cur === MUSEUM_CHAPTER_IDX) {
                return this.lastEndingSelected >= 0 ? this.lastEndingSelected : Math.max(0, cur - 1);
            }
            return Math.max(0, cur - 1);
        }
        if (keys.down) {
            if (cur === GATE_CHAPTER_IDX) {
                if (this.gatePreviewPreset === "injured" && CHILD_START >= 0) {
                    return CHILD_START;
                }
                return SOLDIER_START >= 0 ? SOLDIER_START : Math.min(CHAPTERS.length - 1, cur + 1);
            }
            if (cur === SOLDIER_END_IDX || cur === CHILD_END_IDX) {
                this.lastEndingSelected = cur;
                return MUSEUM_CHAPTER_IDX >= 0 ? MUSEUM_CHAPTER_IDX : COMMON_START;
            }
            if (cur === MUSEUM_CHAPTER_IDX) {
                return COMMON_START;
            }
            return Math.min(CHAPTERS.length - 1, cur + 1);
        }
        if (keys.right && entry.track === "soldier") {
            const next = nearestOnTrack("child", entry.col);
            return next >= 0 ? next : cur;
        }
        if (keys.left && entry.track === "child") {
            const next = nearestOnTrack("soldier", entry.col);
            return next >= 0 ? next : cur;
        }
        return cur;
    }

    private isSessionChapter(entry: ChapterEntry): boolean {
        if (!this.hasSession || this.sessionRoomKey === "" || entry.room.key !== this.sessionRoomKey) {
            return false;
        }
        if (entry.zoneIdx !== undefined && entry.zoneIdx !== 0) {
            return false;
        }
        if (entry.route === undefined) {
            return true;
        }
        if (this.sessionRoute === "") {
            return entry.route === "child";
        }
        return entry.route === this.sessionRoute;
    }

    private isEntryCleared(entry: ChapterEntry): boolean {
        if (entry.isMuseum) {
            return this.archiveMuseumSeen;
        }
        if (entry.isEnding && entry.route === "soldier") {
            return this.archiveSoldierCleared;
        }
        if (entry.isEnding && entry.route === "child") {
            return this.archiveChildCleared;
        }
        return false;
    }

    private drawChapters(
        frame: MenuFrame,
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiArt: AssetSlotHost,
        uiGlow: DrawNode.Type,
        texts: TextPool,
        w: number,
        h: number,
    ): MenuAction {
        if (isPortraitCanvas(w, h)) {
            return this.drawChaptersPortrait(frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h);
        }
        if (this.chapterMuseumConfirm) {
            const museumEntry = CHAPTERS[this.chapterSelected];
            if (museumEntry === undefined || !museumEntry.isMuseum) {
                this.chapterMuseumConfirm = false;
            } else {
                const bothCleared = this.archiveChildCleared && this.archiveSoldierCleared;
                const hiddenMsg = bothCleared
                    ? "这是隐藏关卡，是否直接进入体验？"
                    : "这是双结局隐藏关卡，是否直接进入体验？";
                const hiddenSub = bothCleared
                    ? "也可从正式序章旧井触发 · 章节试玩不写入正式档案"
                    : "正式解锁需双结局后入序章旧井 · 章节试玩不写正式档案";
                const dlgRes = this.drawConfirmDialog(
                    frame,
                    uiDraw,
                    uiInkDraw,
                    uiArt,
                    texts,
                    w,
                    h,
                    "进入隐藏关卡",
                    hiddenMsg,
                    "进入隐藏关",
                    "暂不进入",
                    this.chapterMuseumConfirmSel,
                    (sel: number) => {
                        this.chapterMuseumConfirmSel = sel;
                    },
                    hiddenSub,
                );
                if (dlgRes === "confirm") {
                    this.chapterMuseumConfirm = false;
                    this.emitSound("start");
                    this.resetInput();
                    return {
                        type: "jump",
                        roomIndex: museumEntry.roomIndex,
                        route: museumEntry.route,
                    };
                }
                if (dlgRes === "cancel") {
                    this.chapterMuseumConfirm = false;
                    this.emitSound("back");
                    this.resetInput();
                }
                return { type: "none" };
            }
        }

        const back: MenuAction = { type: this.chaptersFromPause ? "backPause" : "backTitle" };
        if (frame.back || frame.rightClick) {
            this.emitSound("back");
            return back;
        }

        const layout = computeChapterLayout(w, h, frame.safe);
        const stationBoxes: Rect.Type[] = [];
        let s = 0;
        for (s = 0; s < layout.stations.length; s++) {
            stationBoxes.push(layout.stations[s].box);
        }

        const prevSelected = this.chapterSelected;
        const hitStation = hitIndex(stationBoxes, frame.pointer, frame.inside);
        const keys = frame.keys;
        if (frame.click && hitStation >= 0) {
            this.chapterSelected = hitStation;
        } else if (keys.left || keys.right || keys.up || keys.down) {
            this.chapterSelected = this.navigateChapter(this.chapterSelected, keys);
        } else if (frame.wheelY > 0.1 || frame.wheelY < -0.1) {
            const step = frame.wheelY > 0.1 ? -1 : 1;
            this.chapterSelected = (this.chapterSelected + step + CHAPTERS.length) % CHAPTERS.length;
        } else if (frame.pointerMoved && hitStation >= 0 && !keys.confirm) {
            this.chapterSelected = hitStation;
        }
        if (this.chapterSelected !== prevSelected) {
            if (CHAPTERS[this.chapterSelected]?.isEnding) {
                this.lastEndingSelected = this.chapterSelected;
            }
            this.emitSound("hover");
        }

        uiDraw.drawRect(Rect(0, 0, w, h), Color(10, 12, 19, 206));

        const marginX = layout.marginX;
        const topHeadY = h - 54 - frame.safe.top * 0.35;
        texts.put("banner", "选择章节", marginX, topHeadY, toColor(PALETTE.textBright), 0, 0.5, TextAlign.Left, 4.5, 0.96, 0.10);

        // 顶栏右侧：双结局正式通关档案状态
        const badgeW = 114;
        const badgeH = 24;
        const badgeGap = 10;
        const badgeY = topHeadY - 14;
        const lampBadgeX = w - marginX - badgeW;
        const reunionBadgeX = lampBadgeX - badgeGap - badgeW;
        const drawEndingBadge = (bx: number, label: string, cleared: boolean, col: RGBA): void => {
            uiInkDraw.drawRect(
                Rect(bx, badgeY, badgeW, badgeH),
                cleared ? Color(col.r, col.g, col.b, 34) : Color(16, 20, 30, 165),
                cleared ? 1.1 : 0.7,
                toColor(cleared ? col : PALETTE.silkDim, cleared ? 215 : 105),
            );
            const dotX = bx + 14;
            const dotY = badgeY + badgeH * 0.5;
            if (cleared) {
                drawDiamond(uiInkDraw, dotX, dotY, 4.5, toColor(col, 240));
            } else {
                drawDiamond(uiInkDraw, dotX, dotY, 4.2, Color(0, 0, 0, 0), 1.0, toColor(PALETTE.silkDim, 140));
            }
            texts.put(
                "xs",
                label,
                bx + 26,
                dotY,
                toColor(cleared ? PALETTE.textBright : PALETTE.textDim),
                0,
                0.5,
                TextAlign.Left,
                1.0,
                cleared ? 0.96 : 0.72,
                0.08,
            );
        };
        drawEndingBadge(reunionBadgeX, "团圆 · 2D", this.archiveSoldierCleared, PALETTE.cyan);
        drawEndingBadge(lampBadgeX, "留灯 · 3D", this.archiveChildCleared, PALETTE.amber);

        drawHairline(uiInkDraw, uiArt, "chap_top_line", w * 0.5, topHeadY - 30, w - marginX * 2, PALETTE.silkDim, 0.58, true, 2);

        const activeEntry = CHAPTERS[this.chapterSelected];
        const activeRoom = activeEntry.room;
        const theme = themeOf(activeRoom.key);
        const activeTitleZh = activeEntry.titleOverride ?? theme.titleZh;
        const activeLineTag = activeEntry.lineTagOverride ?? theme.lineTag;
        const activeVolumeTag = activeEntry.volumeTagOverride ?? theme.volumeTagZh;
        const activeWhisper = activeEntry.whisperOverride ?? theme.introWhisper;
        const bothCleared = this.archiveChildCleared && this.archiveSoldierCleared;
        const museumHidden = activeEntry.isMuseum === true && !this.archiveMuseumSeen;
        const visualTag = activeEntry.visualMode === "3d" ? "真 3D 视角" : "2D 像素";
        const trackAccent = activeEntry.isHub
            ? PALETTE.rouge
            : activeEntry.track === "soldier"
                ? PALETTE.cyan
                : activeEntry.track === "child"
                    ? PALETTE.amber
                    : activeEntry.track === "extra"
                        ? (this.archiveMuseumSeen ? PALETTE.emerald : PALETTE.amberDim)
                        : PALETTE.silkLine;

        const winX = layout.winX;
        const winY = layout.winY;
        const winW = layout.winW;
        const winH = layout.winH;
        const winBox = Rect(winX, winY, winW, winH);
        const winHover = frame.inside && winBox.containsPoint(frame.pointer);

        uiArt.tryPlace("ink_frame_mask", "chap_win_shadow", winX + winW * 0.5, winY + winH * 0.5, winW + 38, winH + 30, {
            color: toColor(PALETTE.inkVoid), opacity: 0.88, layer: -2,
        });
        const bgSlot: AssetSlotKey = museumHidden
            ? "slide_e01_well"
            : (activeEntry.previewSlotOverride ?? (("bgFar_" + (theme.backdropKey ?? activeRoom.key)) as AssetSlotKey));
        const slotAnchorY = ASSET_SLOTS[bgSlot]?.anchorY ?? 0;
        const artH = winH - 8;
        uiArt.tryPlace(bgSlot, "chap_win_art", winX + winW * 0.5, winY + 4 + artH * slotAnchorY, winW - 8, artH, {
            opacity: museumHidden ? 0.62 : 0.94, layer: -1,
        });
        fillVGradRect(uiInkDraw, winX, winY, winW, 56, Color(10, 12, 19, 210), Color(10, 12, 19, 0));
        fillVGradRect(uiInkDraw, winX, winY + winH - 42, winW, 42, Color(10, 12, 19, 0), Color(10, 12, 19, 155));
        fillHGradRect(uiInkDraw, winX, winY, 30, winH, Color(10, 12, 19, 130), Color(10, 12, 19, 0));
        fillHGradRect(uiInkDraw, winX + winW - 30, winY, 30, winH, Color(10, 12, 19, 0), Color(10, 12, 19, 130));
        drawFiligreeCorners(uiInkDraw, uiArt, "chap_win_frame", winX, winY, winW, winH, winHover ? PALETTE.textBright : trackAccent, winHover ? 0.92 : 0.72, 30, true, 3);

        texts.put(
            "xs",
            (activeEntry.actCodeOverride ?? theme.actCode) + "  ·  " + activeLineTag + "  ·  " + visualTag,
            winX + 18,
            winY + 20,
            toColor(activeEntry.visualMode === "3d" ? PALETTE.amberCore : PALETTE.textMid),
            0,
            0.5,
            TextAlign.Left,
            1.4,
            0.94,
            0.08,
        );

        // 画窗右上角：当前正式存档 / 已通关 / 隐藏关卡微标
        const isCurrentSess = this.isSessionChapter(activeEntry);
        const isCleared = this.isEntryCleared(activeEntry);
        let winStatusLabel = "";
        let winStatusCol: RGBA = PALETTE.silkLine;
        if (isCurrentSess) {
            winStatusLabel = "当前存档";
            winStatusCol = PALETTE.cyanCore;
        } else if (museumHidden) {
            winStatusLabel = bothCleared ? "旧井可启" : "隐藏关卡";
            winStatusCol = bothCleared ? PALETTE.amber : PALETTE.amberDim;
        } else if (isCleared) {
            winStatusLabel = activeEntry.isMuseum ? "已开启" : "已通关";
            winStatusCol = activeEntry.track === "soldier" ? PALETTE.cyan : (activeEntry.isMuseum ? PALETTE.emerald : PALETTE.amber);
        }
        if (winStatusLabel !== "") {
            const stW = Math.max(76, visualTextWidth(winStatusLabel, 15) + 22);
            const stX = winX + winW - stW - 14;
            const stY = winY + winH - 34;
            uiInkDraw.drawRect(Rect(stX, stY, stW, 22), Color(12, 16, 24, 210), 0.9, toColor(winStatusCol, 200));
            texts.put("xs", winStatusLabel, stX + stW * 0.5, stY + 11, toColor(winStatusCol), 0.5, 0.5, TextAlign.Center, 1.0, 0.96, 0.06);
        }

        const infoX = winX + winW + 36;
        const infoW = Math.max(260, w - marginX - infoX);
        const infoCenterY = winY + winH * 0.5;
        drawMistCurve(uiArt, "chap_info_mist", infoX + infoW * 0.5, infoCenterY + 34, Math.min(440, infoW + 20), 82, trackAccent, 0.22, -1);

        const volTagY = winY + winH - 16;
        texts.put("xs", activeVolumeTag + "   ·   " + visualTag, infoX, volTagY, toColor(trackAccent), 0, 0.5, TextAlign.Left, 2.0, 0.95, 0.08);

        // 统一所有章节标题排版语法：使用全字库明体 xl(44px)/lg(28px)，避免龙藏子集缺字（团/厅/兄妹/牌楼巷/粮棚）
        const sep = " · ";
        const sIdx = activeTitleZh.indexOf(sep);
        const titleY = winY + winH - 60;
        if (sIdx > 0) {
            const leftPart = activeTitleZh.slice(0, sIdx);
            const rightPart = activeTitleZh.slice(sIdx + sep.length);
            const xlLW = visualTextWidth(leftPart, 44);
            const xlRW = visualTextWidth(rightPart, 44);
            const useXl = xlLW + xlRW + 40 <= infoW;
            const titleBucket = useXl ? "xl" : "lg";
            const lw = useXl ? xlLW : visualTextWidth(leftPart, 28);
            const dotGap = useXl ? 18 : 13;
            texts.put(titleBucket, leftPart, infoX, titleY, toColor(PALETTE.textBright), 0, 0.5, TextAlign.Left, useXl ? 1.8 : 1.4, 1, 0.10);
            drawBlossomDot(uiInkDraw, uiArt, "chap_title_dot", infoX + lw + dotGap, titleY - 1, useXl ? 11 : 8, activeEntry.isHub ? PALETTE.rouge : trackAccent, 0.92, 4);
            texts.put(titleBucket, rightPart, infoX + lw + dotGap * 2, titleY, toColor(PALETTE.textBright), 0, 0.5, TextAlign.Left, useXl ? 1.8 : 1.4, 1, 0.10);
        } else {
            const useXl = visualTextWidth(activeTitleZh, 44) <= infoW;
            texts.put(useXl ? "xl" : "lg", activeTitleZh, infoX, titleY, toColor(PALETTE.textBright), 0, 0.5, TextAlign.Left, 1.8, 1, 0.10);
        }

        const divY = titleY - 30;
        drawHairline(uiInkDraw, uiArt, "chap_info_line", infoX + Math.min(210, infoW * 0.5), divY, Math.min(420, infoW), PALETTE.silkDim, 0.56, false, 2);

        const whisperY = divY - 24;
        const displayWhisper = museumHidden
            ? (bothCleared ? "双结局已成，序章旧井微光已现，亦可由此入关。" : "两行结局汇流之后，旧井深处另有回响。")
            : activeWhisper;
        texts.put("sm", displayWhisper, infoX, whisperY, toColor(PALETTE.textMid), 0, 0.5, TextAlign.Left, 0.6, 0.95, 0.08);

        const ruleY = whisperY - 28;
        let ruleText = activeEntry.ruleHint ?? "";
        let ruleCol: RGBA = activeEntry.isHub
            ? PALETTE.crimsonCore
            : activeEntry.track === "soldier"
                ? PALETTE.cyan
                : activeEntry.track === "child"
                    ? PALETTE.amber
                    : PALETTE.textDim;
        if (activeEntry.isMuseum) {
            if (this.archiveMuseumSeen) {
                ruleText = "已解锁回看：直接重温博物馆西厅，不影响正式档案。";
                ruleCol = PALETTE.emerald;
            } else if (bothCleared) {
                ruleText = "隐藏关卡：可回正式序章旧井开启，亦可由此直接试玩。";
                ruleCol = PALETTE.amber;
            } else {
                ruleText = "隐藏关卡：正式解锁需双结局入旧井，亦可由此提前试玩。";
                ruleCol = PALETTE.amberDim;
            }
        }
        if (ruleText !== "") {
            texts.put("xs", ruleText, infoX, ruleY, toColor(ruleCol), 0, 0.5, TextAlign.Left, 0.4, 0.94, 0.08);
        }

        // 城门分叉枢纽专属：试玩起手血量切换（满血 3/3 进双人 2D 线 / 负伤 2/3 进小满 3D 线）
        let presetClicked = false;
        const isGateHub = activeEntry.isHub === true;
        const goY = winY + 8;
        const goH = 40;
        if (isGateHub) {
            const presetY = goY + goH + 14;
            const presetH = 28;
            const lblW = 70;
            const pillGap = 10;
            const keyHintW = frame.mode === "touch" ? 0 : 72;
            const pillW = Math.min(186, Math.max(132, Math.floor((infoW - lblW - pillGap * 2 - keyHintW) / 2)));
            const pill0X = infoX + lblW + 6;
            const pill1X = pill0X + pillW + pillGap;
            const pillBoxes = [Rect(pill0X, presetY, pillW, presetH), Rect(pill1X, presetY, pillW, presetH)];

            if (frame.prevTab || frame.nextTab) {
                this.gatePreviewPreset = this.gatePreviewPreset === "full" ? "injured" : "full";
                this.emitSound("toggle");
            }
            const hitPreset = frame.click ? hitIndex(pillBoxes, frame.pointer, frame.inside) : -1;
            if (hitPreset >= 0) {
                const nextPreset: GatePreviewPreset = hitPreset === 0 ? "full" : "injured";
                if (this.gatePreviewPreset !== nextPreset) {
                    this.gatePreviewPreset = nextPreset;
                    this.emitSound("toggle");
                }
                presetClicked = true;
            }

            texts.put("xs", "起手血量", infoX, presetY + presetH * 0.5, toColor(PALETTE.textMid), 0, 0.5, TextAlign.Left, 0.8, 0.90, 0.08);

            const drawPresetPill = (box: Rect.Type, label: string, selected: boolean, col: RGBA): void => {
                const hover = frame.inside && box.containsPoint(frame.pointer);
                uiInkDraw.drawRect(
                    box,
                    selected ? Color(col.r, col.g, col.b, 52) : Color(18, 22, 32, hover ? 205 : 165),
                    selected ? 1.3 : 0.8,
                    toColor(selected ? col : (hover ? PALETTE.silkLine : PALETTE.silkDim), selected ? 235 : 130),
                );
                texts.put(
                    "xs",
                    label,
                    box.x + box.width * 0.5,
                    box.y + box.height * 0.5,
                    toColor(selected ? PALETTE.textBright : PALETTE.textMid),
                    0.5,
                    0.5,
                    TextAlign.Center,
                    0.6,
                    selected ? 1 : 0.80,
                    0.08,
                );
            };
            drawPresetPill(pillBoxes[0], "满血 3/3 · 双人2D", this.gatePreviewPreset === "full", PALETTE.cyan);
            drawPresetPill(pillBoxes[1], "负伤 2/3 · 小满3D", this.gatePreviewPreset === "injured", PALETTE.amber);
            if (frame.mode !== "touch" && pill1X + pillW + 64 <= infoX + infoW) {
                const toggleHint = frame.mode === "gamepad" ? "LB/RB" : "Q/E 切换";
                texts.put("xs", toggleHint, pill1X + pillW + 10, presetY + presetH * 0.5, toColor(PALETTE.textDim), 0, 0.5, TextAlign.Left, 0.6, 0.72, 0.06);
            }
        }

        const goX = infoX;
        const goW = museumHidden ? 228 : 206;
        const goBox = Rect(goX, goY, goW, goH);
        const goHover = frame.inside && goBox.containsPoint(frame.pointer);
        const breathe = 0.84 + 0.16 * Math.sin(this.time * 2.4);
        const chapConfirmTag = getActiveTarget().keyTagFor("confirm", frame.mode, frame.layout);
        const goLabel = museumHidden ? "进入隐藏关" : (activeEntry.isMuseum ? "重温西厅" : "入此卷章");
        const goRibbonW = museumHidden ? 260 : 238;
        const goRibbonX = goX + (museumHidden ? 112 : 100);
        const goLineW = museumHidden ? 206 : 184;
        const goLineX = goX + (museumHidden ? 102 : 90);
        const goTagX = goX + (museumHidden ? 168 : 152);
        const goDotCol = museumHidden ? PALETTE.amber : PALETTE.rouge;
        const goRibCol = museumHidden
            ? (goHover ? PALETTE.amber : PALETTE.amberDim)
            : (goHover ? PALETTE.rouge : PALETTE.rougeSoft);
        drawSilkRibbon(uiDraw, uiArt, "chap_go_rib", goRibbonX, goY + goH * 0.5, goRibbonW, 38, goRibCol, (goHover ? 0.68 : 0.46) * breathe, 0);
        drawHairline(uiInkDraw, uiArt, "chap_go_line", goLineX, goY + 3, goLineW, PALETTE.silkLine, goHover ? 0.68 : 0.40, false, 2);
        drawBlossomDot(uiInkDraw, uiArt, "chap_go_dot", goX + 14, goY + goH * 0.5, 14, goDotCol, 0.96, 4);
        texts.put("md", goLabel, goX + 34, goY + goH * 0.5, toColor(PALETTE.textBright), 0, 0.5, TextAlign.Left, 3.4, 1, 0.10);
        texts.put("xs", chapConfirmTag, goTagX, goY + goH * 0.5, toColor(PALETTE.textDim), 0, 0.5, TextAlign.Left, 1.0, 0.82, 0.08);
        const previewHint = this.chaptersFromPause
            ? "独立试玩 · 正式档保留在自动档"
            : "独立试玩 · 不覆盖正式存档";
        if (goX + goW + 170 <= infoX + infoW) {
            texts.put("xs", previewHint, goX + goW + 18, goY + goH * 0.5, toColor(PALETTE.textDim), 0, 0.5, TextAlign.Left, 0.6, 0.78, 0.08);
        }

        // ── 下半区：真实三轨分叉驿道图 ──
        const veilCenterY = layout.veilY + layout.veilH * 0.5;
        drawSilkVeil(uiDraw, uiArt, "chap_track_veil", w * 0.5, veilCenterY, w - marginX * 1.1, layout.veilH, PALETTE.inkWash, 0.78, -2);
        drawHairline(uiInkDraw, uiArt, "chap_map_top", w * 0.5, layout.veilY + layout.veilH - 1, w - marginX * 1.4, PALETTE.silkDim, 0.28, false, 1);
        drawHairline(uiInkDraw, uiArt, "chap_map_bot", w * 0.5, layout.veilY + 1, w - marginX * 1.4, PALETTE.silkDim, 0.28, false, 1);

        const row0Y = layout.rowY[0];
        const row1Y = layout.rowY[1];
        const row2Y = layout.rowY[2];
        const spineX = layout.spineX;
        const trackX0 = layout.trackX0;
        const trackX1 = layout.trackX1;
        const conduitY = layout.conduitY;

        const soldierHighlight = activeEntry.track === "soldier" || (isGateHub && this.gatePreviewPreset === "full");
        const childHighlight = activeEntry.track === "child" || (isGateHub && this.gatePreviewPreset === "injured");
        const commonAlpha = activeEntry.track === "common" ? 195 : 135;
        const soldierAlpha = soldierHighlight ? 225 : 125;
        const childAlpha = childHighlight ? 225 : 125;
        const forkAlpha = isGateHub ? 225 : 165;

        // 左侧三条轨道头标（竖杠 + 路线名 + 条件/画面形态）
        const drawTrackHeader = (y: number, title: string, sub: string, col: RGBA, bright: boolean): void => {
            uiInkDraw.drawRect(
                Rect(layout.headerX, y - 16, 3, 32),
                toColor(col, bright ? 235 : 135),
            );
            texts.put("sm", title, layout.headerX + 12, y + 7, toColor(bright ? PALETTE.textBright : col), 0, 0.5, TextAlign.Left, 1.4, bright ? 0.98 : 0.84, 0.08);
            texts.put("xs", sub, layout.headerX + 12, y - 12, toColor(bright ? col : PALETTE.textDim), 0, 0.5, TextAlign.Left, 0.4, bright ? 0.94 : 0.78, 0.08);
        };
        drawTrackHeader(row0Y, "共通篇", "2D 像素 · 血量继承", PALETTE.silkLine, activeEntry.track === "common");
        drawTrackHeader(row1Y, "双人同行线", "满血 ≥80% · 2D 像素", PALETTE.cyan, soldierHighlight);
        drawTrackHeader(row2Y, "小满独行线", "受伤 <80% · 真 3D", PALETTE.amber, childHighlight);

        // 1) 共通主干实线（倒柜后 → 四十五秒）
        uiInkDraw.drawSegment(Vec2(trackX0, row0Y), Vec2(trackX1, row0Y), 1.15, toColor(PALETTE.silkLine, commonAlpha));

        // 2) 城门「四十五秒」分叉折线（右端下引 → 横向分线导流 → 左侧分叉总轴）
        const forkCol = toColor(PALETTE.rouge, forkAlpha);
        uiInkDraw.drawSegment(Vec2(trackX1, row0Y - 12), Vec2(trackX1, conduitY), 1.15, forkCol);
        drawChevron(uiInkDraw, trackX1, (row0Y - 12 + conduitY) * 0.5, 7, 0, -1, 1.0, forkCol);
        const midConduitX = (spineX + trackX1) * 0.5;
        const conduitGapHalf = 88;
        if (midConduitX - conduitGapHalf > spineX + 12) {
            uiInkDraw.drawSegment(Vec2(trackX1, conduitY), Vec2(midConduitX + conduitGapHalf, conduitY), 1.1, forkCol);
            uiInkDraw.drawSegment(Vec2(midConduitX - conduitGapHalf, conduitY), Vec2(spineX, conduitY), 1.1, forkCol);
            drawChevron(uiInkDraw, (trackX1 + midConduitX + conduitGapHalf) * 0.5, conduitY, 7, -1, 0, 1.0, forkCol);
            drawChevron(uiInkDraw, (spineX + midConduitX - conduitGapHalf) * 0.5, conduitY, 7, -1, 0, 1.0, forkCol);
        } else {
            uiInkDraw.drawSegment(Vec2(trackX1, conduitY), Vec2(spineX, conduitY), 1.1, forkCol);
        }
        texts.put("xs", "城门 80% 血量分线", midConduitX, conduitY, toColor(isGateHub ? PALETTE.crimsonCore : PALETTE.rouge), 0.5, 0.5, TextAlign.Center, 1.0, isGateHub ? 0.98 : 0.86, 0.08);
        drawDiamond(uiInkDraw, spineX, conduitY, 4.2, toColor(PALETTE.rouge, forkAlpha));

        // 3) 上分支：双人同行线（青色）
        const soldierLineCol = toColor(PALETTE.cyan, soldierAlpha);
        uiInkDraw.drawSegment(Vec2(spineX, conduitY - 4), Vec2(spineX, row1Y), 1.15, soldierLineCol);
        uiInkDraw.drawSegment(Vec2(spineX, row1Y), Vec2(trackX1, row1Y), 1.15, soldierLineCol);
        drawChevron(uiInkDraw, spineX + 18, row1Y, 7, 1, 0, 1.0, soldierLineCol);

        // 4) 下分支：小满独行线 3D（琥珀色）
        const childLineCol = toColor(PALETTE.amber, childAlpha);
        uiInkDraw.drawSegment(Vec2(spineX, row1Y - 2), Vec2(spineX, row2Y), 1.15, childLineCol);
        uiInkDraw.drawSegment(Vec2(spineX, row2Y), Vec2(trackX1, row2Y), 1.15, childLineCol);
        drawChevron(uiInkDraw, spineX + 18, row2Y, 7, 1, 0, 1.0, childLineCol);

        // 5) 右侧双终章汇流虚线 → 博物馆西厅
        const museumLineCol = toColor(
            this.archiveMuseumSeen ? PALETTE.emerald : (bothCleared ? PALETTE.amber : PALETTE.silkDim),
            this.archiveMuseumSeen ? 195 : (bothCleared ? 165 : 105),
        );
        drawDashedSegment(uiInkDraw, trackX1 + 12, row1Y, layout.joinX, row1Y, 0.95, museumLineCol, 5, 4);
        drawDashedSegment(uiInkDraw, trackX1 + 12, row2Y, layout.joinX, row2Y, 0.95, museumLineCol, 5, 4);
        drawDashedSegment(uiInkDraw, layout.joinX, row1Y, layout.joinX, row2Y, 0.95, museumLineCol, 5, 4);
        drawDashedSegment(uiInkDraw, layout.joinX, layout.museumY, layout.museumX - 13, layout.museumY, 0.95, museumLineCol, 5, 4);
        drawChevron(uiInkDraw, layout.museumX - 18, layout.museumY, 6.5, 1, 0, 0.95, museumLineCol);

        // 绘制 19 个章节驿站节点
        let i = 0;
        for (i = 0; i < CHAPTERS.length; i++) {
            const st = layout.stations[i];
            const sx = st.x;
            const sy = st.y;
            const entry = CHAPTERS[i];
            const rt = themeOf(entry.room.key);
            const entryShortName = entry.shortNameOverride ?? rt.shortNameZh;
            const active = this.chapterSelected === i;
            const cleared = this.isEntryCleared(entry);
            const isSess = this.isSessionChapter(entry);
            const baseCol: RGBA = entry.isHub
                ? PALETTE.rouge
                : entry.track === "soldier"
                    ? PALETTE.cyan
                    : entry.track === "child"
                        ? PALETTE.amber
                        : entry.track === "extra"
                            ? (this.archiveMuseumSeen ? PALETTE.emerald : (bothCleared ? PALETTE.amber : PALETTE.silkDim))
                            : PALETTE.silkLine;

            if (isSess && !active) {
                uiArt.tryPlace("ink_enso_fine", "chap_st_sess_" + i, sx, sy, 24, 24, {
                    color: toColor(PALETTE.cyanCore), opacity: 0.52 + 0.20 * Math.sin(this.time * 3.0), layer: 2,
                });
            }

            if (active) {
                fillRadialGlow(uiGlow, sx, sy, 25, 25, toColor(PALETTE.rouge, 38 * breathe), Color(182, 58, 56, 0), 12);
                uiArt.tryPlace("ink_enso_fine", "chap_st_ring_" + i, sx, sy, 31, 31, {
                    color: toColor(PALETTE.silkLine), opacity: 0.82, angle: this.time * 18, layer: 3,
                });
                if (entry.isHub || entry.isMuseum) {
                    drawDiamond(uiInkDraw, sx, sy, 8.5, toColor(PALETTE.rouge, 245), 1.3, toColor(PALETTE.textBright, 220));
                } else {
                    drawBlossomDot(uiInkDraw, uiArt, "chap_st_dot_" + i, sx, sy, 16, PALETTE.rouge, 0.98, 4);
                }
            } else if (entry.isHub) {
                fillRadialGlow(uiGlow, sx, sy, 18, 18, toColor(PALETTE.rouge, 24 * breathe), Color(182, 58, 56, 0), 10);
                drawDiamond(uiInkDraw, sx, sy, 8.2, Color(26, 14, 18, 240), 1.4, toColor(PALETTE.rouge, 235));
                drawDiamond(uiInkDraw, sx, sy, 3.6, toColor(PALETTE.crimsonCore, 235));
            } else if (entry.isMuseum) {
                const hiddenNode = !this.archiveMuseumSeen;
                drawDiamond(
                    uiInkDraw,
                    sx,
                    sy,
                    8.0,
                    hiddenNode ? Color(14, 18, 26, 225) : toColor(PALETTE.emerald, 195),
                    1.3,
                    toColor(baseCol, hiddenNode ? (bothCleared ? 225 : 175) : 235),
                );
                drawDiamond(
                    uiInkDraw,
                    sx,
                    sy,
                    3.2,
                    toColor(hiddenNode ? (bothCleared ? PALETTE.amberCore : PALETTE.amberDim) : PALETTE.textBright, hiddenNode ? (bothCleared ? 225 : 185) : 225),
                );
            } else if (entry.isEnding) {
                if (cleared) {
                    fillRadialGlow(uiGlow, sx, sy, 18, 18, toColor(baseCol, 28 * breathe), Color(baseCol.r, baseCol.g, baseCol.b, 0), 10);
                }
                uiArt.tryPlace("ink_enso_fine", "chap_st_ring_" + i, sx, sy, 21, 21, {
                    color: toColor(baseCol), opacity: cleared ? 0.94 : 0.72, layer: 3,
                });
                drawDiamond(
                    uiInkDraw,
                    sx,
                    sy,
                    5.4,
                    cleared ? toColor(baseCol, 240) : Color(16, 20, 30, 230),
                    1.1,
                    toColor(baseCol, 225),
                );
            } else {
                uiArt.tryPlace("ink_enso_fine", "chap_st_ring_" + i, sx, sy, 17, 17, {
                    color: toColor(baseCol), opacity: 0.82, layer: 3,
                });
                drawBlossomDot(uiInkDraw, uiArt, "chap_st_dot_" + i, sx, sy, 7.5, baseCol, 0.88, 4);
            }

            // 共通轨标签置上（避开下方城门分叉线），分支轨与博物馆标签置下
            const labelY = entry.track === "common" ? sy + 24 : sy - 23;
            const labelCol = active
                ? PALETTE.textBright
                : entry.isMuseum && !this.archiveMuseumSeen
                    ? (bothCleared ? PALETTE.amber : PALETTE.textDim)
                    : (entry.isHub ? PALETTE.crimsonCore : PALETTE.textMid);
            texts.put("xs", entryShortName, sx, labelY, toColor(labelCol), 0.5, 0.5, TextAlign.Center, 0.8, active ? 1 : 0.88, 0.08);
            if (entry.isMuseum) {
                const subTag = this.archiveMuseumSeen ? "可重温" : (bothCleared ? "旧井可启" : "隐藏关卡");
                texts.put("xs", subTag, sx, sy + 22, toColor(this.archiveMuseumSeen ? PALETTE.emerald : (bothCleared ? PALETTE.amber : PALETTE.amberDim)), 0.5, 0.5, TextAlign.Center, 0.4, 0.86, 0.06);
            }
        }

        const backX = marginX;
        const backY = 34 + frame.safe.bottom * 0.45;
        const backBox = Rect(backX - 6, backY - 6, 210, 44);
        const backHover = frame.inside && backBox.containsPoint(frame.pointer);
        const chapBackTag = getActiveTarget().keyTagFor("back", frame.mode, frame.layout);
        const chapFooter = getActiveTarget().chapterFooterHint(frame.mode, chapConfirmTag);
        drawSilkKeycap(uiInkDraw, texts, backX, backY + 4, 48, 24, chapBackTag, backHover ? PALETTE.rouge : PALETTE.silkDim, 0.92, backHover);
        texts.put("sm", this.chaptersFromPause ? "返回暂停" : "返回标题", backX + 60, backY + 16, toColor(backHover ? PALETTE.textBright : PALETTE.textMid), 0, 0.5, TextAlign.Left, 1.8, 0.90, 0.08);
        texts.put("xs", chapFooter, w - marginX, backY + 16, toColor(PALETTE.textDim), 1, 0.5, TextAlign.Right, 1.0, 0.76, 0.08);

        if (frame.click && backHover) {
            this.emitSound("back");
            return back;
        }
        // 触屏无悬停：首次轻触未选驿站仅预览，再次点击同一驿站或点击画窗/入此卷章进关
        const stationConfirmed = frame.mode === "touch"
            ? (hitStation >= 0 && hitStation === prevSelected)
            : (hitStation >= 0);
        if (!presetClicked && (keys.confirm || (frame.click && (stationConfirmed || winHover || goHover)))) {
            if (museumHidden) {
                this.chapterMuseumConfirm = true;
                this.chapterMuseumConfirmSel = 1;
                this.emitSound("confirm");
                this.resetInput();
                return { type: "none" };
            }
            this.emitSound("start");
            return {
                type: "jump",
                roomIndex: activeEntry.roomIndex,
                zoneIdx: activeEntry.zoneIdx,
                route: activeEntry.route,
                gatePreset: isGateHub ? this.gatePreviewPreset : undefined,
            };
        }
        return { type: "none" };
    }

    /** 竖屏选章：顶部 16:9 预览窗 + 标题文本块 + 竖排 9 行站点时间线（13 站）+ 底部操作条。 */
    private drawChaptersPortrait(
        frame: MenuFrame,
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiArt: AssetSlotHost,
        uiGlow: DrawNode.Type,
        texts: TextPool,
        w: number,
        h: number,
    ): MenuAction {
        if (this.chapterMuseumConfirm) {
            const museumEntry = CHAPTERS[this.chapterSelected];
            if (museumEntry === undefined || !museumEntry.isMuseum) {
                this.chapterMuseumConfirm = false;
            } else {
                const bothCleared = this.archiveChildCleared && this.archiveSoldierCleared;
                const hiddenMsg = bothCleared
                    ? "这是隐藏关卡，是否直接进入体验？"
                    : "这是双结局隐藏关卡，是否直接进入体验？";
                const hiddenSub = bothCleared
                    ? "也可从正式序章旧井触发 · 章节试玩不写入正式档案"
                    : "正式解锁需双结局后入序章旧井 · 章节试玩不写正式档案";
                const dlgRes = this.drawConfirmDialog(
                    frame,
                    uiDraw,
                    uiInkDraw,
                    uiArt,
                    texts,
                    w,
                    h,
                    "进入隐藏关卡",
                    hiddenMsg,
                    "进入隐藏关",
                    "暂不进入",
                    this.chapterMuseumConfirmSel,
                    (sel: number) => {
                        this.chapterMuseumConfirmSel = sel;
                    },
                    hiddenSub,
                );
                if (dlgRes === "confirm") {
                    this.chapterMuseumConfirm = false;
                    this.emitSound("start");
                    this.resetInput();
                    return { type: "jump", roomIndex: museumEntry.roomIndex, route: museumEntry.route };
                }
                if (dlgRes === "cancel") {
                    this.chapterMuseumConfirm = false;
                    this.emitSound("back");
                    this.resetInput();
                }
                return { type: "none" };
            }
        }

        const back: MenuAction = { type: this.chaptersFromPause ? "backPause" : "backTitle" };
        if (frame.back || frame.rightClick) {
            this.emitSound("back");
            return back;
        }

        const fr = computePortraitFrame(w, h, frame.safe);
        const layout = computeChapterPortraitLayout(w, h, frame.safe);
        const marginX = layout.marginX;
        const cx = w * 0.5;
        const stationBoxes: Rect.Type[] = [];
        let s = 0;
        for (s = 0; s < layout.stations.length; s++) {
            stationBoxes.push(layout.stations[s].box);
        }

        const prevSelected = this.chapterSelected;
        const hitStation = hitIndex(stationBoxes, frame.pointer, frame.inside);
        const keys = frame.keys;
        if (frame.click && hitStation >= 0) {
            this.chapterSelected = hitStation;
        } else if (keys.left || keys.right || keys.up || keys.down) {
            this.chapterSelected = this.navigateChapterPortrait(this.chapterSelected, keys);
        } else if (frame.wheelY > 0.1 || frame.wheelY < -0.1) {
            const step = frame.wheelY > 0.1 ? -1 : 1;
            this.chapterSelected = (this.chapterSelected + step + CHAPTERS.length) % CHAPTERS.length;
        } else if (frame.pointerMoved && hitStation >= 0 && !keys.confirm) {
            this.chapterSelected = hitStation;
        }
        if (this.chapterSelected !== prevSelected) {
            if (CHAPTERS[this.chapterSelected]?.isEnding) {
                this.lastEndingSelected = this.chapterSelected;
            }
            this.emitSound("hover");
        }

        uiDraw.drawRect(Rect(0, 0, w, h), Color(10, 12, 19, 206));

        // ── 页眉：标题 + 双结局徽章 ──
        const headerY = layout.headerY;
        texts.put("banner", "选择章节", marginX, headerY, toColor(PALETTE.textBright), 0, 0.5, TextAlign.Left, 3.0, 0.96, 0.10);
        const badgeH = 22;
        const badgeGap = 8;
        const badgeW = Math.min(112, Math.floor((w - marginX * 2 - 186) / 2 - badgeGap * 0.5));
        const badgeY = headerY - badgeH * 0.5;
        const lampBadgeX = w - marginX - badgeW;
        const reunionBadgeX = lampBadgeX - badgeGap - badgeW;
        const drawBadge = (bx: number, label: string, cleared: boolean, col: RGBA): void => {
            uiInkDraw.drawRect(
                Rect(bx, badgeY, badgeW, badgeH),
                cleared ? Color(col.r, col.g, col.b, 34) : Color(16, 20, 30, 165),
                cleared ? 1.1 : 0.7,
                toColor(cleared ? col : PALETTE.silkDim, cleared ? 215 : 105),
            );
            const dotX = bx + 12;
            const dotY = badgeY + badgeH * 0.5;
            if (cleared) {
                drawDiamond(uiInkDraw, dotX, dotY, 4.0, toColor(col, 240));
            } else {
                drawDiamond(uiInkDraw, dotX, dotY, 3.8, Color(0, 0, 0, 0), 1.0, toColor(PALETTE.silkDim, 140));
            }
            texts.put("xs", label, bx + 22, dotY, toColor(cleared ? PALETTE.textBright : PALETTE.textDim), 0, 0.5, TextAlign.Left, 0.8, cleared ? 0.96 : 0.72, 0.08);
        };
        if (badgeW >= 66) {
            drawBadge(reunionBadgeX, "团圆 · 2D", this.archiveSoldierCleared, PALETTE.cyan);
            drawBadge(lampBadgeX, "留灯 · 3D", this.archiveChildCleared, PALETTE.amber);
        }
        drawHairline(uiInkDraw, uiArt, "chap_top_line_p", cx, headerY - 24, w - marginX * 2, PALETTE.silkDim, 0.58, true, 2);

        const activeEntry = CHAPTERS[this.chapterSelected];
        const activeRoom = activeEntry.room;
        const theme = themeOf(activeRoom.key);
        const activeTitleZh = activeEntry.titleOverride ?? theme.titleZh;
        const activeLineTag = activeEntry.lineTagOverride ?? theme.lineTag;
        const activeVolumeTag = activeEntry.volumeTagOverride ?? theme.volumeTagZh;
        const activeWhisper = activeEntry.whisperOverride ?? theme.introWhisper;
        const bothCleared = this.archiveChildCleared && this.archiveSoldierCleared;
        const museumHidden = activeEntry.isMuseum === true && !this.archiveMuseumSeen;
        const visualTag = activeEntry.visualMode === "3d" ? "真 3D 视角" : "2D 像素";
        const trackAccent = activeEntry.isHub
            ? PALETTE.rouge
            : activeEntry.track === "soldier"
                ? PALETTE.cyan
                : activeEntry.track === "child"
                    ? PALETTE.amber
                    : activeEntry.track === "extra"
                        ? (this.archiveMuseumSeen ? PALETTE.emerald : PALETTE.amberDim)
                        : PALETTE.silkLine;

        // ── 顶部通栏 16:9 预览窗 ──
        const winX = layout.winX;
        const winY = layout.winY;
        const winW = layout.winW;
        const winH = layout.winH;
        const winBox = Rect(winX, winY, winW, winH);
        const winHover = frame.inside && winBox.containsPoint(frame.pointer);
        uiArt.tryPlace("ink_frame_mask", "chap_win_shadow_p", winX + winW * 0.5, winY + winH * 0.5, winW + 24, winH + 20, {
            color: toColor(PALETTE.inkVoid), opacity: 0.88, layer: -2,
        });
        const bgSlot: AssetSlotKey = museumHidden
            ? "slide_e01_well"
            : (activeEntry.previewSlotOverride ?? (("bgFar_" + (theme.backdropKey ?? activeRoom.key)) as AssetSlotKey));
        const slotAnchorY = ASSET_SLOTS[bgSlot]?.anchorY ?? 0;
        const artH = winH - 8;
        uiArt.tryPlace(bgSlot, "chap_win_art_p", winX + winW * 0.5, winY + 4 + artH * slotAnchorY, winW - 8, artH, {
            opacity: museumHidden ? 0.62 : 0.94, layer: -1,
        });
        fillVGradRect(uiInkDraw, winX, winY, winW, 48, Color(10, 12, 19, 214), Color(10, 12, 19, 0));
        fillVGradRect(uiInkDraw, winX, winY + winH - 40, winW, 40, Color(10, 12, 19, 0), Color(10, 12, 19, 160));
        fillHGradRect(uiInkDraw, winX, winY, 26, winH, Color(10, 12, 19, 130), Color(10, 12, 19, 0));
        fillHGradRect(uiInkDraw, winX + winW - 26, winY, 26, winH, Color(10, 12, 19, 0), Color(10, 12, 19, 130));
        drawFiligreeCorners(uiInkDraw, uiArt, "chap_win_frame_p", winX, winY, winW, winH, winHover ? PALETTE.textBright : trackAccent, winHover ? 0.92 : 0.72, 26, true, 3);
        texts.put(
            "xs",
            (activeEntry.actCodeOverride ?? theme.actCode) + "  ·  " + activeLineTag + "  ·  " + visualTag,
            winX + 16,
            winY + winH - 18,
            toColor(activeEntry.visualMode === "3d" ? PALETTE.amberCore : PALETTE.textMid),
            0,
            0.5,
            TextAlign.Left,
            1.2,
            0.94,
            0.08,
        );
        const isCurrentSess = this.isSessionChapter(activeEntry);
        const isCleared = this.isEntryCleared(activeEntry);
        let winStatusLabel = "";
        let winStatusCol: RGBA = PALETTE.silkLine;
        if (isCurrentSess) {
            winStatusLabel = "当前存档";
            winStatusCol = PALETTE.cyanCore;
        } else if (museumHidden) {
            winStatusLabel = bothCleared ? "旧井可启" : "隐藏关卡";
            winStatusCol = bothCleared ? PALETTE.amber : PALETTE.amberDim;
        } else if (isCleared) {
            winStatusLabel = activeEntry.isMuseum ? "已开启" : "已通关";
            winStatusCol = activeEntry.track === "soldier" ? PALETTE.cyan : (activeEntry.isMuseum ? PALETTE.emerald : PALETTE.amber);
        }
        if (winStatusLabel !== "") {
            const stW = Math.max(72, visualTextWidth(winStatusLabel, 15) + 20);
            const stX = winX + winW - stW - 12;
            const stY = winY + winH - 40;
            uiInkDraw.drawRect(Rect(stX, stY, stW, 20), Color(12, 16, 24, 210), 0.9, toColor(winStatusCol, 200));
            texts.put("xs", winStatusLabel, stX + stW * 0.5, stY + 10, toColor(winStatusCol), 0.5, 0.5, TextAlign.Center, 1.0, 0.96, 0.06);
        }

        // ── 标题 / 卷标 / whisper / 规则文本块 ──
        const sep = " · ";
        const sIdx = activeTitleZh.indexOf(sep);
        const titleY = layout.infoTitleY;
        if (sIdx > 0) {
            const leftPart = activeTitleZh.slice(0, sIdx);
            const rightPart = activeTitleZh.slice(sIdx + sep.length);
            const xlW = visualTextWidth(leftPart, 44) + visualTextWidth(rightPart, 44) + 40;
            const useXlFinal = xlW <= w - marginX * 2;
            const bucket = useXlFinal ? "xl" : "lg";
            const size = useXlFinal ? 44 : 28;
            const lw = visualTextWidth(leftPart, size);
            const dotGap = useXlFinal ? 16 : 12;
            texts.put(bucket, leftPart, marginX, titleY, toColor(PALETTE.textBright), 0, 0.5, TextAlign.Left, useXlFinal ? 1.8 : 1.4, 1, 0.10);
            drawBlossomDot(uiInkDraw, uiArt, "chap_title_dot_p", marginX + lw + dotGap, titleY - 1, useXlFinal ? 10 : 8, activeEntry.isHub ? PALETTE.rouge : trackAccent, 0.92, 4);
            texts.put(bucket, rightPart, marginX + lw + dotGap * 2, titleY, toColor(PALETTE.textBright), 0, 0.5, TextAlign.Left, useXlFinal ? 1.8 : 1.4, 1, 0.10);
        } else {
            const useXl = visualTextWidth(activeTitleZh, 44) <= w - marginX * 2;
            texts.put(useXl ? "xl" : "lg", activeTitleZh, marginX, titleY, toColor(PALETTE.textBright), 0, 0.5, TextAlign.Left, 1.8, 1, 0.10);
        }
        texts.put("xs", activeVolumeTag + "   ·   " + visualTag, marginX, layout.infoVolY, toColor(trackAccent), 0, 0.5, TextAlign.Left, 1.6, 0.95, 0.08);

        const displayWhisper = museumHidden
            ? (bothCleared ? "双结局已成，序章旧井微光已现，亦可由此入关。" : "两行结局汇流之后，旧井深处另有回响。")
            : activeWhisper;
        texts.put("sm", fitVisualText(displayWhisper, w - marginX * 2, 18), marginX, layout.infoWhisperY, toColor(PALETTE.textMid), 0, 0.5, TextAlign.Left, 0.6, 0.95, 0.08);

        let ruleText = activeEntry.ruleHint ?? "";
        let ruleCol: RGBA = activeEntry.isHub
            ? PALETTE.crimsonCore
            : activeEntry.track === "soldier"
                ? PALETTE.cyan
                : activeEntry.track === "child"
                    ? PALETTE.amber
                    : PALETTE.textDim;
        if (activeEntry.isMuseum) {
            if (this.archiveMuseumSeen) {
                ruleText = "已解锁回看：直接重温博物馆西厅，不影响正式档案。";
                ruleCol = PALETTE.emerald;
            } else if (bothCleared) {
                ruleText = "隐藏关卡：可回正式序章旧井开启，亦可由此直接试玩。";
                ruleCol = PALETTE.amber;
            } else {
                ruleText = "隐藏关卡：正式解锁需双结局入旧井，亦可由此提前试玩。";
                ruleCol = PALETTE.amberDim;
            }
        }
        if (ruleText !== "") {
            texts.put("xs", fitVisualText(ruleText, w - marginX * 2, 15), marginX, layout.infoRuleY, toColor(ruleCol), 0, 0.5, TextAlign.Left, 0.4, 0.94, 0.08);
        }

        // ── 竖排 13 站时间线（9 视觉行） ──
        const rowH = layout.rowH;
        const rowsTop = layout.rowY[0] + rowH * 0.5;
        const rowsBottom = layout.rowY[8] - rowH * 0.5;
        drawSilkVeil(uiDraw, uiArt, "chap_list_veil_p", cx, (rowsTop + rowsBottom) * 0.5, w - marginX * 0.6, rowsTop - rowsBottom + 10, PALETTE.inkWash, 0.62, -2);
        drawHairline(uiInkDraw, uiArt, "chap_list_top_p", cx, rowsTop + 2, w - marginX * 1.2, PALETTE.silkDim, 0.30, false, 1);
        drawHairline(uiInkDraw, uiArt, "chap_list_bot_p", cx, rowsBottom - 2, w - marginX * 1.2, PALETTE.silkDim, 0.30, false, 1);

        const halfW = layout.halfW;
        const nodeXOf = (idx: number): number => {
            const entry = CHAPTERS[idx];
            const col = entry.col;
            if (entry.track === "child") {
                return marginX + halfW + 16 + col * 6;
            }
            return marginX + 16 + col * 6;
        };
        // 轨道连接线：共通 4 站 → 分叉双轨 → 双终章汇流至博物馆
        let li = 0;
        for (li = 0; li < 3; li++) {
            uiInkDraw.drawSegment(
                Vec2(nodeXOf(li), layout.rowY[li] - 4),
                Vec2(nodeXOf(li + 1), layout.rowY[li + 1] + 4),
                1.0,
                toColor(PALETTE.silkLine, 150),
            );
        }
        uiInkDraw.drawSegment(Vec2(nodeXOf(3), layout.rowY[3] - 4), Vec2(nodeXOf(4), layout.rowY[4] + 6), 1.0, toColor(PALETTE.rouge, 165));
        uiInkDraw.drawSegment(Vec2(nodeXOf(3), layout.rowY[3] - 4), Vec2(nodeXOf(8), layout.rowY[4] + 6), 1.0, toColor(PALETTE.rouge, 165));
        for (li = 4; li < 7; li++) {
            uiInkDraw.drawSegment(Vec2(nodeXOf(li), layout.rowY[li] - 4), Vec2(nodeXOf(li + 1), layout.rowY[li + 1] + 4), 1.0, toColor(PALETTE.cyan, 155));
        }
        for (li = 8; li < 11; li++) {
            uiInkDraw.drawSegment(Vec2(nodeXOf(li), layout.rowY[li - 4] - 4), Vec2(nodeXOf(li + 1), layout.rowY[li - 3] + 4), 1.0, toColor(PALETTE.amber, 155));
        }
        const museumLineCol = toColor(
            this.archiveMuseumSeen ? PALETTE.emerald : (bothCleared ? PALETTE.amber : PALETTE.silkDim),
            this.archiveMuseumSeen ? 185 : (bothCleared ? 160 : 105),
        );
        drawDashedSegment(uiInkDraw, nodeXOf(7), layout.rowY[7] - 6, nodeXOf(12), layout.rowY[8] + 6, 0.9, museumLineCol, 5, 4);
        drawDashedSegment(uiInkDraw, nodeXOf(11), layout.rowY[7] - 6, nodeXOf(12), layout.rowY[8] + 6, 0.9, museumLineCol, 5, 4);

        for (li = 0; li < CHAPTERS.length; li++) {
            const entry = CHAPTERS[li];
            const rowIdx = entry.track === "soldier" || entry.track === "child"
                ? 4 + Math.min(3, Math.floor(entry.col / 2))
                : (entry.track === "extra" ? 8 : Math.min(3, Math.floor(entry.col / 2)));
            const rowCy = layout.rowY[rowIdx];
            const nx = nodeXOf(li);
            const active = this.chapterSelected === li;
            const cleared = this.isEntryCleared(entry);
            const isSess = this.isSessionChapter(entry);
            const rt = themeOf(entry.room.key);
            const entryShortName = entry.shortNameOverride ?? rt.shortNameZh;
            const baseCol: RGBA = entry.isHub
                ? PALETTE.rouge
                : entry.track === "soldier"
                    ? PALETTE.cyan
                    : entry.track === "child"
                        ? PALETTE.amber
                        : entry.track === "extra"
                            ? (this.archiveMuseumSeen ? PALETTE.emerald : (bothCleared ? PALETTE.amber : PALETTE.silkDim))
                            : PALETTE.silkLine;
            const rowBoxX = entry.track === "child" ? marginX + halfW : marginX;
            const rowBoxW = entry.track === "soldier" || entry.track === "child" ? halfW : w - marginX * 2;
            if (active) {
                const breathe = 0.84 + 0.16 * Math.sin(this.time * 2.2);
                drawSilkRibbon(uiDraw, uiArt, "chap_row_rib_p_" + li, rowBoxX + rowBoxW * 0.5, rowCy, rowBoxW - 6, rowH - 4, PALETTE.rougeSoft, 0.36 * breathe, 0);
                fillRadialGlow(uiGlow, nx, rowCy, 20, 16, toColor(PALETTE.rouge, 34 * breathe), Color(182, 58, 56, 0), 10);
            }
            if (entry.isHub || entry.isMuseum) {
                drawDiamond(uiInkDraw, nx, rowCy, active ? 7.5 : 6.0, toColor(baseCol, active ? 245 : 205), 1.1, toColor(active ? PALETTE.textBright : baseCol, 220));
            } else if (active) {
                drawBlossomDot(uiInkDraw, uiArt, "chap_row_dot_p_" + li, nx, rowCy, 15, PALETTE.rouge, 0.98, 4);
            } else {
                drawBlossomDot(uiInkDraw, uiArt, "chap_row_dot_p_" + li, nx, rowCy, 9, baseCol, isSess ? 0.94 : 0.74, 4);
            }
            const labelCol = active
                ? PALETTE.textBright
                : entry.isMuseum && !this.archiveMuseumSeen
                    ? (bothCleared ? PALETTE.amber : PALETTE.textDim)
                    : (entry.isHub ? PALETTE.crimsonCore : PALETTE.textMid);
            texts.put(
                active ? "md" : "sm",
                entryShortName,
                nx + 18,
                rowCy,
                toColor(labelCol),
                0,
                0.5,
                TextAlign.Left,
                0.8,
                active ? 1 : 0.88,
                0.08,
            );
            // 右侧状态：仅当前存档 / 已通关 / 隐藏关卡显示，控制在标签容量内
            let stLabel = "";
            let stCol: RGBA = PALETTE.textDim;
            if (isSess) {
                stLabel = "当前";
                stCol = PALETTE.cyanCore;
            } else if (entry.isMuseum && !this.archiveMuseumSeen) {
                stLabel = bothCleared ? "可启" : "隐藏";
                stCol = bothCleared ? PALETTE.amber : PALETTE.amberDim;
            } else if (cleared) {
                stLabel = "已通";
                stCol = entry.track === "soldier" ? PALETTE.cyan : PALETTE.amber;
            }
            if (stLabel !== "") {
                texts.put("xs", stLabel, rowBoxX + rowBoxW - 12, rowCy, toColor(stCol), 1, 0.5, TextAlign.Right, 0.4, 0.90, 0.06);
            }
        }

        // ── 底部操作条：起手血量 pills + 「入此卷章」+ 返回 ──
        const baseY = fr.bottomY + 6;
        const actionTop = baseY + layout.actionH;
        drawHairline(uiInkDraw, uiArt, "chap_action_line_p", cx, actionTop, w - marginX * 1.2, PALETTE.silkDim, 0.32, false, 1);
        const isGateHub = activeEntry.isHub === true;
        const goH = 44;
        const backAreaW = 116;
        const goW = w - marginX * 2 - backAreaW - 10;
        const goY = baseY + 10;
        const goBox = Rect(marginX, goY, goW, goH);
        const goHover = frame.inside && goBox.containsPoint(frame.pointer);
        const breathe = 0.84 + 0.16 * Math.sin(this.time * 2.4);
        const chapConfirmTag = getActiveTarget().keyTagFor("confirm", frame.mode, frame.layout);
        const goLabel = museumHidden ? "进入隐藏关" : (activeEntry.isMuseum ? "重温西厅" : "入此卷章");
        const goRibCol = museumHidden
            ? (goHover ? PALETTE.amber : PALETTE.amberDim)
            : (goHover ? PALETTE.rouge : PALETTE.rougeSoft);
        drawSilkRibbon(uiDraw, uiArt, "chap_go_rib_p", marginX + goW * 0.5, goY + goH * 0.5, goW - 6, goH - 4, goRibCol, (goHover ? 0.66 : 0.44) * breathe, 0);
        drawBlossomDot(uiInkDraw, uiArt, "chap_go_dot_p", marginX + 16, goY + goH * 0.5, 13, museumHidden ? PALETTE.amber : PALETTE.rouge, 0.96, 4);
        texts.put("md", goLabel, marginX + 34, goY + goH * 0.5, toColor(PALETTE.textBright), 0, 0.5, TextAlign.Left, 3.0, 1, 0.10);
        texts.put("xs", chapConfirmTag, marginX + 34 + visualTextWidth(goLabel, 21) + 14, goY + goH * 0.5, toColor(PALETTE.textDim), 0, 0.5, TextAlign.Left, 1.0, 0.82, 0.08);

        const backKeyW = frame.mode === "touch" ? 54 : 46;
        const backKeyX = w - marginX - backAreaW;
        const chapBackTag = getActiveTarget().keyTagFor("back", frame.mode, frame.layout);
        const backY = goY + 10;
        const backBox = Rect(backKeyX - 6, goY - 4, backAreaW, goH + 8);
        const backHover = frame.inside && backBox.containsPoint(frame.pointer);
        drawSilkKeycap(uiInkDraw, texts, backKeyX, backY, backKeyW, 24, chapBackTag, backHover ? PALETTE.rouge : PALETTE.silkDim, 0.92, backHover);
        texts.put("xs", this.chaptersFromPause ? "返回暂停" : "返回标题", backKeyX + backKeyW + 8, backY + 12, toColor(backHover ? PALETTE.textBright : PALETTE.textMid), 0, 0.5, TextAlign.Left, 0.8, 0.88, 0.08);

        let presetClicked = false;
        if (isGateHub) {
            const presetY = goY + goH + 10;
            const presetH = 30;
            const pillGap = 10;
            const lblW = 64;
            const pillW = Math.max(120, Math.floor((w - marginX * 2 - lblW - pillGap - 6) / 2));
            const pill0X = marginX + lblW + 6;
            const pill1X = pill0X + pillW + pillGap;
            const pillBoxes = [Rect(pill0X, presetY, pillW, presetH), Rect(pill1X, presetY, pillW, presetH)];
            texts.put("xs", "起手血量", marginX, presetY + presetH * 0.5, toColor(PALETTE.textMid), 0, 0.5, TextAlign.Left, 0.6, 0.90, 0.08);
            if (frame.prevTab || frame.nextTab) {
                this.gatePreviewPreset = this.gatePreviewPreset === "full" ? "injured" : "full";
                this.emitSound("toggle");
            }
            const hitPreset = frame.click ? hitIndex(pillBoxes, frame.pointer, frame.inside) : -1;
            if (hitPreset >= 0) {
                const nextPreset: GatePreviewPreset = hitPreset === 0 ? "full" : "injured";
                if (this.gatePreviewPreset !== nextPreset) {
                    this.gatePreviewPreset = nextPreset;
                    this.emitSound("toggle");
                }
                presetClicked = true;
            }
            const drawPill = (box: Rect.Type, label: string, selected: boolean, col: RGBA): void => {
                const hover = frame.inside && box.containsPoint(frame.pointer);
                uiInkDraw.drawRect(
                    box,
                    selected ? Color(col.r, col.g, col.b, 52) : Color(18, 22, 32, hover ? 205 : 165),
                    selected ? 1.3 : 0.8,
                    toColor(selected ? col : (hover ? PALETTE.silkLine : PALETTE.silkDim), selected ? 235 : 130),
                );
                texts.put("xs", label, box.x + box.width * 0.5, box.y + box.height * 0.5, toColor(selected ? PALETTE.textBright : PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 0.4, selected ? 1 : 0.80, 0.08);
            };
            drawPill(pillBoxes[0], "满血 3/3 · 双人2D", this.gatePreviewPreset === "full", PALETTE.cyan);
            drawPill(pillBoxes[1], "负伤 2/3 · 小满3D", this.gatePreviewPreset === "injured", PALETTE.amber);
        } else {
            const previewHint = this.chaptersFromPause
                ? "独立试玩 · 正式档保留在自动档"
                : "独立试玩 · 不覆盖正式存档";
            texts.put("xs", previewHint, marginX, goY + goH + 18, toColor(PALETTE.textDim), 0, 0.5, TextAlign.Left, 0.6, 0.78, 0.08);
        }

        if (frame.click && backHover) {
            this.emitSound("back");
            return back;
        }
        const stationConfirmed = frame.mode === "touch"
            ? (hitStation >= 0 && hitStation === prevSelected)
            : (hitStation >= 0);
        if (!presetClicked && (keys.confirm || (frame.click && (stationConfirmed || winHover || goHover)))) {
            if (museumHidden) {
                this.chapterMuseumConfirm = true;
                this.chapterMuseumConfirmSel = 1;
                this.emitSound("confirm");
                this.resetInput();
                return { type: "none" };
            }
            this.emitSound("start");
            return {
                type: "jump",
                roomIndex: activeEntry.roomIndex,
                zoneIdx: activeEntry.zoneIdx,
                route: activeEntry.route,
                gatePreset: isGateHub ? this.gatePreviewPreset : undefined,
            };
        }
        return { type: "none" };
    }

    /** 新手教程 V5：4 页动态小剧场图解 + 可选实操演练入口（标题页含演练按钮，暂停菜单只读查阅） */
    private drawControls(
        dt: number,
        frame: MenuFrame,
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiArt: AssetSlotHost,
        uiGlow: DrawNode.Type,
        texts: TextPool,
        w: number,
        h: number,
        backLabel: string = "返回标题",
        canLaunchStage: boolean = true,
        allowReloadCheatSheet: boolean = false,
    ): MenuAction {
        this.tutorialBook.modeTab = this.controlsTab;
        this.tutorialBook.modeTabManual = this.controlsTabManual;
        const res = this.tutorialBook.updateAndDraw(
            {
                dt,
                left: frame.keys.left,
                right: frame.keys.right,
                up: frame.keys.up,
                down: frame.keys.down,
                confirm: frame.keys.confirm,
                back: frame.back,
                prevTab: frame.prevTab,
                nextTab: frame.nextTab,
                click: frame.click,
                rightClick: frame.rightClick,
                inside: frame.inside,
                pointer: frame.pointer,
                wheelY: frame.wheelY,
                swipeLeft: frame.swipeLeft,
                swipeRight: frame.swipeRight,
                mode: frame.mode,
                layout: frame.layout,
                safe: frame.safe,
                allowReloadCheatSheet,
            },
            uiDraw,
            uiInkDraw,
            uiArt,
            uiGlow,
            texts,
            w,
            h,
            canLaunchStage,
            backLabel,
            (kind) => this.emitSound(kind),
        );
        this.controlsTab = this.tutorialBook.modeTab;
        this.controlsTabManual = this.tutorialBook.modeTabManual;
        if (res === "back") {
            return { type: "backTitle" };
        }
        if (res === "startTutorial") {
            return { type: "startTutorial" };
        }
        return { type: "none" };
    }

    /** 暂停内原地设置二级页：按当前端仅展示本端有效设置项（Windows 仅音量，Android 触控+音量，掌机/Web 含模式与手柄）。 */
    private drawPauseSettings(
        frame: MenuFrame,
        input: Input,
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiArt: AssetSlotHost,
        uiGlow: DrawNode.Type,
        texts: TextPool,
        w: number,
        h: number,
        allowClearAll: boolean = false,
    ): boolean {
        if (this.settingsClearConfirm) {
            return this.drawSettingsClearConfirm(frame, uiDraw, uiInkDraw, uiArt, texts, w, h);
        }
        if (frame.back) {
            this.emitSound("back");
            return true;
        }

        const target = getActiveTarget();
        const rows = target.settingsRows().slice();
        // 「清除全部存档」只在标题设置页出现，插在「返回」上方作为纯动作行（避免误解为放弃当前局）。
        if (allowClearAll) {
            const backIdx = rows.findIndex(r => r.id === "back");
            const clearRow = { id: "clearSaves", title: "清除全部存档" };
            if (backIdx >= 0) {
                rows.splice(backIdx, 0, clearRow);
            } else {
                rows.push(clearRow);
            }
        }
        const isActionRow = (id: string): boolean => id === "back" || id === "clearSaves";
        const s = input.settings;
        if (this.settingsSelected >= rows.length) {
            this.settingsSelected = 0;
        }

        uiDraw.drawRect(Rect(0, 0, w, h), Color(10, 12, 19, 206));

        const portrait = isPortraitCanvas(w, h);
        const pfr = computePortraitFrame(w, h, frame.safe);
        const marginX = portrait ? pfr.marginX : Math.max(96, 56 + Math.max(frame.safe.left, frame.safe.right));
        const topHeadY = portrait ? pfr.topY : h - 52 - frame.safe.top * 0.35;
        const topLineY = topHeadY - (portrait ? 52 : 28);
        texts.put(portrait ? "lg" : "banner", target.settingsHeaderTitle(), marginX, topHeadY, toColor(PALETTE.textBright), 0, 0.5, TextAlign.Left, 4.0, 0.96, 0.10);
        const curSummary = target.settingsHeaderSummary(input.inputMode, s);
        if (portrait) {
            texts.put("xs", fitVisualText(curSummary, w - marginX * 2, 15), marginX, topHeadY - 30, toColor(PALETTE.amberCore), 0, 0.5, TextAlign.Left, 1.2, 0.88, 0.08);
        } else {
            texts.put("xs", curSummary, marginX + 224, topHeadY - 4, toColor(PALETTE.amberCore), 0, 0.5, TextAlign.Left, 1.4, 0.88, 0.08);
        }
        drawHairline(uiInkDraw, uiArt, "set_top_line", w * 0.5, topLineY, w - marginX * 2, PALETTE.silkDim, 0.60, true, 2);

        const panelW = portrait ? w - marginX * 2 : Math.min(760, w - marginX * 2);
        const panelX = (w - panelW) * 0.5;
        const touchRows = frame.mode === "touch";
        const baseRowH = portrait ? 46 : (touchRows ? 38 : 34);
        const defaultStep = portrait ? 56 : (rows.length <= 6 ? 48 : (touchRows ? 41 : 39));
        // 第 0 行顶边严格锚定在标题分割线之下 12 单位，杜绝 14–16 行时首行压线；底行严格避开底部提示条
        const topListY = topLineY - (portrait ? 14 : 12);
        const footerClearY = portrait
            ? (pfr.bottomY + 34)
            : (42 + frame.safe.bottom * 0.45 + 22);
        const availListH = Math.max(140, topListY - footerClearY);
        const rowStep = rows.length > 0
            ? Math.min(defaultStep, Math.floor(availListH / rows.length))
            : defaultStep;
        const rowH = Math.min(baseRowH, Math.max(portrait ? 32 : 25, rowStep - (portrait ? 6 : 4)));
        const listSlack = portrait ? Math.max(0, availListH - rowStep * rows.length) : 0;
        const firstY = topListY - rowH - Math.floor(listSlack * 0.12);

        const boxes: Rect.Type[] = [];
        let i = 0;
        for (i = 0; i < rows.length; i++) {
            boxes.push(Rect(panelX, firstY - i * rowStep, panelW, rowH));
        }
        // 竖屏：右侧值区自适应当前面板宽度（减/加钮各 48，值右对齐）
        const decMinX = portrait
            ? (panelX + panelW - 118)
            : (panelX + panelW - (touchRows ? 286 : 210));
        const incMinX = portrait
            ? (panelX + panelW - 62)
            : (panelX + panelW - (touchRows ? 145 : 96));
        const hoverRow = hitIndex(boxes, frame.pointer, frame.inside);
        const wheelOnValueRow = frame.wheelY !== 0 && hoverRow >= 0 && !isActionRow(rows[hoverRow].id);
        const prevSetSel = this.settingsSelected;
        this.settingsSelected = this.verticalSelection(this.settingsSelected, boxes, frame, !wheelOnValueRow);
        if (this.settingsSelected !== prevSetSel) {
            this.emitSound("hover");
        }

        const applyDelta = (rowId: string, delta: number): boolean => {
            if (rowId === "clearSaves") {
                this.settingsClearConfirm = true;
                this.settingsClearSel = 1;
                this.emitSound("confirm");
                this.resetInput();
                return false;
            }
            const res = target.applySettingsDelta(rowId, delta, s, input);
            if (res === "back") {
                this.emitSound("back");
                return true;
            }
            if (res === "audio" && this.onAudioSettingsChanged !== undefined) {
                this.onAudioSettingsChanged(input);
            }
            if (res === "assist" && this.onAssistSettingsChanged !== undefined) {
                this.onAssistSettingsChanged(input);
            }
            if (res === "control" && this.onControlSettingsChanged !== undefined) {
                this.onControlSettingsChanged(input, rowId);
            }
            if (res === "viewport" && this.onViewportSettingsChanged !== undefined) {
                this.onViewportSettingsChanged(input);
            }
            if (res === "display") {
                if (this.onToggleFullscreen !== undefined) {
                    this.onToggleFullscreen();
                } else if (canToggleFullscreen()) {
                    try {
                        App.fullScreen = !App.fullScreen;
                    } catch {
                        // ignore
                    }
                }
            }
            if (res !== "none") {
                this.emitSound("toggle");
            }
            return false;
        };

        for (i = 0; i < rows.length; i++) {
            const row = rows[i];
            const box = boxes[i];
            const cy = box.y + box.height * 0.5;
            const active = this.settingsSelected === i;
            // 竖屏 15 行共 60+ 条标签，值/加减钮降桶避免超出 TextPool 容量而静默丢字。
            const valBucket = portrait ? "sm" : "sm";
            const signBucket = portrait ? "xs" : "sm";

            if (active) {
                const breathe = 0.84 + 0.16 * Math.sin(this.time * 2.4);
                drawSilkRibbon(uiDraw, uiArt, "set_rib_" + i, panelX + panelW * 0.5, cy, panelW + 24, rowH, PALETTE.rougeSoft, 0.48 * breathe, 0);
                drawHairline(uiInkDraw, uiArt, "set_line_" + i, panelX + panelW * 0.5, box.y + 3, panelW - 24, PALETTE.silkLine, 0.42 * breathe, false, 2);
                drawBlossomDot(uiInkDraw, uiArt, "set_dot_" + i, panelX + 18, cy, 14, PALETTE.rouge, 0.96, 4);
                fillRadialGlow(uiGlow, panelX + 18, cy, 20, 14, toColor(PALETTE.rouge, 24 * breathe), Color(182, 58, 56, 0), 10);
            } else {
                drawBlossomDot(uiInkDraw, uiArt, "set_dot_" + i, panelX + 18, cy, 7, PALETTE.silkDim, 0.42, 3);
            }

            const titleMaxW = portrait ? (panelW - 268) : panelW;
            const rowTitle = portrait && row.id === "aspectMode" ? (row.title + "（横屏）") : row.title;
            texts.put(
                "sm",
                portrait ? fitVisualText(rowTitle, titleMaxW, 18) : rowTitle,
                panelX + (portrait ? 22 : 42),
                cy,
                toColor(active ? PALETTE.textBright : PALETTE.textMid),
                0,
                0.5,
                TextAlign.Left,
                active ? 2.4 : 1.6,
                active ? 1.0 : 0.88,
                0.08,
            );

            if (row.id === "clearSaves") {
                // 纯动作按钮：不画 ‹ › / - + 步进控件，仅以朱砂警告标签提示需确认触发
                const btnCol = active || hoverRow === i ? PALETTE.rouge : PALETTE.textDim;
                texts.put(valBucket, "清除", panelX + panelW - (portrait ? 16 : 24), cy, toColor(btnCol), 1, 0.5, TextAlign.Right, 1.0, active ? 1.0 : 0.86, 0.08);
            } else {
                const rawVal = target.settingsValueText(row.id, s, input.inputMode);
                // 竖屏把「（横屏生效）」移进行标题，值区保持短文本，避免 112 单位宽内被截断成省略号。
                const val = rawVal;
                if (val !== "") {
                    const hoverDec = hoverRow === i && frame.pointer.x >= decMinX && frame.pointer.x < incMinX;
                    const hoverInc = hoverRow === i && frame.pointer.x >= incMinX;
                    const valCol = active ? PALETTE.amberCore : PALETTE.cyanCore;
                    if (frame.mode === "touch") {
                        const decRect = portrait
                            ? Rect(decMinX - 6, box.y + 2, 48, box.height - 4)
                            : Rect(decMinX, box.y + 2, 46, box.height - 4);
                        const incRect = portrait
                            ? Rect(incMinX - 4, box.y + 2, 48, box.height - 4)
                            : Rect(panelX + panelW - 50, box.y + 2, 46, box.height - 4);
                        uiInkDraw.drawRect(decRect, hoverDec ? toColor(PALETTE.rougeSoft, 120) : Color(18, 22, 32, 165), 0.9, toColor(hoverDec ? PALETTE.amberCore : PALETTE.silkDim, hoverDec ? 210 : 125));
                        uiInkDraw.drawRect(incRect, hoverInc ? toColor(PALETTE.rougeSoft, 120) : Color(18, 22, 32, 165), 0.9, toColor(hoverInc ? PALETTE.amberCore : PALETTE.silkDim, hoverInc ? 210 : 125));
                        texts.put(signBucket, "-", decRect.x + decRect.width * 0.5, cy, toColor(PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 0.4, 0.95, 0.06);
                        texts.put(signBucket, "+", incRect.x + incRect.width * 0.5, cy, toColor(PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 0.4, 0.95, 0.06);
                        const valCenterX = portrait ? (decRect.x - 62) : ((decRect.x + decRect.width + incRect.x) * 0.5);
                        const valStr = portrait ? fitVisualText(val, 124, 18) : val;
                        texts.put(valBucket, valStr, valCenterX, cy, toColor(valCol), 0.5, 0.5, TextAlign.Center, 0.8, active ? 1.0 : 0.88, 0.08);
                    } else {
                        if (hoverDec) {
                            uiInkDraw.drawRect(Rect(decMinX, box.y + 4, incMinX - decMinX - 4, box.height - 8), toColor(PALETTE.rougeSoft, 90), 0.8, toColor(PALETTE.amberCore, 165));
                        } else if (hoverInc) {
                            uiInkDraw.drawRect(Rect(incMinX + 4, box.y + 4, panelX + panelW - incMinX - 8, box.height - 8), toColor(PALETTE.rougeSoft, 90), 0.8, toColor(PALETTE.amberCore, 165));
                        }
                        const decorated = (active || hoverRow === i) ? ("‹  " + val + "  ›") : val;
                        texts.put(valBucket, decorated, panelX + panelW - (portrait ? 16 : 24), cy, toColor(valCol), 1, 0.5, TextAlign.Right, 1.0, active ? 1.0 : 0.86, 0.08);
                    }
                }
            }
        }

        const backY = portrait ? (pfr.bottomY + 10) : (40 + frame.safe.bottom * 0.45);
        const hint = target.settingsFooterHint(frame.mode, frame.layout);
        texts.put("xs", portrait ? fitVisualText(hint, w - marginX * 2, 15) : hint, w * 0.5, portrait ? (backY + 8) : (backY + 14), toColor(PALETTE.textDim), 0.5, 0.5, TextAlign.Center, 1.2, 0.84, 0.08);

        // 音量/死区/透度/按键大小是连续档位：确认键只 +1 档、到顶不回绕，避免 100% 一按变 0%（静音级）。
        const clampStepRowIds = ["masterVol", "bgmVol", "sfxVol", "voiceVol", "deadzone", "touchOpacity", "touchScale"];
        const isClampStepRow = (id: string): boolean => clampStepRowIds.indexOf(id) >= 0;

        if (frame.rightClick) {
            if (hoverRow >= 0 && !isActionRow(rows[hoverRow].id)) {
                this.settingsSelected = hoverRow;
                applyDelta(rows[hoverRow].id, -1);
                this.resetInput();
                return false;
            }
            this.emitSound("back");
            return true;
        }
        if (wheelOnValueRow) {
            this.settingsSelected = hoverRow;
            applyDelta(rows[hoverRow].id, frame.wheelY > 0 ? 1 : -1);
            this.resetInput();
            return false;
        }

        const hit = frame.click ? hitIndex(boxes, frame.pointer, frame.inside) : -1;
        if (hit >= 0) {
            this.settingsSelected = hit;
            const rowId = rows[hit].id;
            let clickDelta = isActionRow(rowId) ? 0 : (isClampStepRow(rowId) ? 1 : 2);
            if (!isActionRow(rowId)) {
                if (frame.pointer.x >= decMinX && frame.pointer.x < incMinX) {
                    clickDelta = -1;
                } else if (frame.pointer.x >= incMinX) {
                    clickDelta = 1;
                }
            }
            if (applyDelta(rowId, clickDelta)) {
                return true;
            }
            this.resetInput();
            return false;
        }
        if (frame.keys.left || frame.prevTab) {
            const id = rows[this.settingsSelected].id;
            if (!isActionRow(id)) {
                applyDelta(id, -1);
                this.resetInput();
            }
            return false;
        }
        if (frame.keys.right || frame.nextTab) {
            const id = rows[this.settingsSelected].id;
            if (!isActionRow(id)) {
                applyDelta(id, 1);
                this.resetInput();
            }
            return false;
        }
        if (frame.keys.confirm) {
            const id = rows[this.settingsSelected].id;
            if (applyDelta(id, isActionRow(id) ? 0 : (isClampStepRow(id) ? 1 : 2))) {
                return true;
            }
            this.resetInput();
            return false;
        }
        return false;
    }

    /** 设置页「清除全部存档」二次确认；确认后由 app 执行清档并回标题。 */
    private drawSettingsClearConfirm(
        frame: MenuFrame,
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiArt: AssetSlotHost,
        texts: TextPool,
        w: number,
        h: number,
    ): boolean {
        const res = this.drawConfirmDialog(
            frame,
            uiDraw,
            uiInkDraw,
            uiArt,
            texts,
            w,
            h,
            "清除全部存档",
            "将先备份再清空跨局档案、自动存档与三个手动槽位。清除后回到序章，已解锁内容一并重置。",
            "确认清除",
            "取消",
            this.settingsClearSel,
            (sel: number) => {
                this.settingsClearSel = sel;
            },
        );
        if (res === "confirm") {
            this.settingsClearConfirm = false;
            this.emitSound("back");
            this.resetInput();
            if (this.onClearAllSaves !== undefined) {
                this.onClearAllSaves();
            }
            return true;
        }
        if (res === "cancel") {
            this.settingsClearConfirm = false;
            this.emitSound("back");
            this.resetInput();
        }
        return false;
    }

    /**
     * 局内暂停 V3：「左侧通天烟黛垂纱」
     * - 桌面端保留原 0..7 索引（4=fullscreen，7=quit）并在第 8 项追加「操控设置」；
     * - Web / 移动平台按 PlatformCaps 自动过滤不适用项，支持原地切「操作说明」与「操控设置」。
     */
    updateAndDrawPause(
        dt: number,
        input: Input,
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiArt: AssetSlotHost,
        uiGlow: DrawNode.Type,
        texts: TextPool,
        w: number,
        h: number,
        uiScale: number,
        assistHintsEnabled: boolean = true,
        onToggleAssist?: () => void,
        safeUi: SafeInsets = ZERO_SAFE_INSETS,
        isMaleRoguelike: boolean = false,
        showLedgerEntry: boolean = false,
        onOpenLedger?: () => void,
        canSaveSlots: boolean = false,
        isTutorialStage: boolean = false,
    ): MenuAction {
        this.time += dt;
        const frame = this.readFrame(input, uiScale, safeUi);

        if (this.unsavedExit !== undefined) {
            return this.drawUnsavedExit(this.unsavedExit, frame, uiDraw, uiInkDraw, uiArt, texts, w, h);
        }

        if (this.pauseShowControls) {
            const allowReload = isMaleRoguelike || input.settings.reloadTipSeen;
            const ctrlAct = this.drawControls(dt, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, "返回暂停", false, allowReload);
            if (ctrlAct.type === "backTitle") {
                this.pauseShowControls = false;
                this.resetInput();
            }
            return { type: "none" };
        }

        if (this.pauseShowSettings) {
            if (this.drawPauseSettings(frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h)) {
                this.pauseShowSettings = false;
                this.resetInput();
            }
            return { type: "none" };
        }

        if (this.pauseShowSaves) {
            const saveAct = this.drawSavesPanel(frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, true, canSaveSlots);
            if (saveAct.type === "backPause") {
                this.pauseShowSaves = false;
                this.resetInput();
                return { type: "none" };
            }
            if (saveAct.type === "loadSlot") {
                this.pauseShowSaves = false;
                return saveAct;
            }
            return saveAct;
        }

        if (frame.back || frame.rightClick) {
            this.pauseShowControls = false;
            this.pauseShowSettings = false;
            this.pauseShowSaves = false;
            this.emitSound("pauseClose");
            return { type: "resume" };
        }

        const allowFs = canToggleFullscreen();
        const allowQuit = canQuitApp();
        const pauseItems = PAUSE_ITEMS.filter(item =>
            (item.id !== "fullscreen" || allowFs)
            && (item.id !== "quit" || allowQuit)
            && (item.id !== "ledger" || showLedgerEntry)
            && (!isTutorialStage || item.id !== "saves"),
        );
        if (this.pauseSelected >= pauseItems.length) {
            this.pauseSelected = 0;
        }

        const portrait = isPortraitCanvas(w, h);
        const pfr = computePortraitFrame(w, h, frame.safe);
        uiDraw.drawRect(Rect(0, 0, w, h), Color(8, 10, 16, 102));
        if (portrait) {
            fillVGradRect(uiDraw, 0, 0, w, h * 0.68, Color(9, 11, 18, 238), Color(10, 13, 21, 0));
        } else {
            fillHGradRect(uiDraw, 0, 0, w * 0.27 + frame.safe.left, h, Color(9, 11, 18, 232), Color(10, 13, 21, 198));
            fillHGradRect(uiDraw, w * 0.27 + frame.safe.left, 0, w * 0.21, h, Color(10, 13, 21, 198), Color(10, 13, 21, 0));
        }

        const menuX = portrait ? pfr.marginX : (110 + frame.safe.left * 0.6);
        const veryCompact = pauseItems.length >= 10;
        const compact = pauseItems.length > 8;
        const headY = portrait
            ? pfr.topY
            : ((veryCompact ? h - 92 : (compact ? h - 114 : h - 146)) - frame.safe.top * 0.35);
        if (portrait) {
            drawSilkVeil(uiDraw, uiArt, "pause_veil_p", w * 0.5, headY - 60, w - pfr.marginX * 0.8, 96, PALETTE.inkWash, 0.42, 0);
        } else {
            uiArt.tryPlace("ink_vstream", "pause_vstream", menuX - 32, h * 0.5, 34, h * 0.78, {
                color: toColor(PALETTE.silkDim), opacity: 0.48, layer: 1,
            });
            drawMistCurve(uiArt, "pause_mist", menuX + 118, headY - 8, 290, 72, PALETTE.jadeMist, 0.20, -1);
        }

        texts.put("banner", "暂歇", menuX + (portrait ? 0 : 16), headY, toColor(PALETTE.textBright), 0, 0.5, TextAlign.Left, portrait ? 5.0 : 10.0, 0.98, 0.10);
        texts.put("xs", "月夜暂驻 · 卷页留痕", menuX + (portrait ? 2 : 18), headY - (portrait ? 34 : 36), toColor(PALETTE.textDim), 0, 0.5, TextAlign.Left, 1.6, 0.80, 0.08);
        drawHairline(uiInkDraw, uiArt, "pause_div", portrait ? (w * 0.5) : (menuX + 124), headY - (portrait ? 50 : 56), portrait ? (w - menuX * 2) : 240, PALETTE.silkDim, 0.58, true, 2);

        const touchPause = frame.mode === "touch";
        const portraitRowH = 56;
        let rowStep = veryCompact ? (touchPause ? 39 : 37) : (compact ? 42 : 46);
        let rowH = veryCompact ? (touchPause ? 36 : 32) : (compact ? (touchPause ? 40 : 36) : 38);
        let firstY = veryCompact ? (headY - 88) : (compact ? (headY - 106) : (headY - 120));
        if (portrait) {
            const listTop = headY - 86;
            const listBottom = pfr.bottomY + 46;
            const avail = Math.max(pauseItems.length * 48, listTop - listBottom);
            rowStep = Math.min(62, Math.floor(avail / pauseItems.length));
            rowH = Math.min(portraitRowH, rowStep - 6);
            firstY = listTop - rowH;
        }
        const rowW = portrait ? (w - menuX * 2) : 286;
        const boxes: Rect.Type[] = [];
        let i = 0;
        for (i = 0; i < pauseItems.length; i++) {
            boxes.push(Rect(portrait ? menuX : (menuX - 10), firstY - i * rowStep, rowW, rowH));
        }
        const prevPauseSel = this.pauseSelected;
        this.pauseSelected = this.verticalSelection(this.pauseSelected, boxes, frame);
        if (this.pauseSelected !== prevPauseSel) {
            this.emitSound("hover");
        }

        for (i = 0; i < pauseItems.length; i++) {
            const iy = boxes[i].y;
            const active = this.pauseSelected === i;
            const cy = iy + rowH * 0.5;
            const shiftX = active ? 10 : 0;
            const item = pauseItems[i];
            let label = item.zh;
            if (item.id === "retry" && isTutorialStage) {
                label = "重练当前小节";
            } else if (item.id === "chapters" && isTutorialStage) {
                label = "跳过当前小节";
            } else if (item.id === "retry" && isMaleRoguelike) {
                label = "重开本轮护送";
            } else if (item.id === "assist") {
                label = assistHintsEnabled ? "游戏辅助：开" : "游戏辅助：关";
            } else if (item.id === "fullscreen") {
                label = App.fullScreen ? "显示：全屏" : "显示：窗口";
            } else if (item.id === "settings") {
                label = getActiveTarget().settingsPauseLabel(input.settings);
            }

            if (active) {
                const breathe = 0.84 + 0.16 * Math.sin(this.time * 2.4);
                drawSilkRibbon(uiDraw, uiArt, "pause_rib_" + i, portrait ? (menuX + rowW * 0.5) : (menuX + 116), cy, portrait ? (rowW - 8) : 282, rowH, PALETTE.rougeSoft, 0.54 * breathe, 0);
                drawHairline(uiInkDraw, uiArt, "pause_line_" + i, portrait ? (w * 0.5) : (menuX + 106), iy + 3, portrait ? (rowW - 70) : 210, PALETTE.silkLine, 0.42 * breathe, false, 2);
                drawBlossomDot(uiInkDraw, uiArt, "pause_dot_" + i, menuX + (portrait ? 16 : 12), cy, 15, PALETTE.rouge, 0.96, 4);
                fillRadialGlow(uiGlow, menuX + (portrait ? 16 : 12), cy, 22, 16, toColor(PALETTE.rouge, 26 * breathe), Color(182, 58, 56, 0), 10);
            } else {
                drawBlossomDot(uiInkDraw, uiArt, "pause_dot_" + i, menuX + (portrait ? 16 : 12), cy, 8, PALETTE.silkDim, 0.40, 3);
            }

            texts.put(
                (compact && !portrait) ? "sm" : "md",
                label,
                menuX + (portrait ? 44 : 32) + shiftX,
                cy,
                toColor(active ? PALETTE.textBright : PALETTE.textMid),
                0,
                0.5,
                TextAlign.Left,
                active ? 3.4 : 2.2,
                active ? 1.0 : 0.88,
                0.10,
            );
        }

        const pauseFooter = getActiveTarget().pauseFooterHint(frame.mode, frame.layout);
        if (portrait) {
            texts.put("xs", fitVisualText(pauseFooter, w - menuX * 2, 15), w * 0.5, pfr.bottomY + 14, toColor(PALETTE.textDim), 0.5, 0.5, TextAlign.Center, 1.2, 0.86, 0.08);
        } else {
            texts.put("xs", pauseFooter, menuX + 12, 38 + frame.safe.bottom * 0.4, toColor(PALETTE.textDim), 0, 0.5, TextAlign.Left, 1.2, 0.86, 0.08);
        }

        const hit = frame.click ? hitIndex(boxes, frame.pointer, frame.inside) : -1;
        if (hit >= 0 || frame.keys.confirm) {
            const idx = hit >= 0 ? hit : this.pauseSelected;
            const id = pauseItems[idx].id;
            if (id === "controls") {
                this.tutorialBook.reset(frame.mode);
                this.controlsTab = this.tutorialBook.modeTab;
                this.controlsTabManual = false;
                this.pauseShowControls = true;
                this.emitSound("confirm");
                this.resetInput();
                return { type: "none" };
            }
            if (id === "settings") {
                this.openPauseSettings();
                this.emitSound("confirm");
                return { type: "none" };
            }
            if (id === "saves") {
                this.openSaves(true);
                this.emitSound("confirm");
                return { type: "none" };
            }
            if (id === "ledger") {
                if (onOpenLedger !== undefined) {
                    onOpenLedger();
                }
                this.pauseShowControls = false;
                this.pauseShowSettings = false;
                this.emitSound("confirm");
                return { type: "resume" };
            }
            if (id === "assist") {
                if (onToggleAssist !== undefined) {
                    onToggleAssist();
                }
                this.emitSound("toggle");
                this.resetInput();
                return { type: "none" };
            }
            if (id === "fullscreen") {
                this.emitSound("toggle");
                this.resetInput();
                return { type: "toggleFullscreen" };
            }
            this.pauseShowControls = false;
            this.pauseShowSettings = false;
            if (id === "resume") { this.emitSound("pauseClose"); return { type: "resume" }; }
            if (id === "retry") {
                this.emitSound("confirm");
                return { type: isTutorialStage ? "tutorialResetStep" : "retry" };
            }
            if (id === "chapters") {
                this.emitSound("confirm");
                return { type: isTutorialStage ? "tutorialSkipStep" : "openChapters" };
            }
            if (id === "quit") { this.emitSound("back"); return { type: "quit" }; }
            this.emitSound("back");
            return { type: "toTitle" };
        }
        return { type: "none" };
    }

    /**
     * 片尾落款页（《向西守望》正篇收束）：
     * 严格按剧本「片尾操作与落款」提供「返回标题」「再走一遍」「了解历史」三项入口。
     */
    private drawEpilogue(
        frame: MenuFrame,
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiArt: AssetSlotHost,
        uiGlow: DrawNode.Type,
        texts: TextPool,
        w: number,
        h: number,
    ): MenuAction {
        if (frame.back || frame.rightClick) {
            this.emitSound("back");
            return { type: "backTitle" };
        }

        // 深宵鸦青水墨幕 + 居中微光烟岚
        uiDraw.drawRect(Rect(0, 0, w, h), Color(7, 9, 15, 214));
        const cx = w * 0.5;
        const portrait = isPortraitCanvas(w, h);
        const pfr = computePortraitFrame(w, h, frame.safe);
        const reunion = this.epilogueEnding === "reunion";
        const accentCol = reunion ? PALETTE.amber : PALETTE.cyan;
        drawMistCurve(uiArt, "ep_mist", cx, h * (portrait ? 0.70 : 0.62), portrait ? Math.min(w * 0.9, 520) : 620, portrait ? 100 : 120, accentCol, 0.20, 0);
        fillRadialGlow(uiGlow, cx, h * (portrait ? 0.76 : 0.68), portrait ? 190 : 220, portrait ? 120 : 140, toColor(accentCol, 28), Color(10, 14, 22, 0), 18);

        // 水墨片名《向西守望》与孤印「守望」
        const titleY = portrait ? (h * 0.78) : (h * 0.72);
        const titleCx = portrait ? (cx - Math.min(90, w * 0.17)) : (cx - 18);
        texts.put("title", "向西守望", titleCx, titleY, toColor(PALETTE.textBright), 0.5, 0.5, TextAlign.Center, portrait ? 8.0 : 12.0, 0.98, 0.12);
        drawLoneSeal(uiInkDraw, uiArt, texts, "ep_seal", cx + (portrait ? Math.min(120, w * 0.24) : 148), titleY - 2, 24, 46, "守", "望", PALETTE.sealRed, PALETTE.sealText, 0.94, 4);
        drawHairline(uiInkDraw, uiArt, "ep_div", cx, titleY - (portrait ? 50 : 46), portrait ? Math.min(w * 0.72, 360) : 360, PALETTE.silkDim, 0.62, true, 2);

        const endingTitle = reunion ? "终章 · 兄妹团圆" : "终章 · 西窗留灯";
        const verse = reunion
            ? "簿页两行落墨，西窗灯火犹明。山海未静，此行终归同路。"
            : "西窗长灯未熄，簿页末行仍空——留给城门那头仍可能走来的人。";
        texts.put("md", endingTitle, cx, titleY - 76, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 3.2, 0.96, 0.08);
        let verseBottomY = titleY - 114;
        if (portrait) {
            const verseWrap = wrapBlock(verse, w - pfr.marginX * 2, 18, 1.0);
            let vi = 0;
            for (vi = 0; vi < verseWrap.lines.length; vi += 1) {
                texts.put("sm", verseWrap.lines[vi], cx, titleY - 110 - vi * 24, toColor(PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 1.0, 0.92, 0.08);
            }
            verseBottomY = titleY - 110 - (verseWrap.lines.length - 1) * 24;
        } else {
            texts.put("sm", verse, cx, titleY - 114, toColor(PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 1.0, 0.92, 0.08);
        }

        if (this.epilogueBothCleared) {
            const wellW = portrait ? (w - pfr.marginX * 2) : 560;
            const wellText = "双结局已通 · 回到序章寻柜之前，后院深井似有冷白微光";
            if (portrait) {
                const wellWrap = wrapBlock(wellText, wellW - 24, 15, 1.0);
                const veilH = 26 + (wellWrap.lines.length - 1) * 20;
                const veilY = verseBottomY - 26 - veilH * 0.5;
                drawSilkVeil(uiDraw, uiArt, "ep_well_veil", cx, veilY, wellW, veilH, PALETTE.inkWarm, 0.68, 0);
                const firstY = veilY + (wellWrap.lines.length - 1) * 10;
                let wi = 0;
                for (wi = 0; wi < wellWrap.lines.length; wi += 1) {
                    texts.put("xs", wellWrap.lines[wi], cx, firstY - wi * 20, toColor(PALETTE.cyanCore), 0.5, 0.5, TextAlign.Center, 1.0, 0.90, 0.08);
                }
            } else {
                drawSilkVeil(uiDraw, uiArt, "ep_well_veil", cx, titleY - 152, wellW, 30, PALETTE.inkWarm, 0.68, 0);
                texts.put("xs", wellText, cx, titleY - 152, toColor(PALETTE.cyanCore), 0.5, 0.5, TextAlign.Center, 1.0, 0.90, 0.08);
            }
        }

        const items = [
            { id: "history", zh: "了解历史 · 片尾史话" },
            { id: "replay", zh: "再走一遍" },
            { id: "title", zh: "返回标题" },
        ];
        const btnW = portrait ? (w - pfr.marginX * 2) : 286;
        const btnH = portrait ? 58 : 44;
        const gap = portrait ? 14 : 14;
        const minBaseY = portrait
            ? (pfr.bottomY + 48 + (items.length - 1) * (btnH + gap))
            : Math.max(150, h * 0.34);
        const baseY = portrait ? Math.max(minBaseY, h * 0.34) : Math.max(150, h * 0.34);
        const boxes: Rect.Type[] = [];
        let i = 0;
        for (i = 0; i < items.length; i++) {
            boxes.push(Rect(cx - btnW * 0.5, baseY - i * (btnH + gap), btnW, btnH));
        }
        const prevEpSel = this.epilogueSelected;
        this.epilogueSelected = this.verticalSelection(this.epilogueSelected, boxes, frame);
        if (this.epilogueSelected !== prevEpSel) {
            this.emitSound("hover");
        }

        for (i = 0; i < items.length; i++) {
            const box = boxes[i];
            const active = this.epilogueSelected === i;
            const cy = box.y + box.height * 0.5;
            if (active) {
                const breathe = 0.86 + 0.14 * Math.sin(this.time * 2.4);
                drawSilkRibbon(uiDraw, uiArt, "ep_rib_" + i, cx, cy, btnW + 24, btnH, PALETTE.rougeSoft, 0.62 * breathe, 0);
                drawHairline(uiInkDraw, uiArt, "ep_line_" + i, cx, box.y + 3, btnW - 44, PALETTE.silkLine, 0.48 * breathe, false, 2);
                drawBlossomDot(uiInkDraw, uiArt, "ep_dot_" + i, box.x + (portrait ? 30 : 22), cy, 13, PALETTE.rouge, 0.96, 4);
            } else {
                drawSilkVeil(uiDraw, uiArt, "ep_idle_" + i, cx, cy, btnW, btnH - 2, PALETTE.inkWash, 0.58, 0);
                drawBlossomDot(uiInkDraw, uiArt, "ep_dot_" + i, box.x + (portrait ? 30 : 22), cy, 8, PALETTE.silkDim, 0.42, 3);
            }
            texts.put(
                "sm",
                items[i].zh,
                cx + 6,
                cy,
                toColor(active ? PALETTE.textBright : PALETTE.textMid),
                0.5,
                0.5,
                TextAlign.Center,
                active ? 2.6 : 1.6,
                active ? 1.0 : 0.88,
                0.08,
            );
        }

        const footer = getActiveTarget().epilogueFooterHint(frame.mode, frame.layout);
        if (portrait) {
            texts.put("xs", fitVisualText(footer, w - pfr.marginX * 2, 15), cx, pfr.bottomY + 16, toColor(PALETTE.textDim), 0.5, 0.5, TextAlign.Center, 1.2, 0.84, 0.08);
        } else {
            texts.put("xs", footer, cx, 38 + frame.safe.bottom * 0.4, toColor(PALETTE.textDim), 0.5, 0.5, TextAlign.Center, 1.2, 0.84, 0.08);
        }

        const hit = frame.click ? hitIndex(boxes, frame.pointer, frame.inside) : -1;
        if (hit >= 0 || frame.keys.confirm) {
            const idx = hit >= 0 ? hit : this.epilogueSelected;
            const id = items[idx].id;
            if (id === "history") { this.emitSound("confirm"); return { type: "openHistory" }; }
            if (id === "replay") { this.emitSound("start"); return { type: "replayStory" }; }
            this.emitSound("back");
            return { type: "backTitle" };
        }
        return { type: "none" };
    }

    /**
     * 片尾史话（三张可选史话卡片：海隅筑城 / 井边烟火 / 长灯不绝）：
     * 采用冷素宣纸书页与明版朱丝栏排印，支持左右翻页、手柄 LB/RB 与触屏直点。
     */
    private drawHistory(
        frame: MenuFrame,
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiArt: AssetSlotHost,
        uiGlow: DrawNode.Type,
        texts: TextPool,
        w: number,
        h: number,
    ): MenuAction {
        if (frame.back || frame.rightClick) {
            this.emitSound("back");
            return { type: this.historyFromEpilogue ? "backEpilogue" : "backTitle" };
        }

        const total = HISTORY_CARDS.length;
        if (frame.keys.left || frame.prevTab || frame.wheelY > 0.1 || frame.swipeRight) {
            this.historyCardIndex = (this.historyCardIndex + total - 1) % total;
            this.emitSound("toggle");
        } else if (frame.keys.right || frame.nextTab || frame.wheelY < -0.1 || frame.swipeLeft) {
            this.historyCardIndex = (this.historyCardIndex + 1) % total;
            this.emitSound("toggle");
        }
        const card = HISTORY_CARDS[this.historyCardIndex];

        uiDraw.drawRect(Rect(0, 0, w, h), Color(7, 9, 15, 206));
        const cx = w * 0.5;
        const portrait = isPortraitCanvas(w, h);
        const pfr = computePortraitFrame(w, h, frame.safe);
        const touchNavP = frame.mode === "touch";
        const navHp = portrait ? (touchNavP ? 44 : 38) : 34;
        const navYp = portrait ? (pfr.bottomY + 10) : 0;
        const pageW = portrait
            ? (w - pfr.marginX * 2)
            : Math.min(w - 110 - frame.safe.left - frame.safe.right, 860);
        const pageH = portrait
            ? Math.max(360, (pfr.topY + 8) - (navYp + navHp + 16))
            : Math.min(h - 140 - frame.safe.top - frame.safe.bottom, 500);
        const px = cx - pageW * 0.5;
        const py = portrait ? (navYp + navHp + 16) : ((h - pageH) * 0.5 + 14);
        const midY = py + pageH * 0.5;

        uiArt.tryPlace("ink_frame_mask", "hist_shadow", cx, midY - 6, pageW + 52, pageH + 46, {
            color: toColor(PALETTE.voidDark), opacity: 0.84, layer: -1,
        });
        if (!uiArt.tryPlace("ink_song_paper", "hist_paper", cx, midY, pageW, pageH, { opacity: 0.98, layer: 1 })) {
            uiDraw.drawRect(Rect(px, py, pageW, pageH), toColor(PALETTE.xuanPaper, 248), 1.0, toColor(PALETTE.silkDim, 180));
        }
        fillRadialGlow(uiGlow, cx, midY + 40, 260, 140, Color(236, 224, 202, 16), Color(236, 224, 202, 0), 14);

        // 明版朱丝栏
        const inX = px + 42;
        const inY = py + 32;
        const inW = pageW - 84;
        const inH = pageH - 64;
        const redSilk = toColor(PALETTE.rouge, 118);
        const redSilkFaint = toColor(PALETTE.rouge, 58);
        uiInkDraw.drawRect(Rect(inX, inY, inW, inH), Color(0, 0, 0, 0), 0.95, redSilk);
        uiInkDraw.drawRect(Rect(inX + 4, inY + 4, inW - 8, inH - 8), Color(0, 0, 0, 0), 0.55, redSilkFaint);

        // 天头：片尾史话 + 页码
        const headY = inY + inH - 30;
        texts.put("md", "片尾史话  ·  " + card.indexZh + " · " + card.title, inX + 20, headY, toColor(PALETTE.xuanInk), 0, 0.5, TextAlign.Left, 2.0, 0.96, 0);
        texts.put("xs", (this.historyCardIndex + 1) + " / " + total, inX + inW - 20, headY, toColor(PALETTE.rouge), 1, 0.5, TextAlign.Right, 1.8, 0.88, 0);
        uiInkDraw.drawSegment(Vec2(inX + 14, headY - 22), Vec2(inX + inW - 14, headY - 22), 0.85, redSilk);

        // 副题
        texts.put("xs", card.subtitle, inX + 20, headY - 42, toColor(PALETTE.xuanInkSub), 0, 0.5, TextAlign.Left, 1.4, 0.86, 0);

        // 正文按 UTF-8 字符边界与视觉宽度自动折行（TSTL Lua 字节索引安全，绝不截断多字节汉字）
        const wrapZh = (src: string, maxUnits: number): string[] => {
            const out: string[] = [];
            let buf = "";
            let units = 0;
            let ci = 0;
            while (ci < src.length) {
                const b = src.charCodeAt(ci);
                const step = b < 128 ? 1 : (b < 224 ? 2 : (b < 240 ? 3 : 4));
                const ch = src.slice(ci, ci + step);
                const u = b < 128 ? 0.56 : 1.02;
                if (units + u > maxUnits && buf !== "") {
                    out.push(buf);
                    buf = ch;
                    units = u;
                } else {
                    buf += ch;
                    units += u;
                }
                ci += step;
            }
            if (buf !== "") {
                out.push(buf);
            }
            return out;
        };

        const charsPerLine = portrait
            ? Math.max(14, Math.floor((inW - 44) / 20))
            : Math.max(24, Math.floor((inW - 44) / 20));
        let cursorY = headY - (portrait ? 84 : 76);
        let pi = 0;
        for (pi = 0; pi < card.paragraphs.length; pi++) {
            const lines = wrapZh("　　" + card.paragraphs[pi], charsPerLine);
            let li = 0;
            for (li = 0; li < lines.length; li++) {
                texts.put("sm", lines[li], inX + 22, cursorY, toColor(PALETTE.xuanInk), 0, 0.5, TextAlign.Left, 0.6, 0.94, 0);
                cursorY -= portrait ? 28 : 30;
            }
            cursorY -= 12;
        }

        // 页底小注
        const footY = inY + 26;
        uiInkDraw.drawSegment(Vec2(inX + 14, footY + 20), Vec2(inX + inW - 14, footY + 20), 0.6, redSilkFaint);
        texts.put("xs", card.footnote, inX + 20, footY, toColor(PALETTE.xuanInkSub), 0, 0.5, TextAlign.Left, 0.4, 0.84, 0);

        // 底部导航按钮：上一篇 / 返回 / 下一篇（竖屏整行三等分，触屏放大热区，同时支持页面左右滑翻页）
        const touchNav = frame.mode === "touch";
        const navH = portrait ? navHp : (touchNav ? 44 : 34);
        const navY = portrait ? navYp : Math.max(24, py - (navH + 12));
        const navGap = portrait ? 10 : 0;
        const navW = portrait
            ? Math.floor((w - pfr.marginX * 2 - navGap * 2) / 3)
            : (touchNav ? 152 : 132);
        const prevBox = portrait
            ? Rect(pfr.marginX, navY, navW, navH)
            : Rect(cx - navW - 158, navY, navW, navH);
        const backBox = portrait
            ? Rect(pfr.marginX + navW + navGap, navY, navW, navH)
            : Rect(cx - 94, navY, 188, navH);
        const nextBox = portrait
            ? Rect(pfr.marginX + (navW + navGap) * 2, navY, navW, navH)
            : Rect(cx + 158, navY, navW, navH);

        const drawNavBtn = (box: Rect.Type, tag: string, label: string): boolean => {
            const hover = frame.inside && box.containsPoint(frame.pointer);
            drawSilkVeil(uiDraw, uiArt, "hist_btn_" + tag, box.x + box.width * 0.5, box.y + box.height * 0.5, box.width, box.height, hover ? PALETTE.rougeSoft : PALETTE.inkWash, hover ? 0.86 : 0.72, 2);
            texts.put("xs", label, box.x + box.width * 0.5, box.y + box.height * 0.5, toColor(hover ? PALETTE.textBright : PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 1.4, 0.94, 0.08);
            return hover && frame.click;
        };

        if (drawNavBtn(prevBox, "prev", "上一篇")) {
            this.historyCardIndex = (this.historyCardIndex + total - 1) % total;
            this.emitSound("toggle");
        }
        if (drawNavBtn(nextBox, "next", "下一篇")) {
            this.historyCardIndex = (this.historyCardIndex + 1) % total;
            this.emitSound("toggle");
        }
        if (drawNavBtn(backBox, "back", this.historyFromEpilogue ? "返回尾声" : "返回标题")) {
            this.emitSound("back");
            return { type: this.historyFromEpilogue ? "backEpilogue" : "backTitle" };
        }

        if (frame.keys.confirm) {
            if (this.historyCardIndex + 1 < total) {
                this.historyCardIndex += 1;
                this.emitSound("toggle");
            } else {
                this.emitSound("back");
                return { type: this.historyFromEpilogue ? "backEpilogue" : "backTitle" };
            }
        }
        return { type: "none" };
    }
}
