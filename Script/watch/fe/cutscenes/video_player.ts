/**
 * 《向西守望》原生电影过场播放器（video_player.ts）。
 *
 * 基于 Dora SSR 原生 VideoNode（.ogv Ogg Theora + Vorbis 音画同步）：
 * - 统一适配 2.35:1 院线宽银幕（960×408 @ 24fps），横屏/竖屏/掌机自动等比缩放加纯黑影院遮幅；
 * - 内置宋体时间轴字幕轨、右上跳过提示、音量同步与暂停严格冻结；
 * - 当目标 .ogv 尚未生成或解码失败时优雅跳过并立即触发完成回调，绝不卡死主流程。
 */

import { AudioSource, Color, Content, DrawNode, Node, Rect, TextAlign, Vec2, VideoNode } from "Dora";
import { Input } from "Script/watch/input";
import { TextPool } from "Script/watch/fe/ui/textpool";
import { PALETTE, toColor } from "Script/watch/fe/theme";

export type CinematicVideoId =
    | "brand_intro"
    | "prologue_raid"
    | "gate_farewell"
    | "outside_sewing"
    | "well_matchcut";

export interface VideoSubtitleCue {
    t0: number;
    t1: number;
    speaker?: string;
    text: string;
}

export interface CinematicVideoSpec {
    id: CinematicVideoId;
    path: string;
    durationSec: number;
    skippable: boolean;
    subtitles: readonly VideoSubtitleCue[];
}

export const CINEMATIC_VIDEOS: Record<CinematicVideoId, CinematicVideoSpec> = {
    brand_intro: {
        id: "brand_intro",
        path: "assets/video/brand_intro.ogv",
        durationSec: 6.0,
        skippable: true,
        subtitles: [],
    },
    prologue_raid: {
        id: "prologue_raid",
        path: "assets/video/prologue_raid.ogv",
        durationSec: 14.0,
        skippable: true,
        subtitles: [
            { t0: 0.6, t1: 4.0, speaker: "父", text: "小满，醒醒！倭寇破城了……别哭，快钻到柜子后头。" },
            { t0: 5.0, t1: 9.2, speaker: "父", text: "快躲好！千万别出声！" },
            { t0: 10.2, t1: 13.6, text: "火光卷过门缝，豁口瓷碗滚落门槛。" },
        ],
    },
    gate_farewell: {
        id: "gate_farewell",
        path: "assets/video/gate_farewell.ogv",
        durationSec: 10.0,
        skippable: true,
        subtitles: [
            { t0: 0.5, t1: 4.5, speaker: "小满", text: "哥！你别关门……要是数到二十你还没出来呢？！" },
            { t0: 4.8, t1: 8.8, speaker: "周戍", text: "小满，慢慢数到二十……别回头，往北塔走。" },
        ],
    },
    outside_sewing: {
        id: "outside_sewing",
        path: "assets/video/outside_sewing.ogv",
        durationSec: 8.0,
        skippable: true,
        subtitles: [
            { t0: 0.8, t1: 4.5, speaker: "小满", text: "这块旧红布……是娘当年亲手缝上的。" },
            { t0: 4.8, t1: 7.6, speaker: "小满", text: "哥的蓝布袖口上，也是娘补的六针。" },
        ],
    },
    well_matchcut: {
        id: "well_matchcut",
        path: "assets/video/well_matchcut.ogv",
        durationSec: 10.0,
        skippable: true,
        subtitles: [
            { t0: 1.0, t1: 4.8, text: "青苔古井泛起微光，水底静卧着那枚辨西古铜器。" },
            { t0: 5.6, t1: 9.4, text: "水波流转，数百年光阴化作展柜玻璃的一抹冷光。" },
        ],
    },
};

export class CinematicVideoPlayer {
    private host: Node.Type;
    private videoNode: VideoNode.Type | undefined;
    private currentSpec: CinematicVideoSpec | undefined;
    private elapsed = 0;
    private ended = false;
    private skipHold = 0;
    private paused = false;
    private volume = 1.0;

    constructor(parent: Node.Type, order: number = 55) {
        this.host = Node();
        this.host.order = order;
        this.host.visible = false;
        this.host.addTo(parent);
    }

    isActive(): boolean {
        return this.currentSpec !== undefined && !this.ended;
    }

    getCurrentId(): CinematicVideoId | undefined {
        return this.currentSpec?.id;
    }

    /** 尝试播放指定电影过场；若 .ogv 资源不存在返回 false 以便立即回退实机 3D */
    play(id: CinematicVideoId, volume: number = 1.0): boolean {
        this.stop();
        const spec = CINEMATIC_VIDEOS[id];
        if (spec === undefined || !Content.exist(spec.path)) {
            return false;
        }
        try {
            const node = VideoNode(spec.path, false);
            if (node === undefined) {
                return false;
            }
            this.currentSpec = spec;
            this.videoNode = node;
            this.elapsed = 0;
            this.ended = false;
            this.skipHold = 0;
            this.paused = false;
            this.volume = Math.max(0, Math.min(1, volume));
            node.onVideoEnd(() => {
                this.ended = true;
            });
            this.host.addChild(node);
            this.host.visible = true;
            this.applyAudioVolume();
            return true;
        } catch {
            this.stop();
            return false;
        }
    }

    setVolume(vol: number): void {
        this.volume = Math.max(0, Math.min(1, vol));
        this.applyAudioVolume();
    }

    private applyAudioVolume(): void {
        if (this.videoNode === undefined) return;
        const audioChild = this.videoNode.getChildByTag("VideoAudio") as AudioSource.Type | undefined;
        if (audioChild !== undefined) {
            audioChild.volume = this.volume;
        }
    }

    setPaused(paused: boolean): void {
        if (this.paused === paused) return;
        this.paused = paused;
        if (this.videoNode !== undefined) {
            if (paused) {
                this.videoNode.pause();
            } else {
                this.videoNode.resume();
            }
        }
    }

    stop(): void {
        if (this.videoNode !== undefined) {
            this.videoNode.removeFromParent();
            this.videoNode = undefined;
        }
        this.currentSpec = undefined;
        this.elapsed = 0;
        this.ended = false;
        this.skipHold = 0;
        this.paused = false;
        this.host.visible = false;
    }

    /** 每帧更新布局、字幕与跳过响应；返回 true 表示本帧仍由电影过场全屏接管 */
    updateAndDraw(
        dt: number,
        input: Input,
        uiDraw: DrawNode.Type,
        texts: TextPool,
        stageW: number,
        stageH: number,
        uiW: number,
        uiH: number,
    ): boolean {
        if (this.currentSpec === undefined || this.videoNode === undefined) {
            return false;
        }
        const safeDt = this.paused ? 0 : Math.max(0, Math.min(0.05, dt));
        this.elapsed += safeDt;
        this.applyAudioVolume();

        // 影院纯黑底幕
        uiDraw.drawRect(Rect(0, 0, uiW, uiH), Color(4, 5, 8, 255));

        // 居中自适应缩放（严格与 uiLayer 坐标系一致，保持 2.35:1 原始宽高比不拉伸）
        const vidSize = this.videoNode.size;
        const vw = Math.max(1, vidSize.width);
        const vh = Math.max(1, vidSize.height);
        const scale = Math.min(uiW / vw, uiH / vh);
        this.videoNode.position = Vec2(uiW * 0.5, uiH * 0.5);
        this.videoNode.scaleX = scale;
        this.videoNode.scaleY = scale;
        void stageW;
        void stageH;

        // 字幕轨（压在下黑边中央）
        const curT = Math.max(this.elapsed, this.videoNode.currentTime);
        for (const cue of this.currentSpec.subtitles) {
            if (curT >= cue.t0 && curT <= cue.t1) {
                const line = cue.speaker !== undefined ? (cue.speaker + "：「" + cue.text + "」") : cue.text;
                texts.put(
                    "sm",
                    line,
                    uiW * 0.5,
                    48,
                    toColor(PALETTE.textBright, 245),
                    0.5,
                    0.5,
                    TextAlign.Center,
                    1.2,
                    1.0,
                    0.08,
                );
                break;
            }
        }

        // 跳过机制（播满 0.6s 后允许按确认/Esc/点击跳过，避免误触）
        if (this.currentSpec.skippable && this.elapsed > 0.6) {
            const skipTrig = input.navConfirm || input.navBack || input.uiPressed || input.interact.pressed;
            if (skipTrig) {
                this.skipHold += 1;
                if (this.skipHold >= 1) {
                    this.ended = true;
                }
            }
            texts.put(
                "xs",
                "按 确认 / Esc / 点击 跳过过场",
                uiW - 28,
                uiH - 26,
                toColor(PALETTE.textDim, 190),
                1,
                0.5,
                TextAlign.Right,
                0.6,
                0.9,
                0.06,
            );
        }

        if (this.ended || this.elapsed > this.currentSpec.durationSec + 1.5) {
            this.stop();
            return false;
        }
        return true;
    }
}
