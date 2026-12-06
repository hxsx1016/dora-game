import { App, Cache, Node, Size, Vec2, View } from "Dora";
import { getActiveTarget } from "Script/watch/target";
import { ROOMS, roomIndexByKey, XIAOMAN_WORLD } from "Script/watch/rooms";
import { Input } from "Script/watch/input";
import { Play } from "Script/watch/play";
import { isCutsceneBlockingPlay } from "Script/watch/fe/ui/play_prompts";
import { STEP, StepClock } from "Script/watch/clock";
import { InputMode, InputModePref, saveControlSettings } from "Script/watch/controls_config";
import {
    SafeInsets,
    StageViewport,
    canQuitApp,
    canToggleFullscreen,
    computeMenuViewport,
    computeStageViewport,
    getReleaseConfig,
    isDesktopNative,
    isMobilePlatform,
    isReleaseMode,
} from "Script/watch/platform";
import { WatchFrontend } from "Script/watch/fe/frontend";
import { createArchive, createRun, createStoryTalents, normalizeLegacyTalent, RunSource, RunState, Talent } from "Script/watch/run";
import { TUTORIAL_ROOM } from "Script/watch/tutorial_stage";
import {
    emptySave, loadSave, saveSave, SaveState, setSaveFile, getSaveFile,
    markProfilePending, flushProfile as flushSaveProfile, clearProfilePending, profilePending,
    SessionSave, SaveSlotId, saveSession, clearSession, hasSessionSave, setSessionFile, getSessionFile,
    listSaveSlots, loadSlot, saveSlot, deleteSlot, nowUnixSeconds,
    probeSaveStorage, clearAllSaves, ensureSaveLayout, findMostRecentSlot,
} from "Script/watch/save";
import { GatePreviewPreset, ScreenKind } from "Script/watch/fe/ui/menus";

let root: Node.Type | undefined;
/** 正式剧情的跨房状态；模式 1 整局一份，切房与重试都复用它。 */
let storyRun: RunState | undefined;
/** 跨局档案：正式通关与神器只写在这里，与每局的 RunState 分开。 */
let profile: SaveState = emptySave();
let profileStatus = "missing";
let profileDetail = "";
let current = 0;
let viewW = 0;
let viewH = 0;
let input: Input | undefined;
let play: Play | undefined;
let fe: WatchFrontend | undefined;
const clock = new StepClock();
let stageVp: StageViewport = computeStageViewport(1280, 720);
/** 竖屏全屏菜单/暂停帧使用的 UI 视口（指针与安全区按全屏画布换算）。 */
let menuVp: StageViewport = computeMenuViewport(stageVp);
let testViewportOverride: { w: number; h: number } | undefined;
let audioUnlocked = false;
let appClock = 0;
let lastBackPressClock = -10;
let runPlaySeconds = 0;
let autosaveTimer = 0;
const AUTOSAVE_INTERVAL_AFTER_WRITE = 2.5;
let autosaveCooldown = 0;
let autosaveRetryAt = 0;
let profileRetryAt = 0;
// 当前房间完成后尝试清理自动档；成功后停止探测，失败时记录下一次允许重试的时间。
let finishedAutosaveRetryAt: number | undefined = 0;
let lastAutosaveSig = "";
let windowFocused = true;
let lastKbmActivitySeq = 0;
let lastAppliedIdle: boolean | undefined;
let pendingWinSizeSaveTimer = -1;
// 程序主动恢复窗口/切全屏期间暂缓 Size 防抖落盘，防止覆盖用户保存的窗口尺寸。
let suppressWinSizeSaveUntil = 0;
// 启动恢复窗口尺寸后检查引擎 C++ 层（SDL_GetDisplayUsableBounds）是否做了桌面适配钳制。
let startupRequestedWinSize: { w: number; h: number } | undefined;
let pendingWindowClampCheck = -1;
let pendingWindowClampToast = "";
let startupNoticeShown = false;
let lastSafeSig = "";
let safeProbeTimer = 0;
/** 存档写权限探针结果：只读时标题/暂停页常驻提示，避免玩家以为已保存。 */
let saveStorageReadonly = false;
/** 运行中至少发生过一次写盘失败（成功后自动清除提示）。 */
let saveFailedOnce = false;
/** 跨局档案损坏时的隔离备份路径（用于启动提示）。 */
let profileBackup = "";
const WINDOW_CLOSE_FORCE_COUNT = 4;

function safeSigOf(s: SafeInsets): string {
    return s.left + "," + s.right + "," + s.top + "," + s.bottom;
}

function trimUnusedCache(): void {
    try {
        Cache.removeUnused();
    } catch {
        // 忽略不支持或无头环境
    }
    fe?.audio.prewarmUiAudio();
}

function refreshViewportIfSafeChanged(): void {
    if (root === undefined || viewW <= 0 || viewH <= 0) {
        return;
    }
    const probe = computeStageViewport(viewW, viewH, input?.settings.aspectMode);
    const sig = safeSigOf(probe.safe);
    if (sig !== lastSafeSig
        || probe.portraitScale !== stageVp.portraitScale
        || probe.isPortrait !== stageVp.isPortrait
        || probe.stageX !== stageVp.stageX
        || probe.stageY !== stageVp.stageY
        || probe.stageW !== stageVp.stageW
        || probe.stageH !== stageVp.stageH) {
        applySize();
    }
}

function randomRunSeed(): number {
    return Math.max(1, Math.floor(Math.abs(App.rand)) % 2147483646);
}

// 窗口钳制与居中已下沉至引擎 C++ 补丁（Application::setupSdlWindow / setWinSize，
// 基于 SDL_GetDisplayUsableBounds + SDL_GetWindowBordersSize 保持宽高比并多屏安全）；
// 脚本层仅在启动恢复后比对实际尺寸，如被引擎大幅缩小则回写设置并在标题页提示。
const WINDOW_CLAMP_CHECK_DELAY = 0.5;

function scheduleWindowClampCheck(reqW: number, reqH: number): void {
    if (!isDesktopNative() || !canToggleFullscreen() || testViewportOverride !== undefined) {
        return;
    }
    startupRequestedWinSize = { w: reqW, h: reqH };
    pendingWindowClampCheck = WINDOW_CLAMP_CHECK_DELAY;
}

function runWindowClampCheck(frameDt: number): void {
    if (pendingWindowClampCheck < 0) {
        return;
    }
    pendingWindowClampCheck -= frameDt;
    if (pendingWindowClampCheck > 0) {
        return;
    }
    pendingWindowClampCheck = -1;
    const req = startupRequestedWinSize;
    startupRequestedWinSize = undefined;
    if (req === undefined) {
        return;
    }
    try {
        if (App.fullScreen) {
            return;
        }
        const ws = App.winSize;
        if (ws.width < 640 || ws.height < 360) {
            return;
        }
        const actualW = Math.round(ws.width);
        const actualH = Math.round(ws.height);
        if (actualW < req.w * 0.85 || actualH < req.h * 0.85) {
            if (input !== undefined) {
                input.settings.winWidth = actualW;
                input.settings.winHeight = actualH;
                saveControlSettings(input.settings);
            }
            pendingWindowClampToast = "窗口已按当前屏幕适配尺寸";
        }
    } catch {
        // 无头或宿主不支持窗口操作时静默跳过
    }
}

function isReleaseBuild(): boolean {
    return isReleaseMode();
}

/**
 * 统一应用「窗口/应用前台焦点」状态：真实 AppEvent 路径与验收模拟共用同一入口，
 * 保证音频挂起/恢复、电源空闲与前台判定只有一份实现。
 */
function applyWindowFocusState(focused: boolean, eventLabel: string): void {
    windowFocused = focused;
    if (fe !== undefined) {
        if (focused) {
            // 恢复顺序：先同步暂停状态再解除挂起（保证 setAppSuspended(false) 读到准确的 paused 标志与 0.42x 目标）
            const pausedNow = play !== undefined && play.paused && fe.screen === "play";
            fe.audio.setPaused(pausedNow);
            fe.audio.setAppSuspended(false);
            fe.audio.diagEvent("focusGained(" + eventLabel + ")");
        } else {
            // 移动端 DidEnterBackground / 非桌面后台冻结时主循环立即停摆，必须同步静音并 freeze，不能等 9 帧淡出
            const immediateFreeze = eventLabel === "DidEnterBackground"
                || (!isDesktopNative() && eventLabel === "WillEnterBackground");
            fe.audio.diagEvent("focusLost(" + eventLabel + ")");
            fe.audio.setAppSuspended(true, immediateFreeze);
        }
    }
    syncPowerMode();
}

function syncPowerMode(): void {
    if (!isDesktopNative()) {
        return;
    }
    // 仅在窗口失焦且音频挂起软淡出 + 静音等待全部完成后才启用 idled 省电，
    // 避免刚失焦就进入 SDL_WaitEvent 阻塞主循环把音频淡出卡死在半途。
    const audioFadingOut = fe !== undefined && fe.audio.isSuspendFadingOut();
    const wantIdle = !windowFocused && !audioFadingOut;
    if (lastAppliedIdle === wantIdle) {
        return;
    }
    lastAppliedIdle = wantIdle;
    try {
        App.idled = wantIdle;
    } catch {
        // 忽略不支持 idled 的宿主环境
    }
}

function onFirstUserGesture(): void {
    if (audioUnlocked || fe === undefined) {
        return;
    }
    audioUnlocked = true;
    fe.audio.unlockAndResyncAfterGesture();
}

function toggleFullscreen(): boolean {
    if (!canToggleFullscreen()) {
        return false;
    }
    try {
        const next = !App.fullScreen;
        suppressWinSizeSaveUntil = appClock + 1.0;
        pendingWinSizeSaveTimer = -1;
        App.fullScreen = next;
        if (input !== undefined) {
            input.settings.fullscreen = next;
            saveControlSettings(input.settings);
        }
        return next;
    } catch {
        return false;
    }
}

function slotDisplayName(slot: SaveSlotId): string {
    if (slot === "auto") return "自动存档";
    if (slot === 1) return "档案一";
    if (slot === 2) return "档案二";
    return "档案三";
}

function quitGame(saveBeforeQuit: boolean = true): void {
    flushProfile();
    if (saveBeforeQuit) saveCurrentSession();
    if (input !== undefined && isDesktopNative()) {
        try {
            input.settings.fullscreen = App.fullScreen;
            if (!App.fullScreen) {
                const ws = App.winSize;
                if (ws.width >= 640 && ws.height >= 360) {
                    input.settings.winWidth = Math.round(ws.width);
                    input.settings.winHeight = Math.round(ws.height);
                }
            }
            saveControlSettings(input.settings);
        } catch {
            // ignore
        }
    }
    input?.clearTransient(false);
    if (fe !== undefined) {
        fe.audio.stopRoomTransient();
    }
    if (!canQuitApp()) {
        // Web / Dora Go 源码模式不允许停死宿主进程：安全回退到标题页
        current = 0;
        play = undefined;
        clock.reset();
        if (fe !== undefined) {
            fe.audio.stopRoomTransient();
            fe.screen = "title";
            fe.menus.resetInput();
        }
        return;
    }
    App.shutdown();
}

function handleBackButton(): void {
    if (fe === undefined) {
        return;
    }
    if (fe.screen === "splash") {
        fe.menus.resetSplash();
        fe.screen = "title";
        fe.menus.resetInput();
        return;
    }
    if (fe.screen === "chapters" || fe.screen === "controls" || fe.screen === "saves" || fe.screen === "settings" || fe.screen === "epilogue" || fe.screen === "history") {
        fe.menus.triggerBack();
        return;
    }
    if (fe.screen === "title") {
        if (!canQuitApp()) {
            fe.showToast("按系统返回主界面或切换应用离开", 1.8);
            return;
        }
        if (appClock - lastBackPressClock <= 2.0) {
            quitGame();
        } else {
            lastBackPressClock = appClock;
            fe.showToast("再按一次返回退出游戏", 2.0);
        }
        return;
    }
    if (fe.screen === "play" && play !== undefined) {
        if (play.escortFailed) {
            fe.audio.stopRoomTransient();
            fe.menus.resetInput();
            fe.screen = "title";
            input?.clearTransient(true);
            return;
        }
        if (fe.roguelikeUi.isLedgerOpen()) {
            fe.roguelikeUi.closeLedger();
            return;
        }
        if (play.paused) {
            fe.menus.triggerBack();
            return;
        }
        if (play.craftBench.active) {
            play.closeCraftBench();
            return;
        }
        play.paused = true;
        play.cancelBottleAim(input);
        saveCurrentSession();
        fe.menus.openPause();
        input?.clearTransient(true);
    }
}

/**
 * Windows 窗口右上角「×」拦截状态机：
 * - 单次点击：局内自动存档并弹出 ESC 暂歇菜单；若已在暂歇/标题页则将光标聚焦至「退出游戏」；
 * - 2 秒内连续点击 4 次：立即安全落盘并强制退出（原生 C++ 渲染线程亦同步计数兜底，主循环卡死也可强退）。
 */
function handleWindowClose(nativeCount?: number): void {
    // 原生消息带有按实际时间计算的连击次数；失焦或低帧率时游戏时钟会减慢。
    const count = nativeCount !== undefined && nativeCount > 0 ? Math.floor(nativeCount) : 1;
    if (count >= WINDOW_CLOSE_FORCE_COUNT || fe === undefined) {
        quitGame();
        return;
    }

    const remain = Math.max(1, WINDOW_CLOSE_FORCE_COUNT - count);
    if (fe.screen === "chapters" && fe.menus.isChoosingChapterFromPause() && play?.paused) {
        fe.screen = "play";
    }
    if (fe.screen === "splash") {
        fe.menus.resetSplash();
        fe.screen = "title";
        fe.menus.focusQuit("title");
        fe.showToast("已跳过片头 · 再连点关闭 " + remain + " 次可强制退出", 2.6);
        return;
    }
    if (fe.screen === "play" && play !== undefined) {
        if (fe.roguelikeUi.isLedgerOpen()) {
            fe.roguelikeUi.closeLedger();
        }
        if (!play.paused) {
            if (play.craftBench.active) {
                play.closeCraftBench();
            }
            play.paused = true;
            play.cancelBottleAim(input);
            const saved = saveCurrentSession();
            fe.menus.openPause();
            fe.audio.playUi("ui:pause_open", "assets/audio/ui/pause_open.ogg", 0.68, 0.08);
            input?.clearTransient(true);
            syncPowerMode();
            fe.showToast((saved ? "已暂歇并自动存档" : "已暂歇") + " · 如需强制退出请连点关闭（还差 " + remain + " 次）", 3.0);
            return;
        }
        fe.menus.focusQuit("play");
        fe.audio.playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.50, 0.045);
        fe.showToast("点击「退出游戏」安全退出 · 连点关闭还差 " + remain + " 次强制退出", 2.6);
        return;
    }
    if (fe.screen === "title") {
        fe.menus.focusQuit("title");
        fe.audio.playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.50, 0.045);
        fe.showToast("点击「退出游戏」安全退出 · 连点关闭还差 " + remain + " 次强制退出", 2.6);
        return;
    }
    fe.screen = "title";
    fe.menus.focusQuit("title");
    fe.audio.playUi("ui:back", "assets/audio/ui/menu_back.ogg", 0.66, 0.05);
    fe.showToast("已返回标题 · 点击「退出游戏」或再连点关闭 " + remain + " 次强制退出", 2.6);
}

function canSaveSession(): boolean {
    if (fe === undefined || play === undefined || storyRun === undefined) {
        return false;
    }
    const pausedChapters = fe.screen === "chapters" && play.paused && fe.menus.isChoosingChapterFromPause();
    if (fe.screen !== "play" && !pausedChapters) {
        return false;
    }
    if (storyRun.source !== "official" || play.run.source !== "official" || play.run.finished) {
        return false;
    }
    if (play.room.key === "tutorial" || play.room.key === "museum" || ((play.room.key === "tower" || play.room.key === "xiaoman_journey") && play.phase === "tower-end")) {
        return false;
    }
    return true;
}

/** 清档成功后才能创建新局，失败时把重试留给玩家。 */
function clearSessionForRestart(profileSaved: boolean = flushProfile()): boolean {
    if (!profileSaved) {
        fe?.showToast("档案保存失败，已保留自动存档", 3.0);
        return false;
    }
    if (!clearSession()) {
        fe?.showToast("清理自动存档失败，请检查目录写权限后重试", 3.0);
        return false;
    }
    fe?.menus.refreshSaveSlots();
    return true;
}

/**
 * 清除全部存档（标题/暂停的存档页入口）：隔离备份后删除跨局档案、自动档与三个手动槽。
 * 局内调用时同时放弃当前局回到标题，避免内存里的旧进度被下一次自动存档写回来。
 */
function clearAllSaveData(): boolean {
    clearProfilePending();
    const ok = clearAllSaves();
    if (!ok) {
        fe?.showToast("清除存档失败，请检查目录写权限后重试", 2.8);
        return false;
    }
    profile = emptySave();
    profileStatus = "missing";
    profileDetail = "";
    profileBackup = "";
    saveFailedOnce = false;
    storyRun = undefined;
    play = undefined;
    current = 0;
    runPlaySeconds = 0;
    autosaveTimer = 0;
    autosaveRetryAt = 0;
    autosaveCooldown = 0;
    lastAutosaveSig = "";
    finishedAutosaveRetryAt = 0;
    if (fe !== undefined) {
        fe.menus.setArchiveState(profile);
        fe.menus.refreshSaveSlots();
        fe.menus.resetInput();
        fe.screen = "title";
        fe.audio.stopRoomTransient();
    }
    refreshSaveHealth();
    input?.clearTransient(true);
    trimUnusedCache();
    fe?.showToast("已清除全部存档（备份保留在 backups）", 3.2);
    return true;
}

function exportSessionWithMeta(): SessionSave | undefined {
    if (play === undefined) {
        return undefined;
    }
    const snap = play.exportSession();
    snap.savedAt = nowUnixSeconds();
    snap.playSeconds = Math.max(0, Math.floor(runPlaySeconds));
    return snap;
}

function sessionMilestoneSignature(p: Play): string {
    const inv = p.run.inventory;
    let takenCount = 0;
    for (const k in p.run.taken) {
        if (p.run.taken[k] === true) takenCount++;
    }
    let segCount = 0;
    for (const k in p.run.story.segments) {
        if (p.run.story.segments[k] === true) segCount++;
    }
    return p.room.key
        + "|" + p.checkpoint
        + "|" + p.phase
        + "|" + p.run.story.hp
        + "|" + p.run.story.route
        + "|" + inv.wood + ":" + inv.bell + ":" + inv.scrap + ":" + inv.wedge + ":" + inv.ammo
        + "|" + takenCount + ":" + segCount
        + "|" + (p.cartDocked ? "1" : "0")
        + "|" + (p.hasBottle ? "1" : "0")
        + "|" + (p.passed ? "1" : "0")
        + "|" + p.equippedWeapon;
}

/** 把存档健康度同步给前端：只读常驻警告 + 运行中失败常驻提示，恢复后自动消失。 */
function refreshSaveHealth(): void {
    if (fe === undefined) {
        return;
    }
    const warning = saveStorageReadonly
        ? "存档只读：当前无法写入进度，请检查磁盘空间或目录权限"
        : (saveFailedOnce ? "自动存档失败，正在重试…" : "");
    fe.setSaveWarning(warning);
}

/** 记录一次真实写盘尝试的结果（未真正触发的调用不要记，避免误报）。 */
function noteSaveAttempt(ok: boolean): void {
    if (ok) {
        if (saveFailedOnce) {
            saveFailedOnce = false;
            fe?.showToast("存档已恢复", 2.2);
        }
    } else if (!saveStorageReadonly) {
        saveFailedOnce = true;
    }
    refreshSaveHealth();
}

function saveCurrentSession(): boolean {
    if (!canSaveSession() || play === undefined) {
        return false;
    }
    const snap = exportSessionWithMeta();
    if (snap === undefined) {
        return false;
    }
    const ok = saveSession(snap);
    noteSaveAttempt(ok);
    play.sessionDirty = !ok;
    autosaveRetryAt = ok ? 0 : appClock + AUTOSAVE_INTERVAL_AFTER_WRITE;
    if (ok) {
        autosaveTimer = 0;
        autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE;
        lastAutosaveSig = sessionMilestoneSignature(play);
    }
    fe?.menus.refreshSaveSlots();
    return ok;
}

function saveToManualSlot(slot: SaveSlotId): boolean {
    if (!canSaveSession() || play === undefined) {
        fe?.showToast("当前段落无法手动存档", 2.0);
        return false;
    }
    const snap = exportSessionWithMeta();
    if (snap === undefined) {
        return false;
    }
    const ok = saveSlot(slot, snap);
    noteSaveAttempt(ok);
    fe?.menus.refreshSaveSlots();
    if (ok) {
        fe?.showToast("已保存至" + slotDisplayName(slot), 2.0);
    } else {
        fe?.showToast("保存失败，请检查目录写权限", 2.4);
    }
    return ok;
}

function deleteSaveSlotById(slot: SaveSlotId): boolean {
    const ok = deleteSlot(slot);
    fe?.menus.refreshSaveSlots();
    fe?.showToast(ok ? ("已删除" + slotDisplayName(slot)) : "删除存档失败", 2.0);
    return ok;
}

function isScriptedPhaseLocked(roomKey: string, phase: string): boolean {
    if (roomKey === "prologue" || roomKey === "city_night") {
        if (phase === "prologue-wake" || phase === "prologue-shadow"
            || phase === "prologue-escape" || phase === "prologue-hide" || phase === "prologue-give") {
            return true;
        }
    }
    if (roomKey === "gate" || roomKey === "city_night") {
        if (phase === "gate-farewell" || phase === "gate-count"
            || phase === "gate-wait" || phase === "gate-hand") {
            return true;
        }
    }
    if (roomKey === "tower" || roomKey === "xiaoman_journey") {
        return phase === "tower-given";
    }
    return false;
}

function resetGateHpBeforeRetry(p: Play): void {
    if ((p.room.key === "gate" || (p.room.key === "city_night" && p.phase.indexOf("gate-") === 0))
        && !p.storySettled && p.phase !== "gate-send" && storyRun !== undefined) {
        const previewHp = p.getGatePreviewHp();
        storyRun.story.hp = previewHp > 0 ? previewHp : p.maxHp;
    }
}

function hasMuseumInProgress(): boolean {
    const mp = profile.museumPhase;
    return mp === "well_reflect" || mp === "hall_walk" || mp === "lamp_turn" || mp === "return_cabinet";
}

function continueOfficialStory(): Play | undefined {
    const slot = findMostRecentSlot();
    if (slot !== undefined) {
        return loadOfficialSlot(slot);
    }
    if (hasMuseumInProgress()) {
        enterPlayRoom(officialStartIndex(true), "official", true);
        return play;
    }
    return undefined;
}

function loadOfficialSlot(slot: SaveSlotId): Play | undefined {
    if (slot === "auto" && play?.escortFailed && play.run.source === "official" && play.sessionDirty) {
        // 落盘失败时仍可从内存进入已结算的新一轮，切房会再次尝试保存。
        play.confirmEscortRestart();
        applyRoomTransition(play);
        if (fe !== undefined) fe.screen = "play";
        return play;
    }
    const res = loadSlot(slot);
    if (res.status !== "ok" || res.state === undefined) {
        fe?.menus.refreshSaveSlots();
        return undefined;
    }
    const s: SessionSave = res.state;
    const idx = roomIndexByKey(s.roomKey);
    if (idx < 0) {
        return undefined;
    }
    autosaveRetryAt = 0;
    runPlaySeconds = Math.max(0, s.playSeconds ?? 0);
    autosaveTimer = 0;
    autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE;
    lastAutosaveSig = "";
    storyRun = createRun(s.seed, "official", profile);
    storyRun.checkpoint = s.checkpoint;
    storyRun.story.route = s.route;
    storyRun.story.hp = s.hp;
    storyRun.story.maxHp = s.maxHp;
    storyRun.story.hpAtGate = s.hpAtGate;
    storyRun.story.maxHpAtGate = s.maxHpAtGate;
    storyRun.story.settled = s.settled;
    storyRun.story.phase = s.phase;
    storyRun.story.countTick = s.countTick;
    storyRun.story.phaseTick = s.phaseTick;
    storyRun.story.handTicks = s.handTicks;
    storyRun.story.handDone = s.handDone;
    storyRun.story.lineSaid = s.lineSaid;
    storyRun.story.tied = s.tied;
    storyRun.story.carry = s.carry;
    storyRun.story.escortDone = s.escortDone;
    storyRun.story.craftedWeapon = s.craftedWeapon;
    storyRun.story.equippedWeapon = s.equippedWeapon;
    storyRun.inventory.wood = s.wood;
    storyRun.inventory.bell = s.bell;
    storyRun.inventory.scrap = s.scrap;
    storyRun.inventory.wedge = s.wedge;
    storyRun.inventory.ammo = s.ammo;
    storyRun.inventory.shield = s.shield;
    storyRun.inventory.pass = s.pass;
    storyRun.inventory.quickbelt = s.quickbelt;
    let k = 0;
    for (k = 0; k < s.taken.length; k++) {
        storyRun.taken[s.taken[k]] = true;
    }
    for (k = 0; k < s.segments.length; k++) {
        storyRun.story.segments[s.segments[k]] = true;
    }
    if (s.campaignRoute !== undefined) {
        storyRun.route = s.campaignRoute;
    }
    if (s.joined !== undefined) {
        storyRun.joined = s.joined;
    }
    if (s.c1Latch !== undefined) {
        storyRun.c1Latch = s.c1Latch;
    }
    if (s.c2Latch !== undefined) {
        storyRun.c2Latch = s.c2Latch;
    }
    if (s.props !== undefined) {
        for (k = 0; k < s.props.length; k++) {
            const parts: string[] = s.props[k].split(":");
            const pid = parts[0];
            if (pid !== undefined && pid !== "") {
                storyRun.props[pid] = {
                    broken: parts[1] === undefined ? true : parts[1] === "1",
                    hp: parts[2] === undefined ? 0 : (tonumber(parts[2]) ?? 0),
                    wedge: parts[3] === "1",
                    revealed: parts[4] === "1" ? true : undefined,
                };
            }
        }
    }
    const stTalents = createStoryTalents(s.seed);
    if (s.talentSeed !== undefined && s.talentSeed > 0) {
        stTalents.randomState = s.talentSeed;
    }
    if (s.escortAttempt !== undefined && s.escortAttempt >= 1) {
        stTalents.attempt = s.escortAttempt;
    }
    if (s.escortVariant !== undefined && s.escortVariant >= 0) {
        stTalents.variant = s.escortVariant;
    }
    stTalents.deferred = s.talentDeferred === true;
    stTalents.room = s.talentRoom ?? "";
    if (s.talentRanks !== undefined && s.talentRanks.length > 0) {
        for (k = 0; k < s.talentRanks.length; k++) {
            const parts: string[] = s.talentRanks[k].split(":");
            const norm = parts[0] !== undefined ? normalizeLegacyTalent(parts[0]) : undefined;
            const rk = parts[1] !== undefined ? (tonumber(parts[1]) ?? 0) : 0;
            if (norm !== undefined && rk > 0) {
                stTalents.ranks[norm] = (stTalents.ranks[norm] ?? 0) + Math.floor(rk);
            }
        }
    } else {
        // 兼容旧版 4 本领字段迁移
        stTalents.ranks.vitality = s.talentVitality ?? 0;
        stTalents.ranks.focus = s.talentReload ?? 0;
        stTalents.ranks.guard = s.talentGuard ?? 0;
        stTalents.ranks.salvage = s.talentCraft ?? 0;
    }
    if (s.talentOffers !== undefined) {
        for (k = 0; k < s.talentOffers.length; k++) {
            const norm = normalizeLegacyTalent(s.talentOffers[k]);
            if (norm !== undefined) {
                stTalents.offers.push(norm);
            }
        }
    }
    storyRun.story.talents = stTalents;
    current = idx;
    clock.reset();
    if (fe !== undefined) {
        fe.screen = "play";
    }
    play = undefined;
    ensurePlay(s.checkpoint > 0 ? { checkpoint: s.checkpoint } : undefined);
    const cur = play as Play | undefined;
    if (cur !== undefined) {
        if (s.cartAxle > 0 && cur.room.cart.bodyW > 0) {
            cur.cartAxle = s.cartAxle;
            cur.cartDocked = s.cartDocked;
        }
        // 序章 / 无缝夜城 P01/P02 期间自动落盘时按设计重播 P01 叫醒，避免静默跳到 prologue-wait。
        if ((cur.room.key === "prologue" || cur.room.key === "city_night")
            && (s.phase === ""
                || s.phase === "prologue-wake"
                || s.phase === "prologue-shadow"
                || s.phase === "prologue-escape"
                || s.phase === "prologue-hide")) {
            cur.phase = "prologue-wake";
        }
        if (cur.room.key === "gate" || (cur.room.key === "city_night" && s.phase.indexOf("gate-") === 0)) {
            cur.restoreGateSession(s);
        }
        if (cur.room.key === "north_road" && s.playerX !== undefined) {
            if (s.playerX >= 760) cur.northCarryDone = true;
            if (s.playerX >= 2460) cur.northBenchRestDone = true;
        }
        if (cur.room.key === "village" || cur.room.key === "xiaoman_journey") {
            if (s.hasBottle === true) cur.hasBottle = true;
            if (s.villagePassed === true) cur.passed = true;
        }
        // 男主护送 1..5 续读兜底：非工台状态下保持背负，防止旧档 carry=false 导致 CarryPose 失活。
        if (cur.room.key.indexOf("escort") === 0 && s.route === "soldier" && !cur.craftBench.active && !cur.carryOn) {
            cur.carryOn = true;
            storyRun.story.carry = true;
        }
        const scriptedLocked = isScriptedPhaseLocked(cur.room.key, cur.phase);
        if (!scriptedLocked && s.playerX !== undefined && s.playerX >= 0) {
            cur.placeActorSafely(cur.player, s.playerX, s.playerY ?? 0, s.playerDepth ?? cur.player.depth);
        }
        if (!scriptedLocked && s.partnerX !== undefined && s.partnerX >= 0
            && cur.partner.alive && !cur.carryOn
            && !((cur.room.key === "gate" || cur.room.key === "city_night") && (cur.phase === "gate-hold" || cur.phase === "gate-idle"))) {
            cur.placeActorSafely(cur.partner, s.partnerX, s.partnerY ?? 0, s.partnerDepth ?? cur.partner.depth);
        }
        if (s.bracedShieldHp !== undefined && s.bracedShieldHp > 0) {
            cur.restoreBracedShield(s.bracedShieldHp);
        }
        cur.protectResumeNpcOverlap();
        cur.cam.x = cur.player.x;
        cur.cam.y = cur.player.y + 46;
        fe?.cam.snap(cur, stageVp.stageW, stageVp.stageH);
    }
    return play;
}

export function start(parent: Node.Type, _initialMode: number = 1, startScreen: ScreenKind = "title"): void {
    root = parent;

    // 挂载菜单与游戏前端。
    // 先完成旧布局迁移并探测写权限，再读档：缺文件按新档起局；损坏/版本不支持时保留原文件并报告。
    ensureSaveLayout();
    saveStorageReadonly = !probeSaveStorage();
    const loaded = loadSave();
    profile = loaded.state;
    profileStatus = loaded.status;
    profileDetail = loaded.detail;
    profileBackup = loaded.backup;
    fe = new WatchFrontend(parent);
    fe.screen = startScreen;
    if (startScreen === "splash") {
        fe.menus.resetSplash();
    }
    fe.menus.setArchiveState(profile);
    fe.menus.refreshSaveSlots();
    refreshSaveHealth();
    fe.setVisible(true);

    input = new Input();
    fe.audio.applyUserVolumes(input.settings);
    fe.contract.setAssistHintsEnabled(input.settings.assistHints);
    if (input.settings.muted) {
        fe.audio.setAllMuted(true);
    }
    fe.menus.onToggleFullscreen = () => {
        toggleFullscreen();
    };
    fe.menus.onClearAllSaves = () => {
        clearAllSaveData();
    };
    fe.menus.onViewportSettingsChanged = () => {
        applySize();
    };
    // 桌面原生端启动时恢复持久化的显示偏好（全屏或上次窗口大小）
    if (isDesktopNative() && canToggleFullscreen() && testViewportOverride === undefined) {
        try {
            if (input.settings.fullscreen) {
                if (!App.fullScreen) {
                    suppressWinSizeSaveUntil = appClock + 1.2;
                    pendingWinSizeSaveTimer = -1;
                    App.fullScreen = true;
                }
            } else if (input.settings.winWidth >= 640 && input.settings.winHeight >= 360) {
                const reqW = input.settings.winWidth;
                const reqH = input.settings.winHeight;
                const curSize = App.winSize;
                if (Math.abs(curSize.width - reqW) > 2
                    || Math.abs(curSize.height - reqH) > 2) {
                    suppressWinSizeSaveUntil = appClock + 1.2;
                    pendingWinSizeSaveTimer = -1;
                    App.winSize = Size(reqW, reqH);
                    // 引擎 C++ 层会按当前显示器可用区等比钳制；稍后核对实际尺寸并在标题页提示。
                    scheduleWindowClampCheck(reqW, reqH);
                }
            }
        } catch {
            // 无头或不支持窗口尺寸修改的宿主静默跳过
        }
    }
    windowFocused = true;
    lastAppliedIdle = undefined;
    startupNoticeShown = false;
    syncPowerMode();
    input.attach(parent, {
        onFirstUserGesture: () => {
            onFirstUserGesture();
        },
        onToggleFullscreen: () => {
            toggleFullscreen();
        },
        onKeyDownEvent: (key: string) => {
            if (input === undefined) {
                return;
            }
            const kbmActive = input.isKbmMode();
            const modeLocked = input.isModeLocked();
            const allowKbmGameplay = kbmActive || !modeLocked;
            const inPausedPlay = fe !== undefined && fe.screen === "play" && play !== undefined && play.paused;
            const inSettings = fe !== undefined && (fe.screen === "settings" || (inPausedPlay && fe.menus.isShowingPauseSettings()));

            if (fe?.screen === "play" && play !== undefined && !play.paused) {
                if (!allowKbmGameplay) {
                    // 锁定触屏或手柄时严禁键盘快捷键穿透局内玩法
                    return;
                }
                if (key === "1" || key === "2" || key === "3") {
                    input.requestPickRoom(Number(key));
                    return;
                }
                if (key === "T" && !play.escortFailed && !play.talentModalActive && !fe.roguelikeUi.isLedgerOpen()) {
                    play.toggleArtifactWeapon();
                    return;
                }
            }
            if (fe !== undefined && (fe.screen !== "play" || inPausedPlay)) {
                if (allowKbmGameplay) {
                    fe.menus.onKeyEvent(key);
                } else if (inSettings && (key === "Up" || key === "Down" || key === "Left" || key === "Right"
                    || key === "W" || key === "S" || key === "A" || key === "D"
                    || key === "Return" || key === "Space" || key === "Escape")) {
                    // 锁定非键鼠模式时仅在设置页保留方向/确认/Esc 作为防死锁逃生，其余菜单不转发键盘
                    fe.menus.onKeyEvent(key);
                }
            }
            if (allowKbmGameplay && fe !== undefined && fe.screen === "play" && !inPausedPlay) {
                if (key === "E") {
                    input.interact.pressed = true;
                } else if (key === "Space") {
                    input.jump.pressed = true;
                } else if (key === "Escape") {
                    input.pause.pressed = true;
                }
            }
        },
    });

    // 窗口尺寸或全屏状态变化时刷新视口与持久化设置（桌面端尺寸拖拽防抖落盘；移动端及时刷新安全区与旋转视口）
    parent.gslot("AppChange", (settingName: string) => {
        if (settingName === "Size") {
            const curW = testViewportOverride !== undefined ? testViewportOverride.w : View.size.width;
            const curH = testViewportOverride !== undefined ? testViewportOverride.h : View.size.height;
            if (curW > 0 && curH > 0) {
                viewW = curW;
                viewH = curH;
                applySize();
            }
            if (input !== undefined && isDesktopNative() && appClock >= suppressWinSizeSaveUntil) {
                pendingWinSizeSaveTimer = 0.45;
            }
            return;
        }
        if (input === undefined || !isDesktopNative()) {
            return;
        }
        if (settingName === "FullScreen") {
            suppressWinSizeSaveUntil = appClock + 0.8;
            pendingWinSizeSaveTimer = -1;
            try {
                input.settings.fullscreen = App.fullScreen;
                saveControlSettings(input.settings);
            } catch {
                // ignore
            }
        }
    });

    // 系统返回键、窗口关闭、切后台与焦点切换生命周期统一治理
    parent.gslot("AppEvent", (eventType: string, payload?: unknown) => {
        if (eventType === "BackButton") {
            handleBackButton();
            return;
        }
        if (eventType === "LowMemory") {
            trimUnusedCache();
            return;
        }
        if (eventType === "WindowClose") {
            handleWindowClose(typeof payload === "number" ? payload : undefined);
            return;
        }
        if (eventType === "Quit" || eventType === "Shutdown") {
            flushProfile();
            saveCurrentSession();
            input?.clearTransient(false);
            fe?.audio.flushDiag();
            return;
        }
        if (eventType === "WillEnterBackground" || eventType === "DidEnterBackground" || eventType === "WindowFocusLost") {
            windowFocused = false;
            if (play !== undefined && play.craftBench.active) {
                play.closeCraftBench();
            }
            flushProfile();
            saveCurrentSession();
            input?.clearTransient(true);
            if (fe !== undefined && fe.screen === "play" && play !== undefined && !play.paused && !play.escortFailed) {
                play.paused = true;
                play.cancelBottleAim(input);
                fe.menus.openPause();
                fe.audio.setPaused(true);
            }
            applyWindowFocusState(false, eventType);
            return;
        }
        if (eventType === "DidEnterForeground" || eventType === "WindowFocusGained" || eventType === "WindowShown") {
            applyWindowFocusState(true, eventType);
            if (isMobilePlatform()) {
                safeProbeTimer = 0;
                refreshViewportIfSafeChanged();
            }
        }
    });

    viewW = View.size.width;
    viewH = View.size.height;
    applySize();

    // 验收钩子：保留 watch.input / watch.play / watch.room / watch.fe，并补充三模与多比例视口控制面
    const reg = (globalThis as unknown as { package: { loaded: Record<string, unknown> } }).package.loaded;
    reg["watch.input"] = input;
    reg["watch.touch"] = input.getTouchRouter();
    reg["watch.gamepad"] = input.getGamepadRouter();
    reg["watch.fe"] = {
        /** 验收专用：模拟窗口失焦/回焦，走与真实 AppEvent 完全相同的应用入口。 */
        setWindowFocused: (focused: boolean) => {
            applyWindowFocusState(focused, "debug-sim");
        },
        setScreen: (sc: ScreenKind) => {
            if (fe === undefined) {
                return;
            }
            clock.reset();
            fe.screen = sc;
            if (sc === "splash") {
                fe.menus.resetSplash();
            } else if (sc === "chapters") {
                fe.menus.setArchiveState(profile);
                fe.menus.openChapters();
            } else if (sc === "epilogue") {
                fe.menus.openEpilogue(
                    play !== undefined && play.storyRoute === "soldier" ? "reunion" : "lamp",
                    profile.childCleared && profile.soldierCleared,
                );
            } else if (sc === "history") {
                fe.menus.openHistory(false);
            } else {
                fe.menus.resetInput();
            }
            if (sc === "play") {
                ensurePlay();
            }
        },
        jumpRoom: (keyOrIdx: string | number) => {
            const idx = typeof keyOrIdx === "number" ? keyOrIdx : roomIndexByKey(keyOrIdx);
            if (idx >= 0 && idx < ROOMS.length) {
                enterPlayRoom(idx, "debug");
            }
        },
        getPlay: () => play,
        getFrontend: () => fe,
        // 验收钩子：按标题「新的旅程」的真实入口开一局（official 来源、全新 storyRun，可传固定 seed 便于回放复现）。
        startStory: (seed?: number) => {
            enterPlayRoom(officialStartIndex(), "official", true, seed);
            return play;
        },
        // 章节预览与菜单「章节」页的 jump 同一入口（chapter 来源，只演出不记档）。
        previewChapter: (idx: number, routeOrSeed?: "child" | "soldier" | number, seed?: number, gatePreset?: GatePreviewPreset) => {
            enterPlayRoom(idx, "chapter", false, typeof routeOrSeed === "number" ? routeOrSeed : seed,
                typeof routeOrSeed === "string" ? routeOrSeed : undefined, gatePreset);
            return play;
        },
        // 独立新手演练关入口（tutorial 来源，绝不写入任何正式档或跨局档案）。
        startTutorial: () => startTutorialStage(),
        getStoryRun: () => storyRun,
        getProfilePending: () => profilePending(),
        flushProfileNow: () => flushProfile(),
        // 档案验收：测试只切隔离文件，绝不覆盖正式 watch-save/archive.txt。
        getProfile: () => profile,
        getProfileStatus: () => profileStatus,
        getProfileDetail: () => profileDetail,
        useTestSave: (name: string) => {
            setSaveFile(name);
            setSessionFile(name === "" ? "" : name + ".session");
            clearProfilePending();
            const loaded = loadSave();
            profile = loaded.state;
            profileStatus = loaded.status;
            profileDetail = loaded.detail;
            fe?.menus.setArchiveState(profile);
            fe?.menus.refreshSaveSlots();
        },
        useTestSession: (name: string) => {
            setSessionFile(name);
            fe?.menus.refreshSaveSlots();
        },
        getSessionFile,
        hasSessionSave,
        saveSessionNow: () => saveCurrentSession(),
        clearSessionNow: () => {
            const ok = clearSession();
            fe?.menus.refreshSaveSlots();
            return ok;
        },
        continueStory: () => continueOfficialStory(),
        listSaveSlots: () => listSaveSlots(),
        saveToSlot: (slot: SaveSlotId) => saveToManualSlot(slot),
        loadFromSlot: (slot: SaveSlotId) => loadOfficialSlot(slot),
        deleteSlot: (slot: SaveSlotId) => deleteSaveSlotById(slot),
        clearAllSavesNow: () => clearAllSaveData(),
        getSaveStorageWritable: () => !saveStorageReadonly,
        getSaveFailed: () => saveFailedOnce,
        canSaveSession: () => canSaveSession(),
        saveNow: () => saveSave(profile),
        getSaveFile,
        isRelease: () => isReleaseBuild(),
        getReleaseVersion: () => getReleaseConfig()?.version ?? "dev",
        toggleFullscreen: () => toggleFullscreen(),
        quitGame: () => quitGame(),
        handleBackButton: () => handleBackButton(),
        getViewport: () => stageVp,
        getTargetId: () => getActiveTarget().id,
        getTouchController: () => input?.getTouchControls(),
        getTouchRouter: () => input?.getTouchRouter(),
        getGamepad: () => input?.getGamepadRouter(),
        setGamepadSim: (state?: unknown) => {
            input?.setGamepadSim(state);
        },
        injectTouch: (phase: "began" | "moved" | "ended", id: number, x: number, y: number, fromMouse?: boolean) => {
            input?.injectTouch(phase, id, x, y, fromMouse);
        },
        injectMouseEvent: (phase: "began" | "ended" | "move" | "wheel", x: number, y: number, button?: number) => {
            input?.injectMouseEvent(phase, x, y, button);
        },
        getInputMode: () => input?.inputMode ?? getActiveTarget().defaultInputMode,
        setInputMode: (m: InputMode) => {
            input?.setInputMode(m);
        },
        setModePref: (pref: InputModePref) => {
            input?.setModePref(pref);
        },
        applyViewportForTest: (w?: number, h?: number) => {
            if (w !== undefined && h !== undefined && w > 0 && h > 0) {
                testViewportOverride = { w, h };
                viewW = w;
                viewH = h;
            } else {
                testViewportOverride = undefined;
                viewW = View.size.width;
                viewH = View.size.height;
            }
            applySize();
            return stageVp;
        },
        getToast: () => fe?.getToastText() ?? "",
    };

    if (startScreen === "play") {
        ensurePlay();
    }

    parent.schedule((frameDt: number) => {
        tick(frameDt);
        return false;
    });
}

/**
 * 把档案变化落盘：Play 上的 dirty 只当「本次变化」的信号，登记到 save 模块后立刻清；
 * 真正待写责任在 save 模块（与 app 同寿命），切房换 Play 实例不会丢。
 */
function flushProfile(): boolean {
    const cur = play;
    const attempted = (cur !== undefined && cur.archiveDirty) || profilePending();
    if (cur !== undefined && cur.archiveDirty) {
        cur.archiveDirty = false;
        markProfilePending(profile);
    }
    const ok = flushSaveProfile();
    if (attempted) {
        noteSaveAttempt(ok);
    }
    profileRetryAt = ok ? 0 : appClock + AUTOSAVE_INTERVAL_AFTER_WRITE;
    if (!ok && cur !== undefined) {
        cur.archiveDirty = true;
    }
    fe?.menus.setArchiveState(profile);
    return ok;
}

function flushProfileOnFrame(): boolean {
    if (profilePending() && appClock < profileRetryAt) return false;
    return flushProfile();
}

function clearFinishedAutosave(p: Play): void {
    if (p.run.source !== "official" || !p.run.finished || finishedAutosaveRetryAt === undefined
        || appClock < finishedAutosaveRetryAt) return;
    if (hasSessionSave()) {
        if (!clearSession()) {
            finishedAutosaveRetryAt = appClock + AUTOSAVE_INTERVAL_AFTER_WRITE;
            return;
        }
        fe?.menus.refreshSaveSlots();
    }
    finishedAutosaveRetryAt = undefined;
}

/**
 * 正式开局的落点。
 * - 新游戏 / 重玩（resume=false）一律从无缝第一幕「宁村夜城」起，绝不因为跨局档案里
 *   还留着博物馆进度而把新周目直接丢进博物馆；
 * - 续读（resume=true）仅用于明确的继续入口，此时馆内中途退出才从博物馆同一步接续。
 */
function officialStartIndex(resume: boolean = false): number {
    if (resume && hasMuseumInProgress()) {
        return Math.max(0, roomIndexByKey("museum"));
    }
    const cn = roomIndexByKey("city_night");
    return cn >= 0 ? cn : 0;
}

export function applyChapterPreviewRoute(
    targetRun: RunState,
    roomKey: string,
    routeOverride?: "child" | "soldier",
    gatePreset?: GatePreviewPreset,
): void {
    // 章节直达按对应路线预置独立预览上下文（绝不污染正式档或通关档案），
    // 防止 storyRoute 落回 undecided 导致小满四房低模、周戍护送背负、工台试握与北塔双结局失活。
    if (roomKey === "gate" || roomKey === "city_night") {
        if (gatePreset === "injured") {
            targetRun.story.hp = Math.max(1, targetRun.story.maxHp - 1);
        }
        return;
    }
    if (roomKey === "s2-drygoods" || roomKey === "s3-archway") {
        targetRun.joined = true;
        return;
    }
    if (roomKey === "xiaoman_journey" || roomKey === "outside" || roomKey === "village" || roomKey === "forest"
        || (roomKey === "tower" && routeOverride !== "soldier")) {
        targetRun.story.route = "child";
        targetRun.story.settled = true;
        targetRun.story.countTick = 1440;
    } else if (roomKey === "gatepath" || roomKey === "north_road" || roomKey.indexOf("escort") === 0
        || (roomKey === "tower" && routeOverride === "soldier")) {
        targetRun.story.route = "soldier";
        targetRun.story.settled = true;
        targetRun.joined = true;
        targetRun.story.handDone = true;
        targetRun.story.tied = true;
        targetRun.story.hpAtGate = targetRun.story.maxHpAtGate = 3;
        if (roomKey.indexOf("escort") === 0) {
            targetRun.story.carry = true;
        }
        if (roomKey === "escort4" || roomKey === "escort5") {
            targetRun.inventory.wood = 2;
            targetRun.inventory.bell = 1;
        }
        if (roomKey === "escort3" || roomKey === "north_road") {
            targetRun.inventory.wood = Math.max(targetRun.inventory.wood, 2);
            targetRun.inventory.scrap = Math.max(targetRun.inventory.scrap, 2);
            targetRun.inventory.bell = Math.max(targetRun.inventory.bell, 1);
            targetRun.inventory.wedge = Math.max(targetRun.inventory.wedge, 1);
        }
    }
}

function enterPlayRoom(
    idx: number,
    source: RunSource = "debug",
    fresh = false,
    seedOverride?: number,
    chapterRoute?: "child" | "soldier",
    gatePreset?: GatePreviewPreset,
    zoneIdx?: number,
): void {
    current = idx;
    clock.reset();
    // 任何场景入口都不允许带着音频挂起态进入：无论焦点事件是否成对到达，这里强制恢复一次
    if (fe !== undefined && fe.audio.isAppSuspended()) {
        fe.audio.setAppSuspended(false);
        fe.audio.diagEvent("enter-room-resume:" + (ROOMS[idx] !== undefined ? ROOMS[idx].key : idx));
    }
    if (fe !== undefined) {
        fe.screen = "play";
    }
    play = undefined;
    // 标题「开始游戏」进无缝夜城视为正式开新局；章节直达始终起干净独立预览局，不泄漏或污染正式局状态。
    if (fresh || source === "chapter" || storyRun === undefined) {
        storyRun = createRun(seedOverride ?? (source === "debug" ? 20261124 : randomRunSeed()), source, profile);
        if (fresh || source === "official") {
            autosaveRetryAt = 0;
            autosaveCooldown = 0;
            runPlaySeconds = 0;
            autosaveTimer = 0;
            lastAutosaveSig = "";
        }
        if (source === "chapter") {
            const targetKey = ROOMS[current] !== undefined ? ROOMS[current].key : "";
            applyChapterPreviewRoute(storyRun, targetKey, chapterRoute, gatePreset);
        }
    } else {
        storyRun.source = source;
    }
    ensurePlay();
    // 标题「开始游戏」与「选择章节 → 周家后屋/序章」均从 P01「叫醒」完整起播；选章支持跳至无缝地图指定区域。
    const firstPlay = play as Play | undefined;
    if (firstPlay !== undefined) {
        const key = ROOMS[current].key;
        if (key === "city_night" && zoneIdx !== undefined && zoneIdx > 0) {
            firstPlay.applyCityNightZone(zoneIdx);
            fe?.cam.snap(firstPlay, stageVp.stageW, stageVp.stageH);
        } else if (key === "north_road" && zoneIdx !== undefined) {
            firstPlay.applyNorthRoadZone(zoneIdx);
            fe?.cam.snap(firstPlay, stageVp.stageW, stageVp.stageH);
        } else if (key === "xiaoman_journey" && zoneIdx !== undefined) {
            firstPlay.applyXiaomanJourneyZone(zoneIdx);
            fe?.cam.snap(firstPlay, stageVp.stageW, stageVp.stageH);
        } else if ((key === "prologue" || key === "city_night")
            && ((fresh && source === "official") || source === "chapter")) {
            firstPlay.phase = "prologue-wake";
        }
    }
    flushProfile();
}

/** 启动独立新手演练关（RunSource="tutorial" + 临时空档案，零污染正式自动档、手动槽位与跨局档案）。 */
function startTutorialStage(): Play | undefined {
    clock.reset();
    if (fe !== undefined && fe.audio.isAppSuspended()) {
        fe.audio.setAppSuspended(false);
        fe.audio.diagEvent("enter-tutorial-resume");
    }
    if (fe !== undefined) {
        fe.screen = "play";
    }
    const tutRun = createRun(20261204, "tutorial", createArchive());
    play = new Play(TUTORIAL_ROOM, undefined, tutRun);
    const reg = (globalThis as unknown as { package: { loaded: Record<string, unknown> } }).package.loaded;
    reg["watch.play"] = play;
    reg["watch.room"] = TUTORIAL_ROOM.key;
    if (fe !== undefined) {
        fe.bindPlay(play, stageVp.stageW, stageVp.stageH);
    }
    return play;
}

function applySize(): void {
    if (root === undefined) {
        return;
    }
    root.size = Size(viewW, viewH);
    root.position = Vec2(-viewW / 2, -viewH / 2);
    stageVp = computeStageViewport(viewW, viewH, input?.settings.aspectMode);
    menuVp = computeMenuViewport(stageVp);
    lastSafeSig = safeSigOf(stageVp.safe);
    if (input !== undefined) {
        input.setStageViewport(stageVp);
    }
    if (fe !== undefined) {
        fe.setStagePlacement(stageVp);
    }
}

function syncFrameAdapters(frameDt: number): void {
    if (input === undefined) {
        return;
    }
    const target = input.target;
    if (!target.supportsTouch && !target.supportsGamepad) {
        return;
    }
    const p = play;
    const isPlayMode = fe !== undefined && fe.screen === "play" && p !== undefined;
    // 竖屏全屏 UI（菜单/暂停）帧：指针与安全区按全屏画布换算，局内舞台热区全部失效。
    const pausedPlay = isPlayMode && p !== undefined && p.paused;
    const fullscreenUi = fe !== undefined && fe.shouldUseFullscreenUi(pausedPlay);
    const uiVp = fullscreenUi ? menuVp : stageVp;
    const storyTalentBoxes = !fullscreenUi && target.supportsTouch && isPlayMode && fe !== undefined && p !== undefined
        && !p.paused && !p.craftBench.active && !p.reloadOpen
        ? fe.getStoryTalentBoxes(p, stageVp.stageW, stageVp.stageH, input.isTouchMode())
        : [];

    let isFs = false;
    if (target.canToggleFullscreen()) {
        try {
            isFs = App.fullScreen;
        } catch {
            isFs = false;
        }
    }
    const settingsOpen = fe !== undefined
        && (fe.screen === "settings" || (isPlayMode && p !== undefined && p.paused && fe.menus.isShowingPauseSettings()));
    const touchOverlayVisible = input.shouldShowTouchControls() && !stageVp.isPortrait && !fullscreenUi;
    const hudPauseBox = !fullscreenUi && isPlayMode && fe !== undefined && p !== undefined
        && !p.paused && !p.escortFailed && !p.craftBench.active && !p.reloadOpen
        && !p.talentModalActive && !fe.roguelikeUi.isLedgerOpen() && !fe.isMuseumExhibitOpen()
        ? fe.getHudPauseRect(stageVp.stageW, stageVp.stageH, touchOverlayVisible)
        : undefined;
    // 演练关快捷钮与随用随教卡关闭钮：仅非全屏菜单态注册，传入舞台像素宽高并在 frontend 内按 uiScale 换算 UI 坐标
    const tutorialQuick = !fullscreenUi && isPlayMode && fe !== undefined && p !== undefined
        && p.room.key === "tutorial" && p.tutorialGuide !== undefined && p.tutorialGuide.completed !== true && !p.paused
        ? fe.getTutorialQuickBoxes(stageVp.stageW, stageVp.stageH, touchOverlayVisible)
        : undefined;
    const jitTipClose = !fullscreenUi && isPlayMode && fe !== undefined && p !== undefined
        && !p.paused && !p.reloadOpen && !p.craftBench.active && !p.talentModalActive && !p.escortFailed
        ? fe.getJitTipCloseRect(stageVp.stageW, stageVp.stageH)
        : undefined;
    input.syncFrame({
        viewport: uiVp,
        mode: 1,
        screen: fe !== undefined ? fe.screen : "title",
        play: p,
        run: storyRun,
        cam: isPlayMode ? fe?.cam : undefined,
        input,
        assistHintsEnabled: fe !== undefined ? fe.contract.isAssistHintsEnabled() : true,
        isMuted: fe !== undefined ? fe.audio.isAllMuted() : false,
        isFullscreen: isFs,
        storyTalentBoxes,
        escortDeathBoxes: !fullscreenUi && p && fe ? fe.getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) : undefined,
        ledgerBox: fullscreenUi ? undefined : fe?.roguelikeUi.getLedgerButtonRect(),
        talentToggleBox: fullscreenUi ? undefined : fe?.roguelikeUi.getExpandToggleRect(),
        reloadWheelLayout: !fullscreenUi && p?.reloadOpen ? fe?.getReloadWheelLayout() : undefined,
        craftSelectedIdx: !fullscreenUi && p?.craftBench.active ? fe?.getCraftBenchSelectedIndex() : undefined,
        ledgerOpen: !fullscreenUi && (fe?.roguelikeUi.isLedgerOpen() ?? false),
        settingsOpen,
        hudPauseBox,
        tutorialQuick,
        jitTipClose,
        dt: frameDt,
    });
}

function renderTouchOverlay(): void {
    input?.renderOverlay();
}

function tick(frameDt: number): void {
    appClock += Math.min(0.05, Math.max(0, frameDt));
    const w = testViewportOverride !== undefined ? testViewportOverride.w : View.size.width;
    const h = testViewportOverride !== undefined ? testViewportOverride.h : View.size.height;
    if (w !== viewW || h !== viewH) {
        viewW = w;
        viewH = h;
        applySize();
    } else if (isMobilePlatform()) {
        // Android 冷启动前 1~2 秒安全区 inset 尚未回调完成时，按期重读 App.safeArea 并自动刷新布局
        safeProbeTimer += Math.min(0.1, Math.max(0, frameDt));
        if (appClock <= 3.0 || safeProbeTimer >= 0.5) {
            safeProbeTimer = 0;
            refreshViewportIfSafeChanged();
        }
    }
    if (input === undefined) {
        return;
    }
    const prevInputMode = input.inputMode;
    runWindowClampCheck(frameDt);
    syncFrameAdapters(frameDt);
    input.update(frameDt);
    if (input.inputMode !== prevInputMode) {
        // 本帧发生三模热切时，同帧重同步热区与覆盖层布局，消除 1 帧滞后与闪烁
        syncFrameAdapters(0);
    }

    if (input.userInteracted) {
        onFirstUserGesture();
    }
    // 焦点恢复事件可能被最小化/还原/全屏切换吞掉：键盘/鼠标真实活动只有前台窗口能收到，
    // 作为第二路恢复信号（手柄与触屏在后台也可能有输入，故不参与判定）。
    if (input.kbmActivitySeq !== lastKbmActivitySeq) {
        lastKbmActivitySeq = input.kbmActivitySeq;
        if (!windowFocused) {
            windowFocused = true;
            syncPowerMode();
        }
    }
    // 音频挂起看门狗：窗口已在前台却仍处于挂起态（漏了 WindowFocusGained 等事件）→ 强制恢复，
    // 杜绝挂起态粘连造成的永久静音；恢复前先同步暂停态，防止暂停回焦 BGM 满音量爆冲。
    if (fe !== undefined && windowFocused && fe.audio.isAppSuspended()) {
        const pausedNow = play !== undefined && play.paused && fe.screen === "play";
        fe.audio.setPaused(pausedNow);
        fe.audio.setAppSuspended(false);
        fe.audio.diagEvent("watchdog-resume");
    }
    if (pendingWinSizeSaveTimer > 0) {
        pendingWinSizeSaveTimer -= frameDt;
        if (pendingWinSizeSaveTimer <= 0 && isDesktopNative()) {
            try {
                if (!App.fullScreen) {
                    const ws = App.winSize;
                    if (ws.width >= 640 && ws.height >= 360) {
                        input.settings.winWidth = Math.round(ws.width);
                        input.settings.winHeight = Math.round(ws.height);
                        saveControlSettings(input.settings);
                    }
                }
            } catch {
                // ignore
            }
        }
    }
    if (input.muteTogglePressed && fe !== undefined) {
        input.muteTogglePressed = false;
        const muted = fe.audio.toggleAllMuted();
        input.settings.muted = muted;
        saveControlSettings(input.settings);
    }
    if (input.fullscreenTogglePressed) {
        input.fullscreenTogglePressed = false;
        toggleFullscreen();
    }
    syncPowerMode();
    if (!startupNoticeShown && fe !== undefined && fe.screen === "title") {
        startupNoticeShown = true;
        const rel = getReleaseConfig();
        if (saveStorageReadonly) {
            fe.showToast("本机无法写入存档：进度不会保存，请检查磁盘空间或目录权限", 5.0);
        } else if (rel !== undefined && rel.saveFallbackReason === "readonly") {
            fe.showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5);
        } else if (rel !== undefined && rel.migratedFrom !== undefined && rel.migratedFrom !== "") {
            fe.showToast("已自动迁移旧存档至 saves 目录", 3.5);
        } else if (profileStatus === "corrupt" || profileStatus === "unsupported") {
            fe.showToast(
                (profileStatus === "unsupported" ? "主档案版本不兼容" : "主档案损坏")
                    + "（已隔离备份" + (profileBackup !== "" ? "：" + profileBackup : "") + "，可在游戏设置中清除数据重开）",
                5.0,
            );
        } else if (pendingWindowClampToast !== "") {
            fe.showToast(pendingWindowClampToast, 3.5);
            pendingWindowClampToast = "";
        }
    } else if (pendingWindowClampToast !== "" && fe !== undefined && fe.screen === "title" && fe.getToastText() === "") {
        fe.showToast(pendingWindowClampToast, 3.5);
        pendingWindowClampToast = "";
    }
    if (input.artifactTogglePressed) {
        input.artifactTogglePressed = false;
        if (fe?.screen === "play" && play !== undefined && !play.paused && !play.escortFailed
            && !play.talentModalActive && !fe.roguelikeUi.isLedgerOpen()) {
            play.toggleArtifactWeapon();
        }
    }
    if (input.bottleCanceled && play !== undefined) {
        input.bottleCanceled = false;
        play.cancelBottleAim(input);
    }

    if (fe !== undefined && fe.screen === "play" && play !== undefined && !play.paused
        && !play.craftBench.active && !play.reloadOpen && !play.escortFailed && play.getStoryTalentOffers().length > 0
        && input.pickRoom >= 1 && input.pickRoom <= 3) {
        if (fe.canPickStoryTalent(play)) {
            play.chooseTalent(input.pickRoom - 1);
        }
    }
    input.pickRoom = 0;
    tickFrontend(frameDt);
    renderTouchOverlay();
}

/** 把当前 Play 实例挂到 package.loaded，供 Lua 回放/验收读真实运行态。 */
function registerPlay(): void {
    const reg = (globalThis as unknown as { package: { loaded: Record<string, unknown> } }).package.loaded;
    reg["watch.play"] = play;
    reg["watch.room"] = ROOMS[current].key;
}

/** 试玩模式下按当前房间建运行时；切房间时重建。 */
function ensurePlay(resume?: { checkpoint: number }): void {
    // 正式剧情：整局只有一份跨房状态，血量、过门锁线与演出快照都在里面。
    // 重试与切房都重建 Play，但不再满血重算。
    if (storyRun === undefined) {
        storyRun = createRun(20261124, "debug", profile);
    }
    finishedAutosaveRetryAt = 0;
    play = new Play(ROOMS[current], resume, storyRun);
    registerPlay();
    clock.reset();
    if (fe !== undefined) {
        fe.bindPlay(play, stageVp.stageW, stageVp.stageH);
    }
}

/** 处理后端 wantRoom 切房、男主线护送倒地/重开回第一段以及片尾重开。 */
function applyRoomTransition(p: Play): boolean {
    if (p.wantRoom === "") {
        return false;
    }
    const key = p.wantRoom;
    p.wantRoom = "";
    // 章节直达试玩博物馆结束时优雅返回选章页，不把玩家丢进旧独立序章；
    // 正式局离馆回柜边则优先接回无缝第一幕 city_night（保留 museumReturn 站回柜边等待递腰牌）。
    if (p.room.key === "museum" && key === "prologue" && !p.restartStory) {
        if (storyRun?.source === "chapter") {
            flushProfile();
            if (fe !== undefined) {
                fe.audio.stopRoomTransient();
                fe.menus.setArchiveState(profile);
                fe.menus.refreshSaveSlots();
                fe.menus.openChapters(roomIndexByKey("museum"));
                fe.screen = "chapters";
                fe.showToast("番外 · 博物馆西厅观展结束", 2.2);
            }
            input?.clearTransient(true);
            clock.reset();
            return true;
        }
    }
    const resolvedKey = (p.room.key === "museum" && key === "prologue" && !p.restartStory
        && storyRun?.source === "official" && roomIndexByKey("city_night") >= 0)
        ? "city_night"
        : key;
    const idx = roomIndexByKey(resolvedKey);
    if (idx < 0) {
        return false;
    }
    // 换实例前先取走旧队列，再接到新实例队首；前端下一帧仍能拿到切房这一条 roomChange。
    // adoptEvents 会丢掉旧房间的 knock，避免跨出口同拍按 E 时在新房重播旧房敲声。
    // 切房同拍：旧实例的档案变化先落盘；失败则留 profileDirty，由后续帧重试。
    const profileSaved = flushProfile();
    if (p.restartStory && storyRun?.source === "official" && !clearSessionForRestart(profileSaved)) {
        p.restartStory = false;
        if (fe !== undefined) {
            fe.menus.openEpilogue(p.storyRoute === "soldier" ? "reunion" : "lamp", profile.childCleared && profile.soldierCleared);
            fe.screen = "epilogue";
        }
        input?.clearTransient(true);
        return true;
    }
    const leaving = p.drainEvents();
    if (p.restartStory) {
        const nextSource = storyRun?.source ?? "debug";
        const nextSeed = nextSource === "official" ? randomRunSeed() : 20261124;
        storyRun = createRun(nextSeed, nextSource, profile);
    } else if (key === "gate" && (p.room.key === "c2-granary" || p.room.key === "checkpoint") && storyRun !== undefined) {
        // 共通线尾进入城门守点时以满血起手，避免 C2 战损无提示锁死男主线 80% 门槛。
        storyRun.story.hp = storyRun.story.maxHp;
    }
    const fromCityGateToXiaoman = p.room.key === "city_night" && key === "xiaoman_journey";
    const handoffDepth = p.player.depth;
    current = idx;
    trimUnusedCache();
    ensurePlay();
    const fresh = play;
    if (fresh !== undefined) {
        if (fromCityGateToXiaoman) {
            // 从北城门外 gate-walk (doorX + 130) 无缝踏上 xiaoman_journey 木栈道对应位置，保留纵深与面朝，零视觉跳变。
            fresh.placeActorSafely(fresh.player, XIAOMAN_WORLD.gateDoorX + 130, 0, handoffDepth);
            fresh.player.facing = 1;
            fresh.cam.x = fresh.player.x;
            fresh.cam.y = fresh.player.y + 46;
            fe?.cam.snap(fresh, stageVp.stageW, stageVp.stageH);
        }
        if (p.restartStory && (ROOMS[current].key === "prologue" || ROOMS[current].key === "city_night") && storyRun?.source === "official") {
            fresh.phase = "prologue-wake";
        }
        fresh.adoptEvents(leaving);
    }
    if (!p.restartStory) {
        saveCurrentSession();
    }
    clock.reset();
    return true;
}

function tickFrontend(frameDt: number): void {
    if (fe === undefined || input === undefined) {
        return;
    }

    // 1. 序幕 / 标题 / 章节直达 / 操作图鉴
    if (fe.screen !== "play") {
        const retryCleanup = (finishedAutosaveRetryAt ?? 0) > 0;
        const resumeCleanup = profilePending() ? flushProfileOnFrame() : retryCleanup;
        if (resumeCleanup && play !== undefined) {
            clearFinishedAutosave(play);
        }
        const act = fe.renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH);
        input.consumeEdges();
        if (act.type === "splashDone") {
            fe.menus.resetInput();
            fe.screen = "title";
        } else if (act.type === "continue") {
            if (continueOfficialStory() === undefined) {
                fe.showToast("读取存档失败", 2.2);
            }
        } else if (act.type === "start" || act.type === "replayStory") {
            if (clearSessionForRestart()) enterPlayRoom(officialStartIndex(), "official", true);
        } else if (act.type === "startTutorial") {
            startTutorialStage();
        } else if (act.type === "jump" && act.roomIndex !== undefined) {
            if (play?.sessionDirty && !act.discardUnsaved && canSaveSession() && !saveCurrentSession()) {
                fe.menus.confirmUnsavedExit(act);
            } else {
                enterPlayRoom(act.roomIndex, "chapter", false, undefined, act.route, act.gatePreset, act.zoneIdx);
            }
        } else if (act.type === "openChapters") {
            fe.menus.setArchiveState(profile);
            fe.menus.refreshSaveSlots();
            fe.menus.openChapters();
            fe.screen = "chapters";
        } else if (act.type === "openControls") {
            fe.menus.resetInput();
            fe.screen = "controls";
        } else if (act.type === "openSaves") {
            fe.menus.openSaves(false);
            fe.screen = "saves";
        } else if (act.type === "openSettings") {
            fe.menus.openSettings();
            fe.screen = "settings";
        } else if (act.type === "loadSlot" && act.slot !== undefined) {
            if (loadOfficialSlot(act.slot) !== undefined) {
                fe.showToast("已读取" + slotDisplayName(act.slot), 2.0);
            } else {
                fe.showToast("读取存档失败", 2.2);
            }
        } else if (act.type === "deleteSlot" && act.slot !== undefined) {
            deleteSaveSlotById(act.slot);
        } else if (act.type === "openHistory") {
            fe.menus.openHistory(true);
            fe.screen = "history";
        } else if (act.type === "backEpilogue") {
            fe.menus.resetInput();
            fe.screen = "epilogue";
        } else if (act.type === "backTitle") {
            fe.menus.resetInput();
            fe.screen = "title";
        } else if (act.type === "backPause") {
            fe.menus.resetInput();
            fe.screen = "play";
        } else if (act.type === "quit") {
            quitGame();
        }
        return;
    }

    // 2. 局内试玩
    if (play === undefined) {
        ensurePlay();
    }
    if (play === undefined) {
        return;
    }
    const p = play;

    p.aimX = input.mx;
    p.aimY = input.my;

    const zoneTap = input.touchZoneTap;
    if (zoneTap !== "ledger:toggle" && zoneTap !== "talent:toggle") input.touchZoneTap = "";

    // 竖屏/横屏扩展触控热区：随身战备、换弹盘底条、工台下屏卡面与行军札记合卷
    if (!p.paused && zoneTap !== "") {
        if (zoneTap === "tactical:use") {
            p.useTacticalItem();
            input.fire.pressed = false;
        } else if (zoneTap === "reload:reset" && p.reloadOpen) {
            fe.contract.submitIntent(p, { kind: "reloadTapNode", node: 0 });
        } else if (zoneTap === "reload:cancel" && p.reloadOpen) {
            fe.contract.submitIntent(p, { kind: "reloadCancel" });
        } else if (zoneTap === "reload:ammo" && p.reloadOpen) {
            fe.contract.submitIntent(p, { kind: "reloadUseAmmo" });
        } else if (zoneTap === "ledger:close" && fe.roguelikeUi.isLedgerOpen()) {
            fe.roguelikeUi.closeLedger();
            fe.audio.playUi("ui:ledger_close", "assets/audio/ui/pause_close.ogg", 0.54, 0.08);
        } else if (zoneTap === "craft:close" && p.craftBench.active) {
            fe.contract.submitIntent(p, { kind: "craftClose" });
        } else if (zoneTap === "craft:confirm" && p.craftBench.active) {
            fe.confirmCraftBenchFromTouch(p);
        } else if (zoneTap.indexOf("craft:card:") === 0 && p.craftBench.active) {
            const cIdx = parseInt(zoneTap.slice(11), 10);
            if (cIdx >= 0) {
                fe.selectCraftBenchCardFromTouch(p, cIdx);
            }
        } else if (zoneTap === "tutorial:reset" && p.room.key === "tutorial") {
            p.tutorialDirector?.resetStep(p);
            fe.cam.snap(p, stageVp.stageW, stageVp.stageH);
            input.fire.pressed = false;
        } else if (zoneTap === "tutorial:skip" && p.room.key === "tutorial") {
            p.tutorialDirector?.skipStep(p);
            fe.cam.snap(p, stageVp.stageW, stageVp.stageH);
            input.fire.pressed = false;
        } else if (zoneTap === "jit:dismiss") {
            const jitKind = fe.jitTip.activeKind;
            if (jitKind === "reload" && !input.settings.reloadTipSeen) {
                input.settings.reloadTipSeen = true;
                saveControlSettings(input.settings);
            } else if (jitKind === "craft" && !input.settings.craftTipSeen) {
                input.settings.craftTipSeen = true;
                saveControlSettings(input.settings);
            }
            fe.jitTip.dismiss();
            input.fire.pressed = false;
        }
    }

    // 男主线肉鸽护送倒地：轮回小结页（折戟山道 → 重整再赴 / 返回标题）
    if (!p.paused && p.escortFailed) {
        let deathAction: "retry" | "title" | "" = "";
        if (zoneTap === "escort:retry" && p.escortFailedTicks >= 12) {
            deathAction = "retry";
        } else if (zoneTap === "escort:title") {
            deathAction = "title";
        } else {
            if (input.navLeft || input.navPrevTab) {
                fe.roguelikeUi.deathSelected = 0;
            } else if (input.navRight || input.navNextTab) {
                fe.roguelikeUi.deathSelected = 1;
            }
            if (input.pause.pressed || input.navBack) {
                deathAction = "title";
            } else if (p.escortFailedTicks >= 24 && (input.retry.pressed || input.retryTapPressed)) {
                deathAction = "retry";
            } else if (p.escortFailedTicks >= 24 && input.navConfirm) {
                deathAction = fe.roguelikeUi.deathSelected === 0 ? "retry" : "title";
            } else if (p.escortFailedTicks >= 12
                && (input.uiPressed || (input.inputMode !== "gamepad" && input.fire.pressed))) {
                deathAction = fe.tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH);
            }
        }
        if (deathAction === "retry") {
            input.consumeEdges();
            p.confirmEscortRestart();
            applyRoomTransition(p);
            return;
        }
        if (deathAction === "title") {
            input.consumeEdges();
            fe.audio.stopRoomTransient();
            fe.menus.resetInput();
            fe.screen = "title";
            input.clearTransient(true);
            return;
        }
        input.pause.pressed = false;
        input.retry.pressed = false;
        input.fire.pressed = false;
    }

    if (!p.paused && fe.isMuseumExhibitOpen()) {
        if (input.pause.pressed) {
            fe.closeMuseumExhibit();
            input.consumeEdges();
            return;
        }
        clock.reset();
        fe.renderPlay(frameDt, p, input, stageVp.stageW, stageVp.stageH);
        input.consumeEdges();
        return;
    }

    if (!p.paused && fe.roguelikeUi.isLedgerOpen()) {
        clock.reset();
        fe.renderPlay(frameDt, p, input, stageVp.stageW, stageVp.stageH);
        input.consumeEdges();
        return;
    }

    const offers = p.getStoryTalentOffers();
    if (fe.canPickStoryTalent(p) && offers.length > 0) {
        if (fe.hud.talentSelected >= offers.length) {
            fe.hud.talentSelected = 0;
        }
        if (zoneTap.indexOf("talent:") === 0) {
            const idx = parseInt(zoneTap.slice(7), 10);
            if (idx >= 0 && idx < offers.length && p.chooseTalent(idx)) {
                fe.hud.talentSelected = idx;
                input.fire.pressed = false;
            }
        } else {
            const navDelta = p.talentModalActive
                ? ((input.navRight || input.navNextTab ? 1 : 0) - (input.navLeft || input.navPrevTab ? 1 : 0))
                : 0;
            const totalDelta = navDelta !== 0 ? navDelta : input.talentDelta;
            if (totalDelta !== 0) {
                fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + offers.length) % offers.length;
                input.talentDelta = 0;
            }
            if (input.talentConfirm || (p.talentModalActive && input.navConfirm)) {
                p.chooseTalent(fe.hud.talentSelected);
                input.talentConfirm = false;
                input.fire.pressed = false;
            } else if ((input.uiPressed || (input.inputMode !== "gamepad" && input.fire.pressed))
                && fe.tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH)) {
                input.fire.pressed = false;
            }
        }
    }

    // 北塔尾声满 8 秒读完后，按确认键（E / 左键 / 手柄确认 / 触屏）收页进入片尾落款与史话入口
    if (!p.paused && (p.room.key === "tower" || p.room.key === "xiaoman_journey") && p.phase === "tower-end") {
        if (input.navConfirm) {
            input.interact.pressed = true;
        }
        const towerMouseContinue = input.inputMode !== "gamepad" && (input.uiPressed || input.fire.pressed);
        if (p.towerEndReady() && (input.interact.pressed || input.retry.pressed || input.retryTapPressed || towerMouseContinue)) {
            const profileSaved = flushProfile();
            if (profileSaved) clearFinishedAutosave(p);
            fe.audio.stopRoomTransient();
            fe.menus.openEpilogue(
                p.storyRoute === "soldier" ? "reunion" : "lamp",
                profile.childCleared && profile.soldierCleared,
            );
            fe.screen = "epilogue";
            input.clearTransient(true);
            input.consumeEdges();
            return;
        }
    }

    if (!p.paused && p.craftBench.active && input.pause.pressed) {
        p.closeCraftBench();
        input.consumeEdges();
        return;
    }
    if (!p.paused && !p.escortFailed && fe.tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH)) {
        input.pause.pressed = true;
        input.fire.pressed = false;
        input.fire.held = false;
        input.uiPressed = false;
    }
    if (!p.paused && !p.escortFailed && input.pause.pressed) {
        p.paused = true;
        p.cancelBottleAim(input);
        saveCurrentSession();
        fe.menus.openPause();
        fe.audio.playUi("ui:pause_open", "assets/audio/ui/pause_open.ogg", 0.68, 0.08);
        input.clearTransient(true);
        input.consumeEdges();
    }

    if (p.paused) {
        // 菜单独占这一帧的输入。恢复时从下一帧开始推进游戏。
        clock.reset();
        const pauseAct = fe.renderPlay(frameDt, p, input, stageVp.stageW, stageVp.stageH);
        input.consumeEdges();
        if (pauseAct.type === "resume") {
            p.paused = false;
        } else if (pauseAct.type === "tutorialResetStep") {
            p.paused = false;
            p.tutorialDirector?.resetStep(p);
            fe.cam.snap(p, stageVp.stageW, stageVp.stageH);
        } else if (pauseAct.type === "tutorialSkipStep") {
            p.paused = false;
            p.tutorialDirector?.skipStep(p);
            fe.cam.snap(p, stageVp.stageW, stageVp.stageH);
        } else if (pauseAct.type === "retry") {
            if (p.run.source === "official" && p.storyRoute === "soldier" && p.isEscortRoom()) {
                p.restartEscortRun();
                applyRoomTransition(p);
            } else {
                resetGateHpBeforeRetry(p);
                ensurePlay({ checkpoint: p.checkpoint });
            }
        } else if (pauseAct.type === "openChapters") {
            fe.audio.stopRoomTransient();
            fe.audio.setPaused(false);
            fe.menus.setArchiveState(profile);
            fe.menus.refreshSaveSlots();
            const activeZone = p.room.key === "city_night"
                ? p.cityZone
                : (p.room.key === "north_road"
                    ? ((p.player.x - p.ox) < 1900 ? 0 : ((p.player.x - p.ox) < 3600 ? 1 : 2))
                    : (p.room.key === "xiaoman_journey"
                        ? (p.player.x < XIAOMAN_WORLD.outsideEndX ? 0
                            : (p.player.x < XIAOMAN_WORLD.culvertX1 ? 1
                                : (p.player.x < XIAOMAN_WORLD.towerApproachX && p.phase.indexOf("tower-") !== 0 ? 2 : 3)))
                        : undefined));
            fe.menus.openChapters(current, p.storyRoute, activeZone);
            fe.screen = "chapters";
        } else if (pauseAct.type === "toggleFullscreen") {
            toggleFullscreen();
        } else if (pauseAct.type === "saveSlot" && pauseAct.slot !== undefined) {
            saveToManualSlot(pauseAct.slot);
        } else if (pauseAct.type === "loadSlot" && pauseAct.slot !== undefined) {
            if (loadOfficialSlot(pauseAct.slot) !== undefined) {
                fe.showToast("已读取" + slotDisplayName(pauseAct.slot), 2.0);
            } else {
                fe.showToast("读取存档失败", 2.2);
            }
        } else if (pauseAct.type === "deleteSlot" && pauseAct.slot !== undefined) {
            deleteSaveSlotById(pauseAct.slot);
        } else if (pauseAct.type === "quit" || pauseAct.type === "toTitle") {
            if (!pauseAct.discardUnsaved && canSaveSession() && !saveCurrentSession()) {
                fe.menus.confirmUnsavedExit(pauseAct);
            } else if (pauseAct.type === "quit") {
                quitGame(false);
            } else {
                fe.menus.refreshSaveSlots();
                fe.audio.stopRoomTransient();
                trimUnusedCache();
                fe.menus.resetInput();
                fe.screen = "title";
            }
        }
        return;
    }

    const inTowerEnding = (p.room.key === "tower" || p.room.key === "xiaoman_journey")
        && p.phase.indexOf("tower-") === 0 && p.phase !== "tower-wait";
    const inCutscene = isCutsceneBlockingPlay(p)
        || ((p.room.key === "prologue" || p.room.key === "city_night") && p.phase === "prologue-escape")
        || ((p.room.key === "gate" || p.room.key === "city_night") && p.phase === "gate-wait");
    if (input.retry.pressed && !inTowerEnding && !inCutscene && !p.craftBench.active && !p.reloadOpen && !p.escortFailed && !p.talentModalActive && !p.isStoryDialogActive()) {
        input.consumeEdges();
        if (p.room.key === "tutorial") {
            p.tutorialDirector?.resetStep(p);
            fe.cam.snap(p, stageVp.stageW, stageVp.stageH);
        } else if (p.run.source === "official" && p.storyRoute === "soldier" && p.isEscortRoom() && p.room.key !== "north_road") {
            // 正式男主线肉鸽关闭单段 S/L：重开推进轮次派生新种子回第一段
            p.restartEscortRun();
            applyRoomTransition(p);
        } else {
            // 非肉鸽段落或调试/章节模式：重试保留检查点，并重新绑定前端相机与运行态验收钩子。
            resetGateHpBeforeRetry(p);
            ensurePlay({ checkpoint: p.checkpoint });
        }
        return;
    }

    const worldPromptClick = fe.tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH);
    if (worldPromptClick === "tap") {
        input.interact.pressed = true;
        input.interact.held = true;
        input.frameInteractPressed = true;
        input.fire.pressed = false;
        input.fire.held = false;
    } else if (worldPromptClick === "hold") {
        if (input.uiPressed || input.fire.pressed) {
            input.interact.pressed = true;
            input.frameInteractPressed = true;
        }
        input.interact.held = true;
        input.fire.pressed = false;
        input.fire.held = false;
    }

    const tutorialDoneModal = p.room.key === "tutorial" && p.tutorialGuide?.completed === true;
    const steps = tutorialDoneModal ? 0 : clock.advance(frameDt);
    let i = 0;
    for (i = 0; i < steps; i++) {
        input.beginStep(i === 0);
        p.update(STEP, input);
        input.endStep();
        if (p.wantRoom !== "") {
            break;
        }
    }

    // 切场由后端 wantRoom 触发，前端无缝接管
    if (applyRoomTransition(p)) {
        return;
    }

    // 档案变化（正式通关、井口取器）在下一个渲染帧落盘；写失败保留旧文件，下次再试。
    const profileSaved = flushProfileOnFrame();
    if (p.run.source === "official" && !p.paused && !p.run.finished) {
        runPlaySeconds += Math.min(0.1, Math.max(0, frameDt));
        autosaveTimer += Math.min(0.1, Math.max(0, frameDt));
        if (autosaveCooldown > 0) {
            autosaveCooldown = Math.max(0, autosaveCooldown - frameDt);
        }
    }
    if (p.run.finished) {
        if (profileSaved) clearFinishedAutosave(p);
    } else if (p.sessionDirty) {
        if (appClock >= autosaveRetryAt) saveCurrentSession();
    } else if (canSaveSession() && autosaveCooldown <= 0) {
        const sig = sessionMilestoneSignature(p);
        if (lastAutosaveSig === "") {
            lastAutosaveSig = sig;
        } else if (sig !== lastAutosaveSig || autosaveTimer >= 20.0) {
            saveCurrentSession();
        }
    }
    const playAct = fe.renderPlay(frameDt, p, input, stageVp.stageW, stageVp.stageH);
    if (playAct.type === "tutorialResetStep") {
        p.tutorialDirector?.resetStep(p);
        fe.cam.snap(p, stageVp.stageW, stageVp.stageH);
    } else if (playAct.type === "tutorialSkipStep") {
        p.tutorialDirector?.skipStep(p);
        fe.cam.snap(p, stageVp.stageW, stageVp.stageH);
    } else if (playAct.type === "start") {
        input.clearTransient(true);
        if (clearSessionForRestart()) enterPlayRoom(officialStartIndex(), "official", true);
    } else if (playAct.type === "toTitle") {
        fe.menus.refreshSaveSlots();
        fe.audio.stopRoomTransient();
        trimUnusedCache();
        fe.menus.resetInput();
        fe.screen = "title";
        input.clearTransient(true);
    }
}
