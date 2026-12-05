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
		return false -- 414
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
	return true -- 432
end -- 412
function NarrativeRenderer.prototype.showMuteCaption(self, key, duration) -- 435
	if duration == nil then -- 435
		duration = 1.9 -- 435
	end -- 435
	local txt = MUTE_SFX_CAPTIONS[key] -- 436
	if txt ~= nil and txt ~= "" then -- 437
		self.muteCaption = txt -- 438
		self.muteCaptionT = duration -- 439
	end -- 439
end -- 435
function NarrativeRenderer.prototype.stepScriptedBeats(self, p, events, interactPressed, audio) -- 443
	if interactPressed == nil then -- 443
		interactPressed = false -- 443
	end -- 443
	local key = p.room.key -- 444
	local ox = p.ox -- 445
	local px = p.player.x -- 446
	if events ~= nil then -- 449
		if events.knockPulse then -- 450
			self:showMuteCaption("knockTwo", 1.8) -- 451
		end -- 451
		if events.cartJustDocked then -- 453
			self:showMuteCaption("cartDock", 2) -- 454
		end -- 454
		if events.bottleLanded then -- 456
			local isBasin = (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 -- 457
			self:showMuteCaption(isBasin and "basinRing" or "brickClink", 2) -- 458
		end -- 458
		local ei = 0 -- 460
		do -- 460
			ei = 0 -- 461
			while ei < #events.rawEvents do -- 461
				local ev = events.rawEvents[ei + 1] -- 462
				if ev.name == "storyBeat" and ev.data.beat == "tower_door" then -- 463
					self:showMuteCaption("knockReply", 2) -- 464
				end -- 464
				ei = ei + 1 -- 461
			end -- 461
		end -- 461
	end -- 461
	if p.flash ~= "" and p.flash ~= self.lastFlashSeen then -- 468
		self.lastFlashSeen = p.flash -- 469
		if (string.find(p.flash, "枯枝", nil, true) or 0) - 1 >= 0 then -- 470
			self:showMuteCaption("twigSnap", 1.8) -- 471
		elseif (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 then -- 472
			self:showMuteCaption("basinRing", 1.8) -- 473
		elseif (string.find(p.flash, "砖", nil, true) or 0) - 1 >= 0 and key == "village" then -- 474
			self:showMuteCaption("brickClink", 1.8) -- 475
		end -- 475
	end -- 475
	local calmingNow = p.escort.state == "calming" -- 480
	if calmingNow and not self.lastEscortCalming then -- 481
		self:showMuteCaption("knockTwo", 2) -- 482
		self.triggeredBeats.calming_d04 = false -- 483
		self:triggerOnce("calming_d04", {"D04"}, true) -- 484
	end -- 484
	self.lastEscortCalming = calmingNow -- 486
	if key == "prologue" then -- 489
		if p.phase == "prologue-wake" then -- 490
			if p.introTick < 120 then -- 491
				self:triggerOnce("p0_wake_father", {"D30"}, true) -- 492
			else -- 492
				self:triggerOnce("p0_wake_mother", {"D31"}, true) -- 494
			end -- 494
		elseif p.phase == "prologue-shadow" then -- 496
			if p.introTick < 90 then -- 497
				self:triggerOnce("p0_shadow_call", {"D32"}, true) -- 498
			else -- 498
				self:triggerOnce("p0_shadow_raider", {"D33"}, true) -- 500
			end -- 500
		elseif p.phase == "prologue-escape" then -- 502
			self:triggerOnce("p0_shadow_raider", {"D33"}) -- 503
			self:triggerOnce("p0_escape_cry", {"D34"}) -- 504
		elseif p.phase == "prologue-hide" then -- 505
			self.queuedLines = {} -- 507
			if self.activeLine ~= nil and self.activeLine.id ~= "D34" then -- 508
				self:setActiveLine(nil) -- 509
			elseif self.activeLine ~= nil and self.activeLineT > 0.65 then -- 510
				self.activeLineT = 0.65 -- 511
			end -- 511
		elseif p.phase == "prologue-wait" then -- 513
			self:triggerOnce("p1_call", {"D35", "D36"}, true) -- 514
		elseif p.phase == "prologue-give" then -- 515
			self:triggerOnce("p2_give", {"D01", "D02", "D03"}, true) -- 517
		elseif p.phase == "prologue-follow" then -- 518
			if interactPressed and px >= ox + 420 and px <= ox + 560 and math.abs(p.player.y) < 20 then -- 520
				self:triggerOnce("p3_well", {"D21", "D22"}, true) -- 521
			end -- 521
			if interactPressed and px <= ox + 175 and math.abs(p.player.y) < 20 then -- 524
				if self:triggerOnce("opt_pinwheel", {"OPT_PINWHEEL"}, true) then -- 525
					if audio ~= nil then -- 526
						audio:playDiscoveryCue( -- 526
							"opt_pinwheel", -- 526
							"assets/audio/discover/opt_pinwheel.wav", -- 526
							0.82, -- 526
							audio:panForWorldX(px) -- 526
						) -- 526
					end -- 526
				end -- 526
			end -- 526
		end -- 526
		return -- 530
	end -- 530
	if key == "s1-crossroad" then -- 533
		if px < ox + 260 then -- 534
			self:triggerOnce("s1_standoff", {"D23", "D24"}) -- 535
		elseif px >= ox + 380 and self.activeLine ~= nil and self.activeLine.id == "D23" then -- 536
			self:setActiveLine(nil) -- 538
			self.queuedLines = {} -- 539
		end -- 539
		if px >= ox + 920 then -- 541
			self:triggerOnce("s1_after_fight", {"D40", "D41"}) -- 542
		end -- 542
		return -- 544
	end -- 544
	if key == "s2-drygoods" then -- 547
		local boardOpen = false -- 548
		local bi = 0 -- 549
		do -- 549
			bi = 0 -- 550
			while bi < #p.boxes do -- 550
				if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then -- 551
					boardOpen = true -- 552
					break -- 553
				end -- 553
				bi = bi + 1 -- 550
			end -- 550
		end -- 550
		if not boardOpen and px >= ox + 290 and px <= ox + 520 then -- 556
			self:triggerOnce("s2_hint_board", {"D05"}) -- 557
		end -- 557
		if boardOpen and not self.lastS2BoardOpen then -- 559
			self:showMuteCaption("boardDrop", 2) -- 560
			self:triggerOnce("s2_board_drop", {"D42"}, true) -- 561
		end -- 561
		if boardOpen and interactPressed and px >= ox + 470 and px <= ox + 640 and math.abs(p.player.y) < 20 then -- 564
			if self:triggerOnce("opt_shadowdisc", {"OPT_SHADOWDISC"}, true) then -- 565
				if audio ~= nil then -- 566
					audio:playDiscoveryCue( -- 566
						"opt_shadowdisc", -- 566
						"assets/audio/discover/opt_shadowdisc.wav", -- 566
						0.82, -- 566
						audio:panForWorldX(px) -- 566
					) -- 566
				end -- 566
			end -- 566
		end -- 566
		if interactPressed and px >= ox + 1280 and px <= ox + 1440 and math.abs(p.player.y) < 20 then -- 570
			if self:triggerOnce("opt_needlebox", {"OPT_NEEDLEBOX"}, true) then -- 571
				if audio ~= nil then -- 572
					audio:playDiscoveryCue( -- 572
						"opt_needlebox", -- 572
						"assets/audio/discover/opt_needlebox.wav", -- 572
						0.84, -- 572
						audio:panForWorldX(px) -- 572
					) -- 572
				end -- 572
			end -- 572
		end -- 572
		self.lastS2BoardOpen = boardOpen -- 575
		return -- 576
	end -- 576
	if key == "s3-archway" then -- 579
		if px >= ox + 660 and p.partner.alive and math.abs(p.partner.x - px) <= 150 then -- 580
			self:triggerOnce("s3_rejoin", {"D06"}) -- 581
		end -- 581
		return -- 583
	end -- 583
	if key == "c1-yard" then -- 586
		if px >= ox + 220 and px <= ox + 640 then -- 587
			self:triggerOnce("c1_enter", {"C1A", "C1B"}) -- 588
		end -- 588
		local latchRaised = p.run.c1Latch == true -- 590
		if latchRaised and not self.lastC1LatchRaised then -- 591
			self:showMuteCaption("latchOpen", 2) -- 592
			self:triggerOnce("c1_latch", {"C1C"}, true) -- 593
		end -- 593
		self.lastC1LatchRaised = latchRaised -- 595
		return -- 596
	end -- 596
	if key == "c2-granary" then -- 599
		if not p.cartDocked and px >= ox + 260 then -- 600
			self:triggerOnce("c2_groove", {"D07", "D43"}) -- 601
		end -- 601
		if p.cartDocked and not self.lastCartDocked then -- 603
			self:showMuteCaption("latchOpen", 2) -- 604
			self:triggerOnce("c2_docked", {"D08"}, true) -- 605
		end -- 605
		self.lastCartDocked = p.cartDocked -- 607
		return -- 608
	end -- 608
	if key == "gate" then -- 611
		if p.phase == "gate-idle" then -- 612
			self.gateHoldCleared = false -- 613
			self:triggerOnce("g1_winch", {"D59", "D60"}) -- 615
		elseif p.phase == "gate-hold" then -- 616
			if not self.gateHoldCleared then -- 618
				self.gateHoldCleared = true -- 619
				self:setActiveLine(nil) -- 620
				self.queuedLines = {} -- 621
			end -- 621
			if p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp then -- 623
				self:triggerOnce("g2_wound", {"GATE_WOUND"}, true) -- 624
			end -- 624
		elseif p.phase == "gate-send" then -- 626
			self:triggerOnce("g3_farewell", {"D10", "D45"}, true) -- 628
		elseif p.phase == "gate-farewell" or p.phase == "gate-count" then -- 629
			if self.activeLine ~= nil then -- 631
				self:setActiveLine(nil) -- 632
				self.queuedLines = {} -- 633
			end -- 633
		elseif p.phase == "gate-wait" then -- 635
			self:triggerOnce("g4_reunion_call", {"D48", "D49"}, true) -- 636
		elseif p.phase == "gate-hand" then -- 637
			if self.activeLine ~= nil then -- 638
				self:setActiveLine(nil) -- 639
				self.queuedLines = {} -- 640
			end -- 640
		end -- 640
		return -- 643
	end -- 643
	if key == "gatepath" then -- 646
		self:triggerOnce("g06_north", {"G06A", "G06B"}) -- 647
		local carryingNow = p.phase == "gatepath-carry" or p.carryOn -- 648
		if carryingNow and not self.lastGatepathCarry then -- 649
			self:triggerOnce("g06_carry", {"G06C", "D51", "D52"}, true) -- 650
		end -- 650
		self.lastGatepathCarry = carryingNow -- 652
		return -- 653
	end -- 653
	if key == "escort1" then -- 657
		if px >= ox + 170 and px <= ox + 460 then -- 658
			self:triggerOnce("e1_start", {"E1A", "E1B"}) -- 659
		end -- 659
		return -- 661
	end -- 661
	if key == "escort2" then -- 664
		if px >= ox + 220 and px <= ox + 520 then -- 665
			self:triggerOnce("e2_granary", {"E2A", "E2B"}) -- 666
		end -- 666
		return -- 668
	end -- 668
	if key == "escort3" then -- 671
		if px >= ox + 440 and px <= ox + 710 then -- 672
			self:triggerOnce("e3_bench_rest", {"E3A", "E3B"}) -- 673
		end -- 673
		if events ~= nil and events.benchCrafted then -- 675
			local lineId = p.run.story.craftedWeapon == "lantern_gun" and "E3C_LANTERN" or "E3C" -- 676
			self:triggerOnce("e3_bench_crafted", {lineId}, true) -- 677
		end -- 677
		return -- 679
	end -- 679
	if key == "escort4" then -- 682
		if px >= ox + 190 and px <= ox + 460 then -- 683
			self:triggerOnce("e4_cliff", {"E4A", "E4B"}) -- 684
		end -- 684
		return -- 686
	end -- 686
	if key == "escort5" then -- 689
		if px >= ox + 180 and px <= ox + 420 then -- 690
			self:triggerOnce("e5_dawn", {"E5A", "E5B"}) -- 691
		end -- 691
		return -- 693
	end -- 693
	if key == "outside" then -- 696
		if px >= ox + 760 and px <= ox + 1020 then -- 698
			self:triggerOnce("o3_salt_wind", {"O3_WIND"}) -- 699
		end -- 699
		if interactPressed and px >= ox + 830 and px <= ox + 950 and math.abs(p.player.y) < 20 then -- 701
			if self:triggerOnce("opt_shell", {"OPT_SHELL"}, true) then -- 702
				if audio ~= nil then -- 703
					audio:playDiscoveryCue( -- 703
						"opt_shell", -- 703
						"assets/audio/discover/opt_shell_chime.wav", -- 703
						0.86, -- 703
						audio:panForWorldX(px) -- 703
					) -- 703
				end -- 703
			end -- 703
		end -- 703
		return -- 706
	end -- 706
	if key == "village" then -- 709
		if not p.passed and px >= ox + 170 and px <= ox + 420 then -- 711
			self:triggerOnce("v1_scav_motives", {"V1_SCAV"}) -- 712
		end -- 712
		if p.passed and px >= ox + 550 and px <= ox + 690 then -- 715
			self:triggerOnce("v3_grate_ask", {"D27"}) -- 716
			if interactPressed and self.triggeredBeats.v3_grate_ask then -- 717
				self:triggerOnce("v3_grate_reply", {"D28", "D29"}, true) -- 718
			end -- 718
		end -- 718
		return -- 721
	end -- 721
	if key == "forest" then -- 724
		local waterBeat = events ~= nil and __TS__ArraySome( -- 726
			events.storyBeats, -- 726
			function(____, b) return b.beat == "water_lantern" end -- 726
		) -- 726
		if waterBeat or px >= ox + 1190 then -- 727
			self:triggerOnce("f4_creek_lamp", {"F4_CREEK"}) -- 728
		end -- 728
		if interactPressed and px >= ox + 300 and px <= ox + 400 and p.player.crouch then -- 730
			if self:triggerOnce("opt_hollow", {"OPT_HOLLOW"}, true) then -- 731
				if audio ~= nil then -- 732
					audio:playDiscoveryCue( -- 732
						"opt_hollow", -- 732
						"assets/audio/discover/opt_hollow_leaves.wav", -- 732
						0.82, -- 732
						audio:panForWorldX(px) -- 732
					) -- 732
				end -- 732
			end -- 732
		end -- 732
		return -- 735
	end -- 735
	if key == "tower" then -- 738
		if p.phase == "tower-wait" and interactPressed and px >= ox + 300 and px <= ox + 385 then -- 740
			if self:triggerOnce("opt_lantern", {"OPT_LANTERN"}, true) then -- 741
				if audio ~= nil then -- 742
					audio:playDiscoveryCue( -- 742
						"opt_lantern", -- 742
						"assets/audio/discover/opt_lantern_steady.wav", -- 742
						0.84, -- 742
						audio:panForWorldX(px) -- 742
					) -- 742
				end -- 742
			end -- 742
		elseif p.phase == "tower-enter" then -- 744
			self:triggerOnce("t2_knock", {"D14", "D15"}, true) -- 746
		elseif p.phase == "tower-desk" then -- 747
			if p.storyRoute == "soldier" then -- 748
				self:triggerOnce("t3_soldier_talk", { -- 749
					"D53", -- 749
					"D54", -- 749
					"D16", -- 749
					"D17", -- 749
					"D63", -- 749
					"D64" -- 749
				}) -- 749
			else -- 749
				self:triggerOnce("t3_child_talk", { -- 751
					"D16", -- 751
					"D17", -- 751
					"D63", -- 751
					"D64", -- 751
					"D18", -- 751
					"D19" -- 751
				}) -- 751
			end -- 751
		elseif p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 then -- 753
			self:triggerOnce("t3_reunion_end", {"D55", "D56", "D65"}, true) -- 755
		end -- 755
	end -- 755
end -- 443
function NarrativeRenderer.prototype.speakerWorldX(self, p, line) -- 760
	local sp = speakerIdOf(line) -- 761
	if sp == "zhoushu" then -- 762
		if not p.childMode then -- 763
			return p.player.x -- 763
		end -- 763
		return p.partner.alive and p.partner.x or nil -- 764
	end -- 764
	if sp == "xiaoman" then -- 766
		if p.childMode then -- 767
			return p.player.x -- 767
		end -- 767
		if p.carryOn then -- 768
			return p.player.x -- 768
		end -- 768
		return p.partner.alive and p.partner.x or p.player.x -- 769
	end -- 769
	if sp == "raider" then -- 771
		local bestX -- 772
		local bestDist = 1000000000 -- 773
		local i = 0 -- 774
		do -- 774
			i = 0 -- 775
			while i < #p.enemies do -- 775
				local e = p.enemies[i + 1] -- 776
				if e.alive then -- 777
					local d = math.abs(e.x - p.player.x) -- 778
					if d < bestDist then -- 779
						bestDist = d -- 780
						bestX = e.x -- 781
					end -- 781
				end -- 781
				i = i + 1 -- 775
			end -- 775
		end -- 775
		return bestX -- 785
	end -- 785
	if sp == "scavenger" then -- 787
		return p.scavX > 0 and p.scavX or p.ox + 520 -- 788
	end -- 788
	if sp == "guard" then -- 790
		return p.ox + 600 -- 791
	end -- 791
	return nil -- 793
end -- 760
function NarrativeRenderer.prototype.update(self, dt, p, events, interactPressed, audio) -- 796
	if interactPressed == nil then -- 796
		interactPressed = false -- 796
	end -- 796
	self.time = self.time + dt -- 797
	if self.lastRoomKey ~= p.room.key then -- 798
		self:onEnterRoom(p.room.key) -- 799
	end -- 799
	if self.muteCaptionT > 0 then -- 801
		self.muteCaptionT = math.max(0, self.muteCaptionT - dt) -- 802
	end -- 802
	if self.activeLine ~= nil then -- 804
		self.activeLineElapsed = self.activeLineElapsed + dt -- 805
		self.activeLineT = self.activeLineT - dt -- 806
		if self.activeLineT <= 0 then -- 807
			local next = table.remove(self.queuedLines, 1) -- 808
			self:setActiveLine(next) -- 809
		end -- 809
	end -- 809
	self:stepScriptedBeats(p, events, interactPressed, audio) -- 812
	if audio ~= nil and self.activeLine ~= nil and self.activeLineSeq ~= self.lastCuedSeq then -- 815
		self.lastCuedSeq = self.activeLineSeq -- 816
		if self.activeLine.voiced ~= true then -- 817
			audio:playDialogueCue( -- 818
				speakerIdOf(self.activeLine), -- 819
				self:speakerWorldX(p, self.activeLine), -- 820
				self.activeLine.urgent == true -- 821
			) -- 821
		end -- 821
	end -- 821
	local wantCinema = p.room.key == "prologue" and p.phase == "prologue-give" or p.room.key == "gate" and (p.phase == "gate-farewell" or p.phase == "gate-count" or p.phase == "gate-wait" or p.phase == "gate-hand") or p.reloadOpen or (p.room.key == "tower" or p.room.key == "museum") and p.phase ~= "tower-wait" -- 826
	local target = wantCinema and 1 or 0 -- 831
	self.letterbox = self.letterbox + (target - self.letterbox) * math.min(1, dt * 4.5) -- 832
	if p.room.key == "tower" and p.phase ~= "tower-wait" then -- 835
		self.bannerT = 0 -- 836
	end -- 836
	if p.room.key == "prologue" then -- 838
		if self.lastProloguePhase == "prologue-give" and p.phase == "prologue-follow" then -- 839
			self.notePeekT = 2.8 -- 841
		end -- 841
		self.lastProloguePhase = p.phase -- 843
	end -- 843
	if self.notePeekT > 0 then -- 845
		self.notePeekT = math.max(0, self.notePeekT - dt) -- 846
	end -- 846
	if self.bannerT > 0 then -- 848
		self.bannerT = math.max(0, self.bannerT - dt) -- 849
	end -- 849
	if self.wipeT > 0 then -- 851
		self.wipeT = math.max(0, self.wipeT - dt * 2.4) -- 852
	end -- 852
	if self.guideChangeT > 0 then -- 854
		self.guideChangeT = math.max(0, self.guideChangeT - dt) -- 855
	end -- 855
	if self.roleSwitchT > 0 then -- 857
		self.roleSwitchT = math.max(0, self.roleSwitchT - dt) -- 858
	end -- 858
end -- 796
function NarrativeRenderer.prototype.draw(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, cam, uiScale, worldPromptActive, in3D, hasRouteTrackTop, precomputedGuide) -- 862
	if assistHintsEnabled == nil then -- 871
		assistHintsEnabled = true -- 871
	end -- 871
	if inputMode == nil then -- 872
		inputMode = "kbm" -- 872
	end -- 872
	if gamepadLayout == nil then -- 873
		gamepadLayout = "xbox" -- 873
	end -- 873
	if safe == nil then -- 874
		safe = ZERO_SAFE_INSETS -- 874
	end -- 874
	if uiScale == nil then -- 876
		uiScale = 1 -- 876
	end -- 876
	if worldPromptActive == nil then -- 877
		worldPromptActive = false -- 877
	end -- 877
	if in3D == nil then -- 878
		in3D = false -- 878
	end -- 878
	if hasRouteTrackTop == nil then -- 879
		hasRouteTrackTop = false -- 879
	end -- 879
	if self.letterbox > 0.01 then -- 883
		local barH = math.floor(70 * self.letterbox + 0.5) -- 884
		uiDraw:drawRect( -- 885
			Rect(0, h - barH, w, barH), -- 885
			Color(8, 10, 16, 242) -- 885
		) -- 885
		uiDraw:drawRect( -- 886
			Rect(0, 0, w, barH), -- 886
			Color(8, 10, 16, 242) -- 886
		) -- 886
		uiInkDraw:drawSegment( -- 887
			Vec2(0, h - barH), -- 887
			Vec2(w, h - barH), -- 887
			0.7, -- 887
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 887
		) -- 887
		uiInkDraw:drawSegment( -- 888
			Vec2(0, barH), -- 888
			Vec2(w, barH), -- 888
			0.7, -- 888
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 888
		) -- 888
	end -- 888
	if not in3D and p.room.key == "gate" and p.phase == "gate-count" then -- 892
		self:drawGateCountOverlay( -- 893
			uiDraw, -- 893
			uiInkDraw, -- 893
			art, -- 893
			texts, -- 893
			p, -- 893
			w, -- 893
			h -- 893
		) -- 893
	end -- 893
	local showRegistry = not in3D and p.room.key == "tower" and (p.phase == "tower-end" or p.phase == "tower-given" and p.phaseTick >= 120) -- 897
	if showRegistry then -- 898
		self:drawTowerRegistryCard( -- 899
			uiDraw, -- 899
			uiInkDraw, -- 899
			uiGlow, -- 899
			art, -- 899
			texts, -- 899
			p, -- 899
			w, -- 899
			h, -- 899
			assistHintsEnabled, -- 899
			inputMode, -- 899
			gamepadLayout -- 899
		) -- 899
	end -- 899
	if not p.paused and not showRegistry then -- 903
		if cam ~= nil and self.letterbox < 0.35 then -- 904
			self:drawDiscoveryMarkers( -- 905
				uiDraw, -- 905
				uiInkDraw, -- 905
				uiGlow, -- 905
				art, -- 905
				texts, -- 905
				p, -- 905
				cam, -- 905
				uiScale, -- 905
				assistHintsEnabled, -- 905
				inputMode, -- 905
				gamepadLayout, -- 905
				w, -- 905
				h, -- 905
				safe -- 905
			) -- 905
		end -- 905
		self:drawGuidanceStrip( -- 907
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
			gamepadLayout, -- 907
			safe, -- 907
			hasRouteTrackTop, -- 907
			precomputedGuide -- 907
		) -- 907
		self:drawDialogueStrip( -- 908
			uiDraw, -- 908
			uiInkDraw, -- 908
			uiGlow, -- 908
			art, -- 908
			texts, -- 908
			p, -- 908
			w, -- 908
			h, -- 908
			inputMode, -- 908
			safe, -- 908
			cam, -- 908
			uiScale, -- 908
			worldPromptActive -- 908
		) -- 908
		if self.notePeekT > 0 and p.room.key == "prologue" and p.phase == "prologue-follow" then -- 909
			self:drawNeedleNotePeek( -- 910
				uiDraw, -- 910
				uiInkDraw, -- 910
				art, -- 910
				texts, -- 910
				w, -- 910
				h, -- 910
				safe -- 910
			) -- 910
		end -- 910
	end -- 910
	if self.bannerT > 0 and not p.paused then -- 915
		self:drawAreaBanner( -- 916
			uiDraw, -- 916
			uiInkDraw, -- 916
			art, -- 916
			texts, -- 916
			p.room.key, -- 916
			w, -- 916
			h -- 916
		) -- 916
	end -- 916
	if self.wipeT > 0.01 then -- 920
		local k = math.min(1, self.wipeT * (in3D and 0.95 or 1.15)) -- 921
		local a = math.floor((in3D and 196 or 255) * k * k + 0.5) -- 922
		uiDraw:drawRect( -- 923
			Rect(0, 0, w, h), -- 923
			Color(9, 11, 17, a) -- 923
		) -- 923
		if not in3D then -- 924
			art:tryPlace( -- 925
				"ink_petal_mist", -- 925
				"wipe_mist", -- 925
				w * 0.5, -- 925
				h * 0.5, -- 925
				w * 0.65, -- 925
				h * 0.65, -- 925
				{ -- 925
					color = toColor(PALETTE.inkMist), -- 926
					opacity = 0.2 * self.wipeT, -- 926
					layer = 5 -- 926
				} -- 926
			) -- 926
		end -- 926
	end -- 926
end -- 862
function NarrativeRenderer.prototype.drawCutsceneDialogue(self, uiDraw, uiInkDraw, art, texts, p, w, h, safe, uiGlow) -- 937
	if safe == nil then -- 945
		safe = ZERO_SAFE_INSETS -- 945
	end -- 945
	if p.paused then -- 948
		return -- 949
	end -- 949
	local key = p.room.key -- 951
	local allowDialogue = key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide" and self.activeLine ~= nil and self.activeLine.id == "D34" or p.phase == "prologue-give") or key == "gate" and p.phase == "gate-wait" or key == "tower" and p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 -- 952
	local cx = w * 0.5 -- 962
	local cy = (key == "gate" and p.phase == "gate-wait" and 78 or 54) + safe.bottom * 0.5 -- 963
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 965
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 966
		local capY = cy + 52 -- 967
		drawSilkVeil( -- 968
			uiDraw, -- 968
			art, -- 968
			"cut_mute_veil", -- 968
			cx, -- 968
			capY, -- 968
			172, -- 968
			26, -- 968
			PALETTE.inkWarm, -- 968
			0.76 * capAlpha, -- 968
			0 -- 968
		) -- 968
		texts:put( -- 969
			"xs", -- 969
			self.muteCaption, -- 969
			cx, -- 969
			capY, -- 969
			toColor(PALETTE.amberCore), -- 969
			0.5, -- 969
			0.5, -- 969
			"Center", -- 969
			1.4, -- 969
			0.94 * capAlpha, -- 969
			0.08 -- 969
		) -- 969
	end -- 969
	if not allowDialogue or self.activeLine == nil then -- 972
		return -- 973
	end -- 973
	self.lastRenderMode = "cinematic" -- 975
	local sp = speakerIdOf(self.activeLine) -- 976
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 977
	____exports.drawCinematicDialoguePanel( -- 978
		uiDraw, -- 978
		uiInkDraw, -- 978
		uiGlow, -- 978
		art, -- 978
		texts, -- 978
		{ -- 978
			speaker = sp, -- 979
			who = self.activeLine.who, -- 980
			text = self.activeLine.text, -- 981
			urgent = self.activeLine.urgent == true, -- 982
			alpha = fadeOut, -- 983
			elapsed = self.activeLineElapsed, -- 984
			cx = cx, -- 985
			cy = cy, -- 986
			maxW = w - 56 - safe.left - safe.right, -- 987
			slotPrefix = "cut_dlg", -- 988
			pulsePhase = self.time -- 989
		} -- 989
	) -- 989
end -- 937
function NarrativeRenderer.prototype.isCombatNoiseFlash(self, fl) -- 994
	return fl == "命中" or fl == "打空" or fl == "翻滚" or fl == "翻滚结束" or (string.find(fl, "敌兵出现", nil, true) or 0) - 1 == 0 or (string.find(fl, "盾面挡下", nil, true) or 0) - 1 == 0 -- 995
end -- 994
function NarrativeRenderer.prototype.isKeyHintSegment(self, seg) -- 1003
	return (string.find(seg, "按 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "点 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Shift", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Ctrl", nil, true) or 0) - 1 >= 0 or (string.find(seg, "A/D", nil, true) or 0) - 1 >= 0 or (string.find(seg, "限时", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 再玩", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拉开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 敲", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 递", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 送", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 交", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拿", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 选", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 1", nil, true) or 0) - 1 >= 0 -- 1004
end -- 1003
function NarrativeRenderer.prototype.stripKeyHintClause(self, fl) -- 1026
	if not self:isKeyHintSegment(fl) then -- 1027
		return fl -- 1028
	end -- 1028
	local parts = __TS__StringSplit(fl, " · ") -- 1030
	if #parts <= 1 then -- 1031
		return "" -- 1032
	end -- 1032
	local kept = {} -- 1034
	local i = 0 -- 1035
	do -- 1035
		i = 0 -- 1036
		while i < #parts do -- 1036
			local seg = __TS__StringTrim(parts[i + 1]) -- 1037
			if seg ~= "" and not self:isKeyHintSegment(seg) then -- 1038
				kept[#kept + 1] = seg -- 1039
			end -- 1039
			i = i + 1 -- 1036
		end -- 1036
	end -- 1036
	return table.concat(kept, " · ") -- 1042
end -- 1026
function NarrativeRenderer.prototype.splitInlineKeySegments(self, text) -- 1045
	local out = {} -- 1046
	local cursor = 0 -- 1047
	while cursor < #text do -- 1048
		local lb = (string.find( -- 1049
			text, -- 1049
			"[", -- 1049
			math.max(cursor + 1, 1), -- 1049
			true -- 1049
		) or 0) - 1 -- 1049
		if lb < 0 then -- 1050
			out[#out + 1] = { -- 1051
				isKey = false, -- 1051
				value = __TS__StringSlice(text, cursor) -- 1051
			} -- 1051
			break -- 1052
		end -- 1052
		local rb = (string.find( -- 1054
			text, -- 1054
			"]", -- 1054
			math.max(lb + 1 + 1, 1), -- 1054
			true -- 1054
		) or 0) - 1 -- 1054
		if rb < 0 or rb - lb - 1 <= 0 or rb - lb - 1 > 16 then -- 1055
			out[#out + 1] = { -- 1056
				isKey = false, -- 1056
				value = __TS__StringSlice(text, cursor) -- 1056
			} -- 1056
			break -- 1057
		end -- 1057
		if lb > cursor then -- 1059
			out[#out + 1] = { -- 1060
				isKey = false, -- 1060
				value = __TS__StringSlice(text, cursor, lb) -- 1060
			} -- 1060
		end -- 1060
		out[#out + 1] = { -- 1062
			isKey = true, -- 1062
			value = __TS__StringSlice(text, lb + 1, rb) -- 1062
		} -- 1062
		cursor = rb + 1 -- 1063
	end -- 1063
	return out -- 1065
end -- 1045
function NarrativeRenderer.prototype.measureInlineSegments(self, segs, fontSize) -- 1068
	local total = 0 -- 1069
	local i = 0 -- 1070
	do -- 1070
		i = 0 -- 1071
		while i < #segs do -- 1071
			local seg = segs[i + 1] -- 1072
			if seg.isKey then -- 1073
				total = total + (math.max( -- 1074
					24, -- 1074
					visualTextWidth(seg.value, 14) + 14 -- 1074
				) + 6) -- 1074
			else -- 1074
				total = total + visualTextWidth(seg.value, fontSize) -- 1076
			end -- 1076
			i = i + 1 -- 1071
		end -- 1071
	end -- 1071
	return total -- 1079
end -- 1068
function NarrativeRenderer.prototype.drawInlineSegments(self, uiInkDraw, texts, segs, startX, cy, bucket, fontSize, accent, textCol, alpha, urgent) -- 1082
	local x = startX -- 1095
	local i = 0 -- 1096
	do -- 1096
		i = 0 -- 1097
		while i < #segs do -- 1097
			local seg = segs[i + 1] -- 1098
			if seg.isKey then -- 1099
				local kw = math.max( -- 1100
					24, -- 1100
					visualTextWidth(seg.value, 14) + 14 -- 1100
				) -- 1100
				drawSilkKeycap( -- 1101
					uiInkDraw, -- 1101
					texts, -- 1101
					x + 3, -- 1101
					cy - 10, -- 1101
					kw, -- 1101
					20, -- 1101
					seg.value, -- 1101
					accent, -- 1101
					alpha, -- 1101
					urgent -- 1101
				) -- 1101
				x = x + (kw + 6) -- 1102
			elseif seg.value ~= "" then -- 1103
				texts:put( -- 1104
					bucket, -- 1104
					seg.value, -- 1104
					x, -- 1104
					cy, -- 1104
					toColor(textCol), -- 1104
					0, -- 1104
					0.5, -- 1104
					"Left", -- 1104
					0.4, -- 1104
					0.98 * alpha, -- 1104
					0.12 -- 1104
				) -- 1104
				x = x + visualTextWidth(seg.value, fontSize) -- 1105
			end -- 1105
			i = i + 1 -- 1097
		end -- 1097
	end -- 1097
end -- 1082
function NarrativeRenderer.prototype.drawPrologueEscapeGuide(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe, guide) -- 1111
	self:drawGuidanceStrip( -- 1125
		uiDraw, -- 1125
		uiInkDraw, -- 1125
		uiGlow, -- 1125
		art, -- 1125
		texts, -- 1125
		p, -- 1125
		w, -- 1125
		h, -- 1125
		true, -- 1125
		inputMode, -- 1125
		gamepadLayout, -- 1125
		safe, -- 1125
		false, -- 1125
		guide, -- 1125
		true -- 1125
	) -- 1125
end -- 1111
function NarrativeRenderer.prototype.drawGuidanceStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, hasRouteTrackTop, precomputedGuide, ignoreLetterbox) -- 1135
	if hasRouteTrackTop == nil then -- 1148
		hasRouteTrackTop = false -- 1148
	end -- 1148
	if ignoreLetterbox == nil then -- 1150
		ignoreLetterbox = false -- 1150
	end -- 1150
	if not ignoreLetterbox and self.letterbox > 0.45 then -- 1152
		return -- 1153
	end -- 1153
	if p.craftBench.active or p.reloadOpen and p.room.key ~= "tutorial" then -- 1155
		return -- 1156
	end -- 1156
	local guide = self:resolveGuideWithFlash(p, assistHintsEnabled, precomputedGuide) -- 1158
	if guide.headline == "" then -- 1159
		return -- 1160
	end -- 1160
	local text = assistHintsEnabled and getActiveTarget():adaptHintSentence(guide.headline, inputMode, gamepadLayout) or guide.headline -- 1162
	local hasGateTopHud = p.room.key == "gate" and (p.phase == "gate-idle" or p.phase == "gate-hold" or p.phase == "gate-wait" or p.phase == "gate-hand") -- 1166
	local hasTalentTopHud = #p:getStoryTalentOffers() > 0 and not p.craftBench.active and not p.reloadOpen -- 1167
	if hasTalentTopHud and not guide.urgent then -- 1168
		return -- 1169
	end -- 1169
	local cx = w * 0.5 -- 1172
	local topOffset = hasGateTopHud and 114 or (hasRouteTrackTop and 74 or 46) -- 1173
	local alpha = self.bannerT > 1.8 and not guide.urgent and 0.58 or 0.96 -- 1174
	if not assistHintsEnabled then -- 1177
		local cy = h - topOffset - safe.top -- 1178
		local hasCue = guide.cue ~= "" -- 1179
		local textW = visualTextWidth(text, 15) -- 1180
		local contentW = textW + (hasCue and 36 or 0) -- 1181
		local stripW = math.min( -- 1182
			w - 360 - safe.left - safe.right, -- 1182
			math.max(240, contentW + 76) -- 1182
		) -- 1182
		drawSilkVeil( -- 1183
			uiDraw, -- 1183
			art, -- 1183
			"guide_top_veil", -- 1183
			cx, -- 1183
			cy, -- 1183
			stripW, -- 1183
			30, -- 1183
			guide.urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 1183
			0.68 * alpha, -- 1183
			-1 -- 1183
		) -- 1183
		drawHairline( -- 1184
			uiInkDraw, -- 1184
			art, -- 1184
			"guide_top_line", -- 1184
			cx, -- 1184
			cy + 13, -- 1184
			stripW * 0.56, -- 1184
			guide.urgent and PALETTE.rouge or PALETTE.silkDim, -- 1184
			(guide.urgent and 0.64 or 0.34) * alpha, -- 1184
			false, -- 1184
			2 -- 1184
		) -- 1184
		if hasCue then -- 1185
			local startX = cx - contentW * 0.5 -- 1186
			local cueCol = guide.urgent and PALETTE.rouge or (p.childMode and PALETTE.amber or PALETTE.cyan) -- 1187
			drawBlossomDot( -- 1188
				uiInkDraw, -- 1188
				art, -- 1188
				"guide_cue_dot", -- 1188
				startX + 4, -- 1188
				cy, -- 1188
				8, -- 1188
				cueCol, -- 1188
				0.88 * alpha, -- 1188
				4 -- 1188
			) -- 1188
			texts:put( -- 1189
				"xs", -- 1189
				guide.cue, -- 1189
				startX + 18, -- 1189
				cy, -- 1189
				toColor(guide.urgent and PALETTE.crimsonCore or cueCol), -- 1189
				0.5, -- 1189
				0.5, -- 1189
				"Center", -- 1189
				0, -- 1189
				0.94 * alpha, -- 1189
				0.08 -- 1189
			) -- 1189
			uiInkDraw:drawSegment( -- 1190
				Vec2(startX + 29, cy - 6), -- 1190
				Vec2(startX + 29, cy + 6), -- 1190
				0.65, -- 1190
				toColor(PALETTE.silkDim, 95 * alpha) -- 1190
			) -- 1190
			texts:put( -- 1191
				"xs", -- 1191
				text, -- 1191
				startX + 36, -- 1191
				cy, -- 1191
				toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1191
				0, -- 1191
				0.5, -- 1191
				"Left", -- 1191
				0.6, -- 1191
				0.94 * alpha, -- 1191
				0.08 -- 1191
			) -- 1191
		else -- 1191
			texts:put( -- 1193
				"xs", -- 1193
				text, -- 1193
				cx, -- 1193
				cy, -- 1193
				toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1193
				0.5, -- 1193
				0.5, -- 1193
				"Center", -- 1193
				0.6, -- 1193
				0.92 * alpha, -- 1193
				0.08 -- 1193
			) -- 1193
		end -- 1193
		return -- 1195
	end -- 1195
	if text ~= self.lastGuideText then -- 1199
		if self.lastGuideText ~= "" then -- 1200
			self.guideChangeT = 0.45 -- 1201
		end -- 1201
		self.lastGuideText = text -- 1203
	end -- 1203
	if self.lastActorRole ~= "" and self.lastActorRole ~= guide.actorRole then -- 1205
		self.roleSwitchT = 1.4 -- 1206
	end -- 1206
	self.lastActorRole = guide.actorRole -- 1208
	local changePop = self.guideChangeT > 0 and math.sin(self.guideChangeT / 0.45 * math.pi) or 0 -- 1210
	local cy = h - topOffset - safe.top - changePop * 3.5 -- 1211
	local isChild = guide.actorRole == "xiaoman" -- 1213
	local roleLabel = isChild and "满 · 小满" or "戍 · 周戍" -- 1214
	local roleAccent = isChild and PALETTE.amber or PALETTE.cyan -- 1215
	local cardAccent = guide.urgent and PALETTE.rouge or roleAccent -- 1216
	local roleW = 84 -- 1217
	local cueW = guide.cue ~= "" and 30 or 0 -- 1218
	local hasSteps = guide.stepProgress ~= nil and guide.stepProgress.total > 1 -- 1219
	local stepCount = hasSteps and math.min(6, guide.stepProgress.total) or 0 -- 1220
	local stepW = hasSteps and stepCount * 12 + 38 or 0 -- 1221
	local maxCardW = math.max(360, w - 410 - safe.left - safe.right) -- 1223
	local segs = self:splitInlineKeySegments(text) -- 1224
	local bucket = "sm" -- 1225
	local fontSize = 18 -- 1226
	local textW = self:measureInlineSegments(segs, fontSize) -- 1227
	local chromeW = 16 + roleW + 10 + cueW + (hasSteps and stepW + 14 or 0) + 18 -- 1228
	if chromeW + textW > maxCardW then -- 1229
		bucket = "xs" -- 1230
		fontSize = 15 -- 1231
		textW = self:measureInlineSegments(segs, fontSize) -- 1232
	end -- 1232
	local cardW = math.min( -- 1234
		maxCardW, -- 1234
		math.max(310, chromeW + textW) -- 1234
	) -- 1234
	local cardH = 40 -- 1235
	local leftX = cx - cardW * 0.5 -- 1236
	local botY = cy - cardH * 0.5 -- 1237
	local fillCol = guide.urgent and Color( -- 1240
		36, -- 1241
		16, -- 1241
		20, -- 1241
		math.floor(234 * alpha + 0.5) -- 1241
	) or Color( -- 1242
		12, -- 1242
		16, -- 1242
		24, -- 1242
		math.floor(226 * alpha + 0.5) -- 1242
	) -- 1242
	local borderCol = toColor(cardAccent, (guide.urgent and 215 or 155) * alpha) -- 1243
	uiDraw:drawRect( -- 1244
		Rect(leftX, botY, cardW, cardH), -- 1244
		fillCol, -- 1244
		1, -- 1244
		borderCol -- 1244
	) -- 1244
	uiInkDraw:drawSegment( -- 1245
		Vec2(leftX + 6, botY + cardH - 1), -- 1245
		Vec2(leftX + cardW - 6, botY + cardH - 1), -- 1245
		0.9, -- 1245
		toColor(PALETTE.moonPale, 70 * alpha) -- 1245
	) -- 1245
	uiDraw:drawRect( -- 1248
		Rect(leftX, botY, 3.5, cardH), -- 1248
		toColor(cardAccent, 242 * alpha) -- 1248
	) -- 1248
	if changePop > 0.02 then -- 1249
		fillRadialGlow( -- 1250
			uiGlow, -- 1250
			leftX + 24, -- 1250
			cy, -- 1250
			56, -- 1250
			24, -- 1250
			toColor(cardAccent, 115 * changePop * alpha), -- 1250
			Color(cardAccent.r, cardAccent.g, cardAccent.b, 0), -- 1250
			12 -- 1250
		) -- 1250
	end -- 1250
	local cursorX = leftX + 12 -- 1254
	local switchPulse = self.roleSwitchT > 0 and 0.5 + 0.5 * math.sin(self.time * 10.5) or 0 -- 1255
	local roleBoxH = 24 -- 1256
	local roleBoxY = cy - roleBoxH * 0.5 -- 1257
	local roleBg = self.roleSwitchT > 0 and toColor(roleAccent, (92 + 68 * switchPulse) * alpha) or Color( -- 1258
		20, -- 1260
		26, -- 1260
		36, -- 1260
		math.floor(218 * alpha + 0.5) -- 1260
	) -- 1260
	uiDraw:drawRect( -- 1261
		Rect(cursorX, roleBoxY, roleW, roleBoxH), -- 1261
		roleBg, -- 1261
		self.roleSwitchT > 0 and 1.5 or 0.9, -- 1261
		toColor(roleAccent, (self.roleSwitchT > 0 and 250 or 195) * alpha) -- 1261
	) -- 1261
	if self.roleSwitchT > 0 then -- 1262
		fillRadialGlow( -- 1263
			uiGlow, -- 1263
			cursorX + roleW * 0.5, -- 1263
			cy, -- 1263
			52, -- 1263
			22, -- 1263
			toColor(roleAccent, 95 * switchPulse * alpha), -- 1263
			Color(roleAccent.r, roleAccent.g, roleAccent.b, 0), -- 1263
			12 -- 1263
		) -- 1263
	end -- 1263
	texts:put( -- 1265
		"xs", -- 1265
		roleLabel, -- 1265
		cursorX + roleW * 0.5, -- 1265
		cy, -- 1265
		toColor(isChild and PALETTE.amberCore or PALETTE.cyanCore), -- 1265
		0.5, -- 1265
		0.5, -- 1265
		"Center", -- 1265
		0.6, -- 1265
		0.98 * alpha, -- 1265
		0.08 -- 1265
	) -- 1265
	cursorX = cursorX + (roleW + 10) -- 1266
	if guide.cue ~= "" then -- 1269
		drawDiamond( -- 1270
			uiInkDraw, -- 1270
			cursorX + 9, -- 1270
			cy, -- 1270
			9.5, -- 1270
			9.5, -- 1270
			Color( -- 1270
				16, -- 1270
				20, -- 1270
				30, -- 1270
				math.floor(215 * alpha + 0.5) -- 1270
			), -- 1270
			1, -- 1270
			toColor(cardAccent, 210 * alpha) -- 1270
		) -- 1270
		texts:put( -- 1271
			"xs", -- 1271
			guide.cue, -- 1271
			cursorX + 9, -- 1271
			cy, -- 1271
			toColor(guide.urgent and PALETTE.crimsonCore or cardAccent), -- 1271
			0.5, -- 1271
			0.5, -- 1271
			"Center", -- 1271
			0, -- 1271
			0.98 * alpha, -- 1271
			0.08 -- 1271
		) -- 1271
		cursorX = cursorX + cueW -- 1272
	end -- 1272
	local textCol = guide.urgent and PALETTE.crimsonCore or PALETTE.textBright -- 1276
	self:drawInlineSegments( -- 1277
		uiInkDraw, -- 1277
		texts, -- 1277
		segs, -- 1277
		cursorX, -- 1277
		cy, -- 1277
		bucket, -- 1277
		fontSize, -- 1277
		cardAccent, -- 1277
		textCol, -- 1277
		alpha, -- 1277
		guide.urgent -- 1277
	) -- 1277
	if hasSteps and guide.stepProgress ~= nil then -- 1280
		local sp = guide.stepProgress -- 1281
		local rightEnd = leftX + cardW - 12 -- 1282
		local stepStr = (tostring(sp.current) .. "/") .. tostring(sp.total) -- 1283
		texts:put( -- 1284
			"xs", -- 1284
			stepStr, -- 1284
			rightEnd, -- 1284
			cy, -- 1284
			toColor(cardAccent), -- 1284
			1, -- 1284
			0.5, -- 1284
			"Right", -- 1284
			0.4, -- 1284
			0.92 * alpha, -- 1284
			0.08 -- 1284
		) -- 1284
		local dotsRight = rightEnd - 28 -- 1285
		local k = 0 -- 1286
		do -- 1286
			k = 0 -- 1287
			while k < stepCount do -- 1287
				local dx = dotsRight - (stepCount - 1 - k) * 12 -- 1288
				local filled = k < sp.current -- 1289
				local current = k == sp.current - 1 -- 1290
				if filled then -- 1291
					drawDiamond( -- 1292
						uiInkDraw, -- 1292
						dx, -- 1292
						cy, -- 1292
						current and 4.2 or 3.4, -- 1292
						current and 4.2 or 3.4, -- 1292
						toColor(cardAccent, 240 * alpha) -- 1292
					) -- 1292
				else -- 1292
					drawDiamond( -- 1294
						uiInkDraw, -- 1294
						dx, -- 1294
						cy, -- 1294
						3.2, -- 1294
						3.2, -- 1294
						Color(0, 0, 0, 0), -- 1294
						0.9, -- 1294
						toColor(PALETTE.silkDim, 145 * alpha) -- 1294
					) -- 1294
				end -- 1294
				k = k + 1 -- 1287
			end -- 1287
		end -- 1287
	end -- 1287
end -- 1135
function NarrativeRenderer.prototype.resolveSpeakerAnchor(self, p, sp) -- 1301
	if sp == "zhoushu" then -- 1302
		if not p.childMode then -- 1303
			return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1304
		end -- 1304
		if p.partner.alive then -- 1306
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 24, depth = p.partner.depth} -- 1307
		end -- 1307
		return nil -- 1309
	end -- 1309
	if sp == "xiaoman" then -- 1311
		if p.childMode then -- 1312
			return {x = p.player.x, y = p.player.y + p.player.h + 22, depth = p.player.depth} -- 1313
		end -- 1313
		if p.carryOn then -- 1315
			return {x = p.player.x - p.player.facing * 10, y = p.player.y + p.player.h + 30, depth = p.player.depth} -- 1316
		end -- 1316
		if p.partner.alive then -- 1322
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 22, depth = p.partner.depth} -- 1323
		end -- 1323
		return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1325
	end -- 1325
	if sp == "raider" then -- 1327
		local best -- 1328
		local bestDist = 1000000000 -- 1329
		local i = 0 -- 1330
		do -- 1330
			i = 0 -- 1331
			while i < #p.enemies do -- 1331
				local e = p.enemies[i + 1] -- 1332
				if e.alive then -- 1333
					local d = math.abs(e.x - p.player.x) -- 1334
					if d < bestDist then -- 1335
						bestDist = d -- 1336
						best = {x = e.x, y = e.y + e.h + 22, depth = e.depth or 0} -- 1337
					end -- 1337
				end -- 1337
				i = i + 1 -- 1331
			end -- 1331
		end -- 1331
		return best -- 1341
	end -- 1341
	if sp == "scavenger" then -- 1343
		local sx = p.scavX > 0 and p.scavX or p.ox + 520 -- 1344
		return {x = sx, y = 84, depth = 0} -- 1345
	end -- 1345
	if sp == "guard" and p.room.key == "tower" then -- 1347
		local gx = p.phase == "tower-enter" and p.ox + 490 or p.ox + 605 -- 1348
		return {x = gx, y = 112, depth = 0} -- 1349
	end -- 1349
	return nil -- 1351
end -- 1301
function NarrativeRenderer.prototype.drawBarkBubble(self, uiDraw, uiInkDraw, uiGlow, art, texts, line, anchor, cam, uiScale, w, h, safe, worldPromptActive) -- 1359
	local sp = speakerIdOf(line) -- 1374
	local urgent = line.urgent == true -- 1375
	local accent = ____exports.speakerAccentOf(sp, urgent) -- 1376
	local enterK = math.max( -- 1377
		0, -- 1377
		math.min(1, self.activeLineElapsed / 0.14) -- 1377
	) -- 1377
	local ease = 1 - (1 - enterK) * (1 - enterK) -- 1378
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1379
	local alpha = (0.28 + 0.72 * ease) * fadeOut -- 1380
	local pt = cam:worldToScreen(anchor.x, anchor.y, anchor.depth) -- 1382
	local scale = math.max(0.25, uiScale) -- 1383
	local rawX = pt.x / scale -- 1384
	local rawY = pt.y / scale + (worldPromptActive and 42 or 0) + (1 - ease) * -6 -- 1385
	local nameLabel = line.who ~= "" and line.who or ____exports.speakerSealOf(sp) -- 1387
	local nameW = visualTextWidth(nameLabel, 15) -- 1388
	local maxBubW = math.min(w - 64 - safe.left - safe.right, 520) -- 1389
	local bodySmW = visualTextWidth(line.text, 18) -- 1390
	local useXs = nameW + bodySmW + 46 > maxBubW -- 1391
	local bodyW = useXs and visualTextWidth(line.text, 15) or bodySmW -- 1392
	local bubW = math.min( -- 1393
		maxBubW, -- 1393
		math.max(180, nameW + bodyW + 48) -- 1393
	) -- 1393
	local bubH = 42 -- 1394
	local minX = bubW * 0.5 + 22 + safe.left -- 1396
	local maxX = w - bubW * 0.5 - 22 - safe.right -- 1397
	local bx = math.max( -- 1398
		minX, -- 1398
		math.min(maxX, rawX) -- 1398
	) -- 1398
	local minY = 98 + safe.bottom -- 1399
	local maxY = h - 118 - safe.top -- 1400
	local by = math.max( -- 1401
		minY, -- 1401
		math.min(maxY, rawY + bubH * 0.5 + 12) -- 1401
	) -- 1401
	self.lastRenderMode = "bark" -- 1403
	self.lastBubbleX = bx -- 1404
	self.lastBubbleY = by -- 1405
	local leftX = bx - bubW * 0.5 -- 1407
	local botY = by - bubH * 0.5 -- 1408
	local topY = by + bubH * 0.5 -- 1409
	fillRadialGlow( -- 1412
		uiGlow, -- 1413
		bx, -- 1414
		by, -- 1415
		bubW * 0.52, -- 1416
		bubH * 0.95, -- 1417
		toColor( -- 1418
			accent, -- 1418
			math.floor(32 * alpha + 0.5) -- 1418
		), -- 1418
		toColor(accent, 0), -- 1419
		10 -- 1420
	) -- 1420
	uiDraw:drawRect( -- 1422
		Rect(leftX, botY, bubW, bubH), -- 1423
		Color( -- 1424
			10, -- 1424
			14, -- 1424
			22, -- 1424
			math.floor(234 * alpha + 0.5) -- 1424
		), -- 1424
		1.15, -- 1425
		toColor( -- 1426
			accent, -- 1426
			math.floor((urgent and 220 or 175) * alpha + 0.5) -- 1426
		) -- 1426
	) -- 1426
	drawHairline( -- 1428
		uiInkDraw, -- 1428
		art, -- 1428
		"bark_top_line", -- 1428
		bx, -- 1428
		topY, -- 1428
		bubW * 0.72, -- 1428
		accent, -- 1428
		0.72 * alpha, -- 1428
		false, -- 1428
		3 -- 1428
	) -- 1428
	local tipX = math.max( -- 1431
		leftX + 18, -- 1431
		math.min(leftX + bubW - 18, rawX) -- 1431
	) -- 1431
	uiDraw:drawPolygon( -- 1432
		{ -- 1433
			Vec2(tipX - 7, botY + 0.5), -- 1433
			Vec2(tipX + 7, botY + 0.5), -- 1433
			Vec2(tipX, botY - 8) -- 1433
		}, -- 1433
		Color( -- 1434
			10, -- 1434
			14, -- 1434
			22, -- 1434
			math.floor(234 * alpha + 0.5) -- 1434
		), -- 1434
		0.9, -- 1435
		toColor( -- 1436
			accent, -- 1436
			math.floor(175 * alpha + 0.5) -- 1436
		) -- 1436
	) -- 1436
	local padX = 14 -- 1440
	local nameX = leftX + padX -- 1441
	local divX = nameX + nameW + 9 -- 1442
	local textX = divX + 10 -- 1443
	texts:put( -- 1444
		"xs", -- 1444
		nameLabel, -- 1444
		nameX, -- 1444
		by, -- 1444
		toColor(urgent and PALETTE.crimsonCore or accent), -- 1444
		0, -- 1444
		0.5, -- 1444
		"Left", -- 1444
		0.8, -- 1444
		0.96 * alpha, -- 1444
		0.08 -- 1444
	) -- 1444
	uiInkDraw:drawSegment( -- 1445
		Vec2(divX, by - 9), -- 1445
		Vec2(divX, by + 9), -- 1445
		0.8, -- 1445
		toColor( -- 1445
			accent, -- 1445
			math.floor(115 * alpha + 0.5) -- 1445
		) -- 1445
	) -- 1445
	texts:put( -- 1446
		useXs and "xs" or "sm", -- 1447
		line.text, -- 1448
		textX, -- 1449
		by, -- 1450
		toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 1451
		0, -- 1452
		0.5, -- 1453
		"Left", -- 1454
		useXs and 0.5 or 0.7, -- 1455
		0.99 * alpha, -- 1456
		0.08 -- 1457
	) -- 1457
end -- 1359
function NarrativeRenderer.prototype.drawNeedleNotePeek(self, uiDraw, uiInkDraw, art, texts, w, h, safe) -- 1464
	local fadeIn = math.min(1, (2.8 - self.notePeekT) / 0.28) -- 1473
	local fadeOut = math.min(1, self.notePeekT / 0.55) -- 1474
	local alpha = math.max( -- 1475
		0, -- 1475
		math.min(1, fadeIn * fadeOut) -- 1475
	) -- 1475
	if alpha <= 0.02 then -- 1476
		return -- 1477
	end -- 1477
	local cardW = 276 -- 1479
	local cardH = 86 -- 1480
	local cx = w - cardW * 0.5 - 28 - safe.right -- 1481
	local cy = h - 134 - safe.top -- 1482
	local lx = cx - cardW * 0.5 -- 1483
	local by = cy - cardH * 0.5 -- 1484
	if not art:tryPlace( -- 1486
		"ink_song_paper", -- 1486
		"note_peek_paper", -- 1486
		cx, -- 1486
		cy, -- 1486
		cardW, -- 1486
		cardH, -- 1486
		{opacity = 0.94 * alpha, layer = 1} -- 1486
	) then -- 1486
		uiDraw:drawRect( -- 1487
			Rect(lx, by, cardW, cardH), -- 1487
			toColor( -- 1487
				PALETTE.xuanPaper, -- 1487
				math.floor(240 * alpha + 0.5) -- 1487
			), -- 1487
			1, -- 1487
			toColor( -- 1487
				PALETTE.rouge, -- 1487
				math.floor(145 * alpha + 0.5) -- 1487
			) -- 1487
		) -- 1487
	end -- 1487
	uiInkDraw:drawRect( -- 1489
		Rect(lx + 6, by + 6, cardW - 12, cardH - 12), -- 1489
		Color(0, 0, 0, 0), -- 1489
		0.8, -- 1489
		toColor( -- 1489
			PALETTE.rouge, -- 1489
			math.floor(118 * alpha + 0.5) -- 1489
		) -- 1489
	) -- 1489
	art:tryPlacePath( -- 1490
		"assets/art/sprites_fe.clip|tower_pouch_note", -- 1490
		"note_peek_pouch", -- 1490
		lx + 34, -- 1490
		cy, -- 1490
		42, -- 1490
		34, -- 1490
		{ -- 1490
			anchorX = 0.5, -- 1491
			anchorY = 0.5, -- 1491
			preserveAspect = true, -- 1491
			smooth = false, -- 1491
			opacity = 0.95 * alpha, -- 1491
			layer = 3 -- 1491
		} -- 1491
	) -- 1491
	local tx = lx + 64 -- 1493
	texts:put( -- 1494
		"xs", -- 1494
		"针套折纸手书", -- 1494
		tx, -- 1494
		cy + 22, -- 1494
		toColor(PALETTE.rouge), -- 1494
		0, -- 1494
		0.5, -- 1494
		"Left", -- 1494
		1.2, -- 1494
		0.9 * alpha, -- 1494
		0 -- 1494
	) -- 1494
	texts:put( -- 1495
		"sm", -- 1495
		NEEDLE_NOTE_LINES[1], -- 1495
		tx, -- 1495
		cy - 2, -- 1495
		toColor(PALETTE.xuanInk), -- 1495
		0, -- 1495
		0.5, -- 1495
		"Left", -- 1495
		0.6, -- 1495
		0.96 * alpha, -- 1495
		0 -- 1495
	) -- 1495
	texts:put( -- 1496
		"xs", -- 1496
		"—— " .. NEEDLE_NOTE_LINES[2], -- 1496
		lx + cardW - 16, -- 1496
		cy - 24, -- 1496
		toColor(PALETTE.xuanInkSub), -- 1496
		1, -- 1496
		0.5, -- 1496
		"Right", -- 1496
		1, -- 1496
		0.88 * alpha, -- 1496
		0 -- 1496
	) -- 1496
end -- 1464
function NarrativeRenderer.prototype.drawDiscoveryMarkers(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, cam, uiScale, assistHintsEnabled, inputMode, gamepadLayout, w, h, safe) -- 1502
	local key = p.room.key -- 1518
	local ox = p.ox -- 1519
	local px = p.player.x -- 1520
	local target -- 1521
	if key == "prologue" and p.phase == "prologue-follow" then -- 1523
		if not self.triggeredBeats.opt_pinwheel and math.abs(px - (ox + 125)) <= 165 then -- 1524
			target = {beat = "opt_pinwheel", wx = ox + 125, wy = 76, label = "纸风车"} -- 1525
		elseif not self.triggeredBeats.p3_well and math.abs(px - (ox + 485)) <= 150 then -- 1526
			target = {beat = "p3_well", wx = ox + 485, wy = 68, label = "红绳木桶"} -- 1527
		end -- 1527
	elseif key == "s2-drygoods" then -- 1529
		if self.lastS2BoardOpen and not self.triggeredBeats.opt_shadowdisc and math.abs(px - (ox + 555)) <= 155 then -- 1530
			target = {beat = "opt_shadowdisc", wx = ox + 555, wy = 74, label = "影戏盘"} -- 1531
		elseif not self.triggeredBeats.opt_needlebox and math.abs(px - (ox + 1360)) <= 165 then -- 1532
			target = {beat = "opt_needlebox", wx = ox + 1360, wy = 72, label = "旧针线匣"} -- 1533
		end -- 1533
	elseif key == "outside" and not self.triggeredBeats.opt_shell and math.abs(px - (ox + 890)) <= 160 then -- 1535
		target = {beat = "opt_shell", wx = ox + 890, wy = 78, label = "贝壳风铃"} -- 1536
	elseif key == "forest" and not self.triggeredBeats.opt_hollow and math.abs(px - (ox + 350)) <= 145 then -- 1537
		target = {beat = "opt_hollow", wx = ox + 350, wy = 56, label = "老松树洞"} -- 1538
	elseif key == "tower" and p.phase == "tower-wait" and not self.triggeredBeats.opt_lantern and math.abs(px - (ox + 345)) <= 135 then -- 1539
		target = {beat = "opt_lantern", wx = ox + 345, wy = 74, label = "晓风旧灯"} -- 1540
	end -- 1540
	if target == nil then -- 1543
		return -- 1544
	end -- 1544
	local scale = math.max(0.25, uiScale) -- 1546
	local pt = cam:worldToScreen(target.wx, target.wy, 0) -- 1547
	local sx = math.max( -- 1548
		72 + safe.left, -- 1548
		math.min(w - 72 - safe.right, pt.x / scale) -- 1548
	) -- 1548
	local sy = math.max( -- 1549
		96 + safe.bottom, -- 1549
		math.min( -- 1549
			h - 110 - safe.top, -- 1549
			pt.y / scale + math.sin(self.time * 3) * 3 -- 1549
		) -- 1549
	) -- 1549
	local pulse = 0.65 + 0.35 * math.sin(self.time * 4) -- 1550
	fillRadialGlow( -- 1552
		uiGlow, -- 1552
		sx, -- 1552
		sy, -- 1552
		26, -- 1552
		26, -- 1552
		Color( -- 1552
			246, -- 1552
			208, -- 1552
			134, -- 1552
			math.floor(74 * pulse + 0.5) -- 1552
		), -- 1552
		Color(246, 208, 134, 0), -- 1552
		10 -- 1552
	) -- 1552
	drawBlossomDot( -- 1553
		uiInkDraw, -- 1553
		art, -- 1553
		"disc_glint", -- 1553
		sx, -- 1553
		sy, -- 1553
		10, -- 1553
		PALETTE.amberCore, -- 1553
		0.92 * pulse, -- 1553
		4 -- 1553
	) -- 1553
	local nearEnough = math.abs(px - target.wx) <= 95 -- 1555
	if nearEnough then -- 1556
		local rawTag = assistHintsEnabled and (getActiveTarget():adaptWorldKeyTag("E", inputMode, gamepadLayout) .. " 细看 · ") .. target.label or "细看 · " .. target.label -- 1557
		local tw = visualTextWidth(rawTag, 15) + 28 -- 1560
		drawSilkVeil( -- 1561
			uiDraw, -- 1561
			art, -- 1561
			"disc_tag_veil", -- 1561
			sx, -- 1561
			sy + 24, -- 1561
			tw, -- 1561
			24, -- 1561
			PALETTE.inkWash, -- 1561
			0.78, -- 1561
			1 -- 1561
		) -- 1561
		texts:put( -- 1562
			"xs", -- 1562
			rawTag, -- 1562
			sx, -- 1562
			sy + 24, -- 1562
			toColor(PALETTE.amberCore), -- 1562
			0.5, -- 1562
			0.5, -- 1562
			"Center", -- 1562
			0.6, -- 1562
			0.94, -- 1562
			0.08 -- 1562
		) -- 1562
	end -- 1562
end -- 1502
function NarrativeRenderer.prototype.drawDialogueStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, safe, cam, uiScale, worldPromptActive) -- 1572
	if uiScale == nil then -- 1584
		uiScale = 1 -- 1584
	end -- 1584
	if worldPromptActive == nil then -- 1585
		worldPromptActive = false -- 1585
	end -- 1585
	self.lastRenderMode = "none" -- 1587
	local cx = w * 0.5 -- 1588
	local touchLift = inputMode == "touch" and self.letterbox <= 0.4 and 22 or 0 -- 1589
	local cy = (self.letterbox > 0.4 and 46 or 54) + touchLift + safe.bottom * 0.5 -- 1590
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 1593
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 1594
		local capY = cy + 52 -- 1595
		drawSilkVeil( -- 1596
			uiDraw, -- 1596
			art, -- 1596
			"mute_sfx_veil", -- 1596
			cx, -- 1596
			capY, -- 1596
			172, -- 1596
			26, -- 1596
			PALETTE.inkWarm, -- 1596
			0.76 * capAlpha, -- 1596
			0 -- 1596
		) -- 1596
		texts:put( -- 1597
			"xs", -- 1597
			self.muteCaption, -- 1597
			cx, -- 1597
			capY, -- 1597
			toColor(PALETTE.amberCore), -- 1597
			0.5, -- 1597
			0.5, -- 1597
			"Center", -- 1597
			1.4, -- 1597
			0.94 * capAlpha, -- 1597
			0.08 -- 1597
		) -- 1597
	end -- 1597
	if p.room.key == "gate" and p.phase == "gate-count" then -- 1600
		local done = p.countTick >= GATE_COUNT_END -- 1601
		self.lastRenderMode = "cinematic" -- 1602
		____exports.drawCinematicDialoguePanel( -- 1603
			uiDraw, -- 1603
			uiInkDraw, -- 1603
			uiGlow, -- 1603
			art, -- 1603
			texts, -- 1603
			{ -- 1603
				speaker = done and "xiaoman" or "narrator", -- 1604
				who = done and "小满" or "", -- 1605
				text = done and "……二十了。我往北去了。" or "铁门合拢了。她在门外安静地数着数，等里面的人出来……", -- 1606
				alpha = 0.98, -- 1607
				elapsed = 0.5, -- 1608
				cx = cx, -- 1609
				cy = cy, -- 1610
				maxW = w - 56 - safe.left - safe.right, -- 1611
				slotPrefix = "gate_cnt_dlg", -- 1612
				pulsePhase = self.time -- 1613
			} -- 1613
		) -- 1613
		return -- 1615
	end -- 1615
	if self.activeLine == nil then -- 1618
		return -- 1619
	end -- 1619
	local sp = speakerIdOf(self.activeLine) -- 1622
	local tier = dialogueTierOf(self.activeLine) -- 1623
	if tier == "bark" and cam ~= nil then -- 1626
		local anchor = self:resolveSpeakerAnchor(p, sp) -- 1627
		if anchor ~= nil then -- 1628
			self:drawBarkBubble( -- 1629
				uiDraw, -- 1630
				uiInkDraw, -- 1631
				uiGlow, -- 1632
				art, -- 1633
				texts, -- 1634
				self.activeLine, -- 1635
				anchor, -- 1636
				cam, -- 1637
				uiScale, -- 1638
				w, -- 1639
				h, -- 1640
				safe, -- 1641
				worldPromptActive -- 1642
			) -- 1642
			return -- 1644
		end -- 1644
	end -- 1644
	self.lastRenderMode = "cinematic" -- 1649
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1650
	____exports.drawCinematicDialoguePanel( -- 1651
		uiDraw, -- 1651
		uiInkDraw, -- 1651
		uiGlow, -- 1651
		art, -- 1651
		texts, -- 1651
		{ -- 1651
			speaker = sp, -- 1652
			who = self.activeLine.who, -- 1653
			text = self.activeLine.text, -- 1654
			urgent = self.activeLine.urgent == true, -- 1655
			alpha = fadeOut, -- 1656
			elapsed = self.activeLineElapsed, -- 1657
			cx = cx, -- 1658
			cy = cy, -- 1659
			maxW = w - 56 - safe.left - safe.right, -- 1660
			slotPrefix = "main_dlg", -- 1661
			pulsePhase = self.time -- 1662
		} -- 1662
	) -- 1662
end -- 1572
function NarrativeRenderer.prototype.resolveGuideWithFlash(self, p, assistHintsEnabled, precomputed) -- 1667
	local base = precomputed or resolveObjectiveGuide(p, assistHintsEnabled) -- 1672
	if p.room.key == "tutorial" then -- 1673
		return base -- 1674
	end -- 1674
	if p.flash ~= "" and p.flashT > 0 and not self:isCombatNoiseFlash(p.flash) then -- 1676
		if not assistHintsEnabled then -- 1677
			local cleanFlash = self:stripKeyHintClause(p.flash) -- 1678
			if cleanFlash ~= "" then -- 1679
				local isDanger = (string.find(cleanFlash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "追", nil, true) or 0) - 1 >= 0 -- 1680
				local cue = isDanger and "危" or ((p.room.key == "tower" or p.room.key == "prologue") and "" or (p.childMode and "潜" or "")) -- 1681
				return __TS__ObjectAssign({}, base, {cue = cue, headline = cleanFlash, urgent = isDanger}) -- 1682
			end -- 1682
		elseif not base.urgent then -- 1684
			local isDanger = (string.find(p.flash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "追", nil, true) or 0) - 1 >= 0 -- 1685
			if isDanger or (string.find(p.flash, "受惊", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "缺料", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "改制", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "退回", nil, true) or 0) - 1 >= 0 then -- 1686
				return __TS__ObjectAssign({}, base, {cue = isDanger and "危" or base.cue, headline = p.flash, urgent = isDanger}) -- 1687
			end -- 1687
		end -- 1687
	end -- 1687
	return base -- 1691
end -- 1667
function NarrativeRenderer.prototype.composeGuidanceLine(self, p, assistHintsEnabled) -- 1695
	local g = self:resolveGuideWithFlash(p, assistHintsEnabled) -- 1696
	return {cue = g.cue, text = g.headline, urgent = g.urgent} -- 1697
end -- 1695
function NarrativeRenderer.prototype.composeNarrativeLine(self, p, assistHintsEnabled) -- 1701
	if self.activeLine ~= nil then -- 1702
		local spoken = self.activeLine.who ~= "" and ((self.activeLine.who .. "：「") .. self.activeLine.text) .. "」" or self.activeLine.text -- 1703
		local cue = self.activeLine.who == "周戍" and "兄" or (self.activeLine.who == "小满" and "妹" or "") -- 1706
		return {cue = cue, text = spoken, urgent = self.activeLine.urgent == true} -- 1708
	end -- 1708
	return self:composeGuidanceLine(p, assistHintsEnabled) -- 1710
end -- 1701
function NarrativeRenderer.prototype.drawGateCountOverlay(self, uiDraw, uiInkDraw, art, texts, p, w, h) -- 1713
	local frac = math.min(1, p.countTick / GATE_COUNT_END) -- 1722
	local countNum = gateCountAtTick(p.countTick) -- 1723
	uiDraw:drawRect( -- 1724
		Rect(0, 0, w, h), -- 1724
		Color( -- 1724
			7, -- 1724
			9, -- 1724
			15, -- 1724
			math.floor(78 + frac * 116 + 0.5) -- 1724
		) -- 1724
	) -- 1724
	local cy = h * 0.56 -- 1726
	art:tryPlace( -- 1727
		"ink_petal_mist", -- 1727
		"gate_count_mist", -- 1727
		w * 0.5, -- 1727
		cy, -- 1727
		290, -- 1727
		220, -- 1727
		{ -- 1727
			color = toColor(PALETTE.inkMist), -- 1728
			opacity = 0.34 + frac * 0.2, -- 1728
			layer = 0 -- 1728
		} -- 1728
	) -- 1728
	drawMistCurve( -- 1730
		art, -- 1730
		"gate_count_wisp", -- 1730
		w * 0.5, -- 1730
		cy - 8, -- 1730
		420, -- 1730
		76, -- 1730
		PALETTE.jadeMist, -- 1730
		0.22, -- 1730
		0 -- 1730
	) -- 1730
	local numZh = toChineseUpper(countNum) -- 1732
	texts:put( -- 1733
		"title", -- 1733
		numZh, -- 1733
		w * 0.5, -- 1733
		cy + 8, -- 1733
		toColor(PALETTE.textBright), -- 1733
		0.5, -- 1733
		0.5, -- 1733
		"Center", -- 1733
		12, -- 1733
		0.42 + frac * 0.56, -- 1733
		0.1 -- 1733
	) -- 1733
	drawHairline( -- 1734
		uiInkDraw, -- 1734
		art, -- 1734
		"gate_count_div", -- 1734
		w * 0.5, -- 1734
		cy - 34, -- 1734
		240, -- 1734
		PALETTE.silkDim, -- 1734
		0.62, -- 1734
		true, -- 1734
		2 -- 1734
	) -- 1734
	texts:put( -- 1735
		"sm", -- 1735
		"城外静候 · 默数至二十", -- 1735
		w * 0.5, -- 1735
		cy - 58, -- 1735
		toColor(PALETTE.textMid), -- 1735
		0.5, -- 1735
		0.5, -- 1735
		"Center", -- 1735
		3.4, -- 1735
		0.84, -- 1735
		0.08 -- 1735
	) -- 1735
end -- 1713
function NarrativeRenderer.prototype.drawTowerRegistryCard(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout) -- 1745
	local cardW = 588 -- 1758
	local cardH = 382 -- 1759
	local cx = (w - cardW) * 0.5 -- 1760
	local cy = (h - cardH) * 0.5 + 10 -- 1761
	local midX = w * 0.5 -- 1762
	local midY = cy + cardH * 0.5 -- 1763
	uiDraw:drawRect( -- 1766
		Rect(0, 0, w, h), -- 1766
		Color(7, 9, 15, 174) -- 1766
	) -- 1766
	art:tryPlace( -- 1767
		"ink_frame_mask", -- 1767
		"reg_shadow", -- 1767
		midX, -- 1767
		midY - 6, -- 1767
		cardW + 58, -- 1767
		cardH + 50, -- 1767
		{ -- 1767
			color = toColor(PALETTE.voidDark), -- 1768
			opacity = 0.82, -- 1768
			layer = -1 -- 1768
		} -- 1768
	) -- 1768
	if not art:tryPlace( -- 1772
		"ink_song_paper", -- 1772
		"registry_song_paper", -- 1772
		midX, -- 1772
		midY, -- 1772
		cardW, -- 1772
		cardH, -- 1772
		{opacity = 0.98, layer = 1} -- 1772
	) then -- 1772
		uiDraw:drawRect( -- 1773
			Rect(cx, cy, cardW, cardH), -- 1773
			toColor(PALETTE.xuanPaper, 246), -- 1773
			1, -- 1773
			toColor(PALETTE.silkDim, 180) -- 1773
		) -- 1773
	end -- 1773
	fillRadialGlow( -- 1775
		uiGlow, -- 1775
		midX, -- 1775
		midY + 46, -- 1775
		240, -- 1775
		130, -- 1775
		Color(235, 224, 202, 14), -- 1775
		Color(235, 224, 202, 0), -- 1775
		14 -- 1775
	) -- 1775
	local padX = 46 -- 1778
	local padY = 36 -- 1779
	local inX = cx + padX -- 1780
	local inY = cy + padY -- 1781
	local inW = cardW - padX * 2 -- 1782
	local inH = cardH - padY * 2 -- 1783
	local redSilk = toColor(PALETTE.rouge, 118) -- 1784
	local redSilkFaint = toColor(PALETTE.rouge, 64) -- 1785
	uiInkDraw:drawRect( -- 1787
		Rect(inX, inY, inW, inH), -- 1787
		Color(0, 0, 0, 0), -- 1787
		0.9, -- 1787
		redSilk -- 1787
	) -- 1787
	uiInkDraw:drawRect( -- 1788
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 1788
		Color(0, 0, 0, 0), -- 1788
		0.55, -- 1788
		redSilkFaint -- 1788
	) -- 1788
	local headY = inY + inH - 28 -- 1791
	texts:put( -- 1792
		"md", -- 1792
		"北塔入塔登记簿 · 末页", -- 1792
		inX + 20, -- 1792
		headY, -- 1792
		toColor(PALETTE.xuanInk), -- 1792
		0, -- 1792
		0.5, -- 1792
		"Left", -- 1792
		2.4, -- 1792
		0.94, -- 1792
		0 -- 1792
	) -- 1792
	texts:put( -- 1793
		"xs", -- 1793
		"守望行记", -- 1793
		inX + inW - 20, -- 1793
		headY, -- 1793
		toColor(PALETTE.xuanInkSub), -- 1793
		1, -- 1793
		0.5, -- 1793
		"Right", -- 1793
		2, -- 1793
		0.78, -- 1793
		0 -- 1793
	) -- 1793
	uiInkDraw:drawSegment( -- 1794
		Vec2(inX + 14, headY - 22), -- 1794
		Vec2(inX + inW - 14, headY - 22), -- 1794
		0.85, -- 1794
		redSilk -- 1794
	) -- 1794
	local reunion = #p.endingLines >= 2 and p.endingLines[2] ~= "" or p.storyRoute == "soldier" -- 1797
	local row1Y = headY - 56 -- 1798
	texts:put( -- 1799
		"sm", -- 1799
		"肆拾壹   小满 · 持黄铜指南针与纸条 · 已入塔", -- 1799
		inX + 20, -- 1799
		row1Y, -- 1799
		toColor(PALETTE.xuanInk), -- 1799
		0, -- 1799
		0.5, -- 1799
		"Left", -- 1799
		0.8, -- 1799
		0.94, -- 1799
		0 -- 1799
	) -- 1799
	texts:put( -- 1800
		"xs", -- 1801
		reunion and "附注：兄妹并肩抵塔；怀铜针、手书一纸。" or (("附注：" .. NEEDLE_NOTE_LINES[1]) .. " —— ") .. NEEDLE_NOTE_LINES[2], -- 1802
		inX + 20, -- 1803
		row1Y - 28, -- 1804
		toColor(PALETTE.xuanInkSub), -- 1805
		0, -- 1806
		0.5, -- 1807
		"Left", -- 1808
		0.6, -- 1809
		0.88, -- 1810
		0 -- 1811
	) -- 1811
	uiInkDraw:drawSegment( -- 1813
		Vec2(inX + 16, row1Y - 48), -- 1813
		Vec2(inX + inW - 16, row1Y - 48), -- 1813
		0.65, -- 1813
		redSilkFaint -- 1813
	) -- 1813
	local blankY = row1Y - 80 -- 1816
	local pulse = 0.66 + 0.34 * math.sin(self.time * 2.2) -- 1817
	if reunion then -- 1818
		texts:put( -- 1819
			"sm", -- 1819
			"肆拾贰   周戍 · 兄妹同行 · 已入塔", -- 1819
			inX + 20, -- 1819
			blankY, -- 1819
			toColor(PALETTE.xuanInk), -- 1819
			0, -- 1819
			0.5, -- 1819
			"Left", -- 1819
			0.8, -- 1819
			0.94, -- 1819
			0 -- 1819
		) -- 1819
		texts:put( -- 1820
			"xs", -- 1820
			"附注：门内断后脱身，同抵北塔值夜室。", -- 1820
			inX + 20, -- 1820
			blankY - 26, -- 1820
			toColor(PALETTE.xuanInkSub), -- 1820
			0, -- 1820
			0.5, -- 1820
			"Left", -- 1820
			0.6, -- 1820
			0.86, -- 1820
			0 -- 1820
		) -- 1820
	else -- 1820
		texts:put( -- 1822
			"sm", -- 1822
			"肆拾贰", -- 1822
			inX + 20, -- 1822
			blankY, -- 1822
			toColor(PALETTE.rouge), -- 1822
			0, -- 1822
			0.5, -- 1822
			"Left", -- 1822
			1, -- 1822
			0.92, -- 1822
			0 -- 1822
		) -- 1822
		uiInkDraw:drawSegment( -- 1823
			Vec2(inX + 94, blankY - 7), -- 1823
			Vec2(inX + inW - 116, blankY - 7), -- 1823
			0.95, -- 1823
			toColor(PALETTE.xuanInkSub, 155 * pulse) -- 1823
		) -- 1823
		texts:put( -- 1824
			"xs", -- 1824
			"（空行留待）", -- 1824
			inX + inW - 104, -- 1824
			blankY, -- 1824
			toColor(PALETTE.xuanInkSub), -- 1824
			0, -- 1824
			0.5, -- 1824
			"Left", -- 1824
			1, -- 1824
			0.82 * pulse, -- 1824
			0 -- 1824
		) -- 1824
	end -- 1824
	if p.phase == "tower-end" then -- 1828
		local signY = inY + 46 -- 1829
		texts:put( -- 1830
			"banner", -- 1830
			"向西守望", -- 1830
			midX - 18, -- 1830
			signY, -- 1830
			toColor(PALETTE.xuanInk), -- 1830
			0.5, -- 1830
			0.5, -- 1830
			"Center", -- 1830
			6.5, -- 1830
			0.92, -- 1830
			0 -- 1830
		) -- 1830
		drawLoneSeal( -- 1831
			uiInkDraw, -- 1831
			art, -- 1831
			texts, -- 1831
			"reg_lone_seal", -- 1831
			midX + 86, -- 1831
			signY, -- 1831
			22, -- 1831
			42, -- 1831
			"守", -- 1831
			"望", -- 1831
			PALETTE.sealRed, -- 1831
			PALETTE.sealText, -- 1831
			0.92, -- 1831
			4 -- 1831
		) -- 1831
		drawSilkVeil( -- 1833
			uiDraw, -- 1833
			art, -- 1833
			"reg_hint_veil", -- 1833
			midX, -- 1833
			cy - 28, -- 1833
			390, -- 1833
			32, -- 1833
			PALETTE.inkWash, -- 1833
			0.72, -- 1833
			0 -- 1833
		) -- 1833
		local rawEndHint = assistHintsEnabled and (inputMode == "kbm" and "按 E / 左键继续     ·     Esc 暂歇" or "按 E 再次启程     ·     Esc 暂歇") or "Esc 暂歇" -- 1834
		local endHint = getActiveTarget():adaptHintSentence(rawEndHint, inputMode, gamepadLayout) -- 1837
		texts:put( -- 1838
			"xs", -- 1838
			endHint, -- 1838
			midX, -- 1838
			cy - 28, -- 1838
			toColor(PALETTE.textMid), -- 1838
			0.5, -- 1838
			0.5, -- 1838
			"Center", -- 1838
			1.6, -- 1838
			0.92, -- 1838
			0.08 -- 1838
		) -- 1838
	end -- 1838
end -- 1745
function NarrativeRenderer.prototype.drawAreaBanner(self, uiDraw, uiInkDraw, art, texts, roomKey, w, h) -- 1842
	local theme = themeOf(roomKey) -- 1851
	local t = self.bannerT / self.bannerMax -- 1852
	local alpha = 1 -- 1853
	if t > 0.82 then -- 1854
		alpha = (1 - t) / 0.18 -- 1855
	elseif t < 0.28 then -- 1856
		alpha = t / 0.28 -- 1857
	end -- 1857
	local cx = w * 0.5 -- 1859
	local cy = h * 0.77 -- 1860
	local spread = math.min(1, alpha * 1.15) -- 1861
	drawSilkVeil( -- 1864
		uiDraw, -- 1864
		art, -- 1864
		"banner_veil", -- 1864
		cx, -- 1864
		cy - 2, -- 1864
		480 * spread + 100, -- 1864
		92, -- 1864
		PALETTE.inkWash, -- 1864
		0.76 * alpha, -- 1864
		-1 -- 1864
	) -- 1864
	drawMistCurve( -- 1865
		art, -- 1865
		"banner_mist", -- 1865
		cx, -- 1865
		cy + 4, -- 1865
		460 * spread, -- 1865
		72, -- 1865
		theme.accent, -- 1865
		0.28 * alpha, -- 1865
		0 -- 1865
	) -- 1865
	drawHairline( -- 1866
		uiInkDraw, -- 1866
		art, -- 1866
		"banner_line", -- 1866
		cx, -- 1866
		cy - 16, -- 1866
		320 * spread, -- 1866
		PALETTE.silkLine, -- 1866
		0.64 * alpha, -- 1866
		false, -- 1866
		2 -- 1866
	) -- 1866
	local sep = " · " -- 1869
	local idx = (string.find(theme.titleZh, sep, nil, true) or 0) - 1 -- 1870
	local dotCol = roomKey == "gate" and PALETTE.rouge or PALETTE.silkLine -- 1871
	if theme.backdropKey ~= nil then -- 1872
		texts:put( -- 1873
			"lg", -- 1873
			theme.titleZh, -- 1873
			cx, -- 1873
			cy + 14, -- 1873
			toColor(PALETTE.textBright), -- 1873
			0.5, -- 1874
			0.5, -- 1874
			"Center", -- 1874
			1, -- 1874
			alpha, -- 1874
			0.1 -- 1874
		) -- 1874
	elseif idx > 0 then -- 1875
		local leftPart = __TS__StringSlice(theme.titleZh, 0, idx) -- 1876
		local rightPart = __TS__StringSlice(theme.titleZh, idx + #sep) -- 1877
		local lw = visualTextWidth(leftPart, 42) -- 1878
		local rw = visualTextWidth(rightPart, 42) -- 1879
		local dotGap = 28 -- 1880
		local totalW = lw + rw + dotGap -- 1881
		local leftEdge = cx - totalW * 0.5 -- 1882
		local dotX = leftEdge + lw + dotGap * 0.5 -- 1883
		texts:put( -- 1885
			"banner", -- 1885
			leftPart, -- 1885
			leftEdge, -- 1885
			cy + 14, -- 1885
			toColor(PALETTE.textBright), -- 1885
			0, -- 1885
			0.5, -- 1885
			"Left", -- 1885
			2, -- 1885
			alpha, -- 1885
			0.1 -- 1885
		) -- 1885
		drawBlossomDot( -- 1886
			uiInkDraw, -- 1886
			art, -- 1886
			"banner_mid_dot", -- 1886
			dotX, -- 1886
			cy + 12, -- 1886
			11, -- 1886
			dotCol, -- 1886
			0.92 * alpha, -- 1886
			4 -- 1886
		) -- 1886
		texts:put( -- 1887
			"banner", -- 1887
			rightPart, -- 1887
			dotX + dotGap * 0.5, -- 1887
			cy + 14, -- 1887
			toColor(PALETTE.textBright), -- 1887
			0, -- 1887
			0.5, -- 1887
			"Left", -- 1887
			2, -- 1887
			alpha, -- 1887
			0.1 -- 1887
		) -- 1887
	else -- 1887
		texts:put( -- 1889
			"banner", -- 1889
			theme.titleZh, -- 1889
			cx, -- 1889
			cy + 14, -- 1889
			toColor(PALETTE.textBright), -- 1889
			0.5, -- 1889
			0.5, -- 1889
			"Center", -- 1889
			3, -- 1889
			alpha, -- 1889
			0.1 -- 1889
		) -- 1889
	end -- 1889
	texts:put( -- 1891
		"xs", -- 1891
		(theme.actCode .. "  ·  ") .. theme.volumeTagZh, -- 1891
		cx, -- 1891
		cy - 34, -- 1891
		toColor(PALETTE.textMid), -- 1891
		0.5, -- 1891
		0.5, -- 1891
		"Center", -- 1891
		2.2, -- 1891
		0.82 * alpha, -- 1891
		0.08 -- 1891
	) -- 1891
end -- 1842
return ____exports -- 1842
