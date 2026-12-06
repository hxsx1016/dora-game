-- 《向西守望》小满单人线情绪演出、对白递进与 2D/3D 光影滤镜全链路自动化验收脚本
--
-- 用法（引擎项目上下文）：dofile("tools/verify-xiaoman-emotion.lua")

local Dora = require("Dora")
local new = require("lualib_bundle").__TS__New
local rooms = require("Script.watch.rooms")
local playmod = require("Script.watch.play")
local runmod = require("Script.watch.run")
local inputmod = require("Script.watch.input")
local Frontend = require("Script.watch.fe.frontend").WatchFrontend
local gradeMod = require("Script.watch.fe.renderer.atmosphere_grade")
local expectPostFx = gradeMod.resolveViewPostFxMode() == "builtin"

local DT = playmod.STEP
local pass = 0
local fail = 0

local function check(tag, cond, detail)
	if cond then
		pass = pass + 1
		print(string.format("PASS  %-44s %s", tag, detail or ""))
	else
		fail = fail + 1
		print(string.format("FAIL  %-44s %s", tag, detail or ""))
	end
end

local function makeInput()
	local i = new(inputmod.Input)
	i.moveX = 0; i.moveY = 0
	i.inside = true
	i.mx, i.my = 640, 360
	i.jump = { held = false, pressed = false, released = false }
	i.crouch = { held = false, pressed = false, released = false }
	i.cover = { held = false, pressed = false, released = false }
	i.interact = { held = false, pressed = false, released = false }
	i.aim = { held = false, pressed = false, released = false }
	i.fire = { held = false, pressed = false, released = false }
	i.retry = { held = false, pressed = false, released = false }
	i.pause = { held = false, pressed = false, released = false }
	return i
end

local function visibleTexts(fe)
	local out = {}
	local buckets = { "xs", "sm", "md", "lg", "xl", "banner", "title" }
	for _, b in ipairs(buckets) do
		local list = fe.texts.pools[b]
		if list ~= nil then
			for _, lb in ipairs(list) do
				if lb.visible and lb.text ~= nil and lb.text ~= "" then
					out[#out + 1] = lb.text
				end
			end
		end
	end
	return out
end

local function hasVisibleSubstr(fe, sub)
	for _, t in ipairs(visibleTexts(fe)) do
		if t:find(sub, 1, true) ~= nil then
			return true
		end
	end
	return false
end

local function countCue(audio, cueId)
	local total, backend = 0, 0
	for _, e in ipairs(audio:getPlayLog()) do
		if e.cueId == cueId then
			total = total + 1
			if e.playedBackend then
				backend = backend + 1
			end
		end
	end
	return total, backend
end

local function stepRender(n, p, inp, fe, stepSim)
	for _ = 1, n do
		if stepSim then
			p:update(DT, inp)
		end
		fe:renderPlay(DT, p, inp, 1280, 720)
		inp.interact.pressed = false
		inp.interact.released = false
		inp.frameInteractPressed = false
	end
end

print("==== 小满线情绪演出与 2D/3D 光影滤镜全链路验收开始 ====")

-- ---------------------------------------------------------------- 1. 2D 城门残血（gate-hold -> gate-send -> P05）
do
	local root = Dora.Node()
	local fe = new(Frontend, root)
	fe.screen = "play"
	local inp = makeInput()
	local r = runmod.createRun(20261205, "official", runmod.createArchive())
	local p = new(playmod.Play, rooms.GATE_ROOM, nil, r)
	fe:bindPlay(p, 1280, 720)

	-- 1.1 gate-hold 残血 (<80%) 依次触发 GATE_WOUND -> GATE_WOUND_XM -> GATE_WOUND_ZS + 冰火残血滤镜与原生后处理
	p.phase = "gate-hold"
	p.hp = 2; p.maxHp = 3
	local seenHold = {}
	for _ = 1, 520 do
		fe:renderPlay(DT, p, inp, 1280, 720)
		local id = fe.narrative:getActiveDialogue().id
		if id ~= "" then seenHold[id] = true end
	end
	local dbgHold = fe.atmosphereGrade:getDebugState()
	check("1.1 gate-hold 残血三连对白(WOUND->XM->ZS)齐备",
		seenHold["GATE_WOUND"] and seenHold["GATE_WOUND_XM"] and seenHold["GATE_WOUND_ZS"],
		string.format("W=%s XM=%s ZS=%s", tostring(seenHold["GATE_WOUND"]), tostring(seenHold["GATE_WOUND_XM"]), tostring(seenHold["GATE_WOUND_ZS"])))
	check("1.2 gate-hold 残血原生后处理与冰火渐晕生效",
		dbgHold.modeTag == "gate-2d-wounded"
			and (expectPostFx and (dbgHold.shaderSupported and dbgHold.postEffectActive) or (not dbgHold.postEffectActive))
			and dbgHold.saturation < 0.89 and dbgHold.vignetteStrength > 0.10,
		string.format("mode=%s expectFx=%s shader=%s active=%s sat=%.3f vig=%.3f", dbgHold.modeTag, tostring(expectPostFx), tostring(dbgHold.shaderSupported), tostring(dbgHold.postEffectActive), dbgHold.saturation, dbgHold.vignetteStrength))

	-- 1.3 gate-send 残血：先 D10 再接 GATE_SEND_CHILD_XM -> GATE_SEND_CHILD_ZS，并保留城内远火音景
	p.phase = "gate-send"
	p.player.x = p.room.story.gate.doorX
	fe:renderPlay(DT, p, inp, 1280, 720)
	local firstSend = fe.narrative:getActiveDialogue().id
	local seenSend = { [firstSend] = true }
	for _ = 1, 560 do
		fe:renderPlay(DT, p, inp, 1280, 720)
		local id = fe.narrative:getActiveDialogue().id
		if id ~= "" then seenSend[id] = true end
	end
	local dbgSend = fe.atmosphereGrade:getDebugState()
	check("1.3 gate-send 残血起手 D10 并递进 XM/ZS 拉扯对白",
		firstSend == "D10" and seenSend["GATE_SEND_CHILD_XM"] and seenSend["GATE_SEND_CHILD_ZS"],
		string.format("first=%s XM=%s ZS=%s", firstSend, tostring(seenSend["GATE_SEND_CHILD_XM"]), tostring(seenSend["GATE_SEND_CHILD_ZS"])))
	check("1.4 gate-send 残血饱和度进一步收紧至 <=0.84",
		dbgSend.modeTag == "gate-2d-wounded" and dbgSend.saturation <= 0.84,
		string.format("mode=%s sat=%.3f", dbgSend.modeTag, dbgSend.saturation))

	-- 1.5 P05 城门送别：展示小满乞求「别关门」且保留周戍双句「慢慢数到二十」「敲两下门」
	inp.interact.pressed = true; inp.interact.held = true
	p:update(DT, inp)
	inp.interact.pressed = false; inp.interact.held = false
	local sawPlea, sawZhou = false, false
	for _ = 1, 140 do
		p:update(DT, inp)
		fe:renderPlay(DT, p, inp, 1280, 720)
		if hasVisibleSubstr(fe, "别关门") then sawPlea = true end
		if hasVisibleSubstr(fe, "慢慢数到二十") and hasVisibleSubstr(fe, "敲两下门") then sawZhou = true end
	end
	local dbgP05 = fe.atmosphereGrade:getDebugState()
	check("1.5 P05 送别展示小满拦门呼喊并保持周戍双句可见",
		p.phase == "gate-farewell" and sawPlea and sawZhou and dbgP05.modeTag == "gate-2d-farewell",
		string.format("phase=%s plea=%s zhou=%s mode=%s sat=%.3f", p.phase, tostring(sawPlea), tostring(sawZhou), dbgP05.modeTag, dbgP05.saturation))

	root:cleanup()
end

-- ---------------------------------------------------------------- 2. 3D 城门 24 秒数数（门后战声 -> 重响骤寂 -> 焦灼结尾）
do
	local root = Dora.Node()
	local fe = new(Frontend, root)
	fe.screen = "play"
	local inp = makeInput()
	local r = runmod.createRun(20261205, "official", runmod.createArchive())
	r.story.route = "child"; r.story.settled = true
	local p = new(playmod.Play, rooms.GATE_ROOM, nil, r)
	p.hp = 2; p.maxHp = 3
	p.phase = "gate-count"
	p.countTick = 0
	p.player.x = p.room.story.gate.doorX + 30
	p.partner.x = p.room.story.gate.doorX
	fe:bindPlay(p, 1280, 720)
	fe.audio:clearPlayLog()

	local gatePl = fe:getPlugin("fe-01-gate-transition")
	local silentBefore12 = true
	local silentAfter12 = false
	local sawCount18 = false
	local sawG04Part1 = false
	local sawG04Part2 = false

	for tick = 1, playmod.GATE_COUNT_END + 280 do
		if tick <= playmod.GATE_COUNT_END then
			p.phase = "gate-count"
			p.countTick = tick
		elseif tick <= playmod.GATE_COUNT_END + 220 then
			-- 对应 play.ts 真实 G04 等候拍：数满二十后留在 gate-count，玩家未按右前播放两段心绪台词
			p.phase = "gate-count"
			p.countTick = playmod.GATE_COUNT_END
		else
			p.phase = "gate-walk"
			p.countTick = playmod.GATE_COUNT_END
		end
		fe:renderPlay(DT, p, inp, 1280, 720)
		local gDbg = gatePl:getDebugState()
		if tick == 450 then silentBefore12 = not gDbg.behindGateSilent end
		if tick == 750 then silentAfter12 = gDbg.behindGateSilent end
		if tick >= 1150 and tick <= 1250 and hasVisibleSubstr(fe, "十八……哥？") then
			sawCount18 = true
		end
		if tick >= playmod.GATE_COUNT_END and tick <= playmod.GATE_COUNT_END + 220 then
			if hasVisibleSubstr(fe, "你怎么还不出来") then sawG04Part1 = true end
			if hasVisibleSubstr(fe, "先去北塔等你") then sawG04Part2 = true end
		end
	end

	local cLock, bLock = countCue(fe.audio, "gate:behind:lock")
	local cShot1, bShot1 = countCue(fe.audio, "gate:behind:shot1")
	local cClash, bClash = countCue(fe.audio, "gate:behind:clash")
	local cShot2, bShot2 = countCue(fe.audio, "gate:behind:shot2")
	local cThud, bThud = countCue(fe.audio, "gate:behind:thud")
	local dbgGate3d = fe.atmosphereGrade:getDebugState()

	check("2.1 24s 门后五段叙事声景各播 1 次且实机出声",
		cLock == 1 and bLock == 1 and cShot1 == 1 and bShot1 == 1 and cClash == 1 and bClash == 1 and cShot2 == 1 and bShot2 == 1 and cThud == 1 and bThud == 1,
		string.format("lock=%d/%d shot1=%d/%d clash=%d/%d shot2=%d/%d thud=%d/%d", cLock, bLock, cShot1, bShot1, cClash, bClash, cShot2, bShot2, cThud, bThud))
	check("2.2 第 12 拍重撞前有声、第 13 拍起门内骤寂",
		silentBefore12 and silentAfter12,
		string.format("before12_active=%s after12_silent=%s", tostring(silentBefore12), tostring(silentAfter12)))
	check("2.3 第 18 拍呼哥与第 20 拍两段式心绪字幕完整呈现",
		sawCount18 and sawG04Part1 and sawG04Part2,
		string.format("c18=%s g04p1=%s g04p2=%s", tostring(sawCount18), tostring(sawG04Part1), tostring(sawG04Part2)))
	check("2.4 3D 转景末段饱和度落入冷寂区(<=0.68)",
		dbgGate3d.modeTag == "gate-3d-silent" and dbgGate3d.saturation <= 0.68
			and (expectPostFx and dbgGate3d.postEffectActive or not dbgGate3d.postEffectActive),
		string.format("mode=%s expectFx=%s sat=%.3f active=%s", dbgGate3d.modeTag, tostring(expectPostFx), dbgGate3d.saturation, tostring(dbgGate3d.postEffectActive)))

	root:cleanup()
end

-- ---------------------------------------------------------------- 3. 3D 城外（O1 -> 红布琥珀回暖 + O2 -> O3 + 冷雨）
do
	local root = Dora.Node()
	local fe = new(Frontend, root)
	fe.screen = "play"
	local inp = makeInput()
	local r = runmod.createRun(20261205, "official", runmod.createArchive())
	r.story.route = "child"; r.story.settled = true; r.story.countTick = playmod.GATE_COUNT_END
	local p = new(playmod.Play, rooms.OUTSIDE_ROOM, nil, r)
	fe:bindPlay(p, 1280, 720)

	p.player.x = p.ox + 210
	stepRender(90, p, inp, fe, false)
	local idO1 = fe.narrative:getActiveDialogue().id
	local dbgCold = fe.atmosphereGrade:getDebugState()
	check("3.1 城外初入触发 O1_GATE_SILENT 且启用冷雨与低饱和",
		idO1 == "O1_GATE_SILENT" and dbgCold.modeTag == "outside-3d-cold" and dbgCold.rainIntensity >= 0.45 and dbgCold.saturation <= 0.72,
		string.format("id=%s mode=%s rain=%.2f sat=%.3f", idO1, dbgCold.modeTag, dbgCold.rainIntensity, dbgCold.saturation))

	-- 模拟红布车落窝触发 red_cart_memory 节拍：验证 O2_RED_CLOTH 与 1.85s 琥珀回暖
	p:emit("storyBeat", { beat = "red_cart_memory", x = p.player.x, room = "outside", durationTicks = 30 })
	local sawO2 = false
	local maxMemSat = 0
	local sawMemMode = false
	for _ = 1, 95 do
		fe:renderPlay(DT, p, inp, 1280, 720)
		if fe.narrative:getActiveDialogue().id == "O2_RED_CLOTH" then sawO2 = true end
		local d = fe.atmosphereGrade:getDebugState()
		if d.saturation > maxMemSat then maxMemSat = d.saturation end
		if d.modeTag == "outside-3d-memory" then sawMemMode = true end
	end
	stepRender(100, p, inp, fe, false)
	local dbgAfterMem = fe.atmosphereGrade:getDebugState()
	check("3.2 红布回忆触发 O2_RED_CLOTH 且 1.85s 琥珀回暖后回冷",
		sawO2 and sawMemMode and maxMemSat >= 0.84 and dbgAfterMem.modeTag == "outside-3d-cold" and dbgAfterMem.saturation <= 0.72,
		string.format("o2=%s memMode=%s peakSat=%.3f afterSat=%.3f", tostring(sawO2), tostring(sawMemMode), maxMemSat, dbgAfterMem.saturation))

	p.player.x = p.ox + 860
	stepRender(180, p, inp, fe, false)
	local sawO3 = (fe.narrative:getActiveDialogue().id == "O3_WIND") or hasVisibleSubstr(fe, "哥怎么还没追上来")
	check("3.3 城外盐埂触发升级版 O3_WIND 焦灼问哥",
		sawO3, "id=" .. fe.narrative:getActiveDialogue().id)

	root:cleanup()
end

-- ---------------------------------------------------------------- 4. 3D 空村（V1 -> 桌下恐惧压迫 V2 -> 暗渠免按 E 自动四连问哥）
do
	local root = Dora.Node()
	local fe = new(Frontend, root)
	fe.screen = "play"
	local inp = makeInput()
	local r = runmod.createRun(20261205, "official", runmod.createArchive())
	r.story.route = "child"; r.story.settled = true; r.story.countTick = playmod.GATE_COUNT_END
	local p = new(playmod.Play, rooms.VILLAGE_ROOM, nil, r)
	fe:bindPlay(p, 1280, 720)

	p.player.x = p.ox + 220
	stepRender(40, p, inp, fe, false)
	local idV1 = fe.narrative:getActiveDialogue().id

	-- 钻入木桌下（crouch + x=340）
	p.player.x = p.ox + 340
	p.player.crouch = true
	local sawV2 = false
	for _ = 1, 210 do
		fe:renderPlay(DT, p, inp, 1280, 720)
		if fe.narrative:getActiveDialogue().id == "V2_UNDERTABLE" then sawV2 = true end
	end
	local dbgTable = fe.atmosphereGrade:getDebugState()
	check("4.1 空村桌下触发 V2_UNDERTABLE 且低饱和压迫暗角拉紧",
		idV1 == "V1_SCAV" and sawV2 and dbgTable.modeTag == "village-3d-undertable" and dbgTable.saturation <= 0.56 and dbgTable.vignetteStrength >= 0.45,
		string.format("v1=%s v2=%s mode=%s sat=%.3f vig=%.3f", idV1, tostring(sawV2), dbgTable.modeTag, dbgTable.saturation, dbgTable.vignetteStrength))

	-- 暗渠凹位（无需按 E）：自动完整播出 D27 -> D28 -> D29 -> V3_DENIAL
	p.passed = true
	p.player.crouch = false
	p.player.x = p.ox + 600
	local seenCulvert = {}
	for _ = 1, 820 do
		fe:renderPlay(DT, p, inp, 1280, 720)
		local id = fe.narrative:getActiveDialogue().id
		if id ~= "" then seenCulvert[id] = true end
	end
	check("4.2 暗渠石栅无需按 E 自动播完 D27->D28->D29->V3_DENIAL",
		seenCulvert["D27"] and seenCulvert["D28"] and seenCulvert["D29"] and seenCulvert["V3_DENIAL"],
		string.format("D27=%s D28=%s D29=%s DENIAL=%s",
			tostring(seenCulvert["D27"]), tostring(seenCulvert["D28"]), tostring(seenCulvert["D29"]), tostring(seenCulvert["V3_DENIAL"])))

	root:cleanup()
end

-- ---------------------------------------------------------------- 5. 3D 密林（F2 孤惧失控 -> F4 溪湾破晓回暖）
do
	local root = Dora.Node()
	local fe = new(Frontend, root)
	fe.screen = "play"
	local inp = makeInput()
	local r = runmod.createRun(20261205, "official", runmod.createArchive())
	r.story.route = "child"; r.story.settled = true; r.story.countTick = playmod.GATE_COUNT_END
	local p = new(playmod.Play, rooms.FOREST_ROOM, nil, r)
	fe:bindPlay(p, 1280, 720)

	p.player.x = p.ox + 820
	stepRender(90, p, inp, fe, false)
	local idF2 = fe.narrative:getActiveDialogue().id
	local dbgWoods = fe.atmosphereGrade:getDebugState()
	check("5.1 密林深处触发 F2_LONELY 且冷寂低饱和生效",
		idF2 == "F2_LONELY" and dbgWoods.modeTag == "forest-3d-cold" and dbgWoods.saturation <= 0.68,
		string.format("id=%s mode=%s sat=%.3f", idF2, dbgWoods.modeTag, dbgWoods.saturation))

	p.player.x = p.ox + 1400
	local sawF4 = false
	for _ = 1, 280 do
		fe:renderPlay(DT, p, inp, 1280, 720)
		if fe.narrative:getActiveDialogue().id == "F4_CREEK" then sawF4 = true end
	end
	local dbgDawn = fe.atmosphereGrade:getDebugState()
	check("5.2 溪湾见灯触发 F4_CREEK 且破晓饱和度显著回升",
		sawF4 and dbgDawn.modeTag == "forest-3d-dawn" and dbgDawn.saturation >= 0.78,
		string.format("f4=%s mode=%s sat=%.3f", tostring(sawF4), dbgDawn.modeTag, dbgDawn.saturation))

	root:cleanup()
end

-- ---------------------------------------------------------------- 6. 3D 北塔 F03（D18/D19 不被吞字、自然接 D20、暖灯回正自动卸载 postEffect）
do
	local root = Dora.Node()
	local fe = new(Frontend, root)
	fe.screen = "play"
	local inp = makeInput()
	local r = runmod.createRun(20261205, "official", runmod.createArchive())
	r.story.route = "child"; r.story.settled = true; r.story.countTick = playmod.GATE_COUNT_END
	local p = new(playmod.Play, rooms.TOWER_ROOM, nil, r)
	fe:bindPlay(p, 1280, 720)

	-- 6.1 tower-desk 阶段不抢播 D18/D19（交由 F03 写簿过场呈现）
	p.towerDoorOpen = true
	p.phase = "tower-desk"
	p.player.x = p.ox + 560
	local deskSawD18 = false
	for _ = 1, 600 do
		fe:renderPlay(DT, p, inp, 1280, 720)
		local id = fe.narrative:getActiveDialogue().id
		if id == "D18" or id == "D19" then deskSawD18 = true end
	end
	check("6.1 tower-desk 不抢播 D18/D19，彻底防交物吞字",
		not deskSawD18, "deskSawD18=" .. tostring(deskSawD18))

	-- 6.2 启动 F03 结局过场：验证 D18 -> D19 -> D20 -> 静默定格 + 室内饱和度归 1.0 自动卸载 postEffect
	p.phase = "tower-given"
	p.phaseTick = 0
	local sawD18, sawD19, sawD20, silentAt75 = false, false, false, false
	for f = 1, 480 do
		if f == 240 then p.phase = "tower-end" end
		fe:renderPlay(DT, p, inp, 1280, 720)
		if hasVisibleSubstr(fe, "送你出城那人呢") then sawD18 = true end
		if hasVisibleSubstr(fe, "会不会回不来了") then sawD19 = true end
		if hasVisibleSubstr(fe, "朝西那盏灯，能留着吗") then sawD20 = true end
		if f == 455 then
			silentAt75 = not hasVisibleSubstr(fe, "送你出城") and not hasVisibleSubstr(fe, "会不会回不来") and not hasVisibleSubstr(fe, "朝西那盏灯")
		end
	end
	local dbgTower = fe.atmosphereGrade:getDebugState()
	check("6.2 F03 结局依次展示 D18->D19->D20 并在定格段静默收净",
		sawD18 and sawD19 and sawD20 and silentAt75,
		string.format("D18=%s D19=%s D20=%s silent7.5s=%s", tostring(sawD18), tostring(sawD19), tostring(sawD20), tostring(silentAt75)))
	check("6.3 北塔暖室饱和度回正至 ~1.0 且自动卸载 View.postEffect",
		dbgTower.modeTag == "tower-3d-warm" and dbgTower.saturation >= 0.985 and not dbgTower.postEffectActive,
		string.format("mode=%s sat=%.3f active=%s", dbgTower.modeTag, dbgTower.saturation, tostring(dbgTower.postEffectActive)))

	root:cleanup()
end

-- ---------------------------------------------------------------- 7. 暂停 / 菜单 / 销毁安全卸载 View.postEffect
do
	local root = Dora.Node()
	local fe = new(Frontend, root)
	fe.screen = "play"
	local inp = makeInput()
	local r = runmod.createRun(20261205, "official", runmod.createArchive())
	r.story.route = "child"; r.story.settled = true; r.story.countTick = playmod.GATE_COUNT_END
	local p = new(playmod.Play, rooms.VILLAGE_ROOM, nil, r)
	fe:bindPlay(p, 1280, 720)
	p.player.x = p.ox + 260
	stepRender(60, p, inp, fe, false)
	local activeBefore = fe.atmosphereGrade:getDebugState().postEffectActive

	p.paused = true
	fe:renderPlay(DT, p, inp, 1280, 720)
	local activeOnPause = fe.atmosphereGrade:getDebugState().postEffectActive

	p.paused = false
	stepRender(20, p, inp, fe, false)
	local activeResumed = fe.atmosphereGrade:getDebugState().postEffectActive

	fe.screen = "title"
	fe:renderMenu(DT, inp, 1280, 720)
	local activeInMenu = fe.atmosphereGrade:getDebugState().postEffectActive

	root:cleanup()
	check("7.1 暂停/回菜单/销毁自动卸载 View.postEffect，恢复后无损重挂",
		(expectPostFx and (activeBefore and activeResumed) or (not activeBefore and not activeResumed))
			and not activeOnPause and not activeInMenu and Dora.View.postEffect == nil,
		string.format("expectFx=%s before=%s pause=%s resumed=%s menu=%s viewPost=%s",
			tostring(expectPostFx), tostring(activeBefore), tostring(activeOnPause), tostring(activeResumed), tostring(activeInMenu), tostring(Dora.View.postEffect)))
end

print(string.format("==== 小满线情绪与光影滤镜验收汇总：PASS %d / FAIL %d ====", pass, fail))
assert(fail == 0, string.format("xiaoman emotion verification failed (%d)", fail))
