/**
 * 《向西守望》可选新手实操演练关（精简 4 节 · 北城习场，tutorial_stage.ts）。
 *
 * 设计要点：
 * - 独立于 `ROOMS` 20 房主序列之外，以 `RunSource = "tutorial"` 运行，
 *   0 写入自动档、手动槽位与双通关档案，完全隔离正篇进度；
 * - 100% 真实引擎驱动（移动/纵深/掩体/瞄射/推车/安抚/切人/蹲拱/拾瓶投瓶诱敌），
 *   随时切换键鼠 / 触屏 / 手柄均实时自适应；
 * - 精简 4 节渐进流程（约 1~2 分钟，每节均支持一键跳过或重练，零挫败锁血兜底）：
 *   第 1 节（周戍）：移动、2.5D 三道纵深绕障与看懂视野内外铜针信标；
 *   第 2 节（周戍）：贴石垒掩体挡弹 / 翻滚与火铳瞄射清除靶标；
 *   第 3 节（周戍）：推红布板车入窝 + 走近轻敲安抚受惊小满；
 *   第 4 节（切换小满）：体验角色印章切换、蹲伏穿矮拱、拾瓶砸铁盆引开守卫并抵达终点。
 */

import { INTERACT_DEPTH_REACH, LANE_DEPTH, LANE_ROAD } from "Script/watch/depth";
import type { RoomSpec } from "Script/watch/rooms";
import type { ObjectiveWaypoint, TutorialGuideSnapshot } from "Script/watch/fe/objective_guide";
import type { Play } from "Script/watch/play";

export const TUTORIAL_TOTAL_STEPS = 4;

/** 演练关各目标光环与推进判定共享的单一坐标真源，确保角色进圈即触发刷新。 */
const TUT_S1_GOAL_X = 340;
const TUT_S1_GOAL_R = 34;
const TUT_S2_COVER_X = 452;
const TUT_S2_COVER_R = 20;
const TUT_S4_ARCH_R = 32;
const TUT_S4_EXIT_X = 1680;
const TUT_S4_EXIT_R = 36;

/** 精简 4 节演练关房间定义（不并入 ROOMS，避免影响 20 房索引与 17 章选章计数）。 */
export const TUTORIAL_ROOM: RoomSpec = {
    key: "tutorial",
    originX: 0,
    name: "北城习场 · 初演指引",
    caption: "4 节精简实操：三道纵深绕障 → 掩体挡弹瞄射 → 推车与安抚 → 切小满穿拱投瓶诱敌",
    minX: 0,
    maxX: 1760,
    height: 220,
    depth: LANE_ROAD,
    floors: [{ y: 0, x0: 0, x1: 1760 }],
    solids: [
        // 第 1 节：中近道木栏，引导玩家按 W / 上推摇杆绕入远道（upper）
        { x: 220, w: 68, h: 46, y: 0, label: "演练木栏 · 绕远道通过", lanes: ["lower", "middle"], art: "cover_wood" },
        // 第 2 节：矮石垒掩体，正面左侧贴靠可挡下演练火器手来弹
        { x: 470, w: 64, h: 44, y: 0, label: "演练石垒 · 贴左挡弹", lanes: ["lower", "middle"], art: "cover_stone" },
        // 第 4 节：瓶架与终点门柱
        { x: 1334, w: 32, h: 52, y: 0, label: "瓶架", lanes: ["middle"], art: "cover_wood" },
        { x: 1680, w: 34, h: 132, y: 0, label: "习场终门柱", lanes: ["lower", "upper"], art: "gate_post" },
    ],
    zones: [
        { x0: 1424, x1: 1456, y: 0, h: 6, tint: 2, label: "软土" },
        { x0: 1564, x1: 1596, y: 0, h: 6, tint: 4, label: "铁盆" },
        { x0: 1609, x1: 1641, y: 0, h: 6, tint: 3, label: "砖地" },
    ],
    arch: {
        x0: 1210,
        x1: 1290,
        y: 0,
        h: 44,
        thickness: 10,
        depth: LANE_ROAD,
        label: "演练矮拱 · 净高 44",
    },
    stairs: [],
    cart: {
        startX: 840,
        endX: 968,
        baseY: 0,
        depth: LANE_DEPTH.middle,
        bodyW: 48,
        bodyH: 26,
        wheelR: 12,
        handleOffset: -40,
        clothSide: -1,
    },
    spawns: [
        { x: 88, y: 0, h: 88, label: "周戍 88" },
        { x: 52, y: 0, h: 56, label: "小满 52" },
    ],
    marks: [
        { x: 340, y: 0, kind: 1, label: "远道标点 340" },
        { x: 968, y: 0, kind: 1, label: "轮窝 968" },
        { x: 1580, y: 0, kind: 5, label: "铁盆 1580" },
        { x: 1680, y: 0, kind: 0, label: "习场终点 1680" },
    ],
    dims: [
        { x0: 220, x1: 288, text: "绕障木栏" },
        { x0: 840, x1: 968, text: "推车 128" },
        { x0: 1210, x1: 1290, text: "矮拱 80" },
    ],
    scavenger: {
        x0: 1495,
        x1: 1545,
        y: 0,
        h: 82,
        patrolSpeed: 36,
        approachSpeed: 58,
        hearTicks: 18,
        stallTicks: 160,
        range: 460,
    },
    bottle: { x: 1350, y: 52 },
    softX: 1440,
    basinX: 1580,
    brickX: 1625,
    passLine: 1555,
};

export class TutorialDirector {
    /** 当前小节（1..4） */
    step = 1;
    /** 全部 4 节完成标记 */
    completed = false;
    /** 小节内部子进度 */
    coverPracticed = false;
    private coverHoldT = 0;
    private calmTriggered = false;
    private archPassed = false;
    private bottleDistracted = false;

    init(p: Play): void {
        this.step = 1;
        this.completed = false;
        this.coverPracticed = false;
        this.coverHoldT = 0;
        this.calmTriggered = false;
        this.archPassed = false;
        this.bottleDistracted = false;
        p.enemies = [];
        p.hp = p.maxHp;
        this.refreshGuide(p);
    }

    /** 跳转到指定小节（供正常推进、跳过本节、重练本节共用）。 */
    enterStep(p: Play, targetStep: number, reposition: boolean = false): void {
        if (targetStep > TUTORIAL_TOTAL_STEPS) {
            this.step = TUTORIAL_TOTAL_STEPS;
            this.completed = true;
            p.enemies = [];
            p.flashSet("演练完成！已掌握全部核心交互", 2.2);
            this.refreshGuide(p);
            return;
        }
        const s = Math.max(1, Math.min(TUTORIAL_TOTAL_STEPS, targetStep));
        this.step = s;
        this.completed = false;
        p.hp = p.maxHp;

        if (s === 1) {
            p.enterTutorialSoldierStep(88, 52);
            p.enemies = [];
            p.cartAxle = p.room.cart.startX;
            p.cartDocked = false;
            p.gripping = false;
            p.escort.fear = 0;
            p.escort.state = "follow";
            p.flashSet("第 1 节 · 三道纵深与信标追踪", 1.8);
        } else if (s === 2) {
            this.coverPracticed = false;
            this.coverHoldT = 0;
            if (reposition || p.childMode) {
                p.enterTutorialSoldierStep(390, 354);
            }
            p.enemies = [];
            p.spawnTutorialEnemy(650, 0, "gunner");
            p.spawnTutorialEnemy(720, LANE_DEPTH.upper, "target");
            p.flashSet("第 2 节 · 掩体挡弹与火铳瞄射", 1.8);
        } else if (s === 3) {
            this.calmTriggered = false;
            if (reposition || p.childMode) {
                p.enterTutorialSoldierStep(770, 736);
            }
            p.enemies = [];
            p.cartAxle = p.room.cart.startX;
            p.cartDocked = false;
            p.gripping = false;
            p.escort.fear = 0;
            p.escort.state = "follow";
            p.flashSet("第 3 节 · 推车入窝与安抚小满", 1.8);
        } else if (s === 4) {
            this.archPassed = false;
            this.bottleDistracted = false;
            p.enemies = [];
            p.cartAxle = p.room.cart.endX;
            p.cartDocked = true;
            p.gripping = false;
            p.escort.fear = 0;
            p.escort.state = "follow";
            p.hasBottle = false;
            p.bottleFly = undefined;
            p.bottleLandT = 0;
            p.passed = false;
            p.scavChase = false;
            p.scavState = "patrol";
            p.scavSee = 0;
            p.scavX = p.room.scavenger !== undefined ? p.room.scavenger.x0 : 1495;
            p.enterTutorialChildStep(1148);
            p.partner.x = 1090;
            p.partner.y = 0;
            p.partner.depth = 0;
            p.flashSet("第 4 节 · 切换小满：蹲伏穿拱与投瓶诱敌", 2.0);
        }
        this.refreshGuide(p);
    }

    skipStep(p: Play): void {
        if (this.completed) return;
        this.enterStep(p, this.step + 1, true);
    }

    resetStep(p: Play): void {
        this.completed = false;
        this.enterStep(p, this.step, true);
    }

    update(p: Play, dt: number): void {
        // 演练全程锁血保底，绝不因演练中弹强制重开整关
        if (!p.childMode && p.hp < 1) {
            p.hp = 1;
            p.player.alive = true;
        }
        if (this.completed) {
            this.refreshGuide(p);
            return;
        }

        if (this.step === 1) {
            // 到达木栏后方远道目标圈内且纵深对齐即完成第 1 节（与光环左沿、depthAlignTolerance 同源）
            if (p.player.x >= TUT_S1_GOAL_X - TUT_S1_GOAL_R
                && Math.abs(p.player.depth - LANE_DEPTH.upper) <= INTERACT_DEPTH_REACH) {
                this.enterStep(p, 2, false);
                return;
            }
        } else if (this.step === 2) {
            // 检测到掩体挡弹事件（coveredFlash > 0）或贴靠石垒左侧持续 0.45 秒即视为掌握挡弹
            if (!this.coverPracticed) {
                if (p.coveredFlash > 0.1) {
                    this.coverPracticed = true;
                    p.flashSet("挡下这一枪！现可瞄准击倒前方靶标", 1.8);
                } else if (p.coverHug && p.player.x <= 480) {
                    this.coverHoldT += dt;
                    if (this.coverHoldT >= 0.45) {
                        this.coverPracticed = true;
                        p.flashSet("贴掩体已就位！瞄准击倒前方靶标", 1.6);
                    }
                }
            }
            let alive = 0;
            let i = 0;
            for (i = 0; i < p.enemies.length; i++) {
                if (p.enemies[i].alive) alive += 1;
            }
            if (alive === 0) {
                this.enterStep(p, 3, false);
                return;
            }
        } else if (this.step === 3) {
            if (p.cartDocked && !this.calmTriggered) {
                this.calmTriggered = true;
                p.gripping = false;
                // 推车落窝后，演示小满受惊停步，教玩家走近轻敲两下安抚
                p.partner.x = Math.max(820, Math.min(920, p.player.x - 56));
                p.partner.y = 0;
                p.partner.depth = 0;
                p.escort.fear = 3;
                p.escort.state = "frozen";
                p.escort.targetX = p.partner.x;
                p.escort.note = "三格 · 蹲下捂耳";
                p.flashSet("板车落窝！小满受惊停步，走近按 [E] 安抚她", 2.0);
            } else if (this.calmTriggered && p.escort.state !== "frozen" && p.escort.state !== "calming") {
                this.enterStep(p, 4, false);
                return;
            }
        } else if (this.step === 4) {
            const archCx = (p.room.arch.x0 + p.room.arch.x1) * 0.5;
            if (!this.archPassed
                && (p.player.x >= p.room.arch.x1 - 4 || (p.player.crouch && p.player.x >= archCx - TUT_S4_ARCH_R))) {
                this.archPassed = true;
                p.flashSet("钻进矮拱！去瓶架按 [E] 拾瓶", 1.6);
            }
            if (!this.bottleDistracted
                && (p.scavState === "turn" || p.scavState === "walk" || p.scavState === "stall" || (p.bottleLandT > 0 && p.bottleLandSurface !== "soft"))) {
                this.bottleDistracted = true;
                p.flashSet("守卫已被声响引开！快穿过右侧终点门柱", 1.8);
            }
            if (p.player.x >= TUT_S4_EXIT_X - TUT_S4_EXIT_R) {
                this.completed = true;
                p.flashSet("初演成器！已掌握全部核心玩法", 2.4);
            }
        }

        this.refreshGuide(p);
    }

    private refreshGuide(p: Play): void {
        if (this.completed) {
            p.tutorialGuide = {
                actorRole: "xiaoman",
                cue: "成",
                headline: "演练完成！随时可正式启程或返回标题",
                urgent: false,
                stepCurrent: TUTORIAL_TOTAL_STEPS,
                stepTotal: TUTORIAL_TOTAL_STEPS,
                completed: true,
                waypoints: [],
            };
            return;
        }

        const wps: ObjectiveWaypoint[] = [];
        let actorRole: "zhoushu" | "xiaoman" = p.childMode ? "xiaoman" : "zhoushu";
        let cue = "习";
        let headline = "";
        let urgent = false;

        if (this.step === 1) {
            actorRole = "zhoushu";
            cue = "纵";
            headline = p.player.x < 200
                ? "向右走近木栏，跟着铜针信标按 [W] 切到远道绕过障碍"
                : "按 [W] 走进远道绕过木栏，踩进右侧光环完成本节";
            wps.push({
                id: "tut_s1_goal",
                label: "远道标点",
                category: "move",
                worldX: TUT_S1_GOAL_X,
                worldY: 42,
                depth: LANE_DEPTH.upper,
                primary: true,
                groundRingRadius: TUT_S1_GOAL_R,
                groundY: 0,
                depthAlignTolerance: INTERACT_DEPTH_REACH,
                promptYieldRadius: 0,
            });
        } else if (this.step === 2) {
            actorRole = "zhoushu";
            let targetEnemy = p.enemies.find(e => e.alive);
            let warnEnemy = p.enemies.find(e => e.alive && e.warnT > 0);
            const focus = warnEnemy ?? targetEnemy;
            if (!this.coverPracticed) {
                cue = warnEnemy !== undefined ? "警" : "守";
                urgent = warnEnemy !== undefined;
                headline = "贴石垒左侧按住 [SHIFT] 挡下演练弹，再左键瞄射清除木靶";
                wps.push({
                    id: "tut_s2_cover",
                    label: "石垒掩体",
                    category: "defend",
                    worldX: TUT_S2_COVER_X,
                    worldY: 50,
                    depth: 0,
                    primary: true,
                    urgent,
                    groundRingRadius: TUT_S2_COVER_R,
                    groundY: 0,
                    depthAlignTolerance: INTERACT_DEPTH_REACH,
                    promptYieldRadius: 60,
                });
                if (focus !== undefined) {
                    wps.push({
                        id: "tut_s2_enemy",
                        label: "演练靶标",
                        category: "combat",
                        worldX: focus.x,
                        worldY: focus.y + focus.h + 20,
                        depth: focus.depth ?? 0,
                        primary: false,
                        urgent,
                        depthAlignTolerance: 0,
                    });
                }
            } else {
                cue = "战";
                headline = "瞄准射击击倒剩余演练靶标（也可用 [SPACE] 体验翻滚）";
                if (focus !== undefined) {
                    wps.push({
                        id: "tut_s2_enemy",
                        label: "击倒靶标",
                        category: "combat",
                        worldX: focus.x,
                        worldY: focus.y + focus.h + 20,
                        depth: focus.depth ?? 0,
                        primary: true,
                        urgent: focus.warnT > 0,
                        depthAlignTolerance: 0,
                    });
                }
            }
        } else if (this.step === 3) {
            actorRole = "zhoushu";
            if (!p.cartDocked) {
                cue = "机";
                if (p.gripping) {
                    headline = "按住 [E]+[D] 将红布板车向右推入发光轮窝";
                    wps.push({
                        id: "tut_s3_dock",
                        label: "板车轮窝",
                        category: "interact",
                        worldX: p.room.cart.endX,
                        worldY: 28,
                        depth: 0,
                        primary: true,
                        groundRingRadius: 34,
                        groundY: 0,
                        depthAlignTolerance: 0,
                    });
                } else {
                    headline = "走到红布板车左柄处，按住 [E]+[D] 推入右侧轮窝";
                    wps.push({
                        id: "tut_s3_handle",
                        label: "红布车左柄",
                        category: "interact",
                        worldX: p.cartAxle + p.room.cart.handleOffset,
                        worldY: 54,
                        depth: 0,
                        primary: true,
                        depthAlignTolerance: INTERACT_DEPTH_REACH,
                        promptYieldRadius: 68,
                    });
                }
            } else {
                cue = "危";
                urgent = true;
                headline = "小满受惊停步 —— 走到她身旁按 [E] 轻敲两下安抚";
                wps.push({
                    id: "tut_s3_calm",
                    label: "安抚小满",
                    category: "defend",
                    worldX: p.partner.x,
                    worldY: p.partner.y + p.partner.h + 24,
                    depth: p.partner.depth,
                    primary: true,
                    urgent: true,
                    groundRingRadius: 28,
                    groundY: 0,
                    depthAlignTolerance: INTERACT_DEPTH_REACH,
                    promptYieldRadius: 68,
                });
            }
        } else {
            actorRole = "xiaoman";
            if (!this.archPassed) {
                cue = "潜";
                headline = "已切控小满！按住 [CTRL] 蹲伏穿过前方低矮木拱";
                wps.push({
                    id: "tut_s4_arch",
                    label: "蹲伏穿拱",
                    category: "move",
                    worldX: (p.room.arch.x0 + p.room.arch.x1) * 0.5,
                    worldY: 32,
                    depth: 0,
                    primary: true,
                    groundRingRadius: TUT_S4_ARCH_R,
                    groundY: 0,
                    depthAlignTolerance: 0,
                    promptYieldRadius: 64,
                });
            } else if (!this.bottleDistracted) {
                if (p.hasBottle) {
                    cue = "诱";
                    headline = "按住 [F] 瞄准右侧铁盆松手投瓶，借双响引开巡逻守卫";
                    wps.push({
                        id: "tut_s4_basin",
                        label: "投向铁盆",
                        category: "throw",
                        worldX: p.room.basinX ?? 1580,
                        worldY: 22,
                        depth: 0,
                        primary: true,
                        groundRingRadius: 32,
                        groundY: 0,
                        depthAlignTolerance: 0,
                    });
                } else {
                    cue = "潜";
                    headline = "走到瓶架旁按 [E] 拾起陶瓶，准备投响诱敌";
                    wps.push({
                        id: "tut_s4_bottle",
                        label: "瓶架拾瓶",
                        category: "interact",
                        worldX: p.room.bottle?.x ?? 1350,
                        worldY: 74,
                        depth: 0,
                        primary: true,
                        depthAlignTolerance: 26,
                        promptYieldRadius: 58,
                    });
                }
            } else {
                cue = "行";
                headline = "守卫已被引开！快穿过右侧终门柱完成全部演练";
                wps.push({
                    id: "tut_s4_exit",
                    label: "演练终点",
                    category: "move",
                    worldX: TUT_S4_EXIT_X,
                    worldY: 84,
                    depth: 0,
                    primary: true,
                    groundRingRadius: TUT_S4_EXIT_R,
                    groundY: 0,
                    depthAlignTolerance: 0,
                });
            }
        }

        p.tutorialGuide = {
            actorRole,
            cue,
            headline,
            urgent,
            stepCurrent: this.step,
            stepTotal: TUTORIAL_TOTAL_STEPS,
            completed: false,
            waypoints: wps,
        };
    }
}
