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
local ____text_layout = require("Script.watch.fe.ui.text_layout") -- 29
local layoutBarkDialogue = ____text_layout.layoutBarkDialogue -- 30
local layoutCinematicDialogue = ____text_layout.layoutCinematicDialogue -- 31
local wrapBlock = ____text_layout.wrapBlock -- 32
local ____theme = require("Script.watch.fe.theme") -- 34
local PALETTE = ____theme.PALETTE -- 35
local drawBlossomDot = ____theme.drawBlossomDot -- 37
local drawDiamond = ____theme.drawDiamond -- 38
local drawHairline = ____theme.drawHairline -- 39
local drawLoneSeal = ____theme.drawLoneSeal -- 40
local drawMistCurve = ____theme.drawMistCurve -- 41
local drawSilkKeycap = ____theme.drawSilkKeycap -- 42
local drawSilkVeil = ____theme.drawSilkVeil -- 44
local fillRadialGlow = ____theme.fillRadialGlow -- 45
local themeOf = ____theme.themeOf -- 46
local toChineseUpper = ____theme.toChineseUpper -- 47
local toColor = ____theme.toColor -- 48
local visualTextWidth = ____theme.visualTextWidth -- 49
function ____exports.speakerAccentOf(sp, urgent) -- 52
	if urgent == nil then -- 52
		urgent = false -- 52
	end -- 52
	if urgent then -- 52
		return PALETTE.rouge -- 53
	end -- 53
	if sp == "zhoushu" then -- 53
		return PALETTE.cyan -- 54
	end -- 54
	if sp == "xiaoman" then -- 54
		return PALETTE.amber -- 55
	end -- 55
	if sp == "father" then -- 55
		return PALETTE.amberDim -- 56
	end -- 56
	if sp == "mother" then -- 56
		return PALETTE.rougeSoft -- 57
	end -- 57
	if sp == "raider" then -- 57
		return PALETTE.rouge -- 58
	end -- 58
	if sp == "guard" then -- 58
		return PALETTE.amberCore -- 59
	end -- 59
	if sp == "scavenger" then -- 59
		return PALETTE.silkDim -- 60
	end -- 60
	return PALETTE.silkLine -- 61
end -- 52
function ____exports.speakerSealOf(sp) -- 64
	if sp == "zhoushu" then -- 64
		return "兄" -- 65
	end -- 65
	if sp == "xiaoman" then -- 65
		return "妹" -- 66
	end -- 66
	if sp == "father" then -- 66
		return "父" -- 67
	end -- 67
	if sp == "mother" then -- 67
		return "母" -- 68
	end -- 68
	if sp == "raider" then -- 68
		return "寇" -- 69
	end -- 69
	if sp == "scavenger" then -- 69
		return "民" -- 70
	end -- 70
	if sp == "guard" then -- 70
		return "卒" -- 71
	end -- 71
	return "记" -- 72
end -- 64
local function speakerPortraitPath(_sp) -- 75
	return nil -- 77
end -- 75
--- 绘制宋明水墨角色肖像小圆窗（供 A 级演出对白框与过场插件复用）
function ____exports.drawSpeakerPortrait(uiDraw, uiInkDraw, uiGlow, art, texts, speaker, cx, cy, size, alpha, urgent, slotPrefix) -- 81
	local a = math.max( -- 95
		0, -- 95
		math.min(1, alpha) -- 95
	) -- 95
	if a <= 0.02 then -- 95
		return -- 97
	end -- 97
	local accent = ____exports.speakerAccentOf(speaker, urgent) -- 99
	local half = size * 0.5 -- 100
	if uiGlow ~= nil then -- 100
		fillRadialGlow( -- 102
			uiGlow, -- 103
			cx, -- 104
			cy, -- 105
			half * 1.45, -- 106
			half * 1.35, -- 107
			toColor( -- 108
				accent, -- 108
				math.floor(52 * a + 0.5) -- 108
			), -- 108
			toColor(accent, 0), -- 109
			12 -- 110
		) -- 110
	end -- 110
	uiDraw:drawRect( -- 114
		Rect(cx - half, cy - half, size, size), -- 115
		Color( -- 116
			10, -- 116
			14, -- 116
			22, -- 116
			math.floor(238 * a + 0.5) -- 116
		), -- 116
		1.2, -- 117
		toColor( -- 118
			accent, -- 118
			math.floor(210 * a + 0.5) -- 118
		) -- 118
	) -- 118
	uiInkDraw:drawRect( -- 120
		Rect(cx - half + 3, cy - half + 3, size - 6, size - 6), -- 121
		Color(0, 0, 0, 0), -- 122
		0.65, -- 123
		toColor( -- 124
			PALETTE.silkDim, -- 124
			math.floor(118 * a + 0.5) -- 124
		) -- 124
	) -- 124
	local spriteSpec = speakerPortraitPath(speaker) -- 127
	if spriteSpec ~= nil then -- 127
		art:tryPlacePath( -- 129
			spriteSpec.path, -- 130
			(slotPrefix .. "_portrait_") .. speaker, -- 131
			cx, -- 132
			cy + spriteSpec.yOff, -- 133
			size * spriteSpec.wScale, -- 134
			size * spriteSpec.hScale, -- 135
			{ -- 136
				anchorX = 0.5, -- 137
				anchorY = 0.5, -- 138
				preserveAspect = true, -- 139
				smooth = spriteSpec.smooth, -- 140
				opacity = 0.96 * a, -- 141
				layer = 4 -- 142
			} -- 142
		) -- 142
	else -- 142
		texts:put( -- 146
			"md", -- 146
			____exports.speakerSealOf(speaker), -- 146
			cx, -- 146
			cy, -- 146
			toColor(accent), -- 146
			0.5, -- 146
			0.5, -- 146
			"Center", -- 146
			0, -- 146
			0.92 * a, -- 146
			0.08 -- 146
		) -- 146
	end -- 146
	local tagSize = 17 -- 150
	local tx = cx + half - tagSize * 0.5 + 2 -- 151
	local ty = cy - half + tagSize * 0.5 - 2 -- 152
	uiInkDraw:drawRect( -- 153
		Rect(tx - tagSize * 0.5, ty - tagSize * 0.5, tagSize, tagSize), -- 154
		Color( -- 155
			12, -- 155
			16, -- 155
			24, -- 155
			math.floor(244 * a + 0.5) -- 155
		), -- 155
		0.9, -- 156
		toColor( -- 157
			accent, -- 157
			math.floor(215 * a + 0.5) -- 157
		) -- 157
	) -- 157
	texts:put( -- 159
		"xs", -- 159
		____exports.speakerSealOf(speaker), -- 159
		tx, -- 159
		ty, -- 159
		toColor(urgent and PALETTE.crimsonCore or accent), -- 159
		0.5, -- 159
		0.5, -- 159
		"Center", -- 159
		0, -- 159
		0.98 * a, -- 159
		0.06 -- 159
	) -- 159
end -- 81
--- 绘制 A 级主线演出对白框（含左侧角色肖像窗、独立说话人名牌、21px 清晰正文与入场微弹）
function ____exports.drawCinematicDialoguePanel(uiDraw, uiInkDraw, uiGlow, art, texts, opts) -- 179
	local enterK = math.max( -- 187
		0, -- 187
		math.min(1, opts.elapsed / 0.16) -- 187
	) -- 187
	local ease = 1 - (1 - enterK) * (1 - enterK) -- 188
	local a = math.max( -- 189
		0, -- 189
		math.min(1, opts.alpha * (0.25 + 0.75 * ease)) -- 189
	) -- 189
	if a <= 0.02 or opts.text == "" then -- 189
		return -- 191
	end -- 191
	local urgent = opts.urgent == true -- 193
	local accent = ____exports.speakerAccentOf(opts.speaker, urgent) -- 194
	local hasSub = opts.subText ~= nil and opts.subText ~= "" and (opts.subAlpha or 1) > 0.02 -- 195
	local portraitSize = 52 -- 196
	local rightPad = 28 -- 197
	local lift = (1 - ease) * 8 -- 198
	local layout = layoutCinematicDialogue({ -- 200
		text = opts.text, -- 201
		who = opts.who, -- 202
		subText = opts.subText, -- 203
		hasSub = hasSub, -- 204
		cx = opts.cx, -- 205
		cy = opts.cy - lift, -- 206
		maxW = opts.maxW -- 207
	}) -- 207
	local panelW = layout.panelW -- 209
	local panelH = layout.panelH -- 210
	local leftX = layout.leftX -- 211
	local cy = layout.centerY -- 212
	drawSilkVeil( -- 215
		uiDraw, -- 215
		art, -- 215
		opts.slotPrefix .. "_veil", -- 215
		opts.cx, -- 215
		cy, -- 215
		panelW + 32, -- 215
		panelH + 8, -- 215
		urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 215
		0.92 * a, -- 215
		2 -- 215
	) -- 215
	uiInkDraw:drawRect( -- 216
		Rect(leftX, layout.bottomY, panelW, panelH), -- 217
		Color( -- 218
			10, -- 218
			13, -- 218
			21, -- 218
			math.floor(168 * a + 0.5) -- 218
		), -- 218
		1, -- 219
		toColor( -- 220
			accent, -- 220
			math.floor((urgent and 185 or 135) * a + 0.5) -- 220
		) -- 220
	) -- 220
	drawHairline( -- 222
		uiInkDraw, -- 222
		art, -- 222
		opts.slotPrefix .. "_top", -- 222
		opts.cx, -- 222
		layout.hairlineY, -- 222
		panelW * 0.76, -- 222
		accent, -- 222
		(urgent and 0.85 or 0.68) * a, -- 222
		true, -- 222
		3 -- 222
	) -- 222
	____exports.drawSpeakerPortrait( -- 225
		uiDraw, -- 226
		uiInkDraw, -- 227
		uiGlow, -- 228
		art, -- 229
		texts, -- 230
		opts.speaker, -- 231
		layout.portraitCx, -- 232
		layout.portraitCy, -- 233
		portraitSize, -- 234
		a, -- 235
		urgent, -- 236
		opts.slotPrefix -- 237
	) -- 237
	texts:put( -- 241
		"xs", -- 241
		layout.name, -- 241
		layout.textX, -- 241
		layout.nameY, -- 241
		toColor(urgent and PALETTE.crimsonCore or accent), -- 241
		0, -- 241
		0.5, -- 241
		"Left", -- 241
		2, -- 241
		0.96 * a, -- 241
		0.08 -- 241
	) -- 241
	local divX0 = layout.textX + layout.nameWidth -- 242
	local divX1 = leftX + panelW - rightPad -- 243
	if divX1 > divX0 + 24 then -- 243
		uiInkDraw:drawSegment( -- 245
			Vec2(divX0, layout.nameY), -- 245
			Vec2(divX1, layout.nameY), -- 245
			0.7, -- 245
			toColor( -- 245
				accent, -- 245
				math.floor(92 * a + 0.5) -- 245
			) -- 245
		) -- 245
	end -- 245
	local li = 0 -- 248
	do -- 248
		li = 0 -- 249
		while li < #layout.lines do -- 249
			texts:put( -- 250
				layout.font.bucket, -- 251
				layout.lines[li + 1], -- 252
				layout.textX, -- 253
				layout.bodyY[li + 1], -- 254
				toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 255
				0, -- 256
				0.5, -- 257
				"Left", -- 258
				layout.font.spacing, -- 259
				0.99 * a, -- 260
				0.08 -- 261
			) -- 261
			li = li + 1 -- 249
		end -- 249
	end -- 249
	if hasSub then -- 249
		local sa = math.max( -- 266
			0, -- 266
			math.min(1, opts.subAlpha or 1) -- 266
		) * a -- 266
		if #layout.subLines > 0 then -- 266
			local si = 0 -- 268
			do -- 268
				si = 0 -- 269
				while si < #layout.subLines do -- 269
					texts:put( -- 270
						"xs", -- 270
						layout.subLines[si + 1], -- 270
						layout.textX, -- 270
						layout.subYLines[si + 1], -- 270
						toColor(PALETTE.amberCore), -- 270
						0, -- 270
						0.5, -- 270
						"Left", -- 270
						0.9, -- 270
						0.94 * sa, -- 270
						0.08 -- 270
					) -- 270
					si = si + 1 -- 269
				end -- 269
			end -- 269
		else -- 269
			texts:put( -- 273
				"xs", -- 273
				layout.subText, -- 273
				layout.textX, -- 273
				layout.subY, -- 273
				toColor(PALETTE.amberCore), -- 273
				0, -- 273
				0.5, -- 273
				"Left", -- 273
				0.9, -- 273
				0.94 * sa, -- 273
				0.08 -- 273
			) -- 273
		end -- 273
	end -- 273
	local pulse = 0.55 + 0.45 * math.sin((opts.pulsePhase or opts.elapsed) * 3.8) -- 278
	drawBlossomDot( -- 279
		uiInkDraw, -- 279
		art, -- 279
		opts.slotPrefix .. "_dot", -- 279
		layout.dotX, -- 279
		layout.dotY, -- 279
		8, -- 279
		accent, -- 279
		0.8 * pulse * a, -- 279
		4 -- 279
	) -- 279
end -- 179
____exports.NarrativeRenderer = __TS__Class() -- 282
local NarrativeRenderer = ____exports.NarrativeRenderer -- 282
NarrativeRenderer.name = "NarrativeRenderer" -- 282
function NarrativeRenderer.prototype.____constructor(self) -- 282
	self.letterbox = 0 -- 284
	self.bannerT = 0 -- 286
	self.bannerMax = 2.8 -- 287
	self.wipeT = 0 -- 289
	self.lastRoomKey = "" -- 290
	self.time = 0 -- 291
	self.activeLineT = 0 -- 295
	self.activeLineElapsed = 0 -- 296
	self.activeLineSeq = 0 -- 297
	self.lastCuedSeq = 0 -- 298
	self.queuedLines = {} -- 299
	self.triggeredBeats = {} -- 300
	self.lastS2BoardOpen = false -- 301
	self.lastC1LatchRaised = false -- 302
	self.lastCartDocked = false -- 303
	self.lastEscortCalming = false -- 304
	self.lastFlashSeen = "" -- 305
	self.gateHoldCleared = false -- 306
	self.lastGatepathCarry = false -- 307
	self.lastProloguePhase = "" -- 308
	self.isCarryOverLine = false -- 310
	self.notePeekT = 0 -- 312
	self.lastRenderMode = "none" -- 314
	self.lastBubbleX = 0 -- 315
	self.lastBubbleY = 0 -- 316
	self.muteCaption = "" -- 318
	self.muteCaptionT = 0 -- 319
	self.lastGuideText = "" -- 321
	self.guideChangeT = 0 -- 322
	self.lastActorRole = "" -- 323
	self.roleSwitchT = 0 -- 324
	self.recentShotT = 0 -- 326
	self.lastStoryDialogCueKey = "" -- 328
	self.customWatermarkTitle = "" -- 331
	self.customWatermarkSub = "" -- 332
	self.towerDeskTalkFinished = false -- 334
end -- 282
function NarrativeRenderer.prototype.showZoneWatermark(self, titleZh, subZh) -- 336
	if subZh == nil then -- 336
		subZh = "" -- 336
	end -- 336
	if titleZh == "" or titleZh == self.customWatermarkTitle then -- 336
		return -- 338
	end -- 338
	self.customWatermarkTitle = titleZh -- 340
	self.customWatermarkSub = subZh -- 341
	self.bannerT = 2.4 -- 342
	self.bannerMax = 2.4 -- 343
end -- 336
function NarrativeRenderer.prototype.isCombatHot(self, p) -- 346
	if self.recentShotT > 0 then -- 346
		return true -- 348
	end -- 348
	local i = 0 -- 350
	do -- 350
		i = 0 -- 351
		while i < #p.enemies do -- 351
			local e = p.enemies[i + 1] -- 352
			if e.alive and (e.warnT > 0 or e.swingT ~= nil and e.swingT > 0) then -- 352
				return true -- 354
			end -- 354
			i = i + 1 -- 351
		end -- 351
	end -- 351
	return false -- 357
end -- 346
function NarrativeRenderer.prototype.onEnterRoom(self, roomKey, preserveCarryOver) -- 360
	if preserveCarryOver == nil then -- 360
		preserveCarryOver = false -- 360
	end -- 360
	local canCarry = preserveCarryOver and self.activeLine ~= nil and self.activeLine.id ~= "D23" and self.activeLineT > 0.25 and self.activeLineElapsed > 0.12 and roomKey ~= "gate" and roomKey ~= "tower" and roomKey ~= "museum" and roomKey ~= "prologue" -- 361
	self.lastRoomKey = roomKey -- 370
	self.bannerT = self.bannerMax -- 371
	self.wipeT = 1 -- 372
	if canCarry and self.activeLine ~= nil then -- 372
		self.activeLineT = math.min(self.activeLineT, 2.2) -- 374
		self.isCarryOverLine = true -- 375
	else -- 375
		self.activeLine = nil -- 377
		self.activeLineT = 0 -- 378
		self.activeLineElapsed = 0 -- 379
		self.isCarryOverLine = false -- 380
	end -- 380
	self.queuedLines = {} -- 382
	self.triggeredBeats = {} -- 383
	self.lastS2BoardOpen = false -- 384
	self.lastC1LatchRaised = false -- 385
	self.lastCartDocked = false -- 386
	self.lastEscortCalming = false -- 387
	self.lastFlashSeen = "" -- 388
	self.gateHoldCleared = false -- 389
	self.lastGatepathCarry = false -- 390
	self.lastProloguePhase = "" -- 391
	self.notePeekT = 0 -- 392
	self.lastRenderMode = "none" -- 393
	self.muteCaption = "" -- 394
	self.muteCaptionT = 0 -- 395
	self.lastGuideText = "" -- 396
	self.guideChangeT = 0 -- 397
	self.lastActorRole = "" -- 398
	self.roleSwitchT = 0 -- 399
	self.recentShotT = 0 -- 400
	self.lastStoryDialogCueKey = "" -- 401
	self.storyDialogLine = nil -- 402
	self.customWatermarkTitle = "" -- 403
	self.customWatermarkSub = "" -- 404
	self.bannerMax = 2.4 -- 405
	self.bannerT = 2.4 -- 406
	self.towerDeskTalkFinished = false -- 407
end -- 360
function NarrativeRenderer.prototype.setActiveLine(self, line) -- 410
	self.activeLine = line -- 411
	self.activeLineT = line ~= nil and line.duration or 0 -- 412
	self.activeLineElapsed = 0 -- 413
	self.isCarryOverLine = false -- 414
	if line ~= nil then -- 414
		self.activeLineSeq = self.activeLineSeq + 1 -- 416
	end -- 416
end -- 410
function NarrativeRenderer.prototype.getActiveDialogue(self) -- 421
	local line = self.storyDialogLine or self.activeLine -- 422
	return { -- 423
		id = line ~= nil and line.id or "", -- 424
		who = line ~= nil and line.who or "", -- 425
		text = line ~= nil and line.text or "", -- 426
		muteCaption = self.muteCaptionT > 0 and self.muteCaption or "", -- 427
		tier = line ~= nil and dialogueTierOf(line) or "", -- 428
		speaker = line ~= nil and speakerIdOf(line) or "" -- 429
	} -- 429
end -- 421
function NarrativeRenderer.prototype.getPresentationDebug(self) -- 434
	return { -- 435
		renderMode = self.lastRenderMode, -- 436
		bubbleX = self.lastBubbleX, -- 437
		bubbleY = self.lastBubbleY, -- 438
		notePeekT = self.notePeekT, -- 439
		isCarryOver = self.isCarryOverLine -- 440
	} -- 440
end -- 434
function NarrativeRenderer.prototype.triggerOnce(self, beatKey, lineIds, replaceCurrent) -- 444
	if replaceCurrent == nil then -- 444
		replaceCurrent = false -- 444
	end -- 444
	if self.triggeredBeats[beatKey] then -- 444
		return false -- 446
	end -- 446
	self.triggeredBeats[beatKey] = true -- 448
	if replaceCurrent or self.isCarryOverLine then -- 448
		self:setActiveLine(nil) -- 450
		self.queuedLines = {} -- 451
	end -- 451
	local i = 0 -- 453
	do -- 453
		i = 0 -- 454
		while i < #lineIds do -- 454
			local d = dialogueById(lineIds[i + 1]) -- 455
			if d ~= nil then -- 455
				if self.activeLine == nil then -- 455
					self:setActiveLine(d) -- 458
				else -- 458
					local ____self_queuedLines_0 = self.queuedLines -- 458
					____self_queuedLines_0[#____self_queuedLines_0 + 1] = d -- 460
				end -- 460
			end -- 460
			i = i + 1 -- 454
		end -- 454
	end -- 454
	return true -- 464
end -- 444
function NarrativeRenderer.prototype.showMuteCaption(self, key, duration) -- 467
	if duration == nil then -- 467
		duration = 1.9 -- 467
	end -- 467
	local txt = MUTE_SFX_CAPTIONS[key] -- 468
	if txt ~= nil and txt ~= "" then -- 468
		self.muteCaption = txt -- 470
		self.muteCaptionT = duration -- 471
	end -- 471
end -- 467
function NarrativeRenderer.prototype.stepScriptedBeats(self, p, events, interactPressed, audio) -- 475
	if interactPressed == nil then -- 475
		interactPressed = false -- 475
	end -- 475
	local key = p.room.key -- 476
	local ox = p.ox -- 477
	local px = p.player.x -- 478
	if events ~= nil then -- 478
		if events.knockPulse then -- 478
			self:showMuteCaption("knockTwo", 1.8) -- 483
		end -- 483
		if events.cartJustDocked then -- 483
			self:showMuteCaption("cartDock", 2) -- 486
		end -- 486
		if events.bottleLanded then -- 486
			local isBasin = (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 -- 489
			self:showMuteCaption(isBasin and "basinRing" or "brickClink", 2) -- 490
		end -- 490
		local ei = 0 -- 492
		do -- 492
			ei = 0 -- 493
			while ei < #events.rawEvents do -- 493
				local ev = events.rawEvents[ei + 1] -- 494
				if ev.name == "storyBeat" and ev.data.beat == "tower_door" then -- 494
					self:showMuteCaption("knockReply", 2) -- 496
				end -- 496
				ei = ei + 1 -- 493
			end -- 493
		end -- 493
	end -- 493
	if p.flash ~= "" and p.flash ~= self.lastFlashSeen then -- 493
		self.lastFlashSeen = p.flash -- 501
		if (string.find(p.flash, "枯枝", nil, true) or 0) - 1 >= 0 then -- 501
			self:showMuteCaption("twigSnap", 1.8) -- 503
		elseif (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 then -- 503
			self:showMuteCaption("basinRing", 1.8) -- 505
		elseif (string.find(p.flash, "砖", nil, true) or 0) - 1 >= 0 and key == "village" then -- 505
			self:showMuteCaption("brickClink", 1.8) -- 507
		end -- 507
	end -- 507
	local calmingNow = p.escort.state == "calming" -- 512
	if calmingNow and not self.lastEscortCalming then -- 512
		self:showMuteCaption("knockTwo", 2) -- 514
		self.triggeredBeats.calming_d04 = false -- 515
		self:triggerOnce("calming_d04", {"D04"}, true) -- 516
	end -- 516
	self.lastEscortCalming = calmingNow -- 518
	if key == "city_night" then -- 518
		if (string.find(p.phase, "prologue-", nil, true) or 0) - 1 == 0 then -- 518
			if p.phase == "prologue-wake" then -- 518
				if p.introTick < 120 then -- 518
					self:triggerOnce("p0_wake_father", {"D30"}, true) -- 524
				else -- 524
					self:triggerOnce("p0_wake_mother", {"D31"}, true) -- 525
				end -- 525
			elseif p.phase == "prologue-shadow" then -- 525
				if p.introTick < 90 then -- 525
					self:triggerOnce("p0_shadow_call", {"D32"}, true) -- 527
				else -- 527
					self:triggerOnce("p0_shadow_raider", {"D33"}, true) -- 528
				end -- 528
			elseif p.phase == "prologue-escape" then -- 528
				self:triggerOnce("p0_shadow_raider", {"D33"}) -- 530
				self:triggerOnce("p0_escape_cry", {"D34"}) -- 531
			elseif p.phase == "prologue-hide" then -- 531
				self.queuedLines = {} -- 533
				if self.activeLine ~= nil and self.activeLine.id ~= "D34" then -- 533
					self:setActiveLine(nil) -- 535
				elseif self.activeLine ~= nil and self.activeLineT > 0.65 then -- 535
					self.activeLineT = 0.65 -- 537
				end -- 537
			elseif p.phase == "prologue-wait" then -- 537
				self:triggerOnce("p1_call", {"D35", "D36"}, true) -- 540
			elseif p.phase == "prologue-give" then -- 540
				self:triggerOnce("p2_give", {"D01"}, true) -- 542
			elseif p.phase == "prologue-follow" then -- 542
				if interactPressed and px <= ox + 175 and math.abs(p.player.y) < 20 then -- 542
					self:triggerOnce("opt_pinwheel", {"OPT_PINWHEEL"}, true) -- 545
				end -- 545
			end -- 545
			return -- 548
		end -- 548
		if p.phase == "city-explore" then -- 548
			if px >= 660 and px < 940 then -- 548
				self:showZoneWatermark("周家后院 · 院门", "第壹幕 · 出院入市") -- 552
				self:triggerOnce("cn_out_yard", {"CITY_OUT_01"}) -- 553
				if interactPressed and px >= 700 and px <= 800 and math.abs(p.player.y) < 20 then -- 553
					self:triggerOnce("p3_well", {"D21", "D22"}, true) -- 555
				end -- 555
			elseif px >= 940 and px < 2740 then -- 555
				self:showZoneWatermark("城西集市 · 布行", "第壹幕 · 避战穿城") -- 558
				if px >= 1180 and px < 1460 then -- 558
					self:triggerOnce("cn_s1_standoff", {"D23", "D24"}) -- 560
				end -- 560
				local boardOpen = false -- 562
				local bi = 0 -- 563
				do -- 563
					bi = 0 -- 564
					while bi < #p.boxes do -- 564
						if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then -- 564
							boardOpen = true -- 566
							break -- 567
						end -- 567
						bi = bi + 1 -- 564
					end -- 564
				end -- 564
				if not boardOpen and px >= 1780 and px <= 1980 then -- 564
					self:triggerOnce("cn_s2_hint", {"D05"}) -- 571
				end -- 571
				if boardOpen and not self.lastS2BoardOpen then -- 571
					self:showMuteCaption("boardDrop", 2) -- 574
					self:triggerOnce("cn_s2_drop", {"D42"}, true) -- 575
				end -- 575
				self.lastS2BoardOpen = boardOpen -- 577
				if px >= 2340 then -- 577
					self:triggerOnce("cn_s1_after", {"D40", "D41"}) -- 579
				end -- 579
				if boardOpen and interactPressed and px >= 1910 and px <= 2040 and math.abs(p.player.y) < 20 then -- 579
					self:triggerOnce("opt_shadowdisc", {"OPT_SHADOWDISC"}, true) -- 582
				end -- 582
				if interactPressed and px >= 2360 and px <= 2520 and math.abs(p.player.y) < 20 then -- 582
					self:triggerOnce("opt_needlebox", {"OPT_NEEDLEBOX"}, true) -- 585
				end -- 585
			elseif px >= 2740 and px < 3880 then -- 585
				self:showZoneWatermark("石牌楼 · 候检院", "第壹幕 · 潜入粮棚") -- 588
				if px >= 2960 and px < 3420 then -- 588
					self:triggerOnce("cn_c1_enter", {"C1A", "C1B"}) -- 590
				end -- 590
				local latchRaised = p.run.c1Latch == true -- 592
				if latchRaised and not self.lastC1LatchRaised then -- 592
					self:showMuteCaption("latchOpen", 2) -- 594
					self:triggerOnce("cn_c1_latch", {"C1C"}, true) -- 595
				end -- 595
				self.lastC1LatchRaised = latchRaised -- 597
			elseif px >= 3880 and px < 5340 then -- 597
				self:showZoneWatermark("军粮棚 · 暗道", "第壹幕 · 推车抬闩") -- 599
				if not p.cartDocked and px >= 4400 then -- 599
					self:triggerOnce("cn_c2_groove", {"D07", "D43"}) -- 601
				end -- 601
				if p.cartDocked and not self.lastCartDocked then -- 601
					self:showMuteCaption("latchOpen", 2) -- 604
					self:triggerOnce("cn_c2_docked", {"D08"}, true) -- 605
				end -- 605
				self.lastCartDocked = p.cartDocked -- 607
			else -- 607
				self:showZoneWatermark("北城门 · 死守突围", "第壹幕终 · 双线分岔") -- 609
			end -- 609
			return -- 611
		end -- 611
		if (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 611
			self:showZoneWatermark("北城门 · 死守突围", "第壹幕终 · 双线分岔") -- 614
			if p.phase == "gate-idle" then -- 614
				self.gateHoldCleared = false -- 616
				self:triggerOnce("g1_winch", {"D59", "D60"}) -- 617
			elseif p.phase == "gate-hold" then -- 617
				if not self.gateHoldCleared then -- 617
					self.gateHoldCleared = true -- 620
					self:setActiveLine(nil) -- 621
					self.queuedLines = {} -- 622
				end -- 622
				if p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp then -- 622
					self:triggerOnce("g2_wound", {"GATE_WOUND", "GATE_WOUND_XM", "GATE_WOUND_ZS"}, true) -- 625
				end -- 625
			elseif p.phase == "gate-send" then -- 625
				local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 628
				self:triggerOnce("g3_farewell", gateWounded and ({"D10", "GATE_SEND_CHILD_XM", "GATE_SEND_CHILD_ZS"}) or ({"D10", "D45"}), true) -- 629
			elseif p.phase == "gate-farewell" or p.phase == "gate-count" then -- 629
				if self.activeLine ~= nil then -- 629
					self:setActiveLine(nil) -- 636
					self.queuedLines = {} -- 637
				end -- 637
			elseif p.phase == "gate-wait" then -- 637
				self:triggerOnce("g4_reunion_call", {"D48", "D49"}, true) -- 640
			elseif p.phase == "gate-hand" then -- 640
				if self.activeLine ~= nil then -- 640
					self:setActiveLine(nil) -- 643
					self.queuedLines = {} -- 644
				end -- 644
			end -- 644
			return -- 647
		end -- 647
	end -- 647
	if key == "north_road" then -- 647
		if px < 1900 then -- 647
			self:showZoneWatermark("城外残坊 · 北山道", "第贰幕 · 背负突围") -- 653
			self:triggerOnce("nr_start", {"G06A", "G06B"}) -- 654
			if p.carryOn and not self.lastGatepathCarry then -- 654
				self:triggerOnce("nr_carry", {"G06C", "D51"}, true) -- 656
			end -- 656
			self.lastGatepathCarry = p.carryOn -- 658
		elseif px < 3500 then -- 658
			self:showZoneWatermark("山腰避风棚 · 改制工台", "第贰幕 · 歇脚备械") -- 660
			if px >= 2460 and px <= 2780 then -- 660
				self:triggerOnce("nr_bench_hint", {"E3A", "E3B"}) -- 662
			end -- 662
			if events ~= nil and events.benchCrafted then -- 662
				local lineId = p.run.story.craftedWeapon == "lantern_gun" and "E3C_LANTERN" or "E3C" -- 665
				self:triggerOnce("nr_bench_crafted", {lineId}, true) -- 666
			end -- 666
		else -- 666
			self:showZoneWatermark("危崖破晓 · 赴北塔", "第贰幕终 · 最后冲刺") -- 669
			if px >= 3800 and px <= 4300 then -- 669
				self:triggerOnce("nr_cliff", {"E4A", "E4B"}) -- 671
			elseif px >= 4800 then -- 671
				self:triggerOnce("nr_dawn", {"E5A", "E5B"}) -- 673
			end -- 673
		end -- 673
		return -- 676
	end -- 676
	if key == "prologue" then -- 676
		if p.phase == "prologue-wake" then -- 676
			if p.introTick < 120 then -- 676
				self:triggerOnce("p0_wake_father", {"D30"}, true) -- 682
			else -- 682
				self:triggerOnce("p0_wake_mother", {"D31"}, true) -- 684
			end -- 684
		elseif p.phase == "prologue-shadow" then -- 684
			if p.introTick < 90 then -- 684
				self:triggerOnce("p0_shadow_call", {"D32"}, true) -- 688
			else -- 688
				self:triggerOnce("p0_shadow_raider", {"D33"}, true) -- 690
			end -- 690
		elseif p.phase == "prologue-escape" then -- 690
			self:triggerOnce("p0_shadow_raider", {"D33"}) -- 693
			self:triggerOnce("p0_escape_cry", {"D34"}) -- 694
		elseif p.phase == "prologue-hide" then -- 694
			self.queuedLines = {} -- 697
			if self.activeLine ~= nil and self.activeLine.id ~= "D34" then -- 697
				self:setActiveLine(nil) -- 699
			elseif self.activeLine ~= nil and self.activeLineT > 0.65 then -- 699
				self.activeLineT = 0.65 -- 701
			end -- 701
		elseif p.phase == "prologue-wait" then -- 701
			self:triggerOnce("p1_call", {"D35", "D36"}, true) -- 704
		elseif p.phase == "prologue-give" then -- 704
			self:triggerOnce("p2_give", {"D01", "D02", "D03"}, true) -- 707
		elseif p.phase == "prologue-follow" then -- 707
			if interactPressed and px >= ox + 420 and px <= ox + 560 and math.abs(p.player.y) < 20 then -- 707
				self:triggerOnce("p3_well", {"D21", "D22"}, true) -- 711
			end -- 711
			if interactPressed and px <= ox + 175 and math.abs(p.player.y) < 20 then -- 711
				if self:triggerOnce("opt_pinwheel", {"OPT_PINWHEEL"}, true) then -- 711
					if audio ~= nil then -- 711
						audio:playDiscoveryCue( -- 716
							"opt_pinwheel", -- 716
							"assets/audio/discover/opt_pinwheel.ogg", -- 716
							0.82, -- 716
							audio:panForWorldX(px) -- 716
						) -- 716
					end -- 716
				end -- 716
			end -- 716
		end -- 716
		return -- 720
	end -- 720
	if key == "s1-crossroad" then -- 720
		if px < ox + 260 then -- 720
			self:triggerOnce("s1_standoff", {"D23", "D24"}) -- 725
		elseif px >= ox + 380 and self.activeLine ~= nil and self.activeLine.id == "D23" then -- 725
			self:setActiveLine(nil) -- 728
			self.queuedLines = {} -- 729
		end -- 729
		if px >= ox + 920 then -- 729
			self:triggerOnce("s1_after_fight", {"D40", "D41"}) -- 732
		end -- 732
		return -- 734
	end -- 734
	if key == "s2-drygoods" then -- 734
		local boardOpen = false -- 738
		local bi = 0 -- 739
		do -- 739
			bi = 0 -- 740
			while bi < #p.boxes do -- 740
				if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then -- 740
					boardOpen = true -- 742
					break -- 743
				end -- 743
				bi = bi + 1 -- 740
			end -- 740
		end -- 740
		if not boardOpen and px >= ox + 290 and px <= ox + 520 then -- 740
			self:triggerOnce("s2_hint_board", {"D05"}) -- 747
		end -- 747
		if boardOpen and not self.lastS2BoardOpen then -- 747
			self:showMuteCaption("boardDrop", 2) -- 750
			self:triggerOnce("s2_board_drop", {"D42"}, true) -- 751
		end -- 751
		if boardOpen and interactPressed and px >= ox + 470 and px <= ox + 640 and math.abs(p.player.y) < 20 then -- 751
			if self:triggerOnce("opt_shadowdisc", {"OPT_SHADOWDISC"}, true) then -- 751
				if audio ~= nil then -- 751
					audio:playDiscoveryCue( -- 756
						"opt_shadowdisc", -- 756
						"assets/audio/discover/opt_shadowdisc.ogg", -- 756
						0.82, -- 756
						audio:panForWorldX(px) -- 756
					) -- 756
				end -- 756
			end -- 756
		end -- 756
		if interactPressed and px >= ox + 1280 and px <= ox + 1440 and math.abs(p.player.y) < 20 then -- 756
			if self:triggerOnce("opt_needlebox", {"OPT_NEEDLEBOX"}, true) then -- 756
				if audio ~= nil then -- 756
					audio:playDiscoveryCue( -- 762
						"opt_needlebox", -- 762
						"assets/audio/discover/opt_needlebox.ogg", -- 762
						0.84, -- 762
						audio:panForWorldX(px) -- 762
					) -- 762
				end -- 762
			end -- 762
		end -- 762
		self.lastS2BoardOpen = boardOpen -- 765
		return -- 766
	end -- 766
	if key == "s3-archway" then -- 766
		if px >= ox + 660 and p.partner.alive and math.abs(p.partner.x - px) <= 150 then -- 766
			self:triggerOnce("s3_rejoin", {"D06"}) -- 771
		end -- 771
		return -- 773
	end -- 773
	if key == "c1-yard" then -- 773
		if px >= ox + 220 and px <= ox + 640 then -- 773
			self:triggerOnce("c1_enter", {"C1A", "C1B"}) -- 778
		end -- 778
		local latchRaised = p.run.c1Latch == true -- 780
		if latchRaised and not self.lastC1LatchRaised then -- 780
			self:showMuteCaption("latchOpen", 2) -- 782
			self:triggerOnce("c1_latch", {"C1C"}, true) -- 783
		end -- 783
		self.lastC1LatchRaised = latchRaised -- 785
		return -- 786
	end -- 786
	if key == "c2-granary" then -- 786
		if not p.cartDocked and px >= ox + 260 then -- 786
			self:triggerOnce("c2_groove", {"D07", "D43"}) -- 791
		end -- 791
		if p.cartDocked and not self.lastCartDocked then -- 791
			self:showMuteCaption("latchOpen", 2) -- 794
			self:triggerOnce("c2_docked", {"D08"}, true) -- 795
		end -- 795
		self.lastCartDocked = p.cartDocked -- 797
		return -- 798
	end -- 798
	if key == "gate" then -- 798
		if p.phase == "gate-idle" then -- 798
			self.gateHoldCleared = false -- 803
			self:triggerOnce("g1_winch", {"D59", "D60"}) -- 805
		elseif p.phase == "gate-hold" then -- 805
			if not self.gateHoldCleared then -- 805
				self.gateHoldCleared = true -- 809
				self:setActiveLine(nil) -- 810
				self.queuedLines = {} -- 811
			end -- 811
			if p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp then -- 811
				self:triggerOnce("g2_wound", {"GATE_WOUND", "GATE_WOUND_XM", "GATE_WOUND_ZS"}, true) -- 814
			end -- 814
		elseif p.phase == "gate-send" then -- 814
			local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 818
			self:triggerOnce("g3_farewell", gateWounded and ({"D10", "GATE_SEND_CHILD_XM", "GATE_SEND_CHILD_ZS"}) or ({"D10", "D45"}), true) -- 819
		elseif p.phase == "gate-farewell" or p.phase == "gate-count" then -- 819
			if self.activeLine ~= nil then -- 819
				self:setActiveLine(nil) -- 827
				self.queuedLines = {} -- 828
			end -- 828
		elseif p.phase == "gate-wait" then -- 828
			self:triggerOnce("g4_reunion_call", {"D48", "D49"}, true) -- 831
		elseif p.phase == "gate-hand" then -- 831
			if self.activeLine ~= nil then -- 831
				self:setActiveLine(nil) -- 834
				self.queuedLines = {} -- 835
			end -- 835
		end -- 835
		return -- 838
	end -- 838
	if key == "gatepath" then -- 838
		self:triggerOnce("g06_north", {"G06A", "G06B"}) -- 842
		local carryingNow = p.phase == "gatepath-carry" or p.carryOn -- 843
		if carryingNow and not self.lastGatepathCarry then -- 843
			self:triggerOnce("g06_carry", {"G06C", "D51", "D52"}, true) -- 845
		end -- 845
		self.lastGatepathCarry = carryingNow -- 847
		return -- 848
	end -- 848
	if key == "escort1" then -- 848
		if px >= ox + 170 and px <= ox + 460 then -- 848
			self:triggerOnce("e1_start", {"E1A", "E1B"}) -- 854
		end -- 854
		return -- 856
	end -- 856
	if key == "escort2" then -- 856
		if px >= ox + 220 and px <= ox + 520 then -- 856
			self:triggerOnce("e2_granary", {"E2A", "E2B"}) -- 861
		end -- 861
		return -- 863
	end -- 863
	if key == "escort3" then -- 863
		if px >= ox + 440 and px <= ox + 710 then -- 863
			self:triggerOnce("e3_bench_rest", {"E3A", "E3B"}) -- 868
		end -- 868
		if events ~= nil and events.benchCrafted then -- 868
			local lineId = p.run.story.craftedWeapon == "lantern_gun" and "E3C_LANTERN" or "E3C" -- 871
			self:triggerOnce("e3_bench_crafted", {lineId}, true) -- 872
		end -- 872
		return -- 874
	end -- 874
	if key == "escort4" then -- 874
		if px >= ox + 190 and px <= ox + 460 then -- 874
			self:triggerOnce("e4_cliff", {"E4A", "E4B"}) -- 879
		end -- 879
		return -- 881
	end -- 881
	if key == "escort5" then -- 881
		if px >= ox + 180 and px <= ox + 420 then -- 881
			self:triggerOnce("e5_dawn", {"E5A", "E5B"}) -- 886
		end -- 886
		return -- 888
	end -- 888
	if key == "outside" then -- 888
		if not p.cartDocked and px >= ox + 170 and px <= ox + 280 then -- 888
			self:triggerOnce("o1_gate_silent", {"O1_GATE_SILENT"}) -- 894
		end -- 894
		local redClothBeat = events ~= nil and __TS__ArraySome( -- 896
			events.storyBeats, -- 896
			function(____, b) return b.beat == "red_cart_memory" end -- 896
		) -- 896
		if redClothBeat then -- 896
			self:triggerOnce("o2_red_cloth", {"O2_RED_CLOTH"}, true) -- 898
		end -- 898
		if px >= ox + 760 and px <= ox + 1020 then -- 898
			self:triggerOnce("o3_salt_wind", {"O3_WIND"}) -- 901
		end -- 901
		if interactPressed and px >= ox + 830 and px <= ox + 950 and math.abs(p.player.y) < 20 then -- 901
			if self:triggerOnce("opt_shell", {"OPT_SHELL"}, true) then -- 901
				if audio ~= nil then -- 901
					audio:playDiscoveryCue( -- 905
						"opt_shell", -- 905
						"assets/audio/discover/opt_shell_chime.ogg", -- 905
						0.86, -- 905
						audio:panForWorldX(px) -- 905
					) -- 905
				end -- 905
			end -- 905
		end -- 905
		return -- 908
	end -- 908
	if key == "village" then -- 908
		if not p.passed and px >= ox + 170 and px <= ox + 420 then -- 908
			self:triggerOnce("v1_scav_motives", {"V1_SCAV"}) -- 914
		end -- 914
		if not p.passed and p.player.crouch and px >= ox + 296 and px <= ox + 420 then -- 914
			if not self.triggeredBeats.v2_undertable_fear then -- 914
				self:showMuteCaption("knockTwo", 1.8) -- 919
			end -- 919
			self:triggerOnce("v2_undertable_fear", {"V2_UNDERTABLE"}) -- 921
		end -- 921
		if p.passed and px >= ox + 550 and px <= ox + 690 then -- 921
			self:triggerOnce("v3_grate_ask", {"D27", "D28", "D29", "V3_DENIAL"}, true) -- 925
		end -- 925
		return -- 927
	end -- 927
	if key == "forest" then -- 927
		if px >= ox + 680 and px <= ox + 1080 then -- 927
			self:triggerOnce("f2_forest_lonely", {"F2_LONELY"}) -- 933
		end -- 933
		local waterBeat = events ~= nil and __TS__ArraySome( -- 936
			events.storyBeats, -- 936
			function(____, b) return b.beat == "water_lantern" end -- 936
		) -- 936
		if waterBeat or px >= ox + 1190 then -- 936
			self:triggerOnce("f4_creek_lamp", {"F4_CREEK"}) -- 938
		end -- 938
		if interactPressed and px >= ox + 300 and px <= ox + 400 and p.player.crouch then -- 938
			if self:triggerOnce("opt_hollow", {"OPT_HOLLOW"}, true) then -- 938
				if audio ~= nil then -- 938
					audio:playDiscoveryCue( -- 942
						"opt_hollow", -- 942
						"assets/audio/discover/opt_hollow_leaves.ogg", -- 942
						0.82, -- 942
						audio:panForWorldX(px) -- 942
					) -- 942
				end -- 942
			end -- 942
		end -- 942
		return -- 945
	end -- 945
	if key == "tower" then -- 945
		if p.phase == "tower-wait" and interactPressed and px >= ox + 300 and px <= ox + 385 then -- 945
			if self:triggerOnce("opt_lantern", {"OPT_LANTERN"}, true) then -- 945
				if audio ~= nil then -- 945
					audio:playDiscoveryCue( -- 952
						"opt_lantern", -- 952
						"assets/audio/discover/opt_lantern_steady.ogg", -- 952
						0.84, -- 952
						audio:panForWorldX(px) -- 952
					) -- 952
				end -- 952
			end -- 952
		elseif p.phase == "tower-enter" then -- 952
			self:triggerOnce("t2_knock", {"D14", "D15"}, true) -- 956
		elseif p.phase == "tower-desk" then -- 956
			if p.storyRoute == "soldier" then -- 956
				self:triggerOnce("t3_soldier_talk", { -- 959
					"D53", -- 959
					"D54", -- 959
					"D16", -- 959
					"D17", -- 959
					"D63", -- 959
					"D64" -- 959
				}) -- 959
			else -- 959
				self:triggerOnce("t3_child_talk", {"D16", "D17", "D63", "D64"}) -- 962
			end -- 962
		elseif p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 then -- 962
			self:triggerOnce("t3_reunion_end", {"D55", "D56", "D65"}, true) -- 966
		end -- 966
	end -- 966
end -- 475
function NarrativeRenderer.prototype.speakerWorldX(self, p, line) -- 971
	local sp = speakerIdOf(line) -- 972
	if sp == "zhoushu" then -- 972
		if not p.childMode then -- 972
			return p.player.x -- 974
		end -- 974
		return p.partner.alive and p.partner.x or nil -- 975
	end -- 975
	if sp == "xiaoman" then -- 975
		if p.childMode then -- 975
			return p.player.x -- 978
		end -- 978
		if p.carryOn then -- 978
			return p.player.x -- 979
		end -- 979
		return p.partner.alive and p.partner.x or p.player.x -- 980
	end -- 980
	if sp == "raider" then -- 980
		local bestX -- 983
		local bestDist = 1000000000 -- 984
		local i = 0 -- 985
		do -- 985
			i = 0 -- 986
			while i < #p.enemies do -- 986
				local e = p.enemies[i + 1] -- 987
				if e.alive then -- 987
					local d = math.abs(e.x - p.player.x) -- 989
					if d < bestDist then -- 989
						bestDist = d -- 991
						bestX = e.x -- 992
					end -- 992
				end -- 992
				i = i + 1 -- 986
			end -- 986
		end -- 986
		return bestX -- 996
	end -- 996
	if sp == "scavenger" then -- 996
		return p.scavX > 0 and p.scavX or p.ox + 520 -- 999
	end -- 999
	if sp == "guard" then -- 999
		return p.ox + 600 -- 1002
	end -- 1002
	return nil -- 1004
end -- 971
function NarrativeRenderer.prototype.update(self, dt, p, events, interactPressed, audio) -- 1007
	if interactPressed == nil then -- 1007
		interactPressed = false -- 1007
	end -- 1007
	self.time = self.time + dt -- 1008
	if self.lastRoomKey ~= p.room.key then -- 1008
		self:onEnterRoom(p.room.key) -- 1010
	end -- 1010
	if self.muteCaptionT > 0 then -- 1010
		self.muteCaptionT = math.max(0, self.muteCaptionT - dt) -- 1013
	end -- 1013
	if events ~= nil and (events.shotFired or events.playerHit) then -- 1013
		self.recentShotT = 1.6 -- 1016
	elseif self.recentShotT > 0 then -- 1016
		self.recentShotT = math.max(0, self.recentShotT - dt) -- 1018
	end -- 1018
	if p:isStoryDialogActive() then -- 1018
		local curId = p:getCurrentStoryDialogId() -- 1023
		local d = dialogueById(curId) -- 1024
		self.storyDialogLine = d -- 1025
		local cueTag = (((p.storyDialogKey .. "#") .. tostring(p.storyDialogIdx)) .. ":") .. curId -- 1026
		if audio ~= nil and cueTag ~= self.lastStoryDialogCueKey then -- 1026
			self.lastStoryDialogCueKey = cueTag -- 1028
			if d ~= nil and d.voiced ~= true then -- 1028
				audio:playDialogueCue( -- 1030
					speakerIdOf(d), -- 1030
					self:speakerWorldX(p, d), -- 1030
					d.urgent == true -- 1030
				) -- 1030
			end -- 1030
		end -- 1030
		local target = 0.65 -- 1033
		self.letterbox = self.letterbox + (target - self.letterbox) * math.min(1, dt * 5) -- 1034
		if self.bannerT > 0 then -- 1034
			self.bannerT = math.max(0, self.bannerT - dt) -- 1036
		end -- 1036
		if self.wipeT > 0 then -- 1036
			self.wipeT = math.max(0, self.wipeT - dt * 2.4) -- 1039
		end -- 1039
		return -- 1041
	end -- 1041
	self.lastStoryDialogCueKey = "" -- 1043
	self.storyDialogLine = nil -- 1044
	local hadActiveLine = self.activeLine ~= nil -- 1046
	if self.activeLine ~= nil then -- 1046
		local holdBark = dialogueTierOf(self.activeLine) == "bark" and self.activeLine.urgent ~= true and self:isCombatHot(p) -- 1048
		if not holdBark then -- 1048
			self.activeLineElapsed = self.activeLineElapsed + dt -- 1052
			self.activeLineT = self.activeLineT - dt -- 1053
			if self.activeLineT <= 0 then -- 1053
				local next = table.remove(self.queuedLines, 1) -- 1055
				self:setActiveLine(next) -- 1056
			end -- 1056
		end -- 1056
	end -- 1056
	self:stepScriptedBeats(p, events, interactPressed, audio) -- 1060
	if p.room.key == "tower" and p.phase == "tower-desk" and not p.towerHanded then -- 1060
		local deskTalkStarted = self.triggeredBeats.t3_child_talk == true or self.triggeredBeats.t3_soldier_talk == true -- 1064
		if deskTalkStarted and hadActiveLine and self.activeLine == nil and #self.queuedLines == 0 and not self.towerDeskTalkFinished then -- 1064
			self.towerDeskTalkFinished = true -- 1066
			self.guideChangeT = 0.45 -- 1067
		end -- 1067
	else -- 1067
		self.towerDeskTalkFinished = false -- 1070
	end -- 1070
	if audio ~= nil and self.activeLine ~= nil and self.activeLineSeq ~= self.lastCuedSeq then -- 1070
		self.lastCuedSeq = self.activeLineSeq -- 1075
		if self.activeLine.voiced ~= true then -- 1075
			audio:playDialogueCue( -- 1077
				speakerIdOf(self.activeLine), -- 1078
				self:speakerWorldX(p, self.activeLine), -- 1079
				self.activeLine.urgent == true -- 1080
			) -- 1080
		end -- 1080
	end -- 1080
	local wantCinema = (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-give" or (p.room.key == "gate" or p.room.key == "city_night") and (p.phase == "gate-farewell" or p.phase == "gate-count" or p.phase == "gate-wait" or p.phase == "gate-hand") or p.reloadOpen or p.room.key == "tower" and (p.phase == "tower-knock" or p.phase == "tower-given" or p.phase == "tower-end") or p.room.key == "museum" -- 1086
	local target = wantCinema and 1 or 0 -- 1092
	self.letterbox = self.letterbox + (target - self.letterbox) * math.min(1, dt * 4.5) -- 1093
	if p.room.key == "tower" and p.phase ~= "tower-wait" then -- 1093
		self.bannerT = 0 -- 1097
	end -- 1097
	if p.room.key == "prologue" or p.room.key == "city_night" then -- 1097
		if self.lastProloguePhase == "prologue-give" and p.phase == "prologue-follow" then -- 1097
			self.notePeekT = 2.8 -- 1102
		end -- 1102
		self.lastProloguePhase = p.phase -- 1104
	end -- 1104
	if self.notePeekT > 0 then -- 1104
		self.notePeekT = math.max(0, self.notePeekT - dt) -- 1107
	end -- 1107
	if self.bannerT > 0 then -- 1107
		self.bannerT = math.max(0, self.bannerT - dt) -- 1110
	end -- 1110
	if self.wipeT > 0 then -- 1110
		self.wipeT = math.max(0, self.wipeT - dt * 2.4) -- 1113
	end -- 1113
	if self.guideChangeT > 0 then -- 1113
		self.guideChangeT = math.max(0, self.guideChangeT - dt) -- 1116
	end -- 1116
	if self.roleSwitchT > 0 then -- 1116
		self.roleSwitchT = math.max(0, self.roleSwitchT - dt) -- 1119
	end -- 1119
end -- 1007
function NarrativeRenderer.prototype.drawPortraitBandGuidance(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, hasRouteTrackTop, precomputedGuide) -- 1127
	if hasRouteTrackTop == nil then -- 1127
		hasRouteTrackTop = false -- 1140
	end -- 1140
	if p.paused or p.craftBench.active or p.reloadOpen and p.room.key ~= "tutorial" or p:isStoryDialogActive() then -- 1140
		return -- 1144
	end -- 1144
	local bandCy = math.max(122, h * 0.5) -- 1148
	if self.activeLine ~= nil then -- 1148
		local dlgCy = math.max( -- 1150
			44, -- 1150
			math.min(64, h * 0.16) -- 1150
		) -- 1150
		local dlgMaxW = w - 40 - safe.left - safe.right -- 1151
		local probe = layoutCinematicDialogue({ -- 1152
			text = self.activeLine.text, -- 1153
			who = self.activeLine.who, -- 1154
			hasSub = false, -- 1155
			cx = w * 0.5, -- 1156
			cy = dlgCy, -- 1157
			maxW = dlgMaxW -- 1158
		}) -- 1158
		if probe.topY + 18 > bandCy - 22 then -- 1158
			return -- 1161
		end -- 1161
	end -- 1161
	self:drawGuidanceStrip( -- 1164
		uiDraw, -- 1165
		uiInkDraw, -- 1166
		uiGlow, -- 1167
		art, -- 1168
		texts, -- 1169
		p, -- 1170
		w, -- 1171
		h, -- 1172
		assistHintsEnabled, -- 1173
		inputMode, -- 1174
		gamepadLayout, -- 1175
		safe, -- 1176
		hasRouteTrackTop, -- 1177
		precomputedGuide, -- 1178
		true, -- 1179
		bandCy, -- 1180
		w - 40 - safe.left - safe.right -- 1181
	) -- 1181
end -- 1127
function NarrativeRenderer.prototype.drawPortraitBandDialogue(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe) -- 1189
	if p.paused then -- 1189
		return -- 1203
	end -- 1203
	if p:isStoryDialogActive() then -- 1203
		self:drawInteractiveStoryDialog( -- 1206
			uiDraw, -- 1206
			uiInkDraw, -- 1206
			uiGlow, -- 1206
			art, -- 1206
			texts, -- 1206
			p, -- 1206
			w, -- 1206
			h, -- 1206
			inputMode, -- 1206
			gamepadLayout, -- 1206
			safe, -- 1206
			math.max(50, h * 0.18) -- 1206
		) -- 1206
		return -- 1207
	end -- 1207
	if self.activeLine == nil then -- 1207
		return -- 1210
	end -- 1210
	local sp = speakerIdOf(self.activeLine) -- 1212
	local tier = dialogueTierOf(self.activeLine) -- 1213
	if tier == "bark" and self.activeLine.urgent ~= true and self:isCombatHot(p) then -- 1213
		return -- 1215
	end -- 1215
	local cx = w * 0.5 -- 1217
	local cy = math.max( -- 1218
		44, -- 1218
		math.min(70, h * 0.16) -- 1218
	) -- 1218
	____exports.drawCinematicDialoguePanel( -- 1219
		uiDraw, -- 1219
		uiInkDraw, -- 1219
		uiGlow, -- 1219
		art, -- 1219
		texts, -- 1219
		{ -- 1219
			speaker = sp, -- 1220
			who = self.activeLine.who, -- 1221
			text = self.activeLine.text, -- 1222
			alpha = 0.98, -- 1223
			elapsed = self.activeLineElapsed, -- 1224
			cx = cx, -- 1225
			cy = cy, -- 1226
			maxW = w - 56 - safe.left - safe.right, -- 1227
			slotPrefix = "band_dlg", -- 1228
			pulsePhase = self.time -- 1229
		} -- 1229
	) -- 1229
end -- 1189
function NarrativeRenderer.prototype.draw(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, cam, uiScale, worldPromptActive, in3D, hasRouteTrackTop, precomputedGuide, skipDialogForBand) -- 1233
	if assistHintsEnabled == nil then -- 1233
		assistHintsEnabled = true -- 1242
	end -- 1242
	if inputMode == nil then -- 1242
		inputMode = "kbm" -- 1243
	end -- 1243
	if gamepadLayout == nil then -- 1243
		gamepadLayout = "xbox" -- 1244
	end -- 1244
	if safe == nil then -- 1244
		safe = ZERO_SAFE_INSETS -- 1245
	end -- 1245
	if uiScale == nil then -- 1245
		uiScale = 1 -- 1247
	end -- 1247
	if worldPromptActive == nil then -- 1247
		worldPromptActive = false -- 1248
	end -- 1248
	if in3D == nil then -- 1248
		in3D = false -- 1249
	end -- 1249
	if hasRouteTrackTop == nil then -- 1249
		hasRouteTrackTop = false -- 1250
	end -- 1250
	if skipDialogForBand == nil then -- 1250
		skipDialogForBand = false -- 1253
	end -- 1253
	if self.letterbox > 0.01 then -- 1253
		local barH = math.floor(70 * self.letterbox + 0.5) -- 1257
		uiDraw:drawRect( -- 1258
			Rect(0, h - barH, w, barH), -- 1258
			Color(8, 10, 16, 242) -- 1258
		) -- 1258
		uiDraw:drawRect( -- 1259
			Rect(0, 0, w, barH), -- 1259
			Color(8, 10, 16, 242) -- 1259
		) -- 1259
		uiInkDraw:drawSegment( -- 1260
			Vec2(0, h - barH), -- 1260
			Vec2(w, h - barH), -- 1260
			0.7, -- 1260
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 1260
		) -- 1260
		uiInkDraw:drawSegment( -- 1261
			Vec2(0, barH), -- 1261
			Vec2(w, barH), -- 1261
			0.7, -- 1261
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 1261
		) -- 1261
	end -- 1261
	if (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-count" then -- 1261
		self:drawGateCountOverlay( -- 1266
			uiDraw, -- 1266
			uiInkDraw, -- 1266
			art, -- 1266
			texts, -- 1266
			p, -- 1266
			w, -- 1266
			h -- 1266
		) -- 1266
	end -- 1266
	local showRegistry = not in3D and p.room.key == "tower" and (p.phase == "tower-end" or p.phase == "tower-given" and p.phaseTick >= 120) -- 1270
	if showRegistry then -- 1270
		self:drawTowerRegistryCard( -- 1272
			uiDraw, -- 1272
			uiInkDraw, -- 1272
			uiGlow, -- 1272
			art, -- 1272
			texts, -- 1272
			p, -- 1272
			w, -- 1272
			h, -- 1272
			assistHintsEnabled, -- 1272
			inputMode, -- 1272
			gamepadLayout -- 1272
		) -- 1272
	end -- 1272
	if not p.paused and not showRegistry then -- 1272
		if p:isStoryDialogActive() then -- 1272
			if not skipDialogForBand then -- 1272
				self:drawInteractiveStoryDialog( -- 1279
					uiDraw, -- 1279
					uiInkDraw, -- 1279
					uiGlow, -- 1279
					art, -- 1279
					texts, -- 1279
					p, -- 1279
					w, -- 1279
					h, -- 1279
					inputMode, -- 1279
					gamepadLayout, -- 1279
					safe -- 1279
				) -- 1279
			end -- 1279
		else -- 1279
			if cam ~= nil and self.letterbox < 0.35 then -- 1279
				self:drawDiscoveryMarkers( -- 1283
					uiDraw, -- 1283
					uiInkDraw, -- 1283
					uiGlow, -- 1283
					art, -- 1283
					texts, -- 1283
					p, -- 1283
					cam, -- 1283
					uiScale, -- 1283
					assistHintsEnabled, -- 1283
					inputMode, -- 1283
					gamepadLayout, -- 1283
					w, -- 1283
					h, -- 1283
					safe -- 1283
				) -- 1283
			end -- 1283
			if not skipDialogForBand then -- 1283
				self:drawGuidanceStrip( -- 1286
					uiDraw, -- 1286
					uiInkDraw, -- 1286
					uiGlow, -- 1286
					art, -- 1286
					texts, -- 1286
					p, -- 1286
					w, -- 1286
					h, -- 1286
					assistHintsEnabled, -- 1286
					inputMode, -- 1286
					gamepadLayout, -- 1286
					safe, -- 1286
					hasRouteTrackTop, -- 1286
					precomputedGuide -- 1286
				) -- 1286
				self:drawDialogueStrip( -- 1287
					uiDraw, -- 1287
					uiInkDraw, -- 1287
					uiGlow, -- 1287
					art, -- 1287
					texts, -- 1287
					p, -- 1287
					w, -- 1287
					h, -- 1287
					inputMode, -- 1287
					safe, -- 1287
					cam, -- 1287
					uiScale, -- 1287
					worldPromptActive -- 1287
				) -- 1287
			end -- 1287
			if self.notePeekT > 0 and (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-follow" then -- 1287
				self:drawNeedleNotePeek( -- 1290
					uiDraw, -- 1290
					uiInkDraw, -- 1290
					art, -- 1290
					texts, -- 1290
					w, -- 1290
					h, -- 1290
					safe -- 1290
				) -- 1290
			end -- 1290
		end -- 1290
	end -- 1290
	if self.bannerT > 0 and not p.paused and not p:isStoryDialogActive() then -- 1290
		self:drawAreaBanner( -- 1297
			uiDraw, -- 1297
			uiInkDraw, -- 1297
			art, -- 1297
			texts, -- 1297
			p.room.key, -- 1297
			w, -- 1297
			h, -- 1297
			safe -- 1297
		) -- 1297
	end -- 1297
	if self.wipeT > 0.01 then -- 1297
		local k = math.min(1, self.wipeT * (in3D and 0.95 or 1.15)) -- 1302
		local a = math.floor((in3D and 196 or 255) * k * k + 0.5) -- 1303
		uiDraw:drawRect( -- 1304
			Rect(0, 0, w, h), -- 1304
			Color(9, 11, 17, a) -- 1304
		) -- 1304
		if not in3D then -- 1304
			art:tryPlace( -- 1306
				"ink_petal_mist", -- 1306
				"wipe_mist", -- 1306
				w * 0.5, -- 1306
				h * 0.5, -- 1306
				w * 0.65, -- 1306
				h * 0.65, -- 1306
				{ -- 1306
					color = toColor(PALETTE.inkMist), -- 1307
					opacity = 0.2 * self.wipeT, -- 1307
					layer = 5 -- 1307
				} -- 1307
			) -- 1307
		end -- 1307
	end -- 1307
end -- 1233
function NarrativeRenderer.prototype.drawCutsceneDialogue(self, uiDraw, uiInkDraw, art, texts, p, w, h, safe, uiGlow) -- 1318
	if safe == nil then -- 1318
		safe = ZERO_SAFE_INSETS -- 1326
	end -- 1326
	if p.paused then -- 1326
		return -- 1330
	end -- 1330
	local key = p.room.key -- 1332
	local allowDialogue = (key == "prologue" or key == "city_night") and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide" and self.activeLine ~= nil and self.activeLine.id == "D34" or p.phase == "prologue-give") or (key == "gate" or key == "city_night") and p.phase == "gate-wait" or key == "tower" and p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 -- 1333
	local cx = w * 0.5 -- 1343
	local cy = ((key == "gate" or key == "city_night") and p.phase == "gate-wait" and 78 or 54) + safe.bottom * 0.5 -- 1344
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 1344
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 1347
		local capY = cy + 52 -- 1348
		drawSilkVeil( -- 1349
			uiDraw, -- 1349
			art, -- 1349
			"cut_mute_veil", -- 1349
			cx, -- 1349
			capY, -- 1349
			172, -- 1349
			26, -- 1349
			PALETTE.inkWarm, -- 1349
			0.76 * capAlpha, -- 1349
			0 -- 1349
		) -- 1349
		texts:put( -- 1350
			"xs", -- 1350
			self.muteCaption, -- 1350
			cx, -- 1350
			capY, -- 1350
			toColor(PALETTE.amberCore), -- 1350
			0.5, -- 1350
			0.5, -- 1350
			"Center", -- 1350
			1.4, -- 1350
			0.94 * capAlpha, -- 1350
			0.08 -- 1350
		) -- 1350
	end -- 1350
	if not allowDialogue or self.activeLine == nil then -- 1350
		return -- 1354
	end -- 1354
	self.lastRenderMode = "cinematic" -- 1356
	local sp = speakerIdOf(self.activeLine) -- 1357
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1358
	____exports.drawCinematicDialoguePanel( -- 1359
		uiDraw, -- 1359
		uiInkDraw, -- 1359
		uiGlow, -- 1359
		art, -- 1359
		texts, -- 1359
		{ -- 1359
			speaker = sp, -- 1360
			who = self.activeLine.who, -- 1361
			text = self.activeLine.text, -- 1362
			urgent = self.activeLine.urgent == true, -- 1363
			alpha = fadeOut, -- 1364
			elapsed = self.activeLineElapsed, -- 1365
			cx = cx, -- 1366
			cy = cy, -- 1367
			maxW = w - 56 - safe.left - safe.right, -- 1368
			slotPrefix = "cut_dlg", -- 1369
			pulsePhase = self.time -- 1370
		} -- 1370
	) -- 1370
end -- 1318
function NarrativeRenderer.prototype.isCombatNoiseFlash(self, fl) -- 1375
	return fl == "命中" or fl == "打空" or fl == "翻滚" or fl == "翻滚结束" or (string.find(fl, "敌兵出现", nil, true) or 0) - 1 == 0 or (string.find(fl, "盾面挡下", nil, true) or 0) - 1 == 0 -- 1376
end -- 1375
function NarrativeRenderer.prototype.isKeyHintSegment(self, seg) -- 1384
	return (string.find(seg, "按 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "点 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Shift", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Ctrl", nil, true) or 0) - 1 >= 0 or (string.find(seg, "A/D", nil, true) or 0) - 1 >= 0 or (string.find(seg, "限时", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 再玩", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拉开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 敲", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 递", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 送", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 交", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拿", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 选", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 1", nil, true) or 0) - 1 >= 0 -- 1385
end -- 1384
function NarrativeRenderer.prototype.stripKeyHintClause(self, fl) -- 1407
	if not self:isKeyHintSegment(fl) then -- 1407
		return fl -- 1409
	end -- 1409
	local parts = __TS__StringSplit(fl, " · ") -- 1411
	if #parts <= 1 then -- 1411
		return "" -- 1413
	end -- 1413
	local kept = {} -- 1415
	local i = 0 -- 1416
	do -- 1416
		i = 0 -- 1417
		while i < #parts do -- 1417
			local seg = __TS__StringTrim(parts[i + 1]) -- 1418
			if seg ~= "" and not self:isKeyHintSegment(seg) then -- 1418
				kept[#kept + 1] = seg -- 1420
			end -- 1420
			i = i + 1 -- 1417
		end -- 1417
	end -- 1417
	return table.concat(kept, " · ") -- 1423
end -- 1407
function NarrativeRenderer.prototype.splitInlineKeySegments(self, text) -- 1426
	local out = {} -- 1427
	local cursor = 0 -- 1428
	while cursor < #text do -- 1428
		local lb = (string.find( -- 1430
			text, -- 1430
			"[", -- 1430
			math.max(cursor + 1, 1), -- 1430
			true -- 1430
		) or 0) - 1 -- 1430
		if lb < 0 then -- 1430
			out[#out + 1] = { -- 1432
				isKey = false, -- 1432
				value = __TS__StringSlice(text, cursor) -- 1432
			} -- 1432
			break -- 1433
		end -- 1433
		local rb = (string.find( -- 1435
			text, -- 1435
			"]", -- 1435
			math.max(lb + 1 + 1, 1), -- 1435
			true -- 1435
		) or 0) - 1 -- 1435
		if rb < 0 or rb - lb - 1 <= 0 or rb - lb - 1 > 16 then -- 1435
			out[#out + 1] = { -- 1437
				isKey = false, -- 1437
				value = __TS__StringSlice(text, cursor) -- 1437
			} -- 1437
			break -- 1438
		end -- 1438
		if lb > cursor then -- 1438
			out[#out + 1] = { -- 1441
				isKey = false, -- 1441
				value = __TS__StringSlice(text, cursor, lb) -- 1441
			} -- 1441
		end -- 1441
		out[#out + 1] = { -- 1443
			isKey = true, -- 1443
			value = __TS__StringSlice(text, lb + 1, rb) -- 1443
		} -- 1443
		cursor = rb + 1 -- 1444
	end -- 1444
	return out -- 1446
end -- 1426
function NarrativeRenderer.prototype.measureInlineSegments(self, segs, fontSize) -- 1449
	local total = 0 -- 1450
	local i = 0 -- 1451
	do -- 1451
		i = 0 -- 1452
		while i < #segs do -- 1452
			local seg = segs[i + 1] -- 1453
			if seg.isKey then -- 1453
				total = total + (math.max( -- 1455
					24, -- 1455
					visualTextWidth(seg.value, 14) + 14 -- 1455
				) + 6) -- 1455
			else -- 1455
				total = total + visualTextWidth(seg.value, fontSize) -- 1457
			end -- 1457
			i = i + 1 -- 1452
		end -- 1452
	end -- 1452
	return total -- 1460
end -- 1449
function NarrativeRenderer.prototype.drawInlineSegments(self, uiInkDraw, texts, segs, startX, cy, bucket, fontSize, accent, textCol, alpha, urgent) -- 1463
	local x = startX -- 1476
	local i = 0 -- 1477
	do -- 1477
		i = 0 -- 1478
		while i < #segs do -- 1478
			local seg = segs[i + 1] -- 1479
			if seg.isKey then -- 1479
				local kw = math.max( -- 1481
					24, -- 1481
					visualTextWidth(seg.value, 14) + 14 -- 1481
				) -- 1481
				drawSilkKeycap( -- 1482
					uiInkDraw, -- 1482
					texts, -- 1482
					x + 3, -- 1482
					cy - 10, -- 1482
					kw, -- 1482
					20, -- 1482
					seg.value, -- 1482
					accent, -- 1482
					alpha, -- 1482
					urgent -- 1482
				) -- 1482
				x = x + (kw + 6) -- 1483
			elseif seg.value ~= "" then -- 1483
				texts:put( -- 1485
					bucket, -- 1485
					seg.value, -- 1485
					x, -- 1485
					cy, -- 1485
					toColor(textCol), -- 1485
					0, -- 1485
					0.5, -- 1485
					"Left", -- 1485
					0.4, -- 1485
					0.98 * alpha, -- 1485
					0.12 -- 1485
				) -- 1485
				x = x + visualTextWidth(seg.value, fontSize) -- 1486
			end -- 1486
			i = i + 1 -- 1478
		end -- 1478
	end -- 1478
end -- 1463
function NarrativeRenderer.prototype.drawPrologueEscapeGuide(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe, guide) -- 1492
	self:drawGuidanceStrip( -- 1506
		uiDraw, -- 1506
		uiInkDraw, -- 1506
		uiGlow, -- 1506
		art, -- 1506
		texts, -- 1506
		p, -- 1506
		w, -- 1506
		h, -- 1506
		true, -- 1506
		inputMode, -- 1506
		gamepadLayout, -- 1506
		safe, -- 1506
		false, -- 1506
		guide, -- 1506
		true -- 1506
	) -- 1506
end -- 1492
function NarrativeRenderer.prototype.drawGuidanceStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, hasRouteTrackTop, precomputedGuide, ignoreLetterbox, bandCyOverride, cardMaxWOverride) -- 1516
	if hasRouteTrackTop == nil then -- 1516
		hasRouteTrackTop = false -- 1529
	end -- 1529
	if ignoreLetterbox == nil then -- 1529
		ignoreLetterbox = false -- 1531
	end -- 1531
	if not ignoreLetterbox and self.letterbox > 0.45 then -- 1531
		return -- 1536
	end -- 1536
	if p.craftBench.active or p.reloadOpen and p.room.key ~= "tutorial" then -- 1536
		return -- 1539
	end -- 1539
	local rawGuide = self:resolveGuideWithFlash(p, assistHintsEnabled, precomputedGuide) -- 1541
	local guide = p.room.key == "tower" and p.phase == "tower-desk" and self.towerDeskTalkFinished and __TS__ObjectAssign({}, rawGuide, {urgent = true}) or rawGuide -- 1542
	if guide.headline == "" then -- 1542
		return -- 1546
	end -- 1546
	local text = assistHintsEnabled and getActiveTarget():adaptHintSentence(guide.headline, inputMode, gamepadLayout) or guide.headline -- 1548
	local hasGateTopHud = (p.room.key == "gate" or p.room.key == "city_night") and (p.phase == "gate-idle" or p.phase == "gate-hold" or p.phase == "gate-wait" or p.phase == "gate-hand") -- 1552
	local hasTalentTopHud = #p:getStoryTalentOffers() > 0 and not p.craftBench.active and not p.reloadOpen -- 1554
	if hasTalentTopHud and not guide.urgent then -- 1554
		return -- 1556
	end -- 1556
	local cx = w * 0.5 -- 1559
	local topOffset = hasGateTopHud and 114 or (hasRouteTrackTop and 74 or 46) -- 1560
	local alpha = self.bannerT > 1.8 and not guide.urgent and 0.58 or 0.96 -- 1561
	if not assistHintsEnabled then -- 1561
		local cy = bandCyOverride ~= nil and bandCyOverride or h - topOffset - safe.top -- 1565
		local hasCue = guide.cue ~= "" -- 1566
		local maxStripW = cardMaxWOverride ~= nil and math.max(240, cardMaxWOverride) or math.max(240, w - 360 - safe.left - safe.right) -- 1567
		local availW = math.max(120, maxStripW - 76 - (hasCue and 36 or 0)) -- 1570
		local wrappedQuiet = wrapBlock(text, availW, 15, 0.6) -- 1571
		local contentW = wrappedQuiet.maxWidth + (hasCue and 36 or 0) -- 1572
		local stripW = math.min( -- 1573
			maxStripW, -- 1573
			math.max(240, contentW + 76) -- 1573
		) -- 1573
		local stripH = 30 + (#wrappedQuiet.lines - 1) * 20 -- 1574
		drawSilkVeil( -- 1575
			uiDraw, -- 1575
			art, -- 1575
			"guide_top_veil", -- 1575
			cx, -- 1575
			cy, -- 1575
			stripW, -- 1575
			stripH, -- 1575
			guide.urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 1575
			0.68 * alpha, -- 1575
			-1 -- 1575
		) -- 1575
		drawHairline( -- 1576
			uiInkDraw, -- 1576
			art, -- 1576
			"guide_top_line", -- 1576
			cx, -- 1576
			cy + stripH * 0.5 - 2, -- 1576
			stripW * 0.56, -- 1576
			guide.urgent and PALETTE.rouge or PALETTE.silkDim, -- 1576
			(guide.urgent and 0.64 or 0.34) * alpha, -- 1576
			false, -- 1576
			2 -- 1576
		) -- 1576
		local lineStartY = cy + (#wrappedQuiet.lines - 1) * 10 -- 1577
		if hasCue then -- 1577
			local startX = cx - contentW * 0.5 -- 1579
			local cueCol = guide.urgent and PALETTE.rouge or (p.childMode and PALETTE.amber or PALETTE.cyan) -- 1580
			drawBlossomDot( -- 1581
				uiInkDraw, -- 1581
				art, -- 1581
				"guide_cue_dot", -- 1581
				startX + 4, -- 1581
				cy, -- 1581
				8, -- 1581
				cueCol, -- 1581
				0.88 * alpha, -- 1581
				4 -- 1581
			) -- 1581
			texts:put( -- 1582
				"xs", -- 1582
				guide.cue, -- 1582
				startX + 18, -- 1582
				cy, -- 1582
				toColor(guide.urgent and PALETTE.crimsonCore or cueCol), -- 1582
				0.5, -- 1582
				0.5, -- 1582
				"Center", -- 1582
				0, -- 1582
				0.94 * alpha, -- 1582
				0.08 -- 1582
			) -- 1582
			uiInkDraw:drawSegment( -- 1583
				Vec2(startX + 29, cy - 6), -- 1583
				Vec2(startX + 29, cy + 6), -- 1583
				0.65, -- 1583
				toColor(PALETTE.silkDim, 95 * alpha) -- 1583
			) -- 1583
			local qi = 0 -- 1584
			do -- 1584
				qi = 0 -- 1585
				while qi < #wrappedQuiet.lines do -- 1585
					texts:put( -- 1586
						"xs", -- 1586
						wrappedQuiet.lines[qi + 1], -- 1586
						startX + 36, -- 1586
						lineStartY - qi * 20, -- 1586
						toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1586
						0, -- 1586
						0.5, -- 1586
						"Left", -- 1586
						0.6, -- 1586
						0.94 * alpha, -- 1586
						0.08 -- 1586
					) -- 1586
					qi = qi + 1 -- 1585
				end -- 1585
			end -- 1585
		else -- 1585
			local qi = 0 -- 1589
			do -- 1589
				qi = 0 -- 1590
				while qi < #wrappedQuiet.lines do -- 1590
					texts:put( -- 1591
						"xs", -- 1591
						wrappedQuiet.lines[qi + 1], -- 1591
						cx, -- 1591
						lineStartY - qi * 20, -- 1591
						toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1591
						0.5, -- 1591
						0.5, -- 1591
						"Center", -- 1591
						0.6, -- 1591
						0.92 * alpha, -- 1591
						0.08 -- 1591
					) -- 1591
					qi = qi + 1 -- 1590
				end -- 1590
			end -- 1590
		end -- 1590
		return -- 1594
	end -- 1594
	if text ~= self.lastGuideText then -- 1594
		if self.lastGuideText ~= "" then -- 1594
			self.guideChangeT = 0.45 -- 1600
		end -- 1600
		self.lastGuideText = text -- 1602
	end -- 1602
	if self.lastActorRole ~= "" and self.lastActorRole ~= guide.actorRole then -- 1602
		self.roleSwitchT = 1.4 -- 1605
	end -- 1605
	self.lastActorRole = guide.actorRole -- 1607
	local changePop = self.guideChangeT > 0 and math.sin(self.guideChangeT / 0.45 * math.pi) or 0 -- 1609
	local cy = bandCyOverride ~= nil and bandCyOverride - changePop * 3.5 or h - topOffset - safe.top - changePop * 3.5 -- 1610
	local isChild = guide.actorRole == "xiaoman" -- 1614
	local roleLabel = isChild and "满 · 小满" or "戍 · 周戍" -- 1615
	local roleAccent = isChild and PALETTE.amber or PALETTE.cyan -- 1616
	local cardAccent = guide.urgent and PALETTE.rouge or roleAccent -- 1617
	local roleW = 84 -- 1618
	local cueW = guide.cue ~= "" and 30 or 0 -- 1619
	local hasSteps = guide.stepProgress ~= nil and guide.stepProgress.total > 1 -- 1620
	local stepCount = hasSteps and math.min(6, guide.stepProgress.total) or 0 -- 1621
	local stepW = hasSteps and stepCount * 12 + 38 or 0 -- 1622
	local maxCardW = cardMaxWOverride ~= nil and math.max(300, cardMaxWOverride) or math.max(360, w - 410 - safe.left - safe.right) -- 1624
	local segs = self:splitInlineKeySegments(text) -- 1627
	local bucket = "sm" -- 1628
	local fontSize = 18 -- 1629
	local textW = self:measureInlineSegments(segs, fontSize) -- 1630
	local chromeW = 16 + roleW + 10 + cueW + (hasSteps and stepW + 14 or 0) + 18 -- 1631
	if chromeW + textW > maxCardW then -- 1631
		bucket = "xs" -- 1633
		fontSize = 15 -- 1634
		textW = self:measureInlineSegments(segs, fontSize) -- 1635
	end -- 1635
	local wrappedBody = chromeW + textW > maxCardW and wrapBlock( -- 1637
		text, -- 1638
		math.max(120, maxCardW - chromeW), -- 1638
		15, -- 1638
		0.6 -- 1638
	) or nil -- 1638
	local effectiveTextW = wrappedBody ~= nil and wrappedBody.maxWidth or textW -- 1640
	local cardW = math.min( -- 1641
		maxCardW, -- 1641
		math.max(300, chromeW + effectiveTextW) -- 1641
	) -- 1641
	local cardH = wrappedBody ~= nil and 40 + math.max(0, #wrappedBody.lines - 1) * 19 or 40 -- 1642
	local badgeReserve = bandCyOverride ~= nil and 20 + math.max(0, safe.right) or 300 + math.max(0, safe.right) -- 1644
	local edgeMargin = (bandCyOverride ~= nil and 20 or 24) + math.max(0, safe.left) -- 1647
	local leftBound = math.max(edgeMargin, w - badgeReserve - cardW) -- 1648
	local leftX = math.max( -- 1649
		edgeMargin, -- 1649
		math.min(cx - cardW * 0.5, leftBound) -- 1649
	) -- 1649
	local botY = cy - cardH * 0.5 -- 1650
	local fillCol = guide.urgent and Color( -- 1653
		36, -- 1654
		16, -- 1654
		20, -- 1654
		math.floor(234 * alpha + 0.5) -- 1654
	) or Color( -- 1654
		12, -- 1655
		16, -- 1655
		24, -- 1655
		math.floor(226 * alpha + 0.5) -- 1655
	) -- 1655
	local borderCol = toColor(cardAccent, (guide.urgent and 215 or 155) * alpha) -- 1656
	uiDraw:drawRect( -- 1657
		Rect(leftX, botY, cardW, cardH), -- 1657
		fillCol, -- 1657
		1, -- 1657
		borderCol -- 1657
	) -- 1657
	uiInkDraw:drawSegment( -- 1658
		Vec2(leftX + 6, botY + cardH - 1), -- 1658
		Vec2(leftX + cardW - 6, botY + cardH - 1), -- 1658
		0.9, -- 1658
		toColor(PALETTE.moonPale, 70 * alpha) -- 1658
	) -- 1658
	uiDraw:drawRect( -- 1661
		Rect(leftX, botY, 3.5, cardH), -- 1661
		toColor(cardAccent, 242 * alpha) -- 1661
	) -- 1661
	if changePop > 0.02 then -- 1661
		fillRadialGlow( -- 1663
			uiGlow, -- 1663
			leftX + 24, -- 1663
			cy, -- 1663
			56, -- 1663
			24, -- 1663
			toColor(cardAccent, 115 * changePop * alpha), -- 1663
			Color(cardAccent.r, cardAccent.g, cardAccent.b, 0), -- 1663
			12 -- 1663
		) -- 1663
	end -- 1663
	local cursorX = leftX + 12 -- 1667
	local switchPulse = self.roleSwitchT > 0 and 0.5 + 0.5 * math.sin(self.time * 10.5) or 0 -- 1668
	local roleBoxH = 24 -- 1669
	local roleBoxY = cy - roleBoxH * 0.5 -- 1670
	local roleBg = self.roleSwitchT > 0 and toColor(roleAccent, (92 + 68 * switchPulse) * alpha) or Color( -- 1671
		20, -- 1673
		26, -- 1673
		36, -- 1673
		math.floor(218 * alpha + 0.5) -- 1673
	) -- 1673
	uiDraw:drawRect( -- 1674
		Rect(cursorX, roleBoxY, roleW, roleBoxH), -- 1674
		roleBg, -- 1674
		self.roleSwitchT > 0 and 1.5 or 0.9, -- 1674
		toColor(roleAccent, (self.roleSwitchT > 0 and 250 or 195) * alpha) -- 1674
	) -- 1674
	if self.roleSwitchT > 0 then -- 1674
		fillRadialGlow( -- 1676
			uiGlow, -- 1676
			cursorX + roleW * 0.5, -- 1676
			cy, -- 1676
			52, -- 1676
			22, -- 1676
			toColor(roleAccent, 95 * switchPulse * alpha), -- 1676
			Color(roleAccent.r, roleAccent.g, roleAccent.b, 0), -- 1676
			12 -- 1676
		) -- 1676
	end -- 1676
	texts:put( -- 1678
		"xs", -- 1678
		roleLabel, -- 1678
		cursorX + roleW * 0.5, -- 1678
		cy, -- 1678
		toColor(isChild and PALETTE.amberCore or PALETTE.cyanCore), -- 1678
		0.5, -- 1678
		0.5, -- 1678
		"Center", -- 1678
		0.6, -- 1678
		0.98 * alpha, -- 1678
		0.08 -- 1678
	) -- 1678
	cursorX = cursorX + (roleW + 10) -- 1679
	if guide.cue ~= "" then -- 1679
		drawDiamond( -- 1683
			uiInkDraw, -- 1683
			cursorX + 9, -- 1683
			cy, -- 1683
			9.5, -- 1683
			9.5, -- 1683
			Color( -- 1683
				16, -- 1683
				20, -- 1683
				30, -- 1683
				math.floor(215 * alpha + 0.5) -- 1683
			), -- 1683
			1, -- 1683
			toColor(cardAccent, 210 * alpha) -- 1683
		) -- 1683
		texts:put( -- 1684
			"xs", -- 1684
			guide.cue, -- 1684
			cursorX + 9, -- 1684
			cy, -- 1684
			toColor(guide.urgent and PALETTE.crimsonCore or cardAccent), -- 1684
			0.5, -- 1684
			0.5, -- 1684
			"Center", -- 1684
			0, -- 1684
			0.98 * alpha, -- 1684
			0.08 -- 1684
		) -- 1684
		cursorX = cursorX + cueW -- 1685
	end -- 1685
	local textCol = guide.urgent and PALETTE.crimsonCore or PALETTE.textBright -- 1689
	if wrappedBody ~= nil then -- 1689
		local topLineY = cy + (#wrappedBody.lines - 1) * 9.5 -- 1691
		local wi = 0 -- 1692
		do -- 1692
			wi = 0 -- 1693
			while wi < #wrappedBody.lines do -- 1693
				texts:put( -- 1694
					"xs", -- 1694
					wrappedBody.lines[wi + 1], -- 1694
					cursorX, -- 1694
					topLineY - wi * 19, -- 1694
					toColor(textCol), -- 1694
					0, -- 1694
					0.5, -- 1694
					"Left", -- 1694
					0.6, -- 1694
					0.98 * alpha, -- 1694
					0.08 -- 1694
				) -- 1694
				wi = wi + 1 -- 1693
			end -- 1693
		end -- 1693
	else -- 1693
		self:drawInlineSegments( -- 1697
			uiInkDraw, -- 1697
			texts, -- 1697
			segs, -- 1697
			cursorX, -- 1697
			cy, -- 1697
			bucket, -- 1697
			fontSize, -- 1697
			cardAccent, -- 1697
			textCol, -- 1697
			alpha, -- 1697
			guide.urgent -- 1697
		) -- 1697
	end -- 1697
	if hasSteps and guide.stepProgress ~= nil then -- 1697
		local sp = guide.stepProgress -- 1702
		local rightEnd = leftX + cardW - 12 -- 1703
		local stepStr = (tostring(sp.current) .. "/") .. tostring(sp.total) -- 1704
		texts:put( -- 1705
			"xs", -- 1705
			stepStr, -- 1705
			rightEnd, -- 1705
			cy, -- 1705
			toColor(cardAccent), -- 1705
			1, -- 1705
			0.5, -- 1705
			"Right", -- 1705
			0.4, -- 1705
			0.92 * alpha, -- 1705
			0.08 -- 1705
		) -- 1705
		local dotsRight = rightEnd - 28 -- 1706
		local k = 0 -- 1707
		do -- 1707
			k = 0 -- 1708
			while k < stepCount do -- 1708
				local dx = dotsRight - (stepCount - 1 - k) * 12 -- 1709
				local filled = k < sp.current -- 1710
				local current = k == sp.current - 1 -- 1711
				if filled then -- 1711
					drawDiamond( -- 1713
						uiInkDraw, -- 1713
						dx, -- 1713
						cy, -- 1713
						current and 4.2 or 3.4, -- 1713
						current and 4.2 or 3.4, -- 1713
						toColor(cardAccent, 240 * alpha) -- 1713
					) -- 1713
				else -- 1713
					drawDiamond( -- 1715
						uiInkDraw, -- 1715
						dx, -- 1715
						cy, -- 1715
						3.2, -- 1715
						3.2, -- 1715
						Color(0, 0, 0, 0), -- 1715
						0.9, -- 1715
						toColor(PALETTE.silkDim, 145 * alpha) -- 1715
					) -- 1715
				end -- 1715
				k = k + 1 -- 1708
			end -- 1708
		end -- 1708
	end -- 1708
end -- 1516
function NarrativeRenderer.prototype.resolveSpeakerAnchor(self, p, sp) -- 1722
	if sp == "zhoushu" then -- 1722
		if not p.childMode then -- 1722
			return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1725
		end -- 1725
		if p.partner.alive then -- 1725
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 24, depth = p.partner.depth} -- 1728
		end -- 1728
		return nil -- 1730
	end -- 1730
	if sp == "xiaoman" then -- 1730
		if p.childMode then -- 1730
			return {x = p.player.x, y = p.player.y + p.player.h + 22, depth = p.player.depth} -- 1734
		end -- 1734
		if p.carryOn then -- 1734
			return {x = p.player.x - p.player.facing * 10, y = p.player.y + p.player.h + 30, depth = p.player.depth} -- 1737
		end -- 1737
		if p.partner.alive then -- 1737
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 22, depth = p.partner.depth} -- 1744
		end -- 1744
		return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1746
	end -- 1746
	if sp == "raider" then -- 1746
		local best -- 1749
		local bestDist = 1000000000 -- 1750
		local i = 0 -- 1751
		do -- 1751
			i = 0 -- 1752
			while i < #p.enemies do -- 1752
				local e = p.enemies[i + 1] -- 1753
				if e.alive then -- 1753
					local d = math.abs(e.x - p.player.x) -- 1755
					if d < bestDist then -- 1755
						bestDist = d -- 1757
						best = {x = e.x, y = e.y + e.h + 22, depth = e.depth or 0} -- 1758
					end -- 1758
				end -- 1758
				i = i + 1 -- 1752
			end -- 1752
		end -- 1752
		return best -- 1762
	end -- 1762
	if sp == "scavenger" then -- 1762
		local sx = p.scavX > 0 and p.scavX or p.ox + 520 -- 1765
		return {x = sx, y = 84, depth = 0} -- 1766
	end -- 1766
	if sp == "guard" and p.room.key == "tower" then -- 1766
		local gx = p.phase == "tower-enter" and p.ox + 490 or p.ox + 605 -- 1769
		return {x = gx, y = 112, depth = 0} -- 1770
	end -- 1770
	return nil -- 1772
end -- 1722
function NarrativeRenderer.prototype.drawBarkBubble(self, uiDraw, uiInkDraw, uiGlow, art, texts, line, anchor, cam, uiScale, w, h, safe, worldPromptActive) -- 1780
	local sp = speakerIdOf(line) -- 1795
	local urgent = line.urgent == true -- 1796
	local accent = ____exports.speakerAccentOf(sp, urgent) -- 1797
	local enterK = math.max( -- 1798
		0, -- 1798
		math.min(1, self.activeLineElapsed / 0.14) -- 1798
	) -- 1798
	local ease = 1 - (1 - enterK) * (1 - enterK) -- 1799
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1800
	local alpha = (0.28 + 0.72 * ease) * fadeOut -- 1801
	local pt = cam:worldToScreen(anchor.x, anchor.y, anchor.depth) -- 1803
	local scale = math.max(0.25, uiScale) -- 1804
	local rawX = pt.x / scale -- 1805
	local rawY = pt.y / scale + (worldPromptActive and 42 or 0) + (1 - ease) * -6 -- 1806
	local nameLabel = line.who ~= "" and line.who or ____exports.speakerSealOf(sp) -- 1808
	local maxBubW = math.min(w - 64 - safe.left - safe.right, 520) -- 1809
	local bl = layoutBarkDialogue(line.text, nameLabel, maxBubW) -- 1810
	local bubW = bl.width -- 1811
	local bubH = bl.height -- 1812
	local minX = bubW * 0.5 + 22 + safe.left -- 1814
	local maxX = w - bubW * 0.5 - 22 - safe.right -- 1815
	local bx = math.max( -- 1816
		minX, -- 1816
		math.min(maxX, rawX) -- 1816
	) -- 1816
	local minBotY = 98 + safe.bottom - 21 -- 1818
	local maxBotY = h - 97 - safe.top - bubH -- 1819
	local botY = math.max( -- 1820
		minBotY, -- 1820
		math.min(maxBotY, rawY + 12) -- 1820
	) -- 1820
	local by = botY + bubH * 0.5 -- 1821
	self.lastRenderMode = "bark" -- 1823
	self.lastBubbleX = bx -- 1824
	self.lastBubbleY = by -- 1825
	local leftX = bx - bubW * 0.5 -- 1827
	local topY = botY + bubH -- 1828
	fillRadialGlow( -- 1831
		uiGlow, -- 1832
		bx, -- 1833
		by, -- 1834
		bubW * 0.52, -- 1835
		bubH * 0.95, -- 1836
		toColor( -- 1837
			accent, -- 1837
			math.floor(32 * alpha + 0.5) -- 1837
		), -- 1837
		toColor(accent, 0), -- 1838
		10 -- 1839
	) -- 1839
	uiDraw:drawRect( -- 1841
		Rect(leftX, botY, bubW, bubH), -- 1842
		Color( -- 1843
			10, -- 1843
			14, -- 1843
			22, -- 1843
			math.floor(234 * alpha + 0.5) -- 1843
		), -- 1843
		1.15, -- 1844
		toColor( -- 1845
			accent, -- 1845
			math.floor((urgent and 220 or 175) * alpha + 0.5) -- 1845
		) -- 1845
	) -- 1845
	drawHairline( -- 1847
		uiInkDraw, -- 1847
		art, -- 1847
		"bark_top_line", -- 1847
		bx, -- 1847
		topY, -- 1847
		bubW * 0.72, -- 1847
		accent, -- 1847
		0.72 * alpha, -- 1847
		false, -- 1847
		3 -- 1847
	) -- 1847
	local tipX = math.max( -- 1850
		leftX + 18, -- 1850
		math.min(leftX + bubW - 18, rawX) -- 1850
	) -- 1850
	uiDraw:drawPolygon( -- 1851
		{ -- 1852
			Vec2(tipX - 7, botY + 0.5), -- 1852
			Vec2(tipX + 7, botY + 0.5), -- 1852
			Vec2(tipX, botY - 8) -- 1852
		}, -- 1852
		Color( -- 1853
			10, -- 1853
			14, -- 1853
			22, -- 1853
			math.floor(234 * alpha + 0.5) -- 1853
		), -- 1853
		0.9, -- 1854
		toColor( -- 1855
			accent, -- 1855
			math.floor(175 * alpha + 0.5) -- 1855
		) -- 1855
	) -- 1855
	local padX = 14 -- 1859
	local nameX = leftX + padX -- 1860
	if not bl.stacked then -- 1860
		local divX = nameX + bl.nameWidth + 9 -- 1862
		local textX = leftX + bl.textX -- 1863
		texts:put( -- 1864
			"xs", -- 1864
			nameLabel, -- 1864
			nameX, -- 1864
			botY + bl.nameY, -- 1864
			toColor(urgent and PALETTE.crimsonCore or accent), -- 1864
			0, -- 1864
			0.5, -- 1864
			"Left", -- 1864
			0.8, -- 1864
			0.96 * alpha, -- 1864
			0.08 -- 1864
		) -- 1864
		uiInkDraw:drawSegment( -- 1865
			Vec2(divX, botY + bl.nameY - 9), -- 1865
			Vec2(divX, botY + bl.nameY + 9), -- 1865
			0.8, -- 1865
			toColor( -- 1865
				accent, -- 1865
				math.floor(115 * alpha + 0.5) -- 1865
			) -- 1865
		) -- 1865
		texts:put( -- 1866
			bl.font.bucket, -- 1867
			bl.lines[1], -- 1868
			textX, -- 1869
			botY + bl.bodyY[1], -- 1870
			toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 1871
			0, -- 1872
			0.5, -- 1873
			"Left", -- 1874
			bl.font.spacing, -- 1875
			0.99 * alpha, -- 1876
			0.08 -- 1877
		) -- 1877
	else -- 1877
		texts:put( -- 1880
			"xs", -- 1880
			nameLabel, -- 1880
			nameX, -- 1880
			botY + bl.nameY, -- 1880
			toColor(urgent and PALETTE.crimsonCore or accent), -- 1880
			0, -- 1880
			0.5, -- 1880
			"Left", -- 1880
			0.8, -- 1880
			0.96 * alpha, -- 1880
			0.08 -- 1880
		) -- 1880
		local bi = 0 -- 1881
		do -- 1881
			bi = 0 -- 1882
			while bi < #bl.lines do -- 1882
				texts:put( -- 1883
					bl.font.bucket, -- 1884
					bl.lines[bi + 1], -- 1885
					nameX, -- 1886
					botY + bl.bodyY[bi + 1], -- 1887
					toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 1888
					0, -- 1889
					0.5, -- 1890
					"Left", -- 1891
					bl.font.spacing, -- 1892
					0.99 * alpha, -- 1893
					0.08 -- 1894
				) -- 1894
				bi = bi + 1 -- 1882
			end -- 1882
		end -- 1882
	end -- 1882
end -- 1780
function NarrativeRenderer.prototype.drawNeedleNotePeek(self, uiDraw, uiInkDraw, art, texts, w, h, safe) -- 1903
	local fadeIn = math.min(1, (2.8 - self.notePeekT) / 0.28) -- 1912
	local fadeOut = math.min(1, self.notePeekT / 0.55) -- 1913
	local alpha = math.max( -- 1914
		0, -- 1914
		math.min(1, fadeIn * fadeOut) -- 1914
	) -- 1914
	if alpha <= 0.02 then -- 1914
		return -- 1916
	end -- 1916
	local cardW = 276 -- 1918
	local cardH = 86 -- 1919
	local cx = w - cardW * 0.5 - 28 - safe.right -- 1920
	local cy = h - 134 - safe.top -- 1921
	local lx = cx - cardW * 0.5 -- 1922
	local by = cy - cardH * 0.5 -- 1923
	if not art:tryPlace( -- 1923
		"ink_song_paper", -- 1925
		"note_peek_paper", -- 1925
		cx, -- 1925
		cy, -- 1925
		cardW, -- 1925
		cardH, -- 1925
		{opacity = 0.94 * alpha, layer = 1} -- 1925
	) then -- 1925
		uiDraw:drawRect( -- 1926
			Rect(lx, by, cardW, cardH), -- 1926
			toColor( -- 1926
				PALETTE.xuanPaper, -- 1926
				math.floor(240 * alpha + 0.5) -- 1926
			), -- 1926
			1, -- 1926
			toColor( -- 1926
				PALETTE.rouge, -- 1926
				math.floor(145 * alpha + 0.5) -- 1926
			) -- 1926
		) -- 1926
	end -- 1926
	uiInkDraw:drawRect( -- 1928
		Rect(lx + 6, by + 6, cardW - 12, cardH - 12), -- 1928
		Color(0, 0, 0, 0), -- 1928
		0.8, -- 1928
		toColor( -- 1928
			PALETTE.rouge, -- 1928
			math.floor(118 * alpha + 0.5) -- 1928
		) -- 1928
	) -- 1928
	uiInkDraw:drawRect( -- 1930
		Rect(lx + 18, cy - 16, 32, 32), -- 1930
		Color( -- 1930
			148, -- 1930
			46, -- 1930
			38, -- 1930
			math.floor(215 * alpha + 0.5) -- 1930
		), -- 1930
		1, -- 1930
		Color( -- 1930
			216, -- 1930
			174, -- 1930
			102, -- 1930
			math.floor(220 * alpha + 0.5) -- 1930
		) -- 1930
	) -- 1930
	texts:put( -- 1931
		"xs", -- 1931
		"周", -- 1931
		lx + 34, -- 1931
		cy, -- 1931
		toColor(PALETTE.amberCore), -- 1931
		0.5, -- 1931
		0.5, -- 1931
		"Center", -- 1931
		0, -- 1931
		0.95 * alpha, -- 1931
		0 -- 1931
	) -- 1931
	local tx = lx + 64 -- 1932
	local note = wrapBlock(NEEDLE_NOTE_LINES[1], cardW - 64 - 16, 18, 0.6) -- 1933
	texts:put( -- 1934
		"xs", -- 1934
		"红布袋 · 托孤手书", -- 1934
		tx, -- 1934
		cy + 24, -- 1934
		toColor(PALETTE.rouge), -- 1934
		0, -- 1934
		0.5, -- 1934
		"Left", -- 1934
		1.2, -- 1934
		0.9 * alpha, -- 1934
		0 -- 1934
	) -- 1934
	local ni = 0 -- 1935
	do -- 1935
		ni = 0 -- 1936
		while ni < #note.lines do -- 1936
			texts:put( -- 1937
				"sm", -- 1937
				note.lines[ni + 1], -- 1937
				tx, -- 1937
				cy + 6 - ni * 22, -- 1937
				toColor(PALETTE.xuanInk), -- 1937
				0, -- 1937
				0.5, -- 1937
				"Left", -- 1937
				0.6, -- 1937
				0.96 * alpha, -- 1937
				0 -- 1937
			) -- 1937
			ni = ni + 1 -- 1936
		end -- 1936
	end -- 1936
	local noteSignY = #note.lines > 1 and cy - 34 or cy - 24 -- 1939
	texts:put( -- 1940
		"xs", -- 1940
		"—— " .. NEEDLE_NOTE_LINES[2], -- 1940
		lx + cardW - 16, -- 1940
		noteSignY, -- 1940
		toColor(PALETTE.xuanInkSub), -- 1940
		1, -- 1940
		0.5, -- 1940
		"Right", -- 1940
		1, -- 1940
		0.88 * alpha, -- 1940
		0 -- 1940
	) -- 1940
end -- 1903
function NarrativeRenderer.prototype.drawInteractiveStoryDialog(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe, bandCy) -- 1946
	local curId = p:getCurrentStoryDialogId() -- 1960
	local line = dialogueById(curId) -- 1961
	if line == nil then -- 1961
		return -- 1963
	end -- 1963
	self.lastRenderMode = "cinematic" -- 1965
	local cx = w * 0.5 -- 1966
	local touchLift = bandCy ~= nil and 0 or (inputMode == "touch" and 28 or 0) -- 1967
	local cy = bandCy ~= nil and bandCy or 62 + touchLift + safe.bottom * 0.5 -- 1968
	local stepNum = p.storyDialogIdx + 1 -- 1969
	local totalNum = #p.storyDialogIds -- 1970
	local ready = p.storyDialogElapsed >= 0.3 -- 1971
	local storyTarget = getActiveTarget() -- 1973
	local promptText -- 1974
	if inputMode == "touch" then -- 1974
		promptText = ((("轻触继续  (" .. tostring(stepNum)) .. "/") .. tostring(totalNum)) .. ")" -- 1976
	elseif inputMode == "gamepad" then -- 1976
		local interactTag = storyTarget:keyTagFor("interact", "gamepad", gamepadLayout) -- 1978
		local jumpTag = storyTarget:keyTagFor("jump", "gamepad", gamepadLayout) -- 1979
		promptText = ((((((("按 " .. interactTag) .. " / ") .. jumpTag) .. " 继续  (") .. tostring(stepNum)) .. "/") .. tostring(totalNum)) .. ")" -- 1980
	else -- 1980
		promptText = storyTarget:adaptHintSentence( -- 1982
			((("按 E / 空格 / 左键 继续  (" .. tostring(stepNum)) .. "/") .. tostring(totalNum)) .. ")", -- 1983
			inputMode, -- 1984
			gamepadLayout -- 1985
		) -- 1985
	end -- 1985
	local subPulse = ready and 0.7 + 0.3 * math.sin(self.time * 4.2) or 0.35 -- 1988
	____exports.drawCinematicDialoguePanel( -- 1990
		uiDraw, -- 1990
		uiInkDraw, -- 1990
		uiGlow, -- 1990
		art, -- 1990
		texts, -- 1990
		{ -- 1990
			speaker = speakerIdOf(line), -- 1991
			who = line.who, -- 1992
			text = line.text, -- 1993
			subText = promptText, -- 1994
			subAlpha = subPulse, -- 1995
			urgent = line.urgent == true, -- 1996
			alpha = 0.99, -- 1997
			elapsed = p.storyDialogElapsed, -- 1998
			cx = cx, -- 1999
			cy = cy, -- 2000
			maxW = w - 56 - safe.left - safe.right, -- 2001
			slotPrefix = "story_dlg", -- 2002
			pulsePhase = self.time -- 2003
		} -- 2003
	) -- 2003
end -- 1946
function NarrativeRenderer.prototype.drawDiscoveryMarkers(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, cam, uiScale, assistHintsEnabled, inputMode, gamepadLayout, w, h, safe) -- 2010
	local key = p.room.key -- 2026
	local ox = p.ox -- 2027
	local px = p.player.x -- 2028
	local target -- 2029
	if key == "city_night" then -- 2029
		if not self.triggeredBeats.opt_pinwheel and math.abs(px - (ox + 125)) <= 165 then -- 2029
			target = {beat = "opt_pinwheel", wx = ox + 125, wy = 76, label = "纸风车"} -- 2033
		elseif not self.triggeredBeats.p3_well and math.abs(px - (ox + 485)) <= 150 then -- 2033
			target = {beat = "p3_well", wx = ox + 485, wy = 68, label = "红绳木桶"} -- 2035
		elseif self.lastS2BoardOpen and not self.triggeredBeats.opt_shadowdisc and math.abs(px - (ox + 1960)) <= 165 then -- 2035
			target = {beat = "opt_shadowdisc", wx = ox + 1960, wy = 74, label = "影戏盘"} -- 2037
		elseif not self.triggeredBeats.opt_needlebox and math.abs(px - (ox + 2340)) <= 165 then -- 2037
			target = {beat = "opt_needlebox", wx = ox + 2340, wy = 72, label = "旧针线匣"} -- 2039
		end -- 2039
	elseif key == "outside" and not self.triggeredBeats.opt_shell and math.abs(px - (ox + 890)) <= 160 then -- 2039
		target = {beat = "opt_shell", wx = ox + 890, wy = 78, label = "贝壳风铃"} -- 2042
	elseif key == "forest" and not self.triggeredBeats.opt_hollow and math.abs(px - (ox + 350)) <= 145 then -- 2042
		target = {beat = "opt_hollow", wx = ox + 350, wy = 56, label = "老松树洞"} -- 2044
	elseif key == "tower" and p.phase == "tower-wait" and not self.triggeredBeats.opt_lantern and math.abs(px - (ox + 345)) <= 135 then -- 2044
		target = {beat = "opt_lantern", wx = ox + 345, wy = 74, label = "晓风旧灯"} -- 2046
	end -- 2046
	if target == nil then -- 2046
		return -- 2050
	end -- 2050
	local scale = math.max(0.25, uiScale) -- 2052
	local pt = cam:worldToScreen(target.wx, target.wy, 0) -- 2053
	local sx = math.max( -- 2054
		72 + safe.left, -- 2054
		math.min(w - 72 - safe.right, pt.x / scale) -- 2054
	) -- 2054
	local sy = math.max( -- 2055
		96 + safe.bottom, -- 2055
		math.min( -- 2055
			h - 110 - safe.top, -- 2055
			pt.y / scale + math.sin(self.time * 3) * 3 -- 2055
		) -- 2055
	) -- 2055
	local pulse = 0.65 + 0.35 * math.sin(self.time * 4) -- 2056
	fillRadialGlow( -- 2058
		uiGlow, -- 2058
		sx, -- 2058
		sy, -- 2058
		26, -- 2058
		26, -- 2058
		Color( -- 2058
			246, -- 2058
			208, -- 2058
			134, -- 2058
			math.floor(74 * pulse + 0.5) -- 2058
		), -- 2058
		Color(246, 208, 134, 0), -- 2058
		10 -- 2058
	) -- 2058
	drawBlossomDot( -- 2059
		uiInkDraw, -- 2059
		art, -- 2059
		"disc_glint", -- 2059
		sx, -- 2059
		sy, -- 2059
		10, -- 2059
		PALETTE.amberCore, -- 2059
		0.92 * pulse, -- 2059
		4 -- 2059
	) -- 2059
	local nearEnough = math.abs(px - target.wx) <= 95 -- 2061
	if nearEnough then -- 2061
		local rawTag = assistHintsEnabled and (getActiveTarget():adaptWorldKeyTag("E", inputMode, gamepadLayout) .. " 细看 · ") .. target.label or "细看 · " .. target.label -- 2063
		local tw = visualTextWidth(rawTag, 15) + 28 -- 2066
		drawSilkVeil( -- 2067
			uiDraw, -- 2067
			art, -- 2067
			"disc_tag_veil", -- 2067
			sx, -- 2067
			sy + 24, -- 2067
			tw, -- 2067
			24, -- 2067
			PALETTE.inkWash, -- 2067
			0.78, -- 2067
			1 -- 2067
		) -- 2067
		texts:put( -- 2068
			"xs", -- 2068
			rawTag, -- 2068
			sx, -- 2068
			sy + 24, -- 2068
			toColor(PALETTE.amberCore), -- 2068
			0.5, -- 2068
			0.5, -- 2068
			"Center", -- 2068
			0.6, -- 2068
			0.94, -- 2068
			0.08 -- 2068
		) -- 2068
	end -- 2068
end -- 2010
function NarrativeRenderer.prototype.drawDialogueStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, safe, cam, uiScale, worldPromptActive) -- 2078
	if uiScale == nil then -- 2078
		uiScale = 1 -- 2090
	end -- 2090
	if worldPromptActive == nil then -- 2090
		worldPromptActive = false -- 2091
	end -- 2091
	self.lastRenderMode = "none" -- 2093
	local cx = w * 0.5 -- 2094
	local touchLift = inputMode == "touch" and self.letterbox <= 0.4 and 22 or 0 -- 2095
	local cy = (self.letterbox > 0.4 and 46 or 54) + touchLift + safe.bottom * 0.5 -- 2096
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 2096
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 2100
		local capY = cy + 52 -- 2101
		drawSilkVeil( -- 2102
			uiDraw, -- 2102
			art, -- 2102
			"mute_sfx_veil", -- 2102
			cx, -- 2102
			capY, -- 2102
			172, -- 2102
			26, -- 2102
			PALETTE.inkWarm, -- 2102
			0.76 * capAlpha, -- 2102
			0 -- 2102
		) -- 2102
		texts:put( -- 2103
			"xs", -- 2103
			self.muteCaption, -- 2103
			cx, -- 2103
			capY, -- 2103
			toColor(PALETTE.amberCore), -- 2103
			0.5, -- 2103
			0.5, -- 2103
			"Center", -- 2103
			1.4, -- 2103
			0.94 * capAlpha, -- 2103
			0.08 -- 2103
		) -- 2103
	end -- 2103
	if (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-count" then -- 2103
		local done = p.countTick >= GATE_COUNT_END -- 2107
		self.lastRenderMode = "cinematic" -- 2108
		____exports.drawCinematicDialoguePanel( -- 2109
			uiDraw, -- 2109
			uiInkDraw, -- 2109
			uiGlow, -- 2109
			art, -- 2109
			texts, -- 2109
			{ -- 2109
				speaker = done and "xiaoman" or "narrator", -- 2110
				who = done and "小满" or "", -- 2111
				text = done and "……二十了。我往北去了。" or "铁门合拢了。她在门外安静地数着数，等里面的人出来……", -- 2112
				alpha = 0.98, -- 2113
				elapsed = 0.5, -- 2114
				cx = cx, -- 2115
				cy = cy, -- 2116
				maxW = w - 56 - safe.left - safe.right, -- 2117
				slotPrefix = "gate_cnt_dlg", -- 2118
				pulsePhase = self.time -- 2119
			} -- 2119
		) -- 2119
		return -- 2121
	end -- 2121
	if self.activeLine == nil then -- 2121
		return -- 2125
	end -- 2125
	local sp = speakerIdOf(self.activeLine) -- 2128
	local tier = dialogueTierOf(self.activeLine) -- 2129
	if tier == "bark" and self.activeLine.urgent ~= true and self:isCombatHot(p) then -- 2129
		return -- 2133
	end -- 2133
	if tier == "bark" and cam ~= nil then -- 2133
		local anchor = self:resolveSpeakerAnchor(p, sp) -- 2138
		if anchor ~= nil then -- 2138
			self:drawBarkBubble( -- 2140
				uiDraw, -- 2141
				uiInkDraw, -- 2142
				uiGlow, -- 2143
				art, -- 2144
				texts, -- 2145
				self.activeLine, -- 2146
				anchor, -- 2147
				cam, -- 2148
				uiScale, -- 2149
				w, -- 2150
				h, -- 2151
				safe, -- 2152
				worldPromptActive -- 2153
			) -- 2153
			return -- 2155
		end -- 2155
	end -- 2155
	self.lastRenderMode = "cinematic" -- 2160
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 2161
	____exports.drawCinematicDialoguePanel( -- 2162
		uiDraw, -- 2162
		uiInkDraw, -- 2162
		uiGlow, -- 2162
		art, -- 2162
		texts, -- 2162
		{ -- 2162
			speaker = sp, -- 2163
			who = self.activeLine.who, -- 2164
			text = self.activeLine.text, -- 2165
			urgent = self.activeLine.urgent == true, -- 2166
			alpha = fadeOut, -- 2167
			elapsed = self.activeLineElapsed, -- 2168
			cx = cx, -- 2169
			cy = cy, -- 2170
			maxW = w - 56 - safe.left - safe.right, -- 2171
			slotPrefix = "main_dlg", -- 2172
			pulsePhase = self.time -- 2173
		} -- 2173
	) -- 2173
end -- 2078
function NarrativeRenderer.prototype.resolveGuideWithFlash(self, p, assistHintsEnabled, precomputed) -- 2178
	local base = precomputed or resolveObjectiveGuide(p, assistHintsEnabled) -- 2183
	if p.room.key == "tutorial" then -- 2183
		return base -- 2185
	end -- 2185
	if p.flash ~= "" and p.flashT > 0 and not self:isCombatNoiseFlash(p.flash) then -- 2185
		if not assistHintsEnabled then -- 2185
			local cleanFlash = self:stripKeyHintClause(p.flash) -- 2189
			if cleanFlash ~= "" then -- 2189
				local isDanger = (string.find(cleanFlash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "追", nil, true) or 0) - 1 >= 0 -- 2191
				local cue = isDanger and "危" or ((p.room.key == "tower" or p.room.key == "prologue") and "" or (p.childMode and "潜" or "")) -- 2192
				return __TS__ObjectAssign({}, base, {cue = cue, headline = cleanFlash, urgent = isDanger}) -- 2193
			end -- 2193
		elseif not base.urgent then -- 2193
			local isDanger = (string.find(p.flash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "追", nil, true) or 0) - 1 >= 0 -- 2196
			if isDanger or (string.find(p.flash, "受惊", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "缺料", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "改制", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "退回", nil, true) or 0) - 1 >= 0 then -- 2196
				return __TS__ObjectAssign({}, base, {cue = isDanger and "危" or base.cue, headline = p.flash, urgent = isDanger}) -- 2198
			end -- 2198
		end -- 2198
	end -- 2198
	return base -- 2202
end -- 2178
function NarrativeRenderer.prototype.composeGuidanceLine(self, p, assistHintsEnabled) -- 2206
	local g = self:resolveGuideWithFlash(p, assistHintsEnabled) -- 2207
	return {cue = g.cue, text = g.headline, urgent = g.urgent} -- 2208
end -- 2206
function NarrativeRenderer.prototype.composeNarrativeLine(self, p, assistHintsEnabled) -- 2212
	if self.activeLine ~= nil then -- 2212
		local spoken = self.activeLine.who ~= "" and ((self.activeLine.who .. "：「") .. self.activeLine.text) .. "」" or self.activeLine.text -- 2214
		local cue = self.activeLine.who == "周戍" and "兄" or (self.activeLine.who == "小满" and "妹" or "") -- 2217
		return {cue = cue, text = spoken, urgent = self.activeLine.urgent == true} -- 2219
	end -- 2219
	return self:composeGuidanceLine(p, assistHintsEnabled) -- 2221
end -- 2212
function NarrativeRenderer.prototype.drawGateCountOverlay(self, uiDraw, uiInkDraw, art, texts, p, w, h) -- 2224
	local frac = math.min(1, p.countTick / GATE_COUNT_END) -- 2233
	local countNum = gateCountAtTick(p.countTick) -- 2234
	uiDraw:drawRect( -- 2236
		Rect(0, 0, w, h), -- 2236
		Color( -- 2236
			7, -- 2236
			9, -- 2236
			15, -- 2236
			math.floor(28 + frac * 52 + 0.5) -- 2236
		) -- 2236
	) -- 2236
	local cy = h * 0.72 -- 2238
	art:tryPlace( -- 2239
		"ink_petal_mist", -- 2239
		"gate_count_mist", -- 2239
		w * 0.5, -- 2239
		cy, -- 2239
		240, -- 2239
		170, -- 2239
		{ -- 2239
			color = toColor(PALETTE.inkMist), -- 2240
			opacity = 0.24 + frac * 0.16, -- 2240
			layer = 0 -- 2240
		} -- 2240
	) -- 2240
	drawMistCurve( -- 2242
		art, -- 2242
		"gate_count_wisp", -- 2242
		w * 0.5, -- 2242
		cy - 8, -- 2242
		360, -- 2242
		64, -- 2242
		PALETTE.jadeMist, -- 2242
		0.18, -- 2242
		0 -- 2242
	) -- 2242
	local numZh = toChineseUpper(countNum) -- 2244
	texts:put( -- 2245
		"title", -- 2245
		numZh, -- 2245
		w * 0.5, -- 2245
		cy + 6, -- 2245
		toColor(PALETTE.textBright), -- 2245
		0.5, -- 2245
		0.5, -- 2245
		"Center", -- 2245
		12, -- 2245
		0.52 + frac * 0.44, -- 2245
		0.1 -- 2245
	) -- 2245
	drawHairline( -- 2246
		uiInkDraw, -- 2246
		art, -- 2246
		"gate_count_div", -- 2246
		w * 0.5, -- 2246
		cy - 30, -- 2246
		210, -- 2246
		PALETTE.silkDim, -- 2246
		0.58, -- 2246
		true, -- 2246
		2 -- 2246
	) -- 2246
	local listening = p.listeningDoor == true -- 2247
	local subText = listening and "伏耳贴门 · 城内枪声渐远……" or (countNum >= 13 and "城门后忽然寂静无声" or "城外静候 · [按住 E] 可贴门细听") -- 2248
	texts:put( -- 2251
		"sm", -- 2251
		subText, -- 2251
		w * 0.5, -- 2251
		cy - 52, -- 2251
		toColor(listening and PALETTE.amberCore or PALETTE.textMid), -- 2251
		0.5, -- 2251
		0.5, -- 2251
		"Center", -- 2251
		2.4, -- 2251
		0.88, -- 2251
		0.08 -- 2251
	) -- 2251
end -- 2224
function NarrativeRenderer.prototype.drawTowerRegistryCard(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout) -- 2259
	local cardW = 588 -- 2272
	local cardH = 382 -- 2273
	local cx = (w - cardW) * 0.5 -- 2274
	local cy = (h - cardH) * 0.5 + 10 -- 2275
	local midX = w * 0.5 -- 2276
	local midY = cy + cardH * 0.5 -- 2277
	uiDraw:drawRect( -- 2280
		Rect(0, 0, w, h), -- 2280
		Color(7, 9, 15, 174) -- 2280
	) -- 2280
	art:tryPlace( -- 2281
		"ink_frame_mask", -- 2281
		"reg_shadow", -- 2281
		midX, -- 2281
		midY - 6, -- 2281
		cardW + 58, -- 2281
		cardH + 50, -- 2281
		{ -- 2281
			color = toColor(PALETTE.voidDark), -- 2282
			opacity = 0.82, -- 2282
			layer = -1 -- 2282
		} -- 2282
	) -- 2282
	if not art:tryPlace( -- 2282
		"ink_song_paper", -- 2286
		"registry_song_paper", -- 2286
		midX, -- 2286
		midY, -- 2286
		cardW, -- 2286
		cardH, -- 2286
		{opacity = 0.98, layer = 1} -- 2286
	) then -- 2286
		uiDraw:drawRect( -- 2287
			Rect(cx, cy, cardW, cardH), -- 2287
			toColor(PALETTE.xuanPaper, 246), -- 2287
			1, -- 2287
			toColor(PALETTE.silkDim, 180) -- 2287
		) -- 2287
	end -- 2287
	fillRadialGlow( -- 2289
		uiGlow, -- 2289
		midX, -- 2289
		midY + 46, -- 2289
		240, -- 2289
		130, -- 2289
		Color(235, 224, 202, 14), -- 2289
		Color(235, 224, 202, 0), -- 2289
		14 -- 2289
	) -- 2289
	local padX = 46 -- 2292
	local padY = 36 -- 2293
	local inX = cx + padX -- 2294
	local inY = cy + padY -- 2295
	local inW = cardW - padX * 2 -- 2296
	local inH = cardH - padY * 2 -- 2297
	local redSilk = toColor(PALETTE.rouge, 118) -- 2298
	local redSilkFaint = toColor(PALETTE.rouge, 64) -- 2299
	uiInkDraw:drawRect( -- 2301
		Rect(inX, inY, inW, inH), -- 2301
		Color(0, 0, 0, 0), -- 2301
		0.9, -- 2301
		redSilk -- 2301
	) -- 2301
	uiInkDraw:drawRect( -- 2302
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 2302
		Color(0, 0, 0, 0), -- 2302
		0.55, -- 2302
		redSilkFaint -- 2302
	) -- 2302
	local headY = inY + inH - 28 -- 2305
	texts:put( -- 2306
		"md", -- 2306
		"北塔入塔登记簿 · 末页", -- 2306
		inX + 20, -- 2306
		headY, -- 2306
		toColor(PALETTE.xuanInk), -- 2306
		0, -- 2306
		0.5, -- 2306
		"Left", -- 2306
		2.4, -- 2306
		0.94, -- 2306
		0 -- 2306
	) -- 2306
	texts:put( -- 2307
		"xs", -- 2307
		"守望行记", -- 2307
		inX + inW - 20, -- 2307
		headY, -- 2307
		toColor(PALETTE.xuanInkSub), -- 2307
		1, -- 2307
		0.5, -- 2307
		"Right", -- 2307
		2, -- 2307
		0.78, -- 2307
		0 -- 2307
	) -- 2307
	uiInkDraw:drawSegment( -- 2308
		Vec2(inX + 14, headY - 22), -- 2308
		Vec2(inX + inW - 14, headY - 22), -- 2308
		0.85, -- 2308
		redSilk -- 2308
	) -- 2308
	local reunion = #p.endingLines >= 2 and p.endingLines[2] ~= "" or p.storyRoute == "soldier" -- 2311
	local row1Y = headY - 56 -- 2312
	texts:put( -- 2313
		"sm", -- 2313
		"肆拾壹   小满 · 持宁村所铜腰牌与手书 · 已入塔", -- 2313
		inX + 20, -- 2313
		row1Y, -- 2313
		toColor(PALETTE.xuanInk), -- 2313
		0, -- 2313
		0.5, -- 2313
		"Left", -- 2313
		0.8, -- 2313
		0.94, -- 2313
		0 -- 2313
	) -- 2313
	texts:put( -- 2314
		"xs", -- 2315
		reunion and "附注：兄妹并肩抵塔；怀铜腰牌、手书一纸。" or (("附注：" .. NEEDLE_NOTE_LINES[1]) .. " —— ") .. NEEDLE_NOTE_LINES[2], -- 2316
		inX + 20, -- 2317
		row1Y - 28, -- 2318
		toColor(PALETTE.xuanInkSub), -- 2319
		0, -- 2320
		0.5, -- 2321
		"Left", -- 2322
		0.6, -- 2323
		0.88, -- 2324
		0 -- 2325
	) -- 2325
	uiInkDraw:drawSegment( -- 2327
		Vec2(inX + 16, row1Y - 48), -- 2327
		Vec2(inX + inW - 16, row1Y - 48), -- 2327
		0.65, -- 2327
		redSilkFaint -- 2327
	) -- 2327
	local blankY = row1Y - 80 -- 2330
	local pulse = 0.66 + 0.34 * math.sin(self.time * 2.2) -- 2331
	if reunion then -- 2331
		texts:put( -- 2333
			"sm", -- 2333
			"肆拾贰   周戍 · 兄妹同行 · 已入塔", -- 2333
			inX + 20, -- 2333
			blankY, -- 2333
			toColor(PALETTE.xuanInk), -- 2333
			0, -- 2333
			0.5, -- 2333
			"Left", -- 2333
			0.8, -- 2333
			0.94, -- 2333
			0 -- 2333
		) -- 2333
		texts:put( -- 2334
			"xs", -- 2334
			"附注：门内断后脱身，同抵北塔值夜室。", -- 2334
			inX + 20, -- 2334
			blankY - 26, -- 2334
			toColor(PALETTE.xuanInkSub), -- 2334
			0, -- 2334
			0.5, -- 2334
			"Left", -- 2334
			0.6, -- 2334
			0.86, -- 2334
			0 -- 2334
		) -- 2334
	else -- 2334
		texts:put( -- 2336
			"sm", -- 2336
			"肆拾贰", -- 2336
			inX + 20, -- 2336
			blankY, -- 2336
			toColor(PALETTE.rouge), -- 2336
			0, -- 2336
			0.5, -- 2336
			"Left", -- 2336
			1, -- 2336
			0.92, -- 2336
			0 -- 2336
		) -- 2336
		uiInkDraw:drawSegment( -- 2337
			Vec2(inX + 94, blankY - 7), -- 2337
			Vec2(inX + inW - 116, blankY - 7), -- 2337
			0.95, -- 2337
			toColor(PALETTE.xuanInkSub, 155 * pulse) -- 2337
		) -- 2337
		texts:put( -- 2338
			"xs", -- 2338
			"（空行留待）", -- 2338
			inX + inW - 104, -- 2338
			blankY, -- 2338
			toColor(PALETTE.xuanInkSub), -- 2338
			0, -- 2338
			0.5, -- 2338
			"Left", -- 2338
			1, -- 2338
			0.82 * pulse, -- 2338
			0 -- 2338
		) -- 2338
	end -- 2338
	if p.phase == "tower-end" then -- 2338
		local signY = inY + 46 -- 2343
		texts:put( -- 2344
			"banner", -- 2344
			"向西守望", -- 2344
			midX - 18, -- 2344
			signY, -- 2344
			toColor(PALETTE.xuanInk), -- 2344
			0.5, -- 2344
			0.5, -- 2344
			"Center", -- 2344
			6.5, -- 2344
			0.92, -- 2344
			0 -- 2344
		) -- 2344
		drawLoneSeal( -- 2345
			uiInkDraw, -- 2345
			art, -- 2345
			texts, -- 2345
			"reg_lone_seal", -- 2345
			midX + 86, -- 2345
			signY, -- 2345
			22, -- 2345
			42, -- 2345
			"守", -- 2345
			"望", -- 2345
			PALETTE.sealRed, -- 2345
			PALETTE.sealText, -- 2345
			0.92, -- 2345
			4 -- 2345
		) -- 2345
		drawSilkVeil( -- 2347
			uiDraw, -- 2347
			art, -- 2347
			"reg_hint_veil", -- 2347
			midX, -- 2347
			cy - 28, -- 2347
			390, -- 2347
			32, -- 2347
			PALETTE.inkWash, -- 2347
			0.72, -- 2347
			0 -- 2347
		) -- 2347
		local rawEndHint = assistHintsEnabled and (inputMode == "kbm" and "按 E / 左键继续     ·     Esc 暂歇" or "按 E 再次启程     ·     Esc 暂歇") or "Esc 暂歇" -- 2348
		local endHint = getActiveTarget():adaptHintSentence(rawEndHint, inputMode, gamepadLayout) -- 2351
		texts:put( -- 2352
			"xs", -- 2352
			endHint, -- 2352
			midX, -- 2352
			cy - 28, -- 2352
			toColor(PALETTE.textMid), -- 2352
			0.5, -- 2352
			0.5, -- 2352
			"Center", -- 2352
			1.6, -- 2352
			0.92, -- 2352
			0.08 -- 2352
		) -- 2352
	end -- 2352
end -- 2259
function NarrativeRenderer.prototype.drawAreaBanner(self, uiDraw, uiInkDraw, art, texts, roomKey, w, h, safe) -- 2356
	if safe == nil then -- 2356
		safe = ZERO_SAFE_INSETS -- 2364
	end -- 2364
	local theme = themeOf(roomKey) -- 2366
	local t = self.bannerT / math.max(0.1, self.bannerMax) -- 2367
	local alpha = 1 -- 2368
	if t > 0.82 then -- 2368
		alpha = (1 - t) / 0.18 -- 2370
	elseif t < 0.3 then -- 2370
		alpha = t / 0.3 -- 2372
	end -- 2372
	alpha = math.max( -- 2374
		0, -- 2374
		math.min(1, alpha) -- 2374
	) -- 2374
	if alpha <= 0.02 then -- 2374
		return -- 2376
	end -- 2376
	local titleStr = self.customWatermarkTitle ~= "" and self.customWatermarkTitle or theme.titleZh -- 2379
	local subStr = self.customWatermarkSub ~= "" and self.customWatermarkSub or (theme.actCode .. " · ") .. theme.volumeTagZh -- 2380
	local rx = w - 26 - safe.right -- 2381
	local ty = h - 114 - safe.top -- 2382
	local tw = math.max( -- 2383
		visualTextWidth(titleStr, 20), -- 2383
		visualTextWidth(subStr, 14) -- 2383
	) + 34 -- 2383
	local cx = rx - tw * 0.5 + 8 -- 2384
	drawSilkVeil( -- 2386
		uiDraw, -- 2386
		art, -- 2386
		"banner_veil", -- 2386
		cx, -- 2386
		ty - 8, -- 2386
		tw + 16, -- 2386
		48, -- 2386
		PALETTE.inkWash, -- 2386
		0.62 * alpha, -- 2386
		-1 -- 2386
	) -- 2386
	drawHairline( -- 2387
		uiInkDraw, -- 2387
		art, -- 2387
		"banner_line", -- 2387
		cx, -- 2387
		ty - 10, -- 2387
		tw - 12, -- 2387
		PALETTE.silkDim, -- 2387
		0.52 * alpha, -- 2387
		false, -- 2387
		2 -- 2387
	) -- 2387
	local dotCol = (roomKey == "gate" or (string.find(titleStr, "北城门", nil, true) or 0) - 1 >= 0) and PALETTE.rouge or PALETTE.silkLine -- 2388
	drawBlossomDot( -- 2389
		uiInkDraw, -- 2389
		art, -- 2389
		"banner_mid_dot", -- 2389
		rx - tw + 22, -- 2389
		ty + 2, -- 2389
		7, -- 2389
		dotCol, -- 2389
		0.84 * alpha, -- 2389
		4 -- 2389
	) -- 2389
	texts:put( -- 2390
		"sm", -- 2390
		titleStr, -- 2390
		rx, -- 2390
		ty + 2, -- 2390
		toColor(PALETTE.textBright), -- 2390
		1, -- 2390
		0.5, -- 2390
		"Right", -- 2390
		1.4, -- 2390
		0.92 * alpha, -- 2390
		0.08 -- 2390
	) -- 2390
	texts:put( -- 2391
		"xs", -- 2391
		subStr, -- 2391
		rx, -- 2391
		ty - 20, -- 2391
		toColor(PALETTE.textMid), -- 2391
		1, -- 2391
		0.5, -- 2391
		"Right", -- 2391
		1.2, -- 2391
		0.78 * alpha, -- 2391
		0.06 -- 2391
	) -- 2391
end -- 2356
return ____exports -- 2356