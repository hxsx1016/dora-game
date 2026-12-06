/**
 * 统一 2.5D NPC 移动、三轴碰撞与多障碍净空绕行核心（npc_nav.ts）。
 *
 * 供 2D 近战敌兵（持盾手 / 破障手）、同伴小满以及 2D/3D 潜行追逐 NPC（拾荒者 / 森林猎犬）共用：
 * - 所有位移严格按 dt 连续积分，杜绝不乘 dt 的纵深瞬移（如原先被挡时每拍 ±16 导致的 960 u/s 抽搐）；
 * - 水平与纵深双轴均执行实体碰撞校验，并在陷入障碍内部时支持向外脱困，杜绝穿墙锁死；
 * - 探测前方全部阻挡体在道路纵深上的并集，求差得到合法净空车道区间，并带方向滞回（Hysteresis）
 *   锁定绕行车道直至越过障碍 X 区间，彻底消除中线对称摆头与贴墙锯齿；
 * - 若所有车道均被封死（全宽墙、未开门、全宽矮拱）或连续受阻超时，平稳进入 blockedHold 停步态。
 */

import type { DepthRange } from "Script/watch/rooms";
import { overlapsDepth } from "Script/watch/depth";

export interface NavBox {
    x0: number;
    x1: number;
    y0: number;
    y1: number;
    depth?: DepthRange;
    passable?: boolean;
    broken?: boolean;
    hidden?: boolean;
    soft?: boolean;
    breakable?: { kind: string; hp: number };
}

export interface NavWorld {
    minX: number;
    maxX: number;
    depth?: DepthRange;
    boxes: readonly NavBox[];
    extraBoxes?: readonly NavBox[];
}

export interface NavState {
    /** 当前锁定的纵深绕行目标车道；undefined 表示未处于绕行锁定。 */
    bypassDepth?: number;
    /** 锁定的绕行侧向：-1=近侧（下道），+1=远侧（上道），0=未定。 */
    bypassSide: number;
    /** 当前绕行障碍群的 X 覆盖区间，越过前不提前折回被挡纵深。 */
    bypassClearMinX?: number;
    bypassClearMaxX?: number;
    /** 当目标在障碍对侧、被纵深挡住时锁定的水平绕端方向（-1 / 0 / 1）。 */
    flankDirX: number;
    /** 连续无有效推进的模拟拍数。 */
    stuckTicks: number;
    /** 是否因全宽封闭障碍或连续受阻进入平稳停步态。 */
    blockedHold: boolean;
}

export interface NavMoveSpec {
    x: number;
    y: number;
    depth: number;
    w: number;
    h: number;
    halfD: number;
    targetX: number;
    targetDepth: number;
    moveSpeed: number;
    depthSpeed: number;
    dt: number;
    arriveX?: number;
    arriveDepth?: number;
    /** 锁定纵深不主动变道（如军粮棚远侧守道持盾手）。 */
    lockDepth?: boolean;
    /** 道路纵深内缩边距（3D 庭院/森林传 halfD，2.5D 三道默认 0）。 */
    roadInset?: number;
    /** 低于或等于此高度的障碍视为可跳矮台，不触发纵深绕行（敌兵/潜行 NPC 传 0）。 */
    jumpableMaxH?: number;
    /** 前方水平探测距离（默认 26）。 */
    probeDist?: number;
    /** 连续无位移达到该拍数后进入 blockedHold（默认 18 拍 = 0.3s）。 */
    stuckThreshold?: number;
    /** 忽略的碰撞盒（例如破障手准备贴近劈砍的目标可破坏物）。 */
    ignoreBox?: NavBox;
    /** 命中矮障碍时是否回报 canJumpBlocker 给调用方起跳。 */
    allowJumpBlocked?: boolean;
    /** 双轴同时移动时是否按合速度上限归一化（供平面追逐与敌兵保持匀速）。 */
    normalizeDiagonal?: boolean;
}

export interface NavMoveResult {
    x: number;
    depth: number;
    vx: number;
    depthSpeed: number;
    movedDirX: number;
    blockedX: boolean;
    blockedDepth: boolean;
    blockerX?: NavBox;
    blockerDepth?: NavBox;
    arrived: boolean;
    canJumpBlocker: boolean;
    blockedHold: boolean;
}

export interface AxisMoveXResult {
    x: number;
    blocked: boolean;
    blocker?: NavBox;
}

export interface AxisMoveDepthResult {
    depth: number;
    blocked: boolean;
    blocker?: NavBox;
}

export interface FreeDepthPlan {
    clear: boolean;
    hasBypass: boolean;
    bypassDepth?: number;
    bypassSide: number;
    clearMinX: number;
    clearMaxX: number;
    blocker?: NavBox;
}

export function createNavState(): NavState {
    return {
        bypassDepth: undefined,
        bypassSide: 0,
        bypassClearMinX: undefined,
        bypassClearMaxX: undefined,
        flankDirX: 0,
        stuckTicks: 0,
        blockedHold: false,
    };
}

export function resetNavState(s?: NavState): void {
    if (s === undefined) {
        return;
    }
    s.bypassDepth = undefined;
    s.bypassSide = 0;
    s.bypassClearMinX = undefined;
    s.bypassClearMaxX = undefined;
    s.flankDirX = 0;
    s.stuckTicks = 0;
    s.blockedHold = false;
}

function clamp(v: number, lo: number, hi: number): number {
    return v <= lo ? lo : (v >= hi ? hi : v);
}

function isBlockingBox(b: NavBox, y: number, h: number, ignoreBox?: NavBox): boolean {
    if (b === ignoreBox || b.passable === true || b.broken === true || b.hidden === true || b.soft === true) {
        return false;
    }
    if (y + h <= b.y0 + 0.001 || y >= b.y1 - 0.001) {
        return false;
    }
    return true;
}

function roadBounds(road: DepthRange, inset: number): { min: number; max: number } {
    const lo = road.min + inset;
    const hi = road.max - inset;
    if (lo > hi) {
        const mid = (road.min + road.max) * 0.5;
        return { min: mid, max: mid };
    }
    return { min: lo, max: hi };
}

function forEachActiveBox(
    world: NavWorld,
    y: number,
    h: number,
    ignoreBox: NavBox | undefined,
    cb: (b: NavBox) => void,
): void {
    let i = 0;
    for (i = 0; i < world.boxes.length; i++) {
        const b = world.boxes[i];
        if (isBlockingBox(b, y, h, ignoreBox)) {
            cb(b);
        }
    }
    if (world.extraBoxes !== undefined) {
        for (i = 0; i < world.extraBoxes.length; i++) {
            const b = world.extraBoxes[i];
            if (isBlockingBox(b, y, h, ignoreBox)) {
                cb(b);
            }
        }
    }
}

/** 受三轴实体碰撞约束的水平位移；支持已陷入障碍内部时向外侧脱困，绝不穿墙。 */
export function moveNpcX(
    world: NavWorld,
    x: number,
    y: number,
    depth: number,
    w: number,
    h: number,
    halfD: number,
    dx: number,
    ignoreBox?: NavBox,
): AxisMoveXResult {
    const halfW = w * 0.5;
    const minX = world.minX + halfW;
    const maxX = world.maxX - halfW;
    let nx = clamp(x + dx, minX, maxX);
    let blocker: NavBox | undefined;

    const testBox = (b: NavBox): void => {
        if (!overlapsDepth(depth, b.depth, halfD)) {
            return;
        }
        if (nx + halfW <= b.x0 || nx - halfW >= b.x1) {
            return;
        }
        if (x + halfW <= b.x0 + 0.5) {
            const clamped = Math.max(minX, b.x0 - halfW);
            if (clamped < nx) {
                nx = clamped;
            }
            blocker = b;
        } else if (x - halfW >= b.x1 - 0.5) {
            const clamped = Math.min(maxX, b.x1 + halfW);
            if (clamped > nx) {
                nx = clamped;
            }
            blocker = b;
        } else {
            // 已嵌入箱体 X 范围：仅允许朝较近的可逃离侧向外滑出，禁止继续钻深。
            const canLeft = b.x0 - halfW >= world.minX;
            const canRight = b.x1 + halfW <= world.maxX;
            const preferLeft = canLeft && (!canRight || x < (b.x0 + b.x1) * 0.5);
            const movingOut = (preferLeft && dx < 0) || (!preferLeft && canRight && dx > 0);
            if (!movingOut) {
                nx = x;
                blocker = b;
            }
        }
    };

    forEachActiveBox(world, y, h, ignoreBox, testBox);
    const hitRoomEdge = (dx > 0.05 && nx >= maxX - 0.01 && x + dx > maxX + 0.05)
        || (dx < -0.05 && nx <= minX + 0.01 && x + dx < minX - 0.05);
    const blocked = (blocker !== undefined || hitRoomEdge)
        && Math.abs(dx) > 0.01
        && Math.abs(nx - x) < Math.max(0.25, Math.abs(dx) * 0.45);
    return { x: nx, blocked, blocker };
}

/** 受实体纵深占位约束的前后位移；杜绝敌兵或 NPC 沿纵深直接钻入箱体内部。 */
export function moveNpcDepth(
    world: NavWorld,
    x: number,
    y: number,
    depth: number,
    w: number,
    h: number,
    halfD: number,
    dz: number,
    roadInset: number = 0,
    ignoreBox?: NavBox,
): AxisMoveDepthResult {
    const road = world.depth;
    if (road === undefined || Math.abs(dz) <= 1e-6) {
        return { depth, blocked: false };
    }
    const bounds = roadBounds(road, roadInset);
    let nd = clamp(depth + dz, bounds.min, bounds.max);
    const halfW = w * 0.5;
    let blocker: NavBox | undefined;

    const testBox = (b: NavBox): void => {
        const fp = b.depth;
        if (fp === undefined) {
            return;
        }
        if (x + halfW <= b.x0 + 0.001 || x - halfW >= b.x1 - 0.001) {
            return;
        }
        const front = fp.min - halfD;
        const back = fp.max + halfD;
        if (depth <= front + 0.25 && nd > front) {
            if (front < nd) {
                nd = Math.max(bounds.min, front);
            }
            blocker = b;
        } else if (depth >= back - 0.25 && nd < back) {
            if (back > nd) {
                nd = Math.min(bounds.max, back);
            }
            blocker = b;
        } else if (depth > front + 0.25 && depth < back - 0.25) {
            // 已嵌入箱体纵深范围：仅允许朝较近的可逃离侧滑出。
            const canFront = front >= bounds.min;
            const canBack = back <= bounds.max;
            const preferFront = canFront && (!canBack || depth < (fp.min + fp.max) * 0.5);
            const movingOut = (preferFront && dz < 0) || (!preferFront && canBack && dz > 0);
            if (!movingOut) {
                nd = depth;
                blocker = b;
            }
        }
    };

    forEachActiveBox(world, y, h, ignoreBox, testBox);
    const blocked = blocker !== undefined
        && Math.abs(dz) > 0.01
        && Math.abs(nd - depth) < Math.max(0.2, Math.abs(dz) * 0.45);
    return { depth: nd, blocked, blocker };
}

/** 检查指定纵深在水平区间 [probeMinX, probeMaxX] 内是否无高于 jumpableMaxH 的阻挡体。 */
export function isDepthClearInSpan(
    world: NavWorld,
    probeMinX: number,
    probeMaxX: number,
    y: number,
    h: number,
    halfD: number,
    testDepth: number,
    jumpableMaxH: number = 0,
    ignoreBox?: NavBox,
): boolean {
    let blocked = false;
    forEachActiveBox(world, y, h, ignoreBox, (b) => {
        if (blocked) {
            return;
        }
        if (jumpableMaxH > 0 && b.y1 - y <= jumpableMaxH) {
            return;
        }
        if (probeMaxX <= b.x0 || probeMinX >= b.x1) {
            return;
        }
        if (overlapsDepth(testDepth, b.depth, halfD)) {
            blocked = true;
        }
    });
    return !blocked;
}

/** 探测区间 [x0, x1] 之间是否存在横跨全路、无法绕行的封闭实心墙/闭门。 */
export function hasFullWidthBarrierBetween(
    world: NavWorld,
    x0: number,
    x1: number,
    y: number,
    h: number,
    halfD: number,
    roadInset: number = 0,
    ignoreBox?: NavBox,
): boolean {
    const road = world.depth;
    const minX = Math.min(x0, x1);
    const maxX = Math.max(x0, x1);
    if (maxX - minX < 1) {
        return false;
    }
    const bounds = road !== undefined ? roadBounds(road, roadInset) : undefined;
    let sealed = false;
    forEachActiveBox(world, y, h, ignoreBox, (b) => {
        if (sealed) {
            return;
        }
        if (b.x1 <= minX || b.x0 >= maxX) {
            return;
        }
        if (b.depth === undefined || bounds === undefined) {
            sealed = true;
            return;
        }
        const fMin = b.depth.min - halfD;
        const fMax = b.depth.max + halfD;
        if (fMin <= bounds.min + 0.5 && fMax >= bounds.max - 0.5) {
            sealed = true;
        }
    });
    return sealed;
}

/**
 * 综合探测 [probeMinX, probeMaxX] 内的全部阻挡体，求道路纵深上的合法净空区间，
 * 结合方向滞回（committedSide）选出代价最低的绕行车道。
 */
export function planFreeDepth(
    world: NavWorld,
    probeMinX: number,
    probeMaxX: number,
    y: number,
    h: number,
    halfD: number,
    curDepth: number,
    preferredDepth: number,
    committedSide: number,
    roadInset: number = 0,
    jumpableMaxH: number = 0,
    ignoreBox?: NavBox,
): FreeDepthPlan {
    const relevant: NavBox[] = [];
    let primaryBlocker: NavBox | undefined;
    let clearMinX = 1e9;
    let clearMaxX = -1e9;
    let hasFullDepth = false;

    forEachActiveBox(world, y, h, ignoreBox, (b) => {
        if (jumpableMaxH > 0 && b.y1 - y <= jumpableMaxH) {
            return;
        }
        if (probeMaxX <= b.x0 || probeMinX >= b.x1) {
            return;
        }
        relevant.push(b);
        if (b.depth === undefined) {
            hasFullDepth = true;
        }
        if (overlapsDepth(curDepth, b.depth, halfD)) {
            if (primaryBlocker === undefined || b.y1 > primaryBlocker.y1) {
                primaryBlocker = b;
            }
            if (b.x0 < clearMinX) clearMinX = b.x0;
            if (b.x1 > clearMaxX) clearMaxX = b.x1;
        }
    });

    if (primaryBlocker === undefined) {
        return { clear: true, hasBypass: false, bypassSide: 0, clearMinX: 0, clearMaxX: 0 };
    }

    const road = world.depth;
    if (road === undefined || hasFullDepth) {
        return {
            clear: false,
            hasBypass: false,
            bypassSide: 0,
            clearMinX,
            clearMaxX,
            blocker: primaryBlocker,
        };
    }

    const bounds = roadBounds(road, roadInset);
    const forbidden: DepthRange[] = [];
    let i = 0;
    for (i = 0; i < relevant.length; i++) {
        const fp = relevant[i].depth;
        if (fp === undefined) {
            continue;
        }
        forbidden.push({ min: fp.min - halfD, max: fp.max + halfD });
    }
    forbidden.sort((a, b) => a.min - b.min);

    const merged: DepthRange[] = [];
    for (i = 0; i < forbidden.length; i++) {
        const cur = forbidden[i];
        if (merged.length === 0 || cur.min > merged[merged.length - 1].max) {
            merged.push({ min: cur.min, max: cur.max });
        } else if (cur.max > merged[merged.length - 1].max) {
            merged[merged.length - 1].max = cur.max;
        }
    }

    // 道路区间减去合并后的禁行区间，得到全部可通行净空段。
    const free: DepthRange[] = [];
    let cursor = bounds.min;
    for (i = 0; i < merged.length; i++) {
        const fb = merged[i];
        if (fb.min > cursor + 0.5) {
            free.push({ min: cursor, max: Math.min(bounds.max, fb.min) });
        }
        if (fb.max > cursor) {
            cursor = fb.max;
        }
        if (cursor >= bounds.max) {
            break;
        }
    }
    if (bounds.max > cursor + 0.5) {
        free.push({ min: cursor, max: bounds.max });
    }

    if (free.length === 0) {
        return {
            clear: false,
            hasBypass: false,
            bypassSide: 0,
            clearMinX,
            clearMaxX,
            blocker: primaryBlocker,
        };
    }

    const blockerMid = primaryBlocker.depth !== undefined
        ? (primaryBlocker.depth.min + primaryBlocker.depth.max) * 0.5
        : curDepth;

    let bestDepth = curDepth;
    let bestSide = 0;
    let bestCost = 1e12;
    for (i = 0; i < free.length; i++) {
        const seg = free[i];
        const span = seg.max - seg.min;
        const margin = Math.min(8, span * 0.4);
        const loSafe = seg.min > bounds.min + 0.01 ? seg.min + margin : seg.min;
        const hiSafe = seg.max < bounds.max - 0.01 ? seg.max - margin : seg.max;
        const cand = loSafe <= hiSafe ? clamp(preferredDepth, loSafe, hiSafe) : (seg.min + seg.max) * 0.5;
        const side = cand >= blockerMid ? 1 : -1;
        let cost = Math.abs(cand - curDepth) + Math.abs(preferredDepth - cand) * 0.45;
        if (committedSide !== 0 && side === committedSide) {
            cost -= 24;
        }
        if (cost < bestCost) {
            bestCost = cost;
            bestDepth = cand;
            bestSide = side;
        }
    }

    return {
        clear: false,
        hasBypass: true,
        bypassDepth: bestDepth,
        bypassSide: bestSide,
        clearMinX,
        clearMaxX,
        blocker: primaryBlocker,
    };
}

/**
 * 统一 2.5D NPC 单步移动与智能绕障入口。
 * 所有位移严格按 dt 积分并走双轴实体碰撞；遇局部障碍平滑切道绕过，遇全宽封路进入 blockedHold。
 */
export function stepNpcNav25D(world: NavWorld, spec: NavMoveSpec, state: NavState): NavMoveResult {
    const dt = spec.dt;
    if (dt <= 0) {
        return {
            x: spec.x,
            depth: spec.depth,
            vx: 0,
            depthSpeed: 0,
            movedDirX: 0,
            blockedX: false,
            blockedDepth: false,
            arrived: false,
            canJumpBlocker: false,
            blockedHold: state.blockedHold,
        };
    }

    const halfW = spec.w * 0.5;
    const arriveX = spec.arriveX ?? 2;
    const arriveDepth = spec.arriveDepth ?? 2;
    const roadInset = spec.roadInset ?? 0;
    const jumpableMaxH = spec.jumpableMaxH ?? 0;
    const probeDist = spec.probeDist ?? 26;
    const stuckThreshold = spec.stuckThreshold ?? 18;

    const dx = spec.targetX - spec.x;
    const dz = spec.targetDepth - spec.depth;
    const wantDirX = Math.abs(dx) > arriveX ? (dx > 0 ? 1 : -1) : 0;
    const wantMoveDepth = spec.lockDepth !== true && Math.abs(dz) > arriveDepth;

    // 已经越过被绕障碍 X 区间，或无需继续水平前进时解除绕行车道锁定。
    if (state.bypassDepth !== undefined) {
        const cleared = spec.lockDepth === true
            || wantDirX === 0
            || (wantDirX > 0 && state.bypassClearMaxX !== undefined && spec.x - halfW > state.bypassClearMaxX + 2)
            || (wantDirX < 0 && state.bypassClearMinX !== undefined && spec.x + halfW < state.bypassClearMinX - 2);
        if (cleared) {
            state.bypassDepth = undefined;
            state.bypassClearMinX = undefined;
            state.bypassClearMaxX = undefined;
        }
    }

    let plan: FreeDepthPlan = { clear: true, hasBypass: false, bypassSide: 0, clearMinX: 0, clearMaxX: 0 };
    let probeMinX = spec.x - halfW;
    let probeMaxX = spec.x + halfW;
    if (wantDirX !== 0) {
        probeMinX = wantDirX > 0 ? spec.x - halfW : spec.x - halfW - probeDist;
        probeMaxX = wantDirX > 0 ? spec.x + halfW + probeDist : spec.x + halfW;
        plan = planFreeDepth(
            world,
            probeMinX,
            probeMaxX,
            spec.y,
            spec.h,
            spec.halfD,
            spec.depth,
            spec.targetDepth,
            state.bypassSide,
            roadInset,
            jumpableMaxH,
            spec.ignoreBox,
        );
    }

    // 决定本拍目标纵深：优先执行绕障切道；绕行中保持空车道；全宽封路时绝不乱抖纵深。
    let goalDepth = spec.lockDepth === true ? spec.depth : spec.targetDepth;
    if (spec.lockDepth !== true) {
        if (!plan.clear) {
            if (plan.hasBypass && plan.bypassDepth !== undefined) {
                state.bypassDepth = plan.bypassDepth;
                state.bypassSide = plan.bypassSide;
                state.bypassClearMinX = plan.clearMinX;
                state.bypassClearMaxX = plan.clearMaxX;
                goalDepth = plan.bypassDepth;
            } else {
                // 前方全宽封死（如未开门、全宽矮拱）：保持当前纵深，不再盲目跳档。
                state.bypassDepth = undefined;
                state.bypassClearMinX = undefined;
                state.bypassClearMaxX = undefined;
                goalDepth = spec.depth;
            }
        } else if (state.bypassDepth !== undefined) {
            // 仍在绕行区间内，检查锁定车道是否依然畅通。
            if (isDepthClearInSpan(world, probeMinX, probeMaxX, spec.y, spec.h, spec.halfD, state.bypassDepth, jumpableMaxH, spec.ignoreBox)) {
                goalDepth = state.bypassDepth;
            } else {
                state.bypassDepth = undefined;
                goalDepth = spec.depth;
            }
        } else if (wantDirX !== 0) {
            // 当前车道通畅但目标纵深前方有高障碍时，先沿当前空车道过完障碍再切回目标纵深。
            if (!isDepthClearInSpan(world, probeMinX, probeMaxX, spec.y, spec.h, spec.halfD, spec.targetDepth, jumpableMaxH, spec.ignoreBox)) {
                goalDepth = spec.depth;
            }
        }
    }

    // 计算双轴期望步长；开启 normalizeDiagonal 且双轴自由行进时按合速度上限归一化，避免斜向超速。
    let desiredStepX = 0;
    let desiredStepZ = 0;
    if (wantDirX !== 0) {
        const maxX = spec.moveSpeed * dt;
        desiredStepX = clamp(dx, -maxX, maxX);
    }
    if (spec.lockDepth !== true && world.depth !== undefined) {
        const dGoal = goalDepth - spec.depth;
        if (Math.abs(dGoal) > 0.15) {
            const maxD = spec.depthSpeed * dt;
            desiredStepZ = clamp(dGoal, -maxD, maxD);
        }
    }
    if (spec.normalizeDiagonal === true && plan.clear && state.bypassDepth === undefined
        && Math.abs(desiredStepX) > 0.01 && Math.abs(desiredStepZ) > 0.01) {
        const maxStep = Math.max(spec.moveSpeed, spec.depthSpeed) * dt;
        const mag = Math.sqrt(desiredStepX * desiredStepX + desiredStepZ * desiredStepZ);
        if (mag > maxStep && mag > 1e-6) {
            const scale = maxStep / mag;
            desiredStepX *= scale;
            desiredStepZ *= scale;
        }
    }

    // 1. 纵深连续平滑步进（带实体纵深碰撞校验）
    let curDepth = spec.depth;
    let blockedDepth = false;
    let blockerDepth: NavBox | undefined;
    if (Math.abs(desiredStepZ) > 1e-6) {
        const resD = moveNpcDepth(
            world,
            spec.x,
            spec.y,
            spec.depth,
            spec.w,
            spec.h,
            spec.halfD,
            desiredStepZ,
            roadInset,
            spec.ignoreBox,
        );
        curDepth = resD.depth;
        blockedDepth = resD.blocked;
        blockerDepth = resD.blocker;
    }

    // 2. 水平连续平滑步进（带实体水平碰撞校验）
    let curX = spec.x;
    let blockedX = false;
    let blockerX: NavBox | undefined;

    if (wantDirX !== 0) {
        state.flankDirX = 0;
        const resX = moveNpcX(
            world,
            spec.x,
            spec.y,
            curDepth,
            spec.w,
            spec.h,
            spec.halfD,
            desiredStepX,
            spec.ignoreBox,
        );
        curX = resX.x;
        blockedX = resX.blocked;
        blockerX = resX.blocker;
    } else if (blockedDepth && blockerDepth !== undefined && wantMoveDepth && (jumpableMaxH <= 0 || blockerDepth.y1 - spec.y > jumpableMaxH)) {
        // 水平已对齐目标，但目标位于障碍纵深另一侧（例如隔着长柜台对望）：沿障碍边绕向较近的端头。
        const leftExit = blockerDepth.x0 - halfW - 4;
        const rightExit = blockerDepth.x1 + halfW + 4;
        const canLeft = leftExit >= world.minX + halfW;
        const canRight = rightExit <= world.maxX - halfW;
        let flankDir = state.flankDirX;
        if (flankDir === 0 || (flankDir < 0 && !canLeft) || (flankDir > 0 && !canRight)) {
            if (canLeft && canRight) {
                flankDir = Math.abs(spec.x - leftExit) <= Math.abs(rightExit - spec.x) ? -1 : 1;
            } else if (canLeft) {
                flankDir = -1;
            } else if (canRight) {
                flankDir = 1;
            } else {
                flankDir = 0;
            }
            state.flankDirX = flankDir;
        }
        if (flankDir !== 0) {
            const resFlank = moveNpcX(
                world,
                spec.x,
                spec.y,
                curDepth,
                spec.w,
                spec.h,
                spec.halfD,
                flankDir * spec.moveSpeed * dt,
                spec.ignoreBox,
            );
            curX = resFlank.x;
            if (resFlank.blocked) {
                state.flankDirX = -flankDir;
            }
        }
    } else {
        state.flankDirX = 0;
    }

    const moveDx = curX - spec.x;
    const moveDz = curDepth - spec.depth;
    const movedDist = Math.sqrt(moveDx * moveDx + moveDz * moveDz);
    const vx = moveDx / dt;
    const depthSpeed = moveDz / dt;
    const movedDirX = Math.abs(moveDx) > 0.05 ? (moveDx > 0 ? 1 : -1) : 0;

    // 3. 受阻计数与平稳停步态判定
    const wantMove = wantDirX !== 0 || wantMoveDepth;
    const allBlockedAhead = wantDirX !== 0 && !plan.clear && !plan.hasBypass && blockedX;
    if (wantMove && movedDist < 0.15) {
        state.stuckTicks += 1;
        // 若沿锁定绕行方向持续受阻，先反转一次绕行侧向尝试脱困；仍受阻则平稳进入 blockedHold。
        if (state.stuckTicks === stuckThreshold && state.bypassSide !== 0) {
            state.bypassSide = -state.bypassSide;
            state.bypassDepth = undefined;
        }
    } else if (movedDist >= 0.25 || !wantMove) {
        state.stuckTicks = 0;
    }
    state.blockedHold = allBlockedAhead || (wantMove && state.stuckTicks >= stuckThreshold);

    const canJumpBlocker = spec.allowJumpBlocked === true
        && jumpableMaxH > 0
        && blockedX
        && blockerX !== undefined
        && (blockerX.y1 - spec.y) <= jumpableMaxH
        && state.bypassDepth === undefined;

    const remX = Math.abs(spec.targetX - curX);
    const remD = spec.lockDepth === true ? 0 : Math.abs(spec.targetDepth - curDepth);
    const arrived = remX <= arriveX && remD <= arriveDepth;

    return {
        x: curX,
        depth: curDepth,
        vx,
        depthSpeed,
        movedDirX,
        blockedX,
        blockedDepth,
        blockerX,
        blockerDepth,
        arrived,
        canJumpBlocker,
        blockedHold: state.blockedHold,
    };
}

/**
 * 将同伴跟随目标点投影到安全空位：避免玩家背靠障碍站定时，同伴目标落在箱体内部引发反复绕圈或原地连跳。
 */
export function projectSafeTarget(
    world: NavWorld,
    targetX: number,
    targetDepth: number,
    anchorX: number,
    anchorDepth: number,
    y: number,
    w: number,
    h: number,
    halfD: number,
    roadInset: number = 0,
): { x: number; depth: number } {
    const halfW = w * 0.5;
    const minX = world.minX + halfW;
    const maxX = world.maxX - halfW;
    let tx = clamp(targetX, minX, maxX);
    let td = targetDepth;
    if (world.depth !== undefined) {
        const b = roadBounds(world.depth, roadInset);
        td = clamp(td, b.min, b.max);
    }

    let hit: NavBox | undefined;
    forEachActiveBox(world, y, h, undefined, (b) => {
        if (hit !== undefined) {
            return;
        }
        if (tx + halfW <= b.x0 || tx - halfW >= b.x1) {
            return;
        }
        if (!overlapsDepth(td, b.depth, halfD)) {
            return;
        }
        hit = b;
    });

    if (hit === undefined) {
        return { x: tx, depth: td };
    }

    // 优先把目标点退到障碍靠近锚点（周戍）一侧的边缘外，避免穿过障碍站到另一侧。
    const nearLeft = Math.abs(anchorX - hit.x0) <= Math.abs(anchorX - hit.x1);
    const edgeX = nearLeft ? clamp(hit.x0 - halfW - 2, minX, maxX) : clamp(hit.x1 + halfW + 2, minX, maxX);
    if (Math.abs(edgeX - anchorX) >= 16) {
        return { x: edgeX, depth: anchorDepth };
    }
    return { x: clamp(anchorX, minX, maxX), depth: anchorDepth };
}

/**
 * 在三维道路上为小满搜寻最近的掩体避险位（位于威胁背侧、贴紧一人高掩体且纵深落在掩体覆盖内）。
 */
export function findCoverShelterPoint(
    world: NavWorld,
    fromX: number,
    fromDepth: number,
    threatX: number,
    halfW: number,
    halfD: number,
    actorH: number,
    maxSearchDist: number = 360,
): { x: number; depth: number } | undefined {
    const road = world.depth;
    const minX = world.minX + halfW + 4;
    const maxX = world.maxX - halfW - 4;
    let best: { x: number; depth: number } | undefined;
    let bestCost = 1e9;
    let i = 0;
    for (i = 0; i < world.boxes.length; i++) {
        const b = world.boxes[i];
        if (b.passable === true || b.broken === true || b.hidden === true || b.soft === true) {
            continue;
        }
        const bh = b.y1 - b.y0;
        if (b.y0 > 8 || bh < 34 || bh > 120) {
            continue;
        }
        const cx = (b.x0 + b.x1) * 0.5;
        if (Math.abs(cx - fromX) > maxSearchDist) {
            continue;
        }
        const safeSide = threatX >= cx ? -1 : 1;
        const candX = safeSide < 0 ? (b.x0 - halfW - 6) : (b.x1 + halfW + 6);
        if (candX < minX || candX > maxX) {
            continue;
        }
        let candDepth = fromDepth;
        if (b.depth !== undefined) {
            const lo = b.depth.min + 6;
            const hi = b.depth.max - 6;
            candDepth = lo <= hi ? clamp(fromDepth, lo, hi) : (b.depth.min + b.depth.max) * 0.5;
        }
        if (road !== undefined) {
            candDepth = clamp(candDepth, road.min + halfD, road.max - halfD);
        }
        if (!isDepthClearInSpan(world, candX - halfW, candX + halfW, 0, actorH, halfD, candDepth)) {
            continue;
        }
        const cost = Math.abs(candX - fromX) + Math.abs(candDepth - fromDepth) * 0.7;
        if (cost < bestCost) {
            bestCost = cost;
            best = { x: candX, depth: candDepth };
        }
    }
    return best;
}

/**
 * 为 3D 火器手挑选合法的纵深错位/探身点，保证不嵌入障碍、不越出道路边界。
 */
export function findTacticalStrafeDepth(
    world: NavWorld,
    x: number,
    y: number,
    curDepth: number,
    targetDepth: number,
    w: number,
    h: number,
    halfD: number,
    preferredOffset: number = 0,
): number {
    const road = world.depth;
    if (road === undefined) {
        return curDepth;
    }
    const bounds = roadBounds(road, halfD + 4);
    const halfW = w * 0.5;
    const candidates = [
        clamp(targetDepth + preferredOffset, bounds.min, bounds.max),
        clamp(targetDepth - preferredOffset, bounds.min, bounds.max),
        clamp(targetDepth, bounds.min, bounds.max),
        clamp(curDepth + 44, bounds.min, bounds.max),
        clamp(curDepth - 44, bounds.min, bounds.max),
    ];
    let i = 0;
    for (i = 0; i < candidates.length; i++) {
        const cand = candidates[i];
        if (isDepthClearInSpan(world, x - halfW, x + halfW, y, h, halfD, cand)) {
            return cand;
        }
    }
    return curDepth;
}
