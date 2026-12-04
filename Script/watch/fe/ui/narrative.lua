-- [ts]: narrative.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__ArraySome = ____lualib.__TS__ArraySome -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__StringTrim = ____lualib.__TS__StringTrim -- 1
local __TS__StringSlice = ____lualib.__TS__StringSlice -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 9
local Color = ____Dora.Color -- 9
local Rect = ____Dora.Rect -- 9
local Vec2 = ____Dora.Vec2 -- 9
local ____depth = require("Script.watch.depth") -- 10
local inReachDepth = ____depth.inReachDepth -- 10
local ____play = require("Script.watch.play") -- 11
local CART_REACH = ____play.CART_REACH -- 11
local GATE_COUNT_END = ____play.GATE_COUNT_END -- 11
local GATE_ROUTE_PERCENT = ____play.GATE_ROUTE_PERCENT -- 11
local gateCountAtTick = ____play.gateCountAtTick -- 11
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
local ____theme = require("Script.watch.fe.theme") -- 29
local PALETTE = ____theme.PALETTE -- 30
local drawBlossomDot = ____theme.drawBlossomDot -- 32
local drawHairline = ____theme.drawHairline -- 33
local drawLoneSeal = ____theme.drawLoneSeal -- 34
local drawMistCurve = ____theme.drawMistCurve -- 35
local drawSilkVeil = ____theme.drawSilkVeil -- 37
local fillRadialGlow = ____theme.fillRadialGlow -- 38
local themeOf = ____theme.themeOf -- 39
local toChineseUpper = ____theme.toChineseUpper -- 40
local toColor = ____theme.toColor -- 41
local visualTextWidth = ____theme.visualTextWidth -- 42
function ____exports.speakerAccentOf(sp, urgent) -- 45
	if urgent == nil then -- 45
		urgent = false -- 45
	end -- 45
	if urgent then -- 46
		return PALETTE.rouge -- 46
	end -- 46
	if sp == "zhoushu" then -- 47
		return PALETTE.cyan -- 47
	end -- 47
	if sp == "xiaoman" then -- 48
		return PALETTE.amber -- 48
	end -- 48
	if sp == "father" then -- 49
		return PALETTE.amberDim -- 49
	end -- 49
	if sp == "mother" then -- 50
		return PALETTE.rougeSoft -- 50
	end -- 50
	if sp == "raider" then -- 51
		return PALETTE.rouge -- 51
	end -- 51
	if sp == "guard" then -- 52
		return PALETTE.amberCore -- 52
	end -- 52
	if sp == "scavenger" then -- 53
		return PALETTE.silkDim -- 53
	end -- 53
	return PALETTE.silkLine -- 54
end -- 45
function ____exports.speakerSealOf(sp) -- 57
	if sp == "zhoushu" then -- 58
		return "兄" -- 58
	end -- 58
	if sp == "xiaoman" then -- 59
		return "妹" -- 59
	end -- 59
	if sp == "father" then -- 60
		return "父" -- 60
	end -- 60
	if sp == "mother" then -- 61
		return "母" -- 61
	end -- 61
	if sp == "raider" then -- 62
		return "寇" -- 62
	end -- 62
	if sp == "scavenger" then -- 63
		return "民" -- 63
	end -- 63
	if sp == "guard" then -- 64
		return "卒" -- 64
	end -- 64
	return "记" -- 65
end -- 57
local function speakerPortraitPath(sp) -- 68
	if sp == "zhoushu" then -- 69
		return { -- 70
			path = "assets/art/actors-hd.clip|soldier_idle", -- 70
			wScale = 0.44, -- 70
			hScale = 0.92, -- 70
			yOff = -2, -- 70
			smooth = false -- 70
		} -- 70
	end -- 70
	if sp == "xiaoman" then -- 72
		return { -- 73
			path = "assets/art/actors-hd.clip|child_idle", -- 73
			wScale = 0.42, -- 73
			hScale = 0.88, -- 73
			yOff = -2, -- 73
			smooth = false -- 73
		} -- 73
	end -- 73
	if sp == "guard" then -- 75
		return { -- 76
			path = "assets/art/sprites_fe.clip|tower_guard_lantern", -- 76
			wScale = 0.62, -- 76
			hScale = 0.88, -- 76
			yOff = -1, -- 76
			smooth = false -- 76
		} -- 76
	end -- 76
	if sp == "raider" then -- 78
		return { -- 79
			path = "assets/art/sprites.clip|enemy_idle", -- 79
			wScale = 0.56, -- 79
			hScale = 0.86, -- 79
			yOff = -1, -- 79
			smooth = false -- 79
		} -- 79
	end -- 79
	if sp == "scavenger" then -- 81
		return { -- 82
			path = "assets/art/sprites.clip|scavenger_idle", -- 82
			wScale = 0.36, -- 82
			hScale = 0.86, -- 82
			yOff = -1, -- 82
			smooth = false -- 82
		} -- 82
	end -- 82
	if sp == "father" then -- 84
		return { -- 85
			path = "assets/art/cutscene_story_parts.clip|prologue_father_hand", -- 85
			wScale = 0.86, -- 85
			hScale = 0.72, -- 85
			yOff = 0, -- 85
			smooth = true -- 85
		} -- 85
	end -- 85
	if sp == "mother" then -- 87
		return { -- 88
			path = "assets/art/cutscene_story_parts.clip|f01_mother_stitch", -- 88
			wScale = 0.86, -- 88
			hScale = 0.68, -- 88
			yOff = 0, -- 88
			smooth = true -- 88
		} -- 88
	end -- 88
	return nil -- 90
end -- 68
--- 绘制宋明水墨角色肖像小圆窗（供 A 级演出对白框与过场插件复用）
function ____exports.drawSpeakerPortrait(uiDraw, uiInkDraw, uiGlow, art, texts, speaker, cx, cy, size, alpha, urgent, slotPrefix) -- 94
	local a = math.max( -- 108
		0, -- 108
		math.min(1, alpha) -- 108
	) -- 108
	if a <= 0.02 then -- 109
		return -- 110
	end -- 110
	local accent = ____exports.speakerAccentOf(speaker, urgent) -- 112
	local half = size * 0.5 -- 113
	if uiGlow ~= nil then -- 114
		fillRadialGlow( -- 115
			uiGlow, -- 116
			cx, -- 117
			cy, -- 118
			half * 1.45, -- 119
			half * 1.35, -- 120
			toColor( -- 121
				accent, -- 121
				math.floor(52 * a + 0.5) -- 121
			), -- 121
			toColor(accent, 0), -- 122
			12 -- 123
		) -- 123
	end -- 123
	uiDraw:drawRect( -- 127
		Rect(cx - half, cy - half, size, size), -- 128
		Color( -- 129
			10, -- 129
			14, -- 129
			22, -- 129
			math.floor(238 * a + 0.5) -- 129
		), -- 129
		1.2, -- 130
		toColor( -- 131
			accent, -- 131
			math.floor(210 * a + 0.5) -- 131
		) -- 131
	) -- 131
	uiInkDraw:drawRect( -- 133
		Rect(cx - half + 3, cy - half + 3, size - 6, size - 6), -- 134
		Color(0, 0, 0, 0), -- 135
		0.65, -- 136
		toColor( -- 137
			PALETTE.silkDim, -- 137
			math.floor(118 * a + 0.5) -- 137
		) -- 137
	) -- 137
	local spriteSpec = speakerPortraitPath(speaker) -- 140
	if spriteSpec ~= nil then -- 141
		art:tryPlacePath( -- 142
			spriteSpec.path, -- 143
			(slotPrefix .. "_portrait_") .. speaker, -- 144
			cx, -- 145
			cy + spriteSpec.yOff, -- 146
			size * spriteSpec.wScale, -- 147
			size * spriteSpec.hScale, -- 148
			{ -- 149
				anchorX = 0.5, -- 150
				anchorY = 0.5, -- 151
				preserveAspect = true, -- 152
				smooth = spriteSpec.smooth, -- 153
				opacity = 0.96 * a, -- 154
				layer = 4 -- 155
			} -- 155
		) -- 155
	else -- 155
		texts:put( -- 159
			"md", -- 159
			____exports.speakerSealOf(speaker), -- 159
			cx, -- 159
			cy, -- 159
			toColor(accent), -- 159
			0.5, -- 159
			0.5, -- 159
			"Center", -- 159
			0, -- 159
			0.92 * a, -- 159
			0.08 -- 159
		) -- 159
	end -- 159
	local tagSize = 17 -- 163
	local tx = cx + half - tagSize * 0.5 + 2 -- 164
	local ty = cy - half + tagSize * 0.5 - 2 -- 165
	uiInkDraw:drawRect( -- 166
		Rect(tx - tagSize * 0.5, ty - tagSize * 0.5, tagSize, tagSize), -- 167
		Color( -- 168
			12, -- 168
			16, -- 168
			24, -- 168
			math.floor(244 * a + 0.5) -- 168
		), -- 168
		0.9, -- 169
		toColor( -- 170
			accent, -- 170
			math.floor(215 * a + 0.5) -- 170
		) -- 170
	) -- 170
	texts:put( -- 172
		"xs", -- 172
		____exports.speakerSealOf(speaker), -- 172
		tx, -- 172
		ty, -- 172
		toColor(urgent and PALETTE.crimsonCore or accent), -- 172
		0.5, -- 172
		0.5, -- 172
		"Center", -- 172
		0, -- 172
		0.98 * a, -- 172
		0.06 -- 172
	) -- 172
end -- 94
--- 绘制 A 级主线演出对白框（含左侧角色肖像窗、独立说话人名牌、21px 清晰正文与入场微弹）
function ____exports.drawCinematicDialoguePanel(uiDraw, uiInkDraw, uiGlow, art, texts, opts) -- 192
	local enterK = math.max( -- 200
		0, -- 200
		math.min(1, opts.elapsed / 0.16) -- 200
	) -- 200
	local ease = 1 - (1 - enterK) * (1 - enterK) -- 201
	local a = math.max( -- 202
		0, -- 202
		math.min(1, opts.alpha * (0.25 + 0.75 * ease)) -- 202
	) -- 202
	if a <= 0.02 or opts.text == "" then -- 203
		return -- 204
	end -- 204
	local urgent = opts.urgent == true -- 206
	local accent = ____exports.speakerAccentOf(opts.speaker, urgent) -- 207
	local hasSub = opts.subText ~= nil and opts.subText ~= "" and (opts.subAlpha or 1) > 0.02 -- 208
	local portraitSize = 52 -- 209
	local leftPad = 24 -- 210
	local portraitGap = 18 -- 211
	local rightPad = 28 -- 212
	local reservedLeft = leftPad + portraitSize + portraitGap -- 213
	local mdW = visualTextWidth(opts.text, 21) -- 215
	local smW = visualTextWidth(opts.text, 18) -- 216
	local subW = hasSub and visualTextWidth(opts.subText or "", 15) or 0 -- 217
	local maxBodyAvail = math.max(300, opts.maxW - reservedLeft - rightPad) -- 218
	local useSmallBody = mdW > maxBodyAvail -- 219
	local bodyW = useSmallBody and smW or mdW -- 220
	local panelW = math.min( -- 221
		opts.maxW, -- 221
		math.max( -- 221
			540, -- 221
			reservedLeft + math.max(bodyW, subW) + rightPad -- 221
		) -- 221
	) -- 221
	local panelH = hasSub and 88 or 74 -- 222
	local lift = (1 - ease) * 8 -- 223
	local cy = opts.cy - lift -- 224
	local leftX = opts.cx - panelW * 0.5 -- 225
	drawSilkVeil( -- 228
		uiDraw, -- 228
		art, -- 228
		opts.slotPrefix .. "_veil", -- 228
		opts.cx, -- 228
		cy, -- 228
		panelW + 32, -- 228
		panelH + 8, -- 228
		urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 228
		0.92 * a, -- 228
		2 -- 228
	) -- 228
	uiInkDraw:drawRect( -- 229
		Rect(leftX, cy - panelH * 0.5, panelW, panelH), -- 230
		Color( -- 231
			10, -- 231
			13, -- 231
			21, -- 231
			math.floor(168 * a + 0.5) -- 231
		), -- 231
		1, -- 232
		toColor( -- 233
			accent, -- 233
			math.floor((urgent and 185 or 135) * a + 0.5) -- 233
		) -- 233
	) -- 233
	drawHairline( -- 235
		uiInkDraw, -- 235
		art, -- 235
		opts.slotPrefix .. "_top", -- 235
		opts.cx, -- 235
		cy + panelH * 0.5, -- 235
		panelW * 0.76, -- 235
		accent, -- 235
		(urgent and 0.85 or 0.68) * a, -- 235
		true, -- 235
		3 -- 235
	) -- 235
	____exports.drawSpeakerPortrait( -- 238
		uiDraw, -- 239
		uiInkDraw, -- 240
		uiGlow, -- 241
		art, -- 242
		texts, -- 243
		opts.speaker, -- 244
		leftX + leftPad + portraitSize * 0.5, -- 245
		cy, -- 246
		portraitSize, -- 247
		a, -- 248
		urgent, -- 249
		opts.slotPrefix -- 250
	) -- 250
	local textX = leftX + reservedLeft -- 254
	local nameLabel = opts.who ~= "" and opts.who or "见闻 · 细察" -- 255
	local nameY = hasSub and cy + 25 or cy + 17 -- 256
	local bodyY = hasSub and cy + 1 or cy - 11 -- 257
	texts:put( -- 259
		"xs", -- 259
		nameLabel, -- 259
		textX, -- 259
		nameY, -- 259
		toColor(urgent and PALETTE.crimsonCore or accent), -- 259
		0, -- 259
		0.5, -- 259
		"Left", -- 259
		2, -- 259
		0.96 * a, -- 259
		0.08 -- 259
	) -- 259
	local nameW = visualTextWidth(nameLabel, 15) + 12 -- 260
	local divX0 = textX + nameW -- 261
	local divX1 = leftX + panelW - rightPad -- 262
	if divX1 > divX0 + 24 then -- 263
		uiInkDraw:drawSegment( -- 264
			Vec2(divX0, nameY), -- 264
			Vec2(divX1, nameY), -- 264
			0.7, -- 264
			toColor( -- 264
				accent, -- 264
				math.floor(92 * a + 0.5) -- 264
			) -- 264
		) -- 264
	end -- 264
	texts:put( -- 267
		useSmallBody and "sm" or "md", -- 268
		opts.text, -- 269
		textX, -- 270
		bodyY, -- 271
		toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 272
		0, -- 273
		0.5, -- 274
		"Left", -- 275
		useSmallBody and 0.8 or 1, -- 276
		0.99 * a, -- 277
		0.08 -- 278
	) -- 278
	if hasSub then -- 281
		local sa = math.max( -- 282
			0, -- 282
			math.min(1, opts.subAlpha or 1) -- 282
		) * a -- 282
		texts:put( -- 283
			"xs", -- 283
			opts.subText or "", -- 283
			textX, -- 283
			cy - 24, -- 283
			toColor(PALETTE.amberCore), -- 283
			0, -- 283
			0.5, -- 283
			"Left", -- 283
			0.9, -- 283
			0.94 * sa, -- 283
			0.08 -- 283
		) -- 283
	end -- 283
	local pulse = 0.55 + 0.45 * math.sin((opts.pulsePhase or opts.elapsed) * 3.8) -- 287
	drawBlossomDot( -- 288
		uiInkDraw, -- 288
		art, -- 288
		opts.slotPrefix .. "_dot", -- 288
		leftX + panelW - 16, -- 288
		cy - panelH * 0.5 + 14, -- 288
		8, -- 288
		accent, -- 288
		0.8 * pulse * a, -- 288
		4 -- 288
	) -- 288
end -- 192
____exports.NarrativeRenderer = __TS__Class() -- 291
local NarrativeRenderer = ____exports.NarrativeRenderer -- 291
NarrativeRenderer.name = "NarrativeRenderer" -- 291
function NarrativeRenderer.prototype.____constructor(self) -- 291
	self.letterbox = 0 -- 293
	self.bannerT = 0 -- 295
	self.bannerMax = 2.8 -- 296
	self.wipeT = 0 -- 298
	self.lastRoomKey = "" -- 299
	self.time = 0 -- 300
	self.activeLineT = 0 -- 304
	self.activeLineElapsed = 0 -- 305
	self.activeLineSeq = 0 -- 306
	self.lastCuedSeq = 0 -- 307
	self.queuedLines = {} -- 308
	self.triggeredBeats = {} -- 309
	self.lastS2BoardOpen = false -- 310
	self.lastC1LatchRaised = false -- 311
	self.lastCartDocked = false -- 312
	self.lastEscortCalming = false -- 313
	self.lastFlashSeen = "" -- 314
	self.gateHoldCleared = false -- 315
	self.lastGatepathCarry = false -- 316
	self.lastProloguePhase = "" -- 317
	self.isCarryOverLine = false -- 319
	self.notePeekT = 0 -- 321
	self.lastRenderMode = "none" -- 323
	self.lastBubbleX = 0 -- 324
	self.lastBubbleY = 0 -- 325
	self.muteCaption = "" -- 327
	self.muteCaptionT = 0 -- 328
end -- 291
function NarrativeRenderer.prototype.onEnterRoom(self, roomKey, preserveCarryOver) -- 330
	if preserveCarryOver == nil then -- 330
		preserveCarryOver = false -- 330
	end -- 330
	local canCarry = preserveCarryOver and self.activeLine ~= nil and self.activeLine.id ~= "D23" and self.activeLineT > 0.25 and self.activeLineElapsed > 0.12 and roomKey ~= "gate" and roomKey ~= "tower" and roomKey ~= "museum" and roomKey ~= "prologue" -- 331
	self.lastRoomKey = roomKey -- 340
	self.bannerT = self.bannerMax -- 341
	self.wipeT = 1 -- 342
	if canCarry and self.activeLine ~= nil then -- 343
		self.activeLineT = math.min(self.activeLineT, 2.2) -- 344
		self.isCarryOverLine = true -- 345
	else -- 345
		self.activeLine = nil -- 347
		self.activeLineT = 0 -- 348
		self.activeLineElapsed = 0 -- 349
		self.isCarryOverLine = false -- 350
	end -- 350
	self.queuedLines = {} -- 352
	self.triggeredBeats = {} -- 353
	self.lastS2BoardOpen = false -- 354
	self.lastC1LatchRaised = false -- 355
	self.lastCartDocked = false -- 356
	self.lastEscortCalming = false -- 357
	self.lastFlashSeen = "" -- 358
	self.gateHoldCleared = false -- 359
	self.lastGatepathCarry = false -- 360
	self.lastProloguePhase = "" -- 361
	self.notePeekT = 0 -- 362
	self.lastRenderMode = "none" -- 363
	self.muteCaption = "" -- 364
	self.muteCaptionT = 0 -- 365
end -- 330
function NarrativeRenderer.prototype.setActiveLine(self, line) -- 368
	self.activeLine = line -- 369
	self.activeLineT = line ~= nil and line.duration or 0 -- 370
	self.activeLineElapsed = 0 -- 371
	self.isCarryOverLine = false -- 372
	if line ~= nil then -- 373
		self.activeLineSeq = self.activeLineSeq + 1 -- 374
	end -- 374
end -- 368
function NarrativeRenderer.prototype.getActiveDialogue(self) -- 379
	return { -- 380
		id = self.activeLine ~= nil and self.activeLine.id or "", -- 381
		who = self.activeLine ~= nil and self.activeLine.who or "", -- 382
		text = self.activeLine ~= nil and self.activeLine.text or "", -- 383
		muteCaption = self.muteCaptionT > 0 and self.muteCaption or "", -- 384
		tier = self.activeLine ~= nil and dialogueTierOf(self.activeLine) or "", -- 385
		speaker = self.activeLine ~= nil and speakerIdOf(self.activeLine) or "" -- 386
	} -- 386
end -- 379
function NarrativeRenderer.prototype.getPresentationDebug(self) -- 391
	return { -- 392
		renderMode = self.lastRenderMode, -- 393
		bubbleX = self.lastBubbleX, -- 394
		bubbleY = self.lastBubbleY, -- 395
		notePeekT = self.notePeekT, -- 396
		isCarryOver = self.isCarryOverLine -- 397
	} -- 397
end -- 391
function NarrativeRenderer.prototype.triggerOnce(self, beatKey, lineIds, replaceCurrent) -- 401
	if replaceCurrent == nil then -- 401
		replaceCurrent = false -- 401
	end -- 401
	if self.triggeredBeats[beatKey] then -- 402
		return -- 403
	end -- 403
	self.triggeredBeats[beatKey] = true -- 405
	if replaceCurrent or self.isCarryOverLine then -- 406
		self:setActiveLine(nil) -- 407
		self.queuedLines = {} -- 408
	end -- 408
	local i = 0 -- 410
	do -- 410
		i = 0 -- 411
		while i < #lineIds do -- 411
			local d = dialogueById(lineIds[i + 1]) -- 412
			if d ~= nil then -- 413
				if self.activeLine == nil then -- 414
					self:setActiveLine(d) -- 415
				else -- 415
					local ____self_queuedLines_0 = self.queuedLines -- 417
					____self_queuedLines_0[#____self_queuedLines_0 + 1] = d -- 417
				end -- 417
			end -- 417
			i = i + 1 -- 411
		end -- 411
	end -- 411
end -- 401
function NarrativeRenderer.prototype.showMuteCaption(self, key, duration) -- 423
	if duration == nil then -- 423
		duration = 1.9 -- 423
	end -- 423
	local txt = MUTE_SFX_CAPTIONS[key] -- 424
	if txt ~= nil and txt ~= "" then -- 425
		self.muteCaption = txt -- 426
		self.muteCaptionT = duration -- 427
	end -- 427
end -- 423
function NarrativeRenderer.prototype.stepScriptedBeats(self, p, events, interactPressed) -- 431
	if interactPressed == nil then -- 431
		interactPressed = false -- 431
	end -- 431
	local key = p.room.key -- 432
	local ox = p.ox -- 433
	local px = p.player.x -- 434
	if events ~= nil then -- 437
		if events.knockPulse then -- 438
			self:showMuteCaption("knockTwo", 1.8) -- 439
		end -- 439
		if events.cartJustDocked then -- 441
			self:showMuteCaption("cartDock", 2) -- 442
		end -- 442
		if events.bottleLanded then -- 444
			local isBasin = (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 -- 445
			self:showMuteCaption(isBasin and "basinRing" or "brickClink", 2) -- 446
		end -- 446
		local ei = 0 -- 448
		do -- 448
			ei = 0 -- 449
			while ei < #events.rawEvents do -- 449
				local ev = events.rawEvents[ei + 1] -- 450
				if ev.name == "storyBeat" and ev.data.beat == "tower_door" then -- 451
					self:showMuteCaption("knockReply", 2) -- 452
				end -- 452
				ei = ei + 1 -- 449
			end -- 449
		end -- 449
	end -- 449
	if p.flash ~= "" and p.flash ~= self.lastFlashSeen then -- 456
		self.lastFlashSeen = p.flash -- 457
		if (string.find(p.flash, "枯枝", nil, true) or 0) - 1 >= 0 then -- 458
			self:showMuteCaption("twigSnap", 1.8) -- 459
		elseif (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 then -- 460
			self:showMuteCaption("basinRing", 1.8) -- 461
		elseif (string.find(p.flash, "砖", nil, true) or 0) - 1 >= 0 and key == "village" then -- 462
			self:showMuteCaption("brickClink", 1.8) -- 463
		end -- 463
	end -- 463
	local calmingNow = p.escort.state == "calming" -- 468
	if calmingNow and not self.lastEscortCalming then -- 469
		self:showMuteCaption("knockTwo", 2) -- 470
		self.triggeredBeats.calming_d04 = false -- 471
		self:triggerOnce("calming_d04", {"D04"}, true) -- 472
	end -- 472
	self.lastEscortCalming = calmingNow -- 474
	if key == "prologue" then -- 477
		if p.phase == "prologue-wake" then -- 478
			if p.introTick < 120 then -- 479
				self:triggerOnce("p0_wake_father", {"D30"}, true) -- 480
			else -- 480
				self:triggerOnce("p0_wake_mother", {"D31"}, true) -- 482
			end -- 482
		elseif p.phase == "prologue-shadow" then -- 484
			if p.introTick < 90 then -- 485
				self:triggerOnce("p0_shadow_call", {"D32"}, true) -- 486
			else -- 486
				self:triggerOnce("p0_shadow_raider", {"D33"}, true) -- 488
			end -- 488
		elseif p.phase == "prologue-escape" then -- 490
			self:triggerOnce("p0_shadow_raider", {"D33"}) -- 491
			self:triggerOnce("p0_escape_cry", {"D34"}) -- 492
		elseif p.phase == "prologue-hide" then -- 493
			self.queuedLines = {} -- 495
			if self.activeLine ~= nil and self.activeLine.id ~= "D34" then -- 496
				self:setActiveLine(nil) -- 497
			elseif self.activeLine ~= nil and self.activeLineT > 0.65 then -- 498
				self.activeLineT = 0.65 -- 499
			end -- 499
		elseif p.phase == "prologue-wait" then -- 501
			self:triggerOnce("p1_call", {"D35", "D36"}, true) -- 502
		elseif p.phase == "prologue-give" then -- 503
			self:triggerOnce("p2_give", {"D01", "D02", "D03"}, true) -- 505
		elseif p.phase == "prologue-follow" then -- 506
			if interactPressed and px >= ox + 420 and px <= ox + 560 and math.abs(p.player.y) < 20 then -- 508
				self:triggerOnce("p3_well", {"D21", "D22"}, true) -- 509
			end -- 509
			if interactPressed and px <= ox + 175 and math.abs(p.player.y) < 20 then -- 512
				self:triggerOnce("opt_pinwheel", {"OPT_PINWHEEL"}, true) -- 513
			end -- 513
		end -- 513
		return -- 516
	end -- 516
	if key == "s1-crossroad" then -- 519
		if px < ox + 260 then -- 520
			self:triggerOnce("s1_standoff", {"D23", "D24"}) -- 521
		elseif px >= ox + 380 and self.activeLine ~= nil and self.activeLine.id == "D23" then -- 522
			self:setActiveLine(nil) -- 524
			self.queuedLines = {} -- 525
		end -- 525
		if px >= ox + 920 then -- 527
			self:triggerOnce("s1_after_fight", {"D40", "D41"}) -- 528
		end -- 528
		return -- 530
	end -- 530
	if key == "s2-drygoods" then -- 533
		local boardOpen = false -- 534
		local bi = 0 -- 535
		do -- 535
			bi = 0 -- 536
			while bi < #p.boxes do -- 536
				if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then -- 537
					boardOpen = true -- 538
					break -- 539
				end -- 539
				bi = bi + 1 -- 536
			end -- 536
		end -- 536
		if not boardOpen and px >= ox + 290 and px <= ox + 520 then -- 542
			self:triggerOnce("s2_hint_board", {"D05"}) -- 543
		end -- 543
		if boardOpen and not self.lastS2BoardOpen then -- 545
			self:showMuteCaption("boardDrop", 2) -- 546
			self:triggerOnce("s2_board_drop", {"D42"}, true) -- 547
		end -- 547
		if boardOpen and interactPressed and px >= ox + 470 and px <= ox + 640 and math.abs(p.player.y) < 20 then -- 550
			self:triggerOnce("opt_shadowdisc", {"OPT_SHADOWDISC"}, true) -- 551
		end -- 551
		if interactPressed and px >= ox + 1280 and px <= ox + 1440 and math.abs(p.player.y) < 20 then -- 554
			self:triggerOnce("opt_needlebox", {"OPT_NEEDLEBOX"}, true) -- 555
		end -- 555
		self.lastS2BoardOpen = boardOpen -- 557
		return -- 558
	end -- 558
	if key == "s3-archway" then -- 561
		if px >= ox + 660 and p.partner.alive and math.abs(p.partner.x - px) <= 150 then -- 562
			self:triggerOnce("s3_rejoin", {"D06"}) -- 563
		end -- 563
		return -- 565
	end -- 565
	if key == "c1-yard" then -- 568
		if px >= ox + 220 and px <= ox + 640 then -- 569
			self:triggerOnce("c1_enter", {"C1A", "C1B"}) -- 570
		end -- 570
		local latchRaised = p.run.c1Latch == true -- 572
		if latchRaised and not self.lastC1LatchRaised then -- 573
			self:showMuteCaption("latchOpen", 2) -- 574
			self:triggerOnce("c1_latch", {"C1C"}, true) -- 575
		end -- 575
		self.lastC1LatchRaised = latchRaised -- 577
		return -- 578
	end -- 578
	if key == "c2-granary" then -- 581
		if not p.cartDocked and px >= ox + 260 then -- 582
			self:triggerOnce("c2_groove", {"D07", "D43"}) -- 583
		end -- 583
		if p.cartDocked and not self.lastCartDocked then -- 585
			self:showMuteCaption("latchOpen", 2) -- 586
			self:triggerOnce("c2_docked", {"D08"}, true) -- 587
		end -- 587
		self.lastCartDocked = p.cartDocked -- 589
		return -- 590
	end -- 590
	if key == "gate" then -- 593
		if p.phase == "gate-idle" then -- 594
			self.gateHoldCleared = false -- 595
			self:triggerOnce("g1_winch", {"D59", "D60"}) -- 597
		elseif p.phase == "gate-hold" then -- 598
			if not self.gateHoldCleared then -- 600
				self.gateHoldCleared = true -- 601
				self:setActiveLine(nil) -- 602
				self.queuedLines = {} -- 603
			end -- 603
			if p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp then -- 605
				self:triggerOnce("g2_wound", {"GATE_WOUND"}, true) -- 606
			end -- 606
		elseif p.phase == "gate-send" then -- 608
			self:triggerOnce("g3_farewell", {"D10", "D45"}, true) -- 610
		elseif p.phase == "gate-farewell" or p.phase == "gate-count" then -- 611
			if self.activeLine ~= nil then -- 613
				self:setActiveLine(nil) -- 614
				self.queuedLines = {} -- 615
			end -- 615
		elseif p.phase == "gate-wait" then -- 617
			self:triggerOnce("g4_reunion_call", {"D48", "D49"}, true) -- 618
		elseif p.phase == "gate-hand" then -- 619
			if self.activeLine ~= nil then -- 620
				self:setActiveLine(nil) -- 621
				self.queuedLines = {} -- 622
			end -- 622
		end -- 622
		return -- 625
	end -- 625
	if key == "gatepath" then -- 628
		self:triggerOnce("g06_north", {"G06A", "G06B"}) -- 629
		local carryingNow = p.phase == "gatepath-carry" or p.carryOn -- 630
		if carryingNow and not self.lastGatepathCarry then -- 631
			self:triggerOnce("g06_carry", {"G06C", "D51", "D52"}, true) -- 632
		end -- 632
		self.lastGatepathCarry = carryingNow -- 634
		return -- 635
	end -- 635
	if key == "escort1" then -- 639
		if px >= ox + 170 and px <= ox + 460 then -- 640
			self:triggerOnce("e1_start", {"E1A", "E1B"}) -- 641
		end -- 641
		return -- 643
	end -- 643
	if key == "escort2" then -- 646
		if px >= ox + 220 and px <= ox + 520 then -- 647
			self:triggerOnce("e2_granary", {"E2A", "E2B"}) -- 648
		end -- 648
		return -- 650
	end -- 650
	if key == "escort3" then -- 653
		if px >= ox + 440 and px <= ox + 710 then -- 654
			self:triggerOnce("e3_bench_rest", {"E3A", "E3B"}) -- 655
		end -- 655
		if events ~= nil and events.benchCrafted then -- 657
			local lineId = p.run.story.craftedWeapon == "lantern_gun" and "E3C_LANTERN" or "E3C" -- 658
			self:triggerOnce("e3_bench_crafted", {lineId}, true) -- 659
		end -- 659
		return -- 661
	end -- 661
	if key == "escort4" then -- 664
		if px >= ox + 190 and px <= ox + 460 then -- 665
			self:triggerOnce("e4_cliff", {"E4A", "E4B"}) -- 666
		end -- 666
		return -- 668
	end -- 668
	if key == "escort5" then -- 671
		if px >= ox + 180 and px <= ox + 420 then -- 672
			self:triggerOnce("e5_dawn", {"E5A", "E5B"}) -- 673
		end -- 673
		return -- 675
	end -- 675
	if key == "outside" then -- 678
		if px >= ox + 760 and px <= ox + 1020 then -- 680
			self:triggerOnce("o3_salt_wind", {"O3_WIND"}) -- 681
		end -- 681
		if interactPressed and px >= ox + 830 and px <= ox + 950 and math.abs(p.player.y) < 20 then -- 683
			self:triggerOnce("opt_shell", {"OPT_SHELL"}, true) -- 684
		end -- 684
		return -- 686
	end -- 686
	if key == "village" then -- 689
		if not p.passed and px >= ox + 170 and px <= ox + 420 then -- 691
			self:triggerOnce("v1_scav_motives", {"V1_SCAV"}) -- 692
		end -- 692
		if p.passed and px >= ox + 550 and px <= ox + 690 then -- 695
			self:triggerOnce("v3_grate_ask", {"D27"}) -- 696
			if interactPressed and self.triggeredBeats.v3_grate_ask then -- 697
				self:triggerOnce("v3_grate_reply", {"D28", "D29"}, true) -- 698
			end -- 698
		end -- 698
		return -- 701
	end -- 701
	if key == "forest" then -- 704
		local waterBeat = events ~= nil and __TS__ArraySome( -- 706
			events.storyBeats, -- 706
			function(____, b) return b.beat == "water_lantern" end -- 706
		) -- 706
		if waterBeat or px >= ox + 1190 then -- 707
			self:triggerOnce("f4_creek_lamp", {"F4_CREEK"}) -- 708
		end -- 708
		if interactPressed and px >= ox + 300 and px <= ox + 400 and p.player.crouch then -- 710
			self:triggerOnce("opt_hollow", {"OPT_HOLLOW"}, true) -- 711
		end -- 711
		return -- 713
	end -- 713
	if key == "tower" then -- 716
		if p.phase == "tower-wait" and interactPressed and px >= ox + 300 and px <= ox + 385 then -- 718
			self:triggerOnce("opt_lantern", {"OPT_LANTERN"}, true) -- 719
		elseif p.phase == "tower-enter" then -- 720
			self:triggerOnce("t2_knock", {"D14", "D15"}, true) -- 722
		elseif p.phase == "tower-desk" then -- 723
			if p.storyRoute == "soldier" then -- 724
				self:triggerOnce("t3_soldier_talk", { -- 725
					"D53", -- 725
					"D54", -- 725
					"D16", -- 725
					"D17", -- 725
					"D63", -- 725
					"D64" -- 725
				}) -- 725
			else -- 725
				self:triggerOnce("t3_child_talk", { -- 727
					"D16", -- 727
					"D17", -- 727
					"D63", -- 727
					"D64", -- 727
					"D18", -- 727
					"D19" -- 727
				}) -- 727
			end -- 727
		elseif p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 then -- 729
			self:triggerOnce("t3_reunion_end", {"D55", "D56", "D65"}, true) -- 731
		end -- 731
	end -- 731
end -- 431
function NarrativeRenderer.prototype.speakerWorldX(self, p, line) -- 736
	local sp = speakerIdOf(line) -- 737
	if sp == "zhoushu" then -- 738
		if not p.childMode then -- 739
			return p.player.x -- 739
		end -- 739
		return p.partner.alive and p.partner.x or nil -- 740
	end -- 740
	if sp == "xiaoman" then -- 742
		if p.childMode then -- 743
			return p.player.x -- 743
		end -- 743
		if p.carryOn then -- 744
			return p.player.x -- 744
		end -- 744
		return p.partner.alive and p.partner.x or p.player.x -- 745
	end -- 745
	if sp == "raider" then -- 747
		local bestX -- 748
		local bestDist = 1000000000 -- 749
		local i = 0 -- 750
		do -- 750
			i = 0 -- 751
			while i < #p.enemies do -- 751
				local e = p.enemies[i + 1] -- 752
				if e.alive then -- 753
					local d = math.abs(e.x - p.player.x) -- 754
					if d < bestDist then -- 755
						bestDist = d -- 756
						bestX = e.x -- 757
					end -- 757
				end -- 757
				i = i + 1 -- 751
			end -- 751
		end -- 751
		return bestX -- 761
	end -- 761
	if sp == "scavenger" then -- 763
		return p.scavX > 0 and p.scavX or p.ox + 520 -- 764
	end -- 764
	if sp == "guard" then -- 766
		return p.ox + 600 -- 767
	end -- 767
	return nil -- 769
end -- 736
function NarrativeRenderer.prototype.update(self, dt, p, events, interactPressed, audio) -- 772
	if interactPressed == nil then -- 772
		interactPressed = false -- 772
	end -- 772
	self.time = self.time + dt -- 773
	if self.lastRoomKey ~= p.room.key then -- 774
		self:onEnterRoom(p.room.key) -- 775
	end -- 775
	if self.muteCaptionT > 0 then -- 777
		self.muteCaptionT = math.max(0, self.muteCaptionT - dt) -- 778
	end -- 778
	if self.activeLine ~= nil then -- 780
		self.activeLineElapsed = self.activeLineElapsed + dt -- 781
		self.activeLineT = self.activeLineT - dt -- 782
		if self.activeLineT <= 0 then -- 783
			local next = table.remove(self.queuedLines, 1) -- 784
			self:setActiveLine(next) -- 785
		end -- 785
	end -- 785
	self:stepScriptedBeats(p, events, interactPressed) -- 788
	if audio ~= nil and self.activeLine ~= nil and self.activeLineSeq ~= self.lastCuedSeq then -- 791
		self.lastCuedSeq = self.activeLineSeq -- 792
		if self.activeLine.voiced ~= true then -- 793
			audio:playDialogueCue( -- 794
				speakerIdOf(self.activeLine), -- 795
				self:speakerWorldX(p, self.activeLine), -- 796
				self.activeLine.urgent == true -- 797
			) -- 797
		end -- 797
	end -- 797
	local wantCinema = p.room.key == "prologue" and p.phase == "prologue-give" or p.room.key == "gate" and (p.phase == "gate-farewell" or p.phase == "gate-count" or p.phase == "gate-wait" or p.phase == "gate-hand") or p.reloadOpen or (p.room.key == "tower" or p.room.key == "museum") and p.phase ~= "tower-wait" -- 802
	local target = wantCinema and 1 or 0 -- 807
	self.letterbox = self.letterbox + (target - self.letterbox) * math.min(1, dt * 4.5) -- 808
	if p.room.key == "tower" and p.phase ~= "tower-wait" then -- 811
		self.bannerT = 0 -- 812
	end -- 812
	if p.room.key == "prologue" then -- 814
		if self.lastProloguePhase == "prologue-give" and p.phase == "prologue-follow" then -- 815
			self.notePeekT = 2.8 -- 817
		end -- 817
		self.lastProloguePhase = p.phase -- 819
	end -- 819
	if self.notePeekT > 0 then -- 821
		self.notePeekT = math.max(0, self.notePeekT - dt) -- 822
	end -- 822
	if self.bannerT > 0 then -- 824
		self.bannerT = math.max(0, self.bannerT - dt) -- 825
	end -- 825
	if self.wipeT > 0 then -- 827
		self.wipeT = math.max(0, self.wipeT - dt * 2.4) -- 828
	end -- 828
end -- 772
function NarrativeRenderer.prototype.draw(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, cam, uiScale, worldPromptActive) -- 832
	if assistHintsEnabled == nil then -- 841
		assistHintsEnabled = true -- 841
	end -- 841
	if inputMode == nil then -- 842
		inputMode = "kbm" -- 842
	end -- 842
	if gamepadLayout == nil then -- 843
		gamepadLayout = "xbox" -- 843
	end -- 843
	if safe == nil then -- 844
		safe = ZERO_SAFE_INSETS -- 844
	end -- 844
	if uiScale == nil then -- 846
		uiScale = 1 -- 846
	end -- 846
	if worldPromptActive == nil then -- 847
		worldPromptActive = false -- 847
	end -- 847
	if self.letterbox > 0.01 then -- 850
		local barH = math.floor(70 * self.letterbox + 0.5) -- 851
		uiDraw:drawRect( -- 852
			Rect(0, h - barH, w, barH), -- 852
			Color(8, 10, 16, 242) -- 852
		) -- 852
		uiDraw:drawRect( -- 853
			Rect(0, 0, w, barH), -- 853
			Color(8, 10, 16, 242) -- 853
		) -- 853
		uiInkDraw:drawSegment( -- 854
			Vec2(0, h - barH), -- 854
			Vec2(w, h - barH), -- 854
			0.7, -- 854
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 854
		) -- 854
		uiInkDraw:drawSegment( -- 855
			Vec2(0, barH), -- 855
			Vec2(w, barH), -- 855
			0.7, -- 855
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 855
		) -- 855
	end -- 855
	if p.room.key == "gate" and p.phase == "gate-count" then -- 859
		self:drawGateCountOverlay( -- 860
			uiDraw, -- 860
			uiInkDraw, -- 860
			art, -- 860
			texts, -- 860
			p, -- 860
			w, -- 860
			h -- 860
		) -- 860
	end -- 860
	local showRegistry = p.room.key == "tower" and (p.phase == "tower-end" or p.phase == "tower-given" and p.phaseTick >= 120) -- 864
	if showRegistry then -- 865
		self:drawTowerRegistryCard( -- 866
			uiDraw, -- 866
			uiInkDraw, -- 866
			uiGlow, -- 866
			art, -- 866
			texts, -- 866
			p, -- 866
			w, -- 866
			h, -- 866
			assistHintsEnabled, -- 866
			inputMode, -- 866
			gamepadLayout -- 866
		) -- 866
	end -- 866
	if not p.paused and not showRegistry then -- 870
		if cam ~= nil and self.letterbox < 0.35 then -- 871
			self:drawDiscoveryMarkers( -- 872
				uiDraw, -- 872
				uiInkDraw, -- 872
				uiGlow, -- 872
				art, -- 872
				texts, -- 872
				p, -- 872
				cam, -- 872
				uiScale, -- 872
				assistHintsEnabled, -- 872
				inputMode, -- 872
				gamepadLayout, -- 872
				w, -- 872
				h, -- 872
				safe -- 872
			) -- 872
		end -- 872
		self:drawGuidanceStrip( -- 874
			uiDraw, -- 874
			uiInkDraw, -- 874
			art, -- 874
			texts, -- 874
			p, -- 874
			w, -- 874
			h, -- 874
			assistHintsEnabled, -- 874
			inputMode, -- 874
			gamepadLayout, -- 874
			safe -- 874
		) -- 874
		self:drawDialogueStrip( -- 875
			uiDraw, -- 875
			uiInkDraw, -- 875
			uiGlow, -- 875
			art, -- 875
			texts, -- 875
			p, -- 875
			w, -- 875
			h, -- 875
			inputMode, -- 875
			safe, -- 875
			cam, -- 875
			uiScale, -- 875
			worldPromptActive -- 875
		) -- 875
		if self.notePeekT > 0 and p.room.key == "prologue" and p.phase == "prologue-follow" then -- 876
			self:drawNeedleNotePeek( -- 877
				uiDraw, -- 877
				uiInkDraw, -- 877
				art, -- 877
				texts, -- 877
				w, -- 877
				h, -- 877
				safe -- 877
			) -- 877
		end -- 877
	end -- 877
	if self.bannerT > 0 and not p.paused then -- 882
		self:drawAreaBanner( -- 883
			uiDraw, -- 883
			uiInkDraw, -- 883
			art, -- 883
			texts, -- 883
			p.room.key, -- 883
			w, -- 883
			h -- 883
		) -- 883
	end -- 883
	if self.wipeT > 0.01 then -- 887
		local k = math.min(1, self.wipeT * 1.15) -- 888
		local a = math.floor(255 * k * k + 0.5) -- 889
		uiDraw:drawRect( -- 890
			Rect(0, 0, w, h), -- 890
			Color(9, 11, 17, a) -- 890
		) -- 890
		art:tryPlace( -- 891
			"ink_petal_mist", -- 891
			"wipe_mist", -- 891
			w * 0.5, -- 891
			h * 0.5, -- 891
			w * 0.65, -- 891
			h * 0.65, -- 891
			{ -- 891
				color = toColor(PALETTE.inkMist), -- 892
				opacity = 0.2 * self.wipeT, -- 892
				layer = 5 -- 892
			} -- 892
		) -- 892
	end -- 892
end -- 832
function NarrativeRenderer.prototype.drawCutsceneDialogue(self, uiDraw, uiInkDraw, art, texts, p, w, h, safe, uiGlow) -- 902
	if safe == nil then -- 910
		safe = ZERO_SAFE_INSETS -- 910
	end -- 910
	if p.paused then -- 913
		return -- 914
	end -- 914
	local key = p.room.key -- 916
	local allowDialogue = key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide" and self.activeLine ~= nil and self.activeLine.id == "D34" or p.phase == "prologue-give") or key == "gate" and p.phase == "gate-wait" or key == "tower" and p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 -- 917
	local cx = w * 0.5 -- 927
	local cy = (key == "gate" and p.phase == "gate-wait" and 78 or 54) + safe.bottom * 0.5 -- 928
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 930
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 931
		local capY = cy + 52 -- 932
		drawSilkVeil( -- 933
			uiDraw, -- 933
			art, -- 933
			"cut_mute_veil", -- 933
			cx, -- 933
			capY, -- 933
			172, -- 933
			26, -- 933
			PALETTE.inkWarm, -- 933
			0.76 * capAlpha, -- 933
			0 -- 933
		) -- 933
		texts:put( -- 934
			"xs", -- 934
			self.muteCaption, -- 934
			cx, -- 934
			capY, -- 934
			toColor(PALETTE.amberCore), -- 934
			0.5, -- 934
			0.5, -- 934
			"Center", -- 934
			1.4, -- 934
			0.94 * capAlpha, -- 934
			0.08 -- 934
		) -- 934
	end -- 934
	if not allowDialogue or self.activeLine == nil then -- 937
		return -- 938
	end -- 938
	self.lastRenderMode = "cinematic" -- 940
	local sp = speakerIdOf(self.activeLine) -- 941
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 942
	____exports.drawCinematicDialoguePanel( -- 943
		uiDraw, -- 943
		uiInkDraw, -- 943
		uiGlow, -- 943
		art, -- 943
		texts, -- 943
		{ -- 943
			speaker = sp, -- 944
			who = self.activeLine.who, -- 945
			text = self.activeLine.text, -- 946
			urgent = self.activeLine.urgent == true, -- 947
			alpha = fadeOut, -- 948
			elapsed = self.activeLineElapsed, -- 949
			cx = cx, -- 950
			cy = cy, -- 951
			maxW = w - 56 - safe.left - safe.right, -- 952
			slotPrefix = "cut_dlg", -- 953
			pulsePhase = self.time -- 954
		} -- 954
	) -- 954
end -- 902
function NarrativeRenderer.prototype.isCombatNoiseFlash(self, fl) -- 959
	return fl == "命中" or fl == "打空" or fl == "翻滚" or fl == "翻滚结束" or (string.find(fl, "敌兵出现", nil, true) or 0) - 1 == 0 or (string.find(fl, "盾面挡下", nil, true) or 0) - 1 == 0 -- 960
end -- 959
function NarrativeRenderer.prototype.isKeyHintSegment(self, seg) -- 968
	return (string.find(seg, "按 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "点 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Shift", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Ctrl", nil, true) or 0) - 1 >= 0 or (string.find(seg, "A/D", nil, true) or 0) - 1 >= 0 or (string.find(seg, "限时", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 再玩", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拉开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 敲", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 递", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 送", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 交", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拿", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 选", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 1", nil, true) or 0) - 1 >= 0 -- 969
end -- 968
function NarrativeRenderer.prototype.stripKeyHintClause(self, fl) -- 991
	if not self:isKeyHintSegment(fl) then -- 992
		return fl -- 993
	end -- 993
	local parts = __TS__StringSplit(fl, " · ") -- 995
	if #parts <= 1 then -- 996
		return "" -- 997
	end -- 997
	local kept = {} -- 999
	local i = 0 -- 1000
	do -- 1000
		i = 0 -- 1001
		while i < #parts do -- 1001
			local seg = __TS__StringTrim(parts[i + 1]) -- 1002
			if seg ~= "" and not self:isKeyHintSegment(seg) then -- 1003
				kept[#kept + 1] = seg -- 1004
			end -- 1004
			i = i + 1 -- 1001
		end -- 1001
	end -- 1001
	return table.concat(kept, " · ") -- 1007
end -- 991
function NarrativeRenderer.prototype.drawGuidanceStrip(self, uiDraw, uiInkDraw, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 1015
	if self.letterbox > 0.45 then -- 1028
		return -- 1029
	end -- 1029
	local raw = self:composeGuidanceLine(p, assistHintsEnabled) -- 1031
	if raw.text == "" then -- 1032
		return -- 1033
	end -- 1033
	local text = assistHintsEnabled and getActiveTarget():adaptHintSentence(raw.text, inputMode, gamepadLayout) or raw.text -- 1035
	local cx = w * 0.5 -- 1038
	local hasGateTopHud = p.room.key == "gate" and (p.phase == "gate-idle" or p.phase == "gate-hold" or p.phase == "gate-wait" or p.phase == "gate-hand") -- 1039
	local hasChecklistTopHud = assistHintsEnabled and (p.room.key == "checkpoint" or p.room.key == "outside") -- 1040
	local hasTalentTopHud = #p:getStoryTalentOffers() > 0 and not p.craftBench.active and not p.reloadOpen -- 1041
	if hasTalentTopHud and not raw.urgent then -- 1042
		return -- 1043
	end -- 1043
	local topOffset = hasGateTopHud and 102 or (hasChecklistTopHud and 84 or 42) -- 1045
	local cy = h - topOffset - safe.top -- 1046
	local hasCue = raw.cue ~= "" -- 1047
	local textW = visualTextWidth(text, 15) -- 1048
	local contentW = textW + (hasCue and 36 or 0) -- 1049
	local stripW = math.min( -- 1050
		w - 360 - safe.left - safe.right, -- 1050
		math.max(240, contentW + 76) -- 1050
	) -- 1050
	local stripH = 30 -- 1051
	local alpha = self.bannerT > 1.8 and not raw.urgent and 0.55 or 0.9 -- 1052
	drawSilkVeil( -- 1054
		uiDraw, -- 1054
		art, -- 1054
		"guide_top_veil", -- 1054
		cx, -- 1054
		cy, -- 1054
		stripW, -- 1054
		stripH, -- 1054
		raw.urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 1054
		0.68 * alpha, -- 1054
		-1 -- 1054
	) -- 1054
	drawHairline( -- 1055
		uiInkDraw, -- 1055
		art, -- 1055
		"guide_top_line", -- 1055
		cx, -- 1055
		cy + 13, -- 1055
		stripW * 0.56, -- 1055
		raw.urgent and PALETTE.rouge or PALETTE.silkDim, -- 1055
		(raw.urgent and 0.64 or 0.34) * alpha, -- 1055
		false, -- 1055
		2 -- 1055
	) -- 1055
	if hasCue then -- 1057
		local startX = cx - contentW * 0.5 -- 1058
		local cueCol = raw.urgent and PALETTE.rouge or (p.childMode and PALETTE.amber or PALETTE.cyan) -- 1059
		drawBlossomDot( -- 1060
			uiInkDraw, -- 1060
			art, -- 1060
			"guide_cue_dot", -- 1060
			startX + 4, -- 1060
			cy, -- 1060
			8, -- 1060
			cueCol, -- 1060
			0.88 * alpha, -- 1060
			4 -- 1060
		) -- 1060
		texts:put( -- 1061
			"xs", -- 1061
			raw.cue, -- 1061
			startX + 18, -- 1061
			cy, -- 1061
			toColor(raw.urgent and PALETTE.crimsonCore or cueCol), -- 1061
			0.5, -- 1061
			0.5, -- 1061
			"Center", -- 1061
			0, -- 1061
			0.94 * alpha, -- 1061
			0.08 -- 1061
		) -- 1061
		uiInkDraw:drawSegment( -- 1062
			Vec2(startX + 29, cy - 6), -- 1062
			Vec2(startX + 29, cy + 6), -- 1062
			0.65, -- 1062
			toColor(PALETTE.silkDim, 95 * alpha) -- 1062
		) -- 1062
		texts:put( -- 1063
			"xs", -- 1063
			text, -- 1063
			startX + 36, -- 1063
			cy, -- 1063
			toColor(raw.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1063
			0, -- 1063
			0.5, -- 1063
			"Left", -- 1063
			0.6, -- 1063
			0.94 * alpha, -- 1063
			0.08 -- 1063
		) -- 1063
	else -- 1063
		texts:put( -- 1065
			"xs", -- 1065
			text, -- 1065
			cx, -- 1065
			cy, -- 1065
			toColor(raw.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1065
			0.5, -- 1065
			0.5, -- 1065
			"Center", -- 1065
			0.6, -- 1065
			0.92 * alpha, -- 1065
			0.08 -- 1065
		) -- 1065
	end -- 1065
end -- 1015
function NarrativeRenderer.prototype.resolveSpeakerAnchor(self, p, sp) -- 1070
	if sp == "zhoushu" then -- 1071
		if not p.childMode then -- 1072
			return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1073
		end -- 1073
		if p.partner.alive then -- 1075
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 24, depth = p.partner.depth} -- 1076
		end -- 1076
		return nil -- 1078
	end -- 1078
	if sp == "xiaoman" then -- 1080
		if p.childMode then -- 1081
			return {x = p.player.x, y = p.player.y + p.player.h + 22, depth = p.player.depth} -- 1082
		end -- 1082
		if p.carryOn then -- 1084
			return {x = p.player.x - p.player.facing * 10, y = p.player.y + p.player.h + 30, depth = p.player.depth} -- 1085
		end -- 1085
		if p.partner.alive then -- 1091
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 22, depth = p.partner.depth} -- 1092
		end -- 1092
		return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1094
	end -- 1094
	if sp == "raider" then -- 1096
		local best -- 1097
		local bestDist = 1000000000 -- 1098
		local i = 0 -- 1099
		do -- 1099
			i = 0 -- 1100
			while i < #p.enemies do -- 1100
				local e = p.enemies[i + 1] -- 1101
				if e.alive then -- 1102
					local d = math.abs(e.x - p.player.x) -- 1103
					if d < bestDist then -- 1104
						bestDist = d -- 1105
						best = {x = e.x, y = e.y + e.h + 22, depth = e.depth or 0} -- 1106
					end -- 1106
				end -- 1106
				i = i + 1 -- 1100
			end -- 1100
		end -- 1100
		return best -- 1110
	end -- 1110
	if sp == "scavenger" then -- 1112
		local sx = p.scavX > 0 and p.scavX or p.ox + 520 -- 1113
		return {x = sx, y = 84, depth = 0} -- 1114
	end -- 1114
	if sp == "guard" and p.room.key == "tower" then -- 1116
		local gx = p.phase == "tower-enter" and p.ox + 490 or p.ox + 605 -- 1117
		return {x = gx, y = 112, depth = 0} -- 1118
	end -- 1118
	return nil -- 1120
end -- 1070
function NarrativeRenderer.prototype.drawBarkBubble(self, uiDraw, uiInkDraw, uiGlow, art, texts, line, anchor, cam, uiScale, w, h, safe, worldPromptActive) -- 1128
	local sp = speakerIdOf(line) -- 1143
	local urgent = line.urgent == true -- 1144
	local accent = ____exports.speakerAccentOf(sp, urgent) -- 1145
	local enterK = math.max( -- 1146
		0, -- 1146
		math.min(1, self.activeLineElapsed / 0.14) -- 1146
	) -- 1146
	local ease = 1 - (1 - enterK) * (1 - enterK) -- 1147
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1148
	local alpha = (0.28 + 0.72 * ease) * fadeOut -- 1149
	local pt = cam:worldToScreen(anchor.x, anchor.y, anchor.depth) -- 1151
	local scale = math.max(0.25, uiScale) -- 1152
	local rawX = pt.x / scale -- 1153
	local rawY = pt.y / scale + (worldPromptActive and 42 or 0) + (1 - ease) * -6 -- 1154
	local nameLabel = line.who ~= "" and line.who or ____exports.speakerSealOf(sp) -- 1156
	local nameW = visualTextWidth(nameLabel, 15) -- 1157
	local maxBubW = math.min(w - 64 - safe.left - safe.right, 520) -- 1158
	local bodySmW = visualTextWidth(line.text, 18) -- 1159
	local useXs = nameW + bodySmW + 46 > maxBubW -- 1160
	local bodyW = useXs and visualTextWidth(line.text, 15) or bodySmW -- 1161
	local bubW = math.min( -- 1162
		maxBubW, -- 1162
		math.max(180, nameW + bodyW + 48) -- 1162
	) -- 1162
	local bubH = 42 -- 1163
	local minX = bubW * 0.5 + 22 + safe.left -- 1165
	local maxX = w - bubW * 0.5 - 22 - safe.right -- 1166
	local bx = math.max( -- 1167
		minX, -- 1167
		math.min(maxX, rawX) -- 1167
	) -- 1167
	local minY = 98 + safe.bottom -- 1168
	local maxY = h - 118 - safe.top -- 1169
	local by = math.max( -- 1170
		minY, -- 1170
		math.min(maxY, rawY + bubH * 0.5 + 12) -- 1170
	) -- 1170
	self.lastRenderMode = "bark" -- 1172
	self.lastBubbleX = bx -- 1173
	self.lastBubbleY = by -- 1174
	local leftX = bx - bubW * 0.5 -- 1176
	local botY = by - bubH * 0.5 -- 1177
	local topY = by + bubH * 0.5 -- 1178
	fillRadialGlow( -- 1181
		uiGlow, -- 1182
		bx, -- 1183
		by, -- 1184
		bubW * 0.52, -- 1185
		bubH * 0.95, -- 1186
		toColor( -- 1187
			accent, -- 1187
			math.floor(32 * alpha + 0.5) -- 1187
		), -- 1187
		toColor(accent, 0), -- 1188
		10 -- 1189
	) -- 1189
	uiDraw:drawRect( -- 1191
		Rect(leftX, botY, bubW, bubH), -- 1192
		Color( -- 1193
			10, -- 1193
			14, -- 1193
			22, -- 1193
			math.floor(234 * alpha + 0.5) -- 1193
		), -- 1193
		1.15, -- 1194
		toColor( -- 1195
			accent, -- 1195
			math.floor((urgent and 220 or 175) * alpha + 0.5) -- 1195
		) -- 1195
	) -- 1195
	drawHairline( -- 1197
		uiInkDraw, -- 1197
		art, -- 1197
		"bark_top_line", -- 1197
		bx, -- 1197
		topY, -- 1197
		bubW * 0.72, -- 1197
		accent, -- 1197
		0.72 * alpha, -- 1197
		false, -- 1197
		3 -- 1197
	) -- 1197
	local tipX = math.max( -- 1200
		leftX + 18, -- 1200
		math.min(leftX + bubW - 18, rawX) -- 1200
	) -- 1200
	uiDraw:drawPolygon( -- 1201
		{ -- 1202
			Vec2(tipX - 7, botY + 0.5), -- 1202
			Vec2(tipX + 7, botY + 0.5), -- 1202
			Vec2(tipX, botY - 8) -- 1202
		}, -- 1202
		Color( -- 1203
			10, -- 1203
			14, -- 1203
			22, -- 1203
			math.floor(234 * alpha + 0.5) -- 1203
		), -- 1203
		0.9, -- 1204
		toColor( -- 1205
			accent, -- 1205
			math.floor(175 * alpha + 0.5) -- 1205
		) -- 1205
	) -- 1205
	local padX = 14 -- 1209
	local nameX = leftX + padX -- 1210
	local divX = nameX + nameW + 9 -- 1211
	local textX = divX + 10 -- 1212
	texts:put( -- 1213
		"xs", -- 1213
		nameLabel, -- 1213
		nameX, -- 1213
		by, -- 1213
		toColor(urgent and PALETTE.crimsonCore or accent), -- 1213
		0, -- 1213
		0.5, -- 1213
		"Left", -- 1213
		0.8, -- 1213
		0.96 * alpha, -- 1213
		0.08 -- 1213
	) -- 1213
	uiInkDraw:drawSegment( -- 1214
		Vec2(divX, by - 9), -- 1214
		Vec2(divX, by + 9), -- 1214
		0.8, -- 1214
		toColor( -- 1214
			accent, -- 1214
			math.floor(115 * alpha + 0.5) -- 1214
		) -- 1214
	) -- 1214
	texts:put( -- 1215
		useXs and "xs" or "sm", -- 1216
		line.text, -- 1217
		textX, -- 1218
		by, -- 1219
		toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 1220
		0, -- 1221
		0.5, -- 1222
		"Left", -- 1223
		useXs and 0.5 or 0.7, -- 1224
		0.99 * alpha, -- 1225
		0.08 -- 1226
	) -- 1226
end -- 1128
function NarrativeRenderer.prototype.drawNeedleNotePeek(self, uiDraw, uiInkDraw, art, texts, w, h, safe) -- 1233
	local fadeIn = math.min(1, (2.8 - self.notePeekT) / 0.28) -- 1242
	local fadeOut = math.min(1, self.notePeekT / 0.55) -- 1243
	local alpha = math.max( -- 1244
		0, -- 1244
		math.min(1, fadeIn * fadeOut) -- 1244
	) -- 1244
	if alpha <= 0.02 then -- 1245
		return -- 1246
	end -- 1246
	local cardW = 276 -- 1248
	local cardH = 86 -- 1249
	local cx = w - cardW * 0.5 - 28 - safe.right -- 1250
	local cy = h - 134 - safe.top -- 1251
	local lx = cx - cardW * 0.5 -- 1252
	local by = cy - cardH * 0.5 -- 1253
	if not art:tryPlace( -- 1255
		"ink_song_paper", -- 1255
		"note_peek_paper", -- 1255
		cx, -- 1255
		cy, -- 1255
		cardW, -- 1255
		cardH, -- 1255
		{opacity = 0.94 * alpha, layer = 1} -- 1255
	) then -- 1255
		uiDraw:drawRect( -- 1256
			Rect(lx, by, cardW, cardH), -- 1256
			toColor( -- 1256
				PALETTE.xuanPaper, -- 1256
				math.floor(240 * alpha + 0.5) -- 1256
			), -- 1256
			1, -- 1256
			toColor( -- 1256
				PALETTE.rouge, -- 1256
				math.floor(145 * alpha + 0.5) -- 1256
			) -- 1256
		) -- 1256
	end -- 1256
	uiInkDraw:drawRect( -- 1258
		Rect(lx + 6, by + 6, cardW - 12, cardH - 12), -- 1258
		Color(0, 0, 0, 0), -- 1258
		0.8, -- 1258
		toColor( -- 1258
			PALETTE.rouge, -- 1258
			math.floor(118 * alpha + 0.5) -- 1258
		) -- 1258
	) -- 1258
	art:tryPlacePath( -- 1259
		"assets/art/sprites_fe.clip|tower_pouch_note", -- 1259
		"note_peek_pouch", -- 1259
		lx + 34, -- 1259
		cy, -- 1259
		42, -- 1259
		34, -- 1259
		{ -- 1259
			anchorX = 0.5, -- 1260
			anchorY = 0.5, -- 1260
			preserveAspect = true, -- 1260
			smooth = false, -- 1260
			opacity = 0.95 * alpha, -- 1260
			layer = 3 -- 1260
		} -- 1260
	) -- 1260
	local tx = lx + 64 -- 1262
	texts:put( -- 1263
		"xs", -- 1263
		"针套折纸手书", -- 1263
		tx, -- 1263
		cy + 22, -- 1263
		toColor(PALETTE.rouge), -- 1263
		0, -- 1263
		0.5, -- 1263
		"Left", -- 1263
		1.2, -- 1263
		0.9 * alpha, -- 1263
		0 -- 1263
	) -- 1263
	texts:put( -- 1264
		"sm", -- 1264
		NEEDLE_NOTE_LINES[1], -- 1264
		tx, -- 1264
		cy - 2, -- 1264
		toColor(PALETTE.xuanInk), -- 1264
		0, -- 1264
		0.5, -- 1264
		"Left", -- 1264
		0.6, -- 1264
		0.96 * alpha, -- 1264
		0 -- 1264
	) -- 1264
	texts:put( -- 1265
		"xs", -- 1265
		"—— " .. NEEDLE_NOTE_LINES[2], -- 1265
		lx + cardW - 16, -- 1265
		cy - 24, -- 1265
		toColor(PALETTE.xuanInkSub), -- 1265
		1, -- 1265
		0.5, -- 1265
		"Right", -- 1265
		1, -- 1265
		0.88 * alpha, -- 1265
		0 -- 1265
	) -- 1265
end -- 1233
function NarrativeRenderer.prototype.drawDiscoveryMarkers(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, cam, uiScale, assistHintsEnabled, inputMode, gamepadLayout, w, h, safe) -- 1271
	local key = p.room.key -- 1287
	local ox = p.ox -- 1288
	local px = p.player.x -- 1289
	local target -- 1290
	if key == "prologue" and p.phase == "prologue-follow" then -- 1292
		if not self.triggeredBeats.opt_pinwheel and math.abs(px - (ox + 125)) <= 165 then -- 1293
			target = {beat = "opt_pinwheel", wx = ox + 125, wy = 76, label = "纸风车"} -- 1294
		elseif not self.triggeredBeats.p3_well and math.abs(px - (ox + 485)) <= 150 then -- 1295
			target = {beat = "p3_well", wx = ox + 485, wy = 68, label = "红绳木桶"} -- 1296
		end -- 1296
	elseif key == "s2-drygoods" then -- 1298
		if self.lastS2BoardOpen and not self.triggeredBeats.opt_shadowdisc and math.abs(px - (ox + 555)) <= 155 then -- 1299
			target = {beat = "opt_shadowdisc", wx = ox + 555, wy = 74, label = "影戏盘"} -- 1300
		elseif not self.triggeredBeats.opt_needlebox and math.abs(px - (ox + 1360)) <= 165 then -- 1301
			target = {beat = "opt_needlebox", wx = ox + 1360, wy = 72, label = "旧针线匣"} -- 1302
		end -- 1302
	elseif key == "outside" and not self.triggeredBeats.opt_shell and math.abs(px - (ox + 890)) <= 160 then -- 1304
		target = {beat = "opt_shell", wx = ox + 890, wy = 78, label = "贝壳风铃"} -- 1305
	elseif key == "forest" and not self.triggeredBeats.opt_hollow and math.abs(px - (ox + 350)) <= 145 then -- 1306
		target = {beat = "opt_hollow", wx = ox + 350, wy = 56, label = "老松树洞"} -- 1307
	elseif key == "tower" and p.phase == "tower-wait" and not self.triggeredBeats.opt_lantern and math.abs(px - (ox + 345)) <= 135 then -- 1308
		target = {beat = "opt_lantern", wx = ox + 345, wy = 74, label = "晓风旧灯"} -- 1309
	end -- 1309
	if target == nil then -- 1312
		return -- 1313
	end -- 1313
	local scale = math.max(0.25, uiScale) -- 1315
	local pt = cam:worldToScreen(target.wx, target.wy, 0) -- 1316
	local sx = math.max( -- 1317
		72 + safe.left, -- 1317
		math.min(w - 72 - safe.right, pt.x / scale) -- 1317
	) -- 1317
	local sy = math.max( -- 1318
		96 + safe.bottom, -- 1318
		math.min( -- 1318
			h - 110 - safe.top, -- 1318
			pt.y / scale + math.sin(self.time * 3) * 3 -- 1318
		) -- 1318
	) -- 1318
	local pulse = 0.65 + 0.35 * math.sin(self.time * 4) -- 1319
	fillRadialGlow( -- 1321
		uiGlow, -- 1321
		sx, -- 1321
		sy, -- 1321
		26, -- 1321
		26, -- 1321
		Color( -- 1321
			246, -- 1321
			208, -- 1321
			134, -- 1321
			math.floor(74 * pulse + 0.5) -- 1321
		), -- 1321
		Color(246, 208, 134, 0), -- 1321
		10 -- 1321
	) -- 1321
	drawBlossomDot( -- 1322
		uiInkDraw, -- 1322
		art, -- 1322
		"disc_glint", -- 1322
		sx, -- 1322
		sy, -- 1322
		10, -- 1322
		PALETTE.amberCore, -- 1322
		0.92 * pulse, -- 1322
		4 -- 1322
	) -- 1322
	local nearEnough = math.abs(px - target.wx) <= 95 -- 1324
	if nearEnough then -- 1325
		local rawTag = assistHintsEnabled and (getActiveTarget():adaptWorldKeyTag("E", inputMode, gamepadLayout) .. " 细看 · ") .. target.label or "细看 · " .. target.label -- 1326
		local tw = visualTextWidth(rawTag, 15) + 28 -- 1329
		drawSilkVeil( -- 1330
			uiDraw, -- 1330
			art, -- 1330
			"disc_tag_veil", -- 1330
			sx, -- 1330
			sy + 24, -- 1330
			tw, -- 1330
			24, -- 1330
			PALETTE.inkWash, -- 1330
			0.78, -- 1330
			1 -- 1330
		) -- 1330
		texts:put( -- 1331
			"xs", -- 1331
			rawTag, -- 1331
			sx, -- 1331
			sy + 24, -- 1331
			toColor(PALETTE.amberCore), -- 1331
			0.5, -- 1331
			0.5, -- 1331
			"Center", -- 1331
			0.6, -- 1331
			0.94, -- 1331
			0.08 -- 1331
		) -- 1331
	end -- 1331
end -- 1271
function NarrativeRenderer.prototype.drawDialogueStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, safe, cam, uiScale, worldPromptActive) -- 1341
	if uiScale == nil then -- 1353
		uiScale = 1 -- 1353
	end -- 1353
	if worldPromptActive == nil then -- 1354
		worldPromptActive = false -- 1354
	end -- 1354
	self.lastRenderMode = "none" -- 1356
	local cx = w * 0.5 -- 1357
	local touchLift = inputMode == "touch" and self.letterbox <= 0.4 and 22 or 0 -- 1358
	local cy = (self.letterbox > 0.4 and 46 or 54) + touchLift + safe.bottom * 0.5 -- 1359
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 1362
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 1363
		local capY = cy + 52 -- 1364
		drawSilkVeil( -- 1365
			uiDraw, -- 1365
			art, -- 1365
			"mute_sfx_veil", -- 1365
			cx, -- 1365
			capY, -- 1365
			172, -- 1365
			26, -- 1365
			PALETTE.inkWarm, -- 1365
			0.76 * capAlpha, -- 1365
			0 -- 1365
		) -- 1365
		texts:put( -- 1366
			"xs", -- 1366
			self.muteCaption, -- 1366
			cx, -- 1366
			capY, -- 1366
			toColor(PALETTE.amberCore), -- 1366
			0.5, -- 1366
			0.5, -- 1366
			"Center", -- 1366
			1.4, -- 1366
			0.94 * capAlpha, -- 1366
			0.08 -- 1366
		) -- 1366
	end -- 1366
	if p.room.key == "gate" and p.phase == "gate-count" then -- 1369
		local done = p.countTick >= GATE_COUNT_END -- 1370
		self.lastRenderMode = "cinematic" -- 1371
		____exports.drawCinematicDialoguePanel( -- 1372
			uiDraw, -- 1372
			uiInkDraw, -- 1372
			uiGlow, -- 1372
			art, -- 1372
			texts, -- 1372
			{ -- 1372
				speaker = done and "xiaoman" or "narrator", -- 1373
				who = done and "小满" or "", -- 1374
				text = done and "……二十了。我往北去了。" or "铁门合拢了。她在门外安静地数着数，等里面的人出来……", -- 1375
				alpha = 0.98, -- 1376
				elapsed = 0.5, -- 1377
				cx = cx, -- 1378
				cy = cy, -- 1379
				maxW = w - 56 - safe.left - safe.right, -- 1380
				slotPrefix = "gate_cnt_dlg", -- 1381
				pulsePhase = self.time -- 1382
			} -- 1382
		) -- 1382
		return -- 1384
	end -- 1384
	if self.activeLine == nil then -- 1387
		return -- 1388
	end -- 1388
	local sp = speakerIdOf(self.activeLine) -- 1391
	local tier = dialogueTierOf(self.activeLine) -- 1392
	if tier == "bark" and cam ~= nil then -- 1395
		local anchor = self:resolveSpeakerAnchor(p, sp) -- 1396
		if anchor ~= nil then -- 1397
			self:drawBarkBubble( -- 1398
				uiDraw, -- 1399
				uiInkDraw, -- 1400
				uiGlow, -- 1401
				art, -- 1402
				texts, -- 1403
				self.activeLine, -- 1404
				anchor, -- 1405
				cam, -- 1406
				uiScale, -- 1407
				w, -- 1408
				h, -- 1409
				safe, -- 1410
				worldPromptActive -- 1411
			) -- 1411
			return -- 1413
		end -- 1413
	end -- 1413
	self.lastRenderMode = "cinematic" -- 1418
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1419
	____exports.drawCinematicDialoguePanel( -- 1420
		uiDraw, -- 1420
		uiInkDraw, -- 1420
		uiGlow, -- 1420
		art, -- 1420
		texts, -- 1420
		{ -- 1420
			speaker = sp, -- 1421
			who = self.activeLine.who, -- 1422
			text = self.activeLine.text, -- 1423
			urgent = self.activeLine.urgent == true, -- 1424
			alpha = fadeOut, -- 1425
			elapsed = self.activeLineElapsed, -- 1426
			cx = cx, -- 1427
			cy = cy, -- 1428
			maxW = w - 56 - safe.left - safe.right, -- 1429
			slotPrefix = "main_dlg", -- 1430
			pulsePhase = self.time -- 1431
		} -- 1431
	) -- 1431
end -- 1341
function NarrativeRenderer.prototype.granaryCue(self, p, showKeys) -- 1436
	local ____p_1 = p -- 1437
	local player = ____p_1.player -- 1437
	local room = ____p_1.room -- 1437
	if p.cartDocked then -- 1438
		if p.run.c2Latch then -- 1439
			local ____opt_2 = room.campaign -- 1440
			local exit = ____opt_2 and ____opt_2.exitX -- 1440
			if exit ~= nil and player.x >= exit then -- 1441
				return "在棚口等小满跟上" -- 1441
			end -- 1441
			return "带小满沿中道往右出棚" -- 1442
		end -- 1442
		return showKeys and "到轮窝右边的中道，靠近连杆按 [E] 抬闩" or "到轮窝右边的中道，靠近连杆抬闩" -- 1444
	end -- 1444
	if p.gripping then -- 1446
		return "往右把车推入轮窝" -- 1446
	end -- 1446
	if p:cartHandleInReach() then -- 1447
		return showKeys and "按 [E] 握车柄，再往右推车" or "握住车柄，往右推车" -- 1447
	end -- 1447
	local ____opt_4 = room.companion -- 1449
	local bypass = ____opt_4 and ____opt_4.groundBypass -- 1449
	if bypass ~= nil and player.x - player.w / 2 < bypass.x1 then -- 1450
		if player.x + player.w / 2 <= bypass.x0 then -- 1451
			return "从远处绕到粮袋后面，再往右走" -- 1451
		end -- 1451
		return "沿粮袋后面往右走，过了矮台再回到中道" -- 1452
	end -- 1452
	local track = room.cart.depth or 0 -- 1454
	if not inReachDepth(player.depth, track) then -- 1455
		return player.depth > track and "往近处回到中道，找板车左侧的车柄" or "往远处回到中道，找板车左侧的车柄" -- 1456
	end -- 1456
	local handleX = p.cartAxle + room.cart.handleOffset -- 1458
	if math.abs(player.x - handleX) <= CART_REACH then -- 1459
		return "落到地面，靠近车柄" -- 1459
	end -- 1459
	return player.x < handleX and "往右走到车柄旁" or "往左回到车柄旁" -- 1460
end -- 1436
function NarrativeRenderer.prototype.composeGuidanceLine(self, p, assistHintsEnabled) -- 1464
	local key = p.room.key -- 1465
	if key == "gate" and (p.phase == "gate-count" or p.phase == "gate-farewell" or p.phase == "gate-hand") then -- 1466
		return {cue = "", text = "", urgent = false} -- 1467
	end -- 1467
	if key == "prologue" and p.phase == "prologue-give" then -- 1469
		return {cue = "", text = "", urgent = false} -- 1470
	end -- 1470
	if key == "tower" and (p.phase == "tower-knock" or p.phase == "tower-given" or p.phase == "tower-end") then -- 1472
		return {cue = "", text = "", urgent = false} -- 1473
	end -- 1473
	if not assistHintsEnabled then -- 1476
		if p.flash ~= "" and p.flashT > 0 and not self:isCombatNoiseFlash(p.flash) then -- 1477
			local cleanFlash = self:stripKeyHintClause(p.flash) -- 1478
			if cleanFlash ~= "" then -- 1479
				local isDanger = (string.find(cleanFlash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "追", nil, true) or 0) - 1 >= 0 -- 1480
				local cue = isDanger and "危" or ((key == "tower" or key == "prologue") and "" or (p.childMode and "潜" or "")) -- 1481
				return {cue = cue, text = cleanFlash, urgent = isDanger} -- 1482
			end -- 1482
		end -- 1482
		if key == "c2-granary" then -- 1485
			return { -- 1486
				cue = "", -- 1486
				text = self:granaryCue(p, false), -- 1486
				urgent = false -- 1486
			} -- 1486
		end -- 1486
		if p.childMode and key == "outside" and p.checkpoint < p.room.arch.x1 then -- 1488
			local text = not p.cartDocked and "红布车右边伸着车柄，前面是个空车窝。" or (p.player.y > p.room.arch.y + 1 and "车轮落进窝里，左边的石阶通向拱下。" or "拱下的铁栓收起来了，伏低身子就能过去。") -- 1489
			return {cue = "", text = text, urgent = false} -- 1492
		end -- 1492
		if p.childMode and key == "tower" then -- 1494
			if p.phase == "tower-wait" then -- 1495
				return {cue = "", text = "木门里透出灯光，照旧轻敲两下。", urgent = false} -- 1495
			end -- 1495
			if p.phase == "tower-enter" then -- 1496
				return {cue = "", text = "跨过门槛，走向值夜桌。", urgent = false} -- 1496
			end -- 1496
			if p.phase == "tower-desk" then -- 1497
				return {cue = "", text = "将针套、指南针与纸条轻放案前。", urgent = false} -- 1497
			end -- 1497
		end -- 1497
		return {cue = "", text = "", urgent = false} -- 1499
	end -- 1499
	if key == "gate" and p.phase == "gate-hold" then -- 1502
		local threatened = false -- 1503
		local hasAliveEnemy = false -- 1504
		local i = 0 -- 1505
		do -- 1505
			i = 0 -- 1506
			while i < #p.enemies do -- 1506
				if p.enemies[i + 1].alive then -- 1507
					hasAliveEnemy = true -- 1508
					if p.enemies[i + 1].warnT > 0 then -- 1509
						threatened = true -- 1510
					end -- 1510
				end -- 1510
				i = i + 1 -- 1506
			end -- 1506
		end -- 1506
		if threatened then -- 1514
			return {cue = "警", text = "倭寇举铳 —— 贴街垒按住 [SHIFT] 挡弹或先手击倒", urgent = true} -- 1515
		end -- 1515
		if p.coverHug and hasAliveEnemy and not p.coverBlocking then -- 1517
			return {cue = "警", text = "背向来敌无法挡弹 —— 换至街垒左侧贴靠", urgent = true} -- 1518
		end -- 1518
		return {cue = "守", text = "贴掩体按住 [SHIFT] 挡弹，左键发铳守满四十五秒", urgent = false} -- 1520
	end -- 1520
	if p.flash ~= "" and p.flashT > 0 and not self:isCombatNoiseFlash(p.flash) then -- 1523
		local isDanger = (string.find(p.flash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "追", nil, true) or 0) - 1 >= 0 -- 1524
		if isDanger or (string.find(p.flash, "受惊", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "缺料", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "改制", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "退回", nil, true) or 0) - 1 >= 0 then -- 1525
			return {cue = isDanger and "危" or "", text = p.flash, urgent = isDanger} -- 1526
		end -- 1526
	end -- 1526
	if key == "prologue" then -- 1530
		if p.phase == "prologue-wait" then -- 1531
			return {cue = "行", text = "按 [W/S] 绕过倒柜靠近小满，按 [E] 递针套", urgent = false} -- 1532
		end -- 1532
		return {cue = "行", text = "带小满往右穿过门柱", urgent = false} -- 1534
	end -- 1534
	if key == "street" then -- 1537
		local alive = 0 -- 1538
		local i = 0 -- 1539
		do -- 1539
			i = 0 -- 1540
			while i < #p.enemies do -- 1540
				if p.enemies[i + 1].alive then -- 1541
					alive = alive + 1 -- 1541
				end -- 1541
				i = i + 1 -- 1540
			end -- 1540
		end -- 1540
		if alive > 0 then -- 1543
			return {cue = "战", text = "左键瞄射倭寇，[W/S] 切换前后车道借掩体推进", urgent = false} -- 1544
		end -- 1544
		return {cue = "行", text = "带小满从右侧门洞前往检查站", urgent = false} -- 1546
	end -- 1546
	if key == "c2-granary" then -- 1549
		return { -- 1550
			cue = "机", -- 1550
			text = self:granaryCue(p, true), -- 1550
			urgent = false -- 1550
		} -- 1550
	end -- 1550
	if key == "checkpoint" then -- 1553
		if p.escort.state == "frozen" then -- 1554
			return {cue = "危", text = "小满受惊停步 —— 走近按 [E] 轻敲两下安抚", urgent = true} -- 1555
		end -- 1555
		if not p.cartDocked then -- 1557
			return {cue = "机", text = "按住 [E]+[D] 将红布板车推入装卸窝", urgent = false} -- 1558
		end -- 1558
		return {cue = "行", text = "车轮落窝，带小满向右出检查站", urgent = false} -- 1560
	end -- 1560
	if key == "gate" then -- 1563
		if p.phase == "gate-idle" then -- 1564
			return {cue = p.gateNeedConfirm and "警" or "守", text = p.gateNeedConfirm and "按 [E] 确认重新就位守门" or "走到左侧绞盘就位，待小满至门洞开启守点", urgent = p.gateNeedConfirm} -- 1565
		end -- 1565
		if p.phase == "gate-send" then -- 1571
			return {cue = "行", text = "走到右侧城门边，按 [E] 送小满出城", urgent = false} -- 1572
		end -- 1572
		return {cue = "行", text = "沿门外小道向右前往北塔", urgent = false} -- 1574
	end -- 1574
	if key == "outside" then -- 1577
		if not p.cartDocked then -- 1578
			if p.gripping or p:cartHandleInReach() then -- 1579
				return {cue = "机", text = "按住 [E]+[D] 把红布车拉进右侧车窝", urgent = false} -- 1580
			end -- 1580
			local text = p.player.y < p.room.cart.baseY - 25 and "沿左侧石阶上台，去找红布车右柄" or (p.player.x > p.cartAxle + p.room.cart.handleOffset and "向左走回红布车右柄" or "向右走到红布车的右柄") -- 1582
			return {cue = "行", text = text, urgent = false} -- 1585
		end -- 1585
		if p.checkpoint < p.room.arch.x1 then -- 1587
			local text = p.player.y > p.room.arch.y + 1 and "车轮落窝了，返回左侧石阶下到地面" or "按住 [CTRL] 蹲伏向右穿过矮拱" -- 1588
			return {cue = "潜", text = text, urgent = false} -- 1591
		end -- 1591
		return {cue = "行", text = "沿墙根小路向北塔灯火前行", urgent = false} -- 1593
	end -- 1593
	if key == "village" then -- 1596
		if p.scavChase then -- 1597
			return {cue = "危", text = "拾荒者追来 —— 按住 [CTRL] 钻进桌底甩开视线", urgent = true} -- 1598
		end -- 1598
		if p.passed then -- 1600
			return {cue = "潜", text = "走到右侧后墙暗渠口，蹲伏钻入", urgent = false} -- 1601
		end -- 1601
		if p.hasBottle then -- 1603
			return {cue = "诱", text = "按住 [F] 瞄准右侧砖地松开投瓶，引开后可从桌前绕行或按 [CTRL] 钻过桌底", urgent = false} -- 1604
		end -- 1604
		if p.scavState == "turn" or p.scavState == "walk" or p.scavState == "stall" then -- 1606
			return {cue = "潜", text = "拾荒者被声响引开 —— 趁隙从桌前绕过，或按住 [CTRL] 钻过桌底", urgent = false} -- 1607
		end -- 1607
		return {cue = "潜", text = "到瓶架旁按 [E] 拾陶瓶，投响引开拾荒者", urgent = false} -- 1609
	end -- 1609
	if key == "forest" then -- 1612
		if p.dogState == "chase" then -- 1613
			return {cue = "危", text = "猎犬追来 —— 速按 [CTRL] 蹲进草丛或钻入树根窄洞", urgent = true} -- 1614
		end -- 1614
		if p.dogState == "ear" then -- 1616
			return {cue = "警", text = "猎犬竖耳警觉 —— 立刻按住 [CTRL] 伏低别出声", urgent = true} -- 1617
		end -- 1617
		return {cue = "潜", text = "按住 [SHIFT] 轻步或 [CTRL] 伏低避开猎犬，沿北向林径赴塔", urgent = false} -- 1619
	end -- 1619
	if key == "tower" then -- 1622
		if p.phase == "tower-wait" then -- 1623
			return {cue = "行", text = "走到木门前按 [E] 轻叩两下", urgent = false} -- 1624
		end -- 1624
		if p.phase == "tower-enter" then -- 1626
			return {cue = "行", text = "向右跨过门槛，走向值夜桌", urgent = false} -- 1627
		end -- 1627
		if p.phase == "tower-desk" then -- 1629
			return {cue = "行", text = "值夜桌前按住 [E] 递出针套、指南针与字条", urgent = false} -- 1630
		end -- 1630
	end -- 1630
	return {cue = "", text = "", urgent = false} -- 1634
end -- 1464
function NarrativeRenderer.prototype.composeNarrativeLine(self, p, assistHintsEnabled) -- 1638
	if self.activeLine ~= nil then -- 1639
		local spoken = self.activeLine.who ~= "" and ((self.activeLine.who .. "：「") .. self.activeLine.text) .. "」" or self.activeLine.text -- 1640
		local cue = self.activeLine.who == "周戍" and "兄" or (self.activeLine.who == "小满" and "妹" or "") -- 1643
		return {cue = cue, text = spoken, urgent = self.activeLine.urgent == true} -- 1645
	end -- 1645
	return self:composeGuidanceLine(p, assistHintsEnabled) -- 1647
end -- 1638
function NarrativeRenderer.prototype.drawGateCountOverlay(self, uiDraw, uiInkDraw, art, texts, p, w, h) -- 1650
	local frac = math.min(1, p.countTick / GATE_COUNT_END) -- 1659
	local countNum = gateCountAtTick(p.countTick) -- 1660
	uiDraw:drawRect( -- 1661
		Rect(0, 0, w, h), -- 1661
		Color( -- 1661
			7, -- 1661
			9, -- 1661
			15, -- 1661
			math.floor(78 + frac * 116 + 0.5) -- 1661
		) -- 1661
	) -- 1661
	local cy = h * 0.56 -- 1663
	art:tryPlace( -- 1664
		"ink_petal_mist", -- 1664
		"gate_count_mist", -- 1664
		w * 0.5, -- 1664
		cy, -- 1664
		290, -- 1664
		220, -- 1664
		{ -- 1664
			color = toColor(PALETTE.inkMist), -- 1665
			opacity = 0.34 + frac * 0.2, -- 1665
			layer = 0 -- 1665
		} -- 1665
	) -- 1665
	drawMistCurve( -- 1667
		art, -- 1667
		"gate_count_wisp", -- 1667
		w * 0.5, -- 1667
		cy - 8, -- 1667
		420, -- 1667
		76, -- 1667
		PALETTE.jadeMist, -- 1667
		0.22, -- 1667
		0 -- 1667
	) -- 1667
	local numZh = toChineseUpper(countNum) -- 1669
	texts:put( -- 1670
		"title", -- 1670
		numZh, -- 1670
		w * 0.5, -- 1670
		cy + 8, -- 1670
		toColor(PALETTE.textBright), -- 1670
		0.5, -- 1670
		0.5, -- 1670
		"Center", -- 1670
		12, -- 1670
		0.42 + frac * 0.56, -- 1670
		0.1 -- 1670
	) -- 1670
	drawHairline( -- 1671
		uiInkDraw, -- 1671
		art, -- 1671
		"gate_count_div", -- 1671
		w * 0.5, -- 1671
		cy - 34, -- 1671
		240, -- 1671
		PALETTE.silkDim, -- 1671
		0.62, -- 1671
		true, -- 1671
		2 -- 1671
	) -- 1671
	texts:put( -- 1672
		"sm", -- 1672
		"城外静候 · 默数至二十", -- 1672
		w * 0.5, -- 1672
		cy - 58, -- 1672
		toColor(PALETTE.textMid), -- 1672
		0.5, -- 1672
		0.5, -- 1672
		"Center", -- 1672
		3.4, -- 1672
		0.84, -- 1672
		0.08 -- 1672
	) -- 1672
end -- 1650
function NarrativeRenderer.prototype.drawTowerRegistryCard(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout) -- 1682
	local cardW = 588 -- 1695
	local cardH = 382 -- 1696
	local cx = (w - cardW) * 0.5 -- 1697
	local cy = (h - cardH) * 0.5 + 10 -- 1698
	local midX = w * 0.5 -- 1699
	local midY = cy + cardH * 0.5 -- 1700
	uiDraw:drawRect( -- 1703
		Rect(0, 0, w, h), -- 1703
		Color(7, 9, 15, 174) -- 1703
	) -- 1703
	art:tryPlace( -- 1704
		"ink_frame_mask", -- 1704
		"reg_shadow", -- 1704
		midX, -- 1704
		midY - 6, -- 1704
		cardW + 58, -- 1704
		cardH + 50, -- 1704
		{ -- 1704
			color = toColor(PALETTE.voidDark), -- 1705
			opacity = 0.82, -- 1705
			layer = -1 -- 1705
		} -- 1705
	) -- 1705
	if not art:tryPlace( -- 1709
		"ink_song_paper", -- 1709
		"registry_song_paper", -- 1709
		midX, -- 1709
		midY, -- 1709
		cardW, -- 1709
		cardH, -- 1709
		{opacity = 0.98, layer = 1} -- 1709
	) then -- 1709
		uiDraw:drawRect( -- 1710
			Rect(cx, cy, cardW, cardH), -- 1710
			toColor(PALETTE.xuanPaper, 246), -- 1710
			1, -- 1710
			toColor(PALETTE.silkDim, 180) -- 1710
		) -- 1710
	end -- 1710
	fillRadialGlow( -- 1712
		uiGlow, -- 1712
		midX, -- 1712
		midY + 46, -- 1712
		240, -- 1712
		130, -- 1712
		Color(235, 224, 202, 14), -- 1712
		Color(235, 224, 202, 0), -- 1712
		14 -- 1712
	) -- 1712
	local padX = 46 -- 1715
	local padY = 36 -- 1716
	local inX = cx + padX -- 1717
	local inY = cy + padY -- 1718
	local inW = cardW - padX * 2 -- 1719
	local inH = cardH - padY * 2 -- 1720
	local redSilk = toColor(PALETTE.rouge, 118) -- 1721
	local redSilkFaint = toColor(PALETTE.rouge, 64) -- 1722
	uiInkDraw:drawRect( -- 1724
		Rect(inX, inY, inW, inH), -- 1724
		Color(0, 0, 0, 0), -- 1724
		0.9, -- 1724
		redSilk -- 1724
	) -- 1724
	uiInkDraw:drawRect( -- 1725
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 1725
		Color(0, 0, 0, 0), -- 1725
		0.55, -- 1725
		redSilkFaint -- 1725
	) -- 1725
	local headY = inY + inH - 28 -- 1728
	texts:put( -- 1729
		"md", -- 1729
		"北塔入塔登记簿 · 末页", -- 1729
		inX + 20, -- 1729
		headY, -- 1729
		toColor(PALETTE.xuanInk), -- 1729
		0, -- 1729
		0.5, -- 1729
		"Left", -- 1729
		2.4, -- 1729
		0.94, -- 1729
		0 -- 1729
	) -- 1729
	texts:put( -- 1730
		"xs", -- 1730
		"守望行记", -- 1730
		inX + inW - 20, -- 1730
		headY, -- 1730
		toColor(PALETTE.xuanInkSub), -- 1730
		1, -- 1730
		0.5, -- 1730
		"Right", -- 1730
		2, -- 1730
		0.78, -- 1730
		0 -- 1730
	) -- 1730
	uiInkDraw:drawSegment( -- 1731
		Vec2(inX + 14, headY - 22), -- 1731
		Vec2(inX + inW - 14, headY - 22), -- 1731
		0.85, -- 1731
		redSilk -- 1731
	) -- 1731
	local reunion = #p.endingLines >= 2 and p.endingLines[2] ~= "" or p.storyRoute == "soldier" -- 1734
	local row1Y = headY - 56 -- 1735
	texts:put( -- 1736
		"sm", -- 1736
		"肆拾壹   小满 · 持黄铜指南针与纸条 · 已入塔", -- 1736
		inX + 20, -- 1736
		row1Y, -- 1736
		toColor(PALETTE.xuanInk), -- 1736
		0, -- 1736
		0.5, -- 1736
		"Left", -- 1736
		0.8, -- 1736
		0.94, -- 1736
		0 -- 1736
	) -- 1736
	texts:put( -- 1737
		"xs", -- 1738
		reunion and "附注：兄妹并肩抵塔；怀铜针、手书一纸。" or (("附注：" .. NEEDLE_NOTE_LINES[1]) .. " —— ") .. NEEDLE_NOTE_LINES[2], -- 1739
		inX + 20, -- 1740
		row1Y - 28, -- 1741
		toColor(PALETTE.xuanInkSub), -- 1742
		0, -- 1743
		0.5, -- 1744
		"Left", -- 1745
		0.6, -- 1746
		0.88, -- 1747
		0 -- 1748
	) -- 1748
	uiInkDraw:drawSegment( -- 1750
		Vec2(inX + 16, row1Y - 48), -- 1750
		Vec2(inX + inW - 16, row1Y - 48), -- 1750
		0.65, -- 1750
		redSilkFaint -- 1750
	) -- 1750
	local blankY = row1Y - 80 -- 1753
	local pulse = 0.66 + 0.34 * math.sin(self.time * 2.2) -- 1754
	if reunion then -- 1755
		texts:put( -- 1756
			"sm", -- 1756
			"肆拾贰   周戍 · 兄妹同行 · 已入塔", -- 1756
			inX + 20, -- 1756
			blankY, -- 1756
			toColor(PALETTE.xuanInk), -- 1756
			0, -- 1756
			0.5, -- 1756
			"Left", -- 1756
			0.8, -- 1756
			0.94, -- 1756
			0 -- 1756
		) -- 1756
		texts:put( -- 1757
			"xs", -- 1757
			"附注：门内断后脱身，同抵北塔值夜室。", -- 1757
			inX + 20, -- 1757
			blankY - 26, -- 1757
			toColor(PALETTE.xuanInkSub), -- 1757
			0, -- 1757
			0.5, -- 1757
			"Left", -- 1757
			0.6, -- 1757
			0.86, -- 1757
			0 -- 1757
		) -- 1757
	else -- 1757
		texts:put( -- 1759
			"sm", -- 1759
			"肆拾贰", -- 1759
			inX + 20, -- 1759
			blankY, -- 1759
			toColor(PALETTE.rouge), -- 1759
			0, -- 1759
			0.5, -- 1759
			"Left", -- 1759
			1, -- 1759
			0.92, -- 1759
			0 -- 1759
		) -- 1759
		uiInkDraw:drawSegment( -- 1760
			Vec2(inX + 94, blankY - 7), -- 1760
			Vec2(inX + inW - 116, blankY - 7), -- 1760
			0.95, -- 1760
			toColor(PALETTE.xuanInkSub, 155 * pulse) -- 1760
		) -- 1760
		texts:put( -- 1761
			"xs", -- 1761
			"（空行留待）", -- 1761
			inX + inW - 104, -- 1761
			blankY, -- 1761
			toColor(PALETTE.xuanInkSub), -- 1761
			0, -- 1761
			0.5, -- 1761
			"Left", -- 1761
			1, -- 1761
			0.82 * pulse, -- 1761
			0 -- 1761
		) -- 1761
	end -- 1761
	if p.phase == "tower-end" then -- 1765
		local signY = inY + 46 -- 1766
		texts:put( -- 1767
			"banner", -- 1767
			"向西守望", -- 1767
			midX - 18, -- 1767
			signY, -- 1767
			toColor(PALETTE.xuanInk), -- 1767
			0.5, -- 1767
			0.5, -- 1767
			"Center", -- 1767
			6.5, -- 1767
			0.92, -- 1767
			0 -- 1767
		) -- 1767
		drawLoneSeal( -- 1768
			uiInkDraw, -- 1768
			art, -- 1768
			texts, -- 1768
			"reg_lone_seal", -- 1768
			midX + 86, -- 1768
			signY, -- 1768
			22, -- 1768
			42, -- 1768
			"守", -- 1768
			"望", -- 1768
			PALETTE.sealRed, -- 1768
			PALETTE.sealText, -- 1768
			0.92, -- 1768
			4 -- 1768
		) -- 1768
		drawSilkVeil( -- 1770
			uiDraw, -- 1770
			art, -- 1770
			"reg_hint_veil", -- 1770
			midX, -- 1770
			cy - 28, -- 1770
			390, -- 1770
			32, -- 1770
			PALETTE.inkWash, -- 1770
			0.72, -- 1770
			0 -- 1770
		) -- 1770
		local rawEndHint = assistHintsEnabled and (inputMode == "kbm" and "按 E / 左键继续     ·     Esc 暂歇" or "按 E 再次启程     ·     Esc 暂歇") or "Esc 暂歇" -- 1771
		local endHint = getActiveTarget():adaptHintSentence(rawEndHint, inputMode, gamepadLayout) -- 1774
		texts:put( -- 1775
			"xs", -- 1775
			endHint, -- 1775
			midX, -- 1775
			cy - 28, -- 1775
			toColor(PALETTE.textMid), -- 1775
			0.5, -- 1775
			0.5, -- 1775
			"Center", -- 1775
			1.6, -- 1775
			0.92, -- 1775
			0.08 -- 1775
		) -- 1775
	end -- 1775
end -- 1682
function NarrativeRenderer.prototype.drawAreaBanner(self, uiDraw, uiInkDraw, art, texts, roomKey, w, h) -- 1779
	local theme = themeOf(roomKey) -- 1788
	local t = self.bannerT / self.bannerMax -- 1789
	local alpha = 1 -- 1790
	if t > 0.82 then -- 1791
		alpha = (1 - t) / 0.18 -- 1792
	elseif t < 0.28 then -- 1793
		alpha = t / 0.28 -- 1794
	end -- 1794
	local cx = w * 0.5 -- 1796
	local cy = h * 0.77 -- 1797
	local spread = math.min(1, alpha * 1.15) -- 1798
	drawSilkVeil( -- 1801
		uiDraw, -- 1801
		art, -- 1801
		"banner_veil", -- 1801
		cx, -- 1801
		cy - 2, -- 1801
		480 * spread + 100, -- 1801
		92, -- 1801
		PALETTE.inkWash, -- 1801
		0.76 * alpha, -- 1801
		-1 -- 1801
	) -- 1801
	drawMistCurve( -- 1802
		art, -- 1802
		"banner_mist", -- 1802
		cx, -- 1802
		cy + 4, -- 1802
		460 * spread, -- 1802
		72, -- 1802
		theme.accent, -- 1802
		0.28 * alpha, -- 1802
		0 -- 1802
	) -- 1802
	drawHairline( -- 1803
		uiInkDraw, -- 1803
		art, -- 1803
		"banner_line", -- 1803
		cx, -- 1803
		cy - 16, -- 1803
		320 * spread, -- 1803
		PALETTE.silkLine, -- 1803
		0.64 * alpha, -- 1803
		false, -- 1803
		2 -- 1803
	) -- 1803
	local sep = " · " -- 1806
	local idx = (string.find(theme.titleZh, sep, nil, true) or 0) - 1 -- 1807
	local dotCol = roomKey == "gate" and PALETTE.rouge or PALETTE.silkLine -- 1808
	if theme.backdropKey ~= nil then -- 1809
		texts:put( -- 1810
			"lg", -- 1810
			theme.titleZh, -- 1810
			cx, -- 1810
			cy + 14, -- 1810
			toColor(PALETTE.textBright), -- 1810
			0.5, -- 1811
			0.5, -- 1811
			"Center", -- 1811
			1, -- 1811
			alpha, -- 1811
			0.1 -- 1811
		) -- 1811
	elseif idx > 0 then -- 1812
		local leftPart = __TS__StringSlice(theme.titleZh, 0, idx) -- 1813
		local rightPart = __TS__StringSlice(theme.titleZh, idx + #sep) -- 1814
		local lw = visualTextWidth(leftPart, 42) -- 1815
		local rw = visualTextWidth(rightPart, 42) -- 1816
		local dotGap = 28 -- 1817
		local totalW = lw + rw + dotGap -- 1818
		local leftEdge = cx - totalW * 0.5 -- 1819
		local dotX = leftEdge + lw + dotGap * 0.5 -- 1820
		texts:put( -- 1822
			"banner", -- 1822
			leftPart, -- 1822
			leftEdge, -- 1822
			cy + 14, -- 1822
			toColor(PALETTE.textBright), -- 1822
			0, -- 1822
			0.5, -- 1822
			"Left", -- 1822
			2, -- 1822
			alpha, -- 1822
			0.1 -- 1822
		) -- 1822
		drawBlossomDot( -- 1823
			uiInkDraw, -- 1823
			art, -- 1823
			"banner_mid_dot", -- 1823
			dotX, -- 1823
			cy + 12, -- 1823
			11, -- 1823
			dotCol, -- 1823
			0.92 * alpha, -- 1823
			4 -- 1823
		) -- 1823
		texts:put( -- 1824
			"banner", -- 1824
			rightPart, -- 1824
			dotX + dotGap * 0.5, -- 1824
			cy + 14, -- 1824
			toColor(PALETTE.textBright), -- 1824
			0, -- 1824
			0.5, -- 1824
			"Left", -- 1824
			2, -- 1824
			alpha, -- 1824
			0.1 -- 1824
		) -- 1824
	else -- 1824
		texts:put( -- 1826
			"banner", -- 1826
			theme.titleZh, -- 1826
			cx, -- 1826
			cy + 14, -- 1826
			toColor(PALETTE.textBright), -- 1826
			0.5, -- 1826
			0.5, -- 1826
			"Center", -- 1826
			3, -- 1826
			alpha, -- 1826
			0.1 -- 1826
		) -- 1826
	end -- 1826
	texts:put( -- 1828
		"xs", -- 1828
		(theme.actCode .. "  ·  ") .. theme.volumeTagZh, -- 1828
		cx, -- 1828
		cy - 34, -- 1828
		toColor(PALETTE.textMid), -- 1828
		0.5, -- 1828
		0.5, -- 1828
		"Center", -- 1828
		2.2, -- 1828
		0.82 * alpha, -- 1828
		0.08 -- 1828
	) -- 1828
end -- 1779
return ____exports -- 1779
