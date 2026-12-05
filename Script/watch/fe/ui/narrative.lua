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
	if key == "city_night" then -- 528
		if (string.find(p.phase, "prologue-", nil, true) or 0) - 1 == 0 then -- 529
			if p.phase == "prologue-wake" then -- 530
				if p.introTick < 120 then -- 531
					self:triggerOnce("p0_wake_father", {"D30"}, true) -- 531
				else -- 531
					self:triggerOnce("p0_wake_mother", {"D31"}, true) -- 532
				end -- 532
			elseif p.phase == "prologue-shadow" then -- 533
				if p.introTick < 90 then -- 534
					self:triggerOnce("p0_shadow_call", {"D32"}, true) -- 534
				else -- 534
					self:triggerOnce("p0_shadow_raider", {"D33"}, true) -- 535
				end -- 535
			elseif p.phase == "prologue-escape" then -- 536
				self:triggerOnce("p0_shadow_raider", {"D33"}) -- 537
				self:triggerOnce("p0_escape_cry", {"D34"}) -- 538
			elseif p.phase == "prologue-hide" then -- 539
				self.queuedLines = {} -- 540
				if self.activeLine ~= nil and self.activeLine.id ~= "D34" then -- 541
					self:setActiveLine(nil) -- 542
				elseif self.activeLine ~= nil and self.activeLineT > 0.65 then -- 543
					self.activeLineT = 0.65 -- 544
				end -- 544
			elseif p.phase == "prologue-wait" then -- 546
				self:triggerOnce("p1_call", {"D35", "D36"}, true) -- 547
			elseif p.phase == "prologue-give" then -- 548
				self:triggerOnce("p2_give", {"D01"}, true) -- 549
			elseif p.phase == "prologue-follow" then -- 550
				if interactPressed and px <= ox + 175 and math.abs(p.player.y) < 20 then -- 551
					self:triggerOnce("opt_pinwheel", {"OPT_PINWHEEL"}, true) -- 552
				end -- 552
			end -- 552
			return -- 555
		end -- 555
		if p.phase == "city-explore" then -- 557
			if px >= 660 and px < 940 then -- 558
				self:showZoneWatermark("周家后院 · 院门", "第壹幕 · 出院入市") -- 559
				self:triggerOnce("cn_out_yard", {"CITY_OUT_01"}) -- 560
				if interactPressed and px >= 700 and px <= 800 and math.abs(p.player.y) < 20 then -- 561
					self:triggerOnce("p3_well", {"D21", "D22"}, true) -- 562
				end -- 562
			elseif px >= 940 and px < 2740 then -- 564
				self:showZoneWatermark("城西集市 · 布行", "第壹幕 · 避战穿城") -- 565
				if px >= 1180 and px < 1460 then -- 566
					self:triggerOnce("cn_s1_standoff", {"D23", "D24"}) -- 567
				end -- 567
				local boardOpen = false -- 569
				local bi = 0 -- 570
				do -- 570
					bi = 0 -- 571
					while bi < #p.boxes do -- 571
						if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then -- 572
							boardOpen = true -- 573
							break -- 574
						end -- 574
						bi = bi + 1 -- 571
					end -- 571
				end -- 571
				if not boardOpen and px >= 1780 and px <= 1980 then -- 577
					self:triggerOnce("cn_s2_hint", {"D05"}) -- 578
				end -- 578
				if boardOpen and not self.lastS2BoardOpen then -- 580
					self:showMuteCaption("boardDrop", 2) -- 581
					self:triggerOnce("cn_s2_drop", {"D42"}, true) -- 582
				end -- 582
				self.lastS2BoardOpen = boardOpen -- 584
				if px >= 2340 then -- 585
					self:triggerOnce("cn_s1_after", {"D40", "D41"}) -- 586
				end -- 586
				if boardOpen and interactPressed and px >= 1910 and px <= 2040 and math.abs(p.player.y) < 20 then -- 588
					self:triggerOnce("opt_shadowdisc", {"OPT_SHADOWDISC"}, true) -- 589
				end -- 589
				if interactPressed and px >= 2360 and px <= 2520 and math.abs(p.player.y) < 20 then -- 591
					self:triggerOnce("opt_needlebox", {"OPT_NEEDLEBOX"}, true) -- 592
				end -- 592
			elseif px >= 2740 and px < 3880 then -- 594
				self:showZoneWatermark("石牌楼 · 候检院", "第壹幕 · 潜入粮棚") -- 595
				if px >= 2960 and px < 3420 then -- 596
					self:triggerOnce("cn_c1_enter", {"C1A", "C1B"}) -- 597
				end -- 597
				local latchRaised = p.run.c1Latch == true -- 599
				if latchRaised and not self.lastC1LatchRaised then -- 600
					self:showMuteCaption("latchOpen", 2) -- 601
					self:triggerOnce("cn_c1_latch", {"C1C"}, true) -- 602
				end -- 602
				self.lastC1LatchRaised = latchRaised -- 604
			elseif px >= 3880 and px < 5340 then -- 605
				self:showZoneWatermark("军粮棚 · 暗道", "第壹幕 · 推车抬闩") -- 606
				if not p.cartDocked and px >= 4400 then -- 607
					self:triggerOnce("cn_c2_groove", {"D07", "D43"}) -- 608
				end -- 608
				if p.cartDocked and not self.lastCartDocked then -- 610
					self:showMuteCaption("latchOpen", 2) -- 611
					self:triggerOnce("cn_c2_docked", {"D08"}, true) -- 612
				end -- 612
				self.lastCartDocked = p.cartDocked -- 614
			else -- 614
				self:showZoneWatermark("北城门 · 死守突围", "第壹幕终 · 双线分岔") -- 616
			end -- 616
			return -- 618
		end -- 618
		if (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 620
			self:showZoneWatermark("北城门 · 死守突围", "第壹幕终 · 双线分岔") -- 621
			if p.phase == "gate-idle" then -- 622
				self.gateHoldCleared = false -- 623
				self:triggerOnce("g1_winch", {"D59", "D60"}) -- 624
			elseif p.phase == "gate-hold" then -- 625
				if not self.gateHoldCleared then -- 626
					self.gateHoldCleared = true -- 627
					self:setActiveLine(nil) -- 628
					self.queuedLines = {} -- 629
				end -- 629
				if p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp then -- 631
					self:triggerOnce("g2_wound", {"GATE_WOUND", "GATE_WOUND_XM", "GATE_WOUND_ZS"}, true) -- 632
				end -- 632
			elseif p.phase == "gate-send" then -- 634
				local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 635
				self:triggerOnce("g3_farewell", gateWounded and ({"D10", "GATE_SEND_CHILD_XM", "GATE_SEND_CHILD_ZS"}) or ({"D10", "D45"}), true) -- 636
			elseif p.phase == "gate-farewell" or p.phase == "gate-count" then -- 641
				if self.activeLine ~= nil then -- 642
					self:setActiveLine(nil) -- 643
					self.queuedLines = {} -- 644
				end -- 644
			elseif p.phase == "gate-wait" then -- 646
				self:triggerOnce("g4_reunion_call", {"D48", "D49"}, true) -- 647
			elseif p.phase == "gate-hand" then -- 648
				if self.activeLine ~= nil then -- 649
					self:setActiveLine(nil) -- 650
					self.queuedLines = {} -- 651
				end -- 651
			end -- 651
			return -- 654
		end -- 654
	end -- 654
	if key == "north_road" then -- 658
		if px < 1900 then -- 659
			self:showZoneWatermark("城外残坊 · 北山道", "第贰幕 · 背负突围") -- 660
			self:triggerOnce("nr_start", {"G06A", "G06B"}) -- 661
			if p.carryOn and not self.lastGatepathCarry then -- 662
				self:triggerOnce("nr_carry", {"G06C", "D51"}, true) -- 663
			end -- 663
			self.lastGatepathCarry = p.carryOn -- 665
		elseif px < 3500 then -- 666
			self:showZoneWatermark("山腰避风棚 · 改制工台", "第贰幕 · 歇脚备械") -- 667
			if px >= 2460 and px <= 2780 then -- 668
				self:triggerOnce("nr_bench_hint", {"E3A", "E3B"}) -- 669
			end -- 669
			if events ~= nil and events.benchCrafted then -- 671
				local lineId = p.run.story.craftedWeapon == "lantern_gun" and "E3C_LANTERN" or "E3C" -- 672
				self:triggerOnce("nr_bench_crafted", {lineId}, true) -- 673
			end -- 673
		else -- 673
			self:showZoneWatermark("危崖破晓 · 赴北塔", "第贰幕终 · 最后冲刺") -- 676
			if px >= 3800 and px <= 4300 then -- 677
				self:triggerOnce("nr_cliff", {"E4A", "E4B"}) -- 678
			elseif px >= 4800 then -- 679
				self:triggerOnce("nr_dawn", {"E5A", "E5B"}) -- 680
			end -- 680
		end -- 680
		return -- 683
	end -- 683
	if key == "prologue" then -- 686
		if p.phase == "prologue-wake" then -- 687
			if p.introTick < 120 then -- 688
				self:triggerOnce("p0_wake_father", {"D30"}, true) -- 689
			else -- 689
				self:triggerOnce("p0_wake_mother", {"D31"}, true) -- 691
			end -- 691
		elseif p.phase == "prologue-shadow" then -- 693
			if p.introTick < 90 then -- 694
				self:triggerOnce("p0_shadow_call", {"D32"}, true) -- 695
			else -- 695
				self:triggerOnce("p0_shadow_raider", {"D33"}, true) -- 697
			end -- 697
		elseif p.phase == "prologue-escape" then -- 699
			self:triggerOnce("p0_shadow_raider", {"D33"}) -- 700
			self:triggerOnce("p0_escape_cry", {"D34"}) -- 701
		elseif p.phase == "prologue-hide" then -- 702
			self.queuedLines = {} -- 704
			if self.activeLine ~= nil and self.activeLine.id ~= "D34" then -- 705
				self:setActiveLine(nil) -- 706
			elseif self.activeLine ~= nil and self.activeLineT > 0.65 then -- 707
				self.activeLineT = 0.65 -- 708
			end -- 708
		elseif p.phase == "prologue-wait" then -- 710
			self:triggerOnce("p1_call", {"D35", "D36"}, true) -- 711
		elseif p.phase == "prologue-give" then -- 712
			self:triggerOnce("p2_give", {"D01", "D02", "D03"}, true) -- 714
		elseif p.phase == "prologue-follow" then -- 715
			if interactPressed and px >= ox + 420 and px <= ox + 560 and math.abs(p.player.y) < 20 then -- 717
				self:triggerOnce("p3_well", {"D21", "D22"}, true) -- 718
			end -- 718
			if interactPressed and px <= ox + 175 and math.abs(p.player.y) < 20 then -- 721
				self:triggerOnce("opt_pinwheel", {"OPT_PINWHEEL"}, true) -- 722
			end -- 722
		end -- 722
		return -- 725
	end -- 725
	if key == "s1-crossroad" then -- 728
		if px < ox + 260 then -- 729
			self:triggerOnce("s1_standoff", {"D23", "D24"}) -- 730
		elseif px >= ox + 380 and self.activeLine ~= nil and self.activeLine.id == "D23" then -- 731
			self:setActiveLine(nil) -- 733
			self.queuedLines = {} -- 734
		end -- 734
		if px >= ox + 920 then -- 736
			self:triggerOnce("s1_after_fight", {"D40", "D41"}) -- 737
		end -- 737
		return -- 739
	end -- 739
	if key == "s2-drygoods" then -- 742
		local boardOpen = false -- 743
		local bi = 0 -- 744
		do -- 744
			bi = 0 -- 745
			while bi < #p.boxes do -- 745
				if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then -- 746
					boardOpen = true -- 747
					break -- 748
				end -- 748
				bi = bi + 1 -- 745
			end -- 745
		end -- 745
		if not boardOpen and px >= ox + 290 and px <= ox + 520 then -- 751
			self:triggerOnce("s2_hint_board", {"D05"}) -- 752
		end -- 752
		if boardOpen and not self.lastS2BoardOpen then -- 754
			self:showMuteCaption("boardDrop", 2) -- 755
			self:triggerOnce("s2_board_drop", {"D42"}, true) -- 756
		end -- 756
		if boardOpen and interactPressed and px >= ox + 470 and px <= ox + 640 and math.abs(p.player.y) < 20 then -- 759
			self:triggerOnce("opt_shadowdisc", {"OPT_SHADOWDISC"}, true) -- 760
		end -- 760
		if interactPressed and px >= ox + 1280 and px <= ox + 1440 and math.abs(p.player.y) < 20 then -- 763
			self:triggerOnce("opt_needlebox", {"OPT_NEEDLEBOX"}, true) -- 764
		end -- 764
		self.lastS2BoardOpen = boardOpen -- 766
		return -- 767
	end -- 767
	if key == "s3-archway" then -- 770
		if px >= ox + 660 and p.partner.alive and math.abs(p.partner.x - px) <= 150 then -- 771
			self:triggerOnce("s3_rejoin", {"D06"}) -- 772
		end -- 772
		return -- 774
	end -- 774
	if key == "c1-yard" then -- 777
		if px >= ox + 220 and px <= ox + 640 then -- 778
			self:triggerOnce("c1_enter", {"C1A", "C1B"}) -- 779
		end -- 779
		local latchRaised = p.run.c1Latch == true -- 781
		if latchRaised and not self.lastC1LatchRaised then -- 782
			self:showMuteCaption("latchOpen", 2) -- 783
			self:triggerOnce("c1_latch", {"C1C"}, true) -- 784
		end -- 784
		self.lastC1LatchRaised = latchRaised -- 786
		return -- 787
	end -- 787
	if key == "c2-granary" then -- 790
		if not p.cartDocked and px >= ox + 260 then -- 791
			self:triggerOnce("c2_groove", {"D07", "D43"}) -- 792
		end -- 792
		if p.cartDocked and not self.lastCartDocked then -- 794
			self:showMuteCaption("latchOpen", 2) -- 795
			self:triggerOnce("c2_docked", {"D08"}, true) -- 796
		end -- 796
		self.lastCartDocked = p.cartDocked -- 798
		return -- 799
	end -- 799
	if key == "gate" then -- 802
		if p.phase == "gate-idle" then -- 803
			self.gateHoldCleared = false -- 804
			self:triggerOnce("g1_winch", {"D59", "D60"}) -- 806
		elseif p.phase == "gate-hold" then -- 807
			if not self.gateHoldCleared then -- 809
				self.gateHoldCleared = true -- 810
				self:setActiveLine(nil) -- 811
				self.queuedLines = {} -- 812
			end -- 812
			if p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp then -- 814
				self:triggerOnce("g2_wound", {"GATE_WOUND", "GATE_WOUND_XM", "GATE_WOUND_ZS"}, true) -- 815
			end -- 815
		elseif p.phase == "gate-send" then -- 817
			local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 819
			self:triggerOnce("g3_farewell", gateWounded and ({"D10", "GATE_SEND_CHILD_XM", "GATE_SEND_CHILD_ZS"}) or ({"D10", "D45"}), true) -- 820
		elseif p.phase == "gate-farewell" or p.phase == "gate-count" then -- 825
			if self.activeLine ~= nil then -- 827
				self:setActiveLine(nil) -- 828
				self.queuedLines = {} -- 829
			end -- 829
		elseif p.phase == "gate-wait" then -- 831
			self:triggerOnce("g4_reunion_call", {"D48", "D49"}, true) -- 832
		elseif p.phase == "gate-hand" then -- 833
			if self.activeLine ~= nil then -- 834
				self:setActiveLine(nil) -- 835
				self.queuedLines = {} -- 836
			end -- 836
		end -- 836
		return -- 839
	end -- 839
	if key == "gatepath" then -- 842
		self:triggerOnce("g06_north", {"G06A", "G06B"}) -- 843
		local carryingNow = p.phase == "gatepath-carry" or p.carryOn -- 844
		if carryingNow and not self.lastGatepathCarry then -- 845
			self:triggerOnce("g06_carry", {"G06C", "D51", "D52"}, true) -- 846
		end -- 846
		self.lastGatepathCarry = carryingNow -- 848
		return -- 849
	end -- 849
	if key == "escort1" then -- 853
		if px >= ox + 170 and px <= ox + 460 then -- 854
			self:triggerOnce("e1_start", {"E1A", "E1B"}) -- 855
		end -- 855
		return -- 857
	end -- 857
	if key == "escort2" then -- 860
		if px >= ox + 220 and px <= ox + 520 then -- 861
			self:triggerOnce("e2_granary", {"E2A", "E2B"}) -- 862
		end -- 862
		return -- 864
	end -- 864
	if key == "escort3" then -- 867
		if px >= ox + 440 and px <= ox + 710 then -- 868
			self:triggerOnce("e3_bench_rest", {"E3A", "E3B"}) -- 869
		end -- 869
		if events ~= nil and events.benchCrafted then -- 871
			local lineId = p.run.story.craftedWeapon == "lantern_gun" and "E3C_LANTERN" or "E3C" -- 872
			self:triggerOnce("e3_bench_crafted", {lineId}, true) -- 873
		end -- 873
		return -- 875
	end -- 875
	if key == "escort4" then -- 878
		if px >= ox + 190 and px <= ox + 460 then -- 879
			self:triggerOnce("e4_cliff", {"E4A", "E4B"}) -- 880
		end -- 880
		return -- 882
	end -- 882
	if key == "escort5" then -- 885
		if px >= ox + 180 and px <= ox + 420 then -- 886
			self:triggerOnce("e5_dawn", {"E5A", "E5B"}) -- 887
		end -- 887
		return -- 889
	end -- 889
	if key == "outside" then -- 892
		if not p.cartDocked and px >= ox + 170 and px <= ox + 280 then -- 894
			self:triggerOnce("o1_gate_silent", {"O1_GATE_SILENT"}) -- 895
		end -- 895
		local redClothBeat = events ~= nil and __TS__ArraySome( -- 897
			events.storyBeats, -- 897
			function(____, b) return b.beat == "red_cart_memory" end -- 897
		) -- 897
		if redClothBeat then -- 898
			self:triggerOnce("o2_red_cloth", {"O2_RED_CLOTH"}, true) -- 899
		end -- 899
		if px >= ox + 760 and px <= ox + 1020 then -- 901
			self:triggerOnce("o3_salt_wind", {"O3_WIND"}) -- 902
		end -- 902
		if interactPressed and px >= ox + 830 and px <= ox + 950 and math.abs(p.player.y) < 20 then -- 904
			self:triggerOnce("opt_shell", {"OPT_SHELL"}, true) -- 905
		end -- 905
		return -- 907
	end -- 907
	if key == "village" then -- 910
		if not p.passed and px >= ox + 170 and px <= ox + 420 then -- 912
			self:triggerOnce("v1_scav_motives", {"V1_SCAV"}) -- 913
		end -- 913
		if not p.passed and p.player.crouch and px >= ox + 296 and px <= ox + 420 then -- 916
			if not self.triggeredBeats.v2_undertable_fear then -- 917
				self:showMuteCaption("knockTwo", 1.8) -- 918
			end -- 918
			self:triggerOnce("v2_undertable_fear", {"V2_UNDERTABLE"}) -- 920
		end -- 920
		if p.passed and px >= ox + 550 and px <= ox + 690 then -- 923
			self:triggerOnce("v3_grate_ask", {"D27", "D28", "D29", "V3_DENIAL"}, true) -- 924
		end -- 924
		return -- 926
	end -- 926
	if key == "forest" then -- 929
		if px >= ox + 680 and px <= ox + 1080 then -- 931
			self:triggerOnce("f2_forest_lonely", {"F2_LONELY"}) -- 932
		end -- 932
		local waterBeat = events ~= nil and __TS__ArraySome( -- 935
			events.storyBeats, -- 935
			function(____, b) return b.beat == "water_lantern" end -- 935
		) -- 935
		if waterBeat or px >= ox + 1190 then -- 936
			self:triggerOnce("f4_creek_lamp", {"F4_CREEK"}) -- 937
		end -- 937
		if interactPressed and px >= ox + 300 and px <= ox + 400 and p.player.crouch then -- 939
			self:triggerOnce("opt_hollow", {"OPT_HOLLOW"}, true) -- 940
		end -- 940
		return -- 942
	end -- 942
	if key == "tower" then -- 945
		if p.phase == "tower-wait" and interactPressed and px >= ox + 300 and px <= ox + 385 then -- 947
			self:triggerOnce("opt_lantern", {"OPT_LANTERN"}, true) -- 948
		elseif p.phase == "tower-enter" then -- 949
			self:triggerOnce("t2_knock", {"D14", "D15"}, true) -- 951
		elseif p.phase == "tower-desk" then -- 952
			if p.storyRoute == "soldier" then -- 953
				self:triggerOnce("t3_soldier_talk", { -- 954
					"D53", -- 954
					"D54", -- 954
					"D16", -- 954
					"D17", -- 954
					"D63", -- 954
					"D64" -- 954
				}) -- 954
			else -- 954
				self:triggerOnce("t3_child_talk", {"D16", "D17", "D63", "D64"}) -- 957
			end -- 957
		elseif p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 then -- 959
			self:triggerOnce("t3_reunion_end", {"D55", "D56", "D65"}, true) -- 961
		end -- 961
	end -- 961
end -- 482
function NarrativeRenderer.prototype.speakerWorldX(self, p, line) -- 966
	local sp = speakerIdOf(line) -- 967
	if sp == "zhoushu" then -- 968
		if not p.childMode then -- 969
			return p.player.x -- 969
		end -- 969
		return p.partner.alive and p.partner.x or nil -- 970
	end -- 970
	if sp == "xiaoman" then -- 972
		if p.childMode then -- 973
			return p.player.x -- 973
		end -- 973
		if p.carryOn then -- 974
			return p.player.x -- 974
		end -- 974
		return p.partner.alive and p.partner.x or p.player.x -- 975
	end -- 975
	if sp == "raider" then -- 977
		local bestX -- 978
		local bestDist = 1000000000 -- 979
		local i = 0 -- 980
		do -- 980
			i = 0 -- 981
			while i < #p.enemies do -- 981
				local e = p.enemies[i + 1] -- 982
				if e.alive then -- 983
					local d = math.abs(e.x - p.player.x) -- 984
					if d < bestDist then -- 985
						bestDist = d -- 986
						bestX = e.x -- 987
					end -- 987
				end -- 987
				i = i + 1 -- 981
			end -- 981
		end -- 981
		return bestX -- 991
	end -- 991
	if sp == "scavenger" then -- 993
		return p.scavX > 0 and p.scavX or p.ox + 520 -- 994
	end -- 994
	if sp == "guard" then -- 996
		return p.ox + 600 -- 997
	end -- 997
	return nil -- 999
end -- 966
function NarrativeRenderer.prototype.update(self, dt, p, events, interactPressed, audio) -- 1002
	if interactPressed == nil then -- 1002
		interactPressed = false -- 1002
	end -- 1002
	self.time = self.time + dt -- 1003
	if self.lastRoomKey ~= p.room.key then -- 1004
		self:onEnterRoom(p.room.key) -- 1005
	end -- 1005
	if self.muteCaptionT > 0 then -- 1007
		self.muteCaptionT = math.max(0, self.muteCaptionT - dt) -- 1008
	end -- 1008
	if events ~= nil and (events.shotFired or events.playerHit) then -- 1010
		self.recentShotT = 1.6 -- 1011
	elseif self.recentShotT > 0 then -- 1012
		self.recentShotT = math.max(0, self.recentShotT - dt) -- 1013
	end -- 1013
	if p:isStoryDialogActive() then -- 1017
		local curId = p:getCurrentStoryDialogId() -- 1018
		local d = dialogueById(curId) -- 1019
		self.storyDialogLine = d -- 1020
		local cueTag = (((p.storyDialogKey .. "#") .. tostring(p.storyDialogIdx)) .. ":") .. curId -- 1021
		if audio ~= nil and cueTag ~= self.lastStoryDialogCueKey then -- 1022
			self.lastStoryDialogCueKey = cueTag -- 1023
			if d ~= nil and d.voiced ~= true then -- 1024
				audio:playDialogueCue( -- 1025
					speakerIdOf(d), -- 1025
					self:speakerWorldX(p, d), -- 1025
					d.urgent == true -- 1025
				) -- 1025
			end -- 1025
		end -- 1025
		local target = 0.65 -- 1028
		self.letterbox = self.letterbox + (target - self.letterbox) * math.min(1, dt * 5) -- 1029
		if self.bannerT > 0 then -- 1030
			self.bannerT = math.max(0, self.bannerT - dt) -- 1031
		end -- 1031
		if self.wipeT > 0 then -- 1033
			self.wipeT = math.max(0, self.wipeT - dt * 2.4) -- 1034
		end -- 1034
		return -- 1036
	end -- 1036
	self.lastStoryDialogCueKey = "" -- 1038
	self.storyDialogLine = nil -- 1039
	if self.activeLine ~= nil then -- 1041
		local holdBark = dialogueTierOf(self.activeLine) == "bark" and self.activeLine.urgent ~= true and self:isCombatHot(p) -- 1042
		if not holdBark then -- 1045
			self.activeLineElapsed = self.activeLineElapsed + dt -- 1046
			self.activeLineT = self.activeLineT - dt -- 1047
			if self.activeLineT <= 0 then -- 1048
				local next = table.remove(self.queuedLines, 1) -- 1049
				self:setActiveLine(next) -- 1050
			end -- 1050
		end -- 1050
	end -- 1050
	self:stepScriptedBeats(p, events, interactPressed) -- 1054
	if audio ~= nil and self.activeLine ~= nil and self.activeLineSeq ~= self.lastCuedSeq then -- 1057
		self.lastCuedSeq = self.activeLineSeq -- 1058
		if self.activeLine.voiced ~= true then -- 1059
			audio:playDialogueCue( -- 1060
				speakerIdOf(self.activeLine), -- 1061
				self:speakerWorldX(p, self.activeLine), -- 1062
				self.activeLine.urgent == true -- 1063
			) -- 1063
		end -- 1063
	end -- 1063
	local wantCinema = (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-give" or (p.room.key == "gate" or p.room.key == "city_night") and (p.phase == "gate-farewell" or p.phase == "gate-count" or p.phase == "gate-wait" or p.phase == "gate-hand") or p.reloadOpen or (p.room.key == "tower" or p.room.key == "museum") and p.phase ~= "tower-wait" -- 1068
	local target = wantCinema and 1 or 0 -- 1073
	self.letterbox = self.letterbox + (target - self.letterbox) * math.min(1, dt * 4.5) -- 1074
	if p.room.key == "tower" and p.phase ~= "tower-wait" then -- 1077
		self.bannerT = 0 -- 1078
	end -- 1078
	if p.room.key == "prologue" or p.room.key == "city_night" then -- 1080
		if self.lastProloguePhase == "prologue-give" and p.phase == "prologue-follow" then -- 1081
			self.notePeekT = 2.8 -- 1083
		end -- 1083
		self.lastProloguePhase = p.phase -- 1085
	end -- 1085
	if self.notePeekT > 0 then -- 1087
		self.notePeekT = math.max(0, self.notePeekT - dt) -- 1088
	end -- 1088
	if self.bannerT > 0 then -- 1090
		self.bannerT = math.max(0, self.bannerT - dt) -- 1091
	end -- 1091
	if self.wipeT > 0 then -- 1093
		self.wipeT = math.max(0, self.wipeT - dt * 2.4) -- 1094
	end -- 1094
	if self.guideChangeT > 0 then -- 1096
		self.guideChangeT = math.max(0, self.guideChangeT - dt) -- 1097
	end -- 1097
	if self.roleSwitchT > 0 then -- 1099
		self.roleSwitchT = math.max(0, self.roleSwitchT - dt) -- 1100
	end -- 1100
end -- 1002
function NarrativeRenderer.prototype.draw(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, cam, uiScale, worldPromptActive, in3D, hasRouteTrackTop, precomputedGuide) -- 1104
	if assistHintsEnabled == nil then -- 1113
		assistHintsEnabled = true -- 1113
	end -- 1113
	if inputMode == nil then -- 1114
		inputMode = "kbm" -- 1114
	end -- 1114
	if gamepadLayout == nil then -- 1115
		gamepadLayout = "xbox" -- 1115
	end -- 1115
	if safe == nil then -- 1116
		safe = ZERO_SAFE_INSETS -- 1116
	end -- 1116
	if uiScale == nil then -- 1118
		uiScale = 1 -- 1118
	end -- 1118
	if worldPromptActive == nil then -- 1119
		worldPromptActive = false -- 1119
	end -- 1119
	if in3D == nil then -- 1120
		in3D = false -- 1120
	end -- 1120
	if hasRouteTrackTop == nil then -- 1121
		hasRouteTrackTop = false -- 1121
	end -- 1121
	if self.letterbox > 0.01 then -- 1125
		local barH = math.floor(70 * self.letterbox + 0.5) -- 1126
		uiDraw:drawRect( -- 1127
			Rect(0, h - barH, w, barH), -- 1127
			Color(8, 10, 16, 242) -- 1127
		) -- 1127
		uiDraw:drawRect( -- 1128
			Rect(0, 0, w, barH), -- 1128
			Color(8, 10, 16, 242) -- 1128
		) -- 1128
		uiInkDraw:drawSegment( -- 1129
			Vec2(0, h - barH), -- 1129
			Vec2(w, h - barH), -- 1129
			0.7, -- 1129
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 1129
		) -- 1129
		uiInkDraw:drawSegment( -- 1130
			Vec2(0, barH), -- 1130
			Vec2(w, barH), -- 1130
			0.7, -- 1130
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 1130
		) -- 1130
	end -- 1130
	if not in3D and (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-count" then -- 1134
		self:drawGateCountOverlay( -- 1135
			uiDraw, -- 1135
			uiInkDraw, -- 1135
			art, -- 1135
			texts, -- 1135
			p, -- 1135
			w, -- 1135
			h -- 1135
		) -- 1135
	end -- 1135
	local showRegistry = not in3D and p.room.key == "tower" and (p.phase == "tower-end" or p.phase == "tower-given" and p.phaseTick >= 120) -- 1139
	if showRegistry then -- 1140
		self:drawTowerRegistryCard( -- 1141
			uiDraw, -- 1141
			uiInkDraw, -- 1141
			uiGlow, -- 1141
			art, -- 1141
			texts, -- 1141
			p, -- 1141
			w, -- 1141
			h, -- 1141
			assistHintsEnabled, -- 1141
			inputMode, -- 1141
			gamepadLayout -- 1141
		) -- 1141
	end -- 1141
	if not p.paused and not showRegistry then -- 1145
		if p:isStoryDialogActive() then -- 1146
			self:drawInteractiveStoryDialog( -- 1147
				uiDraw, -- 1147
				uiInkDraw, -- 1147
				uiGlow, -- 1147
				art, -- 1147
				texts, -- 1147
				p, -- 1147
				w, -- 1147
				h, -- 1147
				inputMode, -- 1147
				gamepadLayout, -- 1147
				safe -- 1147
			) -- 1147
		else -- 1147
			if cam ~= nil and self.letterbox < 0.35 then -- 1149
				self:drawDiscoveryMarkers( -- 1150
					uiDraw, -- 1150
					uiInkDraw, -- 1150
					uiGlow, -- 1150
					art, -- 1150
					texts, -- 1150
					p, -- 1150
					cam, -- 1150
					uiScale, -- 1150
					assistHintsEnabled, -- 1150
					inputMode, -- 1150
					gamepadLayout, -- 1150
					w, -- 1150
					h, -- 1150
					safe -- 1150
				) -- 1150
			end -- 1150
			self:drawGuidanceStrip( -- 1152
				uiDraw, -- 1152
				uiInkDraw, -- 1152
				uiGlow, -- 1152
				art, -- 1152
				texts, -- 1152
				p, -- 1152
				w, -- 1152
				h, -- 1152
				assistHintsEnabled, -- 1152
				inputMode, -- 1152
				gamepadLayout, -- 1152
				safe, -- 1152
				hasRouteTrackTop, -- 1152
				precomputedGuide -- 1152
			) -- 1152
			self:drawDialogueStrip( -- 1153
				uiDraw, -- 1153
				uiInkDraw, -- 1153
				uiGlow, -- 1153
				art, -- 1153
				texts, -- 1153
				p, -- 1153
				w, -- 1153
				h, -- 1153
				inputMode, -- 1153
				safe, -- 1153
				cam, -- 1153
				uiScale, -- 1153
				worldPromptActive -- 1153
			) -- 1153
			if self.notePeekT > 0 and (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-follow" then -- 1154
				self:drawNeedleNotePeek( -- 1155
					uiDraw, -- 1155
					uiInkDraw, -- 1155
					art, -- 1155
					texts, -- 1155
					w, -- 1155
					h, -- 1155
					safe -- 1155
				) -- 1155
			end -- 1155
		end -- 1155
	end -- 1155
	if self.bannerT > 0 and not p.paused and not p:isStoryDialogActive() then -- 1161
		self:drawAreaBanner( -- 1162
			uiDraw, -- 1162
			uiInkDraw, -- 1162
			art, -- 1162
			texts, -- 1162
			p.room.key, -- 1162
			w, -- 1162
			h, -- 1162
			safe -- 1162
		) -- 1162
	end -- 1162
	if self.wipeT > 0.01 then -- 1166
		local k = math.min(1, self.wipeT * (in3D and 0.95 or 1.15)) -- 1167
		local a = math.floor((in3D and 196 or 255) * k * k + 0.5) -- 1168
		uiDraw:drawRect( -- 1169
			Rect(0, 0, w, h), -- 1169
			Color(9, 11, 17, a) -- 1169
		) -- 1169
		if not in3D then -- 1170
			art:tryPlace( -- 1171
				"ink_petal_mist", -- 1171
				"wipe_mist", -- 1171
				w * 0.5, -- 1171
				h * 0.5, -- 1171
				w * 0.65, -- 1171
				h * 0.65, -- 1171
				{ -- 1171
					color = toColor(PALETTE.inkMist), -- 1172
					opacity = 0.2 * self.wipeT, -- 1172
					layer = 5 -- 1172
				} -- 1172
			) -- 1172
		end -- 1172
	end -- 1172
end -- 1104
function NarrativeRenderer.prototype.drawCutsceneDialogue(self, uiDraw, uiInkDraw, art, texts, p, w, h, safe, uiGlow) -- 1183
	if safe == nil then -- 1191
		safe = ZERO_SAFE_INSETS -- 1191
	end -- 1191
	if p.paused then -- 1194
		return -- 1195
	end -- 1195
	local key = p.room.key -- 1197
	local allowDialogue = (key == "prologue" or key == "city_night") and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide" and self.activeLine ~= nil and self.activeLine.id == "D34" or p.phase == "prologue-give") or (key == "gate" or key == "city_night") and p.phase == "gate-wait" or key == "tower" and p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 -- 1198
	local cx = w * 0.5 -- 1208
	local cy = ((key == "gate" or key == "city_night") and p.phase == "gate-wait" and 78 or 54) + safe.bottom * 0.5 -- 1209
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 1211
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 1212
		local capY = cy + 52 -- 1213
		drawSilkVeil( -- 1214
			uiDraw, -- 1214
			art, -- 1214
			"cut_mute_veil", -- 1214
			cx, -- 1214
			capY, -- 1214
			172, -- 1214
			26, -- 1214
			PALETTE.inkWarm, -- 1214
			0.76 * capAlpha, -- 1214
			0 -- 1214
		) -- 1214
		texts:put( -- 1215
			"xs", -- 1215
			self.muteCaption, -- 1215
			cx, -- 1215
			capY, -- 1215
			toColor(PALETTE.amberCore), -- 1215
			0.5, -- 1215
			0.5, -- 1215
			"Center", -- 1215
			1.4, -- 1215
			0.94 * capAlpha, -- 1215
			0.08 -- 1215
		) -- 1215
	end -- 1215
	if not allowDialogue or self.activeLine == nil then -- 1218
		return -- 1219
	end -- 1219
	self.lastRenderMode = "cinematic" -- 1221
	local sp = speakerIdOf(self.activeLine) -- 1222
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1223
	____exports.drawCinematicDialoguePanel( -- 1224
		uiDraw, -- 1224
		uiInkDraw, -- 1224
		uiGlow, -- 1224
		art, -- 1224
		texts, -- 1224
		{ -- 1224
			speaker = sp, -- 1225
			who = self.activeLine.who, -- 1226
			text = self.activeLine.text, -- 1227
			urgent = self.activeLine.urgent == true, -- 1228
			alpha = fadeOut, -- 1229
			elapsed = self.activeLineElapsed, -- 1230
			cx = cx, -- 1231
			cy = cy, -- 1232
			maxW = w - 56 - safe.left - safe.right, -- 1233
			slotPrefix = "cut_dlg", -- 1234
			pulsePhase = self.time -- 1235
		} -- 1235
	) -- 1235
end -- 1183
function NarrativeRenderer.prototype.isCombatNoiseFlash(self, fl) -- 1240
	return fl == "命中" or fl == "打空" or fl == "翻滚" or fl == "翻滚结束" or (string.find(fl, "敌兵出现", nil, true) or 0) - 1 == 0 or (string.find(fl, "盾面挡下", nil, true) or 0) - 1 == 0 -- 1241
end -- 1240
function NarrativeRenderer.prototype.isKeyHintSegment(self, seg) -- 1249
	return (string.find(seg, "按 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "点 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Shift", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Ctrl", nil, true) or 0) - 1 >= 0 or (string.find(seg, "A/D", nil, true) or 0) - 1 >= 0 or (string.find(seg, "限时", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 再玩", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拉开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 敲", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 递", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 送", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 交", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拿", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 选", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 1", nil, true) or 0) - 1 >= 0 -- 1250
end -- 1249
function NarrativeRenderer.prototype.stripKeyHintClause(self, fl) -- 1272
	if not self:isKeyHintSegment(fl) then -- 1273
		return fl -- 1274
	end -- 1274
	local parts = __TS__StringSplit(fl, " · ") -- 1276
	if #parts <= 1 then -- 1277
		return "" -- 1278
	end -- 1278
	local kept = {} -- 1280
	local i = 0 -- 1281
	do -- 1281
		i = 0 -- 1282
		while i < #parts do -- 1282
			local seg = __TS__StringTrim(parts[i + 1]) -- 1283
			if seg ~= "" and not self:isKeyHintSegment(seg) then -- 1284
				kept[#kept + 1] = seg -- 1285
			end -- 1285
			i = i + 1 -- 1282
		end -- 1282
	end -- 1282
	return table.concat(kept, " · ") -- 1288
end -- 1272
function NarrativeRenderer.prototype.splitInlineKeySegments(self, text) -- 1291
	local out = {} -- 1292
	local cursor = 0 -- 1293
	while cursor < #text do -- 1294
		local lb = (string.find( -- 1295
			text, -- 1295
			"[", -- 1295
			math.max(cursor + 1, 1), -- 1295
			true -- 1295
		) or 0) - 1 -- 1295
		if lb < 0 then -- 1296
			out[#out + 1] = { -- 1297
				isKey = false, -- 1297
				value = __TS__StringSlice(text, cursor) -- 1297
			} -- 1297
			break -- 1298
		end -- 1298
		local rb = (string.find( -- 1300
			text, -- 1300
			"]", -- 1300
			math.max(lb + 1 + 1, 1), -- 1300
			true -- 1300
		) or 0) - 1 -- 1300
		if rb < 0 or rb - lb - 1 <= 0 or rb - lb - 1 > 16 then -- 1301
			out[#out + 1] = { -- 1302
				isKey = false, -- 1302
				value = __TS__StringSlice(text, cursor) -- 1302
			} -- 1302
			break -- 1303
		end -- 1303
		if lb > cursor then -- 1305
			out[#out + 1] = { -- 1306
				isKey = false, -- 1306
				value = __TS__StringSlice(text, cursor, lb) -- 1306
			} -- 1306
		end -- 1306
		out[#out + 1] = { -- 1308
			isKey = true, -- 1308
			value = __TS__StringSlice(text, lb + 1, rb) -- 1308
		} -- 1308
		cursor = rb + 1 -- 1309
	end -- 1309
	return out -- 1311
end -- 1291
function NarrativeRenderer.prototype.measureInlineSegments(self, segs, fontSize) -- 1314
	local total = 0 -- 1315
	local i = 0 -- 1316
	do -- 1316
		i = 0 -- 1317
		while i < #segs do -- 1317
			local seg = segs[i + 1] -- 1318
			if seg.isKey then -- 1319
				total = total + (math.max( -- 1320
					24, -- 1320
					visualTextWidth(seg.value, 14) + 14 -- 1320
				) + 6) -- 1320
			else -- 1320
				total = total + visualTextWidth(seg.value, fontSize) -- 1322
			end -- 1322
			i = i + 1 -- 1317
		end -- 1317
	end -- 1317
	return total -- 1325
end -- 1314
function NarrativeRenderer.prototype.drawInlineSegments(self, uiInkDraw, texts, segs, startX, cy, bucket, fontSize, accent, textCol, alpha, urgent) -- 1328
	local x = startX -- 1341
	local i = 0 -- 1342
	do -- 1342
		i = 0 -- 1343
		while i < #segs do -- 1343
			local seg = segs[i + 1] -- 1344
			if seg.isKey then -- 1345
				local kw = math.max( -- 1346
					24, -- 1346
					visualTextWidth(seg.value, 14) + 14 -- 1346
				) -- 1346
				drawSilkKeycap( -- 1347
					uiInkDraw, -- 1347
					texts, -- 1347
					x + 3, -- 1347
					cy - 10, -- 1347
					kw, -- 1347
					20, -- 1347
					seg.value, -- 1347
					accent, -- 1347
					alpha, -- 1347
					urgent -- 1347
				) -- 1347
				x = x + (kw + 6) -- 1348
			elseif seg.value ~= "" then -- 1349
				texts:put( -- 1350
					bucket, -- 1350
					seg.value, -- 1350
					x, -- 1350
					cy, -- 1350
					toColor(textCol), -- 1350
					0, -- 1350
					0.5, -- 1350
					"Left", -- 1350
					0.4, -- 1350
					0.98 * alpha, -- 1350
					0.12 -- 1350
				) -- 1350
				x = x + visualTextWidth(seg.value, fontSize) -- 1351
			end -- 1351
			i = i + 1 -- 1343
		end -- 1343
	end -- 1343
end -- 1328
function NarrativeRenderer.prototype.drawPrologueEscapeGuide(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe, guide) -- 1357
	self:drawGuidanceStrip( -- 1371
		uiDraw, -- 1371
		uiInkDraw, -- 1371
		uiGlow, -- 1371
		art, -- 1371
		texts, -- 1371
		p, -- 1371
		w, -- 1371
		h, -- 1371
		true, -- 1371
		inputMode, -- 1371
		gamepadLayout, -- 1371
		safe, -- 1371
		false, -- 1371
		guide, -- 1371
		true -- 1371
	) -- 1371
end -- 1357
function NarrativeRenderer.prototype.drawGuidanceStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, hasRouteTrackTop, precomputedGuide, ignoreLetterbox) -- 1381
	if hasRouteTrackTop == nil then -- 1394
		hasRouteTrackTop = false -- 1394
	end -- 1394
	if ignoreLetterbox == nil then -- 1396
		ignoreLetterbox = false -- 1396
	end -- 1396
	if not ignoreLetterbox and self.letterbox > 0.45 then -- 1398
		return -- 1399
	end -- 1399
	if p.craftBench.active or p.reloadOpen and p.room.key ~= "tutorial" then -- 1401
		return -- 1402
	end -- 1402
	local guide = self:resolveGuideWithFlash(p, assistHintsEnabled, precomputedGuide) -- 1404
	if guide.headline == "" then -- 1405
		return -- 1406
	end -- 1406
	local text = assistHintsEnabled and getActiveTarget():adaptHintSentence(guide.headline, inputMode, gamepadLayout) or guide.headline -- 1408
	local hasGateTopHud = (p.room.key == "gate" or p.room.key == "city_night") and (p.phase == "gate-idle" or p.phase == "gate-hold" or p.phase == "gate-wait" or p.phase == "gate-hand") -- 1412
	local hasTalentTopHud = #p:getStoryTalentOffers() > 0 and not p.craftBench.active and not p.reloadOpen -- 1414
	if hasTalentTopHud and not guide.urgent then -- 1415
		return -- 1416
	end -- 1416
	local cx = w * 0.5 -- 1419
	local topOffset = hasGateTopHud and 114 or (hasRouteTrackTop and 74 or 46) -- 1420
	local alpha = self.bannerT > 1.8 and not guide.urgent and 0.58 or 0.96 -- 1421
	if not assistHintsEnabled then -- 1424
		local cy = h - topOffset - safe.top -- 1425
		local hasCue = guide.cue ~= "" -- 1426
		local textW = visualTextWidth(text, 15) -- 1427
		local contentW = textW + (hasCue and 36 or 0) -- 1428
		local stripW = math.min( -- 1429
			w - 360 - safe.left - safe.right, -- 1429
			math.max(240, contentW + 76) -- 1429
		) -- 1429
		drawSilkVeil( -- 1430
			uiDraw, -- 1430
			art, -- 1430
			"guide_top_veil", -- 1430
			cx, -- 1430
			cy, -- 1430
			stripW, -- 1430
			30, -- 1430
			guide.urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 1430
			0.68 * alpha, -- 1430
			-1 -- 1430
		) -- 1430
		drawHairline( -- 1431
			uiInkDraw, -- 1431
			art, -- 1431
			"guide_top_line", -- 1431
			cx, -- 1431
			cy + 13, -- 1431
			stripW * 0.56, -- 1431
			guide.urgent and PALETTE.rouge or PALETTE.silkDim, -- 1431
			(guide.urgent and 0.64 or 0.34) * alpha, -- 1431
			false, -- 1431
			2 -- 1431
		) -- 1431
		if hasCue then -- 1432
			local startX = cx - contentW * 0.5 -- 1433
			local cueCol = guide.urgent and PALETTE.rouge or (p.childMode and PALETTE.amber or PALETTE.cyan) -- 1434
			drawBlossomDot( -- 1435
				uiInkDraw, -- 1435
				art, -- 1435
				"guide_cue_dot", -- 1435
				startX + 4, -- 1435
				cy, -- 1435
				8, -- 1435
				cueCol, -- 1435
				0.88 * alpha, -- 1435
				4 -- 1435
			) -- 1435
			texts:put( -- 1436
				"xs", -- 1436
				guide.cue, -- 1436
				startX + 18, -- 1436
				cy, -- 1436
				toColor(guide.urgent and PALETTE.crimsonCore or cueCol), -- 1436
				0.5, -- 1436
				0.5, -- 1436
				"Center", -- 1436
				0, -- 1436
				0.94 * alpha, -- 1436
				0.08 -- 1436
			) -- 1436
			uiInkDraw:drawSegment( -- 1437
				Vec2(startX + 29, cy - 6), -- 1437
				Vec2(startX + 29, cy + 6), -- 1437
				0.65, -- 1437
				toColor(PALETTE.silkDim, 95 * alpha) -- 1437
			) -- 1437
			texts:put( -- 1438
				"xs", -- 1438
				text, -- 1438
				startX + 36, -- 1438
				cy, -- 1438
				toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1438
				0, -- 1438
				0.5, -- 1438
				"Left", -- 1438
				0.6, -- 1438
				0.94 * alpha, -- 1438
				0.08 -- 1438
			) -- 1438
		else -- 1438
			texts:put( -- 1440
				"xs", -- 1440
				text, -- 1440
				cx, -- 1440
				cy, -- 1440
				toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1440
				0.5, -- 1440
				0.5, -- 1440
				"Center", -- 1440
				0.6, -- 1440
				0.92 * alpha, -- 1440
				0.08 -- 1440
			) -- 1440
		end -- 1440
		return -- 1442
	end -- 1442
	if text ~= self.lastGuideText then -- 1446
		if self.lastGuideText ~= "" then -- 1447
			self.guideChangeT = 0.45 -- 1448
		end -- 1448
		self.lastGuideText = text -- 1450
	end -- 1450
	if self.lastActorRole ~= "" and self.lastActorRole ~= guide.actorRole then -- 1452
		self.roleSwitchT = 1.4 -- 1453
	end -- 1453
	self.lastActorRole = guide.actorRole -- 1455
	local changePop = self.guideChangeT > 0 and math.sin(self.guideChangeT / 0.45 * math.pi) or 0 -- 1457
	local cy = h - topOffset - safe.top - changePop * 3.5 -- 1458
	local isChild = guide.actorRole == "xiaoman" -- 1460
	local roleLabel = isChild and "满 · 小满" or "戍 · 周戍" -- 1461
	local roleAccent = isChild and PALETTE.amber or PALETTE.cyan -- 1462
	local cardAccent = guide.urgent and PALETTE.rouge or roleAccent -- 1463
	local roleW = 84 -- 1464
	local cueW = guide.cue ~= "" and 30 or 0 -- 1465
	local hasSteps = guide.stepProgress ~= nil and guide.stepProgress.total > 1 -- 1466
	local stepCount = hasSteps and math.min(6, guide.stepProgress.total) or 0 -- 1467
	local stepW = hasSteps and stepCount * 12 + 38 or 0 -- 1468
	local maxCardW = math.max(360, w - 410 - safe.left - safe.right) -- 1470
	local segs = self:splitInlineKeySegments(text) -- 1471
	local bucket = "sm" -- 1472
	local fontSize = 18 -- 1473
	local textW = self:measureInlineSegments(segs, fontSize) -- 1474
	local chromeW = 16 + roleW + 10 + cueW + (hasSteps and stepW + 14 or 0) + 18 -- 1475
	if chromeW + textW > maxCardW then -- 1476
		bucket = "xs" -- 1477
		fontSize = 15 -- 1478
		textW = self:measureInlineSegments(segs, fontSize) -- 1479
	end -- 1479
	local cardW = math.min( -- 1481
		maxCardW, -- 1481
		math.max(310, chromeW + textW) -- 1481
	) -- 1481
	local cardH = 40 -- 1482
	local leftX = cx - cardW * 0.5 -- 1483
	local botY = cy - cardH * 0.5 -- 1484
	local fillCol = guide.urgent and Color( -- 1487
		36, -- 1488
		16, -- 1488
		20, -- 1488
		math.floor(234 * alpha + 0.5) -- 1488
	) or Color( -- 1489
		12, -- 1489
		16, -- 1489
		24, -- 1489
		math.floor(226 * alpha + 0.5) -- 1489
	) -- 1489
	local borderCol = toColor(cardAccent, (guide.urgent and 215 or 155) * alpha) -- 1490
	uiDraw:drawRect( -- 1491
		Rect(leftX, botY, cardW, cardH), -- 1491
		fillCol, -- 1491
		1, -- 1491
		borderCol -- 1491
	) -- 1491
	uiInkDraw:drawSegment( -- 1492
		Vec2(leftX + 6, botY + cardH - 1), -- 1492
		Vec2(leftX + cardW - 6, botY + cardH - 1), -- 1492
		0.9, -- 1492
		toColor(PALETTE.moonPale, 70 * alpha) -- 1492
	) -- 1492
	uiDraw:drawRect( -- 1495
		Rect(leftX, botY, 3.5, cardH), -- 1495
		toColor(cardAccent, 242 * alpha) -- 1495
	) -- 1495
	if changePop > 0.02 then -- 1496
		fillRadialGlow( -- 1497
			uiGlow, -- 1497
			leftX + 24, -- 1497
			cy, -- 1497
			56, -- 1497
			24, -- 1497
			toColor(cardAccent, 115 * changePop * alpha), -- 1497
			Color(cardAccent.r, cardAccent.g, cardAccent.b, 0), -- 1497
			12 -- 1497
		) -- 1497
	end -- 1497
	local cursorX = leftX + 12 -- 1501
	local switchPulse = self.roleSwitchT > 0 and 0.5 + 0.5 * math.sin(self.time * 10.5) or 0 -- 1502
	local roleBoxH = 24 -- 1503
	local roleBoxY = cy - roleBoxH * 0.5 -- 1504
	local roleBg = self.roleSwitchT > 0 and toColor(roleAccent, (92 + 68 * switchPulse) * alpha) or Color( -- 1505
		20, -- 1507
		26, -- 1507
		36, -- 1507
		math.floor(218 * alpha + 0.5) -- 1507
	) -- 1507
	uiDraw:drawRect( -- 1508
		Rect(cursorX, roleBoxY, roleW, roleBoxH), -- 1508
		roleBg, -- 1508
		self.roleSwitchT > 0 and 1.5 or 0.9, -- 1508
		toColor(roleAccent, (self.roleSwitchT > 0 and 250 or 195) * alpha) -- 1508
	) -- 1508
	if self.roleSwitchT > 0 then -- 1509
		fillRadialGlow( -- 1510
			uiGlow, -- 1510
			cursorX + roleW * 0.5, -- 1510
			cy, -- 1510
			52, -- 1510
			22, -- 1510
			toColor(roleAccent, 95 * switchPulse * alpha), -- 1510
			Color(roleAccent.r, roleAccent.g, roleAccent.b, 0), -- 1510
			12 -- 1510
		) -- 1510
	end -- 1510
	texts:put( -- 1512
		"xs", -- 1512
		roleLabel, -- 1512
		cursorX + roleW * 0.5, -- 1512
		cy, -- 1512
		toColor(isChild and PALETTE.amberCore or PALETTE.cyanCore), -- 1512
		0.5, -- 1512
		0.5, -- 1512
		"Center", -- 1512
		0.6, -- 1512
		0.98 * alpha, -- 1512
		0.08 -- 1512
	) -- 1512
	cursorX = cursorX + (roleW + 10) -- 1513
	if guide.cue ~= "" then -- 1516
		drawDiamond( -- 1517
			uiInkDraw, -- 1517
			cursorX + 9, -- 1517
			cy, -- 1517
			9.5, -- 1517
			9.5, -- 1517
			Color( -- 1517
				16, -- 1517
				20, -- 1517
				30, -- 1517
				math.floor(215 * alpha + 0.5) -- 1517
			), -- 1517
			1, -- 1517
			toColor(cardAccent, 210 * alpha) -- 1517
		) -- 1517
		texts:put( -- 1518
			"xs", -- 1518
			guide.cue, -- 1518
			cursorX + 9, -- 1518
			cy, -- 1518
			toColor(guide.urgent and PALETTE.crimsonCore or cardAccent), -- 1518
			0.5, -- 1518
			0.5, -- 1518
			"Center", -- 1518
			0, -- 1518
			0.98 * alpha, -- 1518
			0.08 -- 1518
		) -- 1518
		cursorX = cursorX + cueW -- 1519
	end -- 1519
	local textCol = guide.urgent and PALETTE.crimsonCore or PALETTE.textBright -- 1523
	self:drawInlineSegments( -- 1524
		uiInkDraw, -- 1524
		texts, -- 1524
		segs, -- 1524
		cursorX, -- 1524
		cy, -- 1524
		bucket, -- 1524
		fontSize, -- 1524
		cardAccent, -- 1524
		textCol, -- 1524
		alpha, -- 1524
		guide.urgent -- 1524
	) -- 1524
	if hasSteps and guide.stepProgress ~= nil then -- 1527
		local sp = guide.stepProgress -- 1528
		local rightEnd = leftX + cardW - 12 -- 1529
		local stepStr = (tostring(sp.current) .. "/") .. tostring(sp.total) -- 1530
		texts:put( -- 1531
			"xs", -- 1531
			stepStr, -- 1531
			rightEnd, -- 1531
			cy, -- 1531
			toColor(cardAccent), -- 1531
			1, -- 1531
			0.5, -- 1531
			"Right", -- 1531
			0.4, -- 1531
			0.92 * alpha, -- 1531
			0.08 -- 1531
		) -- 1531
		local dotsRight = rightEnd - 28 -- 1532
		local k = 0 -- 1533
		do -- 1533
			k = 0 -- 1534
			while k < stepCount do -- 1534
				local dx = dotsRight - (stepCount - 1 - k) * 12 -- 1535
				local filled = k < sp.current -- 1536
				local current = k == sp.current - 1 -- 1537
				if filled then -- 1538
					drawDiamond( -- 1539
						uiInkDraw, -- 1539
						dx, -- 1539
						cy, -- 1539
						current and 4.2 or 3.4, -- 1539
						current and 4.2 or 3.4, -- 1539
						toColor(cardAccent, 240 * alpha) -- 1539
					) -- 1539
				else -- 1539
					drawDiamond( -- 1541
						uiInkDraw, -- 1541
						dx, -- 1541
						cy, -- 1541
						3.2, -- 1541
						3.2, -- 1541
						Color(0, 0, 0, 0), -- 1541
						0.9, -- 1541
						toColor(PALETTE.silkDim, 145 * alpha) -- 1541
					) -- 1541
				end -- 1541
				k = k + 1 -- 1534
			end -- 1534
		end -- 1534
	end -- 1534
end -- 1381
function NarrativeRenderer.prototype.resolveSpeakerAnchor(self, p, sp) -- 1548
	if sp == "zhoushu" then -- 1549
		if not p.childMode then -- 1550
			return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1551
		end -- 1551
		if p.partner.alive then -- 1553
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 24, depth = p.partner.depth} -- 1554
		end -- 1554
		return nil -- 1556
	end -- 1556
	if sp == "xiaoman" then -- 1558
		if p.childMode then -- 1559
			return {x = p.player.x, y = p.player.y + p.player.h + 22, depth = p.player.depth} -- 1560
		end -- 1560
		if p.carryOn then -- 1562
			return {x = p.player.x - p.player.facing * 10, y = p.player.y + p.player.h + 30, depth = p.player.depth} -- 1563
		end -- 1563
		if p.partner.alive then -- 1569
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 22, depth = p.partner.depth} -- 1570
		end -- 1570
		return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1572
	end -- 1572
	if sp == "raider" then -- 1574
		local best -- 1575
		local bestDist = 1000000000 -- 1576
		local i = 0 -- 1577
		do -- 1577
			i = 0 -- 1578
			while i < #p.enemies do -- 1578
				local e = p.enemies[i + 1] -- 1579
				if e.alive then -- 1580
					local d = math.abs(e.x - p.player.x) -- 1581
					if d < bestDist then -- 1582
						bestDist = d -- 1583
						best = {x = e.x, y = e.y + e.h + 22, depth = e.depth or 0} -- 1584
					end -- 1584
				end -- 1584
				i = i + 1 -- 1578
			end -- 1578
		end -- 1578
		return best -- 1588
	end -- 1588
	if sp == "scavenger" then -- 1590
		local sx = p.scavX > 0 and p.scavX or p.ox + 520 -- 1591
		return {x = sx, y = 84, depth = 0} -- 1592
	end -- 1592
	if sp == "guard" and p.room.key == "tower" then -- 1594
		local gx = p.phase == "tower-enter" and p.ox + 490 or p.ox + 605 -- 1595
		return {x = gx, y = 112, depth = 0} -- 1596
	end -- 1596
	return nil -- 1598
end -- 1548
function NarrativeRenderer.prototype.drawBarkBubble(self, uiDraw, uiInkDraw, uiGlow, art, texts, line, anchor, cam, uiScale, w, h, safe, worldPromptActive) -- 1606
	local sp = speakerIdOf(line) -- 1621
	local urgent = line.urgent == true -- 1622
	local accent = ____exports.speakerAccentOf(sp, urgent) -- 1623
	local enterK = math.max( -- 1624
		0, -- 1624
		math.min(1, self.activeLineElapsed / 0.14) -- 1624
	) -- 1624
	local ease = 1 - (1 - enterK) * (1 - enterK) -- 1625
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1626
	local alpha = (0.28 + 0.72 * ease) * fadeOut -- 1627
	local pt = cam:worldToScreen(anchor.x, anchor.y, anchor.depth) -- 1629
	local scale = math.max(0.25, uiScale) -- 1630
	local rawX = pt.x / scale -- 1631
	local rawY = pt.y / scale + (worldPromptActive and 42 or 0) + (1 - ease) * -6 -- 1632
	local nameLabel = line.who ~= "" and line.who or ____exports.speakerSealOf(sp) -- 1634
	local nameW = visualTextWidth(nameLabel, 15) -- 1635
	local maxBubW = math.min(w - 64 - safe.left - safe.right, 520) -- 1636
	local bodySmW = visualTextWidth(line.text, 18) -- 1637
	local useXs = nameW + bodySmW + 46 > maxBubW -- 1638
	local bodyW = useXs and visualTextWidth(line.text, 15) or bodySmW -- 1639
	local bubW = math.min( -- 1640
		maxBubW, -- 1640
		math.max(180, nameW + bodyW + 48) -- 1640
	) -- 1640
	local bubH = 42 -- 1641
	local minX = bubW * 0.5 + 22 + safe.left -- 1643
	local maxX = w - bubW * 0.5 - 22 - safe.right -- 1644
	local bx = math.max( -- 1645
		minX, -- 1645
		math.min(maxX, rawX) -- 1645
	) -- 1645
	local minY = 98 + safe.bottom -- 1646
	local maxY = h - 118 - safe.top -- 1647
	local by = math.max( -- 1648
		minY, -- 1648
		math.min(maxY, rawY + bubH * 0.5 + 12) -- 1648
	) -- 1648
	self.lastRenderMode = "bark" -- 1650
	self.lastBubbleX = bx -- 1651
	self.lastBubbleY = by -- 1652
	local leftX = bx - bubW * 0.5 -- 1654
	local botY = by - bubH * 0.5 -- 1655
	local topY = by + bubH * 0.5 -- 1656
	fillRadialGlow( -- 1659
		uiGlow, -- 1660
		bx, -- 1661
		by, -- 1662
		bubW * 0.52, -- 1663
		bubH * 0.95, -- 1664
		toColor( -- 1665
			accent, -- 1665
			math.floor(32 * alpha + 0.5) -- 1665
		), -- 1665
		toColor(accent, 0), -- 1666
		10 -- 1667
	) -- 1667
	uiDraw:drawRect( -- 1669
		Rect(leftX, botY, bubW, bubH), -- 1670
		Color( -- 1671
			10, -- 1671
			14, -- 1671
			22, -- 1671
			math.floor(234 * alpha + 0.5) -- 1671
		), -- 1671
		1.15, -- 1672
		toColor( -- 1673
			accent, -- 1673
			math.floor((urgent and 220 or 175) * alpha + 0.5) -- 1673
		) -- 1673
	) -- 1673
	drawHairline( -- 1675
		uiInkDraw, -- 1675
		art, -- 1675
		"bark_top_line", -- 1675
		bx, -- 1675
		topY, -- 1675
		bubW * 0.72, -- 1675
		accent, -- 1675
		0.72 * alpha, -- 1675
		false, -- 1675
		3 -- 1675
	) -- 1675
	local tipX = math.max( -- 1678
		leftX + 18, -- 1678
		math.min(leftX + bubW - 18, rawX) -- 1678
	) -- 1678
	uiDraw:drawPolygon( -- 1679
		{ -- 1680
			Vec2(tipX - 7, botY + 0.5), -- 1680
			Vec2(tipX + 7, botY + 0.5), -- 1680
			Vec2(tipX, botY - 8) -- 1680
		}, -- 1680
		Color( -- 1681
			10, -- 1681
			14, -- 1681
			22, -- 1681
			math.floor(234 * alpha + 0.5) -- 1681
		), -- 1681
		0.9, -- 1682
		toColor( -- 1683
			accent, -- 1683
			math.floor(175 * alpha + 0.5) -- 1683
		) -- 1683
	) -- 1683
	local padX = 14 -- 1687
	local nameX = leftX + padX -- 1688
	local divX = nameX + nameW + 9 -- 1689
	local textX = divX + 10 -- 1690
	texts:put( -- 1691
		"xs", -- 1691
		nameLabel, -- 1691
		nameX, -- 1691
		by, -- 1691
		toColor(urgent and PALETTE.crimsonCore or accent), -- 1691
		0, -- 1691
		0.5, -- 1691
		"Left", -- 1691
		0.8, -- 1691
		0.96 * alpha, -- 1691
		0.08 -- 1691
	) -- 1691
	uiInkDraw:drawSegment( -- 1692
		Vec2(divX, by - 9), -- 1692
		Vec2(divX, by + 9), -- 1692
		0.8, -- 1692
		toColor( -- 1692
			accent, -- 1692
			math.floor(115 * alpha + 0.5) -- 1692
		) -- 1692
	) -- 1692
	texts:put( -- 1693
		useXs and "xs" or "sm", -- 1694
		line.text, -- 1695
		textX, -- 1696
		by, -- 1697
		toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 1698
		0, -- 1699
		0.5, -- 1700
		"Left", -- 1701
		useXs and 0.5 or 0.7, -- 1702
		0.99 * alpha, -- 1703
		0.08 -- 1704
	) -- 1704
end -- 1606
function NarrativeRenderer.prototype.drawNeedleNotePeek(self, uiDraw, uiInkDraw, art, texts, w, h, safe) -- 1711
	local fadeIn = math.min(1, (2.8 - self.notePeekT) / 0.28) -- 1720
	local fadeOut = math.min(1, self.notePeekT / 0.55) -- 1721
	local alpha = math.max( -- 1722
		0, -- 1722
		math.min(1, fadeIn * fadeOut) -- 1722
	) -- 1722
	if alpha <= 0.02 then -- 1723
		return -- 1724
	end -- 1724
	local cardW = 276 -- 1726
	local cardH = 86 -- 1727
	local cx = w - cardW * 0.5 - 28 - safe.right -- 1728
	local cy = h - 134 - safe.top -- 1729
	local lx = cx - cardW * 0.5 -- 1730
	local by = cy - cardH * 0.5 -- 1731
	if not art:tryPlace( -- 1733
		"ink_song_paper", -- 1733
		"note_peek_paper", -- 1733
		cx, -- 1733
		cy, -- 1733
		cardW, -- 1733
		cardH, -- 1733
		{opacity = 0.94 * alpha, layer = 1} -- 1733
	) then -- 1733
		uiDraw:drawRect( -- 1734
			Rect(lx, by, cardW, cardH), -- 1734
			toColor( -- 1734
				PALETTE.xuanPaper, -- 1734
				math.floor(240 * alpha + 0.5) -- 1734
			), -- 1734
			1, -- 1734
			toColor( -- 1734
				PALETTE.rouge, -- 1734
				math.floor(145 * alpha + 0.5) -- 1734
			) -- 1734
		) -- 1734
	end -- 1734
	uiInkDraw:drawRect( -- 1736
		Rect(lx + 6, by + 6, cardW - 12, cardH - 12), -- 1736
		Color(0, 0, 0, 0), -- 1736
		0.8, -- 1736
		toColor( -- 1736
			PALETTE.rouge, -- 1736
			math.floor(118 * alpha + 0.5) -- 1736
		) -- 1736
	) -- 1736
	art:tryPlacePath( -- 1737
		"assets/art/sprites_fe.clip|tower_pouch_note", -- 1737
		"note_peek_pouch", -- 1737
		lx + 34, -- 1737
		cy, -- 1737
		42, -- 1737
		34, -- 1737
		{ -- 1737
			anchorX = 0.5, -- 1738
			anchorY = 0.5, -- 1738
			preserveAspect = true, -- 1738
			smooth = false, -- 1738
			opacity = 0.95 * alpha, -- 1738
			layer = 3 -- 1738
		} -- 1738
	) -- 1738
	local tx = lx + 64 -- 1740
	texts:put( -- 1741
		"xs", -- 1741
		"红布袋 · 托孤手书", -- 1741
		tx, -- 1741
		cy + 22, -- 1741
		toColor(PALETTE.rouge), -- 1741
		0, -- 1741
		0.5, -- 1741
		"Left", -- 1741
		1.2, -- 1741
		0.9 * alpha, -- 1741
		0 -- 1741
	) -- 1741
	texts:put( -- 1742
		"sm", -- 1742
		NEEDLE_NOTE_LINES[1], -- 1742
		tx, -- 1742
		cy - 2, -- 1742
		toColor(PALETTE.xuanInk), -- 1742
		0, -- 1742
		0.5, -- 1742
		"Left", -- 1742
		0.6, -- 1742
		0.96 * alpha, -- 1742
		0 -- 1742
	) -- 1742
	texts:put( -- 1743
		"xs", -- 1743
		"—— " .. NEEDLE_NOTE_LINES[2], -- 1743
		lx + cardW - 16, -- 1743
		cy - 24, -- 1743
		toColor(PALETTE.xuanInkSub), -- 1743
		1, -- 1743
		0.5, -- 1743
		"Right", -- 1743
		1, -- 1743
		0.88 * alpha, -- 1743
		0 -- 1743
	) -- 1743
end -- 1711
function NarrativeRenderer.prototype.drawInteractiveStoryDialog(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe) -- 1749
	local curId = p:getCurrentStoryDialogId() -- 1762
	local line = dialogueById(curId) -- 1763
	if line == nil then -- 1764
		return -- 1765
	end -- 1765
	self.lastRenderMode = "cinematic" -- 1767
	local cx = w * 0.5 -- 1768
	local touchLift = inputMode == "touch" and 28 or 0 -- 1769
	local cy = 62 + touchLift + safe.bottom * 0.5 -- 1770
	local stepNum = p.storyDialogIdx + 1 -- 1771
	local totalNum = #p.storyDialogIds -- 1772
	local ready = p.storyDialogElapsed >= 0.3 -- 1773
	local rawPrompt = inputMode == "touch" and ((("轻触继续  (" .. tostring(stepNum)) .. "/") .. tostring(totalNum)) .. ")" or ((("按 E / 空格 / 左键 继续  (" .. tostring(stepNum)) .. "/") .. tostring(totalNum)) .. ")" -- 1774
	local promptText = getActiveTarget():adaptHintSentence(rawPrompt, inputMode, gamepadLayout) -- 1777
	local subPulse = ready and 0.7 + 0.3 * math.sin(self.time * 4.2) or 0.35 -- 1778
	____exports.drawCinematicDialoguePanel( -- 1780
		uiDraw, -- 1780
		uiInkDraw, -- 1780
		uiGlow, -- 1780
		art, -- 1780
		texts, -- 1780
		{ -- 1780
			speaker = speakerIdOf(line), -- 1781
			who = line.who, -- 1782
			text = line.text, -- 1783
			subText = promptText, -- 1784
			subAlpha = subPulse, -- 1785
			urgent = line.urgent == true, -- 1786
			alpha = 0.99, -- 1787
			elapsed = p.storyDialogElapsed, -- 1788
			cx = cx, -- 1789
			cy = cy, -- 1790
			maxW = w - 56 - safe.left - safe.right, -- 1791
			slotPrefix = "story_dlg", -- 1792
			pulsePhase = self.time -- 1793
		} -- 1793
	) -- 1793
end -- 1749
function NarrativeRenderer.prototype.drawDiscoveryMarkers(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, cam, uiScale, assistHintsEnabled, inputMode, gamepadLayout, w, h, safe) -- 1800
	local key = p.room.key -- 1816
	local ox = p.ox -- 1817
	local px = p.player.x -- 1818
	local target -- 1819
	if key == "prologue" and p.phase == "prologue-follow" then -- 1821
		if not self.triggeredBeats.opt_pinwheel and math.abs(px - (ox + 125)) <= 165 then -- 1822
			target = {beat = "opt_pinwheel", wx = ox + 125, wy = 76, label = "纸风车"} -- 1823
		elseif not self.triggeredBeats.p3_well and math.abs(px - (ox + 485)) <= 150 then -- 1824
			target = {beat = "p3_well", wx = ox + 485, wy = 68, label = "红绳木桶"} -- 1825
		end -- 1825
	elseif key == "s2-drygoods" then -- 1827
		if self.lastS2BoardOpen and not self.triggeredBeats.opt_shadowdisc and math.abs(px - (ox + 555)) <= 155 then -- 1828
			target = {beat = "opt_shadowdisc", wx = ox + 555, wy = 74, label = "影戏盘"} -- 1829
		elseif not self.triggeredBeats.opt_needlebox and math.abs(px - (ox + 1360)) <= 165 then -- 1830
			target = {beat = "opt_needlebox", wx = ox + 1360, wy = 72, label = "旧针线匣"} -- 1831
		end -- 1831
	elseif key == "outside" and not self.triggeredBeats.opt_shell and math.abs(px - (ox + 890)) <= 160 then -- 1833
		target = {beat = "opt_shell", wx = ox + 890, wy = 78, label = "贝壳风铃"} -- 1834
	elseif key == "forest" and not self.triggeredBeats.opt_hollow and math.abs(px - (ox + 350)) <= 145 then -- 1835
		target = {beat = "opt_hollow", wx = ox + 350, wy = 56, label = "老松树洞"} -- 1836
	elseif key == "tower" and p.phase == "tower-wait" and not self.triggeredBeats.opt_lantern and math.abs(px - (ox + 345)) <= 135 then -- 1837
		target = {beat = "opt_lantern", wx = ox + 345, wy = 74, label = "晓风旧灯"} -- 1838
	end -- 1838
	if target == nil then -- 1841
		return -- 1842
	end -- 1842
	local scale = math.max(0.25, uiScale) -- 1844
	local pt = cam:worldToScreen(target.wx, target.wy, 0) -- 1845
	local sx = math.max( -- 1846
		72 + safe.left, -- 1846
		math.min(w - 72 - safe.right, pt.x / scale) -- 1846
	) -- 1846
	local sy = math.max( -- 1847
		96 + safe.bottom, -- 1847
		math.min( -- 1847
			h - 110 - safe.top, -- 1847
			pt.y / scale + math.sin(self.time * 3) * 3 -- 1847
		) -- 1847
	) -- 1847
	local pulse = 0.65 + 0.35 * math.sin(self.time * 4) -- 1848
	fillRadialGlow( -- 1850
		uiGlow, -- 1850
		sx, -- 1850
		sy, -- 1850
		26, -- 1850
		26, -- 1850
		Color( -- 1850
			246, -- 1850
			208, -- 1850
			134, -- 1850
			math.floor(74 * pulse + 0.5) -- 1850
		), -- 1850
		Color(246, 208, 134, 0), -- 1850
		10 -- 1850
	) -- 1850
	drawBlossomDot( -- 1851
		uiInkDraw, -- 1851
		art, -- 1851
		"disc_glint", -- 1851
		sx, -- 1851
		sy, -- 1851
		10, -- 1851
		PALETTE.amberCore, -- 1851
		0.92 * pulse, -- 1851
		4 -- 1851
	) -- 1851
	local nearEnough = math.abs(px - target.wx) <= 95 -- 1853
	if nearEnough then -- 1854
		local rawTag = assistHintsEnabled and (getActiveTarget():adaptWorldKeyTag("E", inputMode, gamepadLayout) .. " 细看 · ") .. target.label or "细看 · " .. target.label -- 1855
		local tw = visualTextWidth(rawTag, 15) + 28 -- 1858
		drawSilkVeil( -- 1859
			uiDraw, -- 1859
			art, -- 1859
			"disc_tag_veil", -- 1859
			sx, -- 1859
			sy + 24, -- 1859
			tw, -- 1859
			24, -- 1859
			PALETTE.inkWash, -- 1859
			0.78, -- 1859
			1 -- 1859
		) -- 1859
		texts:put( -- 1860
			"xs", -- 1860
			rawTag, -- 1860
			sx, -- 1860
			sy + 24, -- 1860
			toColor(PALETTE.amberCore), -- 1860
			0.5, -- 1860
			0.5, -- 1860
			"Center", -- 1860
			0.6, -- 1860
			0.94, -- 1860
			0.08 -- 1860
		) -- 1860
	end -- 1860
end -- 1800
function NarrativeRenderer.prototype.drawDialogueStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, safe, cam, uiScale, worldPromptActive) -- 1870
	if uiScale == nil then -- 1882
		uiScale = 1 -- 1882
	end -- 1882
	if worldPromptActive == nil then -- 1883
		worldPromptActive = false -- 1883
	end -- 1883
	self.lastRenderMode = "none" -- 1885
	local cx = w * 0.5 -- 1886
	local touchLift = inputMode == "touch" and self.letterbox <= 0.4 and 22 or 0 -- 1887
	local cy = (self.letterbox > 0.4 and 46 or 54) + touchLift + safe.bottom * 0.5 -- 1888
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 1891
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 1892
		local capY = cy + 52 -- 1893
		drawSilkVeil( -- 1894
			uiDraw, -- 1894
			art, -- 1894
			"mute_sfx_veil", -- 1894
			cx, -- 1894
			capY, -- 1894
			172, -- 1894
			26, -- 1894
			PALETTE.inkWarm, -- 1894
			0.76 * capAlpha, -- 1894
			0 -- 1894
		) -- 1894
		texts:put( -- 1895
			"xs", -- 1895
			self.muteCaption, -- 1895
			cx, -- 1895
			capY, -- 1895
			toColor(PALETTE.amberCore), -- 1895
			0.5, -- 1895
			0.5, -- 1895
			"Center", -- 1895
			1.4, -- 1895
			0.94 * capAlpha, -- 1895
			0.08 -- 1895
		) -- 1895
	end -- 1895
	if (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-count" then -- 1898
		local done = p.countTick >= GATE_COUNT_END -- 1899
		self.lastRenderMode = "cinematic" -- 1900
		____exports.drawCinematicDialoguePanel( -- 1901
			uiDraw, -- 1901
			uiInkDraw, -- 1901
			uiGlow, -- 1901
			art, -- 1901
			texts, -- 1901
			{ -- 1901
				speaker = done and "xiaoman" or "narrator", -- 1902
				who = done and "小满" or "", -- 1903
				text = done and "……二十了。我往北去了。" or "铁门合拢了。她在门外安静地数着数，等里面的人出来……", -- 1904
				alpha = 0.98, -- 1905
				elapsed = 0.5, -- 1906
				cx = cx, -- 1907
				cy = cy, -- 1908
				maxW = w - 56 - safe.left - safe.right, -- 1909
				slotPrefix = "gate_cnt_dlg", -- 1910
				pulsePhase = self.time -- 1911
			} -- 1911
		) -- 1911
		return -- 1913
	end -- 1913
	if self.activeLine == nil then -- 1916
		return -- 1917
	end -- 1917
	local sp = speakerIdOf(self.activeLine) -- 1920
	local tier = dialogueTierOf(self.activeLine) -- 1921
	if tier == "bark" and self.activeLine.urgent ~= true and self:isCombatHot(p) then -- 1924
		return -- 1925
	end -- 1925
	if tier == "bark" and cam ~= nil then -- 1929
		local anchor = self:resolveSpeakerAnchor(p, sp) -- 1930
		if anchor ~= nil then -- 1931
			self:drawBarkBubble( -- 1932
				uiDraw, -- 1933
				uiInkDraw, -- 1934
				uiGlow, -- 1935
				art, -- 1936
				texts, -- 1937
				self.activeLine, -- 1938
				anchor, -- 1939
				cam, -- 1940
				uiScale, -- 1941
				w, -- 1942
				h, -- 1943
				safe, -- 1944
				worldPromptActive -- 1945
			) -- 1945
			return -- 1947
		end -- 1947
	end -- 1947
	self.lastRenderMode = "cinematic" -- 1952
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1953
	____exports.drawCinematicDialoguePanel( -- 1954
		uiDraw, -- 1954
		uiInkDraw, -- 1954
		uiGlow, -- 1954
		art, -- 1954
		texts, -- 1954
		{ -- 1954
			speaker = sp, -- 1955
			who = self.activeLine.who, -- 1956
			text = self.activeLine.text, -- 1957
			urgent = self.activeLine.urgent == true, -- 1958
			alpha = fadeOut, -- 1959
			elapsed = self.activeLineElapsed, -- 1960
			cx = cx, -- 1961
			cy = cy, -- 1962
			maxW = w - 56 - safe.left - safe.right, -- 1963
			slotPrefix = "main_dlg", -- 1964
			pulsePhase = self.time -- 1965
		} -- 1965
	) -- 1965
end -- 1870
function NarrativeRenderer.prototype.resolveGuideWithFlash(self, p, assistHintsEnabled, precomputed) -- 1970
	local base = precomputed or resolveObjectiveGuide(p, assistHintsEnabled) -- 1975
	if p.room.key == "tutorial" then -- 1976
		return base -- 1977
	end -- 1977
	if p.flash ~= "" and p.flashT > 0 and not self:isCombatNoiseFlash(p.flash) then -- 1979
		if not assistHintsEnabled then -- 1980
			local cleanFlash = self:stripKeyHintClause(p.flash) -- 1981
			if cleanFlash ~= "" then -- 1982
				local isDanger = (string.find(cleanFlash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "追", nil, true) or 0) - 1 >= 0 -- 1983
				local cue = isDanger and "危" or ((p.room.key == "tower" or p.room.key == "prologue") and "" or (p.childMode and "潜" or "")) -- 1984
				return __TS__ObjectAssign({}, base, {cue = cue, headline = cleanFlash, urgent = isDanger}) -- 1985
			end -- 1985
		elseif not base.urgent then -- 1987
			local isDanger = (string.find(p.flash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "追", nil, true) or 0) - 1 >= 0 -- 1988
			if isDanger or (string.find(p.flash, "受惊", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "缺料", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "改制", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "退回", nil, true) or 0) - 1 >= 0 then -- 1989
				return __TS__ObjectAssign({}, base, {cue = isDanger and "危" or base.cue, headline = p.flash, urgent = isDanger}) -- 1990
			end -- 1990
		end -- 1990
	end -- 1990
	return base -- 1994
end -- 1970
function NarrativeRenderer.prototype.composeGuidanceLine(self, p, assistHintsEnabled) -- 1998
	local g = self:resolveGuideWithFlash(p, assistHintsEnabled) -- 1999
	return {cue = g.cue, text = g.headline, urgent = g.urgent} -- 2000
end -- 1998
function NarrativeRenderer.prototype.composeNarrativeLine(self, p, assistHintsEnabled) -- 2004
	if self.activeLine ~= nil then -- 2005
		local spoken = self.activeLine.who ~= "" and ((self.activeLine.who .. "：「") .. self.activeLine.text) .. "」" or self.activeLine.text -- 2006
		local cue = self.activeLine.who == "周戍" and "兄" or (self.activeLine.who == "小满" and "妹" or "") -- 2009
		return {cue = cue, text = spoken, urgent = self.activeLine.urgent == true} -- 2011
	end -- 2011
	return self:composeGuidanceLine(p, assistHintsEnabled) -- 2013
end -- 2004
function NarrativeRenderer.prototype.drawGateCountOverlay(self, uiDraw, uiInkDraw, art, texts, p, w, h) -- 2016
	local frac = math.min(1, p.countTick / GATE_COUNT_END) -- 2025
	local countNum = gateCountAtTick(p.countTick) -- 2026
	uiDraw:drawRect( -- 2027
		Rect(0, 0, w, h), -- 2027
		Color( -- 2027
			7, -- 2027
			9, -- 2027
			15, -- 2027
			math.floor(78 + frac * 116 + 0.5) -- 2027
		) -- 2027
	) -- 2027
	local cy = h * 0.56 -- 2029
	art:tryPlace( -- 2030
		"ink_petal_mist", -- 2030
		"gate_count_mist", -- 2030
		w * 0.5, -- 2030
		cy, -- 2030
		290, -- 2030
		220, -- 2030
		{ -- 2030
			color = toColor(PALETTE.inkMist), -- 2031
			opacity = 0.34 + frac * 0.2, -- 2031
			layer = 0 -- 2031
		} -- 2031
	) -- 2031
	drawMistCurve( -- 2033
		art, -- 2033
		"gate_count_wisp", -- 2033
		w * 0.5, -- 2033
		cy - 8, -- 2033
		420, -- 2033
		76, -- 2033
		PALETTE.jadeMist, -- 2033
		0.22, -- 2033
		0 -- 2033
	) -- 2033
	local numZh = toChineseUpper(countNum) -- 2035
	texts:put( -- 2036
		"title", -- 2036
		numZh, -- 2036
		w * 0.5, -- 2036
		cy + 8, -- 2036
		toColor(PALETTE.textBright), -- 2036
		0.5, -- 2036
		0.5, -- 2036
		"Center", -- 2036
		12, -- 2036
		0.42 + frac * 0.56, -- 2036
		0.1 -- 2036
	) -- 2036
	drawHairline( -- 2037
		uiInkDraw, -- 2037
		art, -- 2037
		"gate_count_div", -- 2037
		w * 0.5, -- 2037
		cy - 34, -- 2037
		240, -- 2037
		PALETTE.silkDim, -- 2037
		0.62, -- 2037
		true, -- 2037
		2 -- 2037
	) -- 2037
	texts:put( -- 2038
		"sm", -- 2038
		"城外静候 · 默数至二十", -- 2038
		w * 0.5, -- 2038
		cy - 58, -- 2038
		toColor(PALETTE.textMid), -- 2038
		0.5, -- 2038
		0.5, -- 2038
		"Center", -- 2038
		3.4, -- 2038
		0.84, -- 2038
		0.08 -- 2038
	) -- 2038
end -- 2016
function NarrativeRenderer.prototype.drawTowerRegistryCard(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout) -- 2048
	local cardW = 588 -- 2061
	local cardH = 382 -- 2062
	local cx = (w - cardW) * 0.5 -- 2063
	local cy = (h - cardH) * 0.5 + 10 -- 2064
	local midX = w * 0.5 -- 2065
	local midY = cy + cardH * 0.5 -- 2066
	uiDraw:drawRect( -- 2069
		Rect(0, 0, w, h), -- 2069
		Color(7, 9, 15, 174) -- 2069
	) -- 2069
	art:tryPlace( -- 2070
		"ink_frame_mask", -- 2070
		"reg_shadow", -- 2070
		midX, -- 2070
		midY - 6, -- 2070
		cardW + 58, -- 2070
		cardH + 50, -- 2070
		{ -- 2070
			color = toColor(PALETTE.voidDark), -- 2071
			opacity = 0.82, -- 2071
			layer = -1 -- 2071
		} -- 2071
	) -- 2071
	if not art:tryPlace( -- 2075
		"ink_song_paper", -- 2075
		"registry_song_paper", -- 2075
		midX, -- 2075
		midY, -- 2075
		cardW, -- 2075
		cardH, -- 2075
		{opacity = 0.98, layer = 1} -- 2075
	) then -- 2075
		uiDraw:drawRect( -- 2076
			Rect(cx, cy, cardW, cardH), -- 2076
			toColor(PALETTE.xuanPaper, 246), -- 2076
			1, -- 2076
			toColor(PALETTE.silkDim, 180) -- 2076
		) -- 2076
	end -- 2076
	fillRadialGlow( -- 2078
		uiGlow, -- 2078
		midX, -- 2078
		midY + 46, -- 2078
		240, -- 2078
		130, -- 2078
		Color(235, 224, 202, 14), -- 2078
		Color(235, 224, 202, 0), -- 2078
		14 -- 2078
	) -- 2078
	local padX = 46 -- 2081
	local padY = 36 -- 2082
	local inX = cx + padX -- 2083
	local inY = cy + padY -- 2084
	local inW = cardW - padX * 2 -- 2085
	local inH = cardH - padY * 2 -- 2086
	local redSilk = toColor(PALETTE.rouge, 118) -- 2087
	local redSilkFaint = toColor(PALETTE.rouge, 64) -- 2088
	uiInkDraw:drawRect( -- 2090
		Rect(inX, inY, inW, inH), -- 2090
		Color(0, 0, 0, 0), -- 2090
		0.9, -- 2090
		redSilk -- 2090
	) -- 2090
	uiInkDraw:drawRect( -- 2091
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 2091
		Color(0, 0, 0, 0), -- 2091
		0.55, -- 2091
		redSilkFaint -- 2091
	) -- 2091
	local headY = inY + inH - 28 -- 2094
	texts:put( -- 2095
		"md", -- 2095
		"北塔入塔登记簿 · 末页", -- 2095
		inX + 20, -- 2095
		headY, -- 2095
		toColor(PALETTE.xuanInk), -- 2095
		0, -- 2095
		0.5, -- 2095
		"Left", -- 2095
		2.4, -- 2095
		0.94, -- 2095
		0 -- 2095
	) -- 2095
	texts:put( -- 2096
		"xs", -- 2096
		"守望行记", -- 2096
		inX + inW - 20, -- 2096
		headY, -- 2096
		toColor(PALETTE.xuanInkSub), -- 2096
		1, -- 2096
		0.5, -- 2096
		"Right", -- 2096
		2, -- 2096
		0.78, -- 2096
		0 -- 2096
	) -- 2096
	uiInkDraw:drawSegment( -- 2097
		Vec2(inX + 14, headY - 22), -- 2097
		Vec2(inX + inW - 14, headY - 22), -- 2097
		0.85, -- 2097
		redSilk -- 2097
	) -- 2097
	local reunion = #p.endingLines >= 2 and p.endingLines[2] ~= "" or p.storyRoute == "soldier" -- 2100
	local row1Y = headY - 56 -- 2101
	texts:put( -- 2102
		"sm", -- 2102
		"肆拾壹   小满 · 持宁村所铜腰牌与手书 · 已入塔", -- 2102
		inX + 20, -- 2102
		row1Y, -- 2102
		toColor(PALETTE.xuanInk), -- 2102
		0, -- 2102
		0.5, -- 2102
		"Left", -- 2102
		0.8, -- 2102
		0.94, -- 2102
		0 -- 2102
	) -- 2102
	texts:put( -- 2103
		"xs", -- 2104
		reunion and "附注：兄妹并肩抵塔；怀铜腰牌、手书一纸。" or (("附注：" .. NEEDLE_NOTE_LINES[1]) .. " —— ") .. NEEDLE_NOTE_LINES[2], -- 2105
		inX + 20, -- 2106
		row1Y - 28, -- 2107
		toColor(PALETTE.xuanInkSub), -- 2108
		0, -- 2109
		0.5, -- 2110
		"Left", -- 2111
		0.6, -- 2112
		0.88, -- 2113
		0 -- 2114
	) -- 2114
	uiInkDraw:drawSegment( -- 2116
		Vec2(inX + 16, row1Y - 48), -- 2116
		Vec2(inX + inW - 16, row1Y - 48), -- 2116
		0.65, -- 2116
		redSilkFaint -- 2116
	) -- 2116
	local blankY = row1Y - 80 -- 2119
	local pulse = 0.66 + 0.34 * math.sin(self.time * 2.2) -- 2120
	if reunion then -- 2121
		texts:put( -- 2122
			"sm", -- 2122
			"肆拾贰   周戍 · 兄妹同行 · 已入塔", -- 2122
			inX + 20, -- 2122
			blankY, -- 2122
			toColor(PALETTE.xuanInk), -- 2122
			0, -- 2122
			0.5, -- 2122
			"Left", -- 2122
			0.8, -- 2122
			0.94, -- 2122
			0 -- 2122
		) -- 2122
		texts:put( -- 2123
			"xs", -- 2123
			"附注：门内断后脱身，同抵北塔值夜室。", -- 2123
			inX + 20, -- 2123
			blankY - 26, -- 2123
			toColor(PALETTE.xuanInkSub), -- 2123
			0, -- 2123
			0.5, -- 2123
			"Left", -- 2123
			0.6, -- 2123
			0.86, -- 2123
			0 -- 2123
		) -- 2123
	else -- 2123
		texts:put( -- 2125
			"sm", -- 2125
			"肆拾贰", -- 2125
			inX + 20, -- 2125
			blankY, -- 2125
			toColor(PALETTE.rouge), -- 2125
			0, -- 2125
			0.5, -- 2125
			"Left", -- 2125
			1, -- 2125
			0.92, -- 2125
			0 -- 2125
		) -- 2125
		uiInkDraw:drawSegment( -- 2126
			Vec2(inX + 94, blankY - 7), -- 2126
			Vec2(inX + inW - 116, blankY - 7), -- 2126
			0.95, -- 2126
			toColor(PALETTE.xuanInkSub, 155 * pulse) -- 2126
		) -- 2126
		texts:put( -- 2127
			"xs", -- 2127
			"（空行留待）", -- 2127
			inX + inW - 104, -- 2127
			blankY, -- 2127
			toColor(PALETTE.xuanInkSub), -- 2127
			0, -- 2127
			0.5, -- 2127
			"Left", -- 2127
			1, -- 2127
			0.82 * pulse, -- 2127
			0 -- 2127
		) -- 2127
	end -- 2127
	if p.phase == "tower-end" then -- 2131
		local signY = inY + 46 -- 2132
		texts:put( -- 2133
			"banner", -- 2133
			"向西守望", -- 2133
			midX - 18, -- 2133
			signY, -- 2133
			toColor(PALETTE.xuanInk), -- 2133
			0.5, -- 2133
			0.5, -- 2133
			"Center", -- 2133
			6.5, -- 2133
			0.92, -- 2133
			0 -- 2133
		) -- 2133
		drawLoneSeal( -- 2134
			uiInkDraw, -- 2134
			art, -- 2134
			texts, -- 2134
			"reg_lone_seal", -- 2134
			midX + 86, -- 2134
			signY, -- 2134
			22, -- 2134
			42, -- 2134
			"守", -- 2134
			"望", -- 2134
			PALETTE.sealRed, -- 2134
			PALETTE.sealText, -- 2134
			0.92, -- 2134
			4 -- 2134
		) -- 2134
		drawSilkVeil( -- 2136
			uiDraw, -- 2136
			art, -- 2136
			"reg_hint_veil", -- 2136
			midX, -- 2136
			cy - 28, -- 2136
			390, -- 2136
			32, -- 2136
			PALETTE.inkWash, -- 2136
			0.72, -- 2136
			0 -- 2136
		) -- 2136
		local rawEndHint = assistHintsEnabled and (inputMode == "kbm" and "按 E / 左键继续     ·     Esc 暂歇" or "按 E 再次启程     ·     Esc 暂歇") or "Esc 暂歇" -- 2137
		local endHint = getActiveTarget():adaptHintSentence(rawEndHint, inputMode, gamepadLayout) -- 2140
		texts:put( -- 2141
			"xs", -- 2141
			endHint, -- 2141
			midX, -- 2141
			cy - 28, -- 2141
			toColor(PALETTE.textMid), -- 2141
			0.5, -- 2141
			0.5, -- 2141
			"Center", -- 2141
			1.6, -- 2141
			0.92, -- 2141
			0.08 -- 2141
		) -- 2141
	end -- 2141
end -- 2048
function NarrativeRenderer.prototype.drawAreaBanner(self, uiDraw, uiInkDraw, art, texts, roomKey, w, h, safe) -- 2145
	if safe == nil then -- 2153
		safe = ZERO_SAFE_INSETS -- 2153
	end -- 2153
	local theme = themeOf(roomKey) -- 2155
	local t = self.bannerT / math.max(0.1, self.bannerMax) -- 2156
	local alpha = 1 -- 2157
	if t > 0.82 then -- 2158
		alpha = (1 - t) / 0.18 -- 2159
	elseif t < 0.3 then -- 2160
		alpha = t / 0.3 -- 2161
	end -- 2161
	alpha = math.max( -- 2163
		0, -- 2163
		math.min(1, alpha) -- 2163
	) -- 2163
	if alpha <= 0.02 then -- 2164
		return -- 2165
	end -- 2165
	local titleStr = self.customWatermarkTitle ~= "" and self.customWatermarkTitle or theme.titleZh -- 2168
	local subStr = self.customWatermarkSub ~= "" and self.customWatermarkSub or (theme.actCode .. " · ") .. theme.volumeTagZh -- 2169
	local rx = w - 26 - safe.right -- 2170
	local ty = h - 114 - safe.top -- 2171
	local tw = math.max( -- 2172
		visualTextWidth(titleStr, 20), -- 2172
		visualTextWidth(subStr, 14) -- 2172
	) + 34 -- 2172
	local cx = rx - tw * 0.5 + 8 -- 2173
	drawSilkVeil( -- 2175
		uiDraw, -- 2175
		art, -- 2175
		"banner_veil", -- 2175
		cx, -- 2175
		ty - 8, -- 2175
		tw + 16, -- 2175
		48, -- 2175
		PALETTE.inkWash, -- 2175
		0.62 * alpha, -- 2175
		-1 -- 2175
	) -- 2175
	drawHairline( -- 2176
		uiInkDraw, -- 2176
		art, -- 2176
		"banner_line", -- 2176
		cx, -- 2176
		ty - 10, -- 2176
		tw - 12, -- 2176
		PALETTE.silkDim, -- 2176
		0.52 * alpha, -- 2176
		false, -- 2176
		2 -- 2176
	) -- 2176
	local dotCol = (roomKey == "gate" or (string.find(titleStr, "北城门", nil, true) or 0) - 1 >= 0) and PALETTE.rouge or PALETTE.silkLine -- 2177
	drawBlossomDot( -- 2178
		uiInkDraw, -- 2178
		art, -- 2178
		"banner_mid_dot", -- 2178
		rx - tw + 22, -- 2178
		ty + 2, -- 2178
		7, -- 2178
		dotCol, -- 2178
		0.84 * alpha, -- 2178
		4 -- 2178
	) -- 2178
	texts:put( -- 2179
		"sm", -- 2179
		titleStr, -- 2179
		rx, -- 2179
		ty + 2, -- 2179
		toColor(PALETTE.textBright), -- 2179
		1, -- 2179
		0.5, -- 2179
		"Right", -- 2179
		1.4, -- 2179
		0.92 * alpha, -- 2179
		0.08 -- 2179
	) -- 2179
	texts:put( -- 2180
		"xs", -- 2180
		subStr, -- 2180
		rx, -- 2180
		ty - 20, -- 2180
		toColor(PALETTE.textMid), -- 2180
		1, -- 2180
		0.5, -- 2180
		"Right", -- 2180
		1.2, -- 2180
		0.78 * alpha, -- 2180
		0.06 -- 2180
	) -- 2180
end -- 2145
return ____exports -- 2145
