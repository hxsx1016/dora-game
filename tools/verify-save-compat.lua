-- 存档版本兼容、自动档历史代轮转与删档/迁移/博物馆续读回归。
-- 使用隔离目录，绝不碰玩家正式档案。
local testStorage <close> = require("tools.test-storage")("save-compat")
local Dora = require("Dora")
local Content = Dora.Content
local Path = Dora.Path

local save = require("Script.watch.save")

local pass, fail = 0, 0
local function check(tag, cond, detail)
	if cond then
		pass = pass + 1
		print(string.format("PASS save-compat: %-46s %s", tag, detail or ""))
	else
		fail = fail + 1
		print(string.format("FAIL save-compat: %-46s %s", tag, tostring(detail or "")))
	end
end

local BASE = Content.writablePath
local function abs(rel) return Path(Content.writablePath, rel) end
local function mkdirp(rel)
	local acc = Content.writablePath
	for part in string.gmatch(rel, "[^/]+") do
		acc = Path(acc, part)
		if not Content:isdir(acc) then Content:mkdir(acc) end
	end
end
local function writeFile(rel, text)
	local dir = string.match(rel, "^(.*)/[^/]+$")
	if dir ~= nil then mkdirp(dir) end
	assert(Content:save(abs(rel), text), "无法写入 " .. rel)
end
local function readFile(rel) return Content:load(abs(rel)) end
local function exists(rel) return Content:exist(abs(rel)) end
local function newDir(name)
	local d = Path(BASE, name)
	if not Content:isdir(d) then Content:mkdir(d) end
	Content.writablePath = d
	return d
end

local PROFILE_V1 = table.concat({
	"version=1", "childCleared=true", "soldierCleared=false",
	"artifactOwned=false", "museumPhase=locked", "museumSeen=false", "",
}, "\n")
local PROFILE_V99 = PROFILE_V1:gsub("version=1", "version=99")
local SESSION_V1 = table.concat({
	"version=1", "roomKey=outside", "checkpoint=0", "seed=20261124", "route=",
	"hp=2", "maxHp=3", "wood=1", "savedAt=1700000000", "playSeconds=125", "",
}, "\n")
local SESSION_V99 = SESSION_V1:gsub("version=1", "version=99")

-- 1. 版本号保持 v1（平滑回退兼容）与高版本保护
newDir("version")
check("1.1 当前跨局档版本保持 1", save.PROFILE_VERSION == 1 and save.SAVE_VERSION == 1)
check("1.2 当前局中档版本保持 1", save.SESSION_VERSION == 1)

writeFile("profile.sav", PROFILE_V1)
local loadedV1 = save.loadSave()
check("1.3 v1 跨局档案正常读取", loadedV1.status == "ok" and loadedV1.state.childCleared,
	loadedV1.detail)

writeFile("profile.sav", PROFILE_V99)
local future = save.loadSave()
check("1.4 高版本跨局档案报 unsupported", future.status == "unsupported")
local before = readFile("profile.sav")
check("1.5 高版本跨局档案拒绝覆盖", save.saveSave(save.emptySave()) == false
	and readFile("profile.sav") == before)

writeFile("autosave.sav", SESSION_V1)
local loadedSession = save.loadSession()
check("1.6 v1 自动档正常读取", loadedSession.status == "ok"
	and loadedSession.state ~= nil and loadedSession.state.wood == 1, loadedSession.detail)
writeFile("autosave.sav", SESSION_V99)
local futureSession = save.loadSession()
check("1.7 高版本自动档报 unsupported", futureSession.status == "unsupported")
local beforeSession = readFile("autosave.sav")
check("1.8 高版本自动档拒绝覆盖",
	save.saveSession(save.parseSession(SESSION_V1).state) == false
	and readFile("autosave.sav") == beforeSession)

-- 2. 自动档历史代轮转
newDir("rotate")
local snapshots = {}
local wood = 1
for wood = 1, 4 do
	local snap = save.parseSession(SESSION_V1).state
	assert(snap ~= nil)
	snap.wood = wood
	snap.savedAt = 1700000000 + wood
	snapshots[wood] = snap
	assert(save.saveSession(snap), "第 " .. wood .. " 次自动存档应成功")
end
check("2.1 backups/autosave.sav.1 为上一代", exists("backups/autosave.sav.1")
	and string.find(readFile("backups/autosave.sav.1"), "wood=3", 1, true) ~= nil)
check("2.2 backups/autosave.sav.2 为更早一代", exists("backups/autosave.sav.2")
	and string.find(readFile("backups/autosave.sav.2"), "wood=2", 1, true) ~= nil)
check("2.3 backups/autosave.sav.3 为最早保留代", exists("backups/autosave.sav.3")
	and string.find(readFile("backups/autosave.sav.3"), "wood=1", 1, true) ~= nil)
check("2.4 主档为最新一代", string.find(readFile("autosave.sav"), "wood=4", 1, true) ~= nil)
check("2.5 历史代轮转后不残留重复 .prev", not exists("backups/autosave.sav.prev"))

-- 3. 主档/.tmp/.prev 全坏时从历史代恢复
writeFile("autosave.sav", "version=1\nroomKey=\n")
writeFile("autosave.sav.tmp", "broken")
if exists("backups/autosave.sav.prev") then Content:remove(abs("backups/autosave.sav.prev")) end
local restored = save.loadSession()
check("3.1 坏档从自动档历史代恢复", restored.status == "ok" and restored.recovered
	and restored.state ~= nil, restored.detail)
check("3.2 恢复内容为最近历史代", restored.state ~= nil and restored.state.wood == 3,
	restored.state ~= nil and tostring(restored.state.wood) or "nil")
check("3.3 恢复提示标明历史备份", string.find(restored.detail, "历史", 1, true) ~= nil, restored.detail)

-- 4. 手动槽不做历史轮转，且坏档仍按原契约报 corrupt
newDir("slot")
local slotSnap = save.parseSession(SESSION_V1).state
assert(slotSnap ~= nil)
assert(save.saveSlot(2, slotSnap))
assert(save.saveSlot(2, slotSnap))
check("4.1 手动槽不产生历史代", not exists("backups/slot_2.sav.1"))
writeFile("slots/slot_2.sav", "version=1\nroomKey=\n")
if exists("backups/slot_2.sav.prev") then Content:remove(abs("backups/slot_2.sav.prev")) end
local slotResult = save.loadSlot(2)
check("4.2 手动槽无恢复件时报 corrupt", slotResult.status == "corrupt", slotResult.status)

-- 5. 删档防复活、切换目录迁移与读失败保护
newDir("delete_auto")
for wood = 1, 3 do
	local snap = save.parseSession(SESSION_V1).state
	assert(snap ~= nil)
	snap.wood = wood
	assert(save.saveSession(snap))
end
check("5.1 deleteSlot(auto) 同步清理历史代且绝不复活",
	save.deleteSlot("auto") == true
		and not exists("autosave.sav")
		and not exists("backups/autosave.sav.1")
		and not exists("backups/autosave.sav.2")
		and save.hasSessionSave() == false
		and save.listSaveSlots()[1].exists == false)

-- 5.2 切换 Content.writablePath 后 ensureSaveLayout 自动重新迁移（不锁死布尔位）
newDir("switch_root_a")
save.ensureSaveLayout()
newDir("switch_root_b")
writeFile("watch-save/archive.txt", PROFILE_V1)
save.ensureSaveLayout()
check("5.2 切换 writablePath 后 ensureSaveLayout 自动生效",
	exists("profile.sav") and readFile("profile.sav") == PROFILE_V1)

-- 5.3 autoSessionGroup 读取文件失败时中止 clearSession，绝不跳过备份直接删除
newDir("read_fail_abort")
writeFile("autosave.sav", SESSION_V1)
local failLoadOps = {}
for _, name in ipairs({ "exist", "load", "save", "copy", "remove", "isdir", "mkdir" }) do
	failLoadOps[name] = function(_, ...) return Content[name](Content, ...) end
end
failLoadOps.load = function() return nil end
save.setFileOpsForTest(failLoadOps)
local aborted = save.clearSession()
save.setFileOpsForTest(nil)
check("5.3 读文件失败时 clearSession 中止并保留原档", aborted == false and exists("autosave.sav"))

-- 5.4 clearSession 不删除只读旧布局 watch-save/session.txt
newDir("preserve_legacy")
writeFile("watch-save/session.txt", SESSION_V1)
writeFile("autosave.sav", SESSION_V1)
check("5.4 clearSession 保留旧版 watch-save/session.txt",
	save.clearSession() == true and not exists("autosave.sav") and exists("watch-save/session.txt"))

-- 6. 博物馆中途进度续读（无局中档时仍可从标题续读，且新游戏仍走序章）
newDir("museum_resume")
local museumProfile = save.emptySave()
museumProfile.childCleared = true
museumProfile.soldierCleared = true
museumProfile.museumPhase = "hall_walk"
assert(save.saveSave(museumProfile))
local MenuRenderer = require("Script.watch.fe.ui.menus").MenuRenderer
local lualib = require("Script.Lib.lualib_bundle")
local menu = lualib.__TS__New(MenuRenderer)
menu:setArchiveState(museumProfile)
menu:refreshSaveSlots()
check("6.1 无局中档但馆内中途退出时标题显示继续游戏并指向 museum",
	menu.hasSession == true and menu.sessionRoomKey == "museum",
	string.format("has=%s room=%s", tostring(menu.hasSession), tostring(menu.sessionRoomKey)))
local freshProfile = save.emptySave()
menu:setArchiveState(freshProfile)
menu:refreshSaveSlots()
check("6.2 清除/全新档案后标题不再误显继续游戏", menu.hasSession == false and menu.sessionRoomKey == "")

save.setSaveFile("")
save.setSessionFile("")
Content.writablePath = BASE
print(string.format("SAVE COMPAT VERIFY PASS %d / FAIL %d", pass, fail))
assert(fail == 0, "save compat verification failed")
