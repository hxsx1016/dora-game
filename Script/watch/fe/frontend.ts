/**
 * 《向西守望》纯 3D 渲染前端总控器（3D 统一管线版）。
 *
 * 架构边界：
 * - 彻底移除全部旧 2D 舞台/立面/像素角色/过场插件，全 7 大关卡与标题页统一由 World3DScene 驱动；
 * - 集成原生存档/双模式契约（contract）、分轨音频与交互配乐（audio / soundscape）、
 *   六维战斗打击感状态机（impact）、3D 演出时序控制器（cinematics）、
 *   2.35:1 院线视频过场播放器（videoPlayer）与 3 枚纯全速 UI 插件（换弹盘 / 工台 / 肉鸽筹签）；
 * - 双时钟分离：worldDt = safeDt * view.timeScale，uiDt = safeDt，暂停态严格冻结 3D 骨骼与视频；
 * - 反向注入：向 Play 注入 0.00px 互逆 3D 投影、真 3D 射线瞄准 rayMapper 与空村 3D 投瓶 bottleMapper。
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
import { FePluginContext, FeRenderPlugin } from "Script/watch/fe/plugins";
import { AtmosphereGradeSystem } from "Script/watch/fe/renderer/atmosphere_grade";
import { ImpactState } from "Script/watch/fe/renderer/impact_state";
import { CinematicTimingController, createEmptyCamCue } from "Script/watch/fe/cutscenes/cinematic_timings";
import { CinematicVideoId, CinematicVideoPlayer } from "Script/watch/fe/cutscenes/video_player";
import { World3DScene } from "Script/watch/fe/world3d/world3d";
import { TextPool } from "Script/watch/fe/ui/textpool";
import { HudRenderer } from "Script/watch/fe/ui/hud";
import { NarrativeRenderer } from "Script/watch/fe/ui/narrative";
import { resolveObjectiveGuide } from "Script/watch/fe/objective_guide";
import { WaypointOverlay } from "Script/watch/fe/ui/waypoint_overlay";
import { JitTipCardRenderer, computeJitTipCloseRect } from "Script/watch/fe/ui/tutorial_book";
import { MenuAction, MenuRenderer, ScreenKind, UiSoundKind } from "Script/watch/fe/ui/menus";
import { PALETTE, drawFiligreeCorners, drawHairline, drawSilkVeil, fillRadialGlow, toColor, visualTextWidth } from "Script/watch/fe/theme";
import { ReloadWheelPlugin } from "Script/watch/fe/ui/reload_wheel";
import { CraftBenchPlugin } from "Script/watch/fe/ui/craft_bench";
import { computeEscortDeathButtons, RoguelikeUiPlugin } from "Script/watch/fe/ui/roguelike_ui";

/** 竖屏信息带内容设计高度上限（状态行 72 + 目标卡 40 + 对白面板 88 + 行距）；触控层胶囊定位依赖同一数值。 */
const PORTRAIT_BAND_DESIGN_H = 286;

export class WatchFrontend {
    private layerRoot: Node.Type;
    private stageMatte: DrawNode.Type;
    private bgDraw: DrawNode.Type;
    private bgGlow: DrawNode.Type;
    private backdropArt: AssetSlotHost;
    private worldOverlayDraw: DrawNode.Type;
    private fgGlow: DrawNode.Type;
    private uiLayer: Node.Type;
    private uiDraw: DrawNode.Type;
    private uiArt: AssetSlotHost;
    private uiInkDraw: DrawNode.Type;
    private uiGlow: DrawNode.Type;
    private uiMask: DrawNode.Type;
    private texts: TextPool;

    readonly cam = new CameraDirector();
    readonly adapter = new PlayAdapter();
    readonly contract = new DualRouteContract((p: Play) => this.canPickStoryTalent(p));
    readonly audio = new AudioDirector();
    readonly soundscape = new SoundscapeDirector();
    readonly world3d: World3DScene;
    readonly impact = new ImpactState();
    readonly cinematics = new CinematicTimingController();
    readonly atmosphereGrade = new AtmosphereGradeSystem();
    readonly videoPlayer: CinematicVideoPlayer;
    readonly hud = new HudRenderer();
    readonly narrative = new NarrativeRenderer();
    readonly waypoints = new WaypointOverlay();
    readonly jitTip = new JitTipCardRenderer();
    readonly menus = new MenuRenderer();
    readonly roguelikeUi: RoguelikeUiPlugin;

    private plugins: FeRenderPlugin[] = [];

    screen: ScreenKind = "title";
    private time = 0;
    private boundPlay: Play | undefined;
    private stageVp: StageViewport = computeStageViewport(1280, 720);
    private fullscreenUi = false;
    private bandRoot: Node.Type;
    private bandDraw: DrawNode.Type;
    private bandInk: DrawNode.Type;
    private bandGlow: DrawNode.Type;
    private bandArt: AssetSlotHost;
    private bandTexts: TextPool;
    private uiSafe: SafeInsets = { left: 0, right: 0, top: 0, bottom: 0 };
    private stageTransformActive = true;
    private toastText = "";
    private toastTimer = 0;
    private tutorialDoneSel = 0;

    // 电影过场播放记录（单局每段最多触发一次）
    private brandVideoTried = false;
    private playedVideos: Record<string, boolean> = {};

    constructor(parent: Node.Type) {
        this.layerRoot = Node();
        this.layerRoot.order = 5;
        this.layerRoot.addTo(parent);
        this.world3d = new World3DScene(this.layerRoot);
        this.stageMatte = DrawNode();
        this.stageMatte.order = 50;
        this.stageMatte.addTo(parent);

        this.layerRoot.onCleanup(() => {
            this.world3d.hide();
            this.videoPlayer.stop();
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

        this.backdropArt = new AssetSlotHost(this.layerRoot, 12);

        this.bgGlow = DrawNode();
        this.bgGlow.order = 15;
        this.bgGlow.blendFunc = additive;
        this.bgGlow.addTo(this.layerRoot);

        this.worldOverlayDraw = DrawNode();
        this.worldOverlayDraw.order = 33;
        this.worldOverlayDraw.addTo(this.layerRoot);

        this.fgGlow = DrawNode();
        this.fgGlow.order = 35;
        this.fgGlow.blendFunc = additive;
        this.fgGlow.addTo(this.layerRoot);

        // 竖屏全屏 UI 通道：order 52，恒在 stageMatte(50) 之上、触控 overlay(60) 之下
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

        // 原生 2.35:1 院线视频过场层（挂于 uiLayer 内 order 5：位于黑底 uiDraw(0) 之上、字幕 texts(10) 之下，自动适配全端视口居中）
        this.videoPlayer = new CinematicVideoPlayer(this.uiLayer, 5);

        // 竖屏信息带：独立全屏设计画布层（order 51）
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

        // 内建肉鸽表现模块（《行军筹签记》）与两枚全速 UI 插件（3×3 换弹盘 / 工台）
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

        this.registerPlugin(new ReloadWheelPlugin(this.contract));
        this.registerPlugin(new CraftBenchPlugin(this.contract));
    }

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
                watchFe["world3d"] = this.world3d;
                watchFe["impact"] = this.impact;
                watchFe["cinematics"] = this.cinematics;
                watchFe["videoPlayer"] = this.videoPlayer;
                watchFe["registerPlugin"] = (plugin: FeRenderPlugin) => this.registerPlugin(plugin);
                watchFe["unregisterPlugin"] = (id: string) => this.unregisterPlugin(id);
                watchFe["getPlugin"] = (id: string) => this.getPlugin(id);
            }
            watchFe["reloadWheel"] = this.getPlugin("fe-02-reload-wheel");
            watchFe["craftBench"] = this.getPlugin("fe-02-craft-bench");
            watchFe["roguelikeUi"] = this.roguelikeUi;
        }
    }

    private applyStageUi(): void {
        const vp = this.stageVp;
        const scale = Math.max(0.25, Math.min(vp.stageW / 1280, vp.stageH / 720));
        this.uiLayer.position = Vec2(vp.stageX, vp.stageY);
        this.uiLayer.scaleX = scale;
        this.uiLayer.scaleY = scale;
        this.fullscreenUi = false;
        this.uiSafe = vp.safeUi;
    }

    private applyFullscreenUi(): void {
        const vp = this.stageVp;
        const scale = Math.max(0.25, vp.uiFullScale);
        this.uiLayer.position = Vec2(0, 0);
        this.uiLayer.scaleX = scale;
        this.uiLayer.scaleY = scale;
        this.fullscreenUi = true;
        this.uiSafe = this.fullscreenSafeInsets();
    }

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

    private useStageTransform(): void {
        if (!this.stageTransformActive) {
            this.stageTransformActive = true;
            this.layerRoot.position = Vec2(this.stageVp.stageX, this.stageVp.stageY);
            this.drawStageMatte(this.stageVp);
        }
        this.applyStageUi();
    }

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

    setVisible(v: boolean): void {
        this.layerRoot.visible = v;
        this.stageMatte.visible = v;
        if (!v) {
            this.world3d.hide();
            this.videoPlayer.stop();
            this.cam.projection = undefined;
            this.texts.hideAll();
        }
    }

    bindPlay(p: Play, w: number, h: number): void {
        this.syncRuntimeHooks();
        const prevRoomKey = this.boundPlay !== undefined ? this.boundPlay.room.key : "";
        const preserveCarryOver = prevRoomKey !== "" && prevRoomKey !== p.room.key && p.run.source === "official";
        this.boundPlay = p;
        p.useEscortDeathSummary = true;
        p.openTalentDraft();
        p.worldMapper = (sx: number, sy: number) => this.cam.screenToWorld(sx, sy);
        this.videoPlayer.stop();
        if (prevRoomKey === "" || p.room.key === "city_night") {
            this.playedVideos = {};
        }
        this.cam.projection = undefined;
        this.cam.snap(p, w, h);
        this.adapter.reset(p);
        this.contract.resetForRoom(p);
        this.audio.stopRoomTransient();
        this.soundscape.resetForRoom(p);
        this.cinematics.reset(p);
        this.impact.reset();
        this.atmosphereGrade.reset();
        this.hud.reset(p);
        this.waypoints.reset();
        this.jitTip.dismiss();
        this.narrative.onEnterRoom(p.room.key, preserveCarryOver);

        const initView = this.contract.peekSnapshot(p);
        let i = 0;
        for (i = 0; i < this.plugins.length; i++) {
            const pl = this.plugins[i];
            if (pl.onBindPlay !== undefined) {
                pl.onBindPlay(p, initView);
            }
        }
        this.roguelikeUi.onBindPlay(p, initView);
    }

    private clearAll(): void {
        this.bgDraw.clear();
        this.bgGlow.clear();
        this.worldOverlayDraw.clear();
        this.fgGlow.clear();
        this.uiDraw.clear();
        this.uiInkDraw.clear();
        this.uiGlow.clear();
        this.uiMask.clear();
        this.backdropArt.beginFrame();
        this.uiArt.beginFrame();
        this.texts.beginFrame();
    }

    private finishFrame(): void {
        this.backdropArt.endFrame();
        this.uiArt.endFrame();
        this.texts.endFrame();
    }

    setStagePlacement(vp: StageViewport): void {
        this.stageVp = vp;
        this.layerRoot.position = Vec2(vp.stageX, vp.stageY);
        this.stageTransformActive = true;
        this.drawStageMatte(vp);
        this.applyStageUi();
    }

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

    showToast(text: string, duration: number = 1.8): void {
        this.toastText = text;
        this.toastTimer = duration;
    }

    getToastText(): string {
        return this.toastTimer > 0 ? this.toastText : "";
    }

    private drawToast(uiW: number): void {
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

    private renderPortraitBand(p: Play, input: Input, assistHintsEnabled: boolean, playing: boolean): void {
        const vp = this.stageVp;
        const active = playing && vp.isPortrait && vp.portraitUi && !p.paused
            && !this.videoPlayer.isActive()
            && this.narrative.letterbox < 0.55;
        if (!active) {
            this.bandRoot.visible = false;
            return;
        }
        const scale = Math.max(0.25, vp.uiFullScale);
        const bandW = vp.fullW / scale;
        const bandDesignH = Math.max(24, (vp.infoBandY1 - vp.infoBandY0) / scale);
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
            this.impact,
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

    getHudPauseRect(w: number, h: number, touchOverlayVisible: boolean): Rect.Type {
        const uiScale = Math.max(0.25, Math.min(w / 1280, h / 720));
        return this.hud.getChapterPauseRect(w / uiScale, h / uiScale, this.stageVp.safeUi, touchOverlayVisible);
    }

    tryClickHudPause(p: Play, input: Input, w: number, h: number): boolean {
        if (!input.isKbmMode() || p.paused || p.escortFailed || p.craftBench.active || p.reloadOpen
            || p.talentModalActive || this.roguelikeUi.isLedgerOpen() || this.videoPlayer.isActive()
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

    tryClickWorldPrompt(p: Play, input: Input, w: number, h: number): "none" | "tap" | "hold" {
        if (!input.isKbmMode() || p.paused || p.escortFailed || p.craftBench.active || p.reloadOpen
            || p.talentModalActive || this.roguelikeUi.isLedgerOpen() || this.videoPlayer.isActive()
            || this.narrative.letterbox >= 0.5) {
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
        return !p.escortFailed && !p.paused && !p.craftBench.active && !p.reloadOpen && !this.videoPlayer.isActive() && this.roguelikeUi.canPickTalent();
    }

    getStoryTalentBoxes(p: Play, w: number, h: number, touchMode: boolean): Rect.Type[] {
        const offers = p.getStoryTalentOffers();
        if (!this.canPickStoryTalent(p) || offers.length === 0) {
            return [];
        }
        const uiScale = Math.max(0.25, Math.min(w / 1280, h / 720));
        return this.hud.talentCardRects(w / uiScale, h / uiScale, offers.length, touchMode, this.stageVp.safeUi.top);
    }

    getEscortDeathBoxes(p: Play, w: number, h: number): { retry: Rect.Type; title: Rect.Type } | undefined {
        if (!p.escortFailed) {
            return undefined;
        }
        const uiScale = Math.max(0.25, Math.min(w / 1280, h / 720));
        return computeEscortDeathButtons(w / uiScale, h / uiScale);
    }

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

    private tryPlayOnceVideo(id: CinematicVideoId, input: Input): void {
        if (this.playedVideos[id]) return;
        this.playedVideos[id] = true;
        const vol = input.settings.muted ? 0 : Math.max(0, Math.min(1, input.settings.masterVol));
        this.videoPlayer.play(id, vol);
    }

    /** 菜单态每帧更新与渲染：实时 3D 微缩标题实景 + 宋明水墨菜单体系 */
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
        this.atmosphereGrade.clearPostEffect();
        this.cam.projection = undefined;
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

        // 开机品牌序幕优先播放 Blender 电影级 2.35:1 .ogv，若尚未烘焙则优雅回退水墨序幕
        if (this.screen === "splash") {
            if (!this.brandVideoTried) {
                this.brandVideoTried = true;
                const vol = input.settings.muted ? 0 : Math.max(0, Math.min(1, input.settings.masterVol));
                this.videoPlayer.play("brand_intro", vol);
            }
            if (this.videoPlayer.isActive()) {
                this.world3d.hide();
                const stillPlaying = this.videoPlayer.updateAndDraw(
                    safeDt,
                    input,
                    this.uiDraw,
                    this.texts,
                    menuW,
                    menuH,
                    menuW / uiScale,
                    menuH / uiScale,
                );
                this.finishFrame();
                return stillPlaying ? { type: "none" } : { type: "splashDone" };
            }
            this.world3d.hide();
        } else {
            if (this.videoPlayer.isActive()) {
                this.videoPlayer.stop();
            }
            this.world3d.renderTitle(safeDt, menuW, menuH, this.stageVp);
        }

        this.soundscape.updateMenu(this.screen, this.audio, this.menus.epilogueEnding);
        const act = this.menus.updateAndDrawScreen(
            dt,
            this.screen,
            input,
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
        this.drawToast(menuW / uiScale);
        this.finishFrame();
        return act;
    }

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
        const ledger = this.roguelikeUi.getLedgerButtonRect();
        const toggle = this.roguelikeUi.getExpandToggleRect();
        return (ledger.width > 0 && ledger.containsPoint(pointer))
            || (toggle.width > 0 && toggle.containsPoint(pointer));
    }

    /** 局内试玩态每帧更新与纯 3D 渲染 */
    renderPlay(dt: number, p: Play, input: Input, w: number, h: number): MenuAction {
        this.syncRuntimeHooks();
        this.setVisible(true);
        if (this.boundPlay !== p) {
            this.bindPlay(p, w, h);
        }
        const pauseFullscreen = p.paused && this.shouldUseFullscreenUi(true);
        if (!pauseFullscreen) {
            this.useStageTransform();
        }
        const safeDt = Math.min(0.05, Math.max(0.001, dt));
        if (this.toastTimer > 0) {
            this.toastTimer = Math.max(0, this.toastTimer - safeDt);
        }
        this.audio.setPaused(p.paused);
        this.audio.setCameraRef(this.cam.x, this.cam.visibleWorldWidth());
        this.audio.update(safeDt);
        this.audio.noteFrameHealth(p.paused);

        let ev: FrameEvents;
        let worldDt = 0;
        let uiDt = 0;

        if (!p.paused) {
            ev = this.adapter.sample(p);
            this.impact.ingest(ev, p, this.cam);
            this.audio.ingestEvents(ev, p);
            if (ev.playerHit) {
                input.vibrate(0.036);
            } else if (ev.kegExploded) {
                input.vibrate(0.042);
            } else if (ev.reloadSolved || ev.benchCrafted || ev.handJustTied || ev.cartJustDocked) {
                input.vibrate(0.024);
            } else if (ev.coverDeflect || ev.grazeDodge) {
                input.vibrate(0.018);
            } else if (ev.knockPulse) {
                input.vibrate(0.014);
            }
        } else {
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

        // 电影过场触发检测（仅当目标 .ogv 存在于 assets/video/ 时切入 2.35:1 院线视频）
        if (!p.paused && !this.videoPlayer.isActive() && !view.isRehearsal) {
            if (p.room.key === "city_night" && (p.phase === "prologue-wake" || p.phase === "prologue-shadow") && p.phaseTick < 25) {
                this.tryPlayOnceVideo("prologue_raid", input);
            } else if (p.room.key === "city_night" && p.phase === "gate-count" && p.countTick < 20) {
                this.tryPlayOnceVideo("gate_farewell", input);
            } else if (p.room.key === "outside" && ev.storyBeats.some((b) => b.beat === "red_cart_memory")) {
                this.tryPlayOnceVideo("outside_sewing", input);
            } else if (p.room.key === "museum" && p.phaseTick < 20) {
                this.tryPlayOnceVideo("well_matchcut", input);
            }
        }

        const ctx: FePluginContext = {
            p,
            view,
            events: ev,
            input,
            cam: this.cam,
            audio: this.audio,
            uiArt: this.uiArt,
            uiMask: this.uiMask,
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

        let i = 0;
        for (i = 0; i < this.plugins.length; i++) {
            const pl = this.plugins[i];
            if (pl.update !== undefined) {
                pl.update(ctx);
            }
        }
        this.roguelikeUi.update(ctx);

        const reloadScale = view.reloadSession.active ? Math.max(0.25, Math.min(1, view.timeScale)) : 1.0;
        const focusScale = Math.max(0.25, Math.min(1, this.roguelikeUi.getFocusScale()));
        this.audio.setWorldPlaySpeed(Math.min(reloadScale, focusScale));

        if (!p.paused) {
            this.time += worldDt;
            this.cam.update(worldDt, p, w, h);
            this.audio.setCameraRef(this.cam.x, this.cam.visibleWorldWidth());
            this.soundscape.updatePlay(worldDt, p, view, this.audio);
            this.impact.update(safeDt);
            this.hud.update(safeDt, p);
            this.narrative.update(safeDt, p, ev, input.frameInteractPressed, this.audio);
        } else {
            this.cam.update(0, p, w, h);
        }

        this.clearAll();

        // 若当前由 2.35:1 电影过场接管，冻结 3D 场景并呈现宽银幕视频与字幕
        if (this.videoPlayer.isActive()) {
            this.videoPlayer.setPaused(p.paused);
            const vol = input.settings.muted ? 0 : Math.max(0, Math.min(1, input.settings.masterVol));
            this.videoPlayer.setVolume(vol);
            if (!p.paused) {
                this.videoPlayer.updateAndDraw(safeDt, input, this.uiDraw, this.texts, w, h, uiW, uiH);
                this.bandRoot.visible = false;
                this.drawToast(uiW);
                this.finishFrame();
                return { type: "none" };
            }
        }

        // 全 7 大关卡统一纯 3D 渲染
        const camCue = p.paused
            ? createEmptyCamCue()
            : this.cinematics.update(p, view, ev, worldDt, this.audio);
        this.world3d.renderPlay(
            p,
            this.cam,
            ev,
            this.impact,
            this.impact.isHitstopped() ? 0 : worldDt,
            w,
            h,
            this.stageVp,
            camCue,
        );

        // 3D 世界空间 UI 插件轻量叠层（例如工台发光指引、肉鸽补给箱投影标）
        for (i = 0; i < this.plugins.length; i++) {
            const pl = this.plugins[i];
            if (pl.drawWorldOverlay !== undefined) {
                pl.drawWorldOverlay(this.worldOverlayDraw, this.fgGlow, ctx);
            }
        }
        this.roguelikeUi.drawWorldOverlay(this.worldOverlayDraw, this.fgGlow, ctx);

        // 3D 剧情滤镜与战斗六维打击感屏幕叠层
        this.atmosphereGrade.update(worldDt, p, view, true, camCue);
        this.atmosphereGrade.drawOverlay(this.worldOverlayDraw, this.fgGlow, p, view, w, h, true, camCue);
        this.impact.drawScreenFeedback(this.worldOverlayDraw, this.fgGlow, w, h);

        // 水墨 HUD、旁白、全速 UI 插件与暂停垂纱
        let action: MenuAction = { type: "none" };
        if (p.paused) {
            const canSaveCurrent = p.run.source === "official"
                && !p.run.finished
                && p.room.key !== "museum"
                && !(p.room.key === "tower" && p.phase === "tower-end");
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
            const roguelikeModal = this.roguelikeUi.isModalOverlayActive();
            const storyDlgActive = p.isStoryDialogActive();
            if (storyDlgActive && input.uiPressed) {
                p.advanceStoryDialog();
                input.uiPressed = false;
                input.fire.pressed = false;
            }
            const guideState = resolveObjectiveGuide(p, view.assistHintsEnabled);
            const touchOverlayVisible = input.shouldShowTouchControls() && !this.stageVp.isPortrait;
            const portraitBand = this.stageVp.isPortrait && this.stageVp.portraitUi;
            const bandActive = portraitBand && this.narrative.letterbox < 0.55;
            if (!roguelikeModal) {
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
                        this.impact,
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
                    true,
                    hasRouteTrackTop,
                    guideState,
                    bandActive,
                );
                if (suppressBanner) {
                    this.narrative.bannerT = savedBannerT;
                }
            }

            let suppressReticle = roguelikeModal || view.reloadSession.active || view.craftBench.active;
            for (i = 0; i < this.plugins.length; i++) {
                const pl = this.plugins[i];
                if (pl.drawFullSpeedUi !== undefined
                    && pl.drawFullSpeedUi(this.uiDraw, this.uiInkDraw, this.uiArt, this.uiGlow, ctx)) {
                    suppressReticle = true;
                }
            }
            if (this.roguelikeUi.drawFullSpeedUi(this.uiDraw, this.uiInkDraw, this.uiArt, this.uiGlow, ctx)) {
                suppressReticle = true;
            }
            if (!suppressReticle && !(p.room.key === "tutorial" && p.tutorialGuide?.completed === true)) {
                this.hud.drawReticleOverlay(
                    this.uiInkDraw,
                    this.uiArt,
                    this.uiGlow,
                    p,
                    this.cam,
                    this.impact,
                    this.narrative.letterbox,
                    uiScale,
                    input.isTouchMode(),
                );
            }

            if (p.room.key === "tutorial") {
                action = this.drawTutorialStageUi(p, input, uiW, uiH, uiScale, touchOverlayVisible);
            } else {
                this.updateAndDrawJitTip(
                    p,
                    input,
                    uiDt,
                    uiW,
                    uiH,
                    uiScale,
                    roguelikeModal || view.isRehearsal,
                );
            }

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

    getTutorialQuickBoxes(w: number, h: number, touchOverlayVisible: boolean): { reset: Rect.Type; skip: Rect.Type } {
        const uiScale = Math.max(0.25, Math.min(w / 1280, h / 720));
        return this.getTutorialQuickBoxesUi(w / uiScale, h / uiScale, touchOverlayVisible);
    }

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
            this.texts.put("sm", "已掌握 3D 走位闪避、掩体射击、推车安抚与潜行投瓶", uiW * 0.5, dlgY + dlgH - 106, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0.8, 0.96, 0.08);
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

    private updateAndDrawJitTip(
        p: Play,
        input: Input,
        uiDt: number,
        uiW: number,
        uiH: number,
        uiScale: number,
        blocked: boolean,
    ): void {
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
            } else if ((p.room.key === "north_road" && p.player.x >= p.ox + 2200) && !input.settings.craftTipSeen) {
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
