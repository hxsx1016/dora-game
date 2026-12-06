/**
 * 《向西守望》真 3D 深度测试特效池（xiaoman3d_vfx.ts）。
 *
 * 彻底取代 3D 场景中的平面 2D 叠层点/圆/碎屑，使所有特效真实参与 3D 透视与深度遮挡：
 * - 投瓶瞄准抛物线 3D 光珠（18 枚 vfx_orb.glb）与 3D 落点光环（vfx_ring.glb）；
 * - 声波扩散 3D 地环（vfx_ring.glb，按铁盆/硬砖/软土染色）；
 * - 瓶片/枯枝/叩门灰尘 3D 翻滚碎屑（vfx_shard.glb）；
 * - 3D 空间浮尘/林间冷孢/热粥蒸汽/城门 19 秒寒夜呼气白雾（vfx_orb.glb 池）。
 */

import { Color, Color3, Model3D, Node3D, Vec3 } from "Dora";
import { BOTTLE_FLY_TIME, GRAVITY, Play } from "Script/watch/play";

const PATH_ORB   = "assets/xiaoman3d/vfx_orb.glb";
const PATH_RING  = "assets/xiaoman3d/vfx_ring.glb";
const PATH_SHARD = "assets/xiaoman3d/vfx_shard.glb";

const AIM_BEAD_COUNT = 18;
const MAX_RINGS = 6;
const MAX_SHARDS = 28;
const MAX_MOTES = 16;
const MAX_WISPS = 14;

interface EchoRingState {
    x: number;
    y: number;
    depth: number;
    age: number;
    duration: number;
    maxRadius: number;
    kind: "brick" | "iron" | "soft";
}

interface ShardState {
    x: number;
    y: number;
    depth: number;
    vx: number;
    vy: number;
    vz: number;
    rx: number;
    ry: number;
    rz: number;
    vrx: number;
    vry: number;
    vrz: number;
    life: number;
    maxLife: number;
    scale: number;
    r: number;
    g: number;
    b: number;
}

interface WispState {
    x: number;
    y: number;
    z: number;
    vx: number;
    vy: number;
    vz: number;
    life: number;
    maxLife: number;
    baseScale: number;
    r: number;
    g: number;
    b: number;
}

function mountPoolModel(parent: Node3D.Type, path: string): Model3D.Type {
    const m = Model3D(path);
    if (m.parent !== undefined) {
        m.removeFromParent(false);
    }
    parent.addChild(m);
    m.visible = false;
    return m;
}

function tintModel(m: Model3D.Type, r: number, g: number, b: number, a: number = 255): void {
    const mat = m.getMaterial(0);
    if (mat !== undefined) {
        mat.baseColor = Color(r, g, b, a);
        mat.emissive = Color3(r, g, b);
    }
}

function clamp01(v: number): number {
    if (v <= 0) return 0;
    if (v >= 1) return 1;
    return v;
}

export class Xiaoman3DVfx {
    private container = Node3D();
    private aimBeads: Model3D.Type[] = [];
    private aimRing: Model3D.Type | undefined;
    private ringPool: Model3D.Type[] = [];
    private shardPool: Model3D.Type[] = [];
    private motePool: Model3D.Type[] = [];
    private wispPool: Model3D.Type[] = [];

    private rings: EchoRingState[] = [];
    private shards: ShardState[] = [];
    private wisps: WispState[] = [];
    private time = 0;

    constructor(root: Node3D.Type) {
        root.addChild(this.container);
    }

    clear(): void {
        this.rings = [];
        this.shards = [];
        this.wisps = [];
        this.hideAll();
    }

    hideAll(): void {
        let i = 0;
        for (i = 0; i < this.aimBeads.length; i++) this.aimBeads[i].visible = false;
        if (this.aimRing !== undefined) this.aimRing.visible = false;
        for (i = 0; i < this.ringPool.length; i++) this.ringPool[i].visible = false;
        for (i = 0; i < this.shardPool.length; i++) this.shardPool[i].visible = false;
        for (i = 0; i < this.motePool.length; i++) this.motePool[i].visible = false;
        for (i = 0; i < this.wispPool.length; i++) this.wispPool[i].visible = false;
    }

    getActiveRingCount(): number {
        return this.rings.length;
    }

    spawnBottleImpact(x: number, y: number, depth: number, kind: "brick" | "iron" | "soft"): void {
        if (kind === "iron") {
            this.rings.push({ x, y, depth, age: 0, duration: 1.05, maxRadius: 96, kind });
            this.rings.push({ x, y, depth, age: -0.22, duration: 1.15, maxRadius: 122, kind });
        } else if (kind === "brick") {
            this.rings.push({ x, y, depth, age: 0, duration: 0.62, maxRadius: 68, kind });
        } else {
            this.rings.push({ x, y, depth, age: 0, duration: 0.45, maxRadius: 26, kind });
        }

        const count = kind === "soft" ? 5 : 10;
        const colR = kind === "iron" ? 216 : (kind === "brick" ? 204 : 118);
        const colG = kind === "iron" ? 230 : (kind === "brick" ? 154 : 98);
        const colB = kind === "iron" ? 246 : (kind === "brick" ? 108 : 76);
        let i = 0;
        for (i = 0; i < count; i++) {
            const frac = (i / count) - 0.5;
            const zSign = (i % 2 === 0 ? 1 : -1) * (0.4 + (i % 3) * 0.25);
            this.shards.push({
                x: x + frac * 10,
                y: y + 4,
                depth,
                vx: frac * (kind === "soft" ? 45 : 145),
                vy: (kind === "soft" ? 52 : 122) + (i % 3) * 28,
                vz: zSign * (kind === "soft" ? 25 : 68),
                rx: i * 37,
                ry: i * 53,
                rz: i * 29,
                vrx: 340 * (i % 2 === 0 ? 1 : -1),
                vry: 280,
                vrz: 420 * (i % 3 === 0 ? -1 : 1),
                life: 0,
                maxLife: kind === "soft" ? 0.36 : 0.52,
                scale: kind === "soft" ? 0.72 : 1.0,
                r: colR,
                g: colG,
                b: colB,
            });
        }
    }

    spawnWoodSplinters(x: number, y: number, depth: number): void {
        let k = 0;
        for (k = 0; k < 6; k++) {
            const f = (k / 6) - 0.5;
            this.shards.push({
                x: x + f * 12,
                y: y + 3,
                depth,
                vx: f * 95,
                vy: 70 + (k % 3) * 24,
                vz: (k % 2 === 0 ? 1 : -1) * 42,
                rx: k * 41,
                ry: k * 23,
                rz: k * 67,
                vrx: 360,
                vry: -280,
                vrz: 450,
                life: 0,
                maxLife: 0.44,
                scale: 0.82,
                r: 162,
                g: 134,
                b: 98,
            });
        }
    }

    /** 钻入或拨动森林隐蔽高草丛时，散落几片冷月青绿草叶作为清晰触觉反馈。 */
    spawnBushLeaves(x: number, y: number, depth: number): void {
        let k = 0;
        for (k = 0; k < 4; k++) {
            const f = (k / 4) - 0.375;
            this.shards.push({
                x: x + f * 16,
                y: y + 18 + (k % 2) * 10,
                depth: depth + (k % 2 === 0 ? 8 : -8),
                vx: f * 48,
                vy: 42 + (k % 3) * 14,
                vz: (k % 2 === 0 ? 1 : -1) * 26,
                rx: k * 33,
                ry: k * 57,
                rz: k * 19,
                vrx: 180,
                vry: -210,
                vrz: 240,
                life: 0,
                maxLife: 0.58,
                scale: 0.62,
                r: 108,
                g: 172,
                b: 138,
            });
        }
    }

    spawnKnockDust(worldX: number, worldY: number, worldZ: number): void {
        let k = 0;
        for (k = 0; k < 5; k++) {
            const f = (k / 5) - 0.5;
            this.shards.push({
                x: worldX * 100 - 4,
                y: worldY * 100 + f * 26,
                depth: -worldZ * 100 + f * 18,
                vx: -28 - (k % 3) * 14,
                vy: 16 + (k % 2) * 18,
                vz: f * 28,
                rx: k * 20,
                ry: k * 45,
                rz: 0,
                vrx: 160,
                vry: 200,
                vrz: 140,
                life: 0,
                maxLife: 0.55,
                scale: 0.52,
                r: 176,
                g: 158,
                b: 130,
            });
        }
    }

    /** 在指定 3D 世界坐标（米）生成上升蒸汽或寒夜呼气白雾 */
    spawnWisp(x: number, y: number, z: number, vx: number, vy: number, vz: number, scale: number, r: number, g: number, b: number, maxLife: number = 1.4): void {
        if (this.wisps.length >= MAX_WISPS) {
            return;
        }
        this.wisps.push({ x, y, z, vx, vy, vz, life: 0, maxLife, baseScale: scale, r, g, b });
    }

    update(p: Play, dt: number, centerWorldX: number): void {
        const paused = p.paused || dt <= 0;
        const safeDt = paused ? 0 : Math.min(0.05, dt);
        if (!paused) {
            this.time += safeDt;
        }

        // 1. 投瓶 3D 抛物线光珠与落点 3D 光环（严格深度测试，绝不穿透桌面与墙体）
        this.updateBottleAim3D(p);

        // 2. 推进 3D 声波扩散环
        this.updateRings3D(safeDt);

        // 3. 推进 3D 翻滚碎屑
        this.updateShards3D(safeDt);

        // 4. 推进 3D 蒸汽 / 寒夜白气
        this.updateWisps3D(safeDt);

        // 5. 房间 3D 纵深浮尘 / 冷月微光点（替代平面 2D screenVfx 点）
        this.updateAmbientMotes3D(p, centerWorldX);
    }

    private updateBottleAim3D(p: Play): void {
        const showAim = p.hasBottle && p.aimHold > 0 && p.bottleAimX >= 0;
        if (!showAim) {
            let i = 0;
            for (i = 0; i < this.aimBeads.length; i++) this.aimBeads[i].visible = false;
            if (this.aimRing !== undefined) this.aimRing.visible = false;
            return;
        }

        if (this.aimBeads.length === 0) {
            let i = 0;
            for (i = 0; i < AIM_BEAD_COUNT; i++) {
                const m = mountPoolModel(this.container, PATH_ORB);
                tintModel(m, 246, 218, 148, 230);
                this.aimBeads.push(m);
            }
        }
        if (this.aimRing === undefined) {
            this.aimRing = mountPoolModel(this.container, PATH_RING);
            tintModel(this.aimRing, 246, 220, 152, 220);
        }

        const endX = p.bottleAimX;
        const endY = p.bottleAimY;
        const x0 = p.player.x + (endX >= p.player.x ? 10 : -10);
        const y0 = p.player.y + p.player.h * 0.7;
        const duration = BOTTLE_FLY_TIME;
        const vx = (endX - x0) / duration;
        const vy = (endY - y0 + 0.5 * GRAVITY * duration * duration) / duration;

        let i = 0;
        for (i = 0; i < AIM_BEAD_COUNT; i++) {
            const frac = (i + 1) / AIM_BEAD_COUNT;
            const t = frac * duration;
            const depth = p.player.depth + (p.bottleAimDepth - p.player.depth) * frac;
            const x = x0 + vx * t;
            const y = y0 + vy * t - 0.5 * GRAVITY * t * t;
            const m = this.aimBeads[i];
            m.visible = true;
            m.position = Vec3(x / 100, y / 100, -depth / 100);
            const pulse = 0.62 + 0.28 * Math.sin(this.time * 6 - i * 0.45);
            m.scale = Vec3(pulse, pulse, pulse);
        }

        const ringPulse = 0.088 + 0.012 * Math.sin(this.time * 5.2);
        this.aimRing.visible = true;
        this.aimRing.position = Vec3(endX / 100, endY / 100 + 0.008, -p.bottleAimDepth / 100);
        this.aimRing.scale = Vec3(ringPulse, 1.0, ringPulse);
    }

    private updateRings3D(dt: number): void {
        const alive: EchoRingState[] = [];
        let i = 0;
        for (i = 0; i < this.rings.length; i++) {
            const r = this.rings[i];
            r.age += dt;
            if (r.age < r.duration) {
                alive.push(r);
            }
        }
        this.rings = alive;

        while (this.ringPool.length < Math.min(MAX_RINGS, this.rings.length)) {
            this.ringPool.push(mountPoolModel(this.container, PATH_RING));
        }

        let used = 0;
        for (i = 0; i < this.rings.length && used < MAX_RINGS; i++) {
            const r = this.rings[i];
            if (r.age < 0) continue;
            const prog = clamp01(r.age / r.duration);
            const radM = (8 + prog * r.maxRadius) / 100;
            const fade = 1 - prog;
            const m = this.ringPool[used];
            used += 1;
            m.visible = true;
            m.position = Vec3(r.x / 100, r.y / 100 + 0.01, -r.depth / 100);
            m.scale = Vec3(radM, 1.0, radM);
            if (r.kind === "iron") {
                tintModel(m, Math.round(212 * fade), Math.round(230 * fade), Math.round(248 * fade), Math.round(220 * fade));
            } else if (r.kind === "brick") {
                tintModel(m, Math.round(224 * fade), Math.round(196 * fade), Math.round(148 * fade), Math.round(190 * fade));
            } else {
                tintModel(m, Math.round(138 * fade), Math.round(122 * fade), Math.round(100 * fade), Math.round(135 * fade));
            }
        }
        for (i = used; i < this.ringPool.length; i++) {
            this.ringPool[i].visible = false;
        }
    }

    private updateShards3D(dt: number): void {
        const alive: ShardState[] = [];
        let i = 0;
        for (i = 0; i < this.shards.length; i++) {
            const s = this.shards[i];
            s.life += dt;
            if (s.life < s.maxLife) {
                s.x += s.vx * dt;
                s.y = Math.max(0, s.y + s.vy * dt);
                s.depth += s.vz * dt;
                s.vy -= 480 * dt;
                s.rx += s.vrx * dt;
                s.ry += s.vry * dt;
                s.rz += s.vrz * dt;
                alive.push(s);
            }
        }
        this.shards = alive;

        while (this.shardPool.length < Math.min(MAX_SHARDS, this.shards.length)) {
            this.shardPool.push(mountPoolModel(this.container, PATH_SHARD));
        }

        let used = 0;
        for (i = 0; i < this.shards.length && used < MAX_SHARDS; i++) {
            const s = this.shards[i];
            const fade = clamp01(1 - s.life / s.maxLife);
            const m = this.shardPool[used];
            used += 1;
            m.visible = true;
            m.position = Vec3(s.x / 100, s.y / 100, -s.depth / 100);
            m.angles = Vec3(s.rx, s.ry, s.rz);
            const sc = s.scale * (0.45 + 0.55 * fade);
            m.scale = Vec3(sc, sc, sc);
            tintModel(m, s.r, s.g, s.b, Math.round(235 * fade));
        }
        for (i = used; i < this.shardPool.length; i++) {
            this.shardPool[i].visible = false;
        }
    }

    private updateWisps3D(dt: number): void {
        const alive: WispState[] = [];
        let i = 0;
        for (i = 0; i < this.wisps.length; i++) {
            const w = this.wisps[i];
            w.life += dt;
            if (w.life < w.maxLife) {
                w.x += w.vx * dt + Math.sin(this.time * 3.1 + i * 1.7) * 0.015 * dt;
                w.y += w.vy * dt;
                w.z += w.vz * dt;
                alive.push(w);
            }
        }
        this.wisps = alive;

        while (this.wispPool.length < Math.min(MAX_WISPS, this.wisps.length)) {
            this.wispPool.push(mountPoolModel(this.container, PATH_ORB));
        }

        let used = 0;
        for (i = 0; i < this.wisps.length && used < MAX_WISPS; i++) {
            const w = this.wisps[i];
            const u = clamp01(w.life / w.maxLife);
            const env = Math.sin(u * Math.PI);
            const m = this.wispPool[used];
            used += 1;
            m.visible = true;
            m.position = Vec3(w.x, w.y, w.z);
            const sc = w.baseScale * (0.45 + 0.85 * u) * (0.55 + 0.45 * env);
            m.scale = Vec3(sc, sc * 1.35, sc);
            tintModel(
                m,
                Math.round(w.r * (0.45 + 0.55 * env)),
                Math.round(w.g * (0.45 + 0.55 * env)),
                Math.round(w.b * (0.45 + 0.55 * env)),
                Math.round(145 * env),
            );
        }
        for (i = used; i < this.wispPool.length; i++) {
            this.wispPool[i].visible = false;
        }
    }

    private updateAmbientMotes3D(p: Play, centerWorldX: number): void {
        if (this.motePool.length === 0) {
            let i = 0;
            for (i = 0; i < MAX_MOTES; i++) {
                this.motePool.push(mountPoolModel(this.container, PATH_ORB));
            }
        }

        const room = p.room.key;
        const isWorld = room === "xiaoman_journey";
        const warm = room === "tower" || (isWorld && (centerWorldX >= 49.5 || p.phase.indexOf("tower-") === 0));
        const forest = room === "forest" || (isWorld && centerWorldX >= 29.0 && centerWorldX < 49.5);
        const gate = room === "gate" || room === "city_night" || (isWorld && centerWorldX < 5.0);

        let i = 0;
        for (i = 0; i < MAX_MOTES; i++) {
            const m = this.motePool[i];
            const seed = i * 2.39996;
            const spanX = warm ? 3.2 : 5.6;
            const localX = (((i * 0.713 + this.time * (gate ? 0.14 : 0.045) * (0.5 + (i % 3) * 0.25)) % 1.0) - 0.5) * spanX;
            const baseY = 0.28 + ((i * 0.37) % 1.35) + Math.sin(this.time * 0.85 + seed) * 0.14;
            const baseZ = -0.85 + ((i * 0.43) % 1.85);
            const twinkle = 0.45 + 0.55 * Math.sin(this.time * 2.1 + seed * 1.7);
            const sc = (warm ? 0.34 : 0.28) * (0.65 + 0.35 * twinkle);

            m.visible = true;
            m.position = Vec3(centerWorldX + localX, baseY, baseZ);
            m.scale = Vec3(sc, sc, sc);
            if (warm) {
                tintModel(m, Math.round(235 * twinkle), Math.round(188 * twinkle), Math.round(108 * twinkle), 165);
            } else if (forest) {
                tintModel(m, Math.round(148 * twinkle), Math.round(196 * twinkle), Math.round(176 * twinkle), 145);
            } else {
                tintModel(m, Math.round(154 * twinkle), Math.round(184 * twinkle), Math.round(218 * twinkle), 140);
            }
        }
    }
}
