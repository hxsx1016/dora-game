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
end -- 293
function NarrativeRenderer.prototype.onEnterRoom(self, roomKey, preserveCarryOver) -- 337
	if preserveCarryOver == nil then -- 337
		preserveCarryOver = false -- 337
	end -- 337
	local canCarry = preserveCarryOver and self.activeLine ~= nil and self.activeLine.id ~= "D23" and self.activeLineT > 0.25 and self.activeLineElapsed > 0.12 and roomKey ~= "gate" and roomKey ~= "tower" and roomKey ~= "museum" and roomKey ~= "prologue" -- 338
	self.lastRoomKey = roomKey -- 347
	self.bannerT = self.bannerMax -- 348
	self.wipeT = 1 -- 349
	if canCarry and self.activeLine ~= nil then -- 350
		self.activeLineT = math.min(self.activeLineT, 2.2) -- 351
		self.isCarryOverLine = true -- 352
	else -- 352
		self.activeLine = nil -- 354
		self.activeLineT = 0 -- 355
		self.activeLineElapsed = 0 -- 356
		self.isCarryOverLine = false -- 357
	end -- 357
	self.queuedLines = {} -- 359
	self.triggeredBeats = {} -- 360
	self.lastS2BoardOpen = false -- 361
	self.lastC1LatchRaised = false -- 362
	self.lastCartDocked = false -- 363
	self.lastEscortCalming = false -- 364
	self.lastFlashSeen = "" -- 365
	self.gateHoldCleared = false -- 366
	self.lastGatepathCarry = false -- 367
	self.lastProloguePhase = "" -- 368
	self.notePeekT = 0 -- 369
	self.lastRenderMode = "none" -- 370
	self.muteCaption = "" -- 371
	self.muteCaptionT = 0 -- 372
	self.lastGuideText = "" -- 373
	self.guideChangeT = 0 -- 374
	self.lastActorRole = "" -- 375
	self.roleSwitchT = 0 -- 376
end -- 337
function NarrativeRenderer.prototype.setActiveLine(self, line) -- 379
	self.activeLine = line -- 380
	self.activeLineT = line ~= nil and line.duration or 0 -- 381
	self.activeLineElapsed = 0 -- 382
	self.isCarryOverLine = false -- 383
	if line ~= nil then -- 384
		self.activeLineSeq = self.activeLineSeq + 1 -- 385
	end -- 385
end -- 379
function NarrativeRenderer.prototype.getActiveDialogue(self) -- 390
	return { -- 391
		id = self.activeLine ~= nil and self.activeLine.id or "", -- 392
		who = self.activeLine ~= nil and self.activeLine.who or "", -- 393
		text = self.activeLine ~= nil and self.activeLine.text or "", -- 394
		muteCaption = self.muteCaptionT > 0 and self.muteCaption or "", -- 395
		tier = self.activeLine ~= nil and dialogueTierOf(self.activeLine) or "", -- 396
		speaker = self.activeLine ~= nil and speakerIdOf(self.activeLine) or "" -- 397
	} -- 397
end -- 390
function NarrativeRenderer.prototype.getPresentationDebug(self) -- 402
	return { -- 403
		renderMode = self.lastRenderMode, -- 404
		bubbleX = self.lastBubbleX, -- 405
		bubbleY = self.lastBubbleY, -- 406
		notePeekT = self.notePeekT, -- 407
		isCarryOver = self.isCarryOverLine -- 408
	} -- 408
end -- 402
function NarrativeRenderer.prototype.triggerOnce(self, beatKey, lineIds, replaceCurrent) -- 412
	if replaceCurrent == nil then -- 412
		replaceCurrent = false -- 412
	end -- 412
	if self.triggeredBeats[beatKey] then -- 413
		return -- 414
	end -- 414
	self.triggeredBeats[beatKey] = true -- 416
	if replaceCurrent or self.isCarryOverLine then -- 417
		self:setActiveLine(nil) -- 418
		self.queuedLines = {} -- 419
	end -- 419
	local i = 0 -- 421
	do -- 421
		i = 0 -- 422
		while i < #lineIds do -- 422
			local d = dialogueById(lineIds[i + 1]) -- 423
			if d ~= nil then -- 424
				if self.activeLine == nil then -- 425
					self:setActiveLine(d) -- 426
				else -- 426
					local ____self_queuedLines_0 = self.queuedLines -- 428
					____self_queuedLines_0[#____self_queuedLines_0 + 1] = d -- 428
				end -- 428
			end -- 428
			i = i + 1 -- 422
		end -- 422
	end -- 422
end -- 412
function NarrativeRenderer.prototype.showMuteCaption(self, key, duration) -- 434
	if duration == nil then -- 434
		duration = 1.9 -- 434
	end -- 434
	local txt = MUTE_SFX_CAPTIONS[key] -- 435
	if txt ~= nil and txt ~= "" then -- 436
		self.muteCaption = txt -- 437
		self.muteCaptionT = duration -- 438
	end -- 438
end -- 434
function NarrativeRenderer.prototype.stepScriptedBeats(self, p, events, interactPressed) -- 442
	if interactPressed == nil then -- 442
		interactPressed = false -- 442
	end -- 442
	local key = p.room.key -- 443
	local ox = p.ox -- 444
	local px = p.player.x -- 445
	if events ~= nil then -- 448
		if events.knockPulse then -- 449
			self:showMuteCaption("knockTwo", 1.8) -- 450
		end -- 450
		if events.cartJustDocked then -- 452
			self:showMuteCaption("cartDock", 2) -- 453
		end -- 453
		if events.bottleLanded then -- 455
			local isBasin = (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 -- 456
			self:showMuteCaption(isBasin and "basinRing" or "brickClink", 2) -- 457
		end -- 457
		local ei = 0 -- 459
		do -- 459
			ei = 0 -- 460
			while ei < #events.rawEvents do -- 460
				local ev = events.rawEvents[ei + 1] -- 461
				if ev.name == "storyBeat" and ev.data.beat == "tower_door" then -- 462
					self:showMuteCaption("knockReply", 2) -- 463
				end -- 463
				ei = ei + 1 -- 460
			end -- 460
		end -- 460
	end -- 460
	if p.flash ~= "" and p.flash ~= self.lastFlashSeen then -- 467
		self.lastFlashSeen = p.flash -- 468
		if (string.find(p.flash, "枯枝", nil, true) or 0) - 1 >= 0 then -- 469
			self:showMuteCaption("twigSnap", 1.8) -- 470
		elseif (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 then -- 471
			self:showMuteCaption("basinRing", 1.8) -- 472
		elseif (string.find(p.flash, "砖", nil, true) or 0) - 1 >= 0 and key == "village" then -- 473
			self:showMuteCaption("brickClink", 1.8) -- 474
		end -- 474
	end -- 474
	local calmingNow = p.escort.state == "calming" -- 479
	if calmingNow and not self.lastEscortCalming then -- 480
		self:showMuteCaption("knockTwo", 2) -- 481
		self.triggeredBeats.calming_d04 = false -- 482
		self:triggerOnce("calming_d04", {"D04"}, true) -- 483
	end -- 483
	self.lastEscortCalming = calmingNow -- 485
	if key == "prologue" then -- 488
		if p.phase == "prologue-wake" then -- 489
			if p.introTick < 120 then -- 490
				self:triggerOnce("p0_wake_father", {"D30"}, true) -- 491
			else -- 491
				self:triggerOnce("p0_wake_mother", {"D31"}, true) -- 493
			end -- 493
		elseif p.phase == "prologue-shadow" then -- 495
			if p.introTick < 90 then -- 496
				self:triggerOnce("p0_shadow_call", {"D32"}, true) -- 497
			else -- 497
				self:triggerOnce("p0_shadow_raider", {"D33"}, true) -- 499
			end -- 499
		elseif p.phase == "prologue-escape" then -- 501
			self:triggerOnce("p0_shadow_raider", {"D33"}) -- 502
			self:triggerOnce("p0_escape_cry", {"D34"}) -- 503
		elseif p.phase == "prologue-hide" then -- 504
			self.queuedLines = {} -- 506
			if self.activeLine ~= nil and self.activeLine.id ~= "D34" then -- 507
				self:setActiveLine(nil) -- 508
			elseif self.activeLine ~= nil and self.activeLineT > 0.65 then -- 509
				self.activeLineT = 0.65 -- 510
			end -- 510
		elseif p.phase == "prologue-wait" then -- 512
			self:triggerOnce("p1_call", {"D35", "D36"}, true) -- 513
		elseif p.phase == "prologue-give" then -- 514
			self:triggerOnce("p2_give", {"D01", "D02", "D03"}, true) -- 516
		elseif p.phase == "prologue-follow" then -- 517
			if interactPressed and px >= ox + 420 and px <= ox + 560 and math.abs(p.player.y) < 20 then -- 519
				self:triggerOnce("p3_well", {"D21", "D22"}, true) -- 520
			end -- 520
			if interactPressed and px <= ox + 175 and math.abs(p.player.y) < 20 then -- 523
				self:triggerOnce("opt_pinwheel", {"OPT_PINWHEEL"}, true) -- 524
			end -- 524
		end -- 524
		return -- 527
	end -- 527
	if key == "s1-crossroad" then -- 530
		if px < ox + 260 then -- 531
			self:triggerOnce("s1_standoff", {"D23", "D24"}) -- 532
		elseif px >= ox + 380 and self.activeLine ~= nil and self.activeLine.id == "D23" then -- 533
			self:setActiveLine(nil) -- 535
			self.queuedLines = {} -- 536
		end -- 536
		if px >= ox + 920 then -- 538
			self:triggerOnce("s1_after_fight", {"D40", "D41"}) -- 539
		end -- 539
		return -- 541
	end -- 541
	if key == "s2-drygoods" then -- 544
		local boardOpen = false -- 545
		local bi = 0 -- 546
		do -- 546
			bi = 0 -- 547
			while bi < #p.boxes do -- 547
				if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then -- 548
					boardOpen = true -- 549
					break -- 550
				end -- 550
				bi = bi + 1 -- 547
			end -- 547
		end -- 547
		if not boardOpen and px >= ox + 290 and px <= ox + 520 then -- 553
			self:triggerOnce("s2_hint_board", {"D05"}) -- 554
		end -- 554
		if boardOpen and not self.lastS2BoardOpen then -- 556
			self:showMuteCaption("boardDrop", 2) -- 557
			self:triggerOnce("s2_board_drop", {"D42"}, true) -- 558
		end -- 558
		if boardOpen and interactPressed and px >= ox + 470 and px <= ox + 640 and math.abs(p.player.y) < 20 then -- 561
			self:triggerOnce("opt_shadowdisc", {"OPT_SHADOWDISC"}, true) -- 562
		end -- 562
		if interactPressed and px >= ox + 1280 and px <= ox + 1440 and math.abs(p.player.y) < 20 then -- 565
			self:triggerOnce("opt_needlebox", {"OPT_NEEDLEBOX"}, true) -- 566
		end -- 566
		self.lastS2BoardOpen = boardOpen -- 568
		return -- 569
	end -- 569
	if key == "s3-archway" then -- 572
		if px >= ox + 660 and p.partner.alive and math.abs(p.partner.x - px) <= 150 then -- 573
			self:triggerOnce("s3_rejoin", {"D06"}) -- 574
		end -- 574
		return -- 576
	end -- 576
	if key == "c1-yard" then -- 579
		if px >= ox + 220 and px <= ox + 640 then -- 580
			self:triggerOnce("c1_enter", {"C1A", "C1B"}) -- 581
		end -- 581
		local latchRaised = p.run.c1Latch == true -- 583
		if latchRaised and not self.lastC1LatchRaised then -- 584
			self:showMuteCaption("latchOpen", 2) -- 585
			self:triggerOnce("c1_latch", {"C1C"}, true) -- 586
		end -- 586
		self.lastC1LatchRaised = latchRaised -- 588
		return -- 589
	end -- 589
	if key == "c2-granary" then -- 592
		if not p.cartDocked and px >= ox + 260 then -- 593
			self:triggerOnce("c2_groove", {"D07", "D43"}) -- 594
		end -- 594
		if p.cartDocked and not self.lastCartDocked then -- 596
			self:showMuteCaption("latchOpen", 2) -- 597
			self:triggerOnce("c2_docked", {"D08"}, true) -- 598
		end -- 598
		self.lastCartDocked = p.cartDocked -- 600
		return -- 601
	end -- 601
	if key == "gate" then -- 604
		if p.phase == "gate-idle" then -- 605
			self.gateHoldCleared = false -- 606
			self:triggerOnce("g1_winch", {"D59", "D60"}) -- 608
		elseif p.phase == "gate-hold" then -- 609
			if not self.gateHoldCleared then -- 611
				self.gateHoldCleared = true -- 612
				self:setActiveLine(nil) -- 613
				self.queuedLines = {} -- 614
			end -- 614
			if p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp then -- 616
				self:triggerOnce("g2_wound", {"GATE_WOUND", "GATE_WOUND_XM", "GATE_WOUND_ZS"}, true) -- 617
			end -- 617
		elseif p.phase == "gate-send" then -- 619
			local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 621
			self:triggerOnce("g3_farewell", gateWounded and ({"D10", "GATE_SEND_CHILD_XM", "GATE_SEND_CHILD_ZS"}) or ({"D10", "D45"}), true) -- 622
		elseif p.phase == "gate-farewell" or p.phase == "gate-count" then -- 627
			if self.activeLine ~= nil then -- 629
				self:setActiveLine(nil) -- 630
				self.queuedLines = {} -- 631
			end -- 631
		elseif p.phase == "gate-wait" then -- 633
			self:triggerOnce("g4_reunion_call", {"D48", "D49"}, true) -- 634
		elseif p.phase == "gate-hand" then -- 635
			if self.activeLine ~= nil then -- 636
				self:setActiveLine(nil) -- 637
				self.queuedLines = {} -- 638
			end -- 638
		end -- 638
		return -- 641
	end -- 641
	if key == "gatepath" then -- 644
		self:triggerOnce("g06_north", {"G06A", "G06B"}) -- 645
		local carryingNow = p.phase == "gatepath-carry" or p.carryOn -- 646
		if carryingNow and not self.lastGatepathCarry then -- 647
			self:triggerOnce("g06_carry", {"G06C", "D51", "D52"}, true) -- 648
		end -- 648
		self.lastGatepathCarry = carryingNow -- 650
		return -- 651
	end -- 651
	if key == "escort1" then -- 655
		if px >= ox + 170 and px <= ox + 460 then -- 656
			self:triggerOnce("e1_start", {"E1A", "E1B"}) -- 657
		end -- 657
		return -- 659
	end -- 659
	if key == "escort2" then -- 662
		if px >= ox + 220 and px <= ox + 520 then -- 663
			self:triggerOnce("e2_granary", {"E2A", "E2B"}) -- 664
		end -- 664
		return -- 666
	end -- 666
	if key == "escort3" then -- 669
		if px >= ox + 440 and px <= ox + 710 then -- 670
			self:triggerOnce("e3_bench_rest", {"E3A", "E3B"}) -- 671
		end -- 671
		if events ~= nil and events.benchCrafted then -- 673
			local lineId = p.run.story.craftedWeapon == "lantern_gun" and "E3C_LANTERN" or "E3C" -- 674
			self:triggerOnce("e3_bench_crafted", {lineId}, true) -- 675
		end -- 675
		return -- 677
	end -- 677
	if key == "escort4" then -- 680
		if px >= ox + 190 and px <= ox + 460 then -- 681
			self:triggerOnce("e4_cliff", {"E4A", "E4B"}) -- 682
		end -- 682
		return -- 684
	end -- 684
	if key == "escort5" then -- 687
		if px >= ox + 180 and px <= ox + 420 then -- 688
			self:triggerOnce("e5_dawn", {"E5A", "E5B"}) -- 689
		end -- 689
		return -- 691
	end -- 691
	if key == "outside" then -- 694
		if not p.cartDocked and px >= ox + 170 and px <= ox + 280 then -- 696
			self:triggerOnce("o1_gate_silent", {"O1_GATE_SILENT"}) -- 697
		end -- 697
		local redClothBeat = events ~= nil and __TS__ArraySome( -- 699
			events.storyBeats, -- 699
			function(____, b) return b.beat == "red_cart_memory" end -- 699
		) -- 699
		if redClothBeat then -- 700
			self:triggerOnce("o2_red_cloth", {"O2_RED_CLOTH"}, true) -- 701
		end -- 701
		if px >= ox + 760 and px <= ox + 1020 then -- 703
			self:triggerOnce("o3_salt_wind", {"O3_WIND"}) -- 704
		end -- 704
		if interactPressed and px >= ox + 830 and px <= ox + 950 and math.abs(p.player.y) < 20 then -- 706
			self:triggerOnce("opt_shell", {"OPT_SHELL"}, true) -- 707
		end -- 707
		return -- 709
	end -- 709
	if key == "village" then -- 712
		if not p.passed and px >= ox + 170 and px <= ox + 420 then -- 714
			self:triggerOnce("v1_scav_motives", {"V1_SCAV"}) -- 715
		end -- 715
		if not p.passed and p.player.crouch and px >= ox + 296 and px <= ox + 420 then -- 718
			if not self.triggeredBeats.v2_undertable_fear then -- 719
				self:showMuteCaption("knockTwo", 1.8) -- 720
			end -- 720
			self:triggerOnce("v2_undertable_fear", {"V2_UNDERTABLE"}) -- 722
		end -- 722
		if p.passed and px >= ox + 550 and px <= ox + 690 then -- 725
			self:triggerOnce("v3_grate_ask", {"D27", "D28", "D29", "V3_DENIAL"}, true) -- 726
		end -- 726
		return -- 728
	end -- 728
	if key == "forest" then -- 731
		if px >= ox + 680 and px <= ox + 1080 then -- 733
			self:triggerOnce("f2_forest_lonely", {"F2_LONELY"}) -- 734
		end -- 734
		local waterBeat = events ~= nil and __TS__ArraySome( -- 737
			events.storyBeats, -- 737
			function(____, b) return b.beat == "water_lantern" end -- 737
		) -- 737
		if waterBeat or px >= ox + 1190 then -- 738
			self:triggerOnce("f4_creek_lamp", {"F4_CREEK"}) -- 739
		end -- 739
		if interactPressed and px >= ox + 300 and px <= ox + 400 and p.player.crouch then -- 741
			self:triggerOnce("opt_hollow", {"OPT_HOLLOW"}, true) -- 742
		end -- 742
		return -- 744
	end -- 744
	if key == "tower" then -- 747
		if p.phase == "tower-wait" and interactPressed and px >= ox + 300 and px <= ox + 385 then -- 749
			self:triggerOnce("opt_lantern", {"OPT_LANTERN"}, true) -- 750
		elseif p.phase == "tower-enter" then -- 751
			self:triggerOnce("t2_knock", {"D14", "D15"}, true) -- 753
		elseif p.phase == "tower-desk" then -- 754
			if p.storyRoute == "soldier" then -- 755
				self:triggerOnce("t3_soldier_talk", { -- 756
					"D53", -- 756
					"D54", -- 756
					"D16", -- 756
					"D17", -- 756
					"D63", -- 756
					"D64" -- 756
				}) -- 756
			else -- 756
				self:triggerOnce("t3_child_talk", {"D16", "D17", "D63", "D64"}) -- 759
			end -- 759
		elseif p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 then -- 761
			self:triggerOnce("t3_reunion_end", {"D55", "D56", "D65"}, true) -- 763
		end -- 763
	end -- 763
end -- 442
function NarrativeRenderer.prototype.speakerWorldX(self, p, line) -- 768
	local sp = speakerIdOf(line) -- 769
	if sp == "zhoushu" then -- 770
		if not p.childMode then -- 771
			return p.player.x -- 771
		end -- 771
		return p.partner.alive and p.partner.x or nil -- 772
	end -- 772
	if sp == "xiaoman" then -- 774
		if p.childMode then -- 775
			return p.player.x -- 775
		end -- 775
		if p.carryOn then -- 776
			return p.player.x -- 776
		end -- 776
		return p.partner.alive and p.partner.x or p.player.x -- 777
	end -- 777
	if sp == "raider" then -- 779
		local bestX -- 780
		local bestDist = 1000000000 -- 781
		local i = 0 -- 782
		do -- 782
			i = 0 -- 783
			while i < #p.enemies do -- 783
				local e = p.enemies[i + 1] -- 784
				if e.alive then -- 785
					local d = math.abs(e.x - p.player.x) -- 786
					if d < bestDist then -- 787
						bestDist = d -- 788
						bestX = e.x -- 789
					end -- 789
				end -- 789
				i = i + 1 -- 783
			end -- 783
		end -- 783
		return bestX -- 793
	end -- 793
	if sp == "scavenger" then -- 795
		return p.scavX > 0 and p.scavX or p.ox + 520 -- 796
	end -- 796
	if sp == "guard" then -- 798
		return p.ox + 600 -- 799
	end -- 799
	return nil -- 801
end -- 768
function NarrativeRenderer.prototype.update(self, dt, p, events, interactPressed, audio) -- 804
	if interactPressed == nil then -- 804
		interactPressed = false -- 804
	end -- 804
	self.time = self.time + dt -- 805
	if self.lastRoomKey ~= p.room.key then -- 806
		self:onEnterRoom(p.room.key) -- 807
	end -- 807
	if self.muteCaptionT > 0 then -- 809
		self.muteCaptionT = math.max(0, self.muteCaptionT - dt) -- 810
	end -- 810
	if self.activeLine ~= nil then -- 812
		self.activeLineElapsed = self.activeLineElapsed + dt -- 813
		self.activeLineT = self.activeLineT - dt -- 814
		if self.activeLineT <= 0 then -- 815
			local next = table.remove(self.queuedLines, 1) -- 816
			self:setActiveLine(next) -- 817
		end -- 817
	end -- 817
	self:stepScriptedBeats(p, events, interactPressed) -- 820
	if audio ~= nil and self.activeLine ~= nil and self.activeLineSeq ~= self.lastCuedSeq then -- 823
		self.lastCuedSeq = self.activeLineSeq -- 824
		if self.activeLine.voiced ~= true then -- 825
			audio:playDialogueCue( -- 826
				speakerIdOf(self.activeLine), -- 827
				self:speakerWorldX(p, self.activeLine), -- 828
				self.activeLine.urgent == true -- 829
			) -- 829
		end -- 829
	end -- 829
	local wantCinema = p.room.key == "prologue" and p.phase == "prologue-give" or p.room.key == "gate" and (p.phase == "gate-farewell" or p.phase == "gate-count" or p.phase == "gate-wait" or p.phase == "gate-hand") or p.reloadOpen or (p.room.key == "tower" or p.room.key == "museum") and p.phase ~= "tower-wait" -- 834
	local target = wantCinema and 1 or 0 -- 839
	self.letterbox = self.letterbox + (target - self.letterbox) * math.min(1, dt * 4.5) -- 840
	if p.room.key == "tower" and p.phase ~= "tower-wait" then -- 843
		self.bannerT = 0 -- 844
	end -- 844
	if p.room.key == "prologue" then -- 846
		if self.lastProloguePhase == "prologue-give" and p.phase == "prologue-follow" then -- 847
			self.notePeekT = 2.8 -- 849
		end -- 849
		self.lastProloguePhase = p.phase -- 851
	end -- 851
	if self.notePeekT > 0 then -- 853
		self.notePeekT = math.max(0, self.notePeekT - dt) -- 854
	end -- 854
	if self.bannerT > 0 then -- 856
		self.bannerT = math.max(0, self.bannerT - dt) -- 857
	end -- 857
	if self.wipeT > 0 then -- 859
		self.wipeT = math.max(0, self.wipeT - dt * 2.4) -- 860
	end -- 860
	if self.guideChangeT > 0 then -- 862
		self.guideChangeT = math.max(0, self.guideChangeT - dt) -- 863
	end -- 863
	if self.roleSwitchT > 0 then -- 865
		self.roleSwitchT = math.max(0, self.roleSwitchT - dt) -- 866
	end -- 866
end -- 804
function NarrativeRenderer.prototype.draw(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, cam, uiScale, worldPromptActive, in3D, hasRouteTrackTop, precomputedGuide) -- 870
	if assistHintsEnabled == nil then -- 879
		assistHintsEnabled = true -- 879
	end -- 879
	if inputMode == nil then -- 880
		inputMode = "kbm" -- 880
	end -- 880
	if gamepadLayout == nil then -- 881
		gamepadLayout = "xbox" -- 881
	end -- 881
	if safe == nil then -- 882
		safe = ZERO_SAFE_INSETS -- 882
	end -- 882
	if uiScale == nil then -- 884
		uiScale = 1 -- 884
	end -- 884
	if worldPromptActive == nil then -- 885
		worldPromptActive = false -- 885
	end -- 885
	if in3D == nil then -- 886
		in3D = false -- 886
	end -- 886
	if hasRouteTrackTop == nil then -- 887
		hasRouteTrackTop = false -- 887
	end -- 887
	if self.letterbox > 0.01 then -- 891
		local barH = math.floor(70 * self.letterbox + 0.5) -- 892
		uiDraw:drawRect( -- 893
			Rect(0, h - barH, w, barH), -- 893
			Color(8, 10, 16, 242) -- 893
		) -- 893
		uiDraw:drawRect( -- 894
			Rect(0, 0, w, barH), -- 894
			Color(8, 10, 16, 242) -- 894
		) -- 894
		uiInkDraw:drawSegment( -- 895
			Vec2(0, h - barH), -- 895
			Vec2(w, h - barH), -- 895
			0.7, -- 895
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 895
		) -- 895
		uiInkDraw:drawSegment( -- 896
			Vec2(0, barH), -- 896
			Vec2(w, barH), -- 896
			0.7, -- 896
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 896
		) -- 896
	end -- 896
	if not in3D and p.room.key == "gate" and p.phase == "gate-count" then -- 900
		self:drawGateCountOverlay( -- 901
			uiDraw, -- 901
			uiInkDraw, -- 901
			art, -- 901
			texts, -- 901
			p, -- 901
			w, -- 901
			h -- 901
		) -- 901
	end -- 901
	local showRegistry = not in3D and p.room.key == "tower" and (p.phase == "tower-end" or p.phase == "tower-given" and p.phaseTick >= 120) -- 905
	if showRegistry then -- 906
		self:drawTowerRegistryCard( -- 907
			uiDraw, -- 907
			uiInkDraw, -- 907
			uiGlow, -- 907
			art, -- 907
			texts, -- 907
			p, -- 907
			w, -- 907
			h, -- 907
			assistHintsEnabled, -- 907
			inputMode, -- 907
			gamepadLayout -- 907
		) -- 907
	end -- 907
	if not p.paused and not showRegistry then -- 911
		if cam ~= nil and self.letterbox < 0.35 then -- 912
			self:drawDiscoveryMarkers( -- 913
				uiDraw, -- 913
				uiInkDraw, -- 913
				uiGlow, -- 913
				art, -- 913
				texts, -- 913
				p, -- 913
				cam, -- 913
				uiScale, -- 913
				assistHintsEnabled, -- 913
				inputMode, -- 913
				gamepadLayout, -- 913
				w, -- 913
				h, -- 913
				safe -- 913
			) -- 913
		end -- 913
		self:drawGuidanceStrip( -- 915
			uiDraw, -- 915
			uiInkDraw, -- 915
			uiGlow, -- 915
			art, -- 915
			texts, -- 915
			p, -- 915
			w, -- 915
			h, -- 915
			assistHintsEnabled, -- 915
			inputMode, -- 915
			gamepadLayout, -- 915
			safe, -- 915
			hasRouteTrackTop, -- 915
			precomputedGuide -- 915
		) -- 915
		self:drawDialogueStrip( -- 916
			uiDraw, -- 916
			uiInkDraw, -- 916
			uiGlow, -- 916
			art, -- 916
			texts, -- 916
			p, -- 916
			w, -- 916
			h, -- 916
			inputMode, -- 916
			safe, -- 916
			cam, -- 916
			uiScale, -- 916
			worldPromptActive -- 916
		) -- 916
		if self.notePeekT > 0 and p.room.key == "prologue" and p.phase == "prologue-follow" then -- 917
			self:drawNeedleNotePeek( -- 918
				uiDraw, -- 918
				uiInkDraw, -- 918
				art, -- 918
				texts, -- 918
				w, -- 918
				h, -- 918
				safe -- 918
			) -- 918
		end -- 918
	end -- 918
	if self.bannerT > 0 and not p.paused then -- 923
		self:drawAreaBanner( -- 924
			uiDraw, -- 924
			uiInkDraw, -- 924
			art, -- 924
			texts, -- 924
			p.room.key, -- 924
			w, -- 924
			h -- 924
		) -- 924
	end -- 924
	if self.wipeT > 0.01 then -- 928
		local k = math.min(1, self.wipeT * (in3D and 0.95 or 1.15)) -- 929
		local a = math.floor((in3D and 196 or 255) * k * k + 0.5) -- 930
		uiDraw:drawRect( -- 931
			Rect(0, 0, w, h), -- 931
			Color(9, 11, 17, a) -- 931
		) -- 931
		if not in3D then -- 932
			art:tryPlace( -- 933
				"ink_petal_mist", -- 933
				"wipe_mist", -- 933
				w * 0.5, -- 933
				h * 0.5, -- 933
				w * 0.65, -- 933
				h * 0.65, -- 933
				{ -- 933
					color = toColor(PALETTE.inkMist), -- 934
					opacity = 0.2 * self.wipeT, -- 934
					layer = 5 -- 934
				} -- 934
			) -- 934
		end -- 934
	end -- 934
end -- 870
function NarrativeRenderer.prototype.drawCutsceneDialogue(self, uiDraw, uiInkDraw, art, texts, p, w, h, safe, uiGlow) -- 945
	if safe == nil then -- 953
		safe = ZERO_SAFE_INSETS -- 953
	end -- 953
	if p.paused then -- 956
		return -- 957
	end -- 957
	local key = p.room.key -- 959
	local allowDialogue = key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide" and self.activeLine ~= nil and self.activeLine.id == "D34" or p.phase == "prologue-give") or key == "gate" and p.phase == "gate-wait" or key == "tower" and p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 -- 960
	local cx = w * 0.5 -- 970
	local cy = (key == "gate" and p.phase == "gate-wait" and 78 or 54) + safe.bottom * 0.5 -- 971
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 973
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 974
		local capY = cy + 52 -- 975
		drawSilkVeil( -- 976
			uiDraw, -- 976
			art, -- 976
			"cut_mute_veil", -- 976
			cx, -- 976
			capY, -- 976
			172, -- 976
			26, -- 976
			PALETTE.inkWarm, -- 976
			0.76 * capAlpha, -- 976
			0 -- 976
		) -- 976
		texts:put( -- 977
			"xs", -- 977
			self.muteCaption, -- 977
			cx, -- 977
			capY, -- 977
			toColor(PALETTE.amberCore), -- 977
			0.5, -- 977
			0.5, -- 977
			"Center", -- 977
			1.4, -- 977
			0.94 * capAlpha, -- 977
			0.08 -- 977
		) -- 977
	end -- 977
	if not allowDialogue or self.activeLine == nil then -- 980
		return -- 981
	end -- 981
	self.lastRenderMode = "cinematic" -- 983
	local sp = speakerIdOf(self.activeLine) -- 984
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 985
	____exports.drawCinematicDialoguePanel( -- 986
		uiDraw, -- 986
		uiInkDraw, -- 986
		uiGlow, -- 986
		art, -- 986
		texts, -- 986
		{ -- 986
			speaker = sp, -- 987
			who = self.activeLine.who, -- 988
			text = self.activeLine.text, -- 989
			urgent = self.activeLine.urgent == true, -- 990
			alpha = fadeOut, -- 991
			elapsed = self.activeLineElapsed, -- 992
			cx = cx, -- 993
			cy = cy, -- 994
			maxW = w - 56 - safe.left - safe.right, -- 995
			slotPrefix = "cut_dlg", -- 996
			pulsePhase = self.time -- 997
		} -- 997
	) -- 997
end -- 945
function NarrativeRenderer.prototype.isCombatNoiseFlash(self, fl) -- 1002
	return fl == "命中" or fl == "打空" or fl == "翻滚" or fl == "翻滚结束" or (string.find(fl, "敌兵出现", nil, true) or 0) - 1 == 0 or (string.find(fl, "盾面挡下", nil, true) or 0) - 1 == 0 -- 1003
end -- 1002
function NarrativeRenderer.prototype.isKeyHintSegment(self, seg) -- 1011
	return (string.find(seg, "按 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "点 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Shift", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Ctrl", nil, true) or 0) - 1 >= 0 or (string.find(seg, "A/D", nil, true) or 0) - 1 >= 0 or (string.find(seg, "限时", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 再玩", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拉开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 敲", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 递", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 送", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 交", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拿", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 选", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 1", nil, true) or 0) - 1 >= 0 -- 1012
end -- 1011
function NarrativeRenderer.prototype.stripKeyHintClause(self, fl) -- 1034
	if not self:isKeyHintSegment(fl) then -- 1035
		return fl -- 1036
	end -- 1036
	local parts = __TS__StringSplit(fl, " · ") -- 1038
	if #parts <= 1 then -- 1039
		return "" -- 1040
	end -- 1040
	local kept = {} -- 1042
	local i = 0 -- 1043
	do -- 1043
		i = 0 -- 1044
		while i < #parts do -- 1044
			local seg = __TS__StringTrim(parts[i + 1]) -- 1045
			if seg ~= "" and not self:isKeyHintSegment(seg) then -- 1046
				kept[#kept + 1] = seg -- 1047
			end -- 1047
			i = i + 1 -- 1044
		end -- 1044
	end -- 1044
	return table.concat(kept, " · ") -- 1050
end -- 1034
function NarrativeRenderer.prototype.splitInlineKeySegments(self, text) -- 1053
	local out = {} -- 1054
	local cursor = 0 -- 1055
	while cursor < #text do -- 1056
		local lb = (string.find( -- 1057
			text, -- 1057
			"[", -- 1057
			math.max(cursor + 1, 1), -- 1057
			true -- 1057
		) or 0) - 1 -- 1057
		if lb < 0 then -- 1058
			out[#out + 1] = { -- 1059
				isKey = false, -- 1059
				value = __TS__StringSlice(text, cursor) -- 1059
			} -- 1059
			break -- 1060
		end -- 1060
		local rb = (string.find( -- 1062
			text, -- 1062
			"]", -- 1062
			math.max(lb + 1 + 1, 1), -- 1062
			true -- 1062
		) or 0) - 1 -- 1062
		if rb < 0 or rb - lb - 1 <= 0 or rb - lb - 1 > 16 then -- 1063
			out[#out + 1] = { -- 1064
				isKey = false, -- 1064
				value = __TS__StringSlice(text, cursor) -- 1064
			} -- 1064
			break -- 1065
		end -- 1065
		if lb > cursor then -- 1067
			out[#out + 1] = { -- 1068
				isKey = false, -- 1068
				value = __TS__StringSlice(text, cursor, lb) -- 1068
			} -- 1068
		end -- 1068
		out[#out + 1] = { -- 1070
			isKey = true, -- 1070
			value = __TS__StringSlice(text, lb + 1, rb) -- 1070
		} -- 1070
		cursor = rb + 1 -- 1071
	end -- 1071
	return out -- 1073
end -- 1053
function NarrativeRenderer.prototype.measureInlineSegments(self, segs, fontSize) -- 1076
	local total = 0 -- 1077
	local i = 0 -- 1078
	do -- 1078
		i = 0 -- 1079
		while i < #segs do -- 1079
			local seg = segs[i + 1] -- 1080
			if seg.isKey then -- 1081
				total = total + (math.max( -- 1082
					24, -- 1082
					visualTextWidth(seg.value, 14) + 14 -- 1082
				) + 6) -- 1082
			else -- 1082
				total = total + visualTextWidth(seg.value, fontSize) -- 1084
			end -- 1084
			i = i + 1 -- 1079
		end -- 1079
	end -- 1079
	return total -- 1087
end -- 1076
function NarrativeRenderer.prototype.drawInlineSegments(self, uiInkDraw, texts, segs, startX, cy, bucket, fontSize, accent, textCol, alpha, urgent) -- 1090
	local x = startX -- 1103
	local i = 0 -- 1104
	do -- 1104
		i = 0 -- 1105
		while i < #segs do -- 1105
			local seg = segs[i + 1] -- 1106
			if seg.isKey then -- 1107
				local kw = math.max( -- 1108
					24, -- 1108
					visualTextWidth(seg.value, 14) + 14 -- 1108
				) -- 1108
				drawSilkKeycap( -- 1109
					uiInkDraw, -- 1109
					texts, -- 1109
					x + 3, -- 1109
					cy - 10, -- 1109
					kw, -- 1109
					20, -- 1109
					seg.value, -- 1109
					accent, -- 1109
					alpha, -- 1109
					urgent -- 1109
				) -- 1109
				x = x + (kw + 6) -- 1110
			elseif seg.value ~= "" then -- 1111
				texts:put( -- 1112
					bucket, -- 1112
					seg.value, -- 1112
					x, -- 1112
					cy, -- 1112
					toColor(textCol), -- 1112
					0, -- 1112
					0.5, -- 1112
					"Left", -- 1112
					0.4, -- 1112
					0.98 * alpha, -- 1112
					0.12 -- 1112
				) -- 1112
				x = x + visualTextWidth(seg.value, fontSize) -- 1113
			end -- 1113
			i = i + 1 -- 1105
		end -- 1105
	end -- 1105
end -- 1090
function NarrativeRenderer.prototype.drawPrologueEscapeGuide(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe, guide) -- 1119
	self:drawGuidanceStrip( -- 1133
		uiDraw, -- 1133
		uiInkDraw, -- 1133
		uiGlow, -- 1133
		art, -- 1133
		texts, -- 1133
		p, -- 1133
		w, -- 1133
		h, -- 1133
		true, -- 1133
		inputMode, -- 1133
		gamepadLayout, -- 1133
		safe, -- 1133
		false, -- 1133
		guide, -- 1133
		true -- 1133
	) -- 1133
end -- 1119
function NarrativeRenderer.prototype.drawGuidanceStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, hasRouteTrackTop, precomputedGuide, ignoreLetterbox) -- 1143
	if hasRouteTrackTop == nil then -- 1156
		hasRouteTrackTop = false -- 1156
	end -- 1156
	if ignoreLetterbox == nil then -- 1158
		ignoreLetterbox = false -- 1158
	end -- 1158
	if not ignoreLetterbox and self.letterbox > 0.45 then -- 1160
		return -- 1161
	end -- 1161
	if p.craftBench.active or p.reloadOpen and p.room.key ~= "tutorial" then -- 1163
		return -- 1164
	end -- 1164
	local guide = self:resolveGuideWithFlash(p, assistHintsEnabled, precomputedGuide) -- 1166
	if guide.headline == "" then -- 1167
		return -- 1168
	end -- 1168
	local text = assistHintsEnabled and getActiveTarget():adaptHintSentence(guide.headline, inputMode, gamepadLayout) or guide.headline -- 1170
	local hasGateTopHud = p.room.key == "gate" and (p.phase == "gate-idle" or p.phase == "gate-hold" or p.phase == "gate-wait" or p.phase == "gate-hand") -- 1174
	local hasTalentTopHud = #p:getStoryTalentOffers() > 0 and not p.craftBench.active and not p.reloadOpen -- 1175
	if hasTalentTopHud and not guide.urgent then -- 1176
		return -- 1177
	end -- 1177
	local cx = w * 0.5 -- 1180
	local topOffset = hasGateTopHud and 114 or (hasRouteTrackTop and 74 or 46) -- 1181
	local alpha = self.bannerT > 1.8 and not guide.urgent and 0.58 or 0.96 -- 1182
	if not assistHintsEnabled then -- 1185
		local cy = h - topOffset - safe.top -- 1186
		local hasCue = guide.cue ~= "" -- 1187
		local textW = visualTextWidth(text, 15) -- 1188
		local contentW = textW + (hasCue and 36 or 0) -- 1189
		local stripW = math.min( -- 1190
			w - 360 - safe.left - safe.right, -- 1190
			math.max(240, contentW + 76) -- 1190
		) -- 1190
		drawSilkVeil( -- 1191
			uiDraw, -- 1191
			art, -- 1191
			"guide_top_veil", -- 1191
			cx, -- 1191
			cy, -- 1191
			stripW, -- 1191
			30, -- 1191
			guide.urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 1191
			0.68 * alpha, -- 1191
			-1 -- 1191
		) -- 1191
		drawHairline( -- 1192
			uiInkDraw, -- 1192
			art, -- 1192
			"guide_top_line", -- 1192
			cx, -- 1192
			cy + 13, -- 1192
			stripW * 0.56, -- 1192
			guide.urgent and PALETTE.rouge or PALETTE.silkDim, -- 1192
			(guide.urgent and 0.64 or 0.34) * alpha, -- 1192
			false, -- 1192
			2 -- 1192
		) -- 1192
		if hasCue then -- 1193
			local startX = cx - contentW * 0.5 -- 1194
			local cueCol = guide.urgent and PALETTE.rouge or (p.childMode and PALETTE.amber or PALETTE.cyan) -- 1195
			drawBlossomDot( -- 1196
				uiInkDraw, -- 1196
				art, -- 1196
				"guide_cue_dot", -- 1196
				startX + 4, -- 1196
				cy, -- 1196
				8, -- 1196
				cueCol, -- 1196
				0.88 * alpha, -- 1196
				4 -- 1196
			) -- 1196
			texts:put( -- 1197
				"xs", -- 1197
				guide.cue, -- 1197
				startX + 18, -- 1197
				cy, -- 1197
				toColor(guide.urgent and PALETTE.crimsonCore or cueCol), -- 1197
				0.5, -- 1197
				0.5, -- 1197
				"Center", -- 1197
				0, -- 1197
				0.94 * alpha, -- 1197
				0.08 -- 1197
			) -- 1197
			uiInkDraw:drawSegment( -- 1198
				Vec2(startX + 29, cy - 6), -- 1198
				Vec2(startX + 29, cy + 6), -- 1198
				0.65, -- 1198
				toColor(PALETTE.silkDim, 95 * alpha) -- 1198
			) -- 1198
			texts:put( -- 1199
				"xs", -- 1199
				text, -- 1199
				startX + 36, -- 1199
				cy, -- 1199
				toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1199
				0, -- 1199
				0.5, -- 1199
				"Left", -- 1199
				0.6, -- 1199
				0.94 * alpha, -- 1199
				0.08 -- 1199
			) -- 1199
		else -- 1199
			texts:put( -- 1201
				"xs", -- 1201
				text, -- 1201
				cx, -- 1201
				cy, -- 1201
				toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1201
				0.5, -- 1201
				0.5, -- 1201
				"Center", -- 1201
				0.6, -- 1201
				0.92 * alpha, -- 1201
				0.08 -- 1201
			) -- 1201
		end -- 1201
		return -- 1203
	end -- 1203
	if text ~= self.lastGuideText then -- 1207
		if self.lastGuideText ~= "" then -- 1208
			self.guideChangeT = 0.45 -- 1209
		end -- 1209
		self.lastGuideText = text -- 1211
	end -- 1211
	if self.lastActorRole ~= "" and self.lastActorRole ~= guide.actorRole then -- 1213
		self.roleSwitchT = 1.4 -- 1214
	end -- 1214
	self.lastActorRole = guide.actorRole -- 1216
	local changePop = self.guideChangeT > 0 and math.sin(self.guideChangeT / 0.45 * math.pi) or 0 -- 1218
	local cy = h - topOffset - safe.top - changePop * 3.5 -- 1219
	local isChild = guide.actorRole == "xiaoman" -- 1221
	local roleLabel = isChild and "满 · 小满" or "戍 · 周戍" -- 1222
	local roleAccent = isChild and PALETTE.amber or PALETTE.cyan -- 1223
	local cardAccent = guide.urgent and PALETTE.rouge or roleAccent -- 1224
	local roleW = 84 -- 1225
	local cueW = guide.cue ~= "" and 30 or 0 -- 1226
	local hasSteps = guide.stepProgress ~= nil and guide.stepProgress.total > 1 -- 1227
	local stepCount = hasSteps and math.min(6, guide.stepProgress.total) or 0 -- 1228
	local stepW = hasSteps and stepCount * 12 + 38 or 0 -- 1229
	local maxCardW = math.max(360, w - 410 - safe.left - safe.right) -- 1231
	local segs = self:splitInlineKeySegments(text) -- 1232
	local bucket = "sm" -- 1233
	local fontSize = 18 -- 1234
	local textW = self:measureInlineSegments(segs, fontSize) -- 1235
	local chromeW = 16 + roleW + 10 + cueW + (hasSteps and stepW + 14 or 0) + 18 -- 1236
	if chromeW + textW > maxCardW then -- 1237
		bucket = "xs" -- 1238
		fontSize = 15 -- 1239
		textW = self:measureInlineSegments(segs, fontSize) -- 1240
	end -- 1240
	local cardW = math.min( -- 1242
		maxCardW, -- 1242
		math.max(310, chromeW + textW) -- 1242
	) -- 1242
	local cardH = 40 -- 1243
	local leftX = cx - cardW * 0.5 -- 1244
	local botY = cy - cardH * 0.5 -- 1245
	local fillCol = guide.urgent and Color( -- 1248
		36, -- 1249
		16, -- 1249
		20, -- 1249
		math.floor(234 * alpha + 0.5) -- 1249
	) or Color( -- 1250
		12, -- 1250
		16, -- 1250
		24, -- 1250
		math.floor(226 * alpha + 0.5) -- 1250
	) -- 1250
	local borderCol = toColor(cardAccent, (guide.urgent and 215 or 155) * alpha) -- 1251
	uiDraw:drawRect( -- 1252
		Rect(leftX, botY, cardW, cardH), -- 1252
		fillCol, -- 1252
		1, -- 1252
		borderCol -- 1252
	) -- 1252
	uiInkDraw:drawSegment( -- 1253
		Vec2(leftX + 6, botY + cardH - 1), -- 1253
		Vec2(leftX + cardW - 6, botY + cardH - 1), -- 1253
		0.9, -- 1253
		toColor(PALETTE.moonPale, 70 * alpha) -- 1253
	) -- 1253
	uiDraw:drawRect( -- 1256
		Rect(leftX, botY, 3.5, cardH), -- 1256
		toColor(cardAccent, 242 * alpha) -- 1256
	) -- 1256
	if changePop > 0.02 then -- 1257
		fillRadialGlow( -- 1258
			uiGlow, -- 1258
			leftX + 24, -- 1258
			cy, -- 1258
			56, -- 1258
			24, -- 1258
			toColor(cardAccent, 115 * changePop * alpha), -- 1258
			Color(cardAccent.r, cardAccent.g, cardAccent.b, 0), -- 1258
			12 -- 1258
		) -- 1258
	end -- 1258
	local cursorX = leftX + 12 -- 1262
	local switchPulse = self.roleSwitchT > 0 and 0.5 + 0.5 * math.sin(self.time * 10.5) or 0 -- 1263
	local roleBoxH = 24 -- 1264
	local roleBoxY = cy - roleBoxH * 0.5 -- 1265
	local roleBg = self.roleSwitchT > 0 and toColor(roleAccent, (92 + 68 * switchPulse) * alpha) or Color( -- 1266
		20, -- 1268
		26, -- 1268
		36, -- 1268
		math.floor(218 * alpha + 0.5) -- 1268
	) -- 1268
	uiDraw:drawRect( -- 1269
		Rect(cursorX, roleBoxY, roleW, roleBoxH), -- 1269
		roleBg, -- 1269
		self.roleSwitchT > 0 and 1.5 or 0.9, -- 1269
		toColor(roleAccent, (self.roleSwitchT > 0 and 250 or 195) * alpha) -- 1269
	) -- 1269
	if self.roleSwitchT > 0 then -- 1270
		fillRadialGlow( -- 1271
			uiGlow, -- 1271
			cursorX + roleW * 0.5, -- 1271
			cy, -- 1271
			52, -- 1271
			22, -- 1271
			toColor(roleAccent, 95 * switchPulse * alpha), -- 1271
			Color(roleAccent.r, roleAccent.g, roleAccent.b, 0), -- 1271
			12 -- 1271
		) -- 1271
	end -- 1271
	texts:put( -- 1273
		"xs", -- 1273
		roleLabel, -- 1273
		cursorX + roleW * 0.5, -- 1273
		cy, -- 1273
		toColor(isChild and PALETTE.amberCore or PALETTE.cyanCore), -- 1273
		0.5, -- 1273
		0.5, -- 1273
		"Center", -- 1273
		0.6, -- 1273
		0.98 * alpha, -- 1273
		0.08 -- 1273
	) -- 1273
	cursorX = cursorX + (roleW + 10) -- 1274
	if guide.cue ~= "" then -- 1277
		drawDiamond( -- 1278
			uiInkDraw, -- 1278
			cursorX + 9, -- 1278
			cy, -- 1278
			9.5, -- 1278
			9.5, -- 1278
			Color( -- 1278
				16, -- 1278
				20, -- 1278
				30, -- 1278
				math.floor(215 * alpha + 0.5) -- 1278
			), -- 1278
			1, -- 1278
			toColor(cardAccent, 210 * alpha) -- 1278
		) -- 1278
		texts:put( -- 1279
			"xs", -- 1279
			guide.cue, -- 1279
			cursorX + 9, -- 1279
			cy, -- 1279
			toColor(guide.urgent and PALETTE.crimsonCore or cardAccent), -- 1279
			0.5, -- 1279
			0.5, -- 1279
			"Center", -- 1279
			0, -- 1279
			0.98 * alpha, -- 1279
			0.08 -- 1279
		) -- 1279
		cursorX = cursorX + cueW -- 1280
	end -- 1280
	local textCol = guide.urgent and PALETTE.crimsonCore or PALETTE.textBright -- 1284
	self:drawInlineSegments( -- 1285
		uiInkDraw, -- 1285
		texts, -- 1285
		segs, -- 1285
		cursorX, -- 1285
		cy, -- 1285
		bucket, -- 1285
		fontSize, -- 1285
		cardAccent, -- 1285
		textCol, -- 1285
		alpha, -- 1285
		guide.urgent -- 1285
	) -- 1285
	if hasSteps and guide.stepProgress ~= nil then -- 1288
		local sp = guide.stepProgress -- 1289
		local rightEnd = leftX + cardW - 12 -- 1290
		local stepStr = (tostring(sp.current) .. "/") .. tostring(sp.total) -- 1291
		texts:put( -- 1292
			"xs", -- 1292
			stepStr, -- 1292
			rightEnd, -- 1292
			cy, -- 1292
			toColor(cardAccent), -- 1292
			1, -- 1292
			0.5, -- 1292
			"Right", -- 1292
			0.4, -- 1292
			0.92 * alpha, -- 1292
			0.08 -- 1292
		) -- 1292
		local dotsRight = rightEnd - 28 -- 1293
		local k = 0 -- 1294
		do -- 1294
			k = 0 -- 1295
			while k < stepCount do -- 1295
				local dx = dotsRight - (stepCount - 1 - k) * 12 -- 1296
				local filled = k < sp.current -- 1297
				local current = k == sp.current - 1 -- 1298
				if filled then -- 1299
					drawDiamond( -- 1300
						uiInkDraw, -- 1300
						dx, -- 1300
						cy, -- 1300
						current and 4.2 or 3.4, -- 1300
						current and 4.2 or 3.4, -- 1300
						toColor(cardAccent, 240 * alpha) -- 1300
					) -- 1300
				else -- 1300
					drawDiamond( -- 1302
						uiInkDraw, -- 1302
						dx, -- 1302
						cy, -- 1302
						3.2, -- 1302
						3.2, -- 1302
						Color(0, 0, 0, 0), -- 1302
						0.9, -- 1302
						toColor(PALETTE.silkDim, 145 * alpha) -- 1302
					) -- 1302
				end -- 1302
				k = k + 1 -- 1295
			end -- 1295
		end -- 1295
	end -- 1295
end -- 1143
function NarrativeRenderer.prototype.resolveSpeakerAnchor(self, p, sp) -- 1309
	if sp == "zhoushu" then -- 1310
		if not p.childMode then -- 1311
			return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1312
		end -- 1312
		if p.partner.alive then -- 1314
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 24, depth = p.partner.depth} -- 1315
		end -- 1315
		return nil -- 1317
	end -- 1317
	if sp == "xiaoman" then -- 1319
		if p.childMode then -- 1320
			return {x = p.player.x, y = p.player.y + p.player.h + 22, depth = p.player.depth} -- 1321
		end -- 1321
		if p.carryOn then -- 1323
			return {x = p.player.x - p.player.facing * 10, y = p.player.y + p.player.h + 30, depth = p.player.depth} -- 1324
		end -- 1324
		if p.partner.alive then -- 1330
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 22, depth = p.partner.depth} -- 1331
		end -- 1331
		return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1333
	end -- 1333
	if sp == "raider" then -- 1335
		local best -- 1336
		local bestDist = 1000000000 -- 1337
		local i = 0 -- 1338
		do -- 1338
			i = 0 -- 1339
			while i < #p.enemies do -- 1339
				local e = p.enemies[i + 1] -- 1340
				if e.alive then -- 1341
					local d = math.abs(e.x - p.player.x) -- 1342
					if d < bestDist then -- 1343
						bestDist = d -- 1344
						best = {x = e.x, y = e.y + e.h + 22, depth = e.depth or 0} -- 1345
					end -- 1345
				end -- 1345
				i = i + 1 -- 1339
			end -- 1339
		end -- 1339
		return best -- 1349
	end -- 1349
	if sp == "scavenger" then -- 1351
		local sx = p.scavX > 0 and p.scavX or p.ox + 520 -- 1352
		return {x = sx, y = 84, depth = 0} -- 1353
	end -- 1353
	if sp == "guard" and p.room.key == "tower" then -- 1355
		local gx = p.phase == "tower-enter" and p.ox + 490 or p.ox + 605 -- 1356
		return {x = gx, y = 112, depth = 0} -- 1357
	end -- 1357
	return nil -- 1359
end -- 1309
function NarrativeRenderer.prototype.drawBarkBubble(self, uiDraw, uiInkDraw, uiGlow, art, texts, line, anchor, cam, uiScale, w, h, safe, worldPromptActive) -- 1367
	local sp = speakerIdOf(line) -- 1382
	local urgent = line.urgent == true -- 1383
	local accent = ____exports.speakerAccentOf(sp, urgent) -- 1384
	local enterK = math.max( -- 1385
		0, -- 1385
		math.min(1, self.activeLineElapsed / 0.14) -- 1385
	) -- 1385
	local ease = 1 - (1 - enterK) * (1 - enterK) -- 1386
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1387
	local alpha = (0.28 + 0.72 * ease) * fadeOut -- 1388
	local pt = cam:worldToScreen(anchor.x, anchor.y, anchor.depth) -- 1390
	local scale = math.max(0.25, uiScale) -- 1391
	local rawX = pt.x / scale -- 1392
	local rawY = pt.y / scale + (worldPromptActive and 42 or 0) + (1 - ease) * -6 -- 1393
	local nameLabel = line.who ~= "" and line.who or ____exports.speakerSealOf(sp) -- 1395
	local nameW = visualTextWidth(nameLabel, 15) -- 1396
	local maxBubW = math.min(w - 64 - safe.left - safe.right, 520) -- 1397
	local bodySmW = visualTextWidth(line.text, 18) -- 1398
	local useXs = nameW + bodySmW + 46 > maxBubW -- 1399
	local bodyW = useXs and visualTextWidth(line.text, 15) or bodySmW -- 1400
	local bubW = math.min( -- 1401
		maxBubW, -- 1401
		math.max(180, nameW + bodyW + 48) -- 1401
	) -- 1401
	local bubH = 42 -- 1402
	local minX = bubW * 0.5 + 22 + safe.left -- 1404
	local maxX = w - bubW * 0.5 - 22 - safe.right -- 1405
	local bx = math.max( -- 1406
		minX, -- 1406
		math.min(maxX, rawX) -- 1406
	) -- 1406
	local minY = 98 + safe.bottom -- 1407
	local maxY = h - 118 - safe.top -- 1408
	local by = math.max( -- 1409
		minY, -- 1409
		math.min(maxY, rawY + bubH * 0.5 + 12) -- 1409
	) -- 1409
	self.lastRenderMode = "bark" -- 1411
	self.lastBubbleX = bx -- 1412
	self.lastBubbleY = by -- 1413
	local leftX = bx - bubW * 0.5 -- 1415
	local botY = by - bubH * 0.5 -- 1416
	local topY = by + bubH * 0.5 -- 1417
	fillRadialGlow( -- 1420
		uiGlow, -- 1421
		bx, -- 1422
		by, -- 1423
		bubW * 0.52, -- 1424
		bubH * 0.95, -- 1425
		toColor( -- 1426
			accent, -- 1426
			math.floor(32 * alpha + 0.5) -- 1426
		), -- 1426
		toColor(accent, 0), -- 1427
		10 -- 1428
	) -- 1428
	uiDraw:drawRect( -- 1430
		Rect(leftX, botY, bubW, bubH), -- 1431
		Color( -- 1432
			10, -- 1432
			14, -- 1432
			22, -- 1432
			math.floor(234 * alpha + 0.5) -- 1432
		), -- 1432
		1.15, -- 1433
		toColor( -- 1434
			accent, -- 1434
			math.floor((urgent and 220 or 175) * alpha + 0.5) -- 1434
		) -- 1434
	) -- 1434
	drawHairline( -- 1436
		uiInkDraw, -- 1436
		art, -- 1436
		"bark_top_line", -- 1436
		bx, -- 1436
		topY, -- 1436
		bubW * 0.72, -- 1436
		accent, -- 1436
		0.72 * alpha, -- 1436
		false, -- 1436
		3 -- 1436
	) -- 1436
	local tipX = math.max( -- 1439
		leftX + 18, -- 1439
		math.min(leftX + bubW - 18, rawX) -- 1439
	) -- 1439
	uiDraw:drawPolygon( -- 1440
		{ -- 1441
			Vec2(tipX - 7, botY + 0.5), -- 1441
			Vec2(tipX + 7, botY + 0.5), -- 1441
			Vec2(tipX, botY - 8) -- 1441
		}, -- 1441
		Color( -- 1442
			10, -- 1442
			14, -- 1442
			22, -- 1442
			math.floor(234 * alpha + 0.5) -- 1442
		), -- 1442
		0.9, -- 1443
		toColor( -- 1444
			accent, -- 1444
			math.floor(175 * alpha + 0.5) -- 1444
		) -- 1444
	) -- 1444
	local padX = 14 -- 1448
	local nameX = leftX + padX -- 1449
	local divX = nameX + nameW + 9 -- 1450
	local textX = divX + 10 -- 1451
	texts:put( -- 1452
		"xs", -- 1452
		nameLabel, -- 1452
		nameX, -- 1452
		by, -- 1452
		toColor(urgent and PALETTE.crimsonCore or accent), -- 1452
		0, -- 1452
		0.5, -- 1452
		"Left", -- 1452
		0.8, -- 1452
		0.96 * alpha, -- 1452
		0.08 -- 1452
	) -- 1452
	uiInkDraw:drawSegment( -- 1453
		Vec2(divX, by - 9), -- 1453
		Vec2(divX, by + 9), -- 1453
		0.8, -- 1453
		toColor( -- 1453
			accent, -- 1453
			math.floor(115 * alpha + 0.5) -- 1453
		) -- 1453
	) -- 1453
	texts:put( -- 1454
		useXs and "xs" or "sm", -- 1455
		line.text, -- 1456
		textX, -- 1457
		by, -- 1458
		toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 1459
		0, -- 1460
		0.5, -- 1461
		"Left", -- 1462
		useXs and 0.5 or 0.7, -- 1463
		0.99 * alpha, -- 1464
		0.08 -- 1465
	) -- 1465
end -- 1367
function NarrativeRenderer.prototype.drawNeedleNotePeek(self, uiDraw, uiInkDraw, art, texts, w, h, safe) -- 1472
	local fadeIn = math.min(1, (2.8 - self.notePeekT) / 0.28) -- 1481
	local fadeOut = math.min(1, self.notePeekT / 0.55) -- 1482
	local alpha = math.max( -- 1483
		0, -- 1483
		math.min(1, fadeIn * fadeOut) -- 1483
	) -- 1483
	if alpha <= 0.02 then -- 1484
		return -- 1485
	end -- 1485
	local cardW = 276 -- 1487
	local cardH = 86 -- 1488
	local cx = w - cardW * 0.5 - 28 - safe.right -- 1489
	local cy = h - 134 - safe.top -- 1490
	local lx = cx - cardW * 0.5 -- 1491
	local by = cy - cardH * 0.5 -- 1492
	if not art:tryPlace( -- 1494
		"ink_song_paper", -- 1494
		"note_peek_paper", -- 1494
		cx, -- 1494
		cy, -- 1494
		cardW, -- 1494
		cardH, -- 1494
		{opacity = 0.94 * alpha, layer = 1} -- 1494
	) then -- 1494
		uiDraw:drawRect( -- 1495
			Rect(lx, by, cardW, cardH), -- 1495
			toColor( -- 1495
				PALETTE.xuanPaper, -- 1495
				math.floor(240 * alpha + 0.5) -- 1495
			), -- 1495
			1, -- 1495
			toColor( -- 1495
				PALETTE.rouge, -- 1495
				math.floor(145 * alpha + 0.5) -- 1495
			) -- 1495
		) -- 1495
	end -- 1495
	uiInkDraw:drawRect( -- 1497
		Rect(lx + 6, by + 6, cardW - 12, cardH - 12), -- 1497
		Color(0, 0, 0, 0), -- 1497
		0.8, -- 1497
		toColor( -- 1497
			PALETTE.rouge, -- 1497
			math.floor(118 * alpha + 0.5) -- 1497
		) -- 1497
	) -- 1497
	art:tryPlacePath( -- 1498
		"assets/art/sprites_fe.clip|tower_pouch_note", -- 1498
		"note_peek_pouch", -- 1498
		lx + 34, -- 1498
		cy, -- 1498
		42, -- 1498
		34, -- 1498
		{ -- 1498
			anchorX = 0.5, -- 1499
			anchorY = 0.5, -- 1499
			preserveAspect = true, -- 1499
			smooth = false, -- 1499
			opacity = 0.95 * alpha, -- 1499
			layer = 3 -- 1499
		} -- 1499
	) -- 1499
	local tx = lx + 64 -- 1501
	texts:put( -- 1502
		"xs", -- 1502
		"针套折纸手书", -- 1502
		tx, -- 1502
		cy + 22, -- 1502
		toColor(PALETTE.rouge), -- 1502
		0, -- 1502
		0.5, -- 1502
		"Left", -- 1502
		1.2, -- 1502
		0.9 * alpha, -- 1502
		0 -- 1502
	) -- 1502
	texts:put( -- 1503
		"sm", -- 1503
		NEEDLE_NOTE_LINES[1], -- 1503
		tx, -- 1503
		cy - 2, -- 1503
		toColor(PALETTE.xuanInk), -- 1503
		0, -- 1503
		0.5, -- 1503
		"Left", -- 1503
		0.6, -- 1503
		0.96 * alpha, -- 1503
		0 -- 1503
	) -- 1503
	texts:put( -- 1504
		"xs", -- 1504
		"—— " .. NEEDLE_NOTE_LINES[2], -- 1504
		lx + cardW - 16, -- 1504
		cy - 24, -- 1504
		toColor(PALETTE.xuanInkSub), -- 1504
		1, -- 1504
		0.5, -- 1504
		"Right", -- 1504
		1, -- 1504
		0.88 * alpha, -- 1504
		0 -- 1504
	) -- 1504
end -- 1472
function NarrativeRenderer.prototype.drawDiscoveryMarkers(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, cam, uiScale, assistHintsEnabled, inputMode, gamepadLayout, w, h, safe) -- 1510
	local key = p.room.key -- 1526
	local ox = p.ox -- 1527
	local px = p.player.x -- 1528
	local target -- 1529
	if key == "prologue" and p.phase == "prologue-follow" then -- 1531
		if not self.triggeredBeats.opt_pinwheel and math.abs(px - (ox + 125)) <= 165 then -- 1532
			target = {beat = "opt_pinwheel", wx = ox + 125, wy = 76, label = "纸风车"} -- 1533
		elseif not self.triggeredBeats.p3_well and math.abs(px - (ox + 485)) <= 150 then -- 1534
			target = {beat = "p3_well", wx = ox + 485, wy = 68, label = "红绳木桶"} -- 1535
		end -- 1535
	elseif key == "s2-drygoods" then -- 1537
		if self.lastS2BoardOpen and not self.triggeredBeats.opt_shadowdisc and math.abs(px - (ox + 555)) <= 155 then -- 1538
			target = {beat = "opt_shadowdisc", wx = ox + 555, wy = 74, label = "影戏盘"} -- 1539
		elseif not self.triggeredBeats.opt_needlebox and math.abs(px - (ox + 1360)) <= 165 then -- 1540
			target = {beat = "opt_needlebox", wx = ox + 1360, wy = 72, label = "旧针线匣"} -- 1541
		end -- 1541
	elseif key == "outside" and not self.triggeredBeats.opt_shell and math.abs(px - (ox + 890)) <= 160 then -- 1543
		target = {beat = "opt_shell", wx = ox + 890, wy = 78, label = "贝壳风铃"} -- 1544
	elseif key == "forest" and not self.triggeredBeats.opt_hollow and math.abs(px - (ox + 350)) <= 145 then -- 1545
		target = {beat = "opt_hollow", wx = ox + 350, wy = 56, label = "老松树洞"} -- 1546
	elseif key == "tower" and p.phase == "tower-wait" and not self.triggeredBeats.opt_lantern and math.abs(px - (ox + 345)) <= 135 then -- 1547
		target = {beat = "opt_lantern", wx = ox + 345, wy = 74, label = "晓风旧灯"} -- 1548
	end -- 1548
	if target == nil then -- 1551
		return -- 1552
	end -- 1552
	local scale = math.max(0.25, uiScale) -- 1554
	local pt = cam:worldToScreen(target.wx, target.wy, 0) -- 1555
	local sx = math.max( -- 1556
		72 + safe.left, -- 1556
		math.min(w - 72 - safe.right, pt.x / scale) -- 1556
	) -- 1556
	local sy = math.max( -- 1557
		96 + safe.bottom, -- 1557
		math.min( -- 1557
			h - 110 - safe.top, -- 1557
			pt.y / scale + math.sin(self.time * 3) * 3 -- 1557
		) -- 1557
	) -- 1557
	local pulse = 0.65 + 0.35 * math.sin(self.time * 4) -- 1558
	fillRadialGlow( -- 1560
		uiGlow, -- 1560
		sx, -- 1560
		sy, -- 1560
		26, -- 1560
		26, -- 1560
		Color( -- 1560
			246, -- 1560
			208, -- 1560
			134, -- 1560
			math.floor(74 * pulse + 0.5) -- 1560
		), -- 1560
		Color(246, 208, 134, 0), -- 1560
		10 -- 1560
	) -- 1560
	drawBlossomDot( -- 1561
		uiInkDraw, -- 1561
		art, -- 1561
		"disc_glint", -- 1561
		sx, -- 1561
		sy, -- 1561
		10, -- 1561
		PALETTE.amberCore, -- 1561
		0.92 * pulse, -- 1561
		4 -- 1561
	) -- 1561
	local nearEnough = math.abs(px - target.wx) <= 95 -- 1563
	if nearEnough then -- 1564
		local rawTag = assistHintsEnabled and (getActiveTarget():adaptWorldKeyTag("E", inputMode, gamepadLayout) .. " 细看 · ") .. target.label or "细看 · " .. target.label -- 1565
		local tw = visualTextWidth(rawTag, 15) + 28 -- 1568
		drawSilkVeil( -- 1569
			uiDraw, -- 1569
			art, -- 1569
			"disc_tag_veil", -- 1569
			sx, -- 1569
			sy + 24, -- 1569
			tw, -- 1569
			24, -- 1569
			PALETTE.inkWash, -- 1569
			0.78, -- 1569
			1 -- 1569
		) -- 1569
		texts:put( -- 1570
			"xs", -- 1570
			rawTag, -- 1570
			sx, -- 1570
			sy + 24, -- 1570
			toColor(PALETTE.amberCore), -- 1570
			0.5, -- 1570
			0.5, -- 1570
			"Center", -- 1570
			0.6, -- 1570
			0.94, -- 1570
			0.08 -- 1570
		) -- 1570
	end -- 1570
end -- 1510
function NarrativeRenderer.prototype.drawDialogueStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, safe, cam, uiScale, worldPromptActive) -- 1580
	if uiScale == nil then -- 1592
		uiScale = 1 -- 1592
	end -- 1592
	if worldPromptActive == nil then -- 1593
		worldPromptActive = false -- 1593
	end -- 1593
	self.lastRenderMode = "none" -- 1595
	local cx = w * 0.5 -- 1596
	local touchLift = inputMode == "touch" and self.letterbox <= 0.4 and 22 or 0 -- 1597
	local cy = (self.letterbox > 0.4 and 46 or 54) + touchLift + safe.bottom * 0.5 -- 1598
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 1601
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 1602
		local capY = cy + 52 -- 1603
		drawSilkVeil( -- 1604
			uiDraw, -- 1604
			art, -- 1604
			"mute_sfx_veil", -- 1604
			cx, -- 1604
			capY, -- 1604
			172, -- 1604
			26, -- 1604
			PALETTE.inkWarm, -- 1604
			0.76 * capAlpha, -- 1604
			0 -- 1604
		) -- 1604
		texts:put( -- 1605
			"xs", -- 1605
			self.muteCaption, -- 1605
			cx, -- 1605
			capY, -- 1605
			toColor(PALETTE.amberCore), -- 1605
			0.5, -- 1605
			0.5, -- 1605
			"Center", -- 1605
			1.4, -- 1605
			0.94 * capAlpha, -- 1605
			0.08 -- 1605
		) -- 1605
	end -- 1605
	if p.room.key == "gate" and p.phase == "gate-count" then -- 1608
		local done = p.countTick >= GATE_COUNT_END -- 1609
		self.lastRenderMode = "cinematic" -- 1610
		____exports.drawCinematicDialoguePanel( -- 1611
			uiDraw, -- 1611
			uiInkDraw, -- 1611
			uiGlow, -- 1611
			art, -- 1611
			texts, -- 1611
			{ -- 1611
				speaker = done and "xiaoman" or "narrator", -- 1612
				who = done and "小满" or "", -- 1613
				text = done and "……二十了。我往北去了。" or "铁门合拢了。她在门外安静地数着数，等里面的人出来……", -- 1614
				alpha = 0.98, -- 1615
				elapsed = 0.5, -- 1616
				cx = cx, -- 1617
				cy = cy, -- 1618
				maxW = w - 56 - safe.left - safe.right, -- 1619
				slotPrefix = "gate_cnt_dlg", -- 1620
				pulsePhase = self.time -- 1621
			} -- 1621
		) -- 1621
		return -- 1623
	end -- 1623
	if self.activeLine == nil then -- 1626
		return -- 1627
	end -- 1627
	local sp = speakerIdOf(self.activeLine) -- 1630
	local tier = dialogueTierOf(self.activeLine) -- 1631
	if tier == "bark" and cam ~= nil then -- 1634
		local anchor = self:resolveSpeakerAnchor(p, sp) -- 1635
		if anchor ~= nil then -- 1636
			self:drawBarkBubble( -- 1637
				uiDraw, -- 1638
				uiInkDraw, -- 1639
				uiGlow, -- 1640
				art, -- 1641
				texts, -- 1642
				self.activeLine, -- 1643
				anchor, -- 1644
				cam, -- 1645
				uiScale, -- 1646
				w, -- 1647
				h, -- 1648
				safe, -- 1649
				worldPromptActive -- 1650
			) -- 1650
			return -- 1652
		end -- 1652
	end -- 1652
	self.lastRenderMode = "cinematic" -- 1657
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1658
	____exports.drawCinematicDialoguePanel( -- 1659
		uiDraw, -- 1659
		uiInkDraw, -- 1659
		uiGlow, -- 1659
		art, -- 1659
		texts, -- 1659
		{ -- 1659
			speaker = sp, -- 1660
			who = self.activeLine.who, -- 1661
			text = self.activeLine.text, -- 1662
			urgent = self.activeLine.urgent == true, -- 1663
			alpha = fadeOut, -- 1664
			elapsed = self.activeLineElapsed, -- 1665
			cx = cx, -- 1666
			cy = cy, -- 1667
			maxW = w - 56 - safe.left - safe.right, -- 1668
			slotPrefix = "main_dlg", -- 1669
			pulsePhase = self.time -- 1670
		} -- 1670
	) -- 1670
end -- 1580
function NarrativeRenderer.prototype.resolveGuideWithFlash(self, p, assistHintsEnabled, precomputed) -- 1675
	local base = precomputed or resolveObjectiveGuide(p, assistHintsEnabled) -- 1680
	if p.room.key == "tutorial" then -- 1681
		return base -- 1682
	end -- 1682
	if p.flash ~= "" and p.flashT > 0 and not self:isCombatNoiseFlash(p.flash) then -- 1684
		if not assistHintsEnabled then -- 1685
			local cleanFlash = self:stripKeyHintClause(p.flash) -- 1686
			if cleanFlash ~= "" then -- 1687
				local isDanger = (string.find(cleanFlash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "追", nil, true) or 0) - 1 >= 0 -- 1688
				local cue = isDanger and "危" or ((p.room.key == "tower" or p.room.key == "prologue") and "" or (p.childMode and "潜" or "")) -- 1689
				return __TS__ObjectAssign({}, base, {cue = cue, headline = cleanFlash, urgent = isDanger}) -- 1690
			end -- 1690
		elseif not base.urgent then -- 1692
			local isDanger = (string.find(p.flash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "追", nil, true) or 0) - 1 >= 0 -- 1693
			if isDanger or (string.find(p.flash, "受惊", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "缺料", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "改制", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "退回", nil, true) or 0) - 1 >= 0 then -- 1694
				return __TS__ObjectAssign({}, base, {cue = isDanger and "危" or base.cue, headline = p.flash, urgent = isDanger}) -- 1695
			end -- 1695
		end -- 1695
	end -- 1695
	return base -- 1699
end -- 1675
function NarrativeRenderer.prototype.composeGuidanceLine(self, p, assistHintsEnabled) -- 1703
	local g = self:resolveGuideWithFlash(p, assistHintsEnabled) -- 1704
	return {cue = g.cue, text = g.headline, urgent = g.urgent} -- 1705
end -- 1703
function NarrativeRenderer.prototype.composeNarrativeLine(self, p, assistHintsEnabled) -- 1709
	if self.activeLine ~= nil then -- 1710
		local spoken = self.activeLine.who ~= "" and ((self.activeLine.who .. "：「") .. self.activeLine.text) .. "」" or self.activeLine.text -- 1711
		local cue = self.activeLine.who == "周戍" and "兄" or (self.activeLine.who == "小满" and "妹" or "") -- 1714
		return {cue = cue, text = spoken, urgent = self.activeLine.urgent == true} -- 1716
	end -- 1716
	return self:composeGuidanceLine(p, assistHintsEnabled) -- 1718
end -- 1709
function NarrativeRenderer.prototype.drawGateCountOverlay(self, uiDraw, uiInkDraw, art, texts, p, w, h) -- 1721
	local frac = math.min(1, p.countTick / GATE_COUNT_END) -- 1730
	local countNum = gateCountAtTick(p.countTick) -- 1731
	uiDraw:drawRect( -- 1732
		Rect(0, 0, w, h), -- 1732
		Color( -- 1732
			7, -- 1732
			9, -- 1732
			15, -- 1732
			math.floor(78 + frac * 116 + 0.5) -- 1732
		) -- 1732
	) -- 1732
	local cy = h * 0.56 -- 1734
	art:tryPlace( -- 1735
		"ink_petal_mist", -- 1735
		"gate_count_mist", -- 1735
		w * 0.5, -- 1735
		cy, -- 1735
		290, -- 1735
		220, -- 1735
		{ -- 1735
			color = toColor(PALETTE.inkMist), -- 1736
			opacity = 0.34 + frac * 0.2, -- 1736
			layer = 0 -- 1736
		} -- 1736
	) -- 1736
	drawMistCurve( -- 1738
		art, -- 1738
		"gate_count_wisp", -- 1738
		w * 0.5, -- 1738
		cy - 8, -- 1738
		420, -- 1738
		76, -- 1738
		PALETTE.jadeMist, -- 1738
		0.22, -- 1738
		0 -- 1738
	) -- 1738
	local numZh = toChineseUpper(countNum) -- 1740
	texts:put( -- 1741
		"title", -- 1741
		numZh, -- 1741
		w * 0.5, -- 1741
		cy + 8, -- 1741
		toColor(PALETTE.textBright), -- 1741
		0.5, -- 1741
		0.5, -- 1741
		"Center", -- 1741
		12, -- 1741
		0.42 + frac * 0.56, -- 1741
		0.1 -- 1741
	) -- 1741
	drawHairline( -- 1742
		uiInkDraw, -- 1742
		art, -- 1742
		"gate_count_div", -- 1742
		w * 0.5, -- 1742
		cy - 34, -- 1742
		240, -- 1742
		PALETTE.silkDim, -- 1742
		0.62, -- 1742
		true, -- 1742
		2 -- 1742
	) -- 1742
	texts:put( -- 1743
		"sm", -- 1743
		"城外静候 · 默数至二十", -- 1743
		w * 0.5, -- 1743
		cy - 58, -- 1743
		toColor(PALETTE.textMid), -- 1743
		0.5, -- 1743
		0.5, -- 1743
		"Center", -- 1743
		3.4, -- 1743
		0.84, -- 1743
		0.08 -- 1743
	) -- 1743
end -- 1721
function NarrativeRenderer.prototype.drawTowerRegistryCard(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout) -- 1753
	local cardW = 588 -- 1766
	local cardH = 382 -- 1767
	local cx = (w - cardW) * 0.5 -- 1768
	local cy = (h - cardH) * 0.5 + 10 -- 1769
	local midX = w * 0.5 -- 1770
	local midY = cy + cardH * 0.5 -- 1771
	uiDraw:drawRect( -- 1774
		Rect(0, 0, w, h), -- 1774
		Color(7, 9, 15, 174) -- 1774
	) -- 1774
	art:tryPlace( -- 1775
		"ink_frame_mask", -- 1775
		"reg_shadow", -- 1775
		midX, -- 1775
		midY - 6, -- 1775
		cardW + 58, -- 1775
		cardH + 50, -- 1775
		{ -- 1775
			color = toColor(PALETTE.voidDark), -- 1776
			opacity = 0.82, -- 1776
			layer = -1 -- 1776
		} -- 1776
	) -- 1776
	if not art:tryPlace( -- 1780
		"ink_song_paper", -- 1780
		"registry_song_paper", -- 1780
		midX, -- 1780
		midY, -- 1780
		cardW, -- 1780
		cardH, -- 1780
		{opacity = 0.98, layer = 1} -- 1780
	) then -- 1780
		uiDraw:drawRect( -- 1781
			Rect(cx, cy, cardW, cardH), -- 1781
			toColor(PALETTE.xuanPaper, 246), -- 1781
			1, -- 1781
			toColor(PALETTE.silkDim, 180) -- 1781
		) -- 1781
	end -- 1781
	fillRadialGlow( -- 1783
		uiGlow, -- 1783
		midX, -- 1783
		midY + 46, -- 1783
		240, -- 1783
		130, -- 1783
		Color(235, 224, 202, 14), -- 1783
		Color(235, 224, 202, 0), -- 1783
		14 -- 1783
	) -- 1783
	local padX = 46 -- 1786
	local padY = 36 -- 1787
	local inX = cx + padX -- 1788
	local inY = cy + padY -- 1789
	local inW = cardW - padX * 2 -- 1790
	local inH = cardH - padY * 2 -- 1791
	local redSilk = toColor(PALETTE.rouge, 118) -- 1792
	local redSilkFaint = toColor(PALETTE.rouge, 64) -- 1793
	uiInkDraw:drawRect( -- 1795
		Rect(inX, inY, inW, inH), -- 1795
		Color(0, 0, 0, 0), -- 1795
		0.9, -- 1795
		redSilk -- 1795
	) -- 1795
	uiInkDraw:drawRect( -- 1796
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 1796
		Color(0, 0, 0, 0), -- 1796
		0.55, -- 1796
		redSilkFaint -- 1796
	) -- 1796
	local headY = inY + inH - 28 -- 1799
	texts:put( -- 1800
		"md", -- 1800
		"北塔入塔登记簿 · 末页", -- 1800
		inX + 20, -- 1800
		headY, -- 1800
		toColor(PALETTE.xuanInk), -- 1800
		0, -- 1800
		0.5, -- 1800
		"Left", -- 1800
		2.4, -- 1800
		0.94, -- 1800
		0 -- 1800
	) -- 1800
	texts:put( -- 1801
		"xs", -- 1801
		"守望行记", -- 1801
		inX + inW - 20, -- 1801
		headY, -- 1801
		toColor(PALETTE.xuanInkSub), -- 1801
		1, -- 1801
		0.5, -- 1801
		"Right", -- 1801
		2, -- 1801
		0.78, -- 1801
		0 -- 1801
	) -- 1801
	uiInkDraw:drawSegment( -- 1802
		Vec2(inX + 14, headY - 22), -- 1802
		Vec2(inX + inW - 14, headY - 22), -- 1802
		0.85, -- 1802
		redSilk -- 1802
	) -- 1802
	local reunion = #p.endingLines >= 2 and p.endingLines[2] ~= "" or p.storyRoute == "soldier" -- 1805
	local row1Y = headY - 56 -- 1806
	texts:put( -- 1807
		"sm", -- 1807
		"肆拾壹   小满 · 持黄铜指南针与纸条 · 已入塔", -- 1807
		inX + 20, -- 1807
		row1Y, -- 1807
		toColor(PALETTE.xuanInk), -- 1807
		0, -- 1807
		0.5, -- 1807
		"Left", -- 1807
		0.8, -- 1807
		0.94, -- 1807
		0 -- 1807
	) -- 1807
	texts:put( -- 1808
		"xs", -- 1809
		reunion and "附注：兄妹并肩抵塔；怀铜针、手书一纸。" or (("附注：" .. NEEDLE_NOTE_LINES[1]) .. " —— ") .. NEEDLE_NOTE_LINES[2], -- 1810
		inX + 20, -- 1811
		row1Y - 28, -- 1812
		toColor(PALETTE.xuanInkSub), -- 1813
		0, -- 1814
		0.5, -- 1815
		"Left", -- 1816
		0.6, -- 1817
		0.88, -- 1818
		0 -- 1819
	) -- 1819
	uiInkDraw:drawSegment( -- 1821
		Vec2(inX + 16, row1Y - 48), -- 1821
		Vec2(inX + inW - 16, row1Y - 48), -- 1821
		0.65, -- 1821
		redSilkFaint -- 1821
	) -- 1821
	local blankY = row1Y - 80 -- 1824
	local pulse = 0.66 + 0.34 * math.sin(self.time * 2.2) -- 1825
	if reunion then -- 1826
		texts:put( -- 1827
			"sm", -- 1827
			"肆拾贰   周戍 · 兄妹同行 · 已入塔", -- 1827
			inX + 20, -- 1827
			blankY, -- 1827
			toColor(PALETTE.xuanInk), -- 1827
			0, -- 1827
			0.5, -- 1827
			"Left", -- 1827
			0.8, -- 1827
			0.94, -- 1827
			0 -- 1827
		) -- 1827
		texts:put( -- 1828
			"xs", -- 1828
			"附注：门内断后脱身，同抵北塔值夜室。", -- 1828
			inX + 20, -- 1828
			blankY - 26, -- 1828
			toColor(PALETTE.xuanInkSub), -- 1828
			0, -- 1828
			0.5, -- 1828
			"Left", -- 1828
			0.6, -- 1828
			0.86, -- 1828
			0 -- 1828
		) -- 1828
	else -- 1828
		texts:put( -- 1830
			"sm", -- 1830
			"肆拾贰", -- 1830
			inX + 20, -- 1830
			blankY, -- 1830
			toColor(PALETTE.rouge), -- 1830
			0, -- 1830
			0.5, -- 1830
			"Left", -- 1830
			1, -- 1830
			0.92, -- 1830
			0 -- 1830
		) -- 1830
		uiInkDraw:drawSegment( -- 1831
			Vec2(inX + 94, blankY - 7), -- 1831
			Vec2(inX + inW - 116, blankY - 7), -- 1831
			0.95, -- 1831
			toColor(PALETTE.xuanInkSub, 155 * pulse) -- 1831
		) -- 1831
		texts:put( -- 1832
			"xs", -- 1832
			"（空行留待）", -- 1832
			inX + inW - 104, -- 1832
			blankY, -- 1832
			toColor(PALETTE.xuanInkSub), -- 1832
			0, -- 1832
			0.5, -- 1832
			"Left", -- 1832
			1, -- 1832
			0.82 * pulse, -- 1832
			0 -- 1832
		) -- 1832
	end -- 1832
	if p.phase == "tower-end" then -- 1836
		local signY = inY + 46 -- 1837
		texts:put( -- 1838
			"banner", -- 1838
			"向西守望", -- 1838
			midX - 18, -- 1838
			signY, -- 1838
			toColor(PALETTE.xuanInk), -- 1838
			0.5, -- 1838
			0.5, -- 1838
			"Center", -- 1838
			6.5, -- 1838
			0.92, -- 1838
			0 -- 1838
		) -- 1838
		drawLoneSeal( -- 1839
			uiInkDraw, -- 1839
			art, -- 1839
			texts, -- 1839
			"reg_lone_seal", -- 1839
			midX + 86, -- 1839
			signY, -- 1839
			22, -- 1839
			42, -- 1839
			"守", -- 1839
			"望", -- 1839
			PALETTE.sealRed, -- 1839
			PALETTE.sealText, -- 1839
			0.92, -- 1839
			4 -- 1839
		) -- 1839
		drawSilkVeil( -- 1841
			uiDraw, -- 1841
			art, -- 1841
			"reg_hint_veil", -- 1841
			midX, -- 1841
			cy - 28, -- 1841
			390, -- 1841
			32, -- 1841
			PALETTE.inkWash, -- 1841
			0.72, -- 1841
			0 -- 1841
		) -- 1841
		local rawEndHint = assistHintsEnabled and (inputMode == "kbm" and "按 E / 左键继续     ·     Esc 暂歇" or "按 E 再次启程     ·     Esc 暂歇") or "Esc 暂歇" -- 1842
		local endHint = getActiveTarget():adaptHintSentence(rawEndHint, inputMode, gamepadLayout) -- 1845
		texts:put( -- 1846
			"xs", -- 1846
			endHint, -- 1846
			midX, -- 1846
			cy - 28, -- 1846
			toColor(PALETTE.textMid), -- 1846
			0.5, -- 1846
			0.5, -- 1846
			"Center", -- 1846
			1.6, -- 1846
			0.92, -- 1846
			0.08 -- 1846
		) -- 1846
	end -- 1846
end -- 1753
function NarrativeRenderer.prototype.drawAreaBanner(self, uiDraw, uiInkDraw, art, texts, roomKey, w, h) -- 1850
	local theme = themeOf(roomKey) -- 1859
	local t = self.bannerT / self.bannerMax -- 1860
	local alpha = 1 -- 1861
	if t > 0.82 then -- 1862
		alpha = (1 - t) / 0.18 -- 1863
	elseif t < 0.28 then -- 1864
		alpha = t / 0.28 -- 1865
	end -- 1865
	local cx = w * 0.5 -- 1867
	local cy = h * 0.77 -- 1868
	local spread = math.min(1, alpha * 1.15) -- 1869
	drawSilkVeil( -- 1872
		uiDraw, -- 1872
		art, -- 1872
		"banner_veil", -- 1872
		cx, -- 1872
		cy - 2, -- 1872
		480 * spread + 100, -- 1872
		92, -- 1872
		PALETTE.inkWash, -- 1872
		0.76 * alpha, -- 1872
		-1 -- 1872
	) -- 1872
	drawMistCurve( -- 1873
		art, -- 1873
		"banner_mist", -- 1873
		cx, -- 1873
		cy + 4, -- 1873
		460 * spread, -- 1873
		72, -- 1873
		theme.accent, -- 1873
		0.28 * alpha, -- 1873
		0 -- 1873
	) -- 1873
	drawHairline( -- 1874
		uiInkDraw, -- 1874
		art, -- 1874
		"banner_line", -- 1874
		cx, -- 1874
		cy - 16, -- 1874
		320 * spread, -- 1874
		PALETTE.silkLine, -- 1874
		0.64 * alpha, -- 1874
		false, -- 1874
		2 -- 1874
	) -- 1874
	local sep = " · " -- 1877
	local idx = (string.find(theme.titleZh, sep, nil, true) or 0) - 1 -- 1878
	local dotCol = roomKey == "gate" and PALETTE.rouge or PALETTE.silkLine -- 1879
	if theme.backdropKey ~= nil then -- 1880
		texts:put( -- 1881
			"lg", -- 1881
			theme.titleZh, -- 1881
			cx, -- 1881
			cy + 14, -- 1881
			toColor(PALETTE.textBright), -- 1881
			0.5, -- 1882
			0.5, -- 1882
			"Center", -- 1882
			1, -- 1882
			alpha, -- 1882
			0.1 -- 1882
		) -- 1882
	elseif idx > 0 then -- 1883
		local leftPart = __TS__StringSlice(theme.titleZh, 0, idx) -- 1884
		local rightPart = __TS__StringSlice(theme.titleZh, idx + #sep) -- 1885
		local lw = visualTextWidth(leftPart, 42) -- 1886
		local rw = visualTextWidth(rightPart, 42) -- 1887
		local dotGap = 28 -- 1888
		local totalW = lw + rw + dotGap -- 1889
		local leftEdge = cx - totalW * 0.5 -- 1890
		local dotX = leftEdge + lw + dotGap * 0.5 -- 1891
		texts:put( -- 1893
			"banner", -- 1893
			leftPart, -- 1893
			leftEdge, -- 1893
			cy + 14, -- 1893
			toColor(PALETTE.textBright), -- 1893
			0, -- 1893
			0.5, -- 1893
			"Left", -- 1893
			2, -- 1893
			alpha, -- 1893
			0.1 -- 1893
		) -- 1893
		drawBlossomDot( -- 1894
			uiInkDraw, -- 1894
			art, -- 1894
			"banner_mid_dot", -- 1894
			dotX, -- 1894
			cy + 12, -- 1894
			11, -- 1894
			dotCol, -- 1894
			0.92 * alpha, -- 1894
			4 -- 1894
		) -- 1894
		texts:put( -- 1895
			"banner", -- 1895
			rightPart, -- 1895
			dotX + dotGap * 0.5, -- 1895
			cy + 14, -- 1895
			toColor(PALETTE.textBright), -- 1895
			0, -- 1895
			0.5, -- 1895
			"Left", -- 1895
			2, -- 1895
			alpha, -- 1895
			0.1 -- 1895
		) -- 1895
	else -- 1895
		texts:put( -- 1897
			"banner", -- 1897
			theme.titleZh, -- 1897
			cx, -- 1897
			cy + 14, -- 1897
			toColor(PALETTE.textBright), -- 1897
			0.5, -- 1897
			0.5, -- 1897
			"Center", -- 1897
			3, -- 1897
			alpha, -- 1897
			0.1 -- 1897
		) -- 1897
	end -- 1897
	texts:put( -- 1899
		"xs", -- 1899
		(theme.actCode .. "  ·  ") .. theme.volumeTagZh, -- 1899
		cx, -- 1899
		cy - 34, -- 1899
		toColor(PALETTE.textMid), -- 1899
		0.5, -- 1899
		0.5, -- 1899
		"Center", -- 1899
		2.2, -- 1899
		0.82 * alpha, -- 1899
		0.08 -- 1899
	) -- 1899
end -- 1850
return ____exports -- 1850
