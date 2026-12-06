/**
 * 《向西守望》高帧角色动作层级状态机（HFSM）与次级物理韵律控制器（V3）：
 *
 * 设计目标（对标《死亡细胞》《泰拉瑞亚》《元气骑士》的流畅衔接与爽感）：
 * - 严格消费世界时钟 worldDt（暂停归零冻结、换弹慢时 0.25× 慢放、命中顿帧同步定格）；
 * - 完整显式状态转换：待机 / 起步 / 奔跑 / 高速转身急刹（Turn-Skid）/ 急停制动 /
 *   起跳预备 / 上升 / 顶点滞空 / 下落 / 静止落地与移动前倾落地（Land-Idle / Land-Run）/ 战术滑铲；
 * - 上下半身瞄准解耦与弹簧后坐力：跟踪真实准星俯仰角（-45°~+55°）、识别走A后退步态（Backpedal），
 *   射击后维持 0.50s 战斗戒备姿并平滑收铳；
 * - 体积守恒挤压拉伸（scaleX * scaleY ≈ 1）、精确脚掌触地相位尘效、滑铲暗靛叠影残影、
 *   敌兵三段式前摇预警与渐进倒地击退物理。
 */

import { STEP } from "Script/watch/clock";
import { Actor, Enemy, Play } from "Script/watch/play";

export type FootstepKind = "step" | "land" | "brake" | "jump";

export type LocoState =
    | "idle"
    | "run_start"
    | "run"
    | "turn_skid"
    | "brake"
    | "jump_antic"
    | "jump_rise"
    | "jump_apex"
    | "fall"
    | "land_idle"
    | "land_run"
    | "slide"
    | "crouch"
    | "cover"
    | "hit";

export interface FootstepCue {
    x: number;
    y: number;
    depth: number;
    facing: number;
    kind: FootstepKind;
    strength: number;
}

export interface SlideAfterimage {
    x: number;
    y: number;
    depth: number;
    facing: number;
    progress: number;
    life: number;
    maxLife: number;
}

export interface JuiceTransform {
    offsetX: number;
    offsetY: number;
    scaleXMul: number;
    scaleYMul: number;
    angleOffset: number;
    hitFlash: number;
}

export const IDENTITY_JUICE: JuiceTransform = {
    offsetX: 0,
    offsetY: 0,
    scaleXMul: 1,
    scaleYMul: 1,
    angleOffset: 0,
    hitFlash: 0,
};

const TURN_DURATION = 0.088;
const TURN_SKID_DURATION = 0.115;
const BRAKE_DURATION = 0.125;
const JUMP_DURATION = 0.125;
const LAND_IDLE_DURATION = 0.135;
const LAND_RUN_DURATION = 0.090;
const RECOIL_DURATION = 0.165;
const HIT_DURATION = 0.24;
const AIM_HOLD_DURATION = 0.52;

function clamp(v: number, lo: number, hi: number): number {
    return v <= lo ? lo : (v >= hi ? hi : v);
}

function clamp01(v: number): number {
    return clamp(v, 0, 1);
}

export class ActorMotionState {
    facing = 1;
    turnTimer = 0;
    turnSkidTimer = 0;
    brakeTimer = 0;
    wasOnGround = true;
    prevVy = 0;
    jumpTimer = 0;
    landTimer = 0;
    landDuration = LAND_IDLE_DURATION;
    landStrength = 1;
    landMoving = false;
    airTime = 0;
    recoilTimer = 0;
    recoilDir = 1;
    hitTimer = 0;
    hitDir = 1;
    hitJitterPhase = 0;

    /** 上下半身瞄准与武器弹簧后坐 */
    aimHoldTimer = 0;
    aimAngleDeg = 0;
    aimFacing = 1;
    recoilSpring = 0;
    backpedaling = false;

    /** 显式 HFSM 当前状态 */
    locoState: LocoState = "idle";
    idleTime = 0;
    coverTime = 0;
    stateKey = "";
    stateTime = 0;

    /** 步相精确着地检测（对应 14 关节骨骼 0.03 & 0.53 足跟着地相位） */
    lastStrideHalf = -1;
    wasMoving = false;
    prevSpeed = 0;
    prevMoveSign = 0;
    crouchCycle = 0;
    pushCycle = 0;
    prevX = 0;
    prevDepth = 0;

    reset(a: Actor): void {
        this.facing = a.facing >= 0 ? 1 : -1;
        this.turnTimer = 0;
        this.turnSkidTimer = 0;
        this.brakeTimer = 0;
        this.wasOnGround = a.onGround;
        this.prevVy = a.vy;
        this.jumpTimer = 0;
        this.landTimer = 0;
        this.landDuration = LAND_IDLE_DURATION;
        this.landStrength = 1;
        this.landMoving = false;
        this.airTime = 0;
        this.recoilTimer = 0;
        this.recoilDir = this.facing;
        this.hitTimer = 0;
        this.hitDir = this.facing;
        this.hitJitterPhase = 0;
        this.aimHoldTimer = 0;
        this.aimAngleDeg = 0;
        this.aimFacing = this.facing;
        this.recoilSpring = 0;
        this.backpedaling = false;
        this.locoState = "idle";
        this.idleTime = 0;
        this.coverTime = 0;
        this.stateKey = "";
        this.stateTime = 0;
        this.lastStrideHalf = -1;
        this.wasMoving = false;
        this.prevSpeed = 0;
        this.prevMoveSign = 0;
        this.crouchCycle = 0;
        this.pushCycle = 0;
        this.prevX = a.x;
        this.prevDepth = a.depth;
    }

    triggerRecoil(dir: number): void {
        this.recoilTimer = RECOIL_DURATION;
        this.recoilDir = dir >= 0 ? 1 : -1;
        this.recoilSpring = 1.0;
    }

    /** 射击瞬间记录精准瞄准角与后坐脉冲，保持 0.52s 战斗瞄准戒备姿 */
    triggerShot(aimAngleDeg: number, aimFacing: number): void {
        const f = aimFacing >= 0 ? 1 : -1;
        this.aimFacing = f;
        this.aimAngleDeg = clamp(aimAngleDeg, -45, 55);
        this.aimHoldTimer = AIM_HOLD_DURATION;
        this.triggerRecoil(f);
    }

    /** 战斗戒备期间平滑追随实时准星俯仰角 */
    trackAimAngle(targetDeg: number, aimFacing: number, dt: number): void {
        if (dt <= 0) {
            return;
        }
        const f = aimFacing >= 0 ? 1 : -1;
        this.aimFacing = f;
        const clamped = clamp(targetDeg, -45, 55);
        const k = Math.min(1, dt * 24);
        this.aimAngleDeg += (clamped - this.aimAngleDeg) * k;
    }

    triggerHit(dir: number): void {
        this.hitTimer = HIT_DURATION;
        this.hitDir = dir >= 0 ? 1 : -1;
        this.hitJitterPhase = 0;
    }

    update(
        dt: number,
        a: Actor,
        strideCycle: number,
        strideSpeed: number,
        strideEffort: number,
        isCovering: boolean,
        outCues: FootstepCue[],
    ): void {
        if (dt <= 0) {
            return;
        }
        const f = a.facing >= 0 ? 1 : -1;
        const dx = a.x - this.prevX;
        const dd = a.depth - this.prevDepth;
        const stepDist = Math.sqrt(dx * dx + dd * dd);
        const moveSign = Math.abs(dx) > 0.2 ? (dx > 0 ? 1 : -1) : (Math.abs(a.vx) > 10 ? (a.vx > 0 ? 1 : -1) : 0);
        this.prevX = a.x;
        this.prevDepth = a.depth;

        // 转向与高速急转（Turn-Skid）检测
        if (f !== this.facing) {
            const wasFastGround = a.onGround && !a.crouch && !isCovering && a.rollT <= 0
                && (this.prevSpeed > 120 || strideEffort > 0.65);
            this.facing = f;
            this.turnTimer = TURN_DURATION;
            if (wasFastGround) {
                this.turnSkidTimer = TURN_SKID_DURATION;
                outCues.push({
                    x: a.x - f * a.w * 0.20,
                    y: a.y,
                    depth: a.depth,
                    facing: -f,
                    kind: "brake",
                    strength: 0.95,
                });
            }
        }

        // 走A 后退步态判定（移动方向与瞄准朝向相反）
        this.backpedaling = this.aimHoldTimer > 0 && a.onGround && !a.crouch && a.rollT <= 0
            && moveSign !== 0 && moveSign !== this.aimFacing && strideSpeed > 18;

        if (a.crouch && a.onGround && stepDist > 0.05) {
            this.crouchCycle = (this.crouchCycle + stepDist / Math.max(24, a.h * 1.05)) % 1;
        }
        if (a.onGround && stepDist > 0.05) {
            this.pushCycle = (this.pushCycle + stepDist / Math.max(30, a.h * 0.92)) % 1;
        }

        // 起跳 / 落地边缘检测（区分静止落地与移动前倾顺接落地）
        if (this.wasOnGround && !a.onGround) {
            this.airTime = 0;
            if (a.vy > 30) {
                this.jumpTimer = JUMP_DURATION;
                outCues.push({
                    x: a.x,
                    y: a.y,
                    depth: a.depth,
                    facing: f,
                    kind: "jump",
                    strength: 0.95,
                });
            }
        } else if (!this.wasOnGround && a.onGround) {
            this.landMoving = strideSpeed > 26 || Math.abs(a.vx) > 26;
            this.landDuration = this.landMoving ? LAND_RUN_DURATION : LAND_IDLE_DURATION;
            this.landTimer = this.landDuration;
            this.landStrength = clamp01(Math.abs(this.prevVy) / 340);
            if (this.landStrength < 0.38) {
                this.landStrength = 0.38;
            }
            this.airTime = 0;
            outCues.push({
                x: a.x,
                y: a.y,
                depth: a.depth,
                facing: f,
                kind: "land",
                strength: this.landStrength,
            });
        } else if (!a.onGround) {
            this.airTime += dt;
        }
        this.wasOnGround = a.onGround;
        this.prevVy = a.vy;

        // 步相精准着地尘烟（对齐 14 关节骨骼 0.03 / 0.53 足跟着地相位）与急停刹尘
        const movingFast = a.alive && a.onGround && !a.crouch && !a.covered && a.rollT <= 0 && strideSpeed > 18;
        if (movingFast && strideEffort > 0.35) {
            const shifted = (strideCycle + 0.97) % 1;
            const half = shifted < 0.5 ? 0 : 1;
            if (this.lastStrideHalf !== -1 && half !== this.lastStrideHalf) {
                outCues.push({
                    x: a.x - f * a.w * 0.16,
                    y: a.y,
                    depth: a.depth,
                    facing: f,
                    kind: "step",
                    strength: clamp01(strideSpeed / 230),
                });
            }
            this.lastStrideHalf = half;
            this.brakeTimer = 0;
        } else {
            if (this.wasMoving && a.onGround && a.rollT <= 0 && strideSpeed <= 14) {
                this.brakeTimer = BRAKE_DURATION;
                outCues.push({
                    x: a.x + f * a.w * 0.24,
                    y: a.y,
                    depth: a.depth,
                    facing: f,
                    kind: "brake",
                    strength: clamp(this.prevSpeed / 220, 0.55, 1.0),
                });
            }
            this.lastStrideHalf = -1;
        }
        this.wasMoving = movingFast && strideEffort > 0.45;
        this.prevSpeed = strideSpeed;
        this.prevMoveSign = moveSign;

        // 待机与掩体计时（一动即清零，确保回到待机首帧精准落回 soldier_idle 回归锚点）
        if (a.alive && a.onGround && !a.crouch && !isCovering && a.rollT <= 0 && strideSpeed <= 8 && strideEffort <= 0.001) {
            this.idleTime += dt;
        } else {
            this.idleTime = 0;
        }
        if (isCovering && a.alive) {
            this.coverTime += dt;
        } else {
            this.coverTime = 0;
        }

        // 衰减全部次级物理计时器
        if (this.turnTimer > 0) this.turnTimer = Math.max(0, this.turnTimer - dt);
        if (this.turnSkidTimer > 0) this.turnSkidTimer = Math.max(0, this.turnSkidTimer - dt);
        if (this.brakeTimer > 0) this.brakeTimer = Math.max(0, this.brakeTimer - dt);
        if (this.jumpTimer > 0) this.jumpTimer = Math.max(0, this.jumpTimer - dt);
        if (this.landTimer > 0) this.landTimer = Math.max(0, this.landTimer - dt);
        if (this.recoilTimer > 0) this.recoilTimer = Math.max(0, this.recoilTimer - dt);
        if (this.recoilSpring > 0) this.recoilSpring = Math.max(0, this.recoilSpring - dt / 0.14);
        if (this.aimHoldTimer > 0) this.aimHoldTimer = Math.max(0, this.aimHoldTimer - dt);
        if (this.hitTimer > 0) {
            this.hitTimer = Math.max(0, this.hitTimer - dt);
            this.hitJitterPhase += dt * 58;
        }

        // 刷新 HFSM 显式状态标签
        if (this.hitTimer > 0.08) {
            this.locoState = "hit";
        } else if (a.rollT > 0) {
            this.locoState = "slide";
        } else if (isCovering) {
            this.locoState = "cover";
        } else if (a.crouch) {
            this.locoState = "crouch";
        } else if (!a.onGround) {
            if (a.vy > 75) {
                this.locoState = "jump_rise";
            } else if (a.vy > -75) {
                this.locoState = "jump_apex";
            } else {
                this.locoState = "fall";
            }
        } else if (this.landTimer > 0.03) {
            this.locoState = this.landMoving ? "land_run" : "land_idle";
        } else if (this.turnSkidTimer > 0) {
            this.locoState = "turn_skid";
        } else if (this.brakeTimer > 0 && strideSpeed <= 12) {
            this.locoState = "brake";
        } else if (strideSpeed > 8) {
            this.locoState = strideEffort < 0.85 ? "run_start" : "run";
        } else {
            this.locoState = "idle";
        }
    }

    trackState(key: string, dt: number): number {
        if (this.stateKey !== key) {
            this.stateKey = key;
            this.stateTime = 0;
        } else {
            this.stateTime += dt;
        }
        return this.stateTime;
    }

    /** 采样体积守恒挤压拉伸与次级物理修饰（scaleX * scaleY ≈ 1） */
    sampleJuice(ppu: number): JuiceTransform {
        let offsetX = 0;
        let offsetY = 0;
        let scaleXMul = 1;
        let scaleYMul = 1;
        let angleOffset = 0;
        let hitFlash = 0;

        // 1. 转向弹性压缩 + 高速急转拧腰反倾
        if (this.turnTimer > 0) {
            const k = this.turnTimer / TURN_DURATION;
            const s = Math.sin(k * Math.PI * 0.5);
            scaleXMul *= 1 - 0.18 * s;
            scaleYMul *= 1 + 0.07 * s;
        }
        if (this.turnSkidTimer > 0) {
            const k = this.turnSkidTimer / TURN_SKID_DURATION;
            const s = Math.sin(k * Math.PI);
            angleOffset -= this.facing * 5.8 * s;
            scaleXMul *= 1 + 0.05 * s;
            scaleYMul *= 1 - 0.05 * s;
        }
        // 2. 急停刹步微后仰（不改贴图矩形，仅施加真实惯性制动感）
        if (this.brakeTimer > 0) {
            const k = this.brakeTimer / BRAKE_DURATION;
            const s = Math.sin(k * Math.PI * 0.85);
            angleOffset -= this.facing * 4.4 * s;
            scaleXMul *= 1 + 0.04 * s;
            scaleYMul *= 1 - 0.04 * s;
        }
        // 3. 起跳体积守恒拉伸
        if (this.jumpTimer > 0) {
            const k = this.jumpTimer / JUMP_DURATION;
            const s = Math.sin(k * Math.PI);
            scaleXMul *= 1 - 0.10 * s;
            scaleYMul *= 1 + 0.11 * s;
        }
        // 4. 落地体积守恒压缩缓冲（按着地冲击速度动态映射）
        if (this.landTimer > 0) {
            const k = this.landTimer / Math.max(0.01, this.landDuration);
            const s = Math.sin(k * Math.PI);
            const str = this.landStrength;
            const mag = this.landMoving ? 0.10 : 0.15;
            scaleXMul *= 1 + mag * s * str;
            scaleYMul *= 1 - (mag * 0.92) * s * str;
            if (this.landMoving) {
                angleOffset += this.facing * 3.8 * s * str;
            }
        }
        // 5. 射击后坐冲量（与独立持铳手臂弹簧协同）
        if (this.recoilTimer > 0) {
            const k = this.recoilTimer / RECOIL_DURATION;
            const punch = k * k;
            offsetX -= this.recoilDir * 3.6 * punch * ppu;
            angleOffset -= this.recoilDir * 2.8 * punch;
            scaleXMul *= 1 - 0.035 * punch;
            scaleYMul *= 1 + 0.035 * punch;
        }
        // 6. 受击闪白 + 高频微震颤 + 后仰击退
        if (this.hitTimer > 0) {
            const k = this.hitTimer / HIT_DURATION;
            hitFlash = k > 0.58 ? 1 : k / 0.58;
            const jitter = k > 0.52 ? Math.sin(this.hitJitterPhase) * 2.0 * ppu : 0;
            offsetX += -this.hitDir * 4.2 * k * ppu + jitter;
            angleOffset -= this.hitDir * 7.2 * Math.sin(k * Math.PI);
            scaleXMul *= 1 - 0.06 * k;
            scaleYMul *= 1 + 0.06 * k;
        }
        return { offsetX, offsetY, scaleXMul, scaleYMul, angleOffset, hitFlash };
    }
}

export class EnemyAnimState {
    readonly enemy: Enemy;
    facing = -1;
    prevX = 0;
    prevDepth = 0;
    speed = 0;
    moving = false;
    walkCycle = 0;
    alive = true;
    deathTime = 0;
    deathSlideX = 0;
    deathDir = 1;
    corpseLanded = false;
    warnTime = 0;
    warnMax = 36;
    wasWarn = false;
    swingTime = 0;
    wasSwing = false;
    hitTime = 0;
    hitFlash = 0;
    hitJitterPhase = 0;
    idlePhase = 0;

    constructor(e: Enemy, index: number, playerX?: number) {
        this.enemy = e;
        this.prevX = e.x;
        this.prevDepth = e.depth ?? 0;
        this.alive = e.alive;
        this.facing = e.facing !== undefined && e.facing !== 0
            ? (e.facing >= 0 ? 1 : -1)
            : (playerX !== undefined ? (playerX >= e.x ? 1 : -1) : -1);
        this.idlePhase = (index * 1.37) % 6.283;
        // 若初始化时敌兵已处于死亡态（例如读档续玩城门守点），直接落稳在尸体终态，绝不重播受击倒地动画
        if (!e.alive) {
            this.deathTime = 1;
            this.corpseLanded = true;
        }
    }

    update(dt: number, steps: number, e: Enemy, playerX: number, outCues: FootstepCue[]): void {
        if (dt <= 0) {
            return;
        }
        const depth = e.depth ?? 0;
        if (steps > 0) {
            const dx = e.x - this.prevX;
            const dd = depth - this.prevDepth;
            const dist = Math.sqrt(dx * dx + dd * dd);
            const simDt = steps * STEP;
            const measuredSpeed = dist / Math.max(STEP, simDt);
            this.prevX = e.x;
            this.prevDepth = depth;
            const hasBackendVel = e.vx !== undefined || e.depthSpeed !== undefined;
            const backendSpeed = hasBackendVel
                ? Math.sqrt((e.vx ?? 0) * (e.vx ?? 0) + (e.depthSpeed ?? 0) * (e.depthSpeed ?? 0))
                : measuredSpeed;
            const knocking = e.knockVx !== undefined && Math.abs(e.knockVx) > 20;
            // 瞬移 / 重置 / 强击退熔断：避免把位移突刺误算作高速疾跑
            if (!e.alive || measuredSpeed > 260 || knocking) {
                this.speed = 0;
                this.moving = false;
            } else {
                const rawSpeed = hasBackendVel ? Math.min(backendSpeed, measuredSpeed * 1.25 + 6) : measuredSpeed;
                this.speed = this.speed + (rawSpeed - this.speed) * Math.min(1, simDt * 18);
                if (this.speed > 12) {
                    this.moving = true;
                } else if (this.speed < 5) {
                    this.moving = false;
                }
            }
        }

        if (e.alive) {
            if (e.facing !== undefined && e.facing !== 0) {
                this.facing = e.facing >= 0 ? 1 : -1;
            } else if (Math.abs(playerX - e.x) > 10) {
                this.facing = playerX >= e.x ? 1 : -1;
            }
            if (this.moving && this.speed > 0 && e.warnT <= 0 && (e.swingT ?? 0) <= 0) {
                this.walkCycle = (this.walkCycle + (this.speed * dt) / Math.max(36, e.h * 0.95)) % 1;
            }
        } else {
            this.speed = 0;
            this.moving = false;
        }

        if (!e.alive) {
            if (this.alive) {
                this.alive = false;
                this.deathTime = 0;
                this.deathSlideX = 0;
                this.deathDir = e.x >= playerX ? 1 : -1;
                this.corpseLanded = false;
                this.hitFlash = 1;
                this.hitJitterPhase = 0;
            } else {
                this.deathTime += dt;
                // 倒地击退滑移（前 0.28s 阻尼滑退约 14 世界单位，倒地瞬间扬起尘烟！）
                if (this.deathTime < 0.30) {
                    const decay = 1 - this.deathTime / 0.30;
                    this.deathSlideX += this.deathDir * 82 * decay * dt;
                    this.hitJitterPhase += dt * 62;
                } else if (!this.corpseLanded) {
                    this.corpseLanded = true;
                    outCues.push({
                        x: e.x + this.deathSlideX,
                        y: e.y,
                        depth,
                        facing: this.deathDir,
                        kind: "land",
                        strength: 0.72,
                    });
                }
            }
        } else {
            this.alive = true;
            this.deathTime = 0;
            this.deathSlideX = 0;
            this.corpseLanded = false;
        }

        if (e.warnT > 0) {
            if (!this.wasWarn) {
                this.warnTime = 0;
                this.warnMax = Math.max(12, e.warnT);
                this.wasWarn = true;
            } else {
                this.warnTime += dt;
            }
        } else {
            this.wasWarn = false;
            this.warnTime = 0;
        }

        const swinging = (e.swingT ?? 0) > 0;
        if (swinging) {
            if (!this.wasSwing) {
                this.swingTime = 0;
                this.wasSwing = true;
            } else {
                this.swingTime += dt;
            }
        } else {
            this.wasSwing = false;
            this.swingTime = 0;
        }

        if (e.hitT > 0) {
            this.hitTime += dt;
            this.hitFlash = Math.min(1, e.hitT * 2.8);
            this.hitJitterPhase += dt * 64;
        } else {
            this.hitTime = 0;
            this.hitFlash = Math.max(0, this.hitFlash - dt * 5.2);
        }
    }
}

export class ActorAnimController {
    readonly player = new ActorMotionState();
    readonly partner = new ActorMotionState();
    enemies: EnemyAnimState[] = [];
    footstepCues: FootstepCue[] = [];
    slideGhosts: SlideAfterimage[] = [];
    private ghostSpawnCd = 0;
    scavCycle = 0;
    prevScavX = 0;
    prevScavDepth = 0;
    scavSpeed = 0;
    scavMoving = false;
    dogCycle = 0;
    prevDogX = 0;
    prevDogDepth = 0;
    dogSpeed = 0;
    dogMoving = false;

    reset(p: Play): void {
        this.player.reset(p.player);
        this.partner.reset(p.partner);
        this.enemies = [];
        for (let i = 0; i < p.enemies.length; i++) {
            this.enemies.push(new EnemyAnimState(p.enemies[i], i, p.player.x));
        }
        this.footstepCues = [];
        this.slideGhosts = [];
        this.ghostSpawnCd = 0;
        this.scavCycle = 0;
        this.prevScavX = p.scavX;
        this.prevScavDepth = p.scavDepth;
        this.scavSpeed = 0;
        this.scavMoving = false;
        this.dogCycle = 0;
        this.prevDogX = p.dogX;
        this.prevDogDepth = p.dogDepth;
        this.dogSpeed = 0;
        this.dogMoving = false;
    }

    drainFootsteps(): FootstepCue[] {
        const out = this.footstepCues;
        this.footstepCues = [];
        return out;
    }

    /** 维护周戍滑铲暗靛叠影残影队列 */
    updateSlideGhosts(dt: number, a: Actor, active: boolean, progress: number): void {
        if (dt <= 0) {
            return;
        }
        if (active && progress >= 0.08 && progress <= 0.78) {
            this.ghostSpawnCd -= dt;
            if (this.ghostSpawnCd <= 0) {
                if (this.slideGhosts.length >= 4) {
                    this.slideGhosts.shift();
                }
                this.slideGhosts.push({
                    x: a.x,
                    y: a.y,
                    depth: a.depth,
                    facing: a.facing >= 0 ? 1 : -1,
                    progress,
                    life: 0.16,
                    maxLife: 0.16,
                });
                this.ghostSpawnCd = 0.040;
            }
        } else {
            this.ghostSpawnCd = 0;
        }
        let w = 0;
        for (let i = 0; i < this.slideGhosts.length; i++) {
            const g = this.slideGhosts[i];
            g.life -= dt;
            if (g.life > 0) {
                this.slideGhosts[w] = g;
                w += 1;
            }
        }
        this.slideGhosts.length = w;
    }

    updateEnemiesAndNpcs(dt: number, steps: number, p: Play): void {
        // 按 Enemy 对象引用增量同步动画状态：城门守点追加刷怪时完整保留已有敌兵与尸体的 deathTime/deathSlideX/facing，
        // 避免刷新波次瞬间整表清空重建导致场上尸体起立重播受击倒地动画；同时可自动识别数组重建或撤场。
        let needsSync = this.enemies.length !== p.enemies.length;
        if (!needsSync) {
            for (let i = 0; i < p.enemies.length; i++) {
                if (this.enemies[i].enemy !== p.enemies[i]) {
                    needsSync = true;
                    break;
                }
            }
        }
        if (needsSync) {
            const next: EnemyAnimState[] = [];
            for (let i = 0; i < p.enemies.length; i++) {
                const target = p.enemies[i];
                let existing: EnemyAnimState | undefined;
                if (i < this.enemies.length && this.enemies[i].enemy === target) {
                    existing = this.enemies[i];
                } else {
                    for (let j = 0; j < this.enemies.length; j++) {
                        if (this.enemies[j].enemy === target) {
                            existing = this.enemies[j];
                            break;
                        }
                    }
                }
                next.push(existing ?? new EnemyAnimState(target, i, p.player.x));
            }
            this.enemies = next;
        }
        if (dt <= 0) {
            return;
        }
        for (let i = 0; i < p.enemies.length; i++) {
            this.enemies[i].update(dt, steps, p.enemies[i], p.player.x, this.footstepCues);
        }

        if (steps > 0) {
            const simDt = steps * STEP;
            const sdx = p.scavX - this.prevScavX;
            const sdd = p.scavDepth - this.prevScavDepth;
            const scavDist = Math.sqrt(sdx * sdx + sdd * sdd);
            const scavMeasured = scavDist / Math.max(STEP, simDt);
            this.prevScavX = p.scavX;
            this.prevScavDepth = p.scavDepth;
            const scavBackend = Math.sqrt(p.scavVx * p.scavVx + p.scavDepthSpeed * p.scavDepthSpeed);
            if (scavMeasured > 280) {
                this.scavSpeed = 0;
                this.scavMoving = false;
            } else {
                const raw = Math.min(scavBackend, scavMeasured * 1.25 + 6);
                this.scavSpeed = this.scavSpeed + (raw - this.scavSpeed) * Math.min(1, simDt * 18);
                if (this.scavSpeed > 10) {
                    this.scavMoving = true;
                } else if (this.scavSpeed < 4) {
                    this.scavMoving = false;
                }
            }

            const ddx = p.dogX - this.prevDogX;
            const ddd = p.dogDepth - this.prevDogDepth;
            const dogDist = Math.sqrt(ddx * ddx + ddd * ddd);
            const dogMeasured = dogDist / Math.max(STEP, simDt);
            this.prevDogX = p.dogX;
            this.prevDogDepth = p.dogDepth;
            const dogBackend = Math.sqrt(p.dogVx * p.dogVx + p.dogDepthSpeed * p.dogDepthSpeed);
            if (dogMeasured > 340) {
                this.dogSpeed = 0;
                this.dogMoving = false;
            } else {
                const raw = Math.min(dogBackend, dogMeasured * 1.25 + 6);
                this.dogSpeed = this.dogSpeed + (raw - this.dogSpeed) * Math.min(1, simDt * 18);
                if (this.dogSpeed > 10) {
                    this.dogMoving = true;
                } else if (this.dogSpeed < 4) {
                    this.dogMoving = false;
                }
            }
        }
        if (this.scavMoving && this.scavSpeed > 0) {
            const stride = p.scavState === "chase" ? 56 : 44;
            this.scavCycle = (this.scavCycle + (this.scavSpeed * dt) / stride) % 1;
        }
        if (this.dogMoving && this.dogSpeed > 0) {
            const stride = p.dogState === "chase" ? 54 : 36;
            this.dogCycle = (this.dogCycle + (this.dogSpeed * dt) / stride) % 1;
        }
    }
}
