-- NPC 移动、绕障、防鬼畜与动画同步专项回归（tools/verify-npc-nav.lua）
--
-- 覆盖：
-- 1. 近战敌兵（持盾手 / 破障手）单道/双道障碍绕行：无每拍 ±16 瞬移、无 60Hz 纵深翻转、步速不暴走、能绕过障碍近身
-- 2. 破障手纵深对齐与索敌范围：不隔道拆箱、不跨大区拆远端木障、不隔道挥空、绕行时面朝移动方向
-- 3. 全宽阻挡体（未开大门 / 演练全宽矮拱）：敌兵、同伴、拾荒者平滑进入停步态，零瞬移、零抽搐、零死锁
-- 4. 近战两段式前摇（windup -> strike -> recover）与高度判定（高台玩家不被地面近战打中）
-- 5. 劲推击退碰撞安全与动画熔断：贴墙击退不穿入墙内、不触发疾跑尖峰
-- 6. 高刷（120Hz / 慢时 `steps == 0` 帧）动画状态稳定性：行走敌兵无 WALK <-> IDLE 闪烁
-- 7. 同伴跟随：贴墙安全目标投影、0.25s 转向滞回、北门绞盘绕行不卡死
-- 8. 潜行 NPC（拾荒者 / 猎犬）：桌下等待期速度归零不原地奔跑、全宽门洞脱困

local Content = require("Dora").Content
local assetPath = Content.assetPath
Content:addSearchPath(assetPath .. "/Script")
Content:addSearchPath(assetPath .. "/Script/Lib")
Content:addSearchPath(assetPath)
package.path = package.path
	.. ";" .. assetPath .. "/?.lua"
	.. ";" .. assetPath .. "/Script/?.lua"

local lualib = require("lualib_bundle")
local new = lualib.__TS__New
local rooms = require("Script.watch.rooms")
local tutorialStage = require("Script.watch.tutorial_stage")
local gameplay = require("Script.watch.play")
local Input = require("Script.watch.input").Input
local depth = require("Script.watch.depth")
local animMod = require("Script.watch.fe.renderer.anim_controller")

local STEP = gameplay.STEP
local ACTOR_DEPTH_HALF = depth.ACTOR_DEPTH_HALF

local pass, fail = 0, 0
local function check(label, cond, detail)
	if cond then
		pass = pass + 1
		print("PASS  npc-nav: " .. label .. (detail and (" | " .. detail) or ""))
	else
		fail = fail + 1
		print("FAIL  npc-nav: " .. label .. (detail and (" | " .. detail) or ""))
	end
end

local function newInput()
	local i = new(Input)
	i.moveX = 0
	i.moveY = 0
	i.inside = true
	i.mx, i.my = 640, 360
	i.jump = { held = false, pressed = false, released = false }
	i.crouch = { held = false, pressed = false, released = false }
	i.cover = { held = false, pressed = false, released = false }
	i.interact = { held = false, pressed = false, released = false }
	i.aim = { held = false, pressed = false, released = false }
	i.fire = { held = false, pressed = false, released = false }
	i.flare = { held = false, pressed = false, released = false }
	i.pause = { held = false, pressed = false, released = false }
	i.retry = { held = false, pressed = false, released = false }
	i.toggleView = { held = false, pressed = false, released = false }
	i.tab = { held = false, pressed = false, released = false }
	i.pickRoom = 0
	i.mdx = 0
	i.mdy = 0
	return i
end

local function clearEdges(inp)
	for _, k in ipairs({ "interact", "jump", "crouch", "cover", "aim", "fire", "pause", "retry" }) do
		inp[k].pressed = false
		inp[k].released = false
	end
end

local function stepOne(p, inp)
	p:update(STEP, inp)
	clearEdges(inp)
end

local function findEnemy(p, kind, predicate)
	for _, e in ipairs(p.enemies) do
		if e.alive and e.kind == kind and (predicate == nil or predicate(e)) then
			return e
		end
	end
	return nil
end

local function findSolid(p, predicate)
	for _, s in ipairs(p.room.solids) do
		if predicate(s) then
			return s
		end
	end
	return nil
end

local function killOtherEnemies(p, keep)
	for _, e in ipairs(p.enemies) do
		if e ~= keep then
			e.alive = false
		end
	end
end

-- ============================================================================
-- 1. 持盾手绕障（单道/双道障碍）：无纵深瞬移、无 60Hz 摆头、步速稳定、成功绕行近身
-- ============================================================================
do
	local p = new(gameplay.Play, rooms.CITY_NIGHT_ROOM)
	local inp = newInput()
	local anim = new(animMod.ActorAnimController)
	p:applyCityNightZone(1)
	local obstacle = nil
	for _, b in ipairs(p.boxes) do
		if not b.broken and not b.passable and b.y0 <= 4 and b.y1 >= 30
			and b.depth ~= nil and b.depth.min <= 0 and b.depth.max >= 0
			and (b.depth.min > p.room.depth.min + 12 or b.depth.max < p.room.depth.max - 12)
			and b.x0 >= 1100 and b.x1 <= 2400 then
			obstacle = b
			break
		end
	end
	local shd = findEnemy(p, "shield")
	check("T1 fixture shield & middle obstacle found", obstacle ~= nil and shd ~= nil)
	if obstacle and shd then
		killOtherEnemies(p, shd)
		p.player.x = obstacle.x0 - 70
		p.player.y = 0
		p.player.depth = 0
		p.partner.x = p.player.x - 60
		p.partner.depth = 0
		shd.x = obstacle.x1 + 55
		shd.y = 0
		shd.depth = 0
		shd.awake = true
		p.hp = 100
		anim:reset(p)

		local prevD = shd.depth
		local prevSign = 0
		local signFlips = 0
		local maxDepthStep = 0
		local maxAnimSpeed = 0
		local passedObstacle = false
		for _ = 1, 280 do
			stepOne(p, inp)
			anim:updateEnemiesAndNpcs(STEP, 1, p)
			local dd = (shd.depth or 0) - prevD
			if math.abs(dd) > maxDepthStep then
				maxDepthStep = math.abs(dd)
			end
			if math.abs(dd) > 0.05 then
				local sgn = dd > 0 and 1 or -1
				if prevSign ~= 0 and sgn ~= prevSign then
					signFlips = signFlips + 1
				end
				prevSign = sgn
			end
			prevD = shd.depth or 0
			for _, es in ipairs(anim.enemies) do
				if es.enemy == shd and es.speed > maxAnimSpeed then
					maxAnimSpeed = es.speed
				end
			end
			if shd.x < obstacle.x0 - 5 then
				passedObstacle = true
			end
		end
		check(
			"T1 shield bypasses obstacle without depth teleport",
			maxDepthStep <= 48 * STEP + 0.05,
			string.format("maxDepthStep=%.3f (limit=%.3f)", maxDepthStep, 48 * STEP + 0.05)
		)
		check(
			"T1 shield bypasses without 60Hz oscillation",
			signFlips <= 3,
			string.format("signFlips=%d", signFlips)
		)
		check(
			"T1 shield anim speed stays bounded (no frantic sprint)",
			maxAnimSpeed <= 90,
			string.format("maxAnimSpeed=%.1f", maxAnimSpeed)
		)
		check(
			"T1 shield clears obstacle and closes in on player",
			passedObstacle,
			string.format("finalX=%.1f obsX0=%.1f playerX=%.1f", shd.x, obstacle.x0, p.player.x)
		)
	end
end

-- ============================================================================
-- 1b. 双侧门柱（lower + upper 均堵，仅 middle 畅通）与双道掩体绕行
-- ============================================================================
do
	local p = new(gameplay.Play, rooms.ESCORT1_ROOM)
	local inp = newInput()
	local brk = findEnemy(p, "breaker")
	check("T1b fixture escort1 breaker found", brk ~= nil)
	if brk then
		killOtherEnemies(p, brk)
		for _, b in ipairs(p.boxes) do
			if b.breakable then b.broken = true end
		end
		-- 门柱在 x=1300..1340，占 lower(-44..-20) 与 upper(20..44)，仅 middle(-20..20) 畅通
		p.player.x = 1220
		p.player.y = 0
		p.player.depth = -30
		p.partner.x = 1170
		p.partner.depth = -30
		brk.x = 1405
		brk.y = 0
		brk.depth = -32
		brk.awake = true
		p.hp = 100

		local maxDD = 0
		local prevD = brk.depth
		local threaded = false
		for _ = 1, 260 do
			stepOne(p, inp)
			local dd = math.abs((brk.depth or 0) - prevD)
			if dd > maxDD then maxDD = dd end
			prevD = brk.depth or 0
			if brk.x < 1295 then
				threaded = true
				break
			end
		end
		check(
			"T1b breaker threads middle gap between lower+upper gate posts smoothly",
			threaded and maxDD <= 48 * STEP + 0.05,
			string.format("threaded=%s brkX=%.1f brkD=%.1f maxDD=%.3f", tostring(threaded), brk.x, brk.depth or 0, maxDD)
		)
	end
end

-- ============================================================================
-- 2. 无缝大图远端静默：north_road 出生点站立 180 拍，远端持盾与破障不跨区暴走
-- ============================================================================
do
	local p = new(gameplay.Play, rooms.NORTH_ROAD_ROOM)
	local inp = newInput()
	local farShields = {}
	local segABreaker = nil
	for _, e in ipairs(p.enemies) do
		if e.alive and e.kind == "shield" and math.abs(e.x - p.player.x) > 700 then
			farShields[#farShields + 1] = { e = e, x0 = e.x, d0 = e.depth or 0 }
		elseif e.alive and e.kind == "breaker" and e.x < 2200 then
			segABreaker = { e = e, x0 = e.x }
		end
	end
	for _ = 1, 180 do
		stepOne(p, inp)
	end
	local farMoved = false
	for _, item in ipairs(farShields) do
		if item.e.awake or math.abs(item.e.x - item.x0) > 0.5 then
			farMoved = true
		end
	end
	check(
		"T2 north_road far shields stay unawake and still",
		#farShields > 0 and not farMoved,
		string.format("count=%d farMoved=%s", #farShields, tostring(farMoved))
	)
	check(
		"T2 north_road seg-A breaker does not march to seg-B/C breakables",
		segABreaker ~= nil and segABreaker.e.x < 2300,
		segABreaker and string.format("x0=%.1f xNow=%.1f", segABreaker.x0, segABreaker.e.x) or "missing"
	)
end

-- ============================================================================
-- 3. 破障手纵深对齐拆箱 + 不隔道挥空 + 绕行面朝移动方向
-- ============================================================================
do
	local p = new(gameplay.Play, rooms.ESCORT1_ROOM)
	local inp = newInput()
	local brk = findEnemy(p, "breaker")
	local wood = nil
	for _, b in ipairs(p.boxes) do
		if b.breakable and not b.broken then
			wood = b
			break
		end
	end
	check("T3 fixture breaker & breakable found", brk ~= nil and wood ~= nil)
	if brk and wood then
		killOtherEnemies(p, brk)
		-- 将破障手放到木障正侧但纵深差 36（下道 vs 上道），验证不会第一拍就隔道砸碎木障
		local woodCenterDepth = wood.depth and ((wood.depth.min + wood.depth.max) * 0.5) or 0
		brk.x = wood.x1 + 22
		brk.depth = woodCenterDepth > 0 and -32 or 32
		brk.awake = true
		p.player.x = wood.x0 - 160
		p.player.depth = woodCenterDepth
		p.partner.x = p.player.x - 50
		p.partner.depth = woodCenterDepth

		stepOne(p, inp)
		check(
			"T3 breaker does not smash breakable from mismatched depth lane",
			not wood.broken,
			string.format("depth=%.1f woodDepth=%.1f broken=%s", brk.depth or 0, woodCenterDepth, tostring(wood.broken))
		)

		-- 继续推进，破障手应先对齐纵深再砸碎木障
		local brokeAfterAlign = false
		local depthAtBreak = nil
		for _ = 1, 140 do
			stepOne(p, inp)
			if wood.broken and not brokeAfterAlign then
				brokeAfterAlign = true
				depthAtBreak = brk.depth or 0
				break
			end
		end
		check(
			"T3 breaker aligns depth and breaks wood barricade",
			brokeAfterAlign and depthAtBreak ~= nil and math.abs(depthAtBreak - woodCenterDepth) <= 22,
			string.format("broke=%s depthAtBreak=%s", tostring(brokeAfterAlign), tostring(depthAtBreak))
		)

		-- 将玩家放到不同纵深同 X，验证破障手不会原地挥空，而是主动沿纵深贴近
		brk.swingT = 0
		brk.warnT = 0
		brk.attackPhase = "none"
		brk.x = p.player.x + 12
		brk.depth = -32
		p.player.depth = 32
		p.hp = 100
		local swungWhileFarDepth = false
		for _ = 1, 40 do
			stepOne(p, inp)
			if math.abs((brk.depth or 0) - p.player.depth) > 24 and ((brk.swingT or 0) > 0 or brk.warnT > 0) then
				swungWhileFarDepth = true
			end
		end
		check(
			"T3 breaker closes depth gap instead of air-swinging across lanes",
			(brk.depth or 0) > -10 and not swungWhileFarDepth,
			string.format("depth=%.1f swungWhileFar=%s", brk.depth or 0, tostring(swungWhileFarDepth))
		)
	end
end

-- ============================================================================
-- 4. 全宽阻挡体（city_night 未开 c1_door）：敌兵与同伴平滑停步，无瞬移/无死跳
-- ============================================================================
do
	local p = new(gameplay.Play, rooms.CITY_NIGHT_ROOM)
	local inp = newInput()
	p:applyCityNightZone(1)
	local door = nil
	for _, b in ipairs(p.boxes) do
		if b.id == "c1_door" then
			door = b
			b.broken = false
			break
		end
	end
	local shd = findEnemy(p, "shield")
	check("T4 fixture city_night c1_door & shield found", door ~= nil and shd ~= nil)
	if door and shd then
		killOtherEnemies(p, shd)
		-- 玩家在门右，持盾敌兵与小满在门左
		p.player.x = door.x1 + 90
		p.player.depth = 0
		shd.x = door.x0 - 70
		shd.depth = 0
		shd.awake = true
		p.partner.x = door.x0 - 85
		p.partner.y = 0
		p.partner.depth = 0
		p.partner.onGround = true
		p.hp = 100

		local maxShdStepD = 0
		local maxPartnerStepD = 0
		local partnerJumps = 0
		local prevShdD = shd.depth or 0
		local prevPartD = p.partner.depth
		for _ = 1, 140 do
			stepOne(p, inp)
			local sd = math.abs((shd.depth or 0) - prevShdD)
			local pd = math.abs(p.partner.depth - prevPartD)
			if sd > maxShdStepD then maxShdStepD = sd end
			if pd > maxPartnerStepD then maxPartnerStepD = pd end
			if p.partner.y > 4 then partnerJumps = partnerJumps + 1 end
			prevShdD = shd.depth or 0
			prevPartD = p.partner.depth
		end
		check(
			"T4 shield holds cleanly at full-width closed door",
			shd.x < door.x0 and maxShdStepD <= 48 * STEP + 0.05 and math.abs(shd.vx or 0) < 1 and math.abs(shd.depthSpeed or 0) < 1,
			string.format("shdX=%.1f doorX0=%.1f maxDD=%.3f vx=%.2f ds=%.2f", shd.x, door.x0, maxShdStepD, shd.vx or 0, shd.depthSpeed or 0)
		)
		check(
			"T4 partner does not depth-teleport or jump-spam at closed door",
			p.partner.x < door.x0 and maxPartnerStepD <= 96 * STEP + 0.05 and partnerJumps == 0,
			string.format("partX=%.1f maxDD=%.3f jumps=%d", p.partner.x, maxPartnerStepD, partnerJumps)
		)
	end
end

-- ============================================================================
-- 5. 两段式近战前摇与高台高度检查
-- ============================================================================
do
	local p = new(gameplay.Play, rooms.CITY_NIGHT_ROOM)
	local inp = newInput()
	p:applyCityNightZone(1)
	local shd = findEnemy(p, "shield")
	check("T5 fixture shield found", shd ~= nil)
	if shd then
		killOtherEnemies(p, shd)
		-- 5a: 玩家在高台 y=64，地面持盾手不应造成伤害
		shd.x = 1880
		shd.y = 0
		shd.depth = 0
		shd.awake = true
		p.player.x = shd.x - 16
		p.player.y = 64
		p.player.vy = 0
		p.player.depth = 0
		p.hp = 100
		for _ = 1, 30 do
			p.player.y = 64
			p.player.vy = 0
			stepOne(p, inp)
		end
		check(
			"T5 ground melee does not hit elevated player (y=64)",
			p.hp == 100,
			string.format("hp=%d", p.hp)
		)

		-- 5b: 同高度近身 -> 先进入 windup（warnT > 0 且尚未扣血），前摇结束后扣血并进入 recover
		p.player.y = 0
		p.player.onGround = true
		p.player.x = shd.x - 24
		p.player.depth = 0
		p.invulnT = 0
		p.hp = 100
		local sawWindupBeforeHit = false
		local sawRecoverAfterHit = false
		for _ = 1, 40 do
			stepOne(p, inp)
			if shd.attackPhase == "windup" and shd.warnT > 0 and p.hp == 100 then
				sawWindupBeforeHit = true
			end
			if p.hp < 100 and shd.attackPhase == "recover" and (shd.swingT or 0) > 0 then
				sawRecoverAfterHit = true
				break
			end
		end
		check(
			"T5 melee follows windup -> hit -> recover sequence",
			sawWindupBeforeHit and sawRecoverAfterHit,
			string.format("windup=%s recover=%s hp=%d", tostring(sawWindupBeforeHit), tostring(sawRecoverAfterHit), p.hp)
		)
	end
end

-- ============================================================================
-- 6. 劲推击退碰撞安全 + 动画瞬移熔断
-- ============================================================================
do
	local p = new(gameplay.Play, rooms.CITY_NIGHT_ROOM)
	local inp = newInput()
	local anim = new(animMod.ActorAnimController)
	p:applyCityNightZone(1)
	local wall = nil
	for _, b in ipairs(p.boxes) do
		if not b.broken and not b.passable and b.y0 <= 4 and b.y1 >= 30 and b.x0 >= 1200 and b.x0 <= 2500 then
			wall = b
			break
		end
	end
	local shd = findEnemy(p, "shield")
	check("T6 fixture wall & shield found", wall ~= nil and shd ~= nil)
	if wall and shd then
		killOtherEnemies(p, shd)
		local laneD = wall.depth and ((wall.depth.min + wall.depth.max) * 0.5) or 0
		shd.x = wall.x0 - shd.w * 0.5 - 4
		shd.y = 0
		shd.depth = laneD
		shd.shieldHp = 0
		shd.awake = true
		p.player.x = shd.x - 95
		p.player.y = 0
		p.player.depth = laneD
		p.player.facing = 1
		p.ammo = 2
		p.reloadPendingEffect = "push"
		anim:reset(p)

		inp.fire.pressed = true
		local maxSpeedDuringKnock = 0
		local clippedIntoWall = false
		for _ = 1, 25 do
			stepOne(p, inp)
			anim:updateEnemiesAndNpcs(STEP, 1, p)
			if shd.x + shd.w * 0.5 > wall.x0 + 0.05 then
				clippedIntoWall = true
			end
			for _, es in ipairs(anim.enemies) do
				if es.enemy == shd and es.speed > maxSpeedDuringKnock then
					maxSpeedDuringKnock = es.speed
				end
			end
		end
		check(
			"T6 push knockback never embeds enemy inside solid wall",
			not clippedIntoWall,
			string.format("shdRight=%.2f wallLeft=%.2f", shd.x + shd.w * 0.5, wall.x0)
		)
		check(
			"T6 push knockback does not spike EnemyAnimState speed",
			maxSpeedDuringKnock <= 120,
			string.format("maxSpeed=%.1f", maxSpeedDuringKnock)
		)
	end
end

-- ============================================================================
-- 7. 120Hz / 慢时步态稳定（steps == 0 帧不闪烁 WALK <-> IDLE）
-- ============================================================================
do
	local p = new(gameplay.Play, rooms.CITY_NIGHT_ROOM)
	local inp = newInput()
	local anim = new(animMod.ActorAnimController)
	p:applyCityNightZone(1)
	local shd = findEnemy(p, "shield")
	check("T7 fixture shield found", shd ~= nil)
	if shd then
		killOtherEnemies(p, shd)
		shd.x = 2200
		shd.y = 0
		shd.depth = -32
		shd.awake = true
		p.player.x = 1850
		p.player.y = 0
		p.player.depth = -32
		anim:reset(p)

		local es = nil
		for _, item in ipairs(anim.enemies) do
			if item.enemy == shd then
				es = item
				break
			end
		end
		-- 先走 12 拍让移动状态稳定建立
		for _ = 1, 12 do
			stepOne(p, inp)
			anim:updateEnemiesAndNpcs(STEP, 1, p)
		end
		local startedMoving = es ~= nil and es.moving
		-- 模拟 120Hz（每两帧渲染推进 1 个逻辑 tick：steps=0 与 steps=1 交替）
		local flickers = 0
		for frame = 1, 40 do
			if frame % 2 == 1 then
				anim:updateEnemiesAndNpcs(STEP * 0.5, 0, p)
			else
				stepOne(p, inp)
				anim:updateEnemiesAndNpcs(STEP * 0.5, 1, p)
			end
			if es and not es.moving then
				flickers = flickers + 1
			end
		end
		check(
			"T7 120Hz zero-step render frames keep moving enemy stable without flicker",
			startedMoving and flickers == 0,
			string.format("started=%s flickers=%d", tostring(startedMoving), flickers)
		)
	end
end

-- ============================================================================
-- 8. 同伴安全目标投影 + 北门绞盘绕行 + 转向滞回
-- ============================================================================
do
	-- 8a: 北城门 gate-idle 小满从 5580 出发，真实绕开 5720–5780 的 60 高绞盘并到位
	local p = new(gameplay.Play, rooms.CITY_NIGHT_ROOM)
	local inp = newInput()
	p:applyCityNightZone(3)
	p.partner.x = 5580
	p.partner.depth = 0
	p.partner.y = 0
	local maxPartnerDD = 0
	local winchJumps = 0
	local prevD = p.partner.depth
	for _ = 1, 720 do
		stepOne(p, inp)
		local dd = math.abs(p.partner.depth - prevD)
		if dd > maxPartnerDD then maxPartnerDD = dd end
		prevD = p.partner.depth
		if p.partner.x >= 5680 and p.partner.x <= 5800 and p.partner.y > 4 then
			winchJumps = winchJumps + 1
		end
		if p:isGatePartnerReady() then
			break
		end
	end
	check(
		"T8a city_night gate-idle partner bypasses winch smoothly and reaches ready spot",
		p:isGatePartnerReady() and winchJumps == 0 and maxPartnerDD <= 105 * STEP + 0.05,
		string.format("ready=%s partX=%.1f partD=%.1f winchJumps=%d maxDD=%.3f", tostring(p:isGatePartnerReady()), p.partner.x, p.partner.depth, winchJumps, maxPartnerDD)
	)

	-- 8b: 玩家背靠实心柱时，同伴不会卡进障碍或疯狂抖动
	local p2 = new(gameplay.Play, rooms.ESCORT1_ROOM)
	local inp2 = newInput()
	for _, e in ipairs(p2.enemies) do e.alive = false end
	local pillar = findSolid(p2, function(s)
		return s.h >= 40 and s.x >= p2.ox + 200
	end)
	if pillar then
		local pd = pillar.depth and ((pillar.depth.min + pillar.depth.max) * 0.5) or 0
		p2.player.x = pillar.x + pillar.w + 22
		p2.player.depth = pd
		p2.player.facing = 1 -- 目标点 player.x - 70 落在柱子内部
		p2.partner.x = p2.player.x - 10
		p2.partner.depth = pd
		local jitterFlips = 0
		local prevVx = 0
		for _ = 1, 90 do
			stepOne(p2, inp2)
			if math.abs(p2.partner.vx) > 5 then
				local s = p2.partner.vx > 0 and 1 or -1
				if prevVx ~= 0 and s ~= prevVx then
					jitterFlips = jitterFlips + 1
				end
				prevVx = s
			end
		end
		check(
			"T8b partner safe target projection prevents pillar jitter",
			jitterFlips <= 2,
			string.format("jitterFlips=%d partX=%.1f partD=%.1f", jitterFlips, p2.partner.x, p2.partner.depth)
		)
	end
end

-- ============================================================================
-- 9. 潜行 NPC（拾荒者桌下等待速度归零 + 演练关全宽门洞脱困 + 猎犬巡逻安全）
-- ============================================================================
do
	-- 9a: village 桌下 60 拍等待期间拾荒者速度归零，不原地狂奔
	local p = new(gameplay.Play, rooms.VILLAGE_ROOM)
	local inp = newInput()
	local anim = new(animMod.ActorAnimController)
	local tbl = p.room.arch
	check("T9a village table fixture found", tbl ~= nil and tbl.h > 0)
	if tbl and tbl.h > 0 then
		local td = tbl.depth and ((tbl.depth.min + tbl.depth.max) * 0.5) or 0
		p.player.x = (tbl.x0 + tbl.x1) * 0.5
		p.player.y = 0
		p.player.depth = td
		p.player.crouch = true
		p.player.h = 38
		p.scavX = p.player.x + 12
		p.scavDepth = td
		p.scavState = "chase"
		p.scavChase = true
		p.scavT = 0
		anim:reset(p)
		for _ = 1, 20 do
			stepOne(p, inp)
			anim:updateEnemiesAndNpcs(STEP, 1, p)
		end
		check(
			"T9a scavenger stops moving cleanly while waiting over underTable player",
			p.scavT > 0 and math.abs(p.scavVx) < 0.01 and math.abs(p.scavDepthSpeed) < 0.01 and not anim.scavMoving,
			string.format("scavT=%d vx=%.2f ds=%.2f animMoving=%s", p.scavT, p.scavVx, p.scavDepthSpeed, tostring(anim.scavMoving))
		)
	end

	-- 9b: tutorial 全宽门洞阻挡拾荒者：触发停步后超时退出追逐，不永久死锁
	local pt = new(gameplay.Play, tutorialStage.TUTORIAL_ROOM)
	local inpt = newInput()
	pt.childMode = true
	pt.player.w = 24
	pt.player.h = 56
	pt.player.x = 1140 -- arch 在 1210..1290 全宽，玩家在左、拾荒者在右
	pt.player.y = 0
	pt.player.depth = 0
	pt.scavX = 1345
	pt.scavDepth = 0
	pt.scavState = "chase"
	pt.scavChase = true
	pt.scavT = 0
	local exitedChase = false
	for _ = 1, 240 do
		stepOne(pt, inpt)
		if pt.scavState ~= "chase" then
			exitedChase = true
			break
		end
	end
	check(
		"T9b scavenger escapes full-width arch deadlock instead of chasing forever",
		exitedChase and pt.scavX >= 1290,
		string.format("exited=%s state=%s scavX=%.1f", tostring(exitedChase), tostring(pt.scavState), pt.scavX)
	)

	-- 9c: forest 猎犬巡逻与回岗：速度有界、不出道路纵深
	local pf = new(gameplay.Play, rooms.FOREST_ROOM)
	local inpf = newInput()
	local maxDogDD = 0
	local prevDogD = pf.dogDepth
	for _ = 1, 180 do
		stepOne(pf, inpf)
		local dd = math.abs(pf.dogDepth - prevDogD)
		if dd > maxDogDD then maxDogDD = dd end
		prevDogD = pf.dogDepth
	end
	local dmin = pf.room.depth.min + ACTOR_DEPTH_HALF
	local dmax = pf.room.depth.max - ACTOR_DEPTH_HALF
	check(
		"T9c forest dog patrols safely within depth bounds",
		pf.dogDepth >= dmin - 0.5 and pf.dogDepth <= dmax + 0.5 and maxDogDD <= 200 * STEP + 0.1,
		string.format("dogX=%.1f dogD=%.1f maxDD=%.3f", pf.dogX, pf.dogDepth, maxDogDD)
	)
end

print(string.format("NPC_NAV_SUMMARY pass=%d fail=%d", pass, fail))
assert(fail == 0, string.format("verify-npc-nav failed (%d failures)", fail))
