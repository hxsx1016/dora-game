/**
 * 《向西守望》多指触控路由内核（仅安卓、安卓掌机与 Web 目标引入）。
 *
 * 优化特性：
 * - enableMouseCompat=false（安卓与掌机）：直接忽略鼠标合成事件，省去假鼠标保护窗与鼠标覆盖层分支；
 * - enablePortrait=false（掌机）：跳过竖屏掌机区坐标判定；
 * - enableMouseCompat=true + enablePortrait=true（Web）：保留完整桌面鼠标点按竖屏台与 250ms 假鼠标隔离。
 *
 * 注意：Windows 发行包不引入、不打包本模块。
 */

import { Node, Rect, Size, Touch, Vec2 } from "Dora";
import {
    AimTargetCandidate,
    pickSmartFireTarget,
    snapConeAim,
    snapPointAim,
} from "Script/watch/input/aim_assist";
import { nextInputEventSeq } from "Script/watch/input/input_seq";
import {
    ControlSettings,
    InputMode,
    TOUCH_OPACITY_STEPS,
    TOUCH_SCALE_STEPS,
    defaultControlSettings,
    nextStepValue,
    saveControlSettings,
} from "Script/watch/controls_config";
import {
    computeLandscapeSafeViewport,
    triggerMobileHaptics,
    viewToStage,
} from "Script/watch/platform_mobile";
import { StageViewport } from "Script/watch/target_types";

export type TouchButtonId =
    | "interact"
    | "jump"
    | "cover"
    | "crouch"
    | "fire"
    | "flare"
    | "bottle"
    | "artifact"
    | "pause"
    | "retry"
    | "mute"
    | "fullscreen"
    | "nav_up"
    | "nav_down"
    | "nav_left"
    | "nav_right"
    | "nav_confirm"
    | "nav_back";

export type TouchAccent = "cyan" | "amber" | "rouge" | "emerald" | "silk";

export interface TouchButtonSpec {
    id: TouchButtonId;
    x: number;
    y: number;
    r: number;
    label: string;
    subLabel?: string;
    accent: TouchAccent;
    active: boolean;
    highlighted: boolean;
    progress: number;
    dimmed: boolean;
    shape?: "circle" | "pill";
    toggle?: boolean;
    rect?: Rect.Type;
}

export interface TouchRectZone {
    id: string;
    rect: Rect.Type;
}

export interface TouchFrameContext {
    viewport: StageViewport;
    overlayScale: number;
    overlayActive: boolean;
    activeInputMode?: InputMode;
    /** 当前是否已锁定操作模式（modePref !== "auto"） */
    modeLocked?: boolean;
    /** 当前是否处于非局内菜单/暂停页（用于锁定态菜单逃生边界，严禁漏入局内弹窗） */
    inMenuScreen?: boolean;
    allowAutoGameplayTouch: boolean;
    allowMouseOnOverlay: boolean;
    modal: boolean;
    gameplayActive: boolean;
    cutsceneBlocking: boolean;
    childMode: boolean;
    allowDepth: boolean;
    canShoot: boolean;
    canBottleAim: boolean;
    cartNearby: boolean;
    cartGripping: boolean;
    cartUsesToggle: boolean;
    coverNear: boolean;
    playerRolling: boolean;
    inLowArch: boolean;
    inTowerEnd: boolean;
    playerFacing: number;
    playerScreenX: number;
    playerScreenY: number;
    enemyTargets: AimTargetCandidate[];
    stickZoneMaxX: number;
    stickZoneMaxY: number;
    stickDefaultX: number;
    stickDefaultY: number;
    stickMaxR: number;
    stickFixedOrigin: boolean;
    buttons: TouchButtonSpec[];
    rectZones: TouchRectZone[];
    bottleCancelCenter: { x: number; y: number; r: number };
    fireCancelCenter?: { x: number; y: number; r: number };
    portraitReloadPad?: {
        cx: number;
        cy: number;
        step: number;
        wheelCx: number;
        wheelCy: number;
        wheelStep: number;
        rect: Rect.Type;
    };
}

export interface TouchStickVisual {
    active: boolean;
    originX: number;
    originY: number;
    knobX: number;
    knobY: number;
    radius: number;
    slowZone: boolean;
    allowDepth: boolean;
}

export interface TouchFireStickVisual {
    active: boolean;
    dragging: boolean;
    stageAiming: boolean;
    originX: number;
    originY: number;
    knobX: number;
    knobY: number;
    radius: number;
    cancelHover: boolean;
    cancelX: number;
    cancelY: number;
    cancelR: number;
}

export interface TouchBottleDragVisual {
    active: boolean;
    cancelHover: boolean;
    cancelX: number;
    cancelY: number;
    cancelR: number;
    fingerOvX: number;
    fingerOvY: number;
}

export interface TouchSnapshot {
    hadRealTouch: boolean;
    hadGameplayTouch: boolean;
    hadUiTouch: boolean;
    anyTapBegan: boolean;
    /** 本帧真实手指落屏（fromMouse === false）的单调事件序号，0 表示无。 */
    touchActionSeq: number;
    suppressSyntheticMouse: boolean;
    mouseConsumedByOverlay: boolean;
    moveX: number;
    moveY: number;
    jumpHeld: boolean;
    jumpPressed: boolean;
    crouchHeld: boolean;
    coverHeld: boolean;
    interactHeld: boolean;
    interactPressed: boolean;
    aimHeld: boolean;
    fireHeld: boolean;
    firePressed: boolean;
    flarePressed: boolean;
    pausePressed: boolean;
    /** 锁定非触屏模式时，局内轻触右上角暂歇徽章触发的应急暂停信号 */
    emergencyPausePressed: boolean;
    retryPressed: boolean;
    artifactPressed: boolean;
    mutePressed: boolean;
    fullscreenPressed: boolean;
    bottleCanceled: boolean;
    navUp: boolean;
    navDown: boolean;
    navLeft: boolean;
    navRight: boolean;
    navConfirm: boolean;
    navBack: boolean;
    hasAim: boolean;
    aimX: number;
    aimY: number;
    uiHeld: boolean;
    uiPressed: boolean;
    uiReleased: boolean;
    uiInside: boolean;
    uiX: number;
    uiY: number;
    uiDx: number;
    uiDy: number;
    zoneTap: string;
}

export interface TouchRouterOptions {
    enableMouseCompat?: boolean;
    enablePortrait?: boolean;
}

type FingerKind = "modal" | "stick" | "btn" | "zone" | "aim_canvas";

interface FingerState {
    id: number;
    fromMouse: boolean;
    kind: FingerKind;
    btnId?: TouchButtonId;
    zoneId?: string;
    startViewX: number;
    startViewY: number;
    curViewX: number;
    curViewY: number;
    startOvX: number;
    startOvY: number;
    curOvX: number;
    curOvY: number;
    movedDistOv: number;
    firedOnDrag?: boolean;
    mappedReloadPad?: boolean;
}

const STICK_DEAD_RATIO = 0.18;
const FIRE_STICK_DRAG_THRESHOLD_OV = 16;
const FIRE_STICK_MAX_R_OV = 54;
const BOTTLE_AIM_Y_OFFSET_UI = 12;
const SYNTHETIC_MOUSE_COOLDOWN_SEC = 0.25;

function clamp(v: number, lo: number, hi: number): number {
    return v < lo ? lo : (v > hi ? hi : v);
}

function hypot(dx: number, dy: number): number {
    return Math.sqrt(dx * dx + dy * dy);
}

function isInstantUiButton(id: TouchButtonId): boolean {
    return id === "pause"
        || id === "retry"
        || id === "mute"
        || id === "fullscreen"
        || id === "nav_up"
        || id === "nav_down"
        || id === "nav_left"
        || id === "nav_right"
        || id === "nav_confirm"
        || id === "nav_back";
}

export class TouchRouter {
    settings: ControlSettings;
    private readonly enableMouseCompat: boolean;
    private readonly enablePortrait: boolean;
    private listenerNode: Node.Type | undefined;
    private fingers: Record<number, FingerState> = {};

    private ctx: TouchFrameContext = {
        viewport: computeLandscapeSafeViewport(1280, 720),
        overlayScale: 1,
        overlayActive: false,
        allowAutoGameplayTouch: true,
        allowMouseOnOverlay: false,
        modal: true,
        gameplayActive: false,
        cutsceneBlocking: false,
        childMode: false,
        allowDepth: false,
        canShoot: false,
        canBottleAim: false,
        cartNearby: false,
        cartGripping: false,
        cartUsesToggle: false,
        coverNear: false,
        playerRolling: false,
        inLowArch: false,
        inTowerEnd: false,
        playerFacing: 1,
        playerScreenX: 640,
        playerScreenY: 240,
        enemyTargets: [],
        stickZoneMaxX: 560,
        stickZoneMaxY: 600,
        stickDefaultX: 148,
        stickDefaultY: 144,
        stickMaxR: 64,
        stickFixedOrigin: false,
        buttons: [],
        rectZones: [],
        bottleCancelCenter: { x: 1120, y: 120, r: 44 },
    };

    private stickFingerId = -1;
    private stickOriginX = 148;
    private stickOriginY = 144;
    private stickKnobX = 148;
    private stickKnobY = 144;
    private stickMoveX = 0;
    private stickMoveY = 0;
    private stickSlow = false;

    coverToggled = false;
    crouchToggled = false;
    slowToggled = false;
    cartGripLatched = false;
    private cartGripSeenActive = false;
    private coverNearSeen = false;

    private interactFingerId = -1;
    private jumpFingerId = -1;
    private fireFingerId = -1;
    private fireStickDragging = false;
    private fireCancelHover = false;
    private fireOriginX = 1110;
    private fireOriginY = 154;
    private fireKnobX = 1110;
    private fireKnobY = 154;
    private bottleFingerId = -1;
    private bottleFromDeckButton = false;
    private bottleOriginOvX = 0;
    private bottleOriginOvY = 0;
    private bottleCancelHover = false;
    private bottleFingerOvX = 0;
    private bottleFingerOvY = 0;
    private aimCanvasFingerId = -1;
    private aimCanvasCancelHover = false;

    private modalFingerId = -1;
    private uiX = 0;
    private uiY = 0;
    private uiPrevX = 0;
    private uiPrevY = 0;
    private uiHeld = false;
    private uiPressedQueue = false;
    private uiReleasedQueue = false;

    private hasAim = false;
    private aimX = 640;
    private aimY = 300;

    private qHadRealTouch = false;
    private qHadGameplayTouch = false;
    private qHadUiTouch = false;
    private qAnyTapBegan = false;
    private qTouchActionSeq = 0;
    private qMouseConsumed = false;
    private qJumpPressed = false;
    private qInteractPressed = false;
    private qFirePressed = false;
    private qFlarePressed = false;
    private qPausePressed = false;
    private qEmergencyPausePressed = false;
    private qRetryPressed = false;
    private qArtifactPressed = false;
    private qMutePressed = false;
    private qFullscreenPressed = false;
    private qBottleCanceled = false;
    private qNavUp = false;
    private qNavDown = false;
    private qNavLeft = false;
    private qNavRight = false;
    private qNavConfirm = false;
    private qNavBack = false;
    private qZoneTap = "";

    private clockSec = 10;
    private lastRealTouchClock = -10;

    constructor(sharedSettings?: ControlSettings, opts?: TouchRouterOptions) {
        this.settings = sharedSettings !== undefined ? sharedSettings : defaultControlSettings();
        this.enableMouseCompat = opts?.enableMouseCompat === true;
        this.enablePortrait = opts?.enablePortrait !== false;
    }

    attach(parent: Node.Type): void {
        if (this.listenerNode !== undefined) {
            return;
        }
        const n = Node();
        n.size = Size(0, 0);
        n.position = Vec2(0, 0);
        n.order = 120;
        n.swallowTouches = false;
        n.touchEnabled = true;
        n.onTapBegan((touch: Touch.Type) => {
            const loc = touch.viewLocation;
            this.handleTouchBegan(touch.id, loc.x, loc.y, touch.fromMouse);
        });
        n.onTapMoved((touch: Touch.Type) => {
            const loc = touch.viewLocation;
            this.handleTouchMoved(touch.id, loc.x, loc.y, touch.fromMouse);
        });
        n.onTapEnded((touch: Touch.Type) => {
            const loc = touch.viewLocation;
            this.handleTouchEnded(touch.id, loc.x, loc.y, touch.fromMouse);
        });
        n.addTo(parent);
        this.listenerNode = n;
    }

    injectTouch(
        phase: "began" | "moved" | "ended",
        id: number,
        viewX: number,
        viewY: number,
        fromMouse: boolean = false,
    ): void {
        if (phase === "began") {
            this.handleTouchBegan(id, viewX, viewY, fromMouse);
        } else if (phase === "moved") {
            this.handleTouchMoved(id, viewX, viewY, fromMouse);
        } else {
            this.handleTouchEnded(id, viewX, viewY, fromMouse);
        }
    }

    cycleOpacity(): number {
        this.settings.touchOpacity = nextStepValue(this.settings.touchOpacity, TOUCH_OPACITY_STEPS, 1);
        saveControlSettings(this.settings);
        return this.settings.touchOpacity;
    }

    cycleScale(): number {
        this.settings.touchScale = nextStepValue(this.settings.touchScale, TOUCH_SCALE_STEPS, 1);
        saveControlSettings(this.settings);
        return this.settings.touchScale;
    }

    toggleAimAssist(): boolean {
        this.settings.aimAssist = !this.settings.aimAssist;
        saveControlSettings(this.settings);
        return this.settings.aimAssist;
    }

    toggleHaptics(): boolean {
        this.settings.haptics = !this.settings.haptics;
        saveControlSettings(this.settings);
        if (this.settings.haptics) {
            this.vibrate(0.018);
        }
        return this.settings.haptics;
    }

    vibrate(seconds: number): void {
        triggerMobileHaptics(seconds, this.settings.haptics);
    }

    isSuppressingSyntheticMouse(): boolean {
        if (!this.enableMouseCompat) {
            return false;
        }
        if (this.hasActiveRealFinger()) {
            return true;
        }
        return (this.clockSec - this.lastRealTouchClock) < SYNTHETIC_MOUSE_COOLDOWN_SEC;
    }

    private hasActiveRealFinger(): boolean {
        for (const k in this.fingers) {
            const f = this.fingers[k];
            if (f !== undefined && !f.fromMouse) {
                return true;
            }
        }
        return false;
    }

    private hasActiveMouseOverlayFinger(): boolean {
        if (!this.enableMouseCompat) {
            return false;
        }
        for (const k in this.fingers) {
            const f = this.fingers[k];
            if (f !== undefined && f.fromMouse) {
                return true;
            }
        }
        return false;
    }

    setFrameContext(next: TouchFrameContext, dt: number): void {
        if (this.enableMouseCompat) {
            this.clockSec += Math.min(0.05, Math.max(0, dt));
        }
        const wasModal = this.ctx.modal;
        const wasCutscene = this.ctx.cutsceneBlocking;
        this.ctx = next;

        if ((!wasModal && next.modal) || (!wasCutscene && next.cutsceneBlocking)) {
            this.releaseGameplayFingers();
        }

        if (next.playerRolling) {
            this.coverToggled = false;
        }
        if (this.coverToggled) {
            if (next.coverNear) {
                this.coverNearSeen = true;
            } else if (this.coverNearSeen) {
                this.coverToggled = false;
                this.coverNearSeen = false;
            }
        } else {
            this.coverNearSeen = false;
        }

        if (this.cartGripLatched) {
            if (next.cartGripping) {
                this.cartGripSeenActive = true;
            } else if (!next.cartNearby || this.cartGripSeenActive) {
                this.cartGripLatched = false;
                this.cartGripSeenActive = false;
            }
        } else {
            this.cartGripSeenActive = false;
        }

        if (!next.canBottleAim && this.bottleFingerId >= 0) {
            this.releaseFingerById(this.bottleFingerId);
        }

        if (next.childMode) {
            this.coverToggled = false;
        } else {
            this.crouchToggled = false;
            this.slowToggled = false;
        }
    }

    releaseAll(keepToggles: boolean = false): void {
        this.fingers = {};
        this.stickFingerId = -1;
        this.stickMoveX = 0;
        this.stickMoveY = 0;
        this.stickSlow = false;
        this.interactFingerId = -1;
        this.jumpFingerId = -1;
        this.fireFingerId = -1;
        this.fireStickDragging = false;
        this.bottleFingerId = -1;
        this.bottleCancelHover = false;
        this.aimCanvasFingerId = -1;
        this.modalFingerId = -1;
        this.uiHeld = false;
        this.uiPressedQueue = false;
        this.uiReleasedQueue = false;
        if (!keepToggles) {
            this.coverToggled = false;
            this.crouchToggled = false;
            this.slowToggled = false;
            this.cartGripLatched = false;
            this.cartGripSeenActive = false;
            this.coverNearSeen = false;
            this.hasAim = false;
        }
    }

    clearRoomStates(): void {
        this.releaseAll(false);
        this.qTouchActionSeq = 0;
        this.qJumpPressed = false;
        this.qInteractPressed = false;
        this.qFirePressed = false;
        this.qFlarePressed = false;
        this.qPausePressed = false;
        this.qEmergencyPausePressed = false;
        this.qRetryPressed = false;
        this.qArtifactPressed = false;
        this.qMutePressed = false;
        this.qFullscreenPressed = false;
        this.qBottleCanceled = false;
        this.qNavUp = false;
        this.qNavDown = false;
        this.qNavLeft = false;
        this.qNavRight = false;
        this.qNavConfirm = false;
        this.qNavBack = false;
        this.qZoneTap = "";
    }

    private releaseGameplayFingers(): void {
        const ids: number[] = [];
        for (const k in this.fingers) {
            const f = this.fingers[k];
            if (f !== undefined && f.kind !== "modal") {
                ids.push(f.id);
            }
        }
        let i = 0;
        for (i = 0; i < ids.length; i++) {
            this.releaseFingerById(ids[i]);
        }
    }

    private releaseFingerById(id: number): void {
        const f = this.fingers[id];
        if (f === undefined) return;
        delete this.fingers[id];
        if (this.stickFingerId === id) {
            this.stickFingerId = -1;
            this.stickMoveX = 0;
            this.stickMoveY = 0;
            this.stickSlow = false;
        }
        if (this.interactFingerId === id) this.interactFingerId = -1;
        if (this.jumpFingerId === id) this.jumpFingerId = -1;
        if (this.fireFingerId === id) {
            this.fireFingerId = -1;
            this.fireStickDragging = false;
            this.fireCancelHover = false;
        }
        if (this.bottleFingerId === id) {
            this.bottleFingerId = -1;
            this.bottleFromDeckButton = false;
            this.bottleCancelHover = false;
        }
        if (this.aimCanvasFingerId === id) {
            this.aimCanvasFingerId = -1;
            this.aimCanvasCancelHover = false;
        }
        if (this.modalFingerId === id) {
            this.modalFingerId = -1;
            this.uiHeld = false;
        }
    }

    getStickVisual(): TouchStickVisual {
        const r = this.ctx.stickMaxR;
        if (this.stickFingerId >= 0) {
            return {
                active: true,
                originX: this.stickOriginX,
                originY: this.stickOriginY,
                knobX: this.stickKnobX,
                knobY: this.stickKnobY,
                radius: r,
                slowZone: this.stickSlow,
                allowDepth: this.ctx.allowDepth,
            };
        }
        return {
            active: false,
            originX: this.ctx.stickDefaultX,
            originY: this.ctx.stickDefaultY,
            knobX: this.ctx.stickDefaultX,
            knobY: this.ctx.stickDefaultY,
            radius: r,
            slowZone: false,
            allowDepth: this.ctx.allowDepth,
        };
    }

    getFireStickVisual(): TouchFireStickVisual {
        const cancel = this.ctx.fireCancelCenter ?? this.ctx.bottleCancelCenter;
        const aimF = this.aimCanvasFingerId >= 0 ? this.fingers[this.aimCanvasFingerId] : undefined;
        const stageAiming = aimF !== undefined && aimF.movedDistOv >= 10;
        return {
            active: this.fireFingerId >= 0,
            dragging: this.fireStickDragging,
            stageAiming,
            originX: this.fireOriginX,
            originY: this.fireOriginY,
            knobX: this.fireKnobX,
            knobY: this.fireKnobY,
            radius: FIRE_STICK_MAX_R_OV * this.settings.touchScale,
            cancelHover: this.fireStickDragging ? this.fireCancelHover : (stageAiming ? this.aimCanvasCancelHover : false),
            cancelX: cancel.x,
            cancelY: cancel.y,
            cancelR: cancel.r,
        };
    }

    getBottleDragVisual(): TouchBottleDragVisual {
        return {
            active: this.bottleFingerId >= 0,
            cancelHover: this.bottleCancelHover,
            cancelX: this.ctx.bottleCancelCenter.x,
            cancelY: this.ctx.bottleCancelCenter.y,
            cancelR: this.ctx.bottleCancelCenter.r,
            fingerOvX: this.bottleFingerOvX,
            fingerOvY: this.bottleFingerOvY,
        };
    }

    isButtonHeld(id: TouchButtonId): boolean {
        if (id === "interact") return this.interactFingerId >= 0 || this.cartGripLatched;
        if (id === "jump") return this.jumpFingerId >= 0;
        if (id === "fire") return this.fireFingerId >= 0;
        if (id === "bottle") return this.bottleFingerId >= 0;
        if (id === "cover") return this.ctx.childMode ? this.slowToggled : this.coverToggled;
        if (id === "crouch") return this.crouchToggled;
        return false;
    }

    consumeSnapshot(): TouchSnapshot {
        const uiDx = this.uiX - this.uiPrevX;
        const uiDy = this.uiY - this.uiPrevY;
        this.uiPrevX = this.uiX;
        this.uiPrevY = this.uiY;

        const cartHold = this.cartGripLatched && !this.ctx.cartUsesToggle;
        const suppressSyntheticMouse = this.isSuppressingSyntheticMouse();
        const mouseConsumed = this.enableMouseCompat && (this.qMouseConsumed || this.hasActiveMouseOverlayFinger());

        const snap: TouchSnapshot = {
            hadRealTouch: this.qHadRealTouch,
            hadGameplayTouch: this.qHadGameplayTouch,
            hadUiTouch: this.qHadUiTouch,
            anyTapBegan: this.qAnyTapBegan,
            touchActionSeq: this.qTouchActionSeq,
            suppressSyntheticMouse,
            mouseConsumedByOverlay: mouseConsumed,
            moveX: this.stickMoveX,
            moveY: this.stickMoveY,
            jumpHeld: this.jumpFingerId >= 0,
            jumpPressed: this.qJumpPressed,
            crouchHeld: this.crouchToggled,
            coverHeld: this.ctx.childMode ? (this.slowToggled || this.stickSlow) : this.coverToggled,
            interactHeld: this.interactFingerId >= 0 || cartHold,
            interactPressed: this.qInteractPressed,
            aimHeld: this.bottleFingerId >= 0,
            // 触屏按住开火钮/右屏属于“拖瞄”而非开火，仅在实际触发击发边沿（松手未取消）时置 fireHeld，
            // 避免 applyKeyHeld 在 TouchBegan 瞬间误合成 fire.pressed 导致拖瞄前盲射走火
            fireHeld: this.qFirePressed,
            firePressed: this.qFirePressed,
            flarePressed: this.qFlarePressed,
            pausePressed: this.qPausePressed,
            emergencyPausePressed: this.qEmergencyPausePressed,
            retryPressed: this.qRetryPressed,
            artifactPressed: this.qArtifactPressed,
            mutePressed: this.qMutePressed,
            fullscreenPressed: this.qFullscreenPressed,
            bottleCanceled: this.qBottleCanceled,
            navUp: this.qNavUp,
            navDown: this.qNavDown,
            navLeft: this.qNavLeft,
            navRight: this.qNavRight,
            navConfirm: this.qNavConfirm,
            navBack: this.qNavBack,
            hasAim: this.hasAim,
            aimX: this.aimX,
            aimY: this.aimY,
            uiHeld: this.uiHeld,
            uiPressed: this.uiPressedQueue,
            uiReleased: this.uiReleasedQueue,
            uiInside: this.uiHeld || this.uiPressedQueue || this.uiReleasedQueue,
            uiX: this.uiX,
            uiY: this.uiY,
            uiDx,
            uiDy,
            zoneTap: this.qZoneTap,
        };

        this.qHadRealTouch = false;
        this.qHadGameplayTouch = false;
        this.qHadUiTouch = false;
        this.qAnyTapBegan = false;
        this.qTouchActionSeq = 0;
        this.qMouseConsumed = false;
        this.qJumpPressed = false;
        this.qInteractPressed = false;
        this.qFirePressed = false;
        this.qFlarePressed = false;
        this.qPausePressed = false;
        this.qEmergencyPausePressed = false;
        this.qRetryPressed = false;
        this.qArtifactPressed = false;
        this.qMutePressed = false;
        this.qFullscreenPressed = false;
        this.qBottleCanceled = false;
        this.qNavUp = false;
        this.qNavDown = false;
        this.qNavLeft = false;
        this.qNavRight = false;
        this.qNavConfirm = false;
        this.qNavBack = false;
        this.qZoneTap = "";
        this.uiPressedQueue = false;
        this.uiReleasedQueue = false;
        return snap;
    }

    private mapReloadPadToStage(ovX: number, ovY: number): { x: number; y: number } {
        const pad = this.ctx.portraitReloadPad;
        const vp = this.ctx.viewport;
        if (pad === undefined) {
            return { x: vp.stageW * 0.5, y: vp.stageH * 0.5 };
        }
        const nx = (ovX - pad.cx) / Math.max(1, pad.step);
        const ny = (ovY - pad.cy) / Math.max(1, pad.step);
        const uiX = pad.wheelCx + nx * pad.wheelStep;
        const uiY = (pad.wheelCy - 6) + ny * pad.wheelStep;
        return { x: uiX * vp.uiScale, y: uiY * vp.uiScale };
    }

    private toOverlay(viewX: number, viewY: number): { x: number; y: number } {
        const sc = Math.max(0.25, this.ctx.overlayScale);
        return { x: viewX / sc, y: viewY / sc };
    }

    private hitTestRectZones(ovX: number, ovY: number): TouchRectZone | undefined {
        const pt = Vec2(ovX, ovY);
        let i = 0;
        for (i = 0; i < this.ctx.rectZones.length; i++) {
            const z = this.ctx.rectZones[i];
            if (z.rect.containsPoint(pt)) {
                return z;
            }
        }
        return undefined;
    }

    /** 供锁定触屏态下的鼠标点击应急检测：判断视口坐标是否命中顶栏/右上角触控「暂歇」按钮。 */
    hitsPauseButton(viewX: number, viewY: number): boolean {
        const ov = this.toOverlay(viewX, viewY);
        const pt = Vec2(ov.x, ov.y);
        let i = 0;
        for (i = 0; i < this.ctx.buttons.length; i++) {
            const b = this.ctx.buttons[i];
            if (b.id !== "pause") continue;
            if (b.rect !== undefined) {
                if (b.rect.containsPoint(pt)) {
                    return true;
                }
            } else if (hypot(ov.x - b.x, ov.y - b.y) <= b.r * 1.12) {
                return true;
            }
        }
        return false;
    }

    private hitTestButtons(ovX: number, ovY: number): TouchButtonSpec | undefined {
        const pt = Vec2(ovX, ovY);
        let best: TouchButtonSpec | undefined;
        let bestDist = 1e9;
        let i = 0;
        for (i = 0; i < this.ctx.buttons.length; i++) {
            const b = this.ctx.buttons[i];
            if (b.rect !== undefined) {
                if (b.rect.containsPoint(pt)) {
                    return b;
                }
                continue;
            }
            const hitR = b.r * 1.12;
            const d = hypot(ovX - b.x, ovY - b.y);
            if (d <= hitR && d < bestDist) {
                bestDist = d;
                best = b;
            }
        }
        return best;
    }

    private handleTouchBegan(id: number, viewX: number, viewY: number, fromMouse: boolean): void {
        if (fromMouse) {
            if (!this.enableMouseCompat || !this.ctx.allowMouseOnOverlay || !this.ctx.overlayActive) {
                return;
            }
            const vp = this.ctx.viewport;
            const ov = this.toOverlay(viewX, viewY);
            const hitBtn = this.hitTestButtons(ov.x, ov.y);
            if (hitBtn !== undefined) {
                this.qMouseConsumed = true;
                this.fingers[id] = {
                    id,
                    fromMouse: true,
                    kind: "btn",
                    btnId: hitBtn.id,
                    startViewX: viewX,
                    startViewY: viewY,
                    curViewX: viewX,
                    curViewY: viewY,
                    startOvX: ov.x,
                    startOvY: ov.y,
                    curOvX: ov.x,
                    curOvY: ov.y,
                    movedDistOv: 0,
                };
                this.onButtonPressed(hitBtn, id, ov.x, ov.y, true);
                return;
            }
            if (this.enablePortrait && vp.isPortrait && this.ctx.gameplayActive && !this.ctx.modal && !this.ctx.cutsceneBlocking
                && viewY < this.portraitStickRegionTop(vp) && ov.x <= this.ctx.stickZoneMaxX && this.stickFingerId < 0) {
                this.qMouseConsumed = true;
                this.startStick(id, viewX, viewY, ov.x, ov.y, true);
            }
            return;
        }

        const vp = this.ctx.viewport;
        const ov = this.toOverlay(viewX, viewY);
        const portrait = this.enablePortrait && vp.isPortrait;

        if (this.enableMouseCompat) {
            this.lastRealTouchClock = this.clockSec;
        }
        this.qHadRealTouch = true;
        this.qAnyTapBegan = true;
        this.qTouchActionSeq = nextInputEventSeq();

        // 已锁定非触屏模式且不在菜单页：严禁局内误触触发任何热区/震动/状态变更，仅允许轻触右上角应急暂歇徽章
        if (this.ctx.modeLocked === true && !this.ctx.overlayActive && this.ctx.inMenuScreen !== true) {
            if (this.ctx.gameplayActive && !this.ctx.modal && this.ctx.rectZones.length > 0) {
                const zone = this.hitTestRectZones(ov.x, ov.y);
                if (zone !== undefined && zone.id === "emergencyPause") {
                    this.qEmergencyPausePressed = true;
                    this.vibrate(0.014);
                }
            }
            return;
        }

        if (this.ctx.overlayActive) {
            const btn = this.hitTestButtons(ov.x, ov.y);
            if (btn !== undefined) {
                if (isInstantUiButton(btn.id)) {
                    this.qHadUiTouch = true;
                } else {
                    this.qHadGameplayTouch = true;
                }
                this.fingers[id] = {
                    id,
                    fromMouse: false,
                    kind: "btn",
                    btnId: btn.id,
                    startViewX: viewX,
                    startViewY: viewY,
                    curViewX: viewX,
                    curViewY: viewY,
                    startOvX: ov.x,
                    startOvY: ov.y,
                    curOvX: ov.x,
                    curOvY: ov.y,
                    movedDistOv: 0,
                };
                this.onButtonPressed(btn, id, ov.x, ov.y, false);
                return;
            }
        }

        const stage = viewToStage(viewX, viewY, vp);

        // 2b. 局内直点矩形热区优先于模态指针（折笺本领卡 / 折戟小结按钮 / 世界交互气泡，手柄混用触屏同样可用）
        if (this.ctx.gameplayActive && this.ctx.rectZones.length > 0) {
            const zone = this.hitTestRectZones(ov.x, ov.y);
            if (zone !== undefined) {
                this.qHadUiTouch = true;
                this.fingers[id] = {
                    id,
                    fromMouse: false,
                    kind: "zone",
                    zoneId: zone.id,
                    startViewX: viewX,
                    startViewY: viewY,
                    curViewX: viewX,
                    curViewY: viewY,
                    startOvX: ov.x,
                    startOvY: ov.y,
                    curOvX: ov.x,
                    curOvY: ov.y,
                    movedDistOv: 0,
                };
                if (zone.id === "pause") {
                    this.qPausePressed = true;
                    this.vibrate(0.015);
                } else if (zone.id === "retry") {
                    this.qRetryPressed = true;
                    this.vibrate(0.015);
                } else if (zone.id === "worldPrompt") {
                    this.triggerInteractAction(id);
                } else {
                    this.qZoneTap = zone.id;
                    this.vibrate(0.015);
                }
                return;
            }
        }

        // 2c. 模态界面（标题 / 选章 / 说明 / 暂停 / 3×3 换弹盘 / 工台 / 折笺 / 折戟小结）：统一单指舞台 UI 指针
        // 竖屏换弹盘开启时，允许直接划动下半屏大九宫格并线性映射至上屏换弹盘逻辑坐标
        if (this.ctx.modal || !this.ctx.gameplayActive) {
            this.qHadUiTouch = true;
            const rPad = portrait ? this.ctx.portraitReloadPad : undefined;
            const inReloadPad = rPad !== undefined && rPad.rect.containsPoint(Vec2(ov.x, ov.y));
            if (this.modalFingerId < 0 && (stage.inside || inReloadPad)) {
                const mapped = inReloadPad ? this.mapReloadPadToStage(ov.x, ov.y) : { x: stage.x, y: stage.y };
                this.modalFingerId = id;
                this.uiX = mapped.x;
                this.uiY = mapped.y;
                this.uiPrevX = mapped.x;
                this.uiPrevY = mapped.y;
                this.uiHeld = true;
                this.uiPressedQueue = true;
                this.fingers[id] = {
                    id,
                    fromMouse: false,
                    kind: "modal",
                    startViewX: viewX,
                    startViewY: viewY,
                    curViewX: viewX,
                    curViewY: viewY,
                    startOvX: ov.x,
                    startOvY: ov.y,
                    curOvX: ov.x,
                    curOvY: ov.y,
                    movedDistOv: 0,
                    mappedReloadPad: inReloadPad,
                };
            }
            return;
        }

        // 2d. 过场阻塞期间：仅响应北塔尾声轻触再启程
        if (this.ctx.cutsceneBlocking) {
            this.qHadUiTouch = true;
            if (this.ctx.inTowerEnd) {
                this.qInteractPressed = true;
                this.vibrate(0.015);
            }
            return;
        }

        if (!this.ctx.overlayActive) {
            if (this.ctx.allowAutoGameplayTouch) {
                // 战斗态从键鼠/手柄首次触屏：仅唤醒触屏模式与虚拟控件，不立刻触发意外开火或拖瓶
                this.qHadGameplayTouch = true;
            }
            return;
        }
        this.qHadGameplayTouch = true;

        const inStickZone = portrait
            ? (viewY < this.portraitStickRegionTop(vp) && ov.x <= this.ctx.stickZoneMaxX)
            : (ov.x <= this.ctx.stickZoneMaxX && ov.y <= this.ctx.stickZoneMaxY);
        if (this.stickFingerId < 0 && inStickZone) {
            this.startStick(id, viewX, viewY, ov.x, ov.y, false);
            return;
        }

        const ovH = vp.fullH / Math.max(0.25, this.ctx.overlayScale);
        const allowStageShoot = stage.inside && (portrait || ov.y <= ovH - 84);

        // 空村小满持瓶时：支持直接按住/拖动舞台画面精准抛物线瞄准（零右手跨屏遮挡视线）
        if (this.ctx.canBottleAim && this.bottleFingerId < 0 && allowStageShoot) {
            this.bottleFingerId = id;
            this.bottleFromDeckButton = false;
            this.bottleOriginOvX = ov.x;
            this.bottleOriginOvY = ov.y;
            this.bottleCancelHover = false;
            this.bottleFingerOvX = ov.x;
            this.bottleFingerOvY = ov.y;
            this.aimX = clamp(stage.x, 16, Math.max(32, vp.stageW - 16));
            this.aimY = clamp(stage.y + BOTTLE_AIM_Y_OFFSET_UI * vp.uiScale, 16, Math.max(32, vp.stageH - 20));
            this.hasAim = true;
            this.vibrate(0.014);
            this.fingers[id] = {
                id,
                fromMouse: false,
                kind: "btn",
                btnId: "bottle",
                startViewX: viewX,
                startViewY: viewY,
                curViewX: viewX,
                curViewY: viewY,
                startOvX: ov.x,
                startOvY: ov.y,
                curOvX: ov.x,
                curOvY: ov.y,
                movedDistOv: 0,
            };
            return;
        }

        // 右半屏舞台：按下先预览准星并吸附敌兵（不盲射走火），拖动可精瞄，松手开火（拖入取消圈或竖屏拖出上屏则放弃）
        if (this.ctx.canShoot && this.aimCanvasFingerId < 0 && allowStageShoot) {
            this.aimCanvasFingerId = id;
            this.aimCanvasCancelHover = false;
            const assisted = snapPointAim(
                stage.x,
                stage.y,
                this.ctx.enemyTargets,
                44 * vp.uiScale,
                this.settings.aimAssist,
            );
            this.aimX = assisted.x;
            this.aimY = assisted.y;
            this.hasAim = true;
            this.fingers[id] = {
                id,
                fromMouse: false,
                kind: "aim_canvas",
                startViewX: viewX,
                startViewY: viewY,
                curViewX: viewX,
                curViewY: viewY,
                startOvX: ov.x,
                startOvY: ov.y,
                curOvX: ov.x,
                curOvY: ov.y,
                movedDistOv: 0,
            };
        }
    }

    /** 竖屏摇杆可落指区的上边界（View 物理像素）：全屏布局只到操控台顶边，避免点信息带误起摇杆。 */
    private portraitStickRegionTop(vp: StageViewport): number {
        if (vp.portraitUi && vp.controlDeckTop > 0) {
            return vp.controlDeckTop;
        }
        return vp.deckH;
    }

    private startStick(
        id: number,
        viewX: number,
        viewY: number,
        ovX: number,
        ovY: number,
        fromMouse: boolean,
    ): void {
        const vp = this.ctx.viewport;
        const r = this.ctx.stickMaxR;
        const safeL = vp.safe.left / Math.max(0.25, this.ctx.overlayScale);
        const safeB = vp.safe.bottom / Math.max(0.25, this.ctx.overlayScale);
        let ox = this.ctx.stickDefaultX;
        let oy = this.ctx.stickDefaultY;
        if (!this.ctx.stickFixedOrigin) {
            ox = clamp(ovX, safeL + r + 14, Math.max(safeL + r + 14, this.ctx.stickZoneMaxX - 18));
            oy = clamp(ovY, safeB + r + 14, Math.max(safeB + r + 14, this.ctx.stickZoneMaxY - r * 0.6));
        } else {
            // 竖屏允许围绕默认圆心小范围柔和浮动落锚，消除落指偏离圆心即瞬间蹿出的问题
            const softSpan = Math.min(26, r * 0.45);
            ox = clamp(ovX, Math.max(safeL + r * 0.72, this.ctx.stickDefaultX - softSpan), Math.min(this.ctx.stickZoneMaxX - r * 0.6, this.ctx.stickDefaultX + softSpan));
            oy = clamp(ovY, Math.max(safeB + r * 0.72, this.ctx.stickDefaultY - softSpan), Math.min(this.ctx.stickZoneMaxY - r * 0.5, this.ctx.stickDefaultY + softSpan));
        }
        this.stickFingerId = id;
        this.stickOriginX = ox;
        this.stickOriginY = oy;
        this.stickKnobX = ovX;
        this.stickKnobY = ovY;
        this.fingers[id] = {
            id,
            fromMouse,
            kind: "stick",
            startViewX: viewX,
            startViewY: viewY,
            curViewX: viewX,
            curViewY: viewY,
            startOvX: ovX,
            startOvY: ovY,
            curOvX: ovX,
            curOvY: ovY,
            movedDistOv: 0,
        };
        this.updateStickFromOverlay(ovX, ovY);
    }

    private triggerInteractAction(id: number): void {
        if (this.ctx.cartNearby) {
            if (this.cartGripLatched || this.ctx.cartGripping) {
                this.cartGripLatched = false;
                this.cartGripSeenActive = false;
                if (this.ctx.cartUsesToggle) {
                    this.qInteractPressed = true;
                }
            } else {
                this.cartGripLatched = true;
                this.cartGripSeenActive = false;
                this.qInteractPressed = true;
            }
            this.vibrate(0.018);
            return;
        }
        this.interactFingerId = id;
        this.qInteractPressed = true;
        this.vibrate(0.015);
    }

    private onButtonPressed(
        btn: TouchButtonSpec,
        id: number,
        ovX: number,
        ovY: number,
        fromMouse: boolean,
    ): void {
        const vp = this.ctx.viewport;
        if (btn.id === "interact") {
            this.triggerInteractAction(id);
        } else if (btn.id === "jump") {
            // 实体矮顶（拱门、暗渠、树根洞）下方禁止误清蹲伏或无效起跳
            if (this.ctx.childMode && this.ctx.inLowArch) {
                return;
            }
            if (this.ctx.childMode && this.crouchToggled) {
                this.crouchToggled = false;
            }
            this.jumpFingerId = id;
            this.qJumpPressed = true;
            if (!fromMouse) this.vibrate(0.014);
        } else if (btn.id === "cover") {
            if (this.ctx.childMode) {
                this.slowToggled = !this.slowToggled;
            } else {
                this.coverToggled = !this.coverToggled;
                this.coverNearSeen = this.ctx.coverNear;
            }
            if (!fromMouse) this.vibrate(0.012);
        } else if (btn.id === "crouch") {
            this.crouchToggled = !this.crouchToggled;
            if (!fromMouse) this.vibrate(0.012);
        } else if (btn.id === "artifact") {
            this.qArtifactPressed = true;
            if (!fromMouse) this.vibrate(0.02);
        } else if (btn.id === "flare") {
            this.qFlarePressed = true;
            if (!fromMouse) this.vibrate(0.018);
        } else if (btn.id === "pause") {
            this.qPausePressed = true;
            if (!fromMouse) this.vibrate(0.014);
        } else if (btn.id === "retry") {
            this.qRetryPressed = true;
            if (!fromMouse) this.vibrate(0.016);
        } else if (btn.id === "mute") {
            this.qMutePressed = true;
        } else if (btn.id === "fullscreen") {
            this.qFullscreenPressed = true;
        } else if (btn.id === "nav_up") {
            this.qNavUp = true;
        } else if (btn.id === "nav_down") {
            this.qNavDown = true;
        } else if (btn.id === "nav_left") {
            this.qNavLeft = true;
        } else if (btn.id === "nav_right") {
            this.qNavRight = true;
        } else if (btn.id === "nav_confirm") {
            this.qNavConfirm = true;
        } else if (btn.id === "nav_back") {
            this.qNavBack = true;
        } else if (btn.id === "fire") {
            this.fireFingerId = id;
            this.fireStickDragging = false;
            this.fireOriginX = btn.x;
            this.fireOriginY = btn.y;
            this.fireKnobX = btn.x;
            this.fireKnobY = btn.y;
            const smart = pickSmartFireTarget(
                this.ctx.playerScreenX,
                this.ctx.playerScreenY,
                this.stickMoveX < 0 ? -1 : (this.stickMoveX > 0 ? 1 : this.ctx.playerFacing),
                vp.stageW,
                vp.stageH,
                vp.uiScale,
                this.ctx.enemyTargets,
                this.settings.aimAssist,
                this.hasAim ? { x: this.aimX, y: this.aimY } : undefined,
            );
            this.aimX = smart.x;
            this.aimY = smart.y;
            this.hasAim = true;
            if (!fromMouse) this.vibrate(0.012);
        } else if (btn.id === "bottle") {
            this.bottleFingerId = id;
            this.bottleFromDeckButton = this.enablePortrait && vp.isPortrait;
            this.bottleOriginOvX = btn.x;
            this.bottleOriginOvY = btn.y;
            this.bottleCancelHover = false;
            this.bottleFingerOvX = ovX;
            this.bottleFingerOvY = ovY;
            const dir = this.ctx.playerFacing < 0 ? -1 : 1;
            this.aimX = clamp(this.ctx.playerScreenX + dir * 180 * vp.uiScale, 24, Math.max(48, vp.stageW - 24));
            this.aimY = clamp(this.ctx.playerScreenY - 18 * vp.uiScale, 20, Math.max(40, vp.stageH - 48));
            this.hasAim = true;
            if (!fromMouse) this.vibrate(0.015);
        }
    }

    private updateStickFromOverlay(ovX: number, ovY: number): void {
        const maxR = Math.max(24, this.ctx.stickMaxR);
        const dead = maxR * STICK_DEAD_RATIO;
        let dx = ovX - this.stickOriginX;
        let dy = ovY - this.stickOriginY;
        let dist = hypot(dx, dy);

        // 横屏浮动摇杆动态跟手：手指拉出外圈后锚点随行，保证折返急停零粘滞
        if (!this.ctx.stickFixedOrigin && dist > maxR * 1.12) {
            const vp = this.ctx.viewport;
            const safeL = vp.safe.left / Math.max(0.25, this.ctx.overlayScale);
            const safeB = vp.safe.bottom / Math.max(0.25, this.ctx.overlayScale);
            const pull = dist - maxR * 1.12;
            const nxDir = dx / dist;
            const nyDir = dy / dist;
            this.stickOriginX = clamp(
                this.stickOriginX + nxDir * pull,
                safeL + maxR * 0.72,
                Math.max(safeL + maxR * 0.72, this.ctx.stickZoneMaxX - 18),
            );
            this.stickOriginY = clamp(
                this.stickOriginY + nyDir * pull,
                safeB + maxR * 0.72,
                Math.max(safeB + maxR * 0.72, this.ctx.stickZoneMaxY - maxR * 0.5),
            );
            dx = ovX - this.stickOriginX;
            dy = ovY - this.stickOriginY;
            dist = hypot(dx, dy);
        }

        if (dist <= 0.001) {
            this.stickKnobX = this.stickOriginX;
            this.stickKnobY = this.stickOriginY;
            this.stickMoveX = 0;
            this.stickMoveY = 0;
            this.stickSlow = false;
            return;
        }
        const clamped = Math.min(dist, maxR);
        this.stickKnobX = this.stickOriginX + (dx / dist) * clamped;
        this.stickKnobY = this.stickOriginY + (dy / dist) * clamped;

        if (dist < dead) {
            this.stickMoveX = 0;
            this.stickMoveY = 0;
            this.stickSlow = false;
            return;
        }
        const nx = (dx / dist) * (clamped / maxR);
        const ny = (dy / dist) * (clamped / maxR);
        const absNx = Math.abs(nx);
        const absNy = Math.abs(ny);

        this.stickMoveX = absNx >= 0.22 ? (nx > 0 ? 1 : -1) : 0;
        if (this.ctx.allowDepth) {
            // 横向轴优先扇区 + 滞回门槛：避免左右走位轻微斜推（<32°）就误串前后纵深
            if (absNx < 0.22) {
                this.stickMoveY = absNy >= 0.30 ? (ny > 0 ? -1 : 1) : 0;
            } else {
                const ratio = absNy / absNx;
                if (this.stickMoveY !== 0) {
                    this.stickMoveY = (absNy >= 0.34 && ratio >= 0.48) ? (ny > 0 ? -1 : 1) : 0;
                } else {
                    this.stickMoveY = (absNy >= 0.44 && ratio >= 0.62) ? (ny > 0 ? -1 : 1) : 0;
                }
            }
        } else {
            this.stickMoveY = 0;
        }
        // 小满内圈轻步：同时支持纯纵深潜行（moveY!=0），并放宽内圈至 0.64R 便于拇指稳控
        const movingAny = this.stickMoveX !== 0 || this.stickMoveY !== 0;
        this.stickSlow = this.ctx.childMode && movingAny && clamped < maxR * 0.64;
    }

    private handleTouchMoved(id: number, viewX: number, viewY: number, fromMouse: boolean): void {
        const f = this.fingers[id];
        if (f === undefined) {
            return;
        }
        if (this.enableMouseCompat) {
            if (!fromMouse) {
                this.lastRealTouchClock = this.clockSec;
            } else {
                this.qMouseConsumed = true;
            }
        }
        const vp = this.ctx.viewport;
        const portrait = this.enablePortrait && vp.isPortrait;
        const ov = this.toOverlay(viewX, viewY);
        f.movedDistOv += hypot(ov.x - f.curOvX, ov.y - f.curOvY);
        f.curViewX = viewX;
        f.curViewY = viewY;
        f.curOvX = ov.x;
        f.curOvY = ov.y;

        if (f.kind === "modal" && this.modalFingerId === id) {
            if (f.mappedReloadPad === true) {
                const mapped = this.mapReloadPadToStage(ov.x, ov.y);
                this.uiX = mapped.x;
                this.uiY = mapped.y;
            } else {
                const stage = viewToStage(viewX, viewY, vp);
                this.uiX = stage.x;
                this.uiY = stage.y;
            }
            return;
        }

        if (f.kind === "stick" && this.stickFingerId === id) {
            this.updateStickFromOverlay(ov.x, ov.y);
            return;
        }

        if (f.kind === "aim_canvas" && this.aimCanvasFingerId === id) {
            const stage = viewToStage(viewX, viewY, vp);
            const cancel = this.ctx.fireCancelCenter ?? this.ctx.bottleCancelCenter;
            const inCancelRing = f.movedDistOv >= 10 && hypot(ov.x - cancel.x, ov.y - cancel.y) <= cancel.r;
            this.aimCanvasCancelHover = inCancelRing || (portrait && !stage.inside);
            if (!this.aimCanvasCancelHover) {
                const assisted = snapPointAim(
                    clamp(stage.x, 8, Math.max(16, vp.stageW - 8)),
                    clamp(stage.y, 8, Math.max(16, vp.stageH - 8)),
                    this.ctx.enemyTargets,
                    38 * vp.uiScale,
                    this.settings.aimAssist,
                );
                this.aimX = assisted.x;
                this.aimY = assisted.y;
                this.hasAim = true;
            }
            return;
        }

        if (f.kind === "btn" && f.btnId === "fire" && this.fireFingerId === id) {
            const maxR = FIRE_STICK_MAX_R_OV * this.settings.touchScale;
            const dx = ov.x - this.fireOriginX;
            const dy = ov.y - this.fireOriginY;
            const dist = hypot(dx, dy);
            const clamped = Math.min(dist, maxR);
            this.fireKnobX = dist > 0.001 ? this.fireOriginX + (dx / dist) * clamped : this.fireOriginX;
            this.fireKnobY = dist > 0.001 ? this.fireOriginY + (dy / dist) * clamped : this.fireOriginY;
            if (dist >= FIRE_STICK_DRAG_THRESHOLD_OV * this.settings.touchScale) {
                this.fireStickDragging = true;
                f.firedOnDrag = true;
                const cancel = this.ctx.fireCancelCenter ?? this.ctx.bottleCancelCenter;
                this.fireCancelHover = hypot(ov.x - cancel.x, ov.y - cancel.y) <= cancel.r;
                if (!this.fireCancelHover) {
                    const pt = snapConeAim(
                        this.ctx.playerScreenX,
                        this.ctx.playerScreenY,
                        dx / dist,
                        dy / dist,
                        260 * vp.uiScale,
                        vp.stageW,
                        vp.stageH,
                        this.ctx.enemyTargets,
                        this.settings.aimAssist,
                    );
                    this.aimX = pt.x;
                    this.aimY = pt.y;
                    this.hasAim = true;
                }
            } else {
                this.fireCancelHover = false;
            }
            return;
        }

        if (f.kind === "btn" && f.btnId === "bottle" && this.bottleFingerId === id) {
            this.bottleFingerOvX = ov.x;
            this.bottleFingerOvY = ov.y;
            const cancel = this.ctx.bottleCancelCenter;
            const dCancel = hypot(ov.x - cancel.x, ov.y - cancel.y);
            this.bottleCancelHover = dCancel <= cancel.r;
            if (!this.bottleCancelHover) {
                const stage = viewToStage(viewX, viewY, vp);
                // 竖屏从下屏「投瓶」钮起拖时全程保持连续相对增量（跨上下屏边界不再坐标跳变）；
                // 直接在上屏拖瞄或横屏拖瞄则跟手落在指尖上方 12px（消除 52px 3D 透视纵深漂移）
                if (portrait && this.bottleFromDeckButton) {
                    const dx = ov.x - this.bottleOriginOvX;
                    const dy = ov.y - this.bottleOriginOvY;
                    const dir = this.ctx.playerFacing < 0 ? -1 : 1;
                    const baseForward = dir * Math.min(180 * vp.uiScale, vp.stageW * 0.28);
                    this.aimX = clamp(this.ctx.playerScreenX + baseForward + dx * 2.2, 16, Math.max(32, vp.stageW - 16));
                    this.aimY = clamp(this.ctx.playerScreenY + dy * 1.4, 16, Math.max(32, vp.stageH - 16));
                } else {
                    this.aimX = clamp(stage.x, 16, Math.max(32, vp.stageW - 16));
                    this.aimY = clamp(stage.y + BOTTLE_AIM_Y_OFFSET_UI * vp.uiScale, 16, Math.max(32, vp.stageH - 20));
                }
                this.hasAim = true;
            }
        }
    }

    private handleTouchEnded(id: number, viewX: number, viewY: number, fromMouse: boolean): void {
        const f = this.fingers[id];
        if (f === undefined) {
            return;
        }
        if (this.enableMouseCompat) {
            if (!fromMouse) {
                this.lastRealTouchClock = this.clockSec;
            } else {
                this.qMouseConsumed = true;
            }
        }
        const vp = this.ctx.viewport;
        const portrait = this.enablePortrait && vp.isPortrait;
        const ov = this.toOverlay(viewX, viewY);
        if (f.kind === "modal" && this.modalFingerId === id) {
            if (f.mappedReloadPad === true) {
                const mapped = this.mapReloadPadToStage(ov.x, ov.y);
                this.uiX = mapped.x;
                this.uiY = mapped.y;
            } else {
                const stage = viewToStage(viewX, viewY, vp);
                this.uiX = stage.x;
                this.uiY = stage.y;
            }
            this.uiHeld = false;
            this.uiReleasedQueue = true;
            this.modalFingerId = -1;
            delete this.fingers[id];
            return;
        }

        if (f.kind === "aim_canvas" && this.aimCanvasFingerId === id) {
            if (this.ctx.canShoot && !this.aimCanvasCancelHover) {
                this.qFirePressed = true;
                if (!fromMouse) this.vibrate(0.016);
            } else if (this.aimCanvasCancelHover && !fromMouse) {
                this.vibrate(0.010);
            }
        } else if (f.kind === "btn" && f.btnId === "fire" && this.fireFingerId === id) {
            if (this.ctx.canShoot && !this.fireCancelHover) {
                this.qFirePressed = true;
                if (!fromMouse) this.vibrate(0.016);
            } else if (this.fireCancelHover && !fromMouse) {
                this.vibrate(0.010);
            }
        } else if (f.kind === "btn" && f.btnId === "bottle" && this.bottleFingerId === id) {
            const cancel = this.ctx.bottleCancelCenter;
            const dCancel = hypot(ov.x - cancel.x, ov.y - cancel.y);
            if (dCancel <= cancel.r) {
                this.qBottleCanceled = true;
                if (!fromMouse) this.vibrate(0.012);
            }
        }

        this.releaseFingerById(id);
    }
}
