/**
 * 《向西守望》小满单人线全 3D 电影主场景控制器（xiaoman3d.ts）。
 *
 * 视觉对比与空间分工：
 * - 场景建筑（gate/outside/village/forest/tower.glb）与 NPC/道具采用暗黑写实 PBR 材质 + 实时阴影冷月光 + 叙事暖灯；
 * - 主角小满采用亮色纯体素 3D 角色（xiaoman.glb，含 13 套骨骼动画），支持 W/A/S/D 四向纵深行走与剧情动画；
 * - 全程使用通用 3D 正交基运镜导演（Xiaoman3DCamera）与真 3D 深度测试特效池（Xiaoman3DVfx），
 *   彻底消除 3D 剧情中的 2D 闪切、2D 贴图弹窗与平面叠层穿模，同时保持 worldToScreen / screenToWorld 0.00 px 严格互逆。
 */

import { Camera3D, Color, Director, DrawNode, Model3D, Node, Node3D, Size, Surface3D, Vec2, Vec3 } from "Dora";
import { BottlePoint, Play } from "Script/watch/play";
import { XIAOMAN_WORLD } from "Script/watch/rooms";
import { StageViewport, isMobilePlatform } from "Script/watch/platform";
import { CameraDirector, WorldProjection } from "Script/watch/fe/camera";
import { DualRouteSnapshot } from "Script/watch/fe/contract";
import { ActorsRenderer } from "Script/watch/fe/renderer/actors";
import { Xiaoman3DActor, Xiaoman3DActorDebug } from "Script/watch/fe/scenes/xiaoman3d_actor";
import { CinematicCamContext, Xiaoman3DCamera } from "Script/watch/fe/scenes/xiaoman3d_camera";
import { BASIN_DEPTH, BASIN_BASE_HEIGHT, Xiaoman3DEntities, Xiaoman3DEntitiesDebug } from "Script/watch/fe/scenes/xiaoman3d_entities";
import { Xiaoman3DVfx } from "Script/watch/fe/scenes/xiaoman3d_vfx";

const ROOM_MODELS: Record<string, string> = {
    city_night: "assets/xiaoman3d/gate.glb",
    gate: "assets/xiaoman3d/gate.glb",
    outside: "assets/xiaoman3d/outside.glb",
    village: "assets/xiaoman3d/village.glb",
    forest: "assets/xiaoman3d/forest.glb",
    tower: "assets/xiaoman3d/tower.glb",
};

const WORLD_CHUNKS: readonly { path: string; minX: number; maxX: number }[] = [
    { path: "assets/xiaoman3d/xm_world_0.glb", minX: -3.0, maxX: 18.5 },
    { path: "assets/xiaoman3d/xm_world_1.glb", minX: 18.5, maxX: 29.6 },
    { path: "assets/xiaoman3d/xm_world_2.glb", minX: 29.6, maxX: 39.0 },
    { path: "assets/xiaoman3d/xm_world_3.glb", minX: 39.0, maxX: 49.2 },
    { path: "assets/xiaoman3d/xm_world_4.glb", minX: 49.2, maxX: 56.8 },
];

interface View3DLike {
    setEnvironmentMap?: (path: string) => boolean;
    setEnvironmentIntensity?: (diffuse: number, specular: number, exposure?: number) => void;
    shadowMapSize?: number;
    stats?: { drawCalls: number; triangles: number; models: number; visibleModels: number };
}

export interface Xiaoman3DDebugState {
    active: boolean;
    room: string;
    cameraShot: string;
    actor: Xiaoman3DActorDebug;
    entities: Xiaoman3DEntitiesDebug;
    cameraPos: { x: number; y: number; z: number };
    cameraTarget: { x: number; y: number; z: number };
    drawCalls: number;
    visibleModels: number;
    effectsReady: boolean;
    groundSurfaceReady: boolean;
}

const EMPTY_CUE: CinematicCamContext = {
    tower: { active: false, seqElapsed: 0, doorOpenFrac: 0, knockFlash: 0 },
    gate: { active: false, morph: 0, effectiveMorph: 0, countTick: 0, reunionPixelReturn: 0 },
    outside: { clothMemoryT: 0, latchOpenT: 0 },
};

function getView3D(): View3DLike {
    return Director.entry as unknown as View3DLike;
}

function rayInterval(origin: number, slope: number, low: number, high: number): { min: number; max: number } {
    if (Math.abs(slope) < 0.000001) {
        return { min: origin >= low && origin <= high ? -Infinity : Infinity, max: Infinity };
    }
    const first = (low - origin) / slope;
    const last = (high - origin) / slope;
    return { min: Math.min(first, last), max: Math.max(first, last) };
}

/** GLB coordinates stay Y-up. Collision and interaction authority stays in rooms.ts/Play. */
export class Xiaoman3DScene implements WorldProjection {
    private root = Node3D();
    private cam3d = new Xiaoman3DCamera("xiaoman-follow");
    /** 保留公开 camera 引用，兼容 verify-fe04.lua 等外部引擎回归断言 */
    readonly camera: Camera3D.Type;
    private model: Model3D.Type | undefined;
    private worldChunks: Record<number, Model3D.Type | undefined> = {};
    private room = "";
    private active = false;
    private envConfigured = false;

    private actor: Xiaoman3DActor;
    /** 保留 entities 引用，兼容 verify-xiaoman3d.lua 实机检查 */
    readonly entities: Xiaoman3DEntities;
    private vfx3d: Xiaoman3DVfx;

    private host: Node.Type;
    private glow: DrawNode.Type | undefined;
    private effects: Surface3D.Type | undefined;
    private groundFx: DrawNode.Type | undefined;
    private groundSurface: Surface3D.Type | undefined;
    private surfacesReady = false;
    private shadows: Record<string, Surface3D.Type> = {};

    private p: Play | undefined;
    private time = 0;

    constructor(host: Node.Type) {
        this.host = host;
        this.camera = this.cam3d.camera;
        Director.entry.addChild(this.root);
        this.root.visible = false;

        this.actor = new Xiaoman3DActor(this.root);
        this.entities = new Xiaoman3DEntities(this.root);
        this.vfx3d = new Xiaoman3DVfx(this.root);

        host.onCleanup(() => {
            this.hide();
            this.root.removeFromParent();
        });
    }

    /** 惰性分配 3D 离屏贴地辅助画布（水面碎灯倒影、拾荒者视线扇形）；禁止在构造期创建裸 2D 节点以免被 Director.entry 收养 */
    private ensureSurfaces(): void {
        if (this.surfacesReady) {
            return;
        }
        this.surfacesReady = true;
        const mobile = isMobilePlatform();
        const texScale = mobile ? 0.5 : 1.0;

        let content: Node.Type | undefined;
        try {
            content = Node();
            content.scaleX = texScale;
            content.scaleY = texScale;
            const glow = DrawNode();
            content.addChild(glow);
            const effects = Surface3D(
                content,
                Size(20, 5),
                Size(Math.round(2000 * texScale), Math.round(500 * texScale)),
            );
            if (effects !== undefined) {
                effects.scaleX = -1;
                this.glow = glow;
                this.effects = effects;
                this.root.addChild(effects);
            } else {
                content.cleanup();
                this.glow = undefined;
                this.effects = undefined;
            }
        } catch {
            content?.cleanup();
            this.glow = undefined;
            this.effects = undefined;
        }

        let gContent: Node.Type | undefined;
        try {
            gContent = Node();
            gContent.scaleX = texScale;
            gContent.scaleY = texScale;
            const groundFx = DrawNode();
            gContent.addChild(groundFx);
            const gSurf = Surface3D(
                gContent,
                Size(20, 4),
                Size(Math.round(2000 * texScale), Math.round(400 * texScale)),
            );
            if (gSurf !== undefined) {
                gSurf.angles = Vec3(90, 0, 0);
                gSurf.scaleX = -1;
                this.groundFx = groundFx;
                this.groundSurface = gSurf;
                this.root.addChild(gSurf);
            } else {
                gContent.cleanup();
                this.groundFx = undefined;
                this.groundSurface = undefined;
            }
        } catch {
            gContent?.cleanup();
            this.groundFx = undefined;
            this.groundSurface = undefined;
        }
    }

    /** 若运行环境不支持 Surface3D，退回到挂在 host（Director.ui 侧）的隐藏画布，绝不向 Director.entry 泄漏 2D 子节点。 */
    private ensureFallbackDraw(existing: DrawNode.Type | undefined): DrawNode.Type {
        if (existing !== undefined) {
            return existing;
        }
        const dummy = DrawNode();
        dummy.visible = false;
        this.host.addChild(dummy);
        return dummy;
    }

    /**
     * 判定当前帧是否启用真 3D 场景：
     * - outside / village / forest / tower：visualMode === "lowpoly" 即启用真 3D；
     * - gate：实机游玩（非 rehearsal 2.5D 数学排演）在 gate-count / gate-wait / 女主 gate-walk
     *   以及男主重逢抬镜回切像素风完成前 (reunionPixelReturn < 0.96) 全程启用真 3D！
     */
    supports(p: Play, visualMode: string, view?: DualRouteSnapshot, gateReunionReturn: number = 0): boolean {
        if (p.room.key === "gate" || p.room.key === "city_night") {
            if (view !== undefined && view.dataSource === "rehearsal") {
                return false;
            }
            if (p.phase === "gate-count" || p.phase === "gate-wait") {
                return gateReunionReturn < 0.96;
            }
            if (p.phase === "gate-walk") {
                return (view !== undefined ? view.storyRoute : p.storyRoute) !== "soldier";
            }
            if (p.phase === "gate-hand") {
                return gateReunionReturn < 0.96;
            }
            return false;
        }
        return visualMode === "lowpoly" && (p.room.key === "xiaoman_journey" || ROOM_MODELS[p.room.key] !== undefined);
    }

    private unmountWorldChunks(): void {
        let i = 0;
        for (i = 0; i < WORLD_CHUNKS.length; i++) {
            const c = this.worldChunks[i];
            if (c !== undefined) {
                this.root.removeChild(c);
                delete this.worldChunks[i];
            }
        }
    }

    /** 无缝大世界 5 分块惰性加载与视距裁剪（xm_world_4 在 camX >= 39.5m 即保持可见，供溪湾松窗直望真实双层北塔）。 */
    private syncWorldChunks(camX: number): void {
        let i = 0;
        for (i = 0; i < WORLD_CHUNKS.length; i++) {
            const spec = WORLD_CHUNKS[i];
            const forceTowerView = i === 4 && camX >= 39.5;
            const shouldLoad = forceTowerView || (camX >= spec.minX - 24 && camX <= spec.maxX + 24);
            const shouldShow = forceTowerView || (camX >= spec.minX - 18 && camX <= spec.maxX + 18);
            let m = this.worldChunks[i];
            if (m === undefined && shouldLoad) {
                m = Model3D(spec.path);
                if (m.parent !== undefined) {
                    m.removeFromParent(false);
                }
                m.position = Vec3(0, 0, 0);
                this.root.addChild(m);
                this.worldChunks[i] = m;
            }
            if (m !== undefined) {
                m.visible = shouldShow;
            }
        }
    }

    private configureEnvironment(): void {
        if (this.envConfigured) {
            return;
        }
        const v3 = getView3D();
        if (v3.setEnvironmentMap !== undefined) {
            v3.setEnvironmentMap("");
        }
        if (v3.setEnvironmentIntensity !== undefined) {
            v3.setEnvironmentIntensity(0.38, 0.26, 1.08);
        }
        v3.shadowMapSize = isMobilePlatform() ? 512 : 1024;
        this.envConfigured = true;
    }

    /** 按五房情绪曲线动态驱动 3D 全局环境漫反射与曝光（消除原五房写死 1.08 曝光导致的平直明亮感） */
    private updateDynamicEnvironment(p: Play, cue: CinematicCamContext): void {
        const v3 = getView3D();
        if (v3.setEnvironmentIntensity === undefined) {
            return;
        }
        const key = p.room.key;
        let diff = 0.34;
        let spec = 0.24;
        let exp = 0.96;

        if (key === "xiaoman_journey") {
            const px = p.player.x;
            const memW = Math.sin(Math.max(0, Math.min(1, cue.outside.clothMemoryT)) * Math.PI);
            if (px >= XIAOMAN_WORLD.towerApproachX || p.phase.indexOf("tower-") === 0) {
                const indoors = p.towerDoorOpen || p.phase === "tower-desk" || p.phase === "tower-given" || p.phase === "tower-end";
                const warm = indoors
                    ? ((p.phase === "tower-given" || p.phase === "tower-end") ? 1.0 : Math.max(0, Math.min(1, (px - (XIAOMAN_WORLD.towerOffset + 455)) / 105)))
                    : 0;
                diff = 0.33 + warm * 0.07;
                spec = 0.24 + warm * 0.05;
                exp = 0.94 + warm * 0.14;
            } else if (px >= XIAOMAN_WORLD.culvertX1) {
                const dawn = Math.max(0, Math.min(1, (px - (XIAOMAN_WORLD.forestOffset + 1140)) / 310));
                diff = 0.29 + dawn * 0.07;
                spec = 0.21 + dawn * 0.05;
                exp = 0.89 + dawn * 0.10;
            } else if (px >= XIAOMAN_WORLD.outsideEndX) {
                const underTable = p.player.crouch && px >= XIAOMAN_WORLD.villageTableX0 - 18 && px <= XIAOMAN_WORLD.villageTableX1 + 16;
                diff = underTable ? 0.24 : 0.28;
                spec = 0.20;
                exp = underTable ? 0.82 : 0.86;
            } else {
                diff = 0.30 + memW * 0.08;
                spec = 0.22 + memW * 0.05;
                exp = 0.92 + memW * 0.12;
            }
        } else if (key === "gate" || key === "city_night") {
            const m = Math.max(0, Math.min(1, cue.gate.effectiveMorph));
            const silent = cue.gate.behindGateSilent === true;
            const imp = Math.max(0, Math.min(1, cue.gate.behindGateImpulse ?? 0));
            diff = 0.38 - 0.08 * m;
            spec = 0.26 - 0.04 * m;
            exp = 1.05 - (silent ? 0.16 : 0.11) * m + imp * 0.06;
        } else if (key === "outside") {
            const memW = Math.sin(Math.max(0, Math.min(1, cue.outside.clothMemoryT)) * Math.PI);
            diff = 0.30 + memW * 0.08;
            spec = 0.22 + memW * 0.05;
            exp = 0.92 + memW * 0.12;
        } else if (key === "village") {
            const underTable = p.player.crouch && p.player.x >= p.ox + 286 && p.player.x <= p.ox + 432;
            diff = underTable ? 0.24 : 0.28;
            spec = 0.20;
            exp = underTable ? 0.82 : 0.86;
        } else if (key === "forest") {
            const dawn = Math.max(0, Math.min(1, (p.player.x - (p.ox + 1140)) / 310));
            diff = 0.29 + dawn * 0.07;
            spec = 0.21 + dawn * 0.05;
            exp = 0.89 + dawn * 0.10;
        } else if (key === "tower") {
            const indoors = p.towerDoorOpen || p.phase === "tower-desk" || p.phase === "tower-given" || p.phase === "tower-end";
            const warm = indoors
                ? ((p.phase === "tower-given" || p.phase === "tower-end") ? 1.0 : Math.max(0, Math.min(1, (p.player.x - (p.ox + 455)) / 105)))
                : 0;
            diff = 0.33 + warm * 0.07;
            spec = 0.24 + warm * 0.05;
            exp = 0.94 + warm * 0.14;
        }
        v3.setEnvironmentIntensity(diff, spec, exp);
    }

    private restoreEnvironment(): void {
        if (!this.envConfigured) {
            return;
        }
        const v3 = getView3D();
        if (v3.setEnvironmentIntensity !== undefined) {
            v3.setEnvironmentIntensity(1.0, 1.0, 1.0);
        }
        this.envConfigured = false;
    }

    hide(): void {
        if (this.p !== undefined) this.p.bottleMapper = undefined;
        this.root.visible = false;
        this.actor.hide();
        this.entities.hide();
        this.vfx3d.hideAll();
        this.cam3d.reset();
        this.restoreEnvironment();
        if (this.active) {
            Director.removeCamera(this.camera);
            this.active = false;
        }
    }

    render(
        p: Play,
        cam: CameraDirector,
        actors: ActorsRenderer,
        dt: number,
        w: number,
        h: number,
        vp: StageViewport,
        _overlay: DrawNode.Type,
        cue: CinematicCamContext = EMPTY_CUE,
    ): void {
        this.p = p;
        const safeDt = p.paused ? 0 : dt;
        this.time += safeDt;

        const isWorld = p.room.key === "xiaoman_journey";
        if (this.room !== p.room.key) {
            if (this.model !== undefined) {
                this.root.removeChild(this.model);
                this.model = undefined;
            }
            if (!isWorld) {
                this.unmountWorldChunks();
                const loaded = Model3D(ROOM_MODELS[p.room.key]);
                if (loaded.parent !== undefined) {
                    loaded.removeFromParent(false);
                }
                this.model = loaded;
                this.root.addChild(loaded);
            }
            this.room = p.room.key;
        }

        const isCityGate = p.room.key === "city_night" && p.room.story?.gate !== undefined;
        const gateDoorOffset = isCityGate ? (p.room.story!.gate!.doorX - 860) : 0;

        if (this.model !== undefined) {
            this.model.position = Vec3((p.ox + gateDoorOffset) / 100, 0, 0);
        }

        this.configureEnvironment();
        if (!this.active) {
            Director.pushCamera(this.camera);
            this.active = true;
        }
        this.root.visible = true;

        // 注入实时门开/铁栓状态到镜头上下文，再更新全 3D 运镜导演
        const richCue: CinematicCamContext = {
            tower: {
                active: cue.tower.active,
                seqElapsed: cue.tower.seqElapsed,
                doorOpenFrac: this.entities.getTowerDoorOpenFrac(),
                knockFlash: cue.tower.knockFlash,
            },
            gate: cue.gate,
            outside: {
                clothMemoryT: cue.outside.clothMemoryT,
                latchOpenT: this.entities.getLatchLiftFrac(),
            },
        };

        this.cam3d.update(p, cam, safeDt, w, h, vp, richCue);
        cam.projection = this;
        if (p.room.key === "village" || isWorld) p.bottleMapper = this.villageBottlePoint;

        const eye = this.cam3d.getEye();
        if (isWorld) {
            this.syncWorldChunks(eye.x);
        }

        this.ensureSurfaces();
        const glow = this.ensureFallbackDraw(this.glow);
        this.glow = glow;
        const groundFx = this.ensureFallbackDraw(this.groundFx);
        this.groundFx = groundFx;

        // 无缝大世界让 20m 贴地 Surface3D 随相机水平坐标滑动，避免超出 ±10m 裁切声波/草影/倒影
        const centerX = isWorld
            ? Math.round(eye.x) * 100
            : (isCityGate ? (gateDoorOffset + 600) : ((p.room.minX + p.room.maxX) / 2));
        glow.x = -centerX;
        if (this.effects !== undefined) {
            this.effects.position = Vec3(centerX / 100, 0, -p.player.depth / 100 + 0.02);
        }
        groundFx.x = -centerX;
        groundFx.y = 0;
        if (this.groundSurface !== undefined) {
            this.groundSurface.position = Vec3(centerX / 100, 0.015, 0);
        }

        glow.clear();
        groundFx.clear();

        // 贴地接触影（配合主方向光实时阴影）
        for (const key in this.shadows) {
            this.shadows[key].visible = false;
        }
        const a = p.player;
        if (a.alive) {
            const ground = actors.supportGroundY(p, a);
            this.placeShadow("child", a.x, ground, a.depth, a.w * 0.56, 10,
                Math.max(0.24, 0.92 - (a.y - ground) / 170));
        }
        if (p.room.scavenger !== undefined && (!isWorld || Math.abs(p.scavX / 100 - eye.x) < 22.0)) {
            this.placeShadow("scavenger", p.scavX, p.room.scavenger.y, p.scavDepth, 17, 10, 0.85);
        }
        if ((p.room.key === "forest" || isWorld) && p.room.story?.dog !== undefined && (!isWorld || Math.abs(p.dogX / 100 - eye.x) < 22.0)) {
            let dogGround = 0;
            for (const st of p.room.stairs) {
                if (st.y0 === st.y1 && st.y0 > 0 && st.y0 <= 32) {
                    const dOk = st.depth === undefined || (p.dogDepth >= st.depth.min - 18 && p.dogDepth <= st.depth.max + 18);
                    if (dOk && p.dogX >= st.x0 - 24 && p.dogX <= st.x1 + 24) {
                        const rampL = p.dogX < st.x0 ? Math.max(0, (p.dogX - (st.x0 - 24)) / 24) : 1;
                        const rampR = p.dogX > st.x1 ? Math.max(0, ((st.x1 + 24) - p.dogX) / 24) : 1;
                        const gy = st.y0 * Math.min(rampL, rampR);
                        if (gy > dogGround) dogGround = gy;
                    }
                }
            }
            this.placeShadow("dog", p.dogX, dogGround, p.dogDepth, 20, 9, 0.82);
        }

        this.updateDynamicEnvironment(p, richCue);
        this.actor.update(p, safeDt, richCue);
        this.entities.update(
            p,
            safeDt,
            eye.x,
            eye.z,
            glow,
            groundFx,
            this.vfx3d,
            richCue,
            (trauma: number) => {
                this.cam3d.addShake(trauma);
            },
        );
        this.vfx3d.update(p, safeDt, eye.x);
    }

    private placeShadow(key: string, x: number, y: number, depth: number, rx: number, rz: number, opacity: number = 1): void {
        let surface = this.shadows[key];
        if (surface === undefined) {
            let content: DrawNode.Type | undefined;
            try {
                content = DrawNode();
                content.drawCircle(Vec2(0, 0), 50, Color(8, 10, 14, 138));
                const created = Surface3D(content, Size(1, 1), Size(100, 100));
                if (created === undefined) {
                    content.cleanup();
                    return;
                }
                surface = created;
                surface.angles = Vec3(90, 0, 0);
                this.root.addChild(surface);
                this.shadows[key] = surface;
            } catch {
                content?.cleanup();
                return;
            }
        }
        surface.visible = true;
        surface.content.opacity = opacity;
        surface.scale = Vec3(rx / 50, rz / 50, 1);
        surface.position = Vec3(x / 100, (y + 0.7) / 100, -depth / 100);
    }

    worldToScreen(x: number, y: number, depth: number = 0): { x: number; y: number } {
        return this.cam3d.worldToScreen(x, y, depth);
    }

    worldToScreenEx(x: number, y: number, depth: number = 0): { x: number; y: number; inFront: boolean; dirX: number; dirY: number } {
        return this.cam3d.worldToScreenEx(x, y, depth);
    }

    screenToWorld(x: number, y: number, depth: number = this.p?.player.depth ?? 0): { x: number; y: number } {
        return this.cam3d.screenToWorld(x, y, depth);
    }

    // 同一屏幕射线与两个纵深平面的交点定义 x(depth)、y(depth)，沿光线取最近的村口表面。
    private villageBottlePoint = (sx: number, sy: number): BottlePoint => {
        const p = this.p!;
        const mid = this.screenToWorld(sx, sy, 0);
        const far = this.screenToWorld(sx, sy, 100);
        const dx = (far.x - mid.x) / 100;
        const dy = (far.y - mid.y) / 100;
        let depth = dy < -0.000001 ? Math.max(-200, Math.min(200, -mid.y / dy)) : 200;
        let height = 0;
        let hitBasin = false;
        const brickX = p.room.brickX;
        if (brickX !== undefined) {
            const brickX0 = p.room.brickRange !== undefined ? p.room.brickRange.x0 : brickX;
            const brickX1 = p.room.brickRange !== undefined ? p.room.brickRange.x1 : p.room.maxX;
            const xs = rayInterval(mid.x, dx, brickX0, brickX1);
            const ys = rayInterval(mid.y, dy, 0, 2);
            const near = Math.max(-90, xs.min, ys.min);
            if (near <= Math.min(90, xs.max, ys.max, depth) + 0.000001) {
                depth = near;
                height = Math.max(0, Math.min(2, mid.y + dy * depth));
            }
        }
        const bx = p.room.basinX;
        if (bx !== undefined) {
            const ox = mid.x - bx;
            const a = dx * dx + 1;
            const b = ox * dx - BASIN_DEPTH;
            const intersectBasin = (radius: number, bottom: number, top: number): void => {
                const disc = b * b - a * (ox * ox + BASIN_DEPTH * BASIN_DEPTH - radius * radius);
                if (disc < 0) return;
                const span = Math.sqrt(disc);
                const ys = rayInterval(mid.y, dy, bottom, top);
                const near = Math.max((-b - span) / a, ys.min);
                if (near <= Math.min((-b + span) / a, ys.max, depth) + 0.000001) {
                    depth = near;
                    height = Math.max(bottom, Math.min(top, mid.y + dy * depth));
                    hitBasin = true;
                }
            };
            intersectBasin(19, 0, 10);
            intersectBasin(16.8, BASIN_BASE_HEIGHT, BASIN_BASE_HEIGHT + 11.2);
        }
        return { x: mid.x + dx * depth, y: height, depth, hitBasin };
    };

    getDebugState(): Xiaoman3DDebugState {
        const v3 = getView3D();
        const stats = v3.stats;
        return {
            active: this.active,
            room: this.room,
            cameraShot: this.cam3d.getShotName(),
            actor: this.actor.getDebugState(this.p),
            entities: this.entities.getDebugState(),
            cameraPos: this.cam3d.getEye(),
            cameraTarget: this.cam3d.getTarget(),
            drawCalls: stats !== undefined ? stats.drawCalls : 0,
            visibleModels: stats !== undefined ? stats.visibleModels : 0,
            effectsReady: this.effects !== undefined,
            groundSurfaceReady: this.groundSurface !== undefined,
        };
    }
}
