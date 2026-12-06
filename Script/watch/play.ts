/**
 * 玩法层：一段能走、能跳、能蹲、能打，并能进入护送试炼与正式剧情。
 *
 * 世界坐标：x 左右，y 为离地高度，depth 为地面前后位置；角色位置是脚底中心。
 * 绘制坐标：Dora DrawNode 局部坐标，左下原点、y 向上；Rect(x, y, w, h) 以 (x, y)
 * 为左下角向右上扩展。相机把世界线性映射到这块画布上，zoom 固定。
 *
 * 每帧顺序按程序实现稿：输入 → 位移与碰撞 → 机关/命中/交互事件 → 提交快照 → 表现。
 * 本层只管前四步，表现由 draw() 一次画出。
 */

import { Rect } from "Dora";
import {
    BreakSpec, CartSpec, DepthRange, ESCORT_VARIANTS, InteractSpec, PickupSpec, PowderKegSpec, RoomSpec, ScavSpec, SolidSpec,
    withOrigin, CHECKPOINT_ROOM, OUTSIDE_ROOM, CULVERT, CULVERT_WALLS, FOREST_BURROW, FOREST_BUSH_ZONES, SCAVENGER_DEPTH, DOG_DEPTH, TOWER_DESK,
    OUTSIDE_ARCH_OPEN_DEPTH, isChild3DRoom,
} from "Script/watch/rooms";
import {
    ALL_TALENTS, ArchiveState, CheckpointSnap, createRun, createStoryTalents, draftTalentOffers,
    Inventory, mmss, pickEscortVariant, RunState, StoryRoute, Talent, talentNames,
} from "Script/watch/run";
import { Input } from "Script/watch/input";
import { STEP } from "Script/watch/clock";
import { CALM_REACH, Escort, FEAR_MAX, safeAnchorX } from "Script/watch/escort";
import { ACTOR_DEPTH_HALF, DEPTH_Y_SCALE, INTERACT_DEPTH_REACH, LANE_DEPTH, inReachDepth, overlapsDepth } from "Script/watch/depth";
import {
    RELOAD_ANSWER_PER_WORLD, RELOAD_ANSWER_TICKS, RELOAD_START, RELOAD_TARGET, ReloadEffect,
    reloadAdjacent, reloadEffectName, reloadEffectOf, reloadPathValid,
} from "Script/watch/reload";
import {
    ARTIFACT_WEAPON_ID, CRAFT_RECIPES, RecipeSpec, findRecipe, isArtifactWeaponId, missingMaterials, payMaterials, weaponEffectOf, weaponNameOf,
} from "Script/watch/craft";
import { SessionSave } from "Script/watch/save";
import type { TutorialGuideSnapshot } from "Script/watch/fe/objective_guide";
import { TutorialDirector } from "Script/watch/tutorial_stage";
import { INTERACTIVE_STORY_SEQUENCES, MUSEUM_PLAQUES, WALK_STORY_SEQUENCES } from "Script/watch/dialogues";
import {
    NavBox, NavState, NavWorld, createNavState, findCoverShelterPoint, findTacticalStrafeDepth,
    hasFullWidthBarrierBetween, moveNpcDepth, moveNpcX, projectSafeTarget, resetNavState, stepNpcNav25D,
} from "Script/watch/npc_nav";

/** 60 拍 = 1 秒；固定步长见 clock.ts。 */
export { STEP };
export const GRAVITY = 1000;
/** 周戍默认体力上限：5 格血（80% 线 = 4 格，允许吃 1 枪失误容错；跌至 <=3 触发独行分流预警）。 */
export const DEFAULT_SOLDIER_MAX_HP = 5;
/** 门外互动数数总拍数：16 秒 = 960 拍（1–20 声按比例紧凑排布，第 13 声起门后绝对死寂）。 */
export const COUNT_TICKS = 960;
export const GATE_COUNT_END = COUNT_TICKS;
/** 北城门死守总拍数：35 秒 = 2100 拍（紧凑 3 波攻防）。 */
export const GATE_HOLD_TICKS = 2100;
/** 牵手：按住 E 的有效拍数，60 拍/秒 → 0.6 秒。 */
export const GATE_HAND_TICKS = 36;
/** 80% 门槛：100*hpAtGate >= 80*maxHpAtGate 走男主线（5 格血下 hp>=4 进团圆线）。 */
export const GATE_ROUTE_PERCENT = 80;
/** 全向 3D 翻滚总时长（秒）与前段真实无敌帧时长（秒）。 */
export const ROLL_TIME = 0.36;
export const ROLL_INVULN_TIME = 0.22;
/** 敌方高速可见物理弹丸速度（单位/秒，约 12.3 m/s）。 */
export const ENEMY_PROJECTILE_SPEED = 640;
/** 火药陶瓮默认爆炸波及半径（单位，约 3.17 m）。 */
export const POWDER_KEG_DEFAULT_RADIUS = 165;
export const TOWER_CONFIRM_TICKS = 480;
const TOWER_REPLY_TICK = 12;
const TOWER_NAME_TICK = 60;
const TOWER_REGISTER_TICKS = 180;
/** 值夜室桌前长按 E 的生效拍数（0.6 秒，与城门牵手同节奏）。 */
const TOWER_HANDOVER_TICKS = 36;
/** 跨过门槛的段内 x（门廊 400–490、值夜室 490–700）。 */
const TOWER_THRESHOLD_X = 500;

// —— 共同序章：P01 叫醒 → P02 墙影 → 限时逃柜 → 入柜 → P03 递针套 ——
/** P01 黑场听父亲唤「小满」到睁眼落稳：4 秒 = 240 拍。 */
export const PROLOGUE_WAKE_TICKS = 240;
/** P02 门槛内墙上人影与瓷碗滚到脚边：2 秒 = 120 拍。 */
export const PROLOGUE_SHADOW_TICKS = 120;
/** 限时逃柜：7.5 秒 = 450 拍；超时退回门口重来，不扣血。 */
export const PROLOGUE_ESCAPE_TICKS = 450;
/** 入柜后红晕收尽、柜外脚步渐远：0.85 秒 = 51 拍。 */
export const PROLOGUE_HIDE_TICKS = 51;
/** 序章 P03 柜边递针套特写时长：3.0 秒 = 180 拍（对齐分镜稿与 D01 对白节拍）。 */
export const PROLOGUE_GIVE_TICKS = 180;
/** 城门 P05 送别嘱咐独立演出时长：约 3.67 秒 = 220 拍（演完再切入 24 秒数到二十，零叠字叠音）。 */
export const GATE_FAREWELL_TICKS = 220;
/** 小满贴住倒柜左缘（段内 x，柜体从 152 起；玩家半宽 14）即拉门入柜。 */
export const PROLOGUE_CABINET_X = 132;

/** 16 秒（960 拍）数到二十的节拍映射：1–10 紧凑、11–17 渐缓、18–19 屏息、20 定格。 */
export function gateCountAtTick(tick: number): number {
    if (tick >= GATE_COUNT_END) return 20;
    if (tick >= 840) return 19;
    if (tick >= 720) return 18;
    if (tick >= 320) return 11 + Math.floor((tick - 320) * 7 / 400);
    return 1 + Math.floor(Math.max(0, tick) / 32);
}
/** 投瓶的固定飞行时长（秒）：触地拍 = 松手拍 + 37 拍。 */
export interface BottlePoint {
    x: number;
    y: number;
    depth: number;
    hitBasin?: boolean;
}

export const BOTTLE_FLY_TIME = 0.62;

/**
 * 前端可消费的一次性事件。
 * 事件只在模拟步里产生，每个事件带唯一递增 seq 与所在拍 tick；
 * 一次渲染帧补跑多步时，前端按 seq 顺序消费整段，不要按帧去重。
 */
export type PlayEventName =
    | "shotResolved"
    | "coverBlocked"
    | "actorHit"
    | "grazeDodge"
    | "kegExplode"
    | "enemyShot"
    | "bottleThrown"
    | "bottleLanded"
    | "knock"
    | "gateFailed"
    | "gateRestart"
    | "cartDocked"
    | "fearChanged"
    | "pickupRejected"
    | "craftStart"
    | "craftDone"
    | "roomChange"
    | "pickup"
    | "propBroken"
    | "interactUsed"
    | "campaignFailed"
    | "objectiveDone"
    | "storyRouteLocked"
    | "gateCountDone"
    | "handHeld"
    | "handRelease"
    | "storyLine"
    | "storyExit"
    | "gatePathEnd"
    | "carryStart"
    | "reloadOpen"
    | "reloadNode"
    | "reloadInvalid"
    | "reloadSolved"
    | "reloadTimeout"
    | "reloadApplied"
    | "segmentDone"
    | "benchOpen"
    | "benchCraft"
    | "benchEquip"
    | "benchClose"
    | "benchRejected"
    | "trialShot"
    | "endingReached"
    | "artifactFound"
    | "prologueBeat"
    | "storyBeat"
    | "museumStep"
    | "museumDone";

/** 工台视图：字段名与 fe/contract.ts 的 CraftBenchSnapshot 对齐。 */
export interface CraftBenchView {
    active: boolean;
    firstCraftDone: boolean;
    justCraftedTimer: number;
    inventory: Record<string, number>;
    recipes: { id: string; name: string; desc: string; enhancedEffect: string; cost: Record<string, number>; crafted: boolean }[];
    equippedWeapon: string;
}

export interface PlayEvent {
    /** 本局内递增；换房、R 重试、再玩都会新建 Play，序号从头开始。 */
    seq: number;
    /** 产生事件的模拟拍（Play.ticks）。 */
    tick: number;
    name: PlayEventName;
    data: Record<string, unknown>;
}

/** 小满：高 56、蹲 34、走 160、慢走 80、跳初速 320（顶点 51）。 */
const CHILD_W = 28;
const CHILD_H = 56;
const CHILD_CROUCH_H = 34;
const CHILD_SPEED = 160;
const CHILD_SLOW = 80;
const CHILD_JUMP = 320;

/** 周戍：高 88、速度 264、全向 3D 翻滚 0.36 秒（前 0.22 秒真实无敌帧）。 */
const SOLDIER_W = 30;
const SOLDIER_H = 88;
const SOLDIER_SPEED = 264;
const ROLL_SPEED = 280;
/** 翻上矮台：贴着一人高的柜台/台阶时，空格改跳，不再翻滚。 */
const SOLDIER_JUMP = 340;
const LEDGE_RISE = 60;

/** 世界层画布：320×180 逻辑像素，1 美术像素 = 2 世界单位。 */
export const LOGIC_W = 320;
export const LOGIC_H = 180;
export const UNITS_PER_PX = 2;
/** 主地面（世界 y=0）落在画布从底往上 22% 处，上方留给天光与远景。 */
const GROUND_PX = 40;
const CAM_FOLLOW = 9;
const CAM_LOOK_UP = 46;

/** 拉车速度：规划初值 64 单位/秒。 */
const CART_SPEED = 64;
/** 握把触发半径。 */
export const CART_REACH = 70;
/** 城门敌兵：35 秒 3 波（0s / 11s / 22s）、举枪预警 39 拍（0.65s）、开火冷却 150 拍、射程 760。 */
const GATE_WAVE_MARKS = [0, 660, 1320];
const WARN_TICKS = 39;
/** 战具格与消耗品格各只放一件；满包时新东西留在原地，不吞物。 */
const TOOL_CAP = 1;
const CONSUMABLE_CAP = 1;
/** 废木料制木楔要按住 E 的有效拍数。 */
const CRAFT_TICKS = 45;
/** 受伤后的保护拍数：t+41 仍在保护，t+42 可以再次扣血。 */
const INVULN_HIT_TICKS = 42;
/** 被击倒复活后的保护拍数（1.2 秒）。 */
const INVULN_RESPAWN_TICKS = 72;
const FIRE_COOLDOWN = 150;
/** 新版关卡火器手的装填周期：比基础值长，给握车柄的玩家留出看枪口、停手、再推的窗口。 */
const CAMPAIGN_FIRE_COOLDOWN = 240;
const ENEMY_RANGE = 760;
/** 洞后墙根小路的尽头：走到这里才切村口（D4 扩图后不再是 388）。 */
const WALL_ROAD_END = 1150;
/** 走路时能自动抬脚的高度：矮台阶直接走上去，柜台 44 仍要跳。 */
const STEP_UP = 24;
/** 3D 战斗道路（宽 3.65m）纵深步速倍率：前后走位灵活、方便翻滚与错位瞄射。 */
const DEPTH_SPEED_RATIO = 0.72;
/** 小满线真 3D 四房的纵深移动倍率：在完整 3D 场地中前后走与左右走手感一致，不沿用 2.5D 压扁减速。 */
const CHILD_3D_DEPTH_SPEED_RATIO = 0.88;
const DIAGONAL_SCALE = 1 / Math.sqrt(2);

/** 轴对齐盒（世界单位）。 */
export interface Box {
    x0: number;
    x1: number;
    y0: number;
    y1: number;
    depth?: DepthRange;
    /** 单向平台：只做落脚面，水平不挡人，从下方也不撞头。 */
    passable?: boolean;
    crouchStep?: boolean;
    /** 房间数据里的名字；前端用它说明「贴的是街垒还是绞盘」。 */
    label?: string;
    /** 新版关卡：机关 id，跨房恢复用。 */
    id?: string;
    /** 布帘 / 窗纸：挡视线与子弹，不挡人和车。 */
    soft?: boolean;
    /** 机关未打开前隐藏，不参与碰撞、射击与绘制。 */
    hidden?: boolean;
    /** 已经碎了：同拍撤掉碰撞、遮挡与挡弹。 */
    broken?: boolean;
    breakable?: BreakSpec;
    interact?: InteractSpec;
    /** 帘 / 板放下后的绘制状态。 */
    revealed?: boolean;
}

export interface Actor {
    x: number;
    y: number;
    /** 地面的前后坐标。正值朝远景，与跳跃高度分开。 */
    depth: number;
    depthSpeed: number;
    vx: number;
    vy: number;
    w: number;
    h: number;
    onGround: boolean;
    facing: number;
    crouch: boolean;
    rollT: number;
    covered: boolean;
    alive: boolean;
}

export interface Enemy {
    x: number;
    y: number;
    depth?: number;
    w: number;
    h: number;
    alive: boolean;
    hitT: number;
    /** 举枪预警剩余拍数；>0 时画红色准线，归零即开火。 */
    warnT: number;
    /** 距下一次举枪的拍数。 */
    fireCd: number;
    /** 新版关卡：火器手 / 持盾手 / 破障手 / 侧线带队者。 */
    kind?: "gunner" | "shield" | "breaker" | "leader" | "target";
    /** 盾耐久；正面挡弹，碎盾后不掉残盾。 */
    shieldHp?: number;
    shieldHpMax?: number;
    /** 击倒掉落。 */
    drop?: "shield" | "wedge" | "ammo" | "pass" | "quickbelt" | "none";
    /** 出生点，破障手用它在触发前站桩。 */
    homeX?: number;
    /** 出生纵深，失败重置时同步恢复。 */
    homeDepth?: number;
    /** 当前真实朝向（1=右，-1=左）。 */
    facing?: number;
    /** 当前模拟拍真实水平/纵深速度（单位/秒），供动画层直接消费。 */
    vx?: number;
    depthSpeed?: number;
    /** 受控碰撞击退速度（单位/秒），衰减回零，不瞬移穿墙。 */
    knockVx?: number;
    /** 近战攻击阶段：空 / 前摇蓄力 / 挥击收招。 */
    attackPhase?: "none" | "windup" | "recover";
    /** 近战/破障的节拍。 */
    swingT?: number;
    /** 警戒是否已触发。 */
    awake?: boolean;
    /** 小队编号，留给侧线带队者。 */
    squad?: number;
    /** 2.5D/3D 导航绕障运行态。 */
    nav?: NavState;
    /** 3D 火器手战术纵深走位/掩体探身计时与目标纵深。 */
    strafeT?: number;
    strafeGoalDepth?: number;
    peeking?: boolean;
}

/** 3D 场景中的可引爆黑火药陶瓮实例。 */
export interface PowderKeg {
    id: string;
    x: number;
    y: number;
    depth: number;
    radius: number;
    exploded: boolean;
    label?: string;
}

/** 可见高速敌方物理曳光弹丸（游戏坐标系，z = depth）。 */
export interface EnemyProjectile {
    id: number;
    x: number;
    y: number;
    depth: number;
    vx: number;
    vy: number;
    vDepth: number;
    alive: boolean;
    enemyIndex: number;
    originX: number;
    originY: number;
    originDepth: number;
    age: number;
    grazed?: boolean;
}

/** 真 3D 屏幕→游戏世界瞄准射线（游戏坐标系下 z = depth）。 */
export interface AimRay3D {
    ox: number;
    oy: number;
    oz: number;
    dx: number;
    dy: number;
    dz: number;
}

/** 准星真 3D 命中检测结果（供 3D 准星锁定变色、火药瓮高亮与遮挡提示消费）。 */
export interface AimHitQuery {
    kind: "enemy" | "keg" | "solid" | "ground" | "none";
    x: number;
    y: number;
    depth: number;
    enemyIndex: number;
    kegIndex: number;
    shieldBlocked: boolean;
    occluded: boolean;
    distance: number;
}

export interface Camera {
    x: number;
    y: number;
}

/** 当前窗口下的像素视口：整数倍放大 + 居中（黑边留在两侧）。 */
export interface Viewport {
    zoom: number;
    ox: number;
    oy: number;
}

/** 取能容纳 320×180 画布的最大整数倍，并把画布居中。 */
export function computeViewport(w: number, h: number): Viewport {
    let zoom = Math.floor(Math.min(w / LOGIC_W, h / LOGIC_H));
    if (zoom < 1) {
        zoom = 1;
    }
    return {
        zoom: zoom,
        ox: Math.floor((w - LOGIC_W * zoom) / 2),
        oy: Math.floor((h - LOGIC_H * zoom) / 2),
    };
}

/** 一次命中判定的结果。y0 / y1 兼容旧投影高度，z0 / z1 / y0World / y1World 为真 3D 坐标。 */
export interface Trace {
    x0: number;
    y0: number;
    x1: number;
    y1: number;
    hit: boolean;
    z0?: number;
    z1?: number;
    y0World?: number;
    y1World?: number;
}

interface Ray {
    x: number;
    y: number;
    dx: number;
    dy: number;
    depth?: number;
    dDepth?: number;
}

/** 每个房间进入时的剧情初态。 */
function phaseOf(key: string): string {
    if (key === "prologue" || key === "city_night") {
        // 默认仍是可玩的等待段；标题「开始游戏」由 app 把首帧切到 prologue-wake，
        // 让正式入口从 P01「叫醒」起播，而章节直达/调试/验收夹具保持旧行为。
        return "prologue-wait";
    }
    if (key === "street") {
        return "street-run";
    }
    if (key === "gate") {
        return "gate-idle";
    }
    if (key === "gatepath") {
        return "gatepath-start";
    }
    if (key === "forest") {
        return "forest-run";
    }
    if (key === "tower") {
        return "tower-wait";
    }
    if (key === "museum") {
        return "museum-cabinet";
    }
    return "run";
}

export class Play {
    room: RoomSpec;
    player: Actor;
    partner: Actor;
    cam: Camera;
    enemies: Enemy[] = [];
    boxes: Box[] = [];
    floors: Box[] = [];
    /** 已提交的检查点世界 x；-1 表示还没提交。 */
    checkpoint = -1;
    /** 帧内反馈，给 HUD 用。 */
    flash = "";
    flashT = 0;
    /** 最近一次弹道，画 0.12 秒。 */
    trace: Trace | undefined;
    traceT = 0;
    /** 城外拉车焦点是否亮起。 */
    focusCart = false;
    /** E 按下的次数与最近一次的时间，用来做「敲两下」。 */
    knocks = 0;
    knockT = 0;
    /** 护送状态、恐惧格与安抚进度。 */
    escort: Escort;
    /** 车轴当前世界 x：检查站 640→768，城外 304→432。 */
    cartAxle = 0;
    /** 车已推进到底（车轮落窝）。 */
    cartDocked = false;
    /** 周戍是否正握着车把。 */
    gripping = false;
    /** 双人出口是否同时满足「车到位 + 两人都进区」。 */
    gateOpen = false;
    /** 本步 E 是否已经给安抚用掉，避免同一步又敲木板。 */
    calmConsumed = false;
    /** 正在制作的已按拍数；0 表示没在制作。 */
    craftT = 0;
    /** 危险事件的递增 id，同一 id 只结算一次。 */
    nextDangerId = 1;
    /** 要切到哪个房间；app 读走后置空。 */
    wantRoom = "";
    /** 切场要带过去的车位。 */
    carryCartAxle = -1;
    carryCartDocked = false;
    /** 提交检查点时的车位，供复演记录。 */
    checkpointCartAxle = -1;

    // —— 村口 ——
    /** 手上是否有瓶。 */
    hasBottle = false;
    /** 投出的瓶子（飞行中）：解析轨迹，t 到 BOTTLE_FLY_TIME 才算触地。 */
    bottleFly: { x: number; y: number; x0: number; y0: number; vx: number; vy: number; t: number; startDepth: number; target: BottlePoint } | undefined;
    /** 最近一次落点与余音计时。 */
    bottleLandX = -1;
    bottleLandDepth = 0;
    bottleLandSurface: "soft" | "iron" | "brick" = "brick";
    bottleTargetX = -1;
    bottleTargetY = 0;
    bottleLandT = 0;
    /** 按住 F / 鼠标左键的时长（只用于提示与动作反馈，不改变投掷参数）。 */
    aimHold = 0;
    /** 投瓶被右键取消后锁到松开左键，避免同次按住立刻重启瞄准。 */
    private bottleAimCancelLatch = false;
    /** F01 补丁红布车半秒家庭回忆计时（拍）。 */
    redCartMemoryT = 0;
    /** 桌下脚步提示的节流拍数。 */
    private footHintT = 0;
    /** 是否已提示过暗渠口。 */
    private ditchHinted = false;
    /** 入林先走了哪条路：树根窄洞 / 旧渠 / 还没选。 */
    private forestPath: "burrow" | "ditch" | "" = "";
    /** 溪湾水里灯是否已看见。 */
    private waterSeen = false;
    /** 铁盆命中给拾荒者叠加的额外驻留拍数（砖地=0，铁盆=90）。 */
    private scavStallBonus = 0;
    /** 前端结构化意图：风台长按牵手（兼容触屏/手柄与 contract.submitIntent）。 */
    private intentGateReunionHold = false;
    /** 前端结构化意图：博物馆一步交互请求。 */
    private pendingMuseumIntentTarget = "";
    /** 拾荒者位置与状态机。 */
    scavX = 0;
    scavDepth = SCAVENGER_DEPTH;
    scavVx = 0;
    scavDepthSpeed = 0;
    scavDir = 1;
    scavState: "patrol" | "turn" | "walk" | "stall" | "back" | "chase" = "patrol";
    scavT = 0;
    scavTargetX = 0;
    scavTargetDepth = SCAVENGER_DEPTH;
    /** 统一 2.5D NPC 绕障状态机。 */
    private partnerNav: NavState = createNavState();
    private scavNav: NavState = createNavState();
    private dogNav: NavState = createNavState();
    /** 同伴跟随朝向迟滞：避免玩家原地左右微晃导致目标点 140 单位剧烈跳变。 */
    private partnerFollowFacing = 1;
    private partnerFacingHold = 0;
    /** 是否已过第一院通行线。 */
    passed = false;

    // —— 剧情段（D5）——
    /** 这一局控制谁：false 周戍，true 小满。城门送别后换人。 */
    childMode = false;
    /** 当前剧情阶段名，按房间前缀区分。 */
    phase = "";
    /** 剧情阶段计时（拍）。 */
    phaseTick = 0;
    /** 城门守点累计的可操作拍数；暂停不增。 */
    gateTick = 0;
    /** 数到二十的拍数（24 秒 = 1440）。 */
    countTick = 0;
    /** 数数阶段必须先松开方向键，新按才算迈步。 */
    countArmed = false;
    /** 上一拍的水平方向；用来认「新按下」而不是「一直按着」。 */
    countPrevMove = 0;
    /** 被抓后的复位余韵，>0 时锁输入。 */
    caughtT = 0;
    /** 城门守点与全篇周戍的血量（默认 5 格；>=4 格满足 80% 线进团圆线）。 */
    hp = DEFAULT_SOLDIER_MAX_HP;
    maxHp = DEFAULT_SOLDIER_MAX_HP;
    /** 全向 3D 翻滚单位方向与前 0.22s 无敌帧剩余时间（秒）。 */
    rollDirX = 1;
    rollDirDepth = 0;
    rollInvulnT = 0;
    /** 门外 16 秒数数阶段按住交互键触发的贴耳听门微交互。 */
    listeningDoor = false;
    /** 第 13 声后门后彻底死寂标志与 5 次门后闷响脉冲（0..1）。 */
    behindGateSilent = false;
    behindGatePulse = 0;
    /** 3D 场景中的可引爆火药陶瓮列表。 */
    kegs: PowderKeg[] = [];
    /** 3D 场景中在飞的可见高速敌方曳光弹丸列表。 */
    projectiles: EnemyProjectile[] = [];
    private nextProjectileId = 1;
    private gateWoundWarned = false;
    private museumPlaquesShown: Record<string, boolean> = {};
    /**
     * 受击硬直保护：单位是「模拟拍」，不是秒。42 拍 = 0.7 秒。
     * 这里必须用整数拍减法：用浮点秒减 dt 会在 t+42 处留下 ±1e-16 的残差，
     * 同一发攻击在 t+41 / t+42 的判定就会随浮点符号漂移，回放不可复现。
     */
    invulnT = 0;
    /** 小满撞墙后累计的时间：超过 0.3 秒就换一档绕行，别在柱前原地跳。 */
    partnerStuck = 0;
    /** 小满当前尝试的绕行档位与保持时间。 */
    partnerLaneIdx = 0;
    partnerLaneHold = 0;
    /** 本拍被掩体或蹲伏挡下的提示，给 HUD 用。 */
    coveredFlash = 0;
    /** 本步是否「贴住掩体且按着 Shift」；HUD 与姿态都读它，别处不要再各算一遍。 */
    coverHug = false;
    /** 本步是否贴得住掩体（还没按 Shift 也算），用来提示「按住 Shift」。 */
    coverNear = false;
    /** 贴住的那件实体名字：街垒、绞盘、柜台……没有就空串。 */
    coverEntity = "";
    /** 贴住的实体是否正挡在最近敌兵的来向上；贴住但背向火力时为 false。 */
    coverBlocking = false;
    /** 倒地回绞盘后要玩家按 E 确认重新就位，避免「静默重开」把玩家又打一遍。 */
    gateNeedConfirm = false;
    /** 倒地当拍烧掉了 E：必须先看到松开，下一次按下才算「新按」。 */
    gateRestartArmed = true;
    /** 按住 F 期间每拍缓存的落点；预览与投掷共用它，避免松手那拍镜头移动造成偏差。 */
    bottleAimX = -1;
    bottleAimY = 0;
    bottleAimDepth = 0;
    private bottleAimHitBasin?: boolean;
    bottleMapper?: (sx: number, sy: number) => BottlePoint;
    /** 上一次投掷的落点表面高度；飞行只在这个高度上触地。 */
    bottleSurfaceY = -1;
    /** 最近一次落地的世界坐标，给前端画砸地扬尘。 */
    bottleLandY = 0;
    /** 一次性事件队列；前端每渲染帧 drainEvents() 一次。 */
    events: PlayEvent[] = [];
    /** 本局事件序号；换房/重试/再玩都是新实例，序号从 0 起。 */
    private eventSeq = 0;
    /** 森林里的狗。 */
    dogX = 0;
    dogDepth = DOG_DEPTH;
    dogVx = 0;
    dogDepthSpeed = 0;
    dogDir = 1;
    dogState: "patrol" | "ear" | "chase" | "sniff" | "back" = "patrol";
    dogT = 0;
    dogTargetX = 0;
    dogTargetDepth = DOG_DEPTH;
    /** 森林高草丛蹲伏隐蔽标志（由 FOREST_BUSH_ZONES 单一真源驱动，供 HUD 与 3D 草丛反馈读取）。 */
    inBrushCover = false;
    /** 拾荒者的发现计数与追逐标志。 */
    scavSee = 0;
    scavChase = false;
    /** 城门守点已登场的敌兵批数。 */
    gateSpawned = 0;
    /** 守点被打倒的次数，给 HUD 与回放读。 */
    gateFailCount = 0;

    // —— 新版关卡 S1–C2 ——
    /** 本段走新版关卡数据。 */
    isCampaign = false;
    /** 跨房运行态；单房回放时自动建一份。 */
    run: RunState;
    /** 背包引用：前端契约可读 p.inventory，实际状态在 run.inventory。 */
    readonly inventory: Inventory;
    /** 双通关档案引用：C 单读取的结局结果。 */
    readonly archive: ArchiveState;
    /** 档案有变化、等 app 落盘；Play 本身不碰文件。 */
    archiveDirty = false;
    /** 局中进度有变化、等 app 写局中存档；只对正式剧情生效。 */
    sessionDirty = false;
    /** 片尾按 E 回序章：app 收到后新建局内状态，但共享同一份档案。 */
    restartStory = false;
    /** 序章旧井：双通关且尚未取到穿梭器时开放。 */
    wellOpen = false;
    /** 旧井的段内 x 与 3D 纵深（city_night 移至倒柜左后侧安全区 x=80, depth=56；旧 prologue 保留 430, 0）。 */
    wellX = 80;
    wellDepth = 56;
    /** 本局已从井里取到穿梭器。 */
    wellTaken = false;
    /** 从博物馆回柜边：下一次序章刷新把人放回井沿，不跳过寻柜。 */
    museumReturn = false;
    /** 北塔登记簿两行：第一行一律小满，第二行团圆线周戍、单人线留白。 */
    endingLines: string[] = ["", ""];
    /** 北塔门廊：守卒回叩后门板让开；跨门槛 → 值夜室桌前长按 E 交物。 */
    towerDoorOpen = false;
    towerHanded = false;
    deskHold = 0;
    /** 片尾 8 秒定格前若持续按着交互/重开键，须先松开再新按。 */
    private towerEndMustRelease = false;
    /** 交互式关键剧情对话（按 E / 空格 / 点击 逐句推进；debug 模式自动跳过，seamless 地图默认开启）。 */
    storyDialogEnabled = false;
    storyDialogKey = "";
    storyDialogIds: string[] = [];
    storyDialogIdx = 0;
    storyDialogElapsed = 0;
    private storyDialogJustClosedT = 0;
    private storyDialogCompleted: Record<string, boolean> = {};
    /** 第一幕无缝夜城当前区域索引（0=周家后屋/院子，1=集市布行，2=牌楼/候检院/军粮棚，3=北城门） */
    cityZone = 0;
    /** 第二幕连续北山道：已背起小满 / 已在避风棚歇脚 / 当前肉鸽段落 (0=A, 1=B, 2=C) */
    northCarryDone = false;
    northBenchRestDone = false;
    northSegment = 0;

    isPrologueLike(): boolean {
        return this.room.key === "prologue"
            || (this.room.key === "city_night" && this.phase.indexOf("prologue-") === 0);
    }

    isCityExplore(): boolean {
        return this.room.key === "city_night" && this.phase === "city-explore";
    }

    isGateLike(): boolean {
        return this.room.key === "gate"
            || (this.room.key === "city_night" && this.phase.indexOf("gate-") === 0);
    }

    isStoryDialogActive(): boolean {
        return this.storyDialogIds.length > 0 && this.storyDialogIdx < this.storyDialogIds.length;
    }

    getCurrentStoryDialogId(): string {
        return this.isStoryDialogActive() ? this.storyDialogIds[this.storyDialogIdx] : "";
    }

    startStoryDialog(seqKey: string, ids: readonly string[]): boolean {
        if (this.storyDialogCompleted[seqKey] === true || ids.length === 0) {
            return false;
        }
        if (!this.storyDialogEnabled || this.run.source === "debug") {
            this.storyDialogCompleted[seqKey] = true;
            return false;
        }
        this.storyDialogKey = seqKey;
        this.storyDialogIds = ids.slice();
        this.storyDialogIdx = 0;
        this.storyDialogElapsed = 0;
        this.emit("storyBeat", { beat: "story_dialog_start", key: seqKey, count: ids.length });
        return true;
    }

    advanceStoryDialog(): boolean {
        if (!this.isStoryDialogActive()) {
            return false;
        }
        if (this.storyDialogElapsed < 0.30) {
            return false;
        }
        this.storyDialogIdx += 1;
        this.storyDialogElapsed = 0;
        if (this.storyDialogIdx >= this.storyDialogIds.length) {
            const doneKey = this.storyDialogKey;
            this.storyDialogCompleted[doneKey] = true;
            this.storyDialogKey = "";
            this.storyDialogIds = [];
            this.storyDialogIdx = 0;
            this.storyDialogJustClosedT = 0.22;
            this.emit("storyBeat", { beat: "story_dialog_end", key: doneKey });
            return true;
        }
        this.emit("storyBeat", { beat: "story_dialog_next", key: this.storyDialogKey, idx: this.storyDialogIdx });
        return true;
    }

    /** 判定玩家是否处于北塔双折门可叩门热区（覆盖全门面纵深 d=-108..+68，避免长门前半段按 E 无响应）。 */
    isNearTowerDoor(): boolean {
        const t = this.room.story?.tower;
        if (this.room.key !== "tower" || t === undefined) {
            return false;
        }
        return Math.abs(this.player.x - t.doorX) <= 50
            && this.player.depth >= -108
            && this.player.depth <= 68;
    }

    /** 判定玩家是否处于北塔值夜桌前可长按交物热区（覆盖跨门槛触发对白后的全部室内站位，并与世界提示/触控大钮共用）。 */
    isNearTowerDesk(): boolean {
        if (this.room.key !== "tower") {
            return false;
        }
        const deskX = this.ox + TOWER_DESK.x + TOWER_DESK.w / 2;
        return Math.abs(this.player.x - deskX) <= 105
            && Math.abs(this.player.depth) <= 92
            && this.player.y < 36;
    }

    /** 片尾登记簿是否已定格满 8 秒且允许新按确认收页。 */
    towerEndReady(): boolean {
        const waitTicks = Math.max(0, TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS);
        return this.room.key === "tower"
            && this.phase === "tower-end"
            && this.phaseTick >= waitTicks
            && !this.towerEndMustRelease;
    }

    // —— 第三段工台与武器 ——
    /** 已装备的武器 id；标准铳之外由工台改制。 */
    equippedWeapon = "standard_gun";
    /** 工台视图：前端契约读这个对象，字段名与 fe/contract 对齐。 */
    readonly craftBench: CraftBenchView = {
        active: false,
        firstCraftDone: false,
        justCraftedTimer: 0,
        inventory: {},
        recipes: [],
        equippedWeapon: "standard_gun",
    };
    /** 工台制作的请求幂等表：同一 requestId 只结算一次。 */
    private handledCraftRequests: Record<string, boolean> = {};
    /** 工台前按 E 的触发半径。 */
    readonly benchReach = 48;
    /** 检查点快照：制前 / 制后各自恢复库存、装备与背负。 */
    private checkpointSnap: CheckpointSnap | undefined;
    /** 本段地上的掉落物（房间自带 + 敌人掉落）。 */
    pickups: Readonly<PickupSpec>[] = [];
    private rejectedPickupsInReach: Record<string, boolean> = {};
    /** 装填剩余拍；>0 时不能开火。 */
    reloadT = 0;
    /** 架在暴露轨段的残盾。 */
    bracedShield: { x: number; y: number; w: number; h: number; hp: number } | undefined;
    /** 本段目标已达成，等两人到出口。 */
    objectiveDone = false;
    /** 最近一次交互提示。 */
    hint = "";
    /** 进入本段的累计拍，HUD 用来算本段用时。 */
    roomStartTick = 0;
    /** 推车时的暴露伤害节拍。 */
    cartHitT = 0;
    cartExposed = false;

    // —— 正式剧情：跨房血量、过门锁线与风台演出 ——
    /** 已锁定的结局路线："child" / "soldier" / 空串=还没锁线。前端直接读。 */
    storyRoute: StoryRoute = "";
    /** 小满已安全过门、血量已锁存。锁线后重试与续读都不重算。 */
    storySettled = false;
    /** 殿后最后一拍伤害结算后的血量锁存；-1=未锁。 */
    hpAtGate = -1;
    maxHpAtGate = -1;
    /** 章节预览进入「城门·四十五秒」且选定负伤起手时，重试守点仍保留负伤血量。 */
    private gatePreviewHp = 0;
    /** 城门数满二十后只发一次 gateCountDone，防读档/跳拍越过精确 1440 卡死男主线。 */
    private gateCountDoneEmitted = false;
    /** 城门待就位期间撞到门洞软拦截线的提示冷却（拍）。 */
    private gateBarrierFlashCd = 0;
    /** 牵手长按已积累的有效拍；提前松手清零。 */
    handTicks = 0;
    /** 牵手需要的有效拍（只读，前端可用来画进度）。 */
    readonly handNeedTicks = GATE_HAND_TICKS;
    /** 数完那一刻已经按着 E 的不算「重新按住」，必须先松开。 */
    handArmed = false;
    /** 牵手已完成；台词只触发一次。 */
    handDone = false;
    lineSaid = false;
    /** 牵手演出完成，同行段全程牵手。 */
    tied = false;
    /** 同行段已走到高石阶前（下一段入口）。 */
    pathDone = false;
    /** 男主线：小满已背在背上。背负只有一套移动与受击碰撞，小满只更新背侧位置。 */
    carryOn = false;
    /** 第一段护送房已走到安全出口，交给下一段。 */
    escortDone = false;

    // —— 共同序章：P01/P02 与限时逃柜 ——
    /** 逃柜限时（秒）；前端按它算红晕与心跳。 */
    readonly escapeDuration = PROLOGUE_ESCAPE_TICKS / 60;
    /** 逃柜剩余时间（秒）；前端直接读，每拍由后端递减。 */
    escapeRemaining = 0;
    /** 逃柜失败次数；只影响演出重来，不写档案。 */
    escapeRetryCount = 0;
    /** 序章演出自己的拍计数器（wake/shadow/hide 各段）。 */
    introTick = 0;

    // —— 慢时连线换弹 ——
    /** 3×3 线盘开着：世界降到 1/4 速，只有每 4 个作答拍推进 1 个世界拍。 */
    reloadOpen = false;
    /** 已用掉的作答拍；240 拍 = 60 世界拍 = 4 秒。 */
    reloadAnswerTicks = 0;
    /** 盘开着期间实际推进的世界拍，给前端画外圈。 */
    reloadWorldTicks = 0;
    /** 当前路径（节点 id）；起点固定 0，画到 8 结算。 */
    reloadPath: number[] = [RELOAD_START];
    /** 已画好的枪机效果；下一次有效开火消费一次，之后回到普通。 */
    reloadPendingEffect: ReloadEffect = "";
    /** 这一房开盘次数，回放用来确认「重画不重新计时」。 */
    reloadTryCount = 0;

    // —— 男主线肉鸽折笺选卡与折戟小结（前端挂载时开启轻暂停，独立无头回放保持非阻塞） ——
    talentModalActive = false;
    useEscortDeathSummary = false;
    escortFailed = false;
    escortFailedTicks = 0;
    escortSummary: {
        roomKey: string;
        attempt: number;
        seed: number;
        equippedWeapon: string;
        segmentsCleared: number;
        ranks: Record<Talent, number>;
    } | undefined = undefined;
    private fieldWedgeSeq = 0;

    // —— B 档手感参数状态（土狼时间 / 跳跃与滑铲输入缓冲 / 变高跳追踪） ——
    private coyoteT = 0;
    private jumpBufT = 0;
    private bufferedJumpReleased = false;
    private playerJumped = false;
    private jumpCutActive = false;

    private isPaused = false;
    get paused(): boolean { return this.isPaused; }
    set paused(value: boolean) {
        this.isPaused = value;
        if (value) this.jumpBufT = 0;
    }
    /** 累计模拟步，用来做与帧率无关的计时。 */
    ticks = 0;
    /** 当前窗口的像素视口，绘制前算一次。 */
    view: Viewport = { zoom: 1, ox: 0, oy: 0 };
    /** 本段在世界地图里的偏移；room 数据还是段内坐标时用它换算。 */
    ox = 0;
    /** 准星在画布上的位置（局部、左下原点），由 app 每帧写入。 */
    aimX = 0;
    aimY = 0;
    /** 最近一次绘制的画布尺寸，供屏幕↔世界换算。 */
    viewW = 0;
    viewH = 0;
    /** 可选的高清前端屏幕→世界反算钩子；未挂接时回退到 320×180 像素画布反算，不破坏既有验收脚本。 */
    worldMapper: ((sx: number, sy: number) => { x: number; y: number }) | undefined;
    /** 真 3D 相机屏幕→世界射线回调（游戏坐标系下 z = depth）；挂接后射击与准星全面启用真 3D 射线求交。 */
    rayMapper?: (sx: number, sy: number) => AimRay3D;
    /** 独立演练关（tutorial）实时目标与信标快照（仅在 room.key === "tutorial" 时存在）。 */
    tutorialGuide: TutorialGuideSnapshot | undefined;
    tutorialDirector: TutorialDirector | undefined;

    constructor(room: RoomSpec, resume?: { checkpoint: number }, run?: RunState) {
        // 段内坐标 → 世界坐标。房间数据里的锚点保持不变，Play 内部一律读世界坐标。
        this.ox = room.originX;
        this.room = withOrigin(room);
        const wr = this.room;
        this.run = run ?? createRun();
        this.inventory = this.run.inventory;
        this.archive = this.run.archive;
        const story = this.run.story;
        const savedEq = story.equippedWeapon;
        if (savedEq === ARTIFACT_WEAPON_ID && this.archive.artifactOwned) {
            this.equippedWeapon = ARTIFACT_WEAPON_ID;
        } else if (savedEq === "standard_gun" || (savedEq !== "" && savedEq === story.craftedWeapon)) {
            this.equippedWeapon = savedEq;
        } else {
            this.equippedWeapon = story.craftedWeapon === "" ? "standard_gun" : story.craftedWeapon;
        }
        this.isCampaign = wr.campaign !== undefined;
        this.storyDialogEnabled = (wr.key === "city_night" || wr.key === "north_road") && this.run.source !== "debug";
        this.wellX = wr.key === "prologue" ? 430 : 80;
        this.wellDepth = wr.key === "prologue" ? 0 : 56;
        this.cam = { x: (wr.minX + wr.maxX) / 2, y: wr.height / 2 };
        this.buildWorld();
        this.buildKegs();
        // 周戍段（序章/街道/检查站/城门/无缝夜城/北山道）操控周戍；其余路段操控小满。
        // 男主线背着妹妹进城外时仍控周戍：出入口同一间房，操控权按已锁路线分。
        const lockedRoute = this.run.story === undefined ? "" : this.run.story.route;
        // 男主线背着妹妹进城外与北塔时仍控周戍；北塔团圆线小满作为 partner 站立身侧。
        const soldierRoom = (wr.key === "outside" || wr.key === "tower") && lockedRoute === "soldier";
        this.childMode = !soldierRoom
            && (wr.key === "outside" || wr.key === "village" || wr.key === "forest" || wr.key === "tower");
        const soloRoom = wr.key === "museum";
        if (wr.key === "city_night") {
            this.player = {
                x: wr.minX + 80, y: 0, depth: 0, depthSpeed: 0, vx: 0, vy: 0,
                w: SOLDIER_W, h: SOLDIER_H, onGround: true, facing: 1, crouch: false, rollT: 0, covered: false, alive: true,
            };
            this.partner = {
                x: wr.minX + 300, y: 0, depth: 0, depthSpeed: 0, vx: 0, vy: 0,
                w: CHILD_W, h: CHILD_H, onGround: true, facing: 1, crouch: true, rollT: 0, covered: false, alive: true,
            };
        } else {
            const playerIdx = wr.key === "checkpoint" ? 1 : 0;
            const partnerIdx = soloRoom ? -1 : (wr.key === "checkpoint" ? 0 : (this.childMode ? -1 : 1));
            this.player = makeActor(wr, playerIdx);
            this.partner = makeActor(wr, partnerIdx);
        }
        this.phase = phaseOf(wr.key);
        if (soloRoom) {
            // 章节直达重温博物馆一律从玻璃柜前完整起播，绝不读/写正式档 museumPhase。
            if (this.run.source === "chapter") {
                this.phase = "museum-cabinet";
            } else {
                // 馆内进度随档案走：退出应用后从同一步续读。
                const mp = this.archive.museumPhase;
                this.phase = mp === "hall_walk" ? "museum-hall"
                    : mp === "lamp_turn" ? "museum-lamp"
                        : mp === "return_cabinet" ? "museum-return"
                            : mp === "done" ? "museum-done" : "museum-cabinet";
            }
        }
        if (wr.story !== undefined) {
            this.dogX = wr.story.dog === undefined ? 0 : wr.story.dog.x0;
        }
        this.dogDepth = DOG_DEPTH;
        this.dogTargetDepth = DOG_DEPTH;
        this.cam.x = this.player.x;
        this.cam.y = this.player.y + CAM_LOOK_UP;
        this.cartAxle = wr.cart.startX;
        this.escort = new Escort(safeAnchorX(wr.marks));
        this.scavX = wr.scavenger !== undefined ? wr.scavenger.x0 : 0;
        this.scavDepth = SCAVENGER_DEPTH;
        this.scavTargetDepth = SCAVENGER_DEPTH;
        if (this.isCampaign) {
            this.setupCampaign();
        } else {
            this.buildEnemies();
            if (wr.key === "city_night") {
                this.setupCityNightProps();
            }
        }
        // 重试/复演：洞后检查点已提交则车已在 432 落窝，小满回到洞后。
        if (resume !== undefined && resume.checkpoint > 0) {
            this.checkpoint = resume.checkpoint;
            if (this.room.key === "outside" && resume.checkpoint >= 380) {
                this.cartAxle = this.room.cart.endX;
                this.cartDocked = true;
                // 恢复到下层洞后安全点：脚踩地面 y=0、站 380（还没到 388 的切线）。
                // 车轴同步到 432，松键空转也不会自己进村，得自己走过 388。
                this.player.x = this.ox + 380;
                this.player.y = 0;
                this.player.vy = 0;
                this.player.onGround = true;
                this.cam.x = this.player.x;
                this.cam.y = this.player.y + CAM_LOOK_UP;
            }
        }
        this.restoreStory();
        if (wr.key === "tutorial") {
            this.tutorialDirector = new TutorialDirector();
            this.tutorialDirector.init(this);
        }
    }

    /** 演练关辅助接口：切回周戍控制并定位。 */
    enterTutorialSoldierStep(x: number, partnerX: number): void {
        if (this.childMode) {
            this.swapToSoldier(x, partnerX);
            return;
        }
        this.player.alive = true;
        this.player.x = this.ox + x;
        this.player.y = 0;
        this.player.depth = 0;
        this.player.vx = 0;
        this.player.vy = 0;
        this.player.onGround = true;
        this.player.crouch = false;
        this.player.h = SOLDIER_H;
        this.player.facing = 1;
        this.player.rollT = 0;
        this.rollInvulnT = 0;
        this.projectiles = [];
        this.partner.alive = true;
        this.partner.x = this.ox + partnerX;
        this.partner.y = 0;
        this.partner.depth = 0;
        this.partner.vx = 0;
        this.partner.vy = 0;
        this.partner.crouch = false;
        this.partner.h = CHILD_H;
        resetNavState(this.partnerNav);
        this.partnerFollowFacing = this.player.facing;
        this.partnerFacingHold = 0;
        this.cam.x = this.player.x;
    }

    /** 演练关辅助接口：切至小满控制并定位。 */
    enterTutorialChildStep(x: number): void {
        if (!this.childMode) {
            this.swapToChild(x);
            return;
        }
        this.player.alive = true;
        this.player.x = this.ox + x;
        this.player.y = 0;
        this.player.depth = 0;
        this.player.vx = 0;
        this.player.vy = 0;
        this.player.onGround = true;
        this.player.crouch = false;
        this.player.h = CHILD_H;
        this.player.facing = 1;
        this.player.rollT = 0;
        this.rollInvulnT = 0;
        this.projectiles = [];
        this.cam.x = this.player.x;
    }

    /** 演练关辅助接口：生成靶标或演练火器手。 */
    spawnTutorialEnemy(x: number, depth: number, kind: "gunner" | "target"): void {
        this.enemies.push({
            x: this.ox + x,
            y: 0,
            depth,
            w: 26,
            h: 84,
            alive: true,
            hitT: 0,
            warnT: 0,
            fireCd: kind === "gunner" ? 45 : 999999,
            kind,
        });
    }

    /**
     * 从跨房快照恢复正式剧情的血量、路线与演出阶段。
     *
     * 新房一律不得满血重算：run.story 里带着周戍的 hp/maxHp。
     * 门房若已锁线，则按快照回到数数 / 等牵手 / 已牵手的对应拍，
     * 让 R 重试与菜单续读都不必重打 45 秒守点。
     */
    // ==================== 第三段工台与武器 ====================

    /** 配方视图：后端是配方的唯一状态，前端只读这份派生视图。 */
    private recipeViews(): CraftBenchView["recipes"] {
        const out: CraftBenchView["recipes"] = [];
        let i = 0;
        for (i = 0; i < CRAFT_RECIPES.length; i++) {
            const r: RecipeSpec = CRAFT_RECIPES[i];
            const cost: Record<string, number> = {};
            if (r.cost.wood !== undefined) {
                cost["wood"] = r.cost.wood;
            }
            if (r.cost.bell !== undefined) {
                cost["bell"] = r.cost.bell;
            }
            out.push({
                id: r.id,
                name: r.name,
                desc: r.desc,
                enhancedEffect: r.enhancedEffect,
                cost: cost,
                crafted: this.run.story.craftedWeapon === r.id,
            });
        }
        // 双通关井底取得「时间穿梭器」后，工台额外开放装备入口（零耗料、已持有），驱动男主线轨迹残影。
        if (this.archive.artifactOwned) {
            out.push({
                id: ARTIFACT_WEAPON_ID,
                name: weaponNameOf(ARTIFACT_WEAPON_ID),
                desc: "井底拾取彩蛋 · 男主线移动留下冷白微金轨迹残影",
                enhancedEffect: "light",
                cost: {},
                crafted: true,
            });
        }
        return out;
    }

    /** 工台视图每帧跟随运行态：材料、装备、配方已做标记。 */
    private syncCraftBench(): void {
        const view = this.craftBench;
        const inv = this.run.inventory;
        view.inventory = { wood: inv.wood, bell: inv.bell, scrap: inv.scrap, wedge: inv.wedge, ammo: inv.ammo };
        view.recipes = this.recipeViews();
        view.equippedWeapon = this.equippedWeapon;
        view.firstCraftDone = this.run.story.craftedWeapon !== "";
        if (view.justCraftedTimer > 0) {
            view.justCraftedTimer = Math.max(0, view.justCraftedTimer - STEP);
        }
    }

    inCraftBenchReach(): boolean {
        const x = this.player.x - this.room.minX;
        if (this.craftBench.active || this.player.y >= 60) {
            return false;
        }
        if (this.room.key === "escort3") {
            return x >= 472 && x <= 710;
        }
        if (this.room.key === "north_road") {
            return x >= 2472 && x <= 2720;
        }
        return false;
    }

    /** 走到工台按 E：放下小满，开面板。安全区不刷敌兵。 */
    openCraftBench(): void {
        if ((this.room.key !== "escort3" && this.room.key !== "north_road") || this.craftBench.active) {
            return;
        }
        this.jumpBufT = 0;
        this.craftBench.active = true;
        this.carryOn = false;
        this.run.story.carry = false;
        this.player.vx = 0;
        this.player.vy = 0;
        this.craftBench.justCraftedTimer = 0;
        this.syncCraftBench();
        this.flashSet("放下小满 · 工台按 E 选一件改制", 1.6);
        this.log("开工台");
        this.emit("benchOpen", {
            recipes: this.craftBench.recipes.map((r) => r.id),
            inventory: this.craftBench.inventory,
            carry: this.carryOn,
        });
    }

    /** 关面板离站：重新背起小满，材料不足/未选也不拦路；工台后随即展开与刚改制武器联动的本领抽卡。 */
    closeCraftBench(): void {
        if (!this.craftBench.active) {
            return;
        }
        this.craftBench.active = false;
        this.craftBench.justCraftedTimer = 0;
        this.carryOn = true;
        this.run.story.carry = true;
        this.flashSet("重新背起小满 · 往山道", 1.4);
        this.log("离站背起");
        this.emit("benchClose", { equipped: this.equippedWeapon, crafted: this.run.story.craftedWeapon });
        if (this.room.key === "north_road" && this.storyRoute === "soldier") {
            this.triggerNorthRoadDraft("north_road_b");
        } else if (this.room.key === "escort3" && this.storyRoute === "soldier") {
            this.triggerDeferredEscort3Draft();
        }
    }

    /** 北山道 3 段肉鸽构筑抽卡：A 段（石阶背起）、B 段（工台离站/越棚）、C 段（危崖破晓）各触发 1 次三选一筹签。 */
    triggerNorthRoadDraft(segKey: "north_road_a" | "north_road_b" | "north_road_c"): boolean {
        if (this.room.key !== "north_road" || this.storyRoute !== "soldier" || this.run.finished) {
            return false;
        }
        const flagKey = "draft_" + segKey;
        if (this.run.story.segments[flagKey] === true) {
            return false;
        }
        if (this.run.story.talents === undefined) {
            this.run.story.talents = createStoryTalents(this.run.seed, 1);
        }
        const st = this.run.story.talents;
        this.run.story.segments[flagKey] = true;
        st.deferred = true;
        draftTalentOffers(st, segKey, this.equippedWeapon);
        if (this.useEscortDeathSummary && st.offers.length > 0) {
            this.jumpBufT = 0;
            this.talentModalActive = true;
        }
        this.sessionDirty = true;
        return st.offers.length > 0;
    }

    /** 第三段安全工台/北山道避风棚后置抽卡：确保玩家先选定引路灯铳/回声铳，再据此加权抽取 3 选 1 本领。 */
    triggerDeferredEscort3Draft(): boolean {
        const key = this.room.key;
        if (key === "north_road") {
            return this.triggerNorthRoadDraft("north_road_b");
        }
        if (key !== "escort3" || this.storyRoute !== "soldier" || this.run.finished) {
            return false;
        }
        if (this.run.story.talents === undefined) {
            this.run.story.talents = createStoryTalents(this.run.seed, 1);
        }
        const st = this.run.story.talents;
        if (!st.deferred && st.room === key) {
            return false;
        }
        draftTalentOffers(st, key, this.equippedWeapon);
        if (this.useEscortDeathSummary && st.offers.length > 0) {
            this.jumpBufT = 0;
            this.talentModalActive = true;
        }
        this.sessionDirty = true;
        return st.offers.length > 0;
    }

    /** 前端绑定房间时打开折笺选卡轻暂停（若本段仍有未选本领）。 */
    openTalentDraft(): void {
        if (this.getStoryTalentOffers().length > 0 && !this.craftBench.active && !this.escortFailed) {
            this.jumpBufT = 0;
            this.talentModalActive = true;
        }
    }

    /**
     * 制作一份配方：扣一份材料、产出一件、自动装备。
     * 同一 requestId 只结算一次；缺料、已做过或被顶替都只回拒绝。
     */
    craftAtBench(recipeId: string, requestId: string): boolean {
        if (!this.craftBench.active || this.handledCraftRequests[requestId] === true) {
            return false;
        }
        const recipe = findRecipe(recipeId);
        if (recipe === undefined || this.run.story.craftedWeapon !== "") {
            this.flashSet(this.run.story.craftedWeapon === "" ? "没有这件配方" : "这一件已经做了 · 只能二选一", 1.4);
            this.emit("benchRejected", { recipeId: recipeId, reason: this.run.story.craftedWeapon === "" ? "unknown" : "crafted" });
            return false;
        }
        const missing = missingMaterials(this.run.inventory, recipe);
        if (missing.length > 0) {
            this.flashSet("缺料 · " + missing.join(" / "), 1.6);
            this.emit("benchRejected", { recipeId: recipeId, reason: "materials", missing: missing });
            return false;
        }
        payMaterials(this.run.inventory, recipe);
        this.handledCraftRequests[requestId] = true;
        this.run.story.craftedWeapon = recipe.id;
        this.run.story.equippedWeapon = recipe.id;
        this.equippedWeapon = recipe.id;
        this.sessionDirty = true;
        this.craftBench.justCraftedTimer = this.craftBench.firstCraftDone ? 0.45 : 1.0;
        this.craftBench.firstCraftDone = true;
        this.syncCraftBench();
        this.flashSet("改制完成 · " + recipe.name + " · 已装备", 2.0);
        this.log("改制 " + recipe.id);
        this.emit("benchCraft", {
            recipeId: recipe.id,
            weapon: recipe.id,
            effect: recipe.enhancedEffect,
            wood: this.run.inventory.wood,
            bell: this.run.inventory.bell,
        });
        return true;
    }

    /** 换装：允许标准铳、工台已改制武器，以及双通关取得的时间穿梭器。 */
    equipWeapon(weaponId: string): boolean {
        const artifactOk = isArtifactWeaponId(weaponId) && this.archive.artifactOwned;
        const normalizedId = artifactOk ? ARTIFACT_WEAPON_ID : weaponId;
        if (normalizedId !== "standard_gun" && this.run.story.craftedWeapon !== normalizedId && !artifactOk) {
            this.emit("benchRejected", { recipeId: weaponId, reason: "unknown" });
            return false;
        }
        this.equippedWeapon = normalizedId;
        this.run.story.equippedWeapon = normalizedId;
        this.sessionDirty = true;
        this.syncCraftBench();
        this.flashSet("已装备 " + weaponNameOf(normalizedId), 1.0);
        this.emit("benchEquip", { weapon: normalizedId });
        return true;
    }

    /** 男主线快捷切换「时间穿梭器」彩蛋装备（需已从井底拾取）。 */
    toggleArtifactWeapon(): boolean {
        if (!this.archive.artifactOwned || this.childMode) {
            return false;
        }
        if (this.equippedWeapon === ARTIFACT_WEAPON_ID) {
            const fallback = this.run.story.craftedWeapon !== "" ? this.run.story.craftedWeapon : "standard_gun";
            return this.equipWeapon(fallback);
        }
        return this.equipWeapon(ARTIFACT_WEAPON_ID);
    }

    /** 导出当前局中存档快照（供 app.ts 写入 watch-save/session.txt）。 */
    exportSession(): SessionSave {
        this.syncStory();
        const story = this.run.story;
        const inv = this.run.inventory;
        const taken: string[] = [];
        for (const k in this.run.taken) {
            if (this.run.taken[k] === true) {
                taken.push(k);
            }
        }
        const segments: string[] = [];
        for (const k in story.segments) {
            if (story.segments[k] === true) {
                segments.push(k);
            }
        }
        const props: string[] = [];
        for (const k in this.run.props) {
            const st = this.run.props[k];
            if (st !== undefined) {
                props.push(
                    k
                    + ":" + (st.broken ? "1" : "0")
                    + ":" + Math.round(st.hp)
                    + ":" + (st.wedge ? "1" : "0")
                    + ":" + (st.revealed === true ? "1" : "0"),
                );
            }
        }
        const talentRanks: string[] = [];
        if (story.talents !== undefined) {
            let ti = 0;
            for (ti = 0; ti < ALL_TALENTS.length; ti++) {
                const tid = ALL_TALENTS[ti];
                const rk = story.talents.ranks[tid] ?? 0;
                if (rk > 0) {
                    talentRanks.push(tid + ":" + rk);
                }
            }
        }
        return {
            // 小结停在倒地房间，续读从新一轮 north_road 起点开始。
            roomKey: this.escortFailed ? "north_road" : this.room.key,
            checkpoint: this.escortFailed ? 0 : this.checkpoint,
            seed: this.run.seed,
            route: story.route,
            hp: story.hp,
            maxHp: story.maxHp,
            hpAtGate: story.hpAtGate,
            maxHpAtGate: story.maxHpAtGate,
            settled: story.settled,
            phase: this.phase,
            countTick: story.countTick,
            phaseTick: story.phaseTick,
            handTicks: story.handTicks,
            handDone: story.handDone,
            lineSaid: story.lineSaid,
            tied: story.tied,
            carry: story.carry,
            escortDone: story.escortDone,
            craftedWeapon: story.craftedWeapon,
            equippedWeapon: this.equippedWeapon,
            wood: inv.wood,
            bell: inv.bell,
            scrap: inv.scrap,
            wedge: inv.wedge,
            ammo: inv.ammo,
            shield: inv.shield,
            pass: inv.pass,
            quickbelt: inv.quickbelt,
            taken,
            segments,
            cartAxle: this.cartAxle,
            cartDocked: this.cartDocked,
            campaignRoute: this.run.route,
            joined: this.run.joined,
            c1Latch: this.run.c1Latch,
            c2Latch: this.run.c2Latch,
            talentSeed: story.talents !== undefined ? story.talents.randomState : 0,
            talentRoom: story.talents !== undefined ? story.talents.room : "",
            talentOffers: story.talents !== undefined ? story.talents.offers.slice() : [],
            talentRanks,
            escortAttempt: story.talents !== undefined ? story.talents.attempt : 1,
            escortVariant: story.talents !== undefined ? story.talents.variant : 0,
            talentDeferred: story.talents !== undefined ? story.talents.deferred : false,
            talentVitality: story.talents !== undefined ? story.talents.ranks.vitality : 0,
            talentReload: story.talents !== undefined ? story.talents.ranks.focus : 0,
            talentGuard: story.talents !== undefined ? story.talents.ranks.guard : 0,
            talentCraft: story.talents !== undefined ? story.talents.ranks.salvage : 0,
            props,
            playerX: this.escortFailed ? undefined : this.player.x,
            playerY: this.escortFailed ? undefined : this.player.y,
            playerDepth: this.escortFailed ? undefined : this.player.depth,
            partnerX: this.escortFailed || !this.partner.alive ? undefined : this.partner.x,
            partnerY: this.escortFailed || !this.partner.alive ? undefined : this.partner.y,
            partnerDepth: this.escortFailed || !this.partner.alive ? undefined : this.partner.depth,
            bracedShieldHp: this.bracedShield !== undefined ? this.bracedShield.hp : 0,
            gateTick: this.gateTick,
            gateEnemies: this.phase === "gate-hold" ? this.enemies.map(e =>
                ({ x: e.x, alive: e.alive, warnT: e.warnT, fireCd: e.fireCd })) : undefined,
            gateInvuln: this.isGateLike() ? this.invulnT : 0,
            gateFailCount: this.gateFailCount,
            gateNeedConfirm: this.gateNeedConfirm,
            hasBottle: this.hasBottle,
            villagePassed: this.passed,
        };
    }

    /** 章节负伤预览进城门时记录的起手血量；0 表示正常满血起手。 */
    getGatePreviewHp(): number {
        return this.gatePreviewHp;
    }

    /** 城门守点：小满是否已到达门洞等待点附近。 */
    isGatePartnerReady(): boolean {
        const g = this.room.story?.gate;
        return g !== undefined && this.partner.alive && Math.abs(this.partner.x - g.waitX) <= 60;
    }

    /** 城门守点：角色是否已进入左侧绞盘操作带（含绞盘左右与台顶）。 */
    isNearGateWinchZone(a: Actor = this.player): boolean {
        const g = this.room.story?.gate;
        if (g === undefined) {
            return false;
        }
        const leftBound = Math.max(this.ox + 15, g.winchX - 103);
        return a.x >= leftBound && a.x <= g.winchX + 64 && a.y <= 64;
    }

    /** 城门守点：是否同时处于左侧绞盘操作带与中道纵深（自动开局条件）。 */
    isAtGateWinch(a: Actor = this.player): boolean {
        return this.isNearGateWinchZone(a) && inReachDepth(a.depth);
    }

    /** 将角色放到目标坐标并确保不嵌入任何活跃碰撞盒（供读档、重试与卡位兜底复用）。 */
    placeActorSafely(a: Actor, x: number, y: number, depth: number): void {
        const half = a.w / 2;
        const road = this.room.depth;
        a.x = Math.max(this.room.minX + half, Math.min(this.room.maxX - half, x));
        a.y = Math.max(0, y);
        a.depth = road === undefined ? 0 : Math.max(road.min, Math.min(road.max, depth));
        a.vx = 0;
        a.vy = 0;
        a.depthSpeed = 0;
        for (let i = 0; i < this.floors.length; i++) {
            const f = this.floors[i];
            if (f.y1 > 0 && a.x + half > f.x0 && a.x - half < f.x1
                && overlapsDepth(a.depth, f.depth, ACTOR_DEPTH_HALF)
                && a.y < f.y1 && f.y1 - a.y <= 3) {
                a.y = f.y1;
                a.onGround = true;
            }
        }
        // 北塔值夜桌：保留读档契约，落入桌内时统一退回桌前可交物边缘。
        if (this.room.key === "tower" && a.y < TOWER_DESK.y + TOWER_DESK.h
            && overlapsDepth(a.depth, TOWER_DESK.depth, ACTOR_DEPTH_HALF)) {
            const deskL = this.ox + TOWER_DESK.x;
            const deskR = deskL + TOWER_DESK.w;
            if (a.x + half > deskL && a.x - half < deskR) {
                a.x = Math.max(this.room.minX + half, deskL - half);
            }
        }
        // 空村暗渠侧壁：保留旧档兼容契约，卡入侧壁时沿纵深推出暗渠前缘。
        if (this.room.key === "village") {
            for (let i = 0; i < CULVERT_WALLS.length; i++) {
                const w = CULVERT_WALLS[i];
                const left = this.ox + w.x;
                const right = left + w.w;
                if (a.x + half > left && a.x - half < right && a.y < w.y + w.h
                    && overlapsDepth(a.depth, w.depth, ACTOR_DEPTH_HALF)) {
                    a.depth = CULVERT.front - ACTOR_DEPTH_HALF;
                    break;
                }
            }
        }
        const overlapsSolid = (cx: number, cy: number, ch: number, cd: number): Box | undefined => {
            for (let i = 0; i < this.boxes.length; i++) {
                const b = this.boxes[i];
                if (b.passable === true || b.broken === true || b.hidden === true || b.soft === true) {
                    continue;
                }
                if (cx + half <= b.x0 || cx - half >= b.x1) {
                    continue;
                }
                if (cy + ch <= b.y0 + 0.001 || cy >= b.y1 - 0.001) {
                    continue;
                }
                if (!overlapsDepth(cd, b.depth, ACTOR_DEPTH_HALF)) {
                    continue;
                }
                return b;
            }
            return undefined;
        };
        const minX = this.room.minX + half;
        const maxX = this.room.maxX - half;
        const isChildActor = a.w === CHILD_W;
        for (let iter = 0; iter < 4; iter++) {
            const b = overlapsSolid(a.x, a.y, a.h, a.depth);
            if (b === undefined) {
                break;
            }
            if (isChildActor && b.y0 >= a.y + CHILD_CROUCH_H && !a.crouch) {
                a.crouch = true;
                a.h = CHILD_CROUCH_H;
                continue;
            }
            const candidates: Array<{ x: number; depth: number; cost: number }> = [];
            const pushCandidate = (cx: number, cd: number): void => {
                if (cx < minX || cx > maxX) return;
                if (road !== undefined && (cd < road.min || cd > road.max)) return;
                if (overlapsSolid(cx, a.y, a.h, cd) !== undefined) return;
                candidates.push({ x: cx, depth: cd, cost: Math.abs(cx - a.x) + Math.abs(cd - a.depth) });
            };
            pushCandidate(b.x0 - half, a.depth);
            pushCandidate(b.x1 + half, a.depth);
            if (road !== undefined && b.depth !== undefined) {
                pushCandidate(a.x, b.depth.min - ACTOR_DEPTH_HALF);
                pushCandidate(a.x, b.depth.max + ACTOR_DEPTH_HALF);
            }
            if (candidates.length > 0) {
                candidates.sort((u, v) => u.cost - v.cost);
                a.x = candidates[0].x;
                a.depth = candidates[0].depth;
                break;
            }
            const leftX = b.x0 - half;
            const rightX = b.x1 + half;
            const canLeft = leftX >= minX;
            const canRight = rightX <= maxX;
            if (canLeft && (!canRight || Math.abs(leftX - a.x) <= Math.abs(rightX - a.x))) {
                a.x = leftX;
            } else if (canRight) {
                a.x = rightX;
            } else if (road !== undefined && b.depth !== undefined) {
                const frontD = b.depth.min - ACTOR_DEPTH_HALF;
                const backD = b.depth.max + ACTOR_DEPTH_HALF;
                if (frontD >= road.min) a.depth = frontD;
                else if (backD <= road.max) a.depth = backD;
                else break;
            } else {
                break;
            }
        }
        const ground = this.groundAt(a.x, a.y + 0.5, half, a.depth, 0);
        if (a.y <= ground + 0.5) {
            a.y = Math.max(0, ground);
            a.onGround = true;
        } else {
            a.onGround = false;
        }
    }

    /** 读档恢复战役房已架起的残盾（与架盾时的碰撞盒一致）。 */
    restoreBracedShield(hp: number): void {
        if (!this.isCampaign || hp <= 0) {
            return;
        }
        const p = this.player;
        const bx = p.x + p.facing * 26;
        this.bracedShield = { x: bx, y: p.y, w: 30, h: 64, hp };
        const existing = this.boxes.find((b) => b.id === "braced_shield");
        if (existing !== undefined) {
            existing.x0 = bx - 15;
            existing.x1 = bx + 15;
            existing.y0 = p.y;
            existing.y1 = p.y + 64;
            existing.broken = false;
            existing.hidden = false;
        } else {
            this.boxes.push({
                x0: bx - 15, x1: bx + 15,
                y0: p.y, y1: p.y + 64, depth: { min: -46, max: 46 }, label: "架起的残盾", id: "braced_shield",
                soft: true,
            });
        }
    }

    /** 读档落点离巡逻追逐 NPC 过近时把 NPC 推到巡逻远端，避免切入首帧秒抓。 */
    protectResumeNpcOverlap(): void {
        if (this.room.key === "village" && this.room.scavenger !== undefined) {
            const s = this.room.scavenger;
            if (Math.abs(this.player.x - this.scavX) < 110) {
                const dist0 = Math.abs(this.player.x - s.x0);
                const dist1 = Math.abs(this.player.x - s.x1);
                this.scavX = dist0 >= dist1 ? s.x0 : s.x1;
                this.scavDir = dist0 >= dist1 ? 1 : -1;
                this.scavDepth = SCAVENGER_DEPTH;
                this.scavTargetDepth = SCAVENGER_DEPTH;
                this.scavVx = 0;
                this.scavDepthSpeed = 0;
                this.scavState = "patrol";
                this.scavSee = 0;
                this.scavChase = false;
                this.scavT = 0;
                resetNavState(this.scavNav);
            }
        }
        if (this.room.key === "forest" && this.room.story?.dog !== undefined) {
            const dog = this.room.story.dog;
            if (Math.abs(this.player.x - this.dogX) < 140) {
                const dist0 = Math.abs(this.player.x - dog.x0);
                const dist1 = Math.abs(this.player.x - dog.x1);
                this.dogX = dist0 >= dist1 ? dog.x0 : dog.x1;
                this.dogDir = dist0 >= dist1 ? 1 : -1;
                this.dogDepth = DOG_DEPTH;
                this.dogTargetDepth = DOG_DEPTH;
                this.dogVx = 0;
                this.dogDepthSpeed = 0;
                this.dogState = "patrol";
                this.dogT = 0;
                resetNavState(this.dogNav);
            }
        }
    }

    /**
     * 前端结构化意图入口：换弹、工台制作/装备/关面板、风台牵手长按、水井与博物馆全步交互。
     * fe/contract.ts 的 forwardLiveIntent 优先调用它；为键鼠/触屏/网页/安卓提供统一入口。
     */
    submitFeIntent(intent: { kind: string; [key: string]: unknown }): boolean {
        const kind = intent === undefined ? "" : intent.kind;
        if (kind === "gateReunionHold") {
            if (!this.isGateLike() || (this.phase !== "gate-wait" && this.phase !== "gate-count")) {
                return false;
            }
            const holding = intent.holding === true;
            this.intentGateReunionHold = holding;
            if (!holding && this.phase === "gate-wait") {
                if (this.handTicks > 0) {
                    this.emit("handRelease", { handTicks: this.handTicks, handNeedTicks: GATE_HAND_TICKS });
                }
                this.handTicks = 0;
                this.handArmed = true;
            }
            return true;
        }
        if (kind === "reloadOpen") {
            const camp = this.room.campaign;
            if (camp === undefined || camp.reloadPuzzle !== true || this.reloadOpen) {
                return false;
            }
            this.beginReload();
            return this.reloadOpen;
        }
        if (kind === "reloadPathPreview") {
            const path = intent.path;
            return typeof path === "object" && path !== undefined && Array.isArray(path);
        }
        if (kind === "reloadTapNode") {
            const node = intent.node;
            if (typeof node === "number") {
                this.reloadTapNode(node);
                return true;
            }
            return false;
        }
        if (kind === "reloadPathCommit") {
            const path = intent.path;
            if (typeof path === "object" && path !== undefined && Array.isArray(path)) {
                const list = path as number[];
                let i = 0;
                for (i = 0; i < list.length; i++) {
                    if (i === 0 && list[i] === RELOAD_START) {
                        continue;
                    }
                    this.reloadTapNode(list[i]);
                }
                return true;
            }
            return false;
        }
        if (kind === "reloadCancel") {
            this.closeReloadPuzzle();
            return true;
        }
        if (kind === "reloadUseAmmo") {
            return this.useAmmoPack();
        }
        if (kind === "craftSubmit") {
            const recipeId = intent.recipeId;
            const requestId = intent.requestId;
            if (typeof recipeId === "string" && typeof requestId === "string") {
                return this.craftAtBench(recipeId, requestId);
            }
            return false;
        }
        if (kind === "craftEquip") {
            const weaponId = intent.weaponId;
            if (typeof weaponId === "string") {
                return this.equipWeapon(weaponId);
            }
            return false;
        }
        if (kind === "craftClose") {
            this.closeCraftBench();
            return true;
        }
        if (kind === "chooseTalent") {
            const slot = intent.slot;
            if (typeof slot === "number") {
                return this.chooseTalent(slot);
            }
            return false;
        }
        if (kind === "wellPick") {
            return this.pickWell();
        }
        if (kind === "museumInteract") {
            const target = typeof intent.target === "string" ? intent.target : "";
            if (target === "well_pickup" || target === "well") {
                return this.pickWell();
            }
            if (this.room.key !== "museum") {
                return false;
            }
            return this.triggerMuseumIntent(target);
        }
        return false;
    }

    /** 结构化意图推进博物馆单步交互（与实体 E 键共享同一套校验与写档逻辑，并同时兼容前端 E01/E02 别名）。 */
    private triggerMuseumIntent(target: string): boolean {
        const mu = this.room.story === undefined || this.room.story.museum === undefined
            ? { cabinetX: 200, hallX: 900, lampX: 1250, exitX: 1360 }
            : this.room.story.museum;
        const atCase = this.player.x <= this.ox + mu.cabinetX + 60;
        const nearLamp = this.player.x >= this.ox + mu.lampX - 72;
        if (this.phase === "museum-cabinet") {
            if (target === "enter_hall" || ((target === "" || target === "cabinet" || target === "weapon_case") && atCase)) {
                this.pendingMuseumIntentTarget = "cabinet";
                return true;
            }
        }
        if (this.phase === "museum-hall") {
            if ((target === "lamp_turn" || target === "lamp" || target === "west_lamp") && nearLamp) {
                this.pendingMuseumIntentTarget = "lamp_direct";
                return true;
            }
            if ((target === "" || target === "hall" || target === "corridor") && this.player.x >= this.ox + mu.hallX) {
                this.pendingMuseumIntentTarget = "hall";
                return true;
            }
        }
        if (this.phase === "museum-lamp"
            && (target === "" || target === "lamp" || target === "west_lamp" || target === "lamp_turn")
            && nearLamp) {
            this.pendingMuseumIntentTarget = "lamp";
            return true;
        }
        if (this.phase === "museum-return") {
            if (target === "begin_return_cabinet"
                || ((target === "" || target === "return_cabinet" || target === "cabinet" || target === "return") && atCase)) {
                this.pendingMuseumIntentTarget = "return_cabinet";
                return true;
            }
        }
        if (this.phase === "museum-done" && (target === "" || target === "return_cabinet" || target === "return")) {
            this.pendingMuseumIntentTarget = "done";
            return true;
        }
        return false;
    }

    /** 检查点快照：踩到 kind 0 标记时把库存、装备、已改制与背负整份记下。 */
    private captureCheckpoint(id: number): void {
        const inv = this.run.inventory;
        this.checkpointSnap = {
            id: id,
            wood: inv.wood,
            bell: inv.bell,
            scrap: inv.scrap,
            wedge: inv.wedge,
            ammo: inv.ammo,
            shield: inv.shield,
            pass: inv.pass,
            quickbelt: inv.quickbelt,
            crafted: this.run.story.craftedWeapon,
            equipped: this.equippedWeapon,
            carry: this.carryOn,
        };
        this.run.story.cp = this.checkpointSnap;
    }

    /** 回到这份检查点：制前回到未改制，制后回到已装备。 */
    private applyCheckpointSnap(id: number): boolean {
        const snap = this.run.story.cp;
        if (snap === undefined || snap.id !== id) {
            return false;
        }
        this.checkpointSnap = snap;
        const inv = this.run.inventory;
        inv.wood = snap.wood;
        inv.bell = snap.bell;
        inv.scrap = snap.scrap;
        inv.wedge = snap.wedge;
        inv.ammo = snap.ammo;
        inv.shield = snap.shield;
        inv.pass = snap.pass;
        inv.quickbelt = snap.quickbelt;
        this.run.story.craftedWeapon = snap.crafted;
        this.equippedWeapon = snap.equipped;
        this.run.story.equippedWeapon = snap.equipped;
        this.carryOn = snap.carry;
        this.run.story.carry = snap.carry;
        this.craftBench.active = false;
        this.syncCraftBench();
        return true;
    }

    private restoreStory(): void {
        const story = this.run.story;
        if (story === undefined) {
            return;
        }
        if (story.maxHp > 0) {
            // 兼容旧 3 格血基准（run.ts 默认 createStory(3, 3) 与旧存档）：平滑升级至 5 格血并保持受伤比例一致。
            if (story.maxHp === 3) {
                const scaledHp = story.hp >= 3
                    ? DEFAULT_SOLDIER_MAX_HP
                    : Math.max(1, Math.min(DEFAULT_SOLDIER_MAX_HP - 2, Math.floor((story.hp * DEFAULT_SOLDIER_MAX_HP) / 3)));
                this.maxHp = DEFAULT_SOLDIER_MAX_HP;
                this.hp = scaledHp;
                story.maxHp = this.maxHp;
                story.hp = this.hp;
                if (story.maxHpAtGate === 3 && story.hpAtGate >= 0) {
                    story.maxHpAtGate = DEFAULT_SOLDIER_MAX_HP;
                    story.hpAtGate = story.hpAtGate >= 3
                        ? DEFAULT_SOLDIER_MAX_HP
                        : Math.max(1, Math.min(DEFAULT_SOLDIER_MAX_HP - 2, Math.floor((story.hpAtGate * DEFAULT_SOLDIER_MAX_HP) / 3)));
                }
            } else {
                this.maxHp = story.maxHp;
                this.hp = Math.max(1, Math.min(story.hp, story.maxHp));
            }
        }
        if (this.run.source === "chapter" && (this.room.key === "gate" || this.room.key === "city_night") && story.hp > 0 && story.hp < story.maxHp) {
            this.gatePreviewHp = Math.min(story.hp, this.maxHp);
        }
        this.storyRoute = story.route;
        this.storySettled = story.settled;
        this.hpAtGate = story.hpAtGate;
        this.maxHpAtGate = story.maxHpAtGate;
        this.handDone = story.handDone;
        this.lineSaid = story.lineSaid;
        this.tied = story.handDone;
        this.carryOn = story.carry || (story.route === "soldier" && this.room.key.indexOf("escort") === 0);
        this.museumReturn = story.museumReturn;
        story.museumReturn = false;
        this.escortDone = story.escortDone;
        this.syncCraftBench();
        if (this.room.key === "outside" && story.segments["outside_cart"] === true) {
            this.cartAxle = this.room.cart.endX;
            this.cartDocked = true;
        }
        this.forestPath = story.segments["forest_burrow"] === true ? "burrow"
            : story.segments["forest_ditch"] === true ? "ditch" : "";
        this.waterSeen = story.segments["water_lantern"] === true;
        // 检查点恢复：制前 / 制后各自的库存、装备与背负整份回滚。
        if (this.checkpoint > 0 && story.cp !== undefined && story.cp.id === this.checkpoint) {
            this.applyCheckpointSnap(this.checkpoint);
        }
        // 同行段背起小满后，出口由背负阶段判定；旧档也保留了 carry。
        if (this.room.key === "gatepath" && this.carryOn) {
            this.phase = "gatepath-carry";
            this.pathDone = true;
            this.phaseTick = story.phase === this.phase ? story.phaseTick : 0;
        }
        // 北塔：男主背着妹妹到门前，放下小满并肩同行（player=周戍，partner=小满，均在左塔墙 180..400 外侧）。
        if (this.room.key === "tower" && story.route === "soldier") {
            this.carryOn = false;
            this.run.story.carry = false;
            this.player.w = SOLDIER_W;
            this.player.h = SOLDIER_H;
            this.player.x = Math.max(this.ox + 422, this.player.x);
            this.partner = {
                x: Math.max(this.ox + 408, this.player.x - 24),
                y: 0,
                depth: 0,
                depthSpeed: 0,
                vx: 0,
                vy: 0,
                w: CHILD_W,
                h: CHILD_H,
                onGround: true,
                facing: 1,
                crouch: false,
                rollT: 0,
                covered: false,
                alive: true,
            };
        }
        // 北塔门廊/值夜室：门开、交物与中途阶段可续读。
        if (this.room.key === "tower") {
            if (story.segments["tower_door"] === true) {
                this.openTowerDoor();
            }
            this.towerHanded = story.segments["tower_handover"] === true;
            this.deskHold = 0;
            if (story.phase === "tower-knock" || story.phase === "tower-enter" || story.phase === "tower-desk" || story.phase === "tower-given") {
                this.phase = story.phase;
                this.phaseTick = story.phaseTick;
                if (story.phase === "tower-knock") {
                    this.knocks = this.phaseTick >= TOWER_REPLY_TICK ? 2 : 1;
                } else if (story.phase === "tower-given" && this.phaseTick >= TOWER_NAME_TICK) {
                    this.writeTowerNames();
                }
                if (story.phase === "tower-desk" || story.phase === "tower-given") {
                    this.player.x = this.ox + TOWER_DESK.x - this.player.w / 2;
                    this.player.y = 0;
                    if (story.route === "soldier" && this.partner.alive) {
                        this.partner.x = this.player.x - 28;
                        this.partner.y = 0;
                        this.partner.facing = 1;
                    }
                }
            }
        }
        // 序章 / 无缝夜城序章段：从正式入口重开时重播 P01/P02；已递物/已跟随/已探索城西的续读直接从对应段起。
        if (this.room.key === "prologue" || this.room.key === "city_night") {
            const ph = story.phase;
            if (this.room.key === "city_night" && ph === "city-explore") {
                this.phase = "city-explore";
                this.run.joined = true;
                this.partner.crouch = false;
                this.partner.h = CHILD_H;
                this.partner.alive = true;
                return;
            }
            if (ph === "prologue-wait" || ph === "prologue-give" || ph === "prologue-follow") {
                this.phase = ph;
                this.phaseTick = story.phaseTick;
                // 周戍出生在 268（倒柜右沿 250 + 半宽 15 = 265 之外，既零穿柜又在递物半径 46 内且可从远道直去旧井）。
                this.player.x = this.ox + (ph === "prologue-follow" ? 620 : 268);
                this.player.y = 0;
                this.player.depth = 0;
                this.player.vx = 0;
                // 跟随段重开/续读时将小满置于石柱（344–376）右侧紧随周戍，防止隔柱卡死。
                this.partner.x = this.ox + (ph === "prologue-follow" ? 580 : 300);
                this.partner.y = 0;
                this.partner.depth = 0;
                this.partner.vx = 0;
                this.partner.alive = true;
                if (ph === "prologue-follow") {
                    this.partner.crouch = false;
                    this.partner.h = CHILD_H;
                } else {
                    this.partner.crouch = true;
                    this.partner.h = CHILD_CROUCH_H;
                }
                this.cam.x = this.player.x;
                return;
            }
            if (this.room.key === "prologue" || ph.indexOf("gate-") !== 0) {
                return;
            }
        }
        if (this.room.key !== "gate" && this.room.key !== "city_night") {
            return;
        }
        const g = this.room.story === undefined ? undefined : this.room.story.gate;
        if (g === undefined) {
            return;
        }
        // 守满、还没送别就按 R：回到待送别状态，不重打 45 秒守点，也不提前锁线。
        if (story.phase === "gate-send") {
            this.phase = "gate-send";
            this.gateTick = g.holdTicks;
            this.gateSpawned = GATE_WAVE_MARKS.length;
            this.enemies = [];
            this.player.x = this.ox + g.doorX - 40;
            this.player.y = 0;
            this.player.depth = 0;
            this.player.vx = 0;
            this.player.vy = 0;
            this.player.onGround = true;
            this.partner.x = this.ox + g.waitX;
            this.partner.y = 0;
            this.partner.depth = 0;
            this.partner.alive = true;
            this.cam.x = this.player.x;
            this.handTicks = 0;
            this.handArmed = false;
            this.flashSet("守满了 · 到门边按 E 送她", 2.0);
            return;
        }
        if (!story.settled) {
            return;
        }
        // 锁线后重试/续读：只回到已经看过的演出拍，敌兵与守点不再重来。
        this.gateTick = g.holdTicks;
        this.gateSpawned = GATE_WAVE_MARKS.length;
        this.enemies = [];
        if (story.phase === "gate-farewell" || story.phase === "gate-count" || story.phase === "gate-walk") {
            this.phase = story.phase === "gate-farewell" ? "gate-count" : story.phase;
            this.countTick = story.phase === "gate-farewell" ? 0 : Math.max(story.countTick, 0);
            this.gateCountDoneEmitted = this.phase === "gate-walk" || (this.phase === "gate-count" && this.storyRoute === "child" && this.countTick >= GATE_COUNT_END);
            this.swapToChild(g.doorX + 30);
            this.countPrevMove = 0;
            this.countArmed = false;
            return;
        }
        if (story.phase === "gate-wait" || story.phase === "gate-hand") {
            this.phase = story.phase;
            this.countTick = GATE_COUNT_END;
            this.gateCountDoneEmitted = true;
            this.phaseTick = story.phaseTick;
            this.swapToChild(g.doorX + 30);
            this.handTicks = story.handDone ? GATE_HAND_TICKS : Math.max(0, Math.min(GATE_HAND_TICKS, story.handTicks));
            this.handArmed = false;
        }
    }

    /** 把房间数据转成碰撞盒；stairs 按级拆成可站立的台阶。 */
    private buildWorld(): void {
        const room = this.room;
        this.boxes = [];
        this.floors = [];
        let i = 0;
        for (i = 0; i < room.floors.length; i++) {
            const f = room.floors[i];
            this.floors.push({
                x0: f.x0, x1: f.x1, y0: f.y, y1: f.y,
                depth: room.depth === undefined ? undefined : f.depth,
            });
        }
        for (i = 0; i < room.solids.length; i++) {
            const s: SolidSpec = room.solids[i];
            if (!s.decorative) {
                // lanes 把同一件实体拆成几块占地：分开的档位之间留出通行缝，
                // 相邻档位合成一块，碰撞、挡弹、寻路都按这几块算。
                // lanes 已在 withOrigin/placeSolids 拆成逐档的实体，这里只做一次入箱；
                // 没有 depth 的旧房间保持整条通路都挡。
                this.boxes.push({
                    x0: s.x, x1: s.x + s.w, y0: s.y, y1: s.y + s.h,
                    depth: room.depth === undefined ? undefined : s.depth,
                    passable: s.passable === true, label: s.label,
                    id: s.id, soft: s.soft === true, hidden: s.hidden === true,
                    breakable: s.breakable === undefined ? undefined : { ...s.breakable },
                    interact: s.interact,
                });
            }
        }
        const arch = room.arch;
        if (arch.h > 0) {
            const bottom = arch.y + arch.h;
            this.boxes.push({
                x0: arch.x0, x1: arch.x1, y0: bottom, y1: bottom + (arch.thickness ?? 1),
                depth: room.depth === undefined ? undefined : (arch.depth ?? room.depth),
                label: arch.label,
            });
        }
        for (i = 0; i < room.stairs.length; i++) {
            const st = room.stairs[i];
            const n = st.steps + 1;
            const stepW = (st.x1 - st.x0) / n;
            let k = 0;
            for (k = 0; k < n; k++) {
                const y = st.y0 + (st.y1 - st.y0) * k / (n - 1);
                const x0 = st.x0 + stepW * k;
                // 台阶做成单向平台：从台面下来能踩，从地面走过不会被挡住，也不会从下方撞头。
                // 2.5D 房间内台阶继承自身的纵深范围，避免其它空车道出现隐形悬空梯。
                this.boxes.push({
                    x0: x0, x1: x0 + stepW, y0: -8, y1: y,
                    depth: room.depth === undefined ? undefined : st.depth,
                    passable: true, crouchStep: st.crouchStep,
                });
            }
        }
    }

    /**
     * 新版关卡开局：玩家按路线站位、小满到等待点、敌兵从房间 spawns 生成、
     * 机关按运行态恢复（碎掉的薄木挡、放下的帘、已抬的闩）。
     */
    private setupCampaign(): void {
        const wr = this.room;
        const c = wr.campaign;
        if (c === undefined) {
            return;
        }
        this.roomStartTick = this.run.ticks;
        this.objectiveDone = c.goal === "raise_latch" && this.run.c1Latch;
        // S1 / S3 与护送段开局即同行（S3 章节直达无 followAfter 机关，必须保底 joined=true 防出口死锁）。
        if (wr.key === "s1-crossroad" || wr.key === "s3-archway" || wr.key === "north_road"
            || wr.key === "escort1" || wr.key === "escort2"
            || wr.key === "escort3" || wr.key === "escort4" || wr.key === "escort5") {
            this.run.joined = true;
        } else if (wr.companion !== undefined && wr.companion.followAfter !== undefined) {
            // 布行线要在布行里等窗板放落；外檐线沿街一路同行。候检院则抬闩后保持同行（支持续读）。
            this.run.joined = wr.key === "s2-drygoods"
                ? (this.run.route !== "drygoods" || this.run.props["s2_board"]?.broken === true)
                : (wr.key === "c1-yard" && this.run.c1Latch);
        }
        let x = wr.minX + 60;
        let y = 0;
        let depth = 0;
        if (wr.key === "s2-drygoods" && this.run.route === "drygoods") {
            x = wr.minX + 210;
            depth = -32;
        } else if (wr.key === "s3-archway" && this.run.route === "drygoods") {
            x = wr.minX + 40;
            y = 32;
            depth = 32;
        }
        this.player = {
            x: x, y: y, depth: depth, depthSpeed: 0, vx: 0, vy: 0,
            w: SOLDIER_W, h: SOLDIER_H, onGround: y <= 0, facing: 1, crouch: false, rollT: 0, covered: false, alive: true,
        };
        resetNavState(this.partnerNav);
        this.coyoteT = 0;
        this.jumpBufT = 0;
        this.playerJumped = false;
        this.jumpCutActive = false;
        this.partner = {
            x: x + 60, y: y, depth: depth, depthSpeed: 0, vx: 0, vy: 0,
            w: CHILD_W, h: CHILD_H, onGround: y <= 0, facing: 1, crouch: false, rollT: 0, covered: false, alive: true,
        };
        this.cam.x = x;
        this.cam.y = y + CAM_LOOK_UP;
        this.phase = "run";
        this.hp = this.maxHp;
        if (this.isEscortRoom() && this.run.story.route === "soldier") {
            if (this.run.story.talents === undefined) {
                this.run.story.talents = createStoryTalents(this.run.seed, 1);
            }
            const st = this.run.story.talents;
            const variants = ESCORT_VARIANTS[wr.key];
            if (this.run.source !== "debug" && variants !== undefined && variants.length > 0) {
                st.variant = pickEscortVariant(this.run.seed, st.attempt, wr.key, variants.length);
            } else {
                st.variant = 0;
            }
            // 北山道 3 段肉鸽（A/B/C 各 1 次三选一筹签 + 变体敌人）；旧 escort3 沿用工台后置抽卡；其余旧护送段进房即抽。
            if (wr.key === "north_road") {
                const segAVariants = ESCORT_VARIANTS["north_road_a"];
                if (this.run.source !== "debug" && segAVariants !== undefined && segAVariants.length > 0) {
                    st.variant = pickEscortVariant(this.run.seed, st.attempt, "north_road_a", segAVariants.length);
                } else {
                    st.variant = 0;
                }
                if (st.room.indexOf("north_road") !== 0) {
                    st.room = "north_road";
                    st.deferred = true;
                    st.offers = [];
                }
            } else if (wr.key === "escort3") {
                if (st.room !== wr.key) {
                    st.room = wr.key;
                    st.deferred = true;
                    st.offers = [];
                }
            } else {
                draftTalentOffers(st, wr.key, this.equippedWeapon);
            }
        }
        this.buildEnemies();
        this.pickups = wr.pickups === undefined ? [] : wr.pickups.slice();
        let i = 0;
        for (i = 0; i < this.boxes.length; i++) {
            const b = this.boxes[i];
            if (b.id === undefined) {
                continue;
            }
            // 早期存档只有抬闩标记，一并恢复侧门与横闩的碰撞状态。
            if (this.run.c1Latch && (b.id === "c1_door" || b.id === "c1_latch")) {
                b.broken = true;
                continue;
            }
            const st = this.run.props[b.id];
            if (st !== undefined) {
                b.broken = st.broken;
                b.breakable = b.breakable === undefined ? undefined : { ...b.breakable, hp: st.hp };
                b.hidden = b.hidden === true && st.revealed !== true;
                if (b.hidden) {
                    b.broken = true;
                }
            } else if (b.hidden === true) {
                // 卷起的帘 / 背后的窗板：机关没开就不在场。
                b.broken = true;
            }
        }
        if (wr.cart.bodyW > 0) {
            this.cartAxle = wr.cart.startX;
            if (this.run.props["c2_cart"] !== undefined && this.run.props["c2_cart"].broken) {
                this.cartAxle = wr.cart.endX;
                this.cartDocked = true;
            }
        }
        this.log("进入 " + wr.name + " · " + this.run.route);
    }

    private log(line: string): void {
        this.run.log.push("[" + this.run.ticks + "] " + line);
        if (this.run.log.length > 120) {
            this.run.log.shift();
        }
    }

    /** 第一幕无缝夜城初始化拾取物、可交互门闩/窗板与红布板车状态。 */
    private setupCityNightProps(): void {
        const wr = this.room;
        this.pickups = wr.pickups === undefined ? [] : wr.pickups.slice();
        let i = 0;
        for (i = 0; i < this.boxes.length; i++) {
            const b = this.boxes[i];
            if (b.id === undefined) {
                continue;
            }
            if (this.run.c1Latch && (b.id === "c1_door" || b.id === "c1_latch")) {
                b.broken = true;
                continue;
            }
            if (this.run.c2Latch && (b.id === "c2_gate_door" || b.id === "c2_latch")) {
                b.broken = true;
                continue;
            }
            const st = this.run.props[b.id];
            if (st !== undefined) {
                b.broken = st.broken;
                b.breakable = b.breakable === undefined ? undefined : { ...b.breakable, hp: st.hp };
                b.hidden = b.hidden === true && st.revealed !== true;
                if (b.hidden) {
                    b.broken = true;
                }
            } else if (b.hidden === true) {
                b.broken = true;
            }
        }
        if (wr.cart.bodyW > 0) {
            this.cartAxle = wr.cart.startX;
            if (this.run.props["c2_cart"] !== undefined && this.run.props["c2_cart"].broken) {
                this.cartAxle = wr.cart.endX;
                this.cartDocked = true;
            }
        }
    }

    /** 章节选关直达第一幕无缝夜城的指定区域（0=周家后屋, 1=集市布行, 2=牌楼候检院军粮棚, 3=北城门守点）。 */
    applyCityNightZone(zoneIdx: number): void {
        if (this.room.key !== "city_night") {
            return;
        }
        this.cityZone = Math.max(0, Math.min(3, zoneIdx));
        this.childMode = false;
        this.player.w = SOLDIER_W;
        this.player.h = SOLDIER_H;
        this.partner.alive = true;
        this.partner.crouch = false;
        this.partner.h = CHILD_H;
        if (this.cityZone === 0) {
            this.phase = "prologue-wait";
            this.placeActorSafely(this.player, 268, 0, 0);
            this.placeActorSafely(this.partner, 300, 0, 0);
            this.partner.crouch = true;
            this.partner.h = CHILD_CROUCH_H;
        } else if (this.cityZone === 1) {
            this.phase = "city-explore";
            this.run.joined = true;
            this.checkpoint = 980;
            this.placeActorSafely(this.player, 990, 0, 0);
            this.placeActorSafely(this.partner, 945, 0, 0);
        } else if (this.cityZone === 2) {
            this.phase = "city-explore";
            this.run.joined = true;
            this.checkpoint = 2780;
            this.placeActorSafely(this.player, 2790, 0, 0);
            this.placeActorSafely(this.partner, 2745, 0, 0);
            // 跳过集市段敌兵，避免身后跨区追枪
            let i = 0;
            for (i = 0; i < this.enemies.length; i++) {
                if (this.enemies[i].x < 2600) {
                    this.enemies[i].alive = false;
                }
            }
        } else {
            this.phase = "gate-idle";
            this.run.joined = true;
            this.run.c1Latch = true;
            this.run.c2Latch = true;
            this.cartDocked = true;
            if (this.room.cart !== undefined) {
                this.cartAxle = this.room.cart.endX;
            }
            this.checkpoint = 5560;
            this.enemies = [];
            this.projectiles = [];
            this.resetGateKegs();
            let bi = 0;
            for (bi = 0; bi < this.boxes.length; bi++) {
                const bid = this.boxes[bi].id;
                if (bid === "c1_door" || bid === "c1_latch" || bid === "c2_gate_door" || bid === "c2_latch") {
                    this.boxes[bi].broken = true;
                }
            }
            this.placeActorSafely(this.player, 5580, 0, 0);
            this.placeActorSafely(this.partner, 5660, 0, 0);
        }
        resetNavState(this.partnerNav);
        this.cam.x = this.player.x;
        this.cam.y = this.player.y + CAM_LOOK_UP;
    }

    /** 章节选关直达第二幕连续北山道的指定段（0=城外残坊, 1=山腰避风棚与工台, 2=危崖破晓赴北塔）。 */
    applyNorthRoadZone(zoneIdx: number): void {
        if (this.room.key !== "north_road") {
            return;
        }
        const z = Math.max(0, Math.min(2, zoneIdx));
        this.run.joined = true;
        this.run.story.route = "soldier";
        this.storyRoute = "soldier";
        this.storySettled = true;
        if (z === 0) {
            this.northSegment = 0;
            this.northCarryDone = false;
            this.northBenchRestDone = false;
            this.carryOn = false;
            this.run.story.carry = false;
            this.placeActorSafely(this.player, 80, 0, 0);
            this.placeActorSafely(this.partner, 130, 0, 0);
        } else if (z === 1) {
            this.northSegment = 1;
            this.northCarryDone = true;
            this.northBenchRestDone = true;
            this.carryOn = false;
            this.run.story.carry = false;
            this.checkpoint = 2480;
            // 选章直达工棚时若材料不足，补足一组基础试制材料方便体验改制火铳
            if (this.run.inventory.wood < 2) this.run.inventory.wood = 2;
            if (this.run.inventory.bell < 2) this.run.inventory.bell = 2;
            this.placeActorSafely(this.player, 2480, 0, 0);
            this.placeActorSafely(this.partner, 2515, 0, 14);
            let i = 0;
            for (i = 0; i < this.enemies.length; i++) {
                if (this.enemies[i].x < 2200) {
                    this.enemies[i].alive = false;
                }
            }
        } else {
            this.northSegment = 2;
            this.northCarryDone = true;
            this.northBenchRestDone = true;
            this.carryOn = true;
            this.run.story.carry = true;
            this.checkpoint = 3420;
            this.placeActorSafely(this.player, 3440, 0, 0);
            this.carryPose();
            let i = 0;
            for (i = 0; i < this.enemies.length; i++) {
                if (this.enemies[i].x < 3400 && this.enemies[i].kind !== "target") {
                    this.enemies[i].alive = false;
                }
            }
        }
        resetNavState(this.partnerNav);
        this.cam.x = this.player.x;
        this.cam.y = this.player.y + CAM_LOOK_UP;
    }

    /** 构建当前房间的可引爆黑火药陶瓮列表（跨检查点保留已引爆记录）。 */
    private buildKegs(): void {
        this.kegs = [];
        const specs: PowderKegSpec[] | undefined = this.room.kegs;
        if (specs === undefined) {
            return;
        }
        let i = 0;
        for (i = 0; i < specs.length; i++) {
            const sp = specs[i];
            const exploded = this.run.props["keg_" + sp.id]?.broken === true;
            this.kegs.push({
                id: sp.id,
                x: sp.x,
                y: sp.y,
                depth: sp.depth,
                radius: sp.radius ?? POWDER_KEG_DEFAULT_RADIUS,
                exploded,
                label: sp.label,
            });
        }
    }

    /** 城门守点重开时恢复城门广场的火药陶瓮。 */
    private resetGateKegs(): void {
        let i = 0;
        for (i = 0; i < this.kegs.length; i++) {
            const k = this.kegs[i];
            if (k.id.indexOf("cn_keg_gate") === 0) {
                k.exploded = false;
                delete this.run.props["keg_" + k.id];
            }
        }
    }

    private buildEnemies(): void {
        this.enemies = [];
        if (this.isCampaign || this.room.key === "city_night") {
            let spawnList: readonly (typeof this.room.spawns)[number][] = this.room.spawns;
            let shiftByOx = false;
            if (this.room.key === "north_road"
                && this.run.story.route === "soldier"
                && this.run.source !== "debug") {
                const varsA = ESCORT_VARIANTS["north_road_a"];
                const varsC = ESCORT_VARIANTS["north_road_c"];
                const attempt = this.run.story.talents?.attempt ?? 1;
                const vA = varsA !== undefined && varsA.length > 0
                    ? pickEscortVariant(this.run.seed, attempt, "north_road_a", varsA.length)
                    : 0;
                const vC = varsC !== undefined && varsC.length > 0
                    ? pickEscortVariant(this.run.seed, attempt, "north_road_c", varsC.length)
                    : 0;
                const segA = varsA !== undefined ? varsA[vA] : [];
                const segB = this.room.spawns.filter((sp) => sp.kind === "target");
                const segC = varsC !== undefined ? varsC[vC] : [];
                spawnList = [...segA, ...segB, ...segC];
                shiftByOx = true;
            } else {
                const variants = ESCORT_VARIANTS[this.room.key];
                const useVariant = this.isEscortRoom()
                    && this.room.key !== "north_road"
                    && this.run.story.route === "soldier"
                    && this.run.source !== "debug"
                    && variants !== undefined
                    && variants.length > 0;
                if (useVariant) {
                    const vIdx = Math.max(0, Math.min(variants.length - 1, this.run.story.talents?.variant ?? 0));
                    spawnList = variants[vIdx];
                    shiftByOx = true;
                }
            }
            let i = 0;
            for (i = 0; i < spawnList.length; i++) {
                const sp = spawnList[i];
                const kind = sp.kind ?? "gunner";
                const hp = sp.shieldHp ?? (kind === "shield" ? 2 : 0);
                const sx = shiftByOx ? this.ox + sp.x : sp.x;
                this.enemies.push({
                    x: sx, y: sp.y, depth: sp.depth, w: 26, h: sp.h, alive: true, hitT: 0, warnT: 0, fireCd: 40,
                    kind: kind, shieldHp: hp, shieldHpMax: hp, drop: sp.drop ?? "none",
                    homeX: sx, homeDepth: sp.depth ?? 0, facing: -1, vx: 0, depthSpeed: 0, knockVx: 0,
                    attackPhase: "none", swingT: 0, awake: false, squad: i, nav: createNavState(),
                    strafeT: 0.6 + (i % 3) * 0.35, strafeGoalDepth: sp.depth ?? 0, peeking: false,
                });
            }
            return;
        }
        if (this.room.key === "checkpoint") {
            this.enemies.push({ x: this.ox + 430, y: 0, w: 26, h: 84, alive: true, hitT: 0, warnT: 0, fireCd: 0 });
            this.enemies.push({ x: this.ox + 505, y: 0, w: 26, h: 84, alive: true, hitT: 0, warnT: 0, fireCd: 0 });
            return;
        }
        if (this.room.key === "street") {
            // 街道第一次交火：柜台后一个、街心一个。
            this.enemies.push({ x: this.ox + 340, y: 0, w: 26, h: 84, alive: true, hitT: 0, warnT: 0, fireCd: 0 });
            this.enemies.push({ x: this.ox + 560, y: 0, w: 26, h: 84, alive: true, hitT: 0, warnT: 0, fireCd: 0 });
        }
        // 城门的四批敌兵由 stepGate 按守点拍数登场。
    }

    /** 记一条一次性事件。超过 256 条丢最旧的，防止前端还没接时队列无限长。 */
    private emit(name: PlayEventName, data: Record<string, unknown>): void {
        this.events.push({ seq: this.eventSeq, tick: this.ticks, name: name, data: data });
        this.eventSeq += 1;
        if (this.events.length > 256) {
            this.events.shift();
        }
    }

    /**
     * 前端每渲染帧调用一次：拿回自上次调用以来所有模拟步产生的事件，并清空队列。
     * 一次补跑 N 步时这里会按 seq 顺序给出 N 步的全部事件；0 步帧返回空数组。
     */
    drainEvents(): PlayEvent[] {
        const out = this.events;
        this.events = [];
        return out;
    }

    /**
     * 切房换实例时，把旧实例尚未消费的事件接到新实例队首。
     * app 在 ensurePlay 前先 drain 旧队列，再调用这里；seq 重新编号，tick 保留旧值。
     * 旧房间的 knock 不迁移：跨出口同拍按 E 时，旧房敲声不能在新房重播；
     * 新房自己的 knock 由新房 update 正常产生。
     */
    adoptEvents(events: PlayEvent[]): void {
        if (events.length === 0) {
            return;
        }
        const keep: PlayEvent[] = [];
        let i = 0;
        for (i = 0; i < events.length; i++) {
            const e = events[i];
            if (e.name === "knock" && e.data.room !== this.room.key) {
                continue;
            }
            keep.push(e);
        }
        if (keep.length === 0) {
            return;
        }
        this.events = keep.concat(this.events);
        for (i = 0; i < this.events.length; i++) {
            this.events[i].seq = i;
        }
        this.eventSeq = this.events.length;
    }

    private talentRank(talent: Talent): number {
        if (this.storyRoute === "soldier" && this.isEscortRoom() && this.run.story.talents !== undefined) {
            return this.run.story.talents.ranks[talent] ?? 0;
        }
        return 0;
    }

    /** 当前慢时连线换弹的作答预算拍数（默认 240 拍 = 4 秒；每重「凝神」+60 拍 = +1 秒）。 */
    reloadNeedTicks(): number {
        return RELOAD_ANSWER_TICKS + 60 * this.talentRank("focus");
    }

    /** 正式男主线护送段当前可三选一的本领列表（非男主线或已选完时为空）。 */
    getStoryTalentOffers(): Talent[] {
        if (this.storyRoute !== "soldier" || !this.isEscortRoom() || this.run.finished) {
            return [];
        }
        const st = this.run.story.talents;
        if (st === undefined) {
            return [];
        }
        const roomMatches = st.room === this.room.key
            || (this.room.key === "north_road" && st.room.indexOf("north_road") === 0);
        return roomMatches ? st.offers : [];
    }

    /** 正式男主线护送段已习得的本领等级表。 */
    getStoryTalentRanks(): Record<Talent, number> | undefined {
        if (this.storyRoute !== "soldier" || !this.isEscortRoom()) {
            return undefined;
        }
        return this.run.story.talents !== undefined ? this.run.story.talents.ranks : undefined;
    }

    /** 当前男主线护送的轮回次序（1 起步）。 */
    getEscortAttempt(): number {
        return this.run.story.talents !== undefined ? Math.max(1, this.run.story.talents.attempt) : 1;
    }

    chooseTalent(slot: number): boolean {
        if (this.storyRoute !== "soldier" || !this.isEscortRoom() || this.run.finished) {
            return false;
        }
        const st = this.run.story.talents;
        const talent = st !== undefined ? st.offers[slot] : undefined;
        if (st === undefined || talent === undefined) {
            return false;
        }
        st.ranks[talent] = (st.ranks[talent] ?? 0) + 1;
        st.offers = [];
        this.talentModalActive = false;
        let extraMsg = "";
        if (talent === "vitality") {
            this.maxHp += 1;
            this.hp += 1;
            this.run.story.maxHp = this.maxHp;
            this.run.story.hp = this.hp;
        } else if (talent === "salvage") {
            const inv = this.run.inventory;
            if ((inv.wood < 2 && inv.wood <= inv.bell) || (inv.bell >= 1 && st.ranks.salvage % 2 === 1)) {
                inv.wood += 1;
                extraMsg = " · 得木纹筹×1";
            } else {
                inv.bell += 1;
                extraMsg = " · 得铃纹筹×1";
            }
            this.syncCraftBench();
        }
        this.sessionDirty = true;
        this.flashSet("本领 · " + talentNames[talent] + extraMsg, 1.5);
        this.emit("storyBeat", { beat: "talent_picked", talent: talent, rank: st.ranks[talent], room: this.room.key });
        return true;
    }

    /**
     * 进入一次换弹：设好装填拍。
     * 3×3 慢时线盘在男主线五段护送（reloadPuzzle === true）自动开启。
     */
    private beginReload(): void {
        this.reloadT = this.reloadTicks();
        const camp = this.room.campaign;
        if (camp !== undefined && camp.reloadPuzzle === true) {
            this.openReloadPuzzle();
        }
    }

    /** 开线盘：从枪膛起点 0 起笔，作答预算受「凝神」本领扩展；重开清空旧路径。 */
    private openReloadPuzzle(): void {
        this.jumpBufT = 0;
        this.reloadOpen = true;
        this.reloadAnswerTicks = 0;
        this.reloadWorldTicks = 0;
        this.reloadPath = [RELOAD_START];
        this.reloadPendingEffect = "";
        this.reloadTryCount += 1;
        this.emit("reloadOpen", { tryCount: this.reloadTryCount, needTicks: this.reloadNeedTicks() });
    }

    /** 补弹/被打倒/换房时收起盘子：世界恢复正常速，未结算的效果作废。 */
    private closeReloadPuzzle(): void {
        this.reloadOpen = false;
        this.reloadAnswerTicks = 0;
        this.reloadWorldTicks = 0;
        this.reloadPath = [RELOAD_START];
        this.reloadPendingEffect = "";
    }

    /**
     * 前端点 3×3 盘上的一个节点：只接受与当前末点相邻、未走过的点。
     * 不合法只清回起点重画，不重计时；画到枪机复位点 8 就结算一次效果。
     */
    reloadTapNode(node: number): void {
        if (!this.reloadOpen) {
            return;
        }
        const path = this.reloadPath;
        const last = path[path.length - 1];
        if (path.indexOf(node) >= 0 || !reloadAdjacent(last, node)) {
            this.reloadPath = [RELOAD_START];
            this.emit("reloadInvalid", { node: node, at: last });
            return;
        }
        path.push(node);
        if (node !== RELOAD_TARGET) {
            this.emit("reloadNode", { node: node, pathLength: path.length });
            return;
        }
        if (!reloadPathValid(path)) {
            this.reloadPath = [RELOAD_START];
            this.emit("reloadInvalid", { node: node, at: last });
            return;
        }
        this.reloadPendingEffect = reloadEffectOf(path);
        this.reloadOpen = false;
        this.reloadT = 0;
        this.emit("reloadSolved", {
            effect: this.reloadPendingEffect, answerTicks: this.reloadAnswerTicks, pathLength: path.length,
        });
        this.flashSet("枪机复位 · " + reloadEffectName(this.reloadPendingEffect), 1.4);
    }

    /** 取走已画好的效果：一枪只消费一次。 */
    private consumeReloadEffect(): ReloadEffect {
        const e = this.reloadPendingEffect;
        if (e !== "") {
            this.reloadPendingEffect = "";
        }
        return e;
    }

    /**
     * 回声：把这一枪的余响引到最近还在场的敌人身上。
     * 他被惊动、枪口先抬一下（下一次开火延后），给玩家一个换位窗口。
     */
    private echoToSource(from: Actor, count: number = 1, delayTicks: number = 60): void {
        let best = -1;
        let bestD = 1e9;
        let i = 0;
        const woken: Record<number, boolean> = {};
        let n = 0;
        while (n < count) {
            best = -1;
            bestD = 1e9;
            for (i = 0; i < this.enemies.length; i++) {
                if (woken[i] === true) {
                    continue;
                }
                const e = this.enemies[i];
                if (!e.alive) {
                    continue;
                }
                const d = Math.abs(e.x - from.x);
                if (d < bestD) {
                    bestD = d;
                    best = i;
                }
            }
            if (best < 0) {
                break;
            }
            woken[best] = true;
            const e = this.enemies[best];
            e.awake = true;
            e.warnT = 0;
            e.fireCd = Math.max(e.fireCd ?? 0, delayTicks);
            n += 1;
        }
        if (n === 0) {
            return;
        }
        this.flashSet(n > 1 ? "回声引到多处声源 · 敌群同时抬枪" : "回声引到声源 · 他先抬枪", 1.0);
    }

    private reloadTicks(): number {
        return Math.max(6, this.run.inventory.quickbelt > 0 ? 36 : 54);
    }

    update(dt: number, input: Input): void {
        this.syncCraftBench();
        if (!this.paused && this.craftBench.active && input.pause.pressed) {
            this.closeCraftBench();
            return;
        }
        if (input.pause.pressed) {
            this.paused = !this.paused;
        }
        if (this.flashT > 0) {
            this.flashT -= dt;
            if (this.flashT <= 0) {
                this.flash = "";
            }
        }
        if (this.traceT > 0) {
            this.traceT -= dt;
            if (this.traceT <= 0) {
                this.trace = undefined;
            }
        }
        if (this.paused) {
            this.updateCamera(dt);
            return;
        }
        // 男主线战斗折戟：前端展示轮回小结并停驻世界，等玩家确认再赴第一段或回标题。
        if (this.escortFailed) {
            this.escortFailedTicks += 1;
            this.updateCamera(dt);
            return;
        }
        // 工台面板打开：世界停在开面板那一拍，玩家不推进、敌兵不动；
        // 面板用 E 确认配方，制作和装备由前端提交。
        if (this.craftBench.active) {
            this.updateCamera(dt);
            return;
        }
        // 男主线折笺选卡轻暂停（仅在前端挂接后激活，独立无头回放保持非阻塞）。
        if (this.talentModalActive && this.getStoryTalentOffers().length > 0 && !this.reloadOpen) {
            this.updateCamera(dt);
            return;
        }
        if (this.storyDialogJustClosedT > 0) {
            this.storyDialogJustClosedT = Math.max(0, this.storyDialogJustClosedT - dt);
        }
        // 关键因果节点交互式对白（冻结世界与敌兵，由玩家按 E / 空格 / 左键 / 轻触任意区 / 手柄确认逐句阅读推进）
        if (this.isStoryDialogActive()) {
            this.storyDialogElapsed += dt;
            if (input.interact.pressed || input.jump.pressed || input.fire.pressed || input.uiPressed || input.navConfirm) {
                this.advanceStoryDialog();
            }
            this.updateCamera(dt);
            return;
        }

        // 慢时换弹：盘开着时世界 1/4 速。作答拍照走，只有每 4 拍推进 1 个世界拍；
        // 超时只关闭盘子并回到普通装填，不额外扣血或重开房间。
        if (this.reloadOpen) {
            const needTicks = this.reloadNeedTicks();
            this.reloadAnswerTicks += 1;
            if (this.reloadAnswerTicks > needTicks) {
                this.reloadOpen = false;
                this.reloadPendingEffect = "";
                this.emit("reloadTimeout", { answerTicks: this.reloadAnswerTicks, needTicks: needTicks });
                this.flashSet("换弹超时 · 普通装填", 1.2);
            } else if (this.reloadAnswerTicks % RELOAD_ANSWER_PER_WORLD !== 0) {
                this.updateCamera(dt);
                return;
            } else {
                this.reloadWorldTicks += 1;
            }
        }

        this.ticks += 1;
        // 保护按「可控模拟拍」走，暂停期间不递减：从暂停里回来时，
        // 剩余保护应当还是离开时那么多，而不是被墙钟吃掉。
        if (this.invulnT > 0) {
            this.invulnT -= 1;
        }
        if (this.isCampaign) {
            this.run.ticks += 1;
            this.run.roomTicks[this.room.key] = (this.run.roomTicks[this.room.key] ?? 0) + 1;
        }
        const p = this.player;
        this.stepPlayer(p, dt, input);
        // 移动结束后再定贴靠：本拍的身体边缘、垂直重叠、来向都按新位置算。
        this.refreshCover(p, input);
        if (this.carryOn) {
            this.carryPose();
        }
        if (this.isCampaign) {
            this.stepCampaign(dt, input);
            if (!this.carryOn) {
                this.stepCampaignPartner(dt);
            }
        } else if (this.isCityExplore()) {
            this.stepCityNight(dt, input);
            this.stepCampaignPartner(dt);
        }
        // 敌兵先于剧情结算：守点最后一拍的开火不能被「进入送别」吞掉。
        // campaign 房与 city_night 探索段走 stepCampaignEnemies；城门守点走 gate 敌兵。
        this.stepEnemies(dt, input);
        if (!this.isCampaign && !this.isCityExplore()) {
            this.stepStory(dt, input);
            this.stepEscort(dt, input);
            this.stepVillage(dt, input);
            this.stepChase(dt, input);
            this.stepInteract(dt, input);
        }
        this.updateGate();
        if (this.tutorialDirector !== undefined) {
            this.tutorialDirector.update(this, dt);
        }
        this.updateCamera(dt);
        // 本拍结束把血量与演出拍写回跨房快照：切房、R 重试、菜单续读都读它。
        this.syncStory();
    }

    /** 计算角色脚下最近的支撑面高度（供 3D 阴影与贴地表现复用）。 */
    supportGroundY(a: Actor): number {
        return supportGroundY(this, a);
    }

    /** 判定当前枪口到第 index 名存活敌兵之间是否无实体掩体阻挡（真 3D 线段求交；灯纹上势时穿掩体视为畅通）。 */
    isEnemyLineClear(index: number): boolean {
        const e = this.enemies[index];
        if (e === undefined || !e.alive) {
            return false;
        }
        if (this.reloadPendingEffect === "light") {
            return true;
        }
        const a = this.player;
        const ox = a.x + (e.x >= a.x ? 8 : -8);
        const oy = a.y + a.h * 0.72;
        const oz = a.depth;
        const isShield = e.kind === "shield" && (e.shieldHp ?? 0) > 0;
        const tx = e.x;
        const ty = e.y + e.h * (isShield ? 0.88 : 0.60);
        const tz = e.depth ?? 0;
        const dx = tx - ox;
        const dy = ty - oy;
        const dz = tz - oz;
        const dist = Math.sqrt(dx * dx + dy * dy + dz * dz);
        if (dist < 1) {
            return true;
        }
        const solid = this.raycastSolid3D(ox, oy, oz, dx / dist, dy / dist, dz / dist, dist - 6, true);
        return solid.t < 0;
    }

    /** 判定当前枪口到第 index 个未引爆火药陶瓮之间是否无实体掩体阻挡（真 3D 线段求交）。 */
    isKegLineClear(index: number): boolean {
        const k = this.kegs[index];
        if (k === undefined || k.exploded) {
            return false;
        }
        const a = this.player;
        const ox = a.x + (k.x >= a.x ? 8 : -8);
        const oy = a.y + a.h * 0.72;
        const oz = a.depth;
        const tx = k.x;
        const ty = k.y + 18;
        const tz = k.depth;
        const dx = tx - ox;
        const dy = ty - oy;
        const dz = tz - oz;
        const dist = Math.sqrt(dx * dx + dy * dy + dz * dz);
        if (dist < 1) {
            return true;
        }
        const solid = this.raycastSolid3D(ox, oy, oz, dx / dist, dy / dist, dz / dist, dist - 6, true);
        return solid.t < 0;
    }

    /** 当前是否处于必须蹲伏的实体矮顶（拱门、空村暗渠、森林树根洞等）下方。 */
    isUnderLowCeiling(): boolean {
        return this.childMode && this.needsCrouch(this.player);
    }

    /** 当前是否可以立刻使用备用弹包补满膛内（装填中或换弹盘开启时）。 */
    canUseAmmoPack(): boolean {
        return this.isCampaign && !this.childMode && this.player.alive
            && this.run.inventory.ammo > 0 && (this.reloadT > 0 || this.reloadOpen);
    }

    /** 消耗一袋备用弹包：立刻清空装填冷却并收起换弹盘。 */
    useAmmoPack(): boolean {
        if (!this.canUseAmmoPack()) {
            return false;
        }
        const inv = this.run.inventory;
        this.reloadT = 0;
        this.closeReloadPuzzle();
        inv.ammo -= 1;
        this.flashSet("备用弹包 · 膛内补满", 1.0);
        this.log("用备用弹包");
        this.emit("interactUsed", { kind: "ammo", x: this.player.x });
        return true;
    }

    /** 身体已在低梁下时保留蹲姿，直到脚下的占地完全离开梁底。 */
    private needsCrouch(a: Actor): boolean {
        for (const box of this.boxes) {
            if (!box.broken && !box.hidden && !box.soft && !box.passable
                && a.x + a.w / 2 > box.x0 && a.x - a.w / 2 < box.x1
                && overlapsDepth(a.depth, box.depth, ACTOR_DEPTH_HALF)
                && a.y + CHILD_CROUCH_H <= box.y0 && a.y + CHILD_H > box.y0) {
                return true;
            }
        }
        return false;
    }

    /**
     * 贴靠实体：按移动后的身体左右边缘量水平间隙，并要求垂直重叠。
     * 间隙 <24 算贴住；多个实体取间隙最小的那件，返回 undefined 表示没贴住。
     */
    private coverAt(a: Actor): Box | undefined {
        let best: Box | undefined = undefined;
        let bestGap = 24;
        const half = a.w / 2;
        let i = 0;
        for (i = 0; i < this.boxes.length; i++) {
            const b = this.boxes[i];
            if (b.passable === true || b.y1 - b.y0 < 44 || !overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF)) {
                continue;
            }
            if (a.y + a.h <= b.y0 + 0.001 || a.y >= b.y1 - 0.001) {
                continue;
            }
            const gap = Math.max(b.x0 - (a.x + half), (a.x - half) - b.x1, 0);
            if (gap < bestGap) {
                bestGap = gap;
                best = b;
            }
        }
        return best;
    }

    private nearCover(a: Actor): boolean {
        return this.coverAt(a) !== undefined;
    }

    /** 实体是否挡在 a 与来敌之间：敌人从右来，实体主体要在 a 右侧且不越过敌人。 */
    private coverGuardsFrom(b: Box, a: Actor, enemy: Enemy | undefined): boolean {
        if (enemy === undefined) {
            return false;
        }
        const fromRight = enemy.x >= a.x;
        const edge = fromRight ? b.x0 : b.x1;
        const between = fromRight ? edge >= a.x - 0.001 && edge <= enemy.x
            : edge <= a.x + 0.001 && edge >= enemy.x;
        const separation = enemy.x - a.x;
        const fraction = separation === 0 ? 0 : (edge - a.x) / separation;
        const depthAtEdge = a.depth + ((enemy.depth ?? 0) - a.depth) * fraction;
        return between && overlapsDepth(depthAtEdge, b.depth, 0);
    }

    private nearestEnemy(a: Actor): Enemy | undefined {
        let best: Enemy | undefined;
        let bestD = 1e9;
        let i = 0;
        for (i = 0; i < this.enemies.length; i++) {
            const e = this.enemies[i];
            if (!e.alive) {
                continue;
            }
            const d = Math.abs(e.x - a.x);
            if (d < bestD) {
                bestD = d;
                best = e;
            }
        }
        return best;
    }

    /** 移动后刷新贴靠状态：姿态、HUD、事件都读这里，别处不再各算一遍。 */
    private refreshCover(a: Actor, input: Input): void {
        if (this.childMode) {
            this.coverNear = false;
            this.coverHug = false;
            this.coverEntity = "";
            this.coverBlocking = false;
            a.covered = false;
            return;
        }
        const b = this.coverAt(a);
        this.coverNear = b !== undefined;
        a.covered = this.coverNear && input.cover.held;
        this.coverHug = a.covered;
        this.coverEntity = b === undefined ? "" : (b.label === undefined ? "一人高实体" : b.label);
        this.coverBlocking = b !== undefined && this.coverGuardsFrom(b, a, this.nearestEnemy(a));
    }

    /** 车把是否在有效握持范围内；用来让同拍 E 优先于射击/跳跃。 */
    cartHandleInReach(a: Actor = this.player): boolean {
        const c = this.room.cart;
        if (this.cartDocked || c.bodyW <= 0 || c.endX === c.startX) {
            return false;
        }
        const handleX = this.cartAxle + c.handleOffset;
        const depthOk = this.childMode
            ? Math.abs(a.depth - (c.depth ?? 0)) <= 48
            : inReachDepth(a.depth, c.depth ?? 0);
        return Math.abs(a.x - handleX) <= CART_REACH && Math.abs(a.y - c.baseY) <= 40
            && depthOk;
    }

    /** 面前是否有一人高的台面：是则空格改成翻上去，平地仍是翻滚。 */
    private nearLowLedge(a: Actor, facing: number = a.facing): boolean {
        const reach = 26;
        const x0 = facing > 0 ? a.x + a.w / 2 : a.x - a.w / 2 - reach;
        const x1 = x0 + reach;
        let i = 0;
        for (i = 0; i < this.boxes.length; i++) {
            const b = this.boxes[i];
            if (b.passable || b.broken || b.hidden || b.soft) continue;
            if (b.x1 <= x0 || b.x0 >= x1 || !overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF)) {
                continue;
            }
            const rise = b.y1 - a.y;
            if (rise > 0 && rise <= LEDGE_RISE) {
                return true;
            }
        }
        return false;
    }

    private stepPlayer(a: Actor, dt: number, input: Input): void {
        a.depthSpeed = 0;
        if (!a.alive) {
            return;
        }
        const isChild = this.childMode;
        // 低拱下（村口桌下、城外矮洞）站高会穿顶：松开蹲键也保持蹲，走出拱再恢复。
        const lowArch = isChild && this.needsCrouch(a);
        // 演出段（递物、关门、数数、片尾）由剧情持有控制，先落体。
        if (this.storyLocked()) {
            a.vx = 0;
            a.crouch = isChild && lowArch;
            a.h = a.crouch ? CHILD_CROUCH_H : (isChild ? CHILD_H : SOLDIER_H);
            this.coyoteT = 0;
            this.jumpBufT = 0;
            this.playerJumped = false;
            this.jumpCutActive = false;
            this.fallY(a, dt);
            return;
        }
        // 安抚的 60 拍里周戍蹲着不动，交火与移动都停。
        if (!isChild && this.escort.state === "calming") {
            a.crouch = false;
            a.h = SOLDIER_H;
            a.vx = 0;
            this.coyoteT = 0;
            this.jumpBufT = 0;
            this.playerJumped = false;
            this.jumpCutActive = false;
            this.fallY(a, dt);
            return;
        }
        const downCrouch = this.room.depth === undefined && input.moveY > 0;
        a.crouch = isChild && (input.crouch.held || downCrouch || lowArch) && a.onGround;
        a.h = a.crouch ? CHILD_CROUCH_H : (isChild ? CHILD_H : SOLDIER_H);
        const nearCover = !isChild && this.nearCover(a);
        a.covered = nearCover && input.cover.held;
        // 同一拍先按 E 且车把在范围里：这只 E 归握车，不能先射击/起跳/翻滚。
        const gripIntent = !this.gripping && input.interact.pressed && this.cartHandleInReach(a);
        const peacefulRoom = this.room.key === "museum" || this.room.key === "tower";

        // 土狼时间（90ms）与跳跃/滑铲输入缓冲（100ms）：严守握车/静默房/换弹盘边界，绝不泄漏到交互拍
        if (a.onGround) {
            this.coyoteT = 0.09;
            this.playerJumped = false;
            this.jumpCutActive = false;
        } else {
            this.coyoteT = Math.max(0, this.coyoteT - dt);
            if (this.playerJumped && input.jump.released && a.vy > 90) {
                this.jumpCutActive = true;
            }
        }
        if (this.gripping || gripIntent || this.reloadOpen || a.crouch || (!isChild && peacefulRoom)) {
            this.jumpBufT = 0;
        } else if (input.jump.pressed) {
            this.jumpBufT = 0.10;
            this.bufferedJumpReleased = input.jump.released;
        } else {
            this.jumpBufT = Math.max(0, this.jumpBufT - dt);
            if (this.jumpBufT > 0 && input.jump.released) this.bufferedJumpReleased = true;
        }

        // 全向 3D 翻滚（0.36s 非线性爆发曲线，前 0.22s 对敌弹与近战劈砍拥有真实无敌帧 + 擦弹闪避）
        // 尾段 0.075s 开放取消窗：可直接衔接点射或贴矮台跃起，无僵直卡手。
        if (isChild || peacefulRoom || gripIntent || this.gripping || this.reloadOpen) {
            a.rollT = 0;
            this.rollInvulnT = 0;
        }
        if (a.rollT > 0) {
            if (a.rollT <= 0.075) {
                if (input.fire.pressed && this.storyDialogJustClosedT <= 0 && (!this.isCampaign || this.reloadT <= 0)) {
                    a.rollT = 0;
                    this.rollInvulnT = 0;
                    this.jumpBufT = 0;
                    this.shoot(a);
                    return;
                }
                if (a.onGround && this.jumpBufT > 0 && this.nearLowLedge(a)) {
                    a.rollT = 0;
                    this.rollInvulnT = 0;
                    a.vy = SOLDIER_JUMP;
                    a.onGround = false;
                    this.coyoteT = 0;
                    this.jumpBufT = 0;
                    this.playerJumped = true;
                    this.jumpCutActive = this.bufferedJumpReleased;
                    this.flashSet("翻上去", 0.3);
                    return;
                }
            }
            const rollStep = Math.min(dt, a.rollT);
            const progress = 1 - (a.rollT - rollStep / 2) / ROLL_TIME;
            const curveMul = 1.28 - 0.56 * progress;
            a.rollT = a.rollT <= dt + 1e-9 ? 0 : a.rollT - dt;
            this.rollInvulnT = a.rollT <= 0 ? 0 : Math.max(0, this.rollInvulnT - rollStep);
            const rollSpd = this.isEscortRoom() ? ROLL_SPEED * (1 + 0.08 * this.talentRank("stride")) : ROLL_SPEED;
            const stepSpd = rollSpd * curveMul;
            a.vx = this.rollDirX * stepSpd;
            const prevRollDepth = a.depth;
            if (this.room.depth !== undefined && Math.abs(this.rollDirDepth) > 1e-4) {
                this.slideDepth(a, this.rollDirDepth * stepSpd * rollStep);
            }
            a.depthSpeed = rollStep > 0 ? (a.depth - prevRollDepth) / rollStep : 0;
            this.slideX(a, a.vx * rollStep);
            this.clampGateIdleBarrier(a);
            this.fallY(a, dt, true);
            if (a.rollT <= 0) {
                this.rollInvulnT = 0;
                this.flashSet("翻滚结束", 0.5);
            }
            return;
        }
        this.rollInvulnT = 0;

        if (!isChild && this.jumpBufT > 0) {
            const facing = input.moveX === 0 ? a.facing : (input.moveX > 0 ? 1 : -1);
            const vault = this.nearLowLedge(a, facing);
            const canVault = vault && (a.onGround || (this.coyoteT > 0 && !this.playerJumped && a.vy <= 0));
            if (canVault) {
                a.facing = facing;
                this.jumpBufT = 0;
                a.vy = SOLDIER_JUMP;
                a.onGround = false;
                this.coyoteT = 0;
                this.playerJumped = true;
                this.jumpCutActive = this.bufferedJumpReleased;
                this.flashSet("翻上去", 0.3);
                return;
            }
            if (a.onGround) {
                const rawDx = input.moveX;
                const rawDz = this.room.depth !== undefined ? -input.moveY : 0;
                const mag = Math.sqrt(rawDx * rawDx + rawDz * rawDz);
                if (mag > 0.01) {
                    this.rollDirX = rawDx / mag;
                    this.rollDirDepth = rawDz / mag;
                    if (Math.abs(rawDx) > 0.01) {
                        a.facing = rawDx > 0 ? 1 : -1;
                    }
                } else {
                    a.facing = facing;
                    this.rollDirX = facing;
                    this.rollDirDepth = 0;
                }
                this.jumpBufT = 0;
                a.rollT = ROLL_TIME;
                this.rollInvulnT = ROLL_INVULN_TIME;
                this.flashSet("翻滚", 0.3);
                return;
            }
        }

        let speed = isChild ? CHILD_SPEED : SOLDIER_SPEED;
        if (isChild) {
            if (input.cover.held) {
                speed = CHILD_SLOW;
            }
            if (a.crouch) {
                speed = CHILD_SLOW;
            } else if (this.room.key === "forest" && this.forestPath === "ditch"
                && a.x >= this.ox + 700 && a.x <= this.ox + 1140) {
                // 旧渠路线差异化：顺着干渠底站跑提速 22%，换取更高警戒风险
                speed = CHILD_SPEED * 1.22;
            }
        } else {
            if (this.isEscortRoom()) {
                speed *= 1 + 0.10 * this.talentRank("stride");
            }
            if (a.covered) {
                speed *= 0.45;
            }
        }

        // 握车把或打开慢时换弹盘时，方向键归车/换弹盘使用，避免 W/A/S/D 同时带走人物。
        const handsBusy = this.gripping || gripIntent || this.reloadOpen;
        const dir = (this.gripping || this.reloadOpen) ? 0 : input.moveX;
        // 凡定义了 depth 的房间均开放前后纵深四向行走（含小满 3D 单人线四房与序章逃柜）。
        const depthDir = this.room.depth !== undefined && !handsBusy ? -input.moveY : 0;
        const diagonal = dir !== 0 && depthDir !== 0 ? DIAGONAL_SCALE : 1;
        if (dir !== 0) {
            a.facing = dir > 0 ? 1 : -1;
        }
        // 死亡细胞式干脆微惯性（1.5 拍瞬时起步 + 2.4 拍利落刹停，零滑冰，反身转向 2.4x 瞬切）
        const targetVx = dir * speed * diagonal;
        if (handsBusy) {
            a.vx = 0;
        } else if (dir !== 0) {
            const reversing = a.vx * targetVx < -1;
            const rampTime = a.onGround ? (reversing ? 0.015 : 0.025) : 0.048;
            const maxStep = (speed / rampTime) * dt;
            const diffVx = targetVx - a.vx;
            a.vx = Math.abs(diffVx) <= maxStep ? targetVx : a.vx + (diffVx > 0 ? maxStep : -maxStep);
        } else {
            const stopTime = a.onGround ? 0.040 : 0.080;
            const maxDecel = (speed / stopTime) * dt;
            a.vx = Math.abs(a.vx) <= maxDecel ? 0 : a.vx - (a.vx > 0 ? maxDecel : -maxDecel);
        }

        // 小满跳跃：支持 90ms 土狼时间与 100ms 落地缓冲（仅限未蹲状态）
        const canChildJump = a.onGround || (this.coyoteT > 0 && !this.playerJumped && a.vy <= 0);
        if (isChild && !this.gripping && !gripIntent && this.jumpBufT > 0 && canChildJump && !a.crouch) {
            a.vy = CHILD_JUMP;
            a.onGround = false;
            this.coyoteT = 0;
            this.jumpBufT = 0;
            this.playerJumped = true;
            this.jumpCutActive = this.bufferedJumpReleased;
            this.flashSet("跳", 0.25);
        }

        // 两个地面方向各自结算碰撞，斜着走时可以贴着实体边缘绕行。
        const previousDepth = a.depth;
        const depthRatio = isChild3DRoom(this.room.key) ? CHILD_3D_DEPTH_SPEED_RATIO : DEPTH_SPEED_RATIO;
        this.slideDepth(a, depthDir * speed * depthRatio * diagonal * dt);
        a.depthSpeed = dt > 0 ? (a.depth - previousDepth) / dt : 0;
        this.slideX(a, a.vx * dt);
        this.clampGateIdleBarrier(a);
        this.fallY(a, dt, true);

        // 点射：周戍按住左键，朝准星打一条线；两手握车或在博物馆/北塔静默室内不能开枪。
        if (!isChild && !peacefulRoom && !this.gripping && !gripIntent && !this.reloadOpen && this.storyDialogJustClosedT <= 0 && input.fire.pressed) {
            this.shoot(a);
        }
        // 手动起盘换弹（Q 键 / 键鼠右键）：在支持慢时连线换弹的护送段允许随时主动调出 3×3 盘面。
        const wantManualReload = input.flare.pressed || (input.isKbmMode() && input.uiRightPressed);
        if (!isChild && !peacefulRoom && !this.gripping && !this.reloadOpen && this.reloadPendingEffect === ""
            && this.room.campaign?.reloadPuzzle === true && wantManualReload) {
            input.uiRightPressed = false;
            this.beginReload();
        }
    }

    /** 城门待就位期间软拦住门洞（x <= doorX - 40），防止玩家跟着小满走进门洞错过绞盘；周家后屋递物前拦住屋门（x <= 615）。 */
    private clampGateIdleBarrier(a: Actor): void {
        if (this.room.key === "city_night" && this.phase.indexOf("prologue-") === 0 && this.phase !== "prologue-follow") {
            const houseLimit = this.ox + 615;
            if (a.x > houseLimit) {
                a.x = houseLimit;
                a.vx = Math.min(0, a.vx);
            }
            return;
        }
        const g = this.room.story?.gate;
        if (g === undefined || this.phase !== "gate-idle") {
            return;
        }
        const limitX = g.doorX - 40;
        if (a.x > limitX) {
            a.x = limitX;
            a.vx = Math.min(0, a.vx);
            if (this.gateBarrierFlashCd <= 0) {
                this.gateBarrierFlashCd = 150;
                this.flashSet("小满会去门洞躲好 · 回左侧绞盘开启守城门", 1.8);
            }
        }
    }

    /** 构造供统一 2.5D 导航器消费的场景世界视图（可选包含活跃的红布板车动态包围盒）。 */
    private npcNavWorld(includeCart: boolean = true): NavWorld {
        const c = this.room.cart;
        let extraBoxes: NavBox[] | undefined;
        if (includeCart && c.bodyW > 0) {
            const cd = c.depth ?? 0;
            extraBoxes = [{
                x0: this.cartAxle - c.bodyW * 0.5,
                x1: this.cartAxle + c.bodyW * 0.5,
                y0: c.baseY,
                y1: c.baseY + c.wheelR + c.bodyH,
                depth: { min: cd - 12, max: cd + 12 },
            }];
        }
        return {
            minX: this.room.minX,
            maxX: this.room.maxX,
            depth: this.room.depth,
            boxes: this.boxes,
            extraBoxes,
        };
    }

    /** 维护同伴跟随朝向迟滞：玩家走动时即时切向，原地轻晃短暂微转身不引起 140 单位目标跳变。 */
    private updatePartnerFollowFacing(dt: number): number {
        const p = this.player;
        const pf = p.facing >= 0 ? 1 : -1;
        if (Math.abs(p.vx) > 20) {
            this.partnerFollowFacing = pf;
            this.partnerFacingHold = 0;
        } else if (pf !== this.partnerFollowFacing) {
            this.partnerFacingHold += dt;
            if (this.partnerFacingHold >= 0.25) {
                this.partnerFollowFacing = pf;
                this.partnerFacingHold = 0;
            }
        } else {
            this.partnerFacingHold = 0;
        }
        return this.partnerFollowFacing;
    }

    /** 探测角色沿 dir 方向紧前方/身侧是否存在跳不过且占局部纵深的高障碍（如序章石柱）。 */
    private findBlockingHighBox(a: Actor, dir: number, probeDepth: number = a.depth): Box | undefined {
        if (dir === 0 || this.room.depth === undefined) {
            return undefined;
        }
        const half = a.w / 2;
        const probeMinX = dir > 0 ? a.x - half : a.x - half - 28;
        const probeMaxX = dir > 0 ? a.x + half + 28 : a.x + half;
        for (let i = 0; i < this.boxes.length; i++) {
            const b = this.boxes[i];
            if (b.passable === true || b.broken === true || b.hidden === true || b.soft === true || b.depth === undefined) {
                continue;
            }
            if (b.y1 - a.y <= 44) {
                continue;
            }
            if (a.y + a.h <= b.y0 + 0.001 || a.y >= b.y1 - 0.001) {
                continue;
            }
            if (probeMaxX <= b.x0 || probeMinX >= b.x1) {
                continue;
            }
            if (!overlapsDepth(probeDepth, b.depth, ACTOR_DEPTH_HALF)) {
                continue;
            }
            return b;
        }
        return undefined;
    }

    /** 为被高障碍挡住的同伴挑选最近的合法纵深绕行车道。 */
    private chooseBypassDepth(a: Actor, blocker: Box, preferredDepth: number): number | undefined {
        const road = this.room.depth;
        if (road === undefined || blocker.depth === undefined) {
            return undefined;
        }
        const frontLane = blocker.depth.min - ACTOR_DEPTH_HALF - 4;
        const backLane = blocker.depth.max + ACTOR_DEPTH_HALF + 4;
        const canFront = frontLane >= road.min;
        const canBack = backLane <= road.max;
        if (!canFront && !canBack) {
            return undefined;
        }
        if (canFront && canBack) {
            const frontCost = Math.abs(frontLane - a.depth) + Math.abs(preferredDepth - frontLane) * 0.4;
            const backCost = Math.abs(backLane - a.depth) + Math.abs(preferredDepth - backLane) * 0.4;
            return frontCost <= backCost ? frontLane : backLane;
        }
        return canFront ? frontLane : backLane;
    }

    /** 未操控的一方：站在出生点，跟着镜头外不动。D3 再接跟随与护送。 */
    private stepPartner(p: Actor, dt: number): void {
        const a = this.partner;
        if (!a.alive) {
            return;
        }
        a.crouch = false;
        a.h = a.w === CHILD_W ? CHILD_H : SOLDIER_H;
        a.vx = 0;
        a.depthSpeed = 0;
        this.fallY(a, dt);
    }

    /**
     * 小满的跟随与护送：目标点由 Escort 出，位移走统一的 slideX / fallY。
     * 检查站之外的房间没有护送数据，保持原地落体。
     */
    private stepEscort(dt: number, input: Input): void {
        const a = this.partner;
        a.depthSpeed = 0;
        if (!a.alive) {
            return;
        }
        if (this.room.key === "gatepath") {
            // 背起来之后只由 carryPose 更新背侧位置，不再走牵手位。
            if (this.carryOn) {
                return;
            }
            // 同行段：全程牵着手，她贴着周戍的侧手位同起同落，不会掉队。
            const p = this.player;
            a.depth = p.depth;
            a.facing = p.facing;
            a.crouch = false;
            a.h = CHILD_H;
            a.x = p.x - p.facing * (CHILD_W / 2 + 8);
            a.y = p.y;
            a.vy = 0;
            a.vx = p.vx;
            a.onGround = p.onGround;
            return;
        }
        if (!this.escortOn()) {
            a.vx = 0;
            this.fallY(a, dt);
            return;
        }
        const p = this.player;
        const dist = inReachDepth(p.depth, a.depth) ? Math.abs(p.x - a.x) : 1e9;
        const hadKnock1 = this.escort.knock1;
        const hadKnock2 = this.escort.knock2;
        this.calmConsumed = this.escort.update(input, p.x, p.facing, a.x, dist, p.depth, a.depth);
        // 安抚的第 12 / 36 拍是两次接触，各自只发一条 knock，供前端播手指与音效。
        if (!hadKnock1 && this.escort.knock1) {
            this.emit("knock", { count: 1, x: a.x, room: this.room.key });
        }
        if (!hadKnock2 && this.escort.knock2) {
            this.emit("knock", { count: 2, x: a.x, room: this.room.key });
        }
        a.crouch = this.escort.crouchPose;
        a.h = a.crouch ? CHILD_CROUCH_H : CHILD_H;
        if (this.escort.stopped) {
            a.vx = 0;
            a.depthSpeed = 0;
            resetNavState(this.partnerNav);
            this.fallY(a, dt);
            return;
        }
        const world = this.npcNavWorld(false);
        const followFace = this.updatePartnerFollowFacing(dt);
        let desiredX = this.escort.targetX;
        let desiredDepth = this.escort.state === "follow" ? p.depth : this.escort.targetDepth;
        if (this.escort.state === "follow") {
            const rawX = p.x - followFace * 30;
            const safe = projectSafeTarget(world, rawX, p.depth, p.x, p.depth, a.y, a.w, a.h, ACTOR_DEPTH_HALF);
            desiredX = safe.x;
            desiredDepth = safe.depth;
        }
        const res = stepNpcNav25D(world, {
            x: a.x,
            y: a.y,
            depth: a.depth,
            w: a.w,
            h: a.h,
            halfD: ACTOR_DEPTH_HALF,
            targetX: desiredX,
            targetDepth: desiredDepth,
            moveSpeed: CHILD_SPEED,
            depthSpeed: CHILD_SPEED * DEPTH_SPEED_RATIO,
            dt,
            arriveX: 6,
            arriveDepth: 0.25,
            jumpableMaxH: 44,
            allowJumpBlocked: true,
            probeDist: 28,
            stuckThreshold: 18,
        }, this.partnerNav);
        a.x = res.x;
        a.depth = res.depth;
        a.vx = res.vx;
        a.depthSpeed = res.depthSpeed;
        if (res.movedDirX !== 0) {
            a.facing = res.movedDirX;
        }
        // 仅对可跃上的矮台（高 <= 44）起跳；高障碍侧面或前方均走净空绕行，绝不原地死跳。
        const canJumpDepthLow = res.blockedDepth
            && res.blockerDepth !== undefined
            && (res.blockerDepth.y1 - a.y) <= 44
            && this.partnerNav.bypassDepth === undefined;
        if (a.onGround && !a.crouch && (res.canJumpBlocker || canJumpDepthLow)) {
            a.vy = CHILD_JUMP;
            a.onGround = false;
        }
        this.fallY(a, dt);
    }

    /** 这些房间的小满由护送逻辑驱动；序章要等递完东西才开始跟。 */
    private escortOn(): boolean {
        if (this.room.key === "tutorial") {
            return !this.childMode;
        }
        if (this.room.key === "checkpoint") {
            return true;
        }
        if (this.room.key === "gatepath") {
            return true;
        }
        if (this.room.key === "prologue" || this.room.key === "city_night") {
            return this.phase === "prologue-follow" || this.phase === "city-explore";
        }
        if (this.room.key === "escort1" || this.room.key === "escort2" || this.room.key === "escort3"
            || this.room.key === "escort4" || this.room.key === "escort5" || this.room.key === "north_road") {
            return true;
        }
        return this.room.key === "street";
    }

    /** 演出持有控制权：递物、关门数数、片尾。 */
    private storyLocked(): boolean {
        if (this.caughtT > 0) {
            return true;
        }
        if (this.isPrologueLike()
            && (this.phase === "prologue-wake" || this.phase === "prologue-shadow" || this.phase === "prologue-hide" || this.phase === "prologue-give")) {
            return true;
        }
        if (this.isGateLike() && (this.phase === "gate-farewell" || this.phase === "gate-count" || this.phase === "gate-wait" || this.phase === "gate-hand")) {
            return true;
        }
        if (this.room.key === "tower" && (this.phase === "tower-knock" || this.phase === "tower-given")) {
            return true;
        }
        if (this.room.key === "museum" && this.phase === "museum-knock") {
            return true;
        }
        // 工台面板打开时玩家站着选配方，世界不再推进（面板自己按 ui 拍走）。
        if (this.craftBench.active) {
            return true;
        }
        return false;
    }

    /** 城门送别：把控制权交给门外的小满，周戍留在门内。 */
    private swapToChild(x: number): void {
        const tmp = this.player;
        this.player = this.partner;
        this.partner = tmp;
        this.childMode = true;
        this.player.alive = true;
        this.player.x = this.ox + x;
        this.player.y = 0;
        this.player.depth = 0;
        this.player.depthSpeed = 0;
        this.player.vy = 0;
        this.player.vx = 0;
        this.player.onGround = true;
        this.player.crouch = false;
        this.player.h = CHILD_H;
        this.player.facing = 1;
        this.player.rollT = 0;
        this.coyoteT = 0;
        this.jumpBufT = 0;
        this.playerJumped = false;
        this.jumpCutActive = false;
        this.partner.alive = true;
        this.cam.x = this.player.x;
    }

    /** 序章逃柜收尾：把控制权交回周戍，小满留在倒柜边（蹲着等他递针套）。 */
    private swapToSoldier(x: number, childX: number): void {
        const tmp = this.player;
        this.player = this.partner;
        this.partner = tmp;
        this.childMode = false;
        this.player.alive = true;
        this.player.x = this.ox + x;
        this.player.y = 0;
        this.player.depth = 0;
        this.player.depthSpeed = 0;
        this.player.vy = 0;
        this.player.vx = 0;
        this.player.onGround = true;
        this.player.crouch = false;
        this.player.h = SOLDIER_H;
        this.player.facing = 1;
        this.player.rollT = 0;
        this.coyoteT = 0;
        this.jumpBufT = 0;
        this.playerJumped = false;
        this.jumpCutActive = false;
        this.partner.alive = true;
        this.partner.x = this.ox + childX;
        this.partner.y = 0;
        this.partner.depth = 0;
        this.partner.depthSpeed = 0;
        this.partner.vx = 0;
        this.partner.vy = 0;
        this.partner.onGround = true;
        this.partner.crouch = true;
        this.partner.h = CHILD_CROUCH_H;
        this.cam.x = this.player.x;
    }

    /** 剧情段分派。 */
    private stepStory(dt: number, input: Input): void {
        if (this.room.key === "city_night") {
            if (this.phase.indexOf("gate-") === 0) {
                this.stepGate(dt, input);
            } else {
                this.stepPrologue(dt, input);
            }
            return;
        }
        if (this.room.key === "prologue") {
            this.stepPrologue(dt, input);
        } else if (this.room.key === "street") {
            this.stepStreet(dt, input);
        } else if (this.room.key === "gate") {
            this.stepGate(dt, input);
        } else if (this.room.key === "gatepath") {
            this.stepGatePath();
        } else if (this.room.key === "tower") {
            this.stepTower(dt, input);
        } else if (this.room.key === "museum") {
            this.stepMuseum(dt, input);
        }
    }

    /** 序章：走近递针套，60 拍后她开始跟随，两人一起出门。 */
    /** 只有正式来源（标题「新的旅程」）才写跨局档案；章节直达/调试/试炼只预览。 */
    canPersistProgress(): boolean {
        return !this.isCampaign && this.run.source === "official";
    }

    /** 井口开放条件：正式局、两种结局都走过，且还没取到穿梭器。 */
    wellWindow(): boolean {
        return this.canPersistProgress()
            && !this.archive.artifactOwned && this.archive.childCleared && this.archive.soldierCleared;
    }

    /** 玩家是否站在井沿旁（city_night 位于倒柜左后侧安全区 x=44..116, depth=56；旧 prologue 保留 x=430, depth=0）。 */
    nearWell(): boolean {
        return Math.abs(this.player.x - (this.ox + this.wellX)) <= 44
            && this.player.y < 20
            && Math.abs(this.player.depth - this.wellDepth) <= INTERACT_DEPTH_REACH + 10;
    }

    /**
     * 井口主动交互：只在等待段、双通关、未取过、站在井沿时成立。
     * 返回 true 表示进入拾取演出；重复调用与窗口前后一律拒绝，不重复发。
     */
    pickWell(): boolean {
        if (!this.wellWindow() || this.wellTaken || this.phase !== "prologue-wait" || !this.nearWell()) {
            return false;
        }
        this.phase = "prologue-well";
        this.phaseTick = 0;
        this.wellOpen = false;
        this.flashSet("井沿 · 伸手下去", 1.4);
        this.log("旧井拾取");
        return true;
    }

    private stepPrologue(dt: number, input: Input): void {
        const child = this.partner;
        if (this.museumReturn) {
            // 从馆里回柜边：站回倒柜右侧安全位，仍要递荷包腰牌、仍要跟到门口。
            this.museumReturn = false;
            this.phase = "prologue-wait";
            this.phaseTick = 0;
            this.player.x = this.ox + 268;
            this.player.y = 0;
            this.player.depth = 0;
            this.flashSet("回到柜边 · 小满还在柜后", 1.6);
        }
        // P01 叫醒：黑场听父亲唤「小满」，睁眼后门缝里的影子压过来。演出期间锁控。
        if (this.phase === "prologue-wake") {
            this.introTick += 1;
            if (this.introTick === 60) {
                this.flashSet("门外有人唤 · 小满", 1.2);
            }
            if (this.introTick >= PROLOGUE_WAKE_TICKS) {
                this.phase = "prologue-shadow";
                this.introTick = 0;
                this.flashSet("门缝里两道影子", 1.2);
                this.emit("prologueBeat", { beat: "wake", ticks: PROLOGUE_WAKE_TICKS });
            }
            return;
        }
        if (this.phase === "prologue-shadow") {
            this.introTick += 1;
            if (this.introTick >= PROLOGUE_SHADOW_TICKS) {
                // 瓷碗滚到脚边，同拍起表限时逃柜：控制权交给门口的小满。
                this.phase = "prologue-escape";
                this.introTick = 0;
                this.escapeRemaining = this.escapeDuration;
                this.escapeRetryCount = 0;
                this.swapToChild(100);
                this.flashSet("逃进倒柜 · 限时 " + this.escapeDuration.toFixed(1) + " 秒", 1.6);
                this.emit("prologueBeat", {
                    beat: "escape", ticks: PROLOGUE_SHADOW_TICKS, duration: this.escapeDuration,
                });
            }
            return;
        }
        if (this.phase === "prologue-escape") {
            this.escapeRemaining = Math.max(0, this.escapeRemaining - STEP);
            if (this.player.x >= this.ox + PROLOGUE_CABINET_X) {
                // 贴到柜边：拉门入柜，红晕收尽，柜外脚步渐远。
                this.phase = "prologue-hide";
                this.introTick = 0;
                this.player.vx = 0;
                this.player.crouch = true;
                this.player.h = CHILD_CROUCH_H;
                this.flashSet("柜门合上 · 屏住呼吸", 1.4);
                this.emit("prologueBeat", {
                    beat: "hide", x: this.player.x,
                    delay: this.escapeDuration - this.escapeRemaining,
                });
                return;
            }
            if (this.escapeRemaining <= 0) {
                // 超时退回门口重来：不扣血、不写档案。
                this.escapeRetryCount += 1;
                this.player.x = this.ox + 100;
                this.player.y = 0;
                this.player.depth = 0;
                this.player.vx = 0;
                this.player.vy = 0;
                this.escapeRemaining = this.escapeDuration;
                this.flashSet("再快一点 · 退回门口", 1.4);
                this.emit("prologueBeat", { beat: "escapeRetry", attempt: this.escapeRetryCount });
                return;
            }
            return;
        }
        if (this.phase === "prologue-hide") {
            this.introTick += 1;
            if (this.introTick >= PROLOGUE_HIDE_TICKS) {
                // 柜内留半拍静默，切回周戍视角：他蹲到柜边递红布荷包与铜腰牌（x=268 零穿柜）。
                this.phase = "prologue-wait";
                this.phaseTick = 0;
                this.introTick = 0;
                this.swapToSoldier(268, 300);
                this.flashSet("周戍蹲到柜边 · 点 E 递出红布荷包与铜腰牌", 1.6);
                this.emit("prologueBeat", { beat: "wait", ticks: PROLOGUE_HIDE_TICKS });
            }
            return;
        }
        // 井口只在「进屋寻小满、尚未靠柜特写」的等待段可见；拿到穿梭器就消失。
        this.wellOpen = this.phase === "prologue-wait" && this.wellWindow() && !this.wellTaken;
        if (this.phase === "prologue-wait") {
            child.crouch = true;
            child.h = CHILD_CROUCH_H;
            if (this.wellOpen && input.interact.pressed && this.nearWell()) {
                this.pickWell();
                return;
            }
            // 拿到穿梭器后，仅正式进度在井沿再按一次进馆；章节/调试预览不泄漏进馆。
            if (!this.wellOpen && this.canPersistProgress() && this.archive.artifactOwned && !this.archive.museumSeen
                && this.nearWell() && input.interact.pressed) {
                this.archive.museumPhase = "well_reflect";
                this.archiveDirty = true;
                this.requestRoom("museum", "初次使用 · 时间穿梭器");
                return;
            }
            const reach = this.room.story === undefined || this.room.story.prologue === undefined
                ? 46 : this.room.story.prologue.giveReach;
            const near = Math.abs(this.player.x - child.x) <= reach && inReachDepth(this.player.depth, child.depth);
            if (near && input.interact.pressed) {
                this.phase = "prologue-give";
                this.phaseTick = 0;
                this.flashSet("递出母亲红布荷包与铜腰牌", 1.0);
            }
            return;
        }
        if (this.phase === "prologue-well") {
            // 沿倒柜左后安全道走到后院旧井，伸手取「时间穿梭器」：只发一次、立刻记进档案。
            this.phaseTick += 1;
            if (this.phaseTick === 12) {
                this.flashSet("井底有光 · 一截古铜罗盘柄", 1.2);
            } else if (this.phaseTick >= 30) {
                this.phase = "prologue-wait";
                this.phaseTick = 0;
                this.wellTaken = true;
                this.wellOpen = false;
                this.run.archive.artifactOwned = true;
                this.archiveDirty = true;
                this.emit("artifactFound", {
                    x: this.ox + this.wellX, y: 0, depth: this.wellDepth, room: this.room.key, once: true,
                    source: this.run.source,
                });
                this.flashSet("时间穿梭器 · 收进袖口", 2.0);
                this.log("井底取到时间穿梭器");
            }
            return;
        }
        if (this.phase === "prologue-give") {
            this.phaseTick += 1;
            if (this.phaseTick === 36) {
                this.flashSet("母亲红布荷包与铜腰牌递过去", 0.9);
            } else if (this.phaseTick === 108) {
                this.flashSet("托孤短笺折进红布荷包", 1.0);
            } else if (this.phaseTick >= PROLOGUE_GIVE_TICKS) {
                this.phase = "prologue-follow";
                this.phaseTick = 0;
                child.crouch = false;
                child.h = CHILD_H;
                this.flashSet("她跟上了", 1.2);
                this.startStoryDialog("prologue_brief", INTERACTIVE_STORY_SEQUENCES.prologue_brief);
            }
            return;
        }
        // 跟随段：经过周家门槛时触发非阻塞行进对话，再自然步入后院与集市
        if (this.room.key === "city_night") {
            if (this.player.x >= this.ox + 560 && this.run.story.segments["walk_threshold"] !== true) {
                this.run.story.segments["walk_threshold"] = true;
                this.emit("storyBeat", {
                    beat: "walk_dialogue",
                    key: "threshold_walk",
                    lines: WALK_STORY_SEQUENCES.threshold_walk,
                    x: this.player.x,
                    room: "city_night",
                });
            }
            if (this.player.x >= this.ox + 660) {
                this.phase = "city-explore";
                this.phaseTick = 0;
                this.run.joined = true;
                this.hp = this.maxHp;
                this.checkpoint = 660;
                this.sessionDirty = true;
                this.emit("storyBeat", { beat: "city_out", x: this.player.x, room: "city_night" });
            }
            return;
        }
        if (this.player.x >= this.ox + 660 && child.x >= this.ox + 620) {
            const next = this.run.source === "debug" ? "street" : "s1-crossroad";
            this.requestRoom(next, "序章跟到门口");
            this.flashSet(next === "s1-crossroad" ? "进十字街" : "进街道", 1.2);
        }
    }

    /** 第一幕无缝夜城探索段（后院 → 城西集市与布行 → 石牌楼与候检院 → 军粮棚 → 无缝踏入北城门广场）。 */
    private stepCityNight(dt: number, input: Input): void {
        const p = this.player;
        if (this.reloadT > 0) {
            this.reloadT -= 1;
        }
        if (this.bracedShield !== undefined) {
            this.bracedShield.x = p.x + p.facing * 26;
            this.bracedShield.y = p.y;
            const shBox = this.boxes.find((b) => b.id === "braced_shield");
            if (shBox !== undefined) {
                shBox.x0 = this.bracedShield.x - 15;
                shBox.x1 = this.bracedShield.x + 15;
                shBox.y0 = this.bracedShield.y;
                shBox.y1 = this.bracedShield.y + this.bracedShield.h;
            }
        }
        // 自动拾取路边物资（3D 平面水平与纵深独立校验）
        let i = 0;
        for (i = 0; i < this.pickups.length; i++) {
            const pk = this.pickups[i];
            if (this.run.taken[pk.id] === true) {
                continue;
            }
            const sameDepth = overlapsDepth(p.depth, { min: (pk.depth ?? 0) - 18, max: (pk.depth ?? 0) + 18 }, ACTOR_DEPTH_HALF);
            const dy = Math.abs(pk.y - p.y);
            if (Math.abs(pk.x - p.x) >= 48 || dy >= 56 || !sameDepth) {
                continue;
            }
            if (this.addItem(pk.kind)) {
                this.run.taken[pk.id] = true;
                this.flashSet("拾取 " + pk.label, 1.0);
                this.emit("pickup", { kind: pk.kind, x: pk.x, y: pk.y, label: pk.label });
            }
        }
        // 小满受惊安抚与二维立体掩体躲避更新
        this.calmConsumed = false;
        if (this.partner.alive && this.run.joined
            && (this.escort.fear > 0 || this.escort.state !== "follow")) {
            const dist = inReachDepth(p.depth, this.partner.depth) ? Math.abs(p.x - this.partner.x) : 1e9;
            const hadK1 = this.escort.knock1;
            const hadK2 = this.escort.knock2;
            this.calmConsumed = this.escort.update(input, p.x, p.facing, this.partner.x, dist, p.depth, this.partner.depth);
            if (!hadK1 && this.escort.knock1) {
                this.emit("knock", { count: 1, x: this.partner.x, room: this.room.key });
            }
            if (!hadK2 && this.escort.knock2) {
                this.emit("knock", { count: 2, x: this.partner.x, room: this.room.key });
            }
            this.partner.crouch = this.escort.crouchPose;
            this.partner.h = this.partner.crouch ? CHILD_CROUCH_H : CHILD_H;
        }
        // 经过石牌楼时触发非阻塞行进对话（承接序章交代北塔灯与敲两下暗号）
        if (p.x >= 2780 && this.run.story.segments["walk_archway"] !== true) {
            this.run.story.segments["walk_archway"] = true;
            this.emit("storyBeat", {
                beat: "walk_dialogue",
                key: "archway_walk",
                lines: WALK_STORY_SEQUENCES.archway_walk,
                x: p.x,
                room: "city_night",
            });
        }
        // 机关与红布板车交互
        const cartOwnsInteract = this.room.cart.bodyW > 0 && !this.cartDocked && (this.gripping || this.cartHandleInReach());
        if (!this.calmConsumed && !this.stepCraft(input) && input.interact.pressed && !cartOwnsInteract) {
            const b = this.nearbyCampaignMechanism();
            if (b !== undefined) {
                this.useInteract(b);
            } else {
                this.useTacticalItem();
            }
        }
        this.stepCampaignCart(dt, input);

        // 动态分区记录与平滑检查点（零黑屏）
        const prevZone = this.cityZone;
        if (p.x >= 5340) {
            this.cityZone = 3;
        } else if (p.x >= 2740) {
            this.cityZone = 2;
        } else if (p.x >= 940) {
            this.cityZone = 1;
        } else {
            this.cityZone = 0;
        }
        if (this.cityZone !== prevZone) {
            if (this.cityZone === 1 && this.checkpoint < 980) {
                this.checkpoint = 980;
                this.sessionDirty = true;
            } else if (this.cityZone === 2 && this.checkpoint < 2780) {
                this.checkpoint = 2780;
                this.sessionDirty = true;
            } else if (this.cityZone === 3 && this.checkpoint < 5520) {
                this.checkpoint = 5520;
                this.sessionDirty = true;
            }
        }
        if (p.x >= 3940 && this.checkpoint < 3940) {
            this.checkpoint = 3940;
            this.sessionDirty = true;
        }

        // 踏入北城门广场（x >= 5540）：无缝转入北城门 35 秒 3 波守点前奏（gate-idle），清空城内残余敌兵并补满状态
        if (p.x >= 5540) {
            this.phase = "gate-idle";
            this.phaseTick = 0;
            this.gateTick = 0;
            this.gateSpawned = 0;
            this.gateWoundWarned = false;
            this.enemies = [];
            this.projectiles = [];
            this.resetGateKegs();
            this.hp = this.maxHp;
            this.checkpoint = 5540;
            this.sessionDirty = true;
            this.escort.fear = 0;
            this.escort.state = "follow";
            this.partner.crouch = false;
            this.partner.h = CHILD_H;
            if (this.partner.x < 5460) {
                this.placeActorSafely(this.partner, 5490, 0, 0);
            }
            resetNavState(this.partnerNav);
            this.emit("storyBeat", { beat: "enter_gate_square", x: p.x, room: "city_night" });
        }
    }

    /** 街道：清完两个敌兵后两人走到街尾出口（正式/选章进 S1 十字街，调试单房保留回退 checkpoint）。 */
    private stepStreet(dt: number, input: Input): void {
        const p = this.player;
        const c = this.partner;
        if (p.x >= this.ox + 900 && c.x >= this.ox + 860) {
            const next = this.run.source === "debug" ? "checkpoint" : "s1-crossroad";
            this.requestRoom(next, "两人都到街尾");
            this.flashSet(next === "s1-crossroad" ? "进十字街" : "到检查站", 1.2);
        }
    }

    /** 北城门 35 秒紧凑 3 波攻防：第 1 波单火器手试探、第 2 波火器+持盾立体压进、第 3 波火器+破障终段决战。 */
    private spawnGateWave(): Enemy {
        const idx = this.gateSpawned++;
        const g = this.room.story?.gate;
        const baseSpawnX = g !== undefined ? (g.doorX - 240) : (this.ox + 620);
        const leadDepth = idx === 0 ? 0 : (idx === 1 ? -50 : 52);
        const lead: Enemy = {
            x: baseSpawnX + idx * 54, y: 0, depth: leadDepth, w: 26, h: 84,
            alive: true, hitT: 0, warnT: 0, fireCd: 72 + idx * 24,
            kind: "gunner", homeX: baseSpawnX + idx * 54, homeDepth: leadDepth,
            facing: -1, vx: 0, depthSpeed: 0, knockVx: 0, attackPhase: "none", swingT: 0,
            awake: true, squad: idx * 2, nav: createNavState(),
            strafeT: 0.7, strafeGoalDepth: leadDepth, peeking: false,
        };
        this.enemies.push(lead);
        if (idx === 1) {
            const shieldX = baseSpawnX + 128;
            this.enemies.push({
                x: shieldX, y: 0, depth: 48, w: 26, h: 84,
                alive: true, hitT: 0, warnT: 0, fireCd: 110,
                kind: "shield", shieldHp: 2, shieldHpMax: 2, drop: "none",
                homeX: shieldX, homeDepth: 48, facing: -1, vx: 0, depthSpeed: 0, knockVx: 0,
                attackPhase: "none", swingT: 0, awake: true, squad: idx * 2 + 1, nav: createNavState(),
            });
        } else if (idx === 2) {
            const brkX = baseSpawnX + 148;
            this.enemies.push({
                x: brkX, y: 0, depth: -44, w: 26, h: 84,
                alive: true, hitT: 0, warnT: 0, fireCd: 110,
                kind: "breaker", drop: "none",
                homeX: brkX, homeDepth: -44, facing: -1, vx: 0, depthSpeed: 0, knockVx: 0,
                attackPhase: "none", swingT: 0, awake: true, squad: idx * 2 + 1, nav: createNavState(),
            });
        }
        return lead;
    }

    /** 从磁盘续读守点；房间内主动重试仍走原来的检查点逻辑。 */
    restoreGateSession(s: SessionSave): void {
        const g = this.room.story?.gate;
        if (g === undefined) return;
        this.gateFailCount = s.gateFailCount ?? 0;
        if (s.settled || (s.phase !== "gate-hold" && s.phase !== "gate-idle")) return;
        this.invulnT = Math.min(INVULN_HIT_TICKS, s.gateInvuln ?? 0);
        this.gateNeedConfirm = s.phase === "gate-idle" && s.gateNeedConfirm === true;
        this.gateRestartArmed = !this.gateNeedConfirm;
        if (s.phase === "gate-idle" && !this.gateNeedConfirm) {
            if (s.partnerX !== undefined && s.partnerX >= 0) {
                const px = Math.max(this.room.minX + this.partner.w / 2, Math.min(g.waitX, s.partnerX));
                this.placeActorSafely(this.partner, px, s.partnerY ?? 0, s.partnerDepth ?? 0);
            }
            return;
        }
        this.partner.x = g.waitX;
        if (s.phase !== "gate-hold") return;
        this.phase = "gate-hold";
        this.gateTick = Math.min(s.gateTick ?? 0, g.holdTicks - 1);
        while (this.gateSpawned < GATE_WAVE_MARKS.length && this.gateTick > GATE_WAVE_MARKS[this.gateSpawned]) {
            const saved = s.gateEnemies?.[this.gateSpawned];
            const enemy = this.spawnGateWave();
            // 旧档仅记录已守时间，已到点的批次从各自的初始开火冷却恢复。
            if (saved !== undefined) {
                enemy.x = Math.max(this.room.minX, Math.min(this.room.maxX, saved.x));
                enemy.alive = saved.alive;
                enemy.warnT = Math.min(WARN_TICKS, saved.warnT);
                enemy.fireCd = saved.fireCd;
            }
        }
    }

    /** 城门：两人就位 → 45 秒守点 → 门边按 E 送别 → 关门数到二十 → 新按 D 迈步。 */
    private stepGate(dt: number, input: Input): void {
        const g = this.room.story === undefined ? undefined : this.room.story.gate;
        if (g === undefined) {
            return;
        }
        const p = this.player;
        if (this.gateBarrierFlashCd > 0) {
            this.gateBarrierFlashCd -= 1;
        }
        if (this.phase === "gate-idle") {
            // 这一段小满自己走向门洞等待点，就位后站住；周戍自由回绞盘。
            // 无缝夜城里北城门绞盘（5720、高 60）正压在中道上，她跳不过去；
            // 复用同行段的「高障碍纵深绕行」先切空车道绕过再回中道，避免「撞墙→起跳」原地死跳。
            const a = this.partner;
            const gap = g.waitX - a.x;
            if (Math.abs(gap) > 3) {
                const world = this.npcNavWorld(false);
                const res = stepNpcNav25D(world, {
                    x: a.x,
                    y: a.y,
                    depth: a.depth,
                    w: a.w,
                    h: CHILD_H,
                    halfD: ACTOR_DEPTH_HALF,
                    targetX: g.waitX,
                    targetDepth: 0,
                    moveSpeed: CHILD_SPEED,
                    depthSpeed: CHILD_SPEED * DEPTH_SPEED_RATIO,
                    dt,
                    arriveX: 3,
                    arriveDepth: 0.5,
                    jumpableMaxH: 44,
                    allowJumpBlocked: true,
                    probeDist: 28,
                    stuckThreshold: 18,
                }, this.partnerNav);
                a.x = res.x;
                a.depth = res.depth;
                a.vx = res.vx;
                a.depthSpeed = res.depthSpeed;
                a.facing = res.movedDirX !== 0 ? res.movedDirX : (gap > 0 ? 1 : -1);
                if (res.canJumpBlocker && a.onGround) {
                    a.vy = CHILD_JUMP;
                    a.onGround = false;
                }
                this.fallY(a, dt);
            } else {
                a.vx = 0;
                a.x = g.waitX;
                resetNavState(this.partnerNav);
                // 就位时把纵深收回中道：门洞等待点是中道站位，后续牵手/出门从 m 线出发。
                const previousDepth = a.depth;
                const travel = CHILD_SPEED * DEPTH_SPEED_RATIO * dt;
                this.slideDepth(a, Math.max(-travel, Math.min(travel, 0 - previousDepth)));
                a.depthSpeed = dt > 0 ? (a.depth - previousDepth) / dt : 0;
                this.fallY(a, dt);
            }
            // 方案 A：中道走入左侧绞盘区（15..182）自动就位；若在上下道或台顶，近处按 E 直接归位并开守。
            const nearWinch = this.isNearGateWinchZone(p);
            const atWinch = this.isAtGateWinch(p);
            const atWait = this.isGatePartnerReady();
            const snapWinchIfNeeded = (): void => {
                if (!inReachDepth(p.depth) || p.y >= 20) {
                    const winchLeft = g.winchX - 78;
                    const winchRight = g.winchX - 18;
                    const snapX = (p.x + p.w / 2 > winchLeft && p.x - p.w / 2 < winchRight) ? g.winchX : p.x;
                    this.placeActorSafely(p, snapX, 0, 0);
                }
            };
            if (this.gateNeedConfirm) {
                // 倒地之后不自动重开：站位到位也要玩家按一次 E，确认「我知道要重来」。
                // 倒地当拍烧掉的那次 E 不算新按：必须先看到松开，下一次按下才生效。
                if (!input.interact.held) {
                    this.gateRestartArmed = true;
                }
                if (this.gateRestartArmed && nearWinch && atWait && input.interact.pressed) {
                    snapWinchIfNeeded();
                    this.gateNeedConfirm = false;
                    this.gateRestartArmed = true;
                    this.phase = "gate-hold";
                    this.gateTick = 0;
                    this.gateSpawned = 0;
                    this.flashSet("重新就位 · 守点开始", 1.4);
                    this.emit("gateRestart", { failCount: this.gateFailCount });
                }
                return;
            }
            if ((atWinch && atWait) || (nearWinch && atWait && input.interact.pressed)) {
                snapWinchIfNeeded();
                this.phase = "gate-hold";
                this.gateTick = 0;
                this.gateSpawned = 0;
                this.flashSet("两人就位 · 守点开始", 1.4);
                this.startStoryDialog("gate_pre_hold", INTERACTIVE_STORY_SEQUENCES.gate_pre_hold);
            }
            return;
        }
        if (this.phase === "gate-hold") {
            this.gateTick += 1;
            // 35 秒（2100 拍）紧凑 3 波敌兵：第 0 / 11 / 22 秒；出场 ID 各自独立，只登一次。
            while (this.gateSpawned < GATE_WAVE_MARKS.length && this.gateTick > GATE_WAVE_MARKS[this.gateSpawned]) {
                const idx = this.gateSpawned;
                this.spawnGateWave();
                this.flashSet("敌兵压境 · 第 " + (idx + 1) + "/3 波", 1.0);
            }
            if (this.gateTick === 720) {
                this.flashSet("棚布落下", 1.0);
            } else if (this.gateTick === 1620) {
                this.flashSet("门底透进冷光了", 1.0);
            }
            if (this.gateTick >= g.holdTicks) {
                // 殿后最后一拍的伤害已由 stepEnemies 结算完，此刻只取血。
                // 路线要等她真正过门（门洞送别确认）才锁，演出中途不提交结局。
                this.captureGateBlood();
                this.phase = "gate-send";
                this.phaseTick = 0;
                // 撤预警与在飞弹丸：敌兵冻结，让玩家走到门边。
                this.enemies = [];
                this.projectiles = [];
                this.flashSet("守满了 · 到门边按 E 送她", 2.0);
            }
            return;
        }
        if (this.phase === "gate-send") {
            const near = Math.abs(p.x - g.doorX) <= 60 && inReachDepth(p.depth);
            if (near && input.interact.pressed) {
                // 送别确认 = 小满安全过门：此刻才提交路线，且只提交一次；
                // 正式与选章先演独立 P05 送别再入 24s 数到二十（零叠字叠音），debug 单房回归保持直入 gate-count。
                this.commitRoute();
                this.swapToChild(g.doorX + 30);
                this.phase = this.run.source === "debug" ? "gate-count" : "gate-farewell";
                this.phaseTick = 0;
                this.countTick = 0;
                this.gateCountDoneEmitted = false;
                // 送别时已经按着 D 的不算「新按」，必须先松开。
                this.countArmed = false;
                this.countPrevMove = input.moveX;
                this.flashSet("门开了 · 送她出去", 1.8);
            }
            return;
        }
        if (this.phase === "gate-farewell") {
            this.phaseTick += 1;
            this.countPrevMove = input.moveX;
            if (this.phaseTick >= GATE_FAREWELL_TICKS) {
                this.phase = "gate-count";
                this.phaseTick = 0;
                this.countTick = 0;
                this.gateCountDoneEmitted = false;
                this.countArmed = false;
            }
            return;
        }
        if (this.phase === "gate-count") {
            this.countTick += 1;
            if (this.behindGatePulse > 0) {
                this.behindGatePulse = Math.max(0, this.behindGatePulse - dt * 2.4);
            }
            const curNum = gateCountAtTick(this.countTick);
            if (this.countTick < GATE_COUNT_END) {
                const wasListening = this.listeningDoor;
                this.listeningDoor = input.interact.held;
                if (this.listeningDoor && !wasListening) {
                    this.flashSet(
                        this.behindGateSilent ? "贴耳听门 · 门后彻底安静下来了……" : "贴耳听门 · 门后仍有搏斗闷响",
                        1.0,
                    );
                    this.emit("storyBeat", {
                        beat: "listen_door",
                        silent: this.behindGateSilent,
                        count: curNum,
                        room: this.room.key,
                    });
                }
            } else {
                this.listeningDoor = false;
            }
            if (this.countTick === 240) {
                this.flashSet("门关上", 0.9);
            }
            // 5 次门后战斗闷响（全部落在第 13 声前），第 13 声起绝对死寂
            if (this.countTick === 72) {
                this.behindGatePulse = 1.0;
                this.emit("storyBeat", { beat: "behind_gate_lock", index: 1, count: curNum, listening: this.listeningDoor, room: this.room.key });
            } else if (this.countTick === 150) {
                this.behindGatePulse = 1.0;
                this.emit("storyBeat", { beat: "behind_gate_shot", index: 2, count: curNum, listening: this.listeningDoor, room: this.room.key });
            } else if (this.countTick === 230) {
                this.behindGatePulse = 0.9;
                this.emit("storyBeat", { beat: "behind_gate_clash", index: 3, count: curNum, listening: this.listeningDoor, room: this.room.key });
            } else if (this.countTick === 310) {
                this.behindGatePulse = 1.0;
                this.emit("storyBeat", { beat: "behind_gate_shot", index: 4, count: curNum, listening: this.listeningDoor, room: this.room.key });
            } else if (this.countTick === 395) {
                this.behindGatePulse = 1.0;
                this.emit("storyBeat", { beat: "behind_gate_thud", index: 5, count: curNum, listening: this.listeningDoor, room: this.room.key });
            } else if (this.countTick === 435 && !this.behindGateSilent) {
                this.behindGateSilent = true;
                this.behindGatePulse = 0;
                this.emit("storyBeat", { beat: "behind_gate_silent", count: 13, listening: this.listeningDoor, room: this.room.key });
            }
            if (this.countTick >= GATE_COUNT_END && !this.gateCountDoneEmitted) {
                this.gateCountDoneEmitted = true;
                this.listeningDoor = false;
                this.emit("gateCountDone", {
                    route: this.storyRoute, countTick: this.countTick,
                    hpAtGate: this.hpAtGate, maxHpAtGate: this.maxHpAtGate,
                });
                if (this.storyRoute === "soldier") {
                    // 男主线：数完听见侧墙两下轻叩，风台待机一直安全。
                    this.phase = "gate-wait";
                    this.phaseTick = 0;
                    this.knocks = 1;
                    this.emit("knock", { count: 1, x: this.ox + g.doorX + 70, room: "gate" });
                    // 数完还按着 E 或前端长按意图的不算「重新按住」，必须先松开再按。
                    this.handArmed = !input.interact.held && !this.intentGateReunionHold;
                    this.flashSet("两下轻叩 · 按住 E 牵起她", 2.4);
                } else {
                    this.flashSet("数到二十", 2.2);
                }
            }
            // 16 秒（960 拍）之后才认「新按下」：上一拍没按、这一拍按下。
            const prevMove = this.countPrevMove;
            this.countPrevMove = input.moveX;
            if (this.countTick >= GATE_COUNT_END && this.storyRoute !== "soldier") {
                if (prevMove <= 0 && input.moveX > 0) {
                    this.countArmed = true;
                }
                if (this.countArmed && input.moveX > 0) {
                    this.phase = "gate-walk";
                    this.phaseTick = 0;
                    this.flashSet("她迈出第一步", 1.4);
                    this.emit("storyExit", { route: "child", via: "walk", countTick: this.countTick, hp: this.hp, maxHp: this.maxHp });
                }
            }
            return;
        }
        this.listeningDoor = false;
        if (this.phase === "gate-wait") {
            // 风台待机：没有敌兵、不再扣血，玩家可以想按多久就按多久。
            this.phaseTick += 1;
            if (this.phaseTick === 12) {
                this.knocks = 2;
                this.emit("knock", { count: 2, x: this.ox + g.doorX + 70, room: "gate" });
                this.flashSet("第二下 · 她抬手了", 1.6);
            }
            const held = input.interact.held || this.intentGateReunionHold;
            if (!held) {
                if (this.handTicks > 0) {
                    this.emit("handRelease", { handTicks: this.handTicks, handNeedTicks: GATE_HAND_TICKS });
                }
                this.handTicks = 0;
                this.handArmed = true;
                return;
            }
            if (this.handArmed) {
                this.handTicks += 1;
                if (this.handTicks >= GATE_HAND_TICKS) {
                    this.intentGateReunionHold = false;
                    this.phase = "gate-hand";
                    this.phaseTick = 0;
                    this.handDone = true;
                    this.tied = true;
                    this.emit("handHeld", { handTicks: this.handTicks, handNeedTicks: GATE_HAND_TICKS });
                    if (!this.lineSaid) {
                        this.lineSaid = true;
                        this.emit("storyLine", { who: "周戍", text: "我们走吧。" });
                    }
                    this.flashSet("我们走吧。", 3.0);
                }
            }
            return;
        }
        if (this.phase === "gate-hand") {
            // 牵手演出：袖口先入画，她抓住；演出结束后交回移动，进同行段。
            this.phaseTick += 1;
            if (this.phaseTick === 30) {
                this.flashSet("袖口先入画 · 她抓住了", 1.8);
            } else if (this.phaseTick >= 90 && this.wantRoom === "") {
                this.emit("storyExit", { route: "soldier", via: "hand", handTicks: this.handTicks, hp: this.hp, maxHp: this.maxHp });
                const nextMale = this.room.key === "city_night" ? "north_road" : "gatepath";
                this.requestRoom(nextMale, "牵手同行");
            }
            return;
        }
        // gate-walk：她自己走，玩家可以控。
        if (this.phase === "gate-walk") {
            if (this.player.x >= g.exitX) {
                this.requestRoom("outside", "走出城门");
                this.flashSet("出城门 · 城外", 1.4);
            }
        }
    }

    /**
     * 守点末拍取血：只记下最后一拍伤害结算后的血量与上限。
     * 这里不判定路线，也不发锁线事件——小满还没过门。
     */
    private captureGateBlood(): void {
        this.hpAtGate = this.hp;
        this.maxHpAtGate = this.maxHp;
    }

    /**
     * 门洞送别确认后锁存路线：只做一次。
     * 重试与续读都从快照恢复，不再按新房满血或有损血量重算。
     */
    private commitRoute(): void {
        if (this.storySettled) {
            return;
        }
        const maxHp = this.maxHpAtGate > 0 ? this.maxHpAtGate : (this.maxHp > 0 ? this.maxHp : 1);
        const hp = this.hpAtGate >= 0 ? this.hpAtGate : this.hp;
        this.hpAtGate = hp;
        this.maxHpAtGate = this.maxHpAtGate > 0 ? this.maxHpAtGate : this.maxHp;
        this.storyRoute = 100 * hp >= GATE_ROUTE_PERCENT * maxHp ? "soldier" : "child";
        this.storySettled = true;
        this.sessionDirty = true;
        this.emit("storyRouteLocked", {
            route: this.storyRoute, hp: this.hp, maxHp: this.maxHp,
            hpAtGate: this.hpAtGate, maxHpAtGate: this.maxHpAtGate,
        });
        this.flashSet(this.storyRoute === "soldier" ? "她还够得着你 · 牵手" : "她替你数完 · 出门", 2.4);
    }

    /** 把本房的血量与演出拍写回跨房快照；R 重试与切房续读都靠它。 */
    private syncStory(): void {
        const s = this.run.story;
        if (s === undefined) {
            return;
        }
        s.hp = this.hp;
        s.maxHp = this.maxHp;
        s.route = this.storyRoute;
        s.settled = this.storySettled;
        s.hpAtGate = this.hpAtGate;
        s.maxHpAtGate = this.maxHpAtGate;
        s.handDone = this.handDone;
        s.lineSaid = this.lineSaid;
        s.tied = this.tied;
        s.carry = this.carryOn;
        s.museumReturn = this.museumReturn;
        s.escortDone = this.escortDone;
        s.craftedWeapon = this.run.story.craftedWeapon;
        s.equippedWeapon = this.equippedWeapon;
        s.ending = this.run.story.ending;
        if (this.room.key === "gate" || this.room.key === "gatepath" || this.room.key === "city_night") {
            if (this.room.key !== "city_night"
                || this.phase === "prologue-wait" || this.phase === "prologue-give" || this.phase === "prologue-follow"
                || this.phase === "city-explore" || this.phase.indexOf("gate-") === 0) {
                s.phase = this.phase;
                s.phaseTick = this.phaseTick;
            }
        }
        if (this.isGateLike()) {
            s.countTick = this.countTick;
            s.handTicks = this.handTicks;
        }
        if (this.room.key === "prologue") {
            // 序章只记可续读的段（递针套/跟随）；P01/P02 每次重开都重播。
            if (this.phase === "prologue-wait" || this.phase === "prologue-give" || this.phase === "prologue-follow") {
                s.phase = this.phase;
                s.phaseTick = this.phaseTick;
            }
        }
        if (this.room.key === "tower") {
            // 北塔：门廊/值夜室的中途阶段可续读；片尾不写，避免重进直接跳结局。
            if (this.phase === "tower-knock" || this.phase === "tower-enter" || this.phase === "tower-desk" || this.phase === "tower-given") {
                s.phase = this.phase;
                s.phaseTick = this.phaseTick;
            }
        }
    }

    /** 同行段：牵手走到高石阶，蹲下把她背起来，再走进第一间护送房。 */
    private stepGatePath(): void {
        const gp = this.room.story === undefined ? undefined : this.room.story.gatepath;
        if (this.phase === "gatepath-start") {
            if (gp !== undefined && this.player.onGround && this.player.x >= gp.carryX && !this.carryOn) {
                this.carryOn = true;
                this.phase = "gatepath-carry";
                this.phaseTick = 0;
                this.pathDone = true;
                this.escortDone = false;
                this.emit("gatePathEnd", { x: this.player.x, tied: this.tied, ticks: this.ticks });
                this.emit("carryStart", { x: this.player.x, tied: this.tied, route: this.storyRoute, ticks: this.ticks });
                this.flashSet("蹲下 · 背起小满", 2.6);
            }
            return;
        }
        if (this.phase === "gatepath-carry") {
            this.phaseTick += 1;
            if (this.phaseTick === 20) {
                this.flashSet("她已经趴稳 · 走慢一点", 2.0);
            }
            if (gp !== undefined && this.player.x >= gp.exitX && this.player.onGround) {
                this.requestRoom(gp.next, "背负进首战");
                this.flashSet("背上她 · 巷口有脚步", 2.0);
            }
        }
    }

    /**
     * 背负姿态：只有周戍有位移与受击碰撞；小满贴着背，只更新背侧位置与朝向。
     * 转身时她换到另一侧肩上，不额外生成一套碰撞。
     */
    private carryPose(): void {
        const p = this.player;
        const a = this.partner;
        a.alive = true;
        a.x = p.x - p.facing * 12;
        a.y = p.y + 26;
        a.depth = p.depth;
        a.vx = p.vx;
        a.vy = 0;
        a.onGround = true;
        a.crouch = false;
        a.h = CHILD_CROUCH_H;
        a.facing = p.facing;
    }

    /** 塔门与尾声：按一次 E 敲两下，递针套，看空行，片尾再玩。 */
    /**
     * C2 博物馆：柜前收枪 → 走廊听见脚步 → 末厅转灯 → 回柜边两下轻叩。
     * 每步只吃一次交互边沿；进度写进档案，重启从同一步续读。
     */
    private stepMuseum(dt: number, input: Input): void {
        this.partner.alive = false;
        const mu = this.room.story === undefined || this.room.story.museum === undefined
            ? { cabinetX: 200, hallX: 900, lampX: 1250, exitX: 1360 }
            : this.room.story.museum;
        // 古今海防对比铭牌墙（明洪武宁村所防倭 → 近代浙东海防抗战 → 向西守望不绝）：经过自动触发非阻塞铭牌读白
        let pi = 0;
        for (pi = 0; pi < MUSEUM_PLAQUES.length; pi++) {
            const plaque = MUSEUM_PLAQUES[pi];
            if (this.museumPlaquesShown[plaque.id] !== true && Math.abs(this.player.x - (this.ox + plaque.x)) <= 52) {
                this.museumPlaquesShown[plaque.id] = true;
                this.emit("storyBeat", {
                    beat: "museum_plaque",
                    plaqueId: plaque.id,
                    dialogueId: plaque.dialogueId,
                    era: plaque.era,
                    title: plaque.title,
                    x: this.ox + plaque.x,
                    room: "museum",
                });
                this.flashSet(plaque.era + " · " + plaque.title, 2.2);
                break;
            }
        }
        const atCase = this.player.x <= this.ox + mu.cabinetX + 60;
        const nearLamp = this.player.x >= this.ox + mu.lampX - 72;
        const intentTarget = this.pendingMuseumIntentTarget;
        this.pendingMuseumIntentTarget = "";
        const interactHit = input.interact.pressed || intentTarget !== "";
        if (this.phase === "museum-cabinet") {
            if ((atCase && interactHit) || intentTarget === "cabinet") {
                this.phase = "museum-hall";
                this.phaseTick = 0;
                if (this.canPersistProgress()) {
                    this.archive.museumPhase = "hall_walk";
                    this.archiveDirty = true;
                }
                this.emit("museumStep", { step: "cabinet", x: this.ox + mu.cabinetX, persisted: this.canPersistProgress() });
                this.flashSet("玻璃柜前 · 收枪入袖", 1.8);
            }
            return;
        }
        if (this.phase === "museum-hall") {
            if (intentTarget === "lamp_direct" && nearLamp) {
                this.emit("museumStep", { step: "hall", x: this.ox + mu.hallX, persisted: this.canPersistProgress() });
                this.phase = "museum-return";
                this.phaseTick = 0;
                if (this.canPersistProgress()) {
                    this.archive.museumPhase = "return_cabinet";
                    this.archiveDirty = true;
                }
                this.emit("museumStep", { step: "lamp", x: this.ox + mu.lampX, persisted: this.canPersistProgress() });
                this.flashSet("灯 · 转向西窗", 1.8);
                return;
            }
            if (this.player.x >= this.ox + mu.hallX && interactHit) {
                this.phase = "museum-lamp";
                this.phaseTick = 0;
                if (this.canPersistProgress()) {
                    this.archive.museumPhase = "lamp_turn";
                    this.archiveDirty = true;
                }
                this.emit("museumStep", { step: "hall", x: this.ox + mu.hallX, persisted: this.canPersistProgress() });
                this.flashSet("孩子的脚步 · 从西窗那头", 1.8);
            }
            return;
        }
        if (this.phase === "museum-lamp") {
            if (nearLamp && interactHit) {
                this.phase = "museum-return";
                this.phaseTick = 0;
                if (this.canPersistProgress()) {
                    this.archive.museumPhase = "return_cabinet";
                    this.archiveDirty = true;
                }
                this.emit("museumStep", { step: "lamp", x: this.ox + mu.lampX, persisted: this.canPersistProgress() });
                this.flashSet("灯 · 转向西窗", 1.8);
            }
            return;
        }
        if (this.phase === "museum-return") {
            if ((atCase && interactHit) || intentTarget === "return_cabinet") {
                this.phase = "museum-knock";
                this.phaseTick = 0;
                this.emit("museumStep", { step: "knock", count: 1, x: this.ox + mu.cabinetX, persisted: this.canPersistProgress() });
                this.flashSet("回柜边 · 第一下", 0.8);
            }
            return;
        }
        if (this.phase === "museum-knock") {
            this.phaseTick += 1;
            if (this.phaseTick === 8) {
                this.emit("museumStep", { step: "knock", count: 2, x: this.ox + mu.cabinetX, persisted: this.canPersistProgress() });
                this.flashSet("回柜边 · 第二下", 0.8);
            } else if (this.phaseTick >= 36) {
                this.phase = "museum-done";
                this.phaseTick = 0;
                if (this.canPersistProgress()) {
                    this.archive.museumSeen = true;
                    this.archive.museumPhase = "done";
                    this.archiveDirty = true;
                }
                this.emit("museumDone", { steps: 4, museumSeen: this.archive.museumSeen, persisted: this.canPersistProgress() });
                this.flashSet("回柜边 · 灯还亮着", 2.0);
                this.log("博物馆 · 回柜边");
            }
            return;
        }
        if (interactHit) {
            this.museumReturn = true;
            this.requestRoom("city_night", "回柜边");
        }
    }

    private openTowerDoor(): void {
        this.towerDoorOpen = true;
        for (let i = 0; i < this.boxes.length; i++) {
            if (this.boxes[i].id === "tower_door") {
                this.boxes[i].hidden = true;
            }
        }
        this.run.story.segments["tower_door"] = true;
    }

    private writeTowerNames(): void {
        this.endingLines = this.storyRoute === "soldier" ? ["小满", "周戍"] : ["小满", ""];
    }

    private stepTower(dt: number, input: Input): void {
        const t = this.room.story === undefined ? undefined : this.room.story.tower;
        if (t === undefined) {
            return;
        }
        // 团圆线：周戍站在小满身侧随行跨过门槛、共立值夜室案前（避免穿入左塔墙 180..400）。
        if (this.storyRoute === "soldier" && this.partner.alive) {
            const targetX = Math.max(this.ox + 408, this.player.x - 28);
            const gap = targetX - this.partner.x;
            if (Math.abs(gap) > 2) {
                const dir = gap > 0 ? 1 : -1;
                const stepDist = Math.min(Math.abs(gap), SOLDIER_SPEED * dt);
                this.partner.facing = dir;
                this.partner.vx = dir * SOLDIER_SPEED;
                this.partner.x += dir * stepDist;
            } else {
                this.partner.vx = 0;
                this.partner.facing = 1;
            }
            const depthGap = this.player.depth - this.partner.depth;
            if (Math.abs(depthGap) > 2) {
                const maxD = SOLDIER_SPEED * CHILD_3D_DEPTH_SPEED_RATIO * dt;
                this.slideDepth(this.partner, Math.max(-maxD, Math.min(maxD, depthGap)));
            }
        }
        if (this.phase === "tower-wait") {
            if (this.isNearTowerDoor() && input.interact.pressed) {
                this.phase = "tower-knock";
                this.phaseTick = 0;
                this.knocks = 1;
                this.emit("knock", { count: 1, x: this.player.x, room: "tower" });
                this.flashSet("叩两下 · 第一声", 0.6);
            }
            return;
        }
        if (this.phase === "tower-knock") {
            this.phaseTick += 1;
            const replyFlashTick = Math.max(TOWER_REPLY_TICK + 16, Math.round(t.knockTicks * 0.48));
            if (this.phaseTick === TOWER_REPLY_TICK) {
                this.knocks = 2;
                this.emit("knock", { count: 2, x: this.player.x, room: "tower" });
                this.flashSet("叩两下 · 第二声", 0.6);
            } else if (this.phaseTick === replyFlashTick) {
                this.flashSet("门里回叩两下 · 守卒应门", 1.1);
            } else if (this.phaseTick >= t.knockTicks) {
                this.openTowerDoor();
                this.phase = "tower-enter";
                this.phaseTick = 0;
                this.emit("storyBeat", { beat: "tower_door", x: this.player.x, item: "" });
                this.flashSet("门开了 · 跨过门槛", 1.4);
            }
            return;
        }
        if (this.phase === "tower-enter") {
            if (this.player.x >= this.ox + TOWER_THRESHOLD_X) {
                this.phase = "tower-desk";
                this.phaseTick = 0;
                this.emit("storyBeat", { beat: "tower_threshold", x: this.player.x, item: "" });
                this.flashSet("跨过门槛 · 值夜室", 1.2);
            }
            return;
        }
        if (this.phase === "tower-desk") {
            if (!this.isNearTowerDesk() || !input.interact.held) {
                this.deskHold = 0;
                return;
            }
            this.deskHold += 1;
            if (this.deskHold === 12) {
                this.flashSet("母亲红布荷包 · 放在桌上", 1.0);
            } else if (this.deskHold === 24) {
                this.flashSet("「宁村所·周」铜腰牌 · 压住托孤短笺", 1.0);
            } else if (this.deskHold >= TOWER_HANDOVER_TICKS) {
                this.towerHanded = true;
                this.deskHold = 0;
                this.run.story.segments["tower_handover"] = true;
                this.phase = "tower-given";
                this.phaseTick = 0;
                this.emit("storyBeat", {
                    beat: "tower_handover",
                    x: this.player.x,
                    item: "母亲红布荷包、宁村所·周铜腰牌、托孤短笺",
                });
                this.flashSet("三样都放在桌上 · 看登记簿", 1.6);
            }
            return;
        }
        if (this.phase === "tower-given") {
            // 两条路线共用同一座塔：男主线兄妹同行，登记簿两行姓名；
            // 女主线只有小满一个人，她把西窗的灯留下。
            const soldier = this.storyRoute === "soldier";
            this.phaseTick += 1;
            if (this.phaseTick === TOWER_NAME_TICK) {
                this.writeTowerNames();
                this.flashSet("登记簿 · 第一行 小满", 1.6);
            } else if (this.phaseTick === 120) {
                this.flashSet(soldier ? "第二行 · 周戍 · 兄妹同行" : "第二行留白 · 西窗一盏灯", 2.4);
            } else if (this.phaseTick >= TOWER_REGISTER_TICKS) {
                this.phase = "tower-end";
                this.phaseTick = 0;
                this.towerEndMustRelease = input.interact.held || input.retry.held;
                if (!this.run.finished) {
                    this.run.finished = true;
                    const ending = soldier ? "reunion" : "lamp";
                    this.run.story.ending = ending;
                    // 结局不发神器：井口拾取留给 C 单；已有档案里的真实拾取保持原值。
                    // 只有正式开局、已过门锁线、且本线玩法进度真实走完，才写通关档案。
                    const played = soldier
                        ? this.run.story.segments["escort5"] === true
                        : (this.countTick >= GATE_COUNT_END || this.run.story.countTick >= GATE_COUNT_END);
                    const official = this.run.source === "official"
                        && this.run.story.settled && this.storyRoute !== "" && played;
                    if (official) {
                        if (soldier) {
                            this.run.archive.soldierCleared = true;
                        } else {
                            this.run.archive.childCleared = true;
                        }
                        this.archiveDirty = true;
                    }
                    this.log("结局 " + ending + (official ? " · 正式" : " · 预览"));
                    this.emit("endingReached", {
                        route: soldier ? "soldier" : "child",
                        ending: ending,
                        official: official,
                        source: this.run.source,
                        lines: [this.endingLines[0], this.endingLines[1]],
                        childCleared: this.run.archive.childCleared,
                        soldierCleared: this.run.archive.soldierCleared,
                        artifactOwned: this.run.archive.artifactOwned,
                        equipped: this.equippedWeapon,
                    });
                    this.flashSet(soldier ? "北塔团圆 · 片尾" : "小满留灯 · 片尾", 3.0);
                }
            }
            return;
        }
        this.phaseTick += 1;
        const held = input.interact.held || input.retry.held;
        if (this.towerEndMustRelease) {
            if (!held) {
                this.towerEndMustRelease = false;
            }
            return;
        }
        const waitTicks = Math.max(0, TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS);
        if (this.phaseTick < waitTicks) {
            if (input.interact.pressed || input.retry.pressed) {
                this.towerEndMustRelease = held;
            }
            return;
        }
        if (input.interact.pressed || input.retry.pressed) {
            // 回宁村夜城要重开一份局内状态（清路线、材料、拾取、检查点），但档案仍共享同一份。
            this.restartStory = true;
            this.requestRoom("city_night", "片尾再玩");
            this.flashSet("回到宁村夜城", 1.4);
        }
    }

    /** 追逐与被抓：村口拾荒者、森林的狗。 */
    private stepChase(dt: number, input: Input): void {
        if (this.caughtT > 0) {
            this.caughtT -= dt;
            if (this.caughtT <= 0) {
                this.recoverFromCaught();
            }
            return;
        }
        if (this.room.key === "village" || (this.room.key === "tutorial" && this.childMode)) {
            this.stepScavChase(dt);
        } else if (this.room.key === "forest") {
            this.stepForestRoute();
            this.stepDog(dt);
            // 走到林缘（1450）就进北塔门口。
            if (this.player.x >= this.ox + 1450) {
                this.requestRoom("tower", "到林缘北塔");
                this.flashSet("林缘 · 北塔", 1.4);
            }
        }
    }

    /** 玩家是否正真实藏身在空村木桌之下（需同时位于桌板 x 与 depth 投影内，绕桌前暴露不算躲藏）。 */
    private isUnderVillageTable(p: Actor = this.player): boolean {
        const arch = this.room.arch;
        if (this.room.key !== "village" || arch.h <= 0) {
            return false;
        }
        const archDepth = arch.depth ?? this.room.depth;
        return p.x > arch.x0 && p.x < arch.x1
            && overlapsDepth(p.depth, archDepth, ACTOR_DEPTH_HALF)
            && p.y + p.h <= arch.y + arch.h;
    }

    /** 3D/2.5D 地面 (x, depth) 平面步进与多障碍净空绕行（供拾荒者与森林猎犬巡逻/追捕共用，避免穿桌、锯齿贴墙与矮拱死锁）。 */
    private moveNpcOnPlane(
        x: number,
        depth: number,
        targetX: number,
        targetDepth: number,
        speed: number,
        dt: number,
        halfW: number,
        halfD: number,
        height: number,
        nav: NavState,
    ): { x: number; depth: number; vx: number; depthSpeed: number; movedDirX: number; arrived: boolean; blockedHold: boolean } {
        const world = this.npcNavWorld(false);
        const res = stepNpcNav25D(world, {
            x,
            y: 0,
            depth,
            w: halfW * 2,
            h: height,
            halfD,
            targetX,
            targetDepth,
            moveSpeed: speed,
            depthSpeed: speed,
            dt,
            arriveX: 3.5,
            arriveDepth: 3.5,
            roadInset: halfD,
            jumpableMaxH: 0,
            probeDist: 24,
            stuckThreshold: 24,
            normalizeDiagonal: true,
        }, nav);
        return {
            x: res.x,
            depth: res.depth,
            vx: res.vx,
            depthSpeed: res.depthSpeed,
            movedDirX: res.movedDirX,
            arrived: res.arrived,
            blockedHold: res.blockedHold,
        };
    }

    /** 村口：暴露的小满被看见 24 拍后，拾荒者跨 (x, depth) 平面追逐；钻桌底可隐蔽，绕桌前无遮蔽会触发追捕。 */
    private stepScavChase(dt: number): void {
        const s = this.room.scavenger;
        if (s === undefined) {
            return;
        }
        const p = this.player;
        // 过了第一院通行线 440 就算进了院子，他不再追——这是「过桌成功」的落点。
        if (this.passed && p.x > this.ox + 440) {
            if (this.scavChase) {
                this.scavChase = false;
                this.scavState = "back";
                this.scavT = 0;
            }
            return;
        }
        const dx = p.x - this.scavX;
        const dz = p.depth - this.scavDepth;
        const dist2D = Math.sqrt(dx * dx + dz * dz);
        const arch = this.room.arch;
        const archDepth = arch.depth ?? this.room.depth;
        const underTable = this.isUnderVillageTable(p);
        // 蹲在桌左后方或瓶架后方时借障碍物遮挡视线；在桌前空地（depth 超出桌板）无遮蔽。
        const behindTableOrShelf = p.crouch && p.y <= 4 && (
            (p.x <= this.ox + 150)
            || (arch.h > 0 && p.x <= arch.x0 + 8 && overlapsDepth(p.depth, archDepth, 10))
        );
        // 拾荒者被陶瓶引开转向/走向/驻留观察落点时，背对小满不具备身后视野（贴身碰撞除外）。
        const distracted = this.scavState === "turn" || this.scavState === "walk" || this.scavState === "stall";
        const lookDir = distracted ? (this.scavTargetX >= this.scavX ? 1 : -1) : this.scavDir;
        const behindBack = distracted && (lookDir > 0 ? p.x < this.scavX - 8 : p.x > this.scavX + 8) && dist2D > 28;
        const hidden = underTable || behindTableOrShelf || behindBack;
        const sightRange = p.crouch ? 175 : 260;
        const visible = !hidden && dist2D < sightRange && Math.abs(p.y - s.y) < 65;
        if (!this.scavChase) {
            if (visible) {
                this.scavSee += 1;
                if (this.scavSee >= 24) {
                    this.scavChase = true;
                    this.scavState = "chase";
                    this.scavTargetX = p.x;
                    this.scavTargetDepth = p.depth;
                    this.flashSet("他看见你了", 1.2);
                }
            } else {
                this.scavSee = 0;
            }
            return;
        }
        // 钻回桌底或躲回桌后遮蔽（不可隔桌捕人），60 拍甩掉视线回到巡逻。
        if (underTable || behindTableOrShelf) {
            this.scavSee = 0;
            this.scavVx = 0;
            this.scavDepthSpeed = 0;
            resetNavState(this.scavNav);
            this.scavT = this.scavT > 0 ? this.scavT : 60;
            this.scavT -= 1;
            if (this.scavT <= 0) {
                this.scavChase = false;
                this.scavState = "back";
                this.flashSet("他失去了目标", 1.0);
            }
            return;
        }
        // 追逐：以 96 单位/秒沿 3D 地面 (x, depth) 绕过木桌靠近，接触即被抓；遇不可绕行的全宽矮拱超时放弃。
        this.scavTargetX = p.x;
        this.scavTargetDepth = p.depth;
        const moved = this.moveNpcOnPlane(this.scavX, this.scavDepth, p.x, p.depth, 96, dt, 14, 9, s.h, this.scavNav);
        this.scavX = moved.x;
        this.scavDepth = moved.depth;
        this.scavVx = moved.vx;
        this.scavDepthSpeed = moved.depthSpeed;
        if (moved.movedDirX !== 0) {
            this.scavDir = moved.movedDirX;
        }
        if (Math.abs(p.x - this.scavX) < 18 && inReachDepth(p.depth, this.scavDepth) && Math.abs(p.y - s.y) < 40) {
            this.scavVx = 0;
            this.scavDepthSpeed = 0;
            resetNavState(this.scavNav);
            this.caught();
            return;
        }
        if (moved.blockedHold) {
            this.scavT = this.scavT > 0 ? this.scavT : 45;
            this.scavT -= 1;
            if (this.scavT <= 0) {
                this.scavChase = false;
                this.scavState = "back";
                this.scavVx = 0;
                this.scavDepthSpeed = 0;
                resetNavState(this.scavNav);
            }
        } else {
            this.scavT = 0;
        }
    }

    private insideBurrow(): boolean {
        const p = this.player;
        const roof = FOREST_BURROW;
        const x = p.x - this.ox;
        return p.crouch && p.onGround && p.y + p.h <= roof.y
            && x >= roof.x && x <= roof.x + roof.w
            && p.depth >= roof.depth.min && p.depth <= roof.depth.max;
    }

    /** 判定小满是否正蹲伏在森林高草丛隐蔽区内（与 FOREST_BUSH_ZONES 渲染真源严格对齐）。 */
    isInBrushCover(): boolean {
        if (this.room.key !== "forest") {
            return false;
        }
        const p = this.player;
        if (!p.crouch || p.y > 12) {
            return false;
        }
        const lx = p.x - this.ox;
        let i = 0;
        for (i = 0; i < FOREST_BUSH_ZONES.length; i++) {
            const z = FOREST_BUSH_ZONES[i];
            if (lx >= z.x0 && lx <= z.x1 && p.depth >= z.depth.min && p.depth <= z.depth.max) {
                return true;
            }
        }
        return false;
    }

    /** 森林的狗：先转耳朵，再跨 (x, depth) 追逐；树根窄洞与高草丛蹲伏提供隐蔽庇护，旧渠奔跑提速但警戒更快。 */
    private stepDog(dt: number): void {
        const dog = this.room.story === undefined ? undefined : this.room.story.dog;
        if (dog === undefined) {
            this.inBrushCover = false;
            return;
        }
        const p = this.player;
        const ox = this.ox;
        const ddx = p.x - this.dogX;
        const ddz = p.depth - this.dogDepth;
        const dist = Math.sqrt(ddx * ddx + ddz * ddz);
        const inBurrowCover = this.insideBurrow();
        const inBrushCover = this.isInBrushCover();
        this.inBrushCover = inBrushCover;
        const sheltered = inBurrowCover || inBrushCover;
        const inDitchSprint = !p.crouch && this.forestPath === "ditch" && p.x >= ox + 700 && p.x <= ox + 1140;
        const effectiveRange = inDitchSprint ? dog.range * 1.25 : dog.range;
        const earNeedTicks = inDitchSprint ? 12 : 18;
        if (this.dogState === "patrol") {
            const world = this.npcNavWorld(false);
            const prevX = this.dogX;
            const prevD = this.dogDepth;
            const stepX = this.dogDir * dog.speed * dt;
            const resX = moveNpcX(world, this.dogX, 0, this.dogDepth, 32, 38, 9, stepX);
            this.dogX = resX.x;
            if (resX.blocked || this.dogX <= dog.x0) {
                if (this.dogX < dog.x0) this.dogX = dog.x0;
                this.dogDir = 1;
            } else if (this.dogX >= dog.x1) {
                this.dogX = dog.x1;
                this.dogDir = -1;
            }
            const depthReturn = DOG_DEPTH - this.dogDepth;
            if (Math.abs(depthReturn) > 0.5) {
                const maxD = dog.speed * 0.6 * dt;
                const resD = moveNpcDepth(world, this.dogX, 0, this.dogDepth, 32, 38, 9, Math.max(-maxD, Math.min(maxD, depthReturn)), 9);
                this.dogDepth = resD.depth;
            }
            this.dogVx = dt > 0 ? (this.dogX - prevX) / dt : 0;
            this.dogDepthSpeed = dt > 0 ? (this.dogDepth - prevD) / dt : 0;
            const moving = Math.abs(p.vx) > 1 || Math.abs(p.depthSpeed) > 1 || !p.onGround;
            const twigOffsets = [235, 455, 865, 1115];
            let nearTwig = false;
            let ti = 0;
            for (ti = 0; ti < twigOffsets.length; ti++) {
                if (Math.abs(p.x - (ox + twigOffsets[ti])) <= 18 && Math.abs(p.depth + 6) <= 24 && p.y <= 8) {
                    nearTwig = true;
                    break;
                }
            }
            const twigRange = nearTwig ? Math.max(effectiveRange, 400) : effectiveRange;
            if (!sheltered && !p.crouch && moving && dist < twigRange) {
                this.dogState = "ear";
                this.dogT = nearTwig ? Math.min(earNeedTicks, 12) : earNeedTicks;
                this.dogTargetX = p.x;
                this.dogTargetDepth = p.depth;
                this.dogVx = 0;
                this.dogDepthSpeed = 0;
                resetNavState(this.dogNav);
                this.flashSet(inDitchSprint ? "旧渠枯枝响 · 狗立刻转耳" : (nearTwig ? "踩断枯枝 · 狗立刻转耳" : "狗转耳朵"), 0.8);
            }
            return;
        }
        if (this.dogState === "ear") {
            this.dogVx = 0;
            this.dogDepthSpeed = 0;
            if (sheltered) {
                this.dogState = "sniff";
                this.dogT = 45;
                this.flashSet(inBrushCover ? "藏进草丛 · 狗顿住了" : "钻进遮蔽 · 狗顿住了", 0.9);
                return;
            }
            this.dogT -= 1;
            if (this.dogT <= 0) {
                this.dogState = "chase";
                this.dogTargetX = p.x;
                this.dogTargetDepth = p.depth;
                resetNavState(this.dogNav);
                this.flashSet("狗追来了", 1.4);
            }
            return;
        }
        if (this.dogState === "chase") {
            this.dogTargetX = p.x;
            this.dogTargetDepth = p.depth;
            const moved = this.moveNpcOnPlane(this.dogX, this.dogDepth, p.x, p.depth, dog.speed * 1.4, dt, 16, 9, 38, this.dogNav);
            this.dogX = moved.x;
            this.dogDepth = moved.depth;
            this.dogVx = moved.vx;
            this.dogDepthSpeed = moved.depthSpeed;
            if (moved.movedDirX !== 0) {
                this.dogDir = moved.movedDirX;
            }
            if (!sheltered && Math.abs(p.x - this.dogX) < 18 && inReachDepth(p.depth, this.dogDepth) && Math.abs(p.y) < 40) {
                this.caught();
                this.dogState = "sniff";
                this.dogT = 60;
                this.dogVx = 0;
                this.dogDepthSpeed = 0;
                resetNavState(this.dogNav);
            } else if (dist > effectiveRange * 1.5 || sheltered || (moved.blockedHold && this.dogNav.stuckTicks >= 45)) {
                this.dogState = "sniff";
                this.dogT = 60;
                this.dogVx = 0;
                this.dogDepthSpeed = 0;
                resetNavState(this.dogNav);
                this.flashSet(inBurrowCover ? "树根窄洞遮住身形 · 狗停下了" : (inBrushCover ? "高草丛遮住身形 · 狗停下了" : "狗停下了"), 0.9);
            }
            return;
        }
        if (this.dogState === "sniff") {
            this.dogVx = 0;
            this.dogDepthSpeed = 0;
            this.dogT -= 1;
            if (this.dogT <= 0) {
                this.dogState = "back";
                resetNavState(this.dogNav);
            }
            return;
        }
        // back：沿平面走回巡逻起点（若受阻超时平稳恢复巡逻）。
        const moved = this.moveNpcOnPlane(this.dogX, this.dogDepth, dog.x0, DOG_DEPTH, dog.speed, dt, 16, 9, 38, this.dogNav);
        this.dogX = moved.x;
        this.dogDepth = moved.depth;
        this.dogVx = moved.vx;
        this.dogDepthSpeed = moved.depthSpeed;
        if (moved.movedDirX !== 0) {
            this.dogDir = moved.movedDirX;
        }
        if (moved.arrived || moved.blockedHold) {
            if (moved.arrived) {
                this.dogX = dog.x0;
                this.dogDepth = DOG_DEPTH;
            }
            this.dogState = "patrol";
            resetNavState(this.dogNav);
        }
    }

    /** 入林两路：蹲着进树根窄洞，站着跑旧渠；第一次进入记一条路，之后沿林路走到溪湾。 */
    private stepForestRoute(): void {
        const p = this.player;
        const ox = this.ox;
        if (this.forestPath === "") {
            if (this.insideBurrow()) {
                this.forestPath = "burrow";
                this.run.story.segments["forest_burrow"] = true;
                this.flashSet("树根窄洞 · 蹲着钻过去", 1.5);
                this.emit("storyBeat", { beat: "path_burrow", x: p.x, room: "forest" });
            } else if (!p.crouch && p.x >= ox + 700 && p.x <= ox + 790) {
                this.forestPath = "ditch";
                this.run.story.segments["forest_ditch"] = true;
                this.flashSet("旧渠 · 顺着渠底跑", 1.5);
                this.emit("storyBeat", { beat: "path_ditch", x: p.x, room: "forest" });
            }
        }
        if (!this.waterSeen && p.x >= ox + 1180 && p.x <= ox + 1260) {
            this.waterSeen = true;
            this.run.story.segments["water_lantern"] = true;
            this.flashSet("溪湾 · 水里那盏灯，和塔上一个方向", 1.8);
            this.emit("storyBeat", { beat: "water_lantern", x: p.x, room: "forest" });
        }
    }

    private caught(): void {
        this.caughtT = 1.0;
        this.flashSet("被抓 · 回到安全点", 1.6);
    }

    /** 被抓复位：回本房间起点，敌人回位，已拿的瓶子保留。 */
    private recoverFromCaught(): void {
        const p = this.player;
        // 非演练关落于 x=150 避开空村瓶架（96..128 + 14=142），防止复位即嵌入架边。
        p.x = this.ox + (this.room.key === "tutorial" ? 1310 : 150);
        p.y = 0;
        p.depth = 0;
        p.depthSpeed = 0;
        p.vy = 0;
        p.vx = 0;
        p.onGround = true;
        this.bottleFly = undefined;
        this.bottleLandT = 0;
        this.bottleTargetX = -1;
        this.bottleTargetY = 0;
        this.bottleSurfaceY = -1;
        if ((this.room.key === "village" || this.room.key === "tutorial") && this.room.scavenger !== undefined) {
            this.scavX = this.room.scavenger.x0;
            this.scavDepth = SCAVENGER_DEPTH;
            this.scavTargetDepth = SCAVENGER_DEPTH;
            this.scavVx = 0;
            this.scavDepthSpeed = 0;
            this.scavState = "patrol";
            this.scavSee = 0;
            this.scavChase = false;
            this.scavT = 0;
            resetNavState(this.scavNav);
        }
        if (this.room.key === "forest" && this.room.story !== undefined && this.room.story.dog !== undefined) {
            this.dogX = this.room.story.dog.x0;
            this.dogDepth = DOG_DEPTH;
            this.dogTargetDepth = DOG_DEPTH;
            this.dogVx = 0;
            this.dogDepthSpeed = 0;
            this.dogState = "patrol";
            this.dogT = 0;
            this.inBrushCover = false;
            resetNavState(this.dogNav);
        }
        this.cam.x = p.x;
        this.cam.y = p.y + CAM_LOOK_UP;
        this.flashSet("回到安全点", 1.2);
    }

    /** 出口：车落窝、两人都进出口区（x >= ox + 792）才开，贴到右端也不会反向关门。 */
    private updateGate(): void {
        if (this.room.key !== "checkpoint") {
            this.gateOpen = false;
            return;
        }
        const inZone = (x: number): boolean => x >= this.ox + 792;
        this.gateOpen = this.cartDocked && inZone(this.player.x) && inZone(this.partner.x);
    }

    // ---------- 新版关卡 S1–C2 ----------

    /** 掉落与拾取都走同一张背包。 */
    private addItem(kind: string): boolean {
        const inv = this.run.inventory;
        if (kind === "shield") {
            if (inv.shield >= TOOL_CAP) {
                return false;
            }
            inv.shield += 1;
            return true;
        }
        if (kind === "wedge") {
            if (inv.wedge >= CONSUMABLE_CAP) {
                return false;
            }
            inv.wedge += 1;
            return true;
        }
        if (kind === "ammo") {
            if (inv.ammo >= CONSUMABLE_CAP) {
                return false;
            }
            inv.ammo += 1;
            return true;
        }
        if (kind === "scrap") {
            // 材料不占格，多捡几块不挤掉消耗品。
            inv.scrap += 1;
            return true;
        }
        if (kind === "wood") {
            inv.wood += 1;
            return true;
        }
        if (kind === "bell") {
            inv.bell += 1;
            return true;
        }
        if (kind === "pass") {
            inv.pass += 1;
            return true;
        }
        if (kind === "quickbelt") {
            inv.quickbelt += 1;
            return true;
        }
        return false;
    }

    private findBox(id: string): Box | undefined {
        let i = 0;
        for (i = 0; i < this.boxes.length; i++) {
            if (this.boxes[i].id === id) {
                return this.boxes[i];
            }
        }
        return undefined;
    }

    /** 当前废木料削楔所需总拍数（计入「巧手」天赋减耗）。 */
    getScrapCraftRequiredTicks(): number {
        return Math.max(6, CRAFT_TICKS - 6 * this.talentRank("salvage"));
    }

    /** 当前是否可以长按交互将废木料削成木楔。 */
    canCraftWedgeFromScrap(): boolean {
        const inv = this.run.inventory;
        return !this.childMode && (this.isCampaign || this.isCityExplore()) && this.player.alive
            && inv.scrap > 0 && inv.wedge < CONSUMABLE_CAP
            && !this.gripping && this.nearbyCampaignMechanism() === undefined;
    }

    /** 当前可用的随身战备消耗品（供触控独立战备钮与交互兜底派生）。 */
    getTacticalItemAction(): {
        kind: "ammo" | "wedge_reinforce" | "wedge_place" | "shield" | "pass";
        label: string;
        count: number;
    } | undefined {
        if ((!this.isCampaign && !this.isCityExplore()) || this.childMode || !this.player.alive || this.paused || this.craftBench.active) {
            return undefined;
        }
        const inv = this.run.inventory;
        if (inv.ammo > 0 && (this.reloadT > 0 || this.reloadOpen)) {
            return { kind: "ammo", label: "弹包", count: inv.ammo };
        }
        if (this.reloadOpen) {
            return undefined;
        }
        if (inv.wedge > 0) {
            if (this.findWedgeTarget() !== undefined) {
                return { kind: "wedge_reinforce", label: "钉楔", count: inv.wedge };
            }
            if (this.isEscortRoom()) {
                return { kind: "wedge_place", label: "立楔", count: inv.wedge };
            }
        }
        const canBraceHere = (this.room.key === "c2-granary"
            && this.player.x >= this.room.minX + 960 && this.player.x <= this.room.minX + 1320)
            || (this.isCityExplore() && this.player.x >= 4400 && this.player.x <= 5040)
            || this.isEscortRoom();
        if (inv.shield > 0 && this.bracedShield === undefined && canBraceHere) {
            return { kind: "shield", label: "架盾", count: inv.shield };
        }
        if (inv.pass > 0 && this.run.joined === false) {
            return { kind: "pass", label: "号牌", count: inv.pass };
        }
        return undefined;
    }

    /** 主动触发当前随身战备消耗品（触控独立战备钮直调，不与推车/机关争抢 E 键）。 */
    useTacticalItem(): boolean {
        const action = this.getTacticalItemAction();
        if (action === undefined) {
            return false;
        }
        const inv = this.run.inventory;
        if (action.kind === "ammo") {
            return this.useAmmoPack();
        }
        if (action.kind === "wedge_reinforce") {
            const w = this.findWedgeTarget();
            if (w === undefined) return false;
            const extraHp = (w.breakable?.wedgeHp ?? 1) + this.talentRank("salvage");
            if (w.breakable !== undefined) {
                w.breakable.hp += extraHp;
            }
            inv.wedge -= 1;
            this.run.props[w.id === undefined ? "wedge" : w.id]
                = { broken: w.broken === true, hp: w.breakable === undefined ? 0 : w.breakable.hp, wedge: true };
            this.flashSet(extraHp > 1 ? ("钉木楔 · 多承" + extraHp + "次") : "钉木楔 · 多承一次", 1.2);
            this.log("加固 " + (w.label === undefined ? "木件" : w.label));
            this.emit("interactUsed", { kind: "wedge", x: w.x0 });
            return true;
        }
        if (action.kind === "wedge_place") {
            const p = this.player;
            const wx = Math.max(this.room.minX + 64, Math.min(this.room.maxX - 64, p.x + p.facing * 32));
            const hp = 1 + this.talentRank("salvage");
            this.fieldWedgeSeq += 1;
            const wid = "field_wedge_" + this.fieldWedgeSeq;
            this.boxes.push({
                x0: wx - 12,
                x1: wx + 12,
                y0: p.y,
                y1: p.y + 48,
                depth: { min: p.depth - 20, max: p.depth + 20 },
                label: "立起的木楔掩体",
                id: wid,
                breakable: { hp: hp, kind: "thin_wood", wedgeable: true },
            });
            inv.wedge -= 1;
            this.flashSet("立木楔 · 临时挡弹" + (hp > 1 ? ("(" + hp + "击)") : ""), 1.2);
            this.log("立木楔掩体");
            this.emit("interactUsed", { kind: "wedge", x: wx });
            return true;
        }
        if (action.kind === "shield") {
            const p = this.player;
            const shHp = 1 + this.talentRank("salvage");
            this.bracedShield = { x: p.x + p.facing * 26, y: p.y, w: 30, h: 64, hp: shHp };
            this.boxes.push({
                x0: this.bracedShield.x - 15, x1: this.bracedShield.x + 15,
                y0: p.y, y1: p.y + 64, depth: { min: -46, max: 46 }, label: "架起的残盾", id: "braced_shield",
                soft: true,
            });
            inv.shield -= 1;
            this.flashSet(shHp > 1 ? ("架残盾 · 可挡" + shHp + "发") : "架残盾 · 挡一发", 1.2);
            this.log("架残盾");
            this.emit("interactUsed", { kind: "shield", x: p.x });
            return true;
        }
        if (action.kind === "pass") {
            inv.pass -= 1;
            this.run.joined = true;
            this.flashSet("护送号牌 · 小满跟上", 1.2);
            this.emit("interactUsed", { kind: "pass", x: this.player.x });
            return true;
        }
        return false;
    }

    /** 最近的可加固木件。由数据决定（breakable 且没写 wedgeable:false），不按房间特判。 */
    private findWedgeTarget(): Box | undefined {
        let best: Box | undefined = undefined;
        let bestD = 0;
        let i = 0;
        for (i = 0; i < this.boxes.length; i++) {
            const b = this.boxes[i];
            if (b.breakable === undefined || b.broken === true || b.breakable.wedgeable === false) {
                continue;
            }
            if (b.id !== undefined && this.run.props[b.id]?.wedge === true) {
                continue;
            }
            if (!this.nearBox(b, 26)) {
                continue;
            }
            const d = Math.abs(b.x0 - this.player.x) + Math.abs(b.x1 - this.player.x);
            if (best === undefined || d < bestD) {
                best = b;
                bestD = d;
            }
        }
        return best;
    }

    /**
     * 废木料制木楔：按住 E 满 45 拍才成。松手、受伤、握车柄都会取消，
     * 完成后只结算一次，取消不退还也不复制原料。
     * @returns 本拍是否吃掉了 E。
     */
    private stepCraft(input: Input): boolean {
        const inv = this.run.inventory;
        const required = Math.max(6, CRAFT_TICKS - 6 * this.talentRank("salvage"));
        if (this.craftT > 0) {
            if (!input.interact.held || this.gripping || this.player.rollT > 0
                || this.escort.state === "calming" || this.paused) {
                this.craftT = 0;
                this.flashSet("制作中断", 0.8);
                return true;
            }
            this.craftT += 1;
            if (this.craftT >= required) {
                if (inv.scrap > 0 && inv.wedge < CONSUMABLE_CAP) {
                    inv.scrap -= 1;
                    inv.wedge += 1;
                    this.flashSet("制得木楔", 1.2);
                    this.log("制木楔");
                    this.emit("craftDone", { item: "wedge", ticks: required });
                }
                this.craftT = 0;
            }
            return true;
        }
        if (input.interact.pressed && inv.scrap > 0 && inv.wedge < CONSUMABLE_CAP && this.nearbyCampaignMechanism() === undefined) {
            this.craftT = 1;
            this.flashSet("握住废木料 · 按住 E 削木楔", 1.0);
            this.emit("craftStart", { item: "wedge", ticks: required });
            return true;
        }
        return false;
    }

    private nearBox(b: Box, reach: number): boolean {
        const p = this.player;
        return p.x + p.w / 2 >= b.x0 - reach && p.x - p.w / 2 <= b.x1 + reach
            && p.y <= b.y1 + 12 && p.y + p.h >= b.y0 - 12
            && overlapsDepth(p.depth, b.depth, INTERACT_DEPTH_REACH);
    }

    /** 本拍能按 E 的机关；没有就返回 undefined。 */
    nearbyCampaignMechanism(): Box | undefined {
        if ((!this.isCampaign && !this.isCityExplore()) || this.paused || !this.player.alive || this.reloadOpen || this.craftBench.active) return undefined;
        const p = this.player;
        let best: Box | undefined = undefined;
        let bestD = 1e9;
        let i = 0;
        for (i = 0; i < this.boxes.length; i++) {
            const b = this.boxes[i];
            if (b.interact === undefined || b.broken === true || b.hidden === true) {
                continue;
            }
            if (!this.nearBox(b, b.interact.reach ?? 27)) {
                continue;
            }
            const d = Math.abs(p.x - (b.x0 + b.x1) / 2);
            if (d < bestD) {
                bestD = d;
                best = b;
            }
        }
        return best;
    }

    /** 关卡步：回运行态、路线判定、拾取、E 交互、推车与出口。 */
    private stepCampaign(dt: number, input: Input): void {
        const wr = this.room;
        const p = this.player;
        if (this.reloadT > 0) {
            this.reloadT -= 1;
        }
        // 残盾跟着人走：架起来后推车、退步都要护在身前，不能留在架设点。
        if (this.bracedShield !== undefined) {
            this.bracedShield.x = p.x + p.facing * 26;
            this.bracedShield.y = p.y;
            const shBox = this.boxes.find((b) => b.id === "braced_shield");
            if (shBox !== undefined) {
                shBox.x0 = this.bracedShield.x - 15;
                shBox.x1 = this.bracedShield.x + 15;
                shBox.y0 = this.bracedShield.y;
                shBox.y1 = this.bracedShield.y + this.bracedShield.h;
            }
        }
        // S2 从布行侧门进入（x >= 160 且深贴下道）：转到窗板线，避免起手绕柱误触。
        if (wr.key === "s2-drygoods" && this.run.route !== "drygoods"
            && p.x >= wr.minX + 160 && p.x < wr.minX + 330 && p.depth <= -24) {
            this.run.route = "drygoods";
            this.run.joined = this.run.props["s2_board"]?.broken === true;
            this.flashSet(this.run.joined ? "转布行线 · 小满同行" : "转布行线 · 放下窗板让小满汇合", 1.5);
            this.log("转布行线");
        }
        // 第三段安全工台 / 第二幕北山道避风棚：3 段肉鸽构筑（A 段石阶背起 / B 段工台离站 / C 段破晓危崖）各抽 1 次三选一筹签。
        if (wr.key === "north_road") {
            this.northSegment = p.x >= wr.minX + 3600 ? 2 : (p.x >= wr.minX + 1900 ? 1 : 0);
            if (!this.northCarryDone && !this.carryOn && p.x >= wr.minX + 760) {
                this.northCarryDone = true;
                this.carryOn = true;
                this.run.story.carry = true;
                this.carryPose();
                this.checkpoint = 760;
                this.captureCheckpoint(760);
                this.flashSet("背起小满 · 沿北山道突围", 1.8);
                this.emit("carryStart", { x: p.x, tied: this.tied, route: this.storyRoute, ticks: this.ticks });
                if (this.storyRoute === "soldier") {
                    this.triggerNorthRoadDraft("north_road_a");
                }
            }
            if (!this.northBenchRestDone && p.x >= wr.minX + 2460) {
                this.northBenchRestDone = true;
                this.carryOn = false;
                this.run.story.carry = false;
                this.placeActorSafely(this.partner, 2508, 0, 14);
                this.checkpoint = 2480;
                this.captureCheckpoint(2480);
                this.flashSet("山腰避风棚 · 放下小满歇口气", 1.8);
                this.startStoryDialog("north_bench_rest", INTERACTIVE_STORY_SEQUENCES.north_bench_rest);
            }
            if (input.interact.pressed && this.inCraftBenchReach()) {
                this.openCraftBench();
                return;
            }
            if (this.northBenchRestDone && !this.carryOn && p.x >= wr.minX + 3080) {
                this.carryOn = true;
                this.run.story.carry = true;
                this.carryPose();
                this.checkpoint = 3140;
                this.captureCheckpoint(3140);
                this.flashSet("重新背起小满 · 破晓赴北塔", 1.6);
                if (this.storyRoute === "soldier") {
                    this.triggerNorthRoadDraft("north_road_b");
                }
            }
            if (p.x >= wr.minX + 3600 && this.run.story.segments["draft_north_road_c"] !== true) {
                if (this.checkpoint < 3600) {
                    this.checkpoint = 3620;
                    this.captureCheckpoint(3620);
                }
                if (this.storyRoute === "soldier") {
                    this.triggerNorthRoadDraft("north_road_c");
                }
            }
        }
        if (wr.key === "escort3") {
            if (input.interact.pressed && this.inCraftBenchReach()) {
                this.openCraftBench();
                return;
            }
            if (this.storyRoute === "soldier" && this.run.story.talents?.deferred === true && p.x >= wr.minX + 940) {
                this.triggerDeferredEscort3Draft();
            }
        }
        // 拾取：走到掉落物上自动进包（真 3D 纵深与高度解耦判定）。
        let i = 0;
        for (i = 0; i < this.pickups.length; i++) {
            const pk = this.pickups[i];
            if (this.run.taken[pk.id] === true) {
                continue;
            }
            const sameDepth = overlapsDepth(p.depth, { min: (pk.depth ?? 0) - 18, max: (pk.depth ?? 0) + 18 }, ACTOR_DEPTH_HALF);
            const dy = Math.abs(pk.y - p.y);
            if (Math.abs(pk.x - p.x) >= 44 || dy >= 56 || !sameDepth) {
                delete this.rejectedPickupsInReach[pk.id];
                continue;
            }
            if (!this.addItem(pk.kind)) {
                // 留在原地时仍逐拍检查容量，提示与音效只在首次碰到这件物品时触发。
                if (!this.rejectedPickupsInReach[pk.id]) {
                    this.rejectedPickupsInReach[pk.id] = true;
                    this.flashSet("背包满了 · " + pk.label + " 留在原地", 1.0);
                    this.log("满包拒绝 " + pk.kind);
                    this.emit("pickupRejected", { kind: pk.kind, x: pk.x, y: pk.y });
                }
                continue;
            }
            delete this.rejectedPickupsInReach[pk.id];
            this.run.taken[pk.id] = true;
            this.flashSet("拾取 " + pk.label, 1.0);
            this.log("拾取 " + pk.kind + " " + pk.label);
            this.emit("pickup", { kind: pk.kind, x: pk.x, y: pk.y, label: pk.label });
        }
        // S1–C2 / 夜城正式剧情中，小满受惊避险或冻结时推进立体护送状态机并允许周戍轻敲安抚。
        this.calmConsumed = false;
        if (this.partner.alive && this.run.joined
            && (this.room.campaign?.chapter === "S" || this.room.campaign?.chapter === "C" || this.isCityExplore())
            && (this.escort.fear > 0 || this.escort.state !== "follow")) {
            const dist = inReachDepth(p.depth, this.partner.depth) ? Math.abs(p.x - this.partner.x) : 1e9;
            const hadK1 = this.escort.knock1;
            const hadK2 = this.escort.knock2;
            this.calmConsumed = this.escort.update(input, p.x, p.facing, this.partner.x, dist, p.depth, this.partner.depth);
            if (!hadK1 && this.escort.knock1) {
                this.emit("knock", { count: 1, x: this.partner.x, room: this.room.key });
            }
            if (!hadK2 && this.escort.knock2) {
                this.emit("knock", { count: 2, x: this.partner.x, room: this.room.key });
            }
            this.partner.crouch = this.escort.crouchPose;
            this.partner.h = this.partner.crouch ? CHILD_CROUCH_H : CHILD_H;
        }
        const cartOwnsInteract = this.room.cart.bodyW > 0 && !this.cartDocked && (this.gripping || this.cartHandleInReach());
        if (!this.calmConsumed && !this.stepCraft(input) && input.interact.pressed && !cartOwnsInteract) {
            this.campaignInteract();
        }
        this.stepCampaignCart(dt, input);
        this.stepCampaignGoal();
        this.campaignCheckpoint();
    }

    /** 护送段检查点：踩到 kind 0 标记就记一份库存/装备/背负快照。 */
    private campaignCheckpoint(): void {
        let i = 0;
        for (i = 0; i < this.room.marks.length; i++) {
            const m = this.room.marks[i];
            if (m.kind !== 0) {
                continue;
            }
            const dx = this.player.x - m.x;
            const dy = this.player.y - m.y;
            if (dx * dx + dy * dy < 26 * 26 && this.checkpoint !== m.x) {
                this.checkpoint = m.x;
                this.captureCheckpoint(m.x);
                this.flashSet("检查点", 1.0);
            }
        }
    }

    /** E：机关优先，其次随身战备（加固 / 立楔 / 弹包 / 架盾 / 号牌）。 */
    private campaignInteract(): void {
        const b = this.nearbyCampaignMechanism();
        if (b !== undefined) {
            this.useInteract(b);
            return;
        }
        if (this.useTacticalItem()) {
            return;
        }
        this.flashSet(this.hint === "" ? "这里没有可用的机关" : this.hint, 0.8);
    }

    private useInteract(b: Box): void {
        const kind = b.interact === undefined ? "" : b.interact.kind;
        const wr = this.room;
        if (kind === "open_board") {
            b.broken = true;
            this.run.props["s2_board"] = { broken: true, hp: 0, wedge: false };
            for (const cover of this.boxes) {
                if (cover.id === "s2_board_cover") {
                    cover.broken = false;
                    cover.hidden = false;
                }
            }
            this.run.props["s2_board_cover"] = { broken: false, hp: 0, wedge: false, revealed: true };
            this.run.joined = true;
            this.flashSet("放下窗板 · 小满跟上", 1.4);
            this.log("放下窗板");
            this.emit("interactUsed", { kind: "open_board", x: b.x0 });
            return;
        }
        if (kind === "lower_curtain") {
            for (const curtain of this.boxes) {
                if (curtain.id === "c2_curtain") {
                    curtain.broken = false;
                    curtain.hidden = false;
                }
            }
            this.run.props["c2_curtain"] = { broken: false, hp: 0, wedge: false, revealed: true };
            this.flashSet("放下木帘 · 暴露轨段有遮挡", 1.4);
            this.log("放下木帘");
            this.emit("interactUsed", { kind: "lower_curtain", x: b.x0 });
            return;
        }
        if (kind === "raise_latch") {
            const isGranaryLatch = wr.key === "c2-granary" || (wr.key === "city_night" && b.id === "c2_latch");
            if (isGranaryLatch && !this.cartDocked) {
                this.flashSet("车轮还没入窝 · 先把红布板车推到底", 1.2);
                return;
            }
            b.broken = true;
            this.objectiveDone = true;
            // 两道门闩分开记：C1 抬闩开军粮棚侧门，C2 连杆在车轮入窝后开粮棚后栅门。
            if (wr.key === "c1-yard" || (wr.key === "city_night" && b.id === "c1_latch")) {
                this.run.c1Latch = true;
                this.run.joined = true;
                for (const door of this.boxes) {
                    if (door.id === "c1_door") {
                        door.broken = true;
                    }
                }
                this.run.props["c1_door"] = { broken: true, hp: 0, wedge: false };
            } else {
                this.run.c2Latch = true;
                this.run.joined = true;
                for (const door of this.boxes) {
                    if (door.id === "c2_gate_door") {
                        door.broken = true;
                    }
                }
                this.run.props["c2_gate_door"] = { broken: true, hp: 0, wedge: false };
            }
            this.run.props[b.id ?? "latch"] = { broken: true, hp: 0, wedge: false };
            this.emit("objectiveDone", { goal: "raise_latch", room: wr.key });
            this.log("抬闩");
            this.flashSet("抬闩 · 通路打开", 1.4);
            this.emit("interactUsed", { kind: "raise_latch", x: b.x0 });
        }
    }

    /** 推车：E 握柄，A/D 推，车轮入窝后松开；暴露轨段的射击照常结算。 */
    private stepCampaignCart(dt: number, input: Input): void {
        const wr = this.room;
        const c = wr.cart;
        if (c.bodyW <= 0) {
            return;
        }
        const p = this.player;
        const handleX = this.cartAxle + c.handleOffset;
        if (!this.gripping) {
            const cartBlocked = wr.key === "city_night" ? (this.run.c2Latch === true) : this.objectiveDone;
            if (input.interact.pressed && !this.cartDocked && Math.abs(p.x - handleX) <= CART_REACH
                && Math.abs(p.y - c.baseY) <= 40 && inReachDepth(p.depth, c.depth ?? 0) && !cartBlocked) {
                this.gripping = true;
                this.flashSet("握住车柄 · 往右推车", 1.0);
            }
            return;
        }
        if (input.interact.pressed) {
            this.gripping = false;
            this.flashSet("松手", 0.5);
            return;
        }
        if (!this.cartDocked) {
            if (input.moveX !== 0 && !this.stuckCart()) {
                this.cartAxle = Math.max(c.startX, Math.min(c.endX, this.cartAxle + input.moveX * CART_SPEED * dt));
            }
            // 暴露轨段：按 c2_curtain 木帘区间动态判定（适配 city_night 军粮棚 4756..4866 与旧 c2-granary），
            // 车轮进入暴露轨段时棚尾火器手向红布车射出一发可见弹丸，检验「翻滚闪避 / 残盾挡下 / 木帘截断」。
            const curtainBox = this.boxes.find((b) => b.id === "c2_curtain");
            const cartSpan = Math.max(1, c.endX - c.startX);
            const expMin = curtainBox !== undefined ? curtainBox.x0 : (c.startX + cartSpan * 0.28);
            const expMax = curtainBox !== undefined ? curtainBox.x1 : (c.startX + cartSpan * 0.65);
            if (!this.cartExposed && this.cartAxle >= expMin && this.cartAxle <= expMax) {
                this.cartExposed = true;
                let gun: Enemy | undefined = undefined;
                let gunIdx = -1;
                let bestGunD = 1e9;
                let gi = 0;
                for (gi = 0; gi < this.enemies.length; gi++) {
                    const e = this.enemies[gi];
                    if (!e.alive || e.kind !== "gunner") {
                        continue;
                    }
                    const d = Math.abs(e.x - p.x);
                    if (d <= 720 && Math.abs((e.depth ?? 0) - p.depth) <= 110 && d < bestGunD) {
                        bestGunD = d;
                        gun = e;
                        gunIdx = gi;
                    }
                }
                if (gun !== undefined) {
                    gun.awake = true;
                    gun.facing = p.x >= gun.x ? 1 : -1;
                    this.spawnEnemyProjectile(gun, gunIdx, CAMPAIGN_FIRE_COOLDOWN);
                }
            }
            p.x = this.cartAxle + c.handleOffset;
            p.y = c.baseY;
            p.depth = c.depth ?? 0;
            p.vx = 0;
            if (Math.abs(this.cartAxle - c.endX) < 0.5) {
                this.cartAxle = c.endX;
                this.cartDocked = true;
                this.gripping = false;
                this.run.props["c2_cart"] = { broken: true, hp: 0, wedge: false };
                this.emit("cartDocked", { axle: this.cartAxle, playerX: p.x, room: wr.key });
                this.flashSet("车轮入窝", 1.2);
                this.log("车轮入窝");
            }
        }
    }

    /** 车头前有未打散的围挡就推不动。 */
    private stuckCart(): boolean {
        let i = 0;
        for (i = 0; i < this.boxes.length; i++) {
            const b = this.boxes[i];
            if (b.broken === true || b.breakable === undefined || b.soft === true) {
                continue;
            }
            const front = this.cartAxle + this.room.cart.bodyW / 2;
            if (b.y0 < 40 && b.x0 < front + 10 && b.x1 > front - 10) {
                return true;
            }
        }
        return false;
    }

    /** 目标与出口：两人到位才切下一段。 */
    private stepCampaignGoal(): void {
        const wr = this.room;
        const c = wr.campaign;
        if (c === undefined) {
            return;
        }
        if (wr.key === "c2-granary" && this.cartDocked && this.run.c2Latch === true) {
            this.objectiveDone = true;
        }
        if (c.goal === "reach_exit") {
            this.objectiveDone = true;
        }
        if (!this.objectiveDone) {
            return;
        }
        const p = this.player;
        const partnerOk = this.run.joined && this.partner.x >= c.exitX - 220;
        if (p.x < c.exitX) {
            return;
        }
        if (!partnerOk) {
            if (this.flash === "") {
                this.flashSet(!this.run.joined ? "先完成机关让小满汇合" : "等小满跟上一起出关", 1.2);
            }
            return;
        }
        // 段出口只结算一次：玩家真正走到出口、同伴跟上，记一段完成。
        if (this.run.story.segments[wr.key] !== true) {
            this.run.story.segments[wr.key] = true;
            this.emit("segmentDone", { room: wr.key, act: c.act, next: c.next ?? "", ticks: this.ticks });
        }
        // 第五段出口 / 北山道终点就是全程走完；塔门由房间数据接上。
        if (wr.key === "escort5" || wr.key === "north_road") {
            this.run.story.segments["escort5"] = true;
            this.escortDone = true;
            this.run.story.escortDone = true;
        }
        if (c.next !== undefined && c.next !== "") {
            this.requestRoom(c.next, "段出口 " + wr.key);
            this.flashSet("过关 · " + c.next, 1.2);
        } else if (wr.key === "c2-granary"
            && (this.run.source === "official" || this.run.source === "chapter")) {
            this.requestRoom("gate", "军粮棚出口");
            this.flashSet("出军粮棚 · 城门", 1.4);
        } else if (!this.run.finished) {
            this.run.finished = true;
            this.flashSet("军粮棚清完 · 回城门 · " + mmss(this.run.roomTicks[wr.key] ?? 0), 2.0);
            this.log("军粮棚清完 · 回城门");
            this.emit("objectiveDone", { goal: "dock_cart", room: wr.key });
        }
    }

    /** 小满在新版关卡里的跟随：等待点 → 跟上 → 跨台阶自己跳。 */
    private stepCampaignPartner(dt: number): void {
        const a = this.partner;
        const wr = this.room;
        const cp = wr.companion;
        if (!a.alive) {
            return;
        }
        const p = this.player;
        // 工台打开时小满站在台边等，不跟着人绕台面。
        if (this.craftBench.active) {
            a.vx = 0;
            a.depthSpeed = 0;
            return;
        }
        // S1–C2 / 夜城受惊蹲伏、躲掩体或安抚期间按护送状态机行动。
        if (this.escort.stopped || this.escort.state === "sheltered") {
            a.vx = 0;
            a.depthSpeed = 0;
            a.crouch = true;
            a.h = CHILD_CROUCH_H;
            resetNavState(this.partnerNav);
            this.fallY(a, dt);
            return;
        }
        let wait = false;
        const followFace = this.updatePartnerFollowFacing(dt);
        let targetX = cp === undefined ? p.x - 70 : p.x - followFace * 70;
        let targetDepth = p.depth;
        if (this.escort.state === "seekCover") {
            wait = true;
            targetX = this.escort.targetX;
            targetDepth = this.escort.targetDepth;
        } else if (this.run.joined === false) {
            wait = true;
            targetX = cp === undefined ? a.x : (cp.waitX ?? a.x);
            targetDepth = cp === undefined ? a.depth : (cp.waitDepth ?? 0);
        } else if (wr.key === "c1-yard" && !this.run.c1Latch) {
            wait = true;
            targetX = cp === undefined ? a.x : (cp.waitX ?? a.x);
            targetDepth = cp === undefined ? a.depth : (cp.waitDepth ?? 0);
        } else if (wr.key === "c2-granary" && !this.cartDocked) {
            wait = true;
            targetX = cp === undefined ? a.x : (cp.waitX ?? a.x);
            targetDepth = cp === undefined ? a.depth : (cp.waitDepth ?? 0);
        }
        const bypass = cp?.groundBypass;
        if (bypass !== undefined) {
            // 车入窝前跟到粮袋后等候，出发与汇合都踩着空路走。
            if (wait && !this.cartDocked && a.x < targetX - 18) {
                targetX = Math.min(targetX, Math.max(a.x, p.x - 52));
            }
            const approachesBypass = a.x >= bypass.x0 - 80 && a.x <= bypass.x1 + 80
                && Math.max(a.x, targetX) >= bypass.x0 - a.w * 0.5
                && Math.min(a.x, targetX) <= bypass.x1 + a.w * 0.5;
            const walkDepth = approachesBypass ? (cp?.waitDepth ?? LANE_DEPTH.upper) : 0;
            const depthStep = CHILD_SPEED * DEPTH_SPEED_RATIO * dt;
            const lastDepth = a.depth;
            const lastX = a.x;
            a.h = CHILD_H;
            a.crouch = false;
            this.slideDepth(a, Math.max(-depthStep, Math.min(depthStep, walkDepth - lastDepth)));
            const dx = targetX - a.x;
            if (Math.abs(dx) > (wait ? 18 : 74)) {
                const speed = !wait && Math.abs(dx) > 260 ? CHILD_SPEED * 1.4 : CHILD_SPEED;
                a.facing = dx > 0 ? 1 : -1;
                this.slideX(a, a.facing * Math.min(Math.abs(dx), speed * dt));
            }
            a.depthSpeed = dt > 0 ? (a.depth - lastDepth) / dt : 0;
            a.vx = dt > 0 ? (a.x - lastX) / dt : 0;
            this.fallY(a, dt);
            return;
        }
        const world = this.npcNavWorld(false);
        const stopTol = wait ? 18 : 74;
        let goalX = targetX;
        let goalDepth = targetDepth;
        if (!wait) {
            const safe = projectSafeTarget(world, targetX, targetDepth, p.x, p.depth, a.y, a.w, CHILD_H, ACTOR_DEPTH_HALF);
            goalX = safe.x;
            goalDepth = safe.depth;
        }
        const dx = goalX - a.x;
        const speed = Math.abs(dx) > 260 ? CHILD_SPEED * 1.4 : CHILD_SPEED;
        const res = stepNpcNav25D(world, {
            x: a.x,
            y: a.y,
            depth: a.depth,
            w: a.w,
            h: CHILD_H,
            halfD: ACTOR_DEPTH_HALF,
            targetX: goalX,
            targetDepth: goalDepth,
            moveSpeed: speed,
            depthSpeed: CHILD_SPEED * DEPTH_SPEED_RATIO,
            dt,
            arriveX: stopTol,
            arriveDepth: 2,
            jumpableMaxH: 44,
            allowJumpBlocked: true,
            probeDist: 28,
            stuckThreshold: 18,
        }, this.partnerNav);
        a.x = res.x;
        a.depth = res.depth;
        a.vx = res.vx;
        a.depthSpeed = res.depthSpeed;
        if (res.movedDirX !== 0) {
            a.facing = res.movedDirX;
        }
        if (res.canJumpBlocker && a.onGround) {
            a.vy = CHILD_JUMP;
            a.onGround = false;
        }
        this.partnerStuck = this.partnerNav.stuckTicks * dt;
        this.partnerLaneHold = 0;
        a.h = CHILD_H;
        a.crouch = false;
        this.fallY(a, dt);
    }

    /** 统一受击扣血结算：触发 5 格血 80% 独行分流预警，并在归零时按当前阶段派发倒地逻辑。 */
    private damagePlayer(enemyX: number, label: string, useGuardBonus: boolean = true): boolean {
        if (this.invulnT > 0) {
            return false;
        }
        this.invulnT = INVULN_HIT_TICKS + (useGuardBonus ? 15 * this.talentRank("guard") : 0);
        this.craftT = 0;
        this.hp = Math.max(0, this.hp - 1);
        this.emit("actorHit", { target: "player", amount: 1, hp: this.hp, maxHp: this.maxHp, enemyX });
        if (this.hp > 0 && (this.room.key === "city_night" || this.room.key === "gate")
            && this.hp * 100 < GATE_ROUTE_PERCENT * this.maxHp && !this.gateWoundWarned) {
            this.gateWoundWarned = true;
            this.flashSet("重伤预警 " + this.hp + "/" + this.maxHp + " · 低于80%将触发独行分流", 2.0);
            this.emit("storyBeat", {
                beat: "gate_wounded_alert",
                hp: this.hp,
                maxHp: this.maxHp,
                x: this.player.x,
                room: this.room.key,
            });
        } else {
            this.flashSet(label + " " + this.hp + "/" + this.maxHp, 0.8);
        }
        if (this.hp <= 0) {
            this.handlePlayerDefeated();
        }
        return true;
    }

    /** 倒地分流：演练保底、城门守点重开或战役检查点/折筹重整。 */
    private handlePlayerDefeated(): void {
        if (this.room.key === "tutorial") {
            this.hp = 1;
            this.flashSet("演练保底未倒地 —— 贴石垒按 [SHIFT] 或空格翻滚躲弹", 1.5);
            return;
        }
        if (this.isGateLike() && this.phase === "gate-hold") {
            this.gateFailed();
            return;
        }
        this.campaignFailed();
    }

    /** 3D 火器手发射高速可见物理曳光弹丸（640 u/s，可被掩体/残盾截断或被翻滚无敌帧闪避）。 */
    private spawnEnemyProjectile(e: Enemy, enemyIndex: number, cooldown: number): void {
        const p = this.player;
        e.fireCd = cooldown;
        const face = e.facing ?? (p.x >= e.x ? 1 : -1);
        const ox = e.x + face * 12;
        const oy = e.y + e.h * 0.62;
        const oz = e.depth ?? 0;
        const tx = p.x;
        const ty = p.y + p.h * 0.54;
        const tz = p.depth;
        const dx = tx - ox;
        const dy = ty - oy;
        const dz = tz - oz;
        const len = Math.sqrt(dx * dx + dy * dy + dz * dz);
        const inv = len > 0.001 ? (1 / len) : 1;
        const vx = (len > 0.001 ? dx * inv : face) * ENEMY_PROJECTILE_SPEED;
        const vy = (len > 0.001 ? dy * inv : 0) * ENEMY_PROJECTILE_SPEED;
        const vDepth = (len > 0.001 ? dz * inv : 0) * ENEMY_PROJECTILE_SPEED;
        const id = this.nextProjectileId;
        this.nextProjectileId += 1;
        this.projectiles.push({
            id,
            x: ox,
            y: oy,
            depth: oz,
            vx,
            vy,
            vDepth,
            alive: true,
            enemyIndex,
            originX: ox,
            originY: oy,
            originDepth: oz,
            age: 0,
        });
        this.emit("enemyShot", {
            id,
            enemyIndex,
            x: ox,
            y: oy,
            depth: oz,
            vx,
            vy,
            vDepth,
            targetX: tx,
            targetY: ty,
            targetDepth: tz,
        });
    }

    /** 推进所有在飞敌方物理弹丸：真 3D 线段判残盾、实体掩体、贴掩体格挡与 0.22s 翻滚无敌帧擦弹闪避。 */
    private stepProjectiles(dt: number, input: Input): void {
        if (this.projectiles.length === 0 || dt <= 0) {
            return;
        }
        const p = this.player;
        const wr = this.room;
        let hasDead = false;
        let i = 0;
        for (i = 0; i < this.projectiles.length; i++) {
            const pr = this.projectiles[i];
            if (!pr.alive) {
                hasDead = true;
                continue;
            }
            pr.age += dt;
            if (pr.age > 2.2 || pr.x < wr.minX - 120 || pr.x > wr.maxX + 120 || pr.y < -20 || pr.y > wr.height + 180) {
                pr.alive = false;
                hasDead = true;
                continue;
            }
            const x0 = pr.x;
            const y0 = pr.y;
            const z0 = pr.depth;
            const stepX = pr.vx * dt;
            const stepY = pr.vy * dt;
            const stepZ = pr.vDepth * dt;
            const segLen = Math.sqrt(stepX * stepX + stepY * stepY + stepZ * stepZ);
            if (segLen < 0.001) {
                continue;
            }
            const dirX = stepX / segLen;
            const dirY = stepY / segLen;
            const dirZ = stepZ / segLen;

            // 1. 残盾判定（带纵深容错）
            let tShield = -1;
            if (this.bracedShield !== undefined) {
                const bs = this.bracedShield;
                tShield = hitAABB3D(
                    x0, y0, z0, dirX, dirY, dirZ,
                    bs.x - 16, bs.x + 16, bs.y, bs.y + bs.h,
                    p.depth - 22, p.depth + 22,
                );
                if (tShield > segLen) {
                    tShield = -1;
                }
            }

            // 2. 场景实体 / 木帘（soft 帘也会挡弹）3D 线段求交
            const solid = this.raycastSolid3D(x0, y0, z0, dirX, dirY, dirZ, segLen, true);
            const tSolid = solid.t;

            // 3. 玩家 3D 命中盒判定
            let tPlayer = -1;
            if (p.alive && pr.grazed !== true) {
                const halfW = p.w * 0.52;
                const halfD = ACTOR_DEPTH_HALF + 3;
                tPlayer = hitAABB3D(
                    x0, y0, z0, dirX, dirY, dirZ,
                    p.x - halfW, p.x + halfW, p.y, p.y + p.h,
                    p.depth - halfD, p.depth + halfD,
                );
                if (tPlayer > segLen) {
                    tPlayer = -1;
                }
            }

            // 按沿程最近命中的先后次序结算
            if (tShield >= 0 && (tSolid < 0 || tShield <= tSolid) && (tPlayer < 0 || tShield <= tPlayer) && this.bracedShield !== undefined) {
                this.bracedShield.hp -= 1;
                if (this.bracedShield.hp <= 0) {
                    this.boxes = this.boxes.filter((b) => b.id !== "braced_shield");
                    this.bracedShield = undefined;
                    this.flashSet("残盾碎 · 挡下一发", 1.0);
                } else {
                    this.flashSet("残盾挡下一发 · 余" + this.bracedShield.hp, 1.0);
                }
                this.emit("coverBlocked", { entity: "残盾", enemyX: pr.originX, hp: this.hp });
                pr.alive = false;
                hasDead = true;
                continue;
            }

            if (tSolid >= 0 && (tPlayer < 0 || tSolid < tPlayer)) {
                pr.x = x0 + dirX * tSolid;
                pr.y = y0 + dirY * tSolid;
                pr.depth = z0 + dirZ * tSolid;
                pr.alive = false;
                hasDead = true;
                const b = solid.box;
                if (b !== undefined && (b.soft === true || Math.abs((b.x0 + b.x1) * 0.5 - p.x) <= 130)) {
                    this.coveredFlash = Math.max(this.coveredFlash, 0.35);
                    this.emit("coverBlocked", {
                        entity: b.label === undefined ? "实体遮挡" : b.label,
                        enemyX: pr.originX,
                        hp: this.hp,
                    });
                }
                continue;
            }

            if (tPlayer >= 0) {
                const cover = this.coverAt(p);
                const coverGuards = cover !== undefined
                    && this.coverGuardsFrom(cover, p, {
                        x: pr.originX, y: pr.originY, depth: pr.originDepth,
                        w: 0, h: 0, alive: true, hitT: 0, warnT: 0, fireCd: 0,
                    });
                if (coverGuards && (this.coverHug || input.cover.held)) {
                    pr.alive = false;
                    hasDead = true;
                    this.coveredFlash = 0.5;
                    this.flashSet("掩体挡下", 0.5);
                    this.emit("coverBlocked", {
                        entity: cover!.label === undefined ? "一人高实体" : cover!.label,
                        enemyX: pr.originX,
                        hp: this.hp,
                    });
                    continue;
                }
                if (this.rollInvulnT > 0) {
                    // 0.22s 全向翻滚无敌帧内擦弹闪避：免伤 + 高光事件 + 装填微加速！
                    pr.grazed = true;
                    if (this.reloadT > 0) {
                        this.reloadT = Math.max(0, this.reloadT - 12);
                    }
                    this.flashSet("擦弹闪避！", 0.7);
                    this.emit("grazeDodge", {
                        source: "projectile",
                        projectileId: pr.id,
                        x: p.x,
                        y: p.y + p.h * 0.5,
                        depth: p.depth,
                        enemyX: pr.originX,
                    });
                    pr.x = x0 + stepX;
                    pr.y = y0 + stepY;
                    pr.depth = z0 + stepZ;
                    continue;
                }
                pr.alive = false;
                hasDead = true;
                this.damagePlayer(pr.originX, "中弹", this.isCampaign || this.isCityExplore());
                if (this.escortFailed || this.phase === "gate-idle") {
                    break;
                }
                continue;
            }

            pr.x = x0 + stepX;
            pr.y = y0 + stepY;
            pr.depth = z0 + stepZ;
        }
        if (hasDead) {
            const kept: EnemyProjectile[] = [];
            for (i = 0; i < this.projectiles.length; i++) {
                if (this.projectiles[i].alive) {
                    kept.push(this.projectiles[i]);
                }
            }
            this.projectiles = kept;
        }
    }

    /** 3D 火器手轻度战术纵深错位与掩体探身走位（演练关与旧 c2 轨道保持定点）。 */
    private stepGunnerTacticalMove(e: Enemy, dt: number): void {
        if (this.room.key === "tutorial" || this.room.key === "c2-granary" || e.kind === "target") {
            e.peeking = false;
            return;
        }
        const p = this.player;
        if (!e.awake || e.warnT > 0 || e.fireCd <= 18 || Math.abs(e.x - p.x) > ENEMY_RANGE) {
            e.depthSpeed = 0;
            return;
        }
        e.strafeT = (e.strafeT ?? 0) - dt;
        const curDepth = e.depth ?? 0;
        if (e.strafeGoalDepth === undefined || e.strafeT <= 0) {
            const world = this.npcNavWorld(true);
            const sign = (((Math.floor((e.homeX ?? e.x) / 97) + Math.floor(this.ticks / 90)) & 1) === 0) ? 1 : -1;
            const offset = sign * 32;
            e.strafeGoalDepth = findTacticalStrafeDepth(
                world, e.x, e.y, curDepth, p.depth, e.w, e.h, ACTOR_DEPTH_HALF, offset,
            );
            e.strafeT = 1.45 + ((e.squad ?? 1) % 3) * 0.35;
        }
        const dz = e.strafeGoalDepth - curDepth;
        if (Math.abs(dz) > 4) {
            const world = this.npcNavWorld(true);
            const step = Math.max(-56 * dt, Math.min(56 * dt, dz));
            const res = moveNpcDepth(world, e.x, e.y, curDepth, e.w, e.h, ACTOR_DEPTH_HALF, step, 6);
            e.depth = res.depth;
            e.depthSpeed = dt > 0 ? (res.depth - curDepth) / dt : 0;
            e.peeking = Math.abs(res.depth - (e.homeDepth ?? 0)) > 12;
        } else {
            e.depthSpeed = 0;
            e.peeking = Math.abs(curDepth - (e.homeDepth ?? 0)) > 12;
        }
    }

    /** 新版关卡的敌人：3D 战术火器手发可见弹丸，持盾手推进，破障手砸挡或砸人。 */
    private stepCampaignEnemies(dt: number, input: Input): void {
        const p = this.player;
        let i = 0;
        for (i = 0; i < this.enemies.length && !this.escortFailed; i++) {
            const e = this.enemies[i];
            if (e.kind === "target") {
                // 试射靶只吃子弹：不移动、不开火，命中闪一下再立起来（必须在 !e.alive 之前检查，避免永久倒靶）。
                if (!e.alive) {
                    if (e.hitT > 0) {
                        e.hitT -= dt;
                    }
                    if (e.hitT <= 0) {
                        e.alive = true;
                        e.hitT = 0;
                    }
                }
                continue;
            }
            if (!e.alive) {
                e.vx = 0;
                e.depthSpeed = 0;
                e.knockVx = 0;
                continue;
            }
            // 受控碰撞击退滑移：绝不瞬移穿墙，也不污染行走步速 vx。
            if (e.knockVx !== undefined && Math.abs(e.knockVx) > 2) {
                const kw = this.npcNavWorld(true);
                const resK = moveNpcX(kw, e.x, e.y, e.depth ?? 0, e.w, e.h, ACTOR_DEPTH_HALF, e.knockVx * dt);
                e.x = resK.x;
                e.knockVx = resK.blocked ? 0 : e.knockVx * Math.max(0, 1 - dt * 11);
                if (Math.abs(e.knockVx) <= 4) {
                    e.knockVx = 0;
                }
            }
            if (e.kind === "breaker") {
                this.stepBreaker(e, dt);
                continue;
            }
            if (e.kind === "shield") {
                this.stepShield(e, dt, input);
                continue;
            }
            e.vx = 0;
            e.depthSpeed = 0;
            // 火器手 / 带队者：先近身觉醒，轻度纵深探身走位，0.65s 预警后发射可见高速曳光弹丸。
            const dx = e.x - p.x;
            if (!e.awake) {
                if (Math.abs(dx) > 540) {
                    continue;
                }
                e.awake = true;
                e.fireCd = 48;
                continue;
            }
            if (Math.abs(dx) > 10) {
                e.facing = p.x >= e.x ? 1 : -1;
            }
            if (Math.abs(dx) > ENEMY_RANGE) {
                continue;
            }
            // 军粮棚的棚尾火器手只封暴露轨段：玩家退到连杆前（1510 之后）已经贴到棚尾，
            // 不在它的射界里，抬闩与出门不再吃枪。
            if (this.room.key === "c2-granary" && p.x > this.room.minX + 1450) {
                continue;
            }
            this.stepGunnerTacticalMove(e, dt);
            if (Math.abs((e.depth ?? 0) - p.depth) > 130) {
                continue;
            }
            if (this.blockedShot(e, p)) {
                // 目标躲回掩体后：这次举枪作废，重新等一个装填周期。
                if (e.warnT > 0) {
                    e.warnT = 0;
                    e.fireCd = CAMPAIGN_FIRE_COOLDOWN;
                }
                continue;
            }
            if (e.warnT > 0) {
                e.warnT -= 1;
                if (e.warnT <= 0) {
                    this.spawnEnemyProjectile(e, i, CAMPAIGN_FIRE_COOLDOWN);
                }
            } else if (e.fireCd > 0) {
                e.fireCd -= 1;
                if (e.fireCd <= 0) {
                    e.warnT = WARN_TICKS;
                }
            } else {
                e.fireCd = 40;
            }
        }
        if (!this.escortFailed) {
            this.applyMeleeEnemySeparation(dt);
            this.stepProjectiles(dt, input);
        }
    }

    /** 真 3D 射线是否被实体或软遮挡挡在敌我之间（彻底摆脱 DEPTH_Y_SCALE）。 */
    private blockedShot(e: Enemy, p: Actor): boolean {
        const ox = e.x;
        const oy = e.y + e.h * 0.62;
        const oz = e.depth ?? 0;
        const px = p.x;
        const py = p.y + p.h * 0.55;
        const pz = p.depth;
        const dx = px - ox;
        const dy = py - oy;
        const dz = pz - oz;
        const len = Math.sqrt(dx * dx + dy * dy + dz * dz);
        if (len < 1) {
            return false;
        }
        const solid = this.raycastSolid3D(ox, oy, oz, dx / len, dy / len, dz / len, len - 2, true);
        return solid.t >= 0;
    }

    private campaignEnemyFire(e: Enemy): void {
        const idx = this.enemies.indexOf(e);
        this.spawnEnemyProjectile(e, idx, CAMPAIGN_FIRE_COOLDOWN);
    }

    /** 持盾手：按区觉醒 → 连续 2.5D 智能绕障压近 → 前摇蓄力后盾击；盾完整时正面挡弹。 */
    private stepShield(e: Enemy, dt: number, input: Input): void {
        const p = this.player;
        const dx = p.x - e.x;
        const adx = Math.abs(dx);
        const world = this.npcNavWorld(true);
        if (e.nav === undefined) {
            e.nav = createNavState();
        }
        // 军粮棚远侧的盾手守在上档：它只横向压过来，不跟玩家降档贴脸，
        // 否则玩家握车柄推车时没有还手窗口，三种过法都会被同一个近身打断。
        const guardLane = this.room.key === "c2-granary" && (e.depth ?? 0) >= 20;

        // 唤醒门控：避免无缝大图（city_night / north_road）开局数千单位外的盾手跨区暴走卡门。
        if (e.awake !== true) {
            if (adx < 540 && !hasFullWidthBarrierBetween(world, e.x, p.x, e.y, e.h, ACTOR_DEPTH_HALF)) {
                e.awake = true;
            } else {
                e.vx = 0;
                e.depthSpeed = 0;
                if (adx > 10) {
                    e.facing = dx > 0 ? 1 : -1;
                }
                return;
            }
        }

        // 受劲推击退期间暂缓压进。
        if (e.knockVx !== undefined && Math.abs(e.knockVx) > 20) {
            e.vx = 0;
            e.depthSpeed = 0;
            return;
        }

        const phase = e.attackPhase ?? "none";
        const sameLane = Math.abs((e.depth ?? 0) - p.depth) <= 20;
        const sameHeight = Math.abs(p.y - e.y) <= 44;

        // 前摇蓄力（16 拍 ≈ 0.27s）：立定举盾，清晰可读，前摇归零执行盾击结算。
        if (phase === "windup") {
            e.vx = 0;
            e.depthSpeed = 0;
            if (adx > 8) {
                e.facing = dx > 0 ? 1 : -1;
            }
            e.warnT = Math.max(0, e.warnT - 1);
            if (e.warnT <= 0) {
                const inHit = Math.abs(p.x - e.x) <= 56
                    && Math.abs((e.depth ?? 0) - p.depth) <= 24
                    && Math.abs(p.y - e.y) <= 44;
                if (inHit) {
                    // 全向翻滚前 0.22s 无敌帧直接免伤并触发擦弹闪避；后段翻滚仍可凭正面/护身抵消。
                    const fromFront = (e.x - p.x) * p.facing > 0;
                    const invulnRoll = this.rollInvulnT > 0;
                    const rollDodges = invulnRoll || (p.rollT > 0 && (fromFront || this.talentRank("guard") > 0));
                    if (rollDodges) {
                        this.flashSet("擦弹闪避！", 0.7);
                        this.emit("grazeDodge", {
                            source: "shield",
                            x: p.x,
                            y: p.y + p.h * 0.5,
                            depth: p.depth,
                            enemyX: e.x,
                        });
                    } else if (this.invulnT <= 0) {
                        this.damagePlayer(e.x, "盾手近身 ·", true);
                        if (this.hp <= 0) {
                            return;
                        }
                    }
                }
                e.attackPhase = "recover";
                e.swingT = 54;
            }
            return;
        }

        if (phase === "recover") {
            e.swingT = Math.max(0, (e.swingT ?? 0) - 1);
            if (e.swingT <= 0) {
                e.attackPhase = "none";
            }
            // 收招前 14 拍停步完成盾击后摇，避免滑步。
            if ((e.swingT ?? 0) > 40) {
                e.vx = 0;
                e.depthSpeed = 0;
                return;
            }
        } else if ((e.swingT ?? 0) > 0) {
            e.swingT = (e.swingT ?? 0) - 1;
        }

        // 近身条件满足且不在冷却：起手前摇蓄力。
        if (adx <= 46 && sameLane && sameHeight && (e.swingT ?? 0) <= 0 && (e.attackPhase ?? "none") === "none") {
            e.attackPhase = "windup";
            e.warnT = 16;
            e.swingT = 0;
            e.vx = 0;
            e.depthSpeed = 0;
            if (adx > 4) {
                e.facing = dx > 0 ? 1 : -1;
            }
            resetNavState(e.nav);
            return;
        }

        // 连续 2.5D 智能绕障推进：停在近身站位（距离玩家 38），避免贴零过零狂翻。
        const standSide = dx >= 0 ? -1 : 1;
        const goalX = p.x + standSide * 38;
        const goalDepth = guardLane ? (e.depth ?? 0) : p.depth;
        const moveMul = (e.attackPhase === "recover") ? 0.45 : 1.0;
        const res = stepNpcNav25D(world, {
            x: e.x,
            y: e.y,
            depth: e.depth ?? 0,
            w: e.w,
            h: e.h,
            halfD: ACTOR_DEPTH_HALF,
            targetX: goalX,
            targetDepth: goalDepth,
            moveSpeed: 60 * moveMul,
            depthSpeed: 48 * moveMul,
            dt,
            arriveX: 6,
            arriveDepth: 10,
            lockDepth: guardLane,
            jumpableMaxH: 0,
            probeDist: 26,
            stuckThreshold: 18,
            normalizeDiagonal: true,
        }, e.nav);

        e.x = res.x;
        e.depth = res.depth;
        e.vx = res.vx;
        e.depthSpeed = res.depthSpeed;
        if (res.movedDirX !== 0) {
            e.facing = res.movedDirX;
        } else if (adx > 10) {
            e.facing = dx > 0 ? 1 : -1;
        }
    }

    /** 破障手：按区觉醒 → 在同战区拆最近的可破坏挡，挡碎或无障后跨纵深追人并带前摇劈砍。 */
    private stepBreaker(e: Enemy, dt: number): void {
        const p = this.player;
        const world = this.npcNavWorld(true);
        if (e.nav === undefined) {
            e.nav = createNavState();
        }
        if (e.awake !== true) {
            if (Math.abs(p.x - e.x) < 560 && !hasFullWidthBarrierBetween(world, e.x, p.x, e.y, e.h, ACTOR_DEPTH_HALF)) {
                e.awake = true;
            } else {
                e.vx = 0;
                e.depthSpeed = 0;
                if (Math.abs(p.x - e.x) > 10) {
                    e.facing = p.x >= e.x ? 1 : -1;
                }
                return;
            }
        }

        if (e.knockVx !== undefined && Math.abs(e.knockVx) > 20) {
            e.vx = 0;
            e.depthSpeed = 0;
            return;
        }

        // 只搜寻当前战区（680 单位内、玩家 720 单位内且无全宽闭门阻隔）的最近可破坏障碍。
        let target: Box | undefined = undefined;
        let bestD = 1e9;
        let i = 0;
        for (i = 0; i < this.boxes.length; i++) {
            const b = this.boxes[i];
            if (b.breakable === undefined || b.broken === true || b.hidden === true) {
                continue;
            }
            const cx = (b.x0 + b.x1) * 0.5;
            const d = Math.abs(cx - e.x);
            if (d > 680 || Math.abs(cx - p.x) > 720) {
                continue;
            }
            if (hasFullWidthBarrierBetween(world, e.x, cx, e.y, e.h, ACTOR_DEPTH_HALF, 0, b)) {
                continue;
            }
            if (d < bestD) {
                bestD = d;
                target = b;
            }
        }

        const phase = e.attackPhase ?? "none";
        // 前摇蓄力（18 拍 ≈ 0.30s）：高举巨斧，归零时落斧结算劈砍伤害与刀光。
        if (phase === "windup") {
            e.vx = 0;
            e.depthSpeed = 0;
            e.warnT = Math.max(0, e.warnT - 1);
            if (e.warnT <= 0) {
                const targetCx = target !== undefined ? (target.x0 + target.x1) * 0.5 : p.x;
                const targetDepth = target !== undefined
                    ? (target.depth !== undefined ? (target.depth.min + target.depth.max) * 0.5 : (e.depth ?? 0))
                    : p.depth;
                const targetReachX = target !== undefined ? (target.x1 - target.x0) * 0.5 + 42 : 60;
                if (target !== undefined && Math.abs(targetCx - e.x) <= targetReachX && Math.abs((e.depth ?? 0) - targetDepth) <= 26) {
                    this.damageProp(target, 2);
                } else if (Math.abs(p.x - e.x) <= 60
                    && Math.abs((e.depth ?? 0) - p.depth) <= 28
                    && Math.abs(p.y - e.y) <= 44) {
                    if (this.rollInvulnT > 0 || (p.rollT > 0 && this.talentRank("guard") > 0)) {
                        this.flashSet("擦弹闪避！", 0.7);
                        this.emit("grazeDodge", {
                            source: "breaker",
                            x: p.x,
                            y: p.y + p.h * 0.5,
                            depth: p.depth,
                            enemyX: e.x,
                        });
                    } else if (this.invulnT <= 0) {
                        this.damagePlayer(e.x, "破障手近身 ·", true);
                        if (this.hp <= 0) {
                            return;
                        }
                    }
                }
                e.attackPhase = "recover";
                e.swingT = 46;
            }
            return;
        }

        if (phase === "recover") {
            e.swingT = Math.max(0, (e.swingT ?? 0) - 1);
            if (e.swingT <= 0) {
                e.attackPhase = "none";
            }
            // 劈砍挥击与收势前 22 拍停步完成动作。
            if ((e.swingT ?? 0) > 24) {
                e.vx = 0;
                e.depthSpeed = 0;
                return;
            }
        } else if ((e.swingT ?? 0) > 0) {
            e.swingT = (e.swingT ?? 0) - 1;
        }

        const targetCx = target !== undefined ? (target.x0 + target.x1) * 0.5 : p.x;
        const targetDepth = target !== undefined
            ? (target.depth !== undefined ? (target.depth.min + target.depth.max) * 0.5 : (e.depth ?? 0))
            : p.depth;
        const side = e.x >= targetCx ? 1 : -1;
        const goalX = target !== undefined
            ? (side > 0 ? target.x1 + e.w * 0.5 + 4 : target.x0 - e.w * 0.5 - 4)
            : p.x + side * 38;
        const attackReachX = target !== undefined ? (target.x1 - target.x0) * 0.5 + 36 : 50;
        const inAttackX = Math.abs(targetCx - e.x) <= attackReachX;
        const inAttackDepth = Math.abs((e.depth ?? 0) - targetDepth) <= (target !== undefined ? 22 : 24);
        const inAttackHeight = target !== undefined || Math.abs(p.y - e.y) <= 44;

        if (inAttackX && inAttackDepth && inAttackHeight && (e.swingT ?? 0) <= 0 && (e.attackPhase ?? "none") === "none") {
            e.attackPhase = "windup";
            e.warnT = 18;
            e.swingT = 0;
            e.vx = 0;
            e.depthSpeed = 0;
            if (Math.abs(targetCx - e.x) > 4) {
                e.facing = targetCx >= e.x ? 1 : -1;
            }
            resetNavState(e.nav);
            return;
        }

        const moveMul = (e.attackPhase === "recover") ? 0.45 : 1.0;
        const res = stepNpcNav25D(world, {
            x: e.x,
            y: e.y,
            depth: e.depth ?? 0,
            w: e.w,
            h: e.h,
            halfD: ACTOR_DEPTH_HALF,
            targetX: goalX,
            targetDepth: targetDepth,
            moveSpeed: 48 * moveMul,
            depthSpeed: 44 * moveMul,
            dt,
            arriveX: 8,
            arriveDepth: 12,
            jumpableMaxH: 0,
            probeDist: 26,
            stuckThreshold: 18,
            ignoreBox: target,
            normalizeDiagonal: true,
        }, e.nav);

        e.x = res.x;
        e.depth = res.depth;
        e.vx = res.vx;
        e.depthSpeed = res.depthSpeed;
        if (res.movedDirX !== 0) {
            e.facing = res.movedDirX;
        } else if (Math.abs(targetCx - e.x) > 10) {
            e.facing = targetCx >= e.x ? 1 : -1;
        }

        // 若行进途中被另一件可破坏障碍正面拦住且冷却完毕，就地起手破障。
        if (res.blockedX && res.blockerX !== undefined && res.blockerX.breakable !== undefined
            && res.blockerX.broken !== true && (e.swingT ?? 0) <= 0 && (e.attackPhase ?? "none") === "none") {
            e.attackPhase = "windup";
            e.warnT = 18;
            e.vx = 0;
            e.depthSpeed = 0;
            const bcx = (res.blockerX.x0 + res.blockerX.x1) * 0.5;
            e.facing = bcx >= e.x ? 1 : -1;
        }
    }

    /** 多名近战敌兵轻量分离力：避免完全重叠成一张纸片。 */
    private applyMeleeEnemySeparation(dt: number): void {
        if (dt <= 0 || this.enemies.length < 2) {
            return;
        }
        const world = this.npcNavWorld(true);
        const step = 24 * dt;
        let i = 0;
        let j = 0;
        for (i = 0; i < this.enemies.length; i++) {
            const a = this.enemies[i];
            if (!a.alive || a.awake !== true || (a.kind !== "shield" && a.kind !== "breaker")) {
                continue;
            }
            if ((a.attackPhase ?? "none") === "windup") {
                continue;
            }
            for (j = i + 1; j < this.enemies.length; j++) {
                const b = this.enemies[j];
                if (!b.alive || b.awake !== true || (b.kind !== "shield" && b.kind !== "breaker")) {
                    continue;
                }
                const dx = b.x - a.x;
                const dd = (b.depth ?? 0) - (a.depth ?? 0);
                if (Math.abs(dx) >= 28 || Math.abs(dd) >= 14) {
                    continue;
                }
                const pushDir = dx >= 0 ? 1 : -1;
                const aGuard = this.room.key === "c2-granary" && a.kind === "shield" && (a.depth ?? 0) >= 20;
                const bGuard = this.room.key === "c2-granary" && b.kind === "shield" && (b.depth ?? 0) >= 20;
                if (!aGuard) {
                    const ra = moveNpcX(world, a.x, a.y, a.depth ?? 0, a.w, a.h, ACTOR_DEPTH_HALF, -pushDir * step);
                    a.x = ra.x;
                }
                if (!bGuard && (b.attackPhase ?? "none") !== "windup") {
                    const rb = moveNpcX(world, b.x, b.y, b.depth ?? 0, b.w, b.h, ACTOR_DEPTH_HALF, pushDir * step);
                    b.x = rb.x;
                }
            }
        }
    }

    /** 受控碰撞击退：保证击退绝不把敌兵打进实心墙体内部，且不污染行走步态。 */
    private applyEnemyKnockback(e: Enemy, deltaX: number, immediateOnly: boolean = false): void {
        if (Math.abs(deltaX) <= 0.1) {
            return;
        }
        const world = this.npcNavWorld(true);
        if (immediateOnly || !e.alive) {
            const res = moveNpcX(world, e.x, e.y, e.depth ?? 0, e.w, e.h, ACTOR_DEPTH_HALF, deltaX);
            e.x = res.x;
            return;
        }
        const sign = deltaX >= 0 ? 1 : -1;
        const instant = sign * Math.min(12, Math.abs(deltaX));
        const res = moveNpcX(world, e.x, e.y, e.depth ?? 0, e.w, e.h, ACTOR_DEPTH_HALF, instant);
        e.x = res.x;
        const remain = deltaX - instant;
        if (!res.blocked && Math.abs(remain) > 1) {
            e.knockVx = (e.knockVx ?? 0) + remain * 11;
        }
        // 劲推打断近战前摇。
        if (e.attackPhase === "windup") {
            e.attackPhase = "none";
            e.warnT = 0;
        }
        resetNavState(e.nav);
    }

    /** 判定敌兵横向移动到 nextX 是否会撞上同层实体墙体（统一复用 npc_nav 碰撞原语）。 */
    private enemyBlockedAtX(e: Enemy, nextX: number): boolean {
        const world = this.npcNavWorld(true);
        const res = moveNpcX(world, e.x, e.y, e.depth ?? 0, e.w, e.h, ACTOR_DEPTH_HALF, nextX - e.x);
        return res.blocked;
    }

    /** 从本区检查点重整旗鼓（保留北山道肉鸽构筑/筹签与当前武器；供 city_night 与 north_road 阵亡弹窗选用）。 */
    respawnAtCheckpoint(): boolean {
        if (this.room.key !== "city_night" && this.room.key !== "north_road") {
            return false;
        }
        const p = this.player;
        const respawnX = this.room.key === "city_night"
            ? (this.checkpoint >= 3900 ? 3940 : (this.checkpoint >= 2760 ? 2780 : 980))
            : (this.checkpoint >= 3600 ? 3620
                : (this.checkpoint >= 3080 ? 3140
                    : (this.checkpoint >= 2460 ? 2480
                        : (this.checkpoint >= 760 ? 760 : 90))));
        this.escortFailed = false;
        this.escortSummary = undefined;
        this.projectiles = [];
        this.hp = this.maxHp;
        this.invulnT = INVULN_RESPAWN_TICKS;
        this.reloadT = 0;
        this.closeReloadPuzzle();
        this.gripping = false;
        this.flashSet("重整旗鼓 · 回到本区起势点", 1.8);
        this.placeActorSafely(p, respawnX, 0, 0);
        if (!this.carryOn && this.partner.alive) {
            this.placeActorSafely(this.partner, Math.max(this.room.minX + 30, respawnX - 46), 0, 0);
        } else if (this.carryOn) {
            this.carryPose();
        }
        this.cam.x = p.x;
        let ei = 0;
        for (ei = 0; ei < this.enemies.length; ei++) {
            const e = this.enemies[ei];
            if (!e.alive || e.x < respawnX - 120) {
                continue;
            }
            e.x = e.homeX === undefined ? e.x : e.homeX;
            if (e.homeDepth !== undefined) {
                e.depth = e.homeDepth;
            }
            e.vx = 0;
            e.depthSpeed = 0;
            e.knockVx = 0;
            e.attackPhase = "none";
            e.warnT = 0;
            e.fireCd = 45;
            e.swingT = 0;
            e.awake = false;
            resetNavState(e.nav);
        }
        let ki = 0;
        for (ki = 0; ki < this.kegs.length; ki++) {
            const k = this.kegs[ki];
            if (k.x >= respawnX - 80) {
                k.exploded = false;
                delete this.run.props["keg_" + k.id];
            }
        }
        resetNavState(this.partnerNav);
        return true;
    }

    private campaignFailed(): void {
        // 第一幕无缝夜城探索段：倒地回当前最近区域检查点，绝不把玩家打回开头
        if (this.room.key === "city_night") {
            this.respawnAtCheckpoint();
            this.emit("campaignFailed", { room: this.room.key, hp: 0, maxHp: this.maxHp });
            return;
        }
        // 第二幕连续北山道（3 段肉鸽构筑）：挂载高清前端时允许玩家在小结页选择「检查点重整」或「折筹重开本轮」。
        if (this.room.key === "north_road") {
            if (this.storyRoute === "soldier" && this.useEscortDeathSummary) {
                if (this.escortFailed) return;
                const story = this.run.story;
                const st = story.talents;
                const ranksCopy: Record<Talent, number> = {
                    vitality: st?.ranks.vitality ?? 0,
                    guard: st?.ranks.guard ?? 0,
                    stride: st?.ranks.stride ?? 0,
                    focus: st?.ranks.focus ?? 0,
                    push_force: st?.ranks.push_force ?? 0,
                    echo_wide: st?.ranks.echo_wide ?? 0,
                    lantern_pierce: st?.ranks.lantern_pierce ?? 0,
                    salvage: st?.ranks.salvage ?? 0,
                };
                const cleared = (story.segments["draft_north_road_a"] === true ? 1 : 0)
                    + (this.northBenchRestDone ? 1 : 0)
                    + (story.segments["draft_north_road_c"] === true ? 1 : 0);
                this.escortFailed = true;
                this.escortFailedTicks = 0;
                this.projectiles = [];
                this.talentModalActive = false;
                this.craftBench.active = false;
                this.reloadT = 0;
                this.closeReloadPuzzle();
                this.gripping = false;
                this.escortSummary = {
                    roomKey: this.room.key,
                    attempt: st !== undefined ? Math.max(1, st.attempt) : 1,
                    seed: st !== undefined ? st.randomState : this.run.seed,
                    equippedWeapon: this.equippedWeapon,
                    segmentsCleared: Math.max(this.northSegment, cleared),
                    ranks: ranksCopy,
                };
                this.flashSet("折返北山道 · 可从检查点续战或折筹重开", 2.0);
                this.log("北山道折返 · 展示小结（支持检查点或折筹重整）");
                this.emit("campaignFailed", {
                    room: this.room.key, hp: 0, maxHp: this.maxHp,
                    reset: false, to: "north_road", route: this.storyRoute, summary: true, canCheckpoint: true,
                });
                return;
            }
            this.respawnAtCheckpoint();
            this.emit("campaignFailed", { room: this.room.key, hp: 0, maxHp: this.maxHp, checkpoint: true });
            return;
        }
        // 旧五段护送兼容路径：战斗死亡回男主入口并推进轮次派生新种子。
        if (this.isCampaign && this.storyRoute === "soldier" && this.isEscortRoom()) {
            if (this.escortFailed) return;
            if (this.useEscortDeathSummary) {
                const story = this.run.story;
                const st = story.talents;
                const ranksCopy: Record<Talent, number> = {
                    vitality: st?.ranks.vitality ?? 0,
                    guard: st?.ranks.guard ?? 0,
                    stride: st?.ranks.stride ?? 0,
                    focus: st?.ranks.focus ?? 0,
                    push_force: st?.ranks.push_force ?? 0,
                    echo_wide: st?.ranks.echo_wide ?? 0,
                    lantern_pierce: st?.ranks.lantern_pierce ?? 0,
                    salvage: st?.ranks.salvage ?? 0,
                };
                let cleared = 0;
                const segKeys = ["escort1", "escort2", "escort3", "escort4", "escort5"];
                let si = 0;
                for (si = 0; si < segKeys.length; si++) {
                    if (story.segments[segKeys[si]] === true) {
                        cleared += 1;
                    }
                }
                this.escortFailed = true;
                this.escortFailedTicks = 0;
                this.projectiles = [];
                this.talentModalActive = false;
                this.craftBench.active = false;
                this.reloadT = 0;
                this.closeReloadPuzzle();
                this.gripping = false;
                this.escortSummary = {
                    roomKey: this.room.key,
                    attempt: st !== undefined ? Math.max(1, st.attempt) : 1,
                    seed: st !== undefined ? st.randomState : this.run.seed,
                    equippedWeapon: this.equippedWeapon,
                    segmentsCleared: cleared,
                    ranks: ranksCopy,
                };
                this.resetEscortAttempt();
                this.flashSet("折返山道 · 重整再赴", 2.0);
                this.log("男主线折返 · 展示小结");
                this.emit("campaignFailed", {
                    room: this.room.key, hp: 0, maxHp: this.maxHp,
                    reset: true, to: "north_road", route: this.storyRoute, summary: true,
                });
                return;
            }
            this.restartEscortRun();
            return;
        }
        const p = this.player;
        this.projectiles = [];
        this.hp = this.maxHp;
        this.invulnT = INVULN_RESPAWN_TICKS;
        this.reloadT = 0;
        this.closeReloadPuzzle();
        this.gripping = false;
        this.flashSet("被击倒 · 回到本段起点，破坏与拾取保留", 2.0);
        this.log("被击倒");
        p.x = this.room.minX + 90;
        p.y = 0;
        p.depth = 0;
        p.vx = 0;
        p.vy = 0;
        p.onGround = true;
        p.rollT = 0;
        this.partner.x = p.x - 50;
        this.partner.y = 0;
        this.partner.depth = 0;
        this.cam.x = p.x;
        let i = 0;
        for (i = 0; i < this.enemies.length; i++) {
            const e = this.enemies[i];
            if (!e.alive) {
                continue;
            }
            e.x = e.homeX === undefined ? e.x : e.homeX;
            if (e.homeDepth !== undefined) {
                e.depth = e.homeDepth;
            }
            e.vx = 0;
            e.depthSpeed = 0;
            e.knockVx = 0;
            e.attackPhase = "none";
            e.warnT = 0;
            e.fireCd = 40;
            e.swingT = 0;
            e.awake = false;
            resetNavState(e.nav);
        }
        resetNavState(this.partnerNav);
        this.emit("campaignFailed", { room: this.room.key, hp: 0, maxHp: this.maxHp });
    }

    /** 当前房是否是男主护送段（含新版连续北山道 north_road 与旧五段 escort1–5）。 */
    isEscortRoom(): boolean {
        return this.room.key === "north_road" || this.room.key.indexOf("escort") === 0;
    }

    /** 小结确认折筹重开本轮：north_road 在确认时执行轮次重置并回北山道起点。 */
    confirmEscortRestart(): boolean {
        if (!this.escortFailed) {
            return false;
        }
        if (this.room.key === "north_road") {
            this.resetEscortAttempt();
            this.requestRoom("north_road", "北山道折筹重开");
            return true;
        }
        this.requestRoom("north_road", "男主线失败重开");
        return true;
    }

    /** 主动重开本轮男主线肉鸽护送（供正式男主线 R / 暂停重开调用）。 */
    restartEscortRun(): void {
        this.resetEscortAttempt();
        this.requestRoom("north_road", "男主线失败重开");
    }

    /**
     * 男主线战斗死亡 / 主动重开本轮：回 north_road 重开本轮肉鸽护送。
     * 递增轮次并按基础种子派生新一轮随机种子；清材料、武器改制、已拾取物（含敌兵掉落）、
     * 护送破坏记录、分段完成标记与检查点快照；保留 soldier 路线、过门锁存与跨局通关档案。
     */
    private resetEscortAttempt(): void {
        const story = this.run.story;
        const inv = this.run.inventory;
        const prevAttempt = story.talents !== undefined ? Math.max(1, story.talents.attempt) : 1;
        const nextAttempt = prevAttempt + 1;
        const vitBonus = story.talents !== undefined ? (story.talents.ranks.vitality ?? 0) : 0;
        if (vitBonus > 0) {
            this.maxHp = Math.max(DEFAULT_SOLDIER_MAX_HP, this.maxHp - vitBonus);
            story.maxHp = this.maxHp;
        }
        story.talents = createStoryTalents(this.run.seed, nextAttempt);
        this.hp = this.maxHp;
        story.hp = this.maxHp;
        story.cp = undefined;
        this.checkpointSnap = undefined;
        story.carry = false;
        this.carryOn = false;
        story.craftedWeapon = "";
        this.equippedWeapon = "standard_gun";
        story.equippedWeapon = "standard_gun";
        story.escortDone = false;
        this.escortDone = false;
        story.segments = {};
        inv.wood = 0;
        inv.bell = 0;
        inv.scrap = 0;
        inv.wedge = 0;
        inv.ammo = 0;
        inv.quickbelt = 0;
        inv.shield = 0;
        inv.pass = 0;
        const taken = this.run.taken;
        const keys = Object.keys(taken);
        let i = 0;
        for (i = 0; i < keys.length; i++) {
            const k = keys[i];
            if (k.indexOf("nr_") === 0 || k.indexOf("north_road") === 0
                || k.indexOf("e2_") === 0 || k.indexOf("e3_") === 0 || k.indexOf("escort") === 0) {
                delete taken[k];
            }
        }
        const propKeys = Object.keys(this.run.props);
        for (i = 0; i < propKeys.length; i++) {
            const pk = propKeys[i];
            if (pk.indexOf("nr_") === 0 || pk.indexOf("keg_nr_") === 0
                || pk.indexOf("e1_") === 0 || pk.indexOf("e2_") === 0 || pk.indexOf("e3_") === 0
                || pk.indexOf("e4_") === 0 || pk.indexOf("e5_") === 0 || pk.indexOf("field_wedge_") === 0) {
                delete this.run.props[pk];
            }
        }
        this.projectiles = [];
        this.bracedShield = undefined;
        this.talentModalActive = false;
        this.run.joined = true;
        this.reloadT = 0;
        this.closeReloadPuzzle();
        this.gripping = false;
        this.sessionDirty = true;
        this.flashSet("重整启程 · 第" + nextAttempt + "轮护送", 2.0);
        this.log("男主线重开 · 第" + nextAttempt + "轮回 north_road");
        if (!this.useEscortDeathSummary) {
            this.emit("campaignFailed", {
                room: this.room.key, hp: 0, maxHp: this.maxHp,
                reset: true, to: "north_road", route: this.storyRoute, attempt: nextAttempt,
            });
        }
    }

    /** 引路灯铳的光晕：把命中点附近第二人镇住，推远下一发。 */
    private blindNearby(center: Enemy, radius: number, skipIndex: number): void {
        let i = 0;
        for (i = 0; i < this.enemies.length; i++) {
            if (i === skipIndex) {
                continue;
            }
            const e = this.enemies[i];
            if (!e.alive || Math.abs(e.x - center.x) > radius) {
                continue;
            }
            e.awake = true;
            e.fireCd = Math.max(e.fireCd ?? 0, 150);
            e.warnT = 0;
        }
    }

    private stepEnemies(dt: number, input: Input): void {
        let i = 0;
        for (i = 0; i < this.enemies.length; i++) {
            const e = this.enemies[i];
            if (e.hitT > 0) {
                e.hitT -= dt;
            }
        }
        if (this.coveredFlash > 0) {
            this.coveredFlash -= dt;
        }
        if (this.isCampaign || this.isCityExplore()) {
            this.stepCampaignEnemies(dt, input);
            return;
        }
        const nonCampWorld = this.npcNavWorld(true);
        for (i = 0; i < this.enemies.length; i++) {
            const e = this.enemies[i];
            e.vx = 0;
            e.depthSpeed = 0;
            if (e.alive && e.knockVx !== undefined && Math.abs(e.knockVx) > 2) {
                const resK = moveNpcX(nonCampWorld, e.x, e.y, e.depth ?? 0, e.w, e.h, ACTOR_DEPTH_HALF, e.knockVx * dt);
                e.x = resK.x;
                e.knockVx = resK.blocked ? 0 : e.knockVx * Math.max(0, 1 - dt * 11);
                if (Math.abs(e.knockVx) <= 4) {
                    e.knockVx = 0;
                }
            } else if (!e.alive) {
                e.knockVx = 0;
            }
        }
        // 只有城门守点期间与演练关第 2 节的演练火器手会开火；其余路段保留静止标靶。
        const tutorialGunnerActive = this.room.key === "tutorial" && !this.childMode && this.player.x >= 350 && this.player.x <= 780;
        if ((!this.isGateLike() || this.phase !== "gate-hold") && !tutorialGunnerActive) {
            if (this.projectiles.length > 0) {
                this.stepProjectiles(dt, input);
            }
            return;
        }
        for (i = 0; i < this.enemies.length; i++) {
            const e = this.enemies[i];
            if (!e.alive || (tutorialGunnerActive && e.kind !== "gunner")) {
                continue;
            }
            if (!tutorialGunnerActive && e.kind === "breaker") {
                this.stepBreaker(e, dt);
                continue;
            }
            if (!tutorialGunnerActive && e.kind === "shield") {
                this.stepShield(e, dt, input);
                continue;
            }
            const dx = this.player.x - e.x;
            if (Math.abs(dx) > 10) {
                e.facing = dx >= 0 ? 1 : -1;
            }
            if (!tutorialGunnerActive) {
                e.awake = true;
                this.stepGunnerTacticalMove(e, dt);
            }
            if (e.warnT > 0) {
                e.warnT -= 1;
                if (e.warnT <= 0) {
                    this.enemyFire(e, input, i);
                }
                continue;
            }
            if (e.fireCd > 0) {
                e.fireCd -= 1;
                if (e.fireCd <= 0) {
                    e.warnT = WARN_TICKS;
                }
            } else {
                // 刚出场（fireCd = 0）也要举一次枪，否则第一枪永远等不到。
                e.warnT = WARN_TICKS;
            }
        }
        if (!tutorialGunnerActive) {
            this.applyMeleeEnemySeparation(dt);
        }
        this.stepProjectiles(dt, input);
    }

    /** 城门/演练敌兵开火：射程内发射可见高速物理弹丸（掩体、残盾或翻滚无敌帧均可挡下/躲过）。 */
    private enemyFire(e: Enemy, _input: Input, enemyIndex: number = -1): void {
        const p = this.player;
        if (Math.abs(e.x - p.x) > ENEMY_RANGE) {
            this.flashSet("枪声响在远处", 0.4);
            e.fireCd = FIRE_COOLDOWN;
            return;
        }
        const idx = enemyIndex >= 0 ? enemyIndex : this.enemies.indexOf(e);
        this.spawnEnemyProjectile(e, idx, FIRE_COOLDOWN);
    }

    /** 贴着街垒/柜台这类一人高实体、且实体挡在来向上，才算掩体。 */
    private blockedByCover(enemy: Enemy, p: Actor): Box | undefined {
        const b = this.coverAt(p);
        if (b === undefined) {
            return undefined;
        }
        return this.coverGuardsFrom(b, p, enemy) ? b : undefined;
    }

    /** 被击倒：回绞盘，计时、敌兵、在飞弹丸、城门火药瓮和角色状态全部重来。 */
    private gateFailed(): void {
        const g = this.room.story === undefined ? undefined : this.room.story.gate;
        this.flashSet("被击倒 · 回绞盘，重新就位再守", 2.0);
        this.hp = this.gatePreviewHp > 0 ? this.gatePreviewHp : this.maxHp;
        this.gateWoundWarned = false;
        this.gateTick = 0;
        this.gateSpawned = 0;
        this.enemies = [];
        this.projectiles = [];
        this.resetGateKegs();
        this.gateFailCount += 1;
        // 回绞盘站位（118 是能贴住绞盘又站得下的点），并要求重新就位：不自动接着计时。
        this.player.x = this.ox + (g === undefined ? 118 : g.winchX);
        this.player.y = 0;
        this.player.vy = 0;
        this.player.depth = 0;
        this.player.depthSpeed = 0;
        this.player.onGround = true;
        this.player.crouch = false;
        this.player.h = SOLDIER_H;
        this.partner.x = this.ox + (g === undefined ? 900 : g.waitX);
        this.partner.y = 0;
        this.partner.vy = 0;
        this.partner.depth = 0;
        this.partner.depthSpeed = 0;
        this.partner.onGround = true;
        this.cam.x = this.player.x;
        this.phase = "gate-idle";
        this.phaseTick = 0;
        this.coverHug = false;
        this.coverBlocking = false;
        this.coverEntity = "";
        this.gateNeedConfirm = true;
        this.gateRestartArmed = false;
        this.emit("gateFailed", { failCount: this.gateFailCount, hp: 0, maxHp: this.maxHp });
    }

    /** 唯一的红布车落窝后，收起拱下铁栓并保存缝布回忆。 */
    private finishOutsideCart(): void {
        this.redCartMemoryT = 30;
        if (this.run.story !== undefined) {
            this.run.story.segments["outside_cart"] = true;
            this.run.story.segments["outside_memory"] = true;
        }
        this.sessionDirty = true;
        this.emit("storyBeat", { beat: "red_cart_memory", x: this.player.x, room: "outside", durationTicks: 30 });
    }

    private stepInteract(dt: number, input: Input): void {
        const p = this.player;
        this.redCartMemoryT = Math.max(0, this.redCartMemoryT - 1);
        const calmUsed = this.calmConsumed;
        this.calmConsumed = false;
        // 安抚从进入到第 59 拍占用动作：期间 E/D 不抓车、不推车、不转通用敲击。
        const calming = this.escort.state === "calming";
        this.focusCart = false;
        if (this.room.key === "outside") {
            this.focusCart = !calmUsed && !calming && this.cartHandleInReach(p);
        }
        // 安抚优先消费当拍 E：同一只 E 不再抓车把。
        if (!calmUsed && !calming) {
            this.stepCart(dt, input);
        }

        // E 先给安抚；同一只 E 不再触发敲木板。
        if (calmUsed) {
            this.flashSet("安抚 · 敲两下", 0.8);
        } else if (!calming && input.interact.pressed && !this.gripping
            && !(this.room.key === "tutorial" && this.childMode)
            && this.room.key !== "village" && this.room.key !== "tower"
            && !this.isPrologueLike() && !this.isGateLike() && this.room.key !== "museum") {
            if (this.knockT > 0) {
                this.knocks += 1;
            } else {
                this.knocks = 1;
            }
            this.emit("knock", { count: this.knocks, x: p.x, room: this.room.key });
            this.knockT = 1.2;
            if (this.knocks >= 2) {
                this.flashSet("敲两下", 0.8);
                this.knocks = 0;
            } else {
                this.flashSet("敲一下", 0.5);
            }
        } else if (this.knockT > 0) {
            this.knockT -= dt;
            if (this.knockT <= 0) {
                this.knocks = 0;
            }
        }

        // 本地检查点：小满或周戍踩到 kind 0 的标记就提交
        let i = 0;
        for (i = 0; i < this.room.marks.length; i++) {
            const m = this.room.marks[i];
            if (m.kind !== 0) {
                continue;
            }
            const subjects: Actor[] = [this.partner, this.player];
            let k = 0;
            for (k = 0; k < subjects.length; k++) {
                const s = subjects[k];
                if (!s.alive) {
                    continue;
                }
                const dx = s.x - m.x;
                const dy = s.y - m.y;
                if (dx * dx + dy * dy < 26 * 26 && this.checkpoint !== m.x) {
                    this.checkpoint = m.x;
                    this.checkpointCartAxle = this.cartAxle;
                    // 护送段：制前 / 制后各记一份库存、装备与背负，恢复时整份回滚。
                    if (this.isCampaign) {
                        this.captureCheckpoint(m.x);
                    }
                    if (this.room.cart.bodyW > 0) {
                        if (this.cartDocked) {
                            this.flashSet("检查点 · 车已落窝", 1.0);
                        } else {
                            this.flashSet("检查点 · 车还没到位", 1.0);
                        }
                    } else {
                        this.flashSet("检查点", 1.0);
                    }
                }
            }
        }

        this.checkCarryGate();
    }

    private bottleAimHeld(input: Input): boolean {
        return input.aim.held || (input.isKbmMode() && input.inside && input.fire.held);
    }

    /** 取消当帧立即收起预览，持续按住的瞄准键须松开后才能再次蓄力。 */
    cancelBottleAim(input?: Input): void {
        this.aimHold = 0;
        this.bottleAimX = -1;
        this.bottleAimCancelLatch = this.hasBottle && input !== undefined && this.bottleAimHeld(input);
    }

    bottleOnShelf(): boolean {
        return this.room.bottle !== undefined && !this.hasBottle && this.bottleFly === undefined && this.bottleLandT <= 0;
    }

    canPickUpBottle(): boolean {
        const bottle = this.room.bottle;
        if (bottle === undefined || !this.bottleOnShelf()) return false;
        const dx = this.player.x - bottle.x;
        const dy = this.player.y + this.player.h * 0.5 - bottle.y;
        const dz = this.player.depth;
        return dx * dx + dz * dz <= 53 * 53 && dx * dx + dy * dy < 56 * 56;
    }

    /** 村口：拾瓶、蓄力、投掷、拾荒者与通行线。 */
    private stepVillage(dt: number, input: Input): void {
        if (this.room.key !== "village" && !(this.room.key === "tutorial" && this.childMode)) {
            return;
        }
        const p = this.player;
        const scav = this.room.scavenger;

        // 点 E 拾瓶
        if (input.interact.pressed && this.canPickUpBottle()) {
            this.hasBottle = true;
            this.flashSet("拾起瓶子", 0.8);
        }

        // 按住 F（或键鼠模式下按住鼠标左键）瞄，松手才投；右键/取消键清零放弃投掷
        if (this.hasBottle) {
            const kbmMouseAim = input.isKbmMode() && input.inside;
            const rawAimHeld = this.bottleAimHeld(input);
            const rawAimReleased = input.aim.released || (kbmMouseAim && input.fire.released);
            if (input.bottleCanceled) {
                this.cancelBottleAim(input);
            } else if (this.bottleAimCancelLatch) {
                this.bottleAimCancelLatch = rawAimHeld;
            } else if (rawAimHeld) {
                this.aimHold += dt;
                if (this.aimHold > 1.2) {
                    this.aimHold = 1.2;
                }
                // 每拍刷新缓存：预览画的就是这个点，松手投的也是这个点。
                // 触屏且开启磁吸时，对 3D 空村小尺寸铁盆补充轻度落点磁吸，消除透视纵深偏差。
                let cached = this.bottleEnd();
                if (input.isTouchMode() && input.settings.aimAssist
                    && !cached.hitBasin && this.room.basinX !== undefined) {
                    const bx = this.room.basinX;
                    const dBasin = Math.sqrt((cached.x - bx) * (cached.x - bx) + (cached.depth - 18) * (cached.depth - 18));
                    if (dBasin <= 38) {
                        cached = { x: bx, y: 15, depth: 18, hitBasin: true };
                    }
                }
                this.bottleAimX = cached.x;
                this.bottleAimY = cached.y;
                this.bottleAimDepth = cached.depth;
                this.bottleAimHitBasin = cached.hitBasin;
            } else {
                if (rawAimReleased) {
                    if (this.aimHold < 0.12) {
                        this.flashSet(
                            input.isTouchMode()
                                ? "按住画面或「投瓶」拖瞄再松手"
                                : (input.isKbmMode() ? "按住 F 或左键瞄一下再松手" : "按住 F 瞄一下再松手"),
                            0.9,
                        );
                    } else {
                        const end = this.bottleAimX >= 0 ? {
                            x: this.bottleAimX, y: this.bottleAimY, depth: this.bottleAimDepth, hitBasin: this.bottleAimHitBasin,
                        } : this.bottleEnd();
                        this.throwBottle(end);
                    }
                }
                this.cancelBottleAim();
            }
        } else {
            this.aimHold = 0;
            this.bottleAimX = -1;
            this.bottleAimCancelLatch = false;
        }

        // 瓶子飞行：位置按出手时定下的解析轨迹走；t 到固定飞行时长、且在下降，
        // 才算瓶子触及落点表面。落点就是预览缓存的 (targetX, surfaceY)。
        const fly = this.bottleFly;
        if (fly !== undefined) {
            fly.t += dt;
            fly.x = fly.x0 + fly.vx * fly.t;
            fly.y = fly.y0 + fly.vy * fly.t - 0.5 * GRAVITY * fly.t * fly.t;
            const falling = fly.vy - GRAVITY * fly.t <= 0;
            if (fly.t >= BOTTLE_FLY_TIME && falling) {
                this.landBottle(fly);
            }
        }
        if (this.bottleLandT > 0) {
            this.bottleLandT -= dt;
        }

        if (scav !== undefined) {
            this.stepScav(dt, scav);
        }

        const line = this.room.passLine;
        if (line !== undefined && !this.passed && p.x >= line) {
            this.passed = true;
            this.flashSet("过了第一院 · 通行线 440", 1.4);
        }
        // 桌下听脚步：蹲在桌板投影下时，拾荒者的脚步会随距离变近或变远。
        const underTable = p.crouch && this.isUnderVillageTable(p);
        if (underTable) {
            this.footHintT -= 1;
            if (this.footHintT <= 0) {
                this.footHintT = 90;
                const sdx = this.scavX - p.x;
                const sdz = this.scavDepth - p.depth;
                const near = Math.sqrt(sdx * sdx + sdz * sdz) < 120;
                const walkingAway = this.scavState === "walk" && Math.abs(this.scavTargetX - p.x) >= 120;
                const heard = this.scavState === "chase" || (near && !walkingAway);
                this.flashSet(heard ? "桌下 · 脚步近了，别出声" : "桌下 · 脚步远了，趁现在钻", 1.2);
                this.emit("storyBeat", { beat: heard ? "footstep_near" : "footstep_far", x: p.x, room: "village" });
            }
        } else {
            this.footHintT = 0;
        }
        // 暗渠口：过了第一院、走到 560 就先给蹲下的提示，再钻出到林边。
        if (this.passed && !this.ditchHinted && p.x >= this.ox + 560) {
            this.ditchHinted = true;
            this.flashSet("暗渠口 · 面向后墙，蹲下向里走", 1.4);
            this.emit("storyBeat", { beat: "ditch", x: p.x, room: "village" });
        }
        // 暗渠口 560–640：站着过不去（院墙前必须蹲下从渠口钻入），与 3D 渠口几何同源。
        const inCulvert = p.x - p.w / 2 >= this.ox + CULVERT.left && p.x + p.w / 2 <= this.ox + CULVERT.right
            && p.depth >= CULVERT.front && p.onGround && p.y + p.h <= CULVERT.clearance;
        if (this.passed && inCulvert && p.crouch && this.wantRoom === "") {
            this.requestRoom("forest", "蹲下钻过暗渠");
            this.flashSet("钻进暗渠 · 北塔森林", 1.4);
        }
    }

    /** 准星点的世界坐标换算成「实际落点」：横向钳位在房间内（防投出屏外负坐标），纵向取该处地面。 */
    private bottleEnd(): BottlePoint {
        if (this.bottleMapper !== undefined) {
            const hit = this.bottleMapper(this.aimX, this.aimY);
            hit.x = Math.max(this.room.minX + 12, Math.min(this.room.maxX - 12, hit.x));
            return hit;
        }
        const aim = this.worldMapper !== undefined
            ? this.worldMapper(this.aimX, this.aimY)
            : screenToWorld(this.aimX, this.aimY, this.cam, this.view);
        const clampedX = Math.max(this.room.minX + 12, Math.min(this.room.maxX - 12, aim.x));
        const g = this.groundAt(clampedX, aim.y + 240, 3);
        return { x: clampedX, y: g, depth: 0 };
    }

    /** 固定飞行时间反解初速；终点就是准星指定的落点，预览与触地用同一套参数。 */
    private throwBottle(end: BottlePoint): void {
        const tx = end.x;
        const ty = end.y;
        const p = this.player;
        // 起点朝着目标出手：原地站着把瓶子扔到背后时，弧线不能从身体里穿过去。
        const dir = tx >= p.x ? 1 : -1;
        p.facing = dir;
        const x0 = p.x + dir * 10;
        const y0 = p.y + p.h * 0.7;
        this.bottleTargetX = tx;
        this.bottleTargetY = ty;
        this.bottleSurfaceY = ty;
        const vx = (tx - x0) / BOTTLE_FLY_TIME;
        const vy = (ty - y0 + 0.5 * GRAVITY * BOTTLE_FLY_TIME * BOTTLE_FLY_TIME) / BOTTLE_FLY_TIME;
        this.bottleFly = { x: x0, y: y0, x0: x0, y0: y0, vx: vx, vy: vy, t: 0, startDepth: p.depth, target: end };
        this.hasBottle = false;
        this.flashSet("投出", 0.4);
        this.emit("bottleThrown", {
            fromX: x0,
            fromY: y0,
            targetX: tx,
            targetY: ty,
            flightTicks: Math.round(BOTTLE_FLY_TIME * 60),
        });
    }

    /** 空村三材质落点判定：软土消音 / 铁盆双响加长驻留 / 砖地常规单响。 */
    private bottleSurfaceAt(x: number, hitBasin?: boolean): "soft" | "iron" | "brick" {
        if (this.room.softX !== undefined && Math.abs(x - this.room.softX) <= 34) {
            return "soft";
        }
        if (hitBasin ?? (this.room.basinX !== undefined && Math.abs(x - this.room.basinX) <= 24)) {
            return "iron";
        }
        return "brick";
    }

    /** 触地：只在这里派发一次声音事件，落点固定用预览缓存，并显式携带材质供前端分轨渲染。 */
    private landBottle(fly: { x: number; y: number; target: BottlePoint }): void {
        const x = this.bottleTargetX >= 0 ? this.bottleTargetX : fly.x;
        const y = this.bottleSurfaceY >= 0 ? this.bottleSurfaceY : fly.y;
        const s = this.room.scavenger;
        const surface = this.bottleSurfaceAt(x, fly.target.hitBasin);
        const effRange = s === undefined ? 0 : (surface === "iron" ? s.range * 1.25 : s.range);
        const heard = surface !== "soft" && s !== undefined && Math.abs(x - this.scavX) <= effRange;
        const stallTicks = s === undefined ? 0 : (surface === "iron" ? s.stallTicks + 90 : s.stallTicks);
        this.bottleFly = undefined;
        this.bottleTargetX = -1;
        this.bottleTargetY = 0;
        this.bottleSurfaceY = -1;
        this.bottleLandX = x;
        this.bottleLandY = y;
        this.bottleLandDepth = fly.target.depth;
        this.bottleLandSurface = surface;
        this.bottleLandT = 0.9;
        this.emit("bottleLanded", {
            x: x,
            y: y,
            surface: surface,
            heard: heard,
            resonance: surface === "iron",
            stallTicks: heard ? stallTicks : 0,
            scavState: this.scavState,
        });
        this.hearBottle(x, surface, fly.target.depth);
    }

    /** 落地才结算听觉：软土消音不惊动，砖面单响常规驻留，铁盆余振两响加长驻留。 */
    private hearBottle(x: number, surface: "soft" | "iron" | "brick" = "brick", landDepth: number = SCAVENGER_DEPTH): void {
        const s = this.room.scavenger;
        if (s === undefined) {
            return;
        }
        if (surface === "soft") {
            this.flashSet("落在软土 · 没出声", 0.8);
            return;
        }
        const effRange = surface === "iron" ? s.range * 1.25 : s.range;
        if (Math.abs(x - this.scavX) > effRange) {
            this.flashSet("落地 · 他没听见", 0.6);
            return;
        }
        // 陶瓶引开时一并清除追逐标记，避免 stepScav 与 stepScavChase 双状态机互相拉扯。
        this.scavChase = false;
        this.scavSee = 0;
        this.scavVx = 0;
        this.scavDepthSpeed = 0;
        this.scavState = "turn";
        this.scavT = s.hearTicks;
        resetNavState(this.scavNav);
        this.scavTargetX = surface === "iron" && this.room.basinX !== undefined ? this.room.basinX : x;
        if (Math.abs(this.scavTargetX - this.scavX) > 2) {
            this.scavDir = this.scavTargetX >= this.scavX ? 1 : -1;
        }
        // 避免把声源目标纵深定进后墙暗渠内（depth >= 30），铁盆取盆沿近侧，砖地钳在可走院坪内。
        const road = this.room.depth;
        const minD = road !== undefined ? road.min + 12 : -40;
        const maxD = Math.min(road !== undefined ? road.max - 12 : 40, CULVERT.front - 12);
        this.scavTargetDepth = surface === "iron"
            ? Math.max(minD, Math.min(maxD, 14))
            : Math.max(minD, Math.min(maxD, landDepth));
        this.scavStallBonus = surface === "iron" ? 90 : 0;
        this.flashSet(surface === "iron" ? "铁盆余振两响 · 他停下来细听" : "砖地一响 · 他转头", 1.1);
    }

    /** 拾荒者：巡逻 → 转头 18 拍 → 沿 3D 地面赶到落点 → 停 120 拍（铁盆 210 拍） → 走回巡逻段。 */
    private stepScav(dt: number, s: ScavSpec): void {
        // 追逐由 stepScavChase 单独推进；这里只管巡查与「听见后过去看看」。
        if (this.scavState === "chase") {
            return;
        }
        this.scavVx = 0;
        this.scavDepthSpeed = 0;
        if (this.scavState === "turn") {
            this.scavT -= 1;
            if (this.scavT <= 0) {
                this.scavState = "walk";
                resetNavState(this.scavNav);
            }
            return;
        }
        if (this.scavState === "walk") {
            const moved = this.moveNpcOnPlane(this.scavX, this.scavDepth, this.scavTargetX, this.scavTargetDepth, s.approachSpeed, dt, 14, 9, s.h, this.scavNav);
            this.scavX = moved.x;
            this.scavDepth = moved.depth;
            this.scavVx = moved.vx;
            this.scavDepthSpeed = moved.depthSpeed;
            if (moved.movedDirX !== 0) {
                this.scavDir = moved.movedDirX;
            }
            if (moved.arrived || moved.blockedHold) {
                this.scavState = "stall";
                this.scavT = s.stallTicks + this.scavStallBonus;
                this.scavStallBonus = 0;
                this.scavVx = 0;
                this.scavDepthSpeed = 0;
                resetNavState(this.scavNav);
                return;
            }
            return;
        }
        if (this.scavState === "stall") {
            this.scavT -= 1;
            if (this.scavT <= 0) {
                this.scavState = "back";
                resetNavState(this.scavNav);
            }
            return;
        }
        if (this.scavState === "back") {
            const homeX = Math.max(s.x0, Math.min(s.x1, this.scavX));
            const moved = this.moveNpcOnPlane(this.scavX, this.scavDepth, homeX, SCAVENGER_DEPTH, s.approachSpeed, dt, 14, 9, s.h, this.scavNav);
            this.scavX = moved.x;
            this.scavDepth = moved.depth;
            this.scavVx = moved.vx;
            this.scavDepthSpeed = moved.depthSpeed;
            if (moved.movedDirX !== 0) {
                this.scavDir = moved.movedDirX;
            }
            if (moved.arrived || moved.blockedHold) {
                if (moved.arrived) {
                    this.scavDepth = SCAVENGER_DEPTH;
                }
                this.scavState = "patrol";
                resetNavState(this.scavNav);
                return;
            }
            return;
        }
        const world = this.npcNavWorld(false);
        const prevX = this.scavX;
        const prevD = this.scavDepth;
        const resX = moveNpcX(world, this.scavX, 0, this.scavDepth, 28, s.h, 9, this.scavDir * s.patrolSpeed * dt);
        this.scavX = resX.x;
        if (resX.blocked || this.scavX >= s.x1) {
            if (this.scavX > s.x1) this.scavX = s.x1;
            this.scavDir = -1;
        } else if (this.scavX <= s.x0) {
            this.scavX = s.x0;
            this.scavDir = 1;
        }
        const depthBack = SCAVENGER_DEPTH - this.scavDepth;
        if (Math.abs(depthBack) > 0.5) {
            const maxD = s.patrolSpeed * 0.6 * dt;
            const resD = moveNpcDepth(world, this.scavX, 0, this.scavDepth, 28, s.h, 9, Math.max(-maxD, Math.min(maxD, depthBack)), 9);
            this.scavDepth = resD.depth;
        }
        this.scavVx = dt > 0 ? (this.scavX - prevX) / dt : 0;
        this.scavDepthSpeed = dt > 0 ? (this.scavDepth - prevD) / dt : 0;
    }

    /**
     * 车把：E 抓住，A/D 推拉，松手立即停；到端位写 dock。
     * 人跟着车把一起走，走不动就脱手。
     */
    private stepCart(dt: number, input: Input): void {
        const p = this.player;
        const c = this.room.cart;

        if (this.gripping) {
            if (!input.interact.held) {
                this.gripping = false;
                this.flashSet("松开车把", 0.4);
                return;
            }
        } else {
            if (!input.interact.pressed) {
                return;
            }
            if (!this.cartHandleInReach(p)) {
                return;
            }
            const track = c.depth ?? 0;
            if (this.limitDepth(p, track) !== track) {
                return;
            }
            p.depth = track;
            p.depthSpeed = 0;
            this.gripping = true;
            this.flashSet("握住车把", 0.4);
            return;
        }

        if (this.cartDocked) {
            return;
        }
        const dir = input.moveX;
        if (dir === 0) {
            return;
        }
        const lo = Math.min(c.startX, c.endX);
        const hi = Math.max(c.startX, c.endX);
        let next = this.cartAxle + dir * CART_SPEED * dt;
        if (next < lo) {
            next = lo;
        }
        if (next > hi) {
            next = hi;
        }
        const delta = next - this.cartAxle;
        if (delta === 0) {
            return;
        }
        this.cartAxle = next;
        p.x += delta;
        p.facing = dir > 0 ? 1 : -1;
        this.slideX(p, 0);
        if (Math.abs(p.x - (this.cartAxle + c.handleOffset)) > CART_REACH) {
            this.gripping = false;
            this.flashSet("跟不上了，脱手", 0.6);
            return;
        }
        if (Math.abs(this.cartAxle - c.endX) < 0.01) {
            this.cartDocked = true;
            this.gripping = false;
            this.emit("cartDocked", { axle: this.cartAxle, playerX: p.x, room: this.room.key });
            this.flashSet("车轮落窝", 1.2);
            if (this.room.key === "outside") {
                this.finishOutsideCart();
            }
        } else if (Math.abs(this.cartAxle - c.startX) < 0.01) {
            this.flashSet("车轮回到起点", 0.5);
        }
    }

    /**
     * 请求切房：模拟步只登记意图，真正的 ensurePlay 在 app 的步循环之后。
     * 事件让前端在切房前就能停掉旧房间的事件与音效。
     */
    private requestRoom(key: string, reason: string): void {
        // 一帧补跑多步时，出口条件会在每一步都成立。已有登记就不再发第二条，
        // 真正换实例由 app 的步循环后统一处理。
        if (this.wantRoom !== "") {
            return;
        }
        this.wantRoom = key;
        this.emit("roomChange", { from: this.room.key, to: key, reason: reason });
    }

    /**
     * 切场条件：检查站要车落窝且两人都在出口区；城外要洞后检查点已提交并再往右跨到 388。
     * D3 用明确的开发切场点，D4 再接墙根小路与地图加宽。
     */
    private checkCarryGate(): void {
        if (this.room.key === "checkpoint") {
            if (this.gateOpen && this.player.x >= this.ox + 900) {
                this.carryCartAxle = this.cartAxle;
                this.carryCartDocked = this.cartDocked;
                this.requestRoom("gate", "检查站出口");
                this.flashSet("出检查站 · 城门", 1.2);
            }
            return;
        }
        if (this.room.key === "outside") {
            // 跳越 380 检查点半径（26u）时兜底补记，避免越过洞后检查点后走到墙根终点却进不了村口。
            if (this.cartDocked && this.checkpoint < 380 && this.player.x >= this.ox + 380 && this.player.y <= 56) {
                this.checkpoint = 380;
                this.checkpointCartAxle = this.cartAxle;
                this.flashSet("检查点 · 车已落窝", 1.0);
            }
            // 周戍 88 高过不了 44 的拱，切场由被护送的小满触发。
            // D4 起 388 只是「进墙根小路」，要把 640 走完（石阶 700–820、塔灯 1120）才进村口。
            if (this.checkpoint >= 380 && this.player.x >= WALL_ROAD_END) {
                this.carryCartAxle = this.cartAxle;
                this.carryCartDocked = this.cartDocked;
                this.requestRoom("village", "墙根走完");
                this.flashSet("墙根走完 · 进村口", 1.2);
            }
        }
    }

    /** 点射：从枪口到准星拉一条线，命中最近的敌人；被实体挡住则打空。 */
    /** 把准星世界坐标换算成 aimX/aimY；只在回放与调试里用。 */
    aimAt(wx: number, wy: number): void {
        const s = worldToScreen(wx, wy, this.cam, this.view);
        this.aimX = s.x;
        this.aimY = s.y;
    }

    /** 准星真 3D 射线检测：返回当前屏幕准星命中的敌兵 / 火药陶瓮 / 掩体 / 地面及其遮挡与盾面状态。 */
    queryAimHit(sx?: number, sy?: number): AimHitQuery {
        const qx = sx === undefined ? this.aimX : sx;
        const qy = sy === undefined ? this.aimY : sy;
        const a = this.player;
        const AIM_TOL = 10;
        const KEG_HALF = 14 + AIM_TOL;
        const KEG_H = 34 + AIM_TOL;

        if (this.rayMapper !== undefined) {
            const r3 = this.rayMapper(qx, qy);
            const rLen = Math.sqrt(r3.dx * r3.dx + r3.dy * r3.dy + r3.dz * r3.dz);
            const dx = rLen > 1e-6 ? r3.dx / rLen : a.facing;
            const dy = rLen > 1e-6 ? r3.dy / rLen : 0;
            const dz = rLen > 1e-6 ? r3.dz / rLen : 0;

            let bestEnemyT = -1;
            let bestEnemyIdx = -1;
            let i = 0;
            for (i = 0; i < this.enemies.length; i++) {
                const e = this.enemies[i];
                if (!e.alive) {
                    continue;
                }
                const ez = e.depth ?? 0;
                const halfW = e.w * 0.5 + AIM_TOL;
                const halfD = ACTOR_DEPTH_HALF + AIM_TOL;
                const t = hitAABB3D(
                    r3.ox, r3.oy, r3.oz, dx, dy, dz,
                    e.x - halfW, e.x + halfW,
                    e.y - 4, e.y + e.h + AIM_TOL,
                    ez - halfD, ez + halfD,
                );
                if (t >= 0 && (bestEnemyT < 0 || t < bestEnemyT)) {
                    bestEnemyT = t;
                    bestEnemyIdx = i;
                }
            }

            let bestKegT = -1;
            let bestKegIdx = -1;
            for (i = 0; i < this.kegs.length; i++) {
                const k = this.kegs[i];
                if (k.exploded) {
                    continue;
                }
                const t = hitAABB3D(
                    r3.ox, r3.oy, r3.oz, dx, dy, dz,
                    k.x - KEG_HALF, k.x + KEG_HALF,
                    k.y - 4, k.y + KEG_H,
                    k.depth - KEG_HALF, k.depth + KEG_HALF,
                );
                if (t >= 0 && (bestKegT < 0 || t < bestKegT)) {
                    bestKegT = t;
                    bestKegIdx = i;
                }
            }

            const solid = this.raycastSolid3D(r3.ox, r3.oy, r3.oz, dx, dy, dz, 3000, true);
            const tSolid = solid.t;
            let tGround = -1;
            if (dy < -1e-4) {
                const tg = -r3.oy / dy;
                if (tg >= 0 && tg <= 3000) {
                    tGround = tg;
                }
            }

            // 选取镜头射线命中的最近有效目标（敌兵与火药瓮在未完全被前置实墙遮挡时优先锁定）
            const kegValid = bestKegIdx >= 0 && (tSolid < 0 || bestKegT <= tSolid + 14);
            const enemyValid = bestEnemyIdx >= 0 && (tSolid < 0 || bestEnemyT <= tSolid + 14);
            if (kegValid && (!enemyValid || bestKegT <= bestEnemyT)) {
                const k = this.kegs[bestKegIdx];
                const occluded = !this.isKegLineClear(bestKegIdx);
                return {
                    kind: "keg",
                    x: k.x,
                    y: k.y + 18,
                    depth: k.depth,
                    enemyIndex: -1,
                    kegIndex: bestKegIdx,
                    shieldBlocked: false,
                    occluded,
                    distance: bestKegT,
                };
            }
            if (enemyValid) {
                const e = this.enemies[bestEnemyIdx];
                const hx = r3.ox + dx * bestEnemyT;
                const hy = Math.max(e.y, Math.min(e.y + e.h, r3.oy + dy * bestEnemyT));
                const hz = e.depth ?? 0;
                const mx = a.x + (e.x >= a.x ? 8 : -8);
                const my = a.y + a.h * 0.72;
                const mz = a.depth;
                const mdx = e.x - mx;
                const mdy = hy - my;
                const mdz = hz - mz;
                const mDist = Math.sqrt(mdx * mdx + mdy * mdy + mdz * mdz);
                let occluded = false;
                if (this.reloadPendingEffect !== "light" && mDist > 4) {
                    const mWall = this.raycastSolid3D(mx, my, mz, mdx / mDist, mdy / mDist, mdz / mDist, mDist - 6, true);
                    occluded = mWall.t >= 0;
                }
                const fromFront = (a.x < e.x && (e.facing ?? -1) <= 0) || (a.x > e.x && (e.facing ?? 1) >= 0);
                const shieldBlocked = e.kind === "shield" && (e.shieldHp ?? 0) > 0 && fromFront && hy <= e.y + 64;
                return {
                    kind: "enemy",
                    x: hx,
                    y: hy,
                    depth: hz,
                    enemyIndex: bestEnemyIdx,
                    kegIndex: -1,
                    shieldBlocked,
                    occluded,
                    distance: bestEnemyT,
                };
            }
            if (tSolid >= 0 && (tGround < 0 || tSolid <= tGround)) {
                return {
                    kind: "solid",
                    x: r3.ox + dx * tSolid,
                    y: r3.oy + dy * tSolid,
                    depth: r3.oz + dz * tSolid,
                    enemyIndex: -1,
                    kegIndex: -1,
                    shieldBlocked: false,
                    occluded: false,
                    distance: tSolid,
                };
            }
            if (tGround >= 0) {
                return {
                    kind: "ground",
                    x: r3.ox + dx * tGround,
                    y: 0,
                    depth: r3.oz + dz * tGround,
                    enemyIndex: -1,
                    kegIndex: -1,
                    shieldBlocked: false,
                    occluded: false,
                    distance: tGround,
                };
            }
            return {
                kind: "none",
                x: r3.ox + dx * 700,
                y: Math.max(0, r3.oy + dy * 700),
                depth: r3.oz + dz * 700,
                enemyIndex: -1,
                kegIndex: -1,
                shieldBlocked: false,
                occluded: false,
                distance: 700,
            };
        }

        // 无 rayMapper 时的平面回退查询（供纯逻辑测试与旧前端兼容）
        const ox = a.x + a.facing * 8;
        const muzzleY = a.y + a.h * 0.72;
        const oy = muzzleY + a.depth * DEPTH_Y_SCALE;
        const aim = this.worldMapper !== undefined
            ? this.worldMapper(qx, qy)
            : screenToWorld(qx, qy, this.cam, this.view);
        let dx = aim.x - ox;
        let dy = aim.y - oy;
        const len = Math.sqrt(dx * dx + dy * dy);
        if (len < 0.001) {
            dx = a.facing;
            dy = 0;
        } else {
            dx /= len;
            dy /= len;
        }
        const ray: Ray = { x: ox, y: oy, dx, dy };
        const hitKeg = this.raycastKegsPlanar(ray);
        const hitEnemy = this.raycastEnemies(ray);
        if (hitKeg.t >= 0 && (hitEnemy.t < 0 || hitKeg.t <= hitEnemy.t)) {
            const k = this.kegs[hitKeg.index];
            return {
                kind: "keg",
                x: k.x,
                y: k.y + 18,
                depth: k.depth,
                enemyIndex: -1,
                kegIndex: hitKeg.index,
                shieldBlocked: false,
                occluded: !this.isKegLineClear(hitKeg.index),
                distance: hitKeg.t,
            };
        }
        if (hitEnemy.t >= 0) {
            const e = this.enemies[hitEnemy.index];
            const impactYWorld = Math.max(e.y, Math.min(e.y + e.h, oy + dy * hitEnemy.t - (e.depth ?? 0) * DEPTH_Y_SCALE));
            const fromFront = (a.x < e.x && dx > 0) || (a.x > e.x && dx < 0);
            const shieldBlocked = e.kind === "shield" && (e.shieldHp ?? 0) > 0 && fromFront && impactYWorld <= e.y + 64;
            return {
                kind: "enemy",
                x: ox + dx * hitEnemy.t,
                y: impactYWorld,
                depth: e.depth ?? 0,
                enemyIndex: hitEnemy.index,
                kegIndex: -1,
                shieldBlocked,
                occluded: !this.isEnemyLineClear(hitEnemy.index),
                distance: hitEnemy.t,
            };
        }
        return {
            kind: "none",
            x: aim.x,
            y: Math.max(0, aim.y - a.depth * DEPTH_Y_SCALE),
            depth: a.depth,
            enemyIndex: -1,
            kegIndex: -1,
            shieldBlocked: false,
            occluded: false,
            distance: len,
        };
    }

    /** 引爆第 kegIndex 个火药陶瓮：对半径 165u 范围内敌兵造成清场击倒/破盾震退并连锁波及周边破障与陶瓮。 */
    detonateKeg(kegIndex: number): boolean {
        const k = this.kegs[kegIndex];
        if (k === undefined || k.exploded) {
            return false;
        }
        k.exploded = true;
        this.run.props["keg_" + k.id] = { broken: true, hp: 0, wedge: false };
        const r = k.radius > 0 ? k.radius : POWDER_KEG_DEFAULT_RADIUS;
        const ky = k.y + 18;
        let killed = 0;
        let staggered = 0;
        let i = 0;
        for (i = 0; i < this.enemies.length; i++) {
            const e = this.enemies[i];
            if (!e.alive || e.kind === "target") {
                continue;
            }
            const dx = e.x - k.x;
            const dy = (e.y + e.h * 0.45) - ky;
            const dz = (e.depth ?? 0) - k.depth;
            const dist = Math.sqrt(dx * dx + dy * dy + dz * dz);
            if (dist > r) {
                continue;
            }
            const pushDir = dx >= 0 ? 1 : -1;
            if (e.kind === "shield" && (e.shieldHp ?? 0) > 0 && dist > r * 0.65) {
                e.shieldHp = 0;
                e.warnT = 0;
                e.attackPhase = "none";
                e.fireCd = 120;
                e.hitT = 0.45;
                this.applyEnemyKnockback(e, pushDir * 56, false);
                staggered += 1;
            } else {
                e.alive = false;
                e.hitT = 0.5;
                if (e.kind === "shield") {
                    e.shieldHp = 0;
                }
                this.applyEnemyKnockback(e, pushDir * 36, true);
                this.dropFor(e);
                killed += 1;
            }
        }
        // 同步炸裂近处可破坏木障
        for (i = 0; i < this.boxes.length; i++) {
            const b = this.boxes[i];
            if (b.breakable === undefined || b.broken === true || b.hidden === true) {
                continue;
            }
            const bcx = (b.x0 + b.x1) * 0.5;
            const bcy = (b.y0 + b.y1) * 0.5;
            const bcz = b.depth !== undefined ? (b.depth.min + b.depth.max) * 0.5 : k.depth;
            const bd = Math.sqrt((bcx - k.x) * (bcx - k.x) + (bcy - ky) * (bcy - ky) + (bcz - k.depth) * (bcz - k.depth));
            if (bd <= r * 0.78) {
                this.damageProp(b, 2);
            }
        }
        this.emit("kegExplode", {
            id: k.id,
            kegIndex,
            x: k.x,
            y: ky,
            depth: k.depth,
            radius: r,
            killed,
            staggered,
        });
        if (killed > 0) {
            this.flashSet("火药瓮引爆 · 炸倒 " + killed + " 名敌兵！", 1.2);
        } else if (staggered > 0) {
            this.flashSet("火药瓮引爆 · 震碎敌盾！", 1.1);
        } else {
            this.flashSet("火药瓮轰然引爆！", 0.9);
        }
        this.log("引爆火药瓮 " + k.id + " killed=" + killed);
        // 连锁引爆邻近火药瓮
        for (i = 0; i < this.kegs.length; i++) {
            const other = this.kegs[i];
            if (other.exploded) {
                continue;
            }
            const d = Math.sqrt(
                (other.x - k.x) * (other.x - k.x)
                + (other.y - k.y) * (other.y - k.y)
                + (other.depth - k.depth) * (other.depth - k.depth),
            );
            if (d <= r * 0.88) {
                this.detonateKeg(i);
            }
        }
        return true;
    }

    private shoot(a: Actor): void {
        if ((this.isCampaign || this.isCityExplore()) && this.reloadT > 0) {
            this.flashSet("装填中 · 等枪机复位", 0.35);
            return;
        }
        const rawEffect = this.consumeReloadEffect();
        const weaponFx = weaponEffectOf(this.equippedWeapon);
        const reloadEffect: ReloadEffect = rawEffect;

        // —— 真 3D 射线瞄准射击路径（挂接 rayMapper 后全面启用，彻底摆脱 DEPTH_Y_SCALE） ——
        if (this.rayMapper !== undefined) {
            const q = this.queryAimHit(this.aimX, this.aimY);
            const tx = q.x;
            const ty = q.y;
            const tz = q.depth;
            if (Math.abs(tx - a.x) > 2) {
                a.facing = tx >= a.x ? 1 : -1;
            }
            const mx = a.x + a.facing * 8;
            const my = a.y + a.h * 0.72;
            const mz = a.depth;
            const vdx = tx - mx;
            const vdy = ty - my;
            const vdz = tz - mz;
            const targetDist = Math.sqrt(vdx * vdx + vdy * vdy + vdz * vdz);
            const ux = targetDist > 0.001 ? vdx / targetDist : a.facing;
            const uy = targetDist > 0.001 ? vdy / targetDist : 0;
            const uz = targetDist > 0.001 ? vdz / targetDist : 0;
            const maxRayDist = Math.max(targetDist, 760);

            const wallHit = this.raycastSolid3D(mx, my, mz, ux, uy, uz, maxRayDist, true);
            const tWall = wallHit.t;

            // 若准星未直接锁中火药瓮/敌兵，检查枪口到目标连线上是否沿途穿过敌兵或火药瓮
            let hitKegIdx = q.kind === "keg" ? q.kegIndex : -1;
            let tKeg = hitKegIdx >= 0 ? targetDist : -1;
            let hitEnemyIdx = q.kind === "enemy" ? q.enemyIndex : -1;
            let tEnemy = hitEnemyIdx >= 0 ? targetDist : -1;

            if (hitKegIdx < 0 && hitEnemyIdx < 0) {
                const mKeg = this.raycastKegs3D(mx, my, mz, ux, uy, uz, maxRayDist, 10);
                const mEnemy = this.raycastEnemies3D(mx, my, mz, ux, uy, uz, maxRayDist, 10);
                if (mKeg.index >= 0 && (mEnemy.index < 0 || mKeg.t <= mEnemy.t)) {
                    hitKegIdx = mKeg.index;
                    tKeg = mKeg.t;
                } else if (mEnemy.index >= 0) {
                    hitEnemyIdx = mEnemy.index;
                    tEnemy = mEnemy.t;
                }
            }

            const oyLegacy = my + mz * DEPTH_Y_SCALE;
            this.applyFireDanger(mx);

            // 1. 火药陶瓮命中判定
            if (hitKegIdx >= 0 && (tWall < 0 || tKeg <= tWall + 6 || reloadEffect === "light")) {
                const k = this.kegs[hitKegIdx];
                const ix = k.x;
                const iyW = k.y + 18;
                const iz = k.depth;
                this.trace = {
                    x0: mx, y0: oyLegacy,
                    x1: ix, y1: iyW + iz * DEPTH_Y_SCALE,
                    hit: true,
                    z0: mz, z1: iz, y0World: my, y1World: iyW,
                };
                this.traceT = 0.12;
                this.detonateKeg(hitKegIdx);
                if (this.isCampaign || this.isCityExplore()) {
                    this.beginReload();
                }
                this.emit("shotResolved", {
                    hit: true,
                    enemyIndex: -1,
                    enemyX: -1,
                    kegHit: true,
                    kegId: k.id,
                    aimX: tx,
                    aimY: ty,
                    impactX: ix,
                    impactY: iyW + iz * DEPTH_Y_SCALE,
                    impactYWorld: iyW,
                    impactDepth: iz,
                });
                return;
            }

            // 2. 敌兵真 3D 命中判定（支持跨纵深与二楼高打低）
            const enemyHit = hitEnemyIdx >= 0 && (tWall < 0 || tEnemy <= tWall + 6 || reloadEffect === "light");
            if (enemyHit) {
                const e = this.enemies[hitEnemyIdx];
                const ix = q.kind === "enemy" ? tx : (mx + ux * tEnemy);
                const iyW = Math.max(e.y, Math.min(e.y + e.h, q.kind === "enemy" ? ty : (my + uy * tEnemy)));
                const iz = e.depth ?? 0;
                this.trace = {
                    x0: mx, y0: oyLegacy,
                    x1: ix, y1: iyW + iz * DEPTH_Y_SCALE,
                    hit: true,
                    z0: mz, z1: iz, y0World: my, y1World: iyW,
                };
                this.traceT = 0.12;
                const fromFront = (a.x < e.x && ux > 0) || (a.x > e.x && ux < 0);
                const shieldTopWorld = e.y + 64;
                if (e.kind === "shield" && (e.shieldHp ?? 0) > 0 && fromFront && iyW <= shieldTopWorld) {
                    const pushRank = this.talentRank("push_force");
                    const dmg = reloadEffect === "push" ? (2 + pushRank) : 1;
                    e.shieldHp = Math.max(0, (e.shieldHp ?? 0) - dmg);
                    e.hitT = 0.3;
                    if (reloadEffect === "push") {
                        const kb = 46 + 24 * pushRank;
                        this.applyEnemyKnockback(e, a.facing * kb, false);
                        if (pushRank > 0) {
                            this.staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, hitEnemyIdx);
                        }
                        this.emit("reloadApplied", { effect: "push", weapon: this.equippedWeapon, enemyX: e.x });
                        this.flashSet(e.shieldHp <= 0 ? "推退破盾！" : "推退震退持盾手", 0.9);
                    } else {
                        this.flashSet("盾面挡下 · 盾 " + e.shieldHp + "/" + (e.shieldHpMax ?? 2), 0.8);
                    }
                    this.emit("shotResolved", {
                        hit: true, enemyIndex: hitEnemyIdx, enemyX: e.x, aimX: tx, aimY: ty,
                        impactX: ix, impactY: iyW + iz * DEPTH_Y_SCALE, impactYWorld: iyW, impactDepth: iz, shield: true,
                    });
                    if (this.isCampaign || this.isCityExplore()) {
                        this.beginReload();
                    }
                    return;
                }
                e.alive = false;
                e.hitT = 0.4;
                this.flashSet("命中", 0.6);
                this.dropFor(e);
                const lpRank = this.talentRank("lantern_pierce");
                if (reloadEffect === "light" && (weaponFx === "light" || lpRank > 0)) {
                    const blindRadius = (weaponFx === "light" ? 160 : 110) + 50 * lpRank;
                    this.blindNearby(e, blindRadius, hitEnemyIdx);
                }
                if (reloadEffect === "push") {
                    const pushRank = this.talentRank("push_force");
                    this.applyEnemyKnockback(e, a.facing * (46 + 24 * pushRank), true);
                    if (pushRank > 0) {
                        this.staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, hitEnemyIdx);
                    }
                    this.emit("reloadApplied", { effect: "push", weapon: this.equippedWeapon, enemyX: e.x });
                } else if (reloadEffect === "echo") {
                    const echoRank = this.talentRank("echo_wide");
                    this.echoToSource(a, (weaponFx === "echo" ? 2 : 1) + echoRank, 60 + 30 * echoRank);
                    this.emit("reloadApplied", { effect: "echo", weapon: this.equippedWeapon, enemyX: e.x });
                } else if (reloadEffect === "light") {
                    this.emit("reloadApplied", { effect: "light", weapon: this.equippedWeapon, enemyX: e.x });
                }
                if (this.isCampaign || this.isCityExplore()) {
                    this.beginReload();
                }
                this.emit("shotResolved", {
                    hit: true,
                    enemyIndex: hitEnemyIdx,
                    enemyX: e.x,
                    aimX: tx,
                    aimY: ty,
                    impactX: ix,
                    impactY: iyW + iz * DEPTH_Y_SCALE,
                    impactYWorld: iyW,
                    impactDepth: iz,
                });
                return;
            }

            // 3. 命中可破坏木障或打空
            const tMiss = tWall >= 0 ? tWall : Math.min(targetDist, 700);
            const ix = mx + ux * tMiss;
            const iyW = Math.max(0, my + uy * tMiss);
            const iz = mz + uz * tMiss;
            this.trace = {
                x0: mx, y0: oyLegacy,
                x1: ix, y1: iyW + iz * DEPTH_Y_SCALE,
                hit: false,
                z0: mz, z1: iz, y0World: my, y1World: iyW,
            };
            this.traceT = 0.12;
            if (wallHit.box !== undefined && wallHit.box.breakable !== undefined) {
                this.damageProp(wallHit.box, 1);
            } else {
                this.flashSet("打空", 0.35);
            }
            if (this.isCampaign || this.isCityExplore()) {
                this.beginReload();
            }
            this.emit("shotResolved", {
                hit: false,
                enemyIndex: -1,
                enemyX: -1,
                aimX: tx,
                aimY: ty,
                impactX: ix,
                impactY: iyW + iz * DEPTH_Y_SCALE,
                impactYWorld: iyW,
                impactDepth: iz,
            });
            return;
        }

        // —— 无 rayMapper 时的平面目标点回退路径（保持纯逻辑回放与既有测试 100% 兼容） ——
        const ox = a.x + a.facing * 8;
        const muzzleY = a.y + a.h * 0.72;
        const oy = muzzleY + a.depth * DEPTH_Y_SCALE;
        const aim = this.worldMapper !== undefined
            ? this.worldMapper(this.aimX, this.aimY)
            : screenToWorld(this.aimX, this.aimY, this.cam, this.view);
        let dx = aim.x - ox;
        let dy = aim.y - oy;
        const len = Math.sqrt(dx * dx + dy * dy);
        if (len < 0.001) {
            dx = a.facing;
            dy = 0;
        } else {
            dx = dx / len;
            dy = dy / len;
        }
        if (dx !== 0) {
            a.facing = dx > 0 ? 1 : -1;
        }

        const ray = { x: ox, y: oy, dx, dy };
        const hitKeg = this.raycastKegsPlanar(ray);
        const hitEnemy = this.raycastEnemies(ray);
        const tEnemy = hitEnemy.t;
        const useKeg = hitKeg.t >= 0 && (tEnemy < 0 || hitKeg.t <= tEnemy);
        const targetDistPlanar = useKeg ? hitKeg.t : tEnemy;
        const targetDepth = useKeg
            ? this.kegs[hitKeg.index].depth
            : (tEnemy > 0.001 ? (this.enemies[hitEnemy.index].depth ?? 0) : a.depth);
        const dDepth = targetDistPlanar > 0.001 ? (targetDepth - a.depth) / targetDistPlanar : 0;
        const solid = this.raycastSolid({ ...ray, y: muzzleY, dy: dy - dDepth * DEPTH_Y_SCALE, depth: a.depth, dDepth });
        const tWall = solid.t;

        if (useKeg && (tWall < 0 || hitKeg.t <= tWall || reloadEffect === "light")) {
            const k = this.kegs[hitKeg.index];
            const iyW = k.y + 18;
            this.trace = {
                x0: ox, y0: oy,
                x1: k.x, y1: iyW + k.depth * DEPTH_Y_SCALE,
                hit: true,
                z0: a.depth, z1: k.depth, y0World: muzzleY, y1World: iyW,
            };
            this.traceT = 0.12;
            this.applyFireDanger(ox);
            this.detonateKeg(hitKeg.index);
            if (this.isCampaign || this.isCityExplore()) {
                this.beginReload();
            }
            this.emit("shotResolved", {
                hit: true, enemyIndex: -1, enemyX: -1, kegHit: true, kegId: k.id,
                aimX: aim.x, aimY: aim.y,
                impactX: k.x, impactY: iyW + k.depth * DEPTH_Y_SCALE, impactYWorld: iyW, impactDepth: k.depth,
            });
            return;
        }

        const hit = tEnemy >= 0 && (tWall < 0 || tEnemy <= tWall || reloadEffect === "light");
        const t = hit ? tEnemy : (tWall >= 0 ? tWall : 700);
        const endZ = a.depth + dDepth * t;
        const endYWorld = Math.max(0, oy + dy * t - endZ * DEPTH_Y_SCALE);

        this.trace = {
            x0: ox, y0: oy, x1: ox + dx * t, y1: oy + dy * t, hit: hit,
            z0: a.depth, z1: endZ, y0World: muzzleY, y1World: endYWorld,
        };
        this.traceT = 0.12;
        this.applyFireDanger(ox);
        if (hit) {
            const i = hitEnemy.index;
            const e = this.enemies[i];
            const impactY = oy + dy * tEnemy;
            const fromFront = (a.x < e.x && dx > 0) || (a.x > e.x && dx < 0);
            const shieldTop = e.y + (e.depth ?? 0) * DEPTH_Y_SCALE + 64;
            if (e.kind === "shield" && (e.shieldHp ?? 0) > 0 && fromFront && impactY <= shieldTop) {
                const pushRank = this.talentRank("push_force");
                const dmg = reloadEffect === "push" ? (2 + pushRank) : 1;
                e.shieldHp = Math.max(0, (e.shieldHp ?? 0) - dmg);
                e.hitT = 0.3;
                if (reloadEffect === "push") {
                    const kb = 46 + 24 * pushRank;
                    this.applyEnemyKnockback(e, a.facing * kb, false);
                    if (pushRank > 0) {
                        this.staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i);
                    }
                    this.emit("reloadApplied", { effect: "push", weapon: this.equippedWeapon, enemyX: e.x });
                    this.flashSet(e.shieldHp <= 0 ? "推退破盾！" : "推退震退持盾手", 0.9);
                } else {
                    this.flashSet("盾面挡下 · 盾 " + e.shieldHp + "/" + (e.shieldHpMax ?? 2), 0.8);
                }
                this.emit("shotResolved", {
                    hit: true, enemyIndex: i, enemyX: e.x, aimX: aim.x, aimY: aim.y,
                    impactX: ox + dx * t, impactY: oy + dy * t, impactYWorld: endYWorld, impactDepth: e.depth ?? 0, shield: true,
                });
                this.beginReload();
                return;
            }
            e.alive = false;
            e.hitT = 0.4;
            this.flashSet("命中", 0.6);
            this.dropFor(e);
            const lpRank = this.talentRank("lantern_pierce");
            if (reloadEffect === "light" && (weaponFx === "light" || lpRank > 0)) {
                const blindRadius = (weaponFx === "light" ? 160 : 110) + 50 * lpRank;
                this.blindNearby(e, blindRadius, i);
            }
            if (reloadEffect === "push") {
                const pushRank = this.talentRank("push_force");
                this.applyEnemyKnockback(e, a.facing * (46 + 24 * pushRank), true);
                if (pushRank > 0) {
                    this.staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i);
                }
                this.emit("reloadApplied", { effect: "push", weapon: this.equippedWeapon, enemyX: e.x });
            } else if (reloadEffect === "echo") {
                const echoRank = this.talentRank("echo_wide");
                this.echoToSource(a, (weaponFx === "echo" ? 2 : 1) + echoRank, 60 + 30 * echoRank);
                this.emit("reloadApplied", { effect: "echo", weapon: this.equippedWeapon, enemyX: e.x });
            } else if (reloadEffect === "light") {
                this.emit("reloadApplied", { effect: "light", weapon: this.equippedWeapon, enemyX: e.x });
            }
        } else if (solid.box !== undefined && solid.box.breakable !== undefined) {
            this.damageProp(solid.box, 1);
        } else {
            this.flashSet("打空", 0.35);
        }
        if (this.isCampaign || this.isCityExplore()) {
            this.beginReload();
        }
        this.emit("shotResolved", {
            hit: hit,
            enemyIndex: hit ? hitEnemy.index : -1,
            enemyX: hit ? this.enemies[hitEnemy.index].x : -1,
            aimX: aim.x,
            aimY: aim.y,
            impactX: ox + dx * t,
            impactY: oy + dy * t,
            impactYWorld: endYWorld,
            impactDepth: endZ,
        });
    }

    /** 「劲推」震荡波：将命中点周边敌兵震退并压缓其下一次举铳。 */
    private staggerNearby(center: Enemy, radius: number, delayTicks: number, skipIndex: number): void {
        let i = 0;
        for (i = 0; i < this.enemies.length; i++) {
            if (i === skipIndex) {
                continue;
            }
            const e = this.enemies[i];
            if (!e.alive || Math.abs(e.x - center.x) > radius) {
                continue;
            }
            e.warnT = 0;
            e.attackPhase = "none";
            e.fireCd = Math.max(e.fireCd ?? 0, delayTicks);
            const pushDir = e.x >= center.x ? 1 : -1;
            this.applyEnemyKnockback(e, pushDir * 22, false);
        }
    }

    /** 把一次开火派发成危险事件；是否真的吓到她由 childExposed 判。 */
    private applyFireDanger(shotX: number): void {
        const isStorySc = (this.isCampaign && this.run.joined
            && (this.room.campaign?.chapter === "S" || this.room.campaign?.chapter === "C"))
            || (this.isCityExplore() && this.run.joined);
        if ((this.room.key !== "checkpoint" && !isStorySc) || !this.partner.alive) {
            return;
        }
        let dangerX = shotX;
        let best = -1;
        let bestD = 1e9;
        let i = 0;
        for (i = 0; i < this.enemies.length; i++) {
            const e = this.enemies[i];
            if (!e.alive) {
                continue;
            }
            const d = Math.abs(e.x - this.partner.x);
            if (d < bestD) {
                bestD = d;
                best = i;
            }
        }
        if (best >= 0) {
            dangerX = this.enemies[best].x;
        }
        // S1–C2 战役房仅在近距交火波及小满身侧（<260）时累积惊惧，避免远距对射频繁打断节奏。
        if (isStorySc && Math.abs(dangerX - this.partner.x) > 260) {
            return;
        }
        const exposed = this.childExposed(dangerX);
        const shelter = exposed
            ? findCoverShelterPoint(
                this.npcNavWorld(false),
                this.partner.x,
                this.partner.depth,
                dangerX,
                CHILD_W * 0.5,
                ACTOR_DEPTH_HALF,
                CHILD_H,
                360,
            )
            : undefined;
        const before = this.escort.fear;
        const dangerId = this.nextDangerId;
        const after = this.escort.applyDanger(dangerId, exposed, this.partner.x, this.partner.depth, shelter);
        this.nextDangerId += 1;
        this.emit("fearChanged", { fear: after, max: FEAR_MAX, exposed: exposed, dangerId: dangerId });
        if (after > before) {
            this.flashSet(`小满受惊 ${after}/${FEAR_MAX}`, 1.0);
        } else if (!exposed) {
            this.flashSet("枪声没够到她", 0.5);
        }
    }

    /** 有效危险：动态按当前活跃交火区与 3D 掩体判定（修复原硬编码 checkpoint 坐标 Bug）。 */
    private childExposed(dangerX: number): boolean {
        const c = this.partner;
        if (!c.alive) {
            return false;
        }
        // 旧 checkpoint 专用兼容段保持原验收边界
        if (this.room.key === "checkpoint") {
            if (c.x > this.ox + 240 && c.x < this.ox + 340 &&
                this.boxes.some(b => b.x0 === this.ox + 240 && overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF))) {
                return false;
            }
            if (c.x < this.ox + 380 || c.x > this.ox + 560) {
                return false;
            }
            const toDangerCp = dangerX - c.x;
            const toPlayerCp = this.player.x - c.x;
            if (toDangerCp * toPlayerCp > 0 && Math.abs(toPlayerCp) < Math.abs(toDangerCp) &&
                inReachDepth(this.player.depth, c.depth)) {
                return false;
            }
            return true;
        }
        // 现代 3D 战役与无缝夜城：交火距离 > 280u 或有有效 3D 掩体/周戍挡在威胁来向上均不算暴露
        const distToDanger = Math.abs(dangerX - c.x);
        if (distToDanger > 280) {
            return false;
        }
        const threatRight = dangerX >= c.x;
        let i = 0;
        for (i = 0; i < this.boxes.length; i++) {
            const b = this.boxes[i];
            if (b.broken === true || b.hidden === true || b.passable === true) {
                continue;
            }
            if ((b.y1 - b.y0) < 32 || b.y0 > 12) {
                continue;
            }
            if (!overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF + 4)) {
                continue;
            }
            const edge = threatRight ? b.x0 : b.x1;
            const between = threatRight
                ? (edge >= c.x - 6 && edge <= dangerX && edge - c.x <= 72)
                : (edge <= c.x + 6 && edge >= dangerX && c.x - edge <= 72);
            if (between) {
                return false;
            }
        }
        const toDanger = dangerX - c.x;
        const toPlayer = this.player.x - c.x;
        if (toDanger * toPlayer > 0 && Math.abs(toPlayer) < Math.abs(toDanger) &&
            inReachDepth(this.player.depth, c.depth)) {
            return false;
        }
        return true;
    }

    /** 真 3D 射线对场景实体盒求交（z = depth；用于真 3D 瞄准、敌兵 LOS 与物理弹丸碰撞）。 */
    private raycastSolid3D(
        ox: number,
        oy: number,
        oz: number,
        dx: number,
        dy: number,
        dz: number,
        maxDist: number = 2000,
        ignoreBracedShield: boolean = true,
    ): { t: number; box?: Box } {
        let best = -1;
        let bestBox: Box | undefined = undefined;
        let i = 0;
        for (i = 0; i < this.boxes.length; i++) {
            const b = this.boxes[i];
            if (b.broken === true || b.hidden === true || b.passable === true) {
                continue;
            }
            if (ignoreBracedShield && b.id === "braced_shield") {
                continue;
            }
            const z0 = b.depth !== undefined ? b.depth.min : -1e6;
            const z1 = b.depth !== undefined ? b.depth.max : 1e6;
            const t = hitAABB3D(ox, oy, oz, dx, dy, dz, b.x0, b.x1, b.y0, b.y1, z0, z1);
            if (t > 2 && t <= maxDist && (best < 0 || t < best)) {
                best = t;
                bestBox = b;
            }
        }
        return { t: best, box: bestBox };
    }

    /** 真 3D 射线对存活敌兵 3D AABB 求交（带友好宽容半径 tol）。 */
    private raycastEnemies3D(
        ox: number,
        oy: number,
        oz: number,
        dx: number,
        dy: number,
        dz: number,
        maxDist: number,
        tol: number = 10,
    ): { t: number; index: number } {
        let best = -1;
        let bestI = -1;
        let i = 0;
        for (i = 0; i < this.enemies.length; i++) {
            const e = this.enemies[i];
            if (!e.alive) {
                continue;
            }
            const ez = e.depth ?? 0;
            const t = hitAABB3D(
                ox, oy, oz, dx, dy, dz,
                e.x - e.w * 0.5 - tol, e.x + e.w * 0.5 + tol,
                e.y - 4, e.y + e.h + tol,
                ez - ACTOR_DEPTH_HALF - tol, ez + ACTOR_DEPTH_HALF + tol,
            );
            if (t >= 0 && t <= maxDist && (best < 0 || t < best)) {
                best = t;
                bestI = i;
            }
        }
        return { t: best, index: bestI };
    }

    /** 真 3D 射线对未引爆火药陶瓮 3D AABB 求交（带友好宽容半径 tol）。 */
    private raycastKegs3D(
        ox: number,
        oy: number,
        oz: number,
        dx: number,
        dy: number,
        dz: number,
        maxDist: number,
        tol: number = 10,
    ): { t: number; index: number } {
        let best = -1;
        let bestI = -1;
        const half = 14 + tol;
        const kh = 34 + tol;
        let i = 0;
        for (i = 0; i < this.kegs.length; i++) {
            const k = this.kegs[i];
            if (k.exploded) {
                continue;
            }
            const t = hitAABB3D(
                ox, oy, oz, dx, dy, dz,
                k.x - half, k.x + half,
                k.y - 4, k.y + kh,
                k.depth - half, k.depth + half,
            );
            if (t >= 0 && t <= maxDist && (best < 0 || t < best)) {
                best = t;
                bestI = i;
            }
        }
        return { t: best, index: bestI };
    }

    /** 平面回退模式对未引爆火药陶瓮求交（无 rayMapper 时仍可打爆火药瓮）。 */
    private raycastKegsPlanar(ray: Ray): { t: number; index: number } {
        let best = -1;
        let bestI = -1;
        let i = 0;
        for (i = 0; i < this.kegs.length; i++) {
            const k = this.kegs[i];
            if (k.exploded) {
                continue;
            }
            const y = k.y + k.depth * DEPTH_Y_SCALE;
            const t = hitBox(ray, { x0: k.x - 18, x1: k.x + 18, y0: y, y1: y + 38 });
            if (t >= 0 && (best < 0 || t < best)) {
                best = t;
                bestI = i;
            }
        }
        return { t: best, index: bestI };
    }

    /** 对准画面上的角色，包括站在不同纵深的目标。 */
    private raycastEnemies(ray: Ray): { t: number; index: number } {
        let best = -1;
        let bestI = -1;
        for (let i = 0; i < this.enemies.length; i++) {
            const e = this.enemies[i];
            if (!e.alive) {
                continue;
            }
            const y = e.y + (e.depth ?? 0) * DEPTH_Y_SCALE;
            const t = hitBox(ray, { x0: e.x - e.w / 2, x1: e.x + e.w / 2, y0: y, y1: y + e.h });
            if (t >= 0 && (best < 0 || t < best)) {
                best = t;
                bestI = i;
            }
        }
        return { t: best, index: bestI };
    }

    private raycastWorld(ray: Ray): number {
        return this.raycastSolid(ray).t;
    }

    /** 命中最近的实体，并把那件实体带回来，供破坏与挡弹归属。 */
    private raycastSolid(ray: Ray): { t: number; box?: Box } {
        let best = -1;
        let bestBox: Box | undefined = undefined;
        for (const box of this.boxes) {
            if (box.broken === true || box.hidden === true) {
                continue;
            }
            // 2.5D：挡弹判定交给 hitBox 做完整三轴求交（含纵深区间）。
            // 不能在这里只拿射线起点档位做前置过滤：射线从近侧档打向远侧档时，
            // 起点与挡物档位不重叠、但射线末端真实穿过挡物，提前 continue 会漏挡。
            const t = hitBox(ray, box);
            // 起点已经落在挡物内部（贴身开火）不算遮挡，否则会把自己站的那块板当墙。
            if (t > 2 && (best < 0 || t < best)) {
                best = t;
                bestBox = box;
            }
        }
        if (ray.dy < 0) {
            const t = -ray.y / ray.dy;
            if (t >= 0 && (best < 0 || t < best)) {
                best = t;
                bestBox = undefined;
            }
        }
        return { t: best, box: bestBox };
    }

    /** 命中敌人后的掉落：盾完整掉残盾，破障手掉木楔，火器手掉弹包。 */
    private dropFor(e: Enemy): void {
        if ((!this.isCampaign && !this.isCityExplore()) || e.drop === undefined || e.drop === "none") {
            return;
        }
        if (e.drop === "shield" && (e.shieldHp ?? 0) <= 0) {
            return;
        }
        const label = e.drop === "shield" ? "残盾" : (e.drop === "wedge" ? "木楔" : (e.drop === "ammo" ? "备用弹包" : e.drop));
        this.pickups.push({
            id: this.room.key + "_drop_" + (e.squad ?? 0), kind: e.drop, x: e.x, y: e.y,
            depth: e.depth, label: label + " ×1",
        });
        this.log("掉落 " + label);
    }

    /** 破坏物掉血；归零就同拍撤掉碰撞、遮挡与挡弹。 */
    private damageProp(b: Box, amount: number): void {
        if (b.breakable === undefined || b.broken === true) {
            return;
        }
        b.breakable.hp -= amount;
        if (b.breakable.hp > 0) {
            if (b.id !== undefined) {
                const state = this.run.props[b.id] ?? { broken: false, hp: 0, wedge: false };
                state.hp = b.breakable.hp;
                this.run.props[b.id] = state;
            }
            this.flashSet(b.breakable.kind === "thin_wood" ? "薄木挡裂开 · 再一下" : "围挡松了 · 再一下", 0.9);
            this.emit("propBroken", { id: b.id ?? "", phase: "crack", hp: b.breakable.hp, x: b.x0 });
            return;
        }
        b.broken = true;
        for (const other of this.boxes) {
            if (other.id !== undefined && other.id === b.id) {
                other.broken = true;
            }
        }
        this.run.props[b.id ?? ""] = { broken: true, hp: 0, wedge: false };
        this.flashSet(b.breakable.kind === "thin_wood" ? "薄木挡碎了 · 通路打开" : "空筐散了 · 短口打开", 1.2);
        this.log("破坏 " + (b.id ?? "") + " " + b.breakable.kind);
        this.emit("propBroken", { id: b.id ?? "", phase: "broken", hp: 0, x: b.x0 });
    }

    /** 地面前后位移；有体积的道具拦住穿入，纯装饰和单向平台放行。 */
    private slideDepth(a: Actor, distance: number): void {
        a.depth = this.limitDepth(a, a.depth + distance);
    }

    private limitDepth(a: Actor, target: number): number {
        const road = this.room.depth;
        if (road === undefined || target === a.depth) {
            return a.depth;
        }
        let next = Math.max(road.min, Math.min(road.max, target));
        const half = a.w / 2;
        for (const b of this.boxes) {
            const footprint = b.depth;
            if (footprint === undefined || b.passable === true ||
                b.broken === true || b.hidden === true || b.soft === true ||
                a.x + half <= b.x0 || a.x - half >= b.x1 ||
                a.y + a.h <= b.y0 + 0.001 || a.y >= b.y1 - 0.001) {
                continue;
            }
            const front = footprint.min - ACTOR_DEPTH_HALF;
            const back = footprint.max + ACTOR_DEPTH_HALF;
            if (a.depth <= front && next > front) {
                next = front;
            } else if (a.depth >= back && next < back) {
                next = back;
            }
        }
        return next;
    }

    /** 城外低拱中仍被车底挡栓占据的世界矩形。车轮落窝后挡栓收起。 */
    cartLatchBounds(): Rect.Type | undefined {
        if (this.room.key !== "outside" || this.cartDocked) return undefined;
        const arch = this.room.arch;
        const halfWidth = this.room.cart.bodyW / 2;
        const left = Math.max(arch.x0, this.room.cart.startX - halfWidth);
        const right = Math.min(arch.x1, this.room.cart.startX + halfWidth);
        return right > left ? Rect(left, arch.y, right - left, arch.h) : undefined;
    }

    /** 水平位移 + 实体/拱洞阻挡。 */
    private slideX(a: Actor, dx: number): void {
        let nx = a.x + dx;
        const half = a.w / 2;
        const room = this.room;
        nx = Math.max(room.minX + half, Math.min(room.maxX - half, nx));
        let i = 0;
        for (i = 0; i < this.boxes.length; i++) {
            const b = this.boxes[i];
            if (b.passable === true || b.broken === true || b.hidden === true || b.soft === true) {
                continue;
            }
            if (!overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF)) {
                continue;
            }
            if (a.y + a.h <= b.y0 + 0.001 || a.y >= b.y1 - 0.001) {
                continue;
            }
            if (nx + half > b.x0 && nx - half < b.x1) {
                if (a.x <= b.x0) {
                    nx = b.x0 - half;
                } else if (a.x >= b.x1) {
                    nx = b.x1 + half;
                } else {
                    const canEscapeLeft = b.x0 - half >= room.minX;
                    const canEscapeRight = b.x1 + half <= room.maxX;
                    const preferLeft = canEscapeLeft && (!canEscapeRight || a.x < (b.x0 + b.x1) * 0.5);
                    const movingOut = (preferLeft && dx < 0) || (!preferLeft && canEscapeRight && dx > 0);
                    if (!movingOut) {
                        nx = a.x;
                    }
                }
            }
        }
        const latch = this.cartLatchBounds();
        if (latch !== undefined && a.y < latch.y + latch.height - 0.001
            && overlapsDepth(a.depth, OUTSIDE_ARCH_OPEN_DEPTH, ACTOR_DEPTH_HALF)
            && nx + half > latch.x && nx - half < latch.x + latch.width) {
            if (a.x <= latch.x) {
                nx = latch.x - half;
            } else if (a.x >= latch.x + latch.width) {
                nx = latch.x + latch.width + half;
            } else {
                const canEscapeLeft = latch.x - half >= room.minX;
                const canEscapeRight = latch.x + latch.width + half <= room.maxX;
                const preferLeft = canEscapeLeft && (!canEscapeRight || a.x < latch.x + latch.width * 0.5);
                const movingOut = (preferLeft && dx < 0) || (!preferLeft && canEscapeRight && dx > 0);
                if (!movingOut) {
                    nx = a.x;
                }
            }
        }
        a.x = nx;
    }

    /** 垂直位移：重力、落地、撞头（玩家启用 B 档变高短跳 / 顶点微滞空 / 利落下落加速）。 */
    private fallY(a: Actor, dt: number, usePlayerFeel?: boolean): void {
        let gMul = 1.0;
        if (usePlayerFeel === true) {
            if (this.jumpCutActive && a.vy > 80) {
                // 松开跳跃键（released 边沿）即平滑削减上升动能（短跳精准控制），不影响非释放合成脚本
                a.vy -= GRAVITY * 1.45 * dt;
            }
            if (!a.onGround && this.playerJumped && Math.abs(a.vy) < 55) {
                gMul = 0.80;
            } else if (!a.onGround && a.vy < -55) {
                gMul = 1.24;
            }
        }
        a.vy -= GRAVITY * gMul * dt;
        if (a.vy < -900) {
            a.vy = -900;
        }
        let ny = a.y + a.vy * dt;
        const half = a.w / 2;
        if (a.vy <= 0) {
            // 站在地上且未下蹲时多探 24 单位：矮台阶（每级 16–22）直接走上去，下蹲穿行不误爬单向梯，柜台 44/台面 96 仍要跳。
            const reach = a.onGround && !a.crouch ? STEP_UP : 0;
            const crouchRise = a.onGround && a.crouch ? STEP_UP : 0;
            const ground = this.groundAt(a.x, a.y + 0.5 + reach, half, a.depth, crouchRise);
            if (ny <= ground) {
                ny = ground;
                a.vy = 0;
                a.onGround = true;
            } else {
                a.onGround = false;
            }
        } else {
            a.onGround = false;
            let i = 0;
            for (i = 0; i < this.boxes.length; i++) {
                const b = this.boxes[i];
                if (b.passable === true || b.broken === true || b.hidden === true || b.soft === true) {
                    continue;
                }
                if (!overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF)) {
                    continue;
                }
                if (a.x + half <= b.x0 || a.x - half >= b.x1) {
                    continue;
                }
                if (b.y0 >= a.y + a.h - 0.5 && ny + a.h > b.y0) {
                    ny = b.y0 - a.h;
                    a.vy = 0;
                }
            }
        }
        a.y = ny;
    }

    /** 当前 x 处、不高于 ceiling 的最高落脚面。 */
    private groundAt(x: number, ceiling: number, half: number, depth: number = 0, crouchRise: number = 0): number {
        let g = -9999;
        let i = 0;
        for (i = 0; i < this.floors.length; i++) {
            const f = this.floors[i];
            if (x + half > f.x0 && x - half < f.x1 && f.y1 <= ceiling && f.y1 > g
                && overlapsDepth(depth, f.depth, ACTOR_DEPTH_HALF)) {
                g = f.y1;
            }
        }
        for (i = 0; i < this.boxes.length; i++) {
            const b = this.boxes[i];
            if (b.broken === true || b.hidden === true || b.soft === true) {
                continue;
            }
            const maxY = b.crouchStep ? ceiling + crouchRise : ceiling;
            if (x + half > b.x0 && x - half < b.x1 && b.y1 <= maxY && b.y1 > g &&
                overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF)) {
                g = b.y1;
            }
        }
        return g;
    }

    private updateCamera(dt: number): void {
        const p = this.player;
        const tx = p.x + p.facing * 30;
        const ty = p.y + CAM_LOOK_UP;
        const k = Math.min(1, CAM_FOLLOW * dt);
        this.cam.x = this.cam.x + (tx - this.cam.x) * k;
        this.cam.y = this.cam.y + (ty - this.cam.y) * k;
    }

    /** 相机按画布尺寸钳制，保证看不到房间外。由绘制前调用。 */
    clampCamera(w: number, h: number): void {
        const room = this.room;
        const halfW = (LOGIC_W * UNITS_PER_PX) / 2;
        const spanX = room.maxX - room.minX;
        if (spanX <= halfW * 2) {
            this.cam.x = (room.minX + room.maxX) / 2;
        } else {
            this.cam.x = Math.max(room.minX + halfW, Math.min(room.maxX - halfW, this.cam.x));
        }
        // 竖向：主地面固定在画布下部，房间更高时不再额外抬高相机。
        const camY = (LOGIC_H / 2 - GROUND_PX) * UNITS_PER_PX;
        const spanY = room.height;
        const halfH = (LOGIC_H * UNITS_PER_PX) / 2;
        if (spanY <= halfH * 2) {
            this.cam.y = camY;
        } else {
            this.cam.y = Math.max(camY, Math.min(camY + (spanY - halfH * 2), this.cam.y));
        }
    }

    flashSet(text: string, t: number): void {
        this.flash = text;
        this.flashT = t;
    }

    /** 一行状态文字。 */
    statusText(): string {
        const p = this.player;
        const parts: string[] = [];
        const who = this.childMode ? "小满" : "周戍";
        parts.push(who + " x=" + Math.round(p.x) + " y=" + Math.round(p.y));

        if (this.isPrologueLike()) {
            parts.push("小满 " + Math.round(this.partner.x));
            if (this.phase === "prologue-wake") {
                parts.push("叫醒 " + this.introTick + "/" + PROLOGUE_WAKE_TICKS);
            } else if (this.phase === "prologue-shadow") {
                parts.push("墙影 " + this.introTick + "/" + PROLOGUE_SHADOW_TICKS);
            } else if (this.phase === "prologue-escape") {
                parts.push("逃柜 剩 " + this.escapeRemaining.toFixed(1) + "s");
            } else if (this.phase === "prologue-hide") {
                parts.push("入柜 " + this.introTick + "/" + PROLOGUE_HIDE_TICKS);
            } else if (this.phase === "prologue-wait") {
                parts.push("待递 " + Math.round(Math.abs(p.x - this.partner.x)));
            } else if (this.phase === "prologue-give") {
                parts.push("递物 " + this.phaseTick + "/" + PROLOGUE_GIVE_TICKS);
            } else {
                parts.push("跟随");
            }
            if (this.paused) {
                parts.push("已暂停");
            }
            return parts.join(" · ");
        }
        if (this.room.key === "street") {
            parts.push("敌 " + this.aliveEnemies() + "/" + this.enemies.length);
            parts.push("小满 " + Math.round(this.partner.x));
            if (this.paused) {
                parts.push("已暂停");
            }
            return parts.join(" · ");
        }
        if (this.isGateLike()) {
            const g = this.room.story === undefined ? undefined : this.room.story.gate;
            if (g !== undefined) {
                parts.push(this.gateLabel());
                parts.push("守点 " + this.gateTick + "/" + g.holdTicks
                    + " · 剩 " + Math.max(0, Math.ceil((g.holdTicks - this.gateTick) / 60)) + " 秒");
                parts.push("小满 " + Math.round(this.partner.x));
                parts.push("敌 " + this.aliveEnemies() + "/" + this.enemies.length);
                parts.push("血 " + Math.max(0, this.hp) + "/" + this.maxHp);
                parts.push(this.coverHug ? "掩体 已贴住" : (this.coverNear ? "掩体 可贴·按 Shift" : "掩体 无"));
                if (this.gateFailCount > 0) {
                    parts.push("倒 " + this.gateFailCount);
                }
                if (this.flash !== "") {
                    parts.push(this.flash);
                }
            }
            if (this.paused) {
                parts.push("已暂停");
            }
            return parts.join(" · ");
        }
        if (this.room.key === "forest") {
            parts.push(p.crouch ? "蹲" : "站");
            parts.push("狗 " + this.dogLabel() + " @" + Math.round(this.dogX));
            parts.push("距 " + Math.round(Math.abs(p.x - this.dogX)));
            if (this.caughtT > 0) {
                parts.push("复位中");
            }
            if (this.paused) {
                parts.push("已暂停");
            }
            return parts.join(" · ");
        }
        if (this.room.key === "tower") {
            if (this.phase === "tower-wait") {
                parts.push("门前 " + Math.round(Math.abs(p.x - this.doorXOf())));
            } else if (this.phase === "tower-knock") {
                parts.push("敲 " + this.phaseTick + " 拍");
            } else if (this.phase === "tower-enter") {
                parts.push("跨门槛 " + Math.round(p.x - (this.ox + TOWER_THRESHOLD_X)));
            } else if (this.phase === "tower-desk") {
                parts.push("交物 " + this.deskHold + "/" + TOWER_HANDOVER_TICKS);
            } else if (this.phase === "tower-given") {
                parts.push("递交 " + this.phaseTick);
            } else {
                parts.push("片尾");
            }
            if (this.paused) {
                parts.push("已暂停");
            }
            return parts.join(" · ");
        }
        if (this.room.key === "village") {
            parts.push(p.crouch ? "蹲" : "站");
            if (this.hasBottle) {
                parts.push("有瓶");
            } else if (this.bottleFly !== undefined) {
                parts.push("瓶在飞");
            } else {
                parts.push("空手");
            }
            parts.push("拾荒者 " + this.scavLabel() + " @" + Math.round(this.scavX));
            if (this.scavChase) {
                parts.push("追 " + this.scavSee);
            }
            if (this.passed) {
                parts.push("已过通行线");
            }
            if (this.paused) {
                parts.push("已暂停");
            }
            return parts.join(" · ");
        }

        const isChild = this.childMode;
        if (isChild) {
            parts.push(p.crouch ? "蹲" : "站");
            parts.push("高 " + Math.round(p.h));
            parts.push("车轴 " + Math.round(this.cartAxle));
        } else {
            parts.push(p.covered ? "贴掩体" : "无掩体");
            if (p.rollT > 0) {
                parts.push("翻滚中");
            }
            parts.push("敌 " + this.aliveEnemies() + "/" + this.enemies.length);
            parts.push("车轴 " + Math.round(this.cartAxle));
            parts.push(this.gateOpen ? "出口开" : "出口关");
            parts.push("恐惧 " + this.escort.fear + "/" + FEAR_MAX);
        }
        if (this.checkpoint >= 0) {
            parts.push("检查点 " + Math.round(this.checkpoint));
        }
        if (this.paused) {
            parts.push("已暂停");
        }
        return parts.join(" · ");
    }

    /** 还活着的敌兵数。 */
    private aliveEnemies(): number {
        let n = 0;
        let i = 0;
        for (i = 0; i < this.enemies.length; i++) {
            if (this.enemies[i].alive) {
                n += 1;
            }
        }
        return n;
    }

    /** 城门阶段的中文短标签。 */
    /** 有存活敌兵正在举枪（warnT 已走）就返回真。 */
    private threatened(): boolean {
        for (let i = 0; i < this.enemies.length; i += 1) {
            const e = this.enemies[i];
            if (e.alive && e.warnT > 0) {
                return true;
            }
        }
        return false;
    }

    private gateSecondsLeft(): number {
        const g = this.room.story === undefined ? undefined : this.room.story.gate;
        if (g === undefined) {
            return 0;
        }
        return Math.max(0, Math.ceil((g.holdTicks - this.gateTick) / 60));
    }

    gateLabel(): string {
        if (this.phase === "gate-idle") {
            return "待就位";
        }
        if (this.phase === "gate-hold") {
            return "守点中";
        }
        if (this.phase === "gate-send") {
            return "送别";
        }
        if (this.phase === "gate-farewell") {
            return "嘱咐 " + this.phaseTick;
        }
        if (this.phase === "gate-count") {
            return "数数 " + this.countTick;
        }
        return "她走";
    }

    /** 狗状态的中文短标签。 */
    dogLabel(): string {
        if (this.dogState === "ear") {
            return "转耳";
        }
        if (this.dogState === "chase") {
            return "追";
        }
        if (this.dogState === "sniff") {
            return "停";
        }
        if (this.dogState === "back") {
            return "回线";
        }
        return "巡逻";
    }

    private doorXOf(): number {
        const t = this.room.story === undefined ? undefined : this.room.story.tower;
        return t === undefined ? 0 : t.doorX;
    }

    /** 拾荒者状态的中文短标签。 */
    scavLabel(): string {
        if (this.scavState === "chase") {
            return "追";
        }
        if (this.scavState === "turn") {
            return "转头";
        }
        if (this.scavState === "walk") {
            return "赶来";
        }
        if (this.scavState === "stall") {
            return "停住";
        }
        if (this.scavState === "back") {
            return "回位";
        }
        return "巡逻";
    }

    /** 一行提示文字。 */
    hintText(): string {
        if (this.paused) {
            return "Esc 继续 · R 重置";
        }
        // 守点中的主提示不能被「第 n 批敌兵出现」「中弹」这类 flash 抢走：
        // 玩家此刻最需要知道的是挡枪与开火，短反馈改由状态行承担。
        if (this.isGateLike() && this.phase === "gate-hold" && !this.paused) {
            if (this.threatened()) {
                return "敌兵举枪（红线）· 贴掩体按 Shift、空格全向翻滚躲弹，或射击引爆火药瓮";
            }
            if (this.coverHug) {
                return "掩体中 · 左键/F 射击 · 守点剩 " + this.gateSecondsLeft() + " 秒";
            }
            if (this.coverNear) {
                return "贴住了，按住 Shift 挡枪 · 左键/F 射击";
            }
            return "贴街垒按 Shift 或空格翻滚躲弹 · 左键/F 射击 · 守满 35 秒（保 4/5 血入团圆线）";
        }
        if (this.flash !== "") {
            return this.flash;
        }
        if (this.isPrologueLike()) {
            if (this.phase === "prologue-wake") {
                return "父亲在门外唤 · 小满睁眼";
            }
            if (this.phase === "prologue-shadow") {
                return "墙上两道人影 · 碗滚到脚边";
            }
            if (this.phase === "prologue-escape") {
                return "按 W 贴里道、再按 D 跑向倒柜 · 剩 " + this.escapeRemaining.toFixed(1) + " 秒";
            }
            if (this.phase === "prologue-hide") {
                return "柜门合上 · 屏住呼吸";
            }
            if (this.phase === "prologue-wait") {
                const near = Math.abs(this.player.x - this.partner.x) <= 46;
                return near ? "点 E 递出母亲红布荷包、铜腰牌与托孤短笺" : "走到倒柜后的小满身边再点 E";
            }
            if (this.phase === "prologue-give") {
                return "递物 " + this.phaseTick + " / " + PROLOGUE_GIVE_TICKS + " 拍 · 站着别动";
            }
            return "她跟着你了 · 两人一起往右出院门";
        }
        if (this.room.key === "street") {
            if (this.aliveEnemies() > 0) {
                return "左键点射清街心敌兵 · A / D 走，空格贴柜台翻上去";
            }
            return "清完了 · 两人一起走到右边检查站入口 900";
        }
        if (this.isGateLike()) {
            const g = this.room.story === undefined ? undefined : this.room.story.gate;
            if (g !== undefined) {
                if (this.phase === "gate-idle") {
                    if (this.gateNeedConfirm) {
                        return this.isNearGateWinchZone()
                            ? "按 E 重新就位 · 这一轮从 0 秒重算"
                            : "回到左侧绞盘按 E 重新就位 · 这一轮从 0 秒重算";
                    }
                    if (this.isGatePartnerReady()) {
                        return this.isNearGateWinchZone()
                            ? "小满已就位 · 走入绞盘中道或按 E 开启守点"
                            : "小满已到门洞 · 回左侧绞盘开启守点";
                    }
                    return "小满正在去门洞 · 守在左侧绞盘，两人就位即开始守点";
                }
                if (this.phase === "gate-hold") {
                    if (this.coveredFlash > 0) {
                        return "掩体挡下了这一枪 · 别露头";
                    }
                    return "贴住街垒按 Shift 或空格翻滚躲弹 · 左键/F 射击 · 守满 35 秒去门边按 E";
                }
                if (this.phase === "gate-send") {
                    return "去城门洞边按 E 送别 · 她已经站在门口";
                }
                if (this.phase === "gate-farewell") {
                    return "城门送别 · 嘱咐她慢慢数到二十";
                }
                if (this.phase === "gate-count") {
                    if (this.countTick >= GATE_COUNT_END) {
                        return this.countPrevMove > 0 ? "先松开方向键，再按 D" : "按 D · 让她迈出第一步";
                    }
                    return "数到二十（" + gateCountAtTick(this.countTick) + "/20）· 按住 E 可贴耳听门后动静";
                }
                return "她自己走 · 向右走出城门";
            }
        }
        if (this.room.key === "forest") {
            if (this.dogState === "chase") {
                return "狗在追 · 蹲下或拉开距离，等它停下";
            }
            if (this.dogState === "ear") {
                return "狗转耳朵了 · 停下或蹲下别出声";
            }
            return "草后等、Shift 慢走、Ctrl 蹲 · 林缘 1450 走到灯下";
        }
        if (this.room.key === "tower") {
            if (this.phase === "tower-wait") {
                return "走到门前 445 点一次 E 敲两下";
            }
            if (this.phase === "tower-knock") {
                return "敲两下 · 等门开";
            }
            if (this.phase === "tower-given") {
                return "递交母亲红布荷包、宁村所铜腰牌与托孤短笺 · 看登记簿最后一行";
            }
            return "片尾 · 点 E 再玩一次，回到宁村夜城";
        }
        if (this.room.key === "village") {
            if (this.bottleFly !== undefined) {
                return "等瓶子落地 · 触地才发声";
            }
            if (this.hasBottle) {
                return "按住 F 瞄，准星圈就是落点，松手投 · 往右投到砖地 608";
            }
            if (this.passed) {
                return "右侧暗渠口 · 蹲下向后墙走";
            }
            return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过桌下 44";
        }
        if (this.room.key === "outside") {
            if (this.focusCart) {
                return "按住 E 抓住车把 · A / D 推拉 · 松手就停";
            }
            return "A / D 走 · Ctrl 蹲 · 空格跳 · 车要拉到 432 才让开拱洞";
        }
        if (this.escort.state === "frozen") {
            if (Math.abs(this.player.x - this.partner.x) <= CALM_REACH) {
                return "点 E 蹲下安抚 · 第 12 / 36 拍各敲一次，60 拍后她起身";
            }
            return "小满吓住了 · 走过去，靠近再点 E";
        }
        if (this.escort.state === "calming") {
            return "安抚中 " + this.escort.calmTick + " / 60 拍 · 别动";
        }
        return "A / D 移动 · 左键点射 · Shift 贴掩体 · 空格翻滚 · E 敲两下 · 两人到出口才开门";
    }
}

function makeActor(room: RoomSpec, index: number): Actor {
    const sp = room.spawns;
    if (index < 0 || index >= sp.length) {
        return { x: 0, y: 0, depth: 0, depthSpeed: 0, vx: 0, vy: 0, w: CHILD_W, h: CHILD_H, onGround: true, facing: 1, crouch: false, rollT: 0, covered: false, alive: false };
    }
    const s = sp[index];
    const child = s.h < SOLDIER_H;
    const ground = room.depth;
    const depth = ground === undefined ? 0 : Math.max(ground.min, Math.min(ground.max, s.depth ?? 0));
    return {
        x: s.x, y: s.y, depth, depthSpeed: 0, vx: 0, vy: 0,
        w: child ? CHILD_W : SOLDIER_W,
        h: child ? CHILD_H : SOLDIER_H,
        onGround: true, facing: 1, crouch: false, rollT: 0, covered: false, alive: true,
    };
}

/** 窗口坐标（局部、左下原点）→ 世界。用实际画面原点、显示倍数与相机反算。 */
export function screenToWorld(sx: number, sy: number, cam: Camera, view: Viewport): { x: number; y: number } {
    return {
        x: cam.x + ((sx - view.ox) / view.zoom - LOGIC_W / 2) * UNITS_PER_PX,
        y: cam.y + ((sy - view.oy) / view.zoom - LOGIC_H / 2) * UNITS_PER_PX,
    };
}

/** screenToWorld 的反函数：给回放和调试把世界坐标换成准星屏幕坐标。 */
export function worldToScreen(wx: number, wy: number, cam: Camera, view: Viewport): { x: number; y: number } {
    return {
        x: ((wx - cam.x) / UNITS_PER_PX + LOGIC_W / 2) * view.zoom + view.ox,
        y: ((wy - cam.y) / UNITS_PER_PX + LOGIC_H / 2) * view.zoom + view.oy,
    };
}

/** 沿某轴穿过区间时，射线参数的起止范围。 */
function rayInterval(origin: number, direction: number, min: number, max: number): DepthRange {
    if (direction === 0) {
        return origin < min || origin > max ? { min: 1, max: 0 } : { min: -Infinity, max: Infinity };
    }
    const a = (min - origin) / direction;
    const b = (max - origin) / direction;
    return { min: Math.min(a, b), max: Math.max(a, b) };
}

/** 三轴区间都有交集时命中。没有纵深边界的墙横跨整条路。 */
function hitBox(ray: Ray, box: Box): number {
    const x = rayInterval(ray.x, ray.dx, box.x0, box.x1);
    const y = rayInterval(ray.y, ray.dy, box.y0, box.y1);
    let enter = Math.max(0, x.min, y.min);
    let leave = Math.min(99999, x.max, y.max);
    if (box.depth !== undefined) {
        const depth = rayInterval(ray.depth ?? 0, ray.dDepth ?? 0, box.depth.min, box.depth.max);
        enter = Math.max(enter, depth.min);
        leave = Math.min(leave, depth.max);
    }
    return leave >= enter ? enter : -1;
}

/** 真 3D 射线与轴对齐包围盒（AABB，游戏坐标系 z = depth）求交；未命中返回 -1。 */
export function hitAABB3D(
    ox: number,
    oy: number,
    oz: number,
    dx: number,
    dy: number,
    dz: number,
    x0: number,
    x1: number,
    y0: number,
    y1: number,
    z0: number,
    z1: number,
): number {
    const ix = rayInterval(ox, dx, x0, x1);
    const iy = rayInterval(oy, dy, y0, y1);
    const iz = rayInterval(oz, dz, z0, z1);
    const enter = Math.max(0, ix.min, iy.min, iz.min);
    const leave = Math.min(99999, ix.max, iy.max, iz.max);
    return leave >= enter ? enter : -1;
}

/** 计算角色脚下最近的支撑面高度（从原 fe/renderer/actors.ts 迁入，供 3D 阴影与贴地表现复用）。 */
export function supportGroundY(p: Play, a: Actor): number {
    const half = a.w / 2;
    let ground = 0;
    let i = 0;
    for (i = 0; i < p.boxes.length; i++) {
        const b = p.boxes[i];
        if (b.broken === true || b.hidden === true || b.soft === true ||
            a.x + half <= b.x0 || a.x - half >= b.x1 ||
            !overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF)) {
            continue;
        }
        if (b.y1 <= a.y + 2 && b.y1 > ground) {
            ground = b.y1;
        }
    }
    return ground;
}
