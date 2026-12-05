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
	self.recentShotT = 0 -- 337
	self.lastStoryDialogCueKey = "" -- 339
	self.customWatermarkTitle = "" -- 342
	self.customWatermarkSub = "" -- 343
end -- 293
function NarrativeRenderer.prototype.showZoneWatermark(self, titleZh, subZh) -- 345
	if subZh == nil then -- 345
		subZh = "" -- 345
	end -- 345
	if titleZh == "" or titleZh == self.customWatermarkTitle then -- 346
		return -- 347
	end -- 347
	self.customWatermarkTitle = titleZh -- 349
	self.customWatermarkSub = subZh -- 350
	self.bannerT = 2.4 -- 351
	self.bannerMax = 2.4 -- 352
end -- 345
function NarrativeRenderer.prototype.isCombatHot(self, p) -- 355
	if self.recentShotT > 0 then -- 356
		return true -- 357
	end -- 357
	local i = 0 -- 359
	do -- 359
		i = 0 -- 360
		while i < #p.enemies do -- 360
			local e = p.enemies[i + 1] -- 361
			if e.alive and (e.warnT > 0 or e.swingT ~= nil and e.swingT > 0) then -- 362
				return true -- 363
			end -- 363
			i = i + 1 -- 360
		end -- 360
	end -- 360
	return false -- 366
end -- 355
function NarrativeRenderer.prototype.onEnterRoom(self, roomKey, preserveCarryOver) -- 369
	if preserveCarryOver == nil then -- 369
		preserveCarryOver = false -- 369
	end -- 369
	local canCarry = preserveCarryOver and self.activeLine ~= nil and self.activeLine.id ~= "D23" and self.activeLineT > 0.25 and self.activeLineElapsed > 0.12 and roomKey ~= "gate" and roomKey ~= "tower" and roomKey ~= "museum" and roomKey ~= "prologue" -- 370
	self.lastRoomKey = roomKey -- 379
	self.bannerT = self.bannerMax -- 380
	self.wipeT = 1 -- 381
	if canCarry and self.activeLine ~= nil then -- 382
		self.activeLineT = math.min(self.activeLineT, 2.2) -- 383
		self.isCarryOverLine = true -- 384
	else -- 384
		self.activeLine = nil -- 386
		self.activeLineT = 0 -- 387
		self.activeLineElapsed = 0 -- 388
		self.isCarryOverLine = false -- 389
	end -- 389
	self.queuedLines = {} -- 391
	self.triggeredBeats = {} -- 392
	self.lastS2BoardOpen = false -- 393
	self.lastC1LatchRaised = false -- 394
	self.lastCartDocked = false -- 395
	self.lastEscortCalming = false -- 396
	self.lastFlashSeen = "" -- 397
	self.gateHoldCleared = false -- 398
	self.lastGatepathCarry = false -- 399
	self.lastProloguePhase = "" -- 400
	self.notePeekT = 0 -- 401
	self.lastRenderMode = "none" -- 402
	self.muteCaption = "" -- 403
	self.muteCaptionT = 0 -- 404
	self.lastGuideText = "" -- 405
	self.guideChangeT = 0 -- 406
	self.lastActorRole = "" -- 407
	self.roleSwitchT = 0 -- 408
	self.recentShotT = 0 -- 409
	self.lastStoryDialogCueKey = "" -- 410
	self.storyDialogLine = nil -- 411
	self.customWatermarkTitle = "" -- 412
	self.customWatermarkSub = "" -- 413
	self.bannerMax = 2.4 -- 414
	self.bannerT = 2.4 -- 415
end -- 369
function NarrativeRenderer.prototype.setActiveLine(self, line) -- 418
	self.activeLine = line -- 419
	self.activeLineT = line ~= nil and line.duration or 0 -- 420
	self.activeLineElapsed = 0 -- 421
	self.isCarryOverLine = false -- 422
	if line ~= nil then -- 423
		self.activeLineSeq = self.activeLineSeq + 1 -- 424
	end -- 424
end -- 418
function NarrativeRenderer.prototype.getActiveDialogue(self) -- 429
	local line = self.storyDialogLine or self.activeLine -- 430
	return { -- 431
		id = line ~= nil and line.id or "", -- 432
		who = line ~= nil and line.who or "", -- 433
		text = line ~= nil and line.text or "", -- 434
		muteCaption = self.muteCaptionT > 0 and self.muteCaption or "", -- 435
		tier = line ~= nil and dialogueTierOf(line) or "", -- 436
		speaker = line ~= nil and speakerIdOf(line) or "" -- 437
	} -- 437
end -- 429
function NarrativeRenderer.prototype.getPresentationDebug(self) -- 442
	return { -- 443
		renderMode = self.lastRenderMode, -- 444
		bubbleX = self.lastBubbleX, -- 445
		bubbleY = self.lastBubbleY, -- 446
		notePeekT = self.notePeekT, -- 447
		isCarryOver = self.isCarryOverLine -- 448
	} -- 448
end -- 442
function NarrativeRenderer.prototype.triggerOnce(self, beatKey, lineIds, replaceCurrent) -- 452
	if replaceCurrent == nil then -- 452
		replaceCurrent = false -- 452
	end -- 452
	if self.triggeredBeats[beatKey] then -- 453
		return -- 454
	end -- 454
	self.triggeredBeats[beatKey] = true -- 456
	if replaceCurrent or self.isCarryOverLine then -- 457
		self:setActiveLine(nil) -- 458
		self.queuedLines = {} -- 459
	end -- 459
	local i = 0 -- 461
	do -- 461
		i = 0 -- 462
		while i < #lineIds do -- 462
			local d = dialogueById(lineIds[i + 1]) -- 463
			if d ~= nil then -- 464
				if self.activeLine == nil then -- 465
					self:setActiveLine(d) -- 466
				else -- 466
					local ____self_queuedLines_0 = self.queuedLines -- 468
					____self_queuedLines_0[#____self_queuedLines_0 + 1] = d -- 468
				end -- 468
			end -- 468
			i = i + 1 -- 462
		end -- 462
	end -- 462
end -- 452
function NarrativeRenderer.prototype.showMuteCaption(self, key, duration) -- 474
	if duration == nil then -- 474
		duration = 1.9 -- 474
	end -- 474
	local txt = MUTE_SFX_CAPTIONS[key] -- 475
	if txt ~= nil and txt ~= "" then -- 476
		self.muteCaption = txt -- 477
		self.muteCaptionT = duration -- 478
	end -- 478
end -- 474
function NarrativeRenderer.prototype.stepScriptedBeats(self, p, events, interactPressed) -- 482
	if interactPressed == nil then -- 482
		interactPressed = false -- 482
	end -- 482
	local key = p.room.key -- 483
	local ox = p.ox -- 484
	local px = p.player.x -- 485
	if events ~= nil then -- 488
		if events.knockPulse then -- 489
			self:showMuteCaption("knockTwo", 1.8) -- 490
		end -- 490
		if events.cartJustDocked then -- 492
			self:showMuteCaption("cartDock", 2) -- 493
		end -- 493
		if events.bottleLanded then -- 495
			local isBasin = (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 -- 496
			self:showMuteCaption(isBasin and "basinRing" or "brickClink", 2) -- 497
		end -- 497
		local ei = 0 -- 499
		do -- 499
			ei = 0 -- 500
			while ei < #events.rawEvents do -- 500
				local ev = events.rawEvents[ei + 1] -- 501
				if ev.name == "storyBeat" and ev.data.beat == "tower_door" then -- 502
					self:showMuteCaption("knockReply", 2) -- 503
				end -- 503
				ei = ei + 1 -- 500
			end -- 500
		end -- 500
	end -- 500
	if p.flash ~= "" and p.flash ~= self.lastFlashSeen then -- 507
		self.lastFlashSeen = p.flash -- 508
		if (string.find(p.flash, "枯枝", nil, true) or 0) - 1 >= 0 then -- 509
			self:showMuteCaption("twigSnap", 1.8) -- 510
		elseif (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 then -- 511
			self:showMuteCaption("basinRing", 1.8) -- 512
		elseif (string.find(p.flash, "砖", nil, true) or 0) - 1 >= 0 and key == "village" then -- 513
			self:showMuteCaption("brickClink", 1.8) -- 514
		end -- 514
	end -- 514
	local calmingNow = p.escort.state == "calming" -- 519
	if calmingNow and not self.lastEscortCalming then -- 520
		self:showMuteCaption("knockTwo", 2) -- 521
		self.triggeredBeats.calming_d04 = false -- 522
		self:triggerOnce("calming_d04", {"D04"}, true) -- 523
	end -- 523
	self.lastEscortCalming = calmingNow -- 525
	if key == "prologue" then -- 528
		if p.phase == "prologue-wake" then -- 529
			if p.introTick < 120 then -- 530
				self:triggerOnce("p0_wake_father", {"D30"}, true) -- 531
			else -- 531
				self:triggerOnce("p0_wake_mother", {"D31"}, true) -- 533
			end -- 533
		elseif p.phase == "prologue-shadow" then -- 535
			if p.introTick < 90 then -- 536
				self:triggerOnce("p0_shadow_call", {"D32"}, true) -- 537
			else -- 537
				self:triggerOnce("p0_shadow_raider", {"D33"}, true) -- 539
			end -- 539
		elseif p.phase == "prologue-escape" then -- 541
			self:triggerOnce("p0_shadow_raider", {"D33"}) -- 542
			self:triggerOnce("p0_escape_cry", {"D34"}) -- 543
		elseif p.phase == "prologue-hide" then -- 544
			self.queuedLines = {} -- 546
			if self.activeLine ~= nil and self.activeLine.id ~= "D34" then -- 547
				self:setActiveLine(nil) -- 548
			elseif self.activeLine ~= nil and self.activeLineT > 0.65 then -- 549
				self.activeLineT = 0.65 -- 550
			end -- 550
		elseif p.phase == "prologue-wait" then -- 552
			self:triggerOnce("p1_call", {"D35", "D36"}, true) -- 553
		elseif p.phase == "prologue-give" then -- 554
			self:triggerOnce("p2_give", {"D01", "D02", "D03"}, true) -- 556
		elseif p.phase == "prologue-follow" then -- 557
			if interactPressed and px >= ox + 420 and px <= ox + 560 and math.abs(p.player.y) < 20 then -- 559
				self:triggerOnce("p3_well", {"D21", "D22"}, true) -- 560
			end -- 560
			if interactPressed and px <= ox + 175 and math.abs(p.player.y) < 20 then -- 563
				self:triggerOnce("opt_pinwheel", {"OPT_PINWHEEL"}, true) -- 564
			end -- 564
		end -- 564
		return -- 567
	end -- 567
	if key == "s1-crossroad" then -- 570
		if px < ox + 260 then -- 571
			self:triggerOnce("s1_standoff", {"D23", "D24"}) -- 572
		elseif px >= ox + 380 and self.activeLine ~= nil and self.activeLine.id == "D23" then -- 573
			self:setActiveLine(nil) -- 575
			self.queuedLines = {} -- 576
		end -- 576
		if px >= ox + 920 then -- 578
			self:triggerOnce("s1_after_fight", {"D40", "D41"}) -- 579
		end -- 579
		return -- 581
	end -- 581
	if key == "s2-drygoods" then -- 584
		local boardOpen = false -- 585
		local bi = 0 -- 586
		do -- 586
			bi = 0 -- 587
			while bi < #p.boxes do -- 587
				if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then -- 588
					boardOpen = true -- 589
					break -- 590
				end -- 590
				bi = bi + 1 -- 587
			end -- 587
		end -- 587
		if not boardOpen and px >= ox + 290 and px <= ox + 520 then -- 593
			self:triggerOnce("s2_hint_board", {"D05"}) -- 594
		end -- 594
		if boardOpen and not self.lastS2BoardOpen then -- 596
			self:showMuteCaption("boardDrop", 2) -- 597
			self:triggerOnce("s2_board_drop", {"D42"}, true) -- 598
		end -- 598
		if boardOpen and interactPressed and px >= ox + 470 and px <= ox + 640 and math.abs(p.player.y) < 20 then -- 601
			self:triggerOnce("opt_shadowdisc", {"OPT_SHADOWDISC"}, true) -- 602
		end -- 602
		if interactPressed and px >= ox + 1280 and px <= ox + 1440 and math.abs(p.player.y) < 20 then -- 605
			self:triggerOnce("opt_needlebox", {"OPT_NEEDLEBOX"}, true) -- 606
		end -- 606
		self.lastS2BoardOpen = boardOpen -- 608
		return -- 609
	end -- 609
	if key == "s3-archway" then -- 612
		if px >= ox + 660 and p.partner.alive and math.abs(p.partner.x - px) <= 150 then -- 613
			self:triggerOnce("s3_rejoin", {"D06"}) -- 614
		end -- 614
		return -- 616
	end -- 616
	if key == "c1-yard" then -- 619
		if px >= ox + 220 and px <= ox + 640 then -- 620
			self:triggerOnce("c1_enter", {"C1A", "C1B"}) -- 621
		end -- 621
		local latchRaised = p.run.c1Latch == true -- 623
		if latchRaised and not self.lastC1LatchRaised then -- 624
			self:showMuteCaption("latchOpen", 2) -- 625
			self:triggerOnce("c1_latch", {"C1C"}, true) -- 626
		end -- 626
		self.lastC1LatchRaised = latchRaised -- 628
		return -- 629
	end -- 629
	if key == "c2-granary" then -- 632
		if not p.cartDocked and px >= ox + 260 then -- 633
			self:triggerOnce("c2_groove", {"D07", "D43"}) -- 634
		end -- 634
		if p.cartDocked and not self.lastCartDocked then -- 636
			self:showMuteCaption("latchOpen", 2) -- 637
			self:triggerOnce("c2_docked", {"D08"}, true) -- 638
		end -- 638
		self.lastCartDocked = p.cartDocked -- 640
		return -- 641
	end -- 641
	if key == "gate" then -- 644
		if p.phase == "gate-idle" then -- 645
			self.gateHoldCleared = false -- 646
			self:triggerOnce("g1_winch", {"D59", "D60"}) -- 648
		elseif p.phase == "gate-hold" then -- 649
			if not self.gateHoldCleared then -- 651
				self.gateHoldCleared = true -- 652
				self:setActiveLine(nil) -- 653
				self.queuedLines = {} -- 654
			end -- 654
			if p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp then -- 656
				self:triggerOnce("g2_wound", {"GATE_WOUND", "GATE_WOUND_XM", "GATE_WOUND_ZS"}, true) -- 657
			end -- 657
		elseif p.phase == "gate-send" then -- 659
			local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 661
			self:triggerOnce("g3_farewell", gateWounded and ({"D10", "GATE_SEND_CHILD_XM", "GATE_SEND_CHILD_ZS"}) or ({"D10", "D45"}), true) -- 662
		elseif p.phase == "gate-farewell" or p.phase == "gate-count" then -- 667
			if self.activeLine ~= nil then -- 669
				self:setActiveLine(nil) -- 670
				self.queuedLines = {} -- 671
			end -- 671
		elseif p.phase == "gate-wait" then -- 673
			self:triggerOnce("g4_reunion_call", {"D48", "D49"}, true) -- 674
		elseif p.phase == "gate-hand" then -- 675
			if self.activeLine ~= nil then -- 676
				self:setActiveLine(nil) -- 677
				self.queuedLines = {} -- 678
			end -- 678
		end -- 678
		return -- 681
	end -- 681
	if key == "gatepath" then -- 684
		self:triggerOnce("g06_north", {"G06A", "G06B"}) -- 685
		local carryingNow = p.phase == "gatepath-carry" or p.carryOn -- 686
		if carryingNow and not self.lastGatepathCarry then -- 687
			self:triggerOnce("g06_carry", {"G06C", "D51", "D52"}, true) -- 688
		end -- 688
		self.lastGatepathCarry = carryingNow -- 690
		return -- 691
	end -- 691
	if key == "escort1" then -- 695
		if px >= ox + 170 and px <= ox + 460 then -- 696
			self:triggerOnce("e1_start", {"E1A", "E1B"}) -- 697
		end -- 697
		return -- 699
	end -- 699
	if key == "escort2" then -- 702
		if px >= ox + 220 and px <= ox + 520 then -- 703
			self:triggerOnce("e2_granary", {"E2A", "E2B"}) -- 704
		end -- 704
		return -- 706
	end -- 706
	if key == "escort3" then -- 709
		if px >= ox + 440 and px <= ox + 710 then -- 710
			self:triggerOnce("e3_bench_rest", {"E3A", "E3B"}) -- 711
		end -- 711
		if events ~= nil and events.benchCrafted then -- 713
			local lineId = p.run.story.craftedWeapon == "lantern_gun" and "E3C_LANTERN" or "E3C" -- 714
			self:triggerOnce("e3_bench_crafted", {lineId}, true) -- 715
		end -- 715
		return -- 717
	end -- 717
	if key == "escort4" then -- 720
		if px >= ox + 190 and px <= ox + 460 then -- 721
			self:triggerOnce("e4_cliff", {"E4A", "E4B"}) -- 722
		end -- 722
		return -- 724
	end -- 724
	if key == "escort5" then -- 727
		if px >= ox + 180 and px <= ox + 420 then -- 728
			self:triggerOnce("e5_dawn", {"E5A", "E5B"}) -- 729
		end -- 729
		return -- 731
	end -- 731
	if key == "outside" then -- 734
		if not p.cartDocked and px >= ox + 170 and px <= ox + 280 then -- 736
			self:triggerOnce("o1_gate_silent", {"O1_GATE_SILENT"}) -- 737
		end -- 737
		local redClothBeat = events ~= nil and __TS__ArraySome( -- 739
			events.storyBeats, -- 739
			function(____, b) return b.beat == "red_cart_memory" end -- 739
		) -- 739
		if redClothBeat then -- 740
			self:triggerOnce("o2_red_cloth", {"O2_RED_CLOTH"}, true) -- 741
		end -- 741
		if px >= ox + 760 and px <= ox + 1020 then -- 743
			self:triggerOnce("o3_salt_wind", {"O3_WIND"}) -- 744
		end -- 744
		if interactPressed and px >= ox + 830 and px <= ox + 950 and math.abs(p.player.y) < 20 then -- 746
			self:triggerOnce("opt_shell", {"OPT_SHELL"}, true) -- 747
		end -- 747
		return -- 749
	end -- 749
	if key == "village" then -- 752
		if not p.passed and px >= ox + 170 and px <= ox + 420 then -- 754
			self:triggerOnce("v1_scav_motives", {"V1_SCAV"}) -- 755
		end -- 755
		if not p.passed and p.player.crouch and px >= ox + 296 and px <= ox + 420 then -- 758
			if not self.triggeredBeats.v2_undertable_fear then -- 759
				self:showMuteCaption("knockTwo", 1.8) -- 760
			end -- 760
			self:triggerOnce("v2_undertable_fear", {"V2_UNDERTABLE"}) -- 762
		end -- 762
		if p.passed and px >= ox + 550 and px <= ox + 690 then -- 765
			self:triggerOnce("v3_grate_ask", {"D27", "D28", "D29", "V3_DENIAL"}, true) -- 766
		end -- 766
		return -- 768
	end -- 768
	if key == "forest" then -- 771
		if px >= ox + 680 and px <= ox + 1080 then -- 773
			self:triggerOnce("f2_forest_lonely", {"F2_LONELY"}) -- 774
		end -- 774
		local waterBeat = events ~= nil and __TS__ArraySome( -- 777
			events.storyBeats, -- 777
			function(____, b) return b.beat == "water_lantern" end -- 777
		) -- 777
		if waterBeat or px >= ox + 1190 then -- 778
			self:triggerOnce("f4_creek_lamp", {"F4_CREEK"}) -- 779
		end -- 779
		if interactPressed and px >= ox + 300 and px <= ox + 400 and p.player.crouch then -- 781
			self:triggerOnce("opt_hollow", {"OPT_HOLLOW"}, true) -- 782
		end -- 782
		return -- 784
	end -- 784
	if key == "tower" then -- 787
		if p.phase == "tower-wait" and interactPressed and px >= ox + 300 and px <= ox + 385 then -- 789
			self:triggerOnce("opt_lantern", {"OPT_LANTERN"}, true) -- 790
		elseif p.phase == "tower-enter" then -- 791
			self:triggerOnce("t2_knock", {"D14", "D15"}, true) -- 793
		elseif p.phase == "tower-desk" then -- 794
			if p.storyRoute == "soldier" then -- 795
				self:triggerOnce("t3_soldier_talk", { -- 796
					"D53", -- 796
					"D54", -- 796
					"D16", -- 796
					"D17", -- 796
					"D63", -- 796
					"D64" -- 796
				}) -- 796
			else -- 796
				self:triggerOnce("t3_child_talk", {"D16", "D17", "D63", "D64"}) -- 799
			end -- 799
		elseif p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 then -- 801
			self:triggerOnce("t3_reunion_end", {"D55", "D56", "D65"}, true) -- 803
		end -- 803
	end -- 803
end -- 482
function NarrativeRenderer.prototype.speakerWorldX(self, p, line) -- 808
	local sp = speakerIdOf(line) -- 809
	if sp == "zhoushu" then -- 810
		if not p.childMode then -- 811
			return p.player.x -- 811
		end -- 811
		return p.partner.alive and p.partner.x or nil -- 812
	end -- 812
	if sp == "xiaoman" then -- 814
		if p.childMode then -- 815
			return p.player.x -- 815
		end -- 815
		if p.carryOn then -- 816
			return p.player.x -- 816
		end -- 816
		return p.partner.alive and p.partner.x or p.player.x -- 817
	end -- 817
	if sp == "raider" then -- 819
		local bestX -- 820
		local bestDist = 1000000000 -- 821
		local i = 0 -- 822
		do -- 822
			i = 0 -- 823
			while i < #p.enemies do -- 823
				local e = p.enemies[i + 1] -- 824
				if e.alive then -- 825
					local d = math.abs(e.x - p.player.x) -- 826
					if d < bestDist then -- 827
						bestDist = d -- 828
						bestX = e.x -- 829
					end -- 829
				end -- 829
				i = i + 1 -- 823
			end -- 823
		end -- 823
		return bestX -- 833
	end -- 833
	if sp == "scavenger" then -- 835
		return p.scavX > 0 and p.scavX or p.ox + 520 -- 836
	end -- 836
	if sp == "guard" then -- 838
		return p.ox + 600 -- 839
	end -- 839
	return nil -- 841
end -- 808
function NarrativeRenderer.prototype.update(self, dt, p, events, interactPressed, audio) -- 844
	if interactPressed == nil then -- 844
		interactPressed = false -- 844
	end -- 844
	self.time = self.time + dt -- 845
	if self.lastRoomKey ~= p.room.key then -- 846
		self:onEnterRoom(p.room.key) -- 847
	end -- 847
	if self.muteCaptionT > 0 then -- 849
		self.muteCaptionT = math.max(0, self.muteCaptionT - dt) -- 850
	end -- 850
	if events ~= nil and (events.shotFired or events.playerHit) then -- 852
		self.recentShotT = 1.6 -- 853
	elseif self.recentShotT > 0 then -- 854
		self.recentShotT = math.max(0, self.recentShotT - dt) -- 855
	end -- 855
	if p:isStoryDialogActive() then -- 859
		local curId = p:getCurrentStoryDialogId() -- 860
		local d = dialogueById(curId) -- 861
		self.storyDialogLine = d -- 862
		local cueTag = (((p.storyDialogKey .. "#") .. tostring(p.storyDialogIdx)) .. ":") .. curId -- 863
		if audio ~= nil and cueTag ~= self.lastStoryDialogCueKey then -- 864
			self.lastStoryDialogCueKey = cueTag -- 865
			if d ~= nil and d.voiced ~= true then -- 866
				audio:playDialogueCue( -- 867
					speakerIdOf(d), -- 867
					self:speakerWorldX(p, d), -- 867
					d.urgent == true -- 867
				) -- 867
			end -- 867
		end -- 867
		local target = 0.65 -- 870
		self.letterbox = self.letterbox + (target - self.letterbox) * math.min(1, dt * 5) -- 871
		if self.bannerT > 0 then -- 872
			self.bannerT = math.max(0, self.bannerT - dt) -- 873
		end -- 873
		if self.wipeT > 0 then -- 875
			self.wipeT = math.max(0, self.wipeT - dt * 2.4) -- 876
		end -- 876
		return -- 878
	end -- 878
	self.lastStoryDialogCueKey = "" -- 880
	self.storyDialogLine = nil -- 881
	if self.activeLine ~= nil then -- 883
		local holdBark = dialogueTierOf(self.activeLine) == "bark" and self.activeLine.urgent ~= true and self:isCombatHot(p) -- 884
		if not holdBark then -- 887
			self.activeLineElapsed = self.activeLineElapsed + dt -- 888
			self.activeLineT = self.activeLineT - dt -- 889
			if self.activeLineT <= 0 then -- 890
				local next = table.remove(self.queuedLines, 1) -- 891
				self:setActiveLine(next) -- 892
			end -- 892
		end -- 892
	end -- 892
	self:stepScriptedBeats(p, events, interactPressed) -- 896
	if audio ~= nil and self.activeLine ~= nil and self.activeLineSeq ~= self.lastCuedSeq then -- 899
		self.lastCuedSeq = self.activeLineSeq -- 900
		if self.activeLine.voiced ~= true then -- 901
			audio:playDialogueCue( -- 902
				speakerIdOf(self.activeLine), -- 903
				self:speakerWorldX(p, self.activeLine), -- 904
				self.activeLine.urgent == true -- 905
			) -- 905
		end -- 905
	end -- 905
	local wantCinema = p.room.key == "prologue" and p.phase == "prologue-give" or p.room.key == "gate" and (p.phase == "gate-farewell" or p.phase == "gate-count" or p.phase == "gate-wait" or p.phase == "gate-hand") or p.reloadOpen or (p.room.key == "tower" or p.room.key == "museum") and p.phase ~= "tower-wait" -- 910
	local target = wantCinema and 1 or 0 -- 915
	self.letterbox = self.letterbox + (target - self.letterbox) * math.min(1, dt * 4.5) -- 916
	if p.room.key == "tower" and p.phase ~= "tower-wait" then -- 919
		self.bannerT = 0 -- 920
	end -- 920
	if p.room.key == "prologue" then -- 922
		if self.lastProloguePhase == "prologue-give" and p.phase == "prologue-follow" then -- 923
			self.notePeekT = 2.8 -- 925
		end -- 925
		self.lastProloguePhase = p.phase -- 927
	end -- 927
	if self.notePeekT > 0 then -- 929
		self.notePeekT = math.max(0, self.notePeekT - dt) -- 930
	end -- 930
	if self.bannerT > 0 then -- 932
		self.bannerT = math.max(0, self.bannerT - dt) -- 933
	end -- 933
	if self.wipeT > 0 then -- 935
		self.wipeT = math.max(0, self.wipeT - dt * 2.4) -- 936
	end -- 936
	if self.guideChangeT > 0 then -- 938
		self.guideChangeT = math.max(0, self.guideChangeT - dt) -- 939
	end -- 939
	if self.roleSwitchT > 0 then -- 941
		self.roleSwitchT = math.max(0, self.roleSwitchT - dt) -- 942
	end -- 942
end -- 844
function NarrativeRenderer.prototype.draw(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, cam, uiScale, worldPromptActive, in3D, hasRouteTrackTop, precomputedGuide) -- 946
	if assistHintsEnabled == nil then -- 955
		assistHintsEnabled = true -- 955
	end -- 955
	if inputMode == nil then -- 956
		inputMode = "kbm" -- 956
	end -- 956
	if gamepadLayout == nil then -- 957
		gamepadLayout = "xbox" -- 957
	end -- 957
	if safe == nil then -- 958
		safe = ZERO_SAFE_INSETS -- 958
	end -- 958
	if uiScale == nil then -- 960
		uiScale = 1 -- 960
	end -- 960
	if worldPromptActive == nil then -- 961
		worldPromptActive = false -- 961
	end -- 961
	if in3D == nil then -- 962
		in3D = false -- 962
	end -- 962
	if hasRouteTrackTop == nil then -- 963
		hasRouteTrackTop = false -- 963
	end -- 963
	if self.letterbox > 0.01 then -- 967
		local barH = math.floor(70 * self.letterbox + 0.5) -- 968
		uiDraw:drawRect( -- 969
			Rect(0, h - barH, w, barH), -- 969
			Color(8, 10, 16, 242) -- 969
		) -- 969
		uiDraw:drawRect( -- 970
			Rect(0, 0, w, barH), -- 970
			Color(8, 10, 16, 242) -- 970
		) -- 970
		uiInkDraw:drawSegment( -- 971
			Vec2(0, h - barH), -- 971
			Vec2(w, h - barH), -- 971
			0.7, -- 971
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 971
		) -- 971
		uiInkDraw:drawSegment( -- 972
			Vec2(0, barH), -- 972
			Vec2(w, barH), -- 972
			0.7, -- 972
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 972
		) -- 972
	end -- 972
	if not in3D and p.room.key == "gate" and p.phase == "gate-count" then -- 976
		self:drawGateCountOverlay( -- 977
			uiDraw, -- 977
			uiInkDraw, -- 977
			art, -- 977
			texts, -- 977
			p, -- 977
			w, -- 977
			h -- 977
		) -- 977
	end -- 977
	local showRegistry = not in3D and p.room.key == "tower" and (p.phase == "tower-end" or p.phase == "tower-given" and p.phaseTick >= 120) -- 981
	if showRegistry then -- 982
		self:drawTowerRegistryCard( -- 983
			uiDraw, -- 983
			uiInkDraw, -- 983
			uiGlow, -- 983
			art, -- 983
			texts, -- 983
			p, -- 983
			w, -- 983
			h, -- 983
			assistHintsEnabled, -- 983
			inputMode, -- 983
			gamepadLayout -- 983
		) -- 983
	end -- 983
	if not p.paused and not showRegistry then -- 987
		if p:isStoryDialogActive() then -- 988
			self:drawInteractiveStoryDialog( -- 989
				uiDraw, -- 989
				uiInkDraw, -- 989
				uiGlow, -- 989
				art, -- 989
				texts, -- 989
				p, -- 989
				w, -- 989
				h, -- 989
				inputMode, -- 989
				gamepadLayout, -- 989
				safe -- 989
			) -- 989
		else -- 989
			if cam ~= nil and self.letterbox < 0.35 then -- 991
				self:drawDiscoveryMarkers( -- 992
					uiDraw, -- 992
					uiInkDraw, -- 992
					uiGlow, -- 992
					art, -- 992
					texts, -- 992
					p, -- 992
					cam, -- 992
					uiScale, -- 992
					assistHintsEnabled, -- 992
					inputMode, -- 992
					gamepadLayout, -- 992
					w, -- 992
					h, -- 992
					safe -- 992
				) -- 992
			end -- 992
			self:drawGuidanceStrip( -- 994
				uiDraw, -- 994
				uiInkDraw, -- 994
				uiGlow, -- 994
				art, -- 994
				texts, -- 994
				p, -- 994
				w, -- 994
				h, -- 994
				assistHintsEnabled, -- 994
				inputMode, -- 994
				gamepadLayout, -- 994
				safe, -- 994
				hasRouteTrackTop, -- 994
				precomputedGuide -- 994
			) -- 994
			self:drawDialogueStrip( -- 995
				uiDraw, -- 995
				uiInkDraw, -- 995
				uiGlow, -- 995
				art, -- 995
				texts, -- 995
				p, -- 995
				w, -- 995
				h, -- 995
				inputMode, -- 995
				safe, -- 995
				cam, -- 995
				uiScale, -- 995
				worldPromptActive -- 995
			) -- 995
			if self.notePeekT > 0 and (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-follow" then -- 996
				self:drawNeedleNotePeek( -- 997
					uiDraw, -- 997
					uiInkDraw, -- 997
					art, -- 997
					texts, -- 997
					w, -- 997
					h, -- 997
					safe -- 997
				) -- 997
			end -- 997
		end -- 997
	end -- 997
	if self.bannerT > 0 and not p.paused and not p:isStoryDialogActive() then -- 1003
		self:drawAreaBanner( -- 1004
			uiDraw, -- 1004
			uiInkDraw, -- 1004
			art, -- 1004
			texts, -- 1004
			p.room.key, -- 1004
			w, -- 1004
			h, -- 1004
			safe -- 1004
		) -- 1004
	end -- 1004
	if self.wipeT > 0.01 then -- 1008
		local k = math.min(1, self.wipeT * (in3D and 0.95 or 1.15)) -- 1009
		local a = math.floor((in3D and 196 or 255) * k * k + 0.5) -- 1010
		uiDraw:drawRect( -- 1011
			Rect(0, 0, w, h), -- 1011
			Color(9, 11, 17, a) -- 1011
		) -- 1011
		if not in3D then -- 1012
			art:tryPlace( -- 1013
				"ink_petal_mist", -- 1013
				"wipe_mist", -- 1013
				w * 0.5, -- 1013
				h * 0.5, -- 1013
				w * 0.65, -- 1013
				h * 0.65, -- 1013
				{ -- 1013
					color = toColor(PALETTE.inkMist), -- 1014
					opacity = 0.2 * self.wipeT, -- 1014
					layer = 5 -- 1014
				} -- 1014
			) -- 1014
		end -- 1014
	end -- 1014
end -- 946
function NarrativeRenderer.prototype.drawCutsceneDialogue(self, uiDraw, uiInkDraw, art, texts, p, w, h, safe, uiGlow) -- 1025
	if safe == nil then -- 1033
		safe = ZERO_SAFE_INSETS -- 1033
	end -- 1033
	if p.paused then -- 1036
		return -- 1037
	end -- 1037
	local key = p.room.key -- 1039
	local allowDialogue = key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide" and self.activeLine ~= nil and self.activeLine.id == "D34" or p.phase == "prologue-give") or key == "gate" and p.phase == "gate-wait" or key == "tower" and p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 -- 1040
	local cx = w * 0.5 -- 1050
	local cy = (key == "gate" and p.phase == "gate-wait" and 78 or 54) + safe.bottom * 0.5 -- 1051
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 1053
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 1054
		local capY = cy + 52 -- 1055
		drawSilkVeil( -- 1056
			uiDraw, -- 1056
			art, -- 1056
			"cut_mute_veil", -- 1056
			cx, -- 1056
			capY, -- 1056
			172, -- 1056
			26, -- 1056
			PALETTE.inkWarm, -- 1056
			0.76 * capAlpha, -- 1056
			0 -- 1056
		) -- 1056
		texts:put( -- 1057
			"xs", -- 1057
			self.muteCaption, -- 1057
			cx, -- 1057
			capY, -- 1057
			toColor(PALETTE.amberCore), -- 1057
			0.5, -- 1057
			0.5, -- 1057
			"Center", -- 1057
			1.4, -- 1057
			0.94 * capAlpha, -- 1057
			0.08 -- 1057
		) -- 1057
	end -- 1057
	if not allowDialogue or self.activeLine == nil then -- 1060
		return -- 1061
	end -- 1061
	self.lastRenderMode = "cinematic" -- 1063
	local sp = speakerIdOf(self.activeLine) -- 1064
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1065
	____exports.drawCinematicDialoguePanel( -- 1066
		uiDraw, -- 1066
		uiInkDraw, -- 1066
		uiGlow, -- 1066
		art, -- 1066
		texts, -- 1066
		{ -- 1066
			speaker = sp, -- 1067
			who = self.activeLine.who, -- 1068
			text = self.activeLine.text, -- 1069
			urgent = self.activeLine.urgent == true, -- 1070
			alpha = fadeOut, -- 1071
			elapsed = self.activeLineElapsed, -- 1072
			cx = cx, -- 1073
			cy = cy, -- 1074
			maxW = w - 56 - safe.left - safe.right, -- 1075
			slotPrefix = "cut_dlg", -- 1076
			pulsePhase = self.time -- 1077
		} -- 1077
	) -- 1077
end -- 1025
function NarrativeRenderer.prototype.isCombatNoiseFlash(self, fl) -- 1082
	return fl == "命中" or fl == "打空" or fl == "翻滚" or fl == "翻滚结束" or (string.find(fl, "敌兵出现", nil, true) or 0) - 1 == 0 or (string.find(fl, "盾面挡下", nil, true) or 0) - 1 == 0 -- 1083
end -- 1082
function NarrativeRenderer.prototype.isKeyHintSegment(self, seg) -- 1091
	return (string.find(seg, "按 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "点 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Shift", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Ctrl", nil, true) or 0) - 1 >= 0 or (string.find(seg, "A/D", nil, true) or 0) - 1 >= 0 or (string.find(seg, "限时", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 再玩", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拉开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 敲", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 递", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 送", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 交", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拿", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 选", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 1", nil, true) or 0) - 1 >= 0 -- 1092
end -- 1091
function NarrativeRenderer.prototype.stripKeyHintClause(self, fl) -- 1114
	if not self:isKeyHintSegment(fl) then -- 1115
		return fl -- 1116
	end -- 1116
	local parts = __TS__StringSplit(fl, " · ") -- 1118
	if #parts <= 1 then -- 1119
		return "" -- 1120
	end -- 1120
	local kept = {} -- 1122
	local i = 0 -- 1123
	do -- 1123
		i = 0 -- 1124
		while i < #parts do -- 1124
			local seg = __TS__StringTrim(parts[i + 1]) -- 1125
			if seg ~= "" and not self:isKeyHintSegment(seg) then -- 1126
				kept[#kept + 1] = seg -- 1127
			end -- 1127
			i = i + 1 -- 1124
		end -- 1124
	end -- 1124
	return table.concat(kept, " · ") -- 1130
end -- 1114
function NarrativeRenderer.prototype.splitInlineKeySegments(self, text) -- 1133
	local out = {} -- 1134
	local cursor = 0 -- 1135
	while cursor < #text do -- 1136
		local lb = (string.find( -- 1137
			text, -- 1137
			"[", -- 1137
			math.max(cursor + 1, 1), -- 1137
			true -- 1137
		) or 0) - 1 -- 1137
		if lb < 0 then -- 1138
			out[#out + 1] = { -- 1139
				isKey = false, -- 1139
				value = __TS__StringSlice(text, cursor) -- 1139
			} -- 1139
			break -- 1140
		end -- 1140
		local rb = (string.find( -- 1142
			text, -- 1142
			"]", -- 1142
			math.max(lb + 1 + 1, 1), -- 1142
			true -- 1142
		) or 0) - 1 -- 1142
		if rb < 0 or rb - lb - 1 <= 0 or rb - lb - 1 > 16 then -- 1143
			out[#out + 1] = { -- 1144
				isKey = false, -- 1144
				value = __TS__StringSlice(text, cursor) -- 1144
			} -- 1144
			break -- 1145
		end -- 1145
		if lb > cursor then -- 1147
			out[#out + 1] = { -- 1148
				isKey = false, -- 1148
				value = __TS__StringSlice(text, cursor, lb) -- 1148
			} -- 1148
		end -- 1148
		out[#out + 1] = { -- 1150
			isKey = true, -- 1150
			value = __TS__StringSlice(text, lb + 1, rb) -- 1150
		} -- 1150
		cursor = rb + 1 -- 1151
	end -- 1151
	return out -- 1153
end -- 1133
function NarrativeRenderer.prototype.measureInlineSegments(self, segs, fontSize) -- 1156
	local total = 0 -- 1157
	local i = 0 -- 1158
	do -- 1158
		i = 0 -- 1159
		while i < #segs do -- 1159
			local seg = segs[i + 1] -- 1160
			if seg.isKey then -- 1161
				total = total + (math.max( -- 1162
					24, -- 1162
					visualTextWidth(seg.value, 14) + 14 -- 1162
				) + 6) -- 1162
			else -- 1162
				total = total + visualTextWidth(seg.value, fontSize) -- 1164
			end -- 1164
			i = i + 1 -- 1159
		end -- 1159
	end -- 1159
	return total -- 1167
end -- 1156
function NarrativeRenderer.prototype.drawInlineSegments(self, uiInkDraw, texts, segs, startX, cy, bucket, fontSize, accent, textCol, alpha, urgent) -- 1170
	local x = startX -- 1183
	local i = 0 -- 1184
	do -- 1184
		i = 0 -- 1185
		while i < #segs do -- 1185
			local seg = segs[i + 1] -- 1186
			if seg.isKey then -- 1187
				local kw = math.max( -- 1188
					24, -- 1188
					visualTextWidth(seg.value, 14) + 14 -- 1188
				) -- 1188
				drawSilkKeycap( -- 1189
					uiInkDraw, -- 1189
					texts, -- 1189
					x + 3, -- 1189
					cy - 10, -- 1189
					kw, -- 1189
					20, -- 1189
					seg.value, -- 1189
					accent, -- 1189
					alpha, -- 1189
					urgent -- 1189
				) -- 1189
				x = x + (kw + 6) -- 1190
			elseif seg.value ~= "" then -- 1191
				texts:put( -- 1192
					bucket, -- 1192
					seg.value, -- 1192
					x, -- 1192
					cy, -- 1192
					toColor(textCol), -- 1192
					0, -- 1192
					0.5, -- 1192
					"Left", -- 1192
					0.4, -- 1192
					0.98 * alpha, -- 1192
					0.12 -- 1192
				) -- 1192
				x = x + visualTextWidth(seg.value, fontSize) -- 1193
			end -- 1193
			i = i + 1 -- 1185
		end -- 1185
	end -- 1185
end -- 1170
function NarrativeRenderer.prototype.drawPrologueEscapeGuide(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe, guide) -- 1199
	self:drawGuidanceStrip( -- 1213
		uiDraw, -- 1213
		uiInkDraw, -- 1213
		uiGlow, -- 1213
		art, -- 1213
		texts, -- 1213
		p, -- 1213
		w, -- 1213
		h, -- 1213
		true, -- 1213
		inputMode, -- 1213
		gamepadLayout, -- 1213
		safe, -- 1213
		false, -- 1213
		guide, -- 1213
		true -- 1213
	) -- 1213
end -- 1199
function NarrativeRenderer.prototype.drawGuidanceStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, hasRouteTrackTop, precomputedGuide, ignoreLetterbox) -- 1223
	if hasRouteTrackTop == nil then -- 1236
		hasRouteTrackTop = false -- 1236
	end -- 1236
	if ignoreLetterbox == nil then -- 1238
		ignoreLetterbox = false -- 1238
	end -- 1238
	if not ignoreLetterbox and self.letterbox > 0.45 then -- 1240
		return -- 1241
	end -- 1241
	if p.craftBench.active or p.reloadOpen and p.room.key ~= "tutorial" then -- 1243
		return -- 1244
	end -- 1244
	local guide = self:resolveGuideWithFlash(p, assistHintsEnabled, precomputedGuide) -- 1246
	if guide.headline == "" then -- 1247
		return -- 1248
	end -- 1248
	local text = assistHintsEnabled and getActiveTarget():adaptHintSentence(guide.headline, inputMode, gamepadLayout) or guide.headline -- 1250
	local hasGateTopHud = p.room.key == "gate" and (p.phase == "gate-idle" or p.phase == "gate-hold" or p.phase == "gate-wait" or p.phase == "gate-hand") -- 1254
	local hasTalentTopHud = #p:getStoryTalentOffers() > 0 and not p.craftBench.active and not p.reloadOpen -- 1255
	if hasTalentTopHud and not guide.urgent then -- 1256
		return -- 1257
	end -- 1257
	local cx = w * 0.5 -- 1260
	local topOffset = hasGateTopHud and 114 or (hasRouteTrackTop and 74 or 46) -- 1261
	local alpha = self.bannerT > 1.8 and not guide.urgent and 0.58 or 0.96 -- 1262
	if not assistHintsEnabled then -- 1265
		local cy = h - topOffset - safe.top -- 1266
		local hasCue = guide.cue ~= "" -- 1267
		local textW = visualTextWidth(text, 15) -- 1268
		local contentW = textW + (hasCue and 36 or 0) -- 1269
		local stripW = math.min( -- 1270
			w - 360 - safe.left - safe.right, -- 1270
			math.max(240, contentW + 76) -- 1270
		) -- 1270
		drawSilkVeil( -- 1271
			uiDraw, -- 1271
			art, -- 1271
			"guide_top_veil", -- 1271
			cx, -- 1271
			cy, -- 1271
			stripW, -- 1271
			30, -- 1271
			guide.urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 1271
			0.68 * alpha, -- 1271
			-1 -- 1271
		) -- 1271
		drawHairline( -- 1272
			uiInkDraw, -- 1272
			art, -- 1272
			"guide_top_line", -- 1272
			cx, -- 1272
			cy + 13, -- 1272
			stripW * 0.56, -- 1272
			guide.urgent and PALETTE.rouge or PALETTE.silkDim, -- 1272
			(guide.urgent and 0.64 or 0.34) * alpha, -- 1272
			false, -- 1272
			2 -- 1272
		) -- 1272
		if hasCue then -- 1273
			local startX = cx - contentW * 0.5 -- 1274
			local cueCol = guide.urgent and PALETTE.rouge or (p.childMode and PALETTE.amber or PALETTE.cyan) -- 1275
			drawBlossomDot( -- 1276
				uiInkDraw, -- 1276
				art, -- 1276
				"guide_cue_dot", -- 1276
				startX + 4, -- 1276
				cy, -- 1276
				8, -- 1276
				cueCol, -- 1276
				0.88 * alpha, -- 1276
				4 -- 1276
			) -- 1276
			texts:put( -- 1277
				"xs", -- 1277
				guide.cue, -- 1277
				startX + 18, -- 1277
				cy, -- 1277
				toColor(guide.urgent and PALETTE.crimsonCore or cueCol), -- 1277
				0.5, -- 1277
				0.5, -- 1277
				"Center", -- 1277
				0, -- 1277
				0.94 * alpha, -- 1277
				0.08 -- 1277
			) -- 1277
			uiInkDraw:drawSegment( -- 1278
				Vec2(startX + 29, cy - 6), -- 1278
				Vec2(startX + 29, cy + 6), -- 1278
				0.65, -- 1278
				toColor(PALETTE.silkDim, 95 * alpha) -- 1278
			) -- 1278
			texts:put( -- 1279
				"xs", -- 1279
				text, -- 1279
				startX + 36, -- 1279
				cy, -- 1279
				toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1279
				0, -- 1279
				0.5, -- 1279
				"Left", -- 1279
				0.6, -- 1279
				0.94 * alpha, -- 1279
				0.08 -- 1279
			) -- 1279
		else -- 1279
			texts:put( -- 1281
				"xs", -- 1281
				text, -- 1281
				cx, -- 1281
				cy, -- 1281
				toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1281
				0.5, -- 1281
				0.5, -- 1281
				"Center", -- 1281
				0.6, -- 1281
				0.92 * alpha, -- 1281
				0.08 -- 1281
			) -- 1281
		end -- 1281
		return -- 1283
	end -- 1283
	if text ~= self.lastGuideText then -- 1287
		if self.lastGuideText ~= "" then -- 1288
			self.guideChangeT = 0.45 -- 1289
		end -- 1289
		self.lastGuideText = text -- 1291
	end -- 1291
	if self.lastActorRole ~= "" and self.lastActorRole ~= guide.actorRole then -- 1293
		self.roleSwitchT = 1.4 -- 1294
	end -- 1294
	self.lastActorRole = guide.actorRole -- 1296
	local changePop = self.guideChangeT > 0 and math.sin(self.guideChangeT / 0.45 * math.pi) or 0 -- 1298
	local cy = h - topOffset - safe.top - changePop * 3.5 -- 1299
	local isChild = guide.actorRole == "xiaoman" -- 1301
	local roleLabel = isChild and "满 · 小满" or "戍 · 周戍" -- 1302
	local roleAccent = isChild and PALETTE.amber or PALETTE.cyan -- 1303
	local cardAccent = guide.urgent and PALETTE.rouge or roleAccent -- 1304
	local roleW = 84 -- 1305
	local cueW = guide.cue ~= "" and 30 or 0 -- 1306
	local hasSteps = guide.stepProgress ~= nil and guide.stepProgress.total > 1 -- 1307
	local stepCount = hasSteps and math.min(6, guide.stepProgress.total) or 0 -- 1308
	local stepW = hasSteps and stepCount * 12 + 38 or 0 -- 1309
	local maxCardW = math.max(360, w - 410 - safe.left - safe.right) -- 1311
	local segs = self:splitInlineKeySegments(text) -- 1312
	local bucket = "sm" -- 1313
	local fontSize = 18 -- 1314
	local textW = self:measureInlineSegments(segs, fontSize) -- 1315
	local chromeW = 16 + roleW + 10 + cueW + (hasSteps and stepW + 14 or 0) + 18 -- 1316
	if chromeW + textW > maxCardW then -- 1317
		bucket = "xs" -- 1318
		fontSize = 15 -- 1319
		textW = self:measureInlineSegments(segs, fontSize) -- 1320
	end -- 1320
	local cardW = math.min( -- 1322
		maxCardW, -- 1322
		math.max(310, chromeW + textW) -- 1322
	) -- 1322
	local cardH = 40 -- 1323
	local leftX = cx - cardW * 0.5 -- 1324
	local botY = cy - cardH * 0.5 -- 1325
	local fillCol = guide.urgent and Color( -- 1328
		36, -- 1329
		16, -- 1329
		20, -- 1329
		math.floor(234 * alpha + 0.5) -- 1329
	) or Color( -- 1330
		12, -- 1330
		16, -- 1330
		24, -- 1330
		math.floor(226 * alpha + 0.5) -- 1330
	) -- 1330
	local borderCol = toColor(cardAccent, (guide.urgent and 215 or 155) * alpha) -- 1331
	uiDraw:drawRect( -- 1332
		Rect(leftX, botY, cardW, cardH), -- 1332
		fillCol, -- 1332
		1, -- 1332
		borderCol -- 1332
	) -- 1332
	uiInkDraw:drawSegment( -- 1333
		Vec2(leftX + 6, botY + cardH - 1), -- 1333
		Vec2(leftX + cardW - 6, botY + cardH - 1), -- 1333
		0.9, -- 1333
		toColor(PALETTE.moonPale, 70 * alpha) -- 1333
	) -- 1333
	uiDraw:drawRect( -- 1336
		Rect(leftX, botY, 3.5, cardH), -- 1336
		toColor(cardAccent, 242 * alpha) -- 1336
	) -- 1336
	if changePop > 0.02 then -- 1337
		fillRadialGlow( -- 1338
			uiGlow, -- 1338
			leftX + 24, -- 1338
			cy, -- 1338
			56, -- 1338
			24, -- 1338
			toColor(cardAccent, 115 * changePop * alpha), -- 1338
			Color(cardAccent.r, cardAccent.g, cardAccent.b, 0), -- 1338
			12 -- 1338
		) -- 1338
	end -- 1338
	local cursorX = leftX + 12 -- 1342
	local switchPulse = self.roleSwitchT > 0 and 0.5 + 0.5 * math.sin(self.time * 10.5) or 0 -- 1343
	local roleBoxH = 24 -- 1344
	local roleBoxY = cy - roleBoxH * 0.5 -- 1345
	local roleBg = self.roleSwitchT > 0 and toColor(roleAccent, (92 + 68 * switchPulse) * alpha) or Color( -- 1346
		20, -- 1348
		26, -- 1348
		36, -- 1348
		math.floor(218 * alpha + 0.5) -- 1348
	) -- 1348
	uiDraw:drawRect( -- 1349
		Rect(cursorX, roleBoxY, roleW, roleBoxH), -- 1349
		roleBg, -- 1349
		self.roleSwitchT > 0 and 1.5 or 0.9, -- 1349
		toColor(roleAccent, (self.roleSwitchT > 0 and 250 or 195) * alpha) -- 1349
	) -- 1349
	if self.roleSwitchT > 0 then -- 1350
		fillRadialGlow( -- 1351
			uiGlow, -- 1351
			cursorX + roleW * 0.5, -- 1351
			cy, -- 1351
			52, -- 1351
			22, -- 1351
			toColor(roleAccent, 95 * switchPulse * alpha), -- 1351
			Color(roleAccent.r, roleAccent.g, roleAccent.b, 0), -- 1351
			12 -- 1351
		) -- 1351
	end -- 1351
	texts:put( -- 1353
		"xs", -- 1353
		roleLabel, -- 1353
		cursorX + roleW * 0.5, -- 1353
		cy, -- 1353
		toColor(isChild and PALETTE.amberCore or PALETTE.cyanCore), -- 1353
		0.5, -- 1353
		0.5, -- 1353
		"Center", -- 1353
		0.6, -- 1353
		0.98 * alpha, -- 1353
		0.08 -- 1353
	) -- 1353
	cursorX = cursorX + (roleW + 10) -- 1354
	if guide.cue ~= "" then -- 1357
		drawDiamond( -- 1358
			uiInkDraw, -- 1358
			cursorX + 9, -- 1358
			cy, -- 1358
			9.5, -- 1358
			9.5, -- 1358
			Color( -- 1358
				16, -- 1358
				20, -- 1358
				30, -- 1358
				math.floor(215 * alpha + 0.5) -- 1358
			), -- 1358
			1, -- 1358
			toColor(cardAccent, 210 * alpha) -- 1358
		) -- 1358
		texts:put( -- 1359
			"xs", -- 1359
			guide.cue, -- 1359
			cursorX + 9, -- 1359
			cy, -- 1359
			toColor(guide.urgent and PALETTE.crimsonCore or cardAccent), -- 1359
			0.5, -- 1359
			0.5, -- 1359
			"Center", -- 1359
			0, -- 1359
			0.98 * alpha, -- 1359
			0.08 -- 1359
		) -- 1359
		cursorX = cursorX + cueW -- 1360
	end -- 1360
	local textCol = guide.urgent and PALETTE.crimsonCore or PALETTE.textBright -- 1364
	self:drawInlineSegments( -- 1365
		uiInkDraw, -- 1365
		texts, -- 1365
		segs, -- 1365
		cursorX, -- 1365
		cy, -- 1365
		bucket, -- 1365
		fontSize, -- 1365
		cardAccent, -- 1365
		textCol, -- 1365
		alpha, -- 1365
		guide.urgent -- 1365
	) -- 1365
	if hasSteps and guide.stepProgress ~= nil then -- 1368
		local sp = guide.stepProgress -- 1369
		local rightEnd = leftX + cardW - 12 -- 1370
		local stepStr = (tostring(sp.current) .. "/") .. tostring(sp.total) -- 1371
		texts:put( -- 1372
			"xs", -- 1372
			stepStr, -- 1372
			rightEnd, -- 1372
			cy, -- 1372
			toColor(cardAccent), -- 1372
			1, -- 1372
			0.5, -- 1372
			"Right", -- 1372
			0.4, -- 1372
			0.92 * alpha, -- 1372
			0.08 -- 1372
		) -- 1372
		local dotsRight = rightEnd - 28 -- 1373
		local k = 0 -- 1374
		do -- 1374
			k = 0 -- 1375
			while k < stepCount do -- 1375
				local dx = dotsRight - (stepCount - 1 - k) * 12 -- 1376
				local filled = k < sp.current -- 1377
				local current = k == sp.current - 1 -- 1378
				if filled then -- 1379
					drawDiamond( -- 1380
						uiInkDraw, -- 1380
						dx, -- 1380
						cy, -- 1380
						current and 4.2 or 3.4, -- 1380
						current and 4.2 or 3.4, -- 1380
						toColor(cardAccent, 240 * alpha) -- 1380
					) -- 1380
				else -- 1380
					drawDiamond( -- 1382
						uiInkDraw, -- 1382
						dx, -- 1382
						cy, -- 1382
						3.2, -- 1382
						3.2, -- 1382
						Color(0, 0, 0, 0), -- 1382
						0.9, -- 1382
						toColor(PALETTE.silkDim, 145 * alpha) -- 1382
					) -- 1382
				end -- 1382
				k = k + 1 -- 1375
			end -- 1375
		end -- 1375
	end -- 1375
end -- 1223
function NarrativeRenderer.prototype.resolveSpeakerAnchor(self, p, sp) -- 1389
	if sp == "zhoushu" then -- 1390
		if not p.childMode then -- 1391
			return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1392
		end -- 1392
		if p.partner.alive then -- 1394
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 24, depth = p.partner.depth} -- 1395
		end -- 1395
		return nil -- 1397
	end -- 1397
	if sp == "xiaoman" then -- 1399
		if p.childMode then -- 1400
			return {x = p.player.x, y = p.player.y + p.player.h + 22, depth = p.player.depth} -- 1401
		end -- 1401
		if p.carryOn then -- 1403
			return {x = p.player.x - p.player.facing * 10, y = p.player.y + p.player.h + 30, depth = p.player.depth} -- 1404
		end -- 1404
		if p.partner.alive then -- 1410
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 22, depth = p.partner.depth} -- 1411
		end -- 1411
		return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1413
	end -- 1413
	if sp == "raider" then -- 1415
		local best -- 1416
		local bestDist = 1000000000 -- 1417
		local i = 0 -- 1418
		do -- 1418
			i = 0 -- 1419
			while i < #p.enemies do -- 1419
				local e = p.enemies[i + 1] -- 1420
				if e.alive then -- 1421
					local d = math.abs(e.x - p.player.x) -- 1422
					if d < bestDist then -- 1423
						bestDist = d -- 1424
						best = {x = e.x, y = e.y + e.h + 22, depth = e.depth or 0} -- 1425
					end -- 1425
				end -- 1425
				i = i + 1 -- 1419
			end -- 1419
		end -- 1419
		return best -- 1429
	end -- 1429
	if sp == "scavenger" then -- 1431
		local sx = p.scavX > 0 and p.scavX or p.ox + 520 -- 1432
		return {x = sx, y = 84, depth = 0} -- 1433
	end -- 1433
	if sp == "guard" and p.room.key == "tower" then -- 1435
		local gx = p.phase == "tower-enter" and p.ox + 490 or p.ox + 605 -- 1436
		return {x = gx, y = 112, depth = 0} -- 1437
	end -- 1437
	return nil -- 1439
end -- 1389
function NarrativeRenderer.prototype.drawBarkBubble(self, uiDraw, uiInkDraw, uiGlow, art, texts, line, anchor, cam, uiScale, w, h, safe, worldPromptActive) -- 1447
	local sp = speakerIdOf(line) -- 1462
	local urgent = line.urgent == true -- 1463
	local accent = ____exports.speakerAccentOf(sp, urgent) -- 1464
	local enterK = math.max( -- 1465
		0, -- 1465
		math.min(1, self.activeLineElapsed / 0.14) -- 1465
	) -- 1465
	local ease = 1 - (1 - enterK) * (1 - enterK) -- 1466
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1467
	local alpha = (0.28 + 0.72 * ease) * fadeOut -- 1468
	local pt = cam:worldToScreen(anchor.x, anchor.y, anchor.depth) -- 1470
	local scale = math.max(0.25, uiScale) -- 1471
	local rawX = pt.x / scale -- 1472
	local rawY = pt.y / scale + (worldPromptActive and 42 or 0) + (1 - ease) * -6 -- 1473
	local nameLabel = line.who ~= "" and line.who or ____exports.speakerSealOf(sp) -- 1475
	local nameW = visualTextWidth(nameLabel, 15) -- 1476
	local maxBubW = math.min(w - 64 - safe.left - safe.right, 520) -- 1477
	local bodySmW = visualTextWidth(line.text, 18) -- 1478
	local useXs = nameW + bodySmW + 46 > maxBubW -- 1479
	local bodyW = useXs and visualTextWidth(line.text, 15) or bodySmW -- 1480
	local bubW = math.min( -- 1481
		maxBubW, -- 1481
		math.max(180, nameW + bodyW + 48) -- 1481
	) -- 1481
	local bubH = 42 -- 1482
	local minX = bubW * 0.5 + 22 + safe.left -- 1484
	local maxX = w - bubW * 0.5 - 22 - safe.right -- 1485
	local bx = math.max( -- 1486
		minX, -- 1486
		math.min(maxX, rawX) -- 1486
	) -- 1486
	local minY = 98 + safe.bottom -- 1487
	local maxY = h - 118 - safe.top -- 1488
	local by = math.max( -- 1489
		minY, -- 1489
		math.min(maxY, rawY + bubH * 0.5 + 12) -- 1489
	) -- 1489
	self.lastRenderMode = "bark" -- 1491
	self.lastBubbleX = bx -- 1492
	self.lastBubbleY = by -- 1493
	local leftX = bx - bubW * 0.5 -- 1495
	local botY = by - bubH * 0.5 -- 1496
	local topY = by + bubH * 0.5 -- 1497
	fillRadialGlow( -- 1500
		uiGlow, -- 1501
		bx, -- 1502
		by, -- 1503
		bubW * 0.52, -- 1504
		bubH * 0.95, -- 1505
		toColor( -- 1506
			accent, -- 1506
			math.floor(32 * alpha + 0.5) -- 1506
		), -- 1506
		toColor(accent, 0), -- 1507
		10 -- 1508
	) -- 1508
	uiDraw:drawRect( -- 1510
		Rect(leftX, botY, bubW, bubH), -- 1511
		Color( -- 1512
			10, -- 1512
			14, -- 1512
			22, -- 1512
			math.floor(234 * alpha + 0.5) -- 1512
		), -- 1512
		1.15, -- 1513
		toColor( -- 1514
			accent, -- 1514
			math.floor((urgent and 220 or 175) * alpha + 0.5) -- 1514
		) -- 1514
	) -- 1514
	drawHairline( -- 1516
		uiInkDraw, -- 1516
		art, -- 1516
		"bark_top_line", -- 1516
		bx, -- 1516
		topY, -- 1516
		bubW * 0.72, -- 1516
		accent, -- 1516
		0.72 * alpha, -- 1516
		false, -- 1516
		3 -- 1516
	) -- 1516
	local tipX = math.max( -- 1519
		leftX + 18, -- 1519
		math.min(leftX + bubW - 18, rawX) -- 1519
	) -- 1519
	uiDraw:drawPolygon( -- 1520
		{ -- 1521
			Vec2(tipX - 7, botY + 0.5), -- 1521
			Vec2(tipX + 7, botY + 0.5), -- 1521
			Vec2(tipX, botY - 8) -- 1521
		}, -- 1521
		Color( -- 1522
			10, -- 1522
			14, -- 1522
			22, -- 1522
			math.floor(234 * alpha + 0.5) -- 1522
		), -- 1522
		0.9, -- 1523
		toColor( -- 1524
			accent, -- 1524
			math.floor(175 * alpha + 0.5) -- 1524
		) -- 1524
	) -- 1524
	local padX = 14 -- 1528
	local nameX = leftX + padX -- 1529
	local divX = nameX + nameW + 9 -- 1530
	local textX = divX + 10 -- 1531
	texts:put( -- 1532
		"xs", -- 1532
		nameLabel, -- 1532
		nameX, -- 1532
		by, -- 1532
		toColor(urgent and PALETTE.crimsonCore or accent), -- 1532
		0, -- 1532
		0.5, -- 1532
		"Left", -- 1532
		0.8, -- 1532
		0.96 * alpha, -- 1532
		0.08 -- 1532
	) -- 1532
	uiInkDraw:drawSegment( -- 1533
		Vec2(divX, by - 9), -- 1533
		Vec2(divX, by + 9), -- 1533
		0.8, -- 1533
		toColor( -- 1533
			accent, -- 1533
			math.floor(115 * alpha + 0.5) -- 1533
		) -- 1533
	) -- 1533
	texts:put( -- 1534
		useXs and "xs" or "sm", -- 1535
		line.text, -- 1536
		textX, -- 1537
		by, -- 1538
		toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 1539
		0, -- 1540
		0.5, -- 1541
		"Left", -- 1542
		useXs and 0.5 or 0.7, -- 1543
		0.99 * alpha, -- 1544
		0.08 -- 1545
	) -- 1545
end -- 1447
function NarrativeRenderer.prototype.drawNeedleNotePeek(self, uiDraw, uiInkDraw, art, texts, w, h, safe) -- 1552
	local fadeIn = math.min(1, (2.8 - self.notePeekT) / 0.28) -- 1561
	local fadeOut = math.min(1, self.notePeekT / 0.55) -- 1562
	local alpha = math.max( -- 1563
		0, -- 1563
		math.min(1, fadeIn * fadeOut) -- 1563
	) -- 1563
	if alpha <= 0.02 then -- 1564
		return -- 1565
	end -- 1565
	local cardW = 276 -- 1567
	local cardH = 86 -- 1568
	local cx = w - cardW * 0.5 - 28 - safe.right -- 1569
	local cy = h - 134 - safe.top -- 1570
	local lx = cx - cardW * 0.5 -- 1571
	local by = cy - cardH * 0.5 -- 1572
	if not art:tryPlace( -- 1574
		"ink_song_paper", -- 1574
		"note_peek_paper", -- 1574
		cx, -- 1574
		cy, -- 1574
		cardW, -- 1574
		cardH, -- 1574
		{opacity = 0.94 * alpha, layer = 1} -- 1574
	) then -- 1574
		uiDraw:drawRect( -- 1575
			Rect(lx, by, cardW, cardH), -- 1575
			toColor( -- 1575
				PALETTE.xuanPaper, -- 1575
				math.floor(240 * alpha + 0.5) -- 1575
			), -- 1575
			1, -- 1575
			toColor( -- 1575
				PALETTE.rouge, -- 1575
				math.floor(145 * alpha + 0.5) -- 1575
			) -- 1575
		) -- 1575
	end -- 1575
	uiInkDraw:drawRect( -- 1577
		Rect(lx + 6, by + 6, cardW - 12, cardH - 12), -- 1577
		Color(0, 0, 0, 0), -- 1577
		0.8, -- 1577
		toColor( -- 1577
			PALETTE.rouge, -- 1577
			math.floor(118 * alpha + 0.5) -- 1577
		) -- 1577
	) -- 1577
	art:tryPlacePath( -- 1578
		"assets/art/sprites_fe.clip|tower_pouch_note", -- 1578
		"note_peek_pouch", -- 1578
		lx + 34, -- 1578
		cy, -- 1578
		42, -- 1578
		34, -- 1578
		{ -- 1578
			anchorX = 0.5, -- 1579
			anchorY = 0.5, -- 1579
			preserveAspect = true, -- 1579
			smooth = false, -- 1579
			opacity = 0.95 * alpha, -- 1579
			layer = 3 -- 1579
		} -- 1579
	) -- 1579
	local tx = lx + 64 -- 1581
	texts:put( -- 1582
		"xs", -- 1582
		"红布袋 · 托孤手书", -- 1582
		tx, -- 1582
		cy + 22, -- 1582
		toColor(PALETTE.rouge), -- 1582
		0, -- 1582
		0.5, -- 1582
		"Left", -- 1582
		1.2, -- 1582
		0.9 * alpha, -- 1582
		0 -- 1582
	) -- 1582
	texts:put( -- 1583
		"sm", -- 1583
		NEEDLE_NOTE_LINES[1], -- 1583
		tx, -- 1583
		cy - 2, -- 1583
		toColor(PALETTE.xuanInk), -- 1583
		0, -- 1583
		0.5, -- 1583
		"Left", -- 1583
		0.6, -- 1583
		0.96 * alpha, -- 1583
		0 -- 1583
	) -- 1583
	texts:put( -- 1584
		"xs", -- 1584
		"—— " .. NEEDLE_NOTE_LINES[2], -- 1584
		lx + cardW - 16, -- 1584
		cy - 24, -- 1584
		toColor(PALETTE.xuanInkSub), -- 1584
		1, -- 1584
		0.5, -- 1584
		"Right", -- 1584
		1, -- 1584
		0.88 * alpha, -- 1584
		0 -- 1584
	) -- 1584
end -- 1552
function NarrativeRenderer.prototype.drawInteractiveStoryDialog(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe) -- 1590
	local curId = p:getCurrentStoryDialogId() -- 1603
	local line = dialogueById(curId) -- 1604
	if line == nil then -- 1605
		return -- 1606
	end -- 1606
	self.lastRenderMode = "cinematic" -- 1608
	local cx = w * 0.5 -- 1609
	local touchLift = inputMode == "touch" and 28 or 0 -- 1610
	local cy = 62 + touchLift + safe.bottom * 0.5 -- 1611
	local stepNum = p.storyDialogIdx + 1 -- 1612
	local totalNum = #p.storyDialogIds -- 1613
	local ready = p.storyDialogElapsed >= 0.3 -- 1614
	local rawPrompt = inputMode == "touch" and ((("轻触继续  (" .. tostring(stepNum)) .. "/") .. tostring(totalNum)) .. ")" or ((("按 E / 空格 / 左键 继续  (" .. tostring(stepNum)) .. "/") .. tostring(totalNum)) .. ")" -- 1615
	local promptText = getActiveTarget():adaptHintSentence(rawPrompt, inputMode, gamepadLayout) -- 1618
	local subPulse = ready and 0.7 + 0.3 * math.sin(self.time * 4.2) or 0.35 -- 1619
	____exports.drawCinematicDialoguePanel( -- 1621
		uiDraw, -- 1621
		uiInkDraw, -- 1621
		uiGlow, -- 1621
		art, -- 1621
		texts, -- 1621
		{ -- 1621
			speaker = speakerIdOf(line), -- 1622
			who = line.who, -- 1623
			text = line.text, -- 1624
			subText = promptText, -- 1625
			subAlpha = subPulse, -- 1626
			urgent = line.urgent == true, -- 1627
			alpha = 0.99, -- 1628
			elapsed = p.storyDialogElapsed, -- 1629
			cx = cx, -- 1630
			cy = cy, -- 1631
			maxW = w - 56 - safe.left - safe.right, -- 1632
			slotPrefix = "story_dlg", -- 1633
			pulsePhase = self.time -- 1634
		} -- 1634
	) -- 1634
end -- 1590
function NarrativeRenderer.prototype.drawDiscoveryMarkers(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, cam, uiScale, assistHintsEnabled, inputMode, gamepadLayout, w, h, safe) -- 1641
	local key = p.room.key -- 1657
	local ox = p.ox -- 1658
	local px = p.player.x -- 1659
	local target -- 1660
	if key == "prologue" and p.phase == "prologue-follow" then -- 1662
		if not self.triggeredBeats.opt_pinwheel and math.abs(px - (ox + 125)) <= 165 then -- 1663
			target = {beat = "opt_pinwheel", wx = ox + 125, wy = 76, label = "纸风车"} -- 1664
		elseif not self.triggeredBeats.p3_well and math.abs(px - (ox + 485)) <= 150 then -- 1665
			target = {beat = "p3_well", wx = ox + 485, wy = 68, label = "红绳木桶"} -- 1666
		end -- 1666
	elseif key == "s2-drygoods" then -- 1668
		if self.lastS2BoardOpen and not self.triggeredBeats.opt_shadowdisc and math.abs(px - (ox + 555)) <= 155 then -- 1669
			target = {beat = "opt_shadowdisc", wx = ox + 555, wy = 74, label = "影戏盘"} -- 1670
		elseif not self.triggeredBeats.opt_needlebox and math.abs(px - (ox + 1360)) <= 165 then -- 1671
			target = {beat = "opt_needlebox", wx = ox + 1360, wy = 72, label = "旧针线匣"} -- 1672
		end -- 1672
	elseif key == "outside" and not self.triggeredBeats.opt_shell and math.abs(px - (ox + 890)) <= 160 then -- 1674
		target = {beat = "opt_shell", wx = ox + 890, wy = 78, label = "贝壳风铃"} -- 1675
	elseif key == "forest" and not self.triggeredBeats.opt_hollow and math.abs(px - (ox + 350)) <= 145 then -- 1676
		target = {beat = "opt_hollow", wx = ox + 350, wy = 56, label = "老松树洞"} -- 1677
	elseif key == "tower" and p.phase == "tower-wait" and not self.triggeredBeats.opt_lantern and math.abs(px - (ox + 345)) <= 135 then -- 1678
		target = {beat = "opt_lantern", wx = ox + 345, wy = 74, label = "晓风旧灯"} -- 1679
	end -- 1679
	if target == nil then -- 1682
		return -- 1683
	end -- 1683
	local scale = math.max(0.25, uiScale) -- 1685
	local pt = cam:worldToScreen(target.wx, target.wy, 0) -- 1686
	local sx = math.max( -- 1687
		72 + safe.left, -- 1687
		math.min(w - 72 - safe.right, pt.x / scale) -- 1687
	) -- 1687
	local sy = math.max( -- 1688
		96 + safe.bottom, -- 1688
		math.min( -- 1688
			h - 110 - safe.top, -- 1688
			pt.y / scale + math.sin(self.time * 3) * 3 -- 1688
		) -- 1688
	) -- 1688
	local pulse = 0.65 + 0.35 * math.sin(self.time * 4) -- 1689
	fillRadialGlow( -- 1691
		uiGlow, -- 1691
		sx, -- 1691
		sy, -- 1691
		26, -- 1691
		26, -- 1691
		Color( -- 1691
			246, -- 1691
			208, -- 1691
			134, -- 1691
			math.floor(74 * pulse + 0.5) -- 1691
		), -- 1691
		Color(246, 208, 134, 0), -- 1691
		10 -- 1691
	) -- 1691
	drawBlossomDot( -- 1692
		uiInkDraw, -- 1692
		art, -- 1692
		"disc_glint", -- 1692
		sx, -- 1692
		sy, -- 1692
		10, -- 1692
		PALETTE.amberCore, -- 1692
		0.92 * pulse, -- 1692
		4 -- 1692
	) -- 1692
	local nearEnough = math.abs(px - target.wx) <= 95 -- 1694
	if nearEnough then -- 1695
		local rawTag = assistHintsEnabled and (getActiveTarget():adaptWorldKeyTag("E", inputMode, gamepadLayout) .. " 细看 · ") .. target.label or "细看 · " .. target.label -- 1696
		local tw = visualTextWidth(rawTag, 15) + 28 -- 1699
		drawSilkVeil( -- 1700
			uiDraw, -- 1700
			art, -- 1700
			"disc_tag_veil", -- 1700
			sx, -- 1700
			sy + 24, -- 1700
			tw, -- 1700
			24, -- 1700
			PALETTE.inkWash, -- 1700
			0.78, -- 1700
			1 -- 1700
		) -- 1700
		texts:put( -- 1701
			"xs", -- 1701
			rawTag, -- 1701
			sx, -- 1701
			sy + 24, -- 1701
			toColor(PALETTE.amberCore), -- 1701
			0.5, -- 1701
			0.5, -- 1701
			"Center", -- 1701
			0.6, -- 1701
			0.94, -- 1701
			0.08 -- 1701
		) -- 1701
	end -- 1701
end -- 1641
function NarrativeRenderer.prototype.drawDialogueStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, safe, cam, uiScale, worldPromptActive) -- 1711
	if uiScale == nil then -- 1723
		uiScale = 1 -- 1723
	end -- 1723
	if worldPromptActive == nil then -- 1724
		worldPromptActive = false -- 1724
	end -- 1724
	self.lastRenderMode = "none" -- 1726
	local cx = w * 0.5 -- 1727
	local touchLift = inputMode == "touch" and self.letterbox <= 0.4 and 22 or 0 -- 1728
	local cy = (self.letterbox > 0.4 and 46 or 54) + touchLift + safe.bottom * 0.5 -- 1729
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 1732
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 1733
		local capY = cy + 52 -- 1734
		drawSilkVeil( -- 1735
			uiDraw, -- 1735
			art, -- 1735
			"mute_sfx_veil", -- 1735
			cx, -- 1735
			capY, -- 1735
			172, -- 1735
			26, -- 1735
			PALETTE.inkWarm, -- 1735
			0.76 * capAlpha, -- 1735
			0 -- 1735
		) -- 1735
		texts:put( -- 1736
			"xs", -- 1736
			self.muteCaption, -- 1736
			cx, -- 1736
			capY, -- 1736
			toColor(PALETTE.amberCore), -- 1736
			0.5, -- 1736
			0.5, -- 1736
			"Center", -- 1736
			1.4, -- 1736
			0.94 * capAlpha, -- 1736
			0.08 -- 1736
		) -- 1736
	end -- 1736
	if p.room.key == "gate" and p.phase == "gate-count" then -- 1739
		local done = p.countTick >= GATE_COUNT_END -- 1740
		self.lastRenderMode = "cinematic" -- 1741
		____exports.drawCinematicDialoguePanel( -- 1742
			uiDraw, -- 1742
			uiInkDraw, -- 1742
			uiGlow, -- 1742
			art, -- 1742
			texts, -- 1742
			{ -- 1742
				speaker = done and "xiaoman" or "narrator", -- 1743
				who = done and "小满" or "", -- 1744
				text = done and "……二十了。我往北去了。" or "铁门合拢了。她在门外安静地数着数，等里面的人出来……", -- 1745
				alpha = 0.98, -- 1746
				elapsed = 0.5, -- 1747
				cx = cx, -- 1748
				cy = cy, -- 1749
				maxW = w - 56 - safe.left - safe.right, -- 1750
				slotPrefix = "gate_cnt_dlg", -- 1751
				pulsePhase = self.time -- 1752
			} -- 1752
		) -- 1752
		return -- 1754
	end -- 1754
	if self.activeLine == nil then -- 1757
		return -- 1758
	end -- 1758
	local sp = speakerIdOf(self.activeLine) -- 1761
	local tier = dialogueTierOf(self.activeLine) -- 1762
	if tier == "bark" and self.activeLine.urgent ~= true and self:isCombatHot(p) then -- 1765
		return -- 1766
	end -- 1766
	if tier == "bark" and cam ~= nil then -- 1770
		local anchor = self:resolveSpeakerAnchor(p, sp) -- 1771
		if anchor ~= nil then -- 1772
			self:drawBarkBubble( -- 1773
				uiDraw, -- 1774
				uiInkDraw, -- 1775
				uiGlow, -- 1776
				art, -- 1777
				texts, -- 1778
				self.activeLine, -- 1779
				anchor, -- 1780
				cam, -- 1781
				uiScale, -- 1782
				w, -- 1783
				h, -- 1784
				safe, -- 1785
				worldPromptActive -- 1786
			) -- 1786
			return -- 1788
		end -- 1788
	end -- 1788
	self.lastRenderMode = "cinematic" -- 1793
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1794
	____exports.drawCinematicDialoguePanel( -- 1795
		uiDraw, -- 1795
		uiInkDraw, -- 1795
		uiGlow, -- 1795
		art, -- 1795
		texts, -- 1795
		{ -- 1795
			speaker = sp, -- 1796
			who = self.activeLine.who, -- 1797
			text = self.activeLine.text, -- 1798
			urgent = self.activeLine.urgent == true, -- 1799
			alpha = fadeOut, -- 1800
			elapsed = self.activeLineElapsed, -- 1801
			cx = cx, -- 1802
			cy = cy, -- 1803
			maxW = w - 56 - safe.left - safe.right, -- 1804
			slotPrefix = "main_dlg", -- 1805
			pulsePhase = self.time -- 1806
		} -- 1806
	) -- 1806
end -- 1711
function NarrativeRenderer.prototype.resolveGuideWithFlash(self, p, assistHintsEnabled, precomputed) -- 1811
	local base = precomputed or resolveObjectiveGuide(p, assistHintsEnabled) -- 1816
	if p.room.key == "tutorial" then -- 1817
		return base -- 1818
	end -- 1818
	if p.flash ~= "" and p.flashT > 0 and not self:isCombatNoiseFlash(p.flash) then -- 1820
		if not assistHintsEnabled then -- 1821
			local cleanFlash = self:stripKeyHintClause(p.flash) -- 1822
			if cleanFlash ~= "" then -- 1823
				local isDanger = (string.find(cleanFlash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "追", nil, true) or 0) - 1 >= 0 -- 1824
				local cue = isDanger and "危" or ((p.room.key == "tower" or p.room.key == "prologue") and "" or (p.childMode and "潜" or "")) -- 1825
				return __TS__ObjectAssign({}, base, {cue = cue, headline = cleanFlash, urgent = isDanger}) -- 1826
			end -- 1826
		elseif not base.urgent then -- 1828
			local isDanger = (string.find(p.flash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "追", nil, true) or 0) - 1 >= 0 -- 1829
			if isDanger or (string.find(p.flash, "受惊", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "缺料", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "改制", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "退回", nil, true) or 0) - 1 >= 0 then -- 1830
				return __TS__ObjectAssign({}, base, {cue = isDanger and "危" or base.cue, headline = p.flash, urgent = isDanger}) -- 1831
			end -- 1831
		end -- 1831
	end -- 1831
	return base -- 1835
end -- 1811
function NarrativeRenderer.prototype.composeGuidanceLine(self, p, assistHintsEnabled) -- 1839
	local g = self:resolveGuideWithFlash(p, assistHintsEnabled) -- 1840
	return {cue = g.cue, text = g.headline, urgent = g.urgent} -- 1841
end -- 1839
function NarrativeRenderer.prototype.composeNarrativeLine(self, p, assistHintsEnabled) -- 1845
	if self.activeLine ~= nil then -- 1846
		local spoken = self.activeLine.who ~= "" and ((self.activeLine.who .. "：「") .. self.activeLine.text) .. "」" or self.activeLine.text -- 1847
		local cue = self.activeLine.who == "周戍" and "兄" or (self.activeLine.who == "小满" and "妹" or "") -- 1850
		return {cue = cue, text = spoken, urgent = self.activeLine.urgent == true} -- 1852
	end -- 1852
	return self:composeGuidanceLine(p, assistHintsEnabled) -- 1854
end -- 1845
function NarrativeRenderer.prototype.drawGateCountOverlay(self, uiDraw, uiInkDraw, art, texts, p, w, h) -- 1857
	local frac = math.min(1, p.countTick / GATE_COUNT_END) -- 1866
	local countNum = gateCountAtTick(p.countTick) -- 1867
	uiDraw:drawRect( -- 1868
		Rect(0, 0, w, h), -- 1868
		Color( -- 1868
			7, -- 1868
			9, -- 1868
			15, -- 1868
			math.floor(78 + frac * 116 + 0.5) -- 1868
		) -- 1868
	) -- 1868
	local cy = h * 0.56 -- 1870
	art:tryPlace( -- 1871
		"ink_petal_mist", -- 1871
		"gate_count_mist", -- 1871
		w * 0.5, -- 1871
		cy, -- 1871
		290, -- 1871
		220, -- 1871
		{ -- 1871
			color = toColor(PALETTE.inkMist), -- 1872
			opacity = 0.34 + frac * 0.2, -- 1872
			layer = 0 -- 1872
		} -- 1872
	) -- 1872
	drawMistCurve( -- 1874
		art, -- 1874
		"gate_count_wisp", -- 1874
		w * 0.5, -- 1874
		cy - 8, -- 1874
		420, -- 1874
		76, -- 1874
		PALETTE.jadeMist, -- 1874
		0.22, -- 1874
		0 -- 1874
	) -- 1874
	local numZh = toChineseUpper(countNum) -- 1876
	texts:put( -- 1877
		"title", -- 1877
		numZh, -- 1877
		w * 0.5, -- 1877
		cy + 8, -- 1877
		toColor(PALETTE.textBright), -- 1877
		0.5, -- 1877
		0.5, -- 1877
		"Center", -- 1877
		12, -- 1877
		0.42 + frac * 0.56, -- 1877
		0.1 -- 1877
	) -- 1877
	drawHairline( -- 1878
		uiInkDraw, -- 1878
		art, -- 1878
		"gate_count_div", -- 1878
		w * 0.5, -- 1878
		cy - 34, -- 1878
		240, -- 1878
		PALETTE.silkDim, -- 1878
		0.62, -- 1878
		true, -- 1878
		2 -- 1878
	) -- 1878
	texts:put( -- 1879
		"sm", -- 1879
		"城外静候 · 默数至二十", -- 1879
		w * 0.5, -- 1879
		cy - 58, -- 1879
		toColor(PALETTE.textMid), -- 1879
		0.5, -- 1879
		0.5, -- 1879
		"Center", -- 1879
		3.4, -- 1879
		0.84, -- 1879
		0.08 -- 1879
	) -- 1879
end -- 1857
function NarrativeRenderer.prototype.drawTowerRegistryCard(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout) -- 1889
	local cardW = 588 -- 1902
	local cardH = 382 -- 1903
	local cx = (w - cardW) * 0.5 -- 1904
	local cy = (h - cardH) * 0.5 + 10 -- 1905
	local midX = w * 0.5 -- 1906
	local midY = cy + cardH * 0.5 -- 1907
	uiDraw:drawRect( -- 1910
		Rect(0, 0, w, h), -- 1910
		Color(7, 9, 15, 174) -- 1910
	) -- 1910
	art:tryPlace( -- 1911
		"ink_frame_mask", -- 1911
		"reg_shadow", -- 1911
		midX, -- 1911
		midY - 6, -- 1911
		cardW + 58, -- 1911
		cardH + 50, -- 1911
		{ -- 1911
			color = toColor(PALETTE.voidDark), -- 1912
			opacity = 0.82, -- 1912
			layer = -1 -- 1912
		} -- 1912
	) -- 1912
	if not art:tryPlace( -- 1916
		"ink_song_paper", -- 1916
		"registry_song_paper", -- 1916
		midX, -- 1916
		midY, -- 1916
		cardW, -- 1916
		cardH, -- 1916
		{opacity = 0.98, layer = 1} -- 1916
	) then -- 1916
		uiDraw:drawRect( -- 1917
			Rect(cx, cy, cardW, cardH), -- 1917
			toColor(PALETTE.xuanPaper, 246), -- 1917
			1, -- 1917
			toColor(PALETTE.silkDim, 180) -- 1917
		) -- 1917
	end -- 1917
	fillRadialGlow( -- 1919
		uiGlow, -- 1919
		midX, -- 1919
		midY + 46, -- 1919
		240, -- 1919
		130, -- 1919
		Color(235, 224, 202, 14), -- 1919
		Color(235, 224, 202, 0), -- 1919
		14 -- 1919
	) -- 1919
	local padX = 46 -- 1922
	local padY = 36 -- 1923
	local inX = cx + padX -- 1924
	local inY = cy + padY -- 1925
	local inW = cardW - padX * 2 -- 1926
	local inH = cardH - padY * 2 -- 1927
	local redSilk = toColor(PALETTE.rouge, 118) -- 1928
	local redSilkFaint = toColor(PALETTE.rouge, 64) -- 1929
	uiInkDraw:drawRect( -- 1931
		Rect(inX, inY, inW, inH), -- 1931
		Color(0, 0, 0, 0), -- 1931
		0.9, -- 1931
		redSilk -- 1931
	) -- 1931
	uiInkDraw:drawRect( -- 1932
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 1932
		Color(0, 0, 0, 0), -- 1932
		0.55, -- 1932
		redSilkFaint -- 1932
	) -- 1932
	local headY = inY + inH - 28 -- 1935
	texts:put( -- 1936
		"md", -- 1936
		"北塔入塔登记簿 · 末页", -- 1936
		inX + 20, -- 1936
		headY, -- 1936
		toColor(PALETTE.xuanInk), -- 1936
		0, -- 1936
		0.5, -- 1936
		"Left", -- 1936
		2.4, -- 1936
		0.94, -- 1936
		0 -- 1936
	) -- 1936
	texts:put( -- 1937
		"xs", -- 1937
		"守望行记", -- 1937
		inX + inW - 20, -- 1937
		headY, -- 1937
		toColor(PALETTE.xuanInkSub), -- 1937
		1, -- 1937
		0.5, -- 1937
		"Right", -- 1937
		2, -- 1937
		0.78, -- 1937
		0 -- 1937
	) -- 1937
	uiInkDraw:drawSegment( -- 1938
		Vec2(inX + 14, headY - 22), -- 1938
		Vec2(inX + inW - 14, headY - 22), -- 1938
		0.85, -- 1938
		redSilk -- 1938
	) -- 1938
	local reunion = #p.endingLines >= 2 and p.endingLines[2] ~= "" or p.storyRoute == "soldier" -- 1941
	local row1Y = headY - 56 -- 1942
	texts:put( -- 1943
		"sm", -- 1943
		"肆拾壹   小满 · 持宁村所铜腰牌与手书 · 已入塔", -- 1943
		inX + 20, -- 1943
		row1Y, -- 1943
		toColor(PALETTE.xuanInk), -- 1943
		0, -- 1943
		0.5, -- 1943
		"Left", -- 1943
		0.8, -- 1943
		0.94, -- 1943
		0 -- 1943
	) -- 1943
	texts:put( -- 1944
		"xs", -- 1945
		reunion and "附注：兄妹并肩抵塔；怀铜腰牌、手书一纸。" or (("附注：" .. NEEDLE_NOTE_LINES[1]) .. " —— ") .. NEEDLE_NOTE_LINES[2], -- 1946
		inX + 20, -- 1947
		row1Y - 28, -- 1948
		toColor(PALETTE.xuanInkSub), -- 1949
		0, -- 1950
		0.5, -- 1951
		"Left", -- 1952
		0.6, -- 1953
		0.88, -- 1954
		0 -- 1955
	) -- 1955
	uiInkDraw:drawSegment( -- 1957
		Vec2(inX + 16, row1Y - 48), -- 1957
		Vec2(inX + inW - 16, row1Y - 48), -- 1957
		0.65, -- 1957
		redSilkFaint -- 1957
	) -- 1957
	local blankY = row1Y - 80 -- 1960
	local pulse = 0.66 + 0.34 * math.sin(self.time * 2.2) -- 1961
	if reunion then -- 1962
		texts:put( -- 1963
			"sm", -- 1963
			"肆拾贰   周戍 · 兄妹同行 · 已入塔", -- 1963
			inX + 20, -- 1963
			blankY, -- 1963
			toColor(PALETTE.xuanInk), -- 1963
			0, -- 1963
			0.5, -- 1963
			"Left", -- 1963
			0.8, -- 1963
			0.94, -- 1963
			0 -- 1963
		) -- 1963
		texts:put( -- 1964
			"xs", -- 1964
			"附注：门内断后脱身，同抵北塔值夜室。", -- 1964
			inX + 20, -- 1964
			blankY - 26, -- 1964
			toColor(PALETTE.xuanInkSub), -- 1964
			0, -- 1964
			0.5, -- 1964
			"Left", -- 1964
			0.6, -- 1964
			0.86, -- 1964
			0 -- 1964
		) -- 1964
	else -- 1964
		texts:put( -- 1966
			"sm", -- 1966
			"肆拾贰", -- 1966
			inX + 20, -- 1966
			blankY, -- 1966
			toColor(PALETTE.rouge), -- 1966
			0, -- 1966
			0.5, -- 1966
			"Left", -- 1966
			1, -- 1966
			0.92, -- 1966
			0 -- 1966
		) -- 1966
		uiInkDraw:drawSegment( -- 1967
			Vec2(inX + 94, blankY - 7), -- 1967
			Vec2(inX + inW - 116, blankY - 7), -- 1967
			0.95, -- 1967
			toColor(PALETTE.xuanInkSub, 155 * pulse) -- 1967
		) -- 1967
		texts:put( -- 1968
			"xs", -- 1968
			"（空行留待）", -- 1968
			inX + inW - 104, -- 1968
			blankY, -- 1968
			toColor(PALETTE.xuanInkSub), -- 1968
			0, -- 1968
			0.5, -- 1968
			"Left", -- 1968
			1, -- 1968
			0.82 * pulse, -- 1968
			0 -- 1968
		) -- 1968
	end -- 1968
	if p.phase == "tower-end" then -- 1972
		local signY = inY + 46 -- 1973
		texts:put( -- 1974
			"banner", -- 1974
			"向西守望", -- 1974
			midX - 18, -- 1974
			signY, -- 1974
			toColor(PALETTE.xuanInk), -- 1974
			0.5, -- 1974
			0.5, -- 1974
			"Center", -- 1974
			6.5, -- 1974
			0.92, -- 1974
			0 -- 1974
		) -- 1974
		drawLoneSeal( -- 1975
			uiInkDraw, -- 1975
			art, -- 1975
			texts, -- 1975
			"reg_lone_seal", -- 1975
			midX + 86, -- 1975
			signY, -- 1975
			22, -- 1975
			42, -- 1975
			"守", -- 1975
			"望", -- 1975
			PALETTE.sealRed, -- 1975
			PALETTE.sealText, -- 1975
			0.92, -- 1975
			4 -- 1975
		) -- 1975
		drawSilkVeil( -- 1977
			uiDraw, -- 1977
			art, -- 1977
			"reg_hint_veil", -- 1977
			midX, -- 1977
			cy - 28, -- 1977
			390, -- 1977
			32, -- 1977
			PALETTE.inkWash, -- 1977
			0.72, -- 1977
			0 -- 1977
		) -- 1977
		local rawEndHint = assistHintsEnabled and (inputMode == "kbm" and "按 E / 左键继续     ·     Esc 暂歇" or "按 E 再次启程     ·     Esc 暂歇") or "Esc 暂歇" -- 1978
		local endHint = getActiveTarget():adaptHintSentence(rawEndHint, inputMode, gamepadLayout) -- 1981
		texts:put( -- 1982
			"xs", -- 1982
			endHint, -- 1982
			midX, -- 1982
			cy - 28, -- 1982
			toColor(PALETTE.textMid), -- 1982
			0.5, -- 1982
			0.5, -- 1982
			"Center", -- 1982
			1.6, -- 1982
			0.92, -- 1982
			0.08 -- 1982
		) -- 1982
	end -- 1982
end -- 1889
function NarrativeRenderer.prototype.drawAreaBanner(self, uiDraw, uiInkDraw, art, texts, roomKey, w, h, safe) -- 1986
	if safe == nil then -- 1994
		safe = ZERO_SAFE_INSETS -- 1994
	end -- 1994
	local theme = themeOf(roomKey) -- 1996
	local t = self.bannerT / math.max(0.1, self.bannerMax) -- 1997
	local alpha = 1 -- 1998
	if t > 0.82 then -- 1999
		alpha = (1 - t) / 0.18 -- 2000
	elseif t < 0.3 then -- 2001
		alpha = t / 0.3 -- 2002
	end -- 2002
	alpha = math.max( -- 2004
		0, -- 2004
		math.min(1, alpha) -- 2004
	) -- 2004
	if alpha <= 0.02 then -- 2005
		return -- 2006
	end -- 2006
	local titleStr = self.customWatermarkTitle ~= "" and self.customWatermarkTitle or theme.titleZh -- 2009
	local subStr = self.customWatermarkSub ~= "" and self.customWatermarkSub or (theme.actCode .. " · ") .. theme.volumeTagZh -- 2010
	local rx = w - 26 - safe.right -- 2011
	local ty = h - 76 - safe.top -- 2012
	local tw = math.max( -- 2013
		visualTextWidth(titleStr, 20), -- 2013
		visualTextWidth(subStr, 14) -- 2013
	) + 34 -- 2013
	local cx = rx - tw * 0.5 + 8 -- 2014
	drawSilkVeil( -- 2016
		uiDraw, -- 2016
		art, -- 2016
		"banner_veil", -- 2016
		cx, -- 2016
		ty - 8, -- 2016
		tw + 16, -- 2016
		48, -- 2016
		PALETTE.inkWash, -- 2016
		0.62 * alpha, -- 2016
		-1 -- 2016
	) -- 2016
	drawHairline( -- 2017
		uiInkDraw, -- 2017
		art, -- 2017
		"banner_line", -- 2017
		cx, -- 2017
		ty - 10, -- 2017
		tw - 12, -- 2017
		PALETTE.silkDim, -- 2017
		0.52 * alpha, -- 2017
		false, -- 2017
		2 -- 2017
	) -- 2017
	local dotCol = (roomKey == "gate" or (string.find(titleStr, "北城门", nil, true) or 0) - 1 >= 0) and PALETTE.rouge or PALETTE.silkLine -- 2018
	drawBlossomDot( -- 2019
		uiInkDraw, -- 2019
		art, -- 2019
		"banner_mid_dot", -- 2019
		rx - tw + 22, -- 2019
		ty + 2, -- 2019
		7, -- 2019
		dotCol, -- 2019
		0.84 * alpha, -- 2019
		4 -- 2019
	) -- 2019
	texts:put( -- 2020
		"sm", -- 2020
		titleStr, -- 2020
		rx, -- 2020
		ty + 2, -- 2020
		toColor(PALETTE.textBright), -- 2020
		1, -- 2020
		0.5, -- 2020
		"Right", -- 2020
		1.4, -- 2020
		0.92 * alpha, -- 2020
		0.08 -- 2020
	) -- 2020
	texts:put( -- 2021
		"xs", -- 2021
		subStr, -- 2021
		rx, -- 2021
		ty - 20, -- 2021
		toColor(PALETTE.textMid), -- 2021
		1, -- 2021
		0.5, -- 2021
		"Right", -- 2021
		1.2, -- 2021
		0.78 * alpha, -- 2021
		0.06 -- 2021
	) -- 2021
end -- 1986
return ____exports -- 1986
