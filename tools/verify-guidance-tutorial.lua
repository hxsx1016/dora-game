-- 《向西守望》「新手教程 + 游戏辅助（视野内外信标 + 全 19 关目标卡 + 4 节演练关）」综合无头验收脚本
-- 覆盖：
-- 1. 全 19 个正式关（含序章逃柜、S1..C2、城门 5 阶段、护送 1..5、小满 3D 四房、博物馆 4 步）+ 兼容房目标与信标全覆盖；
-- 2. 类原神视野外 360° 边缘追踪箭标（「约 N 步」）、纵深错位微标（deeper/nearer）、3D 背面安全投影；
-- 3. 四端设置与暂停菜单「按键辅助 -> 游戏辅助」统一更名 + `tutorialPrompted` 持久化 + 首次开局三选一轻弹窗；
-- 4. 5 页三模动态图文指南（键鼠 / 触屏 / 手柄 Xbox & 日系）翻页、切端、右键返回与演练入口；
-- 5. 精简 4 节实操演练关完整走通（含锁血保底、切小满、真实瓶架投瓶、跳节/重练、0 存档与档案污染）。

local Dora = require("Dora")
local Content = Dora.Content
local Path = Dora.Path
local Vec2 = Dora.Vec2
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

local testStorage <close> = require("tools.test-storage")("guidance-tutorial")
local new = require("lualib_bundle").__TS__New
local rooms = require("Script.watch.rooms")
local runmod = require("Script.watch.run")
local playmod = require("Script.watch.play")
local tutmod = require("Script.watch.tutorial_stage")
local guideMod = require("Script.watch.fe.objective_guide")
local controlsCfg = require("Script.watch.controls_config")
local targetMod = require("Script.watch.target")
local platform = require("Script.watch.platform")
local Input = require("Script.watch.input").Input
local Frontend = require("Script.watch.fe.frontend").WatchFrontend

local pass, fail = 0, 0
local function check(tag, cond, detail)
	if cond then
		pass = pass + 1
		print(string.format("PASS guide: %-56s %s", tag, detail or ""))
	else
		fail = fail + 1
		print(string.format("FAIL guide: %-56s %s", tag, detail or ""))
	end
end

local DT = 1 / 60

-- ============================================================================
-- 1. 全 19 个正式关 + 兼容房：目标卡与空间信标 100% 覆盖校验
-- ============================================================================
print("== 1. 全 19 个正式关 + 兼容房目标与空间信标覆盖 ==")
do
	check("1.0 ROOMS 前 20 房不偏移并追加 3 张无缝长图，TUTORIAL_ROOM 独立导出",
		#rooms.ROOMS == 23 and rooms.ROOMS[1].key == "prologue" and rooms.ROOMS[20].key == "museum"
			and rooms.ROOMS[21].key == "city_night" and rooms.ROOMS[22].key == "north_road"
			and rooms.ROOMS[23].key == "xiaoman_journey"
			and tutmod.TUTORIAL_ROOM.key == "tutorial",
		"ROOMS=" .. tostring(#rooms.ROOMS))

	local cases = {
		{ key = "prologue", phase = "prologue-escape", role = "xiaoman" },
		{ key = "prologue", phase = "prologue-wait", role = "zhoushu" },
		{ key = "prologue", phase = "prologue-follow", role = "zhoushu" },
		{ key = "s1-crossroad", role = "zhoushu" },
		{ key = "s2-drygoods", role = "zhoushu" },
		{ key = "s3-archway", role = "zhoushu" },
		{ key = "c1-yard", role = "zhoushu" },
		{ key = "c2-granary", role = "zhoushu" },
		{ key = "gate", phase = "gate-idle", role = "zhoushu" },
		{ key = "gate", phase = "gate-hold", role = "zhoushu" },
		{ key = "gate", phase = "gate-send", role = "zhoushu" },
		{ key = "gate", phase = "gate-wait", role = "xiaoman", childMode = true },
		{ key = "gate", phase = "gate-walk", role = "xiaoman", childMode = true },
		{ key = "gatepath", role = "zhoushu", route = "soldier" },
		{ key = "escort1", role = "zhoushu", route = "soldier" },
		{ key = "escort2", role = "zhoushu", route = "soldier" },
		{ key = "escort3", role = "zhoushu", route = "soldier" },
		{ key = "escort4", role = "zhoushu", route = "soldier" },
		{ key = "escort5", role = "zhoushu", route = "soldier" },
		{ key = "outside", role = "xiaoman", route = "child" },
		{ key = "village", role = "xiaoman", route = "child" },
		{ key = "forest", role = "xiaoman", route = "child" },
		{ key = "xiaoman_journey", role = "xiaoman", route = "child" },
		{ key = "tower", phase = "tower-wait", role = "xiaoman", route = "child" },
		{ key = "tower", phase = "tower-enter", role = "xiaoman", route = "child" },
		{ key = "tower", phase = "tower-desk", role = "xiaoman", route = "child" },
		{ key = "museum", phase = "museum-cabinet", role = "zhoushu" },
		{ key = "museum", phase = "museum-hall", role = "zhoushu" },
		{ key = "museum", phase = "museum-lamp", role = "zhoushu" },
		{ key = "museum", phase = "museum-return", role = "zhoushu" },
		{ key = "street", role = "zhoushu" },
		{ key = "checkpoint", role = "zhoushu" },
	}

	local byKey = {}
	for _, r in ipairs(rooms.ROOMS) do byKey[r.key] = r end

	local covered, missing = 0, {}
	for _, c in ipairs(cases) do
		local r = runmod.createRun(20261204, "official")
		if c.route then
			r.story.route = c.route
			r.story.settled = true
		end
		local p = new(playmod.Play, byKey[c.key], nil, r)
		if c.phase then p.phase = c.phase end
		if c.childMode ~= nil then p.childMode = c.childMode end
		local gOn = guideMod.resolveObjectiveGuide(p, true)
		local gOff = guideMod.resolveObjectiveGuide(p, false)
		local ok = gOn.headline ~= "" and #gOn.waypoints >= 1 and gOn.actorRole == c.role and #gOff.waypoints == 0
		if ok then
			covered = covered + 1
		else
			missing[#missing + 1] = string.format("%s/%s(role=%s,wps=%d,offWps=%d)",
				c.key, tostring(c.phase or "-"), tostring(gOn.actorRole), #gOn.waypoints, #gOff.waypoints)
		end
	end
	check("1.1 全 31 个正式与兼容房间阶段均产出目标文、角色印与信标且关辅助清信标",
		covered == #cases,
		string.format("%d/%d miss=[%s]", covered, #cases, table.concat(missing, ", ")))
end

-- ============================================================================
-- 2. 类原神视野外边缘追踪（「约 N 步」）、纵深错位微标、序章逃柜与 3D 背面安全投影
-- ============================================================================
print("== 2. 视野内外空间信标、纵深微标、序章逃柜与 3D 投影 ==")
do
	local root = Dora.Node()
	local fe = new(Frontend, root)
	local inp = new(Input)
	local vp = platform.computeStageViewport(1280, 720)
	inp:setStageViewport(vp)
	fe:setStagePlacement(vp)
	fe.screen = "play"
	fe.contract:setAssistHintsEnabled(true)

	-- 2a. C1 候检院：起手在最左端，门背横闩在最右端屏幕外 -> 应触发视野外边缘追踪与「约 N 步」
	local rC1 = runmod.createRun(20261204, "official")
	local pC1 = new(playmod.Play, rooms.C1_YARD, nil, rC1)
	fe:bindPlay(pC1, 1280, 720)
	fe:renderPlay(DT, pC1, inp, 1280, 720)
	local wpsFar = fe.waypoints:getDebugWaypoints()
	check("2.1 C1 起手门背横闩触发视野外边缘追踪且显示「约 N 步」",
		#wpsFar >= 1 and wpsFar[1].offscreen == true
		and wpsFar[1].screenX >= 52 and wpsFar[1].screenX <= 1228
		and wpsFar[1].distanceText:match("^约 %d+ 步$") ~= nil,
		#wpsFar >= 1 and string.format("off=%s x=%.1f dist=%s", tostring(wpsFar[1].offscreen), wpsFar[1].screenX, wpsFar[1].distanceText) or "empty")

	-- 2b. 走到门背横闩同一 X 但处在近道（depth=-32）-> 触发纵深错位微标 deeper
	pC1.player.x = pC1.ox + 1745
	pC1.player.depth = -32
	fe.cam:snap(pC1, 1280, 720)
	fe:renderPlay(DT, pC1, inp, 1280, 720)
	local wpsNear = fe.waypoints:getDebugWaypoints()
	check("2.2 水平接近但纵深错位时在视野内弹出 deeper 纵深微标",
		#wpsNear >= 1 and wpsNear[1].offscreen == false and wpsNear[1].depthHint == "deeper",
		#wpsNear >= 1 and string.format("off=%s depthHint=%s", tostring(wpsNear[1].offscreen), tostring(wpsNear[1].depthHint)) or "empty")

	-- 2c. 序章逃柜：开启游戏辅助时在红晕之上透出倒柜空间信标，关闭时隐藏
	local rPro = runmod.createRun(20261204, "official")
	local pPro = new(playmod.Play, rooms.PROLOGUE_ROOM, nil, rPro)
	pPro.phase = "prologue-escape"
	pPro.childMode = true
	fe:bindPlay(pPro, 1280, 720)
	fe.contract:setAssistHintsEnabled(true)
	fe:renderPlay(DT, pPro, inp, 1280, 720)
	local proWpsOn = #fe.waypoints:getDebugWaypoints()
	fe.waypoints:reset()
	fe.contract:setAssistHintsEnabled(false)
	fe:renderPlay(DT, pPro, inp, 1280, 720)
	local proWpsOff = #fe.waypoints:getDebugWaypoints()
	check("2.3 序章逃柜开「游戏辅助」显示倒柜信标，关闭时零信标",
		proWpsOn >= 1 and proWpsOff == 0,
		string.format("on=%d off=%d", proWpsOn, proWpsOff))
	fe.contract:setAssistHintsEnabled(true)

	-- 2d. 小满真 3D 城外：测试 worldToScreenEx 正前与相机背面安全投影
	local rOut = runmod.createRun(20261204, "official")
	rOut.story.route = "child"
	rOut.story.settled = true
	local pOut = new(playmod.Play, rooms.OUTSIDE_ROOM, nil, rOut)
	fe:bindPlay(pOut, 1280, 720)
	fe:renderPlay(DT, pOut, inp, 1280, 720)
	local frontProj = fe.cam:worldToScreenEx(pOut.player.x, 40, 0)
	local backProj = fe.cam:worldToScreenEx(pOut.player.x, 40, -1200) -- 位于 3D 相机背后
	check("2.4 小满 3D worldToScreenEx 准确区分相机前方与背面且返回安全方向向量",
		frontProj.inFront == true and backProj.inFront == false
		and (backProj.dirX ~= 0 or backProj.dirY ~= 0)
		and backProj.x == backProj.x and backProj.y == backProj.y,
		string.format("front=%s back=%s dir=(%.2f,%.2f)", tostring(frontProj.inFront), tostring(backProj.inFront), backProj.dirX, backProj.dirY))

	root:cleanup()
end

-- ============================================================================
-- 3. 四端「游戏辅助」重命名 + `tutorialPrompted` 持久化 + 首次开局三选一轻弹窗
-- ============================================================================
print("== 3. 四端「游戏辅助」重命名与首次开局轻弹窗 ==")
do
	local function switchTarget(id)
		package.loaded["watch.target"] = id
		targetMod.resetActiveTarget()
		return targetMod.getActiveTarget()
	end
	for _, tid in ipairs({ "windows", "android", "handheld", "web" }) do
		local t = switchTarget(tid)
		local foundGameAssist, foundOld = false, false
		for _, row in ipairs(t:settingsRows()) do
			if row.id == "assistHints" and row.title == "游戏辅助" then foundGameAssist = true end
			if row.title == "按键辅助" then foundOld = true end
		end
		check("3.1 " .. tid .. " 设置页已更名为「游戏辅助」且无旧名残留", foundGameAssist and not foundOld)
	end
	package.loaded["watch.target"] = nil
	targetMod.resetActiveTarget()

	-- tutorialPrompted / reloadTipSeen / craftTipSeen 默认 false 且往返落盘准确
	local tmpCfg = Path(Content.writablePath, "verify-guide-controls.txt")
	controlsCfg.setControlSettingsFile(tmpCfg)
	local def = controlsCfg.defaultControlSettings()
	check("3.2 defaultControlSettings 新手/随遇轻卡标志默认 false",
		def.tutorialPrompted == false and def.reloadTipSeen == false and def.craftTipSeen == false)
	def.tutorialPrompted = true
	def.reloadTipSeen = true
	def.craftTipSeen = true
	controlsCfg.saveControlSettings(def)
	local reloaded = controlsCfg.loadControlSettings()
	check("3.3 tutorialPrompted/reloadTipSeen/craftTipSeen 落盘往返保留",
		reloaded.tutorialPrompted == true and reloaded.reloadTipSeen == true and reloaded.craftTipSeen == true)
	Content:remove(tmpCfg)

	-- 首次「开始游戏」三选一轻弹窗流程
	local root = Dora.Node()
	local fe = new(Frontend, root)
	local inp = new(Input)
	local vp = platform.computeStageViewport(1280, 720)
	inp:setStageViewport(vp)
	fe:setStagePlacement(vp)
	fe.screen = "title"
	fe.menus:refreshSaveSlots()
	inp.settings.tutorialPrompted = false
	fe.menus.selected = 0
	fe.menus:onKeyEvent("Return")
	local actPop = fe:renderMenu(DT, inp, 1280, 720)
	check("3.4 无存档且首次点「开始游戏」弹出三选一轻引导弹窗",
		actPop.type == "none" and fe.menus:isShowingTitleTutorialPrompt() == true,
		"type=" .. tostring(actPop.type))

	-- 默认第 0 项「进入新手演练（推荐）」，确认后持久化 tutorialPrompted=true 并派发 startTutorial
	fe.menus:onKeyEvent("Return")
	local actStartTut = fe:renderMenu(DT, inp, 1280, 720)
	check("3.5 轻弹窗确认推荐项进入新手演练且落盘 tutorialPrompted=true",
		actStartTut.type == "startTutorial" and inp.settings.tutorialPrompted == true
		and fe.menus:isShowingTitleTutorialPrompt() == false,
		"type=" .. tostring(actStartTut.type))

	-- 第二次再点「开始游戏」不再弹窗，直接进入正篇
	fe.menus.selected = 0
	fe.menus:onKeyEvent("Return")
	local actDirect = fe:renderMenu(DT, inp, 1280, 720)
	check("3.6 tutorialPrompted=true 后再点「开始游戏」直入正篇不重复打断",
		actDirect.type == "start", "type=" .. tostring(actDirect.type))

	controlsCfg.setControlSettingsFile("")
	root:cleanup()
end

-- ============================================================================
-- 4. 4 页动态小剧场新手图解 + 互动键位预览 + 局内随用随教轻示范卡
-- ============================================================================
print("== 4. 4 页动态小剧场新手图解与随用随教轻卡验证 ==")
do
	local root = Dora.Node()
	local fe = new(Frontend, root)
	local inp = new(Input)
	local vp = platform.computeStageViewport(1280, 720)
	inp:setStageViewport(vp)
	fe:setStagePlacement(vp)
	fe.screen = "controls"
	fe.menus.tutorialBook:reset("kbm")

	local tutBookMod = require("Script.watch.fe.ui.tutorial_book")
	check("4.0 教程精简为 4 页动态小剧场结构", #tutBookMod.TUTORIAL_BOOK_PAGES == 4, "pages=" .. tostring(#tutBookMod.TUTORIAL_BOOK_PAGES))

	-- 依次翻阅全部 4 页（0 -> 3），并验证四种端/布局组合渲染零报错
	local modes = {
		{ mode = "kbm", layout = "xbox" },
		{ mode = "touch", layout = "xbox" },
		{ mode = "gamepad", layout = "xbox" },
		{ mode = "gamepad", layout = "nintendo" },
	}
	local renderedCount = 0
	for _, m in ipairs(modes) do
		fe.menus.controlsTab = m.mode
		fe.menus.tutorialBook.modeTab = m.mode
		fe.menus.tutorialBook.modeTabManual = true
		inp.settings.gamepadLayout = m.layout
		for page = 0, 3 do
			fe.menus.tutorialBook.page = page
			local act = fe:renderMenu(DT, inp, 1280, 720)
			if act.type == "none" then
				renderedCount = renderedCount + 1
			end
		end
	end
	check("4.1 4 页动态图解 × 4 种端/布局组合共 16 帧渲染零报错",
		renderedCount == 16, "rendered=" .. tostring(renderedCount))

	-- 第 1 页上下键可切换互动动作预览
	fe.menus.tutorialBook:reset("kbm")
	fe.menus.tutorialBook.page = 0
	fe.menus.tutorialBook.selectedActionIdx = 0
	fe.menus:onKeyEvent("Down")
	fe:renderMenu(DT, inp, 1280, 720)
	check("4.1b 第 1 页下方向键即时切换互动动作预览 0 -> 1",
		fe.menus.tutorialBook.selectedActionIdx == 1, tostring(fe.menus.tutorialBook.selectedActionIdx))

	-- 键盘右键翻页 0 -> 1
	fe.menus.tutorialBook.page = 0
	fe.menus:onKeyEvent("Right")
	fe:renderMenu(DT, inp, 1280, 720)
	check("4.2 右方向键平滑翻页 0 -> 1", fe.menus.tutorialBook.page == 1)

	-- 末页确认启动演练关（page = 3）
	fe.menus.tutorialBook.page = 3
	fe.menus:onKeyEvent("Return")
	local actFromBook = fe:renderMenu(DT, inp, 1280, 720)
	check("4.3 标题页进入教程末页确认可直接启动演练关", actFromBook.type == "startTutorial", tostring(actFromBook.type))

	-- 右键随时返回标题
	inp.uiInside = true
	inp.uiRightPressed = true
	local actRightBack = fe:renderMenu(DT, inp, 1280, 720)
	inp.uiRightPressed = false
	check("4.4 教程页右键直接返回标题（兼容既有桌面 UX 约定）", actRightBack.type == "backTitle", tostring(actRightBack.type))

	-- 暂歇态 3×3 换弹图解速查浮层渲染与退出零报错
	fe.menus.tutorialBook.showReloadOverlay = true
	local actOv = fe:renderMenu(DT, inp, 1280, 720)
	inp.uiRightPressed = true
	fe:renderMenu(DT, inp, 1280, 720)
	inp.uiRightPressed = false
	check("4.5 暂歇 3×3 换弹图解速查浮层渲染并可右键关闭",
		actOv.type == "none" and fe.menus.tutorialBook.showReloadOverlay == false)

	-- 局内随用随教轻示范卡（escort1 换弹盘 + escort3 山腰工台，非阻塞触发且用即自动完成落盘）
	local tmpJitCfg = Path(Content.writablePath, "verify-guide-jit-controls.txt")
	controlsCfg.setControlSettingsFile(tmpJitCfg)
	local esc1Room, esc3Room = nil, nil
	for _, r in ipairs(rooms.ROOMS) do
		if r.key == "escort1" then esc1Room = r end
		if r.key == "escort3" then esc3Room = r end
	end
	local escRun = runmod.createRun(20261205, "official")
	escRun.story.route = "soldier"
	escRun.story.settled = true
	local pEsc1 = new(playmod.Play, esc1Room, nil, escRun)
	fe:bindPlay(pEsc1, 1280, 720)
	pEsc1:chooseTalent(0)
	inp.settings.assistHints = true
	inp.settings.reloadTipSeen = false
	inp.settings.craftTipSeen = false
	fe:renderPlay(DT, pEsc1, inp, 1280, 720)
	check("4.6 首次进护送段选完本领后右侧滑入 3×3 换弹轻示范卡",
		fe.jitTip.activeKind == "reload", tostring(fe.jitTip.activeKind))

	-- 玩家开盘后自动收起并落盘 reloadTipSeen = true
	pEsc1.reloadOpen = true
	fe:renderPlay(DT, pEsc1, inp, 1280, 720)
	check("4.7 打开实机换弹盘后自动收起换弹轻卡并标记 reloadTipSeen=true",
		fe.jitTip.activeKind == nil and inp.settings.reloadTipSeen == true)

	-- 进入 escort3 靠近工台触发工台轻示范卡；关闭游戏辅助时隐藏
	local pEsc3 = new(playmod.Play, esc3Room, nil, escRun)
	fe:bindPlay(pEsc3, 1280, 720)
	pEsc3.player.x = esc3Room.minX + 200
	fe:renderPlay(DT, pEsc3, inp, 1280, 720)
	check("4.8 首次走近第三段山腰工台滑入工台改制轻示范卡",
		fe.jitTip.activeKind == "craft", tostring(fe.jitTip.activeKind))

	inp.settings.assistHints = false
	fe:renderPlay(DT, pEsc3, inp, 1280, 720)
	check("4.9 关闭游戏辅助时立即隐藏随用随教轻示范卡", fe.jitTip.activeKind == nil)

	inp.settings.assistHints = true
	pEsc3.craftBench.active = true
	fe:renderPlay(DT, pEsc3, inp, 1280, 720)
	check("4.10 打开实机工台自动标记 craftTipSeen=true 不再重复提示",
		inp.settings.craftTipSeen == true and fe.jitTip.activeKind == nil)

	Content:remove(tmpJitCfg)
	controlsCfg.setControlSettingsFile("")
	root:cleanup()
end

-- ============================================================================
-- 5. 精简 4 节实操新手演练关完整走通 + 跳节/重练 + 零存档污染
-- ============================================================================
print("== 5. 精简 4 节实操演练关端到端验证 ==")
do
	local tutRun = runmod.createRun(20261204, "tutorial")
	local p = new(playmod.Play, tutmod.TUTORIAL_ROOM, nil, tutRun)
	local inp = new(Input)
	local dir = p.tutorialDirector

	check("5.1 演练关起手处于第 1 节周戍控制且为 tutorial 来源",
		dir ~= nil and dir.step == 1 and not p.childMode and p.run.source == "tutorial"
		and p.tutorialGuide ~= nil and p.tutorialGuide.stepCurrent == 1 and p.tutorialGuide.stepTotal == 4)

	-- 第 1 节：绕过木栏走到远道标点 (x>=312, depth>=16)
	p.player.x = 340
	p.player.depth = 32
	p:update(DT, inp)
	check("5.2 绕进远道标点自动推进至第 2 节并生成演练火器手与木靶",
		dir.step == 2 and #p.enemies == 2 and p.tutorialGuide.stepCurrent == 2,
		string.format("step=%d enemies=%d", dir.step, #p.enemies))

	-- 第 2 节：验证锁血保底（受致命伤害仍保持 hp=1）+ 清除靶标推进第 3 节
	p.hp = 0
	p:update(DT, inp)
	check("5.3 演练关锁血保底生效（不死不中断）", p.hp >= 1 and p.player.alive)

	for _, e in ipairs(p.enemies) do e.alive = false end
	p:update(DT, inp)
	check("5.4 清空靶标自动推进至第 3 节（推车与安抚）",
		dir.step == 3 and p.tutorialGuide.stepCurrent == 3)

	-- 第 3 节：板车入窝触发小满受惊，安抚后推进第 4 节并切控小满
	p.cartAxle = p.room.cart.endX
	p.cartDocked = true
	p:update(DT, inp)
	check("5.5 板车落窝后自动触发小满演练受惊状态（frozen）",
		p.escort.state == "frozen" and p.tutorialGuide.urgent == true)

	p.escort.state = "follow"
	p.escort.fear = 0
	p:update(DT, inp)
	check("5.6 安抚小满后自动推进第 4 节并无缝切换操控权至小满",
		dir.step == 4 and p.childMode == true and p.tutorialGuide.actorRole == "xiaoman",
		string.format("step=%d child=%s role=%s", dir.step, tostring(p.childMode), tostring(p.tutorialGuide.actorRole)))

	-- 第 4 节：穿矮拱 -> 瓶架拾瓶 -> 引开守卫 -> 抵终点完成
	p.player.x = 1345
	p.player.depth = 0
	p:update(DT, inp)
	inp.interact.pressed = true
	inp.interact.held = true
	p:update(DT, inp)
	inp.interact.pressed = false
	inp.interact.held = false
	check("5.7 第 4 节小满复用真实瓶架拾瓶物理（hasBottle=true）",
		p.hasBottle == true and p.tutorialGuide.cue == "诱",
		string.format("bottle=%s cue=%s", tostring(p.hasBottle), tostring(p.tutorialGuide.cue)))

	-- 模拟砸铁盆引开守卫并抵达终点
	p.hasBottle = false
	p.scavState = "walk"
	p.player.x = 1665
	p:update(DT, inp)
	check("5.8 抵达终门柱完成全部 4 节演练（completed=true）",
		dir.completed == true and p.tutorialGuide.completed == true)

	-- 验证重练本节与跳过本节
	dir:enterStep(p, 1, true)
	check("5.9 重置第 1 节恢复周戍操控", dir.step == 1 and not p.childMode and not dir.completed)
	dir:skipStep(p)
	dir:skipStep(p)
	dir:skipStep(p)
	check("5.10 连续跳过 3 次准确抵达第 4 节小满段", dir.step == 4 and p.childMode == true)
	dir:skipStep(p)
	check("5.11 第 4 节跳过直接进入通关结算态", dir.completed == true)

	-- 验证结算卡渲染与点击零报错
	local root = Dora.Node()
	local fe = new(Frontend, root)
	local vp = platform.computeStageViewport(1280, 720)
	inp:setStageViewport(vp)
	fe:setStagePlacement(vp)
	fe.screen = "play"
	fe:bindPlay(p, 1280, 720)
	local doneAct = fe:renderPlay(DT, p, inp, 1280, 720)
	check("5.12 演练通关「初演成器」结算卡渲染无报错", doneAct.type == "none")
	inp.navConfirm = true
	local startStoryAct = fe:renderPlay(DT, p, inp, 1280, 720)
	inp.navConfirm = false
	check("5.13 通关结算卡默认确认「即刻启程」派发 start", startStoryAct.type == "start", tostring(startStoryAct.type))
	root:cleanup()
end

-- ============================================================================
-- 6. 目标光环「进圈即刷新」、隐蔽区坐标与纵深容差一致性回归校验
-- ============================================================================
print("== 6. 目标光环「进圈即刷新」与纵深容差一致性校验 ==")
do
	local inp = new(Input)
	local depthMod = require("Script.watch.depth")
	local REACH_DEPTH = depthMod.INTERACT_DEPTH_REACH

	-- 6.1 小满 3D 城外：out_arch 进圈即切 out_exit；out_cart_dock 光环位于拉车落位点 472 且到圈心即落窝刷新
	local rOut = runmod.createRun(20261204, "official")
	rOut.story.route = "child"
	rOut.story.settled = true
	local pOut = new(playmod.Play, rooms.OUTSIDE_ROOM, nil, rOut)
	pOut.player.x = pOut.cartAxle + pOut.room.cart.handleOffset
	pOut.player.y = pOut.room.cart.baseY
	pOut.gripping = true
	local gDock = guideMod.resolveObjectiveGuide(pOut, true)
	local dockWp = gDock.waypoints[1]
	local expectedStopX = pOut.room.cart.endX + pOut.room.cart.handleOffset
	-- 模拟持续按住 E+D 拉车至光环中心
	inp.interact.held = true
	inp.moveX = 1
	for _ = 1, 180 do
		pOut:update(DT, inp)
		if pOut.cartDocked then break end
	end
	inp.interact.held = false
	inp.moveX = 0
	local gAfterDock = guideMod.resolveObjectiveGuide(pOut, true)
	check("6.1 城外 out_cart_dock 光环对齐角色拉车落位点（472）且到圈心即落窝切下楼",
		dockWp ~= nil and dockWp.id == "out_cart_dock"
		and math.abs(dockWp.worldX - expectedStopX) < 0.5
		and pOut.cartDocked == true
		and math.abs(pOut.player.x - dockWp.worldX) <= (dockWp.groundRingRadius or 20)
		and gAfterDock.waypoints[1] ~= nil and gAfterDock.waypoints[1].id == "out_stair_down",
		string.format("wpX=%.1f stopX=%.1f px=%.1f docked=%s next=%s",
			dockWp and dockWp.worldX or -1, expectedStopX, pOut.player.x,
			tostring(pOut.cartDocked), gAfterDock.waypoints[1] and gAfterDock.waypoints[1].id or "nil"))

	-- 下楼到末级台阶即刷出 out_arch，蹲伏进圈（未出拱）立即刷出 out_exit
	pOut.player.x = pOut.ox + 60
	pOut.player.y = 18
	local gBottom = guideMod.resolveObjectiveGuide(pOut, true)
	local archWp = gBottom.waypoints[1]
	pOut.player.x = archWp.worldX
	pOut.player.y = 0
	pOut.player.crouch = true
	local gInArch = guideMod.resolveObjectiveGuide(pOut, true)
	check("6.2 城外下阶到底刷出 out_arch，蹲进光环中心即刻刷新为 out_exit（无需走出圈外）",
		archWp ~= nil and archWp.id == "out_arch"
		and gInArch.waypoints[1] ~= nil and gInArch.waypoints[1].id == "out_exit",
		string.format("before=%s inRing=%s",
			archWp and archWp.id or "nil", gInArch.waypoints[1] and gInArch.waypoints[1].id or "nil"))

	-- 6.3 北塔森林：for_burrow 蹲进光环即切 for_creek；for_hide 指向真实草丛且蹲伏可脱战
	local rFor = runmod.createRun(20261204, "official")
	rFor.story.route = "child"
	rFor.story.settled = true
	local pFor = new(playmod.Play, rooms.FOREST_ROOM, nil, rFor)
	local gBeforeBurrow = guideMod.resolveObjectiveGuide(pFor, true)
	local burrowWp = gBeforeBurrow.waypoints[1]
	pFor.player.x = burrowWp.worldX
	pFor.player.y = 0
	pFor.player.depth = burrowWp.depth
	pFor.player.crouch = true
	local gInBurrow = guideMod.resolveObjectiveGuide(pFor, true)
	check("6.3 北塔森林 for_burrow 蹲进光环中心立即刷新为 for_creek（无需走出 x=380）",
		burrowWp ~= nil and burrowWp.id == "for_burrow"
		and gInBurrow.waypoints[1] ~= nil and gInBurrow.waypoints[1].id == "for_creek",
		string.format("before=%s inRing=%s",
			burrowWp and burrowWp.id or "nil", gInBurrow.waypoints[1] and gInBurrow.waypoints[1].id or "nil"))

	-- 追逐态下验证中段与后段 for_hide 均落在 FOREST_BUSH_ZONES 真实干岸高草丛内并可甩开猎犬
	local midZone = rooms.FOREST_BUSH_ZONES[2]
	local farZone = rooms.FOREST_BUSH_ZONES[3]
	pFor.player.x = pFor.ox + 780
	pFor.player.depth = 0
	pFor.dogState = "chase"
	local gHideMid = guideMod.resolveObjectiveGuide(pFor, true)
	local hideMid = gHideMid.waypoints[1]
	pFor.player.x = pFor.ox + 1140
	local gHideFar = guideMod.resolveObjectiveGuide(pFor, true)
	local hideFar = gHideFar.waypoints[1]
	-- 蹲在中段隐蔽草丛圆心，连续更新 90 拍应激活 inBrushCover 并成功脱战（不再 chase）
	pFor.player.x = hideMid.worldX
	pFor.player.y = 0
	pFor.player.depth = hideMid.depth
	pFor.dogX = hideMid.worldX - 160
	pFor.dogState = "chase"
	pFor.dogT = 0
	inp.crouch.held = true
	for _ = 1, 90 do
		pFor:update(DT, inp)
	end
	local shelteredInBrush = pFor.inBrushCover == true
	inp.crouch.held = false
	check("6.4 北塔森林 for_hide 指向干岸高草丛真源且圈内蹲伏激活隐蔽并脱战",
		hideMid ~= nil and hideMid.id == "for_hide" and hideMid.worldX >= midZone.x0 and hideMid.worldX <= midZone.x1
		and hideFar ~= nil and hideFar.id == "for_hide" and hideFar.worldX >= farZone.x0 and hideFar.worldX <= farZone.x1
		and shelteredInBrush and pFor.dogState ~= "chase" and pFor.caughtT == 0,
		string.format("midX=%.1f farX=%.1f inBrush=%s dogState=%s",
			hideMid and hideMid.worldX or -1, hideFar and hideFar.worldX or -1, tostring(shelteredInBrush), tostring(pFor.dogState)))

	-- 6.5 双人线城外巷路：gp_carry 光环左沿对齐 carryX 且 groundY=48，踩进光环即背起小满切 gp_exit
	local rGp = runmod.createRun(20261204, "official")
	rGp.story.route = "soldier"
	rGp.story.settled = true
	local pGp = new(playmod.Play, rooms.GATE_PATH_ROOM, nil, rGp)
	local gGpBefore = guideMod.resolveObjectiveGuide(pGp, true)
	local gpWp = gGpBefore.waypoints[1]
	pGp.player.x = gpWp.worldX - gpWp.groundRingRadius + 1
	pGp.player.y = gpWp.groundY
	pGp.player.onGround = true
	pGp:update(DT, inp)
	local gGpAfter = guideMod.resolveObjectiveGuide(pGp, true)
	check("6.5 城外巷路 gp_carry 光环贴齐石阶平台且踩进左沿即背起小满并切 gp_exit",
		gpWp ~= nil and gpWp.id == "gp_carry" and gpWp.groundY == 48
		and pGp.carryOn == true
		and gGpAfter.waypoints[1] ~= nil and gGpAfter.waypoints[1].id == "gp_exit",
		string.format("wpX=%.1f r=%s gy=%s carry=%s next=%s",
			gpWp and gpWp.worldX or -1, tostring(gpWp and gpWp.groundRingRadius),
			tostring(gpWp and gpWp.groundY), tostring(pGp.carryOn),
			gGpAfter.waypoints[1] and gGpAfter.waypoints[1].id or "nil"))

	-- 6.6 序章逃柜：光环圆心落在可达触发点 132 且到达圆心即刻入柜；旧井锚点对齐 430
	local rPro = runmod.createRun(20261204, "official")
	rPro.archive.childCleared = true
	rPro.archive.soldierCleared = true
	local pPro = new(playmod.Play, rooms.PROLOGUE_ROOM, nil, rPro)
	pPro.phase = "prologue-escape"
	pPro.childMode = true
	local gCab = guideMod.resolveObjectiveGuide(pPro, true)
	local cabWp = gCab.waypoints[1]
	pPro.player.x = cabWp.worldX
	pPro:update(DT, inp)
	local phaseAfterCab = pPro.phase
	pPro.phase = "prologue-wait"
	pPro.childMode = false
	local gWait = guideMod.resolveObjectiveGuide(pPro, true)
	local wellWp = nil
	for _, w in ipairs(gWait.waypoints) do
		if w.id == "prologue_well" then wellWp = w end
	end
	check("6.6 序章倒柜光环圆心对齐 132 且进圆心即入柜；旧井对齐 430 且纵深容差<=18",
		cabWp ~= nil and cabWp.worldX == pPro.ox + playmod.PROLOGUE_CABINET_X
		and phaseAfterCab == "prologue-hide"
		and wellWp ~= nil and wellWp.worldX == pPro.ox + 430
		and (wellWp.depthAlignTolerance or 99) <= REACH_DEPTH,
		string.format("cabX=%.1f phase=%s wellX=%s wellTol=%s",
			cabWp and cabWp.worldX or -1, tostring(phaseAfterCab),
			tostring(wellWp and wellWp.worldX), tostring(wellWp and wellWp.depthAlignTolerance)))

	-- 6.7 演练关各目标光环「进圈即刷新」+ 掩体零纵深死区
	local tutRun2 = runmod.createRun(20261204, "tutorial")
	local pTut = new(playmod.Play, tutmod.TUTORIAL_ROOM, nil, tutRun2)
	local tDir = pTut.tutorialDirector
	local s1Wp = pTut.tutorialGuide.waypoints[1]
	-- 第 1 节：踩进光环左沿内侧 + 纵深刚好 32-18=14 即推进
	pTut.player.x = s1Wp.worldX - s1Wp.groundRingRadius + 1
	pTut.player.depth = s1Wp.depth - s1Wp.depthAlignTolerance
	pTut:update(DT, inp)
	local s1Ok = tDir.step == 2

	-- 第 2 节：踩进石垒光环左沿内侧 + 纵深容差边界（18）按住 Shift 可成功贴靠掩体
	local s2Wp = pTut.tutorialGuide.waypoints[1]
	pTut.player.x = s2Wp.worldX - s2Wp.groundRingRadius + 1
	pTut.player.depth = s2Wp.depthAlignTolerance
	inp.cover.held = true
	pTut:update(DT, inp)
	local s2CoverOk = pTut.coverHug == true
	inp.cover.held = false

	-- 第 4 节：蹲进矮拱光环中心即刻刷新到瓶架拾瓶（无需走出 x=1286），踩进终点光环左沿即完成
	tDir:enterStep(pTut, 4, true)
	local s4ArchWp = pTut.tutorialGuide.waypoints[1]
	pTut.player.x = s4ArchWp.worldX
	pTut.player.y = 0
	pTut.player.depth = 0
	inp.crouch.held = true
	pTut:update(DT, inp)
	inp.crouch.held = false
	local s4ArchOk = pTut.tutorialGuide.waypoints[1] ~= nil and pTut.tutorialGuide.waypoints[1].id == "tut_s4_bottle"

	pTut.scavState = "walk"
	pTut:update(DT, inp)
	local s4ExitWp = pTut.tutorialGuide.waypoints[1]
	pTut.player.x = s4ExitWp.worldX - s4ExitWp.groundRingRadius + 1
	pTut:update(DT, inp)
	local s4ExitOk = tDir.completed == true

	check("6.7 演练关第1/2/4节目标光环全部进圈即触发且零掩体纵深死区",
		s1Ok and s2CoverOk and s4ArchOk and s4ExitOk,
		string.format("s1=%s s2Cover=%s s4Arch=%s s4Exit=%s",
			tostring(s1Ok), tostring(s2CoverOk), tostring(s4ArchOk), tostring(s4ExitOk)))

	-- 6.8 城门 / C1 / C2 纵深容差统一 <= INTERACT_DEPTH_REACH（18），且博物馆走廊到位明确提示 [E]
	local rGate = runmod.createRun(20261204, "official")
	local pGate = new(playmod.Play, rooms.GATE_ROOM, nil, rGate)
	pGate.phase = "gate-idle"
	local gwTol = guideMod.resolveObjectiveGuide(pGate, true).waypoints[1].depthAlignTolerance or 99
	pGate.phase = "gate-hold"
	local gbWp = nil
	for _, w in ipairs(guideMod.resolveObjectiveGuide(pGate, true).waypoints) do
		if w.id == "gate_barricade" then gbWp = w end
	end
	pGate.phase = "gate-send"
	local gdTol = guideMod.resolveObjectiveGuide(pGate, true).waypoints[1].depthAlignTolerance or 99

	local rMus = runmod.createRun(20261204, "official")
	local pMus = new(playmod.Play, rooms.MUSEUM_ROOM, nil, rMus)
	pMus.phase = "museum-hall"
	pMus.player.x = pMus.ox + rooms.MUSEUM_ROOM.story.museum.hallX
	local gMus = guideMod.resolveObjectiveGuide(pMus, true)
	check("6.8 城门三态纵深容差均<=18 且博物馆走廊到点明确切为 [E] 交互引导",
		gwTol <= REACH_DEPTH and gdTol <= REACH_DEPTH
		and gbWp ~= nil and (gbWp.depthAlignTolerance or 0) > 0 and gbWp.depthAlignTolerance <= REACH_DEPTH
		and gMus.waypoints[1] ~= nil and gMus.waypoints[1].category == "interact"
		and gMus.headline:find("%[E%]") ~= nil,
		string.format("gw=%s gb=%s gd=%s musCat=%s",
			tostring(gwTol), tostring(gbWp and gbWp.depthAlignTolerance), tostring(gdTol),
			tostring(gMus.waypoints[1] and gMus.waypoints[1].category)))
end

-- ============================================================================
-- 7. 无缝 2D 长卷全步骤连续引导覆盖（city_night 4 区 + north_road 3 区 + 提示防叠）
-- ============================================================================
print("== 7. 无缝 2D 长卷全步骤连续光标指引与方向准确性 ==")
do
	local adapter = require("Script.watch.fe.adapter")
	local function hasPrimary(g)
		if g == nil or g.waypoints == nil or #g.waypoints == 0 then return false end
		for _, w in ipairs(g.waypoints) do
			if w.primary == true then return true end
		end
		return false
	end

	-- 7.1 city_night 全部 4 个选章入口及每一推进子步骤均必须产出有效 primary 信标（永不空白）
	local rCn = runmod.createRun(20261206, "chapter")
	local pCn = new(playmod.Play, rooms.CITY_NIGHT_ROOM, nil, rCn)
	-- Zone 0: 逃柜 -> 递袋 -> 出屋门 -> 踏入后院(x=700)
	pCn.phase = "prologue-escape"
	local gZ0Esc = guideMod.resolveObjectiveGuide(pCn, true)
	pCn:applyCityNightZone(0)
	local gZ0Wait = guideMod.resolveObjectiveGuide(pCn, true)
	pCn.phase = "prologue-follow"
	local gZ0Fol = guideMod.resolveObjectiveGuide(pCn, true)
	pCn.phase = "city-explore"; pCn.player.x = 700
	local gZ0Yard = guideMod.resolveObjectiveGuide(pCn, true)
	check("7.1a city_night 序章周宅与后院 4 步均有 primary 信标",
		hasPrimary(gZ0Esc) and hasPrimary(gZ0Wait) and hasPrimary(gZ0Fol)
		and hasPrimary(gZ0Yard) and gZ0Yard.waypoints[1].worldX == 930,
		string.format("esc=%d wait=%d fol=%d yard=%d(x=%.0f)",
			#gZ0Esc.waypoints, #gZ0Wait.waypoints, #gZ0Fol.waypoints, #gZ0Yard.waypoints,
			gZ0Yard.waypoints[1] and gZ0Yard.waypoints[1].worldX or -1))

	-- Zone 1 选章直达（出生 x=990 无近敌 -> 指向石牌楼 2880；走近 1100 遇敌 -> 动态锁定敌兵 1520）
	pCn:applyCityNightZone(1)
	local gZ1Spawn = guideMod.resolveObjectiveGuide(pCn, true)
	pCn.player.x = 1100
	local gZ1Combat = guideMod.resolveObjectiveGuide(pCn, true)
	check("7.1b city_night 西市街市首帧即有石牌楼指引，接敌后动态切换至敌兵坐标",
		hasPrimary(gZ1Spawn) and gZ1Spawn.waypoints[1].worldX == 2880
		and hasPrimary(gZ1Combat) and gZ1Combat.waypoints[1].category == "combat" and gZ1Combat.waypoints[1].worldX == 1520,
		string.format("spawnX=%.0f combatCat=%s combatX=%.0f",
			gZ1Spawn.waypoints[1] and gZ1Spawn.waypoints[1].worldX or -1,
			tostring(gZ1Combat.waypoints[1] and gZ1Combat.waypoints[1].category),
			gZ1Combat.waypoints[1] and gZ1Combat.waypoints[1].worldX or -1))

	-- Zone 2 选章直达（出生 2790 接敌 3290 -> 战斗标；清敌 -> c1_latch 3746；抬闩 -> 进粮棚 3920；
	-- 推车未握柄 -> 车柄；握柄中 -> 轮窝 4940；落窝未抬闩 -> c2_latch 5056；抬闩 -> 北城门广场 5560）
	pCn:applyCityNightZone(2)
	local gZ2Spawn = guideMod.resolveObjectiveGuide(pCn, true)
	for _, e in ipairs(pCn.enemies) do
		if e.x < 3826 then e.alive = false end
	end
	local gZ2Latch1 = guideMod.resolveObjectiveGuide(pCn, true)
	pCn.run.c1Latch = true
	local gZ2Enter = guideMod.resolveObjectiveGuide(pCn, true)
	pCn.player.x = 4500
	for _, e in ipairs(pCn.enemies) do e.alive = false end
	local gZ2Cart = guideMod.resolveObjectiveGuide(pCn, true)
	pCn.gripping = true
	local gZ2Grip = guideMod.resolveObjectiveGuide(pCn, true)
	pCn.gripping = false; pCn.cartDocked = true
	local gZ2Latch2 = guideMod.resolveObjectiveGuide(pCn, true)
	pCn.run.c2Latch = true
	local gZ2Exit = guideMod.resolveObjectiveGuide(pCn, true)
	check("7.1c city_night 牌楼官仓 7 个推进子步全程连续准确（含推车切轮窝与出门赴城门）",
		hasPrimary(gZ2Spawn) and gZ2Spawn.waypoints[1].category == "combat"
		and hasPrimary(gZ2Latch1) and gZ2Latch1.waypoints[1].id == "cn_c1_latch"
		and hasPrimary(gZ2Enter) and gZ2Enter.waypoints[1].id == "cn_granary_enter"
		and hasPrimary(gZ2Cart) and gZ2Cart.waypoints[1].id == "cn_cart"
		and hasPrimary(gZ2Grip) and gZ2Grip.waypoints[1].id == "cn_cart_dock" and gZ2Grip.waypoints[1].worldX == 4940
		and hasPrimary(gZ2Latch2) and gZ2Latch2.waypoints[1].id == "cn_c2_latch"
		and hasPrimary(gZ2Exit) and gZ2Exit.waypoints[1].id == "cn_gate_square",
		string.format("sp=%s l1=%s en=%s ct=%s gr=%s l2=%s ex=%s",
			tostring(gZ2Spawn.waypoints[1] and gZ2Spawn.waypoints[1].category),
			tostring(gZ2Latch1.waypoints[1] and gZ2Latch1.waypoints[1].id),
			tostring(gZ2Enter.waypoints[1] and gZ2Enter.waypoints[1].id),
			tostring(gZ2Cart.waypoints[1] and gZ2Cart.waypoints[1].id),
			tostring(gZ2Grip.waypoints[1] and gZ2Grip.waypoints[1].id),
			tostring(gZ2Latch2.waypoints[1] and gZ2Latch2.waypoints[1].id),
			tostring(gZ2Exit.waypoints[1] and gZ2Exit.waypoints[1].id)))

	-- Zone 3 北城门（出生 5580 在绞盘 5798 左侧 -> 提示“→ 前往右侧绞盘”；gate-hold / gate-send / gate-wait / gate-walk 全有信标）
	pCn:applyCityNightZone(3)
	pCn.partner.x = pCn.room.story.gate.waitX
	local gZ3Idle = guideMod.resolveObjectiveGuide(pCn, true)
	local wpZ3Right = adapter.deriveWorldPrompt(pCn)
	pCn.phase = "gate-hold"; pCn.coverHug = true; pCn.coverBlocking = true; pCn.enemies = {}
	local gZ3HoldGap = guideMod.resolveObjectiveGuide(pCn, true)
	pCn.phase = "gate-send"
	local gZ3Send = guideMod.resolveObjectiveGuide(pCn, true)
	pCn.phase = "gate-wait"; pCn.childMode = true
	local gZ3Wait = guideMod.resolveObjectiveGuide(pCn, true)
	pCn.phase = "gate-walk"
	local gZ3Walk = guideMod.resolveObjectiveGuide(pCn, true)
	check("7.1d city_night 北城门绞盘左右方向准确且五阶段（含波次间隙/牵手/出城）全有信标",
		hasPrimary(gZ3Idle) and gZ3Idle.headline:find("右侧绞盘", 1, true) ~= nil
		and wpZ3Right ~= nil and wpZ3Right.keyTag == "→"
		and hasPrimary(gZ3HoldGap) and hasPrimary(gZ3Send) and hasPrimary(gZ3Wait) and hasPrimary(gZ3Walk),
		string.format("tag=%s hold=%d send=%d wait=%d walk=%d",
			tostring(wpZ3Right and wpZ3Right.keyTag), #gZ3HoldGap.waypoints, #gZ3Send.waypoints, #gZ3Wait.waypoints, #gZ3Walk.waypoints))

	-- 7.2 north_road 全部 3 个选章入口及全部子步骤均产出有效 primary 信标
	local rNr = runmod.createRun(20261206, "chapter")
	rNr.story.route = "soldier"; rNr.story.settled = true
	local pNr = new(playmod.Play, rooms.NORTH_ROAD_ROOM, nil, rNr)
	pNr:applyNorthRoadZone(0)
	local gNr0Start = guideMod.resolveObjectiveGuide(pNr, true)
	pNr.northCarryDone = true; pNr.carryOn = true; pNr.player.x = 900 -- 1280 敌兵在 520 警戒带内
	local gNr0Combat = guideMod.resolveObjectiveGuide(pNr, true)
	pNr.player.x = 2050 -- 清过山坡敌后赴山腰避风棚 2460
	for _, e in ipairs(pNr.enemies) do
		if e.x < 2460 then e.alive = false end
	end
	local gNr0Travel = guideMod.resolveObjectiveGuide(pNr, true)
	pNr:applyNorthRoadZone(1)
	local gNr1Bench = guideMod.resolveObjectiveGuide(pNr, true)
	pNr.run.story.craftedWeapon = "long_gun"
	local gNr1Crafted = guideMod.resolveObjectiveGuide(pNr, true)
	pNr:applyNorthRoadZone(2)
	local gNr2Start = guideMod.resolveObjectiveGuide(pNr, true)
	pNr.player.x = 3700 -- 4040 危崖火器手在警戒带内
	local gNr2Combat = guideMod.resolveObjectiveGuide(pNr, true)
	check("7.2 north_road 三区全 7 个状态（石阶/背负行进/山道接敌/工台/改制离棚/破晓绝壁/塔前接敌）均有 primary 信标",
		hasPrimary(gNr0Start) and gNr0Start.waypoints[1].worldX == 760
		and hasPrimary(gNr0Travel) and gNr0Travel.waypoints[1].worldX == 2460
		and hasPrimary(gNr0Combat) and gNr0Combat.waypoints[1].category == "combat"
		and hasPrimary(gNr1Bench) and gNr1Bench.waypoints[1].id == "nr_bench"
		and hasPrimary(gNr1Crafted) and gNr1Crafted.waypoints[1].id == "nr_leave_shelter"
		and hasPrimary(gNr2Start) and gNr2Start.waypoints[1].worldX == 5440
		and hasPrimary(gNr2Combat) and gNr2Combat.waypoints[1].category == "combat",
		string.format("s0=%.0f tr=%.0f c0=%s b1=%s cr=%s s2=%.0f c2=%s",
			gNr0Start.waypoints[1] and gNr0Start.waypoints[1].worldX or -1,
			gNr0Travel.waypoints[1] and gNr0Travel.waypoints[1].worldX or -1,
			tostring(gNr0Combat.waypoints[1] and gNr0Combat.waypoints[1].category),
			tostring(gNr1Bench.waypoints[1] and gNr1Bench.waypoints[1].id),
			tostring(gNr1Crafted.waypoints[1] and gNr1Crafted.waypoints[1].id),
			gNr2Start.waypoints[1] and gNr2Start.waypoints[1].worldX or -1,
			tostring(gNr2Combat.waypoints[1] and gNr2Combat.waypoints[1].category)))

	-- 7.3 北塔双人线角色印应为 zhoushu，且城外远距不再弹出重复的「红布车右柄」WorldPrompt
	local rTow = runmod.createRun(20261206, "chapter")
	rTow.story.route = "soldier"; rTow.story.settled = true
	local pTow = new(playmod.Play, rooms.TOWER_ROOM, nil, rTow)
	pTow.phase = "tower-wait"
	local gTowWait = guideMod.resolveObjectiveGuide(pTow, true)
	pTow.phase = "tower-enter"
	local gTowEnter = guideMod.resolveObjectiveGuide(pTow, true)

	local rOut2 = runmod.createRun(20261206, "chapter")
	rOut2.story.route = "child"; rOut2.story.settled = true
	local pOut2 = new(playmod.Play, rooms.OUTSIDE_ROOM, nil, rOut2)
	local wpOutSpawn = adapter.deriveWorldPrompt(pOut2)
	check("7.3 北塔双人线角色印为 zhoushu 且 outside 出生不重复弹出远距红布车胶囊",
		gTowWait.actorRole == "zhoushu" and gTowEnter.actorRole == "zhoushu" and wpOutSpawn == nil,
		string.format("waitRole=%s enterRole=%s outPrompt=%s",
			tostring(gTowWait.actorRole), tostring(gTowEnter.actorRole), tostring(wpOutSpawn and wpOutSpawn.label)))
end

print(string.format("GUIDANCE & TUTORIAL VERIFY PASS %d / FAIL %d", pass, fail))
assert(fail == 0, "guidance & tutorial verification failed")
