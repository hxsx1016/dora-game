-- 《向西守望》小满单人线：出城 → 空村 → 北塔 连续走位验收
-- 只用输入驱动（moveX/crouch/interact/aim），不直接改出口坐标；夹具只设入口存档与安全点。
local Dora = require("Dora")
local new = require("lualib_bundle").__TS__New
local rooms = require("Script.watch.rooms")
local play = require("Script.watch.play")
local runmod = require("Script.watch.run")
local Input = require("Script.watch.input").Input

local pass, fail = 0, 0
local function check(tag, cond, detail)
	if cond then pass = pass + 1; print(string.format("PASS child: %-46s %s", tag, detail or ""))
	else fail = fail + 1; print(string.format("FAIL child: %-46s %s", tag, detail or "")) end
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
local function clear(i) i.moveX = 0; i.pressed = false end
local function step(p, i, n)
	for _ = 1, (n or 1) do
		p:update(play.STEP, i)
		for _, k in ipairs({ "jump", "crouch", "interact", "aim", "fire" }) do i[k].pressed = false; i[k].released = false end
		i.moveX = 0
	end
end
local function hold(p, i, x, n)
	i.moveX = x >= 0 and 1 or -1
	step(p, i, n)
	i.moveX = 0
end
local function moveTo(p, i, goalX, maxSteps)
	local guard = 0
	while math.abs(p.player.x - goalX) > 8 and guard < (maxSteps or 400) do
		i.moveX = p.player.x < goalX and 1 or -1
		p:update(play.STEP, i)
		for _, k in ipairs({ "jump", "crouch", "interact", "aim", "fire" }) do i[k].pressed = false; i[k].released = false end
		guard = guard + 1
	end
	i.moveX = 0
	return guard
end

local function makeRun()
	local r = runmod.createRun(20261124, "official", runmod.createArchive())
	r.story.route = "child"
	r.story.settled = true
	r.story.hp, r.story.maxHp = 2, 3
	r.story.hpAtGate, r.story.maxHpAtGate = 2, 3
	r.story.countTick = 1440
	r.joined = false
	return r
end

local r = makeRun()
local p = new(play.Play, rooms.OUTSIDE_ROOM, nil, r)
local i = newInput()
p.player.x = 160
p.player.y = 96
step(p, i, 2)
print(string.format("[child 城外] x=%.1f y=%.1f 车轴=%.1f", p.player.x, p.player.y, p.cartAxle))

local latch = p:cartLatchBounds()
check("1.0 拉车前低拱内有挡栓", latch ~= nil and latch.width > 0 and latch.height == p.room.arch.h)

-- 1) 从出生点走到唯一红布车的右柄，按住 E + D 拉车。
local duplicateCart = false
for _, b in ipairs(p.boxes) do
	duplicateCart = duplicateCart or b.id == "outside_red_cart"
end
check("1.1 石阶旁没有第二个红布车实体", not duplicateCart)
moveTo(p, i, p.cartAxle + p.room.cart.handleOffset, 150)
tap(i, "interact")
step(p, i, 1)
check("1.2 右柄接手后仍需拉到车窝", p.gripping and not p.cartDocked)
for _ = 1, 200 do
	i.moveX = 1
	step(p, i, 1)
	if p.cartDocked then break end
end
i.interact.held = false
check("1.2 拉开一次写入跨房快照", r.story.segments["outside_cart"] == true, "segment=" .. tostring(r.story.segments["outside_cart"]))

check("1.3 红布车落窝收起挡栓", p.cartDocked and p:cartLatchBounds() == nil
	and math.abs(p.cartAxle - p.room.cart.endX) < 0.01)
local resumed = new(play.Play, rooms.OUTSIDE_ROOM, nil, r)
check("1.4 重进城外时仍从已入窝的单车状态继续", resumed.cartDocked and resumed:cartLatchBounds() == nil)

-- 2) 下石阶到 0 层，蹲过拱 280–360
moveTo(p, i, 40, 240)
step(p, i, 60)
check("2.1 石阶口已通，落到 0 层", p.player.y <= 1, string.format("x=%.1f y=%.1f", p.player.x, p.player.y))
i.crouch.held = true
moveTo(p, i, 340, 200)
check("2.2 蹲着穿过 44 高的拱", p.player.x >= 300, string.format("x=%.1f crouch=%s", p.player.x, tostring(p.player.crouch)))
i.crouch.held = false

-- 3) 墙根小路：车落窝后只挡站姿，小满蹲着从车底钻过去，再走到底进村（1150）
i.crouch.held = true
moveTo(p, i, 1160, 760)
i.crouch.held = false
step(p, i, 4)
check("3.1 墙根走完切村口", p.wantRoom == "village" or p.room.key == "village", string.format("x=%.1f want=%s cp=%d", p.player.x, tostring(p.wantRoom), p.checkpoint))

-- 4) 村口：拾瓶、投砖地引开、蹲桌下、钻暗渠
local v = new(play.Play, rooms.VILLAGE_ROOM, nil, r)
v.player.x = v.ox + 160
step(v, i, 2)
moveTo(v, i, v.ox + 116, 120)
tap(i, "interact")
step(v, i, 2)
check("4.1 拾起瓶子", v.hasBottle == true, "hasBottle=" .. tostring(v.hasBottle))

-- 在桌前蹲下，用准星瞄向右侧砖地，松手后观察落点和拾荒者。
moveTo(v, i, v.ox + 300, 120)
i.crouch.held = true
i.aim.held = true
local brickX = assert(v.room.brickX)
for _ = 1, 40 do
	v:aimAt(brickX, 2)
	step(v, i, 1)
end
i.aim.held = false; i.aim.released = true
local turnedAt
for _ = 1, 90 do
	step(v, i, 1)
	if v.scavState == "turn" then turnedAt = v.scavX end
	if turnedAt and v.scavState == "walk" and math.abs(brickX - v.scavX) < math.abs(brickX - turnedAt) then break end
end
local impact, impacts = nil, 0
for _, e in ipairs(v.events) do
	if e.name == "bottleLanded" then impact, impacts = e.data, impacts + 1 end
end
check("4.2 瓶子落到砖地引开拾荒者", impacts == 1 and impact.surface == "brick" and impact.heard
	and math.abs(impact.x - brickX) < 1 and math.abs(v.bottleLandX - brickX) < 1
	and math.abs(v.scavTargetX - brickX) < 1 and turnedAt and v.scavState == "walk"
	and math.abs(brickX - v.scavX) < math.abs(brickX - turnedAt),
	string.format("land=%.1f surface=%s heard=%s target=%.1f scav=%.1f state=%s",
		v.bottleLandX, impact and impact.surface or "-", tostring(impact and impact.heard),
		v.scavTargetX, v.scavX, v.scavState))

moveTo(v, i, v.ox + 400, 220)
step(v, i, 30)
local footBeats = {}
for _, e in ipairs(v.events) do
	if e.name == "storyBeat" and (e.data.beat == "footstep_near" or e.data.beat == "footstep_far") then table.insert(footBeats, e.data.beat) end
end
check("4.3 桌下听脚步提示触发", #footBeats > 0, "beats=" .. table.concat(footBeats, ","))
i.crouch.held = false
moveTo(v, i, v.ox + 650, 260)
step(v, i, 4)
check("4.4 站姿越过旧出口仍在空村", v.passed and v.player.x >= v.ox + 640
    and not v.player.crouch and v.room.key == "village" and v.wantRoom == "",
    string.format("x=%.1f want=%s", v.player.x - v.ox, v.wantRoom))
moveTo(v, i, v.ox + 600, 90)
step(v, i, 4)
check("4.5 站在暗渠口保持本房", v.player.x >= v.ox + 560 and v.player.x <= v.ox + 640
    and not v.player.crouch and v.wantRoom == "", string.format("x=%.1f", v.player.x - v.ox))
i.crouch.held = true
step(v, i, 1)
check("4.6 中道蹲下仍在院内", v.wantRoom == "")
i.moveY = -1
step(v, i, 50)
i.moveY = 0
check("4.7 蹲着向后墙钻暗渠切森林", v.player.crouch and v.wantRoom == "forest", "want=" .. tostring(v.wantRoom))
i.crouch.held = false

-- 5) 森林：树根窄洞 / 溪湾 / 林缘
local f = new(play.Play, rooms.FOREST_ROOM, nil, r)
f.player.x = f.ox + 120
step(f, i, 2)
i.crouch.held = true
moveTo(f, i, f.ox + 330, 160)
check("5.1 蹲进树根窄洞", f.forestPath == "burrow", "path=" .. tostring(f.forestPath))
i.crouch.held = false
i.crouch.held = true
moveTo(f, i, f.ox + 1210, 720)
i.crouch.held = false
if f.waterSeen then
	-- 已在溪湾
end
check("5.2 溪湾看见水里灯", f.waterSeen == true and r.story.segments["water_lantern"] == true,
	"seen=" .. tostring(f.waterSeen))
moveTo(f, i, f.ox + 1460, 200)
step(f, i, 4)
check("5.3 林缘上岸进塔", f.wantRoom == "tower" or f.room.key == "tower", "want=" .. tostring(f.wantRoom))

-- 6) 塔门留灯（child 线）
local t = new(play.Play, rooms.TOWER_ROOM, nil, r)
t.player.x = t.ox + 420
step(t, i, 2)
moveTo(t, i, t.ox + 420, 40)
tap(i, "interact")
step(t, i, 4)
check("6.1 塔门敲两下", t.knocks >= 1 or t.phase == "tower-knock", string.format("phase=%s knocks=%d", t.phase, t.knocks))
rel(i, "interact")
step(t, i, (rooms.TOWER_ROOM.story.tower.knockTicks or 90) + 4)
check("6.2 门开 · 跨过门槛", (t.phase == "tower-enter" or t.phase == "tower-desk") and t.towerDoorOpen,
	string.format("phase=%s open=%s", t.phase, tostring(t.towerDoorOpen)))
moveTo(t, i, t.ox + 605, 240)
print(string.format("[dbg tower] x=%.1f phase=%s open=%s", t.player.x - t.ox, t.phase, tostring(t.towerDoorOpen)))
i.interact.held = true
step(t, i, 36)
i.interact.held = false
for _ = 1, 220 do
	t:update(play.STEP, i)
	for _, k in ipairs({ "jump", "crouch", "interact", "aim", "fire" }) do i[k].pressed = false; i[k].released = false end
	if t.phase == "tower-end" then break end
end
check("6.3 小满单人线落下留灯结局", t.phase == "tower-end" and t.endingLines[1] == "小满" and t.endingLines[2] == "",
	string.format("phase=%s lines=%s/%s", t.phase, t.endingLines[1], t.endingLines[2]))

-- 瓶架模型、拾取提示和实际 E 输入共用同一个可用窗口。
do
	local sample = new(play.Play, rooms.VILLAGE_ROOM, nil, makeRun())
	local inp = newInput()
	local prompt = require("Script.watch.fe.adapter").deriveWorldPrompt
	local function pickupHint()
		local hint = prompt(sample)
		return hint ~= nil and hint.label == "拾起瓶子"
	end
	local function pick()
		tap(inp, "interact")
		step(sample, inp, 1)
		rel(inp, "interact")
	end
	sample.player.x = 145
	sample.player.depth = -44
	local distantHint = pickupHint()
	pick()
	check("7.1 远侧不可隔道取瓶", not distantHint and not sample.hasBottle)
	sample.player.depth = 0
	local nearHint = pickupHint()
	pick()
	check("7.2 瓶架前提示和拾取一致", nearHint and sample.hasBottle)
	sample:aimAt(608, 0)
	inp.aim.held = true
	step(sample, inp, 18)
	inp.aim.held, inp.aim.released = false, true
	step(sample, inp, 1)
	local flying = sample.bottleFly ~= nil
	pick()
	check("7.3 飞行中不能从空架取第二瓶", flying and not sample.hasBottle)
	step(sample, inp, 40)
	local landedHint = pickupHint()
	pick()
	check("7.4 落地余音期间无拾取提示也不可取瓶",
		sample.bottleLandT > 0 and not landedHint and not sample.hasBottle)
	step(sample, inp, 60)
	local restockedHint = pickupHint()
	pick()
	check("7.5 补瓶后可以再次拾取", restockedHint and sample.hasBottle)
end

do
	local inp = newInput()
	inp.crouch.held = true
	for _, position in ipairs({{-44, 0}, {0, 54}}) do
		local outside = new(play.Play, rooms.FOREST_ROOM, nil, makeRun())
		outside.player.x, outside.player.depth, outside.player.y = 340, position[1], position[2]
		outside.dogX, outside.dogState = 390, "chase"
		step(outside, inp, 1)
		check("7.6 梁外及梁顶不算进洞 depth=" .. position[1] .. " y=" .. position[2],
			outside.forestPath == "" and not outside.run.story.segments.forest_burrow
			and outside.dogState == "chase")
	end
	for _, startX in ipairs({480, 940}) do
		local trail = new(play.Play, rooms.FOREST_ROOM, nil, makeRun())
		trail.player.x = startX
		moveTo(trail, inp, startX + 100, 190)
		check("7.7 蹲行能踩上凸起的林地 x=" .. startX,
			trail.player.x > startX + 80 and trail.player.y == 22 and trail.player.onGround)
	end
end

print(string.format("小满单人线走位：%d 通过 / %d 失败", pass, fail))
assert(fail == 0, "小满单人线走位验收失败")
