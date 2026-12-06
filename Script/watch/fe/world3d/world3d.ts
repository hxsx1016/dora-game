/**
 * 《向西守望》全作统一 3D 主场景控制器（world3d/world3d.ts）。
 *
 * 彻底取代 2D Stage/Facade/Props/Actors 与小满专属 xiaoman3d.ts，承担全部 7 大关卡与 3D 动态标题实景：
 * - 挂在 Director.entry，严格零 2D 裸节点泄漏（所有贴地/空间文字均经 Surface3D 封装）；
 * - 支持模块化分块地图加载与按相机距离视锥裁剪（city_night 4 块、north_road 3 块）；
 * - 统一调度：UniversalCamera3D + World3DLightRig + World3DActorsPool + World3DVfxPool + World3DTowerDirector；
 * - 管理全关动态 3D 交互道具（红布车、火药陶瓮、门闸绞盘、可破坏木障、窗板/木帘、拾取物、高草枯枝、博物馆展柜铜灯及古今对比铭牌）；
 * - 向 Play 反向注入 0.00px 互逆投影、真 3D 射线瞄准 rayMapper 与空村 3D 投瓶 bottleMapper。
 */

import { Camera3D, Color, Content, Director, DrawNode, Label, Model3D, Node, Node3D, Rect, Size, Surface3D, TextAlign, Vec2, Vec3 } from "Dora";
import { BottlePoint, Play, supportGroundY } from "Script/watch/play";
import { FOREST_BUSH_ZONES } from "Script/watch/rooms";
import { U2M } from "Script/watch/depth";
import { StageViewport, isMobilePlatform } from "Script/watch/platform";
import { FrameEvents } from "Script/watch/fe/adapter";
import { CameraDirector, Ray3D, WorldProjection, WorldProjectionResult } from "Script/watch/fe/camera";
import { CinematicCamContext } from "Script/watch/fe/cutscenes/cinematic_timings";
import { ImpactState } from "Script/watch/fe/renderer/impact_state";
import { UniversalCamera3D } from "Script/watch/fe/world3d/camera3d";
import { World3DLightRig } from "Script/watch/fe/world3d/lights3d";
import { World3DActorsPool } from "Script/watch/fe/world3d/actors3d";
import { World3DVfxPool } from "Script/watch/fe/world3d/vfx3d";
import { World3DTowerDirector } from "Script/watch/fe/world3d/tower3d";

interface MapChunkSpec {
    paths: readonly string[];
    minX: number; // 游戏坐标 u
    maxX: number;
}

const ROOM_CHUNKS: Record<string, readonly MapChunkSpec[]> = {
    tutorial: [{ paths: ["assets/models3d/maps/tutorial.glb"], minX: -500, maxX: 2500 }],
    city_night: [
        { paths: ["assets/models3d/maps/city_night_a.glb"], minX: -400, maxX: 1400 },
        { paths: ["assets/models3d/maps/city_night_b.glb"], minX: 600, maxX: 3200 },
        { paths: ["assets/models3d/maps/city_night_c.glb"], minX: 2300, maxX: 5800 },
        { paths: ["assets/models3d/maps/city_night_d.glb"], minX: 4800, maxX: 7600 },
    ],
    north_road: [
        { paths: ["assets/models3d/maps/north_road_a.glb"], minX: -400, maxX: 2400 },
        { paths: ["assets/models3d/maps/north_road_b.glb"], minX: 1400, maxX: 4100 },
        { paths: ["assets/models3d/maps/north_road_c.glb"], minX: 3100, maxX: 6200 },
    ],
    outside: [{ paths: ["assets/models3d/maps/outside.glb"], minX: -400, maxX: 1800 }],
    village: [{ paths: ["assets/models3d/maps/village.glb"], minX: -400, maxX: 1200 }],
    forest: [{ paths: ["assets/models3d/maps/forest.glb"], minX: -400, maxX: 2200 }],
    tower: [{ paths: ["assets/models3d/maps/tower.glb"], minX: -400, maxX: 1200 }],
    museum: [{ paths: ["assets/models3d/maps/museum.glb"], minX: -400, maxX: 2000 }],
};

const SKY_OUTDOOR_ROOMS: Record<string, boolean> = {
    tutorial: true,
    city_night: true,
    north_road: true,
    outside: true,
    village: true,
    forest: true,
};

const BASIN_DEPTH = -10;
const BASIN_BASE_HEIGHT = 8;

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

function rayInterval(origin: number, slope: number, low: number, high: number): { min: number; max: number } {
    if (Math.abs(slope) < 0.000001) {
        return { min: origin >= low && origin <= high ? -Infinity : Infinity, max: Infinity };
    }
    const first = (low - origin) / slope;
    const last = (high - origin) / slope;
    return { min: Math.min(first, last), max: Math.max(first, last) };
}

export class World3DScene implements WorldProjection {
    private root = Node3D();
    private mapRoot = Node3D();
    private propRoot = Node3D();

    readonly cam3d = new UniversalCamera3D("watch-3d-main");
    readonly camera: Camera3D.Type;
    readonly lights: World3DLightRig;
    readonly actors: World3DActorsPool;
    readonly vfx: World3DVfxPool;
    readonly tower: World3DTowerDirector;

    private active = false;
    private mode: "none" | "title" | "play" = "none";
    private loadedRoom = "";
    private loadedChunks: { spec: MapChunkSpec; model: Model3D.Type | undefined }[] = [];
    private titleModel: Model3D.Type | undefined;
    private skyBeaconModel: Model3D.Type | undefined;

    // 动态交互道具实例
    private cartModel: Model3D.Type | undefined;
    private cartAnim = "";
    private gateDoorModel: Model3D.Type | undefined;
    private gateWinchModel: Model3D.Type | undefined;
    private latchModel: Model3D.Type | undefined;
    private basinModel: Model3D.Type | undefined;
    private flyingBottleModel: Model3D.Type | undefined;
    private museumVitrineModel: Model3D.Type | undefined;
    private museumLampModel: Model3D.Type | undefined;
    private museumPlaqueSurface: Surface3D.Type | undefined;
    private museumPlaqueReady = false;

    private kegModels: Record<string, Model3D.Type | undefined> = {};
    private pickupModels: Record<string, Model3D.Type | undefined> = {};
    private dynamicSolidModels: Record<string, Model3D.Type | undefined> = {};
    private bushModels: { m?: Model3D.Type }[] = [];
    private shadows: Record<string, Surface3D.Type> = {};

    private p: Play | undefined;
    private time = 0;

    constructor(host: Node.Type) {
        this.camera = this.cam3d.camera;
        Director.entry.addChild(this.root);
        this.root.addChild(this.mapRoot);
        this.root.addChild(this.propRoot);
        this.root.visible = false;

        this.lights = new World3DLightRig(this.root);
        this.actors = new World3DActorsPool(this.root);
        this.vfx = new World3DVfxPool(this.root);
        this.tower = new World3DTowerDirector(this.root);

        host.onCleanup(() => {
            this.hide();
            this.root.removeFromParent();
        });
    }

    private ensureActive(): void {
        if (!this.active) {
            Director.pushCamera(this.camera);
            this.active = true;
        }
        this.root.visible = true;
    }

    getDebugState(): { active: boolean; mode: string; room: string; chunks: number } {
        let loaded = 0;
        for (const c of this.loadedChunks) {
            if (c.model !== undefined) loaded += 1;
        }
        return {
            active: this.active,
            mode: this.mode,
            room: this.loadedRoom,
            chunks: loaded,
        };
    }

    hide(): void {
        if (this.p !== undefined) {
            this.p.bottleMapper = undefined;
            this.p.rayMapper = undefined;
        }
        this.mode = "none";
        this.root.visible = false;
        this.lights.hide();
        this.actors.hide();
        this.vfx.hideAll();
        this.tower.hide();
        this.hideAllProps();
        if (this.titleModel !== undefined) this.titleModel.visible = false;
        if (this.skyBeaconModel !== undefined) this.skyBeaconModel.visible = false;
        this.cam3d.reset();
        if (this.active) {
            Director.removeCamera(this.camera);
            this.active = false;
        }
    }

    private clearMapChunks(): void {
        for (const c of this.loadedChunks) {
            if (c.model !== undefined) {
                this.mapRoot.removeChild(c.model);
            }
        }
        this.loadedChunks = [];
        this.loadedRoom = "";
    }

    private hideAllProps(): void {
        if (this.cartModel !== undefined) this.cartModel.visible = false;
        if (this.gateDoorModel !== undefined) this.gateDoorModel.visible = false;
        if (this.gateWinchModel !== undefined) this.gateWinchModel.visible = false;
        if (this.latchModel !== undefined) this.latchModel.visible = false;
        if (this.basinModel !== undefined) this.basinModel.visible = false;
        if (this.flyingBottleModel !== undefined) this.flyingBottleModel.visible = false;
        if (this.museumVitrineModel !== undefined) this.museumVitrineModel.visible = false;
        if (this.museumLampModel !== undefined) this.museumLampModel.visible = false;
        if (this.museumPlaqueSurface !== undefined) this.museumPlaqueSurface.visible = false;
        for (const k in this.kegModels) { if (this.kegModels[k] !== undefined) this.kegModels[k]!.visible = false; }
        for (const k in this.pickupModels) { if (this.pickupModels[k] !== undefined) this.pickupModels[k]!.visible = false; }
        for (const k in this.dynamicSolidModels) { if (this.dynamicSolidModels[k] !== undefined) this.dynamicSolidModels[k]!.visible = false; }
        for (const b of this.bushModels) { if (b.m !== undefined) b.m.visible = false; }
        for (const k in this.shadows) { this.shadows[k].visible = false; }
    }

    /** 3D 实时动态标题实景：宁村微雨残城屋脊 + 远山北塔西窗孤灯 */
    renderTitle(dt: number, w: number, h: number, vp: StageViewport): void {
        const safeDt = Math.min(0.05, Math.max(0, dt));
        this.time += safeDt;
        this.ensureActive();

        if (this.mode !== "title") {
            this.mode = "title";
            this.actors.hide();
            this.tower.hide();
            this.hideAllProps();
            for (const c of this.loadedChunks) {
                if (c.model !== undefined) c.model.visible = false;
            }
        }

        if (this.titleModel === undefined) {
            this.titleModel = safeMount(this.root, [
                "assets/models3d/maps/title_diorama.glb",
                "assets/models3d/maps/city_night_d.glb",
            ]);
        }
        if (this.titleModel !== undefined) {
            this.titleModel.visible = true;
            this.titleModel.position = Vec3(0, 0, 0);
        }
        if (this.skyBeaconModel === undefined) {
            this.skyBeaconModel = safeMount(this.root, ["assets/models3d/maps/sky_north_beacon.glb"]);
        }
        if (this.skyBeaconModel !== undefined) {
            this.skyBeaconModel.visible = true;
            this.skyBeaconModel.position = Vec3(0, 0, -14);
        }

        this.cam3d.updateTitle(safeDt, w, h, vp);
        this.lights.updateTitle(safeDt);
        this.vfx.update(undefined, safeDt, this.cam3d.getEye().x, true);
    }

    /** 全 7 大 3D 关卡主渲染入口 */
    renderPlay(
        p: Play,
        cam: CameraDirector,
        ev: FrameEvents,
        impact: ImpactState,
        dt: number,
        w: number,
        h: number,
        vp: StageViewport,
        cue: CinematicCamContext,
    ): void {
        this.p = p;
        const safeDt = p.paused ? 0 : Math.min(0.05, Math.max(0, dt));
        this.time += safeDt;
        this.ensureActive();

        if (this.titleModel !== undefined) {
            this.titleModel.visible = false;
        }
        if (this.mode !== "play" || this.loadedRoom !== p.room.key) {
            this.mode = "play";
            this.clearMapChunks();
            this.hideAllProps();
            this.actors.resetRoom();
            this.tower.resetRoom(p);
            const specs = ROOM_CHUNKS[p.room.key] ?? ROOM_CHUNKS["city_night"];
            for (const sp of specs) {
                this.loadedChunks.push({ spec: sp, model: safeMount(this.mapRoot, sp.paths) });
            }
            this.loadedRoom = p.room.key;
        }

        // 模块化分块场景按相机 X 距离视锥显隐
        const camWorldX = cam.x - p.ox;
        for (const c of this.loadedChunks) {
            if (c.model === undefined) continue;
            const visible = camWorldX >= c.spec.minX - 950 && camWorldX <= c.spec.maxX + 950;
            c.model.visible = visible;
            if (visible) {
                c.model.position = Vec3(p.ox * U2M, 0, 0);
            }
        }

        // 室外天幕与“空间北极星”远山北塔孤灯（随相机 X 轻视差跟随）
        if (SKY_OUTDOOR_ROOMS[p.room.key]) {
            if (this.skyBeaconModel === undefined) {
                this.skyBeaconModel = safeMount(this.root, ["assets/models3d/maps/sky_north_beacon.glb"]);
            }
            if (this.skyBeaconModel !== undefined) {
                this.skyBeaconModel.visible = true;
                this.skyBeaconModel.position = Vec3(cam.x * U2M, 0, -18.5);
            }
        } else if (this.skyBeaconModel !== undefined) {
            this.skyBeaconModel.visible = false;
        }

        // 同步北塔门开进度给镜头上下文
        const richCue: CinematicCamContext = {
            ...cue,
            tower: { ...cue.tower, doorOpenFrac: this.tower.getDoorOpenFrac() },
        };

        // 更新 3D 运镜并反向注入 0.00px 投影 + 真 3D 射线瞄准
        this.cam3d.updatePlay(p, cam, safeDt, w, h, vp, richCue);
        cam.projection = this;
        p.rayMapper = this.boundScreenRay3D;
        if (p.room.key === "village") {
            p.bottleMapper = this.villageBottlePoint;
        } else {
            p.bottleMapper = undefined;
        }

        // 暂停态冻结所有 3D 骨骼动画
        this.actors.setPaused(p.paused);
        this.tower.setPaused(p.paused);

        // 事件接入 3D 特效与受击闪白
        if (!p.paused) {
            this.vfx.ingestEvents(ev, p);
            if (ev.playerHit) {
                this.actors.triggerPlayerHitFlash();
            }
            if (ev.kegExploded) {
                this.cam3d.addShake(0.85);
            } else if (ev.shotFired) {
                this.cam3d.addShake(ev.shotHit ? 0.24 : 0.14);
            }
        }

        // 更新角色、场景交互件、北塔/博物馆专属演出
        this.actors.update(p, safeDt, richCue, impact.isHitstopped());
        this.updateRoomProps(p, safeDt, richCue);

        let towerLamp: { x: number; y: number; z: number; intensity: number } | undefined;
        if (p.room.key === "tower") {
            this.tower.update(p, safeDt, richCue.tower.seqElapsed, richCue.tower.route, this.vfx, (tr) => this.cam3d.addShake(tr));
            towerLamp = this.tower.getLampWorldPos();
        } else {
            this.tower.hide();
        }

        this.updateContactShadows(p);
        this.lights.updatePlay(p, safeDt, richCue, impact, towerLamp);
        this.vfx.update(p, safeDt, this.cam3d.getEye().x, false);
    }

    private updateRoomProps(p: Play, dt: number, cue: CinematicCamContext): void {
        const key = p.room.key;
        const ox = p.ox * U2M;

        // 1. 左端恒定红布木板车（军粮棚 & 城外共用！）
        const hasCart = p.room.cart.bodyW > 0;
        if (hasCart) {
            if (this.cartModel === undefined) {
                this.cartModel = safeMount(this.propRoot, ["assets/models3d/props/cart_red_cloth.glb"]);
            }
            if (this.cartModel !== undefined) {
                this.cartModel.visible = true;
                this.cartModel.position = Vec3(p.cartAxle * U2M, p.room.cart.baseY * U2M, -(p.room.cart.depth ?? 0) * U2M);
                const pushingCart = !p.cartDocked && Math.abs(p.player.x - p.cartAxle) < 92 && Math.abs(p.player.vx) > 4;
                const wantAnim = pushingCart ? "roll" : "idle";
                if (this.cartAnim !== wantAnim) {
                    this.cartAnim = wantAnim;
                    this.cartModel.play(wantAnim, true);
                }
            }
        } else if (this.cartModel !== undefined) {
            this.cartModel.visible = false;
        }

        // 2. 北城门绞盘与厚重包铁闸门（city_night）
        if (key === "city_night" && p.room.story?.gate !== undefined) {
            const gs = p.room.story.gate;
            if (this.gateWinchModel === undefined) {
                this.gateWinchModel = safeMount(this.propRoot, ["assets/models3d/props/gate_winch.glb"]);
            }
            if (this.gateWinchModel !== undefined) {
                this.gateWinchModel.visible = true;
                this.gateWinchModel.position = Vec3(gs.winchX * U2M, 0, 0);
            }
            if (this.gateDoorModel === undefined) {
                this.gateDoorModel = safeMount(this.propRoot, ["assets/models3d/props/gate_door.glb"]);
            }
            if (this.gateDoorModel !== undefined) {
                this.gateDoorModel.visible = true;
                let liftM = 0;
                if (p.phase === "gate-hold") {
                    liftM = Math.min(2.9, (p.gateTick / Math.max(1, gs.holdTicks)) * 2.9);
                } else if (p.phase === "gate-send" || p.phase === "gate-farewell") {
                    liftM = 2.9;
                }
                this.gateDoorModel.position = Vec3(gs.doorX * U2M, liftM, 0);
                this.gateDoorModel.angles = Vec3(0, 90, 0);
            }
        } else {
            if (this.gateWinchModel !== undefined) this.gateWinchModel.visible = false;
            if (this.gateDoorModel !== undefined) this.gateDoorModel.visible = false;
        }

        // 3. 可引爆黑火药陶瓮（p.kegs）
        const kegs = p.kegs ?? [];
        const seenKegs: Record<string, boolean> = {};
        for (const keg of kegs) {
            seenKegs[keg.id] = true;
            let km = this.kegModels[keg.id];
            if (km === undefined) {
                km = safeMount(this.propRoot, ["assets/models3d/props/powder_keg.glb"]);
                this.kegModels[keg.id] = km;
            }
            if (km !== undefined) {
                km.visible = !keg.exploded;
                if (!keg.exploded) {
                    km.position = Vec3(keg.x * U2M, keg.y * U2M, -keg.depth * U2M);
                }
            }
        }
        for (const k in this.kegModels) {
            if (!seenKegs[k] && this.kegModels[k] !== undefined) {
                this.kegModels[k]!.visible = false;
            }
        }

        // 4. 动态可破坏/可开合掩体与门板（窗板、木帘、拒马、侧门）
        const seenDyn: Record<string, boolean> = {};
        for (const s of p.room.solids) {
            if (s.id === undefined) continue;
            const isDyn = s.breakable !== undefined || s.hidden === true || s.art === "curtain" || s.art === "board" || s.art === "basket_wall";
            if (!isDyn) continue;
            seenDyn[s.id] = true;
            const state = p.run.props[s.id];
            const alive = state !== undefined ? (!state.broken && (!s.hidden || state.revealed === true)) : !s.hidden;
            let dm = this.dynamicSolidModels[s.id];
            if (dm === undefined) {
                const paths = (s.art === "board" || s.art === "curtain")
                    ? ["assets/models3d/props/window_shutter.glb", "assets/models3d/props/wooden_barricade.glb"]
                    : ["assets/models3d/props/wooden_barricade.glb"];
                dm = safeMount(this.propRoot, paths);
                this.dynamicSolidModels[s.id] = dm;
            }
            if (dm !== undefined) {
                dm.visible = alive;
                if (alive) {
                    const depthMid = s.depth !== undefined ? (s.depth.min + s.depth.max) * 0.5 : 0;
                    dm.position = Vec3((s.x + s.w * 0.5) * U2M, s.y * U2M, -depthMid * U2M);
                }
            }
        }
        for (const k in this.dynamicSolidModels) {
            if (!seenDyn[k] && this.dynamicSolidModels[k] !== undefined) {
                this.dynamicSolidModels[k]!.visible = false;
            }
        }

        // 5. 地面战备拾取物（微浮慢旋，清晰可读）
        const pickups = p.pickups ?? [];
        const seenPick: Record<string, boolean> = {};
        for (const pk of pickups) {
            seenPick[pk.id] = true;
            let pm = this.pickupModels[pk.id];
            if (pm === undefined) {
                let paths = ["assets/models3d/props/pickup_ammo.glb"];
                if (pk.kind === "wood") paths = ["assets/models3d/props/pickup_wood.glb"];
                else if (pk.kind === "bell") paths = ["assets/models3d/props/pickup_bell.glb"];
                else if (pk.kind === "shield") paths = ["assets/models3d/props/pickup_shield.glb"];
                pm = safeMount(this.propRoot, paths);
                this.pickupModels[pk.id] = pm;
            }
            if (pm !== undefined) {
                const isTaken = p.run.taken[pk.id] === true;
                pm.visible = !isTaken;
                if (!isTaken) {
                    const bob = Math.sin(this.time * 3.2 + pk.x * 0.05) * 0.06;
                    pm.position = Vec3(pk.x * U2M, pk.y * U2M + 0.24 + bob, -(pk.depth ?? 0) * U2M);
                    pm.angles = Vec3(0, (this.time * 55 + pk.x) % 360, 0);
                }
            }
        }
        for (const k in this.pickupModels) {
            if (!seenPick[k] && this.pickupModels[k] !== undefined) {
                this.pickupModels[k]!.visible = false;
            }
        }

        // 6. 城外矮拱铁栓
        if (key === "outside") {
            if (this.latchModel === undefined) {
                this.latchModel = safeMount(this.propRoot, ["assets/models3d/props/arch_latch.glb"]);
            }
            if (this.latchModel !== undefined) {
                this.latchModel.visible = true;
                const lifted = p.cartDocked ? 0.65 : 0;
                this.latchModel.position = Vec3(ox + 320 * U2M, (44 + lifted * 52) * U2M, 0);
            }
        } else if (this.latchModel !== undefined) {
            this.latchModel.visible = false;
        }

        // 7. 空村铁盆与飞行中的粗陶瓶
        if (key === "village" && p.room.basinX !== undefined) {
            if (this.basinModel === undefined) {
                this.basinModel = safeMount(this.propRoot, ["assets/models3d/props/iron_basin.glb"]);
            }
            if (this.basinModel !== undefined) {
                this.basinModel.visible = true;
                this.basinModel.position = Vec3(p.room.basinX * U2M, 0.02, -BASIN_DEPTH * U2M);
            }
        } else if (this.basinModel !== undefined) {
            this.basinModel.visible = false;
        }

        if (p.bottleFly !== undefined) {
            if (this.flyingBottleModel === undefined) {
                this.flyingBottleModel = safeMount(this.propRoot, ["assets/models3d/props/ceramic_bottle.glb"]);
            }
            if (this.flyingBottleModel !== undefined) {
                const bf = p.bottleFly;
                const flyFrac = Math.max(0, Math.min(1, bf.t / 0.55));
                const bDepth = bf.startDepth + (bf.target.depth - bf.startDepth) * flyFrac;
                this.flyingBottleModel.visible = true;
                this.flyingBottleModel.position = Vec3(bf.x * U2M, bf.y * U2M, -bDepth * U2M);
                this.flyingBottleModel.angles = Vec3(this.time * 420, 0, this.time * 280);
            }
        } else if (this.flyingBottleModel !== undefined) {
            this.flyingBottleModel.visible = false;
        }

        // 8. 森林 3 处高草隐蔽丛（严格对齐 FOREST_BUSH_ZONES 真源）
        if (key === "forest") {
            let bi = 0;
            for (bi = 0; bi < FOREST_BUSH_ZONES.length; bi++) {
                const bz = FOREST_BUSH_ZONES[bi];
                if (this.bushModels[bi] === undefined) {
                    this.bushModels[bi] = { m: safeMount(this.propRoot, ["assets/models3d/props/bush_clump.glb"]) };
                }
                const bm = this.bushModels[bi].m;
                if (bm !== undefined) {
                    bm.visible = true;
                    const cx = (bz.x0 + bz.x1) * 0.5;
                    const cz = (bz.depth.min + bz.depth.max) * 0.5;
                    bm.position = Vec3((p.ox + cx) * U2M, 0, -cz * U2M);
                    bm.scale = Vec3((bz.x1 - bz.x0) * U2M / 1.8, 1.0, 1.0);
                }
            }
        } else {
            for (const b of this.bushModels) { if (b.m !== undefined) b.m.visible = false; }
        }

        // 9. 3D 现代海防纪念展厅：玻璃残袖展柜 + 可旋铜台灯 + 古今海防对比 Surface3D 展墙铭牌！
        if (key === "museum") {
            if (this.museumVitrineModel === undefined) {
                this.museumVitrineModel = safeMount(this.propRoot, ["assets/models3d/props/museum_vitrine.glb"]);
            }
            if (this.museumVitrineModel !== undefined) {
                this.museumVitrineModel.visible = true;
                this.museumVitrineModel.position = Vec3(ox + 12.6, 0, -0.45);
            }
            if (this.museumLampModel === undefined) {
                this.museumLampModel = safeMount(this.propRoot, ["assets/models3d/props/museum_lamp.glb"]);
            }
            if (this.museumLampModel !== undefined) {
                this.museumLampModel.visible = true;
                this.museumLampModel.position = Vec3(ox + 21.2, 0.85, -0.55);
                this.museumLampModel.angles = Vec3(0, -15 + cue.museum.lampTurnT * 105, 0);
            }
            this.ensureMuseumPlaque();
            if (this.museumPlaqueSurface !== undefined) {
                this.museumPlaqueSurface.visible = true;
                this.museumPlaqueSurface.position = Vec3(ox + 8.10, 1.95, -2.12);
            }
        } else {
            if (this.museumVitrineModel !== undefined) this.museumVitrineModel.visible = false;
            if (this.museumLampModel !== undefined) this.museumLampModel.visible = false;
            if (this.museumPlaqueSurface !== undefined) this.museumPlaqueSurface.visible = false;
        }
        void dt;
    }

    /** 现代海防纪念馆古今对照历史铭牌（Surface3D 直挂展墙，架起明洪武宁村所→近代海防抗战的情感桥梁） */
    private ensureMuseumPlaque(): void {
        if (this.museumPlaqueReady) return;
        this.museumPlaqueReady = true;
        const mobile = isMobilePlatform();
        const texScale = mobile ? 0.5 : 1.0;
        const pw = 880;
        const ph = 308;
        let root2d: Node.Type | undefined;
        try {
            root2d = Node();
            root2d.size = Size(pw, ph);
            root2d.scaleX = texScale;
            root2d.scaleY = texScale;
            const draw = DrawNode();
            draw.drawRect(Rect(0, 0, pw, ph), Color(24, 28, 36, 245));
            draw.drawRect(Rect(12, 12, pw - 24, ph - 24), Color(32, 37, 46, 250));
            draw.drawSegment(Vec2(42, ph - 76), Vec2(pw - 42, ph - 76), 2, Color(198, 162, 108, 180));
            root2d.addChild(draw);

            const put = (sz: number, txt: string, y: number, col: Color.Type): void => {
                const lb = Label("assets/font/lxgw-neo-zhisong.ttf", sz);
                if (lb !== undefined) {
                    lb.text = txt;
                    lb.alignment = TextAlign.Center;
                    lb.color = col;
                    lb.anchor = Vec2(0.5, 0.5);
                    lb.position = Vec2(pw * 0.5, y);
                    root2d!.addChild(lb);
                }
            };
            put(28, "温州宁村海防史略 · 古今守望", ph - 44, Color(238, 218, 178, 245));
            put(21, "明洪武十九年（1386）· 信国公汤和筑宁村所城，戍卒百姓守海御倭", ph - 122, Color(214, 220, 228, 235));
            put(21, "近代烽火岁月 · 同一片浙东海岸，宁村军民再立抗战海防线", ph - 178, Color(214, 220, 228, 235));
            put(22, "「百年青砖旧，唯向西守望长灯不绝」", ph - 246, Color(242, 198, 128, 240));

            const surf = Surface3D(root2d, Size(3.05, 1.56), Size(Math.round(pw * texScale), Math.round(ph * texScale)));
            if (surf !== undefined) {
                surf.scale = Vec3(-1, 1, 1);
                surf.visible = false;
                this.museumPlaqueSurface = surf;
                this.propRoot.addChild(surf);
            } else {
                root2d.cleanup();
            }
        } catch {
            root2d?.cleanup();
        }
    }

    private updateContactShadows(p: Play): void {
        for (const k in this.shadows) {
            this.shadows[k].visible = false;
        }
        const a = p.player;
        if (a.alive) {
            const g = supportGroundY(p, a);
            this.placeShadow("player", a.x, g, a.depth, a.w * 0.62, 14, Math.max(0.25, 0.85 - (a.y - g) / 160));
        }
        if (!p.childMode && p.partner.alive && !p.carryOn) {
            const g = supportGroundY(p, p.partner);
            this.placeShadow("partner", p.partner.x, g, p.partner.depth, 16, 12, 0.78);
        }
        if (p.room.scavenger !== undefined) {
            this.placeShadow("scav", p.scavX, p.room.scavenger.y, p.scavDepth, 20, 14, 0.82);
        }
        if (p.room.key === "forest") {
            this.placeShadow("dog", p.dogX, 0, p.dogDepth, 22, 11, 0.78);
        }
    }

    private placeShadow(key: string, x: number, y: number, depth: number, rx: number, rz: number, opacity: number): void {
        let surf = this.shadows[key];
        if (surf === undefined) {
            let content: DrawNode.Type | undefined;
            try {
                content = DrawNode();
                content.drawCircle(Vec2(0, 0), 50, Color(8, 10, 14, 140));
                const created = Surface3D(content, Size(1, 1), Size(64, 64));
                if (created === undefined) {
                    content.cleanup();
                    return;
                }
                surf = created;
                surf.angles = Vec3(90, 0, 0);
                this.root.addChild(surf);
                this.shadows[key] = surf;
            } catch {
                content?.cleanup();
                return;
            }
        }
        surf.visible = true;
        surf.content.opacity = opacity;
        surf.scale = Vec3((rx * U2M) * 2, (rz * U2M) * 2, 1);
        surf.position = Vec3(x * U2M, (y + 0.8) * U2M, -depth * U2M);
    }

    worldToScreen(x: number, y: number, depth: number = 0): { x: number; y: number } {
        return this.cam3d.worldToScreen(x, y, depth);
    }

    worldToScreenEx(x: number, y: number, depth: number = 0): WorldProjectionResult {
        return this.cam3d.worldToScreenEx(x, y, depth);
    }

    screenToWorld(x: number, y: number, depth: number = this.p?.player.depth ?? 0): { x: number; y: number } {
        return this.cam3d.screenToWorld(x, y, depth);
    }

    screenRay3D(x: number, y: number): Ray3D {
        return this.cam3d.screenRay3D(x, y);
    }

    private boundScreenRay3D = (sx: number, sy: number): Ray3D => {
        return this.cam3d.screenRay3D(sx, sy);
    };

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
            const xs = rayInterval(mid.x, dx, brickX, p.room.maxX);
            const ys = rayInterval(mid.y, dy, 0, 2);
            const near = Math.max(-95, xs.min, ys.min);
            if (near <= Math.min(95, xs.max, ys.max, depth) + 0.000001) {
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
            intersectBasin(22, 0, 12);
            intersectBasin(19, BASIN_BASE_HEIGHT, BASIN_BASE_HEIGHT + 13);
        }
        return { x: mid.x + dx * depth, y: height, depth, hitBasin };
    };
}
