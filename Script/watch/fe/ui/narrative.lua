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
		return false -- 457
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
	return true -- 475
end -- 455
function NarrativeRenderer.prototype.showMuteCaption(self, key, duration) -- 478
	if duration == nil then -- 478
		duration = 1.9 -- 478
	end -- 478
	local txt = MUTE_SFX_CAPTIONS[key] -- 479
	if txt ~= nil and txt ~= "" then -- 480
		self.muteCaption = txt -- 481
		self.muteCaptionT = duration -- 482
	end -- 482
end -- 478
function NarrativeRenderer.prototype.stepScriptedBeats(self, p, events, interactPressed, audio) -- 486
	if interactPressed == nil then -- 486
		interactPressed = false -- 486
	end -- 486
	local key = p.room.key -- 487
	local ox = p.ox -- 488
	local px = p.player.x -- 489
	if events ~= nil then -- 492
		if events.knockPulse then -- 493
			self:showMuteCaption("knockTwo", 1.8) -- 494
		end -- 494
		if events.cartJustDocked then -- 496
			self:showMuteCaption("cartDock", 2) -- 497
		end -- 497
		if events.bottleLanded then -- 499
			local isBasin = (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 -- 500
			self:showMuteCaption(isBasin and "basinRing" or "brickClink", 2) -- 501
		end -- 501
		local ei = 0 -- 503
		do -- 503
			ei = 0 -- 504
			while ei < #events.rawEvents do -- 504
				local ev = events.rawEvents[ei + 1] -- 505
				if ev.name == "storyBeat" and ev.data.beat == "tower_door" then -- 506
					self:showMuteCaption("knockReply", 2) -- 507
				end -- 507
				ei = ei + 1 -- 504
			end -- 504
		end -- 504
	end -- 504
	if p.flash ~= "" and p.flash ~= self.lastFlashSeen then -- 511
		self.lastFlashSeen = p.flash -- 512
		if (string.find(p.flash, "枯枝", nil, true) or 0) - 1 >= 0 then -- 513
			self:showMuteCaption("twigSnap", 1.8) -- 514
		elseif (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 then -- 515
			self:showMuteCaption("basinRing", 1.8) -- 516
		elseif (string.find(p.flash, "砖", nil, true) or 0) - 1 >= 0 and key == "village" then -- 517
			self:showMuteCaption("brickClink", 1.8) -- 518
		end -- 518
	end -- 518
	local calmingNow = p.escort.state == "calming" -- 523
	if calmingNow and not self.lastEscortCalming then -- 524
		self:showMuteCaption("knockTwo", 2) -- 525
		self.triggeredBeats.calming_d04 = false -- 526
		self:triggerOnce("calming_d04", {"D04"}, true) -- 527
	end -- 527
	self.lastEscortCalming = calmingNow -- 529
	if key == "city_night" then -- 532
		if (string.find(p.phase, "prologue-", nil, true) or 0) - 1 == 0 then -- 533
			if p.phase == "prologue-wake" then -- 534
				if p.introTick < 120 then -- 535
					self:triggerOnce("p0_wake_father", {"D30"}, true) -- 535
				else -- 535
					self:triggerOnce("p0_wake_mother", {"D31"}, true) -- 536
				end -- 536
			elseif p.phase == "prologue-shadow" then -- 537
				if p.introTick < 90 then -- 538
					self:triggerOnce("p0_shadow_call", {"D32"}, true) -- 538
				else -- 538
					self:triggerOnce("p0_shadow_raider", {"D33"}, true) -- 539
				end -- 539
			elseif p.phase == "prologue-escape" then -- 540
				self:triggerOnce("p0_shadow_raider", {"D33"}) -- 541
				self:triggerOnce("p0_escape_cry", {"D34"}) -- 542
			elseif p.phase == "prologue-hide" then -- 543
				self.queuedLines = {} -- 544
				if self.activeLine ~= nil and self.activeLine.id ~= "D34" then -- 545
					self:setActiveLine(nil) -- 546
				elseif self.activeLine ~= nil and self.activeLineT > 0.65 then -- 547
					self.activeLineT = 0.65 -- 548
				end -- 548
			elseif p.phase == "prologue-wait" then -- 550
				self:triggerOnce("p1_call", {"D35", "D36"}, true) -- 551
			elseif p.phase == "prologue-give" then -- 552
				self:triggerOnce("p2_give", {"D01"}, true) -- 553
			elseif p.phase == "prologue-follow" then -- 554
				if interactPressed and px <= ox + 175 and math.abs(p.player.y) < 20 then -- 555
					self:triggerOnce("opt_pinwheel", {"OPT_PINWHEEL"}, true) -- 556
				end -- 556
			end -- 556
			return -- 559
		end -- 559
		if p.phase == "city-explore" then -- 561
			if px >= 660 and px < 940 then -- 562
				self:showZoneWatermark("周家后院 · 院门", "第壹幕 · 出院入市") -- 563
				self:triggerOnce("cn_out_yard", {"CITY_OUT_01"}) -- 564
				if interactPressed and px >= 700 and px <= 800 and math.abs(p.player.y) < 20 then -- 565
					self:triggerOnce("p3_well", {"D21", "D22"}, true) -- 566
				end -- 566
			elseif px >= 940 and px < 2740 then -- 568
				self:showZoneWatermark("城西集市 · 布行", "第壹幕 · 避战穿城") -- 569
				if px >= 1180 and px < 1460 then -- 570
					self:triggerOnce("cn_s1_standoff", {"D23", "D24"}) -- 571
				end -- 571
				local boardOpen = false -- 573
				local bi = 0 -- 574
				do -- 574
					bi = 0 -- 575
					while bi < #p.boxes do -- 575
						if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then -- 576
							boardOpen = true -- 577
							break -- 578
						end -- 578
						bi = bi + 1 -- 575
					end -- 575
				end -- 575
				if not boardOpen and px >= 1780 and px <= 1980 then -- 581
					self:triggerOnce("cn_s2_hint", {"D05"}) -- 582
				end -- 582
				if boardOpen and not self.lastS2BoardOpen then -- 584
					self:showMuteCaption("boardDrop", 2) -- 585
					self:triggerOnce("cn_s2_drop", {"D42"}, true) -- 586
				end -- 586
				self.lastS2BoardOpen = boardOpen -- 588
				if px >= 2340 then -- 589
					self:triggerOnce("cn_s1_after", {"D40", "D41"}) -- 590
				end -- 590
				if boardOpen and interactPressed and px >= 1910 and px <= 2040 and math.abs(p.player.y) < 20 then -- 592
					self:triggerOnce("opt_shadowdisc", {"OPT_SHADOWDISC"}, true) -- 593
				end -- 593
				if interactPressed and px >= 2360 and px <= 2520 and math.abs(p.player.y) < 20 then -- 595
					self:triggerOnce("opt_needlebox", {"OPT_NEEDLEBOX"}, true) -- 596
				end -- 596
			elseif px >= 2740 and px < 3880 then -- 598
				self:showZoneWatermark("石牌楼 · 候检院", "第壹幕 · 潜入粮棚") -- 599
				if px >= 2960 and px < 3420 then -- 600
					self:triggerOnce("cn_c1_enter", {"C1A", "C1B"}) -- 601
				end -- 601
				local latchRaised = p.run.c1Latch == true -- 603
				if latchRaised and not self.lastC1LatchRaised then -- 604
					self:showMuteCaption("latchOpen", 2) -- 605
					self:triggerOnce("cn_c1_latch", {"C1C"}, true) -- 606
				end -- 606
				self.lastC1LatchRaised = latchRaised -- 608
			elseif px >= 3880 and px < 5340 then -- 609
				self:showZoneWatermark("军粮棚 · 暗道", "第壹幕 · 推车抬闩") -- 610
				if not p.cartDocked and px >= 4400 then -- 611
					self:triggerOnce("cn_c2_groove", {"D07", "D43"}) -- 612
				end -- 612
				if p.cartDocked and not self.lastCartDocked then -- 614
					self:showMuteCaption("latchOpen", 2) -- 615
					self:triggerOnce("cn_c2_docked", {"D08"}, true) -- 616
				end -- 616
				self.lastCartDocked = p.cartDocked -- 618
			else -- 618
				self:showZoneWatermark("北城门 · 死守突围", "第壹幕终 · 双线分岔") -- 620
			end -- 620
			return -- 622
		end -- 622
		if (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 624
			self:showZoneWatermark("北城门 · 死守突围", "第壹幕终 · 双线分岔") -- 625
			if p.phase == "gate-idle" then -- 626
				self.gateHoldCleared = false -- 627
				self:triggerOnce("g1_winch", {"D59", "D60"}) -- 628
			elseif p.phase == "gate-hold" then -- 629
				if not self.gateHoldCleared then -- 630
					self.gateHoldCleared = true -- 631
					self:setActiveLine(nil) -- 632
					self.queuedLines = {} -- 633
				end -- 633
				if p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp then -- 635
					self:triggerOnce("g2_wound", {"GATE_WOUND", "GATE_WOUND_XM", "GATE_WOUND_ZS"}, true) -- 636
				end -- 636
			elseif p.phase == "gate-send" then -- 638
				local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 639
				self:triggerOnce("g3_farewell", gateWounded and ({"D10", "GATE_SEND_CHILD_XM", "GATE_SEND_CHILD_ZS"}) or ({"D10", "D45"}), true) -- 640
			elseif p.phase == "gate-farewell" or p.phase == "gate-count" then -- 645
				if self.activeLine ~= nil then -- 646
					self:setActiveLine(nil) -- 647
					self.queuedLines = {} -- 648
				end -- 648
			elseif p.phase == "gate-wait" then -- 650
				self:triggerOnce("g4_reunion_call", {"D48", "D49"}, true) -- 651
			elseif p.phase == "gate-hand" then -- 652
				if self.activeLine ~= nil then -- 653
					self:setActiveLine(nil) -- 654
					self.queuedLines = {} -- 655
				end -- 655
			end -- 655
			return -- 658
		end -- 658
	end -- 658
	if key == "north_road" then -- 662
		if px < 1900 then -- 663
			self:showZoneWatermark("城外残坊 · 北山道", "第贰幕 · 背负突围") -- 664
			self:triggerOnce("nr_start", {"G06A", "G06B"}) -- 665
			if p.carryOn and not self.lastGatepathCarry then -- 666
				self:triggerOnce("nr_carry", {"G06C", "D51"}, true) -- 667
			end -- 667
			self.lastGatepathCarry = p.carryOn -- 669
		elseif px < 3500 then -- 670
			self:showZoneWatermark("山腰避风棚 · 改制工台", "第贰幕 · 歇脚备械") -- 671
			if px >= 2460 and px <= 2780 then -- 672
				self:triggerOnce("nr_bench_hint", {"E3A", "E3B"}) -- 673
			end -- 673
			if events ~= nil and events.benchCrafted then -- 675
				local lineId = p.run.story.craftedWeapon == "lantern_gun" and "E3C_LANTERN" or "E3C" -- 676
				self:triggerOnce("nr_bench_crafted", {lineId}, true) -- 677
			end -- 677
		else -- 677
			self:showZoneWatermark("危崖破晓 · 赴北塔", "第贰幕终 · 最后冲刺") -- 680
			if px >= 3800 and px <= 4300 then -- 681
				self:triggerOnce("nr_cliff", {"E4A", "E4B"}) -- 682
			elseif px >= 4800 then -- 683
				self:triggerOnce("nr_dawn", {"E5A", "E5B"}) -- 684
			end -- 684
		end -- 684
		return -- 687
	end -- 687
	if key == "prologue" then -- 690
		if p.phase == "prologue-wake" then -- 691
			if p.introTick < 120 then -- 692
				self:triggerOnce("p0_wake_father", {"D30"}, true) -- 693
			else -- 693
				self:triggerOnce("p0_wake_mother", {"D31"}, true) -- 695
			end -- 695
		elseif p.phase == "prologue-shadow" then -- 697
			if p.introTick < 90 then -- 698
				self:triggerOnce("p0_shadow_call", {"D32"}, true) -- 699
			else -- 699
				self:triggerOnce("p0_shadow_raider", {"D33"}, true) -- 701
			end -- 701
		elseif p.phase == "prologue-escape" then -- 703
			self:triggerOnce("p0_shadow_raider", {"D33"}) -- 704
			self:triggerOnce("p0_escape_cry", {"D34"}) -- 705
		elseif p.phase == "prologue-hide" then -- 706
			self.queuedLines = {} -- 708
			if self.activeLine ~= nil and self.activeLine.id ~= "D34" then -- 709
				self:setActiveLine(nil) -- 710
			elseif self.activeLine ~= nil and self.activeLineT > 0.65 then -- 711
				self.activeLineT = 0.65 -- 712
			end -- 712
		elseif p.phase == "prologue-wait" then -- 714
			self:triggerOnce("p1_call", {"D35", "D36"}, true) -- 715
		elseif p.phase == "prologue-give" then -- 716
			self:triggerOnce("p2_give", {"D01", "D02", "D03"}, true) -- 718
		elseif p.phase == "prologue-follow" then -- 719
			if interactPressed and px >= ox + 420 and px <= ox + 560 and math.abs(p.player.y) < 20 then -- 721
				self:triggerOnce("p3_well", {"D21", "D22"}, true) -- 722
			end -- 722
			if interactPressed and px <= ox + 175 and math.abs(p.player.y) < 20 then -- 725
				if self:triggerOnce("opt_pinwheel", {"OPT_PINWHEEL"}, true) then -- 726
					if audio ~= nil then -- 727
						audio:playDiscoveryCue( -- 727
							"opt_pinwheel", -- 727
							"assets/audio/discover/opt_pinwheel.ogg", -- 727
							0.82, -- 727
							audio:panForWorldX(px) -- 727
						) -- 727
					end -- 727
				end -- 727
			end -- 727
		end -- 727
		return -- 731
	end -- 731
	if key == "s1-crossroad" then -- 734
		if px < ox + 260 then -- 735
			self:triggerOnce("s1_standoff", {"D23", "D24"}) -- 736
		elseif px >= ox + 380 and self.activeLine ~= nil and self.activeLine.id == "D23" then -- 737
			self:setActiveLine(nil) -- 739
			self.queuedLines = {} -- 740
		end -- 740
		if px >= ox + 920 then -- 742
			self:triggerOnce("s1_after_fight", {"D40", "D41"}) -- 743
		end -- 743
		return -- 745
	end -- 745
	if key == "s2-drygoods" then -- 748
		local boardOpen = false -- 749
		local bi = 0 -- 750
		do -- 750
			bi = 0 -- 751
			while bi < #p.boxes do -- 751
				if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then -- 752
					boardOpen = true -- 753
					break -- 754
				end -- 754
				bi = bi + 1 -- 751
			end -- 751
		end -- 751
		if not boardOpen and px >= ox + 290 and px <= ox + 520 then -- 757
			self:triggerOnce("s2_hint_board", {"D05"}) -- 758
		end -- 758
		if boardOpen and not self.lastS2BoardOpen then -- 760
			self:showMuteCaption("boardDrop", 2) -- 761
			self:triggerOnce("s2_board_drop", {"D42"}, true) -- 762
		end -- 762
		if boardOpen and interactPressed and px >= ox + 470 and px <= ox + 640 and math.abs(p.player.y) < 20 then -- 765
			if self:triggerOnce("opt_shadowdisc", {"OPT_SHADOWDISC"}, true) then -- 766
				if audio ~= nil then -- 767
					audio:playDiscoveryCue( -- 767
						"opt_shadowdisc", -- 767
						"assets/audio/discover/opt_shadowdisc.ogg", -- 767
						0.82, -- 767
						audio:panForWorldX(px) -- 767
					) -- 767
				end -- 767
			end -- 767
		end -- 767
		if interactPressed and px >= ox + 1280 and px <= ox + 1440 and math.abs(p.player.y) < 20 then -- 771
			if self:triggerOnce("opt_needlebox", {"OPT_NEEDLEBOX"}, true) then -- 772
				if audio ~= nil then -- 773
					audio:playDiscoveryCue( -- 773
						"opt_needlebox", -- 773
						"assets/audio/discover/opt_needlebox.ogg", -- 773
						0.84, -- 773
						audio:panForWorldX(px) -- 773
					) -- 773
				end -- 773
			end -- 773
		end -- 773
		self.lastS2BoardOpen = boardOpen -- 776
		return -- 777
	end -- 777
	if key == "s3-archway" then -- 780
		if px >= ox + 660 and p.partner.alive and math.abs(p.partner.x - px) <= 150 then -- 781
			self:triggerOnce("s3_rejoin", {"D06"}) -- 782
		end -- 782
		return -- 784
	end -- 784
	if key == "c1-yard" then -- 787
		if px >= ox + 220 and px <= ox + 640 then -- 788
			self:triggerOnce("c1_enter", {"C1A", "C1B"}) -- 789
		end -- 789
		local latchRaised = p.run.c1Latch == true -- 791
		if latchRaised and not self.lastC1LatchRaised then -- 792
			self:showMuteCaption("latchOpen", 2) -- 793
			self:triggerOnce("c1_latch", {"C1C"}, true) -- 794
		end -- 794
		self.lastC1LatchRaised = latchRaised -- 796
		return -- 797
	end -- 797
	if key == "c2-granary" then -- 800
		if not p.cartDocked and px >= ox + 260 then -- 801
			self:triggerOnce("c2_groove", {"D07", "D43"}) -- 802
		end -- 802
		if p.cartDocked and not self.lastCartDocked then -- 804
			self:showMuteCaption("latchOpen", 2) -- 805
			self:triggerOnce("c2_docked", {"D08"}, true) -- 806
		end -- 806
		self.lastCartDocked = p.cartDocked -- 808
		return -- 809
	end -- 809
	if key == "gate" then -- 812
		if p.phase == "gate-idle" then -- 813
			self.gateHoldCleared = false -- 814
			self:triggerOnce("g1_winch", {"D59", "D60"}) -- 816
		elseif p.phase == "gate-hold" then -- 817
			if not self.gateHoldCleared then -- 819
				self.gateHoldCleared = true -- 820
				self:setActiveLine(nil) -- 821
				self.queuedLines = {} -- 822
			end -- 822
			if p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp then -- 824
				self:triggerOnce("g2_wound", {"GATE_WOUND", "GATE_WOUND_XM", "GATE_WOUND_ZS"}, true) -- 825
			end -- 825
		elseif p.phase == "gate-send" then -- 827
			local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 829
			self:triggerOnce("g3_farewell", gateWounded and ({"D10", "GATE_SEND_CHILD_XM", "GATE_SEND_CHILD_ZS"}) or ({"D10", "D45"}), true) -- 830
		elseif p.phase == "gate-farewell" or p.phase == "gate-count" then -- 835
			if self.activeLine ~= nil then -- 837
				self:setActiveLine(nil) -- 838
				self.queuedLines = {} -- 839
			end -- 839
		elseif p.phase == "gate-wait" then -- 841
			self:triggerOnce("g4_reunion_call", {"D48", "D49"}, true) -- 842
		elseif p.phase == "gate-hand" then -- 843
			if self.activeLine ~= nil then -- 844
				self:setActiveLine(nil) -- 845
				self.queuedLines = {} -- 846
			end -- 846
		end -- 846
		return -- 849
	end -- 849
	if key == "gatepath" then -- 852
		self:triggerOnce("g06_north", {"G06A", "G06B"}) -- 853
		local carryingNow = p.phase == "gatepath-carry" or p.carryOn -- 854
		if carryingNow and not self.lastGatepathCarry then -- 855
			self:triggerOnce("g06_carry", {"G06C", "D51", "D52"}, true) -- 856
		end -- 856
		self.lastGatepathCarry = carryingNow -- 858
		return -- 859
	end -- 859
	if key == "escort1" then -- 863
		if px >= ox + 170 and px <= ox + 460 then -- 864
			self:triggerOnce("e1_start", {"E1A", "E1B"}) -- 865
		end -- 865
		return -- 867
	end -- 867
	if key == "escort2" then -- 870
		if px >= ox + 220 and px <= ox + 520 then -- 871
			self:triggerOnce("e2_granary", {"E2A", "E2B"}) -- 872
		end -- 872
		return -- 874
	end -- 874
	if key == "escort3" then -- 877
		if px >= ox + 440 and px <= ox + 710 then -- 878
			self:triggerOnce("e3_bench_rest", {"E3A", "E3B"}) -- 879
		end -- 879
		if events ~= nil and events.benchCrafted then -- 881
			local lineId = p.run.story.craftedWeapon == "lantern_gun" and "E3C_LANTERN" or "E3C" -- 882
			self:triggerOnce("e3_bench_crafted", {lineId}, true) -- 883
		end -- 883
		return -- 885
	end -- 885
	if key == "escort4" then -- 888
		if px >= ox + 190 and px <= ox + 460 then -- 889
			self:triggerOnce("e4_cliff", {"E4A", "E4B"}) -- 890
		end -- 890
		return -- 892
	end -- 892
	if key == "escort5" then -- 895
		if px >= ox + 180 and px <= ox + 420 then -- 896
			self:triggerOnce("e5_dawn", {"E5A", "E5B"}) -- 897
		end -- 897
		return -- 899
	end -- 899
	if key == "outside" then -- 902
		if not p.cartDocked and px >= ox + 170 and px <= ox + 280 then -- 904
			self:triggerOnce("o1_gate_silent", {"O1_GATE_SILENT"}) -- 905
		end -- 905
		local redClothBeat = events ~= nil and __TS__ArraySome( -- 907
			events.storyBeats, -- 907
			function(____, b) return b.beat == "red_cart_memory" end -- 907
		) -- 907
		if redClothBeat then -- 908
			self:triggerOnce("o2_red_cloth", {"O2_RED_CLOTH"}, true) -- 909
		end -- 909
		if px >= ox + 760 and px <= ox + 1020 then -- 911
			self:triggerOnce("o3_salt_wind", {"O3_WIND"}) -- 912
		end -- 912
		if interactPressed and px >= ox + 830 and px <= ox + 950 and math.abs(p.player.y) < 20 then -- 914
			if self:triggerOnce("opt_shell", {"OPT_SHELL"}, true) then -- 915
				if audio ~= nil then -- 916
					audio:playDiscoveryCue( -- 916
						"opt_shell", -- 916
						"assets/audio/discover/opt_shell_chime.ogg", -- 916
						0.86, -- 916
						audio:panForWorldX(px) -- 916
					) -- 916
				end -- 916
			end -- 916
		end -- 916
		return -- 919
	end -- 919
	if key == "village" then -- 922
		if not p.passed and px >= ox + 170 and px <= ox + 420 then -- 924
			self:triggerOnce("v1_scav_motives", {"V1_SCAV"}) -- 925
		end -- 925
		if not p.passed and p.player.crouch and px >= ox + 296 and px <= ox + 420 then -- 928
			if not self.triggeredBeats.v2_undertable_fear then -- 929
				self:showMuteCaption("knockTwo", 1.8) -- 930
			end -- 930
			self:triggerOnce("v2_undertable_fear", {"V2_UNDERTABLE"}) -- 932
		end -- 932
		if p.passed and px >= ox + 550 and px <= ox + 690 then -- 935
			self:triggerOnce("v3_grate_ask", {"D27", "D28", "D29", "V3_DENIAL"}, true) -- 936
		end -- 936
		return -- 938
	end -- 938
	if key == "forest" then -- 941
		if px >= ox + 680 and px <= ox + 1080 then -- 943
			self:triggerOnce("f2_forest_lonely", {"F2_LONELY"}) -- 944
		end -- 944
		local waterBeat = events ~= nil and __TS__ArraySome( -- 947
			events.storyBeats, -- 947
			function(____, b) return b.beat == "water_lantern" end -- 947
		) -- 947
		if waterBeat or px >= ox + 1190 then -- 948
			self:triggerOnce("f4_creek_lamp", {"F4_CREEK"}) -- 949
		end -- 949
		if interactPressed and px >= ox + 300 and px <= ox + 400 and p.player.crouch then -- 951
			if self:triggerOnce("opt_hollow", {"OPT_HOLLOW"}, true) then -- 952
				if audio ~= nil then -- 953
					audio:playDiscoveryCue( -- 953
						"opt_hollow", -- 953
						"assets/audio/discover/opt_hollow_leaves.ogg", -- 953
						0.82, -- 953
						audio:panForWorldX(px) -- 953
					) -- 953
				end -- 953
			end -- 953
		end -- 953
		return -- 956
	end -- 956
	if key == "tower" then -- 959
		if p.phase == "tower-wait" and interactPressed and px >= ox + 300 and px <= ox + 385 then -- 961
			if self:triggerOnce("opt_lantern", {"OPT_LANTERN"}, true) then -- 962
				if audio ~= nil then -- 963
					audio:playDiscoveryCue( -- 963
						"opt_lantern", -- 963
						"assets/audio/discover/opt_lantern_steady.ogg", -- 963
						0.84, -- 963
						audio:panForWorldX(px) -- 963
					) -- 963
				end -- 963
			end -- 963
		elseif p.phase == "tower-enter" then -- 965
			self:triggerOnce("t2_knock", {"D14", "D15"}, true) -- 967
		elseif p.phase == "tower-desk" then -- 968
			if p.storyRoute == "soldier" then -- 969
				self:triggerOnce("t3_soldier_talk", { -- 970
					"D53", -- 970
					"D54", -- 970
					"D16", -- 970
					"D17", -- 970
					"D63", -- 970
					"D64" -- 970
				}) -- 970
			else -- 970
				self:triggerOnce("t3_child_talk", {"D16", "D17", "D63", "D64"}) -- 973
			end -- 973
		elseif p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 then -- 975
			self:triggerOnce("t3_reunion_end", {"D55", "D56", "D65"}, true) -- 977
		end -- 977
	end -- 977
end -- 486
function NarrativeRenderer.prototype.speakerWorldX(self, p, line) -- 982
	local sp = speakerIdOf(line) -- 983
	if sp == "zhoushu" then -- 984
		if not p.childMode then -- 985
			return p.player.x -- 985
		end -- 985
		return p.partner.alive and p.partner.x or nil -- 986
	end -- 986
	if sp == "xiaoman" then -- 988
		if p.childMode then -- 989
			return p.player.x -- 989
		end -- 989
		if p.carryOn then -- 990
			return p.player.x -- 990
		end -- 990
		return p.partner.alive and p.partner.x or p.player.x -- 991
	end -- 991
	if sp == "raider" then -- 993
		local bestX -- 994
		local bestDist = 1000000000 -- 995
		local i = 0 -- 996
		do -- 996
			i = 0 -- 997
			while i < #p.enemies do -- 997
				local e = p.enemies[i + 1] -- 998
				if e.alive then -- 999
					local d = math.abs(e.x - p.player.x) -- 1000
					if d < bestDist then -- 1001
						bestDist = d -- 1002
						bestX = e.x -- 1003
					end -- 1003
				end -- 1003
				i = i + 1 -- 997
			end -- 997
		end -- 997
		return bestX -- 1007
	end -- 1007
	if sp == "scavenger" then -- 1009
		return p.scavX > 0 and p.scavX or p.ox + 520 -- 1010
	end -- 1010
	if sp == "guard" then -- 1012
		return p.ox + 600 -- 1013
	end -- 1013
	return nil -- 1015
end -- 982
function NarrativeRenderer.prototype.update(self, dt, p, events, interactPressed, audio) -- 1018
	if interactPressed == nil then -- 1018
		interactPressed = false -- 1018
	end -- 1018
	self.time = self.time + dt -- 1019
	if self.lastRoomKey ~= p.room.key then -- 1020
		self:onEnterRoom(p.room.key) -- 1021
	end -- 1021
	if self.muteCaptionT > 0 then -- 1023
		self.muteCaptionT = math.max(0, self.muteCaptionT - dt) -- 1024
	end -- 1024
	if events ~= nil and (events.shotFired or events.playerHit) then -- 1026
		self.recentShotT = 1.6 -- 1027
	elseif self.recentShotT > 0 then -- 1028
		self.recentShotT = math.max(0, self.recentShotT - dt) -- 1029
	end -- 1029
	if p:isStoryDialogActive() then -- 1033
		local curId = p:getCurrentStoryDialogId() -- 1034
		local d = dialogueById(curId) -- 1035
		self.storyDialogLine = d -- 1036
		local cueTag = (((p.storyDialogKey .. "#") .. tostring(p.storyDialogIdx)) .. ":") .. curId -- 1037
		if audio ~= nil and cueTag ~= self.lastStoryDialogCueKey then -- 1038
			self.lastStoryDialogCueKey = cueTag -- 1039
			if d ~= nil and d.voiced ~= true then -- 1040
				audio:playDialogueCue( -- 1041
					speakerIdOf(d), -- 1041
					self:speakerWorldX(p, d), -- 1041
					d.urgent == true -- 1041
				) -- 1041
			end -- 1041
		end -- 1041
		local target = 0.65 -- 1044
		self.letterbox = self.letterbox + (target - self.letterbox) * math.min(1, dt * 5) -- 1045
		if self.bannerT > 0 then -- 1046
			self.bannerT = math.max(0, self.bannerT - dt) -- 1047
		end -- 1047
		if self.wipeT > 0 then -- 1049
			self.wipeT = math.max(0, self.wipeT - dt * 2.4) -- 1050
		end -- 1050
		return -- 1052
	end -- 1052
	self.lastStoryDialogCueKey = "" -- 1054
	self.storyDialogLine = nil -- 1055
	local hadActiveLine = self.activeLine ~= nil -- 1057
	if self.activeLine ~= nil then -- 1058
		local holdBark = dialogueTierOf(self.activeLine) == "bark" and self.activeLine.urgent ~= true and self:isCombatHot(p) -- 1059
		if not holdBark then -- 1062
			self.activeLineElapsed = self.activeLineElapsed + dt -- 1063
			self.activeLineT = self.activeLineT - dt -- 1064
			if self.activeLineT <= 0 then -- 1065
				local next = table.remove(self.queuedLines, 1) -- 1066
				self:setActiveLine(next) -- 1067
			end -- 1067
		end -- 1067
	end -- 1067
	self:stepScriptedBeats(p, events, interactPressed, audio) -- 1071
	if p.room.key == "tower" and p.phase == "tower-desk" and not p.towerHanded then -- 1074
		local deskTalkStarted = self.triggeredBeats.t3_child_talk == true or self.triggeredBeats.t3_soldier_talk == true -- 1075
		if deskTalkStarted and hadActiveLine and self.activeLine == nil and #self.queuedLines == 0 and not self.towerDeskTalkFinished then -- 1076
			self.towerDeskTalkFinished = true -- 1077
			self.guideChangeT = 0.45 -- 1078
		end -- 1078
	else -- 1078
		self.towerDeskTalkFinished = false -- 1081
	end -- 1081
	if audio ~= nil and self.activeLine ~= nil and self.activeLineSeq ~= self.lastCuedSeq then -- 1085
		self.lastCuedSeq = self.activeLineSeq -- 1086
		if self.activeLine.voiced ~= true then -- 1087
			audio:playDialogueCue( -- 1088
				speakerIdOf(self.activeLine), -- 1089
				self:speakerWorldX(p, self.activeLine), -- 1090
				self.activeLine.urgent == true -- 1091
			) -- 1091
		end -- 1091
	end -- 1091
	local wantCinema = (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-give" or (p.room.key == "gate" or p.room.key == "city_night") and (p.phase == "gate-farewell" or p.phase == "gate-count" or p.phase == "gate-wait" or p.phase == "gate-hand") or p.reloadOpen or p.room.key == "tower" and (p.phase == "tower-knock" or p.phase == "tower-given" or p.phase == "tower-end") or p.room.key == "museum" -- 1097
	local target = wantCinema and 1 or 0 -- 1103
	self.letterbox = self.letterbox + (target - self.letterbox) * math.min(1, dt * 4.5) -- 1104
	if p.room.key == "tower" and p.phase ~= "tower-wait" then -- 1107
		self.bannerT = 0 -- 1108
	end -- 1108
	if p.room.key == "prologue" or p.room.key == "city_night" then -- 1110
		if self.lastProloguePhase == "prologue-give" and p.phase == "prologue-follow" then -- 1111
			self.notePeekT = 2.8 -- 1113
		end -- 1113
		self.lastProloguePhase = p.phase -- 1115
	end -- 1115
	if self.notePeekT > 0 then -- 1117
		self.notePeekT = math.max(0, self.notePeekT - dt) -- 1118
	end -- 1118
	if self.bannerT > 0 then -- 1120
		self.bannerT = math.max(0, self.bannerT - dt) -- 1121
	end -- 1121
	if self.wipeT > 0 then -- 1123
		self.wipeT = math.max(0, self.wipeT - dt * 2.4) -- 1124
	end -- 1124
	if self.guideChangeT > 0 then -- 1126
		self.guideChangeT = math.max(0, self.guideChangeT - dt) -- 1127
	end -- 1127
	if self.roleSwitchT > 0 then -- 1129
		self.roleSwitchT = math.max(0, self.roleSwitchT - dt) -- 1130
	end -- 1130
end -- 1018
function NarrativeRenderer.prototype.draw(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, cam, uiScale, worldPromptActive, in3D, hasRouteTrackTop, precomputedGuide) -- 1134
	if assistHintsEnabled == nil then -- 1143
		assistHintsEnabled = true -- 1143
	end -- 1143
	if inputMode == nil then -- 1144
		inputMode = "kbm" -- 1144
	end -- 1144
	if gamepadLayout == nil then -- 1145
		gamepadLayout = "xbox" -- 1145
	end -- 1145
	if safe == nil then -- 1146
		safe = ZERO_SAFE_INSETS -- 1146
	end -- 1146
	if uiScale == nil then -- 1148
		uiScale = 1 -- 1148
	end -- 1148
	if worldPromptActive == nil then -- 1149
		worldPromptActive = false -- 1149
	end -- 1149
	if in3D == nil then -- 1150
		in3D = false -- 1150
	end -- 1150
	if hasRouteTrackTop == nil then -- 1151
		hasRouteTrackTop = false -- 1151
	end -- 1151
	if self.letterbox > 0.01 then -- 1155
		local barH = math.floor(70 * self.letterbox + 0.5) -- 1156
		uiDraw:drawRect( -- 1157
			Rect(0, h - barH, w, barH), -- 1157
			Color(8, 10, 16, 242) -- 1157
		) -- 1157
		uiDraw:drawRect( -- 1158
			Rect(0, 0, w, barH), -- 1158
			Color(8, 10, 16, 242) -- 1158
		) -- 1158
		uiInkDraw:drawSegment( -- 1159
			Vec2(0, h - barH), -- 1159
			Vec2(w, h - barH), -- 1159
			0.7, -- 1159
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 1159
		) -- 1159
		uiInkDraw:drawSegment( -- 1160
			Vec2(0, barH), -- 1160
			Vec2(w, barH), -- 1160
			0.7, -- 1160
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 1160
		) -- 1160
	end -- 1160
	if not in3D and (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-count" then -- 1164
		self:drawGateCountOverlay( -- 1165
			uiDraw, -- 1165
			uiInkDraw, -- 1165
			art, -- 1165
			texts, -- 1165
			p, -- 1165
			w, -- 1165
			h -- 1165
		) -- 1165
	end -- 1165
	local showRegistry = not in3D and p.room.key == "tower" and (p.phase == "tower-end" or p.phase == "tower-given" and p.phaseTick >= 120) -- 1169
	if showRegistry then -- 1170
		self:drawTowerRegistryCard( -- 1171
			uiDraw, -- 1171
			uiInkDraw, -- 1171
			uiGlow, -- 1171
			art, -- 1171
			texts, -- 1171
			p, -- 1171
			w, -- 1171
			h, -- 1171
			assistHintsEnabled, -- 1171
			inputMode, -- 1171
			gamepadLayout -- 1171
		) -- 1171
	end -- 1171
	if not p.paused and not showRegistry then -- 1175
		if p:isStoryDialogActive() then -- 1176
			self:drawInteractiveStoryDialog( -- 1177
				uiDraw, -- 1177
				uiInkDraw, -- 1177
				uiGlow, -- 1177
				art, -- 1177
				texts, -- 1177
				p, -- 1177
				w, -- 1177
				h, -- 1177
				inputMode, -- 1177
				gamepadLayout, -- 1177
				safe -- 1177
			) -- 1177
		else -- 1177
			if cam ~= nil and self.letterbox < 0.35 then -- 1179
				self:drawDiscoveryMarkers( -- 1180
					uiDraw, -- 1180
					uiInkDraw, -- 1180
					uiGlow, -- 1180
					art, -- 1180
					texts, -- 1180
					p, -- 1180
					cam, -- 1180
					uiScale, -- 1180
					assistHintsEnabled, -- 1180
					inputMode, -- 1180
					gamepadLayout, -- 1180
					w, -- 1180
					h, -- 1180
					safe -- 1180
				) -- 1180
			end -- 1180
			self:drawGuidanceStrip( -- 1182
				uiDraw, -- 1182
				uiInkDraw, -- 1182
				uiGlow, -- 1182
				art, -- 1182
				texts, -- 1182
				p, -- 1182
				w, -- 1182
				h, -- 1182
				assistHintsEnabled, -- 1182
				inputMode, -- 1182
				gamepadLayout, -- 1182
				safe, -- 1182
				hasRouteTrackTop, -- 1182
				precomputedGuide -- 1182
			) -- 1182
			self:drawDialogueStrip( -- 1183
				uiDraw, -- 1183
				uiInkDraw, -- 1183
				uiGlow, -- 1183
				art, -- 1183
				texts, -- 1183
				p, -- 1183
				w, -- 1183
				h, -- 1183
				inputMode, -- 1183
				safe, -- 1183
				cam, -- 1183
				uiScale, -- 1183
				worldPromptActive -- 1183
			) -- 1183
			if self.notePeekT > 0 and (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-follow" then -- 1184
				self:drawNeedleNotePeek( -- 1185
					uiDraw, -- 1185
					uiInkDraw, -- 1185
					art, -- 1185
					texts, -- 1185
					w, -- 1185
					h, -- 1185
					safe -- 1185
				) -- 1185
			end -- 1185
		end -- 1185
	end -- 1185
	if self.bannerT > 0 and not p.paused and not p:isStoryDialogActive() then -- 1191
		self:drawAreaBanner( -- 1192
			uiDraw, -- 1192
			uiInkDraw, -- 1192
			art, -- 1192
			texts, -- 1192
			p.room.key, -- 1192
			w, -- 1192
			h, -- 1192
			safe -- 1192
		) -- 1192
	end -- 1192
	if self.wipeT > 0.01 then -- 1196
		local k = math.min(1, self.wipeT * (in3D and 0.95 or 1.15)) -- 1197
		local a = math.floor((in3D and 196 or 255) * k * k + 0.5) -- 1198
		uiDraw:drawRect( -- 1199
			Rect(0, 0, w, h), -- 1199
			Color(9, 11, 17, a) -- 1199
		) -- 1199
		if not in3D then -- 1200
			art:tryPlace( -- 1201
				"ink_petal_mist", -- 1201
				"wipe_mist", -- 1201
				w * 0.5, -- 1201
				h * 0.5, -- 1201
				w * 0.65, -- 1201
				h * 0.65, -- 1201
				{ -- 1201
					color = toColor(PALETTE.inkMist), -- 1202
					opacity = 0.2 * self.wipeT, -- 1202
					layer = 5 -- 1202
				} -- 1202
			) -- 1202
		end -- 1202
	end -- 1202
end -- 1134
function NarrativeRenderer.prototype.drawCutsceneDialogue(self, uiDraw, uiInkDraw, art, texts, p, w, h, safe, uiGlow) -- 1213
	if safe == nil then -- 1221
		safe = ZERO_SAFE_INSETS -- 1221
	end -- 1221
	if p.paused then -- 1224
		return -- 1225
	end -- 1225
	local key = p.room.key -- 1227
	local allowDialogue = (key == "prologue" or key == "city_night") and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide" and self.activeLine ~= nil and self.activeLine.id == "D34" or p.phase == "prologue-give") or (key == "gate" or key == "city_night") and p.phase == "gate-wait" or key == "tower" and p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 -- 1228
	local cx = w * 0.5 -- 1238
	local cy = ((key == "gate" or key == "city_night") and p.phase == "gate-wait" and 78 or 54) + safe.bottom * 0.5 -- 1239
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 1241
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 1242
		local capY = cy + 52 -- 1243
		drawSilkVeil( -- 1244
			uiDraw, -- 1244
			art, -- 1244
			"cut_mute_veil", -- 1244
			cx, -- 1244
			capY, -- 1244
			172, -- 1244
			26, -- 1244
			PALETTE.inkWarm, -- 1244
			0.76 * capAlpha, -- 1244
			0 -- 1244
		) -- 1244
		texts:put( -- 1245
			"xs", -- 1245
			self.muteCaption, -- 1245
			cx, -- 1245
			capY, -- 1245
			toColor(PALETTE.amberCore), -- 1245
			0.5, -- 1245
			0.5, -- 1245
			"Center", -- 1245
			1.4, -- 1245
			0.94 * capAlpha, -- 1245
			0.08 -- 1245
		) -- 1245
	end -- 1245
	if not allowDialogue or self.activeLine == nil then -- 1248
		return -- 1249
	end -- 1249
	self.lastRenderMode = "cinematic" -- 1251
	local sp = speakerIdOf(self.activeLine) -- 1252
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1253
	____exports.drawCinematicDialoguePanel( -- 1254
		uiDraw, -- 1254
		uiInkDraw, -- 1254
		uiGlow, -- 1254
		art, -- 1254
		texts, -- 1254
		{ -- 1254
			speaker = sp, -- 1255
			who = self.activeLine.who, -- 1256
			text = self.activeLine.text, -- 1257
			urgent = self.activeLine.urgent == true, -- 1258
			alpha = fadeOut, -- 1259
			elapsed = self.activeLineElapsed, -- 1260
			cx = cx, -- 1261
			cy = cy, -- 1262
			maxW = w - 56 - safe.left - safe.right, -- 1263
			slotPrefix = "cut_dlg", -- 1264
			pulsePhase = self.time -- 1265
		} -- 1265
	) -- 1265
end -- 1213
function NarrativeRenderer.prototype.isCombatNoiseFlash(self, fl) -- 1270
	return fl == "命中" or fl == "打空" or fl == "翻滚" or fl == "翻滚结束" or (string.find(fl, "敌兵出现", nil, true) or 0) - 1 == 0 or (string.find(fl, "盾面挡下", nil, true) or 0) - 1 == 0 -- 1271
end -- 1270
function NarrativeRenderer.prototype.isKeyHintSegment(self, seg) -- 1279
	return (string.find(seg, "按 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "点 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Shift", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Ctrl", nil, true) or 0) - 1 >= 0 or (string.find(seg, "A/D", nil, true) or 0) - 1 >= 0 or (string.find(seg, "限时", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 再玩", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拉开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 敲", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 递", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 送", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 交", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拿", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 选", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 1", nil, true) or 0) - 1 >= 0 -- 1280
end -- 1279
function NarrativeRenderer.prototype.stripKeyHintClause(self, fl) -- 1302
	if not self:isKeyHintSegment(fl) then -- 1303
		return fl -- 1304
	end -- 1304
	local parts = __TS__StringSplit(fl, " · ") -- 1306
	if #parts <= 1 then -- 1307
		return "" -- 1308
	end -- 1308
	local kept = {} -- 1310
	local i = 0 -- 1311
	do -- 1311
		i = 0 -- 1312
		while i < #parts do -- 1312
			local seg = __TS__StringTrim(parts[i + 1]) -- 1313
			if seg ~= "" and not self:isKeyHintSegment(seg) then -- 1314
				kept[#kept + 1] = seg -- 1315
			end -- 1315
			i = i + 1 -- 1312
		end -- 1312
	end -- 1312
	return table.concat(kept, " · ") -- 1318
end -- 1302
function NarrativeRenderer.prototype.splitInlineKeySegments(self, text) -- 1321
	local out = {} -- 1322
	local cursor = 0 -- 1323
	while cursor < #text do -- 1324
		local lb = (string.find( -- 1325
			text, -- 1325
			"[", -- 1325
			math.max(cursor + 1, 1), -- 1325
			true -- 1325
		) or 0) - 1 -- 1325
		if lb < 0 then -- 1326
			out[#out + 1] = { -- 1327
				isKey = false, -- 1327
				value = __TS__StringSlice(text, cursor) -- 1327
			} -- 1327
			break -- 1328
		end -- 1328
		local rb = (string.find( -- 1330
			text, -- 1330
			"]", -- 1330
			math.max(lb + 1 + 1, 1), -- 1330
			true -- 1330
		) or 0) - 1 -- 1330
		if rb < 0 or rb - lb - 1 <= 0 or rb - lb - 1 > 16 then -- 1331
			out[#out + 1] = { -- 1332
				isKey = false, -- 1332
				value = __TS__StringSlice(text, cursor) -- 1332
			} -- 1332
			break -- 1333
		end -- 1333
		if lb > cursor then -- 1335
			out[#out + 1] = { -- 1336
				isKey = false, -- 1336
				value = __TS__StringSlice(text, cursor, lb) -- 1336
			} -- 1336
		end -- 1336
		out[#out + 1] = { -- 1338
			isKey = true, -- 1338
			value = __TS__StringSlice(text, lb + 1, rb) -- 1338
		} -- 1338
		cursor = rb + 1 -- 1339
	end -- 1339
	return out -- 1341
end -- 1321
function NarrativeRenderer.prototype.measureInlineSegments(self, segs, fontSize) -- 1344
	local total = 0 -- 1345
	local i = 0 -- 1346
	do -- 1346
		i = 0 -- 1347
		while i < #segs do -- 1347
			local seg = segs[i + 1] -- 1348
			if seg.isKey then -- 1349
				total = total + (math.max( -- 1350
					24, -- 1350
					visualTextWidth(seg.value, 14) + 14 -- 1350
				) + 6) -- 1350
			else -- 1350
				total = total + visualTextWidth(seg.value, fontSize) -- 1352
			end -- 1352
			i = i + 1 -- 1347
		end -- 1347
	end -- 1347
	return total -- 1355
end -- 1344
function NarrativeRenderer.prototype.drawInlineSegments(self, uiInkDraw, texts, segs, startX, cy, bucket, fontSize, accent, textCol, alpha, urgent) -- 1358
	local x = startX -- 1371
	local i = 0 -- 1372
	do -- 1372
		i = 0 -- 1373
		while i < #segs do -- 1373
			local seg = segs[i + 1] -- 1374
			if seg.isKey then -- 1375
				local kw = math.max( -- 1376
					24, -- 1376
					visualTextWidth(seg.value, 14) + 14 -- 1376
				) -- 1376
				drawSilkKeycap( -- 1377
					uiInkDraw, -- 1377
					texts, -- 1377
					x + 3, -- 1377
					cy - 10, -- 1377
					kw, -- 1377
					20, -- 1377
					seg.value, -- 1377
					accent, -- 1377
					alpha, -- 1377
					urgent -- 1377
				) -- 1377
				x = x + (kw + 6) -- 1378
			elseif seg.value ~= "" then -- 1379
				texts:put( -- 1380
					bucket, -- 1380
					seg.value, -- 1380
					x, -- 1380
					cy, -- 1380
					toColor(textCol), -- 1380
					0, -- 1380
					0.5, -- 1380
					"Left", -- 1380
					0.4, -- 1380
					0.98 * alpha, -- 1380
					0.12 -- 1380
				) -- 1380
				x = x + visualTextWidth(seg.value, fontSize) -- 1381
			end -- 1381
			i = i + 1 -- 1373
		end -- 1373
	end -- 1373
end -- 1358
function NarrativeRenderer.prototype.drawPrologueEscapeGuide(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe, guide) -- 1387
	self:drawGuidanceStrip( -- 1401
		uiDraw, -- 1401
		uiInkDraw, -- 1401
		uiGlow, -- 1401
		art, -- 1401
		texts, -- 1401
		p, -- 1401
		w, -- 1401
		h, -- 1401
		true, -- 1401
		inputMode, -- 1401
		gamepadLayout, -- 1401
		safe, -- 1401
		false, -- 1401
		guide, -- 1401
		true -- 1401
	) -- 1401
end -- 1387
function NarrativeRenderer.prototype.drawGuidanceStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, hasRouteTrackTop, precomputedGuide, ignoreLetterbox) -- 1411
	if hasRouteTrackTop == nil then -- 1424
		hasRouteTrackTop = false -- 1424
	end -- 1424
	if ignoreLetterbox == nil then -- 1426
		ignoreLetterbox = false -- 1426
	end -- 1426
	if not ignoreLetterbox and self.letterbox > 0.45 then -- 1428
		return -- 1429
	end -- 1429
	if p.craftBench.active or p.reloadOpen and p.room.key ~= "tutorial" then -- 1431
		return -- 1432
	end -- 1432
	local rawGuide = self:resolveGuideWithFlash(p, assistHintsEnabled, precomputedGuide) -- 1434
	local guide = p.room.key == "tower" and p.phase == "tower-desk" and self.towerDeskTalkFinished and __TS__ObjectAssign({}, rawGuide, {urgent = true}) or rawGuide -- 1435
	if guide.headline == "" then -- 1438
		return -- 1439
	end -- 1439
	local text = assistHintsEnabled and getActiveTarget():adaptHintSentence(guide.headline, inputMode, gamepadLayout) or guide.headline -- 1441
	local hasGateTopHud = (p.room.key == "gate" or p.room.key == "city_night") and (p.phase == "gate-idle" or p.phase == "gate-hold" or p.phase == "gate-wait" or p.phase == "gate-hand") -- 1445
	local hasTalentTopHud = #p:getStoryTalentOffers() > 0 and not p.craftBench.active and not p.reloadOpen -- 1447
	if hasTalentTopHud and not guide.urgent then -- 1448
		return -- 1449
	end -- 1449
	local cx = w * 0.5 -- 1452
	local topOffset = hasGateTopHud and 114 or (hasRouteTrackTop and 74 or 46) -- 1453
	local alpha = self.bannerT > 1.8 and not guide.urgent and 0.58 or 0.96 -- 1454
	if not assistHintsEnabled then -- 1457
		local cy = h - topOffset - safe.top -- 1458
		local hasCue = guide.cue ~= "" -- 1459
		local textW = visualTextWidth(text, 15) -- 1460
		local contentW = textW + (hasCue and 36 or 0) -- 1461
		local stripW = math.min( -- 1462
			w - 360 - safe.left - safe.right, -- 1462
			math.max(240, contentW + 76) -- 1462
		) -- 1462
		drawSilkVeil( -- 1463
			uiDraw, -- 1463
			art, -- 1463
			"guide_top_veil", -- 1463
			cx, -- 1463
			cy, -- 1463
			stripW, -- 1463
			30, -- 1463
			guide.urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 1463
			0.68 * alpha, -- 1463
			-1 -- 1463
		) -- 1463
		drawHairline( -- 1464
			uiInkDraw, -- 1464
			art, -- 1464
			"guide_top_line", -- 1464
			cx, -- 1464
			cy + 13, -- 1464
			stripW * 0.56, -- 1464
			guide.urgent and PALETTE.rouge or PALETTE.silkDim, -- 1464
			(guide.urgent and 0.64 or 0.34) * alpha, -- 1464
			false, -- 1464
			2 -- 1464
		) -- 1464
		if hasCue then -- 1465
			local startX = cx - contentW * 0.5 -- 1466
			local cueCol = guide.urgent and PALETTE.rouge or (p.childMode and PALETTE.amber or PALETTE.cyan) -- 1467
			drawBlossomDot( -- 1468
				uiInkDraw, -- 1468
				art, -- 1468
				"guide_cue_dot", -- 1468
				startX + 4, -- 1468
				cy, -- 1468
				8, -- 1468
				cueCol, -- 1468
				0.88 * alpha, -- 1468
				4 -- 1468
			) -- 1468
			texts:put( -- 1469
				"xs", -- 1469
				guide.cue, -- 1469
				startX + 18, -- 1469
				cy, -- 1469
				toColor(guide.urgent and PALETTE.crimsonCore or cueCol), -- 1469
				0.5, -- 1469
				0.5, -- 1469
				"Center", -- 1469
				0, -- 1469
				0.94 * alpha, -- 1469
				0.08 -- 1469
			) -- 1469
			uiInkDraw:drawSegment( -- 1470
				Vec2(startX + 29, cy - 6), -- 1470
				Vec2(startX + 29, cy + 6), -- 1470
				0.65, -- 1470
				toColor(PALETTE.silkDim, 95 * alpha) -- 1470
			) -- 1470
			texts:put( -- 1471
				"xs", -- 1471
				text, -- 1471
				startX + 36, -- 1471
				cy, -- 1471
				toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1471
				0, -- 1471
				0.5, -- 1471
				"Left", -- 1471
				0.6, -- 1471
				0.94 * alpha, -- 1471
				0.08 -- 1471
			) -- 1471
		else -- 1471
			texts:put( -- 1473
				"xs", -- 1473
				text, -- 1473
				cx, -- 1473
				cy, -- 1473
				toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1473
				0.5, -- 1473
				0.5, -- 1473
				"Center", -- 1473
				0.6, -- 1473
				0.92 * alpha, -- 1473
				0.08 -- 1473
			) -- 1473
		end -- 1473
		return -- 1475
	end -- 1475
	if text ~= self.lastGuideText then -- 1479
		if self.lastGuideText ~= "" then -- 1480
			self.guideChangeT = 0.45 -- 1481
		end -- 1481
		self.lastGuideText = text -- 1483
	end -- 1483
	if self.lastActorRole ~= "" and self.lastActorRole ~= guide.actorRole then -- 1485
		self.roleSwitchT = 1.4 -- 1486
	end -- 1486
	self.lastActorRole = guide.actorRole -- 1488
	local changePop = self.guideChangeT > 0 and math.sin(self.guideChangeT / 0.45 * math.pi) or 0 -- 1490
	local cy = h - topOffset - safe.top - changePop * 3.5 -- 1491
	local isChild = guide.actorRole == "xiaoman" -- 1493
	local roleLabel = isChild and "满 · 小满" or "戍 · 周戍" -- 1494
	local roleAccent = isChild and PALETTE.amber or PALETTE.cyan -- 1495
	local cardAccent = guide.urgent and PALETTE.rouge or roleAccent -- 1496
	local roleW = 84 -- 1497
	local cueW = guide.cue ~= "" and 30 or 0 -- 1498
	local hasSteps = guide.stepProgress ~= nil and guide.stepProgress.total > 1 -- 1499
	local stepCount = hasSteps and math.min(6, guide.stepProgress.total) or 0 -- 1500
	local stepW = hasSteps and stepCount * 12 + 38 or 0 -- 1501
	local maxCardW = math.max(360, w - 410 - safe.left - safe.right) -- 1503
	local segs = self:splitInlineKeySegments(text) -- 1504
	local bucket = "sm" -- 1505
	local fontSize = 18 -- 1506
	local textW = self:measureInlineSegments(segs, fontSize) -- 1507
	local chromeW = 16 + roleW + 10 + cueW + (hasSteps and stepW + 14 or 0) + 18 -- 1508
	if chromeW + textW > maxCardW then -- 1509
		bucket = "xs" -- 1510
		fontSize = 15 -- 1511
		textW = self:measureInlineSegments(segs, fontSize) -- 1512
	end -- 1512
	local cardW = math.min( -- 1514
		maxCardW, -- 1514
		math.max(310, chromeW + textW) -- 1514
	) -- 1514
	local cardH = 40 -- 1515
	local leftX = cx - cardW * 0.5 -- 1516
	local botY = cy - cardH * 0.5 -- 1517
	local fillCol = guide.urgent and Color( -- 1520
		36, -- 1521
		16, -- 1521
		20, -- 1521
		math.floor(234 * alpha + 0.5) -- 1521
	) or Color( -- 1522
		12, -- 1522
		16, -- 1522
		24, -- 1522
		math.floor(226 * alpha + 0.5) -- 1522
	) -- 1522
	local borderCol = toColor(cardAccent, (guide.urgent and 215 or 155) * alpha) -- 1523
	uiDraw:drawRect( -- 1524
		Rect(leftX, botY, cardW, cardH), -- 1524
		fillCol, -- 1524
		1, -- 1524
		borderCol -- 1524
	) -- 1524
	uiInkDraw:drawSegment( -- 1525
		Vec2(leftX + 6, botY + cardH - 1), -- 1525
		Vec2(leftX + cardW - 6, botY + cardH - 1), -- 1525
		0.9, -- 1525
		toColor(PALETTE.moonPale, 70 * alpha) -- 1525
	) -- 1525
	uiDraw:drawRect( -- 1528
		Rect(leftX, botY, 3.5, cardH), -- 1528
		toColor(cardAccent, 242 * alpha) -- 1528
	) -- 1528
	if changePop > 0.02 then -- 1529
		fillRadialGlow( -- 1530
			uiGlow, -- 1530
			leftX + 24, -- 1530
			cy, -- 1530
			56, -- 1530
			24, -- 1530
			toColor(cardAccent, 115 * changePop * alpha), -- 1530
			Color(cardAccent.r, cardAccent.g, cardAccent.b, 0), -- 1530
			12 -- 1530
		) -- 1530
	end -- 1530
	local cursorX = leftX + 12 -- 1534
	local switchPulse = self.roleSwitchT > 0 and 0.5 + 0.5 * math.sin(self.time * 10.5) or 0 -- 1535
	local roleBoxH = 24 -- 1536
	local roleBoxY = cy - roleBoxH * 0.5 -- 1537
	local roleBg = self.roleSwitchT > 0 and toColor(roleAccent, (92 + 68 * switchPulse) * alpha) or Color( -- 1538
		20, -- 1540
		26, -- 1540
		36, -- 1540
		math.floor(218 * alpha + 0.5) -- 1540
	) -- 1540
	uiDraw:drawRect( -- 1541
		Rect(cursorX, roleBoxY, roleW, roleBoxH), -- 1541
		roleBg, -- 1541
		self.roleSwitchT > 0 and 1.5 or 0.9, -- 1541
		toColor(roleAccent, (self.roleSwitchT > 0 and 250 or 195) * alpha) -- 1541
	) -- 1541
	if self.roleSwitchT > 0 then -- 1542
		fillRadialGlow( -- 1543
			uiGlow, -- 1543
			cursorX + roleW * 0.5, -- 1543
			cy, -- 1543
			52, -- 1543
			22, -- 1543
			toColor(roleAccent, 95 * switchPulse * alpha), -- 1543
			Color(roleAccent.r, roleAccent.g, roleAccent.b, 0), -- 1543
			12 -- 1543
		) -- 1543
	end -- 1543
	texts:put( -- 1545
		"xs", -- 1545
		roleLabel, -- 1545
		cursorX + roleW * 0.5, -- 1545
		cy, -- 1545
		toColor(isChild and PALETTE.amberCore or PALETTE.cyanCore), -- 1545
		0.5, -- 1545
		0.5, -- 1545
		"Center", -- 1545
		0.6, -- 1545
		0.98 * alpha, -- 1545
		0.08 -- 1545
	) -- 1545
	cursorX = cursorX + (roleW + 10) -- 1546
	if guide.cue ~= "" then -- 1549
		drawDiamond( -- 1550
			uiInkDraw, -- 1550
			cursorX + 9, -- 1550
			cy, -- 1550
			9.5, -- 1550
			9.5, -- 1550
			Color( -- 1550
				16, -- 1550
				20, -- 1550
				30, -- 1550
				math.floor(215 * alpha + 0.5) -- 1550
			), -- 1550
			1, -- 1550
			toColor(cardAccent, 210 * alpha) -- 1550
		) -- 1550
		texts:put( -- 1551
			"xs", -- 1551
			guide.cue, -- 1551
			cursorX + 9, -- 1551
			cy, -- 1551
			toColor(guide.urgent and PALETTE.crimsonCore or cardAccent), -- 1551
			0.5, -- 1551
			0.5, -- 1551
			"Center", -- 1551
			0, -- 1551
			0.98 * alpha, -- 1551
			0.08 -- 1551
		) -- 1551
		cursorX = cursorX + cueW -- 1552
	end -- 1552
	local textCol = guide.urgent and PALETTE.crimsonCore or PALETTE.textBright -- 1556
	self:drawInlineSegments( -- 1557
		uiInkDraw, -- 1557
		texts, -- 1557
		segs, -- 1557
		cursorX, -- 1557
		cy, -- 1557
		bucket, -- 1557
		fontSize, -- 1557
		cardAccent, -- 1557
		textCol, -- 1557
		alpha, -- 1557
		guide.urgent -- 1557
	) -- 1557
	if hasSteps and guide.stepProgress ~= nil then -- 1560
		local sp = guide.stepProgress -- 1561
		local rightEnd = leftX + cardW - 12 -- 1562
		local stepStr = (tostring(sp.current) .. "/") .. tostring(sp.total) -- 1563
		texts:put( -- 1564
			"xs", -- 1564
			stepStr, -- 1564
			rightEnd, -- 1564
			cy, -- 1564
			toColor(cardAccent), -- 1564
			1, -- 1564
			0.5, -- 1564
			"Right", -- 1564
			0.4, -- 1564
			0.92 * alpha, -- 1564
			0.08 -- 1564
		) -- 1564
		local dotsRight = rightEnd - 28 -- 1565
		local k = 0 -- 1566
		do -- 1566
			k = 0 -- 1567
			while k < stepCount do -- 1567
				local dx = dotsRight - (stepCount - 1 - k) * 12 -- 1568
				local filled = k < sp.current -- 1569
				local current = k == sp.current - 1 -- 1570
				if filled then -- 1571
					drawDiamond( -- 1572
						uiInkDraw, -- 1572
						dx, -- 1572
						cy, -- 1572
						current and 4.2 or 3.4, -- 1572
						current and 4.2 or 3.4, -- 1572
						toColor(cardAccent, 240 * alpha) -- 1572
					) -- 1572
				else -- 1572
					drawDiamond( -- 1574
						uiInkDraw, -- 1574
						dx, -- 1574
						cy, -- 1574
						3.2, -- 1574
						3.2, -- 1574
						Color(0, 0, 0, 0), -- 1574
						0.9, -- 1574
						toColor(PALETTE.silkDim, 145 * alpha) -- 1574
					) -- 1574
				end -- 1574
				k = k + 1 -- 1567
			end -- 1567
		end -- 1567
	end -- 1567
end -- 1411
function NarrativeRenderer.prototype.resolveSpeakerAnchor(self, p, sp) -- 1581
	if sp == "zhoushu" then -- 1582
		if not p.childMode then -- 1583
			return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1584
		end -- 1584
		if p.partner.alive then -- 1586
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 24, depth = p.partner.depth} -- 1587
		end -- 1587
		return nil -- 1589
	end -- 1589
	if sp == "xiaoman" then -- 1591
		if p.childMode then -- 1592
			return {x = p.player.x, y = p.player.y + p.player.h + 22, depth = p.player.depth} -- 1593
		end -- 1593
		if p.carryOn then -- 1595
			return {x = p.player.x - p.player.facing * 10, y = p.player.y + p.player.h + 30, depth = p.player.depth} -- 1596
		end -- 1596
		if p.partner.alive then -- 1602
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 22, depth = p.partner.depth} -- 1603
		end -- 1603
		return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1605
	end -- 1605
	if sp == "raider" then -- 1607
		local best -- 1608
		local bestDist = 1000000000 -- 1609
		local i = 0 -- 1610
		do -- 1610
			i = 0 -- 1611
			while i < #p.enemies do -- 1611
				local e = p.enemies[i + 1] -- 1612
				if e.alive then -- 1613
					local d = math.abs(e.x - p.player.x) -- 1614
					if d < bestDist then -- 1615
						bestDist = d -- 1616
						best = {x = e.x, y = e.y + e.h + 22, depth = e.depth or 0} -- 1617
					end -- 1617
				end -- 1617
				i = i + 1 -- 1611
			end -- 1611
		end -- 1611
		return best -- 1621
	end -- 1621
	if sp == "scavenger" then -- 1623
		local sx = p.scavX > 0 and p.scavX or p.ox + 520 -- 1624
		return {x = sx, y = 84, depth = 0} -- 1625
	end -- 1625
	if sp == "guard" and p.room.key == "tower" then -- 1627
		local gx = p.phase == "tower-enter" and p.ox + 490 or p.ox + 605 -- 1628
		return {x = gx, y = 112, depth = 0} -- 1629
	end -- 1629
	return nil -- 1631
end -- 1581
function NarrativeRenderer.prototype.drawBarkBubble(self, uiDraw, uiInkDraw, uiGlow, art, texts, line, anchor, cam, uiScale, w, h, safe, worldPromptActive) -- 1639
	local sp = speakerIdOf(line) -- 1654
	local urgent = line.urgent == true -- 1655
	local accent = ____exports.speakerAccentOf(sp, urgent) -- 1656
	local enterK = math.max( -- 1657
		0, -- 1657
		math.min(1, self.activeLineElapsed / 0.14) -- 1657
	) -- 1657
	local ease = 1 - (1 - enterK) * (1 - enterK) -- 1658
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1659
	local alpha = (0.28 + 0.72 * ease) * fadeOut -- 1660
	local pt = cam:worldToScreen(anchor.x, anchor.y, anchor.depth) -- 1662
	local scale = math.max(0.25, uiScale) -- 1663
	local rawX = pt.x / scale -- 1664
	local rawY = pt.y / scale + (worldPromptActive and 42 or 0) + (1 - ease) * -6 -- 1665
	local nameLabel = line.who ~= "" and line.who or ____exports.speakerSealOf(sp) -- 1667
	local nameW = visualTextWidth(nameLabel, 15) -- 1668
	local maxBubW = math.min(w - 64 - safe.left - safe.right, 520) -- 1669
	local bodySmW = visualTextWidth(line.text, 18) -- 1670
	local useXs = nameW + bodySmW + 46 > maxBubW -- 1671
	local bodyW = useXs and visualTextWidth(line.text, 15) or bodySmW -- 1672
	local bubW = math.min( -- 1673
		maxBubW, -- 1673
		math.max(180, nameW + bodyW + 48) -- 1673
	) -- 1673
	local bubH = 42 -- 1674
	local minX = bubW * 0.5 + 22 + safe.left -- 1676
	local maxX = w - bubW * 0.5 - 22 - safe.right -- 1677
	local bx = math.max( -- 1678
		minX, -- 1678
		math.min(maxX, rawX) -- 1678
	) -- 1678
	local minY = 98 + safe.bottom -- 1679
	local maxY = h - 118 - safe.top -- 1680
	local by = math.max( -- 1681
		minY, -- 1681
		math.min(maxY, rawY + bubH * 0.5 + 12) -- 1681
	) -- 1681
	self.lastRenderMode = "bark" -- 1683
	self.lastBubbleX = bx -- 1684
	self.lastBubbleY = by -- 1685
	local leftX = bx - bubW * 0.5 -- 1687
	local botY = by - bubH * 0.5 -- 1688
	local topY = by + bubH * 0.5 -- 1689
	fillRadialGlow( -- 1692
		uiGlow, -- 1693
		bx, -- 1694
		by, -- 1695
		bubW * 0.52, -- 1696
		bubH * 0.95, -- 1697
		toColor( -- 1698
			accent, -- 1698
			math.floor(32 * alpha + 0.5) -- 1698
		), -- 1698
		toColor(accent, 0), -- 1699
		10 -- 1700
	) -- 1700
	uiDraw:drawRect( -- 1702
		Rect(leftX, botY, bubW, bubH), -- 1703
		Color( -- 1704
			10, -- 1704
			14, -- 1704
			22, -- 1704
			math.floor(234 * alpha + 0.5) -- 1704
		), -- 1704
		1.15, -- 1705
		toColor( -- 1706
			accent, -- 1706
			math.floor((urgent and 220 or 175) * alpha + 0.5) -- 1706
		) -- 1706
	) -- 1706
	drawHairline( -- 1708
		uiInkDraw, -- 1708
		art, -- 1708
		"bark_top_line", -- 1708
		bx, -- 1708
		topY, -- 1708
		bubW * 0.72, -- 1708
		accent, -- 1708
		0.72 * alpha, -- 1708
		false, -- 1708
		3 -- 1708
	) -- 1708
	local tipX = math.max( -- 1711
		leftX + 18, -- 1711
		math.min(leftX + bubW - 18, rawX) -- 1711
	) -- 1711
	uiDraw:drawPolygon( -- 1712
		{ -- 1713
			Vec2(tipX - 7, botY + 0.5), -- 1713
			Vec2(tipX + 7, botY + 0.5), -- 1713
			Vec2(tipX, botY - 8) -- 1713
		}, -- 1713
		Color( -- 1714
			10, -- 1714
			14, -- 1714
			22, -- 1714
			math.floor(234 * alpha + 0.5) -- 1714
		), -- 1714
		0.9, -- 1715
		toColor( -- 1716
			accent, -- 1716
			math.floor(175 * alpha + 0.5) -- 1716
		) -- 1716
	) -- 1716
	local padX = 14 -- 1720
	local nameX = leftX + padX -- 1721
	local divX = nameX + nameW + 9 -- 1722
	local textX = divX + 10 -- 1723
	texts:put( -- 1724
		"xs", -- 1724
		nameLabel, -- 1724
		nameX, -- 1724
		by, -- 1724
		toColor(urgent and PALETTE.crimsonCore or accent), -- 1724
		0, -- 1724
		0.5, -- 1724
		"Left", -- 1724
		0.8, -- 1724
		0.96 * alpha, -- 1724
		0.08 -- 1724
	) -- 1724
	uiInkDraw:drawSegment( -- 1725
		Vec2(divX, by - 9), -- 1725
		Vec2(divX, by + 9), -- 1725
		0.8, -- 1725
		toColor( -- 1725
			accent, -- 1725
			math.floor(115 * alpha + 0.5) -- 1725
		) -- 1725
	) -- 1725
	texts:put( -- 1726
		useXs and "xs" or "sm", -- 1727
		line.text, -- 1728
		textX, -- 1729
		by, -- 1730
		toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 1731
		0, -- 1732
		0.5, -- 1733
		"Left", -- 1734
		useXs and 0.5 or 0.7, -- 1735
		0.99 * alpha, -- 1736
		0.08 -- 1737
	) -- 1737
end -- 1639
function NarrativeRenderer.prototype.drawNeedleNotePeek(self, uiDraw, uiInkDraw, art, texts, w, h, safe) -- 1744
	local fadeIn = math.min(1, (2.8 - self.notePeekT) / 0.28) -- 1753
	local fadeOut = math.min(1, self.notePeekT / 0.55) -- 1754
	local alpha = math.max( -- 1755
		0, -- 1755
		math.min(1, fadeIn * fadeOut) -- 1755
	) -- 1755
	if alpha <= 0.02 then -- 1756
		return -- 1757
	end -- 1757
	local cardW = 276 -- 1759
	local cardH = 86 -- 1760
	local cx = w - cardW * 0.5 - 28 - safe.right -- 1761
	local cy = h - 134 - safe.top -- 1762
	local lx = cx - cardW * 0.5 -- 1763
	local by = cy - cardH * 0.5 -- 1764
	if not art:tryPlace( -- 1766
		"ink_song_paper", -- 1766
		"note_peek_paper", -- 1766
		cx, -- 1766
		cy, -- 1766
		cardW, -- 1766
		cardH, -- 1766
		{opacity = 0.94 * alpha, layer = 1} -- 1766
	) then -- 1766
		uiDraw:drawRect( -- 1767
			Rect(lx, by, cardW, cardH), -- 1767
			toColor( -- 1767
				PALETTE.xuanPaper, -- 1767
				math.floor(240 * alpha + 0.5) -- 1767
			), -- 1767
			1, -- 1767
			toColor( -- 1767
				PALETTE.rouge, -- 1767
				math.floor(145 * alpha + 0.5) -- 1767
			) -- 1767
		) -- 1767
	end -- 1767
	uiInkDraw:drawRect( -- 1769
		Rect(lx + 6, by + 6, cardW - 12, cardH - 12), -- 1769
		Color(0, 0, 0, 0), -- 1769
		0.8, -- 1769
		toColor( -- 1769
			PALETTE.rouge, -- 1769
			math.floor(118 * alpha + 0.5) -- 1769
		) -- 1769
	) -- 1769
	art:tryPlacePath( -- 1770
		"assets/art/sprites_fe.clip|tower_pouch_note", -- 1770
		"note_peek_pouch", -- 1770
		lx + 34, -- 1770
		cy, -- 1770
		42, -- 1770
		34, -- 1770
		{ -- 1770
			anchorX = 0.5, -- 1771
			anchorY = 0.5, -- 1771
			preserveAspect = true, -- 1771
			smooth = false, -- 1771
			opacity = 0.95 * alpha, -- 1771
			layer = 3 -- 1771
		} -- 1771
	) -- 1771
	local tx = lx + 64 -- 1773
	texts:put( -- 1774
		"xs", -- 1774
		"红布袋 · 托孤手书", -- 1774
		tx, -- 1774
		cy + 22, -- 1774
		toColor(PALETTE.rouge), -- 1774
		0, -- 1774
		0.5, -- 1774
		"Left", -- 1774
		1.2, -- 1774
		0.9 * alpha, -- 1774
		0 -- 1774
	) -- 1774
	texts:put( -- 1775
		"sm", -- 1775
		NEEDLE_NOTE_LINES[1], -- 1775
		tx, -- 1775
		cy - 2, -- 1775
		toColor(PALETTE.xuanInk), -- 1775
		0, -- 1775
		0.5, -- 1775
		"Left", -- 1775
		0.6, -- 1775
		0.96 * alpha, -- 1775
		0 -- 1775
	) -- 1775
	texts:put( -- 1776
		"xs", -- 1776
		"—— " .. NEEDLE_NOTE_LINES[2], -- 1776
		lx + cardW - 16, -- 1776
		cy - 24, -- 1776
		toColor(PALETTE.xuanInkSub), -- 1776
		1, -- 1776
		0.5, -- 1776
		"Right", -- 1776
		1, -- 1776
		0.88 * alpha, -- 1776
		0 -- 1776
	) -- 1776
end -- 1744
function NarrativeRenderer.prototype.drawInteractiveStoryDialog(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe) -- 1782
	local curId = p:getCurrentStoryDialogId() -- 1795
	local line = dialogueById(curId) -- 1796
	if line == nil then -- 1797
		return -- 1798
	end -- 1798
	self.lastRenderMode = "cinematic" -- 1800
	local cx = w * 0.5 -- 1801
	local touchLift = inputMode == "touch" and 28 or 0 -- 1802
	local cy = 62 + touchLift + safe.bottom * 0.5 -- 1803
	local stepNum = p.storyDialogIdx + 1 -- 1804
	local totalNum = #p.storyDialogIds -- 1805
	local ready = p.storyDialogElapsed >= 0.3 -- 1806
	local rawPrompt = inputMode == "touch" and ((("轻触继续  (" .. tostring(stepNum)) .. "/") .. tostring(totalNum)) .. ")" or ((("按 E / 空格 / 左键 继续  (" .. tostring(stepNum)) .. "/") .. tostring(totalNum)) .. ")" -- 1807
	local promptText = getActiveTarget():adaptHintSentence(rawPrompt, inputMode, gamepadLayout) -- 1810
	local subPulse = ready and 0.7 + 0.3 * math.sin(self.time * 4.2) or 0.35 -- 1811
	____exports.drawCinematicDialoguePanel( -- 1813
		uiDraw, -- 1813
		uiInkDraw, -- 1813
		uiGlow, -- 1813
		art, -- 1813
		texts, -- 1813
		{ -- 1813
			speaker = speakerIdOf(line), -- 1814
			who = line.who, -- 1815
			text = line.text, -- 1816
			subText = promptText, -- 1817
			subAlpha = subPulse, -- 1818
			urgent = line.urgent == true, -- 1819
			alpha = 0.99, -- 1820
			elapsed = p.storyDialogElapsed, -- 1821
			cx = cx, -- 1822
			cy = cy, -- 1823
			maxW = w - 56 - safe.left - safe.right, -- 1824
			slotPrefix = "story_dlg", -- 1825
			pulsePhase = self.time -- 1826
		} -- 1826
	) -- 1826
end -- 1782
function NarrativeRenderer.prototype.drawDiscoveryMarkers(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, cam, uiScale, assistHintsEnabled, inputMode, gamepadLayout, w, h, safe) -- 1833
	local key = p.room.key -- 1849
	local ox = p.ox -- 1850
	local px = p.player.x -- 1851
	local target -- 1852
	if key == "prologue" and p.phase == "prologue-follow" then -- 1854
		if not self.triggeredBeats.opt_pinwheel and math.abs(px - (ox + 125)) <= 165 then -- 1855
			target = {beat = "opt_pinwheel", wx = ox + 125, wy = 76, label = "纸风车"} -- 1856
		elseif not self.triggeredBeats.p3_well and math.abs(px - (ox + 485)) <= 150 then -- 1857
			target = {beat = "p3_well", wx = ox + 485, wy = 68, label = "红绳木桶"} -- 1858
		end -- 1858
	elseif key == "s2-drygoods" then -- 1860
		if self.lastS2BoardOpen and not self.triggeredBeats.opt_shadowdisc and math.abs(px - (ox + 555)) <= 155 then -- 1861
			target = {beat = "opt_shadowdisc", wx = ox + 555, wy = 74, label = "影戏盘"} -- 1862
		elseif not self.triggeredBeats.opt_needlebox and math.abs(px - (ox + 1360)) <= 165 then -- 1863
			target = {beat = "opt_needlebox", wx = ox + 1360, wy = 72, label = "旧针线匣"} -- 1864
		end -- 1864
	elseif key == "outside" and not self.triggeredBeats.opt_shell and math.abs(px - (ox + 890)) <= 160 then -- 1866
		target = {beat = "opt_shell", wx = ox + 890, wy = 78, label = "贝壳风铃"} -- 1867
	elseif key == "forest" and not self.triggeredBeats.opt_hollow and math.abs(px - (ox + 350)) <= 145 then -- 1868
		target = {beat = "opt_hollow", wx = ox + 350, wy = 56, label = "老松树洞"} -- 1869
	elseif key == "tower" and p.phase == "tower-wait" and not self.triggeredBeats.opt_lantern and math.abs(px - (ox + 345)) <= 135 then -- 1870
		target = {beat = "opt_lantern", wx = ox + 345, wy = 74, label = "晓风旧灯"} -- 1871
	end -- 1871
	if target == nil then -- 1874
		return -- 1875
	end -- 1875
	local scale = math.max(0.25, uiScale) -- 1877
	local pt = cam:worldToScreen(target.wx, target.wy, 0) -- 1878
	local sx = math.max( -- 1879
		72 + safe.left, -- 1879
		math.min(w - 72 - safe.right, pt.x / scale) -- 1879
	) -- 1879
	local sy = math.max( -- 1880
		96 + safe.bottom, -- 1880
		math.min( -- 1880
			h - 110 - safe.top, -- 1880
			pt.y / scale + math.sin(self.time * 3) * 3 -- 1880
		) -- 1880
	) -- 1880
	local pulse = 0.65 + 0.35 * math.sin(self.time * 4) -- 1881
	fillRadialGlow( -- 1883
		uiGlow, -- 1883
		sx, -- 1883
		sy, -- 1883
		26, -- 1883
		26, -- 1883
		Color( -- 1883
			246, -- 1883
			208, -- 1883
			134, -- 1883
			math.floor(74 * pulse + 0.5) -- 1883
		), -- 1883
		Color(246, 208, 134, 0), -- 1883
		10 -- 1883
	) -- 1883
	drawBlossomDot( -- 1884
		uiInkDraw, -- 1884
		art, -- 1884
		"disc_glint", -- 1884
		sx, -- 1884
		sy, -- 1884
		10, -- 1884
		PALETTE.amberCore, -- 1884
		0.92 * pulse, -- 1884
		4 -- 1884
	) -- 1884
	local nearEnough = math.abs(px - target.wx) <= 95 -- 1886
	if nearEnough then -- 1887
		local rawTag = assistHintsEnabled and (getActiveTarget():adaptWorldKeyTag("E", inputMode, gamepadLayout) .. " 细看 · ") .. target.label or "细看 · " .. target.label -- 1888
		local tw = visualTextWidth(rawTag, 15) + 28 -- 1891
		drawSilkVeil( -- 1892
			uiDraw, -- 1892
			art, -- 1892
			"disc_tag_veil", -- 1892
			sx, -- 1892
			sy + 24, -- 1892
			tw, -- 1892
			24, -- 1892
			PALETTE.inkWash, -- 1892
			0.78, -- 1892
			1 -- 1892
		) -- 1892
		texts:put( -- 1893
			"xs", -- 1893
			rawTag, -- 1893
			sx, -- 1893
			sy + 24, -- 1893
			toColor(PALETTE.amberCore), -- 1893
			0.5, -- 1893
			0.5, -- 1893
			"Center", -- 1893
			0.6, -- 1893
			0.94, -- 1893
			0.08 -- 1893
		) -- 1893
	end -- 1893
end -- 1833
function NarrativeRenderer.prototype.drawDialogueStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, safe, cam, uiScale, worldPromptActive) -- 1903
	if uiScale == nil then -- 1915
		uiScale = 1 -- 1915
	end -- 1915
	if worldPromptActive == nil then -- 1916
		worldPromptActive = false -- 1916
	end -- 1916
	self.lastRenderMode = "none" -- 1918
	local cx = w * 0.5 -- 1919
	local touchLift = inputMode == "touch" and self.letterbox <= 0.4 and 22 or 0 -- 1920
	local cy = (self.letterbox > 0.4 and 46 or 54) + touchLift + safe.bottom * 0.5 -- 1921
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 1924
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 1925
		local capY = cy + 52 -- 1926
		drawSilkVeil( -- 1927
			uiDraw, -- 1927
			art, -- 1927
			"mute_sfx_veil", -- 1927
			cx, -- 1927
			capY, -- 1927
			172, -- 1927
			26, -- 1927
			PALETTE.inkWarm, -- 1927
			0.76 * capAlpha, -- 1927
			0 -- 1927
		) -- 1927
		texts:put( -- 1928
			"xs", -- 1928
			self.muteCaption, -- 1928
			cx, -- 1928
			capY, -- 1928
			toColor(PALETTE.amberCore), -- 1928
			0.5, -- 1928
			0.5, -- 1928
			"Center", -- 1928
			1.4, -- 1928
			0.94 * capAlpha, -- 1928
			0.08 -- 1928
		) -- 1928
	end -- 1928
	if (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-count" then -- 1931
		local done = p.countTick >= GATE_COUNT_END -- 1932
		self.lastRenderMode = "cinematic" -- 1933
		____exports.drawCinematicDialoguePanel( -- 1934
			uiDraw, -- 1934
			uiInkDraw, -- 1934
			uiGlow, -- 1934
			art, -- 1934
			texts, -- 1934
			{ -- 1934
				speaker = done and "xiaoman" or "narrator", -- 1935
				who = done and "小满" or "", -- 1936
				text = done and "……二十了。我往北去了。" or "铁门合拢了。她在门外安静地数着数，等里面的人出来……", -- 1937
				alpha = 0.98, -- 1938
				elapsed = 0.5, -- 1939
				cx = cx, -- 1940
				cy = cy, -- 1941
				maxW = w - 56 - safe.left - safe.right, -- 1942
				slotPrefix = "gate_cnt_dlg", -- 1943
				pulsePhase = self.time -- 1944
			} -- 1944
		) -- 1944
		return -- 1946
	end -- 1946
	if self.activeLine == nil then -- 1949
		return -- 1950
	end -- 1950
	local sp = speakerIdOf(self.activeLine) -- 1953
	local tier = dialogueTierOf(self.activeLine) -- 1954
	if tier == "bark" and self.activeLine.urgent ~= true and self:isCombatHot(p) then -- 1957
		return -- 1958
	end -- 1958
	if tier == "bark" and cam ~= nil then -- 1962
		local anchor = self:resolveSpeakerAnchor(p, sp) -- 1963
		if anchor ~= nil then -- 1964
			self:drawBarkBubble( -- 1965
				uiDraw, -- 1966
				uiInkDraw, -- 1967
				uiGlow, -- 1968
				art, -- 1969
				texts, -- 1970
				self.activeLine, -- 1971
				anchor, -- 1972
				cam, -- 1973
				uiScale, -- 1974
				w, -- 1975
				h, -- 1976
				safe, -- 1977
				worldPromptActive -- 1978
			) -- 1978
			return -- 1980
		end -- 1980
	end -- 1980
	self.lastRenderMode = "cinematic" -- 1985
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1986
	____exports.drawCinematicDialoguePanel( -- 1987
		uiDraw, -- 1987
		uiInkDraw, -- 1987
		uiGlow, -- 1987
		art, -- 1987
		texts, -- 1987
		{ -- 1987
			speaker = sp, -- 1988
			who = self.activeLine.who, -- 1989
			text = self.activeLine.text, -- 1990
			urgent = self.activeLine.urgent == true, -- 1991
			alpha = fadeOut, -- 1992
			elapsed = self.activeLineElapsed, -- 1993
			cx = cx, -- 1994
			cy = cy, -- 1995
			maxW = w - 56 - safe.left - safe.right, -- 1996
			slotPrefix = "main_dlg", -- 1997
			pulsePhase = self.time -- 1998
		} -- 1998
	) -- 1998
end -- 1903
function NarrativeRenderer.prototype.resolveGuideWithFlash(self, p, assistHintsEnabled, precomputed) -- 2003
	local base = precomputed or resolveObjectiveGuide(p, assistHintsEnabled) -- 2008
	if p.room.key == "tutorial" then -- 2009
		return base -- 2010
	end -- 2010
	if p.flash ~= "" and p.flashT > 0 and not self:isCombatNoiseFlash(p.flash) then -- 2012
		if not assistHintsEnabled then -- 2013
			local cleanFlash = self:stripKeyHintClause(p.flash) -- 2014
			if cleanFlash ~= "" then -- 2015
				local isDanger = (string.find(cleanFlash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "追", nil, true) or 0) - 1 >= 0 -- 2016
				local cue = isDanger and "危" or ((p.room.key == "tower" or p.room.key == "prologue") and "" or (p.childMode and "潜" or "")) -- 2017
				return __TS__ObjectAssign({}, base, {cue = cue, headline = cleanFlash, urgent = isDanger}) -- 2018
			end -- 2018
		elseif not base.urgent then -- 2020
			local isDanger = (string.find(p.flash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "追", nil, true) or 0) - 1 >= 0 -- 2021
			if isDanger or (string.find(p.flash, "受惊", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "缺料", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "改制", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "退回", nil, true) or 0) - 1 >= 0 then -- 2022
				return __TS__ObjectAssign({}, base, {cue = isDanger and "危" or base.cue, headline = p.flash, urgent = isDanger}) -- 2023
			end -- 2023
		end -- 2023
	end -- 2023
	return base -- 2027
end -- 2003
function NarrativeRenderer.prototype.composeGuidanceLine(self, p, assistHintsEnabled) -- 2031
	local g = self:resolveGuideWithFlash(p, assistHintsEnabled) -- 2032
	return {cue = g.cue, text = g.headline, urgent = g.urgent} -- 2033
end -- 2031
function NarrativeRenderer.prototype.composeNarrativeLine(self, p, assistHintsEnabled) -- 2037
	if self.activeLine ~= nil then -- 2038
		local spoken = self.activeLine.who ~= "" and ((self.activeLine.who .. "：「") .. self.activeLine.text) .. "」" or self.activeLine.text -- 2039
		local cue = self.activeLine.who == "周戍" and "兄" or (self.activeLine.who == "小满" and "妹" or "") -- 2042
		return {cue = cue, text = spoken, urgent = self.activeLine.urgent == true} -- 2044
	end -- 2044
	return self:composeGuidanceLine(p, assistHintsEnabled) -- 2046
end -- 2037
function NarrativeRenderer.prototype.drawGateCountOverlay(self, uiDraw, uiInkDraw, art, texts, p, w, h) -- 2049
	local frac = math.min(1, p.countTick / GATE_COUNT_END) -- 2058
	local countNum = gateCountAtTick(p.countTick) -- 2059
	uiDraw:drawRect( -- 2060
		Rect(0, 0, w, h), -- 2060
		Color( -- 2060
			7, -- 2060
			9, -- 2060
			15, -- 2060
			math.floor(78 + frac * 116 + 0.5) -- 2060
		) -- 2060
	) -- 2060
	local cy = h * 0.56 -- 2062
	art:tryPlace( -- 2063
		"ink_petal_mist", -- 2063
		"gate_count_mist", -- 2063
		w * 0.5, -- 2063
		cy, -- 2063
		290, -- 2063
		220, -- 2063
		{ -- 2063
			color = toColor(PALETTE.inkMist), -- 2064
			opacity = 0.34 + frac * 0.2, -- 2064
			layer = 0 -- 2064
		} -- 2064
	) -- 2064
	drawMistCurve( -- 2066
		art, -- 2066
		"gate_count_wisp", -- 2066
		w * 0.5, -- 2066
		cy - 8, -- 2066
		420, -- 2066
		76, -- 2066
		PALETTE.jadeMist, -- 2066
		0.22, -- 2066
		0 -- 2066
	) -- 2066
	local numZh = toChineseUpper(countNum) -- 2068
	texts:put( -- 2069
		"title", -- 2069
		numZh, -- 2069
		w * 0.5, -- 2069
		cy + 8, -- 2069
		toColor(PALETTE.textBright), -- 2069
		0.5, -- 2069
		0.5, -- 2069
		"Center", -- 2069
		12, -- 2069
		0.42 + frac * 0.56, -- 2069
		0.1 -- 2069
	) -- 2069
	drawHairline( -- 2070
		uiInkDraw, -- 2070
		art, -- 2070
		"gate_count_div", -- 2070
		w * 0.5, -- 2070
		cy - 34, -- 2070
		240, -- 2070
		PALETTE.silkDim, -- 2070
		0.62, -- 2070
		true, -- 2070
		2 -- 2070
	) -- 2070
	texts:put( -- 2071
		"sm", -- 2071
		"城外静候 · 默数至二十", -- 2071
		w * 0.5, -- 2071
		cy - 58, -- 2071
		toColor(PALETTE.textMid), -- 2071
		0.5, -- 2071
		0.5, -- 2071
		"Center", -- 2071
		3.4, -- 2071
		0.84, -- 2071
		0.08 -- 2071
	) -- 2071
end -- 2049
function NarrativeRenderer.prototype.drawTowerRegistryCard(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout) -- 2081
	local cardW = 588 -- 2094
	local cardH = 382 -- 2095
	local cx = (w - cardW) * 0.5 -- 2096
	local cy = (h - cardH) * 0.5 + 10 -- 2097
	local midX = w * 0.5 -- 2098
	local midY = cy + cardH * 0.5 -- 2099
	uiDraw:drawRect( -- 2102
		Rect(0, 0, w, h), -- 2102
		Color(7, 9, 15, 174) -- 2102
	) -- 2102
	art:tryPlace( -- 2103
		"ink_frame_mask", -- 2103
		"reg_shadow", -- 2103
		midX, -- 2103
		midY - 6, -- 2103
		cardW + 58, -- 2103
		cardH + 50, -- 2103
		{ -- 2103
			color = toColor(PALETTE.voidDark), -- 2104
			opacity = 0.82, -- 2104
			layer = -1 -- 2104
		} -- 2104
	) -- 2104
	if not art:tryPlace( -- 2108
		"ink_song_paper", -- 2108
		"registry_song_paper", -- 2108
		midX, -- 2108
		midY, -- 2108
		cardW, -- 2108
		cardH, -- 2108
		{opacity = 0.98, layer = 1} -- 2108
	) then -- 2108
		uiDraw:drawRect( -- 2109
			Rect(cx, cy, cardW, cardH), -- 2109
			toColor(PALETTE.xuanPaper, 246), -- 2109
			1, -- 2109
			toColor(PALETTE.silkDim, 180) -- 2109
		) -- 2109
	end -- 2109
	fillRadialGlow( -- 2111
		uiGlow, -- 2111
		midX, -- 2111
		midY + 46, -- 2111
		240, -- 2111
		130, -- 2111
		Color(235, 224, 202, 14), -- 2111
		Color(235, 224, 202, 0), -- 2111
		14 -- 2111
	) -- 2111
	local padX = 46 -- 2114
	local padY = 36 -- 2115
	local inX = cx + padX -- 2116
	local inY = cy + padY -- 2117
	local inW = cardW - padX * 2 -- 2118
	local inH = cardH - padY * 2 -- 2119
	local redSilk = toColor(PALETTE.rouge, 118) -- 2120
	local redSilkFaint = toColor(PALETTE.rouge, 64) -- 2121
	uiInkDraw:drawRect( -- 2123
		Rect(inX, inY, inW, inH), -- 2123
		Color(0, 0, 0, 0), -- 2123
		0.9, -- 2123
		redSilk -- 2123
	) -- 2123
	uiInkDraw:drawRect( -- 2124
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 2124
		Color(0, 0, 0, 0), -- 2124
		0.55, -- 2124
		redSilkFaint -- 2124
	) -- 2124
	local headY = inY + inH - 28 -- 2127
	texts:put( -- 2128
		"md", -- 2128
		"北塔入塔登记簿 · 末页", -- 2128
		inX + 20, -- 2128
		headY, -- 2128
		toColor(PALETTE.xuanInk), -- 2128
		0, -- 2128
		0.5, -- 2128
		"Left", -- 2128
		2.4, -- 2128
		0.94, -- 2128
		0 -- 2128
	) -- 2128
	texts:put( -- 2129
		"xs", -- 2129
		"守望行记", -- 2129
		inX + inW - 20, -- 2129
		headY, -- 2129
		toColor(PALETTE.xuanInkSub), -- 2129
		1, -- 2129
		0.5, -- 2129
		"Right", -- 2129
		2, -- 2129
		0.78, -- 2129
		0 -- 2129
	) -- 2129
	uiInkDraw:drawSegment( -- 2130
		Vec2(inX + 14, headY - 22), -- 2130
		Vec2(inX + inW - 14, headY - 22), -- 2130
		0.85, -- 2130
		redSilk -- 2130
	) -- 2130
	local reunion = #p.endingLines >= 2 and p.endingLines[2] ~= "" or p.storyRoute == "soldier" -- 2133
	local row1Y = headY - 56 -- 2134
	texts:put( -- 2135
		"sm", -- 2135
		"肆拾壹   小满 · 持宁村所铜腰牌与手书 · 已入塔", -- 2135
		inX + 20, -- 2135
		row1Y, -- 2135
		toColor(PALETTE.xuanInk), -- 2135
		0, -- 2135
		0.5, -- 2135
		"Left", -- 2135
		0.8, -- 2135
		0.94, -- 2135
		0 -- 2135
	) -- 2135
	texts:put( -- 2136
		"xs", -- 2137
		reunion and "附注：兄妹并肩抵塔；怀铜腰牌、手书一纸。" or (("附注：" .. NEEDLE_NOTE_LINES[1]) .. " —— ") .. NEEDLE_NOTE_LINES[2], -- 2138
		inX + 20, -- 2139
		row1Y - 28, -- 2140
		toColor(PALETTE.xuanInkSub), -- 2141
		0, -- 2142
		0.5, -- 2143
		"Left", -- 2144
		0.6, -- 2145
		0.88, -- 2146
		0 -- 2147
	) -- 2147
	uiInkDraw:drawSegment( -- 2149
		Vec2(inX + 16, row1Y - 48), -- 2149
		Vec2(inX + inW - 16, row1Y - 48), -- 2149
		0.65, -- 2149
		redSilkFaint -- 2149
	) -- 2149
	local blankY = row1Y - 80 -- 2152
	local pulse = 0.66 + 0.34 * math.sin(self.time * 2.2) -- 2153
	if reunion then -- 2154
		texts:put( -- 2155
			"sm", -- 2155
			"肆拾贰   周戍 · 兄妹同行 · 已入塔", -- 2155
			inX + 20, -- 2155
			blankY, -- 2155
			toColor(PALETTE.xuanInk), -- 2155
			0, -- 2155
			0.5, -- 2155
			"Left", -- 2155
			0.8, -- 2155
			0.94, -- 2155
			0 -- 2155
		) -- 2155
		texts:put( -- 2156
			"xs", -- 2156
			"附注：门内断后脱身，同抵北塔值夜室。", -- 2156
			inX + 20, -- 2156
			blankY - 26, -- 2156
			toColor(PALETTE.xuanInkSub), -- 2156
			0, -- 2156
			0.5, -- 2156
			"Left", -- 2156
			0.6, -- 2156
			0.86, -- 2156
			0 -- 2156
		) -- 2156
	else -- 2156
		texts:put( -- 2158
			"sm", -- 2158
			"肆拾贰", -- 2158
			inX + 20, -- 2158
			blankY, -- 2158
			toColor(PALETTE.rouge), -- 2158
			0, -- 2158
			0.5, -- 2158
			"Left", -- 2158
			1, -- 2158
			0.92, -- 2158
			0 -- 2158
		) -- 2158
		uiInkDraw:drawSegment( -- 2159
			Vec2(inX + 94, blankY - 7), -- 2159
			Vec2(inX + inW - 116, blankY - 7), -- 2159
			0.95, -- 2159
			toColor(PALETTE.xuanInkSub, 155 * pulse) -- 2159
		) -- 2159
		texts:put( -- 2160
			"xs", -- 2160
			"（空行留待）", -- 2160
			inX + inW - 104, -- 2160
			blankY, -- 2160
			toColor(PALETTE.xuanInkSub), -- 2160
			0, -- 2160
			0.5, -- 2160
			"Left", -- 2160
			1, -- 2160
			0.82 * pulse, -- 2160
			0 -- 2160
		) -- 2160
	end -- 2160
	if p.phase == "tower-end" then -- 2164
		local signY = inY + 46 -- 2165
		texts:put( -- 2166
			"banner", -- 2166
			"向西守望", -- 2166
			midX - 18, -- 2166
			signY, -- 2166
			toColor(PALETTE.xuanInk), -- 2166
			0.5, -- 2166
			0.5, -- 2166
			"Center", -- 2166
			6.5, -- 2166
			0.92, -- 2166
			0 -- 2166
		) -- 2166
		drawLoneSeal( -- 2167
			uiInkDraw, -- 2167
			art, -- 2167
			texts, -- 2167
			"reg_lone_seal", -- 2167
			midX + 86, -- 2167
			signY, -- 2167
			22, -- 2167
			42, -- 2167
			"守", -- 2167
			"望", -- 2167
			PALETTE.sealRed, -- 2167
			PALETTE.sealText, -- 2167
			0.92, -- 2167
			4 -- 2167
		) -- 2167
		drawSilkVeil( -- 2169
			uiDraw, -- 2169
			art, -- 2169
			"reg_hint_veil", -- 2169
			midX, -- 2169
			cy - 28, -- 2169
			390, -- 2169
			32, -- 2169
			PALETTE.inkWash, -- 2169
			0.72, -- 2169
			0 -- 2169
		) -- 2169
		local rawEndHint = assistHintsEnabled and (inputMode == "kbm" and "按 E / 左键继续     ·     Esc 暂歇" or "按 E 再次启程     ·     Esc 暂歇") or "Esc 暂歇" -- 2170
		local endHint = getActiveTarget():adaptHintSentence(rawEndHint, inputMode, gamepadLayout) -- 2173
		texts:put( -- 2174
			"xs", -- 2174
			endHint, -- 2174
			midX, -- 2174
			cy - 28, -- 2174
			toColor(PALETTE.textMid), -- 2174
			0.5, -- 2174
			0.5, -- 2174
			"Center", -- 2174
			1.6, -- 2174
			0.92, -- 2174
			0.08 -- 2174
		) -- 2174
	end -- 2174
end -- 2081
function NarrativeRenderer.prototype.drawAreaBanner(self, uiDraw, uiInkDraw, art, texts, roomKey, w, h, safe) -- 2178
	if safe == nil then -- 2186
		safe = ZERO_SAFE_INSETS -- 2186
	end -- 2186
	local theme = themeOf(roomKey) -- 2188
	local t = self.bannerT / math.max(0.1, self.bannerMax) -- 2189
	local alpha = 1 -- 2190
	if t > 0.82 then -- 2191
		alpha = (1 - t) / 0.18 -- 2192
	elseif t < 0.3 then -- 2193
		alpha = t / 0.3 -- 2194
	end -- 2194
	alpha = math.max( -- 2196
		0, -- 2196
		math.min(1, alpha) -- 2196
	) -- 2196
	if alpha <= 0.02 then -- 2197
		return -- 2198
	end -- 2198
	local titleStr = self.customWatermarkTitle ~= "" and self.customWatermarkTitle or theme.titleZh -- 2201
	local subStr = self.customWatermarkSub ~= "" and self.customWatermarkSub or (theme.actCode .. " · ") .. theme.volumeTagZh -- 2202
	local rx = w - 26 - safe.right -- 2203
	local ty = h - 114 - safe.top -- 2204
	local tw = math.max( -- 2205
		visualTextWidth(titleStr, 20), -- 2205
		visualTextWidth(subStr, 14) -- 2205
	) + 34 -- 2205
	local cx = rx - tw * 0.5 + 8 -- 2206
	drawSilkVeil( -- 2208
		uiDraw, -- 2208
		art, -- 2208
		"banner_veil", -- 2208
		cx, -- 2208
		ty - 8, -- 2208
		tw + 16, -- 2208
		48, -- 2208
		PALETTE.inkWash, -- 2208
		0.62 * alpha, -- 2208
		-1 -- 2208
	) -- 2208
	drawHairline( -- 2209
		uiInkDraw, -- 2209
		art, -- 2209
		"banner_line", -- 2209
		cx, -- 2209
		ty - 10, -- 2209
		tw - 12, -- 2209
		PALETTE.silkDim, -- 2209
		0.52 * alpha, -- 2209
		false, -- 2209
		2 -- 2209
	) -- 2209
	local dotCol = (roomKey == "gate" or (string.find(titleStr, "北城门", nil, true) or 0) - 1 >= 0) and PALETTE.rouge or PALETTE.silkLine -- 2210
	drawBlossomDot( -- 2211
		uiInkDraw, -- 2211
		art, -- 2211
		"banner_mid_dot", -- 2211
		rx - tw + 22, -- 2211
		ty + 2, -- 2211
		7, -- 2211
		dotCol, -- 2211
		0.84 * alpha, -- 2211
		4 -- 2211
	) -- 2211
	texts:put( -- 2212
		"sm", -- 2212
		titleStr, -- 2212
		rx, -- 2212
		ty + 2, -- 2212
		toColor(PALETTE.textBright), -- 2212
		1, -- 2212
		0.5, -- 2212
		"Right", -- 2212
		1.4, -- 2212
		0.92 * alpha, -- 2212
		0.08 -- 2212
	) -- 2212
	texts:put( -- 2213
		"xs", -- 2213
		subStr, -- 2213
		rx, -- 2213
		ty - 20, -- 2213
		toColor(PALETTE.textMid), -- 2213
		1, -- 2213
		0.5, -- 2213
		"Right", -- 2213
		1.2, -- 2213
		0.78 * alpha, -- 2213
		0.06 -- 2213
	) -- 2213
end -- 2178
return ____exports -- 2178
