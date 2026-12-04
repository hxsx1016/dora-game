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
	if urgent then -- 45
		return PALETTE.rouge -- 46
	end -- 46
	if sp == "zhoushu" then -- 46
		return PALETTE.cyan -- 47
	end -- 47
	if sp == "xiaoman" then -- 47
		return PALETTE.amber -- 48
	end -- 48
	if sp == "father" then -- 48
		return PALETTE.amberDim -- 49
	end -- 49
	if sp == "mother" then -- 49
		return PALETTE.rougeSoft -- 50
	end -- 50
	if sp == "raider" then -- 50
		return PALETTE.rouge -- 51
	end -- 51
	if sp == "guard" then -- 51
		return PALETTE.amberCore -- 52
	end -- 52
	if sp == "scavenger" then -- 52
		return PALETTE.silkDim -- 53
	end -- 53
	return PALETTE.silkLine -- 54
end -- 45
function ____exports.speakerSealOf(sp) -- 57
	if sp == "zhoushu" then -- 57
		return "兄" -- 58
	end -- 58
	if sp == "xiaoman" then -- 58
		return "妹" -- 59
	end -- 59
	if sp == "father" then -- 59
		return "父" -- 60
	end -- 60
	if sp == "mother" then -- 60
		return "母" -- 61
	end -- 61
	if sp == "raider" then -- 61
		return "寇" -- 62
	end -- 62
	if sp == "scavenger" then -- 62
		return "民" -- 63
	end -- 63
	if sp == "guard" then -- 63
		return "卒" -- 64
	end -- 64
	return "记" -- 65
end -- 57
local function speakerPortraitPath(sp) -- 68
	if sp == "zhoushu" then -- 68
		return { -- 70
			path = "assets/art/actors-hd.clip|soldier_idle", -- 70
			wScale = 0.44, -- 70
			hScale = 0.92, -- 70
			yOff = -2, -- 70
			smooth = false -- 70
		} -- 70
	end -- 70
	if sp == "xiaoman" then -- 70
		return { -- 73
			path = "assets/art/actors-hd.clip|child_idle", -- 73
			wScale = 0.42, -- 73
			hScale = 0.88, -- 73
			yOff = -2, -- 73
			smooth = false -- 73
		} -- 73
	end -- 73
	if sp == "guard" then -- 73
		return { -- 76
			path = "assets/art/sprites_fe.clip|tower_guard_lantern", -- 76
			wScale = 0.62, -- 76
			hScale = 0.88, -- 76
			yOff = -1, -- 76
			smooth = false -- 76
		} -- 76
	end -- 76
	if sp == "raider" then -- 76
		return { -- 79
			path = "assets/art/sprites.clip|enemy_idle", -- 79
			wScale = 0.56, -- 79
			hScale = 0.86, -- 79
			yOff = -1, -- 79
			smooth = false -- 79
		} -- 79
	end -- 79
	if sp == "scavenger" then -- 79
		return { -- 82
			path = "assets/art/sprites.clip|scavenger_idle", -- 82
			wScale = 0.36, -- 82
			hScale = 0.86, -- 82
			yOff = -1, -- 82
			smooth = false -- 82
		} -- 82
	end -- 82
	if sp == "father" then -- 82
		return { -- 85
			path = "assets/art/cutscene_story_parts.clip|prologue_father_hand", -- 85
			wScale = 0.86, -- 85
			hScale = 0.72, -- 85
			yOff = 0, -- 85
			smooth = true -- 85
		} -- 85
	end -- 85
	if sp == "mother" then -- 85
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
	if a <= 0.02 then -- 108
		return -- 110
	end -- 110
	local accent = ____exports.speakerAccentOf(speaker, urgent) -- 112
	local half = size * 0.5 -- 113
	if uiGlow ~= nil then -- 113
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
	if spriteSpec ~= nil then -- 140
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
	if a <= 0.02 or opts.text == "" then -- 202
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
	if divX1 > divX0 + 24 then -- 262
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
	if hasSub then -- 278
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
	if canCarry and self.activeLine ~= nil then -- 342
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
	if line ~= nil then -- 372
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
	if self.triggeredBeats[beatKey] then -- 401
		return -- 403
	end -- 403
	self.triggeredBeats[beatKey] = true -- 405
	if replaceCurrent or self.isCarryOverLine then -- 405
		self:setActiveLine(nil) -- 407
		self.queuedLines = {} -- 408
	end -- 408
	local i = 0 -- 410
	do -- 410
		i = 0 -- 411
		while i < #lineIds do -- 411
			local d = dialogueById(lineIds[i + 1]) -- 412
			if d ~= nil then -- 412
				if self.activeLine == nil then -- 412
					self:setActiveLine(d) -- 415
				else -- 415
					local ____self_queuedLines_0 = self.queuedLines -- 415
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
	if txt ~= nil and txt ~= "" then -- 424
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
	if events ~= nil then -- 434
		if events.knockPulse then -- 434
			self:showMuteCaption("knockTwo", 1.8) -- 439
		end -- 439
		if events.cartJustDocked then -- 439
			self:showMuteCaption("cartDock", 2) -- 442
		end -- 442
		if events.bottleLanded then -- 442
			local isBasin = (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 -- 445
			self:showMuteCaption(isBasin and "basinRing" or "brickClink", 2) -- 446
		end -- 446
		local ei = 0 -- 448
		do -- 448
			ei = 0 -- 449
			while ei < #events.rawEvents do -- 449
				local ev = events.rawEvents[ei + 1] -- 450
				if ev.name == "storyBeat" and ev.data.beat == "tower_door" then -- 450
					self:showMuteCaption("knockReply", 2) -- 452
				end -- 452
				ei = ei + 1 -- 449
			end -- 449
		end -- 449
	end -- 449
	if p.flash ~= "" and p.flash ~= self.lastFlashSeen then -- 449
		self.lastFlashSeen = p.flash -- 457
		if (string.find(p.flash, "枯枝", nil, true) or 0) - 1 >= 0 then -- 457
			self:showMuteCaption("twigSnap", 1.8) -- 459
		elseif (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 then -- 459
			self:showMuteCaption("basinRing", 1.8) -- 461
		elseif (string.find(p.flash, "砖", nil, true) or 0) - 1 >= 0 and key == "village" then -- 461
			self:showMuteCaption("brickClink", 1.8) -- 463
		end -- 463
	end -- 463
	local calmingNow = p.escort.state == "calming" -- 468
	if calmingNow and not self.lastEscortCalming then -- 468
		self:showMuteCaption("knockTwo", 2) -- 470
		self.triggeredBeats.calming_d04 = false -- 471
		self:triggerOnce("calming_d04", {"D04"}, true) -- 472
	end -- 472
	self.lastEscortCalming = calmingNow -- 474
	if key == "prologue" then -- 474
		if p.phase == "prologue-wake" then -- 474
			if p.introTick < 120 then -- 474
				self:triggerOnce("p0_wake_father", {"D30"}, true) -- 480
			else -- 480
				self:triggerOnce("p0_wake_mother", {"D31"}, true) -- 482
			end -- 482
		elseif p.phase == "prologue-shadow" then -- 482
			if p.introTick < 90 then -- 482
				self:triggerOnce("p0_shadow_call", {"D32"}, true) -- 486
			else -- 486
				self:triggerOnce("p0_shadow_raider", {"D33"}, true) -- 488
			end -- 488
		elseif p.phase == "prologue-escape" then -- 488
			self:triggerOnce("p0_shadow_raider", {"D33"}) -- 491
			self:triggerOnce("p0_escape_cry", {"D34"}) -- 492
		elseif p.phase == "prologue-hide" then -- 492
			self.queuedLines = {} -- 495
			if self.activeLine ~= nil and self.activeLine.id ~= "D34" then -- 495
				self:setActiveLine(nil) -- 497
			elseif self.activeLine ~= nil and self.activeLineT > 0.65 then -- 497
				self.activeLineT = 0.65 -- 499
			end -- 499
		elseif p.phase == "prologue-wait" then -- 499
			self:triggerOnce("p1_call", {"D35", "D36"}, true) -- 502
		elseif p.phase == "prologue-give" then -- 502
			self:triggerOnce("p2_give", {"D01", "D02", "D03"}, true) -- 505
		elseif p.phase == "prologue-follow" then -- 505
			if interactPressed and px >= ox + 420 and px <= ox + 560 and math.abs(p.player.y) < 20 then -- 505
				self:triggerOnce("p3_well", {"D21", "D22"}, true) -- 509
			end -- 509
			if interactPressed and px <= ox + 175 and math.abs(p.player.y) < 20 then -- 509
				self:triggerOnce("opt_pinwheel", {"OPT_PINWHEEL"}, true) -- 513
			end -- 513
		end -- 513
		return -- 516
	end -- 516
	if key == "s1-crossroad" then -- 516
		if px < ox + 260 then -- 516
			self:triggerOnce("s1_standoff", {"D23", "D24"}) -- 521
		elseif px >= ox + 380 and self.activeLine ~= nil and self.activeLine.id == "D23" then -- 521
			self:setActiveLine(nil) -- 524
			self.queuedLines = {} -- 525
		end -- 525
		if px >= ox + 920 then -- 525
			self:triggerOnce("s1_after_fight", {"D40", "D41"}) -- 528
		end -- 528
		return -- 530
	end -- 530
	if key == "s2-drygoods" then -- 530
		local boardOpen = false -- 534
		local bi = 0 -- 535
		do -- 535
			bi = 0 -- 536
			while bi < #p.boxes do -- 536
				if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then -- 536
					boardOpen = true -- 538
					break -- 539
				end -- 539
				bi = bi + 1 -- 536
			end -- 536
		end -- 536
		if not boardOpen and px >= ox + 290 and px <= ox + 520 then -- 536
			self:triggerOnce("s2_hint_board", {"D05"}) -- 543
		end -- 543
		if boardOpen and not self.lastS2BoardOpen then -- 543
			self:showMuteCaption("boardDrop", 2) -- 546
			self:triggerOnce("s2_board_drop", {"D42"}, true) -- 547
		end -- 547
		if boardOpen and interactPressed and px >= ox + 470 and px <= ox + 640 and math.abs(p.player.y) < 20 then -- 547
			self:triggerOnce("opt_shadowdisc", {"OPT_SHADOWDISC"}, true) -- 551
		end -- 551
		if interactPressed and px >= ox + 1280 and px <= ox + 1440 and math.abs(p.player.y) < 20 then -- 551
			self:triggerOnce("opt_needlebox", {"OPT_NEEDLEBOX"}, true) -- 555
		end -- 555
		self.lastS2BoardOpen = boardOpen -- 557
		return -- 558
	end -- 558
	if key == "s3-archway" then -- 558
		if px >= ox + 660 and p.partner.alive and math.abs(p.partner.x - px) <= 150 then -- 558
			self:triggerOnce("s3_rejoin", {"D06"}) -- 563
		end -- 563
		return -- 565
	end -- 565
	if key == "c1-yard" then -- 565
		if px >= ox + 220 and px <= ox + 640 then -- 565
			self:triggerOnce("c1_enter", {"C1A", "C1B"}) -- 570
		end -- 570
		local latchRaised = p.run.c1Latch == true -- 572
		if latchRaised and not self.lastC1LatchRaised then -- 572
			self:showMuteCaption("latchOpen", 2) -- 574
			self:triggerOnce("c1_latch", {"C1C"}, true) -- 575
		end -- 575
		self.lastC1LatchRaised = latchRaised -- 577
		return -- 578
	end -- 578
	if key == "c2-granary" then -- 578
		if not p.cartDocked and px >= ox + 260 then -- 578
			self:triggerOnce("c2_groove", {"D07", "D43"}) -- 583
		end -- 583
		if p.cartDocked and not self.lastCartDocked then -- 583
			self:showMuteCaption("latchOpen", 2) -- 586
			self:triggerOnce("c2_docked", {"D08"}, true) -- 587
		end -- 587
		self.lastCartDocked = p.cartDocked -- 589
		return -- 590
	end -- 590
	if key == "gate" then -- 590
		if p.phase == "gate-idle" then -- 590
			self.gateHoldCleared = false -- 595
			self:triggerOnce("g1_winch", {"D59", "D60"}) -- 597
		elseif p.phase == "gate-hold" then -- 597
			if not self.gateHoldCleared then -- 597
				self.gateHoldCleared = true -- 601
				self:setActiveLine(nil) -- 602
				self.queuedLines = {} -- 603
			end -- 603
			if p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp then -- 603
				self:triggerOnce("g2_wound", {"GATE_WOUND"}, true) -- 606
			end -- 606
		elseif p.phase == "gate-send" then -- 606
			self:triggerOnce("g3_farewell", {"D10", "D45"}, true) -- 610
		elseif p.phase == "gate-farewell" or p.phase == "gate-count" then -- 610
			if self.activeLine ~= nil then -- 610
				self:setActiveLine(nil) -- 614
				self.queuedLines = {} -- 615
			end -- 615
		elseif p.phase == "gate-wait" then -- 615
			self:triggerOnce("g4_reunion_call", {"D48", "D49"}, true) -- 618
		elseif p.phase == "gate-hand" then -- 618
			if self.activeLine ~= nil then -- 618
				self:setActiveLine(nil) -- 621
				self.queuedLines = {} -- 622
			end -- 622
		end -- 622
		return -- 625
	end -- 625
	if key == "gatepath" then -- 625
		self:triggerOnce("g06_north", {"G06A", "G06B"}) -- 629
		local carryingNow = p.phase == "gatepath-carry" or p.carryOn -- 630
		if carryingNow and not self.lastGatepathCarry then -- 630
			self:triggerOnce("g06_carry", {"G06C", "D51", "D52"}, true) -- 632
		end -- 632
		self.lastGatepathCarry = carryingNow -- 634
		return -- 635
	end -- 635
	if key == "escort1" then -- 635
		if px >= ox + 170 and px <= ox + 460 then -- 635
			self:triggerOnce("e1_start", {"E1A", "E1B"}) -- 641
		end -- 641
		return -- 643
	end -- 643
	if key == "escort2" then -- 643
		if px >= ox + 220 and px <= ox + 520 then -- 643
			self:triggerOnce("e2_granary", {"E2A", "E2B"}) -- 648
		end -- 648
		return -- 650
	end -- 650
	if key == "escort3" then -- 650
		if px >= ox + 440 and px <= ox + 710 then -- 650
			self:triggerOnce("e3_bench_rest", {"E3A", "E3B"}) -- 655
		end -- 655
		if events ~= nil and events.benchCrafted then -- 655
			local lineId = p.run.story.craftedWeapon == "lantern_gun" and "E3C_LANTERN" or "E3C" -- 658
			self:triggerOnce("e3_bench_crafted", {lineId}, true) -- 659
		end -- 659
		return -- 661
	end -- 661
	if key == "escort4" then -- 661
		if px >= ox + 190 and px <= ox + 460 then -- 661
			self:triggerOnce("e4_cliff", {"E4A", "E4B"}) -- 666
		end -- 666
		return -- 668
	end -- 668
	if key == "escort5" then -- 668
		if px >= ox + 180 and px <= ox + 420 then -- 668
			self:triggerOnce("e5_dawn", {"E5A", "E5B"}) -- 673
		end -- 673
		return -- 675
	end -- 675
	if key == "outside" then -- 675
		if px >= ox + 760 and px <= ox + 1020 then -- 675
			self:triggerOnce("o3_salt_wind", {"O3_WIND"}) -- 681
		end -- 681
		if interactPressed and px >= ox + 830 and px <= ox + 950 and math.abs(p.player.y) < 20 then -- 681
			self:triggerOnce("opt_shell", {"OPT_SHELL"}, true) -- 684
		end -- 684
		return -- 686
	end -- 686
	if key == "village" then -- 686
		if not p.passed and px >= ox + 170 and px <= ox + 420 then -- 686
			self:triggerOnce("v1_scav_motives", {"V1_SCAV"}) -- 692
		end -- 692
		if p.passed and px >= ox + 550 and px <= ox + 690 then -- 692
			self:triggerOnce("v3_grate_ask", {"D27"}) -- 696
			if interactPressed and self.triggeredBeats.v3_grate_ask then -- 696
				self:triggerOnce("v3_grate_reply", {"D28", "D29"}, true) -- 698
			end -- 698
		end -- 698
		return -- 701
	end -- 701
	if key == "forest" then -- 701
		local waterBeat = events ~= nil and __TS__ArraySome( -- 706
			events.storyBeats, -- 706
			function(____, b) return b.beat == "water_lantern" end -- 706
		) -- 706
		if waterBeat or px >= ox + 1190 then -- 706
			self:triggerOnce("f4_creek_lamp", {"F4_CREEK"}) -- 708
		end -- 708
		if interactPressed and px >= ox + 300 and px <= ox + 400 and p.player.crouch then -- 708
			self:triggerOnce("opt_hollow", {"OPT_HOLLOW"}, true) -- 711
		end -- 711
		return -- 713
	end -- 713
	if key == "tower" then -- 713
		if p.phase == "tower-wait" and interactPressed and px >= ox + 300 and px <= ox + 385 then -- 713
			self:triggerOnce("opt_lantern", {"OPT_LANTERN"}, true) -- 719
		elseif p.phase == "tower-enter" then -- 719
			self:triggerOnce("t2_knock", {"D14", "D15"}, true) -- 722
		elseif p.phase == "tower-desk" then -- 722
			if p.storyRoute == "soldier" then -- 722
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
		elseif p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 then -- 727
			self:triggerOnce("t3_reunion_end", {"D55", "D56", "D65"}, true) -- 731
		end -- 731
	end -- 731
end -- 431
function NarrativeRenderer.prototype.speakerWorldX(self, p, line) -- 736
	local sp = speakerIdOf(line) -- 737
	if sp == "zhoushu" then -- 737
		if not p.childMode then -- 737
			return p.player.x -- 739
		end -- 739
		return p.partner.alive and p.partner.x or nil -- 740
	end -- 740
	if sp == "xiaoman" then -- 740
		if p.childMode then -- 740
			return p.player.x -- 743
		end -- 743
		if p.carryOn then -- 743
			return p.player.x -- 744
		end -- 744
		return p.partner.alive and p.partner.x or p.player.x -- 745
	end -- 745
	if sp == "raider" then -- 745
		local bestX -- 748
		local bestDist = 1000000000 -- 749
		local i = 0 -- 750
		do -- 750
			i = 0 -- 751
			while i < #p.enemies do -- 751
				local e = p.enemies[i + 1] -- 752
				if e.alive then -- 752
					local d = math.abs(e.x - p.player.x) -- 754
					if d < bestDist then -- 754
						bestDist = d -- 756
						bestX = e.x -- 757
					end -- 757
				end -- 757
				i = i + 1 -- 751
			end -- 751
		end -- 751
		return bestX -- 761
	end -- 761
	if sp == "scavenger" then -- 761
		return p.scavX > 0 and p.scavX or p.ox + 520 -- 764
	end -- 764
	if sp == "guard" then -- 764
		return p.ox + 600 -- 767
	end -- 767
	return nil -- 769
end -- 736
function NarrativeRenderer.prototype.update(self, dt, p, events, interactPressed, audio) -- 772
	if interactPressed == nil then -- 772
		interactPressed = false -- 772
	end -- 772
	self.time = self.time + dt -- 773
	if self.lastRoomKey ~= p.room.key then -- 773
		self:onEnterRoom(p.room.key) -- 775
	end -- 775
	if self.muteCaptionT > 0 then -- 775
		self.muteCaptionT = math.max(0, self.muteCaptionT - dt) -- 778
	end -- 778
	if self.activeLine ~= nil then -- 778
		self.activeLineElapsed = self.activeLineElapsed + dt -- 781
		self.activeLineT = self.activeLineT - dt -- 782
		if self.activeLineT <= 0 then -- 782
			local next = table.remove(self.queuedLines, 1) -- 784
			self:setActiveLine(next) -- 785
		end -- 785
	end -- 785
	self:stepScriptedBeats(p, events, interactPressed) -- 788
	if audio ~= nil and self.activeLine ~= nil and self.activeLineSeq ~= self.lastCuedSeq then -- 788
		self.lastCuedSeq = self.activeLineSeq -- 792
		if self.activeLine.voiced ~= true then -- 792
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
	if p.room.key == "tower" and p.phase ~= "tower-wait" then -- 808
		self.bannerT = 0 -- 812
	end -- 812
	if p.room.key == "prologue" then -- 812
		if self.lastProloguePhase == "prologue-give" and p.phase == "prologue-follow" then -- 812
			self.notePeekT = 2.8 -- 817
		end -- 817
		self.lastProloguePhase = p.phase -- 819
	end -- 819
	if self.notePeekT > 0 then -- 819
		self.notePeekT = math.max(0, self.notePeekT - dt) -- 822
	end -- 822
	if self.bannerT > 0 then -- 822
		self.bannerT = math.max(0, self.bannerT - dt) -- 825
	end -- 825
	if self.wipeT > 0 then -- 825
		self.wipeT = math.max(0, self.wipeT - dt * 2.4) -- 828
	end -- 828
end -- 772
function NarrativeRenderer.prototype.draw(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, cam, uiScale, worldPromptActive, in3D) -- 832
	if assistHintsEnabled == nil then -- 832
		assistHintsEnabled = true -- 841
	end -- 841
	if inputMode == nil then -- 841
		inputMode = "kbm" -- 842
	end -- 842
	if gamepadLayout == nil then -- 842
		gamepadLayout = "xbox" -- 843
	end -- 843
	if safe == nil then -- 843
		safe = ZERO_SAFE_INSETS -- 844
	end -- 844
	if uiScale == nil then -- 844
		uiScale = 1 -- 846
	end -- 846
	if worldPromptActive == nil then -- 846
		worldPromptActive = false -- 847
	end -- 847
	if in3D == nil then -- 847
		in3D = false -- 848
	end -- 848
	if self.letterbox > 0.01 then -- 848
		local barH = math.floor(70 * self.letterbox + 0.5) -- 852
		uiDraw:drawRect( -- 853
			Rect(0, h - barH, w, barH), -- 853
			Color(8, 10, 16, 242) -- 853
		) -- 853
		uiDraw:drawRect( -- 854
			Rect(0, 0, w, barH), -- 854
			Color(8, 10, 16, 242) -- 854
		) -- 854
		uiInkDraw:drawSegment( -- 855
			Vec2(0, h - barH), -- 855
			Vec2(w, h - barH), -- 855
			0.7, -- 855
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 855
		) -- 855
		uiInkDraw:drawSegment( -- 856
			Vec2(0, barH), -- 856
			Vec2(w, barH), -- 856
			0.7, -- 856
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 856
		) -- 856
	end -- 856
	if not in3D and p.room.key == "gate" and p.phase == "gate-count" then -- 856
		self:drawGateCountOverlay( -- 861
			uiDraw, -- 861
			uiInkDraw, -- 861
			art, -- 861
			texts, -- 861
			p, -- 861
			w, -- 861
			h -- 861
		) -- 861
	end -- 861
	local showRegistry = not in3D and p.room.key == "tower" and (p.phase == "tower-end" or p.phase == "tower-given" and p.phaseTick >= 120) -- 865
	if showRegistry then -- 865
		self:drawTowerRegistryCard( -- 867
			uiDraw, -- 867
			uiInkDraw, -- 867
			uiGlow, -- 867
			art, -- 867
			texts, -- 867
			p, -- 867
			w, -- 867
			h, -- 867
			assistHintsEnabled, -- 867
			inputMode, -- 867
			gamepadLayout -- 867
		) -- 867
	end -- 867
	if not p.paused and not showRegistry then -- 867
		if cam ~= nil and self.letterbox < 0.35 then -- 867
			self:drawDiscoveryMarkers( -- 873
				uiDraw, -- 873
				uiInkDraw, -- 873
				uiGlow, -- 873
				art, -- 873
				texts, -- 873
				p, -- 873
				cam, -- 873
				uiScale, -- 873
				assistHintsEnabled, -- 873
				inputMode, -- 873
				gamepadLayout, -- 873
				w, -- 873
				h, -- 873
				safe -- 873
			) -- 873
		end -- 873
		self:drawGuidanceStrip( -- 875
			uiDraw, -- 875
			uiInkDraw, -- 875
			art, -- 875
			texts, -- 875
			p, -- 875
			w, -- 875
			h, -- 875
			assistHintsEnabled, -- 875
			inputMode, -- 875
			gamepadLayout, -- 875
			safe -- 875
		) -- 875
		self:drawDialogueStrip( -- 876
			uiDraw, -- 876
			uiInkDraw, -- 876
			uiGlow, -- 876
			art, -- 876
			texts, -- 876
			p, -- 876
			w, -- 876
			h, -- 876
			inputMode, -- 876
			safe, -- 876
			cam, -- 876
			uiScale, -- 876
			worldPromptActive -- 876
		) -- 876
		if self.notePeekT > 0 and p.room.key == "prologue" and p.phase == "prologue-follow" then -- 876
			self:drawNeedleNotePeek( -- 878
				uiDraw, -- 878
				uiInkDraw, -- 878
				art, -- 878
				texts, -- 878
				w, -- 878
				h, -- 878
				safe -- 878
			) -- 878
		end -- 878
	end -- 878
	if self.bannerT > 0 and not p.paused then -- 878
		self:drawAreaBanner( -- 884
			uiDraw, -- 884
			uiInkDraw, -- 884
			art, -- 884
			texts, -- 884
			p.room.key, -- 884
			w, -- 884
			h -- 884
		) -- 884
	end -- 884
	if self.wipeT > 0.01 then -- 884
		local k = math.min(1, self.wipeT * (in3D and 0.95 or 1.15)) -- 889
		local a = math.floor((in3D and 196 or 255) * k * k + 0.5) -- 890
		uiDraw:drawRect( -- 891
			Rect(0, 0, w, h), -- 891
			Color(9, 11, 17, a) -- 891
		) -- 891
		if not in3D then -- 891
			art:tryPlace( -- 893
				"ink_petal_mist", -- 893
				"wipe_mist", -- 893
				w * 0.5, -- 893
				h * 0.5, -- 893
				w * 0.65, -- 893
				h * 0.65, -- 893
				{ -- 893
					color = toColor(PALETTE.inkMist), -- 894
					opacity = 0.2 * self.wipeT, -- 894
					layer = 5 -- 894
				} -- 894
			) -- 894
		end -- 894
	end -- 894
end -- 832
function NarrativeRenderer.prototype.drawCutsceneDialogue(self, uiDraw, uiInkDraw, art, texts, p, w, h, safe, uiGlow) -- 905
	if safe == nil then -- 905
		safe = ZERO_SAFE_INSETS -- 913
	end -- 913
	if p.paused then -- 913
		return -- 917
	end -- 917
	local key = p.room.key -- 919
	local allowDialogue = key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide" and self.activeLine ~= nil and self.activeLine.id == "D34" or p.phase == "prologue-give") or key == "gate" and p.phase == "gate-wait" or key == "tower" and p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 -- 920
	local cx = w * 0.5 -- 930
	local cy = (key == "gate" and p.phase == "gate-wait" and 78 or 54) + safe.bottom * 0.5 -- 931
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 931
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 934
		local capY = cy + 52 -- 935
		drawSilkVeil( -- 936
			uiDraw, -- 936
			art, -- 936
			"cut_mute_veil", -- 936
			cx, -- 936
			capY, -- 936
			172, -- 936
			26, -- 936
			PALETTE.inkWarm, -- 936
			0.76 * capAlpha, -- 936
			0 -- 936
		) -- 936
		texts:put( -- 937
			"xs", -- 937
			self.muteCaption, -- 937
			cx, -- 937
			capY, -- 937
			toColor(PALETTE.amberCore), -- 937
			0.5, -- 937
			0.5, -- 937
			"Center", -- 937
			1.4, -- 937
			0.94 * capAlpha, -- 937
			0.08 -- 937
		) -- 937
	end -- 937
	if not allowDialogue or self.activeLine == nil then -- 937
		return -- 941
	end -- 941
	self.lastRenderMode = "cinematic" -- 943
	local sp = speakerIdOf(self.activeLine) -- 944
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 945
	____exports.drawCinematicDialoguePanel( -- 946
		uiDraw, -- 946
		uiInkDraw, -- 946
		uiGlow, -- 946
		art, -- 946
		texts, -- 946
		{ -- 946
			speaker = sp, -- 947
			who = self.activeLine.who, -- 948
			text = self.activeLine.text, -- 949
			urgent = self.activeLine.urgent == true, -- 950
			alpha = fadeOut, -- 951
			elapsed = self.activeLineElapsed, -- 952
			cx = cx, -- 953
			cy = cy, -- 954
			maxW = w - 56 - safe.left - safe.right, -- 955
			slotPrefix = "cut_dlg", -- 956
			pulsePhase = self.time -- 957
		} -- 957
	) -- 957
end -- 905
function NarrativeRenderer.prototype.isCombatNoiseFlash(self, fl) -- 962
	return fl == "命中" or fl == "打空" or fl == "翻滚" or fl == "翻滚结束" or (string.find(fl, "敌兵出现", nil, true) or 0) - 1 == 0 or (string.find(fl, "盾面挡下", nil, true) or 0) - 1 == 0 -- 963
end -- 962
function NarrativeRenderer.prototype.isKeyHintSegment(self, seg) -- 971
	return (string.find(seg, "按 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "点 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Shift", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Ctrl", nil, true) or 0) - 1 >= 0 or (string.find(seg, "A/D", nil, true) or 0) - 1 >= 0 or (string.find(seg, "限时", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 再玩", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拉开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 敲", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 递", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 送", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 交", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拿", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 选", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 1", nil, true) or 0) - 1 >= 0 -- 972
end -- 971
function NarrativeRenderer.prototype.stripKeyHintClause(self, fl) -- 994
	if not self:isKeyHintSegment(fl) then -- 994
		return fl -- 996
	end -- 996
	local parts = __TS__StringSplit(fl, " · ") -- 998
	if #parts <= 1 then -- 998
		return "" -- 1000
	end -- 1000
	local kept = {} -- 1002
	local i = 0 -- 1003
	do -- 1003
		i = 0 -- 1004
		while i < #parts do -- 1004
			local seg = __TS__StringTrim(parts[i + 1]) -- 1005
			if seg ~= "" and not self:isKeyHintSegment(seg) then -- 1005
				kept[#kept + 1] = seg -- 1007
			end -- 1007
			i = i + 1 -- 1004
		end -- 1004
	end -- 1004
	return table.concat(kept, " · ") -- 1010
end -- 994
function NarrativeRenderer.prototype.drawGuidanceStrip(self, uiDraw, uiInkDraw, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 1018
	if self.letterbox > 0.45 then -- 1018
		return -- 1032
	end -- 1032
	local raw = self:composeGuidanceLine(p, assistHintsEnabled) -- 1034
	if raw.text == "" then -- 1034
		return -- 1036
	end -- 1036
	local text = assistHintsEnabled and getActiveTarget():adaptHintSentence(raw.text, inputMode, gamepadLayout) or raw.text -- 1038
	local cx = w * 0.5 -- 1041
	local hasGateTopHud = p.room.key == "gate" and (p.phase == "gate-idle" or p.phase == "gate-hold" or p.phase == "gate-wait" or p.phase == "gate-hand") -- 1042
	local hasChecklistTopHud = assistHintsEnabled and (p.room.key == "checkpoint" or p.room.key == "outside") -- 1043
	local hasTalentTopHud = #p:getStoryTalentOffers() > 0 and not p.craftBench.active and not p.reloadOpen -- 1044
	if hasTalentTopHud and not raw.urgent then -- 1044
		return -- 1046
	end -- 1046
	local topOffset = hasGateTopHud and 102 or (hasChecklistTopHud and 84 or 42) -- 1048
	local cy = h - topOffset - safe.top -- 1049
	local hasCue = raw.cue ~= "" -- 1050
	local textW = visualTextWidth(text, 15) -- 1051
	local contentW = textW + (hasCue and 36 or 0) -- 1052
	local stripW = math.min( -- 1053
		w - 360 - safe.left - safe.right, -- 1053
		math.max(240, contentW + 76) -- 1053
	) -- 1053
	local stripH = 30 -- 1054
	local alpha = self.bannerT > 1.8 and not raw.urgent and 0.55 or 0.9 -- 1055
	drawSilkVeil( -- 1057
		uiDraw, -- 1057
		art, -- 1057
		"guide_top_veil", -- 1057
		cx, -- 1057
		cy, -- 1057
		stripW, -- 1057
		stripH, -- 1057
		raw.urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 1057
		0.68 * alpha, -- 1057
		-1 -- 1057
	) -- 1057
	drawHairline( -- 1058
		uiInkDraw, -- 1058
		art, -- 1058
		"guide_top_line", -- 1058
		cx, -- 1058
		cy + 13, -- 1058
		stripW * 0.56, -- 1058
		raw.urgent and PALETTE.rouge or PALETTE.silkDim, -- 1058
		(raw.urgent and 0.64 or 0.34) * alpha, -- 1058
		false, -- 1058
		2 -- 1058
	) -- 1058
	if hasCue then -- 1058
		local startX = cx - contentW * 0.5 -- 1061
		local cueCol = raw.urgent and PALETTE.rouge or (p.childMode and PALETTE.amber or PALETTE.cyan) -- 1062
		drawBlossomDot( -- 1063
			uiInkDraw, -- 1063
			art, -- 1063
			"guide_cue_dot", -- 1063
			startX + 4, -- 1063
			cy, -- 1063
			8, -- 1063
			cueCol, -- 1063
			0.88 * alpha, -- 1063
			4 -- 1063
		) -- 1063
		texts:put( -- 1064
			"xs", -- 1064
			raw.cue, -- 1064
			startX + 18, -- 1064
			cy, -- 1064
			toColor(raw.urgent and PALETTE.crimsonCore or cueCol), -- 1064
			0.5, -- 1064
			0.5, -- 1064
			"Center", -- 1064
			0, -- 1064
			0.94 * alpha, -- 1064
			0.08 -- 1064
		) -- 1064
		uiInkDraw:drawSegment( -- 1065
			Vec2(startX + 29, cy - 6), -- 1065
			Vec2(startX + 29, cy + 6), -- 1065
			0.65, -- 1065
			toColor(PALETTE.silkDim, 95 * alpha) -- 1065
		) -- 1065
		texts:put( -- 1066
			"xs", -- 1066
			text, -- 1066
			startX + 36, -- 1066
			cy, -- 1066
			toColor(raw.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1066
			0, -- 1066
			0.5, -- 1066
			"Left", -- 1066
			0.6, -- 1066
			0.94 * alpha, -- 1066
			0.08 -- 1066
		) -- 1066
	else -- 1066
		texts:put( -- 1068
			"xs", -- 1068
			text, -- 1068
			cx, -- 1068
			cy, -- 1068
			toColor(raw.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1068
			0.5, -- 1068
			0.5, -- 1068
			"Center", -- 1068
			0.6, -- 1068
			0.92 * alpha, -- 1068
			0.08 -- 1068
		) -- 1068
	end -- 1068
end -- 1018
function NarrativeRenderer.prototype.resolveSpeakerAnchor(self, p, sp) -- 1073
	if sp == "zhoushu" then -- 1073
		if not p.childMode then -- 1073
			return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1076
		end -- 1076
		if p.partner.alive then -- 1076
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 24, depth = p.partner.depth} -- 1079
		end -- 1079
		return nil -- 1081
	end -- 1081
	if sp == "xiaoman" then -- 1081
		if p.childMode then -- 1081
			return {x = p.player.x, y = p.player.y + p.player.h + 22, depth = p.player.depth} -- 1085
		end -- 1085
		if p.carryOn then -- 1085
			return {x = p.player.x - p.player.facing * 10, y = p.player.y + p.player.h + 30, depth = p.player.depth} -- 1088
		end -- 1088
		if p.partner.alive then -- 1088
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 22, depth = p.partner.depth} -- 1095
		end -- 1095
		return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1097
	end -- 1097
	if sp == "raider" then -- 1097
		local best -- 1100
		local bestDist = 1000000000 -- 1101
		local i = 0 -- 1102
		do -- 1102
			i = 0 -- 1103
			while i < #p.enemies do -- 1103
				local e = p.enemies[i + 1] -- 1104
				if e.alive then -- 1104
					local d = math.abs(e.x - p.player.x) -- 1106
					if d < bestDist then -- 1106
						bestDist = d -- 1108
						best = {x = e.x, y = e.y + e.h + 22, depth = e.depth or 0} -- 1109
					end -- 1109
				end -- 1109
				i = i + 1 -- 1103
			end -- 1103
		end -- 1103
		return best -- 1113
	end -- 1113
	if sp == "scavenger" then -- 1113
		local sx = p.scavX > 0 and p.scavX or p.ox + 520 -- 1116
		return {x = sx, y = 84, depth = 0} -- 1117
	end -- 1117
	if sp == "guard" and p.room.key == "tower" then -- 1117
		local gx = p.phase == "tower-enter" and p.ox + 490 or p.ox + 605 -- 1120
		return {x = gx, y = 112, depth = 0} -- 1121
	end -- 1121
	return nil -- 1123
end -- 1073
function NarrativeRenderer.prototype.drawBarkBubble(self, uiDraw, uiInkDraw, uiGlow, art, texts, line, anchor, cam, uiScale, w, h, safe, worldPromptActive) -- 1131
	local sp = speakerIdOf(line) -- 1146
	local urgent = line.urgent == true -- 1147
	local accent = ____exports.speakerAccentOf(sp, urgent) -- 1148
	local enterK = math.max( -- 1149
		0, -- 1149
		math.min(1, self.activeLineElapsed / 0.14) -- 1149
	) -- 1149
	local ease = 1 - (1 - enterK) * (1 - enterK) -- 1150
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1151
	local alpha = (0.28 + 0.72 * ease) * fadeOut -- 1152
	local pt = cam:worldToScreen(anchor.x, anchor.y, anchor.depth) -- 1154
	local scale = math.max(0.25, uiScale) -- 1155
	local rawX = pt.x / scale -- 1156
	local rawY = pt.y / scale + (worldPromptActive and 42 or 0) + (1 - ease) * -6 -- 1157
	local nameLabel = line.who ~= "" and line.who or ____exports.speakerSealOf(sp) -- 1159
	local nameW = visualTextWidth(nameLabel, 15) -- 1160
	local maxBubW = math.min(w - 64 - safe.left - safe.right, 520) -- 1161
	local bodySmW = visualTextWidth(line.text, 18) -- 1162
	local useXs = nameW + bodySmW + 46 > maxBubW -- 1163
	local bodyW = useXs and visualTextWidth(line.text, 15) or bodySmW -- 1164
	local bubW = math.min( -- 1165
		maxBubW, -- 1165
		math.max(180, nameW + bodyW + 48) -- 1165
	) -- 1165
	local bubH = 42 -- 1166
	local minX = bubW * 0.5 + 22 + safe.left -- 1168
	local maxX = w - bubW * 0.5 - 22 - safe.right -- 1169
	local bx = math.max( -- 1170
		minX, -- 1170
		math.min(maxX, rawX) -- 1170
	) -- 1170
	local minY = 98 + safe.bottom -- 1171
	local maxY = h - 118 - safe.top -- 1172
	local by = math.max( -- 1173
		minY, -- 1173
		math.min(maxY, rawY + bubH * 0.5 + 12) -- 1173
	) -- 1173
	self.lastRenderMode = "bark" -- 1175
	self.lastBubbleX = bx -- 1176
	self.lastBubbleY = by -- 1177
	local leftX = bx - bubW * 0.5 -- 1179
	local botY = by - bubH * 0.5 -- 1180
	local topY = by + bubH * 0.5 -- 1181
	fillRadialGlow( -- 1184
		uiGlow, -- 1185
		bx, -- 1186
		by, -- 1187
		bubW * 0.52, -- 1188
		bubH * 0.95, -- 1189
		toColor( -- 1190
			accent, -- 1190
			math.floor(32 * alpha + 0.5) -- 1190
		), -- 1190
		toColor(accent, 0), -- 1191
		10 -- 1192
	) -- 1192
	uiDraw:drawRect( -- 1194
		Rect(leftX, botY, bubW, bubH), -- 1195
		Color( -- 1196
			10, -- 1196
			14, -- 1196
			22, -- 1196
			math.floor(234 * alpha + 0.5) -- 1196
		), -- 1196
		1.15, -- 1197
		toColor( -- 1198
			accent, -- 1198
			math.floor((urgent and 220 or 175) * alpha + 0.5) -- 1198
		) -- 1198
	) -- 1198
	drawHairline( -- 1200
		uiInkDraw, -- 1200
		art, -- 1200
		"bark_top_line", -- 1200
		bx, -- 1200
		topY, -- 1200
		bubW * 0.72, -- 1200
		accent, -- 1200
		0.72 * alpha, -- 1200
		false, -- 1200
		3 -- 1200
	) -- 1200
	local tipX = math.max( -- 1203
		leftX + 18, -- 1203
		math.min(leftX + bubW - 18, rawX) -- 1203
	) -- 1203
	uiDraw:drawPolygon( -- 1204
		{ -- 1205
			Vec2(tipX - 7, botY + 0.5), -- 1205
			Vec2(tipX + 7, botY + 0.5), -- 1205
			Vec2(tipX, botY - 8) -- 1205
		}, -- 1205
		Color( -- 1206
			10, -- 1206
			14, -- 1206
			22, -- 1206
			math.floor(234 * alpha + 0.5) -- 1206
		), -- 1206
		0.9, -- 1207
		toColor( -- 1208
			accent, -- 1208
			math.floor(175 * alpha + 0.5) -- 1208
		) -- 1208
	) -- 1208
	local padX = 14 -- 1212
	local nameX = leftX + padX -- 1213
	local divX = nameX + nameW + 9 -- 1214
	local textX = divX + 10 -- 1215
	texts:put( -- 1216
		"xs", -- 1216
		nameLabel, -- 1216
		nameX, -- 1216
		by, -- 1216
		toColor(urgent and PALETTE.crimsonCore or accent), -- 1216
		0, -- 1216
		0.5, -- 1216
		"Left", -- 1216
		0.8, -- 1216
		0.96 * alpha, -- 1216
		0.08 -- 1216
	) -- 1216
	uiInkDraw:drawSegment( -- 1217
		Vec2(divX, by - 9), -- 1217
		Vec2(divX, by + 9), -- 1217
		0.8, -- 1217
		toColor( -- 1217
			accent, -- 1217
			math.floor(115 * alpha + 0.5) -- 1217
		) -- 1217
	) -- 1217
	texts:put( -- 1218
		useXs and "xs" or "sm", -- 1219
		line.text, -- 1220
		textX, -- 1221
		by, -- 1222
		toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 1223
		0, -- 1224
		0.5, -- 1225
		"Left", -- 1226
		useXs and 0.5 or 0.7, -- 1227
		0.99 * alpha, -- 1228
		0.08 -- 1229
	) -- 1229
end -- 1131
function NarrativeRenderer.prototype.drawNeedleNotePeek(self, uiDraw, uiInkDraw, art, texts, w, h, safe) -- 1236
	local fadeIn = math.min(1, (2.8 - self.notePeekT) / 0.28) -- 1245
	local fadeOut = math.min(1, self.notePeekT / 0.55) -- 1246
	local alpha = math.max( -- 1247
		0, -- 1247
		math.min(1, fadeIn * fadeOut) -- 1247
	) -- 1247
	if alpha <= 0.02 then -- 1247
		return -- 1249
	end -- 1249
	local cardW = 276 -- 1251
	local cardH = 86 -- 1252
	local cx = w - cardW * 0.5 - 28 - safe.right -- 1253
	local cy = h - 134 - safe.top -- 1254
	local lx = cx - cardW * 0.5 -- 1255
	local by = cy - cardH * 0.5 -- 1256
	if not art:tryPlace( -- 1256
		"ink_song_paper", -- 1258
		"note_peek_paper", -- 1258
		cx, -- 1258
		cy, -- 1258
		cardW, -- 1258
		cardH, -- 1258
		{opacity = 0.94 * alpha, layer = 1} -- 1258
	) then -- 1258
		uiDraw:drawRect( -- 1259
			Rect(lx, by, cardW, cardH), -- 1259
			toColor( -- 1259
				PALETTE.xuanPaper, -- 1259
				math.floor(240 * alpha + 0.5) -- 1259
			), -- 1259
			1, -- 1259
			toColor( -- 1259
				PALETTE.rouge, -- 1259
				math.floor(145 * alpha + 0.5) -- 1259
			) -- 1259
		) -- 1259
	end -- 1259
	uiInkDraw:drawRect( -- 1261
		Rect(lx + 6, by + 6, cardW - 12, cardH - 12), -- 1261
		Color(0, 0, 0, 0), -- 1261
		0.8, -- 1261
		toColor( -- 1261
			PALETTE.rouge, -- 1261
			math.floor(118 * alpha + 0.5) -- 1261
		) -- 1261
	) -- 1261
	art:tryPlacePath( -- 1262
		"assets/art/sprites_fe.clip|tower_pouch_note", -- 1262
		"note_peek_pouch", -- 1262
		lx + 34, -- 1262
		cy, -- 1262
		42, -- 1262
		34, -- 1262
		{ -- 1262
			anchorX = 0.5, -- 1263
			anchorY = 0.5, -- 1263
			preserveAspect = true, -- 1263
			smooth = false, -- 1263
			opacity = 0.95 * alpha, -- 1263
			layer = 3 -- 1263
		} -- 1263
	) -- 1263
	local tx = lx + 64 -- 1265
	texts:put( -- 1266
		"xs", -- 1266
		"针套折纸手书", -- 1266
		tx, -- 1266
		cy + 22, -- 1266
		toColor(PALETTE.rouge), -- 1266
		0, -- 1266
		0.5, -- 1266
		"Left", -- 1266
		1.2, -- 1266
		0.9 * alpha, -- 1266
		0 -- 1266
	) -- 1266
	texts:put( -- 1267
		"sm", -- 1267
		NEEDLE_NOTE_LINES[1], -- 1267
		tx, -- 1267
		cy - 2, -- 1267
		toColor(PALETTE.xuanInk), -- 1267
		0, -- 1267
		0.5, -- 1267
		"Left", -- 1267
		0.6, -- 1267
		0.96 * alpha, -- 1267
		0 -- 1267
	) -- 1267
	texts:put( -- 1268
		"xs", -- 1268
		"—— " .. NEEDLE_NOTE_LINES[2], -- 1268
		lx + cardW - 16, -- 1268
		cy - 24, -- 1268
		toColor(PALETTE.xuanInkSub), -- 1268
		1, -- 1268
		0.5, -- 1268
		"Right", -- 1268
		1, -- 1268
		0.88 * alpha, -- 1268
		0 -- 1268
	) -- 1268
end -- 1236
function NarrativeRenderer.prototype.drawDiscoveryMarkers(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, cam, uiScale, assistHintsEnabled, inputMode, gamepadLayout, w, h, safe) -- 1274
	local key = p.room.key -- 1290
	local ox = p.ox -- 1291
	local px = p.player.x -- 1292
	local target -- 1293
	if key == "prologue" and p.phase == "prologue-follow" then -- 1293
		if not self.triggeredBeats.opt_pinwheel and math.abs(px - (ox + 125)) <= 165 then -- 1293
			target = {beat = "opt_pinwheel", wx = ox + 125, wy = 76, label = "纸风车"} -- 1297
		elseif not self.triggeredBeats.p3_well and math.abs(px - (ox + 485)) <= 150 then -- 1297
			target = {beat = "p3_well", wx = ox + 485, wy = 68, label = "红绳木桶"} -- 1299
		end -- 1299
	elseif key == "s2-drygoods" then -- 1299
		if self.lastS2BoardOpen and not self.triggeredBeats.opt_shadowdisc and math.abs(px - (ox + 555)) <= 155 then -- 1299
			target = {beat = "opt_shadowdisc", wx = ox + 555, wy = 74, label = "影戏盘"} -- 1303
		elseif not self.triggeredBeats.opt_needlebox and math.abs(px - (ox + 1360)) <= 165 then -- 1303
			target = {beat = "opt_needlebox", wx = ox + 1360, wy = 72, label = "旧针线匣"} -- 1305
		end -- 1305
	elseif key == "outside" and not self.triggeredBeats.opt_shell and math.abs(px - (ox + 890)) <= 160 then -- 1305
		target = {beat = "opt_shell", wx = ox + 890, wy = 78, label = "贝壳风铃"} -- 1308
	elseif key == "forest" and not self.triggeredBeats.opt_hollow and math.abs(px - (ox + 350)) <= 145 then -- 1308
		target = {beat = "opt_hollow", wx = ox + 350, wy = 56, label = "老松树洞"} -- 1310
	elseif key == "tower" and p.phase == "tower-wait" and not self.triggeredBeats.opt_lantern and math.abs(px - (ox + 345)) <= 135 then -- 1310
		target = {beat = "opt_lantern", wx = ox + 345, wy = 74, label = "晓风旧灯"} -- 1312
	end -- 1312
	if target == nil then -- 1312
		return -- 1316
	end -- 1316
	local scale = math.max(0.25, uiScale) -- 1318
	local pt = cam:worldToScreen(target.wx, target.wy, 0) -- 1319
	local sx = math.max( -- 1320
		72 + safe.left, -- 1320
		math.min(w - 72 - safe.right, pt.x / scale) -- 1320
	) -- 1320
	local sy = math.max( -- 1321
		96 + safe.bottom, -- 1321
		math.min( -- 1321
			h - 110 - safe.top, -- 1321
			pt.y / scale + math.sin(self.time * 3) * 3 -- 1321
		) -- 1321
	) -- 1321
	local pulse = 0.65 + 0.35 * math.sin(self.time * 4) -- 1322
	fillRadialGlow( -- 1324
		uiGlow, -- 1324
		sx, -- 1324
		sy, -- 1324
		26, -- 1324
		26, -- 1324
		Color( -- 1324
			246, -- 1324
			208, -- 1324
			134, -- 1324
			math.floor(74 * pulse + 0.5) -- 1324
		), -- 1324
		Color(246, 208, 134, 0), -- 1324
		10 -- 1324
	) -- 1324
	drawBlossomDot( -- 1325
		uiInkDraw, -- 1325
		art, -- 1325
		"disc_glint", -- 1325
		sx, -- 1325
		sy, -- 1325
		10, -- 1325
		PALETTE.amberCore, -- 1325
		0.92 * pulse, -- 1325
		4 -- 1325
	) -- 1325
	local nearEnough = math.abs(px - target.wx) <= 95 -- 1327
	if nearEnough then -- 1327
		local rawTag = assistHintsEnabled and (getActiveTarget():adaptWorldKeyTag("E", inputMode, gamepadLayout) .. " 细看 · ") .. target.label or "细看 · " .. target.label -- 1329
		local tw = visualTextWidth(rawTag, 15) + 28 -- 1332
		drawSilkVeil( -- 1333
			uiDraw, -- 1333
			art, -- 1333
			"disc_tag_veil", -- 1333
			sx, -- 1333
			sy + 24, -- 1333
			tw, -- 1333
			24, -- 1333
			PALETTE.inkWash, -- 1333
			0.78, -- 1333
			1 -- 1333
		) -- 1333
		texts:put( -- 1334
			"xs", -- 1334
			rawTag, -- 1334
			sx, -- 1334
			sy + 24, -- 1334
			toColor(PALETTE.amberCore), -- 1334
			0.5, -- 1334
			0.5, -- 1334
			"Center", -- 1334
			0.6, -- 1334
			0.94, -- 1334
			0.08 -- 1334
		) -- 1334
	end -- 1334
end -- 1274
function NarrativeRenderer.prototype.drawDialogueStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, safe, cam, uiScale, worldPromptActive) -- 1344
	if uiScale == nil then -- 1344
		uiScale = 1 -- 1356
	end -- 1356
	if worldPromptActive == nil then -- 1356
		worldPromptActive = false -- 1357
	end -- 1357
	self.lastRenderMode = "none" -- 1359
	local cx = w * 0.5 -- 1360
	local touchLift = inputMode == "touch" and self.letterbox <= 0.4 and 22 or 0 -- 1361
	local cy = (self.letterbox > 0.4 and 46 or 54) + touchLift + safe.bottom * 0.5 -- 1362
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 1362
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 1366
		local capY = cy + 52 -- 1367
		drawSilkVeil( -- 1368
			uiDraw, -- 1368
			art, -- 1368
			"mute_sfx_veil", -- 1368
			cx, -- 1368
			capY, -- 1368
			172, -- 1368
			26, -- 1368
			PALETTE.inkWarm, -- 1368
			0.76 * capAlpha, -- 1368
			0 -- 1368
		) -- 1368
		texts:put( -- 1369
			"xs", -- 1369
			self.muteCaption, -- 1369
			cx, -- 1369
			capY, -- 1369
			toColor(PALETTE.amberCore), -- 1369
			0.5, -- 1369
			0.5, -- 1369
			"Center", -- 1369
			1.4, -- 1369
			0.94 * capAlpha, -- 1369
			0.08 -- 1369
		) -- 1369
	end -- 1369
	if p.room.key == "gate" and p.phase == "gate-count" then -- 1369
		local done = p.countTick >= GATE_COUNT_END -- 1373
		self.lastRenderMode = "cinematic" -- 1374
		____exports.drawCinematicDialoguePanel( -- 1375
			uiDraw, -- 1375
			uiInkDraw, -- 1375
			uiGlow, -- 1375
			art, -- 1375
			texts, -- 1375
			{ -- 1375
				speaker = done and "xiaoman" or "narrator", -- 1376
				who = done and "小满" or "", -- 1377
				text = done and "……二十了。我往北去了。" or "铁门合拢了。她在门外安静地数着数，等里面的人出来……", -- 1378
				alpha = 0.98, -- 1379
				elapsed = 0.5, -- 1380
				cx = cx, -- 1381
				cy = cy, -- 1382
				maxW = w - 56 - safe.left - safe.right, -- 1383
				slotPrefix = "gate_cnt_dlg", -- 1384
				pulsePhase = self.time -- 1385
			} -- 1385
		) -- 1385
		return -- 1387
	end -- 1387
	if self.activeLine == nil then -- 1387
		return -- 1391
	end -- 1391
	local sp = speakerIdOf(self.activeLine) -- 1394
	local tier = dialogueTierOf(self.activeLine) -- 1395
	if tier == "bark" and cam ~= nil then -- 1395
		local anchor = self:resolveSpeakerAnchor(p, sp) -- 1399
		if anchor ~= nil then -- 1399
			self:drawBarkBubble( -- 1401
				uiDraw, -- 1402
				uiInkDraw, -- 1403
				uiGlow, -- 1404
				art, -- 1405
				texts, -- 1406
				self.activeLine, -- 1407
				anchor, -- 1408
				cam, -- 1409
				uiScale, -- 1410
				w, -- 1411
				h, -- 1412
				safe, -- 1413
				worldPromptActive -- 1414
			) -- 1414
			return -- 1416
		end -- 1416
	end -- 1416
	self.lastRenderMode = "cinematic" -- 1421
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1422
	____exports.drawCinematicDialoguePanel( -- 1423
		uiDraw, -- 1423
		uiInkDraw, -- 1423
		uiGlow, -- 1423
		art, -- 1423
		texts, -- 1423
		{ -- 1423
			speaker = sp, -- 1424
			who = self.activeLine.who, -- 1425
			text = self.activeLine.text, -- 1426
			urgent = self.activeLine.urgent == true, -- 1427
			alpha = fadeOut, -- 1428
			elapsed = self.activeLineElapsed, -- 1429
			cx = cx, -- 1430
			cy = cy, -- 1431
			maxW = w - 56 - safe.left - safe.right, -- 1432
			slotPrefix = "main_dlg", -- 1433
			pulsePhase = self.time -- 1434
		} -- 1434
	) -- 1434
end -- 1344
function NarrativeRenderer.prototype.granaryCue(self, p, showKeys) -- 1439
	local ____p_1 = p -- 1440
	local player = ____p_1.player -- 1440
	local room = ____p_1.room -- 1440
	if p.cartDocked then -- 1440
		if p.run.c2Latch then -- 1440
			local ____opt_2 = room.campaign -- 1440
			local exit = ____opt_2 and ____opt_2.exitX -- 1443
			if exit ~= nil and player.x >= exit then -- 1443
				return "在棚口等小满跟上" -- 1444
			end -- 1444
			return "带小满沿中道往右出棚" -- 1445
		end -- 1445
		return showKeys and "到轮窝右边的中道，靠近连杆按 [E] 抬闩" or "到轮窝右边的中道，靠近连杆抬闩" -- 1447
	end -- 1447
	if p.gripping then -- 1447
		return "往右把车推入轮窝" -- 1449
	end -- 1449
	if p:cartHandleInReach() then -- 1449
		return showKeys and "按 [E] 握车柄，再往右推车" or "握住车柄，往右推车" -- 1450
	end -- 1450
	local ____opt_4 = room.companion -- 1450
	local bypass = ____opt_4 and ____opt_4.groundBypass -- 1452
	if bypass ~= nil and player.x - player.w / 2 < bypass.x1 then -- 1452
		if player.x + player.w / 2 <= bypass.x0 then -- 1452
			return "从远处绕到粮袋后面，再往右走" -- 1454
		end -- 1454
		return "沿粮袋后面往右走，过了矮台再回到中道" -- 1455
	end -- 1455
	local track = room.cart.depth or 0 -- 1457
	if not inReachDepth(player.depth, track) then -- 1457
		return player.depth > track and "往近处回到中道，找板车左侧的车柄" or "往远处回到中道，找板车左侧的车柄" -- 1459
	end -- 1459
	local handleX = p.cartAxle + room.cart.handleOffset -- 1461
	if math.abs(player.x - handleX) <= CART_REACH then -- 1461
		return "落到地面，靠近车柄" -- 1462
	end -- 1462
	return player.x < handleX and "往右走到车柄旁" or "往左回到车柄旁" -- 1463
end -- 1439
function NarrativeRenderer.prototype.composeGuidanceLine(self, p, assistHintsEnabled) -- 1467
	local key = p.room.key -- 1468
	if key == "gate" and (p.phase == "gate-count" or p.phase == "gate-farewell" or p.phase == "gate-hand") then -- 1468
		return {cue = "", text = "", urgent = false} -- 1470
	end -- 1470
	if key == "prologue" and p.phase == "prologue-give" then -- 1470
		return {cue = "", text = "", urgent = false} -- 1473
	end -- 1473
	if key == "tower" and (p.phase == "tower-knock" or p.phase == "tower-given" or p.phase == "tower-end") then -- 1473
		return {cue = "", text = "", urgent = false} -- 1476
	end -- 1476
	if not assistHintsEnabled then -- 1476
		if p.flash ~= "" and p.flashT > 0 and not self:isCombatNoiseFlash(p.flash) then -- 1476
			local cleanFlash = self:stripKeyHintClause(p.flash) -- 1481
			if cleanFlash ~= "" then -- 1481
				local isDanger = (string.find(cleanFlash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "追", nil, true) or 0) - 1 >= 0 -- 1483
				local cue = isDanger and "危" or ((key == "tower" or key == "prologue") and "" or (p.childMode and "潜" or "")) -- 1484
				return {cue = cue, text = cleanFlash, urgent = isDanger} -- 1485
			end -- 1485
		end -- 1485
		if key == "c2-granary" then -- 1485
			return { -- 1489
				cue = "", -- 1489
				text = self:granaryCue(p, false), -- 1489
				urgent = false -- 1489
			} -- 1489
		end -- 1489
		if p.childMode and key == "outside" and p.checkpoint < p.room.arch.x1 then -- 1489
			local text = not p.cartDocked and "红布车右边伸着车柄，前面是个空车窝。" or (p.player.y > p.room.arch.y + 1 and "车轮落进窝里，左边的石阶通向拱下。" or "拱下的铁栓收起来了，伏低身子就能过去。") -- 1492
			return {cue = "", text = text, urgent = false} -- 1495
		end -- 1495
		if p.childMode and key == "tower" then -- 1495
			if p.phase == "tower-wait" then -- 1495
				return {cue = "", text = "木门里透出灯光，照旧轻敲两下。", urgent = false} -- 1498
			end -- 1498
			if p.phase == "tower-enter" then -- 1498
				return {cue = "", text = "跨过门槛，走向值夜桌。", urgent = false} -- 1499
			end -- 1499
			if p.phase == "tower-desk" then -- 1499
				return {cue = "", text = "将针套、指南针与纸条轻放案前。", urgent = false} -- 1500
			end -- 1500
		end -- 1500
		return {cue = "", text = "", urgent = false} -- 1502
	end -- 1502
	if key == "gate" and p.phase == "gate-hold" then -- 1502
		local threatened = false -- 1506
		local hasAliveEnemy = false -- 1507
		local i = 0 -- 1508
		do -- 1508
			i = 0 -- 1509
			while i < #p.enemies do -- 1509
				if p.enemies[i + 1].alive then -- 1509
					hasAliveEnemy = true -- 1511
					if p.enemies[i + 1].warnT > 0 then -- 1511
						threatened = true -- 1513
					end -- 1513
				end -- 1513
				i = i + 1 -- 1509
			end -- 1509
		end -- 1509
		if threatened then -- 1509
			return {cue = "警", text = "倭寇举铳 —— 贴街垒按住 [SHIFT] 挡弹或先手击倒", urgent = true} -- 1518
		end -- 1518
		if p.coverHug and hasAliveEnemy and not p.coverBlocking then -- 1518
			return {cue = "警", text = "背向来敌无法挡弹 —— 换至街垒左侧贴靠", urgent = true} -- 1521
		end -- 1521
		return {cue = "守", text = "贴掩体按住 [SHIFT] 挡弹，左键发铳守满四十五秒", urgent = false} -- 1523
	end -- 1523
	if p.flash ~= "" and p.flashT > 0 and not self:isCombatNoiseFlash(p.flash) then -- 1523
		local isDanger = (string.find(p.flash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "追", nil, true) or 0) - 1 >= 0 -- 1527
		if isDanger or (string.find(p.flash, "受惊", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "缺料", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "改制", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "退回", nil, true) or 0) - 1 >= 0 then -- 1527
			return {cue = isDanger and "危" or "", text = p.flash, urgent = isDanger} -- 1529
		end -- 1529
	end -- 1529
	if key == "prologue" then -- 1529
		if p.phase == "prologue-wait" then -- 1529
			return {cue = "行", text = "按 [W/S] 绕过倒柜靠近小满，按 [E] 递针套", urgent = false} -- 1535
		end -- 1535
		return {cue = "行", text = "带小满往右穿过门柱", urgent = false} -- 1537
	end -- 1537
	if key == "street" then -- 1537
		local alive = 0 -- 1541
		local i = 0 -- 1542
		do -- 1542
			i = 0 -- 1543
			while i < #p.enemies do -- 1543
				if p.enemies[i + 1].alive then -- 1543
					alive = alive + 1 -- 1544
				end -- 1544
				i = i + 1 -- 1543
			end -- 1543
		end -- 1543
		if alive > 0 then -- 1543
			return {cue = "战", text = "左键瞄射倭寇，[W/S] 切换前后车道借掩体推进", urgent = false} -- 1547
		end -- 1547
		return {cue = "行", text = "带小满从右侧门洞前往检查站", urgent = false} -- 1549
	end -- 1549
	if key == "c2-granary" then -- 1549
		return { -- 1553
			cue = "机", -- 1553
			text = self:granaryCue(p, true), -- 1553
			urgent = false -- 1553
		} -- 1553
	end -- 1553
	if key == "checkpoint" then -- 1553
		if p.escort.state == "frozen" then -- 1553
			return {cue = "危", text = "小满受惊停步 —— 走近按 [E] 轻敲两下安抚", urgent = true} -- 1558
		end -- 1558
		if not p.cartDocked then -- 1558
			return {cue = "机", text = "按住 [E]+[D] 将红布板车推入装卸窝", urgent = false} -- 1561
		end -- 1561
		return {cue = "行", text = "车轮落窝，带小满向右出检查站", urgent = false} -- 1563
	end -- 1563
	if key == "gate" then -- 1563
		if p.phase == "gate-idle" then -- 1563
			return {cue = p.gateNeedConfirm and "警" or "守", text = p.gateNeedConfirm and "按 [E] 确认重新就位守门" or "走到左侧绞盘就位，待小满至门洞开启守点", urgent = p.gateNeedConfirm} -- 1568
		end -- 1568
		if p.phase == "gate-send" then -- 1568
			return {cue = "行", text = "走到右侧城门边，按 [E] 送小满出城", urgent = false} -- 1575
		end -- 1575
		return {cue = "行", text = "沿门外小道向右前往北塔", urgent = false} -- 1577
	end -- 1577
	if key == "outside" then -- 1577
		if not p.cartDocked then -- 1577
			if p.gripping or p:cartHandleInReach() then -- 1577
				return {cue = "机", text = "按住 [E]+[D] 把红布车拉进右侧车窝", urgent = false} -- 1583
			end -- 1583
			local text = p.player.y < p.room.cart.baseY - 25 and "沿左侧石阶上台，去找红布车右柄" or (p.player.x > p.cartAxle + p.room.cart.handleOffset and "向左走回红布车右柄" or "向右走到红布车的右柄") -- 1585
			return {cue = "行", text = text, urgent = false} -- 1588
		end -- 1588
		if p.checkpoint < p.room.arch.x1 then -- 1588
			local text = p.player.y > p.room.arch.y + 1 and "车轮落窝了，返回左侧石阶下到地面" or "按住 [CTRL] 蹲伏向右穿过矮拱" -- 1591
			return {cue = "潜", text = text, urgent = false} -- 1594
		end -- 1594
		return {cue = "行", text = "沿墙根小路向北塔灯火前行", urgent = false} -- 1596
	end -- 1596
	if key == "village" then -- 1596
		if p.scavChase then -- 1596
			return {cue = "危", text = "拾荒者追来 —— 按住 [CTRL] 钻进桌底甩开视线", urgent = true} -- 1601
		end -- 1601
		if p.passed then -- 1601
			return {cue = "潜", text = "走到右侧后墙暗渠口，蹲伏钻入", urgent = false} -- 1604
		end -- 1604
		if p.hasBottle then -- 1604
			return {cue = "诱", text = "按住 [F] 瞄准右侧砖地松开投瓶，引开后可从桌前绕行或按 [CTRL] 钻过桌底", urgent = false} -- 1607
		end -- 1607
		if p.scavState == "turn" or p.scavState == "walk" or p.scavState == "stall" then -- 1607
			return {cue = "潜", text = "拾荒者被声响引开 —— 趁隙从桌前绕过，或按住 [CTRL] 钻过桌底", urgent = false} -- 1610
		end -- 1610
		return {cue = "潜", text = "到瓶架旁按 [E] 拾陶瓶，投响引开拾荒者", urgent = false} -- 1612
	end -- 1612
	if key == "forest" then -- 1612
		if p.dogState == "chase" then -- 1612
			return {cue = "危", text = "猎犬追来 —— 速按 [CTRL] 蹲进草丛或钻入树根窄洞", urgent = true} -- 1617
		end -- 1617
		if p.dogState == "ear" then -- 1617
			return {cue = "警", text = "猎犬竖耳警觉 —— 立刻按住 [CTRL] 伏低别出声", urgent = true} -- 1620
		end -- 1620
		return {cue = "潜", text = "按住 [SHIFT] 轻步或 [CTRL] 伏低避开猎犬，沿北向林径赴塔", urgent = false} -- 1622
	end -- 1622
	if key == "tower" then -- 1622
		if p.phase == "tower-wait" then -- 1622
			return {cue = "行", text = "走到木门前按 [E] 轻叩两下", urgent = false} -- 1627
		end -- 1627
		if p.phase == "tower-enter" then -- 1627
			return {cue = "行", text = "向右跨过门槛，走向值夜桌", urgent = false} -- 1630
		end -- 1630
		if p.phase == "tower-desk" then -- 1630
			return {cue = "行", text = "值夜桌前按住 [E] 递出针套、指南针与字条", urgent = false} -- 1633
		end -- 1633
	end -- 1633
	return {cue = "", text = "", urgent = false} -- 1637
end -- 1467
function NarrativeRenderer.prototype.composeNarrativeLine(self, p, assistHintsEnabled) -- 1641
	if self.activeLine ~= nil then -- 1641
		local spoken = self.activeLine.who ~= "" and ((self.activeLine.who .. "：「") .. self.activeLine.text) .. "」" or self.activeLine.text -- 1643
		local cue = self.activeLine.who == "周戍" and "兄" or (self.activeLine.who == "小满" and "妹" or "") -- 1646
		return {cue = cue, text = spoken, urgent = self.activeLine.urgent == true} -- 1648
	end -- 1648
	return self:composeGuidanceLine(p, assistHintsEnabled) -- 1650
end -- 1641
function NarrativeRenderer.prototype.drawGateCountOverlay(self, uiDraw, uiInkDraw, art, texts, p, w, h) -- 1653
	local frac = math.min(1, p.countTick / GATE_COUNT_END) -- 1662
	local countNum = gateCountAtTick(p.countTick) -- 1663
	uiDraw:drawRect( -- 1664
		Rect(0, 0, w, h), -- 1664
		Color( -- 1664
			7, -- 1664
			9, -- 1664
			15, -- 1664
			math.floor(78 + frac * 116 + 0.5) -- 1664
		) -- 1664
	) -- 1664
	local cy = h * 0.56 -- 1666
	art:tryPlace( -- 1667
		"ink_petal_mist", -- 1667
		"gate_count_mist", -- 1667
		w * 0.5, -- 1667
		cy, -- 1667
		290, -- 1667
		220, -- 1667
		{ -- 1667
			color = toColor(PALETTE.inkMist), -- 1668
			opacity = 0.34 + frac * 0.2, -- 1668
			layer = 0 -- 1668
		} -- 1668
	) -- 1668
	drawMistCurve( -- 1670
		art, -- 1670
		"gate_count_wisp", -- 1670
		w * 0.5, -- 1670
		cy - 8, -- 1670
		420, -- 1670
		76, -- 1670
		PALETTE.jadeMist, -- 1670
		0.22, -- 1670
		0 -- 1670
	) -- 1670
	local numZh = toChineseUpper(countNum) -- 1672
	texts:put( -- 1673
		"title", -- 1673
		numZh, -- 1673
		w * 0.5, -- 1673
		cy + 8, -- 1673
		toColor(PALETTE.textBright), -- 1673
		0.5, -- 1673
		0.5, -- 1673
		"Center", -- 1673
		12, -- 1673
		0.42 + frac * 0.56, -- 1673
		0.1 -- 1673
	) -- 1673
	drawHairline( -- 1674
		uiInkDraw, -- 1674
		art, -- 1674
		"gate_count_div", -- 1674
		w * 0.5, -- 1674
		cy - 34, -- 1674
		240, -- 1674
		PALETTE.silkDim, -- 1674
		0.62, -- 1674
		true, -- 1674
		2 -- 1674
	) -- 1674
	texts:put( -- 1675
		"sm", -- 1675
		"城外静候 · 默数至二十", -- 1675
		w * 0.5, -- 1675
		cy - 58, -- 1675
		toColor(PALETTE.textMid), -- 1675
		0.5, -- 1675
		0.5, -- 1675
		"Center", -- 1675
		3.4, -- 1675
		0.84, -- 1675
		0.08 -- 1675
	) -- 1675
end -- 1653
function NarrativeRenderer.prototype.drawTowerRegistryCard(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout) -- 1685
	local cardW = 588 -- 1698
	local cardH = 382 -- 1699
	local cx = (w - cardW) * 0.5 -- 1700
	local cy = (h - cardH) * 0.5 + 10 -- 1701
	local midX = w * 0.5 -- 1702
	local midY = cy + cardH * 0.5 -- 1703
	uiDraw:drawRect( -- 1706
		Rect(0, 0, w, h), -- 1706
		Color(7, 9, 15, 174) -- 1706
	) -- 1706
	art:tryPlace( -- 1707
		"ink_frame_mask", -- 1707
		"reg_shadow", -- 1707
		midX, -- 1707
		midY - 6, -- 1707
		cardW + 58, -- 1707
		cardH + 50, -- 1707
		{ -- 1707
			color = toColor(PALETTE.voidDark), -- 1708
			opacity = 0.82, -- 1708
			layer = -1 -- 1708
		} -- 1708
	) -- 1708
	if not art:tryPlace( -- 1708
		"ink_song_paper", -- 1712
		"registry_song_paper", -- 1712
		midX, -- 1712
		midY, -- 1712
		cardW, -- 1712
		cardH, -- 1712
		{opacity = 0.98, layer = 1} -- 1712
	) then -- 1712
		uiDraw:drawRect( -- 1713
			Rect(cx, cy, cardW, cardH), -- 1713
			toColor(PALETTE.xuanPaper, 246), -- 1713
			1, -- 1713
			toColor(PALETTE.silkDim, 180) -- 1713
		) -- 1713
	end -- 1713
	fillRadialGlow( -- 1715
		uiGlow, -- 1715
		midX, -- 1715
		midY + 46, -- 1715
		240, -- 1715
		130, -- 1715
		Color(235, 224, 202, 14), -- 1715
		Color(235, 224, 202, 0), -- 1715
		14 -- 1715
	) -- 1715
	local padX = 46 -- 1718
	local padY = 36 -- 1719
	local inX = cx + padX -- 1720
	local inY = cy + padY -- 1721
	local inW = cardW - padX * 2 -- 1722
	local inH = cardH - padY * 2 -- 1723
	local redSilk = toColor(PALETTE.rouge, 118) -- 1724
	local redSilkFaint = toColor(PALETTE.rouge, 64) -- 1725
	uiInkDraw:drawRect( -- 1727
		Rect(inX, inY, inW, inH), -- 1727
		Color(0, 0, 0, 0), -- 1727
		0.9, -- 1727
		redSilk -- 1727
	) -- 1727
	uiInkDraw:drawRect( -- 1728
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 1728
		Color(0, 0, 0, 0), -- 1728
		0.55, -- 1728
		redSilkFaint -- 1728
	) -- 1728
	local headY = inY + inH - 28 -- 1731
	texts:put( -- 1732
		"md", -- 1732
		"北塔入塔登记簿 · 末页", -- 1732
		inX + 20, -- 1732
		headY, -- 1732
		toColor(PALETTE.xuanInk), -- 1732
		0, -- 1732
		0.5, -- 1732
		"Left", -- 1732
		2.4, -- 1732
		0.94, -- 1732
		0 -- 1732
	) -- 1732
	texts:put( -- 1733
		"xs", -- 1733
		"守望行记", -- 1733
		inX + inW - 20, -- 1733
		headY, -- 1733
		toColor(PALETTE.xuanInkSub), -- 1733
		1, -- 1733
		0.5, -- 1733
		"Right", -- 1733
		2, -- 1733
		0.78, -- 1733
		0 -- 1733
	) -- 1733
	uiInkDraw:drawSegment( -- 1734
		Vec2(inX + 14, headY - 22), -- 1734
		Vec2(inX + inW - 14, headY - 22), -- 1734
		0.85, -- 1734
		redSilk -- 1734
	) -- 1734
	local reunion = #p.endingLines >= 2 and p.endingLines[2] ~= "" or p.storyRoute == "soldier" -- 1737
	local row1Y = headY - 56 -- 1738
	texts:put( -- 1739
		"sm", -- 1739
		"肆拾壹   小满 · 持黄铜指南针与纸条 · 已入塔", -- 1739
		inX + 20, -- 1739
		row1Y, -- 1739
		toColor(PALETTE.xuanInk), -- 1739
		0, -- 1739
		0.5, -- 1739
		"Left", -- 1739
		0.8, -- 1739
		0.94, -- 1739
		0 -- 1739
	) -- 1739
	texts:put( -- 1740
		"xs", -- 1741
		reunion and "附注：兄妹并肩抵塔；怀铜针、手书一纸。" or (("附注：" .. NEEDLE_NOTE_LINES[1]) .. " —— ") .. NEEDLE_NOTE_LINES[2], -- 1742
		inX + 20, -- 1743
		row1Y - 28, -- 1744
		toColor(PALETTE.xuanInkSub), -- 1745
		0, -- 1746
		0.5, -- 1747
		"Left", -- 1748
		0.6, -- 1749
		0.88, -- 1750
		0 -- 1751
	) -- 1751
	uiInkDraw:drawSegment( -- 1753
		Vec2(inX + 16, row1Y - 48), -- 1753
		Vec2(inX + inW - 16, row1Y - 48), -- 1753
		0.65, -- 1753
		redSilkFaint -- 1753
	) -- 1753
	local blankY = row1Y - 80 -- 1756
	local pulse = 0.66 + 0.34 * math.sin(self.time * 2.2) -- 1757
	if reunion then -- 1757
		texts:put( -- 1759
			"sm", -- 1759
			"肆拾贰   周戍 · 兄妹同行 · 已入塔", -- 1759
			inX + 20, -- 1759
			blankY, -- 1759
			toColor(PALETTE.xuanInk), -- 1759
			0, -- 1759
			0.5, -- 1759
			"Left", -- 1759
			0.8, -- 1759
			0.94, -- 1759
			0 -- 1759
		) -- 1759
		texts:put( -- 1760
			"xs", -- 1760
			"附注：门内断后脱身，同抵北塔值夜室。", -- 1760
			inX + 20, -- 1760
			blankY - 26, -- 1760
			toColor(PALETTE.xuanInkSub), -- 1760
			0, -- 1760
			0.5, -- 1760
			"Left", -- 1760
			0.6, -- 1760
			0.86, -- 1760
			0 -- 1760
		) -- 1760
	else -- 1760
		texts:put( -- 1762
			"sm", -- 1762
			"肆拾贰", -- 1762
			inX + 20, -- 1762
			blankY, -- 1762
			toColor(PALETTE.rouge), -- 1762
			0, -- 1762
			0.5, -- 1762
			"Left", -- 1762
			1, -- 1762
			0.92, -- 1762
			0 -- 1762
		) -- 1762
		uiInkDraw:drawSegment( -- 1763
			Vec2(inX + 94, blankY - 7), -- 1763
			Vec2(inX + inW - 116, blankY - 7), -- 1763
			0.95, -- 1763
			toColor(PALETTE.xuanInkSub, 155 * pulse) -- 1763
		) -- 1763
		texts:put( -- 1764
			"xs", -- 1764
			"（空行留待）", -- 1764
			inX + inW - 104, -- 1764
			blankY, -- 1764
			toColor(PALETTE.xuanInkSub), -- 1764
			0, -- 1764
			0.5, -- 1764
			"Left", -- 1764
			1, -- 1764
			0.82 * pulse, -- 1764
			0 -- 1764
		) -- 1764
	end -- 1764
	if p.phase == "tower-end" then -- 1764
		local signY = inY + 46 -- 1769
		texts:put( -- 1770
			"banner", -- 1770
			"向西守望", -- 1770
			midX - 18, -- 1770
			signY, -- 1770
			toColor(PALETTE.xuanInk), -- 1770
			0.5, -- 1770
			0.5, -- 1770
			"Center", -- 1770
			6.5, -- 1770
			0.92, -- 1770
			0 -- 1770
		) -- 1770
		drawLoneSeal( -- 1771
			uiInkDraw, -- 1771
			art, -- 1771
			texts, -- 1771
			"reg_lone_seal", -- 1771
			midX + 86, -- 1771
			signY, -- 1771
			22, -- 1771
			42, -- 1771
			"守", -- 1771
			"望", -- 1771
			PALETTE.sealRed, -- 1771
			PALETTE.sealText, -- 1771
			0.92, -- 1771
			4 -- 1771
		) -- 1771
		drawSilkVeil( -- 1773
			uiDraw, -- 1773
			art, -- 1773
			"reg_hint_veil", -- 1773
			midX, -- 1773
			cy - 28, -- 1773
			390, -- 1773
			32, -- 1773
			PALETTE.inkWash, -- 1773
			0.72, -- 1773
			0 -- 1773
		) -- 1773
		local rawEndHint = assistHintsEnabled and (inputMode == "kbm" and "按 E / 左键继续     ·     Esc 暂歇" or "按 E 再次启程     ·     Esc 暂歇") or "Esc 暂歇" -- 1774
		local endHint = getActiveTarget():adaptHintSentence(rawEndHint, inputMode, gamepadLayout) -- 1777
		texts:put( -- 1778
			"xs", -- 1778
			endHint, -- 1778
			midX, -- 1778
			cy - 28, -- 1778
			toColor(PALETTE.textMid), -- 1778
			0.5, -- 1778
			0.5, -- 1778
			"Center", -- 1778
			1.6, -- 1778
			0.92, -- 1778
			0.08 -- 1778
		) -- 1778
	end -- 1778
end -- 1685
function NarrativeRenderer.prototype.drawAreaBanner(self, uiDraw, uiInkDraw, art, texts, roomKey, w, h) -- 1782
	local theme = themeOf(roomKey) -- 1791
	local t = self.bannerT / self.bannerMax -- 1792
	local alpha = 1 -- 1793
	if t > 0.82 then -- 1793
		alpha = (1 - t) / 0.18 -- 1795
	elseif t < 0.28 then -- 1795
		alpha = t / 0.28 -- 1797
	end -- 1797
	local cx = w * 0.5 -- 1799
	local cy = h * 0.77 -- 1800
	local spread = math.min(1, alpha * 1.15) -- 1801
	drawSilkVeil( -- 1804
		uiDraw, -- 1804
		art, -- 1804
		"banner_veil", -- 1804
		cx, -- 1804
		cy - 2, -- 1804
		480 * spread + 100, -- 1804
		92, -- 1804
		PALETTE.inkWash, -- 1804
		0.76 * alpha, -- 1804
		-1 -- 1804
	) -- 1804
	drawMistCurve( -- 1805
		art, -- 1805
		"banner_mist", -- 1805
		cx, -- 1805
		cy + 4, -- 1805
		460 * spread, -- 1805
		72, -- 1805
		theme.accent, -- 1805
		0.28 * alpha, -- 1805
		0 -- 1805
	) -- 1805
	drawHairline( -- 1806
		uiInkDraw, -- 1806
		art, -- 1806
		"banner_line", -- 1806
		cx, -- 1806
		cy - 16, -- 1806
		320 * spread, -- 1806
		PALETTE.silkLine, -- 1806
		0.64 * alpha, -- 1806
		false, -- 1806
		2 -- 1806
	) -- 1806
	local sep = " · " -- 1809
	local idx = (string.find(theme.titleZh, sep, nil, true) or 0) - 1 -- 1810
	local dotCol = roomKey == "gate" and PALETTE.rouge or PALETTE.silkLine -- 1811
	if theme.backdropKey ~= nil then -- 1811
		texts:put( -- 1813
			"lg", -- 1813
			theme.titleZh, -- 1813
			cx, -- 1813
			cy + 14, -- 1813
			toColor(PALETTE.textBright), -- 1813
			0.5, -- 1814
			0.5, -- 1814
			"Center", -- 1814
			1, -- 1814
			alpha, -- 1814
			0.1 -- 1814
		) -- 1814
	elseif idx > 0 then -- 1814
		local leftPart = __TS__StringSlice(theme.titleZh, 0, idx) -- 1816
		local rightPart = __TS__StringSlice(theme.titleZh, idx + #sep) -- 1817
		local lw = visualTextWidth(leftPart, 42) -- 1818
		local rw = visualTextWidth(rightPart, 42) -- 1819
		local dotGap = 28 -- 1820
		local totalW = lw + rw + dotGap -- 1821
		local leftEdge = cx - totalW * 0.5 -- 1822
		local dotX = leftEdge + lw + dotGap * 0.5 -- 1823
		texts:put( -- 1825
			"banner", -- 1825
			leftPart, -- 1825
			leftEdge, -- 1825
			cy + 14, -- 1825
			toColor(PALETTE.textBright), -- 1825
			0, -- 1825
			0.5, -- 1825
			"Left", -- 1825
			2, -- 1825
			alpha, -- 1825
			0.1 -- 1825
		) -- 1825
		drawBlossomDot( -- 1826
			uiInkDraw, -- 1826
			art, -- 1826
			"banner_mid_dot", -- 1826
			dotX, -- 1826
			cy + 12, -- 1826
			11, -- 1826
			dotCol, -- 1826
			0.92 * alpha, -- 1826
			4 -- 1826
		) -- 1826
		texts:put( -- 1827
			"banner", -- 1827
			rightPart, -- 1827
			dotX + dotGap * 0.5, -- 1827
			cy + 14, -- 1827
			toColor(PALETTE.textBright), -- 1827
			0, -- 1827
			0.5, -- 1827
			"Left", -- 1827
			2, -- 1827
			alpha, -- 1827
			0.1 -- 1827
		) -- 1827
	else -- 1827
		texts:put( -- 1829
			"banner", -- 1829
			theme.titleZh, -- 1829
			cx, -- 1829
			cy + 14, -- 1829
			toColor(PALETTE.textBright), -- 1829
			0.5, -- 1829
			0.5, -- 1829
			"Center", -- 1829
			3, -- 1829
			alpha, -- 1829
			0.1 -- 1829
		) -- 1829
	end -- 1829
	texts:put( -- 1831
		"xs", -- 1831
		(theme.actCode .. "  ·  ") .. theme.volumeTagZh, -- 1831
		cx, -- 1831
		cy - 34, -- 1831
		toColor(PALETTE.textMid), -- 1831
		0.5, -- 1831
		0.5, -- 1831
		"Center", -- 1831
		2.2, -- 1831
		0.82 * alpha, -- 1831
		0.08 -- 1831
	) -- 1831
end -- 1782
return ____exports -- 1782