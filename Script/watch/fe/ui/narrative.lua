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
end -- 293
function NarrativeRenderer.prototype.onEnterRoom(self, roomKey, preserveCarryOver) -- 337
	if preserveCarryOver == nil then -- 337
		preserveCarryOver = false -- 337
	end -- 337
	local canCarry = preserveCarryOver and self.activeLine ~= nil and self.activeLine.id ~= "D23" and self.activeLineT > 0.25 and self.activeLineElapsed > 0.12 and roomKey ~= "gate" and roomKey ~= "tower" and roomKey ~= "museum" and roomKey ~= "prologue" -- 338
	self.lastRoomKey = roomKey -- 347
	self.bannerT = self.bannerMax -- 348
	self.wipeT = 1 -- 349
	if canCarry and self.activeLine ~= nil then -- 349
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
	if line ~= nil then -- 383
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
	if self.triggeredBeats[beatKey] then -- 412
		return -- 414
	end -- 414
	self.triggeredBeats[beatKey] = true -- 416
	if replaceCurrent or self.isCarryOverLine then -- 416
		self:setActiveLine(nil) -- 418
		self.queuedLines = {} -- 419
	end -- 419
	local i = 0 -- 421
	do -- 421
		i = 0 -- 422
		while i < #lineIds do -- 422
			local d = dialogueById(lineIds[i + 1]) -- 423
			if d ~= nil then -- 423
				if self.activeLine == nil then -- 423
					self:setActiveLine(d) -- 426
				else -- 426
					local ____self_queuedLines_0 = self.queuedLines -- 426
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
	if txt ~= nil and txt ~= "" then -- 435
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
	if events ~= nil then -- 445
		if events.knockPulse then -- 445
			self:showMuteCaption("knockTwo", 1.8) -- 450
		end -- 450
		if events.cartJustDocked then -- 450
			self:showMuteCaption("cartDock", 2) -- 453
		end -- 453
		if events.bottleLanded then -- 453
			local isBasin = (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 -- 456
			self:showMuteCaption(isBasin and "basinRing" or "brickClink", 2) -- 457
		end -- 457
		local ei = 0 -- 459
		do -- 459
			ei = 0 -- 460
			while ei < #events.rawEvents do -- 460
				local ev = events.rawEvents[ei + 1] -- 461
				if ev.name == "storyBeat" and ev.data.beat == "tower_door" then -- 461
					self:showMuteCaption("knockReply", 2) -- 463
				end -- 463
				ei = ei + 1 -- 460
			end -- 460
		end -- 460
	end -- 460
	if p.flash ~= "" and p.flash ~= self.lastFlashSeen then -- 460
		self.lastFlashSeen = p.flash -- 468
		if (string.find(p.flash, "枯枝", nil, true) or 0) - 1 >= 0 then -- 468
			self:showMuteCaption("twigSnap", 1.8) -- 470
		elseif (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 then -- 470
			self:showMuteCaption("basinRing", 1.8) -- 472
		elseif (string.find(p.flash, "砖", nil, true) or 0) - 1 >= 0 and key == "village" then -- 472
			self:showMuteCaption("brickClink", 1.8) -- 474
		end -- 474
	end -- 474
	local calmingNow = p.escort.state == "calming" -- 479
	if calmingNow and not self.lastEscortCalming then -- 479
		self:showMuteCaption("knockTwo", 2) -- 481
		self.triggeredBeats.calming_d04 = false -- 482
		self:triggerOnce("calming_d04", {"D04"}, true) -- 483
	end -- 483
	self.lastEscortCalming = calmingNow -- 485
	if key == "prologue" then -- 485
		if p.phase == "prologue-wake" then -- 485
			if p.introTick < 120 then -- 485
				self:triggerOnce("p0_wake_father", {"D30"}, true) -- 491
			else -- 491
				self:triggerOnce("p0_wake_mother", {"D31"}, true) -- 493
			end -- 493
		elseif p.phase == "prologue-shadow" then -- 493
			if p.introTick < 90 then -- 493
				self:triggerOnce("p0_shadow_call", {"D32"}, true) -- 497
			else -- 497
				self:triggerOnce("p0_shadow_raider", {"D33"}, true) -- 499
			end -- 499
		elseif p.phase == "prologue-escape" then -- 499
			self:triggerOnce("p0_shadow_raider", {"D33"}) -- 502
			self:triggerOnce("p0_escape_cry", {"D34"}) -- 503
		elseif p.phase == "prologue-hide" then -- 503
			self.queuedLines = {} -- 506
			if self.activeLine ~= nil and self.activeLine.id ~= "D34" then -- 506
				self:setActiveLine(nil) -- 508
			elseif self.activeLine ~= nil and self.activeLineT > 0.65 then -- 508
				self.activeLineT = 0.65 -- 510
			end -- 510
		elseif p.phase == "prologue-wait" then -- 510
			self:triggerOnce("p1_call", {"D35", "D36"}, true) -- 513
		elseif p.phase == "prologue-give" then -- 513
			self:triggerOnce("p2_give", {"D01", "D02", "D03"}, true) -- 516
		elseif p.phase == "prologue-follow" then -- 516
			if interactPressed and px >= ox + 420 and px <= ox + 560 and math.abs(p.player.y) < 20 then -- 516
				self:triggerOnce("p3_well", {"D21", "D22"}, true) -- 520
			end -- 520
			if interactPressed and px <= ox + 175 and math.abs(p.player.y) < 20 then -- 520
				self:triggerOnce("opt_pinwheel", {"OPT_PINWHEEL"}, true) -- 524
			end -- 524
		end -- 524
		return -- 527
	end -- 527
	if key == "s1-crossroad" then -- 527
		if px < ox + 260 then -- 527
			self:triggerOnce("s1_standoff", {"D23", "D24"}) -- 532
		elseif px >= ox + 380 and self.activeLine ~= nil and self.activeLine.id == "D23" then -- 532
			self:setActiveLine(nil) -- 535
			self.queuedLines = {} -- 536
		end -- 536
		if px >= ox + 920 then -- 536
			self:triggerOnce("s1_after_fight", {"D40", "D41"}) -- 539
		end -- 539
		return -- 541
	end -- 541
	if key == "s2-drygoods" then -- 541
		local boardOpen = false -- 545
		local bi = 0 -- 546
		do -- 546
			bi = 0 -- 547
			while bi < #p.boxes do -- 547
				if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then -- 547
					boardOpen = true -- 549
					break -- 550
				end -- 550
				bi = bi + 1 -- 547
			end -- 547
		end -- 547
		if not boardOpen and px >= ox + 290 and px <= ox + 520 then -- 547
			self:triggerOnce("s2_hint_board", {"D05"}) -- 554
		end -- 554
		if boardOpen and not self.lastS2BoardOpen then -- 554
			self:showMuteCaption("boardDrop", 2) -- 557
			self:triggerOnce("s2_board_drop", {"D42"}, true) -- 558
		end -- 558
		if boardOpen and interactPressed and px >= ox + 470 and px <= ox + 640 and math.abs(p.player.y) < 20 then -- 558
			self:triggerOnce("opt_shadowdisc", {"OPT_SHADOWDISC"}, true) -- 562
		end -- 562
		if interactPressed and px >= ox + 1280 and px <= ox + 1440 and math.abs(p.player.y) < 20 then -- 562
			self:triggerOnce("opt_needlebox", {"OPT_NEEDLEBOX"}, true) -- 566
		end -- 566
		self.lastS2BoardOpen = boardOpen -- 568
		return -- 569
	end -- 569
	if key == "s3-archway" then -- 569
		if px >= ox + 660 and p.partner.alive and math.abs(p.partner.x - px) <= 150 then -- 569
			self:triggerOnce("s3_rejoin", {"D06"}) -- 574
		end -- 574
		return -- 576
	end -- 576
	if key == "c1-yard" then -- 576
		if px >= ox + 220 and px <= ox + 640 then -- 576
			self:triggerOnce("c1_enter", {"C1A", "C1B"}) -- 581
		end -- 581
		local latchRaised = p.run.c1Latch == true -- 583
		if latchRaised and not self.lastC1LatchRaised then -- 583
			self:showMuteCaption("latchOpen", 2) -- 585
			self:triggerOnce("c1_latch", {"C1C"}, true) -- 586
		end -- 586
		self.lastC1LatchRaised = latchRaised -- 588
		return -- 589
	end -- 589
	if key == "c2-granary" then -- 589
		if not p.cartDocked and px >= ox + 260 then -- 589
			self:triggerOnce("c2_groove", {"D07", "D43"}) -- 594
		end -- 594
		if p.cartDocked and not self.lastCartDocked then -- 594
			self:showMuteCaption("latchOpen", 2) -- 597
			self:triggerOnce("c2_docked", {"D08"}, true) -- 598
		end -- 598
		self.lastCartDocked = p.cartDocked -- 600
		return -- 601
	end -- 601
	if key == "gate" then -- 601
		if p.phase == "gate-idle" then -- 601
			self.gateHoldCleared = false -- 606
			self:triggerOnce("g1_winch", {"D59", "D60"}) -- 608
		elseif p.phase == "gate-hold" then -- 608
			if not self.gateHoldCleared then -- 608
				self.gateHoldCleared = true -- 612
				self:setActiveLine(nil) -- 613
				self.queuedLines = {} -- 614
			end -- 614
			if p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp then -- 614
				self:triggerOnce("g2_wound", {"GATE_WOUND"}, true) -- 617
			end -- 617
		elseif p.phase == "gate-send" then -- 617
			self:triggerOnce("g3_farewell", {"D10", "D45"}, true) -- 621
		elseif p.phase == "gate-farewell" or p.phase == "gate-count" then -- 621
			if self.activeLine ~= nil then -- 621
				self:setActiveLine(nil) -- 625
				self.queuedLines = {} -- 626
			end -- 626
		elseif p.phase == "gate-wait" then -- 626
			self:triggerOnce("g4_reunion_call", {"D48", "D49"}, true) -- 629
		elseif p.phase == "gate-hand" then -- 629
			if self.activeLine ~= nil then -- 629
				self:setActiveLine(nil) -- 632
				self.queuedLines = {} -- 633
			end -- 633
		end -- 633
		return -- 636
	end -- 636
	if key == "gatepath" then -- 636
		self:triggerOnce("g06_north", {"G06A", "G06B"}) -- 640
		local carryingNow = p.phase == "gatepath-carry" or p.carryOn -- 641
		if carryingNow and not self.lastGatepathCarry then -- 641
			self:triggerOnce("g06_carry", {"G06C", "D51", "D52"}, true) -- 643
		end -- 643
		self.lastGatepathCarry = carryingNow -- 645
		return -- 646
	end -- 646
	if key == "escort1" then -- 646
		if px >= ox + 170 and px <= ox + 460 then -- 646
			self:triggerOnce("e1_start", {"E1A", "E1B"}) -- 652
		end -- 652
		return -- 654
	end -- 654
	if key == "escort2" then -- 654
		if px >= ox + 220 and px <= ox + 520 then -- 654
			self:triggerOnce("e2_granary", {"E2A", "E2B"}) -- 659
		end -- 659
		return -- 661
	end -- 661
	if key == "escort3" then -- 661
		if px >= ox + 440 and px <= ox + 710 then -- 661
			self:triggerOnce("e3_bench_rest", {"E3A", "E3B"}) -- 666
		end -- 666
		if events ~= nil and events.benchCrafted then -- 666
			local lineId = p.run.story.craftedWeapon == "lantern_gun" and "E3C_LANTERN" or "E3C" -- 669
			self:triggerOnce("e3_bench_crafted", {lineId}, true) -- 670
		end -- 670
		return -- 672
	end -- 672
	if key == "escort4" then -- 672
		if px >= ox + 190 and px <= ox + 460 then -- 672
			self:triggerOnce("e4_cliff", {"E4A", "E4B"}) -- 677
		end -- 677
		return -- 679
	end -- 679
	if key == "escort5" then -- 679
		if px >= ox + 180 and px <= ox + 420 then -- 679
			self:triggerOnce("e5_dawn", {"E5A", "E5B"}) -- 684
		end -- 684
		return -- 686
	end -- 686
	if key == "outside" then -- 686
		if px >= ox + 760 and px <= ox + 1020 then -- 686
			self:triggerOnce("o3_salt_wind", {"O3_WIND"}) -- 692
		end -- 692
		if interactPressed and px >= ox + 830 and px <= ox + 950 and math.abs(p.player.y) < 20 then -- 692
			self:triggerOnce("opt_shell", {"OPT_SHELL"}, true) -- 695
		end -- 695
		return -- 697
	end -- 697
	if key == "village" then -- 697
		if not p.passed and px >= ox + 170 and px <= ox + 420 then -- 697
			self:triggerOnce("v1_scav_motives", {"V1_SCAV"}) -- 703
		end -- 703
		if p.passed and px >= ox + 550 and px <= ox + 690 then -- 703
			self:triggerOnce("v3_grate_ask", {"D27"}) -- 707
			if interactPressed and self.triggeredBeats.v3_grate_ask then -- 707
				self:triggerOnce("v3_grate_reply", {"D28", "D29"}, true) -- 709
			end -- 709
		end -- 709
		return -- 712
	end -- 712
	if key == "forest" then -- 712
		local waterBeat = events ~= nil and __TS__ArraySome( -- 717
			events.storyBeats, -- 717
			function(____, b) return b.beat == "water_lantern" end -- 717
		) -- 717
		if waterBeat or px >= ox + 1190 then -- 717
			self:triggerOnce("f4_creek_lamp", {"F4_CREEK"}) -- 719
		end -- 719
		if interactPressed and px >= ox + 300 and px <= ox + 400 and p.player.crouch then -- 719
			self:triggerOnce("opt_hollow", {"OPT_HOLLOW"}, true) -- 722
		end -- 722
		return -- 724
	end -- 724
	if key == "tower" then -- 724
		if p.phase == "tower-wait" and interactPressed and px >= ox + 300 and px <= ox + 385 then -- 724
			self:triggerOnce("opt_lantern", {"OPT_LANTERN"}, true) -- 730
		elseif p.phase == "tower-enter" then -- 730
			self:triggerOnce("t2_knock", {"D14", "D15"}, true) -- 733
		elseif p.phase == "tower-desk" then -- 733
			if p.storyRoute == "soldier" then -- 733
				self:triggerOnce("t3_soldier_talk", { -- 736
					"D53", -- 736
					"D54", -- 736
					"D16", -- 736
					"D17", -- 736
					"D63", -- 736
					"D64" -- 736
				}) -- 736
			else -- 736
				self:triggerOnce("t3_child_talk", { -- 738
					"D16", -- 738
					"D17", -- 738
					"D63", -- 738
					"D64", -- 738
					"D18", -- 738
					"D19" -- 738
				}) -- 738
			end -- 738
		elseif p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 then -- 738
			self:triggerOnce("t3_reunion_end", {"D55", "D56", "D65"}, true) -- 742
		end -- 742
	end -- 742
end -- 442
function NarrativeRenderer.prototype.speakerWorldX(self, p, line) -- 747
	local sp = speakerIdOf(line) -- 748
	if sp == "zhoushu" then -- 748
		if not p.childMode then -- 748
			return p.player.x -- 750
		end -- 750
		return p.partner.alive and p.partner.x or nil -- 751
	end -- 751
	if sp == "xiaoman" then -- 751
		if p.childMode then -- 751
			return p.player.x -- 754
		end -- 754
		if p.carryOn then -- 754
			return p.player.x -- 755
		end -- 755
		return p.partner.alive and p.partner.x or p.player.x -- 756
	end -- 756
	if sp == "raider" then -- 756
		local bestX -- 759
		local bestDist = 1000000000 -- 760
		local i = 0 -- 761
		do -- 761
			i = 0 -- 762
			while i < #p.enemies do -- 762
				local e = p.enemies[i + 1] -- 763
				if e.alive then -- 763
					local d = math.abs(e.x - p.player.x) -- 765
					if d < bestDist then -- 765
						bestDist = d -- 767
						bestX = e.x -- 768
					end -- 768
				end -- 768
				i = i + 1 -- 762
			end -- 762
		end -- 762
		return bestX -- 772
	end -- 772
	if sp == "scavenger" then -- 772
		return p.scavX > 0 and p.scavX or p.ox + 520 -- 775
	end -- 775
	if sp == "guard" then -- 775
		return p.ox + 600 -- 778
	end -- 778
	return nil -- 780
end -- 747
function NarrativeRenderer.prototype.update(self, dt, p, events, interactPressed, audio) -- 783
	if interactPressed == nil then -- 783
		interactPressed = false -- 783
	end -- 783
	self.time = self.time + dt -- 784
	if self.lastRoomKey ~= p.room.key then -- 784
		self:onEnterRoom(p.room.key) -- 786
	end -- 786
	if self.muteCaptionT > 0 then -- 786
		self.muteCaptionT = math.max(0, self.muteCaptionT - dt) -- 789
	end -- 789
	if self.activeLine ~= nil then -- 789
		self.activeLineElapsed = self.activeLineElapsed + dt -- 792
		self.activeLineT = self.activeLineT - dt -- 793
		if self.activeLineT <= 0 then -- 793
			local next = table.remove(self.queuedLines, 1) -- 795
			self:setActiveLine(next) -- 796
		end -- 796
	end -- 796
	self:stepScriptedBeats(p, events, interactPressed) -- 799
	if audio ~= nil and self.activeLine ~= nil and self.activeLineSeq ~= self.lastCuedSeq then -- 799
		self.lastCuedSeq = self.activeLineSeq -- 803
		if self.activeLine.voiced ~= true then -- 803
			audio:playDialogueCue( -- 805
				speakerIdOf(self.activeLine), -- 806
				self:speakerWorldX(p, self.activeLine), -- 807
				self.activeLine.urgent == true -- 808
			) -- 808
		end -- 808
	end -- 808
	local wantCinema = p.room.key == "prologue" and p.phase == "prologue-give" or p.room.key == "gate" and (p.phase == "gate-farewell" or p.phase == "gate-count" or p.phase == "gate-wait" or p.phase == "gate-hand") or p.reloadOpen or (p.room.key == "tower" or p.room.key == "museum") and p.phase ~= "tower-wait" -- 813
	local target = wantCinema and 1 or 0 -- 818
	self.letterbox = self.letterbox + (target - self.letterbox) * math.min(1, dt * 4.5) -- 819
	if p.room.key == "tower" and p.phase ~= "tower-wait" then -- 819
		self.bannerT = 0 -- 823
	end -- 823
	if p.room.key == "prologue" then -- 823
		if self.lastProloguePhase == "prologue-give" and p.phase == "prologue-follow" then -- 823
			self.notePeekT = 2.8 -- 828
		end -- 828
		self.lastProloguePhase = p.phase -- 830
	end -- 830
	if self.notePeekT > 0 then -- 830
		self.notePeekT = math.max(0, self.notePeekT - dt) -- 833
	end -- 833
	if self.bannerT > 0 then -- 833
		self.bannerT = math.max(0, self.bannerT - dt) -- 836
	end -- 836
	if self.wipeT > 0 then -- 836
		self.wipeT = math.max(0, self.wipeT - dt * 2.4) -- 839
	end -- 839
	if self.guideChangeT > 0 then -- 839
		self.guideChangeT = math.max(0, self.guideChangeT - dt) -- 842
	end -- 842
	if self.roleSwitchT > 0 then -- 842
		self.roleSwitchT = math.max(0, self.roleSwitchT - dt) -- 845
	end -- 845
end -- 783
function NarrativeRenderer.prototype.draw(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, cam, uiScale, worldPromptActive, in3D, hasRouteTrackTop, precomputedGuide) -- 849
	if assistHintsEnabled == nil then -- 849
		assistHintsEnabled = true -- 858
	end -- 858
	if inputMode == nil then -- 858
		inputMode = "kbm" -- 859
	end -- 859
	if gamepadLayout == nil then -- 859
		gamepadLayout = "xbox" -- 860
	end -- 860
	if safe == nil then -- 860
		safe = ZERO_SAFE_INSETS -- 861
	end -- 861
	if uiScale == nil then -- 861
		uiScale = 1 -- 863
	end -- 863
	if worldPromptActive == nil then -- 863
		worldPromptActive = false -- 864
	end -- 864
	if in3D == nil then -- 864
		in3D = false -- 865
	end -- 865
	if hasRouteTrackTop == nil then -- 865
		hasRouteTrackTop = false -- 866
	end -- 866
	if self.letterbox > 0.01 then -- 866
		local barH = math.floor(70 * self.letterbox + 0.5) -- 871
		uiDraw:drawRect( -- 872
			Rect(0, h - barH, w, barH), -- 872
			Color(8, 10, 16, 242) -- 872
		) -- 872
		uiDraw:drawRect( -- 873
			Rect(0, 0, w, barH), -- 873
			Color(8, 10, 16, 242) -- 873
		) -- 873
		uiInkDraw:drawSegment( -- 874
			Vec2(0, h - barH), -- 874
			Vec2(w, h - barH), -- 874
			0.7, -- 874
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 874
		) -- 874
		uiInkDraw:drawSegment( -- 875
			Vec2(0, barH), -- 875
			Vec2(w, barH), -- 875
			0.7, -- 875
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 875
		) -- 875
	end -- 875
	if not in3D and p.room.key == "gate" and p.phase == "gate-count" then -- 875
		self:drawGateCountOverlay( -- 880
			uiDraw, -- 880
			uiInkDraw, -- 880
			art, -- 880
			texts, -- 880
			p, -- 880
			w, -- 880
			h -- 880
		) -- 880
	end -- 880
	local showRegistry = not in3D and p.room.key == "tower" and (p.phase == "tower-end" or p.phase == "tower-given" and p.phaseTick >= 120) -- 884
	if showRegistry then -- 884
		self:drawTowerRegistryCard( -- 886
			uiDraw, -- 886
			uiInkDraw, -- 886
			uiGlow, -- 886
			art, -- 886
			texts, -- 886
			p, -- 886
			w, -- 886
			h, -- 886
			assistHintsEnabled, -- 886
			inputMode, -- 886
			gamepadLayout -- 886
		) -- 886
	end -- 886
	if not p.paused and not showRegistry then -- 886
		if cam ~= nil and self.letterbox < 0.35 then -- 886
			self:drawDiscoveryMarkers( -- 892
				uiDraw, -- 892
				uiInkDraw, -- 892
				uiGlow, -- 892
				art, -- 892
				texts, -- 892
				p, -- 892
				cam, -- 892
				uiScale, -- 892
				assistHintsEnabled, -- 892
				inputMode, -- 892
				gamepadLayout, -- 892
				w, -- 892
				h, -- 892
				safe -- 892
			) -- 892
		end -- 892
		self:drawGuidanceStrip( -- 894
			uiDraw, -- 894
			uiInkDraw, -- 894
			uiGlow, -- 894
			art, -- 894
			texts, -- 894
			p, -- 894
			w, -- 894
			h, -- 894
			assistHintsEnabled, -- 894
			inputMode, -- 894
			gamepadLayout, -- 894
			safe, -- 894
			hasRouteTrackTop, -- 894
			precomputedGuide -- 894
		) -- 894
		self:drawDialogueStrip( -- 895
			uiDraw, -- 895
			uiInkDraw, -- 895
			uiGlow, -- 895
			art, -- 895
			texts, -- 895
			p, -- 895
			w, -- 895
			h, -- 895
			inputMode, -- 895
			safe, -- 895
			cam, -- 895
			uiScale, -- 895
			worldPromptActive -- 895
		) -- 895
		if self.notePeekT > 0 and p.room.key == "prologue" and p.phase == "prologue-follow" then -- 895
			self:drawNeedleNotePeek( -- 897
				uiDraw, -- 897
				uiInkDraw, -- 897
				art, -- 897
				texts, -- 897
				w, -- 897
				h, -- 897
				safe -- 897
			) -- 897
		end -- 897
	end -- 897
	if self.bannerT > 0 and not p.paused then -- 897
		self:drawAreaBanner( -- 903
			uiDraw, -- 903
			uiInkDraw, -- 903
			art, -- 903
			texts, -- 903
			p.room.key, -- 903
			w, -- 903
			h -- 903
		) -- 903
	end -- 903
	if self.wipeT > 0.01 then -- 903
		local k = math.min(1, self.wipeT * (in3D and 0.95 or 1.15)) -- 908
		local a = math.floor((in3D and 196 or 255) * k * k + 0.5) -- 909
		uiDraw:drawRect( -- 910
			Rect(0, 0, w, h), -- 910
			Color(9, 11, 17, a) -- 910
		) -- 910
		if not in3D then -- 910
			art:tryPlace( -- 912
				"ink_petal_mist", -- 912
				"wipe_mist", -- 912
				w * 0.5, -- 912
				h * 0.5, -- 912
				w * 0.65, -- 912
				h * 0.65, -- 912
				{ -- 912
					color = toColor(PALETTE.inkMist), -- 913
					opacity = 0.2 * self.wipeT, -- 913
					layer = 5 -- 913
				} -- 913
			) -- 913
		end -- 913
	end -- 913
end -- 849
function NarrativeRenderer.prototype.drawCutsceneDialogue(self, uiDraw, uiInkDraw, art, texts, p, w, h, safe, uiGlow) -- 924
	if safe == nil then -- 924
		safe = ZERO_SAFE_INSETS -- 932
	end -- 932
	if p.paused then -- 932
		return -- 936
	end -- 936
	local key = p.room.key -- 938
	local allowDialogue = key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide" and self.activeLine ~= nil and self.activeLine.id == "D34" or p.phase == "prologue-give") or key == "gate" and p.phase == "gate-wait" or key == "tower" and p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 -- 939
	local cx = w * 0.5 -- 949
	local cy = (key == "gate" and p.phase == "gate-wait" and 78 or 54) + safe.bottom * 0.5 -- 950
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 950
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 953
		local capY = cy + 52 -- 954
		drawSilkVeil( -- 955
			uiDraw, -- 955
			art, -- 955
			"cut_mute_veil", -- 955
			cx, -- 955
			capY, -- 955
			172, -- 955
			26, -- 955
			PALETTE.inkWarm, -- 955
			0.76 * capAlpha, -- 955
			0 -- 955
		) -- 955
		texts:put( -- 956
			"xs", -- 956
			self.muteCaption, -- 956
			cx, -- 956
			capY, -- 956
			toColor(PALETTE.amberCore), -- 956
			0.5, -- 956
			0.5, -- 956
			"Center", -- 956
			1.4, -- 956
			0.94 * capAlpha, -- 956
			0.08 -- 956
		) -- 956
	end -- 956
	if not allowDialogue or self.activeLine == nil then -- 956
		return -- 960
	end -- 960
	self.lastRenderMode = "cinematic" -- 962
	local sp = speakerIdOf(self.activeLine) -- 963
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 964
	____exports.drawCinematicDialoguePanel( -- 965
		uiDraw, -- 965
		uiInkDraw, -- 965
		uiGlow, -- 965
		art, -- 965
		texts, -- 965
		{ -- 965
			speaker = sp, -- 966
			who = self.activeLine.who, -- 967
			text = self.activeLine.text, -- 968
			urgent = self.activeLine.urgent == true, -- 969
			alpha = fadeOut, -- 970
			elapsed = self.activeLineElapsed, -- 971
			cx = cx, -- 972
			cy = cy, -- 973
			maxW = w - 56 - safe.left - safe.right, -- 974
			slotPrefix = "cut_dlg", -- 975
			pulsePhase = self.time -- 976
		} -- 976
	) -- 976
end -- 924
function NarrativeRenderer.prototype.isCombatNoiseFlash(self, fl) -- 981
	return fl == "命中" or fl == "打空" or fl == "翻滚" or fl == "翻滚结束" or (string.find(fl, "敌兵出现", nil, true) or 0) - 1 == 0 or (string.find(fl, "盾面挡下", nil, true) or 0) - 1 == 0 -- 982
end -- 981
function NarrativeRenderer.prototype.isKeyHintSegment(self, seg) -- 990
	return (string.find(seg, "按 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "点 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Shift", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Ctrl", nil, true) or 0) - 1 >= 0 or (string.find(seg, "A/D", nil, true) or 0) - 1 >= 0 or (string.find(seg, "限时", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 再玩", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拉开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 敲", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 递", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 送", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 交", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拿", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 选", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 1", nil, true) or 0) - 1 >= 0 -- 991
end -- 990
function NarrativeRenderer.prototype.stripKeyHintClause(self, fl) -- 1013
	if not self:isKeyHintSegment(fl) then -- 1013
		return fl -- 1015
	end -- 1015
	local parts = __TS__StringSplit(fl, " · ") -- 1017
	if #parts <= 1 then -- 1017
		return "" -- 1019
	end -- 1019
	local kept = {} -- 1021
	local i = 0 -- 1022
	do -- 1022
		i = 0 -- 1023
		while i < #parts do -- 1023
			local seg = __TS__StringTrim(parts[i + 1]) -- 1024
			if seg ~= "" and not self:isKeyHintSegment(seg) then -- 1024
				kept[#kept + 1] = seg -- 1026
			end -- 1026
			i = i + 1 -- 1023
		end -- 1023
	end -- 1023
	return table.concat(kept, " · ") -- 1029
end -- 1013
function NarrativeRenderer.prototype.splitInlineKeySegments(self, text) -- 1032
	local out = {} -- 1033
	local cursor = 0 -- 1034
	while cursor < #text do -- 1034
		local lb = (string.find( -- 1036
			text, -- 1036
			"[", -- 1036
			math.max(cursor + 1, 1), -- 1036
			true -- 1036
		) or 0) - 1 -- 1036
		if lb < 0 then -- 1036
			out[#out + 1] = { -- 1038
				isKey = false, -- 1038
				value = __TS__StringSlice(text, cursor) -- 1038
			} -- 1038
			break -- 1039
		end -- 1039
		local rb = (string.find( -- 1041
			text, -- 1041
			"]", -- 1041
			math.max(lb + 1 + 1, 1), -- 1041
			true -- 1041
		) or 0) - 1 -- 1041
		if rb < 0 or rb - lb - 1 <= 0 or rb - lb - 1 > 16 then -- 1041
			out[#out + 1] = { -- 1043
				isKey = false, -- 1043
				value = __TS__StringSlice(text, cursor) -- 1043
			} -- 1043
			break -- 1044
		end -- 1044
		if lb > cursor then -- 1044
			out[#out + 1] = { -- 1047
				isKey = false, -- 1047
				value = __TS__StringSlice(text, cursor, lb) -- 1047
			} -- 1047
		end -- 1047
		out[#out + 1] = { -- 1049
			isKey = true, -- 1049
			value = __TS__StringSlice(text, lb + 1, rb) -- 1049
		} -- 1049
		cursor = rb + 1 -- 1050
	end -- 1050
	return out -- 1052
end -- 1032
function NarrativeRenderer.prototype.measureInlineSegments(self, segs, fontSize) -- 1055
	local total = 0 -- 1056
	local i = 0 -- 1057
	do -- 1057
		i = 0 -- 1058
		while i < #segs do -- 1058
			local seg = segs[i + 1] -- 1059
			if seg.isKey then -- 1059
				total = total + (math.max( -- 1061
					24, -- 1061
					visualTextWidth(seg.value, 14) + 14 -- 1061
				) + 6) -- 1061
			else -- 1061
				total = total + visualTextWidth(seg.value, fontSize) -- 1063
			end -- 1063
			i = i + 1 -- 1058
		end -- 1058
	end -- 1058
	return total -- 1066
end -- 1055
function NarrativeRenderer.prototype.drawInlineSegments(self, uiInkDraw, texts, segs, startX, cy, bucket, fontSize, accent, textCol, alpha, urgent) -- 1069
	local x = startX -- 1082
	local i = 0 -- 1083
	do -- 1083
		i = 0 -- 1084
		while i < #segs do -- 1084
			local seg = segs[i + 1] -- 1085
			if seg.isKey then -- 1085
				local kw = math.max( -- 1087
					24, -- 1087
					visualTextWidth(seg.value, 14) + 14 -- 1087
				) -- 1087
				drawSilkKeycap( -- 1088
					uiInkDraw, -- 1088
					texts, -- 1088
					x + 3, -- 1088
					cy - 10, -- 1088
					kw, -- 1088
					20, -- 1088
					seg.value, -- 1088
					accent, -- 1088
					alpha, -- 1088
					urgent -- 1088
				) -- 1088
				x = x + (kw + 6) -- 1089
			elseif seg.value ~= "" then -- 1089
				texts:put( -- 1091
					bucket, -- 1091
					seg.value, -- 1091
					x, -- 1091
					cy, -- 1091
					toColor(textCol), -- 1091
					0, -- 1091
					0.5, -- 1091
					"Left", -- 1091
					0.4, -- 1091
					0.98 * alpha, -- 1091
					0.12 -- 1091
				) -- 1091
				x = x + visualTextWidth(seg.value, fontSize) -- 1092
			end -- 1092
			i = i + 1 -- 1084
		end -- 1084
	end -- 1084
end -- 1069
function NarrativeRenderer.prototype.drawPrologueEscapeGuide(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe, guide) -- 1098
	self:drawGuidanceStrip( -- 1112
		uiDraw, -- 1112
		uiInkDraw, -- 1112
		uiGlow, -- 1112
		art, -- 1112
		texts, -- 1112
		p, -- 1112
		w, -- 1112
		h, -- 1112
		true, -- 1112
		inputMode, -- 1112
		gamepadLayout, -- 1112
		safe, -- 1112
		false, -- 1112
		guide, -- 1112
		true -- 1112
	) -- 1112
end -- 1098
function NarrativeRenderer.prototype.drawGuidanceStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, hasRouteTrackTop, precomputedGuide, ignoreLetterbox) -- 1122
	if hasRouteTrackTop == nil then -- 1122
		hasRouteTrackTop = false -- 1135
	end -- 1135
	if ignoreLetterbox == nil then -- 1135
		ignoreLetterbox = false -- 1137
	end -- 1137
	if not ignoreLetterbox and self.letterbox > 0.45 then -- 1137
		return -- 1140
	end -- 1140
	if p.craftBench.active or p.reloadOpen and p.room.key ~= "tutorial" then -- 1140
		return -- 1143
	end -- 1143
	local guide = self:resolveGuideWithFlash(p, assistHintsEnabled, precomputedGuide) -- 1145
	if guide.headline == "" then -- 1145
		return -- 1147
	end -- 1147
	local text = assistHintsEnabled and getActiveTarget():adaptHintSentence(guide.headline, inputMode, gamepadLayout) or guide.headline -- 1149
	local hasGateTopHud = p.room.key == "gate" and (p.phase == "gate-idle" or p.phase == "gate-hold" or p.phase == "gate-wait" or p.phase == "gate-hand") -- 1153
	local hasTalentTopHud = #p:getStoryTalentOffers() > 0 and not p.craftBench.active and not p.reloadOpen -- 1154
	if hasTalentTopHud and not guide.urgent then -- 1154
		return -- 1156
	end -- 1156
	local cx = w * 0.5 -- 1159
	local topOffset = hasGateTopHud and 114 or (hasRouteTrackTop and 74 or 46) -- 1160
	local alpha = self.bannerT > 1.8 and not guide.urgent and 0.58 or 0.96 -- 1161
	if not assistHintsEnabled then -- 1161
		local cy = h - topOffset - safe.top -- 1165
		local hasCue = guide.cue ~= "" -- 1166
		local textW = visualTextWidth(text, 15) -- 1167
		local contentW = textW + (hasCue and 36 or 0) -- 1168
		local stripW = math.min( -- 1169
			w - 360 - safe.left - safe.right, -- 1169
			math.max(240, contentW + 76) -- 1169
		) -- 1169
		drawSilkVeil( -- 1170
			uiDraw, -- 1170
			art, -- 1170
			"guide_top_veil", -- 1170
			cx, -- 1170
			cy, -- 1170
			stripW, -- 1170
			30, -- 1170
			guide.urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 1170
			0.68 * alpha, -- 1170
			-1 -- 1170
		) -- 1170
		drawHairline( -- 1171
			uiInkDraw, -- 1171
			art, -- 1171
			"guide_top_line", -- 1171
			cx, -- 1171
			cy + 13, -- 1171
			stripW * 0.56, -- 1171
			guide.urgent and PALETTE.rouge or PALETTE.silkDim, -- 1171
			(guide.urgent and 0.64 or 0.34) * alpha, -- 1171
			false, -- 1171
			2 -- 1171
		) -- 1171
		if hasCue then -- 1171
			local startX = cx - contentW * 0.5 -- 1173
			local cueCol = guide.urgent and PALETTE.rouge or (p.childMode and PALETTE.amber or PALETTE.cyan) -- 1174
			drawBlossomDot( -- 1175
				uiInkDraw, -- 1175
				art, -- 1175
				"guide_cue_dot", -- 1175
				startX + 4, -- 1175
				cy, -- 1175
				8, -- 1175
				cueCol, -- 1175
				0.88 * alpha, -- 1175
				4 -- 1175
			) -- 1175
			texts:put( -- 1176
				"xs", -- 1176
				guide.cue, -- 1176
				startX + 18, -- 1176
				cy, -- 1176
				toColor(guide.urgent and PALETTE.crimsonCore or cueCol), -- 1176
				0.5, -- 1176
				0.5, -- 1176
				"Center", -- 1176
				0, -- 1176
				0.94 * alpha, -- 1176
				0.08 -- 1176
			) -- 1176
			uiInkDraw:drawSegment( -- 1177
				Vec2(startX + 29, cy - 6), -- 1177
				Vec2(startX + 29, cy + 6), -- 1177
				0.65, -- 1177
				toColor(PALETTE.silkDim, 95 * alpha) -- 1177
			) -- 1177
			texts:put( -- 1178
				"xs", -- 1178
				text, -- 1178
				startX + 36, -- 1178
				cy, -- 1178
				toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1178
				0, -- 1178
				0.5, -- 1178
				"Left", -- 1178
				0.6, -- 1178
				0.94 * alpha, -- 1178
				0.08 -- 1178
			) -- 1178
		else -- 1178
			texts:put( -- 1180
				"xs", -- 1180
				text, -- 1180
				cx, -- 1180
				cy, -- 1180
				toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1180
				0.5, -- 1180
				0.5, -- 1180
				"Center", -- 1180
				0.6, -- 1180
				0.92 * alpha, -- 1180
				0.08 -- 1180
			) -- 1180
		end -- 1180
		return -- 1182
	end -- 1182
	if text ~= self.lastGuideText then -- 1182
		if self.lastGuideText ~= "" then -- 1182
			self.guideChangeT = 0.45 -- 1188
		end -- 1188
		self.lastGuideText = text -- 1190
	end -- 1190
	if self.lastActorRole ~= "" and self.lastActorRole ~= guide.actorRole then -- 1190
		self.roleSwitchT = 1.4 -- 1193
	end -- 1193
	self.lastActorRole = guide.actorRole -- 1195
	local changePop = self.guideChangeT > 0 and math.sin(self.guideChangeT / 0.45 * math.pi) or 0 -- 1197
	local cy = h - topOffset - safe.top - changePop * 3.5 -- 1198
	local isChild = guide.actorRole == "xiaoman" -- 1200
	local roleLabel = isChild and "满 · 小满" or "戍 · 周戍" -- 1201
	local roleAccent = isChild and PALETTE.amber or PALETTE.cyan -- 1202
	local cardAccent = guide.urgent and PALETTE.rouge or roleAccent -- 1203
	local roleW = 84 -- 1204
	local cueW = guide.cue ~= "" and 30 or 0 -- 1205
	local hasSteps = guide.stepProgress ~= nil and guide.stepProgress.total > 1 -- 1206
	local stepCount = hasSteps and math.min(6, guide.stepProgress.total) or 0 -- 1207
	local stepW = hasSteps and stepCount * 12 + 38 or 0 -- 1208
	local maxCardW = math.max(360, w - 410 - safe.left - safe.right) -- 1210
	local segs = self:splitInlineKeySegments(text) -- 1211
	local bucket = "sm" -- 1212
	local fontSize = 18 -- 1213
	local textW = self:measureInlineSegments(segs, fontSize) -- 1214
	local chromeW = 16 + roleW + 10 + cueW + (hasSteps and stepW + 14 or 0) + 18 -- 1215
	if chromeW + textW > maxCardW then -- 1215
		bucket = "xs" -- 1217
		fontSize = 15 -- 1218
		textW = self:measureInlineSegments(segs, fontSize) -- 1219
	end -- 1219
	local cardW = math.min( -- 1221
		maxCardW, -- 1221
		math.max(310, chromeW + textW) -- 1221
	) -- 1221
	local cardH = 40 -- 1222
	local leftX = cx - cardW * 0.5 -- 1223
	local botY = cy - cardH * 0.5 -- 1224
	local fillCol = guide.urgent and Color( -- 1227
		36, -- 1228
		16, -- 1228
		20, -- 1228
		math.floor(234 * alpha + 0.5) -- 1228
	) or Color( -- 1228
		12, -- 1229
		16, -- 1229
		24, -- 1229
		math.floor(226 * alpha + 0.5) -- 1229
	) -- 1229
	local borderCol = toColor(cardAccent, (guide.urgent and 215 or 155) * alpha) -- 1230
	uiDraw:drawRect( -- 1231
		Rect(leftX, botY, cardW, cardH), -- 1231
		fillCol, -- 1231
		1, -- 1231
		borderCol -- 1231
	) -- 1231
	uiInkDraw:drawSegment( -- 1232
		Vec2(leftX + 6, botY + cardH - 1), -- 1232
		Vec2(leftX + cardW - 6, botY + cardH - 1), -- 1232
		0.9, -- 1232
		toColor(PALETTE.moonPale, 70 * alpha) -- 1232
	) -- 1232
	uiDraw:drawRect( -- 1235
		Rect(leftX, botY, 3.5, cardH), -- 1235
		toColor(cardAccent, 242 * alpha) -- 1235
	) -- 1235
	if changePop > 0.02 then -- 1235
		fillRadialGlow( -- 1237
			uiGlow, -- 1237
			leftX + 24, -- 1237
			cy, -- 1237
			56, -- 1237
			24, -- 1237
			toColor(cardAccent, 115 * changePop * alpha), -- 1237
			Color(cardAccent.r, cardAccent.g, cardAccent.b, 0), -- 1237
			12 -- 1237
		) -- 1237
	end -- 1237
	local cursorX = leftX + 12 -- 1241
	local switchPulse = self.roleSwitchT > 0 and 0.5 + 0.5 * math.sin(self.time * 10.5) or 0 -- 1242
	local roleBoxH = 24 -- 1243
	local roleBoxY = cy - roleBoxH * 0.5 -- 1244
	local roleBg = self.roleSwitchT > 0 and toColor(roleAccent, (92 + 68 * switchPulse) * alpha) or Color( -- 1245
		20, -- 1247
		26, -- 1247
		36, -- 1247
		math.floor(218 * alpha + 0.5) -- 1247
	) -- 1247
	uiDraw:drawRect( -- 1248
		Rect(cursorX, roleBoxY, roleW, roleBoxH), -- 1248
		roleBg, -- 1248
		self.roleSwitchT > 0 and 1.5 or 0.9, -- 1248
		toColor(roleAccent, (self.roleSwitchT > 0 and 250 or 195) * alpha) -- 1248
	) -- 1248
	if self.roleSwitchT > 0 then -- 1248
		fillRadialGlow( -- 1250
			uiGlow, -- 1250
			cursorX + roleW * 0.5, -- 1250
			cy, -- 1250
			52, -- 1250
			22, -- 1250
			toColor(roleAccent, 95 * switchPulse * alpha), -- 1250
			Color(roleAccent.r, roleAccent.g, roleAccent.b, 0), -- 1250
			12 -- 1250
		) -- 1250
	end -- 1250
	texts:put( -- 1252
		"xs", -- 1252
		roleLabel, -- 1252
		cursorX + roleW * 0.5, -- 1252
		cy, -- 1252
		toColor(isChild and PALETTE.amberCore or PALETTE.cyanCore), -- 1252
		0.5, -- 1252
		0.5, -- 1252
		"Center", -- 1252
		0.6, -- 1252
		0.98 * alpha, -- 1252
		0.08 -- 1252
	) -- 1252
	cursorX = cursorX + (roleW + 10) -- 1253
	if guide.cue ~= "" then -- 1253
		drawDiamond( -- 1257
			uiInkDraw, -- 1257
			cursorX + 9, -- 1257
			cy, -- 1257
			9.5, -- 1257
			9.5, -- 1257
			Color( -- 1257
				16, -- 1257
				20, -- 1257
				30, -- 1257
				math.floor(215 * alpha + 0.5) -- 1257
			), -- 1257
			1, -- 1257
			toColor(cardAccent, 210 * alpha) -- 1257
		) -- 1257
		texts:put( -- 1258
			"xs", -- 1258
			guide.cue, -- 1258
			cursorX + 9, -- 1258
			cy, -- 1258
			toColor(guide.urgent and PALETTE.crimsonCore or cardAccent), -- 1258
			0.5, -- 1258
			0.5, -- 1258
			"Center", -- 1258
			0, -- 1258
			0.98 * alpha, -- 1258
			0.08 -- 1258
		) -- 1258
		cursorX = cursorX + cueW -- 1259
	end -- 1259
	local textCol = guide.urgent and PALETTE.crimsonCore or PALETTE.textBright -- 1263
	self:drawInlineSegments( -- 1264
		uiInkDraw, -- 1264
		texts, -- 1264
		segs, -- 1264
		cursorX, -- 1264
		cy, -- 1264
		bucket, -- 1264
		fontSize, -- 1264
		cardAccent, -- 1264
		textCol, -- 1264
		alpha, -- 1264
		guide.urgent -- 1264
	) -- 1264
	if hasSteps and guide.stepProgress ~= nil then -- 1264
		local sp = guide.stepProgress -- 1268
		local rightEnd = leftX + cardW - 12 -- 1269
		local stepStr = (tostring(sp.current) .. "/") .. tostring(sp.total) -- 1270
		texts:put( -- 1271
			"xs", -- 1271
			stepStr, -- 1271
			rightEnd, -- 1271
			cy, -- 1271
			toColor(cardAccent), -- 1271
			1, -- 1271
			0.5, -- 1271
			"Right", -- 1271
			0.4, -- 1271
			0.92 * alpha, -- 1271
			0.08 -- 1271
		) -- 1271
		local dotsRight = rightEnd - 28 -- 1272
		local k = 0 -- 1273
		do -- 1273
			k = 0 -- 1274
			while k < stepCount do -- 1274
				local dx = dotsRight - (stepCount - 1 - k) * 12 -- 1275
				local filled = k < sp.current -- 1276
				local current = k == sp.current - 1 -- 1277
				if filled then -- 1277
					drawDiamond( -- 1279
						uiInkDraw, -- 1279
						dx, -- 1279
						cy, -- 1279
						current and 4.2 or 3.4, -- 1279
						current and 4.2 or 3.4, -- 1279
						toColor(cardAccent, 240 * alpha) -- 1279
					) -- 1279
				else -- 1279
					drawDiamond( -- 1281
						uiInkDraw, -- 1281
						dx, -- 1281
						cy, -- 1281
						3.2, -- 1281
						3.2, -- 1281
						Color(0, 0, 0, 0), -- 1281
						0.9, -- 1281
						toColor(PALETTE.silkDim, 145 * alpha) -- 1281
					) -- 1281
				end -- 1281
				k = k + 1 -- 1274
			end -- 1274
		end -- 1274
	end -- 1274
end -- 1122
function NarrativeRenderer.prototype.resolveSpeakerAnchor(self, p, sp) -- 1288
	if sp == "zhoushu" then -- 1288
		if not p.childMode then -- 1288
			return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1291
		end -- 1291
		if p.partner.alive then -- 1291
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 24, depth = p.partner.depth} -- 1294
		end -- 1294
		return nil -- 1296
	end -- 1296
	if sp == "xiaoman" then -- 1296
		if p.childMode then -- 1296
			return {x = p.player.x, y = p.player.y + p.player.h + 22, depth = p.player.depth} -- 1300
		end -- 1300
		if p.carryOn then -- 1300
			return {x = p.player.x - p.player.facing * 10, y = p.player.y + p.player.h + 30, depth = p.player.depth} -- 1303
		end -- 1303
		if p.partner.alive then -- 1303
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 22, depth = p.partner.depth} -- 1310
		end -- 1310
		return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1312
	end -- 1312
	if sp == "raider" then -- 1312
		local best -- 1315
		local bestDist = 1000000000 -- 1316
		local i = 0 -- 1317
		do -- 1317
			i = 0 -- 1318
			while i < #p.enemies do -- 1318
				local e = p.enemies[i + 1] -- 1319
				if e.alive then -- 1319
					local d = math.abs(e.x - p.player.x) -- 1321
					if d < bestDist then -- 1321
						bestDist = d -- 1323
						best = {x = e.x, y = e.y + e.h + 22, depth = e.depth or 0} -- 1324
					end -- 1324
				end -- 1324
				i = i + 1 -- 1318
			end -- 1318
		end -- 1318
		return best -- 1328
	end -- 1328
	if sp == "scavenger" then -- 1328
		local sx = p.scavX > 0 and p.scavX or p.ox + 520 -- 1331
		return {x = sx, y = 84, depth = 0} -- 1332
	end -- 1332
	if sp == "guard" and p.room.key == "tower" then -- 1332
		local gx = p.phase == "tower-enter" and p.ox + 490 or p.ox + 605 -- 1335
		return {x = gx, y = 112, depth = 0} -- 1336
	end -- 1336
	return nil -- 1338
end -- 1288
function NarrativeRenderer.prototype.drawBarkBubble(self, uiDraw, uiInkDraw, uiGlow, art, texts, line, anchor, cam, uiScale, w, h, safe, worldPromptActive) -- 1346
	local sp = speakerIdOf(line) -- 1361
	local urgent = line.urgent == true -- 1362
	local accent = ____exports.speakerAccentOf(sp, urgent) -- 1363
	local enterK = math.max( -- 1364
		0, -- 1364
		math.min(1, self.activeLineElapsed / 0.14) -- 1364
	) -- 1364
	local ease = 1 - (1 - enterK) * (1 - enterK) -- 1365
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1366
	local alpha = (0.28 + 0.72 * ease) * fadeOut -- 1367
	local pt = cam:worldToScreen(anchor.x, anchor.y, anchor.depth) -- 1369
	local scale = math.max(0.25, uiScale) -- 1370
	local rawX = pt.x / scale -- 1371
	local rawY = pt.y / scale + (worldPromptActive and 42 or 0) + (1 - ease) * -6 -- 1372
	local nameLabel = line.who ~= "" and line.who or ____exports.speakerSealOf(sp) -- 1374
	local nameW = visualTextWidth(nameLabel, 15) -- 1375
	local maxBubW = math.min(w - 64 - safe.left - safe.right, 520) -- 1376
	local bodySmW = visualTextWidth(line.text, 18) -- 1377
	local useXs = nameW + bodySmW + 46 > maxBubW -- 1378
	local bodyW = useXs and visualTextWidth(line.text, 15) or bodySmW -- 1379
	local bubW = math.min( -- 1380
		maxBubW, -- 1380
		math.max(180, nameW + bodyW + 48) -- 1380
	) -- 1380
	local bubH = 42 -- 1381
	local minX = bubW * 0.5 + 22 + safe.left -- 1383
	local maxX = w - bubW * 0.5 - 22 - safe.right -- 1384
	local bx = math.max( -- 1385
		minX, -- 1385
		math.min(maxX, rawX) -- 1385
	) -- 1385
	local minY = 98 + safe.bottom -- 1386
	local maxY = h - 118 - safe.top -- 1387
	local by = math.max( -- 1388
		minY, -- 1388
		math.min(maxY, rawY + bubH * 0.5 + 12) -- 1388
	) -- 1388
	self.lastRenderMode = "bark" -- 1390
	self.lastBubbleX = bx -- 1391
	self.lastBubbleY = by -- 1392
	local leftX = bx - bubW * 0.5 -- 1394
	local botY = by - bubH * 0.5 -- 1395
	local topY = by + bubH * 0.5 -- 1396
	fillRadialGlow( -- 1399
		uiGlow, -- 1400
		bx, -- 1401
		by, -- 1402
		bubW * 0.52, -- 1403
		bubH * 0.95, -- 1404
		toColor( -- 1405
			accent, -- 1405
			math.floor(32 * alpha + 0.5) -- 1405
		), -- 1405
		toColor(accent, 0), -- 1406
		10 -- 1407
	) -- 1407
	uiDraw:drawRect( -- 1409
		Rect(leftX, botY, bubW, bubH), -- 1410
		Color( -- 1411
			10, -- 1411
			14, -- 1411
			22, -- 1411
			math.floor(234 * alpha + 0.5) -- 1411
		), -- 1411
		1.15, -- 1412
		toColor( -- 1413
			accent, -- 1413
			math.floor((urgent and 220 or 175) * alpha + 0.5) -- 1413
		) -- 1413
	) -- 1413
	drawHairline( -- 1415
		uiInkDraw, -- 1415
		art, -- 1415
		"bark_top_line", -- 1415
		bx, -- 1415
		topY, -- 1415
		bubW * 0.72, -- 1415
		accent, -- 1415
		0.72 * alpha, -- 1415
		false, -- 1415
		3 -- 1415
	) -- 1415
	local tipX = math.max( -- 1418
		leftX + 18, -- 1418
		math.min(leftX + bubW - 18, rawX) -- 1418
	) -- 1418
	uiDraw:drawPolygon( -- 1419
		{ -- 1420
			Vec2(tipX - 7, botY + 0.5), -- 1420
			Vec2(tipX + 7, botY + 0.5), -- 1420
			Vec2(tipX, botY - 8) -- 1420
		}, -- 1420
		Color( -- 1421
			10, -- 1421
			14, -- 1421
			22, -- 1421
			math.floor(234 * alpha + 0.5) -- 1421
		), -- 1421
		0.9, -- 1422
		toColor( -- 1423
			accent, -- 1423
			math.floor(175 * alpha + 0.5) -- 1423
		) -- 1423
	) -- 1423
	local padX = 14 -- 1427
	local nameX = leftX + padX -- 1428
	local divX = nameX + nameW + 9 -- 1429
	local textX = divX + 10 -- 1430
	texts:put( -- 1431
		"xs", -- 1431
		nameLabel, -- 1431
		nameX, -- 1431
		by, -- 1431
		toColor(urgent and PALETTE.crimsonCore or accent), -- 1431
		0, -- 1431
		0.5, -- 1431
		"Left", -- 1431
		0.8, -- 1431
		0.96 * alpha, -- 1431
		0.08 -- 1431
	) -- 1431
	uiInkDraw:drawSegment( -- 1432
		Vec2(divX, by - 9), -- 1432
		Vec2(divX, by + 9), -- 1432
		0.8, -- 1432
		toColor( -- 1432
			accent, -- 1432
			math.floor(115 * alpha + 0.5) -- 1432
		) -- 1432
	) -- 1432
	texts:put( -- 1433
		useXs and "xs" or "sm", -- 1434
		line.text, -- 1435
		textX, -- 1436
		by, -- 1437
		toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 1438
		0, -- 1439
		0.5, -- 1440
		"Left", -- 1441
		useXs and 0.5 or 0.7, -- 1442
		0.99 * alpha, -- 1443
		0.08 -- 1444
	) -- 1444
end -- 1346
function NarrativeRenderer.prototype.drawNeedleNotePeek(self, uiDraw, uiInkDraw, art, texts, w, h, safe) -- 1451
	local fadeIn = math.min(1, (2.8 - self.notePeekT) / 0.28) -- 1460
	local fadeOut = math.min(1, self.notePeekT / 0.55) -- 1461
	local alpha = math.max( -- 1462
		0, -- 1462
		math.min(1, fadeIn * fadeOut) -- 1462
	) -- 1462
	if alpha <= 0.02 then -- 1462
		return -- 1464
	end -- 1464
	local cardW = 276 -- 1466
	local cardH = 86 -- 1467
	local cx = w - cardW * 0.5 - 28 - safe.right -- 1468
	local cy = h - 134 - safe.top -- 1469
	local lx = cx - cardW * 0.5 -- 1470
	local by = cy - cardH * 0.5 -- 1471
	if not art:tryPlace( -- 1471
		"ink_song_paper", -- 1473
		"note_peek_paper", -- 1473
		cx, -- 1473
		cy, -- 1473
		cardW, -- 1473
		cardH, -- 1473
		{opacity = 0.94 * alpha, layer = 1} -- 1473
	) then -- 1473
		uiDraw:drawRect( -- 1474
			Rect(lx, by, cardW, cardH), -- 1474
			toColor( -- 1474
				PALETTE.xuanPaper, -- 1474
				math.floor(240 * alpha + 0.5) -- 1474
			), -- 1474
			1, -- 1474
			toColor( -- 1474
				PALETTE.rouge, -- 1474
				math.floor(145 * alpha + 0.5) -- 1474
			) -- 1474
		) -- 1474
	end -- 1474
	uiInkDraw:drawRect( -- 1476
		Rect(lx + 6, by + 6, cardW - 12, cardH - 12), -- 1476
		Color(0, 0, 0, 0), -- 1476
		0.8, -- 1476
		toColor( -- 1476
			PALETTE.rouge, -- 1476
			math.floor(118 * alpha + 0.5) -- 1476
		) -- 1476
	) -- 1476
	art:tryPlacePath( -- 1477
		"assets/art/sprites_fe.clip|tower_pouch_note", -- 1477
		"note_peek_pouch", -- 1477
		lx + 34, -- 1477
		cy, -- 1477
		42, -- 1477
		34, -- 1477
		{ -- 1477
			anchorX = 0.5, -- 1478
			anchorY = 0.5, -- 1478
			preserveAspect = true, -- 1478
			smooth = false, -- 1478
			opacity = 0.95 * alpha, -- 1478
			layer = 3 -- 1478
		} -- 1478
	) -- 1478
	local tx = lx + 64 -- 1480
	texts:put( -- 1481
		"xs", -- 1481
		"针套折纸手书", -- 1481
		tx, -- 1481
		cy + 22, -- 1481
		toColor(PALETTE.rouge), -- 1481
		0, -- 1481
		0.5, -- 1481
		"Left", -- 1481
		1.2, -- 1481
		0.9 * alpha, -- 1481
		0 -- 1481
	) -- 1481
	texts:put( -- 1482
		"sm", -- 1482
		NEEDLE_NOTE_LINES[1], -- 1482
		tx, -- 1482
		cy - 2, -- 1482
		toColor(PALETTE.xuanInk), -- 1482
		0, -- 1482
		0.5, -- 1482
		"Left", -- 1482
		0.6, -- 1482
		0.96 * alpha, -- 1482
		0 -- 1482
	) -- 1482
	texts:put( -- 1483
		"xs", -- 1483
		"—— " .. NEEDLE_NOTE_LINES[2], -- 1483
		lx + cardW - 16, -- 1483
		cy - 24, -- 1483
		toColor(PALETTE.xuanInkSub), -- 1483
		1, -- 1483
		0.5, -- 1483
		"Right", -- 1483
		1, -- 1483
		0.88 * alpha, -- 1483
		0 -- 1483
	) -- 1483
end -- 1451
function NarrativeRenderer.prototype.drawDiscoveryMarkers(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, cam, uiScale, assistHintsEnabled, inputMode, gamepadLayout, w, h, safe) -- 1489
	local key = p.room.key -- 1505
	local ox = p.ox -- 1506
	local px = p.player.x -- 1507
	local target -- 1508
	if key == "prologue" and p.phase == "prologue-follow" then -- 1508
		if not self.triggeredBeats.opt_pinwheel and math.abs(px - (ox + 125)) <= 165 then -- 1508
			target = {beat = "opt_pinwheel", wx = ox + 125, wy = 76, label = "纸风车"} -- 1512
		elseif not self.triggeredBeats.p3_well and math.abs(px - (ox + 485)) <= 150 then -- 1512
			target = {beat = "p3_well", wx = ox + 485, wy = 68, label = "红绳木桶"} -- 1514
		end -- 1514
	elseif key == "s2-drygoods" then -- 1514
		if self.lastS2BoardOpen and not self.triggeredBeats.opt_shadowdisc and math.abs(px - (ox + 555)) <= 155 then -- 1514
			target = {beat = "opt_shadowdisc", wx = ox + 555, wy = 74, label = "影戏盘"} -- 1518
		elseif not self.triggeredBeats.opt_needlebox and math.abs(px - (ox + 1360)) <= 165 then -- 1518
			target = {beat = "opt_needlebox", wx = ox + 1360, wy = 72, label = "旧针线匣"} -- 1520
		end -- 1520
	elseif key == "outside" and not self.triggeredBeats.opt_shell and math.abs(px - (ox + 890)) <= 160 then -- 1520
		target = {beat = "opt_shell", wx = ox + 890, wy = 78, label = "贝壳风铃"} -- 1523
	elseif key == "forest" and not self.triggeredBeats.opt_hollow and math.abs(px - (ox + 350)) <= 145 then -- 1523
		target = {beat = "opt_hollow", wx = ox + 350, wy = 56, label = "老松树洞"} -- 1525
	elseif key == "tower" and p.phase == "tower-wait" and not self.triggeredBeats.opt_lantern and math.abs(px - (ox + 345)) <= 135 then -- 1525
		target = {beat = "opt_lantern", wx = ox + 345, wy = 74, label = "晓风旧灯"} -- 1527
	end -- 1527
	if target == nil then -- 1527
		return -- 1531
	end -- 1531
	local scale = math.max(0.25, uiScale) -- 1533
	local pt = cam:worldToScreen(target.wx, target.wy, 0) -- 1534
	local sx = math.max( -- 1535
		72 + safe.left, -- 1535
		math.min(w - 72 - safe.right, pt.x / scale) -- 1535
	) -- 1535
	local sy = math.max( -- 1536
		96 + safe.bottom, -- 1536
		math.min( -- 1536
			h - 110 - safe.top, -- 1536
			pt.y / scale + math.sin(self.time * 3) * 3 -- 1536
		) -- 1536
	) -- 1536
	local pulse = 0.65 + 0.35 * math.sin(self.time * 4) -- 1537
	fillRadialGlow( -- 1539
		uiGlow, -- 1539
		sx, -- 1539
		sy, -- 1539
		26, -- 1539
		26, -- 1539
		Color( -- 1539
			246, -- 1539
			208, -- 1539
			134, -- 1539
			math.floor(74 * pulse + 0.5) -- 1539
		), -- 1539
		Color(246, 208, 134, 0), -- 1539
		10 -- 1539
	) -- 1539
	drawBlossomDot( -- 1540
		uiInkDraw, -- 1540
		art, -- 1540
		"disc_glint", -- 1540
		sx, -- 1540
		sy, -- 1540
		10, -- 1540
		PALETTE.amberCore, -- 1540
		0.92 * pulse, -- 1540
		4 -- 1540
	) -- 1540
	local nearEnough = math.abs(px - target.wx) <= 95 -- 1542
	if nearEnough then -- 1542
		local rawTag = assistHintsEnabled and (getActiveTarget():adaptWorldKeyTag("E", inputMode, gamepadLayout) .. " 细看 · ") .. target.label or "细看 · " .. target.label -- 1544
		local tw = visualTextWidth(rawTag, 15) + 28 -- 1547
		drawSilkVeil( -- 1548
			uiDraw, -- 1548
			art, -- 1548
			"disc_tag_veil", -- 1548
			sx, -- 1548
			sy + 24, -- 1548
			tw, -- 1548
			24, -- 1548
			PALETTE.inkWash, -- 1548
			0.78, -- 1548
			1 -- 1548
		) -- 1548
		texts:put( -- 1549
			"xs", -- 1549
			rawTag, -- 1549
			sx, -- 1549
			sy + 24, -- 1549
			toColor(PALETTE.amberCore), -- 1549
			0.5, -- 1549
			0.5, -- 1549
			"Center", -- 1549
			0.6, -- 1549
			0.94, -- 1549
			0.08 -- 1549
		) -- 1549
	end -- 1549
end -- 1489
function NarrativeRenderer.prototype.drawDialogueStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, safe, cam, uiScale, worldPromptActive) -- 1559
	if uiScale == nil then -- 1559
		uiScale = 1 -- 1571
	end -- 1571
	if worldPromptActive == nil then -- 1571
		worldPromptActive = false -- 1572
	end -- 1572
	self.lastRenderMode = "none" -- 1574
	local cx = w * 0.5 -- 1575
	local touchLift = inputMode == "touch" and self.letterbox <= 0.4 and 22 or 0 -- 1576
	local cy = (self.letterbox > 0.4 and 46 or 54) + touchLift + safe.bottom * 0.5 -- 1577
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 1577
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 1581
		local capY = cy + 52 -- 1582
		drawSilkVeil( -- 1583
			uiDraw, -- 1583
			art, -- 1583
			"mute_sfx_veil", -- 1583
			cx, -- 1583
			capY, -- 1583
			172, -- 1583
			26, -- 1583
			PALETTE.inkWarm, -- 1583
			0.76 * capAlpha, -- 1583
			0 -- 1583
		) -- 1583
		texts:put( -- 1584
			"xs", -- 1584
			self.muteCaption, -- 1584
			cx, -- 1584
			capY, -- 1584
			toColor(PALETTE.amberCore), -- 1584
			0.5, -- 1584
			0.5, -- 1584
			"Center", -- 1584
			1.4, -- 1584
			0.94 * capAlpha, -- 1584
			0.08 -- 1584
		) -- 1584
	end -- 1584
	if p.room.key == "gate" and p.phase == "gate-count" then -- 1584
		local done = p.countTick >= GATE_COUNT_END -- 1588
		self.lastRenderMode = "cinematic" -- 1589
		____exports.drawCinematicDialoguePanel( -- 1590
			uiDraw, -- 1590
			uiInkDraw, -- 1590
			uiGlow, -- 1590
			art, -- 1590
			texts, -- 1590
			{ -- 1590
				speaker = done and "xiaoman" or "narrator", -- 1591
				who = done and "小满" or "", -- 1592
				text = done and "……二十了。我往北去了。" or "铁门合拢了。她在门外安静地数着数，等里面的人出来……", -- 1593
				alpha = 0.98, -- 1594
				elapsed = 0.5, -- 1595
				cx = cx, -- 1596
				cy = cy, -- 1597
				maxW = w - 56 - safe.left - safe.right, -- 1598
				slotPrefix = "gate_cnt_dlg", -- 1599
				pulsePhase = self.time -- 1600
			} -- 1600
		) -- 1600
		return -- 1602
	end -- 1602
	if self.activeLine == nil then -- 1602
		return -- 1606
	end -- 1606
	local sp = speakerIdOf(self.activeLine) -- 1609
	local tier = dialogueTierOf(self.activeLine) -- 1610
	if tier == "bark" and cam ~= nil then -- 1610
		local anchor = self:resolveSpeakerAnchor(p, sp) -- 1614
		if anchor ~= nil then -- 1614
			self:drawBarkBubble( -- 1616
				uiDraw, -- 1617
				uiInkDraw, -- 1618
				uiGlow, -- 1619
				art, -- 1620
				texts, -- 1621
				self.activeLine, -- 1622
				anchor, -- 1623
				cam, -- 1624
				uiScale, -- 1625
				w, -- 1626
				h, -- 1627
				safe, -- 1628
				worldPromptActive -- 1629
			) -- 1629
			return -- 1631
		end -- 1631
	end -- 1631
	self.lastRenderMode = "cinematic" -- 1636
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1637
	____exports.drawCinematicDialoguePanel( -- 1638
		uiDraw, -- 1638
		uiInkDraw, -- 1638
		uiGlow, -- 1638
		art, -- 1638
		texts, -- 1638
		{ -- 1638
			speaker = sp, -- 1639
			who = self.activeLine.who, -- 1640
			text = self.activeLine.text, -- 1641
			urgent = self.activeLine.urgent == true, -- 1642
			alpha = fadeOut, -- 1643
			elapsed = self.activeLineElapsed, -- 1644
			cx = cx, -- 1645
			cy = cy, -- 1646
			maxW = w - 56 - safe.left - safe.right, -- 1647
			slotPrefix = "main_dlg", -- 1648
			pulsePhase = self.time -- 1649
		} -- 1649
	) -- 1649
end -- 1559
function NarrativeRenderer.prototype.resolveGuideWithFlash(self, p, assistHintsEnabled, precomputed) -- 1654
	local base = precomputed or resolveObjectiveGuide(p, assistHintsEnabled) -- 1659
	if p.room.key == "tutorial" then -- 1659
		return base -- 1661
	end -- 1661
	if p.flash ~= "" and p.flashT > 0 and not self:isCombatNoiseFlash(p.flash) then -- 1661
		if not assistHintsEnabled then -- 1661
			local cleanFlash = self:stripKeyHintClause(p.flash) -- 1665
			if cleanFlash ~= "" then -- 1665
				local isDanger = (string.find(cleanFlash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "追", nil, true) or 0) - 1 >= 0 -- 1667
				local cue = isDanger and "危" or ((p.room.key == "tower" or p.room.key == "prologue") and "" or (p.childMode and "潜" or "")) -- 1668
				return __TS__ObjectAssign({}, base, {cue = cue, headline = cleanFlash, urgent = isDanger}) -- 1669
			end -- 1669
		elseif not base.urgent then -- 1669
			local isDanger = (string.find(p.flash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "追", nil, true) or 0) - 1 >= 0 -- 1672
			if isDanger or (string.find(p.flash, "受惊", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "缺料", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "改制", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "退回", nil, true) or 0) - 1 >= 0 then -- 1672
				return __TS__ObjectAssign({}, base, {cue = isDanger and "危" or base.cue, headline = p.flash, urgent = isDanger}) -- 1674
			end -- 1674
		end -- 1674
	end -- 1674
	return base -- 1678
end -- 1654
function NarrativeRenderer.prototype.composeGuidanceLine(self, p, assistHintsEnabled) -- 1682
	local g = self:resolveGuideWithFlash(p, assistHintsEnabled) -- 1683
	return {cue = g.cue, text = g.headline, urgent = g.urgent} -- 1684
end -- 1682
function NarrativeRenderer.prototype.composeNarrativeLine(self, p, assistHintsEnabled) -- 1688
	if self.activeLine ~= nil then -- 1688
		local spoken = self.activeLine.who ~= "" and ((self.activeLine.who .. "：「") .. self.activeLine.text) .. "」" or self.activeLine.text -- 1690
		local cue = self.activeLine.who == "周戍" and "兄" or (self.activeLine.who == "小满" and "妹" or "") -- 1693
		return {cue = cue, text = spoken, urgent = self.activeLine.urgent == true} -- 1695
	end -- 1695
	return self:composeGuidanceLine(p, assistHintsEnabled) -- 1697
end -- 1688
function NarrativeRenderer.prototype.drawGateCountOverlay(self, uiDraw, uiInkDraw, art, texts, p, w, h) -- 1700
	local frac = math.min(1, p.countTick / GATE_COUNT_END) -- 1709
	local countNum = gateCountAtTick(p.countTick) -- 1710
	uiDraw:drawRect( -- 1711
		Rect(0, 0, w, h), -- 1711
		Color( -- 1711
			7, -- 1711
			9, -- 1711
			15, -- 1711
			math.floor(78 + frac * 116 + 0.5) -- 1711
		) -- 1711
	) -- 1711
	local cy = h * 0.56 -- 1713
	art:tryPlace( -- 1714
		"ink_petal_mist", -- 1714
		"gate_count_mist", -- 1714
		w * 0.5, -- 1714
		cy, -- 1714
		290, -- 1714
		220, -- 1714
		{ -- 1714
			color = toColor(PALETTE.inkMist), -- 1715
			opacity = 0.34 + frac * 0.2, -- 1715
			layer = 0 -- 1715
		} -- 1715
	) -- 1715
	drawMistCurve( -- 1717
		art, -- 1717
		"gate_count_wisp", -- 1717
		w * 0.5, -- 1717
		cy - 8, -- 1717
		420, -- 1717
		76, -- 1717
		PALETTE.jadeMist, -- 1717
		0.22, -- 1717
		0 -- 1717
	) -- 1717
	local numZh = toChineseUpper(countNum) -- 1719
	texts:put( -- 1720
		"title", -- 1720
		numZh, -- 1720
		w * 0.5, -- 1720
		cy + 8, -- 1720
		toColor(PALETTE.textBright), -- 1720
		0.5, -- 1720
		0.5, -- 1720
		"Center", -- 1720
		12, -- 1720
		0.42 + frac * 0.56, -- 1720
		0.1 -- 1720
	) -- 1720
	drawHairline( -- 1721
		uiInkDraw, -- 1721
		art, -- 1721
		"gate_count_div", -- 1721
		w * 0.5, -- 1721
		cy - 34, -- 1721
		240, -- 1721
		PALETTE.silkDim, -- 1721
		0.62, -- 1721
		true, -- 1721
		2 -- 1721
	) -- 1721
	texts:put( -- 1722
		"sm", -- 1722
		"城外静候 · 默数至二十", -- 1722
		w * 0.5, -- 1722
		cy - 58, -- 1722
		toColor(PALETTE.textMid), -- 1722
		0.5, -- 1722
		0.5, -- 1722
		"Center", -- 1722
		3.4, -- 1722
		0.84, -- 1722
		0.08 -- 1722
	) -- 1722
end -- 1700
function NarrativeRenderer.prototype.drawTowerRegistryCard(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout) -- 1732
	local cardW = 588 -- 1745
	local cardH = 382 -- 1746
	local cx = (w - cardW) * 0.5 -- 1747
	local cy = (h - cardH) * 0.5 + 10 -- 1748
	local midX = w * 0.5 -- 1749
	local midY = cy + cardH * 0.5 -- 1750
	uiDraw:drawRect( -- 1753
		Rect(0, 0, w, h), -- 1753
		Color(7, 9, 15, 174) -- 1753
	) -- 1753
	art:tryPlace( -- 1754
		"ink_frame_mask", -- 1754
		"reg_shadow", -- 1754
		midX, -- 1754
		midY - 6, -- 1754
		cardW + 58, -- 1754
		cardH + 50, -- 1754
		{ -- 1754
			color = toColor(PALETTE.voidDark), -- 1755
			opacity = 0.82, -- 1755
			layer = -1 -- 1755
		} -- 1755
	) -- 1755
	if not art:tryPlace( -- 1755
		"ink_song_paper", -- 1759
		"registry_song_paper", -- 1759
		midX, -- 1759
		midY, -- 1759
		cardW, -- 1759
		cardH, -- 1759
		{opacity = 0.98, layer = 1} -- 1759
	) then -- 1759
		uiDraw:drawRect( -- 1760
			Rect(cx, cy, cardW, cardH), -- 1760
			toColor(PALETTE.xuanPaper, 246), -- 1760
			1, -- 1760
			toColor(PALETTE.silkDim, 180) -- 1760
		) -- 1760
	end -- 1760
	fillRadialGlow( -- 1762
		uiGlow, -- 1762
		midX, -- 1762
		midY + 46, -- 1762
		240, -- 1762
		130, -- 1762
		Color(235, 224, 202, 14), -- 1762
		Color(235, 224, 202, 0), -- 1762
		14 -- 1762
	) -- 1762
	local padX = 46 -- 1765
	local padY = 36 -- 1766
	local inX = cx + padX -- 1767
	local inY = cy + padY -- 1768
	local inW = cardW - padX * 2 -- 1769
	local inH = cardH - padY * 2 -- 1770
	local redSilk = toColor(PALETTE.rouge, 118) -- 1771
	local redSilkFaint = toColor(PALETTE.rouge, 64) -- 1772
	uiInkDraw:drawRect( -- 1774
		Rect(inX, inY, inW, inH), -- 1774
		Color(0, 0, 0, 0), -- 1774
		0.9, -- 1774
		redSilk -- 1774
	) -- 1774
	uiInkDraw:drawRect( -- 1775
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 1775
		Color(0, 0, 0, 0), -- 1775
		0.55, -- 1775
		redSilkFaint -- 1775
	) -- 1775
	local headY = inY + inH - 28 -- 1778
	texts:put( -- 1779
		"md", -- 1779
		"北塔入塔登记簿 · 末页", -- 1779
		inX + 20, -- 1779
		headY, -- 1779
		toColor(PALETTE.xuanInk), -- 1779
		0, -- 1779
		0.5, -- 1779
		"Left", -- 1779
		2.4, -- 1779
		0.94, -- 1779
		0 -- 1779
	) -- 1779
	texts:put( -- 1780
		"xs", -- 1780
		"守望行记", -- 1780
		inX + inW - 20, -- 1780
		headY, -- 1780
		toColor(PALETTE.xuanInkSub), -- 1780
		1, -- 1780
		0.5, -- 1780
		"Right", -- 1780
		2, -- 1780
		0.78, -- 1780
		0 -- 1780
	) -- 1780
	uiInkDraw:drawSegment( -- 1781
		Vec2(inX + 14, headY - 22), -- 1781
		Vec2(inX + inW - 14, headY - 22), -- 1781
		0.85, -- 1781
		redSilk -- 1781
	) -- 1781
	local reunion = #p.endingLines >= 2 and p.endingLines[2] ~= "" or p.storyRoute == "soldier" -- 1784
	local row1Y = headY - 56 -- 1785
	texts:put( -- 1786
		"sm", -- 1786
		"肆拾壹   小满 · 持黄铜指南针与纸条 · 已入塔", -- 1786
		inX + 20, -- 1786
		row1Y, -- 1786
		toColor(PALETTE.xuanInk), -- 1786
		0, -- 1786
		0.5, -- 1786
		"Left", -- 1786
		0.8, -- 1786
		0.94, -- 1786
		0 -- 1786
	) -- 1786
	texts:put( -- 1787
		"xs", -- 1788
		reunion and "附注：兄妹并肩抵塔；怀铜针、手书一纸。" or (("附注：" .. NEEDLE_NOTE_LINES[1]) .. " —— ") .. NEEDLE_NOTE_LINES[2], -- 1789
		inX + 20, -- 1790
		row1Y - 28, -- 1791
		toColor(PALETTE.xuanInkSub), -- 1792
		0, -- 1793
		0.5, -- 1794
		"Left", -- 1795
		0.6, -- 1796
		0.88, -- 1797
		0 -- 1798
	) -- 1798
	uiInkDraw:drawSegment( -- 1800
		Vec2(inX + 16, row1Y - 48), -- 1800
		Vec2(inX + inW - 16, row1Y - 48), -- 1800
		0.65, -- 1800
		redSilkFaint -- 1800
	) -- 1800
	local blankY = row1Y - 80 -- 1803
	local pulse = 0.66 + 0.34 * math.sin(self.time * 2.2) -- 1804
	if reunion then -- 1804
		texts:put( -- 1806
			"sm", -- 1806
			"肆拾贰   周戍 · 兄妹同行 · 已入塔", -- 1806
			inX + 20, -- 1806
			blankY, -- 1806
			toColor(PALETTE.xuanInk), -- 1806
			0, -- 1806
			0.5, -- 1806
			"Left", -- 1806
			0.8, -- 1806
			0.94, -- 1806
			0 -- 1806
		) -- 1806
		texts:put( -- 1807
			"xs", -- 1807
			"附注：门内断后脱身，同抵北塔值夜室。", -- 1807
			inX + 20, -- 1807
			blankY - 26, -- 1807
			toColor(PALETTE.xuanInkSub), -- 1807
			0, -- 1807
			0.5, -- 1807
			"Left", -- 1807
			0.6, -- 1807
			0.86, -- 1807
			0 -- 1807
		) -- 1807
	else -- 1807
		texts:put( -- 1809
			"sm", -- 1809
			"肆拾贰", -- 1809
			inX + 20, -- 1809
			blankY, -- 1809
			toColor(PALETTE.rouge), -- 1809
			0, -- 1809
			0.5, -- 1809
			"Left", -- 1809
			1, -- 1809
			0.92, -- 1809
			0 -- 1809
		) -- 1809
		uiInkDraw:drawSegment( -- 1810
			Vec2(inX + 94, blankY - 7), -- 1810
			Vec2(inX + inW - 116, blankY - 7), -- 1810
			0.95, -- 1810
			toColor(PALETTE.xuanInkSub, 155 * pulse) -- 1810
		) -- 1810
		texts:put( -- 1811
			"xs", -- 1811
			"（空行留待）", -- 1811
			inX + inW - 104, -- 1811
			blankY, -- 1811
			toColor(PALETTE.xuanInkSub), -- 1811
			0, -- 1811
			0.5, -- 1811
			"Left", -- 1811
			1, -- 1811
			0.82 * pulse, -- 1811
			0 -- 1811
		) -- 1811
	end -- 1811
	if p.phase == "tower-end" then -- 1811
		local signY = inY + 46 -- 1816
		texts:put( -- 1817
			"banner", -- 1817
			"向西守望", -- 1817
			midX - 18, -- 1817
			signY, -- 1817
			toColor(PALETTE.xuanInk), -- 1817
			0.5, -- 1817
			0.5, -- 1817
			"Center", -- 1817
			6.5, -- 1817
			0.92, -- 1817
			0 -- 1817
		) -- 1817
		drawLoneSeal( -- 1818
			uiInkDraw, -- 1818
			art, -- 1818
			texts, -- 1818
			"reg_lone_seal", -- 1818
			midX + 86, -- 1818
			signY, -- 1818
			22, -- 1818
			42, -- 1818
			"守", -- 1818
			"望", -- 1818
			PALETTE.sealRed, -- 1818
			PALETTE.sealText, -- 1818
			0.92, -- 1818
			4 -- 1818
		) -- 1818
		drawSilkVeil( -- 1820
			uiDraw, -- 1820
			art, -- 1820
			"reg_hint_veil", -- 1820
			midX, -- 1820
			cy - 28, -- 1820
			390, -- 1820
			32, -- 1820
			PALETTE.inkWash, -- 1820
			0.72, -- 1820
			0 -- 1820
		) -- 1820
		local rawEndHint = assistHintsEnabled and (inputMode == "kbm" and "按 E / 左键继续     ·     Esc 暂歇" or "按 E 再次启程     ·     Esc 暂歇") or "Esc 暂歇" -- 1821
		local endHint = getActiveTarget():adaptHintSentence(rawEndHint, inputMode, gamepadLayout) -- 1824
		texts:put( -- 1825
			"xs", -- 1825
			endHint, -- 1825
			midX, -- 1825
			cy - 28, -- 1825
			toColor(PALETTE.textMid), -- 1825
			0.5, -- 1825
			0.5, -- 1825
			"Center", -- 1825
			1.6, -- 1825
			0.92, -- 1825
			0.08 -- 1825
		) -- 1825
	end -- 1825
end -- 1732
function NarrativeRenderer.prototype.drawAreaBanner(self, uiDraw, uiInkDraw, art, texts, roomKey, w, h) -- 1829
	local theme = themeOf(roomKey) -- 1838
	local t = self.bannerT / self.bannerMax -- 1839
	local alpha = 1 -- 1840
	if t > 0.82 then -- 1840
		alpha = (1 - t) / 0.18 -- 1842
	elseif t < 0.28 then -- 1842
		alpha = t / 0.28 -- 1844
	end -- 1844
	local cx = w * 0.5 -- 1846
	local cy = h * 0.77 -- 1847
	local spread = math.min(1, alpha * 1.15) -- 1848
	drawSilkVeil( -- 1851
		uiDraw, -- 1851
		art, -- 1851
		"banner_veil", -- 1851
		cx, -- 1851
		cy - 2, -- 1851
		480 * spread + 100, -- 1851
		92, -- 1851
		PALETTE.inkWash, -- 1851
		0.76 * alpha, -- 1851
		-1 -- 1851
	) -- 1851
	drawMistCurve( -- 1852
		art, -- 1852
		"banner_mist", -- 1852
		cx, -- 1852
		cy + 4, -- 1852
		460 * spread, -- 1852
		72, -- 1852
		theme.accent, -- 1852
		0.28 * alpha, -- 1852
		0 -- 1852
	) -- 1852
	drawHairline( -- 1853
		uiInkDraw, -- 1853
		art, -- 1853
		"banner_line", -- 1853
		cx, -- 1853
		cy - 16, -- 1853
		320 * spread, -- 1853
		PALETTE.silkLine, -- 1853
		0.64 * alpha, -- 1853
		false, -- 1853
		2 -- 1853
	) -- 1853
	local sep = " · " -- 1856
	local idx = (string.find(theme.titleZh, sep, nil, true) or 0) - 1 -- 1857
	local dotCol = roomKey == "gate" and PALETTE.rouge or PALETTE.silkLine -- 1858
	if theme.backdropKey ~= nil then -- 1858
		texts:put( -- 1860
			"lg", -- 1860
			theme.titleZh, -- 1860
			cx, -- 1860
			cy + 14, -- 1860
			toColor(PALETTE.textBright), -- 1860
			0.5, -- 1861
			0.5, -- 1861
			"Center", -- 1861
			1, -- 1861
			alpha, -- 1861
			0.1 -- 1861
		) -- 1861
	elseif idx > 0 then -- 1861
		local leftPart = __TS__StringSlice(theme.titleZh, 0, idx) -- 1863
		local rightPart = __TS__StringSlice(theme.titleZh, idx + #sep) -- 1864
		local lw = visualTextWidth(leftPart, 42) -- 1865
		local rw = visualTextWidth(rightPart, 42) -- 1866
		local dotGap = 28 -- 1867
		local totalW = lw + rw + dotGap -- 1868
		local leftEdge = cx - totalW * 0.5 -- 1869
		local dotX = leftEdge + lw + dotGap * 0.5 -- 1870
		texts:put( -- 1872
			"banner", -- 1872
			leftPart, -- 1872
			leftEdge, -- 1872
			cy + 14, -- 1872
			toColor(PALETTE.textBright), -- 1872
			0, -- 1872
			0.5, -- 1872
			"Left", -- 1872
			2, -- 1872
			alpha, -- 1872
			0.1 -- 1872
		) -- 1872
		drawBlossomDot( -- 1873
			uiInkDraw, -- 1873
			art, -- 1873
			"banner_mid_dot", -- 1873
			dotX, -- 1873
			cy + 12, -- 1873
			11, -- 1873
			dotCol, -- 1873
			0.92 * alpha, -- 1873
			4 -- 1873
		) -- 1873
		texts:put( -- 1874
			"banner", -- 1874
			rightPart, -- 1874
			dotX + dotGap * 0.5, -- 1874
			cy + 14, -- 1874
			toColor(PALETTE.textBright), -- 1874
			0, -- 1874
			0.5, -- 1874
			"Left", -- 1874
			2, -- 1874
			alpha, -- 1874
			0.1 -- 1874
		) -- 1874
	else -- 1874
		texts:put( -- 1876
			"banner", -- 1876
			theme.titleZh, -- 1876
			cx, -- 1876
			cy + 14, -- 1876
			toColor(PALETTE.textBright), -- 1876
			0.5, -- 1876
			0.5, -- 1876
			"Center", -- 1876
			3, -- 1876
			alpha, -- 1876
			0.1 -- 1876
		) -- 1876
	end -- 1876
	texts:put( -- 1878
		"xs", -- 1878
		(theme.actCode .. "  ·  ") .. theme.volumeTagZh, -- 1878
		cx, -- 1878
		cy - 34, -- 1878
		toColor(PALETTE.textMid), -- 1878
		0.5, -- 1878
		0.5, -- 1878
		"Center", -- 1878
		2.2, -- 1878
		0.82 * alpha, -- 1878
		0.08 -- 1878
	) -- 1878
end -- 1829
return ____exports -- 1829