/**
 * 《向西守望》纯 3D 前端 UI 插件协议（plugins.ts）。
 * 全面移除旧 2D 舞台/精灵/伪低模钩子，仅保留全速 UI 覆盖与过场字幕层契约
 * （供 ReloadWheelPlugin / CraftBenchPlugin / RoguelikeUiPlugin 挂载）。
 */

import { DrawNode } from "Dora";
import { Play } from "Script/watch/play";
import { Input } from "Script/watch/input";
import { SafeInsets } from "Script/watch/platform";
import { FrameEvents } from "Script/watch/fe/adapter";
import { AssetSlotHost } from "Script/watch/fe/assets";
import { AudioDirector } from "Script/watch/fe/audio";
import { CameraDirector } from "Script/watch/fe/camera";
import { DualRouteSnapshot } from "Script/watch/fe/contract";
import { TextPool } from "Script/watch/fe/ui/textpool";

export interface FePluginContext {
    p: Play;
    view: DualRouteSnapshot;
    events: FrameEvents;
    input: Input;
    cam: CameraDirector;
    audio: AudioDirector;
    uiArt: AssetSlotHost;
    uiMask: DrawNode.Type;
    texts: TextPool;
    /** 世界表现层增量时间（暂停为 0；换弹慢时期间为 rawDt * timeScale） */
    worldDt: number;
    /** 全速 UI 增量时间（暂停为 0；换弹慢时期间保持 1x 全速） */
    uiDt: number;
    w: number;
    h: number;
    uiW: number;
    uiH: number;
    uiScale: number;
    safeUi?: SafeInsets;
    paused: boolean;
}

export interface FeRenderPlugin {
    readonly id: string;
    onBindPlay?(p: Play, view: DualRouteSnapshot): void;
    update?(ctx: FePluginContext): void;
    /** 叠加世界投影辅助标记（例如三筹落印归身轨迹） */
    drawWorldOverlay?(
        overlayDraw: DrawNode.Type,
        overlayGlow: DrawNode.Type,
        ctx: FePluginContext,
    ): void;
    /** 全速 UI 覆盖层（3×3 换弹线盘、工台改制面板、三筹选卡），返回 true 时同帧隐藏常规准星 */
    drawFullSpeedUi?(
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiArt: AssetSlotHost,
        uiGlow: DrawNode.Type,
        ctx: FePluginContext,
    ): boolean;
}
