/**
 * 《向西守望》全作 3D 蒙皮角色、骨骼挂点与敌兵/NPC 管理池（world3d/actors3d.ts）。
 *
 * 彻底取代 2D 像素精灵 actors.ts 与旧单角体素 xiaoman3d_actor.ts：
 * - 周戍（zhoushu.glb, 1.69m）：18 套骨骼动画、右手挂点 hand_R_socket 实时切换鸟铳/灯铳/回声铳/穿梭器
 *   （进博物馆自动收枪！）、背部挂点 back_socket 真实背负 3D 小满、残血微跛、全向翻滚俯冲与受击瞬闪；
 * - 小满（xiaoman.glb, 1.08m）：16 套骨骼动画、城门 16s 数数低头压抑与门后巨响惊颤（彻底修复 city_night Bug）、
 *   右手挂点 hand_R_socket 持粗陶瓶/红布荷包；
 * - 敌兵池（gunner / shield / breaker）：火绳红光预警、破盾踉跄、受击倒地；
 * - 潜行 NPC（拾荒者手提动态 3D 破灯笼、竖耳山林野犬）。
 */

import { Color, Color3, Content, Model3D, Node3D, Vec3 } from "Dora";
import { Enemy, GATE_ROUTE_PERCENT, Play } from "Script/watch/play";
import { U2M } from "Script/watch/depth";
import { CinematicCamContext } from "Script/watch/fe/cutscenes/cinematic_timings";

function clamp(v: number, lo: number, hi: number): number {
    if (v < lo) return lo;
    if (v > hi) return hi;
    return v;
}

function lerp(a: number, b: number, t: number): number {
    return a + (b - a) * t;
}

function lerpAngle(cur: number, target: number, alpha: number): number {
    let diff = ((target - cur + 540) % 360) - 180;
    return cur + diff * alpha;
}

function safeMount(parent: Node3D.Type, paths: readonly string[]): Model3D.Type | undefined {
    for (const p of paths) {
        if (Content.exist(p)) {
            let mounted: Model3D.Type | undefined;
            try {
                const m = Model3D(p);
                if (m !== undefined) {
                    if (m.parent !== undefined) m.removeFromParent(false);
                    parent.addChild(m);
                    m.visible = false;
                    mounted = m;
                }
            } catch {
                mounted = undefined;
            }
            if (mounted !== undefined) {
                return mounted;
            }
        }
    }
    return undefined;
}

interface EnemySlot3D {
    kind: string;
    pivot: Node3D.Type;
    model: Model3D.Type | undefined;
    warnOrb: Model3D.Type | undefined;
    anim: string;
    yaw: number;
    hitFlash: number;
}

export class World3DActorsPool {
    private root: Node3D.Type;
    private loaded = false;

    // 周戍
    private zhouPivot = Node3D();
    private zhouModel: Model3D.Type | undefined;
    private zhouAnim = "";
    private zhouYaw = 90;
    private zhouHitFlash = 0;
    private weaponSlots: Record<string, Model3D.Type | undefined> = {};
    private activeWeaponKey = "";

    // 小满
    private xiaoPivot = Node3D();
    private xiaoModel: Model3D.Type | undefined;
    private xiaoAnim = "";
    private xiaoYaw = 90;
    private xiaoBottle: Model3D.Type | undefined;
    private xiaoPouch: Model3D.Type | undefined;
    private xiaoCarried = false;

    // 潜行 NPC
    private scavPivot = Node3D();
    private scavModel: Model3D.Type | undefined;
    private scavLantern: Model3D.Type | undefined;
    private scavAnim = "";
    private scavYaw = -90;

    private dogPivot = Node3D();
    private dogModel: Model3D.Type | undefined;
    private dogAnim = "";
    private dogYaw = -90;

    // 敌兵对象池（按敌兵数组下标绑定）
    private enemySlots: Record<number, EnemySlot3D> = {};
    private animatedModels: Model3D.Type[] = [];
    private time = 0;

    constructor(root: Node3D.Type) {
        this.root = root;
        root.addChild(this.zhouPivot);
        root.addChild(this.xiaoPivot);
        root.addChild(this.scavPivot);
        root.addChild(this.dogPivot);
        this.zhouPivot.visible = false;
        this.xiaoPivot.visible = false;
        this.scavPivot.visible = false;
        this.dogPivot.visible = false;
    }

    private ensureLoaded(): void {
        if (this.loaded) return;
        this.loaded = true;

        this.zhouModel = safeMount(this.zhouPivot, ["assets/models3d/chars/zhoushu.glb"]);
        if (this.zhouModel !== undefined) {
            this.animatedModels.push(this.zhouModel);
            const attachWeapon = (key: string, paths: readonly string[]): void => {
                const w = safeMount(this.zhouPivot, paths);
                if (w !== undefined) {
                    if (this.zhouModel!.hasNode("hand_R_socket")) {
                        w.removeFromParent(false);
                        this.zhouModel!.attachToNode("hand_R_socket", w);
                    }
                    w.visible = false;
                    this.weaponSlots[key] = w;
                }
            };
            attachWeapon("standard", ["assets/models3d/props/musket_standard.glb"]);
            attachWeapon("guide_lantern_gun", ["assets/models3d/props/musket_lantern.glb", "assets/models3d/props/musket_standard.glb"]);
            attachWeapon("echo_gun", ["assets/models3d/props/musket_echo.glb", "assets/models3d/props/musket_standard.glb"]);
            attachWeapon("time_shuttler", ["assets/models3d/props/time_shuttler.glb"]);
        }

        this.xiaoModel = safeMount(this.xiaoPivot, ["assets/models3d/chars/xiaoman.glb"]);
        if (this.xiaoModel !== undefined) {
            this.animatedModels.push(this.xiaoModel);
            const bot = safeMount(this.xiaoPivot, ["assets/models3d/props/ceramic_bottle.glb"]);
            if (bot !== undefined) {
                if (this.xiaoModel.hasNode("hand_R_socket")) {
                    bot.removeFromParent(false);
                    this.xiaoModel.attachToNode("hand_R_socket", bot);
                }
                bot.visible = false;
                this.xiaoBottle = bot;
            }
            const pch = safeMount(this.xiaoPivot, ["assets/models3d/props/copper_tally_pouch.glb"]);
            if (pch !== undefined) {
                if (this.xiaoModel.hasNode("hand_R_socket")) {
                    pch.removeFromParent(false);
                    this.xiaoModel.attachToNode("hand_R_socket", pch);
                }
                pch.visible = false;
                this.xiaoPouch = pch;
            }
        }

        this.scavModel = safeMount(this.scavPivot, ["assets/models3d/chars/scavenger.glb"]);
        if (this.scavModel !== undefined) {
            this.animatedModels.push(this.scavModel);
            const lan = safeMount(this.scavPivot, ["assets/models3d/props/lantern_ming.glb"]);
            if (lan !== undefined) {
                if (this.scavModel.hasNode("hand_R_socket")) {
                    lan.removeFromParent(false);
                    this.scavModel.attachToNode("hand_R_socket", lan);
                }
                lan.visible = true;
                this.scavLantern = lan;
            }
        }

        this.dogModel = safeMount(this.dogPivot, ["assets/models3d/chars/dog.glb"]);
        if (this.dogModel !== undefined) {
            this.animatedModels.push(this.dogModel);
        }
    }

    hide(): void {
        this.zhouPivot.visible = false;
        this.xiaoPivot.visible = false;
        this.scavPivot.visible = false;
        this.dogPivot.visible = false;
        for (const k in this.enemySlots) {
            this.enemySlots[k].pivot.visible = false;
        }
    }

    resetRoom(): void {
        for (const k in this.enemySlots) {
            const slot = this.enemySlots[k];
            slot.pivot.visible = false;
            slot.hitFlash = 0;
        }
        this.zhouHitFlash = 0;
        this.detachXiaomanFromBack();
    }

    setPaused(paused: boolean): void {
        for (const m of this.animatedModels) {
            if (paused) {
                if (!m.paused) m.pause();
            } else if (m.paused) {
                m.resume();
            }
        }
    }

    triggerPlayerHitFlash(): void {
        this.zhouHitFlash = 0.14;
    }

    private playClip(m: Model3D.Type | undefined, cur: string, next: string, loop: boolean, speed: number = 1.0): string {
        if (m === undefined) return cur;
        m.speed = speed;
        if (cur !== next) {
            m.play(next, loop);
            return next;
        }
        return cur;
    }

    private attachXiaomanToBack(): void {
        if (this.xiaoCarried || this.zhouModel === undefined || this.xiaoModel === undefined) return;
        if (this.zhouModel.hasNode("back_socket")) {
            this.xiaoPivot.removeFromParent(false);
            this.zhouModel.attachToNode("back_socket", this.xiaoPivot);
            this.xiaoPivot.position = Vec3(0, 0, 0);
            this.xiaoPivot.angles = Vec3(0, 0, 0);
            this.xiaoCarried = true;
        }
    }

    private detachXiaomanFromBack(): void {
        if (!this.xiaoCarried) return;
        this.xiaoPivot.removeFromParent(false);
        this.root.addChild(this.xiaoPivot);
        this.xiaoCarried = false;
    }

    private resolveWeaponKey(p: Play): string {
        if (p.room.key === "museum" || p.childMode) return "";
        const eq = p.run.story.equippedWeapon;
        if (eq === "guide_lantern_gun" || eq === "echo_gun" || eq === "time_shuttler") {
            return eq;
        }
        return "standard";
    }

    private ensureEnemySlot(idx: number, e: Enemy): EnemySlot3D {
        const eKind = e.kind ?? "gunner";
        const existing = this.enemySlots[idx];
        if (existing !== undefined && existing.kind === eKind) {
            return existing;
        }
        if (existing !== undefined) {
            existing.pivot.removeFromParent();
        }
        const pivot = Node3D();
        this.root.addChild(pivot);
        let paths: string[] = ["assets/models3d/chars/enemy_gunner.glb"];
        if (eKind === "shield") {
            paths = ["assets/models3d/chars/enemy_shield.glb", "assets/models3d/chars/enemy_gunner.glb"];
        } else if (eKind === "breaker") {
            paths = ["assets/models3d/chars/enemy_breaker.glb", "assets/models3d/chars/enemy_gunner.glb"];
        } else if (eKind === "target") {
            paths = ["assets/models3d/props/straw_target.glb"];
        }
        const model = safeMount(pivot, paths);
        if (model !== undefined) {
            this.animatedModels.push(model);
        }
        const warnOrb = safeMount(pivot, ["assets/models3d/props/vfx_orb.glb"]);
        const slot: EnemySlot3D = { kind: eKind, pivot, model, warnOrb, anim: "", yaw: -90, hitFlash: 0 };
        this.enemySlots[idx] = slot;
        return slot;
    }

    update(p: Play, dt: number, cue: CinematicCamContext, isHitstopped: boolean): void {
        this.ensureLoaded();
        const safeDt = (p.paused || isHitstopped) ? 0 : Math.min(0.05, Math.max(0, dt));
        this.time += safeDt;
        const alpha = 1 - Math.exp(-12 * Math.max(0.001, safeDt));

        // ── 1. 周戍（玩家操控男主，或城门/北塔同行态） ──
        const showZhou = !p.childMode || (p.room.key === "tower" && cue.tower.route === "soldier");
        const carryActive = !p.childMode && p.carryOn === true;
        const pushingCart = p.room.cart.bodyW > 0 && !p.cartDocked && Math.abs(p.player.x - p.cartAxle) < 92 && Math.abs(p.player.vx) > 4;

        if (showZhou && this.zhouModel !== undefined) {
            this.zhouPivot.visible = true;
            this.zhouModel.visible = true;
            const z = p.player;
            const gx = z.x * U2M;
            const gy = z.y * U2M;
            const gz = -z.depth * U2M;

            const speed = Math.sqrt(z.vx * z.vx + z.depthSpeed * z.depthSpeed);
            const rolling = z.rollT > 0;
            const wounded = p.maxHp > 0 && p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp;

            let targetYaw = z.facing >= 0 ? 90 : -90;
            if (rolling && (Math.abs(p.rollDirX ?? 0) > 0.05 || Math.abs(p.rollDirDepth ?? 0) > 0.05)) {
                targetYaw = Math.atan2(p.rollDirX ?? z.facing, -(p.rollDirDepth ?? 0)) * 180 / Math.PI;
            } else if (speed > 12) {
                targetYaw = Math.atan2(z.vx, -z.depthSpeed) * 180 / Math.PI;
            }
            this.zhouYaw = lerpAngle(this.zhouYaw, targetYaw, alpha);

            const rollPitch = rolling ? Math.sin(clamp(z.rollT / 0.36, 0, 1) * Math.PI) * 58 : 0;
            const limpRoll = wounded && speed > 15 ? Math.sin(this.time * 7.2) * 7.5 : 0;
            this.zhouPivot.position = Vec3(gx, gy, gz);
            this.zhouPivot.angles = Vec3(rollPitch, this.zhouYaw, limpRoll);

            // 武器挂点显隐
            const wantWeapon = this.resolveWeaponKey(p);
            if (wantWeapon !== this.activeWeaponKey) {
                for (const wk in this.weaponSlots) {
                    const wm = this.weaponSlots[wk];
                    if (wm !== undefined) wm.visible = (wk === wantWeapon);
                }
                this.activeWeaponKey = wantWeapon;
            }

            // 周戍动画状态机
            let nextAnim = "idle";
            let animLoop = true;
            let animSpd = 1.0;
            if (!z.alive) {
                nextAnim = "down"; animLoop = false;
            } else if (rolling) {
                nextAnim = "roll"; animLoop = false; animSpd = 1.3;
            } else if (pushingCart) {
                nextAnim = "push"; animSpd = 1.0;
            } else if (p.coverHug) {
                nextAnim = "cover";
            } else if (p.phase === "prologue-give" || p.phase === "tower-desk") {
                nextAnim = "offer";
            } else if (p.escort.state === "calming" || p.phase === "tower-knock") {
                nextAnim = "knock";
            } else if (p.traceT > 0) {
                nextAnim = carryActive ? "carry_fire" : "fire"; animLoop = false;
            } else if (carryActive) {
                nextAnim = speed > 12 ? "carry_run" : "carry_idle";
                animSpd = speed > 12 ? clamp(speed / 190, 0.75, 1.4) : 1.0;
            } else if (wounded && speed > 12 && p.room.key === "city_night") {
                nextAnim = "limp"; animSpd = clamp(speed / 160, 0.75, 1.3);
            } else if (speed > 135) {
                nextAnim = "run"; animSpd = clamp(speed / 210, 0.85, 1.45);
            } else if (speed > 10) {
                nextAnim = "walk"; animSpd = clamp(speed / 115, 0.75, 1.35);
            }
            this.zhouAnim = this.playClip(this.zhouModel, this.zhouAnim, nextAnim, animLoop, animSpd);

            // 受击自发光瞬闪
            if (this.zhouHitFlash > 0) {
                this.zhouHitFlash = Math.max(0, this.zhouHitFlash - safeDt);
                const mat = this.zhouModel.getMaterial(0);
                if (mat !== undefined) {
                    const f = Math.round(clamp(this.zhouHitFlash / 0.14, 0, 1) * 210);
                    mat.emissive = Color3((f << 16) | (Math.round(f * 0.35) << 8) | Math.round(f * 0.35));
                }
            }
        } else {
            this.zhouPivot.visible = false;
        }

        // ── 2. 小满（独行线主角 或 护送同伴 或 背负在周戍背上！） ──
        const showXiao = p.room.key !== "museum" && (p.childMode || p.partner.alive || carryActive);
        if (showXiao && this.xiaoModel !== undefined) {
            this.xiaoPivot.visible = true;
            this.xiaoModel.visible = true;

            if (carryActive) {
                this.attachXiaomanToBack();
                this.xiaoAnim = this.playClip(this.xiaoModel, this.xiaoAnim, "back_ride", true, 1.0);
                if (this.xiaoBottle !== undefined) this.xiaoBottle.visible = false;
                if (this.xiaoPouch !== undefined) this.xiaoPouch.visible = false;
            } else {
                this.detachXiaomanFromBack();
                const xm = p.childMode ? p.player : p.partner;
                const speed = Math.sqrt(xm.vx * xm.vx + xm.depthSpeed * xm.depthSpeed);
                let targetYaw = xm.facing >= 0 ? 90 : -90;
                if (speed > 10) {
                    targetYaw = Math.atan2(xm.vx, -xm.depthSpeed) * 180 / Math.PI;
                } else if (p.room.key === "city_night" && p.phase === "gate-count") {
                    targetYaw = -90; // 贴门朝向城门聆听！
                }
                this.xiaoYaw = lerpAngle(this.xiaoYaw, targetYaw, alpha);

                // 修复原版 city_night 数数时小满不低头惊颤的回归 Bug！
                const inGateCount = p.room.key === "city_night" && p.phase === "gate-count";
                const emotionPitch = inGateCount && cue.gate.behindGateSilent ? 16 : (inGateCount && cue.gate.listeningDoor ? 12 : 0);
                const shiverZ = inGateCount && cue.gate.behindGateImpulse > 0.05
                    ? Math.sin(this.time * 48) * cue.gate.behindGateImpulse * 8.5
                    : (!p.childMode && p.maxHp > 0 && p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp && p.phase === "gate-hold"
                        ? Math.sin(this.time * 28) * 4.0 : 0);

                this.xiaoPivot.position = Vec3(xm.x * U2M, xm.y * U2M, -xm.depth * U2M);
                this.xiaoPivot.angles = Vec3(emotionPitch, this.xiaoYaw, shiverZ);

                if (this.xiaoBottle !== undefined) {
                    this.xiaoBottle.visible = p.childMode && p.hasBottle && p.bottleFly === undefined;
                }
                if (this.xiaoPouch !== undefined) {
                    this.xiaoPouch.visible = p.phase === "tower-desk" || p.phase === "prologue-give";
                }

                let nextAnim = "idle";
                let loop = true;
                let spd = 1.0;
                if (inGateCount && (cue.gate.listeningDoor || cue.gate.effectiveMorph > 0.65)) {
                    nextAnim = "listen";
                } else if (inGateCount && cue.gate.behindGateImpulse > 0.15) {
                    nextAnim = "shiver";
                } else if (!p.childMode && p.escort.fear >= 2) {
                    nextAnim = "fear";
                } else if (p.childMode && pushingCart) {
                    nextAnim = speed > 6 ? "pull_walk" : "pull_idle";
                } else if (p.childMode && p.hasBottle && p.aimHold > 0) {
                    nextAnim = "aim";
                } else if (p.phase === "tower-knock") {
                    nextAnim = "knock";
                } else if (p.phase === "tower-desk") {
                    nextAnim = "offer";
                } else if (xm.crouch) {
                    nextAnim = speed > 8 ? "crouch_walk" : "crouch_idle";
                } else if (!xm.onGround && xm.vy > 20) {
                    nextAnim = "jump"; loop = false;
                } else if (speed > 110) {
                    nextAnim = "run"; spd = clamp(speed / 155, 0.85, 1.35);
                } else if (speed > 8) {
                    nextAnim = "walk"; spd = clamp(speed / 90, 0.75, 1.3);
                }
                this.xiaoAnim = this.playClip(this.xiaoModel, this.xiaoAnim, nextAnim, loop, spd);
            }
        } else {
            this.detachXiaomanFromBack();
            this.xiaoPivot.visible = false;
        }

        // ── 3. 敌兵与木靶池 ──
        let ei = 0;
        for (ei = 0; ei < p.enemies.length; ei++) {
            const e = p.enemies[ei];
            const slot = this.ensureEnemySlot(ei, e);
            slot.pivot.visible = true;
            if (slot.model !== undefined) slot.model.visible = true;

            const ex = e.x * U2M;
            const ey = e.y * U2M;
            const ed = e.depth ?? 0;
            const evx = e.vx ?? 0;
            const eds = e.depthSpeed ?? 0;
            const eFace = e.facing ?? -1;
            const ez = -ed * U2M;
            const eSpd = Math.sqrt(evx * evx + eds * eds);
            const eYaw = eSpd > 10 ? Math.atan2(evx, -eds) * 180 / Math.PI : (eFace >= 0 ? 90 : -90);
            slot.yaw = lerpAngle(slot.yaw, eYaw, alpha);
            slot.pivot.position = Vec3(ex, ey, ez);
            slot.pivot.angles = Vec3(0, slot.yaw, 0);

            if (e.kind === "target") {
                if (slot.warnOrb !== undefined) slot.warnOrb.visible = false;
                if (!e.alive) slot.pivot.angles = Vec3(-82, slot.yaw, 0);
                continue;
            }

            let eAnim = "idle";
            let eLoop = true;
            if (!e.alive) {
                eAnim = "down"; eLoop = false;
            } else if (e.hitT > 0) {
                eAnim = "stagger";
            } else if (e.kind === "breaker" && (e.warnT > 0 || e.attackPhase === "windup")) {
                eAnim = "swing";
            } else if (e.kind === "breaker" && eSpd > 65) {
                eAnim = "charge";
            } else if (e.kind === "shield" && (e.shieldHp ?? 0) > 0) {
                eAnim = eSpd > 10 ? "walk" : "guard";
            } else if (e.warnT > 0) {
                eAnim = "aim";
            } else if (eSpd > 10) {
                eAnim = "walk";
            }
            slot.anim = this.playClip(slot.model, slot.anim, eAnim, eLoop, 1.0);

            // 敌方火器手清晰火绳预警红光点（玩家一眼可读并准备翻滚/贴掩体！）
            if (slot.warnOrb !== undefined) {
                const showWarn = e.alive && e.warnT > 0;
                slot.warnOrb.visible = showWarn;
                if (showWarn) {
                    const pulse = 0.065 + 0.03 * Math.sin(this.time * 34);
                    slot.warnOrb.position = Vec3(0, 1.38, 0.42);
                    slot.warnOrb.scale = Vec3(pulse, pulse, pulse);
                    const mat = slot.warnOrb.getMaterial(0);
                    if (mat !== undefined) {
                        mat.baseColor = Color(255, 86, 42, 240);
                        mat.emissive = Color3(0xff4218);
                    }
                }
            }
        }
        // 隐藏多余池槽
        for (const k in this.enemySlots) {
            const idx = Number(k);
            if (idx >= p.enemies.length) {
                this.enemySlots[idx].pivot.visible = false;
            }
        }

        // ── 4. 潜行 NPC：空村拾荒者（手提 3D 破灯笼）与密林野犬 ──
        if (p.room.scavenger !== undefined && this.scavModel !== undefined) {
            this.scavPivot.visible = true;
            this.scavModel.visible = true;
            if (this.scavLantern !== undefined) this.scavLantern.visible = true;
            const sSpd = Math.sqrt(p.scavVx * p.scavVx + p.scavDepthSpeed * p.scavDepthSpeed);
            const sYaw = sSpd > 6 ? Math.atan2(p.scavVx, -p.scavDepthSpeed) * 180 / Math.PI : (p.scavDir >= 0 ? 90 : -90);
            this.scavYaw = lerpAngle(this.scavYaw, sYaw, alpha);
            this.scavPivot.position = Vec3(p.scavX * U2M, p.room.scavenger.y * U2M, -p.scavDepth * U2M);
            this.scavPivot.angles = Vec3(0, this.scavYaw, 0);
            const sa = (p.scavChase || p.scavState === "chase") ? "chase" : (sSpd > 8 ? "walk" : "idle");
            this.scavAnim = this.playClip(this.scavModel, this.scavAnim, sa, true, 1.0);
        } else {
            this.scavPivot.visible = false;
        }

        if (p.room.key === "forest" && this.dogModel !== undefined) {
            this.dogPivot.visible = true;
            this.dogModel.visible = true;
            const dSpd = Math.sqrt(p.dogVx * p.dogVx + p.dogDepthSpeed * p.dogDepthSpeed);
            const dYaw = dSpd > 6 ? Math.atan2(p.dogVx, -p.dogDepthSpeed) * 180 / Math.PI : (p.dogDir >= 0 ? 90 : -90);
            this.dogYaw = lerpAngle(this.dogYaw, dYaw, alpha);
            this.dogPivot.position = Vec3(p.dogX * U2M, 0, -p.dogDepth * U2M);
            this.dogPivot.angles = Vec3(0, this.dogYaw, 0);
            const da = p.dogState === "chase" ? "chase" : (p.dogState === "ear" ? "ear" : (dSpd > 8 ? "walk" : "sniff"));
            this.dogAnim = this.playClip(this.dogModel, this.dogAnim, da, true, 1.0);
        } else {
            this.dogPivot.visible = false;
        }
    }
}
