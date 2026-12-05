-- 三端统一存档布局回归：旧版 watch-save/ 迁移、读取回退、写权限探针、清除全部存档。
-- 使用隔离目录，绝不碰玩家正式档案。
local testStorage <close> = require("tools.test-storage")("save-layout")
local Dora = require("Dora")
local Content = Dora.Content
local Path = Dora.Path

local save = require("Script.watch.save")
local controls = require("Script.watch.controls_config")

local pass, fail = 0, 0
local function check(tag, cond, detail)
	if cond then
		pass = pass + 1
		print(string.format("PASS save-layout: %-46s %s", tag, detail or ""))
	else
		fail = fail + 1
		print(string.format("FAIL save-layout: %-46s %s", tag, tostring(detail or "")))
	end
end

local BASE = Content.writablePath

local function abs(rel)
	return Path(Content.writablePath, rel)
end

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

local function readFile(rel)
	return Content:load(abs(rel))
end

local function exists(rel)
	return Content:exist(abs(rel))
end

local function removeFile(rel)
	if Content:exist(abs(rel)) then Content:remove(abs(rel)) end
end

local function newDir(name)
	local d = Path(BASE, name)
	if not Content:isdir(d) then Content:mkdir(d) end
	Content.writablePath = d
	return d
end

local function overrideFileOps(overrides)
	local ops = {}
	for _, name in ipairs({ "exist", "load", "save", "copy", "remove", "isdir", "mkdir" }) do
		ops[name] = overrides[name] or function(_, ...) return Content[name](Content, ...) end
	end
	save.setFileOpsForTest(ops)
end

local PROFILE_V1 = table.concat({
	"version=1",
	"childCleared=true",
	"soldierCleared=false",
	"artifactOwned=true",
	"museumPhase=locked",
	"museumSeen=false",
	"",
}, "\n")

local SESSION_V1 = table.concat({
	"version=1",
	"roomKey=outside",
	"checkpoint=0",
	"seed=20261124",
	"route=",
	"hp=2",
	"maxHp=3",
	"savedAt=1700000000",
	"playSeconds=125",
	"",
}, "\n")

local PROFILE_CURRENT = table.concat({
	"version=2",
	"childCleared=false",
	"soldierCleared=true",
	"artifactOwned=false",
	"museumPhase=locked",
	"museumSeen=false",
	"",
}, "\n")

-- 1. 旧布局 → 统一布局迁移（主件 / .tmp / .prev / 手动槽 / 设置）
newDir("migrate")
writeFile("watch-save/archive.txt", PROFILE_V1)
writeFile("watch-save/archive.txt.tmp", PROFILE_V1)
writeFile("watch-save/session.txt", SESSION_V1)
writeFile("watch-save/session.txt.prev", SESSION_V1)
writeFile("watch-save/slots/slot_1.sav", SESSION_V1)
writeFile("watch-save/controls.txt", "masterVol=0.5\nbgmVol=0.4\n")

save.migrateLegacyLayoutForTest()

check("1.1 跨局档案迁移 priority profile.sav", exists("profile.sav") and readFile("profile.sav") == PROFILE_V1)
check("1.2 自动档迁移 autosave.sav", exists("autosave.sav") and readFile("autosave.sav") == SESSION_V1)
check("1.3 手动槽迁移 slots/slot_1.sav", exists("slots/slot_1.sav") and readFile("slots/slot_1.sav") == SESSION_V1)
check("1.4 旧 .prev 迁移到 backups/", exists("backups/autosave.sav.prev")
	and readFile("backups/autosave.sav.prev") == SESSION_V1)
check("1.5 设置迁移 settings.ini", exists("settings.ini")
	and string.find(readFile("settings.ini"), "masterVol=0.5", 1, true) ~= nil)
check("1.6 迁移完成标记", exists("backups/profile.sav.legacy-imported")
	and Content:load(abs("backups/profile.sav.legacy-imported")) == "done")
check("1.7 旧档保留不删", exists("watch-save/archive.txt") and exists("watch-save/session.txt")
	and exists("watch-save/slots/slot_1.sav"))

local loaded = save.loadSave()
check("1.8 迁移后 loadSave 读到跨局档案", loaded.status == "ok" and loaded.state.childCleared
	and loaded.state.artifactOwned and not loaded.state.soldierCleared, loaded.detail)
local slot1 = save.loadSlot(1)
check("1.9 迁移后 loadSlot 读到手动槽", slot1.status == "ok" and slot1.state ~= nil
	and slot1.state.hp == 2)
check("1.10 迁移后设置可回读", controls.loadControlSettings().masterVol == 0.5)

save.migrateLegacyLayoutForTest()
check("1.11 重复迁移幂等", readFile("profile.sav") == PROFILE_V1 and readFile("autosave.sav") == SESSION_V1)

removeFile("profile.sav")
removeFile("profile.sav.tmp")
local dead = save.loadSave()
check("1.12 迁移标记后已删档不被旧档复活", dead.status == "missing" and dead.action == "none", dead.status)

-- 2. 只读/迁移失败时仍可读取旧布局
newDir("readonly")
writeFile("watch-save/archive.txt", PROFILE_V1)
writeFile("watch-save/session.txt", SESSION_V1)
overrideFileOps({
	save = function() return false end,
	copy = function() return false end,
	remove = function() return false end,
	mkdir = function() return false end,
	isdir = function() return false end,
})
save.migrateLegacyLayoutForTest()
check("2.1 不可写时迁移不落盘", not exists("profile.sav") and not exists("autosave.sav"))
local fallbackArchive = save.loadSave()
check("2.2 跨局档案走旧布局回退可读", fallbackArchive.status == "ok"
	and fallbackArchive.state.childCleared, fallbackArchive.detail)
local fallbackSession = save.loadSession()
check("2.3 自动档走旧布局回退可读", fallbackSession.status == "ok"
	and fallbackSession.state ~= nil and fallbackSession.state.roomKey == "outside", fallbackSession.detail)
save.setFileOpsForTest(nil)

-- 3. 写权限探针
newDir("probe")
check("3.1 可写目录探针成功", save.probeSaveStorage() == true)
overrideFileOps({ save = function() return false end })
check("3.2 只读目录探针失败", save.probeSaveStorage() == false)
save.setFileOpsForTest(nil)
check("3.3 探针临时文件不残留", not exists(".save-rw-probe.tmp"))

-- 4. 清除全部存档
newDir("clear")
save.migrateLegacyLayoutForTest()
local st = save.emptySave()
st.childCleared = true
check("4.1 写入跨局档案", save.saveSave(st) == true and exists("profile.sav"))
local snap = save.parseSession(SESSION_V1).state
assert(snap ~= nil, "SESSION_V1 应可解析")
check("4.2 写入自动档", save.saveSession(snap) == true and exists("autosave.sav"))
check("4.3 写入手动槽", save.saveSlot(1, snap) == true and exists("slots/slot_1.sav"))

check("4.4 clearAllSaves 成功", save.clearAllSaves() == true)
check("4.5 统一布局文件全部清空", not exists("profile.sav") and not exists("autosave.sav")
	and not exists("slots/slot_1.sav"))
check("4.6 清除前隔离到 backups/*.reset", exists("backups/profile.sav.reset")
	and exists("backups/autosave.sav.reset") and exists("backups/slot_1.sav.reset"))
check("4.7 清除后按新档起局", save.loadSave().status == "missing")

save.saveSave(st)
save.saveSession(snap)
overrideFileOps({ remove = function() return false end })
local failedClear = save.clearAllSaves()
save.setFileOpsForTest(nil)
check("4.8 删除失败时保留全部文件", failedClear == false and exists("profile.sav") and exists("autosave.sav"))

-- 5. 布局与打包配置解耦：即使旧发行配置写 legacy 也使用统一布局
newDir("constants")
local origRelease = package.loaded["watch.release"]
package.loaded["watch.release"] = { saveLayout = "legacy" }
check("5.1 档案路径不受 saveLayout 影响", save.getSaveFile() == "profile.sav")
check("5.2 自动档路径不受 saveLayout 影响", save.getSessionFile() == "autosave.sav")
check("5.3 槽位路径不受 saveLayout 影响", save.getSlotFile(2) == "slots/slot_2.sav")
check("5.4 设置路径不受 saveLayout 影响", controls.getControlSettingsFile() == "settings.ini")
package.loaded["watch.release"] = origRelease

-- 6. 主件缺失但统一布局 .prev 存在时的恢复（保持既有自愈契约）
newDir("recover")
writeFile("backups/profile.sav.prev", PROFILE_CURRENT)
local recovered = save.loadSave()
check("6.1 主件缺失可从 backups/.prev 重建", recovered.status == "ok"
	and recovered.state.soldierCleared and recovered.recovered, recovered.detail)

save.setFileOpsForTest(nil)
save.setSaveFile("")
save.setSessionFile("")
controls.setControlSettingsFile("")
Content.writablePath = BASE

print(string.format("SAVE LAYOUT VERIFY PASS %d / FAIL %d", pass, fail))
assert(fail == 0, "save layout verification failed")
