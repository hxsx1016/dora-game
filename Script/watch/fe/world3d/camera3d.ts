/**
 * 《向西守望》全作通用 3D 电影运镜导演与 0.00px 互逆投影器（world3d/camera3d.ts）。
 *
 * 统一采用真实米制 U2M = 1 / 52（1.00m = 52u）：
 * - glTF (X, Y, Z) = (game_x / 52, game_y / 52, -game_depth / 52)
 * - 完整继承 0.000000 px 往返互逆投影与竖屏光学轴倾角偏心补偿；
 * - 新增 screenRay3D() 供 Play.rayMapper 执行真 3D 跨纵深与高低差射线瞄准；
 * - 覆盖全部 7 大 3D 关卡 + 3D 动态标题页的电影化运镜编排。
 */

import { Camera3D, Vec3, View } from "Dora";
import { Play } from "Script/watch/play";
import { U2M, UNITS_PER_METER } from "Script/watch/depth";
import { StageViewport } from "Script/watch/platform";
import { CameraDirector, Ray3D, WorldProjection, WorldProjectionResult } from "Script/watch/fe/camera";
import { CinematicCamContext } from "Script/watch/fe/cutscenes/cinematic_timings";

const BASE_FOV_DEG = 45;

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

export class UniversalCamera3D implements WorldProjection {
    readonly camera: Camera3D.Type;

    private eyeX = 0;
    private eyeY = 2.4;
    private eyeZ = 8.2;
    private targetX = 0;
    private targetY = 1.2;
    private targetZ = 0;

    private appliedEyeX = 0;
    private appliedEyeY = 2.4;
    private appliedEyeZ = 8.2;

    private initialized = false;
    private lastRoom = "";
    private lastViewW = 0;
    private lastViewH = 0;
    private lastStageX = -1;
    private lastStageY = -1;
    private lastFullW = 0;
    private lastFullH = 0;
    private time = 0;
    private shakeTrauma = 0;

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

    constructor(name: string = "watch-3d-camera") {
        this.camera = Camera3D(name);
    }

    reset(): void {
        this.initialized = false;
        this.lastRoom = "";
        this.shakeTrauma = 0;
        View.fieldOfView = BASE_FOV_DEG;
    }

    addShake(amount: number): void {
        this.shakeTrauma = Math.min(1.0, this.shakeTrauma + amount);
    }

    getEye(): { x: number; y: number; z: number } {
        return { x: this.appliedEyeX, y: this.appliedEyeY, z: this.appliedEyeZ };
    }

    getTarget(): { x: number; y: number; z: number } {
        return { x: this.targetX, y: this.targetY, z: this.targetZ };
    }

    getShotName(): string {
        return this.activeShotName;
    }

    /** 3D 实时动态标题运镜：宁村微雨残城屋脊缓慢横移，远山北塔一豆孤灯居右上黄金位 */
    updateTitle(dt: number, w: number, h: number, vp: StageViewport): void {
        const safeDt = Math.min(0.05, Math.max(0, dt));
        this.time += safeDt;
        this.activeShotName = "title-diorama";
        View.fieldOfView = 42;

        const swayX = Math.sin(this.time * 0.19) * 0.85;
        const swayY = Math.cos(this.time * 0.14) * 0.16;
        const desEx = -0.6 + swayX;
        const desEy = 3.25 + swayY;
        const desEz = 9.4;
        const desTx = 1.6 + swayX * 0.35;
        const desTy = 2.05;
        const desTz = -4.5;

        this.applyPose(desEx, desEy, desEz, desTx, desTy, desTz, w, h, vp, "title", true, 3.0, safeDt, 0, 0, 0);
    }

    /** 局内全 7 大 3D 关卡电影运镜更新 */
    updatePlay(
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
            this.shakeTrauma = Math.max(0, this.shakeTrauma - safeDt * 2.8);
        }

        const kick = cam.getKick();
        const desiredFov = clamp(BASE_FOV_DEG - kick.fov - (p.reloadOpen ? 2.4 : 0), 36, 52);
        View.fieldOfView = desiredFov;

        const stageAspect = w / Math.max(1, h);
        const aspectComp = stageAspect < (16 / 9) ? clamp(stageAspect / (16 / 9), 0.82, 1.0) : 1.0;

        const roomKey = p.room.key;
        const ox = p.ox * U2M;
        const px = p.player.x * U2M;
        const py = p.player.y * U2M;
        const pz = -p.player.depth * U2M;

        // 1. 按关卡性质设定基准距离与俯角（米制真实比例，保证画面大气清晰）
        let baseDist = 8.4;
        let riseRatio = 0.28;
        let baseTargetY = 1.48;
        if (roomKey === "village") {
            baseDist = 7.4;
            riseRatio = 0.22;
            baseTargetY = 1.18;
        } else if (roomKey === "tower") {
            baseDist = 7.6;
            riseRatio = 0.22;
            baseTargetY = 1.38;
        } else if (roomKey === "outside" || roomKey === "forest") {
            baseDist = 8.0;
            riseRatio = 0.26;
            baseTargetY = 1.36;
        } else if (roomKey === "museum") {
            baseDist = 7.8;
            riseRatio = 0.16;
            baseTargetY = 1.55;
        } else if (roomKey === "city_night" || roomKey === "north_road" || roomKey === "tutorial") {
            baseDist = 9.0;
            riseRatio = 0.30;
            baseTargetY = 1.56;
        }

        if (roomKey === "outside") {
            const lowerArchZone = (1 - smoothstep(0.55, 1.35, py))
                * smoothstep(ox + 3.5, ox + 4.7, px)
                * (1 - smoothstep(ox + 7.4, ox + 8.6, px));
            const onUpper = smoothstep(0.65, 1.55, py);
            riseRatio = lerp(lerp(0.25, 0.15, lowerArchZone), 0.28, onUpper);
            baseTargetY = lerp(lerp(1.36, 1.05, lowerArchZone), 1.46, onUpper);
        } else if (roomKey === "forest" && p.player.crouch) {
            const burrowZone = smoothstep(ox + 4.6, ox + 5.6, px) * (1 - smoothstep(ox + 7.4, ox + 8.4, px));
            riseRatio = lerp(0.26, 0.16, burrowZone);
            baseTargetY = lerp(1.36, 1.02, burrowZone);
        }

        const baseDistScaled = baseDist / (Math.max(0.55, cam.zoom) * aspectComp);
        const baseRise = baseDistScaled * riseRatio;

        let desTx = cam.x * U2M;
        let desTy = baseTargetY + (cam.y - 84) * U2M * 0.48;
        let desTz = pz * 0.18;
        let desEx = desTx;
        let desEy = desTy + baseRise;
        let desEz = desTz + baseDistScaled;
        let smoothRate = 6.4;
        let breathAmp = 0.014;
        this.activeShotName = "follow";

        // 2. 分关电影化特写与叙事运镜
        if (roomKey === "city_night") {
            const gateStory = p.room.story?.gate;
            const doorX = gateStory !== undefined ? gateStory.doorX * U2M : 125.77;
            if (p.phase === "prologue-escape" || p.phase === "prologue-hide") {
                desTx = px + 0.4;
                desTy = 1.02;
                desEx = desTx - 0.35;
                desEy = 1.95;
                desEz = 5.4 / aspectComp;
                smoothRate = 5.2;
                this.activeShotName = "prologue-escape";
            } else if (p.phase === "prologue-give") {
                desTx = ox + 4.15;
                desTy = 0.96;
                desTz = -0.1;
                desEx = ox + 3.6;
                desEy = 1.58;
                desEz = 3.9 / aspectComp;
                smoothRate = 4.2;
                breathAmp = 0.004;
                this.activeShotName = "prologue-give";
            } else if (p.phase === "gate-hold") {
                desTx = lerp(px, doorX - 3.0, 0.35);
                desTy = 1.95;
                desEx = desTx;
                desEy = 4.65;
                desEz = 11.2 / aspectComp;
                smoothRate = 4.0;
                this.activeShotName = "gate-hold-wide";
            } else if (p.phase === "gate-farewell") {
                desTx = doorX + 0.25;
                desTy = 1.25;
                desEx = doorX + 0.95;
                desEy = 1.78;
                desEz = 4.6 / aspectComp;
                smoothRate = 4.0;
                this.activeShotName = "gate-farewell";
            } else if (cue.gate.active) {
                const reveal = smoothstep(0.0, 1.0, cue.gate.effectiveMorph);
                const earPush = cue.gate.listeningDoor
                    ? 1.0
                    : smoothstep(0.68, 0.88, reveal) * (1 - smoothstep(0.95, 1.0, reveal));
                const reunionLift = smoothstep(0.05, 0.95, cue.gate.reunionProgress);

                desTx = lerp(doorX + 1.2, doorX + 0.55, reveal) - earPush * 0.22;
                desTy = lerp(1.22, 1.48, reveal) - earPush * 0.16 + reunionLift * 0.35;
                desTz = lerp(0.0, -0.35, reveal) + earPush * 0.22;

                desEx = lerp(doorX + 0.85, doorX + 0.30, reveal) - earPush * 0.40;
                desEy = lerp(1.95, 2.55, reveal) - earPush * 0.62 + reunionLift * 0.30;
                desEz = lerp(7.8, 6.2, reveal) / Math.max(0.92, aspectComp) - earPush * 1.45 + reunionLift * 1.6;
                smoothRate = 3.6;
                breathAmp = (1 - reunionLift) * 0.012;
                this.activeShotName = earPush > 0.3 ? "gate-ear-listen" : "gate-count-3d";
            }
        } else if (roomKey === "north_road") {
            if (p.craftBench.active) {
                const bx = ox + 50.38; // 2620 / 52
                desTx = bx;
                desTy = 1.26;
                desTz = -0.35;
                desEx = bx - 0.85;
                desEy = 2.35;
                desEz = 4.2 / aspectComp;
                smoothRate = 4.2;
                breathAmp = 0.004;
                this.activeShotName = "north-craft-bench";
            } else if (p.player.x >= p.ox + 4850) {
                // 破晓危崖直望远方北塔的史诗宽景
                desTy = 2.15;
                desEy = 3.85;
                desEz = 10.6 / aspectComp;
                smoothRate = 3.2;
                this.activeShotName = "north-cliff-dawn";
            }
        } else if (roomKey === "outside") {
            const mem = clamp01(cue.outside.clothMemoryT);
            if (mem > 0.01) {
                const memW = Math.sin(mem * Math.PI);
                const clothX = p.cartAxle * U2M - 0.52;
                const clothY = (p.room.cart.baseY + 26) * U2M;
                desTx = lerp(desTx, clothX, memW * 0.48);
                desTy = lerp(desTy, clothY + 0.28, memW * 0.42);
                desEx = lerp(desEx, clothX - 0.65, memW * 0.42);
                desEy = lerp(desEy, clothY + 1.05, memW * 0.42);
                desEz = lerp(desEz, 5.1 / aspectComp, memW * 0.45);
                this.activeShotName = "outside-cloth";
            } else if (cue.outside.latchOpenT > 0.01 && cue.outside.latchOpenT < 1.0) {
                const lw = Math.sin(cue.outside.latchOpenT * Math.PI);
                desTx = lerp(desTx, ox + 6.15, lw * 0.45);
                desTy = lerp(desTy, 0.98, lw * 0.38);
                desEy = lerp(desEy, 2.25, lw * 0.45);
                desEz = lerp(desEz, 6.6 / aspectComp, lw * 0.28);
                this.activeShotName = "outside-latch";
            }
        } else if (roomKey === "village") {
            const underTable = p.player.crouch && p.player.x >= p.ox + 286 && p.player.x <= p.ox + 432;
            breathAmp = 0;
            if (underTable) {
                const lookAhead = p.scavX > p.player.x ? 0.85 : -0.45;
                desTx = px + lookAhead;
                desTy = 0.72;
                desTz = lerp(pz, -0.10, 0.45);
                desEx = desTx;
                desEy = 1.08;
                desEz = 5.6 / aspectComp;
                smoothRate = 4.6;
                this.activeShotName = "village-undertable";
            } else if (p.hasBottle && p.aimHold > 0) {
                desEx = desTx;
                smoothRate = 6.0;
                this.activeShotName = "village-aim";
            }
        } else if (roomKey === "forest") {
            const creekSpot = smoothstep(p.ox + 1140, p.ox + 1235, p.player.x)
                * (1 - smoothstep(p.ox + 1280, p.ox + 1350, p.player.x));
            const bankReveal = smoothstep(p.ox + 1300, p.ox + 1465, p.player.x);
            if (bankReveal > 0.02) {
                const revealDist = 8.8 / aspectComp;
                desTx = lerp(desTx, ox + 27.6, bankReveal * 0.72);
                desTy = lerp(desTy, 2.85, bankReveal * 0.82);
                desTz = lerp(desTz, -1.8, bankReveal * 0.65);
                desEx = lerp(desEx, ox + 25.1, bankReveal * 0.70);
                desEy = lerp(desEy, 1.48, bankReveal * 0.75);
                desEz = lerp(desEz, revealDist, bankReveal * 0.72);
                smoothRate = 3.2;
                this.activeShotName = "forest-tower-reveal";
            } else if (creekSpot > 0.02) {
                desTx = lerp(desTx, ox + 24.4, creekSpot * 0.42);
                desTy = lerp(desTy, 0.92, creekSpot * 0.46);
                desEy = lerp(desEy, 2.25, creekSpot * 0.36);
                smoothRate = 4.4;
                this.activeShotName = "forest-creek";
            }
        } else if (roomKey === "tower") {
            const porchX = ox + 8.62;
            const deskX = ox + 11.63;
            const deskY = 0.65;
            const seq = cue.tower.seqElapsed;
            const isReunion = cue.tower.route === "soldier";

            if (p.phase === "tower-wait") {
                const nearDoor = smoothstep(ox + 6.5, ox + 8.1, px);
                desTx = lerp(desTx, porchX - 0.15, nearDoor * 0.55);
                desTy = lerp(desTy, 1.48, nearDoor * 0.50);
                desEx = lerp(desEx, porchX - 1.55, nearDoor * 0.45);
                desEy = lerp(desEy, 2.38, nearDoor * 0.45);
                desEz = lerp(desEz, 7.1 / aspectComp, nearDoor * 0.45);
                smoothRate = 4.5;
                this.activeShotName = "tower-porch";
            } else if (p.phase === "tower-knock" || (p.phase === "tower-enter" && cue.tower.doorOpenFrac < 0.75)) {
                desTx = porchX + 0.15;
                desTy = 1.42;
                desTz = -0.15;
                desEx = porchX - 2.35;
                desEy = 1.98;
                desEz = 4.8 / aspectComp;
                smoothRate = 4.2;
                breathAmp = 0.008;
                this.activeShotName = "tower-knock-ots";
            } else if (p.phase === "tower-enter") {
                const tIn = smoothstep(ox + 8.5, ox + 10.6, px);
                desTx = lerp(porchX + 1.0, deskX - 0.35, tIn);
                desTy = 1.42;
                desTz = -0.25;
                desEx = lerp(porchX - 0.9, deskX - 0.95, tIn);
                desEy = 2.32;
                desEz = lerp(6.6, 5.7, tIn) / aspectComp;
                smoothRate = 4.2;
                this.activeShotName = "tower-enter";
            } else if (p.phase === "tower-desk") {
                desTx = deskX - 0.25;
                desTy = 1.24;
                desTz = -0.18;
                desEx = deskX - 0.70;
                desEy = 2.08;
                desEz = 4.65 / aspectComp;
                smoothRate = 4.4;
                breathAmp = 0.006;
                this.activeShotName = "tower-desk";
            } else if (p.phase === "tower-given" || p.phase === "tower-end") {
                const handoverT = smoothstep(0.0, 1.35, seq);
                const diveT = smoothstep(1.20, 2.25, seq);
                const pullBackT = smoothstep(4.60, 7.10, seq);

                // 俯冲至 3D 案头宣纸写字（双线同一支点机位，形成镜像对称！）
                let tx = lerp(deskX - 0.15, deskX - 0.02, diveT);
                let ty = lerp(1.18, deskY + 0.04, diveT);
                let tz = lerp(-0.18, 0.05, diveT);
                let ex = lerp(deskX - 0.55, deskX - 0.04, diveT);
                let ey = lerp(1.98, deskY + 1.48, diveT);
                let ez = lerp(4.45, 0.96, diveT) / aspectComp;

                if (pullBackT > 0.01) {
                    if (isReunion) {
                        // 团圆结局：晨光斜照中缓缓拉远至兄妹共暖与补丁袖口搭案
                        tx = lerp(tx, deskX - 0.32, pullBackT);
                        ty = lerp(ty, 1.36, pullBackT);
                        tz = lerp(tz, -0.35, pullBackT);
                        ex = lerp(ex, deskX - 1.05, pullBackT);
                        ey = lerp(ey, 2.28, pullBackT);
                        ez = lerp(ez, 4.95 / aspectComp, pullBackT);
                    } else {
                        // 西窗留灯：随老守卒搁灯缓缓上摇至西窗暖灯与留白簿页同框
                        tx = lerp(tx, deskX - 0.10, pullBackT);
                        ty = lerp(ty, 1.56, pullBackT);
                        tz = lerp(tz, -0.78, pullBackT);
                        ex = lerp(ex, deskX + 0.38, pullBackT);
                        ey = lerp(ey, 1.72, pullBackT);
                        ez = lerp(ez, 4.35 / aspectComp, pullBackT);
                    }
                }
                desTx = tx;
                desTy = ty;
                desTz = tz;
                desEx = ex;
                desEy = ey;
                desEz = ez;
                smoothRate = handoverT < 0.99 ? 3.8 : 2.8;
                breathAmp = 0.004;
                this.activeShotName = pullBackT > 0.35
                    ? (isReunion ? "tower-reunion-dawn" : "tower-west-window")
                    : (diveT > 0.45 ? "tower-desk-write" : "tower-handover");
            }
        } else if (roomKey === "museum") {
            const vitrineX = ox + 12.6; // ~655u
            const windowX = ox + 22.8;  // ~1185u
            if (p.phase === "museum-lamp" || p.phase === "museum-return" || p.phase === "museum-done") {
                const lt = cue.museum.lampTurnT;
                desTx = lerp(px + 1.2, windowX, smoothstep(0.1, 0.85, lt));
                desTy = lerp(1.55, 2.10, lt);
                desTz = lerp(-0.3, -1.2, lt);
                desEx = lerp(px - 0.6, windowX - 3.6, smoothstep(0.1, 0.85, lt));
                desEy = lerp(2.3, 2.15, lt);
                desEz = lerp(7.2, 6.4, lt) / aspectComp;
                smoothRate = 2.8;
                breathAmp = 0.005;
                this.activeShotName = "museum-west-window";
            } else if (Math.abs(px - vitrineX) < 3.4) {
                desTx = lerp(desTx, vitrineX, 0.55);
                desTy = 1.48;
                desEz = 5.9 / aspectComp;
                smoothRate = 3.8;
                this.activeShotName = "museum-vitrine";
            }
        }

        const kickWorldX = kick.x * 0.008;
        const kickWorldY = kick.y * 0.006;
        const activeBreath = (paused || p.aimHold > 0) ? 0 : breathAmp;
        this.applyPose(
            desEx, desEy, desEz, desTx, desTy, desTz,
            w, h, vp, roomKey, paused, smoothRate, safeDt,
            activeBreath, kickWorldX, kickWorldY,
        );
    }

    private applyPose(
        desEx: number, desEy: number, desEz: number,
        desTx: number, desTy: number, desTz: number,
        w: number, h: number, vp: StageViewport,
        roomKey: string, paused: boolean, smoothRate: number, safeDt: number,
        activeBreath: number, kickWorldX: number, kickWorldY: number,
    ): void {
        this.fullW = vp.fullW > 0 ? vp.fullW : View.size.width;
        this.fullH = vp.fullH > 0 ? vp.fullH : View.size.height;
        this.stageX = vp.stageX;
        this.stageY = vp.stageY;
        this.focal = this.fullH / (2 * Math.tan(View.fieldOfView * Math.PI / 360));
        const viewScale = this.fullH / Math.max(1, h);

        // 竖屏/偏心舞台光学轴倾角精确补偿（绝不把相机压入地板下方）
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
            const minEyeY = Math.min(baseEyeY, 0.36);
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

        const viewChanged = w !== this.lastViewW
            || h !== this.lastViewH
            || vp.stageX !== this.lastStageX
            || vp.stageY !== this.lastStageY
            || this.fullW !== this.lastFullW
            || this.fullH !== this.lastFullH;
        const roomChanged = !this.initialized || this.lastRoom !== roomKey || viewChanged;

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

        const shakeMag = this.shakeTrauma * this.shakeTrauma * 0.085;
        const sx = (shakeMag > 0.0001 ? Math.sin(this.time * 58) * shakeMag : 0)
            + Math.sin(this.time * 0.95) * activeBreath + kickWorldX;
        const sy = (shakeMag > 0.0001 ? Math.cos(this.time * 64) * shakeMag * 0.8 : 0)
            + Math.cos(this.time * 1.35) * activeBreath * 0.7 + kickWorldY;

        const finalEx = this.eyeX + sx;
        const finalEy = this.eyeY + sy;
        const finalEz = this.eyeZ;
        const finalTx = this.targetX + sx;
        const finalTy = this.targetY + sy * 0.7;
        const finalTz = this.targetZ;

        // 构建严格正交基
        let fx = finalTx - finalEx;
        let fy = finalTy - finalEy;
        let fz = finalTz - finalEz;
        const fl = Math.max(0.0001, Math.sqrt(fx * fx + fy * fy + fz * fz));
        fx /= fl;
        fy /= fl;
        fz /= fl;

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

        this.appliedEyeX = finalEx;
        this.appliedEyeY = finalEy;
        this.appliedEyeZ = finalEz;

        this.camera.lookAt(Vec3(finalEx, finalEy, finalEz), Vec3(finalTx, finalTy, finalTz));
    }

    worldToScreen(x: number, y: number, depth: number = 0): { x: number; y: number } {
        const dx = x * U2M - this.appliedEyeX;
        const dy = y * U2M - this.appliedEyeY;
        const dz = -depth * U2M - this.appliedEyeZ;
        const zCam = Math.max(0.05, dx * this.fwdX + dy * this.fwdY + dz * this.fwdZ);
        const xCam = dx * this.rightX + dy * this.rightY + dz * this.rightZ;
        const yCam = dx * this.upX + dy * this.upY + dz * this.upZ;
        return {
            x: this.fullW * 0.5 + (xCam * this.focal) / zCam - this.stageX,
            y: this.fullH * 0.5 + (yCam * this.focal) / zCam - this.stageY,
        };
    }

    worldToScreenEx(x: number, y: number, depth: number = 0): WorldProjectionResult {
        const dx = x * U2M - this.appliedEyeX;
        const dy = y * U2M - this.appliedEyeY;
        const dz = -depth * U2M - this.appliedEyeZ;
        const rawZ = dx * this.fwdX + dy * this.fwdY + dz * this.fwdZ;
        const inFront = rawZ > 0.05;
        const zCam = Math.max(0.05, rawZ);
        const xCam = dx * this.rightX + dy * this.rightY + dz * this.rightZ;
        const yCam = dx * this.upX + dy * this.upY + dz * this.upZ;
        const sx = this.fullW * 0.5 + (xCam * this.focal) / zCam - this.stageX;
        const sy = this.fullH * 0.5 + (yCam * this.focal) / zCam - this.stageY;
        let dirX = inFront ? (sx - (this.lastViewW > 0 ? this.lastViewW : this.fullW) * 0.5) : xCam;
        let dirY = inFront ? (sy - (this.lastViewH > 0 ? this.lastViewH : this.fullH) * 0.5) : yCam;
        if (Math.abs(dirX) < 0.0001 && Math.abs(dirY) < 0.0001) {
            dirX = 0;
            dirY = -1;
        }
        return { x: sx, y: sy, inFront, dirX, dirY };
    }

    screenToWorld(sx: number, sy: number, depth: number = 0): { x: number; y: number } {
        const u = (sx + this.stageX - this.fullW * 0.5) / this.focal;
        const v = (sy + this.stageY - this.fullH * 0.5) / this.focal;
        const dirX = this.fwdX + u * this.rightX + v * this.upX;
        const dirY = this.fwdY + u * this.rightY + v * this.upY;
        const dirZ = this.fwdZ + u * this.rightZ + v * this.upZ;
        const z = -depth * U2M;
        const denom = Math.abs(dirZ) < 0.000001 ? -0.000001 : dirZ;
        const t = (z - this.appliedEyeZ) / denom;
        return {
            x: (this.appliedEyeX + dirX * t) * UNITS_PER_METER,
            y: (this.appliedEyeY + dirY * t) * UNITS_PER_METER,
        };
    }

    /** 输出游戏坐标空间下的精确 3D 拾取/瞄准射线（其中 oz/dz 对应 depth 轴！） */
    screenRay3D(sx: number, sy: number): Ray3D {
        const u = (sx + this.stageX - this.fullW * 0.5) / this.focal;
        const v = (sy + this.stageY - this.fullH * 0.5) / this.focal;
        let gx = this.fwdX + u * this.rightX + v * this.upX;
        let gy = this.fwdY + u * this.rightY + v * this.upY;
        let gz = this.fwdZ + u * this.rightZ + v * this.upZ;
        const len = Math.max(0.0001, Math.sqrt(gx * gx + gy * gy + gz * gz));
        gx /= len;
        gy /= len;
        gz /= len;
        return {
            ox: this.appliedEyeX * UNITS_PER_METER,
            oy: this.appliedEyeY * UNITS_PER_METER,
            oz: -this.appliedEyeZ * UNITS_PER_METER,
            dx: gx,
            dy: gy,
            dz: -gz,
        };
    }
}
