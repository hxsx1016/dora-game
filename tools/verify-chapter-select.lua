-- 选章三轨分叉驿道图与机制自动化验收：
-- 1. 19 个节点布局与非重叠热区（1280x720 与 960x720）；
-- 2. 三轨几何拓扑（共通 > 双人 2D > 小满 3D，终章右端对齐，博物馆右侧汇流）；
-- 3. 方向键二维导航（共通 / 双人 / 小满 / 博物馆往返与分叉枢纽联动）；
-- 4. 城门「四十五秒」起手血量试玩切换（满血 3/3 vs 负伤 2/3）及失败重试保持负伤；
-- 5. 博物馆隐藏关卡：未看过前弹二次确认（取消留页 / 确认可直达且不污染正式档案）、正式局旧井仍保持双通关条件、看过后直接重温。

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

-- 1. 节点数量与非重叠热区检查（无缝长卷版：4 共通 + 4 双人 + 4 小满3D + 1 博物馆 = 13 站）
local count = fe.menus:getChapterCount()
check("1.1 选章总数 = 13（4共通 + 4双人 + 4小满3D + 1博物馆）", count == 13, "count=" .. tostring(count))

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
	check(string.format("1.2 %dx%d 全部 13 个站点热区零重叠", rw, rh), overlapPairs == 0, "overlaps=" .. tostring(overlapPairs))
end

-- 2. 三轨几何拓扑不变量（1280x720）
local b0 = fe.menus:getChapterStationBox(0, 1280, 720)       -- city_night z0 (common col 0)
local bCol2 = fe.menus:getChapterStationBox(1, 1280, 720)    -- city_night z1 (common col 2)
local bCol4 = fe.menus:getChapterStationBox(2, 1280, 720)    -- city_night z2 (common col 4)
local bGate = fe.menus:getChapterStationBox(3, 1280, 720)    -- city_night z3 hub (common col 6)
local bSol0 = fe.menus:getChapterStationBox(4, 1280, 720)    -- north_road z0 (soldier col 0)
local bReunion = fe.menus:getChapterStationBox(7, 1280, 720) -- tower soldier (soldier col 6)
local bChild0 = fe.menus:getChapterStationBox(8, 1280, 720)  -- outside (child col 0)
local bVillage = fe.menus:getChapterStationBox(9, 1280, 720) -- village (child col 2)
local bForest = fe.menus:getChapterStationBox(10, 1280, 720) -- forest (child col 4)
local bLamp = fe.menus:getChapterStationBox(11, 1280, 720)   -- tower child (child col 6)
local bMuseum = fe.menus:getChapterStationBox(12, 1280, 720) -- museum (extra)

local x0, y0 = centerOf(b0)
local xGate, yGate = centerOf(bGate)
local xSol0, ySol0 = centerOf(bSol0)
local xReunion, yReunion = centerOf(bReunion)
local xChild0, yChild0 = centerOf(bChild0)
local xLamp, yLamp = centerOf(bLamp)
local xMus, yMus = centerOf(bMuseum)
local xCol2, _ = centerOf(bCol2)
local xCol4, _ = centerOf(bCol4)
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
check("3.1 共通第 1 站按下切至双人线第 1 站（城外北道）", fe.menus.chapterSelected == 4, "sel=" .. tostring(fe.menus.chapterSelected))

fe.menus:onKeyEvent("Down")
fe:renderMenu(DT, input, 1280, 720)
check("3.2 双人线第 1 站按下切至小满 3D 线第 1 站（拱与红布）", fe.menus.chapterSelected == 8, "sel=" .. tostring(fe.menus.chapterSelected))

fe.menus:onKeyEvent("Left")
fe:renderMenu(DT, input, 1280, 720)
check("3.3 小满线起点按左回到城门分叉枢纽（北城门）", fe.menus.chapterSelected == 3, "sel=" .. tostring(fe.menus.chapterSelected))

-- 城门默认满血预设 -> 按右进双人线
check("3.4 城门默认起手血量预设为 full", fe.menus.gatePreviewPreset == "full")
fe.menus:onKeyEvent("Right")
fe:renderMenu(DT, input, 1280, 720)
check("3.5 城门满血预设下按右流向双人线起点", fe.menus.chapterSelected == 4, "sel=" .. tostring(fe.menus.chapterSelected))

-- 回到城门，按 Q 切换负伤 2/3 预设 -> 按右进小满 3D 线
fe.menus:onKeyEvent("Left")
fe:renderMenu(DT, input, 1280, 720)
fe.menus:onKeyEvent("Q")
fe:renderMenu(DT, input, 1280, 720)
check("3.6 城门按 Q 切换为负伤 2/3 预设", fe.menus.gatePreviewPreset == "injured")

fe.menus:onKeyEvent("Return")
local gateInjuredAct = fe:renderMenu(DT, input, 1280, 720)
check("3.7 城门负伤预设确认跳关携带 zoneIdx=3 与 gatePreset=injured",
	gateInjuredAct.type == "jump" and rooms.ROOMS[gateInjuredAct.roomIndex + 1].key == "city_night"
		and gateInjuredAct.zoneIdx == 3 and gateInjuredAct.gatePreset == "injured",
	string.format("type=%s key=%s zone=%s preset=%s", tostring(gateInjuredAct.type),
		tostring(gateInjuredAct.roomIndex and rooms.ROOMS[gateInjuredAct.roomIndex + 1].key),
		tostring(gateInjuredAct.zoneIdx), tostring(gateInjuredAct.gatePreset)))

fe.menus:onKeyEvent("Right")
fe:renderMenu(DT, input, 1280, 720)
check("3.8 城门负伤预设下按右流向小满 3D 线起点", fe.menus.chapterSelected == 8, "sel=" .. tostring(fe.menus.chapterSelected))

-- 4. 城门负伤预设底层血量注入 + 失败重试仍保持负伤 + 满血预设保持 3/3（兼容旧 GATE_ROOM 与无缝 city_night zone 3）
local rFull = runmod.createRun(20261204, "chapter", runmod.createArchive())
appMod.applyChapterPreviewRoute(rFull, "city_night", nil, "full")
local pGateFull = new(playmod.Play, rooms.CITY_NIGHT_ROOM, nil, rFull)
pGateFull:applyCityNightZone(3)
check("4.1 无缝城门满血试玩起手 3/3", pGateFull.hp == 3 and pGateFull.maxHp == 3 and pGateFull.phase == "gate-idle",
	string.format("hp=%d/%d phase=%s", pGateFull.hp, pGateFull.maxHp, tostring(pGateFull.phase)))

local rInj = runmod.createRun(20261204, "chapter", runmod.createArchive())
appMod.applyChapterPreviewRoute(rInj, "city_night", nil, "injured")
local pGateInj = new(playmod.Play, rooms.CITY_NIGHT_ROOM, nil, rInj)
pGateInj:applyCityNightZone(3)
check("4.2 无缝城门负伤试玩起手 2/3（<80% 门槛）", pGateInj.hp == 2 and pGateInj.maxHp == 3, string.format("hp=%d/%d", pGateInj.hp, pGateInj.maxHp))
pGateInj:gateFailed()
check("4.3 无缝城门负伤试玩被击倒重试后仍保持 2/3 血量", pGateInj.hp == 2 and pGateInj.maxHp == 3, string.format("hp=%d/%d", pGateInj.hp, pGateInj.maxHp))

-- 5. 博物馆隐藏关卡：未看过前弹二次确认可提前进入（不污染正式档案），看过后直接重温，正式局旧井仍严格要求双通关
fe.menus:setArchiveState({ childCleared = false, soldierCleared = false, museumSeen = false })
fe.menus:openChapters(rooms.roomIndexByKey("tower"), "soldier")
check("5.1 openChapters(tower, soldier) 定位北塔·团圆", fe.menus.chapterSelected == 7, "sel=" .. tostring(fe.menus.chapterSelected))
fe.menus:onKeyEvent("Right")
fe:renderMenu(DT, input, 1280, 720)
check("5.2 终章按右进入博物馆隐藏关节点", fe.menus.chapterSelected == 12, "sel=" .. tostring(fe.menus.chapterSelected))

-- 5.3 未正式看过前按确认：先弹出「进入隐藏关卡」确认框，不直接跳转
fe.menus:onKeyEvent("Return")
local openDlgAct = fe:renderMenu(DT, input, 1280, 720)
check("5.3 未看过博物馆时先弹隐藏关卡确认框",
	openDlgAct.type == "none" and fe.menus:isShowingChapterMuseumConfirm() == true,
	string.format("type=%s dlg=%s", tostring(openDlgAct.type), tostring(fe.menus:isShowingChapterMuseumConfirm())))

-- 5.4 弹窗激活时按 Esc 仅关闭弹窗并停留在选章页博物馆节点，不退出选章页
fe.menus:onKeyEvent("Escape")
local escDlgAct = fe:renderMenu(DT, input, 1280, 720)
check("5.4 确认框按 Esc 取消留在选章页原节点",
	escDlgAct.type == "none" and fe.menus:isShowingChapterMuseumConfirm() == false and fe.menus.chapterSelected == 12,
	string.format("type=%s dlg=%s sel=%s", tostring(escDlgAct.type), tostring(fe.menus:isShowingChapterMuseumConfirm()), tostring(fe.menus.chapterSelected)))

-- 5.5 再次打开确认框，默认焦点落在「暂不进入」防误触：直接按回车安全取消
fe.menus:onKeyEvent("Return")
fe:renderMenu(DT, input, 1280, 720)
fe.menus:onKeyEvent("Return")
local defaultCancelAct = fe:renderMenu(DT, input, 1280, 720)
check("5.5 确认框默认选中暂不进入防误触",
	defaultCancelAct.type == "none" and fe.menus:isShowingChapterMuseumConfirm() == false,
	string.format("type=%s dlg=%s", tostring(defaultCancelAct.type), tostring(fe.menus:isShowingChapterMuseumConfirm())))

-- 5.6 再次打开确认框，按左选「进入隐藏关」再按回车 -> 直接跳转 museum
fe.menus:onKeyEvent("Return")
fe:renderMenu(DT, input, 1280, 720)
fe.menus:onKeyEvent("Left")
fe:renderMenu(DT, input, 1280, 720)
fe.menus:onKeyEvent("Return")
local confirmMusAct = fe:renderMenu(DT, input, 1280, 720)
check("5.6 隐藏关卡确认框选进入后跳转 museum",
	confirmMusAct.type == "jump"
		and rooms.ROOMS[confirmMusAct.roomIndex + 1].key == "museum"
		and fe.menus:isShowingChapterMuseumConfirm() == false,
	string.format("type=%s key=%s dlg=%s", tostring(confirmMusAct.type),
		confirmMusAct.roomIndex and rooms.ROOMS[confirmMusAct.roomIndex + 1].key or "nil",
		tostring(fe.menus:isShowingChapterMuseumConfirm())))

-- 5.6b 触控模式：首次点博物馆驿站仅预览，再次点驿站弹确认框，点击左侧「进入隐藏关」直达 museum
do
	fe.menus:setArchiveState({ childCleared = false, soldierCleared = false, museumSeen = false })
	fe.menus:openChapters()
	local prevMode = input.inputMode
	input.inputMode = "touch"
	local function touchTap(tx, ty)
		input.uiInside = true
		input.uiX, input.uiY = tx, ty
		input.uiPressed = true
		input.uiHeld = true
		input.uiReleased = false
		fe:renderMenu(DT, input, 1280, 720)
		input.uiPressed = false
		input.uiHeld = false
		input.uiReleased = true
		local act = fe:renderMenu(DT, input, 1280, 720)
		input.uiReleased = false
		input.uiInside = false
		return act
	end
	local tap1 = touchTap(xMus, yMus)
	check("5.6b 触屏首次轻触博物馆驿站仅选中预览不弹窗",
		tap1.type == "none" and fe.menus.chapterSelected == 12 and fe.menus:isShowingChapterMuseumConfirm() == false,
		string.format("type=%s sel=%s dlg=%s", tostring(tap1.type), tostring(fe.menus.chapterSelected), tostring(fe.menus:isShowingChapterMuseumConfirm())))

	local tap2 = touchTap(xMus, yMus)
	check("5.6c 触屏再次轻触博物馆驿站弹出隐藏关卡确认框",
		tap2.type == "none" and fe.menus:isShowingChapterMuseumConfirm() == true,
		string.format("type=%s dlg=%s", tostring(tap2.type), tostring(fe.menus:isShowingChapterMuseumConfirm())))

	-- 对话框左侧「进入隐藏关」按钮中心（dlgH=248 -> dlgY=236 -> btnY=264..304, btn0X=460..626）
	local tap3 = touchTap(543, 284)
	input.inputMode = prevMode
	check("5.6d 触屏点击确认框「进入隐藏关」直达 museum",
		tap3.type == "jump"
			and rooms.ROOMS[tap3.roomIndex + 1].key == "museum"
			and fe.menus:isShowingChapterMuseumConfirm() == false,
		string.format("type=%s key=%s dlg=%s", tostring(tap3.type),
			tap3.roomIndex and rooms.ROOMS[tap3.roomIndex + 1].key or "nil",
			tostring(fe.menus:isShowingChapterMuseumConfirm())))
	-- 恢复来源终章状态供后续 5.7 导航检验
	fe.menus:openChapters(rooms.roomIndexByKey("tower"), "soldier")
	fe.menus:onKeyEvent("Right")
	fe:renderMenu(DT, input, 1280, 720)
end

-- 5.7 从博物馆按左回到原来源终章（北塔·团圆）
fe.menus:onKeyEvent("Left")
fe:renderMenu(DT, input, 1280, 720)
check("5.7 从博物馆按左回到原来源终章（北塔·团圆）", fe.menus.chapterSelected == 7, "sel=" .. tostring(fe.menus.chapterSelected))

-- 5.8 双通关但未看过博物馆（旧井可启态）仍走确认弹窗且可提前进入
fe.menus:setArchiveState({ childCleared = true, soldierCleared = true, museumSeen = false })
fe.menus:onKeyEvent("Right")
fe:renderMenu(DT, input, 1280, 720)
fe.menus:onKeyEvent("Return")
local bothUnseenAct = fe:renderMenu(DT, input, 1280, 720)
check("5.8 双通关未看过前同样先弹隐藏关卡确认框",
	bothUnseenAct.type == "none" and fe.menus:isShowingChapterMuseumConfirm() == true,
	string.format("type=%s dlg=%s", tostring(bothUnseenAct.type), tostring(fe.menus:isShowingChapterMuseumConfirm())))
fe.menus:onKeyEvent("Left")
fe:renderMenu(DT, input, 1280, 720)
fe.menus:onKeyEvent("Return")
local bothConfirmAct = fe:renderMenu(DT, input, 1280, 720)
check("5.9 双通关未看过态确认后同样可直达 museum",
	bothConfirmAct.type == "jump" and rooms.ROOMS[bothConfirmAct.roomIndex + 1].key == "museum",
	string.format("type=%s", tostring(bothConfirmAct.type)))

-- 5.10 未解锁空档案经选章进入博物馆：完整起播且绝不污染正式档案，同时正式序章旧井仍保持双通关门控
local lockedArchive = runmod.createArchive()
local rLockedMus = runmod.createRun(20261205, "chapter", lockedArchive)
local pLockedMus = new(playmod.Play, rooms.MUSEUM_ROOM, nil, rLockedMus)
fe.screen = "play"
fe:bindPlay(pLockedMus, 1280, 720)
local lockedSnap = fe.contract:peekSnapshot(pLockedMus)
check("5.10 空档案选章进博物馆 visualMode=museum 且从柜前起播",
	pLockedMus.phase == "museum-cabinet"
		and lockedSnap.visualMode == "museum"
		and lockedSnap.archive.museumPhase == "hall_walk"
		and lockedArchive.museumPhase == "locked"
		and lockedArchive.museumSeen == false,
	string.format("phase=%s mode=%s snapPhase=%s archPhase=%s",
		tostring(pLockedMus.phase), tostring(lockedSnap.visualMode),
		tostring(lockedSnap.archive.museumPhase), tostring(lockedArchive.museumPhase)))

-- 5.10b 空档案经选章完整走完博物馆 4 步，不改写正式档案
local function tapInteract(pObj)
	local inp2 = new(Input)
	inp2.interact.pressed = true
	pObj:update(playmod.STEP, inp2)
	inp2.interact.pressed = false
	pObj:update(playmod.STEP, inp2)
end
pLockedMus.player.x = pLockedMus.ox + 200
tapInteract(pLockedMus)
pLockedMus.player.x = pLockedMus.ox + 900
tapInteract(pLockedMus)
pLockedMus.player.x = pLockedMus.ox + 1250
tapInteract(pLockedMus)
pLockedMus.player.x = pLockedMus.ox + 200
tapInteract(pLockedMus)
do
	local inpIdle = new(Input)
	for _ = 1, 40 do
		pLockedMus:update(playmod.STEP, inpIdle)
	end
end
check("5.10b 空档案选章完整走完博物馆四步且零污染正式档案",
	pLockedMus.phase == "museum-done"
		and lockedArchive.childCleared == false
		and lockedArchive.soldierCleared == false
		and lockedArchive.artifactOwned == false
		and lockedArchive.museumSeen == false
		and lockedArchive.museumPhase == "locked",
	string.format("phase=%s seen=%s archPhase=%s",
		tostring(pLockedMus.phase), tostring(lockedArchive.museumSeen), tostring(lockedArchive.museumPhase)))

local rFormalLocked = runmod.createRun(20261205, "official", lockedArchive)
local pFormalLocked = new(playmod.Play, rooms.PROLOGUE_ROOM, nil, rFormalLocked)
check("5.11 正式局序章旧井仍严格保持双通关解锁条件",
	pFormalLocked:wellWindow() == false,
	"wellWindow=" .. tostring(pFormalLocked:wellWindow()))

-- 5.12 正式档停在 well_reflect 时，选章试玩博物馆不泄漏 well_reflect
local midArchive = runmod.createArchive()
midArchive.childCleared = true
midArchive.soldierCleared = true
midArchive.artifactOwned = true
midArchive.museumPhase = "well_reflect"
local rMidChap = runmod.createRun(20261205, "chapter", midArchive)
local pMidChap = new(playmod.Play, rooms.MUSEUM_ROOM, nil, rMidChap)
fe:bindPlay(pMidChap, 1280, 720)
local midSnap = fe.contract:peekSnapshot(pMidChap)
check("5.12 正式档在 well_reflect 时选章试玩仍从 hall_walk 起播",
	pMidChap.phase == "museum-cabinet"
		and midSnap.archive.museumPhase == "hall_walk"
		and midArchive.museumPhase == "well_reflect",
	string.format("snapPhase=%s archPhase=%s", tostring(midSnap.archive.museumPhase), tostring(midArchive.museumPhase)))

-- 5.13 已正式看过博物馆后，选章页直接跳转重温（不再弹窗）且保留档案 done
fe.screen = "chapters"
fe.menus:setArchiveState({ childCleared = true, soldierCleared = true, museumSeen = true })
fe.menus:openChapters(rooms.roomIndexByKey("tower"), "soldier")
fe.menus:onKeyEvent("Right")
fe:renderMenu(DT, input, 1280, 720)
fe.menus:onKeyEvent("Return")
local unlockedMusAct = fe:renderMenu(DT, input, 1280, 720)
check("5.13 博物馆已看过后确认直接跳转重温（不弹窗）",
	unlockedMusAct.type == "jump"
		and rooms.ROOMS[unlockedMusAct.roomIndex + 1].key == "museum"
		and fe.menus:isShowingChapterMuseumConfirm() == false,
	string.format("type=%s key=%s dlg=%s", tostring(unlockedMusAct.type),
		unlockedMusAct.roomIndex and rooms.ROOMS[unlockedMusAct.roomIndex + 1].key or "nil",
		tostring(fe.menus:isShowingChapterMuseumConfirm())))

local doneArchive = runmod.createArchive()
doneArchive.childCleared = true
doneArchive.soldierCleared = true
doneArchive.artifactOwned = true
doneArchive.museumSeen = true
doneArchive.museumPhase = "done"
local rMus = runmod.createRun(20261204, "chapter", doneArchive)
local pMus = new(playmod.Play, rooms.MUSEUM_ROOM, nil, rMus)
check("5.14 章节重温博物馆从 museum-cabinet 起播且保留档案 done",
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
