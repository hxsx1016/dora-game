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
local function speakerPortraitPath(sp) -- 75
	if sp == "zhoushu" then -- 75
		return { -- 77
			path = "assets/art/actors-hd.clip|soldier_idle", -- 77
			wScale = 0.44, -- 77
			hScale = 0.92, -- 77
			yOff = -2, -- 77
			smooth = false -- 77
		} -- 77
	end -- 77
	if sp == "xiaoman" then -- 77
		return { -- 80
			path = "assets/art/actors-hd.clip|child_idle", -- 80
			wScale = 0.42, -- 80
			hScale = 0.88, -- 80
			yOff = -2, -- 80
			smooth = false -- 80
		} -- 80
	end -- 80
	if sp == "guard" then -- 80
		return { -- 83
			path = "assets/art/sprites_fe.clip|tower_guard_lantern", -- 83
			wScale = 0.62, -- 83
			hScale = 0.88, -- 83
			yOff = -1, -- 83
			smooth = false -- 83
		} -- 83
	end -- 83
	if sp == "raider" then -- 83
		return { -- 86
			path = "assets/art/sprites.clip|enemy_idle", -- 86
			wScale = 0.56, -- 86
			hScale = 0.86, -- 86
			yOff = -1, -- 86
			smooth = false -- 86
		} -- 86
	end -- 86
	if sp == "scavenger" then -- 86
		return { -- 89
			path = "assets/art/sprites.clip|scavenger_idle", -- 89
			wScale = 0.36, -- 89
			hScale = 0.86, -- 89
			yOff = -1, -- 89
			smooth = false -- 89
		} -- 89
	end -- 89
	if sp == "father" then -- 89
		return { -- 92
			path = "assets/art/cutscene_story_parts.clip|prologue_father_hand", -- 92
			wScale = 0.86, -- 92
			hScale = 0.72, -- 92
			yOff = 0, -- 92
			smooth = true -- 92
		} -- 92
	end -- 92
	if sp == "mother" then -- 92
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
	if a <= 0.02 then -- 115
		return -- 117
	end -- 117
	local accent = ____exports.speakerAccentOf(speaker, urgent) -- 119
	local half = size * 0.5 -- 120
	if uiGlow ~= nil then -- 120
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
	if spriteSpec ~= nil then -- 147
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
	if a <= 0.02 or opts.text == "" then -- 209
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
	if divX1 > divX0 + 24 then -- 263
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
	if hasSub then -- 269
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
	if titleZh == "" or titleZh == self.customWatermarkTitle then -- 349
		return -- 351
	end -- 351
	self.customWatermarkTitle = titleZh -- 353
	self.customWatermarkSub = subZh -- 354
	self.bannerT = 2.4 -- 355
	self.bannerMax = 2.4 -- 356
end -- 349
function NarrativeRenderer.prototype.isCombatHot(self, p) -- 359
	if self.recentShotT > 0 then -- 359
		return true -- 361
	end -- 361
	local i = 0 -- 363
	do -- 363
		i = 0 -- 364
		while i < #p.enemies do -- 364
			local e = p.enemies[i + 1] -- 365
			if e.alive and (e.warnT > 0 or e.swingT ~= nil and e.swingT > 0) then -- 365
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
	if canCarry and self.activeLine ~= nil then -- 385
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
	if line ~= nil then -- 427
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
	if self.triggeredBeats[beatKey] then -- 457
		return false -- 459
	end -- 459
	self.triggeredBeats[beatKey] = true -- 461
	if replaceCurrent or self.isCarryOverLine then -- 461
		self:setActiveLine(nil) -- 463
		self.queuedLines = {} -- 464
	end -- 464
	local i = 0 -- 466
	do -- 466
		i = 0 -- 467
		while i < #lineIds do -- 467
			local d = dialogueById(lineIds[i + 1]) -- 468
			if d ~= nil then -- 468
				if self.activeLine == nil then -- 468
					self:setActiveLine(d) -- 471
				else -- 471
					local ____self_queuedLines_0 = self.queuedLines -- 471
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
	if txt ~= nil and txt ~= "" then -- 481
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
	if events ~= nil then -- 491
		if events.knockPulse then -- 491
			self:showMuteCaption("knockTwo", 1.8) -- 496
		end -- 496
		if events.cartJustDocked then -- 496
			self:showMuteCaption("cartDock", 2) -- 499
		end -- 499
		if events.bottleLanded then -- 499
			local isBasin = (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 -- 502
			self:showMuteCaption(isBasin and "basinRing" or "brickClink", 2) -- 503
		end -- 503
		local ei = 0 -- 505
		do -- 505
			ei = 0 -- 506
			while ei < #events.rawEvents do -- 506
				local ev = events.rawEvents[ei + 1] -- 507
				if ev.name == "storyBeat" and ev.data.beat == "tower_door" then -- 507
					self:showMuteCaption("knockReply", 2) -- 509
				end -- 509
				ei = ei + 1 -- 506
			end -- 506
		end -- 506
	end -- 506
	if p.flash ~= "" and p.flash ~= self.lastFlashSeen then -- 506
		self.lastFlashSeen = p.flash -- 514
		if (string.find(p.flash, "枯枝", nil, true) or 0) - 1 >= 0 then -- 514
			self:showMuteCaption("twigSnap", 1.8) -- 516
		elseif (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 then -- 516
			self:showMuteCaption("basinRing", 1.8) -- 518
		elseif (string.find(p.flash, "砖", nil, true) or 0) - 1 >= 0 and key == "village" then -- 518
			self:showMuteCaption("brickClink", 1.8) -- 520
		end -- 520
	end -- 520
	local calmingNow = p.escort.state == "calming" -- 525
	if calmingNow and not self.lastEscortCalming then -- 525
		self:showMuteCaption("knockTwo", 2) -- 527
		self.triggeredBeats.calming_d04 = false -- 528
		self:triggerOnce("calming_d04", {"D04"}, true) -- 529
	end -- 529
	self.lastEscortCalming = calmingNow -- 531
	if key == "city_night" then -- 531
		if (string.find(p.phase, "prologue-", nil, true) or 0) - 1 == 0 then -- 531
			if p.phase == "prologue-wake" then -- 531
				if p.introTick < 120 then -- 531
					self:triggerOnce("p0_wake_father", {"D30"}, true) -- 537
				else -- 537
					self:triggerOnce("p0_wake_mother", {"D31"}, true) -- 538
				end -- 538
			elseif p.phase == "prologue-shadow" then -- 538
				if p.introTick < 90 then -- 538
					self:triggerOnce("p0_shadow_call", {"D32"}, true) -- 540
				else -- 540
					self:triggerOnce("p0_shadow_raider", {"D33"}, true) -- 541
				end -- 541
			elseif p.phase == "prologue-escape" then -- 541
				self:triggerOnce("p0_shadow_raider", {"D33"}) -- 543
				self:triggerOnce("p0_escape_cry", {"D34"}) -- 544
			elseif p.phase == "prologue-hide" then -- 544
				self.queuedLines = {} -- 546
				if self.activeLine ~= nil and self.activeLine.id ~= "D34" then -- 546
					self:setActiveLine(nil) -- 548
				elseif self.activeLine ~= nil and self.activeLineT > 0.65 then -- 548
					self.activeLineT = 0.65 -- 550
				end -- 550
			elseif p.phase == "prologue-wait" then -- 550
				self:triggerOnce("p1_call", {"D35", "D36"}, true) -- 553
			elseif p.phase == "prologue-give" then -- 553
				self:triggerOnce("p2_give", {"D01"}, true) -- 555
			elseif p.phase == "prologue-follow" then -- 555
				if interactPressed and px <= ox + 175 and math.abs(p.player.y) < 20 then -- 555
					self:triggerOnce("opt_pinwheel", {"OPT_PINWHEEL"}, true) -- 558
				end -- 558
			end -- 558
			return -- 561
		end -- 561
		if p.phase == "city-explore" then -- 561
			if px >= 660 and px < 940 then -- 561
				self:showZoneWatermark("周家后院 · 院门", "第壹幕 · 出院入市") -- 565
				self:triggerOnce("cn_out_yard", {"CITY_OUT_01"}) -- 566
				if interactPressed and px >= 700 and px <= 800 and math.abs(p.player.y) < 20 then -- 566
					self:triggerOnce("p3_well", {"D21", "D22"}, true) -- 568
				end -- 568
			elseif px >= 940 and px < 2740 then -- 568
				self:showZoneWatermark("城西集市 · 布行", "第壹幕 · 避战穿城") -- 571
				if px >= 1180 and px < 1460 then -- 571
					self:triggerOnce("cn_s1_standoff", {"D23", "D24"}) -- 573
				end -- 573
				local boardOpen = false -- 575
				local bi = 0 -- 576
				do -- 576
					bi = 0 -- 577
					while bi < #p.boxes do -- 577
						if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then -- 577
							boardOpen = true -- 579
							break -- 580
						end -- 580
						bi = bi + 1 -- 577
					end -- 577
				end -- 577
				if not boardOpen and px >= 1780 and px <= 1980 then -- 577
					self:triggerOnce("cn_s2_hint", {"D05"}) -- 584
				end -- 584
				if boardOpen and not self.lastS2BoardOpen then -- 584
					self:showMuteCaption("boardDrop", 2) -- 587
					self:triggerOnce("cn_s2_drop", {"D42"}, true) -- 588
				end -- 588
				self.lastS2BoardOpen = boardOpen -- 590
				if px >= 2340 then -- 590
					self:triggerOnce("cn_s1_after", {"D40", "D41"}) -- 592
				end -- 592
				if boardOpen and interactPressed and px >= 1910 and px <= 2040 and math.abs(p.player.y) < 20 then -- 592
					self:triggerOnce("opt_shadowdisc", {"OPT_SHADOWDISC"}, true) -- 595
				end -- 595
				if interactPressed and px >= 2360 and px <= 2520 and math.abs(p.player.y) < 20 then -- 595
					self:triggerOnce("opt_needlebox", {"OPT_NEEDLEBOX"}, true) -- 598
				end -- 598
			elseif px >= 2740 and px < 3880 then -- 598
				self:showZoneWatermark("石牌楼 · 候检院", "第壹幕 · 潜入粮棚") -- 601
				if px >= 2960 and px < 3420 then -- 601
					self:triggerOnce("cn_c1_enter", {"C1A", "C1B"}) -- 603
				end -- 603
				local latchRaised = p.run.c1Latch == true -- 605
				if latchRaised and not self.lastC1LatchRaised then -- 605
					self:showMuteCaption("latchOpen", 2) -- 607
					self:triggerOnce("cn_c1_latch", {"C1C"}, true) -- 608
				end -- 608
				self.lastC1LatchRaised = latchRaised -- 610
			elseif px >= 3880 and px < 5340 then -- 610
				self:showZoneWatermark("军粮棚 · 暗道", "第壹幕 · 推车抬闩") -- 612
				if not p.cartDocked and px >= 4400 then -- 612
					self:triggerOnce("cn_c2_groove", {"D07", "D43"}) -- 614
				end -- 614
				if p.cartDocked and not self.lastCartDocked then -- 614
					self:showMuteCaption("latchOpen", 2) -- 617
					self:triggerOnce("cn_c2_docked", {"D08"}, true) -- 618
				end -- 618
				self.lastCartDocked = p.cartDocked -- 620
			else -- 620
				self:showZoneWatermark("北城门 · 死守突围", "第壹幕终 · 双线分岔") -- 622
			end -- 622
			return -- 624
		end -- 624
		if (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 624
			self:showZoneWatermark("北城门 · 死守突围", "第壹幕终 · 双线分岔") -- 627
			if p.phase == "gate-idle" then -- 627
				self.gateHoldCleared = false -- 629
				self:triggerOnce("g1_winch", {"D59", "D60"}) -- 630
			elseif p.phase == "gate-hold" then -- 630
				if not self.gateHoldCleared then -- 630
					self.gateHoldCleared = true -- 633
					self:setActiveLine(nil) -- 634
					self.queuedLines = {} -- 635
				end -- 635
				if p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp then -- 635
					self:triggerOnce("g2_wound", {"GATE_WOUND", "GATE_WOUND_XM", "GATE_WOUND_ZS"}, true) -- 638
				end -- 638
			elseif p.phase == "gate-send" then -- 638
				local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 641
				self:triggerOnce("g3_farewell", gateWounded and ({"D10", "GATE_SEND_CHILD_XM", "GATE_SEND_CHILD_ZS"}) or ({"D10", "D45"}), true) -- 642
			elseif p.phase == "gate-farewell" or p.phase == "gate-count" then -- 642
				if self.activeLine ~= nil then -- 642
					self:setActiveLine(nil) -- 649
					self.queuedLines = {} -- 650
				end -- 650
			elseif p.phase == "gate-wait" then -- 650
				self:triggerOnce("g4_reunion_call", {"D48", "D49"}, true) -- 653
			elseif p.phase == "gate-hand" then -- 653
				if self.activeLine ~= nil then -- 653
					self:setActiveLine(nil) -- 656
					self.queuedLines = {} -- 657
				end -- 657
			end -- 657
			return -- 660
		end -- 660
	end -- 660
	if key == "north_road" then -- 660
		if px < 1900 then -- 660
			self:showZoneWatermark("城外残坊 · 北山道", "第贰幕 · 背负突围") -- 666
			self:triggerOnce("nr_start", {"G06A", "G06B"}) -- 667
			if p.carryOn and not self.lastGatepathCarry then -- 667
				self:triggerOnce("nr_carry", {"G06C", "D51"}, true) -- 669
			end -- 669
			self.lastGatepathCarry = p.carryOn -- 671
		elseif px < 3500 then -- 671
			self:showZoneWatermark("山腰避风棚 · 改制工台", "第贰幕 · 歇脚备械") -- 673
			if px >= 2460 and px <= 2780 then -- 673
				self:triggerOnce("nr_bench_hint", {"E3A", "E3B"}) -- 675
			end -- 675
			if events ~= nil and events.benchCrafted then -- 675
				local lineId = p.run.story.craftedWeapon == "lantern_gun" and "E3C_LANTERN" or "E3C" -- 678
				self:triggerOnce("nr_bench_crafted", {lineId}, true) -- 679
			end -- 679
		else -- 679
			self:showZoneWatermark("危崖破晓 · 赴北塔", "第贰幕终 · 最后冲刺") -- 682
			if px >= 3800 and px <= 4300 then -- 682
				self:triggerOnce("nr_cliff", {"E4A", "E4B"}) -- 684
			elseif px >= 4800 then -- 684
				self:triggerOnce("nr_dawn", {"E5A", "E5B"}) -- 686
			end -- 686
		end -- 686
		return -- 689
	end -- 689
	if key == "prologue" then -- 689
		if p.phase == "prologue-wake" then -- 689
			if p.introTick < 120 then -- 689
				self:triggerOnce("p0_wake_father", {"D30"}, true) -- 695
			else -- 695
				self:triggerOnce("p0_wake_mother", {"D31"}, true) -- 697
			end -- 697
		elseif p.phase == "prologue-shadow" then -- 697
			if p.introTick < 90 then -- 697
				self:triggerOnce("p0_shadow_call", {"D32"}, true) -- 701
			else -- 701
				self:triggerOnce("p0_shadow_raider", {"D33"}, true) -- 703
			end -- 703
		elseif p.phase == "prologue-escape" then -- 703
			self:triggerOnce("p0_shadow_raider", {"D33"}) -- 706
			self:triggerOnce("p0_escape_cry", {"D34"}) -- 707
		elseif p.phase == "prologue-hide" then -- 707
			self.queuedLines = {} -- 710
			if self.activeLine ~= nil and self.activeLine.id ~= "D34" then -- 710
				self:setActiveLine(nil) -- 712
			elseif self.activeLine ~= nil and self.activeLineT > 0.65 then -- 712
				self.activeLineT = 0.65 -- 714
			end -- 714
		elseif p.phase == "prologue-wait" then -- 714
			self:triggerOnce("p1_call", {"D35", "D36"}, true) -- 717
		elseif p.phase == "prologue-give" then -- 717
			self:triggerOnce("p2_give", {"D01", "D02", "D03"}, true) -- 720
		elseif p.phase == "prologue-follow" then -- 720
			if interactPressed and px >= ox + 420 and px <= ox + 560 and math.abs(p.player.y) < 20 then -- 720
				self:triggerOnce("p3_well", {"D21", "D22"}, true) -- 724
			end -- 724
			if interactPressed and px <= ox + 175 and math.abs(p.player.y) < 20 then -- 724
				if self:triggerOnce("opt_pinwheel", {"OPT_PINWHEEL"}, true) then -- 724
					if audio ~= nil then -- 724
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
	if key == "s1-crossroad" then -- 733
		if px < ox + 260 then -- 733
			self:triggerOnce("s1_standoff", {"D23", "D24"}) -- 738
		elseif px >= ox + 380 and self.activeLine ~= nil and self.activeLine.id == "D23" then -- 738
			self:setActiveLine(nil) -- 741
			self.queuedLines = {} -- 742
		end -- 742
		if px >= ox + 920 then -- 742
			self:triggerOnce("s1_after_fight", {"D40", "D41"}) -- 745
		end -- 745
		return -- 747
	end -- 747
	if key == "s2-drygoods" then -- 747
		local boardOpen = false -- 751
		local bi = 0 -- 752
		do -- 752
			bi = 0 -- 753
			while bi < #p.boxes do -- 753
				if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then -- 753
					boardOpen = true -- 755
					break -- 756
				end -- 756
				bi = bi + 1 -- 753
			end -- 753
		end -- 753
		if not boardOpen and px >= ox + 290 and px <= ox + 520 then -- 753
			self:triggerOnce("s2_hint_board", {"D05"}) -- 760
		end -- 760
		if boardOpen and not self.lastS2BoardOpen then -- 760
			self:showMuteCaption("boardDrop", 2) -- 763
			self:triggerOnce("s2_board_drop", {"D42"}, true) -- 764
		end -- 764
		if boardOpen and interactPressed and px >= ox + 470 and px <= ox + 640 and math.abs(p.player.y) < 20 then -- 764
			if self:triggerOnce("opt_shadowdisc", {"OPT_SHADOWDISC"}, true) then -- 764
				if audio ~= nil then -- 764
					audio:playDiscoveryCue( -- 769
						"opt_shadowdisc", -- 769
						"assets/audio/discover/opt_shadowdisc.ogg", -- 769
						0.82, -- 769
						audio:panForWorldX(px) -- 769
					) -- 769
				end -- 769
			end -- 769
		end -- 769
		if interactPressed and px >= ox + 1280 and px <= ox + 1440 and math.abs(p.player.y) < 20 then -- 769
			if self:triggerOnce("opt_needlebox", {"OPT_NEEDLEBOX"}, true) then -- 769
				if audio ~= nil then -- 769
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
	if key == "s3-archway" then -- 779
		if px >= ox + 660 and p.partner.alive and math.abs(p.partner.x - px) <= 150 then -- 779
			self:triggerOnce("s3_rejoin", {"D06"}) -- 784
		end -- 784
		return -- 786
	end -- 786
	if key == "c1-yard" then -- 786
		if px >= ox + 220 and px <= ox + 640 then -- 786
			self:triggerOnce("c1_enter", {"C1A", "C1B"}) -- 791
		end -- 791
		local latchRaised = p.run.c1Latch == true -- 793
		if latchRaised and not self.lastC1LatchRaised then -- 793
			self:showMuteCaption("latchOpen", 2) -- 795
			self:triggerOnce("c1_latch", {"C1C"}, true) -- 796
		end -- 796
		self.lastC1LatchRaised = latchRaised -- 798
		return -- 799
	end -- 799
	if key == "c2-granary" then -- 799
		if not p.cartDocked and px >= ox + 260 then -- 799
			self:triggerOnce("c2_groove", {"D07", "D43"}) -- 804
		end -- 804
		if p.cartDocked and not self.lastCartDocked then -- 804
			self:showMuteCaption("latchOpen", 2) -- 807
			self:triggerOnce("c2_docked", {"D08"}, true) -- 808
		end -- 808
		self.lastCartDocked = p.cartDocked -- 810
		return -- 811
	end -- 811
	if key == "gate" then -- 811
		if p.phase == "gate-idle" then -- 811
			self.gateHoldCleared = false -- 816
			self:triggerOnce("g1_winch", {"D59", "D60"}) -- 818
		elseif p.phase == "gate-hold" then -- 818
			if not self.gateHoldCleared then -- 818
				self.gateHoldCleared = true -- 822
				self:setActiveLine(nil) -- 823
				self.queuedLines = {} -- 824
			end -- 824
			if p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp then -- 824
				self:triggerOnce("g2_wound", {"GATE_WOUND", "GATE_WOUND_XM", "GATE_WOUND_ZS"}, true) -- 827
			end -- 827
		elseif p.phase == "gate-send" then -- 827
			local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 831
			self:triggerOnce("g3_farewell", gateWounded and ({"D10", "GATE_SEND_CHILD_XM", "GATE_SEND_CHILD_ZS"}) or ({"D10", "D45"}), true) -- 832
		elseif p.phase == "gate-farewell" or p.phase == "gate-count" then -- 832
			if self.activeLine ~= nil then -- 832
				self:setActiveLine(nil) -- 840
				self.queuedLines = {} -- 841
			end -- 841
		elseif p.phase == "gate-wait" then -- 841
			self:triggerOnce("g4_reunion_call", {"D48", "D49"}, true) -- 844
		elseif p.phase == "gate-hand" then -- 844
			if self.activeLine ~= nil then -- 844
				self:setActiveLine(nil) -- 847
				self.queuedLines = {} -- 848
			end -- 848
		end -- 848
		return -- 851
	end -- 851
	if key == "gatepath" then -- 851
		self:triggerOnce("g06_north", {"G06A", "G06B"}) -- 855
		local carryingNow = p.phase == "gatepath-carry" or p.carryOn -- 856
		if carryingNow and not self.lastGatepathCarry then -- 856
			self:triggerOnce("g06_carry", {"G06C", "D51", "D52"}, true) -- 858
		end -- 858
		self.lastGatepathCarry = carryingNow -- 860
		return -- 861
	end -- 861
	if key == "escort1" then -- 861
		if px >= ox + 170 and px <= ox + 460 then -- 861
			self:triggerOnce("e1_start", {"E1A", "E1B"}) -- 867
		end -- 867
		return -- 869
	end -- 869
	if key == "escort2" then -- 869
		if px >= ox + 220 and px <= ox + 520 then -- 869
			self:triggerOnce("e2_granary", {"E2A", "E2B"}) -- 874
		end -- 874
		return -- 876
	end -- 876
	if key == "escort3" then -- 876
		if px >= ox + 440 and px <= ox + 710 then -- 876
			self:triggerOnce("e3_bench_rest", {"E3A", "E3B"}) -- 881
		end -- 881
		if events ~= nil and events.benchCrafted then -- 881
			local lineId = p.run.story.craftedWeapon == "lantern_gun" and "E3C_LANTERN" or "E3C" -- 884
			self:triggerOnce("e3_bench_crafted", {lineId}, true) -- 885
		end -- 885
		return -- 887
	end -- 887
	if key == "escort4" then -- 887
		if px >= ox + 190 and px <= ox + 460 then -- 887
			self:triggerOnce("e4_cliff", {"E4A", "E4B"}) -- 892
		end -- 892
		return -- 894
	end -- 894
	if key == "escort5" then -- 894
		if px >= ox + 180 and px <= ox + 420 then -- 894
			self:triggerOnce("e5_dawn", {"E5A", "E5B"}) -- 899
		end -- 899
		return -- 901
	end -- 901
	if key == "outside" then -- 901
		if not p.cartDocked and px >= ox + 170 and px <= ox + 280 then -- 901
			self:triggerOnce("o1_gate_silent", {"O1_GATE_SILENT"}) -- 907
		end -- 907
		local redClothBeat = events ~= nil and __TS__ArraySome( -- 909
			events.storyBeats, -- 909
			function(____, b) return b.beat == "red_cart_memory" end -- 909
		) -- 909
		if redClothBeat then -- 909
			self:triggerOnce("o2_red_cloth", {"O2_RED_CLOTH"}, true) -- 911
		end -- 911
		if px >= ox + 760 and px <= ox + 1020 then -- 911
			self:triggerOnce("o3_salt_wind", {"O3_WIND"}) -- 914
		end -- 914
		if interactPressed and px >= ox + 830 and px <= ox + 950 and math.abs(p.player.y) < 20 then -- 914
			if self:triggerOnce("opt_shell", {"OPT_SHELL"}, true) then -- 914
				if audio ~= nil then -- 914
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
	if key == "village" then -- 921
		if not p.passed and px >= ox + 170 and px <= ox + 420 then -- 921
			self:triggerOnce("v1_scav_motives", {"V1_SCAV"}) -- 927
		end -- 927
		if not p.passed and p.player.crouch and px >= ox + 296 and px <= ox + 420 then -- 927
			if not self.triggeredBeats.v2_undertable_fear then -- 927
				self:showMuteCaption("knockTwo", 1.8) -- 932
			end -- 932
			self:triggerOnce("v2_undertable_fear", {"V2_UNDERTABLE"}) -- 934
		end -- 934
		if p.passed and px >= ox + 550 and px <= ox + 690 then -- 934
			self:triggerOnce("v3_grate_ask", {"D27", "D28", "D29", "V3_DENIAL"}, true) -- 938
		end -- 938
		return -- 940
	end -- 940
	if key == "forest" then -- 940
		if px >= ox + 680 and px <= ox + 1080 then -- 940
			self:triggerOnce("f2_forest_lonely", {"F2_LONELY"}) -- 946
		end -- 946
		local waterBeat = events ~= nil and __TS__ArraySome( -- 949
			events.storyBeats, -- 949
			function(____, b) return b.beat == "water_lantern" end -- 949
		) -- 949
		if waterBeat or px >= ox + 1190 then -- 949
			self:triggerOnce("f4_creek_lamp", {"F4_CREEK"}) -- 951
		end -- 951
		if interactPressed and px >= ox + 300 and px <= ox + 400 and p.player.crouch then -- 951
			if self:triggerOnce("opt_hollow", {"OPT_HOLLOW"}, true) then -- 951
				if audio ~= nil then -- 951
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
	if key == "tower" then -- 958
		if p.phase == "tower-wait" and interactPressed and px >= ox + 300 and px <= ox + 385 then -- 958
			if self:triggerOnce("opt_lantern", {"OPT_LANTERN"}, true) then -- 958
				if audio ~= nil then -- 958
					audio:playDiscoveryCue( -- 965
						"opt_lantern", -- 965
						"assets/audio/discover/opt_lantern_steady.ogg", -- 965
						0.84, -- 965
						audio:panForWorldX(px) -- 965
					) -- 965
				end -- 965
			end -- 965
		elseif p.phase == "tower-enter" then -- 965
			self:triggerOnce("t2_knock", {"D14", "D15"}, true) -- 969
		elseif p.phase == "tower-desk" then -- 969
			if p.storyRoute == "soldier" then -- 969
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
		elseif p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 then -- 975
			self:triggerOnce("t3_reunion_end", {"D55", "D56", "D65"}, true) -- 979
		end -- 979
	end -- 979
end -- 488
function NarrativeRenderer.prototype.speakerWorldX(self, p, line) -- 984
	local sp = speakerIdOf(line) -- 985
	if sp == "zhoushu" then -- 985
		if not p.childMode then -- 985
			return p.player.x -- 987
		end -- 987
		return p.partner.alive and p.partner.x or nil -- 988
	end -- 988
	if sp == "xiaoman" then -- 988
		if p.childMode then -- 988
			return p.player.x -- 991
		end -- 991
		if p.carryOn then -- 991
			return p.player.x -- 992
		end -- 992
		return p.partner.alive and p.partner.x or p.player.x -- 993
	end -- 993
	if sp == "raider" then -- 993
		local bestX -- 996
		local bestDist = 1000000000 -- 997
		local i = 0 -- 998
		do -- 998
			i = 0 -- 999
			while i < #p.enemies do -- 999
				local e = p.enemies[i + 1] -- 1000
				if e.alive then -- 1000
					local d = math.abs(e.x - p.player.x) -- 1002
					if d < bestDist then -- 1002
						bestDist = d -- 1004
						bestX = e.x -- 1005
					end -- 1005
				end -- 1005
				i = i + 1 -- 999
			end -- 999
		end -- 999
		return bestX -- 1009
	end -- 1009
	if sp == "scavenger" then -- 1009
		return p.scavX > 0 and p.scavX or p.ox + 520 -- 1012
	end -- 1012
	if sp == "guard" then -- 1012
		return p.ox + 600 -- 1015
	end -- 1015
	return nil -- 1017
end -- 984
function NarrativeRenderer.prototype.update(self, dt, p, events, interactPressed, audio) -- 1020
	if interactPressed == nil then -- 1020
		interactPressed = false -- 1020
	end -- 1020
	self.time = self.time + dt -- 1021
	if self.lastRoomKey ~= p.room.key then -- 1021
		self:onEnterRoom(p.room.key) -- 1023
	end -- 1023
	if self.muteCaptionT > 0 then -- 1023
		self.muteCaptionT = math.max(0, self.muteCaptionT - dt) -- 1026
	end -- 1026
	if events ~= nil and (events.shotFired or events.playerHit) then -- 1026
		self.recentShotT = 1.6 -- 1029
	elseif self.recentShotT > 0 then -- 1029
		self.recentShotT = math.max(0, self.recentShotT - dt) -- 1031
	end -- 1031
	if p:isStoryDialogActive() then -- 1031
		local curId = p:getCurrentStoryDialogId() -- 1036
		local d = dialogueById(curId) -- 1037
		self.storyDialogLine = d -- 1038
		local cueTag = (((p.storyDialogKey .. "#") .. tostring(p.storyDialogIdx)) .. ":") .. curId -- 1039
		if audio ~= nil and cueTag ~= self.lastStoryDialogCueKey then -- 1039
			self.lastStoryDialogCueKey = cueTag -- 1041
			if d ~= nil and d.voiced ~= true then -- 1041
				audio:playDialogueCue( -- 1043
					speakerIdOf(d), -- 1043
					self:speakerWorldX(p, d), -- 1043
					d.urgent == true -- 1043
				) -- 1043
			end -- 1043
		end -- 1043
		local target = 0.65 -- 1046
		self.letterbox = self.letterbox + (target - self.letterbox) * math.min(1, dt * 5) -- 1047
		if self.bannerT > 0 then -- 1047
			self.bannerT = math.max(0, self.bannerT - dt) -- 1049
		end -- 1049
		if self.wipeT > 0 then -- 1049
			self.wipeT = math.max(0, self.wipeT - dt * 2.4) -- 1052
		end -- 1052
		return -- 1054
	end -- 1054
	self.lastStoryDialogCueKey = "" -- 1056
	self.storyDialogLine = nil -- 1057
	local hadActiveLine = self.activeLine ~= nil -- 1059
	if self.activeLine ~= nil then -- 1059
		local holdBark = dialogueTierOf(self.activeLine) == "bark" and self.activeLine.urgent ~= true and self:isCombatHot(p) -- 1061
		if not holdBark then -- 1061
			self.activeLineElapsed = self.activeLineElapsed + dt -- 1065
			self.activeLineT = self.activeLineT - dt -- 1066
			if self.activeLineT <= 0 then -- 1066
				local next = table.remove(self.queuedLines, 1) -- 1068
				self:setActiveLine(next) -- 1069
			end -- 1069
		end -- 1069
	end -- 1069
	self:stepScriptedBeats(p, events, interactPressed, audio) -- 1073
	if p.room.key == "tower" and p.phase == "tower-desk" and not p.towerHanded then -- 1073
		local deskTalkStarted = self.triggeredBeats.t3_child_talk == true or self.triggeredBeats.t3_soldier_talk == true -- 1077
		if deskTalkStarted and hadActiveLine and self.activeLine == nil and #self.queuedLines == 0 and not self.towerDeskTalkFinished then -- 1077
			self.towerDeskTalkFinished = true -- 1079
			self.guideChangeT = 0.45 -- 1080
		end -- 1080
	else -- 1080
		self.towerDeskTalkFinished = false -- 1083
	end -- 1083
	if audio ~= nil and self.activeLine ~= nil and self.activeLineSeq ~= self.lastCuedSeq then -- 1083
		self.lastCuedSeq = self.activeLineSeq -- 1088
		if self.activeLine.voiced ~= true then -- 1088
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
	if p.room.key == "tower" and p.phase ~= "tower-wait" then -- 1106
		self.bannerT = 0 -- 1110
	end -- 1110
	if p.room.key == "prologue" or p.room.key == "city_night" then -- 1110
		if self.lastProloguePhase == "prologue-give" and p.phase == "prologue-follow" then -- 1110
			self.notePeekT = 2.8 -- 1115
		end -- 1115
		self.lastProloguePhase = p.phase -- 1117
	end -- 1117
	if self.notePeekT > 0 then -- 1117
		self.notePeekT = math.max(0, self.notePeekT - dt) -- 1120
	end -- 1120
	if self.bannerT > 0 then -- 1120
		self.bannerT = math.max(0, self.bannerT - dt) -- 1123
	end -- 1123
	if self.wipeT > 0 then -- 1123
		self.wipeT = math.max(0, self.wipeT - dt * 2.4) -- 1126
	end -- 1126
	if self.guideChangeT > 0 then -- 1126
		self.guideChangeT = math.max(0, self.guideChangeT - dt) -- 1129
	end -- 1129
	if self.roleSwitchT > 0 then -- 1129
		self.roleSwitchT = math.max(0, self.roleSwitchT - dt) -- 1132
	end -- 1132
end -- 1020
function NarrativeRenderer.prototype.drawPortraitBandGuidance(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, hasRouteTrackTop, precomputedGuide) -- 1140
	if hasRouteTrackTop == nil then -- 1140
		hasRouteTrackTop = false -- 1153
	end -- 1153
	if p.paused or p.craftBench.active or p.reloadOpen and p.room.key ~= "tutorial" then -- 1153
		return -- 1157
	end -- 1157
	local bandCy = math.max(112, h * 0.44) -- 1160
	self:drawGuidanceStrip( -- 1161
		uiDraw, -- 1162
		uiInkDraw, -- 1163
		uiGlow, -- 1164
		art, -- 1165
		texts, -- 1166
		p, -- 1167
		w, -- 1168
		h, -- 1169
		assistHintsEnabled, -- 1170
		inputMode, -- 1171
		gamepadLayout, -- 1172
		safe, -- 1173
		hasRouteTrackTop, -- 1174
		precomputedGuide, -- 1175
		true, -- 1176
		bandCy, -- 1177
		w - 64 - safe.left - safe.right -- 1178
	) -- 1178
end -- 1140
function NarrativeRenderer.prototype.drawPortraitBandDialogue(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe) -- 1186
	if p.paused then -- 1186
		return -- 1200
	end -- 1200
	if p:isStoryDialogActive() then -- 1200
		self:drawInteractiveStoryDialog( -- 1203
			uiDraw, -- 1203
			uiInkDraw, -- 1203
			uiGlow, -- 1203
			art, -- 1203
			texts, -- 1203
			p, -- 1203
			w, -- 1203
			h, -- 1203
			inputMode, -- 1203
			gamepadLayout, -- 1203
			safe, -- 1203
			math.max(50, h * 0.18) -- 1203
		) -- 1203
		return -- 1204
	end -- 1204
	if self.activeLine == nil then -- 1204
		return -- 1207
	end -- 1207
	local sp = speakerIdOf(self.activeLine) -- 1209
	local tier = dialogueTierOf(self.activeLine) -- 1210
	if tier == "bark" and self.activeLine.urgent ~= true and self:isCombatHot(p) then -- 1210
		return -- 1212
	end -- 1212
	local cx = w * 0.5 -- 1214
	local cy = math.max( -- 1215
		44, -- 1215
		math.min(70, h * 0.16) -- 1215
	) -- 1215
	____exports.drawCinematicDialoguePanel( -- 1216
		uiDraw, -- 1216
		uiInkDraw, -- 1216
		uiGlow, -- 1216
		art, -- 1216
		texts, -- 1216
		{ -- 1216
			speaker = sp, -- 1217
			who = self.activeLine.who, -- 1218
			text = self.activeLine.text, -- 1219
			alpha = 0.98, -- 1220
			elapsed = self.activeLineElapsed, -- 1221
			cx = cx, -- 1222
			cy = cy, -- 1223
			maxW = w - 56 - safe.left - safe.right, -- 1224
			slotPrefix = "band_dlg", -- 1225
			pulsePhase = self.time -- 1226
		} -- 1226
	) -- 1226
end -- 1186
function NarrativeRenderer.prototype.draw(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, cam, uiScale, worldPromptActive, in3D, hasRouteTrackTop, precomputedGuide, skipDialogForBand) -- 1230
	if assistHintsEnabled == nil then -- 1230
		assistHintsEnabled = true -- 1239
	end -- 1239
	if inputMode == nil then -- 1239
		inputMode = "kbm" -- 1240
	end -- 1240
	if gamepadLayout == nil then -- 1240
		gamepadLayout = "xbox" -- 1241
	end -- 1241
	if safe == nil then -- 1241
		safe = ZERO_SAFE_INSETS -- 1242
	end -- 1242
	if uiScale == nil then -- 1242
		uiScale = 1 -- 1244
	end -- 1244
	if worldPromptActive == nil then -- 1244
		worldPromptActive = false -- 1245
	end -- 1245
	if in3D == nil then -- 1245
		in3D = false -- 1246
	end -- 1246
	if hasRouteTrackTop == nil then -- 1246
		hasRouteTrackTop = false -- 1247
	end -- 1247
	if skipDialogForBand == nil then -- 1247
		skipDialogForBand = false -- 1250
	end -- 1250
	if self.letterbox > 0.01 then -- 1250
		local barH = math.floor(70 * self.letterbox + 0.5) -- 1254
		uiDraw:drawRect( -- 1255
			Rect(0, h - barH, w, barH), -- 1255
			Color(8, 10, 16, 242) -- 1255
		) -- 1255
		uiDraw:drawRect( -- 1256
			Rect(0, 0, w, barH), -- 1256
			Color(8, 10, 16, 242) -- 1256
		) -- 1256
		uiInkDraw:drawSegment( -- 1257
			Vec2(0, h - barH), -- 1257
			Vec2(w, h - barH), -- 1257
			0.7, -- 1257
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 1257
		) -- 1257
		uiInkDraw:drawSegment( -- 1258
			Vec2(0, barH), -- 1258
			Vec2(w, barH), -- 1258
			0.7, -- 1258
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 1258
		) -- 1258
	end -- 1258
	if not in3D and (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-count" then -- 1258
		self:drawGateCountOverlay( -- 1263
			uiDraw, -- 1263
			uiInkDraw, -- 1263
			art, -- 1263
			texts, -- 1263
			p, -- 1263
			w, -- 1263
			h -- 1263
		) -- 1263
	end -- 1263
	local showRegistry = not in3D and p.room.key == "tower" and (p.phase == "tower-end" or p.phase == "tower-given" and p.phaseTick >= 120) -- 1267
	if showRegistry then -- 1267
		self:drawTowerRegistryCard( -- 1269
			uiDraw, -- 1269
			uiInkDraw, -- 1269
			uiGlow, -- 1269
			art, -- 1269
			texts, -- 1269
			p, -- 1269
			w, -- 1269
			h, -- 1269
			assistHintsEnabled, -- 1269
			inputMode, -- 1269
			gamepadLayout -- 1269
		) -- 1269
	end -- 1269
	if not p.paused and not showRegistry then -- 1269
		if p:isStoryDialogActive() then -- 1269
			if not skipDialogForBand then -- 1269
				self:drawInteractiveStoryDialog( -- 1276
					uiDraw, -- 1276
					uiInkDraw, -- 1276
					uiGlow, -- 1276
					art, -- 1276
					texts, -- 1276
					p, -- 1276
					w, -- 1276
					h, -- 1276
					inputMode, -- 1276
					gamepadLayout, -- 1276
					safe -- 1276
				) -- 1276
			end -- 1276
		else -- 1276
			if cam ~= nil and self.letterbox < 0.35 then -- 1276
				self:drawDiscoveryMarkers( -- 1280
					uiDraw, -- 1280
					uiInkDraw, -- 1280
					uiGlow, -- 1280
					art, -- 1280
					texts, -- 1280
					p, -- 1280
					cam, -- 1280
					uiScale, -- 1280
					assistHintsEnabled, -- 1280
					inputMode, -- 1280
					gamepadLayout, -- 1280
					w, -- 1280
					h, -- 1280
					safe -- 1280
				) -- 1280
			end -- 1280
			if not skipDialogForBand then -- 1280
				self:drawGuidanceStrip( -- 1283
					uiDraw, -- 1283
					uiInkDraw, -- 1283
					uiGlow, -- 1283
					art, -- 1283
					texts, -- 1283
					p, -- 1283
					w, -- 1283
					h, -- 1283
					assistHintsEnabled, -- 1283
					inputMode, -- 1283
					gamepadLayout, -- 1283
					safe, -- 1283
					hasRouteTrackTop, -- 1283
					precomputedGuide -- 1283
				) -- 1283
				self:drawDialogueStrip( -- 1284
					uiDraw, -- 1284
					uiInkDraw, -- 1284
					uiGlow, -- 1284
					art, -- 1284
					texts, -- 1284
					p, -- 1284
					w, -- 1284
					h, -- 1284
					inputMode, -- 1284
					safe, -- 1284
					cam, -- 1284
					uiScale, -- 1284
					worldPromptActive -- 1284
				) -- 1284
			end -- 1284
			if self.notePeekT > 0 and (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-follow" then -- 1284
				self:drawNeedleNotePeek( -- 1287
					uiDraw, -- 1287
					uiInkDraw, -- 1287
					art, -- 1287
					texts, -- 1287
					w, -- 1287
					h, -- 1287
					safe -- 1287
				) -- 1287
			end -- 1287
		end -- 1287
	end -- 1287
	if self.bannerT > 0 and not p.paused and not p:isStoryDialogActive() then -- 1287
		self:drawAreaBanner( -- 1294
			uiDraw, -- 1294
			uiInkDraw, -- 1294
			art, -- 1294
			texts, -- 1294
			p.room.key, -- 1294
			w, -- 1294
			h, -- 1294
			safe -- 1294
		) -- 1294
	end -- 1294
	if self.wipeT > 0.01 then -- 1294
		local k = math.min(1, self.wipeT * (in3D and 0.95 or 1.15)) -- 1299
		local a = math.floor((in3D and 196 or 255) * k * k + 0.5) -- 1300
		uiDraw:drawRect( -- 1301
			Rect(0, 0, w, h), -- 1301
			Color(9, 11, 17, a) -- 1301
		) -- 1301
		if not in3D then -- 1301
			art:tryPlace( -- 1303
				"ink_petal_mist", -- 1303
				"wipe_mist", -- 1303
				w * 0.5, -- 1303
				h * 0.5, -- 1303
				w * 0.65, -- 1303
				h * 0.65, -- 1303
				{ -- 1303
					color = toColor(PALETTE.inkMist), -- 1304
					opacity = 0.2 * self.wipeT, -- 1304
					layer = 5 -- 1304
				} -- 1304
			) -- 1304
		end -- 1304
	end -- 1304
end -- 1230
function NarrativeRenderer.prototype.drawCutsceneDialogue(self, uiDraw, uiInkDraw, art, texts, p, w, h, safe, uiGlow) -- 1315
	if safe == nil then -- 1315
		safe = ZERO_SAFE_INSETS -- 1323
	end -- 1323
	if p.paused then -- 1323
		return -- 1327
	end -- 1327
	local key = p.room.key -- 1329
	local allowDialogue = (key == "prologue" or key == "city_night") and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide" and self.activeLine ~= nil and self.activeLine.id == "D34" or p.phase == "prologue-give") or (key == "gate" or key == "city_night") and p.phase == "gate-wait" or key == "tower" and p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 -- 1330
	local cx = w * 0.5 -- 1340
	local cy = ((key == "gate" or key == "city_night") and p.phase == "gate-wait" and 78 or 54) + safe.bottom * 0.5 -- 1341
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 1341
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 1344
		local capY = cy + 52 -- 1345
		drawSilkVeil( -- 1346
			uiDraw, -- 1346
			art, -- 1346
			"cut_mute_veil", -- 1346
			cx, -- 1346
			capY, -- 1346
			172, -- 1346
			26, -- 1346
			PALETTE.inkWarm, -- 1346
			0.76 * capAlpha, -- 1346
			0 -- 1346
		) -- 1346
		texts:put( -- 1347
			"xs", -- 1347
			self.muteCaption, -- 1347
			cx, -- 1347
			capY, -- 1347
			toColor(PALETTE.amberCore), -- 1347
			0.5, -- 1347
			0.5, -- 1347
			"Center", -- 1347
			1.4, -- 1347
			0.94 * capAlpha, -- 1347
			0.08 -- 1347
		) -- 1347
	end -- 1347
	if not allowDialogue or self.activeLine == nil then -- 1347
		return -- 1351
	end -- 1351
	self.lastRenderMode = "cinematic" -- 1353
	local sp = speakerIdOf(self.activeLine) -- 1354
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1355
	____exports.drawCinematicDialoguePanel( -- 1356
		uiDraw, -- 1356
		uiInkDraw, -- 1356
		uiGlow, -- 1356
		art, -- 1356
		texts, -- 1356
		{ -- 1356
			speaker = sp, -- 1357
			who = self.activeLine.who, -- 1358
			text = self.activeLine.text, -- 1359
			urgent = self.activeLine.urgent == true, -- 1360
			alpha = fadeOut, -- 1361
			elapsed = self.activeLineElapsed, -- 1362
			cx = cx, -- 1363
			cy = cy, -- 1364
			maxW = w - 56 - safe.left - safe.right, -- 1365
			slotPrefix = "cut_dlg", -- 1366
			pulsePhase = self.time -- 1367
		} -- 1367
	) -- 1367
end -- 1315
function NarrativeRenderer.prototype.isCombatNoiseFlash(self, fl) -- 1372
	return fl == "命中" or fl == "打空" or fl == "翻滚" or fl == "翻滚结束" or (string.find(fl, "敌兵出现", nil, true) or 0) - 1 == 0 or (string.find(fl, "盾面挡下", nil, true) or 0) - 1 == 0 -- 1373
end -- 1372
function NarrativeRenderer.prototype.isKeyHintSegment(self, seg) -- 1381
	return (string.find(seg, "按 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "点 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Shift", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Ctrl", nil, true) or 0) - 1 >= 0 or (string.find(seg, "A/D", nil, true) or 0) - 1 >= 0 or (string.find(seg, "限时", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 再玩", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拉开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 敲", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 递", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 送", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 交", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拿", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 选", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 1", nil, true) or 0) - 1 >= 0 -- 1382
end -- 1381
function NarrativeRenderer.prototype.stripKeyHintClause(self, fl) -- 1404
	if not self:isKeyHintSegment(fl) then -- 1404
		return fl -- 1406
	end -- 1406
	local parts = __TS__StringSplit(fl, " · ") -- 1408
	if #parts <= 1 then -- 1408
		return "" -- 1410
	end -- 1410
	local kept = {} -- 1412
	local i = 0 -- 1413
	do -- 1413
		i = 0 -- 1414
		while i < #parts do -- 1414
			local seg = __TS__StringTrim(parts[i + 1]) -- 1415
			if seg ~= "" and not self:isKeyHintSegment(seg) then -- 1415
				kept[#kept + 1] = seg -- 1417
			end -- 1417
			i = i + 1 -- 1414
		end -- 1414
	end -- 1414
	return table.concat(kept, " · ") -- 1420
end -- 1404
function NarrativeRenderer.prototype.splitInlineKeySegments(self, text) -- 1423
	local out = {} -- 1424
	local cursor = 0 -- 1425
	while cursor < #text do -- 1425
		local lb = (string.find( -- 1427
			text, -- 1427
			"[", -- 1427
			math.max(cursor + 1, 1), -- 1427
			true -- 1427
		) or 0) - 1 -- 1427
		if lb < 0 then -- 1427
			out[#out + 1] = { -- 1429
				isKey = false, -- 1429
				value = __TS__StringSlice(text, cursor) -- 1429
			} -- 1429
			break -- 1430
		end -- 1430
		local rb = (string.find( -- 1432
			text, -- 1432
			"]", -- 1432
			math.max(lb + 1 + 1, 1), -- 1432
			true -- 1432
		) or 0) - 1 -- 1432
		if rb < 0 or rb - lb - 1 <= 0 or rb - lb - 1 > 16 then -- 1432
			out[#out + 1] = { -- 1434
				isKey = false, -- 1434
				value = __TS__StringSlice(text, cursor) -- 1434
			} -- 1434
			break -- 1435
		end -- 1435
		if lb > cursor then -- 1435
			out[#out + 1] = { -- 1438
				isKey = false, -- 1438
				value = __TS__StringSlice(text, cursor, lb) -- 1438
			} -- 1438
		end -- 1438
		out[#out + 1] = { -- 1440
			isKey = true, -- 1440
			value = __TS__StringSlice(text, lb + 1, rb) -- 1440
		} -- 1440
		cursor = rb + 1 -- 1441
	end -- 1441
	return out -- 1443
end -- 1423
function NarrativeRenderer.prototype.measureInlineSegments(self, segs, fontSize) -- 1446
	local total = 0 -- 1447
	local i = 0 -- 1448
	do -- 1448
		i = 0 -- 1449
		while i < #segs do -- 1449
			local seg = segs[i + 1] -- 1450
			if seg.isKey then -- 1450
				total = total + (math.max( -- 1452
					24, -- 1452
					visualTextWidth(seg.value, 14) + 14 -- 1452
				) + 6) -- 1452
			else -- 1452
				total = total + visualTextWidth(seg.value, fontSize) -- 1454
			end -- 1454
			i = i + 1 -- 1449
		end -- 1449
	end -- 1449
	return total -- 1457
end -- 1446
function NarrativeRenderer.prototype.drawInlineSegments(self, uiInkDraw, texts, segs, startX, cy, bucket, fontSize, accent, textCol, alpha, urgent) -- 1460
	local x = startX -- 1473
	local i = 0 -- 1474
	do -- 1474
		i = 0 -- 1475
		while i < #segs do -- 1475
			local seg = segs[i + 1] -- 1476
			if seg.isKey then -- 1476
				local kw = math.max( -- 1478
					24, -- 1478
					visualTextWidth(seg.value, 14) + 14 -- 1478
				) -- 1478
				drawSilkKeycap( -- 1479
					uiInkDraw, -- 1479
					texts, -- 1479
					x + 3, -- 1479
					cy - 10, -- 1479
					kw, -- 1479
					20, -- 1479
					seg.value, -- 1479
					accent, -- 1479
					alpha, -- 1479
					urgent -- 1479
				) -- 1479
				x = x + (kw + 6) -- 1480
			elseif seg.value ~= "" then -- 1480
				texts:put( -- 1482
					bucket, -- 1482
					seg.value, -- 1482
					x, -- 1482
					cy, -- 1482
					toColor(textCol), -- 1482
					0, -- 1482
					0.5, -- 1482
					"Left", -- 1482
					0.4, -- 1482
					0.98 * alpha, -- 1482
					0.12 -- 1482
				) -- 1482
				x = x + visualTextWidth(seg.value, fontSize) -- 1483
			end -- 1483
			i = i + 1 -- 1475
		end -- 1475
	end -- 1475
end -- 1460
function NarrativeRenderer.prototype.drawPrologueEscapeGuide(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe, guide) -- 1489
	self:drawGuidanceStrip( -- 1503
		uiDraw, -- 1503
		uiInkDraw, -- 1503
		uiGlow, -- 1503
		art, -- 1503
		texts, -- 1503
		p, -- 1503
		w, -- 1503
		h, -- 1503
		true, -- 1503
		inputMode, -- 1503
		gamepadLayout, -- 1503
		safe, -- 1503
		false, -- 1503
		guide, -- 1503
		true -- 1503
	) -- 1503
end -- 1489
function NarrativeRenderer.prototype.drawGuidanceStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, hasRouteTrackTop, precomputedGuide, ignoreLetterbox, bandCyOverride, cardMaxWOverride) -- 1513
	if hasRouteTrackTop == nil then -- 1513
		hasRouteTrackTop = false -- 1526
	end -- 1526
	if ignoreLetterbox == nil then -- 1526
		ignoreLetterbox = false -- 1528
	end -- 1528
	if not ignoreLetterbox and self.letterbox > 0.45 then -- 1528
		return -- 1533
	end -- 1533
	if p.craftBench.active or p.reloadOpen and p.room.key ~= "tutorial" then -- 1533
		return -- 1536
	end -- 1536
	local rawGuide = self:resolveGuideWithFlash(p, assistHintsEnabled, precomputedGuide) -- 1538
	local guide = p.room.key == "tower" and p.phase == "tower-desk" and self.towerDeskTalkFinished and __TS__ObjectAssign({}, rawGuide, {urgent = true}) or rawGuide -- 1539
	if guide.headline == "" then -- 1539
		return -- 1543
	end -- 1543
	local text = assistHintsEnabled and getActiveTarget():adaptHintSentence(guide.headline, inputMode, gamepadLayout) or guide.headline -- 1545
	local hasGateTopHud = (p.room.key == "gate" or p.room.key == "city_night") and (p.phase == "gate-idle" or p.phase == "gate-hold" or p.phase == "gate-wait" or p.phase == "gate-hand") -- 1549
	local hasTalentTopHud = #p:getStoryTalentOffers() > 0 and not p.craftBench.active and not p.reloadOpen -- 1551
	if hasTalentTopHud and not guide.urgent then -- 1551
		return -- 1553
	end -- 1553
	local cx = w * 0.5 -- 1556
	local topOffset = hasGateTopHud and 114 or (hasRouteTrackTop and 74 or 46) -- 1557
	local alpha = self.bannerT > 1.8 and not guide.urgent and 0.58 or 0.96 -- 1558
	if not assistHintsEnabled then -- 1558
		local cy = h - topOffset - safe.top -- 1562
		local hasCue = guide.cue ~= "" -- 1563
		local textW = visualTextWidth(text, 15) -- 1564
		local contentW = textW + (hasCue and 36 or 0) -- 1565
		local stripW = math.min( -- 1566
			w - 360 - safe.left - safe.right, -- 1566
			math.max(240, contentW + 76) -- 1566
		) -- 1566
		drawSilkVeil( -- 1567
			uiDraw, -- 1567
			art, -- 1567
			"guide_top_veil", -- 1567
			cx, -- 1567
			cy, -- 1567
			stripW, -- 1567
			30, -- 1567
			guide.urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 1567
			0.68 * alpha, -- 1567
			-1 -- 1567
		) -- 1567
		drawHairline( -- 1568
			uiInkDraw, -- 1568
			art, -- 1568
			"guide_top_line", -- 1568
			cx, -- 1568
			cy + 13, -- 1568
			stripW * 0.56, -- 1568
			guide.urgent and PALETTE.rouge or PALETTE.silkDim, -- 1568
			(guide.urgent and 0.64 or 0.34) * alpha, -- 1568
			false, -- 1568
			2 -- 1568
		) -- 1568
		if hasCue then -- 1568
			local startX = cx - contentW * 0.5 -- 1570
			local cueCol = guide.urgent and PALETTE.rouge or (p.childMode and PALETTE.amber or PALETTE.cyan) -- 1571
			drawBlossomDot( -- 1572
				uiInkDraw, -- 1572
				art, -- 1572
				"guide_cue_dot", -- 1572
				startX + 4, -- 1572
				cy, -- 1572
				8, -- 1572
				cueCol, -- 1572
				0.88 * alpha, -- 1572
				4 -- 1572
			) -- 1572
			texts:put( -- 1573
				"xs", -- 1573
				guide.cue, -- 1573
				startX + 18, -- 1573
				cy, -- 1573
				toColor(guide.urgent and PALETTE.crimsonCore or cueCol), -- 1573
				0.5, -- 1573
				0.5, -- 1573
				"Center", -- 1573
				0, -- 1573
				0.94 * alpha, -- 1573
				0.08 -- 1573
			) -- 1573
			uiInkDraw:drawSegment( -- 1574
				Vec2(startX + 29, cy - 6), -- 1574
				Vec2(startX + 29, cy + 6), -- 1574
				0.65, -- 1574
				toColor(PALETTE.silkDim, 95 * alpha) -- 1574
			) -- 1574
			texts:put( -- 1575
				"xs", -- 1575
				text, -- 1575
				startX + 36, -- 1575
				cy, -- 1575
				toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1575
				0, -- 1575
				0.5, -- 1575
				"Left", -- 1575
				0.6, -- 1575
				0.94 * alpha, -- 1575
				0.08 -- 1575
			) -- 1575
		else -- 1575
			texts:put( -- 1577
				"xs", -- 1577
				text, -- 1577
				cx, -- 1577
				cy, -- 1577
				toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1577
				0.5, -- 1577
				0.5, -- 1577
				"Center", -- 1577
				0.6, -- 1577
				0.92 * alpha, -- 1577
				0.08 -- 1577
			) -- 1577
		end -- 1577
		return -- 1579
	end -- 1579
	if text ~= self.lastGuideText then -- 1579
		if self.lastGuideText ~= "" then -- 1579
			self.guideChangeT = 0.45 -- 1585
		end -- 1585
		self.lastGuideText = text -- 1587
	end -- 1587
	if self.lastActorRole ~= "" and self.lastActorRole ~= guide.actorRole then -- 1587
		self.roleSwitchT = 1.4 -- 1590
	end -- 1590
	self.lastActorRole = guide.actorRole -- 1592
	local changePop = self.guideChangeT > 0 and math.sin(self.guideChangeT / 0.45 * math.pi) or 0 -- 1594
	local cy = bandCyOverride ~= nil and bandCyOverride - changePop * 3.5 or h - topOffset - safe.top - changePop * 3.5 -- 1595
	local isChild = guide.actorRole == "xiaoman" -- 1599
	local roleLabel = isChild and "满 · 小满" or "戍 · 周戍" -- 1600
	local roleAccent = isChild and PALETTE.amber or PALETTE.cyan -- 1601
	local cardAccent = guide.urgent and PALETTE.rouge or roleAccent -- 1602
	local roleW = 84 -- 1603
	local cueW = guide.cue ~= "" and 30 or 0 -- 1604
	local hasSteps = guide.stepProgress ~= nil and guide.stepProgress.total > 1 -- 1605
	local stepCount = hasSteps and math.min(6, guide.stepProgress.total) or 0 -- 1606
	local stepW = hasSteps and stepCount * 12 + 38 or 0 -- 1607
	local maxCardW = cardMaxWOverride ~= nil and math.max(320, cardMaxWOverride) or math.max(360, w - 410 - safe.left - safe.right) -- 1609
	local segs = self:splitInlineKeySegments(text) -- 1612
	local bucket = "sm" -- 1613
	local fontSize = 18 -- 1614
	local textW = self:measureInlineSegments(segs, fontSize) -- 1615
	local chromeW = 16 + roleW + 10 + cueW + (hasSteps and stepW + 14 or 0) + 18 -- 1616
	if chromeW + textW > maxCardW then -- 1616
		bucket = "xs" -- 1618
		fontSize = 15 -- 1619
		textW = self:measureInlineSegments(segs, fontSize) -- 1620
	end -- 1620
	local cardW = math.min( -- 1622
		maxCardW, -- 1622
		math.max(310, chromeW + textW) -- 1622
	) -- 1622
	local cardH = 40 -- 1623
	local badgeReserve = 300 + math.max(0, safe.right) -- 1625
	local edgeMargin = 24 + math.max(0, safe.left) -- 1626
	local leftBound = math.max(edgeMargin, w - badgeReserve - cardW) -- 1627
	local leftX = math.max( -- 1628
		edgeMargin, -- 1628
		math.min(cx - cardW * 0.5, leftBound) -- 1628
	) -- 1628
	local botY = cy - cardH * 0.5 -- 1629
	local fillCol = guide.urgent and Color( -- 1632
		36, -- 1633
		16, -- 1633
		20, -- 1633
		math.floor(234 * alpha + 0.5) -- 1633
	) or Color( -- 1633
		12, -- 1634
		16, -- 1634
		24, -- 1634
		math.floor(226 * alpha + 0.5) -- 1634
	) -- 1634
	local borderCol = toColor(cardAccent, (guide.urgent and 215 or 155) * alpha) -- 1635
	uiDraw:drawRect( -- 1636
		Rect(leftX, botY, cardW, cardH), -- 1636
		fillCol, -- 1636
		1, -- 1636
		borderCol -- 1636
	) -- 1636
	uiInkDraw:drawSegment( -- 1637
		Vec2(leftX + 6, botY + cardH - 1), -- 1637
		Vec2(leftX + cardW - 6, botY + cardH - 1), -- 1637
		0.9, -- 1637
		toColor(PALETTE.moonPale, 70 * alpha) -- 1637
	) -- 1637
	uiDraw:drawRect( -- 1640
		Rect(leftX, botY, 3.5, cardH), -- 1640
		toColor(cardAccent, 242 * alpha) -- 1640
	) -- 1640
	if changePop > 0.02 then -- 1640
		fillRadialGlow( -- 1642
			uiGlow, -- 1642
			leftX + 24, -- 1642
			cy, -- 1642
			56, -- 1642
			24, -- 1642
			toColor(cardAccent, 115 * changePop * alpha), -- 1642
			Color(cardAccent.r, cardAccent.g, cardAccent.b, 0), -- 1642
			12 -- 1642
		) -- 1642
	end -- 1642
	local cursorX = leftX + 12 -- 1646
	local switchPulse = self.roleSwitchT > 0 and 0.5 + 0.5 * math.sin(self.time * 10.5) or 0 -- 1647
	local roleBoxH = 24 -- 1648
	local roleBoxY = cy - roleBoxH * 0.5 -- 1649
	local roleBg = self.roleSwitchT > 0 and toColor(roleAccent, (92 + 68 * switchPulse) * alpha) or Color( -- 1650
		20, -- 1652
		26, -- 1652
		36, -- 1652
		math.floor(218 * alpha + 0.5) -- 1652
	) -- 1652
	uiDraw:drawRect( -- 1653
		Rect(cursorX, roleBoxY, roleW, roleBoxH), -- 1653
		roleBg, -- 1653
		self.roleSwitchT > 0 and 1.5 or 0.9, -- 1653
		toColor(roleAccent, (self.roleSwitchT > 0 and 250 or 195) * alpha) -- 1653
	) -- 1653
	if self.roleSwitchT > 0 then -- 1653
		fillRadialGlow( -- 1655
			uiGlow, -- 1655
			cursorX + roleW * 0.5, -- 1655
			cy, -- 1655
			52, -- 1655
			22, -- 1655
			toColor(roleAccent, 95 * switchPulse * alpha), -- 1655
			Color(roleAccent.r, roleAccent.g, roleAccent.b, 0), -- 1655
			12 -- 1655
		) -- 1655
	end -- 1655
	texts:put( -- 1657
		"xs", -- 1657
		roleLabel, -- 1657
		cursorX + roleW * 0.5, -- 1657
		cy, -- 1657
		toColor(isChild and PALETTE.amberCore or PALETTE.cyanCore), -- 1657
		0.5, -- 1657
		0.5, -- 1657
		"Center", -- 1657
		0.6, -- 1657
		0.98 * alpha, -- 1657
		0.08 -- 1657
	) -- 1657
	cursorX = cursorX + (roleW + 10) -- 1658
	if guide.cue ~= "" then -- 1658
		drawDiamond( -- 1662
			uiInkDraw, -- 1662
			cursorX + 9, -- 1662
			cy, -- 1662
			9.5, -- 1662
			9.5, -- 1662
			Color( -- 1662
				16, -- 1662
				20, -- 1662
				30, -- 1662
				math.floor(215 * alpha + 0.5) -- 1662
			), -- 1662
			1, -- 1662
			toColor(cardAccent, 210 * alpha) -- 1662
		) -- 1662
		texts:put( -- 1663
			"xs", -- 1663
			guide.cue, -- 1663
			cursorX + 9, -- 1663
			cy, -- 1663
			toColor(guide.urgent and PALETTE.crimsonCore or cardAccent), -- 1663
			0.5, -- 1663
			0.5, -- 1663
			"Center", -- 1663
			0, -- 1663
			0.98 * alpha, -- 1663
			0.08 -- 1663
		) -- 1663
		cursorX = cursorX + cueW -- 1664
	end -- 1664
	local textCol = guide.urgent and PALETTE.crimsonCore or PALETTE.textBright -- 1668
	self:drawInlineSegments( -- 1669
		uiInkDraw, -- 1669
		texts, -- 1669
		segs, -- 1669
		cursorX, -- 1669
		cy, -- 1669
		bucket, -- 1669
		fontSize, -- 1669
		cardAccent, -- 1669
		textCol, -- 1669
		alpha, -- 1669
		guide.urgent -- 1669
	) -- 1669
	if hasSteps and guide.stepProgress ~= nil then -- 1669
		local sp = guide.stepProgress -- 1673
		local rightEnd = leftX + cardW - 12 -- 1674
		local stepStr = (tostring(sp.current) .. "/") .. tostring(sp.total) -- 1675
		texts:put( -- 1676
			"xs", -- 1676
			stepStr, -- 1676
			rightEnd, -- 1676
			cy, -- 1676
			toColor(cardAccent), -- 1676
			1, -- 1676
			0.5, -- 1676
			"Right", -- 1676
			0.4, -- 1676
			0.92 * alpha, -- 1676
			0.08 -- 1676
		) -- 1676
		local dotsRight = rightEnd - 28 -- 1677
		local k = 0 -- 1678
		do -- 1678
			k = 0 -- 1679
			while k < stepCount do -- 1679
				local dx = dotsRight - (stepCount - 1 - k) * 12 -- 1680
				local filled = k < sp.current -- 1681
				local current = k == sp.current - 1 -- 1682
				if filled then -- 1682
					drawDiamond( -- 1684
						uiInkDraw, -- 1684
						dx, -- 1684
						cy, -- 1684
						current and 4.2 or 3.4, -- 1684
						current and 4.2 or 3.4, -- 1684
						toColor(cardAccent, 240 * alpha) -- 1684
					) -- 1684
				else -- 1684
					drawDiamond( -- 1686
						uiInkDraw, -- 1686
						dx, -- 1686
						cy, -- 1686
						3.2, -- 1686
						3.2, -- 1686
						Color(0, 0, 0, 0), -- 1686
						0.9, -- 1686
						toColor(PALETTE.silkDim, 145 * alpha) -- 1686
					) -- 1686
				end -- 1686
				k = k + 1 -- 1679
			end -- 1679
		end -- 1679
	end -- 1679
end -- 1513
function NarrativeRenderer.prototype.resolveSpeakerAnchor(self, p, sp) -- 1693
	if sp == "zhoushu" then -- 1693
		if not p.childMode then -- 1693
			return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1696
		end -- 1696
		if p.partner.alive then -- 1696
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 24, depth = p.partner.depth} -- 1699
		end -- 1699
		return nil -- 1701
	end -- 1701
	if sp == "xiaoman" then -- 1701
		if p.childMode then -- 1701
			return {x = p.player.x, y = p.player.y + p.player.h + 22, depth = p.player.depth} -- 1705
		end -- 1705
		if p.carryOn then -- 1705
			return {x = p.player.x - p.player.facing * 10, y = p.player.y + p.player.h + 30, depth = p.player.depth} -- 1708
		end -- 1708
		if p.partner.alive then -- 1708
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 22, depth = p.partner.depth} -- 1715
		end -- 1715
		return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1717
	end -- 1717
	if sp == "raider" then -- 1717
		local best -- 1720
		local bestDist = 1000000000 -- 1721
		local i = 0 -- 1722
		do -- 1722
			i = 0 -- 1723
			while i < #p.enemies do -- 1723
				local e = p.enemies[i + 1] -- 1724
				if e.alive then -- 1724
					local d = math.abs(e.x - p.player.x) -- 1726
					if d < bestDist then -- 1726
						bestDist = d -- 1728
						best = {x = e.x, y = e.y + e.h + 22, depth = e.depth or 0} -- 1729
					end -- 1729
				end -- 1729
				i = i + 1 -- 1723
			end -- 1723
		end -- 1723
		return best -- 1733
	end -- 1733
	if sp == "scavenger" then -- 1733
		local sx = p.scavX > 0 and p.scavX or p.ox + 520 -- 1736
		return {x = sx, y = 84, depth = 0} -- 1737
	end -- 1737
	if sp == "guard" and p.room.key == "tower" then -- 1737
		local gx = p.phase == "tower-enter" and p.ox + 490 or p.ox + 605 -- 1740
		return {x = gx, y = 112, depth = 0} -- 1741
	end -- 1741
	return nil -- 1743
end -- 1693
function NarrativeRenderer.prototype.drawBarkBubble(self, uiDraw, uiInkDraw, uiGlow, art, texts, line, anchor, cam, uiScale, w, h, safe, worldPromptActive) -- 1751
	local sp = speakerIdOf(line) -- 1766
	local urgent = line.urgent == true -- 1767
	local accent = ____exports.speakerAccentOf(sp, urgent) -- 1768
	local enterK = math.max( -- 1769
		0, -- 1769
		math.min(1, self.activeLineElapsed / 0.14) -- 1769
	) -- 1769
	local ease = 1 - (1 - enterK) * (1 - enterK) -- 1770
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1771
	local alpha = (0.28 + 0.72 * ease) * fadeOut -- 1772
	local pt = cam:worldToScreen(anchor.x, anchor.y, anchor.depth) -- 1774
	local scale = math.max(0.25, uiScale) -- 1775
	local rawX = pt.x / scale -- 1776
	local rawY = pt.y / scale + (worldPromptActive and 42 or 0) + (1 - ease) * -6 -- 1777
	local nameLabel = line.who ~= "" and line.who or ____exports.speakerSealOf(sp) -- 1779
	local maxBubW = math.min(w - 64 - safe.left - safe.right, 520) -- 1780
	local bl = layoutBarkDialogue(line.text, nameLabel, maxBubW) -- 1781
	local bubW = bl.width -- 1782
	local bubH = bl.height -- 1783
	local minX = bubW * 0.5 + 22 + safe.left -- 1785
	local maxX = w - bubW * 0.5 - 22 - safe.right -- 1786
	local bx = math.max( -- 1787
		minX, -- 1787
		math.min(maxX, rawX) -- 1787
	) -- 1787
	local minBotY = 98 + safe.bottom - 21 -- 1789
	local maxBotY = h - 97 - safe.top - bubH -- 1790
	local botY = math.max( -- 1791
		minBotY, -- 1791
		math.min(maxBotY, rawY + 12) -- 1791
	) -- 1791
	local by = botY + bubH * 0.5 -- 1792
	self.lastRenderMode = "bark" -- 1794
	self.lastBubbleX = bx -- 1795
	self.lastBubbleY = by -- 1796
	local leftX = bx - bubW * 0.5 -- 1798
	local topY = botY + bubH -- 1799
	fillRadialGlow( -- 1802
		uiGlow, -- 1803
		bx, -- 1804
		by, -- 1805
		bubW * 0.52, -- 1806
		bubH * 0.95, -- 1807
		toColor( -- 1808
			accent, -- 1808
			math.floor(32 * alpha + 0.5) -- 1808
		), -- 1808
		toColor(accent, 0), -- 1809
		10 -- 1810
	) -- 1810
	uiDraw:drawRect( -- 1812
		Rect(leftX, botY, bubW, bubH), -- 1813
		Color( -- 1814
			10, -- 1814
			14, -- 1814
			22, -- 1814
			math.floor(234 * alpha + 0.5) -- 1814
		), -- 1814
		1.15, -- 1815
		toColor( -- 1816
			accent, -- 1816
			math.floor((urgent and 220 or 175) * alpha + 0.5) -- 1816
		) -- 1816
	) -- 1816
	drawHairline( -- 1818
		uiInkDraw, -- 1818
		art, -- 1818
		"bark_top_line", -- 1818
		bx, -- 1818
		topY, -- 1818
		bubW * 0.72, -- 1818
		accent, -- 1818
		0.72 * alpha, -- 1818
		false, -- 1818
		3 -- 1818
	) -- 1818
	local tipX = math.max( -- 1821
		leftX + 18, -- 1821
		math.min(leftX + bubW - 18, rawX) -- 1821
	) -- 1821
	uiDraw:drawPolygon( -- 1822
		{ -- 1823
			Vec2(tipX - 7, botY + 0.5), -- 1823
			Vec2(tipX + 7, botY + 0.5), -- 1823
			Vec2(tipX, botY - 8) -- 1823
		}, -- 1823
		Color( -- 1824
			10, -- 1824
			14, -- 1824
			22, -- 1824
			math.floor(234 * alpha + 0.5) -- 1824
		), -- 1824
		0.9, -- 1825
		toColor( -- 1826
			accent, -- 1826
			math.floor(175 * alpha + 0.5) -- 1826
		) -- 1826
	) -- 1826
	local padX = 14 -- 1830
	local nameX = leftX + padX -- 1831
	if not bl.stacked then -- 1831
		local divX = nameX + bl.nameWidth + 9 -- 1833
		local textX = leftX + bl.textX -- 1834
		texts:put( -- 1835
			"xs", -- 1835
			nameLabel, -- 1835
			nameX, -- 1835
			botY + bl.nameY, -- 1835
			toColor(urgent and PALETTE.crimsonCore or accent), -- 1835
			0, -- 1835
			0.5, -- 1835
			"Left", -- 1835
			0.8, -- 1835
			0.96 * alpha, -- 1835
			0.08 -- 1835
		) -- 1835
		uiInkDraw:drawSegment( -- 1836
			Vec2(divX, botY + bl.nameY - 9), -- 1836
			Vec2(divX, botY + bl.nameY + 9), -- 1836
			0.8, -- 1836
			toColor( -- 1836
				accent, -- 1836
				math.floor(115 * alpha + 0.5) -- 1836
			) -- 1836
		) -- 1836
		texts:put( -- 1837
			bl.font.bucket, -- 1838
			bl.lines[1], -- 1839
			textX, -- 1840
			botY + bl.bodyY[1], -- 1841
			toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 1842
			0, -- 1843
			0.5, -- 1844
			"Left", -- 1845
			bl.font.spacing, -- 1846
			0.99 * alpha, -- 1847
			0.08 -- 1848
		) -- 1848
	else -- 1848
		texts:put( -- 1851
			"xs", -- 1851
			nameLabel, -- 1851
			nameX, -- 1851
			botY + bl.nameY, -- 1851
			toColor(urgent and PALETTE.crimsonCore or accent), -- 1851
			0, -- 1851
			0.5, -- 1851
			"Left", -- 1851
			0.8, -- 1851
			0.96 * alpha, -- 1851
			0.08 -- 1851
		) -- 1851
		local bi = 0 -- 1852
		do -- 1852
			bi = 0 -- 1853
			while bi < #bl.lines do -- 1853
				texts:put( -- 1854
					bl.font.bucket, -- 1855
					bl.lines[bi + 1], -- 1856
					nameX, -- 1857
					botY + bl.bodyY[bi + 1], -- 1858
					toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 1859
					0, -- 1860
					0.5, -- 1861
					"Left", -- 1862
					bl.font.spacing, -- 1863
					0.99 * alpha, -- 1864
					0.08 -- 1865
				) -- 1865
				bi = bi + 1 -- 1853
			end -- 1853
		end -- 1853
	end -- 1853
end -- 1751
function NarrativeRenderer.prototype.drawNeedleNotePeek(self, uiDraw, uiInkDraw, art, texts, w, h, safe) -- 1874
	local fadeIn = math.min(1, (2.8 - self.notePeekT) / 0.28) -- 1883
	local fadeOut = math.min(1, self.notePeekT / 0.55) -- 1884
	local alpha = math.max( -- 1885
		0, -- 1885
		math.min(1, fadeIn * fadeOut) -- 1885
	) -- 1885
	if alpha <= 0.02 then -- 1885
		return -- 1887
	end -- 1887
	local cardW = 276 -- 1889
	local cardH = 86 -- 1890
	local cx = w - cardW * 0.5 - 28 - safe.right -- 1891
	local cy = h - 134 - safe.top -- 1892
	local lx = cx - cardW * 0.5 -- 1893
	local by = cy - cardH * 0.5 -- 1894
	if not art:tryPlace( -- 1894
		"ink_song_paper", -- 1896
		"note_peek_paper", -- 1896
		cx, -- 1896
		cy, -- 1896
		cardW, -- 1896
		cardH, -- 1896
		{opacity = 0.94 * alpha, layer = 1} -- 1896
	) then -- 1896
		uiDraw:drawRect( -- 1897
			Rect(lx, by, cardW, cardH), -- 1897
			toColor( -- 1897
				PALETTE.xuanPaper, -- 1897
				math.floor(240 * alpha + 0.5) -- 1897
			), -- 1897
			1, -- 1897
			toColor( -- 1897
				PALETTE.rouge, -- 1897
				math.floor(145 * alpha + 0.5) -- 1897
			) -- 1897
		) -- 1897
	end -- 1897
	uiInkDraw:drawRect( -- 1899
		Rect(lx + 6, by + 6, cardW - 12, cardH - 12), -- 1899
		Color(0, 0, 0, 0), -- 1899
		0.8, -- 1899
		toColor( -- 1899
			PALETTE.rouge, -- 1899
			math.floor(118 * alpha + 0.5) -- 1899
		) -- 1899
	) -- 1899
	art:tryPlacePath( -- 1900
		"assets/art/sprites_fe.clip|tower_pouch_note", -- 1900
		"note_peek_pouch", -- 1900
		lx + 34, -- 1900
		cy, -- 1900
		42, -- 1900
		34, -- 1900
		{ -- 1900
			anchorX = 0.5, -- 1901
			anchorY = 0.5, -- 1901
			preserveAspect = true, -- 1901
			smooth = false, -- 1901
			opacity = 0.95 * alpha, -- 1901
			layer = 3 -- 1901
		} -- 1901
	) -- 1901
	local tx = lx + 64 -- 1903
	local note = wrapBlock(NEEDLE_NOTE_LINES[1], cardW - 64 - 16, 18, 0.6) -- 1904
	texts:put( -- 1905
		"xs", -- 1905
		"红布袋 · 托孤手书", -- 1905
		tx, -- 1905
		cy + 24, -- 1905
		toColor(PALETTE.rouge), -- 1905
		0, -- 1905
		0.5, -- 1905
		"Left", -- 1905
		1.2, -- 1905
		0.9 * alpha, -- 1905
		0 -- 1905
	) -- 1905
	local ni = 0 -- 1906
	do -- 1906
		ni = 0 -- 1907
		while ni < #note.lines do -- 1907
			texts:put( -- 1908
				"sm", -- 1908
				note.lines[ni + 1], -- 1908
				tx, -- 1908
				cy + 6 - ni * 22, -- 1908
				toColor(PALETTE.xuanInk), -- 1908
				0, -- 1908
				0.5, -- 1908
				"Left", -- 1908
				0.6, -- 1908
				0.96 * alpha, -- 1908
				0 -- 1908
			) -- 1908
			ni = ni + 1 -- 1907
		end -- 1907
	end -- 1907
	local noteSignY = #note.lines > 1 and cy - 34 or cy - 24 -- 1910
	texts:put( -- 1911
		"xs", -- 1911
		"—— " .. NEEDLE_NOTE_LINES[2], -- 1911
		lx + cardW - 16, -- 1911
		noteSignY, -- 1911
		toColor(PALETTE.xuanInkSub), -- 1911
		1, -- 1911
		0.5, -- 1911
		"Right", -- 1911
		1, -- 1911
		0.88 * alpha, -- 1911
		0 -- 1911
	) -- 1911
end -- 1874
function NarrativeRenderer.prototype.drawInteractiveStoryDialog(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe, bandCy) -- 1917
	local curId = p:getCurrentStoryDialogId() -- 1931
	local line = dialogueById(curId) -- 1932
	if line == nil then -- 1932
		return -- 1934
	end -- 1934
	self.lastRenderMode = "cinematic" -- 1936
	local cx = w * 0.5 -- 1937
	local touchLift = bandCy ~= nil and 0 or (inputMode == "touch" and 28 or 0) -- 1938
	local cy = bandCy ~= nil and bandCy or 62 + touchLift + safe.bottom * 0.5 -- 1939
	local stepNum = p.storyDialogIdx + 1 -- 1940
	local totalNum = #p.storyDialogIds -- 1941
	local ready = p.storyDialogElapsed >= 0.3 -- 1942
	local storyTarget = getActiveTarget() -- 1944
	local promptText -- 1945
	if inputMode == "touch" then -- 1945
		promptText = ((("轻触继续  (" .. tostring(stepNum)) .. "/") .. tostring(totalNum)) .. ")" -- 1947
	elseif inputMode == "gamepad" then -- 1947
		local interactTag = storyTarget:keyTagFor("interact", "gamepad", gamepadLayout) -- 1949
		local jumpTag = storyTarget:keyTagFor("jump", "gamepad", gamepadLayout) -- 1950
		promptText = ((((((("按 " .. interactTag) .. " / ") .. jumpTag) .. " 继续  (") .. tostring(stepNum)) .. "/") .. tostring(totalNum)) .. ")" -- 1951
	else -- 1951
		promptText = storyTarget:adaptHintSentence( -- 1953
			((("按 E / 空格 / 左键 继续  (" .. tostring(stepNum)) .. "/") .. tostring(totalNum)) .. ")", -- 1954
			inputMode, -- 1955
			gamepadLayout -- 1956
		) -- 1956
	end -- 1956
	local subPulse = ready and 0.7 + 0.3 * math.sin(self.time * 4.2) or 0.35 -- 1959
	____exports.drawCinematicDialoguePanel( -- 1961
		uiDraw, -- 1961
		uiInkDraw, -- 1961
		uiGlow, -- 1961
		art, -- 1961
		texts, -- 1961
		{ -- 1961
			speaker = speakerIdOf(line), -- 1962
			who = line.who, -- 1963
			text = line.text, -- 1964
			subText = promptText, -- 1965
			subAlpha = subPulse, -- 1966
			urgent = line.urgent == true, -- 1967
			alpha = 0.99, -- 1968
			elapsed = p.storyDialogElapsed, -- 1969
			cx = cx, -- 1970
			cy = cy, -- 1971
			maxW = w - 56 - safe.left - safe.right, -- 1972
			slotPrefix = "story_dlg", -- 1973
			pulsePhase = self.time -- 1974
		} -- 1974
	) -- 1974
end -- 1917
function NarrativeRenderer.prototype.drawDiscoveryMarkers(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, cam, uiScale, assistHintsEnabled, inputMode, gamepadLayout, w, h, safe) -- 1981
	local key = p.room.key -- 1997
	local ox = p.ox -- 1998
	local px = p.player.x -- 1999
	local target -- 2000
	if key == "prologue" and p.phase == "prologue-follow" then -- 2000
		if not self.triggeredBeats.opt_pinwheel and math.abs(px - (ox + 125)) <= 165 then -- 2000
			target = {beat = "opt_pinwheel", wx = ox + 125, wy = 76, label = "纸风车"} -- 2004
		elseif not self.triggeredBeats.p3_well and math.abs(px - (ox + 485)) <= 150 then -- 2004
			target = {beat = "p3_well", wx = ox + 485, wy = 68, label = "红绳木桶"} -- 2006
		end -- 2006
	elseif key == "s2-drygoods" then -- 2006
		if self.lastS2BoardOpen and not self.triggeredBeats.opt_shadowdisc and math.abs(px - (ox + 555)) <= 155 then -- 2006
			target = {beat = "opt_shadowdisc", wx = ox + 555, wy = 74, label = "影戏盘"} -- 2010
		elseif not self.triggeredBeats.opt_needlebox and math.abs(px - (ox + 1360)) <= 165 then -- 2010
			target = {beat = "opt_needlebox", wx = ox + 1360, wy = 72, label = "旧针线匣"} -- 2012
		end -- 2012
	elseif key == "outside" and not self.triggeredBeats.opt_shell and math.abs(px - (ox + 890)) <= 160 then -- 2012
		target = {beat = "opt_shell", wx = ox + 890, wy = 78, label = "贝壳风铃"} -- 2015
	elseif key == "forest" and not self.triggeredBeats.opt_hollow and math.abs(px - (ox + 350)) <= 145 then -- 2015
		target = {beat = "opt_hollow", wx = ox + 350, wy = 56, label = "老松树洞"} -- 2017
	elseif key == "tower" and p.phase == "tower-wait" and not self.triggeredBeats.opt_lantern and math.abs(px - (ox + 345)) <= 135 then -- 2017
		target = {beat = "opt_lantern", wx = ox + 345, wy = 74, label = "晓风旧灯"} -- 2019
	end -- 2019
	if target == nil then -- 2019
		return -- 2023
	end -- 2023
	local scale = math.max(0.25, uiScale) -- 2025
	local pt = cam:worldToScreen(target.wx, target.wy, 0) -- 2026
	local sx = math.max( -- 2027
		72 + safe.left, -- 2027
		math.min(w - 72 - safe.right, pt.x / scale) -- 2027
	) -- 2027
	local sy = math.max( -- 2028
		96 + safe.bottom, -- 2028
		math.min( -- 2028
			h - 110 - safe.top, -- 2028
			pt.y / scale + math.sin(self.time * 3) * 3 -- 2028
		) -- 2028
	) -- 2028
	local pulse = 0.65 + 0.35 * math.sin(self.time * 4) -- 2029
	fillRadialGlow( -- 2031
		uiGlow, -- 2031
		sx, -- 2031
		sy, -- 2031
		26, -- 2031
		26, -- 2031
		Color( -- 2031
			246, -- 2031
			208, -- 2031
			134, -- 2031
			math.floor(74 * pulse + 0.5) -- 2031
		), -- 2031
		Color(246, 208, 134, 0), -- 2031
		10 -- 2031
	) -- 2031
	drawBlossomDot( -- 2032
		uiInkDraw, -- 2032
		art, -- 2032
		"disc_glint", -- 2032
		sx, -- 2032
		sy, -- 2032
		10, -- 2032
		PALETTE.amberCore, -- 2032
		0.92 * pulse, -- 2032
		4 -- 2032
	) -- 2032
	local nearEnough = math.abs(px - target.wx) <= 95 -- 2034
	if nearEnough then -- 2034
		local rawTag = assistHintsEnabled and (getActiveTarget():adaptWorldKeyTag("E", inputMode, gamepadLayout) .. " 细看 · ") .. target.label or "细看 · " .. target.label -- 2036
		local tw = visualTextWidth(rawTag, 15) + 28 -- 2039
		drawSilkVeil( -- 2040
			uiDraw, -- 2040
			art, -- 2040
			"disc_tag_veil", -- 2040
			sx, -- 2040
			sy + 24, -- 2040
			tw, -- 2040
			24, -- 2040
			PALETTE.inkWash, -- 2040
			0.78, -- 2040
			1 -- 2040
		) -- 2040
		texts:put( -- 2041
			"xs", -- 2041
			rawTag, -- 2041
			sx, -- 2041
			sy + 24, -- 2041
			toColor(PALETTE.amberCore), -- 2041
			0.5, -- 2041
			0.5, -- 2041
			"Center", -- 2041
			0.6, -- 2041
			0.94, -- 2041
			0.08 -- 2041
		) -- 2041
	end -- 2041
end -- 1981
function NarrativeRenderer.prototype.drawDialogueStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, safe, cam, uiScale, worldPromptActive) -- 2051
	if uiScale == nil then -- 2051
		uiScale = 1 -- 2063
	end -- 2063
	if worldPromptActive == nil then -- 2063
		worldPromptActive = false -- 2064
	end -- 2064
	self.lastRenderMode = "none" -- 2066
	local cx = w * 0.5 -- 2067
	local touchLift = inputMode == "touch" and self.letterbox <= 0.4 and 22 or 0 -- 2068
	local cy = (self.letterbox > 0.4 and 46 or 54) + touchLift + safe.bottom * 0.5 -- 2069
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 2069
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 2073
		local capY = cy + 52 -- 2074
		drawSilkVeil( -- 2075
			uiDraw, -- 2075
			art, -- 2075
			"mute_sfx_veil", -- 2075
			cx, -- 2075
			capY, -- 2075
			172, -- 2075
			26, -- 2075
			PALETTE.inkWarm, -- 2075
			0.76 * capAlpha, -- 2075
			0 -- 2075
		) -- 2075
		texts:put( -- 2076
			"xs", -- 2076
			self.muteCaption, -- 2076
			cx, -- 2076
			capY, -- 2076
			toColor(PALETTE.amberCore), -- 2076
			0.5, -- 2076
			0.5, -- 2076
			"Center", -- 2076
			1.4, -- 2076
			0.94 * capAlpha, -- 2076
			0.08 -- 2076
		) -- 2076
	end -- 2076
	if (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-count" then -- 2076
		local done = p.countTick >= GATE_COUNT_END -- 2080
		self.lastRenderMode = "cinematic" -- 2081
		____exports.drawCinematicDialoguePanel( -- 2082
			uiDraw, -- 2082
			uiInkDraw, -- 2082
			uiGlow, -- 2082
			art, -- 2082
			texts, -- 2082
			{ -- 2082
				speaker = done and "xiaoman" or "narrator", -- 2083
				who = done and "小满" or "", -- 2084
				text = done and "……二十了。我往北去了。" or "铁门合拢了。她在门外安静地数着数，等里面的人出来……", -- 2085
				alpha = 0.98, -- 2086
				elapsed = 0.5, -- 2087
				cx = cx, -- 2088
				cy = cy, -- 2089
				maxW = w - 56 - safe.left - safe.right, -- 2090
				slotPrefix = "gate_cnt_dlg", -- 2091
				pulsePhase = self.time -- 2092
			} -- 2092
		) -- 2092
		return -- 2094
	end -- 2094
	if self.activeLine == nil then -- 2094
		return -- 2098
	end -- 2098
	local sp = speakerIdOf(self.activeLine) -- 2101
	local tier = dialogueTierOf(self.activeLine) -- 2102
	if tier == "bark" and self.activeLine.urgent ~= true and self:isCombatHot(p) then -- 2102
		return -- 2106
	end -- 2106
	if tier == "bark" and cam ~= nil then -- 2106
		local anchor = self:resolveSpeakerAnchor(p, sp) -- 2111
		if anchor ~= nil then -- 2111
			self:drawBarkBubble( -- 2113
				uiDraw, -- 2114
				uiInkDraw, -- 2115
				uiGlow, -- 2116
				art, -- 2117
				texts, -- 2118
				self.activeLine, -- 2119
				anchor, -- 2120
				cam, -- 2121
				uiScale, -- 2122
				w, -- 2123
				h, -- 2124
				safe, -- 2125
				worldPromptActive -- 2126
			) -- 2126
			return -- 2128
		end -- 2128
	end -- 2128
	self.lastRenderMode = "cinematic" -- 2133
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 2134
	____exports.drawCinematicDialoguePanel( -- 2135
		uiDraw, -- 2135
		uiInkDraw, -- 2135
		uiGlow, -- 2135
		art, -- 2135
		texts, -- 2135
		{ -- 2135
			speaker = sp, -- 2136
			who = self.activeLine.who, -- 2137
			text = self.activeLine.text, -- 2138
			urgent = self.activeLine.urgent == true, -- 2139
			alpha = fadeOut, -- 2140
			elapsed = self.activeLineElapsed, -- 2141
			cx = cx, -- 2142
			cy = cy, -- 2143
			maxW = w - 56 - safe.left - safe.right, -- 2144
			slotPrefix = "main_dlg", -- 2145
			pulsePhase = self.time -- 2146
		} -- 2146
	) -- 2146
end -- 2051
function NarrativeRenderer.prototype.resolveGuideWithFlash(self, p, assistHintsEnabled, precomputed) -- 2151
	local base = precomputed or resolveObjectiveGuide(p, assistHintsEnabled) -- 2156
	if p.room.key == "tutorial" then -- 2156
		return base -- 2158
	end -- 2158
	if p.flash ~= "" and p.flashT > 0 and not self:isCombatNoiseFlash(p.flash) then -- 2158
		if not assistHintsEnabled then -- 2158
			local cleanFlash = self:stripKeyHintClause(p.flash) -- 2162
			if cleanFlash ~= "" then -- 2162
				local isDanger = (string.find(cleanFlash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "追", nil, true) or 0) - 1 >= 0 -- 2164
				local cue = isDanger and "危" or ((p.room.key == "tower" or p.room.key == "prologue") and "" or (p.childMode and "潜" or "")) -- 2165
				return __TS__ObjectAssign({}, base, {cue = cue, headline = cleanFlash, urgent = isDanger}) -- 2166
			end -- 2166
		elseif not base.urgent then -- 2166
			local isDanger = (string.find(p.flash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "追", nil, true) or 0) - 1 >= 0 -- 2169
			if isDanger or (string.find(p.flash, "受惊", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "缺料", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "改制", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "退回", nil, true) or 0) - 1 >= 0 then -- 2169
				return __TS__ObjectAssign({}, base, {cue = isDanger and "危" or base.cue, headline = p.flash, urgent = isDanger}) -- 2171
			end -- 2171
		end -- 2171
	end -- 2171
	return base -- 2175
end -- 2151
function NarrativeRenderer.prototype.composeGuidanceLine(self, p, assistHintsEnabled) -- 2179
	local g = self:resolveGuideWithFlash(p, assistHintsEnabled) -- 2180
	return {cue = g.cue, text = g.headline, urgent = g.urgent} -- 2181
end -- 2179
function NarrativeRenderer.prototype.composeNarrativeLine(self, p, assistHintsEnabled) -- 2185
	if self.activeLine ~= nil then -- 2185
		local spoken = self.activeLine.who ~= "" and ((self.activeLine.who .. "：「") .. self.activeLine.text) .. "」" or self.activeLine.text -- 2187
		local cue = self.activeLine.who == "周戍" and "兄" or (self.activeLine.who == "小满" and "妹" or "") -- 2190
		return {cue = cue, text = spoken, urgent = self.activeLine.urgent == true} -- 2192
	end -- 2192
	return self:composeGuidanceLine(p, assistHintsEnabled) -- 2194
end -- 2185
function NarrativeRenderer.prototype.drawGateCountOverlay(self, uiDraw, uiInkDraw, art, texts, p, w, h) -- 2197
	local frac = math.min(1, p.countTick / GATE_COUNT_END) -- 2206
	local countNum = gateCountAtTick(p.countTick) -- 2207
	uiDraw:drawRect( -- 2208
		Rect(0, 0, w, h), -- 2208
		Color( -- 2208
			7, -- 2208
			9, -- 2208
			15, -- 2208
			math.floor(78 + frac * 116 + 0.5) -- 2208
		) -- 2208
	) -- 2208
	local cy = h * 0.56 -- 2210
	art:tryPlace( -- 2211
		"ink_petal_mist", -- 2211
		"gate_count_mist", -- 2211
		w * 0.5, -- 2211
		cy, -- 2211
		290, -- 2211
		220, -- 2211
		{ -- 2211
			color = toColor(PALETTE.inkMist), -- 2212
			opacity = 0.34 + frac * 0.2, -- 2212
			layer = 0 -- 2212
		} -- 2212
	) -- 2212
	drawMistCurve( -- 2214
		art, -- 2214
		"gate_count_wisp", -- 2214
		w * 0.5, -- 2214
		cy - 8, -- 2214
		420, -- 2214
		76, -- 2214
		PALETTE.jadeMist, -- 2214
		0.22, -- 2214
		0 -- 2214
	) -- 2214
	local numZh = toChineseUpper(countNum) -- 2216
	texts:put( -- 2217
		"title", -- 2217
		numZh, -- 2217
		w * 0.5, -- 2217
		cy + 8, -- 2217
		toColor(PALETTE.textBright), -- 2217
		0.5, -- 2217
		0.5, -- 2217
		"Center", -- 2217
		12, -- 2217
		0.42 + frac * 0.56, -- 2217
		0.1 -- 2217
	) -- 2217
	drawHairline( -- 2218
		uiInkDraw, -- 2218
		art, -- 2218
		"gate_count_div", -- 2218
		w * 0.5, -- 2218
		cy - 34, -- 2218
		240, -- 2218
		PALETTE.silkDim, -- 2218
		0.62, -- 2218
		true, -- 2218
		2 -- 2218
	) -- 2218
	texts:put( -- 2219
		"sm", -- 2219
		"城外静候 · 默数至二十", -- 2219
		w * 0.5, -- 2219
		cy - 58, -- 2219
		toColor(PALETTE.textMid), -- 2219
		0.5, -- 2219
		0.5, -- 2219
		"Center", -- 2219
		3.4, -- 2219
		0.84, -- 2219
		0.08 -- 2219
	) -- 2219
end -- 2197
function NarrativeRenderer.prototype.drawTowerRegistryCard(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout) -- 2229
	local cardW = 588 -- 2242
	local cardH = 382 -- 2243
	local cx = (w - cardW) * 0.5 -- 2244
	local cy = (h - cardH) * 0.5 + 10 -- 2245
	local midX = w * 0.5 -- 2246
	local midY = cy + cardH * 0.5 -- 2247
	uiDraw:drawRect( -- 2250
		Rect(0, 0, w, h), -- 2250
		Color(7, 9, 15, 174) -- 2250
	) -- 2250
	art:tryPlace( -- 2251
		"ink_frame_mask", -- 2251
		"reg_shadow", -- 2251
		midX, -- 2251
		midY - 6, -- 2251
		cardW + 58, -- 2251
		cardH + 50, -- 2251
		{ -- 2251
			color = toColor(PALETTE.voidDark), -- 2252
			opacity = 0.82, -- 2252
			layer = -1 -- 2252
		} -- 2252
	) -- 2252
	if not art:tryPlace( -- 2252
		"ink_song_paper", -- 2256
		"registry_song_paper", -- 2256
		midX, -- 2256
		midY, -- 2256
		cardW, -- 2256
		cardH, -- 2256
		{opacity = 0.98, layer = 1} -- 2256
	) then -- 2256
		uiDraw:drawRect( -- 2257
			Rect(cx, cy, cardW, cardH), -- 2257
			toColor(PALETTE.xuanPaper, 246), -- 2257
			1, -- 2257
			toColor(PALETTE.silkDim, 180) -- 2257
		) -- 2257
	end -- 2257
	fillRadialGlow( -- 2259
		uiGlow, -- 2259
		midX, -- 2259
		midY + 46, -- 2259
		240, -- 2259
		130, -- 2259
		Color(235, 224, 202, 14), -- 2259
		Color(235, 224, 202, 0), -- 2259
		14 -- 2259
	) -- 2259
	local padX = 46 -- 2262
	local padY = 36 -- 2263
	local inX = cx + padX -- 2264
	local inY = cy + padY -- 2265
	local inW = cardW - padX * 2 -- 2266
	local inH = cardH - padY * 2 -- 2267
	local redSilk = toColor(PALETTE.rouge, 118) -- 2268
	local redSilkFaint = toColor(PALETTE.rouge, 64) -- 2269
	uiInkDraw:drawRect( -- 2271
		Rect(inX, inY, inW, inH), -- 2271
		Color(0, 0, 0, 0), -- 2271
		0.9, -- 2271
		redSilk -- 2271
	) -- 2271
	uiInkDraw:drawRect( -- 2272
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 2272
		Color(0, 0, 0, 0), -- 2272
		0.55, -- 2272
		redSilkFaint -- 2272
	) -- 2272
	local headY = inY + inH - 28 -- 2275
	texts:put( -- 2276
		"md", -- 2276
		"北塔入塔登记簿 · 末页", -- 2276
		inX + 20, -- 2276
		headY, -- 2276
		toColor(PALETTE.xuanInk), -- 2276
		0, -- 2276
		0.5, -- 2276
		"Left", -- 2276
		2.4, -- 2276
		0.94, -- 2276
		0 -- 2276
	) -- 2276
	texts:put( -- 2277
		"xs", -- 2277
		"守望行记", -- 2277
		inX + inW - 20, -- 2277
		headY, -- 2277
		toColor(PALETTE.xuanInkSub), -- 2277
		1, -- 2277
		0.5, -- 2277
		"Right", -- 2277
		2, -- 2277
		0.78, -- 2277
		0 -- 2277
	) -- 2277
	uiInkDraw:drawSegment( -- 2278
		Vec2(inX + 14, headY - 22), -- 2278
		Vec2(inX + inW - 14, headY - 22), -- 2278
		0.85, -- 2278
		redSilk -- 2278
	) -- 2278
	local reunion = #p.endingLines >= 2 and p.endingLines[2] ~= "" or p.storyRoute == "soldier" -- 2281
	local row1Y = headY - 56 -- 2282
	texts:put( -- 2283
		"sm", -- 2283
		"肆拾壹   小满 · 持宁村所铜腰牌与手书 · 已入塔", -- 2283
		inX + 20, -- 2283
		row1Y, -- 2283
		toColor(PALETTE.xuanInk), -- 2283
		0, -- 2283
		0.5, -- 2283
		"Left", -- 2283
		0.8, -- 2283
		0.94, -- 2283
		0 -- 2283
	) -- 2283
	texts:put( -- 2284
		"xs", -- 2285
		reunion and "附注：兄妹并肩抵塔；怀铜腰牌、手书一纸。" or (("附注：" .. NEEDLE_NOTE_LINES[1]) .. " —— ") .. NEEDLE_NOTE_LINES[2], -- 2286
		inX + 20, -- 2287
		row1Y - 28, -- 2288
		toColor(PALETTE.xuanInkSub), -- 2289
		0, -- 2290
		0.5, -- 2291
		"Left", -- 2292
		0.6, -- 2293
		0.88, -- 2294
		0 -- 2295
	) -- 2295
	uiInkDraw:drawSegment( -- 2297
		Vec2(inX + 16, row1Y - 48), -- 2297
		Vec2(inX + inW - 16, row1Y - 48), -- 2297
		0.65, -- 2297
		redSilkFaint -- 2297
	) -- 2297
	local blankY = row1Y - 80 -- 2300
	local pulse = 0.66 + 0.34 * math.sin(self.time * 2.2) -- 2301
	if reunion then -- 2301
		texts:put( -- 2303
			"sm", -- 2303
			"肆拾贰   周戍 · 兄妹同行 · 已入塔", -- 2303
			inX + 20, -- 2303
			blankY, -- 2303
			toColor(PALETTE.xuanInk), -- 2303
			0, -- 2303
			0.5, -- 2303
			"Left", -- 2303
			0.8, -- 2303
			0.94, -- 2303
			0 -- 2303
		) -- 2303
		texts:put( -- 2304
			"xs", -- 2304
			"附注：门内断后脱身，同抵北塔值夜室。", -- 2304
			inX + 20, -- 2304
			blankY - 26, -- 2304
			toColor(PALETTE.xuanInkSub), -- 2304
			0, -- 2304
			0.5, -- 2304
			"Left", -- 2304
			0.6, -- 2304
			0.86, -- 2304
			0 -- 2304
		) -- 2304
	else -- 2304
		texts:put( -- 2306
			"sm", -- 2306
			"肆拾贰", -- 2306
			inX + 20, -- 2306
			blankY, -- 2306
			toColor(PALETTE.rouge), -- 2306
			0, -- 2306
			0.5, -- 2306
			"Left", -- 2306
			1, -- 2306
			0.92, -- 2306
			0 -- 2306
		) -- 2306
		uiInkDraw:drawSegment( -- 2307
			Vec2(inX + 94, blankY - 7), -- 2307
			Vec2(inX + inW - 116, blankY - 7), -- 2307
			0.95, -- 2307
			toColor(PALETTE.xuanInkSub, 155 * pulse) -- 2307
		) -- 2307
		texts:put( -- 2308
			"xs", -- 2308
			"（空行留待）", -- 2308
			inX + inW - 104, -- 2308
			blankY, -- 2308
			toColor(PALETTE.xuanInkSub), -- 2308
			0, -- 2308
			0.5, -- 2308
			"Left", -- 2308
			1, -- 2308
			0.82 * pulse, -- 2308
			0 -- 2308
		) -- 2308
	end -- 2308
	if p.phase == "tower-end" then -- 2308
		local signY = inY + 46 -- 2313
		texts:put( -- 2314
			"banner", -- 2314
			"向西守望", -- 2314
			midX - 18, -- 2314
			signY, -- 2314
			toColor(PALETTE.xuanInk), -- 2314
			0.5, -- 2314
			0.5, -- 2314
			"Center", -- 2314
			6.5, -- 2314
			0.92, -- 2314
			0 -- 2314
		) -- 2314
		drawLoneSeal( -- 2315
			uiInkDraw, -- 2315
			art, -- 2315
			texts, -- 2315
			"reg_lone_seal", -- 2315
			midX + 86, -- 2315
			signY, -- 2315
			22, -- 2315
			42, -- 2315
			"守", -- 2315
			"望", -- 2315
			PALETTE.sealRed, -- 2315
			PALETTE.sealText, -- 2315
			0.92, -- 2315
			4 -- 2315
		) -- 2315
		drawSilkVeil( -- 2317
			uiDraw, -- 2317
			art, -- 2317
			"reg_hint_veil", -- 2317
			midX, -- 2317
			cy - 28, -- 2317
			390, -- 2317
			32, -- 2317
			PALETTE.inkWash, -- 2317
			0.72, -- 2317
			0 -- 2317
		) -- 2317
		local rawEndHint = assistHintsEnabled and (inputMode == "kbm" and "按 E / 左键继续     ·     Esc 暂歇" or "按 E 再次启程     ·     Esc 暂歇") or "Esc 暂歇" -- 2318
		local endHint = getActiveTarget():adaptHintSentence(rawEndHint, inputMode, gamepadLayout) -- 2321
		texts:put( -- 2322
			"xs", -- 2322
			endHint, -- 2322
			midX, -- 2322
			cy - 28, -- 2322
			toColor(PALETTE.textMid), -- 2322
			0.5, -- 2322
			0.5, -- 2322
			"Center", -- 2322
			1.6, -- 2322
			0.92, -- 2322
			0.08 -- 2322
		) -- 2322
	end -- 2322
end -- 2229
function NarrativeRenderer.prototype.drawAreaBanner(self, uiDraw, uiInkDraw, art, texts, roomKey, w, h, safe) -- 2326
	if safe == nil then -- 2326
		safe = ZERO_SAFE_INSETS -- 2334
	end -- 2334
	local theme = themeOf(roomKey) -- 2336
	local t = self.bannerT / math.max(0.1, self.bannerMax) -- 2337
	local alpha = 1 -- 2338
	if t > 0.82 then -- 2338
		alpha = (1 - t) / 0.18 -- 2340
	elseif t < 0.3 then -- 2340
		alpha = t / 0.3 -- 2342
	end -- 2342
	alpha = math.max( -- 2344
		0, -- 2344
		math.min(1, alpha) -- 2344
	) -- 2344
	if alpha <= 0.02 then -- 2344
		return -- 2346
	end -- 2346
	local titleStr = self.customWatermarkTitle ~= "" and self.customWatermarkTitle or theme.titleZh -- 2349
	local subStr = self.customWatermarkSub ~= "" and self.customWatermarkSub or (theme.actCode .. " · ") .. theme.volumeTagZh -- 2350
	local rx = w - 26 - safe.right -- 2351
	local ty = h - 114 - safe.top -- 2352
	local tw = math.max( -- 2353
		visualTextWidth(titleStr, 20), -- 2353
		visualTextWidth(subStr, 14) -- 2353
	) + 34 -- 2353
	local cx = rx - tw * 0.5 + 8 -- 2354
	drawSilkVeil( -- 2356
		uiDraw, -- 2356
		art, -- 2356
		"banner_veil", -- 2356
		cx, -- 2356
		ty - 8, -- 2356
		tw + 16, -- 2356
		48, -- 2356
		PALETTE.inkWash, -- 2356
		0.62 * alpha, -- 2356
		-1 -- 2356
	) -- 2356
	drawHairline( -- 2357
		uiInkDraw, -- 2357
		art, -- 2357
		"banner_line", -- 2357
		cx, -- 2357
		ty - 10, -- 2357
		tw - 12, -- 2357
		PALETTE.silkDim, -- 2357
		0.52 * alpha, -- 2357
		false, -- 2357
		2 -- 2357
	) -- 2357
	local dotCol = (roomKey == "gate" or (string.find(titleStr, "北城门", nil, true) or 0) - 1 >= 0) and PALETTE.rouge or PALETTE.silkLine -- 2358
	drawBlossomDot( -- 2359
		uiInkDraw, -- 2359
		art, -- 2359
		"banner_mid_dot", -- 2359
		rx - tw + 22, -- 2359
		ty + 2, -- 2359
		7, -- 2359
		dotCol, -- 2359
		0.84 * alpha, -- 2359
		4 -- 2359
	) -- 2359
	texts:put( -- 2360
		"sm", -- 2360
		titleStr, -- 2360
		rx, -- 2360
		ty + 2, -- 2360
		toColor(PALETTE.textBright), -- 2360
		1, -- 2360
		0.5, -- 2360
		"Right", -- 2360
		1.4, -- 2360
		0.92 * alpha, -- 2360
		0.08 -- 2360
	) -- 2360
	texts:put( -- 2361
		"xs", -- 2361
		subStr, -- 2361
		rx, -- 2361
		ty - 20, -- 2361
		toColor(PALETTE.textMid), -- 2361
		1, -- 2361
		0.5, -- 2361
		"Right", -- 2361
		1.2, -- 2361
		0.78 * alpha, -- 2361
		0.06 -- 2361
	) -- 2361
end -- 2326
return ____exports -- 2326
