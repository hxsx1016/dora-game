/**
 * 后端契约适配器：只读消费 Script/watch/play.ts 的 Play 实例，
 * 提取每帧快照、边沿触发事件（供 VFX/震屏/顿帧/旁白响应）以及场景内嵌按键提示。
 *
 * 后端零耦合：所有判断都基于 Play 已公开的状态字段。
 */

import { Play, PlayEvent, Trace } from "Script/watch/play";
import { CALM_REACH } from "Script/watch/escort";
import { DEPTH_Y_SCALE, inReachDepth } from "Script/watch/depth";
import { DRYGOODS_WINDOW, PROLOGUE_FEATURES } from "Script/watch/rooms";

export interface FrameEvents {
    shotFired: boolean;
    shotHit: boolean;
    shotTrace: Trace | undefined;
    enemyKilledX: number;
    enemyKilledY: number;
    playerHit: boolean;
    coverDeflect: boolean;
    rollStarted: boolean;
    knockPulse: boolean;
    knockX: number;
    knockY: number;
    bottleLanded: boolean;
    bottleLandX: number;
    bottleLandY: number;
    cartJustDocked: boolean;
    checkpointJustHit: boolean;
    caughtTriggered: boolean;
    phaseChanged: boolean;
    roomChanged: boolean;
    gateWaveSpawned: boolean;

    /** 守点末拍已锁存结局路线；storyRoute 为 "child" / "soldier"。 */
    storyRouteLocked: boolean;
    storyRoute: string;
    /** 风台待机（两侧都安全），可长按牵手。 */
    gateRested: boolean;
    /** 牵手完成的那一拍。 */
    handJustTied: boolean;
    /** 牵手中途松手（进度清零）。 */
    handReleased: boolean;
    /** 一次性台词「我们走吧。」。 */
    storyLine: boolean;
    storyLineText: string;
    /** 走出出口的那一拍：child=迈步出城，soldier=牵手转同行段。 */
    storyExit: boolean;
    storyExitRoute: string;
    /** 高石阶背起小满，同行段转首场护送。 */
    carryStarted: boolean;
    /** 慢时换弹：盘开盘 / 结算 / 超时 / 无效重画 / 效果已打出去。 */
    reloadOpened: boolean;
    reloadSolved: boolean;
    reloadEffect: string;
    reloadApplied: boolean;
    reloadAppliedEffect: string;
    reloadTimeout: boolean;
    reloadInvalid: boolean;
    /** 护送段过关：段名与下一房 key（escort2–escort5）。 */
    segmentDone: boolean;
    segmentKey: string;
    segmentNext: string;
    /** 第三段工台：开面板 / 做成 / 装备 / 关闭 / 拒绝。 */
    benchOpened: boolean;
    benchCrafted: boolean;
    benchCraftedWeapon: string;
    benchEquipped: boolean;
    benchClosed: boolean;
    benchRejected: boolean;
    benchRejectReason: string;
    /** 北塔落幕：结局标识 reunion / lamp。 */
    endingReached: boolean;
    ending: string;
    /** 是否正式通关（标题开局 + 合法路线 + 玩法进度）；章节预览为 false。 */
    endingOfficial: boolean;
    /** 登记簿两行：第一行小满，第二行团圆线周戍、单人线空串。 */
    endingLines: string[];
    /** 博物馆：一步推进（cabinet/hall/lamp/knock）与整段完成。 */
    museumStep: boolean;
    museumStepName: string;
    museumDone: boolean;
    /** 后端发射的叙事节拍（red_cart / red_cart_memory / footstep_near / ditch / path_burrow / path_ditch / water_lantern / tower_door 等） */
    storyBeats: { beat: string; x: number; room: string; item: string }[];
    /** 肉鸽成长与战备交互事件（零侵入增量字段，供 RoguelikeUiPlugin 消费）。 */
    talentPicked: boolean;
    talentPickedId: string;
    talentPickedRank: number;
    campaignFailedReset: boolean;
    campaignFailedRoom: string;
    fallenBuild?: { ranks: Record<string, number>; weaponId: string; seed: number };
    pickupTaken: boolean;
    pickupKind: string;
    pickupLabel: string;
    pickupRejected: boolean;
    pickupRejectedKind: string;
    craftStarted: boolean;
    craftDone: boolean;
    /** 本帧由唯一 drainEvents() 入口按 seq 升序取出的原始模拟事件（0 步帧与暂停帧为空） */
    rawEvents: PlayEvent[];
    /** 单调递增的已消费事件序号（供音频与插件防重播核对） */
    eventSeq: number;
    /** 单调递增的房间/实例会话号（切房与重试 reset 时自增），避免不同实例 seq 碰撞 */
    roomSessionId: number;
    /** 当前检查点代号（供音频与插件校验读档/重试恢复态） */
    checkpoint: number;
    /** 已消费事件摘要（seq@tick:name） */
    eventSummary: string[];
}

export function createEmptyFrameEvents(
    roomSessionId: number,
    eventSeq: number,
    checkpoint: number,
): FrameEvents {
    return {
        shotFired: false,
        shotHit: false,
        shotTrace: undefined,
        enemyKilledX: -9999,
        enemyKilledY: 0,
        playerHit: false,
        coverDeflect: false,
        rollStarted: false,
        knockPulse: false,
        knockX: 0,
        knockY: 0,
        bottleLanded: false,
        bottleLandX: -1,
        bottleLandY: 0,
        cartJustDocked: false,
        checkpointJustHit: false,
        caughtTriggered: false,
        phaseChanged: false,
        roomChanged: false,
        gateWaveSpawned: false,
        storyRouteLocked: false,
        storyRoute: "",
        gateRested: false,
        handJustTied: false,
        handReleased: false,
        storyLine: false,
        storyLineText: "",
        storyExit: false,
        storyExitRoute: "",
        carryStarted: false,
        reloadOpened: false,
        reloadSolved: false,
        reloadEffect: "",
        reloadApplied: false,
        reloadAppliedEffect: "",
        reloadTimeout: false,
        reloadInvalid: false,
        segmentDone: false,
        segmentKey: "",
        segmentNext: "",
        benchOpened: false,
        benchCrafted: false,
        benchCraftedWeapon: "",
        benchEquipped: false,
        benchClosed: false,
        benchRejected: false,
        benchRejectReason: "",
        endingReached: false,
        ending: "",
        endingOfficial: false,
        endingLines: [],
        museumStep: false,
        museumStepName: "",
        museumDone: false,
        storyBeats: [],
        talentPicked: false,
        talentPickedId: "",
        talentPickedRank: 0,
        campaignFailedReset: false,
        campaignFailedRoom: "",
        pickupTaken: false,
        pickupKind: "",
        pickupLabel: "",
        pickupRejected: false,
        pickupRejectedKind: "",
        craftStarted: false,
        craftDone: false,
        rawEvents: [],
        eventSeq,
        roomSessionId,
        checkpoint,
        eventSummary: [],
    };
}

export interface WorldPrompt {
    x: number;
    /** 已含纵深的投影高度。 */
    y: number;
    keyTag: string;
    label: string;
    urgent: boolean;
    /** 长按类提示的进度 0–1；没有进度的提示不填。 */
    progress?: number;
}

export interface InteractionPoint extends WorldPrompt {
    id: string;
    ready: boolean;
    depth?: number;
}

export interface DiscoveryPoint extends InteractionPoint {
    lines: string[];
}

export class PlayAdapter {
    private prevRoomKey = "";
    private prevPhase = "";
    private prevHp = 3;
    private prevTrace: Trace | undefined;
    private prevCoveredFlash = 0;
    private prevRollT = 0;
    private prevCalmTick = 0;
    private prevKnocks = 0;
    private prevBottleLandT = 0;
    private prevCartDocked = false;
    private prevCheckpoint = -1;
    private prevCaughtT = 0;
    private prevGateSpawned = 0;
    private prevAliveMask: boolean[] = [];
    private roomSessionId = 0;
    private eventSeq = 0;

    getRoomSessionId(): number {
        return this.roomSessionId;
    }

    getEventSeq(): number {
        return this.eventSeq;
    }

    emptyFrame(p?: Play): FrameEvents {
        return createEmptyFrameEvents(
            this.roomSessionId,
            this.eventSeq,
            p !== undefined ? p.checkpoint : -1,
        );
    }

    reset(p?: Play): void {
        this.roomSessionId += 1;
        this.prevRoomKey = p !== undefined ? p.room.key : "";
        this.prevPhase = p !== undefined ? p.phase : "";
        this.prevHp = p !== undefined ? p.hp : 3;
        this.prevTrace = undefined;
        this.prevCoveredFlash = 0;
        this.prevRollT = 0;
        this.prevCalmTick = 0;
        this.prevKnocks = 0;
        this.prevBottleLandT = 0;
        this.prevCartDocked = p !== undefined ? p.cartDocked : false;
        this.prevCheckpoint = p !== undefined ? p.checkpoint : -1;
        this.prevCaughtT = 0;
        this.prevGateSpawned = p !== undefined ? p.gateSpawned : 0;
        this.prevAliveMask = [];
        if (p !== undefined) {
            let i = 0;
            for (i = 0; i < p.enemies.length; i++) {
                this.prevAliveMask.push(p.enemies[i].alive);
            }
        }
    }

    /** 对比当前帧与上一帧，产出供表现层消费的边沿事件。 */
    sample(p: Play): FrameEvents {
        const roomChanged = this.prevRoomKey !== "" && this.prevRoomKey !== p.room.key;
        if (roomChanged) {
            this.reset(p);
        }

        const rawEvents = p.drainEvents();
        // 按 seq 升序稳定排列，确保单帧补跑多步跨过多次事件时音频与插件严格按发生顺序逐条消费。
        if (rawEvents.length > 1) {
            rawEvents.sort((a, b) => (a.seq !== b.seq ? a.seq - b.seq : a.tick - b.tick));
        }
        const eventSummary: string[] = [];
        const shotFired = p.trace !== undefined && p.trace !== this.prevTrace;
        const shotHit = shotFired && p.trace !== undefined && p.trace.hit;
        let enemyKilledX = -9999;
        let enemyKilledY = 0;
        let i = 0;
        for (i = 0; i < p.enemies.length; i++) {
            const wasAlive = i < this.prevAliveMask.length ? this.prevAliveMask[i] : true;
            if (wasAlive && !p.enemies[i].alive) {
                enemyKilledX = p.enemies[i].x;
                enemyKilledY = p.enemies[i].y + (p.enemies[i].depth ?? 0) * DEPTH_Y_SCALE + p.enemies[i].h * 0.55;
            }
        }

        let playerHit = p.hp < this.prevHp || (this.prevPhase === "gate-hold" && p.phase === "gate-idle" && p.gateNeedConfirm);
        let coverDeflect = p.coveredFlash > this.prevCoveredFlash + 0.05;
        const rollStarted = p.player.rollT > 0 && this.prevRollT <= 0;

        // 敲击只消费模拟队列，避免重试、换房或补跑多步时重复/漏播。
        let knockPulse = false;
        let knockX = p.player.x;
        let knockY = p.player.y + p.player.depth * DEPTH_Y_SCALE + p.player.h * 0.5;

        let bottleLanded = p.bottleLandT > this.prevBottleLandT + 0.1 && p.bottleLandX >= 0;
        let bottleLandX = p.bottleLandX;
        let bottleLandY = p.bottleLandY;
        let cartJustDocked = p.cartDocked && !this.prevCartDocked;
        const checkpointJustHit = p.checkpoint >= 0 && p.checkpoint !== this.prevCheckpoint;
        const caughtTriggered = p.caughtT > 0 && this.prevCaughtT <= 0;
        const phaseChanged = this.prevPhase !== "" && this.prevPhase !== p.phase;
        const gateWaveSpawned = p.gateSpawned > this.prevGateSpawned;
        let migratedRoomChange = false;

        let storyRouteLocked = false;
        let gateRested = false;
        let handJustTied = false;
        let handReleased = false;
        let storyLine = false;
        let storyLineText = "";
        let storyExit = false;
        let storyExitRoute = "";
        let carryStarted = false;
        let reloadOpened = false;
        let reloadSolved = false;
        let reloadEffect = "";
        let reloadApplied = false;
        let reloadAppliedEffect = "";
        let reloadTimeout = false;
        let reloadInvalid = false;
        let segmentDone = false;
        let segmentKey = "";
        let segmentNext = "";
        let benchOpened = false;
        let benchCrafted = false;
        let benchCraftedWeapon = "";
        let benchEquipped = false;
        let benchClosed = false;
        let benchRejected = false;
        let benchRejectReason = "";
        let endingReached = false;
        let museumStep = false;
        let museumStepName = "";
        let museumDone = false;
        let ending = "";
        let endingOfficial = false;
        let endingLines: string[] = [];
        const storyBeats: { beat: string; x: number; room: string; item: string }[] = [];
        let talentPicked = false;
        let talentPickedId = "";
        let talentPickedRank = 0;
        let campaignFailedReset = false;
        let campaignFailedRoom = "";
        let fallenBuild: FrameEvents["fallenBuild"];
        let pickupTaken = false;
        let pickupKind = "";
        let pickupLabel = "";
        let pickupRejected = false;
        let pickupRejectedKind = "";
        let craftStarted = false;
        let craftDone = false;
        for (const event of rawEvents) {
            this.eventSeq += 1;
            eventSummary.push(event.seq + "@" + event.tick + ":" + event.name);

            if (event.name === "knock") {
                knockPulse = true;
                const x = event.data.x;
                knockX = typeof x === "number" ? x : p.player.x;
                knockY = p.escort.state === "calming"
                    ? p.partner.y + p.partner.depth * DEPTH_Y_SCALE + 28
                    : p.player.y + p.player.depth * DEPTH_Y_SCALE + p.player.h * 0.55;
            } else if (event.name === "actorHit" || event.name === "gateFailed") {
                playerHit = true;
            } else if (event.name === "coverBlocked") {
                coverDeflect = true;
            } else if (event.name === "bottleLanded") {
                bottleLanded = true;
                if (typeof event.data.x === "number") {
                    bottleLandX = event.data.x;
                }
                if (typeof event.data.y === "number") {
                    bottleLandY = event.data.y;
                }
            } else if (event.name === "cartDocked") {
                cartJustDocked = true;
            } else if (event.name === "roomChange") {
                migratedRoomChange = true;
            } else if (event.name === "storyRouteLocked") {
                storyRouteLocked = true;
            } else if (event.name === "gateCountDone" && p.storyRoute === "soldier") {
                gateRested = true;
            } else if (event.name === "handHeld") {
                handJustTied = true;
            } else if (event.name === "handRelease") {
                handReleased = true;
            } else if (event.name === "storyLine") {
                storyLine = true;
                storyLineText = typeof event.data.text === "string" ? event.data.text : "";
            } else if (event.name === "storyExit") {
                storyExit = true;
                storyExitRoute = typeof event.data.route === "string" ? event.data.route : "";
            } else if (event.name === "carryStart") {
                carryStarted = true;
            } else if (event.name === "reloadOpen") {
                reloadOpened = true;
            } else if (event.name === "reloadSolved") {
                reloadSolved = true;
                reloadEffect = typeof event.data.effect === "string" ? event.data.effect : "";
            } else if (event.name === "reloadApplied") {
                reloadApplied = true;
                reloadAppliedEffect = typeof event.data.effect === "string" ? event.data.effect : "";
            } else if (event.name === "reloadTimeout") {
                reloadTimeout = true;
            } else if (event.name === "reloadInvalid") {
                reloadInvalid = true;
            } else if (event.name === "segmentDone") {
                segmentDone = true;
                segmentKey = typeof event.data.room === "string" ? event.data.room : "";
                segmentNext = typeof event.data.next === "string" ? event.data.next : "";
            } else if (event.name === "benchOpen") {
                benchOpened = true;
            } else if (event.name === "benchCraft") {
                benchCrafted = true;
                benchCraftedWeapon = typeof event.data.weapon === "string" ? event.data.weapon : "";
            } else if (event.name === "benchEquip") {
                benchEquipped = true;
            } else if (event.name === "benchClose") {
                benchClosed = true;
            } else if (event.name === "benchRejected") {
                benchRejected = true;
                benchRejectReason = typeof event.data.reason === "string" ? event.data.reason : "";
            } else if (event.name === "museumStep") {
                museumStep = true;
                museumStepName = typeof event.data.step === "string" ? event.data.step : "";
            } else if (event.name === "museumDone") {
                museumDone = true;
            } else if (event.name === "storyBeat") {
                if (event.data.beat === "talent_picked") {
                    talentPicked = true;
                    talentPickedId = typeof event.data.talent === "string" ? event.data.talent : "";
                    talentPickedRank = typeof event.data.rank === "number" ? event.data.rank : 1;
                }
                storyBeats.push({
                    beat: typeof event.data.beat === "string" ? event.data.beat : "",
                    x: typeof event.data.x === "number" ? event.data.x : p.player.x,
                    room: typeof event.data.room === "string" ? event.data.room : p.room.key,
                    item: typeof event.data.item === "string" ? event.data.item : "",
                });
            } else if (event.name === "endingReached") {
                endingReached = true;
                ending = typeof event.data.ending === "string" ? event.data.ending : "";
                endingOfficial = event.data.official === true;
                endingLines = Array.isArray(event.data.lines)
                    ? (event.data.lines as unknown[]).map((v) => (typeof v === "string" ? v : ""))
                    : [];
            } else if (event.name === "campaignFailed" && event.data.reset === true) {
                campaignFailedReset = true;
                fallenBuild = event.data.fallenBuild as FrameEvents["fallenBuild"];
                campaignFailedRoom = typeof event.data.room === "string" ? event.data.room : "";
            } else if (event.name === "pickup") {
                pickupTaken = true;
                pickupKind = typeof event.data.kind === "string" ? event.data.kind : "";
                pickupLabel = typeof event.data.label === "string" ? event.data.label : "";
            } else if (event.name === "pickupRejected") {
                pickupRejected = true;
                pickupRejectedKind = typeof event.data.kind === "string" ? event.data.kind : "";
            } else if (event.name === "craftStart") {
                craftStarted = true;
            } else if (event.name === "craftDone") {
                craftDone = true;
            }
        }

        // 写回历史
        this.prevRoomKey = p.room.key;
        this.prevPhase = p.phase;
        this.prevHp = p.hp;
        this.prevTrace = p.trace;
        this.prevCoveredFlash = p.coveredFlash;
        this.prevRollT = p.player.rollT;
        this.prevCalmTick = p.escort.calmTick;
        this.prevKnocks = p.knocks;
        this.prevBottleLandT = p.bottleLandT;
        this.prevCartDocked = p.cartDocked;
        this.prevCheckpoint = p.checkpoint;
        this.prevCaughtT = p.caughtT;
        this.prevGateSpawned = p.gateSpawned;
        this.prevAliveMask = [];
        for (i = 0; i < p.enemies.length; i++) {
            this.prevAliveMask.push(p.enemies[i].alive);
        }

        return {
            shotFired,
            shotHit,
            shotTrace: shotFired ? p.trace : undefined,
            enemyKilledX,
            enemyKilledY,
            playerHit,
            coverDeflect,
            rollStarted,
            knockPulse,
            knockX,
            knockY,
            bottleLanded,
            bottleLandX,
            bottleLandY,
            cartJustDocked,
            checkpointJustHit,
            caughtTriggered,
            phaseChanged,
            roomChanged: roomChanged || migratedRoomChange,
            gateWaveSpawned,

            storyRouteLocked,
            storyRoute: p.storyRoute,
            gateRested,
            handJustTied,
            handReleased,
            storyLine,
            storyLineText,
            storyExit,
            storyExitRoute,
            carryStarted,
            reloadOpened,
            reloadSolved,
            reloadEffect,
            reloadApplied,
            reloadAppliedEffect,
            reloadTimeout,
            reloadInvalid,
            segmentDone,
            segmentKey,
            segmentNext,
            benchOpened,
            benchCrafted,
            benchCraftedWeapon,
            benchEquipped,
            benchClosed,
            benchRejected,
            benchRejectReason,
            endingReached,
            ending,
            endingOfficial,
            endingLines,
            museumStep,
            museumStepName,
            museumDone,
            storyBeats,
            talentPicked,
            talentPickedId,
            talentPickedRank,
            campaignFailedReset,
            campaignFailedRoom,
            fallenBuild,
            pickupTaken,
            pickupKind,
            pickupLabel,
            pickupRejected,
            pickupRejectedKind,
            craftStarted,
            craftDone,

            rawEvents,
            eventSeq: this.eventSeq,
            roomSessionId: this.roomSessionId,
            checkpoint: p.checkpoint,
            eventSummary,

        };
    }
}

/** 旁白发现的标记与触发共用范围，避免标牌显示了却按不动。 */
export function storyDiscoveryPoint(p: Play): DiscoveryPoint | undefined {
    const key = p.room.key;
    const x = p.player.x - p.ox;
    const floor = Math.abs(p.player.y) < 20;
    if (key === "s2-drygoods" && p.run.props["s2_board"]?.broken === true) {
        const turned = p.run.props["opt_shadowdisc"]?.broken === true;
        return {
            id: "opt_shadowdisc", x: p.ox + 730, y: 66, depth: 12, keyTag: "E",
            label: turned ? "影戏盘 · 人影已合" : "转动影戏盘",
            urgent: false, ready: !turned && floor && x >= 680 && x <= 800,
            lines: ["OPT_SHADOWDISC", "OPT_SHADOWDISC_2", "OPT_SHADOWDISC_3"],
        };
    }
    if (key === "outside") {
        return { id: "opt_shell", x: p.ox + 890, y: 48, keyTag: "E", label: "拨动贝壳风铃",
            urgent: false, ready: floor && x >= 830 && x <= 950, lines: ["OPT_SHELL"] };
    }
    if (key === "village" && p.passed) {
        return { id: "v3_grate_reply", x: p.ox + 621, y: 57, keyTag: "E", label: "隔着石栅回应",
            urgent: false, ready: x >= 550 && x <= 690, lines: ["D28", "D29"] };
    }
    if (key === "forest") {
        return { id: "opt_hollow", x: p.ox + 350, y: 48, keyTag: "E", label: "拨开洞口落叶",
            urgent: false, ready: p.player.crouch && x >= 300 && x <= 400, lines: ["OPT_HOLLOW"] };
    }
    if (key === "tower" && p.phase === "tower-wait") {
        return { id: "opt_lantern", x: p.ox + 344, y: 87, keyTag: "E", label: "扶正风灯",
            urgent: false, ready: x >= 300 && x <= 385, lines: ["OPT_LANTERN"] };
    }
    return undefined;
}

/** 场景内的操作锚点。未进入交互范围时只标物件，不显示按键。 */
export function worldInteractionPoints(p: Play): InteractionPoint[] {
    const points: InteractionPoint[] = [];
    if (p.paused || !p.player.alive || p.caughtT > 0 || p.wantRoom !== "" || p.reloadOpen || p.craftBench.active) return points;
    const a = p.player;
    const q = p.partner;
    const room = p.room;
    const key = room.key;
    const add = (id: string, x: number, y: number, depth: number, label: string, ready: boolean,
        keyTag: string = "E", urgent: boolean = false, progress?: number): void => {
        points.push({ id, x, y, depth, label, ready, keyTag, urgent, progress });
    };
    if (!p.childMode && q.alive && p.escort.state === "frozen") {
        add("calm", q.x, q.h + q.y + 24, q.depth, "安抚小满", Math.abs(a.x - q.x) <= CALM_REACH && inReachDepth(a.depth, q.depth), "E", true);
    }
    if (key === "prologue") {
        if (p.phase === "prologue-wait") {
            add("cabinet", q.x, q.y + q.h + 22, q.depth, "递出针套",
                Math.abs(a.x - q.x) <= (room.story?.prologue?.giveReach ?? 46) && inReachDepth(a.depth, q.depth));
            const take = p.wellWindow() && !p.wellTaken;
            if (take || (p.canPersistProgress() && p.archive.artifactOwned && !p.archive.museumSeen)) {
                add("well-secret", p.ox + p.wellX, PROLOGUE_FEATURES.well.promptY, PROLOGUE_FEATURES.well.depth,
                    take ? "俯身看井" : "进入纪念展厅", Math.abs(a.x - p.ox - p.wellX) <= 44 && a.y < 20 && inReachDepth(a.depth));
            }
        } else if (p.phase === "prologue-follow") {
            const nearby = p.nearbyPrologueFeature();
            for (const kind of ["niche", "well"] as const) {
                if (p.ticks >= p.prologueFeatureUntil[kind]) {
                    const f = PROLOGUE_FEATURES[kind];
                    add(kind, p.ox + f.x, f.promptY, f.depth, f.prompt, nearby === kind);
                }
            }
        }
    }
    const mechanism = p.nearbyCampaignMechanism();
    if (p.isCampaign) {
        for (const b of p.boxes) {
            if (!b.interact || b.hidden || b.broken || (b.id === "c2_latch" && !p.cartDocked)) continue;
            const kind = b.interact.kind;
            const depth = b.depth === undefined ? 0 : (b.depth.min + b.depth.max) * 0.5;
            const center = (b.x0 + b.x1) * 0.5;
            if (kind === "open_board") {
                add("s2_board", p.ox + DRYGOODS_WINDOW.x + DRYGOODS_WINDOW.width * 0.5,
                    DRYGOODS_WINDOW.height + DRYGOODS_WINDOW.sill + 14, 0, "拉开布行门牌", mechanism === b);
            } else {
                add(b.id ?? (kind + ":" + b.x0), center, b.y1 + 15, depth,
                    kind === "lower_curtain" ? "放下木帘" : "抬起门闩", mechanism === b);
            }
        }
    }
    if (key === "escort3") {
        add("bench", room.minX + 620, 74, 0, "在工台制作", a.x >= room.minX + 472 && a.x <= room.minX + 710 && a.y < 60);
    }
    const cart = room.cart;
    if (!p.cartDocked && cart.bodyW > 0) {
        if (key === "outside") {
            const red = p.boxes.find(b => b.id === "outside_red_cart" && b.x0 < p.ox + 250);
            if (red !== undefined) {
                const x = (red.x0 + red.x1) * 0.5;
                add("red-cart", x, red.y1 + 15, 0, "拉开挡路的红布车", Math.abs(a.x - x) <= 70 && Math.abs(a.y - 96) <= 26);
            }
        }
        const campaign = key === "c2-granary";
        add("cart", p.cartAxle + cart.handleOffset, cart.baseY + cart.wheelR + cart.bodyH + 16, cart.depth ?? 0,
            p.gripping ? (campaign ? "松开车把" : "松手放开车把") : (key === "outside" ? "握住车把拉车" : "握住车把推车"),
            !p.escort.stopped && (p.gripping || p.cartHandleInReach()),
            p.gripping ? (campaign ? "E" : "松开 E") : (campaign ? "E" : "按住 E"));
    }
    const gate = room.story?.gate;
    if (gate !== undefined) {
        if (p.phase === "gate-idle") {
            const ready = Math.abs(a.x - gate.winchX) <= 24 && a.y < 20 && inReachDepth(a.depth)
                && q.alive && Math.abs(q.x - gate.waitX) <= 60;
            add("winch", gate.winchX, 84, 0, p.gateNeedConfirm ? "重新守门" : "到绞盘就位",
                p.gateNeedConfirm && ready && p.gateRestartArmed);
        } else if (p.phase === "gate-send") {
            add("send", gate.doorX, 98, 0, "送小满出城", Math.abs(a.x - gate.doorX) <= 60 && inReachDepth(a.depth));
        } else if (p.phase === "gate-wait") {
            add("reunion", gate.doorX + 30, 96, 0, "牵起小满", true,
                p.handArmed ? "按住 E" : "松开再按住 E", false, p.handTicks / Math.max(1, p.handNeedTicks));
        }
    }
    if (key === "village" && !p.hasBottle && p.bottleFly === undefined && p.bottleLandT <= 0 && room.bottle !== undefined) {
        const b = room.bottle;
        const dx = a.x - b.x;
        const dy = a.y + a.h * 0.5 - b.y;
        add("bottle", b.x, b.y + 23, 0, "拾起瓶子", !p.scavChase && dx * dx + dy * dy < 56 * 56);
    }
    if (key === "village" && p.passed) {
        add("culvert", p.ox + 600, 36, 0, "蹲下钻过暗渠", a.x >= p.ox + 535 && a.x <= p.ox + 640 && a.y < 20 && !a.crouch, "按住 Ctrl");
    }
    const tower = room.story?.tower;
    if (tower !== undefined && p.phase === "tower-wait") {
        add("tower-door", tower.doorX, 119, 0, "轻敲两下", Math.abs(a.x - tower.doorX) <= 50);
    } else if (key === "tower" && (p.phase === "tower-enter" || p.phase === "tower-desk")) {
        const x = p.ox + 605;
        add("tower-desk", x, 67, 0, "交出针套和纸条", p.phase === "tower-desk" && Math.abs(a.x - x) <= 80 && a.y < 20,
            "按住 E", false, p.deskHold / 36);
    }
    return points;
}

export function nearestReadyInteraction(p: Play, points: InteractionPoint[]): InteractionPoint | undefined {
    let best: InteractionPoint | undefined;
    for (const point of points) {
        if (point.ready && (best === undefined || (point.id === "calm" && best.id !== "calm")
            || (best.id !== "calm" && Math.abs(point.x - p.player.x) < Math.abs(best.x - p.player.x)))) {
            best = point;
        }
    }
    return best;
}

/** 每次只展示最相关的就近操作。走到可触发的位置才显示按键。 */
export function deriveWorldPrompt(p: Play): WorldPrompt | undefined {
    const room = p.room;
    const player = p.player;
    if (p.paused || !player.alive) {
        return undefined;
    }
    const interaction = nearestReadyInteraction(p, worldInteractionPoints(p));
    if (interaction !== undefined) {
        return { ...interaction, y: interaction.y + (interaction.depth ?? 0) * DEPTH_Y_SCALE };
    }

    if ((room.key === "prologue" && p.phase === "prologue-wait") || p.escort.state === "frozen") return undefined;

    const gate = room.story?.gate;
    if (gate !== undefined) {
        if (p.phase === "gate-walk") {
            return { x: player.x, y: player.y + player.h + 22, keyTag: "→", label: "走向城外", urgent: false };
        }
    }

    // 慢时换弹：盘开着时只提示连线；已画好的枪机在下一枪前提示左键发射。
    if (p.reloadOpen) {
        const need = Math.max(1, p.reloadNeedTicks());
        const ratio = Math.max(0, Math.min(1, p.reloadAnswerTicks / need));
        return {
            x: player.x, y: player.y + player.depth * DEPTH_Y_SCALE + player.h + 34,
            keyTag: "连线", label: "画到枪机复位", urgent: p.reloadAnswerTicks > need * 0.7, progress: ratio,
        };
    }
    if (p.reloadPendingEffect !== "") {
        return {
            x: player.x, y: player.y + player.depth * DEPTH_Y_SCALE + player.h + 34,
            keyTag: "左键", label: "枪机已上势 · 打下一枪", urgent: false,
        };
    }
    if (room.key === "gatepath" && !p.carryOn) {
        return { x: player.x, y: player.y + player.h + 24, keyTag: "→", label: "走到高石阶", urgent: false };
    }
    if ((room.key === "escort2" || room.key === "escort3" || room.key === "escort4" || room.key === "escort5") && p.carryOn) {
        return { x: player.x, y: player.y + player.h + 24, keyTag: "→", label: "带她走到出口", urgent: false };
    }

    if (room.key === "village" && p.scavChase) {
        return player.crouch ? undefined : {
            x: player.x, y: player.y + player.h + 22, keyTag: "按住 Ctrl", label: "蹲下躲避", urgent: true,
        };
    }

    if (room.key === "village" && !p.passed) {
        if (p.hasBottle) {
            return {
                x: player.x, y: player.y + player.h + 26,
                keyTag: p.aimHold >= 0.12 ? "松开 F" : "按住 F",
                label: p.aimHold >= 0.12 ? "投瓶" : "瞄准砖地", urgent: false,
            };
        }
    }

    const arch = room.arch;
    if ((room.key === "village" || (room.key === "outside" && p.cartDocked)) &&
        arch.h > 0 && !player.crouch && player.y <= arch.y + 28 &&
        player.x >= arch.x0 - 56 && player.x < arch.x1) {
        return {
            x: (arch.x0 + arch.x1) * 0.5, y: arch.y + arch.h + 44,
            keyTag: "按住 Ctrl", label: room.key === "outside" ? "蹲着穿过拱洞" : "蹲着钻过桌下", urgent: false,
        };
    }

    const museum = room.story?.museum;
    if (room.key === "museum" && museum !== undefined) {
        if (p.phase === "museum-cabinet" && player.x <= p.ox + museum.cabinetX + 60) {
            return { x: museum.cabinetX, y: 64 + 44, keyTag: "E", label: "玻璃柜前 · 收枪入袖", urgent: true };
        }
        if (p.phase === "museum-hall") {
            return player.x >= p.ox + museum.hallX
                ? { x: museum.hallX, y: 120, keyTag: "E", label: "循着脚步去西窗", urgent: false }
                : undefined;
        }
        if (p.phase === "museum-lamp" && player.x >= p.ox + museum.lampX - 72) {
            return { x: museum.lampX, y: 120, keyTag: "E", label: "末厅 · 把灯转向西窗", urgent: true };
        }
        if (p.phase === "museum-return" && player.x <= p.ox + museum.cabinetX + 60) {
            return { x: museum.cabinetX, y: 64 + 44, keyTag: "E", label: "回柜边 · 轻敲两下", urgent: true };
        }
        if (p.phase === "museum-done") {
            return { x: museum.cabinetX, y: 64 + 44, keyTag: "E", label: "回柜边 · 灯还亮着", urgent: false };
        }
        return undefined;
    }

    if (p.phase === "tower-enter") {
        return { x: 605, y: 64, keyTag: "→", label: "跨过门槛 · 走到值夜桌前", urgent: false };
    }
    if (p.phase === "tower-given") {
        return { x: 605, y: 64, keyTag: "", label: "看登记簿 · 西窗的灯", urgent: false };
    }

    if (room.key !== "prologue" && !p.childMode && p.coverNear && !p.coverHug && !p.gripping &&
        p.escort.state !== "calming" && (gate === undefined || p.phase === "gate-hold")) {
        return {
            x: player.x, y: player.y + player.depth * DEPTH_Y_SCALE + player.h + 25,
            keyTag: "按住 Shift", label: "贴靠掩体", urgent: gate !== undefined,
        };
    }
    return undefined;
}
