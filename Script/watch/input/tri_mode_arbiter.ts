/**
 * 《向西守望》三模热切仲裁机（Minecraft 基岩版式 Last-Active-Wins）与跨端键鼠辅助器。
 *
 * 仲裁规则：
 * 1. 当用户在设置中手动锁定模式（modePref !== "auto"）时，强制保持所选模式；
 * 2. 当 modePref === "auto" 时：
 *    - 离散有效触发（键盘按下、鼠标点击/滚轮、真手指落屏、手柄按键/扳机边沿）优先级高于同帧连续位移；
 *    - 同优先级内，事件序号（seq）最大者——即时间上最后一次触发的设备——立刻胜出；
 *    - 本帧无新触发时保持当前模式（粘滞），不因摇杆静态漂移、窗口缩放或无输入而跳变。
 *
 * 注意：Windows 纯键鼠发行包不打包本模块。
 */

import { InputMode, InputModePref } from "Script/watch/controls_config";

export interface TriModeArbitrationInput {
    modePref: InputModePref;
    currentMode: InputMode;
    supportedModes: readonly InputMode[];
    kbmActionSeq: number;
    kbmMotionSeq: number;
    touchActionSeq: number;
    gamepadActionSeq: number;
    gamepadMotionSeq: number;
}

export interface TriModeArbitrationResult {
    nextMode: InputMode;
    switched: boolean;
    prevMode: InputMode;
    /** 触发本次切换或本帧胜出的模式（无新活动时为 undefined）。 */
    winningSource: InputMode | undefined;
}

function isModeSupported(modes: readonly InputMode[], mode: InputMode): boolean {
    for (let i = 0; i < modes.length; i++) {
        if (modes[i] === mode) {
            return true;
        }
    }
    return false;
}

function clampToSupported(modes: readonly InputMode[], preferred: InputMode, fallback: InputMode): InputMode {
    if (isModeSupported(modes, preferred)) {
        return preferred;
    }
    if (isModeSupported(modes, fallback)) {
        return fallback;
    }
    return modes[0] ?? fallback;
}

/** 纯函数：基于三源单调事件序号执行单帧 Minecraft 基岩版式模式仲裁。 */
export function arbitrateInputMode(req: TriModeArbitrationInput): TriModeArbitrationResult {
    const prevMode = clampToSupported(req.supportedModes, req.currentMode, "kbm");

    if (req.modePref !== "auto") {
        const locked = clampToSupported(req.supportedModes, req.modePref, prevMode);
        return {
            nextMode: locked,
            switched: locked !== prevMode,
            prevMode,
            winningSource: locked !== prevMode ? locked : undefined,
        };
    }

    // 1. 离散触发优先（按键 / 点击 / 滚轮 / 真手指落屏 / 手柄按键与扳机边沿）
    let bestActionSeq = 0;
    let bestActionMode: InputMode | undefined;

    if (req.kbmActionSeq > bestActionSeq && isModeSupported(req.supportedModes, "kbm")) {
        bestActionSeq = req.kbmActionSeq;
        bestActionMode = "kbm";
    }
    if (req.touchActionSeq > bestActionSeq && isModeSupported(req.supportedModes, "touch")) {
        bestActionSeq = req.touchActionSeq;
        bestActionMode = "touch";
    }
    if (req.gamepadActionSeq > bestActionSeq && isModeSupported(req.supportedModes, "gamepad")) {
        bestActionSeq = req.gamepadActionSeq;
        bestActionMode = "gamepad";
    }

    if (bestActionMode !== undefined) {
        return {
            nextMode: bestActionMode,
            switched: bestActionMode !== prevMode,
            prevMode,
            winningSource: bestActionMode,
        };
    }

    // 2. 连续意图运动次之（原生真实鼠标位移跨阈值 / 手柄摇杆主动推离或摆动）
    let bestMotionSeq = 0;
    let bestMotionMode: InputMode | undefined;

    if (req.kbmMotionSeq > bestMotionSeq && isModeSupported(req.supportedModes, "kbm")) {
        bestMotionSeq = req.kbmMotionSeq;
        bestMotionMode = "kbm";
    }
    if (req.gamepadMotionSeq > bestMotionSeq && isModeSupported(req.supportedModes, "gamepad")) {
        bestMotionSeq = req.gamepadMotionSeq;
        bestMotionMode = "gamepad";
    }

    if (bestMotionMode !== undefined) {
        return {
            nextMode: bestMotionMode,
            switched: bestMotionMode !== prevMode,
            prevMode,
            winningSource: bestMotionMode,
        };
    }

    // 3. 无新有效触发 → 粘滞维持当前模式
    return {
        nextMode: prevMode,
        switched: false,
        prevMode,
        winningSource: undefined,
    };
}

export const KBM_RETRY_HOLD_DEADZONE = 0.08;
export const KBM_RETRY_HOLD_DURATION = 0.65;

/**
 * 跨端共享的键鼠辅助状态机：
 * - 长按 R（0.65s）防误触重试与进度条输出；
 * - 可选蹲伏切换模式（crouchToggle，跳跃自动起身）。
 */
export class KbmAssistState {
    private crouchLatched = false;
    private retryHoldSec = 0;
    private retryFired = false;

    reset(keepCrouchToggle: boolean = false): void {
        this.retryHoldSec = 0;
        this.retryFired = false;
        if (!keepCrouchToggle) {
            this.crouchLatched = false;
        }
    }

    stepCrouch(rawCrouch: boolean, crouchPressed: boolean, jump: boolean, toggleEnabled: boolean): boolean {
        if (!toggleEnabled) {
            this.crouchLatched = false;
            return rawCrouch;
        }
        if (crouchPressed) {
            this.crouchLatched = !this.crouchLatched;
        }
        if (jump) {
            this.crouchLatched = false;
        }
        return this.crouchLatched;
    }

    stepRetryHold(retryHeld: boolean, dt: number): { triggered: boolean; progress: number } {
        const safeDt = Math.min(0.05, Math.max(0.001, dt));
        let triggered = false;
        if (retryHeld) {
            this.retryHoldSec += safeDt;
            if (this.retryHoldSec >= KBM_RETRY_HOLD_DURATION && !this.retryFired) {
                this.retryFired = true;
                triggered = true;
            }
        } else {
            this.retryHoldSec = 0;
            this.retryFired = false;
        }
        const progress = (!this.retryFired && this.retryHoldSec > KBM_RETRY_HOLD_DEADZONE)
            ? Math.min(1, (this.retryHoldSec - KBM_RETRY_HOLD_DEADZONE) / (KBM_RETRY_HOLD_DURATION - KBM_RETRY_HOLD_DEADZONE))
            : 0;
        return { triggered, progress };
    }
}
