/**
 * 《向西守望》2D 末段与 3D 全程情绪光影滤镜及原生后处理着色器系统（AtmosphereGradeSystem）。
 *
 * 三层协同架构：
 * 1. 全平台原生着色器后处理（View.postEffect + builtin:fs_spritesaturation）：
 *    - 通过 u_adjustment.x 平滑调节真实画面饱和度（城门残血 0.82 → 24s 转景坠至 0.64 → 城外 0.66 → 空村 0.58/桌下 0.52 →
 *      密林 0.62 过溪湾渐回 0.86 → 北塔入室恢复 1.00；红布回忆瞬时回暖至 0.94）；
 *    - 菜单、暂停、男主正常线或饱和度接近 1.0 时自动卸载 View.postEffect，零开销零干扰；
 *    - 在 Dora SSR 1.10.2 中，开启 View.postEffect 会让 Director 将 _ui 合入 Main 视图，
 *      同时 View3D::render3D() 中的 Surface3D（以及存在任意 2D 子节点时的 View3D）会经 pushBack
 *      排在 Main 之后直接绘制到主帧缓冲，导致 3D/Surface3D 盖死全部 Director.ui；
 *      此外 GL 系后端抓帧还会导致 3D 场景整层上下翻转。因此在引擎上游修复前，全平台统一不挂载
 *      View.postEffect（策略为 `off`），改由跨平台 2D 情绪色罩/暗角/雨丝图层与 3D PBR 灯光协同呈现。
 *      引擎侧抓帧方向与视图排序问题见 docs/原生后处理朝向与GL抓帧翻转.md。
 *    - 任何异常自动安全降级，不阻断渲染。
 * 2. 2D 城门残血冰火撕裂光场（gate-hold <80% / gate-send）：
 *    - 左侧城内持续晃动的暗橘红战火逆光与残火星；
 *    - 右侧城门洞与门底渗入的刺骨青白冷月雾光；
 *    - 持续呼吸的暗朱墨烟四周渐晕（区别于单次受击红闪）。
 * 3. 3D 全程屏幕氛围滤镜与天气补齐（worldOverlayDraw + fgGlow，位于 3D 之上、HUD/字幕之下）：
 *    - 情绪色罩、动态四边电影暗角（空村桌下拾荒者靠近时向中心收紧伴微弱心跳脉动）；
 *    - 城门后半段与城外斜向冷雨细丝（固定 48 根零分配对象池，严格吃 worldDt 暂停冻结）；
 *    - 密林冷月斜光束与溪湾破晓天际微曦、红布回忆琥珀边缘光晕、北塔暖室油灯柔晕。
 */

import { App, Color, DrawNode, Rect, SpriteEffect, Vec2, View } from "Dora";
import { GATE_ROUTE_PERCENT, Play } from "Script/watch/play";
import { XIAOMAN_WORLD } from "Script/watch/rooms";
import { DualRouteSnapshot } from "Script/watch/fe/contract";
import { CinematicCamContext } from "Script/watch/fe/scenes/xiaoman3d_camera";
import { fillGradQuad, fillHGradRect, fillRadialGlow, fillVGradRect } from "Script/watch/fe/theme";

interface RainDrop3D {
    fx: number;
    fy: number;
    speed: number;
    len: number;
    alpha: number;
}

export interface AtmosphereGradeDebug {
    saturation: number;
    targetSaturation: number;
    postEffectActive: boolean;
    shaderSupported: boolean;
    postEffectMode: ViewPostFxMode;
    vignetteStrength: number;
    washAlpha: number;
    rainIntensity: number;
    modeTag: string;
}

/**
 * 原生后处理着色器策略：
 * - `builtin`：保留类型供引擎上游修复后恢复；
 * - `off`：全平台不挂载 View.postEffect，仅保留跨平台 2D 情绪色罩/暗角/雨丝图层与 3D PBR 灯光。
 *
 * 说明：Dora SSR 1.10.2 在开启 View.postEffect 时，Director::doRender() 不再为 _ui 建独立 UI 视图，
 * 而 View3D::render3D() 仍把 Surface3D（及存在任意 2D 子节点时的 View3D）经 pushBack 排在 Main 之后，
 * 导致 Windows/macOS/iOS 上 3D 场景与 Surface3D 阴影/宣纸页盖在 Director.ui 之上；GL 后端还会整层上下翻转。
 * 故全平台统一收口为 `off`。
 */
export type ViewPostFxMode = "builtin" | "off";

/** 全平台当前原生后处理策略：在 Dora 1.10.2 引擎视图排序与 GL 抓帧翻转修复前统一关闭。 */
const VIEW_POST_FX_MODE: ViewPostFxMode = "off";

/** GL 系后端当前原生后处理策略（兼容既有验收脚本接口）。 */
export function glViewPostFxMode(): ViewPostFxMode {
    return VIEW_POST_FX_MODE;
}

/** 按引擎平台决定原生后处理策略（全平台统一返回 `off`，杜绝 3D/Surface3D 盖死 Director.ui）。 */
export function viewPostFxModeForPlatform(_platform: string): ViewPostFxMode {
    return VIEW_POST_FX_MODE;
}

/** 当前运行平台的原生后处理策略；任何读取异常都退回 off，绝不冒险挂载会翻转画面的着色器。 */
export function resolveViewPostFxMode(): ViewPostFxMode {
    try {
        return viewPostFxModeForPlatform(App.platform);
    } catch {
        return "off";
    }
}

const RAIN_POOL_SIZE = 48;

function clamp01(v: number): number {
    if (v <= 0) return 0;
    if (v >= 1) return 1;
    return v;
}

function smoothstep(e0: number, e1: number, x: number): number {
    const t = clamp01((x - e0) / Math.max(0.0001, e1 - e0));
    return t * t * (3 - 2 * t);
}

function lerp(a: number, b: number, t: number): number {
    return a + (b - a) * t;
}

function hash01(seed: number): number {
    const x = Math.sin(seed * 127.1 + 311.7) * 43758.5453;
    return x - Math.floor(x);
}

export class AtmosphereGradeSystem {
    private satEffect: SpriteEffect.Type | undefined;
    private shaderInitTried = false;
    private shaderSupported = false;
    private postEffectMounted = false;
    private postFxMode: ViewPostFxMode = "off";

    private time = 0;
    private currentSat = 1.0;
    private targetSat = 1.0;
    private lastVignette = 0;
    private lastWashAlpha = 0;
    private lastRainIntensity = 0;
    private modeTag = "neutral";

    private rainPool: RainDrop3D[] = [];

    constructor() {
        let i = 0;
        for (i = 0; i < RAIN_POOL_SIZE; i++) {
            this.rainPool.push({
                fx: hash01(i * 19.3 + 1.1),
                fy: hash01(i * 37.7 + 4.3),
                speed: 0.72 + hash01(i * 11.9) * 0.55,
                len: 16 + hash01(i * 23.1) * 18,
                alpha: 0.35 + hash01(i * 29.7) * 0.50,
            });
        }
    }

    reset(): void {
        this.currentSat = 1.0;
        this.targetSat = 1.0;
        this.lastVignette = 0;
        this.lastWashAlpha = 0;
        this.lastRainIntensity = 0;
        this.modeTag = "neutral";
        this.clearPostEffect();
    }

    clearPostEffect(): void {
        if (this.postEffectMounted) {
            try {
                (View as unknown as { postEffect: SpriteEffect.Type | undefined }).postEffect = undefined;
            } catch {
                // ignore on non-postEffect environments
            }
            this.postEffectMounted = false;
        }
    }

    private ensureShader(): boolean {
        if (this.shaderInitTried) {
            return this.shaderSupported;
        }
        this.shaderInitTried = true;
        this.postFxMode = resolveViewPostFxMode();
        if (this.postFxMode === "off") {
            // Dora 1.10.2 的 View.postEffect 存在视图排序盖死 UI 与 GL 抓帧翻转缺陷，全平台不挂载。
            this.satEffect = undefined;
            this.shaderSupported = false;
            return false;
        }
        try {
            const eff = SpriteEffect("builtin:vs_sprite", "builtin:fs_spritesaturation");
            if (eff !== undefined) {
                const pass = eff.get(1);
                if (pass !== undefined) {
                    pass.set("u_adjustment", 1.0, 0, 0, 0);
                    this.satEffect = eff;
                    this.shaderSupported = true;
                    return true;
                }
            }
        } catch {
            this.satEffect = undefined;
            this.shaderSupported = false;
        }
        return false;
    }

    private applyPostSaturation(sat: number, allowMount: boolean): void {
        const clamped = Math.max(0.45, Math.min(1.12, sat));
        if (!allowMount || Math.abs(clamped - 1.0) < 0.012) {
            this.clearPostEffect();
            return;
        }
        if (!this.ensureShader() || this.satEffect === undefined) {
            this.clearPostEffect();
            return;
        }
        try {
            const pass = this.satEffect.get(1);
            if (pass !== undefined) {
                pass.set("u_adjustment", clamped, 0, 0, 0);
            }
            if (!this.postEffectMounted) {
                View.postEffect = this.satEffect;
                this.postEffectMounted = true;
            }
        } catch {
            this.shaderSupported = false;
            this.clearPostEffect();
        }
    }

    private computeTargetSaturation(p: Play, view: DualRouteSnapshot, use3D: boolean, cue?: CinematicCamContext): number {
        const key = p.room.key;
        if (view.visualMode === "museum" || key === "museum") {
            this.modeTag = "neutral";
            return 1.0;
        }

        // 1. 2D 城门残血末段与女主线 P05 送别（支持旧 gate 与无缝夜城北城门段）
        const isGateRoom = key === "gate" || (key === "city_night" && p.phase.indexOf("gate-") === 0);
        if (isGateRoom && !use3D) {
            const gateWounded = p.maxHp > 0 && p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp;
            if (p.phase === "gate-farewell" && (view.storyRoute === "child" || gateWounded)) {
                this.modeTag = "gate-2d-farewell";
                return 0.78;
            }
            if ((p.phase === "gate-hold" || p.phase === "gate-send") && gateWounded) {
                this.modeTag = "gate-2d-wounded";
                return p.phase === "gate-send" ? 0.80 : 0.85;
            }
            this.modeTag = "neutral";
            return 1.0;
        }

        if (!use3D) {
            this.modeTag = "neutral";
            return 1.0;
        }

        // 2. 3D 全程五房饱和度弧线（随孤寂与夜色递进降饱和，回忆与北塔入室柔和回暖）
        if (isGateRoom) {
            const m = clamp01(cue?.gate.effectiveMorph ?? 0);
            const silent = cue?.gate.behindGateSilent === true;
            const reunion = clamp01(cue?.gate.reunionPixelReturn ?? 0);
            if (reunion > 0.05) {
                this.modeTag = "gate-3d-reunion";
                return lerp(0.76, 1.0, reunion);
            }
            this.modeTag = silent ? "gate-3d-silent" : "gate-3d-count";
            return lerp(0.86, silent ? 0.62 : 0.70, m);
        }
        if (key === "xiaoman_journey") {
            const px = p.player.x;
            if (px >= XIAOMAN_WORLD.towerApproachX || p.phase.indexOf("tower-") === 0) {
                const indoors = p.towerDoorOpen || p.phase === "tower-desk" || p.phase === "tower-given" || p.phase === "tower-end";
                const warmT = indoors ? smoothstep(XIAOMAN_WORLD.towerOffset + 455, XIAOMAN_WORLD.towerOffset + 560, px) : 0;
                const endWarm = (p.phase === "tower-given" || p.phase === "tower-end") ? 1.0 : warmT;
                this.modeTag = endWarm > 0.35 ? "tower-3d-warm" : "tower-3d-porch";
                return lerp(0.80, 1.0, endWarm);
            }
            if (px >= XIAOMAN_WORLD.culvertX1) {
                const creekDawn = smoothstep(XIAOMAN_WORLD.forestOffset + 1140, XIAOMAN_WORLD.forestOffset + 1450, px);
                this.modeTag = creekDawn > 0.15 ? "forest-3d-dawn" : "forest-3d-cold";
                return lerp(0.62, 0.86, creekDawn);
            }
            if (px >= XIAOMAN_WORLD.outsideEndX) {
                const underTable = p.player.crouch && px >= XIAOMAN_WORLD.villageTableX0 - 18 && px <= XIAOMAN_WORLD.villageTableX1 + 16;
                this.modeTag = underTable ? "village-3d-undertable" : "village-3d-cold";
                return underTable ? 0.52 : 0.58;
            }
            const memW = Math.sin(clamp01(cue?.outside.clothMemoryT ?? 0) * Math.PI);
            this.modeTag = memW > 0.08 ? "outside-3d-memory" : "outside-3d-cold";
            return lerp(0.66, 0.94, memW);
        }
        if (key === "outside") {
            const memW = Math.sin(clamp01(cue?.outside.clothMemoryT ?? 0) * Math.PI);
            this.modeTag = memW > 0.08 ? "outside-3d-memory" : "outside-3d-cold";
            return lerp(0.66, 0.94, memW);
        }
        if (key === "village") {
            const underTable = p.player.crouch && p.player.x >= p.ox + 286 && p.player.x <= p.ox + 432;
            this.modeTag = underTable ? "village-3d-undertable" : "village-3d-cold";
            return underTable ? 0.52 : 0.58;
        }
        if (key === "forest") {
            const creekDawn = smoothstep(p.ox + 1140, p.ox + 1450, p.player.x);
            this.modeTag = creekDawn > 0.15 ? "forest-3d-dawn" : "forest-3d-cold";
            return lerp(0.62, 0.86, creekDawn);
        }
        if (key === "tower") {
            const indoors = p.towerDoorOpen || p.phase === "tower-desk" || p.phase === "tower-given" || p.phase === "tower-end";
            const warmT = indoors ? smoothstep(p.ox + 455, p.ox + 560, p.player.x) : 0;
            const endWarm = (p.phase === "tower-given" || p.phase === "tower-end") ? 1.0 : warmT;
            this.modeTag = endWarm > 0.35 ? "tower-3d-warm" : "tower-3d-porch";
            return lerp(0.80, 1.0, endWarm);
        }

        this.modeTag = "neutral";
        return 1.0;
    }

    update(dt: number, p: Play, view: DualRouteSnapshot, use3D: boolean, cue?: CinematicCamContext): void {
        if (p.paused) {
            this.clearPostEffect();
            return;
        }
        const safeDt = Math.min(0.05, Math.max(0, dt));
        this.time += safeDt;

        this.targetSat = this.computeTargetSaturation(p, view, use3D, cue);
        const rate = Math.min(1, safeDt * 3.8);
        this.currentSat += (this.targetSat - this.currentSat) * (safeDt > 0 ? rate : 1);
        this.applyPostSaturation(this.currentSat, true);

        // 推进 3D 屏幕冷雨对象池（暂停绝对冻结）
        if (use3D && (p.room.key === "outside" || p.room.key === "gate" || p.room.key === "city_night"
            || (p.room.key === "xiaoman_journey" && p.player.x < XIAOMAN_WORLD.villageStartX))) {
            let i = 0;
            for (i = 0; i < this.rainPool.length; i++) {
                const r = this.rainPool[i];
                r.fy -= r.speed * safeDt * 1.15;
                r.fx -= r.speed * safeDt * 0.24;
                if (r.fy < -0.05) {
                    r.fy += 1.10;
                    r.fx = (r.fx + 1.37) % 1.0;
                }
                if (r.fx < -0.05) {
                    r.fx += 1.10;
                }
            }
        }
    }

    /** 在世界之上、HUD/字幕之下叠加情绪滤镜、冰火割裂光场、动态电影暗角与 3D 冷雨/微曦。 */
    drawOverlay(
        overlayDraw: DrawNode.Type,
        glowDraw: DrawNode.Type,
        p: Play,
        view: DualRouteSnapshot,
        w: number,
        h: number,
        use3D: boolean,
        cue?: CinematicCamContext,
    ): void {
        this.lastVignette = 0;
        this.lastWashAlpha = 0;
        this.lastRainIntensity = 0;
        if (w <= 0 || h <= 0) {
            return;
        }
        const key = p.room.key;
        const fxScale = Math.max(0.5, Math.min(2.2, Math.min(w / 1280, h / 720)));

        // ── A. 2D 城门残血末段（gate-hold <80% / gate-send）：冰火撕裂光场 + 持续暗朱墨烟压迫渐晕 ──
        if (!use3D && (key === "gate" || key === "city_night") && (p.phase === "gate-hold" || p.phase === "gate-send")) {
            const gateWounded = p.maxHp > 0 && p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp;
            if (!gateWounded) {
                return;
            }
            const sendBoost = p.phase === "gate-send" ? 1.18 : 1.0;
            const firePulse = 0.76 + 0.24 * Math.sin(this.time * 11.5 + Math.sin(this.time * 4.3));
            const breath = 0.84 + 0.16 * Math.sin(this.time * 2.6);

            // 1. 左侧城内战火暗橘逆光（即便 gate-send 清敌后依然迫近，体现断后危机）
            fillRadialGlow(
                glowDraw,
                w * 0.08,
                h * 0.52,
                w * 0.44,
                h * 0.62,
                Color(218, 76, 38, Math.round(78 * firePulse * sendBoost)),
                Color(148, 32, 22, 0),
                16,
            );
            // 城内残火星持续飘升（尤其在 gate-send 维持紧张感）
            if (p.phase === "gate-send") {
                let ei = 0;
                for (ei = 0; ei < 14; ei++) {
                    const ph = (this.time * (0.34 + (ei % 4) * 0.11) + ei * 0.19) % 1;
                    const ex = w * (0.03 + ((ei * 0.033) % 0.40)) + Math.sin(this.time * 2.8 + ei) * 16 * fxScale;
                    const ey = h * (0.08 + ph * 0.78);
                    const ea = Math.round(145 * Math.sin(ph * Math.PI));
                    glowDraw.drawDot(Vec2(ex, ey), (1.4 + (ei % 3) * 0.6) * fxScale, Color(246, 142, 66, ea));
                }
            }

            // 2. 右侧城门洞与门底刺骨青白冷月雾光（提前劈开“城内烈火”与“门外寒夜”）
            const coldReveal = p.phase === "gate-send" ? 1.0 : smoothstep(1600, 2500, p.gateTick);
            if (coldReveal > 0.02) {
                fillRadialGlow(
                    glowDraw,
                    w * 0.90,
                    h * 0.36,
                    w * 0.34,
                    h * 0.56,
                    Color(142, 188, 226, Math.round(66 * coldReveal)),
                    Color(42, 74, 114, 0),
                    16,
                );
            }

            // 3. 持续失血暗朱墨烟四周渐晕 + 极轻灰烟色罩
            const vig = Math.round(92 * breath * sendBoost);
            this.lastVignette = clamp01(vig / 160);
            this.lastWashAlpha = 0.07;
            overlayDraw.drawRect(Rect(0, 0, w, h), Color(20, 14, 18, 18));
            this.drawVignette(overlayDraw, w, h, 34, 12, 16, vig, 0.17, 0.16);
            return;
        }

        if (!use3D) {
            return;
        }

        // ── B. 3D 全程五房氛围滤镜、动态渐晕与天气光线补齐 ──
        let washR = 14;
        let washG = 22;
        let washB = 36;
        let washA = 0;
        let vigR = 7;
        let vigG = 11;
        let vigB = 20;
        let vigA = 95;
        let vigSpanX = 0.18;
        let vigSpanY = 0.16;
        let rainAlpha = 0;

        if (key === "gate" || key === "city_night") {
            const m = clamp01(cue?.gate.effectiveMorph ?? 0);
            const silent = cue?.gate.behindGateSilent === true;
            const imp = clamp01(cue?.gate.behindGateImpulse ?? 0);
            const reunion = clamp01(cue?.gate.reunionPixelReturn ?? 0);

            washR = 14;
            washG = 22;
            washB = 38;
            washA = Math.round(lerp(10, silent ? 34 : 24, m) * (1 - reunion));
            vigA = Math.round(lerp(82, silent ? 148 : 126, m) * (1 - reunion * 0.6));
            rainAlpha = smoothstep(0.45, 0.98, m) * 0.52 * (1 - reunion);

            // 门后撞击/火铳脉冲：左侧门边泛起一瞬暗红闷闪，随后跌回死寂寒青
            if (imp > 0.04 && reunion < 0.1) {
                fillRadialGlow(
                    glowDraw,
                    w * 0.16,
                    h * 0.48,
                    w * 0.36,
                    h * 0.54,
                    Color(218, 86, 44, Math.round(92 * imp)),
                    Color(124, 34, 24, 0),
                    14,
                );
            }
        } else if (key === "xiaoman_journey") {
            const px = p.player.x;
            if (px >= XIAOMAN_WORLD.towerApproachX || p.phase.indexOf("tower-") === 0) {
                const indoors = p.towerDoorOpen || p.phase === "tower-desk" || p.phase === "tower-given" || p.phase === "tower-end";
                const warmT = indoors
                    ? ((p.phase === "tower-given" || p.phase === "tower-end") ? 1.0 : smoothstep(XIAOMAN_WORLD.towerOffset + 455, XIAOMAN_WORLD.towerOffset + 560, px))
                    : 0;
                washR = Math.round(lerp(16, 196, warmT));
                washG = Math.round(lerp(24, 144, warmT));
                washB = Math.round(lerp(38, 76, warmT));
                washA = Math.round(lerp(18, 16, warmT));
                vigR = Math.round(lerp(8, 22, warmT));
                vigG = Math.round(lerp(12, 14, warmT));
                vigB = Math.round(lerp(22, 10, warmT));
                vigA = Math.round(lerp(116, 86, warmT));
                if (warmT > 0.1) {
                    const flick = 0.93 + 0.07 * Math.sin(this.time * 3.2);
                    fillRadialGlow(glowDraw, w * 0.68, h * 0.56, w * 0.48, h * 0.46, Color(248, 196, 114, Math.round(36 * warmT * flick)), Color(218, 142, 64, 0), 16);
                }
            } else if (px >= XIAOMAN_WORLD.culvertX1) {
                const creekDawn = smoothstep(XIAOMAN_WORLD.forestOffset + 1140, XIAOMAN_WORLD.forestOffset + 1450, px);
                washR = Math.round(lerp(10, 42, creekDawn));
                washG = Math.round(lerp(24, 34, creekDawn));
                washB = Math.round(lerp(28, 48, creekDawn));
                washA = Math.round(lerp(26, 14, creekDawn));
                vigR = Math.round(lerp(7, 14, creekDawn));
                vigG = Math.round(lerp(14, 15, creekDawn));
                vigB = Math.round(lerp(18, 22, creekDawn));
                vigA = Math.round(lerp(140, 102, creekDawn));
                const shaftVis = (1 - creekDawn * 0.85) * smoothstep(2920, 3160, px);
                if (shaftVis > 0.04) {
                    const sway = Math.sin(this.time * 0.45) * 18 * fxScale;
                    const aTop = Math.round(24 * shaftVis);
                    const cTop = Color(148, 192, 214, aTop);
                    const cBot = Color(120, 168, 194, 0);
                    fillGradQuad(glowDraw, w * 0.24 + sway, h, cTop, w * 0.34 + sway, h, cTop, w * 0.20 + sway, h * 0.12, cBot, w * 0.06 + sway, h * 0.12, cBot);
                    fillGradQuad(glowDraw, w * 0.66 - sway * 0.7, h, cTop, w * 0.75 - sway * 0.7, h, cTop, w * 0.60 - sway * 0.7, h * 0.14, cBot, w * 0.47 - sway * 0.7, h * 0.14, cBot);
                }
                if (creekDawn > 0.04) {
                    fillRadialGlow(glowDraw, w * 0.76, h * 0.72, w * 0.48, h * 0.34, Color(238, 198, 146, Math.round(54 * creekDawn)), Color(148, 162, 198, 0), 16);
                }
            } else if (px >= XIAOMAN_WORLD.outsideEndX) {
                const underTable = p.player.crouch && px >= XIAOMAN_WORLD.villageTableX0 - 18 && px <= XIAOMAN_WORLD.villageTableX1 + 16;
                const scavDist = Math.abs(p.scavX - px);
                const scavNear = p.room.scavenger !== undefined
                    ? clamp01(1 - scavDist / 260) * ((p.scavState === "chase" || p.scavState === "turn") ? 1.0 : 0.65)
                    : 0;
                const pulse = underTable && scavNear > 0.1
                    ? (0.5 + 0.5 * Math.sin(this.time * (5.2 + scavNear * 3.8))) * scavNear
                    : 0;
                washR = 10; washG = 18; washB = 30;
                washA = Math.round(30 + (underTable ? 12 : 0));
                vigR = Math.round(6 + pulse * 20); vigG = 10; vigB = Math.round(18 - pulse * 4);
                vigA = Math.round(142 + (underTable ? 34 : 0) + pulse * 26);
                vigSpanX = 0.20 + (underTable ? 0.06 : 0) + pulse * 0.03;
                vigSpanY = 0.18 + (underTable ? 0.06 : 0) + pulse * 0.025;
            } else {
                const memW = Math.sin(clamp01(cue?.outside.clothMemoryT ?? 0) * Math.PI);
                const rainFade = 1 - smoothstep(1480, 1720, px);
                washR = Math.round(lerp(14, 168, memW));
                washG = Math.round(lerp(24, 118, memW));
                washB = Math.round(lerp(42, 62, memW));
                washA = Math.round(lerp(28, 32, memW));
                vigR = Math.round(lerp(8, 28, memW));
                vigG = Math.round(lerp(13, 20, memW));
                vigB = Math.round(lerp(24, 14, memW));
                vigA = Math.round(lerp(134, 96, memW));
                rainAlpha = (1 - memW * 0.72) * 0.85 * rainFade;
                if (memW > 0.04) {
                    fillRadialGlow(glowDraw, w * 0.5, h * 0.52, w * 0.55, h * 0.52, Color(246, 194, 118, Math.round(52 * memW)), Color(212, 144, 68, 0), 16);
                }
            }
        } else if (key === "outside") {
            const memW = Math.sin(clamp01(cue?.outside.clothMemoryT ?? 0) * Math.PI);
            washR = Math.round(lerp(14, 168, memW));
            washG = Math.round(lerp(24, 118, memW));
            washB = Math.round(lerp(42, 62, memW));
            washA = Math.round(lerp(28, 32, memW));
            vigR = Math.round(lerp(8, 28, memW));
            vigG = Math.round(lerp(13, 20, memW));
            vigB = Math.round(lerp(24, 14, memW));
            vigA = Math.round(lerp(134, 96, memW));
            rainAlpha = (1 - memW * 0.72) * 0.85;

            if (memW > 0.04) {
                // 红布回忆瞬间：画面边缘泛起一层温润琥珀宣纸柔晕
                fillRadialGlow(
                    glowDraw,
                    w * 0.5,
                    h * 0.52,
                    w * 0.55,
                    h * 0.52,
                    Color(246, 194, 118, Math.round(52 * memW)),
                    Color(212, 144, 68, 0),
                    16,
                );
            }
        } else if (key === "village") {
            const underTable = p.player.crouch && p.player.x >= p.ox + 286 && p.player.x <= p.ox + 432;
            const scavDist = Math.abs(p.scavX - p.player.x);
            const scavNear = p.room.scavenger !== undefined
                ? clamp01(1 - scavDist / 260) * ((p.scavState === "chase" || p.scavState === "turn") ? 1.0 : 0.65)
                : 0;
            const pulse = underTable && scavNear > 0.1
                ? (0.5 + 0.5 * Math.sin(this.time * (5.2 + scavNear * 3.8))) * scavNear
                : 0;

            washR = 10;
            washG = 18;
            washB = 30;
            washA = Math.round(30 + (underTable ? 12 : 0));
            vigR = Math.round(6 + pulse * 20);
            vigG = 10;
            vigB = Math.round(18 - pulse * 4);
            vigA = Math.round(142 + (underTable ? 34 : 0) + pulse * 26);
            vigSpanX = 0.20 + (underTable ? 0.06 : 0) + pulse * 0.03;
            vigSpanY = 0.18 + (underTable ? 0.06 : 0) + pulse * 0.025;
        } else if (key === "forest") {
            const creekDawn = smoothstep(p.ox + 1140, p.ox + 1450, p.player.x);
            washR = Math.round(lerp(10, 42, creekDawn));
            washG = Math.round(lerp(24, 34, creekDawn));
            washB = Math.round(lerp(28, 48, creekDawn));
            washA = Math.round(lerp(26, 14, creekDawn));
            vigR = Math.round(lerp(7, 14, creekDawn));
            vigG = Math.round(lerp(14, 15, creekDawn));
            vigB = Math.round(lerp(18, 22, creekDawn));
            vigA = Math.round(lerp(140, 102, creekDawn));

            // 前半段密林斜向冷月丁达尔光束
            const shaftVis = 1 - creekDawn * 0.85;
            if (shaftVis > 0.04) {
                const sway = Math.sin(this.time * 0.45) * 18 * fxScale;
                const aTop = Math.round(24 * shaftVis);
                const cTop = Color(148, 192, 214, aTop);
                const cBot = Color(120, 168, 194, 0);
                fillGradQuad(glowDraw,
                    w * 0.24 + sway, h, cTop,
                    w * 0.34 + sway, h, cTop,
                    w * 0.20 + sway, h * 0.12, cBot,
                    w * 0.06 + sway, h * 0.12, cBot);
                fillGradQuad(glowDraw,
                    w * 0.66 - sway * 0.7, h, cTop,
                    w * 0.75 - sway * 0.7, h, cTop,
                    w * 0.60 - sway * 0.7, h * 0.14, cBot,
                    w * 0.47 - sway * 0.7, h * 0.14, cBot);
            }

            // 溪湾水灯至林缘：天际线渐亮拂晓银金微曦
            if (creekDawn > 0.04) {
                fillRadialGlow(
                    glowDraw,
                    w * 0.76,
                    h * 0.72,
                    w * 0.48,
                    h * 0.34,
                    Color(238, 198, 146, Math.round(54 * creekDawn)),
                    Color(148, 162, 198, 0),
                    16,
                );
            }
        } else if (key === "tower") {
            const indoors = p.towerDoorOpen || p.phase === "tower-desk" || p.phase === "tower-given" || p.phase === "tower-end";
            const warmT = indoors
                ? ((p.phase === "tower-given" || p.phase === "tower-end") ? 1.0 : smoothstep(p.ox + 455, p.ox + 560, p.player.x))
                : 0;
            washR = Math.round(lerp(16, 196, warmT));
            washG = Math.round(lerp(24, 144, warmT));
            washB = Math.round(lerp(38, 76, warmT));
            washA = Math.round(lerp(18, 16, warmT));
            vigR = Math.round(lerp(8, 22, warmT));
            vigG = Math.round(lerp(12, 14, warmT));
            vigB = Math.round(lerp(22, 10, warmT));
            vigA = Math.round(lerp(116, 86, warmT));

            if (warmT > 0.1) {
                const flick = 0.93 + 0.07 * Math.sin(this.time * 3.2);
                fillRadialGlow(
                    glowDraw,
                    w * 0.68,
                    h * 0.56,
                    w * 0.48,
                    h * 0.46,
                    Color(248, 196, 114, Math.round(36 * warmT * flick)),
                    Color(218, 142, 64, 0),
                    16,
                );
            }
        }

        // 1. 全屏低 alpha 情绪色罩
        if (washA > 1) {
            overlayDraw.drawRect(Rect(0, 0, w, h), Color(washR, washG, washB, washA));
        }

        // 2. 3D 屏幕斜向冷雨细丝（城外 & 城门后半段）
        if (rainAlpha > 0.04) {
            let ri = 0;
            for (ri = 0; ri < this.rainPool.length; ri++) {
                const drop = this.rainPool[ri];
                const rx = drop.fx * w;
                const ry = drop.fy * h;
                const rLen = drop.len * fxScale;
                const ra = Math.round(68 * drop.alpha * rainAlpha);
                glowDraw.drawSegment(
                    Vec2(rx, ry),
                    Vec2(rx + rLen * 0.22, ry + rLen),
                    0.85 * fxScale,
                    Color(168, 194, 222, ra),
                );
            }
        }

        // 3. 四边柔和电影渐晕
        if (vigA > 2) {
            this.drawVignette(overlayDraw, w, h, vigR, vigG, vigB, vigA, vigSpanX, vigSpanY);
        }

        this.lastVignette = clamp01(vigA / 200);
        this.lastWashAlpha = clamp01(washA / 255);
        this.lastRainIntensity = clamp01(rainAlpha);
    }

    private drawVignette(
        draw: DrawNode.Type,
        w: number,
        h: number,
        r: number,
        g: number,
        b: number,
        alpha: number,
        spanXFrac: number,
        spanYFrac: number,
    ): void {
        const edgeX = w * spanXFrac;
        const edgeY = h * spanYFrac;
        const cEdge = Color(r, g, b, Math.min(220, alpha));
        const cZero = Color(r, g, b, 0);
        fillHGradRect(draw, 0, 0, edgeX, h, cEdge, cZero);
        fillHGradRect(draw, w - edgeX, 0, edgeX, h, cZero, cEdge);
        fillVGradRect(draw, 0, 0, w, edgeY, cEdge, cZero);
        fillVGradRect(draw, 0, h - edgeY, w, edgeY, cZero, cEdge);
    }

    getDebugState(): AtmosphereGradeDebug {
        return {
            saturation: this.currentSat,
            targetSaturation: this.targetSat,
            postEffectActive: this.postEffectMounted,
            shaderSupported: this.shaderSupported,
            postEffectMode: this.postFxMode,
            vignetteStrength: this.lastVignette,
            washAlpha: this.lastWashAlpha,
            rainIntensity: this.lastRainIntensity,
            modeTag: this.modeTag,
        };
    }
}
