-- [ts]: narrative.ts
local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local __TS__ArraySome = ____lualib.__TS__ArraySome
local __TS__StringSplit = ____lualib.__TS__StringSplit
local __TS__StringTrim = ____lualib.__TS__StringTrim
local __TS__StringSlice = ____lualib.__TS__StringSlice
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign
local ____exports = {}
local ____Dora = require("Dora")
local Color = ____Dora.Color
local Rect = ____Dora.Rect
local Vec2 = ____Dora.Vec2
local ____play = require("Script.watch.play")
local GATE_COUNT_END = ____play.GATE_COUNT_END
local GATE_ROUTE_PERCENT = ____play.GATE_ROUTE_PERCENT
local gateCountAtTick = ____play.gateCountAtTick
local ____platform = require("Script.watch.platform")
local ZERO_SAFE_INSETS = ____platform.ZERO_SAFE_INSETS
local ____dialogues = require("Script.watch.dialogues")
local MUTE_SFX_CAPTIONS = ____dialogues.MUTE_SFX_CAPTIONS
local NEEDLE_NOTE_LINES = ____dialogues.NEEDLE_NOTE_LINES
local dialogueById = ____dialogues.dialogueById
local dialogueTierOf = ____dialogues.dialogueTierOf
local speakerIdOf = ____dialogues.speakerIdOf
local ____target = require("Script.watch.target")
local getActiveTarget = ____target.getActiveTarget
local ____objective_guide = require("Script.watch.fe.objective_guide")
local resolveObjectiveGuide = ____objective_guide.resolveObjectiveGuide
local ____text_layout = require("Script.watch.fe.ui.text_layout")
local layoutBarkDialogue = ____text_layout.layoutBarkDialogue
local layoutCinematicDialogue = ____text_layout.layoutCinematicDialogue
local wrapBlock = ____text_layout.wrapBlock
local ____theme = require("Script.watch.fe.theme")
local PALETTE = ____theme.PALETTE
local drawBlossomDot = ____theme.drawBlossomDot
local drawDiamond = ____theme.drawDiamond
local drawHairline = ____theme.drawHairline
local drawLoneSeal = ____theme.drawLoneSeal
local drawMistCurve = ____theme.drawMistCurve
local drawSilkKeycap = ____theme.drawSilkKeycap
local drawSilkVeil = ____theme.drawSilkVeil
local fillRadialGlow = ____theme.fillRadialGlow
local themeOf = ____theme.themeOf
local toChineseUpper = ____theme.toChineseUpper
local toColor = ____theme.toColor
local visualTextWidth = ____theme.visualTextWidth
function ____exports.speakerAccentOf(sp, urgent)
	if urgent == nil then
		urgent = false
	end
	if urgent then
		return PALETTE.rouge
	end
	if sp == "zhoushu" then
		return PALETTE.cyan
	end
	if sp == "xiaoman" then
		return PALETTE.amber
	end
	if sp == "father" then
		return PALETTE.amberDim
	end
	if sp == "mother" then
		return PALETTE.rougeSoft
	end
	if sp == "raider" then
		return PALETTE.rouge
	end
	if sp == "guard" then
		return PALETTE.amberCore
	end
	if sp == "scavenger" then
		return PALETTE.silkDim
	end
	return PALETTE.silkLine
end
function ____exports.speakerSealOf(sp)
	if sp == "zhoushu" then
		return "兄"
	end
	if sp == "xiaoman" then
		return "妹"
	end
	if sp == "father" then
		return "父"
	end
	if sp == "mother" then
		return "母"
	end
	if sp == "raider" then
		return "寇"
	end
	if sp == "scavenger" then
		return "民"
	end
	if sp == "guard" then
		return "卒"
	end
	return "记"
end
local function speakerPortraitPath(sp)
	if sp == "zhoushu" then
		return {
			path = "assets/art/actors-hd.clip|soldier_idle",
			wScale = 0.44,
			hScale = 0.92,
			yOff = -2,
			smooth = false
		}
	end
	if sp == "xiaoman" then
		return {
			path = "assets/art/actors-hd.clip|child_idle",
			wScale = 0.42,
			hScale = 0.88,
			yOff = -2,
			smooth = false
		}
	end
	if sp == "guard" then
		return {
			path = "assets/art/sprites_fe.clip|tower_guard_lantern",
			wScale = 0.62,
			hScale = 0.88,
			yOff = -1,
			smooth = false
		}
	end
	if sp == "raider" then
		return {
			path = "assets/art/sprites.clip|enemy_idle",
			wScale = 0.56,
			hScale = 0.86,
			yOff = -1,
			smooth = false
		}
	end
	if sp == "scavenger" then
		return {
			path = "assets/art/sprites.clip|scavenger_idle",
			wScale = 0.36,
			hScale = 0.86,
			yOff = -1,
			smooth = false
		}
	end
	if sp == "father" then
		return {
			path = "assets/art/cutscene_story_parts.clip|prologue_father_hand",
			wScale = 0.86,
			hScale = 0.72,
			yOff = 0,
			smooth = true
		}
	end
	if sp == "mother" then
		return {
			path = "assets/art/cutscene_story_parts.clip|f01_mother_stitch",
			wScale = 0.86,
			hScale = 0.68,
			yOff = 0,
			smooth = true
		}
	end
	return nil
end
--- 绘制宋明水墨角色肖像小圆窗（供 A 级演出对白框与过场插件复用）
function ____exports.drawSpeakerPortrait(uiDraw, uiInkDraw, uiGlow, art, texts, speaker, cx, cy, size, alpha, urgent, slotPrefix)
	local a = math.max(
		0,
		math.min(1, alpha)
	)
	if a <= 0.02 then
		return
	end
	local accent = ____exports.speakerAccentOf(speaker, urgent)
	local half = size * 0.5
	if uiGlow ~= nil then
		fillRadialGlow(
			uiGlow,
			cx,
			cy,
			half * 1.45,
			half * 1.35,
			toColor(
				accent,
				math.floor(52 * a + 0.5)
			),
			toColor(accent, 0),
			12
		)
	end
	uiDraw:drawRect(
		Rect(cx - half, cy - half, size, size),
		Color(
			10,
			14,
			22,
			math.floor(238 * a + 0.5)
		),
		1.2,
		toColor(
			accent,
			math.floor(210 * a + 0.5)
		)
	)
	uiInkDraw:drawRect(
		Rect(cx - half + 3, cy - half + 3, size - 6, size - 6),
		Color(0, 0, 0, 0),
		0.65,
		toColor(
			PALETTE.silkDim,
			math.floor(118 * a + 0.5)
		)
	)
	local spriteSpec = speakerPortraitPath(speaker)
	if spriteSpec ~= nil then
		art:tryPlacePath(
			spriteSpec.path,
			(slotPrefix .. "_portrait_") .. speaker,
			cx,
			cy + spriteSpec.yOff,
			size * spriteSpec.wScale,
			size * spriteSpec.hScale,
			{
				anchorX = 0.5,
				anchorY = 0.5,
				preserveAspect = true,
				smooth = spriteSpec.smooth,
				opacity = 0.96 * a,
				layer = 4
			}
		)
	else
		texts:put(
			"md",
			____exports.speakerSealOf(speaker),
			cx,
			cy,
			toColor(accent),
			0.5,
			0.5,
			"Center",
			0,
			0.92 * a,
			0.08
		)
	end
	local tagSize = 17
	local tx = cx + half - tagSize * 0.5 + 2
	local ty = cy - half + tagSize * 0.5 - 2
	uiInkDraw:drawRect(
		Rect(tx - tagSize * 0.5, ty - tagSize * 0.5, tagSize, tagSize),
		Color(
			12,
			16,
			24,
			math.floor(244 * a + 0.5)
		),
		0.9,
		toColor(
			accent,
			math.floor(215 * a + 0.5)
		)
	)
	texts:put(
		"xs",
		____exports.speakerSealOf(speaker),
		tx,
		ty,
		toColor(urgent and PALETTE.crimsonCore or accent),
		0.5,
		0.5,
		"Center",
		0,
		0.98 * a,
		0.06
	)
end
--- 绘制 A 级主线演出对白框（含左侧角色肖像窗、独立说话人名牌、21px 清晰正文与入场微弹）
function ____exports.drawCinematicDialoguePanel(uiDraw, uiInkDraw, uiGlow, art, texts, opts)
	local enterK = math.max(
		0,
		math.min(1, opts.elapsed / 0.16)
	)
	local ease = 1 - (1 - enterK) * (1 - enterK)
	local a = math.max(
		0,
		math.min(1, opts.alpha * (0.25 + 0.75 * ease))
	)
	if a <= 0.02 or opts.text == "" then
		return
	end
	local urgent = opts.urgent == true
	local accent = ____exports.speakerAccentOf(opts.speaker, urgent)
	local hasSub = opts.subText ~= nil and opts.subText ~= "" and (opts.subAlpha or 1) > 0.02
	local portraitSize = 52
	local rightPad = 28
	local lift = (1 - ease) * 8
	local layout = layoutCinematicDialogue({
		text = opts.text,
		who = opts.who,
		subText = opts.subText,
		hasSub = hasSub,
		cx = opts.cx,
		cy = opts.cy - lift,
		maxW = opts.maxW
	})
	local panelW = layout.panelW
	local panelH = layout.panelH
	local leftX = layout.leftX
	local cy = layout.centerY
	drawSilkVeil(
		uiDraw,
		art,
		opts.slotPrefix .. "_veil",
		opts.cx,
		cy,
		panelW + 32,
		panelH + 8,
		urgent and PALETTE.inkWarm or PALETTE.inkWash,
		0.92 * a,
		2
	)
	uiInkDraw:drawRect(
		Rect(leftX, layout.bottomY, panelW, panelH),
		Color(
			10,
			13,
			21,
			math.floor(168 * a + 0.5)
		),
		1,
		toColor(
			accent,
			math.floor((urgent and 185 or 135) * a + 0.5)
		)
	)
	drawHairline(
		uiInkDraw,
		art,
		opts.slotPrefix .. "_top",
		opts.cx,
		layout.hairlineY,
		panelW * 0.76,
		accent,
		(urgent and 0.85 or 0.68) * a,
		true,
		3
	)
	____exports.drawSpeakerPortrait(
		uiDraw,
		uiInkDraw,
		uiGlow,
		art,
		texts,
		opts.speaker,
		layout.portraitCx,
		layout.portraitCy,
		portraitSize,
		a,
		urgent,
		opts.slotPrefix
	)
	texts:put(
		"xs",
		layout.name,
		layout.textX,
		layout.nameY,
		toColor(urgent and PALETTE.crimsonCore or accent),
		0,
		0.5,
		"Left",
		2,
		0.96 * a,
		0.08
	)
	local divX0 = layout.textX + layout.nameWidth
	local divX1 = leftX + panelW - rightPad
	if divX1 > divX0 + 24 then
		uiInkDraw:drawSegment(
			Vec2(divX0, layout.nameY),
			Vec2(divX1, layout.nameY),
			0.7,
			toColor(
				accent,
				math.floor(92 * a + 0.5)
			)
		)
	end
	local li = 0
	do
		li = 0
		while li < #layout.lines do
			texts:put(
				layout.font.bucket,
				layout.lines[li + 1],
				layout.textX,
				layout.bodyY[li + 1],
				toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright),
				0,
				0.5,
				"Left",
				layout.font.spacing,
				0.99 * a,
				0.08
			)
			li = li + 1
		end
	end
	if hasSub then
		local sa = math.max(
			0,
			math.min(1, opts.subAlpha or 1)
		) * a
		texts:put(
			"xs",
			layout.subText,
			layout.textX,
			layout.subY,
			toColor(PALETTE.amberCore),
			0,
			0.5,
			"Left",
			0.9,
			0.94 * sa,
			0.08
		)
	end
	local pulse = 0.55 + 0.45 * math.sin((opts.pulsePhase or opts.elapsed) * 3.8)
	drawBlossomDot(
		uiInkDraw,
		art,
		opts.slotPrefix .. "_dot",
		layout.dotX,
		layout.dotY,
		8,
		accent,
		0.8 * pulse * a,
		4
	)
end
____exports.NarrativeRenderer = __TS__Class()
local NarrativeRenderer = ____exports.NarrativeRenderer
NarrativeRenderer.name = "NarrativeRenderer"
function NarrativeRenderer.prototype.____constructor(self)
	self.letterbox = 0
	self.bannerT = 0
	self.bannerMax = 2.8
	self.wipeT = 0
	self.lastRoomKey = ""
	self.time = 0
	self.activeLineT = 0
	self.activeLineElapsed = 0
	self.activeLineSeq = 0
	self.lastCuedSeq = 0
	self.queuedLines = {}
	self.triggeredBeats = {}
	self.lastS2BoardOpen = false
	self.lastC1LatchRaised = false
	self.lastCartDocked = false
	self.lastEscortCalming = false
	self.lastFlashSeen = ""
	self.gateHoldCleared = false
	self.lastGatepathCarry = false
	self.lastProloguePhase = ""
	self.isCarryOverLine = false
	self.notePeekT = 0
	self.lastRenderMode = "none"
	self.lastBubbleX = 0
	self.lastBubbleY = 0
	self.muteCaption = ""
	self.muteCaptionT = 0
	self.lastGuideText = ""
	self.guideChangeT = 0
	self.lastActorRole = ""
	self.roleSwitchT = 0
	self.recentShotT = 0
	self.lastStoryDialogCueKey = ""
	self.customWatermarkTitle = ""
	self.customWatermarkSub = ""
	self.towerDeskTalkFinished = false
end
function NarrativeRenderer.prototype.showZoneWatermark(self, titleZh, subZh)
	if subZh == nil then
		subZh = ""
	end
	if titleZh == "" or titleZh == self.customWatermarkTitle then
		return
	end
	self.customWatermarkTitle = titleZh
	self.customWatermarkSub = subZh
	self.bannerT = 2.4
	self.bannerMax = 2.4
end
function NarrativeRenderer.prototype.isCombatHot(self, p)
	if self.recentShotT > 0 then
		return true
	end
	local i = 0
	do
		i = 0
		while i < #p.enemies do
			local e = p.enemies[i + 1]
			if e.alive and (e.warnT > 0 or e.swingT ~= nil and e.swingT > 0) then
				return true
			end
			i = i + 1
		end
	end
	return false
end
function NarrativeRenderer.prototype.onEnterRoom(self, roomKey, preserveCarryOver)
	if preserveCarryOver == nil then
		preserveCarryOver = false
	end
	local canCarry = preserveCarryOver and self.activeLine ~= nil and self.activeLine.id ~= "D23" and self.activeLineT > 0.25 and self.activeLineElapsed > 0.12 and roomKey ~= "gate" and roomKey ~= "tower" and roomKey ~= "museum" and roomKey ~= "prologue"
	self.lastRoomKey = roomKey
	self.bannerT = self.bannerMax
	self.wipeT = 1
	if canCarry and self.activeLine ~= nil then
		self.activeLineT = math.min(self.activeLineT, 2.2)
		self.isCarryOverLine = true
	else
		self.activeLine = nil
		self.activeLineT = 0
		self.activeLineElapsed = 0
		self.isCarryOverLine = false
	end
	self.queuedLines = {}
	self.triggeredBeats = {}
	self.lastS2BoardOpen = false
	self.lastC1LatchRaised = false
	self.lastCartDocked = false
	self.lastEscortCalming = false
	self.lastFlashSeen = ""
	self.gateHoldCleared = false
	self.lastGatepathCarry = false
	self.lastProloguePhase = ""
	self.notePeekT = 0
	self.lastRenderMode = "none"
	self.muteCaption = ""
	self.muteCaptionT = 0
	self.lastGuideText = ""
	self.guideChangeT = 0
	self.lastActorRole = ""
	self.roleSwitchT = 0
	self.recentShotT = 0
	self.lastStoryDialogCueKey = ""
	self.storyDialogLine = nil
	self.customWatermarkTitle = ""
	self.customWatermarkSub = ""
	self.bannerMax = 2.4
	self.bannerT = 2.4
	self.towerDeskTalkFinished = false
end
function NarrativeRenderer.prototype.setActiveLine(self, line)
	self.activeLine = line
	self.activeLineT = line ~= nil and line.duration or 0
	self.activeLineElapsed = 0
	self.isCarryOverLine = false
	if line ~= nil then
		self.activeLineSeq = self.activeLineSeq + 1
	end
end
function NarrativeRenderer.prototype.getActiveDialogue(self)
	local line = self.storyDialogLine or self.activeLine
	return {
		id = line ~= nil and line.id or "",
		who = line ~= nil and line.who or "",
		text = line ~= nil and line.text or "",
		muteCaption = self.muteCaptionT > 0 and self.muteCaption or "",
		tier = line ~= nil and dialogueTierOf(line) or "",
		speaker = line ~= nil and speakerIdOf(line) or ""
	}
end
function NarrativeRenderer.prototype.getPresentationDebug(self)
	return {
		renderMode = self.lastRenderMode,
		bubbleX = self.lastBubbleX,
		bubbleY = self.lastBubbleY,
		notePeekT = self.notePeekT,
		isCarryOver = self.isCarryOverLine
	}
end
function NarrativeRenderer.prototype.triggerOnce(self, beatKey, lineIds, replaceCurrent)
	if replaceCurrent == nil then
		replaceCurrent = false
	end
	if self.triggeredBeats[beatKey] then
		return false
	end
	self.triggeredBeats[beatKey] = true
	if replaceCurrent or self.isCarryOverLine then
		self:setActiveLine(nil)
		self.queuedLines = {}
	end
	local i = 0
	do
		i = 0
		while i < #lineIds do
			local d = dialogueById(lineIds[i + 1])
			if d ~= nil then
				if self.activeLine == nil then
					self:setActiveLine(d)
				else
					local ____self_queuedLines_0 = self.queuedLines
					____self_queuedLines_0[#____self_queuedLines_0 + 1] = d
				end
			end
			i = i + 1
		end
	end
	return true
end
function NarrativeRenderer.prototype.showMuteCaption(self, key, duration)
	if duration == nil then
		duration = 1.9
	end
	local txt = MUTE_SFX_CAPTIONS[key]
	if txt ~= nil and txt ~= "" then
		self.muteCaption = txt
		self.muteCaptionT = duration
	end
end
function NarrativeRenderer.prototype.stepScriptedBeats(self, p, events, interactPressed, audio)
	if interactPressed == nil then
		interactPressed = false
	end
	local key = p.room.key
	local ox = p.ox
	local px = p.player.x
	if events ~= nil then
		if events.knockPulse then
			self:showMuteCaption("knockTwo", 1.8)
		end
		if events.cartJustDocked then
			self:showMuteCaption("cartDock", 2)
		end
		if events.bottleLanded then
			local isBasin = (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0
			self:showMuteCaption(isBasin and "basinRing" or "brickClink", 2)
		end
		local ei = 0
		do
			ei = 0
			while ei < #events.rawEvents do
				local ev = events.rawEvents[ei + 1]
				if ev.name == "storyBeat" and ev.data.beat == "tower_door" then
					self:showMuteCaption("knockReply", 2)
				end
				ei = ei + 1
			end
		end
	end
	if p.flash ~= "" and p.flash ~= self.lastFlashSeen then
		self.lastFlashSeen = p.flash
		if (string.find(p.flash, "枯枝", nil, true) or 0) - 1 >= 0 then
			self:showMuteCaption("twigSnap", 1.8)
		elseif (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 then
			self:showMuteCaption("basinRing", 1.8)
		elseif (string.find(p.flash, "砖", nil, true) or 0) - 1 >= 0 and key == "village" then
			self:showMuteCaption("brickClink", 1.8)
		end
	end
	local calmingNow = p.escort.state == "calming"
	if calmingNow and not self.lastEscortCalming then
		self:showMuteCaption("knockTwo", 2)
		self.triggeredBeats.calming_d04 = false
		self:triggerOnce("calming_d04", {"D04"}, true)
	end
	self.lastEscortCalming = calmingNow
	if key == "city_night" then
		if (string.find(p.phase, "prologue-", nil, true) or 0) - 1 == 0 then
			if p.phase == "prologue-wake" then
				if p.introTick < 120 then
					self:triggerOnce("p0_wake_father", {"D30"}, true)
				else
					self:triggerOnce("p0_wake_mother", {"D31"}, true)
				end
			elseif p.phase == "prologue-shadow" then
				if p.introTick < 90 then
					self:triggerOnce("p0_shadow_call", {"D32"}, true)
				else
					self:triggerOnce("p0_shadow_raider", {"D33"}, true)
				end
			elseif p.phase == "prologue-escape" then
				self:triggerOnce("p0_shadow_raider", {"D33"})
				self:triggerOnce("p0_escape_cry", {"D34"})
			elseif p.phase == "prologue-hide" then
				self.queuedLines = {}
				if self.activeLine ~= nil and self.activeLine.id ~= "D34" then
					self:setActiveLine(nil)
				elseif self.activeLine ~= nil and self.activeLineT > 0.65 then
					self.activeLineT = 0.65
				end
			elseif p.phase == "prologue-wait" then
				self:triggerOnce("p1_call", {"D35", "D36"}, true)
			elseif p.phase == "prologue-give" then
				self:triggerOnce("p2_give", {"D01"}, true)
			elseif p.phase == "prologue-follow" then
				if interactPressed and px <= ox + 175 and math.abs(p.player.y) < 20 then
					self:triggerOnce("opt_pinwheel", {"OPT_PINWHEEL"}, true)
				end
			end
			return
		end
		if p.phase == "city-explore" then
			if px >= 660 and px < 940 then
				self:showZoneWatermark("周家后院 · 院门", "第壹幕 · 出院入市")
				self:triggerOnce("cn_out_yard", {"CITY_OUT_01"})
				if interactPressed and px >= 700 and px <= 800 and math.abs(p.player.y) < 20 then
					self:triggerOnce("p3_well", {"D21", "D22"}, true)
				end
			elseif px >= 940 and px < 2740 then
				self:showZoneWatermark("城西集市 · 布行", "第壹幕 · 避战穿城")
				if px >= 1180 and px < 1460 then
					self:triggerOnce("cn_s1_standoff", {"D23", "D24"})
				end
				local boardOpen = false
				local bi = 0
				do
					bi = 0
					while bi < #p.boxes do
						if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then
							boardOpen = true
							break
						end
						bi = bi + 1
					end
				end
				if not boardOpen and px >= 1780 and px <= 1980 then
					self:triggerOnce("cn_s2_hint", {"D05"})
				end
				if boardOpen and not self.lastS2BoardOpen then
					self:showMuteCaption("boardDrop", 2)
					self:triggerOnce("cn_s2_drop", {"D42"}, true)
				end
				self.lastS2BoardOpen = boardOpen
				if px >= 2340 then
					self:triggerOnce("cn_s1_after", {"D40", "D41"})
				end
				if boardOpen and interactPressed and px >= 1910 and px <= 2040 and math.abs(p.player.y) < 20 then
					self:triggerOnce("opt_shadowdisc", {"OPT_SHADOWDISC"}, true)
				end
				if interactPressed and px >= 2360 and px <= 2520 and math.abs(p.player.y) < 20 then
					self:triggerOnce("opt_needlebox", {"OPT_NEEDLEBOX"}, true)
				end
			elseif px >= 2740 and px < 3880 then
				self:showZoneWatermark("石牌楼 · 候检院", "第壹幕 · 潜入粮棚")
				if px >= 2960 and px < 3420 then
					self:triggerOnce("cn_c1_enter", {"C1A", "C1B"})
				end
				local latchRaised = p.run.c1Latch == true
				if latchRaised and not self.lastC1LatchRaised then
					self:showMuteCaption("latchOpen", 2)
					self:triggerOnce("cn_c1_latch", {"C1C"}, true)
				end
				self.lastC1LatchRaised = latchRaised
			elseif px >= 3880 and px < 5340 then
				self:showZoneWatermark("军粮棚 · 暗道", "第壹幕 · 推车抬闩")
				if not p.cartDocked and px >= 4400 then
					self:triggerOnce("cn_c2_groove", {"D07", "D43"})
				end
				if p.cartDocked and not self.lastCartDocked then
					self:showMuteCaption("latchOpen", 2)
					self:triggerOnce("cn_c2_docked", {"D08"}, true)
				end
				self.lastCartDocked = p.cartDocked
			else
				self:showZoneWatermark("北城门 · 死守突围", "第壹幕终 · 双线分岔")
			end
			return
		end
		if (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0 then
			self:showZoneWatermark("北城门 · 死守突围", "第壹幕终 · 双线分岔")
			if p.phase == "gate-idle" then
				self.gateHoldCleared = false
				self:triggerOnce("g1_winch", {"D59", "D60"})
			elseif p.phase == "gate-hold" then
				if not self.gateHoldCleared then
					self.gateHoldCleared = true
					self:setActiveLine(nil)
					self.queuedLines = {}
				end
				if p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp then
					self:triggerOnce("g2_wound", {"GATE_WOUND", "GATE_WOUND_XM", "GATE_WOUND_ZS"}, true)
				end
			elseif p.phase == "gate-send" then
				local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp
				self:triggerOnce("g3_farewell", gateWounded and ({"D10", "GATE_SEND_CHILD_XM", "GATE_SEND_CHILD_ZS"}) or ({"D10", "D45"}), true)
			elseif p.phase == "gate-farewell" or p.phase == "gate-count" then
				if self.activeLine ~= nil then
					self:setActiveLine(nil)
					self.queuedLines = {}
				end
			elseif p.phase == "gate-wait" then
				self:triggerOnce("g4_reunion_call", {"D48", "D49"}, true)
			elseif p.phase == "gate-hand" then
				if self.activeLine ~= nil then
					self:setActiveLine(nil)
					self.queuedLines = {}
				end
			end
			return
		end
	end
	if key == "north_road" then
		if px < 1900 then
			self:showZoneWatermark("城外残坊 · 北山道", "第贰幕 · 背负突围")
			self:triggerOnce("nr_start", {"G06A", "G06B"})
			if p.carryOn and not self.lastGatepathCarry then
				self:triggerOnce("nr_carry", {"G06C", "D51"}, true)
			end
			self.lastGatepathCarry = p.carryOn
		elseif px < 3500 then
			self:showZoneWatermark("山腰避风棚 · 改制工台", "第贰幕 · 歇脚备械")
			if px >= 2460 and px <= 2780 then
				self:triggerOnce("nr_bench_hint", {"E3A", "E3B"})
			end
			if events ~= nil and events.benchCrafted then
				local lineId = p.run.story.craftedWeapon == "lantern_gun" and "E3C_LANTERN" or "E3C"
				self:triggerOnce("nr_bench_crafted", {lineId}, true)
			end
		else
			self:showZoneWatermark("危崖破晓 · 赴北塔", "第贰幕终 · 最后冲刺")
			if px >= 3800 and px <= 4300 then
				self:triggerOnce("nr_cliff", {"E4A", "E4B"})
			elseif px >= 4800 then
				self:triggerOnce("nr_dawn", {"E5A", "E5B"})
			end
		end
		return
	end
	if key == "prologue" then
		if p.phase == "prologue-wake" then
			if p.introTick < 120 then
				self:triggerOnce("p0_wake_father", {"D30"}, true)
			else
				self:triggerOnce("p0_wake_mother", {"D31"}, true)
			end
		elseif p.phase == "prologue-shadow" then
			if p.introTick < 90 then
				self:triggerOnce("p0_shadow_call", {"D32"}, true)
			else
				self:triggerOnce("p0_shadow_raider", {"D33"}, true)
			end
		elseif p.phase == "prologue-escape" then
			self:triggerOnce("p0_shadow_raider", {"D33"})
			self:triggerOnce("p0_escape_cry", {"D34"})
		elseif p.phase == "prologue-hide" then
			self.queuedLines = {}
			if self.activeLine ~= nil and self.activeLine.id ~= "D34" then
				self:setActiveLine(nil)
			elseif self.activeLine ~= nil and self.activeLineT > 0.65 then
				self.activeLineT = 0.65
			end
		elseif p.phase == "prologue-wait" then
			self:triggerOnce("p1_call", {"D35", "D36"}, true)
		elseif p.phase == "prologue-give" then
			self:triggerOnce("p2_give", {"D01", "D02", "D03"}, true)
		elseif p.phase == "prologue-follow" then
			if interactPressed and px >= ox + 420 and px <= ox + 560 and math.abs(p.player.y) < 20 then
				self:triggerOnce("p3_well", {"D21", "D22"}, true)
			end
			if interactPressed and px <= ox + 175 and math.abs(p.player.y) < 20 then
				if self:triggerOnce("opt_pinwheel", {"OPT_PINWHEEL"}, true) then
					if audio ~= nil then
						audio:playDiscoveryCue(
							"opt_pinwheel",
							"assets/audio/discover/opt_pinwheel.ogg",
							0.82,
							audio:panForWorldX(px)
						)
					end
				end
			end
		end
		return
	end
	if key == "s1-crossroad" then
		if px < ox + 260 then
			self:triggerOnce("s1_standoff", {"D23", "D24"})
		elseif px >= ox + 380 and self.activeLine ~= nil and self.activeLine.id == "D23" then
			self:setActiveLine(nil)
			self.queuedLines = {}
		end
		if px >= ox + 920 then
			self:triggerOnce("s1_after_fight", {"D40", "D41"})
		end
		return
	end
	if key == "s2-drygoods" then
		local boardOpen = false
		local bi = 0
		do
			bi = 0
			while bi < #p.boxes do
				if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then
					boardOpen = true
					break
				end
				bi = bi + 1
			end
		end
		if not boardOpen and px >= ox + 290 and px <= ox + 520 then
			self:triggerOnce("s2_hint_board", {"D05"})
		end
		if boardOpen and not self.lastS2BoardOpen then
			self:showMuteCaption("boardDrop", 2)
			self:triggerOnce("s2_board_drop", {"D42"}, true)
		end
		if boardOpen and interactPressed and px >= ox + 470 and px <= ox + 640 and math.abs(p.player.y) < 20 then
			if self:triggerOnce("opt_shadowdisc", {"OPT_SHADOWDISC"}, true) then
				if audio ~= nil then
					audio:playDiscoveryCue(
						"opt_shadowdisc",
						"assets/audio/discover/opt_shadowdisc.ogg",
						0.82,
						audio:panForWorldX(px)
					)
				end
			end
		end
		if interactPressed and px >= ox + 1280 and px <= ox + 1440 and math.abs(p.player.y) < 20 then
			if self:triggerOnce("opt_needlebox", {"OPT_NEEDLEBOX"}, true) then
				if audio ~= nil then
					audio:playDiscoveryCue(
						"opt_needlebox",
						"assets/audio/discover/opt_needlebox.ogg",
						0.84,
						audio:panForWorldX(px)
					)
				end
			end
		end
		self.lastS2BoardOpen = boardOpen
		return
	end
	if key == "s3-archway" then
		if px >= ox + 660 and p.partner.alive and math.abs(p.partner.x - px) <= 150 then
			self:triggerOnce("s3_rejoin", {"D06"})
		end
		return
	end
	if key == "c1-yard" then
		if px >= ox + 220 and px <= ox + 640 then
			self:triggerOnce("c1_enter", {"C1A", "C1B"})
		end
		local latchRaised = p.run.c1Latch == true
		if latchRaised and not self.lastC1LatchRaised then
			self:showMuteCaption("latchOpen", 2)
			self:triggerOnce("c1_latch", {"C1C"}, true)
		end
		self.lastC1LatchRaised = latchRaised
		return
	end
	if key == "c2-granary" then
		if not p.cartDocked and px >= ox + 260 then
			self:triggerOnce("c2_groove", {"D07", "D43"})
		end
		if p.cartDocked and not self.lastCartDocked then
			self:showMuteCaption("latchOpen", 2)
			self:triggerOnce("c2_docked", {"D08"}, true)
		end
		self.lastCartDocked = p.cartDocked
		return
	end
	if key == "gate" then
		if p.phase == "gate-idle" then
			self.gateHoldCleared = false
			self:triggerOnce("g1_winch", {"D59", "D60"})
		elseif p.phase == "gate-hold" then
			if not self.gateHoldCleared then
				self.gateHoldCleared = true
				self:setActiveLine(nil)
				self.queuedLines = {}
			end
			if p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp then
				self:triggerOnce("g2_wound", {"GATE_WOUND", "GATE_WOUND_XM", "GATE_WOUND_ZS"}, true)
			end
		elseif p.phase == "gate-send" then
			local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp
			self:triggerOnce("g3_farewell", gateWounded and ({"D10", "GATE_SEND_CHILD_XM", "GATE_SEND_CHILD_ZS"}) or ({"D10", "D45"}), true)
		elseif p.phase == "gate-farewell" or p.phase == "gate-count" then
			if self.activeLine ~= nil then
				self:setActiveLine(nil)
				self.queuedLines = {}
			end
		elseif p.phase == "gate-wait" then
			self:triggerOnce("g4_reunion_call", {"D48", "D49"}, true)
		elseif p.phase == "gate-hand" then
			if self.activeLine ~= nil then
				self:setActiveLine(nil)
				self.queuedLines = {}
			end
		end
		return
	end
	if key == "gatepath" then
		self:triggerOnce("g06_north", {"G06A", "G06B"})
		local carryingNow = p.phase == "gatepath-carry" or p.carryOn
		if carryingNow and not self.lastGatepathCarry then
			self:triggerOnce("g06_carry", {"G06C", "D51", "D52"}, true)
		end
		self.lastGatepathCarry = carryingNow
		return
	end
	if key == "escort1" then
		if px >= ox + 170 and px <= ox + 460 then
			self:triggerOnce("e1_start", {"E1A", "E1B"})
		end
		return
	end
	if key == "escort2" then
		if px >= ox + 220 and px <= ox + 520 then
			self:triggerOnce("e2_granary", {"E2A", "E2B"})
		end
		return
	end
	if key == "escort3" then
		if px >= ox + 440 and px <= ox + 710 then
			self:triggerOnce("e3_bench_rest", {"E3A", "E3B"})
		end
		if events ~= nil and events.benchCrafted then
			local lineId = p.run.story.craftedWeapon == "lantern_gun" and "E3C_LANTERN" or "E3C"
			self:triggerOnce("e3_bench_crafted", {lineId}, true)
		end
		return
	end
	if key == "escort4" then
		if px >= ox + 190 and px <= ox + 460 then
			self:triggerOnce("e4_cliff", {"E4A", "E4B"})
		end
		return
	end
	if key == "escort5" then
		if px >= ox + 180 and px <= ox + 420 then
			self:triggerOnce("e5_dawn", {"E5A", "E5B"})
		end
		return
	end
	if key == "outside" then
		if not p.cartDocked and px >= ox + 170 and px <= ox + 280 then
			self:triggerOnce("o1_gate_silent", {"O1_GATE_SILENT"})
		end
		local redClothBeat = events ~= nil and __TS__ArraySome(
			events.storyBeats,
			function(____, b) return b.beat == "red_cart_memory" end
		)
		if redClothBeat then
			self:triggerOnce("o2_red_cloth", {"O2_RED_CLOTH"}, true)
		end
		if px >= ox + 760 and px <= ox + 1020 then
			self:triggerOnce("o3_salt_wind", {"O3_WIND"})
		end
		if interactPressed and px >= ox + 830 and px <= ox + 950 and math.abs(p.player.y) < 20 then
			if self:triggerOnce("opt_shell", {"OPT_SHELL"}, true) then
				if audio ~= nil then
					audio:playDiscoveryCue(
						"opt_shell",
						"assets/audio/discover/opt_shell_chime.ogg",
						0.86,
						audio:panForWorldX(px)
					)
				end
			end
		end
		return
	end
	if key == "village" then
		if not p.passed and px >= ox + 170 and px <= ox + 420 then
			self:triggerOnce("v1_scav_motives", {"V1_SCAV"})
		end
		if not p.passed and p.player.crouch and px >= ox + 296 and px <= ox + 420 then
			if not self.triggeredBeats.v2_undertable_fear then
				self:showMuteCaption("knockTwo", 1.8)
			end
			self:triggerOnce("v2_undertable_fear", {"V2_UNDERTABLE"})
		end
		if p.passed and px >= ox + 550 and px <= ox + 690 then
			self:triggerOnce("v3_grate_ask", {"D27", "D28", "D29", "V3_DENIAL"}, true)
		end
		return
	end
	if key == "forest" then
		if px >= ox + 680 and px <= ox + 1080 then
			self:triggerOnce("f2_forest_lonely", {"F2_LONELY"})
		end
		local waterBeat = events ~= nil and __TS__ArraySome(
			events.storyBeats,
			function(____, b) return b.beat == "water_lantern" end
		)
		if waterBeat or px >= ox + 1190 then
			self:triggerOnce("f4_creek_lamp", {"F4_CREEK"})
		end
		if interactPressed and px >= ox + 300 and px <= ox + 400 and p.player.crouch then
			if self:triggerOnce("opt_hollow", {"OPT_HOLLOW"}, true) then
				if audio ~= nil then
					audio:playDiscoveryCue(
						"opt_hollow",
						"assets/audio/discover/opt_hollow_leaves.ogg",
						0.82,
						audio:panForWorldX(px)
					)
				end
			end
		end
		return
	end
	if key == "tower" then
		if p.phase == "tower-wait" and interactPressed and px >= ox + 300 and px <= ox + 385 then
			if self:triggerOnce("opt_lantern", {"OPT_LANTERN"}, true) then
				if audio ~= nil then
					audio:playDiscoveryCue(
						"opt_lantern",
						"assets/audio/discover/opt_lantern_steady.ogg",
						0.84,
						audio:panForWorldX(px)
					)
				end
			end
		elseif p.phase == "tower-enter" then
			self:triggerOnce("t2_knock", {"D14", "D15"}, true)
		elseif p.phase == "tower-desk" then
			if p.storyRoute == "soldier" then
				self:triggerOnce("t3_soldier_talk", {
					"D53",
					"D54",
					"D16",
					"D17",
					"D63",
					"D64"
				})
			else
				self:triggerOnce("t3_child_talk", {"D16", "D17", "D63", "D64"})
			end
		elseif p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 then
			self:triggerOnce("t3_reunion_end", {"D55", "D56", "D65"}, true)
		end
	end
end
function NarrativeRenderer.prototype.speakerWorldX(self, p, line)
	local sp = speakerIdOf(line)
	if sp == "zhoushu" then
		if not p.childMode then
			return p.player.x
		end
		return p.partner.alive and p.partner.x or nil
	end
	if sp == "xiaoman" then
		if p.childMode then
			return p.player.x
		end
		if p.carryOn then
			return p.player.x
		end
		return p.partner.alive and p.partner.x or p.player.x
	end
	if sp == "raider" then
		local bestX
		local bestDist = 1000000000
		local i = 0
		do
			i = 0
			while i < #p.enemies do
				local e = p.enemies[i + 1]
				if e.alive then
					local d = math.abs(e.x - p.player.x)
					if d < bestDist then
						bestDist = d
						bestX = e.x
					end
				end
				i = i + 1
			end
		end
		return bestX
	end
	if sp == "scavenger" then
		return p.scavX > 0 and p.scavX or p.ox + 520
	end
	if sp == "guard" then
		return p.ox + 600
	end
	return nil
end
function NarrativeRenderer.prototype.update(self, dt, p, events, interactPressed, audio)
	if interactPressed == nil then
		interactPressed = false
	end
	self.time = self.time + dt
	if self.lastRoomKey ~= p.room.key then
		self:onEnterRoom(p.room.key)
	end
	if self.muteCaptionT > 0 then
		self.muteCaptionT = math.max(0, self.muteCaptionT - dt)
	end
	if events ~= nil and (events.shotFired or events.playerHit) then
		self.recentShotT = 1.6
	elseif self.recentShotT > 0 then
		self.recentShotT = math.max(0, self.recentShotT - dt)
	end
	if p:isStoryDialogActive() then
		local curId = p:getCurrentStoryDialogId()
		local d = dialogueById(curId)
		self.storyDialogLine = d
		local cueTag = (((p.storyDialogKey .. "#") .. tostring(p.storyDialogIdx)) .. ":") .. curId
		if audio ~= nil and cueTag ~= self.lastStoryDialogCueKey then
			self.lastStoryDialogCueKey = cueTag
			if d ~= nil and d.voiced ~= true then
				audio:playDialogueCue(
					speakerIdOf(d),
					self:speakerWorldX(p, d),
					d.urgent == true
				)
			end
		end
		local target = 0.65
		self.letterbox = self.letterbox + (target - self.letterbox) * math.min(1, dt * 5)
		if self.bannerT > 0 then
			self.bannerT = math.max(0, self.bannerT - dt)
		end
		if self.wipeT > 0 then
			self.wipeT = math.max(0, self.wipeT - dt * 2.4)
		end
		return
	end
	self.lastStoryDialogCueKey = ""
	self.storyDialogLine = nil
	local hadActiveLine = self.activeLine ~= nil
	if self.activeLine ~= nil then
		local holdBark = dialogueTierOf(self.activeLine) == "bark" and self.activeLine.urgent ~= true and self:isCombatHot(p)
		if not holdBark then
			self.activeLineElapsed = self.activeLineElapsed + dt
			self.activeLineT = self.activeLineT - dt
			if self.activeLineT <= 0 then
				local next = table.remove(self.queuedLines, 1)
				self:setActiveLine(next)
			end
		end
	end
	self:stepScriptedBeats(p, events, interactPressed, audio)
	if p.room.key == "tower" and p.phase == "tower-desk" and not p.towerHanded then
		local deskTalkStarted = self.triggeredBeats.t3_child_talk == true or self.triggeredBeats.t3_soldier_talk == true
		if deskTalkStarted and hadActiveLine and self.activeLine == nil and #self.queuedLines == 0 and not self.towerDeskTalkFinished then
			self.towerDeskTalkFinished = true
			self.guideChangeT = 0.45
		end
	else
		self.towerDeskTalkFinished = false
	end
	if audio ~= nil and self.activeLine ~= nil and self.activeLineSeq ~= self.lastCuedSeq then
		self.lastCuedSeq = self.activeLineSeq
		if self.activeLine.voiced ~= true then
			audio:playDialogueCue(
				speakerIdOf(self.activeLine),
				self:speakerWorldX(p, self.activeLine),
				self.activeLine.urgent == true
			)
		end
	end
	local wantCinema = (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-give" or (p.room.key == "gate" or p.room.key == "city_night") and (p.phase == "gate-farewell" or p.phase == "gate-count" or p.phase == "gate-wait" or p.phase == "gate-hand") or p.reloadOpen or p.room.key == "tower" and (p.phase == "tower-knock" or p.phase == "tower-given" or p.phase == "tower-end") or p.room.key == "museum"
	local target = wantCinema and 1 or 0
	self.letterbox = self.letterbox + (target - self.letterbox) * math.min(1, dt * 4.5)
	if p.room.key == "tower" and p.phase ~= "tower-wait" then
		self.bannerT = 0
	end
	if p.room.key == "prologue" or p.room.key == "city_night" then
		if self.lastProloguePhase == "prologue-give" and p.phase == "prologue-follow" then
			self.notePeekT = 2.8
		end
		self.lastProloguePhase = p.phase
	end
	if self.notePeekT > 0 then
		self.notePeekT = math.max(0, self.notePeekT - dt)
	end
	if self.bannerT > 0 then
		self.bannerT = math.max(0, self.bannerT - dt)
	end
	if self.wipeT > 0 then
		self.wipeT = math.max(0, self.wipeT - dt * 2.4)
	end
	if self.guideChangeT > 0 then
		self.guideChangeT = math.max(0, self.guideChangeT - dt)
	end
	if self.roleSwitchT > 0 then
		self.roleSwitchT = math.max(0, self.roleSwitchT - dt)
	end
end
function NarrativeRenderer.prototype.draw(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, cam, uiScale, worldPromptActive, in3D, hasRouteTrackTop, precomputedGuide)
	if assistHintsEnabled == nil then
		assistHintsEnabled = true
	end
	if inputMode == nil then
		inputMode = "kbm"
	end
	if gamepadLayout == nil then
		gamepadLayout = "xbox"
	end
	if safe == nil then
		safe = ZERO_SAFE_INSETS
	end
	if uiScale == nil then
		uiScale = 1
	end
	if worldPromptActive == nil then
		worldPromptActive = false
	end
	if in3D == nil then
		in3D = false
	end
	if hasRouteTrackTop == nil then
		hasRouteTrackTop = false
	end
	if self.letterbox > 0.01 then
		local barH = math.floor(70 * self.letterbox + 0.5)
		uiDraw:drawRect(
			Rect(0, h - barH, w, barH),
			Color(8, 10, 16, 242)
		)
		uiDraw:drawRect(
			Rect(0, 0, w, barH),
			Color(8, 10, 16, 242)
		)
		uiInkDraw:drawSegment(
			Vec2(0, h - barH),
			Vec2(w, h - barH),
			0.7,
			toColor(PALETTE.silkDim, 70 * self.letterbox)
		)
		uiInkDraw:drawSegment(
			Vec2(0, barH),
			Vec2(w, barH),
			0.7,
			toColor(PALETTE.silkDim, 70 * self.letterbox)
		)
	end
	if not in3D and (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-count" then
		self:drawGateCountOverlay(
			uiDraw,
			uiInkDraw,
			art,
			texts,
			p,
			w,
			h
		)
	end
	local showRegistry = not in3D and p.room.key == "tower" and (p.phase == "tower-end" or p.phase == "tower-given" and p.phaseTick >= 120)
	if showRegistry then
		self:drawTowerRegistryCard(
			uiDraw,
			uiInkDraw,
			uiGlow,
			art,
			texts,
			p,
			w,
			h,
			assistHintsEnabled,
			inputMode,
			gamepadLayout
		)
	end
	if not p.paused and not showRegistry then
		if p:isStoryDialogActive() then
			self:drawInteractiveStoryDialog(
				uiDraw,
				uiInkDraw,
				uiGlow,
				art,
				texts,
				p,
				w,
				h,
				inputMode,
				gamepadLayout,
				safe
			)
		else
			if cam ~= nil and self.letterbox < 0.35 then
				self:drawDiscoveryMarkers(
					uiDraw,
					uiInkDraw,
					uiGlow,
					art,
					texts,
					p,
					cam,
					uiScale,
					assistHintsEnabled,
					inputMode,
					gamepadLayout,
					w,
					h,
					safe
				)
			end
			self:drawGuidanceStrip(
				uiDraw,
				uiInkDraw,
				uiGlow,
				art,
				texts,
				p,
				w,
				h,
				assistHintsEnabled,
				inputMode,
				gamepadLayout,
				safe,
				hasRouteTrackTop,
				precomputedGuide
			)
			self:drawDialogueStrip(
				uiDraw,
				uiInkDraw,
				uiGlow,
				art,
				texts,
				p,
				w,
				h,
				inputMode,
				safe,
				cam,
				uiScale,
				worldPromptActive
			)
			if self.notePeekT > 0 and (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-follow" then
				self:drawNeedleNotePeek(
					uiDraw,
					uiInkDraw,
					art,
					texts,
					w,
					h,
					safe
				)
			end
		end
	end
	if self.bannerT > 0 and not p.paused and not p:isStoryDialogActive() then
		self:drawAreaBanner(
			uiDraw,
			uiInkDraw,
			art,
			texts,
			p.room.key,
			w,
			h,
			safe
		)
	end
	if self.wipeT > 0.01 then
		local k = math.min(1, self.wipeT * (in3D and 0.95 or 1.15))
		local a = math.floor((in3D and 196 or 255) * k * k + 0.5)
		uiDraw:drawRect(
			Rect(0, 0, w, h),
			Color(9, 11, 17, a)
		)
		if not in3D then
			art:tryPlace(
				"ink_petal_mist",
				"wipe_mist",
				w * 0.5,
				h * 0.5,
				w * 0.65,
				h * 0.65,
				{
					color = toColor(PALETTE.inkMist),
					opacity = 0.2 * self.wipeT,
					layer = 5
				}
			)
		end
	end
end
function NarrativeRenderer.prototype.drawCutsceneDialogue(self, uiDraw, uiInkDraw, art, texts, p, w, h, safe, uiGlow)
	if safe == nil then
		safe = ZERO_SAFE_INSETS
	end
	if p.paused then
		return
	end
	local key = p.room.key
	local allowDialogue = (key == "prologue" or key == "city_night") and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide" and self.activeLine ~= nil and self.activeLine.id == "D34" or p.phase == "prologue-give") or (key == "gate" or key == "city_night") and p.phase == "gate-wait" or key == "tower" and p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200
	local cx = w * 0.5
	local cy = ((key == "gate" or key == "city_night") and p.phase == "gate-wait" and 78 or 54) + safe.bottom * 0.5
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then
		local capAlpha = math.min(1, self.muteCaptionT * 2.5)
		local capY = cy + 52
		drawSilkVeil(
			uiDraw,
			art,
			"cut_mute_veil",
			cx,
			capY,
			172,
			26,
			PALETTE.inkWarm,
			0.76 * capAlpha,
			0
		)
		texts:put(
			"xs",
			self.muteCaption,
			cx,
			capY,
			toColor(PALETTE.amberCore),
			0.5,
			0.5,
			"Center",
			1.4,
			0.94 * capAlpha,
			0.08
		)
	end
	if not allowDialogue or self.activeLine == nil then
		return
	end
	self.lastRenderMode = "cinematic"
	local sp = speakerIdOf(self.activeLine)
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1
	____exports.drawCinematicDialoguePanel(
		uiDraw,
		uiInkDraw,
		uiGlow,
		art,
		texts,
		{
			speaker = sp,
			who = self.activeLine.who,
			text = self.activeLine.text,
			urgent = self.activeLine.urgent == true,
			alpha = fadeOut,
			elapsed = self.activeLineElapsed,
			cx = cx,
			cy = cy,
			maxW = w - 56 - safe.left - safe.right,
			slotPrefix = "cut_dlg",
			pulsePhase = self.time
		}
	)
end
function NarrativeRenderer.prototype.isCombatNoiseFlash(self, fl)
	return fl == "命中" or fl == "打空" or fl == "翻滚" or fl == "翻滚结束" or (string.find(fl, "敌兵出现", nil, true) or 0) - 1 == 0 or (string.find(fl, "盾面挡下", nil, true) or 0) - 1 == 0
end
function NarrativeRenderer.prototype.isKeyHintSegment(self, seg)
	return (string.find(seg, "按 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "点 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Shift", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Ctrl", nil, true) or 0) - 1 >= 0 or (string.find(seg, "A/D", nil, true) or 0) - 1 >= 0 or (string.find(seg, "限时", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 再玩", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拉开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 敲", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 递", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 送", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 交", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拿", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 选", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 1", nil, true) or 0) - 1 >= 0
end
function NarrativeRenderer.prototype.stripKeyHintClause(self, fl)
	if not self:isKeyHintSegment(fl) then
		return fl
	end
	local parts = __TS__StringSplit(fl, " · ")
	if #parts <= 1 then
		return ""
	end
	local kept = {}
	local i = 0
	do
		i = 0
		while i < #parts do
			local seg = __TS__StringTrim(parts[i + 1])
			if seg ~= "" and not self:isKeyHintSegment(seg) then
				kept[#kept + 1] = seg
			end
			i = i + 1
		end
	end
	return table.concat(kept, " · ")
end
function NarrativeRenderer.prototype.splitInlineKeySegments(self, text)
	local out = {}
	local cursor = 0
	while cursor < #text do
		local lb = (string.find(
			text,
			"[",
			math.max(cursor + 1, 1),
			true
		) or 0) - 1
		if lb < 0 then
			out[#out + 1] = {
				isKey = false,
				value = __TS__StringSlice(text, cursor)
			}
			break
		end
		local rb = (string.find(
			text,
			"]",
			math.max(lb + 1 + 1, 1),
			true
		) or 0) - 1
		if rb < 0 or rb - lb - 1 <= 0 or rb - lb - 1 > 16 then
			out[#out + 1] = {
				isKey = false,
				value = __TS__StringSlice(text, cursor)
			}
			break
		end
		if lb > cursor then
			out[#out + 1] = {
				isKey = false,
				value = __TS__StringSlice(text, cursor, lb)
			}
		end
		out[#out + 1] = {
			isKey = true,
			value = __TS__StringSlice(text, lb + 1, rb)
		}
		cursor = rb + 1
	end
	return out
end
function NarrativeRenderer.prototype.measureInlineSegments(self, segs, fontSize)
	local total = 0
	local i = 0
	do
		i = 0
		while i < #segs do
			local seg = segs[i + 1]
			if seg.isKey then
				total = total + (math.max(
					24,
					visualTextWidth(seg.value, 14) + 14
				) + 6)
			else
				total = total + visualTextWidth(seg.value, fontSize)
			end
			i = i + 1
		end
	end
	return total
end
function NarrativeRenderer.prototype.drawInlineSegments(self, uiInkDraw, texts, segs, startX, cy, bucket, fontSize, accent, textCol, alpha, urgent)
	local x = startX
	local i = 0
	do
		i = 0
		while i < #segs do
			local seg = segs[i + 1]
			if seg.isKey then
				local kw = math.max(
					24,
					visualTextWidth(seg.value, 14) + 14
				)
				drawSilkKeycap(
					uiInkDraw,
					texts,
					x + 3,
					cy - 10,
					kw,
					20,
					seg.value,
					accent,
					alpha,
					urgent
				)
				x = x + (kw + 6)
			elseif seg.value ~= "" then
				texts:put(
					bucket,
					seg.value,
					x,
					cy,
					toColor(textCol),
					0,
					0.5,
					"Left",
					0.4,
					0.98 * alpha,
					0.12
				)
				x = x + visualTextWidth(seg.value, fontSize)
			end
			i = i + 1
		end
	end
end
function NarrativeRenderer.prototype.drawPrologueEscapeGuide(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe, guide)
	self:drawGuidanceStrip(
		uiDraw,
		uiInkDraw,
		uiGlow,
		art,
		texts,
		p,
		w,
		h,
		true,
		inputMode,
		gamepadLayout,
		safe,
		false,
		guide,
		true
	)
end
function NarrativeRenderer.prototype.drawGuidanceStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, hasRouteTrackTop, precomputedGuide, ignoreLetterbox)
	if hasRouteTrackTop == nil then
		hasRouteTrackTop = false
	end
	if ignoreLetterbox == nil then
		ignoreLetterbox = false
	end
	if not ignoreLetterbox and self.letterbox > 0.45 then
		return
	end
	if p.craftBench.active or p.reloadOpen and p.room.key ~= "tutorial" then
		return
	end
	local rawGuide = self:resolveGuideWithFlash(p, assistHintsEnabled, precomputedGuide)
	local guide = p.room.key == "tower" and p.phase == "tower-desk" and self.towerDeskTalkFinished and __TS__ObjectAssign({}, rawGuide, {urgent = true}) or rawGuide
	if guide.headline == "" then
		return
	end
	local text = assistHintsEnabled and getActiveTarget():adaptHintSentence(guide.headline, inputMode, gamepadLayout) or guide.headline
	local hasGateTopHud = (p.room.key == "gate" or p.room.key == "city_night") and (p.phase == "gate-idle" or p.phase == "gate-hold" or p.phase == "gate-wait" or p.phase == "gate-hand")
	local hasTalentTopHud = #p:getStoryTalentOffers() > 0 and not p.craftBench.active and not p.reloadOpen
	if hasTalentTopHud and not guide.urgent then
		return
	end
	local cx = w * 0.5
	local topOffset = hasGateTopHud and 114 or (hasRouteTrackTop and 74 or 46)
	local alpha = self.bannerT > 1.8 and not guide.urgent and 0.58 or 0.96
	if not assistHintsEnabled then
		local cy = h - topOffset - safe.top
		local hasCue = guide.cue ~= ""
		local textW = visualTextWidth(text, 15)
		local contentW = textW + (hasCue and 36 or 0)
		local stripW = math.min(
			w - 360 - safe.left - safe.right,
			math.max(240, contentW + 76)
		)
		drawSilkVeil(
			uiDraw,
			art,
			"guide_top_veil",
			cx,
			cy,
			stripW,
			30,
			guide.urgent and PALETTE.inkWarm or PALETTE.inkWash,
			0.68 * alpha,
			-1
		)
		drawHairline(
			uiInkDraw,
			art,
			"guide_top_line",
			cx,
			cy + 13,
			stripW * 0.56,
			guide.urgent and PALETTE.rouge or PALETTE.silkDim,
			(guide.urgent and 0.64 or 0.34) * alpha,
			false,
			2
		)
		if hasCue then
			local startX = cx - contentW * 0.5
			local cueCol = guide.urgent and PALETTE.rouge or (p.childMode and PALETTE.amber or PALETTE.cyan)
			drawBlossomDot(
				uiInkDraw,
				art,
				"guide_cue_dot",
				startX + 4,
				cy,
				8,
				cueCol,
				0.88 * alpha,
				4
			)
			texts:put(
				"xs",
				guide.cue,
				startX + 18,
				cy,
				toColor(guide.urgent and PALETTE.crimsonCore or cueCol),
				0.5,
				0.5,
				"Center",
				0,
				0.94 * alpha,
				0.08
			)
			uiInkDraw:drawSegment(
				Vec2(startX + 29, cy - 6),
				Vec2(startX + 29, cy + 6),
				0.65,
				toColor(PALETTE.silkDim, 95 * alpha)
			)
			texts:put(
				"xs",
				text,
				startX + 36,
				cy,
				toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid),
				0,
				0.5,
				"Left",
				0.6,
				0.94 * alpha,
				0.08
			)
		else
			texts:put(
				"xs",
				text,
				cx,
				cy,
				toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid),
				0.5,
				0.5,
				"Center",
				0.6,
				0.92 * alpha,
				0.08
			)
		end
		return
	end
	if text ~= self.lastGuideText then
		if self.lastGuideText ~= "" then
			self.guideChangeT = 0.45
		end
		self.lastGuideText = text
	end
	if self.lastActorRole ~= "" and self.lastActorRole ~= guide.actorRole then
		self.roleSwitchT = 1.4
	end
	self.lastActorRole = guide.actorRole
	local changePop = self.guideChangeT > 0 and math.sin(self.guideChangeT / 0.45 * math.pi) or 0
	local cy = h - topOffset - safe.top - changePop * 3.5
	local isChild = guide.actorRole == "xiaoman"
	local roleLabel = isChild and "满 · 小满" or "戍 · 周戍"
	local roleAccent = isChild and PALETTE.amber or PALETTE.cyan
	local cardAccent = guide.urgent and PALETTE.rouge or roleAccent
	local roleW = 84
	local cueW = guide.cue ~= "" and 30 or 0
	local hasSteps = guide.stepProgress ~= nil and guide.stepProgress.total > 1
	local stepCount = hasSteps and math.min(6, guide.stepProgress.total) or 0
	local stepW = hasSteps and stepCount * 12 + 38 or 0
	local maxCardW = math.max(360, w - 410 - safe.left - safe.right)
	local segs = self:splitInlineKeySegments(text)
	local bucket = "sm"
	local fontSize = 18
	local textW = self:measureInlineSegments(segs, fontSize)
	local chromeW = 16 + roleW + 10 + cueW + (hasSteps and stepW + 14 or 0) + 18
	if chromeW + textW > maxCardW then
		bucket = "xs"
		fontSize = 15
		textW = self:measureInlineSegments(segs, fontSize)
	end
	local cardW = math.min(
		maxCardW,
		math.max(310, chromeW + textW)
	)
	local cardH = 40
	local leftX = cx - cardW * 0.5
	local botY = cy - cardH * 0.5
	local fillCol = guide.urgent and Color(
		36,
		16,
		20,
		math.floor(234 * alpha + 0.5)
	) or Color(
		12,
		16,
		24,
		math.floor(226 * alpha + 0.5)
	)
	local borderCol = toColor(cardAccent, (guide.urgent and 215 or 155) * alpha)
	uiDraw:drawRect(
		Rect(leftX, botY, cardW, cardH),
		fillCol,
		1,
		borderCol
	)
	uiInkDraw:drawSegment(
		Vec2(leftX + 6, botY + cardH - 1),
		Vec2(leftX + cardW - 6, botY + cardH - 1),
		0.9,
		toColor(PALETTE.moonPale, 70 * alpha)
	)
	uiDraw:drawRect(
		Rect(leftX, botY, 3.5, cardH),
		toColor(cardAccent, 242 * alpha)
	)
	if changePop > 0.02 then
		fillRadialGlow(
			uiGlow,
			leftX + 24,
			cy,
			56,
			24,
			toColor(cardAccent, 115 * changePop * alpha),
			Color(cardAccent.r, cardAccent.g, cardAccent.b, 0),
			12
		)
	end
	local cursorX = leftX + 12
	local switchPulse = self.roleSwitchT > 0 and 0.5 + 0.5 * math.sin(self.time * 10.5) or 0
	local roleBoxH = 24
	local roleBoxY = cy - roleBoxH * 0.5
	local roleBg = self.roleSwitchT > 0 and toColor(roleAccent, (92 + 68 * switchPulse) * alpha) or Color(
		20,
		26,
		36,
		math.floor(218 * alpha + 0.5)
	)
	uiDraw:drawRect(
		Rect(cursorX, roleBoxY, roleW, roleBoxH),
		roleBg,
		self.roleSwitchT > 0 and 1.5 or 0.9,
		toColor(roleAccent, (self.roleSwitchT > 0 and 250 or 195) * alpha)
	)
	if self.roleSwitchT > 0 then
		fillRadialGlow(
			uiGlow,
			cursorX + roleW * 0.5,
			cy,
			52,
			22,
			toColor(roleAccent, 95 * switchPulse * alpha),
			Color(roleAccent.r, roleAccent.g, roleAccent.b, 0),
			12
		)
	end
	texts:put(
		"xs",
		roleLabel,
		cursorX + roleW * 0.5,
		cy,
		toColor(isChild and PALETTE.amberCore or PALETTE.cyanCore),
		0.5,
		0.5,
		"Center",
		0.6,
		0.98 * alpha,
		0.08
	)
	cursorX = cursorX + (roleW + 10)
	if guide.cue ~= "" then
		drawDiamond(
			uiInkDraw,
			cursorX + 9,
			cy,
			9.5,
			9.5,
			Color(
				16,
				20,
				30,
				math.floor(215 * alpha + 0.5)
			),
			1,
			toColor(cardAccent, 210 * alpha)
		)
		texts:put(
			"xs",
			guide.cue,
			cursorX + 9,
			cy,
			toColor(guide.urgent and PALETTE.crimsonCore or cardAccent),
			0.5,
			0.5,
			"Center",
			0,
			0.98 * alpha,
			0.08
		)
		cursorX = cursorX + cueW
	end
	local textCol = guide.urgent and PALETTE.crimsonCore or PALETTE.textBright
	self:drawInlineSegments(
		uiInkDraw,
		texts,
		segs,
		cursorX,
		cy,
		bucket,
		fontSize,
		cardAccent,
		textCol,
		alpha,
		guide.urgent
	)
	if hasSteps and guide.stepProgress ~= nil then
		local sp = guide.stepProgress
		local rightEnd = leftX + cardW - 12
		local stepStr = (tostring(sp.current) .. "/") .. tostring(sp.total)
		texts:put(
			"xs",
			stepStr,
			rightEnd,
			cy,
			toColor(cardAccent),
			1,
			0.5,
			"Right",
			0.4,
			0.92 * alpha,
			0.08
		)
		local dotsRight = rightEnd - 28
		local k = 0
		do
			k = 0
			while k < stepCount do
				local dx = dotsRight - (stepCount - 1 - k) * 12
				local filled = k < sp.current
				local current = k == sp.current - 1
				if filled then
					drawDiamond(
						uiInkDraw,
						dx,
						cy,
						current and 4.2 or 3.4,
						current and 4.2 or 3.4,
						toColor(cardAccent, 240 * alpha)
					)
				else
					drawDiamond(
						uiInkDraw,
						dx,
						cy,
						3.2,
						3.2,
						Color(0, 0, 0, 0),
						0.9,
						toColor(PALETTE.silkDim, 145 * alpha)
					)
				end
				k = k + 1
			end
		end
	end
end
function NarrativeRenderer.prototype.resolveSpeakerAnchor(self, p, sp)
	if sp == "zhoushu" then
		if not p.childMode then
			return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth}
		end
		if p.partner.alive then
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 24, depth = p.partner.depth}
		end
		return nil
	end
	if sp == "xiaoman" then
		if p.childMode then
			return {x = p.player.x, y = p.player.y + p.player.h + 22, depth = p.player.depth}
		end
		if p.carryOn then
			return {x = p.player.x - p.player.facing * 10, y = p.player.y + p.player.h + 30, depth = p.player.depth}
		end
		if p.partner.alive then
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 22, depth = p.partner.depth}
		end
		return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth}
	end
	if sp == "raider" then
		local best
		local bestDist = 1000000000
		local i = 0
		do
			i = 0
			while i < #p.enemies do
				local e = p.enemies[i + 1]
				if e.alive then
					local d = math.abs(e.x - p.player.x)
					if d < bestDist then
						bestDist = d
						best = {x = e.x, y = e.y + e.h + 22, depth = e.depth or 0}
					end
				end
				i = i + 1
			end
		end
		return best
	end
	if sp == "scavenger" then
		local sx = p.scavX > 0 and p.scavX or p.ox + 520
		return {x = sx, y = 84, depth = 0}
	end
	if sp == "guard" and p.room.key == "tower" then
		local gx = p.phase == "tower-enter" and p.ox + 490 or p.ox + 605
		return {x = gx, y = 112, depth = 0}
	end
	return nil
end
function NarrativeRenderer.prototype.drawBarkBubble(self, uiDraw, uiInkDraw, uiGlow, art, texts, line, anchor, cam, uiScale, w, h, safe, worldPromptActive)
	local sp = speakerIdOf(line)
	local urgent = line.urgent == true
	local accent = ____exports.speakerAccentOf(sp, urgent)
	local enterK = math.max(
		0,
		math.min(1, self.activeLineElapsed / 0.14)
	)
	local ease = 1 - (1 - enterK) * (1 - enterK)
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1
	local alpha = (0.28 + 0.72 * ease) * fadeOut
	local pt = cam:worldToScreen(anchor.x, anchor.y, anchor.depth)
	local scale = math.max(0.25, uiScale)
	local rawX = pt.x / scale
	local rawY = pt.y / scale + (worldPromptActive and 42 or 0) + (1 - ease) * -6
	local nameLabel = line.who ~= "" and line.who or ____exports.speakerSealOf(sp)
	local maxBubW = math.min(w - 64 - safe.left - safe.right, 520)
	local bl = layoutBarkDialogue(line.text, nameLabel, maxBubW)
	local bubW = bl.width
	local bubH = bl.height
	local minX = bubW * 0.5 + 22 + safe.left
	local maxX = w - bubW * 0.5 - 22 - safe.right
	local bx = math.max(
		minX,
		math.min(maxX, rawX)
	)
	local minBotY = 98 + safe.bottom - 21
	local maxBotY = h - 97 - safe.top - bubH
	local botY = math.max(
		minBotY,
		math.min(maxBotY, rawY + 12)
	)
	local by = botY + bubH * 0.5
	self.lastRenderMode = "bark"
	self.lastBubbleX = bx
	self.lastBubbleY = by
	local leftX = bx - bubW * 0.5
	local topY = botY + bubH
	fillRadialGlow(
		uiGlow,
		bx,
		by,
		bubW * 0.52,
		bubH * 0.95,
		toColor(
			accent,
			math.floor(32 * alpha + 0.5)
		),
		toColor(accent, 0),
		10
	)
	uiDraw:drawRect(
		Rect(leftX, botY, bubW, bubH),
		Color(
			10,
			14,
			22,
			math.floor(234 * alpha + 0.5)
		),
		1.15,
		toColor(
			accent,
			math.floor((urgent and 220 or 175) * alpha + 0.5)
		)
	)
	drawHairline(
		uiInkDraw,
		art,
		"bark_top_line",
		bx,
		topY,
		bubW * 0.72,
		accent,
		0.72 * alpha,
		false,
		3
	)
	local tipX = math.max(
		leftX + 18,
		math.min(leftX + bubW - 18, rawX)
	)
	uiDraw:drawPolygon(
		{
			Vec2(tipX - 7, botY + 0.5),
			Vec2(tipX + 7, botY + 0.5),
			Vec2(tipX, botY - 8)
		},
		Color(
			10,
			14,
			22,
			math.floor(234 * alpha + 0.5)
		),
		0.9,
		toColor(
			accent,
			math.floor(175 * alpha + 0.5)
		)
	)
	local padX = 14
	local nameX = leftX + padX
	if not bl.stacked then
		local divX = nameX + bl.nameWidth + 9
		local textX = leftX + bl.textX
		texts:put(
			"xs",
			nameLabel,
			nameX,
			botY + bl.nameY,
			toColor(urgent and PALETTE.crimsonCore or accent),
			0,
			0.5,
			"Left",
			0.8,
			0.96 * alpha,
			0.08
		)
		uiInkDraw:drawSegment(
			Vec2(divX, botY + bl.nameY - 9),
			Vec2(divX, botY + bl.nameY + 9),
			0.8,
			toColor(
				accent,
				math.floor(115 * alpha + 0.5)
			)
		)
		texts:put(
			bl.font.bucket,
			bl.lines[1],
			textX,
			botY + bl.bodyY[1],
			toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright),
			0,
			0.5,
			"Left",
			bl.font.spacing,
			0.99 * alpha,
			0.08
		)
	else
		texts:put(
			"xs",
			nameLabel,
			nameX,
			botY + bl.nameY,
			toColor(urgent and PALETTE.crimsonCore or accent),
			0,
			0.5,
			"Left",
			0.8,
			0.96 * alpha,
			0.08
		)
		local bi = 0
		do
			bi = 0
			while bi < #bl.lines do
				texts:put(
					bl.font.bucket,
					bl.lines[bi + 1],
					nameX,
					botY + bl.bodyY[bi + 1],
					toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright),
					0,
					0.5,
					"Left",
					bl.font.spacing,
					0.99 * alpha,
					0.08
				)
				bi = bi + 1
			end
		end
	end
end
function NarrativeRenderer.prototype.drawNeedleNotePeek(self, uiDraw, uiInkDraw, art, texts, w, h, safe)
	local fadeIn = math.min(1, (2.8 - self.notePeekT) / 0.28)
	local fadeOut = math.min(1, self.notePeekT / 0.55)
	local alpha = math.max(
		0,
		math.min(1, fadeIn * fadeOut)
	)
	if alpha <= 0.02 then
		return
	end
	local cardW = 276
	local cardH = 86
	local cx = w - cardW * 0.5 - 28 - safe.right
	local cy = h - 134 - safe.top
	local lx = cx - cardW * 0.5
	local by = cy - cardH * 0.5
	if not art:tryPlace(
		"ink_song_paper",
		"note_peek_paper",
		cx,
		cy,
		cardW,
		cardH,
		{opacity = 0.94 * alpha, layer = 1}
	) then
		uiDraw:drawRect(
			Rect(lx, by, cardW, cardH),
			toColor(
				PALETTE.xuanPaper,
				math.floor(240 * alpha + 0.5)
			),
			1,
			toColor(
				PALETTE.rouge,
				math.floor(145 * alpha + 0.5)
			)
		)
	end
	uiInkDraw:drawRect(
		Rect(lx + 6, by + 6, cardW - 12, cardH - 12),
		Color(0, 0, 0, 0),
		0.8,
		toColor(
			PALETTE.rouge,
			math.floor(118 * alpha + 0.5)
		)
	)
	art:tryPlacePath(
		"assets/art/sprites_fe.clip|tower_pouch_note",
		"note_peek_pouch",
		lx + 34,
		cy,
		42,
		34,
		{
			anchorX = 0.5,
			anchorY = 0.5,
			preserveAspect = true,
			smooth = false,
			opacity = 0.95 * alpha,
			layer = 3
		}
	)
	local tx = lx + 64
	local note = wrapBlock(NEEDLE_NOTE_LINES[1], cardW - 64 - 16, 18, 0.6)
	texts:put(
		"xs",
		"红布袋 · 托孤手书",
		tx,
		cy + 24,
		toColor(PALETTE.rouge),
		0,
		0.5,
		"Left",
		1.2,
		0.9 * alpha,
		0
	)
	local ni = 0
	do
		ni = 0
		while ni < #note.lines do
			texts:put(
				"sm",
				note.lines[ni + 1],
				tx,
				cy + 6 - ni * 22,
				toColor(PALETTE.xuanInk),
				0,
				0.5,
				"Left",
				0.6,
				0.96 * alpha,
				0
			)
			ni = ni + 1
		end
	end
	local noteSignY = #note.lines > 1 and cy - 34 or cy - 24
	texts:put(
		"xs",
		"—— " .. NEEDLE_NOTE_LINES[2],
		lx + cardW - 16,
		noteSignY,
		toColor(PALETTE.xuanInkSub),
		1,
		0.5,
		"Right",
		1,
		0.88 * alpha,
		0
	)
end
function NarrativeRenderer.prototype.drawInteractiveStoryDialog(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe)
	local curId = p:getCurrentStoryDialogId()
	local line = dialogueById(curId)
	if line == nil then
		return
	end
	self.lastRenderMode = "cinematic"
	local cx = w * 0.5
	local touchLift = inputMode == "touch" and 28 or 0
	local cy = 62 + touchLift + safe.bottom * 0.5
	local stepNum = p.storyDialogIdx + 1
	local totalNum = #p.storyDialogIds
	local ready = p.storyDialogElapsed >= 0.3
	local storyTarget = getActiveTarget()
	local promptText
	if inputMode == "touch" then
		promptText = ((("轻触继续  (" .. tostring(stepNum)) .. "/") .. tostring(totalNum)) .. ")"
	elseif inputMode == "gamepad" then
		local interactTag = storyTarget:keyTagFor("interact", "gamepad", gamepadLayout)
		local jumpTag = storyTarget:keyTagFor("jump", "gamepad", gamepadLayout)
		promptText = ((((((("按 " .. interactTag) .. " / ") .. jumpTag) .. " 继续  (") .. tostring(stepNum)) .. "/") .. tostring(totalNum)) .. ")"
	else
		promptText = storyTarget:adaptHintSentence(
			((("按 E / 空格 / 左键 继续  (" .. tostring(stepNum)) .. "/") .. tostring(totalNum)) .. ")",
			inputMode,
			gamepadLayout
		)
	end
	local subPulse = ready and 0.7 + 0.3 * math.sin(self.time * 4.2) or 0.35
	____exports.drawCinematicDialoguePanel(
		uiDraw,
		uiInkDraw,
		uiGlow,
		art,
		texts,
		{
			speaker = speakerIdOf(line),
			who = line.who,
			text = line.text,
			subText = promptText,
			subAlpha = subPulse,
			urgent = line.urgent == true,
			alpha = 0.99,
			elapsed = p.storyDialogElapsed,
			cx = cx,
			cy = cy,
			maxW = w - 56 - safe.left - safe.right,
			slotPrefix = "story_dlg",
			pulsePhase = self.time
		}
	)
end
function NarrativeRenderer.prototype.drawDiscoveryMarkers(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, cam, uiScale, assistHintsEnabled, inputMode, gamepadLayout, w, h, safe)
	local key = p.room.key
	local ox = p.ox
	local px = p.player.x
	local target
	if key == "prologue" and p.phase == "prologue-follow" then
		if not self.triggeredBeats.opt_pinwheel and math.abs(px - (ox + 125)) <= 165 then
			target = {beat = "opt_pinwheel", wx = ox + 125, wy = 76, label = "纸风车"}
		elseif not self.triggeredBeats.p3_well and math.abs(px - (ox + 485)) <= 150 then
			target = {beat = "p3_well", wx = ox + 485, wy = 68, label = "红绳木桶"}
		end
	elseif key == "s2-drygoods" then
		if self.lastS2BoardOpen and not self.triggeredBeats.opt_shadowdisc and math.abs(px - (ox + 555)) <= 155 then
			target = {beat = "opt_shadowdisc", wx = ox + 555, wy = 74, label = "影戏盘"}
		elseif not self.triggeredBeats.opt_needlebox and math.abs(px - (ox + 1360)) <= 165 then
			target = {beat = "opt_needlebox", wx = ox + 1360, wy = 72, label = "旧针线匣"}
		end
	elseif key == "outside" and not self.triggeredBeats.opt_shell and math.abs(px - (ox + 890)) <= 160 then
		target = {beat = "opt_shell", wx = ox + 890, wy = 78, label = "贝壳风铃"}
	elseif key == "forest" and not self.triggeredBeats.opt_hollow and math.abs(px - (ox + 350)) <= 145 then
		target = {beat = "opt_hollow", wx = ox + 350, wy = 56, label = "老松树洞"}
	elseif key == "tower" and p.phase == "tower-wait" and not self.triggeredBeats.opt_lantern and math.abs(px - (ox + 345)) <= 135 then
		target = {beat = "opt_lantern", wx = ox + 345, wy = 74, label = "晓风旧灯"}
	end
	if target == nil then
		return
	end
	local scale = math.max(0.25, uiScale)
	local pt = cam:worldToScreen(target.wx, target.wy, 0)
	local sx = math.max(
		72 + safe.left,
		math.min(w - 72 - safe.right, pt.x / scale)
	)
	local sy = math.max(
		96 + safe.bottom,
		math.min(
			h - 110 - safe.top,
			pt.y / scale + math.sin(self.time * 3) * 3
		)
	)
	local pulse = 0.65 + 0.35 * math.sin(self.time * 4)
	fillRadialGlow(
		uiGlow,
		sx,
		sy,
		26,
		26,
		Color(
			246,
			208,
			134,
			math.floor(74 * pulse + 0.5)
		),
		Color(246, 208, 134, 0),
		10
	)
	drawBlossomDot(
		uiInkDraw,
		art,
		"disc_glint",
		sx,
		sy,
		10,
		PALETTE.amberCore,
		0.92 * pulse,
		4
	)
	local nearEnough = math.abs(px - target.wx) <= 95
	if nearEnough then
		local rawTag = assistHintsEnabled and (getActiveTarget():adaptWorldKeyTag("E", inputMode, gamepadLayout) .. " 细看 · ") .. target.label or "细看 · " .. target.label
		local tw = visualTextWidth(rawTag, 15) + 28
		drawSilkVeil(
			uiDraw,
			art,
			"disc_tag_veil",
			sx,
			sy + 24,
			tw,
			24,
			PALETTE.inkWash,
			0.78,
			1
		)
		texts:put(
			"xs",
			rawTag,
			sx,
			sy + 24,
			toColor(PALETTE.amberCore),
			0.5,
			0.5,
			"Center",
			0.6,
			0.94,
			0.08
		)
	end
end
function NarrativeRenderer.prototype.drawDialogueStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, safe, cam, uiScale, worldPromptActive)
	if uiScale == nil then
		uiScale = 1
	end
	if worldPromptActive == nil then
		worldPromptActive = false
	end
	self.lastRenderMode = "none"
	local cx = w * 0.5
	local touchLift = inputMode == "touch" and self.letterbox <= 0.4 and 22 or 0
	local cy = (self.letterbox > 0.4 and 46 or 54) + touchLift + safe.bottom * 0.5
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then
		local capAlpha = math.min(1, self.muteCaptionT * 2.5)
		local capY = cy + 52
		drawSilkVeil(
			uiDraw,
			art,
			"mute_sfx_veil",
			cx,
			capY,
			172,
			26,
			PALETTE.inkWarm,
			0.76 * capAlpha,
			0
		)
		texts:put(
			"xs",
			self.muteCaption,
			cx,
			capY,
			toColor(PALETTE.amberCore),
			0.5,
			0.5,
			"Center",
			1.4,
			0.94 * capAlpha,
			0.08
		)
	end
	if (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-count" then
		local done = p.countTick >= GATE_COUNT_END
		self.lastRenderMode = "cinematic"
		____exports.drawCinematicDialoguePanel(
			uiDraw,
			uiInkDraw,
			uiGlow,
			art,
			texts,
			{
				speaker = done and "xiaoman" or "narrator",
				who = done and "小满" or "",
				text = done and "……二十了。我往北去了。" or "铁门合拢了。她在门外安静地数着数，等里面的人出来……",
				alpha = 0.98,
				elapsed = 0.5,
				cx = cx,
				cy = cy,
				maxW = w - 56 - safe.left - safe.right,
				slotPrefix = "gate_cnt_dlg",
				pulsePhase = self.time
			}
		)
		return
	end
	if self.activeLine == nil then
		return
	end
	local sp = speakerIdOf(self.activeLine)
	local tier = dialogueTierOf(self.activeLine)
	if tier == "bark" and self.activeLine.urgent ~= true and self:isCombatHot(p) then
		return
	end
	if tier == "bark" and cam ~= nil then
		local anchor = self:resolveSpeakerAnchor(p, sp)
		if anchor ~= nil then
			self:drawBarkBubble(
				uiDraw,
				uiInkDraw,
				uiGlow,
				art,
				texts,
				self.activeLine,
				anchor,
				cam,
				uiScale,
				w,
				h,
				safe,
				worldPromptActive
			)
			return
		end
	end
	self.lastRenderMode = "cinematic"
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1
	____exports.drawCinematicDialoguePanel(
		uiDraw,
		uiInkDraw,
		uiGlow,
		art,
		texts,
		{
			speaker = sp,
			who = self.activeLine.who,
			text = self.activeLine.text,
			urgent = self.activeLine.urgent == true,
			alpha = fadeOut,
			elapsed = self.activeLineElapsed,
			cx = cx,
			cy = cy,
			maxW = w - 56 - safe.left - safe.right,
			slotPrefix = "main_dlg",
			pulsePhase = self.time
		}
	)
end
function NarrativeRenderer.prototype.resolveGuideWithFlash(self, p, assistHintsEnabled, precomputed)
	local base = precomputed or resolveObjectiveGuide(p, assistHintsEnabled)
	if p.room.key == "tutorial" then
		return base
	end
	if p.flash ~= "" and p.flashT > 0 and not self:isCombatNoiseFlash(p.flash) then
		if not assistHintsEnabled then
			local cleanFlash = self:stripKeyHintClause(p.flash)
			if cleanFlash ~= "" then
				local isDanger = (string.find(cleanFlash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "追", nil, true) or 0) - 1 >= 0
				local cue = isDanger and "危" or ((p.room.key == "tower" or p.room.key == "prologue") and "" or (p.childMode and "潜" or ""))
				return __TS__ObjectAssign({}, base, {cue = cue, headline = cleanFlash, urgent = isDanger})
			end
		elseif not base.urgent then
			local isDanger = (string.find(p.flash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "追", nil, true) or 0) - 1 >= 0
			if isDanger or (string.find(p.flash, "受惊", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "缺料", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "改制", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "退回", nil, true) or 0) - 1 >= 0 then
				return __TS__ObjectAssign({}, base, {cue = isDanger and "危" or base.cue, headline = p.flash, urgent = isDanger})
			end
		end
	end
	return base
end
function NarrativeRenderer.prototype.composeGuidanceLine(self, p, assistHintsEnabled)
	local g = self:resolveGuideWithFlash(p, assistHintsEnabled)
	return {cue = g.cue, text = g.headline, urgent = g.urgent}
end
function NarrativeRenderer.prototype.composeNarrativeLine(self, p, assistHintsEnabled)
	if self.activeLine ~= nil then
		local spoken = self.activeLine.who ~= "" and ((self.activeLine.who .. "：「") .. self.activeLine.text) .. "」" or self.activeLine.text
		local cue = self.activeLine.who == "周戍" and "兄" or (self.activeLine.who == "小满" and "妹" or "")
		return {cue = cue, text = spoken, urgent = self.activeLine.urgent == true}
	end
	return self:composeGuidanceLine(p, assistHintsEnabled)
end
function NarrativeRenderer.prototype.drawGateCountOverlay(self, uiDraw, uiInkDraw, art, texts, p, w, h)
	local frac = math.min(1, p.countTick / GATE_COUNT_END)
	local countNum = gateCountAtTick(p.countTick)
	uiDraw:drawRect(
		Rect(0, 0, w, h),
		Color(
			7,
			9,
			15,
			math.floor(78 + frac * 116 + 0.5)
		)
	)
	local cy = h * 0.56
	art:tryPlace(
		"ink_petal_mist",
		"gate_count_mist",
		w * 0.5,
		cy,
		290,
		220,
		{
			color = toColor(PALETTE.inkMist),
			opacity = 0.34 + frac * 0.2,
			layer = 0
		}
	)
	drawMistCurve(
		art,
		"gate_count_wisp",
		w * 0.5,
		cy - 8,
		420,
		76,
		PALETTE.jadeMist,
		0.22,
		0
	)
	local numZh = toChineseUpper(countNum)
	texts:put(
		"title",
		numZh,
		w * 0.5,
		cy + 8,
		toColor(PALETTE.textBright),
		0.5,
		0.5,
		"Center",
		12,
		0.42 + frac * 0.56,
		0.1
	)
	drawHairline(
		uiInkDraw,
		art,
		"gate_count_div",
		w * 0.5,
		cy - 34,
		240,
		PALETTE.silkDim,
		0.62,
		true,
		2
	)
	texts:put(
		"sm",
		"城外静候 · 默数至二十",
		w * 0.5,
		cy - 58,
		toColor(PALETTE.textMid),
		0.5,
		0.5,
		"Center",
		3.4,
		0.84,
		0.08
	)
end
function NarrativeRenderer.prototype.drawTowerRegistryCard(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout)
	local cardW = 588
	local cardH = 382
	local cx = (w - cardW) * 0.5
	local cy = (h - cardH) * 0.5 + 10
	local midX = w * 0.5
	local midY = cy + cardH * 0.5
	uiDraw:drawRect(
		Rect(0, 0, w, h),
		Color(7, 9, 15, 174)
	)
	art:tryPlace(
		"ink_frame_mask",
		"reg_shadow",
		midX,
		midY - 6,
		cardW + 58,
		cardH + 50,
		{
			color = toColor(PALETTE.voidDark),
			opacity = 0.82,
			layer = -1
		}
	)
	if not art:tryPlace(
		"ink_song_paper",
		"registry_song_paper",
		midX,
		midY,
		cardW,
		cardH,
		{opacity = 0.98, layer = 1}
	) then
		uiDraw:drawRect(
			Rect(cx, cy, cardW, cardH),
			toColor(PALETTE.xuanPaper, 246),
			1,
			toColor(PALETTE.silkDim, 180)
		)
	end
	fillRadialGlow(
		uiGlow,
		midX,
		midY + 46,
		240,
		130,
		Color(235, 224, 202, 14),
		Color(235, 224, 202, 0),
		14
	)
	local padX = 46
	local padY = 36
	local inX = cx + padX
	local inY = cy + padY
	local inW = cardW - padX * 2
	local inH = cardH - padY * 2
	local redSilk = toColor(PALETTE.rouge, 118)
	local redSilkFaint = toColor(PALETTE.rouge, 64)
	uiInkDraw:drawRect(
		Rect(inX, inY, inW, inH),
		Color(0, 0, 0, 0),
		0.9,
		redSilk
	)
	uiInkDraw:drawRect(
		Rect(inX + 4, inY + 4, inW - 8, inH - 8),
		Color(0, 0, 0, 0),
		0.55,
		redSilkFaint
	)
	local headY = inY + inH - 28
	texts:put(
		"md",
		"北塔入塔登记簿 · 末页",
		inX + 20,
		headY,
		toColor(PALETTE.xuanInk),
		0,
		0.5,
		"Left",
		2.4,
		0.94,
		0
	)
	texts:put(
		"xs",
		"守望行记",
		inX + inW - 20,
		headY,
		toColor(PALETTE.xuanInkSub),
		1,
		0.5,
		"Right",
		2,
		0.78,
		0
	)
	uiInkDraw:drawSegment(
		Vec2(inX + 14, headY - 22),
		Vec2(inX + inW - 14, headY - 22),
		0.85,
		redSilk
	)
	local reunion = #p.endingLines >= 2 and p.endingLines[2] ~= "" or p.storyRoute == "soldier"
	local row1Y = headY - 56
	texts:put(
		"sm",
		"肆拾壹   小满 · 持宁村所铜腰牌与手书 · 已入塔",
		inX + 20,
		row1Y,
		toColor(PALETTE.xuanInk),
		0,
		0.5,
		"Left",
		0.8,
		0.94,
		0
	)
	texts:put(
		"xs",
		reunion and "附注：兄妹并肩抵塔；怀铜腰牌、手书一纸。" or (("附注：" .. NEEDLE_NOTE_LINES[1]) .. " —— ") .. NEEDLE_NOTE_LINES[2],
		inX + 20,
		row1Y - 28,
		toColor(PALETTE.xuanInkSub),
		0,
		0.5,
		"Left",
		0.6,
		0.88,
		0
	)
	uiInkDraw:drawSegment(
		Vec2(inX + 16, row1Y - 48),
		Vec2(inX + inW - 16, row1Y - 48),
		0.65,
		redSilkFaint
	)
	local blankY = row1Y - 80
	local pulse = 0.66 + 0.34 * math.sin(self.time * 2.2)
	if reunion then
		texts:put(
			"sm",
			"肆拾贰   周戍 · 兄妹同行 · 已入塔",
			inX + 20,
			blankY,
			toColor(PALETTE.xuanInk),
			0,
			0.5,
			"Left",
			0.8,
			0.94,
			0
		)
		texts:put(
			"xs",
			"附注：门内断后脱身，同抵北塔值夜室。",
			inX + 20,
			blankY - 26,
			toColor(PALETTE.xuanInkSub),
			0,
			0.5,
			"Left",
			0.6,
			0.86,
			0
		)
	else
		texts:put(
			"sm",
			"肆拾贰",
			inX + 20,
			blankY,
			toColor(PALETTE.rouge),
			0,
			0.5,
			"Left",
			1,
			0.92,
			0
		)
		uiInkDraw:drawSegment(
			Vec2(inX + 94, blankY - 7),
			Vec2(inX + inW - 116, blankY - 7),
			0.95,
			toColor(PALETTE.xuanInkSub, 155 * pulse)
		)
		texts:put(
			"xs",
			"（空行留待）",
			inX + inW - 104,
			blankY,
			toColor(PALETTE.xuanInkSub),
			0,
			0.5,
			"Left",
			1,
			0.82 * pulse,
			0
		)
	end
	if p.phase == "tower-end" then
		local signY = inY + 46
		texts:put(
			"banner",
			"向西守望",
			midX - 18,
			signY,
			toColor(PALETTE.xuanInk),
			0.5,
			0.5,
			"Center",
			6.5,
			0.92,
			0
		)
		drawLoneSeal(
			uiInkDraw,
			art,
			texts,
			"reg_lone_seal",
			midX + 86,
			signY,
			22,
			42,
			"守",
			"望",
			PALETTE.sealRed,
			PALETTE.sealText,
			0.92,
			4
		)
		drawSilkVeil(
			uiDraw,
			art,
			"reg_hint_veil",
			midX,
			cy - 28,
			390,
			32,
			PALETTE.inkWash,
			0.72,
			0
		)
		local rawEndHint = assistHintsEnabled and (inputMode == "kbm" and "按 E / 左键继续     ·     Esc 暂歇" or "按 E 再次启程     ·     Esc 暂歇") or "Esc 暂歇"
		local endHint = getActiveTarget():adaptHintSentence(rawEndHint, inputMode, gamepadLayout)
		texts:put(
			"xs",
			endHint,
			midX,
			cy - 28,
			toColor(PALETTE.textMid),
			0.5,
			0.5,
			"Center",
			1.6,
			0.92,
			0.08
		)
	end
end
function NarrativeRenderer.prototype.drawAreaBanner(self, uiDraw, uiInkDraw, art, texts, roomKey, w, h, safe)
	if safe == nil then
		safe = ZERO_SAFE_INSETS
	end
	local theme = themeOf(roomKey)
	local t = self.bannerT / math.max(0.1, self.bannerMax)
	local alpha = 1
	if t > 0.82 then
		alpha = (1 - t) / 0.18
	elseif t < 0.3 then
		alpha = t / 0.3
	end
	alpha = math.max(
		0,
		math.min(1, alpha)
	)
	if alpha <= 0.02 then
		return
	end
	local titleStr = self.customWatermarkTitle ~= "" and self.customWatermarkTitle or theme.titleZh
	local subStr = self.customWatermarkSub ~= "" and self.customWatermarkSub or (theme.actCode .. " · ") .. theme.volumeTagZh
	local rx = w - 26 - safe.right
	local ty = h - 114 - safe.top
	local tw = math.max(
		visualTextWidth(titleStr, 20),
		visualTextWidth(subStr, 14)
	) + 34
	local cx = rx - tw * 0.5 + 8
	drawSilkVeil(
		uiDraw,
		art,
		"banner_veil",
		cx,
		ty - 8,
		tw + 16,
		48,
		PALETTE.inkWash,
		0.62 * alpha,
		-1
	)
	drawHairline(
		uiInkDraw,
		art,
		"banner_line",
		cx,
		ty - 10,
		tw - 12,
		PALETTE.silkDim,
		0.52 * alpha,
		false,
		2
	)
	local dotCol = (roomKey == "gate" or (string.find(titleStr, "北城门", nil, true) or 0) - 1 >= 0) and PALETTE.rouge or PALETTE.silkLine
	drawBlossomDot(
		uiInkDraw,
		art,
		"banner_mid_dot",
		rx - tw + 22,
		ty + 2,
		7,
		dotCol,
		0.84 * alpha,
		4
	)
	texts:put(
		"sm",
		titleStr,
		rx,
		ty + 2,
		toColor(PALETTE.textBright),
		1,
		0.5,
		"Right",
		1.4,
		0.92 * alpha,
		0.08
	)
	texts:put(
		"xs",
		subStr,
		rx,
		ty - 20,
		toColor(PALETTE.textMid),
		1,
		0.5,
		"Right",
		1.2,
		0.78 * alpha,
		0.06
	)
end
return ____exports
