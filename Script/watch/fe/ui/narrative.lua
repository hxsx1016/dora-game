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
local ____rooms = require("Script.watch.rooms") -- 11
local XIAOMAN_WORLD = ____rooms.XIAOMAN_WORLD -- 11
local ____platform = require("Script.watch.platform") -- 13
local ZERO_SAFE_INSETS = ____platform.ZERO_SAFE_INSETS -- 13
local ____dialogues = require("Script.watch.dialogues") -- 14
local MUTE_SFX_CAPTIONS = ____dialogues.MUTE_SFX_CAPTIONS -- 15
local NEEDLE_NOTE_LINES = ____dialogues.NEEDLE_NOTE_LINES -- 16
local dialogueById = ____dialogues.dialogueById -- 19
local dialogueTierOf = ____dialogues.dialogueTierOf -- 20
local speakerIdOf = ____dialogues.speakerIdOf -- 21
local ____target = require("Script.watch.target") -- 27
local getActiveTarget = ____target.getActiveTarget -- 27
local ____objective_guide = require("Script.watch.fe.objective_guide") -- 28
local resolveObjectiveGuide = ____objective_guide.resolveObjectiveGuide -- 28
local ____text_layout = require("Script.watch.fe.ui.text_layout") -- 30
local layoutBarkDialogue = ____text_layout.layoutBarkDialogue -- 31
local layoutCinematicDialogue = ____text_layout.layoutCinematicDialogue -- 32
local wrapBlock = ____text_layout.wrapBlock -- 33
local ____theme = require("Script.watch.fe.theme") -- 35
local PALETTE = ____theme.PALETTE -- 36
local drawBlossomDot = ____theme.drawBlossomDot -- 38
local drawDiamond = ____theme.drawDiamond -- 39
local drawHairline = ____theme.drawHairline -- 40
local drawLoneSeal = ____theme.drawLoneSeal -- 41
local drawMistCurve = ____theme.drawMistCurve -- 42
local drawSilkKeycap = ____theme.drawSilkKeycap -- 43
local drawSilkVeil = ____theme.drawSilkVeil -- 45
local fillRadialGlow = ____theme.fillRadialGlow -- 46
local themeOf = ____theme.themeOf -- 47
local toChineseUpper = ____theme.toChineseUpper -- 48
local toColor = ____theme.toColor -- 49
local visualTextWidth = ____theme.visualTextWidth -- 50
function ____exports.speakerAccentOf(sp, urgent) -- 53
	if urgent == nil then -- 53
		urgent = false -- 53
	end -- 53
	if urgent then -- 53
		return PALETTE.rouge -- 54
	end -- 54
	if sp == "zhoushu" then -- 54
		return PALETTE.cyan -- 55
	end -- 55
	if sp == "xiaoman" then -- 55
		return PALETTE.amber -- 56
	end -- 56
	if sp == "father" then -- 56
		return PALETTE.amberDim -- 57
	end -- 57
	if sp == "mother" then -- 57
		return PALETTE.rougeSoft -- 58
	end -- 58
	if sp == "raider" then -- 58
		return PALETTE.rouge -- 59
	end -- 59
	if sp == "guard" then -- 59
		return PALETTE.amberCore -- 60
	end -- 60
	if sp == "scavenger" then -- 60
		return PALETTE.silkDim -- 61
	end -- 61
	return PALETTE.silkLine -- 62
end -- 53
function ____exports.speakerSealOf(sp) -- 65
	if sp == "zhoushu" then -- 65
		return "兄" -- 66
	end -- 66
	if sp == "xiaoman" then -- 66
		return "妹" -- 67
	end -- 67
	if sp == "father" then -- 67
		return "父" -- 68
	end -- 68
	if sp == "mother" then -- 68
		return "母" -- 69
	end -- 69
	if sp == "raider" then -- 69
		return "寇" -- 70
	end -- 70
	if sp == "scavenger" then -- 70
		return "民" -- 71
	end -- 71
	if sp == "guard" then -- 71
		return "卒" -- 72
	end -- 72
	return "记" -- 73
end -- 65
local function speakerPortraitPath(sp) -- 76
	if sp == "zhoushu" then -- 76
		return { -- 78
			path = "assets/art/actors-hd.clip|soldier_idle", -- 78
			wScale = 0.44, -- 78
			hScale = 0.92, -- 78
			yOff = -2, -- 78
			smooth = false -- 78
		} -- 78
	end -- 78
	if sp == "xiaoman" then -- 78
		return { -- 81
			path = "assets/art/actors-hd.clip|child_idle", -- 81
			wScale = 0.42, -- 81
			hScale = 0.88, -- 81
			yOff = -2, -- 81
			smooth = false -- 81
		} -- 81
	end -- 81
	if sp == "guard" then -- 81
		return { -- 84
			path = "assets/art/sprites_fe.clip|tower_guard_lantern", -- 84
			wScale = 0.62, -- 84
			hScale = 0.88, -- 84
			yOff = -1, -- 84
			smooth = false -- 84
		} -- 84
	end -- 84
	if sp == "raider" then -- 84
		return { -- 87
			path = "assets/art/sprites.clip|enemy_idle", -- 87
			wScale = 0.56, -- 87
			hScale = 0.86, -- 87
			yOff = -1, -- 87
			smooth = false -- 87
		} -- 87
	end -- 87
	if sp == "scavenger" then -- 87
		return { -- 90
			path = "assets/art/sprites.clip|scavenger_idle", -- 90
			wScale = 0.36, -- 90
			hScale = 0.86, -- 90
			yOff = -1, -- 90
			smooth = false -- 90
		} -- 90
	end -- 90
	if sp == "father" then -- 90
		return { -- 93
			path = "assets/art/cutscene_story_parts.clip|prologue_father_hand", -- 93
			wScale = 0.86, -- 93
			hScale = 0.72, -- 93
			yOff = 0, -- 93
			smooth = true -- 93
		} -- 93
	end -- 93
	if sp == "mother" then -- 93
		return { -- 96
			path = "assets/art/cutscene_story_parts.clip|f01_mother_stitch", -- 96
			wScale = 0.86, -- 96
			hScale = 0.68, -- 96
			yOff = 0, -- 96
			smooth = true -- 96
		} -- 96
	end -- 96
	return nil -- 98
end -- 76
--- 绘制宋明水墨角色肖像小圆窗（供 A 级演出对白框与过场插件复用）
function ____exports.drawSpeakerPortrait(uiDraw, uiInkDraw, uiGlow, art, texts, speaker, cx, cy, size, alpha, urgent, slotPrefix) -- 102
	local a = math.max( -- 116
		0, -- 116
		math.min(1, alpha) -- 116
	) -- 116
	if a <= 0.02 then -- 116
		return -- 118
	end -- 118
	local accent = ____exports.speakerAccentOf(speaker, urgent) -- 120
	local half = size * 0.5 -- 121
	if uiGlow ~= nil then -- 121
		fillRadialGlow( -- 123
			uiGlow, -- 124
			cx, -- 125
			cy, -- 126
			half * 1.45, -- 127
			half * 1.35, -- 128
			toColor( -- 129
				accent, -- 129
				math.floor(52 * a + 0.5) -- 129
			), -- 129
			toColor(accent, 0), -- 130
			12 -- 131
		) -- 131
	end -- 131
	uiDraw:drawRect( -- 135
		Rect(cx - half, cy - half, size, size), -- 136
		Color( -- 137
			10, -- 137
			14, -- 137
			22, -- 137
			math.floor(238 * a + 0.5) -- 137
		), -- 137
		1.2, -- 138
		toColor( -- 139
			accent, -- 139
			math.floor(210 * a + 0.5) -- 139
		) -- 139
	) -- 139
	uiInkDraw:drawRect( -- 141
		Rect(cx - half + 3, cy - half + 3, size - 6, size - 6), -- 142
		Color(0, 0, 0, 0), -- 143
		0.65, -- 144
		toColor( -- 145
			PALETTE.silkDim, -- 145
			math.floor(118 * a + 0.5) -- 145
		) -- 145
	) -- 145
	local spriteSpec = speakerPortraitPath(speaker) -- 148
	if spriteSpec ~= nil then -- 148
		art:tryPlacePath( -- 150
			spriteSpec.path, -- 151
			(slotPrefix .. "_portrait_") .. speaker, -- 152
			cx, -- 153
			cy + spriteSpec.yOff, -- 154
			size * spriteSpec.wScale, -- 155
			size * spriteSpec.hScale, -- 156
			{ -- 157
				anchorX = 0.5, -- 158
				anchorY = 0.5, -- 159
				preserveAspect = true, -- 160
				smooth = spriteSpec.smooth, -- 161
				opacity = 0.96 * a, -- 162
				layer = 4 -- 163
			} -- 163
		) -- 163
	else -- 163
		texts:put( -- 167
			"md", -- 167
			____exports.speakerSealOf(speaker), -- 167
			cx, -- 167
			cy, -- 167
			toColor(accent), -- 167
			0.5, -- 167
			0.5, -- 167
			"Center", -- 167
			0, -- 167
			0.92 * a, -- 167
			0.08 -- 167
		) -- 167
	end -- 167
	local tagSize = 17 -- 171
	local tx = cx + half - tagSize * 0.5 + 2 -- 172
	local ty = cy - half + tagSize * 0.5 - 2 -- 173
	uiInkDraw:drawRect( -- 174
		Rect(tx - tagSize * 0.5, ty - tagSize * 0.5, tagSize, tagSize), -- 175
		Color( -- 176
			12, -- 176
			16, -- 176
			24, -- 176
			math.floor(244 * a + 0.5) -- 176
		), -- 176
		0.9, -- 177
		toColor( -- 178
			accent, -- 178
			math.floor(215 * a + 0.5) -- 178
		) -- 178
	) -- 178
	texts:put( -- 180
		"xs", -- 180
		____exports.speakerSealOf(speaker), -- 180
		tx, -- 180
		ty, -- 180
		toColor(urgent and PALETTE.crimsonCore or accent), -- 180
		0.5, -- 180
		0.5, -- 180
		"Center", -- 180
		0, -- 180
		0.98 * a, -- 180
		0.06 -- 180
	) -- 180
end -- 102
--- 绘制 A 级主线演出对白框（含左侧角色肖像窗、独立说话人名牌、21px 清晰正文与入场微弹）
function ____exports.drawCinematicDialoguePanel(uiDraw, uiInkDraw, uiGlow, art, texts, opts) -- 200
	local enterK = math.max( -- 208
		0, -- 208
		math.min(1, opts.elapsed / 0.16) -- 208
	) -- 208
	local ease = 1 - (1 - enterK) * (1 - enterK) -- 209
	local a = math.max( -- 210
		0, -- 210
		math.min(1, opts.alpha * (0.25 + 0.75 * ease)) -- 210
	) -- 210
	if a <= 0.02 or opts.text == "" then -- 210
		return -- 212
	end -- 212
	local urgent = opts.urgent == true -- 214
	local accent = ____exports.speakerAccentOf(opts.speaker, urgent) -- 215
	local hasSub = opts.subText ~= nil and opts.subText ~= "" and (opts.subAlpha or 1) > 0.02 -- 216
	local portraitSize = 52 -- 217
	local rightPad = 28 -- 218
	local lift = (1 - ease) * 8 -- 219
	local layout = layoutCinematicDialogue({ -- 221
		text = opts.text, -- 222
		who = opts.who, -- 223
		subText = opts.subText, -- 224
		hasSub = hasSub, -- 225
		cx = opts.cx, -- 226
		cy = opts.cy - lift, -- 227
		maxW = opts.maxW -- 228
	}) -- 228
	local panelW = layout.panelW -- 230
	local panelH = layout.panelH -- 231
	local leftX = layout.leftX -- 232
	local cy = layout.centerY -- 233
	drawSilkVeil( -- 236
		uiDraw, -- 236
		art, -- 236
		opts.slotPrefix .. "_veil", -- 236
		opts.cx, -- 236
		cy, -- 236
		panelW + 32, -- 236
		panelH + 8, -- 236
		urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 236
		0.92 * a, -- 236
		2 -- 236
	) -- 236
	uiInkDraw:drawRect( -- 237
		Rect(leftX, layout.bottomY, panelW, panelH), -- 238
		Color( -- 239
			10, -- 239
			13, -- 239
			21, -- 239
			math.floor(168 * a + 0.5) -- 239
		), -- 239
		1, -- 240
		toColor( -- 241
			accent, -- 241
			math.floor((urgent and 185 or 135) * a + 0.5) -- 241
		) -- 241
	) -- 241
	drawHairline( -- 243
		uiInkDraw, -- 243
		art, -- 243
		opts.slotPrefix .. "_top", -- 243
		opts.cx, -- 243
		layout.hairlineY, -- 243
		panelW * 0.76, -- 243
		accent, -- 243
		(urgent and 0.85 or 0.68) * a, -- 243
		true, -- 243
		3 -- 243
	) -- 243
	____exports.drawSpeakerPortrait( -- 246
		uiDraw, -- 247
		uiInkDraw, -- 248
		uiGlow, -- 249
		art, -- 250
		texts, -- 251
		opts.speaker, -- 252
		layout.portraitCx, -- 253
		layout.portraitCy, -- 254
		portraitSize, -- 255
		a, -- 256
		urgent, -- 257
		opts.slotPrefix -- 258
	) -- 258
	texts:put( -- 262
		"xs", -- 262
		layout.name, -- 262
		layout.textX, -- 262
		layout.nameY, -- 262
		toColor(urgent and PALETTE.crimsonCore or accent), -- 262
		0, -- 262
		0.5, -- 262
		"Left", -- 262
		2, -- 262
		0.96 * a, -- 262
		0.08 -- 262
	) -- 262
	local divX0 = layout.textX + layout.nameWidth -- 263
	local divX1 = leftX + panelW - rightPad -- 264
	if divX1 > divX0 + 24 then -- 264
		uiInkDraw:drawSegment( -- 266
			Vec2(divX0, layout.nameY), -- 266
			Vec2(divX1, layout.nameY), -- 266
			0.7, -- 266
			toColor( -- 266
				accent, -- 266
				math.floor(92 * a + 0.5) -- 266
			) -- 266
		) -- 266
	end -- 266
	local li = 0 -- 269
	do -- 269
		li = 0 -- 270
		while li < #layout.lines do -- 270
			texts:put( -- 271
				layout.font.bucket, -- 272
				layout.lines[li + 1], -- 273
				layout.textX, -- 274
				layout.bodyY[li + 1], -- 275
				toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 276
				0, -- 277
				0.5, -- 278
				"Left", -- 279
				layout.font.spacing, -- 280
				0.99 * a, -- 281
				0.08 -- 282
			) -- 282
			li = li + 1 -- 270
		end -- 270
	end -- 270
	if hasSub then -- 270
		local sa = math.max( -- 287
			0, -- 287
			math.min(1, opts.subAlpha or 1) -- 287
		) * a -- 287
		if #layout.subLines > 0 then -- 287
			local si = 0 -- 289
			do -- 289
				si = 0 -- 290
				while si < #layout.subLines do -- 290
					texts:put( -- 291
						"xs", -- 291
						layout.subLines[si + 1], -- 291
						layout.textX, -- 291
						layout.subYLines[si + 1], -- 291
						toColor(PALETTE.amberCore), -- 291
						0, -- 291
						0.5, -- 291
						"Left", -- 291
						0.9, -- 291
						0.94 * sa, -- 291
						0.08 -- 291
					) -- 291
					si = si + 1 -- 290
				end -- 290
			end -- 290
		else -- 290
			texts:put( -- 294
				"xs", -- 294
				layout.subText, -- 294
				layout.textX, -- 294
				layout.subY, -- 294
				toColor(PALETTE.amberCore), -- 294
				0, -- 294
				0.5, -- 294
				"Left", -- 294
				0.9, -- 294
				0.94 * sa, -- 294
				0.08 -- 294
			) -- 294
		end -- 294
	end -- 294
	local pulse = 0.55 + 0.45 * math.sin((opts.pulsePhase or opts.elapsed) * 3.8) -- 299
	drawBlossomDot( -- 300
		uiInkDraw, -- 300
		art, -- 300
		opts.slotPrefix .. "_dot", -- 300
		layout.dotX, -- 300
		layout.dotY, -- 300
		8, -- 300
		accent, -- 300
		0.8 * pulse * a, -- 300
		4 -- 300
	) -- 300
end -- 200
____exports.NarrativeRenderer = __TS__Class() -- 303
local NarrativeRenderer = ____exports.NarrativeRenderer -- 303
NarrativeRenderer.name = "NarrativeRenderer" -- 303
function NarrativeRenderer.prototype.____constructor(self) -- 303
	self.letterbox = 0 -- 305
	self.bannerT = 0 -- 307
	self.bannerMax = 2.8 -- 308
	self.wipeT = 0 -- 310
	self.lastRoomKey = "" -- 311
	self.time = 0 -- 312
	self.activeLineT = 0 -- 316
	self.activeLineElapsed = 0 -- 317
	self.activeLineSeq = 0 -- 318
	self.lastCuedSeq = 0 -- 319
	self.queuedLines = {} -- 320
	self.triggeredBeats = {} -- 321
	self.lastS2BoardOpen = false -- 322
	self.lastC1LatchRaised = false -- 323
	self.lastCartDocked = false -- 324
	self.lastEscortCalming = false -- 325
	self.lastFlashSeen = "" -- 326
	self.gateHoldCleared = false -- 327
	self.lastGatepathCarry = false -- 328
	self.lastProloguePhase = "" -- 329
	self.isCarryOverLine = false -- 331
	self.notePeekT = 0 -- 333
	self.lastRenderMode = "none" -- 335
	self.lastBubbleX = 0 -- 336
	self.lastBubbleY = 0 -- 337
	self.muteCaption = "" -- 339
	self.muteCaptionT = 0 -- 340
	self.lastGuideText = "" -- 342
	self.guideChangeT = 0 -- 343
	self.lastActorRole = "" -- 344
	self.roleSwitchT = 0 -- 345
	self.recentShotT = 0 -- 347
	self.lastStoryDialogCueKey = "" -- 349
	self.customWatermarkTitle = "" -- 352
	self.customWatermarkSub = "" -- 353
	self.towerDeskTalkFinished = false -- 355
end -- 303
function NarrativeRenderer.prototype.showZoneWatermark(self, titleZh, subZh) -- 357
	if subZh == nil then -- 357
		subZh = "" -- 357
	end -- 357
	if titleZh == "" or titleZh == self.customWatermarkTitle then -- 357
		return -- 359
	end -- 359
	self.customWatermarkTitle = titleZh -- 361
	self.customWatermarkSub = subZh -- 362
	self.bannerT = 2.4 -- 363
	self.bannerMax = 2.4 -- 364
end -- 357
function NarrativeRenderer.prototype.isCombatHot(self, p) -- 367
	if self.recentShotT > 0 then -- 367
		return true -- 369
	end -- 369
	local i = 0 -- 371
	do -- 371
		i = 0 -- 372
		while i < #p.enemies do -- 372
			local e = p.enemies[i + 1] -- 373
			if e.alive and (e.warnT > 0 or e.swingT ~= nil and e.swingT > 0) then -- 373
				return true -- 375
			end -- 375
			i = i + 1 -- 372
		end -- 372
	end -- 372
	return false -- 378
end -- 367
function NarrativeRenderer.prototype.onEnterRoom(self, roomKey, preserveCarryOver, skipWipe) -- 381
	if preserveCarryOver == nil then -- 381
		preserveCarryOver = false -- 381
	end -- 381
	if skipWipe == nil then -- 381
		skipWipe = false -- 381
	end -- 381
	local canCarry = preserveCarryOver and self.activeLine ~= nil and self.activeLine.id ~= "D23" and self.activeLineT > 0.25 and self.activeLineElapsed > 0.12 and roomKey ~= "gate" and roomKey ~= "tower" and roomKey ~= "museum" and roomKey ~= "prologue" -- 382
	self.lastRoomKey = roomKey -- 391
	self.bannerT = self.bannerMax -- 392
	self.wipeT = skipWipe and 0 or 1 -- 393
	if canCarry and self.activeLine ~= nil then -- 393
		self.activeLineT = math.min(self.activeLineT, 2.2) -- 395
		self.isCarryOverLine = true -- 396
	else -- 396
		self.activeLine = nil -- 398
		self.activeLineT = 0 -- 399
		self.activeLineElapsed = 0 -- 400
		self.isCarryOverLine = false -- 401
	end -- 401
	self.queuedLines = {} -- 403
	self.triggeredBeats = {} -- 404
	self.lastS2BoardOpen = false -- 405
	self.lastC1LatchRaised = false -- 406
	self.lastCartDocked = false -- 407
	self.lastEscortCalming = false -- 408
	self.lastFlashSeen = "" -- 409
	self.gateHoldCleared = false -- 410
	self.lastGatepathCarry = false -- 411
	self.lastProloguePhase = "" -- 412
	self.notePeekT = 0 -- 413
	self.lastRenderMode = "none" -- 414
	self.muteCaption = "" -- 415
	self.muteCaptionT = 0 -- 416
	self.lastGuideText = "" -- 417
	self.guideChangeT = 0 -- 418
	self.lastActorRole = "" -- 419
	self.roleSwitchT = 0 -- 420
	self.recentShotT = 0 -- 421
	self.lastStoryDialogCueKey = "" -- 422
	self.storyDialogLine = nil -- 423
	self.customWatermarkTitle = "" -- 424
	self.customWatermarkSub = "" -- 425
	self.bannerMax = 2.4 -- 426
	self.bannerT = 2.4 -- 427
	self.towerDeskTalkFinished = false -- 428
end -- 381
function NarrativeRenderer.prototype.setActiveLine(self, line) -- 431
	self.activeLine = line -- 432
	self.activeLineT = line ~= nil and line.duration or 0 -- 433
	self.activeLineElapsed = 0 -- 434
	self.isCarryOverLine = false -- 435
	if line ~= nil then -- 435
		self.activeLineSeq = self.activeLineSeq + 1 -- 437
	end -- 437
end -- 431
function NarrativeRenderer.prototype.getActiveDialogue(self) -- 442
	local line = self.storyDialogLine or self.activeLine -- 443
	return { -- 444
		id = line ~= nil and line.id or "", -- 445
		who = line ~= nil and line.who or "", -- 446
		text = line ~= nil and line.text or "", -- 447
		muteCaption = self.muteCaptionT > 0 and self.muteCaption or "", -- 448
		tier = line ~= nil and dialogueTierOf(line) or "", -- 449
		speaker = line ~= nil and speakerIdOf(line) or "" -- 450
	} -- 450
end -- 442
function NarrativeRenderer.prototype.getPresentationDebug(self) -- 455
	return { -- 456
		renderMode = self.lastRenderMode, -- 457
		bubbleX = self.lastBubbleX, -- 458
		bubbleY = self.lastBubbleY, -- 459
		notePeekT = self.notePeekT, -- 460
		isCarryOver = self.isCarryOverLine -- 461
	} -- 461
end -- 455
function NarrativeRenderer.prototype.triggerOnce(self, beatKey, lineIds, replaceCurrent) -- 465
	if replaceCurrent == nil then -- 465
		replaceCurrent = false -- 465
	end -- 465
	if self.triggeredBeats[beatKey] then -- 465
		return false -- 467
	end -- 467
	self.triggeredBeats[beatKey] = true -- 469
	if replaceCurrent or self.isCarryOverLine then -- 469
		self:setActiveLine(nil) -- 471
		self.queuedLines = {} -- 472
	end -- 472
	local i = 0 -- 474
	do -- 474
		i = 0 -- 475
		while i < #lineIds do -- 475
			local d = dialogueById(lineIds[i + 1]) -- 476
			if d ~= nil then -- 476
				if self.activeLine == nil then -- 476
					self:setActiveLine(d) -- 479
				else -- 479
					local ____self_queuedLines_0 = self.queuedLines -- 479
					____self_queuedLines_0[#____self_queuedLines_0 + 1] = d -- 481
				end -- 481
			end -- 481
			i = i + 1 -- 475
		end -- 475
	end -- 475
	return true -- 485
end -- 465
function NarrativeRenderer.prototype.showMuteCaption(self, key, duration) -- 488
	if duration == nil then -- 488
		duration = 1.9 -- 488
	end -- 488
	local txt = MUTE_SFX_CAPTIONS[key] -- 489
	if txt ~= nil and txt ~= "" then -- 489
		self.muteCaption = txt -- 491
		self.muteCaptionT = duration -- 492
	end -- 492
end -- 488
function NarrativeRenderer.prototype.stepScriptedBeats(self, p, events, interactPressed, audio) -- 496
	if interactPressed == nil then -- 496
		interactPressed = false -- 496
	end -- 496
	local key = p.room.key -- 497
	local ox = p.ox -- 498
	local px = p.player.x -- 499
	if events ~= nil then -- 499
		if events.knockPulse then -- 499
			self:showMuteCaption("knockTwo", 1.8) -- 504
		end -- 504
		if events.cartJustDocked then -- 504
			self:showMuteCaption("cartDock", 2) -- 507
		end -- 507
		if events.bottleLanded then -- 507
			local isBasin = (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 -- 510
			self:showMuteCaption(isBasin and "basinRing" or "brickClink", 2) -- 511
		end -- 511
		local ei = 0 -- 513
		do -- 513
			ei = 0 -- 514
			while ei < #events.rawEvents do -- 514
				local ev = events.rawEvents[ei + 1] -- 515
				if ev.name == "storyBeat" and ev.data.beat == "tower_door" then -- 515
					self:showMuteCaption("knockReply", 2) -- 517
				end -- 517
				ei = ei + 1 -- 514
			end -- 514
		end -- 514
	end -- 514
	if p.flash ~= "" and p.flash ~= self.lastFlashSeen then -- 514
		self.lastFlashSeen = p.flash -- 522
		if (string.find(p.flash, "枯枝", nil, true) or 0) - 1 >= 0 then -- 522
			self:showMuteCaption("twigSnap", 1.8) -- 524
		elseif (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 then -- 524
			self:showMuteCaption("basinRing", 1.8) -- 526
		elseif (string.find(p.flash, "砖", nil, true) or 0) - 1 >= 0 and (key == "village" or key == "xiaoman_journey") then -- 526
			self:showMuteCaption("brickClink", 1.8) -- 528
		end -- 528
	end -- 528
	local calmingNow = p.escort.state == "calming" -- 533
	if calmingNow and not self.lastEscortCalming then -- 533
		self:showMuteCaption("knockTwo", 2) -- 535
		self.triggeredBeats.calming_d04 = false -- 536
		self:triggerOnce("calming_d04", {"D04"}, true) -- 537
	end -- 537
	self.lastEscortCalming = calmingNow -- 539
	if key == "city_night" then -- 539
		if (string.find(p.phase, "prologue-", nil, true) or 0) - 1 == 0 then -- 539
			if p.phase == "prologue-wake" then -- 539
				if p.introTick < 120 then -- 539
					self:triggerOnce("p0_wake_father", {"D30"}, true) -- 545
				else -- 545
					self:triggerOnce("p0_wake_mother", {"D31"}, true) -- 546
				end -- 546
			elseif p.phase == "prologue-shadow" then -- 546
				if p.introTick < 90 then -- 546
					self:triggerOnce("p0_shadow_call", {"D32"}, true) -- 548
				else -- 548
					self:triggerOnce("p0_shadow_raider", {"D33"}, true) -- 549
				end -- 549
			elseif p.phase == "prologue-escape" then -- 549
				self:triggerOnce("p0_shadow_raider", {"D33"}) -- 551
				self:triggerOnce("p0_escape_cry", {"D34"}) -- 552
			elseif p.phase == "prologue-hide" then -- 552
				self.queuedLines = {} -- 554
				if self.activeLine ~= nil and self.activeLine.id ~= "D34" then -- 554
					self:setActiveLine(nil) -- 556
				elseif self.activeLine ~= nil and self.activeLineT > 0.65 then -- 556
					self.activeLineT = 0.65 -- 558
				end -- 558
			elseif p.phase == "prologue-wait" then -- 558
				self:triggerOnce("p1_call", {"D35", "D36"}, true) -- 561
			elseif p.phase == "prologue-give" then -- 561
				self:triggerOnce("p2_give", {"D01"}, true) -- 563
			elseif p.phase == "prologue-follow" then -- 563
				if interactPressed and px <= ox + 175 and math.abs(p.player.y) < 20 then -- 563
					self:triggerOnce("opt_pinwheel", {"OPT_PINWHEEL"}, true) -- 566
				end -- 566
			end -- 566
			return -- 569
		end -- 569
		if p.phase == "city-explore" then -- 569
			if px >= 660 and px < 940 then -- 569
				self:showZoneWatermark("周家后院 · 院门", "第壹幕 · 出院入市") -- 573
				self:triggerOnce("cn_out_yard", {"CITY_OUT_01"}) -- 574
				if interactPressed and px >= 700 and px <= 800 and math.abs(p.player.y) < 20 then -- 574
					self:triggerOnce("p3_well", {"D21", "D22"}, true) -- 576
				end -- 576
			elseif px >= 940 and px < 2740 then -- 576
				self:showZoneWatermark("城西集市 · 布行", "第壹幕 · 避战穿城") -- 579
				if px >= 1180 and px < 1460 then -- 579
					self:triggerOnce("cn_s1_standoff", {"D23", "D24"}) -- 581
				end -- 581
				local boardOpen = false -- 583
				local bi = 0 -- 584
				do -- 584
					bi = 0 -- 585
					while bi < #p.boxes do -- 585
						if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then -- 585
							boardOpen = true -- 587
							break -- 588
						end -- 588
						bi = bi + 1 -- 585
					end -- 585
				end -- 585
				if not boardOpen and px >= 1780 and px <= 1980 then -- 585
					self:triggerOnce("cn_s2_hint", {"D05"}) -- 592
				end -- 592
				if boardOpen and not self.lastS2BoardOpen then -- 592
					self:showMuteCaption("boardDrop", 2) -- 595
					self:triggerOnce("cn_s2_drop", {"D42"}, true) -- 596
				end -- 596
				self.lastS2BoardOpen = boardOpen -- 598
				if px >= 2340 then -- 598
					self:triggerOnce("cn_s1_after", {"D40", "D41"}) -- 600
				end -- 600
				if boardOpen and interactPressed and px >= 1910 and px <= 2040 and math.abs(p.player.y) < 20 then -- 600
					self:triggerOnce("opt_shadowdisc", {"OPT_SHADOWDISC"}, true) -- 603
				end -- 603
				if interactPressed and px >= 2360 and px <= 2520 and math.abs(p.player.y) < 20 then -- 603
					self:triggerOnce("opt_needlebox", {"OPT_NEEDLEBOX"}, true) -- 606
				end -- 606
			elseif px >= 2740 and px < 3880 then -- 606
				self:showZoneWatermark("石牌楼 · 候检院", "第壹幕 · 潜入粮棚") -- 609
				if px >= 2960 and px < 3420 then -- 609
					self:triggerOnce("cn_c1_enter", {"C1A", "C1B"}) -- 611
				end -- 611
				local latchRaised = p.run.c1Latch == true -- 613
				if latchRaised and not self.lastC1LatchRaised then -- 613
					self:showMuteCaption("latchOpen", 2) -- 615
					self:triggerOnce("cn_c1_latch", {"C1C"}, true) -- 616
				end -- 616
				self.lastC1LatchRaised = latchRaised -- 618
			elseif px >= 3880 and px < 5340 then -- 618
				self:showZoneWatermark("军粮棚 · 暗道", "第壹幕 · 推车抬闩") -- 620
				if not p.cartDocked and px >= 4400 then -- 620
					self:triggerOnce("cn_c2_groove", {"D07", "D43"}) -- 622
				end -- 622
				if p.cartDocked and not self.lastCartDocked then -- 622
					self:showMuteCaption("latchOpen", 2) -- 625
					self:triggerOnce("cn_c2_docked", {"D08"}, true) -- 626
				end -- 626
				self.lastCartDocked = p.cartDocked -- 628
			else -- 628
				self:showZoneWatermark("北城门 · 死守突围", "第壹幕终 · 双线分岔") -- 630
			end -- 630
			return -- 632
		end -- 632
		if (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 632
			self:showZoneWatermark("北城门 · 死守突围", "第壹幕终 · 双线分岔") -- 635
			if p.phase == "gate-idle" then -- 635
				self.gateHoldCleared = false -- 637
				self:triggerOnce("g1_winch", {"D59", "D60"}) -- 638
			elseif p.phase == "gate-hold" then -- 638
				if not self.gateHoldCleared then -- 638
					self.gateHoldCleared = true -- 641
					self:setActiveLine(nil) -- 642
					self.queuedLines = {} -- 643
				end -- 643
				if p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp then -- 643
					self:triggerOnce("g2_wound", {"GATE_WOUND", "GATE_WOUND_XM", "GATE_WOUND_ZS"}, true) -- 646
				end -- 646
			elseif p.phase == "gate-send" then -- 646
				local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 649
				self:triggerOnce("g3_farewell", gateWounded and ({"D10", "GATE_SEND_CHILD_XM", "GATE_SEND_CHILD_ZS"}) or ({"D10", "D45"}), true) -- 650
			elseif p.phase == "gate-farewell" or p.phase == "gate-count" then -- 650
				if self.activeLine ~= nil then -- 650
					self:setActiveLine(nil) -- 657
					self.queuedLines = {} -- 658
				end -- 658
			elseif p.phase == "gate-wait" then -- 658
				self:triggerOnce("g4_reunion_call", {"D48", "D49"}, true) -- 661
			elseif p.phase == "gate-hand" then -- 661
				if self.activeLine ~= nil then -- 661
					self:setActiveLine(nil) -- 664
					self.queuedLines = {} -- 665
				end -- 665
			end -- 665
			return -- 668
		end -- 668
	end -- 668
	if key == "north_road" then -- 668
		if px < 1900 then -- 668
			self:showZoneWatermark("城外残坊 · 北山道", "第贰幕 · 背负突围") -- 674
			self:triggerOnce("nr_start", {"G06A", "G06B"}) -- 675
			if p.carryOn and not self.lastGatepathCarry then -- 675
				self:triggerOnce("nr_carry", {"G06C", "D51"}, true) -- 677
			end -- 677
			self.lastGatepathCarry = p.carryOn -- 679
		elseif px < 3500 then -- 679
			self:showZoneWatermark("山腰避风棚 · 改制工台", "第贰幕 · 歇脚备械") -- 681
			if px >= 2460 and px <= 2780 then -- 681
				self:triggerOnce("nr_bench_hint", {"E3A", "E3B"}) -- 683
			end -- 683
			if events ~= nil and events.benchCrafted then -- 683
				local lineId = p.run.story.craftedWeapon == "lantern_gun" and "E3C_LANTERN" or "E3C" -- 686
				self:triggerOnce("nr_bench_crafted", {lineId}, true) -- 687
			end -- 687
		else -- 687
			self:showZoneWatermark("危崖破晓 · 赴北塔", "第贰幕终 · 最后冲刺") -- 690
			if px >= 3800 and px <= 4300 then -- 690
				self:triggerOnce("nr_cliff", {"E4A", "E4B"}) -- 692
			elseif px >= 4800 then -- 692
				self:triggerOnce("nr_dawn", {"E5A", "E5B"}) -- 694
			end -- 694
		end -- 694
		return -- 697
	end -- 697
	if key == "prologue" then -- 697
		if p.phase == "prologue-wake" then -- 697
			if p.introTick < 120 then -- 697
				self:triggerOnce("p0_wake_father", {"D30"}, true) -- 703
			else -- 703
				self:triggerOnce("p0_wake_mother", {"D31"}, true) -- 705
			end -- 705
		elseif p.phase == "prologue-shadow" then -- 705
			if p.introTick < 90 then -- 705
				self:triggerOnce("p0_shadow_call", {"D32"}, true) -- 709
			else -- 709
				self:triggerOnce("p0_shadow_raider", {"D33"}, true) -- 711
			end -- 711
		elseif p.phase == "prologue-escape" then -- 711
			self:triggerOnce("p0_shadow_raider", {"D33"}) -- 714
			self:triggerOnce("p0_escape_cry", {"D34"}) -- 715
		elseif p.phase == "prologue-hide" then -- 715
			self.queuedLines = {} -- 718
			if self.activeLine ~= nil and self.activeLine.id ~= "D34" then -- 718
				self:setActiveLine(nil) -- 720
			elseif self.activeLine ~= nil and self.activeLineT > 0.65 then -- 720
				self.activeLineT = 0.65 -- 722
			end -- 722
		elseif p.phase == "prologue-wait" then -- 722
			self:triggerOnce("p1_call", {"D35", "D36"}, true) -- 725
		elseif p.phase == "prologue-give" then -- 725
			self:triggerOnce("p2_give", {"D01", "D02", "D03"}, true) -- 728
		elseif p.phase == "prologue-follow" then -- 728
			if interactPressed and px >= ox + 420 and px <= ox + 560 and math.abs(p.player.y) < 20 then -- 728
				self:triggerOnce("p3_well", {"D21", "D22"}, true) -- 732
			end -- 732
			if interactPressed and px <= ox + 175 and math.abs(p.player.y) < 20 then -- 732
				if self:triggerOnce("opt_pinwheel", {"OPT_PINWHEEL"}, true) then -- 732
					if audio ~= nil then -- 732
						audio:playDiscoveryCue( -- 737
							"opt_pinwheel", -- 737
							"assets/audio/discover/opt_pinwheel.ogg", -- 737
							0.82, -- 737
							audio:panForWorldX(px) -- 737
						) -- 737
					end -- 737
				end -- 737
			end -- 737
		end -- 737
		return -- 741
	end -- 741
	if key == "s1-crossroad" then -- 741
		if px < ox + 260 then -- 741
			self:triggerOnce("s1_standoff", {"D23", "D24"}) -- 746
		elseif px >= ox + 380 and self.activeLine ~= nil and self.activeLine.id == "D23" then -- 746
			self:setActiveLine(nil) -- 749
			self.queuedLines = {} -- 750
		end -- 750
		if px >= ox + 920 then -- 750
			self:triggerOnce("s1_after_fight", {"D40", "D41"}) -- 753
		end -- 753
		return -- 755
	end -- 755
	if key == "s2-drygoods" then -- 755
		local boardOpen = false -- 759
		local bi = 0 -- 760
		do -- 760
			bi = 0 -- 761
			while bi < #p.boxes do -- 761
				if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then -- 761
					boardOpen = true -- 763
					break -- 764
				end -- 764
				bi = bi + 1 -- 761
			end -- 761
		end -- 761
		if not boardOpen and px >= ox + 290 and px <= ox + 520 then -- 761
			self:triggerOnce("s2_hint_board", {"D05"}) -- 768
		end -- 768
		if boardOpen and not self.lastS2BoardOpen then -- 768
			self:showMuteCaption("boardDrop", 2) -- 771
			self:triggerOnce("s2_board_drop", {"D42"}, true) -- 772
		end -- 772
		if boardOpen and interactPressed and px >= ox + 470 and px <= ox + 640 and math.abs(p.player.y) < 20 then -- 772
			if self:triggerOnce("opt_shadowdisc", {"OPT_SHADOWDISC"}, true) then -- 772
				if audio ~= nil then -- 772
					audio:playDiscoveryCue( -- 777
						"opt_shadowdisc", -- 777
						"assets/audio/discover/opt_shadowdisc.ogg", -- 777
						0.82, -- 777
						audio:panForWorldX(px) -- 777
					) -- 777
				end -- 777
			end -- 777
		end -- 777
		if interactPressed and px >= ox + 1280 and px <= ox + 1440 and math.abs(p.player.y) < 20 then -- 777
			if self:triggerOnce("opt_needlebox", {"OPT_NEEDLEBOX"}, true) then -- 777
				if audio ~= nil then -- 777
					audio:playDiscoveryCue( -- 783
						"opt_needlebox", -- 783
						"assets/audio/discover/opt_needlebox.ogg", -- 783
						0.84, -- 783
						audio:panForWorldX(px) -- 783
					) -- 783
				end -- 783
			end -- 783
		end -- 783
		self.lastS2BoardOpen = boardOpen -- 786
		return -- 787
	end -- 787
	if key == "s3-archway" then -- 787
		if px >= ox + 660 and p.partner.alive and math.abs(p.partner.x - px) <= 150 then -- 787
			self:triggerOnce("s3_rejoin", {"D06"}) -- 792
		end -- 792
		return -- 794
	end -- 794
	if key == "c1-yard" then -- 794
		if px >= ox + 220 and px <= ox + 640 then -- 794
			self:triggerOnce("c1_enter", {"C1A", "C1B"}) -- 799
		end -- 799
		local latchRaised = p.run.c1Latch == true -- 801
		if latchRaised and not self.lastC1LatchRaised then -- 801
			self:showMuteCaption("latchOpen", 2) -- 803
			self:triggerOnce("c1_latch", {"C1C"}, true) -- 804
		end -- 804
		self.lastC1LatchRaised = latchRaised -- 806
		return -- 807
	end -- 807
	if key == "c2-granary" then -- 807
		if not p.cartDocked and px >= ox + 260 then -- 807
			self:triggerOnce("c2_groove", {"D07", "D43"}) -- 812
		end -- 812
		if p.cartDocked and not self.lastCartDocked then -- 812
			self:showMuteCaption("latchOpen", 2) -- 815
			self:triggerOnce("c2_docked", {"D08"}, true) -- 816
		end -- 816
		self.lastCartDocked = p.cartDocked -- 818
		return -- 819
	end -- 819
	if key == "gate" then -- 819
		if p.phase == "gate-idle" then -- 819
			self.gateHoldCleared = false -- 824
			self:triggerOnce("g1_winch", {"D59", "D60"}) -- 826
		elseif p.phase == "gate-hold" then -- 826
			if not self.gateHoldCleared then -- 826
				self.gateHoldCleared = true -- 830
				self:setActiveLine(nil) -- 831
				self.queuedLines = {} -- 832
			end -- 832
			if p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp then -- 832
				self:triggerOnce("g2_wound", {"GATE_WOUND", "GATE_WOUND_XM", "GATE_WOUND_ZS"}, true) -- 835
			end -- 835
		elseif p.phase == "gate-send" then -- 835
			local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 839
			self:triggerOnce("g3_farewell", gateWounded and ({"D10", "GATE_SEND_CHILD_XM", "GATE_SEND_CHILD_ZS"}) or ({"D10", "D45"}), true) -- 840
		elseif p.phase == "gate-farewell" or p.phase == "gate-count" then -- 840
			if self.activeLine ~= nil then -- 840
				self:setActiveLine(nil) -- 848
				self.queuedLines = {} -- 849
			end -- 849
		elseif p.phase == "gate-wait" then -- 849
			self:triggerOnce("g4_reunion_call", {"D48", "D49"}, true) -- 852
		elseif p.phase == "gate-hand" then -- 852
			if self.activeLine ~= nil then -- 852
				self:setActiveLine(nil) -- 855
				self.queuedLines = {} -- 856
			end -- 856
		end -- 856
		return -- 859
	end -- 859
	if key == "gatepath" then -- 859
		self:triggerOnce("g06_north", {"G06A", "G06B"}) -- 863
		local carryingNow = p.phase == "gatepath-carry" or p.carryOn -- 864
		if carryingNow and not self.lastGatepathCarry then -- 864
			self:triggerOnce("g06_carry", {"G06C", "D51", "D52"}, true) -- 866
		end -- 866
		self.lastGatepathCarry = carryingNow -- 868
		return -- 869
	end -- 869
	if key == "escort1" then -- 869
		if px >= ox + 170 and px <= ox + 460 then -- 869
			self:triggerOnce("e1_start", {"E1A", "E1B"}) -- 875
		end -- 875
		return -- 877
	end -- 877
	if key == "escort2" then -- 877
		if px >= ox + 220 and px <= ox + 520 then -- 877
			self:triggerOnce("e2_granary", {"E2A", "E2B"}) -- 882
		end -- 882
		return -- 884
	end -- 884
	if key == "escort3" then -- 884
		if px >= ox + 440 and px <= ox + 710 then -- 884
			self:triggerOnce("e3_bench_rest", {"E3A", "E3B"}) -- 889
		end -- 889
		if events ~= nil and events.benchCrafted then -- 889
			local lineId = p.run.story.craftedWeapon == "lantern_gun" and "E3C_LANTERN" or "E3C" -- 892
			self:triggerOnce("e3_bench_crafted", {lineId}, true) -- 893
		end -- 893
		return -- 895
	end -- 895
	if key == "escort4" then -- 895
		if px >= ox + 190 and px <= ox + 460 then -- 895
			self:triggerOnce("e4_cliff", {"E4A", "E4B"}) -- 900
		end -- 900
		return -- 902
	end -- 902
	if key == "escort5" then -- 902
		if px >= ox + 180 and px <= ox + 420 then -- 902
			self:triggerOnce("e5_dawn", {"E5A", "E5B"}) -- 907
		end -- 907
		return -- 909
	end -- 909
	if key == "xiaoman_journey" then -- 909
		local outOx = XIAOMAN_WORLD.outsideOffset -- 913
		local vilOx = XIAOMAN_WORLD.villageOffset -- 914
		local forOx = XIAOMAN_WORLD.forestOffset -- 915
		local towOx = XIAOMAN_WORLD.towerOffset -- 916
		if px < XIAOMAN_WORLD.outsideEndX then -- 916
			self:showZoneWatermark("北城门外 · 城外栈台", "第贰幕 · 独行赴塔") -- 919
			if not p.cartDocked and px >= outOx + 170 and px <= outOx + 280 then -- 919
				self:triggerOnce("o1_gate_silent", {"O1_GATE_SILENT"}) -- 921
			end -- 921
			local redClothBeat = events ~= nil and __TS__ArraySome( -- 923
				events.storyBeats, -- 923
				function(____, b) return b.beat == "red_cart_memory" end -- 923
			) -- 923
			if redClothBeat then -- 923
				self:triggerOnce("o2_red_cloth", {"O2_RED_CLOTH"}, true) -- 925
			end -- 925
			if px >= outOx + 760 and px <= outOx + 1020 then -- 925
				self:triggerOnce("o3_salt_wind", {"O3_WIND"}) -- 928
			end -- 928
			if interactPressed and px >= outOx + 830 and px <= outOx + 950 and math.abs(p.player.y) < 20 then -- 928
				if self:triggerOnce("opt_shell", {"OPT_SHELL"}, true) then -- 928
					if audio ~= nil then -- 928
						audio:playDiscoveryCue( -- 932
							"opt_shell", -- 932
							"assets/audio/discover/opt_shell_chime.ogg", -- 932
							0.86, -- 932
							audio:panForWorldX(px) -- 932
						) -- 932
					end -- 932
				end -- 932
			end -- 932
		elseif px < XIAOMAN_WORLD.culvertX1 then -- 932
			self:showZoneWatermark("废弃空村 · 砖拱暗渠", "第贰幕 · 桌下避影") -- 936
			if not p.passed and px >= vilOx + 170 and px <= vilOx + 420 then -- 936
				self:triggerOnce("v1_scav_motives", {"V1_SCAV"}) -- 938
			end -- 938
			if not p.passed and p.player.crouch and px >= XIAOMAN_WORLD.villageTableX0 - 8 and px <= XIAOMAN_WORLD.villageTableX1 + 4 then -- 938
				if not self.triggeredBeats.v2_undertable_fear then -- 938
					self:showMuteCaption("knockTwo", 1.8) -- 942
				end -- 942
				self:triggerOnce("v2_undertable_fear", {"V2_UNDERTABLE"}) -- 944
			end -- 944
			if p.passed and px >= vilOx + 550 and px <= XIAOMAN_WORLD.culvertX1 then -- 944
				self:triggerOnce("v3_grate_ask", {"D27", "D28", "D29", "V3_DENIAL"}, true) -- 947
			end -- 947
		elseif px < XIAOMAN_WORLD.towerApproachX and (string.find(p.phase, "tower-", nil, true) or 0) - 1 ~= 0 then -- 947
			self:showZoneWatermark("北塔密林 · 溪湾望灯", "第贰幕 · 夜松潜行") -- 950
			if px >= forOx + 680 and px <= forOx + 1080 then -- 950
				self:triggerOnce("f2_forest_lonely", {"F2_LONELY"}) -- 952
			end -- 952
			local waterBeat = events ~= nil and __TS__ArraySome( -- 954
				events.storyBeats, -- 954
				function(____, b) return b.beat == "water_lantern" end -- 954
			) -- 954
			if waterBeat or px >= forOx + 1190 then -- 954
				self:triggerOnce("f4_creek_lamp", {"F4_CREEK"}) -- 956
			end -- 956
			if interactPressed and px >= XIAOMAN_WORLD.forestBurrowX0 and px <= XIAOMAN_WORLD.forestBurrowX1 + 20 and p.player.crouch then -- 956
				if self:triggerOnce("opt_hollow", {"OPT_HOLLOW"}, true) then -- 956
					if audio ~= nil then -- 956
						audio:playDiscoveryCue( -- 960
							"opt_hollow", -- 960
							"assets/audio/discover/opt_hollow_leaves.ogg", -- 960
							0.82, -- 960
							audio:panForWorldX(px) -- 960
						) -- 960
					end -- 960
				end -- 960
			end -- 960
		else -- 960
			if p.phase == "tower-wait" then -- 960
				self:showZoneWatermark("北塔门廊 · 孤灯犹明", "终章 · 向西守望") -- 965
				if interactPressed and px >= towOx + 300 and px <= towOx + 385 then -- 965
					if self:triggerOnce("opt_lantern", {"OPT_LANTERN"}, true) then -- 965
						if audio ~= nil then -- 965
							audio:playDiscoveryCue( -- 968
								"opt_lantern", -- 968
								"assets/audio/discover/opt_lantern_steady.ogg", -- 968
								0.84, -- 968
								audio:panForWorldX(px) -- 968
							) -- 968
						end -- 968
					end -- 968
				end -- 968
			elseif p.phase == "tower-enter" then -- 968
				self:triggerOnce("t2_knock", {"D14", "D15"}, true) -- 972
			elseif p.phase == "tower-desk" then -- 972
				self:triggerOnce("t3_child_talk", {"D16", "D17", "D63", "D64"}) -- 974
			end -- 974
		end -- 974
		return -- 977
	end -- 977
	if key == "outside" then -- 977
		if not p.cartDocked and px >= ox + 170 and px <= ox + 280 then -- 977
			self:triggerOnce("o1_gate_silent", {"O1_GATE_SILENT"}) -- 983
		end -- 983
		local redClothBeat = events ~= nil and __TS__ArraySome( -- 985
			events.storyBeats, -- 985
			function(____, b) return b.beat == "red_cart_memory" end -- 985
		) -- 985
		if redClothBeat then -- 985
			self:triggerOnce("o2_red_cloth", {"O2_RED_CLOTH"}, true) -- 987
		end -- 987
		if px >= ox + 760 and px <= ox + 1020 then -- 987
			self:triggerOnce("o3_salt_wind", {"O3_WIND"}) -- 990
		end -- 990
		if interactPressed and px >= ox + 830 and px <= ox + 950 and math.abs(p.player.y) < 20 then -- 990
			if self:triggerOnce("opt_shell", {"OPT_SHELL"}, true) then -- 990
				if audio ~= nil then -- 990
					audio:playDiscoveryCue( -- 994
						"opt_shell", -- 994
						"assets/audio/discover/opt_shell_chime.ogg", -- 994
						0.86, -- 994
						audio:panForWorldX(px) -- 994
					) -- 994
				end -- 994
			end -- 994
		end -- 994
		return -- 997
	end -- 997
	if key == "village" then -- 997
		if not p.passed and px >= ox + 170 and px <= ox + 420 then -- 997
			self:triggerOnce("v1_scav_motives", {"V1_SCAV"}) -- 1003
		end -- 1003
		if not p.passed and p.player.crouch and px >= ox + 296 and px <= ox + 420 then -- 1003
			if not self.triggeredBeats.v2_undertable_fear then -- 1003
				self:showMuteCaption("knockTwo", 1.8) -- 1008
			end -- 1008
			self:triggerOnce("v2_undertable_fear", {"V2_UNDERTABLE"}) -- 1010
		end -- 1010
		if p.passed and px >= ox + 550 and px <= ox + 690 then -- 1010
			self:triggerOnce("v3_grate_ask", {"D27", "D28", "D29", "V3_DENIAL"}, true) -- 1014
		end -- 1014
		return -- 1016
	end -- 1016
	if key == "forest" then -- 1016
		if px >= ox + 680 and px <= ox + 1080 then -- 1016
			self:triggerOnce("f2_forest_lonely", {"F2_LONELY"}) -- 1022
		end -- 1022
		local waterBeat = events ~= nil and __TS__ArraySome( -- 1025
			events.storyBeats, -- 1025
			function(____, b) return b.beat == "water_lantern" end -- 1025
		) -- 1025
		if waterBeat or px >= ox + 1190 then -- 1025
			self:triggerOnce("f4_creek_lamp", {"F4_CREEK"}) -- 1027
		end -- 1027
		if interactPressed and px >= ox + 300 and px <= ox + 400 and p.player.crouch then -- 1027
			if self:triggerOnce("opt_hollow", {"OPT_HOLLOW"}, true) then -- 1027
				if audio ~= nil then -- 1027
					audio:playDiscoveryCue( -- 1031
						"opt_hollow", -- 1031
						"assets/audio/discover/opt_hollow_leaves.ogg", -- 1031
						0.82, -- 1031
						audio:panForWorldX(px) -- 1031
					) -- 1031
				end -- 1031
			end -- 1031
		end -- 1031
		return -- 1034
	end -- 1034
	if key == "tower" then -- 1034
		if p.phase == "tower-wait" and interactPressed and px >= ox + 300 and px <= ox + 385 then -- 1034
			if self:triggerOnce("opt_lantern", {"OPT_LANTERN"}, true) then -- 1034
				if audio ~= nil then -- 1034
					audio:playDiscoveryCue( -- 1041
						"opt_lantern", -- 1041
						"assets/audio/discover/opt_lantern_steady.ogg", -- 1041
						0.84, -- 1041
						audio:panForWorldX(px) -- 1041
					) -- 1041
				end -- 1041
			end -- 1041
		elseif p.phase == "tower-enter" then -- 1041
			self:triggerOnce("t2_knock", {"D14", "D15"}, true) -- 1045
		elseif p.phase == "tower-desk" then -- 1045
			if p.storyRoute == "soldier" then -- 1045
				self:triggerOnce("t3_soldier_talk", { -- 1048
					"D53", -- 1048
					"D54", -- 1048
					"D16", -- 1048
					"D17", -- 1048
					"D63", -- 1048
					"D64" -- 1048
				}) -- 1048
			else -- 1048
				self:triggerOnce("t3_child_talk", {"D16", "D17", "D63", "D64"}) -- 1051
			end -- 1051
		elseif p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 then -- 1051
			self:triggerOnce("t3_reunion_end", {"D55", "D56", "D65"}, true) -- 1055
		end -- 1055
	end -- 1055
end -- 496
function NarrativeRenderer.prototype.speakerWorldX(self, p, line) -- 1060
	local sp = speakerIdOf(line) -- 1061
	if sp == "zhoushu" then -- 1061
		if not p.childMode then -- 1061
			return p.player.x -- 1063
		end -- 1063
		return p.partner.alive and p.partner.x or nil -- 1064
	end -- 1064
	if sp == "xiaoman" then -- 1064
		if p.childMode then -- 1064
			return p.player.x -- 1067
		end -- 1067
		if p.carryOn then -- 1067
			return p.player.x -- 1068
		end -- 1068
		return p.partner.alive and p.partner.x or p.player.x -- 1069
	end -- 1069
	if sp == "raider" then -- 1069
		local bestX -- 1072
		local bestDist = 1000000000 -- 1073
		local i = 0 -- 1074
		do -- 1074
			i = 0 -- 1075
			while i < #p.enemies do -- 1075
				local e = p.enemies[i + 1] -- 1076
				if e.alive then -- 1076
					local d = math.abs(e.x - p.player.x) -- 1078
					if d < bestDist then -- 1078
						bestDist = d -- 1080
						bestX = e.x -- 1081
					end -- 1081
				end -- 1081
				i = i + 1 -- 1075
			end -- 1075
		end -- 1075
		return bestX -- 1085
	end -- 1085
	if sp == "scavenger" then -- 1085
		return p.scavX > 0 and p.scavX or p.ox + 520 -- 1088
	end -- 1088
	if sp == "guard" then -- 1088
		return p.ox + 600 -- 1091
	end -- 1091
	return nil -- 1093
end -- 1060
function NarrativeRenderer.prototype.update(self, dt, p, events, interactPressed, audio) -- 1096
	if interactPressed == nil then -- 1096
		interactPressed = false -- 1096
	end -- 1096
	self.time = self.time + dt -- 1097
	if self.lastRoomKey ~= p.room.key then -- 1097
		self:onEnterRoom(p.room.key) -- 1099
	end -- 1099
	if self.muteCaptionT > 0 then -- 1099
		self.muteCaptionT = math.max(0, self.muteCaptionT - dt) -- 1102
	end -- 1102
	if events ~= nil and (events.shotFired or events.playerHit) then -- 1102
		self.recentShotT = 1.6 -- 1105
	elseif self.recentShotT > 0 then -- 1105
		self.recentShotT = math.max(0, self.recentShotT - dt) -- 1107
	end -- 1107
	if p:isStoryDialogActive() then -- 1107
		local curId = p:getCurrentStoryDialogId() -- 1112
		local d = dialogueById(curId) -- 1113
		self.storyDialogLine = d -- 1114
		local cueTag = (((p.storyDialogKey .. "#") .. tostring(p.storyDialogIdx)) .. ":") .. curId -- 1115
		if audio ~= nil and cueTag ~= self.lastStoryDialogCueKey then -- 1115
			self.lastStoryDialogCueKey = cueTag -- 1117
			if d ~= nil and d.voiced ~= true then -- 1117
				audio:playDialogueCue( -- 1119
					speakerIdOf(d), -- 1119
					self:speakerWorldX(p, d), -- 1119
					d.urgent == true -- 1119
				) -- 1119
			end -- 1119
		end -- 1119
		local target = 0.65 -- 1122
		self.letterbox = self.letterbox + (target - self.letterbox) * math.min(1, dt * 5) -- 1123
		if self.bannerT > 0 then -- 1123
			self.bannerT = math.max(0, self.bannerT - dt) -- 1125
		end -- 1125
		if self.wipeT > 0 then -- 1125
			self.wipeT = math.max(0, self.wipeT - dt * 2.4) -- 1128
		end -- 1128
		return -- 1130
	end -- 1130
	self.lastStoryDialogCueKey = "" -- 1132
	self.storyDialogLine = nil -- 1133
	local hadActiveLine = self.activeLine ~= nil -- 1135
	if self.activeLine ~= nil then -- 1135
		local holdBark = dialogueTierOf(self.activeLine) == "bark" and self.activeLine.urgent ~= true and self:isCombatHot(p) -- 1137
		if not holdBark then -- 1137
			self.activeLineElapsed = self.activeLineElapsed + dt -- 1141
			self.activeLineT = self.activeLineT - dt -- 1142
			if self.activeLineT <= 0 then -- 1142
				local next = table.remove(self.queuedLines, 1) -- 1144
				self:setActiveLine(next) -- 1145
			end -- 1145
		end -- 1145
	end -- 1145
	self:stepScriptedBeats(p, events, interactPressed, audio) -- 1149
	if (p.room.key == "tower" or p.room.key == "xiaoman_journey") and p.phase == "tower-desk" and not p.towerHanded then -- 1149
		local deskTalkStarted = self.triggeredBeats.t3_child_talk == true or self.triggeredBeats.t3_soldier_talk == true -- 1153
		if deskTalkStarted and hadActiveLine and self.activeLine == nil and #self.queuedLines == 0 and not self.towerDeskTalkFinished then -- 1153
			self.towerDeskTalkFinished = true -- 1155
			self.guideChangeT = 0.45 -- 1156
		end -- 1156
	else -- 1156
		self.towerDeskTalkFinished = false -- 1159
	end -- 1159
	if audio ~= nil and self.activeLine ~= nil and self.activeLineSeq ~= self.lastCuedSeq then -- 1159
		self.lastCuedSeq = self.activeLineSeq -- 1164
		if self.activeLine.voiced ~= true then -- 1164
			audio:playDialogueCue( -- 1166
				speakerIdOf(self.activeLine), -- 1167
				self:speakerWorldX(p, self.activeLine), -- 1168
				self.activeLine.urgent == true -- 1169
			) -- 1169
		end -- 1169
	end -- 1169
	local wantCinema = (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-give" or (p.room.key == "gate" or p.room.key == "city_night") and (p.phase == "gate-farewell" or p.phase == "gate-count" or p.phase == "gate-wait" or p.phase == "gate-hand") or p.reloadOpen or (p.room.key == "tower" or p.room.key == "xiaoman_journey") and (p.phase == "tower-knock" or p.phase == "tower-given" or p.phase == "tower-end") or p.room.key == "museum" and (p.phase == "museum-return" or p.phase == "museum-knock" or p.phase == "museum-done") -- 1175
	local target = wantCinema and 1 or 0 -- 1181
	self.letterbox = self.letterbox + (target - self.letterbox) * math.min(1, dt * 4.5) -- 1182
	if (p.room.key == "tower" or p.room.key == "xiaoman_journey") and (string.find(p.phase, "tower-", nil, true) or 0) - 1 == 0 and p.phase ~= "tower-wait" then -- 1182
		self.bannerT = 0 -- 1186
	end -- 1186
	if p.room.key == "prologue" or p.room.key == "city_night" then -- 1186
		if self.lastProloguePhase == "prologue-give" and p.phase == "prologue-follow" then -- 1186
			self.notePeekT = 2.8 -- 1191
		end -- 1191
		self.lastProloguePhase = p.phase -- 1193
	end -- 1193
	if self.notePeekT > 0 then -- 1193
		self.notePeekT = math.max(0, self.notePeekT - dt) -- 1196
	end -- 1196
	if self.bannerT > 0 then -- 1196
		self.bannerT = math.max(0, self.bannerT - dt) -- 1199
	end -- 1199
	if self.wipeT > 0 then -- 1199
		self.wipeT = math.max(0, self.wipeT - dt * 2.4) -- 1202
	end -- 1202
	if self.guideChangeT > 0 then -- 1202
		self.guideChangeT = math.max(0, self.guideChangeT - dt) -- 1205
	end -- 1205
	if self.roleSwitchT > 0 then -- 1205
		self.roleSwitchT = math.max(0, self.roleSwitchT - dt) -- 1208
	end -- 1208
end -- 1096
function NarrativeRenderer.prototype.drawPortraitBandGuidance(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, hasRouteTrackTop, precomputedGuide) -- 1216
	if hasRouteTrackTop == nil then -- 1216
		hasRouteTrackTop = false -- 1229
	end -- 1229
	if p.paused or p.craftBench.active or p.reloadOpen and p.room.key ~= "tutorial" or p:isStoryDialogActive() then -- 1229
		return -- 1233
	end -- 1233
	local bandCy = math.max(122, h * 0.5) -- 1237
	if self.activeLine ~= nil then -- 1237
		local dlgCy = math.max( -- 1239
			44, -- 1239
			math.min(64, h * 0.16) -- 1239
		) -- 1239
		local dlgMaxW = w - 40 - safe.left - safe.right -- 1240
		local probe = layoutCinematicDialogue({ -- 1241
			text = self.activeLine.text, -- 1242
			who = self.activeLine.who, -- 1243
			hasSub = false, -- 1244
			cx = w * 0.5, -- 1245
			cy = dlgCy, -- 1246
			maxW = dlgMaxW -- 1247
		}) -- 1247
		if probe.topY + 18 > bandCy - 22 then -- 1247
			return -- 1250
		end -- 1250
	end -- 1250
	self:drawGuidanceStrip( -- 1253
		uiDraw, -- 1254
		uiInkDraw, -- 1255
		uiGlow, -- 1256
		art, -- 1257
		texts, -- 1258
		p, -- 1259
		w, -- 1260
		h, -- 1261
		assistHintsEnabled, -- 1262
		inputMode, -- 1263
		gamepadLayout, -- 1264
		safe, -- 1265
		hasRouteTrackTop, -- 1266
		precomputedGuide, -- 1267
		true, -- 1268
		bandCy, -- 1269
		w - 40 - safe.left - safe.right -- 1270
	) -- 1270
end -- 1216
function NarrativeRenderer.prototype.drawPortraitBandDialogue(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe) -- 1278
	if p.paused then -- 1278
		return -- 1292
	end -- 1292
	if p:isStoryDialogActive() then -- 1292
		self:drawInteractiveStoryDialog( -- 1295
			uiDraw, -- 1295
			uiInkDraw, -- 1295
			uiGlow, -- 1295
			art, -- 1295
			texts, -- 1295
			p, -- 1295
			w, -- 1295
			h, -- 1295
			inputMode, -- 1295
			gamepadLayout, -- 1295
			safe, -- 1295
			math.max(50, h * 0.18) -- 1295
		) -- 1295
		return -- 1296
	end -- 1296
	if self.activeLine == nil then -- 1296
		return -- 1299
	end -- 1299
	local sp = speakerIdOf(self.activeLine) -- 1301
	local tier = dialogueTierOf(self.activeLine) -- 1302
	if tier == "bark" and self.activeLine.urgent ~= true and self:isCombatHot(p) then -- 1302
		return -- 1304
	end -- 1304
	local cx = w * 0.5 -- 1306
	local cy = math.max( -- 1307
		44, -- 1307
		math.min(70, h * 0.16) -- 1307
	) -- 1307
	____exports.drawCinematicDialoguePanel( -- 1308
		uiDraw, -- 1308
		uiInkDraw, -- 1308
		uiGlow, -- 1308
		art, -- 1308
		texts, -- 1308
		{ -- 1308
			speaker = sp, -- 1309
			who = self.activeLine.who, -- 1310
			text = self.activeLine.text, -- 1311
			alpha = 0.98, -- 1312
			elapsed = self.activeLineElapsed, -- 1313
			cx = cx, -- 1314
			cy = cy, -- 1315
			maxW = w - 56 - safe.left - safe.right, -- 1316
			slotPrefix = "band_dlg", -- 1317
			pulsePhase = self.time -- 1318
		} -- 1318
	) -- 1318
end -- 1278
function NarrativeRenderer.prototype.draw(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, cam, uiScale, worldPromptActive, in3D, hasRouteTrackTop, precomputedGuide, skipDialogForBand) -- 1322
	if assistHintsEnabled == nil then -- 1322
		assistHintsEnabled = true -- 1331
	end -- 1331
	if inputMode == nil then -- 1331
		inputMode = "kbm" -- 1332
	end -- 1332
	if gamepadLayout == nil then -- 1332
		gamepadLayout = "xbox" -- 1333
	end -- 1333
	if safe == nil then -- 1333
		safe = ZERO_SAFE_INSETS -- 1334
	end -- 1334
	if uiScale == nil then -- 1334
		uiScale = 1 -- 1336
	end -- 1336
	if worldPromptActive == nil then -- 1336
		worldPromptActive = false -- 1337
	end -- 1337
	if in3D == nil then -- 1337
		in3D = false -- 1338
	end -- 1338
	if hasRouteTrackTop == nil then -- 1338
		hasRouteTrackTop = false -- 1339
	end -- 1339
	if skipDialogForBand == nil then -- 1339
		skipDialogForBand = false -- 1342
	end -- 1342
	if self.letterbox > 0.01 then -- 1342
		local barH = math.floor(70 * self.letterbox + 0.5) -- 1346
		uiDraw:drawRect( -- 1347
			Rect(0, h - barH, w, barH), -- 1347
			Color(8, 10, 16, 242) -- 1347
		) -- 1347
		uiDraw:drawRect( -- 1348
			Rect(0, 0, w, barH), -- 1348
			Color(8, 10, 16, 242) -- 1348
		) -- 1348
		uiInkDraw:drawSegment( -- 1349
			Vec2(0, h - barH), -- 1349
			Vec2(w, h - barH), -- 1349
			0.7, -- 1349
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 1349
		) -- 1349
		uiInkDraw:drawSegment( -- 1350
			Vec2(0, barH), -- 1350
			Vec2(w, barH), -- 1350
			0.7, -- 1350
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 1350
		) -- 1350
	end -- 1350
	if not in3D and (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-count" then -- 1350
		self:drawGateCountOverlay( -- 1355
			uiDraw, -- 1355
			uiInkDraw, -- 1355
			art, -- 1355
			texts, -- 1355
			p, -- 1355
			w, -- 1355
			h -- 1355
		) -- 1355
	end -- 1355
	local showRegistry = not in3D and p.room.key == "tower" and (p.phase == "tower-end" or p.phase == "tower-given" and p.phaseTick >= 120) -- 1359
	if showRegistry then -- 1359
		self:drawTowerRegistryCard( -- 1361
			uiDraw, -- 1361
			uiInkDraw, -- 1361
			uiGlow, -- 1361
			art, -- 1361
			texts, -- 1361
			p, -- 1361
			w, -- 1361
			h, -- 1361
			assistHintsEnabled, -- 1361
			inputMode, -- 1361
			gamepadLayout -- 1361
		) -- 1361
	end -- 1361
	if not p.paused and not showRegistry then -- 1361
		if p:isStoryDialogActive() then -- 1361
			if not skipDialogForBand then -- 1361
				self:drawInteractiveStoryDialog( -- 1368
					uiDraw, -- 1368
					uiInkDraw, -- 1368
					uiGlow, -- 1368
					art, -- 1368
					texts, -- 1368
					p, -- 1368
					w, -- 1368
					h, -- 1368
					inputMode, -- 1368
					gamepadLayout, -- 1368
					safe -- 1368
				) -- 1368
			end -- 1368
		else -- 1368
			if cam ~= nil and self.letterbox < 0.35 then -- 1368
				self:drawDiscoveryMarkers( -- 1372
					uiDraw, -- 1372
					uiInkDraw, -- 1372
					uiGlow, -- 1372
					art, -- 1372
					texts, -- 1372
					p, -- 1372
					cam, -- 1372
					uiScale, -- 1372
					assistHintsEnabled, -- 1372
					inputMode, -- 1372
					gamepadLayout, -- 1372
					w, -- 1372
					h, -- 1372
					safe -- 1372
				) -- 1372
			end -- 1372
			if not skipDialogForBand then -- 1372
				self:drawGuidanceStrip( -- 1375
					uiDraw, -- 1375
					uiInkDraw, -- 1375
					uiGlow, -- 1375
					art, -- 1375
					texts, -- 1375
					p, -- 1375
					w, -- 1375
					h, -- 1375
					assistHintsEnabled, -- 1375
					inputMode, -- 1375
					gamepadLayout, -- 1375
					safe, -- 1375
					hasRouteTrackTop, -- 1375
					precomputedGuide -- 1375
				) -- 1375
				self:drawDialogueStrip( -- 1376
					uiDraw, -- 1376
					uiInkDraw, -- 1376
					uiGlow, -- 1376
					art, -- 1376
					texts, -- 1376
					p, -- 1376
					w, -- 1376
					h, -- 1376
					inputMode, -- 1376
					safe, -- 1376
					cam, -- 1376
					uiScale, -- 1376
					worldPromptActive -- 1376
				) -- 1376
			end -- 1376
			if self.notePeekT > 0 and (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-follow" then -- 1376
				self:drawNeedleNotePeek( -- 1379
					uiDraw, -- 1379
					uiInkDraw, -- 1379
					art, -- 1379
					texts, -- 1379
					w, -- 1379
					h, -- 1379
					safe -- 1379
				) -- 1379
			end -- 1379
		end -- 1379
	end -- 1379
	if self.bannerT > 0 and not p.paused and not p:isStoryDialogActive() then -- 1379
		self:drawAreaBanner( -- 1386
			uiDraw, -- 1386
			uiInkDraw, -- 1386
			art, -- 1386
			texts, -- 1386
			p.room.key, -- 1386
			w, -- 1386
			h, -- 1386
			safe -- 1386
		) -- 1386
	end -- 1386
	if self.wipeT > 0.01 then -- 1386
		local k = math.min(1, self.wipeT * (in3D and 0.95 or 1.15)) -- 1391
		local a = math.floor((in3D and 196 or 255) * k * k + 0.5) -- 1392
		uiDraw:drawRect( -- 1393
			Rect(0, 0, w, h), -- 1393
			Color(9, 11, 17, a) -- 1393
		) -- 1393
		if not in3D then -- 1393
			art:tryPlace( -- 1395
				"ink_petal_mist", -- 1395
				"wipe_mist", -- 1395
				w * 0.5, -- 1395
				h * 0.5, -- 1395
				w * 0.65, -- 1395
				h * 0.65, -- 1395
				{ -- 1395
					color = toColor(PALETTE.inkMist), -- 1396
					opacity = 0.2 * self.wipeT, -- 1396
					layer = 5 -- 1396
				} -- 1396
			) -- 1396
		end -- 1396
	end -- 1396
end -- 1322
function NarrativeRenderer.prototype.drawCutsceneDialogue(self, uiDraw, uiInkDraw, art, texts, p, w, h, safe, uiGlow) -- 1407
	if safe == nil then -- 1407
		safe = ZERO_SAFE_INSETS -- 1415
	end -- 1415
	if p.paused then -- 1415
		return -- 1419
	end -- 1419
	local key = p.room.key -- 1421
	local allowDialogue = (key == "prologue" or key == "city_night") and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide" and self.activeLine ~= nil and self.activeLine.id == "D34" or p.phase == "prologue-give") or (key == "gate" or key == "city_night") and p.phase == "gate-wait" or key == "tower" and p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 -- 1422
	local cx = w * 0.5 -- 1432
	local cy = ((key == "gate" or key == "city_night") and p.phase == "gate-wait" and 78 or 54) + safe.bottom * 0.5 -- 1433
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 1433
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 1436
		local capY = cy + 52 -- 1437
		drawSilkVeil( -- 1438
			uiDraw, -- 1438
			art, -- 1438
			"cut_mute_veil", -- 1438
			cx, -- 1438
			capY, -- 1438
			172, -- 1438
			26, -- 1438
			PALETTE.inkWarm, -- 1438
			0.76 * capAlpha, -- 1438
			0 -- 1438
		) -- 1438
		texts:put( -- 1439
			"xs", -- 1439
			self.muteCaption, -- 1439
			cx, -- 1439
			capY, -- 1439
			toColor(PALETTE.amberCore), -- 1439
			0.5, -- 1439
			0.5, -- 1439
			"Center", -- 1439
			1.4, -- 1439
			0.94 * capAlpha, -- 1439
			0.08 -- 1439
		) -- 1439
	end -- 1439
	if not allowDialogue or self.activeLine == nil then -- 1439
		return -- 1443
	end -- 1443
	self.lastRenderMode = "cinematic" -- 1445
	local sp = speakerIdOf(self.activeLine) -- 1446
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1447
	____exports.drawCinematicDialoguePanel( -- 1448
		uiDraw, -- 1448
		uiInkDraw, -- 1448
		uiGlow, -- 1448
		art, -- 1448
		texts, -- 1448
		{ -- 1448
			speaker = sp, -- 1449
			who = self.activeLine.who, -- 1450
			text = self.activeLine.text, -- 1451
			urgent = self.activeLine.urgent == true, -- 1452
			alpha = fadeOut, -- 1453
			elapsed = self.activeLineElapsed, -- 1454
			cx = cx, -- 1455
			cy = cy, -- 1456
			maxW = w - 56 - safe.left - safe.right, -- 1457
			slotPrefix = "cut_dlg", -- 1458
			pulsePhase = self.time -- 1459
		} -- 1459
	) -- 1459
end -- 1407
function NarrativeRenderer.prototype.isCombatNoiseFlash(self, fl) -- 1464
	return fl == "命中" or fl == "打空" or fl == "翻滚" or fl == "翻滚结束" or (string.find(fl, "敌兵出现", nil, true) or 0) - 1 == 0 or (string.find(fl, "盾面挡下", nil, true) or 0) - 1 == 0 -- 1465
end -- 1464
function NarrativeRenderer.prototype.isKeyHintSegment(self, seg) -- 1473
	return (string.find(seg, "按 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "点 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Shift", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Ctrl", nil, true) or 0) - 1 >= 0 or (string.find(seg, "A/D", nil, true) or 0) - 1 >= 0 or (string.find(seg, "限时", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 再玩", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拉开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 敲", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 递", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 送", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 交", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拿", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 选", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 1", nil, true) or 0) - 1 >= 0 -- 1474
end -- 1473
function NarrativeRenderer.prototype.stripKeyHintClause(self, fl) -- 1496
	if not self:isKeyHintSegment(fl) then -- 1496
		return fl -- 1498
	end -- 1498
	local parts = __TS__StringSplit(fl, " · ") -- 1500
	if #parts <= 1 then -- 1500
		return "" -- 1502
	end -- 1502
	local kept = {} -- 1504
	local i = 0 -- 1505
	do -- 1505
		i = 0 -- 1506
		while i < #parts do -- 1506
			local seg = __TS__StringTrim(parts[i + 1]) -- 1507
			if seg ~= "" and not self:isKeyHintSegment(seg) then -- 1507
				kept[#kept + 1] = seg -- 1509
			end -- 1509
			i = i + 1 -- 1506
		end -- 1506
	end -- 1506
	return table.concat(kept, " · ") -- 1512
end -- 1496
function NarrativeRenderer.prototype.splitInlineKeySegments(self, text) -- 1515
	local out = {} -- 1516
	local cursor = 0 -- 1517
	while cursor < #text do -- 1517
		local lb = (string.find( -- 1519
			text, -- 1519
			"[", -- 1519
			math.max(cursor + 1, 1), -- 1519
			true -- 1519
		) or 0) - 1 -- 1519
		if lb < 0 then -- 1519
			out[#out + 1] = { -- 1521
				isKey = false, -- 1521
				value = __TS__StringSlice(text, cursor) -- 1521
			} -- 1521
			break -- 1522
		end -- 1522
		local rb = (string.find( -- 1524
			text, -- 1524
			"]", -- 1524
			math.max(lb + 1 + 1, 1), -- 1524
			true -- 1524
		) or 0) - 1 -- 1524
		if rb < 0 or rb - lb - 1 <= 0 or rb - lb - 1 > 16 then -- 1524
			out[#out + 1] = { -- 1526
				isKey = false, -- 1526
				value = __TS__StringSlice(text, cursor) -- 1526
			} -- 1526
			break -- 1527
		end -- 1527
		if lb > cursor then -- 1527
			out[#out + 1] = { -- 1530
				isKey = false, -- 1530
				value = __TS__StringSlice(text, cursor, lb) -- 1530
			} -- 1530
		end -- 1530
		out[#out + 1] = { -- 1532
			isKey = true, -- 1532
			value = __TS__StringSlice(text, lb + 1, rb) -- 1532
		} -- 1532
		cursor = rb + 1 -- 1533
	end -- 1533
	return out -- 1535
end -- 1515
function NarrativeRenderer.prototype.measureInlineSegments(self, segs, fontSize) -- 1538
	local total = 0 -- 1539
	local i = 0 -- 1540
	do -- 1540
		i = 0 -- 1541
		while i < #segs do -- 1541
			local seg = segs[i + 1] -- 1542
			if seg.isKey then -- 1542
				total = total + (math.max( -- 1544
					24, -- 1544
					visualTextWidth(seg.value, 14) + 14 -- 1544
				) + 6) -- 1544
			else -- 1544
				total = total + visualTextWidth(seg.value, fontSize) -- 1546
			end -- 1546
			i = i + 1 -- 1541
		end -- 1541
	end -- 1541
	return total -- 1549
end -- 1538
function NarrativeRenderer.prototype.drawInlineSegments(self, uiInkDraw, texts, segs, startX, cy, bucket, fontSize, accent, textCol, alpha, urgent) -- 1552
	local x = startX -- 1565
	local i = 0 -- 1566
	do -- 1566
		i = 0 -- 1567
		while i < #segs do -- 1567
			local seg = segs[i + 1] -- 1568
			if seg.isKey then -- 1568
				local kw = math.max( -- 1570
					24, -- 1570
					visualTextWidth(seg.value, 14) + 14 -- 1570
				) -- 1570
				drawSilkKeycap( -- 1571
					uiInkDraw, -- 1571
					texts, -- 1571
					x + 3, -- 1571
					cy - 10, -- 1571
					kw, -- 1571
					20, -- 1571
					seg.value, -- 1571
					accent, -- 1571
					alpha, -- 1571
					urgent -- 1571
				) -- 1571
				x = x + (kw + 6) -- 1572
			elseif seg.value ~= "" then -- 1572
				texts:put( -- 1574
					bucket, -- 1574
					seg.value, -- 1574
					x, -- 1574
					cy, -- 1574
					toColor(textCol), -- 1574
					0, -- 1574
					0.5, -- 1574
					"Left", -- 1574
					0.4, -- 1574
					0.98 * alpha, -- 1574
					0.12 -- 1574
				) -- 1574
				x = x + visualTextWidth(seg.value, fontSize) -- 1575
			end -- 1575
			i = i + 1 -- 1567
		end -- 1567
	end -- 1567
end -- 1552
function NarrativeRenderer.prototype.drawPrologueEscapeGuide(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe, guide) -- 1581
	self:drawGuidanceStrip( -- 1595
		uiDraw, -- 1595
		uiInkDraw, -- 1595
		uiGlow, -- 1595
		art, -- 1595
		texts, -- 1595
		p, -- 1595
		w, -- 1595
		h, -- 1595
		true, -- 1595
		inputMode, -- 1595
		gamepadLayout, -- 1595
		safe, -- 1595
		false, -- 1595
		guide, -- 1595
		true -- 1595
	) -- 1595
end -- 1581
function NarrativeRenderer.prototype.drawGuidanceStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, hasRouteTrackTop, precomputedGuide, ignoreLetterbox, bandCyOverride, cardMaxWOverride) -- 1605
	if hasRouteTrackTop == nil then -- 1605
		hasRouteTrackTop = false -- 1618
	end -- 1618
	if ignoreLetterbox == nil then -- 1618
		ignoreLetterbox = false -- 1620
	end -- 1620
	if not ignoreLetterbox and self.letterbox > 0.45 then -- 1620
		return -- 1625
	end -- 1625
	if p.craftBench.active or p.reloadOpen and p.room.key ~= "tutorial" then -- 1625
		return -- 1628
	end -- 1628
	local rawGuide = self:resolveGuideWithFlash(p, assistHintsEnabled, precomputedGuide) -- 1630
	local guide = (p.room.key == "tower" or p.room.key == "xiaoman_journey") and p.phase == "tower-desk" and self.towerDeskTalkFinished and __TS__ObjectAssign({}, rawGuide, {urgent = true}) or rawGuide -- 1631
	if guide.headline == "" then -- 1631
		return -- 1635
	end -- 1635
	local text = assistHintsEnabled and getActiveTarget():adaptHintSentence(guide.headline, inputMode, gamepadLayout) or guide.headline -- 1637
	local hasGateTopHud = (p.room.key == "gate" or p.room.key == "city_night") and (p.phase == "gate-idle" or p.phase == "gate-hold" or p.phase == "gate-wait" or p.phase == "gate-hand") -- 1641
	local hasTalentTopHud = #p:getStoryTalentOffers() > 0 and not p.craftBench.active and not p.reloadOpen -- 1643
	if hasTalentTopHud and not guide.urgent then -- 1643
		return -- 1645
	end -- 1645
	local cx = w * 0.5 -- 1648
	local topOffset = hasGateTopHud and 114 or (hasRouteTrackTop and 74 or 46) -- 1649
	local alpha = self.bannerT > 1.8 and not guide.urgent and 0.58 or 0.96 -- 1650
	if not assistHintsEnabled then -- 1650
		local cy = bandCyOverride ~= nil and bandCyOverride or h - topOffset - safe.top -- 1654
		local hasCue = guide.cue ~= "" -- 1655
		local maxStripW = cardMaxWOverride ~= nil and math.max(240, cardMaxWOverride) or math.max(240, w - 360 - safe.left - safe.right) -- 1656
		local availW = math.max(120, maxStripW - 76 - (hasCue and 36 or 0)) -- 1659
		local wrappedQuiet = wrapBlock(text, availW, 15, 0.6) -- 1660
		local contentW = wrappedQuiet.maxWidth + (hasCue and 36 or 0) -- 1661
		local stripW = math.min( -- 1662
			maxStripW, -- 1662
			math.max(240, contentW + 76) -- 1662
		) -- 1662
		local stripH = 30 + (#wrappedQuiet.lines - 1) * 20 -- 1663
		drawSilkVeil( -- 1664
			uiDraw, -- 1664
			art, -- 1664
			"guide_top_veil", -- 1664
			cx, -- 1664
			cy, -- 1664
			stripW, -- 1664
			stripH, -- 1664
			guide.urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 1664
			0.68 * alpha, -- 1664
			-1 -- 1664
		) -- 1664
		drawHairline( -- 1665
			uiInkDraw, -- 1665
			art, -- 1665
			"guide_top_line", -- 1665
			cx, -- 1665
			cy + stripH * 0.5 - 2, -- 1665
			stripW * 0.56, -- 1665
			guide.urgent and PALETTE.rouge or PALETTE.silkDim, -- 1665
			(guide.urgent and 0.64 or 0.34) * alpha, -- 1665
			false, -- 1665
			2 -- 1665
		) -- 1665
		local lineStartY = cy + (#wrappedQuiet.lines - 1) * 10 -- 1666
		if hasCue then -- 1666
			local startX = cx - contentW * 0.5 -- 1668
			local cueCol = guide.urgent and PALETTE.rouge or (p.childMode and PALETTE.amber or PALETTE.cyan) -- 1669
			drawBlossomDot( -- 1670
				uiInkDraw, -- 1670
				art, -- 1670
				"guide_cue_dot", -- 1670
				startX + 4, -- 1670
				cy, -- 1670
				8, -- 1670
				cueCol, -- 1670
				0.88 * alpha, -- 1670
				4 -- 1670
			) -- 1670
			texts:put( -- 1671
				"xs", -- 1671
				guide.cue, -- 1671
				startX + 18, -- 1671
				cy, -- 1671
				toColor(guide.urgent and PALETTE.crimsonCore or cueCol), -- 1671
				0.5, -- 1671
				0.5, -- 1671
				"Center", -- 1671
				0, -- 1671
				0.94 * alpha, -- 1671
				0.08 -- 1671
			) -- 1671
			uiInkDraw:drawSegment( -- 1672
				Vec2(startX + 29, cy - 6), -- 1672
				Vec2(startX + 29, cy + 6), -- 1672
				0.65, -- 1672
				toColor(PALETTE.silkDim, 95 * alpha) -- 1672
			) -- 1672
			local qi = 0 -- 1673
			do -- 1673
				qi = 0 -- 1674
				while qi < #wrappedQuiet.lines do -- 1674
					texts:put( -- 1675
						"xs", -- 1675
						wrappedQuiet.lines[qi + 1], -- 1675
						startX + 36, -- 1675
						lineStartY - qi * 20, -- 1675
						toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1675
						0, -- 1675
						0.5, -- 1675
						"Left", -- 1675
						0.6, -- 1675
						0.94 * alpha, -- 1675
						0.08 -- 1675
					) -- 1675
					qi = qi + 1 -- 1674
				end -- 1674
			end -- 1674
		else -- 1674
			local qi = 0 -- 1678
			do -- 1678
				qi = 0 -- 1679
				while qi < #wrappedQuiet.lines do -- 1679
					texts:put( -- 1680
						"xs", -- 1680
						wrappedQuiet.lines[qi + 1], -- 1680
						cx, -- 1680
						lineStartY - qi * 20, -- 1680
						toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1680
						0.5, -- 1680
						0.5, -- 1680
						"Center", -- 1680
						0.6, -- 1680
						0.92 * alpha, -- 1680
						0.08 -- 1680
					) -- 1680
					qi = qi + 1 -- 1679
				end -- 1679
			end -- 1679
		end -- 1679
		return -- 1683
	end -- 1683
	if text ~= self.lastGuideText then -- 1683
		if self.lastGuideText ~= "" then -- 1683
			self.guideChangeT = 0.45 -- 1689
		end -- 1689
		self.lastGuideText = text -- 1691
	end -- 1691
	if self.lastActorRole ~= "" and self.lastActorRole ~= guide.actorRole then -- 1691
		self.roleSwitchT = 1.4 -- 1694
	end -- 1694
	self.lastActorRole = guide.actorRole -- 1696
	local changePop = self.guideChangeT > 0 and math.sin(self.guideChangeT / 0.45 * math.pi) or 0 -- 1698
	local cy = bandCyOverride ~= nil and bandCyOverride - changePop * 3.5 or h - topOffset - safe.top - changePop * 3.5 -- 1699
	local isChild = guide.actorRole == "xiaoman" -- 1703
	local roleLabel = isChild and "满 · 小满" or "戍 · 周戍" -- 1704
	local roleAccent = isChild and PALETTE.amber or PALETTE.cyan -- 1705
	local cardAccent = guide.urgent and PALETTE.rouge or roleAccent -- 1706
	local roleW = 84 -- 1707
	local cueW = guide.cue ~= "" and 30 or 0 -- 1708
	local hasSteps = guide.stepProgress ~= nil and guide.stepProgress.total > 1 -- 1709
	local stepCount = hasSteps and math.min(6, guide.stepProgress.total) or 0 -- 1710
	local stepW = hasSteps and stepCount * 12 + 38 or 0 -- 1711
	local maxCardW = cardMaxWOverride ~= nil and math.max(300, cardMaxWOverride) or math.max(360, w - 410 - safe.left - safe.right) -- 1713
	local segs = self:splitInlineKeySegments(text) -- 1716
	local bucket = "sm" -- 1717
	local fontSize = 18 -- 1718
	local textW = self:measureInlineSegments(segs, fontSize) -- 1719
	local chromeW = 16 + roleW + 10 + cueW + (hasSteps and stepW + 14 or 0) + 18 -- 1720
	if chromeW + textW > maxCardW then -- 1720
		bucket = "xs" -- 1722
		fontSize = 15 -- 1723
		textW = self:measureInlineSegments(segs, fontSize) -- 1724
	end -- 1724
	local wrappedBody = chromeW + textW > maxCardW and wrapBlock( -- 1726
		text, -- 1727
		math.max(120, maxCardW - chromeW), -- 1727
		15, -- 1727
		0.6 -- 1727
	) or nil -- 1727
	local effectiveTextW = wrappedBody ~= nil and wrappedBody.maxWidth or textW -- 1729
	local cardW = math.min( -- 1730
		maxCardW, -- 1730
		math.max(300, chromeW + effectiveTextW) -- 1730
	) -- 1730
	local cardH = wrappedBody ~= nil and 40 + math.max(0, #wrappedBody.lines - 1) * 19 or 40 -- 1731
	local badgeReserve = bandCyOverride ~= nil and 20 + math.max(0, safe.right) or 300 + math.max(0, safe.right) -- 1733
	local edgeMargin = (bandCyOverride ~= nil and 20 or 24) + math.max(0, safe.left) -- 1736
	local leftBound = math.max(edgeMargin, w - badgeReserve - cardW) -- 1737
	local leftX = math.max( -- 1738
		edgeMargin, -- 1738
		math.min(cx - cardW * 0.5, leftBound) -- 1738
	) -- 1738
	local botY = cy - cardH * 0.5 -- 1739
	local fillCol = guide.urgent and Color( -- 1742
		36, -- 1743
		16, -- 1743
		20, -- 1743
		math.floor(234 * alpha + 0.5) -- 1743
	) or Color( -- 1743
		12, -- 1744
		16, -- 1744
		24, -- 1744
		math.floor(226 * alpha + 0.5) -- 1744
	) -- 1744
	local borderCol = toColor(cardAccent, (guide.urgent and 215 or 155) * alpha) -- 1745
	uiDraw:drawRect( -- 1746
		Rect(leftX, botY, cardW, cardH), -- 1746
		fillCol, -- 1746
		1, -- 1746
		borderCol -- 1746
	) -- 1746
	uiInkDraw:drawSegment( -- 1747
		Vec2(leftX + 6, botY + cardH - 1), -- 1747
		Vec2(leftX + cardW - 6, botY + cardH - 1), -- 1747
		0.9, -- 1747
		toColor(PALETTE.moonPale, 70 * alpha) -- 1747
	) -- 1747
	uiDraw:drawRect( -- 1750
		Rect(leftX, botY, 3.5, cardH), -- 1750
		toColor(cardAccent, 242 * alpha) -- 1750
	) -- 1750
	if changePop > 0.02 then -- 1750
		fillRadialGlow( -- 1752
			uiGlow, -- 1752
			leftX + 24, -- 1752
			cy, -- 1752
			56, -- 1752
			24, -- 1752
			toColor(cardAccent, 115 * changePop * alpha), -- 1752
			Color(cardAccent.r, cardAccent.g, cardAccent.b, 0), -- 1752
			12 -- 1752
		) -- 1752
	end -- 1752
	local cursorX = leftX + 12 -- 1756
	local switchPulse = self.roleSwitchT > 0 and 0.5 + 0.5 * math.sin(self.time * 10.5) or 0 -- 1757
	local roleBoxH = 24 -- 1758
	local roleBoxY = cy - roleBoxH * 0.5 -- 1759
	local roleBg = self.roleSwitchT > 0 and toColor(roleAccent, (92 + 68 * switchPulse) * alpha) or Color( -- 1760
		20, -- 1762
		26, -- 1762
		36, -- 1762
		math.floor(218 * alpha + 0.5) -- 1762
	) -- 1762
	uiDraw:drawRect( -- 1763
		Rect(cursorX, roleBoxY, roleW, roleBoxH), -- 1763
		roleBg, -- 1763
		self.roleSwitchT > 0 and 1.5 or 0.9, -- 1763
		toColor(roleAccent, (self.roleSwitchT > 0 and 250 or 195) * alpha) -- 1763
	) -- 1763
	if self.roleSwitchT > 0 then -- 1763
		fillRadialGlow( -- 1765
			uiGlow, -- 1765
			cursorX + roleW * 0.5, -- 1765
			cy, -- 1765
			52, -- 1765
			22, -- 1765
			toColor(roleAccent, 95 * switchPulse * alpha), -- 1765
			Color(roleAccent.r, roleAccent.g, roleAccent.b, 0), -- 1765
			12 -- 1765
		) -- 1765
	end -- 1765
	texts:put( -- 1767
		"xs", -- 1767
		roleLabel, -- 1767
		cursorX + roleW * 0.5, -- 1767
		cy, -- 1767
		toColor(isChild and PALETTE.amberCore or PALETTE.cyanCore), -- 1767
		0.5, -- 1767
		0.5, -- 1767
		"Center", -- 1767
		0.6, -- 1767
		0.98 * alpha, -- 1767
		0.08 -- 1767
	) -- 1767
	cursorX = cursorX + (roleW + 10) -- 1768
	if guide.cue ~= "" then -- 1768
		drawDiamond( -- 1772
			uiInkDraw, -- 1772
			cursorX + 9, -- 1772
			cy, -- 1772
			9.5, -- 1772
			9.5, -- 1772
			Color( -- 1772
				16, -- 1772
				20, -- 1772
				30, -- 1772
				math.floor(215 * alpha + 0.5) -- 1772
			), -- 1772
			1, -- 1772
			toColor(cardAccent, 210 * alpha) -- 1772
		) -- 1772
		texts:put( -- 1773
			"xs", -- 1773
			guide.cue, -- 1773
			cursorX + 9, -- 1773
			cy, -- 1773
			toColor(guide.urgent and PALETTE.crimsonCore or cardAccent), -- 1773
			0.5, -- 1773
			0.5, -- 1773
			"Center", -- 1773
			0, -- 1773
			0.98 * alpha, -- 1773
			0.08 -- 1773
		) -- 1773
		cursorX = cursorX + cueW -- 1774
	end -- 1774
	local textCol = guide.urgent and PALETTE.crimsonCore or PALETTE.textBright -- 1778
	if wrappedBody ~= nil then -- 1778
		local topLineY = cy + (#wrappedBody.lines - 1) * 9.5 -- 1780
		local wi = 0 -- 1781
		do -- 1781
			wi = 0 -- 1782
			while wi < #wrappedBody.lines do -- 1782
				texts:put( -- 1783
					"xs", -- 1783
					wrappedBody.lines[wi + 1], -- 1783
					cursorX, -- 1783
					topLineY - wi * 19, -- 1783
					toColor(textCol), -- 1783
					0, -- 1783
					0.5, -- 1783
					"Left", -- 1783
					0.6, -- 1783
					0.98 * alpha, -- 1783
					0.08 -- 1783
				) -- 1783
				wi = wi + 1 -- 1782
			end -- 1782
		end -- 1782
	else -- 1782
		self:drawInlineSegments( -- 1786
			uiInkDraw, -- 1786
			texts, -- 1786
			segs, -- 1786
			cursorX, -- 1786
			cy, -- 1786
			bucket, -- 1786
			fontSize, -- 1786
			cardAccent, -- 1786
			textCol, -- 1786
			alpha, -- 1786
			guide.urgent -- 1786
		) -- 1786
	end -- 1786
	if hasSteps and guide.stepProgress ~= nil then -- 1786
		local sp = guide.stepProgress -- 1791
		local rightEnd = leftX + cardW - 12 -- 1792
		local stepStr = (tostring(sp.current) .. "/") .. tostring(sp.total) -- 1793
		texts:put( -- 1794
			"xs", -- 1794
			stepStr, -- 1794
			rightEnd, -- 1794
			cy, -- 1794
			toColor(cardAccent), -- 1794
			1, -- 1794
			0.5, -- 1794
			"Right", -- 1794
			0.4, -- 1794
			0.92 * alpha, -- 1794
			0.08 -- 1794
		) -- 1794
		local dotsRight = rightEnd - 28 -- 1795
		local k = 0 -- 1796
		do -- 1796
			k = 0 -- 1797
			while k < stepCount do -- 1797
				local dx = dotsRight - (stepCount - 1 - k) * 12 -- 1798
				local filled = k < sp.current -- 1799
				local current = k == sp.current - 1 -- 1800
				if filled then -- 1800
					drawDiamond( -- 1802
						uiInkDraw, -- 1802
						dx, -- 1802
						cy, -- 1802
						current and 4.2 or 3.4, -- 1802
						current and 4.2 or 3.4, -- 1802
						toColor(cardAccent, 240 * alpha) -- 1802
					) -- 1802
				else -- 1802
					drawDiamond( -- 1804
						uiInkDraw, -- 1804
						dx, -- 1804
						cy, -- 1804
						3.2, -- 1804
						3.2, -- 1804
						Color(0, 0, 0, 0), -- 1804
						0.9, -- 1804
						toColor(PALETTE.silkDim, 145 * alpha) -- 1804
					) -- 1804
				end -- 1804
				k = k + 1 -- 1797
			end -- 1797
		end -- 1797
	end -- 1797
end -- 1605
function NarrativeRenderer.prototype.resolveSpeakerAnchor(self, p, sp) -- 1811
	if sp == "zhoushu" then -- 1811
		if not p.childMode then -- 1811
			return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1814
		end -- 1814
		if p.partner.alive then -- 1814
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 24, depth = p.partner.depth} -- 1817
		end -- 1817
		return nil -- 1819
	end -- 1819
	if sp == "xiaoman" then -- 1819
		if p.childMode then -- 1819
			return {x = p.player.x, y = p.player.y + p.player.h + 22, depth = p.player.depth} -- 1823
		end -- 1823
		if p.carryOn then -- 1823
			return {x = p.player.x - p.player.facing * 10, y = p.player.y + p.player.h + 30, depth = p.player.depth} -- 1826
		end -- 1826
		if p.partner.alive then -- 1826
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 22, depth = p.partner.depth} -- 1833
		end -- 1833
		return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1835
	end -- 1835
	if sp == "raider" then -- 1835
		local best -- 1838
		local bestDist = 1000000000 -- 1839
		local i = 0 -- 1840
		do -- 1840
			i = 0 -- 1841
			while i < #p.enemies do -- 1841
				local e = p.enemies[i + 1] -- 1842
				if e.alive then -- 1842
					local d = math.abs(e.x - p.player.x) -- 1844
					if d < bestDist then -- 1844
						bestDist = d -- 1846
						best = {x = e.x, y = e.y + e.h + 22, depth = e.depth or 0} -- 1847
					end -- 1847
				end -- 1847
				i = i + 1 -- 1841
			end -- 1841
		end -- 1841
		return best -- 1851
	end -- 1851
	if sp == "scavenger" then -- 1851
		local sx = p.scavX > 0 and p.scavX or p.ox + 520 -- 1854
		return {x = sx, y = 84, depth = 0} -- 1855
	end -- 1855
	if sp == "guard" and (p.room.key == "tower" or p.room.key == "xiaoman_journey") then -- 1855
		local towOx = p.room.key == "xiaoman_journey" and XIAOMAN_WORLD.towerOffset or p.ox -- 1858
		local gx = p.phase == "tower-enter" and towOx + 490 or towOx + 605 -- 1859
		return {x = gx, y = 112, depth = 0} -- 1860
	end -- 1860
	return nil -- 1862
end -- 1811
function NarrativeRenderer.prototype.drawBarkBubble(self, uiDraw, uiInkDraw, uiGlow, art, texts, line, anchor, cam, uiScale, w, h, safe, worldPromptActive) -- 1870
	local sp = speakerIdOf(line) -- 1885
	local urgent = line.urgent == true -- 1886
	local accent = ____exports.speakerAccentOf(sp, urgent) -- 1887
	local enterK = math.max( -- 1888
		0, -- 1888
		math.min(1, self.activeLineElapsed / 0.14) -- 1888
	) -- 1888
	local ease = 1 - (1 - enterK) * (1 - enterK) -- 1889
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1890
	local alpha = (0.28 + 0.72 * ease) * fadeOut -- 1891
	local pt = cam:worldToScreen(anchor.x, anchor.y, anchor.depth) -- 1893
	local scale = math.max(0.25, uiScale) -- 1894
	local rawX = pt.x / scale -- 1895
	local rawY = pt.y / scale + (worldPromptActive and 42 or 0) + (1 - ease) * -6 -- 1896
	local nameLabel = line.who ~= "" and line.who or ____exports.speakerSealOf(sp) -- 1898
	local maxBubW = math.min(w - 64 - safe.left - safe.right, 520) -- 1899
	local bl = layoutBarkDialogue(line.text, nameLabel, maxBubW) -- 1900
	local bubW = bl.width -- 1901
	local bubH = bl.height -- 1902
	local minX = bubW * 0.5 + 22 + safe.left -- 1904
	local maxX = w - bubW * 0.5 - 22 - safe.right -- 1905
	local bx = math.max( -- 1906
		minX, -- 1906
		math.min(maxX, rawX) -- 1906
	) -- 1906
	local minBotY = 98 + safe.bottom - 21 -- 1908
	local maxBotY = h - 97 - safe.top - bubH -- 1909
	local botY = math.max( -- 1910
		minBotY, -- 1910
		math.min(maxBotY, rawY + 12) -- 1910
	) -- 1910
	local by = botY + bubH * 0.5 -- 1911
	self.lastRenderMode = "bark" -- 1913
	self.lastBubbleX = bx -- 1914
	self.lastBubbleY = by -- 1915
	local leftX = bx - bubW * 0.5 -- 1917
	local topY = botY + bubH -- 1918
	fillRadialGlow( -- 1921
		uiGlow, -- 1922
		bx, -- 1923
		by, -- 1924
		bubW * 0.52, -- 1925
		bubH * 0.95, -- 1926
		toColor( -- 1927
			accent, -- 1927
			math.floor(32 * alpha + 0.5) -- 1927
		), -- 1927
		toColor(accent, 0), -- 1928
		10 -- 1929
	) -- 1929
	uiDraw:drawRect( -- 1931
		Rect(leftX, botY, bubW, bubH), -- 1932
		Color( -- 1933
			10, -- 1933
			14, -- 1933
			22, -- 1933
			math.floor(234 * alpha + 0.5) -- 1933
		), -- 1933
		1.15, -- 1934
		toColor( -- 1935
			accent, -- 1935
			math.floor((urgent and 220 or 175) * alpha + 0.5) -- 1935
		) -- 1935
	) -- 1935
	drawHairline( -- 1937
		uiInkDraw, -- 1937
		art, -- 1937
		"bark_top_line", -- 1937
		bx, -- 1937
		topY, -- 1937
		bubW * 0.72, -- 1937
		accent, -- 1937
		0.72 * alpha, -- 1937
		false, -- 1937
		3 -- 1937
	) -- 1937
	local tipX = math.max( -- 1940
		leftX + 18, -- 1940
		math.min(leftX + bubW - 18, rawX) -- 1940
	) -- 1940
	uiDraw:drawPolygon( -- 1941
		{ -- 1942
			Vec2(tipX - 7, botY + 0.5), -- 1942
			Vec2(tipX + 7, botY + 0.5), -- 1942
			Vec2(tipX, botY - 8) -- 1942
		}, -- 1942
		Color( -- 1943
			10, -- 1943
			14, -- 1943
			22, -- 1943
			math.floor(234 * alpha + 0.5) -- 1943
		), -- 1943
		0.9, -- 1944
		toColor( -- 1945
			accent, -- 1945
			math.floor(175 * alpha + 0.5) -- 1945
		) -- 1945
	) -- 1945
	local padX = 14 -- 1949
	local nameX = leftX + padX -- 1950
	if not bl.stacked then -- 1950
		local divX = nameX + bl.nameWidth + 9 -- 1952
		local textX = leftX + bl.textX -- 1953
		texts:put( -- 1954
			"xs", -- 1954
			nameLabel, -- 1954
			nameX, -- 1954
			botY + bl.nameY, -- 1954
			toColor(urgent and PALETTE.crimsonCore or accent), -- 1954
			0, -- 1954
			0.5, -- 1954
			"Left", -- 1954
			0.8, -- 1954
			0.96 * alpha, -- 1954
			0.08 -- 1954
		) -- 1954
		uiInkDraw:drawSegment( -- 1955
			Vec2(divX, botY + bl.nameY - 9), -- 1955
			Vec2(divX, botY + bl.nameY + 9), -- 1955
			0.8, -- 1955
			toColor( -- 1955
				accent, -- 1955
				math.floor(115 * alpha + 0.5) -- 1955
			) -- 1955
		) -- 1955
		texts:put( -- 1956
			bl.font.bucket, -- 1957
			bl.lines[1], -- 1958
			textX, -- 1959
			botY + bl.bodyY[1], -- 1960
			toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 1961
			0, -- 1962
			0.5, -- 1963
			"Left", -- 1964
			bl.font.spacing, -- 1965
			0.99 * alpha, -- 1966
			0.08 -- 1967
		) -- 1967
	else -- 1967
		texts:put( -- 1970
			"xs", -- 1970
			nameLabel, -- 1970
			nameX, -- 1970
			botY + bl.nameY, -- 1970
			toColor(urgent and PALETTE.crimsonCore or accent), -- 1970
			0, -- 1970
			0.5, -- 1970
			"Left", -- 1970
			0.8, -- 1970
			0.96 * alpha, -- 1970
			0.08 -- 1970
		) -- 1970
		local bi = 0 -- 1971
		do -- 1971
			bi = 0 -- 1972
			while bi < #bl.lines do -- 1972
				texts:put( -- 1973
					bl.font.bucket, -- 1974
					bl.lines[bi + 1], -- 1975
					nameX, -- 1976
					botY + bl.bodyY[bi + 1], -- 1977
					toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 1978
					0, -- 1979
					0.5, -- 1980
					"Left", -- 1981
					bl.font.spacing, -- 1982
					0.99 * alpha, -- 1983
					0.08 -- 1984
				) -- 1984
				bi = bi + 1 -- 1972
			end -- 1972
		end -- 1972
	end -- 1972
end -- 1870
function NarrativeRenderer.prototype.drawNeedleNotePeek(self, uiDraw, uiInkDraw, art, texts, w, h, safe) -- 1993
	local fadeIn = math.min(1, (2.8 - self.notePeekT) / 0.28) -- 2002
	local fadeOut = math.min(1, self.notePeekT / 0.55) -- 2003
	local alpha = math.max( -- 2004
		0, -- 2004
		math.min(1, fadeIn * fadeOut) -- 2004
	) -- 2004
	if alpha <= 0.02 then -- 2004
		return -- 2006
	end -- 2006
	local cardW = 276 -- 2008
	local cardH = 86 -- 2009
	local cx = w - cardW * 0.5 - 28 - safe.right -- 2010
	local cy = h - 134 - safe.top -- 2011
	local lx = cx - cardW * 0.5 -- 2012
	local by = cy - cardH * 0.5 -- 2013
	if not art:tryPlace( -- 2013
		"ink_song_paper", -- 2015
		"note_peek_paper", -- 2015
		cx, -- 2015
		cy, -- 2015
		cardW, -- 2015
		cardH, -- 2015
		{opacity = 0.94 * alpha, layer = 1} -- 2015
	) then -- 2015
		uiDraw:drawRect( -- 2016
			Rect(lx, by, cardW, cardH), -- 2016
			toColor( -- 2016
				PALETTE.xuanPaper, -- 2016
				math.floor(240 * alpha + 0.5) -- 2016
			), -- 2016
			1, -- 2016
			toColor( -- 2016
				PALETTE.rouge, -- 2016
				math.floor(145 * alpha + 0.5) -- 2016
			) -- 2016
		) -- 2016
	end -- 2016
	uiInkDraw:drawRect( -- 2018
		Rect(lx + 6, by + 6, cardW - 12, cardH - 12), -- 2018
		Color(0, 0, 0, 0), -- 2018
		0.8, -- 2018
		toColor( -- 2018
			PALETTE.rouge, -- 2018
			math.floor(118 * alpha + 0.5) -- 2018
		) -- 2018
	) -- 2018
	art:tryPlacePath( -- 2019
		"assets/art/sprites_fe.clip|tower_pouch_note", -- 2019
		"note_peek_pouch", -- 2019
		lx + 34, -- 2019
		cy, -- 2019
		42, -- 2019
		34, -- 2019
		{ -- 2019
			anchorX = 0.5, -- 2020
			anchorY = 0.5, -- 2020
			preserveAspect = true, -- 2020
			smooth = false, -- 2020
			opacity = 0.95 * alpha, -- 2020
			layer = 3 -- 2020
		} -- 2020
	) -- 2020
	local tx = lx + 64 -- 2022
	local note = wrapBlock(NEEDLE_NOTE_LINES[1], cardW - 64 - 16, 18, 0.6) -- 2023
	texts:put( -- 2024
		"xs", -- 2024
		"红布袋 · 托孤手书", -- 2024
		tx, -- 2024
		cy + 24, -- 2024
		toColor(PALETTE.rouge), -- 2024
		0, -- 2024
		0.5, -- 2024
		"Left", -- 2024
		1.2, -- 2024
		0.9 * alpha, -- 2024
		0 -- 2024
	) -- 2024
	local ni = 0 -- 2025
	do -- 2025
		ni = 0 -- 2026
		while ni < #note.lines do -- 2026
			texts:put( -- 2027
				"sm", -- 2027
				note.lines[ni + 1], -- 2027
				tx, -- 2027
				cy + 6 - ni * 22, -- 2027
				toColor(PALETTE.xuanInk), -- 2027
				0, -- 2027
				0.5, -- 2027
				"Left", -- 2027
				0.6, -- 2027
				0.96 * alpha, -- 2027
				0 -- 2027
			) -- 2027
			ni = ni + 1 -- 2026
		end -- 2026
	end -- 2026
	local noteSignY = #note.lines > 1 and cy - 34 or cy - 24 -- 2029
	texts:put( -- 2030
		"xs", -- 2030
		"—— " .. NEEDLE_NOTE_LINES[2], -- 2030
		lx + cardW - 16, -- 2030
		noteSignY, -- 2030
		toColor(PALETTE.xuanInkSub), -- 2030
		1, -- 2030
		0.5, -- 2030
		"Right", -- 2030
		1, -- 2030
		0.88 * alpha, -- 2030
		0 -- 2030
	) -- 2030
end -- 1993
function NarrativeRenderer.prototype.drawInteractiveStoryDialog(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe, bandCy) -- 2036
	local curId = p:getCurrentStoryDialogId() -- 2050
	local line = dialogueById(curId) -- 2051
	if line == nil then -- 2051
		return -- 2053
	end -- 2053
	self.lastRenderMode = "cinematic" -- 2055
	local cx = w * 0.5 -- 2056
	local touchLift = bandCy ~= nil and 0 or (inputMode == "touch" and 28 or 0) -- 2057
	local cy = bandCy ~= nil and bandCy or 62 + touchLift + safe.bottom * 0.5 -- 2058
	local stepNum = p.storyDialogIdx + 1 -- 2059
	local totalNum = #p.storyDialogIds -- 2060
	local ready = p.storyDialogElapsed >= 0.3 -- 2061
	local storyTarget = getActiveTarget() -- 2063
	local promptText -- 2064
	if inputMode == "touch" then -- 2064
		promptText = ((("轻触继续  (" .. tostring(stepNum)) .. "/") .. tostring(totalNum)) .. ")" -- 2066
	elseif inputMode == "gamepad" then -- 2066
		local interactTag = storyTarget:keyTagFor("interact", "gamepad", gamepadLayout) -- 2068
		local jumpTag = storyTarget:keyTagFor("jump", "gamepad", gamepadLayout) -- 2069
		promptText = ((((((("按 " .. interactTag) .. " / ") .. jumpTag) .. " 继续  (") .. tostring(stepNum)) .. "/") .. tostring(totalNum)) .. ")" -- 2070
	else -- 2070
		promptText = storyTarget:adaptHintSentence( -- 2072
			((("按 E / 空格 / 左键 继续  (" .. tostring(stepNum)) .. "/") .. tostring(totalNum)) .. ")", -- 2073
			inputMode, -- 2074
			gamepadLayout -- 2075
		) -- 2075
	end -- 2075
	local subPulse = ready and 0.7 + 0.3 * math.sin(self.time * 4.2) or 0.35 -- 2078
	____exports.drawCinematicDialoguePanel( -- 2080
		uiDraw, -- 2080
		uiInkDraw, -- 2080
		uiGlow, -- 2080
		art, -- 2080
		texts, -- 2080
		{ -- 2080
			speaker = speakerIdOf(line), -- 2081
			who = line.who, -- 2082
			text = line.text, -- 2083
			subText = promptText, -- 2084
			subAlpha = subPulse, -- 2085
			urgent = line.urgent == true, -- 2086
			alpha = 0.99, -- 2087
			elapsed = p.storyDialogElapsed, -- 2088
			cx = cx, -- 2089
			cy = cy, -- 2090
			maxW = w - 56 - safe.left - safe.right, -- 2091
			slotPrefix = "story_dlg", -- 2092
			pulsePhase = self.time -- 2093
		} -- 2093
	) -- 2093
end -- 2036
function NarrativeRenderer.prototype.drawDiscoveryMarkers(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, cam, uiScale, assistHintsEnabled, inputMode, gamepadLayout, w, h, safe) -- 2100
	local key = p.room.key -- 2116
	local ox = p.ox -- 2117
	local px = p.player.x -- 2118
	local target -- 2119
	if key == "prologue" and p.phase == "prologue-follow" then -- 2119
		if not self.triggeredBeats.opt_pinwheel and math.abs(px - (ox + 125)) <= 165 then -- 2119
			target = {beat = "opt_pinwheel", wx = ox + 125, wy = 76, label = "纸风车"} -- 2123
		elseif not self.triggeredBeats.p3_well and math.abs(px - (ox + 485)) <= 150 then -- 2123
			target = {beat = "p3_well", wx = ox + 485, wy = 68, label = "红绳木桶"} -- 2125
		end -- 2125
	elseif key == "s2-drygoods" then -- 2125
		if self.lastS2BoardOpen and not self.triggeredBeats.opt_shadowdisc and math.abs(px - (ox + 555)) <= 155 then -- 2125
			target = {beat = "opt_shadowdisc", wx = ox + 555, wy = 74, label = "影戏盘"} -- 2129
		elseif not self.triggeredBeats.opt_needlebox and math.abs(px - (ox + 1360)) <= 165 then -- 2129
			target = {beat = "opt_needlebox", wx = ox + 1360, wy = 72, label = "旧针线匣"} -- 2131
		end -- 2131
	elseif key == "xiaoman_journey" then -- 2131
		local outOx = XIAOMAN_WORLD.outsideOffset -- 2134
		local towOx = XIAOMAN_WORLD.towerOffset -- 2135
		if not self.triggeredBeats.opt_shell and math.abs(px - (outOx + 890)) <= 160 then -- 2135
			target = {beat = "opt_shell", wx = outOx + 890, wy = 78, label = "贝壳风铃"} -- 2137
		elseif not self.triggeredBeats.opt_hollow and math.abs(px - (XIAOMAN_WORLD.forestBurrowX0 + 50)) <= 145 then -- 2137
			target = {beat = "opt_hollow", wx = XIAOMAN_WORLD.forestBurrowX0 + 50, wy = 56, label = "老松树洞"} -- 2139
		elseif p.phase == "tower-wait" and not self.triggeredBeats.opt_lantern and math.abs(px - (towOx + 345)) <= 135 then -- 2139
			target = {beat = "opt_lantern", wx = towOx + 345, wy = 74, label = "晓风旧灯"} -- 2141
		end -- 2141
	elseif key == "outside" and not self.triggeredBeats.opt_shell and math.abs(px - (ox + 890)) <= 160 then -- 2141
		target = {beat = "opt_shell", wx = ox + 890, wy = 78, label = "贝壳风铃"} -- 2144
	elseif key == "forest" and not self.triggeredBeats.opt_hollow and math.abs(px - (ox + 350)) <= 145 then -- 2144
		target = {beat = "opt_hollow", wx = ox + 350, wy = 56, label = "老松树洞"} -- 2146
	elseif key == "tower" and p.phase == "tower-wait" and not self.triggeredBeats.opt_lantern and math.abs(px - (ox + 345)) <= 135 then -- 2146
		target = {beat = "opt_lantern", wx = ox + 345, wy = 74, label = "晓风旧灯"} -- 2148
	end -- 2148
	if target == nil then -- 2148
		return -- 2152
	end -- 2152
	local scale = math.max(0.25, uiScale) -- 2154
	local pt = cam:worldToScreen(target.wx, target.wy, 0) -- 2155
	local sx = math.max( -- 2156
		72 + safe.left, -- 2156
		math.min(w - 72 - safe.right, pt.x / scale) -- 2156
	) -- 2156
	local sy = math.max( -- 2157
		96 + safe.bottom, -- 2157
		math.min( -- 2157
			h - 110 - safe.top, -- 2157
			pt.y / scale + math.sin(self.time * 3) * 3 -- 2157
		) -- 2157
	) -- 2157
	local pulse = 0.65 + 0.35 * math.sin(self.time * 4) -- 2158
	fillRadialGlow( -- 2160
		uiGlow, -- 2160
		sx, -- 2160
		sy, -- 2160
		26, -- 2160
		26, -- 2160
		Color( -- 2160
			246, -- 2160
			208, -- 2160
			134, -- 2160
			math.floor(74 * pulse + 0.5) -- 2160
		), -- 2160
		Color(246, 208, 134, 0), -- 2160
		10 -- 2160
	) -- 2160
	drawBlossomDot( -- 2161
		uiInkDraw, -- 2161
		art, -- 2161
		"disc_glint", -- 2161
		sx, -- 2161
		sy, -- 2161
		10, -- 2161
		PALETTE.amberCore, -- 2161
		0.92 * pulse, -- 2161
		4 -- 2161
	) -- 2161
	local nearEnough = math.abs(px - target.wx) <= 95 -- 2163
	if nearEnough then -- 2163
		local rawTag = assistHintsEnabled and (getActiveTarget():adaptWorldKeyTag("E", inputMode, gamepadLayout) .. " 细看 · ") .. target.label or "细看 · " .. target.label -- 2165
		local tw = visualTextWidth(rawTag, 15) + 28 -- 2168
		drawSilkVeil( -- 2169
			uiDraw, -- 2169
			art, -- 2169
			"disc_tag_veil", -- 2169
			sx, -- 2169
			sy + 24, -- 2169
			tw, -- 2169
			24, -- 2169
			PALETTE.inkWash, -- 2169
			0.78, -- 2169
			1 -- 2169
		) -- 2169
		texts:put( -- 2170
			"xs", -- 2170
			rawTag, -- 2170
			sx, -- 2170
			sy + 24, -- 2170
			toColor(PALETTE.amberCore), -- 2170
			0.5, -- 2170
			0.5, -- 2170
			"Center", -- 2170
			0.6, -- 2170
			0.94, -- 2170
			0.08 -- 2170
		) -- 2170
	end -- 2170
end -- 2100
function NarrativeRenderer.prototype.drawDialogueStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, safe, cam, uiScale, worldPromptActive) -- 2180
	if uiScale == nil then -- 2180
		uiScale = 1 -- 2192
	end -- 2192
	if worldPromptActive == nil then -- 2192
		worldPromptActive = false -- 2193
	end -- 2193
	self.lastRenderMode = "none" -- 2195
	local cx = w * 0.5 -- 2196
	local touchLift = inputMode == "touch" and self.letterbox <= 0.4 and 22 or 0 -- 2197
	local cy = (self.letterbox > 0.4 and 46 or 54) + touchLift + safe.bottom * 0.5 -- 2198
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 2198
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 2202
		local capY = cy + 52 -- 2203
		drawSilkVeil( -- 2204
			uiDraw, -- 2204
			art, -- 2204
			"mute_sfx_veil", -- 2204
			cx, -- 2204
			capY, -- 2204
			172, -- 2204
			26, -- 2204
			PALETTE.inkWarm, -- 2204
			0.76 * capAlpha, -- 2204
			0 -- 2204
		) -- 2204
		texts:put( -- 2205
			"xs", -- 2205
			self.muteCaption, -- 2205
			cx, -- 2205
			capY, -- 2205
			toColor(PALETTE.amberCore), -- 2205
			0.5, -- 2205
			0.5, -- 2205
			"Center", -- 2205
			1.4, -- 2205
			0.94 * capAlpha, -- 2205
			0.08 -- 2205
		) -- 2205
	end -- 2205
	if (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-count" then -- 2205
		local done = p.countTick >= GATE_COUNT_END -- 2209
		self.lastRenderMode = "cinematic" -- 2210
		____exports.drawCinematicDialoguePanel( -- 2211
			uiDraw, -- 2211
			uiInkDraw, -- 2211
			uiGlow, -- 2211
			art, -- 2211
			texts, -- 2211
			{ -- 2211
				speaker = done and "xiaoman" or "narrator", -- 2212
				who = done and "小满" or "", -- 2213
				text = done and "……二十了。我往北去了。" or "铁门合拢了。她在门外安静地数着数，等里面的人出来……", -- 2214
				alpha = 0.98, -- 2215
				elapsed = 0.5, -- 2216
				cx = cx, -- 2217
				cy = cy, -- 2218
				maxW = w - 56 - safe.left - safe.right, -- 2219
				slotPrefix = "gate_cnt_dlg", -- 2220
				pulsePhase = self.time -- 2221
			} -- 2221
		) -- 2221
		return -- 2223
	end -- 2223
	if self.activeLine == nil then -- 2223
		return -- 2227
	end -- 2227
	local sp = speakerIdOf(self.activeLine) -- 2230
	local tier = dialogueTierOf(self.activeLine) -- 2231
	if tier == "bark" and self.activeLine.urgent ~= true and self:isCombatHot(p) then -- 2231
		return -- 2235
	end -- 2235
	if tier == "bark" and cam ~= nil then -- 2235
		local anchor = self:resolveSpeakerAnchor(p, sp) -- 2240
		if anchor ~= nil then -- 2240
			self:drawBarkBubble( -- 2242
				uiDraw, -- 2243
				uiInkDraw, -- 2244
				uiGlow, -- 2245
				art, -- 2246
				texts, -- 2247
				self.activeLine, -- 2248
				anchor, -- 2249
				cam, -- 2250
				uiScale, -- 2251
				w, -- 2252
				h, -- 2253
				safe, -- 2254
				worldPromptActive -- 2255
			) -- 2255
			return -- 2257
		end -- 2257
	end -- 2257
	self.lastRenderMode = "cinematic" -- 2262
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 2263
	____exports.drawCinematicDialoguePanel( -- 2264
		uiDraw, -- 2264
		uiInkDraw, -- 2264
		uiGlow, -- 2264
		art, -- 2264
		texts, -- 2264
		{ -- 2264
			speaker = sp, -- 2265
			who = self.activeLine.who, -- 2266
			text = self.activeLine.text, -- 2267
			urgent = self.activeLine.urgent == true, -- 2268
			alpha = fadeOut, -- 2269
			elapsed = self.activeLineElapsed, -- 2270
			cx = cx, -- 2271
			cy = cy, -- 2272
			maxW = w - 56 - safe.left - safe.right, -- 2273
			slotPrefix = "main_dlg", -- 2274
			pulsePhase = self.time -- 2275
		} -- 2275
	) -- 2275
end -- 2180
function NarrativeRenderer.prototype.resolveGuideWithFlash(self, p, assistHintsEnabled, precomputed) -- 2280
	local base = precomputed or resolveObjectiveGuide(p, assistHintsEnabled) -- 2285
	if p.room.key == "tutorial" then -- 2285
		return base -- 2287
	end -- 2287
	if p.flash ~= "" and p.flashT > 0 and not self:isCombatNoiseFlash(p.flash) then -- 2287
		if not assistHintsEnabled then -- 2287
			local cleanFlash = self:stripKeyHintClause(p.flash) -- 2291
			if cleanFlash ~= "" then -- 2291
				local isDanger = (string.find(cleanFlash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "追", nil, true) or 0) - 1 >= 0 -- 2293
				local cue = isDanger and "危" or ((p.room.key == "tower" or p.room.key == "xiaoman_journey" and (string.find(p.phase, "tower-", nil, true) or 0) - 1 == 0 or p.room.key == "prologue") and "" or (p.childMode and "潜" or "")) -- 2294
				return __TS__ObjectAssign({}, base, {cue = cue, headline = cleanFlash, urgent = isDanger}) -- 2295
			end -- 2295
		elseif not base.urgent then -- 2295
			local isDanger = (string.find(p.flash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "追", nil, true) or 0) - 1 >= 0 -- 2298
			if isDanger or (string.find(p.flash, "受惊", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "缺料", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "改制", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "退回", nil, true) or 0) - 1 >= 0 then -- 2298
				return __TS__ObjectAssign({}, base, {cue = isDanger and "危" or base.cue, headline = p.flash, urgent = isDanger}) -- 2300
			end -- 2300
		end -- 2300
	end -- 2300
	return base -- 2304
end -- 2280
function NarrativeRenderer.prototype.composeGuidanceLine(self, p, assistHintsEnabled) -- 2308
	local g = self:resolveGuideWithFlash(p, assistHintsEnabled) -- 2309
	return {cue = g.cue, text = g.headline, urgent = g.urgent} -- 2310
end -- 2308
function NarrativeRenderer.prototype.composeNarrativeLine(self, p, assistHintsEnabled) -- 2314
	if self.activeLine ~= nil then -- 2314
		local spoken = self.activeLine.who ~= "" and ((self.activeLine.who .. "：「") .. self.activeLine.text) .. "」" or self.activeLine.text -- 2316
		local cue = self.activeLine.who == "周戍" and "兄" or (self.activeLine.who == "小满" and "妹" or "") -- 2319
		return {cue = cue, text = spoken, urgent = self.activeLine.urgent == true} -- 2321
	end -- 2321
	return self:composeGuidanceLine(p, assistHintsEnabled) -- 2323
end -- 2314
function NarrativeRenderer.prototype.drawGateCountOverlay(self, uiDraw, uiInkDraw, art, texts, p, w, h) -- 2326
	local frac = math.min(1, p.countTick / GATE_COUNT_END) -- 2335
	local countNum = gateCountAtTick(p.countTick) -- 2336
	uiDraw:drawRect( -- 2337
		Rect(0, 0, w, h), -- 2337
		Color( -- 2337
			7, -- 2337
			9, -- 2337
			15, -- 2337
			math.floor(78 + frac * 116 + 0.5) -- 2337
		) -- 2337
	) -- 2337
	local cy = h * 0.56 -- 2339
	art:tryPlace( -- 2340
		"ink_petal_mist", -- 2340
		"gate_count_mist", -- 2340
		w * 0.5, -- 2340
		cy, -- 2340
		290, -- 2340
		220, -- 2340
		{ -- 2340
			color = toColor(PALETTE.inkMist), -- 2341
			opacity = 0.34 + frac * 0.2, -- 2341
			layer = 0 -- 2341
		} -- 2341
	) -- 2341
	drawMistCurve( -- 2343
		art, -- 2343
		"gate_count_wisp", -- 2343
		w * 0.5, -- 2343
		cy - 8, -- 2343
		420, -- 2343
		76, -- 2343
		PALETTE.jadeMist, -- 2343
		0.22, -- 2343
		0 -- 2343
	) -- 2343
	local numZh = toChineseUpper(countNum) -- 2345
	texts:put( -- 2346
		"title", -- 2346
		numZh, -- 2346
		w * 0.5, -- 2346
		cy + 8, -- 2346
		toColor(PALETTE.textBright), -- 2346
		0.5, -- 2346
		0.5, -- 2346
		"Center", -- 2346
		12, -- 2346
		0.42 + frac * 0.56, -- 2346
		0.1 -- 2346
	) -- 2346
	drawHairline( -- 2347
		uiInkDraw, -- 2347
		art, -- 2347
		"gate_count_div", -- 2347
		w * 0.5, -- 2347
		cy - 34, -- 2347
		240, -- 2347
		PALETTE.silkDim, -- 2347
		0.62, -- 2347
		true, -- 2347
		2 -- 2347
	) -- 2347
	texts:put( -- 2348
		"sm", -- 2348
		"城外静候 · 默数至二十", -- 2348
		w * 0.5, -- 2348
		cy - 58, -- 2348
		toColor(PALETTE.textMid), -- 2348
		0.5, -- 2348
		0.5, -- 2348
		"Center", -- 2348
		3.4, -- 2348
		0.84, -- 2348
		0.08 -- 2348
	) -- 2348
end -- 2326
function NarrativeRenderer.prototype.drawTowerRegistryCard(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout) -- 2358
	local cardW = 588 -- 2371
	local cardH = 382 -- 2372
	local cx = (w - cardW) * 0.5 -- 2373
	local cy = (h - cardH) * 0.5 + 10 -- 2374
	local midX = w * 0.5 -- 2375
	local midY = cy + cardH * 0.5 -- 2376
	uiDraw:drawRect( -- 2379
		Rect(0, 0, w, h), -- 2379
		Color(7, 9, 15, 174) -- 2379
	) -- 2379
	art:tryPlace( -- 2380
		"ink_frame_mask", -- 2380
		"reg_shadow", -- 2380
		midX, -- 2380
		midY - 6, -- 2380
		cardW + 58, -- 2380
		cardH + 50, -- 2380
		{ -- 2380
			color = toColor(PALETTE.voidDark), -- 2381
			opacity = 0.82, -- 2381
			layer = -1 -- 2381
		} -- 2381
	) -- 2381
	if not art:tryPlace( -- 2381
		"ink_song_paper", -- 2385
		"registry_song_paper", -- 2385
		midX, -- 2385
		midY, -- 2385
		cardW, -- 2385
		cardH, -- 2385
		{opacity = 0.98, layer = 1} -- 2385
	) then -- 2385
		uiDraw:drawRect( -- 2386
			Rect(cx, cy, cardW, cardH), -- 2386
			toColor(PALETTE.xuanPaper, 246), -- 2386
			1, -- 2386
			toColor(PALETTE.silkDim, 180) -- 2386
		) -- 2386
	end -- 2386
	fillRadialGlow( -- 2388
		uiGlow, -- 2388
		midX, -- 2388
		midY + 46, -- 2388
		240, -- 2388
		130, -- 2388
		Color(235, 224, 202, 14), -- 2388
		Color(235, 224, 202, 0), -- 2388
		14 -- 2388
	) -- 2388
	local padX = 46 -- 2391
	local padY = 36 -- 2392
	local inX = cx + padX -- 2393
	local inY = cy + padY -- 2394
	local inW = cardW - padX * 2 -- 2395
	local inH = cardH - padY * 2 -- 2396
	local redSilk = toColor(PALETTE.rouge, 118) -- 2397
	local redSilkFaint = toColor(PALETTE.rouge, 64) -- 2398
	uiInkDraw:drawRect( -- 2400
		Rect(inX, inY, inW, inH), -- 2400
		Color(0, 0, 0, 0), -- 2400
		0.9, -- 2400
		redSilk -- 2400
	) -- 2400
	uiInkDraw:drawRect( -- 2401
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 2401
		Color(0, 0, 0, 0), -- 2401
		0.55, -- 2401
		redSilkFaint -- 2401
	) -- 2401
	local headY = inY + inH - 28 -- 2404
	texts:put( -- 2405
		"md", -- 2405
		"北塔入塔登记簿 · 末页", -- 2405
		inX + 20, -- 2405
		headY, -- 2405
		toColor(PALETTE.xuanInk), -- 2405
		0, -- 2405
		0.5, -- 2405
		"Left", -- 2405
		2.4, -- 2405
		0.94, -- 2405
		0 -- 2405
	) -- 2405
	texts:put( -- 2406
		"xs", -- 2406
		"守望行记", -- 2406
		inX + inW - 20, -- 2406
		headY, -- 2406
		toColor(PALETTE.xuanInkSub), -- 2406
		1, -- 2406
		0.5, -- 2406
		"Right", -- 2406
		2, -- 2406
		0.78, -- 2406
		0 -- 2406
	) -- 2406
	uiInkDraw:drawSegment( -- 2407
		Vec2(inX + 14, headY - 22), -- 2407
		Vec2(inX + inW - 14, headY - 22), -- 2407
		0.85, -- 2407
		redSilk -- 2407
	) -- 2407
	local reunion = #p.endingLines >= 2 and p.endingLines[2] ~= "" or p.storyRoute == "soldier" -- 2410
	local row1Y = headY - 56 -- 2411
	texts:put( -- 2412
		"sm", -- 2412
		"肆拾壹   小满 · 持宁村所铜腰牌与手书 · 已入塔", -- 2412
		inX + 20, -- 2412
		row1Y, -- 2412
		toColor(PALETTE.xuanInk), -- 2412
		0, -- 2412
		0.5, -- 2412
		"Left", -- 2412
		0.8, -- 2412
		0.94, -- 2412
		0 -- 2412
	) -- 2412
	texts:put( -- 2413
		"xs", -- 2414
		reunion and "附注：兄妹并肩抵塔；怀铜腰牌、手书一纸。" or (("附注：" .. NEEDLE_NOTE_LINES[1]) .. " —— ") .. NEEDLE_NOTE_LINES[2], -- 2415
		inX + 20, -- 2416
		row1Y - 28, -- 2417
		toColor(PALETTE.xuanInkSub), -- 2418
		0, -- 2419
		0.5, -- 2420
		"Left", -- 2421
		0.6, -- 2422
		0.88, -- 2423
		0 -- 2424
	) -- 2424
	uiInkDraw:drawSegment( -- 2426
		Vec2(inX + 16, row1Y - 48), -- 2426
		Vec2(inX + inW - 16, row1Y - 48), -- 2426
		0.65, -- 2426
		redSilkFaint -- 2426
	) -- 2426
	local blankY = row1Y - 80 -- 2429
	local pulse = 0.66 + 0.34 * math.sin(self.time * 2.2) -- 2430
	if reunion then -- 2430
		texts:put( -- 2432
			"sm", -- 2432
			"肆拾贰   周戍 · 兄妹同行 · 已入塔", -- 2432
			inX + 20, -- 2432
			blankY, -- 2432
			toColor(PALETTE.xuanInk), -- 2432
			0, -- 2432
			0.5, -- 2432
			"Left", -- 2432
			0.8, -- 2432
			0.94, -- 2432
			0 -- 2432
		) -- 2432
		texts:put( -- 2433
			"xs", -- 2433
			"附注：门内断后脱身，同抵北塔值夜室。", -- 2433
			inX + 20, -- 2433
			blankY - 26, -- 2433
			toColor(PALETTE.xuanInkSub), -- 2433
			0, -- 2433
			0.5, -- 2433
			"Left", -- 2433
			0.6, -- 2433
			0.86, -- 2433
			0 -- 2433
		) -- 2433
	else -- 2433
		texts:put( -- 2435
			"sm", -- 2435
			"肆拾贰", -- 2435
			inX + 20, -- 2435
			blankY, -- 2435
			toColor(PALETTE.rouge), -- 2435
			0, -- 2435
			0.5, -- 2435
			"Left", -- 2435
			1, -- 2435
			0.92, -- 2435
			0 -- 2435
		) -- 2435
		uiInkDraw:drawSegment( -- 2436
			Vec2(inX + 94, blankY - 7), -- 2436
			Vec2(inX + inW - 116, blankY - 7), -- 2436
			0.95, -- 2436
			toColor(PALETTE.xuanInkSub, 155 * pulse) -- 2436
		) -- 2436
		texts:put( -- 2437
			"xs", -- 2437
			"（空行留待）", -- 2437
			inX + inW - 104, -- 2437
			blankY, -- 2437
			toColor(PALETTE.xuanInkSub), -- 2437
			0, -- 2437
			0.5, -- 2437
			"Left", -- 2437
			1, -- 2437
			0.82 * pulse, -- 2437
			0 -- 2437
		) -- 2437
	end -- 2437
	if p.phase == "tower-end" then -- 2437
		local signY = inY + 46 -- 2442
		texts:put( -- 2443
			"banner", -- 2443
			"向西守望", -- 2443
			midX - 18, -- 2443
			signY, -- 2443
			toColor(PALETTE.xuanInk), -- 2443
			0.5, -- 2443
			0.5, -- 2443
			"Center", -- 2443
			6.5, -- 2443
			0.92, -- 2443
			0 -- 2443
		) -- 2443
		drawLoneSeal( -- 2444
			uiInkDraw, -- 2444
			art, -- 2444
			texts, -- 2444
			"reg_lone_seal", -- 2444
			midX + 86, -- 2444
			signY, -- 2444
			22, -- 2444
			42, -- 2444
			"守", -- 2444
			"望", -- 2444
			PALETTE.sealRed, -- 2444
			PALETTE.sealText, -- 2444
			0.92, -- 2444
			4 -- 2444
		) -- 2444
		drawSilkVeil( -- 2446
			uiDraw, -- 2446
			art, -- 2446
			"reg_hint_veil", -- 2446
			midX, -- 2446
			cy - 28, -- 2446
			390, -- 2446
			32, -- 2446
			PALETTE.inkWash, -- 2446
			0.72, -- 2446
			0 -- 2446
		) -- 2446
		local rawEndHint = assistHintsEnabled and (inputMode == "kbm" and "按 E / 左键继续     ·     Esc 暂歇" or "按 E 再次启程     ·     Esc 暂歇") or "Esc 暂歇" -- 2447
		local endHint = getActiveTarget():adaptHintSentence(rawEndHint, inputMode, gamepadLayout) -- 2450
		texts:put( -- 2451
			"xs", -- 2451
			endHint, -- 2451
			midX, -- 2451
			cy - 28, -- 2451
			toColor(PALETTE.textMid), -- 2451
			0.5, -- 2451
			0.5, -- 2451
			"Center", -- 2451
			1.6, -- 2451
			0.92, -- 2451
			0.08 -- 2451
		) -- 2451
	end -- 2451
end -- 2358
function NarrativeRenderer.prototype.drawAreaBanner(self, uiDraw, uiInkDraw, art, texts, roomKey, w, h, safe) -- 2455
	if safe == nil then -- 2455
		safe = ZERO_SAFE_INSETS -- 2463
	end -- 2463
	local theme = themeOf(roomKey) -- 2465
	local t = self.bannerT / math.max(0.1, self.bannerMax) -- 2466
	local alpha = 1 -- 2467
	if t > 0.82 then -- 2467
		alpha = (1 - t) / 0.18 -- 2469
	elseif t < 0.3 then -- 2469
		alpha = t / 0.3 -- 2471
	end -- 2471
	alpha = math.max( -- 2473
		0, -- 2473
		math.min(1, alpha) -- 2473
	) -- 2473
	if alpha <= 0.02 then -- 2473
		return -- 2475
	end -- 2475
	local titleStr = self.customWatermarkTitle ~= "" and self.customWatermarkTitle or theme.titleZh -- 2478
	local subStr = self.customWatermarkSub ~= "" and self.customWatermarkSub or (theme.actCode .. " · ") .. theme.volumeTagZh -- 2479
	local rx = w - 26 - safe.right -- 2480
	local ty = h - 114 - safe.top -- 2481
	local tw = math.max( -- 2482
		visualTextWidth(titleStr, 20), -- 2482
		visualTextWidth(subStr, 14) -- 2482
	) + 34 -- 2482
	local cx = rx - tw * 0.5 + 8 -- 2483
	drawSilkVeil( -- 2485
		uiDraw, -- 2485
		art, -- 2485
		"banner_veil", -- 2485
		cx, -- 2485
		ty - 8, -- 2485
		tw + 16, -- 2485
		48, -- 2485
		PALETTE.inkWash, -- 2485
		0.62 * alpha, -- 2485
		-1 -- 2485
	) -- 2485
	drawHairline( -- 2486
		uiInkDraw, -- 2486
		art, -- 2486
		"banner_line", -- 2486
		cx, -- 2486
		ty - 10, -- 2486
		tw - 12, -- 2486
		PALETTE.silkDim, -- 2486
		0.52 * alpha, -- 2486
		false, -- 2486
		2 -- 2486
	) -- 2486
	local dotCol = (roomKey == "gate" or (string.find(titleStr, "北城门", nil, true) or 0) - 1 >= 0) and PALETTE.rouge or PALETTE.silkLine -- 2487
	drawBlossomDot( -- 2488
		uiInkDraw, -- 2488
		art, -- 2488
		"banner_mid_dot", -- 2488
		rx - tw + 22, -- 2488
		ty + 2, -- 2488
		7, -- 2488
		dotCol, -- 2488
		0.84 * alpha, -- 2488
		4 -- 2488
	) -- 2488
	texts:put( -- 2489
		"sm", -- 2489
		titleStr, -- 2489
		rx, -- 2489
		ty + 2, -- 2489
		toColor(PALETTE.textBright), -- 2489
		1, -- 2489
		0.5, -- 2489
		"Right", -- 2489
		1.4, -- 2489
		0.92 * alpha, -- 2489
		0.08 -- 2489
	) -- 2489
	texts:put( -- 2490
		"xs", -- 2490
		subStr, -- 2490
		rx, -- 2490
		ty - 20, -- 2490
		toColor(PALETTE.textMid), -- 2490
		1, -- 2490
		0.5, -- 2490
		"Right", -- 2490
		1.2, -- 2490
		0.78 * alpha, -- 2490
		0.06 -- 2490
	) -- 2490
end -- 2455
return ____exports -- 2455