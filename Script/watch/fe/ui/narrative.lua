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
	self.towerDeskTalkFinished = false -- 345
end -- 293
function NarrativeRenderer.prototype.showZoneWatermark(self, titleZh, subZh) -- 347
	if subZh == nil then -- 347
		subZh = "" -- 347
	end -- 347
	if titleZh == "" or titleZh == self.customWatermarkTitle then -- 348
		return -- 349
	end -- 349
	self.customWatermarkTitle = titleZh -- 351
	self.customWatermarkSub = subZh -- 352
	self.bannerT = 2.4 -- 353
	self.bannerMax = 2.4 -- 354
end -- 347
function NarrativeRenderer.prototype.isCombatHot(self, p) -- 357
	if self.recentShotT > 0 then -- 358
		return true -- 359
	end -- 359
	local i = 0 -- 361
	do -- 361
		i = 0 -- 362
		while i < #p.enemies do -- 362
			local e = p.enemies[i + 1] -- 363
			if e.alive and (e.warnT > 0 or e.swingT ~= nil and e.swingT > 0) then -- 364
				return true -- 365
			end -- 365
			i = i + 1 -- 362
		end -- 362
	end -- 362
	return false -- 368
end -- 357
function NarrativeRenderer.prototype.onEnterRoom(self, roomKey, preserveCarryOver) -- 371
	if preserveCarryOver == nil then -- 371
		preserveCarryOver = false -- 371
	end -- 371
	local canCarry = preserveCarryOver and self.activeLine ~= nil and self.activeLine.id ~= "D23" and self.activeLineT > 0.25 and self.activeLineElapsed > 0.12 and roomKey ~= "gate" and roomKey ~= "tower" and roomKey ~= "museum" and roomKey ~= "prologue" -- 372
	self.lastRoomKey = roomKey -- 381
	self.bannerT = self.bannerMax -- 382
	self.wipeT = 1 -- 383
	if canCarry and self.activeLine ~= nil then -- 384
		self.activeLineT = math.min(self.activeLineT, 2.2) -- 385
		self.isCarryOverLine = true -- 386
	else -- 386
		self.activeLine = nil -- 388
		self.activeLineT = 0 -- 389
		self.activeLineElapsed = 0 -- 390
		self.isCarryOverLine = false -- 391
	end -- 391
	self.queuedLines = {} -- 393
	self.triggeredBeats = {} -- 394
	self.lastS2BoardOpen = false -- 395
	self.lastC1LatchRaised = false -- 396
	self.lastCartDocked = false -- 397
	self.lastEscortCalming = false -- 398
	self.lastFlashSeen = "" -- 399
	self.gateHoldCleared = false -- 400
	self.lastGatepathCarry = false -- 401
	self.lastProloguePhase = "" -- 402
	self.notePeekT = 0 -- 403
	self.lastRenderMode = "none" -- 404
	self.muteCaption = "" -- 405
	self.muteCaptionT = 0 -- 406
	self.lastGuideText = "" -- 407
	self.guideChangeT = 0 -- 408
	self.lastActorRole = "" -- 409
	self.roleSwitchT = 0 -- 410
	self.recentShotT = 0 -- 411
	self.lastStoryDialogCueKey = "" -- 412
	self.storyDialogLine = nil -- 413
	self.customWatermarkTitle = "" -- 414
	self.customWatermarkSub = "" -- 415
	self.bannerMax = 2.4 -- 416
	self.bannerT = 2.4 -- 417
	self.towerDeskTalkFinished = false -- 418
end -- 371
function NarrativeRenderer.prototype.setActiveLine(self, line) -- 421
	self.activeLine = line -- 422
	self.activeLineT = line ~= nil and line.duration or 0 -- 423
	self.activeLineElapsed = 0 -- 424
	self.isCarryOverLine = false -- 425
	if line ~= nil then -- 426
		self.activeLineSeq = self.activeLineSeq + 1 -- 427
	end -- 427
end -- 421
function NarrativeRenderer.prototype.getActiveDialogue(self) -- 432
	local line = self.storyDialogLine or self.activeLine -- 433
	return { -- 434
		id = line ~= nil and line.id or "", -- 435
		who = line ~= nil and line.who or "", -- 436
		text = line ~= nil and line.text or "", -- 437
		muteCaption = self.muteCaptionT > 0 and self.muteCaption or "", -- 438
		tier = line ~= nil and dialogueTierOf(line) or "", -- 439
		speaker = line ~= nil and speakerIdOf(line) or "" -- 440
	} -- 440
end -- 432
function NarrativeRenderer.prototype.getPresentationDebug(self) -- 445
	return { -- 446
		renderMode = self.lastRenderMode, -- 447
		bubbleX = self.lastBubbleX, -- 448
		bubbleY = self.lastBubbleY, -- 449
		notePeekT = self.notePeekT, -- 450
		isCarryOver = self.isCarryOverLine -- 451
	} -- 451
end -- 445
function NarrativeRenderer.prototype.triggerOnce(self, beatKey, lineIds, replaceCurrent) -- 455
	if replaceCurrent == nil then -- 455
		replaceCurrent = false -- 455
	end -- 455
	if self.triggeredBeats[beatKey] then -- 456
		return -- 457
	end -- 457
	self.triggeredBeats[beatKey] = true -- 459
	if replaceCurrent or self.isCarryOverLine then -- 460
		self:setActiveLine(nil) -- 461
		self.queuedLines = {} -- 462
	end -- 462
	local i = 0 -- 464
	do -- 464
		i = 0 -- 465
		while i < #lineIds do -- 465
			local d = dialogueById(lineIds[i + 1]) -- 466
			if d ~= nil then -- 467
				if self.activeLine == nil then -- 468
					self:setActiveLine(d) -- 469
				else -- 469
					local ____self_queuedLines_0 = self.queuedLines -- 471
					____self_queuedLines_0[#____self_queuedLines_0 + 1] = d -- 471
				end -- 471
			end -- 471
			i = i + 1 -- 465
		end -- 465
	end -- 465
end -- 455
function NarrativeRenderer.prototype.showMuteCaption(self, key, duration) -- 477
	if duration == nil then -- 477
		duration = 1.9 -- 477
	end -- 477
	local txt = MUTE_SFX_CAPTIONS[key] -- 478
	if txt ~= nil and txt ~= "" then -- 479
		self.muteCaption = txt -- 480
		self.muteCaptionT = duration -- 481
	end -- 481
end -- 477
function NarrativeRenderer.prototype.stepScriptedBeats(self, p, events, interactPressed) -- 485
	if interactPressed == nil then -- 485
		interactPressed = false -- 485
	end -- 485
	local key = p.room.key -- 486
	local ox = p.ox -- 487
	local px = p.player.x -- 488
	if events ~= nil then -- 491
		if events.knockPulse then -- 492
			self:showMuteCaption("knockTwo", 1.8) -- 493
		end -- 493
		if events.cartJustDocked then -- 495
			self:showMuteCaption("cartDock", 2) -- 496
		end -- 496
		if events.bottleLanded then -- 498
			local isBasin = (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 -- 499
			self:showMuteCaption(isBasin and "basinRing" or "brickClink", 2) -- 500
		end -- 500
		local ei = 0 -- 502
		do -- 502
			ei = 0 -- 503
			while ei < #events.rawEvents do -- 503
				local ev = events.rawEvents[ei + 1] -- 504
				if ev.name == "storyBeat" and ev.data.beat == "tower_door" then -- 505
					self:showMuteCaption("knockReply", 2) -- 506
				end -- 506
				ei = ei + 1 -- 503
			end -- 503
		end -- 503
	end -- 503
	if p.flash ~= "" and p.flash ~= self.lastFlashSeen then -- 510
		self.lastFlashSeen = p.flash -- 511
		if (string.find(p.flash, "枯枝", nil, true) or 0) - 1 >= 0 then -- 512
			self:showMuteCaption("twigSnap", 1.8) -- 513
		elseif (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 then -- 514
			self:showMuteCaption("basinRing", 1.8) -- 515
		elseif (string.find(p.flash, "砖", nil, true) or 0) - 1 >= 0 and key == "village" then -- 516
			self:showMuteCaption("brickClink", 1.8) -- 517
		end -- 517
	end -- 517
	local calmingNow = p.escort.state == "calming" -- 522
	if calmingNow and not self.lastEscortCalming then -- 523
		self:showMuteCaption("knockTwo", 2) -- 524
		self.triggeredBeats.calming_d04 = false -- 525
		self:triggerOnce("calming_d04", {"D04"}, true) -- 526
	end -- 526
	self.lastEscortCalming = calmingNow -- 528
	if key == "city_night" then -- 531
		if (string.find(p.phase, "prologue-", nil, true) or 0) - 1 == 0 then -- 532
			if p.phase == "prologue-wake" then -- 533
				if p.introTick < 120 then -- 534
					self:triggerOnce("p0_wake_father", {"D30"}, true) -- 534
				else -- 534
					self:triggerOnce("p0_wake_mother", {"D31"}, true) -- 535
				end -- 535
			elseif p.phase == "prologue-shadow" then -- 536
				if p.introTick < 90 then -- 537
					self:triggerOnce("p0_shadow_call", {"D32"}, true) -- 537
				else -- 537
					self:triggerOnce("p0_shadow_raider", {"D33"}, true) -- 538
				end -- 538
			elseif p.phase == "prologue-escape" then -- 539
				self:triggerOnce("p0_shadow_raider", {"D33"}) -- 540
				self:triggerOnce("p0_escape_cry", {"D34"}) -- 541
			elseif p.phase == "prologue-hide" then -- 542
				self.queuedLines = {} -- 543
				if self.activeLine ~= nil and self.activeLine.id ~= "D34" then -- 544
					self:setActiveLine(nil) -- 545
				elseif self.activeLine ~= nil and self.activeLineT > 0.65 then -- 546
					self.activeLineT = 0.65 -- 547
				end -- 547
			elseif p.phase == "prologue-wait" then -- 549
				self:triggerOnce("p1_call", {"D35", "D36"}, true) -- 550
			elseif p.phase == "prologue-give" then -- 551
				self:triggerOnce("p2_give", {"D01"}, true) -- 552
			elseif p.phase == "prologue-follow" then -- 553
				if interactPressed and px <= ox + 175 and math.abs(p.player.y) < 20 then -- 554
					self:triggerOnce("opt_pinwheel", {"OPT_PINWHEEL"}, true) -- 555
				end -- 555
			end -- 555
			return -- 558
		end -- 558
		if p.phase == "city-explore" then -- 560
			if px >= 660 and px < 940 then -- 561
				self:showZoneWatermark("周家后院 · 院门", "第壹幕 · 出院入市") -- 562
				self:triggerOnce("cn_out_yard", {"CITY_OUT_01"}) -- 563
				if interactPressed and px >= 700 and px <= 800 and math.abs(p.player.y) < 20 then -- 564
					self:triggerOnce("p3_well", {"D21", "D22"}, true) -- 565
				end -- 565
			elseif px >= 940 and px < 2740 then -- 567
				self:showZoneWatermark("城西集市 · 布行", "第壹幕 · 避战穿城") -- 568
				if px >= 1180 and px < 1460 then -- 569
					self:triggerOnce("cn_s1_standoff", {"D23", "D24"}) -- 570
				end -- 570
				local boardOpen = false -- 572
				local bi = 0 -- 573
				do -- 573
					bi = 0 -- 574
					while bi < #p.boxes do -- 574
						if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then -- 575
							boardOpen = true -- 576
							break -- 577
						end -- 577
						bi = bi + 1 -- 574
					end -- 574
				end -- 574
				if not boardOpen and px >= 1780 and px <= 1980 then -- 580
					self:triggerOnce("cn_s2_hint", {"D05"}) -- 581
				end -- 581
				if boardOpen and not self.lastS2BoardOpen then -- 583
					self:showMuteCaption("boardDrop", 2) -- 584
					self:triggerOnce("cn_s2_drop", {"D42"}, true) -- 585
				end -- 585
				self.lastS2BoardOpen = boardOpen -- 587
				if px >= 2340 then -- 588
					self:triggerOnce("cn_s1_after", {"D40", "D41"}) -- 589
				end -- 589
				if boardOpen and interactPressed and px >= 1910 and px <= 2040 and math.abs(p.player.y) < 20 then -- 591
					self:triggerOnce("opt_shadowdisc", {"OPT_SHADOWDISC"}, true) -- 592
				end -- 592
				if interactPressed and px >= 2360 and px <= 2520 and math.abs(p.player.y) < 20 then -- 594
					self:triggerOnce("opt_needlebox", {"OPT_NEEDLEBOX"}, true) -- 595
				end -- 595
			elseif px >= 2740 and px < 3880 then -- 597
				self:showZoneWatermark("石牌楼 · 候检院", "第壹幕 · 潜入粮棚") -- 598
				if px >= 2960 and px < 3420 then -- 599
					self:triggerOnce("cn_c1_enter", {"C1A", "C1B"}) -- 600
				end -- 600
				local latchRaised = p.run.c1Latch == true -- 602
				if latchRaised and not self.lastC1LatchRaised then -- 603
					self:showMuteCaption("latchOpen", 2) -- 604
					self:triggerOnce("cn_c1_latch", {"C1C"}, true) -- 605
				end -- 605
				self.lastC1LatchRaised = latchRaised -- 607
			elseif px >= 3880 and px < 5340 then -- 608
				self:showZoneWatermark("军粮棚 · 暗道", "第壹幕 · 推车抬闩") -- 609
				if not p.cartDocked and px >= 4400 then -- 610
					self:triggerOnce("cn_c2_groove", {"D07", "D43"}) -- 611
				end -- 611
				if p.cartDocked and not self.lastCartDocked then -- 613
					self:showMuteCaption("latchOpen", 2) -- 614
					self:triggerOnce("cn_c2_docked", {"D08"}, true) -- 615
				end -- 615
				self.lastCartDocked = p.cartDocked -- 617
			else -- 617
				self:showZoneWatermark("北城门 · 死守突围", "第壹幕终 · 双线分岔") -- 619
			end -- 619
			return -- 621
		end -- 621
		if (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 623
			self:showZoneWatermark("北城门 · 死守突围", "第壹幕终 · 双线分岔") -- 624
			if p.phase == "gate-idle" then -- 625
				self.gateHoldCleared = false -- 626
				self:triggerOnce("g1_winch", {"D59", "D60"}) -- 627
			elseif p.phase == "gate-hold" then -- 628
				if not self.gateHoldCleared then -- 629
					self.gateHoldCleared = true -- 630
					self:setActiveLine(nil) -- 631
					self.queuedLines = {} -- 632
				end -- 632
				if p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp then -- 634
					self:triggerOnce("g2_wound", {"GATE_WOUND", "GATE_WOUND_XM", "GATE_WOUND_ZS"}, true) -- 635
				end -- 635
			elseif p.phase == "gate-send" then -- 637
				local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 638
				self:triggerOnce("g3_farewell", gateWounded and ({"D10", "GATE_SEND_CHILD_XM", "GATE_SEND_CHILD_ZS"}) or ({"D10", "D45"}), true) -- 639
			elseif p.phase == "gate-farewell" or p.phase == "gate-count" then -- 644
				if self.activeLine ~= nil then -- 645
					self:setActiveLine(nil) -- 646
					self.queuedLines = {} -- 647
				end -- 647
			elseif p.phase == "gate-wait" then -- 649
				self:triggerOnce("g4_reunion_call", {"D48", "D49"}, true) -- 650
			elseif p.phase == "gate-hand" then -- 651
				if self.activeLine ~= nil then -- 652
					self:setActiveLine(nil) -- 653
					self.queuedLines = {} -- 654
				end -- 654
			end -- 654
			return -- 657
		end -- 657
	end -- 657
	if key == "north_road" then -- 661
		if px < 1900 then -- 662
			self:showZoneWatermark("城外残坊 · 北山道", "第贰幕 · 背负突围") -- 663
			self:triggerOnce("nr_start", {"G06A", "G06B"}) -- 664
			if p.carryOn and not self.lastGatepathCarry then -- 665
				self:triggerOnce("nr_carry", {"G06C", "D51"}, true) -- 666
			end -- 666
			self.lastGatepathCarry = p.carryOn -- 668
		elseif px < 3500 then -- 669
			self:showZoneWatermark("山腰避风棚 · 改制工台", "第贰幕 · 歇脚备械") -- 670
			if px >= 2460 and px <= 2780 then -- 671
				self:triggerOnce("nr_bench_hint", {"E3A", "E3B"}) -- 672
			end -- 672
			if events ~= nil and events.benchCrafted then -- 674
				local lineId = p.run.story.craftedWeapon == "lantern_gun" and "E3C_LANTERN" or "E3C" -- 675
				self:triggerOnce("nr_bench_crafted", {lineId}, true) -- 676
			end -- 676
		else -- 676
			self:showZoneWatermark("危崖破晓 · 赴北塔", "第贰幕终 · 最后冲刺") -- 679
			if px >= 3800 and px <= 4300 then -- 680
				self:triggerOnce("nr_cliff", {"E4A", "E4B"}) -- 681
			elseif px >= 4800 then -- 682
				self:triggerOnce("nr_dawn", {"E5A", "E5B"}) -- 683
			end -- 683
		end -- 683
		return -- 686
	end -- 686
	if key == "prologue" then -- 689
		if p.phase == "prologue-wake" then -- 690
			if p.introTick < 120 then -- 691
				self:triggerOnce("p0_wake_father", {"D30"}, true) -- 692
			else -- 692
				self:triggerOnce("p0_wake_mother", {"D31"}, true) -- 694
			end -- 694
		elseif p.phase == "prologue-shadow" then -- 696
			if p.introTick < 90 then -- 697
				self:triggerOnce("p0_shadow_call", {"D32"}, true) -- 698
			else -- 698
				self:triggerOnce("p0_shadow_raider", {"D33"}, true) -- 700
			end -- 700
		elseif p.phase == "prologue-escape" then -- 702
			self:triggerOnce("p0_shadow_raider", {"D33"}) -- 703
			self:triggerOnce("p0_escape_cry", {"D34"}) -- 704
		elseif p.phase == "prologue-hide" then -- 705
			self.queuedLines = {} -- 707
			if self.activeLine ~= nil and self.activeLine.id ~= "D34" then -- 708
				self:setActiveLine(nil) -- 709
			elseif self.activeLine ~= nil and self.activeLineT > 0.65 then -- 710
				self.activeLineT = 0.65 -- 711
			end -- 711
		elseif p.phase == "prologue-wait" then -- 713
			self:triggerOnce("p1_call", {"D35", "D36"}, true) -- 714
		elseif p.phase == "prologue-give" then -- 715
			self:triggerOnce("p2_give", {"D01", "D02", "D03"}, true) -- 717
		elseif p.phase == "prologue-follow" then -- 718
			if interactPressed and px >= ox + 420 and px <= ox + 560 and math.abs(p.player.y) < 20 then -- 720
				self:triggerOnce("p3_well", {"D21", "D22"}, true) -- 721
			end -- 721
			if interactPressed and px <= ox + 175 and math.abs(p.player.y) < 20 then -- 724
				self:triggerOnce("opt_pinwheel", {"OPT_PINWHEEL"}, true) -- 725
			end -- 725
		end -- 725
		return -- 728
	end -- 728
	if key == "s1-crossroad" then -- 731
		if px < ox + 260 then -- 732
			self:triggerOnce("s1_standoff", {"D23", "D24"}) -- 733
		elseif px >= ox + 380 and self.activeLine ~= nil and self.activeLine.id == "D23" then -- 734
			self:setActiveLine(nil) -- 736
			self.queuedLines = {} -- 737
		end -- 737
		if px >= ox + 920 then -- 739
			self:triggerOnce("s1_after_fight", {"D40", "D41"}) -- 740
		end -- 740
		return -- 742
	end -- 742
	if key == "s2-drygoods" then -- 745
		local boardOpen = false -- 746
		local bi = 0 -- 747
		do -- 747
			bi = 0 -- 748
			while bi < #p.boxes do -- 748
				if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then -- 749
					boardOpen = true -- 750
					break -- 751
				end -- 751
				bi = bi + 1 -- 748
			end -- 748
		end -- 748
		if not boardOpen and px >= ox + 290 and px <= ox + 520 then -- 754
			self:triggerOnce("s2_hint_board", {"D05"}) -- 755
		end -- 755
		if boardOpen and not self.lastS2BoardOpen then -- 757
			self:showMuteCaption("boardDrop", 2) -- 758
			self:triggerOnce("s2_board_drop", {"D42"}, true) -- 759
		end -- 759
		if boardOpen and interactPressed and px >= ox + 470 and px <= ox + 640 and math.abs(p.player.y) < 20 then -- 762
			self:triggerOnce("opt_shadowdisc", {"OPT_SHADOWDISC"}, true) -- 763
		end -- 763
		if interactPressed and px >= ox + 1280 and px <= ox + 1440 and math.abs(p.player.y) < 20 then -- 766
			self:triggerOnce("opt_needlebox", {"OPT_NEEDLEBOX"}, true) -- 767
		end -- 767
		self.lastS2BoardOpen = boardOpen -- 769
		return -- 770
	end -- 770
	if key == "s3-archway" then -- 773
		if px >= ox + 660 and p.partner.alive and math.abs(p.partner.x - px) <= 150 then -- 774
			self:triggerOnce("s3_rejoin", {"D06"}) -- 775
		end -- 775
		return -- 777
	end -- 777
	if key == "c1-yard" then -- 780
		if px >= ox + 220 and px <= ox + 640 then -- 781
			self:triggerOnce("c1_enter", {"C1A", "C1B"}) -- 782
		end -- 782
		local latchRaised = p.run.c1Latch == true -- 784
		if latchRaised and not self.lastC1LatchRaised then -- 785
			self:showMuteCaption("latchOpen", 2) -- 786
			self:triggerOnce("c1_latch", {"C1C"}, true) -- 787
		end -- 787
		self.lastC1LatchRaised = latchRaised -- 789
		return -- 790
	end -- 790
	if key == "c2-granary" then -- 793
		if not p.cartDocked and px >= ox + 260 then -- 794
			self:triggerOnce("c2_groove", {"D07", "D43"}) -- 795
		end -- 795
		if p.cartDocked and not self.lastCartDocked then -- 797
			self:showMuteCaption("latchOpen", 2) -- 798
			self:triggerOnce("c2_docked", {"D08"}, true) -- 799
		end -- 799
		self.lastCartDocked = p.cartDocked -- 801
		return -- 802
	end -- 802
	if key == "gate" then -- 805
		if p.phase == "gate-idle" then -- 806
			self.gateHoldCleared = false -- 807
			self:triggerOnce("g1_winch", {"D59", "D60"}) -- 809
		elseif p.phase == "gate-hold" then -- 810
			if not self.gateHoldCleared then -- 812
				self.gateHoldCleared = true -- 813
				self:setActiveLine(nil) -- 814
				self.queuedLines = {} -- 815
			end -- 815
			if p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp then -- 817
				self:triggerOnce("g2_wound", {"GATE_WOUND", "GATE_WOUND_XM", "GATE_WOUND_ZS"}, true) -- 818
			end -- 818
		elseif p.phase == "gate-send" then -- 820
			local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 822
			self:triggerOnce("g3_farewell", gateWounded and ({"D10", "GATE_SEND_CHILD_XM", "GATE_SEND_CHILD_ZS"}) or ({"D10", "D45"}), true) -- 823
		elseif p.phase == "gate-farewell" or p.phase == "gate-count" then -- 828
			if self.activeLine ~= nil then -- 830
				self:setActiveLine(nil) -- 831
				self.queuedLines = {} -- 832
			end -- 832
		elseif p.phase == "gate-wait" then -- 834
			self:triggerOnce("g4_reunion_call", {"D48", "D49"}, true) -- 835
		elseif p.phase == "gate-hand" then -- 836
			if self.activeLine ~= nil then -- 837
				self:setActiveLine(nil) -- 838
				self.queuedLines = {} -- 839
			end -- 839
		end -- 839
		return -- 842
	end -- 842
	if key == "gatepath" then -- 845
		self:triggerOnce("g06_north", {"G06A", "G06B"}) -- 846
		local carryingNow = p.phase == "gatepath-carry" or p.carryOn -- 847
		if carryingNow and not self.lastGatepathCarry then -- 848
			self:triggerOnce("g06_carry", {"G06C", "D51", "D52"}, true) -- 849
		end -- 849
		self.lastGatepathCarry = carryingNow -- 851
		return -- 852
	end -- 852
	if key == "escort1" then -- 856
		if px >= ox + 170 and px <= ox + 460 then -- 857
			self:triggerOnce("e1_start", {"E1A", "E1B"}) -- 858
		end -- 858
		return -- 860
	end -- 860
	if key == "escort2" then -- 863
		if px >= ox + 220 and px <= ox + 520 then -- 864
			self:triggerOnce("e2_granary", {"E2A", "E2B"}) -- 865
		end -- 865
		return -- 867
	end -- 867
	if key == "escort3" then -- 870
		if px >= ox + 440 and px <= ox + 710 then -- 871
			self:triggerOnce("e3_bench_rest", {"E3A", "E3B"}) -- 872
		end -- 872
		if events ~= nil and events.benchCrafted then -- 874
			local lineId = p.run.story.craftedWeapon == "lantern_gun" and "E3C_LANTERN" or "E3C" -- 875
			self:triggerOnce("e3_bench_crafted", {lineId}, true) -- 876
		end -- 876
		return -- 878
	end -- 878
	if key == "escort4" then -- 881
		if px >= ox + 190 and px <= ox + 460 then -- 882
			self:triggerOnce("e4_cliff", {"E4A", "E4B"}) -- 883
		end -- 883
		return -- 885
	end -- 885
	if key == "escort5" then -- 888
		if px >= ox + 180 and px <= ox + 420 then -- 889
			self:triggerOnce("e5_dawn", {"E5A", "E5B"}) -- 890
		end -- 890
		return -- 892
	end -- 892
	if key == "outside" then -- 895
		if not p.cartDocked and px >= ox + 170 and px <= ox + 280 then -- 897
			self:triggerOnce("o1_gate_silent", {"O1_GATE_SILENT"}) -- 898
		end -- 898
		local redClothBeat = events ~= nil and __TS__ArraySome( -- 900
			events.storyBeats, -- 900
			function(____, b) return b.beat == "red_cart_memory" end -- 900
		) -- 900
		if redClothBeat then -- 901
			self:triggerOnce("o2_red_cloth", {"O2_RED_CLOTH"}, true) -- 902
		end -- 902
		if px >= ox + 760 and px <= ox + 1020 then -- 904
			self:triggerOnce("o3_salt_wind", {"O3_WIND"}) -- 905
		end -- 905
		if interactPressed and px >= ox + 830 and px <= ox + 950 and math.abs(p.player.y) < 20 then -- 907
			self:triggerOnce("opt_shell", {"OPT_SHELL"}, true) -- 908
		end -- 908
		return -- 910
	end -- 910
	if key == "village" then -- 913
		if not p.passed and px >= ox + 170 and px <= ox + 420 then -- 915
			self:triggerOnce("v1_scav_motives", {"V1_SCAV"}) -- 916
		end -- 916
		if not p.passed and p.player.crouch and px >= ox + 296 and px <= ox + 420 then -- 919
			if not self.triggeredBeats.v2_undertable_fear then -- 920
				self:showMuteCaption("knockTwo", 1.8) -- 921
			end -- 921
			self:triggerOnce("v2_undertable_fear", {"V2_UNDERTABLE"}) -- 923
		end -- 923
		if p.passed and px >= ox + 550 and px <= ox + 690 then -- 926
			self:triggerOnce("v3_grate_ask", {"D27", "D28", "D29", "V3_DENIAL"}, true) -- 927
		end -- 927
		return -- 929
	end -- 929
	if key == "forest" then -- 932
		if px >= ox + 680 and px <= ox + 1080 then -- 934
			self:triggerOnce("f2_forest_lonely", {"F2_LONELY"}) -- 935
		end -- 935
		local waterBeat = events ~= nil and __TS__ArraySome( -- 938
			events.storyBeats, -- 938
			function(____, b) return b.beat == "water_lantern" end -- 938
		) -- 938
		if waterBeat or px >= ox + 1190 then -- 939
			self:triggerOnce("f4_creek_lamp", {"F4_CREEK"}) -- 940
		end -- 940
		if interactPressed and px >= ox + 300 and px <= ox + 400 and p.player.crouch then -- 942
			self:triggerOnce("opt_hollow", {"OPT_HOLLOW"}, true) -- 943
		end -- 943
		return -- 945
	end -- 945
	if key == "tower" then -- 948
		if p.phase == "tower-wait" and interactPressed and px >= ox + 300 and px <= ox + 385 then -- 950
			self:triggerOnce("opt_lantern", {"OPT_LANTERN"}, true) -- 951
		elseif p.phase == "tower-enter" then -- 952
			self:triggerOnce("t2_knock", {"D14", "D15"}, true) -- 954
		elseif p.phase == "tower-desk" then -- 955
			if p.storyRoute == "soldier" then -- 956
				self:triggerOnce("t3_soldier_talk", { -- 957
					"D53", -- 957
					"D54", -- 957
					"D16", -- 957
					"D17", -- 957
					"D63", -- 957
					"D64" -- 957
				}) -- 957
			else -- 957
				self:triggerOnce("t3_child_talk", {"D16", "D17", "D63", "D64"}) -- 960
			end -- 960
		elseif p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 then -- 962
			self:triggerOnce("t3_reunion_end", {"D55", "D56", "D65"}, true) -- 964
		end -- 964
	end -- 964
end -- 485
function NarrativeRenderer.prototype.speakerWorldX(self, p, line) -- 969
	local sp = speakerIdOf(line) -- 970
	if sp == "zhoushu" then -- 971
		if not p.childMode then -- 972
			return p.player.x -- 972
		end -- 972
		return p.partner.alive and p.partner.x or nil -- 973
	end -- 973
	if sp == "xiaoman" then -- 975
		if p.childMode then -- 976
			return p.player.x -- 976
		end -- 976
		if p.carryOn then -- 977
			return p.player.x -- 977
		end -- 977
		return p.partner.alive and p.partner.x or p.player.x -- 978
	end -- 978
	if sp == "raider" then -- 980
		local bestX -- 981
		local bestDist = 1000000000 -- 982
		local i = 0 -- 983
		do -- 983
			i = 0 -- 984
			while i < #p.enemies do -- 984
				local e = p.enemies[i + 1] -- 985
				if e.alive then -- 986
					local d = math.abs(e.x - p.player.x) -- 987
					if d < bestDist then -- 988
						bestDist = d -- 989
						bestX = e.x -- 990
					end -- 990
				end -- 990
				i = i + 1 -- 984
			end -- 984
		end -- 984
		return bestX -- 994
	end -- 994
	if sp == "scavenger" then -- 996
		return p.scavX > 0 and p.scavX or p.ox + 520 -- 997
	end -- 997
	if sp == "guard" then -- 999
		return p.ox + 600 -- 1000
	end -- 1000
	return nil -- 1002
end -- 969
function NarrativeRenderer.prototype.update(self, dt, p, events, interactPressed, audio) -- 1005
	if interactPressed == nil then -- 1005
		interactPressed = false -- 1005
	end -- 1005
	self.time = self.time + dt -- 1006
	if self.lastRoomKey ~= p.room.key then -- 1007
		self:onEnterRoom(p.room.key) -- 1008
	end -- 1008
	if self.muteCaptionT > 0 then -- 1010
		self.muteCaptionT = math.max(0, self.muteCaptionT - dt) -- 1011
	end -- 1011
	if events ~= nil and (events.shotFired or events.playerHit) then -- 1013
		self.recentShotT = 1.6 -- 1014
	elseif self.recentShotT > 0 then -- 1015
		self.recentShotT = math.max(0, self.recentShotT - dt) -- 1016
	end -- 1016
	if p:isStoryDialogActive() then -- 1020
		local curId = p:getCurrentStoryDialogId() -- 1021
		local d = dialogueById(curId) -- 1022
		self.storyDialogLine = d -- 1023
		local cueTag = (((p.storyDialogKey .. "#") .. tostring(p.storyDialogIdx)) .. ":") .. curId -- 1024
		if audio ~= nil and cueTag ~= self.lastStoryDialogCueKey then -- 1025
			self.lastStoryDialogCueKey = cueTag -- 1026
			if d ~= nil and d.voiced ~= true then -- 1027
				audio:playDialogueCue( -- 1028
					speakerIdOf(d), -- 1028
					self:speakerWorldX(p, d), -- 1028
					d.urgent == true -- 1028
				) -- 1028
			end -- 1028
		end -- 1028
		local target = 0.65 -- 1031
		self.letterbox = self.letterbox + (target - self.letterbox) * math.min(1, dt * 5) -- 1032
		if self.bannerT > 0 then -- 1033
			self.bannerT = math.max(0, self.bannerT - dt) -- 1034
		end -- 1034
		if self.wipeT > 0 then -- 1036
			self.wipeT = math.max(0, self.wipeT - dt * 2.4) -- 1037
		end -- 1037
		return -- 1039
	end -- 1039
	self.lastStoryDialogCueKey = "" -- 1041
	self.storyDialogLine = nil -- 1042
	local hadActiveLine = self.activeLine ~= nil -- 1044
	if self.activeLine ~= nil then -- 1045
		local holdBark = dialogueTierOf(self.activeLine) == "bark" and self.activeLine.urgent ~= true and self:isCombatHot(p) -- 1046
		if not holdBark then -- 1049
			self.activeLineElapsed = self.activeLineElapsed + dt -- 1050
			self.activeLineT = self.activeLineT - dt -- 1051
			if self.activeLineT <= 0 then -- 1052
				local next = table.remove(self.queuedLines, 1) -- 1053
				self:setActiveLine(next) -- 1054
			end -- 1054
		end -- 1054
	end -- 1054
	self:stepScriptedBeats(p, events, interactPressed) -- 1058
	if p.room.key == "tower" and p.phase == "tower-desk" and not p.towerHanded then -- 1061
		local deskTalkStarted = self.triggeredBeats.t3_child_talk == true or self.triggeredBeats.t3_soldier_talk == true -- 1062
		if deskTalkStarted and hadActiveLine and self.activeLine == nil and #self.queuedLines == 0 and not self.towerDeskTalkFinished then -- 1063
			self.towerDeskTalkFinished = true -- 1064
			self.guideChangeT = 0.45 -- 1065
		end -- 1065
	else -- 1065
		self.towerDeskTalkFinished = false -- 1068
	end -- 1068
	if audio ~= nil and self.activeLine ~= nil and self.activeLineSeq ~= self.lastCuedSeq then -- 1072
		self.lastCuedSeq = self.activeLineSeq -- 1073
		if self.activeLine.voiced ~= true then -- 1074
			audio:playDialogueCue( -- 1075
				speakerIdOf(self.activeLine), -- 1076
				self:speakerWorldX(p, self.activeLine), -- 1077
				self.activeLine.urgent == true -- 1078
			) -- 1078
		end -- 1078
	end -- 1078
	local wantCinema = (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-give" or (p.room.key == "gate" or p.room.key == "city_night") and (p.phase == "gate-farewell" or p.phase == "gate-count" or p.phase == "gate-wait" or p.phase == "gate-hand") or p.reloadOpen or p.room.key == "tower" and (p.phase == "tower-knock" or p.phase == "tower-given" or p.phase == "tower-end") or p.room.key == "museum" -- 1084
	local target = wantCinema and 1 or 0 -- 1090
	self.letterbox = self.letterbox + (target - self.letterbox) * math.min(1, dt * 4.5) -- 1091
	if p.room.key == "tower" and p.phase ~= "tower-wait" then -- 1094
		self.bannerT = 0 -- 1095
	end -- 1095
	if p.room.key == "prologue" or p.room.key == "city_night" then -- 1097
		if self.lastProloguePhase == "prologue-give" and p.phase == "prologue-follow" then -- 1098
			self.notePeekT = 2.8 -- 1100
		end -- 1100
		self.lastProloguePhase = p.phase -- 1102
	end -- 1102
	if self.notePeekT > 0 then -- 1104
		self.notePeekT = math.max(0, self.notePeekT - dt) -- 1105
	end -- 1105
	if self.bannerT > 0 then -- 1107
		self.bannerT = math.max(0, self.bannerT - dt) -- 1108
	end -- 1108
	if self.wipeT > 0 then -- 1110
		self.wipeT = math.max(0, self.wipeT - dt * 2.4) -- 1111
	end -- 1111
	if self.guideChangeT > 0 then -- 1113
		self.guideChangeT = math.max(0, self.guideChangeT - dt) -- 1114
	end -- 1114
	if self.roleSwitchT > 0 then -- 1116
		self.roleSwitchT = math.max(0, self.roleSwitchT - dt) -- 1117
	end -- 1117
end -- 1005
function NarrativeRenderer.prototype.draw(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, cam, uiScale, worldPromptActive, in3D, hasRouteTrackTop, precomputedGuide) -- 1121
	if assistHintsEnabled == nil then -- 1130
		assistHintsEnabled = true -- 1130
	end -- 1130
	if inputMode == nil then -- 1131
		inputMode = "kbm" -- 1131
	end -- 1131
	if gamepadLayout == nil then -- 1132
		gamepadLayout = "xbox" -- 1132
	end -- 1132
	if safe == nil then -- 1133
		safe = ZERO_SAFE_INSETS -- 1133
	end -- 1133
	if uiScale == nil then -- 1135
		uiScale = 1 -- 1135
	end -- 1135
	if worldPromptActive == nil then -- 1136
		worldPromptActive = false -- 1136
	end -- 1136
	if in3D == nil then -- 1137
		in3D = false -- 1137
	end -- 1137
	if hasRouteTrackTop == nil then -- 1138
		hasRouteTrackTop = false -- 1138
	end -- 1138
	if self.letterbox > 0.01 then -- 1142
		local barH = math.floor(70 * self.letterbox + 0.5) -- 1143
		uiDraw:drawRect( -- 1144
			Rect(0, h - barH, w, barH), -- 1144
			Color(8, 10, 16, 242) -- 1144
		) -- 1144
		uiDraw:drawRect( -- 1145
			Rect(0, 0, w, barH), -- 1145
			Color(8, 10, 16, 242) -- 1145
		) -- 1145
		uiInkDraw:drawSegment( -- 1146
			Vec2(0, h - barH), -- 1146
			Vec2(w, h - barH), -- 1146
			0.7, -- 1146
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 1146
		) -- 1146
		uiInkDraw:drawSegment( -- 1147
			Vec2(0, barH), -- 1147
			Vec2(w, barH), -- 1147
			0.7, -- 1147
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 1147
		) -- 1147
	end -- 1147
	if not in3D and (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-count" then -- 1151
		self:drawGateCountOverlay( -- 1152
			uiDraw, -- 1152
			uiInkDraw, -- 1152
			art, -- 1152
			texts, -- 1152
			p, -- 1152
			w, -- 1152
			h -- 1152
		) -- 1152
	end -- 1152
	local showRegistry = not in3D and p.room.key == "tower" and (p.phase == "tower-end" or p.phase == "tower-given" and p.phaseTick >= 120) -- 1156
	if showRegistry then -- 1157
		self:drawTowerRegistryCard( -- 1158
			uiDraw, -- 1158
			uiInkDraw, -- 1158
			uiGlow, -- 1158
			art, -- 1158
			texts, -- 1158
			p, -- 1158
			w, -- 1158
			h, -- 1158
			assistHintsEnabled, -- 1158
			inputMode, -- 1158
			gamepadLayout -- 1158
		) -- 1158
	end -- 1158
	if not p.paused and not showRegistry then -- 1162
		if p:isStoryDialogActive() then -- 1163
			self:drawInteractiveStoryDialog( -- 1164
				uiDraw, -- 1164
				uiInkDraw, -- 1164
				uiGlow, -- 1164
				art, -- 1164
				texts, -- 1164
				p, -- 1164
				w, -- 1164
				h, -- 1164
				inputMode, -- 1164
				gamepadLayout, -- 1164
				safe -- 1164
			) -- 1164
		else -- 1164
			if cam ~= nil and self.letterbox < 0.35 then -- 1166
				self:drawDiscoveryMarkers( -- 1167
					uiDraw, -- 1167
					uiInkDraw, -- 1167
					uiGlow, -- 1167
					art, -- 1167
					texts, -- 1167
					p, -- 1167
					cam, -- 1167
					uiScale, -- 1167
					assistHintsEnabled, -- 1167
					inputMode, -- 1167
					gamepadLayout, -- 1167
					w, -- 1167
					h, -- 1167
					safe -- 1167
				) -- 1167
			end -- 1167
			self:drawGuidanceStrip( -- 1169
				uiDraw, -- 1169
				uiInkDraw, -- 1169
				uiGlow, -- 1169
				art, -- 1169
				texts, -- 1169
				p, -- 1169
				w, -- 1169
				h, -- 1169
				assistHintsEnabled, -- 1169
				inputMode, -- 1169
				gamepadLayout, -- 1169
				safe, -- 1169
				hasRouteTrackTop, -- 1169
				precomputedGuide -- 1169
			) -- 1169
			self:drawDialogueStrip( -- 1170
				uiDraw, -- 1170
				uiInkDraw, -- 1170
				uiGlow, -- 1170
				art, -- 1170
				texts, -- 1170
				p, -- 1170
				w, -- 1170
				h, -- 1170
				inputMode, -- 1170
				safe, -- 1170
				cam, -- 1170
				uiScale, -- 1170
				worldPromptActive -- 1170
			) -- 1170
			if self.notePeekT > 0 and (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-follow" then -- 1171
				self:drawNeedleNotePeek( -- 1172
					uiDraw, -- 1172
					uiInkDraw, -- 1172
					art, -- 1172
					texts, -- 1172
					w, -- 1172
					h, -- 1172
					safe -- 1172
				) -- 1172
			end -- 1172
		end -- 1172
	end -- 1172
	if self.bannerT > 0 and not p.paused and not p:isStoryDialogActive() then -- 1178
		self:drawAreaBanner( -- 1179
			uiDraw, -- 1179
			uiInkDraw, -- 1179
			art, -- 1179
			texts, -- 1179
			p.room.key, -- 1179
			w, -- 1179
			h, -- 1179
			safe -- 1179
		) -- 1179
	end -- 1179
	if self.wipeT > 0.01 then -- 1183
		local k = math.min(1, self.wipeT * (in3D and 0.95 or 1.15)) -- 1184
		local a = math.floor((in3D and 196 or 255) * k * k + 0.5) -- 1185
		uiDraw:drawRect( -- 1186
			Rect(0, 0, w, h), -- 1186
			Color(9, 11, 17, a) -- 1186
		) -- 1186
		if not in3D then -- 1187
			art:tryPlace( -- 1188
				"ink_petal_mist", -- 1188
				"wipe_mist", -- 1188
				w * 0.5, -- 1188
				h * 0.5, -- 1188
				w * 0.65, -- 1188
				h * 0.65, -- 1188
				{ -- 1188
					color = toColor(PALETTE.inkMist), -- 1189
					opacity = 0.2 * self.wipeT, -- 1189
					layer = 5 -- 1189
				} -- 1189
			) -- 1189
		end -- 1189
	end -- 1189
end -- 1121
function NarrativeRenderer.prototype.drawCutsceneDialogue(self, uiDraw, uiInkDraw, art, texts, p, w, h, safe, uiGlow) -- 1200
	if safe == nil then -- 1208
		safe = ZERO_SAFE_INSETS -- 1208
	end -- 1208
	if p.paused then -- 1211
		return -- 1212
	end -- 1212
	local key = p.room.key -- 1214
	local allowDialogue = (key == "prologue" or key == "city_night") and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide" and self.activeLine ~= nil and self.activeLine.id == "D34" or p.phase == "prologue-give") or (key == "gate" or key == "city_night") and p.phase == "gate-wait" or key == "tower" and p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 -- 1215
	local cx = w * 0.5 -- 1225
	local cy = ((key == "gate" or key == "city_night") and p.phase == "gate-wait" and 78 or 54) + safe.bottom * 0.5 -- 1226
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 1228
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 1229
		local capY = cy + 52 -- 1230
		drawSilkVeil( -- 1231
			uiDraw, -- 1231
			art, -- 1231
			"cut_mute_veil", -- 1231
			cx, -- 1231
			capY, -- 1231
			172, -- 1231
			26, -- 1231
			PALETTE.inkWarm, -- 1231
			0.76 * capAlpha, -- 1231
			0 -- 1231
		) -- 1231
		texts:put( -- 1232
			"xs", -- 1232
			self.muteCaption, -- 1232
			cx, -- 1232
			capY, -- 1232
			toColor(PALETTE.amberCore), -- 1232
			0.5, -- 1232
			0.5, -- 1232
			"Center", -- 1232
			1.4, -- 1232
			0.94 * capAlpha, -- 1232
			0.08 -- 1232
		) -- 1232
	end -- 1232
	if not allowDialogue or self.activeLine == nil then -- 1235
		return -- 1236
	end -- 1236
	self.lastRenderMode = "cinematic" -- 1238
	local sp = speakerIdOf(self.activeLine) -- 1239
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1240
	____exports.drawCinematicDialoguePanel( -- 1241
		uiDraw, -- 1241
		uiInkDraw, -- 1241
		uiGlow, -- 1241
		art, -- 1241
		texts, -- 1241
		{ -- 1241
			speaker = sp, -- 1242
			who = self.activeLine.who, -- 1243
			text = self.activeLine.text, -- 1244
			urgent = self.activeLine.urgent == true, -- 1245
			alpha = fadeOut, -- 1246
			elapsed = self.activeLineElapsed, -- 1247
			cx = cx, -- 1248
			cy = cy, -- 1249
			maxW = w - 56 - safe.left - safe.right, -- 1250
			slotPrefix = "cut_dlg", -- 1251
			pulsePhase = self.time -- 1252
		} -- 1252
	) -- 1252
end -- 1200
function NarrativeRenderer.prototype.isCombatNoiseFlash(self, fl) -- 1257
	return fl == "命中" or fl == "打空" or fl == "翻滚" or fl == "翻滚结束" or (string.find(fl, "敌兵出现", nil, true) or 0) - 1 == 0 or (string.find(fl, "盾面挡下", nil, true) or 0) - 1 == 0 -- 1258
end -- 1257
function NarrativeRenderer.prototype.isKeyHintSegment(self, seg) -- 1266
	return (string.find(seg, "按 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "点 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Shift", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Ctrl", nil, true) or 0) - 1 >= 0 or (string.find(seg, "A/D", nil, true) or 0) - 1 >= 0 or (string.find(seg, "限时", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 再玩", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拉开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 敲", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 递", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 送", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 交", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拿", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 选", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 1", nil, true) or 0) - 1 >= 0 -- 1267
end -- 1266
function NarrativeRenderer.prototype.stripKeyHintClause(self, fl) -- 1289
	if not self:isKeyHintSegment(fl) then -- 1290
		return fl -- 1291
	end -- 1291
	local parts = __TS__StringSplit(fl, " · ") -- 1293
	if #parts <= 1 then -- 1294
		return "" -- 1295
	end -- 1295
	local kept = {} -- 1297
	local i = 0 -- 1298
	do -- 1298
		i = 0 -- 1299
		while i < #parts do -- 1299
			local seg = __TS__StringTrim(parts[i + 1]) -- 1300
			if seg ~= "" and not self:isKeyHintSegment(seg) then -- 1301
				kept[#kept + 1] = seg -- 1302
			end -- 1302
			i = i + 1 -- 1299
		end -- 1299
	end -- 1299
	return table.concat(kept, " · ") -- 1305
end -- 1289
function NarrativeRenderer.prototype.splitInlineKeySegments(self, text) -- 1308
	local out = {} -- 1309
	local cursor = 0 -- 1310
	while cursor < #text do -- 1311
		local lb = (string.find( -- 1312
			text, -- 1312
			"[", -- 1312
			math.max(cursor + 1, 1), -- 1312
			true -- 1312
		) or 0) - 1 -- 1312
		if lb < 0 then -- 1313
			out[#out + 1] = { -- 1314
				isKey = false, -- 1314
				value = __TS__StringSlice(text, cursor) -- 1314
			} -- 1314
			break -- 1315
		end -- 1315
		local rb = (string.find( -- 1317
			text, -- 1317
			"]", -- 1317
			math.max(lb + 1 + 1, 1), -- 1317
			true -- 1317
		) or 0) - 1 -- 1317
		if rb < 0 or rb - lb - 1 <= 0 or rb - lb - 1 > 16 then -- 1318
			out[#out + 1] = { -- 1319
				isKey = false, -- 1319
				value = __TS__StringSlice(text, cursor) -- 1319
			} -- 1319
			break -- 1320
		end -- 1320
		if lb > cursor then -- 1322
			out[#out + 1] = { -- 1323
				isKey = false, -- 1323
				value = __TS__StringSlice(text, cursor, lb) -- 1323
			} -- 1323
		end -- 1323
		out[#out + 1] = { -- 1325
			isKey = true, -- 1325
			value = __TS__StringSlice(text, lb + 1, rb) -- 1325
		} -- 1325
		cursor = rb + 1 -- 1326
	end -- 1326
	return out -- 1328
end -- 1308
function NarrativeRenderer.prototype.measureInlineSegments(self, segs, fontSize) -- 1331
	local total = 0 -- 1332
	local i = 0 -- 1333
	do -- 1333
		i = 0 -- 1334
		while i < #segs do -- 1334
			local seg = segs[i + 1] -- 1335
			if seg.isKey then -- 1336
				total = total + (math.max( -- 1337
					24, -- 1337
					visualTextWidth(seg.value, 14) + 14 -- 1337
				) + 6) -- 1337
			else -- 1337
				total = total + visualTextWidth(seg.value, fontSize) -- 1339
			end -- 1339
			i = i + 1 -- 1334
		end -- 1334
	end -- 1334
	return total -- 1342
end -- 1331
function NarrativeRenderer.prototype.drawInlineSegments(self, uiInkDraw, texts, segs, startX, cy, bucket, fontSize, accent, textCol, alpha, urgent) -- 1345
	local x = startX -- 1358
	local i = 0 -- 1359
	do -- 1359
		i = 0 -- 1360
		while i < #segs do -- 1360
			local seg = segs[i + 1] -- 1361
			if seg.isKey then -- 1362
				local kw = math.max( -- 1363
					24, -- 1363
					visualTextWidth(seg.value, 14) + 14 -- 1363
				) -- 1363
				drawSilkKeycap( -- 1364
					uiInkDraw, -- 1364
					texts, -- 1364
					x + 3, -- 1364
					cy - 10, -- 1364
					kw, -- 1364
					20, -- 1364
					seg.value, -- 1364
					accent, -- 1364
					alpha, -- 1364
					urgent -- 1364
				) -- 1364
				x = x + (kw + 6) -- 1365
			elseif seg.value ~= "" then -- 1366
				texts:put( -- 1367
					bucket, -- 1367
					seg.value, -- 1367
					x, -- 1367
					cy, -- 1367
					toColor(textCol), -- 1367
					0, -- 1367
					0.5, -- 1367
					"Left", -- 1367
					0.4, -- 1367
					0.98 * alpha, -- 1367
					0.12 -- 1367
				) -- 1367
				x = x + visualTextWidth(seg.value, fontSize) -- 1368
			end -- 1368
			i = i + 1 -- 1360
		end -- 1360
	end -- 1360
end -- 1345
function NarrativeRenderer.prototype.drawPrologueEscapeGuide(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe, guide) -- 1374
	self:drawGuidanceStrip( -- 1388
		uiDraw, -- 1388
		uiInkDraw, -- 1388
		uiGlow, -- 1388
		art, -- 1388
		texts, -- 1388
		p, -- 1388
		w, -- 1388
		h, -- 1388
		true, -- 1388
		inputMode, -- 1388
		gamepadLayout, -- 1388
		safe, -- 1388
		false, -- 1388
		guide, -- 1388
		true -- 1388
	) -- 1388
end -- 1374
function NarrativeRenderer.prototype.drawGuidanceStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, hasRouteTrackTop, precomputedGuide, ignoreLetterbox) -- 1398
	if hasRouteTrackTop == nil then -- 1411
		hasRouteTrackTop = false -- 1411
	end -- 1411
	if ignoreLetterbox == nil then -- 1413
		ignoreLetterbox = false -- 1413
	end -- 1413
	if not ignoreLetterbox and self.letterbox > 0.45 then -- 1415
		return -- 1416
	end -- 1416
	if p.craftBench.active or p.reloadOpen and p.room.key ~= "tutorial" then -- 1418
		return -- 1419
	end -- 1419
	local rawGuide = self:resolveGuideWithFlash(p, assistHintsEnabled, precomputedGuide) -- 1421
	local guide = p.room.key == "tower" and p.phase == "tower-desk" and self.towerDeskTalkFinished and __TS__ObjectAssign({}, rawGuide, {urgent = true}) or rawGuide -- 1422
	if guide.headline == "" then -- 1425
		return -- 1426
	end -- 1426
	local text = assistHintsEnabled and getActiveTarget():adaptHintSentence(guide.headline, inputMode, gamepadLayout) or guide.headline -- 1428
	local hasGateTopHud = (p.room.key == "gate" or p.room.key == "city_night") and (p.phase == "gate-idle" or p.phase == "gate-hold" or p.phase == "gate-wait" or p.phase == "gate-hand") -- 1432
	local hasTalentTopHud = #p:getStoryTalentOffers() > 0 and not p.craftBench.active and not p.reloadOpen -- 1434
	if hasTalentTopHud and not guide.urgent then -- 1435
		return -- 1436
	end -- 1436
	local cx = w * 0.5 -- 1439
	local topOffset = hasGateTopHud and 114 or (hasRouteTrackTop and 74 or 46) -- 1440
	local alpha = self.bannerT > 1.8 and not guide.urgent and 0.58 or 0.96 -- 1441
	if not assistHintsEnabled then -- 1444
		local cy = h - topOffset - safe.top -- 1445
		local hasCue = guide.cue ~= "" -- 1446
		local textW = visualTextWidth(text, 15) -- 1447
		local contentW = textW + (hasCue and 36 or 0) -- 1448
		local stripW = math.min( -- 1449
			w - 360 - safe.left - safe.right, -- 1449
			math.max(240, contentW + 76) -- 1449
		) -- 1449
		drawSilkVeil( -- 1450
			uiDraw, -- 1450
			art, -- 1450
			"guide_top_veil", -- 1450
			cx, -- 1450
			cy, -- 1450
			stripW, -- 1450
			30, -- 1450
			guide.urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 1450
			0.68 * alpha, -- 1450
			-1 -- 1450
		) -- 1450
		drawHairline( -- 1451
			uiInkDraw, -- 1451
			art, -- 1451
			"guide_top_line", -- 1451
			cx, -- 1451
			cy + 13, -- 1451
			stripW * 0.56, -- 1451
			guide.urgent and PALETTE.rouge or PALETTE.silkDim, -- 1451
			(guide.urgent and 0.64 or 0.34) * alpha, -- 1451
			false, -- 1451
			2 -- 1451
		) -- 1451
		if hasCue then -- 1452
			local startX = cx - contentW * 0.5 -- 1453
			local cueCol = guide.urgent and PALETTE.rouge or (p.childMode and PALETTE.amber or PALETTE.cyan) -- 1454
			drawBlossomDot( -- 1455
				uiInkDraw, -- 1455
				art, -- 1455
				"guide_cue_dot", -- 1455
				startX + 4, -- 1455
				cy, -- 1455
				8, -- 1455
				cueCol, -- 1455
				0.88 * alpha, -- 1455
				4 -- 1455
			) -- 1455
			texts:put( -- 1456
				"xs", -- 1456
				guide.cue, -- 1456
				startX + 18, -- 1456
				cy, -- 1456
				toColor(guide.urgent and PALETTE.crimsonCore or cueCol), -- 1456
				0.5, -- 1456
				0.5, -- 1456
				"Center", -- 1456
				0, -- 1456
				0.94 * alpha, -- 1456
				0.08 -- 1456
			) -- 1456
			uiInkDraw:drawSegment( -- 1457
				Vec2(startX + 29, cy - 6), -- 1457
				Vec2(startX + 29, cy + 6), -- 1457
				0.65, -- 1457
				toColor(PALETTE.silkDim, 95 * alpha) -- 1457
			) -- 1457
			texts:put( -- 1458
				"xs", -- 1458
				text, -- 1458
				startX + 36, -- 1458
				cy, -- 1458
				toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1458
				0, -- 1458
				0.5, -- 1458
				"Left", -- 1458
				0.6, -- 1458
				0.94 * alpha, -- 1458
				0.08 -- 1458
			) -- 1458
		else -- 1458
			texts:put( -- 1460
				"xs", -- 1460
				text, -- 1460
				cx, -- 1460
				cy, -- 1460
				toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1460
				0.5, -- 1460
				0.5, -- 1460
				"Center", -- 1460
				0.6, -- 1460
				0.92 * alpha, -- 1460
				0.08 -- 1460
			) -- 1460
		end -- 1460
		return -- 1462
	end -- 1462
	if text ~= self.lastGuideText then -- 1466
		if self.lastGuideText ~= "" then -- 1467
			self.guideChangeT = 0.45 -- 1468
		end -- 1468
		self.lastGuideText = text -- 1470
	end -- 1470
	if self.lastActorRole ~= "" and self.lastActorRole ~= guide.actorRole then -- 1472
		self.roleSwitchT = 1.4 -- 1473
	end -- 1473
	self.lastActorRole = guide.actorRole -- 1475
	local changePop = self.guideChangeT > 0 and math.sin(self.guideChangeT / 0.45 * math.pi) or 0 -- 1477
	local cy = h - topOffset - safe.top - changePop * 3.5 -- 1478
	local isChild = guide.actorRole == "xiaoman" -- 1480
	local roleLabel = isChild and "满 · 小满" or "戍 · 周戍" -- 1481
	local roleAccent = isChild and PALETTE.amber or PALETTE.cyan -- 1482
	local cardAccent = guide.urgent and PALETTE.rouge or roleAccent -- 1483
	local roleW = 84 -- 1484
	local cueW = guide.cue ~= "" and 30 or 0 -- 1485
	local hasSteps = guide.stepProgress ~= nil and guide.stepProgress.total > 1 -- 1486
	local stepCount = hasSteps and math.min(6, guide.stepProgress.total) or 0 -- 1487
	local stepW = hasSteps and stepCount * 12 + 38 or 0 -- 1488
	local maxCardW = math.max(360, w - 410 - safe.left - safe.right) -- 1490
	local segs = self:splitInlineKeySegments(text) -- 1491
	local bucket = "sm" -- 1492
	local fontSize = 18 -- 1493
	local textW = self:measureInlineSegments(segs, fontSize) -- 1494
	local chromeW = 16 + roleW + 10 + cueW + (hasSteps and stepW + 14 or 0) + 18 -- 1495
	if chromeW + textW > maxCardW then -- 1496
		bucket = "xs" -- 1497
		fontSize = 15 -- 1498
		textW = self:measureInlineSegments(segs, fontSize) -- 1499
	end -- 1499
	local cardW = math.min( -- 1501
		maxCardW, -- 1501
		math.max(310, chromeW + textW) -- 1501
	) -- 1501
	local cardH = 40 -- 1502
	local leftX = cx - cardW * 0.5 -- 1503
	local botY = cy - cardH * 0.5 -- 1504
	local fillCol = guide.urgent and Color( -- 1507
		36, -- 1508
		16, -- 1508
		20, -- 1508
		math.floor(234 * alpha + 0.5) -- 1508
	) or Color( -- 1509
		12, -- 1509
		16, -- 1509
		24, -- 1509
		math.floor(226 * alpha + 0.5) -- 1509
	) -- 1509
	local borderCol = toColor(cardAccent, (guide.urgent and 215 or 155) * alpha) -- 1510
	uiDraw:drawRect( -- 1511
		Rect(leftX, botY, cardW, cardH), -- 1511
		fillCol, -- 1511
		1, -- 1511
		borderCol -- 1511
	) -- 1511
	uiInkDraw:drawSegment( -- 1512
		Vec2(leftX + 6, botY + cardH - 1), -- 1512
		Vec2(leftX + cardW - 6, botY + cardH - 1), -- 1512
		0.9, -- 1512
		toColor(PALETTE.moonPale, 70 * alpha) -- 1512
	) -- 1512
	uiDraw:drawRect( -- 1515
		Rect(leftX, botY, 3.5, cardH), -- 1515
		toColor(cardAccent, 242 * alpha) -- 1515
	) -- 1515
	if changePop > 0.02 then -- 1516
		fillRadialGlow( -- 1517
			uiGlow, -- 1517
			leftX + 24, -- 1517
			cy, -- 1517
			56, -- 1517
			24, -- 1517
			toColor(cardAccent, 115 * changePop * alpha), -- 1517
			Color(cardAccent.r, cardAccent.g, cardAccent.b, 0), -- 1517
			12 -- 1517
		) -- 1517
	end -- 1517
	local cursorX = leftX + 12 -- 1521
	local switchPulse = self.roleSwitchT > 0 and 0.5 + 0.5 * math.sin(self.time * 10.5) or 0 -- 1522
	local roleBoxH = 24 -- 1523
	local roleBoxY = cy - roleBoxH * 0.5 -- 1524
	local roleBg = self.roleSwitchT > 0 and toColor(roleAccent, (92 + 68 * switchPulse) * alpha) or Color( -- 1525
		20, -- 1527
		26, -- 1527
		36, -- 1527
		math.floor(218 * alpha + 0.5) -- 1527
	) -- 1527
	uiDraw:drawRect( -- 1528
		Rect(cursorX, roleBoxY, roleW, roleBoxH), -- 1528
		roleBg, -- 1528
		self.roleSwitchT > 0 and 1.5 or 0.9, -- 1528
		toColor(roleAccent, (self.roleSwitchT > 0 and 250 or 195) * alpha) -- 1528
	) -- 1528
	if self.roleSwitchT > 0 then -- 1529
		fillRadialGlow( -- 1530
			uiGlow, -- 1530
			cursorX + roleW * 0.5, -- 1530
			cy, -- 1530
			52, -- 1530
			22, -- 1530
			toColor(roleAccent, 95 * switchPulse * alpha), -- 1530
			Color(roleAccent.r, roleAccent.g, roleAccent.b, 0), -- 1530
			12 -- 1530
		) -- 1530
	end -- 1530
	texts:put( -- 1532
		"xs", -- 1532
		roleLabel, -- 1532
		cursorX + roleW * 0.5, -- 1532
		cy, -- 1532
		toColor(isChild and PALETTE.amberCore or PALETTE.cyanCore), -- 1532
		0.5, -- 1532
		0.5, -- 1532
		"Center", -- 1532
		0.6, -- 1532
		0.98 * alpha, -- 1532
		0.08 -- 1532
	) -- 1532
	cursorX = cursorX + (roleW + 10) -- 1533
	if guide.cue ~= "" then -- 1536
		drawDiamond( -- 1537
			uiInkDraw, -- 1537
			cursorX + 9, -- 1537
			cy, -- 1537
			9.5, -- 1537
			9.5, -- 1537
			Color( -- 1537
				16, -- 1537
				20, -- 1537
				30, -- 1537
				math.floor(215 * alpha + 0.5) -- 1537
			), -- 1537
			1, -- 1537
			toColor(cardAccent, 210 * alpha) -- 1537
		) -- 1537
		texts:put( -- 1538
			"xs", -- 1538
			guide.cue, -- 1538
			cursorX + 9, -- 1538
			cy, -- 1538
			toColor(guide.urgent and PALETTE.crimsonCore or cardAccent), -- 1538
			0.5, -- 1538
			0.5, -- 1538
			"Center", -- 1538
			0, -- 1538
			0.98 * alpha, -- 1538
			0.08 -- 1538
		) -- 1538
		cursorX = cursorX + cueW -- 1539
	end -- 1539
	local textCol = guide.urgent and PALETTE.crimsonCore or PALETTE.textBright -- 1543
	self:drawInlineSegments( -- 1544
		uiInkDraw, -- 1544
		texts, -- 1544
		segs, -- 1544
		cursorX, -- 1544
		cy, -- 1544
		bucket, -- 1544
		fontSize, -- 1544
		cardAccent, -- 1544
		textCol, -- 1544
		alpha, -- 1544
		guide.urgent -- 1544
	) -- 1544
	if hasSteps and guide.stepProgress ~= nil then -- 1547
		local sp = guide.stepProgress -- 1548
		local rightEnd = leftX + cardW - 12 -- 1549
		local stepStr = (tostring(sp.current) .. "/") .. tostring(sp.total) -- 1550
		texts:put( -- 1551
			"xs", -- 1551
			stepStr, -- 1551
			rightEnd, -- 1551
			cy, -- 1551
			toColor(cardAccent), -- 1551
			1, -- 1551
			0.5, -- 1551
			"Right", -- 1551
			0.4, -- 1551
			0.92 * alpha, -- 1551
			0.08 -- 1551
		) -- 1551
		local dotsRight = rightEnd - 28 -- 1552
		local k = 0 -- 1553
		do -- 1553
			k = 0 -- 1554
			while k < stepCount do -- 1554
				local dx = dotsRight - (stepCount - 1 - k) * 12 -- 1555
				local filled = k < sp.current -- 1556
				local current = k == sp.current - 1 -- 1557
				if filled then -- 1558
					drawDiamond( -- 1559
						uiInkDraw, -- 1559
						dx, -- 1559
						cy, -- 1559
						current and 4.2 or 3.4, -- 1559
						current and 4.2 or 3.4, -- 1559
						toColor(cardAccent, 240 * alpha) -- 1559
					) -- 1559
				else -- 1559
					drawDiamond( -- 1561
						uiInkDraw, -- 1561
						dx, -- 1561
						cy, -- 1561
						3.2, -- 1561
						3.2, -- 1561
						Color(0, 0, 0, 0), -- 1561
						0.9, -- 1561
						toColor(PALETTE.silkDim, 145 * alpha) -- 1561
					) -- 1561
				end -- 1561
				k = k + 1 -- 1554
			end -- 1554
		end -- 1554
	end -- 1554
end -- 1398
function NarrativeRenderer.prototype.resolveSpeakerAnchor(self, p, sp) -- 1568
	if sp == "zhoushu" then -- 1569
		if not p.childMode then -- 1570
			return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1571
		end -- 1571
		if p.partner.alive then -- 1573
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 24, depth = p.partner.depth} -- 1574
		end -- 1574
		return nil -- 1576
	end -- 1576
	if sp == "xiaoman" then -- 1578
		if p.childMode then -- 1579
			return {x = p.player.x, y = p.player.y + p.player.h + 22, depth = p.player.depth} -- 1580
		end -- 1580
		if p.carryOn then -- 1582
			return {x = p.player.x - p.player.facing * 10, y = p.player.y + p.player.h + 30, depth = p.player.depth} -- 1583
		end -- 1583
		if p.partner.alive then -- 1589
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 22, depth = p.partner.depth} -- 1590
		end -- 1590
		return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1592
	end -- 1592
	if sp == "raider" then -- 1594
		local best -- 1595
		local bestDist = 1000000000 -- 1596
		local i = 0 -- 1597
		do -- 1597
			i = 0 -- 1598
			while i < #p.enemies do -- 1598
				local e = p.enemies[i + 1] -- 1599
				if e.alive then -- 1600
					local d = math.abs(e.x - p.player.x) -- 1601
					if d < bestDist then -- 1602
						bestDist = d -- 1603
						best = {x = e.x, y = e.y + e.h + 22, depth = e.depth or 0} -- 1604
					end -- 1604
				end -- 1604
				i = i + 1 -- 1598
			end -- 1598
		end -- 1598
		return best -- 1608
	end -- 1608
	if sp == "scavenger" then -- 1610
		local sx = p.scavX > 0 and p.scavX or p.ox + 520 -- 1611
		return {x = sx, y = 84, depth = 0} -- 1612
	end -- 1612
	if sp == "guard" and p.room.key == "tower" then -- 1614
		local gx = p.phase == "tower-enter" and p.ox + 490 or p.ox + 605 -- 1615
		return {x = gx, y = 112, depth = 0} -- 1616
	end -- 1616
	return nil -- 1618
end -- 1568
function NarrativeRenderer.prototype.drawBarkBubble(self, uiDraw, uiInkDraw, uiGlow, art, texts, line, anchor, cam, uiScale, w, h, safe, worldPromptActive) -- 1626
	local sp = speakerIdOf(line) -- 1641
	local urgent = line.urgent == true -- 1642
	local accent = ____exports.speakerAccentOf(sp, urgent) -- 1643
	local enterK = math.max( -- 1644
		0, -- 1644
		math.min(1, self.activeLineElapsed / 0.14) -- 1644
	) -- 1644
	local ease = 1 - (1 - enterK) * (1 - enterK) -- 1645
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1646
	local alpha = (0.28 + 0.72 * ease) * fadeOut -- 1647
	local pt = cam:worldToScreen(anchor.x, anchor.y, anchor.depth) -- 1649
	local scale = math.max(0.25, uiScale) -- 1650
	local rawX = pt.x / scale -- 1651
	local rawY = pt.y / scale + (worldPromptActive and 42 or 0) + (1 - ease) * -6 -- 1652
	local nameLabel = line.who ~= "" and line.who or ____exports.speakerSealOf(sp) -- 1654
	local nameW = visualTextWidth(nameLabel, 15) -- 1655
	local maxBubW = math.min(w - 64 - safe.left - safe.right, 520) -- 1656
	local bodySmW = visualTextWidth(line.text, 18) -- 1657
	local useXs = nameW + bodySmW + 46 > maxBubW -- 1658
	local bodyW = useXs and visualTextWidth(line.text, 15) or bodySmW -- 1659
	local bubW = math.min( -- 1660
		maxBubW, -- 1660
		math.max(180, nameW + bodyW + 48) -- 1660
	) -- 1660
	local bubH = 42 -- 1661
	local minX = bubW * 0.5 + 22 + safe.left -- 1663
	local maxX = w - bubW * 0.5 - 22 - safe.right -- 1664
	local bx = math.max( -- 1665
		minX, -- 1665
		math.min(maxX, rawX) -- 1665
	) -- 1665
	local minY = 98 + safe.bottom -- 1666
	local maxY = h - 118 - safe.top -- 1667
	local by = math.max( -- 1668
		minY, -- 1668
		math.min(maxY, rawY + bubH * 0.5 + 12) -- 1668
	) -- 1668
	self.lastRenderMode = "bark" -- 1670
	self.lastBubbleX = bx -- 1671
	self.lastBubbleY = by -- 1672
	local leftX = bx - bubW * 0.5 -- 1674
	local botY = by - bubH * 0.5 -- 1675
	local topY = by + bubH * 0.5 -- 1676
	fillRadialGlow( -- 1679
		uiGlow, -- 1680
		bx, -- 1681
		by, -- 1682
		bubW * 0.52, -- 1683
		bubH * 0.95, -- 1684
		toColor( -- 1685
			accent, -- 1685
			math.floor(32 * alpha + 0.5) -- 1685
		), -- 1685
		toColor(accent, 0), -- 1686
		10 -- 1687
	) -- 1687
	uiDraw:drawRect( -- 1689
		Rect(leftX, botY, bubW, bubH), -- 1690
		Color( -- 1691
			10, -- 1691
			14, -- 1691
			22, -- 1691
			math.floor(234 * alpha + 0.5) -- 1691
		), -- 1691
		1.15, -- 1692
		toColor( -- 1693
			accent, -- 1693
			math.floor((urgent and 220 or 175) * alpha + 0.5) -- 1693
		) -- 1693
	) -- 1693
	drawHairline( -- 1695
		uiInkDraw, -- 1695
		art, -- 1695
		"bark_top_line", -- 1695
		bx, -- 1695
		topY, -- 1695
		bubW * 0.72, -- 1695
		accent, -- 1695
		0.72 * alpha, -- 1695
		false, -- 1695
		3 -- 1695
	) -- 1695
	local tipX = math.max( -- 1698
		leftX + 18, -- 1698
		math.min(leftX + bubW - 18, rawX) -- 1698
	) -- 1698
	uiDraw:drawPolygon( -- 1699
		{ -- 1700
			Vec2(tipX - 7, botY + 0.5), -- 1700
			Vec2(tipX + 7, botY + 0.5), -- 1700
			Vec2(tipX, botY - 8) -- 1700
		}, -- 1700
		Color( -- 1701
			10, -- 1701
			14, -- 1701
			22, -- 1701
			math.floor(234 * alpha + 0.5) -- 1701
		), -- 1701
		0.9, -- 1702
		toColor( -- 1703
			accent, -- 1703
			math.floor(175 * alpha + 0.5) -- 1703
		) -- 1703
	) -- 1703
	local padX = 14 -- 1707
	local nameX = leftX + padX -- 1708
	local divX = nameX + nameW + 9 -- 1709
	local textX = divX + 10 -- 1710
	texts:put( -- 1711
		"xs", -- 1711
		nameLabel, -- 1711
		nameX, -- 1711
		by, -- 1711
		toColor(urgent and PALETTE.crimsonCore or accent), -- 1711
		0, -- 1711
		0.5, -- 1711
		"Left", -- 1711
		0.8, -- 1711
		0.96 * alpha, -- 1711
		0.08 -- 1711
	) -- 1711
	uiInkDraw:drawSegment( -- 1712
		Vec2(divX, by - 9), -- 1712
		Vec2(divX, by + 9), -- 1712
		0.8, -- 1712
		toColor( -- 1712
			accent, -- 1712
			math.floor(115 * alpha + 0.5) -- 1712
		) -- 1712
	) -- 1712
	texts:put( -- 1713
		useXs and "xs" or "sm", -- 1714
		line.text, -- 1715
		textX, -- 1716
		by, -- 1717
		toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 1718
		0, -- 1719
		0.5, -- 1720
		"Left", -- 1721
		useXs and 0.5 or 0.7, -- 1722
		0.99 * alpha, -- 1723
		0.08 -- 1724
	) -- 1724
end -- 1626
function NarrativeRenderer.prototype.drawNeedleNotePeek(self, uiDraw, uiInkDraw, art, texts, w, h, safe) -- 1731
	local fadeIn = math.min(1, (2.8 - self.notePeekT) / 0.28) -- 1740
	local fadeOut = math.min(1, self.notePeekT / 0.55) -- 1741
	local alpha = math.max( -- 1742
		0, -- 1742
		math.min(1, fadeIn * fadeOut) -- 1742
	) -- 1742
	if alpha <= 0.02 then -- 1743
		return -- 1744
	end -- 1744
	local cardW = 276 -- 1746
	local cardH = 86 -- 1747
	local cx = w - cardW * 0.5 - 28 - safe.right -- 1748
	local cy = h - 134 - safe.top -- 1749
	local lx = cx - cardW * 0.5 -- 1750
	local by = cy - cardH * 0.5 -- 1751
	if not art:tryPlace( -- 1753
		"ink_song_paper", -- 1753
		"note_peek_paper", -- 1753
		cx, -- 1753
		cy, -- 1753
		cardW, -- 1753
		cardH, -- 1753
		{opacity = 0.94 * alpha, layer = 1} -- 1753
	) then -- 1753
		uiDraw:drawRect( -- 1754
			Rect(lx, by, cardW, cardH), -- 1754
			toColor( -- 1754
				PALETTE.xuanPaper, -- 1754
				math.floor(240 * alpha + 0.5) -- 1754
			), -- 1754
			1, -- 1754
			toColor( -- 1754
				PALETTE.rouge, -- 1754
				math.floor(145 * alpha + 0.5) -- 1754
			) -- 1754
		) -- 1754
	end -- 1754
	uiInkDraw:drawRect( -- 1756
		Rect(lx + 6, by + 6, cardW - 12, cardH - 12), -- 1756
		Color(0, 0, 0, 0), -- 1756
		0.8, -- 1756
		toColor( -- 1756
			PALETTE.rouge, -- 1756
			math.floor(118 * alpha + 0.5) -- 1756
		) -- 1756
	) -- 1756
	art:tryPlacePath( -- 1757
		"assets/art/sprites_fe.clip|tower_pouch_note", -- 1757
		"note_peek_pouch", -- 1757
		lx + 34, -- 1757
		cy, -- 1757
		42, -- 1757
		34, -- 1757
		{ -- 1757
			anchorX = 0.5, -- 1758
			anchorY = 0.5, -- 1758
			preserveAspect = true, -- 1758
			smooth = false, -- 1758
			opacity = 0.95 * alpha, -- 1758
			layer = 3 -- 1758
		} -- 1758
	) -- 1758
	local tx = lx + 64 -- 1760
	texts:put( -- 1761
		"xs", -- 1761
		"红布袋 · 托孤手书", -- 1761
		tx, -- 1761
		cy + 22, -- 1761
		toColor(PALETTE.rouge), -- 1761
		0, -- 1761
		0.5, -- 1761
		"Left", -- 1761
		1.2, -- 1761
		0.9 * alpha, -- 1761
		0 -- 1761
	) -- 1761
	texts:put( -- 1762
		"sm", -- 1762
		NEEDLE_NOTE_LINES[1], -- 1762
		tx, -- 1762
		cy - 2, -- 1762
		toColor(PALETTE.xuanInk), -- 1762
		0, -- 1762
		0.5, -- 1762
		"Left", -- 1762
		0.6, -- 1762
		0.96 * alpha, -- 1762
		0 -- 1762
	) -- 1762
	texts:put( -- 1763
		"xs", -- 1763
		"—— " .. NEEDLE_NOTE_LINES[2], -- 1763
		lx + cardW - 16, -- 1763
		cy - 24, -- 1763
		toColor(PALETTE.xuanInkSub), -- 1763
		1, -- 1763
		0.5, -- 1763
		"Right", -- 1763
		1, -- 1763
		0.88 * alpha, -- 1763
		0 -- 1763
	) -- 1763
end -- 1731
function NarrativeRenderer.prototype.drawInteractiveStoryDialog(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe) -- 1769
	local curId = p:getCurrentStoryDialogId() -- 1782
	local line = dialogueById(curId) -- 1783
	if line == nil then -- 1784
		return -- 1785
	end -- 1785
	self.lastRenderMode = "cinematic" -- 1787
	local cx = w * 0.5 -- 1788
	local touchLift = inputMode == "touch" and 28 or 0 -- 1789
	local cy = 62 + touchLift + safe.bottom * 0.5 -- 1790
	local stepNum = p.storyDialogIdx + 1 -- 1791
	local totalNum = #p.storyDialogIds -- 1792
	local ready = p.storyDialogElapsed >= 0.3 -- 1793
	local rawPrompt = inputMode == "touch" and ((("轻触继续  (" .. tostring(stepNum)) .. "/") .. tostring(totalNum)) .. ")" or ((("按 E / 空格 / 左键 继续  (" .. tostring(stepNum)) .. "/") .. tostring(totalNum)) .. ")" -- 1794
	local promptText = getActiveTarget():adaptHintSentence(rawPrompt, inputMode, gamepadLayout) -- 1797
	local subPulse = ready and 0.7 + 0.3 * math.sin(self.time * 4.2) or 0.35 -- 1798
	____exports.drawCinematicDialoguePanel( -- 1800
		uiDraw, -- 1800
		uiInkDraw, -- 1800
		uiGlow, -- 1800
		art, -- 1800
		texts, -- 1800
		{ -- 1800
			speaker = speakerIdOf(line), -- 1801
			who = line.who, -- 1802
			text = line.text, -- 1803
			subText = promptText, -- 1804
			subAlpha = subPulse, -- 1805
			urgent = line.urgent == true, -- 1806
			alpha = 0.99, -- 1807
			elapsed = p.storyDialogElapsed, -- 1808
			cx = cx, -- 1809
			cy = cy, -- 1810
			maxW = w - 56 - safe.left - safe.right, -- 1811
			slotPrefix = "story_dlg", -- 1812
			pulsePhase = self.time -- 1813
		} -- 1813
	) -- 1813
end -- 1769
function NarrativeRenderer.prototype.drawDiscoveryMarkers(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, cam, uiScale, assistHintsEnabled, inputMode, gamepadLayout, w, h, safe) -- 1820
	local key = p.room.key -- 1836
	local ox = p.ox -- 1837
	local px = p.player.x -- 1838
	local target -- 1839
	if key == "prologue" and p.phase == "prologue-follow" then -- 1841
		if not self.triggeredBeats.opt_pinwheel and math.abs(px - (ox + 125)) <= 165 then -- 1842
			target = {beat = "opt_pinwheel", wx = ox + 125, wy = 76, label = "纸风车"} -- 1843
		elseif not self.triggeredBeats.p3_well and math.abs(px - (ox + 485)) <= 150 then -- 1844
			target = {beat = "p3_well", wx = ox + 485, wy = 68, label = "红绳木桶"} -- 1845
		end -- 1845
	elseif key == "s2-drygoods" then -- 1847
		if self.lastS2BoardOpen and not self.triggeredBeats.opt_shadowdisc and math.abs(px - (ox + 555)) <= 155 then -- 1848
			target = {beat = "opt_shadowdisc", wx = ox + 555, wy = 74, label = "影戏盘"} -- 1849
		elseif not self.triggeredBeats.opt_needlebox and math.abs(px - (ox + 1360)) <= 165 then -- 1850
			target = {beat = "opt_needlebox", wx = ox + 1360, wy = 72, label = "旧针线匣"} -- 1851
		end -- 1851
	elseif key == "outside" and not self.triggeredBeats.opt_shell and math.abs(px - (ox + 890)) <= 160 then -- 1853
		target = {beat = "opt_shell", wx = ox + 890, wy = 78, label = "贝壳风铃"} -- 1854
	elseif key == "forest" and not self.triggeredBeats.opt_hollow and math.abs(px - (ox + 350)) <= 145 then -- 1855
		target = {beat = "opt_hollow", wx = ox + 350, wy = 56, label = "老松树洞"} -- 1856
	elseif key == "tower" and p.phase == "tower-wait" and not self.triggeredBeats.opt_lantern and math.abs(px - (ox + 345)) <= 135 then -- 1857
		target = {beat = "opt_lantern", wx = ox + 345, wy = 74, label = "晓风旧灯"} -- 1858
	end -- 1858
	if target == nil then -- 1861
		return -- 1862
	end -- 1862
	local scale = math.max(0.25, uiScale) -- 1864
	local pt = cam:worldToScreen(target.wx, target.wy, 0) -- 1865
	local sx = math.max( -- 1866
		72 + safe.left, -- 1866
		math.min(w - 72 - safe.right, pt.x / scale) -- 1866
	) -- 1866
	local sy = math.max( -- 1867
		96 + safe.bottom, -- 1867
		math.min( -- 1867
			h - 110 - safe.top, -- 1867
			pt.y / scale + math.sin(self.time * 3) * 3 -- 1867
		) -- 1867
	) -- 1867
	local pulse = 0.65 + 0.35 * math.sin(self.time * 4) -- 1868
	fillRadialGlow( -- 1870
		uiGlow, -- 1870
		sx, -- 1870
		sy, -- 1870
		26, -- 1870
		26, -- 1870
		Color( -- 1870
			246, -- 1870
			208, -- 1870
			134, -- 1870
			math.floor(74 * pulse + 0.5) -- 1870
		), -- 1870
		Color(246, 208, 134, 0), -- 1870
		10 -- 1870
	) -- 1870
	drawBlossomDot( -- 1871
		uiInkDraw, -- 1871
		art, -- 1871
		"disc_glint", -- 1871
		sx, -- 1871
		sy, -- 1871
		10, -- 1871
		PALETTE.amberCore, -- 1871
		0.92 * pulse, -- 1871
		4 -- 1871
	) -- 1871
	local nearEnough = math.abs(px - target.wx) <= 95 -- 1873
	if nearEnough then -- 1874
		local rawTag = assistHintsEnabled and (getActiveTarget():adaptWorldKeyTag("E", inputMode, gamepadLayout) .. " 细看 · ") .. target.label or "细看 · " .. target.label -- 1875
		local tw = visualTextWidth(rawTag, 15) + 28 -- 1878
		drawSilkVeil( -- 1879
			uiDraw, -- 1879
			art, -- 1879
			"disc_tag_veil", -- 1879
			sx, -- 1879
			sy + 24, -- 1879
			tw, -- 1879
			24, -- 1879
			PALETTE.inkWash, -- 1879
			0.78, -- 1879
			1 -- 1879
		) -- 1879
		texts:put( -- 1880
			"xs", -- 1880
			rawTag, -- 1880
			sx, -- 1880
			sy + 24, -- 1880
			toColor(PALETTE.amberCore), -- 1880
			0.5, -- 1880
			0.5, -- 1880
			"Center", -- 1880
			0.6, -- 1880
			0.94, -- 1880
			0.08 -- 1880
		) -- 1880
	end -- 1880
end -- 1820
function NarrativeRenderer.prototype.drawDialogueStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, safe, cam, uiScale, worldPromptActive) -- 1890
	if uiScale == nil then -- 1902
		uiScale = 1 -- 1902
	end -- 1902
	if worldPromptActive == nil then -- 1903
		worldPromptActive = false -- 1903
	end -- 1903
	self.lastRenderMode = "none" -- 1905
	local cx = w * 0.5 -- 1906
	local touchLift = inputMode == "touch" and self.letterbox <= 0.4 and 22 or 0 -- 1907
	local cy = (self.letterbox > 0.4 and 46 or 54) + touchLift + safe.bottom * 0.5 -- 1908
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 1911
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 1912
		local capY = cy + 52 -- 1913
		drawSilkVeil( -- 1914
			uiDraw, -- 1914
			art, -- 1914
			"mute_sfx_veil", -- 1914
			cx, -- 1914
			capY, -- 1914
			172, -- 1914
			26, -- 1914
			PALETTE.inkWarm, -- 1914
			0.76 * capAlpha, -- 1914
			0 -- 1914
		) -- 1914
		texts:put( -- 1915
			"xs", -- 1915
			self.muteCaption, -- 1915
			cx, -- 1915
			capY, -- 1915
			toColor(PALETTE.amberCore), -- 1915
			0.5, -- 1915
			0.5, -- 1915
			"Center", -- 1915
			1.4, -- 1915
			0.94 * capAlpha, -- 1915
			0.08 -- 1915
		) -- 1915
	end -- 1915
	if (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-count" then -- 1918
		local done = p.countTick >= GATE_COUNT_END -- 1919
		self.lastRenderMode = "cinematic" -- 1920
		____exports.drawCinematicDialoguePanel( -- 1921
			uiDraw, -- 1921
			uiInkDraw, -- 1921
			uiGlow, -- 1921
			art, -- 1921
			texts, -- 1921
			{ -- 1921
				speaker = done and "xiaoman" or "narrator", -- 1922
				who = done and "小满" or "", -- 1923
				text = done and "……二十了。我往北去了。" or "铁门合拢了。她在门外安静地数着数，等里面的人出来……", -- 1924
				alpha = 0.98, -- 1925
				elapsed = 0.5, -- 1926
				cx = cx, -- 1927
				cy = cy, -- 1928
				maxW = w - 56 - safe.left - safe.right, -- 1929
				slotPrefix = "gate_cnt_dlg", -- 1930
				pulsePhase = self.time -- 1931
			} -- 1931
		) -- 1931
		return -- 1933
	end -- 1933
	if self.activeLine == nil then -- 1936
		return -- 1937
	end -- 1937
	local sp = speakerIdOf(self.activeLine) -- 1940
	local tier = dialogueTierOf(self.activeLine) -- 1941
	if tier == "bark" and self.activeLine.urgent ~= true and self:isCombatHot(p) then -- 1944
		return -- 1945
	end -- 1945
	if tier == "bark" and cam ~= nil then -- 1949
		local anchor = self:resolveSpeakerAnchor(p, sp) -- 1950
		if anchor ~= nil then -- 1951
			self:drawBarkBubble( -- 1952
				uiDraw, -- 1953
				uiInkDraw, -- 1954
				uiGlow, -- 1955
				art, -- 1956
				texts, -- 1957
				self.activeLine, -- 1958
				anchor, -- 1959
				cam, -- 1960
				uiScale, -- 1961
				w, -- 1962
				h, -- 1963
				safe, -- 1964
				worldPromptActive -- 1965
			) -- 1965
			return -- 1967
		end -- 1967
	end -- 1967
	self.lastRenderMode = "cinematic" -- 1972
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1973
	____exports.drawCinematicDialoguePanel( -- 1974
		uiDraw, -- 1974
		uiInkDraw, -- 1974
		uiGlow, -- 1974
		art, -- 1974
		texts, -- 1974
		{ -- 1974
			speaker = sp, -- 1975
			who = self.activeLine.who, -- 1976
			text = self.activeLine.text, -- 1977
			urgent = self.activeLine.urgent == true, -- 1978
			alpha = fadeOut, -- 1979
			elapsed = self.activeLineElapsed, -- 1980
			cx = cx, -- 1981
			cy = cy, -- 1982
			maxW = w - 56 - safe.left - safe.right, -- 1983
			slotPrefix = "main_dlg", -- 1984
			pulsePhase = self.time -- 1985
		} -- 1985
	) -- 1985
end -- 1890
function NarrativeRenderer.prototype.resolveGuideWithFlash(self, p, assistHintsEnabled, precomputed) -- 1990
	local base = precomputed or resolveObjectiveGuide(p, assistHintsEnabled) -- 1995
	if p.room.key == "tutorial" then -- 1996
		return base -- 1997
	end -- 1997
	if p.flash ~= "" and p.flashT > 0 and not self:isCombatNoiseFlash(p.flash) then -- 1999
		if not assistHintsEnabled then -- 2000
			local cleanFlash = self:stripKeyHintClause(p.flash) -- 2001
			if cleanFlash ~= "" then -- 2002
				local isDanger = (string.find(cleanFlash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "追", nil, true) or 0) - 1 >= 0 -- 2003
				local cue = isDanger and "危" or ((p.room.key == "tower" or p.room.key == "prologue") and "" or (p.childMode and "潜" or "")) -- 2004
				return __TS__ObjectAssign({}, base, {cue = cue, headline = cleanFlash, urgent = isDanger}) -- 2005
			end -- 2005
		elseif not base.urgent then -- 2007
			local isDanger = (string.find(p.flash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "追", nil, true) or 0) - 1 >= 0 -- 2008
			if isDanger or (string.find(p.flash, "受惊", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "缺料", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "改制", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "退回", nil, true) or 0) - 1 >= 0 then -- 2009
				return __TS__ObjectAssign({}, base, {cue = isDanger and "危" or base.cue, headline = p.flash, urgent = isDanger}) -- 2010
			end -- 2010
		end -- 2010
	end -- 2010
	return base -- 2014
end -- 1990
function NarrativeRenderer.prototype.composeGuidanceLine(self, p, assistHintsEnabled) -- 2018
	local g = self:resolveGuideWithFlash(p, assistHintsEnabled) -- 2019
	return {cue = g.cue, text = g.headline, urgent = g.urgent} -- 2020
end -- 2018
function NarrativeRenderer.prototype.composeNarrativeLine(self, p, assistHintsEnabled) -- 2024
	if self.activeLine ~= nil then -- 2025
		local spoken = self.activeLine.who ~= "" and ((self.activeLine.who .. "：「") .. self.activeLine.text) .. "」" or self.activeLine.text -- 2026
		local cue = self.activeLine.who == "周戍" and "兄" or (self.activeLine.who == "小满" and "妹" or "") -- 2029
		return {cue = cue, text = spoken, urgent = self.activeLine.urgent == true} -- 2031
	end -- 2031
	return self:composeGuidanceLine(p, assistHintsEnabled) -- 2033
end -- 2024
function NarrativeRenderer.prototype.drawGateCountOverlay(self, uiDraw, uiInkDraw, art, texts, p, w, h) -- 2036
	local frac = math.min(1, p.countTick / GATE_COUNT_END) -- 2045
	local countNum = gateCountAtTick(p.countTick) -- 2046
	uiDraw:drawRect( -- 2047
		Rect(0, 0, w, h), -- 2047
		Color( -- 2047
			7, -- 2047
			9, -- 2047
			15, -- 2047
			math.floor(78 + frac * 116 + 0.5) -- 2047
		) -- 2047
	) -- 2047
	local cy = h * 0.56 -- 2049
	art:tryPlace( -- 2050
		"ink_petal_mist", -- 2050
		"gate_count_mist", -- 2050
		w * 0.5, -- 2050
		cy, -- 2050
		290, -- 2050
		220, -- 2050
		{ -- 2050
			color = toColor(PALETTE.inkMist), -- 2051
			opacity = 0.34 + frac * 0.2, -- 2051
			layer = 0 -- 2051
		} -- 2051
	) -- 2051
	drawMistCurve( -- 2053
		art, -- 2053
		"gate_count_wisp", -- 2053
		w * 0.5, -- 2053
		cy - 8, -- 2053
		420, -- 2053
		76, -- 2053
		PALETTE.jadeMist, -- 2053
		0.22, -- 2053
		0 -- 2053
	) -- 2053
	local numZh = toChineseUpper(countNum) -- 2055
	texts:put( -- 2056
		"title", -- 2056
		numZh, -- 2056
		w * 0.5, -- 2056
		cy + 8, -- 2056
		toColor(PALETTE.textBright), -- 2056
		0.5, -- 2056
		0.5, -- 2056
		"Center", -- 2056
		12, -- 2056
		0.42 + frac * 0.56, -- 2056
		0.1 -- 2056
	) -- 2056
	drawHairline( -- 2057
		uiInkDraw, -- 2057
		art, -- 2057
		"gate_count_div", -- 2057
		w * 0.5, -- 2057
		cy - 34, -- 2057
		240, -- 2057
		PALETTE.silkDim, -- 2057
		0.62, -- 2057
		true, -- 2057
		2 -- 2057
	) -- 2057
	texts:put( -- 2058
		"sm", -- 2058
		"城外静候 · 默数至二十", -- 2058
		w * 0.5, -- 2058
		cy - 58, -- 2058
		toColor(PALETTE.textMid), -- 2058
		0.5, -- 2058
		0.5, -- 2058
		"Center", -- 2058
		3.4, -- 2058
		0.84, -- 2058
		0.08 -- 2058
	) -- 2058
end -- 2036
function NarrativeRenderer.prototype.drawTowerRegistryCard(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout) -- 2068
	local cardW = 588 -- 2081
	local cardH = 382 -- 2082
	local cx = (w - cardW) * 0.5 -- 2083
	local cy = (h - cardH) * 0.5 + 10 -- 2084
	local midX = w * 0.5 -- 2085
	local midY = cy + cardH * 0.5 -- 2086
	uiDraw:drawRect( -- 2089
		Rect(0, 0, w, h), -- 2089
		Color(7, 9, 15, 174) -- 2089
	) -- 2089
	art:tryPlace( -- 2090
		"ink_frame_mask", -- 2090
		"reg_shadow", -- 2090
		midX, -- 2090
		midY - 6, -- 2090
		cardW + 58, -- 2090
		cardH + 50, -- 2090
		{ -- 2090
			color = toColor(PALETTE.voidDark), -- 2091
			opacity = 0.82, -- 2091
			layer = -1 -- 2091
		} -- 2091
	) -- 2091
	if not art:tryPlace( -- 2095
		"ink_song_paper", -- 2095
		"registry_song_paper", -- 2095
		midX, -- 2095
		midY, -- 2095
		cardW, -- 2095
		cardH, -- 2095
		{opacity = 0.98, layer = 1} -- 2095
	) then -- 2095
		uiDraw:drawRect( -- 2096
			Rect(cx, cy, cardW, cardH), -- 2096
			toColor(PALETTE.xuanPaper, 246), -- 2096
			1, -- 2096
			toColor(PALETTE.silkDim, 180) -- 2096
		) -- 2096
	end -- 2096
	fillRadialGlow( -- 2098
		uiGlow, -- 2098
		midX, -- 2098
		midY + 46, -- 2098
		240, -- 2098
		130, -- 2098
		Color(235, 224, 202, 14), -- 2098
		Color(235, 224, 202, 0), -- 2098
		14 -- 2098
	) -- 2098
	local padX = 46 -- 2101
	local padY = 36 -- 2102
	local inX = cx + padX -- 2103
	local inY = cy + padY -- 2104
	local inW = cardW - padX * 2 -- 2105
	local inH = cardH - padY * 2 -- 2106
	local redSilk = toColor(PALETTE.rouge, 118) -- 2107
	local redSilkFaint = toColor(PALETTE.rouge, 64) -- 2108
	uiInkDraw:drawRect( -- 2110
		Rect(inX, inY, inW, inH), -- 2110
		Color(0, 0, 0, 0), -- 2110
		0.9, -- 2110
		redSilk -- 2110
	) -- 2110
	uiInkDraw:drawRect( -- 2111
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 2111
		Color(0, 0, 0, 0), -- 2111
		0.55, -- 2111
		redSilkFaint -- 2111
	) -- 2111
	local headY = inY + inH - 28 -- 2114
	texts:put( -- 2115
		"md", -- 2115
		"北塔入塔登记簿 · 末页", -- 2115
		inX + 20, -- 2115
		headY, -- 2115
		toColor(PALETTE.xuanInk), -- 2115
		0, -- 2115
		0.5, -- 2115
		"Left", -- 2115
		2.4, -- 2115
		0.94, -- 2115
		0 -- 2115
	) -- 2115
	texts:put( -- 2116
		"xs", -- 2116
		"守望行记", -- 2116
		inX + inW - 20, -- 2116
		headY, -- 2116
		toColor(PALETTE.xuanInkSub), -- 2116
		1, -- 2116
		0.5, -- 2116
		"Right", -- 2116
		2, -- 2116
		0.78, -- 2116
		0 -- 2116
	) -- 2116
	uiInkDraw:drawSegment( -- 2117
		Vec2(inX + 14, headY - 22), -- 2117
		Vec2(inX + inW - 14, headY - 22), -- 2117
		0.85, -- 2117
		redSilk -- 2117
	) -- 2117
	local reunion = #p.endingLines >= 2 and p.endingLines[2] ~= "" or p.storyRoute == "soldier" -- 2120
	local row1Y = headY - 56 -- 2121
	texts:put( -- 2122
		"sm", -- 2122
		"肆拾壹   小满 · 持宁村所铜腰牌与手书 · 已入塔", -- 2122
		inX + 20, -- 2122
		row1Y, -- 2122
		toColor(PALETTE.xuanInk), -- 2122
		0, -- 2122
		0.5, -- 2122
		"Left", -- 2122
		0.8, -- 2122
		0.94, -- 2122
		0 -- 2122
	) -- 2122
	texts:put( -- 2123
		"xs", -- 2124
		reunion and "附注：兄妹并肩抵塔；怀铜腰牌、手书一纸。" or (("附注：" .. NEEDLE_NOTE_LINES[1]) .. " —— ") .. NEEDLE_NOTE_LINES[2], -- 2125
		inX + 20, -- 2126
		row1Y - 28, -- 2127
		toColor(PALETTE.xuanInkSub), -- 2128
		0, -- 2129
		0.5, -- 2130
		"Left", -- 2131
		0.6, -- 2132
		0.88, -- 2133
		0 -- 2134
	) -- 2134
	uiInkDraw:drawSegment( -- 2136
		Vec2(inX + 16, row1Y - 48), -- 2136
		Vec2(inX + inW - 16, row1Y - 48), -- 2136
		0.65, -- 2136
		redSilkFaint -- 2136
	) -- 2136
	local blankY = row1Y - 80 -- 2139
	local pulse = 0.66 + 0.34 * math.sin(self.time * 2.2) -- 2140
	if reunion then -- 2141
		texts:put( -- 2142
			"sm", -- 2142
			"肆拾贰   周戍 · 兄妹同行 · 已入塔", -- 2142
			inX + 20, -- 2142
			blankY, -- 2142
			toColor(PALETTE.xuanInk), -- 2142
			0, -- 2142
			0.5, -- 2142
			"Left", -- 2142
			0.8, -- 2142
			0.94, -- 2142
			0 -- 2142
		) -- 2142
		texts:put( -- 2143
			"xs", -- 2143
			"附注：门内断后脱身，同抵北塔值夜室。", -- 2143
			inX + 20, -- 2143
			blankY - 26, -- 2143
			toColor(PALETTE.xuanInkSub), -- 2143
			0, -- 2143
			0.5, -- 2143
			"Left", -- 2143
			0.6, -- 2143
			0.86, -- 2143
			0 -- 2143
		) -- 2143
	else -- 2143
		texts:put( -- 2145
			"sm", -- 2145
			"肆拾贰", -- 2145
			inX + 20, -- 2145
			blankY, -- 2145
			toColor(PALETTE.rouge), -- 2145
			0, -- 2145
			0.5, -- 2145
			"Left", -- 2145
			1, -- 2145
			0.92, -- 2145
			0 -- 2145
		) -- 2145
		uiInkDraw:drawSegment( -- 2146
			Vec2(inX + 94, blankY - 7), -- 2146
			Vec2(inX + inW - 116, blankY - 7), -- 2146
			0.95, -- 2146
			toColor(PALETTE.xuanInkSub, 155 * pulse) -- 2146
		) -- 2146
		texts:put( -- 2147
			"xs", -- 2147
			"（空行留待）", -- 2147
			inX + inW - 104, -- 2147
			blankY, -- 2147
			toColor(PALETTE.xuanInkSub), -- 2147
			0, -- 2147
			0.5, -- 2147
			"Left", -- 2147
			1, -- 2147
			0.82 * pulse, -- 2147
			0 -- 2147
		) -- 2147
	end -- 2147
	if p.phase == "tower-end" then -- 2151
		local signY = inY + 46 -- 2152
		texts:put( -- 2153
			"banner", -- 2153
			"向西守望", -- 2153
			midX - 18, -- 2153
			signY, -- 2153
			toColor(PALETTE.xuanInk), -- 2153
			0.5, -- 2153
			0.5, -- 2153
			"Center", -- 2153
			6.5, -- 2153
			0.92, -- 2153
			0 -- 2153
		) -- 2153
		drawLoneSeal( -- 2154
			uiInkDraw, -- 2154
			art, -- 2154
			texts, -- 2154
			"reg_lone_seal", -- 2154
			midX + 86, -- 2154
			signY, -- 2154
			22, -- 2154
			42, -- 2154
			"守", -- 2154
			"望", -- 2154
			PALETTE.sealRed, -- 2154
			PALETTE.sealText, -- 2154
			0.92, -- 2154
			4 -- 2154
		) -- 2154
		drawSilkVeil( -- 2156
			uiDraw, -- 2156
			art, -- 2156
			"reg_hint_veil", -- 2156
			midX, -- 2156
			cy - 28, -- 2156
			390, -- 2156
			32, -- 2156
			PALETTE.inkWash, -- 2156
			0.72, -- 2156
			0 -- 2156
		) -- 2156
		local rawEndHint = assistHintsEnabled and (inputMode == "kbm" and "按 E / 左键继续     ·     Esc 暂歇" or "按 E 再次启程     ·     Esc 暂歇") or "Esc 暂歇" -- 2157
		local endHint = getActiveTarget():adaptHintSentence(rawEndHint, inputMode, gamepadLayout) -- 2160
		texts:put( -- 2161
			"xs", -- 2161
			endHint, -- 2161
			midX, -- 2161
			cy - 28, -- 2161
			toColor(PALETTE.textMid), -- 2161
			0.5, -- 2161
			0.5, -- 2161
			"Center", -- 2161
			1.6, -- 2161
			0.92, -- 2161
			0.08 -- 2161
		) -- 2161
	end -- 2161
end -- 2068
function NarrativeRenderer.prototype.drawAreaBanner(self, uiDraw, uiInkDraw, art, texts, roomKey, w, h, safe) -- 2165
	if safe == nil then -- 2173
		safe = ZERO_SAFE_INSETS -- 2173
	end -- 2173
	local theme = themeOf(roomKey) -- 2175
	local t = self.bannerT / math.max(0.1, self.bannerMax) -- 2176
	local alpha = 1 -- 2177
	if t > 0.82 then -- 2178
		alpha = (1 - t) / 0.18 -- 2179
	elseif t < 0.3 then -- 2180
		alpha = t / 0.3 -- 2181
	end -- 2181
	alpha = math.max( -- 2183
		0, -- 2183
		math.min(1, alpha) -- 2183
	) -- 2183
	if alpha <= 0.02 then -- 2184
		return -- 2185
	end -- 2185
	local titleStr = self.customWatermarkTitle ~= "" and self.customWatermarkTitle or theme.titleZh -- 2188
	local subStr = self.customWatermarkSub ~= "" and self.customWatermarkSub or (theme.actCode .. " · ") .. theme.volumeTagZh -- 2189
	local rx = w - 26 - safe.right -- 2190
	local ty = h - 114 - safe.top -- 2191
	local tw = math.max( -- 2192
		visualTextWidth(titleStr, 20), -- 2192
		visualTextWidth(subStr, 14) -- 2192
	) + 34 -- 2192
	local cx = rx - tw * 0.5 + 8 -- 2193
	drawSilkVeil( -- 2195
		uiDraw, -- 2195
		art, -- 2195
		"banner_veil", -- 2195
		cx, -- 2195
		ty - 8, -- 2195
		tw + 16, -- 2195
		48, -- 2195
		PALETTE.inkWash, -- 2195
		0.62 * alpha, -- 2195
		-1 -- 2195
	) -- 2195
	drawHairline( -- 2196
		uiInkDraw, -- 2196
		art, -- 2196
		"banner_line", -- 2196
		cx, -- 2196
		ty - 10, -- 2196
		tw - 12, -- 2196
		PALETTE.silkDim, -- 2196
		0.52 * alpha, -- 2196
		false, -- 2196
		2 -- 2196
	) -- 2196
	local dotCol = (roomKey == "gate" or (string.find(titleStr, "北城门", nil, true) or 0) - 1 >= 0) and PALETTE.rouge or PALETTE.silkLine -- 2197
	drawBlossomDot( -- 2198
		uiInkDraw, -- 2198
		art, -- 2198
		"banner_mid_dot", -- 2198
		rx - tw + 22, -- 2198
		ty + 2, -- 2198
		7, -- 2198
		dotCol, -- 2198
		0.84 * alpha, -- 2198
		4 -- 2198
	) -- 2198
	texts:put( -- 2199
		"sm", -- 2199
		titleStr, -- 2199
		rx, -- 2199
		ty + 2, -- 2199
		toColor(PALETTE.textBright), -- 2199
		1, -- 2199
		0.5, -- 2199
		"Right", -- 2199
		1.4, -- 2199
		0.92 * alpha, -- 2199
		0.08 -- 2199
	) -- 2199
	texts:put( -- 2200
		"xs", -- 2200
		subStr, -- 2200
		rx, -- 2200
		ty - 20, -- 2200
		toColor(PALETTE.textMid), -- 2200
		1, -- 2200
		0.5, -- 2200
		"Right", -- 2200
		1.2, -- 2200
		0.78 * alpha, -- 2200
		0.06 -- 2200
	) -- 2200
end -- 2165
return ____exports -- 2165
