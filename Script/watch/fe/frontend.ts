/**
 * 《守望》像素贴图前端总控器（Phase 0 · 底座与插件扩展架构）。
 *
 * 职责边界：
 * - 统一管理 Dora SSR 渲染节点分层（远景 / 远景发光 / 外部 Sprite 槽位 / 前景 / 前景发光 / UI / UI 发光 / 文本池）；
 * - 集成双模式契约（contract）、分轨防重播音频（audio）与零冲突渲染插件体系（plugins）；
 * - 实现双时钟分离（worldDt = safeDt * view.timeScale，uiDt = safeDt；暂停全部归零冻结）；
 * - 后端零侵入：只读消费 Play 实例并注入高清 CameraDirector.screenToWorld，
 *   惰性向 package.loaded["watch.fe"] 挂载 contract/audio/registerPlugin 调试钩子（零改动 app.ts）。
 */

import { BlendFunc, BlendOp, Color, DrawNode, Node, Rect, TextAlign, Vec2 } from "Dora";
import { Play } from "Script/watch/play";
import { Input } from "Script/watch/input";
import { inputModeLabelOf, saveControlSettings } from "Script/watch/controls_config";
import { SafeInsets, StageViewport, computeStageViewport } from "Script/watch/platform";
import { FrameEvents, PlayAdapter } from "Script/watch/fe/adapter";
import { AssetSlotHost } from "Script/watch/fe/assets";
import { AudioDirector } from "Script/watch/fe/audio";
import { SoundscapeDirector } from "Script/watch/fe/bgm";
import { CameraDirector } from "Script/watch/fe/camera";
import { DualRouteContract } from "Script/watch/fe/contract";
import { DepthOcclusion } from "Script/watch/fe/occlusion";
import { FePluginContext, FeRenderPlugin, PartyPose } from "Script/watch/fe/plugins";
import { StageRenderer } from "Script/watch/fe/renderer/stage";
import { WorldFacadeRenderer } from "Script/watch/fe/renderer/world_facade";
import { PropsRenderer } from "Script/watch/fe/renderer/props";
import { ActorsRenderer } from "Script/watch/fe/renderer/actors";
import { DioramaLayerHost } from "Script/watch/fe/renderer/diorama_grid";
import { SceneFxSystem } from "Script/watch/fe/renderer/scene_fx";
import { AtmosphereGradeSystem } from "Script/watch/fe/renderer/atmosphere_grade";
import { VfxSystem } from "Script/watch/fe/renderer/vfx";
import { EscortWorldRenderer } from "Script/watch/fe/scenes/escort_world";
import { ensureSecondHalfAssetsRegistered } from "Script/watch/fe/scenes/second_half_assets";
import { ensureDarkPixelAssetsRegistered } from "Script/watch/fe/scenes/dark_pixel_assets";
import { TextPool } from "Script/watch/fe/ui/textpool";
import { HudRenderer } from "Script/watch/fe/ui/hud";
import { NarrativeRenderer } from "Script/watch/fe/ui/narrative";
import { resolveObjectiveGuide } from "Script/watch/fe/objective_guide";
import { WaypointOverlay } from "Script/watch/fe/ui/waypoint_overlay";
import { JitTipCardRenderer, computeJitTipCloseRect } from "Script/watch/fe/ui/tutorial_book";
import { MenuAction, MenuRenderer, ScreenKind, UiSoundKind } from "Script/watch/fe/ui/menus";
import { PALETTE, drawFiligreeCorners, drawHairline, drawSilkVeil, fillRadialGlow, themeOf, toColor, visualTextWidth } from "Script/watch/fe/theme";
import { MingArtAuditPlugin } from "Script/watch/fe/renderer/ming_audit";
import { GateTransitionPlugin } from "Script/watch/fe/scenes/gate_transition";
import { Xiaoman3DScene } from "Script/watch/fe/scenes/xiaoman3d";
import { CinematicCamContext } from "Script/watch/fe/scenes/xiaoman3d_camera";
import { LowpolyWorldPlugin } from "Script/watch/fe/scenes/lowpoly_world";
import { AfterimageArtifactPlugin } from "Script/watch/fe/renderer/afterimage_artifact";
import { CarryPosePlugin } from "Script/watch/fe/renderer/carry_pose";
import { PrologueIntroPlugin } from "Script/watch/fe/cutscenes/prologue_intro";
import { CuffShotsPlugin } from "Script/watch/fe/cutscenes/cuff_shots";
import { TowerEndingsPlugin } from "Script/watch/fe/cutscenes/tower_endings";
import { WellMuseumPlugin } from "Script/watch/fe/scenes/well_museum";
import { ReloadWheelPlugin } from "Script/watch/fe/ui/reload_wheel";
import { CraftBenchPlugin } from "Script/watch/fe/ui/craft_bench";
import { computeEscortDeathButtons, RoguelikeUiPlugin } from "Script/watch/fe/ui/roguelike_ui";

/** 竖屏信息带内容设计高度上限（状态行 72 + 目标卡 40 + 对白面板 88 + 行距）；触控层胶囊定位依赖同一数值。 */
const PORTRAIT_BAND_DESIGN_H = 286;

export class WatchFrontend {
    private occlusion = new DepthOcclusion();
    private worldFacade = new WorldFacadeRenderer();
    private layerRoot: Node.Type;
    private stageMatte: DrawNode.Type;
    private bgDraw: DrawNode.Type;
    private escortTowerDraw: DrawNode.Type;
    private bgGlow: DrawNode.Type;
    private backdropArt: AssetSlotHost;
    private groundDraw: DrawNode.Type;
    private groundArt: AssetSlotHost;
    private dioramaBg: DioramaLayerHost;
    private dioramaWorld: DioramaLayerHost;
    private dioramaFg: DioramaLayerHost;
    private worldArt: AssetSlotHost;
    private uiArt: AssetSlotHost;
    private fgDraw: DrawNode.Type;
    private worldOverlayDraw: DrawNode.Type;
    private fgGlow: DrawNode.Type;
    private uiLayer: Node.Type;
    private uiDraw: DrawNode.Type;
    private uiInkDraw: DrawNode.Type;
    private uiGlow: DrawNode.Type;
    private uiMask: DrawNode.Type;
    private texts: TextPool;

    readonly cam = new CameraDirector();
    readonly adapter = new PlayAdapter();
    readonly contract = new DualRouteContract((p: Play) => this.canPickStoryTalent(p));
    readonly audio = new AudioDirector();
    readonly soundscape = new SoundscapeDirector();
    readonly stage = new StageRenderer();
    readonly escortWorld = new EscortWorldRenderer();
    readonly props = new PropsRenderer();
    readonly actors = new ActorsRenderer();
    readonly sceneFx = new SceneFxSystem();
    readonly atmosphereGrade = new AtmosphereGradeSystem();
    readonly vfx = new VfxSystem();
    readonly hud = new HudRenderer();
    readonly narrative = new NarrativeRenderer();
    readonly waypoints = new WaypointOverlay();
    readonly jitTip = new JitTipCardRenderer();
    readonly menus = new MenuRenderer();
    readonly roguelikeUi: RoguelikeUiPlugin;

    private plugins: FeRenderPlugin[] = [];
    readonly xiaoman3d: Xiaoman3DScene;

    screen: ScreenKind = "title";
    private time = 0;
    private boundPlay: Play | undefined;
    private stageVp: StageViewport = computeStageViewport(1280, 720);
    /** 当前 UI 是否处于竖屏全屏画布（菜单/暂停），用于 toast 与指针安全区换算 */
    private fullscreenUi = false;
    /** 竖屏信息带独立层（舞台与操控台之间，承载体力/徽章/目标/对白） */
    private bandRoot: Node.Type;
    private bandDraw: DrawNode.Type;
    private bandInk: DrawNode.Type;
    private bandGlow: DrawNode.Type;
    private bandArt: AssetSlotHost;
    private bandTexts: TextPool;
    /** 当前 UI 安全区内缩（物理 View 像素，全屏分支换算到全屏设计画布） */
    private uiSafe: SafeInsets = { left: 0, right: 0, top: 0, bottom: 0 };
    /** layerRoot/matte 当前是否处于舞台位（false 表示正被全屏菜单临时接管） */
    private stageTransformActive = true;
    private toastText = "";
    private toastTimer = 0;
    /** 存档只读/写盘失败时的常驻警告（空串=正常）。 */
    private saveWarningText = "";
    private tutorialDoneSel = 0;
    /** 3D 城外红布回忆的 1.85 秒温润琥珀滤镜与偏镜延展计时（不改动 lowpoly_world 原 0.54s 契约） */
    private outsideMemory3dTimer = -1;
    private outsideMemory3dDone = false;

    constructor(parent: Node.Type) {
        this.layerRoot = Node();
        this.layerRoot.order = 5;
        this.layerRoot.addTo(parent);
        this.stageMatte = DrawNode();
        this.stageMatte.order = 50;
        this.stageMatte.addTo(parent);
        ensureSecondHalfAssetsRegistered();
        ensureDarkPixelAssetsRegistered();
        this.xiaoman3d = new Xiaoman3DScene(this.layerRoot);
        this.layerRoot.onCleanup(() => {
            this.atmosphereGrade.clearPostEffect();
        });

        this.audio.attachHost(this.layerRoot);
        this.audio.prewarmUiAudio();
        this.menus.onUiSound = (kind: UiSoundKind) => {
            this.playMenuUiSound(kind);
        };
        this.menus.onAudioSettingsChanged = (inp: Input) => {
            this.audio.applyUserVolumes(inp.settings);
            if (inp.settings.muted && !this.audio.isAllMuted()) {
                inp.settings.muted = false;
                saveControlSettings(inp.settings);
            }
        };
        this.menus.onAssistSettingsChanged = (inp: Input) => {
            this.contract.setAssistHintsEnabled(inp.settings.assistHints);
        };
        this.menus.onControlSettingsChanged = (inp: Input, rowId: string) => {
            if (rowId === "modeLock") {
                if (inp.isModeLocked()) {
                    this.showToast("已锁定" + inputModeLabelOf(inp.inputMode) + "模式 · 不再自动切换", 2.2);
                } else {
                    this.showToast("已解除锁定 · 恢复自动切换操作模式", 2.0);
                }
            } else if (rowId === "modeSelect") {
                this.showToast("已锁定" + inputModeLabelOf(inp.inputMode) + "模式 · 随时可在设置中解锁", 2.4);
            }
        };

        const additive = BlendFunc(BlendOp.SrcAlpha, BlendOp.One);

        this.bgDraw = DrawNode();
        this.bgDraw.order = 10;
        this.bgDraw.addTo(this.layerRoot);

        // 首房城外整幅底图在 12 层，北塔剪影须位于底图与 15 层灯光之间。
        this.escortTowerDraw = DrawNode();
        this.escortTowerDraw.order = 13;
        this.escortTowerDraw.addTo(this.layerRoot);

        this.bgGlow = DrawNode();
        this.bgGlow.order = 15;
        this.bgGlow.blendFunc = additive;
        this.bgGlow.addTo(this.layerRoot);

        this.backdropArt = new AssetSlotHost(this.layerRoot, 12);
        this.dioramaBg = new DioramaLayerHost(this.layerRoot, 14);
        // 独立地表层（order 20/22），严格位于 worldArt(32) 与角色接触影之下，根治脚底阴影被路面贴图吞没。
        this.groundDraw = DrawNode();
        this.groundDraw.order = 20;
        this.groundDraw.addTo(this.layerRoot);
        this.groundArt = new AssetSlotHost(this.layerRoot, 22);
        this.dioramaWorld = new DioramaLayerHost(this.layerRoot, 28);
        this.worldArt = new AssetSlotHost(this.layerRoot, 32);
        this.worldOverlayDraw = DrawNode();
        this.worldOverlayDraw.order = 33;
        this.worldOverlayDraw.addTo(this.layerRoot);
        this.dioramaFg = new DioramaLayerHost(this.layerRoot, 34);

        this.fgDraw = DrawNode();
        this.fgDraw.order = 30;
        this.fgDraw.addTo(this.layerRoot);

        this.fgGlow = DrawNode();
        this.fgGlow.order = 35;
        this.fgGlow.blendFunc = additive;
        this.fgGlow.addTo(this.layerRoot);

        // 竖屏全屏 UI 通道：uiLayer 独立挂在 parent（order 52），恒在 stageMatte(50) 之上、触控 overlay(60) 之下，
        // 因此全屏菜单/暂停不会被舞台遮幅或操控台底墨盖住；横屏仍按 stage 位置 + 舞台缩放还原。
        this.uiLayer = Node();
        this.uiLayer.order = 52;
        this.uiLayer.addTo(parent);

        this.uiDraw = DrawNode();
        this.uiDraw.order = 0;
        this.uiDraw.addTo(this.uiLayer);

        this.uiArt = new AssetSlotHost(this.uiLayer, 2);

        this.uiInkDraw = DrawNode();
        this.uiInkDraw.order = 4;
        this.uiInkDraw.addTo(this.uiLayer);

        this.uiGlow = DrawNode();
        this.uiGlow.order = 6;
        this.uiGlow.blendFunc = additive;
        this.uiGlow.addTo(this.uiLayer);

        this.uiMask = DrawNode();
        this.uiMask.order = 8;
        this.uiMask.addTo(this.uiLayer);

        this.texts = new TextPool(this.uiLayer, 10);

        // 竖屏信息带：独立全屏设计画布层（order 51，介于舞台遮幅 50 与全屏 UI 52 之间）。
        this.bandRoot = Node();
        this.bandRoot.order = 51;
        this.bandRoot.visible = false;
        this.bandRoot.addTo(parent);
        this.bandDraw = DrawNode();
        this.bandDraw.order = 0;
        this.bandDraw.addTo(this.bandRoot);
        this.bandArt = new AssetSlotHost(this.bandRoot, 2);
        this.bandInk = DrawNode();
        this.bandInk.order = 4;
        this.bandInk.addTo(this.bandRoot);
        this.bandGlow = DrawNode();
        this.bandGlow.order = 6;
        this.bandGlow.blendFunc = additive;
        this.bandGlow.addTo(this.bandRoot);
        this.bandTexts = new TextPool(this.bandRoot, 10, { xs: 24, sm: 10, md: 8, lg: 2, seal: 4, sealLg: 2 });

        // 内建肉鸽表现模块（《行军筹签记》）：须在首次 registerPlugin() 触发 syncRuntimeHooks() 前初始化，
        // 实现 FeRenderPlugin 契约并与 11 枚 M2 分层插件零冲突协同（getPlugins() 严格保持 11 枚）。
        this.roguelikeUi = new RoguelikeUiPlugin(
            this.contract,
            () => this.hud.talentSelected,
            (idx: number) => {
                this.hud.talentSelected = idx;
            },
        );
        this.hud.roguelikeUiHandled = true;
        this.hud.talentRectProvider = (w: number, h: number, count: number, touchMode: boolean, safeTop: number) =>
            this.roguelikeUi.getTalentCardRects(w, h, count, touchMode, safeTop);

        // 合流点 M2：按渲染分层与依赖优先级统一注册 Wave 1 + Wave 2 全部 11 枚前端插件
        // 1. MingArtAuditPlugin（非八房明朝底图拦截 + 材质/灰度/红布校验；lowpoly/museum 态自动礼让）
        // 2. GateTransitionPlugin（风台 24s 转景舞台与遮幅，必须先于 CuffShotsPlugin）
        // 3. LowpolyWorldPlugin（Wave 2 fe-04 小满单人线四房低模舞台与前景，礼让 TowerEndingsPlugin）
        // 4. AfterimageArtifactPlugin（Wave 2 fe-06 时间穿梭器冷白/微金轨迹残影，位于背负叠层之下）
        // 5. CarryPosePlugin（牵手 / 蹲背攀爬 / 背负 / 工台放下叠层）
        // 6. PrologueIntroPlugin（共同序章 P01-P02 过场与 P04 墙根枪火）
        // 7. CuffShotsPlugin（同一道补线袖口 P03 / P05 / G05，叠加在风台遮幅之上）
        // 8. TowerEndingsPlugin（Wave 2 fe-05 北塔双结局同机位配对演出 F03 / M03）
        // 9. WellMuseumPlugin（Wave 2 fe-06 双通关后院深井与现代抗日主题博物馆 E01-E02）
        // 10. ReloadWheelPlugin（3×3 慢时连线换弹全速 UI 与水墨效果反馈）
        // 11. CraftBenchPlugin（第三段安全工台与首次试握动画）
        this.registerPlugin(new MingArtAuditPlugin());
        this.registerPlugin(new GateTransitionPlugin());
        this.registerPlugin(new LowpolyWorldPlugin());
        this.registerPlugin(new AfterimageArtifactPlugin());
        this.registerPlugin(new CarryPosePlugin());
        this.registerPlugin(new PrologueIntroPlugin());
        this.registerPlugin(new CuffShotsPlugin());
        this.registerPlugin(new TowerEndingsPlugin());
        this.registerPlugin(new WellMuseumPlugin(this.contract));
        this.registerPlugin(new ReloadWheelPlugin(this.contract));
        this.registerPlugin(new CraftBenchPlugin(this.contract));
    }

    /** 注册前端渲染插件（按 id 幂等覆盖并保持既有优先级槽位），供 Wave 1 / Wave 2 并行模块零冲突挂载 */
    registerPlugin(plugin: FeRenderPlugin): void {
        let i = 0;
        for (i = 0; i < this.plugins.length; i++) {
            if (this.plugins[i].id === plugin.id) {
                this.plugins[i] = plugin;
                this.syncRuntimeHooks();
                if (this.boundPlay !== undefined && plugin.onBindPlay !== undefined) {
                    plugin.onBindPlay(this.boundPlay, this.contract.peekSnapshot(this.boundPlay));
                }
                return;
            }
        }
        this.plugins.push(plugin);
        this.syncRuntimeHooks();
        if (this.boundPlay !== undefined && plugin.onBindPlay !== undefined) {
            plugin.onBindPlay(this.boundPlay, this.contract.peekSnapshot(this.boundPlay));
        }
    }

    /** 卸载指定 id 的渲染插件 */
    unregisterPlugin(id: string): void {
        let w = 0;
        let i = 0;
        for (i = 0; i < this.plugins.length; i++) {
            if (this.plugins[i].id !== id) {
                this.plugins[w] = this.plugins[i];
                w += 1;
            }
        }
        this.plugins.length = w;
        this.syncRuntimeHooks();
    }

    /** 按插件 id 查询当前已挂载实例 */
    getPlugin(id: string): FeRenderPlugin | undefined {
        if (this.roguelikeUi !== undefined && id === this.roguelikeUi.id) {
            return this.roguelikeUi;
        }
        let i = 0;
        for (i = 0; i < this.plugins.length; i++) {
            if (this.plugins[i].id === id) {
                return this.plugins[i];
            }
        }
        return undefined;
    }

    getPlugins(): readonly FeRenderPlugin[] {
        return this.plugins;
    }

    /** 返回 3×3 换弹盘当前逻辑中心与格距（供竖屏下屏大九宫格映射坐标）。 */
    getReloadWheelLayout(): { panelCenterX: number; panelCenterY: number; cellStep: number } | undefined {
        const pl = this.getPlugin("fe-02-reload-wheel") as { getState?: () => { panelCenterX: number; panelCenterY: number; cellStep: number } } | undefined;
        if (pl === undefined || pl.getState === undefined) {
            return undefined;
        }
        const st = pl.getState();
        return { panelCenterX: st.panelCenterX, panelCenterY: st.panelCenterY, cellStep: st.cellStep };
    }

    getCraftBenchSelectedIndex(): number {
        const pl = this.getPlugin("fe-02-craft-bench") as { getSelectedIndex?: () => number } | undefined;
        return pl !== undefined && pl.getSelectedIndex !== undefined ? pl.getSelectedIndex() : 0;
    }

    selectCraftBenchCardFromTouch(p: Play, idx: number): boolean {
        const pl = this.getPlugin("fe-02-craft-bench") as { selectCardFromTouch?: (play: Play, i: number) => boolean } | undefined;
        return pl !== undefined && pl.selectCardFromTouch !== undefined ? pl.selectCardFromTouch(p, idx) : false;
    }

    confirmCraftBenchFromTouch(p: Play): boolean {
        const pl = this.getPlugin("fe-02-craft-bench") as { confirmSelectedFromTouch?: (play: Play) => boolean } | undefined;
        return pl !== undefined && pl.confirmSelectedFromTouch !== undefined ? pl.confirmSelectedFromTouch(p) : false;
    }

    /**
     * 零侵入同步调试钩子：
     * app.ts 在构造 WatchFrontend 之后才初始化 package.loaded["watch.fe"]，
     * 此处惰性向已有表补挂 contract / audio / registerPlugin 与 M1 全部插件实例，避免修改 app.ts。
     */
    private syncRuntimeHooks(): void {
        const g = globalThis as unknown as { package?: { loaded?: Record<string, unknown> } };
        const loaded = g.package !== undefined ? g.package.loaded : undefined;
        if (loaded === undefined) {
            return;
        }
        const rawFe = loaded["watch.fe"];
        if (rawFe !== undefined && typeof rawFe === "object") {
            const watchFe = rawFe as Record<string, unknown>;
            if (watchFe["contract"] !== this.contract) {
                watchFe["contract"] = this.contract;
                watchFe["audio"] = this.audio;
                watchFe["soundscape"] = this.soundscape;
                watchFe["registerPlugin"] = (plugin: FeRenderPlugin) => this.registerPlugin(plugin);
                watchFe["unregisterPlugin"] = (id: string) => this.unregisterPlugin(id);
                watchFe["getPlugin"] = (id: string) => this.getPlugin(id);
            }
            watchFe["mingAudit"] = this.getPlugin("fe03-ming-audit");
            watchFe["gateTransition"] = this.getPlugin("fe-01-gate-transition");
            watchFe["lowpolyWorld"] = this.getPlugin("fe-04-child-lowpoly");
            watchFe["afterimageArtifact"] = this.getPlugin("fe-06-afterimage-artifact");
            watchFe["carryPose"] = this.getPlugin("fe-02-carry-pose");
            watchFe["prologue"] = this.getPlugin("fe03-prologue-intro");
            watchFe["cuffShots"] = this.getPlugin("fe-01-cuff-shots");
            watchFe["towerEndings"] = this.getPlugin("fe-05-tower-endings");
            watchFe["wellMuseum"] = this.getPlugin("fe-06-well-museum");
            watchFe["reloadWheel"] = this.getPlugin("fe-02-reload-wheel");
            watchFe["craftBench"] = this.getPlugin("fe-02-craft-bench");
            watchFe["roguelikeUi"] = this.roguelikeUi;
        }
    }

    /** 切到舞台 UI 变换（横屏与竖屏局内常规态；与旧版像素级等价）。 */
    private applyStageUi(): void {
        const vp = this.stageVp;
        const scale = Math.max(0.25, Math.min(vp.stageW / 1280, vp.stageH / 720));
        this.uiLayer.position = Vec2(vp.stageX, vp.stageY);
        this.uiLayer.scaleX = scale;
        this.uiLayer.scaleY = scale;
        this.fullscreenUi = false;
        this.uiSafe = vp.safeUi;
    }

    /** 切到竖屏全屏 UI 变换（设计画布 = uiFullW × uiFullH）。 */
    private applyFullscreenUi(): void {
        const vp = this.stageVp;
        const scale = Math.max(0.25, vp.uiFullScale);
        this.uiLayer.position = Vec2(0, 0);
        this.uiLayer.scaleX = scale;
        this.uiLayer.scaleY = scale;
        this.fullscreenUi = true;
        this.uiSafe = this.fullscreenSafeInsets();
    }

    /** 竖屏全屏画布内的安全区内缩（设计单位）。 */
    private fullscreenSafeInsets(): SafeInsets {
        const vp = this.stageVp;
        const scale = Math.max(0.25, vp.uiFullScale);
        return {
            left: Math.min(160, Math.max(0, vp.safe.left) / scale),
            right: Math.min(160, Math.max(0, vp.safe.right) / scale),
            top: Math.min(160, Math.max(0, vp.safe.top) / scale),
            bottom: Math.min(160, Math.max(0, vp.safe.bottom) / scale),
        };
    }

    /** 当前是否应走竖屏全屏 UI 通道（菜单类界面，或局内暂停）。 */
    shouldUseFullscreenUi(pausedPlay: boolean = false): boolean {
        const vp = this.stageVp;
        if (!vp.isPortrait || !vp.portraitUi) {
            return false;
        }
        if (this.screen !== "play") {
            return true;
        }
        return pausedPlay;
    }

    /** 恢复舞台位（layerRoot + 遮幅 + 舞台 UI 变换）。 */
    private useStageTransform(): void {
        if (!this.stageTransformActive) {
            this.stageTransformActive = true;
            this.layerRoot.position = Vec2(this.stageVp.stageX, this.stageVp.stageY);
            this.drawStageMatte(this.stageVp);
        }
        this.applyStageUi();
    }

    /** 全屏菜单/暂停接管：菜单屏连 layerRoot 一起铺满全屏并清掉舞台遮幅；暂停只接管 UI 层。 */
    private useFullscreenTransform(takeLayerRoot: boolean): void {
        this.stageTransformActive = false;
        if (takeLayerRoot) {
            this.layerRoot.position = Vec2(0, 0);
            this.stageMatte.clear();
        }
        this.applyFullscreenUi();
    }

    private resizeInterface(w: number, h: number): number {
        const scale = Math.max(0.25, Math.min(w / 1280, h / 720));
        this.uiLayer.scaleX = scale;
        this.uiLayer.scaleY = scale;
        return scale;
    }

    /** 显示或隐藏整套高清前端（切回 D1 灰盒调试模式时自动隐藏） */
    setVisible(v: boolean): void {
        this.layerRoot.visible = v;
        this.stageMatte.visible = v;
        if (!v) {
            this.xiaoman3d.hide();
            this.cam.projection = undefined;
            this.texts.hideAll();
        }
    }

    /** 绑定新的 Play 实例（切房间或重试时调用），对齐镜头并挂接高清坐标反算 */
    bindPlay(p: Play, w: number, h: number): void {
        this.syncRuntimeHooks();
        const prevRoomKey = this.boundPlay !== undefined ? this.boundPlay.room.key : "";
        const preserveCarryOver = prevRoomKey !== "" && prevRoomKey !== p.room.key && p.run.source === "official";
        const seamless3DGateHandoff = prevRoomKey === "city_night" && p.room.key === "xiaoman_journey";
        this.boundPlay = p;
        p.useEscortDeathSummary = true;
        p.openTalentDraft();
        p.worldMapper = (sx: number, sy: number) => this.cam.screenToWorld(sx, sy);
        if (!seamless3DGateHandoff) {
            this.xiaoman3d.hide();
            this.cam.projection = undefined;
        }
        this.cam.snap(p, w, h);
        this.adapter.reset(p);
        this.contract.resetForRoom(p);
        this.audio.stopRoomTransient();
        this.soundscape.resetForRoom(p);
        this.actors.reset(p);
        this.sceneFx.reset(p.room.key);
        this.atmosphereGrade.reset();
        this.outsideMemory3dTimer = -1;
        this.outsideMemory3dDone = false;
        this.occlusion.reset();
        this.vfx.reset();
        this.hud.reset(p);
        this.waypoints.reset();
        this.jitTip.dismiss();
        this.narrative.onEnterRoom(p.room.key, preserveCarryOver, seamless3DGateHandoff);

        const initView = this.contract.peekSnapshot(p);
        if (this.plugins.length > 0) {
            let i = 0;
            for (i = 0; i < this.plugins.length; i++) {
                const pl = this.plugins[i];
                if (pl.onBindPlay !== undefined) {
                    pl.onBindPlay(p, initView);
                }
            }
        }
        this.roguelikeUi.onBindPlay(p, initView);
    }

    private clearAll(): void {
        this.bgDraw.clear();
        this.escortTowerDraw.clear();
        this.bgGlow.clear();
        this.groundDraw.clear();
        this.fgDraw.clear();
        this.worldOverlayDraw.clear();
        this.fgGlow.clear();
        this.uiDraw.clear();
        this.uiInkDraw.clear();
        this.uiGlow.clear();
        this.uiMask.clear();
        this.backdropArt.beginFrame();
        this.groundArt.beginFrame();
        this.dioramaBg.beginFrame();
        this.dioramaWorld.beginFrame();
        this.dioramaFg.beginFrame();
        this.worldArt.beginFrame();
        this.uiArt.beginFrame();
        this.texts.beginFrame();
    }

    private finishFrame(): void {
        this.backdropArt.endFrame();
        this.groundArt.endFrame();
        this.dioramaBg.endFrame();
        this.dioramaWorld.endFrame();
        this.dioramaFg.endFrame();
        this.worldArt.endFrame();
        this.uiArt.endFrame();
        this.texts.endFrame();
    }

    /** 同步主舞台视口与偏移（横屏 16:9 标准画幅居中并绘制宋明暗墨留白；竖屏自动抬升至上半屏 16:9 舞台）。 */
    setStagePlacement(vp: StageViewport): void {
        this.stageVp = vp;
        this.layerRoot.position = Vec2(vp.stageX, vp.stageY);
        this.stageTransformActive = true;
        this.drawStageMatte(vp);
        this.applyStageUi();
    }

    /** 标准 16:9 与竖屏舞台的宋明暗墨遮幅（位于主舞台与 3D 之上、触控层之下，彻底封堵 3D 与超宽背景溢出）。 */
    private drawStageMatte(vp: StageViewport): void {
        this.stageMatte.clear();
        const sx = vp.stageX;
        const sy = vp.stageY;
        const sw = vp.stageW;
        const sh = vp.stageH;
        const rightX = sx + sw;
        const topY = sy + sh;
        if (sx <= 0 && sy <= 0 && rightX >= vp.fullW && topY >= vp.fullH) {
            return;
        }
        const ink = toColor(PALETTE.inkVoid, 255);
        const line = toColor(PALETTE.silkDim, 92);
        if (sx > 0) {
            this.stageMatte.drawRect(Rect(0, 0, sx, vp.fullH), ink);
        }
        if (rightX < vp.fullW) {
            this.stageMatte.drawRect(Rect(rightX, 0, vp.fullW - rightX, vp.fullH), ink);
        }
        if (sy > 0) {
            this.stageMatte.drawRect(Rect(sx, 0, sw, sy), ink);
        }
        if (topY < vp.fullH) {
            this.stageMatte.drawRect(Rect(sx, topY, sw, vp.fullH - topY), ink);
        }
        if (!vp.isPortrait) {
            if (sx > 0 || rightX < vp.fullW) {
                this.stageMatte.drawSegment(Vec2(sx, sy), Vec2(sx, topY), 1.0, line);
                this.stageMatte.drawSegment(Vec2(rightX, sy), Vec2(rightX, topY), 1.0, line);
            }
            if (sy > 0 || topY < vp.fullH) {
                this.stageMatte.drawSegment(Vec2(sx, sy), Vec2(rightX, sy), 1.0, line);
                this.stageMatte.drawSegment(Vec2(sx, topY), Vec2(rightX, topY), 1.0, line);
            }
        }
    }

    /** 底部轻量水墨提示条（供 Android 双击返回退出等系统提示）。 */
    showToast(text: string, duration: number = 1.8): void {
        this.toastText = text;
        this.toastTimer = duration;
    }

    getToastText(): string {
        return this.toastTimer > 0 ? this.toastText : "";
    }

    /** 设置存档健康警告（只读/写盘失败）；空串清除。 */
    setSaveWarning(text: string): void {
        this.saveWarningText = text;
    }

    getSaveWarning(): string {
        return this.saveWarningText;
    }

    private drawSaveWarning(uiW: number): void {
        if (this.saveWarningText === "") {
            return;
        }
        const cx = uiW * 0.5;
        const cy = 128 + this.uiSafe.bottom * 0.6;
        const veilW = Math.max(320, Math.min(uiW - 48, visualTextWidth(this.saveWarningText, 16) + 72));
        drawSilkVeil(this.uiDraw, this.uiArt, "fe_save_warn_veil", cx, cy, veilW, 34, PALETTE.inkWarm, 0.88, 8);
        this.texts.put("xs", this.saveWarningText, cx, cy, toColor(PALETTE.rouge), 0.5, 0.5, TextAlign.Center, 1.2, 0.96, 0.08);
    }

    private drawToast(uiW: number): void {
        this.drawSaveWarning(uiW);
        if (this.toastTimer <= 0 || this.toastText === "") {
            return;
        }
        const alpha = Math.min(1, this.toastTimer * 2.4);
        const cx = uiW * 0.5;
        const cy = 82 + this.uiSafe.bottom * 0.6;
        const veilW = Math.max(340, Math.min(uiW - 80, visualTextWidth(this.toastText, 18) + 84));
        drawSilkVeil(this.uiDraw, this.uiArt, "fe_toast_veil", cx, cy, veilW, 40, PALETTE.inkWarm, 0.88 * alpha, 9);
        this.texts.put("sm", this.toastText, cx, cy, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 1.4, 0.96 * alpha, 0.08);
    }

    /**
     * 竖屏信息带渲染：体力/恐惧、章节徽章、任务目标、重试进度与剧情对白，统一画在
     * 「舞台下缘 ~ 操控台上缘」的全屏设计画布上（字号 ≈ 12~14dp），舞台只保留世界锚点层。
     */
    private renderPortraitBand(p: Play, input: Input, assistHintsEnabled: boolean, playing: boolean): void {
        const vp = this.stageVp;
        const active = playing && vp.isPortrait && vp.portraitUi && !p.paused
            && this.narrative.letterbox < 0.55;
        if (!active) {
            this.bandRoot.visible = false;
            return;
        }
        const scale = Math.max(0.25, vp.uiFullScale);
        const bandW = vp.fullW / scale;
        const bandDesignH = Math.max(24, (vp.infoBandY1 - vp.infoBandY0) / scale);
        // 信息带内容有上限高度：内容（顶栏状态 + 底缘对白）在带内垂直居中，避免高屏留出大片空黑。
        const bandH = Math.min(bandDesignH, PORTRAIT_BAND_DESIGN_H);
        const bandPx = bandH * scale;
        const bandY0 = vp.infoBandY0 + Math.max(0, Math.round(((vp.infoBandY1 - vp.infoBandY0) - bandPx) * 0.5));
        this.bandRoot.visible = true;
        this.bandRoot.position = Vec2(0, bandY0);
        this.bandRoot.scaleX = scale;
        this.bandRoot.scaleY = scale;
        this.bandDraw.clear();
        this.bandInk.clear();
        this.bandGlow.clear();
        this.bandArt.beginFrame();
        this.bandTexts.beginFrame();
        const safe: SafeInsets = {
            left: vp.safe.left / scale,
            right: vp.safe.right / scale,
            top: 0,
            bottom: 0,
        };
        this.hud.draw(
            this.bandDraw,
            this.bandInk,
            this.bandArt,
            this.bandGlow,
            this.bandTexts,
            p,
            this.cam,
            this.vfx,
            this.narrative.letterbox,
            scale,
            assistHintsEnabled,
            true,
            input.inputMode,
            input.gamepadLayout,
            safe,
            input.retryHoldProgress,
            true,
            Vec2(0, 0),
            false,
            0,
            true,
            true,
            bandW,
            bandH,
        );
        this.narrative.drawPortraitBandGuidance(
            this.bandDraw,
            this.bandInk,
            this.bandGlow,
            this.bandArt,
            this.bandTexts,
            p,
            bandW,
            bandH,
            assistHintsEnabled,
            input.inputMode,
            input.gamepadLayout,
            safe,
        );
        this.narrative.drawPortraitBandDialogue(
            this.bandDraw,
            this.bandInk,
            this.bandGlow,
            this.bandArt,
            this.bandTexts,
            p,
            bandW,
            bandH,
            input.inputMode,
            input.gamepadLayout,
            safe,
        );
        this.bandTexts.endFrame();
        this.bandArt.endFrame();
    }

    /** 返回右上角章节/暂歇徽章的舞台 UI 坐标热区（供锁定态应急呼出暂歇菜单使用）。 */
    getHudPauseRect(w: number, h: number, touchOverlayVisible: boolean): Rect.Type {
        const uiScale = Math.max(0.25, Math.min(w / 1280, h / 720));
        return this.hud.getChapterPauseRect(w / uiScale, h / uiScale, this.stageVp.safeUi, touchOverlayVisible);
    }

    isMuseumExhibitOpen(): boolean {
        const pl = this.getPlugin("fe-06-well-museum") as { isExhibitOpen?: () => boolean } | undefined;
        return pl !== undefined && pl.isExhibitOpen !== undefined && pl.isExhibitOpen();
    }

    closeMuseumExhibit(): void {
        const pl = this.getPlugin("fe-06-well-museum") as { closeExhibit?: () => void } | undefined;
        pl?.closeExhibit?.();
    }

    /** 局内键鼠模式：检测左键点击是否命中右上角「Esc 暂歇」章节徽章。 */
    tryClickHudPause(p: Play, input: Input, w: number, h: number): boolean {
        if (!input.isKbmMode() || p.paused || p.escortFailed || p.craftBench.active || p.reloadOpen
            || p.talentModalActive || this.roguelikeUi.isLedgerOpen() || this.isMuseumExhibitOpen()
            || this.narrative.letterbox >= 0.5) {
            return false;
        }
        const useUiPtr = input.uiInside || input.uiPressed;
        const inside = useUiPtr ? input.uiInside : input.inside;
        const pressed = useUiPtr ? input.uiPressed : input.fire.pressed;
        if (!inside || !pressed) {
            return false;
        }
        const uiScale = Math.max(0.25, Math.min(w / 1280, h / 720));
        const rawX = useUiPtr ? input.uiX : input.mx;
        const rawY = useUiPtr ? input.uiY : input.my;
        const pointer = Vec2(rawX / uiScale, rawY / uiScale);
        const touchOverlayVisible = input.shouldShowTouchControls() && !this.stageVp.isPortrait;
        const rect = this.hud.getChapterPauseRect(w / uiScale, h / uiScale, this.stageVp.safeUi, touchOverlayVisible);
        return rect.width > 0 && rect.containsPoint(pointer);
    }

    /** 局内键鼠模式：检测左键点击/按住是否命中世界交互提示胶囊（[E] / [按住 E]）。 */
    tryClickWorldPrompt(p: Play, input: Input, w: number, h: number): "none" | "tap" | "hold" {
        if (!input.isKbmMode() || p.paused || p.escortFailed || p.craftBench.active || p.reloadOpen
            || p.talentModalActive || this.roguelikeUi.isLedgerOpen() || this.narrative.letterbox >= 0.5) {
            return "none";
        }
        const hit = this.hud.getInteractPromptHit();
        if (hit === undefined) {
            return "none";
        }
        const useUiPtr = input.uiInside || input.uiPressed || input.uiHeld;
        const inside = useUiPtr ? input.uiInside : input.inside;
        const pressed = useUiPtr ? input.uiPressed : input.fire.pressed;
        const held = useUiPtr ? input.uiHeld : input.fire.held;
        if (!inside) {
            return "none";
        }
        if (hit.mode === "tap" && !pressed) {
            return "none";
        }
        if (hit.mode === "hold" && !held && !pressed) {
            return "none";
        }
        const uiScale = Math.max(0.25, Math.min(w / 1280, h / 720));
        const rawX = useUiPtr ? input.uiX : input.mx;
        const rawY = useUiPtr ? input.uiY : input.my;
        const pointer = Vec2(rawX / uiScale, rawY / uiScale);
        return hit.rect.containsPoint(pointer) ? hit.mode : "none";
    }

    canPickStoryTalent(p: Play): boolean {
        return !p.escortFailed && !p.paused && !p.craftBench.active && !p.reloadOpen && this.roguelikeUi.canPickTalent();
    }

    /** 计算男主线三选一本领卡的舞台 UI 坐标矩形，供 TouchControls 同步直点热区。 */
    getStoryTalentBoxes(p: Play, w: number, h: number, touchMode: boolean): Rect.Type[] {
        const offers = p.getStoryTalentOffers();
        if (!this.canPickStoryTalent(p) || offers.length === 0) {
            return [];
        }
        const uiScale = Math.max(0.25, Math.min(w / 1280, h / 720));
        return this.hud.talentCardRects(w / uiScale, h / uiScale, offers.length, touchMode, this.stageVp.safeUi.top);
    }

    /** 计算男主线「折戟重整」小结页两枚按钮的舞台 UI 坐标矩形。 */
    getEscortDeathBoxes(p: Play, w: number, h: number): { retry: Rect.Type; title: Rect.Type } | undefined {
        if (!p.escortFailed) {
            return undefined;
        }
        const uiScale = Math.max(0.25, Math.min(w / 1280, h / 720));
        return computeEscortDeathButtons(w / uiScale, h / uiScale);
    }

    /** 检测点击是否命中「折戟重整」小结页按钮。 */
    tryPickEscortDeathAtPointer(p: Play, input: Input, w: number, h: number): "retry" | "title" | "" {
        if (!p.escortFailed) {
            return "";
        }
        if (input.inputMode === "gamepad" && !input.uiPressed) {
            return "";
        }
        const useUiPtr = input.uiInside || input.uiPressed;
        const inside = useUiPtr ? input.uiInside : input.inside;
        if (!inside) {
            return "";
        }
        const uiScale = Math.max(0.25, Math.min(w / 1280, h / 720));
        const rawX = useUiPtr ? input.uiX : input.mx;
        const rawY = useUiPtr ? input.uiY : input.my;
        const pointer = Vec2(rawX / uiScale, rawY / uiScale);
        const btns = computeEscortDeathButtons(w / uiScale, h / uiScale);
        if (btns.retry.containsPoint(pointer)) {
            this.roguelikeUi.deathSelected = 0;
            return "retry";
        }
        if (btns.title.containsPoint(pointer)) {
            this.roguelikeUi.deathSelected = 1;
            return "title";
        }
        return "";
    }

    private playMenuUiSound(kind: UiSoundKind): void {
        if (kind === "hover") {
            this.audio.playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.50, 0.045);
        } else if (kind === "confirm") {
            this.audio.playUi("ui:confirm", "assets/audio/ui/menu_confirm.ogg", 0.72, 0.05);
        } else if (kind === "back") {
            this.audio.playUi("ui:back", "assets/audio/ui/menu_back.ogg", 0.66, 0.05);
        } else if (kind === "start") {
            this.audio.playUi("ui:start", "assets/audio/ui/game_start.ogg", 0.82, 0.08);
        } else if (kind === "pauseOpen") {
            this.audio.playUi("ui:pause_open", "assets/audio/ui/pause_open.ogg", 0.68, 0.08);
        } else if (kind === "pauseClose") {
            this.audio.playUi("ui:pause_close", "assets/audio/ui/pause_close.ogg", 0.66, 0.08);
        } else if (kind === "toggle") {
            this.audio.playUi("ui:toggle", "assets/audio/ui/setting_toggle.ogg", 0.64, 0.04);
        }
    }

    /** 菜单态每帧更新与渲染 */
    renderMenu(dt: number, input: Input, w: number, h: number): MenuAction {
        this.syncRuntimeHooks();
        const safeDt = Math.min(0.05, Math.max(0, dt));
        this.time += safeDt;
        if (this.toastTimer > 0) {
            this.toastTimer = Math.max(0, this.toastTimer - safeDt);
        }
        if (this.screen === "title" && this.boundPlay !== undefined) {
            this.audio.stopRoomTransient();
            this.boundPlay = undefined;
        }
        this.audio.update(safeDt);
        this.audio.noteFrameHealth(false);
        this.xiaoman3d.hide();
        this.atmosphereGrade.clearPostEffect();
        this.cam.projection = undefined;
        this.soundscape.updateMenu(this.screen, this.audio, this.menus.epilogueEnding);
        this.setVisible(true);
        this.clearAll();
        this.bandRoot.visible = false;
        const fullscreenMenu = this.shouldUseFullscreenUi();
        let uiScale = 0;
        let menuW = w;
        let menuH = h;
        let menuSafe = this.stageVp.safeUi;
        if (fullscreenMenu) {
            this.useFullscreenTransform(true);
            uiScale = Math.max(0.25, this.stageVp.uiFullScale);
            menuW = this.stageVp.fullW;
            menuH = this.stageVp.fullH;
            menuSafe = this.fullscreenSafeInsets();
        } else {
            this.useStageTransform();
            uiScale = this.resizeInterface(w, h);
        }
        const act = this.menus.updateAndDrawScreen(
            dt,
            this.screen,
            input,
            this.stage,
            this.bgDraw,
            this.bgGlow,
            this.backdropArt,
            this.uiArt,
            this.uiDraw,
            this.uiInkDraw,
            this.uiGlow,
            this.texts,
            menuW,
            menuH,
            uiScale,
            menuSafe,
        );
        if (this.screen === "title") {
            this.sceneFx.drawTitleAtmosphere(
                this.bgGlow,
                this.fgGlow,
                this.backdropArt,
                this.worldArt,
                fullscreenMenu ? this.stageVp.fullW : w,
                fullscreenMenu ? this.stageVp.fullH : h,
                this.time,
            );
        }
        this.drawToast(menuW / uiScale);
        this.finishFrame();
        return act;
    }

    /** 局内试玩态：检测点击是否命中男主线护送段的三选一本领卡（仅消费真实指针点击，不误吃手柄右摇杆枪口准星） */
    tryPickTalentAtPointer(p: Play, input: Input, w: number, h: number): boolean {
        const offers = p.getStoryTalentOffers();
        if (!this.canPickStoryTalent(p) || offers.length === 0) {
            return false;
        }
        if (input.inputMode === "gamepad" && !input.uiPressed) {
            return false;
        }
        const useUiPtr = input.uiInside || input.uiPressed;
        const inside = useUiPtr ? input.uiInside : input.inside;
        if (!inside) {
            return false;
        }
        const uiScale = Math.max(0.25, Math.min(w / 1280, h / 720));
        const uiW = w / uiScale;
        const uiH = h / uiScale;
        const rawX = useUiPtr ? input.uiX : input.mx;
        const rawY = useUiPtr ? input.uiY : input.my;
        const pointer = Vec2(rawX / uiScale, rawY / uiScale);
        const boxes = this.hud.talentCardRects(uiW, uiH, offers.length, input.isTouchMode(), this.stageVp.safeUi.top);
        let i = 0;
        for (i = 0; i < boxes.length; i++) {
            if (boxes[i].containsPoint(pointer)) {
                return p.chooseTalent(i);
            }
        }
        // 插件在 renderPlay 中处理两个按钮的同一次点击，这里先消费开火边沿。
        const ledger = this.roguelikeUi.getLedgerButtonRect();
        const toggle = this.roguelikeUi.getExpandToggleRect();
        return (ledger.width > 0 && ledger.containsPoint(pointer))
            || (toggle.width > 0 && toggle.containsPoint(pointer));
    }

    /** 局内试玩态每帧更新与渲染（返回暂停菜单动作，非暂停时返回 none） */
    renderPlay(dt: number, p: Play, input: Input, w: number, h: number): MenuAction {
        this.syncRuntimeHooks();
        this.setVisible(true);
        if (this.boundPlay !== p) {
            this.bindPlay(p, w, h);
        }
        // 竖屏暂停：世界留在舞台位，UI 层切到全屏画布绘制暂停菜单；其余状态恢复舞台 UI 变换。
        const pauseFullscreen = p.paused && this.shouldUseFullscreenUi(true);
        if (!pauseFullscreen) {
            this.useStageTransform();
        }
        const safeDt = Math.min(0.05, Math.max(0.001, dt));
        if (this.toastTimer > 0) {
            this.toastTimer = Math.max(0, this.toastTimer - safeDt);
        }
        this.audio.setPaused(p.paused);
        this.audio.setCameraRef(this.cam.x, w / Math.max(0.25, this.cam.ppu));
        this.audio.update(safeDt);
        this.audio.noteFrameHealth(p.paused);

        let ev: FrameEvents;
        let worldDt = 0;
        let uiDt = 0;

        if (!p.paused) {
            // 唯一 drainEvents() 消费入口 → 按 seq 顺序分发给 VFX 与分轨音频
            ev = this.adapter.sample(p);
            const shotMuzzle = ev.shotFired ? this.actors.previewShotMuzzle(p, ev.shotTrace) : undefined;
            this.vfx.ingest(ev, p, this.cam, shotMuzzle);
            this.audio.ingestEvents(ev, p);
            if (ev.playerHit) {
                input.vibrate(0.036);
            } else if (ev.reloadSolved || ev.benchCrafted || ev.handJustTied || ev.cartJustDocked) {
                input.vibrate(0.024);
            } else if (ev.coverDeflect) {
                input.vibrate(0.018);
            } else if (ev.knockPulse) {
                input.vibrate(0.014);
            }
        } else {
            // 暂停态不消费/不补播事件，并立即收净切场斜切幕布
            ev = this.adapter.emptyFrame(p);
            this.narrative.wipeT = 0;
        }

        const view = this.contract.sample(p, p.paused ? 0 : safeDt, input, ev);
        if (!p.paused) {
            const clampedScale = Math.max(0, Math.min(2, view.timeScale));
            uiDt = safeDt;
            worldDt = safeDt * clampedScale;
        }

        const uiScale = this.resizeInterface(w, h);
        const uiW = w / uiScale;
        const uiH = h / uiScale;

        const ctx: FePluginContext = {
            p,
            view,
            events: ev,
            input,
            cam: this.cam,
            audio: this.audio,
            assets: this.worldArt,
            backdropArt: this.backdropArt,
            worldArt: this.worldArt,
            uiArt: this.uiArt,
            uiMask: this.uiMask,
            dioramaBg: this.dioramaBg,
            dioramaWorld: this.dioramaWorld,
            dioramaFg: this.dioramaFg,
            texts: this.texts,
            worldDt,
            uiDt,
            w,
            h,
            uiW,
            uiH,
            uiScale,
            safeUi: this.stageVp.safeUi,
            paused: p.paused,
        };

        // 先执行插件 update（便于风台转景等插件在当帧设置 cam.setAnchorLock，避免首帧错位）
        let i = 0;
        for (i = 0; i < this.plugins.length; i++) {
            const pl = this.plugins[i];
            if (pl.update !== undefined) {
                pl.update(ctx);
            }
        }
        this.roguelikeUi.update(ctx);

        // 单点汇总慢时音频聚焦系数（换弹慢时 + 肉鸽展卷/行军札记），消除双插件 60Hz 互掐
        const reloadScale = view.reloadSession.active ? Math.max(0.25, Math.min(1, view.timeScale)) : 1.0;
        const focusScale = Math.max(0.25, Math.min(1, this.roguelikeUi.getFocusScale()));
        this.audio.setWorldPlaySpeed(Math.min(reloadScale, focusScale));

        if (!p.paused) {
            this.time += worldDt;
            this.cam.update(worldDt, p, w, h);
            this.escortWorld.update(worldDt, p, ev.carryStarted);
            this.audio.setCameraRef(this.cam.x, w / Math.max(0.25, this.cam.ppu));
            this.soundscape.updatePlay(worldDt, p, view, this.audio);
            const actorDt = this.vfx.isHitstopped() ? 0 : worldDt;
            this.actors.update(actorDt, p, this.cam, ev.playerHit);
            this.vfx.ingestFootsteps(this.actors.drainFootsteps());
            if (view.visualMode === "pixel") {
                this.sceneFx.update(worldDt, p, this.cam);
            }
            this.vfx.update(worldDt, themeOf(p.room.key).ambient);
            this.hud.update(safeDt, p);
            this.narrative.update(safeDt, p, ev, input.frameInteractPressed, this.audio);
        } else {
            this.cam.update(0, p, w, h);
        }

        this.clearAll();

        const gatePl = this.getPlugin("fe-01-gate-transition") as GateTransitionPlugin | undefined;
        const lpPl = this.getPlugin("fe-04-lowpoly-world") as LowpolyWorldPlugin | undefined;
        const towerPl = this.getPlugin("fe-05-tower-endings") as TowerEndingsPlugin | undefined;
        const gateDbg = gatePl !== undefined ? gatePl.getDebugState() : undefined;
        const towerLive = towerPl !== undefined ? towerPl.getLiveState() : undefined;

        const rawClothMem = lpPl !== undefined ? lpPl.getOutsideMemoryProgress() : 0;
        if (p.room.key === "outside" || p.room.key === "xiaoman_journey") {
            const beatTriggered = ev.storyBeats.some((b) => b.beat === "red_cart_memory");
            if (!this.outsideMemory3dDone && (rawClothMem > 0.001 || beatTriggered)) {
                this.outsideMemory3dDone = true;
                this.outsideMemory3dTimer = 0;
            }
            if (!p.paused && this.outsideMemory3dTimer >= 0) {
                this.outsideMemory3dTimer += worldDt;
                if (this.outsideMemory3dTimer >= 1.85) {
                    this.outsideMemory3dTimer = -1;
                }
            }
        } else {
            this.outsideMemory3dTimer = -1;
            this.outsideMemory3dDone = false;
        }
        const clothMemory3dT = this.outsideMemory3dTimer >= 0
            ? Math.max(0, Math.min(1, this.outsideMemory3dTimer / 1.85))
            : rawClothMem;

        const use3D = this.xiaoman3d.supports(
            p,
            view.visualMode,
            view,
            gateDbg !== undefined ? gateDbg.reunionPixelReturn : 0,
        );
        const camCue: CinematicCamContext = {
            tower: {
                active: towerLive !== undefined ? towerLive.active : false,
                seqElapsed: towerLive !== undefined ? towerLive.seqElapsed : 0,
                doorOpenFrac: 0,
                knockFlash: 0,
            },
            gate: {
                active: gateDbg !== undefined ? gateDbg.active : false,
                morph: gateDbg !== undefined ? gateDbg.morph : 0,
                effectiveMorph: gateDbg !== undefined ? gateDbg.effectiveMorph : 0,
                countTick: gateDbg !== undefined ? gateDbg.countTick : p.countTick,
                reunionPixelReturn: gateDbg !== undefined ? gateDbg.reunionPixelReturn : 0,
                behindGateImpulse: gateDbg !== undefined ? gateDbg.behindGateImpulse : 0,
                behindGateSilent: gateDbg !== undefined ? gateDbg.behindGateSilent : false,
            },
            outside: {
                clothMemoryT: clothMemory3dT,
                latchOpenT: 0,
            },
        };
        if (use3D) {
            this.xiaoman3d.render(p, this.cam, this.actors, worldDt, w, h, this.stageVp, this.worldOverlayDraw, camCue);
        } else {
            this.xiaoman3d.hide();
            this.cam.projection = undefined;

            // 1. 远景与中景视差舞台（无缝 1:1 世界建筑立面优先，其余走插件或旧底图）
            let backdropHandled = false;
            if (view.visualMode === "pixel" && this.worldFacade.supports(p.room.key)) {
                backdropHandled = this.worldFacade.drawBackdrop(this.bgDraw, this.bgGlow, this.backdropArt, p, this.cam, this.time);
            }
            if (!backdropHandled) {
                for (i = 0; i < this.plugins.length; i++) {
                    const pl = this.plugins[i];
                    if (pl.drawBackdrop !== undefined && pl.drawBackdrop(this.bgDraw, this.bgGlow, this.backdropArt, ctx)) {
                        backdropHandled = true;
                    }
                }
            }
            if (!backdropHandled) {
                this.stage.drawBackdrop(this.bgDraw, this.bgGlow, this.backdropArt, p, this.cam, this.time);
            }
            if (view.visualMode === "pixel") {
                this.escortWorld.drawBackdropOverlay(this.bgDraw, this.bgGlow, this.backdropArt, p, this.cam, this.time, this.escortTowerDraw);
                this.sceneFx.drawBackdropFx(this.bgDraw, this.bgGlow, this.backdropArt, p, this.cam);
            }

            // 2. 逻辑平面建筑与地面（可由插件接管；淡化吃 worldDt）
            let worldHandled = false;
            for (i = 0; i < this.plugins.length; i++) {
                const pl = this.plugins[i];
                if (pl.drawWorld !== undefined && pl.drawWorld(this.fgDraw, this.fgGlow, this.worldArt, ctx)) {
                    worldHandled = true;
                }
            }
            if (!worldHandled) {
                this.stage.drawPlayableWorld(
                    this.groundDraw,
                    this.fgGlow,
                    this.worldArt,
                    p,
                    this.cam,
                    this.time,
                    this.occlusion,
                    worldDt,
                    this.groundArt,
                    this.fgDraw,
                    this.worldOverlayDraw,
                );
            }

            // 3. 互动道具（可由插件接管）
            let propsHandled = false;
            for (i = 0; i < this.plugins.length; i++) {
                const pl = this.plugins[i];
                if (pl.drawPropsOverlay !== undefined && pl.drawPropsOverlay(this.fgDraw, this.fgGlow, this.worldArt, ctx)) {
                    propsHandled = true;
                }
            }
            if (!propsHandled) {
                this.props.drawAll(this.fgDraw, this.fgGlow, this.worldArt, p, this.cam, this.time, this.occlusion, worldDt, this.groundArt);
            }
            if (view.visualMode === "pixel") {
                this.escortWorld.drawWorldSetpieces(this.fgDraw, this.fgGlow, this.worldArt, p, view, this.cam, this.time);
                this.sceneFx.drawWorldFx(this.fgDraw, this.fgGlow, this.worldArt, p, this.cam);
            }

            // 4. 关节剪影角色与插件角色叠层（博物馆态由 WellMuseumPlugin 全权绘制，防止暂停垂纱下透出明初序章精灵；背负态收净原生同伴孤儿脚影）
            if (view.visualMode !== "museum") {
                let pose: PartyPose | undefined;
                for (const pl of this.plugins) {
                    if (pl.drawPartyPose !== undefined) {
                        pose = pl.drawPartyPose(this.fgDraw, this.fgGlow, this.worldArt, ctx);
                        if (pose !== undefined) break;
                    }
                }
                this.actors.drawAll(this.worldOverlayDraw, this.fgGlow, this.worldArt, p, this.cam, pose);
            }
            for (i = 0; i < this.plugins.length; i++) {
                const pl = this.plugins[i];
                if (pl.drawActorsOverlay !== undefined) {
                    pl.drawActorsOverlay(this.fgDraw, this.fgGlow, this.worldArt, ctx);
                }
            }
            this.roguelikeUi.drawActorsOverlay(this.worldOverlayDraw, this.fgGlow, this.worldArt, ctx);

            // 5. 世界空间特效
            this.vfx.drawWorldVfx(this.fgGlow, this.worldArt, this.cam, p.room.depth !== undefined);

            // 6. 室内剖面屋顶淡入淡出 + 近景压边与暗角 + 屏幕环境粒子/受击红边
            if (view.visualMode === "pixel") {
                this.worldFacade.drawInteriorCutaways(this.worldOverlayDraw, this.worldArt, p, this.cam, worldDt);
                this.stage.drawForegroundFraming(this.worldOverlayDraw, w, h, p, this.cam);
                this.escortWorld.drawForegroundFraming(this.worldOverlayDraw, this.fgGlow, this.worldArt, p, this.cam, this.time);
                this.sceneFx.drawForegroundWeather(this.fgGlow, p, this.cam, w, h);
            }
        }
        this.atmosphereGrade.update(worldDt, p, view, use3D, camCue);
        this.atmosphereGrade.drawOverlay(this.worldOverlayDraw, this.fgGlow, p, view, w, h, use3D, camCue);
        this.vfx.drawScreenVfx(this.fgGlow, w, h, p.room.key, !use3D && view.visualMode !== "pixel");

        // 7. 水墨 HUD、旁白/过场插件、全速 UI 插件与暂停垂纱
        let action: MenuAction = { type: "none" };
        if (p.paused) {
            const canSaveCurrent = p.run.source === "official"
                && !p.run.finished
                && p.room.key !== "museum"
                && !((p.room.key === "tower" || p.room.key === "xiaoman_journey") && p.phase === "tower-end");
            if (pauseFullscreen) {
                this.useFullscreenTransform(false);
            }
            const pauseScale = pauseFullscreen ? Math.max(0.25, this.stageVp.uiFullScale) : uiScale;
            const pauseW = pauseFullscreen ? this.stageVp.uiFullW : uiW;
            const pauseH = pauseFullscreen ? this.stageVp.uiFullH : uiH;
            const pauseSafe = pauseFullscreen ? this.fullscreenSafeInsets() : this.stageVp.safeUi;
            action = this.menus.updateAndDrawPause(
                safeDt,
                input,
                this.uiDraw,
                this.uiInkDraw,
                this.uiArt,
                this.uiGlow,
                this.texts,
                pauseW,
                pauseH,
                pauseScale,
                view.assistHintsEnabled,
                () => {
                    const next = this.contract.toggleAssistHints();
                    input.settings.assistHints = next;
                    saveControlSettings(input.settings);
                },
                pauseSafe,
                p.run.source === "official" && p.storyRoute === "soldier" && p.isEscortRoom(),
                view.roguelike.active,
                () => {
                    this.roguelikeUi.openLedger();
                },
                canSaveCurrent,
                p.room.key === "tutorial",
            );
        } else {
            // 先判定过场插件（P01/P02/P03/P05/G01-G05 等）；过场接管时压隐 HUD 文本与常规准星，避免 TextPool 透穿黑屏与特写
            let cutsceneHandled = false;
            for (i = 0; i < this.plugins.length; i++) {
                const pl = this.plugins[i];
                if (pl.drawCutsceneOverlay !== undefined
                    && pl.drawCutsceneOverlay(this.uiDraw, this.uiInkDraw, this.uiArt, this.uiGlow, ctx)) {
                    cutsceneHandled = true;
                }
            }

            const roguelikeModal = !cutsceneHandled && this.roguelikeUi.isModalOverlayActive();
            const storyDlgActive = !cutsceneHandled && p.isStoryDialogActive();
            if (storyDlgActive && input.uiPressed) {
                p.advanceStoryDialog();
                input.uiPressed = false;
                input.fire.pressed = false;
            }
            const guideState = resolveObjectiveGuide(p, view.assistHintsEnabled);
            const touchOverlayVisible = input.shouldShowTouchControls() && !this.stageVp.isPortrait;
            const portraitBand = this.stageVp.isPortrait && this.stageVp.portraitUi;
            const bandActive = portraitBand && this.narrative.letterbox < 0.55;
            if (!cutsceneHandled && !roguelikeModal) {
                const touchPauseAvoidUi = touchOverlayVisible ? input.getTouchPauseAvoidUi() : 0;
                const useHudPtr = input.uiInside || input.uiPressed || input.uiHeld;
                const hudPtrInside = useHudPtr ? input.uiInside : input.inside;
                const hudPtr = Vec2((useHudPtr ? input.uiX : input.mx) / uiScale, (useHudPtr ? input.uiY : input.my) / uiScale);
                if (!storyDlgActive) {
                    this.hud.draw(
                        this.uiDraw,
                        this.uiInkDraw,
                        this.uiArt,
                        this.uiGlow,
                        this.texts,
                        p,
                        this.cam,
                        this.vfx,
                        this.narrative.letterbox,
                        uiScale,
                        view.assistHintsEnabled,
                        true,
                        input.inputMode,
                        input.gamepadLayout,
                        this.stageVp.safeUi,
                        input.retryHoldProgress,
                        touchOverlayVisible,
                        hudPtr,
                        hudPtrInside,
                        touchPauseAvoidUi,
                        !portraitBand,
                    );
                }
                if (!storyDlgActive
                    && view.assistHintsEnabled
                    && !view.reloadSession.active
                    && !view.craftBench.active
                    && this.narrative.letterbox < 0.45
                    && guideState.waypoints.length > 0) {
                    const wpAlpha = Math.max(0, Math.min(1, 1 - this.narrative.letterbox * 2.1));
                    this.waypoints.draw(
                        safeDt,
                        this.uiDraw,
                        this.uiInkDraw,
                        this.uiArt,
                        this.uiGlow,
                        this.texts,
                        p,
                        this.cam,
                        guideState.waypoints,
                        uiW,
                        uiH,
                        uiScale,
                        input.inputMode,
                        this.stageVp.safeUi,
                        touchOverlayVisible,
                        this.hud.hasActiveWorldPrompt(),
                        wpAlpha,
                        this.hud.getActiveWorldPromptUiPos(),
                    );
                }
                const suppressBanner = this.roguelikeUi.isSuppressingRoomBanner();
                const savedBannerT = this.narrative.bannerT;
                if (suppressBanner) {
                    this.narrative.bannerT = 0;
                }
                const hasRouteTrackTop = view.roguelike.active && view.roguelike.showRouteTrack && view.roguelike.stages.length > 0;
                this.narrative.draw(
                    this.uiDraw,
                    this.uiInkDraw,
                    this.uiGlow,
                    this.uiArt,
                    this.texts,
                    p,
                    uiW,
                    uiH,
                    view.assistHintsEnabled,
                    input.inputMode,
                    input.gamepadLayout,
                    this.stageVp.safeUi,
                    this.cam,
                    uiScale,
                    this.hud.getInteractPromptHit() !== undefined,
                    use3D,
                    hasRouteTrackTop,
                    guideState,
                    bandActive,
                );
                if (suppressBanner) {
                    this.narrative.bannerT = savedBannerT;
                }
            } else if (cutsceneHandled) {
                // 序章限时逃柜期间，若开启「游戏辅助」，在红晕之上透出倒柜空间信标与逃生目标卡；关闭则保持零字纯红晕
                if ((p.room.key === "prologue" || p.room.key === "city_night") && p.phase === "prologue-escape" && view.assistHintsEnabled) {
                    this.waypoints.draw(
                        safeDt,
                        this.uiDraw,
                        this.uiInkDraw,
                        this.uiArt,
                        this.uiGlow,
                        this.texts,
                        p,
                        this.cam,
                        guideState.waypoints,
                        uiW,
                        uiH,
                        uiScale,
                        input.inputMode,
                        this.stageVp.safeUi,
                        touchOverlayVisible,
                        false,
                        0.96,
                    );
                    this.narrative.drawPrologueEscapeGuide(
                        this.uiDraw,
                        this.uiInkDraw,
                        this.uiGlow,
                        this.uiArt,
                        this.texts,
                        p,
                        uiW,
                        uiH,
                        input.inputMode,
                        input.gamepadLayout,
                        this.stageVp.safeUi,
                        guideState,
                    );
                }
                // 过场插件接管画面时仍透出对应阶段的剧本对白与静音方向字幕（避免 Wave 2 D01–D65 被静默吞掉）
                this.narrative.drawCutsceneDialogue(
                    this.uiDraw,
                    this.uiInkDraw,
                    this.uiArt,
                    this.texts,
                    p,
                    uiW,
                    uiH,
                    this.stageVp.safeUi,
                    this.uiGlow,
                );
            }

            let suppressReticle = cutsceneHandled || roguelikeModal || view.reloadSession.active || view.craftBench.active;
            for (i = 0; i < this.plugins.length; i++) {
                const pl = this.plugins[i];
                if (pl.drawFullSpeedUi !== undefined
                    && pl.drawFullSpeedUi(this.uiDraw, this.uiInkDraw, this.uiArt, this.uiGlow, ctx)) {
                    suppressReticle = true;
                }
            }
            if (!cutsceneHandled
                && this.roguelikeUi.drawFullSpeedUi(this.uiDraw, this.uiInkDraw, this.uiArt, this.uiGlow, ctx)) {
                suppressReticle = true;
            }
            if (!suppressReticle && !(p.room.key === "tutorial" && p.tutorialGuide?.completed === true)) {
                this.hud.drawReticleOverlay(
                    this.uiInkDraw,
                    this.uiArt,
                    this.uiGlow,
                    p,
                    this.cam,
                    this.vfx,
                    this.narrative.letterbox,
                    uiScale,
                    input.isTouchMode(),
                );
            }

            // 演练关专属：右上快捷「重练本节 / 跳过本节」按钮与通关「初演成器」收束卡
            if (p.room.key === "tutorial") {
                action = this.drawTutorialStageUi(p, input, uiW, uiH, uiScale, touchOverlayVisible);
            } else {
                // 随用随教：首次进护送段（3×3 换弹盘）或走近第三段工台时右侧滑入非阻塞轻示范卡
                this.updateAndDrawJitTip(
                    p,
                    input,
                    uiDt,
                    uiW,
                    uiH,
                    uiScale,
                    cutsceneHandled || roguelikeModal || view.isRehearsal,
                );
            }

            // 排演态显式标注（对齐 64fc06f 录屏标注要求，避免排演样片与正式玩法混淆）
            if (view.isRehearsal) {
                const badgeText = view.rehearsalTag !== "" ? ("排演 · " + view.rehearsalTag) : "排演模式";
                drawSilkVeil(this.uiDraw, this.uiArt, "rehearsal_tag_veil", uiW * 0.5, uiH - 22 - this.stageVp.safeUi.top, 168, 26, PALETTE.inkWarm, 0.74, 8);
                this.texts.put("xs", badgeText, uiW * 0.5, uiH - 22 - this.stageVp.safeUi.top, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 1.2, 0.92, 0.08);
            }
        }

        this.renderPortraitBand(p, input, view.assistHintsEnabled, action.type === "none");
        this.drawToast(pauseFullscreen ? this.stageVp.uiFullW : uiW);
        this.finishFrame();
        return action;
    }

    /** 演练关内轻量控制条（重练本节 / 跳过本节）与 4 节全部完成后的「初演成器」结算卡。 */
    /** 演练关右上「重练本节 / 跳过本节」按钮矩形（UI 坐标，按 uiW/uiH 排布）。 */
    private getTutorialQuickBoxesUi(uiW: number, uiH: number, touchOverlayVisible: boolean): { reset: Rect.Type; skip: Rect.Type } {
        const safe = this.stageVp.safeUi;
        const btnW = 78;
        const btnH = 26;
        const gap = 8;
        const topY = uiH - (touchOverlayVisible ? 98 : 88) - safe.top;
        const rightEdge = uiW - 32 - safe.right;
        return {
            skip: Rect(rightEdge - btnW, topY - btnH * 0.5, btnW, btnH),
            reset: Rect(rightEdge - btnW * 2 - gap, topY - btnH * 0.5, btnW, btnH),
        };
    }

    /** 演练关右上「重练本节 / 跳过本节」按钮矩形（输入舞台像素宽高，输出 UI 坐标热区，与 getHudPauseRect 同口径）。 */
    getTutorialQuickBoxes(w: number, h: number, touchOverlayVisible: boolean): { reset: Rect.Type; skip: Rect.Type } {
        const uiScale = Math.max(0.25, Math.min(w / 1280, h / 720));
        return this.getTutorialQuickBoxesUi(w / uiScale, h / uiScale, touchOverlayVisible);
    }

    /** 随用随教轻示范卡「知道了」按钮的 UI 坐标热区（输入舞台像素宽高，按 uiScale 换算，仅当前有卡时返回）。 */
    getJitTipCloseRect(w: number, h: number): Rect.Type | undefined {
        const kind = this.jitTip.activeKind;
        if (kind === undefined) {
            return undefined;
        }
        const uiScale = Math.max(0.25, Math.min(w / 1280, h / 720));
        return computeJitTipCloseRect(w / uiScale, h / uiScale, this.stageVp.safeUi, kind);
    }

    private drawTutorialStageUi(
        p: Play,
        input: Input,
        uiW: number,
        uiH: number,
        uiScale: number,
        touchOverlayVisible: boolean,
    ): MenuAction {
        const useUiPtr = input.uiInside || input.uiPressed || input.uiHeld;
        const ptrInside = useUiPtr ? input.uiInside : input.inside;
        const ptr = Vec2((useUiPtr ? input.uiX : input.mx) / uiScale, (useUiPtr ? input.uiY : input.my) / uiScale);
        const clicked = input.uiPressed || (input.inputMode !== "gamepad" && input.fire.pressed);

        // 1. 全部 4 节完成：弹出宋明「初演成器」收束卡（一键进入正篇或返回标题）
        if (p.tutorialGuide?.completed === true) {
            const dlgW = Math.min(580, uiW - 96);
            const dlgH = 264;
            const dlgX = (uiW - dlgW) * 0.5;
            const dlgY = (uiH - dlgH) * 0.5;
            const btnW = 204;
            const btnH = 42;
            const btnGap = 28;
            const btnY = dlgY + 34;
            const btn0 = Rect(uiW * 0.5 - btnW - btnGap * 0.5, btnY, btnW, btnH);
            const btn1 = Rect(uiW * 0.5 + btnGap * 0.5, btnY, btnW, btnH);
            const hit0 = ptrInside && btn0.containsPoint(ptr);
            const hit1 = ptrInside && btn1.containsPoint(ptr);

            if (input.navLeft || input.navPrevTab) {
                this.tutorialDoneSel = 0;
            } else if (input.navRight || input.navNextTab) {
                this.tutorialDoneSel = 1;
            } else if (hit0) {
                this.tutorialDoneSel = 0;
            } else if (hit1) {
                this.tutorialDoneSel = 1;
            }

            this.uiDraw.drawRect(Rect(0, 0, uiW, uiH), Color(7, 10, 16, 178));
            this.uiDraw.drawRect(Rect(dlgX, dlgY, dlgW, dlgH), Color(14, 18, 28, 246));
            drawFiligreeCorners(this.uiInkDraw, this.uiArt, "tut_done_frame", dlgX, dlgY, dlgW, dlgH, PALETTE.amberCore, 0.88, 28, true, 5);
            this.texts.put("lg", "初演成器 · 准备启程", uiW * 0.5, dlgY + dlgH - 42, toColor(PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 3.0, 0.98, 0.10);
            drawHairline(this.uiInkDraw, this.uiArt, "tut_done_div", uiW * 0.5, dlgY + dlgH - 70, dlgW - 88, PALETTE.silkDim, 0.58, true, 4);
            this.texts.put("sm", "已掌握切道绕障、掩体射击、推车安抚与潜行投瓶", uiW * 0.5, dlgY + dlgH - 106, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0.8, 0.96, 0.08);
            this.texts.put("xs", "暂歇可随时开关「游戏辅助」或重看图解 · 进阶招式将在局内随遇随教", uiW * 0.5, dlgY + dlgH - 134, toColor(PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 0.4, 0.90, 0.08);

            const drawBtn = (box: Rect.Type, label: string, selected: boolean, primary: boolean): void => {
                if (selected && primary) {
                    fillRadialGlow(this.uiGlow, box.x + box.width * 0.5, box.y + box.height * 0.5, box.width * 0.55, 28, toColor(PALETTE.rouge, 54), Color(182, 58, 56, 0), 12);
                }
                const fill = selected
                    ? (primary ? toColor(PALETTE.rougeSoft, 215) : Color(30, 38, 54, 224))
                    : Color(18, 22, 32, 178);
                const bd = selected ? (primary ? PALETTE.rouge : PALETTE.amberCore) : PALETTE.silkDim;
                this.uiInkDraw.drawRect(box, fill, selected ? 1.3 : 0.9, toColor(bd, selected ? 238 : 145));
                this.texts.put("sm", label, box.x + box.width * 0.5, box.y + box.height * 0.5, toColor(selected ? PALETTE.textBright : PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 1.4, selected ? 1.0 : 0.86, 0.08);
            };
            drawBtn(btn0, "即刻启程（开始正篇）", this.tutorialDoneSel === 0, true);
            drawBtn(btn1, "返回标题", this.tutorialDoneSel === 1, false);

            if (input.navBack || input.uiRightPressed) {
                this.playMenuUiSound("back");
                return { type: "toTitle" };
            }
            if ((clicked && (hit0 || hit1)) || input.navConfirm) {
                input.fire.pressed = false;
                input.uiPressed = false;
                const goStart = hit0 || (!hit1 && this.tutorialDoneSel === 0);
                this.playMenuUiSound(goStart ? "start" : "back");
                return { type: goStart ? "start" : "toTitle" };
            }
            return { type: "none" };
        }

        // 2. 演练进行中：右上轻量「重练本节」「跳过本节」按钮（触屏横屏时下移避开顶部虚拟暂停钮）
        const quickBoxes = this.getTutorialQuickBoxesUi(uiW, uiH, touchOverlayVisible);
        const skipBox = quickBoxes.skip;
        const resetBox = quickBoxes.reset;
        const topY = skipBox.y + skipBox.height * 0.5;
        const skipHover = ptrInside && skipBox.containsPoint(ptr);
        const resetHover = ptrInside && resetBox.containsPoint(ptr);

        this.uiDraw.drawRect(resetBox, Color(14, 18, 28, resetHover ? 228 : 178), 0.9, toColor(resetHover ? PALETTE.cyanCore : PALETTE.silkDim, resetHover ? 225 : 140));
        this.texts.put("xs", "重练本节", resetBox.x + resetBox.width * 0.5, topY, toColor(resetHover ? PALETTE.cyanCore : PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 0.4, 0.94, 0.08);

        this.uiDraw.drawRect(skipBox, Color(24, 18, 22, skipHover ? 232 : 184), 0.9, toColor(skipHover ? PALETTE.amberCore : PALETTE.rougeSoft, skipHover ? 235 : 165));
        this.texts.put("xs", "跳过本节", skipBox.x + skipBox.width * 0.5, topY, toColor(skipHover ? PALETTE.amberCore : PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 0.4, 0.96, 0.08);
        if (input.inputMode === "gamepad") {
            this.texts.put("xs", "START 暂歇可重练 / 跳过", resetBox.x - 12, topY, toColor(PALETTE.textDim), 1, 0.5, TextAlign.Right, 0.3, 0.84, 0.06);
        }

        if (clicked && resetHover) {
            input.fire.pressed = false;
            input.fire.held = false;
            input.uiPressed = false;
            this.playMenuUiSound("toggle");
            return { type: "tutorialResetStep" };
        }
        if (clicked && skipHover) {
            input.fire.pressed = false;
            input.fire.held = false;
            input.uiPressed = false;
            this.playMenuUiSound("confirm");
            return { type: "tutorialSkipStep" };
        }
        return { type: "none" };
    }

    /** 局内随用随教轻示范卡：首次护送段（3×3 换弹盘）与第三段山腰工台非阻塞右侧滑入，用即自动完成并落盘。 */
    private updateAndDrawJitTip(
        p: Play,
        input: Input,
        uiDt: number,
        uiW: number,
        uiH: number,
        uiScale: number,
        blocked: boolean,
    ): void {
        // 玩家亲自打开换弹盘或工台即视作已上手，立即收起轻卡并落盘
        if (p.reloadOpen && !input.settings.reloadTipSeen) {
            input.settings.reloadTipSeen = true;
            saveControlSettings(input.settings);
            if (this.jitTip.activeKind === "reload") {
                this.jitTip.dismiss();
            }
        }
        if (p.craftBench.active && !input.settings.craftTipSeen) {
            input.settings.craftTipSeen = true;
            saveControlSettings(input.settings);
            if (this.jitTip.activeKind === "craft") {
                this.jitTip.dismiss();
            }
        }

        if (!input.settings.assistHints) {
            this.jitTip.dismiss();
            return;
        }
        if (blocked || p.paused || p.escortFailed || p.reloadOpen || p.craftBench.active
            || p.talentModalActive || p.getStoryTalentOffers().length > 0) {
            return;
        }

        if (this.jitTip.activeKind === undefined) {
            if (p.room.campaign?.reloadPuzzle === true && !input.settings.reloadTipSeen) {
                this.jitTip.show("reload");
            } else if (p.room.key === "escort3" && p.player.x >= p.room.minX + 120 && !input.settings.craftTipSeen) {
                this.jitTip.show("craft");
            }
        }

        const kind = this.jitTip.activeKind;
        if (kind === undefined) return;

        const useUiPtr = input.uiInside || input.uiPressed || input.uiHeld;
        const ptrInside = useUiPtr ? input.uiInside : input.inside;
        const ptr = Vec2((useUiPtr ? input.uiX : input.mx) / uiScale, (useUiPtr ? input.uiY : input.my) / uiScale);
        const clicked = input.uiPressed || (input.inputMode !== "gamepad" && input.fire.pressed);

        const res = this.jitTip.updateAndDraw(
            {
                dt: uiDt,
                inside: ptrInside,
                pointer: ptr,
                click: clicked,
                mode: input.inputMode,
                layout: input.settings.gamepadLayout,
                safe: this.stageVp.safeUi,
            },
            this.uiDraw,
            this.uiInkDraw,
            this.uiArt,
            this.uiGlow,
            this.texts,
            uiW,
            uiH,
            (soundKind) => this.playMenuUiSound(soundKind),
        );

        if (res === "dismissed") {
            if (kind === "reload" && !input.settings.reloadTipSeen) {
                input.settings.reloadTipSeen = true;
                saveControlSettings(input.settings);
            } else if (kind === "craft" && !input.settings.craftTipSeen) {
                input.settings.craftTipSeen = true;
                saveControlSettings(input.settings);
            }
            if (clicked) {
                input.fire.pressed = false;
                input.uiPressed = false;
            }
        } else if (res === "consumed" && clicked) {
            input.fire.pressed = false;
            input.uiPressed = false;
        }
    }
}
