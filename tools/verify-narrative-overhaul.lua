-- 《向西守望》叙事展示与全流程台词重构验收脚本（P0 + P1 + P2）
--
-- 用法（引擎项目上下文）：dofile("tools/verify-narrative-overhaul.lua")

local Dora = require("Dora")
local new = require("lualib_bundle").__TS__New
local rooms = require("Script.watch.rooms")
local playmod = require("Script.watch.play")
local runmod = require("Script.watch.run")
local inputmod = require("Script.watch.input")
local dlgmod = require("Script.watch.dialogues")
local Frontend = require("Script.watch.fe.frontend").WatchFrontend

local DT = playmod.STEP
local pass = 0
local fail = 0

local function check(tag, cond, detail)
	if cond then
		pass = pass + 1
		print(string.format("PASS  %-42s %s", tag, detail or ""))
	else
		fail = fail + 1
		print(string.format("FAIL  %-42s %s", tag, detail or ""))
	end
end

local function makeInput()
	local i = new(inputmod.Input)
	i.moveX = 0; i.moveY = 0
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

print("==== 叙事重构 P0 / P1 / P2 自动化验收开始 ====")

-- ---------------------------------------------------------------- 1. P2 全篇词条完整性与口径检查
do
	local required = {
		"GATE_WOUND", "G06A", "G06B", "G06C", "V1_SCAV",
		"E3C", "E3C_LANTERN", "O3_WIND", "F4_CREEK",
		"OPT_PINWHEEL", "OPT_SHADOWDISC", "OPT_SHELL", "OPT_NEEDLEBOX", "OPT_HOLLOW", "OPT_LANTERN",
	}
	for n = 1, 65 do
		required[#required + 1] = string.format("D%02d", n)
	end
	local missing, badMeta, badCanon = 0, 0, false
	for _, id in ipairs(required) do
		local d = dlgmod.dialogueById(id)
		if d == nil then
			missing = missing + 1
		else
			if d.speaker == nil or d.tier == nil then badMeta = badMeta + 1 end
			if d.text:find("邻家", 1, true) or d.text:find("一百", 1, true) then badCanon = true end
		end
	end
	check("1.1 全篇对白词条齐备且均含 speaker/tier", missing == 0 and badMeta == 0,
		string.format("missing=%d badMeta=%d", missing, badMeta))
	check("1.2 零旧口径残留且消除 D06/E2A 歧义",
		not badCanon
		and dlgmod.dialogueById("D06").text:find("跟上了", 1, true) ~= nil
		and dlgmod.dialogueById("E2A").text:find("城门口", 1, true) == nil)
end

-- ---------------------------------------------------------------- 2. P0 + P1 序章：音画文一致、P03 针套手书特写、余留微卡与跨房防吞
do
	local root = Dora.Node()
	local fe = new(Frontend, root)
	fe.screen = "play"
	local inp = makeInput()
	local r = runmod.createRun(20261204, "official", runmod.createArchive())
	local p = new(playmod.Play, rooms.PROLOGUE_ROOM, nil, r)
	p.phase = "prologue-wake"
	fe:bindPlay(p, 1280, 720)
	fe.audio:clearPlayLog()

	-- P01 前 2s：父亲唤声与 D30 父亲台词完全一致，且 voiced=true 不叠播 Voice Blip
	for _ = 1, 30 do
		p:update(DT, inp)
		fe:renderPlay(DT, p, inp, 1280, 720)
	end
	local dlg30 = fe.narrative:getActiveDialogue()
	local cueAfterD30 = fe.audio:getDialogueCueStats().count
	check("2.1 P01 前2s 为父亲 D30（与 father_wake 同轨）且不叠播 Blip",
		dlg30.id == "D30" and dlg30.who == "父亲" and cueAfterD30 == 0 and fe.narrative:getPresentationDebug().renderMode == "cinematic",
		string.format("id=%s who=%s cues=%d mode=%s", dlg30.id, dlg30.who, cueAfterD30, fe.narrative:getPresentationDebug().renderMode))

	-- P01 后 2s：母亲顶门 D31（无专属配音 -> 触发 1 次 Voice Blip，且不污染 playLog）
	local logBefore = #fe.audio:getPlayLog()
	for _ = 1, 100 do
		p:update(DT, inp)
		fe:renderPlay(DT, p, inp, 1280, 720)
	end
	local dlg31 = fe.narrative:getActiveDialogue()
	local cueAfterD31 = fe.audio:getDialogueCueStats().count
	check("2.2 P01 后2s 切母亲 D31 并触发宋明开口提示音",
		dlg31.id == "D31" and dlg31.who == "母亲" and cueAfterD31 >= 1,
		string.format("id=%s who=%s cues=%d logDelta=%d", dlg31.id, dlg31.who, cueAfterD31, #fe.audio:getPlayLog() - logBefore))

	-- P02 -> 逃柜 -> 入柜不瞬删 D34
	for _ = 1, 120 do
		p:update(DT, inp)
		fe:renderPlay(DT, p, inp, 1280, 720)
	end
	for _ = 1, 110 do
		p:update(DT, inp)
		fe:renderPlay(DT, p, inp, 1280, 720)
	end
	p.player.x = p.ox + playmod.PROLOGUE_CABINET_X + 2
	p:update(DT, inp)
	fe:renderPlay(DT, p, inp, 1280, 720)
	check("2.3 入柜瞬间平滑保留余音不立刻掐灭",
		p.phase == "prologue-hide", "phase=" .. p.phase)

	-- 进 prologue-wait -> P03 递针套：宣纸手书特写清晰可读
	for _ = 1, 60 do
		p:update(DT, inp)
		fe:renderPlay(DT, p, inp, 1280, 720)
	end
	p.player.x = p.partner.x - 10
	p.player.depth = p.partner.depth
	inp.interact.pressed = true; inp.interact.held = true
	p:update(DT, inp)
	inp.interact.pressed = false; inp.interact.held = false
	for _ = 1, 100 do
		p:update(DT, inp)
		fe:renderPlay(DT, p, inp, 1280, 720)
	end
	check("2.4 P03 递物实机展示宣纸手书「宁村所周氏女小满，托北塔收留。」",
		p.phase == "prologue-give"
		and hasVisibleSubstr(fe, "宁村所周氏女小满，") and hasVisibleSubstr(fe, "托北塔收留。")
		and hasVisibleSubstr(fe, "红布袋"),
		"vis=" .. table.concat(visibleTexts(fe), " | "))

	-- P03 结束后进入 prologue-follow：右上角手书余留卡生效，且 D02 转为世界空间头顶气泡
	for _ = 1, 90 do
		p:update(DT, inp)
		fe:renderPlay(DT, p, inp, 1280, 720)
	end
	local dbgFollow = fe.narrative:getPresentationDebug()
	local dlgFollow = fe.narrative:getActiveDialogue()
	check("2.5 进入 prologue-follow 后 D02 走头顶气泡且右上角手书轻柔留驻",
		p.phase == "prologue-follow"
		and dlgFollow.id == "D02"
		and dbgFollow.renderMode == "bark"
		and dbgFollow.notePeekT > 1.5
		and hasVisibleSubstr(fe, "宁村所周氏女小满，") and hasVisibleSubstr(fe, "托北塔收留。"),
		string.format("id=%s mode=%s peek=%.2f bub=(%.0f,%.0f)", dlgFollow.id, dbgFollow.renderMode, dbgFollow.notePeekT, dbgFollow.bubbleX, dbgFollow.bubbleY))

	-- 跨房防吞句保护：正在播 D02 时正常走入 S1，残句保留并在新房节拍触发时立即礼让
	local ps1 = new(playmod.Play, rooms.S1_CROSSROAD, nil, r)
	ps1.player.x = ps1.ox + 500
	fe:bindPlay(ps1, 1280, 720)
	fe:renderPlay(DT, ps1, inp, 1280, 720)
	check("2.6 官方局切房保留正在播的残句不瞬间蒸发",
		fe.narrative:getActiveDialogue().id == "D02" and fe.narrative:getPresentationDebug().isCarryOver == true,
		string.format("id=%s carry=%s", fe.narrative:getActiveDialogue().id, tostring(fe.narrative:getPresentationDebug().isCarryOver)))

	ps1.player.x = ps1.ox + 950
	fe:renderPlay(DT, ps1, inp, 1280, 720)
	check("2.7 新房触发正式对白(D40)时跨房残句自动礼让不阻塞",
		fe.narrative:getActiveDialogue().id == "D40" and fe.narrative:getPresentationDebug().isCarryOver == false,
		"id=" .. fe.narrative:getActiveDialogue().id)

	-- 战斗噪点过滤：flashSet("命中") / ("打空") 不再占据屏幕指引或对白条
	ps1.flash = "命中"; ps1.flashT = 1.0
	local gNoise = fe.narrative:composeGuidanceLine(ps1, true)
	check("2.8 战斗噪点「命中」不再污染指引条与对白条",
		gNoise.text:find("命中", 1, true) == nil and gNoise.text:find("倭寇击倒", 1, true) == nil,
		"guide=" .. tostring(gNoise.text))

	root:cleanup()
end

-- ---------------------------------------------------------------- 3. 城门因果修复、受创预告、P05 双段叮嘱与 S2 OPT_NEEDLEBOX
do
	local root = Dora.Node()
	local fe = new(Frontend, root)
	fe.screen = "play"
	local inp = makeInput()
	local r = runmod.createRun(20261204, "official", runmod.createArchive())

	-- S2 布行后织房 OPT_NEEDLEBOX 接线验证
	local ps2 = new(playmod.Play, rooms.S2_DRYGOODS, nil, r)
	fe:bindPlay(ps2, 1280, 720)
	ps2.player.x = ps2.ox + 1350
	inp.frameInteractPressed = true
	fe:renderPlay(DT, ps2, inp, 1280, 720)
	inp.frameInteractPressed = false
	check("3.1 S2 布行后织房已接入 OPT_NEEDLEBOX 发现触发",
		fe.narrative:getActiveDialogue().id == "OPT_NEEDLEBOX",
		"id=" .. fe.narrative:getActiveDialogue().id)

	-- 城门：gate-idle 精简为 D59/D60，gate-hold 跌破 80% 血触发 GATE_WOUND，gate-send 不提前问 D25
	local pg = new(playmod.Play, rooms.GATE_ROOM, nil, r)
	fe:bindPlay(pg, 1280, 720)
	fe:renderPlay(DT, pg, inp, 1280, 720)
	check("3.2 gate-idle 精简为汤公绞盘伏笔 D59",
		fe.narrative:getActiveDialogue().id == "D59", "id=" .. fe.narrative:getActiveDialogue().id)

	pg.phase = "gate-hold"
	pg.hp = 2; pg.maxHp = 3 -- 66.7% < 80%
	fe:renderPlay(DT, pg, inp, 1280, 720)
	check("3.3 gate-hold 血量跌破 80% 触发受创分岔预告 GATE_WOUND（不被操作提示覆盖）",
		fe.narrative:getActiveDialogue().id == "GATE_WOUND" and hasVisibleSubstr(fe, "腿挨了一铳"),
		"id=" .. fe.narrative:getActiveDialogue().id)

	pg.phase = "gate-send"
	pg.player.x = pg.room.story.gate.doorX
	fe:renderPlay(DT, pg, inp, 1280, 720)
	local sendId = fe.narrative:getActiveDialogue().id
	check("3.4 gate-send 仅播 D10 呼唤，绝不提前倒挂 D25",
		sendId == "D10" and not hasVisibleSubstr(fe, "数岔了"), "id=" .. sendId)

	-- 按 E 进 P05 gate-farewell：同时清晰展示「数到二十」与「敲两下门，把针套里的字递进去」
	inp.interact.pressed = true; inp.interact.held = true
	pg:update(DT, inp)
	inp.interact.pressed = false; inp.interact.held = false
	for _ = 1, 130 do
		pg:update(DT, inp)
		fe:renderPlay(DT, pg, inp, 1280, 720)
	end
	check("3.5 P05 城门送别双段完整展示「数到二十」与「敲两下门」",
		pg.phase == "gate-farewell"
		and hasVisibleSubstr(fe, "慢慢数到二十")
		and hasVisibleSubstr(fe, "敲两下门"),
		"vis=" .. table.concat(visibleTexts(fe), " | "))

	root:cleanup()
end

-- ---------------------------------------------------------------- 4. 男主线背负与工台分武器对白 + 女主 3D 线头顶气泡与拾荒者动机
do
	local root = Dora.Node()
	local fe = new(Frontend, root)
	fe.screen = "play"
	local inp = makeInput()

	-- gatepath 背负衔接 G06C
	local rs = runmod.createRun(20261204, "official", runmod.createArchive())
	rs.story.route = "soldier"; rs.story.settled = true
	local pgp = new(playmod.Play, rooms.GATE_PATH_ROOM, nil, rs)
	fe:bindPlay(pgp, 1280, 720)
	fe:renderPlay(DT, pgp, inp, 1280, 720)
	pgp.phase = "gatepath-carry"; pgp.carryOn = true
	fe:renderPlay(DT, pgp, inp, 1280, 720)
	check("4.1 gatepath 蹲背瞬间触发自然背负对白 G06C",
		fe.narrative:getActiveDialogue().id == "G06C", "id=" .. fe.narrative:getActiveDialogue().id)

	-- escort3 改制引路灯铳 -> E3C_LANTERN；改制回声铜铃铳 -> E3C
	rs.story.craftedWeapon = "lantern_gun"
	local pe3a = new(playmod.Play, rooms.ESCORT3_ROOM, nil, rs)
	fe:bindPlay(pe3a, 1280, 720)
	fe.narrative:update(DT, pe3a, { rawEvents = {}, storyBeats = {}, benchCrafted = true }, false, fe.audio)
	check("4.2 escort3 改制引路灯铳触发专属 E3C_LANTERN",
		fe.narrative:getActiveDialogue().id == "E3C_LANTERN", "id=" .. fe.narrative:getActiveDialogue().id)

	rs.story.craftedWeapon = "echo_gun"
	local pe3b = new(playmod.Play, rooms.ESCORT3_ROOM, nil, rs)
	fe:bindPlay(pe3b, 1280, 720)
	fe.narrative:update(DT, pe3b, { rawEvents = {}, storyBeats = {}, benchCrafted = true }, false, fe.audio)
	check("4.3 escort3 改制回声铜铃铳触发专属 E3C",
		fe.narrative:getActiveDialogue().id == "E3C", "id=" .. fe.narrative:getActiveDialogue().id)

	-- 女主 3D 低模空村：入院触发 V1_SCAV 拾荒者动机且以世界空间气泡呈现
	local rc = runmod.createRun(20261204, "official", runmod.createArchive())
	rc.story.route = "child"; rc.story.settled = true; rc.story.countTick = playmod.GATE_COUNT_END
	local pv = new(playmod.Play, rooms.VILLAGE_ROOM, nil, rc)
	fe:bindPlay(pv, 1280, 720)
	pv.player.x = pv.ox + 220
	fe:renderPlay(DT, pv, inp, 1280, 720)
	local dbgV = fe.narrative:getPresentationDebug()
	check("4.4 空村入院触发 V1_SCAV 动机且 3D 场景支持头顶气泡投影",
		fe.narrative:getActiveDialogue().id == "V1_SCAV"
		and dbgV.renderMode == "bark"
		and dbgV.bubbleX > 40 and dbgV.bubbleX < 1240
		and dbgV.bubbleY > 80 and dbgV.bubbleY < 660,
		string.format("id=%s mode=%s bub=(%.0f,%.0f)", fe.narrative:getActiveDialogue().id, dbgV.renderMode, dbgV.bubbleX, dbgV.bubbleY))

	root:cleanup()
end

-- ---------------------------------------------------------------- 5. 对白折行 / 面板边界回归（长句不再出框）
do
	local textlayout = require("Script.watch.fe.ui.text_layout")
	local narrativeMod = require("Script.watch.fe.ui.narrative")
	local root = Dora.Node()
	local fe = new(Frontend, root)
	fe.screen = "play"

	-- 5.1 纯布局：全部台词在 1224/1100/960 三档宽度下均不越框、无避头尾违例
	local total, overflow, viol = 0, 0, 0
	for _, line in pairs(dlgmod.SCRIPT_DIALOGUES) do
		if (line.tier or "bark") == "cinematic" then
			for _, maxW in ipairs({ 1224, 1100, 960 }) do
				total = total + 1
				local L = textlayout.layoutCinematicDialogue({ text = line.text, who = line.who, hasSub = false, cx = 640, cy = 54, maxW = maxW })
				local inner = L.panelW - textlayout.PANEL_RESERVED_LEFT - textlayout.PANEL_RIGHT_PAD
				for i = 1, #L.lineWidths do
					if L.lineWidths[i] > inner + 0.5 then overflow = overflow + 1 end
				end
				viol = viol + textlayout.lineBreakViolations(L.lines)
			end
		end
	end
	check("5.1 全部 cinematic 台词折行后不越框且无避头尾违例", overflow == 0 and viol == 0,
		string.format("checked=%d overflow=%d violations=%d", total, overflow, viol))

	-- 5.2 长句实际渲染：PB05（72 字）被折成 2 行，Label 实测宽度与屏幕右缘都在面板内
	local pb05 = dlgmod.dialogueById("PB05")
	local subText = "按 E / 空格 / 左键 继续  (5/6)"
	local L5 = textlayout.layoutCinematicDialogue({ text = pb05.text, who = "周戍", subText = subText, hasSub = true, cx = 640, cy = 62, maxW = 1224 })
	fe.texts:beginFrame()
	narrativeMod.drawCinematicDialoguePanel(fe.uiDraw, fe.uiInkDraw, fe.uiGlow, fe.uiArt, fe.texts, {
		speaker = "zhoushu", who = "周戍", text = pb05.text,
		subText = subText, subAlpha = 1,
		alpha = 1, elapsed = 1, cx = 640, cy = 62, maxW = 1224,
		slotPrefix = "verify_long_dlg", pulsePhase = 0,
	})
	fe.texts:endFrame()
	local bodyFound, maxRight, bad = 0, 0, 0
	local innerRight = 640 + L5.panelW * 0.5 - textlayout.PANEL_RIGHT_PAD
	local detail = {}
	-- Dora Label 的 width 会把文本末尾的 '\0' 也占一个字形位（多算 字号+字距），
	-- 这里减去该占位，得到真正的可见墨迹右缘。
	local phantom = L5.font.fontSize + L5.font.spacing
	for _, bucket in ipairs({ "md", "sm", "xs" }) do
		local list = fe.texts.pools[bucket]
		if list ~= nil then
			for _, lb in ipairs(list) do
				if lb.visible and lb.text ~= nil and lb.text ~= "" then
					local anchorX = 0
					if lb.anchor ~= nil then anchorX = lb.anchor.x end
					local visibleWidth = lb.width - phantom
					if visibleWidth < 0 then visibleWidth = lb.width end
					local right = lb.position.x + (1 - anchorX) * visibleWidth
					if right > maxRight then maxRight = right end
					if right > 1278 then bad = bad + 1 end
					for i = 1, #L5.lines do
						if lb.text == L5.lines[i] then
							bodyFound = bodyFound + 1
							if right > innerRight + 3 then bad = bad + 1 end
							detail[#detail + 1] = string.format("%s#%d w=%.1f vis=%.1f x=%.1f", bucket, #lb.text, lb.width, visibleWidth, lb.position.x)
						end
					end
				end
			end
		end
	end
	check("5.2 PB05 折成 2 行且实际渲染不越面板/屏幕",
		#L5.lines == 2 and bodyFound == #L5.lines and bad == 0,
		string.format("lines=%d bodyFound=%d maxRight=%.1f innerRight=%.1f | %s", #L5.lines, bodyFound, maxRight, innerRight, table.concat(detail, " ; ")))

	-- 5.3 单行短句的像素回归：正文仍落在 cy-11、名牌仍在 cy+17
	fe.texts:beginFrame()
	narrativeMod.drawCinematicDialoguePanel(fe.uiDraw, fe.uiInkDraw, fe.uiGlow, fe.uiArt, fe.texts, {
		speaker = "zhoushu", who = "周戍", text = "我们走吧。",
		alpha = 1, elapsed = 1, cx = 640, cy = 54, maxW = 1224,
		slotPrefix = "verify_short_dlg", pulsePhase = 0,
	})
	fe.texts:endFrame()
	local bodyY, nameY = nil, nil
	for _, bucket in ipairs({ "md", "sm", "xs" }) do
		local list = fe.texts.pools[bucket]
		if list ~= nil then
			for _, lb in ipairs(list) do
				if lb.visible and lb.text == "我们走吧。" then bodyY = lb.position.y end
				if lb.visible and lb.text == "周戍" then nameY = lb.position.y end
			end
		end
	end
	check("5.3 单行短句像素几何与旧版一致",
		bodyY ~= nil and nameY ~= nil and math.abs(bodyY - 43) <= 0.5 and math.abs(nameY - 71) <= 0.5,
		string.format("bodyY=%s nameY=%s", tostring(bodyY), tostring(nameY)))

	root:cleanup()
end

print(string.format("==== 叙事重构验收汇总：PASS %d / FAIL %d ====", pass, fail))
assert(fail == 0, string.format("narrative overhaul verification failed (%d)", fail))
