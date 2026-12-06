import { drawTalentGlyph, resolveTalentVisual } from "Script/watch/fe/ui/talent_catalog";
/**
 * 《向西守望》宋明水墨触控叠加层（仅安卓、安卓掌机与 Web 目标引入）。
 *
 * 性能优化：
 * 1. 专用轻量化 TextPool（{ xs: 24, sm: 12 } = 36 个 Label，较旧版 178 个削减 80% 节点数）；
 * 2. 隐藏态脏清标记（hasDrawn）：手柄态/键鼠态隐藏时仅首帧清空一次，后续帧零 clear/零遍历；
 * 3. 可选竖屏委托（portraitDelegate）：掌机端传 undefined，物理不引入竖屏代码；
 * 4. 复用外部单次采集的 enemyTargets，消除触屏+手柄重复投影。
 *
 * 注意：Windows 发行包不引入、不打包本模块。
 */

import { App, BlendFunc, BlendOp, Color, DrawNode, Node, Rect, TextAlign, Vec2 } from "Dora";
import { Play } from "Script/watch/play";
import { RunState, TALENT_CATALOG, Talent, talentNames } from "Script/watch/run";
import { CRAFT_RECIPES, missingMaterials } from "Script/watch/craft";
import { AimTargetCandidate, collectAimTargets, projectMuzzle } from "Script/watch/input/aim_assist";
import {
    TouchAccent,
    TouchButtonSpec,
    TouchFrameContext,
    TouchRectZone,
    TouchRouter,
} from "Script/watch/input/touch_core";
import { deriveInteractActionMeta } from "Script/watch/input/touch_interact_meta";
import type { PortraitTouchDelegate } from "Script/watch/input/touch_hud_portrait";
import { WorldPrompt, deriveWorldPrompt } from "Script/watch/fe/adapter";
import { AssetSlotHost } from "Script/watch/fe/assets";
import { CameraDirector } from "Script/watch/fe/camera";
import { TextPool } from "Script/watch/fe/ui/textpool";
import { ScreenKind } from "Script/watch/fe/ui/menus";
import { isCutsceneBlockingPlay } from "Script/watch/fe/ui/play_prompts";
import { InputMode, StageViewport } from "Script/watch/target_types";
import {
    PALETTE,
    RGBA,
    drawBlossomDot,
    drawDiamond,
    drawHairline,
    drawSilkVeil,
    fillRadialGlow,
    toColor,
    visualTextWidth,
} from "Script/watch/fe/theme";

const TWO_PI = Math.PI * 2;
const HALF_PI = Math.PI * 0.5;
const STICK_BASE_R_LANDSCAPE = 64;

/**
 * 横屏触控叠加层缩放（物理 dp 感知）：
 * - 桌面 / Web 1x 逻辑像素保持 vp.uiScale 不变；
 * - 高 DPI 物理像素视口（安卓手机/平板/高密移动 Web）向 ~46–52dp 目标收敛（dpr * 0.72），
 *   避免 6.1 寸 2400×1080 手机按钮缩到 ~31dp 或 11 寸平板按钮过大遮挡画面。
 */
function computeLandscapeOverlayScale(vp: StageViewport): number {
    const base = Math.max(0.25, vp.uiScale);
    let dpr = 1;
    try {
        const rawDpr = App.devicePixelRatio;
        if (typeof rawDpr === "number" && rawDpr > 1.05) {
            dpr = Math.max(1, Math.min(4, rawDpr));
        }
    } catch {
        dpr = 1;
    }
    let viewMatchesBuffer = false;
    try {
        const bufW = App.bufferSize.width;
        if (bufW > 0 && Math.abs(vp.fullW - bufW) <= 8) {
            viewMatchesBuffer = true;
        }
    } catch {
        viewMatchesBuffer = false;
    }
    if (dpr > 1.05 && viewMatchesBuffer) {
        const dpTarget = dpr * 0.72;
        const maxForHeight = Math.max(base, vp.fullH / 460);
        const minForTablet = base * 0.78;
        return Math.max(minForTablet, Math.min(maxForHeight, dpTarget));
    }
    return base;
}

export interface TouchOverlaySyncParams {
    viewport: StageViewport;
    mode: number;
    screen: ScreenKind;
    play: Play | undefined;
    run: RunState | undefined;
    cam: CameraDirector | undefined;
    router: TouchRouter;
    overlayActive: boolean;
    activeInputMode?: InputMode;
    modeLocked?: boolean;
    inMenuScreen?: boolean;
    allowAutoGameplayTouch: boolean;
    allowMouseOnOverlay: boolean;
    showWebTopPills: boolean;
    canToggleFullscreen: boolean;
    assistHintsEnabled: boolean;
    isMuted: boolean;
    isFullscreen: boolean;
    escortDeathBoxes?: { retry: Rect.Type; title: Rect.Type };
    ledgerOpen?: boolean;
    ledgerBox?: Rect.Type;
    talentToggleBox?: Rect.Type;
    hudPauseBox?: Rect.Type;
    /** 演练关右上「重练/跳过」舞台 UI 热区 */
    tutorialQuick?: { reset: Rect.Type; skip: Rect.Type };
    /** 随用随教卡「知道了」舞台 UI 热区 */
    jitTipClose?: Rect.Type;
    reloadWheelLayout?: { panelCenterX: number; panelCenterY: number; cellStep: number };
    craftSelectedIdx?: number;
    storyTalentBoxes: Rect.Type[];
    enemyTargets?: AimTargetCandidate[];
    dt: number;
}

function accentPalette(accent: TouchAccent): RGBA {
    if (accent === "cyan") return PALETTE.cyan;
    if (accent === "amber") return PALETTE.amber;
    if (accent === "rouge") return PALETTE.rouge;
    if (accent === "emerald") return PALETTE.emerald;
    return PALETTE.silkLine;
}

function accentCore(accent: TouchAccent): RGBA {
    if (accent === "cyan") return PALETTE.cyanCore;
    if (accent === "amber") return PALETTE.amberCore;
    if (accent === "rouge") return PALETTE.crimsonCore;
    if (accent === "emerald") return PALETTE.emerald;
    return PALETTE.textBright;
}

function drawRingArc(
    draw: DrawNode.Type,
    cx: number,
    cy: number,
    r: number,
    startRad: number,
    sweepRad: number,
    thickness: number,
    color: Color.Type,
    segments: number = 28,
): void {
    if (r <= 1 || Math.abs(sweepRad) <= 0.001) return;
    const n = Math.max(4, Math.ceil(segments * Math.min(1, Math.abs(sweepRad) / TWO_PI)));
    let prevX = cx + Math.cos(startRad) * r;
    let prevY = cy + Math.sin(startRad) * r;
    let i = 1;
    for (i = 1; i <= n; i++) {
        const a = startRad + (sweepRad * i) / n;
        const nx = cx + Math.cos(a) * r;
        const ny = cy + Math.sin(a) * r;
        draw.drawSegment(Vec2(prevX, prevY), Vec2(nx, ny), thickness, color);
        prevX = nx;
        prevY = ny;
    }
}

function fillCirclePoly(
    draw: DrawNode.Type,
    cx: number,
    cy: number,
    r: number,
    fill: Color.Type,
    borderWidth: number = 0,
    borderColor?: Color.Type,
    segments: number = 26,
): void {
    const pts: Vec2.Type[] = [];
    let i = 0;
    for (i = 0; i < segments; i++) {
        const a = (TWO_PI * i) / segments;
        pts.push(Vec2(cx + Math.cos(a) * r, cy + Math.sin(a) * r));
    }
    if (borderWidth > 0 && borderColor !== undefined) {
        draw.drawPolygon(pts, fill, borderWidth, borderColor);
    } else {
        draw.drawPolygon(pts, fill);
    }
}

function isNearLowLedgeForButton(p: Play): boolean {
    if (p.childMode) return false;
    const a = p.player;
    const probeX = a.x + a.facing * 26;
    let i = 0;
    for (i = 0; i < p.boxes.length; i++) {
        const b = p.boxes[i];
        if (b.broken === true || b.hidden === true) continue;
        const h = b.y1 - b.y0;
        if (h >= 24 && h <= 62 && probeX >= b.x0 - 16 && probeX <= b.x1 + 16
            && Math.abs(a.y - b.y0) <= 14) {
            return true;
        }
    }
    return false;
}

function isInLowArch(p: Play): boolean {
    if (p.isUnderLowCeiling()) return true;
    const arch = p.room.arch;
    if (arch.h <= 0) return false;
    return p.player.x >= arch.x0 - 10 && p.player.x <= arch.x1 + 10 && p.player.y <= arch.y + arch.h;
}

export class TouchControls {
    private overlayRoot: Node.Type;
    private deckDraw: DrawNode.Type | undefined;
    private padDraw: DrawNode.Type;
    private padArt: AssetSlotHost;
    private padInkDraw: DrawNode.Type;
    private padGlow: DrawNode.Type;
    private texts: TextPool;
    private portraitDelegate: PortraitTouchDelegate | undefined;

    private lastContext: TouchFrameContext | undefined;
    private portraitTalentCards: { slot: number; id: string; rect: Rect.Type; tall: boolean }[] = [];
    private portraitModalPills: { id: string; rect: Rect.Type; label: string; subLabel?: string; accent: TouchAccent; highlighted: boolean }[] = [];
    private portraitCraftCards: { idx: number; rect: Rect.Type; title: string; sub: string; cost: string; selected: boolean; canCraft: boolean; crafted: boolean; equipped: boolean }[] = [];
    private portraitReloadPadVis: { cx: number; cy: number; step: number; rect: Rect.Type; path: number[] } | undefined;
    private tacticalPill: { rect: Rect.Type; label: string; accent: TouchAccent } | undefined;
    private lastScreen: ScreenKind = "title";
    private lastPlay: Play | undefined;
    private time = 0;
    private hasDrawn = false;

    constructor(parent: Node.Type, portraitDelegate?: PortraitTouchDelegate) {
        this.portraitDelegate = portraitDelegate;

        this.overlayRoot = Node();
        this.overlayRoot.order = 60;
        this.overlayRoot.addTo(parent);

        if (portraitDelegate !== undefined) {
            const deck = DrawNode();
            deck.order = 0;
            deck.addTo(this.overlayRoot);
            this.deckDraw = deck;
        }

        this.padDraw = DrawNode();
        this.padDraw.order = 2;
        this.padDraw.addTo(this.overlayRoot);

        this.padArt = new AssetSlotHost(this.overlayRoot, 3);

        this.padInkDraw = DrawNode();
        this.padInkDraw.order = 5;
        this.padInkDraw.addTo(this.overlayRoot);

        const additive = BlendFunc(BlendOp.SrcAlpha, BlendOp.One);
        this.padGlow = DrawNode();
        this.padGlow.order = 7;
        this.padGlow.blendFunc = additive;
        this.padGlow.addTo(this.overlayRoot);

        // 触控层仅用 xs / sm 两桶，由 178 个 SDF Label 精简至 36 个（省 142 个 C++ 节点）
        this.texts = new TextPool(this.overlayRoot, 10, { xs: 24, sm: 12 });
    }

    getAllocatedLabelCount(): number {
        return this.texts.totalAllocated;
    }

    /**
     * 计算横屏右上触控胶囊（暂歇/静音/全屏）实际侵入 16:9 舞台右侧的 UI 宽度。
     * 若按钮完全落在 20:9/21:9 右侧墨色留白或 4:3/折叠屏顶部留白内，返回 0，不再无故左推章目标签。
     */
    getTopRightStageAvoidUi(): number {
        const ctx = this.lastContext;
        if (ctx === undefined || !ctx.overlayActive || ctx.viewport.isPortrait) {
            return 0;
        }
        const vp = ctx.viewport;
        const ovScale = Math.max(0.25, ctx.overlayScale);
        const uiScale = Math.max(0.25, vp.uiScale);
        const stageRight = vp.stageX + vp.stageW;
        const stageTop = vp.stageY + vp.stageH;
        const hudBandMinY = stageTop - 92 * uiScale;
        let maxAvoid = 0;
        let i = 0;
        for (i = 0; i < ctx.buttons.length; i++) {
            const btn = ctx.buttons[i];
            if (btn.id !== "pause" && btn.id !== "mute" && btn.id !== "fullscreen") {
                continue;
            }
            const bx0 = (btn.rect !== undefined ? btn.rect.x : (btn.x - btn.r)) * ovScale;
            const by0 = (btn.rect !== undefined ? btn.rect.y : (btn.y - btn.r)) * ovScale;
            const by1 = (btn.rect !== undefined ? (btn.rect.y + btn.rect.height) : (btn.y + btn.r)) * ovScale;
            if (by0 >= stageTop || by1 <= hudBandMinY) {
                continue;
            }
            if (bx0 < stageRight) {
                const intrusionUi = (stageRight - bx0) / uiScale + 18;
                if (intrusionUi > maxAvoid) {
                    maxAvoid = intrusionUi;
                }
            }
        }
        return Math.max(0, Math.min(260, Math.round(maxAvoid)));
    }

    getLayoutSummary(router?: TouchRouter): {
        buttonIds: string[];
        zoneIds: string[];
        isPortrait: boolean;
        overlayActive: boolean;
        crouchToggled: boolean;
        slowToggled: boolean;
        coverToggled: boolean;
        cartGripLatch: boolean;
    } {
        const buttonIds: string[] = [];
        const zoneIds: string[] = [];
        if (this.lastContext !== undefined) {
            let i = 0;
            for (i = 0; i < this.lastContext.buttons.length; i++) {
                buttonIds.push(this.lastContext.buttons[i].id);
            }
            for (i = 0; i < this.lastContext.rectZones.length; i++) {
                zoneIds.push(this.lastContext.rectZones[i].id);
            }
        }
        return {
            buttonIds,
            zoneIds,
            isPortrait: this.lastContext !== undefined ? this.lastContext.viewport.isPortrait : false,
            overlayActive: this.lastContext !== undefined ? this.lastContext.overlayActive : false,
            crouchToggled: router !== undefined ? router.crouchToggled : false,
            slowToggled: router !== undefined ? router.slowToggled : false,
            coverToggled: router !== undefined ? router.coverToggled : false,
            cartGripLatch: router !== undefined ? router.cartGripLatched : false,
        };
    }

    syncContext(params: TouchOverlaySyncParams): TouchFrameContext {
        this.time += Math.min(0.05, Math.max(0, params.dt));
        this.portraitTalentCards = [];
        this.portraitModalPills = [];
        this.portraitCraftCards = [];
        this.portraitReloadPadVis = undefined;
        this.tacticalPill = undefined;
        this.lastScreen = params.screen;
        this.lastPlay = params.play;

        const vp = params.viewport;
        const p = params.play;
        const router = params.router;
        const pDel = this.portraitDelegate;
        const isPortrait = pDel !== undefined && vp.isPortrait;
        const overlayScale = isPortrait ? Math.max(1, vp.portraitScale) : computeLandscapeOverlayScale(vp);
        const ovW = vp.fullW / Math.max(0.25, overlayScale);
        const ovH = vp.fullH / Math.max(0.25, overlayScale);
        const controlDeckTopPx = vp.portraitUi && vp.controlDeckTop > 0 ? vp.controlDeckTop : vp.deckH;
        const deckHOv = controlDeckTopPx / Math.max(0.25, overlayScale);
        const safeL = vp.safe.left / Math.max(0.25, overlayScale);
        const safeR = vp.safe.right / Math.max(0.25, overlayScale);
        const safeT = vp.safe.top / Math.max(0.25, overlayScale);
        const safeB = vp.safe.bottom / Math.max(0.25, overlayScale);
        const stageLeftOv = vp.stageX / Math.max(0.25, overlayScale);
        const stageRightOv = (vp.stageX + vp.stageW) / Math.max(0.25, overlayScale);
        const stageBotOv = vp.stageY / Math.max(0.25, overlayScale);
        const stageTopOv = (vp.stageY + vp.stageH) / Math.max(0.25, overlayScale);
        const leftMatteOv = stageLeftOv;
        const rightMatteOv = ovW - stageRightOv;
        const botMatteOv = stageBotOv;
        const topMatteOv = ovH - stageTopOv;

        const overlayActive = params.overlayActive;
        const sc = router.settings.touchScale;

        const isPlayMode = params.mode === 1 && params.screen === "play" && p !== undefined;
        const gameplayActive = isPlayMode;
        const modal = !isPlayMode || p === undefined || p.paused || p.reloadOpen || p.craftBench.active
            || p.escortFailed || p.talentModalActive || params.ledgerOpen === true
            || p.tutorialGuide?.completed === true || p.isStoryDialogActive();
        const cutsceneBlocking = isPlayMode && p !== undefined && isCutsceneBlockingPlay(p);

        const allowDepth = p !== undefined && p.room.depth !== undefined;
        const cart = p !== undefined ? p.room.cart : undefined;
        const cartNearby = p !== undefined && cart !== undefined && !p.cartDocked && cart.bodyW > 0
            && (p.gripping || p.cartHandleInReach());
        const canBottleAim = isPlayMode && p !== undefined && p.childMode && (p.room.key === "village" || p.room.key === "tutorial") && p.hasBottle && !p.passed;
        const peacefulRoom = p !== undefined && (p.room.key === "museum" || p.room.key === "tower");
        const gateWait = isPlayMode && p !== undefined && p.phase === "gate-wait";
        const canShoot = gameplayActive && p !== undefined && !p.childMode && !peacefulRoom && !gateWait && !p.gripping
            && !cutsceneBlocking && !modal && p.escort.state !== "calming";

        const buttons: TouchButtonSpec[] = [];
        const rectZones: TouchRectZone[] = [];

        const pGeom = isPortrait && pDel !== undefined
            ? pDel.computeStickGeom(vp, ovW, safeL, safeB, sc)
            : undefined;
        const stickMaxR = pGeom !== undefined ? pGeom.stickMaxR : STICK_BASE_R_LANDSCAPE * sc;
        // 20:9 / 21:9 横屏 16:9 留白态：摇杆略向外靠向左侧墨色留白，减少遮挡游戏舞台；4:3 / 16:10 留白态抬离下金线防骑边
        const landStickX = leftMatteOv > 24
            ? Math.max(safeL + 92 * sc, Math.min(safeL + 126 * sc, leftMatteOv * 0.55 + 48 * sc))
            : (safeL + 126 * sc);
        const landStickY = botMatteOv > 2
            ? Math.max(safeB + 112 * sc, stageBotOv + 66 * sc)
            : (safeB + 126 * sc);
        const stickDefaultX = pGeom !== undefined ? pGeom.stickDefaultX : landStickX;
        const stickDefaultY = pGeom !== undefined ? pGeom.stickDefaultY : landStickY;
        const stickZoneMaxX = gateWait ? 0 : (pGeom !== undefined ? pGeom.stickZoneMaxX : ovW * 0.46);
        const stickZoneMaxY = gateWait ? 0 : (pGeom !== undefined ? pGeom.stickZoneMaxY : ovH - 110);

        let bottleCancelCenter = { x: ovW - safeR - 106 * sc, y: safeB + 124 * sc, r: 44 * sc };
        let fireCancelCenter = isPortrait
            ? { x: ovW * 0.5, y: Math.max(safeB + 40 * sc, deckHOv - 38 * sc), r: 34 * sc }
            : { x: ovW - safeR - 278 * sc, y: safeB + 236 * sc, r: 38 * sc };

        // A. 顶部快捷条
        if (overlayActive) {
            if (isPortrait && pDel !== undefined) {
                pDel.pushTopButtons(
                    buttons, vp, ovW, ovH, safeR, gameplayActive, p,
                    params.isMuted, params.isFullscreen, params.canToggleFullscreen,
                );
            } else if (isPlayMode && !modal) {
                const px = rightMatteOv - safeR >= 100
                    ? Math.max(stageRightOv + 4, ovW - safeR - 102)
                    : (ovW - safeR - 112);
                let py = ovH - safeT - 66;
                if (topMatteOv >= 64) {
                    // 4:3 / 折叠屏宽余顶部留白：贴近舞台上金线排布于顶遮罩内，既不遮挡画面也不悬浮过远
                    py = Math.max(stageTopOv + 8, Math.min(ovH - safeT - 48, stageTopOv + Math.max(10, (topMatteOv - 42) * 0.35)));
                } else if (topMatteOv > 2) {
                    // 16:10 等薄顶留白：收回舞台右上内部，避免骑在金线边框上
                    py = stageTopOv - Math.max(0, safeT - topMatteOv) - 58;
                }
                buttons.push({
                    id: "pause",
                    x: px + 46,
                    y: py + 21,
                    r: 28,
                    shape: "pill",
                    rect: Rect(px, py, 94, 42),
                    label: "暂歇",
                    accent: "silk",
                    active: false,
                    highlighted: false,
                    progress: 0,
                    dimmed: false,
                });
                if (params.showWebTopPills) {
                    const mw = 58;
                    const mx = px - mw - 10;
                    buttons.push({
                        id: "mute",
                        x: mx + mw * 0.5,
                        y: py + 21,
                        r: 22,
                        shape: "pill",
                        rect: Rect(mx, py + 4, mw, 34),
                        label: params.isMuted ? "静音" : "有声",
                        accent: params.isMuted ? "rouge" : "cyan",
                        active: params.isMuted,
                        highlighted: false,
                        progress: 0,
                        dimmed: false,
                    });
                    if (params.canToggleFullscreen) {
                        const fw = 58;
                        const fx = mx - fw - 8;
                        buttons.push({
                            id: "fullscreen",
                            x: fx + fw * 0.5,
                            y: py + 21,
                            r: 22,
                            shape: "pill",
                            rect: Rect(fx, py + 4, fw, 34),
                            label: params.isFullscreen ? "窗口" : "全屏",
                            accent: "silk",
                            active: params.isFullscreen,
                            highlighted: false,
                            progress: 0,
                            dimmed: false,
                        });
                    }
                }
            }
        }

        // B. 竖屏菜单掌机导航键
        if (isPortrait && pDel !== undefined && overlayActive && params.screen !== "splash"
            && (!gameplayActive || (isPlayMode && p !== undefined && p.paused))) {
            pDel.pushMenuNavButtons(buttons, vp, ovW, safeL, safeR, safeB);
        }

        // C. 局内直点矩形热区（故事本领卡、世界交互气泡、竖屏掌机下屏全弹窗操控台）
        let prompt: WorldPrompt | undefined;
        let portraitReloadPad: TouchFrameContext["portraitReloadPad"] | undefined;
        if (isPlayMode && p !== undefined && !p.paused && !cutsceneBlocking) {
            const addZone = (id: string, b: Rect.Type): void => {
                rectZones.push({ id, rect: Rect((vp.stageX + b.x * vp.uiScale) / overlayScale,
                    (vp.stageY + b.y * vp.uiScale) / overlayScale, b.width * vp.uiScale / overlayScale,
                    b.height * vp.uiScale / overlayScale) });
            };

            // C0. 演练关快捷钮与随用随教卡关闭钮：仅触屏态注册，避免手柄态「首次触屏只唤醒」时误触发
            if (overlayActive) {
                const quick = params.tutorialQuick;
                if (quick !== undefined) {
                    addZone("tutorial:reset", quick.reset);
                    addZone("tutorial:skip", quick.skip);
                }
                if (params.jitTipClose !== undefined) {
                    addZone("jit:dismiss", params.jitTipClose);
                }
            }

            // C1. 竖屏下屏 3×3 换弹大盘映射 + 重画/收起/备用弹包大按钮
            if (p.reloadOpen && isPortrait && overlayActive && deckHOv >= 168) {
                const wheel = params.reloadWheelLayout ?? { panelCenterX: 940, panelCenterY: 374, cellStep: 66 };
                const padX = Math.max(14, safeL + 12);
                const btnY = safeB + 32;
                const btnH = 38;
                const gridBot = btnY + btnH + 22;
                const gridTop = deckHOv - 20;
                const availH = Math.max(108, gridTop - gridBot);
                const step = Math.max(46, Math.min(72, Math.min((ovW - padX * 2 - 44) * 0.44, availH * 0.42)));
                const cx = ovW * 0.5;
                const cy = gridBot + availH * 0.5;
                const padHalf = step + 34;
                const padRect = Rect(cx - padHalf, cy - padHalf, padHalf * 2, padHalf * 2);
                portraitReloadPad = {
                    cx,
                    cy,
                    step,
                    wheelCx: wheel.panelCenterX,
                    wheelCy: wheel.panelCenterY,
                    wheelStep: wheel.cellStep,
                    rect: padRect,
                };
                this.portraitReloadPadVis = { cx, cy, step, rect: padRect, path: p.reloadPath.slice() };

                const hasAmmo = p.canUseAmmoPack();
                const gap = 8;
                const availW = ovW - padX * 2;
                const count = hasAmmo ? 3 : 2;
                const bw = (availW - gap * (count - 1)) / count;
                const rReset = Rect(padX, btnY, bw, btnH);
                const rCancel = Rect(padX + bw + gap, btnY, bw, btnH);
                rectZones.push({ id: "reload:reset", rect: rReset });
                rectZones.push({ id: "reload:cancel", rect: rCancel });
                this.portraitModalPills.push({ id: "reload:reset", rect: rReset, label: "重画", accent: "rouge", highlighted: p.reloadPath.length > 1 });
                this.portraitModalPills.push({ id: "reload:cancel", rect: rCancel, label: "收起盘面", accent: "silk", highlighted: false });
                if (hasAmmo) {
                    const rAmmo = Rect(padX + (bw + gap) * 2, btnY, bw, btnH);
                    rectZones.push({ id: "reload:ammo", rect: rAmmo });
                    this.portraitModalPills.push({ id: "reload:ammo", rect: rAmmo, label: "弹包 ×" + p.run.inventory.ammo, accent: "amber", highlighted: true });
                }
            }

            // C2. 竖屏下屏安全工台卡片 + 确认打造 / 收起大按钮
            if (p.craftBench.active && isPortrait && overlayActive && deckHOv >= 168) {
                const padX = Math.max(12, safeL + 10);
                const gap = 8;
                const availW = ovW - padX * 2;
                const btnY = safeB + 32;
                const btnH = 40;
                const selIdx = params.craftSelectedIdx ?? 0;
                const count = CRAFT_RECIPES.length;
                if (count > 0) {
                    const cardW = (availW - gap * (count - 1)) / count;
                    const cardY = btnY + btnH + 12;
                    const cardH = Math.max(76, Math.min(138, deckHOv - cardY - 12));
                    const inv = p.run.inventory;
                    let ci = 0;
                    for (ci = 0; ci < count; ci++) {
                        const rec = CRAFT_RECIPES[ci];
                        const r = Rect(padX + ci * (cardW + gap), cardY, cardW, cardH);
                        rectZones.push({ id: "craft:card:" + ci, rect: r });
                        const crafted = p.run.story.craftedWeapon === rec.id;
                        const equipped = p.equippedWeapon === rec.id;
                        const miss = missingMaterials(inv, rec);
                        const canCraft = !crafted && p.run.story.craftedWeapon === "" && miss.length === 0;
                        const costParts: string[] = [];
                        if ((rec.cost.wood ?? 0) > 0) costParts.push("木 " + inv.wood + "/" + (rec.cost.wood ?? 0));
                        if ((rec.cost.bell ?? 0) > 0) costParts.push("铃 " + inv.bell + "/" + (rec.cost.bell ?? 0));
                        this.portraitCraftCards.push({
                            idx: ci,
                            rect: r,
                            title: rec.name,
                            sub: rec.enhancedEffect === "light" ? "增强 · 灯纹穿透" : "增强 · 铃纹回声",
                            cost: costParts.join("  "),
                            selected: ci === selIdx,
                            canCraft,
                            crafted,
                            equipped,
                        });
                    }
                    const selRec = CRAFT_RECIPES[Math.max(0, Math.min(count - 1, selIdx))];
                    const selCrafted = p.run.story.craftedWeapon === selRec.id;
                    const selEquipped = p.equippedWeapon === selRec.id;
                    const selCanCraft = !selCrafted && p.run.story.craftedWeapon === "" && missingMaterials(inv, selRec).length === 0;
                    const confirmW = availW * 0.62;
                    const closeW = availW - confirmW - gap;
                    const rConf = Rect(padX, btnY, confirmW, btnH);
                    const rClose = Rect(padX + confirmW + gap, btnY, closeW, btnH);
                    rectZones.push({ id: "craft:confirm", rect: rConf });
                    rectZones.push({ id: "craft:close", rect: rClose });
                    const confLabel = selEquipped
                        ? "已佩此铳"
                        : (selCrafted ? ("改佩 · " + selRec.name) : (selCanCraft ? ("确认打造 · " + selRec.name) : "材料不足"));
                    this.portraitModalPills.push({
                        id: "craft:confirm",
                        rect: rConf,
                        label: confLabel,
                        accent: selCanCraft || (selCrafted && !selEquipped) ? "amber" : "silk",
                        highlighted: selCanCraft || (selCrafted && !selEquipped),
                    });
                    this.portraitModalPills.push({
                        id: "craft:close",
                        rect: rClose,
                        label: "收起工台",
                        accent: "silk",
                        highlighted: false,
                    });
                }
            }

            // C3. 非换弹/非工台局内热区（札记 / 折戟小结 / 选筹木简 + 竖屏下屏承载）
            if (!p.reloadOpen && !p.craftBench.active) {
                if (!p.escortFailed && !params.ledgerOpen && params.ledgerBox && params.ledgerBox.width > 0) {
                    addZone("ledger:toggle", params.ledgerBox);
                }
                if (!p.escortFailed && !params.ledgerOpen && p.getStoryTalentOffers().length > 0
                    && params.talentToggleBox && params.talentToggleBox.width > 0) {
                    addZone("talent:toggle", params.talentToggleBox);
                }
                if (params.escortDeathBoxes) {
                    addZone("escort:retry", params.escortDeathBoxes.retry);
                    addZone("escort:title", params.escortDeathBoxes.title);
                }
                for (let i = 0; i < params.storyTalentBoxes.length; i++) {
                    addZone("talent:" + i, params.storyTalentBoxes[i]);
                }
                if (isPortrait && overlayActive && deckHOv >= 160) {
                    const padX = Math.max(12, safeL + 10);
                    const gap = 8;
                    const availW = ovW - padX * 2;
                    if (params.ledgerOpen) {
                        const bw = Math.min(240, availW);
                        const bh = 44;
                        const rClose = Rect((ovW - bw) * 0.5, safeB + Math.max(54, deckHOv * 0.42 - bh * 0.5), bw, bh);
                        rectZones.push({ id: "ledger:close", rect: rClose });
                        this.portraitModalPills.push({ id: "ledger:close", rect: rClose, label: "合卷返回", accent: "rouge", highlighted: true });
                    } else if (p.escortFailed) {
                        const bw = (availW - gap) * 0.5;
                        const bh = 46;
                        const by = safeB + Math.max(54, deckHOv * 0.42 - bh * 0.5);
                        const rRetry = Rect(padX, by, bw, bh);
                        const rTitle = Rect(padX + bw + gap, by, bw, bh);
                        rectZones.push({ id: "escort:retry", rect: rRetry });
                        rectZones.push({ id: "escort:title", rect: rTitle });
                        this.portraitModalPills.push({ id: "escort:retry", rect: rRetry, label: "重整再赴", accent: "amber", highlighted: true });
                        this.portraitModalPills.push({ id: "escort:title", rect: rTitle, label: "返回标题", accent: "silk", highlighted: false });
                    } else if (deckHOv >= 180) {
                        const offers = p.getStoryTalentOffers();
                        const count = Math.min(offers.length, params.storyTalentBoxes.length);
                        if (count > 0) {
                            const tall = p.talentModalActive;
                            const cardW = (availW - gap * (count - 1)) / count;
                            const togH = tall ? 36 : 0;
                            const cardH = tall ? Math.max(92, Math.min(148, deckHOv - safeB - togH - 54)) : 48;
                            const cardY = deckHOv - cardH - 10;
                            for (let ti = 0; ti < count; ti++) {
                                const r = Rect(padX + ti * (cardW + gap), cardY, cardW, cardH);
                                rectZones.push({ id: "talent:" + ti, rect: r });
                                this.portraitTalentCards.push({ slot: ti, id: offers[ti], rect: r, tall });
                            }
                            if (tall) {
                                const tw = Math.min(168, availW * 0.54);
                                const rTog = Rect((ovW - tw) * 0.5, Math.max(safeB + 30, cardY - togH - 10), tw, togH);
                                rectZones.push({ id: "talent:toggle", rect: rTog });
                                this.portraitModalPills.push({ id: "talent:toggle", rect: rTog, label: "收束看地形", accent: "silk", highlighted: false });
                            }
                        }
                    }
                }
            }
        }
        if (isPlayMode && p !== undefined && !modal && !cutsceneBlocking) {
            prompt = deriveWorldPrompt(p);
            if (prompt !== undefined && prompt.keyTag.indexOf("E") >= 0 && params.cam !== undefined
                && params.assistHintsEnabled) {
                const keyW = Math.max(24, visualTextWidth(prompt.keyTag, 15) + 16);
                const labelW = visualTextWidth(prompt.label, 15);
                const pillW = keyW + labelW + 24;
                const padX = Math.max(115, pillW * 0.5 + 24);
                const point = params.cam.worldToScreen(prompt.x, prompt.y);
                const sxUi = Math.max(padX + vp.safeUi.left, Math.min(vp.uiW - padX - vp.safeUi.right, point.x / vp.uiScale));
                const syUi = Math.max(96 + vp.safeUi.bottom, Math.min(vp.uiH - 110 - vp.safeUi.top, point.y / vp.uiScale));
                const vx = vp.stageX + (sxUi - pillW * 0.5 - 12) * vp.uiScale;
                const vy = vp.stageY + (syUi - 22) * vp.uiScale;
                rectZones.push({
                    id: "worldPrompt",
                    rect: Rect(
                        vx / overlayScale,
                        vy / overlayScale,
                        ((pillW + 24) * vp.uiScale) / overlayScale,
                        (44 * vp.uiScale) / overlayScale,
                    ),
                });
            }
        }

        if (isPlayMode && p !== undefined && !p.paused && !modal && params.modeLocked === true && !overlayActive
            && params.hudPauseBox !== undefined && params.hudPauseBox.width > 0) {
            const b = params.hudPauseBox;
            rectZones.push({
                id: "emergencyPause",
                rect: Rect(
                    (vp.stageX + b.x * vp.uiScale) / overlayScale,
                    (vp.stageY + b.y * vp.uiScale) / overlayScale,
                    b.width * vp.uiScale / overlayScale,
                    b.height * vp.uiScale / overlayScale,
                ),
            });
        }

        if (isPlayMode && p !== undefined && !p.paused && overlayActive && !isPortrait
            && p.room.key === "tower" && p.phase === "tower-end" && p.towerEndReady()) {
            const cx = ovW * 0.5;
            const cy = botMatteOv - safeB >= 56
                ? safeB + (botMatteOv - safeB) * 0.5
                : (botMatteOv > 2 ? Math.max(safeB + 46, stageBotOv + 46) : (safeB + 46));
            buttons.push({
                id: "nav_confirm",
                x: cx,
                y: cy,
                r: 26,
                shape: "pill",
                rect: Rect(cx - 88, cy - 22, 176, 44),
                label: "继续 · 归程",
                accent: "amber",
                active: false,
                highlighted: true,
                progress: 0,
                dimmed: false,
            });
        }

        // D. 局内双线动作按钮
        if (overlayActive && gameplayActive && p !== undefined && !modal && !cutsceneBlocking) {
            const interactMeta = deriveInteractActionMeta(p, prompt ?? deriveWorldPrompt(p), cartNearby, router.cartGripLatched);
            const nearLedge = isNearLowLedgeForButton(p);

            if (isPortrait && pDel !== undefined && pGeom !== undefined) {
                bottleCancelCenter = pDel.pushActionButtons(
                    buttons, vp, ovW, safeR, safeB, pGeom, sc,
                    p, isPlayMode, canBottleAim, nearLedge, interactMeta, router,
                );
                if (!p.childMode && !peacefulRoom && !gateWait) {
                    const tac = p.getTacticalItemAction();
                    if (tac !== undefined) {
                        const u = pGeom.unitPortrait * sc;
                        const pw = Math.round(76 * u);
                        const ph = Math.round(32 * u);
                        const rightX = ovW - safeR - Math.round(64 * u);
                        const bottomY = Math.max(safeB + Math.round(68 * u), deckHOv * 0.36);
                        const tx = rightX - Math.round(166 * u);
                        const ty = bottomY + Math.round(56 * u);
                        const tr = Rect(tx - pw * 0.5, ty - ph * 0.5, pw, ph);
                        rectZones.push({ id: "tactical:use", rect: tr });
                        this.tacticalPill = {
                            rect: tr,
                            label: tac.label + (tac.count > 0 ? ("×" + tac.count) : ""),
                            accent: tac.kind === "ammo" || tac.kind === "shield" ? "rouge" : "amber",
                        };
                    }
                }
            } else {
                const rightX = rightMatteOv > 24
                    ? Math.min(ovW - safeR - 72 * sc, Math.max(ovW - safeR - 92 * sc, stageRightOv + rightMatteOv * 0.35))
                    : (ovW - safeR - 92 * sc);
                const bottomY = botMatteOv > 2
                    ? Math.max(safeB + 96 * sc, stageBotOv + 56 * sc)
                    : (safeB + 110 * sc);
                bottleCancelCenter = { x: rightX - 186 * sc, y: bottomY + 126 * sc, r: 42 * sc };
                fireCancelCenter = { x: rightX - 196 * sc, y: bottomY + 136 * sc, r: 38 * sc };
                const fireVis = router.getFireStickVisual();
                const inLowCeiling = isInLowArch(p);

                if (gateWait) {
                    const gateBtnY = botMatteOv - safeB >= 112 * sc
                        ? safeB + (botMatteOv - safeB) * 0.5
                        : (botMatteOv > 2 ? Math.max(safeB + 82 * sc, stageBotOv + 72 * sc) : (safeB + 82 * sc));
                    buttons.push({
                        id: "interact",
                        x: ovW * 0.5,
                        y: gateBtnY,
                        r: 50 * sc,
                        label: interactMeta.label,
                        subLabel: interactMeta.subLabel !== "" ? interactMeta.subLabel : "按住不放",
                        accent: "amber",
                        active: router.isButtonHeld("interact"),
                        highlighted: true,
                        progress: interactMeta.progress,
                        dimmed: false,
                    });
                } else if (!p.childMode) {
                    if (!peacefulRoom) {
                        buttons.push({
                            id: "fire",
                            x: rightX,
                            y: bottomY + 12 * sc,
                            r: 44 * sc,
                            label: fireVis.dragging ? (fireVis.cancelHover ? "松手取消" : "松手射") : "开火",
                            subLabel: fireVis.dragging ? "" : "拖瞄",
                            accent: "rouge",
                            active: router.isButtonHeld("fire"),
                            highlighted: p.reloadPendingEffect !== "",
                            progress: 0,
                            dimmed: p.gripping,
                        });
                    }
                    if (!peacefulRoom || p.phase !== "tower-end") {
                        buttons.push({
                            id: "jump",
                            x: peacefulRoom ? rightX : (rightX - 118 * sc),
                            y: peacefulRoom ? (bottomY + 10 * sc) : (bottomY - 12 * sc),
                            r: 33 * sc,
                            label: nearLedge ? "翻越" : (peacefulRoom ? "跳跃" : "翻滚"),
                            accent: "cyan",
                            active: router.isButtonHeld("jump"),
                            highlighted: nearLedge,
                            progress: 0,
                            dimmed: p.gripping,
                        });
                    }
                    if (!peacefulRoom) {
                        buttons.push({
                            id: "cover",
                            x: rightX - 122 * sc,
                            y: bottomY + 92 * sc,
                            r: 31 * sc,
                            label: router.coverToggled ? "离掩" : "掩体",
                            accent: "cyan",
                            active: router.coverToggled,
                            highlighted: p.coverNear && !router.coverToggled,
                            progress: 0,
                            dimmed: !p.coverNear && !router.coverToggled,
                        });
                    }
                    buttons.push({
                        id: "interact",
                        x: rightX - 8 * sc,
                        y: bottomY + 126 * sc,
                        r: 36 * sc,
                        label: interactMeta.label,
                        subLabel: interactMeta.subLabel,
                        accent: interactMeta.urgent ? "rouge" : "amber",
                        active: router.isButtonHeld("interact"),
                        highlighted: interactMeta.available,
                        progress: interactMeta.progress,
                        dimmed: !interactMeta.available,
                    });
                    if (isPlayMode && !peacefulRoom && p.room.campaign?.reloadPuzzle === true
                        && p.reloadPendingEffect === "" && !p.reloadOpen) {
                        buttons.push({
                            id: "flare",
                            x: rightX - 208 * sc,
                            y: bottomY + 10 * sc,
                            r: 28 * sc,
                            label: "换弹",
                            accent: "amber",
                            active: false,
                            highlighted: false,
                            progress: 0,
                            dimmed: p.gripping,
                        });
                    }
                    if (isPlayMode && p.archive.artifactOwned) {
                        const eq = p.equippedWeapon === "time_shuttler";
                        const aw = 68 * sc;
                        const ah = 34 * sc;
                        const ax = rightX - 206 * sc;
                        const ay = bottomY + 92 * sc;
                        buttons.push({
                            id: "artifact",
                            x: ax,
                            y: ay,
                            r: 24 * sc,
                            shape: "pill",
                            rect: Rect(ax - aw * 0.5, ay - ah * 0.5, aw, ah),
                            label: eq ? "收器" : "穿梭",
                            accent: "amber",
                            active: eq,
                            highlighted: eq,
                            progress: 0,
                            dimmed: false,
                        });
                    }
                    // 随身战备情境快捷钮（独立于 E 交互，仅在持有木楔/残盾/弹包/号牌且可用时浮现）
                    if (isPlayMode && !peacefulRoom) {
                        const tac = p.getTacticalItemAction();
                        if (tac !== undefined) {
                            const tw = 86 * sc;
                            const th = 36 * sc;
                            const tx = rightX - 206 * sc;
                            const ty = bottomY + 138 * sc;
                            const tr = Rect(tx - tw * 0.5, ty - th * 0.5, tw, th);
                            rectZones.push({ id: "tactical:use", rect: tr });
                            this.tacticalPill = {
                                rect: tr,
                                label: tac.label + (tac.count > 0 ? ("×" + tac.count) : ""),
                                accent: tac.kind === "ammo" || tac.kind === "shield" ? "rouge" : "amber",
                            };
                        }
                    }
                } else {
                    buttons.push({
                        id: "jump",
                        x: rightX,
                        y: bottomY + 12 * sc,
                        r: 38 * sc,
                        label: "跳跃",
                        accent: "amber",
                        active: router.isButtonHeld("jump"),
                        highlighted: false,
                        progress: 0,
                        dimmed: p.gripping || inLowCeiling,
                    });
                    buttons.push({
                        id: "crouch",
                        x: rightX - 110 * sc,
                        y: bottomY - 8 * sc,
                        r: 34 * sc,
                        label: router.crouchToggled ? "起身" : "蹲伏",
                        accent: "emerald",
                        active: router.crouchToggled || p.player.crouch,
                        highlighted: (p.scavChase && !p.player.crouch) || (router.crouchToggled && !inLowCeiling),
                        progress: 0,
                        dimmed: false,
                    });
                    buttons.push({
                        id: "cover",
                        x: rightX - 202 * sc,
                        y: bottomY - 14 * sc,
                        r: 29 * sc,
                        label: router.slowToggled ? "常步" : "轻步",
                        accent: "silk",
                        active: router.slowToggled,
                        highlighted: false,
                        progress: 0,
                        dimmed: false,
                    });
                    buttons.push({
                        id: "interact",
                        x: rightX - 10 * sc,
                        y: bottomY + 118 * sc,
                        r: 36 * sc,
                        label: interactMeta.label,
                        subLabel: interactMeta.subLabel,
                        accent: interactMeta.urgent ? "rouge" : "amber",
                        active: router.isButtonHeld("interact"),
                        highlighted: interactMeta.available,
                        progress: interactMeta.progress,
                        dimmed: !interactMeta.available,
                    });
                    if (canBottleAim) {
                        buttons.push({
                            id: "bottle",
                            x: rightX - 116 * sc,
                            y: bottomY + 98 * sc,
                            r: 38 * sc,
                            label: "投瓶",
                            subLabel: "拖瞄",
                            accent: "amber",
                            active: router.isButtonHeld("bottle"),
                            highlighted: true,
                            progress: Math.min(1, p.aimHold / 0.12),
                            dimmed: false,
                        });
                    }
                }
            }
        }

        // E. 优先复用调用方单次采集的敌兵目标，避免双算；仅在开启磁吸且可射击时采集
        let enemyTargets: AimTargetCandidate[];
        if (params.enemyTargets !== undefined) {
            enemyTargets = params.enemyTargets;
        } else if (canShoot && router.settings.aimAssist && p !== undefined) {
            enemyTargets = collectAimTargets(p, params.cam, vp.stageW, vp.stageH);
        } else {
            enemyTargets = [];
        }

        const muzzle = p !== undefined ? projectMuzzle(p, params.cam) : undefined;
        const playerScreenX = muzzle?.x ?? vp.stageW * 0.5;
        const playerScreenY = muzzle?.y ?? vp.stageH * 0.38;

        const ctx: TouchFrameContext = {
            viewport: vp,
            overlayScale,
            overlayActive,
            activeInputMode: params.activeInputMode ?? "touch",
            modeLocked: params.modeLocked === true,
            inMenuScreen: params.inMenuScreen === true,
            allowAutoGameplayTouch: params.allowAutoGameplayTouch,
            allowMouseOnOverlay: params.allowMouseOnOverlay,
            modal,
            gameplayActive,
            cutsceneBlocking,
            childMode: p !== undefined && p.childMode,
            allowDepth,
            canShoot,
            canBottleAim,
            cartNearby,
            cartGripping: p !== undefined && p.gripping,
            cartUsesToggle: p !== undefined && p.room.key === "c2-granary",
            coverNear: p !== undefined && p.coverNear,
            playerRolling: p !== undefined && p.player.rollT > 0,
            inLowArch: p !== undefined && isInLowArch(p),
            inTowerEnd: isPlayMode && p !== undefined && p.room.key === "tower" && p.phase === "tower-end",
            playerFacing: p !== undefined ? p.player.facing : 1,
            playerScreenX,
            playerScreenY,
            enemyTargets,
            stickZoneMaxX,
            stickZoneMaxY,
            stickDefaultX,
            stickDefaultY,
            stickMaxR,
            stickFixedOrigin: isPortrait,
            buttons,
            rectZones,
            bottleCancelCenter,
            fireCancelCenter,
            portraitReloadPad,
        };

        this.lastContext = ctx;
        router.setFrameContext(ctx, params.dt);
        return ctx;
    }

    render(router: TouchRouter): void {
        const ctx = this.lastContext;
        const pDel = this.portraitDelegate;
        const portraitVisible = pDel !== undefined && ctx !== undefined && ctx.viewport.isPortrait;
        const visible = ctx !== undefined && (ctx.overlayActive || portraitVisible);

        if (!visible) {
            if (!this.hasDrawn) {
                return;
            }
            this.deckDraw?.clear();
            this.padDraw.clear();
            this.padInkDraw.clear();
            this.padGlow.clear();
            this.padArt.beginFrame();
            this.padArt.endFrame();
            this.texts.hideAll();
            this.hasDrawn = false;
            return;
        }

        this.hasDrawn = true;
        this.deckDraw?.clear();
        this.padDraw.clear();
        this.padInkDraw.clear();
        this.padGlow.clear();
        this.padArt.beginFrame();
        this.texts.beginFrame();

        const vp = ctx.viewport;
        const sc = Math.max(0.25, ctx.overlayScale);
        this.overlayRoot.scaleX = sc;
        this.overlayRoot.scaleY = sc;

        const ovW = vp.fullW / sc;
        const ovH = vp.fullH / sc;
        const baseAlpha = router.settings.touchOpacity;

        if (portraitVisible && pDel !== undefined && this.deckDraw !== undefined) {
            pDel.drawFrame(this.deckDraw, this.padInkDraw, this.texts, ctx, this.lastPlay, ovW, ovH);
        }

        if (!ctx.overlayActive) {
            this.padArt.endFrame();
            this.texts.endFrame();
            return;
        }

        // 仅在竖屏且读满 8 秒后于下屏显示归程提示（横屏由底部「继续 · 归程」胶囊钮承载，避免叠字与过早提示）
        if (portraitVisible && ctx.cutsceneBlocking && ctx.inTowerEnd && !ctx.modal
            && this.lastPlay !== undefined && this.lastPlay.towerEndReady()) {
            const deckTopPx = vp.portraitUi && vp.controlDeckTop > 0 ? vp.controlDeckTop : vp.deckH;
            const rx = ovW * 0.5;
            const ry = Math.max(vp.safe.bottom / sc + 54, (deckTopPx / sc) * 0.5);
            drawSilkVeil(this.padDraw, this.padArt, "touch_restart_veil", rx, ry, 230, 36, PALETTE.inkWash, 0.78 * baseAlpha, 1);
            drawHairline(this.padInkDraw, this.padArt, "touch_restart_line", rx, ry + 16, 180, PALETTE.amber, 0.52 * baseAlpha, true, 2);
            this.texts.put("xs", "轻触屏幕再次启程", rx, ry, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 1.6, 0.94, 0.08);
        }

        if (ctx.gameplayActive && !ctx.modal && !ctx.cutsceneBlocking && ctx.stickZoneMaxX > 0) {
            this.drawStick(router, ctx, baseAlpha);
        }

        this.drawPortraitStoryTalentCards(baseAlpha);
        this.drawPortraitReloadPad(baseAlpha);
        this.drawPortraitCraftCards(baseAlpha);
        this.drawPortraitModalPills(baseAlpha);
        this.drawTacticalPill(baseAlpha);
        this.drawButtons(router, ctx, baseAlpha);

        const bottleDrag = router.getBottleDragVisual();
        const fireDrag = router.getFireStickVisual();
        const showCancel = bottleDrag.active || fireDrag.dragging || fireDrag.stageAiming;
        if (showCancel) {
            const cx = bottleDrag.active ? bottleDrag.cancelX : fireDrag.cancelX;
            const cy = bottleDrag.active ? bottleDrag.cancelY : fireDrag.cancelY;
            const cr = bottleDrag.active ? bottleDrag.cancelR : fireDrag.cancelR;
            const hot = bottleDrag.active ? bottleDrag.cancelHover : fireDrag.cancelHover;
            fillCirclePoly(
                this.padDraw,
                cx,
                cy,
                cr,
                toColor(hot ? PALETTE.crimsonDeep : PALETTE.inkWash, hot ? 225 : 175),
                0,
                undefined,
                22,
            );
            drawRingArc(this.padInkDraw, cx, cy, cr, 0, TWO_PI, hot ? 2.2 : 1.3, toColor(hot ? PALETTE.crimsonCore : PALETTE.rouge, hot ? 245 : 185), 22);
            this.texts.put("xs", hot ? "松手取消" : "拖此取消", cx, cy, toColor(hot ? PALETTE.crimsonCore : PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 0.8, 0.96, 0.08);
        }

        this.padArt.endFrame();
        this.texts.endFrame();
    }

    private drawStick(router: TouchRouter, ctx: TouchFrameContext, baseAlpha: number): void {
        const stick = router.getStickVisual();
        const stickAlpha = stick.active
            ? Math.min(1, baseAlpha + 0.16)
            : (ctx.viewport.isPortrait ? Math.min(0.95, baseAlpha * 0.92) : baseAlpha * 0.72);
        const ringCol = stick.active ? PALETTE.textBright : PALETTE.silkDim;

        fillCirclePoly(
            this.padDraw,
            stick.originX,
            stick.originY,
            stick.radius,
            toColor(PALETTE.inkWash, (stick.active ? 118 : 78) * stickAlpha),
            0,
            undefined,
            28,
        );
        drawRingArc(this.padInkDraw, stick.originX, stick.originY, stick.radius, 0, TWO_PI, stick.active ? 1.5 : 1.0, toColor(ringCol, 168 * stickAlpha), 28);

        if (stick.allowDepth) {
            const dOff = stick.radius - 10;
            this.padInkDraw.drawDot(Vec2(stick.originX, stick.originY + dOff), 2.1, toColor(PALETTE.cyan, 155 * stickAlpha));
            this.padInkDraw.drawDot(Vec2(stick.originX, stick.originY - dOff), 2.1, toColor(PALETTE.cyan, 155 * stickAlpha));
            this.padInkDraw.drawDot(Vec2(stick.originX - dOff, stick.originY), 2.1, toColor(PALETTE.silkLine, 145 * stickAlpha));
            this.padInkDraw.drawDot(Vec2(stick.originX + dOff, stick.originY), 2.1, toColor(PALETTE.silkLine, 145 * stickAlpha));
        }
        if (ctx.childMode) {
            drawRingArc(
                this.padInkDraw,
                stick.originX,
                stick.originY,
                stick.radius * 0.64,
                0,
                TWO_PI,
                0.95,
                toColor(stick.slowZone ? PALETTE.emerald : PALETTE.silkDim, (stick.slowZone ? 220 : 105) * stickAlpha),
                20,
            );
        }

        const knobR = Math.max(16, stick.radius * 0.36);
        const knobAccent = stick.slowZone ? PALETTE.emerald : (ctx.childMode ? PALETTE.amber : PALETTE.cyan);
        if (stick.active) {
            fillRadialGlow(this.padGlow, stick.knobX, stick.knobY, knobR * 1.45, knobR * 1.45, toColor(knobAccent, 48 * stickAlpha), Color(0, 0, 0, 0), 12);
        }
        fillCirclePoly(
            this.padDraw,
            stick.knobX,
            stick.knobY,
            knobR,
            toColor(PALETTE.panelBgDeep, (stick.active ? 215 : 155) * stickAlpha),
            1.3,
            toColor(stick.active ? knobAccent : PALETTE.silkLine, 210 * stickAlpha),
            22,
        );
        drawBlossomDot(this.padInkDraw, this.padArt, "touch_stick_dot", stick.knobX, stick.knobY, stick.active ? 11 : 7, knobAccent, 0.85 * stickAlpha, 4);
        if (stick.slowZone) {
            this.texts.put("xs", "轻步", stick.originX, stick.originY + stick.radius + 14, toColor(PALETTE.emerald), 0.5, 0.5, TextAlign.Center, 1.0, 0.90, 0.08);
        }
    }

    private drawButtons(router: TouchRouter, ctx: TouchFrameContext, baseAlpha: number): void {
        const bottleDrag = router.getBottleDragVisual();
        const fireStick = router.getFireStickVisual();
        const fontKind = ctx.viewport.isPortrait ? "xs" : "sm";

        let i = 0;
        for (i = 0; i < ctx.buttons.length; i++) {
            const b = ctx.buttons[i];
            let bAlpha = baseAlpha * (b.dimmed ? 0.42 : (b.active || b.highlighted ? 1.0 : 0.84));
            if (bottleDrag.active && b.id !== "bottle" && b.shape !== "pill") {
                bAlpha *= 0.25;
            }
            const col = accentPalette(b.accent);
            const core = accentCore(b.accent);
            const breathe = b.highlighted ? (0.86 + 0.14 * Math.sin(this.time * 4.2)) : 1;

            if (b.shape === "pill" && b.rect !== undefined) {
                const r = b.rect;
                const fillCol = b.active
                    ? toColor(col, 110 * bAlpha)
                    : toColor(PALETTE.inkWash, 175 * bAlpha);
                this.padDraw.drawRoundedRect(
                    r,
                    6,
                    fillCol,
                    b.active ? 1.4 : 1.0,
                    toColor(b.active || b.highlighted ? col : PALETTE.silkLine, 200 * bAlpha),
                );
                if (b.id === "pause" && !ctx.viewport.isPortrait) {
                    const icX = r.x + 22;
                    const icY = r.y + r.height * 0.5;
                    drawRingArc(this.padInkDraw, icX, icY, 9, 0, TWO_PI, 1.0, toColor(PALETTE.silkLine, 175 * bAlpha), 16);
                    this.padInkDraw.drawSegment(Vec2(icX - 2.6, icY - 3.6), Vec2(icX - 2.6, icY + 3.6), 1.5, toColor(PALETTE.textBright, 225 * bAlpha));
                    this.padInkDraw.drawSegment(Vec2(icX + 2.6, icY - 3.6), Vec2(icX + 2.6, icY + 3.6), 1.5, toColor(PALETTE.textBright, 225 * bAlpha));
                    this.texts.put("xs", b.label, r.x + r.width * 0.5 + 10, icY, toColor(PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 1.0, 0.94 * bAlpha, 0.08);
                } else {
                    if (b.toggle && b.active) {
                        drawDiamond(this.padInkDraw, r.x + 11, r.y + r.height * 0.5, 3.8, 3.8, toColor(col, 235));
                    }
                    this.texts.put(
                        "xs",
                        b.label,
                        r.x + r.width * 0.5 + (b.toggle && b.active ? 4 : 0),
                        r.y + r.height * 0.5,
                        toColor(b.active ? core : PALETTE.textBright),
                        0.5,
                        0.5,
                        TextAlign.Center,
                        0.6,
                        Math.min(1, bAlpha + 0.08),
                        0.08,
                    );
                }
                continue;
            }

            if (b.active || b.highlighted) {
                fillRadialGlow(
                    this.padGlow,
                    b.x,
                    b.y,
                    b.r * 1.38,
                    b.r * 1.38,
                    toColor(col, (b.active ? 64 : 36) * bAlpha * breathe),
                    Color(col.r, col.g, col.b, 0),
                    12,
                );
            }

            fillCirclePoly(
                this.padDraw,
                b.x,
                b.y,
                b.r,
                toColor(b.active ? PALETTE.inkWarm : PALETTE.inkWash, (b.active ? 195 : 142) * bAlpha),
                0,
                undefined,
                24,
            );
            drawRingArc(
                this.padInkDraw,
                b.x,
                b.y,
                b.r,
                0,
                TWO_PI,
                b.active ? 2.0 : (b.highlighted ? 1.5 : 1.05),
                toColor(b.active || b.highlighted ? col : PALETTE.silkDim, (b.active ? 235 : 185) * bAlpha),
                24,
            );
            drawRingArc(
                this.padInkDraw,
                b.x,
                b.y,
                b.r - 4.2,
                0,
                TWO_PI,
                0.7,
                toColor(PALETTE.silkLine, (b.active ? 110 : 52) * bAlpha),
                20,
            );

            if (b.progress > 0.02) {
                drawRingArc(
                    this.padInkDraw,
                    b.x,
                    b.y,
                    b.r + 4,
                    HALF_PI,
                    -TWO_PI * Math.min(1, b.progress),
                    2.6,
                    toColor(PALETTE.amberCore, 240),
                    28,
                );
            }

            const hasSub = b.subLabel !== undefined && b.subLabel !== "";
            this.texts.put(
                fontKind,
                b.label,
                b.x,
                hasSub ? b.y + 6 : b.y,
                toColor(b.active ? core : (b.dimmed ? PALETTE.textDim : PALETTE.textBright)),
                0.5,
                0.5,
                TextAlign.Center,
                0.6,
                bAlpha,
                0.08,
            );
            if (hasSub && b.subLabel !== undefined) {
                this.texts.put(
                    "xs",
                    b.subLabel,
                    b.x,
                    b.y - (ctx.viewport.isPortrait ? 11 : 14),
                    toColor(b.active ? core : PALETTE.textDim),
                    0.5,
                    0.5,
                    TextAlign.Center,
                    0.4,
                    bAlpha * 0.85,
                    0.06,
                );
            }

            if (b.id === "fire" && fireStick.active && fireStick.dragging) {
                this.padInkDraw.drawSegment(Vec2(fireStick.originX, fireStick.originY), Vec2(fireStick.knobX, fireStick.knobY), 1.4, toColor(PALETTE.rouge, 190));
                fillCirclePoly(this.padDraw, fireStick.knobX, fireStick.knobY, 12, toColor(PALETTE.rouge, 210), 1.2, toColor(PALETTE.crimsonCore, 240), 16);
            }
        }
    }

    private drawPortraitStoryTalentCards(alpha: number): void {
        let i = 0;
        for (i = 0; i < this.portraitTalentCards.length; i++) {
            const card = this.portraitTalentCards[i];
            const meta = resolveTalentVisual(card.id);
            const catalog = (TALENT_CATALOG as Record<string, { shortDesc?: string } | undefined>)[card.id];
            const r = card.rect;
            const cx = r.x + r.width * 0.5;
            const cy = r.y + r.height * 0.5;
            this.padDraw.drawRoundedRect(
                r,
                6,
                toColor(PALETTE.panelBgDeep, Math.round(236 * alpha)),
                1.3,
                toColor(meta.accent, Math.round(220 * alpha)),
            );
            if (card.tall) {
                const topY = r.y + r.height - 20;
                drawTalentGlyph(this.padInkDraw, r.x + 17, topY, 8.5, card.id, meta.accent, Math.min(1, alpha + 0.1), meta.accentCore);
                this.texts.put(
                    "xs",
                    meta.title + "·" + meta.category,
                    r.x + 30,
                    topY,
                    toColor(PALETTE.textBright),
                    0,
                    0.5,
                    TextAlign.Left,
                    0.4,
                    Math.min(1, alpha + 0.14),
                    0.06,
                );
                const desc = catalog?.shortDesc ?? (talentNames[card.id as Talent] ?? "行军备策");
                this.texts.put(
                    "xs",
                    desc,
                    cx,
                    cy + 2,
                    toColor(meta.accentCore),
                    0.5,
                    0.5,
                    TextAlign.Center,
                    0.2,
                    Math.min(1, alpha + 0.1),
                    0.05,
                );
                this.texts.put(
                    "xs",
                    "轻触落印",
                    cx,
                    r.y + 16,
                    toColor(PALETTE.amberCore),
                    0.5,
                    0.5,
                    TextAlign.Center,
                    0.6,
                    Math.min(1, alpha + 0.12),
                    0.06,
                );
            } else {
                drawTalentGlyph(this.padInkDraw, r.x + 17, cy, 8.5, card.id, meta.accent, Math.min(1, alpha + 0.1), meta.accentCore);
                this.texts.put(
                    "xs",
                    meta.title + " · 落印",
                    r.x + 31,
                    cy,
                    toColor(meta.accentCore),
                    0,
                    0.5,
                    TextAlign.Left,
                    0.4,
                    Math.min(1, alpha + 0.12),
                    0.08,
                );
            }
        }
    }

    private drawPortraitReloadPad(alpha: number): void {
        const pad = this.portraitReloadPadVis;
        if (pad === undefined) return;
        this.padDraw.drawRoundedRect(
            pad.rect,
            10,
            toColor(PALETTE.inkWash, Math.round(218 * alpha)),
            1.2,
            toColor(PALETTE.amberDim, Math.round(190 * alpha)),
        );
        const nodePos = (idx: number): { x: number; y: number } => {
            const col = idx % 3;
            const row = Math.floor(idx / 3);
            return { x: pad.cx + (col - 1) * pad.step, y: pad.cy + (row - 1) * pad.step };
        };
        let i = 0;
        for (i = 0; i < 3; i++) {
            const hA = nodePos(i * 3);
            const hB = nodePos(i * 3 + 2);
            this.padInkDraw.drawSegment(Vec2(hA.x, hA.y), Vec2(hB.x, hB.y), 0.9, toColor(PALETTE.silkDim, 110 * alpha));
            const vA = nodePos(i);
            const vB = nodePos(6 + i);
            this.padInkDraw.drawSegment(Vec2(vA.x, vA.y), Vec2(vB.x, vB.y), 0.9, toColor(PALETTE.silkDim, 110 * alpha));
        }
        for (i = 0; i < pad.path.length - 1; i++) {
            const a = nodePos(pad.path[i]);
            const b = nodePos(pad.path[i + 1]);
            this.padInkDraw.drawSegment(Vec2(a.x, a.y), Vec2(b.x, b.y), 3.4, toColor(PALETTE.amberCore, 235 * alpha));
        }
        for (i = 0; i < 9; i++) {
            const pt = nodePos(i);
            const inPath = pad.path.indexOf(i) >= 0;
            const isStart = i === 0;
            const isTarget = i === 8;
            const isBell = i === 4;
            const isLamp = i === 2;
            const r = (isStart || isTarget || isBell || isLamp) ? 16 : 11;
            const col = isBell ? PALETTE.rouge : (isLamp ? PALETTE.amberCore : (isTarget ? PALETTE.cyanCore : PALETTE.textBright));
            fillCirclePoly(
                this.padDraw,
                pt.x,
                pt.y,
                r,
                toColor(inPath ? col : PALETTE.panelBgDeep, (inPath ? 215 : 180) * alpha),
                1.4,
                toColor(col, (inPath ? 245 : 170) * alpha),
                16,
            );
            const tag = isStart ? "起" : (isTarget ? "终" : (isBell ? "铃" : (isLamp ? "灯" : "")));
            if (tag !== "") {
                this.texts.put("xs", tag, pt.x, pt.y, toColor(inPath ? PALETTE.inkVoid : col), 0.5, 0.5, TextAlign.Center, 0.4, 0.96, 0.06);
            }
        }
    }

    private drawPortraitCraftCards(alpha: number): void {
        let i = 0;
        for (i = 0; i < this.portraitCraftCards.length; i++) {
            const c = this.portraitCraftCards[i];
            const r = c.rect;
            const cx = r.x + r.width * 0.5;
            const accent = c.selected ? PALETTE.amberCore : (c.canCraft ? PALETTE.cyan : PALETTE.silkDim);
            this.padDraw.drawRoundedRect(
                r,
                6,
                toColor(c.selected ? PALETTE.inkWarm : PALETTE.panelBgDeep, Math.round((c.selected ? 242 : 216) * alpha)),
                c.selected ? 1.8 : 1.0,
                toColor(accent, Math.round((c.selected ? 240 : 165) * alpha)),
            );
            this.texts.put("xs", c.title, cx, r.y + r.height - 18, toColor(PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 0.8, 0.96, 0.06);
            this.texts.put("xs", c.sub, cx, r.y + r.height * 0.5, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0.4, 0.90, 0.05);
            const foot = c.equipped ? "已佩" : (c.crafted ? "已制" : c.cost);
            this.texts.put("xs", foot, cx, r.y + 18, toColor(c.canCraft || c.crafted ? PALETTE.emerald : PALETTE.rouge), 0.5, 0.5, TextAlign.Center, 0.4, 0.92, 0.05);
        }
    }

    private drawPortraitModalPills(alpha: number): void {
        let i = 0;
        for (i = 0; i < this.portraitModalPills.length; i++) {
            const pill = this.portraitModalPills[i];
            const col = accentPalette(pill.accent);
            const core = accentCore(pill.accent);
            this.padDraw.drawRoundedRect(
                pill.rect,
                6,
                toColor(pill.highlighted ? col : PALETTE.inkWash, Math.round((pill.highlighted ? 168 : 206) * alpha)),
                pill.highlighted ? 1.4 : 1.0,
                toColor(pill.highlighted ? core : PALETTE.silkLine, Math.round(220 * alpha)),
            );
            this.texts.put(
                "xs",
                pill.label,
                pill.rect.x + pill.rect.width * 0.5,
                pill.rect.y + pill.rect.height * 0.5,
                toColor(pill.highlighted ? PALETTE.textBright : PALETTE.textMid),
                0.5,
                0.5,
                TextAlign.Center,
                0.8,
                0.96,
                0.06,
            );
        }
    }

    private drawTacticalPill(alpha: number): void {
        const pill = this.tacticalPill;
        if (pill === undefined) return;
        const col = accentPalette(pill.accent);
        const core = accentCore(pill.accent);
        this.padDraw.drawRoundedRect(
            pill.rect,
            7,
            toColor(col, Math.round(145 * alpha)),
            1.3,
            toColor(core, Math.round(230 * alpha)),
        );
        this.texts.put(
            "xs",
            pill.label,
            pill.rect.x + pill.rect.width * 0.5,
            pill.rect.y + pill.rect.height * 0.5,
            toColor(PALETTE.textBright),
            0.5,
            0.5,
            TextAlign.Center,
            0.8,
            Math.min(1, alpha + 0.14),
            0.06,
        );
    }

}
