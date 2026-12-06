-- 无缝地图 + 1:1 立面 + 叙事重构全链路自动化验收（M1–M4）：
-- 1. 正式开局落在无缝大地图 city_night，零旧指南针/针套文本残留；
-- 2. 第一幕 city_night (0..7060) 全程零切房：周宅屋内交托 → 锚点1手动翻页对白 → 出门入院（屋顶切面淡出/镜头拉远）→ 西市与干货街 → 牌楼与官卡(c1_latch破门) → 官仓切面+红布车(clothSide=-1)+c2_latch破门 → 无缝步入北城门(gate-idle)；
-- 3. 北城门满血(3/3)进无缝北山道 north_road，负伤(2/3)进小满3D独行线 outside，且 3D gate.glb 偏移对齐；
-- 4. 第二幕无缝北山道 north_road (0..5600)：牵手→石阶(x>=760)自动背起→山腰风灯棚(x>=2460)放下小满+锚点4B手动对白→工台改制→离棚(x>=3080)再背起+专长抽选→终点(x>=5440)直通北塔团圆；
-- 5. 存档/读档往返保真（city_night、north_road 及旧房兼容）。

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

local lualib = require("Script.Lib.lualib_bundle")
local new = lualib.__TS__New
local rooms = require("Script.watch.rooms")
local runmod = require("Script.watch.run")
local playmod = require("Script.watch.play")
local inputmod = require("Script.watch.input")
local dialogues = require("Script.watch.dialogues")
local Frontend = require("Script.watch.fe.frontend").WatchFrontend
local app = require("Script.watch.app")

local DT = playmod.STEP
local pass, fail = 0, 0
local function check(tag, cond, detail)
	if cond then
		pass = pass + 1
		print(string.format("PASS seamless: %-48s %s", tag, detail or ""))
	else
		fail = fail + 1
		print(string.format("FAIL seamless: %-48s %s", tag, detail or ""))
	end
end

local function makeInput()
	return new(inputmod.Input)
end

local function clearEdges(inp)
	inp.jump.pressed, inp.jump.released = false, false
	inp.crouch.pressed, inp.crouch.released = false, false
	inp.cover.pressed, inp.cover.released = false, false
	inp.interact.pressed, inp.interact.released = false, false
	inp.aim.pressed, inp.aim.released = false, false
	inp.fire.pressed, inp.fire.released = false, false
	inp.retry.pressed, inp.retry.released = false, false
	inp.pause.pressed, inp.pause.released = false, false
end

local function stepPlay(p, fe, inp, n)
	for _ = 1, (n or 1) do
		p:update(DT, inp)
		if fe ~= nil then
			fe:renderPlay(DT, p, inp, 1280, 720)
		end
		clearEdges(inp)
	end
end

local function tapInteract(p, fe, inp)
	inp.interact.pressed = true
	inp.interact.held = true
	stepPlay(p, fe, inp, 1)
	inp.interact.held = false
	stepPlay(p, fe, inp, 1)
end

local function advanceDialogAll(p, fe, inp, maxSteps)
	for _ = 1, (maxSteps or 12) do
		if not p:isStoryDialogActive() then break end
		-- 等待 0.30s 防误触冷却（>= 20 帧）后再按交互翻页
		stepPlay(p, fe, inp, 22)
		tapInteract(p, fe, inp)
	end
end

-- ============================================================
-- 1. 叙事文本零残留 & 正式开局落点 city_night
-- ============================================================
do
	local stray = 0
	for id, entry in pairs(dialogues.SCRIPT_DIALOGUES) do
		local txt = tostring(entry.text or "")
		if string.find(txt, "指南针", 1, true) or string.find(txt, "针套", 1, true) then
			stray = stray + 1
			print("  STRAY dialogue:", id, txt)
		end
	end
	check("1.1 对白库零残留「指南针/针套」", stray == 0, "stray=" .. tostring(stray))
	check("1.2 无缝房间已注册且 ROOMS[1] 仍保持 prologue 兼容",
		rooms.ROOMS[1].key == "prologue"
			and rooms.CITY_NIGHT_ROOM.key == "city_night"
			and rooms.NORTH_ROAD_ROOM.key == "north_road",
		string.format("first=%s city=%s north=%s", rooms.ROOMS[1].key, rooms.CITY_NIGHT_ROOM.key, rooms.NORTH_ROAD_ROOM.key))
	check("1.3 city_night 粮车红布严格位于左端 (clothSide=-1)",
		rooms.CITY_NIGHT_ROOM.cart ~= nil and rooms.CITY_NIGHT_ROOM.cart.clothSide == -1,
		"clothSide=" .. tostring(rooms.CITY_NIGHT_ROOM.cart and rooms.CITY_NIGHT_ROOM.cart.clothSide))
end

-- ============================================================
-- 2. 第一幕无缝长卷 city_night (0..7060) 完整一镜穿透
-- ============================================================
do
	local root = Dora.Node()
	local fe = new(Frontend, root)
	fe.screen = "play"
	local inp = makeInput()
	local r = runmod.createRun(20261205, "official", runmod.createArchive())
	local p = new(playmod.Play, rooms.CITY_NIGHT_ROOM, nil, r)
	p.phase = "prologue-wake"
	fe:bindPlay(p, 1280, 720)

	check("2.1 正式开局 city_night 启用手动翻页对白与 prologue-wake",
		p.storyDialogEnabled == true and p.phase == "prologue-wake",
		string.format("dlgOn=%s phase=%s", tostring(p.storyDialogEnabled), tostring(p.phase)))

	-- 走完 P01(240) -> P02(120) -> 逃柜(x=134) -> 入柜(51) -> prologue-wait
	stepPlay(p, fe, inp, 370)
	p.player.x = p.ox + playmod.PROLOGUE_CABINET_X + 2
	stepPlay(p, fe, inp, 60)
	check("2.2 P01->P02->入柜结束切回周戍 prologue-wait（室内）",
		p.phase == "prologue-wait" and p.cityZone == 0,
		string.format("phase=%s zone=%d", tostring(p.phase), p.cityZone))

	-- 交托铜腰牌 + 家书 -> P03(180 拍) 完触发锚点1手动翻页对白 prologue_brief (6 句)
	p.player.x = p.partner.x - 10
	p.player.depth = p.partner.depth
	tapInteract(p, fe, inp)
	stepPlay(p, fe, inp, 190)
	check("2.3 交托腰牌后触发锚点1手动翻页对白 prologue_brief",
		p:isStoryDialogActive() == true and p.storyDialogKey == "prologue_brief" and p.storyDialogIdx == 0,
		string.format("active=%s key=%s idx=%d", tostring(p:isStoryDialogActive()), tostring(p.storyDialogKey), p.storyDialogIdx))

	-- 不按键推进 30 帧，应冻结在第 0 句且不自动跳过
	stepPlay(p, fe, inp, 30)
	check("2.4 未按交互键时对白严格暂停等待玩家阅读",
		p:isStoryDialogActive() == true and p.storyDialogIdx == 0,
		"idx=" .. tostring(p.storyDialogIdx))

	-- 连续手动翻完 6 句
	advanceDialogAll(p, fe, inp, 10)
	check("2.5 锚点1读完进入无缝探索 prologue-follow/city-explore 且无切房",
		p:isStoryDialogActive() == false and (p.phase == "prologue-follow" or p.phase == "city-explore") and p.wantRoom == "",
		string.format("phase=%s want=%s", tostring(p.phase), tostring(p.wantRoom)))

	-- 记录屋内镜头缩放，然后走出周宅门洞进入院落与西市
	stepPlay(p, fe, inp, 45)
	local indoorZoom = fe.cam.zoom
	p.player.x = p.ox + 950
	p.partner.x = p.ox + 910
	stepPlay(p, fe, inp, 10)
	p.player.x = p.ox + 1500
	p.partner.x = p.ox + 1440
	stepPlay(p, fe, inp, 90)
	local marketZoom = fe.cam.zoom
	check("2.6 出周宅步入西市：zone 0->1、零切房、镜头自动拉远",
		p.cityZone == 1 and p.phase == "city-explore" and p.wantRoom == "" and p.checkpoint >= 980 and marketZoom < indoorZoom - 0.05,
		string.format("zone=%d phase=%s cp=%.0f zoom %.2f->%.2f", p.cityZone, tostring(p.phase), p.checkpoint, indoorZoom, marketZoom))

	-- 核对西市段敌兵已按区惰性激活
	local z1Alive = 0
	for _, e in ipairs(p.enemies) do
		if e.alive and e.x >= p.ox + 1000 and e.x <= p.ox + 2600 then
			z1Alive = z1Alive + 1
		end
	end
	check("2.7 西市段流寇惰性激活且数量收敛（<=3）", z1Alive >= 1 and z1Alive <= 3, "z1Alive=" .. tostring(z1Alive))

	-- 步入牌楼与官卡（zone 2）并打断 c1_latch 破门 c1_door
	p.player.x = p.ox + 3680
	p.partner.x = p.ox + 3630
	stepPlay(p, fe, inp, 20)
	check("2.8 步入牌楼官卡：zone==2、检查点推进且零切房",
		p.cityZone == 2 and p.checkpoint >= 2780 and p.wantRoom == "",
		string.format("zone=%d cp=%.0f", p.cityZone, p.checkpoint))

	-- 触发 c1_latch（近距交互）
	p.player.x = p.ox + 3730
	p.player.facing = 1
	tapInteract(p, fe, inp)
	stepPlay(p, fe, inp, 5)
	local c1DoorBroken = false
	for _, bx in ipairs(p.boxes) do
		if bx.id == "c1_door" and bx.broken then c1DoorBroken = true end
	end
	check("2.9 官卡门闩 c1_latch 开启官仓大门 c1_door",
		p.run.c1Latch == true and c1DoorBroken == true,
		string.format("latch=%s doorBroken=%s", tostring(p.run.c1Latch), tostring(c1DoorBroken)))

	-- 步入官仓（3880..5340）：清障木柱 c2_post → 实机握柄推红布车落位(4940) → 开启 c2_latch -> c2_gate_door
	p.enemies = {}
	for _, bx in ipairs(p.boxes) do
		if bx.id == "c2_post" then bx.broken = true end
	end
	p.player.x = p.cartAxle + rooms.CITY_NIGHT_ROOM.cart.handleOffset
	p.partner.x = p.player.x - 45
	tapInteract(p, fe, inp)
	inp.moveX = 1
	stepPlay(p, fe, inp, 380)
	inp.moveX = 0
	p.player.x = p.ox + 5040
	tapInteract(p, fe, inp)
	stepPlay(p, fe, inp, 5)
	local c2DoorBroken = false
	for _, bx in ipairs(p.boxes) do
		if bx.id == "c2_gate_door" and bx.broken then c2DoorBroken = true end
	end
	check("2.10 官仓实机推车落位且 c2_latch 开启北城通道门 c2_gate_door",
		p.cartDocked == true and p.run.c2Latch == true and c2DoorBroken == true,
		string.format("docked=%s axle=%.0f latch=%s doorBroken=%s", tostring(p.cartDocked), p.cartAxle, tostring(p.run.c2Latch), tostring(c2DoorBroken)))

	-- 越过 x >= 5540 无缝步入北城门广场 (gate-idle)，零黑屏切房！
	p.player.x = p.ox + 5580
	p.partner.x = p.ox + 5530
	stepPlay(p, fe, inp, 15)
	check("2.11 越过 5540 无缝进入北城门 gate-idle（全程零切房）",
		p.cityZone == 3 and p.phase == "gate-idle" and p.wantRoom == "",
		string.format("zone=%d phase=%s want=%s", p.cityZone, tostring(p.phase), tostring(p.wantRoom)))

	-- 2.11b 小满实机走位：无缝地图把「北城门绞盘 5720–5780（高 60）」摆在了中道上，
	--       她必须自行切空车道绕过再回中道；旧 gate-idle 只会「撞墙→起跳」，51.2 的跳高过不去 60，会无限跳在 5706。
	p.player.x = p.ox + 5580
	p.partner.x = p.ox + 5530
	p.partner.y = 0
	p.partner.vy = 0
	p.partner.depth = 0
	p.partner.depthSpeed = 0
	p.partner.onGround = true
	local walkAirStall, walkLastX = 0, p.partner.x
	for _ = 1, 900 do
		stepPlay(p, fe, inp, 1)
		local wa = p.partner
		if wa.y > 1 and math.abs(wa.x - walkLastX) < 0.3 then
			walkAirStall = walkAirStall + 1
		end
		walkLastX = wa.x
	end
	check("2.11b 小满自行绕过北城门绞盘走到门洞等待点",
		p.phase == "gate-idle" and math.abs(p.partner.x - (p.ox + 6640)) <= 3 and p:isGatePartnerReady() == true,
		string.format("phase=%s childX=%.1f ready=%s", tostring(p.phase), p.partner.x - p.ox, tostring(p:isGatePartnerReady())))
	check("2.11c 绞盘前不再原地死跳", walkAirStall <= 10,
		string.format("airStall=%d depth=%.1f", walkAirStall, p.partner.depth))

	-- 城门拉绞盘 -> 进入 gate-hold 并弹出锚点3 gate_pre_hold
	p.player.x = p.ox + 5755
	p.partner.x = p.ox + 6640
	tapInteract(p, fe, inp)
	stepPlay(p, fe, inp, 2)
	check("2.12 北城门拉绞盘触发锚点3手动对白 gate_pre_hold 与 gate-hold",
		p.phase == "gate-hold" and p:isStoryDialogActive() == true and p.storyDialogKey == "gate_pre_hold",
		string.format("phase=%s active=%s key=%s", tostring(p.phase), tostring(p:isStoryDialogActive()), tostring(p.storyDialogKey)))
	advanceDialogAll(p, fe, inp, 10)
	check("2.13 锚点3读完恢复 gate-hold 守点", p.phase == "gate-hold" and not p:isStoryDialogActive(),
		string.format("phase=%s active=%s", tostring(p.phase), tostring(p:isStoryDialogActive())))

	-- 满血 3/3 完守 -> gate-send -> 送别 -> farewell -> count(1440) -> gate-wait -> 牵手 -> gate-hand -> north_road
	p.hp = p.maxHp
	p.gateTick = p.room.story.gate.holdTicks - 2
	p.enemies = {}
	stepPlay(p, fe, inp, 5)
	check("2.14 满血(3/3)完守城门进入 gate-send",
		p.phase == "gate-send" and p.hpAtGate == p.maxHp,
		string.format("phase=%s hpAtGate=%d", tostring(p.phase), p.hpAtGate))

	-- 走到门边 doorX 送别
	p.player.x = p.room.story.gate.doorX
	tapInteract(p, fe, inp)
	stepPlay(p, fe, inp, 5)
	p.phase = "gate-count"
	p.countTick = playmod.GATE_COUNT_END - 2
	stepPlay(p, fe, inp, 10)
	check("2.15 满血数满二十进入 gate-wait 并锁定 soldier 线",
		p.storyRoute == "soldier" and p.phase == "gate-wait",
		string.format("route=%s phase=%s", tostring(p.storyRoute), tostring(p.phase)))

	-- 长按 E 牵手 40 拍 -> gate-hand -> 走过 exitX 进 north_road
	inp.interact.held = true
	stepPlay(p, fe, inp, 45)
	inp.interact.held = false
	for _ = 1, 180 do
		if p.wantRoom ~= "" then break end
		if p.phase == "gate-hand" and p.phaseTick > 80 then
			p.player.x = p.room.story.gate.exitX + 15
		end
		stepPlay(p, fe, inp, 2)
	end
	check("2.16 满血双人线牵手出北门直通无缝北山道 north_road",
		p.wantRoom == "north_road",
		"wantRoom=" .. tostring(p.wantRoom))

	root:cleanup()
end

-- ============================================================
-- 3. 北城门负伤分线 (<80%) -> 小满 3D 独行线 outside + 3D gate.glb 偏移对齐
-- ============================================================
do
	local root = Dora.Node()
	local fe = new(Frontend, root)
	fe.screen = "play"
	local inp = makeInput()
	local r = runmod.createRun(20261205, "chapter", runmod.createArchive())
	app.applyChapterPreviewRoute(r, "city_night", nil, "injured")
	local p = new(playmod.Play, rooms.CITY_NIGHT_ROOM, nil, r)
	p:applyCityNightZone(3)
	fe:bindPlay(p, 1280, 720)

	check("3.1 负伤试玩起手在城门广场 hp=2/3",
		p.phase == "gate-idle" and p.hp == 2 and p.maxHp == 3,
		string.format("phase=%s hp=%d/%d", tostring(p.phase), p.hp, p.maxHp))

	-- 完守 -> gate-send -> 门边送别 -> gate-count 1440 -> 新按 D 进入 gate-walk
	p.phase = "gate-hold"
	p.gateTick = p.room.story.gate.holdTicks - 2
	p.enemies = {}
	stepPlay(p, fe, inp, 5)
	p.player.x = p.room.story.gate.doorX
	tapInteract(p, fe, inp)
	stepPlay(p, fe, inp, 5)
	check("3.2 负伤送别锁定 child 线并进入 gate-farewell",
		p.storyRoute == "child" and p.storySettled == true and p.phase == "gate-farewell",
		string.format("route=%s phase=%s", tostring(p.storyRoute), tostring(p.phase)))

	-- 推进到 gate-count 末尾并按 D 迈出第一步 -> gate-walk（真 3D gate.glb 全激活）
	p.phase = "gate-count"
	p.countTick = playmod.GATE_COUNT_END
	p.countPrevMove = 0
	stepPlay(p, fe, inp, 2)
	inp.moveX = 1
	stepPlay(p, fe, inp, 5)
	inp.moveX = 0
	local snap = fe.contract:peekSnapshot(p)
	local x3dDbg = fe.xiaoman3d and fe.xiaoman3d:getDebugState() or nil
	check("3.3 city_night 城门 3D 转场激活 gate.glb 且 visualMode=lowpoly",
		p.phase == "gate-walk" and snap.visualMode == "lowpoly" and x3dDbg ~= nil and x3dDbg.active == true and x3dDbg.room == "city_night",
		string.format("phase=%s mode=%s 3dActive=%s 3dRoom=%s", tostring(p.phase), tostring(snap.visualMode), tostring(x3dDbg and x3dDbg.active), tostring(x3dDbg and x3dDbg.room)))

	p.player.x = p.room.story.gate.exitX + 15
	stepPlay(p, fe, inp, 10)
	check("3.4 小满从无缝城门穿出直通 3D 无缝独行大世界 xiaoman_journey",
		p.wantRoom == "xiaoman_journey",
		"wantRoom=" .. tostring(p.wantRoom))

	root:cleanup()
end

-- ============================================================
-- 4. 第二幕无缝北山道 north_road (0..5600) 完整流程
-- ============================================================
do
	local root = Dora.Node()
	local fe = new(Frontend, root)
	fe.screen = "play"
	local inp = makeInput()
	local r = runmod.createRun(20261205, "official", runmod.createArchive())
	r.story.route = "soldier"
	r.story.settled = true
	r.joined = true
	r.story.handDone = true
	r.story.tied = true
	r.story.talents.deferred = true
	r.inventory.wood = 2
	r.inventory.bell = 1
	r.inventory.scrap = 2

	local p = new(playmod.Play, rooms.NORTH_ROAD_ROOM, nil, r)
	fe:bindPlay(p, 1280, 720)

	check("4.1 north_road 起点牵手同行（未背起）",
		p.carryOn == false and p.northCarryDone == false and p.northBenchRestDone == false,
		string.format("carry=%s done=%s rest=%s", tostring(p.carryOn), tostring(p.northCarryDone), tostring(p.northBenchRestDone)))

	-- 走上石阶 x >= 760 -> 自动背起
	p.player.x = p.ox + 790
	stepPlay(p, fe, inp, 5)
	check("4.2 上石阶 x>=760 自动背起小满并推进检查点",
		p.carryOn == true and p.northCarryDone == true and p.checkpoint >= 760,
		string.format("carry=%s cp=%.0f", tostring(p.carryOn), p.checkpoint))

	-- 走入山腰风灯棚 x >= 2460 -> 放下小满 + 触发锚点4B north_bench_rest 对白
	p.player.x = p.ox + 2490
	stepPlay(p, fe, inp, 5)
	check("4.3 入山腰风灯棚放下小满并触发锚点4B手动对白",
		p.carryOn == false and p.northBenchRestDone == true
			and p:isStoryDialogActive() == true and p.storyDialogKey == "north_bench_rest",
		string.format("carry=%s active=%s key=%s", tostring(p.carryOn), tostring(p:isStoryDialogActive()), tostring(p.storyDialogKey)))

	advanceDialogAll(p, fe, inp, 12)
	check("4.4 锚点4B对白读完恢复操控", p:isStoryDialogActive() == false, "active=" .. tostring(p:isStoryDialogActive()))

	-- 工台位置交互验证
	p.player.x = p.ox + 2620
	stepPlay(p, fe, inp, 3)
	check("4.5 山腰风灯棚工台位于 2472..2720 且可打开改制",
		p:inCraftBenchReach() == true,
		"inCraft=" .. tostring(p:inCraftBenchReach()))

	-- 离棚 x >= 3080 -> 重新背起并弹出延迟专长抽选
	p.player.x = p.ox + 3120
	stepPlay(p, fe, inp, 5)
	check("4.6 离棚 x>=3080 重新背起小满并触发 1 次专长抽选",
		p.carryOn == true and p.checkpoint >= 3140 and p.talentModalActive == true,
		string.format("carry=%s cp=%.0f modal=%s", tostring(p.carryOn), p.checkpoint, tostring(p.talentModalActive)))
	p.talentModalActive = false

	-- 走到破晓绝壁终点 x >= 5440 -> 标记 escort5 并直通北塔 tower
	p.enemies = {}
	p.player.x = p.ox + 5470
	stepPlay(p, fe, inp, 10)
	check("4.7 抵达破晓绝壁终点标记 escort5 并直通北塔团圆",
		p.wantRoom == "tower" and p.run.story.segments["escort5"] == true,
		string.format("want=%s seg5=%s", tostring(p.wantRoom), tostring(p.run.story.segments["escort5"])))

	root:cleanup()
end

-- ============================================================
-- 5. 存档/读档往返保真（真实 saveSession + app.continueStory 路径）
-- ============================================================
do
	local testStorage <close> = require("tools.test-storage")("seamless-save")
	local save = require("Script.watch.save")
	local appRoot = Dora.Node()
	Dora.Director.entry:addChild(appRoot)
	app.start(appRoot, 1, "title")
	local wf = assert(package.loaded["watch.fe"])

	local r = runmod.createRun(20261205, "official", runmod.createArchive())
	local p = new(playmod.Play, rooms.CITY_NIGHT_ROOM, nil, r)
	p:applyCityNightZone(2)
	p.player.x = p.ox + 4220
	p.run.c1Latch = true
	assert(save.saveSession(p:exportSession()))
	local p2 = wf.continueStory()
	check("5.1 city_night 官仓真实存档续读保真（坐标/房间/门闩）",
		p2 ~= nil and p2.room.key == "city_night" and math.abs((p2.player.x - p2.ox) - 4220) < 4 and p2.run.c1Latch == true,
		string.format("key=%s x=%.1f latch=%s", tostring(p2 and p2.room.key), p2 and (p2.player.x - p2.ox) or -1, tostring(p2 and p2.run.c1Latch)))

	local rn = runmod.createRun(20261205, "official", runmod.createArchive())
	rn.story.route, rn.story.settled, rn.joined = "soldier", true, true
	local pn = new(playmod.Play, rooms.NORTH_ROAD_ROOM, nil, rn)
	pn:applyNorthRoadZone(1)
	assert(save.saveSession(pn:exportSession()))
	local pn2 = wf.continueStory()
	check("5.2 north_road 山腰工台真实存档续读保真",
		pn2 ~= nil and pn2.room.key == "north_road"
			and math.abs((pn2.player.x - pn2.ox) - (pn.player.x - pn.ox)) < 4
			and pn2.storyRoute == "soldier" and pn2.northBenchRestDone == true,
		string.format("key=%s x=%.1f route=%s rest=%s", tostring(pn2 and pn2.room.key), pn2 and (pn2.player.x - pn2.ox) or -1, tostring(pn2 and pn2.storyRoute), tostring(pn2 and pn2.northBenchRestDone)))

	wf.clearSessionNow()
	appRoot:removeFromParent()
end

print(string.format("SEAMLESS OVERHAUL VERIFY PASS %d / FAIL %d", pass, fail))
if fail > 0 then
	error("verify-seamless-overhaul failed")
end
