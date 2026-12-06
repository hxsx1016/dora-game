/**
 * 《向西守望》全场景交互配乐状态机、环境声景与角色/NPC 物理拟音导演（SoundscapeDirector v2）。
 *
 * 职责划分：
 * 1. 全 20 首原创 BGM + 2 条动态情绪叠加层（assets/audio/bgm/*.ogg）状态机与平滑交叉淡化，
 *    实现全流程 100% 音乐覆盖（含新手演练、序章夜袭、城门送别、护送折戟、结局幕与史话页）；
 * 2. 动态自适应叠层：战斗交火/预警自动推入战斗鼓弦叠加层（layer_combat_pulse），
 *    空村拾荒者与密林猎犬警觉/追逐自动推入潜行追逐弦乐层（layer_stealth_chase）；
 * 3. 全场景环境循环底噪与空间低通滤波联控（暗渠/低拱/厨柜）；
 * 4. 角色与 NPC 物理拟音（无连重脚步轮播、全双人房小满同行步幅、掩体贴靠、安抚舒气、
 *    敌兵脚步与举铳喝喊、残血/城门重伤轻心跳、演练阶段完成清音）。
 */

import { Content } from "Dora";
import { GATE_ROUTE_PERCENT, Play } from "Script/watch/play";
import { XIAOMAN_WORLD } from "Script/watch/rooms";
import { AudioDirector } from "Script/watch/fe/audio";
import { DualRouteSnapshot } from "Script/watch/fe/contract";
import { ScreenKind } from "Script/watch/fe/ui/menus";

const BGM_ROOT = "assets/audio/bgm/";
const AMB_ROOT = "assets/audio/ambience/";
const FOL_ROOT = "assets/audio/foley/";
const CMB_ROOT = "assets/audio/combat/";
const NPC_ROOT = "assets/audio/npc/";
const UI_ROOT = "assets/audio/ui/";

const LAYER_COMBAT_PULSE = BGM_ROOT + "layer_combat_pulse.ogg";
const LAYER_STEALTH_CHASE = BGM_ROOT + "layer_stealth_chase.ogg";

interface BgmSpec {
    id: string;
    path: string;
    volume: number;
    looping: boolean;
    loopPoint: number;
    fadeIn: number;
}

const BGM_CATALOG: Record<string, BgmSpec> = {
    splash: { id: "splash", path: BGM_ROOT + "splash_brand.ogg", volume: 0.86, looping: false, loopPoint: 0, fadeIn: 0.05 },
    title: { id: "title", path: BGM_ROOT + "title_westward_watch.ogg", volume: 0.80, looping: true, loopPoint: 4.0, fadeIn: 0.85 },
    tutorial: { id: "tutorial", path: BGM_ROOT + "tutorial_drill.ogg", volume: 0.74, looping: true, loopPoint: 0, fadeIn: 1.2 },
    prologue_alarm: { id: "prologue_alarm", path: BGM_ROOT + "prologue_raid_alarm.ogg", volume: 0.74, looping: true, loopPoint: 0, fadeIn: 0.7 },
    prologue: { id: "prologue", path: BGM_ROOT + "prologue_ember_night.ogg", volume: 0.74, looping: true, loopPoint: 0, fadeIn: 1.6 },
    street: { id: "street", path: BGM_ROOT + "street_alley_tension.ogg", volume: 0.78, looping: true, loopPoint: 0, fadeIn: 1.4 },
    checkpoint: { id: "checkpoint", path: BGM_ROOT + "checkpoint_granary.ogg", volume: 0.76, looping: true, loopPoint: 0, fadeIn: 1.5 },
    gate_siege: { id: "gate_siege", path: BGM_ROOT + "gate_siege_45s.ogg", volume: 0.84, looping: true, loopPoint: 48.0, fadeIn: 0.6 },
    gate_farewell: { id: "gate_farewell", path: BGM_ROOT + "gate_farewell_cuff.ogg", volume: 0.70, looping: true, loopPoint: 0, fadeIn: 1.2 },
    gate_count: { id: "gate_count", path: BGM_ROOT + "gate_count_drone.ogg", volume: 0.50, looping: true, loopPoint: 0, fadeIn: 1.5 },
    reunion: { id: "reunion", path: BGM_ROOT + "reunion_hand_in_hand.ogg", volume: 0.80, looping: true, loopPoint: 0, fadeIn: 1.2 },
    escort_combat: { id: "escort_combat", path: BGM_ROOT + "escort_combat.ogg", volume: 0.80, looping: true, loopPoint: 4.0, fadeIn: 1.0 },
    escort_bench: { id: "escort_bench", path: BGM_ROOT + "escort_craft_bench.ogg", volume: 0.72, looping: true, loopPoint: 0, fadeIn: 1.6 },
    escort_defeat: { id: "escort_defeat", path: BGM_ROOT + "escort_defeat.ogg", volume: 0.76, looping: true, loopPoint: 0, fadeIn: 0.9 },
    child_lone: { id: "child_lone", path: BGM_ROOT + "child_lone_journey.ogg", volume: 0.72, looping: true, loopPoint: 0, fadeIn: 1.8 },
    forest_stalk: { id: "forest_stalk", path: BGM_ROOT + "forest_stalk_and_creek.ogg", volume: 0.72, looping: true, loopPoint: 0, fadeIn: 1.6 },
    creek_dawn: { id: "creek_dawn", path: BGM_ROOT + "creek_dawn_reflection.ogg", volume: 0.78, looping: true, loopPoint: 0, fadeIn: 2.0 },
    ending_f03: { id: "ending_f03", path: BGM_ROOT + "ending_f03_lamp.ogg", volume: 0.84, looping: true, loopPoint: 32.0, fadeIn: 0.35 },
    ending_m03: { id: "ending_m03", path: BGM_ROOT + "ending_m03_reunion.ogg", volume: 0.84, looping: true, loopPoint: 32.0, fadeIn: 0.35 },
    museum: { id: "museum", path: BGM_ROOT + "museum_dawn_peace.ogg", volume: 0.80, looping: true, loopPoint: 6.0, fadeIn: 1.8 },
};

const SOLDIER_STONE_STEPS: readonly string[] = [
    FOL_ROOT + "step_soldier_stone_1.ogg",
    FOL_ROOT + "step_soldier_stone_2.ogg",
    FOL_ROOT + "step_soldier_stone_3.ogg",
];
const CHILD_STONE_STEPS: readonly string[] = [
    FOL_ROOT + "step_child_stone_1.ogg",
    FOL_ROOT + "step_child_stone_2.ogg",
    FOL_ROOT + "step_child_stone_3.ogg",
];
const CHILD_MOSS_STEPS: readonly string[] = [
    FOL_ROOT + "step_child_moss_1.ogg",
    FOL_ROOT + "step_child_moss_2.ogg",
];
const CHILD_WATER_STEPS: readonly string[] = [
    FOL_ROOT + "step_child_water_1.ogg",
    FOL_ROOT + "step_child_water_2.ogg",
];
const RAIDER_SPOT_CUES: readonly string[] = [
    NPC_ROOT + "raider_spot_1.ogg",
    NPC_ROOT + "raider_spot_2.ogg",
];

function clamp01(v: number): number {
    return Math.max(0, Math.min(1, v));
}

export class SoundscapeDirector {
    private boundRoomKey = "";
    private stepAccum = 0;
    private partnerStepAccum = 0;
    private prevOnGround = true;
    private prevVy = 0;
    private prevRollT = 0;
    private prevCrouch = false;
    private prevCovered = false;
    private prevHasBottle = false;
    private prevCartAxle = 0;
    private prevPhase = "";
    private prevWeapon = "";
    private prevOfferCount = 0;
    private prevEscortState = "";
    private prevTutorialStep = 0;
    private prevTutorialCompleted = false;
    private lowHpPulseTimer = 0;
    private enemyWarnPrev: Record<number, boolean> = {};
    private enemyPrevX: Record<number, number> = {};
    private enemyStepAccum: Record<number, number> = {};
    private gateTarpPlayed = false;
    private lastSplashActive = false;
    private undertableHeartbeatCd = 0;
    private childIdleSec = 0;
    private childSelfKnockCd = 0;
    private childSelfKnockPending = -1;

    resetForRoom(p: Play): void {
        this.boundRoomKey = p.room.key;
        this.stepAccum = 0;
        this.partnerStepAccum = 0;
        this.prevOnGround = p.player.onGround;
        this.prevVy = p.player.vy;
        this.prevRollT = p.player.rollT;
        this.prevCrouch = p.player.crouch;
        this.prevCovered = p.player.covered;
        this.prevHasBottle = p.hasBottle;
        this.prevCartAxle = p.cartAxle;
        this.prevPhase = p.phase;
        this.prevWeapon = p.equippedWeapon;
        this.prevOfferCount = p.getStoryTalentOffers().length;
        this.prevEscortState = p.escort.state;
        this.prevTutorialStep = p.tutorialGuide?.stepCurrent ?? 0;
        this.prevTutorialCompleted = p.tutorialGuide?.completed === true;
        this.lowHpPulseTimer = 0;
        this.enemyWarnPrev = {};
        this.enemyPrevX = {};
        this.enemyStepAccum = {};
        let i = 0;
        for (i = 0; i < p.enemies.length; i++) {
            this.enemyPrevX[i] = p.enemies[i].x;
            this.enemyStepAccum[i] = 0;
        }
        this.gateTarpPlayed = false;
        this.undertableHeartbeatCd = 0;
        this.childIdleSec = 0;
        this.childSelfKnockCd = 2.0;
        this.childSelfKnockPending = -1;
    }

    /**
     * 菜单态（开机序幕 / 标题 / 选章 / 设置 / 档案 / 结局幕 / 史话页）声景与音乐控制：
     * - 标题与二级菜单共用主旋律不断档，二级菜单自动施加 3600 Hz 柔化纵深感；
     * - 结局幕（epilogue）保留对应路线终曲（留灯 F03 / 团圆 M03）；
     * - 史话页（history）切入温暖宁静的博物馆晨光配乐。
     */
    updateMenu(
        screen: ScreenKind,
        audio: AudioDirector,
        epilogueEnding: "lamp" | "reunion" = "lamp",
    ): void {
        audio.stopBgmLayer(0.4);
        audio.setBgmManualDuck(1.0);

        if (screen === "splash") {
            const spec = BGM_CATALOG.splash;
            audio.setMenuSubscreenMuffled(false);
            audio.stopMenuAmbience(0.2);
            audio.playBgm(spec.id, spec.path, {
                volume: spec.volume,
                looping: false,
                loopPoint: 0,
                fadeIn: spec.fadeIn,
                restart: !this.lastSplashActive,
            });
            this.lastSplashActive = true;
            return;
        }
        this.lastSplashActive = false;

        if (screen === "epilogue") {
            const spec = epilogueEnding === "reunion" ? BGM_CATALOG.ending_m03 : BGM_CATALOG.ending_f03;
            audio.setMenuSubscreenMuffled(false);
            audio.stopMenuAmbience(0.35);
            audio.playBgm(spec.id, spec.path, {
                volume: spec.volume,
                looping: spec.looping,
                loopPoint: spec.loopPoint,
                fadeIn: 1.2,
            });
            return;
        }

        if (screen === "history") {
            const spec = BGM_CATALOG.museum;
            audio.setMenuSubscreenMuffled(false);
            audio.stopMenuAmbience(0.35);
            audio.playBgm(spec.id, spec.path, {
                volume: 0.68,
                looping: spec.looping,
                loopPoint: spec.loopPoint,
                fadeIn: 1.4,
            });
            return;
        }

        const isSubscreen = screen === "chapters"
            || screen === "controls"
            || screen === "saves"
            || screen === "settings";
        audio.setMenuSubscreenMuffled(isSubscreen);
        const titleSpec = BGM_CATALOG.title;
        audio.playBgm(titleSpec.id, titleSpec.path, {
            volume: titleSpec.volume,
            looping: titleSpec.looping,
            loopPoint: titleSpec.loopPoint,
            fadeIn: titleSpec.fadeIn,
        });
        audio.setMenuAmbience(AMB_ROOT + "title_coastal_night_loop.ogg", isSubscreen ? 0.18 : 0.32);
    }

    /** 正式局内每帧驱动（全覆盖 BGM 状态机 + 动态情绪叠层 + 环境声 + 空间滤波 + 角色/NPC 拟音） */
    updatePlay(dt: number, p: Play, view: DualRouteSnapshot, audio: AudioDirector): void {
        audio.stopMenuAmbience(0.4);
        audio.setMenuSubscreenMuffled(false);
        this.lastSplashActive = false;

        if (this.boundRoomKey !== p.room.key) {
            this.resetForRoom(p);
        }

        if (p.paused) {
            return;
        }

        // 1. 选定并平滑切曲主 BGM
        this.syncPlayBgm(p, view, audio);

        // 2. 驱动动态自适应叠加乐层（战斗鼓弦层 / 潜行追逐层）
        this.syncAdaptiveLayer(p, view, audio);

        // 3. 房间环境循环底噪
        this.syncPlayAmbience(dt, p, view, audio);

        // 4. 空间低通滤波（暗渠 / 矮拱 / 序章入柜）
        const inArch = p.room.arch.h > 0
            && p.player.x >= p.room.arch.x0 - 8
            && p.player.x <= p.room.arch.x1 + 8
            && p.player.y <= p.room.arch.y + p.room.arch.h;
        const inCabinet = (p.room.key === "prologue" || p.room.key === "city_night") && (p.phase === "prologue-wait" || p.phase === "prologue-hide");
        const inDitch = (p.room.key === "village" && p.player.crouch && p.player.x >= p.ox + 540)
            || (p.room.key === "xiaoman_journey" && p.player.x >= XIAOMAN_WORLD.culvertX0 - 12 && p.player.x <= XIAOMAN_WORLD.culvertX1 + 12);
        audio.setSpaceMuffled(inArch || inCabinet || inDitch);

        // 5. 角色与 NPC 物理拟音
        this.syncFoley(dt, p, view, audio);
    }

    private syncPlayBgm(p: Play, view: DualRouteSnapshot, audio: AudioDirector): void {
        const key = p.room.key;
        const phase = p.phase;
        let desired: BgmSpec | undefined;
        let manualDuck = 1.0;

        if (key === "tutorial") {
            desired = BGM_CATALOG.tutorial;
        } else if (view.visualMode === "museum" || key === "museum") {
            const mp = view.archive.museumPhase;
            if (mp === "well_reflect" || mp === "return_cabinet") {
                desired = BGM_CATALOG.gate_count;
                manualDuck = 0.45;
            } else {
                desired = BGM_CATALOG.museum;
            }
        } else if (key === "city_night") {
            if (phase === "prologue-wake" || phase === "prologue-shadow" || phase === "prologue-escape" || phase === "prologue-hide") {
                desired = BGM_CATALOG.prologue_alarm;
                if (phase === "prologue-hide") {
                    manualDuck = 0.68;
                }
            } else if (phase.indexOf("prologue-") === 0) {
                desired = BGM_CATALOG.prologue;
            } else if (phase === "city-explore") {
                desired = p.player.x >= 2740 ? BGM_CATALOG.checkpoint : BGM_CATALOG.street;
            } else if (phase === "gate-hold") {
                desired = BGM_CATALOG.gate_siege;
            } else if (phase === "gate-idle") {
                desired = BGM_CATALOG.checkpoint;
                manualDuck = 0.65;
            } else if (phase === "gate-send" || phase === "gate-farewell") {
                desired = BGM_CATALOG.gate_farewell;
                manualDuck = phase === "gate-farewell" ? 0.86 : 1.0;
            } else if (phase === "gate-count") {
                desired = BGM_CATALOG.gate_count;
                if (view.countNumber >= 18) manualDuck = 0.0;
                else if (view.countNumber >= 15) manualDuck = 0.32;
            } else if (phase === "gate-hand" || (view.storyRoute === "soldier" && view.gateReunion.completed)) {
                desired = BGM_CATALOG.reunion;
            } else if (phase === "gate-walk") {
                desired = view.storyRoute === "soldier" ? BGM_CATALOG.reunion : BGM_CATALOG.child_lone;
            } else {
                desired = BGM_CATALOG.gate_count;
                manualDuck = 0.40;
            }
        } else if (key === "north_road") {
            if (p.escortFailed) {
                desired = BGM_CATALOG.escort_defeat;
            } else if (p.player.x < 760) {
                desired = BGM_CATALOG.reunion;
            } else if (p.player.x >= 2420 && p.player.x <= 3080) {
                desired = BGM_CATALOG.escort_bench;
            } else {
                desired = BGM_CATALOG.escort_combat;
            }
        } else if (key === "prologue") {
            if (phase === "prologue-wake" || phase === "prologue-shadow" || phase === "prologue-escape" || phase === "prologue-hide") {
                desired = BGM_CATALOG.prologue_alarm;
                if (phase === "prologue-hide") {
                    manualDuck = 0.68;
                }
            } else {
                desired = BGM_CATALOG.prologue;
            }
        } else if (key === "street" || key === "s1-crossroad" || key === "s2-drygoods" || key === "s3-archway") {
            desired = BGM_CATALOG.street;
        } else if (key === "checkpoint" || key === "c1-yard" || key === "c2-granary") {
            desired = BGM_CATALOG.checkpoint;
        } else if (key === "gate") {
            if (phase === "gate-hold") {
                desired = BGM_CATALOG.gate_siege;
            } else if (phase === "gate-idle") {
                desired = BGM_CATALOG.checkpoint;
                manualDuck = 0.65;
            } else if (phase === "gate-send" || phase === "gate-farewell") {
                desired = BGM_CATALOG.gate_farewell;
                manualDuck = phase === "gate-farewell" ? 0.86 : 1.0;
            } else if (phase === "gate-count") {
                desired = BGM_CATALOG.gate_count;
                if (view.countNumber >= 18) {
                    manualDuck = 0.0;
                } else if (view.countNumber >= 15) {
                    manualDuck = 0.32;
                }
            } else if (phase === "gate-hand" || (view.storyRoute === "soldier" && view.gateReunion.completed)) {
                desired = BGM_CATALOG.reunion;
            } else if (phase === "gate-walk") {
                desired = view.storyRoute === "soldier" ? BGM_CATALOG.reunion : BGM_CATALOG.child_lone;
            } else {
                desired = BGM_CATALOG.gate_count;
                manualDuck = 0.40;
            }
        } else if (key === "gatepath") {
            desired = BGM_CATALOG.reunion;
        } else if (key === "xiaoman_journey") {
            if (p.player.x < XIAOMAN_WORLD.towerApproachX && phase.indexOf("tower-") !== 0) {
                const ambPath = p.player.x < XIAOMAN_WORLD.outsideEndX
                    ? (AMB_ROOT + "title_coastal_night_loop.ogg")
                    : (AMB_ROOT + "escort_mountain_night_loop.ogg");
                audio.setSceneAmbience("scene_main_amb", "ambience", ambPath, p.player.x < XIAOMAN_WORLD.outsideEndX ? 0.28 : 0.24);
            } else {
                audio.stopSceneAmbience("scene_main_amb", 0.3);
            }
        } else if (key === "escort3") {
            desired = BGM_CATALOG.escort_bench;
        } else if (key === "escort1" || key === "escort2" || key === "escort4" || key === "escort5") {
            desired = p.escortFailed ? BGM_CATALOG.escort_defeat : BGM_CATALOG.escort_combat;
        } else if (key === "xiaoman_journey") {
            const endingActive = phase === "tower-knock" || phase === "tower-given" || phase === "tower-end";
            if (endingActive) {
                desired = BGM_CATALOG.ending_f03;
            } else if (p.player.x >= XIAOMAN_WORLD.towerApproachX || phase.indexOf("tower-") === 0) {
                desired = BGM_CATALOG.creek_dawn;
                manualDuck = 0.72;
            } else if (p.player.x >= XIAOMAN_WORLD.forestOffset + 1140) {
                desired = BGM_CATALOG.creek_dawn;
            } else if (p.player.x >= XIAOMAN_WORLD.culvertX1) {
                desired = BGM_CATALOG.forest_stalk;
            } else {
                desired = BGM_CATALOG.child_lone;
            }
        } else if (key === "outside" || key === "village") {
            desired = BGM_CATALOG.child_lone;
        } else if (key === "forest") {
            desired = (p.player.x >= p.ox + 1140) ? BGM_CATALOG.creek_dawn : BGM_CATALOG.forest_stalk;
        } else if (key === "tower") {
            const endingActive = phase === "tower-knock" || phase === "tower-given" || phase === "tower-end";
            if (endingActive) {
                desired = view.storyRoute === "soldier" ? BGM_CATALOG.ending_m03 : BGM_CATALOG.ending_f03;
            } else {
                desired = BGM_CATALOG.creek_dawn;
                manualDuck = 0.72;
            }
        }

        audio.setBgmManualDuck(manualDuck);
        if (desired === undefined) {
            if (audio.getCurrentBgmId() !== "") {
                audio.stopBgm(1.2);
            }
            return;
        }
        const forceRestart = desired.id === "ending_f03" || desired.id === "ending_m03"
            ? (this.prevPhase !== "tower-knock" && this.prevPhase !== "tower-given" && this.prevPhase !== "tower-end")
            : (desired.id === "gate_siege" && this.prevPhase !== "gate-hold");

        audio.playBgm(desired.id, desired.path, {
            volume: desired.volume,
            looping: desired.looping,
            loopPoint: desired.loopPoint,
            fadeIn: desired.fadeIn,
            restart: forceRestart,
        });
    }

    /** 战斗烈度 / 潜行追逐自适应叠加乐层 */
    private syncAdaptiveLayer(p: Play, view: DualRouteSnapshot, audio: AudioDirector): void {
        const key = p.room.key;
        if (view.visualMode === "museum" || p.escortFailed) {
            audio.stopBgmLayer(0.5);
            return;
        }

        const isCombatRoom = (key === "city_night" && p.phase === "city-explore")
            || (key === "north_road" && p.player.x >= 760 && !(p.player.x >= 2420 && p.player.x <= 3080))
            || key === "street"
            || key === "s1-crossroad"
            || key === "s2-drygoods"
            || key === "s3-archway"
            || key === "checkpoint"
            || key === "c1-yard"
            || key === "c2-granary"
            || key === "escort1"
            || key === "escort2"
            || key === "escort4"
            || key === "escort5";

        if (isCombatRoom) {
            let alive = 0;
            let anyWarn = false;
            let minDist = 9999;
            let i = 0;
            for (i = 0; i < p.enemies.length; i++) {
                const en = p.enemies[i];
                if (en.alive && en.kind !== "target") {
                    alive += 1;
                    if (en.warnT > 0) {
                        anyWarn = true;
                    }
                    const d = Math.abs(en.x - p.player.x);
                    if (d < minDist) {
                        minDist = d;
                    }
                }
            }
            let targetMix = 0;
            if (anyWarn) {
                targetMix = 0.92;
            } else if (alive > 0 && minDist < 420) {
                targetMix = 0.56;
            } else if (alive > 0 && minDist < 680) {
                targetMix = 0.28;
            }
            audio.setBgmLayer("combat_pulse", LAYER_COMBAT_PULSE, targetMix, 0.62, 2.8);
            return;
        }

        if (key === "xiaoman_journey") {
            if (p.player.x >= XIAOMAN_WORLD.outsideEndX && p.player.x <= XIAOMAN_WORLD.culvertX1 + 40) {
                let targetMix = 0;
                if (p.scavState === "chase") targetMix = 0.92;
                else if (p.scavState === "turn" || p.scavState === "walk" || p.scavState === "stall" || p.scavState === "disengage") targetMix = 0.38;
                audio.setBgmLayer("stealth_chase", LAYER_STEALTH_CHASE, targetMix, 0.68, 3.2);
                return;
            }
            if (p.player.x > XIAOMAN_WORLD.culvertX1 + 40 && p.player.x < XIAOMAN_WORLD.forestOffset + 1140) {
                let targetMix = 0;
                if (p.dogState === "chase") targetMix = 0.95;
                else if (p.dogState === "ear" || p.dogState === "sniff") targetMix = 0.42;
                audio.setBgmLayer("stealth_chase", LAYER_STEALTH_CHASE, targetMix, 0.68, 3.2);
                return;
            }
            audio.stopBgmLayer(0.6);
            return;
        }

        if (key === "village") {
            let targetMix = 0;
            if (p.scavState === "chase") {
                targetMix = 0.92;
            } else if (p.scavState === "turn" || p.scavState === "walk" || p.scavState === "stall") {
                targetMix = 0.38;
            }
            audio.setBgmLayer("stealth_chase", LAYER_STEALTH_CHASE, targetMix, 0.68, 3.2);
            return;
        }

        if (key === "forest" && p.player.x < p.ox + 1140) {
            let targetMix = 0;
            if (p.dogState === "chase") {
                targetMix = 0.95;
            } else if (p.dogState === "ear" || p.dogState === "sniff") {
                targetMix = 0.42;
            }
            audio.setBgmLayer("stealth_chase", LAYER_STEALTH_CHASE, targetMix, 0.68, 3.2);
            return;
        }

        audio.stopBgmLayer(0.6);
    }

    private syncPlayAmbience(dt: number, p: Play, view: DualRouteSnapshot, audio: AudioDirector): void {
        const key = p.room.key;
        const phase = p.phase;

        // 1. 主场景底噪（仅补齐原插件未覆盖的房间，避免与 fe-01 / fe-04 / fe-05 / fe-06 既有循环重叠）
        if (key === "tutorial") {
            audio.setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT + "title_coastal_night_loop.ogg", 0.16);
        } else if (key === "city_night") {
            if (phase === "prologue-wake" || view.visualMode === "museum") {
                audio.stopSceneAmbience("scene_main_amb", 0.3);
            } else if (phase.indexOf("prologue-") === 0) {
                audio.setSceneAmbience("scene_main_amb", "ambience", "assets/audio/prologue/night_distant_fire.ogg", 0.24);
            } else if (phase === "city-explore") {
                if (p.player.x >= 2740) {
                    audio.setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT + "checkpoint_wind_chains_loop.ogg", 0.36);
                } else {
                    audio.setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT + "street_fire_ember_loop.ogg", 0.34);
                }
            } else if (phase === "gate-idle" || phase === "gate-hold" || phase === "gate-send") {
                const gateWounded = p.maxHp > 0 && p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp;
                const ambPath = (phase === "gate-send" && gateWounded)
                    ? "assets/audio/prologue/night_distant_fire.ogg"
                    : (AMB_ROOT + "gate_siege_ambience_loop.ogg");
                const ambVol = phase === "gate-hold" ? 0.42 : (gateWounded ? 0.38 : 0.28);
                audio.setSceneAmbience("scene_main_amb", "ambience", ambPath, ambVol);
            } else {
                audio.stopSceneAmbience("scene_main_amb", 0.3);
            }
        } else if (key === "north_road") {
            if (p.player.x >= 2420 && p.player.x <= 3080) {
                audio.setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT + "escort_bench_lantern_loop.ogg", 0.38);
            } else {
                audio.setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT + "escort_mountain_night_loop.ogg", 0.34);
            }
        } else if (key === "prologue" && phase !== "prologue-wake" && view.visualMode !== "museum") {
            audio.setSceneAmbience("scene_main_amb", "ambience", "assets/audio/prologue/night_distant_fire.ogg", 0.24);
        } else if (key === "street" || key === "s1-crossroad" || key === "s2-drygoods" || key === "s3-archway") {
            audio.setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT + "street_fire_ember_loop.ogg", 0.34);
        } else if (key === "checkpoint" || key === "c1-yard" || key === "c2-granary") {
            audio.setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT + "checkpoint_wind_chains_loop.ogg", 0.36);
        } else if (key === "gate" && (phase === "gate-idle" || phase === "gate-hold" || phase === "gate-send")) {
            const gateWounded = p.maxHp > 0 && p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp;
            const ambPath = (phase === "gate-send" && gateWounded)
                ? "assets/audio/prologue/night_distant_fire.ogg"
                : (AMB_ROOT + "gate_siege_ambience_loop.ogg");
            const ambVol = phase === "gate-hold" ? 0.42 : (gateWounded ? 0.38 : 0.28);
            audio.setSceneAmbience("scene_main_amb", "ambience", ambPath, ambVol);
        } else if (key === "gatepath" || key === "escort1" || key === "escort2" || key === "escort4" || key === "escort5") {
            audio.setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT + "escort_mountain_night_loop.ogg", 0.34);
        } else if (key === "xiaoman_journey") {
            if (p.player.x < XIAOMAN_WORLD.towerApproachX && phase.indexOf("tower-") !== 0) {
                const ambPath = p.player.x < XIAOMAN_WORLD.outsideEndX
                    ? (AMB_ROOT + "title_coastal_night_loop.ogg")
                    : (AMB_ROOT + "escort_mountain_night_loop.ogg");
                audio.setSceneAmbience("scene_main_amb", "ambience", ambPath, p.player.x < XIAOMAN_WORLD.outsideEndX ? 0.28 : 0.24);
            } else {
                audio.stopSceneAmbience("scene_main_amb", 0.3);
            }
        } else if (key === "escort3") {
            audio.setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT + "escort_bench_lantern_loop.ogg", 0.38);
        } else {
            audio.stopSceneAmbience("scene_main_amb", 0.3);
        }

        // 2. 城门 45 秒守点绞盘铁链拉升音 + 启止落锁 + 第 12s 破棚布坠落
        if ((key === "gate" || key === "city_night") && phase === "gate-hold") {
            if (this.prevPhase !== "gate-hold") {
                audio.playFoley("gate:winch_start", CMB_ROOT + "gate_winch_start.ogg", 0.80, -0.25, 250);
                this.gateTarpPlayed = false;
            }
            const progress = clamp01(p.gateTick / 2700);
            audio.setSceneAmbience("scene_winch_chain", "ambience", AMB_ROOT + "gate_winch_chain_loop.ogg", 0.26 + progress * 0.16);
            if (!this.gateTarpPlayed && p.gateTick >= 720) {
                this.gateTarpPlayed = true;
                audio.playFoley("gate:tarp_fall", CMB_ROOT + "gate_tarp_fall.ogg", 0.72, 0.18, 500);
            }
        } else {
            if ((key === "gate" || key === "city_night") && this.prevPhase === "gate-hold" && phase === "gate-send") {
                audio.playFoley("gate:winch_lock", CMB_ROOT + "gate_winch_lock.ogg", 0.88, -0.1, 250);
            }
            audio.stopSceneAmbience("scene_winch_chain", 0.25);
        }

        // 3. 涵洞 / 水门低拱 / 暗渠潮湿滴水共鸣
        const nearCulvert = (p.room.arch.h > 0 && p.player.x >= p.room.arch.x0 - 40 && p.player.x <= p.room.arch.x1 + 40)
            || (key === "village" && p.player.x >= p.ox + 520)
            || (key === "forest" && p.player.x >= p.ox + 830 && p.player.x <= p.ox + 1230)
            || (key === "xiaoman_journey" && (
                (p.player.x >= XIAOMAN_WORLD.culvertX0 - 80 && p.player.x <= XIAOMAN_WORLD.culvertX1 + 80)
                || (p.player.x >= XIAOMAN_WORLD.forestOffset + 830 && p.player.x <= XIAOMAN_WORLD.forestOffset + 1230)
            ));
        if (nearCulvert && view.visualMode !== "museum") {
            audio.setSceneAmbience("scene_culvert_drip", "water", AMB_ROOT + "culvert_drip_echo_loop.ogg", 0.30);
        } else {
            audio.stopSceneAmbience("scene_culvert_drip", 0.35);
        }

        // 4. 非 outside 房间（checkpoint / c2-granary / tutorial）板车推轮声
        if (key !== "outside" && p.room.cart.bodyW > 0 && dt > 0.0001) {
            const speed = Math.abs(p.cartAxle - this.prevCartAxle) / dt;
            if (speed > 4) {
                const vol = Math.min(0.46, 0.18 + (speed / 64) * 0.28);
                audio.setSceneAmbience("scene_cart_wheel", "ambience", "assets/audio/child/cart_wheel_loop.ogg", vol);
            } else {
                audio.stopSceneAmbience("scene_cart_wheel", 0.12);
            }
        } else {
            audio.stopSceneAmbience("scene_cart_wheel", 0.12);
        }
        this.prevCartAxle = p.cartAxle;
    }

    private syncFoley(dt: number, p: Play, view: DualRouteSnapshot, audio: AudioDirector): void {
        const key = p.room.key;
        const inCutscene = view.visualMode === "museum"
            || ((key === "prologue" || key === "city_night") && (p.phase === "prologue-wake" || p.phase === "prologue-shadow" || p.phase === "prologue-give"))
            || ((key === "gate" || key === "city_night") && (p.phase === "gate-farewell" || p.phase === "gate-count" || p.phase === "gate-wait" || p.phase === "gate-hand"))
            || ((key === "tower" || key === "xiaoman_journey") && (p.phase === "tower-knock" || p.phase === "tower-given" || p.phase === "tower-end"));

        // 演练关阶段完成与通关清音
        if (key === "tutorial" && p.tutorialGuide !== undefined) {
            const curStep = p.tutorialGuide.stepCurrent;
            const done = p.tutorialGuide.completed;
            if ((this.prevTutorialStep > 0 && curStep > this.prevTutorialStep) || (done && !this.prevTutorialCompleted)) {
                audio.playUi("ui:tutorial_clear", UI_ROOT + "segment_clear.ogg", 0.72, 0.25);
            }
            this.prevTutorialStep = curStep;
            this.prevTutorialCompleted = done;
        }

        // 本领卡浮现音效
        const offerCount = p.getStoryTalentOffers().length;
        if (offerCount > 0 && this.prevOfferCount === 0) {
            audio.playUi("ui:talent_appear", UI_ROOT + "talent_appear.ogg", 0.72, 0.2);
        }
        this.prevOfferCount = offerCount;

        // 快捷切换时间穿梭器（T / L3）非工台换装音
        if (!p.craftBench.active && this.prevWeapon !== "" && p.equippedWeapon !== this.prevWeapon) {
            audio.playFoley("weapon:switch", CMB_ROOT + "weapon_switch_artifact.ogg", 0.78, 0, 140);
        }
        this.prevWeapon = p.equippedWeapon;

        // 空村/演练关/无缝大世界拾瓶音效
        if ((key === "village" || key === "xiaoman_journey" || key === "tutorial") && p.hasBottle && !this.prevHasBottle) {
            audio.playFoley("village:bottle_pickup", FOL_ROOT + "bottle_pickup.ogg", 0.76, audio.panForWorldX(p.player.x), 180);
        }
        this.prevHasBottle = p.hasBottle;

        // 两下轻敲安抚小满完成后：柔和舒气声
        if (this.prevEscortState === "calming" && p.escort.state === "follow") {
            const sighPath = NPC_ROOT + "xiaoman_calm_sigh.ogg";
            if (Content.exist(sighPath)) {
                audio.playNpcCue("npc:xiaoman_calm", sighPath, 0.64, audio.panForWorldX(p.partner.x), 400, "voice");
            }
        }
        this.prevEscortState = p.escort.state;

        // 残血 / 城门血线跌破 80% 警示轻心跳
        const lowHpWarning = !inCutscene
            && !p.childMode
            && !p.escortFailed
            && key !== "tutorial"
            && ((p.hp === 1 && p.maxHp >= 2) || ((key === "gate" || key === "city_night") && p.phase === "gate-hold" && p.hp * 100 < GATE_ROUTE_PERCENT * Math.max(1, p.maxHp)));
        if (lowHpWarning && dt > 0) {
            this.lowHpPulseTimer += dt;
            if (this.lowHpPulseTimer >= 1.05) {
                this.lowHpPulseTimer = 0;
                audio.playFoley("combat:low_hp_hb", "assets/audio/prologue/heartbeat.ogg", 0.30, 0, 900);
            }
        } else {
            this.lowHpPulseTimer = 0.75;
        }

        // 空村木桌下躲避拾荒者心跳声（拾荒者靠近或警戒时节奏加快，强化孤身害怕感）
        if (dt > 0 && (key === "village" || key === "xiaoman_journey") && p.childMode && p.player.crouch && p.room.scavenger !== undefined) {
            const underTable = key === "xiaoman_journey"
                ? (p.player.x >= XIAOMAN_WORLD.villageTableX0 - 18 && p.player.x <= XIAOMAN_WORLD.villageTableX1 + 16)
                : (p.player.x >= p.ox + 286 && p.player.x <= p.ox + 432);
            const scavDist = Math.abs(p.scavX - p.player.x);
            const scavDanger = p.scavState === "chase" || p.scavState === "turn" || scavDist <= 220;
            if (underTable && scavDanger) {
                this.undertableHeartbeatCd -= dt;
                if (this.undertableHeartbeatCd <= 0) {
                    const panic = clamp01(1 - scavDist / 240);
                    audio.playFoley(
                        "village:undertable_heartbeat",
                        "assets/audio/prologue/heartbeat.ogg",
                        0.32 + panic * 0.28,
                        0,
                        420,
                    );
                    this.undertableHeartbeatCd = 0.88 - panic * 0.30;
                }
            } else {
                this.undertableHeartbeatCd = Math.min(this.undertableHeartbeatCd, 0.2);
            }
        } else {
            this.undertableHeartbeatCd = 0;
        }

        // 小满独行线停步自我安抚：静立片刻后轻拍怀里针套敲出极轻的两下暗号（模仿哥哥哄自己）
        if (dt > 0 && p.childMode && !inCutscene && (
            key === "outside" || key === "village" || key === "forest"
            || (key === "xiaoman_journey" && p.phase === "journey")
        )) {
            const moving = Math.abs(p.player.vx) > 6 || Math.abs(p.player.depthSpeed) > 6 || !p.player.onGround || p.gripping || p.aimHold > 0;
            if (moving) {
                this.childIdleSec = 0;
                this.childSelfKnockPending = -1;
            } else {
                this.childIdleSec += dt;
                if (this.childSelfKnockCd > 0) {
                    this.childSelfKnockCd = Math.max(0, this.childSelfKnockCd - dt);
                }
                if (this.childSelfKnockPending >= 0) {
                    this.childSelfKnockPending -= dt;
                    if (this.childSelfKnockPending <= 0) {
                        this.childSelfKnockPending = -1;
                        audio.playFoley("child:self_knock_2", "assets/audio/sfx/knock.ogg", 0.22, audio.panForWorldX(p.player.x), 120);
                    }
                } else if (this.childIdleSec >= 3.2 && this.childSelfKnockCd <= 0) {
                    audio.playFoley("child:self_knock_1", "assets/audio/sfx/knock.ogg", 0.20, audio.panForWorldX(p.player.x), 120);
                    this.childSelfKnockPending = 0.22;
                    this.childSelfKnockCd = 9.5;
                }
            }
        } else {
            this.childIdleSec = 0;
            this.childSelfKnockPending = -1;
        }

        this.syncLocomotionAndCombatFoley(dt, p, audio, inCutscene);
        this.prevPhase = p.phase;
    }

    private syncLocomotionAndCombatFoley(dt: number, p: Play, audio: AudioDirector, suppressLocomotion: boolean): void {
        const a = p.player;
        const pan = audio.panForWorldX(a.x);

        if (!suppressLocomotion && dt > 0) {
            // 1. 翻滚 / 滑铲
            if (a.rollT > 0 && this.prevRollT <= 0) {
                audio.playFoley("foley:roll", FOL_ROOT + "soldier_roll.ogg", 0.74, pan, 220);
            }

            // 2. 起跳 / 落地
            if (!a.onGround && this.prevOnGround && a.vy > 80) {
                const jPath = p.childMode ? (FOL_ROOT + "jump_child.ogg") : (FOL_ROOT + "jump_soldier.ogg");
                audio.playFoley("foley:jump", jPath, 0.56, pan, 160);
            } else if (a.onGround && !this.prevOnGround && this.prevVy < -60) {
                const lPath = p.childMode ? (FOL_ROOT + "land_child.ogg") : (FOL_ROOT + "land_soldier.ogg");
                const impactVol = clamp01(0.36 + Math.min(1, Math.abs(this.prevVy) / 420) * 0.42);
                audio.playFoley("foley:land", lPath, impactVol, pan, 120);
            }

            // 3. 蹲伏 / 贴靠掩体衣料轻响
            if (a.crouch && !this.prevCrouch && a.onGround) {
                audio.playFoley("foley:crouch", FOL_ROOT + "crouch_rustle.ogg", 0.34, pan, 180);
            } else if (a.covered && !this.prevCovered && a.onGround) {
                audio.playFoley("foley:cover", FOL_ROOT + "crouch_rustle.ogg", 0.26, pan, 220);
            }

            // 4. 地面移动脚步（按材质区分 + 无连重变体轮播）
            const speedX = Math.abs(a.vx);
            if (a.onGround && a.rollT <= 0 && speedX > 12) {
                this.stepAccum += speedX * dt;
                const stride = p.childMode ? (a.crouch ? 26 : 34) : 48;
                if (this.stepAccum >= stride) {
                    this.stepAccum -= stride;
                    const stepInfo = this.pickPlayerFootstep(p, audio);
                    audio.playFoley("foley:step", stepInfo.path, stepInfo.vol, pan, 140);
                }
            } else if (speedX <= 4) {
                this.stepAccum = Math.min(this.stepAccum, 16);
            }

            // 5. 全双人房同行小满轻步幅（含序章/街口/卡口/城门/牵手北行，不限于 gatepath）
            if (!p.childMode && !p.carryOn && p.partner.alive && Math.abs(p.partner.vx) > 8) {
                this.partnerStepAccum += Math.abs(p.partner.vx) * dt;
                if (this.partnerStepAccum >= 34) {
                    this.partnerStepAccum -= 34;
                    const dist = Math.abs(p.partner.x - a.x);
                    if (dist < 460) {
                        const atten = clamp01(1 - dist / 460);
                        const baseVol = (p.room.key === "gatepath" || (p.room.key === "north_road" && p.player.x < 760)) ? 0.46 : 0.34;
                        const cPath = audio.pickVariant("step:partner", CHILD_STONE_STEPS);
                        audio.playFoley("foley:partner_step", cPath, baseVol * (0.35 + 0.65 * atten), audio.panForWorldX(p.partner.x), 150);
                    }
                }
            }
        }

        // 6. 敌兵举铳预警 + 敌兵发现目标喝喊 + 敌兵移动沉重脚步
        let i = 0;
        for (i = 0; i < p.enemies.length; i++) {
            const en = p.enemies[i];
            const warnNow = en.alive && en.warnT > 0;
            const warnWas = this.enemyWarnPrev[i] === true;
            if (warnNow && !warnWas) {
                const enPan = audio.panForWorldX(en.x);
                audio.playFoley("combat:enemy_warn:" + i, CMB_ROOT + "enemy_warn.ogg", 0.68, enPan, 300);
                if (en.kind !== "target") {
                    const spotPath = audio.pickVariant("npc:raider_spot", RAIDER_SPOT_CUES);
                    if (Content.exist(spotPath)) {
                        audio.playNpcCue("npc:raider_spot:" + i, spotPath, 0.56, enPan, 1800, "sfx");
                    }
                }
            }
            this.enemyWarnPrev[i] = warnNow;

            if (!suppressLocomotion && en.alive && en.kind !== "target") {
                const prevX = this.enemyPrevX[i] ?? en.x;
                const dx = Math.abs(en.x - prevX);
                if (dx > 0.05) {
                    const acc = (this.enemyStepAccum[i] ?? 0) + dx;
                    if (acc >= 46) {
                        this.enemyStepAccum[i] = acc - 46;
                        const dist = Math.abs(en.x - a.x);
                        if (dist < 420) {
                            const atten = clamp01(1 - dist / 420);
                            const stepPath = audio.pickVariant("step:enemy", SOLDIER_STONE_STEPS);
                            audio.playFoley("npc:enemy_step:" + i, stepPath, 0.20 + 0.28 * atten, audio.panForWorldX(en.x), 240);
                        }
                    } else {
                        this.enemyStepAccum[i] = acc;
                    }
                }
                this.enemyPrevX[i] = en.x;
            }
        }

        this.prevOnGround = a.onGround;
        this.prevVy = a.vy;
        this.prevRollT = a.rollT;
        this.prevCrouch = a.crouch;
        this.prevCovered = a.covered;
    }

    private pickPlayerFootstep(p: Play, audio: AudioDirector): { path: string; vol: number } {
        if (!p.childMode) {
            return {
                path: audio.pickVariant("step:soldier_stone", SOLDIER_STONE_STEPS),
                vol: p.player.crouch ? 0.34 : 0.54,
            };
        }
        const key = p.room.key;
        const slowFactor = p.player.crouch ? 0.52 : (Math.abs(p.player.vx) <= 95 ? 0.68 : 1.0);
        if (key === "xiaoman_journey") {
            const px = p.player.x;
            if ((px >= XIAOMAN_WORLD.culvertX0 - 10 && px <= XIAOMAN_WORLD.culvertX1 + 20)
                || (px >= XIAOMAN_WORLD.forestCreekX0 && px <= XIAOMAN_WORLD.forestCreekX1 + 40)) {
                return { path: audio.pickVariant("step:child_water", CHILD_WATER_STEPS), vol: 0.44 * slowFactor };
            }
            if (px > XIAOMAN_WORLD.culvertX1 + 20 && px < XIAOMAN_WORLD.forestEndX) {
                return { path: audio.pickVariant("step:child_moss", CHILD_MOSS_STEPS), vol: 0.36 * slowFactor };
            }
            return { path: audio.pickVariant("step:child_stone", CHILD_STONE_STEPS), vol: 0.48 * slowFactor };
        }
        if (key === "forest") {
            if (p.player.x >= p.ox + 1310) {
                return { path: audio.pickVariant("step:child_water", CHILD_WATER_STEPS), vol: 0.46 * slowFactor };
            }
            return { path: audio.pickVariant("step:child_moss", CHILD_MOSS_STEPS), vol: 0.36 * slowFactor };
        }
        if (key === "village" && p.player.x >= p.ox + 540) {
            return { path: audio.pickVariant("step:child_water", CHILD_WATER_STEPS), vol: 0.42 * slowFactor };
        }
        return {
            path: audio.pickVariant("step:child_stone", CHILD_STONE_STEPS),
            vol: 0.48 * slowFactor,
        };
    }
}
