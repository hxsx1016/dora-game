/**
 * 《向西守望》真 3D 深度测试战斗与环境特效池（world3d/vfx3d.ts）。
 *
 * 严格使用 3D Model3D 复用对象池（零运行时 GC、全深度测试）：
 * - 明式鸟铳枪口爆焰、灰白硝烟团、高速流光弹道曳尾；
 * - 敌方可见物理曳光弹丸实时 3D 追踪；
 * - 火药陶瓮大爆炸（炽焰核、冲击波环、漫天火星碎屑）；
 * - 材质分化命中碎屑（木掩体木屑 / 砖灰 / 铁盾金火花 / 敌兵暗红衣尘）；
 * - 3×3 慢时换弹弹效（引路灯 / 回声铃 / 劲推气浪）与擦弹疾风环；
 * - 投瓶抛物线轨迹、声波涟漪环、北塔热粥蒸汽与全场景氛围浮尘火星。
 */

import { Color, Color3, Content, Model3D, Node3D, Vec3 } from "Dora";
import { BOTTLE_FLY_TIME, GRAVITY, Play } from "Script/watch/play";
import { U2M } from "Script/watch/depth";
import { FrameEvents } from "Script/watch/fe/adapter";

const VFX_ORB_PATHS = ["assets/models3d/props/vfx_orb.glb"];
const VFX_RING_PATHS = ["assets/models3d/props/vfx_ring.glb"];
const VFX_SHARD_PATHS = ["assets/models3d/props/vfx_shard.glb"];
const VFX_TRACER_PATHS = ["assets/models3d/props/vfx_tracer.glb", "assets/models3d/props/vfx_orb.glb"];
const VFX_SMOKE_PATHS = ["assets/models3d/props/vfx_smoke.glb", "assets/models3d/props/vfx_orb.glb"];

function resolveFirstPath(paths: readonly string[]): string {
    for (const p of paths) {
        if (Content.exist(p)) return p;
    }
    return paths[paths.length - 1];
}

function safeMount(parent: Node3D.Type, path: string): Model3D.Type | undefined {
    if (!Content.exist(path)) return undefined;
    try {
        const m = Model3D(path);
        if (m === undefined) return undefined;
        if (m.parent !== undefined) {
            m.removeFromParent(false);
        }
        parent.addChild(m);
        m.visible = false;
        return m;
    } catch {
        return undefined;
    }
}

function tintModel(m: Model3D.Type | undefined, r: number, g: number, b: number, a: number, er: number, eg: number, eb: number): void {
    if (m === undefined) return;
    const mat = m.getMaterial(0);
    if (mat === undefined) return;
    mat.baseColor = Color(r, g, b, Math.max(0, Math.min(255, Math.round(a * 255))));
    mat.emissive = Color3((er << 16) | (eg << 8) | eb);
}

interface RingItem {
    m: Model3D.Type | undefined;
    active: boolean;
    x: number; y: number; z: number;
    t: number; dur: number;
    r0: number; r1: number;
    r: number; g: number; b: number;
}

interface ShardItem {
    m: Model3D.Type | undefined;
    active: boolean;
    x: number; y: number; z: number;
    vx: number; vy: number; vz: number;
    t: number; dur: number;
    spinX: number; spinY: number;
    scale: number;
    r: number; g: number; b: number;
    emissive: boolean;
    grav: number;
}

interface SmokeItem {
    m: Model3D.Type | undefined;
    active: boolean;
    x: number; y: number; z: number;
    vx: number; vy: number; vz: number;
    t: number; dur: number;
    s0: number; s1: number;
    r: number; g: number; b: number;
    emissive: boolean;
}

interface TracerItem {
    m: Model3D.Type | undefined;
    active: boolean;
    t: number; dur: number;
    x: number; y: number; z: number;
    yaw: number; pitch: number;
    len: number;
    r: number; g: number; b: number;
}

export class World3DVfxPool {
    private container = Node3D();
    private initialized = false;

    private rings: RingItem[] = [];
    private shards: ShardItem[] = [];
    private smokes: SmokeItem[] = [];
    private tracers: TracerItem[] = [];
    private projOrbs: { m?: Model3D.Type }[] = [];
    private aimArcOrbs: { m?: Model3D.Type }[] = [];
    private dustOrbs: { m: Model3D.Type | undefined; phase: number; ox: number; oy: number; oz: number }[] = [];
    private time = 0;

    constructor(root: Node3D.Type) {
        root.addChild(this.container);
    }

    private ensurePool(): void {
        if (this.initialized) return;
        this.initialized = true;

        const orbPath = resolveFirstPath(VFX_ORB_PATHS);
        const ringPath = resolveFirstPath(VFX_RING_PATHS);
        const shardPath = resolveFirstPath(VFX_SHARD_PATHS);
        const tracerPath = resolveFirstPath(VFX_TRACER_PATHS);
        const smokePath = resolveFirstPath(VFX_SMOKE_PATHS);

        let i = 0;
        for (i = 0; i < 8; i++) {
            this.rings.push({ m: safeMount(this.container, ringPath), active: false, x: 0, y: 0, z: 0, t: 0, dur: 0.5, r0: 0.2, r1: 2.0, r: 240, g: 200, b: 140 });
        }
        for (i = 0; i < 24; i++) {
            this.shards.push({ m: safeMount(this.container, shardPath), active: false, x: 0, y: 0, z: 0, vx: 0, vy: 0, vz: 0, t: 0, dur: 0.6, spinX: 0, spinY: 0, scale: 0.08, r: 220, g: 180, b: 120, emissive: false, grav: 9.2 });
        }
        for (i = 0; i < 16; i++) {
            this.smokes.push({ m: safeMount(this.container, smokePath), active: false, x: 0, y: 0, z: 0, vx: 0, vy: 0, vz: 0, t: 0, dur: 0.6, s0: 0.1, s1: 0.5, r: 210, g: 210, b: 215, emissive: false });
        }
        for (i = 0; i < 6; i++) {
            this.tracers.push({ m: safeMount(this.container, tracerPath), active: false, t: 0, dur: 0.1, x: 0, y: 0, z: 0, yaw: 0, pitch: 0, len: 1.0, r: 255, g: 210, b: 120 });
        }
        for (i = 0; i < 10; i++) {
            this.projOrbs.push({ m: safeMount(this.container, orbPath) });
        }
        for (i = 0; i < 10; i++) {
            this.aimArcOrbs.push({ m: safeMount(this.container, orbPath) });
        }
        for (i = 0; i < 12; i++) {
            this.dustOrbs.push({
                m: safeMount(this.container, orbPath),
                phase: i * 1.73,
                ox: ((i * 7) % 11) - 5.5,
                oy: 0.4 + ((i * 3) % 5) * 0.55,
                oz: (((i * 5) % 7) - 3) * 0.65,
            });
        }
    }

    hideAll(): void {
        for (const r of this.rings) { r.active = false; if (r.m !== undefined) r.m.visible = false; }
        for (const s of this.shards) { s.active = false; if (s.m !== undefined) s.m.visible = false; }
        for (const sm of this.smokes) { sm.active = false; if (sm.m !== undefined) sm.m.visible = false; }
        for (const tr of this.tracers) { tr.active = false; if (tr.m !== undefined) tr.m.visible = false; }
        for (const po of this.projOrbs) { if (po.m !== undefined) po.m.visible = false; }
        for (const ao of this.aimArcOrbs) { if (ao.m !== undefined) ao.m.visible = false; }
        for (const d of this.dustOrbs) { if (d.m !== undefined) d.m.visible = false; }
    }

    spawnRing(gx: number, gy: number, gDepth: number, r0: number, r1: number, dur: number, r: number, g: number, b: number): void {
        this.ensurePool();
        for (const it of this.rings) {
            if (!it.active) {
                it.active = true;
                it.x = gx * U2M;
                it.y = gy * U2M + 0.04;
                it.z = -gDepth * U2M;
                it.t = 0;
                it.dur = dur;
                it.r0 = r0;
                it.r1 = r1;
                it.r = r; it.g = g; it.b = b;
                return;
            }
        }
    }

    spawnBurst(
        gx: number, gy: number, gDepth: number,
        count: number, speed: number, scale: number,
        r: number, g: number, b: number, emissive: boolean = false,
    ): void {
        this.ensurePool();
        const wx = gx * U2M;
        const wy = gy * U2M;
        const wz = -gDepth * U2M;
        let spawned = 0;
        for (const it of this.shards) {
            if (!it.active) {
                const ang = (spawned / Math.max(1, count)) * Math.PI * 2 + this.time * 3.7;
                const spd = speed * (0.55 + ((spawned * 37) % 10) * 0.08);
                it.active = true;
                it.x = wx;
                it.y = wy;
                it.z = wz;
                it.vx = Math.cos(ang) * spd;
                it.vy = speed * (0.45 + ((spawned * 19) % 10) * 0.07);
                it.vz = Math.sin(ang) * spd * 0.65;
                it.t = 0;
                it.dur = 0.42 + ((spawned * 13) % 5) * 0.08;
                it.spinX = 240 + spawned * 45;
                it.spinY = 180 + spawned * 60;
                it.scale = scale;
                it.r = r; it.g = g; it.b = b;
                it.emissive = emissive;
                it.grav = 9.8;
                spawned += 1;
                if (spawned >= count) break;
            }
        }
    }

    spawnSmoke(gx: number, gy: number, gDepth: number, vx: number, vy: number, s0: number, s1: number, dur: number, r: number, g: number, b: number, emissive: boolean = false): void {
        this.ensurePool();
        for (const it of this.smokes) {
            if (!it.active) {
                it.active = true;
                it.x = gx * U2M;
                it.y = gy * U2M;
                it.z = -gDepth * U2M;
                it.vx = vx;
                it.vy = vy;
                it.vz = (Math.sin(this.time * 19.3) * 0.25);
                it.t = 0;
                it.dur = dur;
                it.s0 = s0;
                it.s1 = s1;
                it.r = r; it.g = g; it.b = b;
                it.emissive = emissive;
                return;
            }
        }
    }

    spawnTracer(x0: number, y0: number, d0: number, x1: number, y1: number, d1: number, hit: boolean): void {
        this.ensurePool();
        const wx0 = x0 * U2M, wy0 = y0 * U2M, wz0 = -d0 * U2M;
        const wx1 = x1 * U2M, wy1 = y1 * U2M, wz1 = -d1 * U2M;
        const dx = wx1 - wx0, dy = wy1 - wy0, dz = wz1 - wz0;
        const len = Math.max(0.2, Math.sqrt(dx * dx + dy * dy + dz * dz));
        const yaw = Math.atan2(dx, dz) * 180 / Math.PI;
        const hLen = Math.max(0.001, Math.sqrt(dx * dx + dz * dz));
        const pitch = -Math.atan2(dy, hLen) * 180 / Math.PI;
        for (const it of this.tracers) {
            if (!it.active) {
                it.active = true;
                it.t = 0;
                it.dur = hit ? 0.11 : 0.085;
                it.x = (wx0 + wx1) * 0.5;
                it.y = (wy0 + wy1) * 0.5;
                it.z = (wz0 + wz1) * 0.5;
                it.yaw = yaw;
                it.pitch = pitch;
                it.len = len;
                it.r = 255;
                it.g = hit ? 178 : 226;
                it.b = hit ? 94 : 158;
                return;
            }
        }
    }

    ingestEvents(ev: FrameEvents, p: Play): void {
        if (ev.shotFired && ev.shotTrace !== undefined) {
            const tr = ev.shotTrace;
            const d0 = tr.z0 ?? p.player.depth;
            const d1 = tr.z1 ?? p.player.depth;
            this.spawnTracer(tr.x0, tr.y0, d0, tr.x1, tr.y1, d1, ev.shotHit);
            // 枪口火光球 + 滚滚明代黑火药灰白烟团
            this.spawnSmoke(tr.x0, tr.y0, d0, p.player.facing * 0.9, 0.35, 0.16, 0.34, 0.10, 255, 192, 92, true);
            this.spawnSmoke(tr.x0 + p.player.facing * 8, tr.y0 + 3, d0, p.player.facing * 0.55, 0.55, 0.12, 0.62, 0.58, 188, 192, 198, false);
            this.spawnSmoke(tr.x0 + p.player.facing * 14, tr.y0 + 6, d0, p.player.facing * 0.32, 0.72, 0.10, 0.50, 0.72, 152, 156, 162, false);

            if (ev.shotHit) {
                this.spawnBurst(tr.x1, tr.y1, d1, 8, 3.2, 0.065, 200, 62, 48, true);
                this.spawnRing(tr.x1, Math.max(4, tr.y1 - 36), d1, 0.18, 1.05, 0.32, 232, 118, 72);
            } else {
                // 命中木石掩体飞溅木屑/灰尘
                this.spawnBurst(tr.x1, tr.y1, d1, 5, 2.4, 0.055, 194, 178, 148, false);
                this.spawnSmoke(tr.x1, tr.y1, d1, 0, 0.4, 0.08, 0.36, 0.42, 165, 160, 152, false);
            }
        }

        if (ev.kegExploded) {
            this.spawnSmoke(ev.kegExplodeX, ev.kegExplodeY + 18, ev.kegExplodeDepth, 0, 1.2, 0.45, 2.65, 0.42, 255, 148, 48, true);
            this.spawnSmoke(ev.kegExplodeX, ev.kegExplodeY + 26, ev.kegExplodeDepth, 0.2, 1.8, 0.55, 3.1, 0.95, 76, 70, 66, false);
            this.spawnRing(ev.kegExplodeX, ev.kegExplodeY + 8, ev.kegExplodeDepth, 0.35, 3.8, 0.48, 255, 162, 64);
            this.spawnBurst(ev.kegExplodeX, ev.kegExplodeY + 22, ev.kegExplodeDepth, 16, 5.4, 0.095, 255, 138, 46, true);
        }

        if (ev.coverDeflect) {
            this.spawnBurst(p.player.x + p.player.facing * 20, p.player.y + 42, p.player.depth, 6, 2.8, 0.055, 212, 194, 158, false);
        }

        if (ev.grazeDodge) {
            this.spawnRing(p.player.x, p.player.y + 18, p.player.depth, 0.25, 1.35, 0.28, 136, 224, 232);
        }

        if (ev.knockPulse) {
            this.spawnRing(ev.knockX, Math.max(8, ev.knockY), p.player.depth, 0.14, 1.15, 0.45, 238, 208, 154);
        }

        if (ev.bottleLanded) {
            this.spawnRing(ev.bottleLandX, Math.max(4, ev.bottleLandY), p.bottleLandDepth ?? 0, 0.22, 2.45, 0.65, 230, 196, 136);
            this.spawnBurst(ev.bottleLandX, Math.max(8, ev.bottleLandY + 6), p.bottleLandDepth ?? 0, 7, 2.4, 0.055, 176, 138, 102, false);
        }

        if (ev.reloadApplied) {
            const ef = ev.reloadAppliedEffect;
            if (ef === "light") {
                this.spawnRing(p.player.x, p.player.y + 44, p.player.depth, 0.25, 2.8, 0.42, 255, 216, 118);
            } else if (ef === "echo") {
                this.spawnRing(p.player.x, p.player.y + 44, p.player.depth, 0.25, 3.2, 0.52, 138, 214, 232);
            } else if (ef === "knockback" || ef === "push") {
                this.spawnRing(p.player.x + p.player.facing * 32, p.player.y + 38, p.player.depth, 0.22, 2.1, 0.34, 240, 156, 86);
            }
        }
    }

    spawnSteam(gx: number, gy: number, gDepth: number): void {
        this.spawnSmoke(gx, gy, gDepth, 0.04, 0.38, 0.045, 0.18, 1.35, 240, 236, 226, false);
    }

    update(p: Play | undefined, dt: number, camEyeX: number, isTitle: boolean = false): void {
        this.ensurePool();
        const paused = p !== undefined && p.paused;
        const safeDt = paused ? 0 : Math.min(0.05, Math.max(0, dt));
        this.time += safeDt;

        // 1. 扩散波纹环
        for (const it of this.rings) {
            if (!it.active) continue;
            it.t += safeDt;
            const u = it.t / Math.max(0.01, it.dur);
            if (u >= 1) {
                it.active = false;
                if (it.m !== undefined) it.m.visible = false;
                continue;
            }
            if (it.m !== undefined) {
                const rad = it.r0 + (it.r1 - it.r0) * (1 - (1 - u) * (1 - u));
                it.m.visible = true;
                it.m.position = Vec3(it.x, it.y, it.z);
                it.m.scale = Vec3(rad, 1, rad);
                tintModel(it.m, it.r, it.g, it.b, (1 - u) * 0.85, Math.round(it.r * 0.5), Math.round(it.g * 0.5), Math.round(it.b * 0.5));
            }
        }

        // 2. 物理碎屑/火星
        for (const it of this.shards) {
            if (!it.active) continue;
            it.t += safeDt;
            const u = it.t / Math.max(0.01, it.dur);
            if (u >= 1) {
                it.active = false;
                if (it.m !== undefined) it.m.visible = false;
                continue;
            }
            it.vy -= it.grav * safeDt;
            it.x += it.vx * safeDt;
            it.y = Math.max(0.02, it.y + it.vy * safeDt);
            it.z += it.vz * safeDt;
            if (it.m !== undefined) {
                const s = it.scale * (1 - u * 0.55);
                it.m.visible = true;
                it.m.position = Vec3(it.x, it.y, it.z);
                it.m.angles = Vec3(it.t * it.spinX, it.t * it.spinY, 0);
                it.m.scale = Vec3(s, s, s);
                tintModel(it.m, it.r, it.g, it.b, 1 - u, it.emissive ? it.r : 0, it.emissive ? it.g : 0, it.emissive ? it.b : 0);
            }
        }

        // 3. 硝烟与蒸汽
        for (const it of this.smokes) {
            if (!it.active) continue;
            it.t += safeDt;
            const u = it.t / Math.max(0.01, it.dur);
            if (u >= 1) {
                it.active = false;
                if (it.m !== undefined) it.m.visible = false;
                continue;
            }
            it.x += it.vx * safeDt;
            it.y += it.vy * safeDt;
            it.z += it.vz * safeDt;
            if (it.m !== undefined) {
                const s = it.s0 + (it.s1 - it.s0) * Math.sqrt(u);
                it.m.visible = true;
                it.m.position = Vec3(it.x, it.y, it.z);
                it.m.scale = Vec3(s, s, s);
                const alpha = (1 - u) * (it.emissive ? 0.92 : 0.45);
                tintModel(it.m, it.r, it.g, it.b, alpha, it.emissive ? it.r : 0, it.emissive ? it.g : 0, it.emissive ? it.b : 0);
            }
        }

        // 4. 鸟铳高速弹道曳尾
        for (const it of this.tracers) {
            if (!it.active) continue;
            it.t += safeDt;
            const u = it.t / Math.max(0.01, it.dur);
            if (u >= 1) {
                it.active = false;
                if (it.m !== undefined) it.m.visible = false;
                continue;
            }
            if (it.m !== undefined) {
                it.m.visible = true;
                it.m.position = Vec3(it.x, it.y, it.z);
                it.m.angles = Vec3(it.pitch, it.yaw, 0);
                it.m.scale = Vec3(0.025 * (1 - u * 0.5), 0.025 * (1 - u * 0.5), it.len * 0.5);
                tintModel(it.m, it.r, it.g, it.b, 1 - u, it.r, it.g, it.b);
            }
        }

        // 5. 敌方可见高速物理曳光弹丸（可翻滚闪避！）
        const projs = p !== undefined && p.projectiles !== undefined ? p.projectiles : [];
        let pi = 0;
        for (pi = 0; pi < this.projOrbs.length; pi++) {
            const m = this.projOrbs[pi].m;
            if (m === undefined) continue;
            const pr = projs[pi];
            if (pr !== undefined && pr.alive) {
                m.visible = true;
                m.position = Vec3(pr.x * U2M, pr.y * U2M, -pr.depth * U2M);
                m.scale = Vec3(0.075, 0.055, 0.14);
                tintModel(m, 255, 130, 58, 0.96, 255, 96, 36);
            } else {
                m.visible = false;
            }
        }

        // 6. 空村投瓶 3D 虚线抛物线预览
        const showAim = p !== undefined && p.room.key === "village" && p.hasBottle && p.aimHold > 0;
        let ai = 0;
        for (ai = 0; ai < this.aimArcOrbs.length; ai++) {
            const m = this.aimArcOrbs[ai].m;
            if (m === undefined) continue;
            if (!showAim || p === undefined) {
                m.visible = false;
                continue;
            }
            const frac = (ai + 1) / (this.aimArcOrbs.length + 1);
            const t = frac * BOTTLE_FLY_TIME;
            const bx0 = p.player.x;
            const by0 = p.player.y + 34;
            const bd0 = p.player.depth;
            const tx = p.bottleAimX >= 0 ? p.bottleAimX : p.aimX;
            const ty = p.bottleAimX >= 0 ? p.bottleAimY : 0;
            const td = p.bottleAimDepth;
            const vx = (tx - bx0) / BOTTLE_FLY_TIME;
            const vd = (td - bd0) / BOTTLE_FLY_TIME;
            const vy = (ty - by0 + 0.5 * GRAVITY * BOTTLE_FLY_TIME * BOTTLE_FLY_TIME) / BOTTLE_FLY_TIME;
            const ax = bx0 + vx * t;
            const ay = Math.max(2, by0 + vy * t - 0.5 * GRAVITY * t * t);
            const ad = bd0 + vd * t;
            m.visible = true;
            m.position = Vec3(ax * U2M, ay * U2M, -ad * U2M);
            const s = 0.042;
            m.scale = Vec3(s, s, s);
            tintModel(m, 245, 214, 146, 0.78, 220, 176, 98);
        }

        // 7. 场景飘飞火星 / 暖尘 / 萤点
        const roomKey = p !== undefined ? p.room.key : "title";
        const isEmber = isTitle || roomKey === "city_night";
        const isWarmDust = roomKey === "tower" || roomKey === "north_road";
        const baseX = isTitle ? 0 : camEyeX;
        for (const d of this.dustOrbs) {
            if (d.m === undefined) continue;
            if (roomKey === "museum") {
                d.m.visible = false;
                continue;
            }
            d.m.visible = true;
            const tt = this.time * (isEmber ? 0.85 : 0.45) + d.phase;
            const x = baseX + d.ox + Math.sin(tt * 1.1) * 0.55;
            const y = ((d.oy + (isEmber ? tt * 0.55 : Math.sin(tt * 0.8) * 0.25)) % 3.6) + 0.25;
            const z = d.oz + Math.cos(tt * 0.7) * 0.35;
            d.m.position = Vec3(x, y, z);
            const s = isEmber ? 0.024 : 0.018;
            d.m.scale = Vec3(s, s, s);
            if (isEmber) {
                tintModel(d.m, 255, 142, 64, 0.75, 255, 118, 38);
            } else if (isWarmDust) {
                tintModel(d.m, 246, 218, 162, 0.48, 198, 160, 96);
            } else {
                tintModel(d.m, 162, 194, 228, 0.38, 86, 128, 176);
            }
        }
    }
}
