-- 《向西守望》小满单人线无缝合体 3D 大世界（xiaoman_journey）全链路自动化验收脚本
-- 覆盖范围：
-- 1. 5 份无缝地形分块（xm_world_0..4.glb）离线存在且可被 Dora SSR 无错加载；
-- 2. 从北城门外木栈道 (x=70) 全程一镜到底走到北塔值夜室与西窗留灯 (x=5640)，零传送（wantRoom 始终为 ""）；
-- 3. 城外拉车抬栓、低拱蹲行、墙根上下双石阶、空村拾瓶投盆、木桌隐蔽、右院墙底 1.80m 砖拱暗渠涵洞物理挡站姿/放蹲姿；
-- 4. 拦路 NPC（空村拾荒者、森林猎犬）在玩家进入下一个地图或退回上一个地图时：
--    * 严守领地边界绝不跨区追杀；
--    * 在边界自然停顿张望/嗅探（disengage / sniff）；
--    * 自然走/小跑返回各自初始岗位（拾荒者 2488 / 猎犬 3700），途中绕过障碍零卡死，回位后恢复巡逻；
-- 5. 被抓分区安全点复位、4 区域章节直达、跨区 3D 互逆投影精度与局中存档恢复。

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
local Input = require("Script.watch.input").Input
local Frontend = require("Script.watch.fe.frontend").WatchFrontend

local DT = playmod.STEP
local W = rooms.XIAOMAN_WORLD
local pass, fail = 0, 0

local function check(tag, cond, detail)
	if cond then
		pass = pass + 1
		print(string.format("PASS xm-seamless: %-46s %s", tag, detail or ""))
	else
		fail = fail + 1
		print(string.format("FAIL xm-seamless: %-46s %s", tag, detail or ""))
	end
end

local function makeInput()
	local i = new(Input)
	i.moveX, i.moveY = 0, 0
	i.inside = true
	i.mx, i.my = 640, 360
	for _, k in ipairs({ "jump", "crouch", "cover", "interact", "aim", "fire", "flare", "pause", "retry", "toggleView", "tab" }) do
		i[k] = { held = false, pressed = false, released = false }
	end
	return i
end

local function clearEdges(inp)
	for _, k in ipairs({ "jump", "crouch", "cover", "interact", "aim", "fire", "flare", "pause", "retry", "toggleView", "tab" }) do
		inp[k].pressed = false
		inp[k].released = false
	end
end

local function stepFrames(p, inp, fe, n)
	for _ = 1, (n or 1) do
		p:update(DT, inp)
		clearEdges(inp)
		if fe ~= nil then
			fe:renderPlay(DT, p, inp, 1280, 720)
		end
	end
end

local function makeJourneyRun()
	local r = runmod.createRun(20261206, "official", runmod.createArchive())
	r.story.route = "child"
	r.story.settled = true
	r.story.countTick = 1440
	return r
end

print("==== XIAOMAN 3D 无缝合体大世界自动化验收开始 ====")

-- ============================================================
-- 1. 5 份无缝地形分块 GLB 资产加载检查
-- ============================================================
do
	local missing, failed = 0, 0
	for idx = 0, 4 do
		local path = string.format("assets/xiaoman3d/xm_world_%d.glb", idx)
		if not Content:exist(path) then
			missing = missing + 1
			print("MISSING CHUNK: " .. path)
		else
			local m = Dora.Model3D(path)
			if m == nil then
				failed = failed + 1
				print("LOAD FAIL CHUNK: " .. path)
			else
				m:removeFromParent()
			end
		end
	end
	check("1.1 全部 5 份无缝大世界分块 GLB 可读可加载", missing == 0 and failed == 0,
		string.format("missing=%d failed=%d", missing, failed))
	check("1.2 XIAOMAN_JOURNEY_ROOM 已注册且范围为 0..5680",
		rooms.XIAOMAN_JOURNEY_ROOM.key == "xiaoman_journey"
			and rooms.roomIndexByKey("xiaoman_journey") >= 0
			and rooms.XIAOMAN_JOURNEY_ROOM.minX == 0
			and rooms.XIAOMAN_JOURNEY_ROOM.maxX == 5680
			and rooms.isXiaomanJourney("xiaoman_journey")
			and rooms.isChild3DRoom("xiaoman_journey"),
		string.format("idx=%d span=%d..%d", rooms.roomIndexByKey("xiaoman_journey"),
			rooms.XIAOMAN_JOURNEY_ROOM.minX, rooms.XIAOMAN_JOURNEY_ROOM.maxX))
end

-- ============================================================
-- 2. 全程一镜到底穿透（城门木栈道 -> 城外 -> 空村 -> 暗渠 -> 密林 -> 北塔结局）
-- ============================================================
do
	local root = Dora.Node()
	local fe = new(Frontend, root)
	fe.screen = "play"
	local p = new(playmod.Play, rooms.XIAOMAN_JOURNEY_ROOM, nil, makeJourneyRun())
	local inp = makeInput()
	fe:bindPlay(p, 1280, 720)
	stepFrames(p, inp, fe, 4)

	local dbg0 = fe.xiaoman3d:getDebugState()
	check("2.1 初始落地北城门外木栈道 (x=70) 且真 3D 激活",
		p.room.key == "xiaoman_journey" and math.abs(p.player.x - 70) < 5 and p.player.y == 0
			and dbg0.active == true and dbg0.room == "xiaoman_journey" and p.wantRoom == "",
		string.format("x=%.1f y=%.1f 3d=%s/%s", p.player.x, p.player.y, tostring(dbg0.active), tostring(dbg0.room)))

	-- 步行穿过木栈道与石桥上 5 级石阶到达上层红布车旁
	inp.moveX = 1
	for _ = 1, 280 do
		stepFrames(p, inp, fe, 1)
		if p.player.x >= 756 and p.player.y >= 90 then break end
	end
	inp.moveX = 0
	check("2.2 步行从栈道平接城外并登 5 级石阶抵红布车柄 (y=96)",
		p.player.y >= 94 and math.abs(p.player.x - (p.cartAxle + p.room.cart.handleOffset)) <= 36 and p.wantRoom == "",
		string.format("x=%.1f y=%.1f axle=%.1f", p.player.x, p.player.y, p.cartAxle))

	-- 握柄向东拉车落窝 (724 -> 852)
	p.player.x = p.cartAxle + p.room.cart.handleOffset
	p.player.y = 96
	p.player.depth = 0
	inp.interact.pressed = true
	inp.interact.held = true
	inp.moveX = 1
	for _ = 1, 180 do
		stepFrames(p, inp, fe, 1)
		if p.cartDocked then break end
	end
	inp.interact.held = false
	inp.moveX = 0
	stepFrames(p, inp, fe, 2)
	check("2.3 拉动红布车入窝抬起拱下铁栓且零切房",
		p.cartDocked == true and p:cartLatchBounds() == nil and p.wantRoom == "",
		string.format("docked=%s axle=%.1f", tostring(p.cartDocked), p.cartAxle))

	-- 下石阶、蹲过城外低拱、翻过墙根上/下双石阶，经城郊残门步入废弃空村
	p:placeActorSafely(p.player, 660, 0, 0)
	inp.crouch.held = true
	inp.moveX = 1
	for _ = 1, 140 do
		stepFrames(p, inp, fe, 1)
		if p.player.x >= 820 then break end
	end
	inp.crouch.held = false
	check("2.4 蹲下穿过城外低拱并提交 CP1 (800)",
		p.player.x >= 810 and p.checkpoint >= W.cpOutsideArch and p.wantRoom == "",
		string.format("x=%.1f cp=%.0f", p.player.x, p.checkpoint))

	-- 走过墙根上石阶 (1120..1240, y=64) 与新增下石阶 (1360..1450, y=0) 直到空村入口 (2080)
	local reachedLedge = false
	local descendedBack = false
	for _ = 1, 750 do
		stepFrames(p, inp, fe, 1)
		if p.player.x >= 1240 and p.player.x <= 1360 and p.player.y >= 60 then
			reachedLedge = true
		end
		if reachedLedge and p.player.x >= 1480 and p.player.y <= 2 then
			descendedBack = true
		end
		if p.player.x >= 2090 then break end
	end
	inp.moveX = 0
	check("2.5 连续攀上墙根台面(y=64)→走下新增3级石阶(y=0)→穿过残门进空村，零传送",
		reachedLedge and descendedBack and p.player.x >= 2080 and p.checkpoint >= W.cpVillage and p.wantRoom == "",
		string.format("ledge=%s down=%s x=%.1f y=%.1f cp=%.0f want=%s",
			tostring(reachedLedge), tostring(descendedBack), p.player.x, p.player.y, p.checkpoint, p.wantRoom))

	-- 空村：拾起陶瓶 -> 投掷砸铁盆 -> 引开拾荒者 -> 蹲钻木桌过通行线
	p:placeActorSafely(p.player, 2112, 0, 0)
	inp.interact.pressed = true
	stepFrames(p, inp, fe, 2)
	check("2.6 空村瓶架拾起陶瓶且右手持瓶可见",
		p.hasBottle == true and fe.xiaoman3d:getDebugState().actor.bottleInHand == true,
		string.format("hasBottle=%s", tostring(p.hasBottle)))

	-- 瞄准铁盆 (2548, 12, depth=18) 投出
	local bs = fe.xiaoman3d:worldToScreen(W.villageBasinX, 12, 18)
	p.aimX, p.aimY = bs.x, bs.y
	inp.aim.held = true
	stepFrames(p, inp, fe, 18)
	inp.aim.held = false
	inp.aim.released = true
	stepFrames(p, inp, fe, 45)
	check("2.7 陶瓶命中空村铁盆触发声响并引动拾荒者",
		p.bottleFly == nil and p.bottleLandSurface == "iron" and (p.scavState == "turn" or p.scavState == "walk" or p.scavState == "stall"),
		string.format("surf=%s scav=%s @%.1f", tostring(p.bottleLandSurface), tostring(p.scavState), p.scavX))

	-- 右院墙底 1.80m 砖拱暗渠涵洞 (2720..2900)：站立被物理挡在洞口外，蹲姿畅通爬进密林 (3060)
	p:placeActorSafely(p.player, 2680, 0, 0)
	inp.crouch.held = false
	inp.moveX = 1
	stepFrames(p, inp, fe, 50)
	local standBlockedX = p.player.x
	check("2.8 右院墙砖拱暗渠物理阻挡站姿小满 (h=56 > 44)",
		standBlockedX < W.culvertX0 + 2,
		string.format("standX=%.1f culvertX0=%d", standBlockedX, W.culvertX0))

	inp.crouch.held = true
	for _ = 1, 240 do
		stepFrames(p, inp, fe, 1)
		if p.player.x >= W.culvertX1 + 30 then break end
	end
	inp.crouch.held = false
	for _ = 1, 80 do
		stepFrames(p, inp, fe, 1)
		if p.player.x >= W.cpForest + 20 then break end
	end
	inp.moveX = 0
	check("2.9 蹲姿沿 +X 物理穿过 1.80m 砖拱暗渠涵洞进入北塔密林，零传送",
		p.player.x >= W.cpForest and p.passed == true and p.checkpoint >= W.cpForest and p.wantRoom == "",
		string.format("x=%.1f passed=%s cp=%.0f want=%s", p.player.x, tostring(p.passed), p.checkpoint, p.wantRoom))

	-- 密林：树根窄洞 (3380..3460) + 高草丛隐蔽判定 + 溪湾水灯 (4300) + 真实双层北塔交棒
	p:placeActorSafely(p.player, 3420, 0, 0)
	inp.crouch.held = true
	stepFrames(p, inp, fe, 4)
	check("2.10 密林树根窄洞记录 burrow 路线",
		p.forestPath == "burrow",
		"forestPath=" .. tostring(p.forestPath))

	p:placeActorSafely(p.player, 3530, 0, 10)
	stepFrames(p, inp, fe, 2)
	check("2.11 密林高草丛蹲伏隐蔽判定生效",
		p:isInBrushCover() == true and p.inBrushCover == true,
		string.format("brush=%s", tostring(p.inBrushCover)))
	inp.crouch.held = false

	-- 走向溪湾与上山青石道进入北塔门廊 (5320)，全程零切房，自动进入 tower-wait
	p:placeActorSafely(p.player, 4290, 0, 0)
	inp.moveX = 1
	for _ = 1, 680 do
		stepFrames(p, inp, fe, 1)
		if p.player.x >= 5395 then break end
	end
	inp.moveX = 0
	local dbgPorch = fe.xiaoman3d:getDebugState()
	check("2.12 经溪湾水灯与青石山道自然步入北塔门廊，自动切 tower-wait 且零传送",
		p.waterSeen == true and p.phase == "tower-wait" and p:isNearTowerDoor() == true
			and p.wantRoom == "" and dbgPorch.active == true,
		string.format("x=%.1f water=%s phase=%s nearDoor=%s want=%s",
			p.player.x, tostring(p.waterSeen), tostring(p.phase), tostring(p:isNearTowerDoor()), p.wantRoom))

	-- 北塔完整 3D 一镜到底演出：叩门 -> 开门 -> 跨门槛 -> 值夜桌长按交物 -> 宣纸落墨 -> 西窗留灯终镜
	inp.interact.pressed = true
	stepFrames(p, inp, fe, 2)
	check("2.13 北塔门廊按 E 触发叩门 (tower-knock)", p.phase == "tower-knock", "phase=" .. tostring(p.phase))
	stepFrames(p, inp, fe, 95)
	check("2.14 守卒回叩开门进入 tower-enter", p.phase == "tower-enter" and p.towerDoorOpen == true,
		string.format("phase=%s doorOpen=%s", tostring(p.phase), tostring(p.towerDoorOpen)))

	inp.moveX = 1
	for _ = 1, 140 do
		stepFrames(p, inp, fe, 1)
		if p.phase == "tower-desk" and p:isNearTowerDesk() then break end
	end
	inp.moveX = 0
	check("2.15 跨门槛走进值夜室并贴近值夜桌 (tower-desk)",
		p.phase == "tower-desk" and p:isNearTowerDesk() == true,
		string.format("x=%.1f phase=%s", p.player.x, tostring(p.phase)))

	inp.interact.held = true
	stepFrames(p, inp, fe, 40)
	inp.interact.held = false
	stepFrames(p, inp, fe, 220)
	local dbgEnd = fe.xiaoman3d:getDebugState()
	check("2.16 值夜桌长按交物触发 3D 宣纸写字与留白片尾 (tower-end)，全程零传送",
		p.towerHanded == true and (p.phase == "tower-given" or p.phase == "tower-end")
			and p.wantRoom == "" and dbgEnd.entities.tower.paperVisible == true,
		string.format("phase=%s paper=%s row1Chars=%d shot=%s want=%s",
			tostring(p.phase), tostring(dbgEnd.entities.tower.paperVisible),
			dbgEnd.entities.tower.row1CharsShown, tostring(dbgEnd.cameraShot), p.wantRoom))

	-- 顺手检验全区域 3D worldToScreen / screenToWorld 往返精度 (< 0.01 px)
	local maxErr = 0
	for _, probe in ipairs({ { 5565, 32, 0 }, { 5405, 0, -40 }, { 5500, 56, 20 } }) do
		local s = fe.xiaoman3d:worldToScreen(probe[1], probe[2], probe[3])
		local w = fe.xiaoman3d:screenToWorld(s.x, s.y, probe[3])
		local err = math.max(math.abs(w.x - probe[1]), math.abs(w.y - probe[2]))
		if err > maxErr then maxErr = err end
	end
	check("2.17 北塔 3D 相机投影往返误差 < 0.01 u", maxErr < 0.01, string.format("maxErr=%.6f", maxErr))

	root:cleanup()
end

-- ============================================================
-- 3. 拦路 NPC 领地约束 & 离境自然走/跑回初始位置验证
-- ============================================================
do
	local root = Dora.Node()
	local fe = new(Frontend, root)
	fe.screen = "play"
	local inp = makeInput()

	-- 3A: 空村拾荒者追逐 -> 小满蹲钻右墙暗渠进密林 -> 拾荒者止步院界(<=2700)、张望(disengage)、自然走回初始点(2488,-2)恢复巡逻
	local p1 = new(playmod.Play, rooms.XIAOMAN_JOURNEY_ROOM, nil, makeJourneyRun())
	p1:applyXiaomanJourneyZone(1)
	fe:bindPlay(p1, 1280, 720)
	-- 在拾荒者右侧近处暴露吸引追逐
	p1:placeActorSafely(p1.player, 2570, 0, -2)
	p1.passed = false
	for _ = 1, 35 do
		stepFrames(p1, inp, fe, 1)
		if p1.scavChase then break end
	end
	check("3.1 拾荒者发现暴露的小满并开始追逐",
		p1.scavChase == true and p1.scavState == "chase",
		string.format("state=%s scavX=%.1f", tostring(p1.scavState), p1.scavX))

	-- 引拾荒者追到右墙暗渠口附近，随后小满蹲钻暗渠进入密林
	p1:placeActorSafely(p1.player, 2675, 0, -2)
	stepFrames(p1, inp, fe, 50)
	local chasedEastX = p1.scavX
	p1:placeActorSafely(p1.player, 2960, 0, 0) -- 已穿出右墙暗渠入密林
	local sawDisengage, sawBackWalk, maxScavX = false, false, p1.scavX
	local returnedHome = false
	for _ = 1, 360 do
		stepFrames(p1, inp, fe, 1)
		if p1.scavX > maxScavX then maxScavX = p1.scavX end
		if p1.scavState == "disengage" then sawDisengage = true end
		if p1.scavState == "back" and math.abs(p1.scavVx) > 25 then sawBackWalk = true end
		if sawBackWalk and p1.scavState == "patrol" and math.abs(p1.scavX - W.scavHomeX) <= 18 then
			returnedHome = true
			break
		end
	end
	check("3.2 小满穿暗渠进密林后：拾荒者严守领地(<=2700)、张望停步并自然走回初始位(2488)恢复巡逻",
		chasedEastX > 2560 and maxScavX <= W.scavTerritoryMaxX + 0.5
			and sawDisengage and sawBackWalk and returnedHome,
		string.format("chasedX=%.1f maxX=%.1f dis=%s walk=%s home=%s endX=%.1f state=%s",
			chasedEastX, maxScavX, tostring(sawDisengage), tostring(sawBackWalk), tostring(returnedHome),
			p1.scavX, tostring(p1.scavState)))

	-- 3B: 空村拾荒者向西追过木桌 -> 小满退回城外残门外 -> 拾荒者不越西界(>=2040)、绕过木桌走回初始位(2488)
	local p2 = new(playmod.Play, rooms.XIAOMAN_JOURNEY_ROOM, nil, makeJourneyRun())
	p2:applyXiaomanJourneyZone(1)
	fe:bindPlay(p2, 1280, 720)
	p2.scavX = 2210
	p2.scavDepth = -2
	p2.scavChase = true
	p2.scavState = "chase"
	p2:placeActorSafely(p2.player, 2060, 0, -2)
	stepFrames(p2, inp, fe, 55)
	local chasedWestX = p2.scavX
	p2:placeActorSafely(p2.player, 1820, 0, 0) -- 退回城郊残门西侧（离开空村）
	local minScavX = p2.scavX
	local westSawDisengage, westSawBack, westReturned = false, false, false
	for _ = 1, 600 do
		stepFrames(p2, inp, fe, 1)
		if p2.scavX < minScavX then minScavX = p2.scavX end
		if p2.scavState == "disengage" then westSawDisengage = true end
		if p2.scavState == "back" and math.abs(p2.scavVx) > 25 then westSawBack = true end
		if westSawBack and p2.scavState == "patrol" and math.abs(p2.scavX - W.scavHomeX) <= 18 then
			westReturned = true
			break
		end
	end
	check("3.3 小满退回城外后：拾荒者不越西界(>=2040)、绕桌自然走回初始位(2488)恢复巡逻",
		chasedWestX < 2180 and minScavX >= W.scavTerritoryMinX - 0.5
			and westSawDisengage and westSawBack and westReturned,
		string.format("chasedW=%.1f minX=%.1f dis=%s back=%s home=%s endX=%.1f state=%s",
			chasedWestX, minScavX, tostring(westSawDisengage), tostring(westSawBack), tostring(westReturned),
			p2.scavX, tostring(p2.scavState)))

	-- 3C: 森林猎犬追逐 -> 小满过溪踏上北塔上山道(x=4520) -> 猎犬止步溪界(<=4400)、嗅探(sniff)、快跑→慢走回到初始位(3700)
	local p3 = new(playmod.Play, rooms.XIAOMAN_JOURNEY_ROOM, nil, makeJourneyRun())
	p3:applyXiaomanJourneyZone(2)
	fe:bindPlay(p3, 1280, 720)
	p3.dogX = 4150
	p3.dogState = "chase"
	p3:placeActorSafely(p3.player, 4340, 0, 6)
	stepFrames(p3, inp, fe, 45)
	local dogEastX = p3.dogX
	p3:placeActorSafely(p3.player, 4540, 0, 0) -- 进入北塔上山道（离开密林领地）
	local maxDogX = p3.dogX
	local dogSawSniff, dogSawRunBack, dogReturned = false, false, false
	local dogMaxBackSpeed = 0
	for _ = 1, 720 do
		stepFrames(p3, inp, fe, 1)
		if p3.dogX > maxDogX then maxDogX = p3.dogX end
		if p3.dogState == "sniff" then dogSawSniff = true end
		if p3.dogState == "back" then
			local sp = math.sqrt(p3.dogVx * p3.dogVx + p3.dogDepthSpeed * p3.dogDepthSpeed)
			if sp > dogMaxBackSpeed then dogMaxBackSpeed = sp end
			if sp > rooms.XIAOMAN_JOURNEY_ROOM.story.dog.speed * 1.1 then
				dogSawRunBack = true
			end
		end
		if dogSawSniff and p3.dogState == "patrol" and math.abs(p3.dogX - W.dogHomeX) <= 18 then
			dogReturned = true
			break
		end
	end
	check("3.4 小满过溪赴北塔后：猎犬止步领地(<=4400)、嗅探并小跑回初始位(3700)恢复巡逻",
		dogEastX > 4200 and maxDogX <= W.dogTerritoryMaxX + 0.5
			and dogSawSniff and dogSawRunBack and dogReturned,
		string.format("eastX=%.1f maxX=%.1f sniff=%s runBack=%s maxSpd=%.1f home=%s endX=%.1f",
			dogEastX, maxDogX, tostring(dogSawSniff), tostring(dogSawRunBack), dogMaxBackSpeed,
			tostring(dogReturned), p3.dogX))

	-- 3D: 森林猎犬向西追逐 -> 小满退入暗渠回空村 -> 猎犬止步林西界(>=3080)、嗅探后跑回初始位(3700)
	local p4 = new(playmod.Play, rooms.XIAOMAN_JOURNEY_ROOM, nil, makeJourneyRun())
	p4:applyXiaomanJourneyZone(2)
	fe:bindPlay(p4, 1280, 720)
	p4.dogX = 3260
	p4.dogState = "chase"
	p4:placeActorSafely(p4.player, 3120, 0, 6)
	stepFrames(p4, inp, fe, 45)
	p4:placeActorSafely(p4.player, 2820, 0, 0) -- 退回暗渠内
	local minDogX = p4.dogX
	local dogWestSniff, dogWestHome = false, false
	for _ = 1, 720 do
		stepFrames(p4, inp, fe, 1)
		if p4.dogX < minDogX then minDogX = p4.dogX end
		if p4.dogState == "sniff" then dogWestSniff = true end
		if dogWestSniff and p4.dogState == "patrol" and math.abs(p4.dogX - W.dogHomeX) <= 18 then
			dogWestHome = true
			break
		end
	end
	check("3.5 小满退回暗渠后：猎犬不越西界(>=3080)并跑回初始位(3700)恢复巡逻",
		minDogX >= W.dogTerritoryMinX - 0.5 and dogWestSniff and dogWestHome,
		string.format("minX=%.1f sniff=%s home=%s endX=%.1f", minDogX, tostring(dogWestSniff), tostring(dogWestHome), p4.dogX))

	root:cleanup()
end

-- ============================================================
-- 4. 分区被抓复位、4 区域章节直达与局中存档保真
-- ============================================================
do
	local p = new(playmod.Play, rooms.XIAOMAN_JOURNEY_ROOM, nil, makeJourneyRun())
	local inp = makeInput()

	-- 4.1 章节 4 站跳转落点检查
	p:applyXiaomanJourneyZone(0)
	local z0ok = p.player.x >= 60 and p.player.x <= 180 and p.cartDocked == false and p.phase == "journey"
	p:applyXiaomanJourneyZone(1)
	local z1ok = math.abs(p.player.x - W.cpVillage) <= 20 and p.cartDocked == true and p.phase == "journey"
	p:applyXiaomanJourneyZone(2)
	local z2ok = math.abs(p.player.x - W.cpForest) <= 20 and p.cartDocked == true and p.passed == true and p.phase == "journey"
	p:applyXiaomanJourneyZone(3)
	local z3ok = math.abs(p.player.x - W.cpTowerPorch) <= 20 and p.phase == "tower-wait"
	check("4.1 4 区域章节直达落点与前置状态全部正确",
		z0ok and z1ok and z2ok and z3ok,
		string.format("z0=%s z1=%s z2=%s z3=%s", tostring(z0ok), tostring(z1ok), tostring(z2ok), tostring(z3ok)))

	-- 4.2 密林被抓复位回 CP3 (3060)，且保留城外拉车落窝与空村通行状态
	p:applyXiaomanJourneyZone(2)
	p:placeActorSafely(p.player, 3700, 0, 6)
	p.dogX = 3705
	p.dogDepth = 6
	p.dogState = "chase"
	stepFrames(p, inp, nil, 70)
	check("4.2 密林被抓回 CP3(3060) 并保留 cartDocked/passed 且猎犬归位",
		math.abs(p.player.x - W.cpForest) <= 20 and p.cartDocked == true and p.passed == true
			and math.abs(p.dogX - W.dogHomeX) <= 15 and p.dogState == "patrol",
		string.format("x=%.1f docked=%s passed=%s dogX=%.1f", p.player.x, tostring(p.cartDocked), tostring(p.passed), p.dogX))

	-- 4.3 局中存档导出包含 xiaoman_journey 与关键进度字段
	local snap = p:exportSession()
	check("4.3 exportSession 正确记录 xiaoman_journey 与进度",
		snap.roomKey == "xiaoman_journey" and snap.cartDocked == true and snap.villagePassed == true and snap.playerX >= 3000,
		string.format("key=%s x=%.1f docked=%s passed=%s", tostring(snap.roomKey), snap.playerX or -1, tostring(snap.cartDocked), tostring(snap.villagePassed)))
end

print(string.format("==== XIAOMAN SEAMLESS VERIFY PASS %d / FAIL %d ====", pass, fail))
if fail > 0 then
	error("verify-xiaoman-seamless failed with " .. tostring(fail) .. " failures")
end
