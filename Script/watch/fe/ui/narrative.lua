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
	if urgent then -- 48
		return PALETTE.rouge -- 48
	end -- 48
	if sp == "zhoushu" then -- 49
		return PALETTE.cyan -- 49
	end -- 49
	if sp == "xiaoman" then -- 50
		return PALETTE.amber -- 50
	end -- 50
	if sp == "father" then -- 51
		return PALETTE.amberDim -- 51
	end -- 51
	if sp == "mother" then -- 52
		return PALETTE.rougeSoft -- 52
	end -- 52
	if sp == "raider" then -- 53
		return PALETTE.rouge -- 53
	end -- 53
	if sp == "guard" then -- 54
		return PALETTE.amberCore -- 54
	end -- 54
	if sp == "scavenger" then -- 55
		return PALETTE.silkDim -- 55
	end -- 55
	return PALETTE.silkLine -- 56
end -- 47
function ____exports.speakerSealOf(sp) -- 59
	if sp == "zhoushu" then -- 60
		return "兄" -- 60
	end -- 60
	if sp == "xiaoman" then -- 61
		return "妹" -- 61
	end -- 61
	if sp == "father" then -- 62
		return "父" -- 62
	end -- 62
	if sp == "mother" then -- 63
		return "母" -- 63
	end -- 63
	if sp == "raider" then -- 64
		return "寇" -- 64
	end -- 64
	if sp == "scavenger" then -- 65
		return "民" -- 65
	end -- 65
	if sp == "guard" then -- 66
		return "卒" -- 66
	end -- 66
	return "记" -- 67
end -- 59
local function speakerPortraitPath(sp) -- 70
	if sp == "zhoushu" then -- 71
		return { -- 72
			path = "assets/art/actors-hd.clip|soldier_idle", -- 72
			wScale = 0.44, -- 72
			hScale = 0.92, -- 72
			yOff = -2, -- 72
			smooth = false -- 72
		} -- 72
	end -- 72
	if sp == "xiaoman" then -- 74
		return { -- 75
			path = "assets/art/actors-hd.clip|child_idle", -- 75
			wScale = 0.42, -- 75
			hScale = 0.88, -- 75
			yOff = -2, -- 75
			smooth = false -- 75
		} -- 75
	end -- 75
	if sp == "guard" then -- 77
		return { -- 78
			path = "assets/art/sprites_fe.clip|tower_guard_lantern", -- 78
			wScale = 0.62, -- 78
			hScale = 0.88, -- 78
			yOff = -1, -- 78
			smooth = false -- 78
		} -- 78
	end -- 78
	if sp == "raider" then -- 80
		return { -- 81
			path = "assets/art/sprites.clip|enemy_idle", -- 81
			wScale = 0.56, -- 81
			hScale = 0.86, -- 81
			yOff = -1, -- 81
			smooth = false -- 81
		} -- 81
	end -- 81
	if sp == "scavenger" then -- 83
		return { -- 84
			path = "assets/art/sprites.clip|scavenger_idle", -- 84
			wScale = 0.36, -- 84
			hScale = 0.86, -- 84
			yOff = -1, -- 84
			smooth = false -- 84
		} -- 84
	end -- 84
	if sp == "father" then -- 86
		return { -- 87
			path = "assets/art/cutscene_story_parts.clip|prologue_father_hand", -- 87
			wScale = 0.86, -- 87
			hScale = 0.72, -- 87
			yOff = 0, -- 87
			smooth = true -- 87
		} -- 87
	end -- 87
	if sp == "mother" then -- 89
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
	if a <= 0.02 then -- 111
		return -- 112
	end -- 112
	local accent = ____exports.speakerAccentOf(speaker, urgent) -- 114
	local half = size * 0.5 -- 115
	if uiGlow ~= nil then -- 116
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
	if spriteSpec ~= nil then -- 143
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
	if a <= 0.02 or opts.text == "" then -- 205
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
	if divX1 > divX0 + 24 then -- 265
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
	if hasSub then -- 283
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
	if canCarry and self.activeLine ~= nil then -- 352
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
	if line ~= nil then -- 387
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
	if self.triggeredBeats[beatKey] then -- 416
		return false -- 417
	end -- 417
	self.triggeredBeats[beatKey] = true -- 419
	if replaceCurrent or self.isCarryOverLine then -- 420
		self:setActiveLine(nil) -- 421
		self.queuedLines = {} -- 422
	end -- 422
	local i = 0 -- 424
	do -- 424
		i = 0 -- 425
		while i < #lineIds do -- 425
			local d = dialogueById(lineIds[i + 1]) -- 426
			if d ~= nil then -- 427
				if self.activeLine == nil then -- 428
					self:setActiveLine(d) -- 429
				else -- 429
					local ____self_queuedLines_0 = self.queuedLines -- 431
					____self_queuedLines_0[#____self_queuedLines_0 + 1] = d -- 431
				end -- 431
			end -- 431
			i = i + 1 -- 425
		end -- 425
	end -- 425
	return true -- 435
end -- 415
function NarrativeRenderer.prototype.showMuteCaption(self, key, duration) -- 438
	if duration == nil then -- 438
		duration = 1.9 -- 438
	end -- 438
	local txt = MUTE_SFX_CAPTIONS[key] -- 439
	if txt ~= nil and txt ~= "" then -- 440
		self.muteCaption = txt -- 441
		self.muteCaptionT = duration -- 442
	end -- 442
end -- 438
function NarrativeRenderer.prototype.stepScriptedBeats(self, p, events, interactPressed, audio) -- 446
	if interactPressed == nil then -- 446
		interactPressed = false -- 446
	end -- 446
	local key = p.room.key -- 447
	local ox = p.ox -- 448
	local px = p.player.x -- 449
	if events ~= nil then -- 452
		if events.knockPulse then -- 453
			self:showMuteCaption("knockTwo", 1.8) -- 454
		end -- 454
		if events.cartJustDocked then -- 456
			self:showMuteCaption("cartDock", 2) -- 457
		end -- 457
		if events.bottleLanded then -- 459
			local isBasin = (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 -- 460
			self:showMuteCaption(isBasin and "basinRing" or "brickClink", 2) -- 461
		end -- 461
		local ei = 0 -- 463
		do -- 463
			ei = 0 -- 464
			while ei < #events.rawEvents do -- 464
				local ev = events.rawEvents[ei + 1] -- 465
				if ev.name == "storyBeat" and ev.data.beat == "tower_door" then -- 466
					self:showMuteCaption("knockReply", 2) -- 467
				end -- 467
				ei = ei + 1 -- 464
			end -- 464
		end -- 464
	end -- 464
	if p.flash ~= "" and p.flash ~= self.lastFlashSeen then -- 471
		self.lastFlashSeen = p.flash -- 472
		if (string.find(p.flash, "枯枝", nil, true) or 0) - 1 >= 0 then -- 473
			self:showMuteCaption("twigSnap", 1.8) -- 474
		elseif (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 then -- 475
			self:showMuteCaption("basinRing", 1.8) -- 476
		elseif (string.find(p.flash, "砖", nil, true) or 0) - 1 >= 0 and key == "village" then -- 477
			self:showMuteCaption("brickClink", 1.8) -- 478
		end -- 478
	end -- 478
	local calmingNow = p.escort.state == "calming" -- 483
	if calmingNow and not self.lastEscortCalming then -- 484
		self:showMuteCaption("knockTwo", 2) -- 485
		self.triggeredBeats.calming_d04 = false -- 486
		self:triggerOnce("calming_d04", {"D04"}, true) -- 487
	end -- 487
	self.lastEscortCalming = calmingNow -- 489
	if key == "prologue" then -- 492
		if p.phase == "prologue-wake" then -- 493
			if p.introTick < 120 then -- 494
				self:triggerOnce("p0_wake_father", {"D30"}, true) -- 495
			else -- 495
				self:triggerOnce("p0_wake_mother", {"D31"}, true) -- 497
			end -- 497
		elseif p.phase == "prologue-shadow" then -- 499
			if p.introTick < 90 then -- 500
				self:triggerOnce("p0_shadow_call", {"D32"}, true) -- 501
			else -- 501
				self:triggerOnce("p0_shadow_raider", {"D33"}, true) -- 503
			end -- 503
		elseif p.phase == "prologue-escape" then -- 505
			self:triggerOnce("p0_shadow_raider", {"D33"}) -- 506
			self:triggerOnce("p0_escape_cry", {"D34"}) -- 507
		elseif p.phase == "prologue-hide" then -- 508
			self.queuedLines = {} -- 510
			if self.activeLine ~= nil and self.activeLine.id ~= "D34" then -- 511
				self:setActiveLine(nil) -- 512
			elseif self.activeLine ~= nil and self.activeLineT > 0.65 then -- 513
				self.activeLineT = 0.65 -- 514
			end -- 514
		elseif p.phase == "prologue-wait" then -- 516
			self:triggerOnce("p1_call", {"D35", "D36"}, true) -- 517
		elseif p.phase == "prologue-give" then -- 518
			self:triggerOnce("p2_give", {"D01", "D02", "D03"}, true) -- 520
		elseif p.phase == "prologue-follow" then -- 521
			if interactPressed and px >= ox + 420 and px <= ox + 560 and math.abs(p.player.y) < 20 then -- 523
				self:triggerOnce("p3_well", {"D21", "D22"}, true) -- 524
			end -- 524
			if interactPressed and px <= ox + 175 and math.abs(p.player.y) < 20 then -- 527
				if self:triggerOnce("opt_pinwheel", {"OPT_PINWHEEL"}, true) then -- 528
					if audio ~= nil then -- 529
						audio:playDiscoveryCue( -- 529
							"opt_pinwheel", -- 529
							"assets/audio/discover/opt_pinwheel.wav", -- 529
							0.82, -- 529
							audio:panForWorldX(px) -- 529
						) -- 529
					end -- 529
				end -- 529
			end -- 529
		end -- 529
		return -- 533
	end -- 533
	if key == "s1-crossroad" then -- 536
		if px < ox + 260 then -- 537
			self:triggerOnce("s1_standoff", {"D23", "D24"}) -- 538
		elseif px >= ox + 380 and self.activeLine ~= nil and self.activeLine.id == "D23" then -- 539
			self:setActiveLine(nil) -- 541
			self.queuedLines = {} -- 542
		end -- 542
		if px >= ox + 920 then -- 544
			self:triggerOnce("s1_after_fight", {"D40", "D41"}) -- 545
		end -- 545
		return -- 547
	end -- 547
	if key == "s2-drygoods" then -- 550
		local boardOpen = false -- 551
		local bi = 0 -- 552
		do -- 552
			bi = 0 -- 553
			while bi < #p.boxes do -- 553
				if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then -- 554
					boardOpen = true -- 555
					break -- 556
				end -- 556
				bi = bi + 1 -- 553
			end -- 553
		end -- 553
		if not boardOpen and px >= ox + 290 and px <= ox + 520 then -- 559
			self:triggerOnce("s2_hint_board", {"D05"}) -- 560
		end -- 560
		if boardOpen and not self.lastS2BoardOpen then -- 562
			self:showMuteCaption("boardDrop", 2) -- 563
			self:triggerOnce("s2_board_drop", {"D42"}, true) -- 564
		end -- 564
		if boardOpen and interactPressed and px >= ox + 470 and px <= ox + 640 and math.abs(p.player.y) < 20 then -- 567
			if self:triggerOnce("opt_shadowdisc", {"OPT_SHADOWDISC"}, true) then -- 568
				if audio ~= nil then -- 569
					audio:playDiscoveryCue( -- 569
						"opt_shadowdisc", -- 569
						"assets/audio/discover/opt_shadowdisc.wav", -- 569
						0.82, -- 569
						audio:panForWorldX(px) -- 569
					) -- 569
				end -- 569
			end -- 569
		end -- 569
		if interactPressed and px >= ox + 1280 and px <= ox + 1440 and math.abs(p.player.y) < 20 then -- 573
			if self:triggerOnce("opt_needlebox", {"OPT_NEEDLEBOX"}, true) then -- 574
				if audio ~= nil then -- 575
					audio:playDiscoveryCue( -- 575
						"opt_needlebox", -- 575
						"assets/audio/discover/opt_needlebox.wav", -- 575
						0.84, -- 575
						audio:panForWorldX(px) -- 575
					) -- 575
				end -- 575
			end -- 575
		end -- 575
		self.lastS2BoardOpen = boardOpen -- 578
		return -- 579
	end -- 579
	if key == "s3-archway" then -- 582
		if px >= ox + 660 and p.partner.alive and math.abs(p.partner.x - px) <= 150 then -- 583
			self:triggerOnce("s3_rejoin", {"D06"}) -- 584
		end -- 584
		return -- 586
	end -- 586
	if key == "c1-yard" then -- 589
		if px >= ox + 220 and px <= ox + 640 then -- 590
			self:triggerOnce("c1_enter", {"C1A", "C1B"}) -- 591
		end -- 591
		local latchRaised = p.run.c1Latch == true -- 593
		if latchRaised and not self.lastC1LatchRaised then -- 594
			self:showMuteCaption("latchOpen", 2) -- 595
			self:triggerOnce("c1_latch", {"C1C"}, true) -- 596
		end -- 596
		self.lastC1LatchRaised = latchRaised -- 598
		return -- 599
	end -- 599
	if key == "c2-granary" then -- 602
		if not p.cartDocked and px >= ox + 260 then -- 603
			self:triggerOnce("c2_groove", {"D07", "D43"}) -- 604
		end -- 604
		if p.cartDocked and not self.lastCartDocked then -- 606
			self:showMuteCaption("latchOpen", 2) -- 607
			self:triggerOnce("c2_docked", {"D08"}, true) -- 608
		end -- 608
		self.lastCartDocked = p.cartDocked -- 610
		return -- 611
	end -- 611
	if key == "gate" then -- 614
		if p.phase == "gate-idle" then -- 615
			self.gateHoldCleared = false -- 616
			self:triggerOnce("g1_winch", {"D59", "D60"}) -- 618
		elseif p.phase == "gate-hold" then -- 619
			if not self.gateHoldCleared then -- 621
				self.gateHoldCleared = true -- 622
				self:setActiveLine(nil) -- 623
				self.queuedLines = {} -- 624
			end -- 624
			if p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp then -- 626
				self:triggerOnce("g2_wound", {"GATE_WOUND", "GATE_WOUND_XM", "GATE_WOUND_ZS"}, true) -- 627
			end -- 627
		elseif p.phase == "gate-send" then -- 629
			local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 631
			self:triggerOnce("g3_farewell", gateWounded and ({"D10", "GATE_SEND_CHILD_XM", "GATE_SEND_CHILD_ZS"}) or ({"D10", "D45"}), true) -- 632
		elseif p.phase == "gate-farewell" or p.phase == "gate-count" then -- 637
			if self.activeLine ~= nil then -- 639
				self:setActiveLine(nil) -- 640
				self.queuedLines = {} -- 641
			end -- 641
		elseif p.phase == "gate-wait" then -- 643
			self:triggerOnce("g4_reunion_call", {"D48", "D49"}, true) -- 644
		elseif p.phase == "gate-hand" then -- 645
			if self.activeLine ~= nil then -- 646
				self:setActiveLine(nil) -- 647
				self.queuedLines = {} -- 648
			end -- 648
		end -- 648
		return -- 651
	end -- 651
	if key == "gatepath" then -- 654
		self:triggerOnce("g06_north", {"G06A", "G06B"}) -- 655
		local carryingNow = p.phase == "gatepath-carry" or p.carryOn -- 656
		if carryingNow and not self.lastGatepathCarry then -- 657
			self:triggerOnce("g06_carry", {"G06C", "D51", "D52"}, true) -- 658
		end -- 658
		self.lastGatepathCarry = carryingNow -- 660
		return -- 661
	end -- 661
	if key == "escort1" then -- 665
		if px >= ox + 170 and px <= ox + 460 then -- 666
			self:triggerOnce("e1_start", {"E1A", "E1B"}) -- 667
		end -- 667
		return -- 669
	end -- 669
	if key == "escort2" then -- 672
		if px >= ox + 220 and px <= ox + 520 then -- 673
			self:triggerOnce("e2_granary", {"E2A", "E2B"}) -- 674
		end -- 674
		return -- 676
	end -- 676
	if key == "escort3" then -- 679
		if px >= ox + 440 and px <= ox + 710 then -- 680
			self:triggerOnce("e3_bench_rest", {"E3A", "E3B"}) -- 681
		end -- 681
		if events ~= nil and events.benchCrafted then -- 683
			local lineId = p.run.story.craftedWeapon == "lantern_gun" and "E3C_LANTERN" or "E3C" -- 684
			self:triggerOnce("e3_bench_crafted", {lineId}, true) -- 685
		end -- 685
		return -- 687
	end -- 687
	if key == "escort4" then -- 690
		if px >= ox + 190 and px <= ox + 460 then -- 691
			self:triggerOnce("e4_cliff", {"E4A", "E4B"}) -- 692
		end -- 692
		return -- 694
	end -- 694
	if key == "escort5" then -- 697
		if px >= ox + 180 and px <= ox + 420 then -- 698
			self:triggerOnce("e5_dawn", {"E5A", "E5B"}) -- 699
		end -- 699
		return -- 701
	end -- 701
	if key == "outside" then -- 704
		if not p.cartDocked and px >= ox + 170 and px <= ox + 280 then -- 706
			self:triggerOnce("o1_gate_silent", {"O1_GATE_SILENT"}) -- 707
		end -- 707
		local redClothBeat = events ~= nil and __TS__ArraySome( -- 709
			events.storyBeats, -- 709
			function(____, b) return b.beat == "red_cart_memory" end -- 709
		) -- 709
		if redClothBeat then -- 710
			self:triggerOnce("o2_red_cloth", {"O2_RED_CLOTH"}, true) -- 711
		end -- 711
		if px >= ox + 760 and px <= ox + 1020 then -- 713
			self:triggerOnce("o3_salt_wind", {"O3_WIND"}) -- 714
		end -- 714
		if interactPressed and px >= ox + 830 and px <= ox + 950 and math.abs(p.player.y) < 20 then -- 716
			if self:triggerOnce("opt_shell", {"OPT_SHELL"}, true) then -- 717
				if audio ~= nil then -- 718
					audio:playDiscoveryCue( -- 718
						"opt_shell", -- 718
						"assets/audio/discover/opt_shell_chime.wav", -- 718
						0.86, -- 718
						audio:panForWorldX(px) -- 718
					) -- 718
				end -- 718
			end -- 718
		end -- 718
		return -- 721
	end -- 721
	if key == "village" then -- 724
		if not p.passed and px >= ox + 170 and px <= ox + 420 then -- 726
			self:triggerOnce("v1_scav_motives", {"V1_SCAV"}) -- 727
		end -- 727
		if not p.passed and p.player.crouch and px >= ox + 296 and px <= ox + 420 then -- 730
			if not self.triggeredBeats.v2_undertable_fear then -- 731
				self:showMuteCaption("knockTwo", 1.8) -- 732
			end -- 732
			self:triggerOnce("v2_undertable_fear", {"V2_UNDERTABLE"}) -- 734
		end -- 734
		if p.passed and px >= ox + 550 and px <= ox + 690 then -- 737
			self:triggerOnce("v3_grate_ask", {"D27", "D28", "D29", "V3_DENIAL"}, true) -- 738
		end -- 738
		return -- 740
	end -- 740
	if key == "forest" then -- 743
		if px >= ox + 680 and px <= ox + 1080 then -- 745
			self:triggerOnce("f2_forest_lonely", {"F2_LONELY"}) -- 746
		end -- 746
		local waterBeat = events ~= nil and __TS__ArraySome( -- 749
			events.storyBeats, -- 749
			function(____, b) return b.beat == "water_lantern" end -- 749
		) -- 749
		if waterBeat or px >= ox + 1190 then -- 750
			self:triggerOnce("f4_creek_lamp", {"F4_CREEK"}) -- 751
		end -- 751
		if interactPressed and px >= ox + 300 and px <= ox + 400 and p.player.crouch then -- 753
			if self:triggerOnce("opt_hollow", {"OPT_HOLLOW"}, true) then -- 754
				if audio ~= nil then -- 755
					audio:playDiscoveryCue( -- 755
						"opt_hollow", -- 755
						"assets/audio/discover/opt_hollow_leaves.wav", -- 755
						0.82, -- 755
						audio:panForWorldX(px) -- 755
					) -- 755
				end -- 755
			end -- 755
		end -- 755
		return -- 758
	end -- 758
	if key == "tower" then -- 761
		if p.phase == "tower-wait" and interactPressed and px >= ox + 300 and px <= ox + 385 then -- 763
			if self:triggerOnce("opt_lantern", {"OPT_LANTERN"}, true) then -- 764
				if audio ~= nil then -- 765
					audio:playDiscoveryCue( -- 765
						"opt_lantern", -- 765
						"assets/audio/discover/opt_lantern_steady.wav", -- 765
						0.84, -- 765
						audio:panForWorldX(px) -- 765
					) -- 765
				end -- 765
			end -- 765
		elseif p.phase == "tower-enter" then -- 767
			self:triggerOnce("t2_knock", {"D14", "D15"}, true) -- 769
		elseif p.phase == "tower-desk" then -- 770
			if p.storyRoute == "soldier" then -- 771
				self:triggerOnce("t3_soldier_talk", { -- 772
					"D53", -- 772
					"D54", -- 772
					"D16", -- 772
					"D17", -- 772
					"D63", -- 772
					"D64" -- 772
				}) -- 772
			else -- 772
				self:triggerOnce("t3_child_talk", {"D16", "D17", "D63", "D64"}) -- 775
			end -- 775
		elseif p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 then -- 777
			self:triggerOnce("t3_reunion_end", {"D55", "D56", "D65"}, true) -- 779
		end -- 779
	end -- 779
end -- 446
function NarrativeRenderer.prototype.speakerWorldX(self, p, line) -- 784
	local sp = speakerIdOf(line) -- 785
	if sp == "zhoushu" then -- 786
		if not p.childMode then -- 787
			return p.player.x -- 787
		end -- 787
		return p.partner.alive and p.partner.x or nil -- 788
	end -- 788
	if sp == "xiaoman" then -- 790
		if p.childMode then -- 791
			return p.player.x -- 791
		end -- 791
		if p.carryOn then -- 792
			return p.player.x -- 792
		end -- 792
		return p.partner.alive and p.partner.x or p.player.x -- 793
	end -- 793
	if sp == "raider" then -- 795
		local bestX -- 796
		local bestDist = 1000000000 -- 797
		local i = 0 -- 798
		do -- 798
			i = 0 -- 799
			while i < #p.enemies do -- 799
				local e = p.enemies[i + 1] -- 800
				if e.alive then -- 801
					local d = math.abs(e.x - p.player.x) -- 802
					if d < bestDist then -- 803
						bestDist = d -- 804
						bestX = e.x -- 805
					end -- 805
				end -- 805
				i = i + 1 -- 799
			end -- 799
		end -- 799
		return bestX -- 809
	end -- 809
	if sp == "scavenger" then -- 811
		return p.scavX > 0 and p.scavX or p.ox + 520 -- 812
	end -- 812
	if sp == "guard" then -- 814
		return p.ox + 600 -- 815
	end -- 815
	return nil -- 817
end -- 784
function NarrativeRenderer.prototype.update(self, dt, p, events, interactPressed, audio) -- 820
	if interactPressed == nil then -- 820
		interactPressed = false -- 820
	end -- 820
	self.time = self.time + dt -- 821
	if self.lastRoomKey ~= p.room.key then -- 822
		self:onEnterRoom(p.room.key) -- 823
	end -- 823
	if self.muteCaptionT > 0 then -- 825
		self.muteCaptionT = math.max(0, self.muteCaptionT - dt) -- 826
	end -- 826
	local hadActiveLine = self.activeLine ~= nil -- 828
	if self.activeLine ~= nil then -- 829
		self.activeLineElapsed = self.activeLineElapsed + dt -- 830
		self.activeLineT = self.activeLineT - dt -- 831
		if self.activeLineT <= 0 then -- 832
			local next = table.remove(self.queuedLines, 1) -- 833
			self:setActiveLine(next) -- 834
		end -- 834
	end -- 834
	self:stepScriptedBeats(p, events, interactPressed, audio) -- 837
	if p.room.key == "tower" and p.phase == "tower-desk" and not p.towerHanded then -- 840
		local deskTalkStarted = self.triggeredBeats.t3_child_talk == true or self.triggeredBeats.t3_soldier_talk == true -- 841
		if deskTalkStarted and hadActiveLine and self.activeLine == nil and #self.queuedLines == 0 and not self.towerDeskTalkFinished then -- 842
			self.towerDeskTalkFinished = true -- 843
			self.guideChangeT = 0.45 -- 844
		end -- 844
	else -- 844
		self.towerDeskTalkFinished = false -- 847
	end -- 847
	if audio ~= nil and self.activeLine ~= nil and self.activeLineSeq ~= self.lastCuedSeq then -- 851
		self.lastCuedSeq = self.activeLineSeq -- 852
		if self.activeLine.voiced ~= true then -- 853
			audio:playDialogueCue( -- 854
				speakerIdOf(self.activeLine), -- 855
				self:speakerWorldX(p, self.activeLine), -- 856
				self.activeLine.urgent == true -- 857
			) -- 857
		end -- 857
	end -- 857
	local wantCinema = p.room.key == "prologue" and p.phase == "prologue-give" or p.room.key == "gate" and (p.phase == "gate-farewell" or p.phase == "gate-count" or p.phase == "gate-wait" or p.phase == "gate-hand") or p.reloadOpen or p.room.key == "tower" and (p.phase == "tower-knock" or p.phase == "tower-given" or p.phase == "tower-end") or p.room.key == "museum" -- 863
	local target = wantCinema and 1 or 0 -- 869
	self.letterbox = self.letterbox + (target - self.letterbox) * math.min(1, dt * 4.5) -- 870
	if p.room.key == "tower" and p.phase ~= "tower-wait" then -- 873
		self.bannerT = 0 -- 874
	end -- 874
	if p.room.key == "prologue" then -- 876
		if self.lastProloguePhase == "prologue-give" and p.phase == "prologue-follow" then -- 877
			self.notePeekT = 2.8 -- 879
		end -- 879
		self.lastProloguePhase = p.phase -- 881
	end -- 881
	if self.notePeekT > 0 then -- 883
		self.notePeekT = math.max(0, self.notePeekT - dt) -- 884
	end -- 884
	if self.bannerT > 0 then -- 886
		self.bannerT = math.max(0, self.bannerT - dt) -- 887
	end -- 887
	if self.wipeT > 0 then -- 889
		self.wipeT = math.max(0, self.wipeT - dt * 2.4) -- 890
	end -- 890
	if self.guideChangeT > 0 then -- 892
		self.guideChangeT = math.max(0, self.guideChangeT - dt) -- 893
	end -- 893
	if self.roleSwitchT > 0 then -- 895
		self.roleSwitchT = math.max(0, self.roleSwitchT - dt) -- 896
	end -- 896
end -- 820
function NarrativeRenderer.prototype.draw(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, cam, uiScale, worldPromptActive, in3D, hasRouteTrackTop, precomputedGuide) -- 900
	if assistHintsEnabled == nil then -- 909
		assistHintsEnabled = true -- 909
	end -- 909
	if inputMode == nil then -- 910
		inputMode = "kbm" -- 910
	end -- 910
	if gamepadLayout == nil then -- 911
		gamepadLayout = "xbox" -- 911
	end -- 911
	if safe == nil then -- 912
		safe = ZERO_SAFE_INSETS -- 912
	end -- 912
	if uiScale == nil then -- 914
		uiScale = 1 -- 914
	end -- 914
	if worldPromptActive == nil then -- 915
		worldPromptActive = false -- 915
	end -- 915
	if in3D == nil then -- 916
		in3D = false -- 916
	end -- 916
	if hasRouteTrackTop == nil then -- 917
		hasRouteTrackTop = false -- 917
	end -- 917
	if self.letterbox > 0.01 then -- 921
		local barH = math.floor(70 * self.letterbox + 0.5) -- 922
		uiDraw:drawRect( -- 923
			Rect(0, h - barH, w, barH), -- 923
			Color(8, 10, 16, 242) -- 923
		) -- 923
		uiDraw:drawRect( -- 924
			Rect(0, 0, w, barH), -- 924
			Color(8, 10, 16, 242) -- 924
		) -- 924
		uiInkDraw:drawSegment( -- 925
			Vec2(0, h - barH), -- 925
			Vec2(w, h - barH), -- 925
			0.7, -- 925
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 925
		) -- 925
		uiInkDraw:drawSegment( -- 926
			Vec2(0, barH), -- 926
			Vec2(w, barH), -- 926
			0.7, -- 926
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 926
		) -- 926
	end -- 926
	if not in3D and p.room.key == "gate" and p.phase == "gate-count" then -- 930
		self:drawGateCountOverlay( -- 931
			uiDraw, -- 931
			uiInkDraw, -- 931
			art, -- 931
			texts, -- 931
			p, -- 931
			w, -- 931
			h -- 931
		) -- 931
	end -- 931
	local showRegistry = not in3D and p.room.key == "tower" and (p.phase == "tower-end" or p.phase == "tower-given" and p.phaseTick >= 120) -- 935
	if showRegistry then -- 936
		self:drawTowerRegistryCard( -- 937
			uiDraw, -- 937
			uiInkDraw, -- 937
			uiGlow, -- 937
			art, -- 937
			texts, -- 937
			p, -- 937
			w, -- 937
			h, -- 937
			assistHintsEnabled, -- 937
			inputMode, -- 937
			gamepadLayout -- 937
		) -- 937
	end -- 937
	if not p.paused and not showRegistry then -- 941
		if cam ~= nil and self.letterbox < 0.35 then -- 942
			self:drawDiscoveryMarkers( -- 943
				uiDraw, -- 943
				uiInkDraw, -- 943
				uiGlow, -- 943
				art, -- 943
				texts, -- 943
				p, -- 943
				cam, -- 943
				uiScale, -- 943
				assistHintsEnabled, -- 943
				inputMode, -- 943
				gamepadLayout, -- 943
				w, -- 943
				h, -- 943
				safe -- 943
			) -- 943
		end -- 943
		self:drawGuidanceStrip( -- 945
			uiDraw, -- 945
			uiInkDraw, -- 945
			uiGlow, -- 945
			art, -- 945
			texts, -- 945
			p, -- 945
			w, -- 945
			h, -- 945
			assistHintsEnabled, -- 945
			inputMode, -- 945
			gamepadLayout, -- 945
			safe, -- 945
			hasRouteTrackTop, -- 945
			precomputedGuide -- 945
		) -- 945
		self:drawDialogueStrip( -- 946
			uiDraw, -- 946
			uiInkDraw, -- 946
			uiGlow, -- 946
			art, -- 946
			texts, -- 946
			p, -- 946
			w, -- 946
			h, -- 946
			inputMode, -- 946
			safe, -- 946
			cam, -- 946
			uiScale, -- 946
			worldPromptActive -- 946
		) -- 946
		if self.notePeekT > 0 and p.room.key == "prologue" and p.phase == "prologue-follow" then -- 947
			self:drawNeedleNotePeek( -- 948
				uiDraw, -- 948
				uiInkDraw, -- 948
				art, -- 948
				texts, -- 948
				w, -- 948
				h, -- 948
				safe -- 948
			) -- 948
		end -- 948
	end -- 948
	if self.bannerT > 0 and not p.paused then -- 953
		self:drawAreaBanner( -- 954
			uiDraw, -- 954
			uiInkDraw, -- 954
			art, -- 954
			texts, -- 954
			p.room.key, -- 954
			w, -- 954
			h -- 954
		) -- 954
	end -- 954
	if self.wipeT > 0.01 then -- 958
		local k = math.min(1, self.wipeT * (in3D and 0.95 or 1.15)) -- 959
		local a = math.floor((in3D and 196 or 255) * k * k + 0.5) -- 960
		uiDraw:drawRect( -- 961
			Rect(0, 0, w, h), -- 961
			Color(9, 11, 17, a) -- 961
		) -- 961
		if not in3D then -- 962
			art:tryPlace( -- 963
				"ink_petal_mist", -- 963
				"wipe_mist", -- 963
				w * 0.5, -- 963
				h * 0.5, -- 963
				w * 0.65, -- 963
				h * 0.65, -- 963
				{ -- 963
					color = toColor(PALETTE.inkMist), -- 964
					opacity = 0.2 * self.wipeT, -- 964
					layer = 5 -- 964
				} -- 964
			) -- 964
		end -- 964
	end -- 964
end -- 900
function NarrativeRenderer.prototype.drawCutsceneDialogue(self, uiDraw, uiInkDraw, art, texts, p, w, h, safe, uiGlow) -- 975
	if safe == nil then -- 983
		safe = ZERO_SAFE_INSETS -- 983
	end -- 983
	if p.paused then -- 986
		return -- 987
	end -- 987
	local key = p.room.key -- 989
	local allowDialogue = key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide" and self.activeLine ~= nil and self.activeLine.id == "D34" or p.phase == "prologue-give") or key == "gate" and p.phase == "gate-wait" or key == "tower" and p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 -- 990
	local cx = w * 0.5 -- 1000
	local cy = (key == "gate" and p.phase == "gate-wait" and 78 or 54) + safe.bottom * 0.5 -- 1001
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 1003
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 1004
		local capY = cy + 52 -- 1005
		drawSilkVeil( -- 1006
			uiDraw, -- 1006
			art, -- 1006
			"cut_mute_veil", -- 1006
			cx, -- 1006
			capY, -- 1006
			172, -- 1006
			26, -- 1006
			PALETTE.inkWarm, -- 1006
			0.76 * capAlpha, -- 1006
			0 -- 1006
		) -- 1006
		texts:put( -- 1007
			"xs", -- 1007
			self.muteCaption, -- 1007
			cx, -- 1007
			capY, -- 1007
			toColor(PALETTE.amberCore), -- 1007
			0.5, -- 1007
			0.5, -- 1007
			"Center", -- 1007
			1.4, -- 1007
			0.94 * capAlpha, -- 1007
			0.08 -- 1007
		) -- 1007
	end -- 1007
	if not allowDialogue or self.activeLine == nil then -- 1010
		return -- 1011
	end -- 1011
	self.lastRenderMode = "cinematic" -- 1013
	local sp = speakerIdOf(self.activeLine) -- 1014
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1015
	____exports.drawCinematicDialoguePanel( -- 1016
		uiDraw, -- 1016
		uiInkDraw, -- 1016
		uiGlow, -- 1016
		art, -- 1016
		texts, -- 1016
		{ -- 1016
			speaker = sp, -- 1017
			who = self.activeLine.who, -- 1018
			text = self.activeLine.text, -- 1019
			urgent = self.activeLine.urgent == true, -- 1020
			alpha = fadeOut, -- 1021
			elapsed = self.activeLineElapsed, -- 1022
			cx = cx, -- 1023
			cy = cy, -- 1024
			maxW = w - 56 - safe.left - safe.right, -- 1025
			slotPrefix = "cut_dlg", -- 1026
			pulsePhase = self.time -- 1027
		} -- 1027
	) -- 1027
end -- 975
function NarrativeRenderer.prototype.isCombatNoiseFlash(self, fl) -- 1032
	return fl == "命中" or fl == "打空" or fl == "翻滚" or fl == "翻滚结束" or (string.find(fl, "敌兵出现", nil, true) or 0) - 1 == 0 or (string.find(fl, "盾面挡下", nil, true) or 0) - 1 == 0 -- 1033
end -- 1032
function NarrativeRenderer.prototype.isKeyHintSegment(self, seg) -- 1041
	return (string.find(seg, "按 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "点 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Shift", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Ctrl", nil, true) or 0) - 1 >= 0 or (string.find(seg, "A/D", nil, true) or 0) - 1 >= 0 or (string.find(seg, "限时", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 再玩", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拉开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 敲", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 递", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 送", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 交", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拿", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 选", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 1", nil, true) or 0) - 1 >= 0 -- 1042
end -- 1041
function NarrativeRenderer.prototype.stripKeyHintClause(self, fl) -- 1064
	if not self:isKeyHintSegment(fl) then -- 1065
		return fl -- 1066
	end -- 1066
	local parts = __TS__StringSplit(fl, " · ") -- 1068
	if #parts <= 1 then -- 1069
		return "" -- 1070
	end -- 1070
	local kept = {} -- 1072
	local i = 0 -- 1073
	do -- 1073
		i = 0 -- 1074
		while i < #parts do -- 1074
			local seg = __TS__StringTrim(parts[i + 1]) -- 1075
			if seg ~= "" and not self:isKeyHintSegment(seg) then -- 1076
				kept[#kept + 1] = seg -- 1077
			end -- 1077
			i = i + 1 -- 1074
		end -- 1074
	end -- 1074
	return table.concat(kept, " · ") -- 1080
end -- 1064
function NarrativeRenderer.prototype.splitInlineKeySegments(self, text) -- 1083
	local out = {} -- 1084
	local cursor = 0 -- 1085
	while cursor < #text do -- 1086
		local lb = (string.find( -- 1087
			text, -- 1087
			"[", -- 1087
			math.max(cursor + 1, 1), -- 1087
			true -- 1087
		) or 0) - 1 -- 1087
		if lb < 0 then -- 1088
			out[#out + 1] = { -- 1089
				isKey = false, -- 1089
				value = __TS__StringSlice(text, cursor) -- 1089
			} -- 1089
			break -- 1090
		end -- 1090
		local rb = (string.find( -- 1092
			text, -- 1092
			"]", -- 1092
			math.max(lb + 1 + 1, 1), -- 1092
			true -- 1092
		) or 0) - 1 -- 1092
		if rb < 0 or rb - lb - 1 <= 0 or rb - lb - 1 > 16 then -- 1093
			out[#out + 1] = { -- 1094
				isKey = false, -- 1094
				value = __TS__StringSlice(text, cursor) -- 1094
			} -- 1094
			break -- 1095
		end -- 1095
		if lb > cursor then -- 1097
			out[#out + 1] = { -- 1098
				isKey = false, -- 1098
				value = __TS__StringSlice(text, cursor, lb) -- 1098
			} -- 1098
		end -- 1098
		out[#out + 1] = { -- 1100
			isKey = true, -- 1100
			value = __TS__StringSlice(text, lb + 1, rb) -- 1100
		} -- 1100
		cursor = rb + 1 -- 1101
	end -- 1101
	return out -- 1103
end -- 1083
function NarrativeRenderer.prototype.measureInlineSegments(self, segs, fontSize) -- 1106
	local total = 0 -- 1107
	local i = 0 -- 1108
	do -- 1108
		i = 0 -- 1109
		while i < #segs do -- 1109
			local seg = segs[i + 1] -- 1110
			if seg.isKey then -- 1111
				total = total + (math.max( -- 1112
					24, -- 1112
					visualTextWidth(seg.value, 14) + 14 -- 1112
				) + 6) -- 1112
			else -- 1112
				total = total + visualTextWidth(seg.value, fontSize) -- 1114
			end -- 1114
			i = i + 1 -- 1109
		end -- 1109
	end -- 1109
	return total -- 1117
end -- 1106
function NarrativeRenderer.prototype.drawInlineSegments(self, uiInkDraw, texts, segs, startX, cy, bucket, fontSize, accent, textCol, alpha, urgent) -- 1120
	local x = startX -- 1133
	local i = 0 -- 1134
	do -- 1134
		i = 0 -- 1135
		while i < #segs do -- 1135
			local seg = segs[i + 1] -- 1136
			if seg.isKey then -- 1137
				local kw = math.max( -- 1138
					24, -- 1138
					visualTextWidth(seg.value, 14) + 14 -- 1138
				) -- 1138
				drawSilkKeycap( -- 1139
					uiInkDraw, -- 1139
					texts, -- 1139
					x + 3, -- 1139
					cy - 10, -- 1139
					kw, -- 1139
					20, -- 1139
					seg.value, -- 1139
					accent, -- 1139
					alpha, -- 1139
					urgent -- 1139
				) -- 1139
				x = x + (kw + 6) -- 1140
			elseif seg.value ~= "" then -- 1141
				texts:put( -- 1142
					bucket, -- 1142
					seg.value, -- 1142
					x, -- 1142
					cy, -- 1142
					toColor(textCol), -- 1142
					0, -- 1142
					0.5, -- 1142
					"Left", -- 1142
					0.4, -- 1142
					0.98 * alpha, -- 1142
					0.12 -- 1142
				) -- 1142
				x = x + visualTextWidth(seg.value, fontSize) -- 1143
			end -- 1143
			i = i + 1 -- 1135
		end -- 1135
	end -- 1135
end -- 1120
function NarrativeRenderer.prototype.drawPrologueEscapeGuide(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe, guide) -- 1149
	self:drawGuidanceStrip( -- 1163
		uiDraw, -- 1163
		uiInkDraw, -- 1163
		uiGlow, -- 1163
		art, -- 1163
		texts, -- 1163
		p, -- 1163
		w, -- 1163
		h, -- 1163
		true, -- 1163
		inputMode, -- 1163
		gamepadLayout, -- 1163
		safe, -- 1163
		false, -- 1163
		guide, -- 1163
		true -- 1163
	) -- 1163
end -- 1149
function NarrativeRenderer.prototype.drawGuidanceStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, hasRouteTrackTop, precomputedGuide, ignoreLetterbox) -- 1173
	if hasRouteTrackTop == nil then -- 1186
		hasRouteTrackTop = false -- 1186
	end -- 1186
	if ignoreLetterbox == nil then -- 1188
		ignoreLetterbox = false -- 1188
	end -- 1188
	if not ignoreLetterbox and self.letterbox > 0.45 then -- 1190
		return -- 1191
	end -- 1191
	if p.craftBench.active or p.reloadOpen and p.room.key ~= "tutorial" then -- 1193
		return -- 1194
	end -- 1194
	local rawGuide = self:resolveGuideWithFlash(p, assistHintsEnabled, precomputedGuide) -- 1196
	local guide = p.room.key == "tower" and p.phase == "tower-desk" and self.towerDeskTalkFinished and __TS__ObjectAssign({}, rawGuide, {urgent = true}) or rawGuide -- 1197
	if guide.headline == "" then -- 1200
		return -- 1201
	end -- 1201
	local text = assistHintsEnabled and getActiveTarget():adaptHintSentence(guide.headline, inputMode, gamepadLayout) or guide.headline -- 1203
	local hasGateTopHud = p.room.key == "gate" and (p.phase == "gate-idle" or p.phase == "gate-hold" or p.phase == "gate-wait" or p.phase == "gate-hand") -- 1207
	local hasTalentTopHud = #p:getStoryTalentOffers() > 0 and not p.craftBench.active and not p.reloadOpen -- 1208
	if hasTalentTopHud and not guide.urgent then -- 1209
		return -- 1210
	end -- 1210
	local cx = w * 0.5 -- 1213
	local topOffset = hasGateTopHud and 114 or (hasRouteTrackTop and 74 or 46) -- 1214
	local alpha = self.bannerT > 1.8 and not guide.urgent and 0.58 or 0.96 -- 1215
	if not assistHintsEnabled then -- 1218
		local cy = h - topOffset - safe.top -- 1219
		local hasCue = guide.cue ~= "" -- 1220
		local textW = visualTextWidth(text, 15) -- 1221
		local contentW = textW + (hasCue and 36 or 0) -- 1222
		local stripW = math.min( -- 1223
			w - 360 - safe.left - safe.right, -- 1223
			math.max(240, contentW + 76) -- 1223
		) -- 1223
		drawSilkVeil( -- 1224
			uiDraw, -- 1224
			art, -- 1224
			"guide_top_veil", -- 1224
			cx, -- 1224
			cy, -- 1224
			stripW, -- 1224
			30, -- 1224
			guide.urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 1224
			0.68 * alpha, -- 1224
			-1 -- 1224
		) -- 1224
		drawHairline( -- 1225
			uiInkDraw, -- 1225
			art, -- 1225
			"guide_top_line", -- 1225
			cx, -- 1225
			cy + 13, -- 1225
			stripW * 0.56, -- 1225
			guide.urgent and PALETTE.rouge or PALETTE.silkDim, -- 1225
			(guide.urgent and 0.64 or 0.34) * alpha, -- 1225
			false, -- 1225
			2 -- 1225
		) -- 1225
		if hasCue then -- 1226
			local startX = cx - contentW * 0.5 -- 1227
			local cueCol = guide.urgent and PALETTE.rouge or (p.childMode and PALETTE.amber or PALETTE.cyan) -- 1228
			drawBlossomDot( -- 1229
				uiInkDraw, -- 1229
				art, -- 1229
				"guide_cue_dot", -- 1229
				startX + 4, -- 1229
				cy, -- 1229
				8, -- 1229
				cueCol, -- 1229
				0.88 * alpha, -- 1229
				4 -- 1229
			) -- 1229
			texts:put( -- 1230
				"xs", -- 1230
				guide.cue, -- 1230
				startX + 18, -- 1230
				cy, -- 1230
				toColor(guide.urgent and PALETTE.crimsonCore or cueCol), -- 1230
				0.5, -- 1230
				0.5, -- 1230
				"Center", -- 1230
				0, -- 1230
				0.94 * alpha, -- 1230
				0.08 -- 1230
			) -- 1230
			uiInkDraw:drawSegment( -- 1231
				Vec2(startX + 29, cy - 6), -- 1231
				Vec2(startX + 29, cy + 6), -- 1231
				0.65, -- 1231
				toColor(PALETTE.silkDim, 95 * alpha) -- 1231
			) -- 1231
			texts:put( -- 1232
				"xs", -- 1232
				text, -- 1232
				startX + 36, -- 1232
				cy, -- 1232
				toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1232
				0, -- 1232
				0.5, -- 1232
				"Left", -- 1232
				0.6, -- 1232
				0.94 * alpha, -- 1232
				0.08 -- 1232
			) -- 1232
		else -- 1232
			texts:put( -- 1234
				"xs", -- 1234
				text, -- 1234
				cx, -- 1234
				cy, -- 1234
				toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1234
				0.5, -- 1234
				0.5, -- 1234
				"Center", -- 1234
				0.6, -- 1234
				0.92 * alpha, -- 1234
				0.08 -- 1234
			) -- 1234
		end -- 1234
		return -- 1236
	end -- 1236
	if text ~= self.lastGuideText then -- 1240
		if self.lastGuideText ~= "" then -- 1241
			self.guideChangeT = 0.45 -- 1242
		end -- 1242
		self.lastGuideText = text -- 1244
	end -- 1244
	if self.lastActorRole ~= "" and self.lastActorRole ~= guide.actorRole then -- 1246
		self.roleSwitchT = 1.4 -- 1247
	end -- 1247
	self.lastActorRole = guide.actorRole -- 1249
	local changePop = self.guideChangeT > 0 and math.sin(self.guideChangeT / 0.45 * math.pi) or 0 -- 1251
	local cy = h - topOffset - safe.top - changePop * 3.5 -- 1252
	local isChild = guide.actorRole == "xiaoman" -- 1254
	local roleLabel = isChild and "满 · 小满" or "戍 · 周戍" -- 1255
	local roleAccent = isChild and PALETTE.amber or PALETTE.cyan -- 1256
	local cardAccent = guide.urgent and PALETTE.rouge or roleAccent -- 1257
	local roleW = 84 -- 1258
	local cueW = guide.cue ~= "" and 30 or 0 -- 1259
	local hasSteps = guide.stepProgress ~= nil and guide.stepProgress.total > 1 -- 1260
	local stepCount = hasSteps and math.min(6, guide.stepProgress.total) or 0 -- 1261
	local stepW = hasSteps and stepCount * 12 + 38 or 0 -- 1262
	local maxCardW = math.max(360, w - 410 - safe.left - safe.right) -- 1264
	local segs = self:splitInlineKeySegments(text) -- 1265
	local bucket = "sm" -- 1266
	local fontSize = 18 -- 1267
	local textW = self:measureInlineSegments(segs, fontSize) -- 1268
	local chromeW = 16 + roleW + 10 + cueW + (hasSteps and stepW + 14 or 0) + 18 -- 1269
	if chromeW + textW > maxCardW then -- 1270
		bucket = "xs" -- 1271
		fontSize = 15 -- 1272
		textW = self:measureInlineSegments(segs, fontSize) -- 1273
	end -- 1273
	local cardW = math.min( -- 1275
		maxCardW, -- 1275
		math.max(310, chromeW + textW) -- 1275
	) -- 1275
	local cardH = 40 -- 1276
	local leftX = cx - cardW * 0.5 -- 1277
	local botY = cy - cardH * 0.5 -- 1278
	local fillCol = guide.urgent and Color( -- 1281
		36, -- 1282
		16, -- 1282
		20, -- 1282
		math.floor(234 * alpha + 0.5) -- 1282
	) or Color( -- 1283
		12, -- 1283
		16, -- 1283
		24, -- 1283
		math.floor(226 * alpha + 0.5) -- 1283
	) -- 1283
	local borderCol = toColor(cardAccent, (guide.urgent and 215 or 155) * alpha) -- 1284
	uiDraw:drawRect( -- 1285
		Rect(leftX, botY, cardW, cardH), -- 1285
		fillCol, -- 1285
		1, -- 1285
		borderCol -- 1285
	) -- 1285
	uiInkDraw:drawSegment( -- 1286
		Vec2(leftX + 6, botY + cardH - 1), -- 1286
		Vec2(leftX + cardW - 6, botY + cardH - 1), -- 1286
		0.9, -- 1286
		toColor(PALETTE.moonPale, 70 * alpha) -- 1286
	) -- 1286
	uiDraw:drawRect( -- 1289
		Rect(leftX, botY, 3.5, cardH), -- 1289
		toColor(cardAccent, 242 * alpha) -- 1289
	) -- 1289
	if changePop > 0.02 then -- 1290
		fillRadialGlow( -- 1291
			uiGlow, -- 1291
			leftX + 24, -- 1291
			cy, -- 1291
			56, -- 1291
			24, -- 1291
			toColor(cardAccent, 115 * changePop * alpha), -- 1291
			Color(cardAccent.r, cardAccent.g, cardAccent.b, 0), -- 1291
			12 -- 1291
		) -- 1291
	end -- 1291
	local cursorX = leftX + 12 -- 1295
	local switchPulse = self.roleSwitchT > 0 and 0.5 + 0.5 * math.sin(self.time * 10.5) or 0 -- 1296
	local roleBoxH = 24 -- 1297
	local roleBoxY = cy - roleBoxH * 0.5 -- 1298
	local roleBg = self.roleSwitchT > 0 and toColor(roleAccent, (92 + 68 * switchPulse) * alpha) or Color( -- 1299
		20, -- 1301
		26, -- 1301
		36, -- 1301
		math.floor(218 * alpha + 0.5) -- 1301
	) -- 1301
	uiDraw:drawRect( -- 1302
		Rect(cursorX, roleBoxY, roleW, roleBoxH), -- 1302
		roleBg, -- 1302
		self.roleSwitchT > 0 and 1.5 or 0.9, -- 1302
		toColor(roleAccent, (self.roleSwitchT > 0 and 250 or 195) * alpha) -- 1302
	) -- 1302
	if self.roleSwitchT > 0 then -- 1303
		fillRadialGlow( -- 1304
			uiGlow, -- 1304
			cursorX + roleW * 0.5, -- 1304
			cy, -- 1304
			52, -- 1304
			22, -- 1304
			toColor(roleAccent, 95 * switchPulse * alpha), -- 1304
			Color(roleAccent.r, roleAccent.g, roleAccent.b, 0), -- 1304
			12 -- 1304
		) -- 1304
	end -- 1304
	texts:put( -- 1306
		"xs", -- 1306
		roleLabel, -- 1306
		cursorX + roleW * 0.5, -- 1306
		cy, -- 1306
		toColor(isChild and PALETTE.amberCore or PALETTE.cyanCore), -- 1306
		0.5, -- 1306
		0.5, -- 1306
		"Center", -- 1306
		0.6, -- 1306
		0.98 * alpha, -- 1306
		0.08 -- 1306
	) -- 1306
	cursorX = cursorX + (roleW + 10) -- 1307
	if guide.cue ~= "" then -- 1310
		drawDiamond( -- 1311
			uiInkDraw, -- 1311
			cursorX + 9, -- 1311
			cy, -- 1311
			9.5, -- 1311
			9.5, -- 1311
			Color( -- 1311
				16, -- 1311
				20, -- 1311
				30, -- 1311
				math.floor(215 * alpha + 0.5) -- 1311
			), -- 1311
			1, -- 1311
			toColor(cardAccent, 210 * alpha) -- 1311
		) -- 1311
		texts:put( -- 1312
			"xs", -- 1312
			guide.cue, -- 1312
			cursorX + 9, -- 1312
			cy, -- 1312
			toColor(guide.urgent and PALETTE.crimsonCore or cardAccent), -- 1312
			0.5, -- 1312
			0.5, -- 1312
			"Center", -- 1312
			0, -- 1312
			0.98 * alpha, -- 1312
			0.08 -- 1312
		) -- 1312
		cursorX = cursorX + cueW -- 1313
	end -- 1313
	local textCol = guide.urgent and PALETTE.crimsonCore or PALETTE.textBright -- 1317
	self:drawInlineSegments( -- 1318
		uiInkDraw, -- 1318
		texts, -- 1318
		segs, -- 1318
		cursorX, -- 1318
		cy, -- 1318
		bucket, -- 1318
		fontSize, -- 1318
		cardAccent, -- 1318
		textCol, -- 1318
		alpha, -- 1318
		guide.urgent -- 1318
	) -- 1318
	if hasSteps and guide.stepProgress ~= nil then -- 1321
		local sp = guide.stepProgress -- 1322
		local rightEnd = leftX + cardW - 12 -- 1323
		local stepStr = (tostring(sp.current) .. "/") .. tostring(sp.total) -- 1324
		texts:put( -- 1325
			"xs", -- 1325
			stepStr, -- 1325
			rightEnd, -- 1325
			cy, -- 1325
			toColor(cardAccent), -- 1325
			1, -- 1325
			0.5, -- 1325
			"Right", -- 1325
			0.4, -- 1325
			0.92 * alpha, -- 1325
			0.08 -- 1325
		) -- 1325
		local dotsRight = rightEnd - 28 -- 1326
		local k = 0 -- 1327
		do -- 1327
			k = 0 -- 1328
			while k < stepCount do -- 1328
				local dx = dotsRight - (stepCount - 1 - k) * 12 -- 1329
				local filled = k < sp.current -- 1330
				local current = k == sp.current - 1 -- 1331
				if filled then -- 1332
					drawDiamond( -- 1333
						uiInkDraw, -- 1333
						dx, -- 1333
						cy, -- 1333
						current and 4.2 or 3.4, -- 1333
						current and 4.2 or 3.4, -- 1333
						toColor(cardAccent, 240 * alpha) -- 1333
					) -- 1333
				else -- 1333
					drawDiamond( -- 1335
						uiInkDraw, -- 1335
						dx, -- 1335
						cy, -- 1335
						3.2, -- 1335
						3.2, -- 1335
						Color(0, 0, 0, 0), -- 1335
						0.9, -- 1335
						toColor(PALETTE.silkDim, 145 * alpha) -- 1335
					) -- 1335
				end -- 1335
				k = k + 1 -- 1328
			end -- 1328
		end -- 1328
	end -- 1328
end -- 1173
function NarrativeRenderer.prototype.resolveSpeakerAnchor(self, p, sp) -- 1342
	if sp == "zhoushu" then -- 1343
		if not p.childMode then -- 1344
			return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1345
		end -- 1345
		if p.partner.alive then -- 1347
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 24, depth = p.partner.depth} -- 1348
		end -- 1348
		return nil -- 1350
	end -- 1350
	if sp == "xiaoman" then -- 1352
		if p.childMode then -- 1353
			return {x = p.player.x, y = p.player.y + p.player.h + 22, depth = p.player.depth} -- 1354
		end -- 1354
		if p.carryOn then -- 1356
			return {x = p.player.x - p.player.facing * 10, y = p.player.y + p.player.h + 30, depth = p.player.depth} -- 1357
		end -- 1357
		if p.partner.alive then -- 1363
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 22, depth = p.partner.depth} -- 1364
		end -- 1364
		return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1366
	end -- 1366
	if sp == "raider" then -- 1368
		local best -- 1369
		local bestDist = 1000000000 -- 1370
		local i = 0 -- 1371
		do -- 1371
			i = 0 -- 1372
			while i < #p.enemies do -- 1372
				local e = p.enemies[i + 1] -- 1373
				if e.alive then -- 1374
					local d = math.abs(e.x - p.player.x) -- 1375
					if d < bestDist then -- 1376
						bestDist = d -- 1377
						best = {x = e.x, y = e.y + e.h + 22, depth = e.depth or 0} -- 1378
					end -- 1378
				end -- 1378
				i = i + 1 -- 1372
			end -- 1372
		end -- 1372
		return best -- 1382
	end -- 1382
	if sp == "scavenger" then -- 1384
		local sx = p.scavX > 0 and p.scavX or p.ox + 520 -- 1385
		return {x = sx, y = 84, depth = 0} -- 1386
	end -- 1386
	if sp == "guard" and p.room.key == "tower" then -- 1388
		local gx = p.phase == "tower-enter" and p.ox + 490 or p.ox + 605 -- 1389
		return {x = gx, y = 112, depth = 0} -- 1390
	end -- 1390
	return nil -- 1392
end -- 1342
function NarrativeRenderer.prototype.drawBarkBubble(self, uiDraw, uiInkDraw, uiGlow, art, texts, line, anchor, cam, uiScale, w, h, safe, worldPromptActive) -- 1400
	local sp = speakerIdOf(line) -- 1415
	local urgent = line.urgent == true -- 1416
	local accent = ____exports.speakerAccentOf(sp, urgent) -- 1417
	local enterK = math.max( -- 1418
		0, -- 1418
		math.min(1, self.activeLineElapsed / 0.14) -- 1418
	) -- 1418
	local ease = 1 - (1 - enterK) * (1 - enterK) -- 1419
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1420
	local alpha = (0.28 + 0.72 * ease) * fadeOut -- 1421
	local pt = cam:worldToScreen(anchor.x, anchor.y, anchor.depth) -- 1423
	local scale = math.max(0.25, uiScale) -- 1424
	local rawX = pt.x / scale -- 1425
	local rawY = pt.y / scale + (worldPromptActive and 42 or 0) + (1 - ease) * -6 -- 1426
	local nameLabel = line.who ~= "" and line.who or ____exports.speakerSealOf(sp) -- 1428
	local nameW = visualTextWidth(nameLabel, 15) -- 1429
	local maxBubW = math.min(w - 64 - safe.left - safe.right, 520) -- 1430
	local bodySmW = visualTextWidth(line.text, 18) -- 1431
	local useXs = nameW + bodySmW + 46 > maxBubW -- 1432
	local bodyW = useXs and visualTextWidth(line.text, 15) or bodySmW -- 1433
	local bubW = math.min( -- 1434
		maxBubW, -- 1434
		math.max(180, nameW + bodyW + 48) -- 1434
	) -- 1434
	local bubH = 42 -- 1435
	local minX = bubW * 0.5 + 22 + safe.left -- 1437
	local maxX = w - bubW * 0.5 - 22 - safe.right -- 1438
	local bx = math.max( -- 1439
		minX, -- 1439
		math.min(maxX, rawX) -- 1439
	) -- 1439
	local minY = 98 + safe.bottom -- 1440
	local maxY = h - 118 - safe.top -- 1441
	local by = math.max( -- 1442
		minY, -- 1442
		math.min(maxY, rawY + bubH * 0.5 + 12) -- 1442
	) -- 1442
	self.lastRenderMode = "bark" -- 1444
	self.lastBubbleX = bx -- 1445
	self.lastBubbleY = by -- 1446
	local leftX = bx - bubW * 0.5 -- 1448
	local botY = by - bubH * 0.5 -- 1449
	local topY = by + bubH * 0.5 -- 1450
	fillRadialGlow( -- 1453
		uiGlow, -- 1454
		bx, -- 1455
		by, -- 1456
		bubW * 0.52, -- 1457
		bubH * 0.95, -- 1458
		toColor( -- 1459
			accent, -- 1459
			math.floor(32 * alpha + 0.5) -- 1459
		), -- 1459
		toColor(accent, 0), -- 1460
		10 -- 1461
	) -- 1461
	uiDraw:drawRect( -- 1463
		Rect(leftX, botY, bubW, bubH), -- 1464
		Color( -- 1465
			10, -- 1465
			14, -- 1465
			22, -- 1465
			math.floor(234 * alpha + 0.5) -- 1465
		), -- 1465
		1.15, -- 1466
		toColor( -- 1467
			accent, -- 1467
			math.floor((urgent and 220 or 175) * alpha + 0.5) -- 1467
		) -- 1467
	) -- 1467
	drawHairline( -- 1469
		uiInkDraw, -- 1469
		art, -- 1469
		"bark_top_line", -- 1469
		bx, -- 1469
		topY, -- 1469
		bubW * 0.72, -- 1469
		accent, -- 1469
		0.72 * alpha, -- 1469
		false, -- 1469
		3 -- 1469
	) -- 1469
	local tipX = math.max( -- 1472
		leftX + 18, -- 1472
		math.min(leftX + bubW - 18, rawX) -- 1472
	) -- 1472
	uiDraw:drawPolygon( -- 1473
		{ -- 1474
			Vec2(tipX - 7, botY + 0.5), -- 1474
			Vec2(tipX + 7, botY + 0.5), -- 1474
			Vec2(tipX, botY - 8) -- 1474
		}, -- 1474
		Color( -- 1475
			10, -- 1475
			14, -- 1475
			22, -- 1475
			math.floor(234 * alpha + 0.5) -- 1475
		), -- 1475
		0.9, -- 1476
		toColor( -- 1477
			accent, -- 1477
			math.floor(175 * alpha + 0.5) -- 1477
		) -- 1477
	) -- 1477
	local padX = 14 -- 1481
	local nameX = leftX + padX -- 1482
	local divX = nameX + nameW + 9 -- 1483
	local textX = divX + 10 -- 1484
	texts:put( -- 1485
		"xs", -- 1485
		nameLabel, -- 1485
		nameX, -- 1485
		by, -- 1485
		toColor(urgent and PALETTE.crimsonCore or accent), -- 1485
		0, -- 1485
		0.5, -- 1485
		"Left", -- 1485
		0.8, -- 1485
		0.96 * alpha, -- 1485
		0.08 -- 1485
	) -- 1485
	uiInkDraw:drawSegment( -- 1486
		Vec2(divX, by - 9), -- 1486
		Vec2(divX, by + 9), -- 1486
		0.8, -- 1486
		toColor( -- 1486
			accent, -- 1486
			math.floor(115 * alpha + 0.5) -- 1486
		) -- 1486
	) -- 1486
	texts:put( -- 1487
		useXs and "xs" or "sm", -- 1488
		line.text, -- 1489
		textX, -- 1490
		by, -- 1491
		toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 1492
		0, -- 1493
		0.5, -- 1494
		"Left", -- 1495
		useXs and 0.5 or 0.7, -- 1496
		0.99 * alpha, -- 1497
		0.08 -- 1498
	) -- 1498
end -- 1400
function NarrativeRenderer.prototype.drawNeedleNotePeek(self, uiDraw, uiInkDraw, art, texts, w, h, safe) -- 1505
	local fadeIn = math.min(1, (2.8 - self.notePeekT) / 0.28) -- 1514
	local fadeOut = math.min(1, self.notePeekT / 0.55) -- 1515
	local alpha = math.max( -- 1516
		0, -- 1516
		math.min(1, fadeIn * fadeOut) -- 1516
	) -- 1516
	if alpha <= 0.02 then -- 1517
		return -- 1518
	end -- 1518
	local cardW = 276 -- 1520
	local cardH = 86 -- 1521
	local cx = w - cardW * 0.5 - 28 - safe.right -- 1522
	local cy = h - 134 - safe.top -- 1523
	local lx = cx - cardW * 0.5 -- 1524
	local by = cy - cardH * 0.5 -- 1525
	if not art:tryPlace( -- 1527
		"ink_song_paper", -- 1527
		"note_peek_paper", -- 1527
		cx, -- 1527
		cy, -- 1527
		cardW, -- 1527
		cardH, -- 1527
		{opacity = 0.94 * alpha, layer = 1} -- 1527
	) then -- 1527
		uiDraw:drawRect( -- 1528
			Rect(lx, by, cardW, cardH), -- 1528
			toColor( -- 1528
				PALETTE.xuanPaper, -- 1528
				math.floor(240 * alpha + 0.5) -- 1528
			), -- 1528
			1, -- 1528
			toColor( -- 1528
				PALETTE.rouge, -- 1528
				math.floor(145 * alpha + 0.5) -- 1528
			) -- 1528
		) -- 1528
	end -- 1528
	uiInkDraw:drawRect( -- 1530
		Rect(lx + 6, by + 6, cardW - 12, cardH - 12), -- 1530
		Color(0, 0, 0, 0), -- 1530
		0.8, -- 1530
		toColor( -- 1530
			PALETTE.rouge, -- 1530
			math.floor(118 * alpha + 0.5) -- 1530
		) -- 1530
	) -- 1530
	art:tryPlacePath( -- 1531
		"assets/art/sprites_fe.clip|tower_pouch_note", -- 1531
		"note_peek_pouch", -- 1531
		lx + 34, -- 1531
		cy, -- 1531
		42, -- 1531
		34, -- 1531
		{ -- 1531
			anchorX = 0.5, -- 1532
			anchorY = 0.5, -- 1532
			preserveAspect = true, -- 1532
			smooth = false, -- 1532
			opacity = 0.95 * alpha, -- 1532
			layer = 3 -- 1532
		} -- 1532
	) -- 1532
	local tx = lx + 64 -- 1534
	texts:put( -- 1535
		"xs", -- 1535
		"针套折纸手书", -- 1535
		tx, -- 1535
		cy + 22, -- 1535
		toColor(PALETTE.rouge), -- 1535
		0, -- 1535
		0.5, -- 1535
		"Left", -- 1535
		1.2, -- 1535
		0.9 * alpha, -- 1535
		0 -- 1535
	) -- 1535
	texts:put( -- 1536
		"sm", -- 1536
		NEEDLE_NOTE_LINES[1], -- 1536
		tx, -- 1536
		cy - 2, -- 1536
		toColor(PALETTE.xuanInk), -- 1536
		0, -- 1536
		0.5, -- 1536
		"Left", -- 1536
		0.6, -- 1536
		0.96 * alpha, -- 1536
		0 -- 1536
	) -- 1536
	texts:put( -- 1537
		"xs", -- 1537
		"—— " .. NEEDLE_NOTE_LINES[2], -- 1537
		lx + cardW - 16, -- 1537
		cy - 24, -- 1537
		toColor(PALETTE.xuanInkSub), -- 1537
		1, -- 1537
		0.5, -- 1537
		"Right", -- 1537
		1, -- 1537
		0.88 * alpha, -- 1537
		0 -- 1537
	) -- 1537
end -- 1505
function NarrativeRenderer.prototype.drawDiscoveryMarkers(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, cam, uiScale, assistHintsEnabled, inputMode, gamepadLayout, w, h, safe) -- 1543
	local key = p.room.key -- 1559
	local ox = p.ox -- 1560
	local px = p.player.x -- 1561
	local target -- 1562
	if key == "prologue" and p.phase == "prologue-follow" then -- 1564
		if not self.triggeredBeats.opt_pinwheel and math.abs(px - (ox + 125)) <= 165 then -- 1565
			target = {beat = "opt_pinwheel", wx = ox + 125, wy = 76, label = "纸风车"} -- 1566
		elseif not self.triggeredBeats.p3_well and math.abs(px - (ox + 485)) <= 150 then -- 1567
			target = {beat = "p3_well", wx = ox + 485, wy = 68, label = "红绳木桶"} -- 1568
		end -- 1568
	elseif key == "s2-drygoods" then -- 1570
		if self.lastS2BoardOpen and not self.triggeredBeats.opt_shadowdisc and math.abs(px - (ox + 555)) <= 155 then -- 1571
			target = {beat = "opt_shadowdisc", wx = ox + 555, wy = 74, label = "影戏盘"} -- 1572
		elseif not self.triggeredBeats.opt_needlebox and math.abs(px - (ox + 1360)) <= 165 then -- 1573
			target = {beat = "opt_needlebox", wx = ox + 1360, wy = 72, label = "旧针线匣"} -- 1574
		end -- 1574
	elseif key == "outside" and not self.triggeredBeats.opt_shell and math.abs(px - (ox + 890)) <= 160 then -- 1576
		target = {beat = "opt_shell", wx = ox + 890, wy = 78, label = "贝壳风铃"} -- 1577
	elseif key == "forest" and not self.triggeredBeats.opt_hollow and math.abs(px - (ox + 350)) <= 145 then -- 1578
		target = {beat = "opt_hollow", wx = ox + 350, wy = 56, label = "老松树洞"} -- 1579
	elseif key == "tower" and p.phase == "tower-wait" and not self.triggeredBeats.opt_lantern and math.abs(px - (ox + 345)) <= 135 then -- 1580
		target = {beat = "opt_lantern", wx = ox + 345, wy = 74, label = "晓风旧灯"} -- 1581
	end -- 1581
	if target == nil then -- 1584
		return -- 1585
	end -- 1585
	local scale = math.max(0.25, uiScale) -- 1587
	local pt = cam:worldToScreen(target.wx, target.wy, 0) -- 1588
	local sx = math.max( -- 1589
		72 + safe.left, -- 1589
		math.min(w - 72 - safe.right, pt.x / scale) -- 1589
	) -- 1589
	local sy = math.max( -- 1590
		96 + safe.bottom, -- 1590
		math.min( -- 1590
			h - 110 - safe.top, -- 1590
			pt.y / scale + math.sin(self.time * 3) * 3 -- 1590
		) -- 1590
	) -- 1590
	local pulse = 0.65 + 0.35 * math.sin(self.time * 4) -- 1591
	fillRadialGlow( -- 1593
		uiGlow, -- 1593
		sx, -- 1593
		sy, -- 1593
		26, -- 1593
		26, -- 1593
		Color( -- 1593
			246, -- 1593
			208, -- 1593
			134, -- 1593
			math.floor(74 * pulse + 0.5) -- 1593
		), -- 1593
		Color(246, 208, 134, 0), -- 1593
		10 -- 1593
	) -- 1593
	drawBlossomDot( -- 1594
		uiInkDraw, -- 1594
		art, -- 1594
		"disc_glint", -- 1594
		sx, -- 1594
		sy, -- 1594
		10, -- 1594
		PALETTE.amberCore, -- 1594
		0.92 * pulse, -- 1594
		4 -- 1594
	) -- 1594
	local nearEnough = math.abs(px - target.wx) <= 95 -- 1596
	if nearEnough then -- 1597
		local rawTag = assistHintsEnabled and (getActiveTarget():adaptWorldKeyTag("E", inputMode, gamepadLayout) .. " 细看 · ") .. target.label or "细看 · " .. target.label -- 1598
		local tw = visualTextWidth(rawTag, 15) + 28 -- 1601
		drawSilkVeil( -- 1602
			uiDraw, -- 1602
			art, -- 1602
			"disc_tag_veil", -- 1602
			sx, -- 1602
			sy + 24, -- 1602
			tw, -- 1602
			24, -- 1602
			PALETTE.inkWash, -- 1602
			0.78, -- 1602
			1 -- 1602
		) -- 1602
		texts:put( -- 1603
			"xs", -- 1603
			rawTag, -- 1603
			sx, -- 1603
			sy + 24, -- 1603
			toColor(PALETTE.amberCore), -- 1603
			0.5, -- 1603
			0.5, -- 1603
			"Center", -- 1603
			0.6, -- 1603
			0.94, -- 1603
			0.08 -- 1603
		) -- 1603
	end -- 1603
end -- 1543
function NarrativeRenderer.prototype.drawDialogueStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, safe, cam, uiScale, worldPromptActive) -- 1613
	if uiScale == nil then -- 1625
		uiScale = 1 -- 1625
	end -- 1625
	if worldPromptActive == nil then -- 1626
		worldPromptActive = false -- 1626
	end -- 1626
	self.lastRenderMode = "none" -- 1628
	local cx = w * 0.5 -- 1629
	local touchLift = inputMode == "touch" and self.letterbox <= 0.4 and 22 or 0 -- 1630
	local cy = (self.letterbox > 0.4 and 46 or 54) + touchLift + safe.bottom * 0.5 -- 1631
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 1634
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 1635
		local capY = cy + 52 -- 1636
		drawSilkVeil( -- 1637
			uiDraw, -- 1637
			art, -- 1637
			"mute_sfx_veil", -- 1637
			cx, -- 1637
			capY, -- 1637
			172, -- 1637
			26, -- 1637
			PALETTE.inkWarm, -- 1637
			0.76 * capAlpha, -- 1637
			0 -- 1637
		) -- 1637
		texts:put( -- 1638
			"xs", -- 1638
			self.muteCaption, -- 1638
			cx, -- 1638
			capY, -- 1638
			toColor(PALETTE.amberCore), -- 1638
			0.5, -- 1638
			0.5, -- 1638
			"Center", -- 1638
			1.4, -- 1638
			0.94 * capAlpha, -- 1638
			0.08 -- 1638
		) -- 1638
	end -- 1638
	if p.room.key == "gate" and p.phase == "gate-count" then -- 1641
		local done = p.countTick >= GATE_COUNT_END -- 1642
		self.lastRenderMode = "cinematic" -- 1643
		____exports.drawCinematicDialoguePanel( -- 1644
			uiDraw, -- 1644
			uiInkDraw, -- 1644
			uiGlow, -- 1644
			art, -- 1644
			texts, -- 1644
			{ -- 1644
				speaker = done and "xiaoman" or "narrator", -- 1645
				who = done and "小满" or "", -- 1646
				text = done and "……二十了。我往北去了。" or "铁门合拢了。她在门外安静地数着数，等里面的人出来……", -- 1647
				alpha = 0.98, -- 1648
				elapsed = 0.5, -- 1649
				cx = cx, -- 1650
				cy = cy, -- 1651
				maxW = w - 56 - safe.left - safe.right, -- 1652
				slotPrefix = "gate_cnt_dlg", -- 1653
				pulsePhase = self.time -- 1654
			} -- 1654
		) -- 1654
		return -- 1656
	end -- 1656
	if self.activeLine == nil then -- 1659
		return -- 1660
	end -- 1660
	local sp = speakerIdOf(self.activeLine) -- 1663
	local tier = dialogueTierOf(self.activeLine) -- 1664
	if tier == "bark" and cam ~= nil then -- 1667
		local anchor = self:resolveSpeakerAnchor(p, sp) -- 1668
		if anchor ~= nil then -- 1669
			self:drawBarkBubble( -- 1670
				uiDraw, -- 1671
				uiInkDraw, -- 1672
				uiGlow, -- 1673
				art, -- 1674
				texts, -- 1675
				self.activeLine, -- 1676
				anchor, -- 1677
				cam, -- 1678
				uiScale, -- 1679
				w, -- 1680
				h, -- 1681
				safe, -- 1682
				worldPromptActive -- 1683
			) -- 1683
			return -- 1685
		end -- 1685
	end -- 1685
	self.lastRenderMode = "cinematic" -- 1690
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1691
	____exports.drawCinematicDialoguePanel( -- 1692
		uiDraw, -- 1692
		uiInkDraw, -- 1692
		uiGlow, -- 1692
		art, -- 1692
		texts, -- 1692
		{ -- 1692
			speaker = sp, -- 1693
			who = self.activeLine.who, -- 1694
			text = self.activeLine.text, -- 1695
			urgent = self.activeLine.urgent == true, -- 1696
			alpha = fadeOut, -- 1697
			elapsed = self.activeLineElapsed, -- 1698
			cx = cx, -- 1699
			cy = cy, -- 1700
			maxW = w - 56 - safe.left - safe.right, -- 1701
			slotPrefix = "main_dlg", -- 1702
			pulsePhase = self.time -- 1703
		} -- 1703
	) -- 1703
end -- 1613
function NarrativeRenderer.prototype.resolveGuideWithFlash(self, p, assistHintsEnabled, precomputed) -- 1708
	local base = precomputed or resolveObjectiveGuide(p, assistHintsEnabled) -- 1713
	if p.room.key == "tutorial" then -- 1714
		return base -- 1715
	end -- 1715
	if p.flash ~= "" and p.flashT > 0 and not self:isCombatNoiseFlash(p.flash) then -- 1717
		if not assistHintsEnabled then -- 1718
			local cleanFlash = self:stripKeyHintClause(p.flash) -- 1719
			if cleanFlash ~= "" then -- 1720
				local isDanger = (string.find(cleanFlash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "追", nil, true) or 0) - 1 >= 0 -- 1721
				local cue = isDanger and "危" or ((p.room.key == "tower" or p.room.key == "prologue") and "" or (p.childMode and "潜" or "")) -- 1722
				return __TS__ObjectAssign({}, base, {cue = cue, headline = cleanFlash, urgent = isDanger}) -- 1723
			end -- 1723
		elseif not base.urgent then -- 1725
			local isDanger = (string.find(p.flash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "追", nil, true) or 0) - 1 >= 0 -- 1726
			if isDanger or (string.find(p.flash, "受惊", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "缺料", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "改制", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "退回", nil, true) or 0) - 1 >= 0 then -- 1727
				return __TS__ObjectAssign({}, base, {cue = isDanger and "危" or base.cue, headline = p.flash, urgent = isDanger}) -- 1728
			end -- 1728
		end -- 1728
	end -- 1728
	return base -- 1732
end -- 1708
function NarrativeRenderer.prototype.composeGuidanceLine(self, p, assistHintsEnabled) -- 1736
	local g = self:resolveGuideWithFlash(p, assistHintsEnabled) -- 1737
	return {cue = g.cue, text = g.headline, urgent = g.urgent} -- 1738
end -- 1736
function NarrativeRenderer.prototype.composeNarrativeLine(self, p, assistHintsEnabled) -- 1742
	if self.activeLine ~= nil then -- 1743
		local spoken = self.activeLine.who ~= "" and ((self.activeLine.who .. "：「") .. self.activeLine.text) .. "」" or self.activeLine.text -- 1744
		local cue = self.activeLine.who == "周戍" and "兄" or (self.activeLine.who == "小满" and "妹" or "") -- 1747
		return {cue = cue, text = spoken, urgent = self.activeLine.urgent == true} -- 1749
	end -- 1749
	return self:composeGuidanceLine(p, assistHintsEnabled) -- 1751
end -- 1742
function NarrativeRenderer.prototype.drawGateCountOverlay(self, uiDraw, uiInkDraw, art, texts, p, w, h) -- 1754
	local frac = math.min(1, p.countTick / GATE_COUNT_END) -- 1763
	local countNum = gateCountAtTick(p.countTick) -- 1764
	uiDraw:drawRect( -- 1765
		Rect(0, 0, w, h), -- 1765
		Color( -- 1765
			7, -- 1765
			9, -- 1765
			15, -- 1765
			math.floor(78 + frac * 116 + 0.5) -- 1765
		) -- 1765
	) -- 1765
	local cy = h * 0.56 -- 1767
	art:tryPlace( -- 1768
		"ink_petal_mist", -- 1768
		"gate_count_mist", -- 1768
		w * 0.5, -- 1768
		cy, -- 1768
		290, -- 1768
		220, -- 1768
		{ -- 1768
			color = toColor(PALETTE.inkMist), -- 1769
			opacity = 0.34 + frac * 0.2, -- 1769
			layer = 0 -- 1769
		} -- 1769
	) -- 1769
	drawMistCurve( -- 1771
		art, -- 1771
		"gate_count_wisp", -- 1771
		w * 0.5, -- 1771
		cy - 8, -- 1771
		420, -- 1771
		76, -- 1771
		PALETTE.jadeMist, -- 1771
		0.22, -- 1771
		0 -- 1771
	) -- 1771
	local numZh = toChineseUpper(countNum) -- 1773
	texts:put( -- 1774
		"title", -- 1774
		numZh, -- 1774
		w * 0.5, -- 1774
		cy + 8, -- 1774
		toColor(PALETTE.textBright), -- 1774
		0.5, -- 1774
		0.5, -- 1774
		"Center", -- 1774
		12, -- 1774
		0.42 + frac * 0.56, -- 1774
		0.1 -- 1774
	) -- 1774
	drawHairline( -- 1775
		uiInkDraw, -- 1775
		art, -- 1775
		"gate_count_div", -- 1775
		w * 0.5, -- 1775
		cy - 34, -- 1775
		240, -- 1775
		PALETTE.silkDim, -- 1775
		0.62, -- 1775
		true, -- 1775
		2 -- 1775
	) -- 1775
	texts:put( -- 1776
		"sm", -- 1776
		"城外静候 · 默数至二十", -- 1776
		w * 0.5, -- 1776
		cy - 58, -- 1776
		toColor(PALETTE.textMid), -- 1776
		0.5, -- 1776
		0.5, -- 1776
		"Center", -- 1776
		3.4, -- 1776
		0.84, -- 1776
		0.08 -- 1776
	) -- 1776
end -- 1754
function NarrativeRenderer.prototype.drawTowerRegistryCard(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout) -- 1786
	local cardW = 588 -- 1799
	local cardH = 382 -- 1800
	local cx = (w - cardW) * 0.5 -- 1801
	local cy = (h - cardH) * 0.5 + 10 -- 1802
	local midX = w * 0.5 -- 1803
	local midY = cy + cardH * 0.5 -- 1804
	uiDraw:drawRect( -- 1807
		Rect(0, 0, w, h), -- 1807
		Color(7, 9, 15, 174) -- 1807
	) -- 1807
	art:tryPlace( -- 1808
		"ink_frame_mask", -- 1808
		"reg_shadow", -- 1808
		midX, -- 1808
		midY - 6, -- 1808
		cardW + 58, -- 1808
		cardH + 50, -- 1808
		{ -- 1808
			color = toColor(PALETTE.voidDark), -- 1809
			opacity = 0.82, -- 1809
			layer = -1 -- 1809
		} -- 1809
	) -- 1809
	if not art:tryPlace( -- 1813
		"ink_song_paper", -- 1813
		"registry_song_paper", -- 1813
		midX, -- 1813
		midY, -- 1813
		cardW, -- 1813
		cardH, -- 1813
		{opacity = 0.98, layer = 1} -- 1813
	) then -- 1813
		uiDraw:drawRect( -- 1814
			Rect(cx, cy, cardW, cardH), -- 1814
			toColor(PALETTE.xuanPaper, 246), -- 1814
			1, -- 1814
			toColor(PALETTE.silkDim, 180) -- 1814
		) -- 1814
	end -- 1814
	fillRadialGlow( -- 1816
		uiGlow, -- 1816
		midX, -- 1816
		midY + 46, -- 1816
		240, -- 1816
		130, -- 1816
		Color(235, 224, 202, 14), -- 1816
		Color(235, 224, 202, 0), -- 1816
		14 -- 1816
	) -- 1816
	local padX = 46 -- 1819
	local padY = 36 -- 1820
	local inX = cx + padX -- 1821
	local inY = cy + padY -- 1822
	local inW = cardW - padX * 2 -- 1823
	local inH = cardH - padY * 2 -- 1824
	local redSilk = toColor(PALETTE.rouge, 118) -- 1825
	local redSilkFaint = toColor(PALETTE.rouge, 64) -- 1826
	uiInkDraw:drawRect( -- 1828
		Rect(inX, inY, inW, inH), -- 1828
		Color(0, 0, 0, 0), -- 1828
		0.9, -- 1828
		redSilk -- 1828
	) -- 1828
	uiInkDraw:drawRect( -- 1829
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 1829
		Color(0, 0, 0, 0), -- 1829
		0.55, -- 1829
		redSilkFaint -- 1829
	) -- 1829
	local headY = inY + inH - 28 -- 1832
	texts:put( -- 1833
		"md", -- 1833
		"北塔入塔登记簿 · 末页", -- 1833
		inX + 20, -- 1833
		headY, -- 1833
		toColor(PALETTE.xuanInk), -- 1833
		0, -- 1833
		0.5, -- 1833
		"Left", -- 1833
		2.4, -- 1833
		0.94, -- 1833
		0 -- 1833
	) -- 1833
	texts:put( -- 1834
		"xs", -- 1834
		"守望行记", -- 1834
		inX + inW - 20, -- 1834
		headY, -- 1834
		toColor(PALETTE.xuanInkSub), -- 1834
		1, -- 1834
		0.5, -- 1834
		"Right", -- 1834
		2, -- 1834
		0.78, -- 1834
		0 -- 1834
	) -- 1834
	uiInkDraw:drawSegment( -- 1835
		Vec2(inX + 14, headY - 22), -- 1835
		Vec2(inX + inW - 14, headY - 22), -- 1835
		0.85, -- 1835
		redSilk -- 1835
	) -- 1835
	local reunion = #p.endingLines >= 2 and p.endingLines[2] ~= "" or p.storyRoute == "soldier" -- 1838
	local row1Y = headY - 56 -- 1839
	texts:put( -- 1840
		"sm", -- 1840
		"肆拾壹   小满 · 持黄铜指南针与纸条 · 已入塔", -- 1840
		inX + 20, -- 1840
		row1Y, -- 1840
		toColor(PALETTE.xuanInk), -- 1840
		0, -- 1840
		0.5, -- 1840
		"Left", -- 1840
		0.8, -- 1840
		0.94, -- 1840
		0 -- 1840
	) -- 1840
	texts:put( -- 1841
		"xs", -- 1842
		reunion and "附注：兄妹并肩抵塔；怀铜针、手书一纸。" or (("附注：" .. NEEDLE_NOTE_LINES[1]) .. " —— ") .. NEEDLE_NOTE_LINES[2], -- 1843
		inX + 20, -- 1844
		row1Y - 28, -- 1845
		toColor(PALETTE.xuanInkSub), -- 1846
		0, -- 1847
		0.5, -- 1848
		"Left", -- 1849
		0.6, -- 1850
		0.88, -- 1851
		0 -- 1852
	) -- 1852
	uiInkDraw:drawSegment( -- 1854
		Vec2(inX + 16, row1Y - 48), -- 1854
		Vec2(inX + inW - 16, row1Y - 48), -- 1854
		0.65, -- 1854
		redSilkFaint -- 1854
	) -- 1854
	local blankY = row1Y - 80 -- 1857
	local pulse = 0.66 + 0.34 * math.sin(self.time * 2.2) -- 1858
	if reunion then -- 1859
		texts:put( -- 1860
			"sm", -- 1860
			"肆拾贰   周戍 · 兄妹同行 · 已入塔", -- 1860
			inX + 20, -- 1860
			blankY, -- 1860
			toColor(PALETTE.xuanInk), -- 1860
			0, -- 1860
			0.5, -- 1860
			"Left", -- 1860
			0.8, -- 1860
			0.94, -- 1860
			0 -- 1860
		) -- 1860
		texts:put( -- 1861
			"xs", -- 1861
			"附注：门内断后脱身，同抵北塔值夜室。", -- 1861
			inX + 20, -- 1861
			blankY - 26, -- 1861
			toColor(PALETTE.xuanInkSub), -- 1861
			0, -- 1861
			0.5, -- 1861
			"Left", -- 1861
			0.6, -- 1861
			0.86, -- 1861
			0 -- 1861
		) -- 1861
	else -- 1861
		texts:put( -- 1863
			"sm", -- 1863
			"肆拾贰", -- 1863
			inX + 20, -- 1863
			blankY, -- 1863
			toColor(PALETTE.rouge), -- 1863
			0, -- 1863
			0.5, -- 1863
			"Left", -- 1863
			1, -- 1863
			0.92, -- 1863
			0 -- 1863
		) -- 1863
		uiInkDraw:drawSegment( -- 1864
			Vec2(inX + 94, blankY - 7), -- 1864
			Vec2(inX + inW - 116, blankY - 7), -- 1864
			0.95, -- 1864
			toColor(PALETTE.xuanInkSub, 155 * pulse) -- 1864
		) -- 1864
		texts:put( -- 1865
			"xs", -- 1865
			"（空行留待）", -- 1865
			inX + inW - 104, -- 1865
			blankY, -- 1865
			toColor(PALETTE.xuanInkSub), -- 1865
			0, -- 1865
			0.5, -- 1865
			"Left", -- 1865
			1, -- 1865
			0.82 * pulse, -- 1865
			0 -- 1865
		) -- 1865
	end -- 1865
	if p.phase == "tower-end" then -- 1869
		local signY = inY + 46 -- 1870
		texts:put( -- 1871
			"banner", -- 1871
			"向西守望", -- 1871
			midX - 18, -- 1871
			signY, -- 1871
			toColor(PALETTE.xuanInk), -- 1871
			0.5, -- 1871
			0.5, -- 1871
			"Center", -- 1871
			6.5, -- 1871
			0.92, -- 1871
			0 -- 1871
		) -- 1871
		drawLoneSeal( -- 1872
			uiInkDraw, -- 1872
			art, -- 1872
			texts, -- 1872
			"reg_lone_seal", -- 1872
			midX + 86, -- 1872
			signY, -- 1872
			22, -- 1872
			42, -- 1872
			"守", -- 1872
			"望", -- 1872
			PALETTE.sealRed, -- 1872
			PALETTE.sealText, -- 1872
			0.92, -- 1872
			4 -- 1872
		) -- 1872
		drawSilkVeil( -- 1874
			uiDraw, -- 1874
			art, -- 1874
			"reg_hint_veil", -- 1874
			midX, -- 1874
			cy - 28, -- 1874
			390, -- 1874
			32, -- 1874
			PALETTE.inkWash, -- 1874
			0.72, -- 1874
			0 -- 1874
		) -- 1874
		local rawEndHint = assistHintsEnabled and (inputMode == "kbm" and "按 E / 左键继续     ·     Esc 暂歇" or "按 E 再次启程     ·     Esc 暂歇") or "Esc 暂歇" -- 1875
		local endHint = getActiveTarget():adaptHintSentence(rawEndHint, inputMode, gamepadLayout) -- 1878
		texts:put( -- 1879
			"xs", -- 1879
			endHint, -- 1879
			midX, -- 1879
			cy - 28, -- 1879
			toColor(PALETTE.textMid), -- 1879
			0.5, -- 1879
			0.5, -- 1879
			"Center", -- 1879
			1.6, -- 1879
			0.92, -- 1879
			0.08 -- 1879
		) -- 1879
	end -- 1879
end -- 1786
function NarrativeRenderer.prototype.drawAreaBanner(self, uiDraw, uiInkDraw, art, texts, roomKey, w, h) -- 1883
	local theme = themeOf(roomKey) -- 1892
	local t = self.bannerT / self.bannerMax -- 1893
	local alpha = 1 -- 1894
	if t > 0.82 then -- 1895
		alpha = (1 - t) / 0.18 -- 1896
	elseif t < 0.28 then -- 1897
		alpha = t / 0.28 -- 1898
	end -- 1898
	local cx = w * 0.5 -- 1900
	local cy = h * 0.77 -- 1901
	local spread = math.min(1, alpha * 1.15) -- 1902
	drawSilkVeil( -- 1905
		uiDraw, -- 1905
		art, -- 1905
		"banner_veil", -- 1905
		cx, -- 1905
		cy - 2, -- 1905
		480 * spread + 100, -- 1905
		92, -- 1905
		PALETTE.inkWash, -- 1905
		0.76 * alpha, -- 1905
		-1 -- 1905
	) -- 1905
	drawMistCurve( -- 1906
		art, -- 1906
		"banner_mist", -- 1906
		cx, -- 1906
		cy + 4, -- 1906
		460 * spread, -- 1906
		72, -- 1906
		theme.accent, -- 1906
		0.28 * alpha, -- 1906
		0 -- 1906
	) -- 1906
	drawHairline( -- 1907
		uiInkDraw, -- 1907
		art, -- 1907
		"banner_line", -- 1907
		cx, -- 1907
		cy - 16, -- 1907
		320 * spread, -- 1907
		PALETTE.silkLine, -- 1907
		0.64 * alpha, -- 1907
		false, -- 1907
		2 -- 1907
	) -- 1907
	local sep = " · " -- 1910
	local idx = (string.find(theme.titleZh, sep, nil, true) or 0) - 1 -- 1911
	local dotCol = roomKey == "gate" and PALETTE.rouge or PALETTE.silkLine -- 1912
	if theme.backdropKey ~= nil then -- 1913
		texts:put( -- 1914
			"lg", -- 1914
			theme.titleZh, -- 1914
			cx, -- 1914
			cy + 14, -- 1914
			toColor(PALETTE.textBright), -- 1914
			0.5, -- 1915
			0.5, -- 1915
			"Center", -- 1915
			1, -- 1915
			alpha, -- 1915
			0.1 -- 1915
		) -- 1915
	elseif idx > 0 then -- 1916
		local leftPart = __TS__StringSlice(theme.titleZh, 0, idx) -- 1917
		local rightPart = __TS__StringSlice(theme.titleZh, idx + #sep) -- 1918
		local lw = visualTextWidth(leftPart, 42) -- 1919
		local rw = visualTextWidth(rightPart, 42) -- 1920
		local dotGap = 28 -- 1921
		local totalW = lw + rw + dotGap -- 1922
		local leftEdge = cx - totalW * 0.5 -- 1923
		local dotX = leftEdge + lw + dotGap * 0.5 -- 1924
		texts:put( -- 1926
			"banner", -- 1926
			leftPart, -- 1926
			leftEdge, -- 1926
			cy + 14, -- 1926
			toColor(PALETTE.textBright), -- 1926
			0, -- 1926
			0.5, -- 1926
			"Left", -- 1926
			2, -- 1926
			alpha, -- 1926
			0.1 -- 1926
		) -- 1926
		drawBlossomDot( -- 1927
			uiInkDraw, -- 1927
			art, -- 1927
			"banner_mid_dot", -- 1927
			dotX, -- 1927
			cy + 12, -- 1927
			11, -- 1927
			dotCol, -- 1927
			0.92 * alpha, -- 1927
			4 -- 1927
		) -- 1927
		texts:put( -- 1928
			"banner", -- 1928
			rightPart, -- 1928
			dotX + dotGap * 0.5, -- 1928
			cy + 14, -- 1928
			toColor(PALETTE.textBright), -- 1928
			0, -- 1928
			0.5, -- 1928
			"Left", -- 1928
			2, -- 1928
			alpha, -- 1928
			0.1 -- 1928
		) -- 1928
	else -- 1928
		texts:put( -- 1930
			"banner", -- 1930
			theme.titleZh, -- 1930
			cx, -- 1930
			cy + 14, -- 1930
			toColor(PALETTE.textBright), -- 1930
			0.5, -- 1930
			0.5, -- 1930
			"Center", -- 1930
			3, -- 1930
			alpha, -- 1930
			0.1 -- 1930
		) -- 1930
	end -- 1930
	texts:put( -- 1932
		"xs", -- 1932
		(theme.actCode .. "  ·  ") .. theme.volumeTagZh, -- 1932
		cx, -- 1932
		cy - 34, -- 1932
		toColor(PALETTE.textMid), -- 1932
		0.5, -- 1932
		0.5, -- 1932
		"Center", -- 1932
		2.2, -- 1932
		0.82 * alpha, -- 1932
		0.08 -- 1932
	) -- 1932
end -- 1883
return ____exports -- 1883
