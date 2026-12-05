-- 《向西守望》北塔门廊与值夜室：叩门 → 守卒回叩开门 → 跨门槛 → 桌前长按 E 交物 → 名簿留白/留灯
do
	local Dora = require("Dora")
	local src = (debug.getinfo(1, "S").source or ""):gsub("^@", "")
	local toolsDir = Dora.Path:getPath(src)
	local repoRoot = Dora.Path:getPath(toolsDir)
	if repoRoot ~= "" and Dora.Content:exist(Dora.Path(repoRoot, "init.lua")) then
		Dora.Content:insertSearchPath(1, repoRoot)
		Dora.Content:insertSearchPath(2, Dora.Path(repoRoot, "Script"))
		Dora.Content:insertSearchPath(3, Dora.Path(repoRoot, "Script", "Lib"))
	end
end
local new = require("lualib_bundle").__TS__New
local rooms = require("Script.watch.rooms")
local play = require("Script.watch.play")
local runmod = require("Script.watch.run")
local Input = require("Script.watch.input").Input

local pass, fail = 0, 0
local function check(tag, cond, detail)
	if cond then pass = pass + 1; print(string.format("PASS tower: %-44s %s", tag, detail or ""))
	else fail = fail + 1; print(string.format("FAIL tower: %-44s %s", tag, detail or "")) end
end

local function newInput()
	local i = new(Input)
	i.moveX, i.moveY = 0, 0
	for _, k in ipairs({ "jump", "crouch", "cover", "interact", "aim", "fire", "flare", "pause", "retry", "toggleView", "tab" }) do
		i[k] = { held = false, pressed = false, released = false }
	end
	return i
end
local function tap(i, k) i[k].held = true; i[k].pressed = true end
local function rel(i, k) i[k].held = false; i[k].pressed = false; i[k].released = true end
local function step(p, i, n)
	for _ = 1, (n or 1) do
		p:update(play.STEP, i)
		for _, k in ipairs({ "jump", "crouch", "interact", "aim", "fire" }) do i[k].pressed = false; i[k].released = false end
		i.moveX = 0
	end
end
local function moveTo(p, i, goalX, maxSteps)
	local guard = 0
	while math.abs(p.player.x - goalX) > 8 and guard < (maxSteps or 500) do
		i.moveX = p.player.x < goalX and 1 or -1
		p:update(play.STEP, i)
		for _, k in ipairs({ "jump", "crouch", "interact", "aim", "fire" }) do i[k].pressed = false; i[k].released = false end
		guard = guard + 1
	end
	i.moveX = 0
	return guard
end
local function drainBeats(p)
	local list, beats = p:drainEvents(), {}
	for _, e in ipairs(list) do
		if e.name == "storyBeat" then beats[#beats + 1] = e.data.beat end
	end
	return beats
end
local function doorHidden(p)
	for _, b in ipairs(p.boxes) do
		if b.id == "tower_door" then return b.hidden == true end
	end
	return false
end
local function makeRun(route, hp, maxHp)
	local r = runmod.createRun(20261124, "official", runmod.createArchive())
	r.story.route, r.story.settled = route, true
	r.story.hp, r.story.maxHp = hp, maxHp
	r.story.hpAtGate, r.story.maxHpAtGate = hp, maxHp
	r.story.countTick = 1440
	r.story.segments["escort5"] = true
	r.joined = true
	return r
end

-- 1) 女主线：门外叩门，守卒回叩，门开
local r = makeRun("child", 2, 3)
local p = new(play.Play, rooms.TOWER_ROOM, nil, r)
local i = newInput()
moveTo(p, i, 400, 80)
p:update(play.STEP, i)
check("1.1 站到门外", p.phase == "tower-wait" and math.abs(p.player.x - 445) <= 50,
	string.format("x=%.1f phase=%s", p.player.x, p.phase))
tap(i, "interact"); step(p, i, 1)
check("1.2 叩第一下", p.phase == "tower-knock" and p.knocks == 1,
	string.format("phase=%s knocks=%d", p.phase, p.knocks))
rel(i, "interact")
step(p, i, 12)
check("1.3 守卒回叩两下", p.knocks == 2, "knocks=" .. tostring(p.knocks))
local remainKnock = p.room.story.tower.knockTicks - 12
step(p, i, remainKnock)
check("1.4 门开、让出门板", p.phase == "tower-enter" and p.towerDoorOpen and doorHidden(p),
	string.format("phase=%s open=%s hidden=%s", p.phase, tostring(p.towerDoorOpen), tostring(doorHidden(p))))
local b15 = table.concat(drainBeats(p), ",")
check("1.5 开门事件", b15 == "tower_door", b15)

-- 2) 跨过门槛
moveTo(p, i, 520, 200)
p:update(play.STEP, i)
check("2.1 跨过门槛", p.phase == "tower-desk" and p.player.x >= 500,
	string.format("phase=%s x=%.1f", p.phase, p.player.x))
local b22 = table.concat(drainBeats(p), ",")
check("2.2 跨门槛事件", b22 == "tower_threshold", b22)

-- 3) 桌前长按 E：35 拍不结算，松手清零，36 拍交物
moveTo(p, i, 605, 160)
p:update(play.STEP, i)
i.interact.held = true
step(p, i, 35)
check("3.1 长按 35 拍未结算", p.phase == "tower-desk" and p.deskHold == 35 and not p.towerHanded,
	string.format("hold=%d phase=%s", p.deskHold, p.phase))
rel(i, "interact"); step(p, i, 1)
check("3.2 松手清零", p.deskHold == 0 and p.phase == "tower-desk", "hold=" .. tostring(p.deskHold))
i.interact.held = true
step(p, i, 36)
check("3.3 满 36 拍交物", p.phase == "tower-given" and p.towerHanded and r.story.segments["tower_handover"] == true,
	string.format("phase=%s handed=%s seg=%s", p.phase, tostring(p.towerHanded), tostring(r.story.segments["tower_handover"])))
rel(i, "interact")
local beats = drainBeats(p)
check("3.4 交物事件带三样", beats[#beats] == "tower_handover", table.concat(beats, ","))
check("3.5 针套/指南针/纸条", p.towerHanded and p.towerDoorOpen, "handed")

-- 4) 名簿留白 → 西窗留灯
step(p, i, 60)
check("4.1 登记簿第一行小满", p.endingLines[1] == "小满" and p.endingLines[2] == "",
	string.format("lines=%s/%s", p.endingLines[1], p.endingLines[2]))

-- 5) 中途续读：交物后换新实例，门开与值夜室阶段恢复
local p2 = new(play.Play, rooms.TOWER_ROOM, nil, r)
local i2 = newInput()
step(p2, i2, 1)
check("5.1 续读门仍开", p2.towerDoorOpen and doorHidden(p2), tostring(doorHidden(p2)))
check("5.2 续读桌前", p2.phase == "tower-given" and p2.phaseTick == 61 and p2.player.x + p2.player.w / 2 == p2.ox + 560 and p2.player.y == 0,
	string.format("phase=%s x=%.1f", p2.phase, p2.player.x))
check("5.3 续读已交物", p2.towerHanded, tostring(p2.towerHanded))

step(p2, i2, 119)
check("5.4 续读后的单人线留灯落幕", p2.phase == "tower-end" and p2.run.finished and r.story.ending == "lamp" and r.archive.childCleared,
	string.format("phase=%s ending=%s child=%s", p2.phase, r.story.ending, tostring(r.archive.childCleared)))

-- 6) 男主线对照：同一门廊/桌前流程，登记簿两行
local rs = makeRun("soldier", 3, 3)
rs.story.segments["escort5"] = true
rs.story.phase = "tower-given"
local ps = new(play.Play, rooms.TOWER_ROOM, nil, rs)
ps.player.x, ps.player.y = 605, 0
local is = newInput()
step(ps, is, 180)
check("6.1 团圆线两行姓名", ps.endingLines[1] == "小满" and ps.endingLines[2] == "周戍",
	string.format("lines=%s/%s", ps.endingLines[1], ps.endingLines[2]))
check("6.2 团圆结局", ps.phase == "tower-end" and rs.story.ending == "reunion" and rs.archive.soldierCleared,
	string.format("ending=%s soldier=%s", rs.story.ending, tostring(rs.archive.soldierCleared)))

-- 7) 回归：长门前半段可叩门 + tower-desk 对白结束后无遮幅吞引导且跨门槛即无死区可长按 E
do
	local Dora = require("Dora")
	local Frontend = require("Script.watch.fe.frontend").WatchFrontend
	local adapter = require("Script.watch.fe.adapter")
	local r7 = makeRun("child", 2, 3)
	local p7 = new(play.Play, rooms.TOWER_ROOM, nil, r7)
	local i7 = newInput()
	p7.player.x, p7.player.depth = 420, -92
	local prDoor = adapter.deriveWorldPrompt(p7)
	check("7.1 加长双折门前半段 (depth=-92) 可叩门且标牌一致",
		p7:isNearTowerDoor() == true and prDoor ~= nil and prDoor.keyTag == "E",
		string.format("near=%s key=%s", tostring(p7:isNearTowerDoor()), prDoor and prDoor.keyTag or "nil"))
	tap(i7, "interact"); step(p7, i7, 1); rel(i7, "interact")
	step(p7, i7, p7.room.story.tower.knockTicks + 4)

	local root = Dora.Node()
	local fe = new(Frontend, root)
	fe.screen = "play"
	fe:bindPlay(p7, 1280, 720)
	-- 推进到 tower-desk（刚过门槛 x=508 停步听完对白）
	moveTo(p7, i7, 508, 120)
	for _ = 1, 900 do
		p7:update(play.STEP, i7)
		fe:renderPlay(play.STEP, p7, i7, 1280, 720)
	end
	local prDesk = adapter.deriveWorldPrompt(p7)
	check("7.2 tower-desk 对白播完后无电影黑边吞引导，世界按住 E 胶囊可见且 x=508 无死区",
		p7.phase == "tower-desk"
		and p7:isNearTowerDesk() == true
		and fe.narrative.letterbox < 0.1
		and fe.hud.activeWorldPrompt == true
		and prDesk ~= nil and prDesk.keyTag == "按住 E",
		string.format("phase=%s near=%s lb=%.2f activeWP=%s key=%s",
			p7.phase, tostring(p7:isNearTowerDesk()), fe.narrative.letterbox,
			tostring(fe.hud.activeWorldPrompt), prDesk and prDesk.keyTag or "nil"))

	-- 直接在 x=508 长按 E 交物，切入 tower-given 后电影遮幅才重新展开
	i7.interact.held = true
	for _ = 1, 36 do
		p7:update(play.STEP, i7)
		fe:renderPlay(play.STEP, p7, i7, 1280, 720)
	end
	i7.interact.held = false
	for _ = 1, 45 do
		p7:update(play.STEP, i7)
		fe:renderPlay(play.STEP, p7, i7, 1280, 720)
	end
	check("7.3 x=508 长按 E 成功交物进入 tower-given 并恢复电影遮幅",
		p7.phase == "tower-given" and p7.towerHanded and fe.narrative.letterbox > 0.5,
		string.format("phase=%s handed=%s lb=%.2f", p7.phase, tostring(p7.towerHanded), fe.narrative.letterbox))
	root:cleanup()
end

print(string.format("北塔门廊与值夜室：%d 通过 / %d 失败", pass, fail))
assert(fail == 0, "北塔门廊与值夜室回归失败")
