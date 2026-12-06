-- PR 3 验收（2/2）：局中存档（session.txt）原子落盘、跨重启续读、损坏隔离、来源隔离与通关清理
local testStorage <close> = require("tools.test-storage")("session-save")
local Dora = require("Dora")
local Content = Dora.Content
local new = require("lualib_bundle").__TS__New
local app = require("Script.watch.app")
local rooms = require("Script.watch.rooms")
local playmod = require("Script.watch.play")
local runmod = require("Script.watch.run")
local savemod = require("Script.watch.save")
local inputmod = require("Script.watch.input")

local pass, fail = 0, 0
local function check(tag, cond, detail)
	if cond then
		pass = pass + 1
		print(string.format("PASS session: %-44s %s", tag, detail or ""))
	else
		fail = fail + 1
		print(string.format("FAIL session: %-44s %s", tag, detail or ""))
	end
end

local function absOf(rel)
	return Content.writablePath .. "/" .. rel
end

local function overrideFileOps(overrides)
	local ops = {}
	for _, name in ipairs({"exist", "load", "save", "copy", "remove", "isdir", "mkdir"}) do
		ops[name] = overrides[name] or function(_, ...) return Content[name](Content, ...) end
	end
	savemod.setFileOpsForTest(ops)
end

local origSave = savemod.getSaveFile()
local origSess = savemod.getSessionFile()
local TEST_ARCHIVE = "watch-save/test-pr3-archive.txt"
local TEST_SESSION = "watch-save/test-pr3-session.txt"

local function cleanupFiles()
	for _, rel in ipairs({
		TEST_ARCHIVE, TEST_ARCHIVE .. ".tmp", TEST_ARCHIVE .. ".prev",
		TEST_SESSION, TEST_SESSION .. ".tmp", TEST_SESSION .. ".prev",
		TEST_SESSION .. ".corrupt", TEST_SESSION .. ".unsupported",
	}) do
		local p = absOf(rel)
		if Content:exist(p) then Content:remove(p) end
	end
end

cleanupFiles()
savemod.setSaveFile(TEST_ARCHIVE)
savemod.setSessionFile(TEST_SESSION)

-- 1. 空状态无局中存档
check("1.1 初始无局中存档", savemod.hasSessionSave() == false)
local emptyRes = savemod.loadSession()
check("1.2 读取缺失局中存档返回 missing", emptyRes.status == "missing" and emptyRes.state == nil)

-- 2. 风台数数中段（countTick=720）落盘并读回
do
	local r = runmod.createRun(20261124, "official", runmod.createArchive())
	r.story.route = "child"; r.story.settled = true
	r.story.hp = 2; r.story.maxHp = 3; r.story.hpAtGate = 2; r.story.maxHpAtGate = 3
	r.story.phase = "gate-count"; r.story.countTick = 720
	local p = new(playmod.Play, rooms.GATE_ROOM, nil, r)
	local snap = p:exportSession()
	check("2.1 导出风台局中快照字段完整",
		snap.roomKey == "gate" and snap.route == "child" and snap.countTick == 720 and snap.hp == 2 and snap.hpAtGate == 2)
	check("2.2 saveSession 原子落盘成功", savemod.saveSession(snap) == true and savemod.hasSessionSave() == true)
	local loaded = savemod.loadSession()
	check("2.3 loadSession 精确读回同一拍与锁存血量",
		loaded.status == "ok" and loaded.state ~= nil
		and loaded.state.roomKey == "gate"
		and loaded.state.countTick == 720
		and loaded.state.hpAtGate == 2 and loaded.state.settled == true)
end

-- 3. 完整 app.start + continueStory() 续读：恢复工台改制武器、背包材料与已拾取记录
do
	local appRoot = Dora.Node()
	app.start(appRoot, 1, "title")
	local wf = package.loaded["watch.fe"]
	wf.useTestSave(TEST_ARCHIVE)
	wf.useTestSession(TEST_SESSION)

	-- 构造一笔 escort3 制后快照并落盘
	local arch = { childCleared = true, soldierCleared = true, artifactOwned = true, museumPhase = "done", museumSeen = true }
	savemod.saveSave(arch)
	wf.useTestSave(TEST_ARCHIVE)
	wf.useTestSession(TEST_SESSION)

	local r = runmod.createRun(20261124, "official", arch)
	r.story.route = "soldier"; r.story.settled = true
	r.story.hp = 3; r.story.maxHp = 3; r.story.hpAtGate = 3; r.story.maxHpAtGate = 3
	r.story.carry = true; r.story.craftedWeapon = "guide_lantern_gun"; r.story.equippedWeapon = "time_shuttler"
	r.story.segments["escort1"] = true; r.story.segments["escort2"] = true
	r.inventory.wood = 1; r.inventory.bell = 2
	r.taken["e2_wood_a"] = true
	local p3 = new(playmod.Play, rooms.ESCORT3_ROOM, { checkpoint = 960 }, r)
	savemod.saveSession(p3:exportSession())

	check("3.1 存在局中存档时 hasSessionSave 为真", wf.hasSessionSave() == true)
	local resumed = wf.continueStory()
	check("3.2 continueStory 精确恢复房间、检查点、材料、武器与已拾取项",
		resumed ~= nil
		and resumed.room.key == "escort3"
		and resumed.checkpoint == 960
		and resumed.equippedWeapon == "time_shuttler"
		and resumed.run.story.craftedWeapon == "guide_lantern_gun"
		and resumed.inventory.wood == 1 and resumed.inventory.bell == 2
		and resumed.run.taken["e2_wood_a"] == true
		and resumed.run.story.segments["escort2"] == true,
		resumed and string.format("room=%s cp=%d eq=%s wood=%d bell=%d",
			resumed.room.key, resumed.checkpoint, resumed.equippedWeapon, resumed.inventory.wood, resumed.inventory.bell) or "nil")

	-- 4. 章节预览不覆盖正式局中档
	local beforeText = Content:load(absOf(TEST_SESSION))
	wf.previewChapter(2)
	check("4.1 章节预览调用 saveSessionNow 被拒绝且不改正式局中档",
		wf.saveSessionNow() == false and Content:load(absOf(TEST_SESSION)) == beforeText)

	-- 5. 清除局中档后标题不再显示继续游戏
	check("5.1 clearSessionNow 清除成功", wf.clearSessionNow() == true and wf.hasSessionSave() == false)
	check("5.2 标题菜单 hasSession 同步关闭", wf.getFrontend().menus.hasSession == false)

	for _, route in ipairs({"child", "soldier"}) do
		local towerRun = runmod.createRun(20261124, "official", arch)
		towerRun.story.route, towerRun.story.settled = route, true
		towerRun.story.phase, towerRun.story.segments.tower_door = "tower-desk", true
		local tower = new(playmod.Play, rooms.TOWER_ROOM, nil, towerRun)
		for _, savedX in ipairs({-1, 540, 605}) do
			local snap = tower:exportSession()
			snap.playerX, snap.playerY = savedX, 0
			assert(savemod.saveSession(snap))
			local restored = assert(wf.continueStory())
			local x = restored.player.x
			local edge = restored.ox + rooms.TOWER_DESK.x - restored.player.w / 2
			local input = new(inputmod.Input)
			input.moveX = -1
			for _ = 1, 6 do restored:update(playmod.STEP, input) end
			local moved = restored.player.x < x
			input.moveX = 1
			for _ = 1, 24 do restored:update(playmod.STEP, input) end
			input.moveX, input.interact.held = 0, true
			for _ = 1, 40 do restored:update(playmod.STEP, input) end
			check("5.3 值夜桌续读可走开、返回并交物 " .. route .. "/" .. savedX,
				x == (savedX == 540 and savedX or edge) and moved and restored.phase == "tower-given")
		end
	end

	for _, ticks in ipairs({5, 18}) do
		local r = runmod.createRun(42, "official", arch)
		r.story.route, r.story.settled = "child", true
		local tower = new(playmod.Play, rooms.TOWER_ROOM, nil, r)
		local input = new(inputmod.Input)
		tower.player.x = 414
		input.interact.pressed = true
		tower:update(playmod.STEP, input)
		input.interact.pressed = false
		for _ = 1, ticks do tower:update(playmod.STEP, input) end
		assert(tower.phase == "tower-knock" and tower.phaseTick == ticks)
		assert(savemod.saveSession(tower:exportSession()))
		local restored = assert(wf.continueStory())
		local inTime = restored.phase == tower.phase and restored.phaseTick == ticks and restored.knocks == tower.knocks
		for _ = ticks + 1, rooms.TOWER_ROOM.story.tower.knockTicks do restored:update(playmod.STEP, input) end
		check("北塔叩门中续读可按剩余拍数自动开门 " .. ticks,
			inTime and restored.phase == "tower-enter" and restored.knocks == 2)
	end
	for _, route in ipairs({"child", "soldier"}) do
		local r = runmod.createRun(42, "official", arch)
		r.story.route, r.story.settled = route, true
		r.story.phase, r.story.segments.tower_door = "tower-desk", true
		local tower = new(playmod.Play, rooms.TOWER_ROOM, nil, r)
		local input = new(inputmod.Input)
		input.interact.held = true
		for _ = 1, 36 do tower:update(playmod.STEP, input) end
		input.interact.held = false
		for _ = 1, 130 do tower:update(playmod.STEP, input) end
		assert(tower.phase == "tower-given" and tower.phaseTick == 130)
		assert(savemod.saveSession(tower:exportSession()))
		local restored = assert(wf.continueStory())
		local progress = restored.phaseTick == 130 and restored.endingLines[1] == "小满"
			and restored.endingLines[2] == (route == "soldier" and "周戍" or "")
		for _ = 1, 50 do restored:update(playmod.STEP, input) end
		check("北塔交物后续读保留簿上姓名及结局时序 " .. route, progress and restored.phase == "tower-end")
	end

	-- 守点跨过第二批前一拍保存，读取后只补到点的新一批。
	do
		local gate = new(playmod.Play, rooms.GATE_ROOM, nil, runmod.createRun(42, "official", arch))
		local ctrl = new(inputmod.Input)
		local g = gate.room.story.gate
		gate.player.x, gate.partner.x = g.winchX, g.waitX
		for _ = 1, 2 do gate:update(playmod.STEP, ctrl) end
		assert(gate.gateTick == 1 and #gate.enemies == 1, gate.phase .. "/" .. gate.gateTick)
		gate.enemies[1].alive = false
		for _ = 2, 540 do gate:update(playmod.STEP, ctrl) end
		assert(gate.phase == "gate-hold" and gate.gateTick == 540 and #gate.enemies == 1)
		assert(savemod.saveSession(gate:exportSession()))
		local restored = assert(wf.continueStory())
		restored:update(playmod.STEP, ctrl)
		check("守点续读不复活已击倒的敌兵，下一批准时出现", restored.phase == "gate-hold"
			and restored.gateTick == 541 and #restored.enemies == 2 and not restored.enemies[1].alive
			and restored.enemies[2].alive and restored.partner.x == g.waitX)
		if restored.phase == "gate-hold" and #restored.enemies == 2 then
			restored.enemies[2].warnT, restored.enemies[2].fireCd, restored.invulnT = 4, 0, 9
			assert(savemod.saveSession(restored:exportSession()))
			local nextLoad = assert(wf.continueStory())
			check("守点续读保留敌兵开火预警和玩家受击保护", #nextLoad.enemies == 2
				and nextLoad.enemies[2].warnT == 4 and nextLoad.enemies[2].fireCd == 0 and nextLoad.invulnT == 9)
		end
		local legacy = gate:exportSession()
		assert(savemod.saveSession(legacy))
		local path = absOf(TEST_SESSION)
		assert(Content:save(path, (Content:load(path):gsub("\ngateEnemies=[^\n]*", ""))))
		local old = assert(wf.continueStory())
		check("旧城门档沿用已守时间，重建已到场波次", old.phase == "gate-hold"
			and old.gateTick == 540 and #old.enemies == 1 and old.enemies[1].alive)
		-- 最后一拍四批已清空，续读应进入门边送别并保留锁线前的血量。
		for _, mark in ipairs({541, 901, 1501}) do
			gate.gateTick = mark - 1
			gate:update(playmod.STEP, ctrl)
			gate.enemies[#gate.enemies].alive = false
		end
		gate.gateTick, gate.hp = g.holdTicks - 1, 2
		assert(savemod.saveSession(gate:exportSession()))
		local last = assert(wf.continueStory())
		last:update(playmod.STEP, ctrl)
		check("读回最后一拍后进入送别，保留血量且尚未锁线", last.phase == "gate-send"
			and last.gateTick == g.holdTicks and #last.enemies == 0 and last.hpAtGate == 2 and not last.storySettled)
		gate:gateFailed()
		assert(savemod.saveSession(gate:exportSession()))
		local retry = assert(wf.continueStory())
		ctrl.interact.held, ctrl.interact.pressed = true, true
		retry:update(playmod.STEP, ctrl)
		local waited = retry.phase == "gate-idle" and retry.gateNeedConfirm and retry.gateFailCount == 1
		ctrl.interact.held, ctrl.interact.pressed = false, false
		retry:update(playmod.STEP, ctrl)
		ctrl.interact.held, ctrl.interact.pressed = true, true
		retry:update(playmod.STEP, ctrl)
		check("倒地存档等玩家松开并重新确认才开始守点", waited and retry.phase == "gate-hold" and retry.gateTick == 0)
	end

	-- 在石阶前及背起小满后分别落盘，从标题续读后实际走到首场护送。
	for _, carrying in ipairs({false, true}) do
		local run = runmod.createRun(41, "official", arch)
		run.story.route, run.story.settled, run.story.handDone = "soldier", true, true
		local path = new(playmod.Play, rooms.GATE_PATH_ROOM, nil, run)
		local ctrl = new(inputmod.Input)
		ctrl.moveX, ctrl.moveY = 1, -1
		for _ = 1, 1200 do
			path:update(playmod.STEP, ctrl)
			if carrying and path.carryOn and path.phaseTick >= 8 then break end
			if not carrying and path.player.x >= path.ox + 700 then break end
		end
		assert(path.carryOn == carrying and path.wantRoom == "", path.phase .. "/" .. path.player.x)
		local ticks = path.phaseTick
		assert(savemod.saveSession(path:exportSession()))
		local restored = assert(wf.continueStory())
		local starts = 0
		local sameStage = restored.phase == path.phase and restored.phaseTick == ticks
		for _ = 1, 1000 do
			restored:update(playmod.STEP, ctrl)
			for _, event in ipairs(restored:drainEvents()) do
				if event.name == "carryStart" then starts = starts + 1 end
			end
			if restored.wantRoom ~= "" then break end
		end
		check("高石阶续读能走进首场护送，背起事件只触发一次 " .. tostring(carrying),
			sameStage and restored.wantRoom == "escort1" and starts == (carrying and 0 or 1),
			string.format("phase=%s x=%.1f next=%s events=%d", restored.phase, restored.player.x, restored.wantRoom, starts))
	end

	-- 普通与钉过木楔的摊挡各挨一枪，读回后都应按剩余耐久破坏。
	for _, reinforced in ipairs({false, true}) do
		local stage = new(playmod.Play, rooms.S2_DRYGOODS, nil, runmod.createRun(52, "official", arch))
		local input = new(inputmod.Input)
		stage.player.x, stage.player.depth = stage.ox + 432, 0
		if reinforced then
			stage.inventory.wedge = 1
			input.interact.pressed = true
			stage:update(playmod.STEP, input)
			input.interact.pressed = false
		end
		local function shootWood(sim)
			sim.worldMapper = function() return {x = sim.ox + 466, y = 20} end
			input.fire.pressed = true
			sim:update(playmod.STEP, input)
			input.fire.pressed = false
		end
		shootWood(stage)
		local hp = reinforced and 2 or 1
		assert(stage:findBox("s2_wood").breakable.hp == hp)
		assert(savemod.saveSession(stage:exportSession()))
		local restored = assert(wf.continueStory())
		local wood = restored:findBox("s2_wood")
		check("布行受损摊挡续读保留剩余耐久 " .. tostring(reinforced), wood.breakable.hp == hp,
			string.format("hp=%d expected=%d", wood.breakable.hp, hp))
		for shot = 1, hp do
			if shot > 1 then
				for _ = 1, 60 do restored:update(playmod.STEP, input) end
			end
			shootWood(restored)
		end
		check("布行受损摊挡按剩余枪数撤掉碰撞 " .. tostring(reinforced), wood.broken == true)
	end

	-- 在正式局抬闩并存盘，重新建房后带同伴走过侧门出口。
	local yard = new(playmod.Play, rooms.C1_YARD, nil, runmod.createRun(41, "official", arch))
	local controls = new(inputmod.Input)
	yard.player.x, yard.player.depth = yard.ox + 1740, 32
	controls.interact.pressed = true
	yard:update(playmod.STEP, controls)
	assert(yard.run.c1Latch and yard.objectiveDone)
	assert(savemod.saveSession(yard:exportSession()))
	local savedYard = assert(Content:load(absOf(TEST_SESSION)))
	for _, format in ipairs({"现行", "旧版无道具字段"}) do
		if format == "旧版无道具字段" then
			assert(Content:save(absOf(TEST_SESSION), (savedYard:gsub("\nprops=[^\n]*", ""))))
		end
		local resumedYard = assert(wf.continueStory())
		controls.interact.pressed, controls.moveX = false, 1
		for _ = 1, 1800 do
			resumedYard:update(playmod.STEP, controls)
			if resumedYard.wantRoom ~= "" then break end
		end
		check("候检院抬闩后续读，走过侧门进军粮棚 " .. format, resumedYard.run.c1Latch
			and resumedYard.run.joined and resumedYard.wantRoom == "c2-granary")
	end

	-- 旧版暗渠两侧原本是空地。两堵新侧壁不应卡住续读后的第一步。
	local villageRun = runmod.createRun(17, "official", arch)
	villageRun.story.route, villageRun.story.settled = "child", true
	local village = new(playmod.Play, rooms.VILLAGE_ROOM, nil, villageRun)
	for _, point in ipairs({{560, 0, 36, true}, {640, 0, 36, true},
		{560, 0, 0, false}, {640, 56, 36, false}, {600, 0, 36, false}}) do
		local x, y, depth, inWall = table.unpack(point)
		local snap = village:exportSession()
		snap.playerX, snap.playerY, snap.playerDepth = x, y, depth
		assert(savemod.saveSession(snap))
		local restored = assert(wf.continueStory())
		local pos = restored.player
		if inWall then
			local input = new(inputmod.Input)
			input.moveX = -1
			for _ = 1, 6 do restored:update(playmod.STEP, input) end
			check("5.4 旧档暗渠侧壁可立即走开 " .. x, pos.x < x - 1)
		else
			check("5.5 暗渠附近正常存档保留原位 " .. x .. "/" .. y .. "/" .. depth,
				pos.x == x and pos.y == y and pos.depth == depth)
		end
	end

	appRoot:cleanup()
end

-- 6. 损坏局中档能自动从 .prev 恢复，无 .prev 时隔离备份并报 corrupt
do
	local r = runmod.createRun(20261124, "official", runmod.createArchive())
	r.story.route = "child"; r.story.settled = true
	local p = new(playmod.Play, rooms.VILLAGE_ROOM, nil, r)
	savemod.saveSession(p:exportSession())
	-- 写第二次生成 .prev
	r.story.segments["outside_cart"] = true
	savemod.saveSession(p:exportSession())
	-- 破坏主文件，应自动从 .prev 恢复
	Content:save(absOf(TEST_SESSION), "corrupted-garbage\n")
	local rec = savemod.loadSession()
	check("6.1 主局中档损坏时自动从 .prev 恢复",
		rec.status == "ok" and rec.recovered == true and rec.state ~= nil and rec.state.roomKey == "village",
		"status=" .. rec.status .. " rec=" .. tostring(rec.recovered))

	-- 同时删 .prev 并破坏主文件，报 corrupt 且保留备份
	Content:remove(absOf(TEST_SESSION .. ".prev"))
	Content:save(absOf(TEST_SESSION), "broken-without-prev\n")
	local bad = savemod.loadSession()
	check("6.2 无 .prev 损坏时报告 corrupt 并隔离备份",
		bad.status == "corrupt" and bad.backup ~= "" and Content:exist(bad.backup) == true)
end

-- 7. 自动档与手动档共用的跨版本、恢复和删除边界。槽位跟随隔离测试路径。
do
	local slot = 1
	local path = absOf(savemod.getSlotFile(slot))
	local lf = "version=1\nroomKey=gate\nroute=child\nhp=2\nmaxHp=3\n"
	local future = "version=9\nroomKey=future-room\n"
	local snap = assert(savemod.parseSession(lf).state)
	local function write(target, text) assert(Content:save(target, text)) end
	local unknownRoom = "version=1\nroomKey=annex-from-another-build\nhp=2\n"
	for _, id in ipairs({"auto", slot}) do
		local file = absOf(savemod.getSlotFile(id))
		write(file, unknownRoom)
		write(file .. ".prev", lf)
		local row = savemod.listSaveSlots()[id == "auto" and 1 or 2]
		check("关卡缺失的槽不提供续读 " .. id, not row.exists and row.status == "unsupported" and not savemod.hasSlotSave(id))
		local result = savemod.loadSlot(id)
		check("读取和覆盖均保留其他版本的关卡 " .. id, result.status == "unsupported"
			and result.state == nil and not savemod.saveSlot(id, snap) and Content:load(file) == unknownRoom)
		assert(savemod.deleteSlot(id))
	end
	local allRoomsReadable = true
	for _, room in ipairs(rooms.ROOMS) do
		local parsedRoom = savemod.parseSession("version=1\nroomKey=" .. room.key .. "\n")
		allRoomsReadable = allRoomsReadable and parsedRoom.ok and parsedRoom.state.roomKey == room.key
	end
	check("当前关卡及旧灰盒存档仍可识别", allRoomsReadable)
	write(path, lf)
	local badSnap = assert(savemod.parseSession(lf).state)
	badSnap.roomKey = "annex-from-another-build"
	check("写入未知关卡快照时保留原槽", not savemod.saveSlot(slot, badSnap) and Content:load(path) == lf)
	assert(savemod.deleteSlot(slot))
	local dateOk, dateText = pcall(savemod.formatSavedAt, 99999999999999999)
	check("异常时间戳仍能显示槽位", dateOk and type(dateText) == "string")
	local crlf = lf:gsub("\n", "\r\n")
	local parsed = savemod.parseSession(crlf .. "roomKey=duplicate\r\n")
	check("7.1 CRLF 与重复键按旧格式读取", parsed.ok and parsed.state.roomKey == "gate" and parsed.state.hp == 2)

	for _, suffix in ipairs({".tmp", ".prev"}) do
		for _, damaged in ipairs({{future, "unsupported"}, {"incomplete", "corrupt"}}) do
			assert(savemod.deleteSlot(slot))
			write(path .. suffix, damaged[1])
			local summary = savemod.listSaveSlots()[2]
			local read = savemod.loadSlot(slot)
			check("仅剩" .. suffix .. "时列表和读取反映" .. damaged[2], summary.status == damaged[2] and not summary.exists
				and read.status == damaged[2] and read.state == nil and Content:load(path .. suffix) == damaged[1])
		end
		assert(savemod.deleteSlot(slot))
		write(path .. suffix, lf)
		overrideFileOps({copy = function(_, src, dst)
			if dst == path then return false end
			return Content:copy(src, dst)
		end})
		local readonly = savemod.loadSlot(slot)
		savemod.setFileOpsForTest(nil)
		check("只读目录仍能从" .. suffix .. "续读且保留原件", readonly.status == "ok" and readonly.state and readonly.state.hp == 2
			and not readonly.recovered and not Content:exist(path) and Content:load(path .. suffix) == lf)
	end
	assert(savemod.deleteSlot(slot))
	write(path, future)
	write(path .. ".prev", lf)
	write(path .. ".tmp", lf)
	local summary = savemod.listSaveSlots()[2]
	check("7.2 新版主文件不因旧备份而显示可读", summary.status == "unsupported" and not summary.exists and not savemod.hasSlotSave(slot))
	check("7.3 未先读档也保护新版及其恢复候选", not savemod.saveSlot(slot, snap)
		and Content:load(path) == future and Content:load(path .. ".tmp") == lf and Content:load(path .. ".prev") == lf)
	local archivePath = absOf(TEST_ARCHIVE)
	local archiveText = "version=1\nchildCleared=true\nsoldierCleared=false\nartifactOwned=false\nmuseumPhase=locked\nmuseumSeen=false\n"
	for _, suffix in ipairs({"", ".tmp", ".prev"}) do
		if Content:exist(archivePath .. suffix) then Content:remove(archivePath .. suffix) end
	end
	write(archivePath .. ".tmp", future)
	local orphan = savemod.loadSave()
	check("主档案只剩新版临时件时报告不兼容", orphan.status == "unsupported" and orphan.action == "reset")
	write(archivePath .. ".prev", archiveText)
	overrideFileOps({copy = function(_, src, dst)
		if dst == archivePath then return false end
		return Content:copy(src, dst)
	end})
	local readonlyArchive = savemod.loadSave()
	savemod.setFileOpsForTest(nil)
	check("主档案只读时从旧备份保留通关状态", readonlyArchive.status == "ok" and readonlyArchive.action == "keep"
		and readonlyArchive.state.childCleared and not readonlyArchive.recovered and not Content:exist(archivePath))
	overrideFileOps({copy = function(_, src, dst)
		if src == archivePath .. ".prev" then return false end
		return Content:copy(src, dst)
	end})
	local stopped = not savemod.resetSave()
	savemod.setFileOpsForTest(nil)
	check("无主件时重置备份失败保留整组", stopped and Content:load(archivePath .. ".prev") == archiveText
		and Content:load(archivePath .. ".tmp") == future)
	check("重置可分别隔离仅存的两份主档案恢复件", savemod.resetSave()
		and not Content:exist(archivePath .. ".tmp") and not Content:exist(archivePath .. ".prev")
		and Content:load(archivePath .. ".tmp.reset") == future and Content:load(archivePath .. ".prev.reset") == archiveText)
	write(archivePath, future)
	check("7.4 主档案直接写入也保护新版", not savemod.saveSave(savemod.emptySave()) and Content:load(archivePath) == future)

	for _, sample in ipairs({
		{target = path, read = function() return savemod.loadSlot(slot) end},
		{target = archivePath, read = savemod.loadSave},
	}) do
		for _, version in ipairs({"unsupported", "corrupt"}) do
			local value = version == "unsupported" and future or "broken-repeat"
			write(sample.target, value)
			-- 损坏档有有效候选时会自愈，这里模拟没有候选、玩家重复读取。
			for _, suffix in ipairs({".prev", ".tmp"}) do
				if Content:exist(sample.target .. suffix) then Content:remove(sample.target .. suffix) end
			end
			local first, second = sample.read(), sample.read()
			check("重复读取同一份 " .. version .. " 只隔离一次", first.status == version and second.status == version
				and first.backup ~= "" and second.backup == first.backup and Content:load(first.backup) == value
				and not Content:exist(first.backup .. ".2"))
		end
	end

	write(path, "broken")
	write(path .. ".tmp", lf)
	overrideFileOps({copy = function(_, a, b)
		if b:find(".corrupt", 1, true) then return false end
		return Content:copy(a, b)
	end})
	local failedRead = savemod.loadSlot(slot)
	local failedWrite = savemod.saveSlot(slot, snap)
	savemod.setFileOpsForTest(nil)
	check("7.5 隔离失败保留损坏原件与恢复候选", failedRead.status == "corrupt" and not failedRead.recovered
		and not failedWrite and Content:load(path) == "broken" and Content:load(path .. ".tmp") == lf)

	write(path, lf)
	write(path .. ".prev", lf)
	overrideFileOps({remove = function(_, p)
		if p == path .. ".prev" then return false end
		return Content:remove(p)
	end})
	local deleted = savemod.deleteSlot(slot)
	savemod.setFileOpsForTest(nil)
	check("7.6 备份删除失败保留当前进度并返回失败", not deleted and Content:load(path) == lf)
	check("7.7 重试删除后槽位保持为空", savemod.deleteSlot(slot) and not savemod.hasSlotSave(slot) and savemod.loadSlot(slot).status == "missing")

	write(path .. ".tmp", lf)
	overrideFileOps({copy = function(_, a, b)
		if b == path then return false end
		return Content:copy(a, b)
	end})
	local saved = savemod.saveSlot(slot, snap)
	savemod.setFileOpsForTest(nil)
	check("7.8 写入失败保留唯一的旧临时档", not saved and Content:load(path .. ".tmp") == lf)
	savemod.deleteSlot(slot)

	-- 标题页对不兼容档不显示续读；新局清理前须隔离原件，仍允许新局正常保存。
	local auto = absOf(TEST_SESSION)
	local function cleanAuto()
		for _, suffix in ipairs({"", ".tmp", ".prev", ".unsupported", ".tmp.corrupt", ".prev.reset"}) do
			if Content:exist(auto .. suffix) then Content:remove(auto .. suffix) end
		end
	end
	cleanAuto()
	write(auto, future)
	write(auto .. ".tmp", "partial")
	write(auto .. ".prev", lf)
	overrideFileOps({copy = function(_, a, b)
		if a == auto .. ".prev" then return false end
		return Content:copy(a, b)
	end})
	local cleared = savemod.clearSession()
	savemod.setFileOpsForTest(nil)
	check("7.9 新局隔离失败时三个原件均保留", not cleared and Content:load(auto) == future
		and Content:load(auto .. ".tmp") == "partial" and Content:load(auto .. ".prev") == lf)
	check("7.10 新局清理保留无法读取的进度，新自动档仍能续读",
		not savemod.hasSessionSave() and savemod.clearSession()
		and Content:load(auto .. ".unsupported") == future and Content:load(auto .. ".tmp.corrupt") == "partial"
		and Content:load(auto .. ".prev.reset") == lf and not Content:exist(auto .. ".unsupported.2")
		and savemod.saveSession(snap) and savemod.loadSession().state.roomKey == snap.roomKey)
	cleanAuto()

	for _, suffix in ipairs({".tmp", ".prev"}) do
		local preserved = path .. suffix .. ".unsupported"
		if Content:exist(preserved) then Content:remove(preserved) end
		write(path, lf)
		write(path .. suffix, future)
		overrideFileOps({copy = function(_, a, b)
			if a == path .. suffix and b == preserved then return false end
			return Content:copy(a, b)
		end})
		local wrote = savemod.saveSlot(slot, snap)
		savemod.setFileOpsForTest(nil)
		check("7.11 隔离失败时覆写保留旧档与 " .. suffix, not wrote
			and Content:load(path) == lf and Content:load(path .. suffix) == future)
		check("7.12 覆写前隔离高版本 " .. suffix, savemod.saveSlot(slot, snap)
			and Content:load(preserved) == future and Content:load(path .. ".prev") == lf)
		savemod.deleteSlot(slot)
		if Content:exist(preserved) then Content:remove(preserved) end
	end

	-- 驱动 app 的真实帧循环；仅替换菜单选择与文件故障，不绕过开局／切房分派。
	local appRoot, scheduler = Dora.Node(), Dora.Scheduler()
	appRoot.scheduler = scheduler
	Dora.Director.entry:addChild(appRoot)
	app.start(appRoot, 1, "title")
	local wf = package.loaded["watch.fe"]
	local fe = wf.getFrontend()
	local renderMenu = fe.renderMenu
	local function selectAction(action)
		fe.renderMenu = function() return { type = action } end
		scheduler:update(1 / 60)
		fe.renderMenu = renderMenu
	end
	local tower = "version=1\nroomKey=tower\nroute=child\nhp=2\nmaxHp=3\n"
	write(auto, tower)
	local old = assert(wf.continueStory())
	wf.setScreen("title")
	write(auto .. ".tmp", "partial")
	overrideFileOps({copy = function(_, a, b)
		if a == auto .. ".tmp" then return false end
		return Content:copy(a, b)
	end})
	selectAction("start")
	check("8.1 标题开局隔离失败留在标题并可重试", fe.screen == "title" and wf.getPlay() == old
		and wf.getToast():find("失败", 1, true) and Content:load(auto) == tower)
	savemod.setFileOpsForTest(nil)
	Content:remove(auto .. ".tmp")
	wf.setScreen("epilogue")
	overrideFileOps({remove = function(_, p)
		if p == auto then return false end
		return Content:remove(p)
	end})
	selectAction("replayStory")
	check("8.2 片尾再玩删除失败留在片尾", fe.screen == "epilogue" and wf.getPlay() == old and Content:load(auto) == tower)
	old = assert(wf.continueStory())
	old.phase, old.run.finished = "tower-end", true
	old.wantRoom, old.restartStory = "prologue", true
	scheduler:update(1 / 60)
	check("8.3 房间重开删除失败保留北塔运行态并回到片尾", fe.screen == "epilogue" and wf.getPlay() == old
		and old.wantRoom == "" and not old.restartStory and Content:load(auto) == tower)
	savemod.setFileOpsForTest(nil)
	scheduler:update(1 / 60)
	check("8.4 故障解除后停留原页，旧进度仍能续读", fe.screen == "epilogue" and Content:load(auto) == tower
		and wf.continueStory().room.key == "tower")
	wf.setScreen("epilogue")
	selectAction("replayStory")
	check("8.5 玩家重试后才进入正式序章并清掉旧自动档", fe.screen == "play"
		and (wf.getPlay().room.key == "city_night" or wf.getPlay().room.key == "prologue")
		and wf.getPlay().run.source == "official" and not Content:exist(auto))
	appRoot:removeFromParent()
	cleanAuto()
	if Content:exist(auto .. ".reset") then Content:remove(auto .. ".reset") end
end

-- 9. 从标题、存档页和游戏调度器进入真实读写路径。
do
	local root, scheduler = Dora.Node(), Dora.Scheduler()
	root.scheduler = scheduler
	Dora.Director.entry:addChild(root)
	app.start(root, 1, "title")
	local hook = package.loaded["watch.fe"]
	local fe = hook.getFrontend()
	local path = absOf(TEST_SESSION)
	assert(savemod.clearSession())
	local playing = hook.startStory(12345)
	assert(hook.saveSessionNow())
	hook.setScreen("title")
	assert(hook.clearSessionNow())
	check("9.1 标题页不重新保存已删除的旧局", not hook.saveSessionNow() and not Content:exist(path))

	assert(savemod.saveSession(playing:exportSession()))
	fe.menus:refreshSaveSlots()
	assert(savemod.clearSession()) -- 显示继续选项后，文件变得不可读。
	fe.menus.selected = 0
	fe.menus:onKeyEvent("Return")
	scheduler:update(1 / 60)
	check("9.2 续读失败停留标题并提示", fe.screen == "title" and fe:getToastText() == "读取存档失败")

	playing = hook.startStory(12345)
	playing.sessionDirty = true
	local attempts = 0
	overrideFileOps({save = function(_, target, text)
		if target == path .. ".tmp" then attempts = attempts + 1; return false end
		return Content:save(target, text)
	end})
	for _ = 1, 30 do scheduler:update(1 / 60) end
	savemod.setFileOpsForTest(nil)
	check("9.3 写盘失败后半秒内只尝试一次", attempts == 1 and playing.sessionDirty, "attempts=" .. attempts)
	for _ = 1, 150 do scheduler:update(1 / 60) end
	local retry = savemod.loadSession()
	check("9.4 恢复可写后自动重试并保存同一局", retry.state and retry.state.seed == 12345 and not playing.sessionDirty)
	-- 暂停页的离开操作必须等到写盘成功，或玩家明确放弃本次进度。
	local function pauseAction(action)
		local render = fe.renderPlay
		fe.renderPlay = function() return { type = action } end
		scheduler:update(1 / 60)
		fe.renderPlay = render
	end
	local function failAutosave()
		overrideFileOps({save = function(_, target, text)
			if target == path .. ".tmp" then return false end
			return Content:save(target, text)
		end})
	end
	local oldSave = Content:load(path)
	playing.inventory.wood = 2
	playing.paused = true
	failAutosave()
	pauseAction("toTitle")
	check("自动档写失败时停在暂停页并保留旧档", fe.screen == "play" and playing.paused and Content:load(path) == oldSave)
	if fe.screen == "play" then
		fe.menus:onKeyEvent("Return")
		scheduler:update(1 / 60)
		check("默认取消离开并保留内存中的进度", fe.screen == "play" and hook.getPlay() == playing and playing.paused)
		pauseAction("quit")
		fe.menus:triggerBack()
		scheduler:update(1 / 60)
		fe.menus:triggerBack()
		scheduler:update(1 / 60)
		check("取消退出确认后可从暂停页回到游戏", fe.screen == "play" and hook.getPlay() == playing and not playing.paused)
		playing.paused = true
	end
	savemod.setFileOpsForTest(nil)
	pauseAction("toTitle")
	local afterRetry = savemod.loadSession()
	check("恢复写权限后返回标题并保存最新背包", fe.screen == "title" and afterRetry.state and afterRetry.state.wood == 2)
	playing = assert(hook.continueStory())
	playing.paused = true
	failAutosave()
	pauseAction("toTitle")
	if fe.screen == "play" then
		fe.menus:onKeyEvent("Left")
		scheduler:update(1 / 60)
		fe.menus:onKeyEvent("Return")
		scheduler:update(1 / 60)
		check("确认放弃后仍可在只读状态返回标题", fe.screen == "title")
	end
	savemod.setFileOpsForTest(nil)
	hook.previewChapter(2)
	hook.getPlay().paused = true
	pauseAction("toTitle")
	check("章节预览可以直接返回标题且保留正式自动档", fe.screen == "title" and savemod.loadSession().state.seed == 12345)
	-- 浏览章节不会替换正式局，真正进入预览时才处理尚未写成的进度。
	playing = assert(hook.continueStory())
	playing.inventory.wood = 1
	failAutosave()
	hook.handleBackButton()
	assert(playing.paused and playing.sessionDirty)
	pauseAction("openChapters")
	check("暂停选章可浏览并保留正式局", fe.screen == "chapters" and hook.getPlay() == playing)
	fe.menus:onKeyEvent("Right")
	scheduler:update(1 / 60)
	fe.menus:onKeyEvent("Return")
	scheduler:update(1 / 60)
	check("未写入的正式局在确认预览前保留", fe.screen == "chapters" and hook.getPlay() == playing
		and savemod.loadSession().state.wood == 2)
	if fe.screen == "chapters" then
		fe.menus:triggerBack()
		scheduler:update(1 / 60)
		check("取消放弃后仍停留在选章页", fe.screen == "chapters" and hook.getPlay() == playing)
	end
	savemod.setFileOpsForTest(nil)
	fe.menus:onKeyEvent("Return")
	scheduler:update(1 / 60)
	check("重试成功后进入所选章节且正式局背包可续读", fe.screen == "play" and hook.getPlay().run.source == "chapter"
		and ((hook.getPlay().room.key == "city_night" and hook.getPlay().cityZone == 1) or hook.getPlay().room.key == "s1-crossroad")
		and savemod.loadSession().state.wood == 1,
		string.format("%s %s %s wood=%s index=%d", fe.screen, hook.getPlay().run.source, hook.getPlay().room.key, savemod.loadSession().state.wood, fe.menus.chapterSelected))
	playing = assert(hook.continueStory())
	playing.inventory.wood = 0
	failAutosave()
	hook.handleBackButton()
	pauseAction("openChapters")
	fe.menus:onKeyEvent("Right")
	scheduler:update(1 / 60)
	fe.menus:onKeyEvent("Return")
	scheduler:update(1 / 60)
	fe.menus:onKeyEvent("Left")
	scheduler:update(1 / 60)
	fe.menus:onKeyEvent("Return")
	scheduler:update(1 / 60)
	check("明确放弃后直达先前选中的章节且保留上次写成的正式档",
		fe.screen == "play" and hook.getPlay().run.source == "chapter"
		and ((hook.getPlay().room.key == "city_night" and hook.getPlay().cityZone == 1) or hook.getPlay().room.key == "s1-crossroad")
		and savemod.loadSession().state.wood == 1)
	savemod.setFileOpsForTest(nil)
	for _, route in ipairs({"soldier", "child"}) do
		local routeRun = runmod.createRun(42, "official", savemod.emptySave())
		routeRun.story.route, routeRun.story.settled = route, true
		local arrival = new(playmod.Play, rooms.TOWER_ROOM, nil, routeRun)
		assert(savemod.saveSession(arrival:exportSession()))
		local restored = assert(hook.continueStory())
		hook.handleBackButton()
		pauseAction("openChapters")
		fe.menus:onKeyEvent("Return")
		scheduler:update(1 / 60)
		local preview = hook.getPlay()
		check("北塔暂停选章默认预览原路线 " .. route, restored.storyRoute == route and fe.screen == "play"
			and preview.run.source == "chapter"
			and (preview.room.key == "tower" or (route == "child" and preview.room.key == "xiaoman_journey"))
			and preview.storyRoute == route
			and savemod.loadSession().state.route == route)
	end
	-- 在北塔结算的那一帧模拟全局档案写失败。自动档应留到通关记录确实写成。
	local finishArchive = TEST_ARCHIVE .. ".ending"
	hook.useTestSave(finishArchive)
	hook.useTestSession(TEST_SESSION)
	local r = runmod.createRun(12, "official", savemod.emptySave())
	r.story.route, r.story.settled, r.story.countTick = "child", true, 1440
	r.story.phase, r.story.phaseTick = "tower-given", 179
	r.story.segments.tower_door, r.story.segments.tower_handover = true, true
	local beforeEnding = new(playmod.Play, rooms.TOWER_ROOM, nil, r)
	assert(savemod.saveSession(beforeEnding:exportSession()))
	local lastSave = Content:load(path)
	local tower = assert(hook.continueStory())
	assert(tower.phase == "tower-given")
	local failedWrites = 0
	overrideFileOps({save = function(_, target, text)
		if target == absOf(finishArchive) .. ".tmp" then failedWrites = failedWrites + 1; return false end
		return Content:save(target, text)
	end})
	scheduler:update(1 / 60)
	check("9.5 通关写全局档案失败仍保留末次自动存档", tower.run.finished and failedWrites > 0
		and hook.getProfilePending() and Content:exist(path) and Content:load(path) == lastSave)
	for _ = 1, 30 do scheduler:update(1 / 60) end
	check("通关遇写盘故障半秒内只尝试一次", failedWrites == 1, "attempts=" .. failedWrites)
	tower.wantRoom, tower.restartStory = "prologue", true
	scheduler:update(1 / 60)
	check("片尾切房遇到档案写失败可保留旧局", fe.screen == "epilogue" and hook.getPlay() == tower
		and Content:exist(path) and Content:load(path) == lastSave)
	local renderMenu = fe.renderMenu
	fe.renderMenu = function() return {type = "replayStory"} end
	scheduler:update(1 / 60)
	fe.renderMenu = renderMenu
	check("片尾菜单再玩也保护未提交的通关", fe.screen == "epilogue" and hook.getPlay() == tower
		and hook.getProfilePending() and Content:exist(path) and Content:load(path) == lastSave)
	local deletes = 0
	overrideFileOps({remove = function(_, target)
		if target == path then deletes = deletes + 1; return false end
		return Content:remove(target)
	end})
	for _ = 1, 180 do scheduler:update(1 / 60) end
	check("9.6 片尾通关记录先落盘，删除失败保留自动档并限制重试次数", not hook.getProfilePending()
		and savemod.loadSave().state.childCleared and Content:exist(path) and deletes == 1)
	local probes = 0
	overrideFileOps({exist = function(_, target)
		if target == path then probes = probes + 1 end
		return Content:exist(target)
	end})
	for _ = 1, 160 do scheduler:update(1 / 60) end
	check("9.7 片尾停留时重试失败的删除", not Content:exist(path))
	probes = 0
	for _ = 1, 60 do scheduler:update(1 / 60) end
	check("9.8 清理成功后停止探测自动档", probes == 0)
	savemod.setFileOpsForTest(nil)

	root:removeFromParent()
end

cleanupFiles()
savemod.setSaveFile(origSave)
savemod.setSessionFile(origSess)
print(string.format("SESSION SAVE VERIFY PASS %d / FAIL %d", pass, fail))
assert(fail == 0, "session save verification failed")
