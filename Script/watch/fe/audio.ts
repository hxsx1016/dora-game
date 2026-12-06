/**
 * 《向西守望》七轨专业音频导演与事件防重播控制器（v2 · audio-pro-overhaul）。
 *
 * 架构职责与零回归保障：
 * 1. 保留既有 5 条世界逻辑音轨（voice / wind / water / ambience / sfx）与 getTrackList() 契约；
 * 2. 独立第 6 轨 BGM 总线（bgmBus）：playBackground() 最高优先级防抢轨 + 双槽等功率交叉淡化 +
 *    同步动态情绪叠加层（bgmLayer，供战斗/潜行/追逐平滑融合）+ setLoopPoint()；
 * 3. 新增独立第 7 轨界面交互总线（uiBus）与独立 uiSources 池：
 *    - 彻底隔离 stopRoomTransient()（点击「开始游戏/选章/回标题」绝不腰斩 game_start / menu_confirm）；
 *    - 彻底隔离 worldPlaySpeed（慢时换弹期间界面按钮音保持 1.0x 原速）；
 *    - 彻底隔离局内暂歇（Esc 暂停期间 UI 音效清脆响亮，绝不被冻结）；
 * 4. 双级暂停分离 + 防爆音挂起：
 *    - setAppSuspended(true)（切后台/窗口失焦）先把 7 条总线在 140ms 内淡到 0，再真正 freeze SoLoud 声部；
 *      恢复时先 unfreeze（此时总线增益仍为 0）并先落暂停 duck 目标，再 200ms 淡入 —— 绝不硬切 setPauseAllCurrent
 *      （硬切会让正在播放的波形瞬断成 0，产生「咚」式爆音，也是全场静音状态的来源）；
 *    - setPaused(true)（局内 Esc 暂歇）保持 BGM 不断流，平滑压低至 0.42x 并施加 1350 Hz 温暖低通，
 *      同时柔化环境底噪、静音世界战斗瞬时音，取消暂歇丝滑回升；
 * 5. 脏检查写入（仅增益变化 > 0.0015 时写底层音量，根治每帧 60 次冗余 syncWorklet/总线写入）与 UI 异步预热；
 * 6. 角色专属声纹气口（assets/audio/voice_cue/*，彻底告别用菜单按钮声冒充 NPC 说话）+ 无连重多变体轮播 +
 *    6 处可选发现与全量 NPC 生态音效接入。
 */

import { Audio, AudioBus, AudioFilter, AudioSource, Cache, Content, Node, thread } from "Dora";
import { Play, PlayEvent } from "Script/watch/play";
import { ControlSettings } from "Script/watch/controls_config";
import { FrameEvents } from "Script/watch/fe/adapter";
import { isArtifactWeaponId } from "Script/watch/fe/renderer/afterimage_artifact";

export type AudioTrack = "voice" | "wind" | "water" | "ambience" | "sfx";

export interface AudioLogEntry {
    tick: number;
    seq: number;
    track: AudioTrack;
    cueId: string;
    dedupeKey: string;
    path: string;
    volume: number;
    looped: boolean;
    playedBackend: boolean;
}

export interface BgmLogEntry {
    id: string;
    path: string;
    looping: boolean;
    loopPoint: number;
    playedBackend: boolean;
}

export interface AudioPlayOpts {
    pan?: number;
    protected?: boolean;
    volumeJitter?: number;
}

export interface BgmPlayOpts {
    volume?: number;
    fadeIn?: number;
    fadeOut?: number;
    looping?: boolean;
    loopPoint?: number;
    restart?: boolean;
}

interface ActiveLoop {
    track: AudioTrack;
    path: string;
    volume: number;
    lastAppliedVol: number;
    source: AudioSource.Type | undefined;
    handler: number | undefined;
    lastRetryAt: number;
}

interface BgmSlot {
    id: string;
    path: string;
    baseVolume: number;
    currentFade: number;
    lastAppliedVol: number;
    looping: boolean;
    loopPoint: number;
    source: AudioSource.Type | undefined;
    handler: number | undefined;
    /** 本次交叉淡化开始时的淡入/淡出起点（0.001..1）；淡出槽以它线性收敛到 0，避免中途切曲音量跳回 1。 */
    fadeFrom: number;
    /** 起播失败后的重试时间与已重试次数（防止一次失败留下永久静音的死槽）。 */
    retryAt: number;
    retryCount: number;
    /** 是否至少成功起播过一次（防止非循环曲 splash 自然播完后被首手势解锁重播）。 */
    startedOnce: boolean;
}

/** 已交给 SoLoud 自行淡出、等待回收的旧 BGM 声源（避免硬 stop 产生爆音）。 */
interface RetiringBgm {
    source: AudioSource.Type | undefined;
    handler: number | undefined;
    removeAt: number;
}

interface BgmLayerSlot {
    id: string;
    path: string;
    baseVolume: number;
    currentMix: number;
    targetMix: number;
    fadeSpeed: number;
    lastAppliedVol: number;
    source: AudioSource.Type | undefined;
    handler: number | undefined;
}

const ALL_TRACKS: AudioTrack[] = ["voice", "wind", "water", "ambience", "sfx"];
const MAX_PLAY_LOG = 256;
const MAX_BGM_LOG = 64;
const VOL_EPS = 0.0015;
/** 切后台/失焦：总线淡出与淡入时长（秒）。硬切 setPauseAllCurrent 会在波形中途瞬断产生爆音。 */
const SUSPEND_FADE_OUT_SEC = 0.14;
const SUSPEND_FADE_IN_SEC = 0.20;
/** 挂起淡出归零后额外等待的静音缓冲时长（秒），确保音频线程先刷出一块零帧再 freeze SoLoud。 */
const SUSPEND_SILENCE_HOLD_SEC = 0.045;
/** 低通滤波器截止频率硬安全边界（Hz）：严守奈奎斯特余量，并在淡出结束后真正卸载滤波器。 */
const LOWPASS_MIN_HZ = 120;
const LOWPASS_MAX_HZ = 6000;
const LOWPASS_RELEASE_HZ = 5800;
const LOWPASS_DETACH_PAD_SEC = 0.06;
/** 慢时换弹/选卡聚焦期间环境轨平滑压暗倍率（取代危险且对子声部无效的 bus.playSpeed 缩放）。 */
const SLOWMO_ENV_GAIN = 0.55;
/** 单次 BGM 起播失败后的重试间隔（秒）与最大重试次数。 */
const BGM_RETRY_DELAY_SEC = 0.6;
const BGM_MAX_RETRY = 3;
/** 循环/环境槽首播失败后的重试节流间隔（秒）。 */
const LOOP_RETRY_DELAY_SEC = 0.8;
/** UI fallback 句柄数组上限（防止无 AudioSource 环境下无限增长）。 */
const MAX_UI_HANDLERS = 8;
/** 音频健康自检：连续多少帧「BGM 槽该响却不响」后强制恢复并写诊断日志。 */
const AUDIO_HEALTH_FRAMES = 90;
/** 运行时诊断日志（写在存档可写目录，Windows 便携包即 saves/ 下）。 */
const AUDIO_DIAG_FILE = "audio-diag.log";
const AUDIO_DIAG_MAX_LINES = 120;
/** 空村铁盆段内 X（与 village_undertable.ts VILLAGE_BASIN_OFFSET_X = 548 保持单一真源对齐） */
const VILLAGE_BASIN_OFFSET_X = 548;
const VILLAGE_BASIN_HIT_RADIUS = 24;
const VILLAGE_SOFT_HIT_RADIUS = 34;

const UI_PREWARM_FILES: readonly string[] = [
    "assets/audio/ui/menu_hover.ogg",
    "assets/audio/ui/menu_confirm.ogg",
    "assets/audio/ui/menu_back.ogg",
    "assets/audio/ui/game_start.ogg",
    "assets/audio/ui/pause_open.ogg",
    "assets/audio/ui/pause_close.ogg",
    "assets/audio/ui/setting_toggle.ogg",
    "assets/audio/ui/chapter_banner.ogg",
    "assets/audio/ui/talent_appear.ogg",
    "assets/audio/ui/talent_pick.ogg",
    "assets/audio/ui/segment_clear.ogg",
];

const VOICE_CUE_ROOT = "assets/audio/voice_cue/";
const SPEAKER_VOICE_CUES: Record<string, readonly string[]> = {
    zhoushu: [
        VOICE_CUE_ROOT + "zhoushu_1.ogg",
        VOICE_CUE_ROOT + "zhoushu_2.ogg",
        VOICE_CUE_ROOT + "zhoushu_3.ogg",
    ],
    xiaoman: [
        VOICE_CUE_ROOT + "xiaoman_1.ogg",
        VOICE_CUE_ROOT + "xiaoman_2.ogg",
        VOICE_CUE_ROOT + "xiaoman_3.ogg",
    ],
    xiaoman_urgent: [
        VOICE_CUE_ROOT + "xiaoman_urgent_1.ogg",
        VOICE_CUE_ROOT + "xiaoman_urgent_2.ogg",
    ],
    raider: [
        VOICE_CUE_ROOT + "raider_1.ogg",
        VOICE_CUE_ROOT + "raider_2.ogg",
        VOICE_CUE_ROOT + "raider_3.ogg",
    ],
    scavenger: [
        VOICE_CUE_ROOT + "scavenger_1.ogg",
        VOICE_CUE_ROOT + "scavenger_2.ogg",
        VOICE_CUE_ROOT + "scavenger_3.ogg",
    ],
    guard: [
        VOICE_CUE_ROOT + "guard_1.ogg",
        VOICE_CUE_ROOT + "guard_2.ogg",
        VOICE_CUE_ROOT + "guard_3.ogg",
    ],
    father: [
        VOICE_CUE_ROOT + "father_1.ogg",
        VOICE_CUE_ROOT + "father_2.ogg",
    ],
    mother: [
        VOICE_CUE_ROOT + "mother_1.ogg",
        VOICE_CUE_ROOT + "mother_2.ogg",
    ],
    narrator: [
        VOICE_CUE_ROOT + "narrator_1.ogg",
        VOICE_CUE_ROOT + "narrator_2.ogg",
    ],
};

function isFiniteNum(v: number): boolean {
    return v === v && v !== Infinity && v !== -Infinity;
}

function clamp01(v: number): number {
    if (!isFiniteNum(v)) {
        return 0;
    }
    return Math.max(0, Math.min(1, v));
}

function clampPan(v: number): number {
    if (!isFiniteNum(v)) {
        return 0;
    }
    return Math.max(-0.85, Math.min(0.85, v));
}

function clampLowpassHz(hz: number): number {
    if (!isFiniteNum(hz)) {
        return LOWPASS_RELEASE_HZ;
    }
    return Math.max(LOWPASS_MIN_HZ, Math.min(LOWPASS_MAX_HZ, hz));
}

/**
 * Dora SSR Lua 运行时中，AudioBus / AudioSource 为带 __call 元表的可调用表（type 为 "table" 而非 "function"）。
 * 统一以 isCallableCtor 判定，避免音轨总线与循环声源在实机下退化失效。
 */
function isCallableCtor(ctor: unknown): boolean {
    return ctor !== undefined && (typeof ctor === "function" || typeof ctor === "object");
}

function safeCreateBus(): AudioBus.Type | undefined {
    if (!isCallableCtor(AudioBus)) {
        return undefined;
    }
    try {
        return AudioBus();
    } catch {
        return undefined;
    }
}

function safeCreateSource(
    path: string,
    autoRemove: boolean,
    bus: AudioBus.Type | undefined,
): AudioSource.Type | undefined {
    if (!isCallableCtor(AudioSource)) {
        return undefined;
    }
    try {
        return AudioSource(path, autoRemove, bus);
    } catch {
        return undefined;
    }
}

function safeAudioPlay(path: string, loop: boolean): number {
    if (typeof Audio === "undefined" || typeof Audio.play !== "function") {
        return 0;
    }
    try {
        return Audio.play(path, loop);
    } catch {
        return 0;
    }
}

function safePlayBackground(src: AudioSource.Type): boolean {
    try {
        if (typeof src.playBackground === "function") {
            return src.playBackground();
        }
    } catch {
        // 精简/模拟环境无 playBackground 时安全回退至 play()
    }
    try {
        return src.play();
    } catch {
        return false;
    }
}

function safeSetLowpass(
    bus: AudioBus.Type | undefined,
    active: boolean,
    cutoffHz: number,
    fadeSec: number,
    alreadyAttached: boolean,
): boolean {
    if (bus === undefined) {
        return alreadyAttached;
    }
    const safeCutoff = clampLowpassHz(cutoffHz);
    const safeFade = Math.max(0.02, isFiniteNum(fadeSec) ? fadeSec : 0.2);
    try {
        if (active) {
            if (!alreadyAttached) {
                bus.setFilter(0, AudioFilter.BiquadResonant);
                // 优先立刻把 WET 归零，最大程度压缩跨锁初始化窗口（SoLoud 默认 WET=1, FREQ=1000Hz）
                bus.setFilterParameter(0, 0, 0.0);
                bus.setFilterParameter(0, 1, 0);
                bus.setFilterParameter(0, 2, LOWPASS_RELEASE_HZ);
                bus.setFilterParameter(0, 3, 1.15);
                bus.setFilterParameter(0, 0, 0.0);
            }
            bus.fadeFilterParameter(0, 0, 1.0, safeFade);
            bus.fadeFilterParameter(0, 2, safeCutoff, safeFade);
            return true;
        } else if (alreadyAttached) {
            bus.fadeFilterParameter(0, 2, LOWPASS_RELEASE_HZ, safeFade);
            bus.fadeFilterParameter(0, 0, 0.0, safeFade);
        }
    } catch {
        // 无声设备或后端不支持滤波时静默忽略
    }
    return alreadyAttached;
}

function safeClearLowpass(bus: AudioBus.Type | undefined): void {
    if (bus === undefined) {
        return;
    }
    try {
        bus.setFilter(0, AudioFilter.None);
    } catch {
        // 无声设备或后端不支持滤波时静默忽略
    }
}

function resolveExisting(preferred: string, fallback: string): string {
    if (preferred !== "" && Content.exist(preferred)) {
        return preferred;
    }
    return fallback;
}

export class AudioDirector {
    private hostNode: Node.Type | undefined;
    private buses: Record<AudioTrack, AudioBus.Type | undefined>;
    private bgmBus: AudioBus.Type | undefined;
    private uiBus: AudioBus.Type | undefined;

    private trackVolumes: Record<AudioTrack, number>;
    private trackMuted: Record<AudioTrack, boolean>;
    private lastAppliedTrackGain: Record<AudioTrack, number>;
    private lastAppliedBgmBusGain = -1;
    private lastAppliedUiBusGain = -1;
    private bgmVolume = 1;
    private bgmMuted = false;

    // 用户四通道音量设置（独立于内部场景轨道音量，便于即时同步与零回归测试）
    private userMasterVol = 1.0;
    private userBgmVol = 0.8;
    private userSfxVol = 0.9;
    private userVoiceVol = 1.0;

    // 房间瞬时声源与独立 UI 声源严格隔离：切房 stopRoomTransient 绝不腰斩 UI 交互音
    private activeSources: AudioSource.Type[] = [];
    private activeHandlers: number[] = [];
    private uiSources: AudioSource.Type[] = [];
    private uiHandlers: number[] = [];
    private activeLoops: Record<string, ActiveLoop> = {};
    private sceneAmbSlots: Record<string, ActiveLoop> = {};
    private menuAmbSlot: ActiveLoop | undefined;

    private bgmCurrent: BgmSlot | undefined;
    private bgmFading: BgmSlot | undefined;
    private bgmLayer: BgmLayerSlot | undefined;
    private bgmFadeTimer = 0;
    private bgmFadeDuration = 0;

    // 闪避与滤波状态机
    private bgmTargetDuck = 1.0;
    private bgmDuckGain = 1.0;
    private bgmVoiceDuckHold = 0;
    private bgmVoiceDuckFloor = 0.48;
    private bgmManualDuck = 1.0;
    private bgmPauseGain = 1.0;
    private bgmMenuSubGain = 1.0;
    private bgmMuffled = false;
    private menuSubMuffled = false;
    private spaceMuffled = false;
    private bgmFilterMode: "none" | "slowmo" | "pause" | "menusub" = "none";
    private envFilterMode: "none" | "space" | "slowmo" | "pause" = "none";
    private bgmFilterAttached = false;
    private windFilterAttached = false;
    private ambFilterAttached = false;
    private waterFilterAttached = false;
    private bgmFilterDetachAt = -1;
    private windFilterDetachAt = -1;
    private ambFilterDetachAt = -1;
    private waterFilterDetachAt = -1;
    private worldSlowmoEnvGain = 1.0;
    private bgmLog: BgmLogEntry[] = [];

    private dedupeSet: Record<string, boolean> = {};
    private playLog: AudioLogEntry[] = [];
    private uiCooldowns: Record<string, number> = {};
    private foleyCooldowns: Record<string, number> = {};
    private variantLastIdx: Record<string, number> = {};
    private clockSec = 0;
    private jitterSeq = 0;
    private dialogueCueCount = 0;
    private lastDialogueCueSpeaker = "";
    private camCenterX = 0;
    private camSpanX = 1000;
    private paused = false;
    private appSuspended = false;
    private worldPlaySpeed = 1;

    // 挂起淡出/淡入状态：软挂起先淡掉总线并保持静音缓冲，再 freeze SoLoud，杜绝硬切爆音与「恢复即满音量回冲」
    private suspendGain = 1;
    private suspendTarget = 1;
    private suspendPausePending = false;
    private suspendHoldTimer = 0;
    // 旧声源延迟回收队列 + 音频健康自检/诊断日志
    private retiringBgm: RetiringBgm[] = [];
    private healthStallFrames = 0;
    private bgmRecoverAttempts = 0;
    private diagLines: string[] = [];
    private diagDirty = false;
    private lastDiagFlushSec = -99;

    constructor() {
        this.buses = {
            voice: safeCreateBus(),
            wind: safeCreateBus(),
            water: safeCreateBus(),
            ambience: safeCreateBus(),
            sfx: safeCreateBus(),
        };
        this.bgmBus = safeCreateBus();
        this.uiBus = safeCreateBus();
        this.trackVolumes = {
            voice: 1,
            wind: 1,
            water: 1,
            ambience: 1,
            sfx: 1,
        };
        this.trackMuted = {
            voice: false,
            wind: false,
            water: false,
            ambience: false,
            sfx: false,
        };
        this.lastAppliedTrackGain = {
            voice: -1,
            wind: -1,
            water: -1,
            ambience: -1,
            sfx: -1,
        };
        this.syncAllBusGains();
    }

    /** 将音频宿主节点挂到场景树，供 AudioSource 节点托管生命周期 */
    attachHost(parent: Node.Type): void {
        if (this.hostNode !== undefined) {
            return;
        }
        const n = Node();
        n.order = -1;
        n.addTo(parent);
        this.hostNode = n;
    }

    /** 异步预热高频界面音效缓存，消除 Windows / Web / Android 首次按键同步读盘卡顿 */
    prewarmUiAudio(): void {
        const list: string[] = [];
        let i = 0;
        for (i = 0; i < UI_PREWARM_FILES.length; i++) {
            const p = UI_PREWARM_FILES[i];
            if (Content.exist(p)) {
                list.push(p);
            }
        }
        if (list.length === 0) {
            return;
        }
        if (typeof thread === "function" && typeof Cache !== "undefined" && typeof Cache.loadAsync === "function") {
            try {
                thread(() => {
                    Cache.loadAsync(list);
                    return true;
                });
                return;
            } catch {
                // 回退同步预热
            }
        }
        if (typeof Cache !== "undefined" && typeof Cache.load === "function") {
            for (i = 0; i < list.length; i++) {
                try {
                    Cache.load(list[i]);
                } catch {
                    // 静默忽略不支持缓存预热的测试环境
                }
            }
        }
    }

    /** 同步当前镜头世界中心与可视宽度，用于 2D 立体声像（pan）计算 */
    setCameraRef(centerX: number, worldSpanX: number): void {
        this.camCenterX = centerX;
        this.camSpanX = Math.max(240, worldSpanX);
    }

    /** 根据世界 X 坐标计算立体声像 pan ∈ [-0.85, 0.85] */
    panForWorldX(worldX: number): number {
        return clampPan((worldX - this.camCenterX) / (this.camSpanX * 0.48));
    }

    /** 无连重多变体选择器：防止连续触发同一拟音/声纹造成机械机关枪听感 */
    pickVariant(poolKey: string, candidates: readonly string[]): string {
        if (candidates.length === 0) {
            return "";
        }
        if (candidates.length === 1) {
            return candidates[0];
        }
        const prev = this.variantLastIdx[poolKey] ?? -1;
        this.jitterSeq = (this.jitterSeq + 1) % 97;
        let idx = (prev + 1 + (this.jitterSeq % (candidates.length - 1))) % candidates.length;
        if (idx === prev) {
            idx = (prev + 1) % candidates.length;
        }
        this.variantLastIdx[poolKey] = idx;
        return candidates[idx];
    }

    /** 应用 controls.txt 中的四通道用户音量并即时刷新全部 7 条总线 */
    applyUserVolumes(s: Pick<ControlSettings, "masterVol" | "bgmVol" | "sfxVol" | "voiceVol">): void {
        const nextMaster = clamp01(s.masterVol);
        const nextBgm = clamp01(s.bgmVol);
        const nextSfx = clamp01(s.sfxVol);
        const nextVoice = clamp01(s.voiceVol);
        // 玩家在设置页主动拉高滑块时解除对应的快捷键静音态，避免调大音量仍无声
        if (nextMaster > this.userMasterVol + VOL_EPS && this.isAllMuted()) {
            this.setAllMuted(false);
        } else {
            if (nextBgm > this.userBgmVol + VOL_EPS && this.bgmMuted) {
                this.bgmMuted = false;
            }
            if (nextSfx > this.userSfxVol + VOL_EPS && this.trackMuted.sfx) {
                this.trackMuted.sfx = false;
                this.trackMuted.wind = false;
                this.trackMuted.water = false;
                this.trackMuted.ambience = false;
            }
            if (nextVoice > this.userVoiceVol + VOL_EPS && this.trackMuted.voice) {
                this.trackMuted.voice = false;
            }
        }
        this.userMasterVol = nextMaster;
        this.userBgmVol = nextBgm;
        this.userSfxVol = nextSfx;
        this.userVoiceVol = nextVoice;
        this.syncAllBusGains();
    }

    getUserVolumes(): { masterVol: number; bgmVol: number; sfxVol: number; voiceVol: number } {
        return {
            masterVol: this.userMasterVol,
            bgmVol: this.userBgmVol,
            sfxVol: this.userSfxVol,
            voiceVol: this.userVoiceVol,
        };
    }

    isPaused(): boolean {
        return this.paused;
    }

    isAppSuspended(): boolean {
        return this.appSuspended;
    }

    getTrackVolume(track: AudioTrack): number {
        return this.trackVolumes[track];
    }

    setTrackVolume(track: AudioTrack, volume: number): void {
        const clamped = clamp01(volume);
        if (Math.abs(this.trackVolumes[track] - clamped) < VOL_EPS) {
            return;
        }
        this.trackVolumes[track] = clamped;
        this.syncBusGain(track);
    }

    getBgmVolume(): number {
        return this.bgmVolume;
    }

    setBgmVolume(volume: number): void {
        const clamped = clamp01(volume);
        if (Math.abs(this.bgmVolume - clamped) < VOL_EPS) {
            return;
        }
        this.bgmVolume = clamped;
        this.syncBgmBusGain();
    }

    isTrackMuted(track: AudioTrack): boolean {
        return this.trackMuted[track];
    }

    setTrackMuted(track: AudioTrack, muted: boolean): void {
        if (this.trackMuted[track] === muted) {
            return;
        }
        this.trackMuted[track] = muted;
        this.syncBusGain(track);
        if (track === "sfx") {
            this.syncUiBusGain();
        }
    }

    /** 是否已全局静音（5 条世界逻辑音轨与 BGM 总线均静音） */
    isAllMuted(): boolean {
        if (!this.bgmMuted) {
            return false;
        }
        let i = 0;
        for (i = 0; i < ALL_TRACKS.length; i++) {
            if (!this.trackMuted[ALL_TRACKS[i]]) {
                return false;
            }
        }
        return true;
    }

    /** 直接设定全局静音状态（同步覆盖 5 条世界轨、BGM 总线与 UI 总线） */
    setAllMuted(muted: boolean): void {
        let i = 0;
        for (i = 0; i < ALL_TRACKS.length; i++) {
            this.trackMuted[ALL_TRACKS[i]] = muted;
            this.syncBusGain(ALL_TRACKS[i]);
        }
        this.bgmMuted = muted;
        this.syncBgmBusGain();
        this.syncUiBusGain();
    }

    /** 一键切换全局静音（同步覆盖全 7 条总线） */
    toggleAllMuted(): boolean {
        const next = !this.isAllMuted();
        this.setAllMuted(next);
        return next;
    }

    /**
     * Web 浏览器首手势解锁后补同步循环音轨、场景环境与 BGM：
     * - 已在播放的声源仅同步增益，绝不中断或重头播放；
     * - 预热高频 UI 音效缓存。
     */
    unlockAndResyncAfterGesture(): void {
        this.prewarmUiAudio();
        this.syncAllBusGains();
        if (this.appSuspended) {
            return;
        }
        this.resyncLoopMap(this.activeLoops);
        this.resyncLoopMap(this.sceneAmbSlots);
        if (this.menuAmbSlot !== undefined) {
            this.resyncSingleLoop(this.menuAmbSlot);
        }
        if (this.bgmCurrent !== undefined) {
            const slot = this.bgmCurrent;
            const stillPlaying = slot.source !== undefined && slot.source.playing;
            // 非循环曲（如开机 splash）已经完整播过一次后不再重播，仅补起尚未播过的或循环曲
            const shouldStart = slot.looping || !slot.startedOnce;
            if (!stillPlaying && slot.handler === undefined && shouldStart && slot.path !== "" && Content.exist(slot.path)) {
                this.startBgmSlotSource(slot);
            } else {
                this.applyBgmSlotGain(slot);
            }
        }
        if (this.bgmLayer !== undefined && this.bgmLayer.targetMix > 0.01) {
            const layer = this.bgmLayer;
            const stillPlaying = layer.source !== undefined && layer.source.playing;
            if (!stillPlaying && layer.handler === undefined && layer.path !== "" && Content.exist(layer.path)) {
                this.startBgmLayerSource(layer);
            } else {
                this.applyBgmLayerGain(layer);
            }
        }
    }

    private resyncLoopMap(map: Record<string, ActiveLoop>): void {
        for (const loopId in map) {
            this.resyncSingleLoop(map[loopId]);
        }
    }

    private resyncSingleLoop(entry: ActiveLoop): void {
        const bus = this.buses[entry.track];
        const trackGain = this.effectiveTrackGain(entry.track);
        const targetVol = bus !== undefined ? entry.volume : entry.volume * trackGain;
        const stillPlaying = entry.source !== undefined && entry.source.playing;
        if (stillPlaying || entry.handler !== undefined) {
            if (entry.source !== undefined && Math.abs(entry.lastAppliedVol - targetVol) >= VOL_EPS) {
                entry.source.volume = targetVol;
                entry.lastAppliedVol = targetVol;
            }
            return;
        }
        if (entry.source !== undefined) {
            try {
                entry.source.removeFromParent(true);
            } catch {
                // 忽略
            }
            entry.source = undefined;
        }
        if (entry.path !== "" && Content.exist(entry.path)) {
            const created = safeCreateSource(entry.path, false, bus);
            if (created !== undefined) {
                created.looping = true;
                created.volume = targetVol;
                if (this.hostNode !== undefined) {
                    created.addTo(this.hostNode);
                }
                if (created.play()) {
                    entry.source = created;
                    entry.lastAppliedVol = targetVol;
                } else {
                    created.removeFromParent(true);
                }
            } else {
                const h = safeAudioPlay(entry.path, true);
                if (h > 0) {
                    entry.handler = h;
                }
            }
        }
    }

    /**
     * 调整慢时聚焦状态（换弹 / 肉鸽展卷慢时同步压暗 BGM 与环境底噪，保留 voice 与 uiBus 清晰）：
     * - 绝不改动 SoLoud AudioBus.playSpeed / fadePlaySpeed：
     *   1) SoLoud BusInstance::getAudio 会把缩放后的采样率抵消回 1.0x，对子声部并无真实慢放效果，只会产生降采样混叠；
     *   2) 当总线曾挂过 BiquadResonantFilter 时，bus.playSpeed=0.25 会把奈奎斯特降到 5512.5 Hz，
     *      超过截止频率即令 IIR 极点发散成 NaN 毒化全游戏混音并在 Windows SSE 下锁死 +0.937 直流无声。
     */
    setWorldPlaySpeed(speed: number): void {
        const next = isFiniteNum(speed) ? Math.max(0.25, Math.min(2.0, speed)) : 1.0;
        const wasMuffled = this.bgmMuffled;
        const wantMuffle = next < 0.85;
        if (wantMuffle !== this.bgmMuffled) {
            this.bgmMuffled = wantMuffle;
            this.refreshBgmFilter();
            this.refreshEnvFilter();
            if (wasMuffled && !wantMuffle) {
                this.diagEvent("slowmo-exit");
            }
        }
        if (Math.abs(next - this.worldPlaySpeed) < 0.001) {
            return;
        }
        this.worldPlaySpeed = next;
    }

    /** 空间闷音滤效（暗渠 / 低拱 / 厨柜内压暗室外风噪，离出平滑恢复） */
    setSpaceMuffled(muffled: boolean): void {
        if (this.spaceMuffled === muffled) {
            return;
        }
        this.spaceMuffled = muffled;
        this.refreshEnvFilter();
    }

    /** 菜单二级页（选章 / 设置 / 图解 / 档案）轻微空间感滤效，增强界面纵深感 */
    setMenuSubscreenMuffled(muffled: boolean): void {
        if (this.menuSubMuffled === muffled) {
            return;
        }
        this.menuSubMuffled = muffled;
        this.refreshBgmFilter();
    }

    private refreshBgmFilter(): void {
        let nextMode: "none" | "slowmo" | "pause" | "menusub" = "none";
        if (this.paused) {
            nextMode = "pause";
        } else if (this.bgmMuffled) {
            nextMode = "slowmo";
        } else if (this.menuSubMuffled) {
            nextMode = "menusub";
        }
        if (nextMode === this.bgmFilterMode) {
            return;
        }
        this.bgmFilterMode = nextMode;
        if (nextMode === "slowmo") {
            this.bgmFilterDetachAt = -1;
            this.bgmFilterAttached = safeSetLowpass(this.bgmBus, true, 950, 0.18, this.bgmFilterAttached);
        } else if (nextMode === "pause") {
            this.bgmFilterDetachAt = -1;
            this.bgmFilterAttached = safeSetLowpass(this.bgmBus, true, 1350, 0.22, this.bgmFilterAttached);
        } else if (nextMode === "menusub") {
            this.bgmFilterDetachAt = -1;
            this.bgmFilterAttached = safeSetLowpass(this.bgmBus, true, 3600, 0.25, this.bgmFilterAttached);
        } else {
            this.bgmFilterAttached = safeSetLowpass(this.bgmBus, false, LOWPASS_RELEASE_HZ, 0.25, this.bgmFilterAttached);
            if (this.bgmFilterAttached) {
                this.bgmFilterDetachAt = this.clockSec + 0.25 + LOWPASS_DETACH_PAD_SEC;
            }
        }
    }

    private refreshEnvFilter(): void {
        let nextMode: "none" | "space" | "slowmo" | "pause" = "none";
        if (this.paused) {
            nextMode = "pause";
        } else if (this.spaceMuffled) {
            nextMode = "space";
        } else if (this.bgmMuffled) {
            nextMode = "slowmo";
        }
        if (nextMode === this.envFilterMode) {
            return;
        }
        this.envFilterMode = nextMode;
        if (nextMode === "pause") {
            this.windFilterDetachAt = -1;
            this.ambFilterDetachAt = -1;
            this.waterFilterDetachAt = -1;
            this.windFilterAttached = safeSetLowpass(this.buses.wind, true, 900, 0.22, this.windFilterAttached);
            this.ambFilterAttached = safeSetLowpass(this.buses.ambience, true, 1100, 0.22, this.ambFilterAttached);
            this.waterFilterAttached = safeSetLowpass(this.buses.water, true, 1000, 0.22, this.waterFilterAttached);
        } else if (nextMode === "space") {
            this.windFilterDetachAt = -1;
            this.ambFilterDetachAt = -1;
            this.windFilterAttached = safeSetLowpass(this.buses.wind, true, 1100, 0.25, this.windFilterAttached);
            this.ambFilterAttached = safeSetLowpass(this.buses.ambience, true, 1450, 0.25, this.ambFilterAttached);
            this.waterFilterAttached = safeSetLowpass(this.buses.water, false, LOWPASS_RELEASE_HZ, 0.25, this.waterFilterAttached);
            if (this.waterFilterAttached) {
                this.waterFilterDetachAt = this.clockSec + 0.25 + LOWPASS_DETACH_PAD_SEC;
            }
        } else if (nextMode === "slowmo") {
            this.windFilterDetachAt = -1;
            this.ambFilterDetachAt = -1;
            this.waterFilterDetachAt = -1;
            this.windFilterAttached = safeSetLowpass(this.buses.wind, true, 1200, 0.18, this.windFilterAttached);
            this.ambFilterAttached = safeSetLowpass(this.buses.ambience, true, 1500, 0.18, this.ambFilterAttached);
            this.waterFilterAttached = safeSetLowpass(this.buses.water, true, 1300, 0.18, this.waterFilterAttached);
        } else {
            this.windFilterAttached = safeSetLowpass(this.buses.wind, false, LOWPASS_RELEASE_HZ, 0.25, this.windFilterAttached);
            this.ambFilterAttached = safeSetLowpass(this.buses.ambience, false, LOWPASS_RELEASE_HZ, 0.25, this.ambFilterAttached);
            this.waterFilterAttached = safeSetLowpass(this.buses.water, false, LOWPASS_RELEASE_HZ, 0.25, this.waterFilterAttached);
            const detachAt = this.clockSec + 0.25 + LOWPASS_DETACH_PAD_SEC;
            if (this.windFilterAttached) {
                this.windFilterDetachAt = detachAt;
            }
            if (this.ambFilterAttached) {
                this.ambFilterDetachAt = detachAt;
            }
            if (this.waterFilterAttached) {
                this.waterFilterDetachAt = detachAt;
            }
        }
    }

    /** 低通淡出完毕后真正卸载空闲滤波器，避免闲置 IIR 滤波器常驻总线消耗算力或残留状态 */
    private sweepDetachingFilters(): void {
        if (this.bgmFilterDetachAt >= 0 && this.clockSec >= this.bgmFilterDetachAt) {
            this.bgmFilterDetachAt = -1;
            if (this.bgmFilterMode === "none" && this.bgmFilterAttached) {
                safeClearLowpass(this.bgmBus);
                this.bgmFilterAttached = false;
            }
        }
        if (this.windFilterDetachAt >= 0 && this.clockSec >= this.windFilterDetachAt) {
            this.windFilterDetachAt = -1;
            if (this.envFilterMode === "none" && this.windFilterAttached) {
                safeClearLowpass(this.buses.wind);
                this.windFilterAttached = false;
            }
        }
        if (this.ambFilterDetachAt >= 0 && this.clockSec >= this.ambFilterDetachAt) {
            this.ambFilterDetachAt = -1;
            if (this.envFilterMode === "none" && this.ambFilterAttached) {
                safeClearLowpass(this.buses.ambience);
                this.ambFilterAttached = false;
            }
        }
        if (this.waterFilterDetachAt >= 0 && this.clockSec >= this.waterFilterDetachAt) {
            this.waterFilterDetachAt = -1;
            if ((this.envFilterMode === "none" || this.envFilterMode === "space") && this.waterFilterAttached) {
                safeClearLowpass(this.buses.water);
                this.waterFilterAttached = false;
            }
        }
    }

    private effectiveTrackGain(track: AudioTrack): number {
        if (this.trackMuted[track]) {
            return 0;
        }
        const userCat = track === "voice" ? this.userVoiceVol : this.userSfxVol;
        let pauseScale = 1.0;
        if (this.paused) {
            if (track === "sfx" || track === "voice") {
                pauseScale = 0.0;
            } else {
                // 暂歇时保留柔和低通的环境风声/雨火呼吸感
                pauseScale = 0.28;
            }
        }
        const slowmoScale = (track === "wind" || track === "water" || track === "ambience")
            ? this.worldSlowmoEnvGain
            : 1.0;
        return clamp01(this.trackVolumes[track] * this.userMasterVol * userCat * pauseScale * slowmoScale * this.suspendGain);
    }

    private effectiveUiGain(): number {
        if (this.isAllMuted() || this.trackMuted.sfx) {
            return 0;
        }
        return clamp01(this.userMasterVol * this.userSfxVol * this.suspendGain);
    }

    private effectiveBgmGain(): number {
        if (this.bgmMuted) {
            return 0;
        }
        return clamp01(
            this.bgmVolume
            * this.bgmDuckGain
            * this.bgmPauseGain
            * this.bgmMenuSubGain
            * this.userMasterVol
            * this.userBgmVol
            * this.suspendGain,
        );
    }

    private syncBusGain(track: AudioTrack): void {
        const bus = this.buses[track];
        const gain = this.effectiveTrackGain(track);
        if (bus !== undefined) {
            if (Math.abs(this.lastAppliedTrackGain[track] - gain) >= VOL_EPS) {
                bus.volume = gain;
                this.lastAppliedTrackGain[track] = gain;
            }
            return;
        }
        this.lastAppliedTrackGain[track] = gain;
        // 无独立 AudioBus 回退时同步更新活跃循环音量
        for (const id in this.activeLoops) {
            const e = this.activeLoops[id];
            if (e.track === track && e.source !== undefined) {
                const v = e.volume * gain;
                if (Math.abs(e.lastAppliedVol - v) >= VOL_EPS) {
                    e.source.volume = v;
                    e.lastAppliedVol = v;
                }
            }
        }
        for (const id in this.sceneAmbSlots) {
            const e = this.sceneAmbSlots[id];
            if (e.track === track && e.source !== undefined) {
                const v = e.volume * gain;
                if (Math.abs(e.lastAppliedVol - v) >= VOL_EPS) {
                    e.source.volume = v;
                    e.lastAppliedVol = v;
                }
            }
        }
        if (this.menuAmbSlot !== undefined && this.menuAmbSlot.track === track && this.menuAmbSlot.source !== undefined) {
            const v = this.menuAmbSlot.volume * gain;
            if (Math.abs(this.menuAmbSlot.lastAppliedVol - v) >= VOL_EPS) {
                this.menuAmbSlot.source.volume = v;
                this.menuAmbSlot.lastAppliedVol = v;
            }
        }
    }

    private syncUiBusGain(): void {
        const gain = this.effectiveUiGain();
        if (this.uiBus !== undefined && Math.abs(this.lastAppliedUiBusGain - gain) >= VOL_EPS) {
            this.uiBus.volume = gain;
            this.lastAppliedUiBusGain = gain;
        }
    }

    private syncBgmBusGain(): void {
        const gain = this.effectiveBgmGain();
        if (this.bgmBus !== undefined) {
            if (Math.abs(this.lastAppliedBgmBusGain - gain) >= VOL_EPS) {
                this.bgmBus.volume = gain;
                this.lastAppliedBgmBusGain = gain;
            }
        } else {
            this.lastAppliedBgmBusGain = gain;
            if (this.bgmCurrent !== undefined) {
                this.applyBgmSlotGain(this.bgmCurrent);
            }
            if (this.bgmFading !== undefined) {
                this.applyBgmSlotGain(this.bgmFading);
            }
            if (this.bgmLayer !== undefined) {
                this.applyBgmLayerGain(this.bgmLayer);
            }
        }
    }

    private syncAllBusGains(): void {
        let i = 0;
        for (i = 0; i < ALL_TRACKS.length; i++) {
            this.syncBusGain(ALL_TRACKS[i]);
        }
        this.syncBgmBusGain();
        this.syncUiBusGain();
    }

    private applyBgmSlotGain(slot: BgmSlot): void {
        if (slot.source === undefined) {
            return;
        }
        const cueVol = clamp01(slot.baseVolume * slot.currentFade);
        const target = this.bgmBus !== undefined ? cueVol : cueVol * this.effectiveBgmGain();
        if (Math.abs(slot.lastAppliedVol - target) >= VOL_EPS) {
            slot.source.volume = target;
            slot.lastAppliedVol = target;
        }
    }

    private applyBgmLayerGain(layer: BgmLayerSlot): void {
        if (layer.source === undefined) {
            return;
        }
        const cueVol = clamp01(layer.baseVolume * layer.currentMix);
        const target = this.bgmBus !== undefined ? cueVol : cueVol * this.effectiveBgmGain();
        if (Math.abs(layer.lastAppliedVol - target) >= VOL_EPS) {
            layer.source.volume = target;
            layer.lastAppliedVol = target;
        }
    }

    private startBgmSlotSource(slot: BgmSlot): boolean {
        if (slot.path === "" || !Content.exist(slot.path)) {
            return false;
        }
        const src = safeCreateSource(slot.path, false, this.bgmBus);
        if (src !== undefined) {
            src.looping = slot.looping;
            if (slot.looping && slot.loopPoint > 0.01) {
                try {
                    src.setLoopPoint(slot.loopPoint);
                } catch {
                    // 静默忽略不支持 setLoopPoint 的环境
                }
            }
            try {
                src.setProtected(true);
            } catch {
                // 静默忽略
            }
            slot.source = src;
            // 起播音量不低于 0.001，规避原生 SoLoud 将 0 音量声源标为 INAUDIBLE 的边缘现象
            const initFade = Math.max(0.001, slot.currentFade);
            const initCue = clamp01(slot.baseVolume * initFade);
            const initVol = this.bgmBus !== undefined ? initCue : initCue * this.effectiveBgmGain();
            src.volume = Math.max(0.001, initVol);
            slot.lastAppliedVol = src.volume;
            if (this.hostNode !== undefined) {
                src.addTo(this.hostNode);
            }
            const ok = safePlayBackground(src);
            if (ok) {
                slot.startedOnce = true;
                return true;
            }
            src.removeFromParent(true);
            slot.source = undefined;
        }
        const h = safeAudioPlay(slot.path, slot.looping);
        if (h > 0) {
            slot.handler = h;
            slot.startedOnce = true;
            return true;
        }
        return false;
    }

    private startBgmLayerSource(layer: BgmLayerSlot): boolean {
        if (layer.path === "" || !Content.exist(layer.path)) {
            return false;
        }
        const src = safeCreateSource(layer.path, false, this.bgmBus);
        if (src !== undefined) {
            src.looping = true;
            try {
                src.setProtected(true);
            } catch {
                // 静默忽略
            }
            layer.source = src;
            src.volume = 0.001;
            layer.lastAppliedVol = 0.001;
            if (this.hostNode !== undefined) {
                src.addTo(this.hostNode);
            }
            const ok = safePlayBackground(src);
            if (ok) {
                return true;
            }
            src.removeFromParent(true);
            layer.source = undefined;
        }
        return false;
    }

    private disposeBgmSlot(slot: BgmSlot | undefined, fadeSec: number = 0): void {
        if (slot === undefined) {
            return;
        }
        if (slot.source !== undefined) {
            try {
                slot.source.stop(fadeSec);
            } catch {
                // 忽略
            }
            slot.source.removeFromParent(true);
            slot.source = undefined;
        }
        if (slot.handler !== undefined && typeof Audio !== "undefined" && typeof Audio.stop === "function") {
            Audio.stop(slot.handler);
            slot.handler = undefined;
        }
    }

    /** 让单个 AudioSource 平滑淡出后延迟从场景树移除，消除 stop(0) 硬截断咔哒声 */
    private retireSource(src: AudioSource.Type | undefined, fadeSec: number): void {
        if (src === undefined) {
            return;
        }
        const fade = Math.max(0.02, fadeSec);
        try {
            if (src.playing) {
                src.stop(fade);
                this.retiringBgm.push({ source: src, handler: undefined, removeAt: this.clockSec + fade + 0.08 });
                return;
            }
        } catch {
            // 忽略
        }
        try {
            src.removeFromParent(true);
        } catch {
            // 忽略
        }
    }

    /**
     * 让旧 BGM 声源交给 SoLoud 自行淡出，稍后再从场景树回收。
     * 旧实现用 disposeBgmSlot(..., 0) 在交叉淡化中途硬 stop，波形瞬断即爆音。
     */
    private retireBgmSlot(slot: BgmSlot | undefined, fadeSec: number): void {
        if (slot === undefined) {
            return;
        }
        const fade = Math.max(0.03, fadeSec);
        if (slot.source !== undefined) {
            try {
                slot.source.stop(fade);
            } catch {
                // 忽略
            }
            this.retiringBgm.push({ source: slot.source, handler: undefined, removeAt: this.clockSec + fade + 0.15 });
            slot.source = undefined;
        }
        if (slot.handler !== undefined) {
            this.retiringBgm.push({ source: undefined, handler: slot.handler, removeAt: this.clockSec + fade + 0.15 });
            slot.handler = undefined;
        }
    }

    private sweepRetiringBgm(): void {
        if (this.retiringBgm.length === 0) {
            return;
        }
        let w = 0;
        for (let i = 0; i < this.retiringBgm.length; i++) {
            const r = this.retiringBgm[i];
            if (this.clockSec < r.removeAt) {
                this.retiringBgm[w] = r;
                w += 1;
                continue;
            }
            if (r.source !== undefined) {
                try {
                    r.source.removeFromParent(true);
                } catch {
                    // 忽略
                }
            }
            if (r.handler !== undefined && typeof Audio !== "undefined" && typeof Audio.stop === "function") {
                try {
                    Audio.stop(r.handler);
                } catch {
                    // 忽略
                }
            }
        }
        this.retiringBgm.length = w;
    }

    /**
     * BGM 起播失败自愈：一次 load/voice 失败不应让该曲永久静音。
     * 间隔 BGM_RETRY_DELAY_SEC 重试，最多 BGM_MAX_RETRY 次，并留下诊断日志。
     */
    private retryStalledBgm(): void {
        const slot = this.bgmCurrent;
        if (slot === undefined || slot.source !== undefined || slot.handler !== undefined) {
            return;
        }
        if (slot.retryAt < 0 || this.clockSec < slot.retryAt) {
            return;
        }
        if (slot.retryCount >= BGM_MAX_RETRY) {
            slot.retryAt = -1;
            return;
        }
        slot.retryCount += 1;
        slot.retryAt = this.clockSec + BGM_RETRY_DELAY_SEC;
        const ok = this.startBgmSlotSource(slot);
        this.diagLog("warn", "bgm retry " + slot.retryCount + "/" + BGM_MAX_RETRY + " " + slot.id + " ok=" + ok);
    }

    /**
     * 每帧音频健康自检（由前端在非暂停/非挂起帧调用）：
     * 循环 BGM 槽存在、淡入已结束，却既无 source 又在播放 → 连续 AUDIO_HEALTH_FRAMES 帧后强制重启并记日志。
     */
    noteFrameHealth(paused: boolean): void {
        if (paused || this.appSuspended || this.suspendGain <= 0.001) {
            this.healthStallFrames = 0;
            return;
        }
        const slot = this.bgmCurrent;
        if (slot === undefined || !slot.looping) {
            // 非循环曲（片头 splash）自然播完属于正常结束，不做自愈
            this.healthStallFrames = 0;
            return;
        }
        const dead = slot.source === undefined && slot.handler === undefined;
        const silent = slot.source !== undefined && !slot.source.playing;
        const lowFade = this.bgmFadeDuration <= 0.01 && slot.currentFade < 0.05;
        if (!dead && !silent && !lowFade) {
            this.healthStallFrames = 0;
            this.bgmRecoverAttempts = 0;
            return;
        }
        if (this.bgmRecoverAttempts >= BGM_MAX_RETRY) {
            // 达到单曲自愈上限后停止重试，防止损坏资源或无声设备导致每 1.5s 无限重试与反复写盘
            this.healthStallFrames = 0;
            return;
        }
        this.healthStallFrames += 1;
        if (this.healthStallFrames < AUDIO_HEALTH_FRAMES) {
            return;
        }
        this.healthStallFrames = 0;
        this.bgmRecoverAttempts += 1;
        this.diagLog(
            "warn",
            "bgm stalled (" + this.bgmRecoverAttempts + "/" + BGM_MAX_RETRY + "): id=" + slot.id
            + " dead=" + dead + " silent=" + silent
            + " fade=" + slot.currentFade.toFixed(3) + " paused=" + this.paused + " suspended=" + this.appSuspended,
        );
        this.recoverBgm();
    }

    /** 强制重启当前 BGM 声源（健康自检的恢复动作）。 */
    recoverBgm(): boolean {
        const slot = this.bgmCurrent;
        if (slot === undefined) {
            return false;
        }
        if (slot.source !== undefined) {
            this.retireSource(slot.source, 0.05);
            slot.source = undefined;
        }
        if (slot.handler !== undefined && typeof Audio !== "undefined" && typeof Audio.stop === "function") {
            try {
                Audio.stop(slot.handler);
            } catch {
                // 忽略
            }
            slot.handler = undefined;
        }
        slot.retryAt = -1;
        if (slot.currentFade < 0.05) {
            // 自检只在淡化已结束的帧触发，此时正常音量应是 1.0；不能把槽位留在 5% 的死音量上
            slot.currentFade = 1.0;
            slot.fadeFrom = 1.0;
        }
        const ok = this.startBgmSlotSource(slot);
        this.applyBgmSlotGain(slot);
        this.diagLog("warn", "bgm recovered: id=" + slot.id + " ok=" + ok);
        return ok;
    }

    /** 追加一行运行时音频诊断日志（限长滚动，写入存档可写目录，异常一律静默）。 */
    diagLog(tag: string, message: string): void {
        const line = "[t=" + this.clockSec.toFixed(2) + "][" + tag + "] " + message;
        this.diagLines.push(line);
        this.diagDirty = true;
        if (this.diagLines.length > AUDIO_DIAG_MAX_LINES) {
            this.diagLines.shift();
        }
    }

    /** 记录焦点/挂起/恢复等关键事件（用于复现「进双人线换弹完成后没声音」类问题）。 */
    diagEvent(message: string): void {
        this.diagLog("app", message + " paused=" + this.paused + " suspended=" + this.appSuspended
            + " bgm=" + (this.bgmCurrent !== undefined ? this.bgmCurrent.id : "-")
            + " fade=" + (this.bgmCurrent !== undefined ? this.bgmCurrent.currentFade.toFixed(3) : "-")
            + " speed=" + this.worldPlaySpeed.toFixed(2));
    }

    /** 把诊断日志落盘；失败静默，绝不影响游戏。 */
    flushDiag(): void {
        if (this.diagLines.length === 0 || !this.diagDirty) {
            return;
        }
        this.diagDirty = false;
        this.lastDiagFlushSec = this.clockSec;
        try {
            Content.save(AUDIO_DIAG_FILE, this.diagLines.join("\n") + "\n");
        } catch {
            // 只读或测试环境忽略
        }
    }

    private maybeFlushDiag(): void {
        if (this.diagDirty && this.clockSec - this.lastDiagFlushSec >= 2.0) {
            this.flushDiag();
        }
    }

    private disposeBgmLayer(layer: BgmLayerSlot | undefined, fadeSec: number = 0.05): void {
        if (layer === undefined) {
            return;
        }
        if (layer.source !== undefined) {
            if (fadeSec > 0.01) {
                this.retireSource(layer.source, fadeSec);
            } else {
                try {
                    layer.source.stop(0);
                } catch {
                    // 忽略
                }
                layer.source.removeFromParent(true);
            }
            layer.source = undefined;
        }
        if (layer.handler !== undefined && typeof Audio !== "undefined" && typeof Audio.stop === "function") {
            Audio.stop(layer.handler);
            layer.handler = undefined;
        }
    }

    /**
     * 播放或交叉淡化切换 BGM（独立于 activeLoops，不污染 gameplay playLog）：
     * - 同 id 且未指定 restart 时仅在目标音量变化时更新，绝不每帧重复写底层属性；
     * - 切曲采用双槽等功率交叉淡化（Equal-Power Crossfade）与 playBackground() 保护。
     */
    playBgm(id: string, path: string, opts?: BgmPlayOpts): boolean {
        const vol = clamp01(opts?.volume ?? 0.85);
        const fadeIn = Math.max(0, opts?.fadeIn ?? 1.4);
        const looping = opts?.looping ?? true;
        const loopPoint = Math.max(0, opts?.loopPoint ?? 0);
        const restart = opts?.restart === true;

        if (!restart && this.bgmCurrent !== undefined && this.bgmCurrent.id === id && this.bgmCurrent.path === path) {
            if (Math.abs(this.bgmCurrent.baseVolume - vol) >= VOL_EPS) {
                this.bgmCurrent.baseVolume = vol;
                this.applyBgmSlotGain(this.bgmCurrent);
            }
            // 同曲请求可让「起播失败待重试」的槽位立刻进入重试队列
            if (this.bgmCurrent.source === undefined && this.bgmCurrent.handler === undefined
                && this.bgmCurrent.retryAt < 0 && this.bgmCurrent.retryCount < BGM_MAX_RETRY) {
                this.bgmCurrent.retryAt = this.clockSec + 0.05;
            }
            return false;
        }

        // 上一段正在淡出的旧曲绝不硬 stop：交给 SoLoud 淡出后回收，避免中途切曲爆音
        if (this.bgmFading !== undefined) {
            this.retireBgmSlot(this.bgmFading, 0.25);
            this.bgmFading = undefined;
        }
        if (this.bgmCurrent !== undefined) {
            if (fadeIn > 0.05) {
                const outgoing = this.bgmCurrent;
                outgoing.fadeFrom = Math.max(0.001, outgoing.currentFade);
                this.bgmFading = outgoing;
            } else {
                this.retireBgmSlot(this.bgmCurrent, Math.max(0.05, opts?.fadeOut ?? 0.25));
            }
            this.bgmCurrent = undefined;
        }

        const startFade = fadeIn > 0.05 ? 0.001 : 1.0;
        const nextSlot: BgmSlot = {
            id,
            path,
            baseVolume: vol,
            currentFade: startFade,
            lastAppliedVol: -1,
            looping,
            loopPoint,
            source: undefined,
            handler: undefined,
            fadeFrom: startFade,
            retryAt: -1,
            retryCount: 0,
            startedOnce: false,
        };
        this.bgmRecoverAttempts = 0;
        this.healthStallFrames = 0;
        // 挂起态不直接启动新 SoLoud 声部（否则会绕过已冻结的 setPauseAllCurrent）；回焦后由 resyncAfterResume 补起
        let playedBackend = false;
        if (!this.appSuspended) {
            playedBackend = this.startBgmSlotSource(nextSlot);
            if (!playedBackend) {
                // 一次起播失败不能让该曲永久静音：交给 update -> retryStalledBgm 间隔重试
                nextSlot.retryAt = this.clockSec + BGM_RETRY_DELAY_SEC;
                this.diagLog("warn", "bgm start failed, retry queued: " + id);
            }
        }
        this.bgmCurrent = nextSlot;
        this.bgmFadeDuration = fadeIn;
        this.bgmFadeTimer = 0;

        this.bgmLog.push({ id, path, looping, loopPoint, playedBackend });
        if (this.bgmLog.length > MAX_BGM_LOG) {
            this.bgmLog.shift();
        }
        return true;
    }

    stopBgm(fadeSec: number = 1.0): void {
        this.stopBgmLayer(fadeSec);
        if (this.bgmFading !== undefined) {
            this.retireBgmSlot(this.bgmFading, 0.2);
            this.bgmFading = undefined;
        }
        if (this.bgmCurrent === undefined) {
            return;
        }
        if (fadeSec > 0.05) {
            const outgoing = this.bgmCurrent;
            outgoing.fadeFrom = Math.max(0.001, outgoing.currentFade);
            this.bgmFading = outgoing;
            this.bgmCurrent = undefined;
            this.bgmFadeDuration = fadeSec;
            this.bgmFadeTimer = 0;
        } else {
            this.retireBgmSlot(this.bgmCurrent, 0.2);
            this.bgmCurrent = undefined;
            this.bgmFadeDuration = 0;
            this.bgmFadeTimer = 0;
        }
    }

    /**
     * 控制动态情绪叠加乐层（如战斗鼓弦层、潜行追逐层）：
     * - targetMix ∈ [0, 1] 平滑淡入淡出；
     * - 归零后自动回收底层声源，零闲置资源占用。
     */
    setBgmLayer(id: string, path: string, targetMix: number, baseVolume: number = 0.68, fadeSpeed: number = 2.6): void {
        const clampedMix = clamp01(targetMix);
        const clampedBase = clamp01(baseVolume);
        if (this.bgmLayer !== undefined && this.bgmLayer.id === id && this.bgmLayer.path === path) {
            this.bgmLayer.targetMix = clampedMix;
            this.bgmLayer.baseVolume = clampedBase;
            this.bgmLayer.fadeSpeed = Math.max(0.5, fadeSpeed);
            if (!this.appSuspended && clampedMix > 0.01 && this.bgmLayer.source === undefined && this.bgmLayer.handler === undefined) {
                this.startBgmLayerSource(this.bgmLayer);
            }
            return;
        }
        if (clampedMix <= 0.01) {
            if (this.bgmLayer !== undefined) {
                this.bgmLayer.targetMix = 0;
                this.bgmLayer.fadeSpeed = Math.max(1.2, fadeSpeed);
            }
            return;
        }
        if (this.bgmLayer !== undefined) {
            this.disposeBgmLayer(this.bgmLayer, 0.06);
            this.bgmLayer = undefined;
        }
        if (path === "" || !Content.exist(path)) {
            return;
        }
        const layer: BgmLayerSlot = {
            id,
            path,
            baseVolume: clampedBase,
            currentMix: 0.001,
            targetMix: clampedMix,
            fadeSpeed: Math.max(0.5, fadeSpeed),
            lastAppliedVol: -1,
            source: undefined,
            handler: undefined,
        };
        if (this.appSuspended) {
            this.bgmLayer = layer;
            return;
        }
        if (this.startBgmLayerSource(layer)) {
            this.bgmLayer = layer;
        }
    }

    stopBgmLayer(fadeSec: number = 0.6): void {
        if (this.bgmLayer === undefined) {
            return;
        }
        if (fadeSec <= 0.05) {
            this.disposeBgmLayer(this.bgmLayer);
            this.bgmLayer = undefined;
        } else {
            this.bgmLayer.targetMix = 0;
            this.bgmLayer.fadeSpeed = Math.max(1.2, 2.2 / fadeSec);
        }
    }

    getActiveBgmLayerId(): string {
        return this.bgmLayer !== undefined && this.bgmLayer.targetMix > 0.01 ? this.bgmLayer.id : "";
    }

    /** 场景主动压低或恢复 BGM（如数到 18–20 归零让白） */
    setBgmManualDuck(gain: number): void {
        const clamped = clamp01(gain);
        if (Math.abs(this.bgmManualDuck - clamped) < VOL_EPS) {
            return;
        }
        this.bgmManualDuck = clamped;
    }

    /** 人声/发现音触发时自动压低 BGM，持续 holdSec 秒后平滑回升 */
    triggerVoiceDuck(holdSec: number = 1.6, duckFloor: number = 0.48): void {
        const clampedFloor = clamp01(duckFloor);
        if (this.bgmVoiceDuckHold <= 0 || clampedFloor < this.bgmVoiceDuckFloor) {
            this.bgmVoiceDuckFloor = clampedFloor;
        }
        if (holdSec > this.bgmVoiceDuckHold) {
            this.bgmVoiceDuckHold = holdSec;
        }
    }

    getCurrentBgmId(): string {
        return this.bgmCurrent !== undefined ? this.bgmCurrent.id : "";
    }

    isBgmPlaying(): boolean {
        if (this.bgmCurrent === undefined) {
            return false;
        }
        return (this.bgmCurrent.source !== undefined && this.bgmCurrent.source.playing)
            || this.bgmCurrent.handler !== undefined;
    }

    getBgmLog(): readonly BgmLogEntry[] {
        return this.bgmLog;
    }

    getActiveUiSourceCount(): number {
        this.pruneStoppedUiSources();
        return this.uiSources.length + this.uiHandlers.length;
    }

    /** 每渲染帧推进 BGM 等功率交叉淡化、动态叠加层、人声闪避、暂歇平滑压暗与内部冷却时钟 */
    update(dt: number): void {
        const safeDt = Math.min(0.1, Math.max(0, dt));
        this.clockSec += safeDt;
        // 0. 挂起淡出/淡入必须先推进：完全挂起时其余状态机冻结（省 CPU，也避免后台切曲）
        if (!this.advanceSuspendFade(safeDt)) {
            return;
        }
        // 0b. 旧声源回收 + 空闲低通滤波器卸载 + 起播失败重试
        this.sweepRetiringBgm();
        this.sweepDetachingFilters();
        this.retryStalledBgm();

        // 1. 等功率交叉淡化推进（即便在局内暂歇菜单也平滑完成，绝不卡死在半途）
        if (this.bgmFadeDuration > 0.01 && (this.bgmCurrent !== undefined || this.bgmFading !== undefined)) {
            this.bgmFadeTimer = Math.min(this.bgmFadeDuration, this.bgmFadeTimer + safeDt);
            const u = clamp01(this.bgmFadeTimer / this.bgmFadeDuration);
            if (this.bgmCurrent !== undefined) {
                const incoming = this.bgmCurrent;
                const from = clamp01(incoming.fadeFrom);
                incoming.currentFade = Math.max(0.001, from + (1 - from) * Math.sin(u * Math.PI * 0.5));
                this.applyBgmSlotGain(incoming);
            }
            if (this.bgmFading !== undefined) {
                const outgoing = this.bgmFading;
                // 从「本次淡化开始时的真实音量」收敛到 0；旧实现用 cos 从 1.0 起跳，
                // 会在交叉淡化中途切曲时把正在淡入的旧曲瞬间拉回满音量。
                outgoing.currentFade = Math.max(0, clamp01(outgoing.fadeFrom) * Math.cos(u * Math.PI * 0.5));
                this.applyBgmSlotGain(outgoing);
                if (u >= 0.999) {
                    // 交由短淡出队列清理，避免音频线程尚未渲染零音量帧即硬 stop 产生尾咔哒
                    this.retireBgmSlot(this.bgmFading, 0.03);
                    this.bgmFading = undefined;
                }
            }
            if (u >= 0.999) {
                this.bgmFadeDuration = 0;
            }
        }

        // 2. 动态情绪叠加层平滑推进
        if (this.bgmLayer !== undefined) {
            const layer = this.bgmLayer;
            const target = this.paused ? 0 : layer.targetMix;
            if (Math.abs(target - layer.currentMix) > 0.002) {
                const step = Math.min(1, safeDt * layer.fadeSpeed);
                layer.currentMix += (target - layer.currentMix) * step;
                this.applyBgmLayerGain(layer);
            }
            if (layer.targetMix <= 0.002 && layer.currentMix <= 0.006) {
                this.disposeBgmLayer(layer, 0.04);
                this.bgmLayer = undefined;
            }
        }

        // 3. 人声自动闪避、暂歇平滑压暗、二级菜单柔和衰减、慢时环境轨柔化
        let bgmDirty = false;
        if (!this.paused && this.bgmVoiceDuckHold > 0) {
            this.bgmVoiceDuckHold = Math.max(0, this.bgmVoiceDuckHold - safeDt);
            if (this.bgmVoiceDuckHold <= 0) {
                this.bgmVoiceDuckFloor = 0.48;
            }
        }
        const voiceDuck = this.bgmVoiceDuckHold > 0 ? this.bgmVoiceDuckFloor : 1.0;
        this.bgmTargetDuck = Math.min(voiceDuck, this.bgmManualDuck);
        if (Math.abs(this.bgmTargetDuck - this.bgmDuckGain) > 0.002) {
            const speed = this.bgmTargetDuck < this.bgmDuckGain ? 7.5 : 2.2;
            this.bgmDuckGain += (this.bgmTargetDuck - this.bgmDuckGain) * Math.min(1, safeDt * speed);
            bgmDirty = true;
        }

        const wantPauseGain = this.paused ? 0.42 : 1.0;
        if (Math.abs(wantPauseGain - this.bgmPauseGain) > 0.002) {
            this.bgmPauseGain += (wantPauseGain - this.bgmPauseGain) * Math.min(1, safeDt * 7.0);
            bgmDirty = true;
        }

        const wantMenuSubGain = this.menuSubMuffled ? 0.80 : 1.0;
        if (Math.abs(wantMenuSubGain - this.bgmMenuSubGain) > 0.002) {
            this.bgmMenuSubGain += (wantMenuSubGain - this.bgmMenuSubGain) * Math.min(1, safeDt * 5.0);
            bgmDirty = true;
        }

        const wantSlowmoEnvGain = (this.bgmMuffled && !this.paused) ? SLOWMO_ENV_GAIN : 1.0;
        if (Math.abs(wantSlowmoEnvGain - this.worldSlowmoEnvGain) > 0.002) {
            const envSpeed = wantSlowmoEnvGain < this.worldSlowmoEnvGain ? 9.0 : 6.0;
            this.worldSlowmoEnvGain += (wantSlowmoEnvGain - this.worldSlowmoEnvGain) * Math.min(1, safeDt * envSpeed);
            this.syncBusGain("wind");
            this.syncBusGain("water");
            this.syncBusGain("ambience");
        }

        if (bgmDirty) {
            this.syncBgmBusGain();
        }

        this.maybeFlushDiag();
    }

    /**
     * 播放界面 UI 交互音：
     * - 走独立第 7 轨 uiBus 与独立 uiSources 池；
     * - 绝不被切房 stopRoomTransient() 腰斩，绝不受慢时换弹变速影响，暂停态全速清晰发声。
     */
    playUi(cueId: string, path: string, volume: number = 0.72, cooldownSec: number = 0.045): boolean {
        if (this.appSuspended) {
            return false;
        }
        const prevAt = this.uiCooldowns[cueId] ?? -99;
        if (this.clockSec - prevAt < cooldownSec) {
            return false;
        }
        this.uiCooldowns[cueId] = this.clockSec;
        return this.playUiFireAndForget(path, volume);
    }

    private playUiFireAndForget(path: string, volume: number): boolean {
        if (path === "" || !Content.exist(path)) {
            return false;
        }
        this.pruneStoppedUiSources();
        // 连击上限保护：UI 池最多同时保留 8 条声源，避免狂按按键耗尽 SoLoud 32 声部预算
        while (this.uiSources.length >= 8) {
            const oldest = this.uiSources.shift();
            if (oldest !== undefined) {
                if (oldest.playing) {
                    oldest.stop(0.02);
                }
                oldest.removeFromParent(true);
            }
        }
        const cueVol = clamp01(volume);
        const bus = this.uiBus ?? this.buses.sfx;
        const src = safeCreateSource(path, false, bus);
        if (src !== undefined) {
            src.volume = bus !== undefined ? cueVol : cueVol * this.effectiveUiGain();
            src.looping = false;
            try {
                src.setProtected(true);
            } catch {
                // 忽略
            }
            if (this.hostNode !== undefined) {
                src.addTo(this.hostNode);
            }
            if (src.play()) {
                this.uiSources.push(src);
                return true;
            }
            src.removeFromParent(true);
            return false;
        }
        const h = safeAudioPlay(path, false);
        if (h > 0) {
            this.uiHandlers.push(h);
            while (this.uiHandlers.length > MAX_UI_HANDLERS) {
                this.uiHandlers.shift();
            }
            return true;
        }
        return false;
    }

    /**
     * 播放拟音 Foley（脚步/翻滚/跳跃/残影等，带微幅响度自然抖动与冷却节流，不污染事件测试 playLog）
     */
    playFoley(
        cueId: string,
        path: string,
        volume: number = 0.65,
        pan: number = 0,
        cooldownMs: number = 60,
    ): boolean {
        if (this.paused || this.appSuspended) {
            return false;
        }
        const prevAt = this.foleyCooldowns[cueId] ?? -99;
        if ((this.clockSec - prevAt) * 1000 < cooldownMs) {
            return false;
        }
        this.foleyCooldowns[cueId] = this.clockSec;
        this.jitterSeq = (this.jitterSeq + 1) % 7;
        const jitter = 0.94 + this.jitterSeq * 0.02;
        return this.playFireAndForget("sfx", path, clamp01(volume * jitter), pan, false);
    }

    /** 播放 NPC 行为声效/呼喝/警觉气口（支持 sfx 或 voice 轨，带冷却、响度微抖与立体声像） */
    playNpcCue(
        cueId: string,
        path: string,
        volume: number = 0.68,
        pan: number = 0,
        cooldownMs: number = 180,
        track: AudioTrack = "sfx",
    ): boolean {
        if (this.paused || this.appSuspended) {
            return false;
        }
        const prevAt = this.foleyCooldowns[cueId] ?? -99;
        if ((this.clockSec - prevAt) * 1000 < cooldownMs) {
            return false;
        }
        this.foleyCooldowns[cueId] = this.clockSec;
        this.jitterSeq = (this.jitterSeq + 1) % 7;
        const jitter = 0.93 + this.jitterSeq * 0.022;
        if (track === "voice") {
            this.triggerVoiceDuck(0.65, 0.78);
        }
        return this.playFireAndForget(track, path, clamp01(volume * jitter), pan, track === "voice");
    }

    /** 播放 6 处诗意可选发现的专属声效（轻柔微压 BGM 以凸显细微声响） */
    playDiscoveryCue(discoveryId: string, path: string, volume: number = 0.84, pan: number = 0): boolean {
        if (this.paused || this.appSuspended) {
            return false;
        }
        const key = "disc:" + discoveryId;
        const prevAt = this.foleyCooldowns[key] ?? -99;
        if (this.clockSec - prevAt < 0.8) {
            return false;
        }
        this.foleyCooldowns[key] = this.clockSec;
        this.triggerVoiceDuck(1.4, 0.74);
        return this.playFireAndForget("sfx", path, volume, pan, true);
    }

    /**
     * 播放无配音台词的角色专属声纹气口（Voice Cue）：
     * - 7 类角色各自拥有独立多变体人声气口/情绪微音，彻底摒弃复用菜单 UI 按钮音；
     * - 走 voice 音轨服从玩家人声音量，带轻度 BGM 闪避与 2D 声像定位，且不污染局内事件 playLog。
     */
    playDialogueCue(speaker: string, worldX?: number, urgent: boolean = false): boolean {
        if (this.paused || this.appSuspended) {
            return false;
        }
        const spKey = speaker !== "" ? speaker : "narrator";
        const cueKey = "dlg:" + spKey;
        const prevAt = this.foleyCooldowns[cueKey] ?? -99;
        if ((this.clockSec - prevAt) * 1000 < 140) {
            return false;
        }
        this.foleyCooldowns[cueKey] = this.clockSec;

        let poolName = spKey;
        if (spKey === "xiaoman" && urgent) {
            poolName = "xiaoman_urgent";
        }
        const pool = SPEAKER_VOICE_CUES[poolName] ?? SPEAKER_VOICE_CUES.narrator;
        const picked = this.pickVariant("vc:" + poolName, pool);
        // 兜底兼容：若某环境资源尚未打包则退回柔和宣纸提示音
        const path = resolveExisting(picked, "assets/audio/ui/menu_hover.ogg");

        let vol = 0.62;
        if (spKey === "zhoushu") {
            vol = urgent ? 0.70 : 0.58;
        } else if (spKey === "xiaoman") {
            vol = urgent ? 0.74 : 0.64;
        } else if (spKey === "raider") {
            vol = 0.72;
        } else if (spKey === "scavenger") {
            vol = 0.68;
        } else if (spKey === "guard" || spKey === "father") {
            vol = 0.64;
        } else if (spKey === "mother") {
            vol = urgent ? 0.72 : 0.62;
        } else {
            vol = 0.48;
        }

        const pan = worldX !== undefined && worldX >= 0 ? this.panForWorldX(worldX) * 0.65 : 0;
        this.triggerVoiceDuck(0.55, 0.82);
        this.dialogueCueCount += 1;
        this.lastDialogueCueSpeaker = speaker;
        return this.playFireAndForget("voice", path, vol, pan, true);
    }

    getDialogueCueStats(): { count: number; lastSpeaker: string } {
        return { count: this.dialogueCueCount, lastSpeaker: this.lastDialogueCueSpeaker };
    }

    private playFireAndForget(
        track: AudioTrack,
        path: string,
        volume: number,
        pan: number,
        isProtected: boolean,
    ): boolean {
        if (path === "" || !Content.exist(path)) {
            return false;
        }
        // 为 BGM / 动态层 / 环境循环 / UI 总线稳定预留 SoLoud 32 声道余量（最多保留 12 个瞬态单次源）
        this.pruneStoppedSources(11);
        const cueVol = clamp01(volume);
        const bus = this.buses[track];
        const src = safeCreateSource(path, false, bus);
        if (src !== undefined) {
            src.volume = bus !== undefined ? cueVol : cueVol * this.effectiveTrackGain(track);
            src.looping = false;
            if (Math.abs(pan) > 0.01) {
                src.pan = clampPan(pan);
            }
            if (isProtected) {
                try {
                    src.setProtected(true);
                } catch {
                    // 忽略
                }
            }
            if (this.hostNode !== undefined) {
                src.addTo(this.hostNode);
            }
            if (src.play()) {
                this.activeSources.push(src);
                return true;
            }
            src.removeFromParent(true);
            return false;
        }
        const h = safeAudioPlay(path, false);
        if (h > 0) {
            this.activeHandlers.push(h);
            return true;
        }
        return false;
    }

    /**
     * 扩展场景环境循环（独立于 activeLoops，切房/回标题由 stopRoomTransient 自动清净）
     */
    setSceneAmbience(slotId: string, track: AudioTrack, path: string, volume: number): void {
        const prev = this.sceneAmbSlots[slotId];
        const clampedVol = clamp01(volume);
        const bus = this.buses[track];
        const trackGain = this.effectiveTrackGain(track);
        const targetVol = bus !== undefined ? clampedVol : clampedVol * trackGain;
        if (prev !== undefined && prev.path === path && prev.track === track) {
            prev.volume = clampedVol;
            const alive = (prev.source !== undefined && prev.source.playing) || prev.handler !== undefined;
            if (alive) {
                if (prev.source !== undefined && Math.abs(prev.lastAppliedVol - targetVol) >= VOL_EPS) {
                    prev.source.volume = targetVol;
                    prev.lastAppliedVol = targetVol;
                }
                return;
            }
            if (this.appSuspended || this.clockSec - prev.lastRetryAt < LOOP_RETRY_DELAY_SEC) {
                return;
            }
            prev.lastRetryAt = this.clockSec;
            this.resyncSingleLoop(prev);
            return;
        }
        if (prev !== undefined) {
            this.stopSceneAmbience(slotId, 0.25);
        }
        let source: AudioSource.Type | undefined;
        let handler: number | undefined;
        let lastAppliedVol = -1;
        if (!this.appSuspended && path !== "" && Content.exist(path)) {
            const created = safeCreateSource(path, false, bus);
            if (created !== undefined) {
                created.looping = true;
                created.volume = targetVol;
                if (this.hostNode !== undefined) {
                    created.addTo(this.hostNode);
                }
                if (created.play()) {
                    source = created;
                    lastAppliedVol = targetVol;
                } else {
                    created.removeFromParent(true);
                }
            } else {
                const h = safeAudioPlay(path, true);
                if (h > 0) {
                    handler = h;
                }
            }
        }
        this.sceneAmbSlots[slotId] = {
            track,
            path,
            volume: clampedVol,
            lastAppliedVol,
            source,
            handler,
            lastRetryAt: this.clockSec,
        };
    }

    stopSceneAmbience(slotId: string, fadeTime: number = 0.2): void {
        const entry = this.sceneAmbSlots[slotId];
        if (entry === undefined) {
            return;
        }
        if (entry.source !== undefined) {
            if (fadeTime > 0.01) {
                this.retireSource(entry.source, fadeTime);
            } else {
                entry.source.stop(0);
                entry.source.removeFromParent(true);
            }
        }
        if (entry.handler !== undefined && typeof Audio !== "undefined" && typeof Audio.stop === "function") {
            Audio.stop(entry.handler);
        }
        delete this.sceneAmbSlots[slotId];
    }

    /** 标题/选章菜单专属夜海环境底噪（独立于房间 activeLoops，带脏检查防每帧重写） */
    setMenuAmbience(path: string, volume: number): void {
        const clampedVol = clamp01(volume);
        const bus = this.buses.ambience;
        const trackGain = this.effectiveTrackGain("ambience");
        const targetVol = bus !== undefined ? clampedVol : clampedVol * trackGain;
        if (this.menuAmbSlot !== undefined && this.menuAmbSlot.path === path) {
            this.menuAmbSlot.volume = clampedVol;
            const alive = (this.menuAmbSlot.source !== undefined && this.menuAmbSlot.source.playing)
                || this.menuAmbSlot.handler !== undefined;
            if (alive) {
                if (this.menuAmbSlot.source !== undefined && Math.abs(this.menuAmbSlot.lastAppliedVol - targetVol) >= VOL_EPS) {
                    this.menuAmbSlot.source.volume = targetVol;
                    this.menuAmbSlot.lastAppliedVol = targetVol;
                }
                return;
            }
            if (this.appSuspended || this.clockSec - this.menuAmbSlot.lastRetryAt < LOOP_RETRY_DELAY_SEC) {
                return;
            }
            this.menuAmbSlot.lastRetryAt = this.clockSec;
            this.resyncSingleLoop(this.menuAmbSlot);
            return;
        }
        this.stopMenuAmbience(0.2);
        let source: AudioSource.Type | undefined;
        let handler: number | undefined;
        let lastAppliedVol = -1;
        if (!this.appSuspended && path !== "" && Content.exist(path)) {
            const created = safeCreateSource(path, false, bus);
            if (created !== undefined) {
                created.looping = true;
                created.volume = targetVol;
                if (this.hostNode !== undefined) {
                    created.addTo(this.hostNode);
                }
                if (created.play()) {
                    source = created;
                    lastAppliedVol = targetVol;
                } else {
                    created.removeFromParent(true);
                }
            } else {
                const h = safeAudioPlay(path, true);
                if (h > 0) {
                    handler = h;
                }
            }
        }
        this.menuAmbSlot = {
            track: "ambience",
            path,
            volume: clampedVol,
            lastAppliedVol,
            source,
            handler,
            lastRetryAt: this.clockSec,
        };
    }

    stopMenuAmbience(fadeTime: number = 0.25): void {
        const entry = this.menuAmbSlot;
        if (entry === undefined) {
            return;
        }
        if (entry.source !== undefined) {
            if (fadeTime > 0.01) {
                this.retireSource(entry.source, fadeTime);
            } else {
                entry.source.stop(0);
                entry.source.removeFromParent(true);
            }
        }
        if (entry.handler !== undefined && typeof Audio !== "undefined" && typeof Audio.stop === "function") {
            Audio.stop(entry.handler);
        }
        this.menuAmbSlot = undefined;
    }

    /**
     * 按去重键播放一次性音效/配音：
     * - 同一房间会话内命中相同 dedupeKey 时直接跳过，返回 false；
     * - 文件尚未放入 assets/audio/ 时静默记录逻辑日志（playedBackend = false）而不抛错；
     * - 支持可选 opts.pan 立体声像定位；voice 轨自动触发 BGM 闪避与声源保护。
     */
    playOnce(
        dedupeKey: string,
        track: AudioTrack,
        path: string,
        volume: number = 1,
        cueId: string = "",
        tick: number = 0,
        seq: number = -1,
        opts?: AudioPlayOpts,
    ): boolean {
        if (dedupeKey !== "" && this.dedupeSet[dedupeKey] === true) {
            return false;
        }
        if (dedupeKey !== "") {
            this.dedupeSet[dedupeKey] = true;
        }

        const cueVol = clamp01(volume);
        const trackGain = this.effectiveTrackGain(track);
        const effectiveVol = cueVol * trackGain;
        let playedBackend = false;

        if (track === "voice") {
            this.triggerVoiceDuck(1.8, 0.46);
        }

        if (!this.appSuspended && path !== "" && Content.exist(path)) {
            this.pruneStoppedSources(11);
            const bus = this.buses[track];
            const src = safeCreateSource(path, false, bus);
            if (src !== undefined) {
                src.volume = bus !== undefined ? cueVol : effectiveVol;
                src.looping = false;
                if (opts?.pan !== undefined && Math.abs(opts.pan) > 0.01) {
                    src.pan = clampPan(opts.pan);
                }
                if (track === "voice" || opts?.protected === true) {
                    try {
                        src.setProtected(true);
                    } catch {
                        // 忽略
                    }
                }
                if (this.hostNode !== undefined) {
                    src.addTo(this.hostNode);
                }
                playedBackend = src.play();
                if (playedBackend) {
                    this.activeSources.push(src);
                } else {
                    src.removeFromParent(true);
                }
            } else {
                const handler = safeAudioPlay(path, false);
                if (handler > 0) {
                    this.activeHandlers.push(handler);
                    playedBackend = true;
                }
            }
        }

        this.recordLog({
            tick,
            seq,
            track,
            cueId: cueId !== "" ? cueId : (dedupeKey !== "" ? dedupeKey : path),
            dedupeKey,
            path,
            volume: clamp01(volume),
            looped: false,
            playedBackend,
        });
        return true;
    }

    /** 启动或更新分轨循环环境音（如风声、外壕水声、室内底噪）；同 loopId+同路径幂等不重头播放 */
    playLoop(
        loopId: string,
        track: AudioTrack,
        path: string,
        volume: number = 1,
        tick: number = 0,
    ): boolean {
        const prev = this.activeLoops[loopId];
        const clampedVol = clamp01(volume);
        const bus = this.buses[track];
        const trackGain = this.effectiveTrackGain(track);
        const targetVol = bus !== undefined ? clampedVol : clampedVol * trackGain;
        if (prev !== undefined && prev.path === path && prev.track === track) {
            prev.volume = clampedVol;
            const alive = (prev.source !== undefined && prev.source.playing) || prev.handler !== undefined;
            if (alive) {
                if (prev.source !== undefined && Math.abs(prev.lastAppliedVol - targetVol) >= VOL_EPS) {
                    prev.source.volume = targetVol;
                    prev.lastAppliedVol = targetVol;
                }
                return false;
            }
            if (this.appSuspended || this.clockSec - prev.lastRetryAt < LOOP_RETRY_DELAY_SEC) {
                return false;
            }
            prev.lastRetryAt = this.clockSec;
            this.resyncSingleLoop(prev);
            return false;
        }
        if (prev !== undefined) {
            this.stopLoop(loopId, 0.05);
        }

        let source: AudioSource.Type | undefined;
        let handler: number | undefined;
        let playedBackend = false;
        let lastAppliedVol = -1;
        if (!this.appSuspended && path !== "" && Content.exist(path)) {
            const created = safeCreateSource(path, false, bus);
            if (created !== undefined) {
                created.looping = true;
                created.volume = targetVol;
                if (this.hostNode !== undefined) {
                    created.addTo(this.hostNode);
                }
                playedBackend = created.play();
                if (playedBackend) {
                    source = created;
                    lastAppliedVol = targetVol;
                } else {
                    created.removeFromParent(true);
                }
            }
            if (!playedBackend) {
                const h = safeAudioPlay(path, true);
                if (h > 0) {
                    handler = h;
                    playedBackend = true;
                }
            }
        }

        this.activeLoops[loopId] = {
            track,
            path,
            volume: clampedVol,
            lastAppliedVol,
            source,
            handler,
            lastRetryAt: this.clockSec,
        };
        this.recordLog({
            tick,
            seq: -1,
            track,
            cueId: "loop:" + loopId,
            dedupeKey: "loop:" + loopId,
            path,
            volume: clampedVol,
            looped: true,
            playedBackend,
        });
        return true;
    }

    stopLoop(loopId: string, fadeTime: number = 0): void {
        const entry = this.activeLoops[loopId];
        if (entry === undefined) {
            return;
        }
        if (entry.source !== undefined) {
            if (fadeTime > 0.01) {
                this.retireSource(entry.source, fadeTime);
            } else {
                entry.source.stop(0);
                entry.source.removeFromParent(true);
            }
        }
        if (entry.handler !== undefined && typeof Audio !== "undefined" && typeof Audio.stop === "function") {
            Audio.stop(entry.handler);
        }
        delete this.activeLoops[loopId];
    }

    /**
     * 局内暂歇菜单状态切换：
     * - 绝不调用全局 setPauseAllCurrent(true) 冻死音乐与 pause_open.ogg；
     * - 保持 BGM 不断流并平滑压暗 + 施加 1350 Hz 温暖低通滤波；
     * - 环境底噪轻柔淡暗至 0.28x，世界瞬时战斗/语音静音，独立 uiBus 全速清晰响应。
     */
    setPaused(paused: boolean): void {
        if (this.paused === paused) {
            return;
        }
        this.paused = paused;
        this.refreshBgmFilter();
        this.refreshEnvFilter();
        this.syncAllBusGains();
    }

    /**
     * 应用切后台 / 窗口失焦系统级软挂起（防爆音版）：
     * - 桌面失焦（immediate=false）：先把 7 条总线在 SUSPEND_FADE_OUT_SEC 内淡到 0，
     *   再等待 SUSPEND_SILENCE_HOLD_SEC 让音频线程刷空零帧后才真正 freeze SoLoud 声部；
     * - 移动端切后台 / Web 隐藏页（immediate=true）：主循环会被 OS 立即冻结，先同步置零总线再立刻 freeze；
     * - 恢复：先落定暂停 duck 目标并确保总线为 0，再 unfreeze，补起挂起期间延后的音轨，再 200ms 淡入；
     * - 幂等：重复调用不改变状态；任何异常路径都不会把引擎留在「已挂起」状态。
     */
    setAppSuspended(suspended: boolean, immediate: boolean = false): void {
        if (this.appSuspended === suspended) {
            // 已处于挂起淡出中途时若收到 OS 级 immediate 后台冻结，立刻收口静音并 freeze
            if (suspended && immediate && (this.suspendGain > 0.0001 || this.suspendPausePending)) {
                this.suspendGain = 0;
                this.suspendTarget = 0;
                this.suspendPausePending = false;
                this.suspendHoldTimer = 0;
                this.syncAllBusGains();
                this.setSoLoudPaused(true);
                this.diagEvent("suspend-immediate");
                this.flushDiag();
            }
            return;
        }
        this.appSuspended = suspended;
        this.suspendTarget = suspended ? 0 : 1;
        if (suspended) {
            if (immediate) {
                this.suspendGain = 0;
                this.suspendPausePending = false;
                this.suspendHoldTimer = 0;
                this.syncAllBusGains();
                this.setSoLoudPaused(true);
                this.diagEvent("suspend-immediate");
                this.flushDiag();
                return;
            }
            // 先走淡出；淡到 0 并刷出一块零帧后再 freeze（见 update -> advanceSuspendFade）
            this.suspendPausePending = true;
            this.suspendHoldTimer = 0;
            this.diagEvent("suspend");
            // 切后台后主循环可能停摆：挂起事件必须立刻落盘，供下一次复现定位
            this.flushDiag();
            return;
        }
        this.suspendPausePending = false;
        this.suspendHoldTimer = 0;
        // 1) 先落定暂停态目标音量并同步总线（此刻 suspendGain≈0，总线全静音）
        this.bgmPauseGain = this.paused ? 0.42 : 1.0;
        this.syncAllBusGains();
        // 2) 解冻声部：此时总线为 0，解冻不会产生任何台阶
        this.setSoLoudPaused(false);
        // 3) 补起挂起期间被延迟启动的 BGM / 循环 / 环境轨（同样在 suspendGain≈0 下起播再淡入）
        this.resyncAfterResume();
        this.diagEvent("resume");
    }

    /** 是否正处于失焦软淡出/静音等待期间（期间桌面端不应切入 App.idled，否则主循环阻塞卡死淡出） */
    isSuspendFadingOut(): boolean {
        return this.appSuspended && (this.suspendGain > 0.0001 || this.suspendPausePending);
    }

    private resyncAfterResume(): void {
        this.resyncLoopMap(this.activeLoops);
        this.resyncLoopMap(this.sceneAmbSlots);
        if (this.menuAmbSlot !== undefined) {
            this.resyncSingleLoop(this.menuAmbSlot);
        }
        if (this.bgmCurrent !== undefined) {
            const slot = this.bgmCurrent;
            const stillPlaying = slot.source !== undefined && slot.source.playing;
            const shouldStart = slot.looping || !slot.startedOnce;
            if (!stillPlaying && slot.handler === undefined && shouldStart && slot.path !== "" && Content.exist(slot.path)) {
                if (!this.startBgmSlotSource(slot)) {
                    slot.retryAt = this.clockSec + BGM_RETRY_DELAY_SEC;
                }
            } else {
                this.applyBgmSlotGain(slot);
            }
        }
        if (this.bgmLayer !== undefined && this.bgmLayer.targetMix > 0.01) {
            const layer = this.bgmLayer;
            const stillPlaying = layer.source !== undefined && layer.source.playing;
            if (!stillPlaying && layer.handler === undefined && layer.path !== "" && Content.exist(layer.path)) {
                this.startBgmLayerSource(layer);
            } else {
                this.applyBgmLayerGain(layer);
            }
        }
    }

    /** 当前挂起淡出增益（0..1，验收钩子用） */
    getSuspendGain(): number {
        return this.suspendGain;
    }

    private setSoLoudPaused(paused: boolean): void {
        if (typeof Audio === "undefined" || typeof Audio.setPauseAllCurrent !== "function") {
            return;
        }
        try {
            Audio.setPauseAllCurrent(paused);
        } catch {
            // 无声设备模式下静默忽略
        }
    }

    /**
     * 推进挂起淡出/淡入；即使处于挂起态也必须每帧推进，否则总线永远淡不出去/回不来。
     * @returns 是否应继续执行其余音频状态机（完全挂起时返回 false）
     */
    private advanceSuspendFade(safeDt: number): boolean {
        if (this.suspendGain !== this.suspendTarget) {
            const fadingOut = this.suspendTarget < this.suspendGain;
            const dur = fadingOut ? SUSPEND_FADE_OUT_SEC : SUSPEND_FADE_IN_SEC;
            const step = safeDt / Math.max(0.02, dur);
            this.suspendGain = clamp01(this.suspendGain + (fadingOut ? -step : step));
            if (fadingOut && this.suspendGain <= 0.0001) {
                this.suspendGain = 0;
                if (this.suspendPausePending && this.suspendHoldTimer <= 0) {
                    // 先让本帧 syncAllBusGains() 写入 0.0，再等待至少 1-2 个音频块渲染后再 freeze
                    this.suspendHoldTimer = SUSPEND_SILENCE_HOLD_SEC;
                }
            } else if (!fadingOut && this.suspendGain >= 0.9999) {
                this.suspendGain = 1;
            }
            this.syncAllBusGains();
        } else if (this.appSuspended && this.suspendPausePending && this.suspendGain <= 0.0001) {
            this.suspendHoldTimer -= safeDt;
            if (this.suspendHoldTimer <= 0) {
                this.suspendHoldTimer = 0;
                this.suspendPausePending = false;
                this.setSoLoudPaused(true);
            }
        }
        return !(this.appSuspended && this.suspendGain <= 0.0001 && !this.suspendPausePending);
    }

    /**
     * 切房或重试时停止本房所有瞬时音、房间循环与扩展场景环境，清空本房去重表：
     * - 保留 BGM 状态机跨房无缝续播；
     * - 严格保留独立 uiSources（切房/进游戏/回标题的按钮确认音完整自然播完，绝不腰斩）。
     */
    stopRoomTransient(): void {
        let i = 0;
        for (i = 0; i < this.activeSources.length; i++) {
            const src = this.activeSources[i];
            if (src.playing) {
                this.retireSource(src, 0.04);
            } else {
                src.removeFromParent(true);
            }
        }
        this.activeSources = [];

        if (typeof Audio !== "undefined" && typeof Audio.stop === "function") {
            for (i = 0; i < this.activeHandlers.length; i++) {
                Audio.stop(this.activeHandlers[i]);
            }
        }
        this.activeHandlers = [];

        const loopIds: string[] = [];
        for (const id in this.activeLoops) {
            loopIds.push(id);
        }
        for (i = 0; i < loopIds.length; i++) {
            this.stopLoop(loopIds[i], 0.06);
        }

        const ambIds: string[] = [];
        for (const id in this.sceneAmbSlots) {
            ambIds.push(id);
        }
        for (i = 0; i < ambIds.length; i++) {
            this.stopSceneAmbience(ambIds[i], 0.06);
        }

        this.dedupeSet = {};
        if (this.paused) {
            this.setPaused(false);
        }
        this.setWorldPlaySpeed(1);
        this.setSpaceMuffled(false);
        this.bgmManualDuck = 1.0;
        this.bgmVoiceDuckHold = 0;
        this.bgmVoiceDuckFloor = 0.48;
    }

    /**
     * 按 seq 顺序消费 PlayAdapter.sample 唯一 drainEvents() 产出的事件队列：
     * - 一帧补跑跨过多次事件（如两次 knock）时各自带独立 (roomSessionId, tick, seq) 键各响一次；
     * - 0 步帧与暂停重绘传入空 rawEvents，绝不重播。
     */
    ingestEvents(ev: FrameEvents, p: Play): void {
        if (this.paused || this.appSuspended || ev.rawEvents.length === 0) {
            return;
        }
        let i = 0;
        for (i = 0; i < ev.rawEvents.length; i++) {
            this.dispatchSingleEvent(ev.rawEvents[i], ev.roomSessionId, ev.checkpoint, p);
        }
    }

    private panFromData(e: PlayEvent, fallbackX?: number): number {
        const x = typeof e.data.x === "number"
            ? e.data.x
            : (typeof e.data.enemyX === "number"
                ? e.data.enemyX
                : (typeof e.data.impactX === "number" ? e.data.impactX : fallbackX));
        return x !== undefined && x >= 0 ? this.panForWorldX(x) : 0;
    }

    private dispatchSingleEvent(
        e: PlayEvent,
        roomSessionId: number,
        checkpoint: number,
        p: Play,
    ): void {
        const key = "r" + roomSessionId + ":cp" + checkpoint + ":t" + e.tick + ":s" + e.seq + ":" + e.name;
        const name = e.name as string;

        if (name === "knock") {
            const roomTag = typeof e.data.room === "string" ? e.data.room : p.room.key;
            const countNum = typeof e.data.count === "number" ? e.data.count : 1;
            const vol = countNum >= 2 ? 0.94 : 0.86;
            this.playOnce(
                key,
                "sfx",
                "assets/audio/sfx/knock.ogg",
                vol,
                "knock:" + roomTag + ":" + countNum,
                e.tick,
                e.seq,
                { pan: this.panFromData(e, p.player.x) },
            );
            return;
        }
        if (name === "shotResolved") {
            const hit = e.data.hit === true;
            const weapon = p.equippedWeapon;
            let shotPath = "assets/audio/combat/shot.ogg";
            if (weapon === "guide_lantern_gun") {
                shotPath = resolveExisting("assets/audio/combat/shot_lantern_gun.ogg", shotPath);
            } else if (weapon === "echo_gun") {
                shotPath = resolveExisting("assets/audio/combat/shot_echo_gun.ogg", shotPath);
            } else if (isArtifactWeaponId(weapon)) {
                shotPath = resolveExisting("assets/audio/combat/shot_time_shuttler.ogg", shotPath);
            }
            this.playOnce(
                key,
                "sfx",
                shotPath,
                0.86,
                hit ? "shot:hit" : "shot:fire",
                e.tick,
                e.seq,
                { pan: this.panForWorldX(p.player.x) * 0.4 },
            );
            if (hit) {
                const enemyPan = this.panFromData(e);
                if (e.data.shield === true) {
                    const shieldPath = resolveExisting("assets/audio/combat/cover_block_shield.ogg", "assets/audio/combat/cover_block.ogg");
                    this.playOnce(key + ":shield", "sfx", shieldPath, 0.84, "cover:shield", e.tick, e.seq, { pan: enemyPan });
                } else {
                    const downPath = "assets/audio/combat/enemy_down.ogg";
                    if (Content.exist(downPath)) {
                        this.playOnce(key + ":down", "sfx", downPath, 0.78, "combat:enemy_down", e.tick, e.seq, { pan: enemyPan });
                    }
                    // 叠加敌兵倒地痛哼与甲械坠地拟音（走 NPC 通道不污染既定 playLog 断言）
                    const downVocal = this.pickVariant("npc:raider_down", [
                        "assets/audio/npc/raider_down_1.ogg",
                        "assets/audio/npc/raider_down_2.ogg",
                    ]);
                    if (Content.exist(downVocal)) {
                        this.playNpcCue("npc:raider_down", downVocal, 0.62, enemyPan, 120, "sfx");
                    }
                }
            }
            return;
        }
        if (name === "trialShot") {
            this.playOnce(key, "sfx", "assets/audio/combat/shot.ogg", 0.85, "trial:shot", e.tick, e.seq);
            return;
        }
        if (name === "coverBlocked") {
            const ent = typeof e.data.entity === "string" ? e.data.entity : "";
            let blockPath = "assets/audio/combat/cover_block.ogg";
            if (ent.indexOf("盾") >= 0) {
                blockPath = resolveExisting("assets/audio/combat/cover_block_shield.ogg", blockPath);
            } else if (ent.indexOf("木") >= 0 || ent.indexOf("柜") >= 0 || ent.indexOf("帘") >= 0 || ent.indexOf("板") >= 0) {
                blockPath = resolveExisting("assets/audio/combat/cover_block_wood.ogg", blockPath);
            } else if (ent !== "") {
                blockPath = resolveExisting("assets/audio/combat/cover_block_stone.ogg", blockPath);
            }
            const pan = this.panFromData(e);
            this.playOnce(key, "sfx", blockPath, 0.85, "cover:blocked", e.tick, e.seq, { pan });
            if (typeof e.data.enemyX === "number" && Content.exist("assets/audio/combat/shot_enemy.ogg")) {
                this.playOnce(key + ":eshot", "sfx", "assets/audio/combat/shot_enemy.ogg", 0.56, "combat:shot_enemy", e.tick, e.seq, { pan });
                // 敌铳子弹擦过掩体呼啸感
                const whiz = this.pickVariant("combat:whiz", [
                    "assets/audio/combat/bullet_whiz_1.ogg",
                    "assets/audio/combat/bullet_whiz_2.ogg",
                ]);
                if (Content.exist(whiz)) {
                    this.playFoley("combat:whiz", whiz, 0.44, pan * 0.5, 160);
                }
            }
            return;
        }
        if (name === "actorHit") {
            const pan = this.panFromData(e);
            this.playOnce(key, "sfx", "assets/audio/combat/actor_hit.ogg", 0.9, "actor:hit", e.tick, e.seq, { pan: pan * 0.4 });
            if (typeof e.data.enemyX === "number" && Content.exist("assets/audio/combat/shot_enemy.ogg")) {
                this.playOnce(key + ":eshot", "sfx", "assets/audio/combat/shot_enemy.ogg", 0.62, "combat:shot_enemy", e.tick, e.seq, { pan });
            }
            if (!p.childMode && Content.exist("assets/audio/npc/zhoushu_hurt.ogg")) {
                this.playNpcCue("npc:zhoushu_hurt", "assets/audio/npc/zhoushu_hurt.ogg", 0.66, 0, 220, "voice");
            }
            return;
        }
        if (name === "gateFailed") {
            if (Content.exist("assets/audio/combat/campaign_failed.ogg")) {
                this.playOnce(key + ":fail", "sfx", "assets/audio/combat/campaign_failed.ogg", 0.86, "combat:gate_failed", e.tick, e.seq);
            }
            return;
        }
        if (name === "campaignFailed") {
            this.playOnce(key, "sfx", resolveExisting("assets/audio/combat/campaign_failed.ogg", "assets/audio/combat/actor_hit.ogg"), 0.88, "combat:campaign_failed", e.tick, e.seq);
            return;
        }
        if (name === "gateRestart") {
            this.playOnce(key, "sfx", "assets/audio/combat/gate_winch_start.ogg", 0.82, "gate:winch_restart", e.tick, e.seq);
            return;
        }
        if (name === "bottleThrown") {
            this.playOnce(key, "sfx", "assets/audio/foley/bottle_throw.ogg", 0.78, "bottle:thrown", e.tick, e.seq, { pan: this.panForWorldX(p.player.x) });
            return;
        }
        if (name === "bottleLanded") {
            let surface = "brick";
            const landX = typeof e.data.x === "number" ? e.data.x : p.bottleLandX;
            if (typeof e.data.surface === "string") {
                surface = e.data.surface;
            } else if (p.room.key === "village" || p.room.key === "xiaoman_journey") {
                const bx = p.room.basinX !== undefined ? p.room.basinX : (p.ox + VILLAGE_BASIN_OFFSET_X);
                if (Math.abs(landX - bx) <= VILLAGE_BASIN_HIT_RADIUS) {
                    surface = "iron";
                } else if (p.room.softX !== undefined && Math.abs(landX - p.room.softX) <= VILLAGE_SOFT_HIT_RADIUS) {
                    surface = "soft";
                }
            }
            const path = surface === "iron"
                ? "assets/audio/child/bottle_iron.ogg"
                : (surface === "soft" ? "assets/audio/child/bottle_soft.ogg" : "assets/audio/child/bottle_brick.ogg");
            this.playOnce(key, "sfx", path, 0.9, "bottle:" + surface, e.tick, e.seq, { pan: this.panForWorldX(landX) });
            return;
        }
        if (name === "cartDocked") {
            this.playOnce(key, "sfx", "assets/audio/child/cart_dock.ogg", 0.88, "cart:docked", e.tick, e.seq, { pan: this.panFromData(e, p.cartAxle) });
            return;
        }
        if (name === "fearChanged") {
            const fear = typeof e.data.fear === "number" ? e.data.fear : 0;
            if (fear >= 3) {
                this.playOnce(key, "sfx", "assets/audio/foley/fear_freeze.ogg", 0.84, "escort:fear_freeze", e.tick, e.seq);
            } else if (e.data.exposed === true) {
                this.playOnce(key, "sfx", "assets/audio/foley/fear_gasp.ogg", 0.78, "escort:fear_gasp", e.tick, e.seq);
            }
            return;
        }
        if (name === "pickup") {
            const kind = typeof e.data.kind === "string" ? e.data.kind : "gear";
            let pickPath = "assets/audio/interact/pickup_gear.ogg";
            if (kind === "bell") {
                pickPath = "assets/audio/interact/pickup_bell.ogg";
            } else if (kind === "wood" || kind === "scrap" || kind === "wedge") {
                pickPath = "assets/audio/interact/pickup_wood.ogg";
            }
            this.playOnce(key, "sfx", pickPath, 0.80, "interact:pickup:" + kind, e.tick, e.seq, { pan: this.panFromData(e) });
            return;
        }
        if (name === "pickupRejected") {
            this.playOnce(key, "sfx", "assets/audio/interact/pickup_rejected.ogg", 0.68, "interact:pickup_rejected", e.tick, e.seq);
            return;
        }
        if (name === "craftStart") {
            this.playOnce(key, "sfx", "assets/audio/interact/wedge_craft_loop.ogg", 0.72, "craft:start", e.tick, e.seq);
            return;
        }
        if (name === "craftDone" || name === "benchCraft") {
            const recipeTag = typeof e.data.recipeId === "string"
                ? (":" + e.data.recipeId)
                : (typeof e.data.weapon === "string" ? (":" + e.data.weapon) : "");
            this.playOnce(key, "sfx", "assets/audio/combat/craft_done.ogg", 0.88, "craft:done" + recipeTag, e.tick, e.seq);
            return;
        }
        if (name === "benchOpen") {
            this.playOnce(key, "sfx", "assets/audio/interact/bench_open.ogg", 0.76, "bench:open", e.tick, e.seq);
            return;
        }
        if (name === "benchClose") {
            this.playOnce(key, "sfx", "assets/audio/interact/bench_close.ogg", 0.70, "bench:close", e.tick, e.seq);
            return;
        }
        if (name === "benchEquip") {
            this.playOnce(key, "sfx", "assets/audio/interact/bench_equip.ogg", 0.80, "bench:equip", e.tick, e.seq);
            return;
        }
        if (name === "benchRejected") {
            const recipeTag = typeof e.data.recipeId === "string" ? (":" + e.data.recipeId) : "";
            this.playOnce(key, "sfx", "assets/audio/combat/craft_insufficient.ogg", 0.76, "craft:insufficient" + recipeTag, e.tick, e.seq);
            return;
        }
        if (name === "propBroken") {
            const phase = typeof e.data.phase === "string" ? e.data.phase : "broken";
            const propPath = phase === "crack" ? "assets/audio/combat/prop_crack.ogg" : "assets/audio/combat/prop_break.ogg";
            this.playOnce(key, "sfx", propPath, 0.84, "combat:prop_" + phase, e.tick, e.seq, { pan: this.panFromData(e) });
            return;
        }
        if (name === "interactUsed") {
            const kind = typeof e.data.kind === "string" ? e.data.kind : "";
            let path = "";
            if (kind === "wedge") path = "assets/audio/interact/wedge_place.ogg";
            else if (kind === "ammo") path = "assets/audio/interact/ammo_quickload.ogg";
            else if (kind === "shield") path = "assets/audio/interact/shield_deploy.ogg";
            else if (kind === "pass") path = "assets/audio/interact/pass_signal.ogg";
            else if (kind === "open_board") path = "assets/audio/interact/window_board_drop.ogg";
            else if (kind === "lower_curtain") path = "assets/audio/interact/curtain_lower.ogg";
            else if (kind === "raise_latch") path = "assets/audio/interact/latch_raise.ogg";
            else if (kind === "bridge" || kind === "drop_bridge") path = resolveExisting("assets/audio/interact/window_board_drop.ogg", "assets/audio/interact/latch_raise.ogg");
            if (path !== "") {
                this.playOnce(key, "sfx", path, 0.86, "interact:" + kind, e.tick, e.seq, { pan: this.panFromData(e) });
            }
            return;
        }
        if (name === "roomChange") {
            this.playOnce(key, "sfx", "assets/audio/ui/chapter_banner.ogg", 0.62, "ui:room_change", e.tick, e.seq);
            return;
        }
        if (name === "objectiveDone" || name === "segmentDone") {
            this.playOnce(key, "sfx", "assets/audio/ui/segment_clear.ogg", 0.74, "ui:" + name, e.tick, e.seq);
            return;
        }
        if (name === "handHeld") {
            this.playOnce(key, "sfx", "assets/audio/gate/reunion_hold.ogg", 0.9, "gate:hand_held", e.tick, e.seq);
            return;
        }
        if (name === "handRelease") {
            this.playOnce(key, "sfx", "assets/audio/gate/reunion_release.ogg", 0.7, "gate:hand_release", e.tick, e.seq);
            return;
        }
        if (name === "carryStart") {
            this.playOnce(key, "sfx", "assets/audio/combat/carry_start.ogg", 0.82, "combat:carry_start", e.tick, e.seq);
            return;
        }
        if (name === "reloadOpen") {
            this.playOnce(key, "sfx", "assets/audio/combat/reload_open.ogg", 0.8, "reload:open", e.tick, e.seq);
            return;
        }
        if (name === "reloadNode") {
            const nodeTag = typeof e.data.node === "number" ? ("" + e.data.node) : "0";
            const plen = typeof e.data.pathLength === "number" ? Math.max(1, Math.min(6, Math.floor(e.data.pathLength))) : 1;
            const nodePath = resolveExisting("assets/audio/combat/reload_node_" + plen + ".ogg", "assets/audio/combat/reload_node.ogg");
            this.playOnce(key, "sfx", nodePath, 0.78, "reload:node:" + nodeTag, e.tick, e.seq);
            return;
        }
        if (name === "reloadInvalid") {
            this.playOnce(key, "sfx", "assets/audio/combat/reload_invalid.ogg", 0.72, "reload:invalid", e.tick, e.seq);
            return;
        }
        if (name === "reloadSolved") {
            const eff = typeof e.data.effect === "string" ? e.data.effect : "push";
            this.playOnce(key, "sfx", "assets/audio/combat/reload_solved.ogg", 0.9, "reload:solved:" + eff, e.tick, e.seq);
            return;
        }
        if (name === "reloadTimeout") {
            this.playOnce(key, "sfx", "assets/audio/combat/reload_timeout.ogg", 0.78, "reload:timeout", e.tick, e.seq);
            return;
        }
        if (name === "reloadApplied") {
            const eff = typeof e.data.effect === "string" ? e.data.effect : "push";
            const fxPath = eff === "echo"
                ? "assets/audio/combat/reload_fx_echo.ogg"
                : (eff === "light" ? "assets/audio/combat/reload_fx_light.ogg" : "assets/audio/combat/reload_fx_push.ogg");
            this.playOnce(key, "sfx", fxPath, 0.84, "reload:applied:" + eff, e.tick, e.seq, { pan: this.panFromData(e) });
            return;
        }
        if (name === "artifactFound") {
            this.playOnce(key, "sfx", "assets/audio/museum/artifact_pickup.ogg", 0.88, "museum:artifact_found", e.tick, e.seq);
            return;
        }
        if (name === "museumStep") {
            const step = typeof e.data.step === "string" ? e.data.step : "";
            const cnt = typeof e.data.count === "number" ? e.data.count : 1;
            if (step === "cabinet") {
                this.playOnce(key, "sfx", "assets/audio/museum/weapon_holster.ogg", 0.78, "museum:step:cabinet", e.tick, e.seq);
            } else if (step === "hall") {
                this.playOnce(key, "sfx", "assets/audio/museum/child_steps_echo.ogg", 0.76, "museum:step:hall", e.tick, e.seq);
            } else if (step === "lamp") {
                this.playOnce(key, "sfx", "assets/audio/museum/lamp_turn.ogg", 0.82, "museum:step:lamp", e.tick, e.seq);
            } else if (step === "knock") {
                const knockPath = cnt >= 2
                    ? "assets/audio/museum/knock_cabinet_second.ogg"
                    : "assets/audio/museum/knock_hall_first.ogg";
                this.playOnce(key, "sfx", knockPath, 0.90, "museum:step:knock:" + cnt, e.tick, e.seq);
            }
            return;
        }
        if (name === "museumDone") {
            this.playOnce(key, "voice", "assets/audio/museum/line_dawn.ogg", 0.88, "museum:done", e.tick, e.seq);
            return;
        }
        if (name === "storyBeat") {
            const beat = typeof e.data.beat === "string" ? e.data.beat : "";
            const pan = this.panFromData(e);
            if (beat === "red_cart") {
                this.playOnce(key, "sfx", "assets/audio/child/cart_dock.ogg", 0.84, "story:red_cart", e.tick, e.seq, { pan });
            } else if (beat === "red_cart_memory") {
                this.playOnce(key, "sfx", "assets/audio/child/sewing_memory.ogg", 0.86, "story:red_cart_memory", e.tick, e.seq);
            } else if (beat === "footstep_near") {
                const pNear = resolveExisting("assets/audio/foley/step_scavenger_1.ogg", "assets/audio/museum/hall_footstep.ogg");
                this.playOnce(key, "sfx", pNear, 0.76, "story:footstep_near", e.tick, e.seq, { pan });
            } else if (beat === "footstep_far") {
                const pFar = resolveExisting("assets/audio/foley/step_scavenger_2.ogg", "assets/audio/museum/hall_footstep.ogg");
                this.playOnce(key, "sfx", pFar, 0.36, "story:footstep_far", e.tick, e.seq, { pan });
            } else if (beat === "ditch" || beat === "path_burrow") {
                this.playOnce(key, "sfx", "assets/audio/child/twig_snap.ogg", 0.76, "story:" + beat, e.tick, e.seq, { pan });
            } else if (beat === "path_ditch") {
                this.playOnce(key, "sfx", "assets/audio/child/dog_step.ogg", 0.78, "story:path_ditch", e.tick, e.seq, { pan });
            } else if (beat === "water_lantern") {
                this.playOnce(key, "sfx", "assets/audio/tower/lamp_move.ogg", 0.74, "story:water_lantern", e.tick, e.seq);
            } else if (beat === "tower_door") {
                this.playOnce(key, "sfx", "assets/audio/tower/door_open.ogg", 0.78, "story:tower_door", e.tick, e.seq);
            } else if (beat === "tower_threshold") {
                const pStep = resolveExisting("assets/audio/foley/step_child_stone_1.ogg", "assets/audio/museum/hall_footstep.ogg");
                this.playOnce(key, "sfx", pStep, 0.68, "story:tower_threshold", e.tick, e.seq);
            } else if (beat === "tower_handover") {
                this.playOnce(key, "sfx", "assets/audio/tower/needle_case_place.ogg", 0.86, "story:tower_handover", e.tick, e.seq);
            } else if (beat === "talent_picked") {
                const pTal = resolveExisting("assets/audio/ui/talent_pick.ogg", "assets/audio/combat/reload_solved.ogg");
                this.playOnce(key, "sfx", pTal, 0.82, "story:talent_picked", e.tick, e.seq);
            }
        }
    }

    hasPlayed(dedupeKey: string): boolean {
        return this.dedupeSet[dedupeKey] === true;
    }

    getPlayLog(): readonly AudioLogEntry[] {
        return this.playLog;
    }

    getLastEntry(): AudioLogEntry | undefined {
        if (this.playLog.length === 0) {
            return undefined;
        }
        return this.playLog[this.playLog.length - 1];
    }

    clearPlayLog(): void {
        this.playLog = [];
    }

    getTrackList(): readonly AudioTrack[] {
        return ALL_TRACKS;
    }

    private pruneStoppedSources(maxKeep?: number): void {
        let w = 0;
        let i = 0;
        for (i = 0; i < this.activeSources.length; i++) {
            const src = this.activeSources[i];
            if (src.playing) {
                this.activeSources[w] = src;
                w += 1;
            } else {
                src.removeFromParent(true);
            }
        }
        this.activeSources.length = w;
        if (maxKeep !== undefined && this.activeSources.length > maxKeep) {
            const drop = this.activeSources.length - maxKeep;
            let d = 0;
            for (d = 0; d < drop; d++) {
                const old = this.activeSources[d];
                this.retireSource(old, 0.03);
            }
            let k = 0;
            for (k = 0; k < maxKeep; k++) {
                this.activeSources[k] = this.activeSources[k + drop];
            }
            this.activeSources.length = maxKeep;
        }
    }

    private pruneStoppedUiSources(): void {
        let w = 0;
        let i = 0;
        for (i = 0; i < this.uiSources.length; i++) {
            const src = this.uiSources[i];
            if (src.playing) {
                this.uiSources[w] = src;
                w += 1;
            } else {
                src.removeFromParent(true);
            }
        }
        this.uiSources.length = w;
    }

    private recordLog(entry: AudioLogEntry): void {
        this.playLog.push(entry);
        if (this.playLog.length > MAX_PLAY_LOG) {
            this.playLog.shift();
        }
    }
}
