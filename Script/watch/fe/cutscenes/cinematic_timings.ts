/**
 * 《向西守望》纯 3D 电影演出时序与状态控制器（cinematic_timings.ts）。
 * 彻底剥离原 gate_transition.ts / tower_endings.ts / well_museum.ts 的 2D 绘图代码，
 * 为全 3D 场景运镜、音频节拍、北塔双结局一镜到底与博物馆跨时空回归提供统一精确时序。
 */

import { GATE_COUNT_END, Play, TOWER_CONFIRM_TICKS } from "Script/watch/play";
import { FrameEvents } from "Script/watch/fe/adapter";
import { AudioDirector } from "Script/watch/fe/audio";
import { DualRouteSnapshot } from "Script/watch/fe/contract";

export interface TowerEndingTimings {
    readonly knock1Sec: number;
    readonly knock2Sec: number;
    readonly reply1Sec: number;
    readonly reply2Sec: number;
    readonly doorOpenSec: number;
    readonly indoorCutSec: number;
    readonly row1StartSec: number;
    readonly row1EndSec: number;
    readonly pivotStartSec: number;
    readonly pivotEndSec: number;
    readonly divergeEndSec: number;
    readonly holdReadySec: number;
}

export const TOWER_ENDING_TIMINGS: TowerEndingTimings = {
    knock1Sec: 0.00,
    knock2Sec: 0.20,
    reply1Sec: 0.42,
    reply2Sec: 0.54,
    doorOpenSec: 0.60,
    indoorCutSec: 1.40,
    row1StartSec: 2.20,
    row1EndSec: 3.40,
    pivotStartSec: 3.40,
    pivotEndSec: 4.20,
    divergeEndSec: 6.80,
    holdReadySec: TOWER_CONFIRM_TICKS / 60,
};

export interface TowerCamCue {
    active: boolean;
    seqElapsed: number;
    doorOpenFrac: number;
    knockFlash: number;
    route: "child" | "soldier";
}

export interface GateCamCue {
    active: boolean;
    morph: number;
    effectiveMorph: number;
    countTick: number;
    reunionProgress: number;
    behindGateImpulse: number;
    behindGateSilent: boolean;
    listeningDoor: boolean;
}

export interface OutsideCamCue {
    clothMemoryT: number;
    latchOpenT: number;
}

export interface MuseumCamCue {
    active: boolean;
    lampTurnT: number;
    returnT: number;
}

export interface CinematicCamContext {
    tower: TowerCamCue;
    gate: GateCamCue;
    outside: OutsideCamCue;
    museum: MuseumCamCue;
}

export function createEmptyCamCue(): CinematicCamContext {
    return {
        tower: { active: false, seqElapsed: 0, doorOpenFrac: 0, knockFlash: 0, route: "child" },
        gate: {
            active: false,
            morph: 0,
            effectiveMorph: 0,
            countTick: 0,
            reunionProgress: 0,
            behindGateImpulse: 0,
            behindGateSilent: false,
            listeningDoor: false,
        },
        outside: { clothMemoryT: 0, latchOpenT: 0 },
        museum: { active: false, lampTurnT: 0, returnT: 0 },
    };
}

/** 门后断后 5 次战斗闷响触发点（按 1..20 计数值标定，复用真实战地/城门音效） */
const BEHIND_GATE_IMPULSE_COUNTS: readonly { count: number; amp: number; sfx: string }[] = [
    { count: 2, amp: 0.55, sfx: "assets/audio/gate/gate_slam.ogg" },
    { count: 5, amp: 0.72, sfx: "assets/audio/combat/shot.ogg" },
    { count: 8, amp: 0.78, sfx: "assets/audio/combat/cover_block_wood.ogg" },
    { count: 10, amp: 0.85, sfx: "assets/audio/combat/shot_enemy.ogg" },
    { count: 12, amp: 1.00, sfx: "assets/audio/combat/prop_break.ogg" },
];

export class CinematicTimingController {
    private lastRoomKey = "";
    private lastPhase = "";

    // 北城门数数与门后声场状态
    private gateBehindImpulse = 0;
    private gateFiredCounts: Record<number, boolean> = {};
    private reunionHold = 0;

    // 城外红布回忆计时（支持 1.85s 3D 运镜延展）
    private outsideMemoryTimer = -1;
    private outsideMemoryDone = false;

    // 北塔双结局统一时序
    private towerSeqElapsed = 0;
    private towerKnockFlash = 0;
    private towerActive = false;

    // 博物馆转灯与跨时空回柜计时
    private museumLampT = 0;
    private museumReturnT = 0;

    reset(p?: Play): void {
        this.lastRoomKey = p !== undefined ? p.room.key : "";
        this.lastPhase = p !== undefined ? p.phase : "";
        this.gateBehindImpulse = 0;
        this.gateFiredCounts = {};
        this.reunionHold = 0;
        this.outsideMemoryTimer = -1;
        this.outsideMemoryDone = false;
        this.towerSeqElapsed = 0;
        this.towerKnockFlash = 0;
        this.towerActive = false;
        this.museumLampT = 0;
        this.museumReturnT = 0;
    }

    update(
        p: Play,
        view: DualRouteSnapshot,
        ev: FrameEvents,
        worldDt: number,
        audio: AudioDirector,
    ): CinematicCamContext {
        if (p.room.key !== this.lastRoomKey) {
            this.reset(p);
        }

        const safeDt = p.paused ? 0 : Math.max(0, Math.min(0.05, worldDt));
        const key = p.room.key;

        // ── 1. 北城门数数与重逢时序 ──
        const inGateSeq = key === "city_night" && (
            p.phase === "gate-count"
            || p.phase === "gate-wait"
            || p.phase === "gate-hand"
            || p.phase === "gate-walk"
        );
        let gateMorph = 0;
        let behindSilent = false;
        const countNum = view.countNumber;
        if (inGateSeq) {
            const denom = Math.max(1, GATE_COUNT_END);
            gateMorph = p.phase === "gate-count" ? Math.max(0, Math.min(1, p.countTick / denom)) : 1.0;
            const isChildRoute = (view.storyRoute !== "undecided" ? view.storyRoute : p.storyRoute) !== "soldier";
            if (p.phase === "gate-count" && isChildRoute) {
                behindSilent = countNum >= 13;
                for (const beat of BEHIND_GATE_IMPULSE_COUNTS) {
                    if (countNum >= beat.count && !this.gateFiredCounts[beat.count]) {
                        this.gateFiredCounts[beat.count] = true;
                        this.gateBehindImpulse = Math.max(this.gateBehindImpulse, beat.amp);
                        const listenBoost = p.listeningDoor ? 1.25 : 0.90;
                        audio.playFoley("gate:behind_" + beat.count, beat.sfx, 0.72 * listenBoost, 0.0, 0.15);
                    }
                }
            } else {
                behindSilent = false;
            }
            if (p.phase === "gate-hand" || p.phase === "gate-walk") {
                if (view.storyRoute === "soldier") {
                    this.reunionHold = Math.min(1, this.reunionHold + safeDt * 0.9);
                }
            } else {
                this.reunionHold = view.gateReunion.holdProgress;
            }
        } else {
            this.gateFiredCounts = {};
            this.reunionHold = 0;
        }
        this.gateBehindImpulse = Math.max(0, this.gateBehindImpulse - safeDt * 1.9);

        // ── 2. 城外红布回忆计时 ──
        let clothMemT = 0;
        if (key === "outside") {
            const beatTriggered = ev.storyBeats.some((b) => b.beat === "red_cart_memory");
            if (!this.outsideMemoryDone && beatTriggered) {
                this.outsideMemoryDone = true;
                this.outsideMemoryTimer = 0;
            }
            if (this.outsideMemoryTimer >= 0) {
                this.outsideMemoryTimer += safeDt;
                clothMemT = Math.max(0, Math.min(1, this.outsideMemoryTimer / 2.2));
                if (this.outsideMemoryTimer >= 2.2) {
                    this.outsideMemoryTimer = -1;
                    clothMemT = 0;
                }
            }
        }

        // ── 3. 北塔双线统一 3D 演出时序 ──
        const towerRoute: "child" | "soldier" = (view.storyRoute === "soldier" || !p.childMode) ? "soldier" : "child";
        if (key === "tower") {
            if (ev.knockPulse) {
                this.towerKnockFlash = 1.0;
            }
            this.towerKnockFlash = Math.max(0, this.towerKnockFlash - safeDt * 3.8);
            if (p.phase === "tower-given" || p.phase === "tower-end") {
                if (!this.towerActive) {
                    this.towerActive = true;
                    this.towerSeqElapsed = Math.max(this.towerSeqElapsed, TOWER_ENDING_TIMINGS.indoorCutSec);
                }
                this.towerSeqElapsed += safeDt;
            } else if (p.phase === "tower-knock" || p.phase === "tower-enter" || p.phase === "tower-desk") {
                this.towerActive = true;
                if (p.phase === "tower-knock" && this.lastPhase !== "tower-knock") {
                    this.towerSeqElapsed = 0;
                }
                this.towerSeqElapsed = Math.min(TOWER_ENDING_TIMINGS.indoorCutSec, this.towerSeqElapsed + safeDt);
            } else {
                this.towerActive = false;
                this.towerSeqElapsed = 0;
            }
        }

        // ── 4. 3D 现代海防纪念馆转灯与回柜计时 ──
        const inMuseum = key === "museum";
        if (inMuseum) {
            if (p.phase === "museum-lamp" || p.phase === "museum-return" || p.phase === "museum-done") {
                this.museumLampT = Math.min(1, this.museumLampT + safeDt / 3.4);
            }
            if (p.phase === "museum-return" || p.phase === "museum-done") {
                this.museumReturnT = Math.min(1, this.museumReturnT + safeDt / 2.6);
            }
        }

        this.lastPhase = p.phase;
        return {
            tower: {
                active: this.towerActive,
                seqElapsed: this.towerSeqElapsed,
                doorOpenFrac: 0,
                knockFlash: this.towerKnockFlash,
                route: towerRoute,
            },
            gate: {
                active: inGateSeq,
                morph: gateMorph,
                effectiveMorph: gateMorph,
                countTick: p.countTick,
                reunionProgress: this.reunionHold,
                behindGateImpulse: this.gateBehindImpulse,
                behindGateSilent: behindSilent,
                listeningDoor: p.listeningDoor === true,
            },
            outside: {
                clothMemoryT: clothMemT,
                latchOpenT: 0,
            },
            museum: {
                active: inMuseum,
                lampTurnT: this.museumLampT,
                returnT: this.museumReturnT,
            },
        };
    }
}
