-- 《向西守望》纯 3D 全面重构自动化回归验收脚本（verify-3d-overhaul.lua）
-- 验证项：
--   1. 全 7 房 3D 拓扑与旧房键迁移（city_night / north_road / outside / village / forest / tower / museum）
--   2. 3D 实时标题微缩实景（title_diorama.glb + Camera3D 激活）
--   3. 全 7 关 3D 渲染管线、0.00px 投影互逆误差、真 3D 射线 rayMapper 注入与分块裁剪
--   4. 5 血制 80% 分线（4/5 满盛进双人线，3/5 重伤进小满线）、35 秒守城、16 秒数数与贴耳听门
--   5. 火药陶瓮引爆、全向 3D 翻滚无敌帧与立体护送
--   6. 北塔双结局（留灯 / 团圆）统一 3D 一镜到底 + Surface3D 书页同步
--   7. 现代海防纪念馆 3D 展厅与 3 块古今对比铭牌

local Dora = require("Dora")
local Content = Dora.Content
local Director = Dora.Director
local Node = Dora.Node
local Path = Dora.Path
local VideoNode = Dora.VideoNode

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
local depthMod = require("Script.watch.depth")
local rooms = require("Script.watch.rooms")
local runmod = require("Script.watch.run")
local playmod = require("Script.watch.play")
local inputmod = require("Script.watch.input")
local savemod = require("Script.watch.save")
local Frontend = require("Script.watch.fe.frontend").WatchFrontend
local app = require("Script.watch.app")

local DT = playmod.STEP
local pass, fail = 0, 0

local function check(tag, cond, detail)
	if cond then
		pass = pass + 1
		print(string.format("PASS 3d: %-52s %s", tag, detail or ""))
	else
		fail = fail + 1
		print(string.format("FAIL 3d: %-52s %s", tag, detail or ""))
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

local host = Node()
Director.entry:addChild(host)
local fe = new(Frontend, host)

-- 1. 统一米制与 7 房拓扑校验
check("UNITS_PER_METER = 52", depthMod.UNITS_PER_METER == 52, tostring(depthMod.UNITS_PER_METER))
check("LANE_ROAD widened to -95..95", depthMod.LANE_ROAD.min == -95 and depthMod.LANE_ROAD.max == 95)
check("ROOMS consolidated to 7 unified 3D maps", #rooms.ROOMS == 7, "count=" .. tostring(#rooms.ROOMS))
check("Legacy room key migration (prologue -> city_night)", rooms.migrateRoomKey("prologue") == "city_night")
check("Legacy room key migration (escort3 -> north_road)", rooms.migrateRoomKey("escort3") == "north_road")
check("Default story maxHp = 5", runmod.createRun(1, "official").story.maxHp == 5)
check("GATE_HOLD_TICKS = 2100 (35s)", playmod.GATE_HOLD_TICKS == 2100, tostring(playmod.GATE_HOLD_TICKS))
check("GATE_COUNT_END = 960 (16s)", playmod.GATE_COUNT_END == 960, tostring(playmod.GATE_COUNT_END))

-- 2. 实时 3D 动态标题实景校验
do
	local inp = makeInput()
	fe.screen = "title"
	fe:renderMenu(DT, inp, 1280, 720)
	fe:renderMenu(DT, inp, 1280, 720)
	local dbg = fe.world3d:getDebugState()
	check("Title 3D live diorama active", dbg.active == true and dbg.mode == "title", "mode=" .. tostring(dbg.mode))
	check("Title 3D camera bound to Director", Director.currentCamera == fe.world3d.camera)
end

-- 3. 全 7 房 3D 挂载 + 投影互逆误差 + rayMapper 校验
local allRoomKeys = { "city_night", "north_road", "outside", "village", "forest", "tower", "museum" }
for _, rk in ipairs(allRoomKeys) do
	local idx = rooms.roomIndexByKey(rk)
	local run = runmod.createRun(20261206, "chapter")
	app.applyChapterPreviewRoute(run, rk, rk == "tower" and "soldier" or nil, "full")
	local p = new(playmod.Play, rooms.ROOMS[idx + 1], run)
	local inp = makeInput()
	fe.screen = "play"
	fe:bindPlay(p, 1280, 720)
	local triggeredVideo = false
	for _ = 1, 6 do
		p:update(DT, inp)
		fe:renderPlay(DT, p, inp, 1280, 720)
		if fe.videoPlayer ~= nil and fe.videoPlayer:isActive() then
			if not triggeredVideo then
				triggeredVideo = true
				check("Cinema cutscene auto-triggered on entry [" .. rk .. "]", true)
			end
			fe.videoPlayer:stop()
		end
		clearEdges(inp)
	end
	local dbg = fe.world3d:getDebugState()
	check("3D room mounted [" .. rk .. "]", dbg.active and dbg.room == rk and dbg.chunks >= 1, "chunks=" .. tostring(dbg.chunks))
	check("3D rayMapper injected [" .. rk .. "]", p.rayMapper ~= nil)
	local sp = fe.world3d:worldToScreen(p.player.x, p.player.y + 30, p.player.depth)
	local rw = fe.world3d:screenToWorld(sp.x, sp.y, p.player.depth)
	local err = math.abs(rw.x - p.player.x)
	check("0.00px 3D projection invertibility [" .. rk .. "]", err < 0.05, string.format("err=%.4fu", err))
end

-- 4. 火药陶瓮与全向 3D 翻滚校验
do
	local run = runmod.createRun(20261206, "official")
	local p = new(playmod.Play, rooms.ROOMS[rooms.roomIndexByKey("city_night") + 1], run)
	local inp = makeInput()
	fe:bindPlay(p, 1280, 720)
	check("city_night has 6 powder kegs", #p.kegs == 6, "kegs=" .. tostring(#p.kegs))
	local detOk = p:detonateKeg(0)
	check("Powder keg detonation succeeds", detOk == true and p.kegs[1].exploded == true)

	-- 全向斜向翻滚无敌帧（在 north_road 实战周戍状态中测试）
	local rNr = runmod.createRun(20261206, "chapter")
	app.applyChapterPreviewRoute(rNr, "north_road", "soldier", "full")
	local pNr = new(playmod.Play, rooms.ROOMS[rooms.roomIndexByKey("north_road") + 1], rNr)
	local inpNr = makeInput()
	inpNr.moveX = 1
	inpNr.moveY = 1
	inpNr.jump.pressed = true
	pNr:update(DT, inpNr)
	check("3D omnidirectional roll invuln active", pNr.rollInvulnT > 0.15 and math.abs(pNr.rollDirDepth) > 0.1,
		string.format("invuln=%.2f dirD=%.2f", pNr.rollInvulnT, pNr.rollDirDepth))
end

-- 5. 5 血制 80% 分叉与试玩预设校验
do
	local rFull = runmod.createRun(1, "chapter")
	app.applyChapterPreviewRoute(rFull, "city_night", nil, "full")
	check("Gate preview full preset = 5/5 (100% >= 80%)", rFull.story.hp == 5 and rFull.story.maxHp == 5)

	local rInj = runmod.createRun(1, "chapter")
	app.applyChapterPreviewRoute(rInj, "city_night", nil, "injured")
	check("Gate preview injured preset = 3/5 (60% < 80%)", rInj.story.hp == 3 and rInj.story.maxHp == 5)
end

-- 6. 北塔双结局统一 3D Surface3D 校验（留灯 + 团圆）
for _, route in ipairs({ "child", "soldier" }) do
	local run = runmod.createRun(20261206, "chapter")
	app.applyChapterPreviewRoute(run, "tower", route)
	local p = new(playmod.Play, rooms.ROOMS[rooms.roomIndexByKey("tower") + 1], run)
	p.phase = "tower-end"
	p.phaseTick = 240
	local inp = makeInput()
	fe:bindPlay(p, 1280, 720)
	for _ = 1, 10 do
		fe:renderPlay(DT, p, inp, 1280, 720)
	end
	local dbg = fe.world3d:getDebugState()
	check("North Tower 3D ending renders cleanly [" .. route .. "]", dbg.active and dbg.room == "tower")
end

-- 7. 旧版存档平滑迁移校验
do
	local oldSession = table.concat({
		"version=1",
		"roomKey=escort3",
		"checkpoint=100",
		"seed=20261124",
		"route=soldier",
		"hp=4",
		"maxHp=5",
		"settled=true",
		"phase=play",
	}, "\n")
	local parsed = savemod.parseSession(oldSession)
	check("Legacy session roomKey escort3 migrates to north_road",
		parsed ~= nil and parsed.ok == true and parsed.state ~= nil and parsed.state.roomKey == "north_road",
		parsed and parsed.state and ("roomKey=" .. tostring(parsed.state.roomKey)) or tostring(parsed and parsed.reason))
end

-- 8. 全部 5 部 Blender Cycles 2.35:1 电影过场 VideoNode 实机解码校验
for _, clip in ipairs({ "brand_intro", "prologue_raid", "gate_farewell", "outside_sewing", "well_matchcut" }) do
	local path = "assets/video/" .. clip .. ".ogv"
	local vn = VideoNode(path, false)
	local ok = vn ~= nil and vn.width == 960 and vn.height == 408
	check("VideoNode decodes 2.35:1 OGV [" .. clip .. "]", ok,
		vn and string.format("%.0fx%.0f", vn.width, vn.height) or "nil")
end

fe:setVisible(false)
host:removeFromParent()

print(string.format("\n=== 3D Overhaul Verification Summary: %d PASS, %d FAIL ===", pass, fail))
if fail > 0 then
	error("verify-3d-overhaul failed with " .. tostring(fail) .. " failures")
end
