/**
 * D1 灰盒坐标：世界单位，与《守望-逐日开发与代码实现逻辑》第五、六节逐字对齐。
 *
 * 1 世界单位 ≈ 1.84 cm（小满 64 = 1.18 m，周戍 88 = 1.62 m）。
 * 车轴就是车身中心，车身半宽 24，所以停车后左沿 = 432 − 24 = 408，
 * 与小满右沿 402 之间留 6 单位净空——这条在城外剖面上要看得见。
 */
import { DepthLane, LANE_DEPTH, LANE_ROAD, laneFootprints } from "Script/watch/depth";

export interface FloorSpec {
    y: number;
    x0: number;
    x1: number;
    /** 可选：该楼板在前后纵深上的有效范围（缺省时覆盖整个房间纵深）。 */
    depth?: DepthRange;
}

/** 地面前后坐标，min 靠玩家、max 靠远景。y 始终表示离地高度。 */
export interface DepthRange {
    min: number;
    max: number;
}

/** 分段纵深包络（供无缝大世界按世界 X 平滑收放可走纵深，杜绝跨段穿墙或踩空）。 */
export interface DepthZoneSpec {
    x0: number;
    x1: number;
    min: number;
    max: number;
}

/** 新版关卡的可破坏与可交互件种类。 */
export type PropKind =
    | "thin_wood" | "basket_wall" | "curtain" | "window_board" | "latch" | "grain_sack" | "well";

export interface BreakSpec {
    kind: PropKind;
    /** 未加固时承受的命中次数；归零后碎裂，碰撞与遮挡同拍撤下。 */
    hp: number;
    /** 木楔加固后多承受的次数，每件只能加固一次。 */
    wedgeHp?: number;
    /** 能不能钉木楔加固。缺省可以；写成 false 表示这件东西钉不上。 */
    wedgeable?: boolean;
}

export interface InteractSpec {
    /** open_board 放窗板、lower_curtain 放木帘、raise_latch 抬门闩。 */
    kind: "open_board" | "lower_curtain" | "raise_latch";
    /** 交互半径，默认 40。 */
    reach?: number;
}

export interface PickupSpec {
    id: string;
    kind: "shield" | "wedge" | "ammo" | "pass" | "quickbelt" | "scrap" | "wood" | "bell";
    x: number;
    y: number;
    depth?: number;
    label: string;
}

/** 小满在本房的等待与汇合点；缺省时一直跟随。 */
export interface CompanionSpec {
    waitX?: number;
    waitDepth?: number;
    joinX?: number;
    /** 在等待点一侧的空地绕过这段实体，x0/x1 为关卡坐标。 */
    groundBypass?: { x0: number; x1: number };
    /** 完成这个机关后她才离开等待点。 */
    followAfter?: "open_board" | "lower_curtain" | "raise_latch";
}

export interface CampaignSpec {
    chapter: "S" | "C" | "G" | "O" | "V" | "F" | "T";
    act: number;
    /** 设计预算秒数，只用于 HUD 对照，不强制等待。 */
    budget: number;
    /** 本段结束条件。 */
    goal: "reach_exit" | "dock_cart" | "raise_latch";
    /** 本房允许开慢时连线换弹盘（房间能力，不按房名特判）。 */
    reloadPuzzle?: boolean;
    next?: string;
    exitX: number;
    /** 检查点序号；进入本段时提交。 */
    checkpoint?: number;
}

export interface SolidSpec {
    x: number;
    w: number;
    h: number;
    y: number;
    label: string;
    /** 编辑关卡时优先用档位。非相邻档位会分成独立的实体。 */
    lanes?: readonly DepthLane[];
    /** 自定义占地或由档位算出的实体范围。缺省时横跨整条道路。 */
    depth?: DepthRange;
    /** 布料、小植被一类软布景，只参与绘制和遮挡。 */
    decorative?: boolean;
    /** 破坏与机关状态靠 id 跨房保留。 */
    id?: string;
    breakable?: BreakSpec;
    interact?: InteractSpec;
    art?: "cover_wood" | "cover_stone" | "fence" | "wall" | "gate_post"
        | "thin_wood" | "basket_wall" | "curtain" | "board" | "latch" | "grain_sack" | "well"
        | "red_cart" | "stove_hearth" | "winch";
    /** 低矮植被等：只挡撞头不做水平阻挡，蹲行与走过都能穿过。 */
    passable?: boolean;
    /** 布帘、窗纸一类：挡视线与子弹，但不挡人、车和碎屑。 */
    soft?: boolean;
    /** 机关未打开前不参与碰撞与绘制（卷起的帘、背后的窗板）。 */
    hidden?: boolean;
}

export interface ZoneSpec {
    x0: number;
    x1: number;
    y: number;
    h: number;
    tint: number;
    label: string;
}

export interface ArchSpec {
    thickness?: number;
    x0: number;
    x1: number;
    y: number;
    h: number;
    /** 可选：拱顶/桌板在前后纵深上的真实占位（缺省时沿用房间纵深）。 */
    depth?: DepthRange;
    label: string;
}

export interface StairSpec {
    /** 贴地的实心矮台，允许蹲行踏上。 */
    crouchStep?: boolean;
    x0: number;
    x1: number;
    y0: number;
    y1: number;
    steps: number;
    label: string;
    lanes?: DepthLane[];
    depth?: DepthRange;
}

export interface CartSpec {
    /** 车轴起点（世界 x）。 */
    startX: number;
    /** 车轴终点。 */
    endX: number;
    /** 车所在的地面高度。 */
    baseY: number;
    /** 车辙所在的地面纵深，默认为道路中间。 */
    depth?: number;
    /** 车身宽（车轴到沿 = bodyW / 2）。 */
    bodyW: number;
    bodyH: number;
    wheelR: number;
    /** 外侧手柄相对车轴的偏移，负=左、正=右。 */
    handleOffset: number;
    /** 红布系在哪一侧，负=左、正=右。 */
    clothSide: number;
}

export interface SpawnSpec {
    x: number;
    y: number;
    h: number;
    label: string;
    depth?: number;
    /** 新版关卡：火器手 / 持盾手 / 破障手 / 侧线带队者。 */
    kind?: "gunner" | "shield" | "breaker" | "leader" | "target";
    /** 盾的耐久；盾完整倒地才掉残盾。 */
    shieldHp?: number;
    /** 击倒时掉什么；缺省按 kind 推断。 */
    drop?: "shield" | "wedge" | "ammo" | "pass" | "quickbelt" | "none";
}

export interface MarkSpec {
    x: number;
    y: number;
    kind: number;
    label: string;
}

export interface DimSpec {
    x0: number;
    x1: number;
    text: string;
}

/** 拾荒者：巡逻段、听觉、赶来与停留。 */
export interface ScavSpec {
    x0: number;
    x1: number;
    y: number;
    h: number;
    patrolSpeed: number;
    approachSpeed: number;
    /** 听见声音后原地转头多少拍。 */
    hearTicks: number;
    /** 到落点后停多少拍。 */
    stallTicks: number;
    /** 听觉半径。 */
    range: number;
    /** 精确初始岗哨 X（越界脱离后走回该位置，缺省取 x0）。 */
    homeX?: number;
    /** 无缝大地图中的领地硬边界（越界后停步张望并走回初始位置）。 */
    territoryMinX?: number;
    territoryMaxX?: number;
}

/** 城门守点：绞盘、门洞等待点、门边送别位与离场线。 */
export interface GateSpec {
    winchX: number;
    waitX: number;
    doorX: number;
    exitX: number;
    /** 45 秒 = 2700 拍，只累计可操作的模拟步。 */
    holdTicks: number;
}

/** 同行段：高石阶背起点、段出口与下一间房。 */
export interface GatePathSpec {
    /** 走到这里一次背起小满（段内坐标）。 */
    carryX: number;
    /** 背着走到这里切下一间。 */
    exitX: number;
    /** 下一间房 key。 */
    next: string;
}

/** 剧本段数据：与房间尺寸无关，只放这一段需要的锚点。 */
export interface MuseumSpec { cabinetX: number; hallX: number; lampX: number; exitX: number; }

export interface StorySpec {
    /** 序章：小满藏在柜后的位置与可以递交的距离。 */
    prologue?: { giveReach: number };
    /** 城门。 */
    gate?: GateSpec;
    /** 城门外的兄妹同行段：背起点与交接。 */
    gatepath?: GatePathSpec;
    /** 森林里的狗：巡逻段、速度与听觉半径。 */
    dog?: { x0: number; x1: number; speed: number; range: number; homeX?: number; territoryMinX?: number; territoryMaxX?: number };
    /** 塔门：门前交互点与敲两下用的拍数。 */
    tower?: { doorX: number; knockTicks: number };
    /** 博物馆：玻璃柜、走廊、末厅与出口的位置。 */
    museum?: MuseumSpec;
}

export interface RoomSpec {
    key: string;
    name: string;
    caption: string;
    /**
     * 段在世界地图里的起点。`rooms.ts` 里所有 x 都写段内坐标，
     * `withOrigin()` 在生成房间时统一加上它，段内锚点保持不变。
     * 例：检查站候检区宽 640，originX=640，原灰盒装卸台 768 就是世界 1408。
     */
    originX: number;
    minX: number;
    maxX: number;
    height: number;
    depth?: DepthRange;
    /** 可选：无缝大世界按 X 区间变化的平滑纵深包络。 */
    depthZones?: readonly DepthZoneSpec[];
    floors: FloorSpec[];
    solids: SolidSpec[];
    zones: ZoneSpec[];
    arch: ArchSpec;
    /** 可选：额外低矮拱顶/桌板（无缝合体大世界同时存在城外低拱、空村木桌等多处矮顶）。 */
    arches?: ArchSpec[];
    stairs: StairSpec[];
    cart: CartSpec;
    spawns: SpawnSpec[];
    marks: MarkSpec[];
    dims: DimSpec[];
    /** 村口：拾荒者。 */
    scavenger?: ScavSpec;
    /** 村口：瓶架上的瓶子位置。 */
    bottle?: { x: number; y: number };
    /** 村口：砖地落点。 */
    brickX?: number;
    /** 可选：砖地有效水平区间（防止无缝大世界中把森林/北塔误判为砖地）。 */
    brickRange?: { x0: number; x1: number };
    /** 可选：投瓶落点允许的水平钳位区间（防止把瓶子扔进其他区域）。 */
    bottleBounds?: { minX: number; maxX: number };
    /** 村口：铁盆落点。 */
    basinX?: number;
    /** 村口：软土落点。 */
    softX?: number;
    /** 村口：第一院通行线。 */
    passLine?: number;
    /** 新版关卡：本段目标、出口与预算。 */
    campaign?: CampaignSpec;
    /** 新版关卡：本段地面上的掉落物。 */
    pickups?: PickupSpec[];
    /** 新版关卡：小满的等待点与汇合点。 */
    companion?: CompanionSpec;
    /** 剧本段数据；没有这一项的房间就是纯路段。 */
    story?: StorySpec;
}

/** 检查站：周戍把车从 640 推到 768 落入 dock，再和小满一起走到出口。 */
export const CHECKPOINT_ROOM: RoomSpec = {
    key: "checkpoint",
    name: "检查站 · 候检区 640 + 原段 1000",
    caption: "先翻过队栏进候检区，再带小满走到柜台与安全点；末段按住 E + D 推车 128 单位入窝",
    // 段内坐标仍是 D1 验收过的 0–1000；整段在世界地图上右移 640，前面接 640 宽的候检区。
    originX: 640,
    minX: -640,
    maxX: 1000,
    height: 210,
    depth: LANE_ROAD,
    floors: [{ y: 0, x0: -640, x1: 1000 }],
    solids: [
        // 候检区队栏：28 高，周戍空格翻过去，小满跟随会自己跳。缺口留在 330–390（世界）。
        { x: -430, w: 180, h: 28, y: 0, label: "队栏 -430–-250 · 高 28", lanes: ["lower", "middle"], art: "fence" },
        // 高 44：两人跳得上去（小满 51、周戍 58），也能在柜台后蹲下躲子弹。
        { x: 240, w: 100, h: 44, y: 0, label: "柜台 240–340 · 高 44", lanes: ["lower", "middle"], art: "cover_wood" },
        { x: 890, w: 36, h: 122, y: 0, label: "检查站出口门柱", lanes: ["lower", "upper"], art: "gate_post" },
    ],
    zones: [{ x0: 380, x1: 560, y: 0, h: 120, tint: 1, label: "危险段 380–560" }],
    arch: { x0: 0, x1: 0, y: 0, h: 0, label: "" },
    stairs: [],
    cart: {
        startX: 640,
        endX: 768,
        baseY: 0,
        depth: LANE_DEPTH.middle,
        bodyW: 48,
        bodyH: 26,
        wheelR: 12,
        handleOffset: -40,
        clothSide: -1,
    },
    spawns: [
        { x: -600, y: 0, h: 56, label: "小满 -600（世界 40）" },
        { x: -560, y: 0, h: 88, label: "周戍 -560（世界 80）" },
    ],
    marks: [
        { x: 264, y: 0, kind: 1, label: "安全锚 264" },
        { x: 768, y: 0, kind: 1, label: "dock 768" },
        { x: 860, y: 0, kind: 2, label: "双人出口 792–928" },
    ],
    dims: [
        { x0: 240, x1: 340, text: "柜台 100" },
        { x0: 640, x1: 768, text: "推车 128 · 左柄 E+D" },
        { x0: 792, x1: 928, text: "出口 136" },
    ],
};

// 小满线真 3D 四房独立纵深边界（与 3D 场地实体边界及屏幕可视底沿对齐，不再复用 2.5D 的窄带 LANE_ROAD）。
export const OUTSIDE_DEPTH: DepthRange = { min: -140, max: 115 };
export const OUTSIDE_ARCH_OPEN_DEPTH: DepthRange = { min: -58, max: 55 };
export const VILLAGE_DEPTH: DepthRange = { min: -130, max: 95 };
export const VILLAGE_TABLE_DEPTH: DepthRange = { min: -42, max: 42 };
export const FOREST_DEPTH: DepthRange = { min: -140, max: 100 };
export const TOWER_DEPTH: DepthRange = { min: -108, max: 110 };

export function isXiaomanJourney(key: string): boolean {
    return key === "xiaoman_journey";
}

export function isChild3DRoom(key: string): boolean {
    return key === "xiaoman_journey" || key === "outside" || key === "village" || key === "forest" || key === "tower";
}

/** 查询房间在指定世界 X 处的合法纵深边界（无缝大地图段间 70 单位平滑过渡，避免瞬弹或穿墙）。 */
export function depthBoundsForRoomAt(room: RoomSpec, x: number): DepthRange | undefined {
    const zones = room.depthZones;
    if (zones === undefined || zones.length === 0) {
        return room.depth;
    }
    const blend = 70;
    let i = 0;
    for (i = 0; i < zones.length; i++) {
        const z = zones[i];
        if (x < z.x0) {
            return { min: z.min, max: z.max };
        }
        if (x <= z.x1) {
            if (i + 1 < zones.length && x > z.x1 - blend) {
                const next = zones[i + 1];
                const t = Math.max(0, Math.min(1, (x - (z.x1 - blend)) / blend));
                return {
                    min: z.min + (next.min - z.min) * t,
                    max: z.max + (next.max - z.max) * t,
                };
            }
            return { min: z.min, max: z.max };
        }
    }
    const last = zones[zones.length - 1];
    return { min: last.min, max: last.max };
}

/**
 * 小满单人线无缝合体 3D 大世界（xiaoman_journey，0..5680 = 56.80m）单一坐标真源。
 * 全程零切房、零传送：北城门外风台 → 城外栈台低拱与双阶 → 荒道残门 → 废弃空村 →
 * 右院墙底砖拱暗渠涵洞 → 北塔密林与溪湾 → 上山青石道 → 北塔门廊、值夜室与西窗。
 */
export const XIAOMAN_WORLD = {
    key: "xiaoman_journey",
    minX: 0,
    maxX: 5680,
    gateOffset: -820,
    outsideOffset: 420,
    villageOffset: 2000,
    forestOffset: 3080,
    towerOffset: 4960,
    gateEndX: 460,
    outsideStartX: 460,
    outsideEndX: 1660,
    villageStartX: 2020,
    villageEndX: 2720,
    culvertX0: 2720,
    culvertX1: 2900,
    culvertDepth: { min: -36, max: 90 } as DepthRange,
    culvertClearance: 44,
    forestStartX: 3160,
    forestEndX: 4640,
    towerStartX: 5200,
    towerApproachX: 5100,
    gateDoorX: 40,
    gateClothX: 220,
    outsideArchX0: 700,
    outsideArchX1: 780,
    outsideCheckpointX: 800,
    outsideLanternX: 1540,
    villageTableX0: 2304,
    villageTableX1: 2416,
    villagePassLineX: 2440,
    villageBasinX: 2548,
    villageBrickX0: 2608,
    villageBrickX1: 2720,
    villageSoftX: 2272,
    scavHomeX: 2488,
    scavTerritoryMinX: 2040,
    scavTerritoryMaxX: 2700,
    forestBurrowX0: 3380,
    forestBurrowX1: 3460,
    forestDitchX0: 3780,
    forestDitchX1: 3870,
    dogHomeX: 3700,
    dogTerritoryMinX: 3080,
    dogTerritoryMaxX: 4400,
    forestCreekX0: 4230,
    forestCreekX1: 4340,
    forestLanternX: 4304,
    forestBoughLX: 4354,
    forestBoughRX: 4646,
    towerDoorX: 5405,
    towerThresholdX: 5480,
    towerDeskX0: 5520,
    towerDeskX1: 5610,
    towerWindowX: 5640,
    cpGate: 70,
    cpOutsideArch: 800,
    cpVillage: 2080,
    cpForest: 3060,
    cpCreekBank: 4680,
    cpTowerPorch: 5320,
} as const;

export const XIAOMAN_WORLD_TWIG_XS: readonly number[] = [3315, 3535, 3945, 4195];

// 小满线交互模型的默认纵深坐标，单位与角色位置相同。
export const SCAVENGER_DEPTH = -2;
export const DOG_DEPTH = 6;
export const CULVERT = { left: 564, right: 636, front: 30, back: 95, clearance: 44 };
export const CULVERT_WALLS: SolidSpec[] = [
    { x: 556, w: 8, y: 0, h: 56, depth: { min: CULVERT.front, max: CULVERT.back }, label: "暗渠左壁" },
    { x: CULVERT.right, w: 8, y: 0, h: 56, depth: { min: CULVERT.front, max: CULVERT.back }, label: "暗渠右壁" },
];

/** 城外：同一剖面里同时看上层手柄与下层拱口，这是 D1 要交的那张图。 */
export const OUTSIDE_ROOM: RoomSpec = {
    key: "outside",
    name: "城外 · 台面 y=96 / 墙根 1240",
    caption: "走到红布车右侧，按住 E+D 拉车入窝。回左边下石阶，按住 Ctrl 蹲过矮拱，再沿墙根去找塔灯。",
    // 装卸台与拱都在原位，洞后 600–1240 是 D4 新接的墙根小路。
    originX: 0,
    minX: 0,
    maxX: 1240,
    height: 230,
    depth: OUTSIDE_DEPTH,
    floors: [
        { y: 0, x0: 0, x1: 1240 },
        { y: 96, x0: 128, x1: 512, depth: { min: -60, max: OUTSIDE_DEPTH.max } },
        { y: 64, x0: 820, x1: 940, depth: { min: -130, max: OUTSIDE_DEPTH.max } },
    ],
    solids: [
        // 城墙基座：只占 96 以上，挡住台面上的玩家；下层 0–96 是通的，墙根小路就从下面穿过去。
        { x: 512, w: 88, h: 134, y: 96, depth: OUTSIDE_DEPTH, label: "台面右端城墙 · 下层可通" },
        { x: 0, w: 40, h: 96, y: 0, depth: OUTSIDE_DEPTH, label: "街口" },
        { x: 1200, w: 40, h: 140, y: 0, depth: OUTSIDE_DEPTH, label: "墙根尽头" },
        // 上层栈台前缘低栏杆：防止从二层台面直接跳落到低拱右侧跳过拉车解谜。
        { x: 128, w: 384, h: 56, y: 96, depth: { min: -66, max: -58 }, label: "台面护栏" },
        // 低拱前侧 recessed 水门水道槽（位于地坪之下不遮挡视线）与后侧实心拱脚，让低拱成为唯一地面通道。
        { x: 276, w: 88, h: 84, y: 0, depth: { min: OUTSIDE_DEPTH.min, max: -58 }, label: "水门水道槽 · 不可涉水" },
        { x: 280, w: 12, h: 84, y: 0, depth: { min: 55, max: OUTSIDE_DEPTH.max }, label: "低拱左后柱" },
        { x: 348, w: 12, h: 84, y: 0, depth: { min: 55, max: OUTSIDE_DEPTH.max }, label: "低拱右后柱" },
    ],
    zones: [],
    arch: { x0: 280, x1: 360, y: 0, h: 44, thickness: 12, depth: { min: -58, max: OUTSIDE_DEPTH.max }, label: "拱 280–360 · 净高 44" },
    stairs: [
        { x0: 56, x1: 128, y0: 0, y1: 96, steps: 5, depth: { min: -75, max: 75 }, label: "石阶 0–96（每级 19.2 可直走）" },
        { x0: 700, x1: 820, y0: 0, y1: 64, steps: 3, depth: { min: -75, max: 75 }, label: "墙根石阶 0 / 16 / 32 / 48 / 64" },
    ],
    cart: {
        startX: 304,
        endX: 432,
        baseY: 96,
        bodyW: 48,
        bodyH: 26,
        wheelR: 12,
        handleOffset: 40,
        clothSide: -1,
    },
    spawns: [{ x: 160, y: 96, h: 56, label: "小满 160" }],
    marks: [
        { x: 432, y: 96, kind: 1, label: "空窝 432" },
        { x: 380, y: 0, kind: 0, label: "洞后检查点 380" },
        { x: 520, y: 96, kind: 3, label: "石阶光 · 回首红布" },
        { x: 820, y: 64, kind: 3, label: "墙根石阶顶 820" },
        { x: 1120, y: 64, kind: 6, label: "塔灯 1120" },
    ],
    dims: [
        { x0: 304, x1: 432, text: "红布车入窝 · 右柄 E+D" },
        { x0: 128, x1: 512, text: "台面 384" },
        { x0: 280, x1: 360, text: "拱 80" },
        { x0: 600, x1: 1240, text: "墙根 640" },
    ],
};

/**
 * 村口：瓶架 112、观察位 160、木桌 304–416（真实 3D 占位 depth [-42,+42]，桌下净高 44，桌前可绕但暴露）、
 * 第一院通行线 440、软土 272、砖地 608、拾荒者巡逻 464–512（支持跨纵深警戒与追捕）。
 */
export const VILLAGE_ROOM: RoomSpec = {
    key: "village",
    originX: 0,
    name: "村口 · 架、桌、砖地",
    caption: "点 E 拾瓶，按住 F 瞄，松手投；引开拾荒者后可钻桌下隐蔽，也可趁隙从桌前绕过",
    minX: 0,
    maxX: 720,
    height: 200,
    depth: VILLAGE_DEPTH,
    floors: [{ y: 0, x0: 0, x1: 720 }],
    solids: [
        { x: 0, w: 30, h: 220, y: 0, depth: VILLAGE_DEPTH, label: "左院墙" },
        { x: 96, w: 32, h: 52, y: 0, depth: { min: -44, max: 44 }, label: "瓶架", art: "cover_wood" },
        // 木桌仅占自身 3D 桌板深度 [-42, +42]，桌前/桌后可自由绕行，桌下净高 44 仅蹲姿可钻。
        ...CULVERT_WALLS,
        { x: CULVERT.left, w: CULVERT.right - CULVERT.left, y: CULVERT.clearance, h: 12, depth: { min: CULVERT.front, max: CULVERT.back }, label: "暗渠横梁" },
        { x: 672, w: 48, h: 96, y: 0, depth: VILLAGE_DEPTH, label: "院墙" },
    ],
    zones: [
        { x0: 256, x1: 288, y: 0, h: 6, tint: 2, label: "软土 272" },
        { x0: 440, x1: 448, y: 0, h: 120, tint: 4, label: "通行线 440" },
        { x0: 532, x1: 564, y: 0, h: 6, tint: 4, label: "铁盆 548" },
        { x0: 592, x1: 624, y: 0, h: 6, tint: 3, label: "砖地 608" },
        { x0: 560, x1: 640, y: 0, h: 6, tint: 1, label: "暗渠口 560–640 · 蹲下钻" },
    ],
    arch: { x0: 304, x1: 416, y: 0, h: 44, thickness: 6, depth: VILLAGE_TABLE_DEPTH, label: "桌下 304–416 · 净高 44" },
    stairs: [],
    cart: { startX: 0, endX: 0, baseY: 0, bodyW: 0, bodyH: 0, wheelR: 0, handleOffset: 0, clothSide: 1 },
    spawns: [{ x: 160, y: 0, h: 56, label: "小满 160" }],
    marks: [
        { x: 548, y: 0, kind: 5, label: "铁盆落点 548" },
        { x: 608, y: 0, kind: 5, label: "砖地落点 608" },
        { x: 440, y: 0, kind: 4, label: "通行线 440" },
        { x: 600, y: 0, kind: 1, label: "暗渠口 600" },
    ],
    dims: [
        { x0: 96, x1: 128, text: "瓶架" },
        { x0: 304, x1: 416, text: "桌下 112" },
        { x0: 464, x1: 512, text: "巡逻 48" },
        { x0: 560, x1: 640, text: "暗渠 80" },
    ],
    scavenger: {
        x0: 464,
        x1: 512,
        y: 0,
        h: 82,
        patrolSpeed: 40,
        approachSpeed: 64,
        hearTicks: 18,
        stallTicks: 120,
        range: 480,
    },
    bottle: { x: 112, y: 52 },
    brickX: 608,
    basinX: 548,
    softX: 272,
    passLine: 440,
};

/** 剧本锚点跟着 originX 一起搬，判定仍读世界坐标。 */
function shiftStory(story: StorySpec | undefined, ox: number): StorySpec | undefined {
    if (story === undefined) {
        return undefined;
    }
    if (ox === 0) {
        return story;
    }
    const out: StorySpec = {};
    if (story.prologue !== undefined) {
        out.prologue = { giveReach: story.prologue.giveReach };
    }
    if (story.gate !== undefined) {
        out.gate = {
            winchX: story.gate.winchX + ox,
            waitX: story.gate.waitX + ox,
            doorX: story.gate.doorX + ox,
            exitX: story.gate.exitX + ox,
            holdTicks: story.gate.holdTicks,
        };
    }
    if (story.gatepath !== undefined) {
        out.gatepath = {
            carryX: story.gatepath.carryX + ox,
            exitX: story.gatepath.exitX + ox,
            next: story.gatepath.next,
        };
    }
    if (story.dog !== undefined) {
        out.dog = {
            x0: story.dog.x0 + ox,
            x1: story.dog.x1 + ox,
            speed: story.dog.speed,
            range: story.dog.range,
            homeX: story.dog.homeX === undefined ? undefined : story.dog.homeX + ox,
            territoryMinX: story.dog.territoryMinX === undefined ? undefined : story.dog.territoryMinX + ox,
            territoryMaxX: story.dog.territoryMaxX === undefined ? undefined : story.dog.territoryMaxX + ox,
        };
    }
    if (story.museum !== undefined) {
        out.museum = {
            cabinetX: story.museum.cabinetX + ox,
            hallX: story.museum.hallX + ox,
            lampX: story.museum.lampX + ox,
            exitX: story.museum.exitX + ox,
        };
    }
    if (story.tower !== undefined) {
        out.tower = { doorX: story.tower.doorX + ox, knockTicks: story.tower.knockTicks };
    }
    return out;
}

/**
 * 序章：周戍在废墟里找到藏在倒柜后的小满，走近点 E 递出指南针（纸条夹在针套里）。
 * 递完她开始跟随，两人一起走进街道。
 */
export const PROLOGUE_ROOM: RoomSpec = {
    key: "prologue",
    originX: 0,
    name: "序章 · 倒柜后",
    caption: "周戍持红布袋与铜腰牌，小满藏在倒柜后；走近点 E 递过去，托孤纸条折进袋里，她开始跟随",
    minX: 0,
    maxX: 720,
    height: 200,
    depth: LANE_ROAD,
    floors: [{ y: 0, x0: 0, x1: 720 }],
    solids: [
        { x: 152, w: 98, h: 32, y: 0, label: "倒柜 152–250 · 高 32", lanes: ["lower", "middle"], art: "cover_wood" },
        { x: 648, w: 30, h: 118, y: 0, label: "出口门柱", lanes: ["lower", "upper"], art: "gate_post" },
        { x: 344, w: 32, h: 78, y: 0, label: "石柱", lanes: ["lower", "middle"], art: "wall" },
        { x: 56, w: 44, h: 18, y: 0, label: "侧灶 56–100 · 高 18", decorative: true, art: "stove_hearth" },
        { x: 396, w: 34, h: 12, y: 0, label: "井沿 396–430 · 高 12", decorative: true, art: "well" },
        { x: 470, w: 40, h: 26, y: 0, label: "后院矮墙 470–510 · 高 26", lanes: ["lower"], art: "cover_stone" },
    ],
    zones: [
        { x0: 380, x1: 470, y: 0, h: 6, tint: 2, label: "后院旧井 380–470" },
    ],
    arch: { x0: 0, x1: 0, y: 0, h: 0, label: "" },
    stairs: [],
    cart: { startX: 0, endX: 0, baseY: 0, bodyW: 0, bodyH: 0, wheelR: 0, handleOffset: 0, clothSide: 1 },
    spawns: [
        { x: 80, y: 0, h: 88, label: "周戍 80" },
        { x: 300, y: 0, h: 56, label: "小满 300 · 柜子后面" },
    ],
    marks: [
        { x: 300, y: 0, kind: 1, label: "柜后 300" },
        { x: 430, y: 0, kind: 7, label: "旧井 430" },
        { x: 660, y: 0, kind: 0, label: "门口中路 660" },
    ],
    dims: [
        { x0: 152, x1: 250, text: "倒柜 98" },
        { x0: 648, x1: 678, text: "门柱 30" },
    ],
    story: { prologue: { giveReach: 46 } },
};

/**
 * 街道：两人已经同行，第一次交火在街心柜台后，打完把柜台敲两下算解除。
 * 一路走到检查站入口，提交进度后进入检查站。
 */
export const STREET_ROOM: RoomSpec = {
    key: "street",
    originX: 0,
    name: "街道 · 柜台与交火",
    caption: "小满跟着走；街心柜台后有两名敌兵，点鼠标射击，清掉后一起走到检查站入口",
    minX: 0,
    maxX: 1000,
    height: 210,
    depth: LANE_ROAD,
    floors: [{ y: 0, x0: 0, x1: 1000 }],
    solids: [
        { x: 300, w: 100, h: 44, y: 0, label: "街心柜台 300–400 · 高 44", lanes: ["lower", "middle"], art: "cover_wood" },
        { x: 620, w: 60, h: 36, y: 0, label: "街边矮墙 620", lanes: ["upper"], art: "cover_stone" },
        { x: 892, w: 40, h: 120, y: 0, label: "检查站门柱", lanes: ["lower", "upper"], art: "gate_post" },
    ],
    zones: [],
    arch: { x0: 0, x1: 0, y: 0, h: 0, label: "" },
    stairs: [],
    cart: { startX: 0, endX: 0, baseY: 0, bodyW: 0, bodyH: 0, wheelR: 0, handleOffset: 0, clothSide: 1 },
    spawns: [
        { x: 100, y: 0, h: 88, label: "周戍 100" },
        { x: 60, y: 0, h: 56, label: "小满 60" },
    ],
    marks: [
        { x: 900, y: 0, kind: 0, label: "检查站入口 900" },
        { x: 520, y: 0, kind: 3, label: "街心 520" },
    ],
    dims: [
        { x0: 300, x1: 400, text: "柜台 100" },
        { x0: 900, x1: 1000, text: "入口 100" },
    ],
};

/**
 * 城门：周戍把小满送到门洞等待点，自己回到绞盘；两人就位后开始 45 秒守点。
 * 守满后玩家走到门边按 E 送别，接着是数到二十与交权。
 */
export const GATE_ROOM: RoomSpec = {
    key: "gate",
    originX: 0,
    name: "城门 · 45 秒守点",
    caption: "小满到门洞 960、周戍贴住绞盘 118，两人就位开始 45 秒；守满走到门边按 E 送她",
    minX: 0,
    maxX: 1200,
    height: 240,
    depth: LANE_ROAD,
    floors: [{ y: 0, x0: 0, x1: 1200 }],
    solids: [
        { x: 40, w: 60, h: 60, y: 0, label: "绞盘 40–100 · 高 60", lanes: ["middle"], art: "winch" },
        { x: 520, w: 80, h: 44, y: 0, label: "街垒 520 · 高 44", lanes: ["middle", "upper"], art: "cover_stone" },
        { x: 840, w: 24, h: 160, y: 0, label: "城门左门柱", lanes: ["lower", "upper"], art: "gate_post" },
        { x: 1016, w: 24, h: 160, y: 0, label: "城门右门柱", lanes: ["lower", "upper"], art: "gate_post" },
        { x: 1040, w: 160, h: 180, y: 0, label: "门洞右墙 1040", depth: LANE_ROAD, art: "wall" },
        { x: 840, w: 200, h: 56, y: 160, label: "门楣 840–1040", depth: LANE_ROAD, art: "wall" },
    ],
    zones: [
        { x0: 860, x1: 1000, y: 0, h: 8, tint: 4, label: "门洞 860–1000" },
    ],
    arch: { x0: 0, x1: 0, y: 0, h: 0, label: "" },
    stairs: [],
    cart: { startX: 0, endX: 0, baseY: 0, bodyW: 0, bodyH: 0, wheelR: 0, handleOffset: 0, clothSide: 1 },
    spawns: [
        { x: 130, y: 0, h: 88, label: "周戍 130" },
        { x: 150, y: 0, h: 56, label: "小满 150" },
    ],
    marks: [
        { x: 118, y: 0, kind: 1, label: "绞盘站位 118" },
        { x: 960, y: 0, kind: 1, label: "门洞等待点 960" },
        { x: 860, y: 0, kind: 3, label: "门边 860" },
        { x: 990, y: 0, kind: 3, label: "出门 990" },
    ],
    dims: [
        { x0: 40, x1: 100, text: "绞盘 60" },
        { x0: 840, x1: 1040, text: "门洞 200" },
    ],
    // winchX 是「站的位置」不是绞盘中心：绞盘实体 40–100，周戍半宽 15，站 118 正好贴住右侧。
    // exitX 留在右门柱（1016）之前，避免门外小满偏离中线时被门柱挡死在 1002。
    story: { gate: { winchX: 118, waitX: 960, doorX: 860, exitX: 990, holdTicks: 2700 } },
};

/**
 * 城外巷路：男主线牵手成功后的可操控起步段。
 *
 * 侧向跟拍，两人先牵着手过一段平路（0–780），到高石阶 780–860 抬 48 后
 * 进入下一段入口（860 平台）。上背与护送试炼发生在后续段，本房只交付
 * 「交回移动」之后的同行控制。
 */
export const GATE_PATH_ROOM: RoomSpec = {
    key: "gatepath",
    originX: 0,
    name: "城外巷路 · 兄妹同行",
    caption: "牵着手沿平路往北；到高石阶前停住，下一段从这里接背上她",
    minX: 0,
    maxX: 1040,
    height: 220,
    depth: { min: -28, max: 28 },
    floors: [
        { y: 0, x0: 0, x1: 1040 },
        { y: 48, x0: 860, x1: 1040 },
    ],
    solids: [
        { x: 0, w: 60, h: 180, y: 0, label: "城门内墙背影 0–60", depth: { min: -28, max: 28 }, art: "wall" },
        { x: 560, w: 44, h: 28, y: 0, label: "倒石 560 · 高 28", depth: { min: -28, max: -4 }, art: "cover_stone" },
        { x: 1000, w: 40, h: 200, y: 0, label: "巷尾石壁 1000", depth: { min: -28, max: 28 }, art: "wall" },
    ],
    zones: [
        { x0: 860, x1: 1000, y: 48, h: 6, tint: 4, label: "高石阶平台 860–1000" },
    ],
    arch: { x0: 0, x1: 0, y: 0, h: 0, label: "" },
    stairs: [
        { x0: 780, x1: 860, y0: 0, y1: 48, steps: 3, label: "高石阶 0 / 16 / 32 / 48", depth: { min: -28, max: 28 } },
    ],
    cart: { startX: 0, endX: 0, baseY: 0, bodyW: 0, bodyH: 0, wheelR: 0, handleOffset: 0, clothSide: 1 },
    spawns: [
        { x: 120, y: 0, h: 88, label: "周戍 120" },
        { x: 150, y: 0, h: 56, label: "小满 150" },
    ],
    marks: [
        { x: 120, y: 0, kind: 1, label: "牵头起步 120" },
        { x: 520, y: 0, kind: 3, label: "袖口红布 520" },
        { x: 840, y: 0, kind: 0, label: "高石阶前 840" },
        { x: 980, y: 48, kind: 0, label: "下一段入口 980" },
    ],
    dims: [
        { x0: 0, x1: 560, text: "平路 560" },
        { x0: 780, x1: 860, text: "高石阶 80 · 抬 48" },
        { x0: 860, x1: 1000, text: "平台 140" },
    ],
    story: { gatepath: { carryX: 840, exitX: 955, next: "escort1" } },
};

export const FOREST_BURROW = { x: 300, w: 80, h: 10, y: 44, depth: { min: -30, max: 72 }, label: "树根窄洞顶" };

export interface ForestBushZone {
    readonly x0: number;
    readonly x1: number;
    readonly depth: DepthRange;
    readonly label: string;
}

/** 北塔森林三处可蹲伏隐蔽的高草丛（单一真源：玩法判定、3D/2D 草丛集群渲染与追逐引导光环共用，全部落在干岸与岸畔）。 */
export const FOREST_BUSH_ZONES: readonly ForestBushZone[] = [
    { x0: 410, x1: 500, depth: { min: -32, max: 68 }, label: "林径草丛" },
    { x0: 805, x1: 905, depth: { min: -32, max: 68 }, label: "渠畔高草丛" },
    { x0: 1105, x1: 1160, depth: { min: -32, max: 68 }, label: "溪畔芦苇丛" },
];

/**
 * 北塔森林：小满独自走。草后可以等，狗听见脚步会转耳朵、赶来、停一会儿再回线。
 * 最后一段从林缘自己选时机走到灯下门廊。
 */
export const FOREST_ROOM: RoomSpec = {
    key: "forest",
    originX: 0,
    name: "北塔森林 · 草与狗",
    caption: "狗对动静比人快：草后等、Shift 慢走、蹲着过；林缘 1450 走到灯下门廊",
    minX: 0,
    maxX: 1600,
    height: 200,
    depth: FOREST_DEPTH,
    floors: [{ y: 0, x0: 0, x1: 1600 }],
    solids: [
        FOREST_BURROW,
        { x: 286, w: 32, h: 44, y: 0, depth: { min: 52, max: 84 }, label: "树根窄洞左柱" },
        { x: 362, w: 32, h: 44, y: 0, depth: { min: 52, max: 84 }, label: "树根窄洞右柱" },
        { x: 1215, w: 18, h: 48, y: 0, depth: { min: 58, max: 92 }, label: "溪湾石灯座" },
        { x: 1560, w: 40, h: 160, y: 0, depth: FOREST_DEPTH, label: "林缘 1560" },
    ],
    zones: [
        { x0: 300, x1: 380, y: 0, h: 6, tint: 2, label: "树根窄洞 300–380 · 蹲行" },
        { x0: 700, x1: 790, y: 0, h: 6, tint: 3, label: "旧渠 700–790 · 可跑" },
        { x0: 1180, x1: 1260, y: 0, h: 6, tint: 1, label: "溪湾 1180–1260 · 水里灯" },
        { x0: 1400, x1: 1470, y: 0, h: 6, tint: 4, label: "林边 1400–1470" },
    ],
    arch: { x0: 0, x1: 0, y: 0, h: 0, label: "" },
    stairs: [
        { x0: 520, x1: 640, y0: 22, y1: 22, steps: 1, crouchStep: true, depth: { min: -90, max: 90 }, label: "矮台 520–640 · 高 22" },
        { x0: 980, x1: 1100, y0: 22, y1: 22, steps: 1, crouchStep: true, depth: { min: -90, max: 90 }, label: "矮台 980–1100 · 高 22" },
    ],
    cart: { startX: 0, endX: 0, baseY: 0, bodyW: 0, bodyH: 0, wheelR: 0, handleOffset: 0, clothSide: 1 },
    spawns: [{ x: 120, y: 0, h: 56, label: "小满 120" }],
    marks: [
        { x: 1450, y: 0, kind: 0, label: "林边安全点 1450" },
        { x: 620, y: 0, kind: 3, label: "矮台 620" },
        { x: 1220, y: 0, kind: 6, label: "溪湾水里灯 1220" },
    ],
    dims: [
        { x0: 300, x1: 380, text: "窄洞 80 · 蹲" },
        { x0: 700, x1: 790, text: "旧渠 90 · 跑" },
        { x0: 1180, x1: 1260, text: "溪湾 80" },
        { x0: 1400, x1: 1470, text: "林边 70" },
    ],
    story: { dog: { x0: 620, x1: 780, speed: 56, range: 300 } },
};

export const TOWER_DESK: SolidSpec = { x: 560, w: 90, h: 32, y: 0, depth: { min: -42, max: 42 }, id: "tower_desk", art: "cover_wood", label: "值夜桌 560–650 · 长按 E 交物" };

/**
 * 塔门与尾声：小满走到门前，按一次 E 敲两下；守卫开门接过针套和纸条，
 * 在登记簿里给下一个人留出一行空白。片尾可以再玩。
 */
export const TOWER_ROOM: RoomSpec = {
    key: "tower",
    originX: 0,
    name: "北塔塔门与值夜室 · 尾声",
    caption: "门前点 E 叩两下；守卒回叩开门后跨过门槛，到桌前长按 E 交红布袋、铜腰牌与纸条",
    minX: 0,
    maxX: 720,
    height: 220,
    depth: TOWER_DEPTH,
    floors: [{ y: 0, x0: 0, x1: 720 }],
    solids: [
        { x: 180, w: 210, h: 200, y: 0, depth: TOWER_DEPTH, label: "塔身左 180–390" },
        { x: 440, w: 30, h: 120, y: 0, depth: TOWER_DEPTH, id: "tower_door", label: "塔门 440–470 · E 叩两下" },
        { x: 440, w: 6, h: 120, y: 0, depth: { min: 55, max: 95 }, label: "门框左柱" },
        { x: 464, w: 6, h: 120, y: 0, depth: { min: 55, max: 95 }, label: "门框右柱" },
        { x: 700, w: 20, h: 220, y: 0, depth: TOWER_DEPTH, label: "塔身右墙 700–720" },
        { x: 400, w: 90, h: 30, y: 110, depth: TOWER_DEPTH, label: "门楣 400–490" },
        TOWER_DESK,
        { x: 660, w: 40, h: 8, y: 120, decorative: true, label: "西窗 660–700" },
    ],
    zones: [
        { x0: 400, x1: 490, y: 0, h: 8, tint: 4, label: "门廊 400–490" },
        { x0: 490, x1: 700, y: 0, h: 8, tint: 3, label: "值夜室 490–700" },
    ],
    arch: { x0: 0, x1: 0, y: 0, h: 0, label: "" },
    stairs: [],
    cart: { startX: 0, endX: 0, baseY: 0, bodyW: 0, bodyH: 0, wheelR: 0, handleOffset: 0, clothSide: 1 },
    spawns: [{ x: 408, y: 0, h: 56, label: "小满 408 · 门廊里" }],
    marks: [
        { x: 445, y: 0, kind: 1, label: "门前 445" },
        { x: 520, y: 0, kind: 3, label: "门槛 520" },
        { x: 605, y: 0, kind: 3, label: "值夜桌 605" },
        { x: 680, y: 0, kind: 6, label: "西窗 680" },
    ],
    dims: [
        { x0: 400, x1: 490, text: "门 90" },
        { x0: 560, x1: 650, text: "桌 90" },
    ],
    story: { tower: { doorX: 445, knockTicks: 90 } },
};

const NO_CART: CartSpec = {
    startX: 0, endX: 0, baseY: 0, bodyW: 0, bodyH: 0, wheelR: 0, handleOffset: 0, clothSide: -1,
};


/**
 * C2 博物馆返场：一次「时间穿梭器」的虚构现代纪念厅。
 * 玩家单人（周戍）走完柜前、走廊、末厅、回柜边四步，每步一个输入边沿。
 */
export const MUSEUM_ROOM: RoomSpec = {
    key: "museum",
    name: "博物馆 · 西厅",
    caption: "虚构 · 现代纪念厅",
    originX: 0, minX: 0, maxX: 1400, height: 240,
    floors: [{ y: 0, x0: 0, x1: 1400 }],
    solids: [
        { x: 180, w: 80, h: 64, y: 0, label: "玻璃柜 180–260 · 高 64", decorative: true, id: "museum_case" },
        { x: 540, w: 60, h: 140, y: 0, label: "展墙 540–600 · 高 140", decorative: true },
        { x: 1180, w: 40, h: 160, y: 0, label: "末厅门柱 1180–1220 · 高 160", decorative: true },
        { x: 1300, w: 60, h: 8, y: 120, label: "西窗 1300–1360 · 高 8", decorative: true },
        { x: 1360, w: 40, h: 200, y: 0, label: "馆尾 1360–1400 · 高 200" },
    ],
    zones: [
        { x0: 160, x1: 300, y: 0, h: 16, tint: 1, label: "玻璃柜前" },
        { x0: 860, x1: 980, y: 0, h: 16, tint: 2, label: "走廊 · 孩子脚步" },
        { x0: 1210, x1: 1320, y: 0, h: 16, tint: 3, label: "末厅 · 西窗" },
    ],
    arch: { x0: 0, x1: 0, y: 0, h: 0, label: "" },
    stairs: [],
    cart: NO_CART,
    spawns: [{ x: 80, y: 0, h: 88, label: "周戍 80 · 展厅入口" }],
    marks: [
        { x: 200, y: 0, kind: 4, label: "玻璃柜 200" },
        { x: 900, y: 0, kind: 4, label: "走廊 900" },
        { x: 1250, y: 0, kind: 6, label: "末厅 1250" },
        { x: 1360, y: 0, kind: 0, label: "出口 1360" },
    ],
    dims: [
        { x0: 160, x1: 300, text: "柜 80" },
        { x0: 1180, x1: 1220, text: "门 40" },
    ],
    story: { museum: { cabinetX: 200, hallX: 900, lampX: 1250, exitX: 1360 } },
};

/**
 * 男主首场护送战：背着受伤的小满穿过城外巷路。
 * 巷底两名火器手与一名破障手压过来，玩家边观察边完成一次慢时连线换弹，走到巷尾脱身。
 */
export const ESCORT1_ROOM: RoomSpec = {
    key: "escort1",
    originX: 0,
    name: "城外巷路 · 第一段护送",
    caption: "背上的小满贴着肩；巷底两名火器手与一名破障手压过来，走到巷尾就算脱身",
    minX: 0,
    maxX: 1600,
    height: 220,
    depth: LANE_ROAD,
    floors: [{ y: 0, x0: 0, x1: 1600 }],
    solids: [
        { x: 0, w: 50, h: 150, y: 0, label: "巷口背影 0–50", depth: LANE_ROAD, art: "wall" },
        { x: 380, w: 96, h: 44, y: 0, label: "塌墙 380–476 · 高 44", lanes: ["lower", "middle"], art: "cover_stone", id: "e1_wall" },
        { x: 620, w: 24, h: 50, y: 0, label: "薄木护板 620 · 高 50", lanes: ["upper"], art: "cover_wood", id: "e1_wood", breakable: { hp: 2, kind: "thin_wood", wedgeable: true } },
        { x: 700, w: 40, h: 28, y: 0, label: "倒石 700 · 高 28", lanes: ["lower"], art: "cover_stone" },
        { x: 980, w: 160, h: 36, y: 0, label: "石台 980–1140 · 高 36（可跳）", lanes: ["lower"], art: "cover_wood" },
        { x: 1300, w: 40, h: 140, y: 0, label: "巷尾门柱 1300", lanes: ["lower", "upper"], art: "gate_post" },
        { x: 1560, w: 40, h: 180, y: 0, label: "巷尾断墙 1560–1600 · 高 180", depth: LANE_ROAD, art: "wall" },
    ],
    zones: [{ x0: 560, x1: 900, y: 0, h: 150, tint: 1, label: "交火 560–900" }],
    arch: { x0: 0, x1: 0, y: 0, h: 0, label: "" },
    stairs: [{ x0: 1140, x1: 1300, y0: 0, y1: 40, steps: 3, label: "石台斜走 1140–1300", lanes: ["lower", "middle"] }],
    cart: NO_CART,
    spawns: [
        { x: 820, y: 0, h: 84, depth: 32, label: "火器手 820 · 中档", kind: "gunner", drop: "ammo" },
        { x: 1020, y: 0, h: 84, depth: -28, label: "火器手 1020 · 浅档", kind: "gunner", drop: "ammo" },
        { x: 1120, y: 0, h: 84, depth: -28, label: "破障手 1120", kind: "breaker", drop: "wedge" },
    ],
    marks: [
        { x: 200, y: 0, kind: 3, label: "背负起点 200" },
        { x: 476, y: 0, kind: 3, label: "塌墙后 476" },
        { x: 900, y: 0, kind: 0, label: "交火尽头 900" },
        { x: 1500, y: 0, kind: 0, label: "安全出口 1500" },
    ],
    dims: [
        { x0: 380, x1: 476, text: "塌墙 96" },
        { x0: 980, x1: 1140, text: "石台 160" },
        { x0: 1300, x1: 1600, text: "巷尾 300" },
    ],
    campaign: { chapter: "O", act: 1, budget: 240, goal: "reach_exit", exitX: 1500, next: "escort2", checkpoint: 1, reloadPuzzle: true },
};


/**
 * 第二段粮棚：从第一段巷尾转进粮棚，高低两条通路各放材料。
 * 上层棚架两枚木纹筹，地面一枚木纹筹与一枚铃纹筹——走齐两条通路才能凑够两种配方。
 */
export const ESCORT2_ROOM: RoomSpec = {
    key: "escort2",
    originX: 0,
    name: "粮棚 · 第二段取材",
    caption: "棚架与地面沿途收集：木纹筹两枚、铃纹筹一枚，够在工台二选一",
    minX: 0,
    maxX: 1500,
    height: 220,
    depth: LANE_ROAD,
    floors: [{ y: 0, x0: 0, x1: 1500 }],
    solids: [
        { x: 0, w: 50, h: 160, y: 0, label: "棚口背影 0–50", depth: LANE_ROAD, art: "wall" },
        { x: 300, w: 24, h: 64, y: 0, label: "棚架柱 300", lanes: ["lower"], art: "cover_wood" },
        { x: 300, w: 600, h: 8, y: 64, label: "棚架梁 300–900 · 高 64", depth: { min: -44, max: -20 }, passable: true, art: "cover_wood" },
        { x: 640, w: 60, h: 32, y: 0, label: "倒粮袋 640 · 高 32", lanes: ["lower"], art: "grain_sack", id: "e2_grain_sacks" },
        { x: 980, w: 140, h: 48, y: 0, label: "粮台 980–1120 · 高 48", lanes: ["lower", "middle"], art: "cover_wood" },
        { x: 1460, w: 40, h: 180, y: 0, label: "棚尾断墙 1460–1500 · 高 180", depth: LANE_ROAD, art: "wall" },
    ],
    zones: [{ x0: 520, x1: 900, y: 0, h: 150, tint: 1, label: "取材 520–900" }],
    arch: { x0: 0, x1: 0, y: 0, h: 0, label: "" },
    stairs: [{ x0: 780, x1: 900, y0: 0, y1: 64, steps: 3, label: "棚架斜梯 780–900", lanes: ["lower", "middle"] }],
    cart: NO_CART,
    spawns: [
        { x: 700, y: 0, h: 84, depth: 32, label: "火器手 700 · 中档", kind: "gunner", drop: "ammo" },
        { x: 1080, y: 0, h: 84, depth: -28, label: "火器手 1080 · 浅档", kind: "gunner", drop: "ammo" },
        { x: 1200, y: 0, h: 84, depth: 24, label: "破障手 1200", kind: "breaker", drop: "wedge" },
    ],
    marks: [
        { x: 200, y: 0, kind: 3, label: "进棚 200" },
        { x: 476, y: 0, kind: 3, label: "棚架下 476" },
        { x: 900, y: 0, kind: 0, label: "棚架尽头 900" },
        { x: 1400, y: 0, kind: 0, label: "粮棚出口 1400" },
    ],
    dims: [
        { x0: 300, x1: 900, text: "棚架 600" },
        { x0: 980, x1: 1120, text: "粮台 140" },
    ],
    pickups: [
        { id: "e2_wood_a", kind: "wood", x: 380, y: 0, label: "木纹筹 · 棚下" },
        { id: "e2_bell", kind: "bell", x: 560, y: 0, label: "铃纹筹 · 粮袋后" },
        { id: "e2_wood_b", kind: "wood", x: 820, y: 0, label: "木纹筹 · 棚架后" },
    ],
    campaign: { chapter: "O", act: 2, budget: 240, goal: "reach_exit", exitX: 1400, next: "escort3", checkpoint: 1, reloadPuzzle: true },
};

/**
 * 第三段安全工台：放下小满，看材料与两张配方，改制、装备、离站再背起。
 * 工台前的薄掩体与两个靶位用于当场试射：灯纹穿掩体、铃纹同时惊起两个声源。
 */
export const ESCORT3_ROOM: RoomSpec = {
    key: "escort3",
    originX: 0,
    name: "山腰工台 · 第三段改制",
    caption: "放下小满 → 工台按 E 看配方 → 选一件改制装备 → 试射一枪 → 离站重新背起",
    minX: 0,
    maxX: 1200,
    height: 220,
    depth: LANE_ROAD,
    floors: [{ y: 0, x0: 0, x1: 1200 }],
    solids: [
        { x: 0, w: 50, h: 160, y: 0, label: "工台口背影 0–50", depth: LANE_ROAD, art: "wall" },
        { x: 560, w: 120, h: 44, y: 0, label: "工台 560–680 · 高 44", lanes: ["middle", "upper"], art: "cover_wood", id: "e3_bench" },
        { x: 720, w: 48, h: 52, y: 0, label: "试射薄掩体 720–768 · 高 52", lanes: ["lower", "middle"], art: "cover_stone", id: "e3_cover" },
        { x: 1050, w: 40, h: 140, y: 0, label: "出站门柱 1050", lanes: ["lower", "upper"], art: "gate_post" },
        { x: 1170, w: 30, h: 180, y: 0, label: "出站断墙 1170–1200 · 高 180", depth: LANE_ROAD, art: "wall" },
    ],
    zones: [{ x0: 560, x1: 960, y: 0, h: 120, tint: 3, label: "工台安全区 560–960" }],
    arch: { x0: 0, x1: 0, y: 0, h: 0, label: "" },
    stairs: [],
    cart: NO_CART,
    spawns: [
        { x: 820, y: 0, h: 84, depth: 16, label: "试射靶一 820", kind: "target" },
        { x: 940, y: 0, h: 84, depth: -16, label: "试射靶二 940", kind: "target" },
    ],
    marks: [
        { x: 300, y: 0, kind: 0, label: "制前检查点 300" },
        { x: 640, y: 0, kind: 3, label: "工台 640" },
        { x: 960, y: 0, kind: 0, label: "制后检查点 960" },
        { x: 1150, y: 0, kind: 0, label: "出站 1150" },
    ],
    dims: [
        { x0: 560, x1: 680, text: "工台 120" },
        { x0: 720, x1: 768, text: "掩体 48" },
    ],
    campaign: { chapter: "O", act: 3, budget: 240, goal: "reach_exit", exitX: 1125, next: "escort4", checkpoint: 1, reloadPuzzle: true },
};

/**
 * 第四段山道：边走边换弹的窄道，塌方与追兵逼玩家在换弹与脱身之间选。
 */
export const ESCORT4_ROOM: RoomSpec = {
    key: "escort4",
    originX: 0,
    name: "山道 · 第四段脱身",
    caption: "窄道上两个火器手与一个破障手；换弹时世界会慢下来，也可以滚身脱出",
    minX: 0,
    maxX: 1400,
    height: 240,
    depth: LANE_ROAD,
    floors: [{ y: 0, x0: 0, x1: 1400 }],
    solids: [
        { x: 0, w: 50, h: 170, y: 0, label: "山道口 0–50", depth: LANE_ROAD, art: "wall" },
        { x: 380, w: 80, h: 40, y: 0, label: "塌方 380–460 · 高 40", lanes: ["lower", "middle"], art: "cover_stone", id: "e4_fall" },
        { x: 680, w: 24, h: 50, y: 0, label: "薄木护板 680 · 高 50", lanes: ["upper"], art: "cover_wood", id: "e4_wood", breakable: { hp: 2, kind: "thin_wood", wedgeable: true } },
        { x: 900, w: 60, h: 36, y: 0, label: "断口 900–960 · 高 36（可跳）", lanes: ["lower", "middle"], art: "cover_stone" },
        { x: 1120, w: 40, h: 32, y: 0, label: "倒石 1120 · 高 32", lanes: ["lower"], art: "cover_stone" },
        { x: 1350, w: 50, h: 200, y: 0, label: "山道尾壁 1350–1400 · 高 200", depth: LANE_ROAD, art: "wall" },
    ],
    zones: [{ x0: 500, x1: 900, y: 0, h: 160, tint: 2, label: "窄道 500–900" }],
    arch: { x0: 0, x1: 0, y: 0, h: 0, label: "" },
    stairs: [],
    cart: NO_CART,
    spawns: [
        { x: 620, y: 0, h: 84, depth: 32, label: "火器手 620 · 中档", kind: "gunner", drop: "ammo" },
        { x: 840, y: 0, h: 84, depth: -28, label: "火器手 840 · 浅档", kind: "gunner", drop: "ammo" },
        { x: 1060, y: 0, h: 84, depth: 24, label: "破障手 1060", kind: "breaker", drop: "wedge" },
    ],
    marks: [
        { x: 200, y: 0, kind: 3, label: "进山道 200" },
        { x: 476, y: 0, kind: 3, label: "塌方后 476" },
        { x: 960, y: 0, kind: 0, label: "断口 960" },
        { x: 1300, y: 0, kind: 0, label: "山道出口 1300" },
    ],
    dims: [
        { x0: 380, x1: 460, text: "塌方 80" },
        { x0: 900, x1: 960, text: "断口 60" },
    ],
    campaign: { chapter: "O", act: 4, budget: 240, goal: "reach_exit", exitX: 1300, next: "escort5", checkpoint: 1, reloadPuzzle: true },
};

/**
 * 第五段山道：带着自己改制的武器走到塔门；出口直接接北塔。
 */
export const ESCORT5_ROOM: RoomSpec = {
    key: "escort5",
    originX: 0,
    name: "塔前山道 · 第五段",
    caption: "最后一段：带自己的武器走到塔门，走到 1320 就进北塔",
    minX: 0,
    maxX: 1400,
    height: 240,
    depth: LANE_ROAD,
    floors: [{ y: 0, x0: 0, x1: 1400 }],
    solids: [
        { x: 0, w: 50, h: 170, y: 0, label: "山道口 0–50", depth: LANE_ROAD, art: "wall" },
        { x: 320, w: 96, h: 44, y: 0, label: "石阶塌墙 320–416 · 高 44", lanes: ["lower", "middle"], art: "cover_stone", id: "e5_wall" },
        { x: 700, w: 160, h: 36, y: 0, label: "石台 700–860 · 高 36（可跳）", lanes: ["lower"], art: "cover_wood" },
        { x: 1050, w: 40, h: 140, y: 0, label: "塔前门柱 1050", lanes: ["lower", "upper"], art: "gate_post" },
        { x: 1370, w: 30, h: 200, y: 0, label: "塔前壁 1370–1400 · 高 200", depth: LANE_ROAD, art: "wall" },
    ],
    zones: [{ x0: 600, x1: 960, y: 0, h: 160, tint: 4, label: "塔前 600–960" }],
    arch: { x0: 0, x1: 0, y: 0, h: 0, label: "" },
    stairs: [{ x0: 860, x1: 980, y0: 0, y1: 40, steps: 3, label: "石台斜走 860–980", lanes: ["lower", "middle"] }],
    cart: NO_CART,
    spawns: [
        { x: 560, y: 0, h: 84, depth: 32, label: "火器手 560 · 中档", kind: "gunner", drop: "ammo" },
        { x: 780, y: 0, h: 84, depth: -28, label: "火器手 780 · 浅档", kind: "gunner", drop: "ammo" },
        { x: 980, y: 0, h: 84, depth: 24, label: "持盾手 980", kind: "shield", drop: "shield" },
    ],
    marks: [
        { x: 200, y: 0, kind: 3, label: "进塔前 200" },
        { x: 476, y: 0, kind: 3, label: "塌墙后 476" },
        { x: 960, y: 0, kind: 0, label: "塔前 960" },
        { x: 1320, y: 0, kind: 0, label: "塔门 1320" },
    ],
    dims: [
        { x0: 320, x1: 416, text: "塌墙 96" },
        { x0: 700, x1: 860, text: "石台 160" },
    ],
    campaign: { chapter: "O", act: 5, budget: 240, goal: "reach_exit", exitX: 1320, next: "tower", checkpoint: 1, reloadPuzzle: true },
};

/**
 * 男主线五段护送（escort1 / escort2 / escort4 / escort5）的种子驱动遭遇变体池：
 * - 变体 0 与房间默认 spawns 完全一致（兼容基准回放与调试夹具）；
 * - 变体 1 / 变体 2 在正式与章节男主线按 (seed, attempt, roomKey) 确定性切换敌兵编组与掉落，
 *   让每轮护送与倒地重开具备真正的局内战术变化。
 */
export const ESCORT_VARIANTS: Record<string, readonly (readonly SpawnSpec[])[]> = {
    escort1: [
        ESCORT1_ROOM.spawns,
        [
            { x: 760, y: 0, h: 84, depth: 28, label: "火器手 760 · 上档", kind: "gunner", drop: "ammo" },
            { x: 940, y: 0, h: 84, depth: 0, label: "破障手 940 · 中档", kind: "breaker", drop: "wedge" },
            { x: 1140, y: 0, h: 84, depth: -24, label: "火器手 1140 · 浅档", kind: "gunner", drop: "ammo" },
            { x: 1260, y: 0, h: 84, depth: 24, label: "破障手 1260 · 上档", kind: "breaker", drop: "wedge" },
        ],
        [
            { x: 800, y: 0, h: 84, depth: 0, label: "持盾手 800 · 中档", kind: "shield", drop: "shield" },
            { x: 1020, y: 0, h: 84, depth: 32, label: "火器手 1020 · 上档", kind: "gunner", drop: "ammo" },
            { x: 1180, y: 0, h: 84, depth: -28, label: "火器手 1180 · 浅档", kind: "gunner", drop: "ammo" },
        ],
    ],
    escort2: [
        ESCORT2_ROOM.spawns,
        [
            { x: 680, y: 0, h: 84, depth: -24, label: "破障手 680 · 浅档", kind: "breaker", drop: "wedge" },
            { x: 920, y: 0, h: 84, depth: 32, label: "火器手 920 · 上档", kind: "gunner", drop: "ammo" },
            { x: 1140, y: 0, h: 84, depth: 20, label: "破障手 1140 · 上档", kind: "breaker", drop: "wedge" },
            { x: 1260, y: 0, h: 84, depth: -20, label: "火器手 1260 · 浅档", kind: "gunner", drop: "ammo" },
        ],
        [
            { x: 640, y: 0, h: 84, depth: 32, label: "火器手 640 · 上档", kind: "gunner", drop: "ammo" },
            { x: 880, y: 0, h: 84, depth: 0, label: "持盾手 880 · 中档", kind: "shield", drop: "shield" },
            { x: 1140, y: 0, h: 84, depth: -28, label: "火器手 1140 · 浅档", kind: "gunner", drop: "ammo" },
        ],
    ],
    escort4: [
        ESCORT4_ROOM.spawns,
        [
            { x: 580, y: 0, h: 84, depth: -24, label: "火器手 580 · 浅档", kind: "gunner", drop: "ammo" },
            { x: 780, y: 0, h: 84, depth: 16, label: "破障手 780 · 中档", kind: "breaker", drop: "wedge" },
            { x: 980, y: 0, h: 84, depth: -16, label: "持盾手 980 · 浅档", kind: "shield", drop: "shield" },
            { x: 1140, y: 0, h: 84, depth: 28, label: "火器手 1140 · 上档", kind: "gunner", drop: "ammo" },
        ],
        [
            { x: 640, y: 0, h: 84, depth: 16, label: "持盾手 640 · 中档", kind: "shield", drop: "shield" },
            { x: 820, y: 0, h: 84, depth: -28, label: "火器手 820 · 浅档", kind: "gunner", drop: "ammo" },
            { x: 1020, y: 0, h: 84, depth: 0, label: "破障手 1020 · 中档", kind: "breaker", drop: "wedge" },
            { x: 1180, y: 0, h: 84, depth: 28, label: "火器手 1180 · 上档", kind: "gunner", drop: "ammo" },
        ],
    ],
    escort5: [
        ESCORT5_ROOM.spawns,
        [
            { x: 520, y: 0, h: 84, depth: -24, label: "火器手 520 · 浅档", kind: "gunner", drop: "ammo" },
            { x: 740, y: 0, h: 84, depth: 16, label: "持盾手 740 · 中档", kind: "shield", drop: "shield" },
            { x: 920, y: 0, h: 84, depth: -20, label: "破障手 920 · 浅档", kind: "breaker", drop: "wedge" },
            { x: 1100, y: 0, h: 84, depth: 28, label: "火器手 1100 · 上档", kind: "gunner", drop: "ammo" },
        ],
        [
            { x: 580, y: 0, h: 84, depth: 0, label: "持盾手 580 · 中档", kind: "shield", drop: "shield" },
            { x: 760, y: 0, h: 84, depth: 32, label: "火器手 760 · 上档", kind: "gunner", drop: "ammo" },
            { x: 940, y: 0, h: 84, depth: -28, label: "火器手 940 · 浅档", kind: "gunner", drop: "ammo" },
            { x: 1100, y: 0, h: 84, depth: 16, label: "持盾手 1100 · 中档", kind: "shield", drop: "shield" },
        ],
    ],
};

/**
 * S1 十字街：同一个街口先教单方向火器，再让破障手从街角压近。
 * 外檐线与布行线都从这里的出口分叉；井背是退回点，窗台是可选的翻窗捷径。
 */
export const S1_CROSSROAD: RoomSpec = {
    key: "s1-crossroad",
    name: "S1 · 十字街",
    caption: "井背 → 摊后窄道 → 观察转角 → 街角压近者。薄木挡与窗台分别通向 S2 的两条线。",
    originX: 0,
    minX: 0,
    maxX: 1600,
    height: 220,
    depth: LANE_ROAD,
    floors: [{ y: 0, x0: 0, x1: 1600 }],
    solids: [
        { x: 180, w: 88, h: 56, y: 0, label: "井背 180–268 · 高 56", lanes: ["lower"], art: "cover_stone", id: "s1_well" },
        { x: 360, w: 160, h: 44, y: 0, label: "摊后柜台 360–520 · 高 44", lanes: ["lower", "middle"], art: "cover_wood" },
        { x: 620, w: 44, h: 24, y: 0, label: "观察转角石基 620–664 · 高 24", lanes: ["lower"], art: "cover_stone" },
        { x: 1130, w: 20, h: 120, y: 0, label: "窗柱左", lanes: ["upper"], art: "wall" },
        { x: 1150, w: 80, h: 44, y: 0, label: "窗台 1150–1230 · 高 44", lanes: ["upper"], art: "cover_wood" },
        { x: 1230, w: 20, h: 120, y: 0, label: "窗柱右", lanes: ["upper"], art: "wall" },
        { x: 1460, w: 40, h: 140, y: 0, label: "街尾门柱", lanes: ["lower", "upper"], art: "gate_post" },
    ],
    zones: [{ x0: 700, x1: 960, y: 0, h: 150, tint: 1, label: "街角交火 700–960" }],
    arch: { x0: 0, x1: 0, y: 0, h: 0, label: "" },
    stairs: [{ x0: 900, x1: 1040, y0: 0, y1: 40, steps: 4, label: "石基斜走 900–1040 · 高 40", lanes: ["lower", "middle"] }],
    cart: NO_CART,
    spawns: [
        { x: 760, y: 0, h: 84, depth: 32, label: "单方向火器手 760", kind: "gunner", drop: "ammo" },
        { x: 880, y: 0, h: 84, label: "街角压近者 880", kind: "breaker", drop: "wedge" },
    ],
    marks: [
        { x: 220, y: 0, kind: 1, label: "井背安全点 220" },
        { x: 640, y: 0, kind: 0, label: "观察转角 640" },
        { x: 1190, y: 0, kind: 0, label: "窗台捷径 1190" },
        { x: 1500, y: 0, kind: 0, label: "出口 1500" },
    ],
    dims: [
        { x0: 180, x1: 268, text: "井 88" },
        { x0: 360, x1: 520, text: "柜台 160" },
        { x0: 900, x1: 1040, text: "石基 140" },
    ],
    companion: { waitX: 220, waitDepth: -32, joinX: 900 },
    campaign: { chapter: "S", act: 1, budget: 210, goal: "reach_exit", next: "s2-drygoods", exitX: 1500, checkpoint: 1 },
};

/**
 * S2 布行与外檐：近檐柱下短跨、可碎摊挡与转角装卸面是一条线；
 * 从染布架侧面进布行、绕柜到窗板背后放板、后仓折回是另一条线。两条线同通牌楼。
 */
export const S2_DRYGOODS: RoomSpec = {
    key: "s2-drygoods",
    name: "S2 · 布行与外檐",
    caption: "近檐：檐柱短跨、薄木摊挡、装卸面。远帘：染布架入内、绕柜、放窗板、后仓折回。两路同通牌楼。",
    originX: 1600,
    minX: 0,
    maxX: 1800,
    height: 230,
    depth: LANE_ROAD,
    floors: [{ y: 0, x0: 0, x1: 1800 }],
    pickups: [
        { id: "s2_scrap_1", kind: "scrap", x: 520, y: 0, depth: 0, label: "废木料 · 薄木摊挡脚下" },
        { id: "s2_scrap_2", kind: "scrap", x: 760, y: 0, depth: 0, label: "废木料 · 装卸面旁" },
    ],
    solids: [
        { x: 100, w: 24, h: 130, y: 0, label: "檐柱 100", lanes: ["middle"], art: "cover_wood" },
        { x: 240, w: 24, h: 130, y: 0, label: "檐柱 240", lanes: ["middle"], art: "cover_wood" },
        {
            x: 460, w: 100, h: 48, y: 0, label: "薄木摊挡 460–560 · 高 48", lanes: ["middle", "upper"],
            art: "thin_wood", id: "s2_wood", breakable: { kind: "thin_wood", hp: 2, wedgeHp: 1 },
        },
        { x: 560, w: 36, h: 130, y: 0, label: "永久石柱 560–596", lanes: ["upper"], art: "cover_stone" },
        { x: 700, w: 120, h: 32, y: 0, label: "转角装卸面 700–820 · 高 32", lanes: ["middle"], art: "cover_stone" },
        { x: 340, w: 120, h: 44, y: 0, label: "布行柜台 340–460 · 高 44", lanes: ["upper"], art: "cover_wood" },
        {
            x: 600, w: 80, h: 72, y: 0, label: "窗板背后 600–680", lanes: ["upper"],
            art: "board", id: "s2_board", interact: { kind: "open_board", reach: 46 },
        },
        {
            x: 600, w: 80, h: 40, y: 0, label: "放下的窗板 600–680", lanes: ["lower"],
            art: "board", id: "s2_board_cover", soft: true, hidden: true,
        },
        { x: 1560, w: 30, h: 150, y: 0, label: "牌楼左柱", lanes: ["lower", "upper"], art: "gate_post" },
        { x: 1700, w: 30, h: 150, y: 0, label: "牌楼右柱", lanes: ["lower", "upper"], art: "gate_post" },
    ],
    zones: [{ x0: 640, x1: 1300, y: 0, h: 150, tint: 1, label: "转角装卸面交火 700–1200" }],
    arch: { x0: 0, x1: 0, y: 0, h: 0, label: "" },
    stairs: [],
    cart: NO_CART,
    spawns: [
        { x: 940, y: 0, h: 84, depth: 0, label: "持盾手 940", kind: "shield", shieldHp: 2, drop: "shield" },
        { x: 1060, y: 0, h: 84, depth: 32, label: "远侧火器手 1060", kind: "gunner", drop: "ammo" },
        { x: 1140, y: 0, h: 84, depth: 0, label: "破障手 1140", kind: "breaker", drop: "wedge" },
    ],
    marks: [
        { x: 640, y: 0, kind: 1, label: "窗板后等待位 640" },
        { x: 900, y: 0, kind: 0, label: "后仓汇合口 900" },
        { x: 1740, y: 0, kind: 0, label: "牌楼出口 1740" },
    ],
    dims: [
        { x0: 100, x1: 124, text: "檐柱 24" },
        { x0: 460, x1: 560, text: "摊挡 100" },
        { x0: 700, x1: 820, text: "装卸面 120" },
    ],
    companion: { waitX: 640, waitDepth: 32, joinX: 900, followAfter: "open_board" },
    campaign: { chapter: "S", act: 2, budget: 390, goal: "reach_exit", next: "s3-archway", exitX: 1740, checkpoint: 2 },
};

/**
 * S3 牌楼后巷：外檐线从低处进、布行线从高处进，两条入口在墙脚汇合。
 * 装卸坡可先上去看同一堆粮袋的敌位，再退半层接小满；也可以沿墙脚直接绕。
 */
export const S3_ARCHWAY: RoomSpec = {
    key: "s3-archway",
    name: "S3 · 牌楼后巷",
    caption: "两高度入口看同一粮袋。登装卸坡看敌位再退半层接人，或沿墙脚绕走；候检门前两人停。",
    originX: 3400,
    minX: 0,
    maxX: 1400,
    height: 230,
    depth: LANE_ROAD,
    floors: [{ y: 0, x0: 0, x1: 1400 }],
    solids: [
        { x: 0, w: 180, h: 32, y: 0, label: "高处进口台 0–180 · 高 32", lanes: ["upper"], art: "cover_stone" },
        { x: 380, w: 140, h: 64, y: 0, label: "装卸石台 380–520 · 高 64", lanes: ["upper"], art: "cover_stone" },
        { x: 560, w: 160, h: 48, y: 0, label: "粮袋堆 560–720 · 高 48", lanes: ["lower", "middle"], art: "grain_sack" },
        { x: 1260, w: 30, h: 140, y: 0, label: "候检门左柱", lanes: ["lower", "upper"], art: "gate_post" },
        { x: 1330, w: 30, h: 140, y: 0, label: "候检门右柱", lanes: ["lower", "upper"], art: "gate_post" },
    ],
    zones: [{ x0: 780, x1: 1060, y: 0, h: 150, tint: 1, label: "后巷交火 780–1060" }],
    arch: { x0: 0, x1: 0, y: 0, h: 0, label: "" },
    stairs: [
        { x0: 140, x1: 200, y0: 0, y1: 32, steps: 3, label: "进口台阶", lanes: ["upper"] },
        { x0: 260, x1: 380, y0: 0, y1: 64, steps: 4, label: "装卸坡 260–380 · 高 64", lanes: ["upper"] },
    ],
    cart: NO_CART,
    spawns: [
        { x: 860, y: 0, h: 84, depth: 32, label: "高处火器手 860", kind: "gunner", drop: "ammo" },
        { x: 980, y: 0, h: 84, depth: 0, label: "墙脚火器手 980", kind: "gunner", drop: "ammo" },
    ],
    marks: [
        { x: 440, y: 0, kind: 0, label: "装卸坡观察位 440" },
        { x: 620, y: 0, kind: 1, label: "粮袋后安全点 620" },
        { x: 1300, y: 0, kind: 0, label: "候检门前 1300" },
    ],
    dims: [{ x0: 260, x1: 380, text: "装卸坡 120" }, { x0: 560, x1: 720, text: "粮袋 160" }],
    companion: { waitX: 620, waitDepth: 0, joinX: 1240 },
    campaign: { chapter: "S", act: 3, budget: 180, goal: "reach_exit", next: "c1-yard", exitX: 1320, checkpoint: 3 },
};

/**
 * C1 候检院：侧门横闩在门背，粮棚可见但被队栏、查验台与棚柱交错挡住。
 * 绕缺口进栏，截断压近者或穿查验台后到棚口；正面看门，转到背面才抬得动闩。
 */
export const C1_YARD: RoomSpec = {
    key: "c1-yard",
    name: "C1 · 候检院",
    caption: "队栏与查验台把粮棚切成几段。绕缺口进栏，压近者会截断通路；侧门横闩要转到门背才抬得动。",
    originX: 4800,
    minX: 0,
    maxX: 1900,
    height: 240,
    depth: LANE_ROAD,
    floors: [{ y: 0, x0: 0, x1: 1900 }],
    solids: [
        { x: 280, w: 340, h: 28, y: 0, label: "候检队栏 280–620 · 高 28", lanes: ["lower", "middle"], art: "fence" },
        { x: 820, w: 180, h: 44, y: 0, label: "查验台 820–1000 · 高 44", lanes: ["lower", "middle"], art: "cover_wood" },
        { x: 1100, w: 40, h: 150, y: 0, label: "棚柱 1100–1140", lanes: ["lower", "middle"], art: "cover_wood" },
        { x: 1240, w: 40, h: 150, y: 0, label: "棚柱 1240–1280", lanes: ["lower", "middle"], art: "cover_wood" },
        { x: 1600, w: 160, h: 48, y: 0, label: "粮棚袋堆 1600–1760 · 高 48", lanes: ["lower", "middle"], art: "grain_sack" },
        { x: 1780, w: 50, h: 150, y: 0, label: "侧门 1780–1830", depth: LANE_ROAD, art: "wall", id: "c1_door" },
        {
            x: 1755, w: 30, h: 24, y: 40, label: "侧门横闩（门框上侧）", lanes: ["upper"],
            art: "latch", id: "c1_latch", interact: { kind: "raise_latch", reach: 56 },
        },
    ],
    zones: [{ x0: 760, x1: 1080, y: 0, h: 150, tint: 1, label: "查验台截断 820–1000" }],
    arch: { x0: 0, x1: 0, y: 0, h: 0, label: "" },
    stairs: [],
    cart: NO_CART,
    spawns: [
        { x: 900, y: 0, h: 84, depth: 0, label: "截断压近者 900", kind: "breaker", drop: "wedge" },
        { x: 1200, y: 0, h: 84, depth: 32, label: "棚柱后火器手 1200", kind: "gunner", drop: "ammo" },
    ],
    marks: [
        { x: 1000, y: 0, kind: 1, label: "查验台后等待位 1000" },
        { x: 1700, y: 0, kind: 0, label: "侧门正面 1700" },
        { x: 1860, y: 0, kind: 0, label: "门背出口 1860" },
    ],
    dims: [{ x0: 820, x1: 1000, text: "查验台 180" }, { x0: 1780, x1: 1830, text: "侧门 50" }],
    companion: { waitX: 1000, waitDepth: 0, joinX: 1700, followAfter: "raise_latch" },
    campaign: { chapter: "C", act: 1, budget: 270, goal: "raise_latch", next: "c2-granary", exitX: 1860, checkpoint: 4 },
};

/**
 * C2 军粮棚：粮袋安全区居中，远柱木帘与近侧车轨分列。
 * 有残盾可以在暴露轨段架起来挡一发；空手路线先绕上远柱放帘，再回来握车柄。
 */
export const C2_GRANARY: RoomSpec = {
    key: "c2-granary",
    name: "C2 · 军粮棚",
    caption: "空筐围挡、暴露轨段与远柱木帘。先绕上远柱放帘，或架残盾，再握车柄把车推入轮窝并抬连杆闩。",
    originX: 6700,
    minX: 0,
    maxX: 1800,
    height: 240,
    depth: LANE_ROAD,
    floors: [{ y: 0, x0: 0, x1: 1800 }],
    solids: [
        {
            x: 900, w: 76, h: 44, y: 0, label: "空筐围挡 900–976 · 高 44", lanes: ["lower", "middle"],
            art: "basket_wall", id: "c2_basket", breakable: { kind: "basket_wall", hp: 2, wedgeable: false },
        },
        { x: 600, w: 300, h: 48, y: 0, label: "粮袋安全区 600–900 · 高 48", lanes: ["lower", "middle"], art: "grain_sack" },
        { x: 980, w: 40, h: 24, y: 0, label: "棚口下轨台 980–1020 · 高 24", lanes: ["lower", "middle"], art: "cover_stone" },
        {
            x: 1200, w: 40, h: 150, y: 0, label: "远柱 1200–1240 · 高 150", lanes: ["upper"],
            art: "cover_wood", id: "c2_post", interact: { kind: "lower_curtain", reach: 46 },
        },
        {
            x: 1240, w: 120, h: 120, y: 24, label: "木帘落点 1240–1360", lanes: ["lower", "middle"],
            art: "curtain", soft: true, id: "c2_curtain", hidden: true,
        },
        {
            x: 1560, w: 30, h: 24, y: 40, label: "连杆抬闩 1560–1590", lanes: ["middle"],
            art: "latch", id: "c2_latch", interact: { kind: "raise_latch", reach: 50 },
        },
        { x: 1720, w: 30, h: 150, y: 0, label: "棚尾门柱", lanes: ["lower", "upper"], art: "gate_post" },
    ],
    zones: [{ x0: 1000, x1: 1200, y: 0, h: 150, tint: 1, label: "暴露轨段 1000–1200" }],
    arch: { x0: 0, x1: 0, y: 0, h: 0, label: "" },
    stairs: [],
    cart: {
        startX: 1150, endX: 1500, baseY: 0, depth: 0, bodyW: 48, bodyH: 26, wheelR: 12, handleOffset: -50, clothSide: -1,
    },
    spawns: [
        { x: 1580, y: 0, h: 84, depth: 0, label: "棚尾火器手 1580", kind: "gunner", drop: "ammo" },
        { x: 1340, y: 0, h: 84, depth: 32, label: "远侧持盾手 1340", kind: "shield", shieldHp: 2, drop: "shield" },
    ],
    marks: [
        { x: 760, y: 0, kind: 1, label: "袋堆后等待位 760" },
        { x: 1100, y: 0, kind: 0, label: "车柄 1100" },
        { x: 1500, y: 0, kind: 0, label: "轮窝 1500" },
        { x: 1700, y: 0, kind: 0, label: "棚尾出口 1700" },
    ],
    dims: [{ x0: 1150, x1: 1500, text: "推车 350" }, { x0: 1240, x1: 1360, text: "木帘 120" }],
    companion: { waitX: 760, waitDepth: LANE_DEPTH.upper, joinX: 1700, groundBypass: { x0: 600, x1: 1020 } },
    campaign: { chapter: "C", act: 2, budget: 360, goal: "dock_cart", exitX: 1700, checkpoint: 5 },
};

export const CAMPAIGN_ROOMS: RoomSpec[] = [
    S1_CROSSROAD,
    S2_DRYGOODS,
    S3_ARCHWAY,
    C1_YARD,
    C2_GRANARY,
];

/**
 * 第一幕无缝古城（city_night，0..7200）：
 * 将原 7 个零碎黑屏房（周家后屋 → 后院 → 城西集市与布行 → 石牌楼 → 候检院 → 军粮棚 → 北城门）
 * 合并为一张 1:1 真实建筑比例的连续夜城地图，零黑屏切房，进出屋舍平滑掀盖推拉镜头。
 */
export const CITY_NIGHT_ROOM: RoomSpec = {
    key: "city_night",
    originX: 0,
    name: "第一幕 · 宁村夜城",
    caption: "周家后屋 → 城西集市布行 → 石牌楼与候检院 → 军粮棚推车 → 北城门死守突围（无缝一镜到底）",
    minX: 0,
    maxX: 7060,
    height: 240,
    depth: LANE_ROAD,
    floors: [{ y: 0, x0: 0, x1: 7060 }],
    solids: [
        // ── Zone 0: 周家后屋（0..640）与后院（640..940）──
        { x: 152, w: 98, h: 32, y: 0, label: "倒柜 152–250 · 高 32", lanes: ["lower", "middle"], art: "cover_wood" },
        { x: 56, w: 44, h: 18, y: 0, label: "侧灶 56–100 · 高 18", decorative: true, art: "stove_hearth" },
        { x: 396, w: 34, h: 12, y: 0, label: "井沿 396–430 · 高 12", decorative: true, art: "well" },

        // ── Zone 1: 城西集市与布行（940..2740）──
        { x: 1180, w: 72, h: 42, y: 0, label: "集市竹筐摊 1180–1252", lanes: ["lower", "middle"], art: "basket_wall", id: "cn_basket_1", breakable: { kind: "basket_wall", hp: 2, wedgeable: false } },
        { x: 1360, w: 92, h: 44, y: 0, label: "货摊木柜 1360–1452", lanes: ["middle", "upper"], art: "cover_wood" },
        { x: 1690, w: 100, h: 44, y: 0, label: "布行长柜台 1690–1790", lanes: ["lower", "middle"], art: "cover_wood" },
        {
            x: 1890, w: 36, h: 120, y: 0, label: "布行窗板索 1890–1926", lanes: ["upper"],
            art: "cover_wood", id: "s2_board", interact: { kind: "open_board", reach: 52 },
        },
        {
            x: 1930, w: 88, h: 48, y: 0, label: "布行落窗板 1930–2018", lanes: ["lower", "middle"],
            art: "board", id: "s2_board_cover", hidden: true,
        },
        { x: 2080, w: 78, h: 42, y: 0, label: "染坊石墩 2080–2158", lanes: ["middle", "upper"], art: "cover_stone" },
        { x: 2420, w: 58, h: 36, y: 0, label: "街尾石槽 2420–2478", lanes: ["lower"], art: "cover_stone" },

        // ── Zone 2A: 石牌楼与候检院（2740..3880）──
        { x: 2880, w: 36, h: 136, y: 0, label: "牌楼左石柱", lanes: ["lower", "upper"], art: "gate_post" },
        { x: 3160, w: 68, h: 40, y: 0, label: "候检木栅 3160–3228", lanes: ["lower", "middle"], art: "fence" },
        { x: 3420, w: 96, h: 44, y: 0, label: "候检查验台 3420–3516", lanes: ["middle", "upper"], art: "cover_wood" },
        {
            x: 3730, w: 32, h: 30, y: 36, label: "粮棚侧门横闩 3730–3762", lanes: ["middle"],
            art: "latch", id: "c1_latch", interact: { kind: "raise_latch", reach: 56 },
        },
        {
            x: 3826, w: 28, h: 146, y: 0, label: "粮棚侧木门 3826–3854", depth: LANE_ROAD,
            art: "wall", id: "c1_door",
        },

        // ── Zone 2B: 军粮棚室内与红布板车（3880..5340）──
        { x: 4080, w: 112, h: 48, y: 0, label: "粮袋掩体堆 4080–4192", lanes: ["lower", "middle"], art: "grain_sack" },
        { x: 4380, w: 92, h: 46, y: 0, label: "高垛米袋 4380–4472", lanes: ["upper"], art: "grain_sack" },
        {
            x: 4720, w: 36, h: 148, y: 0, label: "粮棚远柱 4720–4756", lanes: ["upper"],
            art: "cover_wood", id: "c2_post", interact: { kind: "lower_curtain", reach: 52 },
        },
        {
            x: 4756, w: 110, h: 120, y: 24, label: "木帘落点 4756–4866", lanes: ["lower", "middle"],
            art: "curtain", soft: true, id: "c2_curtain", hidden: true,
        },
        {
            x: 5040, w: 32, h: 28, y: 38, label: "粮棚连杆抬闩 5040–5072", lanes: ["middle"],
            art: "latch", id: "c2_latch", interact: { kind: "raise_latch", reach: 56 },
        },
        {
            x: 5264, w: 28, h: 152, y: 0, label: "粮棚后栅门 5264–5292", depth: LANE_ROAD,
            art: "wall", id: "c2_gate_door",
        },

        // ── Zone 3: 北城门广场与城门（5340..7060，严格平移 GATE_ROOM +5680 对齐门洞 6520..6720）──
        { x: 5720, w: 60, h: 60, y: 0, label: "城门绞盘 5720–5780 · 高 60", lanes: ["middle"], art: "winch" },
        { x: 6200, w: 80, h: 44, y: 0, label: "城门街垒 6200–6280 · 高 44", lanes: ["middle", "upper"], art: "cover_stone" },
        { x: 6520, w: 24, h: 160, y: 0, label: "北城门左门柱", lanes: ["lower", "upper"], art: "gate_post" },
        { x: 6696, w: 24, h: 160, y: 0, label: "北城门右门柱", lanes: ["lower", "upper"], art: "gate_post" },
        { x: 6720, w: 160, h: 180, y: 0, label: "北城门外墙 6720", depth: LANE_ROAD, art: "wall" },
        { x: 6520, w: 200, h: 56, y: 160, label: "北城门门楣 6520–6720", depth: LANE_ROAD, art: "wall" },
    ],
    zones: [
        { x0: 380, x1: 470, y: 0, h: 6, tint: 2, label: "旧井 380–470" },
        { x0: 6540, x1: 6680, y: 0, h: 8, tint: 4, label: "北城门洞 6540–6680" },
    ],
    arch: { x0: 0, x1: 0, y: 0, h: 0, label: "" },
    stairs: [],
    cart: {
        startX: 4600, endX: 4940, baseY: 0, depth: 0, bodyW: 48, bodyH: 26, wheelR: 12, handleOffset: -50, clothSide: -1,
    },
    // 敌人按区惰性唤醒（步入所在区后才苏醒开火，避免跨区远程偷枪）
    spawns: [
        // Zone 1 城西集市与布行（3 名）
        { x: 1520, y: 0, h: 84, depth: 0, label: "集市火器手 1520", kind: "gunner", drop: "ammo" },
        { x: 1850, y: 0, h: 84, depth: 26, label: "布行火器手 1850", kind: "gunner", drop: "ammo" },
        { x: 2220, y: 0, h: 84, depth: -18, label: "染坊持盾手 2220", kind: "shield", shieldHp: 2, drop: "shield" },
        // Zone 2A 牌楼与候检院（2 名）
        { x: 3290, y: 0, h: 84, depth: 18, label: "候检巡卒 3290", kind: "gunner", drop: "ammo" },
        { x: 3610, y: 0, h: 84, depth: -16, label: "院口火器手 3610", kind: "gunner", drop: "wedge" },
        // Zone 2B 军粮棚（2 名）
        { x: 4320, y: 0, h: 84, depth: -18, label: "粮棚火器手 4320", kind: "gunner", drop: "ammo" },
        { x: 4920, y: 0, h: 84, depth: 20, label: "棚尾持盾手 4920", kind: "shield", shieldHp: 2, drop: "shield" },
    ],
    pickups: [
        { id: "cn_ammo_1", kind: "ammo", x: 1620, y: 0, depth: -24, label: "弹丸袋" },
        { id: "cn_wood_1", kind: "wood", x: 2340, y: 0, depth: 20, label: "松木料" },
        { id: "cn_ammo_2", kind: "ammo", x: 3460, y: 0, depth: -24, label: "弹丸袋" },
        { id: "cn_bell_1", kind: "bell", x: 4520, y: 0, depth: -28, label: "铜铃筹" },
        { id: "cn_ammo_3", kind: "ammo", x: 5480, y: 0, depth: 0, label: "弹丸袋" },
    ],
    marks: [
        { x: 300, y: 0, kind: 1, label: "倒柜后小满 300" },
        { x: 640, y: 0, kind: 0, label: "周家屋门 640" },
        { x: 930, y: 0, kind: 0, label: "院门入集市 930" },
        { x: 2880, y: 0, kind: 0, label: "石牌楼 2880" },
        { x: 3826, y: 0, kind: 0, label: "军粮棚口 3826" },
        { x: 4940, y: 0, kind: 0, label: "车轮窝 4940" },
        { x: 5798, y: 0, kind: 1, label: "北城门绞盘 5798" },
        { x: 6540, y: 0, kind: 3, label: "北城门边 6540" },
        { x: 6640, y: 0, kind: 1, label: "门洞等待点 6640" },
        { x: 6670, y: 0, kind: 3, label: "出北城门 6670" },
    ],
    dims: [
        { x0: 0, x1: 640, text: "周家后屋" },
        { x0: 960, x1: 2740, text: "城西集市布行" },
        { x0: 3880, x1: 5340, text: "军粮棚" },
        { x0: 5720, x1: 6720, text: "北城门广场" },
    ],
    story: {
        prologue: { giveReach: 46 },
        gate: { winchX: 5798, waitX: 6640, doorX: 6540, exitX: 6670, holdTicks: 2700 },
    },
};

/**
 * 第二幕男主线连续北山道（north_road，0..5600）：
 * 将原 6 个切碎段落（gatepath + escort1..5）收束为一条有起承转合的连续北上山路：
 * - A 段（0..1900）：牵手出城 → 高石阶背起小满 → 首次背负突围 + 拾取松木与铜铃；
 * - B 段（1900..3600）：山腰避风棚暖灯歇脚 → 放下小满交心（Anchor 4B）→ 工台改制火铳 + 1 次简明行军专长 → 试射再背起；
 * - C 段（3600..5600）：危崖破晓压境 → 最终 4 敌突围 → 直抵北塔门前触发团圆结局。
 */
export const NORTH_ROAD_ROOM: RoomSpec = {
    key: "north_road",
    originX: 0,
    name: "第二幕 · 北塔山道",
    caption: "城外残坊背起小满 → 山腰工棚歇脚改制火铳 → 危崖破晓直抵北塔（连续山道）",
    minX: 0,
    maxX: 5600,
    height: 240,
    depth: LANE_ROAD,
    floors: [{ y: 0, x0: 0, x1: 5600 }],
    solids: [
        // ── Segment A: 城外残坊与背起石阶（0..1900）──
        { x: 340, w: 84, h: 38, y: 0, label: "城外矮石墙 340–424", lanes: ["upper"], art: "cover_stone" },
        { x: 1080, w: 90, h: 44, y: 0, label: "断墙掩体 1080–1170", lanes: ["lower", "middle"], art: "cover_stone" },
        { x: 1440, w: 80, h: 42, y: 0, label: "残木车厢 1440–1520", lanes: ["middle", "upper"], art: "cover_wood" },

        // ── Segment B: 山腰避风棚与改制工台（1900..3600）──
        { x: 2560, w: 120, h: 44, y: 0, label: "避风棚工台 2560–2680 · 高 44", lanes: ["middle", "upper"], art: "cover_wood", id: "e3_bench" },
        { x: 2740, w: 48, h: 52, y: 0, label: "试射薄掩体 2740–2788 · 高 52", lanes: ["lower", "middle"], art: "cover_stone", id: "e3_cover" },
        { x: 3180, w: 36, h: 136, y: 0, label: "出棚木门柱", lanes: ["lower", "upper"], art: "gate_post" },

        // ── Segment C: 危崖破晓与北塔石阶（3600..5600）──
        { x: 3820, w: 88, h: 42, y: 0, label: "塌方石堆 3820–3908", lanes: ["lower", "middle"], art: "cover_stone", id: "nr_fall_1" },
        { x: 4160, w: 28, h: 50, y: 0, label: "薄木护板 4160", lanes: ["upper"], art: "cover_wood", id: "nr_wood_1", breakable: { hp: 2, kind: "thin_wood", wedgeable: true } },
        { x: 4480, w: 94, h: 44, y: 0, label: "危崖石墩 4480–4574", lanes: ["middle", "upper"], art: "cover_stone" },
        { x: 4920, w: 86, h: 42, y: 0, label: "塔道残碑 4920–5006", lanes: ["lower", "middle"], art: "cover_stone" },
        { x: 5540, w: 60, h: 200, y: 0, label: "北塔山门壁 5540–5600", depth: LANE_ROAD, art: "wall" },
    ],
    zones: [
        { x0: 2440, x1: 3060, y: 0, h: 130, tint: 3, label: "山腰暖灯避风棚 2440–3060" },
    ],
    arch: { x0: 0, x1: 0, y: 0, h: 0, label: "" },
    stairs: [
        { x0: 680, x1: 780, y0: 0, y1: 36, steps: 4, label: "城外高石阶 680–780", lanes: ["lower", "middle", "upper"] },
    ],
    cart: NO_CART,
    spawns: [
        // Segment A 背负突围（3 名）
        { x: 1280, y: 0, h: 84, depth: 24, label: "山脚火器手 1280", kind: "gunner", drop: "ammo" },
        { x: 1580, y: 0, h: 84, depth: -18, label: "残坊持盾手 1580", kind: "shield", shieldHp: 2, drop: "shield" },
        { x: 1780, y: 0, h: 84, depth: 16, label: "山坡破障手 1780", kind: "breaker", drop: "wedge" },
        // Segment B 试射木靶（2 个）
        { x: 2860, y: 0, h: 84, depth: 16, label: "试射靶一 2860", kind: "target" },
        { x: 2980, y: 0, h: 84, depth: -16, label: "试射靶二 2980", kind: "target" },
        // Segment C 危崖破晓最终突围（4 名）
        { x: 4040, y: 0, h: 84, depth: 26, label: "危崖火器手 4040", kind: "gunner", drop: "ammo" },
        { x: 4380, y: 0, h: 84, depth: -22, label: "山道破障手 4380", kind: "breaker", drop: "wedge" },
        { x: 4720, y: 0, h: 84, depth: 14, label: "塔前持盾手 4720", kind: "shield", shieldHp: 2, drop: "shield" },
        { x: 5120, y: 0, h: 84, depth: -12, label: "塔前火器手 5120", kind: "gunner", drop: "ammo" },
    ],
    pickups: [
        { id: "nr_wood_1", kind: "wood", x: 1360, y: 0, depth: -24, label: "松木料" },
        { id: "nr_bell_1", kind: "bell", x: 1680, y: 0, depth: 24, label: "铜铃筹" },
        { id: "nr_wood_2", kind: "wood", x: 2180, y: 0, depth: 0, label: "松木料" },
        { id: "nr_bell_2", kind: "bell", x: 2320, y: 0, depth: -20, label: "铜铃筹" },
        { id: "nr_ammo_1", kind: "ammo", x: 3560, y: 0, depth: 0, label: "弹丸袋" },
        { id: "nr_ammo_2", kind: "ammo", x: 4620, y: 0, depth: -26, label: "弹丸袋" },
    ],
    marks: [
        { x: 760, y: 0, kind: 1, label: "高石阶背起小满 760" },
        { x: 2480, y: 0, kind: 0, label: "避风棚歇脚点 2480" },
        { x: 2620, y: 0, kind: 3, label: "改制工台 2620" },
        { x: 3180, y: 0, kind: 0, label: "重新背起出发 3180" },
        { x: 5440, y: 0, kind: 0, label: "抵北塔山门 5440" },
    ],
    dims: [
        { x0: 0, x1: 1900, text: "城外残坊" },
        { x0: 2440, x1: 3060, text: "山腰避风棚" },
        { x0: 3600, x1: 5600, text: "危崖赴塔" },
    ],
    campaign: { chapter: "O", act: 1, budget: 360, goal: "reach_exit", exitX: 5440, next: "tower", checkpoint: 1, reloadPuzzle: true },
    story: { gatepath: { carryX: 760, exitX: 5440, next: "tower" } },
};

export const XIAOMAN_WORLD_BUSH_ZONES: readonly ForestBushZone[] = FOREST_BUSH_ZONES.map((z) => ({
    x0: z.x0 + XIAOMAN_WORLD.forestOffset,
    x1: z.x1 + XIAOMAN_WORLD.forestOffset,
    depth: z.depth,
    label: z.label,
}));

/**
 * 第二幕女主独行线无缝合体 3D 大世界（xiaoman_journey，0..5680 = 56.80m）：
 * - Zone 0 (0..460)：北城门外悬挑木栈道、红布木桩与跨河青石桥（y=0 平接城外，零瞬移）；
 * - Zone 1 (460..1660)：城外栈台拉红布车抬栓、下阶蹲过低拱、墙根上下石阶与远望塔灯；
 * - Bridge 1->2 (1660..2020)：城郊荒道与倾塌粉墙残门；
 * - Zone 2 (2020..2720)：废弃空村瓶架、软土、木桌、铁盆、硬砖与领地巡逻拾荒者；
 * - Bridge 2->3 (2720..3160)：右院墙底 1.80m 砖拱排水暗渠涵洞（净高 44 物理挡住拾荒者）与林缘出水沟；
 * - Zone 3 (3160..4640)：北塔密林树根窄洞、三处高草丛、旧渠、领地猎犬与溪湾拨枝松窗；
 * - Bridge 3->4 (4640..5200)：青石上山道、路旁石灯与塔院前坪；
 * - Zone 4 (5200..5680)：北塔门廊叩门、守卒迎门、值夜室宣纸写录与西窗留灯终镜。
 */
export const XIAOMAN_JOURNEY_ROOM: RoomSpec = {
    key: XIAOMAN_WORLD.key,
    originX: 0,
    name: "第二幕 · 独赴北塔",
    caption: "从北城门外独行穿过城外栈台、荒村暗渠与夜松密林，直抵北塔留一盏向西的灯（真 3D 一镜到底）",
    minX: XIAOMAN_WORLD.minX,
    maxX: XIAOMAN_WORLD.maxX,
    height: 240,
    depth: OUTSIDE_DEPTH,
    depthZones: [
        { x0: 0,    x1: 410,  min: -66,  max: 44  },
        { x0: 410,  x1: 1660, min: -140, max: 115 },
        { x0: 1660, x1: 2880, min: -130, max: 95  },
        { x0: 2880, x1: 4640, min: -140, max: 100 },
        { x0: 4640, x1: 5680, min: -108, max: 110 },
    ],
    floors: [
        { y: 0,  x0: 0,    x1: 5680 },
        { y: 96, x0: 548,  x1: 932,  depth: { min: -60,  max: 115 } },
        { y: 64, x0: 1240, x1: 1360, depth: { min: -130, max: 115 } },
    ],
    solids: [
        // ── Zone 0: 闭合北城门左封墙 ──
        { x: 0, w: 46, h: 220, y: 0, depth: OUTSIDE_DEPTH, label: "闭合北城门" },

        // ── Zone 1: 城外栈台与低拱（+420）──
        { x: 932, w: 88, h: 134, y: 96, depth: OUTSIDE_DEPTH, label: "台面右端城墙 · 下层可通" },
        { x: 548, w: 384, h: 56, y: 96, depth: { min: -66, max: -58 }, label: "台面护栏" },
        { x: 696, w: 88, h: 84, y: 0, depth: { min: -140, max: -58 }, label: "水门水道槽 · 不可涉水" },
        { x: 700, w: 12, h: 84, y: 0, depth: { min: 55, max: 115 }, label: "低拱左后柱" },
        { x: 768, w: 12, h: 84, y: 0, depth: { min: 55, max: 115 }, label: "低拱右后柱" },

        // ── Zone 2: 废弃空村（+2000）──
        { x: 2096, w: 32, h: 52, y: 0, depth: { min: -44, max: 44 }, label: "瓶架", art: "cover_wood" },

        // ── Bridge 2->3: 右院墙底砖拱排水暗渠涵洞（2720..2900，净高 44，仅蹲姿通过、物理挡死拾荒者）──
        { x: 2720, w: 180, h: 90,  y: 0,  depth: { min: -140, max: -36 }, label: "暗渠前排水沟 · 不可涉水" },
        { x: 2720, w: 180, h: 220, y: 0,  depth: { min: 90,   max: 115 }, label: "暗渠后石壁" },
        { x: 2720, w: 180, h: 176, y: 44, depth: { min: -36,  max: 90  }, id: "village_culvert", label: "右院墙暗渠涵洞 · 净高 44" },

        // ── Zone 3: 北塔密林（+3080）──
        { x: 3380, w: 80, h: 10, y: 44, depth: { min: -30, max: 72 }, label: "树根窄洞顶" },
        { x: 3366, w: 32, h: 44, y: 0,  depth: { min: 52, max: 84 }, label: "树根窄洞左柱" },
        { x: 3442, w: 32, h: 44, y: 0,  depth: { min: 52, max: 84 }, label: "树根窄洞右柱" },
        { x: 4295, w: 18, h: 48, y: 0,  depth: { min: 58, max: 92 }, label: "溪湾石灯座" },

        // ── Zone 4: 北塔门廊与值夜室（+4960，左塔墙仅占后景 d=22..110，前坪畅通入廊）──
        { x: 5140, w: 220, h: 200, y: 0,   depth: { min: 22, max: 110 }, label: "塔身左后墙 5140–5360" },
        { x: 5400, w: 30,  h: 120, y: 0,   depth: TOWER_DEPTH, id: "tower_door", label: "塔门 5400–5430 · E 叩两下" },
        { x: 5400, w: 6,   h: 120, y: 0,   depth: { min: 55, max: 95 }, label: "门框左柱" },
        { x: 5424, w: 6,   h: 120, y: 0,   depth: { min: 55, max: 95 }, label: "门框右柱" },
        { x: 5660, w: 20,  h: 220, y: 0,   depth: TOWER_DEPTH, label: "塔身右墙 5660–5680" },
        { x: 5360, w: 90,  h: 30,  y: 110, depth: TOWER_DEPTH, label: "门楣 5360–5450" },
        { x: 5520, w: 90,  h: 32,  y: 0,   depth: { min: -42, max: 42 }, id: "tower_desk", art: "cover_wood", label: "值夜桌 5520–5610 · 长按 E 交物" },
        { x: 5620, w: 40,  h: 8,   y: 120, decorative: true, label: "西窗 5620–5660" },
    ],
    zones: [
        { x0: 2256, x1: 2288, y: 0, h: 6,   tint: 2, label: "软土 2272" },
        { x0: 2440, x1: 2448, y: 0, h: 120, tint: 4, label: "通行线 2440" },
        { x0: 2532, x1: 2564, y: 0, h: 6,   tint: 4, label: "铁盆 2548" },
        { x0: 2592, x1: 2624, y: 0, h: 6,   tint: 3, label: "砖地 2608" },
        { x0: 2720, x1: 2900, y: 0, h: 6,   tint: 1, label: "砖拱暗渠 2720–2900 · 蹲下钻" },
        { x0: 3380, x1: 3460, y: 0, h: 6,   tint: 2, label: "树根窄洞 3380–3460 · 蹲行" },
        { x0: 3780, x1: 3870, y: 0, h: 6,   tint: 3, label: "旧渠 3780–3870 · 可跑" },
        { x0: 4260, x1: 4340, y: 0, h: 6,   tint: 1, label: "溪湾 4260–4340 · 水里灯" },
        { x0: 5360, x1: 5450, y: 0, h: 8,   tint: 4, label: "门廊 5360–5450" },
        { x0: 5450, x1: 5660, y: 0, h: 8,   tint: 3, label: "值夜室 5450–5660" },
    ],
    arch: { x0: 700, x1: 780, y: 0, h: 44, thickness: 12, depth: { min: -58, max: 115 }, label: "拱 700–780 · 净高 44" },
    arches: [
        { x0: 2304, x1: 2416, y: 0, h: 44, thickness: 6, depth: VILLAGE_TABLE_DEPTH, label: "桌下 2304–2416 · 净高 44" },
    ],
    stairs: [
        { x0: 476,  x1: 548,  y0: 0,  y1: 96, steps: 5, depth: { min: -75, max: 75 }, label: "石阶 0–96" },
        { x0: 1120, x1: 1240, y0: 0,  y1: 64, steps: 3, depth: { min: -75, max: 75 }, label: "墙根上石阶 0–64" },
        { x0: 1360, x1: 1450, y0: 64, y1: 0,  steps: 3, depth: { min: -75, max: 75 }, label: "墙根下石阶 64–0" },
        { x0: 3600, x1: 3720, y0: 22, y1: 22, steps: 1, crouchStep: true, depth: { min: -90, max: 90 }, label: "矮台一 3600–3720" },
        { x0: 4060, x1: 4180, y0: 22, y1: 22, steps: 1, crouchStep: true, depth: { min: -90, max: 90 }, label: "矮台二 4060–4180" },
    ],
    cart: {
        startX: 724,
        endX: 852,
        baseY: 96,
        bodyW: 48,
        bodyH: 26,
        wheelR: 12,
        handleOffset: 40,
        clothSide: -1,
    },
    spawns: [{ x: 70, y: 0, h: 56, label: "小满 70 · 北城门外风台" }],
    marks: [
        { x: 852,  y: 96, kind: 1, label: "空窝 852" },
        { x: 800,  y: 0,  kind: 0, label: "洞后检查点 800" },
        { x: 1540, y: 0,  kind: 6, label: "城外塔灯 1540" },
        { x: 2080, y: 0,  kind: 0, label: "空村入口安全点 2080" },
        { x: 2548, y: 0,  kind: 5, label: "铁盆落点 2548" },
        { x: 2608, y: 0,  kind: 5, label: "砖地落点 2608" },
        { x: 2810, y: 0,  kind: 1, label: "右墙暗渠 2810" },
        { x: 3060, y: 0,  kind: 0, label: "密林入口安全点 3060" },
        { x: 4300, y: 0,  kind: 6, label: "溪湾水灯 4300" },
        { x: 4680, y: 0,  kind: 0, label: "溪岸安全点 4680" },
        { x: 5405, y: 0,  kind: 1, label: "北塔门前 5405" },
        { x: 5565, y: 0,  kind: 3, label: "值夜桌 5565" },
    ],
    dims: [
        { x0: 0,    x1: 460,  text: "北城门外风台" },
        { x0: 460,  x1: 1660, text: "城外栈台与墙根" },
        { x0: 2020, x1: 2720, text: "废弃空村" },
        { x0: 2720, x1: 2900, text: "砖拱暗渠" },
        { x0: 3160, x1: 4640, text: "北塔密林" },
        { x0: 5200, x1: 5680, text: "北塔值夜室" },
    ],
    scavenger: {
        x0: 2464,
        x1: 2512,
        y: 0,
        h: 82,
        patrolSpeed: 40,
        approachSpeed: 64,
        hearTicks: 18,
        stallTicks: 120,
        range: 480,
        homeX: XIAOMAN_WORLD.scavHomeX,
        territoryMinX: XIAOMAN_WORLD.scavTerritoryMinX,
        territoryMaxX: XIAOMAN_WORLD.scavTerritoryMaxX,
    },
    bottle: { x: 2112, y: 52 },
    brickX: XIAOMAN_WORLD.villageBrickX0,
    brickRange: { x0: XIAOMAN_WORLD.villageBrickX0, x1: XIAOMAN_WORLD.villageBrickX1 },
    bottleBounds: { minX: 2032, maxX: 2708 },
    basinX: XIAOMAN_WORLD.villageBasinX,
    softX: XIAOMAN_WORLD.villageSoftX,
    passLine: XIAOMAN_WORLD.villagePassLineX,
    story: {
        dog: {
            x0: 3700,
            x1: 3860,
            speed: 56,
            range: 300,
            homeX: XIAOMAN_WORLD.dogHomeX,
            territoryMinX: XIAOMAN_WORLD.dogTerritoryMinX,
            territoryMaxX: XIAOMAN_WORLD.dogTerritoryMaxX,
        },
        tower: { doorX: XIAOMAN_WORLD.towerDoorX, knockTicks: 90 },
    },
};

export const ROOMS: RoomSpec[] = [
    PROLOGUE_ROOM,
    STREET_ROOM,
    S1_CROSSROAD,
    S2_DRYGOODS,
    S3_ARCHWAY,
    C1_YARD,
    C2_GRANARY,
    CHECKPOINT_ROOM,
    GATE_ROOM,
    GATE_PATH_ROOM,
    ESCORT1_ROOM,
    ESCORT2_ROOM,
    ESCORT3_ROOM,
    ESCORT4_ROOM,
    ESCORT5_ROOM,
    OUTSIDE_ROOM,
    VILLAGE_ROOM,
    FOREST_ROOM,
    TOWER_ROOM,
    MUSEUM_ROOM,
    CITY_NIGHT_ROOM,
    NORTH_ROAD_ROOM,
    XIAOMAN_JOURNEY_ROOM,
];

export function roomIndexByKey(key: string): number {
    return ROOMS.findIndex(room => room.key === key);
}

function placeSolids(room: RoomSpec): SolidSpec[] {
    const blocks: SolidSpec[] = [];
    for (const solid of room.solids) {
        const x = solid.x + room.originX;
        if (room.depth !== undefined && solid.lanes !== undefined) {
            for (const depth of laneFootprints(solid.lanes)) {
                blocks.push({ ...solid, x, depth, lanes: undefined });
            }
        } else {
            blocks.push({ ...solid, x });
        }
    }
    return blocks;
}

function placeStairs(room: RoomSpec): StairSpec[] {
    const out: StairSpec[] = [];
    for (const stair of room.stairs) {
        const x0 = stair.x0 + room.originX;
        const x1 = stair.x1 + room.originX;
        if (room.depth !== undefined && stair.lanes !== undefined) {
            for (const depth of laneFootprints(stair.lanes)) {
                out.push({ ...stair, x0, x1, depth, lanes: undefined });
            }
        } else {
            out.push({ ...stair, x0, x1 });
        }
    }
    return out;
}

/**
 * 把段内坐标搬进世界坐标：只加 originX，段内锚点一律不改。
 * 返回新对象，`rooms.ts` 里的常量保持可读的段内读数。
 */
export function withOrigin(room: RoomSpec): RoomSpec {
    const ox = room.originX;
    if (ox === 0) {
        return room.depth === undefined ? room : { ...room, solids: placeSolids(room), stairs: placeStairs(room) };
    }
    const shift = (x: number): number => x + ox;
    return {
        key: room.key,
        name: room.name,
        caption: room.caption,
        originX: 0,
        minX: shift(room.minX),
        maxX: shift(room.maxX),
        height: room.height,
        depth: room.depth,
        depthZones: room.depthZones === undefined ? undefined : room.depthZones.map((dz) => ({
            x0: shift(dz.x0), x1: shift(dz.x1), min: dz.min, max: dz.max,
        })),
        floors: room.floors.map((f) => ({ y: f.y, x0: shift(f.x0), x1: shift(f.x1), depth: f.depth })),
        solids: placeSolids(room),
        zones: room.zones.map((z) => ({ x0: shift(z.x0), x1: shift(z.x1), y: z.y, h: z.h, tint: z.tint, label: z.label })),
        arch: { ...room.arch, x0: shift(room.arch.x0), x1: shift(room.arch.x1) },
        arches: room.arches === undefined ? undefined : room.arches.map((a) => ({ ...a, x0: shift(a.x0), x1: shift(a.x1) })),
        stairs: placeStairs(room),
        cart: {
            ...room.cart,
            startX: shift(room.cart.startX),
            endX: shift(room.cart.endX),
        },
        spawns: room.spawns.map((s) => ({ ...s, x: shift(s.x) })),
        marks: room.marks.map((m) => ({ x: shift(m.x), y: m.y, kind: m.kind, label: m.label })),
        dims: room.dims.map((d) => ({ x0: shift(d.x0), x1: shift(d.x1), text: d.text })),
        scavenger: room.scavenger === undefined ? undefined : {
            x0: shift(room.scavenger.x0), x1: shift(room.scavenger.x1), y: room.scavenger.y, h: room.scavenger.h,
            patrolSpeed: room.scavenger.patrolSpeed, approachSpeed: room.scavenger.approachSpeed,
            hearTicks: room.scavenger.hearTicks, stallTicks: room.scavenger.stallTicks, range: room.scavenger.range,
            homeX: room.scavenger.homeX === undefined ? undefined : shift(room.scavenger.homeX),
            territoryMinX: room.scavenger.territoryMinX === undefined ? undefined : shift(room.scavenger.territoryMinX),
            territoryMaxX: room.scavenger.territoryMaxX === undefined ? undefined : shift(room.scavenger.territoryMaxX),
        },
        bottle: room.bottle === undefined ? undefined : { x: shift(room.bottle.x), y: room.bottle.y },
        brickX: room.brickX === undefined ? undefined : shift(room.brickX),
        brickRange: room.brickRange === undefined ? undefined : { x0: shift(room.brickRange.x0), x1: shift(room.brickRange.x1) },
        bottleBounds: room.bottleBounds === undefined ? undefined : { minX: shift(room.bottleBounds.minX), maxX: shift(room.bottleBounds.maxX) },
        basinX: room.basinX === undefined ? undefined : shift(room.basinX),
        softX: room.softX === undefined ? undefined : shift(room.softX),
        passLine: room.passLine === undefined ? undefined : shift(room.passLine),
        campaign: room.campaign === undefined ? undefined : { ...room.campaign, exitX: shift(room.campaign.exitX) },
        pickups: room.pickups === undefined ? undefined : room.pickups.map((p) => ({ ...p, x: shift(p.x) })),
        companion: room.companion === undefined ? undefined : {
            ...room.companion,
            waitX: room.companion.waitX === undefined ? undefined : shift(room.companion.waitX),
            joinX: room.companion.joinX === undefined ? undefined : shift(room.companion.joinX),
            groundBypass: room.companion.groundBypass === undefined ? undefined : {
                x0: shift(room.companion.groundBypass.x0), x1: shift(room.companion.groundBypass.x1),
            },
        },
        story: shiftStory(room.story, ox),
    };
}
