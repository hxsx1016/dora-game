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
		if #layout.subLines > 0 then -- 286
			local si = 0 -- 288
			do -- 288
				si = 0 -- 289
				while si < #layout.subLines do -- 289
					texts:put( -- 290
						"xs", -- 290
						layout.subLines[si + 1], -- 290
						layout.textX, -- 290
						layout.subYLines[si + 1], -- 290
						toColor(PALETTE.amberCore), -- 290
						0, -- 290
						0.5, -- 290
						"Left", -- 290
						0.9, -- 290
						0.94 * sa, -- 290
						0.08 -- 290
					) -- 290
					si = si + 1 -- 289
				end -- 289
			end -- 289
		else -- 289
			texts:put( -- 293
				"xs", -- 293
				layout.subText, -- 293
				layout.textX, -- 293
				layout.subY, -- 293
				toColor(PALETTE.amberCore), -- 293
				0, -- 293
				0.5, -- 293
				"Left", -- 293
				0.9, -- 293
				0.94 * sa, -- 293
				0.08 -- 293
			) -- 293
		end -- 293
	end -- 293
	local pulse = 0.55 + 0.45 * math.sin((opts.pulsePhase or opts.elapsed) * 3.8) -- 298
	drawBlossomDot( -- 299
		uiInkDraw, -- 299
		art, -- 299
		opts.slotPrefix .. "_dot", -- 299
		layout.dotX, -- 299
		layout.dotY, -- 299
		8, -- 299
		accent, -- 299
		0.8 * pulse * a, -- 299
		4 -- 299
	) -- 299
end -- 199
____exports.NarrativeRenderer = __TS__Class() -- 302
local NarrativeRenderer = ____exports.NarrativeRenderer -- 302
NarrativeRenderer.name = "NarrativeRenderer" -- 302
function NarrativeRenderer.prototype.____constructor(self) -- 302
	self.letterbox = 0 -- 304
	self.bannerT = 0 -- 306
	self.bannerMax = 2.8 -- 307
	self.wipeT = 0 -- 309
	self.lastRoomKey = "" -- 310
	self.time = 0 -- 311
	self.activeLineT = 0 -- 315
	self.activeLineElapsed = 0 -- 316
	self.activeLineSeq = 0 -- 317
	self.lastCuedSeq = 0 -- 318
	self.queuedLines = {} -- 319
	self.triggeredBeats = {} -- 320
	self.lastS2BoardOpen = false -- 321
	self.lastC1LatchRaised = false -- 322
	self.lastCartDocked = false -- 323
	self.lastEscortCalming = false -- 324
	self.lastFlashSeen = "" -- 325
	self.gateHoldCleared = false -- 326
	self.lastGatepathCarry = false -- 327
	self.lastProloguePhase = "" -- 328
	self.isCarryOverLine = false -- 330
	self.notePeekT = 0 -- 332
	self.lastRenderMode = "none" -- 334
	self.lastBubbleX = 0 -- 335
	self.lastBubbleY = 0 -- 336
	self.muteCaption = "" -- 338
	self.muteCaptionT = 0 -- 339
	self.lastGuideText = "" -- 341
	self.guideChangeT = 0 -- 342
	self.lastActorRole = "" -- 343
	self.roleSwitchT = 0 -- 344
	self.recentShotT = 0 -- 346
	self.lastStoryDialogCueKey = "" -- 348
	self.customWatermarkTitle = "" -- 351
	self.customWatermarkSub = "" -- 352
	self.towerDeskTalkFinished = false -- 354
end -- 302
function NarrativeRenderer.prototype.showZoneWatermark(self, titleZh, subZh) -- 356
	if subZh == nil then -- 356
		subZh = "" -- 356
	end -- 356
	if titleZh == "" or titleZh == self.customWatermarkTitle then -- 356
		return -- 358
	end -- 358
	self.customWatermarkTitle = titleZh -- 360
	self.customWatermarkSub = subZh -- 361
	self.bannerT = 2.4 -- 362
	self.bannerMax = 2.4 -- 363
end -- 356
function NarrativeRenderer.prototype.isCombatHot(self, p) -- 366
	if self.recentShotT > 0 then -- 366
		return true -- 368
	end -- 368
	local i = 0 -- 370
	do -- 370
		i = 0 -- 371
		while i < #p.enemies do -- 371
			local e = p.enemies[i + 1] -- 372
			if e.alive and (e.warnT > 0 or e.swingT ~= nil and e.swingT > 0) then -- 372
				return true -- 374
			end -- 374
			i = i + 1 -- 371
		end -- 371
	end -- 371
	return false -- 377
end -- 366
function NarrativeRenderer.prototype.onEnterRoom(self, roomKey, preserveCarryOver) -- 380
	if preserveCarryOver == nil then -- 380
		preserveCarryOver = false -- 380
	end -- 380
	local canCarry = preserveCarryOver and self.activeLine ~= nil and self.activeLine.id ~= "D23" and self.activeLineT > 0.25 and self.activeLineElapsed > 0.12 and roomKey ~= "gate" and roomKey ~= "tower" and roomKey ~= "museum" and roomKey ~= "prologue" -- 381
	self.lastRoomKey = roomKey -- 390
	self.bannerT = self.bannerMax -- 391
	self.wipeT = 1 -- 392
	if canCarry and self.activeLine ~= nil then -- 392
		self.activeLineT = math.min(self.activeLineT, 2.2) -- 394
		self.isCarryOverLine = true -- 395
	else -- 395
		self.activeLine = nil -- 397
		self.activeLineT = 0 -- 398
		self.activeLineElapsed = 0 -- 399
		self.isCarryOverLine = false -- 400
	end -- 400
	self.queuedLines = {} -- 402
	self.triggeredBeats = {} -- 403
	self.lastS2BoardOpen = false -- 404
	self.lastC1LatchRaised = false -- 405
	self.lastCartDocked = false -- 406
	self.lastEscortCalming = false -- 407
	self.lastFlashSeen = "" -- 408
	self.gateHoldCleared = false -- 409
	self.lastGatepathCarry = false -- 410
	self.lastProloguePhase = "" -- 411
	self.notePeekT = 0 -- 412
	self.lastRenderMode = "none" -- 413
	self.muteCaption = "" -- 414
	self.muteCaptionT = 0 -- 415
	self.lastGuideText = "" -- 416
	self.guideChangeT = 0 -- 417
	self.lastActorRole = "" -- 418
	self.roleSwitchT = 0 -- 419
	self.recentShotT = 0 -- 420
	self.lastStoryDialogCueKey = "" -- 421
	self.storyDialogLine = nil -- 422
	self.customWatermarkTitle = "" -- 423
	self.customWatermarkSub = "" -- 424
	self.bannerMax = 2.4 -- 425
	self.bannerT = 2.4 -- 426
	self.towerDeskTalkFinished = false -- 427
end -- 380
function NarrativeRenderer.prototype.setActiveLine(self, line) -- 430
	self.activeLine = line -- 431
	self.activeLineT = line ~= nil and line.duration or 0 -- 432
	self.activeLineElapsed = 0 -- 433
	self.isCarryOverLine = false -- 434
	if line ~= nil then -- 434
		self.activeLineSeq = self.activeLineSeq + 1 -- 436
	end -- 436
end -- 430
function NarrativeRenderer.prototype.getActiveDialogue(self) -- 441
	local line = self.storyDialogLine or self.activeLine -- 442
	return { -- 443
		id = line ~= nil and line.id or "", -- 444
		who = line ~= nil and line.who or "", -- 445
		text = line ~= nil and line.text or "", -- 446
		muteCaption = self.muteCaptionT > 0 and self.muteCaption or "", -- 447
		tier = line ~= nil and dialogueTierOf(line) or "", -- 448
		speaker = line ~= nil and speakerIdOf(line) or "" -- 449
	} -- 449
end -- 441
function NarrativeRenderer.prototype.getPresentationDebug(self) -- 454
	return { -- 455
		renderMode = self.lastRenderMode, -- 456
		bubbleX = self.lastBubbleX, -- 457
		bubbleY = self.lastBubbleY, -- 458
		notePeekT = self.notePeekT, -- 459
		isCarryOver = self.isCarryOverLine -- 460
	} -- 460
end -- 454
function NarrativeRenderer.prototype.triggerOnce(self, beatKey, lineIds, replaceCurrent) -- 464
	if replaceCurrent == nil then -- 464
		replaceCurrent = false -- 464
	end -- 464
	if self.triggeredBeats[beatKey] then -- 464
		return false -- 466
	end -- 466
	self.triggeredBeats[beatKey] = true -- 468
	if replaceCurrent or self.isCarryOverLine then -- 468
		self:setActiveLine(nil) -- 470
		self.queuedLines = {} -- 471
	end -- 471
	local i = 0 -- 473
	do -- 473
		i = 0 -- 474
		while i < #lineIds do -- 474
			local d = dialogueById(lineIds[i + 1]) -- 475
			if d ~= nil then -- 475
				if self.activeLine == nil then -- 475
					self:setActiveLine(d) -- 478
				else -- 478
					local ____self_queuedLines_0 = self.queuedLines -- 478
					____self_queuedLines_0[#____self_queuedLines_0 + 1] = d -- 480
				end -- 480
			end -- 480
			i = i + 1 -- 474
		end -- 474
	end -- 474
	return true -- 484
end -- 464
function NarrativeRenderer.prototype.showMuteCaption(self, key, duration) -- 487
	if duration == nil then -- 487
		duration = 1.9 -- 487
	end -- 487
	local txt = MUTE_SFX_CAPTIONS[key] -- 488
	if txt ~= nil and txt ~= "" then -- 488
		self.muteCaption = txt -- 490
		self.muteCaptionT = duration -- 491
	end -- 491
end -- 487
function NarrativeRenderer.prototype.stepScriptedBeats(self, p, events, interactPressed, audio) -- 495
	if interactPressed == nil then -- 495
		interactPressed = false -- 495
	end -- 495
	local key = p.room.key -- 496
	local ox = p.ox -- 497
	local px = p.player.x -- 498
	if events ~= nil then -- 498
		if events.knockPulse then -- 498
			self:showMuteCaption("knockTwo", 1.8) -- 503
		end -- 503
		if events.cartJustDocked then -- 503
			self:showMuteCaption("cartDock", 2) -- 506
		end -- 506
		if events.bottleLanded then -- 506
			local isBasin = (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 -- 509
			self:showMuteCaption(isBasin and "basinRing" or "brickClink", 2) -- 510
		end -- 510
		local ei = 0 -- 512
		do -- 512
			ei = 0 -- 513
			while ei < #events.rawEvents do -- 513
				local ev = events.rawEvents[ei + 1] -- 514
				if ev.name == "storyBeat" and ev.data.beat == "tower_door" then -- 514
					self:showMuteCaption("knockReply", 2) -- 516
				end -- 516
				ei = ei + 1 -- 513
			end -- 513
		end -- 513
	end -- 513
	if p.flash ~= "" and p.flash ~= self.lastFlashSeen then -- 513
		self.lastFlashSeen = p.flash -- 521
		if (string.find(p.flash, "枯枝", nil, true) or 0) - 1 >= 0 then -- 521
			self:showMuteCaption("twigSnap", 1.8) -- 523
		elseif (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 then -- 523
			self:showMuteCaption("basinRing", 1.8) -- 525
		elseif (string.find(p.flash, "砖", nil, true) or 0) - 1 >= 0 and key == "village" then -- 525
			self:showMuteCaption("brickClink", 1.8) -- 527
		end -- 527
	end -- 527
	local calmingNow = p.escort.state == "calming" -- 532
	if calmingNow and not self.lastEscortCalming then -- 532
		self:showMuteCaption("knockTwo", 2) -- 534
		self.triggeredBeats.calming_d04 = false -- 535
		self:triggerOnce("calming_d04", {"D04"}, true) -- 536
	end -- 536
	self.lastEscortCalming = calmingNow -- 538
	if key == "city_night" then -- 538
		if (string.find(p.phase, "prologue-", nil, true) or 0) - 1 == 0 then -- 538
			if p.phase == "prologue-wake" then -- 538
				if p.introTick < 120 then -- 538
					self:triggerOnce("p0_wake_father", {"D30"}, true) -- 544
				else -- 544
					self:triggerOnce("p0_wake_mother", {"D31"}, true) -- 545
				end -- 545
			elseif p.phase == "prologue-shadow" then -- 545
				if p.introTick < 90 then -- 545
					self:triggerOnce("p0_shadow_call", {"D32"}, true) -- 547
				else -- 547
					self:triggerOnce("p0_shadow_raider", {"D33"}, true) -- 548
				end -- 548
			elseif p.phase == "prologue-escape" then -- 548
				self:triggerOnce("p0_shadow_raider", {"D33"}) -- 550
				self:triggerOnce("p0_escape_cry", {"D34"}) -- 551
			elseif p.phase == "prologue-hide" then -- 551
				self.queuedLines = {} -- 553
				if self.activeLine ~= nil and self.activeLine.id ~= "D34" then -- 553
					self:setActiveLine(nil) -- 555
				elseif self.activeLine ~= nil and self.activeLineT > 0.65 then -- 555
					self.activeLineT = 0.65 -- 557
				end -- 557
			elseif p.phase == "prologue-wait" then -- 557
				self:triggerOnce("p1_call", {"D35", "D36"}, true) -- 560
			elseif p.phase == "prologue-give" then -- 560
				self:triggerOnce("p2_give", {"D01"}, true) -- 562
			elseif p.phase == "prologue-follow" then -- 562
				if interactPressed and px <= ox + 175 and math.abs(p.player.y) < 20 then -- 562
					self:triggerOnce("opt_pinwheel", {"OPT_PINWHEEL"}, true) -- 565
				end -- 565
			end -- 565
			return -- 568
		end -- 568
		if p.phase == "city-explore" then -- 568
			if px >= 660 and px < 940 then -- 568
				self:showZoneWatermark("周家后院 · 院门", "第壹幕 · 出院入市") -- 572
				self:triggerOnce("cn_out_yard", {"CITY_OUT_01"}) -- 573
				if interactPressed and px >= 700 and px <= 800 and math.abs(p.player.y) < 20 then -- 573
					self:triggerOnce("p3_well", {"D21", "D22"}, true) -- 575
				end -- 575
			elseif px >= 940 and px < 2740 then -- 575
				self:showZoneWatermark("城西集市 · 布行", "第壹幕 · 避战穿城") -- 578
				if px >= 1180 and px < 1460 then -- 578
					self:triggerOnce("cn_s1_standoff", {"D23", "D24"}) -- 580
				end -- 580
				local boardOpen = false -- 582
				local bi = 0 -- 583
				do -- 583
					bi = 0 -- 584
					while bi < #p.boxes do -- 584
						if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then -- 584
							boardOpen = true -- 586
							break -- 587
						end -- 587
						bi = bi + 1 -- 584
					end -- 584
				end -- 584
				if not boardOpen and px >= 1780 and px <= 1980 then -- 584
					self:triggerOnce("cn_s2_hint", {"D05"}) -- 591
				end -- 591
				if boardOpen and not self.lastS2BoardOpen then -- 591
					self:showMuteCaption("boardDrop", 2) -- 594
					self:triggerOnce("cn_s2_drop", {"D42"}, true) -- 595
				end -- 595
				self.lastS2BoardOpen = boardOpen -- 597
				if px >= 2340 then -- 597
					self:triggerOnce("cn_s1_after", {"D40", "D41"}) -- 599
				end -- 599
				if boardOpen and interactPressed and px >= 1910 and px <= 2040 and math.abs(p.player.y) < 20 then -- 599
					self:triggerOnce("opt_shadowdisc", {"OPT_SHADOWDISC"}, true) -- 602
				end -- 602
				if interactPressed and px >= 2360 and px <= 2520 and math.abs(p.player.y) < 20 then -- 602
					self:triggerOnce("opt_needlebox", {"OPT_NEEDLEBOX"}, true) -- 605
				end -- 605
			elseif px >= 2740 and px < 3880 then -- 605
				self:showZoneWatermark("石牌楼 · 候检院", "第壹幕 · 潜入粮棚") -- 608
				if px >= 2960 and px < 3420 then -- 608
					self:triggerOnce("cn_c1_enter", {"C1A", "C1B"}) -- 610
				end -- 610
				local latchRaised = p.run.c1Latch == true -- 612
				if latchRaised and not self.lastC1LatchRaised then -- 612
					self:showMuteCaption("latchOpen", 2) -- 614
					self:triggerOnce("cn_c1_latch", {"C1C"}, true) -- 615
				end -- 615
				self.lastC1LatchRaised = latchRaised -- 617
			elseif px >= 3880 and px < 5340 then -- 617
				self:showZoneWatermark("军粮棚 · 暗道", "第壹幕 · 推车抬闩") -- 619
				if not p.cartDocked and px >= 4400 then -- 619
					self:triggerOnce("cn_c2_groove", {"D07", "D43"}) -- 621
				end -- 621
				if p.cartDocked and not self.lastCartDocked then -- 621
					self:showMuteCaption("latchOpen", 2) -- 624
					self:triggerOnce("cn_c2_docked", {"D08"}, true) -- 625
				end -- 625
				self.lastCartDocked = p.cartDocked -- 627
			else -- 627
				self:showZoneWatermark("北城门 · 死守突围", "第壹幕终 · 双线分岔") -- 629
			end -- 629
			return -- 631
		end -- 631
		if (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 631
			self:showZoneWatermark("北城门 · 死守突围", "第壹幕终 · 双线分岔") -- 634
			if p.phase == "gate-idle" then -- 634
				self.gateHoldCleared = false -- 636
				self:triggerOnce("g1_winch", {"D59", "D60"}) -- 637
			elseif p.phase == "gate-hold" then -- 637
				if not self.gateHoldCleared then -- 637
					self.gateHoldCleared = true -- 640
					self:setActiveLine(nil) -- 641
					self.queuedLines = {} -- 642
				end -- 642
				if p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp then -- 642
					self:triggerOnce("g2_wound", {"GATE_WOUND", "GATE_WOUND_XM", "GATE_WOUND_ZS"}, true) -- 645
				end -- 645
			elseif p.phase == "gate-send" then -- 645
				local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 648
				self:triggerOnce("g3_farewell", gateWounded and ({"D10", "GATE_SEND_CHILD_XM", "GATE_SEND_CHILD_ZS"}) or ({"D10", "D45"}), true) -- 649
			elseif p.phase == "gate-farewell" or p.phase == "gate-count" then -- 649
				if self.activeLine ~= nil then -- 649
					self:setActiveLine(nil) -- 656
					self.queuedLines = {} -- 657
				end -- 657
			elseif p.phase == "gate-wait" then -- 657
				self:triggerOnce("g4_reunion_call", {"D48", "D49"}, true) -- 660
			elseif p.phase == "gate-hand" then -- 660
				if self.activeLine ~= nil then -- 660
					self:setActiveLine(nil) -- 663
					self.queuedLines = {} -- 664
				end -- 664
			end -- 664
			return -- 667
		end -- 667
	end -- 667
	if key == "north_road" then -- 667
		if px < 1900 then -- 667
			self:showZoneWatermark("城外残坊 · 北山道", "第贰幕 · 背负突围") -- 673
			self:triggerOnce("nr_start", {"G06A", "G06B"}) -- 674
			if p.carryOn and not self.lastGatepathCarry then -- 674
				self:triggerOnce("nr_carry", {"G06C", "D51"}, true) -- 676
			end -- 676
			self.lastGatepathCarry = p.carryOn -- 678
		elseif px < 3500 then -- 678
			self:showZoneWatermark("山腰避风棚 · 改制工台", "第贰幕 · 歇脚备械") -- 680
			if px >= 2460 and px <= 2780 then -- 680
				self:triggerOnce("nr_bench_hint", {"E3A", "E3B"}) -- 682
			end -- 682
			if events ~= nil and events.benchCrafted then -- 682
				local lineId = p.run.story.craftedWeapon == "lantern_gun" and "E3C_LANTERN" or "E3C" -- 685
				self:triggerOnce("nr_bench_crafted", {lineId}, true) -- 686
			end -- 686
		else -- 686
			self:showZoneWatermark("危崖破晓 · 赴北塔", "第贰幕终 · 最后冲刺") -- 689
			if px >= 3800 and px <= 4300 then -- 689
				self:triggerOnce("nr_cliff", {"E4A", "E4B"}) -- 691
			elseif px >= 4800 then -- 691
				self:triggerOnce("nr_dawn", {"E5A", "E5B"}) -- 693
			end -- 693
		end -- 693
		return -- 696
	end -- 696
	if key == "prologue" then -- 696
		if p.phase == "prologue-wake" then -- 696
			if p.introTick < 120 then -- 696
				self:triggerOnce("p0_wake_father", {"D30"}, true) -- 702
			else -- 702
				self:triggerOnce("p0_wake_mother", {"D31"}, true) -- 704
			end -- 704
		elseif p.phase == "prologue-shadow" then -- 704
			if p.introTick < 90 then -- 704
				self:triggerOnce("p0_shadow_call", {"D32"}, true) -- 708
			else -- 708
				self:triggerOnce("p0_shadow_raider", {"D33"}, true) -- 710
			end -- 710
		elseif p.phase == "prologue-escape" then -- 710
			self:triggerOnce("p0_shadow_raider", {"D33"}) -- 713
			self:triggerOnce("p0_escape_cry", {"D34"}) -- 714
		elseif p.phase == "prologue-hide" then -- 714
			self.queuedLines = {} -- 717
			if self.activeLine ~= nil and self.activeLine.id ~= "D34" then -- 717
				self:setActiveLine(nil) -- 719
			elseif self.activeLine ~= nil and self.activeLineT > 0.65 then -- 719
				self.activeLineT = 0.65 -- 721
			end -- 721
		elseif p.phase == "prologue-wait" then -- 721
			self:triggerOnce("p1_call", {"D35", "D36"}, true) -- 724
		elseif p.phase == "prologue-give" then -- 724
			self:triggerOnce("p2_give", {"D01", "D02", "D03"}, true) -- 727
		elseif p.phase == "prologue-follow" then -- 727
			if interactPressed and px >= ox + 420 and px <= ox + 560 and math.abs(p.player.y) < 20 then -- 727
				self:triggerOnce("p3_well", {"D21", "D22"}, true) -- 731
			end -- 731
			if interactPressed and px <= ox + 175 and math.abs(p.player.y) < 20 then -- 731
				if self:triggerOnce("opt_pinwheel", {"OPT_PINWHEEL"}, true) then -- 731
					if audio ~= nil then -- 731
						audio:playDiscoveryCue( -- 736
							"opt_pinwheel", -- 736
							"assets/audio/discover/opt_pinwheel.ogg", -- 736
							0.82, -- 736
							audio:panForWorldX(px) -- 736
						) -- 736
					end -- 736
				end -- 736
			end -- 736
		end -- 736
		return -- 740
	end -- 740
	if key == "s1-crossroad" then -- 740
		if px < ox + 260 then -- 740
			self:triggerOnce("s1_standoff", {"D23", "D24"}) -- 745
		elseif px >= ox + 380 and self.activeLine ~= nil and self.activeLine.id == "D23" then -- 745
			self:setActiveLine(nil) -- 748
			self.queuedLines = {} -- 749
		end -- 749
		if px >= ox + 920 then -- 749
			self:triggerOnce("s1_after_fight", {"D40", "D41"}) -- 752
		end -- 752
		return -- 754
	end -- 754
	if key == "s2-drygoods" then -- 754
		local boardOpen = false -- 758
		local bi = 0 -- 759
		do -- 759
			bi = 0 -- 760
			while bi < #p.boxes do -- 760
				if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then -- 760
					boardOpen = true -- 762
					break -- 763
				end -- 763
				bi = bi + 1 -- 760
			end -- 760
		end -- 760
		if not boardOpen and px >= ox + 290 and px <= ox + 520 then -- 760
			self:triggerOnce("s2_hint_board", {"D05"}) -- 767
		end -- 767
		if boardOpen and not self.lastS2BoardOpen then -- 767
			self:showMuteCaption("boardDrop", 2) -- 770
			self:triggerOnce("s2_board_drop", {"D42"}, true) -- 771
		end -- 771
		if boardOpen and interactPressed and px >= ox + 470 and px <= ox + 640 and math.abs(p.player.y) < 20 then -- 771
			if self:triggerOnce("opt_shadowdisc", {"OPT_SHADOWDISC"}, true) then -- 771
				if audio ~= nil then -- 771
					audio:playDiscoveryCue( -- 776
						"opt_shadowdisc", -- 776
						"assets/audio/discover/opt_shadowdisc.ogg", -- 776
						0.82, -- 776
						audio:panForWorldX(px) -- 776
					) -- 776
				end -- 776
			end -- 776
		end -- 776
		if interactPressed and px >= ox + 1280 and px <= ox + 1440 and math.abs(p.player.y) < 20 then -- 776
			if self:triggerOnce("opt_needlebox", {"OPT_NEEDLEBOX"}, true) then -- 776
				if audio ~= nil then -- 776
					audio:playDiscoveryCue( -- 782
						"opt_needlebox", -- 782
						"assets/audio/discover/opt_needlebox.ogg", -- 782
						0.84, -- 782
						audio:panForWorldX(px) -- 782
					) -- 782
				end -- 782
			end -- 782
		end -- 782
		self.lastS2BoardOpen = boardOpen -- 785
		return -- 786
	end -- 786
	if key == "s3-archway" then -- 786
		if px >= ox + 660 and p.partner.alive and math.abs(p.partner.x - px) <= 150 then -- 786
			self:triggerOnce("s3_rejoin", {"D06"}) -- 791
		end -- 791
		return -- 793
	end -- 793
	if key == "c1-yard" then -- 793
		if px >= ox + 220 and px <= ox + 640 then -- 793
			self:triggerOnce("c1_enter", {"C1A", "C1B"}) -- 798
		end -- 798
		local latchRaised = p.run.c1Latch == true -- 800
		if latchRaised and not self.lastC1LatchRaised then -- 800
			self:showMuteCaption("latchOpen", 2) -- 802
			self:triggerOnce("c1_latch", {"C1C"}, true) -- 803
		end -- 803
		self.lastC1LatchRaised = latchRaised -- 805
		return -- 806
	end -- 806
	if key == "c2-granary" then -- 806
		if not p.cartDocked and px >= ox + 260 then -- 806
			self:triggerOnce("c2_groove", {"D07", "D43"}) -- 811
		end -- 811
		if p.cartDocked and not self.lastCartDocked then -- 811
			self:showMuteCaption("latchOpen", 2) -- 814
			self:triggerOnce("c2_docked", {"D08"}, true) -- 815
		end -- 815
		self.lastCartDocked = p.cartDocked -- 817
		return -- 818
	end -- 818
	if key == "gate" then -- 818
		if p.phase == "gate-idle" then -- 818
			self.gateHoldCleared = false -- 823
			self:triggerOnce("g1_winch", {"D59", "D60"}) -- 825
		elseif p.phase == "gate-hold" then -- 825
			if not self.gateHoldCleared then -- 825
				self.gateHoldCleared = true -- 829
				self:setActiveLine(nil) -- 830
				self.queuedLines = {} -- 831
			end -- 831
			if p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp then -- 831
				self:triggerOnce("g2_wound", {"GATE_WOUND", "GATE_WOUND_XM", "GATE_WOUND_ZS"}, true) -- 834
			end -- 834
		elseif p.phase == "gate-send" then -- 834
			local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 838
			self:triggerOnce("g3_farewell", gateWounded and ({"D10", "GATE_SEND_CHILD_XM", "GATE_SEND_CHILD_ZS"}) or ({"D10", "D45"}), true) -- 839
		elseif p.phase == "gate-farewell" or p.phase == "gate-count" then -- 839
			if self.activeLine ~= nil then -- 839
				self:setActiveLine(nil) -- 847
				self.queuedLines = {} -- 848
			end -- 848
		elseif p.phase == "gate-wait" then -- 848
			self:triggerOnce("g4_reunion_call", {"D48", "D49"}, true) -- 851
		elseif p.phase == "gate-hand" then -- 851
			if self.activeLine ~= nil then -- 851
				self:setActiveLine(nil) -- 854
				self.queuedLines = {} -- 855
			end -- 855
		end -- 855
		return -- 858
	end -- 858
	if key == "gatepath" then -- 858
		self:triggerOnce("g06_north", {"G06A", "G06B"}) -- 862
		local carryingNow = p.phase == "gatepath-carry" or p.carryOn -- 863
		if carryingNow and not self.lastGatepathCarry then -- 863
			self:triggerOnce("g06_carry", {"G06C", "D51", "D52"}, true) -- 865
		end -- 865
		self.lastGatepathCarry = carryingNow -- 867
		return -- 868
	end -- 868
	if key == "escort1" then -- 868
		if px >= ox + 170 and px <= ox + 460 then -- 868
			self:triggerOnce("e1_start", {"E1A", "E1B"}) -- 874
		end -- 874
		return -- 876
	end -- 876
	if key == "escort2" then -- 876
		if px >= ox + 220 and px <= ox + 520 then -- 876
			self:triggerOnce("e2_granary", {"E2A", "E2B"}) -- 881
		end -- 881
		return -- 883
	end -- 883
	if key == "escort3" then -- 883
		if px >= ox + 440 and px <= ox + 710 then -- 883
			self:triggerOnce("e3_bench_rest", {"E3A", "E3B"}) -- 888
		end -- 888
		if events ~= nil and events.benchCrafted then -- 888
			local lineId = p.run.story.craftedWeapon == "lantern_gun" and "E3C_LANTERN" or "E3C" -- 891
			self:triggerOnce("e3_bench_crafted", {lineId}, true) -- 892
		end -- 892
		return -- 894
	end -- 894
	if key == "escort4" then -- 894
		if px >= ox + 190 and px <= ox + 460 then -- 894
			self:triggerOnce("e4_cliff", {"E4A", "E4B"}) -- 899
		end -- 899
		return -- 901
	end -- 901
	if key == "escort5" then -- 901
		if px >= ox + 180 and px <= ox + 420 then -- 901
			self:triggerOnce("e5_dawn", {"E5A", "E5B"}) -- 906
		end -- 906
		return -- 908
	end -- 908
	if key == "outside" then -- 908
		if not p.cartDocked and px >= ox + 170 and px <= ox + 280 then -- 908
			self:triggerOnce("o1_gate_silent", {"O1_GATE_SILENT"}) -- 914
		end -- 914
		local redClothBeat = events ~= nil and __TS__ArraySome( -- 916
			events.storyBeats, -- 916
			function(____, b) return b.beat == "red_cart_memory" end -- 916
		) -- 916
		if redClothBeat then -- 916
			self:triggerOnce("o2_red_cloth", {"O2_RED_CLOTH"}, true) -- 918
		end -- 918
		if px >= ox + 760 and px <= ox + 1020 then -- 918
			self:triggerOnce("o3_salt_wind", {"O3_WIND"}) -- 921
		end -- 921
		if interactPressed and px >= ox + 830 and px <= ox + 950 and math.abs(p.player.y) < 20 then -- 921
			if self:triggerOnce("opt_shell", {"OPT_SHELL"}, true) then -- 921
				if audio ~= nil then -- 921
					audio:playDiscoveryCue( -- 925
						"opt_shell", -- 925
						"assets/audio/discover/opt_shell_chime.ogg", -- 925
						0.86, -- 925
						audio:panForWorldX(px) -- 925
					) -- 925
				end -- 925
			end -- 925
		end -- 925
		return -- 928
	end -- 928
	if key == "village" then -- 928
		if not p.passed and px >= ox + 170 and px <= ox + 420 then -- 928
			self:triggerOnce("v1_scav_motives", {"V1_SCAV"}) -- 934
		end -- 934
		if not p.passed and p.player.crouch and px >= ox + 296 and px <= ox + 420 then -- 934
			if not self.triggeredBeats.v2_undertable_fear then -- 934
				self:showMuteCaption("knockTwo", 1.8) -- 939
			end -- 939
			self:triggerOnce("v2_undertable_fear", {"V2_UNDERTABLE"}) -- 941
		end -- 941
		if p.passed and px >= ox + 550 and px <= ox + 690 then -- 941
			self:triggerOnce("v3_grate_ask", {"D27", "D28", "D29", "V3_DENIAL"}, true) -- 945
		end -- 945
		return -- 947
	end -- 947
	if key == "forest" then -- 947
		if px >= ox + 680 and px <= ox + 1080 then -- 947
			self:triggerOnce("f2_forest_lonely", {"F2_LONELY"}) -- 953
		end -- 953
		local waterBeat = events ~= nil and __TS__ArraySome( -- 956
			events.storyBeats, -- 956
			function(____, b) return b.beat == "water_lantern" end -- 956
		) -- 956
		if waterBeat or px >= ox + 1190 then -- 956
			self:triggerOnce("f4_creek_lamp", {"F4_CREEK"}) -- 958
		end -- 958
		if interactPressed and px >= ox + 300 and px <= ox + 400 and p.player.crouch then -- 958
			if self:triggerOnce("opt_hollow", {"OPT_HOLLOW"}, true) then -- 958
				if audio ~= nil then -- 958
					audio:playDiscoveryCue( -- 962
						"opt_hollow", -- 962
						"assets/audio/discover/opt_hollow_leaves.ogg", -- 962
						0.82, -- 962
						audio:panForWorldX(px) -- 962
					) -- 962
				end -- 962
			end -- 962
		end -- 962
		return -- 965
	end -- 965
	if key == "tower" then -- 965
		if p.phase == "tower-wait" and interactPressed and px >= ox + 300 and px <= ox + 385 then -- 965
			if self:triggerOnce("opt_lantern", {"OPT_LANTERN"}, true) then -- 965
				if audio ~= nil then -- 965
					audio:playDiscoveryCue( -- 972
						"opt_lantern", -- 972
						"assets/audio/discover/opt_lantern_steady.ogg", -- 972
						0.84, -- 972
						audio:panForWorldX(px) -- 972
					) -- 972
				end -- 972
			end -- 972
		elseif p.phase == "tower-enter" then -- 972
			self:triggerOnce("t2_knock", {"D14", "D15"}, true) -- 976
		elseif p.phase == "tower-desk" then -- 976
			if p.storyRoute == "soldier" then -- 976
				self:triggerOnce("t3_soldier_talk", { -- 979
					"D53", -- 979
					"D54", -- 979
					"D16", -- 979
					"D17", -- 979
					"D63", -- 979
					"D64" -- 979
				}) -- 979
			else -- 979
				self:triggerOnce("t3_child_talk", {"D16", "D17", "D63", "D64"}) -- 982
			end -- 982
		elseif p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 then -- 982
			self:triggerOnce("t3_reunion_end", {"D55", "D56", "D65"}, true) -- 986
		end -- 986
	end -- 986
end -- 495
function NarrativeRenderer.prototype.speakerWorldX(self, p, line) -- 991
	local sp = speakerIdOf(line) -- 992
	if sp == "zhoushu" then -- 992
		if not p.childMode then -- 992
			return p.player.x -- 994
		end -- 994
		return p.partner.alive and p.partner.x or nil -- 995
	end -- 995
	if sp == "xiaoman" then -- 995
		if p.childMode then -- 995
			return p.player.x -- 998
		end -- 998
		if p.carryOn then -- 998
			return p.player.x -- 999
		end -- 999
		return p.partner.alive and p.partner.x or p.player.x -- 1000
	end -- 1000
	if sp == "raider" then -- 1000
		local bestX -- 1003
		local bestDist = 1000000000 -- 1004
		local i = 0 -- 1005
		do -- 1005
			i = 0 -- 1006
			while i < #p.enemies do -- 1006
				local e = p.enemies[i + 1] -- 1007
				if e.alive then -- 1007
					local d = math.abs(e.x - p.player.x) -- 1009
					if d < bestDist then -- 1009
						bestDist = d -- 1011
						bestX = e.x -- 1012
					end -- 1012
				end -- 1012
				i = i + 1 -- 1006
			end -- 1006
		end -- 1006
		return bestX -- 1016
	end -- 1016
	if sp == "scavenger" then -- 1016
		return p.scavX > 0 and p.scavX or p.ox + 520 -- 1019
	end -- 1019
	if sp == "guard" then -- 1019
		return p.ox + 600 -- 1022
	end -- 1022
	return nil -- 1024
end -- 991
function NarrativeRenderer.prototype.update(self, dt, p, events, interactPressed, audio) -- 1027
	if interactPressed == nil then -- 1027
		interactPressed = false -- 1027
	end -- 1027
	self.time = self.time + dt -- 1028
	if self.lastRoomKey ~= p.room.key then -- 1028
		self:onEnterRoom(p.room.key) -- 1030
	end -- 1030
	if self.muteCaptionT > 0 then -- 1030
		self.muteCaptionT = math.max(0, self.muteCaptionT - dt) -- 1033
	end -- 1033
	if events ~= nil and (events.shotFired or events.playerHit) then -- 1033
		self.recentShotT = 1.6 -- 1036
	elseif self.recentShotT > 0 then -- 1036
		self.recentShotT = math.max(0, self.recentShotT - dt) -- 1038
	end -- 1038
	if p:isStoryDialogActive() then -- 1038
		local curId = p:getCurrentStoryDialogId() -- 1043
		local d = dialogueById(curId) -- 1044
		self.storyDialogLine = d -- 1045
		local cueTag = (((p.storyDialogKey .. "#") .. tostring(p.storyDialogIdx)) .. ":") .. curId -- 1046
		if audio ~= nil and cueTag ~= self.lastStoryDialogCueKey then -- 1046
			self.lastStoryDialogCueKey = cueTag -- 1048
			if d ~= nil and d.voiced ~= true then -- 1048
				audio:playDialogueCue( -- 1050
					speakerIdOf(d), -- 1050
					self:speakerWorldX(p, d), -- 1050
					d.urgent == true -- 1050
				) -- 1050
			end -- 1050
		end -- 1050
		local target = 0.65 -- 1053
		self.letterbox = self.letterbox + (target - self.letterbox) * math.min(1, dt * 5) -- 1054
		if self.bannerT > 0 then -- 1054
			self.bannerT = math.max(0, self.bannerT - dt) -- 1056
		end -- 1056
		if self.wipeT > 0 then -- 1056
			self.wipeT = math.max(0, self.wipeT - dt * 2.4) -- 1059
		end -- 1059
		return -- 1061
	end -- 1061
	self.lastStoryDialogCueKey = "" -- 1063
	self.storyDialogLine = nil -- 1064
	local hadActiveLine = self.activeLine ~= nil -- 1066
	if self.activeLine ~= nil then -- 1066
		local holdBark = dialogueTierOf(self.activeLine) == "bark" and self.activeLine.urgent ~= true and self:isCombatHot(p) -- 1068
		if not holdBark then -- 1068
			self.activeLineElapsed = self.activeLineElapsed + dt -- 1072
			self.activeLineT = self.activeLineT - dt -- 1073
			if self.activeLineT <= 0 then -- 1073
				local next = table.remove(self.queuedLines, 1) -- 1075
				self:setActiveLine(next) -- 1076
			end -- 1076
		end -- 1076
	end -- 1076
	self:stepScriptedBeats(p, events, interactPressed, audio) -- 1080
	if p.room.key == "tower" and p.phase == "tower-desk" and not p.towerHanded then -- 1080
		local deskTalkStarted = self.triggeredBeats.t3_child_talk == true or self.triggeredBeats.t3_soldier_talk == true -- 1084
		if deskTalkStarted and hadActiveLine and self.activeLine == nil and #self.queuedLines == 0 and not self.towerDeskTalkFinished then -- 1084
			self.towerDeskTalkFinished = true -- 1086
			self.guideChangeT = 0.45 -- 1087
		end -- 1087
	else -- 1087
		self.towerDeskTalkFinished = false -- 1090
	end -- 1090
	if audio ~= nil and self.activeLine ~= nil and self.activeLineSeq ~= self.lastCuedSeq then -- 1090
		self.lastCuedSeq = self.activeLineSeq -- 1095
		if self.activeLine.voiced ~= true then -- 1095
			audio:playDialogueCue( -- 1097
				speakerIdOf(self.activeLine), -- 1098
				self:speakerWorldX(p, self.activeLine), -- 1099
				self.activeLine.urgent == true -- 1100
			) -- 1100
		end -- 1100
	end -- 1100
	local wantCinema = (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-give" or (p.room.key == "gate" or p.room.key == "city_night") and (p.phase == "gate-farewell" or p.phase == "gate-count" or p.phase == "gate-wait" or p.phase == "gate-hand") or p.reloadOpen or p.room.key == "tower" and (p.phase == "tower-knock" or p.phase == "tower-given" or p.phase == "tower-end") or p.room.key == "museum" and (p.phase == "museum-return" or p.phase == "museum-knock" or p.phase == "museum-done") -- 1106
	local target = wantCinema and 1 or 0 -- 1112
	self.letterbox = self.letterbox + (target - self.letterbox) * math.min(1, dt * 4.5) -- 1113
	if p.room.key == "tower" and p.phase ~= "tower-wait" then -- 1113
		self.bannerT = 0 -- 1117
	end -- 1117
	if p.room.key == "prologue" or p.room.key == "city_night" then -- 1117
		if self.lastProloguePhase == "prologue-give" and p.phase == "prologue-follow" then -- 1117
			self.notePeekT = 2.8 -- 1122
		end -- 1122
		self.lastProloguePhase = p.phase -- 1124
	end -- 1124
	if self.notePeekT > 0 then -- 1124
		self.notePeekT = math.max(0, self.notePeekT - dt) -- 1127
	end -- 1127
	if self.bannerT > 0 then -- 1127
		self.bannerT = math.max(0, self.bannerT - dt) -- 1130
	end -- 1130
	if self.wipeT > 0 then -- 1130
		self.wipeT = math.max(0, self.wipeT - dt * 2.4) -- 1133
	end -- 1133
	if self.guideChangeT > 0 then -- 1133
		self.guideChangeT = math.max(0, self.guideChangeT - dt) -- 1136
	end -- 1136
	if self.roleSwitchT > 0 then -- 1136
		self.roleSwitchT = math.max(0, self.roleSwitchT - dt) -- 1139
	end -- 1139
end -- 1027
function NarrativeRenderer.prototype.drawPortraitBandGuidance(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, hasRouteTrackTop, precomputedGuide) -- 1147
	if hasRouteTrackTop == nil then -- 1147
		hasRouteTrackTop = false -- 1160
	end -- 1160
	if p.paused or p.craftBench.active or p.reloadOpen and p.room.key ~= "tutorial" or p:isStoryDialogActive() then -- 1160
		return -- 1164
	end -- 1164
	local bandCy = math.max(122, h * 0.5) -- 1168
	if self.activeLine ~= nil then -- 1168
		local dlgCy = math.max( -- 1170
			44, -- 1170
			math.min(64, h * 0.16) -- 1170
		) -- 1170
		local dlgMaxW = w - 40 - safe.left - safe.right -- 1171
		local probe = layoutCinematicDialogue({ -- 1172
			text = self.activeLine.text, -- 1173
			who = self.activeLine.who, -- 1174
			hasSub = false, -- 1175
			cx = w * 0.5, -- 1176
			cy = dlgCy, -- 1177
			maxW = dlgMaxW -- 1178
		}) -- 1178
		if probe.topY + 18 > bandCy - 22 then -- 1178
			return -- 1181
		end -- 1181
	end -- 1181
	self:drawGuidanceStrip( -- 1184
		uiDraw, -- 1185
		uiInkDraw, -- 1186
		uiGlow, -- 1187
		art, -- 1188
		texts, -- 1189
		p, -- 1190
		w, -- 1191
		h, -- 1192
		assistHintsEnabled, -- 1193
		inputMode, -- 1194
		gamepadLayout, -- 1195
		safe, -- 1196
		hasRouteTrackTop, -- 1197
		precomputedGuide, -- 1198
		true, -- 1199
		bandCy, -- 1200
		w - 40 - safe.left - safe.right -- 1201
	) -- 1201
end -- 1147
function NarrativeRenderer.prototype.drawPortraitBandDialogue(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe) -- 1209
	if p.paused then -- 1209
		return -- 1223
	end -- 1223
	if p:isStoryDialogActive() then -- 1223
		self:drawInteractiveStoryDialog( -- 1226
			uiDraw, -- 1226
			uiInkDraw, -- 1226
			uiGlow, -- 1226
			art, -- 1226
			texts, -- 1226
			p, -- 1226
			w, -- 1226
			h, -- 1226
			inputMode, -- 1226
			gamepadLayout, -- 1226
			safe, -- 1226
			math.max(50, h * 0.18) -- 1226
		) -- 1226
		return -- 1227
	end -- 1227
	if self.activeLine == nil then -- 1227
		return -- 1230
	end -- 1230
	local sp = speakerIdOf(self.activeLine) -- 1232
	local tier = dialogueTierOf(self.activeLine) -- 1233
	if tier == "bark" and self.activeLine.urgent ~= true and self:isCombatHot(p) then -- 1233
		return -- 1235
	end -- 1235
	local cx = w * 0.5 -- 1237
	local cy = math.max( -- 1238
		44, -- 1238
		math.min(70, h * 0.16) -- 1238
	) -- 1238
	____exports.drawCinematicDialoguePanel( -- 1239
		uiDraw, -- 1239
		uiInkDraw, -- 1239
		uiGlow, -- 1239
		art, -- 1239
		texts, -- 1239
		{ -- 1239
			speaker = sp, -- 1240
			who = self.activeLine.who, -- 1241
			text = self.activeLine.text, -- 1242
			alpha = 0.98, -- 1243
			elapsed = self.activeLineElapsed, -- 1244
			cx = cx, -- 1245
			cy = cy, -- 1246
			maxW = w - 56 - safe.left - safe.right, -- 1247
			slotPrefix = "band_dlg", -- 1248
			pulsePhase = self.time -- 1249
		} -- 1249
	) -- 1249
end -- 1209
function NarrativeRenderer.prototype.draw(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, cam, uiScale, worldPromptActive, in3D, hasRouteTrackTop, precomputedGuide, skipDialogForBand) -- 1253
	if assistHintsEnabled == nil then -- 1253
		assistHintsEnabled = true -- 1262
	end -- 1262
	if inputMode == nil then -- 1262
		inputMode = "kbm" -- 1263
	end -- 1263
	if gamepadLayout == nil then -- 1263
		gamepadLayout = "xbox" -- 1264
	end -- 1264
	if safe == nil then -- 1264
		safe = ZERO_SAFE_INSETS -- 1265
	end -- 1265
	if uiScale == nil then -- 1265
		uiScale = 1 -- 1267
	end -- 1267
	if worldPromptActive == nil then -- 1267
		worldPromptActive = false -- 1268
	end -- 1268
	if in3D == nil then -- 1268
		in3D = false -- 1269
	end -- 1269
	if hasRouteTrackTop == nil then -- 1269
		hasRouteTrackTop = false -- 1270
	end -- 1270
	if skipDialogForBand == nil then -- 1270
		skipDialogForBand = false -- 1273
	end -- 1273
	if self.letterbox > 0.01 then -- 1273
		local barH = math.floor(70 * self.letterbox + 0.5) -- 1277
		uiDraw:drawRect( -- 1278
			Rect(0, h - barH, w, barH), -- 1278
			Color(8, 10, 16, 242) -- 1278
		) -- 1278
		uiDraw:drawRect( -- 1279
			Rect(0, 0, w, barH), -- 1279
			Color(8, 10, 16, 242) -- 1279
		) -- 1279
		uiInkDraw:drawSegment( -- 1280
			Vec2(0, h - barH), -- 1280
			Vec2(w, h - barH), -- 1280
			0.7, -- 1280
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 1280
		) -- 1280
		uiInkDraw:drawSegment( -- 1281
			Vec2(0, barH), -- 1281
			Vec2(w, barH), -- 1281
			0.7, -- 1281
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 1281
		) -- 1281
	end -- 1281
	if not in3D and (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-count" then -- 1281
		self:drawGateCountOverlay( -- 1286
			uiDraw, -- 1286
			uiInkDraw, -- 1286
			art, -- 1286
			texts, -- 1286
			p, -- 1286
			w, -- 1286
			h -- 1286
		) -- 1286
	end -- 1286
	local showRegistry = not in3D and p.room.key == "tower" and (p.phase == "tower-end" or p.phase == "tower-given" and p.phaseTick >= 120) -- 1290
	if showRegistry then -- 1290
		self:drawTowerRegistryCard( -- 1292
			uiDraw, -- 1292
			uiInkDraw, -- 1292
			uiGlow, -- 1292
			art, -- 1292
			texts, -- 1292
			p, -- 1292
			w, -- 1292
			h, -- 1292
			assistHintsEnabled, -- 1292
			inputMode, -- 1292
			gamepadLayout -- 1292
		) -- 1292
	end -- 1292
	if not p.paused and not showRegistry then -- 1292
		if p:isStoryDialogActive() then -- 1292
			if not skipDialogForBand then -- 1292
				self:drawInteractiveStoryDialog( -- 1299
					uiDraw, -- 1299
					uiInkDraw, -- 1299
					uiGlow, -- 1299
					art, -- 1299
					texts, -- 1299
					p, -- 1299
					w, -- 1299
					h, -- 1299
					inputMode, -- 1299
					gamepadLayout, -- 1299
					safe -- 1299
				) -- 1299
			end -- 1299
		else -- 1299
			if cam ~= nil and self.letterbox < 0.35 then -- 1299
				self:drawDiscoveryMarkers( -- 1303
					uiDraw, -- 1303
					uiInkDraw, -- 1303
					uiGlow, -- 1303
					art, -- 1303
					texts, -- 1303
					p, -- 1303
					cam, -- 1303
					uiScale, -- 1303
					assistHintsEnabled, -- 1303
					inputMode, -- 1303
					gamepadLayout, -- 1303
					w, -- 1303
					h, -- 1303
					safe -- 1303
				) -- 1303
			end -- 1303
			if not skipDialogForBand then -- 1303
				self:drawGuidanceStrip( -- 1306
					uiDraw, -- 1306
					uiInkDraw, -- 1306
					uiGlow, -- 1306
					art, -- 1306
					texts, -- 1306
					p, -- 1306
					w, -- 1306
					h, -- 1306
					assistHintsEnabled, -- 1306
					inputMode, -- 1306
					gamepadLayout, -- 1306
					safe, -- 1306
					hasRouteTrackTop, -- 1306
					precomputedGuide -- 1306
				) -- 1306
				self:drawDialogueStrip( -- 1307
					uiDraw, -- 1307
					uiInkDraw, -- 1307
					uiGlow, -- 1307
					art, -- 1307
					texts, -- 1307
					p, -- 1307
					w, -- 1307
					h, -- 1307
					inputMode, -- 1307
					safe, -- 1307
					cam, -- 1307
					uiScale, -- 1307
					worldPromptActive -- 1307
				) -- 1307
			end -- 1307
			if self.notePeekT > 0 and (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-follow" then -- 1307
				self:drawNeedleNotePeek( -- 1310
					uiDraw, -- 1310
					uiInkDraw, -- 1310
					art, -- 1310
					texts, -- 1310
					w, -- 1310
					h, -- 1310
					safe -- 1310
				) -- 1310
			end -- 1310
		end -- 1310
	end -- 1310
	if self.bannerT > 0 and not p.paused and not p:isStoryDialogActive() then -- 1310
		self:drawAreaBanner( -- 1317
			uiDraw, -- 1317
			uiInkDraw, -- 1317
			art, -- 1317
			texts, -- 1317
			p.room.key, -- 1317
			w, -- 1317
			h, -- 1317
			safe -- 1317
		) -- 1317
	end -- 1317
	if self.wipeT > 0.01 then -- 1317
		local k = math.min(1, self.wipeT * (in3D and 0.95 or 1.15)) -- 1322
		local a = math.floor((in3D and 196 or 255) * k * k + 0.5) -- 1323
		uiDraw:drawRect( -- 1324
			Rect(0, 0, w, h), -- 1324
			Color(9, 11, 17, a) -- 1324
		) -- 1324
		if not in3D then -- 1324
			art:tryPlace( -- 1326
				"ink_petal_mist", -- 1326
				"wipe_mist", -- 1326
				w * 0.5, -- 1326
				h * 0.5, -- 1326
				w * 0.65, -- 1326
				h * 0.65, -- 1326
				{ -- 1326
					color = toColor(PALETTE.inkMist), -- 1327
					opacity = 0.2 * self.wipeT, -- 1327
					layer = 5 -- 1327
				} -- 1327
			) -- 1327
		end -- 1327
	end -- 1327
end -- 1253
function NarrativeRenderer.prototype.drawCutsceneDialogue(self, uiDraw, uiInkDraw, art, texts, p, w, h, safe, uiGlow) -- 1338
	if safe == nil then -- 1338
		safe = ZERO_SAFE_INSETS -- 1346
	end -- 1346
	if p.paused then -- 1346
		return -- 1350
	end -- 1350
	local key = p.room.key -- 1352
	local allowDialogue = (key == "prologue" or key == "city_night") and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide" and self.activeLine ~= nil and self.activeLine.id == "D34" or p.phase == "prologue-give") or (key == "gate" or key == "city_night") and p.phase == "gate-wait" or key == "tower" and p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 -- 1353
	local cx = w * 0.5 -- 1363
	local cy = ((key == "gate" or key == "city_night") and p.phase == "gate-wait" and 78 or 54) + safe.bottom * 0.5 -- 1364
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 1364
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 1367
		local capY = cy + 52 -- 1368
		drawSilkVeil( -- 1369
			uiDraw, -- 1369
			art, -- 1369
			"cut_mute_veil", -- 1369
			cx, -- 1369
			capY, -- 1369
			172, -- 1369
			26, -- 1369
			PALETTE.inkWarm, -- 1369
			0.76 * capAlpha, -- 1369
			0 -- 1369
		) -- 1369
		texts:put( -- 1370
			"xs", -- 1370
			self.muteCaption, -- 1370
			cx, -- 1370
			capY, -- 1370
			toColor(PALETTE.amberCore), -- 1370
			0.5, -- 1370
			0.5, -- 1370
			"Center", -- 1370
			1.4, -- 1370
			0.94 * capAlpha, -- 1370
			0.08 -- 1370
		) -- 1370
	end -- 1370
	if not allowDialogue or self.activeLine == nil then -- 1370
		return -- 1374
	end -- 1374
	self.lastRenderMode = "cinematic" -- 1376
	local sp = speakerIdOf(self.activeLine) -- 1377
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1378
	____exports.drawCinematicDialoguePanel( -- 1379
		uiDraw, -- 1379
		uiInkDraw, -- 1379
		uiGlow, -- 1379
		art, -- 1379
		texts, -- 1379
		{ -- 1379
			speaker = sp, -- 1380
			who = self.activeLine.who, -- 1381
			text = self.activeLine.text, -- 1382
			urgent = self.activeLine.urgent == true, -- 1383
			alpha = fadeOut, -- 1384
			elapsed = self.activeLineElapsed, -- 1385
			cx = cx, -- 1386
			cy = cy, -- 1387
			maxW = w - 56 - safe.left - safe.right, -- 1388
			slotPrefix = "cut_dlg", -- 1389
			pulsePhase = self.time -- 1390
		} -- 1390
	) -- 1390
end -- 1338
function NarrativeRenderer.prototype.isCombatNoiseFlash(self, fl) -- 1395
	return fl == "命中" or fl == "打空" or fl == "翻滚" or fl == "翻滚结束" or (string.find(fl, "敌兵出现", nil, true) or 0) - 1 == 0 or (string.find(fl, "盾面挡下", nil, true) or 0) - 1 == 0 -- 1396
end -- 1395
function NarrativeRenderer.prototype.isKeyHintSegment(self, seg) -- 1404
	return (string.find(seg, "按 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "点 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Shift", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Ctrl", nil, true) or 0) - 1 >= 0 or (string.find(seg, "A/D", nil, true) or 0) - 1 >= 0 or (string.find(seg, "限时", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 再玩", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拉开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 敲", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 递", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 送", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 交", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拿", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 选", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 1", nil, true) or 0) - 1 >= 0 -- 1405
end -- 1404
function NarrativeRenderer.prototype.stripKeyHintClause(self, fl) -- 1427
	if not self:isKeyHintSegment(fl) then -- 1427
		return fl -- 1429
	end -- 1429
	local parts = __TS__StringSplit(fl, " · ") -- 1431
	if #parts <= 1 then -- 1431
		return "" -- 1433
	end -- 1433
	local kept = {} -- 1435
	local i = 0 -- 1436
	do -- 1436
		i = 0 -- 1437
		while i < #parts do -- 1437
			local seg = __TS__StringTrim(parts[i + 1]) -- 1438
			if seg ~= "" and not self:isKeyHintSegment(seg) then -- 1438
				kept[#kept + 1] = seg -- 1440
			end -- 1440
			i = i + 1 -- 1437
		end -- 1437
	end -- 1437
	return table.concat(kept, " · ") -- 1443
end -- 1427
function NarrativeRenderer.prototype.splitInlineKeySegments(self, text) -- 1446
	local out = {} -- 1447
	local cursor = 0 -- 1448
	while cursor < #text do -- 1448
		local lb = (string.find( -- 1450
			text, -- 1450
			"[", -- 1450
			math.max(cursor + 1, 1), -- 1450
			true -- 1450
		) or 0) - 1 -- 1450
		if lb < 0 then -- 1450
			out[#out + 1] = { -- 1452
				isKey = false, -- 1452
				value = __TS__StringSlice(text, cursor) -- 1452
			} -- 1452
			break -- 1453
		end -- 1453
		local rb = (string.find( -- 1455
			text, -- 1455
			"]", -- 1455
			math.max(lb + 1 + 1, 1), -- 1455
			true -- 1455
		) or 0) - 1 -- 1455
		if rb < 0 or rb - lb - 1 <= 0 or rb - lb - 1 > 16 then -- 1455
			out[#out + 1] = { -- 1457
				isKey = false, -- 1457
				value = __TS__StringSlice(text, cursor) -- 1457
			} -- 1457
			break -- 1458
		end -- 1458
		if lb > cursor then -- 1458
			out[#out + 1] = { -- 1461
				isKey = false, -- 1461
				value = __TS__StringSlice(text, cursor, lb) -- 1461
			} -- 1461
		end -- 1461
		out[#out + 1] = { -- 1463
			isKey = true, -- 1463
			value = __TS__StringSlice(text, lb + 1, rb) -- 1463
		} -- 1463
		cursor = rb + 1 -- 1464
	end -- 1464
	return out -- 1466
end -- 1446
function NarrativeRenderer.prototype.measureInlineSegments(self, segs, fontSize) -- 1469
	local total = 0 -- 1470
	local i = 0 -- 1471
	do -- 1471
		i = 0 -- 1472
		while i < #segs do -- 1472
			local seg = segs[i + 1] -- 1473
			if seg.isKey then -- 1473
				total = total + (math.max( -- 1475
					24, -- 1475
					visualTextWidth(seg.value, 14) + 14 -- 1475
				) + 6) -- 1475
			else -- 1475
				total = total + visualTextWidth(seg.value, fontSize) -- 1477
			end -- 1477
			i = i + 1 -- 1472
		end -- 1472
	end -- 1472
	return total -- 1480
end -- 1469
function NarrativeRenderer.prototype.drawInlineSegments(self, uiInkDraw, texts, segs, startX, cy, bucket, fontSize, accent, textCol, alpha, urgent) -- 1483
	local x = startX -- 1496
	local i = 0 -- 1497
	do -- 1497
		i = 0 -- 1498
		while i < #segs do -- 1498
			local seg = segs[i + 1] -- 1499
			if seg.isKey then -- 1499
				local kw = math.max( -- 1501
					24, -- 1501
					visualTextWidth(seg.value, 14) + 14 -- 1501
				) -- 1501
				drawSilkKeycap( -- 1502
					uiInkDraw, -- 1502
					texts, -- 1502
					x + 3, -- 1502
					cy - 10, -- 1502
					kw, -- 1502
					20, -- 1502
					seg.value, -- 1502
					accent, -- 1502
					alpha, -- 1502
					urgent -- 1502
				) -- 1502
				x = x + (kw + 6) -- 1503
			elseif seg.value ~= "" then -- 1503
				texts:put( -- 1505
					bucket, -- 1505
					seg.value, -- 1505
					x, -- 1505
					cy, -- 1505
					toColor(textCol), -- 1505
					0, -- 1505
					0.5, -- 1505
					"Left", -- 1505
					0.4, -- 1505
					0.98 * alpha, -- 1505
					0.12 -- 1505
				) -- 1505
				x = x + visualTextWidth(seg.value, fontSize) -- 1506
			end -- 1506
			i = i + 1 -- 1498
		end -- 1498
	end -- 1498
end -- 1483
function NarrativeRenderer.prototype.drawPrologueEscapeGuide(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe, guide) -- 1512
	self:drawGuidanceStrip( -- 1526
		uiDraw, -- 1526
		uiInkDraw, -- 1526
		uiGlow, -- 1526
		art, -- 1526
		texts, -- 1526
		p, -- 1526
		w, -- 1526
		h, -- 1526
		true, -- 1526
		inputMode, -- 1526
		gamepadLayout, -- 1526
		safe, -- 1526
		false, -- 1526
		guide, -- 1526
		true -- 1526
	) -- 1526
end -- 1512
function NarrativeRenderer.prototype.drawGuidanceStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, hasRouteTrackTop, precomputedGuide, ignoreLetterbox, bandCyOverride, cardMaxWOverride) -- 1536
	if hasRouteTrackTop == nil then -- 1536
		hasRouteTrackTop = false -- 1549
	end -- 1549
	if ignoreLetterbox == nil then -- 1549
		ignoreLetterbox = false -- 1551
	end -- 1551
	if not ignoreLetterbox and self.letterbox > 0.45 then -- 1551
		return -- 1556
	end -- 1556
	if p.craftBench.active or p.reloadOpen and p.room.key ~= "tutorial" then -- 1556
		return -- 1559
	end -- 1559
	local rawGuide = self:resolveGuideWithFlash(p, assistHintsEnabled, precomputedGuide) -- 1561
	local guide = p.room.key == "tower" and p.phase == "tower-desk" and self.towerDeskTalkFinished and __TS__ObjectAssign({}, rawGuide, {urgent = true}) or rawGuide -- 1562
	if guide.headline == "" then -- 1562
		return -- 1566
	end -- 1566
	local text = assistHintsEnabled and getActiveTarget():adaptHintSentence(guide.headline, inputMode, gamepadLayout) or guide.headline -- 1568
	local hasGateTopHud = (p.room.key == "gate" or p.room.key == "city_night") and (p.phase == "gate-idle" or p.phase == "gate-hold" or p.phase == "gate-wait" or p.phase == "gate-hand") -- 1572
	local hasTalentTopHud = #p:getStoryTalentOffers() > 0 and not p.craftBench.active and not p.reloadOpen -- 1574
	if hasTalentTopHud and not guide.urgent then -- 1574
		return -- 1576
	end -- 1576
	local cx = w * 0.5 -- 1579
	local topOffset = hasGateTopHud and 114 or (hasRouteTrackTop and 74 or 46) -- 1580
	local alpha = self.bannerT > 1.8 and not guide.urgent and 0.58 or 0.96 -- 1581
	if not assistHintsEnabled then -- 1581
		local cy = bandCyOverride ~= nil and bandCyOverride or h - topOffset - safe.top -- 1585
		local hasCue = guide.cue ~= "" -- 1586
		local maxStripW = cardMaxWOverride ~= nil and math.max(240, cardMaxWOverride) or math.max(240, w - 360 - safe.left - safe.right) -- 1587
		local availW = math.max(120, maxStripW - 76 - (hasCue and 36 or 0)) -- 1590
		local wrappedQuiet = wrapBlock(text, availW, 15, 0.6) -- 1591
		local contentW = wrappedQuiet.maxWidth + (hasCue and 36 or 0) -- 1592
		local stripW = math.min( -- 1593
			maxStripW, -- 1593
			math.max(240, contentW + 76) -- 1593
		) -- 1593
		local stripH = 30 + (#wrappedQuiet.lines - 1) * 20 -- 1594
		drawSilkVeil( -- 1595
			uiDraw, -- 1595
			art, -- 1595
			"guide_top_veil", -- 1595
			cx, -- 1595
			cy, -- 1595
			stripW, -- 1595
			stripH, -- 1595
			guide.urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 1595
			0.68 * alpha, -- 1595
			-1 -- 1595
		) -- 1595
		drawHairline( -- 1596
			uiInkDraw, -- 1596
			art, -- 1596
			"guide_top_line", -- 1596
			cx, -- 1596
			cy + stripH * 0.5 - 2, -- 1596
			stripW * 0.56, -- 1596
			guide.urgent and PALETTE.rouge or PALETTE.silkDim, -- 1596
			(guide.urgent and 0.64 or 0.34) * alpha, -- 1596
			false, -- 1596
			2 -- 1596
		) -- 1596
		local lineStartY = cy + (#wrappedQuiet.lines - 1) * 10 -- 1597
		if hasCue then -- 1597
			local startX = cx - contentW * 0.5 -- 1599
			local cueCol = guide.urgent and PALETTE.rouge or (p.childMode and PALETTE.amber or PALETTE.cyan) -- 1600
			drawBlossomDot( -- 1601
				uiInkDraw, -- 1601
				art, -- 1601
				"guide_cue_dot", -- 1601
				startX + 4, -- 1601
				cy, -- 1601
				8, -- 1601
				cueCol, -- 1601
				0.88 * alpha, -- 1601
				4 -- 1601
			) -- 1601
			texts:put( -- 1602
				"xs", -- 1602
				guide.cue, -- 1602
				startX + 18, -- 1602
				cy, -- 1602
				toColor(guide.urgent and PALETTE.crimsonCore or cueCol), -- 1602
				0.5, -- 1602
				0.5, -- 1602
				"Center", -- 1602
				0, -- 1602
				0.94 * alpha, -- 1602
				0.08 -- 1602
			) -- 1602
			uiInkDraw:drawSegment( -- 1603
				Vec2(startX + 29, cy - 6), -- 1603
				Vec2(startX + 29, cy + 6), -- 1603
				0.65, -- 1603
				toColor(PALETTE.silkDim, 95 * alpha) -- 1603
			) -- 1603
			local qi = 0 -- 1604
			do -- 1604
				qi = 0 -- 1605
				while qi < #wrappedQuiet.lines do -- 1605
					texts:put( -- 1606
						"xs", -- 1606
						wrappedQuiet.lines[qi + 1], -- 1606
						startX + 36, -- 1606
						lineStartY - qi * 20, -- 1606
						toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1606
						0, -- 1606
						0.5, -- 1606
						"Left", -- 1606
						0.6, -- 1606
						0.94 * alpha, -- 1606
						0.08 -- 1606
					) -- 1606
					qi = qi + 1 -- 1605
				end -- 1605
			end -- 1605
		else -- 1605
			local qi = 0 -- 1609
			do -- 1609
				qi = 0 -- 1610
				while qi < #wrappedQuiet.lines do -- 1610
					texts:put( -- 1611
						"xs", -- 1611
						wrappedQuiet.lines[qi + 1], -- 1611
						cx, -- 1611
						lineStartY - qi * 20, -- 1611
						toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1611
						0.5, -- 1611
						0.5, -- 1611
						"Center", -- 1611
						0.6, -- 1611
						0.92 * alpha, -- 1611
						0.08 -- 1611
					) -- 1611
					qi = qi + 1 -- 1610
				end -- 1610
			end -- 1610
		end -- 1610
		return -- 1614
	end -- 1614
	if text ~= self.lastGuideText then -- 1614
		if self.lastGuideText ~= "" then -- 1614
			self.guideChangeT = 0.45 -- 1620
		end -- 1620
		self.lastGuideText = text -- 1622
	end -- 1622
	if self.lastActorRole ~= "" and self.lastActorRole ~= guide.actorRole then -- 1622
		self.roleSwitchT = 1.4 -- 1625
	end -- 1625
	self.lastActorRole = guide.actorRole -- 1627
	local changePop = self.guideChangeT > 0 and math.sin(self.guideChangeT / 0.45 * math.pi) or 0 -- 1629
	local cy = bandCyOverride ~= nil and bandCyOverride - changePop * 3.5 or h - topOffset - safe.top - changePop * 3.5 -- 1630
	local isChild = guide.actorRole == "xiaoman" -- 1634
	local roleLabel = isChild and "满 · 小满" or "戍 · 周戍" -- 1635
	local roleAccent = isChild and PALETTE.amber or PALETTE.cyan -- 1636
	local cardAccent = guide.urgent and PALETTE.rouge or roleAccent -- 1637
	local roleW = 84 -- 1638
	local cueW = guide.cue ~= "" and 30 or 0 -- 1639
	local hasSteps = guide.stepProgress ~= nil and guide.stepProgress.total > 1 -- 1640
	local stepCount = hasSteps and math.min(6, guide.stepProgress.total) or 0 -- 1641
	local stepW = hasSteps and stepCount * 12 + 38 or 0 -- 1642
	local maxCardW = cardMaxWOverride ~= nil and math.max(300, cardMaxWOverride) or math.max(360, w - 410 - safe.left - safe.right) -- 1644
	local segs = self:splitInlineKeySegments(text) -- 1647
	local bucket = "sm" -- 1648
	local fontSize = 18 -- 1649
	local textW = self:measureInlineSegments(segs, fontSize) -- 1650
	local chromeW = 16 + roleW + 10 + cueW + (hasSteps and stepW + 14 or 0) + 18 -- 1651
	if chromeW + textW > maxCardW then -- 1651
		bucket = "xs" -- 1653
		fontSize = 15 -- 1654
		textW = self:measureInlineSegments(segs, fontSize) -- 1655
	end -- 1655
	local wrappedBody = chromeW + textW > maxCardW and wrapBlock( -- 1657
		text, -- 1658
		math.max(120, maxCardW - chromeW), -- 1658
		15, -- 1658
		0.6 -- 1658
	) or nil -- 1658
	local effectiveTextW = wrappedBody ~= nil and wrappedBody.maxWidth or textW -- 1660
	local cardW = math.min( -- 1661
		maxCardW, -- 1661
		math.max(300, chromeW + effectiveTextW) -- 1661
	) -- 1661
	local cardH = wrappedBody ~= nil and 40 + math.max(0, #wrappedBody.lines - 1) * 19 or 40 -- 1662
	local badgeReserve = bandCyOverride ~= nil and 20 + math.max(0, safe.right) or 300 + math.max(0, safe.right) -- 1664
	local edgeMargin = (bandCyOverride ~= nil and 20 or 24) + math.max(0, safe.left) -- 1667
	local leftBound = math.max(edgeMargin, w - badgeReserve - cardW) -- 1668
	local leftX = math.max( -- 1669
		edgeMargin, -- 1669
		math.min(cx - cardW * 0.5, leftBound) -- 1669
	) -- 1669
	local botY = cy - cardH * 0.5 -- 1670
	local fillCol = guide.urgent and Color( -- 1673
		36, -- 1674
		16, -- 1674
		20, -- 1674
		math.floor(234 * alpha + 0.5) -- 1674
	) or Color( -- 1674
		12, -- 1675
		16, -- 1675
		24, -- 1675
		math.floor(226 * alpha + 0.5) -- 1675
	) -- 1675
	local borderCol = toColor(cardAccent, (guide.urgent and 215 or 155) * alpha) -- 1676
	uiDraw:drawRect( -- 1677
		Rect(leftX, botY, cardW, cardH), -- 1677
		fillCol, -- 1677
		1, -- 1677
		borderCol -- 1677
	) -- 1677
	uiInkDraw:drawSegment( -- 1678
		Vec2(leftX + 6, botY + cardH - 1), -- 1678
		Vec2(leftX + cardW - 6, botY + cardH - 1), -- 1678
		0.9, -- 1678
		toColor(PALETTE.moonPale, 70 * alpha) -- 1678
	) -- 1678
	uiDraw:drawRect( -- 1681
		Rect(leftX, botY, 3.5, cardH), -- 1681
		toColor(cardAccent, 242 * alpha) -- 1681
	) -- 1681
	if changePop > 0.02 then -- 1681
		fillRadialGlow( -- 1683
			uiGlow, -- 1683
			leftX + 24, -- 1683
			cy, -- 1683
			56, -- 1683
			24, -- 1683
			toColor(cardAccent, 115 * changePop * alpha), -- 1683
			Color(cardAccent.r, cardAccent.g, cardAccent.b, 0), -- 1683
			12 -- 1683
		) -- 1683
	end -- 1683
	local cursorX = leftX + 12 -- 1687
	local switchPulse = self.roleSwitchT > 0 and 0.5 + 0.5 * math.sin(self.time * 10.5) or 0 -- 1688
	local roleBoxH = 24 -- 1689
	local roleBoxY = cy - roleBoxH * 0.5 -- 1690
	local roleBg = self.roleSwitchT > 0 and toColor(roleAccent, (92 + 68 * switchPulse) * alpha) or Color( -- 1691
		20, -- 1693
		26, -- 1693
		36, -- 1693
		math.floor(218 * alpha + 0.5) -- 1693
	) -- 1693
	uiDraw:drawRect( -- 1694
		Rect(cursorX, roleBoxY, roleW, roleBoxH), -- 1694
		roleBg, -- 1694
		self.roleSwitchT > 0 and 1.5 or 0.9, -- 1694
		toColor(roleAccent, (self.roleSwitchT > 0 and 250 or 195) * alpha) -- 1694
	) -- 1694
	if self.roleSwitchT > 0 then -- 1694
		fillRadialGlow( -- 1696
			uiGlow, -- 1696
			cursorX + roleW * 0.5, -- 1696
			cy, -- 1696
			52, -- 1696
			22, -- 1696
			toColor(roleAccent, 95 * switchPulse * alpha), -- 1696
			Color(roleAccent.r, roleAccent.g, roleAccent.b, 0), -- 1696
			12 -- 1696
		) -- 1696
	end -- 1696
	texts:put( -- 1698
		"xs", -- 1698
		roleLabel, -- 1698
		cursorX + roleW * 0.5, -- 1698
		cy, -- 1698
		toColor(isChild and PALETTE.amberCore or PALETTE.cyanCore), -- 1698
		0.5, -- 1698
		0.5, -- 1698
		"Center", -- 1698
		0.6, -- 1698
		0.98 * alpha, -- 1698
		0.08 -- 1698
	) -- 1698
	cursorX = cursorX + (roleW + 10) -- 1699
	if guide.cue ~= "" then -- 1699
		drawDiamond( -- 1703
			uiInkDraw, -- 1703
			cursorX + 9, -- 1703
			cy, -- 1703
			9.5, -- 1703
			9.5, -- 1703
			Color( -- 1703
				16, -- 1703
				20, -- 1703
				30, -- 1703
				math.floor(215 * alpha + 0.5) -- 1703
			), -- 1703
			1, -- 1703
			toColor(cardAccent, 210 * alpha) -- 1703
		) -- 1703
		texts:put( -- 1704
			"xs", -- 1704
			guide.cue, -- 1704
			cursorX + 9, -- 1704
			cy, -- 1704
			toColor(guide.urgent and PALETTE.crimsonCore or cardAccent), -- 1704
			0.5, -- 1704
			0.5, -- 1704
			"Center", -- 1704
			0, -- 1704
			0.98 * alpha, -- 1704
			0.08 -- 1704
		) -- 1704
		cursorX = cursorX + cueW -- 1705
	end -- 1705
	local textCol = guide.urgent and PALETTE.crimsonCore or PALETTE.textBright -- 1709
	if wrappedBody ~= nil then -- 1709
		local topLineY = cy + (#wrappedBody.lines - 1) * 9.5 -- 1711
		local wi = 0 -- 1712
		do -- 1712
			wi = 0 -- 1713
			while wi < #wrappedBody.lines do -- 1713
				texts:put( -- 1714
					"xs", -- 1714
					wrappedBody.lines[wi + 1], -- 1714
					cursorX, -- 1714
					topLineY - wi * 19, -- 1714
					toColor(textCol), -- 1714
					0, -- 1714
					0.5, -- 1714
					"Left", -- 1714
					0.6, -- 1714
					0.98 * alpha, -- 1714
					0.08 -- 1714
				) -- 1714
				wi = wi + 1 -- 1713
			end -- 1713
		end -- 1713
	else -- 1713
		self:drawInlineSegments( -- 1717
			uiInkDraw, -- 1717
			texts, -- 1717
			segs, -- 1717
			cursorX, -- 1717
			cy, -- 1717
			bucket, -- 1717
			fontSize, -- 1717
			cardAccent, -- 1717
			textCol, -- 1717
			alpha, -- 1717
			guide.urgent -- 1717
		) -- 1717
	end -- 1717
	if hasSteps and guide.stepProgress ~= nil then -- 1717
		local sp = guide.stepProgress -- 1722
		local rightEnd = leftX + cardW - 12 -- 1723
		local stepStr = (tostring(sp.current) .. "/") .. tostring(sp.total) -- 1724
		texts:put( -- 1725
			"xs", -- 1725
			stepStr, -- 1725
			rightEnd, -- 1725
			cy, -- 1725
			toColor(cardAccent), -- 1725
			1, -- 1725
			0.5, -- 1725
			"Right", -- 1725
			0.4, -- 1725
			0.92 * alpha, -- 1725
			0.08 -- 1725
		) -- 1725
		local dotsRight = rightEnd - 28 -- 1726
		local k = 0 -- 1727
		do -- 1727
			k = 0 -- 1728
			while k < stepCount do -- 1728
				local dx = dotsRight - (stepCount - 1 - k) * 12 -- 1729
				local filled = k < sp.current -- 1730
				local current = k == sp.current - 1 -- 1731
				if filled then -- 1731
					drawDiamond( -- 1733
						uiInkDraw, -- 1733
						dx, -- 1733
						cy, -- 1733
						current and 4.2 or 3.4, -- 1733
						current and 4.2 or 3.4, -- 1733
						toColor(cardAccent, 240 * alpha) -- 1733
					) -- 1733
				else -- 1733
					drawDiamond( -- 1735
						uiInkDraw, -- 1735
						dx, -- 1735
						cy, -- 1735
						3.2, -- 1735
						3.2, -- 1735
						Color(0, 0, 0, 0), -- 1735
						0.9, -- 1735
						toColor(PALETTE.silkDim, 145 * alpha) -- 1735
					) -- 1735
				end -- 1735
				k = k + 1 -- 1728
			end -- 1728
		end -- 1728
	end -- 1728
end -- 1536
function NarrativeRenderer.prototype.resolveSpeakerAnchor(self, p, sp) -- 1742
	if sp == "zhoushu" then -- 1742
		if not p.childMode then -- 1742
			return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1745
		end -- 1745
		if p.partner.alive then -- 1745
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 24, depth = p.partner.depth} -- 1748
		end -- 1748
		return nil -- 1750
	end -- 1750
	if sp == "xiaoman" then -- 1750
		if p.childMode then -- 1750
			return {x = p.player.x, y = p.player.y + p.player.h + 22, depth = p.player.depth} -- 1754
		end -- 1754
		if p.carryOn then -- 1754
			return {x = p.player.x - p.player.facing * 10, y = p.player.y + p.player.h + 30, depth = p.player.depth} -- 1757
		end -- 1757
		if p.partner.alive then -- 1757
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 22, depth = p.partner.depth} -- 1764
		end -- 1764
		return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1766
	end -- 1766
	if sp == "raider" then -- 1766
		local best -- 1769
		local bestDist = 1000000000 -- 1770
		local i = 0 -- 1771
		do -- 1771
			i = 0 -- 1772
			while i < #p.enemies do -- 1772
				local e = p.enemies[i + 1] -- 1773
				if e.alive then -- 1773
					local d = math.abs(e.x - p.player.x) -- 1775
					if d < bestDist then -- 1775
						bestDist = d -- 1777
						best = {x = e.x, y = e.y + e.h + 22, depth = e.depth or 0} -- 1778
					end -- 1778
				end -- 1778
				i = i + 1 -- 1772
			end -- 1772
		end -- 1772
		return best -- 1782
	end -- 1782
	if sp == "scavenger" then -- 1782
		local sx = p.scavX > 0 and p.scavX or p.ox + 520 -- 1785
		return {x = sx, y = 84, depth = 0} -- 1786
	end -- 1786
	if sp == "guard" and p.room.key == "tower" then -- 1786
		local gx = p.phase == "tower-enter" and p.ox + 490 or p.ox + 605 -- 1789
		return {x = gx, y = 112, depth = 0} -- 1790
	end -- 1790
	return nil -- 1792
end -- 1742
function NarrativeRenderer.prototype.drawBarkBubble(self, uiDraw, uiInkDraw, uiGlow, art, texts, line, anchor, cam, uiScale, w, h, safe, worldPromptActive) -- 1800
	local sp = speakerIdOf(line) -- 1815
	local urgent = line.urgent == true -- 1816
	local accent = ____exports.speakerAccentOf(sp, urgent) -- 1817
	local enterK = math.max( -- 1818
		0, -- 1818
		math.min(1, self.activeLineElapsed / 0.14) -- 1818
	) -- 1818
	local ease = 1 - (1 - enterK) * (1 - enterK) -- 1819
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1820
	local alpha = (0.28 + 0.72 * ease) * fadeOut -- 1821
	local pt = cam:worldToScreen(anchor.x, anchor.y, anchor.depth) -- 1823
	local scale = math.max(0.25, uiScale) -- 1824
	local rawX = pt.x / scale -- 1825
	local rawY = pt.y / scale + (worldPromptActive and 42 or 0) + (1 - ease) * -6 -- 1826
	local nameLabel = line.who ~= "" and line.who or ____exports.speakerSealOf(sp) -- 1828
	local maxBubW = math.min(w - 64 - safe.left - safe.right, 520) -- 1829
	local bl = layoutBarkDialogue(line.text, nameLabel, maxBubW) -- 1830
	local bubW = bl.width -- 1831
	local bubH = bl.height -- 1832
	local minX = bubW * 0.5 + 22 + safe.left -- 1834
	local maxX = w - bubW * 0.5 - 22 - safe.right -- 1835
	local bx = math.max( -- 1836
		minX, -- 1836
		math.min(maxX, rawX) -- 1836
	) -- 1836
	local minBotY = 98 + safe.bottom - 21 -- 1838
	local maxBotY = h - 97 - safe.top - bubH -- 1839
	local botY = math.max( -- 1840
		minBotY, -- 1840
		math.min(maxBotY, rawY + 12) -- 1840
	) -- 1840
	local by = botY + bubH * 0.5 -- 1841
	self.lastRenderMode = "bark" -- 1843
	self.lastBubbleX = bx -- 1844
	self.lastBubbleY = by -- 1845
	local leftX = bx - bubW * 0.5 -- 1847
	local topY = botY + bubH -- 1848
	fillRadialGlow( -- 1851
		uiGlow, -- 1852
		bx, -- 1853
		by, -- 1854
		bubW * 0.52, -- 1855
		bubH * 0.95, -- 1856
		toColor( -- 1857
			accent, -- 1857
			math.floor(32 * alpha + 0.5) -- 1857
		), -- 1857
		toColor(accent, 0), -- 1858
		10 -- 1859
	) -- 1859
	uiDraw:drawRect( -- 1861
		Rect(leftX, botY, bubW, bubH), -- 1862
		Color( -- 1863
			10, -- 1863
			14, -- 1863
			22, -- 1863
			math.floor(234 * alpha + 0.5) -- 1863
		), -- 1863
		1.15, -- 1864
		toColor( -- 1865
			accent, -- 1865
			math.floor((urgent and 220 or 175) * alpha + 0.5) -- 1865
		) -- 1865
	) -- 1865
	drawHairline( -- 1867
		uiInkDraw, -- 1867
		art, -- 1867
		"bark_top_line", -- 1867
		bx, -- 1867
		topY, -- 1867
		bubW * 0.72, -- 1867
		accent, -- 1867
		0.72 * alpha, -- 1867
		false, -- 1867
		3 -- 1867
	) -- 1867
	local tipX = math.max( -- 1870
		leftX + 18, -- 1870
		math.min(leftX + bubW - 18, rawX) -- 1870
	) -- 1870
	uiDraw:drawPolygon( -- 1871
		{ -- 1872
			Vec2(tipX - 7, botY + 0.5), -- 1872
			Vec2(tipX + 7, botY + 0.5), -- 1872
			Vec2(tipX, botY - 8) -- 1872
		}, -- 1872
		Color( -- 1873
			10, -- 1873
			14, -- 1873
			22, -- 1873
			math.floor(234 * alpha + 0.5) -- 1873
		), -- 1873
		0.9, -- 1874
		toColor( -- 1875
			accent, -- 1875
			math.floor(175 * alpha + 0.5) -- 1875
		) -- 1875
	) -- 1875
	local padX = 14 -- 1879
	local nameX = leftX + padX -- 1880
	if not bl.stacked then -- 1880
		local divX = nameX + bl.nameWidth + 9 -- 1882
		local textX = leftX + bl.textX -- 1883
		texts:put( -- 1884
			"xs", -- 1884
			nameLabel, -- 1884
			nameX, -- 1884
			botY + bl.nameY, -- 1884
			toColor(urgent and PALETTE.crimsonCore or accent), -- 1884
			0, -- 1884
			0.5, -- 1884
			"Left", -- 1884
			0.8, -- 1884
			0.96 * alpha, -- 1884
			0.08 -- 1884
		) -- 1884
		uiInkDraw:drawSegment( -- 1885
			Vec2(divX, botY + bl.nameY - 9), -- 1885
			Vec2(divX, botY + bl.nameY + 9), -- 1885
			0.8, -- 1885
			toColor( -- 1885
				accent, -- 1885
				math.floor(115 * alpha + 0.5) -- 1885
			) -- 1885
		) -- 1885
		texts:put( -- 1886
			bl.font.bucket, -- 1887
			bl.lines[1], -- 1888
			textX, -- 1889
			botY + bl.bodyY[1], -- 1890
			toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 1891
			0, -- 1892
			0.5, -- 1893
			"Left", -- 1894
			bl.font.spacing, -- 1895
			0.99 * alpha, -- 1896
			0.08 -- 1897
		) -- 1897
	else -- 1897
		texts:put( -- 1900
			"xs", -- 1900
			nameLabel, -- 1900
			nameX, -- 1900
			botY + bl.nameY, -- 1900
			toColor(urgent and PALETTE.crimsonCore or accent), -- 1900
			0, -- 1900
			0.5, -- 1900
			"Left", -- 1900
			0.8, -- 1900
			0.96 * alpha, -- 1900
			0.08 -- 1900
		) -- 1900
		local bi = 0 -- 1901
		do -- 1901
			bi = 0 -- 1902
			while bi < #bl.lines do -- 1902
				texts:put( -- 1903
					bl.font.bucket, -- 1904
					bl.lines[bi + 1], -- 1905
					nameX, -- 1906
					botY + bl.bodyY[bi + 1], -- 1907
					toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 1908
					0, -- 1909
					0.5, -- 1910
					"Left", -- 1911
					bl.font.spacing, -- 1912
					0.99 * alpha, -- 1913
					0.08 -- 1914
				) -- 1914
				bi = bi + 1 -- 1902
			end -- 1902
		end -- 1902
	end -- 1902
end -- 1800
function NarrativeRenderer.prototype.drawNeedleNotePeek(self, uiDraw, uiInkDraw, art, texts, w, h, safe) -- 1923
	local fadeIn = math.min(1, (2.8 - self.notePeekT) / 0.28) -- 1932
	local fadeOut = math.min(1, self.notePeekT / 0.55) -- 1933
	local alpha = math.max( -- 1934
		0, -- 1934
		math.min(1, fadeIn * fadeOut) -- 1934
	) -- 1934
	if alpha <= 0.02 then -- 1934
		return -- 1936
	end -- 1936
	local cardW = 276 -- 1938
	local cardH = 86 -- 1939
	local cx = w - cardW * 0.5 - 28 - safe.right -- 1940
	local cy = h - 134 - safe.top -- 1941
	local lx = cx - cardW * 0.5 -- 1942
	local by = cy - cardH * 0.5 -- 1943
	if not art:tryPlace( -- 1943
		"ink_song_paper", -- 1945
		"note_peek_paper", -- 1945
		cx, -- 1945
		cy, -- 1945
		cardW, -- 1945
		cardH, -- 1945
		{opacity = 0.94 * alpha, layer = 1} -- 1945
	) then -- 1945
		uiDraw:drawRect( -- 1946
			Rect(lx, by, cardW, cardH), -- 1946
			toColor( -- 1946
				PALETTE.xuanPaper, -- 1946
				math.floor(240 * alpha + 0.5) -- 1946
			), -- 1946
			1, -- 1946
			toColor( -- 1946
				PALETTE.rouge, -- 1946
				math.floor(145 * alpha + 0.5) -- 1946
			) -- 1946
		) -- 1946
	end -- 1946
	uiInkDraw:drawRect( -- 1948
		Rect(lx + 6, by + 6, cardW - 12, cardH - 12), -- 1948
		Color(0, 0, 0, 0), -- 1948
		0.8, -- 1948
		toColor( -- 1948
			PALETTE.rouge, -- 1948
			math.floor(118 * alpha + 0.5) -- 1948
		) -- 1948
	) -- 1948
	art:tryPlacePath( -- 1949
		"assets/art/sprites_fe.clip|tower_pouch_note", -- 1949
		"note_peek_pouch", -- 1949
		lx + 34, -- 1949
		cy, -- 1949
		42, -- 1949
		34, -- 1949
		{ -- 1949
			anchorX = 0.5, -- 1950
			anchorY = 0.5, -- 1950
			preserveAspect = true, -- 1950
			smooth = false, -- 1950
			opacity = 0.95 * alpha, -- 1950
			layer = 3 -- 1950
		} -- 1950
	) -- 1950
	local tx = lx + 64 -- 1952
	local note = wrapBlock(NEEDLE_NOTE_LINES[1], cardW - 64 - 16, 18, 0.6) -- 1953
	texts:put( -- 1954
		"xs", -- 1954
		"红布袋 · 托孤手书", -- 1954
		tx, -- 1954
		cy + 24, -- 1954
		toColor(PALETTE.rouge), -- 1954
		0, -- 1954
		0.5, -- 1954
		"Left", -- 1954
		1.2, -- 1954
		0.9 * alpha, -- 1954
		0 -- 1954
	) -- 1954
	local ni = 0 -- 1955
	do -- 1955
		ni = 0 -- 1956
		while ni < #note.lines do -- 1956
			texts:put( -- 1957
				"sm", -- 1957
				note.lines[ni + 1], -- 1957
				tx, -- 1957
				cy + 6 - ni * 22, -- 1957
				toColor(PALETTE.xuanInk), -- 1957
				0, -- 1957
				0.5, -- 1957
				"Left", -- 1957
				0.6, -- 1957
				0.96 * alpha, -- 1957
				0 -- 1957
			) -- 1957
			ni = ni + 1 -- 1956
		end -- 1956
	end -- 1956
	local noteSignY = #note.lines > 1 and cy - 34 or cy - 24 -- 1959
	texts:put( -- 1960
		"xs", -- 1960
		"—— " .. NEEDLE_NOTE_LINES[2], -- 1960
		lx + cardW - 16, -- 1960
		noteSignY, -- 1960
		toColor(PALETTE.xuanInkSub), -- 1960
		1, -- 1960
		0.5, -- 1960
		"Right", -- 1960
		1, -- 1960
		0.88 * alpha, -- 1960
		0 -- 1960
	) -- 1960
end -- 1923
function NarrativeRenderer.prototype.drawInteractiveStoryDialog(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe, bandCy) -- 1966
	local curId = p:getCurrentStoryDialogId() -- 1980
	local line = dialogueById(curId) -- 1981
	if line == nil then -- 1981
		return -- 1983
	end -- 1983
	self.lastRenderMode = "cinematic" -- 1985
	local cx = w * 0.5 -- 1986
	local touchLift = bandCy ~= nil and 0 or (inputMode == "touch" and 28 or 0) -- 1987
	local cy = bandCy ~= nil and bandCy or 62 + touchLift + safe.bottom * 0.5 -- 1988
	local stepNum = p.storyDialogIdx + 1 -- 1989
	local totalNum = #p.storyDialogIds -- 1990
	local ready = p.storyDialogElapsed >= 0.3 -- 1991
	local storyTarget = getActiveTarget() -- 1993
	local promptText -- 1994
	if inputMode == "touch" then -- 1994
		promptText = ((("轻触继续  (" .. tostring(stepNum)) .. "/") .. tostring(totalNum)) .. ")" -- 1996
	elseif inputMode == "gamepad" then -- 1996
		local interactTag = storyTarget:keyTagFor("interact", "gamepad", gamepadLayout) -- 1998
		local jumpTag = storyTarget:keyTagFor("jump", "gamepad", gamepadLayout) -- 1999
		promptText = ((((((("按 " .. interactTag) .. " / ") .. jumpTag) .. " 继续  (") .. tostring(stepNum)) .. "/") .. tostring(totalNum)) .. ")" -- 2000
	else -- 2000
		promptText = storyTarget:adaptHintSentence( -- 2002
			((("按 E / 空格 / 左键 继续  (" .. tostring(stepNum)) .. "/") .. tostring(totalNum)) .. ")", -- 2003
			inputMode, -- 2004
			gamepadLayout -- 2005
		) -- 2005
	end -- 2005
	local subPulse = ready and 0.7 + 0.3 * math.sin(self.time * 4.2) or 0.35 -- 2008
	____exports.drawCinematicDialoguePanel( -- 2010
		uiDraw, -- 2010
		uiInkDraw, -- 2010
		uiGlow, -- 2010
		art, -- 2010
		texts, -- 2010
		{ -- 2010
			speaker = speakerIdOf(line), -- 2011
			who = line.who, -- 2012
			text = line.text, -- 2013
			subText = promptText, -- 2014
			subAlpha = subPulse, -- 2015
			urgent = line.urgent == true, -- 2016
			alpha = 0.99, -- 2017
			elapsed = p.storyDialogElapsed, -- 2018
			cx = cx, -- 2019
			cy = cy, -- 2020
			maxW = w - 56 - safe.left - safe.right, -- 2021
			slotPrefix = "story_dlg", -- 2022
			pulsePhase = self.time -- 2023
		} -- 2023
	) -- 2023
end -- 1966
function NarrativeRenderer.prototype.drawDiscoveryMarkers(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, cam, uiScale, assistHintsEnabled, inputMode, gamepadLayout, w, h, safe) -- 2030
	local key = p.room.key -- 2046
	local ox = p.ox -- 2047
	local px = p.player.x -- 2048
	local target -- 2049
	if key == "prologue" and p.phase == "prologue-follow" then -- 2049
		if not self.triggeredBeats.opt_pinwheel and math.abs(px - (ox + 125)) <= 165 then -- 2049
			target = {beat = "opt_pinwheel", wx = ox + 125, wy = 76, label = "纸风车"} -- 2053
		elseif not self.triggeredBeats.p3_well and math.abs(px - (ox + 485)) <= 150 then -- 2053
			target = {beat = "p3_well", wx = ox + 485, wy = 68, label = "红绳木桶"} -- 2055
		end -- 2055
	elseif key == "s2-drygoods" then -- 2055
		if self.lastS2BoardOpen and not self.triggeredBeats.opt_shadowdisc and math.abs(px - (ox + 555)) <= 155 then -- 2055
			target = {beat = "opt_shadowdisc", wx = ox + 555, wy = 74, label = "影戏盘"} -- 2059
		elseif not self.triggeredBeats.opt_needlebox and math.abs(px - (ox + 1360)) <= 165 then -- 2059
			target = {beat = "opt_needlebox", wx = ox + 1360, wy = 72, label = "旧针线匣"} -- 2061
		end -- 2061
	elseif key == "outside" and not self.triggeredBeats.opt_shell and math.abs(px - (ox + 890)) <= 160 then -- 2061
		target = {beat = "opt_shell", wx = ox + 890, wy = 78, label = "贝壳风铃"} -- 2064
	elseif key == "forest" and not self.triggeredBeats.opt_hollow and math.abs(px - (ox + 350)) <= 145 then -- 2064
		target = {beat = "opt_hollow", wx = ox + 350, wy = 56, label = "老松树洞"} -- 2066
	elseif key == "tower" and p.phase == "tower-wait" and not self.triggeredBeats.opt_lantern and math.abs(px - (ox + 345)) <= 135 then -- 2066
		target = {beat = "opt_lantern", wx = ox + 345, wy = 74, label = "晓风旧灯"} -- 2068
	end -- 2068
	if target == nil then -- 2068
		return -- 2072
	end -- 2072
	local scale = math.max(0.25, uiScale) -- 2074
	local pt = cam:worldToScreen(target.wx, target.wy, 0) -- 2075
	local sx = math.max( -- 2076
		72 + safe.left, -- 2076
		math.min(w - 72 - safe.right, pt.x / scale) -- 2076
	) -- 2076
	local sy = math.max( -- 2077
		96 + safe.bottom, -- 2077
		math.min( -- 2077
			h - 110 - safe.top, -- 2077
			pt.y / scale + math.sin(self.time * 3) * 3 -- 2077
		) -- 2077
	) -- 2077
	local pulse = 0.65 + 0.35 * math.sin(self.time * 4) -- 2078
	fillRadialGlow( -- 2080
		uiGlow, -- 2080
		sx, -- 2080
		sy, -- 2080
		26, -- 2080
		26, -- 2080
		Color( -- 2080
			246, -- 2080
			208, -- 2080
			134, -- 2080
			math.floor(74 * pulse + 0.5) -- 2080
		), -- 2080
		Color(246, 208, 134, 0), -- 2080
		10 -- 2080
	) -- 2080
	drawBlossomDot( -- 2081
		uiInkDraw, -- 2081
		art, -- 2081
		"disc_glint", -- 2081
		sx, -- 2081
		sy, -- 2081
		10, -- 2081
		PALETTE.amberCore, -- 2081
		0.92 * pulse, -- 2081
		4 -- 2081
	) -- 2081
	local nearEnough = math.abs(px - target.wx) <= 95 -- 2083
	if nearEnough then -- 2083
		local rawTag = assistHintsEnabled and (getActiveTarget():adaptWorldKeyTag("E", inputMode, gamepadLayout) .. " 细看 · ") .. target.label or "细看 · " .. target.label -- 2085
		local tw = visualTextWidth(rawTag, 15) + 28 -- 2088
		drawSilkVeil( -- 2089
			uiDraw, -- 2089
			art, -- 2089
			"disc_tag_veil", -- 2089
			sx, -- 2089
			sy + 24, -- 2089
			tw, -- 2089
			24, -- 2089
			PALETTE.inkWash, -- 2089
			0.78, -- 2089
			1 -- 2089
		) -- 2089
		texts:put( -- 2090
			"xs", -- 2090
			rawTag, -- 2090
			sx, -- 2090
			sy + 24, -- 2090
			toColor(PALETTE.amberCore), -- 2090
			0.5, -- 2090
			0.5, -- 2090
			"Center", -- 2090
			0.6, -- 2090
			0.94, -- 2090
			0.08 -- 2090
		) -- 2090
	end -- 2090
end -- 2030
function NarrativeRenderer.prototype.drawDialogueStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, safe, cam, uiScale, worldPromptActive) -- 2100
	if uiScale == nil then -- 2100
		uiScale = 1 -- 2112
	end -- 2112
	if worldPromptActive == nil then -- 2112
		worldPromptActive = false -- 2113
	end -- 2113
	self.lastRenderMode = "none" -- 2115
	local cx = w * 0.5 -- 2116
	local touchLift = inputMode == "touch" and self.letterbox <= 0.4 and 22 or 0 -- 2117
	local cy = (self.letterbox > 0.4 and 46 or 54) + touchLift + safe.bottom * 0.5 -- 2118
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 2118
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 2122
		local capY = cy + 52 -- 2123
		drawSilkVeil( -- 2124
			uiDraw, -- 2124
			art, -- 2124
			"mute_sfx_veil", -- 2124
			cx, -- 2124
			capY, -- 2124
			172, -- 2124
			26, -- 2124
			PALETTE.inkWarm, -- 2124
			0.76 * capAlpha, -- 2124
			0 -- 2124
		) -- 2124
		texts:put( -- 2125
			"xs", -- 2125
			self.muteCaption, -- 2125
			cx, -- 2125
			capY, -- 2125
			toColor(PALETTE.amberCore), -- 2125
			0.5, -- 2125
			0.5, -- 2125
			"Center", -- 2125
			1.4, -- 2125
			0.94 * capAlpha, -- 2125
			0.08 -- 2125
		) -- 2125
	end -- 2125
	if (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-count" then -- 2125
		local done = p.countTick >= GATE_COUNT_END -- 2129
		self.lastRenderMode = "cinematic" -- 2130
		____exports.drawCinematicDialoguePanel( -- 2131
			uiDraw, -- 2131
			uiInkDraw, -- 2131
			uiGlow, -- 2131
			art, -- 2131
			texts, -- 2131
			{ -- 2131
				speaker = done and "xiaoman" or "narrator", -- 2132
				who = done and "小满" or "", -- 2133
				text = done and "……二十了。我往北去了。" or "铁门合拢了。她在门外安静地数着数，等里面的人出来……", -- 2134
				alpha = 0.98, -- 2135
				elapsed = 0.5, -- 2136
				cx = cx, -- 2137
				cy = cy, -- 2138
				maxW = w - 56 - safe.left - safe.right, -- 2139
				slotPrefix = "gate_cnt_dlg", -- 2140
				pulsePhase = self.time -- 2141
			} -- 2141
		) -- 2141
		return -- 2143
	end -- 2143
	if self.activeLine == nil then -- 2143
		return -- 2147
	end -- 2147
	local sp = speakerIdOf(self.activeLine) -- 2150
	local tier = dialogueTierOf(self.activeLine) -- 2151
	if tier == "bark" and self.activeLine.urgent ~= true and self:isCombatHot(p) then -- 2151
		return -- 2155
	end -- 2155
	if tier == "bark" and cam ~= nil then -- 2155
		local anchor = self:resolveSpeakerAnchor(p, sp) -- 2160
		if anchor ~= nil then -- 2160
			self:drawBarkBubble( -- 2162
				uiDraw, -- 2163
				uiInkDraw, -- 2164
				uiGlow, -- 2165
				art, -- 2166
				texts, -- 2167
				self.activeLine, -- 2168
				anchor, -- 2169
				cam, -- 2170
				uiScale, -- 2171
				w, -- 2172
				h, -- 2173
				safe, -- 2174
				worldPromptActive -- 2175
			) -- 2175
			return -- 2177
		end -- 2177
	end -- 2177
	self.lastRenderMode = "cinematic" -- 2182
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 2183
	____exports.drawCinematicDialoguePanel( -- 2184
		uiDraw, -- 2184
		uiInkDraw, -- 2184
		uiGlow, -- 2184
		art, -- 2184
		texts, -- 2184
		{ -- 2184
			speaker = sp, -- 2185
			who = self.activeLine.who, -- 2186
			text = self.activeLine.text, -- 2187
			urgent = self.activeLine.urgent == true, -- 2188
			alpha = fadeOut, -- 2189
			elapsed = self.activeLineElapsed, -- 2190
			cx = cx, -- 2191
			cy = cy, -- 2192
			maxW = w - 56 - safe.left - safe.right, -- 2193
			slotPrefix = "main_dlg", -- 2194
			pulsePhase = self.time -- 2195
		} -- 2195
	) -- 2195
end -- 2100
function NarrativeRenderer.prototype.resolveGuideWithFlash(self, p, assistHintsEnabled, precomputed) -- 2200
	local base = precomputed or resolveObjectiveGuide(p, assistHintsEnabled) -- 2205
	if p.room.key == "tutorial" then -- 2205
		return base -- 2207
	end -- 2207
	if p.flash ~= "" and p.flashT > 0 and not self:isCombatNoiseFlash(p.flash) then -- 2207
		if not assistHintsEnabled then -- 2207
			local cleanFlash = self:stripKeyHintClause(p.flash) -- 2211
			if cleanFlash ~= "" then -- 2211
				local isDanger = (string.find(cleanFlash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "追", nil, true) or 0) - 1 >= 0 -- 2213
				local cue = isDanger and "危" or ((p.room.key == "tower" or p.room.key == "prologue") and "" or (p.childMode and "潜" or "")) -- 2214
				return __TS__ObjectAssign({}, base, {cue = cue, headline = cleanFlash, urgent = isDanger}) -- 2215
			end -- 2215
		elseif not base.urgent then -- 2215
			local isDanger = (string.find(p.flash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "追", nil, true) or 0) - 1 >= 0 -- 2218
			if isDanger or (string.find(p.flash, "受惊", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "缺料", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "改制", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "退回", nil, true) or 0) - 1 >= 0 then -- 2218
				return __TS__ObjectAssign({}, base, {cue = isDanger and "危" or base.cue, headline = p.flash, urgent = isDanger}) -- 2220
			end -- 2220
		end -- 2220
	end -- 2220
	return base -- 2224
end -- 2200
function NarrativeRenderer.prototype.composeGuidanceLine(self, p, assistHintsEnabled) -- 2228
	local g = self:resolveGuideWithFlash(p, assistHintsEnabled) -- 2229
	return {cue = g.cue, text = g.headline, urgent = g.urgent} -- 2230
end -- 2228
function NarrativeRenderer.prototype.composeNarrativeLine(self, p, assistHintsEnabled) -- 2234
	if self.activeLine ~= nil then -- 2234
		local spoken = self.activeLine.who ~= "" and ((self.activeLine.who .. "：「") .. self.activeLine.text) .. "」" or self.activeLine.text -- 2236
		local cue = self.activeLine.who == "周戍" and "兄" or (self.activeLine.who == "小满" and "妹" or "") -- 2239
		return {cue = cue, text = spoken, urgent = self.activeLine.urgent == true} -- 2241
	end -- 2241
	return self:composeGuidanceLine(p, assistHintsEnabled) -- 2243
end -- 2234
function NarrativeRenderer.prototype.drawGateCountOverlay(self, uiDraw, uiInkDraw, art, texts, p, w, h) -- 2246
	local frac = math.min(1, p.countTick / GATE_COUNT_END) -- 2255
	local countNum = gateCountAtTick(p.countTick) -- 2256
	uiDraw:drawRect( -- 2257
		Rect(0, 0, w, h), -- 2257
		Color( -- 2257
			7, -- 2257
			9, -- 2257
			15, -- 2257
			math.floor(78 + frac * 116 + 0.5) -- 2257
		) -- 2257
	) -- 2257
	local cy = h * 0.56 -- 2259
	art:tryPlace( -- 2260
		"ink_petal_mist", -- 2260
		"gate_count_mist", -- 2260
		w * 0.5, -- 2260
		cy, -- 2260
		290, -- 2260
		220, -- 2260
		{ -- 2260
			color = toColor(PALETTE.inkMist), -- 2261
			opacity = 0.34 + frac * 0.2, -- 2261
			layer = 0 -- 2261
		} -- 2261
	) -- 2261
	drawMistCurve( -- 2263
		art, -- 2263
		"gate_count_wisp", -- 2263
		w * 0.5, -- 2263
		cy - 8, -- 2263
		420, -- 2263
		76, -- 2263
		PALETTE.jadeMist, -- 2263
		0.22, -- 2263
		0 -- 2263
	) -- 2263
	local numZh = toChineseUpper(countNum) -- 2265
	texts:put( -- 2266
		"title", -- 2266
		numZh, -- 2266
		w * 0.5, -- 2266
		cy + 8, -- 2266
		toColor(PALETTE.textBright), -- 2266
		0.5, -- 2266
		0.5, -- 2266
		"Center", -- 2266
		12, -- 2266
		0.42 + frac * 0.56, -- 2266
		0.1 -- 2266
	) -- 2266
	drawHairline( -- 2267
		uiInkDraw, -- 2267
		art, -- 2267
		"gate_count_div", -- 2267
		w * 0.5, -- 2267
		cy - 34, -- 2267
		240, -- 2267
		PALETTE.silkDim, -- 2267
		0.62, -- 2267
		true, -- 2267
		2 -- 2267
	) -- 2267
	texts:put( -- 2268
		"sm", -- 2268
		"城外静候 · 默数至二十", -- 2268
		w * 0.5, -- 2268
		cy - 58, -- 2268
		toColor(PALETTE.textMid), -- 2268
		0.5, -- 2268
		0.5, -- 2268
		"Center", -- 2268
		3.4, -- 2268
		0.84, -- 2268
		0.08 -- 2268
	) -- 2268
end -- 2246
function NarrativeRenderer.prototype.drawTowerRegistryCard(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout) -- 2278
	local cardW = 588 -- 2291
	local cardH = 382 -- 2292
	local cx = (w - cardW) * 0.5 -- 2293
	local cy = (h - cardH) * 0.5 + 10 -- 2294
	local midX = w * 0.5 -- 2295
	local midY = cy + cardH * 0.5 -- 2296
	uiDraw:drawRect( -- 2299
		Rect(0, 0, w, h), -- 2299
		Color(7, 9, 15, 174) -- 2299
	) -- 2299
	art:tryPlace( -- 2300
		"ink_frame_mask", -- 2300
		"reg_shadow", -- 2300
		midX, -- 2300
		midY - 6, -- 2300
		cardW + 58, -- 2300
		cardH + 50, -- 2300
		{ -- 2300
			color = toColor(PALETTE.voidDark), -- 2301
			opacity = 0.82, -- 2301
			layer = -1 -- 2301
		} -- 2301
	) -- 2301
	if not art:tryPlace( -- 2301
		"ink_song_paper", -- 2305
		"registry_song_paper", -- 2305
		midX, -- 2305
		midY, -- 2305
		cardW, -- 2305
		cardH, -- 2305
		{opacity = 0.98, layer = 1} -- 2305
	) then -- 2305
		uiDraw:drawRect( -- 2306
			Rect(cx, cy, cardW, cardH), -- 2306
			toColor(PALETTE.xuanPaper, 246), -- 2306
			1, -- 2306
			toColor(PALETTE.silkDim, 180) -- 2306
		) -- 2306
	end -- 2306
	fillRadialGlow( -- 2308
		uiGlow, -- 2308
		midX, -- 2308
		midY + 46, -- 2308
		240, -- 2308
		130, -- 2308
		Color(235, 224, 202, 14), -- 2308
		Color(235, 224, 202, 0), -- 2308
		14 -- 2308
	) -- 2308
	local padX = 46 -- 2311
	local padY = 36 -- 2312
	local inX = cx + padX -- 2313
	local inY = cy + padY -- 2314
	local inW = cardW - padX * 2 -- 2315
	local inH = cardH - padY * 2 -- 2316
	local redSilk = toColor(PALETTE.rouge, 118) -- 2317
	local redSilkFaint = toColor(PALETTE.rouge, 64) -- 2318
	uiInkDraw:drawRect( -- 2320
		Rect(inX, inY, inW, inH), -- 2320
		Color(0, 0, 0, 0), -- 2320
		0.9, -- 2320
		redSilk -- 2320
	) -- 2320
	uiInkDraw:drawRect( -- 2321
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 2321
		Color(0, 0, 0, 0), -- 2321
		0.55, -- 2321
		redSilkFaint -- 2321
	) -- 2321
	local headY = inY + inH - 28 -- 2324
	texts:put( -- 2325
		"md", -- 2325
		"北塔入塔登记簿 · 末页", -- 2325
		inX + 20, -- 2325
		headY, -- 2325
		toColor(PALETTE.xuanInk), -- 2325
		0, -- 2325
		0.5, -- 2325
		"Left", -- 2325
		2.4, -- 2325
		0.94, -- 2325
		0 -- 2325
	) -- 2325
	texts:put( -- 2326
		"xs", -- 2326
		"守望行记", -- 2326
		inX + inW - 20, -- 2326
		headY, -- 2326
		toColor(PALETTE.xuanInkSub), -- 2326
		1, -- 2326
		0.5, -- 2326
		"Right", -- 2326
		2, -- 2326
		0.78, -- 2326
		0 -- 2326
	) -- 2326
	uiInkDraw:drawSegment( -- 2327
		Vec2(inX + 14, headY - 22), -- 2327
		Vec2(inX + inW - 14, headY - 22), -- 2327
		0.85, -- 2327
		redSilk -- 2327
	) -- 2327
	local reunion = #p.endingLines >= 2 and p.endingLines[2] ~= "" or p.storyRoute == "soldier" -- 2330
	local row1Y = headY - 56 -- 2331
	texts:put( -- 2332
		"sm", -- 2332
		"肆拾壹   小满 · 持宁村所铜腰牌与手书 · 已入塔", -- 2332
		inX + 20, -- 2332
		row1Y, -- 2332
		toColor(PALETTE.xuanInk), -- 2332
		0, -- 2332
		0.5, -- 2332
		"Left", -- 2332
		0.8, -- 2332
		0.94, -- 2332
		0 -- 2332
	) -- 2332
	texts:put( -- 2333
		"xs", -- 2334
		reunion and "附注：兄妹并肩抵塔；怀铜腰牌、手书一纸。" or (("附注：" .. NEEDLE_NOTE_LINES[1]) .. " —— ") .. NEEDLE_NOTE_LINES[2], -- 2335
		inX + 20, -- 2336
		row1Y - 28, -- 2337
		toColor(PALETTE.xuanInkSub), -- 2338
		0, -- 2339
		0.5, -- 2340
		"Left", -- 2341
		0.6, -- 2342
		0.88, -- 2343
		0 -- 2344
	) -- 2344
	uiInkDraw:drawSegment( -- 2346
		Vec2(inX + 16, row1Y - 48), -- 2346
		Vec2(inX + inW - 16, row1Y - 48), -- 2346
		0.65, -- 2346
		redSilkFaint -- 2346
	) -- 2346
	local blankY = row1Y - 80 -- 2349
	local pulse = 0.66 + 0.34 * math.sin(self.time * 2.2) -- 2350
	if reunion then -- 2350
		texts:put( -- 2352
			"sm", -- 2352
			"肆拾贰   周戍 · 兄妹同行 · 已入塔", -- 2352
			inX + 20, -- 2352
			blankY, -- 2352
			toColor(PALETTE.xuanInk), -- 2352
			0, -- 2352
			0.5, -- 2352
			"Left", -- 2352
			0.8, -- 2352
			0.94, -- 2352
			0 -- 2352
		) -- 2352
		texts:put( -- 2353
			"xs", -- 2353
			"附注：门内断后脱身，同抵北塔值夜室。", -- 2353
			inX + 20, -- 2353
			blankY - 26, -- 2353
			toColor(PALETTE.xuanInkSub), -- 2353
			0, -- 2353
			0.5, -- 2353
			"Left", -- 2353
			0.6, -- 2353
			0.86, -- 2353
			0 -- 2353
		) -- 2353
	else -- 2353
		texts:put( -- 2355
			"sm", -- 2355
			"肆拾贰", -- 2355
			inX + 20, -- 2355
			blankY, -- 2355
			toColor(PALETTE.rouge), -- 2355
			0, -- 2355
			0.5, -- 2355
			"Left", -- 2355
			1, -- 2355
			0.92, -- 2355
			0 -- 2355
		) -- 2355
		uiInkDraw:drawSegment( -- 2356
			Vec2(inX + 94, blankY - 7), -- 2356
			Vec2(inX + inW - 116, blankY - 7), -- 2356
			0.95, -- 2356
			toColor(PALETTE.xuanInkSub, 155 * pulse) -- 2356
		) -- 2356
		texts:put( -- 2357
			"xs", -- 2357
			"（空行留待）", -- 2357
			inX + inW - 104, -- 2357
			blankY, -- 2357
			toColor(PALETTE.xuanInkSub), -- 2357
			0, -- 2357
			0.5, -- 2357
			"Left", -- 2357
			1, -- 2357
			0.82 * pulse, -- 2357
			0 -- 2357
		) -- 2357
	end -- 2357
	if p.phase == "tower-end" then -- 2357
		local signY = inY + 46 -- 2362
		texts:put( -- 2363
			"banner", -- 2363
			"向西守望", -- 2363
			midX - 18, -- 2363
			signY, -- 2363
			toColor(PALETTE.xuanInk), -- 2363
			0.5, -- 2363
			0.5, -- 2363
			"Center", -- 2363
			6.5, -- 2363
			0.92, -- 2363
			0 -- 2363
		) -- 2363
		drawLoneSeal( -- 2364
			uiInkDraw, -- 2364
			art, -- 2364
			texts, -- 2364
			"reg_lone_seal", -- 2364
			midX + 86, -- 2364
			signY, -- 2364
			22, -- 2364
			42, -- 2364
			"守", -- 2364
			"望", -- 2364
			PALETTE.sealRed, -- 2364
			PALETTE.sealText, -- 2364
			0.92, -- 2364
			4 -- 2364
		) -- 2364
		drawSilkVeil( -- 2366
			uiDraw, -- 2366
			art, -- 2366
			"reg_hint_veil", -- 2366
			midX, -- 2366
			cy - 28, -- 2366
			390, -- 2366
			32, -- 2366
			PALETTE.inkWash, -- 2366
			0.72, -- 2366
			0 -- 2366
		) -- 2366
		local rawEndHint = assistHintsEnabled and (inputMode == "kbm" and "按 E / 左键继续     ·     Esc 暂歇" or "按 E 再次启程     ·     Esc 暂歇") or "Esc 暂歇" -- 2367
		local endHint = getActiveTarget():adaptHintSentence(rawEndHint, inputMode, gamepadLayout) -- 2370
		texts:put( -- 2371
			"xs", -- 2371
			endHint, -- 2371
			midX, -- 2371
			cy - 28, -- 2371
			toColor(PALETTE.textMid), -- 2371
			0.5, -- 2371
			0.5, -- 2371
			"Center", -- 2371
			1.6, -- 2371
			0.92, -- 2371
			0.08 -- 2371
		) -- 2371
	end -- 2371
end -- 2278
function NarrativeRenderer.prototype.drawAreaBanner(self, uiDraw, uiInkDraw, art, texts, roomKey, w, h, safe) -- 2375
	if safe == nil then -- 2375
		safe = ZERO_SAFE_INSETS -- 2383
	end -- 2383
	local theme = themeOf(roomKey) -- 2385
	local t = self.bannerT / math.max(0.1, self.bannerMax) -- 2386
	local alpha = 1 -- 2387
	if t > 0.82 then -- 2387
		alpha = (1 - t) / 0.18 -- 2389
	elseif t < 0.3 then -- 2389
		alpha = t / 0.3 -- 2391
	end -- 2391
	alpha = math.max( -- 2393
		0, -- 2393
		math.min(1, alpha) -- 2393
	) -- 2393
	if alpha <= 0.02 then -- 2393
		return -- 2395
	end -- 2395
	local titleStr = self.customWatermarkTitle ~= "" and self.customWatermarkTitle or theme.titleZh -- 2398
	local subStr = self.customWatermarkSub ~= "" and self.customWatermarkSub or (theme.actCode .. " · ") .. theme.volumeTagZh -- 2399
	local rx = w - 26 - safe.right -- 2400
	local ty = h - 114 - safe.top -- 2401
	local tw = math.max( -- 2402
		visualTextWidth(titleStr, 20), -- 2402
		visualTextWidth(subStr, 14) -- 2402
	) + 34 -- 2402
	local cx = rx - tw * 0.5 + 8 -- 2403
	drawSilkVeil( -- 2405
		uiDraw, -- 2405
		art, -- 2405
		"banner_veil", -- 2405
		cx, -- 2405
		ty - 8, -- 2405
		tw + 16, -- 2405
		48, -- 2405
		PALETTE.inkWash, -- 2405
		0.62 * alpha, -- 2405
		-1 -- 2405
	) -- 2405
	drawHairline( -- 2406
		uiInkDraw, -- 2406
		art, -- 2406
		"banner_line", -- 2406
		cx, -- 2406
		ty - 10, -- 2406
		tw - 12, -- 2406
		PALETTE.silkDim, -- 2406
		0.52 * alpha, -- 2406
		false, -- 2406
		2 -- 2406
	) -- 2406
	local dotCol = (roomKey == "gate" or (string.find(titleStr, "北城门", nil, true) or 0) - 1 >= 0) and PALETTE.rouge or PALETTE.silkLine -- 2407
	drawBlossomDot( -- 2408
		uiInkDraw, -- 2408
		art, -- 2408
		"banner_mid_dot", -- 2408
		rx - tw + 22, -- 2408
		ty + 2, -- 2408
		7, -- 2408
		dotCol, -- 2408
		0.84 * alpha, -- 2408
		4 -- 2408
	) -- 2408
	texts:put( -- 2409
		"sm", -- 2409
		titleStr, -- 2409
		rx, -- 2409
		ty + 2, -- 2409
		toColor(PALETTE.textBright), -- 2409
		1, -- 2409
		0.5, -- 2409
		"Right", -- 2409
		1.4, -- 2409
		0.92 * alpha, -- 2409
		0.08 -- 2409
	) -- 2409
	texts:put( -- 2410
		"xs", -- 2410
		subStr, -- 2410
		rx, -- 2410
		ty - 20, -- 2410
		toColor(PALETTE.textMid), -- 2410
		1, -- 2410
		0.5, -- 2410
		"Right", -- 2410
		1.2, -- 2410
		0.78 * alpha, -- 2410
		0.06 -- 2410
	) -- 2410
end -- 2375
return ____exports -- 2375