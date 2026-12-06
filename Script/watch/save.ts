/**
 * 玩家档案的本地持久化。
 *
 * 档案只记跨局结果（两种通关、神器、博物馆进度），与 RunState 的局内状态分开。
 *
 * 三端统一布局（相对 `Content.writablePath`；物理落点由引擎决定：
 * Windows 便携包 `<游戏根>/saves/`、Android 应用私有目录、Web 浏览器 IndexedDB 的 `/user`）：
 *   profile.sav          跨局档案
 *   autosave.sav         自动存档（另有 backups/autosave.sav.1..3 历史代）
 *   slots/slot_1..3.sav  三个手动槽
 *   settings.ini         设置（见 controls_config.ts）
 *   backups/             上一版 .prev、自动档历史代、损坏/重置隔离件
 * 旧版 `watch-save/` 布局（archive.txt / session.txt / slots / controls.txt）在启动时自动迁移；
 * 迁移失败或目录只读时仍可直接读取旧档，绝不因换布局丢进度。
 *
 * 替换策略：先写 `.tmp` → 校验 → 备份旧档到 `.prev`（**校验备份成功才继续**） →
 * 覆盖目标 → 回读校验；任一步失败都保留旧档与有效候选件，绝不先删唯一有效旧档。
 * 启动自愈顺序：目标缺失 → 完整 `.tmp` → 完整 `.prev` → 自动档历史代；
 * 目标损坏 → 完整 `.tmp`/`.prev`/历史代。
 * 所有破坏性动作（覆盖、删除、隔离）之前都先验证备份/恢复结果与内容。
 * 自动测试用 `setSaveFile` 指向隔离文件，损坏备份也按该路径派生，绝不碰玩家档案。
 */
import { Content } from "Dora";
import { roomIndexByKey } from "Script/watch/rooms";
import { MuseumPhase, RouteTag, StoryRoute, isMuseumPhase } from "Script/watch/run";

/** 当前写出的档案 schema 版本；新增可选字段保持 version=1（可平滑回退旧版），破坏性变更才递增并走 migrate* 升级。 */
export const PROFILE_VERSION = 1;
export const SESSION_VERSION = 1;
/** @deprecated 兼容旧脚本；等同 PROFILE_VERSION。 */
export const SAVE_VERSION = PROFILE_VERSION;

/** 旧版布局（只读迁移源，不再写入）。 */
export const SAVE_DIR = "watch-save";
export const SAVE_FILE = "watch-save/archive.txt";
export const LEGACY_SESSION_FILE = "watch-save/session.txt";
export const LEGACY_SETTINGS_FILE = "watch-save/controls.txt";

/** 三端统一布局。 */
export const PROFILE_FILE = "profile.sav";
export const AUTOSAVE_FILE = "autosave.sav";
/** @deprecated 兼容旧脚本；等同 PROFILE_FILE。 */
export const PORTABLE_PROFILE_FILE = PROFILE_FILE;
/** @deprecated 兼容旧脚本；等同 AUTOSAVE_FILE。 */
export const PORTABLE_AUTOSAVE_FILE = AUTOSAVE_FILE;
export const BACKUP_DIR = "backups";
export const SAVE_SLOT_COUNT = 3;
/** 自动档额外保留的历史代数（backups/autosave.sav.1..N）。 */
export const AUTOSAVE_HISTORY = 3;
export type SaveSlotId = "auto" | 1 | 2 | 3;

export interface SaveState {
    childCleared: boolean;
    soldierCleared: boolean;
    artifactOwned: boolean;
    museumPhase: MuseumPhase;
    museumSeen: boolean;
}

export type LoadStatus = "ok" | "missing" | "corrupt" | "unsupported";
/** 恢复建议：keep=按档案继续；reset=旧档已隔离、可开新档；none=无档可管。 */
export type RecoveryAction = "keep" | "reset" | "none";

export interface LoadResult {
    state: SaveState;
    status: LoadStatus;
    detail: string;
    /** 本次读取是否**成功**用候选件恢复过目标（失败不置 true）。 */
    recovered: boolean;
    /** 损坏/未知版本原件的备份路径；没有则为空串。 */
    backup: string;
    action: RecoveryAction;
}

/** 文件操作层：默认直接走引擎 `Content`；测试可注入返回 false 的 copy/save，覆盖真实失败分支。 */
export interface FileOps {
    exist(path: string): boolean;
    load(path: string): string | undefined;
    save(path: string, text: string): boolean;
    copy(from: string, to: string): boolean;
    remove(path: string): boolean;
    isdir(path: string): boolean;
    mkdir(path: string): boolean;
}

const contentOps: FileOps = {
    exist: (path: string): boolean => Content.exist(path),
    load: (path: string): string | undefined => Content.load(path),
    save: (path: string, text: string): boolean => Content.save(path, text),
    copy: (from: string, to: string): boolean => Content.copy(from, to),
    remove: (path: string): boolean => Content.remove(path),
    isdir: (path: string): boolean => Content.isdir(path),
    mkdir: (path: string): boolean => Content.mkdir(path),
};

let ops: FileOps = contentOps;

/** 测试注入文件操作层；传 undefined 恢复引擎默认。正式入口不调用。 */
export function setFileOpsForTest(next: FileOps | undefined): void {
    ops = next === undefined ? contentOps : next;
}

/** 故障注入：只给隔离测试用，正式入口永远是空串。 */
export type SaveFault = "" | "write" | "verify" | "replace";
let fault: SaveFault = "";

export function setSaveFault(value: SaveFault): void {
    fault = value;
}

let customSaveFile = "";
/** 跨 Play 实例的待落盘档案：携带目标路径，切换档案后不会写错档。 */
let pending: { state: SaveState; file: string } | undefined = undefined;

function effectiveSaveFile(): string {
    if (customSaveFile !== "") {
        return customSaveFile;
    }
    return PROFILE_FILE;
}

/** 正式档案（非测试隔离路径）才使用 backups/ 与旧布局迁移。 */
function isManagedProfile(): boolean {
    return customSaveFile === "";
}

/** 引擎的 `exist/load/copy/remove` 只认绝对路径；兼容 Unix `/` 与 Windows 盘符 `C:\...`。 */
function absPath(path: string): string {
    if (path.length > 0 && (path.charAt(0) === "/" || path.charAt(0) === "\\")) {
        return path;
    }
    if (path.length >= 2 && path.charAt(1) === ":") {
        return path;
    }
    const base = Content.writablePath;
    const sep = base.indexOf("\\") >= 0 && base.indexOf("/") < 0 ? "\\" : "/";
    const norm = sep === "\\" ? path.split("/").join("\\") : path;
    const trimmed = (base.endsWith("/") || base.endsWith("\\")) ? base.slice(0, -1) : base;
    return trimmed + sep + norm;
}

function baseNameOf(path: string): string {
    let i = path.length - 1;
    for (; i >= 0; i--) {
        const ch = path.charAt(i);
        if (ch === "/" || ch === "\\") {
            return path.substring(i + 1);
        }
    }
    return path;
}

function ensureDir(dir: string): void {
    if (dir !== "" && !ops.isdir(dir)) {
        ops.mkdir(dir);
    }
}

function prevPathFor(target: string, useBackupsDir: boolean): string {
    if (useBackupsDir) {
        return absPath(BACKUP_DIR + "/" + baseNameOf(target) + ".prev");
    }
    return target + ".prev";
}

/** 自动档历史代路径（backups/autosave.sav.1 = 最近一代）。 */
function historyPathFor(target: string, generation: number): string {
    return absPath(BACKUP_DIR + "/" + baseNameOf(target) + "." + generation);
}

// ==================== 三端统一布局：旧版迁移与写权限探测 ====================

interface LegacyImportSpec {
    /** 旧版相对路径（相对 writablePath）。 */
    legacy: string;
    /** 统一布局相对路径。 */
    canonical: string;
    /** 旧版是否有 .prev 恢复件。 */
    hasPrev: boolean;
    /** 进度文件按存在即有效；设置文件要求非空。 */
    progress: boolean;
}

function legacyImportSpecs(): LegacyImportSpec[] {
    const specs: LegacyImportSpec[] = [
        { legacy: SAVE_FILE, canonical: PROFILE_FILE, hasPrev: true, progress: true },
        { legacy: LEGACY_SESSION_FILE, canonical: AUTOSAVE_FILE, hasPrev: true, progress: true },
        { legacy: LEGACY_SETTINGS_FILE, canonical: "settings.ini", hasPrev: false, progress: false },
    ];
    let slot = 1;
    for (; slot <= SAVE_SLOT_COUNT; slot++) {
        specs.push({
            legacy: "watch-save/slots/slot_" + slot + ".sav",
            canonical: "slots/slot_" + slot + ".sav",
            hasPrev: true,
            progress: true,
        });
    }
    return specs;
}

function fileHasData(path: string, progress: boolean): boolean {
    if (!ops.exist(path) || ops.isdir(path)) {
        return false;
    }
    if (progress) {
        return true;
    }
    const raw = ops.load(path);
    if (raw === undefined) {
        return false;
    }
    const text = normalize(raw);
    let i = 0;
    for (; i < text.length; i++) {
        const ch = text.charAt(i);
        if (ch !== " " && ch !== "\n" && ch !== "\r" && ch !== "\t") {
            return true;
        }
    }
    return false;
}

function legacyImportDone(canonicalRel: string): boolean {
    const marker = absPath(BACKUP_DIR + "/" + baseNameOf(canonicalRel) + ".legacy-imported");
    return ops.exist(marker) && ops.load(marker) === "done";
}

/**
 * 把一个旧布局文件（主件/临时件/上一版）复制到统一布局。
 * 只在目标尚未被统一布局占用时写入；复制后回读一致才算成功。
 * 旧件缺失或目标已被占用都属正常，不视为失败。
 */
function migrateLegacyFile(spec: LegacyImportSpec): boolean {
    if (legacyImportDone(spec.canonical)) {
        return true;
    }
    const dest = absPath(spec.canonical);
    const destTmp = dest + ".tmp";
    const destPrev = prevPathFor(dest, true);
    const legacyMain = absPath(spec.legacy);
    const legacyTmp = legacyMain + ".tmp";
    const legacyPrev = legacyMain + ".prev";
    // 统一布局的恢复候选已存在时，说明它才是更新的进度，不要用旧布局覆盖。
    const pendingRecovery = !fileHasData(dest, spec.progress)
        && (fileHasData(destTmp, spec.progress) || fileHasData(destPrev, spec.progress));
    const pairs: { src: string; dst: string; isMain: boolean }[] = [
        { src: legacyMain, dst: dest, isMain: true },
        { src: legacyTmp, dst: destTmp, isMain: false },
    ];
    if (spec.hasPrev) {
        pairs.push({ src: legacyPrev, dst: destPrev, isMain: false });
    }
    let found = false;
    let i = 0;
    for (i = 0; i < pairs.length; i++) {
        const pair = pairs[i];
        if (!fileHasData(pair.src, spec.progress)) {
            continue;
        }
        found = true;
        if (pendingRecovery && pair.isMain) {
            continue;
        }
        if (fileHasData(pair.dst, spec.progress)) {
            continue;
        }
        ensureDir(dirOf(pair.dst));
        const original = ops.load(pair.src);
        if (original === undefined) {
            return false;
        }
        const stage = pair.dst + ".importing";
        if (!ops.copy(pair.src, stage) || ops.load(stage) !== original) {
            ops.remove(stage);
            return false;
        }
        if (!ops.copy(stage, pair.dst) || ops.load(pair.dst) !== original) {
            ops.remove(stage);
            ops.remove(pair.dst);
            return false;
        }
        ops.remove(stage);
    }
    if (!found) {
        return true;
    }
    ensureDir(absPath(BACKUP_DIR));
    return ops.save(absPath(BACKUP_DIR + "/" + baseNameOf(spec.canonical) + ".legacy-imported"), "done");
}

let layoutReadyRoot = "";

/** 启动时调用一次：建备份目录并把旧版 watch-save/ 进度迁移到统一布局（切目录或失败时自动重试）。 */
export function ensureSaveLayout(): void {
    if (customSaveFile !== "" || customSessionFile !== "") {
        return;
    }
    const root = Content.writablePath;
    if (layoutReadyRoot === root) {
        return;
    }
    layoutReadyRoot = root;
    ensureDir(absPath(BACKUP_DIR));
    const specs = legacyImportSpecs();
    let i = 0;
    for (i = 0; i < specs.length; i++) {
        // 单个文件迁移失败不阻塞其余文件；下次启动会重试。
        migrateLegacyFile(specs[i]);
    }
}

/** 只给回归脚本用：强制再跑一次旧布局迁移。 */
export function migrateLegacyLayoutForTest(): void {
    layoutReadyRoot = "";
    ensureSaveLayout();
}

/** 旧布局是否尚未迁移完成（迁移标记存在后不再复活玩家已删除的旧档）。 */
function legacyFallbackEnabled(canonicalRel: string): boolean {
    return customSaveFile === "" && customSessionFile === "" && !legacyImportDone(canonicalRel);
}

/** 旧布局候选恢复件（仅在迁移标记缺失且本次会话无法写入统一布局时启用）。 */
function legacyRecoveryCandidates(legacyRel: string, hasPrev: boolean, canonicalRel: string): string[] {
    if (!legacyFallbackEnabled(canonicalRel)) {
        return [];
    }
    const base = absPath(legacyRel);
    const out: string[] = [];
    if (ops.exist(base)) {
        out.push(base);
    }
    if (ops.exist(base + ".tmp")) {
        out.push(base + ".tmp");
    }
    if (hasPrev && ops.exist(base + ".prev")) {
        out.push(base + ".prev");
    }
    return out;
}

/**
 * 写权限探测：在可写根目录写一个小探针文件再回读删除。
 * Android / Web 没有发布引导脚本，靠这一探针在标题页尽早暴露只读或磁盘写满。
 */
export function probeSaveStorage(): boolean {
    const probe = absPath(".save-rw-probe.tmp");
    try {
        if (!ops.save(probe, "ok")) {
            return false;
        }
        const ok = ops.load(probe) === "ok";
        ops.remove(probe);
        return ok;
    } catch {
        return false;
    }
}

/** 存档根目录（给菜单/诊断显示用）。 */
export function saveRootPath(): string {
    return Content.writablePath;
}

/** 测试用：切到隔离档案文件；传空则回正式档案。写入时始终检查目标的实际版本。 */
export function setSaveFile(path: string): void {
    customSaveFile = path;
}

/** 登记一份待落盘档案（同拍切房、写失败都由调用方重新登记）。 */
export function markProfilePending(state: SaveState): void {
    pending = { state: state, file: effectiveSaveFile() };
}

export function profilePending(): boolean {
    return pending !== undefined;
}

/** 待落盘档案是否属于当前档案路径（切档后不应写错目标）。 */
export function pendingMatchesCurrent(): boolean {
    return pending !== undefined && pending.file === effectiveSaveFile();
}

/**
 * 把登记的档案落盘；成功才清登记，失败保留等下一帧重试。
 * 登记属于别的档案路径时不写、返回 false（调用方应显式丢弃或先切回）。
 */
export function flushProfile(): boolean {
    if (pending === undefined) {
        return true;
    }
    if (pending.file !== effectiveSaveFile()) {
        return false;
    }
    if (!saveSave(pending.state)) {
        return false;
    }
    pending = undefined;
    return true;
}

export function clearProfilePending(): void {
    pending = undefined;
}

export function getSaveFile(): string {
    return effectiveSaveFile();
}

export function savePath(): string {
    return absPath(effectiveSaveFile());
}

export function emptySave(): SaveState {
    return {
        childCleared: false,
        soldierCleared: false,
        artifactOwned: false,
        museumPhase: "locked",
        museumSeen: false,
    };
}

/** 一次解析整份键值档，兼容 Windows 换行，重复键沿用首项。 */
function readFields(text: string): Record<string, string | undefined> {
    const fields: Record<string, string | undefined> = {};
    for (const line of normalize(text).split("\n")) {
        const separator = line.indexOf("=");
        if (separator <= 0) continue;
        const key = line.substring(0, separator);
        if (fields[key] === undefined) fields[key] = line.substring(separator + 1);
    }
    return fields;
}

function intOf(text: string, fallback: number): number {
    if (text.length === 0) {
        return fallback;
    }
    let i = 0;
    let sign = 1;
    if (text.charAt(0) === "-") {
        sign = -1;
        i = 1;
    }
    let n = 0;
    let digits = 0;
    for (; i < text.length; i++) {
        const c = text.charCodeAt(i);
        if (c < 48 || c > 57) {
            return fallback;
        }
        n = n * 10 + (c - 48);
        digits += 1;
    }
    if (digits === 0) {
        return fallback;
    }
    return sign * n;
}

function formatSave(state: SaveState): string {
    return [
        "version=" + PROFILE_VERSION,
        "childCleared=" + (state.childCleared ? "true" : "false"),
        "soldierCleared=" + (state.soldierCleared ? "true" : "false"),
        "artifactOwned=" + (state.artifactOwned ? "true" : "false"),
        "museumPhase=" + state.museumPhase,
        "museumSeen=" + (state.museumSeen ? "true" : "false"),
        "",
    ].join("\n");
}

interface Parsed {
    ok: boolean;
    status: LoadStatus;
    reason: string;
    state: SaveState;
}

/**
 * 严格解析：版本行必须存在；高于 PROFILE_VERSION → unsupported（原件受保护、拒绝覆盖）；
 * 低于当前版本走同构迁移（目前 v1 与 v2 字段一致）；字段缺一或取值非法 → corrupt。
 */
function parseSave(text: string): Parsed {
    const bad: Parsed = { ok: false, status: "corrupt", reason: "", state: emptySave() };
    if (text.length === 0) {
        bad.reason = "档案为空";
        return bad;
    }
    const fields = readFields(text);
    const versionText = fields.version;
    if (versionText === undefined) {
        bad.reason = "缺少 version 行";
        return bad;
    }
    const version = intOf(versionText, -1);
    if (version < 0) {
        bad.reason = "version 不是十进制整数";
        return bad;
    }
    if (version > PROFILE_VERSION) {
        return {
            ok: false, status: "unsupported",
            reason: "版本 " + version + " 高于 " + PROFILE_VERSION, state: emptySave(),
        };
    }
    if (version < 1) {
        bad.reason = "version 非法 " + version;
        return bad;
    }
    // 未来如有破坏性字段变更并递增 PROFILE_VERSION，在此按 version 逐级迁移，不要把旧档判成损坏。
    const boolKeys = ["childCleared", "soldierCleared", "artifactOwned", "museumSeen"];
    const bools: boolean[] = [];
    let i = 0;
    for (i = 0; i < boolKeys.length; i++) {
        const value = fields[boolKeys[i]];
        if (value === undefined) {
            bad.reason = "缺少字段 " + boolKeys[i];
            return bad;
        }
        if (value !== "true" && value !== "false") {
            bad.reason = "字段 " + boolKeys[i] + " 不是布尔值";
            return bad;
        }
        bools.push(value === "true");
    }
    const phase = fields.museumPhase;
    if (phase === undefined) {
        bad.reason = "缺少字段 museumPhase";
        return bad;
    }
    if (!isMuseumPhase(phase)) {
        bad.reason = "museumPhase 不在枚举内";
        return bad;
    }
    return {
        ok: true,
        status: "ok",
        reason: version === PROFILE_VERSION ? "版本 " + version : ("已从版本 " + version + " 迁移"),
        state: {
            childCleared: bools[0],
            soldierCleared: bools[1],
            artifactOwned: bools[2],
            museumPhase: phase,
            museumSeen: bools[3],
        },
    };
}

function normalize(text: string): string {
    return text.split("\r\n").join("\n").split("\r").join("\n");
}

/** 两个文件内容是否一致（读不到就是不一致）。 */
function sameContent(a: string, b: string): boolean {
    const text = ops.load(a);
    return text !== undefined && matchesText(b, text);
}

function matchesText(path: string, expected: string): boolean {
    const actual = ops.load(path);
    return actual !== undefined && normalize(actual) === normalize(expected);
}

/** 相同原件复用已校验的隔离备份；不同内容按序号保留。复制失败不允许调用方清理原件。 */
function backupCorrupt(target: string, suffix: string, useBackupsDir: boolean): string {
    const original = ops.load(target);
    if (original === undefined) return "";
    const prefix = useBackupsDir ? absPath("backups/" + baseNameOf(target)) : target;
    for (let n = 1; n <= 9999; n++) {
        const candidate = prefix + suffix + (n === 1 ? "" : "." + n);
        if (!ops.exist(candidate)) {
            ensureDir(dirOf(candidate));
            return ops.copy(target, candidate) && ops.load(candidate) === original ? candidate : "";
        }
        if (ops.load(candidate) === original) return candidate;
    }
    return "";
}

/** 读文本；读不到按空串处理（解析会判 corrupt）。 */
function loadText(path: string): string {
    const text = ops.load(path);
    if (text === undefined) {
        return "";
    }
    return text;
}

type SaveParser = (text: string) => { status: LoadStatus };

/** 复制成功并回读一致后，才允许删除候选件或覆盖唯一的有效档。 */
function copyVerified(from: string, to: string): boolean {
    return ops.copy(from, to) && sameContent(from, to);
}

/** 复用恢复件路径前，先保留当前版本无法解释的进度。 */
function preserveUnrecognizedFile(path: string, parse: SaveParser, useBackups: boolean): boolean {
    if (!ops.exist(path)) return true;
    const text = ops.load(path);
    if (text === undefined) return false;
    const status = parse(text).status;
    if (status === "ok") return true;
    const suffix = status === "unsupported" ? ".unsupported" : ".corrupt";
    return backupCorrupt(path, suffix, useBackups) !== "";
}

function restoreFrom(candidate: string, target: string, keepCandidate: boolean, parse: SaveParser): boolean {
    if (!ops.exist(candidate) || parse(loadText(candidate)).status !== "ok") return false;
    ensureDir(dirOf(target));
    if (!copyVerified(candidate, target)) return false;
    if (!keepCandidate) ops.remove(candidate);
    return true;
}

interface RecoveryRead<T> {
    state: T | undefined;
    status: LoadStatus;
    detail: string;
    recovered: boolean;
    backup: string;
}

/** 主件缺失时仍可读取有效恢复件；只有主件确实重建成功才报告已修复。 */
function readRecoveryFiles<T>(
    target: string, candidates: string[],
    parse: (text: string) => { ok: boolean; state?: T; status: LoadStatus; reason: string }, missingDetail: string,
): RecoveryRead<T> {
    let status: LoadStatus = "missing";
    let detail = missingDetail;
    for (const path of candidates) {
        if (!ops.exist(path)) continue;
        const parsed = parse(loadText(path));
        if (parsed.ok && parsed.state !== undefined) {
            ensureDir(dirOf(target));
            const restored = copyVerified(path, target);
            // 只有本布局的临时候选被吸收后可删除；.prev / 旧布局恢复件一律保留。
            if (restored && path === target + ".tmp") ops.remove(path);
            detail = restored ? "已从恢复文件重建主存档" : "已读取恢复文件，未能重建主存档";
            return { state: parsed.state, status: "ok", detail, recovered: restored, backup: "" };
        }
        if (status === "missing") {
            status = parsed.status;
            detail = parsed.reason;
        }
    }
    return { state: undefined, status, detail, recovered: false, backup: "" };
}

/** 恢复候选的展示名（写进提示文案便于玩家与客服定位）。 */
function recoveryLabel(candidate: string): string {
    if (candidate.endsWith(".tmp")) return ".tmp";
    if (candidate.endsWith(".prev")) return ".prev";
    const tail = candidate.charAt(candidate.length - 1);
    if (candidate.indexOf(".") >= 0 && tail >= "0" && tail <= "9") return "自动档历史备份";
    return "旧版布局文件";
}

/**
 * 读取档案。
 * 自愈顺序：
 *   目标缺失 → 完整 `.tmp` → 完整 `.prev` → 旧版 watch-save/ 迁移候选；
 *   目标损坏 → 同上。
 * 损坏/未知版本先派生备份；普通写档按原件版本判断能否覆盖。
 */
export function loadSave(): LoadResult {
    ensureSaveLayout();
    const target = absPath(effectiveSaveFile());
    const useBackups = isManagedProfile();
    const tmp = target + ".tmp";
    const prev = prevPathFor(target, useBackups);
    const legacy = isManagedProfile() ? legacyRecoveryCandidates(SAVE_FILE, true, PROFILE_FILE) : [];
    const recoveryCandidates = [tmp, prev].concat(legacy);
    if (!ops.exist(target)) {
        const result = readRecoveryFiles<SaveState>(target, recoveryCandidates, parseSave, "无档案，按新档起局");
        const action = result.status === "ok" ? "keep" : (result.status === "missing" ? "none" : "reset");
        return { ...result, state: result.state ?? emptySave(), action };
    }

    const text = ops.load(target);
    const parsed = parseSave(text === undefined ? "" : text);
    if (parsed.ok) {
        // 目标已完整：只在 `.tmp` 与目标内容一致时才清掉，避免丢弃内容不同的候选。
        if (ops.exist(tmp) && sameContent(tmp, target)) {
            ops.remove(tmp);
        }
        return {
            state: parsed.state, status: "ok",
            detail: parsed.reason,
            recovered: false, backup: "", action: "keep",
        };
    }

    if (parsed.status === "corrupt") {
        const broken = backupCorrupt(target, ".corrupt", useBackups);
        if (broken !== "") {
            for (const candidate of recoveryCandidates) {
                if (!ops.exist(candidate)) {
                    continue;
                }
                const consume = candidate === tmp;
                if (!restoreFrom(candidate, target, !consume, parseSave)) {
                    continue;
                }
                return {
                    state: parseSave(loadText(target)).state,
                    status: "ok",
                    detail: "原档损坏（" + parsed.reason + "），已用" + recoveryLabel(candidate)
                        + " 恢复，损坏件备份为 " + broken,
                    recovered: true, backup: broken, action: "keep",
                };
            }
        }
        // 后备候选无效/复制失败：不动它们，如实返回损坏，不谎报 recovered。
        return {
            state: emptySave(), status: "corrupt",
            detail: "档案损坏（" + parsed.reason + "），原件保留"
                + (broken !== "" ? "，损坏件备份为 " + broken : "，备份失败（原件未动）"),
            recovered: false, backup: broken, action: "reset",
        };
    }

    const backup = backupCorrupt(target, ".unsupported", useBackups);
    return {
        state: emptySave(), status: "unsupported",
        detail: "档案版本不支持（" + parsed.reason + "），原件保留"
            + (backup !== "" ? "：" + backup : "，备份失败（原件未动）"),
        recovered: false, backup, action: "reset",
    };
}

/** 目标文件的目录部分；兼容 `/` 与 `\`，没有目录就写根。 */
function dirOf(path: string): string {
    let i = path.length - 1;
    for (; i >= 0; i--) {
        const ch = path.charAt(i);
        if (ch === "/" || ch === "\\") {
            return path.substring(0, i);
        }
    }
    return "";
}

/**
 * 写入档案：写 `.tmp` → 校验 → 备份旧档到 `.prev`（校验成功才继续）→ 覆盖目标 → 回读校验。
 * 失败语义：
 *   - 备份失败：不覆盖目标，清掉本次 `.tmp`（旧档完好），返回 false；
 *   - 覆盖失败：尝试从 `.prev` 回滚；`.tmp` 保留为最新候选，返回 false；
 *   - 校验失败：用 `.prev` 回滚；回滚失败则保留 `.tmp`，返回 false。
 * 未知版本原件（按路径保护）拒绝写入。
 */
export function saveSave(state: SaveState): boolean {
    return writeSaveFile(savePath(), formatSave(state), isManagedProfile(), parseSave, fault, false);
}

/**
 * 自动档写入成功后滚动历史代：backups/autosave.sav.1（最近一代）..N。
 * 只保留最近 AUTOSAVE_HISTORY 代；滚动失败不阻断本次保存（.prev 仍是最低保障）。
 */
function rotateAutosaveHistory(target: string): void {
    let generation = AUTOSAVE_HISTORY;
    if (ops.exist(historyPathFor(target, generation))) ops.remove(historyPathFor(target, generation));
    for (generation = AUTOSAVE_HISTORY - 1; generation >= 1; generation--) {
        const from = historyPathFor(target, generation);
        if (!ops.exist(from)) continue;
        const to = historyPathFor(target, generation + 1);
        if (!copyVerified(from, to)) continue;
        ops.remove(from);
    }
    const prev = prevPathFor(target, true);
    if (ops.exist(prev)) {
        ensureDir(absPath(BACKUP_DIR));
        if (copyVerified(prev, historyPathFor(target, 1))) {
            // .1 已通过回读校验承载最近一代备份，移除同内容 .prev 避免双份冗余与额外写盘。
            ops.remove(prev);
        }
    }
}

function writeSaveFile(
    target: string, text: string, useBackups: boolean, parse: SaveParser,
    failure: SaveFault = "", keepHistory: boolean = false,
): boolean {
    if (failure === "write") return false;
    ensureDir(dirOf(target));
    const tmp = target + ".tmp";
    const prev = prevPathFor(target, useBackups);
    let status: LoadStatus = "missing";
    if (ops.exist(target)) {
        const original = ops.load(target);
        if (original === undefined) return false;
        status = parse(original).status;
        if (status === "unsupported") return false;
        if (status === "corrupt" && backupCorrupt(target, ".corrupt", useBackups) === "") return false;
    }

    // 首次写入也可能发生在上次中断之后。先保住唯一的有效临时件，再复用它的路径。
    if (status !== "ok" && ops.exist(tmp)) {
        const candidate = ops.load(tmp);
        if (candidate === undefined) return false;
        const candidateStatus = parse(candidate).status;
        if (candidateStatus === "unsupported") return false;
        if (candidateStatus === "ok") {
            if (!copyVerified(tmp, target)) return false;
            status = "ok";
        }
    }
    // 可读主档可能与另一版本留下的恢复件并存。只检查即将被复用的路径。
    if (!preserveUnrecognizedFile(tmp, parse, useBackups)
        || (status === "ok" && !preserveUnrecognizedFile(prev, parse, useBackups))) return false;
    if (!ops.save(tmp, text) || !matchesText(tmp, text)) {
        ops.remove(tmp);
        return false;
    }
    if (status === "ok") {
        ensureDir(dirOf(prev));
        if (!copyVerified(target, prev)) {
            ops.remove(tmp);
            return false;
        }
    }
    if (failure === "replace" || !ops.copy(tmp, target)) {
        if (status === "ok" && !sameContent(target, prev)) copyVerified(prev, target);
        return false;
    }
    if (failure === "verify" || !matchesText(target, text)) {
        if (status === "ok" && copyVerified(prev, target)) ops.remove(tmp);
        return false;
    }
    ops.remove(tmp);
    if (keepHistory && useBackups) {
        rotateAutosaveHistory(target);
    }
    return true;
}

/** 先清理可复活进度的候选件（含自动档历史代），失败时保留当前主文件供重试。 */
function removeSaveFiles(target: string, useBackups: boolean, includeHistory: boolean = false): boolean {
    const paths: string[] = [prevPathFor(target, useBackups)];
    if (includeHistory && useBackups) {
        let generation = 1;
        for (; generation <= AUTOSAVE_HISTORY; generation++) {
            paths.push(historyPathFor(target, generation));
        }
    }
    paths.push(target + ".tmp", target);
    for (const path of paths) {
        if (ops.exist(path) && !ops.remove(path)) return false;
    }
    return true;
}

/**
 * 恢复策略（给前端「档案损坏/版本不支持」页用）：把原件隔离到派生备份后删除。
 * 只有备份复制成功、内容与原件一致，才删除目标和可恢复候选。
 */
export function resetSave(): boolean {
    const target = absPath(effectiveSaveFile());
    const useBackups = isManagedProfile();
    const files = [target, target + ".tmp", prevPathFor(target, useBackups)].filter(path => ops.exist(path));
    if (files.length === 0) return false;
    for (const path of files) {
        if (backupCorrupt(path, ".reset", useBackups) === "") return false;
    }
    if (!removeSaveFiles(target, useBackups)) return false;
    if (pendingMatchesCurrent()) clearProfilePending();
    return true;
}

/** 档案内容签名：用于「正式通关是否变化」的幂等判断。 */
export function saveSignature(state: SaveState): string {
    return [
        state.childCleared ? "1" : "0",
        state.soldierCleared ? "1" : "0",
        state.artifactOwned ? "1" : "0",
        state.museumPhase,
        state.museumSeen ? "1" : "0",
    ].join("|");
}

// ==================== 局中存档（Session Checkpoint Save） ====================
// 独立于跨局双通关档案 watch-save/archive.txt，避免影响既有关闭/损坏隔离测试。
// 仅正式剧情（source === "official"）写盘，复用 .tmp -> .prev -> 回读校验的原子落盘协议。

/** @deprecated 旧版局中档路径；仅作迁移源。 */
export const SESSION_FILE = LEGACY_SESSION_FILE;

export interface GateEnemySave {
    x: number;
    alive: boolean;
    warnT: number;
    fireCd: number;
}

export interface SessionSave {
    roomKey: string;
    checkpoint: number;
    seed: number;
    route: StoryRoute;
    hp: number;
    maxHp: number;
    hpAtGate: number;
    maxHpAtGate: number;
    settled: boolean;
    phase: string;
    countTick: number;
    phaseTick: number;
    handTicks: number;
    handDone: boolean;
    lineSaid: boolean;
    tied: boolean;
    carry: boolean;
    escortDone: boolean;
    craftedWeapon: string;
    equippedWeapon: string;
    wood: number;
    bell: number;
    scrap: number;
    wedge: number;
    ammo: number;
    shield: number;
    pass: number;
    quickbelt: number;
    taken: string[];
    segments: string[];
    cartAxle: number;
    cartDocked: boolean;
    /** S1..C2 正式接入后的岔路与机关进度（向后兼容旧版 session.txt）。 */
    campaignRoute?: RouteTag;
    joined?: boolean;
    c1Latch?: boolean;
    c2Latch?: boolean;
    /** 男主线 escort1..5 肉鸽三选一天赋状态（向后兼容旧版 session.txt）。 */
    talentSeed?: number;
    talentRoom?: string;
    talentOffers?: string[];
    /** 新版 8 项本领等级序列化列表（如 vitality:1,focus:2）；旧档四字段仍自动兼容。 */
    talentRanks?: string[];
    escortAttempt?: number;
    escortVariant?: number;
    talentDeferred?: boolean;
    talentVitality?: number;
    talentReload?: number;
    talentGuard?: number;
    talentCraft?: number;
    /** 房内机关/破损道具、精确角色位置与城门/空村状态（向后兼容旧版 session.txt）。 */
    props?: string[];
    playerX?: number;
    playerY?: number;
    playerDepth?: number;
    partnerX?: number;
    partnerY?: number;
    partnerDepth?: number;
    bracedShieldHp?: number;
    gateTick?: number;
    gateEnemies?: GateEnemySave[];
    gateInvuln?: number;
    gateFailCount?: number;
    gateNeedConfirm?: boolean;
    hasBottle?: boolean;
    villagePassed?: boolean;
    /** 局中存档元数据：Unix 秒时间戳与累计游玩时长（秒），向后兼容旧档。 */
    savedAt?: number;
    playSeconds?: number;
}

export interface SessionLoadResult extends RecoveryRead<SessionSave> {}

export interface SaveSlotSummary {
    id: SaveSlotId;
    exists: boolean;
    status: LoadStatus;
    roomKey: string;
    route: StoryRoute;
    hp: number;
    maxHp: number;
    savedAt: number;
    playSeconds: number;
    recovered: boolean;
}

let customSessionFile = "";

function effectiveSessionFile(): string {
    if (customSessionFile !== "") {
        return customSessionFile;
    }
    return AUTOSAVE_FILE;
}

/** 正式自动档（非测试隔离路径）才使用 backups/、历史代与旧布局迁移。 */
function isManagedSession(): boolean {
    return customSessionFile === "";
}

export function getSlotFile(slot: SaveSlotId): string {
    if (slot === "auto") {
        return effectiveSessionFile();
    }
    if (customSessionFile !== "") {
        return customSessionFile + ".slot" + slot;
    }
    return "slots/slot_" + slot + ".sav";
}

export function setSessionFile(path: string): void {
    customSessionFile = path;
}

export function getSessionFile(): string {
    return effectiveSessionFile();
}

export function nowUnixSeconds(): number {
    const g = globalThis as unknown as { os?: { time?: (this: void) => number } };
    const timeFn = g.os !== undefined ? g.os.time : undefined;
    if (typeof timeFn === "function") {
        const t = timeFn();
        if (typeof t === "number" && t > 0) {
            return Math.floor(t);
        }
    }
    return 0;
}

export function formatSavedAt(ts: number): string {
    if (ts <= 0) {
        return "";
    }
    const g = globalThis as unknown as { os?: { date?: (this: void, fmt: string, t: number) => string } };
    const dateFn = g.os !== undefined ? g.os.date : undefined;
    if (typeof dateFn === "function") {
        try {
            return dateFn("%Y-%m-%d %H:%M", ts);
        } catch {
            // 旧档时间戳可能超出平台日期范围，槽位的其他进度仍可读取。
            return "";
        }
    }
    return "";
}

export function formatPlayDuration(sec: number): string {
    const total = Math.max(0, Math.floor(sec));
    if (total <= 0) {
        return "";
    }
    const h = Math.floor(total / 3600);
    const m = Math.floor((total % 3600) / 60);
    const s = total % 60;
    const mm = m < 10 ? "0" + m : "" + m;
    const ss = s < 10 ? "0" + s : "" + s;
    if (h > 0) {
        return h + ":" + mm + ":" + ss;
    }
    return mm + ":" + ss;
}

function parseBoolField(raw: string | undefined, fallback: boolean): boolean | undefined {
    if (raw === undefined) {
        return fallback;
    }
    if (raw === "true" || raw === "1") {
        return true;
    }
    if (raw === "false" || raw === "0") {
        return false;
    }
    return undefined;
}

function parseListField(raw: string | undefined): string[] {
    if (raw === undefined || raw === "") {
        return [];
    }
    const parts = raw.split(",");
    const out: string[] = [];
    let i = 0;
    for (i = 0; i < parts.length; i++) {
        const item = parts[i].trim();
        if (item !== "") {
            out.push(item);
        }
    }
    return out;
}

function parseGateEnemies(raw: string | undefined): GateEnemySave[] | undefined {
    if (raw === undefined) return undefined;
    const enemies: GateEnemySave[] = [];
    for (const item of parseListField(raw)) {
        const fields = item.split(":");
        if (fields.length !== 4 || (fields[1] !== "0" && fields[1] !== "1")) return undefined;
        const x = intOf(fields[0], -1);
        const warnT = intOf(fields[2], -1);
        const fireCd = intOf(fields[3], -1);
        if (x < 0 || warnT < 0 || fireCd < 0) return undefined;
        enemies.push({ x, alive: fields[1] === "1", warnT, fireCd });
    }
    return enemies;
}

export function formatSession(s: SessionSave): string {
    return [
        "version=" + SESSION_VERSION,
        "roomKey=" + s.roomKey,
        "checkpoint=" + Math.round(s.checkpoint),
        "seed=" + Math.round(s.seed),
        "route=" + s.route,
        "hp=" + Math.round(s.hp),
        "maxHp=" + Math.round(s.maxHp),
        "hpAtGate=" + Math.round(s.hpAtGate),
        "maxHpAtGate=" + Math.round(s.maxHpAtGate),
        "settled=" + (s.settled ? "true" : "false"),
        "phase=" + s.phase,
        "countTick=" + Math.round(s.countTick),
        "phaseTick=" + Math.round(s.phaseTick),
        "handTicks=" + Math.round(s.handTicks),
        "handDone=" + (s.handDone ? "true" : "false"),
        "lineSaid=" + (s.lineSaid ? "true" : "false"),
        "tied=" + (s.tied ? "true" : "false"),
        "carry=" + (s.carry ? "true" : "false"),
        "escortDone=" + (s.escortDone ? "true" : "false"),
        "craftedWeapon=" + s.craftedWeapon,
        "equippedWeapon=" + s.equippedWeapon,
        "wood=" + Math.round(s.wood),
        "bell=" + Math.round(s.bell),
        "scrap=" + Math.round(s.scrap),
        "wedge=" + Math.round(s.wedge),
        "ammo=" + Math.round(s.ammo),
        "shield=" + Math.round(s.shield),
        "pass=" + Math.round(s.pass),
        "quickbelt=" + Math.round(s.quickbelt),
        "taken=" + s.taken.join(","),
        "segments=" + s.segments.join(","),
        "cartAxle=" + Math.round(s.cartAxle),
        "cartDocked=" + (s.cartDocked ? "true" : "false"),
        "campaignRoute=" + (s.campaignRoute ?? ""),
        "joined=" + (s.joined === true ? "true" : "false"),
        "c1Latch=" + (s.c1Latch === true ? "true" : "false"),
        "c2Latch=" + (s.c2Latch === true ? "true" : "false"),
        "talentSeed=" + Math.round(s.talentSeed ?? 0),
        "talentRoom=" + (s.talentRoom ?? ""),
        "talentOffers=" + (s.talentOffers === undefined ? "" : s.talentOffers.join(",")),
        "talentRanks=" + (s.talentRanks === undefined ? "" : s.talentRanks.join(",")),
        "escortAttempt=" + Math.round(s.escortAttempt ?? 1),
        "escortVariant=" + Math.round(s.escortVariant ?? 0),
        "talentDeferred=" + (s.talentDeferred === true ? "true" : "false"),
        "talentVitality=" + Math.round(s.talentVitality ?? 0),
        "talentReload=" + Math.round(s.talentReload ?? 0),
        "talentGuard=" + Math.round(s.talentGuard ?? 0),
        "talentCraft=" + Math.round(s.talentCraft ?? 0),
        "props=" + (s.props === undefined ? "" : s.props.join(",")),
        "playerX=" + (s.playerX === undefined ? -1 : Math.round(s.playerX)),
        "playerY=" + (s.playerY === undefined ? 0 : Math.round(s.playerY)),
        "playerDepth=" + (s.playerDepth === undefined ? 0 : Math.round(s.playerDepth)),
        "partnerX=" + (s.partnerX === undefined ? -1 : Math.round(s.partnerX)),
        "partnerY=" + (s.partnerY === undefined ? 0 : Math.round(s.partnerY)),
        "partnerDepth=" + (s.partnerDepth === undefined ? 0 : Math.round(s.partnerDepth)),
        "bracedShieldHp=" + Math.max(0, Math.round(s.bracedShieldHp ?? 0)),
        "gateTick=" + Math.round(s.gateTick ?? 0),
        "gateEnemies=" + (s.gateEnemies ?? []).map(e =>
            [Math.max(0, Math.round(e.x)), e.alive ? 1 : 0, Math.max(0, Math.round(e.warnT)), Math.max(0, Math.round(e.fireCd))].join(":")).join(","),
        "gateInvuln=" + (s.gateInvuln ?? 0),
        "gateFailCount=" + (s.gateFailCount ?? 0),
        "gateNeedConfirm=" + (s.gateNeedConfirm === true ? "true" : "false"),
        "hasBottle=" + (s.hasBottle === true ? "true" : "false"),
        "villagePassed=" + (s.villagePassed === true ? "true" : "false"),
        "savedAt=" + Math.round(s.savedAt !== undefined && s.savedAt > 0 ? s.savedAt : nowUnixSeconds()),
        "playSeconds=" + Math.max(0, Math.round(s.playSeconds ?? 0)),
        "",
    ].join("\n");
}

export function parseSession(text: string): { ok: boolean; status: LoadStatus; reason: string; state?: SessionSave } {
    if (text.length === 0) {
        return { ok: false, status: "corrupt", reason: "局中存档为空" };
    }
    const fields = readFields(text);
    const verRaw = fields.version;
    if (verRaw === undefined) {
        return { ok: false, status: "corrupt", reason: "缺少 version 行" };
    }
    const ver = intOf(verRaw, -1);
    if (ver < 1) {
        return { ok: false, status: "corrupt", reason: "version 非法" };
    }
    if (ver > SESSION_VERSION) {
        return { ok: false, status: "unsupported", reason: "局中存档版本 " + ver + " 高于当前 " + SESSION_VERSION };
    }
    // 新增字段默认按可选字段向后兼容（保持 version=1 可平滑回退旧版）；仅破坏性变更时递增并逐级迁移。
    const roomKey = fields.roomKey;
    if (roomKey === undefined || roomKey === "") {
        return { ok: false, status: "corrupt", reason: "缺少 roomKey" };
    }
    if (roomIndexByKey(roomKey) < 0) {
        return { ok: false, status: "unsupported", reason: "当前版本不含存档中的关卡" };
    }
    const routeRaw = fields.route ?? "";
    if (routeRaw !== "" && routeRaw !== "child" && routeRaw !== "soldier") {
        return { ok: false, status: "corrupt", reason: "route 取值非法" };
    }
    const settled = parseBoolField(fields.settled, false);
    const handDone = parseBoolField(fields.handDone, false);
    const lineSaid = parseBoolField(fields.lineSaid, false);
    const tied = parseBoolField(fields.tied, false);
    const carry = parseBoolField(fields.carry, false);
    const escortDone = parseBoolField(fields.escortDone, false);
    const cartDocked = parseBoolField(fields.cartDocked, false);
    const joined = parseBoolField(fields.joined, false);
    const c1Latch = parseBoolField(fields.c1Latch, false);
    const c2Latch = parseBoolField(fields.c2Latch, false);
    if (settled === undefined || handDone === undefined || lineSaid === undefined
        || tied === undefined || carry === undefined || escortDone === undefined || cartDocked === undefined
        || joined === undefined || c1Latch === undefined || c2Latch === undefined) {
        return { ok: false, status: "corrupt", reason: "布尔字段非法" };
    }
    const campRouteRaw = fields.campaignRoute ?? "";
    if (campRouteRaw !== "" && campRouteRaw !== "outer" && campRouteRaw !== "drygoods") {
        return { ok: false, status: "corrupt", reason: "campaignRoute 取值非法" };
    }
    const hp = intOf(fields.hp ?? "3", -1);
    const maxHp = intOf(fields.maxHp ?? "3", -1);
    if (hp < 0 || maxHp <= 0) {
        return { ok: false, status: "corrupt", reason: "血量字段非法" };
    }
    return {
        ok: true,
        status: "ok",
        reason: "ok",
        state: {
            roomKey,
            checkpoint: intOf(fields.checkpoint ?? "0", 0),
            seed: intOf(fields.seed ?? "20261124", 20261124),
            route: routeRaw as StoryRoute,
            hp,
            maxHp,
            hpAtGate: intOf(fields.hpAtGate ?? "-1", -1),
            maxHpAtGate: intOf(fields.maxHpAtGate ?? "-1", -1),
            settled,
            phase: fields.phase ?? "",
            countTick: Math.max(0, intOf(fields.countTick ?? "0", 0)),
            phaseTick: Math.max(0, intOf(fields.phaseTick ?? "0", 0)),
            handTicks: Math.max(0, intOf(fields.handTicks ?? "0", 0)),
            handDone,
            lineSaid,
            tied,
            carry,
            escortDone,
            craftedWeapon: fields.craftedWeapon ?? "",
            equippedWeapon: fields.equippedWeapon ?? "",
            wood: Math.max(0, intOf(fields.wood ?? "0", 0)),
            bell: Math.max(0, intOf(fields.bell ?? "0", 0)),
            scrap: Math.max(0, intOf(fields.scrap ?? "0", 0)),
            wedge: Math.max(0, intOf(fields.wedge ?? "0", 0)),
            ammo: Math.max(0, intOf(fields.ammo ?? "0", 0)),
            shield: Math.max(0, intOf(fields.shield ?? "0", 0)),
            pass: Math.max(0, intOf(fields.pass ?? "0", 0)),
            quickbelt: Math.max(0, intOf(fields.quickbelt ?? "0", 0)),
            taken: parseListField(fields.taken),
            segments: parseListField(fields.segments),
            cartAxle: intOf(fields.cartAxle ?? "0", 0),
            cartDocked,
            campaignRoute: campRouteRaw as RouteTag,
            joined,
            c1Latch,
            c2Latch,
            talentSeed: Math.max(0, intOf(fields.talentSeed ?? "0", 0)),
            talentRoom: fields.talentRoom ?? "",
            talentOffers: parseListField(fields.talentOffers),
            talentRanks: parseListField(fields.talentRanks),
            escortAttempt: Math.max(1, intOf(fields.escortAttempt ?? "1", 1)),
            escortVariant: Math.max(0, intOf(fields.escortVariant ?? "0", 0)),
            talentDeferred: parseBoolField(fields.talentDeferred, false) === true,
            talentVitality: Math.max(0, intOf(fields.talentVitality ?? "0", 0)),
            talentReload: Math.max(0, intOf(fields.talentReload ?? "0", 0)),
            talentGuard: Math.max(0, intOf(fields.talentGuard ?? "0", 0)),
            talentCraft: Math.max(0, intOf(fields.talentCraft ?? "0", 0)),
            props: parseListField(fields.props),
            playerX: intOf(fields.playerX ?? "-1", -1),
            playerY: intOf(fields.playerY ?? "0", 0),
            playerDepth: intOf(fields.playerDepth ?? "0", 0),
            partnerX: fields.partnerX !== undefined ? intOf(fields.partnerX, -1) : undefined,
            partnerY: fields.partnerY !== undefined ? intOf(fields.partnerY, 0) : undefined,
            partnerDepth: fields.partnerDepth !== undefined ? intOf(fields.partnerDepth, 0) : undefined,
            bracedShieldHp: Math.max(0, intOf(fields.bracedShieldHp ?? "0", 0)),
            gateTick: Math.max(0, intOf(fields.gateTick ?? "0", 0)),
            gateEnemies: parseGateEnemies(fields.gateEnemies),
            gateInvuln: Math.max(0, intOf(fields.gateInvuln ?? "0", 0)),
            gateFailCount: Math.max(0, intOf(fields.gateFailCount ?? "0", 0)),
            gateNeedConfirm: parseBoolField(fields.gateNeedConfirm, false) === true,
            hasBottle: parseBoolField(fields.hasBottle, false) === true,
            villagePassed: parseBoolField(fields.villagePassed, false) === true,
            savedAt: Math.max(0, intOf(fields.savedAt ?? "0", 0)),
            playSeconds: Math.max(0, intOf(fields.playSeconds ?? "0", 0)),
        },
    };
}

function legacySlotRel(slot: SaveSlotId): string {
    return slot === "auto"
        ? LEGACY_SESSION_FILE
        : ("watch-save/slots/slot_" + slot + ".sav");
}

/** 自动档历史代候选（仅受管自动档；手动槽不轮转）。 */
function sessionHistoryCandidates(target: string, slot: SaveSlotId, useBackups: boolean): string[] {
    const out: string[] = [];
    if (slot !== "auto" || !useBackups) {
        return out;
    }
    let generation = 1;
    for (; generation <= AUTOSAVE_HISTORY; generation++) {
        const path = historyPathFor(target, generation);
        if (ops.exist(path)) {
            out.push(path);
        }
    }
    return out;
}

/** 局中档恢复候选：本布局 .tmp/.prev → 自动档历史代 → 旧版 watch-save/ 布局。 */
function sessionRecoveryCandidates(target: string, slot: SaveSlotId, useBackups: boolean): string[] {
    const out: string[] = [target + ".tmp", prevPathFor(target, useBackups)];
    const history = sessionHistoryCandidates(target, slot, useBackups);
    let i = 0;
    for (i = 0; i < history.length; i++) {
        out.push(history[i]);
    }
    if (useBackups) {
        const legacy = legacyRecoveryCandidates(legacySlotRel(slot), true, getSlotFile(slot));
        for (i = 0; i < legacy.length; i++) {
            out.push(legacy[i]);
        }
    }
    return out;
}

function loadSessionAtPath(relFile: string, useBackups: boolean, slot: SaveSlotId): SessionLoadResult {
    const target = absPath(relFile);
    const candidates = sessionRecoveryCandidates(target, slot, useBackups);
    if (!ops.exist(target)) {
        return readRecoveryFiles<SessionSave>(target, candidates, parseSession, "无局中存档");
    }
    const parsed = parseSession(loadText(target));
    if (parsed.ok && parsed.state !== undefined) {
        const tmp = target + ".tmp";
        if (ops.exist(tmp) && sameContent(tmp, target)) {
            ops.remove(tmp);
        }
        return { state: parsed.state, status: "ok", detail: "局中存档读取成功", recovered: false, backup: "" };
    }
    if (parsed.status === "corrupt") {
        const broken = backupCorrupt(target, ".corrupt", useBackups);
        if (broken !== "") {
            for (const candidate of candidates) {
                if (!ops.exist(candidate)) {
                    continue;
                }
                const consume = candidate === target + ".tmp";
                if (!restoreFrom(candidate, target, !consume, parseSession)) {
                    continue;
                }
                const p = parseSession(loadText(target));
                return {
                    state: p.state, status: "ok",
                    detail: "原局中存档损坏，已用" + recoveryLabel(candidate) + " 恢复",
                    recovered: true, backup: broken,
                };
            }
        }
        return { state: undefined, status: "corrupt", detail: parsed.reason, recovered: false, backup: broken };
    }
    const backup = backupCorrupt(target, ".unsupported", useBackups);
    return { state: undefined, status: "unsupported", detail: parsed.reason, recovered: false, backup };
}

function peekSlotSummary(slot: SaveSlotId): SaveSlotSummary {
    const rel = getSlotFile(slot);
    const useBackups = isManagedSession();
    const target = absPath(rel);
    const empty: SaveSlotSummary = {
        id: slot,
        exists: false,
        status: "missing",
        roomKey: "",
        route: "",
        hp: 0,
        maxHp: 0,
        savedAt: 0,
        playSeconds: 0,
        recovered: false,
    };
    const candidates: { path: string; rec: boolean }[] = [{ path: target, rec: false }];
    const recovery = sessionRecoveryCandidates(target, slot, useBackups);
    let candidateIdx = 0;
    for (; candidateIdx < recovery.length; candidateIdx++) {
        candidates.push({ path: recovery[candidateIdx], rec: true });
    }
    let unreadableStatus: LoadStatus = "missing";
    let i = 0;
    for (i = 0; i < candidates.length; i++) {
        const c = candidates[i];
        if (!ops.exist(c.path)) {
            continue;
        }
        const parsed = parseSession(loadText(c.path));
        if (parsed.ok && parsed.state !== undefined) {
            return {
                id: slot,
                exists: true,
                status: "ok",
                roomKey: parsed.state.roomKey,
                route: parsed.state.route,
                hp: parsed.state.hp,
                maxHp: parsed.state.maxHp,
                savedAt: parsed.state.savedAt ?? 0,
                playSeconds: parsed.state.playSeconds ?? 0,
                recovered: c.rec,
            };
        }
        if (unreadableStatus === "missing") unreadableStatus = parsed.status;
        if (!c.rec && parsed.status === "unsupported") break;
    }
    empty.status = unreadableStatus;
    return empty;
}

export function hasSlotSave(slot: SaveSlotId): boolean {
    return peekSlotSummary(slot).exists;
}

export function loadSlot(slot: SaveSlotId): SessionLoadResult {
    ensureSaveLayout();
    return loadSessionAtPath(getSlotFile(slot), isManagedSession(), slot);
}

export function saveSlot(slot: SaveSlotId, state: SessionSave): boolean {
    if (roomIndexByKey(state.roomKey) < 0) return false;
    ensureSaveLayout();
    // 自动档写入成功后滚动历史代，给软锁/坏状态留 2~3 代回滚空间。
    return writeSaveFile(
        absPath(getSlotFile(slot)), formatSession(state), isManagedSession(), parseSession, "", slot === "auto",
    );
}

export function deleteSlot(slot: SaveSlotId): boolean {
    return removeSaveFiles(absPath(getSlotFile(slot)), isManagedSession(), slot === "auto");
}

export function listSaveSlots(): SaveSlotSummary[] {
    return [
        peekSlotSummary("auto"),
        peekSlotSummary(1),
        peekSlotSummary(2),
        peekSlotSummary(3),
    ];
}

export function hasAnySaveSlot(): boolean {
    return hasSlotSave("auto") || hasSlotSave(1) || hasSlotSave(2) || hasSlotSave(3);
}

export function hasSessionSave(): boolean {
    return hasSlotSave("auto");
}

export function loadSession(): SessionLoadResult {
    return loadSlot("auto");
}

export function saveSession(state: SessionSave): boolean {
    return saveSlot("auto", state);
}

/**
 * 自动档整组受管文件（主件 / .tmp / .prev / 历史代）；绝不纳入只读旧布局 watch-save/。
 * 若任一已存在文件读取失败，返回 undefined 以中止破坏性操作（绝不跳过备份直接删除）。
 */
function autoSessionGroup(): { path: string; status: LoadStatus }[] | undefined {
    ensureSaveLayout();
    const target = absPath(getSlotFile("auto"));
    const useBackups = isManagedSession();
    const files: { path: string; status: LoadStatus }[] = [];
    const candidates: string[] = [target, target + ".tmp", prevPathFor(target, useBackups)].concat(
        sessionHistoryCandidates(target, "auto", useBackups),
    );
    let i = 0;
    for (i = 0; i < candidates.length; i++) {
        const path = candidates[i];
        if (!ops.exist(path)) continue;
        if (files.some(file => file.path === path)) continue;
        const text = ops.load(path);
        if (text === undefined) return undefined;
        files.push({ path, status: parseSession(text).status });
    }
    return files;
}

export function clearSession(): boolean {
    // 开新局及片尾也调用此入口；标题页只对可续读的进度显示覆盖确认。
    const target = absPath(getSlotFile("auto"));
    const useBackups = isManagedSession();
    const files = autoSessionGroup();
    if (files === undefined) return false;
    const needsBackup = files.some(file => file.status !== "ok");
    // 同组恢复件可能是唯一可读的旧进度；整组隔离成功后再让新局占用自动槽。
    if (needsBackup) {
        for (const file of files) {
            const suffix = file.status === "ok" ? ".reset" : "." + file.status;
            if (backupCorrupt(file.path, suffix, useBackups) === "") return false;
        }
    }
    for (const file of files) {
        if (!ops.remove(file.path)) {
            return false;
        }
    }
    return removeSaveFiles(target, useBackups, true);
}

/** 所有槽位（自动档 + 三个手动槽）中最近一次保存的槽位；用于「继续游戏」读最近进度。 */
export function findMostRecentSlot(): SaveSlotId | undefined {
    const slots = listSaveSlots();
    let best: SaveSlotSummary | undefined;
    let i = 0;
    for (i = 0; i < slots.length; i++) {
        const slot = slots[i];
        if (!slot.exists) continue;
        if (best === undefined) {
            best = slot;
            continue;
        }
        // savedAt=0 的旧档视为最旧；同一时间戳时优先自动档（顺序在前）。
        if (slot.savedAt > best.savedAt) {
            best = slot;
        }
    }
    return best !== undefined ? best.id : undefined;
}

/**
 * 清除全部存档（设置/存档页「清除全部存档」入口）。
 * 先逐份隔离到 backups/*.reset（或测试隔离路径旁的 .reset），全部备份成功后才删除；
 * 任何一步失败都保留现场并返回 false。旧布局文件未迁移时也一并处理，避免删除后复活。
 */
export function clearAllSaves(): boolean {
    ensureSaveLayout();
    const files: { path: string; status: LoadStatus }[] = [];
    const add = (path: string, parse: SaveParser): boolean => {
        if (!ops.exist(path)) return true;
        if (files.some(file => file.path === path)) return true;
        const text = ops.load(path);
        if (text === undefined) return false;
        files.push({ path: path, status: parse(text).status });
        return true;
    };
    const profileTarget = absPath(effectiveSaveFile());
    const profileBackups = isManagedProfile();
    if (!add(profileTarget, parseSave)
        || !add(profileTarget + ".tmp", parseSave)
        || !add(prevPathFor(profileTarget, profileBackups), parseSave)) {
        return false;
    }
    const autoGroup = autoSessionGroup();
    if (autoGroup === undefined) {
        return false;
    }
    let i = 0;
    for (i = 0; i < autoGroup.length; i++) {
        if (!add(autoGroup[i].path, parseSession)) return false;
    }
    let slot = 1;
    for (; slot <= SAVE_SLOT_COUNT; slot++) {
        const slotId: SaveSlotId = slot === 1 ? 1 : (slot === 2 ? 2 : 3);
        const target = absPath(getSlotFile(slotId));
        const backups = isManagedSession();
        if (!add(target, parseSession)
            || !add(target + ".tmp", parseSession)
            || !add(prevPathFor(target, backups), parseSession)) {
            return false;
        }
    }
    if (files.length === 0) {
        clearProfilePending();
        return true;
    }
    const managedBackups = isManagedProfile() && isManagedSession();
    for (i = 0; i < files.length; i++) {
        const suffix = files[i].status === "ok" ? ".reset" : "." + files[i].status;
        if (backupCorrupt(files[i].path, suffix, managedBackups) === "") {
            return false;
        }
    }
    for (i = 0; i < files.length; i++) {
        if (!ops.remove(files[i].path)) {
            return false;
        }
    }
    // 统一布局清空后标记旧版 watch-save/ 已隔离，保留旧档不删且绝不复活。
    if (managedBackups) {
        ensureDir(absPath(BACKUP_DIR));
        const specs = legacyImportSpecs();
        for (i = 0; i < specs.length; i++) {
            if (ops.exist(absPath(specs[i].legacy)) && !legacyImportDone(specs[i].canonical)) {
                ops.save(absPath(BACKUP_DIR + "/" + baseNameOf(specs[i].canonical) + ".legacy-imported"), "done");
            }
        }
    }
    clearProfilePending();
    return true;
}
