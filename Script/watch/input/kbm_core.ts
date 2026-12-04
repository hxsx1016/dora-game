/**
 * 《向西守望》键鼠输入驱动内核（Windows 纯键鼠、Web 三模与 Android 三模共用）。
 *
 * 职责：
 * - 单点轮询物理 Keyboard 并挂载非吞噬全屏事件捕获节点（onTapBegan / onTapEnded / onMouseMove / onMouseWheel）；
 * - 三模端（latchTouchEvents = false）：
 *   - 严格隔离 SDL2 触屏合成假鼠标（SDL_TOUCH_MOUSEID）：按键态仅由 fromMouse === true 事件锁存，
 *     移动意图仅由引擎已过滤 SDL_TOUCH_MOUSEID 的原生 onMouseMove 累计位移（默认 ≥ 20 逻辑像素）触发，
 *     彻底杜绝触屏污染、窗口缩放/旋转误切与 2px 桌震抖动；
 * - Windows 端（latchTouchEvents = true）：保留物理 Mouse 轮询兜底与自动 IME 防护（防 Shift 切中文输入法）；
 * - 通过共享单调序号（input_seq）向三模仲裁机汇报离散动作序号（kbmActionSeq）与主动移动序号（kbmMotionSeq）；
 * - 监听窗口失焦（WindowFocusLost）清零鼠标粘连态，并支持菜单方向键长按连发（Key Repeat）。
 */

import { App, Keyboard, KeyName, Mouse, Node, Size, Touch, Vec2, View } from "Dora";
import { nextInputEventSeq } from "Script/watch/input/input_seq";
import { StageViewport, TargetAttachHooks } from "Script/watch/target_types";

export interface KbmPollerOptions {
    /**
     * Windows 原生版单模键鼠设为 true（对所有 TapBegan/TapEnded 做左键边沿锁存并允许轮询 Mouse 按键态）；
     * Web / Android 三模端同时存在真实触屏，设为 false：仅认 touch.fromMouse === true 的真实鼠标事件，
     * 绝不读取可能被 SDL2 SDL_TOUCH_MOUSEID 污染的 Mouse 按键态或 Mouse.position 差值。
     */
    latchTouchEvents?: boolean;
    /** 是否在 Windows 桌面端自动关闭窗口 IME 上下文（防 Shift 切中文输入法）。 */
    disableIme?: boolean;
    /** 触发切入键鼠模式所需的原生鼠标累计位移阈值（720p 逻辑像素基准，默认 20）。 */
    mouseMoveSwitchPx?: number;
}

export interface KbmSample {
    mouseViewX: number;
    mouseViewY: number;
    mouseStageX: number;
    mouseStageY: number;
    mouseInsideStage: boolean;
    mouseLeft: boolean;
    mouseLeftPressed: boolean;
    mouseLeftReleased: boolean;
    mouseRight: boolean;
    mouseRightPressed: boolean;
    mouseMoved: boolean;
    mouseIntentMoved: boolean;
    mouseClicked: boolean;
    mouseWheelY: number;
    mouseWheelMoved: boolean;
    anyRealMouseEvent: boolean;

    moveX: number;
    moveY: number;
    jump: boolean;
    crouch: boolean;
    crouchPressed: boolean;
    cover: boolean;
    interact: boolean;
    aim: boolean;
    flare: boolean;
    pause: boolean;
    pausePressed: boolean;
    retry: boolean;
    retryTapPressed: boolean;
    toggleView: boolean;
    tab: boolean;
    pick: number;
    anyKb: boolean;
    kbPressed: boolean;
    ledgerTogglePressed: boolean;

    /** 本帧键鼠离散触发（键盘按下、真实鼠标点击、鼠标滚轮）的最大单调序号，0 表示无。 */
    kbmActionSeq: number;
    /** 本帧原生真实鼠标主动位移跨阈值（~20px）的单调序号，0 表示无。 */
    kbmMotionSeq: number;

    // 菜单 / 换弹盘 / 工台单帧边沿（全端 UI 统一消费，不再各自调 Keyboard）
    navUp: boolean;
    navDown: boolean;
    navLeft: boolean;
    navRight: boolean;
    navConfirm: boolean;
    navBack: boolean;
    uiConfirmWithE: boolean;
    uiBackSpace: boolean;
}

const NAV_REPEAT_DELAY = 0.36;
const NAV_REPEAT_INTERVAL = 0.095;
const DEFAULT_MOUSE_MOVE_SWITCH_PX = 20;
const MOUSE_MOVE_WINDOW_SEC = 0.35;

/** 系统级/锁定键/媒体键不视为游戏键鼠输入，避免 Android 系统键或误碰大小写键抢切模式。 */
const IGNORED_SYSTEM_KEYS: Record<string, boolean> = {
    "": true,
    Unknown: true,
    Application: true,
    CapsLock: true,
    PrintScreen: true,
    ScrollLock: true,
    Pause: true,
    NumLock: true,
    VolumeUp: true,
    VolumeDown: true,
    AudioMute: true,
    Power: true,
    "AC Back": true,
    "AC Home": true,
    "AC Search": true,
};

function isIgnoredSystemKey(key: string): boolean {
    return IGNORED_SYSTEM_KEYS[key] === true;
}

export class KbmPoller {
    private rawMouseX = -1;
    private rawMouseY = -1;
    private rawMouseInited = false;
    private prevMouseLeft = false;
    private prevMouseRight = false;

    // 原生 onMouseMove（Dora C++ 已过滤 SDL_TOUCH_MOUSEID）坐标与防抖位移累计
    private nativeMouseX = 0;
    private nativeMouseY = 0;
    private hasNativeMousePos = false;
    private moveBaselineInited = false;
    private moveBaseX = 0;
    private moveBaseY = 0;
    private moveAccumDist = 0;
    private moveWindowElapsed = 0;
    private lastUiScale = 1;
    private lastVpW = 0;
    private lastVpH = 0;
    private mouseMoveSwitchPx = DEFAULT_MOUSE_MOVE_SWITCH_PX;
    private pendingMouseIntentMoved = false;
    private pendingMouseMoveSeq = 0;
    private pendingMouseActionSeq = 0;

    // 鼠标事件锁存（防止同帧按下并抬起导致轮询漏击，同时在三模端彻底隔离触屏合成鼠标）
    private latchTouchEvents = true;
    private disableIme = false;
    private pendingLeftPressed = false;
    private pendingLeftHeld = false;
    private pendingLeftReleased = false;
    private deferredLeftRelease = false;
    private pendingRightPressed = false;
    private pendingRightHeld = false;
    private hasPendingClickPos = false;
    private pendingClickX = 0;
    private pendingClickY = 0;
    private pendingWheelY = 0;

    // Alt+Tab 切窗失焦后 Dora 不会清空 UITouchHandler::_leftButtonPressed，失焦重置时屏蔽陈旧按下态
    private ignoreStuckLeft = false;
    private ignoreStuckRight = false;

    // 键盘瞬时边沿与模式触发锁存（防同帧短按丢失）
    private pendingKbPressed = false;
    private pendingKbActionSeq = 0;
    private pendingLedgerToggle = false;
    private pendingPausePressed = false;
    private pendingBackSpacePressed = false;
    private pendingConfirm = false;
    private pendingInteractConfirm = false;
    private pendingRetryTap = false;

    private prevUp = false;
    private prevDown = false;
    private prevLeft = false;
    private prevRight = false;
    private prevConfirm = false;
    private prevConfirmWithE = false;
    private prevBackSpace = false;
    private prevCrouch = false;
    private prevPause = false;
    private prevRetry = false;
    private prevLedgerV = false;
    private prevAnyKbPolled = false;

    private holdUpT = 0;
    private holdDownT = 0;
    private holdLeftT = 0;
    private holdRightT = 0;

    private imeNode: Node.Type | undefined;
    private imeSuppressedOnce = false;

    suppressIme(): void {
        if (!this.disableIme || this.imeNode === undefined) {
            return;
        }
        try {
            // Dora 的 Keyboard::detachIME 只有在 _imeHandler 非空时才派发 SDL_StopTextInput()；
            // 连续执行 attachIME() → detachIME() 可稳定触发 WIN_StopTextInput() 剥离 Windows TSF/HIMC。
            this.imeNode.attachIME();
            this.imeNode.detachIME();
            this.imeSuppressedOnce = true;
        } catch {
            // 无头或精简测试环境可能未挂载完整窗口 IME，静默忽略
        }
    }

    /** 切离键鼠模式、失焦或视口尺寸变更时重置鼠标位移基线，避免下次微动或缩屏误切。 */
    resetMouseMotionBaseline(): void {
        this.moveBaselineInited = false;
        this.moveAccumDist = 0;
        this.moveWindowElapsed = 0;
        this.pendingMouseIntentMoved = false;
        this.pendingMouseMoveSeq = 0;
    }

    clearTransient(): void {
        this.pendingLeftPressed = false;
        this.pendingLeftHeld = false;
        this.pendingLeftReleased = false;
        this.deferredLeftRelease = false;
        this.pendingRightPressed = false;
        this.pendingRightHeld = false;
        this.hasPendingClickPos = false;
        this.pendingWheelY = 0;
        this.pendingKbPressed = false;
        this.pendingKbActionSeq = 0;
        this.pendingMouseActionSeq = 0;
        this.resetMouseMotionBaseline();
        this.pendingLedgerToggle = false;
        this.pendingPausePressed = false;
        this.pendingBackSpacePressed = false;
        this.pendingConfirm = false;
        this.pendingInteractConfirm = false;
        this.pendingRetryTap = false;
        this.holdUpT = 0;
        this.holdDownT = 0;
        this.holdLeftT = 0;
        this.holdRightT = 0;
        this.prevMouseLeft = false;
        this.prevMouseRight = false;
        if (this.latchTouchEvents) {
            try {
                if (Mouse.leftButtonPressed) {
                    this.ignoreStuckLeft = true;
                }
                if (Mouse.rightButtonPressed) {
                    this.ignoreStuckRight = true;
                }
            } catch {
                // ignore
            }
        }
    }

    /** 供无头回归测试直接注入原生鼠标移动、点击或滚轮（与 Dora 回调走完全相同的内部路径）。 */
    injectMouseEvent(phase: "began" | "ended" | "move" | "wheel", x: number, y: number, button: number = 1): void {
        if (phase === "move") {
            this.recordNativeMouseMove(x, y);
        } else if (phase === "began") {
            this.recordMouseButtonBegan(x, y, button, true);
        } else if (phase === "ended") {
            this.recordMouseButtonEnded(button, true);
        } else if (phase === "wheel") {
            this.recordMouseWheel(x, y);
        }
    }

    private recordNativeMouseMove(viewX: number, viewY: number): void {
        this.nativeMouseX = viewX;
        this.nativeMouseY = viewY;
        this.hasNativeMousePos = true;

        if (!this.moveBaselineInited) {
            this.moveBaseX = viewX;
            this.moveBaseY = viewY;
            this.moveBaselineInited = true;
            this.moveAccumDist = 0;
            this.moveWindowElapsed = 0;
            return;
        }

        const dx = viewX - this.moveBaseX;
        const dy = viewY - this.moveBaseY;
        this.moveBaseX = viewX;
        this.moveBaseY = viewY;

        const step = Math.sqrt(dx * dx + dy * dy);
        if (step <= 0.01) {
            return;
        }

        this.moveAccumDist += step;
        this.moveWindowElapsed = 0;
        const thresh = Math.max(14, Math.min(36, this.mouseMoveSwitchPx * this.lastUiScale));
        if (this.moveAccumDist >= thresh) {
            this.pendingMouseIntentMoved = true;
            this.pendingMouseMoveSeq = nextInputEventSeq();
            this.moveAccumDist = 0;
        }
    }

    private recordMouseButtonBegan(viewX: number, viewY: number, mouseButton: number, isMouse: boolean): void {
        this.nativeMouseX = viewX;
        this.nativeMouseY = viewY;
        this.hasNativeMousePos = true;
        this.moveBaseX = viewX;
        this.moveBaseY = viewY;
        this.moveBaselineInited = true;

        if (isMouse && mouseButton === 2) {
            this.pendingRightPressed = true;
            this.pendingRightHeld = true;
            this.ignoreStuckRight = false;
            this.pendingClickX = viewX;
            this.pendingClickY = viewY;
            this.hasPendingClickPos = true;
            this.pendingMouseActionSeq = nextInputEventSeq();
        } else if (!isMouse || mouseButton === 1) {
            this.pendingLeftPressed = true;
            this.pendingLeftHeld = true;
            this.ignoreStuckLeft = false;
            this.pendingClickX = viewX;
            this.pendingClickY = viewY;
            this.hasPendingClickPos = true;
            this.pendingMouseActionSeq = nextInputEventSeq();
        } else if (isMouse && mouseButton === 3) {
            this.pendingMouseActionSeq = nextInputEventSeq();
        }
    }

    private recordMouseButtonEnded(mouseButton: number, isMouse: boolean): void {
        if (isMouse && mouseButton === 2) {
            this.pendingRightHeld = false;
        } else if (!isMouse || mouseButton === 1) {
            this.pendingLeftHeld = false;
            this.pendingLeftReleased = true;
        }
    }

    private recordMouseWheel(dx: number, dy: number): void {
        this.pendingWheelY += dy;
        if (Math.abs(dy) > 0.001 || Math.abs(dx) > 0.001) {
            this.pendingMouseActionSeq = nextInputEventSeq();
        }
    }

    attach(parent: Node.Type, hooks: TargetAttachHooks, options?: KbmPollerOptions): void {
        this.latchTouchEvents = options?.latchTouchEvents !== false;
        this.disableIme = options?.disableIme === true;
        if (options?.mouseMoveSwitchPx !== undefined && options.mouseMoveSwitchPx > 0) {
            this.mouseMoveSwitchPx = options.mouseMoveSwitchPx;
        }

        parent.onKeyDown((key: KeyName) => {
            const keyStr = key as unknown as string;
            if (isIgnoredSystemKey(keyStr)) {
                return;
            }
            this.pendingKbPressed = true;
            this.pendingKbActionSeq = nextInputEventSeq();
            if (hooks.onFirstUserGesture !== undefined) {
                hooks.onFirstUserGesture();
            }
            if (this.disableIme && !this.imeSuppressedOnce) {
                this.suppressIme();
            }
            if (key === KeyName.F11
                || (key === KeyName.Return
                    && (Keyboard.isKeyPressed(KeyName.LAlt) || Keyboard.isKeyPressed(KeyName.RAlt)))) {
                if (hooks.onToggleFullscreen !== undefined) {
                    hooks.onToggleFullscreen();
                }
                return;
            }
            if (key === KeyName.Return || key === KeyName.Space) {
                this.pendingConfirm = true;
            } else if (key === KeyName.E) {
                this.pendingInteractConfirm = true;
            } else if (key === KeyName.V) {
                this.pendingLedgerToggle = true;
            } else if (key === KeyName.Escape) {
                this.pendingPausePressed = true;
            } else if (key === KeyName.BackSpace) {
                this.pendingBackSpacePressed = true;
            } else if (key === KeyName.R) {
                this.pendingRetryTap = true;
            }
            if (hooks.onKeyDownEvent !== undefined) {
                hooks.onKeyDownEvent(keyStr);
            }
        });

        // 全屏非吞噬节点：显式设置大尺寸以同时命中 Dora NodeTouchHandler::down/up/mouseMove/wheel
        const pointerNode = Node();
        pointerNode.size = Size(16384, 16384);
        pointerNode.anchor = Vec2(0.5, 0.5);
        pointerNode.position = Vec2(0, 0);
        pointerNode.order = 120;
        pointerNode.swallowTouches = false;
        pointerNode.swallowMouseWheel = false;
        pointerNode.touchEnabled = true;
        pointerNode.onTapBegan((touch: Touch.Type) => {
            const isMouse = touch.fromMouse === true;
            if (!isMouse && !this.latchTouchEvents) {
                return;
            }
            if (hooks.onFirstUserGesture !== undefined) {
                hooks.onFirstUserGesture();
            }
            if (this.disableIme && !this.imeSuppressedOnce) {
                this.suppressIme();
            }
            const vl = touch.viewLocation;
            this.recordMouseButtonBegan(vl.x, vl.y, touch.mouseButton, isMouse);
        });
        pointerNode.onTapEnded((touch: Touch.Type) => {
            const isMouse = touch.fromMouse === true;
            if (!isMouse && !this.latchTouchEvents) {
                return;
            }
            this.recordMouseButtonEnded(touch.mouseButton, isMouse);
        });
        pointerNode.onMouseMove((touch: Touch.Type) => {
            if (touch.fromMouse === false) {
                return;
            }
            const vl = touch.viewLocation;
            this.recordNativeMouseMove(vl.x, vl.y);
        });
        pointerNode.onMouseWheel((delta: Vec2.Type) => {
            this.recordMouseWheel(delta.x, delta.y);
        });
        pointerNode.gslot("AppEvent", (eventType: string) => {
            if (eventType === "WindowFocusLost") {
                this.clearTransient();
                return;
            }
            if (eventType === "WindowFocusGained" || eventType === "WindowShown") {
                this.resetMouseMotionBaseline();
                if (this.disableIme) {
                    this.suppressIme();
                }
            }
        });
        pointerNode.addTo(parent);

        if (this.disableIme) {
            const imeGuard = Node();
            imeGuard.visible = false;
            imeGuard.addTo(parent);
            this.imeNode = imeGuard;
            // 启动窗口完成聚焦后的第 3 与第 15 帧各压制一次 IME，然后自动卸载定时器零开销
            let bootFrames = 0;
            imeGuard.schedule(() => {
                bootFrames += 1;
                if (bootFrames === 3 || bootFrames === 15) {
                    this.suppressIme();
                }
                return bootFrames >= 15;
            });
        }
    }

    private stepRepeat(held: boolean, prevHeld: boolean, holdT: number, dt: number): [boolean, number] {
        if (!held) {
            return [false, 0];
        }
        if (!prevHeld) {
            return [true, 0];
        }
        const nextT = holdT + dt;
        if (nextT >= NAV_REPEAT_DELAY) {
            return [true, NAV_REPEAT_DELAY - NAV_REPEAT_INTERVAL];
        }
        return [false, nextT];
    }

    sample(vp: StageViewport, dt: number = 1 / 60): KbmSample {
        const safeDt = Math.min(0.05, Math.max(0.001, dt));
        this.lastUiScale = Math.max(0.25, vp.uiScale > 0 ? vp.uiScale : 1);

        // 视口缩放/横竖屏切换时重置鼠标位移基线，彻底避免缩放比例变化被误判成鼠标移动
        const vpChanged = this.lastVpW > 0 && this.lastVpH > 0
            && (Math.abs(vp.fullW - this.lastVpW) > 1 || Math.abs(vp.fullH - this.lastVpH) > 1);
        this.lastVpW = vp.fullW;
        this.lastVpH = vp.fullH;
        if (vpChanged) {
            this.resetMouseMotionBaseline();
        }

        if (this.moveAccumDist > 0) {
            this.moveWindowElapsed += safeDt;
            if (this.moveWindowElapsed >= MOUSE_MOVE_WINDOW_SEC) {
                this.moveAccumDist = 0;
                this.moveWindowElapsed = 0;
            }
        }

        // 1. 鼠标坐标解析：三模端优先使用原生事件坐标（彻底隔离 SDL_TOUCH_MOUSEID），Windows 端保留物理 Mouse 轮询
        const vs = App.visualSize;
        const vw = View.size.width > 0 ? View.size.width : vp.fullW;
        const vh = View.size.height > 0 ? View.size.height : vp.fullH;
        const sw = vs.width > 0 ? vs.width : 1;
        const sh = vs.height > 0 ? vs.height : 1;
        let fullX: number;
        let fullY: number;
        if (this.hasPendingClickPos) {
            fullX = this.pendingClickX;
            fullY = this.pendingClickY;
            this.hasPendingClickPos = false;
        } else if (!this.latchTouchEvents && this.hasNativeMousePos) {
            fullX = this.nativeMouseX;
            fullY = this.nativeMouseY;
        } else {
            const p = Mouse.position;
            fullX = p.x * vw / sw;
            fullY = vh - (p.y * vh / sh);
        }

        // 三模端（latchTouchEvents = false）严禁从可能被触屏污染的 Mouse.left/rightButtonPressed 合成点击
        let polledLeft = false;
        let polledRight = false;
        if (this.latchTouchEvents) {
            const rawLeft = Mouse.leftButtonPressed;
            if (this.ignoreStuckLeft && !rawLeft) {
                this.ignoreStuckLeft = false;
            }
            polledLeft = this.ignoreStuckLeft ? false : rawLeft;

            const rawRight = Mouse.rightButtonPressed;
            if (this.ignoreStuckRight && !rawRight) {
                this.ignoreStuckRight = false;
            }
            polledRight = this.ignoreStuckRight ? false : rawRight;
        }

        let mouseLeft: boolean;
        let mouseLeftPressed: boolean;
        let mouseLeftReleased: boolean;
        if (this.pendingLeftPressed) {
            mouseLeftPressed = true;
            mouseLeft = true;
            mouseLeftReleased = false;
            if (this.pendingLeftReleased && !polledLeft && !this.pendingLeftHeld) {
                // 同帧按下并抬起：本帧稳定给出 pressed/held=true，下一帧补发 released=true
                this.deferredLeftRelease = true;
            }
            this.pendingLeftPressed = false;
            this.pendingLeftReleased = false;
        } else if (this.deferredLeftRelease) {
            this.deferredLeftRelease = false;
            mouseLeft = polledLeft || this.pendingLeftHeld;
            mouseLeftPressed = false;
            mouseLeftReleased = !mouseLeft;
        } else {
            mouseLeft = polledLeft || this.pendingLeftHeld;
            mouseLeftPressed = mouseLeft && !this.prevMouseLeft;
            mouseLeftReleased = (!mouseLeft && this.prevMouseLeft) || this.pendingLeftReleased;
            this.pendingLeftReleased = false;
        }

        let mouseRight: boolean;
        let mouseRightPressed: boolean;
        if (this.pendingRightPressed) {
            mouseRightPressed = true;
            mouseRight = true;
            this.pendingRightPressed = false;
        } else {
            mouseRight = polledRight || this.pendingRightHeld;
            mouseRightPressed = mouseRight && !this.prevMouseRight;
        }

        const mouseIntentMoved = this.pendingMouseIntentMoved;
        let kbmMotionSeq = this.pendingMouseMoveSeq;
        this.pendingMouseIntentMoved = false;
        this.pendingMouseMoveSeq = 0;

        let mouseMoved: boolean;
        if (!this.latchTouchEvents) {
            // 三模端仅认原生 onMouseMove 跨阈值的主动鼠标位移，彻底屏蔽触屏与缩屏假移动
            mouseMoved = mouseIntentMoved;
        } else {
            const polledMoved = this.rawMouseInited && !vpChanged
                && (Math.abs(fullX - this.rawMouseX) + Math.abs(fullY - this.rawMouseY) >= 2.0);
            mouseMoved = mouseIntentMoved || polledMoved;
            if (mouseMoved && kbmMotionSeq === 0) {
                kbmMotionSeq = nextInputEventSeq();
            }
        }

        const mouseClicked = mouseLeftPressed || mouseRightPressed;
        const mouseWheelY = this.pendingWheelY;
        this.pendingWheelY = 0;
        const mouseWheelMoved = Math.abs(mouseWheelY) > 0.001;
        const anyRealMouseEvent = mouseClicked || mouseWheelMoved || mouseIntentMoved;

        let mouseActionSeq = this.pendingMouseActionSeq;
        this.pendingMouseActionSeq = 0;
        if ((mouseClicked || mouseWheelMoved) && mouseActionSeq === 0) {
            mouseActionSeq = nextInputEventSeq();
        }

        this.rawMouseX = fullX;
        this.rawMouseY = fullY;
        this.rawMouseInited = true;
        this.prevMouseLeft = mouseLeft;
        this.prevMouseRight = mouseRight;

        const stX = vp.stageW > 0 ? vp.stageX : 0;
        const stY = vp.stageH > 0 ? vp.stageY : 0;
        const stW = vp.stageW > 0 ? vp.stageW : vw;
        const stH = vp.stageH > 0 ? vp.stageH : vh;
        const mouseStageX = fullX - stX;
        const mouseStageY = fullY - stY;
        const mouseInsideStage = mouseStageX >= 0 && mouseStageX <= stW && mouseStageY >= 0 && mouseStageY <= stH;

        // 2. 单点轮询物理键盘
        const left = Keyboard.isKeyPressed(KeyName.A) || Keyboard.isKeyPressed(KeyName.Left);
        const right = Keyboard.isKeyPressed(KeyName.D) || Keyboard.isKeyPressed(KeyName.Right);
        const up = Keyboard.isKeyPressed(KeyName.W) || Keyboard.isKeyPressed(KeyName.Up);
        const down = Keyboard.isKeyPressed(KeyName.S) || Keyboard.isKeyPressed(KeyName.Down);
        const jump = Keyboard.isKeyPressed(KeyName.Space);
        const crouch = Keyboard.isKeyPressed(KeyName.LCtrl) || Keyboard.isKeyPressed(KeyName.RCtrl) || Keyboard.isKeyPressed(KeyName.C);
        const cover = Keyboard.isKeyPressed(KeyName.LShift) || Keyboard.isKeyPressed(KeyName.RShift);
        const interact = Keyboard.isKeyPressed(KeyName.E);
        const aim = Keyboard.isKeyPressed(KeyName.F);
        const flare = Keyboard.isKeyPressed(KeyName.Q);
        const pause = Keyboard.isKeyPressed(KeyName.Escape);
        const retry = Keyboard.isKeyPressed(KeyName.R);
        const toggleView = Keyboard.isKeyPressed(KeyName.G);
        const tab = Keyboard.isKeyPressed(KeyName.Tab);
        const ledgerV = Keyboard.isKeyPressed(KeyName.V);
        const ret = Keyboard.isKeyPressed(KeyName.Return);
        const bs = Keyboard.isKeyPressed(KeyName.BackSpace);
        const n1 = Keyboard.isKeyPressed(KeyName.Num1);
        const n2 = Keyboard.isKeyPressed(KeyName.Num2);
        const n3 = Keyboard.isKeyPressed(KeyName.Num3);

        const confirm = ret || jump;
        const confirmWithE = confirm || interact;

        const [navUp, nextUpT] = this.stepRepeat(up, this.prevUp, this.holdUpT, safeDt);
        const [navDown, nextDownT] = this.stepRepeat(down, this.prevDown, this.holdDownT, safeDt);
        const [navLeft, nextLeftT] = this.stepRepeat(left, this.prevLeft, this.holdLeftT, safeDt);
        const [navRight, nextRightT] = this.stepRepeat(right, this.prevRight, this.holdRightT, safeDt);
        this.holdUpT = nextUpT;
        this.holdDownT = nextDownT;
        this.holdLeftT = nextLeftT;
        this.holdRightT = nextRightT;

        const navConfirm = this.pendingConfirm || (confirm && !this.prevConfirm);
        const uiConfirmWithE = this.pendingConfirm || this.pendingInteractConfirm || (confirmWithE && !this.prevConfirmWithE);
        const uiBackSpace = (bs && !this.prevBackSpace) || this.pendingBackSpacePressed;
        const crouchPressed = crouch && !this.prevCrouch;
        const pausePressed = (pause && !this.prevPause) || this.pendingPausePressed;
        const retryTapPressed = (retry && !this.prevRetry) || this.pendingRetryTap;
        const ledgerTogglePressed = (ledgerV && !this.prevLedgerV) || this.pendingLedgerToggle;

        this.pendingBackSpacePressed = false;
        this.pendingConfirm = false;
        this.pendingInteractConfirm = false;
        this.pendingPausePressed = false;
        this.pendingRetryTap = false;
        this.pendingLedgerToggle = false;

        const anyKbPolled = left || right || up || down || jump || crouch || cover
            || interact || aim || flare || pause || retry || toggleView || tab
            || ledgerV || n1 || n2 || n3 || ret || bs;
        const kbEdgePolled = (anyKbPolled && !this.prevAnyKbPolled)
            || navConfirm || uiConfirmWithE || uiBackSpace || crouchPressed
            || pausePressed || retryTapPressed || ledgerTogglePressed;
        const kbPressed = this.pendingKbPressed || kbEdgePolled;
        let kbActionSeq = this.pendingKbActionSeq;
        this.pendingKbPressed = false;
        this.pendingKbActionSeq = 0;
        if (kbPressed && kbActionSeq === 0) {
            kbActionSeq = nextInputEventSeq();
        }

        const kbmActionSeq = kbActionSeq > mouseActionSeq ? kbActionSeq : mouseActionSeq;

        this.prevUp = up;
        this.prevDown = down;
        this.prevLeft = left;
        this.prevRight = right;
        this.prevConfirm = confirm;
        this.prevConfirmWithE = confirmWithE;
        this.prevBackSpace = bs;
        this.prevCrouch = crouch;
        this.prevPause = pause;
        this.prevRetry = retry;
        this.prevLedgerV = ledgerV;
        this.prevAnyKbPolled = anyKbPolled;

        const anyKb = anyKbPolled || kbPressed;

        return {
            mouseViewX: fullX,
            mouseViewY: fullY,
            mouseStageX,
            mouseStageY,
            mouseInsideStage,
            mouseLeft,
            mouseLeftPressed,
            mouseLeftReleased,
            mouseRight,
            mouseRightPressed,
            mouseMoved,
            mouseIntentMoved,
            mouseClicked,
            mouseWheelY,
            mouseWheelMoved,
            anyRealMouseEvent,
            moveX: (right ? 1 : 0) - (left ? 1 : 0),
            moveY: (down ? 1 : 0) - (up ? 1 : 0),
            jump,
            crouch,
            crouchPressed,
            cover,
            interact,
            aim,
            flare,
            pause,
            pausePressed,
            retry,
            retryTapPressed,
            toggleView,
            tab,
            pick: n1 ? 1 : (n2 ? 2 : (n3 ? 3 : 0)),
            anyKb,
            kbPressed,
            ledgerTogglePressed,
            kbmActionSeq,
            kbmMotionSeq,
            navUp,
            navDown,
            navLeft,
            navRight,
            navConfirm,
            navBack: false,
            uiConfirmWithE,
            uiBackSpace,
        };
    }
}
