-- [ts]: narrative.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__ArraySome = ____lualib.__TS__ArraySome -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__StringTrim = ____lualib.__TS__StringTrim -- 1
local __TS__StringSlice = ____lualib.__TS__StringSlice -- 1
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 9
local Color = ____Dora.Color -- 9
local Rect = ____Dora.Rect -- 9
local Vec2 = ____Dora.Vec2 -- 9
local ____play = require("Script.watch.play") -- 10
local GATE_COUNT_END = ____play.GATE_COUNT_END -- 10
local GATE_ROUTE_PERCENT = ____play.GATE_ROUTE_PERCENT -- 10
local gateCountAtTick = ____play.gateCountAtTick -- 10
local ____platform = require("Script.watch.platform") -- 12
local ZERO_SAFE_INSETS = ____platform.ZERO_SAFE_INSETS -- 12
local ____dialogues = require("Script.watch.dialogues") -- 13
local MUTE_SFX_CAPTIONS = ____dialogues.MUTE_SFX_CAPTIONS -- 14
local NEEDLE_NOTE_LINES = ____dialogues.NEEDLE_NOTE_LINES -- 15
local dialogueById = ____dialogues.dialogueById -- 18
local dialogueTierOf = ____dialogues.dialogueTierOf -- 19
local speakerIdOf = ____dialogues.speakerIdOf -- 20
local ____target = require("Script.watch.target") -- 26
local getActiveTarget = ____target.getActiveTarget -- 26
local ____objective_guide = require("Script.watch.fe.objective_guide") -- 27
local resolveObjectiveGuide = ____objective_guide.resolveObjectiveGuide -- 27
local ____theme = require("Script.watch.fe.theme") -- 29
local PALETTE = ____theme.PALETTE -- 30
local drawBlossomDot = ____theme.drawBlossomDot -- 32
local drawDiamond = ____theme.drawDiamond -- 33
local drawHairline = ____theme.drawHairline -- 34
local drawLoneSeal = ____theme.drawLoneSeal -- 35
local drawMistCurve = ____theme.drawMistCurve -- 36
local drawSilkKeycap = ____theme.drawSilkKeycap -- 37
local drawSilkVeil = ____theme.drawSilkVeil -- 39
local fillRadialGlow = ____theme.fillRadialGlow -- 40
local themeOf = ____theme.themeOf -- 41
local toChineseUpper = ____theme.toChineseUpper -- 42
local toColor = ____theme.toColor -- 43
local visualTextWidth = ____theme.visualTextWidth -- 44
function ____exports.speakerAccentOf(sp, urgent) -- 47
	if urgent == nil then -- 47
		urgent = false -- 47
	end -- 47
	if urgent then -- 47
		return PALETTE.rouge -- 48
	end -- 48
	if sp == "zhoushu" then -- 48
		return PALETTE.cyan -- 49
	end -- 49
	if sp == "xiaoman" then -- 49
		return PALETTE.amber -- 50
	end -- 50
	if sp == "father" then -- 50
		return PALETTE.amberDim -- 51
	end -- 51
	if sp == "mother" then -- 51
		return PALETTE.rougeSoft -- 52
	end -- 52
	if sp == "raider" then -- 52
		return PALETTE.rouge -- 53
	end -- 53
	if sp == "guard" then -- 53
		return PALETTE.amberCore -- 54
	end -- 54
	if sp == "scavenger" then -- 54
		return PALETTE.silkDim -- 55
	end -- 55
	return PALETTE.silkLine -- 56
end -- 47
function ____exports.speakerSealOf(sp) -- 59
	if sp == "zhoushu" then -- 59
		return "兄" -- 60
	end -- 60
	if sp == "xiaoman" then -- 60
		return "妹" -- 61
	end -- 61
	if sp == "father" then -- 61
		return "父" -- 62
	end -- 62
	if sp == "mother" then -- 62
		return "母" -- 63
	end -- 63
	if sp == "raider" then -- 63
		return "寇" -- 64
	end -- 64
	if sp == "scavenger" then -- 64
		return "民" -- 65
	end -- 65
	if sp == "guard" then -- 65
		return "卒" -- 66
	end -- 66
	return "记" -- 67
end -- 59
local function speakerPortraitPath(sp) -- 70
	if sp == "zhoushu" then -- 70
		return { -- 72
			path = "assets/art/actors-hd.clip|soldier_idle", -- 72
			wScale = 0.44, -- 72
			hScale = 0.92, -- 72
			yOff = -2, -- 72
			smooth = false -- 72
		} -- 72
	end -- 72
	if sp == "xiaoman" then -- 72
		return { -- 75
			path = "assets/art/actors-hd.clip|child_idle", -- 75
			wScale = 0.42, -- 75
			hScale = 0.88, -- 75
			yOff = -2, -- 75
			smooth = false -- 75
		} -- 75
	end -- 75
	if sp == "guard" then -- 75
		return { -- 78
			path = "assets/art/sprites_fe.clip|tower_guard_lantern", -- 78
			wScale = 0.62, -- 78
			hScale = 0.88, -- 78
			yOff = -1, -- 78
			smooth = false -- 78
		} -- 78
	end -- 78
	if sp == "raider" then -- 78
		return { -- 81
			path = "assets/art/sprites.clip|enemy_idle", -- 81
			wScale = 0.56, -- 81
			hScale = 0.86, -- 81
			yOff = -1, -- 81
			smooth = false -- 81
		} -- 81
	end -- 81
	if sp == "scavenger" then -- 81
		return { -- 84
			path = "assets/art/sprites.clip|scavenger_idle", -- 84
			wScale = 0.36, -- 84
			hScale = 0.86, -- 84
			yOff = -1, -- 84
			smooth = false -- 84
		} -- 84
	end -- 84
	if sp == "father" then -- 84
		return { -- 87
			path = "assets/art/cutscene_story_parts.clip|prologue_father_hand", -- 87
			wScale = 0.86, -- 87
			hScale = 0.72, -- 87
			yOff = 0, -- 87
			smooth = true -- 87
		} -- 87
	end -- 87
	if sp == "mother" then -- 87
		return { -- 90
			path = "assets/art/cutscene_story_parts.clip|f01_mother_stitch", -- 90
			wScale = 0.86, -- 90
			hScale = 0.68, -- 90
			yOff = 0, -- 90
			smooth = true -- 90
		} -- 90
	end -- 90
	return nil -- 92
end -- 70
--- 绘制宋明水墨角色肖像小圆窗（供 A 级演出对白框与过场插件复用）
function ____exports.drawSpeakerPortrait(uiDraw, uiInkDraw, uiGlow, art, texts, speaker, cx, cy, size, alpha, urgent, slotPrefix) -- 96
	local a = math.max( -- 110
		0, -- 110
		math.min(1, alpha) -- 110
	) -- 110
	if a <= 0.02 then -- 110
		return -- 112
	end -- 112
	local accent = ____exports.speakerAccentOf(speaker, urgent) -- 114
	local half = size * 0.5 -- 115
	if uiGlow ~= nil then -- 115
		fillRadialGlow( -- 117
			uiGlow, -- 118
			cx, -- 119
			cy, -- 120
			half * 1.45, -- 121
			half * 1.35, -- 122
			toColor( -- 123
				accent, -- 123
				math.floor(52 * a + 0.5) -- 123
			), -- 123
			toColor(accent, 0), -- 124
			12 -- 125
		) -- 125
	end -- 125
	uiDraw:drawRect( -- 129
		Rect(cx - half, cy - half, size, size), -- 130
		Color( -- 131
			10, -- 131
			14, -- 131
			22, -- 131
			math.floor(238 * a + 0.5) -- 131
		), -- 131
		1.2, -- 132
		toColor( -- 133
			accent, -- 133
			math.floor(210 * a + 0.5) -- 133
		) -- 133
	) -- 133
	uiInkDraw:drawRect( -- 135
		Rect(cx - half + 3, cy - half + 3, size - 6, size - 6), -- 136
		Color(0, 0, 0, 0), -- 137
		0.65, -- 138
		toColor( -- 139
			PALETTE.silkDim, -- 139
			math.floor(118 * a + 0.5) -- 139
		) -- 139
	) -- 139
	local spriteSpec = speakerPortraitPath(speaker) -- 142
	if spriteSpec ~= nil then -- 142
		art:tryPlacePath( -- 144
			spriteSpec.path, -- 145
			(slotPrefix .. "_portrait_") .. speaker, -- 146
			cx, -- 147
			cy + spriteSpec.yOff, -- 148
			size * spriteSpec.wScale, -- 149
			size * spriteSpec.hScale, -- 150
			{ -- 151
				anchorX = 0.5, -- 152
				anchorY = 0.5, -- 153
				preserveAspect = true, -- 154
				smooth = spriteSpec.smooth, -- 155
				opacity = 0.96 * a, -- 156
				layer = 4 -- 157
			} -- 157
		) -- 157
	else -- 157
		texts:put( -- 161
			"md", -- 161
			____exports.speakerSealOf(speaker), -- 161
			cx, -- 161
			cy, -- 161
			toColor(accent), -- 161
			0.5, -- 161
			0.5, -- 161
			"Center", -- 161
			0, -- 161
			0.92 * a, -- 161
			0.08 -- 161
		) -- 161
	end -- 161
	local tagSize = 17 -- 165
	local tx = cx + half - tagSize * 0.5 + 2 -- 166
	local ty = cy - half + tagSize * 0.5 - 2 -- 167
	uiInkDraw:drawRect( -- 168
		Rect(tx - tagSize * 0.5, ty - tagSize * 0.5, tagSize, tagSize), -- 169
		Color( -- 170
			12, -- 170
			16, -- 170
			24, -- 170
			math.floor(244 * a + 0.5) -- 170
		), -- 170
		0.9, -- 171
		toColor( -- 172
			accent, -- 172
			math.floor(215 * a + 0.5) -- 172
		) -- 172
	) -- 172
	texts:put( -- 174
		"xs", -- 174
		____exports.speakerSealOf(speaker), -- 174
		tx, -- 174
		ty, -- 174
		toColor(urgent and PALETTE.crimsonCore or accent), -- 174
		0.5, -- 174
		0.5, -- 174
		"Center", -- 174
		0, -- 174
		0.98 * a, -- 174
		0.06 -- 174
	) -- 174
end -- 96
--- 绘制 A 级主线演出对白框（含左侧角色肖像窗、独立说话人名牌、21px 清晰正文与入场微弹）
function ____exports.drawCinematicDialoguePanel(uiDraw, uiInkDraw, uiGlow, art, texts, opts) -- 194
	local enterK = math.max( -- 202
		0, -- 202
		math.min(1, opts.elapsed / 0.16) -- 202
	) -- 202
	local ease = 1 - (1 - enterK) * (1 - enterK) -- 203
	local a = math.max( -- 204
		0, -- 204
		math.min(1, opts.alpha * (0.25 + 0.75 * ease)) -- 204
	) -- 204
	if a <= 0.02 or opts.text == "" then -- 204
		return -- 206
	end -- 206
	local urgent = opts.urgent == true -- 208
	local accent = ____exports.speakerAccentOf(opts.speaker, urgent) -- 209
	local hasSub = opts.subText ~= nil and opts.subText ~= "" and (opts.subAlpha or 1) > 0.02 -- 210
	local portraitSize = 52 -- 211
	local leftPad = 24 -- 212
	local portraitGap = 18 -- 213
	local rightPad = 28 -- 214
	local reservedLeft = leftPad + portraitSize + portraitGap -- 215
	local mdW = visualTextWidth(opts.text, 21) -- 217
	local smW = visualTextWidth(opts.text, 18) -- 218
	local subW = hasSub and visualTextWidth(opts.subText or "", 15) or 0 -- 219
	local maxBodyAvail = math.max(300, opts.maxW - reservedLeft - rightPad) -- 220
	local useSmallBody = mdW > maxBodyAvail -- 221
	local bodyW = useSmallBody and smW or mdW -- 222
	local panelW = math.min( -- 223
		opts.maxW, -- 223
		math.max( -- 223
			540, -- 223
			reservedLeft + math.max(bodyW, subW) + rightPad -- 223
		) -- 223
	) -- 223
	local panelH = hasSub and 88 or 74 -- 224
	local lift = (1 - ease) * 8 -- 225
	local cy = opts.cy - lift -- 226
	local leftX = opts.cx - panelW * 0.5 -- 227
	drawSilkVeil( -- 230
		uiDraw, -- 230
		art, -- 230
		opts.slotPrefix .. "_veil", -- 230
		opts.cx, -- 230
		cy, -- 230
		panelW + 32, -- 230
		panelH + 8, -- 230
		urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 230
		0.92 * a, -- 230
		2 -- 230
	) -- 230
	uiInkDraw:drawRect( -- 231
		Rect(leftX, cy - panelH * 0.5, panelW, panelH), -- 232
		Color( -- 233
			10, -- 233
			13, -- 233
			21, -- 233
			math.floor(168 * a + 0.5) -- 233
		), -- 233
		1, -- 234
		toColor( -- 235
			accent, -- 235
			math.floor((urgent and 185 or 135) * a + 0.5) -- 235
		) -- 235
	) -- 235
	drawHairline( -- 237
		uiInkDraw, -- 237
		art, -- 237
		opts.slotPrefix .. "_top", -- 237
		opts.cx, -- 237
		cy + panelH * 0.5, -- 237
		panelW * 0.76, -- 237
		accent, -- 237
		(urgent and 0.85 or 0.68) * a, -- 237
		true, -- 237
		3 -- 237
	) -- 237
	____exports.drawSpeakerPortrait( -- 240
		uiDraw, -- 241
		uiInkDraw, -- 242
		uiGlow, -- 243
		art, -- 244
		texts, -- 245
		opts.speaker, -- 246
		leftX + leftPad + portraitSize * 0.5, -- 247
		cy, -- 248
		portraitSize, -- 249
		a, -- 250
		urgent, -- 251
		opts.slotPrefix -- 252
	) -- 252
	local textX = leftX + reservedLeft -- 256
	local nameLabel = opts.who ~= "" and opts.who or "见闻 · 细察" -- 257
	local nameY = hasSub and cy + 25 or cy + 17 -- 258
	local bodyY = hasSub and cy + 1 or cy - 11 -- 259
	texts:put( -- 261
		"xs", -- 261
		nameLabel, -- 261
		textX, -- 261
		nameY, -- 261
		toColor(urgent and PALETTE.crimsonCore or accent), -- 261
		0, -- 261
		0.5, -- 261
		"Left", -- 261
		2, -- 261
		0.96 * a, -- 261
		0.08 -- 261
	) -- 261
	local nameW = visualTextWidth(nameLabel, 15) + 12 -- 262
	local divX0 = textX + nameW -- 263
	local divX1 = leftX + panelW - rightPad -- 264
	if divX1 > divX0 + 24 then -- 264
		uiInkDraw:drawSegment( -- 266
			Vec2(divX0, nameY), -- 266
			Vec2(divX1, nameY), -- 266
			0.7, -- 266
			toColor( -- 266
				accent, -- 266
				math.floor(92 * a + 0.5) -- 266
			) -- 266
		) -- 266
	end -- 266
	texts:put( -- 269
		useSmallBody and "sm" or "md", -- 270
		opts.text, -- 271
		textX, -- 272
		bodyY, -- 273
		toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 274
		0, -- 275
		0.5, -- 276
		"Left", -- 277
		useSmallBody and 0.8 or 1, -- 278
		0.99 * a, -- 279
		0.08 -- 280
	) -- 280
	if hasSub then -- 280
		local sa = math.max( -- 284
			0, -- 284
			math.min(1, opts.subAlpha or 1) -- 284
		) * a -- 284
		texts:put( -- 285
			"xs", -- 285
			opts.subText or "", -- 285
			textX, -- 285
			cy - 24, -- 285
			toColor(PALETTE.amberCore), -- 285
			0, -- 285
			0.5, -- 285
			"Left", -- 285
			0.9, -- 285
			0.94 * sa, -- 285
			0.08 -- 285
		) -- 285
	end -- 285
	local pulse = 0.55 + 0.45 * math.sin((opts.pulsePhase or opts.elapsed) * 3.8) -- 289
	drawBlossomDot( -- 290
		uiInkDraw, -- 290
		art, -- 290
		opts.slotPrefix .. "_dot", -- 290
		leftX + panelW - 16, -- 290
		cy - panelH * 0.5 + 14, -- 290
		8, -- 290
		accent, -- 290
		0.8 * pulse * a, -- 290
		4 -- 290
	) -- 290
end -- 194
____exports.NarrativeRenderer = __TS__Class() -- 293
local NarrativeRenderer = ____exports.NarrativeRenderer -- 293
NarrativeRenderer.name = "NarrativeRenderer" -- 293
function NarrativeRenderer.prototype.____constructor(self) -- 293
	self.letterbox = 0 -- 295
	self.bannerT = 0 -- 297
	self.bannerMax = 2.8 -- 298
	self.wipeT = 0 -- 300
	self.lastRoomKey = "" -- 301
	self.time = 0 -- 302
	self.activeLineT = 0 -- 306
	self.activeLineElapsed = 0 -- 307
	self.activeLineSeq = 0 -- 308
	self.lastCuedSeq = 0 -- 309
	self.queuedLines = {} -- 310
	self.triggeredBeats = {} -- 311
	self.lastS2BoardOpen = false -- 312
	self.lastC1LatchRaised = false -- 313
	self.lastCartDocked = false -- 314
	self.lastEscortCalming = false -- 315
	self.lastFlashSeen = "" -- 316
	self.gateHoldCleared = false -- 317
	self.lastGatepathCarry = false -- 318
	self.lastProloguePhase = "" -- 319
	self.isCarryOverLine = false -- 321
	self.notePeekT = 0 -- 323
	self.lastRenderMode = "none" -- 325
	self.lastBubbleX = 0 -- 326
	self.lastBubbleY = 0 -- 327
	self.muteCaption = "" -- 329
	self.muteCaptionT = 0 -- 330
	self.lastGuideText = "" -- 332
	self.guideChangeT = 0 -- 333
	self.lastActorRole = "" -- 334
	self.roleSwitchT = 0 -- 335
	self.towerDeskTalkFinished = false -- 337
end -- 293
function NarrativeRenderer.prototype.onEnterRoom(self, roomKey, preserveCarryOver) -- 339
	if preserveCarryOver == nil then -- 339
		preserveCarryOver = false -- 339
	end -- 339
	local canCarry = preserveCarryOver and self.activeLine ~= nil and self.activeLine.id ~= "D23" and self.activeLineT > 0.25 and self.activeLineElapsed > 0.12 and roomKey ~= "gate" and roomKey ~= "tower" and roomKey ~= "museum" and roomKey ~= "prologue" -- 340
	self.lastRoomKey = roomKey -- 349
	self.bannerT = self.bannerMax -- 350
	self.wipeT = 1 -- 351
	if canCarry and self.activeLine ~= nil then -- 351
		self.activeLineT = math.min(self.activeLineT, 2.2) -- 353
		self.isCarryOverLine = true -- 354
	else -- 354
		self.activeLine = nil -- 356
		self.activeLineT = 0 -- 357
		self.activeLineElapsed = 0 -- 358
		self.isCarryOverLine = false -- 359
	end -- 359
	self.queuedLines = {} -- 361
	self.triggeredBeats = {} -- 362
	self.lastS2BoardOpen = false -- 363
	self.lastC1LatchRaised = false -- 364
	self.lastCartDocked = false -- 365
	self.lastEscortCalming = false -- 366
	self.lastFlashSeen = "" -- 367
	self.gateHoldCleared = false -- 368
	self.lastGatepathCarry = false -- 369
	self.lastProloguePhase = "" -- 370
	self.notePeekT = 0 -- 371
	self.lastRenderMode = "none" -- 372
	self.muteCaption = "" -- 373
	self.muteCaptionT = 0 -- 374
	self.lastGuideText = "" -- 375
	self.guideChangeT = 0 -- 376
	self.lastActorRole = "" -- 377
	self.roleSwitchT = 0 -- 378
	self.towerDeskTalkFinished = false -- 379
end -- 339
function NarrativeRenderer.prototype.setActiveLine(self, line) -- 382
	self.activeLine = line -- 383
	self.activeLineT = line ~= nil and line.duration or 0 -- 384
	self.activeLineElapsed = 0 -- 385
	self.isCarryOverLine = false -- 386
	if line ~= nil then -- 386
		self.activeLineSeq = self.activeLineSeq + 1 -- 388
	end -- 388
end -- 382
function NarrativeRenderer.prototype.getActiveDialogue(self) -- 393
	return { -- 394
		id = self.activeLine ~= nil and self.activeLine.id or "", -- 395
		who = self.activeLine ~= nil and self.activeLine.who or "", -- 396
		text = self.activeLine ~= nil and self.activeLine.text or "", -- 397
		muteCaption = self.muteCaptionT > 0 and self.muteCaption or "", -- 398
		tier = self.activeLine ~= nil and dialogueTierOf(self.activeLine) or "", -- 399
		speaker = self.activeLine ~= nil and speakerIdOf(self.activeLine) or "" -- 400
	} -- 400
end -- 393
function NarrativeRenderer.prototype.getPresentationDebug(self) -- 405
	return { -- 406
		renderMode = self.lastRenderMode, -- 407
		bubbleX = self.lastBubbleX, -- 408
		bubbleY = self.lastBubbleY, -- 409
		notePeekT = self.notePeekT, -- 410
		isCarryOver = self.isCarryOverLine -- 411
	} -- 411
end -- 405
function NarrativeRenderer.prototype.triggerOnce(self, beatKey, lineIds, replaceCurrent) -- 415
	if replaceCurrent == nil then -- 415
		replaceCurrent = false -- 415
	end -- 415
	if self.triggeredBeats[beatKey] then -- 415
		return -- 417
	end -- 417
	self.triggeredBeats[beatKey] = true -- 419
	if replaceCurrent or self.isCarryOverLine then -- 419
		self:setActiveLine(nil) -- 421
		self.queuedLines = {} -- 422
	end -- 422
	local i = 0 -- 424
	do -- 424
		i = 0 -- 425
		while i < #lineIds do -- 425
			local d = dialogueById(lineIds[i + 1]) -- 426
			if d ~= nil then -- 426
				if self.activeLine == nil then -- 426
					self:setActiveLine(d) -- 429
				else -- 429
					local ____self_queuedLines_0 = self.queuedLines -- 429
					____self_queuedLines_0[#____self_queuedLines_0 + 1] = d -- 431
				end -- 431
			end -- 431
			i = i + 1 -- 425
		end -- 425
	end -- 425
end -- 415
function NarrativeRenderer.prototype.showMuteCaption(self, key, duration) -- 437
	if duration == nil then -- 437
		duration = 1.9 -- 437
	end -- 437
	local txt = MUTE_SFX_CAPTIONS[key] -- 438
	if txt ~= nil and txt ~= "" then -- 438
		self.muteCaption = txt -- 440
		self.muteCaptionT = duration -- 441
	end -- 441
end -- 437
function NarrativeRenderer.prototype.stepScriptedBeats(self, p, events, interactPressed) -- 445
	if interactPressed == nil then -- 445
		interactPressed = false -- 445
	end -- 445
	local key = p.room.key -- 446
	local ox = p.ox -- 447
	local px = p.player.x -- 448
	if events ~= nil then -- 448
		if events.knockPulse then -- 448
			self:showMuteCaption("knockTwo", 1.8) -- 453
		end -- 453
		if events.cartJustDocked then -- 453
			self:showMuteCaption("cartDock", 2) -- 456
		end -- 456
		if events.bottleLanded then -- 456
			local isBasin = (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 -- 459
			self:showMuteCaption(isBasin and "basinRing" or "brickClink", 2) -- 460
		end -- 460
		local ei = 0 -- 462
		do -- 462
			ei = 0 -- 463
			while ei < #events.rawEvents do -- 463
				local ev = events.rawEvents[ei + 1] -- 464
				if ev.name == "storyBeat" and ev.data.beat == "tower_door" then -- 464
					self:showMuteCaption("knockReply", 2) -- 466
				end -- 466
				ei = ei + 1 -- 463
			end -- 463
		end -- 463
	end -- 463
	if p.flash ~= "" and p.flash ~= self.lastFlashSeen then -- 463
		self.lastFlashSeen = p.flash -- 471
		if (string.find(p.flash, "枯枝", nil, true) or 0) - 1 >= 0 then -- 471
			self:showMuteCaption("twigSnap", 1.8) -- 473
		elseif (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 then -- 473
			self:showMuteCaption("basinRing", 1.8) -- 475
		elseif (string.find(p.flash, "砖", nil, true) or 0) - 1 >= 0 and key == "village" then -- 475
			self:showMuteCaption("brickClink", 1.8) -- 477
		end -- 477
	end -- 477
	local calmingNow = p.escort.state == "calming" -- 482
	if calmingNow and not self.lastEscortCalming then -- 482
		self:showMuteCaption("knockTwo", 2) -- 484
		self.triggeredBeats.calming_d04 = false -- 485
		self:triggerOnce("calming_d04", {"D04"}, true) -- 486
	end -- 486
	self.lastEscortCalming = calmingNow -- 488
	if key == "prologue" then -- 488
		if p.phase == "prologue-wake" then -- 488
			if p.introTick < 120 then -- 488
				self:triggerOnce("p0_wake_father", {"D30"}, true) -- 494
			else -- 494
				self:triggerOnce("p0_wake_mother", {"D31"}, true) -- 496
			end -- 496
		elseif p.phase == "prologue-shadow" then -- 496
			if p.introTick < 90 then -- 496
				self:triggerOnce("p0_shadow_call", {"D32"}, true) -- 500
			else -- 500
				self:triggerOnce("p0_shadow_raider", {"D33"}, true) -- 502
			end -- 502
		elseif p.phase == "prologue-escape" then -- 502
			self:triggerOnce("p0_shadow_raider", {"D33"}) -- 505
			self:triggerOnce("p0_escape_cry", {"D34"}) -- 506
		elseif p.phase == "prologue-hide" then -- 506
			self.queuedLines = {} -- 509
			if self.activeLine ~= nil and self.activeLine.id ~= "D34" then -- 509
				self:setActiveLine(nil) -- 511
			elseif self.activeLine ~= nil and self.activeLineT > 0.65 then -- 511
				self.activeLineT = 0.65 -- 513
			end -- 513
		elseif p.phase == "prologue-wait" then -- 513
			self:triggerOnce("p1_call", {"D35", "D36"}, true) -- 516
		elseif p.phase == "prologue-give" then -- 516
			self:triggerOnce("p2_give", {"D01", "D02", "D03"}, true) -- 519
		elseif p.phase == "prologue-follow" then -- 519
			if interactPressed and px >= ox + 420 and px <= ox + 560 and math.abs(p.player.y) < 20 then -- 519
				self:triggerOnce("p3_well", {"D21", "D22"}, true) -- 523
			end -- 523
			if interactPressed and px <= ox + 175 and math.abs(p.player.y) < 20 then -- 523
				self:triggerOnce("opt_pinwheel", {"OPT_PINWHEEL"}, true) -- 527
			end -- 527
		end -- 527
		return -- 530
	end -- 530
	if key == "s1-crossroad" then -- 530
		if px < ox + 260 then -- 530
			self:triggerOnce("s1_standoff", {"D23", "D24"}) -- 535
		elseif px >= ox + 380 and self.activeLine ~= nil and self.activeLine.id == "D23" then -- 535
			self:setActiveLine(nil) -- 538
			self.queuedLines = {} -- 539
		end -- 539
		if px >= ox + 920 then -- 539
			self:triggerOnce("s1_after_fight", {"D40", "D41"}) -- 542
		end -- 542
		return -- 544
	end -- 544
	if key == "s2-drygoods" then -- 544
		local boardOpen = false -- 548
		local bi = 0 -- 549
		do -- 549
			bi = 0 -- 550
			while bi < #p.boxes do -- 550
				if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then -- 550
					boardOpen = true -- 552
					break -- 553
				end -- 553
				bi = bi + 1 -- 550
			end -- 550
		end -- 550
		if not boardOpen and px >= ox + 290 and px <= ox + 520 then -- 550
			self:triggerOnce("s2_hint_board", {"D05"}) -- 557
		end -- 557
		if boardOpen and not self.lastS2BoardOpen then -- 557
			self:showMuteCaption("boardDrop", 2) -- 560
			self:triggerOnce("s2_board_drop", {"D42"}, true) -- 561
		end -- 561
		if boardOpen and interactPressed and px >= ox + 470 and px <= ox + 640 and math.abs(p.player.y) < 20 then -- 561
			self:triggerOnce("opt_shadowdisc", {"OPT_SHADOWDISC"}, true) -- 565
		end -- 565
		if interactPressed and px >= ox + 1280 and px <= ox + 1440 and math.abs(p.player.y) < 20 then -- 565
			self:triggerOnce("opt_needlebox", {"OPT_NEEDLEBOX"}, true) -- 569
		end -- 569
		self.lastS2BoardOpen = boardOpen -- 571
		return -- 572
	end -- 572
	if key == "s3-archway" then -- 572
		if px >= ox + 660 and p.partner.alive and math.abs(p.partner.x - px) <= 150 then -- 572
			self:triggerOnce("s3_rejoin", {"D06"}) -- 577
		end -- 577
		return -- 579
	end -- 579
	if key == "c1-yard" then -- 579
		if px >= ox + 220 and px <= ox + 640 then -- 579
			self:triggerOnce("c1_enter", {"C1A", "C1B"}) -- 584
		end -- 584
		local latchRaised = p.run.c1Latch == true -- 586
		if latchRaised and not self.lastC1LatchRaised then -- 586
			self:showMuteCaption("latchOpen", 2) -- 588
			self:triggerOnce("c1_latch", {"C1C"}, true) -- 589
		end -- 589
		self.lastC1LatchRaised = latchRaised -- 591
		return -- 592
	end -- 592
	if key == "c2-granary" then -- 592
		if not p.cartDocked and px >= ox + 260 then -- 592
			self:triggerOnce("c2_groove", {"D07", "D43"}) -- 597
		end -- 597
		if p.cartDocked and not self.lastCartDocked then -- 597
			self:showMuteCaption("latchOpen", 2) -- 600
			self:triggerOnce("c2_docked", {"D08"}, true) -- 601
		end -- 601
		self.lastCartDocked = p.cartDocked -- 603
		return -- 604
	end -- 604
	if key == "gate" then -- 604
		if p.phase == "gate-idle" then -- 604
			self.gateHoldCleared = false -- 609
			self:triggerOnce("g1_winch", {"D59", "D60"}) -- 611
		elseif p.phase == "gate-hold" then -- 611
			if not self.gateHoldCleared then -- 611
				self.gateHoldCleared = true -- 615
				self:setActiveLine(nil) -- 616
				self.queuedLines = {} -- 617
			end -- 617
			if p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp then -- 617
				self:triggerOnce("g2_wound", {"GATE_WOUND", "GATE_WOUND_XM", "GATE_WOUND_ZS"}, true) -- 620
			end -- 620
		elseif p.phase == "gate-send" then -- 620
			local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 624
			self:triggerOnce("g3_farewell", gateWounded and ({"D10", "GATE_SEND_CHILD_XM", "GATE_SEND_CHILD_ZS"}) or ({"D10", "D45"}), true) -- 625
		elseif p.phase == "gate-farewell" or p.phase == "gate-count" then -- 625
			if self.activeLine ~= nil then -- 625
				self:setActiveLine(nil) -- 633
				self.queuedLines = {} -- 634
			end -- 634
		elseif p.phase == "gate-wait" then -- 634
			self:triggerOnce("g4_reunion_call", {"D48", "D49"}, true) -- 637
		elseif p.phase == "gate-hand" then -- 637
			if self.activeLine ~= nil then -- 637
				self:setActiveLine(nil) -- 640
				self.queuedLines = {} -- 641
			end -- 641
		end -- 641
		return -- 644
	end -- 644
	if key == "gatepath" then -- 644
		self:triggerOnce("g06_north", {"G06A", "G06B"}) -- 648
		local carryingNow = p.phase == "gatepath-carry" or p.carryOn -- 649
		if carryingNow and not self.lastGatepathCarry then -- 649
			self:triggerOnce("g06_carry", {"G06C", "D51", "D52"}, true) -- 651
		end -- 651
		self.lastGatepathCarry = carryingNow -- 653
		return -- 654
	end -- 654
	if key == "escort1" then -- 654
		if px >= ox + 170 and px <= ox + 460 then -- 654
			self:triggerOnce("e1_start", {"E1A", "E1B"}) -- 660
		end -- 660
		return -- 662
	end -- 662
	if key == "escort2" then -- 662
		if px >= ox + 220 and px <= ox + 520 then -- 662
			self:triggerOnce("e2_granary", {"E2A", "E2B"}) -- 667
		end -- 667
		return -- 669
	end -- 669
	if key == "escort3" then -- 669
		if px >= ox + 440 and px <= ox + 710 then -- 669
			self:triggerOnce("e3_bench_rest", {"E3A", "E3B"}) -- 674
		end -- 674
		if events ~= nil and events.benchCrafted then -- 674
			local lineId = p.run.story.craftedWeapon == "lantern_gun" and "E3C_LANTERN" or "E3C" -- 677
			self:triggerOnce("e3_bench_crafted", {lineId}, true) -- 678
		end -- 678
		return -- 680
	end -- 680
	if key == "escort4" then -- 680
		if px >= ox + 190 and px <= ox + 460 then -- 680
			self:triggerOnce("e4_cliff", {"E4A", "E4B"}) -- 685
		end -- 685
		return -- 687
	end -- 687
	if key == "escort5" then -- 687
		if px >= ox + 180 and px <= ox + 420 then -- 687
			self:triggerOnce("e5_dawn", {"E5A", "E5B"}) -- 692
		end -- 692
		return -- 694
	end -- 694
	if key == "outside" then -- 694
		if not p.cartDocked and px >= ox + 170 and px <= ox + 280 then -- 694
			self:triggerOnce("o1_gate_silent", {"O1_GATE_SILENT"}) -- 700
		end -- 700
		local redClothBeat = events ~= nil and __TS__ArraySome( -- 702
			events.storyBeats, -- 702
			function(____, b) return b.beat == "red_cart_memory" end -- 702
		) -- 702
		if redClothBeat then -- 702
			self:triggerOnce("o2_red_cloth", {"O2_RED_CLOTH"}, true) -- 704
		end -- 704
		if px >= ox + 760 and px <= ox + 1020 then -- 704
			self:triggerOnce("o3_salt_wind", {"O3_WIND"}) -- 707
		end -- 707
		if interactPressed and px >= ox + 830 and px <= ox + 950 and math.abs(p.player.y) < 20 then -- 707
			self:triggerOnce("opt_shell", {"OPT_SHELL"}, true) -- 710
		end -- 710
		return -- 712
	end -- 712
	if key == "village" then -- 712
		if not p.passed and px >= ox + 170 and px <= ox + 420 then -- 712
			self:triggerOnce("v1_scav_motives", {"V1_SCAV"}) -- 718
		end -- 718
		if not p.passed and p.player.crouch and px >= ox + 296 and px <= ox + 420 then -- 718
			if not self.triggeredBeats.v2_undertable_fear then -- 718
				self:showMuteCaption("knockTwo", 1.8) -- 723
			end -- 723
			self:triggerOnce("v2_undertable_fear", {"V2_UNDERTABLE"}) -- 725
		end -- 725
		if p.passed and px >= ox + 550 and px <= ox + 690 then -- 725
			self:triggerOnce("v3_grate_ask", {"D27", "D28", "D29", "V3_DENIAL"}, true) -- 729
		end -- 729
		return -- 731
	end -- 731
	if key == "forest" then -- 731
		if px >= ox + 680 and px <= ox + 1080 then -- 731
			self:triggerOnce("f2_forest_lonely", {"F2_LONELY"}) -- 737
		end -- 737
		local waterBeat = events ~= nil and __TS__ArraySome( -- 740
			events.storyBeats, -- 740
			function(____, b) return b.beat == "water_lantern" end -- 740
		) -- 740
		if waterBeat or px >= ox + 1190 then -- 740
			self:triggerOnce("f4_creek_lamp", {"F4_CREEK"}) -- 742
		end -- 742
		if interactPressed and px >= ox + 300 and px <= ox + 400 and p.player.crouch then -- 742
			self:triggerOnce("opt_hollow", {"OPT_HOLLOW"}, true) -- 745
		end -- 745
		return -- 747
	end -- 747
	if key == "tower" then -- 747
		if p.phase == "tower-wait" and interactPressed and px >= ox + 300 and px <= ox + 385 then -- 747
			self:triggerOnce("opt_lantern", {"OPT_LANTERN"}, true) -- 753
		elseif p.phase == "tower-enter" then -- 753
			self:triggerOnce("t2_knock", {"D14", "D15"}, true) -- 756
		elseif p.phase == "tower-desk" then -- 756
			if p.storyRoute == "soldier" then -- 756
				self:triggerOnce("t3_soldier_talk", { -- 759
					"D53", -- 759
					"D54", -- 759
					"D16", -- 759
					"D17", -- 759
					"D63", -- 759
					"D64" -- 759
				}) -- 759
			else -- 759
				self:triggerOnce("t3_child_talk", {"D16", "D17", "D63", "D64"}) -- 762
			end -- 762
		elseif p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 then -- 762
			self:triggerOnce("t3_reunion_end", {"D55", "D56", "D65"}, true) -- 766
		end -- 766
	end -- 766
end -- 445
function NarrativeRenderer.prototype.speakerWorldX(self, p, line) -- 771
	local sp = speakerIdOf(line) -- 772
	if sp == "zhoushu" then -- 772
		if not p.childMode then -- 772
			return p.player.x -- 774
		end -- 774
		return p.partner.alive and p.partner.x or nil -- 775
	end -- 775
	if sp == "xiaoman" then -- 775
		if p.childMode then -- 775
			return p.player.x -- 778
		end -- 778
		if p.carryOn then -- 778
			return p.player.x -- 779
		end -- 779
		return p.partner.alive and p.partner.x or p.player.x -- 780
	end -- 780
	if sp == "raider" then -- 780
		local bestX -- 783
		local bestDist = 1000000000 -- 784
		local i = 0 -- 785
		do -- 785
			i = 0 -- 786
			while i < #p.enemies do -- 786
				local e = p.enemies[i + 1] -- 787
				if e.alive then -- 787
					local d = math.abs(e.x - p.player.x) -- 789
					if d < bestDist then -- 789
						bestDist = d -- 791
						bestX = e.x -- 792
					end -- 792
				end -- 792
				i = i + 1 -- 786
			end -- 786
		end -- 786
		return bestX -- 796
	end -- 796
	if sp == "scavenger" then -- 796
		return p.scavX > 0 and p.scavX or p.ox + 520 -- 799
	end -- 799
	if sp == "guard" then -- 799
		return p.ox + 600 -- 802
	end -- 802
	return nil -- 804
end -- 771
function NarrativeRenderer.prototype.update(self, dt, p, events, interactPressed, audio) -- 807
	if interactPressed == nil then -- 807
		interactPressed = false -- 807
	end -- 807
	self.time = self.time + dt -- 808
	if self.lastRoomKey ~= p.room.key then -- 808
		self:onEnterRoom(p.room.key) -- 810
	end -- 810
	if self.muteCaptionT > 0 then -- 810
		self.muteCaptionT = math.max(0, self.muteCaptionT - dt) -- 813
	end -- 813
	local hadActiveLine = self.activeLine ~= nil -- 815
	if self.activeLine ~= nil then -- 815
		self.activeLineElapsed = self.activeLineElapsed + dt -- 817
		self.activeLineT = self.activeLineT - dt -- 818
		if self.activeLineT <= 0 then -- 818
			local next = table.remove(self.queuedLines, 1) -- 820
			self:setActiveLine(next) -- 821
		end -- 821
	end -- 821
	self:stepScriptedBeats(p, events, interactPressed) -- 824
	if p.room.key == "tower" and p.phase == "tower-desk" and not p.towerHanded then -- 824
		local deskTalkStarted = self.triggeredBeats.t3_child_talk == true or self.triggeredBeats.t3_soldier_talk == true -- 828
		if deskTalkStarted and hadActiveLine and self.activeLine == nil and #self.queuedLines == 0 and not self.towerDeskTalkFinished then -- 828
			self.towerDeskTalkFinished = true -- 830
			self.guideChangeT = 0.45 -- 831
		end -- 831
	else -- 831
		self.towerDeskTalkFinished = false -- 834
	end -- 834
	if audio ~= nil and self.activeLine ~= nil and self.activeLineSeq ~= self.lastCuedSeq then -- 834
		self.lastCuedSeq = self.activeLineSeq -- 839
		if self.activeLine.voiced ~= true then -- 839
			audio:playDialogueCue( -- 841
				speakerIdOf(self.activeLine), -- 842
				self:speakerWorldX(p, self.activeLine), -- 843
				self.activeLine.urgent == true -- 844
			) -- 844
		end -- 844
	end -- 844
	local wantCinema = p.room.key == "prologue" and p.phase == "prologue-give" or p.room.key == "gate" and (p.phase == "gate-farewell" or p.phase == "gate-count" or p.phase == "gate-wait" or p.phase == "gate-hand") or p.reloadOpen or p.room.key == "tower" and (p.phase == "tower-knock" or p.phase == "tower-given" or p.phase == "tower-end") or p.room.key == "museum" -- 850
	local target = wantCinema and 1 or 0 -- 856
	self.letterbox = self.letterbox + (target - self.letterbox) * math.min(1, dt * 4.5) -- 857
	if p.room.key == "tower" and p.phase ~= "tower-wait" then -- 857
		self.bannerT = 0 -- 861
	end -- 861
	if p.room.key == "prologue" then -- 861
		if self.lastProloguePhase == "prologue-give" and p.phase == "prologue-follow" then -- 861
			self.notePeekT = 2.8 -- 866
		end -- 866
		self.lastProloguePhase = p.phase -- 868
	end -- 868
	if self.notePeekT > 0 then -- 868
		self.notePeekT = math.max(0, self.notePeekT - dt) -- 871
	end -- 871
	if self.bannerT > 0 then -- 871
		self.bannerT = math.max(0, self.bannerT - dt) -- 874
	end -- 874
	if self.wipeT > 0 then -- 874
		self.wipeT = math.max(0, self.wipeT - dt * 2.4) -- 877
	end -- 877
	if self.guideChangeT > 0 then -- 877
		self.guideChangeT = math.max(0, self.guideChangeT - dt) -- 880
	end -- 880
	if self.roleSwitchT > 0 then -- 880
		self.roleSwitchT = math.max(0, self.roleSwitchT - dt) -- 883
	end -- 883
end -- 807
function NarrativeRenderer.prototype.draw(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, cam, uiScale, worldPromptActive, in3D, hasRouteTrackTop, precomputedGuide) -- 887
	if assistHintsEnabled == nil then -- 887
		assistHintsEnabled = true -- 896
	end -- 896
	if inputMode == nil then -- 896
		inputMode = "kbm" -- 897
	end -- 897
	if gamepadLayout == nil then -- 897
		gamepadLayout = "xbox" -- 898
	end -- 898
	if safe == nil then -- 898
		safe = ZERO_SAFE_INSETS -- 899
	end -- 899
	if uiScale == nil then -- 899
		uiScale = 1 -- 901
	end -- 901
	if worldPromptActive == nil then -- 901
		worldPromptActive = false -- 902
	end -- 902
	if in3D == nil then -- 902
		in3D = false -- 903
	end -- 903
	if hasRouteTrackTop == nil then -- 903
		hasRouteTrackTop = false -- 904
	end -- 904
	if self.letterbox > 0.01 then -- 904
		local barH = math.floor(70 * self.letterbox + 0.5) -- 909
		uiDraw:drawRect( -- 910
			Rect(0, h - barH, w, barH), -- 910
			Color(8, 10, 16, 242) -- 910
		) -- 910
		uiDraw:drawRect( -- 911
			Rect(0, 0, w, barH), -- 911
			Color(8, 10, 16, 242) -- 911
		) -- 911
		uiInkDraw:drawSegment( -- 912
			Vec2(0, h - barH), -- 912
			Vec2(w, h - barH), -- 912
			0.7, -- 912
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 912
		) -- 912
		uiInkDraw:drawSegment( -- 913
			Vec2(0, barH), -- 913
			Vec2(w, barH), -- 913
			0.7, -- 913
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 913
		) -- 913
	end -- 913
	if not in3D and p.room.key == "gate" and p.phase == "gate-count" then -- 913
		self:drawGateCountOverlay( -- 918
			uiDraw, -- 918
			uiInkDraw, -- 918
			art, -- 918
			texts, -- 918
			p, -- 918
			w, -- 918
			h -- 918
		) -- 918
	end -- 918
	local showRegistry = not in3D and p.room.key == "tower" and (p.phase == "tower-end" or p.phase == "tower-given" and p.phaseTick >= 120) -- 922
	if showRegistry then -- 922
		self:drawTowerRegistryCard( -- 924
			uiDraw, -- 924
			uiInkDraw, -- 924
			uiGlow, -- 924
			art, -- 924
			texts, -- 924
			p, -- 924
			w, -- 924
			h, -- 924
			assistHintsEnabled, -- 924
			inputMode, -- 924
			gamepadLayout -- 924
		) -- 924
	end -- 924
	if not p.paused and not showRegistry then -- 924
		if cam ~= nil and self.letterbox < 0.35 then -- 924
			self:drawDiscoveryMarkers( -- 930
				uiDraw, -- 930
				uiInkDraw, -- 930
				uiGlow, -- 930
				art, -- 930
				texts, -- 930
				p, -- 930
				cam, -- 930
				uiScale, -- 930
				assistHintsEnabled, -- 930
				inputMode, -- 930
				gamepadLayout, -- 930
				w, -- 930
				h, -- 930
				safe -- 930
			) -- 930
		end -- 930
		self:drawGuidanceStrip( -- 932
			uiDraw, -- 932
			uiInkDraw, -- 932
			uiGlow, -- 932
			art, -- 932
			texts, -- 932
			p, -- 932
			w, -- 932
			h, -- 932
			assistHintsEnabled, -- 932
			inputMode, -- 932
			gamepadLayout, -- 932
			safe, -- 932
			hasRouteTrackTop, -- 932
			precomputedGuide -- 932
		) -- 932
		self:drawDialogueStrip( -- 933
			uiDraw, -- 933
			uiInkDraw, -- 933
			uiGlow, -- 933
			art, -- 933
			texts, -- 933
			p, -- 933
			w, -- 933
			h, -- 933
			inputMode, -- 933
			safe, -- 933
			cam, -- 933
			uiScale, -- 933
			worldPromptActive -- 933
		) -- 933
		if self.notePeekT > 0 and p.room.key == "prologue" and p.phase == "prologue-follow" then -- 933
			self:drawNeedleNotePeek( -- 935
				uiDraw, -- 935
				uiInkDraw, -- 935
				art, -- 935
				texts, -- 935
				w, -- 935
				h, -- 935
				safe -- 935
			) -- 935
		end -- 935
	end -- 935
	if self.bannerT > 0 and not p.paused then -- 935
		self:drawAreaBanner( -- 941
			uiDraw, -- 941
			uiInkDraw, -- 941
			art, -- 941
			texts, -- 941
			p.room.key, -- 941
			w, -- 941
			h -- 941
		) -- 941
	end -- 941
	if self.wipeT > 0.01 then -- 941
		local k = math.min(1, self.wipeT * (in3D and 0.95 or 1.15)) -- 946
		local a = math.floor((in3D and 196 or 255) * k * k + 0.5) -- 947
		uiDraw:drawRect( -- 948
			Rect(0, 0, w, h), -- 948
			Color(9, 11, 17, a) -- 948
		) -- 948
		if not in3D then -- 948
			art:tryPlace( -- 950
				"ink_petal_mist", -- 950
				"wipe_mist", -- 950
				w * 0.5, -- 950
				h * 0.5, -- 950
				w * 0.65, -- 950
				h * 0.65, -- 950
				{ -- 950
					color = toColor(PALETTE.inkMist), -- 951
					opacity = 0.2 * self.wipeT, -- 951
					layer = 5 -- 951
				} -- 951
			) -- 951
		end -- 951
	end -- 951
end -- 887
function NarrativeRenderer.prototype.drawCutsceneDialogue(self, uiDraw, uiInkDraw, art, texts, p, w, h, safe, uiGlow) -- 962
	if safe == nil then -- 962
		safe = ZERO_SAFE_INSETS -- 970
	end -- 970
	if p.paused then -- 970
		return -- 974
	end -- 974
	local key = p.room.key -- 976
	local allowDialogue = key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide" and self.activeLine ~= nil and self.activeLine.id == "D34" or p.phase == "prologue-give") or key == "gate" and p.phase == "gate-wait" or key == "tower" and p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 -- 977
	local cx = w * 0.5 -- 987
	local cy = (key == "gate" and p.phase == "gate-wait" and 78 or 54) + safe.bottom * 0.5 -- 988
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 988
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 991
		local capY = cy + 52 -- 992
		drawSilkVeil( -- 993
			uiDraw, -- 993
			art, -- 993
			"cut_mute_veil", -- 993
			cx, -- 993
			capY, -- 993
			172, -- 993
			26, -- 993
			PALETTE.inkWarm, -- 993
			0.76 * capAlpha, -- 993
			0 -- 993
		) -- 993
		texts:put( -- 994
			"xs", -- 994
			self.muteCaption, -- 994
			cx, -- 994
			capY, -- 994
			toColor(PALETTE.amberCore), -- 994
			0.5, -- 994
			0.5, -- 994
			"Center", -- 994
			1.4, -- 994
			0.94 * capAlpha, -- 994
			0.08 -- 994
		) -- 994
	end -- 994
	if not allowDialogue or self.activeLine == nil then -- 994
		return -- 998
	end -- 998
	self.lastRenderMode = "cinematic" -- 1000
	local sp = speakerIdOf(self.activeLine) -- 1001
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1002
	____exports.drawCinematicDialoguePanel( -- 1003
		uiDraw, -- 1003
		uiInkDraw, -- 1003
		uiGlow, -- 1003
		art, -- 1003
		texts, -- 1003
		{ -- 1003
			speaker = sp, -- 1004
			who = self.activeLine.who, -- 1005
			text = self.activeLine.text, -- 1006
			urgent = self.activeLine.urgent == true, -- 1007
			alpha = fadeOut, -- 1008
			elapsed = self.activeLineElapsed, -- 1009
			cx = cx, -- 1010
			cy = cy, -- 1011
			maxW = w - 56 - safe.left - safe.right, -- 1012
			slotPrefix = "cut_dlg", -- 1013
			pulsePhase = self.time -- 1014
		} -- 1014
	) -- 1014
end -- 962
function NarrativeRenderer.prototype.isCombatNoiseFlash(self, fl) -- 1019
	return fl == "命中" or fl == "打空" or fl == "翻滚" or fl == "翻滚结束" or (string.find(fl, "敌兵出现", nil, true) or 0) - 1 == 0 or (string.find(fl, "盾面挡下", nil, true) or 0) - 1 == 0 -- 1020
end -- 1019
function NarrativeRenderer.prototype.isKeyHintSegment(self, seg) -- 1028
	return (string.find(seg, "按 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "点 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Shift", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Ctrl", nil, true) or 0) - 1 >= 0 or (string.find(seg, "A/D", nil, true) or 0) - 1 >= 0 or (string.find(seg, "限时", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 再玩", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拉开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 敲", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 递", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 送", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 交", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拿", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 选", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 1", nil, true) or 0) - 1 >= 0 -- 1029
end -- 1028
function NarrativeRenderer.prototype.stripKeyHintClause(self, fl) -- 1051
	if not self:isKeyHintSegment(fl) then -- 1051
		return fl -- 1053
	end -- 1053
	local parts = __TS__StringSplit(fl, " · ") -- 1055
	if #parts <= 1 then -- 1055
		return "" -- 1057
	end -- 1057
	local kept = {} -- 1059
	local i = 0 -- 1060
	do -- 1060
		i = 0 -- 1061
		while i < #parts do -- 1061
			local seg = __TS__StringTrim(parts[i + 1]) -- 1062
			if seg ~= "" and not self:isKeyHintSegment(seg) then -- 1062
				kept[#kept + 1] = seg -- 1064
			end -- 1064
			i = i + 1 -- 1061
		end -- 1061
	end -- 1061
	return table.concat(kept, " · ") -- 1067
end -- 1051
function NarrativeRenderer.prototype.splitInlineKeySegments(self, text) -- 1070
	local out = {} -- 1071
	local cursor = 0 -- 1072
	while cursor < #text do -- 1072
		local lb = (string.find( -- 1074
			text, -- 1074
			"[", -- 1074
			math.max(cursor + 1, 1), -- 1074
			true -- 1074
		) or 0) - 1 -- 1074
		if lb < 0 then -- 1074
			out[#out + 1] = { -- 1076
				isKey = false, -- 1076
				value = __TS__StringSlice(text, cursor) -- 1076
			} -- 1076
			break -- 1077
		end -- 1077
		local rb = (string.find( -- 1079
			text, -- 1079
			"]", -- 1079
			math.max(lb + 1 + 1, 1), -- 1079
			true -- 1079
		) or 0) - 1 -- 1079
		if rb < 0 or rb - lb - 1 <= 0 or rb - lb - 1 > 16 then -- 1079
			out[#out + 1] = { -- 1081
				isKey = false, -- 1081
				value = __TS__StringSlice(text, cursor) -- 1081
			} -- 1081
			break -- 1082
		end -- 1082
		if lb > cursor then -- 1082
			out[#out + 1] = { -- 1085
				isKey = false, -- 1085
				value = __TS__StringSlice(text, cursor, lb) -- 1085
			} -- 1085
		end -- 1085
		out[#out + 1] = { -- 1087
			isKey = true, -- 1087
			value = __TS__StringSlice(text, lb + 1, rb) -- 1087
		} -- 1087
		cursor = rb + 1 -- 1088
	end -- 1088
	return out -- 1090
end -- 1070
function NarrativeRenderer.prototype.measureInlineSegments(self, segs, fontSize) -- 1093
	local total = 0 -- 1094
	local i = 0 -- 1095
	do -- 1095
		i = 0 -- 1096
		while i < #segs do -- 1096
			local seg = segs[i + 1] -- 1097
			if seg.isKey then -- 1097
				total = total + (math.max( -- 1099
					24, -- 1099
					visualTextWidth(seg.value, 14) + 14 -- 1099
				) + 6) -- 1099
			else -- 1099
				total = total + visualTextWidth(seg.value, fontSize) -- 1101
			end -- 1101
			i = i + 1 -- 1096
		end -- 1096
	end -- 1096
	return total -- 1104
end -- 1093
function NarrativeRenderer.prototype.drawInlineSegments(self, uiInkDraw, texts, segs, startX, cy, bucket, fontSize, accent, textCol, alpha, urgent) -- 1107
	local x = startX -- 1120
	local i = 0 -- 1121
	do -- 1121
		i = 0 -- 1122
		while i < #segs do -- 1122
			local seg = segs[i + 1] -- 1123
			if seg.isKey then -- 1123
				local kw = math.max( -- 1125
					24, -- 1125
					visualTextWidth(seg.value, 14) + 14 -- 1125
				) -- 1125
				drawSilkKeycap( -- 1126
					uiInkDraw, -- 1126
					texts, -- 1126
					x + 3, -- 1126
					cy - 10, -- 1126
					kw, -- 1126
					20, -- 1126
					seg.value, -- 1126
					accent, -- 1126
					alpha, -- 1126
					urgent -- 1126
				) -- 1126
				x = x + (kw + 6) -- 1127
			elseif seg.value ~= "" then -- 1127
				texts:put( -- 1129
					bucket, -- 1129
					seg.value, -- 1129
					x, -- 1129
					cy, -- 1129
					toColor(textCol), -- 1129
					0, -- 1129
					0.5, -- 1129
					"Left", -- 1129
					0.4, -- 1129
					0.98 * alpha, -- 1129
					0.12 -- 1129
				) -- 1129
				x = x + visualTextWidth(seg.value, fontSize) -- 1130
			end -- 1130
			i = i + 1 -- 1122
		end -- 1122
	end -- 1122
end -- 1107
function NarrativeRenderer.prototype.drawPrologueEscapeGuide(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe, guide) -- 1136
	self:drawGuidanceStrip( -- 1150
		uiDraw, -- 1150
		uiInkDraw, -- 1150
		uiGlow, -- 1150
		art, -- 1150
		texts, -- 1150
		p, -- 1150
		w, -- 1150
		h, -- 1150
		true, -- 1150
		inputMode, -- 1150
		gamepadLayout, -- 1150
		safe, -- 1150
		false, -- 1150
		guide, -- 1150
		true -- 1150
	) -- 1150
end -- 1136
function NarrativeRenderer.prototype.drawGuidanceStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, hasRouteTrackTop, precomputedGuide, ignoreLetterbox) -- 1160
	if hasRouteTrackTop == nil then -- 1160
		hasRouteTrackTop = false -- 1173
	end -- 1173
	if ignoreLetterbox == nil then -- 1173
		ignoreLetterbox = false -- 1175
	end -- 1175
	if not ignoreLetterbox and self.letterbox > 0.45 then -- 1175
		return -- 1178
	end -- 1178
	if p.craftBench.active or p.reloadOpen and p.room.key ~= "tutorial" then -- 1178
		return -- 1181
	end -- 1181
	local rawGuide = self:resolveGuideWithFlash(p, assistHintsEnabled, precomputedGuide) -- 1183
	local guide = p.room.key == "tower" and p.phase == "tower-desk" and self.towerDeskTalkFinished and __TS__ObjectAssign({}, rawGuide, {urgent = true}) or rawGuide -- 1184
	if guide.headline == "" then -- 1184
		return -- 1188
	end -- 1188
	local text = assistHintsEnabled and getActiveTarget():adaptHintSentence(guide.headline, inputMode, gamepadLayout) or guide.headline -- 1190
	local hasGateTopHud = p.room.key == "gate" and (p.phase == "gate-idle" or p.phase == "gate-hold" or p.phase == "gate-wait" or p.phase == "gate-hand") -- 1194
	local hasTalentTopHud = #p:getStoryTalentOffers() > 0 and not p.craftBench.active and not p.reloadOpen -- 1195
	if hasTalentTopHud and not guide.urgent then -- 1195
		return -- 1197
	end -- 1197
	local cx = w * 0.5 -- 1200
	local topOffset = hasGateTopHud and 114 or (hasRouteTrackTop and 74 or 46) -- 1201
	local alpha = self.bannerT > 1.8 and not guide.urgent and 0.58 or 0.96 -- 1202
	if not assistHintsEnabled then -- 1202
		local cy = h - topOffset - safe.top -- 1206
		local hasCue = guide.cue ~= "" -- 1207
		local textW = visualTextWidth(text, 15) -- 1208
		local contentW = textW + (hasCue and 36 or 0) -- 1209
		local stripW = math.min( -- 1210
			w - 360 - safe.left - safe.right, -- 1210
			math.max(240, contentW + 76) -- 1210
		) -- 1210
		drawSilkVeil( -- 1211
			uiDraw, -- 1211
			art, -- 1211
			"guide_top_veil", -- 1211
			cx, -- 1211
			cy, -- 1211
			stripW, -- 1211
			30, -- 1211
			guide.urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 1211
			0.68 * alpha, -- 1211
			-1 -- 1211
		) -- 1211
		drawHairline( -- 1212
			uiInkDraw, -- 1212
			art, -- 1212
			"guide_top_line", -- 1212
			cx, -- 1212
			cy + 13, -- 1212
			stripW * 0.56, -- 1212
			guide.urgent and PALETTE.rouge or PALETTE.silkDim, -- 1212
			(guide.urgent and 0.64 or 0.34) * alpha, -- 1212
			false, -- 1212
			2 -- 1212
		) -- 1212
		if hasCue then -- 1212
			local startX = cx - contentW * 0.5 -- 1214
			local cueCol = guide.urgent and PALETTE.rouge or (p.childMode and PALETTE.amber or PALETTE.cyan) -- 1215
			drawBlossomDot( -- 1216
				uiInkDraw, -- 1216
				art, -- 1216
				"guide_cue_dot", -- 1216
				startX + 4, -- 1216
				cy, -- 1216
				8, -- 1216
				cueCol, -- 1216
				0.88 * alpha, -- 1216
				4 -- 1216
			) -- 1216
			texts:put( -- 1217
				"xs", -- 1217
				guide.cue, -- 1217
				startX + 18, -- 1217
				cy, -- 1217
				toColor(guide.urgent and PALETTE.crimsonCore or cueCol), -- 1217
				0.5, -- 1217
				0.5, -- 1217
				"Center", -- 1217
				0, -- 1217
				0.94 * alpha, -- 1217
				0.08 -- 1217
			) -- 1217
			uiInkDraw:drawSegment( -- 1218
				Vec2(startX + 29, cy - 6), -- 1218
				Vec2(startX + 29, cy + 6), -- 1218
				0.65, -- 1218
				toColor(PALETTE.silkDim, 95 * alpha) -- 1218
			) -- 1218
			texts:put( -- 1219
				"xs", -- 1219
				text, -- 1219
				startX + 36, -- 1219
				cy, -- 1219
				toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1219
				0, -- 1219
				0.5, -- 1219
				"Left", -- 1219
				0.6, -- 1219
				0.94 * alpha, -- 1219
				0.08 -- 1219
			) -- 1219
		else -- 1219
			texts:put( -- 1221
				"xs", -- 1221
				text, -- 1221
				cx, -- 1221
				cy, -- 1221
				toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1221
				0.5, -- 1221
				0.5, -- 1221
				"Center", -- 1221
				0.6, -- 1221
				0.92 * alpha, -- 1221
				0.08 -- 1221
			) -- 1221
		end -- 1221
		return -- 1223
	end -- 1223
	if text ~= self.lastGuideText then -- 1223
		if self.lastGuideText ~= "" then -- 1223
			self.guideChangeT = 0.45 -- 1229
		end -- 1229
		self.lastGuideText = text -- 1231
	end -- 1231
	if self.lastActorRole ~= "" and self.lastActorRole ~= guide.actorRole then -- 1231
		self.roleSwitchT = 1.4 -- 1234
	end -- 1234
	self.lastActorRole = guide.actorRole -- 1236
	local changePop = self.guideChangeT > 0 and math.sin(self.guideChangeT / 0.45 * math.pi) or 0 -- 1238
	local cy = h - topOffset - safe.top - changePop * 3.5 -- 1239
	local isChild = guide.actorRole == "xiaoman" -- 1241
	local roleLabel = isChild and "满 · 小满" or "戍 · 周戍" -- 1242
	local roleAccent = isChild and PALETTE.amber or PALETTE.cyan -- 1243
	local cardAccent = guide.urgent and PALETTE.rouge or roleAccent -- 1244
	local roleW = 84 -- 1245
	local cueW = guide.cue ~= "" and 30 or 0 -- 1246
	local hasSteps = guide.stepProgress ~= nil and guide.stepProgress.total > 1 -- 1247
	local stepCount = hasSteps and math.min(6, guide.stepProgress.total) or 0 -- 1248
	local stepW = hasSteps and stepCount * 12 + 38 or 0 -- 1249
	local maxCardW = math.max(360, w - 410 - safe.left - safe.right) -- 1251
	local segs = self:splitInlineKeySegments(text) -- 1252
	local bucket = "sm" -- 1253
	local fontSize = 18 -- 1254
	local textW = self:measureInlineSegments(segs, fontSize) -- 1255
	local chromeW = 16 + roleW + 10 + cueW + (hasSteps and stepW + 14 or 0) + 18 -- 1256
	if chromeW + textW > maxCardW then -- 1256
		bucket = "xs" -- 1258
		fontSize = 15 -- 1259
		textW = self:measureInlineSegments(segs, fontSize) -- 1260
	end -- 1260
	local cardW = math.min( -- 1262
		maxCardW, -- 1262
		math.max(310, chromeW + textW) -- 1262
	) -- 1262
	local cardH = 40 -- 1263
	local leftX = cx - cardW * 0.5 -- 1264
	local botY = cy - cardH * 0.5 -- 1265
	local fillCol = guide.urgent and Color( -- 1268
		36, -- 1269
		16, -- 1269
		20, -- 1269
		math.floor(234 * alpha + 0.5) -- 1269
	) or Color( -- 1269
		12, -- 1270
		16, -- 1270
		24, -- 1270
		math.floor(226 * alpha + 0.5) -- 1270
	) -- 1270
	local borderCol = toColor(cardAccent, (guide.urgent and 215 or 155) * alpha) -- 1271
	uiDraw:drawRect( -- 1272
		Rect(leftX, botY, cardW, cardH), -- 1272
		fillCol, -- 1272
		1, -- 1272
		borderCol -- 1272
	) -- 1272
	uiInkDraw:drawSegment( -- 1273
		Vec2(leftX + 6, botY + cardH - 1), -- 1273
		Vec2(leftX + cardW - 6, botY + cardH - 1), -- 1273
		0.9, -- 1273
		toColor(PALETTE.moonPale, 70 * alpha) -- 1273
	) -- 1273
	uiDraw:drawRect( -- 1276
		Rect(leftX, botY, 3.5, cardH), -- 1276
		toColor(cardAccent, 242 * alpha) -- 1276
	) -- 1276
	if changePop > 0.02 then -- 1276
		fillRadialGlow( -- 1278
			uiGlow, -- 1278
			leftX + 24, -- 1278
			cy, -- 1278
			56, -- 1278
			24, -- 1278
			toColor(cardAccent, 115 * changePop * alpha), -- 1278
			Color(cardAccent.r, cardAccent.g, cardAccent.b, 0), -- 1278
			12 -- 1278
		) -- 1278
	end -- 1278
	local cursorX = leftX + 12 -- 1282
	local switchPulse = self.roleSwitchT > 0 and 0.5 + 0.5 * math.sin(self.time * 10.5) or 0 -- 1283
	local roleBoxH = 24 -- 1284
	local roleBoxY = cy - roleBoxH * 0.5 -- 1285
	local roleBg = self.roleSwitchT > 0 and toColor(roleAccent, (92 + 68 * switchPulse) * alpha) or Color( -- 1286
		20, -- 1288
		26, -- 1288
		36, -- 1288
		math.floor(218 * alpha + 0.5) -- 1288
	) -- 1288
	uiDraw:drawRect( -- 1289
		Rect(cursorX, roleBoxY, roleW, roleBoxH), -- 1289
		roleBg, -- 1289
		self.roleSwitchT > 0 and 1.5 or 0.9, -- 1289
		toColor(roleAccent, (self.roleSwitchT > 0 and 250 or 195) * alpha) -- 1289
	) -- 1289
	if self.roleSwitchT > 0 then -- 1289
		fillRadialGlow( -- 1291
			uiGlow, -- 1291
			cursorX + roleW * 0.5, -- 1291
			cy, -- 1291
			52, -- 1291
			22, -- 1291
			toColor(roleAccent, 95 * switchPulse * alpha), -- 1291
			Color(roleAccent.r, roleAccent.g, roleAccent.b, 0), -- 1291
			12 -- 1291
		) -- 1291
	end -- 1291
	texts:put( -- 1293
		"xs", -- 1293
		roleLabel, -- 1293
		cursorX + roleW * 0.5, -- 1293
		cy, -- 1293
		toColor(isChild and PALETTE.amberCore or PALETTE.cyanCore), -- 1293
		0.5, -- 1293
		0.5, -- 1293
		"Center", -- 1293
		0.6, -- 1293
		0.98 * alpha, -- 1293
		0.08 -- 1293
	) -- 1293
	cursorX = cursorX + (roleW + 10) -- 1294
	if guide.cue ~= "" then -- 1294
		drawDiamond( -- 1298
			uiInkDraw, -- 1298
			cursorX + 9, -- 1298
			cy, -- 1298
			9.5, -- 1298
			9.5, -- 1298
			Color( -- 1298
				16, -- 1298
				20, -- 1298
				30, -- 1298
				math.floor(215 * alpha + 0.5) -- 1298
			), -- 1298
			1, -- 1298
			toColor(cardAccent, 210 * alpha) -- 1298
		) -- 1298
		texts:put( -- 1299
			"xs", -- 1299
			guide.cue, -- 1299
			cursorX + 9, -- 1299
			cy, -- 1299
			toColor(guide.urgent and PALETTE.crimsonCore or cardAccent), -- 1299
			0.5, -- 1299
			0.5, -- 1299
			"Center", -- 1299
			0, -- 1299
			0.98 * alpha, -- 1299
			0.08 -- 1299
		) -- 1299
		cursorX = cursorX + cueW -- 1300
	end -- 1300
	local textCol = guide.urgent and PALETTE.crimsonCore or PALETTE.textBright -- 1304
	self:drawInlineSegments( -- 1305
		uiInkDraw, -- 1305
		texts, -- 1305
		segs, -- 1305
		cursorX, -- 1305
		cy, -- 1305
		bucket, -- 1305
		fontSize, -- 1305
		cardAccent, -- 1305
		textCol, -- 1305
		alpha, -- 1305
		guide.urgent -- 1305
	) -- 1305
	if hasSteps and guide.stepProgress ~= nil then -- 1305
		local sp = guide.stepProgress -- 1309
		local rightEnd = leftX + cardW - 12 -- 1310
		local stepStr = (tostring(sp.current) .. "/") .. tostring(sp.total) -- 1311
		texts:put( -- 1312
			"xs", -- 1312
			stepStr, -- 1312
			rightEnd, -- 1312
			cy, -- 1312
			toColor(cardAccent), -- 1312
			1, -- 1312
			0.5, -- 1312
			"Right", -- 1312
			0.4, -- 1312
			0.92 * alpha, -- 1312
			0.08 -- 1312
		) -- 1312
		local dotsRight = rightEnd - 28 -- 1313
		local k = 0 -- 1314
		do -- 1314
			k = 0 -- 1315
			while k < stepCount do -- 1315
				local dx = dotsRight - (stepCount - 1 - k) * 12 -- 1316
				local filled = k < sp.current -- 1317
				local current = k == sp.current - 1 -- 1318
				if filled then -- 1318
					drawDiamond( -- 1320
						uiInkDraw, -- 1320
						dx, -- 1320
						cy, -- 1320
						current and 4.2 or 3.4, -- 1320
						current and 4.2 or 3.4, -- 1320
						toColor(cardAccent, 240 * alpha) -- 1320
					) -- 1320
				else -- 1320
					drawDiamond( -- 1322
						uiInkDraw, -- 1322
						dx, -- 1322
						cy, -- 1322
						3.2, -- 1322
						3.2, -- 1322
						Color(0, 0, 0, 0), -- 1322
						0.9, -- 1322
						toColor(PALETTE.silkDim, 145 * alpha) -- 1322
					) -- 1322
				end -- 1322
				k = k + 1 -- 1315
			end -- 1315
		end -- 1315
	end -- 1315
end -- 1160
function NarrativeRenderer.prototype.resolveSpeakerAnchor(self, p, sp) -- 1329
	if sp == "zhoushu" then -- 1329
		if not p.childMode then -- 1329
			return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1332
		end -- 1332
		if p.partner.alive then -- 1332
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 24, depth = p.partner.depth} -- 1335
		end -- 1335
		return nil -- 1337
	end -- 1337
	if sp == "xiaoman" then -- 1337
		if p.childMode then -- 1337
			return {x = p.player.x, y = p.player.y + p.player.h + 22, depth = p.player.depth} -- 1341
		end -- 1341
		if p.carryOn then -- 1341
			return {x = p.player.x - p.player.facing * 10, y = p.player.y + p.player.h + 30, depth = p.player.depth} -- 1344
		end -- 1344
		if p.partner.alive then -- 1344
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 22, depth = p.partner.depth} -- 1351
		end -- 1351
		return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1353
	end -- 1353
	if sp == "raider" then -- 1353
		local best -- 1356
		local bestDist = 1000000000 -- 1357
		local i = 0 -- 1358
		do -- 1358
			i = 0 -- 1359
			while i < #p.enemies do -- 1359
				local e = p.enemies[i + 1] -- 1360
				if e.alive then -- 1360
					local d = math.abs(e.x - p.player.x) -- 1362
					if d < bestDist then -- 1362
						bestDist = d -- 1364
						best = {x = e.x, y = e.y + e.h + 22, depth = e.depth or 0} -- 1365
					end -- 1365
				end -- 1365
				i = i + 1 -- 1359
			end -- 1359
		end -- 1359
		return best -- 1369
	end -- 1369
	if sp == "scavenger" then -- 1369
		local sx = p.scavX > 0 and p.scavX or p.ox + 520 -- 1372
		return {x = sx, y = 84, depth = 0} -- 1373
	end -- 1373
	if sp == "guard" and p.room.key == "tower" then -- 1373
		local gx = p.phase == "tower-enter" and p.ox + 490 or p.ox + 605 -- 1376
		return {x = gx, y = 112, depth = 0} -- 1377
	end -- 1377
	return nil -- 1379
end -- 1329
function NarrativeRenderer.prototype.drawBarkBubble(self, uiDraw, uiInkDraw, uiGlow, art, texts, line, anchor, cam, uiScale, w, h, safe, worldPromptActive) -- 1387
	local sp = speakerIdOf(line) -- 1402
	local urgent = line.urgent == true -- 1403
	local accent = ____exports.speakerAccentOf(sp, urgent) -- 1404
	local enterK = math.max( -- 1405
		0, -- 1405
		math.min(1, self.activeLineElapsed / 0.14) -- 1405
	) -- 1405
	local ease = 1 - (1 - enterK) * (1 - enterK) -- 1406
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1407
	local alpha = (0.28 + 0.72 * ease) * fadeOut -- 1408
	local pt = cam:worldToScreen(anchor.x, anchor.y, anchor.depth) -- 1410
	local scale = math.max(0.25, uiScale) -- 1411
	local rawX = pt.x / scale -- 1412
	local rawY = pt.y / scale + (worldPromptActive and 42 or 0) + (1 - ease) * -6 -- 1413
	local nameLabel = line.who ~= "" and line.who or ____exports.speakerSealOf(sp) -- 1415
	local nameW = visualTextWidth(nameLabel, 15) -- 1416
	local maxBubW = math.min(w - 64 - safe.left - safe.right, 520) -- 1417
	local bodySmW = visualTextWidth(line.text, 18) -- 1418
	local useXs = nameW + bodySmW + 46 > maxBubW -- 1419
	local bodyW = useXs and visualTextWidth(line.text, 15) or bodySmW -- 1420
	local bubW = math.min( -- 1421
		maxBubW, -- 1421
		math.max(180, nameW + bodyW + 48) -- 1421
	) -- 1421
	local bubH = 42 -- 1422
	local minX = bubW * 0.5 + 22 + safe.left -- 1424
	local maxX = w - bubW * 0.5 - 22 - safe.right -- 1425
	local bx = math.max( -- 1426
		minX, -- 1426
		math.min(maxX, rawX) -- 1426
	) -- 1426
	local minY = 98 + safe.bottom -- 1427
	local maxY = h - 118 - safe.top -- 1428
	local by = math.max( -- 1429
		minY, -- 1429
		math.min(maxY, rawY + bubH * 0.5 + 12) -- 1429
	) -- 1429
	self.lastRenderMode = "bark" -- 1431
	self.lastBubbleX = bx -- 1432
	self.lastBubbleY = by -- 1433
	local leftX = bx - bubW * 0.5 -- 1435
	local botY = by - bubH * 0.5 -- 1436
	local topY = by + bubH * 0.5 -- 1437
	fillRadialGlow( -- 1440
		uiGlow, -- 1441
		bx, -- 1442
		by, -- 1443
		bubW * 0.52, -- 1444
		bubH * 0.95, -- 1445
		toColor( -- 1446
			accent, -- 1446
			math.floor(32 * alpha + 0.5) -- 1446
		), -- 1446
		toColor(accent, 0), -- 1447
		10 -- 1448
	) -- 1448
	uiDraw:drawRect( -- 1450
		Rect(leftX, botY, bubW, bubH), -- 1451
		Color( -- 1452
			10, -- 1452
			14, -- 1452
			22, -- 1452
			math.floor(234 * alpha + 0.5) -- 1452
		), -- 1452
		1.15, -- 1453
		toColor( -- 1454
			accent, -- 1454
			math.floor((urgent and 220 or 175) * alpha + 0.5) -- 1454
		) -- 1454
	) -- 1454
	drawHairline( -- 1456
		uiInkDraw, -- 1456
		art, -- 1456
		"bark_top_line", -- 1456
		bx, -- 1456
		topY, -- 1456
		bubW * 0.72, -- 1456
		accent, -- 1456
		0.72 * alpha, -- 1456
		false, -- 1456
		3 -- 1456
	) -- 1456
	local tipX = math.max( -- 1459
		leftX + 18, -- 1459
		math.min(leftX + bubW - 18, rawX) -- 1459
	) -- 1459
	uiDraw:drawPolygon( -- 1460
		{ -- 1461
			Vec2(tipX - 7, botY + 0.5), -- 1461
			Vec2(tipX + 7, botY + 0.5), -- 1461
			Vec2(tipX, botY - 8) -- 1461
		}, -- 1461
		Color( -- 1462
			10, -- 1462
			14, -- 1462
			22, -- 1462
			math.floor(234 * alpha + 0.5) -- 1462
		), -- 1462
		0.9, -- 1463
		toColor( -- 1464
			accent, -- 1464
			math.floor(175 * alpha + 0.5) -- 1464
		) -- 1464
	) -- 1464
	local padX = 14 -- 1468
	local nameX = leftX + padX -- 1469
	local divX = nameX + nameW + 9 -- 1470
	local textX = divX + 10 -- 1471
	texts:put( -- 1472
		"xs", -- 1472
		nameLabel, -- 1472
		nameX, -- 1472
		by, -- 1472
		toColor(urgent and PALETTE.crimsonCore or accent), -- 1472
		0, -- 1472
		0.5, -- 1472
		"Left", -- 1472
		0.8, -- 1472
		0.96 * alpha, -- 1472
		0.08 -- 1472
	) -- 1472
	uiInkDraw:drawSegment( -- 1473
		Vec2(divX, by - 9), -- 1473
		Vec2(divX, by + 9), -- 1473
		0.8, -- 1473
		toColor( -- 1473
			accent, -- 1473
			math.floor(115 * alpha + 0.5) -- 1473
		) -- 1473
	) -- 1473
	texts:put( -- 1474
		useXs and "xs" or "sm", -- 1475
		line.text, -- 1476
		textX, -- 1477
		by, -- 1478
		toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 1479
		0, -- 1480
		0.5, -- 1481
		"Left", -- 1482
		useXs and 0.5 or 0.7, -- 1483
		0.99 * alpha, -- 1484
		0.08 -- 1485
	) -- 1485
end -- 1387
function NarrativeRenderer.prototype.drawNeedleNotePeek(self, uiDraw, uiInkDraw, art, texts, w, h, safe) -- 1492
	local fadeIn = math.min(1, (2.8 - self.notePeekT) / 0.28) -- 1501
	local fadeOut = math.min(1, self.notePeekT / 0.55) -- 1502
	local alpha = math.max( -- 1503
		0, -- 1503
		math.min(1, fadeIn * fadeOut) -- 1503
	) -- 1503
	if alpha <= 0.02 then -- 1503
		return -- 1505
	end -- 1505
	local cardW = 276 -- 1507
	local cardH = 86 -- 1508
	local cx = w - cardW * 0.5 - 28 - safe.right -- 1509
	local cy = h - 134 - safe.top -- 1510
	local lx = cx - cardW * 0.5 -- 1511
	local by = cy - cardH * 0.5 -- 1512
	if not art:tryPlace( -- 1512
		"ink_song_paper", -- 1514
		"note_peek_paper", -- 1514
		cx, -- 1514
		cy, -- 1514
		cardW, -- 1514
		cardH, -- 1514
		{opacity = 0.94 * alpha, layer = 1} -- 1514
	) then -- 1514
		uiDraw:drawRect( -- 1515
			Rect(lx, by, cardW, cardH), -- 1515
			toColor( -- 1515
				PALETTE.xuanPaper, -- 1515
				math.floor(240 * alpha + 0.5) -- 1515
			), -- 1515
			1, -- 1515
			toColor( -- 1515
				PALETTE.rouge, -- 1515
				math.floor(145 * alpha + 0.5) -- 1515
			) -- 1515
		) -- 1515
	end -- 1515
	uiInkDraw:drawRect( -- 1517
		Rect(lx + 6, by + 6, cardW - 12, cardH - 12), -- 1517
		Color(0, 0, 0, 0), -- 1517
		0.8, -- 1517
		toColor( -- 1517
			PALETTE.rouge, -- 1517
			math.floor(118 * alpha + 0.5) -- 1517
		) -- 1517
	) -- 1517
	art:tryPlacePath( -- 1518
		"assets/art/sprites_fe.clip|tower_pouch_note", -- 1518
		"note_peek_pouch", -- 1518
		lx + 34, -- 1518
		cy, -- 1518
		42, -- 1518
		34, -- 1518
		{ -- 1518
			anchorX = 0.5, -- 1519
			anchorY = 0.5, -- 1519
			preserveAspect = true, -- 1519
			smooth = false, -- 1519
			opacity = 0.95 * alpha, -- 1519
			layer = 3 -- 1519
		} -- 1519
	) -- 1519
	local tx = lx + 64 -- 1521
	texts:put( -- 1522
		"xs", -- 1522
		"针套折纸手书", -- 1522
		tx, -- 1522
		cy + 22, -- 1522
		toColor(PALETTE.rouge), -- 1522
		0, -- 1522
		0.5, -- 1522
		"Left", -- 1522
		1.2, -- 1522
		0.9 * alpha, -- 1522
		0 -- 1522
	) -- 1522
	texts:put( -- 1523
		"sm", -- 1523
		NEEDLE_NOTE_LINES[1], -- 1523
		tx, -- 1523
		cy - 2, -- 1523
		toColor(PALETTE.xuanInk), -- 1523
		0, -- 1523
		0.5, -- 1523
		"Left", -- 1523
		0.6, -- 1523
		0.96 * alpha, -- 1523
		0 -- 1523
	) -- 1523
	texts:put( -- 1524
		"xs", -- 1524
		"—— " .. NEEDLE_NOTE_LINES[2], -- 1524
		lx + cardW - 16, -- 1524
		cy - 24, -- 1524
		toColor(PALETTE.xuanInkSub), -- 1524
		1, -- 1524
		0.5, -- 1524
		"Right", -- 1524
		1, -- 1524
		0.88 * alpha, -- 1524
		0 -- 1524
	) -- 1524
end -- 1492
function NarrativeRenderer.prototype.drawDiscoveryMarkers(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, cam, uiScale, assistHintsEnabled, inputMode, gamepadLayout, w, h, safe) -- 1530
	local key = p.room.key -- 1546
	local ox = p.ox -- 1547
	local px = p.player.x -- 1548
	local target -- 1549
	if key == "prologue" and p.phase == "prologue-follow" then -- 1549
		if not self.triggeredBeats.opt_pinwheel and math.abs(px - (ox + 125)) <= 165 then -- 1549
			target = {beat = "opt_pinwheel", wx = ox + 125, wy = 76, label = "纸风车"} -- 1553
		elseif not self.triggeredBeats.p3_well and math.abs(px - (ox + 485)) <= 150 then -- 1553
			target = {beat = "p3_well", wx = ox + 485, wy = 68, label = "红绳木桶"} -- 1555
		end -- 1555
	elseif key == "s2-drygoods" then -- 1555
		if self.lastS2BoardOpen and not self.triggeredBeats.opt_shadowdisc and math.abs(px - (ox + 555)) <= 155 then -- 1555
			target = {beat = "opt_shadowdisc", wx = ox + 555, wy = 74, label = "影戏盘"} -- 1559
		elseif not self.triggeredBeats.opt_needlebox and math.abs(px - (ox + 1360)) <= 165 then -- 1559
			target = {beat = "opt_needlebox", wx = ox + 1360, wy = 72, label = "旧针线匣"} -- 1561
		end -- 1561
	elseif key == "outside" and not self.triggeredBeats.opt_shell and math.abs(px - (ox + 890)) <= 160 then -- 1561
		target = {beat = "opt_shell", wx = ox + 890, wy = 78, label = "贝壳风铃"} -- 1564
	elseif key == "forest" and not self.triggeredBeats.opt_hollow and math.abs(px - (ox + 350)) <= 145 then -- 1564
		target = {beat = "opt_hollow", wx = ox + 350, wy = 56, label = "老松树洞"} -- 1566
	elseif key == "tower" and p.phase == "tower-wait" and not self.triggeredBeats.opt_lantern and math.abs(px - (ox + 345)) <= 135 then -- 1566
		target = {beat = "opt_lantern", wx = ox + 345, wy = 74, label = "晓风旧灯"} -- 1568
	end -- 1568
	if target == nil then -- 1568
		return -- 1572
	end -- 1572
	local scale = math.max(0.25, uiScale) -- 1574
	local pt = cam:worldToScreen(target.wx, target.wy, 0) -- 1575
	local sx = math.max( -- 1576
		72 + safe.left, -- 1576
		math.min(w - 72 - safe.right, pt.x / scale) -- 1576
	) -- 1576
	local sy = math.max( -- 1577
		96 + safe.bottom, -- 1577
		math.min( -- 1577
			h - 110 - safe.top, -- 1577
			pt.y / scale + math.sin(self.time * 3) * 3 -- 1577
		) -- 1577
	) -- 1577
	local pulse = 0.65 + 0.35 * math.sin(self.time * 4) -- 1578
	fillRadialGlow( -- 1580
		uiGlow, -- 1580
		sx, -- 1580
		sy, -- 1580
		26, -- 1580
		26, -- 1580
		Color( -- 1580
			246, -- 1580
			208, -- 1580
			134, -- 1580
			math.floor(74 * pulse + 0.5) -- 1580
		), -- 1580
		Color(246, 208, 134, 0), -- 1580
		10 -- 1580
	) -- 1580
	drawBlossomDot( -- 1581
		uiInkDraw, -- 1581
		art, -- 1581
		"disc_glint", -- 1581
		sx, -- 1581
		sy, -- 1581
		10, -- 1581
		PALETTE.amberCore, -- 1581
		0.92 * pulse, -- 1581
		4 -- 1581
	) -- 1581
	local nearEnough = math.abs(px - target.wx) <= 95 -- 1583
	if nearEnough then -- 1583
		local rawTag = assistHintsEnabled and (getActiveTarget():adaptWorldKeyTag("E", inputMode, gamepadLayout) .. " 细看 · ") .. target.label or "细看 · " .. target.label -- 1585
		local tw = visualTextWidth(rawTag, 15) + 28 -- 1588
		drawSilkVeil( -- 1589
			uiDraw, -- 1589
			art, -- 1589
			"disc_tag_veil", -- 1589
			sx, -- 1589
			sy + 24, -- 1589
			tw, -- 1589
			24, -- 1589
			PALETTE.inkWash, -- 1589
			0.78, -- 1589
			1 -- 1589
		) -- 1589
		texts:put( -- 1590
			"xs", -- 1590
			rawTag, -- 1590
			sx, -- 1590
			sy + 24, -- 1590
			toColor(PALETTE.amberCore), -- 1590
			0.5, -- 1590
			0.5, -- 1590
			"Center", -- 1590
			0.6, -- 1590
			0.94, -- 1590
			0.08 -- 1590
		) -- 1590
	end -- 1590
end -- 1530
function NarrativeRenderer.prototype.drawDialogueStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, safe, cam, uiScale, worldPromptActive) -- 1600
	if uiScale == nil then -- 1600
		uiScale = 1 -- 1612
	end -- 1612
	if worldPromptActive == nil then -- 1612
		worldPromptActive = false -- 1613
	end -- 1613
	self.lastRenderMode = "none" -- 1615
	local cx = w * 0.5 -- 1616
	local touchLift = inputMode == "touch" and self.letterbox <= 0.4 and 22 or 0 -- 1617
	local cy = (self.letterbox > 0.4 and 46 or 54) + touchLift + safe.bottom * 0.5 -- 1618
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 1618
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 1622
		local capY = cy + 52 -- 1623
		drawSilkVeil( -- 1624
			uiDraw, -- 1624
			art, -- 1624
			"mute_sfx_veil", -- 1624
			cx, -- 1624
			capY, -- 1624
			172, -- 1624
			26, -- 1624
			PALETTE.inkWarm, -- 1624
			0.76 * capAlpha, -- 1624
			0 -- 1624
		) -- 1624
		texts:put( -- 1625
			"xs", -- 1625
			self.muteCaption, -- 1625
			cx, -- 1625
			capY, -- 1625
			toColor(PALETTE.amberCore), -- 1625
			0.5, -- 1625
			0.5, -- 1625
			"Center", -- 1625
			1.4, -- 1625
			0.94 * capAlpha, -- 1625
			0.08 -- 1625
		) -- 1625
	end -- 1625
	if p.room.key == "gate" and p.phase == "gate-count" then -- 1625
		local done = p.countTick >= GATE_COUNT_END -- 1629
		self.lastRenderMode = "cinematic" -- 1630
		____exports.drawCinematicDialoguePanel( -- 1631
			uiDraw, -- 1631
			uiInkDraw, -- 1631
			uiGlow, -- 1631
			art, -- 1631
			texts, -- 1631
			{ -- 1631
				speaker = done and "xiaoman" or "narrator", -- 1632
				who = done and "小满" or "", -- 1633
				text = done and "……二十了。我往北去了。" or "铁门合拢了。她在门外安静地数着数，等里面的人出来……", -- 1634
				alpha = 0.98, -- 1635
				elapsed = 0.5, -- 1636
				cx = cx, -- 1637
				cy = cy, -- 1638
				maxW = w - 56 - safe.left - safe.right, -- 1639
				slotPrefix = "gate_cnt_dlg", -- 1640
				pulsePhase = self.time -- 1641
			} -- 1641
		) -- 1641
		return -- 1643
	end -- 1643
	if self.activeLine == nil then -- 1643
		return -- 1647
	end -- 1647
	local sp = speakerIdOf(self.activeLine) -- 1650
	local tier = dialogueTierOf(self.activeLine) -- 1651
	if tier == "bark" and cam ~= nil then -- 1651
		local anchor = self:resolveSpeakerAnchor(p, sp) -- 1655
		if anchor ~= nil then -- 1655
			self:drawBarkBubble( -- 1657
				uiDraw, -- 1658
				uiInkDraw, -- 1659
				uiGlow, -- 1660
				art, -- 1661
				texts, -- 1662
				self.activeLine, -- 1663
				anchor, -- 1664
				cam, -- 1665
				uiScale, -- 1666
				w, -- 1667
				h, -- 1668
				safe, -- 1669
				worldPromptActive -- 1670
			) -- 1670
			return -- 1672
		end -- 1672
	end -- 1672
	self.lastRenderMode = "cinematic" -- 1677
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1678
	____exports.drawCinematicDialoguePanel( -- 1679
		uiDraw, -- 1679
		uiInkDraw, -- 1679
		uiGlow, -- 1679
		art, -- 1679
		texts, -- 1679
		{ -- 1679
			speaker = sp, -- 1680
			who = self.activeLine.who, -- 1681
			text = self.activeLine.text, -- 1682
			urgent = self.activeLine.urgent == true, -- 1683
			alpha = fadeOut, -- 1684
			elapsed = self.activeLineElapsed, -- 1685
			cx = cx, -- 1686
			cy = cy, -- 1687
			maxW = w - 56 - safe.left - safe.right, -- 1688
			slotPrefix = "main_dlg", -- 1689
			pulsePhase = self.time -- 1690
		} -- 1690
	) -- 1690
end -- 1600
function NarrativeRenderer.prototype.resolveGuideWithFlash(self, p, assistHintsEnabled, precomputed) -- 1695
	local base = precomputed or resolveObjectiveGuide(p, assistHintsEnabled) -- 1700
	if p.room.key == "tutorial" then -- 1700
		return base -- 1702
	end -- 1702
	if p.flash ~= "" and p.flashT > 0 and not self:isCombatNoiseFlash(p.flash) then -- 1702
		if not assistHintsEnabled then -- 1702
			local cleanFlash = self:stripKeyHintClause(p.flash) -- 1706
			if cleanFlash ~= "" then -- 1706
				local isDanger = (string.find(cleanFlash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "追", nil, true) or 0) - 1 >= 0 -- 1708
				local cue = isDanger and "危" or ((p.room.key == "tower" or p.room.key == "prologue") and "" or (p.childMode and "潜" or "")) -- 1709
				return __TS__ObjectAssign({}, base, {cue = cue, headline = cleanFlash, urgent = isDanger}) -- 1710
			end -- 1710
		elseif not base.urgent then -- 1710
			local isDanger = (string.find(p.flash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "追", nil, true) or 0) - 1 >= 0 -- 1713
			if isDanger or (string.find(p.flash, "受惊", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "缺料", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "改制", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "退回", nil, true) or 0) - 1 >= 0 then -- 1713
				return __TS__ObjectAssign({}, base, {cue = isDanger and "危" or base.cue, headline = p.flash, urgent = isDanger}) -- 1715
			end -- 1715
		end -- 1715
	end -- 1715
	return base -- 1719
end -- 1695
function NarrativeRenderer.prototype.composeGuidanceLine(self, p, assistHintsEnabled) -- 1723
	local g = self:resolveGuideWithFlash(p, assistHintsEnabled) -- 1724
	return {cue = g.cue, text = g.headline, urgent = g.urgent} -- 1725
end -- 1723
function NarrativeRenderer.prototype.composeNarrativeLine(self, p, assistHintsEnabled) -- 1729
	if self.activeLine ~= nil then -- 1729
		local spoken = self.activeLine.who ~= "" and ((self.activeLine.who .. "：「") .. self.activeLine.text) .. "」" or self.activeLine.text -- 1731
		local cue = self.activeLine.who == "周戍" and "兄" or (self.activeLine.who == "小满" and "妹" or "") -- 1734
		return {cue = cue, text = spoken, urgent = self.activeLine.urgent == true} -- 1736
	end -- 1736
	return self:composeGuidanceLine(p, assistHintsEnabled) -- 1738
end -- 1729
function NarrativeRenderer.prototype.drawGateCountOverlay(self, uiDraw, uiInkDraw, art, texts, p, w, h) -- 1741
	local frac = math.min(1, p.countTick / GATE_COUNT_END) -- 1750
	local countNum = gateCountAtTick(p.countTick) -- 1751
	uiDraw:drawRect( -- 1752
		Rect(0, 0, w, h), -- 1752
		Color( -- 1752
			7, -- 1752
			9, -- 1752
			15, -- 1752
			math.floor(78 + frac * 116 + 0.5) -- 1752
		) -- 1752
	) -- 1752
	local cy = h * 0.56 -- 1754
	art:tryPlace( -- 1755
		"ink_petal_mist", -- 1755
		"gate_count_mist", -- 1755
		w * 0.5, -- 1755
		cy, -- 1755
		290, -- 1755
		220, -- 1755
		{ -- 1755
			color = toColor(PALETTE.inkMist), -- 1756
			opacity = 0.34 + frac * 0.2, -- 1756
			layer = 0 -- 1756
		} -- 1756
	) -- 1756
	drawMistCurve( -- 1758
		art, -- 1758
		"gate_count_wisp", -- 1758
		w * 0.5, -- 1758
		cy - 8, -- 1758
		420, -- 1758
		76, -- 1758
		PALETTE.jadeMist, -- 1758
		0.22, -- 1758
		0 -- 1758
	) -- 1758
	local numZh = toChineseUpper(countNum) -- 1760
	texts:put( -- 1761
		"title", -- 1761
		numZh, -- 1761
		w * 0.5, -- 1761
		cy + 8, -- 1761
		toColor(PALETTE.textBright), -- 1761
		0.5, -- 1761
		0.5, -- 1761
		"Center", -- 1761
		12, -- 1761
		0.42 + frac * 0.56, -- 1761
		0.1 -- 1761
	) -- 1761
	drawHairline( -- 1762
		uiInkDraw, -- 1762
		art, -- 1762
		"gate_count_div", -- 1762
		w * 0.5, -- 1762
		cy - 34, -- 1762
		240, -- 1762
		PALETTE.silkDim, -- 1762
		0.62, -- 1762
		true, -- 1762
		2 -- 1762
	) -- 1762
	texts:put( -- 1763
		"sm", -- 1763
		"城外静候 · 默数至二十", -- 1763
		w * 0.5, -- 1763
		cy - 58, -- 1763
		toColor(PALETTE.textMid), -- 1763
		0.5, -- 1763
		0.5, -- 1763
		"Center", -- 1763
		3.4, -- 1763
		0.84, -- 1763
		0.08 -- 1763
	) -- 1763
end -- 1741
function NarrativeRenderer.prototype.drawTowerRegistryCard(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout) -- 1773
	local cardW = 588 -- 1786
	local cardH = 382 -- 1787
	local cx = (w - cardW) * 0.5 -- 1788
	local cy = (h - cardH) * 0.5 + 10 -- 1789
	local midX = w * 0.5 -- 1790
	local midY = cy + cardH * 0.5 -- 1791
	uiDraw:drawRect( -- 1794
		Rect(0, 0, w, h), -- 1794
		Color(7, 9, 15, 174) -- 1794
	) -- 1794
	art:tryPlace( -- 1795
		"ink_frame_mask", -- 1795
		"reg_shadow", -- 1795
		midX, -- 1795
		midY - 6, -- 1795
		cardW + 58, -- 1795
		cardH + 50, -- 1795
		{ -- 1795
			color = toColor(PALETTE.voidDark), -- 1796
			opacity = 0.82, -- 1796
			layer = -1 -- 1796
		} -- 1796
	) -- 1796
	if not art:tryPlace( -- 1796
		"ink_song_paper", -- 1800
		"registry_song_paper", -- 1800
		midX, -- 1800
		midY, -- 1800
		cardW, -- 1800
		cardH, -- 1800
		{opacity = 0.98, layer = 1} -- 1800
	) then -- 1800
		uiDraw:drawRect( -- 1801
			Rect(cx, cy, cardW, cardH), -- 1801
			toColor(PALETTE.xuanPaper, 246), -- 1801
			1, -- 1801
			toColor(PALETTE.silkDim, 180) -- 1801
		) -- 1801
	end -- 1801
	fillRadialGlow( -- 1803
		uiGlow, -- 1803
		midX, -- 1803
		midY + 46, -- 1803
		240, -- 1803
		130, -- 1803
		Color(235, 224, 202, 14), -- 1803
		Color(235, 224, 202, 0), -- 1803
		14 -- 1803
	) -- 1803
	local padX = 46 -- 1806
	local padY = 36 -- 1807
	local inX = cx + padX -- 1808
	local inY = cy + padY -- 1809
	local inW = cardW - padX * 2 -- 1810
	local inH = cardH - padY * 2 -- 1811
	local redSilk = toColor(PALETTE.rouge, 118) -- 1812
	local redSilkFaint = toColor(PALETTE.rouge, 64) -- 1813
	uiInkDraw:drawRect( -- 1815
		Rect(inX, inY, inW, inH), -- 1815
		Color(0, 0, 0, 0), -- 1815
		0.9, -- 1815
		redSilk -- 1815
	) -- 1815
	uiInkDraw:drawRect( -- 1816
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 1816
		Color(0, 0, 0, 0), -- 1816
		0.55, -- 1816
		redSilkFaint -- 1816
	) -- 1816
	local headY = inY + inH - 28 -- 1819
	texts:put( -- 1820
		"md", -- 1820
		"北塔入塔登记簿 · 末页", -- 1820
		inX + 20, -- 1820
		headY, -- 1820
		toColor(PALETTE.xuanInk), -- 1820
		0, -- 1820
		0.5, -- 1820
		"Left", -- 1820
		2.4, -- 1820
		0.94, -- 1820
		0 -- 1820
	) -- 1820
	texts:put( -- 1821
		"xs", -- 1821
		"守望行记", -- 1821
		inX + inW - 20, -- 1821
		headY, -- 1821
		toColor(PALETTE.xuanInkSub), -- 1821
		1, -- 1821
		0.5, -- 1821
		"Right", -- 1821
		2, -- 1821
		0.78, -- 1821
		0 -- 1821
	) -- 1821
	uiInkDraw:drawSegment( -- 1822
		Vec2(inX + 14, headY - 22), -- 1822
		Vec2(inX + inW - 14, headY - 22), -- 1822
		0.85, -- 1822
		redSilk -- 1822
	) -- 1822
	local reunion = #p.endingLines >= 2 and p.endingLines[2] ~= "" or p.storyRoute == "soldier" -- 1825
	local row1Y = headY - 56 -- 1826
	texts:put( -- 1827
		"sm", -- 1827
		"肆拾壹   小满 · 持黄铜指南针与纸条 · 已入塔", -- 1827
		inX + 20, -- 1827
		row1Y, -- 1827
		toColor(PALETTE.xuanInk), -- 1827
		0, -- 1827
		0.5, -- 1827
		"Left", -- 1827
		0.8, -- 1827
		0.94, -- 1827
		0 -- 1827
	) -- 1827
	texts:put( -- 1828
		"xs", -- 1829
		reunion and "附注：兄妹并肩抵塔；怀铜针、手书一纸。" or (("附注：" .. NEEDLE_NOTE_LINES[1]) .. " —— ") .. NEEDLE_NOTE_LINES[2], -- 1830
		inX + 20, -- 1831
		row1Y - 28, -- 1832
		toColor(PALETTE.xuanInkSub), -- 1833
		0, -- 1834
		0.5, -- 1835
		"Left", -- 1836
		0.6, -- 1837
		0.88, -- 1838
		0 -- 1839
	) -- 1839
	uiInkDraw:drawSegment( -- 1841
		Vec2(inX + 16, row1Y - 48), -- 1841
		Vec2(inX + inW - 16, row1Y - 48), -- 1841
		0.65, -- 1841
		redSilkFaint -- 1841
	) -- 1841
	local blankY = row1Y - 80 -- 1844
	local pulse = 0.66 + 0.34 * math.sin(self.time * 2.2) -- 1845
	if reunion then -- 1845
		texts:put( -- 1847
			"sm", -- 1847
			"肆拾贰   周戍 · 兄妹同行 · 已入塔", -- 1847
			inX + 20, -- 1847
			blankY, -- 1847
			toColor(PALETTE.xuanInk), -- 1847
			0, -- 1847
			0.5, -- 1847
			"Left", -- 1847
			0.8, -- 1847
			0.94, -- 1847
			0 -- 1847
		) -- 1847
		texts:put( -- 1848
			"xs", -- 1848
			"附注：门内断后脱身，同抵北塔值夜室。", -- 1848
			inX + 20, -- 1848
			blankY - 26, -- 1848
			toColor(PALETTE.xuanInkSub), -- 1848
			0, -- 1848
			0.5, -- 1848
			"Left", -- 1848
			0.6, -- 1848
			0.86, -- 1848
			0 -- 1848
		) -- 1848
	else -- 1848
		texts:put( -- 1850
			"sm", -- 1850
			"肆拾贰", -- 1850
			inX + 20, -- 1850
			blankY, -- 1850
			toColor(PALETTE.rouge), -- 1850
			0, -- 1850
			0.5, -- 1850
			"Left", -- 1850
			1, -- 1850
			0.92, -- 1850
			0 -- 1850
		) -- 1850
		uiInkDraw:drawSegment( -- 1851
			Vec2(inX + 94, blankY - 7), -- 1851
			Vec2(inX + inW - 116, blankY - 7), -- 1851
			0.95, -- 1851
			toColor(PALETTE.xuanInkSub, 155 * pulse) -- 1851
		) -- 1851
		texts:put( -- 1852
			"xs", -- 1852
			"（空行留待）", -- 1852
			inX + inW - 104, -- 1852
			blankY, -- 1852
			toColor(PALETTE.xuanInkSub), -- 1852
			0, -- 1852
			0.5, -- 1852
			"Left", -- 1852
			1, -- 1852
			0.82 * pulse, -- 1852
			0 -- 1852
		) -- 1852
	end -- 1852
	if p.phase == "tower-end" then -- 1852
		local signY = inY + 46 -- 1857
		texts:put( -- 1858
			"banner", -- 1858
			"向西守望", -- 1858
			midX - 18, -- 1858
			signY, -- 1858
			toColor(PALETTE.xuanInk), -- 1858
			0.5, -- 1858
			0.5, -- 1858
			"Center", -- 1858
			6.5, -- 1858
			0.92, -- 1858
			0 -- 1858
		) -- 1858
		drawLoneSeal( -- 1859
			uiInkDraw, -- 1859
			art, -- 1859
			texts, -- 1859
			"reg_lone_seal", -- 1859
			midX + 86, -- 1859
			signY, -- 1859
			22, -- 1859
			42, -- 1859
			"守", -- 1859
			"望", -- 1859
			PALETTE.sealRed, -- 1859
			PALETTE.sealText, -- 1859
			0.92, -- 1859
			4 -- 1859
		) -- 1859
		drawSilkVeil( -- 1861
			uiDraw, -- 1861
			art, -- 1861
			"reg_hint_veil", -- 1861
			midX, -- 1861
			cy - 28, -- 1861
			390, -- 1861
			32, -- 1861
			PALETTE.inkWash, -- 1861
			0.72, -- 1861
			0 -- 1861
		) -- 1861
		local rawEndHint = assistHintsEnabled and (inputMode == "kbm" and "按 E / 左键继续     ·     Esc 暂歇" or "按 E 再次启程     ·     Esc 暂歇") or "Esc 暂歇" -- 1862
		local endHint = getActiveTarget():adaptHintSentence(rawEndHint, inputMode, gamepadLayout) -- 1865
		texts:put( -- 1866
			"xs", -- 1866
			endHint, -- 1866
			midX, -- 1866
			cy - 28, -- 1866
			toColor(PALETTE.textMid), -- 1866
			0.5, -- 1866
			0.5, -- 1866
			"Center", -- 1866
			1.6, -- 1866
			0.92, -- 1866
			0.08 -- 1866
		) -- 1866
	end -- 1866
end -- 1773
function NarrativeRenderer.prototype.drawAreaBanner(self, uiDraw, uiInkDraw, art, texts, roomKey, w, h) -- 1870
	local theme = themeOf(roomKey) -- 1879
	local t = self.bannerT / self.bannerMax -- 1880
	local alpha = 1 -- 1881
	if t > 0.82 then -- 1881
		alpha = (1 - t) / 0.18 -- 1883
	elseif t < 0.28 then -- 1883
		alpha = t / 0.28 -- 1885
	end -- 1885
	local cx = w * 0.5 -- 1887
	local cy = h * 0.77 -- 1888
	local spread = math.min(1, alpha * 1.15) -- 1889
	drawSilkVeil( -- 1892
		uiDraw, -- 1892
		art, -- 1892
		"banner_veil", -- 1892
		cx, -- 1892
		cy - 2, -- 1892
		480 * spread + 100, -- 1892
		92, -- 1892
		PALETTE.inkWash, -- 1892
		0.76 * alpha, -- 1892
		-1 -- 1892
	) -- 1892
	drawMistCurve( -- 1893
		art, -- 1893
		"banner_mist", -- 1893
		cx, -- 1893
		cy + 4, -- 1893
		460 * spread, -- 1893
		72, -- 1893
		theme.accent, -- 1893
		0.28 * alpha, -- 1893
		0 -- 1893
	) -- 1893
	drawHairline( -- 1894
		uiInkDraw, -- 1894
		art, -- 1894
		"banner_line", -- 1894
		cx, -- 1894
		cy - 16, -- 1894
		320 * spread, -- 1894
		PALETTE.silkLine, -- 1894
		0.64 * alpha, -- 1894
		false, -- 1894
		2 -- 1894
	) -- 1894
	local sep = " · " -- 1897
	local idx = (string.find(theme.titleZh, sep, nil, true) or 0) - 1 -- 1898
	local dotCol = roomKey == "gate" and PALETTE.rouge or PALETTE.silkLine -- 1899
	if theme.backdropKey ~= nil then -- 1899
		texts:put( -- 1901
			"lg", -- 1901
			theme.titleZh, -- 1901
			cx, -- 1901
			cy + 14, -- 1901
			toColor(PALETTE.textBright), -- 1901
			0.5, -- 1902
			0.5, -- 1902
			"Center", -- 1902
			1, -- 1902
			alpha, -- 1902
			0.1 -- 1902
		) -- 1902
	elseif idx > 0 then -- 1902
		local leftPart = __TS__StringSlice(theme.titleZh, 0, idx) -- 1904
		local rightPart = __TS__StringSlice(theme.titleZh, idx + #sep) -- 1905
		local lw = visualTextWidth(leftPart, 42) -- 1906
		local rw = visualTextWidth(rightPart, 42) -- 1907
		local dotGap = 28 -- 1908
		local totalW = lw + rw + dotGap -- 1909
		local leftEdge = cx - totalW * 0.5 -- 1910
		local dotX = leftEdge + lw + dotGap * 0.5 -- 1911
		texts:put( -- 1913
			"banner", -- 1913
			leftPart, -- 1913
			leftEdge, -- 1913
			cy + 14, -- 1913
			toColor(PALETTE.textBright), -- 1913
			0, -- 1913
			0.5, -- 1913
			"Left", -- 1913
			2, -- 1913
			alpha, -- 1913
			0.1 -- 1913
		) -- 1913
		drawBlossomDot( -- 1914
			uiInkDraw, -- 1914
			art, -- 1914
			"banner_mid_dot", -- 1914
			dotX, -- 1914
			cy + 12, -- 1914
			11, -- 1914
			dotCol, -- 1914
			0.92 * alpha, -- 1914
			4 -- 1914
		) -- 1914
		texts:put( -- 1915
			"banner", -- 1915
			rightPart, -- 1915
			dotX + dotGap * 0.5, -- 1915
			cy + 14, -- 1915
			toColor(PALETTE.textBright), -- 1915
			0, -- 1915
			0.5, -- 1915
			"Left", -- 1915
			2, -- 1915
			alpha, -- 1915
			0.1 -- 1915
		) -- 1915
	else -- 1915
		texts:put( -- 1917
			"banner", -- 1917
			theme.titleZh, -- 1917
			cx, -- 1917
			cy + 14, -- 1917
			toColor(PALETTE.textBright), -- 1917
			0.5, -- 1917
			0.5, -- 1917
			"Center", -- 1917
			3, -- 1917
			alpha, -- 1917
			0.1 -- 1917
		) -- 1917
	end -- 1917
	texts:put( -- 1919
		"xs", -- 1919
		(theme.actCode .. "  ·  ") .. theme.volumeTagZh, -- 1919
		cx, -- 1919
		cy - 34, -- 1919
		toColor(PALETTE.textMid), -- 1919
		0.5, -- 1919
		0.5, -- 1919
		"Center", -- 1919
		2.2, -- 1919
		0.82 * alpha, -- 1919
		0.08 -- 1919
	) -- 1919
end -- 1870
return ____exports -- 1870