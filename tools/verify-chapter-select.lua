-- 选章三轨分叉驿道图与机制自动化验收：
-- 1. 19 个节点布局与非重叠热区（1280x720 与 960x720）；
-- 2. 三轨几何拓扑（共通 > 双人 2D > 小满 3D，终章右端对齐，博物馆右侧汇流）；
-- 3. 方向键二维导航（共通 / 双人 / 小满 / 博物馆往返与分叉枢纽联动）；
-- 4. 城门「四十五秒」起手血量试玩切换（满血 3/3 vs 负伤 2/3）及失败重试保持负伤；
-- 5. 博物馆番外未解锁拦截与解锁后从 museum-cabinet 完整重温（不污染正式档案）。

local Dora = require("Dora")
local Content = Dora.Content
local Path = Dora.Path
do
	local src = debug.getinfo(1, "S").source or ""
	src = src:gsub("^@", "")
	local toolsDir = Path:getPath(src)
	local repoRoot = Path:getPath(toolsDir)
	if repoRoot ~= "" and Content:exist(Path(repoRoot, "init.lua")) then
		Content:insertSearchPath(1, repoRoot)
		Content:insertSearchPath(2, Path(repoRoot, "Script"))
		Content:insertSearchPath(3, Path(repoRoot, "Script", "Lib"))
	end
end

package.loaded["watch.target"] = "web"
local targetMod = require("Script.watch.target")
targetMod.resetActiveTarget()

local new = require("lualib_bundle").__TS__New
local Input = require("Script.watch.input").Input
local Frontend = require("Script.watch.fe.frontend").WatchFrontend
local rooms = require("Script.watch.rooms")
local runmod = require("Script.watch.run")
local playmod = require("Script.watch.play")
local appMod = require("Script.watch.app")
local platform = require("Script.watch.platform")

local DT = 1 / 60
local pass, fail = 0, 0
local function check(tag, cond, detail)
	if cond then
		pass = pass + 1
		print(string.format("PASS chapter-select: %-46s %s", tag, detail or ""))
	else
		fail = fail + 1
		print(string.format("FAIL chapter-select: %-46s %s", tag, detail or ""))
	end
end

local function centerOf(box)
	return box.x + box.width * 0.5, box.y + box.height * 0.5
end

local function rectsOverlap(a, b)
	return a.x < b.x + b.width - 1 and b.x < a.x + a.width - 1
		and a.y < b.y + b.height - 1 and b.y < a.y + a.height - 1
end

local root = Dora.Node()
local fe = new(Frontend, root)
local input = new(Input)
input:attach(root, {})
input:setStageViewport(platform.computeStageViewport(1280, 720))

fe.screen = "chapters"
fe.menus:setArchiveState({ childCleared = false, soldierCleared = false, museumSeen = false })
fe.menus:openChapters()

-- 1. 节点数量与非重叠热区检查
local count = fe.menus:getChapterCount()
check("1.1 选章总数 = 19（7共通 + 7双人 + 4小满3D + 1博物馆）", count == 19, "count=" .. tostring(count))

for _, res in ipairs({ { 1280, 720 }, { 960, 720 } }) do
	local rw, rh = res[1], res[2]
	local boxes = {}
	local overlapPairs = 0
	for i = 0, count - 1 do
		boxes[i] = assert(fe.menus:getChapterStationBox(i, rw, rh))
		for j = 0, i - 1 do
			if rectsOverlap(boxes[i], boxes[j]) then
				overlapPairs = overlapPairs + 1
			end
		end
	end
	check(string.format("1.2 %dx%d 全部 19 个站点热区零重叠", rw, rh), overlapPairs == 0, "overlaps=" .. tostring(overlapPairs))
end

-- 2. 三轨几何拓扑不变量（1280x720）
local b0 = fe.menus:getChapterStationBox(0, 1280, 720)   -- prologue (common 0)
local bGate = fe.menus:getChapterStationBox(6, 1280, 720) -- gate (common 6)
local bSol0 = fe.menus:getChapterStationBox(7, 1280, 720) -- gatepath (soldier 0)
local bReunion = fe.menus:getChapterStationBox(13, 1280, 720) -- tower soldier (soldier 6)
local bChild0 = fe.menus:getChapterStationBox(14, 1280, 720) -- outside (child 0)
local bVillage = fe.menus:getChapterStationBox(15, 1280, 720) -- village (child 2)
local bForest = fe.menus:getChapterStationBox(16, 1280, 720) -- forest (child 4)
local bLamp = fe.menus:getChapterStationBox(17, 1280, 720) -- tower child (child 6)
local bMuseum = fe.menus:getChapterStationBox(18, 1280, 720) -- museum (extra)

local x0, y0 = centerOf(b0)
local xGate, yGate = centerOf(bGate)
local xSol0, ySol0 = centerOf(bSol0)
local xReunion, yReunion = centerOf(bReunion)
local xChild0, yChild0 = centerOf(bChild0)
local xLamp, yLamp = centerOf(bLamp)
local xMus, yMus = centerOf(bMuseum)
local xCol2, _ = centerOf(fe.menus:getChapterStationBox(2, 1280, 720))
local xCol4, _ = centerOf(fe.menus:getChapterStationBox(4, 1280, 720))
local xVil, _ = centerOf(bVillage)
local xFor, _ = centerOf(bForest)

check("2.1 三轨自上而下排布：共通 > 双人 > 小满3D",
	math.abs(y0 - yGate) < 1 and y0 > ySol0 + 60 and ySol0 > yChild0 + 60,
	string.format("y0=%.1f ySol=%.1f yChild=%.1f", y0, ySol0, yChild0))
check("2.2 城门枢纽与双终章右端垂直对齐",
	math.abs(xGate - xReunion) < 1 and math.abs(xGate - xLamp) < 1,
	string.format("xGate=%.1f xReunion=%.1f xLamp=%.1f", xGate, xReunion, xLamp))
check("2.3 小满 3D 四关与主干 0/2/4/6 列齐整对齐",
	math.abs(xChild0 - x0) < 1 and math.abs(xVil - xCol2) < 1 and math.abs(xFor - xCol4) < 1 and math.abs(xLamp - xGate) < 1,
	string.format("child=(%.0f,%.0f,%.0f,%.0f)", xChild0, xVil, xFor, xLamp))
check("2.4 博物馆位于双终章右侧且垂直居中",
	xMus > xReunion + 50 and math.abs(yMus - (yReunion + yLamp) * 0.5) < 1,
	string.format("xMus=%.1f yMus=%.1f midY=%.1f", xMus, yMus, (yReunion + yLamp) * 0.5))

-- 3. 二维方向导航与城门分叉预设联动
fe.menus:openChapters()
fe.menus:onKeyEvent("Down")
fe:renderMenu(DT, input, 1280, 720)
check("3.1 共通第 1 站按下切至双人线第 1 站（兄妹同行）", fe.menus.chapterSelected == 7, "sel=" .. tostring(fe.menus.chapterSelected))

fe.menus:onKeyEvent("Down")
fe:renderMenu(DT, input, 1280, 720)
check("3.2 双人线第 1 站按下切至小满 3D 线第 1 站（拱与红布）", fe.menus.chapterSelected == 14, "sel=" .. tostring(fe.menus.chapterSelected))

fe.menus:onKeyEvent("Left")
fe:renderMenu(DT, input, 1280, 720)
check("3.3 小满线起点按左回到城门分叉枢纽（四十五秒）", fe.menus.chapterSelected == 6, "sel=" .. tostring(fe.menus.chapterSelected))

-- 城门默认满血预设 -> 按右进双人线
check("3.4 城门默认起手血量预设为 full", fe.menus.gatePreviewPreset == "full")
fe.menus:onKeyEvent("Right")
fe:renderMenu(DT, input, 1280, 720)
check("3.5 城门满血预设下按右流向双人线起点", fe.menus.chapterSelected == 7, "sel=" .. tostring(fe.menus.chapterSelected))

-- 回到城门，按 Q 切换负伤 2/3 预设 -> 按右进小满 3D 线
fe.menus:onKeyEvent("Left")
fe:renderMenu(DT, input, 1280, 720)
fe.menus:onKeyEvent("Q")
fe:renderMenu(DT, input, 1280, 720)
check("3.6 城门按 Q 切换为负伤 2/3 预设", fe.menus.gatePreviewPreset == "injured")

fe.menus:onKeyEvent("Return")
local gateInjuredAct = fe:renderMenu(DT, input, 1280, 720)
check("3.7 城门负伤预设确认跳关携带 gatePreset=injured",
	gateInjuredAct.type == "jump" and rooms.ROOMS[gateInjuredAct.roomIndex + 1].key == "gate" and gateInjuredAct.gatePreset == "injured",
	string.format("type=%s preset=%s", tostring(gateInjuredAct.type), tostring(gateInjuredAct.gatePreset)))

fe.menus:onKeyEvent("Right")
fe:renderMenu(DT, input, 1280, 720)
check("3.8 城门负伤预设下按右流向小满 3D 线起点", fe.menus.chapterSelected == 14, "sel=" .. tostring(fe.menus.chapterSelected))

-- 4. 城门负伤预设底层血量注入 + 失败重试仍保持负伤 + 满血预设保持 3/3
local rFull = runmod.createRun(20261204, "chapter", runmod.createArchive())
appMod.applyChapterPreviewRoute(rFull, "gate", nil, "full")
local pGateFull = new(playmod.Play, rooms.GATE_ROOM, nil, rFull)
check("4.1 城门满血试玩起手 3/3", pGateFull.hp == 3 and pGateFull.maxHp == 3, string.format("hp=%d/%d", pGateFull.hp, pGateFull.maxHp))

local rInj = runmod.createRun(20261204, "chapter", runmod.createArchive())
appMod.applyChapterPreviewRoute(rInj, "gate", nil, "injured")
local pGateInj = new(playmod.Play, rooms.GATE_ROOM, nil, rInj)
check("4.2 城门负伤试玩起手 2/3（<80% 门槛）", pGateInj.hp == 2 and pGateInj.maxHp == 3, string.format("hp=%d/%d", pGateInj.hp, pGateInj.maxHp))
pGateInj:gateFailed()
check("4.3 城门负伤试玩被击倒重试后仍保持 2/3 血量", pGateInj.hp == 2 and pGateInj.maxHp == 3, string.format("hp=%d/%d", pGateInj.hp, pGateInj.maxHp))

-- 5. 博物馆番外：未解锁拦截 & 解锁后可直达重温且不污染正式档案
fe.menus:openChapters(rooms.roomIndexByKey("tower"), "soldier")
check("5.1 openChapters(tower, soldier) 定位北塔·团圆", fe.menus.chapterSelected == 13, "sel=" .. tostring(fe.menus.chapterSelected))
fe.menus:onKeyEvent("Right")
fe:renderMenu(DT, input, 1280, 720)
check("5.2 终章按右进入博物馆番外节点", fe.menus.chapterSelected == 18, "sel=" .. tostring(fe.menus.chapterSelected))
fe.menus:onKeyEvent("Return")
local lockedMusAct = fe:renderMenu(DT, input, 1280, 720)
check("5.3 未达成博物馆时确认不跳转（返回 none）", lockedMusAct.type == "none", "type=" .. tostring(lockedMusAct.type))
fe.menus:onKeyEvent("Left")
fe:renderMenu(DT, input, 1280, 720)
check("5.4 从博物馆按左回到原来源终章（北塔·团圆）", fe.menus.chapterSelected == 13, "sel=" .. tostring(fe.menus.chapterSelected))

fe.menus:setArchiveState({ childCleared = true, soldierCleared = true, museumSeen = true })
fe.menus:onKeyEvent("Right")
fe:renderMenu(DT, input, 1280, 720)
fe.menus:onKeyEvent("Return")
local unlockedMusAct = fe:renderMenu(DT, input, 1280, 720)
check("5.5 博物馆已开启后确认直接跳转 museum",
	unlockedMusAct.type == "jump" and rooms.ROOMS[unlockedMusAct.roomIndex + 1].key == "museum",
	string.format("type=%s key=%s", tostring(unlockedMusAct.type), unlockedMusAct.roomIndex and rooms.ROOMS[unlockedMusAct.roomIndex + 1].key or "nil"))

local doneArchive = runmod.createArchive()
doneArchive.childCleared = true
doneArchive.soldierCleared = true
doneArchive.artifactOwned = true
doneArchive.museumSeen = true
doneArchive.museumPhase = "done"
local rMus = runmod.createRun(20261204, "chapter", doneArchive)
local pMus = new(playmod.Play, rooms.MUSEUM_ROOM, nil, rMus)
check("5.6 章节重温博物馆从 museum-cabinet 起播且保留档案 done",
	pMus.phase == "museum-cabinet" and doneArchive.museumPhase == "done",
	string.format("phase=%s archivePhase=%s", tostring(pMus.phase), tostring(doneArchive.museumPhase)))

-- 6. openChapters(tower, "") 保持兼容默认落于北塔·留灯（child）
fe.menus:openChapters(rooms.roomIndexByKey("tower"), "")
fe.menus:onKeyEvent("Return")
local towerDefaultAct = fe:renderMenu(DT, input, 1280, 720)
check("6.1 openChapters(tower, '') 默认选中北塔·留灯",
	towerDefaultAct.type == "jump" and towerDefaultAct.route == "child",
	string.format("type=%s route=%s", tostring(towerDefaultAct.type), tostring(towerDefaultAct.route)))

print(string.format("CHAPTER SELECT VERIFY PASS %d / FAIL %d", pass, fail))
if fail > 0 then
	error("verify-chapter-select failed")
end
