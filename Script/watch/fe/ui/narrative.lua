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
	if urgent then -- 53
		return PALETTE.rouge -- 53
	end -- 53
	if sp == "zhoushu" then -- 54
		return PALETTE.cyan -- 54
	end -- 54
	if sp == "xiaoman" then -- 55
		return PALETTE.amber -- 55
	end -- 55
	if sp == "father" then -- 56
		return PALETTE.amberDim -- 56
	end -- 56
	if sp == "mother" then -- 57
		return PALETTE.rougeSoft -- 57
	end -- 57
	if sp == "raider" then -- 58
		return PALETTE.rouge -- 58
	end -- 58
	if sp == "guard" then -- 59
		return PALETTE.amberCore -- 59
	end -- 59
	if sp == "scavenger" then -- 60
		return PALETTE.silkDim -- 60
	end -- 60
	return PALETTE.silkLine -- 61
end -- 52
function ____exports.speakerSealOf(sp) -- 64
	if sp == "zhoushu" then -- 65
		return "兄" -- 65
	end -- 65
	if sp == "xiaoman" then -- 66
		return "妹" -- 66
	end -- 66
	if sp == "father" then -- 67
		return "父" -- 67
	end -- 67
	if sp == "mother" then -- 68
		return "母" -- 68
	end -- 68
	if sp == "raider" then -- 69
		return "寇" -- 69
	end -- 69
	if sp == "scavenger" then -- 70
		return "民" -- 70
	end -- 70
	if sp == "guard" then -- 71
		return "卒" -- 71
	end -- 71
	return "记" -- 72
end -- 64
local function speakerPortraitPath(sp) -- 75
	if sp == "zhoushu" then -- 76
		return { -- 77
			path = "assets/art/actors-hd.clip|soldier_idle", -- 77
			wScale = 0.44, -- 77
			hScale = 0.92, -- 77
			yOff = -2, -- 77
			smooth = false -- 77
		} -- 77
	end -- 77
	if sp == "xiaoman" then -- 79
		return { -- 80
			path = "assets/art/actors-hd.clip|child_idle", -- 80
			wScale = 0.42, -- 80
			hScale = 0.88, -- 80
			yOff = -2, -- 80
			smooth = false -- 80
		} -- 80
	end -- 80
	if sp == "guard" then -- 82
		return { -- 83
			path = "assets/art/sprites_fe.clip|tower_guard_lantern", -- 83
			wScale = 0.62, -- 83
			hScale = 0.88, -- 83
			yOff = -1, -- 83
			smooth = false -- 83
		} -- 83
	end -- 83
	if sp == "raider" then -- 85
		return { -- 86
			path = "assets/art/sprites.clip|enemy_idle", -- 86
			wScale = 0.56, -- 86
			hScale = 0.86, -- 86
			yOff = -1, -- 86
			smooth = false -- 86
		} -- 86
	end -- 86
	if sp == "scavenger" then -- 88
		return { -- 89
			path = "assets/art/sprites.clip|scavenger_idle", -- 89
			wScale = 0.36, -- 89
			hScale = 0.86, -- 89
			yOff = -1, -- 89
			smooth = false -- 89
		} -- 89
	end -- 89
	if sp == "father" then -- 91
		return { -- 92
			path = "assets/art/cutscene_story_parts.clip|prologue_father_hand", -- 92
			wScale = 0.86, -- 92
			hScale = 0.72, -- 92
			yOff = 0, -- 92
			smooth = true -- 92
		} -- 92
	end -- 92
	if sp == "mother" then -- 94
		return { -- 95
			path = "assets/art/cutscene_story_parts.clip|f01_mother_stitch", -- 95
			wScale = 0.86, -- 95
			hScale = 0.68, -- 95
			yOff = 0, -- 95
			smooth = true -- 95
		} -- 95
	end -- 95
	return nil -- 97
end -- 75
--- 绘制宋明水墨角色肖像小圆窗（供 A 级演出对白框与过场插件复用）
function ____exports.drawSpeakerPortrait(uiDraw, uiInkDraw, uiGlow, art, texts, speaker, cx, cy, size, alpha, urgent, slotPrefix) -- 101
	local a = math.max( -- 115
		0, -- 115
		math.min(1, alpha) -- 115
	) -- 115
	if a <= 0.02 then -- 116
		return -- 117
	end -- 117
	local accent = ____exports.speakerAccentOf(speaker, urgent) -- 119
	local half = size * 0.5 -- 120
	if uiGlow ~= nil then -- 121
		fillRadialGlow( -- 122
			uiGlow, -- 123
			cx, -- 124
			cy, -- 125
			half * 1.45, -- 126
			half * 1.35, -- 127
			toColor( -- 128
				accent, -- 128
				math.floor(52 * a + 0.5) -- 128
			), -- 128
			toColor(accent, 0), -- 129
			12 -- 130
		) -- 130
	end -- 130
	uiDraw:drawRect( -- 134
		Rect(cx - half, cy - half, size, size), -- 135
		Color( -- 136
			10, -- 136
			14, -- 136
			22, -- 136
			math.floor(238 * a + 0.5) -- 136
		), -- 136
		1.2, -- 137
		toColor( -- 138
			accent, -- 138
			math.floor(210 * a + 0.5) -- 138
		) -- 138
	) -- 138
	uiInkDraw:drawRect( -- 140
		Rect(cx - half + 3, cy - half + 3, size - 6, size - 6), -- 141
		Color(0, 0, 0, 0), -- 142
		0.65, -- 143
		toColor( -- 144
			PALETTE.silkDim, -- 144
			math.floor(118 * a + 0.5) -- 144
		) -- 144
	) -- 144
	local spriteSpec = speakerPortraitPath(speaker) -- 147
	if spriteSpec ~= nil then -- 148
		art:tryPlacePath( -- 149
			spriteSpec.path, -- 150
			(slotPrefix .. "_portrait_") .. speaker, -- 151
			cx, -- 152
			cy + spriteSpec.yOff, -- 153
			size * spriteSpec.wScale, -- 154
			size * spriteSpec.hScale, -- 155
			{ -- 156
				anchorX = 0.5, -- 157
				anchorY = 0.5, -- 158
				preserveAspect = true, -- 159
				smooth = spriteSpec.smooth, -- 160
				opacity = 0.96 * a, -- 161
				layer = 4 -- 162
			} -- 162
		) -- 162
	else -- 162
		texts:put( -- 166
			"md", -- 166
			____exports.speakerSealOf(speaker), -- 166
			cx, -- 166
			cy, -- 166
			toColor(accent), -- 166
			0.5, -- 166
			0.5, -- 166
			"Center", -- 166
			0, -- 166
			0.92 * a, -- 166
			0.08 -- 166
		) -- 166
	end -- 166
	local tagSize = 17 -- 170
	local tx = cx + half - tagSize * 0.5 + 2 -- 171
	local ty = cy - half + tagSize * 0.5 - 2 -- 172
	uiInkDraw:drawRect( -- 173
		Rect(tx - tagSize * 0.5, ty - tagSize * 0.5, tagSize, tagSize), -- 174
		Color( -- 175
			12, -- 175
			16, -- 175
			24, -- 175
			math.floor(244 * a + 0.5) -- 175
		), -- 175
		0.9, -- 176
		toColor( -- 177
			accent, -- 177
			math.floor(215 * a + 0.5) -- 177
		) -- 177
	) -- 177
	texts:put( -- 179
		"xs", -- 179
		____exports.speakerSealOf(speaker), -- 179
		tx, -- 179
		ty, -- 179
		toColor(urgent and PALETTE.crimsonCore or accent), -- 179
		0.5, -- 179
		0.5, -- 179
		"Center", -- 179
		0, -- 179
		0.98 * a, -- 179
		0.06 -- 179
	) -- 179
end -- 101
--- 绘制 A 级主线演出对白框（含左侧角色肖像窗、独立说话人名牌、21px 清晰正文与入场微弹）
function ____exports.drawCinematicDialoguePanel(uiDraw, uiInkDraw, uiGlow, art, texts, opts) -- 199
	local enterK = math.max( -- 207
		0, -- 207
		math.min(1, opts.elapsed / 0.16) -- 207
	) -- 207
	local ease = 1 - (1 - enterK) * (1 - enterK) -- 208
	local a = math.max( -- 209
		0, -- 209
		math.min(1, opts.alpha * (0.25 + 0.75 * ease)) -- 209
	) -- 209
	if a <= 0.02 or opts.text == "" then -- 210
		return -- 211
	end -- 211
	local urgent = opts.urgent == true -- 213
	local accent = ____exports.speakerAccentOf(opts.speaker, urgent) -- 214
	local hasSub = opts.subText ~= nil and opts.subText ~= "" and (opts.subAlpha or 1) > 0.02 -- 215
	local portraitSize = 52 -- 216
	local rightPad = 28 -- 217
	local lift = (1 - ease) * 8 -- 218
	local layout = layoutCinematicDialogue({ -- 220
		text = opts.text, -- 221
		who = opts.who, -- 222
		subText = opts.subText, -- 223
		hasSub = hasSub, -- 224
		cx = opts.cx, -- 225
		cy = opts.cy - lift, -- 226
		maxW = opts.maxW -- 227
	}) -- 227
	local panelW = layout.panelW -- 229
	local panelH = layout.panelH -- 230
	local leftX = layout.leftX -- 231
	local cy = layout.centerY -- 232
	drawSilkVeil( -- 235
		uiDraw, -- 235
		art, -- 235
		opts.slotPrefix .. "_veil", -- 235
		opts.cx, -- 235
		cy, -- 235
		panelW + 32, -- 235
		panelH + 8, -- 235
		urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 235
		0.92 * a, -- 235
		2 -- 235
	) -- 235
	uiInkDraw:drawRect( -- 236
		Rect(leftX, layout.bottomY, panelW, panelH), -- 237
		Color( -- 238
			10, -- 238
			13, -- 238
			21, -- 238
			math.floor(168 * a + 0.5) -- 238
		), -- 238
		1, -- 239
		toColor( -- 240
			accent, -- 240
			math.floor((urgent and 185 or 135) * a + 0.5) -- 240
		) -- 240
	) -- 240
	drawHairline( -- 242
		uiInkDraw, -- 242
		art, -- 242
		opts.slotPrefix .. "_top", -- 242
		opts.cx, -- 242
		layout.hairlineY, -- 242
		panelW * 0.76, -- 242
		accent, -- 242
		(urgent and 0.85 or 0.68) * a, -- 242
		true, -- 242
		3 -- 242
	) -- 242
	____exports.drawSpeakerPortrait( -- 245
		uiDraw, -- 246
		uiInkDraw, -- 247
		uiGlow, -- 248
		art, -- 249
		texts, -- 250
		opts.speaker, -- 251
		layout.portraitCx, -- 252
		layout.portraitCy, -- 253
		portraitSize, -- 254
		a, -- 255
		urgent, -- 256
		opts.slotPrefix -- 257
	) -- 257
	texts:put( -- 261
		"xs", -- 261
		layout.name, -- 261
		layout.textX, -- 261
		layout.nameY, -- 261
		toColor(urgent and PALETTE.crimsonCore or accent), -- 261
		0, -- 261
		0.5, -- 261
		"Left", -- 261
		2, -- 261
		0.96 * a, -- 261
		0.08 -- 261
	) -- 261
	local divX0 = layout.textX + layout.nameWidth -- 262
	local divX1 = leftX + panelW - rightPad -- 263
	if divX1 > divX0 + 24 then -- 264
		uiInkDraw:drawSegment( -- 265
			Vec2(divX0, layout.nameY), -- 265
			Vec2(divX1, layout.nameY), -- 265
			0.7, -- 265
			toColor( -- 265
				accent, -- 265
				math.floor(92 * a + 0.5) -- 265
			) -- 265
		) -- 265
	end -- 265
	local li = 0 -- 268
	do -- 268
		li = 0 -- 269
		while li < #layout.lines do -- 269
			texts:put( -- 270
				layout.font.bucket, -- 271
				layout.lines[li + 1], -- 272
				layout.textX, -- 273
				layout.bodyY[li + 1], -- 274
				toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 275
				0, -- 276
				0.5, -- 277
				"Left", -- 278
				layout.font.spacing, -- 279
				0.99 * a, -- 280
				0.08 -- 281
			) -- 281
			li = li + 1 -- 269
		end -- 269
	end -- 269
	if hasSub then -- 285
		local sa = math.max( -- 286
			0, -- 286
			math.min(1, opts.subAlpha or 1) -- 286
		) * a -- 286
		texts:put( -- 287
			"xs", -- 287
			layout.subText, -- 287
			layout.textX, -- 287
			layout.subY, -- 287
			toColor(PALETTE.amberCore), -- 287
			0, -- 287
			0.5, -- 287
			"Left", -- 287
			0.9, -- 287
			0.94 * sa, -- 287
			0.08 -- 287
		) -- 287
	end -- 287
	local pulse = 0.55 + 0.45 * math.sin((opts.pulsePhase or opts.elapsed) * 3.8) -- 291
	drawBlossomDot( -- 292
		uiInkDraw, -- 292
		art, -- 292
		opts.slotPrefix .. "_dot", -- 292
		layout.dotX, -- 292
		layout.dotY, -- 292
		8, -- 292
		accent, -- 292
		0.8 * pulse * a, -- 292
		4 -- 292
	) -- 292
end -- 199
____exports.NarrativeRenderer = __TS__Class() -- 295
local NarrativeRenderer = ____exports.NarrativeRenderer -- 295
NarrativeRenderer.name = "NarrativeRenderer" -- 295
function NarrativeRenderer.prototype.____constructor(self) -- 295
	self.letterbox = 0 -- 297
	self.bannerT = 0 -- 299
	self.bannerMax = 2.8 -- 300
	self.wipeT = 0 -- 302
	self.lastRoomKey = "" -- 303
	self.time = 0 -- 304
	self.activeLineT = 0 -- 308
	self.activeLineElapsed = 0 -- 309
	self.activeLineSeq = 0 -- 310
	self.lastCuedSeq = 0 -- 311
	self.queuedLines = {} -- 312
	self.triggeredBeats = {} -- 313
	self.lastS2BoardOpen = false -- 314
	self.lastC1LatchRaised = false -- 315
	self.lastCartDocked = false -- 316
	self.lastEscortCalming = false -- 317
	self.lastFlashSeen = "" -- 318
	self.gateHoldCleared = false -- 319
	self.lastGatepathCarry = false -- 320
	self.lastProloguePhase = "" -- 321
	self.isCarryOverLine = false -- 323
	self.notePeekT = 0 -- 325
	self.lastRenderMode = "none" -- 327
	self.lastBubbleX = 0 -- 328
	self.lastBubbleY = 0 -- 329
	self.muteCaption = "" -- 331
	self.muteCaptionT = 0 -- 332
	self.lastGuideText = "" -- 334
	self.guideChangeT = 0 -- 335
	self.lastActorRole = "" -- 336
	self.roleSwitchT = 0 -- 337
	self.recentShotT = 0 -- 339
	self.lastStoryDialogCueKey = "" -- 341
	self.customWatermarkTitle = "" -- 344
	self.customWatermarkSub = "" -- 345
	self.towerDeskTalkFinished = false -- 347
end -- 295
function NarrativeRenderer.prototype.showZoneWatermark(self, titleZh, subZh) -- 349
	if subZh == nil then -- 349
		subZh = "" -- 349
	end -- 349
	if titleZh == "" or titleZh == self.customWatermarkTitle then -- 350
		return -- 351
	end -- 351
	self.customWatermarkTitle = titleZh -- 353
	self.customWatermarkSub = subZh -- 354
	self.bannerT = 2.4 -- 355
	self.bannerMax = 2.4 -- 356
end -- 349
function NarrativeRenderer.prototype.isCombatHot(self, p) -- 359
	if self.recentShotT > 0 then -- 360
		return true -- 361
	end -- 361
	local i = 0 -- 363
	do -- 363
		i = 0 -- 364
		while i < #p.enemies do -- 364
			local e = p.enemies[i + 1] -- 365
			if e.alive and (e.warnT > 0 or e.swingT ~= nil and e.swingT > 0) then -- 366
				return true -- 367
			end -- 367
			i = i + 1 -- 364
		end -- 364
	end -- 364
	return false -- 370
end -- 359
function NarrativeRenderer.prototype.onEnterRoom(self, roomKey, preserveCarryOver) -- 373
	if preserveCarryOver == nil then -- 373
		preserveCarryOver = false -- 373
	end -- 373
	local canCarry = preserveCarryOver and self.activeLine ~= nil and self.activeLine.id ~= "D23" and self.activeLineT > 0.25 and self.activeLineElapsed > 0.12 and roomKey ~= "gate" and roomKey ~= "tower" and roomKey ~= "museum" and roomKey ~= "prologue" -- 374
	self.lastRoomKey = roomKey -- 383
	self.bannerT = self.bannerMax -- 384
	self.wipeT = 1 -- 385
	if canCarry and self.activeLine ~= nil then -- 386
		self.activeLineT = math.min(self.activeLineT, 2.2) -- 387
		self.isCarryOverLine = true -- 388
	else -- 388
		self.activeLine = nil -- 390
		self.activeLineT = 0 -- 391
		self.activeLineElapsed = 0 -- 392
		self.isCarryOverLine = false -- 393
	end -- 393
	self.queuedLines = {} -- 395
	self.triggeredBeats = {} -- 396
	self.lastS2BoardOpen = false -- 397
	self.lastC1LatchRaised = false -- 398
	self.lastCartDocked = false -- 399
	self.lastEscortCalming = false -- 400
	self.lastFlashSeen = "" -- 401
	self.gateHoldCleared = false -- 402
	self.lastGatepathCarry = false -- 403
	self.lastProloguePhase = "" -- 404
	self.notePeekT = 0 -- 405
	self.lastRenderMode = "none" -- 406
	self.muteCaption = "" -- 407
	self.muteCaptionT = 0 -- 408
	self.lastGuideText = "" -- 409
	self.guideChangeT = 0 -- 410
	self.lastActorRole = "" -- 411
	self.roleSwitchT = 0 -- 412
	self.recentShotT = 0 -- 413
	self.lastStoryDialogCueKey = "" -- 414
	self.storyDialogLine = nil -- 415
	self.customWatermarkTitle = "" -- 416
	self.customWatermarkSub = "" -- 417
	self.bannerMax = 2.4 -- 418
	self.bannerT = 2.4 -- 419
	self.towerDeskTalkFinished = false -- 420
end -- 373
function NarrativeRenderer.prototype.setActiveLine(self, line) -- 423
	self.activeLine = line -- 424
	self.activeLineT = line ~= nil and line.duration or 0 -- 425
	self.activeLineElapsed = 0 -- 426
	self.isCarryOverLine = false -- 427
	if line ~= nil then -- 428
		self.activeLineSeq = self.activeLineSeq + 1 -- 429
	end -- 429
end -- 423
function NarrativeRenderer.prototype.getActiveDialogue(self) -- 434
	local line = self.storyDialogLine or self.activeLine -- 435
	return { -- 436
		id = line ~= nil and line.id or "", -- 437
		who = line ~= nil and line.who or "", -- 438
		text = line ~= nil and line.text or "", -- 439
		muteCaption = self.muteCaptionT > 0 and self.muteCaption or "", -- 440
		tier = line ~= nil and dialogueTierOf(line) or "", -- 441
		speaker = line ~= nil and speakerIdOf(line) or "" -- 442
	} -- 442
end -- 434
function NarrativeRenderer.prototype.getPresentationDebug(self) -- 447
	return { -- 448
		renderMode = self.lastRenderMode, -- 449
		bubbleX = self.lastBubbleX, -- 450
		bubbleY = self.lastBubbleY, -- 451
		notePeekT = self.notePeekT, -- 452
		isCarryOver = self.isCarryOverLine -- 453
	} -- 453
end -- 447
function NarrativeRenderer.prototype.triggerOnce(self, beatKey, lineIds, replaceCurrent) -- 457
	if replaceCurrent == nil then -- 457
		replaceCurrent = false -- 457
	end -- 457
	if self.triggeredBeats[beatKey] then -- 458
		return false -- 459
	end -- 459
	self.triggeredBeats[beatKey] = true -- 461
	if replaceCurrent or self.isCarryOverLine then -- 462
		self:setActiveLine(nil) -- 463
		self.queuedLines = {} -- 464
	end -- 464
	local i = 0 -- 466
	do -- 466
		i = 0 -- 467
		while i < #lineIds do -- 467
			local d = dialogueById(lineIds[i + 1]) -- 468
			if d ~= nil then -- 469
				if self.activeLine == nil then -- 470
					self:setActiveLine(d) -- 471
				else -- 471
					local ____self_queuedLines_0 = self.queuedLines -- 473
					____self_queuedLines_0[#____self_queuedLines_0 + 1] = d -- 473
				end -- 473
			end -- 473
			i = i + 1 -- 467
		end -- 467
	end -- 467
	return true -- 477
end -- 457
function NarrativeRenderer.prototype.showMuteCaption(self, key, duration) -- 480
	if duration == nil then -- 480
		duration = 1.9 -- 480
	end -- 480
	local txt = MUTE_SFX_CAPTIONS[key] -- 481
	if txt ~= nil and txt ~= "" then -- 482
		self.muteCaption = txt -- 483
		self.muteCaptionT = duration -- 484
	end -- 484
end -- 480
function NarrativeRenderer.prototype.stepScriptedBeats(self, p, events, interactPressed, audio) -- 488
	if interactPressed == nil then -- 488
		interactPressed = false -- 488
	end -- 488
	local key = p.room.key -- 489
	local ox = p.ox -- 490
	local px = p.player.x -- 491
	if events ~= nil then -- 494
		if events.knockPulse then -- 495
			self:showMuteCaption("knockTwo", 1.8) -- 496
		end -- 496
		if events.cartJustDocked then -- 498
			self:showMuteCaption("cartDock", 2) -- 499
		end -- 499
		if events.bottleLanded then -- 501
			local isBasin = (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 -- 502
			self:showMuteCaption(isBasin and "basinRing" or "brickClink", 2) -- 503
		end -- 503
		local ei = 0 -- 505
		do -- 505
			ei = 0 -- 506
			while ei < #events.rawEvents do -- 506
				local ev = events.rawEvents[ei + 1] -- 507
				if ev.name == "storyBeat" and ev.data.beat == "tower_door" then -- 508
					self:showMuteCaption("knockReply", 2) -- 509
				end -- 509
				ei = ei + 1 -- 506
			end -- 506
		end -- 506
	end -- 506
	if p.flash ~= "" and p.flash ~= self.lastFlashSeen then -- 513
		self.lastFlashSeen = p.flash -- 514
		if (string.find(p.flash, "枯枝", nil, true) or 0) - 1 >= 0 then -- 515
			self:showMuteCaption("twigSnap", 1.8) -- 516
		elseif (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 then -- 517
			self:showMuteCaption("basinRing", 1.8) -- 518
		elseif (string.find(p.flash, "砖", nil, true) or 0) - 1 >= 0 and key == "village" then -- 519
			self:showMuteCaption("brickClink", 1.8) -- 520
		end -- 520
	end -- 520
	local calmingNow = p.escort.state == "calming" -- 525
	if calmingNow and not self.lastEscortCalming then -- 526
		self:showMuteCaption("knockTwo", 2) -- 527
		self.triggeredBeats.calming_d04 = false -- 528
		self:triggerOnce("calming_d04", {"D04"}, true) -- 529
	end -- 529
	self.lastEscortCalming = calmingNow -- 531
	if key == "city_night" then -- 534
		if (string.find(p.phase, "prologue-", nil, true) or 0) - 1 == 0 then -- 535
			if p.phase == "prologue-wake" then -- 536
				if p.introTick < 120 then -- 537
					self:triggerOnce("p0_wake_father", {"D30"}, true) -- 537
				else -- 537
					self:triggerOnce("p0_wake_mother", {"D31"}, true) -- 538
				end -- 538
			elseif p.phase == "prologue-shadow" then -- 539
				if p.introTick < 90 then -- 540
					self:triggerOnce("p0_shadow_call", {"D32"}, true) -- 540
				else -- 540
					self:triggerOnce("p0_shadow_raider", {"D33"}, true) -- 541
				end -- 541
			elseif p.phase == "prologue-escape" then -- 542
				self:triggerOnce("p0_shadow_raider", {"D33"}) -- 543
				self:triggerOnce("p0_escape_cry", {"D34"}) -- 544
			elseif p.phase == "prologue-hide" then -- 545
				self.queuedLines = {} -- 546
				if self.activeLine ~= nil and self.activeLine.id ~= "D34" then -- 547
					self:setActiveLine(nil) -- 548
				elseif self.activeLine ~= nil and self.activeLineT > 0.65 then -- 549
					self.activeLineT = 0.65 -- 550
				end -- 550
			elseif p.phase == "prologue-wait" then -- 552
				self:triggerOnce("p1_call", {"D35", "D36"}, true) -- 553
			elseif p.phase == "prologue-give" then -- 554
				self:triggerOnce("p2_give", {"D01"}, true) -- 555
			elseif p.phase == "prologue-follow" then -- 556
				if interactPressed and px <= ox + 175 and math.abs(p.player.y) < 20 then -- 557
					self:triggerOnce("opt_pinwheel", {"OPT_PINWHEEL"}, true) -- 558
				end -- 558
			end -- 558
			return -- 561
		end -- 561
		if p.phase == "city-explore" then -- 563
			if px >= 660 and px < 940 then -- 564
				self:showZoneWatermark("周家后院 · 院门", "第壹幕 · 出院入市") -- 565
				self:triggerOnce("cn_out_yard", {"CITY_OUT_01"}) -- 566
				if interactPressed and px >= 700 and px <= 800 and math.abs(p.player.y) < 20 then -- 567
					self:triggerOnce("p3_well", {"D21", "D22"}, true) -- 568
				end -- 568
			elseif px >= 940 and px < 2740 then -- 570
				self:showZoneWatermark("城西集市 · 布行", "第壹幕 · 避战穿城") -- 571
				if px >= 1180 and px < 1460 then -- 572
					self:triggerOnce("cn_s1_standoff", {"D23", "D24"}) -- 573
				end -- 573
				local boardOpen = false -- 575
				local bi = 0 -- 576
				do -- 576
					bi = 0 -- 577
					while bi < #p.boxes do -- 577
						if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then -- 578
							boardOpen = true -- 579
							break -- 580
						end -- 580
						bi = bi + 1 -- 577
					end -- 577
				end -- 577
				if not boardOpen and px >= 1780 and px <= 1980 then -- 583
					self:triggerOnce("cn_s2_hint", {"D05"}) -- 584
				end -- 584
				if boardOpen and not self.lastS2BoardOpen then -- 586
					self:showMuteCaption("boardDrop", 2) -- 587
					self:triggerOnce("cn_s2_drop", {"D42"}, true) -- 588
				end -- 588
				self.lastS2BoardOpen = boardOpen -- 590
				if px >= 2340 then -- 591
					self:triggerOnce("cn_s1_after", {"D40", "D41"}) -- 592
				end -- 592
				if boardOpen and interactPressed and px >= 1910 and px <= 2040 and math.abs(p.player.y) < 20 then -- 594
					self:triggerOnce("opt_shadowdisc", {"OPT_SHADOWDISC"}, true) -- 595
				end -- 595
				if interactPressed and px >= 2360 and px <= 2520 and math.abs(p.player.y) < 20 then -- 597
					self:triggerOnce("opt_needlebox", {"OPT_NEEDLEBOX"}, true) -- 598
				end -- 598
			elseif px >= 2740 and px < 3880 then -- 600
				self:showZoneWatermark("石牌楼 · 候检院", "第壹幕 · 潜入粮棚") -- 601
				if px >= 2960 and px < 3420 then -- 602
					self:triggerOnce("cn_c1_enter", {"C1A", "C1B"}) -- 603
				end -- 603
				local latchRaised = p.run.c1Latch == true -- 605
				if latchRaised and not self.lastC1LatchRaised then -- 606
					self:showMuteCaption("latchOpen", 2) -- 607
					self:triggerOnce("cn_c1_latch", {"C1C"}, true) -- 608
				end -- 608
				self.lastC1LatchRaised = latchRaised -- 610
			elseif px >= 3880 and px < 5340 then -- 611
				self:showZoneWatermark("军粮棚 · 暗道", "第壹幕 · 推车抬闩") -- 612
				if not p.cartDocked and px >= 4400 then -- 613
					self:triggerOnce("cn_c2_groove", {"D07", "D43"}) -- 614
				end -- 614
				if p.cartDocked and not self.lastCartDocked then -- 616
					self:showMuteCaption("latchOpen", 2) -- 617
					self:triggerOnce("cn_c2_docked", {"D08"}, true) -- 618
				end -- 618
				self.lastCartDocked = p.cartDocked -- 620
			else -- 620
				self:showZoneWatermark("北城门 · 死守突围", "第壹幕终 · 双线分岔") -- 622
			end -- 622
			return -- 624
		end -- 624
		if (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 626
			self:showZoneWatermark("北城门 · 死守突围", "第壹幕终 · 双线分岔") -- 627
			if p.phase == "gate-idle" then -- 628
				self.gateHoldCleared = false -- 629
				self:triggerOnce("g1_winch", {"D59", "D60"}) -- 630
			elseif p.phase == "gate-hold" then -- 631
				if not self.gateHoldCleared then -- 632
					self.gateHoldCleared = true -- 633
					self:setActiveLine(nil) -- 634
					self.queuedLines = {} -- 635
				end -- 635
				if p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp then -- 637
					self:triggerOnce("g2_wound", {"GATE_WOUND", "GATE_WOUND_XM", "GATE_WOUND_ZS"}, true) -- 638
				end -- 638
			elseif p.phase == "gate-send" then -- 640
				local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 641
				self:triggerOnce("g3_farewell", gateWounded and ({"D10", "GATE_SEND_CHILD_XM", "GATE_SEND_CHILD_ZS"}) or ({"D10", "D45"}), true) -- 642
			elseif p.phase == "gate-farewell" or p.phase == "gate-count" then -- 647
				if self.activeLine ~= nil then -- 648
					self:setActiveLine(nil) -- 649
					self.queuedLines = {} -- 650
				end -- 650
			elseif p.phase == "gate-wait" then -- 652
				self:triggerOnce("g4_reunion_call", {"D48", "D49"}, true) -- 653
			elseif p.phase == "gate-hand" then -- 654
				if self.activeLine ~= nil then -- 655
					self:setActiveLine(nil) -- 656
					self.queuedLines = {} -- 657
				end -- 657
			end -- 657
			return -- 660
		end -- 660
	end -- 660
	if key == "north_road" then -- 664
		if px < 1900 then -- 665
			self:showZoneWatermark("城外残坊 · 北山道", "第贰幕 · 背负突围") -- 666
			self:triggerOnce("nr_start", {"G06A", "G06B"}) -- 667
			if p.carryOn and not self.lastGatepathCarry then -- 668
				self:triggerOnce("nr_carry", {"G06C", "D51"}, true) -- 669
			end -- 669
			self.lastGatepathCarry = p.carryOn -- 671
		elseif px < 3500 then -- 672
			self:showZoneWatermark("山腰避风棚 · 改制工台", "第贰幕 · 歇脚备械") -- 673
			if px >= 2460 and px <= 2780 then -- 674
				self:triggerOnce("nr_bench_hint", {"E3A", "E3B"}) -- 675
			end -- 675
			if events ~= nil and events.benchCrafted then -- 677
				local lineId = p.run.story.craftedWeapon == "lantern_gun" and "E3C_LANTERN" or "E3C" -- 678
				self:triggerOnce("nr_bench_crafted", {lineId}, true) -- 679
			end -- 679
		else -- 679
			self:showZoneWatermark("危崖破晓 · 赴北塔", "第贰幕终 · 最后冲刺") -- 682
			if px >= 3800 and px <= 4300 then -- 683
				self:triggerOnce("nr_cliff", {"E4A", "E4B"}) -- 684
			elseif px >= 4800 then -- 685
				self:triggerOnce("nr_dawn", {"E5A", "E5B"}) -- 686
			end -- 686
		end -- 686
		return -- 689
	end -- 689
	if key == "prologue" then -- 692
		if p.phase == "prologue-wake" then -- 693
			if p.introTick < 120 then -- 694
				self:triggerOnce("p0_wake_father", {"D30"}, true) -- 695
			else -- 695
				self:triggerOnce("p0_wake_mother", {"D31"}, true) -- 697
			end -- 697
		elseif p.phase == "prologue-shadow" then -- 699
			if p.introTick < 90 then -- 700
				self:triggerOnce("p0_shadow_call", {"D32"}, true) -- 701
			else -- 701
				self:triggerOnce("p0_shadow_raider", {"D33"}, true) -- 703
			end -- 703
		elseif p.phase == "prologue-escape" then -- 705
			self:triggerOnce("p0_shadow_raider", {"D33"}) -- 706
			self:triggerOnce("p0_escape_cry", {"D34"}) -- 707
		elseif p.phase == "prologue-hide" then -- 708
			self.queuedLines = {} -- 710
			if self.activeLine ~= nil and self.activeLine.id ~= "D34" then -- 711
				self:setActiveLine(nil) -- 712
			elseif self.activeLine ~= nil and self.activeLineT > 0.65 then -- 713
				self.activeLineT = 0.65 -- 714
			end -- 714
		elseif p.phase == "prologue-wait" then -- 716
			self:triggerOnce("p1_call", {"D35", "D36"}, true) -- 717
		elseif p.phase == "prologue-give" then -- 718
			self:triggerOnce("p2_give", {"D01", "D02", "D03"}, true) -- 720
		elseif p.phase == "prologue-follow" then -- 721
			if interactPressed and px >= ox + 420 and px <= ox + 560 and math.abs(p.player.y) < 20 then -- 723
				self:triggerOnce("p3_well", {"D21", "D22"}, true) -- 724
			end -- 724
			if interactPressed and px <= ox + 175 and math.abs(p.player.y) < 20 then -- 727
				if self:triggerOnce("opt_pinwheel", {"OPT_PINWHEEL"}, true) then -- 728
					if audio ~= nil then -- 729
						audio:playDiscoveryCue( -- 729
							"opt_pinwheel", -- 729
							"assets/audio/discover/opt_pinwheel.ogg", -- 729
							0.82, -- 729
							audio:panForWorldX(px) -- 729
						) -- 729
					end -- 729
				end -- 729
			end -- 729
		end -- 729
		return -- 733
	end -- 733
	if key == "s1-crossroad" then -- 736
		if px < ox + 260 then -- 737
			self:triggerOnce("s1_standoff", {"D23", "D24"}) -- 738
		elseif px >= ox + 380 and self.activeLine ~= nil and self.activeLine.id == "D23" then -- 739
			self:setActiveLine(nil) -- 741
			self.queuedLines = {} -- 742
		end -- 742
		if px >= ox + 920 then -- 744
			self:triggerOnce("s1_after_fight", {"D40", "D41"}) -- 745
		end -- 745
		return -- 747
	end -- 747
	if key == "s2-drygoods" then -- 750
		local boardOpen = false -- 751
		local bi = 0 -- 752
		do -- 752
			bi = 0 -- 753
			while bi < #p.boxes do -- 753
				if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then -- 754
					boardOpen = true -- 755
					break -- 756
				end -- 756
				bi = bi + 1 -- 753
			end -- 753
		end -- 753
		if not boardOpen and px >= ox + 290 and px <= ox + 520 then -- 759
			self:triggerOnce("s2_hint_board", {"D05"}) -- 760
		end -- 760
		if boardOpen and not self.lastS2BoardOpen then -- 762
			self:showMuteCaption("boardDrop", 2) -- 763
			self:triggerOnce("s2_board_drop", {"D42"}, true) -- 764
		end -- 764
		if boardOpen and interactPressed and px >= ox + 470 and px <= ox + 640 and math.abs(p.player.y) < 20 then -- 767
			if self:triggerOnce("opt_shadowdisc", {"OPT_SHADOWDISC"}, true) then -- 768
				if audio ~= nil then -- 769
					audio:playDiscoveryCue( -- 769
						"opt_shadowdisc", -- 769
						"assets/audio/discover/opt_shadowdisc.ogg", -- 769
						0.82, -- 769
						audio:panForWorldX(px) -- 769
					) -- 769
				end -- 769
			end -- 769
		end -- 769
		if interactPressed and px >= ox + 1280 and px <= ox + 1440 and math.abs(p.player.y) < 20 then -- 773
			if self:triggerOnce("opt_needlebox", {"OPT_NEEDLEBOX"}, true) then -- 774
				if audio ~= nil then -- 775
					audio:playDiscoveryCue( -- 775
						"opt_needlebox", -- 775
						"assets/audio/discover/opt_needlebox.ogg", -- 775
						0.84, -- 775
						audio:panForWorldX(px) -- 775
					) -- 775
				end -- 775
			end -- 775
		end -- 775
		self.lastS2BoardOpen = boardOpen -- 778
		return -- 779
	end -- 779
	if key == "s3-archway" then -- 782
		if px >= ox + 660 and p.partner.alive and math.abs(p.partner.x - px) <= 150 then -- 783
			self:triggerOnce("s3_rejoin", {"D06"}) -- 784
		end -- 784
		return -- 786
	end -- 786
	if key == "c1-yard" then -- 789
		if px >= ox + 220 and px <= ox + 640 then -- 790
			self:triggerOnce("c1_enter", {"C1A", "C1B"}) -- 791
		end -- 791
		local latchRaised = p.run.c1Latch == true -- 793
		if latchRaised and not self.lastC1LatchRaised then -- 794
			self:showMuteCaption("latchOpen", 2) -- 795
			self:triggerOnce("c1_latch", {"C1C"}, true) -- 796
		end -- 796
		self.lastC1LatchRaised = latchRaised -- 798
		return -- 799
	end -- 799
	if key == "c2-granary" then -- 802
		if not p.cartDocked and px >= ox + 260 then -- 803
			self:triggerOnce("c2_groove", {"D07", "D43"}) -- 804
		end -- 804
		if p.cartDocked and not self.lastCartDocked then -- 806
			self:showMuteCaption("latchOpen", 2) -- 807
			self:triggerOnce("c2_docked", {"D08"}, true) -- 808
		end -- 808
		self.lastCartDocked = p.cartDocked -- 810
		return -- 811
	end -- 811
	if key == "gate" then -- 814
		if p.phase == "gate-idle" then -- 815
			self.gateHoldCleared = false -- 816
			self:triggerOnce("g1_winch", {"D59", "D60"}) -- 818
		elseif p.phase == "gate-hold" then -- 819
			if not self.gateHoldCleared then -- 821
				self.gateHoldCleared = true -- 822
				self:setActiveLine(nil) -- 823
				self.queuedLines = {} -- 824
			end -- 824
			if p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp then -- 826
				self:triggerOnce("g2_wound", {"GATE_WOUND", "GATE_WOUND_XM", "GATE_WOUND_ZS"}, true) -- 827
			end -- 827
		elseif p.phase == "gate-send" then -- 829
			local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 831
			self:triggerOnce("g3_farewell", gateWounded and ({"D10", "GATE_SEND_CHILD_XM", "GATE_SEND_CHILD_ZS"}) or ({"D10", "D45"}), true) -- 832
		elseif p.phase == "gate-farewell" or p.phase == "gate-count" then -- 837
			if self.activeLine ~= nil then -- 839
				self:setActiveLine(nil) -- 840
				self.queuedLines = {} -- 841
			end -- 841
		elseif p.phase == "gate-wait" then -- 843
			self:triggerOnce("g4_reunion_call", {"D48", "D49"}, true) -- 844
		elseif p.phase == "gate-hand" then -- 845
			if self.activeLine ~= nil then -- 846
				self:setActiveLine(nil) -- 847
				self.queuedLines = {} -- 848
			end -- 848
		end -- 848
		return -- 851
	end -- 851
	if key == "gatepath" then -- 854
		self:triggerOnce("g06_north", {"G06A", "G06B"}) -- 855
		local carryingNow = p.phase == "gatepath-carry" or p.carryOn -- 856
		if carryingNow and not self.lastGatepathCarry then -- 857
			self:triggerOnce("g06_carry", {"G06C", "D51", "D52"}, true) -- 858
		end -- 858
		self.lastGatepathCarry = carryingNow -- 860
		return -- 861
	end -- 861
	if key == "escort1" then -- 865
		if px >= ox + 170 and px <= ox + 460 then -- 866
			self:triggerOnce("e1_start", {"E1A", "E1B"}) -- 867
		end -- 867
		return -- 869
	end -- 869
	if key == "escort2" then -- 872
		if px >= ox + 220 and px <= ox + 520 then -- 873
			self:triggerOnce("e2_granary", {"E2A", "E2B"}) -- 874
		end -- 874
		return -- 876
	end -- 876
	if key == "escort3" then -- 879
		if px >= ox + 440 and px <= ox + 710 then -- 880
			self:triggerOnce("e3_bench_rest", {"E3A", "E3B"}) -- 881
		end -- 881
		if events ~= nil and events.benchCrafted then -- 883
			local lineId = p.run.story.craftedWeapon == "lantern_gun" and "E3C_LANTERN" or "E3C" -- 884
			self:triggerOnce("e3_bench_crafted", {lineId}, true) -- 885
		end -- 885
		return -- 887
	end -- 887
	if key == "escort4" then -- 890
		if px >= ox + 190 and px <= ox + 460 then -- 891
			self:triggerOnce("e4_cliff", {"E4A", "E4B"}) -- 892
		end -- 892
		return -- 894
	end -- 894
	if key == "escort5" then -- 897
		if px >= ox + 180 and px <= ox + 420 then -- 898
			self:triggerOnce("e5_dawn", {"E5A", "E5B"}) -- 899
		end -- 899
		return -- 901
	end -- 901
	if key == "outside" then -- 904
		if not p.cartDocked and px >= ox + 170 and px <= ox + 280 then -- 906
			self:triggerOnce("o1_gate_silent", {"O1_GATE_SILENT"}) -- 907
		end -- 907
		local redClothBeat = events ~= nil and __TS__ArraySome( -- 909
			events.storyBeats, -- 909
			function(____, b) return b.beat == "red_cart_memory" end -- 909
		) -- 909
		if redClothBeat then -- 910
			self:triggerOnce("o2_red_cloth", {"O2_RED_CLOTH"}, true) -- 911
		end -- 911
		if px >= ox + 760 and px <= ox + 1020 then -- 913
			self:triggerOnce("o3_salt_wind", {"O3_WIND"}) -- 914
		end -- 914
		if interactPressed and px >= ox + 830 and px <= ox + 950 and math.abs(p.player.y) < 20 then -- 916
			if self:triggerOnce("opt_shell", {"OPT_SHELL"}, true) then -- 917
				if audio ~= nil then -- 918
					audio:playDiscoveryCue( -- 918
						"opt_shell", -- 918
						"assets/audio/discover/opt_shell_chime.ogg", -- 918
						0.86, -- 918
						audio:panForWorldX(px) -- 918
					) -- 918
				end -- 918
			end -- 918
		end -- 918
		return -- 921
	end -- 921
	if key == "village" then -- 924
		if not p.passed and px >= ox + 170 and px <= ox + 420 then -- 926
			self:triggerOnce("v1_scav_motives", {"V1_SCAV"}) -- 927
		end -- 927
		if not p.passed and p.player.crouch and px >= ox + 296 and px <= ox + 420 then -- 930
			if not self.triggeredBeats.v2_undertable_fear then -- 931
				self:showMuteCaption("knockTwo", 1.8) -- 932
			end -- 932
			self:triggerOnce("v2_undertable_fear", {"V2_UNDERTABLE"}) -- 934
		end -- 934
		if p.passed and px >= ox + 550 and px <= ox + 690 then -- 937
			self:triggerOnce("v3_grate_ask", {"D27", "D28", "D29", "V3_DENIAL"}, true) -- 938
		end -- 938
		return -- 940
	end -- 940
	if key == "forest" then -- 943
		if px >= ox + 680 and px <= ox + 1080 then -- 945
			self:triggerOnce("f2_forest_lonely", {"F2_LONELY"}) -- 946
		end -- 946
		local waterBeat = events ~= nil and __TS__ArraySome( -- 949
			events.storyBeats, -- 949
			function(____, b) return b.beat == "water_lantern" end -- 949
		) -- 949
		if waterBeat or px >= ox + 1190 then -- 950
			self:triggerOnce("f4_creek_lamp", {"F4_CREEK"}) -- 951
		end -- 951
		if interactPressed and px >= ox + 300 and px <= ox + 400 and p.player.crouch then -- 953
			if self:triggerOnce("opt_hollow", {"OPT_HOLLOW"}, true) then -- 954
				if audio ~= nil then -- 955
					audio:playDiscoveryCue( -- 955
						"opt_hollow", -- 955
						"assets/audio/discover/opt_hollow_leaves.ogg", -- 955
						0.82, -- 955
						audio:panForWorldX(px) -- 955
					) -- 955
				end -- 955
			end -- 955
		end -- 955
		return -- 958
	end -- 958
	if key == "tower" then -- 961
		if p.phase == "tower-wait" and interactPressed and px >= ox + 300 and px <= ox + 385 then -- 963
			if self:triggerOnce("opt_lantern", {"OPT_LANTERN"}, true) then -- 964
				if audio ~= nil then -- 965
					audio:playDiscoveryCue( -- 965
						"opt_lantern", -- 965
						"assets/audio/discover/opt_lantern_steady.ogg", -- 965
						0.84, -- 965
						audio:panForWorldX(px) -- 965
					) -- 965
				end -- 965
			end -- 965
		elseif p.phase == "tower-enter" then -- 967
			self:triggerOnce("t2_knock", {"D14", "D15"}, true) -- 969
		elseif p.phase == "tower-desk" then -- 970
			if p.storyRoute == "soldier" then -- 971
				self:triggerOnce("t3_soldier_talk", { -- 972
					"D53", -- 972
					"D54", -- 972
					"D16", -- 972
					"D17", -- 972
					"D63", -- 972
					"D64" -- 972
				}) -- 972
			else -- 972
				self:triggerOnce("t3_child_talk", {"D16", "D17", "D63", "D64"}) -- 975
			end -- 975
		elseif p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 then -- 977
			self:triggerOnce("t3_reunion_end", {"D55", "D56", "D65"}, true) -- 979
		end -- 979
	end -- 979
end -- 488
function NarrativeRenderer.prototype.speakerWorldX(self, p, line) -- 984
	local sp = speakerIdOf(line) -- 985
	if sp == "zhoushu" then -- 986
		if not p.childMode then -- 987
			return p.player.x -- 987
		end -- 987
		return p.partner.alive and p.partner.x or nil -- 988
	end -- 988
	if sp == "xiaoman" then -- 990
		if p.childMode then -- 991
			return p.player.x -- 991
		end -- 991
		if p.carryOn then -- 992
			return p.player.x -- 992
		end -- 992
		return p.partner.alive and p.partner.x or p.player.x -- 993
	end -- 993
	if sp == "raider" then -- 995
		local bestX -- 996
		local bestDist = 1000000000 -- 997
		local i = 0 -- 998
		do -- 998
			i = 0 -- 999
			while i < #p.enemies do -- 999
				local e = p.enemies[i + 1] -- 1000
				if e.alive then -- 1001
					local d = math.abs(e.x - p.player.x) -- 1002
					if d < bestDist then -- 1003
						bestDist = d -- 1004
						bestX = e.x -- 1005
					end -- 1005
				end -- 1005
				i = i + 1 -- 999
			end -- 999
		end -- 999
		return bestX -- 1009
	end -- 1009
	if sp == "scavenger" then -- 1011
		return p.scavX > 0 and p.scavX or p.ox + 520 -- 1012
	end -- 1012
	if sp == "guard" then -- 1014
		return p.ox + 600 -- 1015
	end -- 1015
	return nil -- 1017
end -- 984
function NarrativeRenderer.prototype.update(self, dt, p, events, interactPressed, audio) -- 1020
	if interactPressed == nil then -- 1020
		interactPressed = false -- 1020
	end -- 1020
	self.time = self.time + dt -- 1021
	if self.lastRoomKey ~= p.room.key then -- 1022
		self:onEnterRoom(p.room.key) -- 1023
	end -- 1023
	if self.muteCaptionT > 0 then -- 1025
		self.muteCaptionT = math.max(0, self.muteCaptionT - dt) -- 1026
	end -- 1026
	if events ~= nil and (events.shotFired or events.playerHit) then -- 1028
		self.recentShotT = 1.6 -- 1029
	elseif self.recentShotT > 0 then -- 1030
		self.recentShotT = math.max(0, self.recentShotT - dt) -- 1031
	end -- 1031
	if p:isStoryDialogActive() then -- 1035
		local curId = p:getCurrentStoryDialogId() -- 1036
		local d = dialogueById(curId) -- 1037
		self.storyDialogLine = d -- 1038
		local cueTag = (((p.storyDialogKey .. "#") .. tostring(p.storyDialogIdx)) .. ":") .. curId -- 1039
		if audio ~= nil and cueTag ~= self.lastStoryDialogCueKey then -- 1040
			self.lastStoryDialogCueKey = cueTag -- 1041
			if d ~= nil and d.voiced ~= true then -- 1042
				audio:playDialogueCue( -- 1043
					speakerIdOf(d), -- 1043
					self:speakerWorldX(p, d), -- 1043
					d.urgent == true -- 1043
				) -- 1043
			end -- 1043
		end -- 1043
		local target = 0.65 -- 1046
		self.letterbox = self.letterbox + (target - self.letterbox) * math.min(1, dt * 5) -- 1047
		if self.bannerT > 0 then -- 1048
			self.bannerT = math.max(0, self.bannerT - dt) -- 1049
		end -- 1049
		if self.wipeT > 0 then -- 1051
			self.wipeT = math.max(0, self.wipeT - dt * 2.4) -- 1052
		end -- 1052
		return -- 1054
	end -- 1054
	self.lastStoryDialogCueKey = "" -- 1056
	self.storyDialogLine = nil -- 1057
	local hadActiveLine = self.activeLine ~= nil -- 1059
	if self.activeLine ~= nil then -- 1060
		local holdBark = dialogueTierOf(self.activeLine) == "bark" and self.activeLine.urgent ~= true and self:isCombatHot(p) -- 1061
		if not holdBark then -- 1064
			self.activeLineElapsed = self.activeLineElapsed + dt -- 1065
			self.activeLineT = self.activeLineT - dt -- 1066
			if self.activeLineT <= 0 then -- 1067
				local next = table.remove(self.queuedLines, 1) -- 1068
				self:setActiveLine(next) -- 1069
			end -- 1069
		end -- 1069
	end -- 1069
	self:stepScriptedBeats(p, events, interactPressed, audio) -- 1073
	if p.room.key == "tower" and p.phase == "tower-desk" and not p.towerHanded then -- 1076
		local deskTalkStarted = self.triggeredBeats.t3_child_talk == true or self.triggeredBeats.t3_soldier_talk == true -- 1077
		if deskTalkStarted and hadActiveLine and self.activeLine == nil and #self.queuedLines == 0 and not self.towerDeskTalkFinished then -- 1078
			self.towerDeskTalkFinished = true -- 1079
			self.guideChangeT = 0.45 -- 1080
		end -- 1080
	else -- 1080
		self.towerDeskTalkFinished = false -- 1083
	end -- 1083
	if audio ~= nil and self.activeLine ~= nil and self.activeLineSeq ~= self.lastCuedSeq then -- 1087
		self.lastCuedSeq = self.activeLineSeq -- 1088
		if self.activeLine.voiced ~= true then -- 1089
			audio:playDialogueCue( -- 1090
				speakerIdOf(self.activeLine), -- 1091
				self:speakerWorldX(p, self.activeLine), -- 1092
				self.activeLine.urgent == true -- 1093
			) -- 1093
		end -- 1093
	end -- 1093
	local wantCinema = (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-give" or (p.room.key == "gate" or p.room.key == "city_night") and (p.phase == "gate-farewell" or p.phase == "gate-count" or p.phase == "gate-wait" or p.phase == "gate-hand") or p.reloadOpen or p.room.key == "tower" and (p.phase == "tower-knock" or p.phase == "tower-given" or p.phase == "tower-end") or p.room.key == "museum" -- 1099
	local target = wantCinema and 1 or 0 -- 1105
	self.letterbox = self.letterbox + (target - self.letterbox) * math.min(1, dt * 4.5) -- 1106
	if p.room.key == "tower" and p.phase ~= "tower-wait" then -- 1109
		self.bannerT = 0 -- 1110
	end -- 1110
	if p.room.key == "prologue" or p.room.key == "city_night" then -- 1112
		if self.lastProloguePhase == "prologue-give" and p.phase == "prologue-follow" then -- 1113
			self.notePeekT = 2.8 -- 1115
		end -- 1115
		self.lastProloguePhase = p.phase -- 1117
	end -- 1117
	if self.notePeekT > 0 then -- 1119
		self.notePeekT = math.max(0, self.notePeekT - dt) -- 1120
	end -- 1120
	if self.bannerT > 0 then -- 1122
		self.bannerT = math.max(0, self.bannerT - dt) -- 1123
	end -- 1123
	if self.wipeT > 0 then -- 1125
		self.wipeT = math.max(0, self.wipeT - dt * 2.4) -- 1126
	end -- 1126
	if self.guideChangeT > 0 then -- 1128
		self.guideChangeT = math.max(0, self.guideChangeT - dt) -- 1129
	end -- 1129
	if self.roleSwitchT > 0 then -- 1131
		self.roleSwitchT = math.max(0, self.roleSwitchT - dt) -- 1132
	end -- 1132
end -- 1020
function NarrativeRenderer.prototype.draw(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, cam, uiScale, worldPromptActive, in3D, hasRouteTrackTop, precomputedGuide) -- 1136
	if assistHintsEnabled == nil then -- 1145
		assistHintsEnabled = true -- 1145
	end -- 1145
	if inputMode == nil then -- 1146
		inputMode = "kbm" -- 1146
	end -- 1146
	if gamepadLayout == nil then -- 1147
		gamepadLayout = "xbox" -- 1147
	end -- 1147
	if safe == nil then -- 1148
		safe = ZERO_SAFE_INSETS -- 1148
	end -- 1148
	if uiScale == nil then -- 1150
		uiScale = 1 -- 1150
	end -- 1150
	if worldPromptActive == nil then -- 1151
		worldPromptActive = false -- 1151
	end -- 1151
	if in3D == nil then -- 1152
		in3D = false -- 1152
	end -- 1152
	if hasRouteTrackTop == nil then -- 1153
		hasRouteTrackTop = false -- 1153
	end -- 1153
	if self.letterbox > 0.01 then -- 1157
		local barH = math.floor(70 * self.letterbox + 0.5) -- 1158
		uiDraw:drawRect( -- 1159
			Rect(0, h - barH, w, barH), -- 1159
			Color(8, 10, 16, 242) -- 1159
		) -- 1159
		uiDraw:drawRect( -- 1160
			Rect(0, 0, w, barH), -- 1160
			Color(8, 10, 16, 242) -- 1160
		) -- 1160
		uiInkDraw:drawSegment( -- 1161
			Vec2(0, h - barH), -- 1161
			Vec2(w, h - barH), -- 1161
			0.7, -- 1161
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 1161
		) -- 1161
		uiInkDraw:drawSegment( -- 1162
			Vec2(0, barH), -- 1162
			Vec2(w, barH), -- 1162
			0.7, -- 1162
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 1162
		) -- 1162
	end -- 1162
	if not in3D and (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-count" then -- 1166
		self:drawGateCountOverlay( -- 1167
			uiDraw, -- 1167
			uiInkDraw, -- 1167
			art, -- 1167
			texts, -- 1167
			p, -- 1167
			w, -- 1167
			h -- 1167
		) -- 1167
	end -- 1167
	local showRegistry = not in3D and p.room.key == "tower" and (p.phase == "tower-end" or p.phase == "tower-given" and p.phaseTick >= 120) -- 1171
	if showRegistry then -- 1172
		self:drawTowerRegistryCard( -- 1173
			uiDraw, -- 1173
			uiInkDraw, -- 1173
			uiGlow, -- 1173
			art, -- 1173
			texts, -- 1173
			p, -- 1173
			w, -- 1173
			h, -- 1173
			assistHintsEnabled, -- 1173
			inputMode, -- 1173
			gamepadLayout -- 1173
		) -- 1173
	end -- 1173
	if not p.paused and not showRegistry then -- 1177
		if p:isStoryDialogActive() then -- 1178
			self:drawInteractiveStoryDialog( -- 1179
				uiDraw, -- 1179
				uiInkDraw, -- 1179
				uiGlow, -- 1179
				art, -- 1179
				texts, -- 1179
				p, -- 1179
				w, -- 1179
				h, -- 1179
				inputMode, -- 1179
				gamepadLayout, -- 1179
				safe -- 1179
			) -- 1179
		else -- 1179
			if cam ~= nil and self.letterbox < 0.35 then -- 1181
				self:drawDiscoveryMarkers( -- 1182
					uiDraw, -- 1182
					uiInkDraw, -- 1182
					uiGlow, -- 1182
					art, -- 1182
					texts, -- 1182
					p, -- 1182
					cam, -- 1182
					uiScale, -- 1182
					assistHintsEnabled, -- 1182
					inputMode, -- 1182
					gamepadLayout, -- 1182
					w, -- 1182
					h, -- 1182
					safe -- 1182
				) -- 1182
			end -- 1182
			self:drawGuidanceStrip( -- 1184
				uiDraw, -- 1184
				uiInkDraw, -- 1184
				uiGlow, -- 1184
				art, -- 1184
				texts, -- 1184
				p, -- 1184
				w, -- 1184
				h, -- 1184
				assistHintsEnabled, -- 1184
				inputMode, -- 1184
				gamepadLayout, -- 1184
				safe, -- 1184
				hasRouteTrackTop, -- 1184
				precomputedGuide -- 1184
			) -- 1184
			self:drawDialogueStrip( -- 1185
				uiDraw, -- 1185
				uiInkDraw, -- 1185
				uiGlow, -- 1185
				art, -- 1185
				texts, -- 1185
				p, -- 1185
				w, -- 1185
				h, -- 1185
				inputMode, -- 1185
				safe, -- 1185
				cam, -- 1185
				uiScale, -- 1185
				worldPromptActive -- 1185
			) -- 1185
			if self.notePeekT > 0 and (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-follow" then -- 1186
				self:drawNeedleNotePeek( -- 1187
					uiDraw, -- 1187
					uiInkDraw, -- 1187
					art, -- 1187
					texts, -- 1187
					w, -- 1187
					h, -- 1187
					safe -- 1187
				) -- 1187
			end -- 1187
		end -- 1187
	end -- 1187
	if self.bannerT > 0 and not p.paused and not p:isStoryDialogActive() then -- 1193
		self:drawAreaBanner( -- 1194
			uiDraw, -- 1194
			uiInkDraw, -- 1194
			art, -- 1194
			texts, -- 1194
			p.room.key, -- 1194
			w, -- 1194
			h, -- 1194
			safe -- 1194
		) -- 1194
	end -- 1194
	if self.wipeT > 0.01 then -- 1198
		local k = math.min(1, self.wipeT * (in3D and 0.95 or 1.15)) -- 1199
		local a = math.floor((in3D and 196 or 255) * k * k + 0.5) -- 1200
		uiDraw:drawRect( -- 1201
			Rect(0, 0, w, h), -- 1201
			Color(9, 11, 17, a) -- 1201
		) -- 1201
		if not in3D then -- 1202
			art:tryPlace( -- 1203
				"ink_petal_mist", -- 1203
				"wipe_mist", -- 1203
				w * 0.5, -- 1203
				h * 0.5, -- 1203
				w * 0.65, -- 1203
				h * 0.65, -- 1203
				{ -- 1203
					color = toColor(PALETTE.inkMist), -- 1204
					opacity = 0.2 * self.wipeT, -- 1204
					layer = 5 -- 1204
				} -- 1204
			) -- 1204
		end -- 1204
	end -- 1204
end -- 1136
function NarrativeRenderer.prototype.drawCutsceneDialogue(self, uiDraw, uiInkDraw, art, texts, p, w, h, safe, uiGlow) -- 1215
	if safe == nil then -- 1223
		safe = ZERO_SAFE_INSETS -- 1223
	end -- 1223
	if p.paused then -- 1226
		return -- 1227
	end -- 1227
	local key = p.room.key -- 1229
	local allowDialogue = (key == "prologue" or key == "city_night") and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide" and self.activeLine ~= nil and self.activeLine.id == "D34" or p.phase == "prologue-give") or (key == "gate" or key == "city_night") and p.phase == "gate-wait" or key == "tower" and p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 -- 1230
	local cx = w * 0.5 -- 1240
	local cy = ((key == "gate" or key == "city_night") and p.phase == "gate-wait" and 78 or 54) + safe.bottom * 0.5 -- 1241
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 1243
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 1244
		local capY = cy + 52 -- 1245
		drawSilkVeil( -- 1246
			uiDraw, -- 1246
			art, -- 1246
			"cut_mute_veil", -- 1246
			cx, -- 1246
			capY, -- 1246
			172, -- 1246
			26, -- 1246
			PALETTE.inkWarm, -- 1246
			0.76 * capAlpha, -- 1246
			0 -- 1246
		) -- 1246
		texts:put( -- 1247
			"xs", -- 1247
			self.muteCaption, -- 1247
			cx, -- 1247
			capY, -- 1247
			toColor(PALETTE.amberCore), -- 1247
			0.5, -- 1247
			0.5, -- 1247
			"Center", -- 1247
			1.4, -- 1247
			0.94 * capAlpha, -- 1247
			0.08 -- 1247
		) -- 1247
	end -- 1247
	if not allowDialogue or self.activeLine == nil then -- 1250
		return -- 1251
	end -- 1251
	self.lastRenderMode = "cinematic" -- 1253
	local sp = speakerIdOf(self.activeLine) -- 1254
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1255
	____exports.drawCinematicDialoguePanel( -- 1256
		uiDraw, -- 1256
		uiInkDraw, -- 1256
		uiGlow, -- 1256
		art, -- 1256
		texts, -- 1256
		{ -- 1256
			speaker = sp, -- 1257
			who = self.activeLine.who, -- 1258
			text = self.activeLine.text, -- 1259
			urgent = self.activeLine.urgent == true, -- 1260
			alpha = fadeOut, -- 1261
			elapsed = self.activeLineElapsed, -- 1262
			cx = cx, -- 1263
			cy = cy, -- 1264
			maxW = w - 56 - safe.left - safe.right, -- 1265
			slotPrefix = "cut_dlg", -- 1266
			pulsePhase = self.time -- 1267
		} -- 1267
	) -- 1267
end -- 1215
function NarrativeRenderer.prototype.isCombatNoiseFlash(self, fl) -- 1272
	return fl == "命中" or fl == "打空" or fl == "翻滚" or fl == "翻滚结束" or (string.find(fl, "敌兵出现", nil, true) or 0) - 1 == 0 or (string.find(fl, "盾面挡下", nil, true) or 0) - 1 == 0 -- 1273
end -- 1272
function NarrativeRenderer.prototype.isKeyHintSegment(self, seg) -- 1281
	return (string.find(seg, "按 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "点 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Shift", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Ctrl", nil, true) or 0) - 1 >= 0 or (string.find(seg, "A/D", nil, true) or 0) - 1 >= 0 or (string.find(seg, "限时", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 再玩", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拉开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 敲", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 递", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 送", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 交", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拿", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 选", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 1", nil, true) or 0) - 1 >= 0 -- 1282
end -- 1281
function NarrativeRenderer.prototype.stripKeyHintClause(self, fl) -- 1304
	if not self:isKeyHintSegment(fl) then -- 1305
		return fl -- 1306
	end -- 1306
	local parts = __TS__StringSplit(fl, " · ") -- 1308
	if #parts <= 1 then -- 1309
		return "" -- 1310
	end -- 1310
	local kept = {} -- 1312
	local i = 0 -- 1313
	do -- 1313
		i = 0 -- 1314
		while i < #parts do -- 1314
			local seg = __TS__StringTrim(parts[i + 1]) -- 1315
			if seg ~= "" and not self:isKeyHintSegment(seg) then -- 1316
				kept[#kept + 1] = seg -- 1317
			end -- 1317
			i = i + 1 -- 1314
		end -- 1314
	end -- 1314
	return table.concat(kept, " · ") -- 1320
end -- 1304
function NarrativeRenderer.prototype.splitInlineKeySegments(self, text) -- 1323
	local out = {} -- 1324
	local cursor = 0 -- 1325
	while cursor < #text do -- 1326
		local lb = (string.find( -- 1327
			text, -- 1327
			"[", -- 1327
			math.max(cursor + 1, 1), -- 1327
			true -- 1327
		) or 0) - 1 -- 1327
		if lb < 0 then -- 1328
			out[#out + 1] = { -- 1329
				isKey = false, -- 1329
				value = __TS__StringSlice(text, cursor) -- 1329
			} -- 1329
			break -- 1330
		end -- 1330
		local rb = (string.find( -- 1332
			text, -- 1332
			"]", -- 1332
			math.max(lb + 1 + 1, 1), -- 1332
			true -- 1332
		) or 0) - 1 -- 1332
		if rb < 0 or rb - lb - 1 <= 0 or rb - lb - 1 > 16 then -- 1333
			out[#out + 1] = { -- 1334
				isKey = false, -- 1334
				value = __TS__StringSlice(text, cursor) -- 1334
			} -- 1334
			break -- 1335
		end -- 1335
		if lb > cursor then -- 1337
			out[#out + 1] = { -- 1338
				isKey = false, -- 1338
				value = __TS__StringSlice(text, cursor, lb) -- 1338
			} -- 1338
		end -- 1338
		out[#out + 1] = { -- 1340
			isKey = true, -- 1340
			value = __TS__StringSlice(text, lb + 1, rb) -- 1340
		} -- 1340
		cursor = rb + 1 -- 1341
	end -- 1341
	return out -- 1343
end -- 1323
function NarrativeRenderer.prototype.measureInlineSegments(self, segs, fontSize) -- 1346
	local total = 0 -- 1347
	local i = 0 -- 1348
	do -- 1348
		i = 0 -- 1349
		while i < #segs do -- 1349
			local seg = segs[i + 1] -- 1350
			if seg.isKey then -- 1351
				total = total + (math.max( -- 1352
					24, -- 1352
					visualTextWidth(seg.value, 14) + 14 -- 1352
				) + 6) -- 1352
			else -- 1352
				total = total + visualTextWidth(seg.value, fontSize) -- 1354
			end -- 1354
			i = i + 1 -- 1349
		end -- 1349
	end -- 1349
	return total -- 1357
end -- 1346
function NarrativeRenderer.prototype.drawInlineSegments(self, uiInkDraw, texts, segs, startX, cy, bucket, fontSize, accent, textCol, alpha, urgent) -- 1360
	local x = startX -- 1373
	local i = 0 -- 1374
	do -- 1374
		i = 0 -- 1375
		while i < #segs do -- 1375
			local seg = segs[i + 1] -- 1376
			if seg.isKey then -- 1377
				local kw = math.max( -- 1378
					24, -- 1378
					visualTextWidth(seg.value, 14) + 14 -- 1378
				) -- 1378
				drawSilkKeycap( -- 1379
					uiInkDraw, -- 1379
					texts, -- 1379
					x + 3, -- 1379
					cy - 10, -- 1379
					kw, -- 1379
					20, -- 1379
					seg.value, -- 1379
					accent, -- 1379
					alpha, -- 1379
					urgent -- 1379
				) -- 1379
				x = x + (kw + 6) -- 1380
			elseif seg.value ~= "" then -- 1381
				texts:put( -- 1382
					bucket, -- 1382
					seg.value, -- 1382
					x, -- 1382
					cy, -- 1382
					toColor(textCol), -- 1382
					0, -- 1382
					0.5, -- 1382
					"Left", -- 1382
					0.4, -- 1382
					0.98 * alpha, -- 1382
					0.12 -- 1382
				) -- 1382
				x = x + visualTextWidth(seg.value, fontSize) -- 1383
			end -- 1383
			i = i + 1 -- 1375
		end -- 1375
	end -- 1375
end -- 1360
function NarrativeRenderer.prototype.drawPrologueEscapeGuide(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe, guide) -- 1389
	self:drawGuidanceStrip( -- 1403
		uiDraw, -- 1403
		uiInkDraw, -- 1403
		uiGlow, -- 1403
		art, -- 1403
		texts, -- 1403
		p, -- 1403
		w, -- 1403
		h, -- 1403
		true, -- 1403
		inputMode, -- 1403
		gamepadLayout, -- 1403
		safe, -- 1403
		false, -- 1403
		guide, -- 1403
		true -- 1403
	) -- 1403
end -- 1389
function NarrativeRenderer.prototype.drawGuidanceStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, hasRouteTrackTop, precomputedGuide, ignoreLetterbox) -- 1413
	if hasRouteTrackTop == nil then -- 1426
		hasRouteTrackTop = false -- 1426
	end -- 1426
	if ignoreLetterbox == nil then -- 1428
		ignoreLetterbox = false -- 1428
	end -- 1428
	if not ignoreLetterbox and self.letterbox > 0.45 then -- 1430
		return -- 1431
	end -- 1431
	if p.craftBench.active or p.reloadOpen and p.room.key ~= "tutorial" then -- 1433
		return -- 1434
	end -- 1434
	local rawGuide = self:resolveGuideWithFlash(p, assistHintsEnabled, precomputedGuide) -- 1436
	local guide = p.room.key == "tower" and p.phase == "tower-desk" and self.towerDeskTalkFinished and __TS__ObjectAssign({}, rawGuide, {urgent = true}) or rawGuide -- 1437
	if guide.headline == "" then -- 1440
		return -- 1441
	end -- 1441
	local text = assistHintsEnabled and getActiveTarget():adaptHintSentence(guide.headline, inputMode, gamepadLayout) or guide.headline -- 1443
	local hasGateTopHud = (p.room.key == "gate" or p.room.key == "city_night") and (p.phase == "gate-idle" or p.phase == "gate-hold" or p.phase == "gate-wait" or p.phase == "gate-hand") -- 1447
	local hasTalentTopHud = #p:getStoryTalentOffers() > 0 and not p.craftBench.active and not p.reloadOpen -- 1449
	if hasTalentTopHud and not guide.urgent then -- 1450
		return -- 1451
	end -- 1451
	local cx = w * 0.5 -- 1454
	local topOffset = hasGateTopHud and 114 or (hasRouteTrackTop and 74 or 46) -- 1455
	local alpha = self.bannerT > 1.8 and not guide.urgent and 0.58 or 0.96 -- 1456
	if not assistHintsEnabled then -- 1459
		local cy = h - topOffset - safe.top -- 1460
		local hasCue = guide.cue ~= "" -- 1461
		local textW = visualTextWidth(text, 15) -- 1462
		local contentW = textW + (hasCue and 36 or 0) -- 1463
		local stripW = math.min( -- 1464
			w - 360 - safe.left - safe.right, -- 1464
			math.max(240, contentW + 76) -- 1464
		) -- 1464
		drawSilkVeil( -- 1465
			uiDraw, -- 1465
			art, -- 1465
			"guide_top_veil", -- 1465
			cx, -- 1465
			cy, -- 1465
			stripW, -- 1465
			30, -- 1465
			guide.urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 1465
			0.68 * alpha, -- 1465
			-1 -- 1465
		) -- 1465
		drawHairline( -- 1466
			uiInkDraw, -- 1466
			art, -- 1466
			"guide_top_line", -- 1466
			cx, -- 1466
			cy + 13, -- 1466
			stripW * 0.56, -- 1466
			guide.urgent and PALETTE.rouge or PALETTE.silkDim, -- 1466
			(guide.urgent and 0.64 or 0.34) * alpha, -- 1466
			false, -- 1466
			2 -- 1466
		) -- 1466
		if hasCue then -- 1467
			local startX = cx - contentW * 0.5 -- 1468
			local cueCol = guide.urgent and PALETTE.rouge or (p.childMode and PALETTE.amber or PALETTE.cyan) -- 1469
			drawBlossomDot( -- 1470
				uiInkDraw, -- 1470
				art, -- 1470
				"guide_cue_dot", -- 1470
				startX + 4, -- 1470
				cy, -- 1470
				8, -- 1470
				cueCol, -- 1470
				0.88 * alpha, -- 1470
				4 -- 1470
			) -- 1470
			texts:put( -- 1471
				"xs", -- 1471
				guide.cue, -- 1471
				startX + 18, -- 1471
				cy, -- 1471
				toColor(guide.urgent and PALETTE.crimsonCore or cueCol), -- 1471
				0.5, -- 1471
				0.5, -- 1471
				"Center", -- 1471
				0, -- 1471
				0.94 * alpha, -- 1471
				0.08 -- 1471
			) -- 1471
			uiInkDraw:drawSegment( -- 1472
				Vec2(startX + 29, cy - 6), -- 1472
				Vec2(startX + 29, cy + 6), -- 1472
				0.65, -- 1472
				toColor(PALETTE.silkDim, 95 * alpha) -- 1472
			) -- 1472
			texts:put( -- 1473
				"xs", -- 1473
				text, -- 1473
				startX + 36, -- 1473
				cy, -- 1473
				toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1473
				0, -- 1473
				0.5, -- 1473
				"Left", -- 1473
				0.6, -- 1473
				0.94 * alpha, -- 1473
				0.08 -- 1473
			) -- 1473
		else -- 1473
			texts:put( -- 1475
				"xs", -- 1475
				text, -- 1475
				cx, -- 1475
				cy, -- 1475
				toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1475
				0.5, -- 1475
				0.5, -- 1475
				"Center", -- 1475
				0.6, -- 1475
				0.92 * alpha, -- 1475
				0.08 -- 1475
			) -- 1475
		end -- 1475
		return -- 1477
	end -- 1477
	if text ~= self.lastGuideText then -- 1481
		if self.lastGuideText ~= "" then -- 1482
			self.guideChangeT = 0.45 -- 1483
		end -- 1483
		self.lastGuideText = text -- 1485
	end -- 1485
	if self.lastActorRole ~= "" and self.lastActorRole ~= guide.actorRole then -- 1487
		self.roleSwitchT = 1.4 -- 1488
	end -- 1488
	self.lastActorRole = guide.actorRole -- 1490
	local changePop = self.guideChangeT > 0 and math.sin(self.guideChangeT / 0.45 * math.pi) or 0 -- 1492
	local cy = h - topOffset - safe.top - changePop * 3.5 -- 1493
	local isChild = guide.actorRole == "xiaoman" -- 1495
	local roleLabel = isChild and "满 · 小满" or "戍 · 周戍" -- 1496
	local roleAccent = isChild and PALETTE.amber or PALETTE.cyan -- 1497
	local cardAccent = guide.urgent and PALETTE.rouge or roleAccent -- 1498
	local roleW = 84 -- 1499
	local cueW = guide.cue ~= "" and 30 or 0 -- 1500
	local hasSteps = guide.stepProgress ~= nil and guide.stepProgress.total > 1 -- 1501
	local stepCount = hasSteps and math.min(6, guide.stepProgress.total) or 0 -- 1502
	local stepW = hasSteps and stepCount * 12 + 38 or 0 -- 1503
	local maxCardW = math.max(360, w - 410 - safe.left - safe.right) -- 1505
	local segs = self:splitInlineKeySegments(text) -- 1506
	local bucket = "sm" -- 1507
	local fontSize = 18 -- 1508
	local textW = self:measureInlineSegments(segs, fontSize) -- 1509
	local chromeW = 16 + roleW + 10 + cueW + (hasSteps and stepW + 14 or 0) + 18 -- 1510
	if chromeW + textW > maxCardW then -- 1511
		bucket = "xs" -- 1512
		fontSize = 15 -- 1513
		textW = self:measureInlineSegments(segs, fontSize) -- 1514
	end -- 1514
	local cardW = math.min( -- 1516
		maxCardW, -- 1516
		math.max(310, chromeW + textW) -- 1516
	) -- 1516
	local cardH = 40 -- 1517
	local leftX = cx - cardW * 0.5 -- 1518
	local botY = cy - cardH * 0.5 -- 1519
	local fillCol = guide.urgent and Color( -- 1522
		36, -- 1523
		16, -- 1523
		20, -- 1523
		math.floor(234 * alpha + 0.5) -- 1523
	) or Color( -- 1524
		12, -- 1524
		16, -- 1524
		24, -- 1524
		math.floor(226 * alpha + 0.5) -- 1524
	) -- 1524
	local borderCol = toColor(cardAccent, (guide.urgent and 215 or 155) * alpha) -- 1525
	uiDraw:drawRect( -- 1526
		Rect(leftX, botY, cardW, cardH), -- 1526
		fillCol, -- 1526
		1, -- 1526
		borderCol -- 1526
	) -- 1526
	uiInkDraw:drawSegment( -- 1527
		Vec2(leftX + 6, botY + cardH - 1), -- 1527
		Vec2(leftX + cardW - 6, botY + cardH - 1), -- 1527
		0.9, -- 1527
		toColor(PALETTE.moonPale, 70 * alpha) -- 1527
	) -- 1527
	uiDraw:drawRect( -- 1530
		Rect(leftX, botY, 3.5, cardH), -- 1530
		toColor(cardAccent, 242 * alpha) -- 1530
	) -- 1530
	if changePop > 0.02 then -- 1531
		fillRadialGlow( -- 1532
			uiGlow, -- 1532
			leftX + 24, -- 1532
			cy, -- 1532
			56, -- 1532
			24, -- 1532
			toColor(cardAccent, 115 * changePop * alpha), -- 1532
			Color(cardAccent.r, cardAccent.g, cardAccent.b, 0), -- 1532
			12 -- 1532
		) -- 1532
	end -- 1532
	local cursorX = leftX + 12 -- 1536
	local switchPulse = self.roleSwitchT > 0 and 0.5 + 0.5 * math.sin(self.time * 10.5) or 0 -- 1537
	local roleBoxH = 24 -- 1538
	local roleBoxY = cy - roleBoxH * 0.5 -- 1539
	local roleBg = self.roleSwitchT > 0 and toColor(roleAccent, (92 + 68 * switchPulse) * alpha) or Color( -- 1540
		20, -- 1542
		26, -- 1542
		36, -- 1542
		math.floor(218 * alpha + 0.5) -- 1542
	) -- 1542
	uiDraw:drawRect( -- 1543
		Rect(cursorX, roleBoxY, roleW, roleBoxH), -- 1543
		roleBg, -- 1543
		self.roleSwitchT > 0 and 1.5 or 0.9, -- 1543
		toColor(roleAccent, (self.roleSwitchT > 0 and 250 or 195) * alpha) -- 1543
	) -- 1543
	if self.roleSwitchT > 0 then -- 1544
		fillRadialGlow( -- 1545
			uiGlow, -- 1545
			cursorX + roleW * 0.5, -- 1545
			cy, -- 1545
			52, -- 1545
			22, -- 1545
			toColor(roleAccent, 95 * switchPulse * alpha), -- 1545
			Color(roleAccent.r, roleAccent.g, roleAccent.b, 0), -- 1545
			12 -- 1545
		) -- 1545
	end -- 1545
	texts:put( -- 1547
		"xs", -- 1547
		roleLabel, -- 1547
		cursorX + roleW * 0.5, -- 1547
		cy, -- 1547
		toColor(isChild and PALETTE.amberCore or PALETTE.cyanCore), -- 1547
		0.5, -- 1547
		0.5, -- 1547
		"Center", -- 1547
		0.6, -- 1547
		0.98 * alpha, -- 1547
		0.08 -- 1547
	) -- 1547
	cursorX = cursorX + (roleW + 10) -- 1548
	if guide.cue ~= "" then -- 1551
		drawDiamond( -- 1552
			uiInkDraw, -- 1552
			cursorX + 9, -- 1552
			cy, -- 1552
			9.5, -- 1552
			9.5, -- 1552
			Color( -- 1552
				16, -- 1552
				20, -- 1552
				30, -- 1552
				math.floor(215 * alpha + 0.5) -- 1552
			), -- 1552
			1, -- 1552
			toColor(cardAccent, 210 * alpha) -- 1552
		) -- 1552
		texts:put( -- 1553
			"xs", -- 1553
			guide.cue, -- 1553
			cursorX + 9, -- 1553
			cy, -- 1553
			toColor(guide.urgent and PALETTE.crimsonCore or cardAccent), -- 1553
			0.5, -- 1553
			0.5, -- 1553
			"Center", -- 1553
			0, -- 1553
			0.98 * alpha, -- 1553
			0.08 -- 1553
		) -- 1553
		cursorX = cursorX + cueW -- 1554
	end -- 1554
	local textCol = guide.urgent and PALETTE.crimsonCore or PALETTE.textBright -- 1558
	self:drawInlineSegments( -- 1559
		uiInkDraw, -- 1559
		texts, -- 1559
		segs, -- 1559
		cursorX, -- 1559
		cy, -- 1559
		bucket, -- 1559
		fontSize, -- 1559
		cardAccent, -- 1559
		textCol, -- 1559
		alpha, -- 1559
		guide.urgent -- 1559
	) -- 1559
	if hasSteps and guide.stepProgress ~= nil then -- 1562
		local sp = guide.stepProgress -- 1563
		local rightEnd = leftX + cardW - 12 -- 1564
		local stepStr = (tostring(sp.current) .. "/") .. tostring(sp.total) -- 1565
		texts:put( -- 1566
			"xs", -- 1566
			stepStr, -- 1566
			rightEnd, -- 1566
			cy, -- 1566
			toColor(cardAccent), -- 1566
			1, -- 1566
			0.5, -- 1566
			"Right", -- 1566
			0.4, -- 1566
			0.92 * alpha, -- 1566
			0.08 -- 1566
		) -- 1566
		local dotsRight = rightEnd - 28 -- 1567
		local k = 0 -- 1568
		do -- 1568
			k = 0 -- 1569
			while k < stepCount do -- 1569
				local dx = dotsRight - (stepCount - 1 - k) * 12 -- 1570
				local filled = k < sp.current -- 1571
				local current = k == sp.current - 1 -- 1572
				if filled then -- 1573
					drawDiamond( -- 1574
						uiInkDraw, -- 1574
						dx, -- 1574
						cy, -- 1574
						current and 4.2 or 3.4, -- 1574
						current and 4.2 or 3.4, -- 1574
						toColor(cardAccent, 240 * alpha) -- 1574
					) -- 1574
				else -- 1574
					drawDiamond( -- 1576
						uiInkDraw, -- 1576
						dx, -- 1576
						cy, -- 1576
						3.2, -- 1576
						3.2, -- 1576
						Color(0, 0, 0, 0), -- 1576
						0.9, -- 1576
						toColor(PALETTE.silkDim, 145 * alpha) -- 1576
					) -- 1576
				end -- 1576
				k = k + 1 -- 1569
			end -- 1569
		end -- 1569
	end -- 1569
end -- 1413
function NarrativeRenderer.prototype.resolveSpeakerAnchor(self, p, sp) -- 1583
	if sp == "zhoushu" then -- 1584
		if not p.childMode then -- 1585
			return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1586
		end -- 1586
		if p.partner.alive then -- 1588
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 24, depth = p.partner.depth} -- 1589
		end -- 1589
		return nil -- 1591
	end -- 1591
	if sp == "xiaoman" then -- 1593
		if p.childMode then -- 1594
			return {x = p.player.x, y = p.player.y + p.player.h + 22, depth = p.player.depth} -- 1595
		end -- 1595
		if p.carryOn then -- 1597
			return {x = p.player.x - p.player.facing * 10, y = p.player.y + p.player.h + 30, depth = p.player.depth} -- 1598
		end -- 1598
		if p.partner.alive then -- 1604
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 22, depth = p.partner.depth} -- 1605
		end -- 1605
		return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1607
	end -- 1607
	if sp == "raider" then -- 1609
		local best -- 1610
		local bestDist = 1000000000 -- 1611
		local i = 0 -- 1612
		do -- 1612
			i = 0 -- 1613
			while i < #p.enemies do -- 1613
				local e = p.enemies[i + 1] -- 1614
				if e.alive then -- 1615
					local d = math.abs(e.x - p.player.x) -- 1616
					if d < bestDist then -- 1617
						bestDist = d -- 1618
						best = {x = e.x, y = e.y + e.h + 22, depth = e.depth or 0} -- 1619
					end -- 1619
				end -- 1619
				i = i + 1 -- 1613
			end -- 1613
		end -- 1613
		return best -- 1623
	end -- 1623
	if sp == "scavenger" then -- 1625
		local sx = p.scavX > 0 and p.scavX or p.ox + 520 -- 1626
		return {x = sx, y = 84, depth = 0} -- 1627
	end -- 1627
	if sp == "guard" and p.room.key == "tower" then -- 1629
		local gx = p.phase == "tower-enter" and p.ox + 490 or p.ox + 605 -- 1630
		return {x = gx, y = 112, depth = 0} -- 1631
	end -- 1631
	return nil -- 1633
end -- 1583
function NarrativeRenderer.prototype.drawBarkBubble(self, uiDraw, uiInkDraw, uiGlow, art, texts, line, anchor, cam, uiScale, w, h, safe, worldPromptActive) -- 1641
	local sp = speakerIdOf(line) -- 1656
	local urgent = line.urgent == true -- 1657
	local accent = ____exports.speakerAccentOf(sp, urgent) -- 1658
	local enterK = math.max( -- 1659
		0, -- 1659
		math.min(1, self.activeLineElapsed / 0.14) -- 1659
	) -- 1659
	local ease = 1 - (1 - enterK) * (1 - enterK) -- 1660
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1661
	local alpha = (0.28 + 0.72 * ease) * fadeOut -- 1662
	local pt = cam:worldToScreen(anchor.x, anchor.y, anchor.depth) -- 1664
	local scale = math.max(0.25, uiScale) -- 1665
	local rawX = pt.x / scale -- 1666
	local rawY = pt.y / scale + (worldPromptActive and 42 or 0) + (1 - ease) * -6 -- 1667
	local nameLabel = line.who ~= "" and line.who or ____exports.speakerSealOf(sp) -- 1669
	local maxBubW = math.min(w - 64 - safe.left - safe.right, 520) -- 1670
	local bl = layoutBarkDialogue(line.text, nameLabel, maxBubW) -- 1671
	local bubW = bl.width -- 1672
	local bubH = bl.height -- 1673
	local minX = bubW * 0.5 + 22 + safe.left -- 1675
	local maxX = w - bubW * 0.5 - 22 - safe.right -- 1676
	local bx = math.max( -- 1677
		minX, -- 1677
		math.min(maxX, rawX) -- 1677
	) -- 1677
	local minBotY = 98 + safe.bottom - 21 -- 1679
	local maxBotY = h - 97 - safe.top - bubH -- 1680
	local botY = math.max( -- 1681
		minBotY, -- 1681
		math.min(maxBotY, rawY + 12) -- 1681
	) -- 1681
	local by = botY + bubH * 0.5 -- 1682
	self.lastRenderMode = "bark" -- 1684
	self.lastBubbleX = bx -- 1685
	self.lastBubbleY = by -- 1686
	local leftX = bx - bubW * 0.5 -- 1688
	local topY = botY + bubH -- 1689
	fillRadialGlow( -- 1692
		uiGlow, -- 1693
		bx, -- 1694
		by, -- 1695
		bubW * 0.52, -- 1696
		bubH * 0.95, -- 1697
		toColor( -- 1698
			accent, -- 1698
			math.floor(32 * alpha + 0.5) -- 1698
		), -- 1698
		toColor(accent, 0), -- 1699
		10 -- 1700
	) -- 1700
	uiDraw:drawRect( -- 1702
		Rect(leftX, botY, bubW, bubH), -- 1703
		Color( -- 1704
			10, -- 1704
			14, -- 1704
			22, -- 1704
			math.floor(234 * alpha + 0.5) -- 1704
		), -- 1704
		1.15, -- 1705
		toColor( -- 1706
			accent, -- 1706
			math.floor((urgent and 220 or 175) * alpha + 0.5) -- 1706
		) -- 1706
	) -- 1706
	drawHairline( -- 1708
		uiInkDraw, -- 1708
		art, -- 1708
		"bark_top_line", -- 1708
		bx, -- 1708
		topY, -- 1708
		bubW * 0.72, -- 1708
		accent, -- 1708
		0.72 * alpha, -- 1708
		false, -- 1708
		3 -- 1708
	) -- 1708
	local tipX = math.max( -- 1711
		leftX + 18, -- 1711
		math.min(leftX + bubW - 18, rawX) -- 1711
	) -- 1711
	uiDraw:drawPolygon( -- 1712
		{ -- 1713
			Vec2(tipX - 7, botY + 0.5), -- 1713
			Vec2(tipX + 7, botY + 0.5), -- 1713
			Vec2(tipX, botY - 8) -- 1713
		}, -- 1713
		Color( -- 1714
			10, -- 1714
			14, -- 1714
			22, -- 1714
			math.floor(234 * alpha + 0.5) -- 1714
		), -- 1714
		0.9, -- 1715
		toColor( -- 1716
			accent, -- 1716
			math.floor(175 * alpha + 0.5) -- 1716
		) -- 1716
	) -- 1716
	local padX = 14 -- 1720
	local nameX = leftX + padX -- 1721
	if not bl.stacked then -- 1722
		local divX = nameX + bl.nameWidth + 9 -- 1723
		local textX = leftX + bl.textX -- 1724
		texts:put( -- 1725
			"xs", -- 1725
			nameLabel, -- 1725
			nameX, -- 1725
			botY + bl.nameY, -- 1725
			toColor(urgent and PALETTE.crimsonCore or accent), -- 1725
			0, -- 1725
			0.5, -- 1725
			"Left", -- 1725
			0.8, -- 1725
			0.96 * alpha, -- 1725
			0.08 -- 1725
		) -- 1725
		uiInkDraw:drawSegment( -- 1726
			Vec2(divX, botY + bl.nameY - 9), -- 1726
			Vec2(divX, botY + bl.nameY + 9), -- 1726
			0.8, -- 1726
			toColor( -- 1726
				accent, -- 1726
				math.floor(115 * alpha + 0.5) -- 1726
			) -- 1726
		) -- 1726
		texts:put( -- 1727
			bl.font.bucket, -- 1728
			bl.lines[1], -- 1729
			textX, -- 1730
			botY + bl.bodyY[1], -- 1731
			toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 1732
			0, -- 1733
			0.5, -- 1734
			"Left", -- 1735
			bl.font.spacing, -- 1736
			0.99 * alpha, -- 1737
			0.08 -- 1738
		) -- 1738
	else -- 1738
		texts:put( -- 1741
			"xs", -- 1741
			nameLabel, -- 1741
			nameX, -- 1741
			botY + bl.nameY, -- 1741
			toColor(urgent and PALETTE.crimsonCore or accent), -- 1741
			0, -- 1741
			0.5, -- 1741
			"Left", -- 1741
			0.8, -- 1741
			0.96 * alpha, -- 1741
			0.08 -- 1741
		) -- 1741
		local bi = 0 -- 1742
		do -- 1742
			bi = 0 -- 1743
			while bi < #bl.lines do -- 1743
				texts:put( -- 1744
					bl.font.bucket, -- 1745
					bl.lines[bi + 1], -- 1746
					nameX, -- 1747
					botY + bl.bodyY[bi + 1], -- 1748
					toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 1749
					0, -- 1750
					0.5, -- 1751
					"Left", -- 1752
					bl.font.spacing, -- 1753
					0.99 * alpha, -- 1754
					0.08 -- 1755
				) -- 1755
				bi = bi + 1 -- 1743
			end -- 1743
		end -- 1743
	end -- 1743
end -- 1641
function NarrativeRenderer.prototype.drawNeedleNotePeek(self, uiDraw, uiInkDraw, art, texts, w, h, safe) -- 1764
	local fadeIn = math.min(1, (2.8 - self.notePeekT) / 0.28) -- 1773
	local fadeOut = math.min(1, self.notePeekT / 0.55) -- 1774
	local alpha = math.max( -- 1775
		0, -- 1775
		math.min(1, fadeIn * fadeOut) -- 1775
	) -- 1775
	if alpha <= 0.02 then -- 1776
		return -- 1777
	end -- 1777
	local cardW = 276 -- 1779
	local cardH = 86 -- 1780
	local cx = w - cardW * 0.5 - 28 - safe.right -- 1781
	local cy = h - 134 - safe.top -- 1782
	local lx = cx - cardW * 0.5 -- 1783
	local by = cy - cardH * 0.5 -- 1784
	if not art:tryPlace( -- 1786
		"ink_song_paper", -- 1786
		"note_peek_paper", -- 1786
		cx, -- 1786
		cy, -- 1786
		cardW, -- 1786
		cardH, -- 1786
		{opacity = 0.94 * alpha, layer = 1} -- 1786
	) then -- 1786
		uiDraw:drawRect( -- 1787
			Rect(lx, by, cardW, cardH), -- 1787
			toColor( -- 1787
				PALETTE.xuanPaper, -- 1787
				math.floor(240 * alpha + 0.5) -- 1787
			), -- 1787
			1, -- 1787
			toColor( -- 1787
				PALETTE.rouge, -- 1787
				math.floor(145 * alpha + 0.5) -- 1787
			) -- 1787
		) -- 1787
	end -- 1787
	uiInkDraw:drawRect( -- 1789
		Rect(lx + 6, by + 6, cardW - 12, cardH - 12), -- 1789
		Color(0, 0, 0, 0), -- 1789
		0.8, -- 1789
		toColor( -- 1789
			PALETTE.rouge, -- 1789
			math.floor(118 * alpha + 0.5) -- 1789
		) -- 1789
	) -- 1789
	art:tryPlacePath( -- 1790
		"assets/art/sprites_fe.clip|tower_pouch_note", -- 1790
		"note_peek_pouch", -- 1790
		lx + 34, -- 1790
		cy, -- 1790
		42, -- 1790
		34, -- 1790
		{ -- 1790
			anchorX = 0.5, -- 1791
			anchorY = 0.5, -- 1791
			preserveAspect = true, -- 1791
			smooth = false, -- 1791
			opacity = 0.95 * alpha, -- 1791
			layer = 3 -- 1791
		} -- 1791
	) -- 1791
	local tx = lx + 64 -- 1793
	local note = wrapBlock(NEEDLE_NOTE_LINES[1], cardW - 64 - 16, 18, 0.6) -- 1794
	texts:put( -- 1795
		"xs", -- 1795
		"红布袋 · 托孤手书", -- 1795
		tx, -- 1795
		cy + 24, -- 1795
		toColor(PALETTE.rouge), -- 1795
		0, -- 1795
		0.5, -- 1795
		"Left", -- 1795
		1.2, -- 1795
		0.9 * alpha, -- 1795
		0 -- 1795
	) -- 1795
	local ni = 0 -- 1796
	do -- 1796
		ni = 0 -- 1797
		while ni < #note.lines do -- 1797
			texts:put( -- 1798
				"sm", -- 1798
				note.lines[ni + 1], -- 1798
				tx, -- 1798
				cy + 6 - ni * 22, -- 1798
				toColor(PALETTE.xuanInk), -- 1798
				0, -- 1798
				0.5, -- 1798
				"Left", -- 1798
				0.6, -- 1798
				0.96 * alpha, -- 1798
				0 -- 1798
			) -- 1798
			ni = ni + 1 -- 1797
		end -- 1797
	end -- 1797
	local noteSignY = #note.lines > 1 and cy - 34 or cy - 24 -- 1800
	texts:put( -- 1801
		"xs", -- 1801
		"—— " .. NEEDLE_NOTE_LINES[2], -- 1801
		lx + cardW - 16, -- 1801
		noteSignY, -- 1801
		toColor(PALETTE.xuanInkSub), -- 1801
		1, -- 1801
		0.5, -- 1801
		"Right", -- 1801
		1, -- 1801
		0.88 * alpha, -- 1801
		0 -- 1801
	) -- 1801
end -- 1764
function NarrativeRenderer.prototype.drawInteractiveStoryDialog(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe) -- 1807
	local curId = p:getCurrentStoryDialogId() -- 1820
	local line = dialogueById(curId) -- 1821
	if line == nil then -- 1822
		return -- 1823
	end -- 1823
	self.lastRenderMode = "cinematic" -- 1825
	local cx = w * 0.5 -- 1826
	local touchLift = inputMode == "touch" and 28 or 0 -- 1827
	local cy = 62 + touchLift + safe.bottom * 0.5 -- 1828
	local stepNum = p.storyDialogIdx + 1 -- 1829
	local totalNum = #p.storyDialogIds -- 1830
	local ready = p.storyDialogElapsed >= 0.3 -- 1831
	local rawPrompt = inputMode == "touch" and ((("轻触继续  (" .. tostring(stepNum)) .. "/") .. tostring(totalNum)) .. ")" or ((("按 E / 空格 / 左键 继续  (" .. tostring(stepNum)) .. "/") .. tostring(totalNum)) .. ")" -- 1832
	local promptText = getActiveTarget():adaptHintSentence(rawPrompt, inputMode, gamepadLayout) -- 1835
	local subPulse = ready and 0.7 + 0.3 * math.sin(self.time * 4.2) or 0.35 -- 1836
	____exports.drawCinematicDialoguePanel( -- 1838
		uiDraw, -- 1838
		uiInkDraw, -- 1838
		uiGlow, -- 1838
		art, -- 1838
		texts, -- 1838
		{ -- 1838
			speaker = speakerIdOf(line), -- 1839
			who = line.who, -- 1840
			text = line.text, -- 1841
			subText = promptText, -- 1842
			subAlpha = subPulse, -- 1843
			urgent = line.urgent == true, -- 1844
			alpha = 0.99, -- 1845
			elapsed = p.storyDialogElapsed, -- 1846
			cx = cx, -- 1847
			cy = cy, -- 1848
			maxW = w - 56 - safe.left - safe.right, -- 1849
			slotPrefix = "story_dlg", -- 1850
			pulsePhase = self.time -- 1851
		} -- 1851
	) -- 1851
end -- 1807
function NarrativeRenderer.prototype.drawDiscoveryMarkers(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, cam, uiScale, assistHintsEnabled, inputMode, gamepadLayout, w, h, safe) -- 1858
	local key = p.room.key -- 1874
	local ox = p.ox -- 1875
	local px = p.player.x -- 1876
	local target -- 1877
	if key == "prologue" and p.phase == "prologue-follow" then -- 1879
		if not self.triggeredBeats.opt_pinwheel and math.abs(px - (ox + 125)) <= 165 then -- 1880
			target = {beat = "opt_pinwheel", wx = ox + 125, wy = 76, label = "纸风车"} -- 1881
		elseif not self.triggeredBeats.p3_well and math.abs(px - (ox + 485)) <= 150 then -- 1882
			target = {beat = "p3_well", wx = ox + 485, wy = 68, label = "红绳木桶"} -- 1883
		end -- 1883
	elseif key == "s2-drygoods" then -- 1885
		if self.lastS2BoardOpen and not self.triggeredBeats.opt_shadowdisc and math.abs(px - (ox + 555)) <= 155 then -- 1886
			target = {beat = "opt_shadowdisc", wx = ox + 555, wy = 74, label = "影戏盘"} -- 1887
		elseif not self.triggeredBeats.opt_needlebox and math.abs(px - (ox + 1360)) <= 165 then -- 1888
			target = {beat = "opt_needlebox", wx = ox + 1360, wy = 72, label = "旧针线匣"} -- 1889
		end -- 1889
	elseif key == "outside" and not self.triggeredBeats.opt_shell and math.abs(px - (ox + 890)) <= 160 then -- 1891
		target = {beat = "opt_shell", wx = ox + 890, wy = 78, label = "贝壳风铃"} -- 1892
	elseif key == "forest" and not self.triggeredBeats.opt_hollow and math.abs(px - (ox + 350)) <= 145 then -- 1893
		target = {beat = "opt_hollow", wx = ox + 350, wy = 56, label = "老松树洞"} -- 1894
	elseif key == "tower" and p.phase == "tower-wait" and not self.triggeredBeats.opt_lantern and math.abs(px - (ox + 345)) <= 135 then -- 1895
		target = {beat = "opt_lantern", wx = ox + 345, wy = 74, label = "晓风旧灯"} -- 1896
	end -- 1896
	if target == nil then -- 1899
		return -- 1900
	end -- 1900
	local scale = math.max(0.25, uiScale) -- 1902
	local pt = cam:worldToScreen(target.wx, target.wy, 0) -- 1903
	local sx = math.max( -- 1904
		72 + safe.left, -- 1904
		math.min(w - 72 - safe.right, pt.x / scale) -- 1904
	) -- 1904
	local sy = math.max( -- 1905
		96 + safe.bottom, -- 1905
		math.min( -- 1905
			h - 110 - safe.top, -- 1905
			pt.y / scale + math.sin(self.time * 3) * 3 -- 1905
		) -- 1905
	) -- 1905
	local pulse = 0.65 + 0.35 * math.sin(self.time * 4) -- 1906
	fillRadialGlow( -- 1908
		uiGlow, -- 1908
		sx, -- 1908
		sy, -- 1908
		26, -- 1908
		26, -- 1908
		Color( -- 1908
			246, -- 1908
			208, -- 1908
			134, -- 1908
			math.floor(74 * pulse + 0.5) -- 1908
		), -- 1908
		Color(246, 208, 134, 0), -- 1908
		10 -- 1908
	) -- 1908
	drawBlossomDot( -- 1909
		uiInkDraw, -- 1909
		art, -- 1909
		"disc_glint", -- 1909
		sx, -- 1909
		sy, -- 1909
		10, -- 1909
		PALETTE.amberCore, -- 1909
		0.92 * pulse, -- 1909
		4 -- 1909
	) -- 1909
	local nearEnough = math.abs(px - target.wx) <= 95 -- 1911
	if nearEnough then -- 1912
		local rawTag = assistHintsEnabled and (getActiveTarget():adaptWorldKeyTag("E", inputMode, gamepadLayout) .. " 细看 · ") .. target.label or "细看 · " .. target.label -- 1913
		local tw = visualTextWidth(rawTag, 15) + 28 -- 1916
		drawSilkVeil( -- 1917
			uiDraw, -- 1917
			art, -- 1917
			"disc_tag_veil", -- 1917
			sx, -- 1917
			sy + 24, -- 1917
			tw, -- 1917
			24, -- 1917
			PALETTE.inkWash, -- 1917
			0.78, -- 1917
			1 -- 1917
		) -- 1917
		texts:put( -- 1918
			"xs", -- 1918
			rawTag, -- 1918
			sx, -- 1918
			sy + 24, -- 1918
			toColor(PALETTE.amberCore), -- 1918
			0.5, -- 1918
			0.5, -- 1918
			"Center", -- 1918
			0.6, -- 1918
			0.94, -- 1918
			0.08 -- 1918
		) -- 1918
	end -- 1918
end -- 1858
function NarrativeRenderer.prototype.drawDialogueStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, safe, cam, uiScale, worldPromptActive) -- 1928
	if uiScale == nil then -- 1940
		uiScale = 1 -- 1940
	end -- 1940
	if worldPromptActive == nil then -- 1941
		worldPromptActive = false -- 1941
	end -- 1941
	self.lastRenderMode = "none" -- 1943
	local cx = w * 0.5 -- 1944
	local touchLift = inputMode == "touch" and self.letterbox <= 0.4 and 22 or 0 -- 1945
	local cy = (self.letterbox > 0.4 and 46 or 54) + touchLift + safe.bottom * 0.5 -- 1946
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 1949
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 1950
		local capY = cy + 52 -- 1951
		drawSilkVeil( -- 1952
			uiDraw, -- 1952
			art, -- 1952
			"mute_sfx_veil", -- 1952
			cx, -- 1952
			capY, -- 1952
			172, -- 1952
			26, -- 1952
			PALETTE.inkWarm, -- 1952
			0.76 * capAlpha, -- 1952
			0 -- 1952
		) -- 1952
		texts:put( -- 1953
			"xs", -- 1953
			self.muteCaption, -- 1953
			cx, -- 1953
			capY, -- 1953
			toColor(PALETTE.amberCore), -- 1953
			0.5, -- 1953
			0.5, -- 1953
			"Center", -- 1953
			1.4, -- 1953
			0.94 * capAlpha, -- 1953
			0.08 -- 1953
		) -- 1953
	end -- 1953
	if (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-count" then -- 1956
		local done = p.countTick >= GATE_COUNT_END -- 1957
		self.lastRenderMode = "cinematic" -- 1958
		____exports.drawCinematicDialoguePanel( -- 1959
			uiDraw, -- 1959
			uiInkDraw, -- 1959
			uiGlow, -- 1959
			art, -- 1959
			texts, -- 1959
			{ -- 1959
				speaker = done and "xiaoman" or "narrator", -- 1960
				who = done and "小满" or "", -- 1961
				text = done and "……二十了。我往北去了。" or "铁门合拢了。她在门外安静地数着数，等里面的人出来……", -- 1962
				alpha = 0.98, -- 1963
				elapsed = 0.5, -- 1964
				cx = cx, -- 1965
				cy = cy, -- 1966
				maxW = w - 56 - safe.left - safe.right, -- 1967
				slotPrefix = "gate_cnt_dlg", -- 1968
				pulsePhase = self.time -- 1969
			} -- 1969
		) -- 1969
		return -- 1971
	end -- 1971
	if self.activeLine == nil then -- 1974
		return -- 1975
	end -- 1975
	local sp = speakerIdOf(self.activeLine) -- 1978
	local tier = dialogueTierOf(self.activeLine) -- 1979
	if tier == "bark" and self.activeLine.urgent ~= true and self:isCombatHot(p) then -- 1982
		return -- 1983
	end -- 1983
	if tier == "bark" and cam ~= nil then -- 1987
		local anchor = self:resolveSpeakerAnchor(p, sp) -- 1988
		if anchor ~= nil then -- 1989
			self:drawBarkBubble( -- 1990
				uiDraw, -- 1991
				uiInkDraw, -- 1992
				uiGlow, -- 1993
				art, -- 1994
				texts, -- 1995
				self.activeLine, -- 1996
				anchor, -- 1997
				cam, -- 1998
				uiScale, -- 1999
				w, -- 2000
				h, -- 2001
				safe, -- 2002
				worldPromptActive -- 2003
			) -- 2003
			return -- 2005
		end -- 2005
	end -- 2005
	self.lastRenderMode = "cinematic" -- 2010
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 2011
	____exports.drawCinematicDialoguePanel( -- 2012
		uiDraw, -- 2012
		uiInkDraw, -- 2012
		uiGlow, -- 2012
		art, -- 2012
		texts, -- 2012
		{ -- 2012
			speaker = sp, -- 2013
			who = self.activeLine.who, -- 2014
			text = self.activeLine.text, -- 2015
			urgent = self.activeLine.urgent == true, -- 2016
			alpha = fadeOut, -- 2017
			elapsed = self.activeLineElapsed, -- 2018
			cx = cx, -- 2019
			cy = cy, -- 2020
			maxW = w - 56 - safe.left - safe.right, -- 2021
			slotPrefix = "main_dlg", -- 2022
			pulsePhase = self.time -- 2023
		} -- 2023
	) -- 2023
end -- 1928
function NarrativeRenderer.prototype.resolveGuideWithFlash(self, p, assistHintsEnabled, precomputed) -- 2028
	local base = precomputed or resolveObjectiveGuide(p, assistHintsEnabled) -- 2033
	if p.room.key == "tutorial" then -- 2034
		return base -- 2035
	end -- 2035
	if p.flash ~= "" and p.flashT > 0 and not self:isCombatNoiseFlash(p.flash) then -- 2037
		if not assistHintsEnabled then -- 2038
			local cleanFlash = self:stripKeyHintClause(p.flash) -- 2039
			if cleanFlash ~= "" then -- 2040
				local isDanger = (string.find(cleanFlash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "追", nil, true) or 0) - 1 >= 0 -- 2041
				local cue = isDanger and "危" or ((p.room.key == "tower" or p.room.key == "prologue") and "" or (p.childMode and "潜" or "")) -- 2042
				return __TS__ObjectAssign({}, base, {cue = cue, headline = cleanFlash, urgent = isDanger}) -- 2043
			end -- 2043
		elseif not base.urgent then -- 2045
			local isDanger = (string.find(p.flash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "追", nil, true) or 0) - 1 >= 0 -- 2046
			if isDanger or (string.find(p.flash, "受惊", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "缺料", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "改制", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "退回", nil, true) or 0) - 1 >= 0 then -- 2047
				return __TS__ObjectAssign({}, base, {cue = isDanger and "危" or base.cue, headline = p.flash, urgent = isDanger}) -- 2048
			end -- 2048
		end -- 2048
	end -- 2048
	return base -- 2052
end -- 2028
function NarrativeRenderer.prototype.composeGuidanceLine(self, p, assistHintsEnabled) -- 2056
	local g = self:resolveGuideWithFlash(p, assistHintsEnabled) -- 2057
	return {cue = g.cue, text = g.headline, urgent = g.urgent} -- 2058
end -- 2056
function NarrativeRenderer.prototype.composeNarrativeLine(self, p, assistHintsEnabled) -- 2062
	if self.activeLine ~= nil then -- 2063
		local spoken = self.activeLine.who ~= "" and ((self.activeLine.who .. "：「") .. self.activeLine.text) .. "」" or self.activeLine.text -- 2064
		local cue = self.activeLine.who == "周戍" and "兄" or (self.activeLine.who == "小满" and "妹" or "") -- 2067
		return {cue = cue, text = spoken, urgent = self.activeLine.urgent == true} -- 2069
	end -- 2069
	return self:composeGuidanceLine(p, assistHintsEnabled) -- 2071
end -- 2062
function NarrativeRenderer.prototype.drawGateCountOverlay(self, uiDraw, uiInkDraw, art, texts, p, w, h) -- 2074
	local frac = math.min(1, p.countTick / GATE_COUNT_END) -- 2083
	local countNum = gateCountAtTick(p.countTick) -- 2084
	uiDraw:drawRect( -- 2085
		Rect(0, 0, w, h), -- 2085
		Color( -- 2085
			7, -- 2085
			9, -- 2085
			15, -- 2085
			math.floor(78 + frac * 116 + 0.5) -- 2085
		) -- 2085
	) -- 2085
	local cy = h * 0.56 -- 2087
	art:tryPlace( -- 2088
		"ink_petal_mist", -- 2088
		"gate_count_mist", -- 2088
		w * 0.5, -- 2088
		cy, -- 2088
		290, -- 2088
		220, -- 2088
		{ -- 2088
			color = toColor(PALETTE.inkMist), -- 2089
			opacity = 0.34 + frac * 0.2, -- 2089
			layer = 0 -- 2089
		} -- 2089
	) -- 2089
	drawMistCurve( -- 2091
		art, -- 2091
		"gate_count_wisp", -- 2091
		w * 0.5, -- 2091
		cy - 8, -- 2091
		420, -- 2091
		76, -- 2091
		PALETTE.jadeMist, -- 2091
		0.22, -- 2091
		0 -- 2091
	) -- 2091
	local numZh = toChineseUpper(countNum) -- 2093
	texts:put( -- 2094
		"title", -- 2094
		numZh, -- 2094
		w * 0.5, -- 2094
		cy + 8, -- 2094
		toColor(PALETTE.textBright), -- 2094
		0.5, -- 2094
		0.5, -- 2094
		"Center", -- 2094
		12, -- 2094
		0.42 + frac * 0.56, -- 2094
		0.1 -- 2094
	) -- 2094
	drawHairline( -- 2095
		uiInkDraw, -- 2095
		art, -- 2095
		"gate_count_div", -- 2095
		w * 0.5, -- 2095
		cy - 34, -- 2095
		240, -- 2095
		PALETTE.silkDim, -- 2095
		0.62, -- 2095
		true, -- 2095
		2 -- 2095
	) -- 2095
	texts:put( -- 2096
		"sm", -- 2096
		"城外静候 · 默数至二十", -- 2096
		w * 0.5, -- 2096
		cy - 58, -- 2096
		toColor(PALETTE.textMid), -- 2096
		0.5, -- 2096
		0.5, -- 2096
		"Center", -- 2096
		3.4, -- 2096
		0.84, -- 2096
		0.08 -- 2096
	) -- 2096
end -- 2074
function NarrativeRenderer.prototype.drawTowerRegistryCard(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout) -- 2106
	local cardW = 588 -- 2119
	local cardH = 382 -- 2120
	local cx = (w - cardW) * 0.5 -- 2121
	local cy = (h - cardH) * 0.5 + 10 -- 2122
	local midX = w * 0.5 -- 2123
	local midY = cy + cardH * 0.5 -- 2124
	uiDraw:drawRect( -- 2127
		Rect(0, 0, w, h), -- 2127
		Color(7, 9, 15, 174) -- 2127
	) -- 2127
	art:tryPlace( -- 2128
		"ink_frame_mask", -- 2128
		"reg_shadow", -- 2128
		midX, -- 2128
		midY - 6, -- 2128
		cardW + 58, -- 2128
		cardH + 50, -- 2128
		{ -- 2128
			color = toColor(PALETTE.voidDark), -- 2129
			opacity = 0.82, -- 2129
			layer = -1 -- 2129
		} -- 2129
	) -- 2129
	if not art:tryPlace( -- 2133
		"ink_song_paper", -- 2133
		"registry_song_paper", -- 2133
		midX, -- 2133
		midY, -- 2133
		cardW, -- 2133
		cardH, -- 2133
		{opacity = 0.98, layer = 1} -- 2133
	) then -- 2133
		uiDraw:drawRect( -- 2134
			Rect(cx, cy, cardW, cardH), -- 2134
			toColor(PALETTE.xuanPaper, 246), -- 2134
			1, -- 2134
			toColor(PALETTE.silkDim, 180) -- 2134
		) -- 2134
	end -- 2134
	fillRadialGlow( -- 2136
		uiGlow, -- 2136
		midX, -- 2136
		midY + 46, -- 2136
		240, -- 2136
		130, -- 2136
		Color(235, 224, 202, 14), -- 2136
		Color(235, 224, 202, 0), -- 2136
		14 -- 2136
	) -- 2136
	local padX = 46 -- 2139
	local padY = 36 -- 2140
	local inX = cx + padX -- 2141
	local inY = cy + padY -- 2142
	local inW = cardW - padX * 2 -- 2143
	local inH = cardH - padY * 2 -- 2144
	local redSilk = toColor(PALETTE.rouge, 118) -- 2145
	local redSilkFaint = toColor(PALETTE.rouge, 64) -- 2146
	uiInkDraw:drawRect( -- 2148
		Rect(inX, inY, inW, inH), -- 2148
		Color(0, 0, 0, 0), -- 2148
		0.9, -- 2148
		redSilk -- 2148
	) -- 2148
	uiInkDraw:drawRect( -- 2149
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 2149
		Color(0, 0, 0, 0), -- 2149
		0.55, -- 2149
		redSilkFaint -- 2149
	) -- 2149
	local headY = inY + inH - 28 -- 2152
	texts:put( -- 2153
		"md", -- 2153
		"北塔入塔登记簿 · 末页", -- 2153
		inX + 20, -- 2153
		headY, -- 2153
		toColor(PALETTE.xuanInk), -- 2153
		0, -- 2153
		0.5, -- 2153
		"Left", -- 2153
		2.4, -- 2153
		0.94, -- 2153
		0 -- 2153
	) -- 2153
	texts:put( -- 2154
		"xs", -- 2154
		"守望行记", -- 2154
		inX + inW - 20, -- 2154
		headY, -- 2154
		toColor(PALETTE.xuanInkSub), -- 2154
		1, -- 2154
		0.5, -- 2154
		"Right", -- 2154
		2, -- 2154
		0.78, -- 2154
		0 -- 2154
	) -- 2154
	uiInkDraw:drawSegment( -- 2155
		Vec2(inX + 14, headY - 22), -- 2155
		Vec2(inX + inW - 14, headY - 22), -- 2155
		0.85, -- 2155
		redSilk -- 2155
	) -- 2155
	local reunion = #p.endingLines >= 2 and p.endingLines[2] ~= "" or p.storyRoute == "soldier" -- 2158
	local row1Y = headY - 56 -- 2159
	texts:put( -- 2160
		"sm", -- 2160
		"肆拾壹   小满 · 持宁村所铜腰牌与手书 · 已入塔", -- 2160
		inX + 20, -- 2160
		row1Y, -- 2160
		toColor(PALETTE.xuanInk), -- 2160
		0, -- 2160
		0.5, -- 2160
		"Left", -- 2160
		0.8, -- 2160
		0.94, -- 2160
		0 -- 2160
	) -- 2160
	texts:put( -- 2161
		"xs", -- 2162
		reunion and "附注：兄妹并肩抵塔；怀铜腰牌、手书一纸。" or (("附注：" .. NEEDLE_NOTE_LINES[1]) .. " —— ") .. NEEDLE_NOTE_LINES[2], -- 2163
		inX + 20, -- 2164
		row1Y - 28, -- 2165
		toColor(PALETTE.xuanInkSub), -- 2166
		0, -- 2167
		0.5, -- 2168
		"Left", -- 2169
		0.6, -- 2170
		0.88, -- 2171
		0 -- 2172
	) -- 2172
	uiInkDraw:drawSegment( -- 2174
		Vec2(inX + 16, row1Y - 48), -- 2174
		Vec2(inX + inW - 16, row1Y - 48), -- 2174
		0.65, -- 2174
		redSilkFaint -- 2174
	) -- 2174
	local blankY = row1Y - 80 -- 2177
	local pulse = 0.66 + 0.34 * math.sin(self.time * 2.2) -- 2178
	if reunion then -- 2179
		texts:put( -- 2180
			"sm", -- 2180
			"肆拾贰   周戍 · 兄妹同行 · 已入塔", -- 2180
			inX + 20, -- 2180
			blankY, -- 2180
			toColor(PALETTE.xuanInk), -- 2180
			0, -- 2180
			0.5, -- 2180
			"Left", -- 2180
			0.8, -- 2180
			0.94, -- 2180
			0 -- 2180
		) -- 2180
		texts:put( -- 2181
			"xs", -- 2181
			"附注：门内断后脱身，同抵北塔值夜室。", -- 2181
			inX + 20, -- 2181
			blankY - 26, -- 2181
			toColor(PALETTE.xuanInkSub), -- 2181
			0, -- 2181
			0.5, -- 2181
			"Left", -- 2181
			0.6, -- 2181
			0.86, -- 2181
			0 -- 2181
		) -- 2181
	else -- 2181
		texts:put( -- 2183
			"sm", -- 2183
			"肆拾贰", -- 2183
			inX + 20, -- 2183
			blankY, -- 2183
			toColor(PALETTE.rouge), -- 2183
			0, -- 2183
			0.5, -- 2183
			"Left", -- 2183
			1, -- 2183
			0.92, -- 2183
			0 -- 2183
		) -- 2183
		uiInkDraw:drawSegment( -- 2184
			Vec2(inX + 94, blankY - 7), -- 2184
			Vec2(inX + inW - 116, blankY - 7), -- 2184
			0.95, -- 2184
			toColor(PALETTE.xuanInkSub, 155 * pulse) -- 2184
		) -- 2184
		texts:put( -- 2185
			"xs", -- 2185
			"（空行留待）", -- 2185
			inX + inW - 104, -- 2185
			blankY, -- 2185
			toColor(PALETTE.xuanInkSub), -- 2185
			0, -- 2185
			0.5, -- 2185
			"Left", -- 2185
			1, -- 2185
			0.82 * pulse, -- 2185
			0 -- 2185
		) -- 2185
	end -- 2185
	if p.phase == "tower-end" then -- 2189
		local signY = inY + 46 -- 2190
		texts:put( -- 2191
			"banner", -- 2191
			"向西守望", -- 2191
			midX - 18, -- 2191
			signY, -- 2191
			toColor(PALETTE.xuanInk), -- 2191
			0.5, -- 2191
			0.5, -- 2191
			"Center", -- 2191
			6.5, -- 2191
			0.92, -- 2191
			0 -- 2191
		) -- 2191
		drawLoneSeal( -- 2192
			uiInkDraw, -- 2192
			art, -- 2192
			texts, -- 2192
			"reg_lone_seal", -- 2192
			midX + 86, -- 2192
			signY, -- 2192
			22, -- 2192
			42, -- 2192
			"守", -- 2192
			"望", -- 2192
			PALETTE.sealRed, -- 2192
			PALETTE.sealText, -- 2192
			0.92, -- 2192
			4 -- 2192
		) -- 2192
		drawSilkVeil( -- 2194
			uiDraw, -- 2194
			art, -- 2194
			"reg_hint_veil", -- 2194
			midX, -- 2194
			cy - 28, -- 2194
			390, -- 2194
			32, -- 2194
			PALETTE.inkWash, -- 2194
			0.72, -- 2194
			0 -- 2194
		) -- 2194
		local rawEndHint = assistHintsEnabled and (inputMode == "kbm" and "按 E / 左键继续     ·     Esc 暂歇" or "按 E 再次启程     ·     Esc 暂歇") or "Esc 暂歇" -- 2195
		local endHint = getActiveTarget():adaptHintSentence(rawEndHint, inputMode, gamepadLayout) -- 2198
		texts:put( -- 2199
			"xs", -- 2199
			endHint, -- 2199
			midX, -- 2199
			cy - 28, -- 2199
			toColor(PALETTE.textMid), -- 2199
			0.5, -- 2199
			0.5, -- 2199
			"Center", -- 2199
			1.6, -- 2199
			0.92, -- 2199
			0.08 -- 2199
		) -- 2199
	end -- 2199
end -- 2106
function NarrativeRenderer.prototype.drawAreaBanner(self, uiDraw, uiInkDraw, art, texts, roomKey, w, h, safe) -- 2203
	if safe == nil then -- 2211
		safe = ZERO_SAFE_INSETS -- 2211
	end -- 2211
	local theme = themeOf(roomKey) -- 2213
	local t = self.bannerT / math.max(0.1, self.bannerMax) -- 2214
	local alpha = 1 -- 2215
	if t > 0.82 then -- 2216
		alpha = (1 - t) / 0.18 -- 2217
	elseif t < 0.3 then -- 2218
		alpha = t / 0.3 -- 2219
	end -- 2219
	alpha = math.max( -- 2221
		0, -- 2221
		math.min(1, alpha) -- 2221
	) -- 2221
	if alpha <= 0.02 then -- 2222
		return -- 2223
	end -- 2223
	local titleStr = self.customWatermarkTitle ~= "" and self.customWatermarkTitle or theme.titleZh -- 2226
	local subStr = self.customWatermarkSub ~= "" and self.customWatermarkSub or (theme.actCode .. " · ") .. theme.volumeTagZh -- 2227
	local rx = w - 26 - safe.right -- 2228
	local ty = h - 114 - safe.top -- 2229
	local tw = math.max( -- 2230
		visualTextWidth(titleStr, 20), -- 2230
		visualTextWidth(subStr, 14) -- 2230
	) + 34 -- 2230
	local cx = rx - tw * 0.5 + 8 -- 2231
	drawSilkVeil( -- 2233
		uiDraw, -- 2233
		art, -- 2233
		"banner_veil", -- 2233
		cx, -- 2233
		ty - 8, -- 2233
		tw + 16, -- 2233
		48, -- 2233
		PALETTE.inkWash, -- 2233
		0.62 * alpha, -- 2233
		-1 -- 2233
	) -- 2233
	drawHairline( -- 2234
		uiInkDraw, -- 2234
		art, -- 2234
		"banner_line", -- 2234
		cx, -- 2234
		ty - 10, -- 2234
		tw - 12, -- 2234
		PALETTE.silkDim, -- 2234
		0.52 * alpha, -- 2234
		false, -- 2234
		2 -- 2234
	) -- 2234
	local dotCol = (roomKey == "gate" or (string.find(titleStr, "北城门", nil, true) or 0) - 1 >= 0) and PALETTE.rouge or PALETTE.silkLine -- 2235
	drawBlossomDot( -- 2236
		uiInkDraw, -- 2236
		art, -- 2236
		"banner_mid_dot", -- 2236
		rx - tw + 22, -- 2236
		ty + 2, -- 2236
		7, -- 2236
		dotCol, -- 2236
		0.84 * alpha, -- 2236
		4 -- 2236
	) -- 2236
	texts:put( -- 2237
		"sm", -- 2237
		titleStr, -- 2237
		rx, -- 2237
		ty + 2, -- 2237
		toColor(PALETTE.textBright), -- 2237
		1, -- 2237
		0.5, -- 2237
		"Right", -- 2237
		1.4, -- 2237
		0.92 * alpha, -- 2237
		0.08 -- 2237
	) -- 2237
	texts:put( -- 2238
		"xs", -- 2238
		subStr, -- 2238
		rx, -- 2238
		ty - 20, -- 2238
		toColor(PALETTE.textMid), -- 2238
		1, -- 2238
		0.5, -- 2238
		"Right", -- 2238
		1.2, -- 2238
		0.78 * alpha, -- 2238
		0.06 -- 2238
	) -- 2238
end -- 2203
return ____exports -- 2203
