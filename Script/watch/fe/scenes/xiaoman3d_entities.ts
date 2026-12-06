/**
 * 《向西守望》小满 3D 暗黑写实世界实体、光照与五房实景道具管理器（xiaoman3d_entities.ts）。
 *
 * 职责：
 * - 管理五房差异化暗黑写实光照（带阴影投射冷月主光 + 冷灰天空补光 + 叙事暖灯/月光局部点光源）；
 * - 渲染真 3D 曲面午夜天幕、双层 3D 远山与远方 3D 北塔微灯（sky_backdrop.glb），任意偏航/仰角零裁切；
 * - 渲染全部暗黑写实 3D NPC（村口拾荒者、森林猎犬、北塔守卒）及其状态驱动动画；
 * - 渲染五房可交互 3D 实景道具与剧情反馈：
 *   * gate：重型明代铁钉城门扇（0..6s 沉稳闭合、门缝收暗）、栈道迎风飘动 3D 红布、19s 寒夜 3D 呼气白雾；
 *   * outside：唯一化红布检修车、首次握柄 3D 红布暖光记忆（无 2D 弹窗）、落窝后平滑上升收纳的 3D 铁栓、远方塔灯；
 *   * village：瓶架/飞行陶瓶、铁盆冷月高光与受击阻尼颤动、真 3D 深度测试声波地环与翻滚碎屑、暗渠月光微雾（去平面绿框）；
 *   * forest：高草丛、枯枝堆与真 3D 飞溅木屑、溪湾水灯与波纹倒影、随上岸拨开的前景松枝（配合 3D 仰拍北塔）；
 *   * tower：全权委托 Xiaoman3DTowerController（3D 门框与双面铜环、守卒提灯迎门、桌面 Surface3D 宣纸逐笔书写、热碗 3D 蒸汽、西窗留灯）。
 */

import { Color, Color3, DirectionalLight3D, DrawNode, Model3D, Node3D, PointLight3D, Vec2, Vec3 } from "Dora";
import { BOTTLE_FLY_TIME, Play } from "Script/watch/play";
import { FOREST_BUSH_ZONES, XIAOMAN_WORLD, XIAOMAN_WORLD_BUSH_ZONES, XIAOMAN_WORLD_TWIG_XS } from "Script/watch/rooms";
import { CinematicCamContext } from "Script/watch/fe/scenes/xiaoman3d_camera";
import { Xiaoman3DVfx } from "Script/watch/fe/scenes/xiaoman3d_vfx";
import { Tower3DDebugState, Xiaoman3DTowerController } from "Script/watch/fe/scenes/xiaoman3d_tower";

const PATH_SKY           = "assets/xiaoman3d/sky_backdrop.glb";
const PATH_DISTANT_TOWER = "assets/xiaoman3d/distant_tower.glb";
const PATH_SCAV          = "assets/xiaoman3d/scavenger.glb";
const PATH_DOG           = "assets/xiaoman3d/dog.glb";
const PATH_CART          = "assets/xiaoman3d/cart.glb";
const PATH_BOTTLE        = "assets/xiaoman3d/bottle.glb";
const PATH_BASIN         = "assets/xiaoman3d/basin.glb";
const PATH_LANTERN       = "assets/xiaoman3d/lantern.glb";
const PATH_LATCH         = "assets/xiaoman3d/latch.glb";
const PATH_GRASS         = "assets/xiaoman3d/grass.glb";
const PATH_TWIG          = "assets/xiaoman3d/twig.glb";
const PATH_BOUGH         = "assets/xiaoman3d/bough.glb";
const PATH_GATE_DOOR     = "assets/xiaoman3d/gate_door.glb";
const PATH_GATE_CLOTH    = "assets/xiaoman3d/gate_cloth.glb";

export const BASIN_DEPTH = 18;
export const BASIN_BASE_HEIGHT = 9.5;

const TWIG_OFFSETS: readonly number[] = [235, 455, 865, 1115];

interface ForestGrassClump {
    readonly x: number;
    readonly z: number;
    readonly yaw: number;
    readonly scaleX: number;
    readonly scaleY: number;
    /** 所属隐蔽高草丛区索引（>=0 与 FOREST_BUSH_ZONES 绑定，-1 为纯路边矮装饰草）。 */
    readonly zoneIdx: number;
}

/** 根据 FOREST_BUSH_ZONES 单一真源生成分层立体隐蔽高草丛（后排 0.52–0.56m 高密包覆、前缘 0.26–0.30m 压低不挡头肩）+ 少量路边矮装饰草。 */
function buildForestGrassClumps(): ForestGrassClump[] {
    const out: ForestGrassClump[] = [];
    let zi = 0;
    for (zi = 0; zi < FOREST_BUSH_ZONES.length; zi++) {
        const z = FOREST_BUSH_ZONES[zi];
        const w = z.x1 - z.x0;
        const cx = (z.x0 + z.x1) * 0.5;
        const zBack = -(z.depth.max / 100) + 0.16;   // ≈ -0.52 (靠北高草背墙)
        const zMid = -0.15;                           // 贴近小满身侧与身后
        const zFront = -(z.depth.min / 100) - 0.10;   // ≈ +0.22 (近相机前缘矮叶，清晰圈界零遮挡)
        const wide = w >= 75;
        const dx = wide ? w * 0.25 : w * 0.22;
        const sxBack = wide ? 0.94 : 0.78;
        const sxCore = wide ? 1.02 : 0.82;
        const sxFront = wide ? 0.84 : 0.80;

        // 后排高草（0.52..0.56m）
        out.push({ x: cx - dx, z: zBack, yaw: 14 + zi * 19, scaleX: sxBack, scaleY: 1.16, zoneIdx: zi });
        out.push({ x: cx + dx, z: zBack + 0.03, yaw: 162 - zi * 17, scaleX: sxBack, scaleY: 1.12, zoneIdx: zi });
        // 中核厚草（0.45m，自然遮护蹲伏小满躯干）
        out.push({ x: cx, z: zMid, yaw: -12 + zi * 23, scaleX: sxCore, scaleY: 0.96, zoneIdx: zi });
        // 前缘低拱叶簇（0.26..0.29m，明确界定隐蔽草丛范围而不挡脸）
        if (wide) {
            out.push({ x: cx - dx * 0.92, z: zFront, yaw: -20 + zi * 15, scaleX: sxFront, scaleY: 0.58, zoneIdx: zi });
            out.push({ x: cx + dx * 0.92, z: zFront + 0.02, yaw: 24 - zi * 13, scaleX: sxFront, scaleY: 0.56, zoneIdx: zi });
        } else {
            out.push({ x: cx, z: zFront, yaw: 18, scaleX: sxFront, scaleY: 0.60, zoneIdx: zi });
        }
    }
    // 非隐蔽区路边零星低矮野草（压低至 ~0.20m，与高大成片的隐蔽草丛形成鲜明层级区分）
    out.push({ x: 170,  z:  0.64, yaw:  18, scaleX: 0.74, scaleY: 0.44, zoneIdx: -1 });
    out.push({ x: 258,  z: -0.68, yaw:  12, scaleX: 0.82, scaleY: 0.50, zoneIdx: -1 });
    out.push({ x: 672,  z: -0.66, yaw: 155, scaleX: 0.80, scaleY: 0.48, zoneIdx: -1 });
    out.push({ x: 1295, z:  0.58, yaw: -22, scaleX: 0.76, scaleY: 0.44, zoneIdx: -1 });
    out.push({ x: 1492, z: -0.74, yaw: 140, scaleX: 0.84, scaleY: 0.50, zoneIdx: -1 });
    return out;
}

const FOREST_GRASS_CLUMPS: readonly ForestGrassClump[] = buildForestGrassClumps();

export interface Xiaoman3DEntitiesDebug {
    room: string;
    doorOpenFrac: number;
    basinShakeTimer: number;
    creekReveal: number;
    scavAnim: string;
    dogAnim: string;
    guardAnim: string;
    cartAnim: string;
    activeRings: number;
    latchLiftFrac: number;
    gateDoorCloseFrac: number;
    tower: Tower3DDebugState;
}

function mountModel(parent: Node3D.Type, path: string): Model3D.Type {
    const m = Model3D(path);
    if (m.parent !== undefined) {
        m.removeFromParent(false);
    }
    parent.addChild(m);
    m.visible = false;
    return m;
}

function clamp01(v: number): number {
    if (v <= 0) return 0;
    if (v >= 1) return 1;
    return v;
}

function smoothstep(e0: number, e1: number, x: number): number {
    const t = clamp01((x - e0) / Math.max(0.0001, e1 - e0));
    return t * t * (3 - 2 * t);
}

function wrapYawDeg(deg: number): number {
    let a = deg % 360;
    if (a > 180) {
        a -= 360;
    } else if (a < -180) {
        a += 360;
    }
    return a;
}

function shortestYawDelta(fromDeg: number, toDeg: number): number {
    return wrapYawDeg(toDeg - fromDeg);
}

function lerp(a: number, b: number, t: number): number {
    return a + (b - a) * t;
}

export class Xiaoman3DEntities {
    private container = Node3D();

    // 全局暗黑写实光照（2 方向光 + 2 房间叙事点光源，总灯光含主角近身光共 5 盏）
    private moonLight = DirectionalLight3D();
    private fillLight = DirectionalLight3D();
    private roomLightA = PointLight3D();
    private roomLightB = PointLight3D();

    // 共享 3D 曲面午夜天幕、双层远山与独立远景北塔（北塔室内严格隐藏，杜绝窗外重影）
    private sky: Model3D.Type | undefined;
    private distantTower: Model3D.Type | undefined;

    // Gate 城门风台
    private gateDoor: Model3D.Type | undefined;
    private gateCloth: Model3D.Type | undefined;
    private gateClothPlaying = false;
    private gateDoorCloseFrac = 0;
    private gateBreathTimer = 0;
    private prevBehindGateImpulse = 0;

    // Outside 城外
    private cart: Model3D.Type | undefined;
    private latch: Model3D.Type | undefined;
    private outsideLantern: Model3D.Type | undefined;
    private cartAnim = "";
    private prevCartAxle = 0;
    private latchLiftFrac = 0;
    private latchLastX = 320;
    private latchLastY = 0;
    private latchLastW = 48;
    private clothWispTimer = 0;

    // Village 村口（basin 保留公开只读属性以兼容 verify-xiaoman3d.lua 实机检查）
    private scav: Model3D.Type | undefined;
    private shelfBottle: Model3D.Type | undefined;
    private airBottle: Model3D.Type | undefined;
    basin: Model3D.Type | undefined;
    private scavAnim = "";
    private scavYaw = -80;
    private prevScavX = 0;
    private prevScavDepth = 0;
    private basinShakeTimer = 0;
    private prevBottleLandT = 0;
    private culvertMistTimer = 0;

    // Forest 密林与溪湾
    private dog: Model3D.Type | undefined;
    private dogAnim = "";
    private dogYaw = -84;
    private prevDogX = 0;
    private prevDogDepth = 0;
    private creekLantern: Model3D.Type | undefined;
    private grasses: Model3D.Type[] = [];
    private twigs: Model3D.Type[] = [];
    private boughL: Model3D.Type | undefined;
    private boughR: Model3D.Type | undefined;
    private creekReveal = 0;
    private lastSnappedTwig = -1;
    private prevBushZone = -1;
    private bushLeafTimer = 0;

    // Tower 北塔全 3D 演出子控制器
    private towerCtrl: Xiaoman3DTowerController;
    private lastTowerState: Tower3DDebugState = {
        doorOpenFrac: 0,
        guardAnim: "",
        doorAnim: "",
        paperVisible: false,
        brushVisible: false,
        bowlVisible: false,
        lampAtWindow: false,
        row1CharsShown: 0,
    };

    // 运行态状态
    private lastRoom = "";
    private lastSimTick = -1;
    private scavSpeed = 0;
    private scavMoving = false;
    private dogSpeed = 0;
    private dogMoving = false;
    private time = 0;
    private animatedModels: Model3D.Type[] = [];
    private vfxRef: Xiaoman3DVfx | undefined;

    constructor(root: Node3D.Type) {
        root.addChild(this.container);
        this.towerCtrl = new Xiaoman3DTowerController(this.container);

        // 冷月主方向光（开启实时阴影）
        this.moonLight.color = Color3(135, 168, 214);
        this.moonLight.intensity = 1.35;
        this.moonLight.angles = Vec3(-44, -28, 0);
        this.moonLight.castShadow = true;
        this.moonLight.shadowBias = 0.0018;
        this.moonLight.shadowNormalBias = 0.028;
        this.moonLight.shadowSoftness = 1.6;
        this.container.addChild(this.moonLight);

        // 暗蓝灰环境补光
        this.fillLight.color = Color3(62, 82, 112);
        this.fillLight.intensity = 0.42;
        this.fillLight.angles = Vec3(28, 146, 0);
        this.fillLight.castShadow = false;
        this.container.addChild(this.fillLight);

        // 房间局部叙事光源
        this.roomLightA.color = Color3(255, 198, 112);
        this.roomLightA.intensity = 0;
        this.roomLightA.range = 4.0;
        this.container.addChild(this.roomLightA);

        this.roomLightB.color = Color3(156, 186, 224);
        this.roomLightB.intensity = 0;
        this.roomLightB.range = 3.0;
        this.container.addChild(this.roomLightB);
    }

    private registerAnimated(m: Model3D.Type): Model3D.Type {
        this.animatedModels.push(m);
        return m;
    }

    private hideAllEntities(): void {
        if (this.distantTower !== undefined) this.distantTower.visible = false;
        if (this.gateDoor !== undefined) this.gateDoor.visible = false;
        if (this.gateCloth !== undefined) this.gateCloth.visible = false;

        if (this.cart !== undefined) this.cart.visible = false;
        if (this.latch !== undefined) this.latch.visible = false;
        if (this.outsideLantern !== undefined) this.outsideLantern.visible = false;

        if (this.scav !== undefined) this.scav.visible = false;
        if (this.shelfBottle !== undefined) this.shelfBottle.visible = false;
        if (this.airBottle !== undefined) this.airBottle.visible = false;
        if (this.basin !== undefined) this.basin.visible = false;

        if (this.dog !== undefined) this.dog.visible = false;
        if (this.creekLantern !== undefined) this.creekLantern.visible = false;
        let i = 0;
        for (i = 0; i < this.grasses.length; i++) this.grasses[i].visible = false;
        for (i = 0; i < this.twigs.length; i++) this.twigs[i].visible = false;
        if (this.boughL !== undefined) this.boughL.visible = false;
        if (this.boughR !== undefined) this.boughR.visible = false;

        this.towerCtrl.hide();
    }

    hide(): void {
        this.setPaused(true);
    }

    setPaused(paused: boolean): void {
        let i = 0;
        for (i = 0; i < this.animatedModels.length; i++) {
            const m = this.animatedModels[i];
            if (paused) {
                if (!m.paused) m.pause();
            } else if (m.paused) {
                m.resume();
            }
        }
        this.towerCtrl.setPaused(paused);
    }

    getLatchLiftFrac(): number {
        return this.latchLiftFrac;
    }

    getTowerDoorOpenFrac(): number {
        return this.lastTowerState.doorOpenFrac;
    }

    update(
        p: Play,
        dt: number,
        camEyeX: number,
        camEyeZ: number,
        glow: DrawNode.Type,
        groundFx: DrawNode.Type,
        vfx: Xiaoman3DVfx,
        cue: CinematicCamContext,
        onShake: (trauma: number) => void,
    ): void {
        this.vfxRef = vfx;
        const paused = p.paused || dt <= 0;
        const safeDt = paused ? 0 : Math.min(0.05, dt);
        this.setPaused(paused);
        if (!paused) {
            this.time += safeDt;
        }

        if (this.lastRoom !== p.room.key) {
            this.lastRoom = p.room.key;
            this.hideAllEntities();
            vfx.clear();
            this.basinShakeTimer = 0;
            this.prevBottleLandT = 0;
            this.prevCartAxle = p.cartAxle;
            this.prevScavX = p.scavX;
            this.prevScavDepth = p.scavDepth;
            this.prevDogX = p.dogX;
            this.prevDogDepth = p.dogDepth;
            this.lastSimTick = p.ticks;
            this.scavSpeed = 0;
            this.scavMoving = false;
            this.dogSpeed = 0;
            this.dogMoving = false;
            this.creekReveal = 0;
            this.lastSnappedTwig = -1;
            this.latchLiftFrac = p.cartLatchBounds() === undefined ? 1 : 0;
            this.gateDoorCloseFrac = p.countTick >= 360 ? 1 : 0;
            this.gateBreathTimer = 0;
            this.prevBehindGateImpulse = 0;
            this.clothWispTimer = 0;
            this.culvertMistTimer = 0;
            if (p.room.key === "tower" || p.room.key === "xiaoman_journey") {
                this.towerCtrl.resetRoom(p);
            }
        }

        // 真 3D 曲面午夜天幕与双层远山（以相机水平位置为中心，任意偏航/俯仰永不穿帮）
        if (this.sky === undefined) {
            this.sky = mountModel(this.container, PATH_SKY);
        }
        this.sky.visible = true;
        this.sky.position = Vec3(camEyeX, -0.35, Math.min(0, camEyeZ * 0.15));
        this.sky.scale = Vec3(1.0, 1.0, 1.0);

        // 独立远方 3D 北塔地标：北塔室内 (tower) 严格隐藏；无缝大世界在 camEyeX >= 40.5m 时交棒给 xm_world_4.glb 真实双层北塔，杜绝重影！
        if (this.distantTower === undefined) {
            this.distantTower = mountModel(this.container, PATH_DISTANT_TOWER);
        }
        if (p.room.key === "tower") {
            this.distantTower.visible = false;
        } else if (p.room.key === "xiaoman_journey") {
            if (camEyeX >= 40.5) {
                this.distantTower.visible = false;
            } else {
                const fadeScale = 1 - smoothstep(35.5, 40.5, camEyeX);
                this.distantTower.visible = fadeScale > 0.04;
                this.distantTower.position = Vec3(camEyeX + 8.85, 0.52, Math.min(0, camEyeZ * 0.15) - 13.4);
                this.distantTower.angles = Vec3(0, -20, 0);
                this.distantTower.scale = Vec3(fadeScale, fadeScale, fadeScale);
            }
        } else if (p.room.key === "forest") {
            this.distantTower.visible = true;
            this.distantTower.position = Vec3(p.ox / 100 + 16.15, -0.15, -12.2);
            this.distantTower.angles = Vec3(0, -14, 0);
            this.distantTower.scale = Vec3(1.12, 1.12, 1.12);
        } else {
            this.distantTower.visible = true;
            this.distantTower.position = Vec3(camEyeX + 5.85, 0.55, Math.min(0, camEyeZ * 0.15) - 13.4);
            this.distantTower.angles = Vec3(0, -22, 0);
            this.distantTower.scale = Vec3(1.0, 1.0, 1.0);
        }

        const simSteps = this.lastSimTick < 0 ? 0 : Math.max(0, p.ticks - this.lastSimTick);
        this.lastSimTick = p.ticks;

        if (p.room.key === "xiaoman_journey") {
            this.updateXiaomanJourney(p, safeDt, simSteps, camEyeX, glow, groundFx, vfx, cue, onShake);
        } else if (p.room.key === "gate" || p.room.key === "city_night") {
            this.updateGate(p, safeDt, vfx, cue, onShake);
        } else if (p.room.key === "outside") {
            this.updateOutside(p, safeDt, vfx, cue, onShake);
        } else if (p.room.key === "village") {
            this.updateVillage(p, safeDt, simSteps, groundFx, vfx, onShake);
        } else if (p.room.key === "forest") {
            this.updateForest(p, safeDt, simSteps, glow, groundFx, vfx);
        } else if (p.room.key === "tower") {
            this.lastTowerState = this.towerCtrl.update(
                p,
                safeDt,
                cue.tower.seqElapsed,
                this.moonLight,
                this.fillLight,
                this.roomLightA,
                this.roomLightB,
                vfx,
                onShake,
            );
        }
    }

    // ---------------------------------------------------------------- Xiaoman Journey 无缝合体 3D 大世界

    private updateXiaomanJourney(
        p: Play,
        dt: number,
        simSteps: number,
        camEyeX: number,
        glow: DrawNode.Type,
        groundFx: DrawNode.Type,
        vfx: Xiaoman3DVfx,
        cue: CinematicCamContext,
        onShake: (trauma: number) => void,
    ): void {
        const memW = Math.sin(clamp01(cue.outside.clothMemoryT) * Math.PI);
        const pulse = 0.92 + Math.sin(this.time * 2.4) * 0.08;
        const flick = 0.90 + Math.sin(this.time * 3.6) * 0.06 + Math.cos(this.time * 6.1) * 0.04;

        // 1. Zone 0：北城门闭合门扇与栈道飘动红布 (0..18m 可见)
        const showGate = camEyeX < 18.0;
        if (showGate) {
            if (this.gateDoor === undefined) this.gateDoor = mountModel(this.container, PATH_GATE_DOOR);
            this.gateDoor.visible = true;
            this.gateDoor.position = Vec3(XIAOMAN_WORLD.gateDoorX / 100 + 0.04, 0.0, -0.50);
            this.gateDoor.angles = Vec3(0, 0, 0);
            this.gateDoorCloseFrac = 1.0;

            if (this.gateCloth === undefined) {
                this.gateCloth = this.registerAnimated(mountModel(this.container, PATH_GATE_CLOTH));
            }
            this.gateCloth.visible = true;
            this.gateCloth.position = Vec3(XIAOMAN_WORLD.gateClothX / 100, 0.64, -0.34);
            this.gateCloth.angles = Vec3(0, 12, 0);
            if (!this.gateClothPlaying) {
                this.gateClothPlaying = true;
                this.gateCloth.play("flutter", true);
            }
            this.gateCloth.speed = 1.15;
        } else {
            if (this.gateDoor !== undefined) this.gateDoor.visible = false;
            if (this.gateCloth !== undefined) this.gateCloth.visible = false;
        }

        // 2. Zone 1：城外红布车、联动铁栓与远望塔灯 (0..26m 可见)
        const showOutside = camEyeX < 26.0;
        if (showOutside) {
            if (dt > 0 && memW > 0.25) {
                this.clothWispTimer += dt;
                if (this.clothWispTimer >= 0.14) {
                    this.clothWispTimer = 0;
                    const cx = p.cartAxle / 100 - 0.26;
                    const cy = (p.room.cart.baseY + 26) / 100;
                    vfx.spawnWisp(cx + Math.sin(this.time * 7) * 0.08, cy, 0.06, 0.02, 0.16, 0.02, 0.44, 255, 206, 124, 0.85);
                }
            }
            const c = p.room.cart;
            if (c.bodyW > 0) {
                if (this.cart === undefined) this.cart = this.registerAnimated(mountModel(this.container, PATH_CART));
                this.cart.visible = true;
                this.cart.position = Vec3(p.cartAxle / 100, c.baseY / 100, -(c.depth ?? 0) / 100);
                this.cart.angles = Vec3(0, 0, 0);
                const rolling = Math.abs(p.cartAxle - this.prevCartAxle) > 0.04;
                this.prevCartAxle = p.cartAxle;
                const nextAnim = rolling ? "roll" : "idle";
                if (this.cartAnim !== nextAnim) {
                    this.cartAnim = nextAnim;
                    this.cart.play(nextAnim, true);
                }
                this.cart.speed = rolling ? 1.15 : 0.75;
            }
            const latchBounds = p.cartLatchBounds();
            if (this.latch === undefined) this.latch = mountModel(this.container, PATH_LATCH);
            if (latchBounds !== undefined) {
                this.latchLastX = latchBounds.x + latchBounds.width * 0.5;
                this.latchLastY = latchBounds.y;
                this.latchLastW = latchBounds.width;
                this.latchLiftFrac = 0;
                this.latch.visible = true;
                this.latch.position = Vec3(this.latchLastX / 100, this.latchLastY / 100, 0.18);
                this.latch.scale = Vec3(Math.max(0.7, this.latchLastW / 48), 1.0, 1.35);
            } else if (this.latchLiftFrac < 1.0) {
                const justDocked = this.latchLiftFrac === 0;
                if (justDocked) {
                    onShake(0.28);
                    vfx.spawnWoodSplinters(this.latchLastX, this.latchLastY + 34, 0);
                }
                if (dt > 0) this.latchLiftFrac = Math.min(1.0, this.latchLiftFrac + dt * 1.65);
                const eased = smoothstep(0, 1, this.latchLiftFrac);
                this.latch.visible = this.latchLiftFrac < 0.98;
                this.latch.position = Vec3(this.latchLastX / 100, this.latchLastY / 100 + eased * 0.46, 0.18);
                this.latch.scale = Vec3(Math.max(0.7, this.latchLastW / 48), Math.max(0.05, 1.0 - eased * 0.65), 1.35);
            } else {
                this.latch.visible = false;
            }
            if (this.outsideLantern === undefined) this.outsideLantern = mountModel(this.container, PATH_LANTERN);
            this.outsideLantern.visible = true;
            this.outsideLantern.position = Vec3(XIAOMAN_WORLD.outsideLanternX / 100, 1.48, -0.95);
            this.outsideLantern.angles = Vec3(0, 0, Math.sin(this.time * 1.9) * 3.5);
        } else {
            if (this.cart !== undefined) this.cart.visible = false;
            if (this.latch !== undefined) this.latch.visible = false;
            if (this.outsideLantern !== undefined) this.outsideLantern.visible = false;
        }

        // 3. Zone 2：废弃空村陶瓶、铁盆、拾荒者（含脱战张望与步速同步回岗）与右墙砖拱暗渠微雾 (10..39m 可见)
        const showVillage = camEyeX >= 10.0 && camEyeX <= 39.0;
        if (showVillage) {
            if (this.shelfBottle === undefined) this.shelfBottle = mountModel(this.container, PATH_BOTTLE);
            const showShelf = p.bottleOnShelf();
            this.shelfBottle.visible = showShelf;
            if (showShelf && p.room.bottle !== undefined) {
                this.shelfBottle.position = Vec3(p.room.bottle.x / 100, p.room.bottle.y / 100, 0);
            }
            if (this.airBottle === undefined) this.airBottle = mountModel(this.container, PATH_BOTTLE);
            if (p.bottleFly !== undefined) {
                this.airBottle.visible = true;
                const prog = clamp01(p.bottleFly.t / BOTTLE_FLY_TIME);
                const z = -(p.bottleFly.startDepth + (p.bottleFly.target.depth - p.bottleFly.startDepth) * prog) / 100;
                this.airBottle.position = Vec3(p.bottleFly.x / 100, p.bottleFly.y / 100, z);
                this.airBottle.angles = Vec3(this.time * 240, 0, -this.time * 540);
            } else {
                this.airBottle.visible = false;
            }
            if (p.bottleLandT > this.prevBottleLandT + 0.1 && p.bottleLandX >= 0) {
                const kind = p.bottleLandSurface;
                vfx.spawnBottleImpact(p.bottleLandX, p.bottleLandY, p.bottleLandDepth, kind);
                if (kind === "iron") {
                    this.basinShakeTimer = 1.15;
                    onShake(0.36);
                } else if (kind === "brick") {
                    onShake(0.18);
                }
            }
            this.prevBottleLandT = p.bottleLandT;

            if (this.basin === undefined) this.basin = mountModel(this.container, PATH_BASIN);
            this.basin.visible = true;
            this.basin.position = Vec3(XIAOMAN_WORLD.villageBasinX / 100, BASIN_BASE_HEIGHT / 100, -BASIN_DEPTH / 100);
            if (this.basinShakeTimer > 0) {
                this.basinShakeTimer = Math.max(0, this.basinShakeTimer - dt);
                const amp = this.basinShakeTimer / 1.15;
                const wobble = amp * amp;
                this.basin.angles = Vec3(Math.sin(this.time * 48) * 14 * wobble, Math.sin(this.time * 24) * 6 * wobble, Math.cos(this.time * 42) * 16 * wobble);
            } else {
                this.basin.angles = Vec3(0, 0, 0);
            }

            if (p.room.scavenger !== undefined) {
                if (this.scav === undefined) this.scav = this.registerAnimated(mountModel(this.container, PATH_SCAV));
                this.scav.visible = true;
                this.scav.position = Vec3(p.scavX / 100, p.room.scavenger.y / 100, -p.scavDepth / 100);
                if (simSteps > 0) {
                    const dx = p.scavX - this.prevScavX;
                    const dDepth = p.scavDepth - this.prevScavDepth;
                    this.prevScavX = p.scavX;
                    this.prevScavDepth = p.scavDepth;
                    const simDt = simSteps * (1 / 60);
                    const measured = Math.sqrt(dx * dx + dDepth * dDepth) / Math.max(1 / 60, simDt);
                    const backend = Math.sqrt(p.scavVx * p.scavVx + p.scavDepthSpeed * p.scavDepthSpeed);
                    if (measured > 280) {
                        this.scavSpeed = 0;
                        this.scavMoving = false;
                    } else {
                        const raw = Math.min(backend, measured * 1.25 + 6);
                        this.scavSpeed = this.scavSpeed + (raw - this.scavSpeed) * Math.min(1, simDt * 18);
                        if (this.scavSpeed > 8) this.scavMoving = true;
                        else if (this.scavSpeed < 3) this.scavMoving = false;
                    }
                }
                let targetYaw = p.scavDir >= 0 ? 80 : -80;
                if (p.scavState === "chase" || p.scavState === "disengage") {
                    const vx = p.player.x - p.scavX;
                    const vz = -(p.player.depth - p.scavDepth);
                    if (vx * vx + vz * vz > 1) targetYaw = wrapYawDeg(Math.atan2(vx, vz) * (180 / Math.PI));
                } else if (p.scavState === "turn" || p.scavState === "walk") {
                    const vx = p.scavTargetX - p.scavX;
                    const vz = -(p.scavTargetDepth - p.scavDepth);
                    if (vx * vx + vz * vz > 1) targetYaw = wrapYawDeg(Math.atan2(vx, vz) * (180 / Math.PI));
                } else if (this.scavMoving && (p.scavVx * p.scavVx + p.scavDepthSpeed * p.scavDepthSpeed) > 4) {
                    targetYaw = wrapYawDeg(Math.atan2(p.scavVx, -p.scavDepthSpeed) * (180 / Math.PI));
                }
                this.scavYaw = wrapYawDeg(this.scavYaw + shortestYawDelta(this.scavYaw, targetYaw) * Math.min(1, dt * 10));
                this.scav.angles = Vec3(0, this.scavYaw, 0);

                let nextAnim = "idle";
                let animSpeed = 1.0;
                if (p.scavState === "chase") {
                    nextAnim = this.scavMoving ? "chase" : "turn";
                    animSpeed = 1.05;
                } else if (p.scavState === "turn" || p.scavState === "disengage") {
                    nextAnim = "turn";
                    animSpeed = p.scavState === "disengage" ? 0.85 : 1.0;
                } else if (this.scavMoving && (p.scavState === "walk" || p.scavState === "back" || p.scavState === "patrol")) {
                    nextAnim = "walk";
                    animSpeed = Math.max(0.82, Math.min(1.55, this.scavSpeed / 48));
                }
                if (this.scavAnim !== nextAnim) {
                    this.scavAnim = nextAnim;
                    this.scav.play(nextAnim, true);
                }
                this.scav.speed = animSpeed;

                if (Math.abs(p.scavX / 100 - camEyeX) < 9.5) {
                    const alert = p.scavState === "chase" || p.scavState === "turn" || p.scavState === "disengage";
                    const coneCol = alert ? Color(188, 72, 54, 48) : Color(128, 152, 184, 26);
                    const edgeCol = alert ? Color(214, 96, 68, 86) : Color(156, 182, 212, 48);
                    const sx = p.scavX;
                    const sy = -p.scavDepth;
                    const rad = this.scavYaw * (Math.PI / 180);
                    const fx = Math.sin(rad);
                    const fy = Math.cos(rad);
                    const pxv = -fy;
                    const pyv = fx;
                    const coneLen = alert ? 115 : 88;
                    const halfSpread = 34;
                    groundFx.drawPolygon([
                        Vec2(sx, sy),
                        Vec2(sx + fx * coneLen + pxv * halfSpread, sy + fy * coneLen + pyv * halfSpread),
                        Vec2(sx + fx * coneLen - pxv * halfSpread, sy + fy * coneLen - pyv * halfSpread),
                    ], coneCol, 0.8, edgeCol);
                }
            }

            // 右院墙底砖拱排水暗渠口 (27.20..29.00m) 自然冷月水雾升腾，柔和引导穿过右墙暗渠
            if (dt > 0 && Math.abs(28.0 - camEyeX) < 10.0) {
                this.culvertMistTimer += dt;
                if (this.culvertMistTimer >= 0.34) {
                    this.culvertMistTimer = 0;
                    const mx = 27.25 + ((this.time * 0.48) % 1.65);
                    vfx.spawnWisp(mx, 0.08, -0.05 + Math.sin(this.time * 1.7) * 0.14, 0.04, 0.13, 0.02, 0.70, 148, 198, 224, 1.35);
                }
            }
        } else {
            if (this.shelfBottle !== undefined) this.shelfBottle.visible = false;
            if (this.airBottle !== undefined) this.airBottle.visible = false;
            if (this.basin !== undefined) this.basin.visible = false;
            if (this.scav !== undefined) this.scav.visible = false;
        }

        // 4. Zone 3：北塔密林猎犬（含远距小跑返程与近距缓步归岗）、高草丛、枯枝、溪湾水灯与拨枝苍松 (22..54m 可见)
        const showForest = camEyeX >= 22.0 && camEyeX <= 54.0;
        const forOx = XIAOMAN_WORLD.forestOffset / 100;
        if (showForest) {
            if (this.dog === undefined) this.dog = this.registerAnimated(mountModel(this.container, PATH_DOG));
            this.dog.visible = true;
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
            this.dog.position = Vec3(p.dogX / 100, dogGround / 100, -p.dogDepth / 100);
            if (simSteps > 0) {
                const ddx = p.dogX - this.prevDogX;
                const ddDepth = p.dogDepth - this.prevDogDepth;
                this.prevDogX = p.dogX;
                this.prevDogDepth = p.dogDepth;
                const simDt = simSteps * (1 / 60);
                const measured = Math.sqrt(ddx * ddx + ddDepth * ddDepth) / Math.max(1 / 60, simDt);
                const backend = Math.sqrt(p.dogVx * p.dogVx + p.dogDepthSpeed * p.dogDepthSpeed);
                if (measured > 340) {
                    this.dogSpeed = 0;
                    this.dogMoving = false;
                } else {
                    const raw = Math.min(backend, measured * 1.25 + 6);
                    this.dogSpeed = this.dogSpeed + (raw - this.dogSpeed) * Math.min(1, simDt * 18);
                    if (this.dogSpeed > 8) this.dogMoving = true;
                    else if (this.dogSpeed < 3) this.dogMoving = false;
                }
            }
            let targetDogYaw = this.dogYaw >= 0 ? 84 : -84;
            if (p.dogState === "chase" || p.dogState === "ear") {
                const vx = p.player.x - p.dogX;
                const vz = -(p.player.depth - p.dogDepth);
                if (vx * vx + vz * vz > 1) targetDogYaw = wrapYawDeg(Math.atan2(vx, vz) * (180 / Math.PI));
            } else if (this.dogMoving && (p.dogVx * p.dogVx + p.dogDepthSpeed * p.dogDepthSpeed) > 4) {
                targetDogYaw = wrapYawDeg(Math.atan2(p.dogVx, -p.dogDepthSpeed) * (180 / Math.PI));
            }
            this.dogYaw = wrapYawDeg(this.dogYaw + shortestYawDelta(this.dogYaw, targetDogYaw) * Math.min(1, dt * 12));
            this.dog.angles = Vec3(0, this.dogYaw, 0);

            let nextDogAnim = "walk";
            let dogAnimSpeed = 1.0;
            if (p.dogState === "ear") {
                nextDogAnim = "ear";
            } else if (p.dogState === "chase") {
                nextDogAnim = this.dogMoving ? "chase" : "ear";
                dogAnimSpeed = 1.15;
            } else if (p.dogState === "sniff") {
                nextDogAnim = "sniff";
            } else if (p.dogState === "back" && this.dogMoving) {
                // 返程远距用轻快小跑（chase 动画降速），靠近初始岗位渐缓切回 walk 漫步
                if (this.dogSpeed > 62) {
                    nextDogAnim = "chase";
                    dogAnimSpeed = Math.max(0.75, Math.min(1.12, this.dogSpeed / 76));
                } else {
                    nextDogAnim = "walk";
                    dogAnimSpeed = Math.max(0.82, Math.min(1.25, this.dogSpeed / 54));
                }
            } else if (this.dogMoving) {
                nextDogAnim = "walk";
                dogAnimSpeed = Math.max(0.80, Math.min(1.15, this.dogSpeed / 56));
            } else {
                nextDogAnim = "idle";
            }
            if (this.dogAnim !== nextDogAnim) {
                this.dogAnim = nextDogAnim;
                this.dog.play(nextDogAnim, true);
            }
            this.dog.speed = dogAnimSpeed;

            if (this.grasses.length === 0) {
                let gIdx = 0;
                for (gIdx = 0; gIdx < FOREST_GRASS_CLUMPS.length; gIdx++) {
                    this.grasses.push(mountModel(this.container, PATH_GRASS));
                }
            }
            const playerLx = p.player.x - XIAOMAN_WORLD.forestOffset;
            let activeBushZone = -1;
            let zi = 0;
            for (zi = 0; zi < XIAOMAN_WORLD_BUSH_ZONES.length; zi++) {
                const bz = XIAOMAN_WORLD_BUSH_ZONES[zi];
                const insideZone = p.player.x >= bz.x0 && p.player.x <= bz.x1
                    && p.player.depth >= bz.depth.min && p.player.depth <= bz.depth.max && p.player.y <= 14;
                if (insideZone) activeBushZone = zi;
                const cx = (bz.x0 + bz.x1) * 0.5;
                if (Math.abs(cx / 100 - camEyeX) < 9.5) {
                    const cy = -(bz.depth.min + bz.depth.max) * 0.5;
                    const rx = (bz.x1 - bz.x0) * 0.54;
                    const ry = (bz.depth.max - bz.depth.min) * 0.48;
                    const shelteredHere = insideZone && p.inBrushCover;
                    groundFx.drawEllipse(Vec2(cx, cy), rx + (shelteredHere ? 4 : 2), ry + (shelteredHere ? 4 : 2), shelteredHere ? Color(124, 198, 160, 120) : Color(76, 132, 104, 58));
                    groundFx.drawEllipse(Vec2(cx, cy), rx, ry, shelteredHere ? Color(48, 96, 74, 132) : Color(30, 62, 48, 98));
                }
            }
            const movingInBush = activeBushZone >= 0 && (Math.abs(p.player.vx) > 8 || Math.abs(p.player.depthSpeed) > 8);
            if (dt > 0) {
                if (activeBushZone >= 0 && activeBushZone !== this.prevBushZone) {
                    vfx.spawnBushLeaves(p.player.x, p.player.y, p.player.depth);
                    this.bushLeafTimer = 0;
                } else if (movingInBush) {
                    this.bushLeafTimer += dt;
                    if (this.bushLeafTimer >= 0.42) {
                        this.bushLeafTimer = 0;
                        vfx.spawnBushLeaves(p.player.x, p.player.y, p.player.depth);
                    }
                } else {
                    this.bushLeafTimer = 0;
                }
            }
            this.prevBushZone = activeBushZone;

            let gi = 0;
            for (gi = 0; gi < FOREST_GRASS_CLUMPS.length; gi++) {
                const c = FOREST_GRASS_CLUMPS[gi];
                const worldX = forOx + c.x / 100;
                const clump = this.grasses[gi];
                if (Math.abs(worldX - camEyeX) > 15.0) {
                    clump.visible = false;
                    continue;
                }
                const distToPlayer = Math.abs(playerLx - c.x) + Math.abs(-p.player.depth / 100 - c.z) * 100;
                const rustle = (c.zoneIdx >= 0 && c.zoneIdx === activeBushZone && distToPlayer < 85)
                    ? Math.sin(this.time * 11.5 + gi * 1.7) * (movingInBush ? 6.8 : 3.2)
                    : 0;
                const sway = Math.sin(this.time * 1.8 + gi * 1.1) * 2.4 + rustle;
                clump.visible = true;
                clump.position = Vec3(worldX, 0.0, c.z);
                clump.angles = Vec3(0, c.yaw, sway);
                clump.scale = Vec3(c.scaleX, c.scaleY, 1.0);
            }

            if (this.twigs.length === 0) {
                let ti = 0;
                for (ti = 0; ti < XIAOMAN_WORLD_TWIG_XS.length; ti++) {
                    this.twigs.push(mountModel(this.container, PATH_TWIG));
                }
            }
            let curTwig = -1;
            let ti = 0;
            for (ti = 0; ti < XIAOMAN_WORLD_TWIG_XS.length; ti++) {
                const tx = XIAOMAN_WORLD_TWIG_XS[ti];
                const m = this.twigs[ti];
                m.visible = Math.abs(tx / 100 - camEyeX) < 14.0;
                m.position = Vec3(tx / 100, 0.005, 0.06);
                m.angles = Vec3(0, ti * 35, 0);
                if (!p.player.crouch && p.player.y <= 8 && Math.abs(p.player.x - tx) <= 18
                    && Math.abs(p.player.depth + 6) <= 24
                    && (Math.abs(p.player.vx) > 10 || Math.abs(p.player.depthSpeed) > 10)) {
                    curTwig = ti;
                }
            }
            if (curTwig >= 0 && curTwig !== this.lastSnappedTwig) {
                vfx.spawnWoodSplinters(XIAOMAN_WORLD_TWIG_XS[curTwig], 4, p.player.depth);
            }
            this.lastSnappedTwig = curTwig;

            if (this.creekLantern === undefined) this.creekLantern = mountModel(this.container, PATH_LANTERN);
            this.creekLantern.visible = true;
            this.creekLantern.position = Vec3(XIAOMAN_WORLD.forestLanternX / 100, 0.48, -0.74);
            this.creekLantern.angles = Vec3(0, 0, Math.sin(this.time * 1.6) * 2.8);

            const lampX = XIAOMAN_WORLD.forestLanternX;
            if (Math.abs(lampX / 100 - camEyeX) < 9.5) {
                let ri = 0;
                for (ri = 0; ri < 4; ri++) {
                    const phase = this.time * 2.1 + ri * 1.3;
                    const sx = Math.sin(phase) * (4 + ri * 2.5);
                    const w = 22 - ri * 3.5;
                    const a = Math.round(135 - ri * 26);
                    groundFx.drawEllipse(Vec2(lampX + sx, -26 + ri * 14), w, 2.2, Color(246, 214, 146, a));
                }
                glow.drawEllipse(Vec2(lampX + Math.sin(this.time * 1.7) * 3, 2), 20, 2.6, Color(242, 214, 148, 128));
            }

            if (this.boughL === undefined) {
                this.boughL = mountModel(this.container, PATH_BOUGH);
                this.boughR = mountModel(this.container, PATH_BOUGH);
            }
            const targetReveal = smoothstep(XIAOMAN_WORLD.forestOffset + 1310, XIAOMAN_WORLD.forestOffset + 1435, p.player.x);
            this.creekReveal += (targetReveal - this.creekReveal) * Math.min(1, dt * 4.5);
            const swayB = Math.sin(this.time * 1.4) * 1.8;
            this.boughL.visible = true;
            this.boughL.position = Vec3(forOx + 12.70, 1.62 + this.creekReveal * 0.14, -1.32);
            this.boughL.angles = Vec3(0, 8 + this.creekReveal * 58, -4 + this.creekReveal * 26 + swayB);
            this.boughL.scale = Vec3(1.18, 1.0, 1.0);
            if (this.boughR !== undefined) {
                this.boughR.visible = true;
                this.boughR.position = Vec3(forOx + 15.70, 1.58 + this.creekReveal * 0.14, -1.32);
                this.boughR.angles = Vec3(0, 172 - this.creekReveal * 58, 4 - this.creekReveal * 26 - swayB);
                this.boughR.scale = Vec3(1.18, 1.0, 1.0);
            }
        } else {
            if (this.dog !== undefined) this.dog.visible = false;
            let i = 0;
            for (i = 0; i < this.grasses.length; i++) this.grasses[i].visible = false;
            for (i = 0; i < this.twigs.length; i++) this.twigs[i].visible = false;
            if (this.creekLantern !== undefined) this.creekLantern.visible = false;
            if (this.boughL !== undefined) this.boughL.visible = false;
            if (this.boughR !== undefined) this.boughR.visible = false;
        }

        // 5. Zone 4：北塔实体门、守卒、桌面宣纸与暖灯（camEyeX >= 41m 或进入 tower 阶段即激活；接近塔院后无缝接管全局灯光）
        const towerOwnsLights = p.player.x >= XIAOMAN_WORLD.towerApproachX || p.phase.indexOf("tower-") === 0;
        if (camEyeX >= 41.0 || towerOwnsLights) {
            this.lastTowerState = this.towerCtrl.update(
                p,
                dt,
                cue.tower.seqElapsed,
                this.moonLight,
                this.fillLight,
                this.roomLightA,
                this.roomLightB,
                vfx,
                onShake,
                towerOwnsLights,
            );
        } else {
            this.towerCtrl.hide();
        }

        // 6. 全程平滑连续布光 + 动态 2 槽位局部点光源池（总灯光严格 ≤5 盏，段间零色温跳变）
        if (!towerOwnsLights) {
            const x = camEyeX;
            const wVil = smoothstep(16.5, 20.5, x) * (1 - smoothstep(27.5, 31.0, x));
            const wFor = smoothstep(27.5, 31.0, x);
            const wDawn = smoothstep(42.2, 45.8, x);
            const wTow = smoothstep(47.8, 51.0, x);

            let mR = lerp(126, 174, memW);
            let mG = lerp(164, 182, memW);
            let mB = lerp(218, 206, memW);
            let mInt = lerp(1.56, 1.70, memW);
            let mPitch = -44;
            let mYaw = -26;

            let fR = lerp(56, 92, memW);
            let fG = lerp(78, 92, memW);
            let fB = lerp(116, 102, memW);
            let fInt = lerp(0.44, 0.56, memW);

            // 混入空村墨青冷压迫
            mR = lerp(mR, 118, wVil); mG = lerp(mG, 152, wVil); mB = lerp(mB, 204, wVil); mInt = lerp(mInt, 1.46, wVil);
            mPitch = lerp(mPitch, -52, wVil); mYaw = lerp(mYaw, -32, wVil);
            fR = lerp(fR, 48, wVil); fG = lerp(fG, 66, wVil); fB = lerp(fB, 96, wVil); fInt = lerp(fInt, 0.36, wVil);

            // 混入密林深雾青 -> 溪湾拂晓微暖 -> 北塔门廊基线 (126,158,208) int 1.32，与 towerCtrl 零跳变衔接！
            const forMR = lerp(120, 166, wDawn), forMG = lerp(164, 178, wDawn), forMB = lerp(198, 212, wDawn), forMI = lerp(1.52, 1.74, wDawn);
            const forFR = lerp(52, 82, wDawn), forFG = lerp(76, 94, wDawn), forFB = lerp(96, 116, wDawn), forFI = lerp(0.46, 0.64, wDawn);
            mR = lerp(mR, forMR, wFor); mG = lerp(mG, forMG, wFor); mB = lerp(mB, forMB, wFor); mInt = lerp(mInt, forMI, wFor);
            mPitch = lerp(mPitch, -46, wFor); mYaw = lerp(mYaw, -24, wFor);
            fR = lerp(fR, forFR, wFor); fG = lerp(fG, forFG, wFor); fB = lerp(fB, forFB, wFor); fInt = lerp(fInt, forFI, wFor);

            mR = lerp(mR, 126, wTow); mG = lerp(mG, 158, wTow); mB = lerp(mB, 208, wTow); mInt = lerp(mInt, 1.32, wTow);
            mPitch = lerp(mPitch, -42, wTow); mYaw = lerp(mYaw, -34, wTow);
            fR = lerp(fR, 62, wTow); fG = lerp(fG, 80, wTow); fB = lerp(fB, 108, wTow); fInt = lerp(fInt, 0.48, wTow);

            this.moonLight.color = Color3(Math.round(mR), Math.round(mG), Math.round(mB));
            this.moonLight.intensity = mInt;
            this.moonLight.angles = Vec3(mPitch, mYaw, 0);
            this.fillLight.color = Color3(Math.round(fR), Math.round(fG), Math.round(fB));
            this.fillLight.intensity = fInt;

            // 动态 2 槽位局部叙事点光源池（平滑按距离权重淡入淡出，彻底避免切换闪跳）
            const candidates: { x: number; y: number; z: number; r: number; g: number; b: number; intensity: number; range: number }[] = [
                { x: 2.45, y: 1.32, z: 0.42, r: 144, g: 182, b: 226, intensity: 1.25, range: 5.0 },
                {
                    x: p.cartAxle / 100 - 0.25 * memW,
                    y: lerp(1.65, 1.38, memW),
                    z: 0.72,
                    r: Math.round(lerp(166, 255, memW)),
                    g: Math.round(lerp(192, 192, memW)),
                    b: Math.round(lerp(224, 108, memW)),
                    intensity: lerp(1.05, 2.55, memW),
                    range: lerp(3.4, 4.2, memW),
                },
                { x: 15.40, y: 1.55, z: -0.75, r: 255, g: 196, b: 108, intensity: 2.6 * pulse, range: 5.2 },
                { x: 21.12, y: 0.85, z: 0.36, r: 212, g: 178, b: 134, intensity: 1.05, range: 2.8 },
                { x: p.passed ? 27.60 : 25.75, y: 1.32, z: 0.20, r: 162, g: 198, b: 236, intensity: p.passed ? 2.25 : 1.95, range: 4.8 },
                { x: 38.25, y: 1.85, z: 0.65, r: 154, g: 194, b: 224, intensity: 1.35, range: 6.2 },
                { x: 43.04, y: 0.72, z: -0.62, r: 255, g: 198, b: 112, intensity: 3.0 * flick, range: 5.8 },
                { x: 47.55, y: 1.10, z: -0.72, r: 255, g: 196, b: 118, intensity: 2.3 * pulse, range: 5.2 },
                { x: 53.97, y: 0.72, z: 0.25, r: 255, g: 204, b: 122, intensity: 1.55 * pulse, range: 4.2 },
            ];
            let bestA = -1, scoreA = 0, wA = 0;
            let bestB = -1, scoreB = 0, wB = 0;
            let ci = 0;
            for (ci = 0; ci < candidates.length; ci++) {
                const c = candidates[ci];
                const d = Math.abs(c.x - x);
                const w = smoothstep(c.range + 7.5, c.range + 0.8, d);
                const sc = w * c.intensity;
                if (sc > scoreA) {
                    bestB = bestA; scoreB = scoreA; wB = wA;
                    bestA = ci; scoreA = sc; wA = w;
                } else if (sc > scoreB) {
                    bestB = ci; scoreB = sc; wB = w;
                }
            }
            if (bestA >= 0) {
                const a = candidates[bestA];
                this.roomLightA.color = Color3(a.r, a.g, a.b);
                this.roomLightA.intensity = a.intensity * wA;
                this.roomLightA.range = a.range;
                this.roomLightA.position = Vec3(a.x, a.y, a.z);
            } else {
                this.roomLightA.intensity = 0;
            }
            if (bestB >= 0) {
                const b = candidates[bestB];
                this.roomLightB.color = Color3(b.r, b.g, b.b);
                this.roomLightB.intensity = b.intensity * wB;
                this.roomLightB.range = b.range;
                this.roomLightB.position = Vec3(b.x, b.y, b.z);
            } else {
                this.roomLightB.intensity = 0;
            }
        }
    }

    // ---------------------------------------------------------------- Gate 城门风台 24 秒真 3D 转景

    private updateGate(
        p: Play,
        dt: number,
        vfx: Xiaoman3DVfx,
        cue: CinematicCamContext,
        onShake: (trauma: number) => void,
    ): void {
        const ox = p.ox / 100;
        const doorX = (p.room.story?.gate?.doorX ?? p.ox + 860) / 100;
        const m = clamp01(cue.gate.effectiveMorph);
        const tick = cue.gate.countTick;
        const imp = clamp01(cue.gate.behindGateImpulse ?? 0);
        const silent = cue.gate.behindGateSilent === true;

        // 门内断后搏杀脉冲上升沿：触发城门轻微镜头震动与门缝灰尘簌落
        if (dt > 0 && imp > this.prevBehindGateImpulse + 0.15) {
            onShake(Math.min(0.32, 0.10 + imp * 0.22));
            vfx.spawnWoodSplinters(doorX * 100 + 8, 92, 0);
        }
        this.prevBehindGateImpulse = imp;

        // 从城内火光微暖过渡到城外极寒铅青冷月（12 声死寂后进一步压冷）
        const coldShift = silent ? Math.min(1, m + 0.18) : m;
        this.moonLight.color = Color3(
            Math.round(lerp(158, 108, coldShift)),
            Math.round(lerp(170, 148, coldShift)),
            Math.round(lerp(194, 212, coldShift)),
        );
        this.moonLight.intensity = lerp(1.36, 1.56, m);
        this.moonLight.angles = Vec3(-42, lerp(-18, -32, m), 0);

        this.fillLight.color = Color3(54, 76, 110);
        this.fillLight.intensity = lerp(0.54, 0.38, coldShift);

        // 1. 重型铁钉城门扇（0..6s 沉稳闭合，门后撞击脉冲时门板微颤）
        if (this.gateDoor === undefined) {
            this.gateDoor = mountModel(this.container, PATH_GATE_DOOR);
        }
        const targetClose = p.phase === "gate-count"
            ? smoothstep(0, 340, tick)
            : 1.0;
        this.gateDoorCloseFrac = targetClose;
        this.gateDoor.visible = true;
        const rattle = imp > 0.05 ? Math.sin(this.time * 58) * 0.012 * imp : 0;
        this.gateDoor.position = Vec3(doorX + 0.04 + rattle, 0.0, -0.50);
        // 门扇从城内微开 (-54°) 沉稳合拢至 0° 封闭门洞
        this.gateDoor.angles = Vec3(0, -(1 - this.gateDoorCloseFrac) * 54 + rattle * 45, 0);

        // 城门内缝隙暖光：1..12 声随门内搏斗火光急促闪烁；12 声撞门死寂后彻底熄灭（男主线待握重逢时回暖）
        const fireFlick = 0.84 + Math.sin(this.time * 13.5) * 0.16;
        let innerWarm = (1 - this.gateDoorCloseFrac * 0.86) + imp * 0.95;
        if (silent && p.phase !== "gate-wait") {
            innerWarm = Math.max(0.02, imp * 0.55);
        } else if (p.phase === "gate-wait") {
            innerWarm += 0.28;
        }
        this.roomLightA.color = Color3(
            Math.round(lerp(248, 224, imp)),
            Math.round(lerp(176, 98, imp)),
            Math.round(lerp(92, 48, imp)),
        );
        this.roomLightA.intensity = Math.max(0.04, 2.35 * innerWarm) * (imp > 0.1 ? fireFlick : (0.94 + Math.sin(this.time * 3.1) * 0.06));
        this.roomLightA.range = 4.6;
        this.roomLightA.position = Vec3(doorX - 0.35, 0.82, 0.05);

        // 外侧栈道冷月聚焦 + 远方红布木桩微光
        this.roomLightB.color = Color3(144, 182, 226);
        this.roomLightB.intensity = lerp(0.68, 1.38, m);
        this.roomLightB.range = 5.0;
        this.roomLightB.position = Vec3(ox + 10.65, 1.32, 0.42);

        // 2. 栈道系红布木桩（移至后缘 x=10.35, z=-0.34，布结贴柱右侧 +0.05m 零穿模、0% 遮挡小满与红布）
        if (this.gateCloth === undefined) {
            this.gateCloth = this.registerAnimated(mountModel(this.container, PATH_GATE_CLOTH));
        }
        this.gateCloth.visible = true;
        this.gateCloth.position = Vec3(ox + 10.40, 0.64, -0.34);
        this.gateCloth.angles = Vec3(0, 12, 0);
        if (!this.gateClothPlaying) {
            this.gateClothPlaying = true;
            this.gateCloth.play("flutter", true);
        }
        this.gateCloth.speed = 0.85 + m * 0.45;

        // 3. 19 声呼吸停顿（1260..1438 拍）：小满嘴边散出轻柔真 3D 寒夜白气！
        if (dt > 0 && p.phase === "gate-count" && tick >= 1255 && tick < 1438) {
            this.gateBreathTimer += dt;
            if (this.gateBreathTimer >= 0.48) {
                this.gateBreathTimer = 0;
                const px = p.player.x / 100;
                const py = p.player.y / 100 + 0.50;
                const pz = -p.player.depth / 100 + 0.04;
                vfx.spawnWisp(px - 0.08, py, pz, -0.06, 0.055, 0.03, 0.72, 214, 228, 242, 1.25);
            }
        }
    }

    // ---------------------------------------------------------------- Outside 城外栈台与墙根小路

    private updateOutside(
        p: Play,
        dt: number,
        vfx: Xiaoman3DVfx,
        cue: CinematicCamContext,
        onShake: (trauma: number) => void,
    ): void {
        const ox = p.ox / 100;

        // 孤寒铅青主月光 + 压低平光以拉大寒夜影调对比（红布回忆瞬间柔和回暖）
        const memW = Math.sin(clamp01(cue.outside.clothMemoryT) * Math.PI);
        this.moonLight.color = Color3(
            Math.round(lerp(126, 174, memW)),
            Math.round(lerp(164, 182, memW)),
            Math.round(lerp(218, 206, memW)),
        );
        this.moonLight.intensity = lerp(1.56, 1.70, memW);
        this.moonLight.angles = Vec3(-44, -26, 0);
        this.fillLight.color = Color3(
            Math.round(lerp(56, 92, memW)),
            Math.round(lerp(78, 92, memW)),
            Math.round(lerp(116, 102, memW)),
        );
        this.fillLight.intensity = lerp(0.44, 0.56, memW);

        // 远端北塔微灯点光源（1120 处）
        const pulse = 0.92 + Math.sin(this.time * 2.4) * 0.08;
        this.roomLightA.color = Color3(255, 196, 108);
        this.roomLightA.intensity = 2.6 * pulse;
        this.roomLightA.range = 5.2;
        this.roomLightA.position = Vec3(ox + 11.20, 1.55, -0.75);

        // 首次握柄 3D 红布记忆暖光（用实体 3D 暖光 + 金尘替代平面 2D 缝布贴图弹窗！）
        this.roomLightB.color = Color3(
            Math.round(lerp(166, 255, memW)),
            Math.round(lerp(192, 192, memW)),
            Math.round(lerp(224, 108, memW)),
        );
        this.roomLightB.intensity = lerp(1.05, 2.55, memW);
        this.roomLightB.range = lerp(3.2, 4.0, memW);
        this.roomLightB.position = Vec3(p.cartAxle / 100 - 0.25 * memW, lerp(1.65, 1.38, memW), 0.72);

        if (dt > 0 && memW > 0.25) {
            this.clothWispTimer += dt;
            if (this.clothWispTimer >= 0.14) {
                this.clothWispTimer = 0;
                const cx = p.cartAxle / 100 - 0.26;
                const cy = (p.room.cart.baseY + 26) / 100;
                vfx.spawnWisp(
                    cx + Math.sin(this.time * 7) * 0.08,
                    cy,
                    0.06,
                    0.02,
                    0.16,
                    0.02,
                    0.44,
                    255,
                    206,
                    124,
                    0.85,
                );
            }
        }

        // 1. 主红布检修车（左端红布永远朝 -X，木轮按移动真实转动）
        const c = p.room.cart;
        if (c.bodyW > 0) {
            if (this.cart === undefined) {
                this.cart = this.registerAnimated(mountModel(this.container, PATH_CART));
            }
            this.cart.visible = true;
            this.cart.position = Vec3(p.cartAxle / 100, c.baseY / 100, -(c.depth ?? 0) / 100);
            this.cart.angles = Vec3(0, 0, 0);

            const rolling = Math.abs(p.cartAxle - this.prevCartAxle) > 0.04;
            this.prevCartAxle = p.cartAxle;
            const nextAnim = rolling ? "roll" : "idle";
            if (this.cartAnim !== nextAnim) {
                this.cartAnim = nextAnim;
                this.cart.play(nextAnim, true);
            }
            this.cart.speed = rolling ? 1.15 : 0.75;
        }

        // 2. 拱下联动铁栓（拉车落窝后平滑向上抬起收纳进拱顶，不再瞬间凭空消失！）
        const latchBounds = p.cartLatchBounds();
        if (this.latch === undefined) {
            this.latch = mountModel(this.container, PATH_LATCH);
        }
        if (latchBounds !== undefined) {
            this.latchLastX = latchBounds.x + latchBounds.width * 0.5;
            this.latchLastY = latchBounds.y;
            this.latchLastW = latchBounds.width;
            this.latchLiftFrac = 0;
            this.latch.visible = true;
            this.latch.position = Vec3(this.latchLastX / 100, this.latchLastY / 100, 0.18);
            this.latch.scale = Vec3(Math.max(0.7, this.latchLastW / 48), 1.0, 1.35);
        } else if (this.latchLiftFrac < 1.0) {
            const justDocked = this.latchLiftFrac === 0;
            if (justDocked) {
                onShake(0.28);
                vfx.spawnWoodSplinters(this.latchLastX, this.latchLastY + 34, 0);
            }
            if (dt > 0) {
                this.latchLiftFrac = Math.min(1.0, this.latchLiftFrac + dt * 1.65);
            }
            const eased = smoothstep(0, 1, this.latchLiftFrac);
            this.latch.visible = this.latchLiftFrac < 0.98;
            this.latch.position = Vec3(this.latchLastX / 100, this.latchLastY / 100 + eased * 0.46, 0.18);
            this.latch.scale = Vec3(Math.max(0.7, this.latchLastW / 48), Math.max(0.05, 1.0 - eased * 0.65), 1.35);
        } else {
            this.latch.visible = false;
        }

        // 3. 墙根尽头的远望塔灯
        if (this.outsideLantern === undefined) {
            this.outsideLantern = mountModel(this.container, PATH_LANTERN);
        }
        this.outsideLantern.visible = true;
        this.outsideLantern.position = Vec3(ox + 11.20, 1.48, -0.95);
        this.outsideLantern.angles = Vec3(0, 0, Math.sin(this.time * 1.9) * 3.5);
    }

    // ---------------------------------------------------------------- Village 空村桌下与拾荒者

    private updateVillage(
        p: Play,
        dt: number,
        simSteps: number,
        groundFx: DrawNode.Type,
        vfx: Xiaoman3DVfx,
        onShake: (trauma: number) => void,
    ): void {
        const ox = p.ox / 100;

        // 空村幽闭墨青布光：压低环境补光拉大阴影反差，强化桌底孤身躲避压迫感
        this.moonLight.color = Color3(118, 152, 204);
        this.moonLight.intensity = 1.46;
        this.moonLight.angles = Vec3(-52, -32, 0);
        this.fillLight.color = Color3(48, 66, 96);
        this.fillLight.intensity = 0.36;

        // 院门斜射月光聚焦在铁盆(548)、硬砖(608)与暗渠口(600)
        const culvertPulse = p.passed ? (0.85 + 0.15 * Math.sin(this.time * 2.2)) : 1.0;
        this.roomLightA.color = Color3(162, 198, 236);
        this.roomLightA.intensity = (p.passed ? 2.25 : 1.95) * culvertPulse;
        this.roomLightA.range = 4.2;
        this.roomLightA.position = Vec3(ox + (p.passed ? 5.95 : 5.75), 1.32, p.passed ? -0.10 : 0.45);

        // 瓶架侧微弱暖灰提示光
        this.roomLightB.color = Color3(212, 178, 134);
        this.roomLightB.intensity = 1.05;
        this.roomLightB.range = 2.5;
        this.roomLightB.position = Vec3(ox + 1.12, 0.85, 0.36);

        // 1. 瓶架上的陶瓶
        if (this.shelfBottle === undefined) {
            this.shelfBottle = mountModel(this.container, PATH_BOTTLE);
        }
        const showShelfBottle = p.bottleOnShelf();
        this.shelfBottle.visible = showShelfBottle;
        if (showShelfBottle && p.room.bottle !== undefined) {
            this.shelfBottle.position = Vec3(p.room.bottle.x / 100, p.room.bottle.y / 100, 0);
        }

        // 2. 空中抛物线旋转陶瓶
        if (this.airBottle === undefined) {
            this.airBottle = mountModel(this.container, PATH_BOTTLE);
        }
        if (p.bottleFly !== undefined) {
            this.airBottle.visible = true;
            const prog = clamp01(p.bottleFly.t / BOTTLE_FLY_TIME);
            const z = -(p.bottleFly.startDepth + (p.bottleFly.target.depth - p.bottleFly.startDepth) * prog) / 100;
            this.airBottle.position = Vec3(p.bottleFly.x / 100, p.bottleFly.y / 100, z);
            this.airBottle.angles = Vec3(this.time * 240, 0, -this.time * 540);
        } else {
            this.airBottle.visible = false;
        }

        // 检测本帧瓶子刚刚落地，触发真 3D 深度测试声波环 + 3D 翻滚碎屑 + 相机微震
        if (p.bottleLandT > this.prevBottleLandT + 0.1 && p.bottleLandX >= 0) {
            const lx = p.bottleLandX;
            const kind = p.bottleLandSurface;
            vfx.spawnBottleImpact(lx, p.bottleLandY, p.bottleLandDepth, kind);
            if (kind === "iron") {
                this.basinShakeTimer = 1.15;
                onShake(0.36);
            } else if (kind === "brick") {
                onShake(0.18);
            }
        }
        this.prevBottleLandT = p.bottleLandT;

        // 3. 铁盆（548 处）与金属余振阻尼颤动
        if (this.basin === undefined) {
            this.basin = mountModel(this.container, PATH_BASIN);
        }
        const basinX = (p.room.basinX !== undefined ? p.room.basinX : p.ox + 548) / 100;
        this.basin.visible = true;
        this.basin.position = Vec3(basinX, BASIN_BASE_HEIGHT / 100, -BASIN_DEPTH / 100);
        if (this.basinShakeTimer > 0) {
            this.basinShakeTimer = Math.max(0, this.basinShakeTimer - dt);
            const amp = this.basinShakeTimer / 1.15;
            const wobble = amp * amp;
            this.basin.angles = Vec3(
                Math.sin(this.time * 48) * 14 * wobble,
                Math.sin(this.time * 24) * 6 * wobble,
                Math.cos(this.time * 42) * 16 * wobble,
            );
        } else {
            this.basin.angles = Vec3(0, 0, 0);
        }

        // 4. 暗黑拾荒者 3D 角色与全平面 (x, depth) 转向
        if (p.room.scavenger !== undefined) {
            if (this.scav === undefined) {
                this.scav = this.registerAnimated(mountModel(this.container, PATH_SCAV));
            }
            this.scav.visible = true;
            this.scav.position = Vec3(p.scavX / 100, p.room.scavenger.y / 100, -p.scavDepth / 100);

            if (simSteps > 0) {
                const dx = p.scavX - this.prevScavX;
                const dDepth = p.scavDepth - this.prevScavDepth;
                this.prevScavX = p.scavX;
                this.prevScavDepth = p.scavDepth;
                const stepMove = Math.sqrt(dx * dx + dDepth * dDepth);
                const simDt = simSteps * (1 / 60);
                const measured = stepMove / Math.max(1 / 60, simDt);
                const backend = Math.sqrt(p.scavVx * p.scavVx + p.scavDepthSpeed * p.scavDepthSpeed);
                if (measured > 280) {
                    this.scavSpeed = 0;
                    this.scavMoving = false;
                } else {
                    const raw = Math.min(backend, measured * 1.25 + 6);
                    this.scavSpeed = this.scavSpeed + (raw - this.scavSpeed) * Math.min(1, simDt * 18);
                    if (this.scavSpeed > 8) {
                        this.scavMoving = true;
                    } else if (this.scavSpeed < 3) {
                        this.scavMoving = false;
                    }
                }
            }

            let targetYaw = p.scavDir >= 0 ? 80 : -80;
            if (p.scavState === "chase") {
                const vx = p.player.x - p.scavX;
                const vz = -(p.player.depth - p.scavDepth);
                if (vx * vx + vz * vz > 1) {
                    targetYaw = wrapYawDeg(Math.atan2(vx, vz) * (180 / Math.PI));
                }
            } else if (p.scavState === "turn" || p.scavState === "walk") {
                const vx = p.scavTargetX - p.scavX;
                const vz = -(p.scavTargetDepth - p.scavDepth);
                if (vx * vx + vz * vz > 1) {
                    targetYaw = wrapYawDeg(Math.atan2(vx, vz) * (180 / Math.PI));
                }
            } else if (this.scavMoving && (p.scavVx * p.scavVx + p.scavDepthSpeed * p.scavDepthSpeed) > 4) {
                targetYaw = wrapYawDeg(Math.atan2(p.scavVx, -p.scavDepthSpeed) * (180 / Math.PI));
            }
            this.scavYaw = wrapYawDeg(this.scavYaw + shortestYawDelta(this.scavYaw, targetYaw) * Math.min(1, dt * 10));
            this.scav.angles = Vec3(0, this.scavYaw, 0);

            let nextAnim = "idle";
            if (p.scavState === "chase") {
                nextAnim = this.scavMoving ? "chase" : "turn";
            } else if (p.scavState === "turn") {
                nextAnim = "turn";
            } else if (this.scavMoving && (p.scavState === "walk" || p.scavState === "back" || p.scavState === "patrol")) {
                nextAnim = "walk";
            } else {
                nextAnim = "idle";
            }
            if (this.scavAnim !== nextAnim) {
                this.scavAnim = nextAnim;
                this.scav.play(nextAnim, true);
            }

            // 地面微弱警戒视线扇形（随拾荒者 (x, depth) 与 3D 朝向实时扫动）
            const alert = p.scavState === "chase" || p.scavState === "turn";
            const coneCol = alert ? Color(188, 72, 54, 48) : Color(128, 152, 184, 26);
            const edgeCol = alert ? Color(214, 96, 68, 86) : Color(156, 182, 212, 48);
            const sx = p.scavX;
            const sy = -p.scavDepth;
            const rad = this.scavYaw * (Math.PI / 180);
            const fx = Math.sin(rad);
            const fy = Math.cos(rad);
            const px = -fy;
            const py = fx;
            const coneLen = alert ? 115 : 88;
            const halfSpread = 34;
            groundFx.drawPolygon([
                Vec2(sx, sy),
                Vec2(sx + fx * coneLen + px * halfSpread, sy + fy * coneLen + py * halfSpread),
                Vec2(sx + fx * coneLen - px * halfSpread, sy + fy * coneLen - py * halfSpread),
            ], coneCol, 0.8, edgeCol);
        }

        // 暗渠入口 (560..640) 自然 3D 冷月水雾升腾引导（替换原先硬边平面矩形！）
        if (dt > 0 && p.passed) {
            this.culvertMistTimer += dt;
            if (this.culvertMistTimer >= 0.36) {
                this.culvertMistTimer = 0;
                const mx = ox + 5.75 + ((this.time * 0.37) % 0.50);
                vfx.spawnWisp(mx, 0.08, -0.45, 0.01, 0.14, 0.06, 0.72, 148, 198, 224, 1.35);
            }
        }
    }

    // ---------------------------------------------------------------- Forest 北塔森林与溪湾

    private updateForest(
        p: Play,
        dt: number,
        simSteps: number,
        glow: DrawNode.Type,
        groundFx: DrawNode.Type,
        vfx: Xiaoman3DVfx,
    ): void {
        const ox = p.ox / 100;

        // 密林前半段深寒雾青 -> 走近溪湾水灯与林缘 (1140..1450) 平滑渗入拂晓前微暖靛紫
        const creekDawn = smoothstep(p.ox + 1140, p.ox + 1450, p.player.x);
        this.moonLight.color = Color3(
            Math.round(lerp(120, 166, creekDawn)),
            Math.round(lerp(164, 178, creekDawn)),
            Math.round(lerp(198, 212, creekDawn)),
        );
        this.moonLight.intensity = lerp(1.52, 1.74, creekDawn);
        this.moonLight.angles = Vec3(-46, -24, 0);
        this.fillLight.color = Color3(
            Math.round(lerp(52, 82, creekDawn)),
            Math.round(lerp(76, 94, creekDawn)),
            Math.round(lerp(96, 116, creekDawn)),
        );
        this.fillLight.intensity = lerp(0.46, 0.64, creekDawn);

        // 溪湾水灯暖光（1224 处）
        const flick = 0.90 + Math.sin(this.time * 3.6) * 0.06 + Math.cos(this.time * 6.1) * 0.04;
        this.roomLightA.color = Color3(255, 198, 112);
        this.roomLightA.intensity = 3.0 * flick;
        this.roomLightA.range = 5.8;
        this.roomLightA.position = Vec3(ox + 12.24, 0.72, -0.62);

        // 森林中段冷月林隙光
        this.roomLightB.color = Color3(154, 194, 224);
        this.roomLightB.intensity = 1.35;
        this.roomLightB.range = 6.2;
        this.roomLightB.position = Vec3(ox + 7.45, 1.85, 0.65);

        // 1. 3D 暗林猎犬（竖耳/追击/嗅探动画，支持跨纵深全向转向）
        if (this.dog === undefined) {
            this.dog = this.registerAnimated(mountModel(this.container, PATH_DOG));
        }
        this.dog.visible = true;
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
        this.dog.position = Vec3(p.dogX / 100, dogGround / 100, -p.dogDepth / 100);

        if (simSteps > 0) {
            const ddx = p.dogX - this.prevDogX;
            const ddDepth = p.dogDepth - this.prevDogDepth;
            this.prevDogX = p.dogX;
            this.prevDogDepth = p.dogDepth;
            const dogMove = Math.sqrt(ddx * ddx + ddDepth * ddDepth);
            const simDt = simSteps * (1 / 60);
            const measured = dogMove / Math.max(1 / 60, simDt);
            const backend = Math.sqrt(p.dogVx * p.dogVx + p.dogDepthSpeed * p.dogDepthSpeed);
            if (measured > 340) {
                this.dogSpeed = 0;
                this.dogMoving = false;
            } else {
                const raw = Math.min(backend, measured * 1.25 + 6);
                this.dogSpeed = this.dogSpeed + (raw - this.dogSpeed) * Math.min(1, simDt * 18);
                if (this.dogSpeed > 8) {
                    this.dogMoving = true;
                } else if (this.dogSpeed < 3) {
                    this.dogMoving = false;
                }
            }
        }

        let targetDogYaw = this.dogYaw >= 0 ? 84 : -84;
        if (p.dogState === "chase" || p.dogState === "ear") {
            const vx = p.player.x - p.dogX;
            const vz = -(p.player.depth - p.dogDepth);
            if (vx * vx + vz * vz > 1) {
                targetDogYaw = wrapYawDeg(Math.atan2(vx, vz) * (180 / Math.PI));
            }
        } else if (this.dogMoving && (p.dogVx * p.dogVx + p.dogDepthSpeed * p.dogDepthSpeed) > 4) {
            targetDogYaw = wrapYawDeg(Math.atan2(p.dogVx, -p.dogDepthSpeed) * (180 / Math.PI));
        }
        this.dogYaw = wrapYawDeg(this.dogYaw + shortestYawDelta(this.dogYaw, targetDogYaw) * Math.min(1, dt * 12));
        this.dog.angles = Vec3(0, this.dogYaw, 0);

        let nextDogAnim = "walk";
        if (p.dogState === "ear") {
            nextDogAnim = "ear";
        } else if (p.dogState === "chase") {
            nextDogAnim = this.dogMoving ? "chase" : "ear";
        } else if (p.dogState === "sniff") {
            nextDogAnim = "sniff";
        } else if (this.dogMoving) {
            nextDogAnim = "walk";
        } else {
            nextDogAnim = "idle";
        }
        if (this.dogAnim !== nextDogAnim) {
            this.dogAnim = nextDogAnim;
            this.dog.play(nextDogAnim, true);
        }

        // 2. 林径与岸畔隐蔽高草丛集群（与 FOREST_BUSH_ZONES 单一真源 100% 绑定，带地面苔叶底影、钻草拨动与飘叶反馈）
        if (this.grasses.length === 0) {
            let gIdx = 0;
            for (gIdx = 0; gIdx < FOREST_GRASS_CLUMPS.length; gIdx++) {
                this.grasses.push(mountModel(this.container, PATH_GRASS));
            }
        }
        const playerLx = p.player.x - p.ox;
        let activeBushZone = -1;
        let zi = 0;
        for (zi = 0; zi < FOREST_BUSH_ZONES.length; zi++) {
            const bz = FOREST_BUSH_ZONES[zi];
            const insideZone = playerLx >= bz.x0 && playerLx <= bz.x1
                && p.player.depth >= bz.depth.min && p.player.depth <= bz.depth.max && p.player.y <= 14;
            if (insideZone) {
                activeBushZone = zi;
            }
            const cx = p.ox + (bz.x0 + bz.x1) * 0.5;
            const cy = -(bz.depth.min + bz.depth.max) * 0.5;
            const rx = (bz.x1 - bz.x0) * 0.54;
            const ry = (bz.depth.max - bz.depth.min) * 0.48;
            const shelteredHere = insideZone && p.inBrushCover;
            groundFx.drawEllipse(
                Vec2(cx, cy),
                rx + (shelteredHere ? 4 : 2),
                ry + (shelteredHere ? 4 : 2),
                shelteredHere ? Color(124, 198, 160, 120) : Color(76, 132, 104, 58),
            );
            groundFx.drawEllipse(
                Vec2(cx, cy),
                rx,
                ry,
                shelteredHere ? Color(48, 96, 74, 132) : Color(30, 62, 48, 98),
            );
        }
        const movingInBush = activeBushZone >= 0 && (Math.abs(p.player.vx) > 8 || Math.abs(p.player.depthSpeed) > 8);
        if (dt > 0) {
            if (activeBushZone >= 0 && activeBushZone !== this.prevBushZone) {
                vfx.spawnBushLeaves(p.player.x, p.player.y, p.player.depth);
                this.bushLeafTimer = 0;
            } else if (movingInBush) {
                this.bushLeafTimer += dt;
                if (this.bushLeafTimer >= 0.42) {
                    this.bushLeafTimer = 0;
                    vfx.spawnBushLeaves(p.player.x, p.player.y, p.player.depth);
                }
            } else {
                this.bushLeafTimer = 0;
            }
        }
        this.prevBushZone = activeBushZone;

        let gi = 0;
        for (gi = 0; gi < FOREST_GRASS_CLUMPS.length; gi++) {
            const c = FOREST_GRASS_CLUMPS[gi];
            const distToPlayer = Math.abs(playerLx - c.x) + Math.abs(-p.player.depth / 100 - c.z) * 100;
            const rustle = (c.zoneIdx >= 0 && c.zoneIdx === activeBushZone && distToPlayer < 85)
                ? Math.sin(this.time * 11.5 + gi * 1.7) * (movingInBush ? 6.8 : 3.2)
                : 0;
            const sway = Math.sin(this.time * 1.8 + gi * 1.1) * 2.4 + rustle;
            const clump = this.grasses[gi];
            clump.visible = true;
            clump.position = Vec3(ox + c.x / 100, 0.0, c.z);
            clump.angles = Vec3(0, c.yaw, sway);
            clump.scale = Vec3(c.scaleX, c.scaleY, 1.0);
        }

        // 3. 四处林径枯枝堆 + 真 3D 飞溅木屑反馈
        if (this.twigs.length === 0) {
            let ti = 0;
            for (ti = 0; ti < TWIG_OFFSETS.length; ti++) {
                this.twigs.push(mountModel(this.container, PATH_TWIG));
            }
        }
        let curTwig = -1;
        let ti = 0;
        for (ti = 0; ti < TWIG_OFFSETS.length; ti++) {
            const tx = p.ox + TWIG_OFFSETS[ti];
            const m = this.twigs[ti];
            m.visible = true;
            m.position = Vec3(tx / 100, 0.005, 0.06);
            m.angles = Vec3(0, ti * 35, 0);
            if (!p.player.crouch && p.player.y <= 8 && Math.abs(p.player.x - tx) <= 18
                && Math.abs(p.player.depth + 6) <= 24
                && (Math.abs(p.player.vx) > 10 || Math.abs(p.player.depthSpeed) > 10)) {
                curTwig = ti;
            }
        }
        if (curTwig >= 0 && curTwig !== this.lastSnappedTwig) {
            const tx = p.ox + TWIG_OFFSETS[curTwig];
            vfx.spawnWoodSplinters(tx, 4, p.player.depth);
        }
        this.lastSnappedTwig = curTwig;

        // 4. 溪湾石墩暖灯 + 流动水面碎灯倒影
        if (this.creekLantern === undefined) {
            this.creekLantern = mountModel(this.container, PATH_LANTERN);
        }
        this.creekLantern.visible = true;
        this.creekLantern.position = Vec3(ox + 12.24, 0.48, -0.74);
        this.creekLantern.angles = Vec3(0, 0, Math.sin(this.time * 1.6) * 2.8);

        const lampX = p.ox + 1224;
        let ri = 0;
        for (ri = 0; ri < 4; ri++) {
            const phase = this.time * 2.1 + ri * 1.3;
            const sx = Math.sin(phase) * (4 + ri * 2.5);
            const w = 22 - ri * 3.5;
            const a = Math.round(135 - ri * 26);
            groundFx.drawEllipse(Vec2(lampX + sx, -26 + ri * 14), w, 2.2, Color(246, 214, 146, a));
        }
        glow.drawEllipse(Vec2(lampX + Math.sin(this.time * 1.7) * 3, 2), 20, 2.6, Color(242, 214, 148, 128));

        // 5. 溪岸苍松真实附干垂枝：锚定在左右苍松树干 (12.74 & 15.66, z=-1.32)，随步上溪岸 (1310 -> 1435) 向外摆开露出远方 3D 北塔！
        if (this.boughL === undefined) {
            this.boughL = mountModel(this.container, PATH_BOUGH);
            this.boughR = mountModel(this.container, PATH_BOUGH);
        }
        const targetReveal = smoothstep(p.ox + 1310, p.ox + 1435, p.player.x);
        this.creekReveal += (targetReveal - this.creekReveal) * Math.min(1, dt * 4.5);
        const swayB = Math.sin(this.time * 1.4) * 1.8;
        this.boughL.visible = true;
        this.boughL.position = Vec3(ox + 12.70, 1.62 + this.creekReveal * 0.14, -1.32);
        this.boughL.angles = Vec3(0, 8 + this.creekReveal * 58, -4 + this.creekReveal * 26 + swayB);
        this.boughL.scale = Vec3(1.18, 1.0, 1.0);

        if (this.boughR !== undefined) {
            this.boughR.visible = true;
            this.boughR.position = Vec3(ox + 15.70, 1.58 + this.creekReveal * 0.14, -1.32);
            this.boughR.angles = Vec3(0, 172 - this.creekReveal * 58, 4 - this.creekReveal * 26 - swayB);
            this.boughR.scale = Vec3(1.18, 1.0, 1.0);
        }
    }

    getDebugState(): Xiaoman3DEntitiesDebug {
        return {
            room: this.lastRoom,
            doorOpenFrac: this.lastTowerState.doorOpenFrac,
            basinShakeTimer: this.basinShakeTimer,
            creekReveal: this.creekReveal,
            scavAnim: this.scavAnim,
            dogAnim: this.dogAnim,
            guardAnim: this.lastTowerState.guardAnim,
            cartAnim: this.cartAnim,
            activeRings: this.vfxRef !== undefined ? this.vfxRef.getActiveRingCount() : 0,
            latchLiftFrac: this.latchLiftFrac,
            gateDoorCloseFrac: this.gateDoorCloseFrac,
            tower: this.lastTowerState,
        };
    }
}
