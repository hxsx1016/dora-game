/**
 * 《向西守望》宋明清雅水墨叙事与高光演出层（V2 · 《饿殍》风流婉转之美）：
 * - 底部柔边烟黛字幕幕 + 上沿霜月游丝与海棠菱花微结（霞鹜新致宋清雅排印，零红方印干扰）；
 * - 切场烟岚流云章名横幅（龙藏体瘦逸行书 + 菱花点隔开）；
 * - 演出 1：城门「数到二十」—— 龙藏体中文大写数字（壹、贰……拾玖、贰拾）渗墨浮现；
 * - 演出 2：北塔尾声「登记簿末页」—— 640×440 高清宋明冷素宣纸页 + 明版朱丝栏 + 新致宋焦墨字 + 文人孤印「守望」。
 */

import { Color, DrawNode, Rect, TextAlign, Vec2 } from "Dora";
import { inReachDepth } from "Script/watch/depth";
import { CART_REACH, GATE_COUNT_END, GATE_ROUTE_PERCENT, gateCountAtTick, Play } from "Script/watch/play";
import { GamepadLayout, InputMode } from "Script/watch/controls_config";
import { SafeInsets, ZERO_SAFE_INSETS } from "Script/watch/platform";
import {
    MUTE_SFX_CAPTIONS,
    NEEDLE_NOTE_LINES,
    ScriptDialogueLine,
    SpeakerId,
    dialogueById,
    dialogueTierOf,
    speakerIdOf,
} from "Script/watch/dialogues";
import { FrameEvents } from "Script/watch/fe/adapter";
import { AssetSlotHost } from "Script/watch/fe/assets";
import { AudioDirector } from "Script/watch/fe/audio";
import { CameraDirector } from "Script/watch/fe/camera";
import { getActiveTarget } from "Script/watch/target";
import { TextPool } from "Script/watch/fe/ui/textpool";
import {
    PALETTE,
    RGBA,
    drawBlossomDot,
    drawHairline,
    drawLoneSeal,
    drawMistCurve,
    drawSilkRibbon,
    drawSilkVeil,
    fillRadialGlow,
    themeOf,
    toChineseUpper,
    toColor,
    visualTextWidth,
} from "Script/watch/fe/theme";

export function speakerAccentOf(sp: SpeakerId, urgent: boolean = false): RGBA {
    if (urgent) return PALETTE.rouge;
    if (sp === "zhoushu") return PALETTE.cyan;
    if (sp === "xiaoman") return PALETTE.amber;
    if (sp === "father") return PALETTE.amberDim;
    if (sp === "mother") return PALETTE.rougeSoft;
    if (sp === "raider") return PALETTE.rouge;
    if (sp === "guard") return PALETTE.amberCore;
    if (sp === "scavenger") return PALETTE.silkDim;
    return PALETTE.silkLine;
}

export function speakerSealOf(sp: SpeakerId): string {
    if (sp === "zhoushu") return "兄";
    if (sp === "xiaoman") return "妹";
    if (sp === "father") return "父";
    if (sp === "mother") return "母";
    if (sp === "raider") return "寇";
    if (sp === "scavenger") return "民";
    if (sp === "guard") return "卒";
    return "记";
}

function speakerPortraitPath(sp: SpeakerId): { path: string; wScale: number; hScale: number; yOff: number; smooth: boolean } | undefined {
    if (sp === "zhoushu") {
        return { path: "assets/art/actors-hd.clip|soldier_idle", wScale: 0.44, hScale: 0.92, yOff: -2, smooth: false };
    }
    if (sp === "xiaoman") {
        return { path: "assets/art/actors-hd.clip|child_idle", wScale: 0.42, hScale: 0.88, yOff: -2, smooth: false };
    }
    if (sp === "guard") {
        return { path: "assets/art/sprites_fe.clip|tower_guard_lantern", wScale: 0.62, hScale: 0.88, yOff: -1, smooth: false };
    }
    if (sp === "raider") {
        return { path: "assets/art/sprites.clip|enemy_idle", wScale: 0.56, hScale: 0.86, yOff: -1, smooth: false };
    }
    if (sp === "scavenger") {
        return { path: "assets/art/sprites.clip|scavenger_idle", wScale: 0.36, hScale: 0.86, yOff: -1, smooth: false };
    }
    if (sp === "father") {
        return { path: "assets/art/cutscene_story_parts.clip|prologue_father_hand", wScale: 0.86, hScale: 0.72, yOff: 0, smooth: true };
    }
    if (sp === "mother") {
        return { path: "assets/art/cutscene_story_parts.clip|f01_mother_stitch", wScale: 0.86, hScale: 0.68, yOff: 0, smooth: true };
    }
    return undefined;
}

/** 绘制宋明水墨角色肖像小圆窗（供 A 级演出对白框与过场插件复用） */
export function drawSpeakerPortrait(
    uiDraw: DrawNode.Type,
    uiInkDraw: DrawNode.Type,
    uiGlow: DrawNode.Type | undefined,
    art: AssetSlotHost,
    texts: TextPool,
    speaker: SpeakerId,
    cx: number,
    cy: number,
    size: number,
    alpha: number,
    urgent: boolean,
    slotPrefix: string,
): void {
    const a = Math.max(0, Math.min(1, alpha));
    if (a <= 0.02) {
        return;
    }
    const accent = speakerAccentOf(speaker, urgent);
    const half = size * 0.5;
    if (uiGlow !== undefined) {
        fillRadialGlow(
            uiGlow,
            cx,
            cy,
            half * 1.45,
            half * 1.35,
            toColor(accent, Math.round(52 * a)),
            toColor(accent, 0),
            12,
        );
    }
    // 暗墨方窗底 + 外重内细宋明双边框
    uiDraw.drawRect(
        Rect(cx - half, cy - half, size, size),
        Color(10, 14, 22, Math.round(238 * a)),
        1.2,
        toColor(accent, Math.round(210 * a)),
    );
    uiInkDraw.drawRect(
        Rect(cx - half + 3, cy - half + 3, size - 6, size - 6),
        Color(0, 0, 0, 0),
        0.65,
        toColor(PALETTE.silkDim, Math.round(118 * a)),
    );

    const spriteSpec = speakerPortraitPath(speaker);
    if (spriteSpec !== undefined) {
        art.tryPlacePath(
            spriteSpec.path,
            slotPrefix + "_portrait_" + speaker,
            cx,
            cy + spriteSpec.yOff,
            size * spriteSpec.wScale,
            size * spriteSpec.hScale,
            {
                anchorX: 0.5,
                anchorY: 0.5,
                preserveAspect: true,
                smooth: spriteSpec.smooth,
                opacity: 0.96 * a,
                layer: 4,
            },
        );
    } else {
        texts.put("md", speakerSealOf(speaker), cx, cy, toColor(accent), 0.5, 0.5, TextAlign.Center, 0, 0.92 * a, 0.08);
    }

    // 右下角极小角色印签（兄/妹/父/母/寇/民/卒）
    const tagSize = 17;
    const tx = cx + half - tagSize * 0.5 + 2;
    const ty = cy - half + tagSize * 0.5 - 2;
    uiInkDraw.drawRect(
        Rect(tx - tagSize * 0.5, ty - tagSize * 0.5, tagSize, tagSize),
        Color(12, 16, 24, Math.round(244 * a)),
        0.9,
        toColor(accent, Math.round(215 * a)),
    );
    texts.put("xs", speakerSealOf(speaker), tx, ty, toColor(urgent ? PALETTE.crimsonCore : accent), 0.5, 0.5, TextAlign.Center, 0, 0.98 * a, 0.06);
}

export interface CinematicDialogueOptions {
    speaker: SpeakerId;
    who: string;
    text: string;
    subText?: string;
    subAlpha?: number;
    urgent?: boolean;
    alpha: number;
    elapsed: number;
    cx: number;
    cy: number;
    maxW: number;
    slotPrefix: string;
    pulsePhase?: number;
}

/** 绘制 A 级主线演出对白框（含左侧角色肖像窗、独立说话人名牌、21px 清晰正文与入场微弹） */
export function drawCinematicDialoguePanel(
    uiDraw: DrawNode.Type,
    uiInkDraw: DrawNode.Type,
    uiGlow: DrawNode.Type | undefined,
    art: AssetSlotHost,
    texts: TextPool,
    opts: CinematicDialogueOptions,
): void {
    const enterK = Math.max(0, Math.min(1, opts.elapsed / 0.16));
    const ease = 1 - (1 - enterK) * (1 - enterK);
    const a = Math.max(0, Math.min(1, opts.alpha * (0.25 + 0.75 * ease)));
    if (a <= 0.02 || opts.text === "") {
        return;
    }
    const urgent = opts.urgent === true;
    const accent = speakerAccentOf(opts.speaker, urgent);
    const hasSub = opts.subText !== undefined && opts.subText !== "" && (opts.subAlpha ?? 1) > 0.02;
    const portraitSize = 52;
    const leftPad = 24;
    const portraitGap = 18;
    const rightPad = 28;
    const reservedLeft = leftPad + portraitSize + portraitGap;

    const mdW = visualTextWidth(opts.text, 21);
    const smW = visualTextWidth(opts.text, 18);
    const subW = hasSub ? visualTextWidth(opts.subText ?? "", 15) : 0;
    const maxBodyAvail = Math.max(300, opts.maxW - reservedLeft - rightPad);
    const useSmallBody = mdW > maxBodyAvail;
    const bodyW = useSmallBody ? smW : mdW;
    const panelW = Math.min(opts.maxW, Math.max(540, reservedLeft + Math.max(bodyW, subW) + rightPad));
    const panelH = hasSub ? 88 : 74;
    const lift = (1 - ease) * 8;
    const cy = opts.cy - lift;
    const leftX = opts.cx - panelW * 0.5;

    // 柔边烟黛长幕 + 极细角色主色外框 + 上沿游丝
    drawSilkVeil(uiDraw, art, opts.slotPrefix + "_veil", opts.cx, cy, panelW + 32, panelH + 8, urgent ? PALETTE.inkWarm : PALETTE.inkWash, 0.92 * a, 2);
    uiInkDraw.drawRect(
        Rect(leftX, cy - panelH * 0.5, panelW, panelH),
        Color(10, 13, 21, Math.round(168 * a)),
        1.0,
        toColor(accent, Math.round((urgent ? 185 : 135) * a)),
    );
    drawHairline(uiInkDraw, art, opts.slotPrefix + "_top", opts.cx, cy + panelH * 0.5, panelW * 0.76, accent, (urgent ? 0.85 : 0.68) * a, true, 3);

    // 左侧角色肖像圆/方窗
    drawSpeakerPortrait(
        uiDraw,
        uiInkDraw,
        uiGlow,
        art,
        texts,
        opts.speaker,
        leftX + leftPad + portraitSize * 0.5,
        cy,
        portraitSize,
        a,
        urgent,
        opts.slotPrefix,
    );

    // 右侧独立名牌 + 细丝分隔 + 正文
    const textX = leftX + reservedLeft;
    const nameLabel = opts.who !== "" ? opts.who : "见闻 · 细察";
    const nameY = hasSub ? cy + 25 : cy + 17;
    const bodyY = hasSub ? cy + 1 : cy - 11;

    texts.put("xs", nameLabel, textX, nameY, toColor(urgent ? PALETTE.crimsonCore : accent), 0, 0.5, TextAlign.Left, 2.0, 0.96 * a, 0.08);
    const nameW = visualTextWidth(nameLabel, 15) + 12;
    const divX0 = textX + nameW;
    const divX1 = leftX + panelW - rightPad;
    if (divX1 > divX0 + 24) {
        uiInkDraw.drawSegment(Vec2(divX0, nameY), Vec2(divX1, nameY), 0.7, toColor(accent, Math.round(92 * a)));
    }

    texts.put(
        useSmallBody ? "sm" : "md",
        opts.text,
        textX,
        bodyY,
        toColor(urgent ? PALETTE.crimsonCore : PALETTE.textBright),
        0,
        0.5,
        TextAlign.Left,
        useSmallBody ? 0.8 : 1.0,
        0.99 * a,
        0.08,
    );

    if (hasSub) {
        const sa = Math.max(0, Math.min(1, opts.subAlpha ?? 1)) * a;
        texts.put("xs", opts.subText ?? "", textX, cy - 24, toColor(PALETTE.amberCore), 0, 0.5, TextAlign.Left, 0.9, 0.94 * sa, 0.08);
    }

    // 右下角呼吸微星（提示正在演播）
    const pulse = 0.55 + 0.45 * Math.sin((opts.pulsePhase ?? opts.elapsed) * 3.8);
    drawBlossomDot(uiInkDraw, art, opts.slotPrefix + "_dot", leftX + panelW - 16, cy - panelH * 0.5 + 14, 8, accent, 0.80 * pulse * a, 4);
}

export class NarrativeRenderer {
    /** 当前电影遮幅展开比例（0..1） */
    letterbox = 0;
    /** 区域切场标题卡剩余显示时间（秒） */
    bannerT = 0;
    private bannerMax = 2.8;
    /** 墨幕切场转场进度（1 → 0） */
    wipeT = 0;
    private lastRoomKey = "";
    private time = 0;

    /** 非阻塞剧情对白队列（驱动 D01–D65 + G06 + 可选发现，与顶部操作指引严格分道） */
    private activeLine: ScriptDialogueLine | undefined;
    private activeLineT = 0;
    private activeLineElapsed = 0;
    private activeLineSeq = 0;
    private lastCuedSeq = 0;
    private queuedLines: ScriptDialogueLine[] = [];
    private triggeredBeats: Record<string, boolean> = {};
    private lastS2BoardOpen = false;
    private lastC1LatchRaised = false;
    private lastCartDocked = false;
    private lastEscortCalming = false;
    private lastFlashSeen = "";
    private gateHoldCleared = false;
    private lastGatepathCarry = false;
    private lastProloguePhase = "";
    /** 跨房残句防吞标记：正常推进切房时保留正在播的最后一句，但一旦新房触发正式对白立即礼让 */
    private isCarryOverLine = false;
    /** P03 递针套后右上角轻柔保留手书预览的余留计时（秒） */
    private notePeekT = 0;
    /** 调试/验收读数：最近一帧对白呈现模式与世界跟随气泡坐标 */
    private lastRenderMode: "none" | "bark" | "cinematic" = "none";
    private lastBubbleX = 0;
    private lastBubbleY = 0;
    /** 静音游玩方向性声效字幕（如 [两下轻敲] [砖地脆响]） */
    private muteCaption = "";
    private muteCaptionT = 0;

    onEnterRoom(roomKey: string, preserveCarryOver: boolean = false): void {
        const canCarry = preserveCarryOver
            && this.activeLine !== undefined
            && this.activeLine.id !== "D23"
            && this.activeLineT > 0.25
            && this.activeLineElapsed > 0.12
            && roomKey !== "gate"
            && roomKey !== "tower"
            && roomKey !== "museum"
            && roomKey !== "prologue";
        this.lastRoomKey = roomKey;
        this.bannerT = this.bannerMax;
        this.wipeT = 1.0;
        if (canCarry && this.activeLine !== undefined) {
            this.activeLineT = Math.min(this.activeLineT, 2.2);
            this.isCarryOverLine = true;
        } else {
            this.activeLine = undefined;
            this.activeLineT = 0;
            this.activeLineElapsed = 0;
            this.isCarryOverLine = false;
        }
        this.queuedLines = [];
        this.triggeredBeats = {};
        this.lastS2BoardOpen = false;
        this.lastC1LatchRaised = false;
        this.lastCartDocked = false;
        this.lastEscortCalming = false;
        this.lastFlashSeen = "";
        this.gateHoldCleared = false;
        this.lastGatepathCarry = false;
        this.lastProloguePhase = "";
        this.notePeekT = 0;
        this.lastRenderMode = "none";
        this.muteCaption = "";
        this.muteCaptionT = 0;
    }

    private setActiveLine(line: ScriptDialogueLine | undefined): void {
        this.activeLine = line;
        this.activeLineT = line !== undefined ? line.duration : 0;
        this.activeLineElapsed = 0;
        this.isCarryOverLine = false;
        if (line !== undefined) {
            this.activeLineSeq += 1;
        }
    }

    /** 供外部或自动化验证查询当前正在呈现的剧情对白与静音声效字幕 */
    getActiveDialogue(): { id: string; who: string; text: string; muteCaption: string; tier: string; speaker: string } {
        return {
            id: this.activeLine !== undefined ? this.activeLine.id : "",
            who: this.activeLine !== undefined ? this.activeLine.who : "",
            text: this.activeLine !== undefined ? this.activeLine.text : "",
            muteCaption: this.muteCaptionT > 0 ? this.muteCaption : "",
            tier: this.activeLine !== undefined ? dialogueTierOf(this.activeLine) : "",
            speaker: this.activeLine !== undefined ? speakerIdOf(this.activeLine) : "",
        };
    }

    /** 供自动化测试核查 P1 呈现模式（bark/cinematic）、气泡屏幕锚点与手书留驻计时 */
    getPresentationDebug(): { renderMode: string; bubbleX: number; bubbleY: number; notePeekT: number; isCarryOver: boolean } {
        return {
            renderMode: this.lastRenderMode,
            bubbleX: this.lastBubbleX,
            bubbleY: this.lastBubbleY,
            notePeekT: this.notePeekT,
            isCarryOver: this.isCarryOverLine,
        };
    }

    private triggerOnce(beatKey: string, lineIds: string[], replaceCurrent: boolean = false): void {
        if (this.triggeredBeats[beatKey]) {
            return;
        }
        this.triggeredBeats[beatKey] = true;
        if (replaceCurrent || this.isCarryOverLine) {
            this.setActiveLine(undefined);
            this.queuedLines = [];
        }
        let i = 0;
        for (i = 0; i < lineIds.length; i++) {
            const d = dialogueById(lineIds[i]);
            if (d !== undefined) {
                if (this.activeLine === undefined) {
                    this.setActiveLine(d);
                } else {
                    this.queuedLines.push(d);
                }
            }
        }
    }

    private showMuteCaption(key: string, duration: number = 1.9): void {
        const txt = MUTE_SFX_CAPTIONS[key];
        if (txt !== undefined && txt !== "") {
            this.muteCaption = txt;
            this.muteCaptionT = duration;
        }
    }

    private stepScriptedBeats(p: Play, events?: FrameEvents, interactPressed: boolean = false): void {
        const key = p.room.key;
        const ox = p.ox;
        const px = p.player.x;

        // 1. 静音方向性声效字幕（基于真实物理/事件反馈，绝不伪造）
        if (events !== undefined) {
            if (events.knockPulse) {
                this.showMuteCaption("knockTwo", 1.8);
            }
            if (events.cartJustDocked) {
                this.showMuteCaption("cartDock", 2.0);
            }
            if (events.bottleLanded) {
                const isBasin = p.flash.indexOf("铁盆") >= 0;
                this.showMuteCaption(isBasin ? "basinRing" : "brickClink", 2.0);
            }
            let ei = 0;
            for (ei = 0; ei < events.rawEvents.length; ei++) {
                const ev = events.rawEvents[ei];
                if (ev.name === "storyBeat" && ev.data["beat"] === "tower_door") {
                    this.showMuteCaption("knockReply", 2.0);
                }
            }
        }
        if (p.flash !== "" && p.flash !== this.lastFlashSeen) {
            this.lastFlashSeen = p.flash;
            if (p.flash.indexOf("枯枝") >= 0) {
                this.showMuteCaption("twigSnap", 1.8);
            } else if (p.flash.indexOf("铁盆") >= 0) {
                this.showMuteCaption("basinRing", 1.8);
            } else if (p.flash.indexOf("砖") >= 0 && key === "village") {
                this.showMuteCaption("brickClink", 1.8);
            }
        }

        // 2. 两下轻敲安抚（S1–C2 与旧 checkpoint 通用）
        const calmingNow = p.escort.state === "calming";
        if (calmingNow && !this.lastEscortCalming) {
            this.showMuteCaption("knockTwo", 2.0);
            this.triggeredBeats["calming_d04"] = false;
            this.triggerOnce("calming_d04", ["D04"], true);
        }
        this.lastEscortCalming = calmingNow;

        // 3. 逐场非阻塞剧情对白（P0：修齐音画时序、移除超长拥堵队列并接齐全部可选发现）
        if (key === "prologue") {
            if (p.phase === "prologue-wake") {
                if (p.introTick < 120) {
                    this.triggerOnce("p0_wake_father", ["D30"], true);
                } else {
                    this.triggerOnce("p0_wake_mother", ["D31"], true);
                }
            } else if (p.phase === "prologue-shadow") {
                if (p.introTick < 90) {
                    this.triggerOnce("p0_shadow_call", ["D32"], true);
                } else {
                    this.triggerOnce("p0_shadow_raider", ["D33"], true);
                }
            } else if (p.phase === "prologue-escape") {
                this.triggerOnce("p0_shadow_raider", ["D33"]);
                this.triggerOnce("p0_escape_cry", ["D34"]);
            } else if (p.phase === "prologue-hide") {
                // 入柜后清空未播队列；若正在播「……娘。」保留最多 0.65s 轻声收尾，不再 0.2s 硬截断
                this.queuedLines = [];
                if (this.activeLine !== undefined && this.activeLine.id !== "D34") {
                    this.setActiveLine(undefined);
                } else if (this.activeLine !== undefined && this.activeLineT > 0.65) {
                    this.activeLineT = 0.65;
                }
            } else if (p.phase === "prologue-wait") {
                this.triggerOnce("p1_call", ["D35", "D36"], true);
            } else if (p.phase === "prologue-give") {
                // P03 占满 3 秒（180 拍）：特写内播完 D01，切回跟随段精炼续播 D02/D03（适配 2-3 秒走廊时长，不再塞 10 句吞句）
                this.triggerOnce("p2_give", ["D01", "D02", "D03"], true);
            } else if (p.phase === "prologue-follow") {
                // 井边红绳木桶改为靠近主动按 E 细看，不再在 2 秒赶路中打断兄妹主线对白
                if (interactPressed && px >= ox + 420 && px <= ox + 560 && Math.abs(p.player.y) < 20) {
                    this.triggerOnce("p3_well", ["D21", "D22"], true);
                }
                // 可选发现 01：巷壁纸风车（递物后折返巷口左侧按 E，零阻塞）
                if (interactPressed && px <= ox + 175 && Math.abs(p.player.y) < 20) {
                    this.triggerOnce("opt_pinwheel", ["OPT_PINWHEEL"], true);
                }
            }
            return;
        }

        if (key === "s1-crossroad") {
            if (px < ox + 260) {
                this.triggerOnce("s1_standoff", ["D23", "D24"]);
            } else if (px >= ox + 380 && this.activeLine !== undefined && this.activeLine.id === "D23") {
                // 玩家先一步迈入街口即自然略去未说完的对峙喊话，但不误删战后的 D40/D41
                this.setActiveLine(undefined);
                this.queuedLines = [];
            }
            if (px >= ox + 920) {
                this.triggerOnce("s1_after_fight", ["D40", "D41"]);
            }
            return;
        }

        if (key === "s2-drygoods") {
            let boardOpen = false;
            let bi = 0;
            for (bi = 0; bi < p.boxes.length; bi++) {
                if (p.boxes[bi].id === "s2_board_cover" && !p.boxes[bi].hidden) {
                    boardOpen = true;
                    break;
                }
            }
            if (!boardOpen && px >= ox + 290 && px <= ox + 520) {
                this.triggerOnce("s2_hint_board", ["D05"]);
            }
            if (boardOpen && !this.lastS2BoardOpen) {
                this.showMuteCaption("boardDrop", 2.0);
                this.triggerOnce("s2_board_drop", ["D42"], true);
            }
            // 可选发现 02：布行影戏盘（窗板落下后在柜角附近按 E，零阻塞）
            if (boardOpen && interactPressed && px >= ox + 470 && px <= ox + 640 && Math.abs(p.player.y) < 20) {
                this.triggerOnce("opt_shadowdisc", ["OPT_SHADOWDISC"], true);
            }
            // 可选发现 04：布行后织房旧针线匣（此前仅定义未接线，现补齐触发）
            if (interactPressed && px >= ox + 1280 && px <= ox + 1440 && Math.abs(p.player.y) < 20) {
                this.triggerOnce("opt_needlebox", ["OPT_NEEDLEBOX"], true);
            }
            this.lastS2BoardOpen = boardOpen;
            return;
        }

        if (key === "s3-archway") {
            if (px >= ox + 660 && p.partner.alive && Math.abs(p.partner.x - px) <= 150) {
                this.triggerOnce("s3_rejoin", ["D06"]);
            }
            return;
        }

        if (key === "c1-yard") {
            if (px >= ox + 220 && px <= ox + 640) {
                this.triggerOnce("c1_enter", ["C1A", "C1B"]);
            }
            const latchRaised = p.run.c1Latch === true;
            if (latchRaised && !this.lastC1LatchRaised) {
                this.showMuteCaption("latchOpen", 2.0);
                this.triggerOnce("c1_latch", ["C1C"], true);
            }
            this.lastC1LatchRaised = latchRaised;
            return;
        }

        if (key === "c2-granary") {
            if (!p.cartDocked && px >= ox + 260) {
                this.triggerOnce("c2_groove", ["D07", "D43"]);
            }
            if (p.cartDocked && !this.lastCartDocked) {
                this.showMuteCaption("latchOpen", 2.0);
                this.triggerOnce("c2_docked", ["D08"], true);
            }
            this.lastCartDocked = p.cartDocked;
            return;
        }

        if (key === "gate") {
            if (p.phase === "gate-idle") {
                this.gateHoldCleared = false;
                // 精炼为 2 句（约 4.8s），自然落稳「汤公筑城/修绞盘」伏笔且适配小满就位时间
                this.triggerOnce("g1_winch", ["D59", "D60"]);
            } else if (p.phase === "gate-hold") {
                // 仅在开战当拍清一次战前闲聊；若血量跌破 80% 双线分岔门槛，弹出自然受创预警
                if (!this.gateHoldCleared) {
                    this.gateHoldCleared = true;
                    this.setActiveLine(undefined);
                    this.queuedLines = [];
                }
                if (p.maxHp > 0 && p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp) {
                    this.triggerOnce("g2_wound", ["GATE_WOUND"], true);
                }
            } else if (p.phase === "gate-send") {
                // 修正因果倒挂：仅在按 E 前催促到门边（绝不提前问「数岔了怎么办」），数到二十与敲两下门交由 P05 送别完整交代
                this.triggerOnce("g3_farewell", ["D10", "D45"], true);
            } else if (p.phase === "gate-farewell" || p.phase === "gate-count") {
                // P05 嘱咐与 G01 数到二十由对应演出插件独占字幕，避免双字幕叠加
                if (this.activeLine !== undefined) {
                    this.setActiveLine(undefined);
                    this.queuedLines = [];
                }
            } else if (p.phase === "gate-wait") {
                this.triggerOnce("g4_reunion_call", ["D48", "D49"], true);
            } else if (p.phase === "gate-hand") {
                if (this.activeLine !== undefined) {
                    this.setActiveLine(undefined);
                    this.queuedLines = [];
                }
            }
            return;
        }

        if (key === "gatepath") {
            this.triggerOnce("g06_north", ["G06A", "G06B"]);
            const carryingNow = p.phase === "gatepath-carry" || p.carryOn;
            if (carryingNow && !this.lastGatepathCarry) {
                this.triggerOnce("g06_carry", ["G06C", "D51", "D52"], true);
            }
            this.lastGatepathCarry = carryingNow;
            return;
        }

        // 男主线五段护送（escort1..5）：非阻塞背上耳语与工台歇息
        if (key === "escort1") {
            if (px >= ox + 170 && px <= ox + 460) {
                this.triggerOnce("e1_start", ["E1A", "E1B"]);
            }
            return;
        }

        if (key === "escort2") {
            if (px >= ox + 220 && px <= ox + 520) {
                this.triggerOnce("e2_granary", ["E2A", "E2B"]);
            }
            return;
        }

        if (key === "escort3") {
            if (px >= ox + 440 && px <= ox + 710) {
                this.triggerOnce("e3_bench_rest", ["E3A", "E3B"]);
            }
            if (events !== undefined && events.benchCrafted) {
                const lineId = p.run.story.craftedWeapon === "lantern_gun" ? "E3C_LANTERN" : "E3C";
                this.triggerOnce("e3_bench_crafted", [lineId], true);
            }
            return;
        }

        if (key === "escort4") {
            if (px >= ox + 190 && px <= ox + 460) {
                this.triggerOnce("e4_cliff", ["E4A", "E4B"]);
            }
            return;
        }

        if (key === "escort5") {
            if (px >= ox + 180 && px <= ox + 420) {
                this.triggerOnce("e5_dawn", ["E5A", "E5B"]);
            }
            return;
        }

        if (key === "outside") {
            // O3 盐埂风中核对指南针 + 可选发现 03（盐棚檐角贝壳风铃 x=840..940）
            if (px >= ox + 760 && px <= ox + 1020) {
                this.triggerOnce("o3_salt_wind", ["O3_WIND"]);
            }
            if (interactPressed && px >= ox + 830 && px <= ox + 950 && Math.abs(p.player.y) < 20) {
                this.triggerOnce("opt_shell", ["OPT_SHELL"], true);
            }
            return;
        }

        if (key === "village") {
            // V1 入院交代拾荒者护粮流民身份，消解前秒追捕后秒聊天的动机断层
            if (!p.passed && px >= ox + 170 && px <= ox + 420) {
                this.triggerOnce("v1_scav_motives", ["V1_SCAV"]);
            }
            // V3 排水暗渠石栅安全凹位（ox+550..690）：拾荒者隔栅喝问 D27，按 E 可选回应 D28–D29
            if (p.passed && px >= ox + 550 && px <= ox + 690) {
                this.triggerOnce("v3_grate_ask", ["D27"]);
                if (interactPressed && this.triggeredBeats["v3_grate_ask"]) {
                    this.triggerOnce("v3_grate_reply", ["D28", "D29"], true);
                }
            }
            return;
        }

        if (key === "forest") {
            // F4 溪湾水中见灯（绑定后端 water_lantern 节拍或进入溪湾 x>=1180）+ 可选发现 05（树根洞口拨叶）
            const waterBeat = events !== undefined && events.storyBeats.some((b) => b.beat === "water_lantern");
            if (waterBeat || px >= ox + 1190) {
                this.triggerOnce("f4_creek_lamp", ["F4_CREEK"]);
            }
            if (interactPressed && px >= ox + 300 && px <= ox + 400 && p.player.crouch) {
                this.triggerOnce("opt_hollow", ["OPT_HOLLOW"], true);
            }
            return;
        }

        if (key === "tower") {
            // 可选发现 06：门廊扶正风灯（叩门前于门廊外侧按 E，不抢占 doorX=445±50 叩门热区）
            if (p.phase === "tower-wait" && interactPressed && px >= ox + 300 && px <= ox + 385) {
                this.triggerOnce("opt_lantern", ["OPT_LANTERN"], true);
            } else if (p.phase === "tower-enter") {
                // 门开探身望向门外，立即接应门问话 D14–D15，不提前问姓名
                this.triggerOnce("t2_knock", ["D14", "D15"], true);
            } else if (p.phase === "tower-desk") {
                if (p.storyRoute === "soldier") {
                    this.triggerOnce("t3_soldier_talk", ["D53", "D54", "D16", "D17", "D63", "D64"]);
                } else {
                    this.triggerOnce("t3_child_talk", ["D16", "D17", "D63", "D64", "D18", "D19"]);
                }
            } else if (p.phase === "tower-end" && p.storyRoute === "soldier" && p.phaseTick >= 200) {
                // 等 M03 前段 6.85s 叙事收净后再接团圆尾声对白 D55–D56–D65，零叠字
                this.triggerOnce("t3_reunion_end", ["D55", "D56", "D65"], true);
            }
        }
    }

    private speakerWorldX(p: Play, line: ScriptDialogueLine): number | undefined {
        const sp = speakerIdOf(line);
        if (sp === "zhoushu") {
            if (!p.childMode) return p.player.x;
            return p.partner.alive ? p.partner.x : undefined;
        }
        if (sp === "xiaoman") {
            if (p.childMode) return p.player.x;
            if (p.carryOn) return p.player.x;
            return p.partner.alive ? p.partner.x : p.player.x;
        }
        if (sp === "raider") {
            let bestX: number | undefined;
            let bestDist = 1e9;
            let i = 0;
            for (i = 0; i < p.enemies.length; i++) {
                const e = p.enemies[i];
                if (e.alive) {
                    const d = Math.abs(e.x - p.player.x);
                    if (d < bestDist) {
                        bestDist = d;
                        bestX = e.x;
                    }
                }
            }
            return bestX;
        }
        if (sp === "scavenger") {
            return p.scavX > 0 ? p.scavX : p.ox + 520;
        }
        if (sp === "guard") {
            return p.ox + 600;
        }
        return undefined;
    }

    update(dt: number, p: Play, events?: FrameEvents, interactPressed: boolean = false, audio?: AudioDirector): void {
        this.time += dt;
        if (this.lastRoomKey !== p.room.key) {
            this.onEnterRoom(p.room.key);
        }
        if (this.muteCaptionT > 0) {
            this.muteCaptionT = Math.max(0, this.muteCaptionT - dt);
        }
        if (this.activeLine !== undefined) {
            this.activeLineElapsed += dt;
            this.activeLineT -= dt;
            if (this.activeLineT <= 0) {
                const next = this.queuedLines.shift();
                this.setActiveLine(next);
            }
        }
        this.stepScriptedBeats(p, events, interactPressed);

        // 无专属配音的新台词出现时播放轻柔宋明开口提示音（Voice Blip），彻底解决「静默换字注意不到」
        if (audio !== undefined && this.activeLine !== undefined && this.activeLineSeq !== this.lastCuedSeq) {
            this.lastCuedSeq = this.activeLineSeq;
            if (this.activeLine.voiced !== true) {
                audio.playDialogueCue(
                    speakerIdOf(this.activeLine),
                    this.speakerWorldX(p, this.activeLine),
                    this.activeLine.urgent === true,
                );
            }
        }

        const wantCinema =
            (p.room.key === "prologue" && p.phase === "prologue-give")
            || (p.room.key === "gate" && (p.phase === "gate-farewell" || p.phase === "gate-count" || p.phase === "gate-wait" || p.phase === "gate-hand"))
            || p.reloadOpen
            || ((p.room.key === "tower" || p.room.key === "museum") && p.phase !== "tower-wait");
        const target = wantCinema ? 1 : 0;
        this.letterbox += (target - this.letterbox) * Math.min(1, dt * 4.5);

        // 北塔一旦叩门入场，立刻清掉入房章名横幅，防止 door_open 交回控制权后误重现「终章 · 北塔守望」
        if (p.room.key === "tower" && p.phase !== "tower-wait") {
            this.bannerT = 0;
        }
        if (p.room.key === "prologue") {
            if (this.lastProloguePhase === "prologue-give" && p.phase === "prologue-follow") {
                // 递针套特写刚收尾时，在右上角轻柔保留 2.8s 手书预览，让玩家边走也能从容看清托孤原字
                this.notePeekT = 2.8;
            }
            this.lastProloguePhase = p.phase;
        }
        if (this.notePeekT > 0) {
            this.notePeekT = Math.max(0, this.notePeekT - dt);
        }
        if (this.bannerT > 0) {
            this.bannerT = Math.max(0, this.bannerT - dt);
        }
        if (this.wipeT > 0) {
            this.wipeT = Math.max(0, this.wipeT - dt * 2.4);
        }
    }

    draw(
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiGlow: DrawNode.Type,
        art: AssetSlotHost,
        texts: TextPool,
        p: Play,
        w: number,
        h: number,
        assistHintsEnabled: boolean = true,
        inputMode: InputMode = "kbm",
        gamepadLayout: GamepadLayout = "xbox",
        safe: SafeInsets = ZERO_SAFE_INSETS,
        cam?: CameraDirector,
        uiScale: number = 1,
        worldPromptActive: boolean = false,
        in3D: boolean = false,
    ): void {
        // 1. 电影遮幅（极轻霜丝边）
        if (this.letterbox > 0.01) {
            const barH = Math.round(70 * this.letterbox);
            uiDraw.drawRect(Rect(0, h - barH, w, barH), Color(8, 10, 16, 242));
            uiDraw.drawRect(Rect(0, 0, w, barH), Color(8, 10, 16, 242));
            uiInkDraw.drawSegment(Vec2(0, h - barH), Vec2(w, h - barH), 0.7, toColor(PALETTE.silkDim, 70 * this.letterbox));
            uiInkDraw.drawSegment(Vec2(0, barH), Vec2(w, barH), 0.7, toColor(PALETTE.silkDim, 70 * this.letterbox));
        }

        // 2. 城门「数到二十」清雅水墨暗角与龙藏体中文大写计数（真 3D 城门由 GateTransitionPlugin 的极简水墨计数承接，避免叠压）
        if (!in3D && p.room.key === "gate" && p.phase === "gate-count") {
            this.drawGateCountOverlay(uiDraw, uiInkDraw, art, texts, p, w, h);
        }

        // 3. 北塔尾声「登记簿末页」高清冷素宣纸页（真 3D 模式下由实体桌面 Surface3D 承接，禁止平面弹页）
        const showRegistry = !in3D && p.room.key === "tower" && (p.phase === "tower-end" || (p.phase === "tower-given" && p.phaseTick >= 120));
        if (showRegistry) {
            this.drawTowerRegistryCard(uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout);
        }

        // 4. 分道渲染（P0/P1）：可选发现微光 + 顶部目标指引条 + 专属双模态剧情对白（头顶跟随气泡 / A 级肖像演出框）+ 手书余留卡
        if (!p.paused && !showRegistry) {
            if (cam !== undefined && this.letterbox < 0.35) {
                this.drawDiscoveryMarkers(uiDraw, uiInkDraw, uiGlow, art, texts, p, cam, uiScale, assistHintsEnabled, inputMode, gamepadLayout, w, h, safe);
            }
            this.drawGuidanceStrip(uiDraw, uiInkDraw, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe);
            this.drawDialogueStrip(uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, safe, cam, uiScale, worldPromptActive);
            if (this.notePeekT > 0 && p.room.key === "prologue" && p.phase === "prologue-follow") {
                this.drawNeedleNotePeek(uiDraw, uiInkDraw, art, texts, w, h, safe);
            }
        }

        // 5. 切场烟岚行书区域标题卡
        if (this.bannerT > 0 && !p.paused) {
            this.drawAreaBanner(uiDraw, uiInkDraw, art, texts, p.room.key, w, h);
        }

        // 6. 房间切换烟墨舒卷转场（真 3D 连续切房柔化暗渡，避免生硬黑闪）
        if (this.wipeT > 0.01) {
            const k = Math.min(1, this.wipeT * (in3D ? 0.95 : 1.15));
            const a = Math.round((in3D ? 196 : 255) * k * k);
            uiDraw.drawRect(Rect(0, 0, w, h), Color(9, 11, 17, a));
            if (!in3D) {
                art.tryPlace("ink_petal_mist", "wipe_mist", w * 0.5, h * 0.5, w * 0.65, h * 0.65, {
                    color: toColor(PALETTE.inkMist), opacity: 0.20 * this.wipeT, layer: 5,
                });
            }
        }
    }

    /**
     * 过场插件接管画面（cutsceneHandled === true）时的专用剧本对白与静音声效字幕通道：
     * - 统一以 A 级肖像演出对白框渲染（含左侧角色肖像窗、名牌与清晰 21px 正文），
     * - 绝不叠加常规战斗 HUD、章名横幅或按键教学，确保与过场视觉零互吞、零叠字。
     */
    drawCutsceneDialogue(
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        art: AssetSlotHost,
        texts: TextPool,
        p: Play,
        w: number,
        h: number,
        safe: SafeInsets = ZERO_SAFE_INSETS,
        uiGlow?: DrawNode.Type,
    ): void {
        if (p.paused) {
            return;
        }
        const key = p.room.key;
        const allowDialogue =
            (key === "prologue"
                && (p.phase === "prologue-wake"
                    || p.phase === "prologue-shadow"
                    || p.phase === "prologue-escape"
                    || (p.phase === "prologue-hide" && this.activeLine !== undefined && this.activeLine.id === "D34")
                    || p.phase === "prologue-give"))
            || (key === "gate" && p.phase === "gate-wait")
            || (key === "tower" && p.phase === "tower-end" && p.storyRoute === "soldier" && p.phaseTick >= 200);

        const cx = w * 0.5;
        const cy = (key === "gate" && p.phase === "gate-wait" ? 78 : 54) + safe.bottom * 0.5;

        if (this.muteCaptionT > 0 && this.muteCaption !== "") {
            const capAlpha = Math.min(1, this.muteCaptionT * 2.5);
            const capY = cy + 52;
            drawSilkVeil(uiDraw, art, "cut_mute_veil", cx, capY, 172, 26, PALETTE.inkWarm, 0.76 * capAlpha, 0);
            texts.put("xs", this.muteCaption, cx, capY, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 1.4, 0.94 * capAlpha, 0.08);
        }

        if (!allowDialogue || this.activeLine === undefined) {
            return;
        }
        this.lastRenderMode = "cinematic";
        const sp = speakerIdOf(this.activeLine);
        const fadeOut = this.activeLineT < 0.18 ? Math.max(0.25, this.activeLineT / 0.18) : 1;
        drawCinematicDialoguePanel(uiDraw, uiInkDraw, uiGlow, art, texts, {
            speaker: sp,
            who: this.activeLine.who,
            text: this.activeLine.text,
            urgent: this.activeLine.urgent === true,
            alpha: fadeOut,
            elapsed: this.activeLineElapsed,
            cx,
            cy,
            maxW: w - 56 - safe.left - safe.right,
            slotPrefix: "cut_dlg",
            pulsePhase: this.time,
        });
    }

    /** 过滤高频纯战斗反馈噪点（命中/打空/翻滚/敌兵波次），禁止占据指引条或剧情对白条 */
    private isCombatNoiseFlash(fl: string): boolean {
        return fl === "命中"
            || fl === "打空"
            || fl === "翻滚"
            || fl === "翻滚结束"
            || fl.indexOf("敌兵出现") === 0
            || fl.indexOf("盾面挡下") === 0;
    }

    private isKeyHintSegment(seg: string): boolean {
        return seg.indexOf("按 E") >= 0
            || seg.indexOf("点 E") >= 0
            || seg.indexOf("按住 E") >= 0
            || seg.indexOf("按 F") >= 0
            || seg.indexOf("按住 F") >= 0
            || seg.indexOf("按 Shift") >= 0
            || seg.indexOf("按 Ctrl") >= 0
            || seg.indexOf("A/D") >= 0
            || seg.indexOf("限时") >= 0
            || seg.indexOf("E 再玩") >= 0
            || seg.indexOf("E 拉开") >= 0
            || seg.indexOf("E 敲") >= 0
            || seg.indexOf("E 递") >= 0
            || seg.indexOf("E 送") >= 0
            || seg.indexOf("E 交") >= 0
            || seg.indexOf("E 拿") >= 0
            || seg.indexOf("E 开") >= 0
            || seg.indexOf("E 选") >= 0
            || seg.indexOf("按 1") >= 0;
    }

    /** 拆分复合 flashSet 中的「纯叙事状态句」与「按键/倒计时教学段」，低引导下只去按键段不连坐叙事句 */
    private stripKeyHintClause(fl: string): string {
        if (!this.isKeyHintSegment(fl)) {
            return fl;
        }
        const parts = fl.split(" · ");
        if (parts.length <= 1) {
            return "";
        }
        const kept: string[] = [];
        let i = 0;
        for (i = 0; i < parts.length; i++) {
            const seg = parts[i].trim();
            if (seg !== "" && !this.isKeyHintSegment(seg)) {
                kept.push(seg);
            }
        }
        return kept.join(" · ");
    }

    /**
     * 通道 1（顶部轻量目标与警讯条）：
     * - 独立承载操作指引、必经机关目标与高危警报，绝不抢占或混用底部剧情对白条；
     * - 自动避让城门倒计时、检查站双目标、三选一军筹卡与电影遮幅。
     */
    private drawGuidanceStrip(
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        art: AssetSlotHost,
        texts: TextPool,
        p: Play,
        w: number,
        h: number,
        assistHintsEnabled: boolean,
        inputMode: InputMode,
        gamepadLayout: GamepadLayout,
        safe: SafeInsets,
    ): void {
        if (this.letterbox > 0.45) {
            return;
        }
        const raw = this.composeGuidanceLine(p, assistHintsEnabled);
        if (raw.text === "") {
            return;
        }
        const text = assistHintsEnabled
            ? getActiveTarget().adaptHintSentence(raw.text, inputMode, gamepadLayout)
            : raw.text;
        const cx = w * 0.5;
        const hasGateTopHud = p.room.key === "gate" && (p.phase === "gate-idle" || p.phase === "gate-hold" || p.phase === "gate-wait" || p.phase === "gate-hand");
        const hasChecklistTopHud = assistHintsEnabled && (p.room.key === "checkpoint" || p.room.key === "outside");
        const hasTalentTopHud = p.getStoryTalentOffers().length > 0 && !p.craftBench.active && !p.reloadOpen;
        if (hasTalentTopHud && !raw.urgent) {
            return;
        }
        const topOffset = hasGateTopHud ? 102 : (hasChecklistTopHud ? 84 : 42);
        const cy = h - topOffset - safe.top;
        const hasCue = raw.cue !== "";
        const textW = visualTextWidth(text, 15);
        const contentW = textW + (hasCue ? 36 : 0);
        const stripW = Math.min(w - 360 - safe.left - safe.right, Math.max(240, contentW + 76));
        const stripH = 30;
        const alpha = this.bannerT > 1.8 && !raw.urgent ? 0.55 : 0.90;

        drawSilkVeil(uiDraw, art, "guide_top_veil", cx, cy, stripW, stripH, raw.urgent ? PALETTE.inkWarm : PALETTE.inkWash, 0.68 * alpha, -1);
        drawHairline(uiInkDraw, art, "guide_top_line", cx, cy + 13, stripW * 0.56, raw.urgent ? PALETTE.rouge : PALETTE.silkDim, (raw.urgent ? 0.64 : 0.34) * alpha, false, 2);

        if (hasCue) {
            const startX = cx - contentW * 0.5;
            const cueCol = raw.urgent ? PALETTE.rouge : (p.childMode ? PALETTE.amber : PALETTE.cyan);
            drawBlossomDot(uiInkDraw, art, "guide_cue_dot", startX + 4, cy, 8, cueCol, 0.88 * alpha, 4);
            texts.put("xs", raw.cue, startX + 18, cy, toColor(raw.urgent ? PALETTE.crimsonCore : cueCol), 0.5, 0.5, TextAlign.Center, 0, 0.94 * alpha, 0.08);
            uiInkDraw.drawSegment(Vec2(startX + 29, cy - 6), Vec2(startX + 29, cy + 6), 0.65, toColor(PALETTE.silkDim, 95 * alpha));
            texts.put("xs", text, startX + 36, cy, toColor(raw.urgent ? PALETTE.crimsonCore : PALETTE.textMid), 0, 0.5, TextAlign.Left, 0.6, 0.94 * alpha, 0.08);
        } else {
            texts.put("xs", text, cx, cy, toColor(raw.urgent ? PALETTE.crimsonCore : PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 0.6, 0.92 * alpha, 0.08);
        }
    }

    /** 解析说话人在当前房间的世界空间锚点（2D 像素与 3D 小满低模均通过 cam.worldToScreen 精准投影） */
    private resolveSpeakerAnchor(p: Play, sp: SpeakerId): { x: number; y: number; depth: number } | undefined {
        if (sp === "zhoushu") {
            if (!p.childMode) {
                return { x: p.player.x, y: p.player.y + p.player.h + 24, depth: p.player.depth };
            }
            if (p.partner.alive) {
                return { x: p.partner.x, y: p.partner.y + p.partner.h + 24, depth: p.partner.depth };
            }
            return undefined;
        }
        if (sp === "xiaoman") {
            if (p.childMode) {
                return { x: p.player.x, y: p.player.y + p.player.h + 22, depth: p.player.depth };
            }
            if (p.carryOn) {
                return {
                    x: p.player.x - p.player.facing * 10,
                    y: p.player.y + p.player.h + 30,
                    depth: p.player.depth,
                };
            }
            if (p.partner.alive) {
                return { x: p.partner.x, y: p.partner.y + p.partner.h + 22, depth: p.partner.depth };
            }
            return { x: p.player.x, y: p.player.y + p.player.h + 24, depth: p.player.depth };
        }
        if (sp === "raider") {
            let best: { x: number; y: number; depth: number } | undefined;
            let bestDist = 1e9;
            let i = 0;
            for (i = 0; i < p.enemies.length; i++) {
                const e = p.enemies[i];
                if (e.alive) {
                    const d = Math.abs(e.x - p.player.x);
                    if (d < bestDist) {
                        bestDist = d;
                        best = { x: e.x, y: e.y + e.h + 22, depth: e.depth ?? 0 };
                    }
                }
            }
            return best;
        }
        if (sp === "scavenger") {
            const sx = p.scavX > 0 ? p.scavX : p.ox + 520;
            return { x: sx, y: 84, depth: 0 };
        }
        if (sp === "guard" && p.room.key === "tower") {
            const gx = p.phase === "tower-enter" ? p.ox + 490 : p.ox + 605;
            return { x: gx, y: 112, depth: 0 };
        }
        return undefined;
    }

    /**
     * P1 B 级行进间头顶跟随气泡（参考《SANABI》《Katana ZERO》）：
     * - 气泡直接锚定在说话角色头顶上方，带尖角指向说话人，视线无需离开角色即可读清；
     * - 自动钳制在安全可视区内，并在附近存在世界 [E] 胶囊时主动抬高，零叠字。
     */
    private drawBarkBubble(
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiGlow: DrawNode.Type,
        art: AssetSlotHost,
        texts: TextPool,
        line: ScriptDialogueLine,
        anchor: { x: number; y: number; depth: number },
        cam: CameraDirector,
        uiScale: number,
        w: number,
        h: number,
        safe: SafeInsets,
        worldPromptActive: boolean,
    ): void {
        const sp = speakerIdOf(line);
        const urgent = line.urgent === true;
        const accent = speakerAccentOf(sp, urgent);
        const enterK = Math.max(0, Math.min(1, this.activeLineElapsed / 0.14));
        const ease = 1 - (1 - enterK) * (1 - enterK);
        const fadeOut = this.activeLineT < 0.18 ? Math.max(0.25, this.activeLineT / 0.18) : 1;
        const alpha = (0.28 + 0.72 * ease) * fadeOut;

        const pt = cam.worldToScreen(anchor.x, anchor.y, anchor.depth);
        const scale = Math.max(0.25, uiScale);
        const rawX = pt.x / scale;
        const rawY = pt.y / scale + (worldPromptActive ? 42 : 0) + (1 - ease) * -6;

        const nameLabel = line.who !== "" ? line.who : speakerSealOf(sp);
        const nameW = visualTextWidth(nameLabel, 15);
        const maxBubW = Math.min(w - 64 - safe.left - safe.right, 520);
        const bodySmW = visualTextWidth(line.text, 18);
        const useXs = nameW + bodySmW + 46 > maxBubW;
        const bodyW = useXs ? visualTextWidth(line.text, 15) : bodySmW;
        const bubW = Math.min(maxBubW, Math.max(180, nameW + bodyW + 48));
        const bubH = 42;

        const minX = bubW * 0.5 + 22 + safe.left;
        const maxX = w - bubW * 0.5 - 22 - safe.right;
        const bx = Math.max(minX, Math.min(maxX, rawX));
        const minY = 98 + safe.bottom;
        const maxY = h - 118 - safe.top;
        const by = Math.max(minY, Math.min(maxY, rawY + bubH * 0.5 + 12));

        this.lastRenderMode = "bark";
        this.lastBubbleX = bx;
        this.lastBubbleY = by;

        const leftX = bx - bubW * 0.5;
        const botY = by - bubH * 0.5;
        const topY = by + bubH * 0.5;

        // 气泡柔光 + 烟黛暗底 + 角色主色极细边框
        fillRadialGlow(
            uiGlow,
            bx,
            by,
            bubW * 0.52,
            bubH * 0.95,
            toColor(accent, Math.round(32 * alpha)),
            toColor(accent, 0),
            10,
        );
        uiDraw.drawRect(
            Rect(leftX, botY, bubW, bubH),
            Color(10, 14, 22, Math.round(234 * alpha)),
            1.15,
            toColor(accent, Math.round((urgent ? 220 : 175) * alpha)),
        );
        drawHairline(uiInkDraw, art, "bark_top_line", bx, topY, bubW * 0.72, accent, 0.72 * alpha, false, 3);

        // 指向说话人头顶的精致小三角尾标
        const tipX = Math.max(leftX + 18, Math.min(leftX + bubW - 18, rawX));
        uiDraw.drawPolygon(
            [Vec2(tipX - 7, botY + 0.5), Vec2(tipX + 7, botY + 0.5), Vec2(tipX, botY - 8)],
            Color(10, 14, 22, Math.round(234 * alpha)),
            0.9,
            toColor(accent, Math.round(175 * alpha)),
        );

        // 气泡内：角色名签 + 细竖隔 + 正文
        const padX = 14;
        const nameX = leftX + padX;
        const divX = nameX + nameW + 9;
        const textX = divX + 10;
        texts.put("xs", nameLabel, nameX, by, toColor(urgent ? PALETTE.crimsonCore : accent), 0, 0.5, TextAlign.Left, 0.8, 0.96 * alpha, 0.08);
        uiInkDraw.drawSegment(Vec2(divX, by - 9), Vec2(divX, by + 9), 0.8, toColor(accent, Math.round(115 * alpha)));
        texts.put(
            useXs ? "xs" : "sm",
            line.text,
            textX,
            by,
            toColor(urgent ? PALETTE.crimsonCore : PALETTE.textBright),
            0,
            0.5,
            TextAlign.Left,
            useXs ? 0.5 : 0.7,
            0.99 * alpha,
            0.08,
        );
    }

    /**
     * P1 P03 递针套后右上角轻柔留驻的托孤手书微卡（不阻塞移动，让玩家边走也能完整读清手书原词）
     */
    private drawNeedleNotePeek(
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        art: AssetSlotHost,
        texts: TextPool,
        w: number,
        h: number,
        safe: SafeInsets,
    ): void {
        const fadeIn = Math.min(1, (2.8 - this.notePeekT) / 0.28);
        const fadeOut = Math.min(1, this.notePeekT / 0.55);
        const alpha = Math.max(0, Math.min(1, fadeIn * fadeOut));
        if (alpha <= 0.02) {
            return;
        }
        const cardW = 276;
        const cardH = 86;
        const cx = w - cardW * 0.5 - 28 - safe.right;
        const cy = h - 134 - safe.top;
        const lx = cx - cardW * 0.5;
        const by = cy - cardH * 0.5;

        if (!art.tryPlace("ink_song_paper", "note_peek_paper", cx, cy, cardW, cardH, { opacity: 0.94 * alpha, layer: 1 })) {
            uiDraw.drawRect(Rect(lx, by, cardW, cardH), toColor(PALETTE.xuanPaper, Math.round(240 * alpha)), 1.0, toColor(PALETTE.rouge, Math.round(145 * alpha)));
        }
        uiInkDraw.drawRect(Rect(lx + 6, by + 6, cardW - 12, cardH - 12), Color(0, 0, 0, 0), 0.8, toColor(PALETTE.rouge, Math.round(118 * alpha)));
        art.tryPlacePath("assets/art/sprites_fe.clip|tower_pouch_note", "note_peek_pouch", lx + 34, cy, 42, 34, {
            anchorX: 0.5, anchorY: 0.5, preserveAspect: true, smooth: false, opacity: 0.95 * alpha, layer: 3,
        });
        const tx = lx + 64;
        texts.put("xs", "针套折纸手书", tx, cy + 22, toColor(PALETTE.rouge), 0, 0.5, TextAlign.Left, 1.2, 0.90 * alpha, 0);
        texts.put("sm", NEEDLE_NOTE_LINES[0], tx, cy - 2, toColor(PALETTE.xuanInk), 0, 0.5, TextAlign.Left, 0.6, 0.96 * alpha, 0);
        texts.put("xs", "—— " + NEEDLE_NOTE_LINES[1], lx + cardW - 16, cy - 24, toColor(PALETTE.xuanInkSub), 1, 0.5, TextAlign.Right, 1.0, 0.88 * alpha, 0);
    }

    /**
     * P1 可选环境发现点微光与轻提示（终结 6 处可选发现纯盲摸）
     */
    private drawDiscoveryMarkers(
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiGlow: DrawNode.Type,
        art: AssetSlotHost,
        texts: TextPool,
        p: Play,
        cam: CameraDirector,
        uiScale: number,
        assistHintsEnabled: boolean,
        inputMode: InputMode,
        gamepadLayout: GamepadLayout,
        w: number,
        h: number,
        safe: SafeInsets,
    ): void {
        const key = p.room.key;
        const ox = p.ox;
        const px = p.player.x;
        let target: { beat: string; wx: number; wy: number; label: string } | undefined;

        if (key === "prologue" && p.phase === "prologue-follow") {
            if (!this.triggeredBeats["opt_pinwheel"] && Math.abs(px - (ox + 125)) <= 165) {
                target = { beat: "opt_pinwheel", wx: ox + 125, wy: 76, label: "纸风车" };
            } else if (!this.triggeredBeats["p3_well"] && Math.abs(px - (ox + 485)) <= 150) {
                target = { beat: "p3_well", wx: ox + 485, wy: 68, label: "红绳木桶" };
            }
        } else if (key === "s2-drygoods") {
            if (this.lastS2BoardOpen && !this.triggeredBeats["opt_shadowdisc"] && Math.abs(px - (ox + 555)) <= 155) {
                target = { beat: "opt_shadowdisc", wx: ox + 555, wy: 74, label: "影戏盘" };
            } else if (!this.triggeredBeats["opt_needlebox"] && Math.abs(px - (ox + 1360)) <= 165) {
                target = { beat: "opt_needlebox", wx: ox + 1360, wy: 72, label: "旧针线匣" };
            }
        } else if (key === "outside" && !this.triggeredBeats["opt_shell"] && Math.abs(px - (ox + 890)) <= 160) {
            target = { beat: "opt_shell", wx: ox + 890, wy: 78, label: "贝壳风铃" };
        } else if (key === "forest" && !this.triggeredBeats["opt_hollow"] && Math.abs(px - (ox + 350)) <= 145) {
            target = { beat: "opt_hollow", wx: ox + 350, wy: 56, label: "老松树洞" };
        } else if (key === "tower" && p.phase === "tower-wait" && !this.triggeredBeats["opt_lantern"] && Math.abs(px - (ox + 345)) <= 135) {
            target = { beat: "opt_lantern", wx: ox + 345, wy: 74, label: "晓风旧灯" };
        }

        if (target === undefined) {
            return;
        }
        const scale = Math.max(0.25, uiScale);
        const pt = cam.worldToScreen(target.wx, target.wy, 0);
        const sx = Math.max(72 + safe.left, Math.min(w - 72 - safe.right, pt.x / scale));
        const sy = Math.max(96 + safe.bottom, Math.min(h - 110 - safe.top, pt.y / scale + Math.sin(this.time * 3.0) * 3));
        const pulse = 0.65 + 0.35 * Math.sin(this.time * 4.0);

        fillRadialGlow(uiGlow, sx, sy, 26, 26, Color(246, 208, 134, Math.round(74 * pulse)), Color(246, 208, 134, 0), 10);
        drawBlossomDot(uiInkDraw, art, "disc_glint", sx, sy, 10, PALETTE.amberCore, 0.92 * pulse, 4);

        const nearEnough = Math.abs(px - target.wx) <= 95;
        if (nearEnough) {
            const rawTag = assistHintsEnabled
                ? (getActiveTarget().adaptWorldKeyTag("E", inputMode, gamepadLayout) + " 细看 · " + target.label)
                : ("细看 · " + target.label);
            const tw = visualTextWidth(rawTag, 15) + 28;
            drawSilkVeil(uiDraw, art, "disc_tag_veil", sx, sy + 24, tw, 24, PALETTE.inkWash, 0.78, 1);
            texts.put("xs", rawTag, sx, sy + 24, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 0.6, 0.94, 0.08);
        }
    }

    /**
     * 通道 2（专属双模态剧情对白通道）：
     * - 100% 仅承载角色对白（activeLine）、静音方向声效字幕与城门数数台词；
     * - tier="bark" 且具备世界角色锚点时渲染为角色头顶跟随气泡（《SANABI》风格）；
     * - tier="cinematic" 或无世界锚点时渲染为带角色肖像窗的 A 级演出对白框。
     */
    private drawDialogueStrip(
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiGlow: DrawNode.Type,
        art: AssetSlotHost,
        texts: TextPool,
        p: Play,
        w: number,
        h: number,
        inputMode: InputMode,
        safe: SafeInsets,
        cam?: CameraDirector,
        uiScale: number = 1,
        worldPromptActive: boolean = false,
    ): void {
        this.lastRenderMode = "none";
        const cx = w * 0.5;
        const touchLift = inputMode === "touch" && this.letterbox <= 0.4 ? 22 : 0;
        const cy = (this.letterbox > 0.4 ? 46 : 54) + touchLift + safe.bottom * 0.5;

        // 静音方向性声效微标（位于底区上方，不阻塞操作）
        if (this.muteCaptionT > 0 && this.muteCaption !== "") {
            const capAlpha = Math.min(1, this.muteCaptionT * 2.5);
            const capY = cy + 52;
            drawSilkVeil(uiDraw, art, "mute_sfx_veil", cx, capY, 172, 26, PALETTE.inkWarm, 0.76 * capAlpha, 0);
            texts.put("xs", this.muteCaption, cx, capY, toColor(PALETTE.amberCore), 0.5, 0.5, TextAlign.Center, 1.4, 0.94 * capAlpha, 0.08);
        }

        if (p.room.key === "gate" && p.phase === "gate-count") {
            const done = p.countTick >= GATE_COUNT_END;
            this.lastRenderMode = "cinematic";
            drawCinematicDialoguePanel(uiDraw, uiInkDraw, uiGlow, art, texts, {
                speaker: done ? "xiaoman" : "narrator",
                who: done ? "小满" : "",
                text: done ? "……二十了。我往北去了。" : "铁门合拢了。她在门外安静地数着数，等里面的人出来……",
                alpha: 0.98,
                elapsed: 0.5,
                cx,
                cy,
                maxW: w - 56 - safe.left - safe.right,
                slotPrefix: "gate_cnt_dlg",
                pulsePhase: this.time,
            });
            return;
        }

        if (this.activeLine === undefined) {
            return;
        }

        const sp = speakerIdOf(this.activeLine);
        const tier = dialogueTierOf(this.activeLine);

        // B 级行进间短语：优先以角色头顶世界空间跟随气泡呈现
        if (tier === "bark" && cam !== undefined) {
            const anchor = this.resolveSpeakerAnchor(p, sp);
            if (anchor !== undefined) {
                this.drawBarkBubble(
                    uiDraw,
                    uiInkDraw,
                    uiGlow,
                    art,
                    texts,
                    this.activeLine,
                    anchor,
                    cam,
                    uiScale,
                    w,
                    h,
                    safe,
                    worldPromptActive,
                );
                return;
            }
        }

        // A 级演出对白（或无在场锚点的回退）：带角色肖像窗的宋明精装对话幕
        this.lastRenderMode = "cinematic";
        const fadeOut = this.activeLineT < 0.18 ? Math.max(0.25, this.activeLineT / 0.18) : 1;
        drawCinematicDialoguePanel(uiDraw, uiInkDraw, uiGlow, art, texts, {
            speaker: sp,
            who: this.activeLine.who,
            text: this.activeLine.text,
            urgent: this.activeLine.urgent === true,
            alpha: fadeOut,
            elapsed: this.activeLineElapsed,
            cx,
            cy,
            maxW: w - 56 - safe.left - safe.right,
            slotPrefix: "main_dlg",
            pulsePhase: this.time,
        });
    }

    /** 军粮棚保留一句推进目标，按键随辅助设置显示。 */
    private granaryCue(p: Play, showKeys: boolean): string {
        const { player, room } = p;
        if (p.cartDocked) {
            if (p.run.c2Latch) {
                const exit = room.campaign?.exitX;
                if (exit !== undefined && player.x >= exit) return "在棚口等小满跟上";
                return "带小满沿中道往右出棚";
            }
            return showKeys ? "到轮窝右边的中道，靠近连杆按 [E] 抬闩" : "到轮窝右边的中道，靠近连杆抬闩";
        }
        if (p.gripping) return "往右把车推入轮窝";
        if (p.cartHandleInReach()) return showKeys ? "按 [E] 握车柄，再往右推车" : "握住车柄，往右推车";

        const bypass = room.companion?.groundBypass;
        if (bypass !== undefined && player.x - player.w / 2 < bypass.x1) {
            if (player.x + player.w / 2 <= bypass.x0) return "从远处绕到粮袋后面，再往右走";
            return "沿粮袋后面往右走，过了矮台再回到中道";
        }
        const track = room.cart.depth ?? 0;
        if (!inReachDepth(player.depth, track)) {
            return player.depth > track ? "往近处回到中道，找板车左侧的车柄" : "往远处回到中道，找板车左侧的车柄";
        }
        const handleX = p.cartAxle + room.cart.handleOffset;
        if (Math.abs(player.x - handleX) <= CART_REACH) return "落到地面，靠近车柄";
        return player.x < handleX ? "往右走到车柄旁" : "往左回到车柄旁";
    }

    /** 顶部指引通道：仅生成精简推进目标、必经机关提示与高危警讯（绝不混入人物对白与战斗命中噪点）。 */
    composeGuidanceLine(p: Play, assistHintsEnabled: boolean): { cue: string; text: string; urgent: boolean } {
        const key = p.room.key;
        if (key === "gate" && (p.phase === "gate-count" || p.phase === "gate-farewell" || p.phase === "gate-hand")) {
            return { cue: "", text: "", urgent: false };
        }
        if (key === "prologue" && p.phase === "prologue-give") {
            return { cue: "", text: "", urgent: false };
        }
        if (key === "tower" && (p.phase === "tower-knock" || p.phase === "tower-given" || p.phase === "tower-end")) {
            return { cue: "", text: "", urgent: false };
        }

        if (!assistHintsEnabled) {
            if (p.flash !== "" && p.flashT > 0 && !this.isCombatNoiseFlash(p.flash)) {
                const cleanFlash = this.stripKeyHintClause(p.flash);
                if (cleanFlash !== "") {
                    const isDanger = cleanFlash.indexOf("中弹") >= 0 || cleanFlash.indexOf("被抓") >= 0 || cleanFlash.indexOf("击倒") >= 0 || cleanFlash.indexOf("看见") >= 0 || cleanFlash.indexOf("追") >= 0;
                    const cue = isDanger ? "危" : (key === "tower" || key === "prologue" ? "" : (p.childMode ? "潜" : ""));
                    return { cue, text: cleanFlash, urgent: isDanger };
                }
            }
            if (key === "c2-granary") {
                return { cue: "", text: this.granaryCue(p, false), urgent: false };
            }
            if (p.childMode && key === "outside" && p.checkpoint < p.room.arch.x1) {
                const text = !p.cartDocked ? "红布车右边伸着车柄，前面是个空车窝。"
                    : (p.player.y > p.room.arch.y + 1 ? "车轮落进窝里，左边的石阶通向拱下。"
                        : "拱下的铁栓收起来了，伏低身子就能过去。");
                return { cue: "", text, urgent: false };
            }
            if (p.childMode && key === "tower") {
                if (p.phase === "tower-wait") return { cue: "", text: "木门里透出灯光，照旧轻敲两下。", urgent: false };
                if (p.phase === "tower-enter") return { cue: "", text: "跨过门槛，走向值夜桌。", urgent: false };
                if (p.phase === "tower-desk") return { cue: "", text: "将针套、指南针与纸条轻放案前。", urgent: false };
            }
            return { cue: "", text: "", urgent: false };
        }

        if (key === "gate" && p.phase === "gate-hold") {
            let threatened = false;
            let hasAliveEnemy = false;
            let i = 0;
            for (i = 0; i < p.enemies.length; i++) {
                if (p.enemies[i].alive) {
                    hasAliveEnemy = true;
                    if (p.enemies[i].warnT > 0) {
                        threatened = true;
                    }
                }
            }
            if (threatened) {
                return { cue: "警", text: "倭寇举铳 —— 贴街垒按住 [SHIFT] 挡弹或先手击倒", urgent: true };
            }
            if (p.coverHug && hasAliveEnemy && !p.coverBlocking) {
                return { cue: "警", text: "背向来敌无法挡弹 —— 换至街垒左侧贴靠", urgent: true };
            }
            return { cue: "守", text: "贴掩体按住 [SHIFT] 挡弹，左键发铳守满四十五秒", urgent: false };
        }

        if (p.flash !== "" && p.flashT > 0 && !this.isCombatNoiseFlash(p.flash)) {
            const isDanger = p.flash.indexOf("中弹") >= 0 || p.flash.indexOf("被抓") >= 0 || p.flash.indexOf("击倒") >= 0 || p.flash.indexOf("看见") >= 0 || p.flash.indexOf("追") >= 0;
            if (isDanger || p.flash.indexOf("受惊") >= 0 || p.flash.indexOf("缺料") >= 0 || p.flash.indexOf("改制") >= 0 || p.flash.indexOf("退回") >= 0) {
                return { cue: isDanger ? "危" : "", text: p.flash, urgent: isDanger };
            }
        }

        if (key === "prologue") {
            if (p.phase === "prologue-wait") {
                return { cue: "行", text: "按 [W/S] 绕过倒柜靠近小满，按 [E] 递针套", urgent: false };
            }
            return { cue: "行", text: "带小满往右穿过门柱", urgent: false };
        }

        if (key === "street") {
            let alive = 0;
            let i = 0;
            for (i = 0; i < p.enemies.length; i++) {
                if (p.enemies[i].alive) { alive += 1; }
            }
            if (alive > 0) {
                return { cue: "战", text: "左键瞄射倭寇，[W/S] 切换前后车道借掩体推进", urgent: false };
            }
            return { cue: "行", text: "带小满从右侧门洞前往检查站", urgent: false };
        }

        if (key === "s1-crossroad") {
            if (p.escort.state === "frozen") {
                return { cue: "危", text: "小满受惊停步 —— 走近按 [E] 轻敲两下安抚", urgent: true };
            }
            return { cue: "行", text: "借街心掩体清理敌兵，护着小满沿右侧进入下一段", urgent: false };
        }

        if (key === "s2-drygoods") {
            if (p.escort.state === "frozen") {
                return { cue: "危", text: "小满受惊停步 —— 走近按 [E] 轻敲两下安抚", urgent: true };
            }
            if (p.run.route === "drygoods" && !p.run.joined) {
                return { cue: "机", text: "走到布行窗板前按 [E] 放下窗板，让小满汇合", urgent: true };
            }
            return { cue: "行", text: "带小满穿过布行街段，向右前往牌坊", urgent: false };
        }

        if (key === "s3-archway") {
            if (p.escort.state === "frozen") {
                return { cue: "危", text: "小满受惊停步 —— 走近按 [E] 轻敲两下安抚", urgent: true };
            }
            return { cue: "行", text: "借掩体压制牌坊守敌，带小满向右进入候检院", urgent: false };
        }

        if (key === "c1-yard") {
            if (p.escort.state === "frozen") {
                return { cue: "危", text: "小满受惊停步 —— 走近按 [E] 轻敲两下安抚", urgent: true };
            }
            if (!p.run.c1Latch) {
                return { cue: "机", text: "绕过庭院掩体到侧门旁按 [E] 抬起门闩，接小满汇合", urgent: true };
            }
            return { cue: "行", text: "侧门已开，等小满跟上一起向右进军粮棚", urgent: false };
        }

        if (key === "c2-granary") {
            return { cue: "机", text: this.granaryCue(p, true), urgent: false };
        }

        if (key === "checkpoint") {
            if (p.escort.state === "frozen") {
                return { cue: "危", text: "小满受惊停步 —— 走近按 [E] 轻敲两下安抚", urgent: true };
            }
            if (!p.cartDocked) {
                return { cue: "机", text: "按住 [E]+[D] 将红布板车推入装卸窝", urgent: false };
            }
            return { cue: "行", text: "车轮落窝，带小满向右出检查站", urgent: false };
        }

        if (key === "gate") {
            if (p.phase === "gate-idle") {
                if (p.gateNeedConfirm) {
                    return {
                        cue: "警",
                        text: p.isNearGateWinchZone()
                            ? "按 [E] 确认重新就位守门"
                            : "回左侧绞盘处按 [E] 确认重新就位守门",
                        urgent: true,
                    };
                }
                if (p.isGatePartnerReady() && !p.isAtGateWinch()) {
                    return {
                        cue: "守",
                        text: "小满已到门洞 —— 速回左侧绞盘中道（或近处按 [E]）开启守点",
                        urgent: true,
                    };
                }
                return {
                    cue: "守",
                    text: "守在左侧绞盘，待小满至右侧门洞即开启守点",
                    urgent: false,
                };
            }
            if (p.phase === "gate-send") {
                return { cue: "行", text: "走到右侧城门边，按 [E] 送小满出城", urgent: false };
            }
            return { cue: "行", text: "沿门外小道向右前往北塔", urgent: false };
        }

        if (key === "outside") {
            if (!p.cartDocked) {
                if (p.gripping || p.cartHandleInReach()) {
                    return { cue: "机", text: "按住 [E]+[D] 把红布车拉进右侧车窝", urgent: false };
                }
                const text = p.player.y < p.room.cart.baseY - 25
                    ? "沿左侧石阶上台，去找红布车右柄"
                    : (p.player.x > p.cartAxle + p.room.cart.handleOffset ? "向左走回红布车右柄" : "向右走到红布车的右柄");
                return { cue: "行", text, urgent: false };
            }
            if (p.checkpoint < p.room.arch.x1) {
                const text = p.player.y > p.room.arch.y + 1
                    ? "车轮落窝了，返回左侧石阶下到地面"
                    : "按住 [CTRL] 蹲伏向右穿过矮拱";
                return { cue: "潜", text, urgent: false };
            }
            return { cue: "行", text: "沿墙根小路向北塔灯火前行", urgent: false };
        }

        if (key === "village") {
            if (p.scavChase) {
                return { cue: "危", text: "拾荒者追来 —— 按住 [CTRL] 钻进桌底甩开视线", urgent: true };
            }
            if (p.passed) {
                return { cue: "潜", text: "走到右侧后墙暗渠口，蹲伏钻入", urgent: false };
            }
            if (p.hasBottle) {
                return { cue: "诱", text: "按住 [F] 瞄准右侧砖地松开投瓶，引开后可从桌前绕行或按 [CTRL] 钻过桌底", urgent: false };
            }
            if (p.scavState === "turn" || p.scavState === "walk" || p.scavState === "stall") {
                return { cue: "潜", text: "拾荒者被声响引开 —— 趁隙从桌前绕过，或按住 [CTRL] 钻过桌底", urgent: false };
            }
            return { cue: "潜", text: "到瓶架旁按 [E] 拾陶瓶，投响引开拾荒者", urgent: false };
        }

        if (key === "forest") {
            if (p.dogState === "chase") {
                return { cue: "危", text: "猎犬追来 —— 速按 [CTRL] 蹲进草丛或钻入树根窄洞", urgent: true };
            }
            if (p.dogState === "ear") {
                return { cue: "警", text: "猎犬竖耳警觉 —— 立刻按住 [CTRL] 伏低别出声", urgent: true };
            }
            return { cue: "潜", text: "按住 [SHIFT] 轻步或 [CTRL] 伏低避开猎犬，沿北向林径赴塔", urgent: false };
        }

        if (key === "tower") {
            if (p.phase === "tower-wait") {
                return { cue: "行", text: "走到木门前按 [E] 轻叩两下", urgent: false };
            }
            if (p.phase === "tower-enter") {
                return { cue: "行", text: "向右跨过门槛，走向值夜桌", urgent: false };
            }
            if (p.phase === "tower-desk") {
                return { cue: "行", text: "值夜桌前按住 [E] 递出针套、指南针与字条", urgent: false };
            }
        }

        return { cue: "", text: "", urgent: false };
    }

    /** 兼容入口：外部测试/查询仍可读取当前对白或低引导推进目标。 */
    composeNarrativeLine(p: Play, assistHintsEnabled: boolean): { cue: string; text: string; urgent: boolean } {
        if (this.activeLine !== undefined) {
            const spoken = this.activeLine.who !== ""
                ? (this.activeLine.who + "：「" + this.activeLine.text + "」")
                : this.activeLine.text;
            const cue = this.activeLine.who === "周戍" ? "兄"
                : (this.activeLine.who === "小满" ? "妹" : "");
            return { cue, text: spoken, urgent: this.activeLine.urgent === true };
        }
        return this.composeGuidanceLine(p, assistHintsEnabled);
    }

    private drawGateCountOverlay(
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        art: AssetSlotHost,
        texts: TextPool,
        p: Play,
        w: number,
        h: number,
    ): void {
        const frac = Math.min(1, p.countTick / GATE_COUNT_END);
        const countNum = gateCountAtTick(p.countTick);
        uiDraw.drawRect(Rect(0, 0, w, h), Color(7, 9, 15, Math.round(78 + frac * 116)));

        const cy = h * 0.56;
        art.tryPlace("ink_petal_mist", "gate_count_mist", w * 0.5, cy, 290, 220, {
            color: toColor(PALETTE.inkMist), opacity: 0.34 + frac * 0.20, layer: 0,
        });
        drawMistCurve(art, "gate_count_wisp", w * 0.5, cy - 8, 420, 76, PALETTE.jadeMist, 0.22, 0);

        const numZh = toChineseUpper(countNum);
        texts.put("title", numZh, w * 0.5, cy + 8, toColor(PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 12, 0.42 + frac * 0.56, 0.10);
        drawHairline(uiInkDraw, art, "gate_count_div", w * 0.5, cy - 34, 240, PALETTE.silkDim, 0.62, true, 2);
        texts.put("sm", "城外静候 · 默数至二十", w * 0.5, cy - 58, toColor(PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 3.4, 0.84, 0.08);


    }

    /**
     * 北塔尾声「登记簿末页」V2：
     * 使用 640×440 高清冷素宣纸页（ink_song_paper，冷调素月灰白 + 对折书页柔影 + 远山淡墨暗纹）
     * 搭配极细明版朱丝栏、新致宋焦墨清字与一枚文人孤印「守望」，彻底告别发糊土黄羊皮纸。
     */
    private drawTowerRegistryCard(
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        uiGlow: DrawNode.Type,
        art: AssetSlotHost,
        texts: TextPool,
        p: Play,
        w: number,
        h: number,
        assistHintsEnabled: boolean,
        inputMode: InputMode,
        gamepadLayout: GamepadLayout,
    ): void {
        const cardW = 588;
        const cardH = 382;
        const cx = (w - cardW) * 0.5;
        const cy = (h - cardH) * 0.5 + 10;
        const midX = w * 0.5;
        const midY = cy + cardH * 0.5;

        // 鸦青静夜暗幕 + 宣纸底柔影
        uiDraw.drawRect(Rect(0, 0, w, h), Color(7, 9, 15, 174));
        art.tryPlace("ink_frame_mask", "reg_shadow", midX, midY - 6, cardW + 58, cardH + 50, {
            color: toColor(PALETTE.voidDark), opacity: 0.82, layer: -1,
        });

        // 640×440 高清冷素宣书页
        if (!art.tryPlace("ink_song_paper", "registry_song_paper", midX, midY, cardW, cardH, { opacity: 0.98, layer: 1 })) {
            uiDraw.drawRect(Rect(cx, cy, cardW, cardH), toColor(PALETTE.xuanPaper, 246), 1.0, toColor(PALETTE.silkDim, 180));
        }
        fillRadialGlow(uiGlow, midX, midY + 46, 240, 130, Color(235, 224, 202, 14), Color(235, 224, 202, 0), 14);

        // 明版朱丝栏（极细暗胭脂单线外框 + 舒朗横栏）
        const padX = 46;
        const padY = 36;
        const inX = cx + padX;
        const inY = cy + padY;
        const inW = cardW - padX * 2;
        const inH = cardH - padY * 2;
        const redSilk = toColor(PALETTE.rouge, 118);
        const redSilkFaint = toColor(PALETTE.rouge, 64);

        uiInkDraw.drawRect(Rect(inX, inY, inW, inH), Color(0, 0, 0, 0), 0.9, redSilk);
        uiInkDraw.drawRect(Rect(inX + 4, inY + 4, inW - 8, inH - 8), Color(0, 0, 0, 0), 0.55, redSilkFaint);

        // 天头：北塔入塔登记簿 · 末页
        const headY = inY + inH - 28;
        texts.put("md", "北塔入塔登记簿 · 末页", inX + 20, headY, toColor(PALETTE.xuanInk), 0, 0.5, TextAlign.Left, 2.4, 0.94, 0);
        texts.put("xs", "守望行记", inX + inW - 20, headY, toColor(PALETTE.xuanInkSub), 1, 0.5, TextAlign.Right, 2.0, 0.78, 0);
        uiInkDraw.drawSegment(Vec2(inX + 14, headY - 22), Vec2(inX + inW - 14, headY - 22), 0.85, redSilk);

        // 肆拾壹：小满入塔记录（新致宋焦墨字，零黑边）
        const reunion = (p.endingLines.length >= 2 && p.endingLines[1] !== "") || p.storyRoute === "soldier";
        const row1Y = headY - 56;
        texts.put("sm", "肆拾壹   小满 · 持黄铜指南针与纸条 · 已入塔", inX + 20, row1Y, toColor(PALETTE.xuanInk), 0, 0.5, TextAlign.Left, 0.8, 0.94, 0);
        texts.put(
            "xs",
            reunion ? "附注：兄妹并肩抵塔；怀铜针、手书一纸。" : ("附注：" + NEEDLE_NOTE_LINES[0] + " —— " + NEEDLE_NOTE_LINES[1]),
            inX + 20,
            row1Y - 28,
            toColor(PALETTE.xuanInkSub),
            0,
            0.5,
            TextAlign.Left,
            0.6,
            0.88,
            0,
        );
        uiInkDraw.drawSegment(Vec2(inX + 16, row1Y - 48), Vec2(inX + inW - 16, row1Y - 48), 0.65, redSilkFaint);

        // 肆拾贰：团圆线写满周戍，单人线留白待归（不盖完成章）
        const blankY = row1Y - 80;
        const pulse = 0.66 + 0.34 * Math.sin(this.time * 2.2);
        if (reunion) {
            texts.put("sm", "肆拾贰   周戍 · 兄妹同行 · 已入塔", inX + 20, blankY, toColor(PALETTE.xuanInk), 0, 0.5, TextAlign.Left, 0.8, 0.94, 0);
            texts.put("xs", "附注：门内断后脱身，同抵北塔值夜室。", inX + 20, blankY - 26, toColor(PALETTE.xuanInkSub), 0, 0.5, TextAlign.Left, 0.6, 0.86, 0);
        } else {
            texts.put("sm", "肆拾贰", inX + 20, blankY, toColor(PALETTE.rouge), 0, 0.5, TextAlign.Left, 1.0, 0.92, 0);
            uiInkDraw.drawSegment(Vec2(inX + 94, blankY - 7), Vec2(inX + inW - 116, blankY - 7), 0.95, toColor(PALETTE.xuanInkSub, 155 * pulse));
            texts.put("xs", "（空行留待）", inX + inW - 104, blankY, toColor(PALETTE.xuanInkSub), 0, 0.5, TextAlign.Left, 1.0, 0.82 * pulse, 0);
        }

        // 尾声落款：龙藏体「向西守望」+ 唯一文人孤印「守望」
        if (p.phase === "tower-end") {
            const signY = inY + 46;
            texts.put("banner", "向西守望", midX - 18, signY, toColor(PALETTE.xuanInk), 0.5, 0.5, TextAlign.Center, 6.5, 0.92, 0);
            drawLoneSeal(uiInkDraw, art, texts, "reg_lone_seal", midX + 86, signY, 22, 42, "守", "望", PALETTE.sealRed, PALETTE.sealText, 0.92, 4);

            drawSilkVeil(uiDraw, art, "reg_hint_veil", midX, cy - 28, 390, 32, PALETTE.inkWash, 0.72, 0);
            const rawEndHint = assistHintsEnabled
                ? (inputMode === "kbm" ? "按 E / 左键继续     ·     Esc 暂歇" : "按 E 再次启程     ·     Esc 暂歇")
                : "Esc 暂歇";
            const endHint = getActiveTarget().adaptHintSentence(rawEndHint, inputMode, gamepadLayout);
            texts.put("xs", endHint, midX, cy - 28, toColor(PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 1.6, 0.92, 0.08);
        }
    }

    private drawAreaBanner(
        uiDraw: DrawNode.Type,
        uiInkDraw: DrawNode.Type,
        art: AssetSlotHost,
        texts: TextPool,
        roomKey: string,
        w: number,
        h: number,
    ): void {
        const theme = themeOf(roomKey);
        const t = this.bannerT / this.bannerMax;
        let alpha = 1;
        if (t > 0.82) {
            alpha = (1 - t) / 0.18;
        } else if (t < 0.28) {
            alpha = t / 0.28;
        }
        const cx = w * 0.5;
        const cy = h * 0.77;
        const spread = Math.min(1, alpha * 1.15);

        // 烟岚流云曲线 + 轻柔烟幕 + 霜月游丝
        drawSilkVeil(uiDraw, art, "banner_veil", cx, cy - 2, 480 * spread + 100, 92, PALETTE.inkWash, 0.76 * alpha, -1);
        drawMistCurve(art, "banner_mist", cx, cy + 4, 460 * spread, 72, theme.accent, 0.28 * alpha, 0);
        drawHairline(uiInkDraw, art, "banner_line", cx, cy - 16, 320 * spread, PALETTE.silkLine, 0.64 * alpha, false, 2);

        // 龙藏体瘦逸行书章名（中间点一枚精致菱花微星，无红方块印）
        const sep = " · ";
        const idx = theme.titleZh.indexOf(sep);
        const dotCol = roomKey === "gate" ? PALETTE.rouge : PALETTE.silkLine;
        if (theme.backdropKey !== undefined) {
            texts.put("lg", theme.titleZh, cx, cy + 14, toColor(PALETTE.textBright),
                0.5, 0.5, TextAlign.Center, 1.0, alpha, 0.10);
        } else if (idx > 0) {
            const leftPart = theme.titleZh.slice(0, idx);
            const rightPart = theme.titleZh.slice(idx + sep.length);
            const lw = visualTextWidth(leftPart, 42);
            const rw = visualTextWidth(rightPart, 42);
            const dotGap = 28;
            const totalW = lw + rw + dotGap;
            const leftEdge = cx - totalW * 0.5;
            const dotX = leftEdge + lw + dotGap * 0.5;

            texts.put("banner", leftPart, leftEdge, cy + 14, toColor(PALETTE.textBright), 0, 0.5, TextAlign.Left, 2.0, alpha, 0.10);
            drawBlossomDot(uiInkDraw, art, "banner_mid_dot", dotX, cy + 12, 11, dotCol, 0.92 * alpha, 4);
            texts.put("banner", rightPart, dotX + dotGap * 0.5, cy + 14, toColor(PALETTE.textBright), 0, 0.5, TextAlign.Left, 2.0, alpha, 0.10);
        } else {
            texts.put("banner", theme.titleZh, cx, cy + 14, toColor(PALETTE.textBright), 0.5, 0.5, TextAlign.Center, 3.0, alpha, 0.10);
        }
        texts.put("xs", theme.actCode + "  ·  " + theme.volumeTagZh, cx, cy - 34, toColor(PALETTE.textMid), 0.5, 0.5, TextAlign.Center, 2.2, 0.82 * alpha, 0.08);
    }
}
