/**
 * 《向西守望》统一关卡目标与空间信标推导器（objective_guide.ts）。
 *
 * 单一只读真源（零副作用）：
 * - 完整覆盖全部 19 个正式关卡 + 演练关（tutorial）+ 调试兼容房（street / checkpoint）；
 * - 实时输出：当前操控角色（周戍 / 小满）、顶部高对比目标卡文案、阶段步骤进度、
 *   以及视野内/视野外空间追踪信标列表（支持 2D / 2.5D / 小满真 3D 纵深对齐提示与「约 N 步」距离估算）。
 */

import { INTERACT_DEPTH_REACH, inReachDepth, LANE_DEPTH } from "Script/watch/depth";
import { CULVERT, FOREST_BURROW, FOREST_BUSH_ZONES, XIAOMAN_WORLD, XIAOMAN_WORLD_BUSH_ZONES } from "Script/watch/rooms";
import type { Play } from "Script/watch/play";

export type WaypointCategory = "move" | "interact" | "defend" | "combat" | "throw" | "companion";

export interface ObjectiveWaypoint {
    id: string;
    /** 2~5 字简短地标名，用于视野内轻标与视野外类原神边缘箭标 */
    label: string;
    category: WaypointCategory;
    /** 世界坐标 X（含 originX，与 p.player.x 同坐标系） */
    worldX: number;
    /** 世界坐标 Y（信标悬浮锚点高度） */
    worldY: number;
    /** 世界纵深（2.5D / 3D） */
    depth: number;
    /** 主目标支持视野外边缘追踪；次目标默认视野内提示（除非 urgent=true） */
    primary: boolean;
    /** 高危紧急态（触发快脉冲与边缘强制优先展示） */
    urgent?: boolean;
    /** 贴地呼吸光环半径（世界单位，>0 时启用） */
    groundRingRadius?: number;
    /** 贴地光环所处地面高度（默认 0） */
    groundY?: number;
    /** 触发纵深对齐微标的容差（世界单位，默认 24；设为 0 则不弹纵深微标） */
    depthAlignTolerance?: number;
    /** 与就近 [E] 交互胶囊防叠字的避让距离（世界单位，默认 72） */
    promptYieldRadius?: number;
}

export interface ObjectiveStepProgress {
    current: number;
    total: number;
}

export interface ObjectiveGuideState {
    actorRole: "zhoushu" | "xiaoman";
    cue: string;
    headline: string;
    urgent: boolean;
    stepProgress?: ObjectiveStepProgress;
    waypoints: ObjectiveWaypoint[];
}

/** 供演练关（tutorial_stage.ts）向目标推导器暴露的只读状态快照（零循环依赖）。 */
export interface TutorialGuideSnapshot {
    actorRole: "zhoushu" | "xiaoman";
    cue: string;
    headline: string;
    urgent: boolean;
    stepCurrent: number;
    stepTotal: number;
    completed: boolean;
    waypoints: ObjectiveWaypoint[];
}

const CART_REACH_HINT = 56;
const PROLOGUE_CABINET_LOCAL_X = 132;
const WORLD_UNITS_PER_STEP = 38;

/** 将世界距离换算为古风「约 N 步」（38 世界单位 ≈ 0.70 米 ≈ 一步）。 */
export function formatStepsDistance(worldDist: number): string {
    const steps = Math.max(1, Math.round(worldDist / WORLD_UNITS_PER_STEP));
    return "约 " + steps + " 步";
}

function actorRoleOf(p: Play): "zhoushu" | "xiaoman" {
    return p.childMode ? "xiaoman" : "zhoushu";
}

function findBoxById(p: Play, id: string): { cx: number; y1: number; depth: number; broken: boolean; hidden: boolean } | undefined {
    let i = 0;
    for (i = 0; i < p.boxes.length; i++) {
        const b = p.boxes[i];
        if (b.id === id) {
            return {
                cx: (b.x0 + b.x1) * 0.5,
                y1: b.y1,
                depth: b.depth !== undefined ? (b.depth.min + b.depth.max) * 0.5 : 0,
                broken: b.broken === true,
                hidden: b.hidden === true,
            };
        }
    }
    return undefined;
}

function findNearestAliveEnemy(p: Play, preferWarning: boolean = false): { x: number; y: number; h: number; depth: number; warn: boolean } | undefined {
    let bestWarn: { x: number; y: number; h: number; depth: number; warn: boolean } | undefined;
    let bestWarnDist = 1e9;
    let bestAny: { x: number; y: number; h: number; depth: number; warn: boolean } | undefined;
    let bestAnyDist = 1e9;
    let i = 0;
    for (i = 0; i < p.enemies.length; i++) {
        const e = p.enemies[i];
        if (!e.alive) continue;
        const d = Math.abs(e.x - p.player.x);
        const info = { x: e.x, y: e.y, h: e.h, depth: e.depth ?? 0, warn: e.warnT > 0 };
        if (info.warn && d < bestWarnDist) {
            bestWarnDist = d;
            bestWarn = info;
        }
        if (d < bestAnyDist) {
            bestAnyDist = d;
            bestAny = info;
        }
    }
    if (preferWarning && bestWarn !== undefined) {
        return bestWarn;
    }
    return bestAny;
}

interface ZoneEnemyInfo {
    x: number;
    y: number;
    h: number;
    depth: number;
    warn: boolean;
    kind: string;
}

/**
 * 在无缝大地图的当前解锁分区 [minX, maxX] 内查找活跃交战敌兵（忽略草靶与身后过远敌兵）：
 * - 优先返回正在举铳预警（warnT > 0）的最近威胁；
 * - 否则返回警戒带（身后 180u / 前方 520u，持盾手 620u）内最近敌兵。
 */
function findActiveZoneEnemy(p: Play, minX: number, maxX: number): ZoneEnemyInfo | undefined {
    const px = p.player.x;
    let bestWarn: ZoneEnemyInfo | undefined;
    let bestWarnDist = 1e9;
    let bestNear: ZoneEnemyInfo | undefined;
    let bestNearDist = 1e9;
    let i = 0;
    for (i = 0; i < p.enemies.length; i++) {
        const e = p.enemies[i];
        if (!e.alive || e.kind === "target") continue;
        if (e.x < minX || e.x > maxX) continue;
        const kind = e.kind ?? "gunner";
        const warn = e.warnT > 0;
        const dx = e.x - px;
        const adx = Math.abs(dx);
        const aheadCap = kind === "shield" ? 620 : (kind === "breaker" ? 560 : 520);
        const engaged = warn || (dx >= -180 && dx <= aheadCap);
        if (!engaged) continue;
        const info: ZoneEnemyInfo = { x: e.x, y: e.y, h: e.h, depth: e.depth ?? 0, warn, kind };
        if (warn && adx < bestWarnDist) {
            bestWarnDist = adx;
            bestWarn = info;
        }
        if (adx < bestNearDist) {
            bestNearDist = adx;
            bestNear = info;
        }
    }
    return bestWarn ?? bestNear;
}

function hasAliveZoneEnemy(p: Play, minX: number, maxX: number): boolean {
    let i = 0;
    for (i = 0; i < p.enemies.length; i++) {
        const e = p.enemies[i];
        if (e.alive && e.kind !== "target" && e.x >= minX && e.x <= maxX) {
            return true;
        }
    }
    return false;
}

function makeZoneEnemyWaypoint(id: string, enemy: ZoneEnemyInfo, primary: boolean): ObjectiveWaypoint {
    const label = enemy.warn
        ? "举铳来敌"
        : (enemy.kind === "shield" ? "持盾敌兵" : (enemy.kind === "breaker" ? "破障敌兵" : "前方敌兵"));
    return {
        id,
        label,
        category: "combat",
        worldX: enemy.x,
        worldY: enemy.y + enemy.h + 22,
        depth: enemy.depth,
        primary,
        urgent: enemy.warn,
        depthAlignTolerance: 0,
        promptYieldRadius: 0,
    };
}

function combatHeadlineForEnemy(enemy: ZoneEnemyInfo, defaultText: string): string {
    if (enemy.warn) {
        return "敌兵已举铳 —— 贴掩体按 [Shift] 避弹，待间隙左键还击！";
    }
    if (enemy.kind === "shield") {
        return "持盾敌兵逼近 —— 翻滚绕侧或集火破盾击倒";
    }
    if (enemy.kind === "breaker") {
        return "破障敌兵压近 —— 趁其近身前左键点射拦截";
    }
    return defaultText;
}

function countAliveEnemies(p: Play): number {
    let n = 0;
    let i = 0;
    for (i = 0; i < p.enemies.length; i++) {
        if (p.enemies[i].alive) n += 1;
    }
    return n;
}

function makeFrozenCompanionWaypoint(p: Play): ObjectiveWaypoint {
    return {
        id: "companion_frozen",
        label: "安抚小满",
        category: "defend",
        worldX: p.partner.x,
        worldY: p.partner.y + p.partner.h + 26,
        depth: p.partner.depth,
        primary: true,
        urgent: true,
        groundRingRadius: 28,
        groundY: p.partner.y,
        depthAlignTolerance: INTERACT_DEPTH_REACH,
        promptYieldRadius: 68,
    };
}

function makeLaggingCompanionWaypoint(p: Play): ObjectiveWaypoint | undefined {
    if (p.childMode || p.carryOn || !p.partner.alive) return undefined;
    const dist = Math.abs(p.player.x - p.partner.x);
    if (dist < 220) return undefined;
    return {
        id: "companion_lag",
        label: "等待小满",
        category: "companion",
        worldX: p.partner.x,
        worldY: p.partner.y + p.partner.h + 24,
        depth: p.partner.depth,
        primary: false,
        depthAlignTolerance: 0,
        promptYieldRadius: 60,
    };
}

function resolveGranaryHeadline(p: Play, showKeys: boolean): string {
    const { player, room } = p;
    if (p.cartDocked) {
        if (p.run.c2Latch) {
            const exit = room.campaign?.exitX;
            if (exit !== undefined && player.x >= exit) return "在棚口等小满跟上";
            return "带小满沿中道往右出棚赴城门";
        }
        return showKeys ? "到轮窝右侧中道，靠近连杆按 [E] 抬起门闩" : "到轮窝右侧中道，靠近连杆抬闩";
    }
    if (p.gripping) return showKeys ? "按住 [D] 将红布板车推入右侧轮窝" : "往右把车推入轮窝";
    if (p.cartHandleInReach()) return showKeys ? "按 [E] 握住车柄，再向右推车入窝" : "握住车柄，往右推车";

    const bypass = room.companion?.groundBypass;
    if (bypass !== undefined && player.x - player.w / 2 < bypass.x1) {
        if (player.x + player.w / 2 <= bypass.x0) return "先绕到粮袋后方远道，再向右去推板车";
        return "沿粮袋后方往右走，绕过矮台再回中道寻车柄";
    }
    const track = room.cart.depth ?? 0;
    if (!inReachDepth(player.depth, track)) {
        return player.depth > track
            ? (showKeys ? "按 [S] 回到中道，找红布车左侧车柄" : "往近处回到中道，找板车左侧的车柄")
            : (showKeys ? "按 [W] 回到中道，找红布车左侧车柄" : "往远处回到中道，找板车左侧的车柄");
    }
    const handleX = p.cartAxle + room.cart.handleOffset;
    if (Math.abs(player.x - handleX) <= CART_REACH_HINT) return "落到地面，靠近车柄";
    return player.x < handleX ? "向右走到红布车左侧车柄旁" : "向左回到红布车左侧车柄旁";
}

function emptyGuide(p: Play): ObjectiveGuideState {
    return {
        actorRole: actorRoleOf(p),
        cue: "",
        headline: "",
        urgent: false,
        waypoints: [],
    };
}

/**
 * 推导当前帧完整的目标卡与空间信标状态。
 * - `assistHintsEnabled === false`：仅在必须的机制落盘点保留极简无键帽提示，且 waypoints 为空（沉浸模式）；
 * - `assistHintsEnabled === true`：全 19 关 + 演练关 + 兼容房输出完整目标卡、阶段进度与视野内外信标。
 */
export function resolveObjectiveGuide(p: Play, assistHintsEnabled: boolean): ObjectiveGuideState {
    const key = p.room.key;
    const role = actorRoleOf(p);

    // 演练关直接采用 TutorialDirector 提供的精确分节目标与信标（即使关闭辅助也保留教学目标文字，信标随开关）
    if (key === "tutorial") {
        const snap = p.tutorialGuide;
        if (snap === undefined || snap.completed) {
            return emptyGuide(p);
        }
        return {
            actorRole: snap.actorRole,
            cue: snap.cue,
            headline: snap.headline,
            urgent: snap.urgent,
            stepProgress: { current: snap.stepCurrent, total: snap.stepTotal },
            waypoints: assistHintsEnabled ? snap.waypoints : [],
        };
    }

    // 纯过场定格阶段不显示顶部目标卡与信标（保留画面纯净）
    if ((key === "prologue" || key === "city_night") && (p.phase === "prologue-wake" || p.phase === "prologue-shadow" || p.phase === "prologue-hide" || p.phase === "prologue-give")) {
        return emptyGuide(p);
    }
    if ((key === "gate" || key === "city_night") && (p.phase === "gate-count" || p.phase === "gate-farewell" || p.phase === "gate-hand")) {
        return emptyGuide(p);
    }
    if ((key === "tower" || key === "xiaoman_journey") && (p.phase === "tower-knock" || p.phase === "tower-given" || p.phase === "tower-end")) {
        return emptyGuide(p);
    }
    if (key === "museum" && p.phase === "museum-knock") {
        return emptyGuide(p);
    }

    // ── 关闭「游戏辅助」时的沉浸低引导兼容模式（不返回任何空间信标） ──
    if (!assistHintsEnabled) {
        if (key === "c2-granary" || (key === "city_night" && p.phase === "city-explore" && p.player.x >= 3880 && p.player.x < 5340)) {
            return { actorRole: role, cue: "", headline: resolveGranaryHeadline(p, false), urgent: false, waypoints: [] };
        }
        if (p.childMode && (key === "outside" || key === "xiaoman_journey") && p.checkpoint < p.room.arch.x1 && p.player.x < XIAOMAN_WORLD.outsideEndX) {
            const inArch = p.cartDocked && p.player.y <= p.room.arch.y + 22 && p.player.x >= p.room.arch.x0 + 8;
            if (!inArch) {
                const headline = !p.cartDocked
                    ? "红布车右边伸着车柄，前面是个空车窝。"
                    : (p.player.y > p.room.arch.y + 22 ? "车轮落进窝里，左边的石阶通向拱下。" : "拱下的铁栓收起来了，伏低身子就能过去。");
                return { actorRole: role, cue: "", headline, urgent: false, waypoints: [] };
            }
        }
        if (key === "tower" || (key === "xiaoman_journey" && p.phase.indexOf("tower-") === 0)) {
            if (p.phase === "tower-wait") return { actorRole: role, cue: "", headline: "木门里透出灯光，照旧轻敲两下。", urgent: false, waypoints: [] };
            if (p.phase === "tower-enter") return { actorRole: role, cue: "", headline: "跨过门槛，走向值夜桌。", urgent: false, waypoints: [] };
            if (p.phase === "tower-desk") {
                const nearDesk = p.isNearTowerDesk();
                return {
                    actorRole: role,
                    cue: "",
                    headline: nearDesk ? "在值夜桌前长按交互键，交出红布袋、铜腰牌与纸条。" : "走近值夜桌，长按交互键交出红布袋、铜腰牌与纸条。",
                    urgent: nearDesk,
                    waypoints: [],
                };
            }
        }
        return emptyGuide(p);
    }

    // ── 开启「游戏辅助」：全局紧急状态优先检查（周戍护送段小满受惊） ──
    if (!p.childMode && p.escort.state === "frozen" && key !== "prologue" && key !== "gate") {
        return {
            actorRole: "zhoushu",
            cue: "危",
            headline: "小满受惊停步 —— 走近按 [E] 轻敲两下安抚她",
            urgent: true,
            waypoints: [makeFrozenCompanionWaypoint(p)],
        };
    }

    // ── 1. 序章（prologue）：逃柜 / 递针套 / 同行离院 / 双通关后院旧井 ──
    if (key === "prologue") {
        if (p.phase === "prologue-escape") {
            const cabX = p.ox + PROLOGUE_CABINET_LOCAL_X;
            return {
                actorRole: "xiaoman",
                cue: "危",
                headline: "快向右奔跑躲进倒柜后方！",
                urgent: true,
                stepProgress: { current: 1, total: 3 },
                waypoints: [{
                    id: "prologue_cabinet",
                    label: "倒柜躲避",
                    category: "defend",
                    worldX: cabX,
                    worldY: 42,
                    depth: 0,
                    primary: true,
                    urgent: true,
                    groundRingRadius: 18,
                    groundY: 0,
                    depthAlignTolerance: 0,
                    promptYieldRadius: 40,
                }],
            };
        }
        const wellUnlocked = p.run.archive.childCleared && p.run.archive.soldierCleared && !p.run.archive.museumSeen;
        if (p.phase === "prologue-wait") {
            const wps: ObjectiveWaypoint[] = [{
                id: "prologue_give",
                label: "倒柜后小满",
                category: "interact",
                worldX: p.partner.x,
                worldY: p.partner.y + p.partner.h + 24,
                depth: p.partner.depth,
                primary: true,
                depthAlignTolerance: INTERACT_DEPTH_REACH,
                promptYieldRadius: 56,
            }];
            if (wellUnlocked) {
                wps.push({
                    id: "prologue_well",
                    label: "后院旧井",
                    category: "interact",
                    worldX: p.ox + 430,
                    worldY: 36,
                    depth: 0,
                    primary: false,
                    groundRingRadius: 28,
                    depthAlignTolerance: INTERACT_DEPTH_REACH,
                    promptYieldRadius: 62,
                });
            }
            return {
                actorRole: "zhoushu",
                cue: "行",
                headline: "按 [W/S] 绕过倒柜走近小满，按 [E] 递出红布袋与铜腰牌",
                urgent: false,
                stepProgress: { current: 2, total: 3 },
                waypoints: wps,
            };
        }
        const wps: ObjectiveWaypoint[] = [{
            id: "prologue_exit",
            label: "院门出口",
            category: "move",
            worldX: p.ox + 660,
            worldY: 74,
            depth: 0,
            primary: true,
            depthAlignTolerance: 0,
            promptYieldRadius: 56,
        }];
        if (wellUnlocked) {
            wps.push({
                id: "prologue_well",
                label: "后院旧井",
                category: "interact",
                worldX: p.ox + 430,
                worldY: 36,
                depth: 0,
                primary: false,
                groundRingRadius: 28,
                depthAlignTolerance: INTERACT_DEPTH_REACH,
                promptYieldRadius: 62,
            });
        }
        return {
            actorRole: "zhoushu",
            cue: "行",
            headline: "带小满向右穿过院门柱，前往城中街道",
            urgent: false,
            stepProgress: { current: 3, total: 3 },
            waypoints: wps,
        };
    }

    // ── 2. 兼容调试房：街道（street）与旧检查站（checkpoint） ──
    if (key === "street") {
        const enemy = findNearestAliveEnemy(p, true);
        if (enemy !== undefined) {
            return {
                actorRole: "zhoushu",
                cue: enemy.warn ? "警" : "战",
                headline: enemy.warn
                    ? "倭寇举铳 —— 贴柜台按住 [SHIFT] 挡弹或先手击倒"
                    : "左键瞄射街心敌兵，[W/S] 切换前后车道借掩体推进",
                urgent: enemy.warn,
                stepProgress: { current: 1, total: 2 },
                waypoints: [{
                    id: "street_enemy",
                    label: enemy.warn ? "举铳敌兵" : "街心敌兵",
                    category: "combat",
                    worldX: enemy.x,
                    worldY: enemy.y + enemy.h + 22,
                    depth: enemy.depth,
                    primary: true,
                    urgent: enemy.warn,
                    depthAlignTolerance: 0,
                    promptYieldRadius: 0,
                }],
            };
        }
        const wps: ObjectiveWaypoint[] = [{
            id: "street_exit",
            label: "检查站入口",
            category: "move",
            worldX: p.ox + 900,
            worldY: 76,
            depth: 0,
            primary: true,
            depthAlignTolerance: 0,
        }];
        const lag = makeLaggingCompanionWaypoint(p);
        if (lag !== undefined) wps.push(lag);
        return {
            actorRole: "zhoushu",
            cue: "行",
            headline: "带小满从右侧门洞前往检查站",
            urgent: false,
            stepProgress: { current: 2, total: 2 },
            waypoints: wps,
        };
    }

    if (key === "checkpoint") {
        if (!p.cartDocked) {
            const handleX = p.cartAxle + p.room.cart.handleOffset;
            const trackDepth = p.room.cart.depth ?? 0;
            if (p.gripping) {
                return {
                    actorRole: "zhoushu",
                    cue: "机",
                    headline: "持续按住 [E]+[D] 将红布板车推入右侧装卸窝",
                    urgent: false,
                    stepProgress: { current: 1, total: 2 },
                    waypoints: [{
                        id: "cp_dock",
                        label: "装卸轮窝",
                        category: "interact",
                        worldX: p.room.cart.endX,
                        worldY: p.room.cart.baseY + 28,
                        depth: trackDepth,
                        primary: true,
                        groundRingRadius: 34,
                        groundY: p.room.cart.baseY,
                        depthAlignTolerance: 0,
                        promptYieldRadius: 0,
                    }],
                };
            }
            return {
                actorRole: "zhoushu",
                cue: "机",
                headline: "走到红布板车左柄处，按住 [E]+[D] 推入装卸窝",
                urgent: false,
                stepProgress: { current: 1, total: 2 },
                waypoints: [{
                    id: "cp_cart",
                    label: "红布车左柄",
                    category: "interact",
                    worldX: handleX,
                    worldY: p.room.cart.baseY + p.room.cart.bodyH + 26,
                    depth: trackDepth,
                    primary: true,
                    depthAlignTolerance: INTERACT_DEPTH_REACH,
                    promptYieldRadius: 68,
                }],
            };
        }
        const wps: ObjectiveWaypoint[] = [{
            id: "cp_exit",
            label: "检查站出口",
            category: "move",
            worldX: p.ox + 860,
            worldY: 74,
            depth: 0,
            primary: true,
            depthAlignTolerance: 0,
        }];
        const lag = makeLaggingCompanionWaypoint(p);
        if (lag !== undefined) wps.push(lag);
        return {
            actorRole: "zhoushu",
            cue: "行",
            headline: "车轮落窝，带小满向右离开检查站",
            urgent: false,
            stepProgress: { current: 2, total: 2 },
            waypoints: wps,
        };
    }

    // ── 3. S1 十字街（s1-crossroad） ──
    if (key === "s1-crossroad") {
        const exitX = p.room.campaign?.exitX ?? (p.ox + 1500);
        const enemy = findNearestAliveEnemy(p, true);
        if (enemy !== undefined && p.player.x < exitX - 240) {
            return {
                actorRole: "zhoushu",
                cue: enemy.warn ? "警" : "战",
                headline: enemy.warn
                    ? "敌兵举铳预警 —— 贴掩体按住 [SHIFT] 挡弹，或先手射击击倒"
                    : "借柜台与前后车道推进，瞄准清除前方街角敌兵",
                urgent: enemy.warn,
                stepProgress: { current: 1, total: 2 },
                waypoints: [{
                    id: "s1_enemy",
                    label: enemy.warn ? "举铳敌兵" : "街角敌兵",
                    category: "combat",
                    worldX: enemy.x,
                    worldY: enemy.y + enemy.h + 22,
                    depth: enemy.depth,
                    primary: true,
                    urgent: enemy.warn,
                    depthAlignTolerance: 0,
                    promptYieldRadius: 0,
                }],
            };
        }
        const wps: ObjectiveWaypoint[] = [{
            id: "s1_exit",
            label: "街尾门柱",
            category: "move",
            worldX: exitX,
            worldY: 78,
            depth: 0,
            primary: true,
            depthAlignTolerance: 0,
        }];
        const lag = makeLaggingCompanionWaypoint(p);
        if (lag !== undefined) wps.push(lag);
        return {
            actorRole: "zhoushu",
            cue: "行",
            headline: "街道已通，带小满向右穿过街尾门柱前往布行",
            urgent: false,
            stepProgress: { current: 2, total: 2 },
            waypoints: wps,
        };
    }

    // ── 4. S2 布行与外檐（s2-drygoods） ──
    if (key === "s2-drygoods") {
        const exitX = p.room.campaign?.exitX ?? (p.ox + 1740);
        const boardOpened = p.run.props["s2_board"]?.broken === true;
        const boardBox = findBoxById(p, "s2_board");
        const isDrygoods = p.run.route === "drygoods" || (!boardOpened && p.player.depth >= 12 && p.player.x < (boardBox?.cx ?? p.ox + 720));

        if (!boardOpened && isDrygoods && boardBox !== undefined) {
            return {
                actorRole: "zhoushu",
                cue: "机",
                headline: "沿远道绕至布行窗板背后，按 [E] 放下窗板接应小满",
                urgent: false,
                stepProgress: { current: 1, total: 2 },
                waypoints: [{
                    id: "s2_board",
                    label: "布行窗板",
                    category: "interact",
                    worldX: boardBox.cx,
                    worldY: boardBox.y1 + 16,
                    depth: boardBox.depth,
                    primary: true,
                    depthAlignTolerance: INTERACT_DEPTH_REACH,
                    promptYieldRadius: 58,
                }],
            };
        }

        const enemy = findNearestAliveEnemy(p, true);
        if (enemy !== undefined && p.player.x < exitX - 240) {
            const wps: ObjectiveWaypoint[] = [{
                id: "s2_enemy",
                label: enemy.warn ? "举铳敌兵" : "装卸面敌兵",
                category: "combat",
                worldX: enemy.x,
                worldY: enemy.y + enemy.h + 22,
                depth: enemy.depth,
                primary: true,
                urgent: enemy.warn,
                depthAlignTolerance: 0,
                promptYieldRadius: 0,
            }];
            if (!boardOpened && boardBox !== undefined && p.player.x < boardBox.cx + 120) {
                wps.push({
                    id: "s2_board_opt",
                    label: "远道窗板",
                    category: "interact",
                    worldX: boardBox.cx,
                    worldY: boardBox.y1 + 16,
                    depth: boardBox.depth,
                    primary: false,
                    depthAlignTolerance: INTERACT_DEPTH_REACH,
                    promptYieldRadius: 58,
                });
            }
            return {
                actorRole: "zhoushu",
                cue: enemy.warn ? "警" : "战",
                headline: enemy.warn
                    ? "敌兵举铳 —— 贴石柱或摊挡按住 [SHIFT] 挡弹，或先手反击"
                    : "突破装卸面敌兵（也可走远道放窗板掩护），向牌楼推进",
                urgent: enemy.warn,
                stepProgress: { current: boardOpened ? 2 : 1, total: 2 },
                waypoints: wps,
            };
        }

        const wps: ObjectiveWaypoint[] = [{
            id: "s2_exit",
            label: "牌楼出口",
            category: "move",
            worldX: exitX,
            worldY: 82,
            depth: 0,
            primary: true,
            depthAlignTolerance: 0,
        }];
        const lag = makeLaggingCompanionWaypoint(p);
        if (lag !== undefined) wps.push(lag);
        return {
            actorRole: "zhoushu",
            cue: "行",
            headline: "带小满向右穿过右侧牌楼，进入后巷",
            urgent: false,
            stepProgress: { current: 2, total: 2 },
            waypoints: wps,
        };
    }

    // ── 5. S3 牌楼后巷（s3-archway） ──
    if (key === "s3-archway") {
        const exitX = p.room.campaign?.exitX ?? (p.ox + 1320);
        const enemy = findNearestAliveEnemy(p, true);
        if (enemy !== undefined && p.player.x < exitX - 200) {
            return {
                actorRole: "zhoushu",
                cue: enemy.warn ? "警" : "战",
                headline: enemy.warn
                    ? "高处火器手举铳 —— 贴粮袋按住 [SHIFT] 挡弹或反击"
                    : "借粮袋与装卸坡清除后巷敌兵，前往候检门",
                urgent: enemy.warn,
                stepProgress: { current: 1, total: 2 },
                waypoints: [{
                    id: "s3_enemy",
                    label: enemy.warn ? "举铳敌兵" : "后巷敌兵",
                    category: "combat",
                    worldX: enemy.x,
                    worldY: enemy.y + enemy.h + 22,
                    depth: enemy.depth,
                    primary: true,
                    urgent: enemy.warn,
                    depthAlignTolerance: 0,
                    promptYieldRadius: 0,
                }],
            };
        }
        const wps: ObjectiveWaypoint[] = [{
            id: "s3_exit",
            label: "候检门出口",
            category: "move",
            worldX: exitX,
            worldY: 82,
            depth: 0,
            primary: true,
            depthAlignTolerance: 0,
        }];
        const lag = makeLaggingCompanionWaypoint(p);
        if (lag !== undefined) wps.push(lag);
        return {
            actorRole: "zhoushu",
            cue: "行",
            headline: "与小满汇合，向右穿过候检门进入候检院",
            urgent: false,
            stepProgress: { current: 2, total: 2 },
            waypoints: wps,
        };
    }

    // ── 6. C1 候检院（c1-yard） ──
    if (key === "c1-yard") {
        const exitX = p.room.campaign?.exitX ?? (p.ox + 1860);
        if (!p.run.c1Latch) {
            const latchBox = findBoxById(p, "c1_latch");
            const lx = latchBox?.cx ?? (p.ox + 1770);
            const ly = (latchBox?.y1 ?? 64) + 16;
            const lDepth = latchBox?.depth ?? LANE_DEPTH.upper;
            const enemy = findNearestAliveEnemy(p, true);
            const wps: ObjectiveWaypoint[] = [{
                id: "c1_latch",
                label: "门背横闩",
                category: "interact",
                worldX: lx,
                worldY: ly,
                depth: lDepth,
                primary: true,
                depthAlignTolerance: INTERACT_DEPTH_REACH,
                promptYieldRadius: 64,
            }];
            if (enemy !== undefined && Math.abs(enemy.x - p.player.x) < 340) {
                wps.push({
                    id: "c1_enemy",
                    label: enemy.warn ? "举铳敌兵" : "截断敌兵",
                    category: "combat",
                    worldX: enemy.x,
                    worldY: enemy.y + enemy.h + 20,
                    depth: enemy.depth,
                    primary: false,
                    urgent: enemy.warn,
                    depthAlignTolerance: 0,
                    promptYieldRadius: 0,
                });
            }
            const nearDoor = Math.abs(p.player.x - lx) < 220;
            return {
                actorRole: "zhoushu",
                cue: enemy?.warn ? "警" : "机",
                headline: enemy?.warn
                    ? "敌兵举铳 —— 贴查验台按住 [SHIFT] 挡弹或击倒，再去远道抬闩"
                    : (nearDoor
                        ? "绕到侧门远道背面，按 [E] 抬起门背横闩"
                        : "穿过队栏与查验台，去最右侧远道侧门背面按 [E] 抬起横闩"),
                urgent: enemy?.warn === true,
                stepProgress: { current: 1, total: 2 },
                waypoints: wps,
            };
        }
        const wps: ObjectiveWaypoint[] = [{
            id: "c1_exit",
            label: "军粮棚入口",
            category: "move",
            worldX: exitX,
            worldY: 82,
            depth: 0,
            primary: true,
            depthAlignTolerance: 0,
        }];
        const lag = makeLaggingCompanionWaypoint(p);
        if (lag !== undefined) wps.push(lag);
        return {
            actorRole: "zhoushu",
            cue: "行",
            headline: "侧门已开，带小满向右穿过门洞进入军粮棚",
            urgent: false,
            stepProgress: { current: 2, total: 2 },
            waypoints: wps,
        };
    }

    // ── 7. C2 军粮棚（c2-granary） ──
    if (key === "c2-granary") {
        const exitX = p.room.campaign?.exitX ?? (p.ox + 1700);
        const headline = resolveGranaryHeadline(p, true);
        if (!p.cartDocked) {
            const handleX = p.cartAxle + p.room.cart.handleOffset;
            const trackDepth = p.room.cart.depth ?? 0;
            const wps: ObjectiveWaypoint[] = [];
            if (p.gripping) {
                wps.push({
                    id: "c2_dock",
                    label: "板车轮窝",
                    category: "interact",
                    worldX: p.room.cart.endX,
                    worldY: p.room.cart.baseY + 28,
                    depth: trackDepth,
                    primary: true,
                    groundRingRadius: 34,
                    groundY: p.room.cart.baseY,
                    depthAlignTolerance: 0,
                    promptYieldRadius: 0,
                });
            } else {
                wps.push({
                    id: "c2_cart_handle",
                    label: "红布车左柄",
                    category: "interact",
                    worldX: handleX,
                    worldY: p.room.cart.baseY + p.room.cart.bodyH + 28,
                    depth: trackDepth,
                    primary: true,
                    depthAlignTolerance: INTERACT_DEPTH_REACH,
                    promptYieldRadius: 68,
                });
                const curtainDone = p.run.props["c2_curtain"]?.revealed === true;
                const postBox = findBoxById(p, "c2_post");
                if (!curtainDone && postBox !== undefined && p.player.x > p.ox + 860) {
                    wps.push({
                        id: "c2_curtain_post",
                        label: "远柱放帘",
                        category: "interact",
                        worldX: postBox.cx,
                        worldY: 84,
                        depth: postBox.depth,
                        primary: false,
                        depthAlignTolerance: INTERACT_DEPTH_REACH,
                        promptYieldRadius: 58,
                    });
                }
            }
            return {
                actorRole: "zhoushu",
                cue: "机",
                headline,
                urgent: false,
                stepProgress: { current: 1, total: 3 },
                waypoints: wps,
            };
        }
        if (!p.run.c2Latch) {
            const latchBox = findBoxById(p, "c2_latch");
            return {
                actorRole: "zhoushu",
                cue: "机",
                headline,
                urgent: false,
                stepProgress: { current: 2, total: 3 },
                waypoints: [{
                    id: "c2_latch",
                    label: "连杆门闩",
                    category: "interact",
                    worldX: latchBox?.cx ?? (p.ox + 1575),
                    worldY: (latchBox?.y1 ?? 64) + 18,
                    depth: latchBox?.depth ?? 0,
                    primary: true,
                    depthAlignTolerance: INTERACT_DEPTH_REACH,
                    promptYieldRadius: 58,
                }],
            };
        }
        const wps: ObjectiveWaypoint[] = [{
            id: "c2_exit",
            label: "棚尾城门",
            category: "move",
            worldX: exitX,
            worldY: 82,
            depth: 0,
            primary: true,
            depthAlignTolerance: 0,
        }];
        const lag = makeLaggingCompanionWaypoint(p);
        if (lag !== undefined) wps.push(lag);
        return {
            actorRole: "zhoushu",
            cue: "行",
            headline,
            urgent: false,
            stepProgress: { current: 3, total: 3 },
            waypoints: wps,
        };
    }

    // ── 8. 城门（gate）：就位 / 45 秒守点 / 送别 / 风台牵手 / 出城 ──
    if (key === "gate") {
        const g = p.room.story?.gate;
        const winchX = g?.winchX ?? (p.ox + 118);
        const doorX = g?.doorX ?? (p.ox + 860);
        const exitX = g?.exitX ?? (p.ox + 990);
        if (p.phase === "gate-idle") {
            const partnerReady = p.isGatePartnerReady();
            const nearWinch = p.isNearGateWinchZone();
            const atWinch = p.isAtGateWinch();
            const needReturn = !p.gateNeedConfirm && partnerReady && !atWinch;
            const urgent = p.gateNeedConfirm || needReturn;
            const headline = p.gateNeedConfirm
                ? (nearWinch ? "按 [E] 确认重新开启 45 秒守门" : "回到左侧绞盘处按 [E] 重新开启 45 秒守门")
                : (needReturn
                    ? "小满已到门洞 —— 速回左侧绞盘中道（或近处按 [E]）开启守点"
                    : "守在左侧绞盘，待小满至右侧门洞即开启 45 秒守点");
            return {
                actorRole: "zhoushu",
                cue: p.gateNeedConfirm ? "警" : "守",
                headline,
                urgent,
                stepProgress: { current: 1, total: 3 },
                waypoints: [{
                    id: "gate_winch",
                    label: needReturn ? "速回绞盘" : "绞盘就位",
                    category: "defend",
                    worldX: winchX,
                    worldY: 66,
                    depth: 0,
                    primary: true,
                    urgent,
                    groundRingRadius: 34,
                    groundY: 0,
                    depthAlignTolerance: INTERACT_DEPTH_REACH,
                    promptYieldRadius: 56,
                }],
            };
        }
        if (p.phase === "gate-hold") {
            const enemy = findNearestAliveEnemy(p, true);
            const hasAlive = enemy !== undefined;
            const threatened = enemy !== undefined && enemy.warn;
            const wrongSide = p.coverHug && hasAlive && !p.coverBlocking;
            const wps: ObjectiveWaypoint[] = [];
            if (enemy !== undefined) {
                wps.push({
                    id: "gate_enemy",
                    label: threatened ? "举铳来敌" : "来犯敌兵",
                    category: "combat",
                    worldX: enemy.x,
                    worldY: enemy.y + enemy.h + 22,
                    depth: enemy.depth,
                    primary: true,
                    urgent: threatened,
                    depthAlignTolerance: 0,
                    promptYieldRadius: 0,
                });
            }
            if (wrongSide || !p.coverHug) {
                wps.push({
                    id: "gate_barricade",
                    label: "街垒左侧掩体",
                    category: "defend",
                    worldX: p.ox + 502,
                    worldY: 52,
                    depth: 0,
                    primary: enemy === undefined,
                    urgent: wrongSide,
                    groundRingRadius: 20,
                    groundY: 0,
                    depthAlignTolerance: INTERACT_DEPTH_REACH,
                    promptYieldRadius: 68,
                });
            }
            const headline = threatened
                ? "倭寇举铳 —— 贴街垒按住 [SHIFT] 挡弹或先手击倒！"
                : (wrongSide
                    ? "背向来敌无法挡弹 —— 换到街垒左侧贴靠挡弹！"
                    : "贴街垒按住 [SHIFT] 挡弹并瞄射守满 45 秒（血量决定分岔）");
            return {
                actorRole: "zhoushu",
                cue: (threatened || wrongSide) ? "警" : "守",
                headline,
                urgent: threatened || wrongSide,
                stepProgress: { current: 2, total: 3 },
                waypoints: wps,
            };
        }
        if (p.phase === "gate-send") {
            return {
                actorRole: "zhoushu",
                cue: "行",
                headline: "守满了！快走到右侧城门洞按 [E] 送小满出城",
                urgent: true,
                stepProgress: { current: 3, total: 3 },
                waypoints: [{
                    id: "gate_door",
                    label: "城门洞送别",
                    category: "interact",
                    worldX: doorX,
                    worldY: 94,
                    depth: 0,
                    primary: true,
                    urgent: true,
                    groundRingRadius: 36,
                    groundY: 0,
                    depthAlignTolerance: INTERACT_DEPTH_REACH,
                    promptYieldRadius: 64,
                }],
            };
        }
        if (p.phase === "gate-wait") {
            return {
                actorRole: "xiaoman",
                cue: "牵",
                headline: "门后传来两下轻叩 —— 持续按住 [E] 伸手牵起周戍（勿松手）",
                urgent: true,
                waypoints: [{
                    id: "gate_hand",
                    label: "伸手牵起",
                    category: "interact",
                    worldX: doorX + 30,
                    worldY: 84,
                    depth: 0,
                    primary: true,
                    urgent: true,
                    depthAlignTolerance: 0,
                    promptYieldRadius: 80,
                }],
            };
        }
        return {
            actorRole: role,
            cue: "行",
            headline: "沿门外小道向右走出城门",
            urgent: false,
            waypoints: [{
                id: "gate_exit",
                label: "门外小道",
                category: "move",
                worldX: exitX,
                worldY: 74,
                depth: 0,
                primary: true,
                depthAlignTolerance: 0,
            }],
        };
    }

    // ── 9. 双人线起点：城外巷路（gatepath） ──
    if (key === "gatepath") {
        const gp = p.room.story?.gatepath;
        const carryX = gp?.carryX ?? (p.ox + 840);
        const exitX = gp?.exitX ?? (p.ox + 980);
        if (!p.carryOn) {
            const carryRingR = 22;
            const stair = p.room.stairs[0];
            const platformY = stair !== undefined ? stair.y1 : 48;
            return {
                actorRole: "zhoushu",
                cue: "行",
                headline: "牵起小满沿巷路向右，踏上高石阶背起她",
                urgent: false,
                stepProgress: { current: 1, total: 2 },
                waypoints: [{
                    id: "gp_carry",
                    label: "高石阶前",
                    category: "move",
                    worldX: carryX + carryRingR,
                    worldY: platformY + 48,
                    depth: 0,
                    primary: true,
                    groundRingRadius: carryRingR,
                    groundY: platformY,
                    depthAlignTolerance: 0,
                }],
            };
        }
        return {
            actorRole: "zhoushu",
            cue: "行",
            headline: "背起小满踏上高石阶，从平台尽头启程护送",
            urgent: false,
            stepProgress: { current: 2, total: 2 },
            waypoints: [{
                id: "gp_exit",
                label: "山路入口",
                category: "move",
                worldX: exitX,
                worldY: 94,
                depth: 0,
                primary: true,
                depthAlignTolerance: 0,
            }],
        };
    }

    // ── 10. 男主线五段护送（escort1 ~ escort5） ──
    if (key === "escort1" || key === "escort2" || key === "escort3" || key === "escort4" || key === "escort5") {
        const exitX = p.room.campaign?.exitX ?? (p.room.maxX - 100);

        // escort3 安全工台专项分步引导
        if (key === "escort3") {
            const crafted = p.craftBench.firstCraftDone;
            const benchBox = findBoxById(p, "e3_bench");
            const benchX = benchBox?.cx ?? (p.ox + 620);
            const benchDepth = benchBox?.depth ?? 16;
            if (!crafted) {
                return {
                    actorRole: "zhoushu",
                    cue: "机",
                    headline: p.inCraftBenchReach()
                        ? "按 [E] 打开安全工台，使用筹码改制专属火铳"
                        : "走到山腰安全工台旁按 [E] 改制武器",
                    urgent: false,
                    stepProgress: { current: 1, total: 2 },
                    waypoints: [{
                        id: "e3_bench",
                        label: "安全工台",
                        category: "interact",
                        worldX: benchX,
                        worldY: 66,
                        depth: benchDepth,
                        primary: true,
                        groundRingRadius: 36,
                        groundY: 0,
                        depthAlignTolerance: 0,
                        promptYieldRadius: 72,
                    }],
                };
            }
            const wps: ObjectiveWaypoint[] = [{
                id: "e3_exit",
                label: "出站门柱",
                category: "move",
                worldX: exitX,
                worldY: 82,
                depth: 0,
                primary: true,
                depthAlignTolerance: 0,
            }];
            const target = findNearestAliveEnemy(p, false);
            if (target !== undefined) {
                wps.push({
                    id: "e3_target",
                    label: "试射木靶",
                    category: "combat",
                    worldX: target.x,
                    worldY: target.y + target.h + 18,
                    depth: target.depth,
                    primary: false,
                    depthAlignTolerance: 0,
                });
            }
            return {
                actorRole: "zhoushu",
                cue: "行",
                headline: "改制完成！可对右侧木靶试射新枪，随后向右出站再背小满",
                urgent: false,
                stepProgress: { current: 2, total: 2 },
                waypoints: wps,
            };
        }

        // escort1 / 2 / 4 / 5 护送突围与取材
        const enemy = findNearestAliveEnemy(p, true);
        const aliveCount = countAliveEnemies(p);
        const wps: ObjectiveWaypoint[] = [];

        // 筹码未拾取时在 escort2 提供最近一枚筹码次信标
        if (key === "escort2" && p.pickups.length > 0) {
            let bestPk = p.pickups[0];
            let bestD = 1e9;
            let pi = 0;
            for (pi = 0; pi < p.pickups.length; pi++) {
                const pk = p.pickups[pi];
                if (pk.kind !== "wood" && pk.kind !== "bell") continue;
                const d = Math.abs(pk.x - p.player.x);
                if (d < bestD) {
                    bestD = d;
                    bestPk = pk;
                }
            }
            if (bestPk !== undefined && (bestPk.kind === "wood" || bestPk.kind === "bell")) {
                wps.push({
                    id: "e2_pk_" + bestPk.id,
                    label: bestPk.kind === "bell" ? "铃纹筹" : "木纹筹",
                    category: "interact",
                    worldX: bestPk.x,
                    worldY: bestPk.y + 34,
                    depth: bestPk.depth ?? 0,
                    primary: false,
                    depthAlignTolerance: INTERACT_DEPTH_REACH,
                    promptYieldRadius: 48,
                });
            }
        }

        const exitLabel = key === "escort5" ? "北塔门前" : (key === "escort2" ? "粮棚出口" : "安全出口");
        const exitWp: ObjectiveWaypoint = {
            id: key + "_exit",
            label: exitLabel,
            category: "move",
            worldX: exitX,
            worldY: 82,
            depth: 0,
            primary: true,
            depthAlignTolerance: 0,
        };
        wps.unshift(exitWp);

        if (enemy !== undefined && enemy.warn) {
            wps.push({
                id: key + "_warn_enemy",
                label: "举铳敌兵",
                category: "combat",
                worldX: enemy.x,
                worldY: enemy.y + enemy.h + 22,
                depth: enemy.depth,
                primary: false,
                urgent: true,
                depthAlignTolerance: 0,
            });
            return {
                actorRole: "zhoushu",
                cue: "警",
                headline: "敌兵举铳 —— 贴掩体按住 [SHIFT] 挡弹或翻滚避开，按 [Q] 可慢时换弹",
                urgent: true,
                waypoints: wps,
            };
        }

        if (p.reloadOpen) {
            return {
                actorRole: "zhoushu",
                cue: "弹",
                headline: "慢时换弹：从左下起点一笔连至右上复位（经铃纹/灯纹获特效）",
                urgent: false,
                waypoints: [],
            };
        }

        if (key === "escort2" && p.pickups.length > 0) {
            return {
                actorRole: "zhoushu",
                cue: "筹",
                headline: "背负小满沿途拾取木纹筹与铃纹筹（下段工台改制用），向右出棚",
                urgent: false,
                waypoints: wps,
            };
        }

        const headline = aliveCount > 0
            ? (key === "escort5"
                ? "带着改制火铳突破塔前敌兵，护小满直抵北塔门前"
                : "背负小满突破拦路敌兵向右脱身（[Q] 或右键可开慢时换弹盘）")
            : (key === "escort5"
                ? "前方就是北塔！背着小满向右抵达塔门"
                : "敌阻已清，背着小满向右抵达安全出口");
        return {
            actorRole: "zhoushu",
            cue: aliveCount > 0 ? "战" : "行",
            headline,
            urgent: false,
            waypoints: wps,
        };
    }

    // ── 11. 小满真 3D · 城外（outside） ──
    if (key === "outside") {
        if (!p.cartDocked) {
            const handleX = p.cartAxle + p.room.cart.handleOffset;
            const onUpper = p.player.y >= p.room.cart.baseY - 25;
            if (!onUpper) {
                const stair = p.room.stairs[0];
                const sx = stair !== undefined ? stair.x1 : (p.ox + 128);
                return {
                    actorRole: "xiaoman",
                    cue: "行",
                    headline: "先沿左侧石阶登上二楼台面，去找红布车右柄",
                    urgent: false,
                    stepProgress: { current: 1, total: 3 },
                    waypoints: [{
                        id: "out_stair_up",
                        label: "左侧石阶",
                        category: "move",
                        worldX: sx,
                        worldY: p.room.cart.baseY + 24,
                        depth: 0,
                        primary: true,
                        depthAlignTolerance: 0,
                    }],
                };
            }
            if (p.gripping) {
                const stopX = p.room.cart.endX + p.room.cart.handleOffset;
                return {
                    actorRole: "xiaoman",
                    cue: "机",
                    headline: "持续按住 [E]+[D] 拉着红布车走到右侧光环处落窝",
                    urgent: false,
                    stepProgress: { current: 1, total: 3 },
                    waypoints: [{
                        id: "out_cart_dock",
                        label: "拉至此处",
                        category: "interact",
                        worldX: stopX,
                        worldY: p.room.cart.baseY + 26,
                        depth: p.room.cart.depth ?? 0,
                        primary: true,
                        groundRingRadius: 20,
                        groundY: p.room.cart.baseY,
                        depthAlignTolerance: 0,
                        promptYieldRadius: 0,
                    }],
                };
            }
            return {
                actorRole: "xiaoman",
                cue: "机",
                headline: p.cartHandleInReach()
                    ? "按住 [E]+[D] 把红布车向右拉入空车窝"
                    : "走到红布车右侧车柄处，按住 [E]+[D] 拉入空车窝",
                urgent: false,
                stepProgress: { current: 1, total: 3 },
                waypoints: [{
                    id: "out_cart_handle",
                    label: "红布车右柄",
                    category: "interact",
                    worldX: handleX,
                    worldY: p.room.cart.baseY + p.room.cart.bodyH + 26,
                    depth: 0,
                    primary: true,
                    depthAlignTolerance: 28,
                    promptYieldRadius: 64,
                }],
            };
        }
        const archCx = (p.room.arch.x0 + p.room.arch.x1) * 0.5;
        const archRingR = 32;
        const inOrPastArch = p.checkpoint >= p.room.arch.x1
            || (p.player.y <= p.room.arch.y + 22 && p.player.x >= archCx - archRingR);
        if (!inOrPastArch) {
            if (p.player.y > p.room.arch.y + 22) {
                const stair = p.room.stairs[0];
                const sx = stair !== undefined ? stair.x0 - 4 : (p.ox + 52);
                return {
                    actorRole: "xiaoman",
                    cue: "行",
                    headline: "车轮落窝、拱栓已收！返回左侧石阶下回地面",
                    urgent: false,
                    stepProgress: { current: 2, total: 3 },
                    waypoints: [{
                        id: "out_stair_down",
                        label: "下楼石阶",
                        category: "move",
                        worldX: sx,
                        worldY: 42,
                        depth: 0,
                        primary: true,
                        depthAlignTolerance: 0,
                        promptYieldRadius: 68,
                    }],
                };
            }
            return {
                actorRole: "xiaoman",
                cue: "潜",
                headline: "走到低矮拱洞口，按住 [CTRL] 蹲伏向右穿过矮拱",
                urgent: false,
                stepProgress: { current: 2, total: 3 },
                waypoints: [{
                    id: "out_arch",
                    label: "低矮拱洞",
                    category: "move",
                    worldX: archCx,
                    worldY: 32,
                    depth: 0,
                    primary: true,
                    groundRingRadius: archRingR,
                    groundY: 0,
                    depthAlignTolerance: 36,
                    promptYieldRadius: 66,
                }],
            };
        }
        return {
            actorRole: "xiaoman",
            cue: "行",
            headline: p.player.x < p.room.arch.x1
                ? "保持 [CTRL] 蹲伏穿出矮拱，沿墙根小路向右前往北塔"
                : "沿墙根小路向右，朝远方北塔灯火前行",
            urgent: false,
            stepProgress: { current: 3, total: 3 },
            waypoints: [{
                id: "out_exit",
                label: "墙根去路",
                category: "move",
                worldX: p.ox + 1160,
                worldY: 84,
                depth: 0,
                primary: true,
                depthAlignTolerance: 0,
            }],
        };
    }

    // ── 12. 小满真 3D · 废弃村庄（village） ──
    if (key === "village") {
        const tableCx = (p.room.arch.x0 + p.room.arch.x1) * 0.5;
        if (p.scavChase) {
            return {
                actorRole: "xiaoman",
                cue: "危",
                headline: "拾荒者追来 —— 速按 [CTRL] 钻进木桌底下甩开视线！",
                urgent: true,
                stepProgress: { current: 2, total: 3 },
                waypoints: [{
                    id: "vil_table_hide",
                    label: "钻进桌底",
                    category: "defend",
                    worldX: tableCx,
                    worldY: 28,
                    depth: 0,
                    primary: true,
                    urgent: true,
                    groundRingRadius: 38,
                    groundY: 0,
                    depthAlignTolerance: 32,
                    promptYieldRadius: 56,
                }],
            };
        }
        if (p.passed) {
            const culvX = p.ox + (CULVERT.left + CULVERT.right) * 0.5;
            const culvDepth = (CULVERT.front + CULVERT.back) * 0.5;
            return {
                actorRole: "xiaoman",
                cue: "潜",
                headline: "走到右侧后墙暗渠口，按 [W] 贴近后墙并按 [CTRL] 蹲伏钻入",
                urgent: false,
                stepProgress: { current: 3, total: 3 },
                waypoints: [{
                    id: "vil_culvert",
                    label: "后墙暗渠",
                    category: "move",
                    worldX: culvX,
                    worldY: 30,
                    depth: culvDepth,
                    primary: true,
                    groundRingRadius: 32,
                    groundY: 0,
                    depthAlignTolerance: 24,
                    promptYieldRadius: 58,
                }],
            };
        }
        if (p.hasBottle) {
            const basinX = p.room.basinX ?? (p.ox + 548);
            const brickX = p.room.brickX ?? (p.ox + 608);
            return {
                actorRole: "xiaoman",
                cue: "诱",
                headline: "按住 [F] 瞄准右侧铁盆或砖地松手投瓶，引开拾荒者",
                urgent: false,
                stepProgress: { current: 2, total: 3 },
                waypoints: [
                    {
                        id: "vil_basin",
                        label: "投向铁盆",
                        category: "throw",
                        worldX: basinX,
                        worldY: 22,
                        depth: 18,
                        primary: true,
                        groundRingRadius: 30,
                        groundY: 0,
                        depthAlignTolerance: 0,
                        promptYieldRadius: 0,
                    },
                    {
                        id: "vil_brick",
                        label: "砖地响点",
                        category: "throw",
                        worldX: brickX,
                        worldY: 16,
                        depth: 0,
                        primary: false,
                        groundRingRadius: 24,
                        groundY: 0,
                        depthAlignTolerance: 0,
                        promptYieldRadius: 0,
                    },
                ],
            };
        }
        if (p.scavState === "turn" || p.scavState === "walk" || p.scavState === "stall") {
            const passX = p.room.passLine ?? (p.ox + 440);
            return {
                actorRole: "xiaoman",
                cue: "潜",
                headline: "拾荒者已被声响引开 —— 趁隙从桌前绕行或按 [CTRL] 钻过桌底！",
                urgent: false,
                stepProgress: { current: 2, total: 3 },
                waypoints: [{
                    id: "vil_pass",
                    label: "越过院中",
                    category: "move",
                    worldX: passX + 18,
                    worldY: 34,
                    depth: 0,
                    primary: true,
                    depthAlignTolerance: 0,
                    promptYieldRadius: 62,
                }],
            };
        }
        const bottle = p.room.bottle;
        return {
            actorRole: "xiaoman",
            cue: "潜",
            headline: "先到左侧瓶架旁按 [E] 拾起陶瓶，再投响引开拾荒者",
            urgent: false,
            stepProgress: { current: 1, total: 3 },
            waypoints: [{
                id: "vil_bottle",
                label: "瓶架拾瓶",
                category: "interact",
                worldX: bottle?.x ?? (p.ox + 112),
                worldY: (bottle?.y ?? 52) + 22,
                depth: 0,
                primary: true,
                depthAlignTolerance: 36,
                promptYieldRadius: 60,
            }],
        };
    }

    // ── 13. 小满真 3D · 北塔森林（forest） ──
    if (key === "forest") {
        const burrowX0 = p.ox + FOREST_BURROW.x;
        const burrowX1 = burrowX0 + FOREST_BURROW.w;
        const burrowCx = (burrowX0 + burrowX1) * 0.5;
        const burrowRingR = 32;
        const burrowDepth = (FOREST_BURROW.depth.min + FOREST_BURROW.depth.max) * 0.5;
        const burrowDepthTol = 50;
        const creekCx = p.ox + 1220;
        const exitX = p.ox + 1500;
        if (p.dogState === "chase") {
            const shelters: {
                x: number;
                depth: number;
                tol: number;
                minX: number;
                maxX: number;
                minD: number;
                maxD: number;
                ringR: number;
                label: string;
            }[] = [
                {
                    x: burrowCx,
                    depth: burrowDepth,
                    tol: burrowDepthTol,
                    minX: burrowX0,
                    maxX: burrowX1,
                    minD: FOREST_BURROW.depth.min,
                    maxD: FOREST_BURROW.depth.max,
                    ringR: 34,
                    label: "树根窄洞",
                },
            ];
            let bi = 0;
            for (bi = 0; bi < FOREST_BUSH_ZONES.length; bi++) {
                const bz = FOREST_BUSH_ZONES[bi];
                const bx0 = p.ox + bz.x0;
                const bx1 = p.ox + bz.x1;
                const bdMid = (bz.depth.min + bz.depth.max) * 0.5;
                const bdHalf = (bz.depth.max - bz.depth.min) * 0.5;
                shelters.push({
                    x: (bx0 + bx1) * 0.5,
                    depth: bdMid,
                    tol: Math.max(36, Math.round(bdHalf)),
                    minX: bx0,
                    maxX: bx1,
                    minD: bz.depth.min,
                    maxD: bz.depth.max,
                    ringR: Math.min(34, Math.max(24, Math.round((bx1 - bx0) * 0.42))),
                    label: bz.label,
                });
            }
            let best = shelters[0];
            let bestDist = Math.abs(p.player.x - best.x);
            let si = 1;
            for (si = 1; si < shelters.length; si++) {
                const d = Math.abs(p.player.x - shelters[si].x);
                if (d < bestDist) {
                    bestDist = d;
                    best = shelters[si];
                }
            }
            const inShelter = p.player.crouch
                && p.player.x >= best.minX && p.player.x <= best.maxX
                && p.player.depth >= best.minD && p.player.depth <= best.maxD;
            return {
                actorRole: "xiaoman",
                cue: "危",
                headline: inShelter
                    ? "已入隐蔽区 —— 保持 [CTRL] 伏低不动，等猎犬退回！"
                    : "猎犬追来 —— 速按 [CTRL] 伏低躲进光环内的草丛或树根窄洞！",
                urgent: true,
                waypoints: [{
                    id: "for_hide",
                    label: best.label,
                    category: "defend",
                    worldX: best.x,
                    worldY: 30,
                    depth: best.depth,
                    primary: true,
                    urgent: true,
                    groundRingRadius: best.ringR,
                    groundY: 0,
                    depthAlignTolerance: best.tol,
                }],
            };
        }
        if (p.dogState === "ear") {
            return {
                actorRole: "xiaoman",
                cue: "警",
                headline: "猎犬竖耳警觉 —— 立刻按住 [CTRL] 伏低不动，等它退回",
                urgent: true,
                waypoints: [{
                    id: "for_dog",
                    label: "警觉猎犬",
                    category: "combat",
                    worldX: p.dogX,
                    worldY: 56,
                    depth: 6,
                    primary: true,
                    urgent: true,
                    depthAlignTolerance: 0,
                }],
            };
        }
        const inBurrowRing = p.player.crouch
            && p.player.x >= burrowCx - burrowRingR
            && p.player.depth >= FOREST_BURROW.depth.min
            && p.player.depth <= FOREST_BURROW.depth.max;
        const passedBurrow = p.player.x >= burrowX1 || inBurrowRing;
        if (!passedBurrow) {
            return {
                actorRole: "xiaoman",
                cue: "潜",
                headline: "按住 [CTRL] 蹲伏穿过前方树根窄洞",
                urgent: false,
                stepProgress: { current: 1, total: 3 },
                waypoints: [{
                    id: "for_burrow",
                    label: "树根窄洞",
                    category: "move",
                    worldX: burrowCx,
                    worldY: 28,
                    depth: burrowDepth,
                    primary: true,
                    groundRingRadius: burrowRingR,
                    groundY: 0,
                    depthAlignTolerance: burrowDepthTol,
                }],
            };
        }
        if (p.player.x < p.ox + 1160) {
            return {
                actorRole: "xiaoman",
                cue: "潜",
                headline: p.player.x < burrowX1
                    ? "保持 [CTRL] 穿出树根窄洞，随后借高草丛避开巡逻猎犬前往溪湾"
                    : "按住 [CTRL] 躲进高草丛隐蔽或 [SHIFT] 轻步避开猎犬，前往溪湾",
                urgent: false,
                stepProgress: { current: 2, total: 3 },
                waypoints: [{
                    id: "for_creek",
                    label: "溪湾去路",
                    category: "move",
                    worldX: creekCx,
                    worldY: 48,
                    depth: 0,
                    primary: true,
                    depthAlignTolerance: 0,
                }],
            };
        }
        return {
            actorRole: "xiaoman",
            cue: "行",
            headline: "踏过溪湾，沿林缘走向远方北塔孤灯",
            urgent: false,
            stepProgress: { current: 3, total: 3 },
            waypoints: [{
                id: "for_exit",
                label: "北塔林缘",
                category: "move",
                worldX: exitX,
                worldY: 74,
                depth: 0,
                primary: true,
                depthAlignTolerance: 0,
            }],
        };
    }

    // ── 14. 终章 · 北塔（tower） ──
    if (key === "tower") {
        const doorX = p.room.story?.tower?.doorX ?? (p.ox + 445);
        const deskX = p.ox + 605;
        const towerRole = actorRoleOf(p);
        if (p.phase === "tower-wait") {
            return {
                actorRole: towerRole,
                cue: "行",
                headline: "走到北塔木门前按 [E] 轻叩两下",
                urgent: false,
                stepProgress: { current: 1, total: 3 },
                waypoints: [{
                    id: "tow_door",
                    label: "北塔木门",
                    category: "interact",
                    worldX: doorX,
                    worldY: 82,
                    depth: 0,
                    primary: true,
                    depthAlignTolerance: 0,
                    promptYieldRadius: 68,
                }],
            };
        }
        if (p.phase === "tower-enter") {
            return {
                actorRole: towerRole,
                cue: "行",
                headline: "塔门已开，向右跨过门槛走向值夜桌",
                urgent: false,
                stepProgress: { current: 2, total: 3 },
                waypoints: [{
                    id: "tow_desk_walk",
                    label: "值夜桌",
                    category: "move",
                    worldX: deskX,
                    worldY: 54,
                    depth: 0,
                    primary: true,
                    depthAlignTolerance: 0,
                    promptYieldRadius: 240,
                }],
            };
        }
        if (p.phase === "tower-desk") {
            const nearDesk = p.isNearTowerDesk();
            return {
                actorRole: p.childMode ? "xiaoman" : "zhoushu",
                cue: "交",
                headline: nearDesk
                    ? "站在值夜桌前长按 [E]，交出红布袋、铜腰牌与纸条"
                    : "走近值夜桌前，再长按 [E] 交出红布袋、铜腰牌与纸条",
                urgent: nearDesk,
                stepProgress: { current: 3, total: 3 },
                waypoints: [{
                    id: "tow_desk_give",
                    label: nearDesk ? "长按交物" : "走近值夜桌",
                    category: nearDesk ? "interact" : "move",
                    worldX: deskX,
                    worldY: 54,
                    depth: 0,
                    primary: true,
                    urgent: nearDesk,
                    groundRingRadius: nearDesk ? 0 : 48,
                    groundY: 0,
                    depthAlignTolerance: nearDesk ? 0 : 72,
                    promptYieldRadius: 112,
                }],
            };
        }
        return emptyGuide(p);
    }

    // ── 15. 番外 · 博物馆西厅（museum） ──
    if (key === "museum") {
        const m = p.room.story?.museum;
        const cabX = m?.cabinetX ?? (p.ox + 200);
        const hallX = m?.hallX ?? (p.ox + 900);
        const lampX = m?.lampX ?? (p.ox + 1250);
        if (p.phase === "museum-cabinet") {
            return {
                actorRole: "zhoushu",
                cue: "瞻",
                headline: "走到玻璃展柜前按 [E] 收枪入袖",
                urgent: false,
                stepProgress: { current: 1, total: 4 },
                waypoints: [{
                    id: "mus_cab",
                    label: "铜腰牌展柜",
                    category: "interact",
                    worldX: cabX,
                    worldY: 78,
                    depth: 0,
                    primary: true,
                    depthAlignTolerance: 0,
                    promptYieldRadius: 68,
                }],
            };
        }
        if (p.phase === "museum-hall") {
            const atHall = p.player.x >= hallX;
            return {
                actorRole: "zhoushu",
                cue: atHall ? "听" : "行",
                headline: atHall
                    ? "已到西厅走廊 —— 按 [E] 倾听远处孩子的脚步声"
                    : "沿西厅长廊向右前行至走廊处，按 [E] 倾听孩子的脚步声",
                urgent: false,
                stepProgress: { current: 2, total: 4 },
                waypoints: [{
                    id: "mus_hall",
                    label: "西厅走廊",
                    category: atHall ? "interact" : "move",
                    worldX: hallX,
                    worldY: 84,
                    depth: 0,
                    primary: true,
                    depthAlignTolerance: 0,
                    promptYieldRadius: 72,
                }],
            };
        }
        if (p.phase === "museum-lamp") {
            return {
                actorRole: "zhoushu",
                cue: "灯",
                headline: "走到末厅西窗下按 [E]，把展灯转向西窗",
                urgent: false,
                stepProgress: { current: 3, total: 4 },
                waypoints: [{
                    id: "mus_lamp",
                    label: "末厅西窗灯",
                    category: "interact",
                    worldX: lampX,
                    worldY: 88,
                    depth: 0,
                    primary: true,
                    depthAlignTolerance: 0,
                    promptYieldRadius: 68,
                }],
            };
        }
        if (p.phase === "museum-return") {
            return {
                actorRole: "zhoushu",
                cue: "归",
                headline: "折返玻璃展柜旁按 [E] 轻敲两下",
                urgent: false,
                stepProgress: { current: 4, total: 4 },
                waypoints: [{
                    id: "mus_ret",
                    label: "回到展柜边",
                    category: "interact",
                    worldX: cabX,
                    worldY: 78,
                    depth: 0,
                    primary: true,
                    depthAlignTolerance: 0,
                    promptYieldRadius: 68,
                }],
            };
        }
        return {
            actorRole: "zhoushu",
            cue: "灯",
            headline: "西窗灯火常明，可在柜边按 [E] 静望或随时暂歇返回",
            urgent: false,
            stepProgress: { current: 4, total: 4 },
            waypoints: [],
        };
    }

    // ── 16. 第一幕无缝夜城（city_night）：周家后屋 → 集市布行 → 牌楼候检院 → 军粮棚 → 北城门 ──
    if (key === "city_night") {
        const px = p.player.x;
        const lag = makeLaggingCompanionWaypoint(p);
        if (p.phase === "prologue-escape") {
            return {
                actorRole: "xiaoman",
                cue: "危",
                headline: "快向右奔跑躲进倒柜后方！",
                urgent: true,
                stepProgress: { current: 1, total: 3 },
                waypoints: [{
                    id: "cn_cab", label: "倒柜躲避", category: "defend",
                    worldX: p.ox + PROLOGUE_CABINET_LOCAL_X, worldY: 42, depth: 0,
                    primary: true, urgent: true, groundRingRadius: 18, groundY: 0,
                    depthAlignTolerance: 0, promptYieldRadius: 40,
                }],
            };
        }
        if (p.phase === "prologue-wait") {
            return {
                actorRole: "zhoushu",
                cue: "行",
                headline: "按 [W/S] 绕过倒柜走近小满，按 [E] 递出红布袋与铜腰牌",
                urgent: false,
                stepProgress: { current: 2, total: 3 },
                waypoints: [{
                    id: "cn_give", label: "倒柜后小满", category: "interact",
                    worldX: p.partner.x, worldY: p.partner.y + p.partner.h + 24, depth: p.partner.depth,
                    primary: true, depthAlignTolerance: INTERACT_DEPTH_REACH, promptYieldRadius: 56,
                }],
            };
        }
        if (p.phase === "prologue-follow") {
            const wps: ObjectiveWaypoint[] = [{
                id: "cn_house_door", label: "周家屋门", category: "move",
                worldX: 650, worldY: 74, depth: 0, primary: true,
                groundRingRadius: 24, groundY: 0,
                depthAlignTolerance: 0, promptYieldRadius: 68,
            }];
            if (lag !== undefined) wps.push(lag);
            return {
                actorRole: "zhoushu",
                cue: "行",
                headline: "带小满走出周家屋门，经后院往城西集市",
                urgent: false,
                stepProgress: { current: 3, total: 3 },
                waypoints: wps,
            };
        }
        if (p.phase === "city-explore") {
            // ── 分区 1：后院 (660..940) 与城西集市布行 (940..2740) ──
            if (px < 2740) {
                if (px < 940) {
                    const wps: ObjectiveWaypoint[] = [{
                        id: "cn_yard_gate", label: "院门入集市", category: "move",
                        worldX: 930, worldY: 74, depth: 0, primary: true,
                        groundRingRadius: 24, groundY: 0,
                        depthAlignTolerance: 0, promptYieldRadius: 64,
                    }];
                    if (lag !== undefined) wps.push(lag);
                    return {
                        actorRole: "zhoushu",
                        cue: "行",
                        headline: "护小满穿过后院，经院门前往城西集市",
                        urgent: false,
                        stepProgress: { current: 1, total: 3 },
                        waypoints: wps,
                    };
                }
                const z1Enemy = findActiveZoneEnemy(p, 900, 2760);
                const s2Board = findBoxById(p, "s2_board");
                const z1HasRemaining = hasAliveZoneEnemy(p, 900, 2760);
                if (z1Enemy !== undefined) {
                    const wps: ObjectiveWaypoint[] = [makeZoneEnemyWaypoint("cn_z1_enemy", z1Enemy, true)];
                    if (s2Board !== undefined && !s2Board.broken && !s2Board.hidden && Math.abs(px - s2Board.cx) <= 280) {
                        wps.push({
                            id: "cn_s2_board", label: "布行窗板", category: "interact",
                            worldX: s2Board.cx, worldY: Math.min(82, s2Board.y1 + 10), depth: s2Board.depth,
                            primary: false, depthAlignTolerance: INTERACT_DEPTH_REACH, promptYieldRadius: 62,
                        });
                    }
                    wps.push({
                        id: "cn_archway", label: "石牌楼", category: "move",
                        worldX: 2880, worldY: 84, depth: 0, primary: false,
                        depthAlignTolerance: 0, promptYieldRadius: 64,
                    });
                    return {
                        actorRole: "zhoushu",
                        cue: z1Enemy.warn ? "危" : "战",
                        headline: combatHeadlineForEnemy(z1Enemy, "贴掩体按 [Shift] 避弹，左键点射清除前方敌兵"),
                        urgent: z1Enemy.warn,
                        stepProgress: { current: 2, total: 3 },
                        waypoints: wps,
                    };
                }
                const wps: ObjectiveWaypoint[] = [{
                    id: "cn_archway", label: "石牌楼", category: "move",
                    worldX: 2880, worldY: 84, depth: 0, primary: true,
                    groundRingRadius: 28, groundY: 0,
                    depthAlignTolerance: 0, promptYieldRadius: 64,
                }];
                if (s2Board !== undefined && !s2Board.broken && !s2Board.hidden && Math.abs(px - s2Board.cx) <= 240) {
                    wps.push({
                        id: "cn_s2_board", label: "布行窗板", category: "interact",
                        worldX: s2Board.cx, worldY: Math.min(82, s2Board.y1 + 10), depth: s2Board.depth,
                        primary: false, depthAlignTolerance: INTERACT_DEPTH_REACH, promptYieldRadius: 62,
                    });
                }
                if (lag !== undefined) wps.push(lag);
                return {
                    actorRole: "zhoushu",
                    cue: "行",
                    headline: z1HasRemaining
                        ? "护小满穿过城西集市与布行，向东赴石牌楼"
                        : "集市道路已通，护小满向东赴石牌楼",
                    urgent: false,
                    stepProgress: { current: z1HasRemaining ? 2 : 3, total: 3 },
                    waypoints: wps,
                };
            }

            // ── 分区 2A：石牌楼与候检院 (2740..3880) ──
            if (px < 3880) {
                if (!p.run.c1Latch) {
                    const z2aEnemy = findActiveZoneEnemy(p, 2740, 3826);
                    const latchBox = findBoxById(p, "c1_latch");
                    const latchX = latchBox?.cx ?? 3746;
                    const latchY = latchBox !== undefined ? Math.min(72, latchBox.y1 + 4) : 56;
                    const latchWp: ObjectiveWaypoint = {
                        id: "cn_c1_latch", label: "粮棚侧门横闩", category: "interact",
                        worldX: latchX, worldY: latchY, depth: latchBox?.depth ?? 0,
                        primary: z2aEnemy === undefined,
                        groundRingRadius: z2aEnemy === undefined ? 24 : 0, groundY: 0,
                        depthAlignTolerance: INTERACT_DEPTH_REACH, promptYieldRadius: 62,
                    };
                    if (z2aEnemy !== undefined) {
                        return {
                            actorRole: "zhoushu",
                            cue: z2aEnemy.warn ? "危" : "战",
                            headline: combatHeadlineForEnemy(z2aEnemy, "清除候检院巡卒，再到粮棚侧门前按 [E] 抬起横闩"),
                            urgent: z2aEnemy.warn,
                            stepProgress: { current: 1, total: 4 },
                            waypoints: [makeZoneEnemyWaypoint("cn_z2a_enemy", z2aEnemy, true), latchWp],
                        };
                    }
                    const wps: ObjectiveWaypoint[] = [latchWp];
                    if (lag !== undefined) wps.push(lag);
                    return {
                        actorRole: "zhoushu",
                        cue: "锁",
                        headline: "走到粮棚侧门横闩前（中道），按 [E] 抬起横闩开道",
                        urgent: false,
                        stepProgress: { current: 1, total: 4 },
                        waypoints: wps,
                    };
                }
                const wps: ObjectiveWaypoint[] = [{
                    id: "cn_granary_enter", label: "进军粮棚", category: "move",
                    worldX: 3920, worldY: 74, depth: 0, primary: true,
                    groundRingRadius: 26, groundY: 0,
                    depthAlignTolerance: 0, promptYieldRadius: 64,
                }];
                if (lag !== undefined) wps.push(lag);
                return {
                    actorRole: "zhoushu",
                    cue: "行",
                    headline: "侧门已开，带小满穿过门洞进入军粮棚",
                    urgent: false,
                    stepProgress: { current: 2, total: 4 },
                    waypoints: wps,
                };
            }

            // ── 分区 2B：军粮棚与红布板车 (3880..5340) ──
            if (px < 5340) {
                const z2bEnemy = findActiveZoneEnemy(p, 3840, 5264);
                const cart = p.room.cart;
                const cartDepth = cart.depth ?? 0;
                const handleX = p.cartAxle + cart.handleOffset;
                if (!p.cartDocked) {
                    if (p.gripping) {
                        const wps: ObjectiveWaypoint[] = [{
                            id: "cn_cart_dock", label: "石槽轮窝", category: "move",
                            worldX: cart.endX, worldY: 38, depth: cartDepth, primary: true,
                            groundRingRadius: 30, groundY: cart.baseY,
                            depthAlignTolerance: 0, promptYieldRadius: 56,
                        }];
                        if (z2bEnemy !== undefined) {
                            wps.push(makeZoneEnemyWaypoint("cn_z2b_enemy", z2bEnemy, false));
                        }
                        return {
                            actorRole: "zhoushu",
                            cue: z2bEnemy?.warn ? "危" : "车",
                            headline: z2bEnemy?.warn
                                ? "敌兵举铳 —— 松开避弹或借车体挡弹，把车推入右侧轮窝"
                                : "按住 [D] 将红布板车推入右侧石槽轮窝",
                            urgent: z2bEnemy?.warn === true,
                            stepProgress: { current: 2, total: 4 },
                            waypoints: wps,
                        };
                    }
                    const handleWp: ObjectiveWaypoint = {
                        id: "cn_cart", label: "红布车柄", category: "interact",
                        worldX: handleX, worldY: 42, depth: cartDepth,
                        primary: true,
                        groundRingRadius: 24, groundY: cart.baseY,
                        depthAlignTolerance: INTERACT_DEPTH_REACH, promptYieldRadius: 64,
                    };
                    const blockingEnemy = z2bEnemy !== undefined
                        && (z2bEnemy.warn || z2bEnemy.x < handleX + 60 || Math.abs(z2bEnemy.x - px) < 260);
                    if (blockingEnemy && z2bEnemy !== undefined) {
                        handleWp.primary = false;
                        handleWp.groundRingRadius = 0;
                        return {
                            actorRole: "zhoushu",
                            cue: z2bEnemy.warn ? "危" : "战",
                            headline: combatHeadlineForEnemy(z2bEnemy, "清除粮棚敌兵，再握住红布板车车柄推入轮窝"),
                            urgent: z2bEnemy.warn,
                            stepProgress: { current: 2, total: 4 },
                            waypoints: [makeZoneEnemyWaypoint("cn_z2b_enemy", z2bEnemy, true), handleWp],
                        };
                    }
                    const wps: ObjectiveWaypoint[] = [handleWp];
                    const curtain = findBoxById(p, "c2_curtain");
                    const post = findBoxById(p, "c2_post");
                    if (curtain !== undefined && curtain.hidden && post !== undefined && !post.broken && Math.abs(px - post.cx) <= 320) {
                        wps.push({
                            id: "cn_c2_post", label: "拉下木帘", category: "interact",
                            worldX: post.cx, worldY: 76, depth: post.depth,
                            primary: false, depthAlignTolerance: INTERACT_DEPTH_REACH, promptYieldRadius: 62,
                        });
                    }
                    wps.push({
                        id: "cn_cart_dock", label: "石槽轮窝", category: "move",
                        worldX: cart.endX, worldY: 38, depth: cartDepth, primary: false,
                        groundRingRadius: 26, groundY: cart.baseY,
                        depthAlignTolerance: 0, promptYieldRadius: 56,
                    });
                    if (z2bEnemy !== undefined) {
                        wps.push(makeZoneEnemyWaypoint("cn_z2b_enemy", z2bEnemy, false));
                    }
                    return {
                        actorRole: "zhoushu",
                        cue: "车",
                        headline: resolveGranaryHeadline(p, true),
                        urgent: false,
                        stepProgress: { current: 2, total: 4 },
                        waypoints: wps,
                    };
                }
                if (!p.run.c2Latch) {
                    const latchBox = findBoxById(p, "c2_latch");
                    const latchWp: ObjectiveWaypoint = {
                        id: "cn_c2_latch", label: "连杆抬闩", category: "interact",
                        worldX: latchBox?.cx ?? 5056, worldY: 56, depth: latchBox?.depth ?? 0,
                        primary: true, groundRingRadius: 24, groundY: 0,
                        depthAlignTolerance: INTERACT_DEPTH_REACH, promptYieldRadius: 62,
                    };
                    const wps: ObjectiveWaypoint[] = [latchWp];
                    if (z2bEnemy !== undefined) {
                        wps.push(makeZoneEnemyWaypoint("cn_z2b_enemy", z2bEnemy, false));
                    }
                    return {
                        actorRole: "zhoushu",
                        cue: z2bEnemy?.warn ? "危" : "锁",
                        headline: z2bEnemy?.warn
                            ? "注意敌兵举铳 —— 贴掩体还击后到连杆前按 [E] 抬闩"
                            : "车轮已入窝 —— 到右侧连杆前按 [E] 抬闩打开北城门通道",
                        urgent: z2bEnemy?.warn === true,
                        stepProgress: { current: 3, total: 4 },
                        waypoints: wps,
                    };
                }
            }

            // ── 粮棚通道已开，直赴北城门广场 (x >= 5540 无缝转入 gate-idle) ──
            const exitWps: ObjectiveWaypoint[] = [{
                id: "cn_gate_square", label: "北城门广场", category: "move",
                worldX: 5560, worldY: 74, depth: 0, primary: true,
                groundRingRadius: 30, groundY: 0,
                depthAlignTolerance: 0, promptYieldRadius: 64,
            }];
            if (lag !== undefined) exitWps.push(lag);
            return {
                actorRole: "zhoushu",
                cue: "行",
                headline: "直行走出军粮棚，进入北城门广场",
                urgent: false,
                stepProgress: { current: 4, total: 4 },
                waypoints: exitWps,
            };
        }

        // ── 分区 3：北城门守点与分叉（gate-idle / gate-hold / gate-send / gate-wait / gate-walk）──
        const g = p.room.story?.gate;
        if (g !== undefined) {
            if (p.phase === "gate-idle") {
                const partnerReady = p.isGatePartnerReady();
                const nearWinch = p.isNearGateWinchZone();
                const atWinch = p.isAtGateWinch();
                const winchOnRight = px < g.winchX;
                const sideZh = winchOnRight ? "右侧" : "左侧";
                const needReturn = !p.gateNeedConfirm && partnerReady && !atWinch;
                const urgent = p.gateNeedConfirm || needReturn;
                const headline = p.gateNeedConfirm
                    ? (nearWinch ? "按 [E] 确认重新开启 45 秒守门" : ("前往" + sideZh + "绞盘按 [E] 重新开启 45 秒守门"))
                    : (needReturn
                        ? ("小满已到门洞 —— 速到" + sideZh + "绞盘中道（或近处按 [E]）开启守点")
                        : (atWinch
                            ? "守在绞盘处，待小满至右侧门洞即开启 45 秒守点"
                            : ("前往" + sideZh + "绞盘就位，待小满至门洞开启 45 秒守点")));
                return {
                    actorRole: "zhoushu",
                    cue: p.gateNeedConfirm ? "警" : "守",
                    headline,
                    urgent,
                    stepProgress: { current: 1, total: 4 },
                    waypoints: [{
                        id: "cn_winch", label: needReturn ? "绞盘就位" : "城门绞盘", category: "defend",
                        worldX: g.winchX, worldY: 66, depth: 0, primary: true, urgent,
                        groundRingRadius: 34, groundY: 0,
                        depthAlignTolerance: INTERACT_DEPTH_REACH, promptYieldRadius: 56,
                    }],
                };
            }
            if (p.phase === "gate-hold") {
                const remain = Math.max(0, Math.ceil((g.holdTicks - p.gateTick) / 60));
                const enemy = findNearestAliveEnemy(p, true);
                const hasAlive = enemy !== undefined;
                const threatened = enemy !== undefined && enemy.warn;
                const wrongSide = p.coverHug && hasAlive && !p.coverBlocking;
                const barricadeCoverX = g.doorX - 358; // 6182，紧贴街垒左侧（6200..6280）
                const wps: ObjectiveWaypoint[] = [];
                if (enemy !== undefined) {
                    wps.push({
                        id: "cn_gate_enemy",
                        label: threatened ? "举铳来敌" : "来犯敌兵",
                        category: "combat",
                        worldX: enemy.x,
                        worldY: enemy.y + enemy.h + 22,
                        depth: enemy.depth,
                        primary: true,
                        urgent: threatened,
                        depthAlignTolerance: 0,
                        promptYieldRadius: 0,
                    });
                }
                if (wrongSide || !p.coverHug || wps.length === 0) {
                    wps.push({
                        id: "cn_gate_barricade",
                        label: enemy === undefined ? "守住街垒" : "街垒左侧掩体",
                        category: "defend",
                        worldX: barricadeCoverX,
                        worldY: 52,
                        depth: 0,
                        primary: enemy === undefined,
                        urgent: wrongSide,
                        groundRingRadius: 22,
                        groundY: 0,
                        depthAlignTolerance: INTERACT_DEPTH_REACH,
                        promptYieldRadius: 68,
                    });
                }
                const lowHp = p.hp * 100 < 80 * Math.max(1, p.maxHp);
                const headline = threatened
                    ? ("敌兵举铳（余 " + remain + " 秒）—— 贴街垒按 [Shift] 挡弹或先手击倒！")
                    : (wrongSide
                        ? "背向来敌无法挡弹 —— 换到街垒左侧贴靠挡弹！"
                        : ("死守北城门（余 " + remain + " 秒）· 贴街垒按 [Shift] 挡弹并瞄射"));
                return {
                    actorRole: "zhoushu",
                    cue: (threatened || wrongSide) ? "警" : "守",
                    headline,
                    urgent: threatened || wrongSide || lowHp,
                    stepProgress: { current: 2, total: 4 },
                    waypoints: wps,
                };
            }
            if (p.phase === "gate-send") {
                return {
                    actorRole: "zhoushu",
                    cue: "送",
                    headline: "铁闸已起 —— 速到城门洞边按 [E] 送小满出城",
                    urgent: true,
                    stepProgress: { current: 3, total: 4 },
                    waypoints: [{
                        id: "cn_gate_send", label: "送小满出城", category: "interact",
                        worldX: g.doorX, worldY: 74, depth: 0, primary: true, urgent: true,
                        groundRingRadius: 34, groundY: 0,
                        depthAlignTolerance: INTERACT_DEPTH_REACH, promptYieldRadius: 64,
                    }],
                };
            }
            if (p.phase === "gate-wait") {
                return {
                    actorRole: "xiaoman",
                    cue: "牵",
                    headline: "门内传来两下轻敲 —— 持续按住 [E] 牵起哥哥的手（勿松手）",
                    urgent: true,
                    stepProgress: { current: 4, total: 4 },
                    waypoints: [{
                        id: "cn_gate_hand", label: "伸手牵起", category: "interact",
                        worldX: g.doorX + 30, worldY: 84, depth: 0, primary: true, urgent: true,
                        groundRingRadius: 24, groundY: 0,
                        depthAlignTolerance: 0, promptYieldRadius: 80,
                    }],
                };
            }
            if (p.phase === "gate-walk") {
                return {
                    actorRole: "xiaoman",
                    cue: "行",
                    headline: "向北走出城门，顺着远方微灯去北塔",
                    urgent: false,
                    stepProgress: { current: 4, total: 4 },
                    waypoints: [{
                        id: "cn_gate_exit", label: "城外北路", category: "move",
                        worldX: g.exitX, worldY: 74, depth: 0, primary: true,
                        groundRingRadius: 28, groundY: 0,
                        depthAlignTolerance: 0, promptYieldRadius: 68,
                    }],
                };
            }
        }
    }

    // ── 17. 第二幕男主线连续北山道（north_road）：城外高石阶 → 突围赴避风棚 → 工台改制 → 危崖赴北塔 ──
    if (key === "north_road") {
        const px = p.player.x;
        const carryX = p.room.story?.gatepath?.carryX ?? 760;
        const exitX = p.room.campaign?.exitX ?? 5440;
        const lag = makeLaggingCompanionWaypoint(p);

        // ── A1 段：牵手走到高石阶自动背起小满 ──
        if (!p.northCarryDone) {
            const wps: ObjectiveWaypoint[] = [{
                id: "nr_stairs", label: "高石阶背起", category: "move",
                worldX: carryX, worldY: 64, depth: 0, primary: true,
                groundRingRadius: 32, groundY: 36,
                depthAlignTolerance: 0, promptYieldRadius: 56,
            }];
            if (lag !== undefined) wps.push(lag);
            return {
                actorRole: "zhoushu",
                cue: "行",
                headline: "牵小满沿城外残坊向东行至高石阶，背起她上山",
                urgent: false,
                stepProgress: { current: 1, total: 5 },
                waypoints: wps,
            };
        }

        // ── A2 段：背负小满沿山道突围赴山腰避风棚 (760..2460) ──
        if (!p.northBenchRestDone) {
            const segAEnemy = findActiveZoneEnemy(p, carryX - 60, 2460);
            const shelterWp: ObjectiveWaypoint = {
                id: "nr_shelter", label: "山腰避风棚", category: "move",
                worldX: 2460, worldY: 74, depth: 0,
                primary: segAEnemy === undefined,
                groundRingRadius: segAEnemy === undefined ? 34 : 0, groundY: 0,
                depthAlignTolerance: 0, promptYieldRadius: 68,
            };
            if (segAEnemy !== undefined) {
                return {
                    actorRole: "zhoushu",
                    cue: segAEnemy.warn ? "危" : "战",
                    headline: combatHeadlineForEnemy(segAEnemy, "背负小满借掩体突围，清除前方山道敌兵"),
                    urgent: segAEnemy.warn,
                    stepProgress: { current: 2, total: 5 },
                    waypoints: [makeZoneEnemyWaypoint("nr_z0_enemy", segAEnemy, true), shelterWp],
                };
            }
            const wps: ObjectiveWaypoint[] = [shelterWp];
            // 若改制材料不足且近处有未拾取松木/铜铃，提供视野内次级信标
            const needWood = p.run.inventory.wood < 2;
            const needBell = p.run.inventory.bell < 2;
            let pi = 0;
            for (pi = 0; pi < p.pickups.length; pi++) {
                const pk = p.pickups[pi];
                if (p.run.taken[pk.id] === true) continue;
                const wanted = (pk.kind === "wood" && needWood) || (pk.kind === "bell" && needBell);
                if (wanted && pk.x <= 2440 && Math.abs(pk.x - px) <= 340) {
                    wps.push({
                        id: "nr_pk_" + pk.id, label: pk.label, category: "interact",
                        worldX: pk.x, worldY: pk.y + 38, depth: pk.depth ?? 0,
                        primary: false, depthAlignTolerance: 0, promptYieldRadius: 48,
                    });
                    break;
                }
            }
            return {
                actorRole: "zhoushu",
                cue: "行",
                headline: "背负小满沿北山道东行，前往山腰避风棚歇脚",
                urgent: false,
                stepProgress: { current: 2, total: 5 },
                waypoints: wps,
            };
        }

        // ── B 段：山腰避风棚工台改制与试射 (northBenchRestDone && !carryOn) ──
        if (!p.carryOn && px < 3080) {
            if (p.run.story.craftedWeapon === "") {
                return {
                    actorRole: "zhoushu",
                    cue: "工",
                    headline: p.inCraftBenchReach()
                        ? "按 [E] 打开改制工台强化火铳（也可直接继续东行）"
                        : "在山腰避风棚工台前按 [E] 改制火铳（也可直接继续东行）",
                    urgent: false,
                    stepProgress: { current: 3, total: 5 },
                    waypoints: [
                        {
                            id: "nr_bench", label: "改制工台", category: "interact",
                            worldX: 2620, worldY: 54, depth: 0, primary: true,
                            groundRingRadius: 36, groundY: 0,
                            depthAlignTolerance: 0, promptYieldRadius: 72,
                        },
                        {
                            id: "nr_leave_shelter", label: "东行离棚", category: "move",
                            worldX: 3080, worldY: 74, depth: 0, primary: false,
                            depthAlignTolerance: 0, promptYieldRadius: 64,
                        },
                    ],
                };
            }
            const wps: ObjectiveWaypoint[] = [{
                id: "nr_leave_shelter", label: "离棚赴北塔", category: "move",
                worldX: 3080, worldY: 74, depth: 0, primary: true,
                groundRingRadius: 30, groundY: 0,
                depthAlignTolerance: 0, promptYieldRadius: 64,
            }];
            if (px < 2860) {
                wps.push({
                    id: "nr_target", label: "草靶试射", category: "combat",
                    worldX: 2860, worldY: 96, depth: 16, primary: false,
                    depthAlignTolerance: 0, promptYieldRadius: 48,
                });
            }
            return {
                actorRole: "zhoushu",
                cue: "行",
                headline: "可对草靶试射新铳，向东离棚重新背起小满冲刺北塔",
                urgent: false,
                stepProgress: { current: 3, total: 5 },
                waypoints: wps,
            };
        }

        // ── C 段：危崖破晓最终突围，直抵北塔山门 (3080..5440) ──
        const segCEnemy = findActiveZoneEnemy(p, 3080, exitX + 100);
        const hasSegCEnemy = hasAliveZoneEnemy(p, 3080, exitX + 100);
        const exitWp: ObjectiveWaypoint = {
            id: "nr_tower_exit", label: "北塔山门", category: "move",
            worldX: exitX, worldY: 82, depth: 0,
            primary: segCEnemy === undefined,
            groundRingRadius: 36, groundY: 0,
            depthAlignTolerance: 0, promptYieldRadius: 68,
        };
        if (segCEnemy !== undefined) {
            return {
                actorRole: "zhoushu",
                cue: segCEnemy.warn ? "危" : "战",
                headline: combatHeadlineForEnemy(segCEnemy, "背负小满闯过危崖山道，清除前方阻路敌兵"),
                urgent: segCEnemy.warn,
                stepProgress: { current: 4, total: 5 },
                waypoints: [makeZoneEnemyWaypoint("nr_z2_enemy", segCEnemy, true), exitWp],
            };
        }
        return {
            actorRole: "zhoushu",
            cue: "行",
            headline: hasSegCEnemy
                ? "背负小满沿危崖山道突围，直抵远方北塔山门"
                : "前方道路已通，背小满直抵北塔山门",
            urgent: false,
            stepProgress: { current: hasSegCEnemy ? 4 : 5, total: 5 },
            waypoints: [exitWp],
        };
    }

    // ── 18. 第二幕小满线无缝合体 3D 大世界（xiaoman_journey）：城门风台 → 城外栈台低拱 → 空村暗渠 → 密林溪湾 → 北塔值夜室 ──
    if (key === "xiaoman_journey") {
        const px = p.player.x;
        // 1) 北塔门廊与值夜室段（x >= 5100 或已进入 tower-* 阶段）
        if (px >= XIAOMAN_WORLD.towerApproachX || p.phase.indexOf("tower-") === 0) {
            const doorX = XIAOMAN_WORLD.towerDoorX;
            const deskX = (XIAOMAN_WORLD.towerDeskX0 + XIAOMAN_WORLD.towerDeskX1) * 0.5;
            if (p.phase === "tower-wait") {
                const nearDoor = p.isNearTowerDoor();
                return {
                    actorRole: "xiaoman",
                    cue: nearDoor ? "叩" : "行",
                    headline: nearDoor ? "按 [E] 轻敲木门两下" : "走到北塔木门前，按 [E] 轻敲两下",
                    urgent: nearDoor,
                    stepProgress: { current: 1, total: 3 },
                    waypoints: [{
                        id: "xj_tower_door", label: "北塔木门", category: "interact",
                        worldX: doorX, worldY: 96, depth: 0, primary: true,
                        groundRingRadius: 34, groundY: 0, depthAlignTolerance: 0, promptYieldRadius: 68,
                    }],
                };
            }
            if (p.phase === "tower-enter") {
                return {
                    actorRole: "xiaoman",
                    cue: "行",
                    headline: "塔门已开 —— 跨过门槛，走向值夜桌",
                    urgent: false,
                    stepProgress: { current: 2, total: 3 },
                    waypoints: [{
                        id: "xj_tower_desk", label: "值夜桌", category: "move",
                        worldX: deskX, worldY: 56, depth: 0, primary: true,
                        groundRingRadius: 34, groundY: 0, depthAlignTolerance: 0, promptYieldRadius: 64,
                    }],
                };
            }
            if (p.phase === "tower-desk") {
                const nearDesk = p.isNearTowerDesk();
                return {
                    actorRole: "xiaoman",
                    cue: "交",
                    headline: nearDesk ? "长按 [E] 交出红布袋、铜腰牌与纸条" : "走到值夜桌前，长按 [E] 交出红布袋、铜腰牌与纸条",
                    urgent: nearDesk,
                    stepProgress: { current: 3, total: 3 },
                    waypoints: [{
                        id: "xj_tower_handover", label: "交物登籍", category: "interact",
                        worldX: deskX, worldY: 58, depth: 0, primary: true,
                        groundRingRadius: 36, groundY: 0, depthAlignTolerance: 0, promptYieldRadius: 72,
                    }],
                };
            }
            return emptyGuide(p);
        }

        // 2) 北塔密林与溪湾上山道段（x >= 2900）
        if (px >= XIAOMAN_WORLD.culvertX1) {
            if (p.dogState === "chase") {
                let nearBush = XIAOMAN_WORLD_BUSH_ZONES[0];
                let bestD = 1e9;
                let bi = 0;
                for (bi = 0; bi < XIAOMAN_WORLD_BUSH_ZONES.length; bi++) {
                    const bz = XIAOMAN_WORLD_BUSH_ZONES[bi];
                    const d = Math.abs((bz.x0 + bz.x1) * 0.5 - px);
                    if (d < bestD) { bestD = d; nearBush = bz; }
                }
                return {
                    actorRole: "xiaoman",
                    cue: "危",
                    headline: "猎犬追来了 —— 钻进草丛或树根窄洞蹲下，或过溪上山道甩开",
                    urgent: true,
                    stepProgress: { current: 3, total: 4 },
                    waypoints: [{
                        id: "xj_dog_cover", label: nearBush.label, category: "defend",
                        worldX: (nearBush.x0 + nearBush.x1) * 0.5, worldY: 42, depth: (nearBush.depth.min + nearBush.depth.max) * 0.5,
                        primary: true, urgent: true, groundRingRadius: 34, groundY: 0, depthAlignTolerance: 24, promptYieldRadius: 56,
                    }],
                };
            }
            if (p.dogState === "ear") {
                return {
                    actorRole: "xiaoman",
                    cue: "警",
                    headline: "猎犬竖耳了 —— 立刻停步并按住 [Ctrl] 蹲下别出声",
                    urgent: true,
                    stepProgress: { current: 3, total: 4 },
                    waypoints: [],
                };
            }
            if (px >= XIAOMAN_WORLD.forestCreekX0) {
                return {
                    actorRole: "xiaoman",
                    cue: "行",
                    headline: "北塔暖灯就在前方 —— 沿青石山道一路向东走到塔门",
                    urgent: false,
                    stepProgress: { current: 4, total: 4 },
                    waypoints: [{
                        id: "xj_road_tower", label: "北塔门廊", category: "move",
                        worldX: XIAOMAN_WORLD.towerDoorX, worldY: 96, depth: 0, primary: true,
                        groundRingRadius: 36, groundY: 0, depthAlignTolerance: 0, promptYieldRadius: 72,
                    }],
                };
            }
            return {
                actorRole: "xiaoman",
                cue: "潜",
                headline: "借草丛与树根窄洞避开猎犬，沿夜松林向东走到溪湾灯下",
                urgent: false,
                stepProgress: { current: 3, total: 4 },
                waypoints: [{
                    id: "xj_forest_creek", label: "溪湾水灯", category: "move",
                    worldX: XIAOMAN_WORLD.forestLanternX, worldY: 64, depth: 0, primary: true,
                    groundRingRadius: 32, groundY: 0, depthAlignTolerance: 0, promptYieldRadius: 68,
                }],
            };
        }

        // 3) 废弃空村与右墙砖拱暗渠段（x >= 1660）
        if (px >= XIAOMAN_WORLD.outsideEndX) {
            if (p.scavChase) {
                return {
                    actorRole: "xiaoman",
                    cue: "危",
                    headline: "拾荒者追来了 —— 蹲进木桌下躲避，或钻进右墙砖拱暗渠甩开",
                    urgent: true,
                    stepProgress: { current: 2, total: 4 },
                    waypoints: [{
                        id: "xj_scav_hide", label: p.passed ? "右墙暗渠" : "木桌下", category: "defend",
                        worldX: p.passed ? XIAOMAN_WORLD.culvertX0 + 40 : (XIAOMAN_WORLD.villageTableX0 + XIAOMAN_WORLD.villageTableX1) * 0.5,
                        worldY: 42, depth: 0, primary: true, urgent: true,
                        groundRingRadius: 30, groundY: 0, depthAlignTolerance: 24, promptYieldRadius: 56,
                    }],
                };
            }
            if (!p.passed) {
                if (p.hasBottle) {
                    return {
                        actorRole: "xiaoman",
                        cue: "诱",
                        headline: "按住 [F] 瞄准右侧铁盆或砖地松手投瓶，趁他走开钻过木桌",
                        urgent: false,
                        stepProgress: { current: 2, total: 4 },
                        waypoints: [{
                            id: "xj_vil_basin", label: "右侧铁盆", category: "throw",
                            worldX: XIAOMAN_WORLD.villageBasinX, worldY: 36, depth: 18, primary: true,
                            groundRingRadius: 28, groundY: 0, depthAlignTolerance: 0, promptYieldRadius: 56,
                        }],
                    };
                }
                if (p.bottleOnShelf() && px < XIAOMAN_WORLD.villageTableX0) {
                    return {
                        actorRole: "xiaoman",
                        cue: "潜",
                        headline: "先到瓶架前按 [E] 拾起陶瓶，或趁隙按住 [Ctrl] 蹲钻木桌",
                        urgent: false,
                        stepProgress: { current: 2, total: 4 },
                        waypoints: [{
                            id: "xj_vil_bottle", label: "陶瓶架", category: "interact",
                            worldX: p.room.bottle?.x ?? 2112, worldY: 64, depth: 0, primary: true,
                            groundRingRadius: 28, groundY: 0, depthAlignTolerance: 24, promptYieldRadius: 56,
                        }],
                    };
                }
                return {
                    actorRole: "xiaoman",
                    cue: "潜",
                    headline: "趁拾荒者背身时，按住 [Ctrl] 蹲下钻过院中木桌",
                    urgent: false,
                    stepProgress: { current: 2, total: 4 },
                    waypoints: [{
                        id: "xj_vil_table", label: "木桌下", category: "move",
                        worldX: (XIAOMAN_WORLD.villageTableX0 + XIAOMAN_WORLD.villageTableX1) * 0.5, worldY: 42, depth: 0, primary: true,
                        groundRingRadius: 32, groundY: 0, depthAlignTolerance: 24, promptYieldRadius: 56,
                    }],
                };
            }
            return {
                actorRole: "xiaoman",
                cue: "潜",
                headline: "走到右院墙底砖拱暗渠，按住 [Ctrl] 蹲下向东钻入北塔密林",
                urgent: false,
                stepProgress: { current: 2, total: 4 },
                waypoints: [{
                    id: "xj_vil_culvert", label: "右墙砖拱暗渠", category: "move",
                    worldX: XIAOMAN_WORLD.culvertX0 + 40, worldY: 36, depth: 0, primary: true,
                    groundRingRadius: 32, groundY: 0, depthAlignTolerance: 24, promptYieldRadius: 64,
                }],
            };
        }

        // 4) 北城门外风台与城外栈台低拱段（0..1660）
        if (!p.cartDocked) {
            const onDeck = p.player.y >= 72;
            const handleX = p.cartAxle + p.room.cart.handleOffset;
            return {
                actorRole: "xiaoman",
                cue: "机",
                headline: onDeck
                    ? "到红布车右柄旁按住 [E] + [D] 将车拉入车窝，抬起拱下铁栓"
                    : "穿过木栈道走上石阶，去把上层红布车拉入车窝",
                urgent: false,
                stepProgress: { current: 1, total: 4 },
                waypoints: [{
                    id: "xj_out_cart", label: onDeck ? "红布车柄" : "上层石阶", category: onDeck ? "interact" : "move",
                    worldX: onDeck ? handleX : 510, worldY: onDeck ? 128 : 48, depth: 0, primary: true,
                    groundRingRadius: 30, groundY: onDeck ? 96 : 0, depthAlignTolerance: 24, promptYieldRadius: 60,
                }],
            };
        }
        if (px < XIAOMAN_WORLD.outsideArchX1) {
            const onDeck = p.player.y > p.room.arch.y + 22;
            return {
                actorRole: "xiaoman",
                cue: "行",
                headline: onDeck ? "车轮已落窝 —— 走回左侧石阶下地，穿过低拱" : "拱下铁栓已抬起 —— 按住 [Ctrl] 蹲下穿过低拱",
                urgent: false,
                stepProgress: { current: 1, total: 4 },
                waypoints: [{
                    id: "xj_out_arch", label: onDeck ? "下层石阶" : "城外低拱", category: "move",
                    worldX: onDeck ? 500 : (XIAOMAN_WORLD.outsideArchX0 + XIAOMAN_WORLD.outsideArchX1) * 0.5,
                    worldY: onDeck ? 36 : 34, depth: 0, primary: true,
                    groundRingRadius: 30, groundY: 0, depthAlignTolerance: 24, promptYieldRadius: 56,
                }],
            };
        }
        return {
            actorRole: "xiaoman",
            cue: "行",
            headline: "沿墙根双阶与城郊荒道向东走，穿过残门进废弃空村",
            urgent: false,
            stepProgress: { current: 1, total: 4 },
            waypoints: [{
                id: "xj_out_village", label: "荒村残门", category: "move",
                worldX: XIAOMAN_WORLD.villageStartX, worldY: 64, depth: 0, primary: true,
                groundRingRadius: 34, groundY: 0, depthAlignTolerance: 0, promptYieldRadius: 68,
            }],
        };
    }

    return emptyGuide(p);
}
