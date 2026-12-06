/**
 * 《向西守望》小满线全 3D 电影运镜导演与通用正交基投影器（xiaoman3d_camera.ts）。
 *
 * 核心能力：
 * 1. 支持任意 3D 机位 (eye, target, up) 的通用正交基 worldToScreen / screenToWorld，
 *    无论平跟、低角度桌下窥视、3/4 过肩叩门、45° 俯冲桌面写字、仰拍西窗或 24 秒城门透视展开，
 *    均保持数学严格互逆（0.000000 px 往返误差），保障投瓶/拾取零偏差；
 * 2. 平滑阻尼插值过渡 + 3D 创伤微震（叩门、砸铁盆、红布车落窝）+ 极轻呼吸微动（暂停严格冻结）；
 * 3. 按五房剧情阶段编排自然 3D 运镜，彻底消除生硬的 2D 闪切。
 */

import { Camera3D, Vec3, View } from "Dora";
import { GATE_COUNT_END, Play } from "Script/watch/play";
import { XIAOMAN_WORLD } from "Script/watch/rooms";
import { StageViewport } from "Script/watch/platform";
import { CameraDirector, WorldProjection, WorldProjectionResult } from "Script/watch/fe/camera";

export interface TowerCamCue {
    active: boolean;
    seqElapsed: number;
    doorOpenFrac: number;
    knockFlash: number;
}

export interface GateCamCue {
    active: boolean;
    morph: number;
    effectiveMorph: number;
    countTick: number;
    reunionPixelReturn: number;
    /** 门后断后闷声脉冲强度（0..1），驱动城门 3D 震动、火光闪灭与小满惊颤 */
    behindGateImpulse?: number;
    /** 门后是否已在第 12 声撞门后陷入彻底死寂 */
    behindGateSilent?: boolean;
}

export interface OutsideCamCue {
    clothMemoryT: number;
    latchOpenT: number;
}

export interface CinematicCamContext {
    tower: TowerCamCue;
    gate: GateCamCue;
    outside: OutsideCamCue;
}

function clamp(v: number, lo: number, hi: number): number {
    if (v < lo) return lo;
    if (v > hi) return hi;
    return v;
}

function clamp01(v: number): number {
    return clamp(v, 0, 1);
}

function smoothstep(e0: number, e1: number, x: number): number {
    const t = clamp01((x - e0) / Math.max(0.0001, e1 - e0));
    return t * t * (3 - 2 * t);
}

function lerp(a: number, b: number, t: number): number {
    return a + (b - a) * t;
}

export class Xiaoman3DCamera implements WorldProjection {
    readonly camera: Camera3D.Type;

    // 当前生效的 3D 相机位姿（米，glTF Y-up）
    private eyeX = 0;
    private eyeY = 1.6;
    private eyeZ = 4.2;
    private targetX = 0;
    private targetY = 0.8;
    private targetZ = 0;

    // 平滑前的理想目标，以及是否需要在切房/切分辨率首帧直接吸附
    private initialized = false;
    private lastRoom = "";
    private lastViewW = 0;
    private lastViewH = 0;
    private lastStageX = -1;
    private lastStageY = -1;
    private lastFullW = 0;
    private lastFullH = 0;
    private time = 0;

    // 3D 微震状态
    private shakeTrauma = 0;

    // 通用正交相机基（forward 指向视线方向，right 指向屏幕右，up 指向屏幕上）
    private fwdX = 0;
    private fwdY = 0;
    private fwdZ = -1;
    private rightX = 1;
    private rightY = 0;
    private rightZ = 0;
    private upX = 0;
    private upY = 1;
    private upZ = 0;

    private focal = 1;
    private stageX = 0;
    private stageY = 0;
    private fullW = 1280;
    private fullH = 720;
    private activeShotName = "follow";

    constructor(name: string = "xiaoman-cinematic") {
        this.camera = Camera3D(name);
    }

    reset(): void {
        this.initialized = false;
        this.lastRoom = "";
        this.shakeTrauma = 0;
    }

    addShake(amount: number): void {
        this.shakeTrauma = Math.min(1.0, this.shakeTrauma + amount);
    }

    getEye(): { x: number; y: number; z: number } {
        return { x: this.eyeX, y: this.eyeY, z: this.eyeZ };
    }

    getTarget(): { x: number; y: number; z: number } {
        return { x: this.targetX, y: this.targetY, z: this.targetZ };
    }

    getShotName(): string {
        return this.activeShotName;
    }

    update(
        p: Play,
        cam: CameraDirector,
        dt: number,
        w: number,
        h: number,
        vp: StageViewport,
        cue: CinematicCamContext,
    ): void {
        const paused = p.paused || dt <= 0;
        const safeDt = paused ? 0 : Math.min(0.05, dt);
        if (!paused) {
            this.time += safeDt;
            this.shakeTrauma = Math.max(0, this.shakeTrauma - safeDt * 2.6);
        }

        this.fullW = vp.fullW > 0 ? vp.fullW : View.size.width;
        this.fullH = vp.fullH > 0 ? vp.fullH : View.size.height;
        this.stageX = vp.stageX;
        this.stageY = vp.stageY;
        this.focal = this.fullH / (2 * Math.tan(View.fieldOfView * Math.PI / 360));

        const stageAspect = w / Math.max(1, h);
        const aspectComp = stageAspect < (16 / 9)
            ? clamp(stageAspect / (16 / 9), 0.82, 1.0)
            : 1.0;
        // 风台转景的远距机位按标准 16:9 编排：铺满 4:3 / 近方形折叠屏时最多再拉远 ~6%，
        // 避免 1/aspectComp 把相机推到风台模型边界外露出清屏底色（fill 审计 FAIL-2）。
        const gateDistComp = Math.max(0.94, aspectComp);
        const viewScale = this.fullH / Math.max(1, h);

        // 1. 计算房间默认跟随基线 (desEye, desTarget)（统一在标准 16:9 距离空间编排，随后沿视线向量等比缩放）
        const roomKey = p.room.key;
        const ox = p.ox / 100;
        const px = p.player.x / 100;
        const py = p.player.y / 100;
        const pz = -p.player.depth / 100;

        let baseDist = roomKey === "village" ? 3.85 : (roomKey === "tower" ? 4.00 : 4.22);
        let riseRatio = roomKey === "village" ? 0.22 : (roomKey === "tower" ? 0.22 : 0.27);
        let baseTargetY = roomKey === "village" ? 0.66 : 0.82;
        if (roomKey === "xiaoman_journey") {
            // 无缝大世界全程平滑过渡机位基线（城外 4.22 -> 空村 3.85 -> 密林 4.22 -> 北塔 4.00）
            const wVillage = smoothstep(17.20, 20.40, px) * (1 - smoothstep(27.80, 30.40, px));
            const wTower = smoothstep(49.20, 52.00, px);
            baseDist = lerp(lerp(4.22, 3.85, wVillage), 4.00, wTower);
            riseRatio = lerp(lerp(0.27, 0.22, wVillage), 0.22, wTower);
            baseTargetY = lerp(lerp(0.82, 0.66, wVillage), 0.82, wTower);

            // 城外低拱 (6.05..8.75) 下层压低俯角直视铁栓与蹲姿小满
            const outOx = XIAOMAN_WORLD.outsideOffset / 100;
            const lowerArchZone = (1 - smoothstep(0.30, 0.72, py))
                * smoothstep(outOx + 1.85, outOx + 2.45, px)
                * (1 - smoothstep(outOx + 3.95, outOx + 4.55, px));
            const onUpper = smoothstep(0.35, 0.80, py) * (1 - smoothstep(10.0, 11.2, px));
            if (lowerArchZone > 0.001 || onUpper > 0.001) {
                riseRatio = lerp(lerp(riseRatio, 0.16, lowerArchZone), 0.27, onUpper);
                baseTargetY = lerp(lerp(baseTargetY, 0.66, lowerArchZone), 0.82, onUpper);
            }
            // 右院墙底砖拱暗渠涵洞 (27.20..29.00) 贴低机位直透 1.80m 涵洞，0% 遮挡
            const culvertZone = smoothstep(26.60, 27.15, px) * (1 - smoothstep(29.05, 29.65, px));
            if (culvertZone > 0.001) {
                baseDist = lerp(baseDist, 3.40, culvertZone);
                riseRatio = lerp(riseRatio, 0.15, culvertZone);
                baseTargetY = lerp(baseTargetY, 0.54, culvertZone);
            }
            // 森林树根窄洞 (33.80..34.60) 蹲行压低俯角
            if (p.player.crouch) {
                const forOx = XIAOMAN_WORLD.forestOffset / 100;
                const burrowZone = smoothstep(forOx + 2.40, forOx + 2.95, px)
                    * (1 - smoothstep(forOx + 3.85, forOx + 4.40, px));
                if (burrowZone > 0.001) {
                    riseRatio = lerp(riseRatio, 0.17, burrowZone);
                    baseTargetY = lerp(baseTargetY, 0.66, burrowZone);
                }
            }
        } else if (roomKey === "outside") {
            // 上层栈台保持高 3/4 俯角越过 10cm 车档清晰看车与小满；下层临近低拱 (2.8..3.6) 时平滑压低机位直视拱内铁栓与蹲姿小满
            const lowerArchZone = (1 - smoothstep(0.30, 0.72, py))
                * smoothstep(ox + 1.85, ox + 2.45, px)
                * (1 - smoothstep(ox + 3.95, ox + 4.55, px));
            const onUpper = smoothstep(0.35, 0.80, py);
            riseRatio = lerp(lerp(0.25, 0.16, lowerArchZone), 0.27, onUpper);
            baseTargetY = lerp(lerp(0.80, 0.66, lowerArchZone), 0.82, onUpper);
        } else if (roomKey === "forest" && p.player.crouch) {
            // 森林蹲钻树根窄洞 (3.0..3.8) 时平滑压低俯角，直视古松盘根拱下小满身影
            const burrowZone = smoothstep(ox + 2.40, ox + 2.95, px)
                * (1 - smoothstep(ox + 3.85, ox + 4.40, px));
            riseRatio = lerp(0.27, 0.17, burrowZone);
            baseTargetY = lerp(0.82, 0.66, burrowZone);
        }
        const baseDistScaled = baseDist / (Math.max(0.5, cam.zoom) * aspectComp);
        const baseRise = baseDistScaled * riseRatio;

        let desTx = cam.x / 100;
        let desTy = baseTargetY + (cam.y - 82) * 0.0045;
        // 镜头深度轻度跟随小满前后纵深（0.0012）：走到近侧物理边界时脚底自然临近屏底沿，同时保持严格互逆投影
        let desTz = pz * 0.12;
        let desEx = desTx;
        let desEy = desTy + baseRise;
        let desEz = desTz + baseDistScaled;
        let smoothRate = 6.5;
        let breathAmp = 0.008;
        this.activeShotName = "follow";

        // 2. 分房 3D 电影运镜编排（纯 16:9 基线坐标，避免单轴乘 viewScale 破坏俯仰与 3/4 过肩角度）
        if (roomKey === "xiaoman_journey") {
            const outOx = XIAOMAN_WORLD.outsideOffset / 100;
            const forOx = XIAOMAN_WORLD.forestOffset / 100;
            const towOx = XIAOMAN_WORLD.towerOffset / 100;
            const doorX = XIAOMAN_WORLD.towerDoorX / 100;
            const phase = p.phase;

            if (px >= XIAOMAN_WORLD.towerApproachX / 100 || phase.indexOf("tower-") === 0) {
                const openF = clamp01(cue.tower.doorOpenFrac);
                const seq = cue.tower.seqElapsed;
                if (phase === "tower-wait" && !p.towerDoorOpen) {
                    const nearDoor = smoothstep(doorX - 1.40, doorX - 0.15, px);
                    desTx = lerp(desTx, doorX + 0.08, nearDoor * 0.55);
                    desTy = lerp(desTy, 0.64, nearDoor);
                    desTz = lerp(desTz, -0.05, nearDoor);
                    desEx = desTx;
                    desEy = lerp(desEy, 1.08, nearDoor);
                    desEz = lerp(desEz, 3.10, nearDoor);
                    smoothRate = 4.8;
                    breathAmp = 0;
                    this.activeShotName = "tower-porch";
                } else if (phase === "tower-knock") {
                    desTx = doorX - 0.02;
                    desTy = 0.48;
                    desTz = -0.02;
                    desEx = doorX - 0.78;
                    desEy = 0.84;
                    desEz = 1.68;
                    smoothRate = 5.4;
                    breathAmp = 0.004;
                    this.activeShotName = "tower-knock-ots";
                } else if (phase === "tower-enter") {
                    const across = smoothstep(doorX - 0.10, doorX + 1.15, px);
                    const sweep = Math.max(openF * 0.55, across);
                    desTx = lerp(doorX + 0.35, towOx + 5.72, sweep);
                    desTy = lerp(0.58, 0.64, sweep);
                    desTz = lerp(-0.08, -0.14, sweep);
                    desEx = lerp(doorX - 0.72, towOx + 5.42, sweep);
                    desEy = lerp(1.04, 1.32, sweep);
                    desEz = lerp(2.15, 3.10, sweep);
                    smoothRate = 3.8;
                    this.activeShotName = "tower-enter";
                } else if (phase === "tower-desk") {
                    const holdF = clamp01(p.deskHold / 36);
                    desTx = lerp(towOx + 5.95, towOx + 6.02, holdF);
                    desTy = lerp(0.54, 0.44, holdF);
                    desTz = lerp(-0.06, -0.02, holdF);
                    desEx = lerp(towOx + 5.62, towOx + 5.76, holdF);
                    desEy = lerp(1.06, 0.96, holdF);
                    desEz = lerp(2.45, 1.78, holdF);
                    smoothRate = 4.2;
                    this.activeShotName = "tower-desk";
                } else if (phase === "tower-given" || phase === "tower-end") {
                    const diveT = smoothstep(0.6, 2.25, seq);
                    const bowlPan = smoothstep(4.25, 5.10, seq);
                    const windowTilt = smoothstep(5.15, 7.25, seq);

                    const ax = towOx + 5.76, ay = 0.96, az = 1.78;
                    const atx = towOx + 6.02, aty = 0.44, atz = -0.02;

                    const bx = towOx + 6.02 + bowlPan * 0.14;
                    const by = 0.88;
                    const bz = 0.46;
                    const btx = towOx + 6.02 + bowlPan * 0.08;
                    const bty = 0.34;
                    const btz = -0.03;

                    const cx = towOx + 5.44;
                    const cy = 0.78;
                    const cz = 1.54;
                    const ctx = towOx + 6.30;
                    const cty = 0.78;
                    const ctz = -0.66;

                    const midEx = lerp(ax, bx, diveT);
                    const midEy = lerp(ay, by, diveT);
                    const midEz = lerp(az, bz, diveT);
                    const midTx = lerp(atx, btx, diveT);
                    const midTy = lerp(aty, bty, diveT);
                    const midTz = lerp(atz, btz, diveT);

                    desEx = lerp(midEx, cx, windowTilt);
                    desEy = lerp(midEy, cy, windowTilt);
                    desEz = lerp(midEz, cz, windowTilt);
                    desTx = lerp(midTx, ctx, windowTilt);
                    desTy = lerp(midTy, cty, windowTilt);
                    desTz = lerp(midTz, ctz, windowTilt);

                    smoothRate = 3.0;
                    breathAmp = 0.003;
                    this.activeShotName = windowTilt > 0.25 ? "tower-west-window" : (diveT > 0.25 ? "tower-desk-write" : "tower-handover");
                }
            } else if (px < 17.0) {
                const mem = clamp01(cue.outside.clothMemoryT);
                if (mem > 0.01) {
                    const memW = Math.sin(mem * Math.PI);
                    const clothX = p.cartAxle / 100 - 0.28;
                    const clothY = (p.room.cart.baseY + 26) / 100;
                    desTx = lerp(desTx, clothX, memW * 0.42);
                    desTy = lerp(desTy, clothY + 0.16, memW * 0.38);
                    desEx = lerp(desEx, clothX - 0.35, memW * 0.35);
                    desEy = lerp(desEy, clothY + 0.56, memW * 0.35);
                    desEz = lerp(desEz, 2.85, memW * 0.40);
                    this.activeShotName = "outside-cloth";
                } else if (cue.outside.latchOpenT > 0.01 && cue.outside.latchOpenT < 1.0) {
                    const lw = Math.sin(cue.outside.latchOpenT * Math.PI);
                    desTx = lerp(desTx, outOx + 3.20, lw * 0.45);
                    desTy = lerp(desTy, 0.56, lw * 0.35);
                    desEy = lerp(desEy, 1.28, lw * 0.45);
                    desEz = lerp(desEz, 3.65, lw * 0.25);
                    this.activeShotName = "outside-latch";
                }
            } else if (px >= 19.0 && px <= 29.45) {
                breathAmp = 0;
                const underTable = p.player.crouch
                    && p.player.x >= XIAOMAN_WORLD.villageTableX0 - 18
                    && p.player.x <= XIAOMAN_WORLD.villageTableX1 + 16;
                const inCulvertCam = px >= 26.85 && px <= 29.35 && !(p.hasBottle && p.aimHold > 0);
                if (underTable) {
                    const lookAhead = p.scavX > p.player.x ? 0.42 : -0.22;
                    desTx = px + lookAhead;
                    desTy = 0.42;
                    desTz = lerp(pz, -0.06, 0.45);
                    desEx = desTx;
                    desEy = 0.62;
                    desEz = 3.15;
                    smoothRate = 4.6;
                    this.activeShotName = "village-undertable";
                } else if (p.hasBottle && p.aimHold > 0) {
                    desEx = desTx;
                    smoothRate = 6.0;
                    this.activeShotName = "village-aim";
                } else if (inCulvertCam) {
                    const cw = smoothstep(26.85, 27.30, px) * (1 - smoothstep(28.85, 29.35, px));
                    desTx = lerp(desTx, px + p.player.facing * 0.28, cw * 0.72);
                    desTy = lerp(desTy, 0.46, cw * 0.75);
                    desTz = lerp(desTz, -0.10, cw * 0.50);
                    desEx = desTx;
                    desEy = lerp(desEy, 0.84, cw * 0.75);
                    desEz = lerp(desEz, 3.18 / aspectComp, cw * 0.65);
                    smoothRate = 5.2;
                    this.activeShotName = "journey-culvert";
                }
            } else if (px >= 41.80 && px <= 49.00) {
                const creekSpot = smoothstep(forOx + 11.40, forOx + 12.35, px)
                    * (1 - smoothstep(forOx + 12.80, forOx + 13.50, px));
                // 走上溪岸 (43.80..46.00) 拨枝仰拍远方真实 2 层北塔与西窗暖灯，随后在上山青石道 (46.20..48.60) 丝滑回到平跟！
                const bankReveal = smoothstep(forOx + 13.00, forOx + 14.55, px)
                    * (1 - smoothstep(46.30, 48.60, px));
                if (bankReveal > 0.02) {
                    const revealDist = 4.55 / aspectComp;
                    desTx = lerp(desTx, px + 2.65, bankReveal * 0.68);
                    desTy = lerp(desTy, 1.56, bankReveal * 0.80);
                    desTz = lerp(desTz, -0.75, bankReveal * 0.55);
                    desEx = lerp(desEx, px - 0.55, bankReveal * 0.65);
                    desEy = lerp(desEy, 0.86, bankReveal * 0.72);
                    desEz = lerp(desEz, revealDist, bankReveal * 0.68);
                    smoothRate = 3.2;
                    this.activeShotName = "forest-tower-reveal";
                } else if (creekSpot > 0.02) {
                    desTx = lerp(desTx, forOx + 12.20, creekSpot * 0.45);
                    desTy = lerp(desTy, 0.56, creekSpot * 0.45);
                    desEy = lerp(desEy, 1.62, creekSpot * 0.35);
                    desEz = lerp(desEz, 3.65, creekSpot * 0.38);
                    smoothRate = 4.0;
                    this.activeShotName = "forest-creek";
                }
            }
        } else if (roomKey === "outside") {
            // 城外红布记忆温柔偏镜（非阻塞，玩家仍可自由拉车）+ 落窝铁栓回望
            const mem = clamp01(cue.outside.clothMemoryT);
            if (mem > 0.01) {
                const memW = Math.sin(mem * Math.PI);
                const clothX = p.cartAxle / 100 - 0.28;
                const clothY = (p.room.cart.baseY + 26) / 100;
                desTx = lerp(desTx, clothX, memW * 0.42);
                desTy = lerp(desTy, clothY + 0.16, memW * 0.38);
                desEx = lerp(desEx, clothX - 0.35, memW * 0.35);
                desEy = lerp(desEy, clothY + 0.56, memW * 0.35);
                desEz = lerp(desEz, 2.85, memW * 0.40);
                this.activeShotName = "outside-cloth";
            } else if (cue.outside.latchOpenT > 0.01 && cue.outside.latchOpenT < 1.0) {
                const lw = Math.sin(cue.outside.latchOpenT * Math.PI);
                desTx = lerp(desTx, ox + 3.20, lw * 0.45);
                desTy = lerp(desTy, 0.56, lw * 0.35);
                desEy = lerp(desEy, 1.28, lw * 0.45);
                desEz = lerp(desEz, 3.65, lw * 0.25);
                this.activeShotName = "outside-latch";
            }
        } else if (roomKey === "village") {
            // 桌下躲避低机位窥视：蹲伏在桌下 (304..416) 时压低相机贴近地面透过桌腿望向拾荒者靴底与铁盆；
            // 保持 eye.x === target.x 与瞄准稳镜，确保全分辨率投瓶光标 0.000000 px 零漂移！
            const underTable = p.player.crouch && p.player.x >= p.ox + 286 && p.player.x <= p.ox + 432;
            breathAmp = 0;
            if (underTable) {
                const lookAhead = p.scavX > p.player.x ? 0.42 : -0.22;
                desTx = px + lookAhead;
                desTy = 0.42;
                desTz = lerp(pz, -0.06, 0.45);
                desEx = desTx;
                desEy = 0.62;
                desEz = 3.15;
                smoothRate = 4.6;
                this.activeShotName = "village-undertable";
            } else if (p.hasBottle && p.aimHold > 0) {
                desEx = desTx;
                smoothRate = 6.0;
                this.activeShotName = "village-aim";
            }
        } else if (roomKey === "forest") {
            // 溪湾水灯低凝视 -> 走上溪岸 (1310..1500) 时随松枝拨开，平滑拉远并仰拍远方 3D 北塔与暖灯！
            const creekSpot = smoothstep(p.ox + 1140, p.ox + 1235, p.player.x)
                * (1 - smoothstep(p.ox + 1280, p.ox + 1350, p.player.x));
            const bankReveal = smoothstep(p.ox + 1300, p.ox + 1465, p.player.x);
            if (bankReveal > 0.02) {
                const revealDist = 4.65 / aspectComp;
                desTx = lerp(desTx, ox + 14.30, bankReveal * 0.72);
                desTy = lerp(desTy, 1.48, bankReveal * 0.82);
                desTz = lerp(desTz, -0.95, bankReveal * 0.65);
                desEx = lerp(desEx, ox + 13.05, bankReveal * 0.70);
                desEy = lerp(desEy, 0.78, bankReveal * 0.75); // 压低机位形成戏剧化仰角，透过松林景窗直望远方 3D 北塔！
                desEz = lerp(desEz, revealDist, bankReveal * 0.72);
                smoothRate = 3.2;
                this.activeShotName = "forest-tower-reveal";
            } else if (creekSpot > 0.02) {
                desTx = lerp(desTx, ox + 12.20, creekSpot * 0.45);
                desTy = lerp(desTy, 0.56, creekSpot * 0.45);
                desEy = lerp(desEy, 1.62, creekSpot * 0.35);
                desEz = lerp(desEz, 3.65, creekSpot * 0.38);
                smoothRate = 4.0;
                this.activeShotName = "forest-creek";
            }
        } else if (roomKey === "tower") {
            const doorX = (p.room.story?.tower?.doorX ?? p.ox + 445) / 100;
            const phase = p.phase;
            const openF = clamp01(cue.tower.doorOpenFrac);
            const seq = cue.tower.seqElapsed;

            if (phase === "tower-wait" && !p.towerDoorOpen) {
                // 门廊步行接近：保持零偏航稳跟，待按下 E 叩门瞬间再平滑拉入 3/4 过肩特写
                const nearDoor = smoothstep(doorX - 0.90, doorX - 0.15, px);
                desTx = lerp((px + doorX) * 0.5, doorX + 0.08, nearDoor * 0.55);
                desTy = lerp(0.76, 0.64, nearDoor);
                desTz = lerp(0, -0.05, nearDoor);
                desEx = desTx;
                desEy = lerp(1.42, 1.08, nearDoor);
                desEz = lerp(3.85, 3.10, nearDoor);
                smoothRate = 4.8;
                breathAmp = 0;
                this.activeShotName = "tower-porch";
            } else if (phase === "tower-knock") {
                // 第一幕：3/4 过肩叩门特写！站在小满左后上方清晰收入小满举手叩门、整扇厚木门、黄铜门环与门缝暖光
                desTx = doorX - 0.02;
                desTy = 0.48;
                desTz = -0.02;
                desEx = doorX - 0.78;
                desEy = 0.84;
                desEz = 1.68;
                smoothRate = 5.4;
                breathAmp = 0.004;
                this.activeShotName = "tower-knock-ots";
            } else if (phase === "tower-enter") {
                // 门扇向室内平开：镜头丝滑推进并横向舒展进温暖的值夜室，把门内守卒提灯、小满跨门槛与值夜桌一镜收入
                const across = smoothstep(doorX - 0.10, doorX + 1.15, px);
                const sweep = Math.max(openF * 0.55, across);
                desTx = lerp(doorX + 0.35, ox + 5.72, sweep);
                desTy = lerp(0.58, 0.64, sweep);
                desTz = lerp(-0.08, -0.14, sweep);
                desEx = lerp(doorX - 0.72, ox + 5.42, sweep);
                desEy = lerp(1.04, 1.32, sweep);
                desEz = lerp(2.15, 3.10, sweep);
                smoothRate = 3.8;
                this.activeShotName = "tower-enter";
            } else if (phase === "tower-desk") {
                // 值夜桌前长按交物：镜头随 deskHold 温柔推近值夜桌与登记簿
                const holdF = clamp01(p.deskHold / 36);
                desTx = lerp(ox + 5.95, ox + 6.02, holdF);
                desTy = lerp(0.54, 0.44, holdF);
                desTz = lerp(-0.06, -0.02, holdF);
                desEx = lerp(ox + 5.62, ox + 5.76, holdF);
                desEy = lerp(1.06, 0.96, holdF);
                desEz = lerp(2.45, 1.78, holdF);
                smoothRate = 4.2;
                this.activeShotName = "tower-desk";
            } else if (phase === "tower-given" || phase === "tower-end") {
                // 第二 & 第三幕连续一镜到底（全程真 3D 运镜，零平面切换！）：
                // 0.0s..2.2s：从桌前侧景优雅弧线俯冲到实体 3D 桌面与宣纸登记簿上；
                // 2.2s..4.8s：俯角近景看 3D 毛笔在桌面 Surface3D 宣纸上落墨写第一行、第二行悬笔、热粥碗推上案沿；
                // 5.1s..7.4s：随守卒把 3D 暖灯提上西窗台，镜头丝滑微退并优雅仰摇，把前景留白第二行/热碗与背景西窗暖灯/月夜远山收进同一 3D 画面！
                const diveT = smoothstep(0.6, 2.25, seq);
                const bowlPan = smoothstep(4.25, 5.10, seq);
                const windowTilt = smoothstep(5.15, 7.25, seq);

                // Phase A: 交物入镜位
                const ax = ox + 5.76, ay = 0.96, az = 1.78;
                const atx = ox + 6.02, aty = 0.44, atz = -0.02;

                // Phase B: 俯冲桌面写字英雄机位（正对平铺在 3D ledger 上的高分 Surface3D 宣纸、3D 竹杆毛笔与针套指南针！）
                const bx = ox + 6.02 + bowlPan * 0.14;
                const by = 0.88;
                const bz = 0.46;
                const btx = ox + 6.02 + bowlPan * 0.08;
                const bty = 0.34;
                const btz = -0.03;

                // Phase C: 西窗留灯终镜仰摇机位（同时框住左前景小满、中前景留白宣纸、右前景热粥碗与背景开孔西窗暖灯！）
                const cx = ox + 5.44;
                const cy = 0.78;
                const cz = 1.54;
                const ctx = ox + 6.30;
                const cty = 0.78;
                const ctz = -0.66;

                const midEx = lerp(ax, bx, diveT);
                const midEy = lerp(ay, by, diveT);
                const midEz = lerp(az, bz, diveT);
                const midTx = lerp(atx, btx, diveT);
                const midTy = lerp(aty, bty, diveT);
                const midTz = lerp(atz, btz, diveT);

                desEx = lerp(midEx, cx, windowTilt);
                desEy = lerp(midEy, cy, windowTilt);
                desEz = lerp(midEz, cz, windowTilt);
                desTx = lerp(midTx, ctx, windowTilt);
                desTy = lerp(midTy, cty, windowTilt);
                desTz = lerp(midTz, ctz, windowTilt);

                smoothRate = 3.0;
                breathAmp = 0.003;
                this.activeShotName = windowTilt > 0.25 ? "tower-west-window" : (diveT > 0.25 ? "tower-desk-write" : "tower-handover");
            }
        } else if (roomKey === "gate" || roomKey === "city_night") {
            // 城门风台 24 秒真 3D 透视展开运镜：
            // 0s（扁平长焦侧视，贴近像素城门构图）→ 12s（透视展开，悬挑木栈道掠过下沉石阶）
            // → 18s–21s（略推近贴耳听门板与寒夜白气）→ 24s（舒展望向红布木桩与远方 3D 北塔微灯）
            const doorX = (p.room.story?.gate?.doorX ?? p.ox + 860) / 100;
            const m = clamp01(cue.gate.effectiveMorph);
            const tick = cue.gate.countTick;

            if (p.phase === "gate-walk") {
                // 女主线数满二十后开始自由迈步：无缝切入自然 3D 跟随镜头，衔接城外 outside
                desTx = Math.max(doorX + 0.75, px + 0.55);
                desTy = 0.78;
                desTz = pz * 0.35;
                desEx = desTx - 0.25;
                desEy = 1.56;
                desEz = 4.05 / gateDistComp;
                smoothRate = 3.4;
                this.activeShotName = "gate-walk";
            } else {
                const reveal = smoothstep(0.0, 1.0, m);
                const earPush = p.phase === "gate-count"
                    ? smoothstep(1020, 1140, tick) * (1 - smoothstep(1320, GATE_COUNT_END, tick))
                    : 0;
                const reunionLift = clamp01(cue.gate.reunionPixelReturn);

                // 0s 扁平远距机位 -> 24s 立体斜向 3D 风台机位
                const flatDist = 6.80 / gateDistComp;
                const deepDist = 3.85 / gateDistComp;

                desTx = lerp(doorX + 0.52, doorX + 1.08, reveal) - earPush * 0.42 - reunionLift * 0.35;
                desTy = lerp(0.76, 0.72, reveal) - earPush * 0.14 + reunionLift * 0.22;
                desTz = lerp(0.0, -0.22, reveal) + earPush * 0.14;

                desEx = lerp(doorX + 0.52, doorX + 0.22, reveal) - earPush * 0.22;
                desEy = lerp(0.92, 1.38, reveal) - earPush * 0.36 + reunionLift * 0.16;
                desEz = lerp(flatDist, deepDist, reveal) - earPush * 1.15 + reunionLift * 1.85;

                smoothRate = p.phase === "gate-count" ? 3.2 : 4.5;
                breathAmp = (1 - reunionLift) * 0.008;
                this.activeShotName = earPush > 0.25 ? "gate-ear-listen" : "gate-24s-morph";
            }
        }

        // 3. 沿视线向量等比缩放 + 光学轴精确倾角偏心补偿：
        //    - 保持俯角/3/4 过肩角与舞台内物理投影高度完全不变（全屏 16:9 时恒等变换）；
        //    - 通过旋转视线方向而非下压 eyeY 对准偏心舞台，杜绝竖屏相机穿入 3D 地板下方；
        //    - worldToScreen / screenToWorld 仍基于最终 (finalEye, finalTarget) 正交基，保持 0.000000 px 严格互逆。
        const dxPx = (vp.stageX + w * 0.5) - this.fullW * 0.5;
        const dyPx = (vp.stageY + h * 0.5) - this.fullH * 0.5;
        const uOff = dxPx / Math.max(1, this.focal);
        const vOff = dyPx / Math.max(1, this.focal);
        const tiltNorm = Math.sqrt(1 + uOff * uOff + vOff * vOff);
        const rayScale = viewScale * tiltNorm;
        const baseEyeY = desEy;
        if (Math.abs(rayScale - 1) > 0.0001) {
            desEx = desTx + (desEx - desTx) * rayScale;
            desEy = desTy + (desEy - desTy) * rayScale;
            desEz = desTz + (desEz - desTz) * rayScale;
            // 仰拍低机位（如 forest-tower-reveal）在竖屏拉远时保底留出离地净空，防止钻入地面下方
            const minEyeY = Math.min(baseEyeY, 0.24);
            if (desEy < minEyeY) {
                desEy = minEyeY;
            }
        }

        if (Math.abs(uOff) > 0.00001 || Math.abs(vOff) > 0.00001) {
            const vx = desTx - desEx;
            const vy = desTy - desEy;
            const vz = desTz - desEz;
            const distLen = Math.max(0.1, Math.sqrt(vx * vx + vy * vy + vz * vz));
            const f0x = vx / distLen;
            const f0y = vy / distLen;
            const f0z = vz / distLen;
            const hLen = Math.sqrt(f0x * f0x + f0z * f0z);
            const h0x = hLen < 0.0001 ? 0 : f0x / hLen;
            const h0z = hLen < 0.0001 ? -1 : f0z / hLen;
            const r0x = -h0z;
            const r0z = h0x;

            const vNorm = Math.sqrt(1 + vOff * vOff);
            const sinP0 = clamp(f0y, -0.98, 0.98);
            const rhs = clamp((sinP0 * tiltNorm) / vNorm, -0.98, 0.98);
            const phiP = Math.asin(rhs) - Math.atan(vOff);
            const cosP = Math.cos(phiP);
            const sinP = Math.sin(phiP);

            const aCoef = cosP - vOff * sinP;
            const bCoef = uOff;
            const abLen = Math.max(0.0001, Math.sqrt(aCoef * aCoef + bCoef * bCoef));
            const hpx = (aCoef * h0x - bCoef * r0x) / abLen;
            const hpz = (aCoef * h0z - bCoef * r0z) / abLen;

            desTx = desEx + cosP * hpx * distLen;
            desTy = desEy + sinP * distLen;
            desTz = desEz + cosP * hpz * distLen;
        }

        // 4. 切房或视口几何变化（含舞台尺寸、偏心偏移或全屏尺寸切换）首帧立即吸附，避免滞后或穿墙；
        //    特例：从 city_night 城门外 gate-walk (x=66.70) 无缝步入 xiaoman_journey 栈道 (x=1.70) 时仅平移 X 坐标 65.00m，实现 0 跳帧一镜衔接！
        const viewChanged = w !== this.lastViewW
            || h !== this.lastViewH
            || vp.stageX !== this.lastStageX
            || vp.stageY !== this.lastStageY
            || this.fullW !== this.lastFullW
            || this.fullH !== this.lastFullH;
        const seamlessGateHandoff = this.initialized
            && !viewChanged
            && this.lastRoom === "city_night"
            && roomKey === "xiaoman_journey"
            && px < 3.60;
        const roomChanged = !this.initialized || (this.lastRoom !== roomKey && !seamlessGateHandoff) || viewChanged;
        if (seamlessGateHandoff) {
            const shiftX = (6540 - XIAOMAN_WORLD.gateDoorX) / 100;
            this.eyeX -= shiftX;
            this.targetX -= shiftX;
            this.lastRoom = roomKey;
        }
        if (roomChanged) {
            this.eyeX = desEx;
            this.eyeY = desEy;
            this.eyeZ = desEz;
            this.targetX = desTx;
            this.targetY = desTy;
            this.targetZ = desTz;
            this.initialized = true;
            this.lastRoom = roomKey;
            this.lastViewW = w;
            this.lastViewH = h;
            this.lastStageX = vp.stageX;
            this.lastStageY = vp.stageY;
            this.lastFullW = this.fullW;
            this.lastFullH = this.fullH;
        } else if (!paused) {
            const alpha = 1 - Math.exp(-smoothRate * safeDt);
            this.eyeX = lerp(this.eyeX, desEx, alpha);
            this.eyeY = lerp(this.eyeY, desEy, alpha);
            this.eyeZ = lerp(this.eyeZ, desEz, alpha);
            this.targetX = lerp(this.targetX, desTx, alpha);
            this.targetY = lerp(this.targetY, desTy, alpha);
            this.targetZ = lerp(this.targetZ, desTz, alpha);
        }

        // 5. 叠加极微手持呼吸与创伤微震（暂停/瞄准时严格静止；保持水平位移同步不引入额外偏航）
        const activeBreath = (paused || p.aimHold > 0) ? 0 : breathAmp;
        const shakeMag = this.shakeTrauma * this.shakeTrauma * 0.045;
        const sx = (shakeMag > 0.0001 ? Math.sin(this.time * 57) * shakeMag : 0)
            + Math.sin(this.time * 0.95) * activeBreath;
        const sy = (shakeMag > 0.0001 ? Math.cos(this.time * 63) * shakeMag * 0.8 : 0)
            + Math.cos(this.time * 1.35) * activeBreath * 0.7;

        const finalEx = this.eyeX + sx;
        const finalEy = this.eyeY + sy;
        const finalEz = this.eyeZ;
        const finalTx = this.targetX + sx;
        const finalTy = this.targetY + sy * 0.65;
        const finalTz = this.targetZ;

        // 6. 构建严格正交 3D 相机基，确保 worldToScreen / screenToWorld 零误差互逆
        let fx = finalTx - finalEx;
        let fy = finalTy - finalEy;
        let fz = finalTz - finalEz;
        const fl = Math.max(0.0001, Math.sqrt(fx * fx + fy * fy + fz * fz));
        fx /= fl;
        fy /= fl;
        fz /= fl;

        // right = normalize(cross(forward, (0, 1, 0))) = normalize((-fz, 0, fx))
        let rx = -fz;
        let ry = 0;
        let rz = fx;
        const rl = Math.sqrt(rx * rx + rz * rz);
        if (rl < 0.0001) {
            rx = 1;
            ry = 0;
            rz = 0;
        } else {
            rx /= rl;
            rz /= rl;
        }

        // up = cross(right, forward)
        const ux = ry * fz - rz * fy;
        const uy = rz * fx - rx * fz;
        const uz = rx * fy - ry * fx;

        this.fwdX = fx;
        this.fwdY = fy;
        this.fwdZ = fz;
        this.rightX = rx;
        this.rightY = ry;
        this.rightZ = rz;
        this.upX = ux;
        this.upY = uy;
        this.upZ = uz;

        // 保存最终应用给引擎的精确坐标用于互逆投影
        this.appliedEyeX = finalEx;
        this.appliedEyeY = finalEy;
        this.appliedEyeZ = finalEz;

        this.camera.lookAt(Vec3(finalEx, finalEy, finalEz), Vec3(finalTx, finalTy, finalTz));
    }

    private appliedEyeX = 0;
    private appliedEyeY = 1.6;
    private appliedEyeZ = 4.2;

    worldToScreen(x: number, y: number, depth: number = 0): { x: number; y: number } {
        const dx = x / 100 - this.appliedEyeX;
        const dy = y / 100 - this.appliedEyeY;
        const dz = -depth / 100 - this.appliedEyeZ;
        const zCam = Math.max(0.05, dx * this.fwdX + dy * this.fwdY + dz * this.fwdZ);
        const xCam = dx * this.rightX + dy * this.rightY + dz * this.rightZ;
        const yCam = dx * this.upX + dy * this.upY + dz * this.upZ;
        return {
            x: this.fullW / 2 + (xCam * this.focal) / zCam - this.stageX,
            y: this.fullH / 2 + (yCam * this.focal) / zCam - this.stageY,
        };
    }

    worldToScreenEx(x: number, y: number, depth: number = 0): WorldProjectionResult {
        const dx = x / 100 - this.appliedEyeX;
        const dy = y / 100 - this.appliedEyeY;
        const dz = -depth / 100 - this.appliedEyeZ;
        const rawZ = dx * this.fwdX + dy * this.fwdY + dz * this.fwdZ;
        const inFront = rawZ > 0.05;
        const zCam = Math.max(0.05, rawZ);
        const xCam = dx * this.rightX + dy * this.rightY + dz * this.rightZ;
        const yCam = dx * this.upX + dy * this.upY + dz * this.upZ;
        const sx = this.fullW / 2 + (xCam * this.focal) / zCam - this.stageX;
        const sy = this.fullH / 2 + (yCam * this.focal) / zCam - this.stageY;
        let dirX = inFront ? (sx - (this.lastViewW > 0 ? this.lastViewW : this.fullW) * 0.5) : xCam;
        let dirY = inFront ? (sy - (this.lastViewH > 0 ? this.lastViewH : this.fullH) * 0.5) : yCam;
        if (Math.abs(dirX) < 0.0001 && Math.abs(dirY) < 0.0001) {
            dirX = 0;
            dirY = -1;
        }
        return { x: sx, y: sy, inFront, dirX, dirY };
    }

    screenToWorld(x: number, y: number, depth: number = 0): { x: number; y: number } {
        const u = (x + this.stageX - this.fullW / 2) / this.focal;
        const v = (y + this.stageY - this.fullH / 2) / this.focal;
        const dirX = this.fwdX + u * this.rightX + v * this.upX;
        const dirY = this.fwdY + u * this.rightY + v * this.upY;
        const dirZ = this.fwdZ + u * this.rightZ + v * this.upZ;
        const z = -depth / 100;
        const denom = Math.abs(dirZ) < 0.000001 ? -0.000001 : dirZ;
        const t = (z - this.appliedEyeZ) / denom;
        return {
            x: (this.appliedEyeX + dirX * t) * 100,
            y: (this.appliedEyeY + dirY * t) * 100,
        };
    }
}
