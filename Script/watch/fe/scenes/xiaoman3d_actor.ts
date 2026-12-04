/**
 * 《向西守望》小满 3D 纯体素角色控制器（xiaoman3d_actor.ts）。
 *
 * 职责：
 * - 加载小满体素模型 assets/xiaoman3d/xiaoman.glb（含肘、膝与发带节点和 13 套动画）；
 * - 根据 3D 四向纵深速度 (vx, -depthSpeed) 及剧情交互上下文（拉车/瞄准/投瓶/叩门/交物）平滑转向，
 *   自然呈现正/背/左/右四面与斜向视角；
 * - 管理 13 套内嵌动画状态机、暂停同步与右手持瓶挂点 hand_R_socket；
 * - 为亮色角色挂载紧凑暖调近身补光，确保小满在暗黑写实场景与桌底/拱洞深影中始终明快清晰。
 */

import { Color3, Model3D, Node3D, PointLight3D, Vec3 } from "Dora";
import { Play } from "Script/watch/play";

const XIAOMAN_MODEL_PATH = "assets/xiaoman3d/xiaoman.glb";
const BOTTLE_MODEL_PATH = "assets/xiaoman3d/bottle.glb";
const TWIG_OFFSETS: readonly number[] = [235, 455, 865, 1115];

/** 朝向符号（glTF +Z 正面，绕 +Y 逆时针旋转 +90° 朝 +X 右侧）。 */
const YAW_SIGN = 1;

export interface Xiaoman3DActorDebug {
    loaded: boolean;
    visible: boolean;
    yawDeg: number;
    targetYawDeg: number;
    animName: string;
    animCount: number;
    hasHandSocket: boolean;
    bottleInHand: boolean;
    worldX: number;
    worldY: number;
    worldZ: number;
}

function mountModel(parent: Node3D.Type, path: string): Model3D.Type {
    const m = Model3D(path);
    if (m.parent !== undefined) {
        m.removeFromParent(false);
    }
    parent.addChild(m);
    return m;
}

function wrapAngleDeg(deg: number): number {
    let a = deg % 360;
    if (a > 180) {
        a -= 360;
    } else if (a < -180) {
        a += 360;
    }
    return a;
}

function shortestDeltaDeg(fromDeg: number, toDeg: number): number {
    return wrapAngleDeg(toDeg - fromDeg);
}

export class Xiaoman3DActor {
    private pivot = Node3D();
    private model: Model3D.Type | undefined;
    private heldBottle: Model3D.Type | undefined;
    private personalLight = PointLight3D();
    private hasSocket = false;

    private yawDeg = 58;
    private targetYawDeg = 58;
    private rollDeg = 0;
    private pitchDeg = 0;
    private scaleY = 1;
    private scaleVel = 0;
    private wasOnGround = true;
    private prevHorizSpeed = 0;
    private currentAnim = "";
    private animLoop = true;
    private lastRoomKey = "";

    private throwTimer = 0;
    private listenTimer = 0;
    private prevBottleFly = false;
    private prevDogState = "";
    private prevCartAxle = 0;
    private lastTwigIdx = -1;

    constructor(root: Node3D.Type) {
        root.addChild(this.pivot);
        this.pivot.visible = false;

        // 紧凑暖调近身补光：只提亮小满自身与脚边极近区域，不破坏暗黑写实大场景压迫感
        this.personalLight.color = Color3(255, 232, 196);
        this.personalLight.intensity = 0.92;
        this.personalLight.range = 1.25;
        this.personalLight.position = Vec3(0, 0.42, 0.36);
        this.pivot.addChild(this.personalLight);
    }

    private ensureLoaded(): void {
        if (this.model !== undefined) {
            return;
        }
        const m = mountModel(this.pivot, XIAOMAN_MODEL_PATH);
        this.model = m;
        this.hasSocket = m.hasNode("hand_R_socket");

        if (this.hasSocket) {
            const bottle = Model3D(BOTTLE_MODEL_PATH);
            if (bottle.parent !== undefined) {
                bottle.removeFromParent(false);
            }
            bottle.position = Vec3(0.0, -0.02, 0.025);
            bottle.scale = Vec3(0.92, 0.92, 0.92);
            bottle.visible = false;
            m.attachToNode("hand_R_socket", bottle);
            this.heldBottle = bottle;
        }
        this.playAnim("idle", true, 1.0);
    }

    hide(): void {
        this.pivot.visible = false;
        if (this.model !== undefined && !this.model.paused) {
            this.model.pause();
        }
    }

    update(p: Play, dt: number): void {
        this.ensureLoaded();
        const a = p.player;
        if (!a.alive) {
            this.pivot.visible = false;
            return;
        }
        this.pivot.visible = true;

        // 切房重置朝向与一次性动作计时
        if (this.lastRoomKey !== p.room.key) {
            this.lastRoomKey = p.room.key;
            this.throwTimer = 0;
            this.listenTimer = 0;
            this.prevBottleFly = p.bottleFly !== undefined;
            this.prevDogState = p.dogState;
            this.prevCartAxle = p.cartAxle;
            this.lastTwigIdx = -1;
            // 默认 3/4 朝右偏镜头视角，入场即见正侧脸、红袄与斜挎包
            this.yawDeg = a.facing >= 0 ? 58 : -58;
            this.targetYawDeg = this.yawDeg;
            this.rollDeg = 0;
            this.pitchDeg = 0;
            this.scaleY = 1;
            this.scaleVel = 0;
            this.wasOnGround = a.onGround;
            this.prevHorizSpeed = 0;
        }

        const paused = p.paused || dt <= 0;
        const safeDt = paused ? 0 : Math.min(0.05, dt);

        if (this.model !== undefined) {
            if (paused) {
                if (!this.model.paused) {
                    this.model.pause();
                }
            } else if (this.model.paused) {
                this.model.resume();
            }
        }

        // 触发投瓶与林中侧耳听声状态
        const flying = p.bottleFly !== undefined;
        if (flying && !this.prevBottleFly) {
            this.throwTimer = 0.44;
        }
        this.prevBottleFly = flying;

        if (!paused) {
            if (this.throwTimer > 0) {
                this.throwTimer = Math.max(0, this.throwTimer - safeDt);
            }
            if (this.listenTimer > 0) {
                this.listenTimer = Math.max(0, this.listenTimer - safeDt);
            }
        }

        const horizSpeed = Math.sqrt(a.vx * a.vx + a.depthSpeed * a.depthSpeed);
        if (p.room.key === "forest") {
            if (p.dogState === "ear" && this.prevDogState !== "ear") {
                this.listenTimer = 0.72;
            }
            let curTwig = -1;
            if (!a.crouch && a.y <= 8 && horizSpeed > 12) {
                let i = 0;
                for (i = 0; i < TWIG_OFFSETS.length; i++) {
                    if (Math.abs(a.x - (p.ox + TWIG_OFFSETS[i])) <= 18) {
                        curTwig = i;
                        break;
                    }
                }
            }
            if (curTwig >= 0 && curTwig !== this.lastTwigIdx) {
                this.listenTimer = 0.65;
            }
            this.lastTwigIdx = curTwig;
        }
        this.prevDogState = p.dogState;

        // 1. 计算目标 3D 朝向 + 弯道侧倾（Turn Banking）+ 加减速重心微倾 + 起跳落地守恒弹性
        this.targetYawDeg = this.computeTargetYaw(p, horizSpeed);
        if (!paused) {
            const diff = shortestDeltaDeg(this.yawDeg, this.targetYawDeg);
            const turnRate = Math.min(1, safeDt * 13.5);
            const stepYaw = diff * turnRate;
            this.yawDeg = wrapAngleDeg(this.yawDeg + stepYaw);

            // 弯道侧倾：随角速度自然压弯 ±9°，停步即回正
            const yawVel = safeDt > 0.0005 ? stepYaw / safeDt : 0;
            const speedGain = Math.min(1, horizSpeed / 120);
            const targetRoll = Math.max(-9, Math.min(9, -yawVel * 0.032 * speedGain));
            this.rollDeg += (targetRoll - this.rollDeg) * Math.min(1, safeDt * 14);

            // 加速度前倾 / 急停轻微后仰
            const accel = safeDt > 0.0005 ? (horizSpeed - this.prevHorizSpeed) / safeDt : 0;
            const targetPitch = a.onGround && !p.gripping && !a.crouch
                ? Math.max(-6, Math.min(5, accel * 0.008))
                : 0;
            this.pitchDeg += (targetPitch - this.pitchDeg) * Math.min(1, safeDt * 12);
            this.prevHorizSpeed = horizSpeed;

            // 起跳拉长 / 落地缓冲压缩（体积守恒阻尼弹簧）
            if (this.wasOnGround && !a.onGround && a.vy > 30) {
                this.scaleY = 1.12;
                this.scaleVel = 0.6;
            } else if (!this.wasOnGround && a.onGround) {
                this.scaleY = 0.86;
                this.scaleVel = -1.2;
            }
            this.wasOnGround = a.onGround;
            const spForce = (1.0 - this.scaleY) * 190 - this.scaleVel * 22;
            this.scaleVel += spForce * safeDt;
            this.scaleY = Math.max(0.82, Math.min(1.16, this.scaleY + this.scaleVel * safeDt));
            if (Math.abs(this.scaleY - 1) < 0.002 && Math.abs(this.scaleVel) < 0.01) {
                this.scaleY = 1;
                this.scaleVel = 0;
            }
        }

        // 2. 更新世界位置、朝向与体积守恒弹性尺度（仅在北塔交物/写录演出期让小满自然立于条案左侧，绝不穿进桌面遮挡实体宣纸！）
        let visX = a.x / 100;
        let visY = a.y / 100;
        let visZ = -a.depth / 100;
        if (p.room.key === "tower" && (p.phase === "tower-given" || p.phase === "tower-end")) {
            visX = p.ox / 100 + 5.36;
            visY = 0;
            visZ = 0.26;
        } else if (p.room.key === "tower" && p.phase === "tower-desk" && p.deskHold > 0 && visX > p.ox / 100 + 5.42 && Math.abs(visZ) < 0.46) {
            visX = p.ox / 100 + 5.42;
            visZ = 0.24;
        }
        this.pivot.position = Vec3(visX, visY, visZ);
        if (this.model !== undefined) {
            this.model.angles = Vec3(this.pitchDeg, this.yawDeg * YAW_SIGN, this.rollDeg);
            const xzScale = 1.0 / Math.sqrt(Math.max(0.75, this.scaleY));
            this.model.scale = Vec3(xzScale, this.scaleY, xzScale);
        }

        // 3. 桌底/暗拱内略微增强小满近身补光，保持暗处亮色主角高可读性
        const inShadowCover = a.crouch
            || (p.room.key === "village" && a.x >= p.ox + 290 && a.x <= p.ox + 430)
            || (p.room.key === "outside" && a.y < 60 && a.x >= p.ox + 250 && a.x <= p.ox + 400);
        this.personalLight.intensity = inShadowCover ? 1.18 : 0.90;
        this.personalLight.position = Vec3(0, a.crouch ? 0.28 : 0.42, 0.34);

        // 4. 更新右手持瓶挂点可见性
        if (this.heldBottle !== undefined) {
            this.heldBottle.visible = p.room.key === "village" && p.hasBottle && !flying;
        }

        // 5. 驱动 13 套体素骨骼动画
        const cartDelta = Math.abs(p.cartAxle - this.prevCartAxle);
        if (!paused) {
            this.prevCartAxle = p.cartAxle;
        }
        this.selectAnimation(p, horizSpeed, cartDelta);
    }

    private computeTargetYaw(p: Play, horizSpeed: number): number {
        const a = p.player;
        // 剧情与特殊交互朝向优先
        if (p.room.key === "gate") {
            if (p.phase === "gate-count") {
                if (p.countTick >= 1080 && p.countTick < 1440) {
                    return -86; // 18s..24s 侧身贴耳向重型木门板倾听
                }
                if (p.countTick >= 1440) {
                    return 76; // 数满二十后望向北侧红布与远塔微灯
                }
                return 34; // 初段面朝风台微偏镜头
            }
            if (p.phase === "gate-wait" || p.phase === "gate-hand") {
                return -78; // 听见门后两下轻叩，面向城门抬手待握
            }
        }
        if (p.room.key === "tower") {
            if (p.phase === "tower-knock" || p.phase === "tower-open") {
                return 104; // 面向右侧厚木门 (+X) 与铜环抬手叩门，配合 3/4 过肩运镜
            }
            if (p.deskHold > 0 || p.phase === "tower-given") {
                return 82; // 面向值夜桌与守卒递出针套、指南针和纸条
            }
            if (p.phase === "tower-end") {
                return 128; // 抬头微侧望向西窗暖灯
            }
        }
        if (p.gripping) {
            const axleX = p.cartAxle;
            return axleX <= a.x ? -76 : 76; // 面向车身略偏镜头，双手握车柄清晰可读
        }
        if (p.hasBottle && p.aimHold > 0 && p.bottleAimX >= 0) {
            const dx = p.bottleAimX - a.x;
            const dz = a.depth - p.bottleAimDepth;
            return wrapAngleDeg(Math.atan2(dx, dz) * (180 / Math.PI));
        }
        if (this.throwTimer > 0 && p.bottleFly !== undefined) {
            const flight = p.bottleFly;
            return wrapAngleDeg(Math.atan2(flight.target.x - flight.x0, flight.startDepth - flight.target.depth) * (180 / Math.PI));
        }

        // 自由移动：严格依据 (vx, -depthSpeed) 3D 方向转向
        // D (+X) -> +90°, A (-X) -> -90°, S (+Z 朝镜头正面) -> 0°, W (-Z 背对镜头背面) -> 180°
        if (horizSpeed > 2.5) {
            const velX = a.vx;
            const velZ = -a.depthSpeed;
            return wrapAngleDeg(Math.atan2(velX, velZ) * (180 / Math.PI));
        }

        return this.targetYawDeg;
    }

    private selectAnimation(p: Play, horizSpeed: number, cartDelta: number): void {
        const a = p.player;
        let next = "idle";
        let loop = true;
        let speed = 1.0;

        if (p.room.key === "gate" && p.phase === "gate-count" && p.countTick >= 1080 && p.countTick < 1440) {
            next = "listen";
            loop = true;
            speed = 0.85;
        } else if (p.room.key === "gate" && p.phase === "gate-wait") {
            next = "listen";
            loop = true;
            speed = 0.78;
        } else if (p.room.key === "tower" && p.phase === "tower-knock") {
            next = "knock";
            loop = true;
            speed = 1.05;
        } else if (p.room.key === "tower" && (p.deskHold > 0 || p.phase === "tower-given")) {
            next = "offer";
            loop = true;
            speed = 0.95;
        } else if (this.throwTimer > 0) {
            next = "throw";
            loop = false;
            speed = 1.15;
        } else if (p.hasBottle && p.aimHold > 0) {
            next = "aim";
            loop = true;
            speed = 1.0;
        } else if (p.gripping) {
            next = cartDelta > 0.05 ? "pull_walk" : "pull_idle";
            loop = true;
            speed = cartDelta > 0.05 ? 1.05 : 0.9;
        } else if (!a.onGround) {
            next = "jump";
            loop = true;
            speed = 1.0;
        } else if (a.crouch) {
            next = horizSpeed > 8 ? "crouch_walk" : "crouch_idle";
            loop = true;
            speed = horizSpeed > 8 ? Math.max(0.75, Math.min(1.25, horizSpeed / 78)) : 1.0;
        } else if (this.listenTimer > 0 && horizSpeed <= 8) {
            next = "listen";
            loop = true;
            speed = 1.0;
        } else if (horizSpeed > 135) {
            next = "run";
            loop = true;
            speed = Math.max(0.95, Math.min(1.30, horizSpeed / 160));
        } else if (horizSpeed > 8) {
            next = "walk";
            loop = true;
            speed = Math.max(0.72, Math.min(1.18, horizSpeed / 112));
        } else {
            next = "idle";
            loop = true;
            speed = 1.0;
        }

        this.playAnim(next, loop, speed);
    }

    private playAnim(name: string, loop: boolean, speed: number): void {
        const m = this.model;
        if (m === undefined) {
            return;
        }
        m.speed = speed;
        if (this.currentAnim !== name || this.animLoop !== loop) {
            this.currentAnim = name;
            this.animLoop = loop;
            m.play(name, loop);
        }
    }

    getDebugState(p?: Play): Xiaoman3DActorDebug {
        const pos = this.pivot.position;
        return {
            loaded: this.model !== undefined,
            visible: this.pivot.visible,
            yawDeg: this.yawDeg,
            targetYawDeg: this.targetYawDeg,
            animName: this.currentAnim,
            animCount: this.model !== undefined ? this.model.animationCount : 0,
            hasHandSocket: this.hasSocket,
            bottleInHand: this.heldBottle !== undefined && this.heldBottle.visible,
            worldX: p !== undefined ? p.player.x : pos.x * 100,
            worldY: p !== undefined ? p.player.y : pos.y * 100,
            worldZ: p !== undefined ? -p.player.depth : pos.z * 100,
        };
    }
}
