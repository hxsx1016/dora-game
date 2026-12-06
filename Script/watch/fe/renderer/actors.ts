/** 角色像素帧随玩法姿态切换，脚底与当前相机共用世界坐标（V3 HFSM + 上下半身瞄准解耦 + Verlet 飘带 + 滑铲残影）。 */

import { Color, DrawNode, Rect, Vec2 } from "Dora";
import { Actor, Enemy, GATE_ROUTE_PERCENT, Play, Trace } from "Script/watch/play";
import { FEAR_MAX } from "Script/watch/escort";
import { STEP } from "Script/watch/clock";
import { ACTOR_DEPTH_HALF, DEPTH_Y_SCALE, overlapsDepth } from "Script/watch/depth";
import { depthOrder } from "Script/watch/fe/occlusion";
import { PartyPose } from "Script/watch/fe/plugins";
import { CameraDirector } from "Script/watch/fe/camera";
import {
    AssetSlotHost,
    AssetSlotKey,
    CHILD_REF_H,
    DOG_REF_H,
    ENEMY_BRK_REF_H,
    ENEMY_GUN_REF_H,
    ENEMY_LDR_REF_H,
    ENEMY_SHD_REF_H,
    SCAV_REF_H,
    SOLDIER_REF_H,
} from "Script/watch/fe/assets";
import { ActorAnimController, FootstepCue } from "Script/watch/fe/renderer/anim_controller";
import { ClothRibbonSystem } from "Script/watch/fe/renderer/cloth_ribbon";
import { PALETTE, drawDiamond, fillRadialGlow, toColor } from "Script/watch/fe/theme";

/** 视觉渲染站立基准高度（世界单位，与 play.ts SOLDIER_H/CHILD_H 对齐，与蹲伏碰撞箱高度解耦） */
const SOLDIER_STAND_H = 88;
const CHILD_STAND_H = 56;

interface SlideDust {
    depth: number;
    x: number;
    y: number;
    facing: number;
    life: number;
}

interface Stride {
    actor: Actor;
    x: number;
    depth: number;
    speed: number;
    cycle: number;
    sampledCycle: number;
    sinceSample: number;
    effort: number;
}

function strideAt(actor: Actor): Stride {
    return { actor, x: actor.x, depth: actor.depth, speed: 0, cycle: 0, sampledCycle: 0, sinceSample: 0, effort: 0 };
}

const RUN_START_T = 0.095;
const RUN_STOP_T = 0.125;

function advanceStride(stride: Stride, steps: number, dt: number): void {
    const a = stride.actor;
    let distance = 0;
    if (steps > 0) {
        const dx = a.x - stride.x;
        const depth = a.depth - stride.depth;
        distance = Math.sqrt(dx * dx + depth * depth);
        const speed = distance / (steps * STEP);
        stride.speed = speed <= 420 ? speed : 0;
        stride.x = a.x;
        stride.depth = a.depth;
        stride.sinceSample = 0;
    } else {
        stride.sinceSample = Math.min(STEP, stride.sinceSample + dt);
    }
    if (!a.alive || !a.onGround || a.crouch || a.covered || a.rollT > 0) {
        stride.effort = 0;
        return;
    }
    if (stride.speed > 8) {
        stride.effort = Math.min(1, stride.effort + dt / RUN_START_T);
        const strideLength = a.h * (a.w <= 28 ? 1.40 : 1.32);
        stride.sampledCycle = (stride.sampledCycle + distance / strideLength) % 1;
        // Only the displayed pose extrapolates between ticks. The next sample uses measured travel.
        stride.cycle = (stride.sampledCycle + stride.speed * stride.sinceSample / strideLength) % 1;
    } else {
        stride.effort = Math.max(0, stride.effort - dt / RUN_STOP_T);
    }
}

const DUST_LIFE = 0.24;

const ZS_IDLE_CLIPS = [
    "assets/art/actors_zhoushu_anim.clip|zs_idle_0",
    "assets/art/actors_zhoushu_anim.clip|zs_idle_1",
    "assets/art/actors_zhoushu_anim.clip|zs_idle_2",
    "assets/art/actors_zhoushu_anim.clip|zs_idle_3",
];
const ZS_JUMP_CLIPS = [
    "assets/art/actors_zhoushu_anim.clip|zs_jump_0",
    "assets/art/actors_zhoushu_anim.clip|zs_jump_1",
    "assets/art/actors_zhoushu_anim.clip|zs_jump_2",
    "assets/art/actors_zhoushu_anim.clip|zs_jump_3",
];
const ZS_LAND_RUN_CLIP = "assets/art/actors_zhoushu_anim.clip|zs_land_run";
const ZS_TURN_CLIPS = [
    "assets/art/actors_zhoushu_anim.clip|zs_turn_0",
    "assets/art/actors_zhoushu_anim.clip|zs_turn_1",
];
const ZS_FIRE_CLIPS = [
    "assets/art/actors_zhoushu_anim.clip|zs_fire_0",
    "assets/art/actors_zhoushu_anim.clip|zs_fire_1",
    "assets/art/actors_zhoushu_anim.clip|zs_fire_2",
    "assets/art/actors_zhoushu_anim.clip|zs_fire_3",
];
const ZS_AIM_STAND_BODY = "assets/art/actors_zhoushu_anim.clip|zs_aim_stand_body";
const ZS_AIM_LOWER_CLIPS = [
    "assets/art/actors_zhoushu_anim.clip|zs_aim_lower_0",
    "assets/art/actors_zhoushu_anim.clip|zs_aim_lower_1",
    "assets/art/actors_zhoushu_anim.clip|zs_aim_lower_2",
    "assets/art/actors_zhoushu_anim.clip|zs_aim_lower_3",
    "assets/art/actors_zhoushu_anim.clip|zs_aim_lower_4",
    "assets/art/actors_zhoushu_anim.clip|zs_aim_lower_5",
    "assets/art/actors_zhoushu_anim.clip|zs_aim_lower_6",
    "assets/art/actors_zhoushu_anim.clip|zs_aim_lower_7",
];
const ZS_AIM_ARMS_MUSKET = "assets/art/actors_zhoushu_anim.clip|zs_aim_arms_musket";
const ZS_AIM_ARMS_LANTERN = "assets/art/actors_zhoushu_anim.clip|zs_aim_arms_lantern";
const ZS_AIM_ARMS_ECHO = "assets/art/actors_zhoushu_anim.clip|zs_aim_arms_echo";

const ZS_COVER_CLIPS = [
    "assets/art/actors_zhoushu_anim.clip|zs_cover_0",
    "assets/art/actors_zhoushu_anim.clip|zs_cover_1",
];
const ZS_HIT_CLIPS = [
    "assets/art/actors_zhoushu_anim.clip|zs_hit_0",
    "assets/art/actors_zhoushu_anim.clip|zs_hit_1",
];
const ZS_PUSH_CLIPS = [
    "assets/art/actors_zhoushu_anim.clip|zs_push_0",
    "assets/art/actors_zhoushu_anim.clip|zs_push_1",
    "assets/art/actors_zhoushu_anim.clip|zs_push_2",
    "assets/art/actors_zhoushu_anim.clip|zs_push_3",
];

const XM_IDLE_CLIPS = [
    "assets/art/actors_xiaoman_anim.clip|xm_idle_0",
    "assets/art/actors_xiaoman_anim.clip|xm_idle_1",
    "assets/art/actors_xiaoman_anim.clip|xm_idle_2",
    "assets/art/actors_xiaoman_anim.clip|xm_idle_3",
];
const XM_JUMP_CLIPS = [
    "assets/art/actors_xiaoman_anim.clip|xm_jump_0",
    "assets/art/actors_xiaoman_anim.clip|xm_jump_1",
    "assets/art/actors_xiaoman_anim.clip|xm_jump_2",
    "assets/art/actors_xiaoman_anim.clip|xm_jump_3",
];
const XM_LAND_RUN_CLIP = "assets/art/actors_xiaoman_anim.clip|xm_land_run";
const XM_TURN_CLIP = "assets/art/actors_xiaoman_anim.clip|xm_turn_0";
const XM_CRAWL_CLIPS = [
    "assets/art/actors_xiaoman_anim.clip|xm_crawl_0",
    "assets/art/actors_xiaoman_anim.clip|xm_crawl_1",
    "assets/art/actors_xiaoman_anim.clip|xm_crawl_2",
    "assets/art/actors_xiaoman_anim.clip|xm_crawl_3",
    "assets/art/actors_xiaoman_anim.clip|xm_crawl_4",
    "assets/art/actors_xiaoman_anim.clip|xm_crawl_5",
];
const XM_PULL_MID_CLIP = "assets/art/actors_xiaoman_anim.clip|xm_pull_mid";
const XM_THROW_REL_CLIP = "assets/art/actors_xiaoman_anim.clip|xm_throw_rel";
const XM_FEAR_B_CLIP = "assets/art/actors_xiaoman_anim.clip|xm_fear_b";
const XM_PEEK_B_CLIP = "assets/art/actors_xiaoman_anim.clip|xm_peek_b";

const EN_GUN_IDLE_CLIP = "assets/art/actors_enemies_anim.clip|en_gun_idle_0";
const EN_GUN_WALK_CLIPS = [
    "assets/art/actors_enemies_anim.clip|en_gun_walk_0",
    "assets/art/actors_enemies_anim.clip|en_gun_walk_1",
    "assets/art/actors_enemies_anim.clip|en_gun_walk_2",
    "assets/art/actors_enemies_anim.clip|en_gun_walk_3",
];
const EN_GUN_AIM_CLIP = "assets/art/actors_enemies_anim.clip|en_gun_aim";
const EN_GUN_FIRE_CLIP = "assets/art/actors_enemies_anim.clip|en_gun_fire";
const EN_GUN_HIT_CLIP = "assets/art/actors_enemies_anim.clip|en_gun_hit";
const EN_GUN_FALL_CLIPS = [
    "assets/art/actors_enemies_anim.clip|en_gun_fall_0",
    "assets/art/actors_enemies_anim.clip|en_gun_fall_1",
];
const EN_GUN_DOWN_CLIP = "assets/art/actors_enemies_anim.clip|en_gun_down";

const EN_SHD_IDLE_CLIP = "assets/art/actors_enemies_anim.clip|en_shd_idle";
const EN_SHD_WALK_CLIPS = [
    "assets/art/actors_enemies_anim.clip|en_shd_walk_0",
    "assets/art/actors_enemies_anim.clip|en_shd_walk_1",
    "assets/art/actors_enemies_anim.clip|en_shd_walk_2",
    "assets/art/actors_enemies_anim.clip|en_shd_walk_3",
];
const EN_SHD_BASH_ANTIC_CLIP = "assets/art/actors_enemies_anim.clip|en_shd_bash_antic";
const EN_SHD_BASH_CLIP = "assets/art/actors_enemies_anim.clip|en_shd_bash";
const EN_SHD_HIT_CLIP = "assets/art/actors_enemies_anim.clip|en_shd_hit";
const EN_SHD_FALL_CLIPS = [
    "assets/art/actors_enemies_anim.clip|en_shd_fall_0",
    "assets/art/actors_enemies_anim.clip|en_shd_fall_1",
];

const EN_BRK_WALK_CLIPS = [
    "assets/art/actors_enemies_anim.clip|en_brk_walk_0",
    "assets/art/actors_enemies_anim.clip|en_brk_walk_1",
    "assets/art/actors_enemies_anim.clip|en_brk_walk_2",
    "assets/art/actors_enemies_anim.clip|en_brk_walk_3",
];
const EN_BRK_WINDUP_CLIP = "assets/art/actors_enemies_anim.clip|en_brk_windup";
const EN_BRK_WINDUP_PEAK_CLIP = "assets/art/actors_enemies_anim.clip|en_brk_windup_peak";
const EN_BRK_CLEAVE_CLIP = "assets/art/actors_enemies_anim.clip|en_brk_cleave";
const EN_BRK_RECOVER_CLIP = "assets/art/actors_enemies_anim.clip|en_brk_recover";
const EN_BRK_HIT_CLIP = "assets/art/actors_enemies_anim.clip|en_brk_hit";
const EN_BRK_FALL_CLIPS = [
    "assets/art/actors_enemies_anim.clip|en_brk_fall_0",
    "assets/art/actors_enemies_anim.clip|en_brk_fall_1",
];

const EN_LDR_IDLE_CLIP = "assets/art/actors_enemies_anim.clip|en_ldr_idle";
const EN_LDR_WALK_CLIPS = [
    "assets/art/actors_enemies_anim.clip|en_ldr_walk_0",
    "assets/art/actors_enemies_anim.clip|en_ldr_walk_1",
    "assets/art/actors_enemies_anim.clip|en_ldr_walk_2",
    "assets/art/actors_enemies_anim.clip|en_ldr_walk_3",
];
const EN_LDR_AIM_CLIP = "assets/art/actors_enemies_anim.clip|en_ldr_aim";
const EN_LDR_FIRE_CLIP = "assets/art/actors_enemies_anim.clip|en_ldr_fire";
const EN_LDR_HIT_CLIP = "assets/art/actors_enemies_anim.clip|en_ldr_hit";
const EN_LDR_FALL_CLIPS = [
    "assets/art/actors_enemies_anim.clip|en_ldr_fall_0",
    "assets/art/actors_enemies_anim.clip|en_ldr_fall_1",
];

const SCAV_WALK_CLIPS = [
    "assets/art/actors_enemies_anim.clip|scav_walk_0",
    "assets/art/actors_enemies_anim.clip|scav_walk_1",
    "assets/art/actors_enemies_anim.clip|scav_walk_2",
    "assets/art/actors_enemies_anim.clip|scav_walk_3",
];
const SCAV_TURN_CLIP = "assets/art/actors_enemies_anim.clip|scav_turn";
const SCAV_RUN_CLIPS = [
    "assets/art/actors_enemies_anim.clip|scav_run_0",
    "assets/art/actors_enemies_anim.clip|scav_run_1",
    "assets/art/actors_enemies_anim.clip|scav_run_2",
    "assets/art/actors_enemies_anim.clip|scav_run_3",
];

const DOG_WALK_CLIPS = [
    "assets/art/actors_enemies_anim.clip|dog_walk_0",
    "assets/art/actors_enemies_anim.clip|dog_walk_1",
    "assets/art/actors_enemies_anim.clip|dog_walk_2",
    "assets/art/actors_enemies_anim.clip|dog_walk_3",
];
const DOG_ALERT_CLIP = "assets/art/actors_enemies_anim.clip|dog_alert";
const DOG_RUN_CLIPS = [
    "assets/art/actors_enemies_anim.clip|dog_run_0",
    "assets/art/actors_enemies_anim.clip|dog_run_1",
    "assets/art/actors_enemies_anim.clip|dog_run_2",
    "assets/art/actors_enemies_anim.clip|dog_run_3",
    "assets/art/actors_enemies_anim.clip|dog_run_4",
    "assets/art/actors_enemies_anim.clip|dog_run_5",
];

const SLIDE_DUST_CLIPS = [
    "assets/art/vfx_ming_fx.clip|dust_0",
    "assets/art/vfx_ming_fx.clip|dust_1",
];

const IDLE_PING_PONG = [-1, 0, 1, 2, 3, 2, 1, 0];

export class ActorsRenderer {
    private slideDust: SlideDust[] = [];
    private dustCooldown = 0;
    private slideDuration = 0;
    private slideRemainder = 0;
    private strideTick = 0;
    private playerStride: Stride | undefined;
    private partnerStride: Stride | undefined;
    private anim = new ActorAnimController();
    private ribbons = new ClothRibbonSystem();
    private animTime = 0;
    private lastRibbonDt = 0;
    private previousAxle = 0;
    private cartMoving = false;
    private previousBottle = false;
    private previousTrace: Trace | undefined;
    private hitStartTick = 0;
    private hitUntil = -1;
    private throwStartTick = 0;
    private throwUntil = -1;
    private shotStartTick = 0;
    private shotUntil = -1;

    /** 实时同步的鸟铳真实枪口世界坐标（供 VfxSystem 精确锚定枪口爆焰与硝烟） */
    muzzleWorldX = 0;
    muzzleWorldY = 0;
    muzzleValid = false;

    drainFootsteps(): FootstepCue[] {
        return this.anim.drainFootsteps();
    }

    // VFX 收到事件时先保留弹道起点。本帧若画出了分离枪臂，再用实际枪尖覆盖。
    private shotOrigin: { x: number; y: number } | undefined;
    previewShotMuzzle(p: Play, trace: Trace | undefined): { x: number; y: number } | undefined {
        this.shotOrigin = !p.childMode && trace !== undefined ? { x: trace.x0, y: trace.y0 } : undefined;
        return this.shotOrigin;
    }

    reset(p: Play): void {
        this.slideDust = [];
        this.dustCooldown = 0;
        this.slideDuration = 0;
        this.slideRemainder = 0;
        this.strideTick = p.ticks;
        this.playerStride = strideAt(p.player);
        this.partnerStride = strideAt(p.partner);
        this.anim.reset(p);
        this.ribbons.reset();
        this.shotOrigin = undefined;
        this.animTime = 0;
        this.lastRibbonDt = 0;
        this.previousAxle = p.cartAxle;
        this.cartMoving = false;
        this.previousBottle = p.hasBottle;
        this.previousTrace = p.trace;
        this.hitStartTick = 0;
        this.hitUntil = -1;
        this.throwStartTick = 0;
        this.throwUntil = -1;
        this.shotStartTick = 0;
        this.shotUntil = -1;
        this.muzzleValid = false;
    }

    /** 按已经走过的距离更新步态，镜头和重新渲染均不改变跑步节奏。 */
    update(dt: number, p: Play, cam: CameraDirector, playerHit: boolean): void {
        this.lastRibbonDt = dt;
        this.animTime += dt;
        this.ribbons.advanceClock(dt);

        if (playerHit) {
            this.hitStartTick = p.ticks;
            this.hitUntil = p.ticks + 16;
            this.anim.player.triggerHit(p.player.facing);
            this.ribbons.impulseSoldier(-p.player.facing * 220, 140);
        }
        if (this.previousBottle && !p.hasBottle && p.bottleFly !== undefined) {
            this.throwStartTick = p.ticks;
            this.throwUntil = p.ticks + 16;
            this.ribbons.impulseChild(-p.player.facing * 120, 80);
        }
        if (p.trace !== undefined && p.trace !== this.previousTrace) {
            this.shotStartTick = p.ticks;
            this.shotUntil = p.ticks + 18;
            const tdx = p.trace.x1 - p.trace.x0;
            const tdy = p.trace.y1 - p.trace.y0;
            const shotDir = tdx < 0 ? -1 : 1;
            const aimDeg = Math.atan2(tdy, Math.max(1, Math.abs(tdx))) * (180 / Math.PI);
            this.anim.player.triggerShot(aimDeg, shotDir);
            this.ribbons.impulseSoldier(-shotDir * 165, 65);
        }
        // 战斗戒备窗口内平滑跟踪实时准星俯仰角（支持键鼠与手柄指向）
        if (!p.childMode && this.anim.player.aimHoldTimer > 0 && dt > 0) {
            const aimW = cam.screenToWorld(p.aimX, p.aimY);
            const shX = p.player.x;
            const shY = p.player.y + p.player.depth * DEPTH_Y_SCALE + p.player.h * 0.72;
            const adx = aimW.x - shX;
            const ady = aimW.y - shY;
            if (Math.abs(adx) > 4 || Math.abs(ady) > 4) {
                const af = adx < 0 ? -1 : 1;
                const deg = Math.atan2(ady, Math.max(8, Math.abs(adx))) * (180 / Math.PI);
                this.anim.player.trackAimAngle(deg, af, dt);
            }
        }

        this.cartMoving = Math.abs(p.cartAxle - this.previousAxle) > 0.01;
        this.previousAxle = p.cartAxle;
        this.previousBottle = p.hasBottle;
        this.previousTrace = p.trace;
        if (this.playerStride?.actor !== p.player) {
            this.playerStride = strideAt(p.player);
        }
        if (this.partnerStride?.actor !== p.partner) {
            this.partnerStride = strideAt(p.partner);
        }
        const steps = Math.max(0, p.ticks - this.strideTick);
        advanceStride(this.playerStride, steps, dt);
        advanceStride(this.partnerStride, steps, dt);
        this.strideTick = p.ticks;
        this.updateSlide(dt, steps, p, this.playerStride.speed);

        const wasGrounded = this.anim.player.wasOnGround;
        this.anim.player.update(
            dt,
            p.player,
            this.playerStride.cycle,
            this.playerStride.speed,
            this.playerStride.effort,
            p.player.covered || p.coverHug,
            this.anim.footstepCues,
        );
        if (wasGrounded && !this.anim.player.wasOnGround && p.player.vy > 40) {
            if (p.childMode) this.ribbons.impulseChild(-p.player.facing * 70, -140);
            else this.ribbons.impulseSoldier(-p.player.facing * 80, -150);
        } else if (!wasGrounded && this.anim.player.wasOnGround) {
            if (p.childMode) this.ribbons.impulseChild(-p.player.facing * 90, 120);
            else this.ribbons.impulseSoldier(-p.player.facing * 110, 135);
        }

        this.anim.partner.update(
            dt,
            p.partner,
            this.partnerStride.cycle,
            this.partnerStride.speed,
            this.partnerStride.effort,
            p.partner.covered,
            this.anim.footstepCues,
        );
        this.anim.updateEnemiesAndNpcs(dt, steps, p);
    }

    private slidePhase(a: Actor): number {
        const remaining = Math.max(0, a.rollT - this.slideRemainder);
        return this.slideDuration > 0 ? 1 - remaining / this.slideDuration : 0;
    }

    private updateSlide(dt: number, steps: number, p: Play, speed: number): void {
        const a = p.player;
        const slidingActive = !p.childMode && a.rollT > 0;
        let progress = 0;
        if (slidingActive) {
            this.slideRemainder = this.slideDuration === 0
                ? 0 : Math.max(0, Math.min(STEP, this.slideRemainder + dt - steps * STEP));
            this.slideDuration = Math.max(this.slideDuration, a.rollT);
            progress = this.slidePhase(a);
            this.dustCooldown -= dt;
            if (a.onGround && speed > 8 && progress >= 0.14 && progress < 0.78 && this.dustCooldown <= 0) {
                this.slideDust.push({
                    x: a.x + a.facing * a.h * 0.34,
                    y: a.y,
                    depth: a.depth,
                    facing: a.facing,
                    life: DUST_LIFE,
                });
                this.dustCooldown = 0.036;
            }
        } else {
            this.slideDuration = 0;
            this.slideRemainder = 0;
            this.dustCooldown = 0;
        }
        this.anim.updateSlideGhosts(dt, a, slidingActive, progress);
        let write = 0;
        for (const dust of this.slideDust) {
            dust.life -= dt;
            if (dust.life > 0) {
                this.slideDust[write] = dust;
                write += 1;
            }
        }
        this.slideDust.length = write;
    }

    drawAll(
        fgDraw: DrawNode.Type,
        fgGlow: DrawNode.Type,
        assets: AssetSlotHost,
        p: Play,
        cam: CameraDirector,
        pose?: PartyPose,
    ): void {
        if (p.paused) this.lastRibbonDt = 0;
        this.muzzleValid = false;
        this.drawSlideDust(fgGlow, assets, p, cam);
        this.drawSlideAfterimages(fgGlow, assets, p, cam);

        let i = 0;
        for (i = 0; i < p.enemies.length; i++) {
            this.drawEnemy(fgDraw, fgGlow, assets, p.enemies[i], i, p, cam);
        }

        if ((p.room.key === "village" || p.room.key === "tutorial") && p.room.scavenger !== undefined) {
            this.drawScavenger(fgDraw, fgGlow, assets, p, cam);
        }

        if (p.room.key === "forest" && p.room.story !== undefined && p.room.story.dog !== undefined) {
            this.drawDog(fgDraw, fgGlow, assets, p, cam);
        }

        if (p.partner.alive && !pose?.partner) {
            const partnerIsChild = p.partner.w <= 28;
            if (partnerIsChild) {
                this.drawXiaoman(fgDraw, fgGlow, assets, p.partner, p, cam, false);
            } else {
                this.drawZhouShu(fgDraw, fgGlow, assets, p.partner, p, cam, false);
            }
        }

        if (p.player.alive) {
            if (p.childMode) {
                this.drawXiaoman(fgDraw, fgGlow, assets, p.player, p, cam, true);
            } else {
                this.drawZhouShu(fgDraw, fgGlow, assets, p.player, p, cam, true, pose?.player);
            }
        }
        this.lastRibbonDt = 0;
        this.shotOrigin = undefined;
    }

    /** 滑铲暗靛叠影残影 + 极克制速度线与脚跟擦地微火花 */
    private drawSlideAfterimages(fgGlow: DrawNode.Type, assets: AssetSlotHost, p: Play, cam: CameraDirector): void {
        const ghosts = this.anim.slideGhosts;
        if (ghosts.length === 0) {
            return;
        }
        const depthEnabled = p.room.depth !== undefined;
        const a = p.player;
        for (let i = 0; i < ghosts.length; i++) {
            const g = ghosts[i];
            const k = g.life / g.maxLife;
            const dScale = cam.depthScale(g.depth, depthEnabled);
            const gx = cam.sx(g.x);
            const gy = cam.sy(g.y, g.depth);
            const W = cam.len(a.w) * dScale;
            const H = cam.len(SOLDIER_STAND_H) * dScale;
            const layer = depthEnabled ? depthOrder(g.depth, 3) : 3;
            assets.tryPlaceSlide("actor_soldier_ghost_" + i, gx, gy, W, H, g.progress, {
                facing: g.facing,
                layer,
                color: Color(138, 174, 212, 255),
                opacity: k * 0.36,
            });
            // 脚跟贴地极克制擦地微火花与速度短线
            if (k > 0.45) {
                const sx = gx - g.facing * cam.len(10) * dScale;
                const sy = gy + cam.len(5 + (i % 2) * 8) * dScale;
                fgGlow.drawSegment(
                    Vec2(sx, sy),
                    Vec2(sx - g.facing * cam.len(22 * k) * dScale, sy + cam.len(1.5)),
                    1.2,
                    Color(186, 206, 224, Math.round(92 * k)),
                );
            }
        }
    }

    private drawSlideDust(draw: DrawNode.Type, assets: AssetSlotHost, p: Play, cam: CameraDirector): void {
        const depthEnabled = p.room.depth !== undefined;
        for (let i = 0; i < this.slideDust.length; i++) {
            const dust = this.slideDust[i];
            const alpha = dust.life / DUST_LIFE;
            const spread = 1 - alpha;
            const dScale = cam.depthScale(dust.depth, depthEnabled);
            const x = cam.sx(dust.x - dust.facing * spread * 17);
            const y = cam.sy(dust.y + 1.5 + spread * 2, dust.depth);
            const dustSz = cam.len(14 + spread * 16) * dScale;
            const clip = SLIDE_DUST_CLIPS[spread < 0.45 ? 0 : 1];
            if (!assets.tryPlacePath(clip, "slide_dust_" + i, x, y, dustSz * 1.25, dustSz, {
                anchorX: 0.5,
                anchorY: 0,
                preserveAspect: true,
                facing: dust.facing,
                opacity: alpha * 0.85,
                layer: depthEnabled ? depthOrder(dust.depth, 5) : 6,
            })) {
                draw.drawEllipse(Vec2(x, y), cam.len(5 + spread * 7), cam.len(1.5 + spread * 2),
                    Color(166, 147, 124, 170 * alpha));
            }
            if (spread < 0.45) {
                // 脚跟摩擦微金火星
                draw.drawDot(
                    Vec2(x - dust.facing * cam.len(4 * spread), y + cam.len(2 + spread * 5)),
                    1.3,
                    Color(238, 186, 112, Math.round(148 * alpha)),
                );
            }
        }
    }

    /** 计算角色脚下最近的支撑面高度，滞空阴影落在脚下平台而非穿底掉回 y=0。 */
    supportGroundY(p: Play, a: Actor): number {
        const half = a.w * 0.5;
        let g = 0;
        let i = 0;
        for (i = 0; i < p.room.floors.length; i++) {
            const f = p.room.floors[i];
            if (a.x + half > f.x0 && a.x - half < f.x1 && f.y <= a.y + 0.5 && f.y > g
                && overlapsDepth(a.depth, f.depth, ACTOR_DEPTH_HALF)) {
                g = f.y;
            }
        }
        for (i = 0; i < p.boxes.length; i++) {
            const b = p.boxes[i];
            if (b.broken === true || b.hidden === true || b.soft === true) {
                continue;
            }
            if (a.x + half > b.x0 && a.x - half < b.x1 && b.y1 <= a.y + 0.5 && b.y1 > g &&
                overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF)) {
                g = b.y1;
            }
        }
        return g;
    }

    private drawGroundedShadow(
        overlayDraw: DrawNode.Type,
        assets: AssetSlotHost,
        shadowKey: string,
        cx: number,
        by: number,
        shadowY: number,
        wPx: number,
        airHeightWorld: number,
        actorLayer: number,
        depthScale: number,
        isControlled: boolean,
    ): void {
        const airborne = airHeightWorld > 1.5;
        const heightShrink = airborne ? Math.max(0.54, 1 / (1 + airHeightWorld / 82)) : 1.0;
        const shW = Math.max(16, wPx * 1.48 * heightShrink);
        const shH = Math.max(6, wPx * 0.42 * heightShrink);
        assets.tryPlace(airborne ? "dp_shadow_air" : "dp_shadow_contact", shadowKey, cx, shadowY + 1, shW, shH, {
            layer: actorLayer - 1,
            opacity: airborne ? 0.88 : (isControlled ? 0.92 : 0.82),
        });
        if (airborne) {
            const tickTop = Math.min(by - 2, shadowY + Math.max(6, (by - shadowY) * 0.35));
            if (tickTop > shadowY + 3) {
                overlayDraw.drawSegment(Vec2(cx, shadowY + 2), Vec2(cx, tickTop), 1.1, Color(148, 178, 202, 118));
            }
        } else if (isControlled) {
            const rx = shW * 0.38;
            const ry = Math.max(2.2, shH * 0.32);
            const ring: Vec2.Type[] = [];
            for (let i = 0; i < 12; i++) {
                const ang = (i / 12) * Math.PI * 2;
                ring.push(Vec2(cx + Math.cos(ang) * rx, shadowY + 1 + Math.sin(ang) * ry));
            }
            overlayDraw.drawPolygon(ring, Color(0, 0, 0, 0), 0.9, Color(146, 178, 200, Math.round(74 * depthScale)));
        }
    }

    /** 周戍（14 关节运动图集 + 上下半身瞄准解耦 + 走A后退步态 + 实时 Verlet 铁盔红缨与抹额飘带）。 */
    private drawZhouShu(
        fgDraw: DrawNode.Type,
        fgGlow: DrawNode.Type,
        assets: AssetSlotHost,
        a: Actor,
        p: Play,
        cam: CameraDirector,
        isControlled: boolean,
        bodyPlaced: boolean = false,
    ): void {
        const cx = cam.sx(a.x);
        const by = cam.sy(a.y, a.depth);
        const depthEnabled = p.room.depth !== undefined;
        const groundY = !a.onGround ? this.supportGroundY(p, a) : a.y;
        const shadowY = !a.onGround ? cam.sy(groundY, a.depth) : by;
        const airH = Math.max(0, a.y - groundY);
        const dScale = cam.depthScale(a.depth, depthEnabled);
        const H = cam.len(SOLDIER_STAND_H) * dScale;
        const W = cam.len(a.w) * dScale;
        const f = a.facing;
        const speed = Math.max(Math.abs(a.vx), Math.abs(a.depthSpeed));
        const motion = isControlled ? this.anim.player : this.anim.partner;
        const juice = motion.sampleJuice(cam.ppu);
        const drawX = cx + juice.offsetX * dScale;
        const actorLayer = depthEnabled ? depthOrder(a.depth, 4) : 4;
        const dShade = cam.depthShade(a.depth, depthEnabled);
        const shadeMul = depthEnabled && a.depth > 6 ? Math.min(1, dShade + 0.06) : 1;
        const tone = Math.round(255 * shadeMul);
        const depthTint = depthEnabled && a.depth > 6 ? Color(tone, tone, Math.min(255, tone + 8), 255) : undefined;
        // 受击瞬间 2 帧高对比暖白闪影（死亡细胞/元气骑士级反馈）
        const hitTint = juice.hitFlash > 0.72
            ? Color(255, 246, 236, 255)
            : (juice.hitFlash > 0.12
                ? Color(255, Math.round(226 - 44 * juice.hitFlash), Math.round(206 - 52 * juice.hitFlash), 255)
                : depthTint);

        this.drawGroundedShadow(fgDraw, assets, "shadow_soldier", cx, by, shadowY, W, airH, actorLayer, dScale, isControlled);
        if (bodyPlaced) {
            // 背负/牵手合体时仍实时驱动铁盔红缨与抹额飘带！
            this.ribbons.updateAndDrawSoldier(
                fgDraw, cam, this.lastRibbonDt, a.x, a.y, a.h, a.depth, f, dScale, shadeMul,
                (a.covered || p.coverHug) ? 0.85 : 1.0,
            );
            return;
        }

        let slot: AssetSlotKey = "soldier_idle";
        let animClip = "";
        let frame = 0;
        let facing = f;
        let extraScaleY = 1;
        let crouchRibbonMul = 1.0;
        const step = Math.floor(this.animTime * 10);
        const gait = isControlled ? this.playerStride : this.partnerStride;

        const peacefulRoom = p.room.key === "museum" || p.room.key === "tower";
        const canAimDecouple = isControlled
            && !peacefulRoom
            && p.ticks >= this.hitUntil
            && a.rollT <= 0
            && !p.gripping
            && !(a.covered || p.coverHug)
            && p.escort.state !== "calming"
            && p.phase !== "prologue-give"
            && p.phase !== "gate-send"
            && a.onGround
            && (p.ticks < this.shotUntil || motion.aimHoldTimer > 0.02);

        if (canAimDecouple) {
            // 上下半身解耦战斗姿态：下半身 100% 跟随真实位移（含走A后退步态），上半身持铳随准星俯仰旋转！
            const aimFace = motion.aimFacing;
            const runningNow = (gait?.speed ?? 0) > 10;
            const rawCycle = gait !== undefined ? gait.cycle : 0;
            const effCycle = motion.backpedaling ? (1 - (rawCycle % 1)) : (rawCycle % 1);
            const lowerIdx = Math.floor(effCycle * 8) % 8;
            const bodyClip = runningNow ? ZS_AIM_LOWER_CLIPS[lowerIdx] : ZS_AIM_STAND_BODY;

            const bodyPlacedOk = assets.tryPlacePath(bodyClip, "actor_soldier", drawX, by, H, H, {
                anchorX: 0.5,
                anchorY: 0,
                preserveAspect: true,
                refHeight: SOLDIER_REF_H,
                facing: aimFace,
                angle: juice.angleOffset,
                scaleXMul: juice.scaleXMul,
                scaleYMul: juice.scaleYMul,
                color: hitTint,
                layer: actorLayer,
            });

            // 独立持铳双臂（自动区分明式鸟铳 / 引路灯铳 / 回声铳）
            const wep = p.equippedWeapon;
            const armsClip = wep === "lantern_gun"
                ? ZS_AIM_ARMS_LANTERN
                : (wep === "echo_gun" ? ZS_AIM_ARMS_ECHO : ZS_AIM_ARMS_MUSKET);
            const recoilK = motion.recoilSpring * motion.recoilSpring;
            const pitchDeg = Math.max(-45, Math.min(55, motion.aimAngleDeg + recoilK * 7.5));
            const pitchRad = pitchDeg * (Math.PI / 180);
            const kickWorld = recoilK * 5.2;

            // 肩部锚点（精确对齐 198px 周戍肩甲枢纽 y = 133/198 = 0.672）
            const bodyAngle = juice.angleOffset * (Math.PI / 180);
            const shoulderX = -aimFace * cam.len(1.2) * dScale * juice.scaleXMul;
            const shoulderY = H * 0.672 * juice.scaleYMul;
            const kick = cam.len(kickWorld) * dScale;
            const shScreenX = Math.round(drawX) + shoulderX * Math.cos(bodyAngle)
                + shoulderY * Math.sin(bodyAngle) - aimFace * Math.cos(pitchRad) * kick;
            const shScreenY = Math.round(by) + shoulderY * Math.cos(bodyAngle)
                - shoulderX * Math.sin(bodyAngle) - Math.sin(pitchRad) * kick;
            const armsTargetH = H * (76 / 198);
            const armsTargetW = armsTargetH * (172 / 76);
            // Dora 正角为顺时针，facing>0 抬枪需逆时针(-pitchDeg)，facing<0 镜像后抬枪需顺时针(+pitchDeg)
            const spriteAngle = aimFace > 0 ? -pitchDeg : pitchDeg;

            const armsPlaced = bodyPlacedOk && assets.tryPlacePath(armsClip, "actor_soldier_arms", shScreenX, shScreenY, armsTargetW, armsTargetH, {
                anchorX: 38 / 172,
                anchorY: 34 / 76,
                preserveAspect: true,
                facing: aimFace,
                angle: spriteAngle,
                scaleXMul: juice.scaleXMul,
                scaleYMul: juice.scaleYMul,
                color: hitTint,
                layer: actorLayer + 1,
            });

            if (bodyPlacedOk && armsPlaced) {
                // 172×76 枪臂帧的肩枢轴为 (38,42)，枪口末端中心为 (163,29)，图像 Y 向下。
                const barrelX = H * (125 / 198) * juice.scaleXMul;
                const barrelY = H * (13 / 198) * juice.scaleYMul;
                const tipX = Math.round(shScreenX) + aimFace * (Math.cos(pitchRad) * barrelX - Math.sin(pitchRad) * barrelY);
                const tipY = Math.round(shScreenY) + Math.sin(pitchRad) * barrelX + Math.cos(pitchRad) * barrelY;
                this.muzzleWorldX = a.x + (tipX - cx) / cam.ppu;
                this.muzzleWorldY = a.y + (tipY - by) / cam.ppu;
                this.muzzleValid = true;
                if (this.shotOrigin !== undefined) {
                    this.shotOrigin.x = this.muzzleWorldX;
                    this.shotOrigin.y = this.muzzleWorldY + a.depth * DEPTH_Y_SCALE;
                }
                this.ribbons.updateAndDrawSoldier(
                    fgDraw, cam, this.lastRibbonDt, a.x, a.y, a.h, a.depth, aimFace, dScale, shadeMul, 1.0,
                );
                if (juice.hitFlash > 0.35) {
                    fillRadialGlow(fgGlow, drawX, by + H * 0.56, H * 0.38, H * 0.44,
                        Color(255, 232, 208, Math.round(86 * juice.hitFlash)), Color(214, 72, 56, 0), 12);
                }
                return;
            }
        }

        if (isControlled && p.ticks < this.hitUntil) {
            slot = "soldier_hit";
            const elapsed = Math.max(0, p.ticks - this.hitStartTick);
            animClip = ZS_HIT_CLIPS[elapsed < 7 ? 0 : 1];
        } else if (a.rollT > 0) {
            slot = "soldier_slide";
            const progress = this.slidePhase(a);
            frame = progress < 0.16 ? 0 : (progress < 0.64 ? 1 : (progress < 0.82 ? 2 : 3));
            crouchRibbonMul = progress > 0.12 && progress < 0.82 ? 0.58 : 0.82;
        } else if (p.phase === "prologue-give") {
            slot = "soldier_offer";
            crouchRibbonMul = 0.74;
            facing = p.partner.x >= a.x ? 1 : -1;
        } else if (isControlled && p.gripping) {
            slot = "soldier_push";
            facing = p.room.cart.handleOffset < 0 ? 1 : -1;
            const pushIdx = this.cartMoving ? (Math.floor(motion.pushCycle * 4) % 4) : 0;
            animClip = ZS_PUSH_CLIPS[pushIdx];
            frame = this.cartMoving ? step : 0;
            crouchRibbonMul = 0.85;
        } else if (isControlled && p.escort.state === "calming") {
            slot = "soldier_knock";
            const calm = p.escort.calmTick;
            frame = (calm >= 12 && calm < 18) || (calm >= 36 && calm < 42) ? 1 : 0;
            crouchRibbonMul = 0.65;
        } else if (p.phase === "gate-send" && p.room.story?.gate !== undefined &&
            Math.abs(a.x - p.room.story.gate.doorX) <= 60 && speed <= 8) {
            slot = "soldier_hold";
        } else if (isControlled && p.ticks < this.shotUntil) {
            const running = speed > 8;
            slot = running ? "soldier_fire_move" : "soldier_fire";
            frame = running ? step : 0;
            facing = p.trace !== undefined && p.trace.x1 < p.trace.x0 ? -1 : 1;
            if (!running) {
                const elapsed = Math.max(0, p.ticks - this.shotStartTick);
                const fIdx = elapsed < 2 ? 0 : (elapsed < 5 ? 1 : (elapsed < 11 ? 2 : 3));
                animClip = ZS_FIRE_CLIPS[fIdx];
            }
        } else if (a.covered || (isControlled && p.coverHug)) {
            slot = "soldier_cover";
            animClip = ZS_COVER_CLIPS[Math.floor(motion.coverTime * 2.2) % 2];
            extraScaleY = 1 + Math.sin(motion.coverTime * 3.1) * 0.012;
            crouchRibbonMul = 0.73;
        } else if (!a.onGround) {
            const jIdx = a.vy > 80 ? 0 : (a.vy > -65 ? 1 : 2);
            animClip = ZS_JUMP_CLIPS[jIdx];
        } else if (motion.landTimer > 0.03) {
            animClip = motion.landMoving ? ZS_LAND_RUN_CLIP : ZS_JUMP_CLIPS[3];
            crouchRibbonMul = 0.88;
        } else if (motion.locoState === "brake") {
            animClip = motion.brakeTimer > 0.075 ? "assets/art/actors_zhoushu_anim.clip|zs_brake_0" : "assets/art/actors_zhoushu_anim.clip|zs_brake_1";
        } else if (motion.turnSkidTimer > 0.02 && (gait?.speed ?? 0) > 12) {
            animClip = ZS_TURN_CLIPS[motion.turnSkidTimer > 0.055 ? 0 : 1];
        } else if ((gait?.speed ?? 0) > 8) {
            slot = "soldier_run";
            frame = step;
        } else if (motion.idleTime >= 0.14 && (gait?.effort ?? 0) <= 0.001) {
            const beat = IDLE_PING_PONG[Math.floor((motion.idleTime - 0.14) * 3.2) % IDLE_PING_PONG.length];
            if (beat >= 0) {
                animClip = ZS_IDLE_CLIPS[beat];
            }
            extraScaleY = 1 + Math.sin(motion.idleTime * 2.4) * 0.008;
        }

        const slideProg = a.rollT > 0 ? this.slidePhase(a) : 0;
        const slideSquashX = a.rollT > 0 && slideProg < 0.20 ? 1.07 : 1.0;
        const slideSquashY = a.rollT > 0 && slideProg < 0.20 ? 0.93 : 1.0;

        // 城门守点/送别残血（<80% 锁定小满断后线）：微跛步态、前倾喘息与腿侧暗胭脂血迹，不改动操控手感
        const gateWounded = isControlled
            && p.room.key === "gate"
            && (p.phase === "gate-hold" || p.phase === "gate-send")
            && p.maxHp > 0
            && p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp;
        let limpY = 0;
        let limpAngle = 0;
        if (gateWounded && a.onGround && a.rollT <= 0) {
            const moving = (gait?.speed ?? 0) > 8;
            if (moving && gait !== undefined) {
                const phase = gait.cycle % 1;
                const dip = Math.max(0, Math.sin(phase * Math.PI * 2));
                limpY = -dip * cam.len(3.4) * dScale;
                limpAngle = facing * (2.6 + dip * 3.8);
            } else {
                const gasp = Math.sin(this.animTime * 5.2);
                limpAngle = facing * (3.2 + gasp * 1.1);
                extraScaleY *= 0.985 + gasp * 0.014;
            }
        }
        const drawY = by + limpY;

        const pose = {
            facing,
            frame,
            layer: actorLayer,
            angle: juice.angleOffset + limpAngle,
            scaleXMul: juice.scaleXMul * slideSquashX,
            scaleYMul: juice.scaleYMul * extraScaleY * slideSquashY,
            color: hitTint,
        };
        const sliding = slot === "soldier_slide"
            && assets.tryPlaceSlide("actor_soldier", drawX, drawY, W, H, slideProg, pose);
        const running = animClip === "" && (slot === "soldier_run" || slot === "soldier_idle") && a.onGround
            && gait !== undefined && gait.effort > 0
            && assets.tryPlaceRun("soldier", "actor_soldier", drawX, drawY, W, H, gait.cycle, pose, gait.effort);
        const placedAnim = animClip !== "" && assets.tryPlacePath(animClip, "actor_soldier", drawX, drawY, H, H, {
            anchorX: 0.5,
            anchorY: 0,
            preserveAspect: true,
            refHeight: SOLDIER_REF_H,
            facing,
            angle: juice.angleOffset + limpAngle,
            scaleXMul: juice.scaleXMul,
            scaleYMul: juice.scaleYMul * extraScaleY,
            color: hitTint,
            layer: actorLayer,
        });
        if (sliding || running || placedAnim || assets.tryPlace(slot, "actor_soldier", drawX, drawY, W, H, pose)) {
            // 实时渲染铁盔红缨 + 靛青抹额飘带（滑铲/蹲伏/受击由手绘帧直接承载盔缨，避免后仰浮空）
            const ribbonOpacity = (a.rollT > 0 || slot === "soldier_hit" || slot === "soldier_offer"
                || slot === "soldier_knock" || slot === "soldier_cover")
                ? 0.0 : 1.0;
            this.ribbons.updateAndDrawSoldier(
                fgDraw, cam, this.lastRibbonDt, a.x, a.y, a.h, a.depth, facing, dScale, shadeMul, crouchRibbonMul, ribbonOpacity,
            );
            if (gateWounded && a.onGround) {
                const dropPhase = (this.animTime * 1.45) % 1;
                const legX = drawX - facing * W * 0.14;
                const legY = drawY + H * (0.28 - dropPhase * 0.24);
                const dropAlpha = Math.round(188 * (1 - dropPhase * 0.65));
                fgDraw.drawDot(Vec2(legX, legY), Math.max(1.4, 2.2 * dScale), Color(156, 36, 38, dropAlpha));
                fgDraw.drawEllipse(Vec2(cx - facing * W * 0.08, shadowY + 1), W * 0.24, Math.max(1.5, W * 0.08), Color(118, 26, 30, 128));
            }
            if (juice.hitFlash > 0.35) {
                fillRadialGlow(fgGlow, drawX, drawY + H * 0.56, H * 0.38, H * 0.44,
                    Color(255, 232, 208, Math.round(86 * juice.hitFlash)), Color(214, 72, 56, 0), 12);
            }
            return;
        }
        fgDraw.drawRect(Rect(cx - W * 0.4, by, W * 0.8, H), Color(32, 46, 66, 220));
    }

    /** 小满 2D（14 关节真交替跑/跳/6 帧平滑爬行 + 实时双髻红发带 Verlet 物理）。 */
    private drawXiaoman(
        fgDraw: DrawNode.Type,
        fgGlow: DrawNode.Type,
        assets: AssetSlotHost,
        a: Actor,
        p: Play,
        cam: CameraDirector,
        isControlled: boolean,
    ): void {
        const cx = cam.sx(a.x);
        const by = cam.sy(a.y, a.depth);
        const depthEnabled = p.room.depth !== undefined;
        const groundY = !a.onGround ? this.supportGroundY(p, a) : a.y;
        const shadowY = !a.onGround ? cam.sy(groundY, a.depth) : by;
        const airH = Math.max(0, a.y - groundY);
        const dScale = cam.depthScale(a.depth, depthEnabled);
        // 精灵统一以站立参考高度 CHILD_STAND_H(56) 配合 CHILD_REF_H(144) 缩放，
        // 绝不把蹲爬碰撞箱 a.h(34) 叠乘到已有解剖比例的精灵上导致双重缩水或跳变。
        const standH = cam.len(CHILD_STAND_H) * dScale;
        const H = cam.len(a.h) * dScale;
        const W = cam.len(a.w) * dScale;
        const f = a.facing;
        const speed = Math.max(Math.abs(a.vx), Math.abs(a.depthSpeed));
        const gait = isControlled ? this.playerStride : this.partnerStride;
        const motion = isControlled ? this.anim.player : this.anim.partner;
        const juice = motion.sampleJuice(cam.ppu);
        const actorLayer = depthEnabled ? depthOrder(a.depth, 5) : 5;

        const afraid = !isControlled && p.escort.fear > 0;
        const gateWorried = !isControlled
            && p.room.key === "gate"
            && (p.phase === "gate-hold" || p.phase === "gate-send")
            && p.maxHp > 0
            && p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp
            && speed < 8;
        let slot: AssetSlotKey = "child_idle";
        let animClip = "";
        let frame = 0;
        let extraScaleY = 1;
        let shiverX = 0;
        const step = Math.floor(this.animTime * 10);
        const nearCover = p.room.solids.some(solid =>
            !solid.decorative && solid.h <= 64 && solid.y <= 2 &&
            overlapsDepth(a.depth, solid.depth, ACTOR_DEPTH_HALF) &&
            Math.min(Math.abs(a.x - solid.x), Math.abs(a.x - solid.x - solid.w)) <= 30,
        );
        if (p.phase === "tower-knock" && (p.phaseTick < 6 || (p.phaseTick >= 12 && p.phaseTick < 18))) {
            slot = "child_knock";
        } else if ((p.phase === "tower-given" && p.phaseTick >= 60 && p.phaseTick < 120) ||
            (p.phase === "prologue-give" && p.phaseTick >= 12 && p.phaseTick < 36)) {
            slot = "child_offer";
        } else if (isControlled && p.ticks < this.throwUntil) {
            slot = "child_throw";
            if (p.ticks - this.throwStartTick < 7) {
                animClip = XM_THROW_REL_CLIP;
            }
        } else if (isControlled && p.hasBottle && p.aimHold > 0) {
            slot = "child_aim";
        } else if (isControlled && p.gripping) {
            slot = "child_pull";
            if (this.cartMoving) {
                const pBeat = Math.floor(motion.pushCycle * 4) % 4;
                if (pBeat === 1 || pBeat === 3) {
                    animClip = XM_PULL_MID_CLIP;
                } else {
                    frame = pBeat === 2 ? 1 : 0;
                }
            }
        } else if (gateWorried) {
            // 城门守点见哥中铳流血：在门洞望向哥哥焦急微颤，送别临近时急切前倾探身
            slot = p.phase === "gate-send" ? "child_peek" : "child_fear";
            shiverX = Math.sin(this.animTime * (p.phase === "gate-send" ? 28 : 38)) * (p.phase === "gate-send" ? 1.15 : 1.35);
            if (p.phase === "gate-send") {
                animClip = Math.floor(this.animTime * 4.5) % 2 === 1 ? XM_PEEK_B_CLIP : "";
            } else if (Math.floor(this.animTime * 6.5) % 2 === 1) {
                animClip = XM_FEAR_B_CLIP;
            }
            extraScaleY = 1 + Math.sin(this.animTime * 6.2) * 0.016;
        } else if (afraid && p.escort.state === "frozen") {
            slot = "child_fear";
            shiverX = Math.sin(this.animTime * 42) * 1.4;
            if (Math.floor(this.animTime * 7) % 2 === 1) {
                animClip = XM_FEAR_B_CLIP;
            }
        } else if (!isControlled && nearCover &&
            (p.room.key === "street" || p.room.key === "checkpoint") && speed < 8) {
            slot = "child_peek";
            if (Math.floor(this.animTime * 2.2) % 2 === 1) {
                animClip = XM_PEEK_B_CLIP;
            }
        } else if (a.crouch) {
            slot = "child_crouch";
            const crawlIdx = speed > 6 ? (Math.floor(motion.crouchCycle * 6) % 6) : 0;
            animClip = XM_CRAWL_CLIPS[crawlIdx];
            frame = speed > 8 ? step : 0;
        } else if (!a.onGround) {
            const jIdx = a.vy > 75 ? 0 : (a.vy > -60 ? 1 : 2);
            animClip = XM_JUMP_CLIPS[jIdx];
        } else if (motion.landTimer > 0.03) {
            animClip = motion.landMoving ? XM_LAND_RUN_CLIP : XM_JUMP_CLIPS[3];
        } else if (motion.locoState === "brake") {
            animClip = "assets/art/actors_xiaoman_anim.clip|xm_brake_0";
        } else if (motion.turnSkidTimer > 0.02 && (gait?.speed ?? 0) > 12) {
            animClip = XM_TURN_CLIP;
        } else if ((gait?.speed ?? 0) > 8) {
            slot = "child_run";
            frame = step;
        } else if (motion.idleTime >= 0.14 && (gait?.effort ?? 0) <= 0.001) {
            const beat = IDLE_PING_PONG[Math.floor((motion.idleTime - 0.14) * 3.2) % IDLE_PING_PONG.length];
            if (beat >= 0) {
                animClip = XM_IDLE_CLIPS[beat];
            }
            extraScaleY = 1 + Math.sin(motion.idleTime * 2.8) * 0.01;
        }

        const facing = gateWorried
            ? (p.player.x < a.x ? -1 : 1)
            : (slot === "child_pull" ? (p.room.cart.handleOffset < 0 ? 1 : -1) : f);
        const drawX = cx + (juice.offsetX + shiverX) * dScale;
        const dShade = cam.depthShade(a.depth, depthEnabled);
        const shadeMul = depthEnabled && a.depth > 6 ? Math.min(1, dShade + 0.06) : 1;
        const tone = Math.round(255 * shadeMul);
        const depthTint = depthEnabled && a.depth > 6 ? Color(tone, tone, Math.min(255, tone + 6), 255) : undefined;
        const pose = {
            facing,
            frame,
            layer: actorLayer,
            angle: juice.angleOffset,
            scaleXMul: juice.scaleXMul,
            scaleYMul: juice.scaleYMul * extraScaleY,
            color: depthTint,
        };
        this.drawGroundedShadow(fgDraw, assets, "shadow_child", cx, by, shadowY, W, airH, actorLayer, dScale, isControlled);
        const running = animClip === "" && (slot === "child_run" || slot === "child_idle") && a.onGround
            && gait !== undefined && gait.effort > 0
            && assets.tryPlaceRun("child", "actor_child", drawX, by, W, standH, gait.cycle, pose, gait.effort);
        const placedAnim = animClip !== "" && assets.tryPlacePath(animClip, "actor_child", drawX, by, standH, standH, {
            anchorX: 0.5,
            anchorY: 0,
            preserveAspect: true,
            refHeight: CHILD_REF_H,
            facing,
            angle: juice.angleOffset,
            scaleXMul: juice.scaleXMul,
            scaleYMul: juice.scaleYMul * extraScaleY,
            color: depthTint,
            layer: actorLayer,
        });
        if (running || placedAnim || assets.tryPlace(slot, "actor_child", drawX, by, W, standH, pose)) {
            const ribbonVisualH = a.crouch
                ? 28
                : (slot === "child_fear" || slot === "child_peek" ? 40 : CHILD_STAND_H);
            this.ribbons.updateAndDrawChild(
                fgDraw, cam, this.lastRibbonDt, a.x, a.y, ribbonVisualH, a.depth, facing, dScale, shadeMul, a.crouch,
            );
            if (afraid) {
                const px = Math.max(0.5, cam.viewH / 720);
                const fearTopH = slot === "child_fear" ? standH * 0.72 : H;
                this.drawFear(fgGlow, p, cx, by + fearTopH + 14 * px, px);
            }
            return;
        }
        fgDraw.drawRect(Rect(cx - W * 0.4, by, W * 0.8, H), Color(168, 126, 72, 220));
        if (afraid) {
            const px = Math.max(0.5, cam.viewH / 720);
            this.drawFear(fgGlow, p, cx, by + H + 16 * px, px);
        }
    }

    private drawFear(fgGlow: DrawNode.Type, p: Play, x: number, y: number, px: number = 1): void {
        const tint = p.escort.state === "frozen" ? PALETTE.crimson : PALETTE.amber;
        for (let i = 0; i < FEAR_MAX; i++) {
            const lit = i < p.escort.fear;
            drawDiamond(fgGlow, x + (i - 1) * 13 * px, y, 4 * px, 5 * px,
                toColor(lit ? tint : PALETTE.steelDark, 215), Math.max(1, px), toColor(tint, lit ? 235 : 100));
        }
    }

    private drawEnemyWarning(fgGlow: DrawNode.Type, e: Enemy, p: Play, cam: CameraDirector, f: number): void {
        const x = cam.sx(e.x + f * 20);
        const y = cam.sy(e.y + e.h * 0.69, e.depth ?? 0);
        const dx = cam.sx(p.player.x) - x;
        const dy = cam.sy(p.player.y + p.player.h * 0.56, p.player.depth) - y;
        const length = 0.4 + 0.6 * Math.min(1, e.warnT / 36);
        for (let i = 0; i < 8; i += 2) {
            const a = length * i / 8;
            const b = length * (i + 1) / 8;
            fgGlow.drawSegment(Vec2(x + dx * a, y + dy * a), Vec2(x + dx * b, y + dy * b),
                1.3, Color(220, 120, 88, 210));
        }
        // 临射最后 10 拍闪出《死亡细胞》式锐利四芒寒光预警（一眼可读躲避拍点）
        if (e.warnT > 0 && e.warnT <= 10) {
            const pulse = 1 - e.warnT / 10;
            const sz = 6 + pulse * 10;
            const col = Color(255, 224, 148, Math.round(235 * (0.4 + 0.6 * pulse)));
            fgGlow.drawSegment(Vec2(x - sz, y), Vec2(x + sz, y), 1.8, col);
            fgGlow.drawSegment(Vec2(x, y - sz * 0.85), Vec2(x, y + sz * 0.85), 1.8, col);
            fillRadialGlow(fgGlow, x, y, sz * 1.1, sz * 1.1, Color(255, 176, 88, 130), Color(220, 68, 48, 0), 10);
        }
    }

    private drawMeleeWindupGlint(
        fgGlow: DrawNode.Type,
        e: Enemy,
        cx: number,
        by: number,
        H: number,
        f: number,
        dScale: number,
    ): void {
        if (e.warnT <= 0 || e.warnT > 10) {
            return;
        }
        const pulse = 1 - e.warnT / 10;
        const gx = cx + f * H * 0.28;
        const gy = by + H * (e.kind === "breaker" ? 0.84 : 0.56);
        const sz = (5 + pulse * 8.5) * dScale;
        const col = Color(255, 224, 148, Math.round(230 * (0.35 + 0.65 * pulse)));
        fgGlow.drawSegment(Vec2(gx - sz, gy), Vec2(gx + sz, gy), 1.6, col);
        fgGlow.drawSegment(Vec2(gx, gy - sz * 0.85), Vec2(gx, gy + sz * 0.85), 1.6, col);
        fillRadialGlow(fgGlow, gx, gy, sz * 1.05, sz * 1.05, Color(255, 176, 88, 120), Color(220, 68, 48, 0), 10);
    }

    /** 倭寇四兵种（4 帧交替行军 + 三段攻防前摇/弯月刀光 + 4 帧受击后仰倒地击退物理）。 */
    private drawEnemy(
        fgDraw: DrawNode.Type,
        fgGlow: DrawNode.Type,
        assets: AssetSlotHost,
        e: Enemy,
        index: number,
        p: Play,
        cam: CameraDirector,
    ): void {
        const es = index < this.anim.enemies.length ? this.anim.enemies[index] : undefined;
        const slideOffsetWorld = !e.alive && es !== undefined ? es.deathSlideX : 0;
        const worldX = e.x + slideOffsetWorld;
        const cx = cam.sx(worldX);
        const depth = e.depth ?? 0;
        const depthEnabled = p.room.depth !== undefined;
        const dScale = cam.depthScale(depth, depthEnabled);
        const by = cam.sy(e.y, depth);
        const H = cam.len(e.h) * dScale;
        const W = cam.len(e.w) * dScale;
        // 存活期间按受控移动/目标朝向与死区更新；死亡后锁定死亡瞬间朝向，避免玩家跨过尸体时尸体左右翻身
        const f = es !== undefined
            ? es.facing
            : (e.facing !== undefined && e.facing !== 0 ? (e.facing >= 0 ? 1 : -1) : (p.player.x >= e.x ? 1 : -1));

        if (e.kind === "target") {
            const targetLayer = depthEnabled ? depthOrder(depth, 3) : 3;
            this.drawGroundedShadow(fgDraw, assets, "shadow_target_" + index, cx, by, by, W * 1.1, 0, targetLayer, dScale, false);
            const angle = !e.alive ? f * 62 : (e.hitT > 0 ? f * 18 : 0);
            const tint = (e.hitT > 0 || !e.alive) ? Color(238, 196, 174, 255) : Color(255, 255, 255, 255);
            assets.tryPlacePath("assets/art/props_ming.clip|target_dummy", "actor_target_" + index, cx, by, H * 0.82, H * 0.96, {
                anchorX: 0.5,
                anchorY: 0,
                preserveAspect: true,
                angle,
                color: tint,
                opacity: e.alive ? 1 : 0.76,
                layer: targetLayer,
            });
            return;
        }

        const enemyLayer = depthEnabled ? depthOrder(depth, 3) : 3;
        if (e.alive) {
            this.drawGroundedShadow(fgDraw, assets, "shadow_enemy_" + index, cx, by, by, W * 1.05, 0, enemyLayer, dScale, false);
        } else {
            assets.tryPlace("dp_shadow_contact", "shadow_enemy_" + index, cx, by + 1, Math.max(18, W * 1.65), Math.max(6, W * 0.42), {
                layer: enemyLayer - 1,
                opacity: 0.56,
            });
        }

        const moving = es !== undefined ? es.moving : false;
        const walkStep4 = Math.floor((es?.walkCycle ?? 0) * 4) % 4;
        const hitFlash = es !== undefined ? es.hitFlash : 0;
        const dtDeath = es?.deathTime ?? 1;
        const jitterX = (e.hitT > 0 || (!e.alive && dtDeath < 0.12)) && es !== undefined
            ? Math.sin(es.hitJitterPhase) * 2.2 * dScale
            : 0;
        const breathY = (e.alive && !moving && e.hitT <= 0)
            ? (1 + Math.sin(this.animTime * 2.4 + (es?.idlePhase ?? index)) * 0.012)
            : 1;
        const knockX = (e.hitT > 0 ? -f * cam.len(3.8 * Math.max(0.3, hitFlash)) * dScale : 0) + jitterX;
        const hitAngle = e.hitT > 0 ? -f * 6.0 : 0;
        const dShade = cam.depthShade(depth, depthEnabled);
        const shadeMul = depthEnabled && depth > 6 ? Math.min(1, dShade + 0.06) : 1;
        const baseTone = Math.round(255 * shadeMul);
        let enemyClip = "";
        let enemyTint = hitFlash > 0.70
            ? Color(255, 248, 240, 255) // 2 帧极亮暖白受击闪影
            : (hitFlash > 0.12
                ? Color(255, Math.round(218 - 44 * hitFlash), Math.round(192 - 52 * hitFlash), 255)
                : Color(baseTone, baseTone, Math.min(255, baseTone + (depthEnabled && depth > 6 ? 8 : 0)), 255));
        let drawHeight = H * 1.01;
        let enemyRefH = ENEMY_GUN_REF_H;
        let cleaving = false;
        let cleaveFrac = 0;

        // 统一渐进倒地序列选择（hit 0.08s → fall_0 0.18s → fall_1 0.29s → flat corpse）
        const pickDeathClip = (hitClip: string, fallClips: string[]): string => {
            if (dtDeath < 0.085) return hitClip;
            if (dtDeath < 0.185) return fallClips[0];
            if (dtDeath < 0.295) return fallClips[1];
            return EN_GUN_DOWN_CLIP;
        };

        if (e.kind === "shield") {
            enemyRefH = ENEMY_SHD_REF_H;
            if (!e.alive) {
                enemyClip = pickDeathClip(EN_SHD_HIT_CLIP, EN_SHD_FALL_CLIPS);
            } else if (e.hitT > 0) {
                enemyClip = EN_SHD_HIT_CLIP;
            } else if (e.warnT > 0) {
                enemyClip = EN_SHD_BASH_ANTIC_CLIP;
            } else if ((e.swingT ?? 0) > 0 && (es?.swingTime ?? 1) < 0.22) {
                enemyClip = EN_SHD_BASH_CLIP;
            } else if (moving) {
                enemyClip = EN_SHD_WALK_CLIPS[walkStep4];
            } else {
                enemyClip = EN_SHD_IDLE_CLIP;
            }
            if (e.alive && (e.shieldHp ?? 2) <= 1 && hitFlash <= 0.12) {
                const broken = (e.shieldHp ?? 0) <= 0;
                enemyTint = broken
                    ? Color(Math.round(230 * shadeMul), Math.round(180 * shadeMul), Math.round(154 * shadeMul), 255)
                    : Color(Math.round(238 * shadeMul), Math.round(198 * shadeMul), Math.round(174 * shadeMul), 255);
            }
        } else if (e.kind === "breaker") {
            drawHeight = H * 1.03;
            enemyRefH = ENEMY_BRK_REF_H;
            if (!e.alive) {
                enemyClip = pickDeathClip(EN_BRK_HIT_CLIP, EN_BRK_FALL_CLIPS);
            } else if (e.hitT > 0) {
                enemyClip = EN_BRK_HIT_CLIP;
            } else if (e.warnT > 0) {
                enemyClip = e.warnT <= 7 ? EN_BRK_WINDUP_PEAK_CLIP : EN_BRK_WINDUP_CLIP;
            } else if ((e.swingT ?? 0) > 0) {
                const st = es?.swingTime ?? 0;
                if (st < 0.14) {
                    cleaving = true;
                    cleaveFrac = Math.min(1, st / 0.14);
                    enemyClip = EN_BRK_CLEAVE_CLIP;
                } else {
                    enemyClip = EN_BRK_RECOVER_CLIP;
                }
            } else if (moving) {
                enemyClip = EN_BRK_WALK_CLIPS[walkStep4];
            } else {
                enemyClip = EN_BRK_WALK_CLIPS[0];
            }
        } else if (e.kind === "leader") {
            drawHeight = H * 1.04;
            enemyRefH = ENEMY_LDR_REF_H;
            if (!e.alive) {
                enemyClip = pickDeathClip(EN_LDR_HIT_CLIP, EN_LDR_FALL_CLIPS);
            } else if (e.hitT > 0) {
                enemyClip = EN_LDR_HIT_CLIP;
            } else if (e.warnT > 0) {
                enemyClip = e.warnT <= 6 ? EN_LDR_FIRE_CLIP : EN_LDR_AIM_CLIP;
            } else if (moving) {
                enemyClip = EN_LDR_WALK_CLIPS[walkStep4];
            } else {
                enemyClip = EN_LDR_IDLE_CLIP;
            }
        } else {
            enemyRefH = ENEMY_GUN_REF_H;
            if (!e.alive) {
                enemyClip = pickDeathClip(EN_GUN_HIT_CLIP, EN_GUN_FALL_CLIPS);
            } else if (e.hitT > 0) {
                enemyClip = EN_GUN_HIT_CLIP;
            } else if (e.warnT > 0) {
                enemyClip = e.warnT <= 6 ? EN_GUN_FIRE_CLIP : EN_GUN_AIM_CLIP;
            } else if (moving) {
                enemyClip = EN_GUN_WALK_CLIPS[walkStep4];
            } else {
                enemyClip = EN_GUN_IDLE_CLIP;
            }
        }
        if (enemyClip === EN_GUN_DOWN_CLIP) {
            enemyRefH = ENEMY_GUN_REF_H;
        }

        if (enemyClip !== "" && assets.tryPlacePath(
            enemyClip,
            "actor_enemy_" + index,
            cx + knockX,
            by,
            drawHeight,
            drawHeight,
            {
                anchorX: 0.5,
                anchorY: 0,
                preserveAspect: true,
                refHeight: enemyRefH,
                facing: f,
                angle: hitAngle,
                scaleYMul: breathY,
                color: enemyTint,
                opacity: e.alive ? 1 : (dtDeath > 0.30 ? 0.78 : 0.94),
                layer: enemyLayer,
            },
        )) {
            if (e.kind === "leader" && e.alive) {
                this.ribbons.updateAndDrawLeader(
                    fgDraw, cam, this.lastRibbonDt, index, worldX, e.y, e.h, depth, f, dScale, shadeMul, 1.0,
                );
            }
            if (hitFlash > 0.35) {
                fillRadialGlow(fgGlow, cx + knockX, by + H * 0.54, H * 0.36, H * 0.40,
                    Color(255, 232, 198, Math.round(92 * hitFlash)), Color(214, 72, 52, 0), 12);
            }
            // 破障斧手多层次弯月劈斩刀光拖影（Smear Arc）
            if (cleaving) {
                const smFade = 1 - cleaveFrac * 0.65;
                const arcX = cx + f * cam.len(14) * dScale;
                const arcY = by + H * 0.55;
                const rOuter = cam.len(26) * dScale;
                const rInner = cam.len(20) * dScale;
                fgGlow.drawArc(Vec2(arcX, arcY), rOuter, f > 0 ? -56 : 124, f > 0 ? 64 : 244, 3.6 * smFade, toColor(PALETTE.sealRedBright, 225 * smFade));
                fgGlow.drawArc(Vec2(arcX, arcY), rInner, f > 0 ? -46 : 134, f > 0 ? 54 : 234, 2.0 * smFade, toColor(PALETTE.amberCore, 210 * smFade));
            }
            if (e.alive && e.warnT > 0) {
                if (e.kind === "shield" || e.kind === "breaker") {
                    this.drawMeleeWindupGlint(fgGlow, e, cx + knockX, by, H, f, dScale);
                } else {
                    this.drawEnemyWarning(fgGlow, e, p, cam, f);
                }
            }
            return;
        }

        let slot: AssetSlotKey = "enemy_idle";
        if (!e.alive) slot = "enemy_down";
        else if (e.hitT > 0) slot = "enemy_hit";
        else if (e.warnT > 0) slot = "enemy_aim";
        const height = e.alive ? H : H * 0.24;
        if (assets.tryPlace(slot, "actor_enemy_" + index, cx, by, W, height, {
            facing: f, opacity: e.alive ? 1 : 0.78, layer: enemyLayer,
        })) {
            if (e.alive) {
                this.drawEnemyArchetypeGear(fgDraw, fgGlow, assets, e, index, cx, by, H, f, cam, enemyLayer + 1);
                if (e.warnT > 0) {
                    if (e.kind === "shield" || e.kind === "breaker") {
                        this.drawMeleeWindupGlint(fgGlow, e, cx, by, H, f, dScale);
                    } else {
                        this.drawEnemyWarning(fgGlow, e, p, cam, f);
                    }
                }
            }
            return;
        }
        if (e.alive) {
            fgDraw.drawRect(Rect(cx - W * 0.4, by, W * 0.8, height), Color(96, 56, 48, 220));
        }
    }

    private drawEnemyArchetypeGear(
        fgDraw: DrawNode.Type,
        fgGlow: DrawNode.Type,
        assets: AssetSlotHost,
        e: Enemy,
        index: number,
        cx: number,
        by: number,
        H: number,
        f: number,
        cam: CameraDirector,
        layer: number,
    ): void {
        if (e.kind === "shield" && (e.shieldHp ?? 0) > 0) {
            const shX = cx + f * cam.len(13);
            const cracked = (e.shieldHp ?? 2) <= 1;
            if (!assets.tryPlace("fe_gear_rattan_shield", "enemy_shield_" + index, shX, by + H * 0.44, cam.len(22), H * 0.64, {
                facing: f,
                color: cracked ? Color(224, 178, 146, 255) : Color(255, 255, 255, 255),
                layer,
            })) {
                const shW = Math.max(5, cam.len(8));
                fgDraw.drawRect(Rect(shX - shW * 0.5, by + H * 0.08, shW, H * 0.72), Color(96, 66, 42, 250), 1.3, Color(168, 174, 180, 230));
            }
            if (cracked) {
                fgDraw.drawSegment(Vec2(shX - cam.len(4), by + H * 0.30), Vec2(shX + cam.len(4), by + H * 0.56), 1.4, Color(24, 18, 16, 235));
            }
        } else if (e.kind === "breaker") {
            const swing = (e.swingT ?? 0) > 0;
            const handleX0 = cx - f * cam.len(4);
            const handleY0 = by + H * 0.44;
            const tipX = cx + f * cam.len(swing ? 26 : 19);
            const tipY = by + H * (swing ? 0.46 : 0.78);
            fgDraw.drawSegment(Vec2(handleX0, handleY0), Vec2(tipX, tipY), Math.max(2.2, cam.len(3.0)), Color(98, 66, 44, 255));
            fgDraw.drawPolygon([
                Vec2(tipX - f * cam.len(3), tipY - cam.len(4)),
                Vec2(tipX + f * cam.len(9), tipY - cam.len(1)),
                Vec2(tipX + f * cam.len(7), tipY + cam.len(9)),
                Vec2(tipX - f * cam.len(2), tipY + cam.len(6)),
            ], Color(148, 154, 162, 250), 1.0, Color(224, 228, 232, 220));
            if (swing) {
                fgGlow.drawArc(Vec2(cx + f * cam.len(10), by + H * 0.56), cam.len(18), f > 0 ? -40 : 140, f > 0 ? 50 : 230, 1.8, toColor(PALETTE.rouge, 195));
            }
        } else if (e.kind === "leader") {
            const topY = by + H * 1.02;
            fgDraw.drawSegment(Vec2(cx, topY), Vec2(cx - f * cam.len(10), topY + cam.len(9)), 2.2, toColor(PALETTE.rouge, 240));
            fgDraw.drawDot(Vec2(cx - f * cam.len(10), topY + cam.len(9)), 2.6, toColor(PALETTE.crimsonCore, 235));
        }
    }

    /** 村口拾荒者（4 帧佝偻巡逻 + 4 帧疾追奔跑 + 视线预警锥，带 2.5D 纵深投影与真实移动门控）。 */
    private drawScavenger(
        fgDraw: DrawNode.Type,
        fgGlow: DrawNode.Type,
        assets: AssetSlotHost,
        p: Play,
        cam: CameraDirector,
    ): void {
        const s = p.room.scavenger;
        if (s === undefined) return;
        const depth = p.scavDepth;
        const depthEnabled = p.room.depth !== undefined;
        const dScale = cam.depthScale(depth, depthEnabled);
        const layer = depthEnabled ? depthOrder(depth, 3) : 3;
        const cx = cam.sx(p.scavX);
        const by = cam.sy(s.y, depth);
        const H = cam.len(s.h) * dScale;
        const W = cam.len(26) * dScale;
        const f = p.scavState === "chase"
            ? (Math.abs(p.player.x - p.scavX) > 8 ? (p.player.x >= p.scavX ? 1 : -1) : p.scavDir)
            : p.scavDir;

        const alert = p.scavChase || p.scavSee > 0;
        const coneCol = alert ? PALETTE.crimson : PALETTE.amber;
        const eyeY = by + H * 0.80;
        const coneLen = cam.len(alert ? 155 : 115) * dScale;
        fgGlow.drawVertices([
            [Vec2(cx + f * 6 * dScale, eyeY), toColor(coneCol, alert ? 78 : 34)],
            [Vec2(cx + f * coneLen, by + H * 1.05), Color(coneCol.r, coneCol.g, coneCol.b, 0)],
            [Vec2(cx + f * coneLen, by + 4), Color(coneCol.r, coneCol.g, coneCol.b, 0)],
        ]);

        const scavMoving = this.anim.scavMoving;
        let scavClip = SCAV_WALK_CLIPS[0];
        let frame = 0;
        const beat4 = Math.floor(this.anim.scavCycle * 4) % 4;
        if (p.scavState === "turn") {
            scavClip = SCAV_TURN_CLIP;
            frame = 2;
        } else if (p.scavState === "chase") {
            if (scavMoving) {
                scavClip = SCAV_RUN_CLIPS[beat4];
                frame = 3;
            } else {
                scavClip = SCAV_TURN_CLIP;
                frame = 2;
            }
        } else if ((p.scavState === "patrol" || p.scavState === "walk" || p.scavState === "back") && scavMoving) {
            scavClip = SCAV_WALK_CLIPS[beat4];
            frame = beat4 % 2;
        }
        const scavBreath = (!scavMoving || p.scavState === "stall" || p.scavState === "turn")
            ? (1 + Math.sin(this.animTime * 2.5) * 0.012)
            : 1;
        this.drawGroundedShadow(fgDraw, assets, "shadow_scav", cx, by, by, W * 0.96, 0, layer, dScale, false);
        if (assets.tryPlacePath(scavClip, "actor_scav", cx, by, H, H, {
            anchorX: 0.5,
            anchorY: 0,
            preserveAspect: true,
            refHeight: SCAV_REF_H,
            facing: f,
            scaleYMul: scavBreath,
            layer,
        }) || assets.tryPlace("scavenger", "actor_scav", cx, by, W, H, { facing: f, frame, layer })) {
            const px = Math.max(0.5, cam.viewH / 720);
            const indY = by + H + 16 * px;
            if (p.scavChase) {
                drawDiamond(fgGlow, cx, indY, 8 * px, 11 * px, toColor(PALETTE.crimson, 240), 1.4 * px, toColor(PALETTE.crimsonCore));
            } else if (p.scavSee > 0) {
                const frac = Math.min(1, p.scavSee / 24);
                fgGlow.drawArc(Vec2(cx, indY), 10 * px, 90, 90 - 360 * frac, 2.2 * px, toColor(PALETTE.crimson, 235));
                fgGlow.drawDot(Vec2(cx, indY), 2.8 * px, toColor(PALETTE.amber));
            } else if (p.scavState === "turn") {
                drawDiamond(fgGlow, cx, indY, 5.5 * px, 7.5 * px, toColor(PALETTE.amber, 220));
            }
            return;
        }
        fgDraw.drawRect(Rect(cx - W * 0.4, by, W * 0.8, H), Color(56, 52, 46, 220));
    }

    /** 森林猎犬（4 帧巡逻漫步 + 6 帧四足旋转飞奔 + 转耳听觉声波，带 2.5D 纵深投影与真实移动门控）。 */
    private drawDog(
        fgDraw: DrawNode.Type,
        fgGlow: DrawNode.Type,
        assets: AssetSlotHost,
        p: Play,
        cam: CameraDirector,
    ): void {
        const depth = p.dogDepth;
        const depthEnabled = p.room.depth !== undefined;
        const dScale = cam.depthScale(depth, depthEnabled);
        const layer = depthEnabled ? depthOrder(depth, 3) : 3;
        const cx = cam.sx(p.dogX);
        const by = cam.sy(0, depth);
        const f = p.dogState === "chase"
            ? (Math.abs(p.player.x - p.dogX) > 8 ? (p.player.x >= p.dogX ? 1 : -1) : p.dogDir)
            : p.dogDir;
        const W = cam.len(34) * dScale;
        const H = cam.len(28) * dScale;
        const dogMoving = this.anim.dogMoving;

        let dogClip = DOG_WALK_CLIPS[0];
        let frame = 0;
        if (p.dogState === "ear") {
            dogClip = DOG_ALERT_CLIP;
            frame = 1;
        } else if (p.dogState === "sniff") {
            dogClip = DOG_WALK_CLIPS[0];
            frame = 3;
        } else if (p.dogState === "chase") {
            if (dogMoving) {
                const beat6 = Math.floor(this.anim.dogCycle * 6) % 6;
                dogClip = DOG_RUN_CLIPS[beat6];
                frame = beat6 % 2 === 0 ? 0 : 2;
            } else {
                dogClip = DOG_ALERT_CLIP;
                frame = 1;
            }
        } else if ((p.dogState === "patrol" || p.dogState === "back") && dogMoving) {
            const beat4 = Math.floor(this.anim.dogCycle * 4) % 4;
            dogClip = DOG_WALK_CLIPS[beat4];
            frame = beat4 % 2 === 0 ? 0 : 2;
        }
        this.drawGroundedShadow(fgDraw, assets, "shadow_dog", cx, by, by, W * 0.92, 0, layer, dScale, false);
        if (assets.tryPlacePath(dogClip, "actor_dog", cx, by, H, H, {
            anchorX: 0.5,
            anchorY: 0,
            preserveAspect: true,
            refHeight: DOG_REF_H,
            facing: f,
            layer,
        }) || assets.tryPlace("dog", "actor_dog", cx, by, W, H, { facing: f, frame, layer })) {
            const alert = p.dogState === "ear" || p.dogState === "chase";
            if (alert) {
                const px = Math.max(0.5, cam.viewH / 720);
                const hx = cx + f * W * 0.34;
                const hy = by + H * 0.86;
                const rBase = 10 + (this.animTime * 40) % 22;
                fgGlow.drawArc(Vec2(hx, hy + 8 * px), rBase * px, 35, 145, 1.6 * px, toColor(PALETTE.crimson, 200 * (1 - rBase / 34)));
            }
            return;
        }
        fgDraw.drawRect(Rect(cx - W * 0.4, by, W * 0.8, H), Color(38, 42, 48, 220));
    }
}
