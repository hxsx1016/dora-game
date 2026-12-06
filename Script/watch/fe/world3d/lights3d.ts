/**
 * 《向西守望》动态 3D 光照与氛围总控（world3d/lights3d.ts）。
 *
 * 严格遵循 Dora SSR fs_model3d 硬件上限：
 * - 1 盏主阴影 DirectionalLight3D（移动端 512 / 桌面 1024 软阴影）
 * - 1 盏无阴影球谐环境补光 DirectionalLight3D
 * - 4 槽优先级动态 PointLight3D 池（槽 0 战斗瞬闪 > 槽 1 主角呼吸轮廓光 > 槽 2/3 场景灯火/火海/提灯）
 * - 逐关逐幕动态驱动 View3D.setEnvironmentIntensity(diffuse, specular, exposure)
 */

import { Color3, DirectionalLight3D, Director, Node3D, PointLight3D, Vec3 } from "Dora";
import { GATE_ROUTE_PERCENT, Play } from "Script/watch/play";
import { U2M } from "Script/watch/depth";
import { isMobilePlatform } from "Script/watch/platform";
import { CinematicCamContext } from "Script/watch/fe/cutscenes/cinematic_timings";
import { ImpactState } from "Script/watch/fe/renderer/impact_state";

interface View3DLike {
    setEnvironmentMap?: (path: string) => boolean;
    setEnvironmentIntensity?: (diffuse: number, specular: number, exposure?: number) => void;
    shadowMapSize?: number;
}

function getView3D(): View3DLike {
    return Director.entry as unknown as View3DLike;
}

function clamp01(v: number): number {
    if (v <= 0) return 0;
    if (v >= 1) return 1;
    return v;
}

function lerp(a: number, b: number, t: number): number {
    return a + (b - a) * t;
}

function lerpColor3(c0: number, c1: number, t: number): Color3.Type {
    const k = clamp01(t);
    const r0 = (c0 >>> 16) & 0xff;
    const g0 = (c0 >>> 8) & 0xff;
    const b0 = c0 & 0xff;
    const r1 = (c1 >>> 16) & 0xff;
    const g1 = (c1 >>> 8) & 0xff;
    const b1 = c1 & 0xff;
    const r = Math.round(lerp(r0, r1, k));
    const g = Math.round(lerp(g0, g1, k));
    const b = Math.round(lerp(b0, b1, k));
    return Color3((r << 16) | (g << 8) | b);
}

export class World3DLightRig {
    private keyLight: DirectionalLight3D.Type;
    private fillLight: DirectionalLight3D.Type;
    private ptLights: PointLight3D.Type[] = [];
    private envConfigured = false;
    private time = 0;

    constructor(root: Node3D.Type) {
        this.keyLight = DirectionalLight3D();
        this.keyLight.color = Color3(0x9ab4d8);
        this.keyLight.intensity = 2.6;
        this.keyLight.angleX = -46;
        this.keyLight.angleY = -28;
        this.keyLight.castShadow = true;
        this.keyLight.shadowBias = 0.0022;
        this.keyLight.shadowNormalBias = 0.032;
        this.keyLight.shadowSoftness = 1.6;
        root.addChild(this.keyLight);

        this.fillLight = DirectionalLight3D();
        this.fillLight.color = Color3(0x3a4d70);
        this.fillLight.intensity = 0.85;
        this.fillLight.angleX = -24;
        this.fillLight.angleY = 148;
        this.fillLight.castShadow = false;
        root.addChild(this.fillLight);

        let i = 0;
        for (i = 0; i < 4; i++) {
            const pt = PointLight3D();
            pt.color = Color3(0xffb464);
            pt.intensity = 0;
            pt.range = 4.0;
            pt.visible = false;
            root.addChild(pt);
            this.ptLights.push(pt);
        }
    }

    private ensureEnvironment(): void {
        if (this.envConfigured) return;
        const v3 = getView3D();
        if (v3.setEnvironmentMap !== undefined) {
            v3.setEnvironmentMap("");
        }
        v3.shadowMapSize = isMobilePlatform() ? 512 : 1024;
        this.envConfigured = true;
    }

    restoreEnvironment(): void {
        if (!this.envConfigured) return;
        const v3 = getView3D();
        if (v3.setEnvironmentIntensity !== undefined) {
            v3.setEnvironmentIntensity(1.0, 1.0, 1.0);
        }
        this.envConfigured = false;
    }

    hide(): void {
        this.keyLight.visible = false;
        this.fillLight.visible = false;
        for (const pt of this.ptLights) {
            pt.visible = false;
        }
        this.restoreEnvironment();
    }

    private setPoint(idx: number, x: number, y: number, z: number, colorHex: number, intensity: number, range: number): void {
        const pt = this.ptLights[idx];
        if (pt === undefined) return;
        if (intensity <= 0.01) {
            pt.visible = false;
            pt.intensity = 0;
            return;
        }
        pt.visible = true;
        pt.position = Vec3(x, y, z);
        pt.color = Color3(colorHex);
        pt.intensity = intensity;
        pt.range = range;
    }

    /** 3D 实时动态标题场景布光：深蓝海雾冷月 + 远山北塔孤灯暖辉 + 近城檐灯 */
    updateTitle(dt: number): void {
        this.ensureEnvironment();
        this.time += Math.min(0.05, Math.max(0, dt));
        this.keyLight.visible = true;
        this.fillLight.visible = true;

        this.keyLight.color = Color3(0x8eaad6);
        this.keyLight.intensity = 2.35;
        this.keyLight.angleX = -42;
        this.keyLight.angleY = -36;

        this.fillLight.color = Color3(0x2e4164);
        this.fillLight.intensity = 0.72;

        const flicker = 0.90 + 0.10 * Math.sin(this.time * 5.2) + 0.06 * Math.sin(this.time * 11.7);
        this.setPoint(0, 5.8, 3.6, -9.8, 0xffc068, 4.8 * flicker, 11.0); // 远山北塔孤灯
        this.setPoint(1, -1.2, 2.3, 1.6, 0xffa452, 2.4 * flicker, 6.5);  // 近景城墙旧风灯
        this.setPoint(2, -4.5, 1.8, -1.2, 0xe87038, 1.8 * flicker, 7.5); // 远处微弱战火余映
        this.setPoint(3, 0, 0, 0, 0xffffff, 0, 1);

        const v3 = getView3D();
        if (v3.setEnvironmentIntensity !== undefined) {
            v3.setEnvironmentIntensity(0.28, 0.22, 0.92);
        }
    }

    /** 局内全 7 关动态 PBR 布光与 4 槽点光优先级调度 */
    updatePlay(
        p: Play,
        dt: number,
        cue: CinematicCamContext,
        impact: ImpactState,
        towerLampPos?: { x: number; y: number; z: number; intensity: number },
    ): void {
        this.ensureEnvironment();
        if (!p.paused) {
            this.time += Math.min(0.05, Math.max(0, dt));
        }
        this.keyLight.visible = true;
        this.fillLight.visible = true;

        const key = p.room.key;
        const ox = p.ox * U2M;
        const px = p.player.x * U2M;
        const py = p.player.y * U2M;
        const pz = -p.player.depth * U2M;
        const flk = 0.92 + 0.08 * Math.sin(this.time * 7.4) + 0.05 * Math.sin(this.time * 15.1);

        let diff = 0.34;
        let spec = 0.24;
        let exp = 0.96;

        // 槽 1 默认：克制的主角呼吸轮廓光（避免高亮玩具感，随场景动态收敛）
        let heroLightColor = 0xdbe6f8;
        let heroLightInt = 1.05;
        let heroLightRange = 3.2;

        // 槽 2/3 默认关闭，由各关卡填入叙事灯火
        this.setPoint(2, 0, 0, 0, 0xffffff, 0, 1);
        this.setPoint(3, 0, 0, 0, 0xffffff, 0, 1);

        if (key === "tutorial") {
            this.keyLight.color = Color3(0xfff1dc);
            this.keyLight.intensity = 3.1;
            this.keyLight.angleX = -48;
            this.keyLight.angleY = -24;
            this.fillLight.color = Color3(0x88a2c4);
            this.fillLight.intensity = 1.05;
            diff = 0.42;
            spec = 0.28;
            exp = 1.04;
            heroLightColor = 0xfff3de;
            heroLightInt = 0.75;
        } else if (key === "city_night") {
            const gateStory = p.room.story?.gate;
            const doorX = gateStory !== undefined ? gateStory.doorX * U2M : 125.77;
            const wounded = p.maxHp > 0 && p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp;

            this.keyLight.color = Color3(0x96b2de);
            this.keyLight.intensity = 2.45;
            this.keyLight.angleX = -46;
            this.keyLight.angleY = -30;
            this.fillLight.color = Color3(0x4a3d46);
            this.fillLight.intensity = 0.82;
            diff = 0.34;
            spec = 0.24;
            exp = 0.96;

            if (px < ox + 18.5) {
                // Zone A: 周家木铺灶火暖红 + 门外冷月
                this.setPoint(2, ox + 1.8, 1.35, -0.4, 0xff7b3c, 3.4 * flk, 7.5);
                this.setPoint(3, ox + 12.2, 2.5, -1.6, 0x8eb8f0, 2.2, 8.5);
                heroLightColor = 0xffdfc2;
                heroLightInt = 1.05;
            } else if (px < ox + 53.5) {
                // Zone B: 城西集市与二层布行（火场焦橙 + 檐灯）
                this.setPoint(2, px - 4.2, 2.8, -1.8, 0xff823a, 3.6 * flk, 11.0);
                this.setPoint(3, px + 5.4, 2.4, -1.4, 0xffb862, 2.8 * flk, 9.5);
                heroLightColor = 0xf5d6b2;
                heroLightInt = 1.15;
            } else if (px < ox + 102.5) {
                // Zone C: 牌楼候检院与军粮棚（暖油灯棚内光 + 轮槽微辉）
                this.setPoint(2, ox + 90.0, 3.1, -0.5, 0xffb45c, 4.2 * flk, 13.5);
                this.setPoint(3, ox + 66.5, 3.2, -1.6, 0xff9244, 3.2 * flk, 12.0);
                heroLightColor = 0xfce0bc;
                heroLightInt = 1.10;
            } else {
                // Zone D: 北城门冰火撕裂光影！左火海橙红 vs 右冷月霜蓝
                const fireBoost = wounded ? 1.45 : 1.0;
                const imp = cue.gate.behindGateImpulse;
                this.setPoint(2, doorX - 4.6, 2.6, -0.6, 0xff6228, (5.2 * fireBoost + imp * 3.0) * flk, 14.5);
                this.setPoint(3, doorX + 3.2, 3.0, 1.2, 0x7cb2f4, 3.2, 12.0);
                if (cue.gate.active) {
                    const m = cue.gate.effectiveMorph;
                    diff = 0.34 - 0.08 * m;
                    exp = 0.98 - (cue.gate.behindGateSilent ? 0.16 : 0.10) * m + imp * 0.06;
                    heroLightColor = 0xb4ccf0;
                    heroLightInt = 0.92;
                }
            }
        } else if (key === "north_road") {
            // A段冷夜山道 → B段暖灯避风棚 → C段东海破晓黄金逆光！
            const dawnT = clamp01((p.player.x - (p.ox + 3500)) / 1850);
            const shelterZone = clamp01(1 - Math.abs(p.player.x - (p.ox + 2750)) / 520);

            this.keyLight.color = lerpColor3(0x88a8dc, 0xffc684, dawnT);
            this.keyLight.intensity = lerp(2.35, 3.45, dawnT);
            this.keyLight.angleX = lerp(-44, -26, dawnT);
            this.keyLight.angleY = lerp(-32, 48, dawnT);

            this.fillLight.color = lerpColor3(0x3a4f78, 0x86746c, dawnT);
            this.fillLight.intensity = lerp(0.80, 1.15, dawnT);

            diff = lerp(0.32, 0.44, dawnT) + shelterZone * 0.05;
            spec = lerp(0.22, 0.30, dawnT);
            exp = lerp(0.94, 1.08, dawnT) + shelterZone * 0.04;

            if (shelterZone > 0.05) {
                this.setPoint(2, ox + 50.4, 2.2, -0.4, 0xffae52, 5.2 * shelterZone * flk, 11.5);
                this.setPoint(3, ox + 55.6, 2.0, -0.8, 0xff9c48, 3.0 * shelterZone * flk, 8.5);
            } else {
                this.setPoint(2, px + 6.5, 2.6, -1.6, dawnT > 0.4 ? 0xffb870 : 0xff883c, 2.6 * flk, 10.5);
                this.setPoint(3, px - 5.5, 2.4, 1.4, 0x7aa4dc, 1.5, 9.0);
            }
            heroLightColor = dawnT > 0.5 ? 0xffe4c4 : 0xd4e2f8;
            heroLightInt = 1.0;
        } else if (key === "outside") {
            // 城外冷雨晦暗 + 首次握红布车 2.2s 暖琥珀回忆光
            const memW = Math.sin(clamp01(cue.outside.clothMemoryT) * Math.PI);
            this.keyLight.color = lerpColor3(0x7ca0d0, 0xf2c288, memW * 0.65);
            this.keyLight.intensity = 2.15 + memW * 0.7;
            this.keyLight.angleX = -46;
            this.keyLight.angleY = -28;
            this.fillLight.color = Color3(0x2c3c58);
            this.fillLight.intensity = 0.72;

            diff = 0.28 + memW * 0.10;
            spec = 0.20 + memW * 0.06;
            exp = 0.88 + memW * 0.14;
            heroLightColor = memW > 0.1 ? 0xffd29a : 0xa8c2e4;
            heroLightInt = 0.90 + memW * 0.55;

            const cartX = p.cartAxle * U2M;
            this.setPoint(2, cartX - 0.5, 2.6, 0.4, 0xffa852, (1.2 + memW * 4.4) * flk, 6.5);
            this.setPoint(3, ox + 22.8, 3.2, -3.5, 0xffc066, 2.2 * flk, 9.5); // 远方北塔方向微灯
        } else if (key === "village") {
            // 空村桌下极暗冷月硬光 + 拾荒者手提动态灯笼扫掠！
            const underTable = p.player.crouch && p.player.x >= p.ox + 286 && p.player.x <= p.ox + 432;
            this.keyLight.color = Color3(0x88aedc);
            this.keyLight.intensity = underTable ? 1.85 : 2.15;
            this.keyLight.angleX = -52;
            this.keyLight.angleY = -22;
            this.fillLight.color = Color3(0x202b40);
            this.fillLight.intensity = 0.58;

            diff = underTable ? 0.22 : 0.26;
            spec = 0.18;
            exp = underTable ? 0.80 : 0.85;
            heroLightColor = 0x9cb8dc;
            heroLightInt = underTable ? 0.55 : 0.82;
            heroLightRange = 2.4;

            // 拾荒者移动提灯点光源
            const sx = p.scavX * U2M;
            const sz = -p.scavDepth * U2M;
            this.setPoint(2, sx + 0.35, 1.35, sz + 0.2, 0xffa44c, 3.8 * flk, 6.8);
            this.setPoint(3, ox + 10.6, 1.6, 0.0, 0x9cc0ec, 1.6, 5.5); // 院门透入冷月光斑
        } else if (key === "forest") {
            // 密林深夜情绪谷底 → 溪湾鱼肚白破晓与水面塔灯
            const dawn = clamp01((p.player.x - (p.ox + 1100)) / 360);
            this.keyLight.color = lerpColor3(0x6480b2, 0xe8b27c, dawn);
            this.keyLight.intensity = lerp(1.95, 2.95, dawn);
            this.keyLight.angleX = lerp(-50, -32, dawn);
            this.keyLight.angleY = lerp(-34, 24, dawn);
            this.fillLight.color = lerpColor3(0x1f2b42, 0x5c6878, dawn);
            this.fillLight.intensity = lerp(0.56, 0.92, dawn);

            diff = lerp(0.24, 0.38, dawn);
            spec = lerp(0.18, 0.28, dawn);
            exp = lerp(0.84, 1.02, dawn);
            heroLightColor = dawn > 0.4 ? 0xf2cfa4 : 0x9ab4da;
            heroLightInt = 0.88;

            this.setPoint(2, ox + 23.4, 1.45, -1.35, 0xffb85e, 3.4 * flk, 7.5); // 溪湾石灯
            this.setPoint(3, ox + 28.5, 4.2, -5.5, 0xffc468, (2.2 + dawn * 2.8) * flk, 14.0); // 远山北塔
        } else if (key === "tower") {
            const isReunion = cue.tower.route === "soldier";
            const indoors = p.towerDoorOpen || p.phase === "tower-desk" || p.phase === "tower-given" || p.phase === "tower-end";
            if (isReunion) {
                // 同行团圆线：清晨暖阳穿透西窗 + 双灯暖照
                this.keyLight.color = Color3(0xffd69e);
                this.keyLight.intensity = 3.1;
                this.keyLight.angleX = -32;
                this.keyLight.angleY = 38;
                this.fillLight.color = Color3(0x887464);
                this.fillLight.intensity = 1.05;
                diff = 0.40;
                spec = 0.28;
                exp = 1.08;
                heroLightColor = 0xffe4bc;
                heroLightInt = 1.1;
            } else {
                // 独行留灯线：冷峻月夜 + 唯一一盏暖油灯改变整间值夜室
                const warm = indoors ? ((p.phase === "tower-given" || p.phase === "tower-end") ? 1.0 : 0.6) : 0.15;
                this.keyLight.color = lerpColor3(0x84a4d4, 0xd8b48c, warm * 0.45);
                this.keyLight.intensity = 2.2;
                this.keyLight.angleX = -46;
                this.keyLight.angleY = -26;
                this.fillLight.color = Color3(0x36445e);
                this.fillLight.intensity = 0.72;
                diff = 0.30 + warm * 0.08;
                spec = 0.22 + warm * 0.05;
                exp = 0.90 + warm * 0.14;
                heroLightColor = 0xffdca8;
                heroLightInt = 0.85;
            }
            if (towerLampPos !== undefined) {
                this.setPoint(2, towerLampPos.x, towerLampPos.y, towerLampPos.z, 0xffb254, towerLampPos.intensity * flk, 8.5);
            } else {
                this.setPoint(2, ox + 11.4, 1.5, -0.2, 0xffb254, 4.2 * flk, 8.5);
            }
            this.setPoint(3, ox + 8.6, 2.2, 0.8, isReunion ? 0xffd296 : 0x82a8de, 1.8, 6.5);
        } else if (key === "museum") {
            // 肃穆现代海防纪念展厅：聚光打亮残袖展柜 → 转灯向西窗外晨光灌满全厅！
            const lt = cue.museum.lampTurnT;
            this.keyLight.color = lerpColor3(0xc4d4ea, 0xffd296, lt);
            this.keyLight.intensity = lerp(1.75, 3.25, lt);
            this.keyLight.angleX = lerp(-56, -24, lt);
            this.keyLight.angleY = lerp(12, 68, lt);
            this.fillLight.color = lerpColor3(0x303848, 0x86745e, lt);
            this.fillLight.intensity = lerp(0.68, 1.15, lt);

            diff = lerp(0.28, 0.44, lt);
            spec = lerp(0.24, 0.32, lt);
            exp = lerp(0.90, 1.10, lt);
            heroLightColor = 0xdce6f4;
            heroLightInt = 0.75;

            this.setPoint(2, ox + 12.6, 2.8, -0.3, 0xfff0d4, 4.4, 7.2); // 中央残袖展柜顶射灯
            this.setPoint(3, ox + 22.8, 2.2, -0.8, 0xffc672, (1.4 + lt * 6.5), 14.0); // 西窗铜灯与天亮暖光
        }

        // 槽 1：主角克制呼吸轮廓光
        this.setPoint(1, px, py + 1.35, pz + 0.95, heroLightColor, heroLightInt, heroLightRange);

        // 槽 0（最高优先级）：火药陶瓮爆闪 / 明式鸟铳开火 85ms 瞬态点光
        if (impact.kegLightT > 0) {
            const k = clamp01(impact.kegLightT / 0.24);
            this.setPoint(0, impact.kegLightX * U2M, impact.kegLightY * U2M + 0.6, -impact.kegLightDepth * U2M, 0xff7828, 12.0 * k, 13.5);
        } else if (impact.muzzleFlashT > 0) {
            const m = clamp01(impact.muzzleFlashT / 0.085);
            this.setPoint(0, impact.muzzleX * U2M, impact.muzzleY * U2M, -impact.muzzleDepth * U2M + 0.2, 0xff9840, 8.5 * m, 7.5);
        } else {
            this.setPoint(0, 0, 0, 0, 0xffffff, 0, 1);
        }

        const v3 = getView3D();
        if (v3.setEnvironmentIntensity !== undefined) {
            v3.setEnvironmentIntensity(diff, spec, exp);
        }
    }
}
