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
	if titleZh == "" or titleZh == self.customWatermarkTitle then -- 347
		return -- 349
	end -- 349
	self.customWatermarkTitle = titleZh -- 351
	self.customWatermarkSub = subZh -- 352
	self.bannerT = 2.4 -- 353
	self.bannerMax = 2.4 -- 354
end -- 347
function NarrativeRenderer.prototype.isCombatHot(self, p) -- 357
	if self.recentShotT > 0 then -- 357
		return true -- 359
	end -- 359
	local i = 0 -- 361
	do -- 361
		i = 0 -- 362
		while i < #p.enemies do -- 362
			local e = p.enemies[i + 1] -- 363
			if e.alive and (e.warnT > 0 or e.swingT ~= nil and e.swingT > 0) then -- 363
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
	if canCarry and self.activeLine ~= nil then -- 383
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
	if line ~= nil then -- 425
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
	if self.triggeredBeats[beatKey] then -- 455
		return false -- 457
	end -- 457
	self.triggeredBeats[beatKey] = true -- 459
	if replaceCurrent or self.isCarryOverLine then -- 459
		self:setActiveLine(nil) -- 461
		self.queuedLines = {} -- 462
	end -- 462
	local i = 0 -- 464
	do -- 464
		i = 0 -- 465
		while i < #lineIds do -- 465
			local d = dialogueById(lineIds[i + 1]) -- 466
			if d ~= nil then -- 466
				if self.activeLine == nil then -- 466
					self:setActiveLine(d) -- 469
				else -- 469
					local ____self_queuedLines_0 = self.queuedLines -- 469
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
	if txt ~= nil and txt ~= "" then -- 479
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
	if events ~= nil then -- 489
		if events.knockPulse then -- 489
			self:showMuteCaption("knockTwo", 1.8) -- 494
		end -- 494
		if events.cartJustDocked then -- 494
			self:showMuteCaption("cartDock", 2) -- 497
		end -- 497
		if events.bottleLanded then -- 497
			local isBasin = (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 -- 500
			self:showMuteCaption(isBasin and "basinRing" or "brickClink", 2) -- 501
		end -- 501
		local ei = 0 -- 503
		do -- 503
			ei = 0 -- 504
			while ei < #events.rawEvents do -- 504
				local ev = events.rawEvents[ei + 1] -- 505
				if ev.name == "storyBeat" and ev.data.beat == "tower_door" then -- 505
					self:showMuteCaption("knockReply", 2) -- 507
				end -- 507
				ei = ei + 1 -- 504
			end -- 504
		end -- 504
	end -- 504
	if p.flash ~= "" and p.flash ~= self.lastFlashSeen then -- 504
		self.lastFlashSeen = p.flash -- 512
		if (string.find(p.flash, "枯枝", nil, true) or 0) - 1 >= 0 then -- 512
			self:showMuteCaption("twigSnap", 1.8) -- 514
		elseif (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 then -- 514
			self:showMuteCaption("basinRing", 1.8) -- 516
		elseif (string.find(p.flash, "砖", nil, true) or 0) - 1 >= 0 and key == "village" then -- 516
			self:showMuteCaption("brickClink", 1.8) -- 518
		end -- 518
	end -- 518
	local calmingNow = p.escort.state == "calming" -- 523
	if calmingNow and not self.lastEscortCalming then -- 523
		self:showMuteCaption("knockTwo", 2) -- 525
		self.triggeredBeats.calming_d04 = false -- 526
		self:triggerOnce("calming_d04", {"D04"}, true) -- 527
	end -- 527
	self.lastEscortCalming = calmingNow -- 529
	if key == "city_night" then -- 529
		if (string.find(p.phase, "prologue-", nil, true) or 0) - 1 == 0 then -- 529
			if p.phase == "prologue-wake" then -- 529
				if p.introTick < 120 then -- 529
					self:triggerOnce("p0_wake_father", {"D30"}, true) -- 535
				else -- 535
					self:triggerOnce("p0_wake_mother", {"D31"}, true) -- 536
				end -- 536
			elseif p.phase == "prologue-shadow" then -- 536
				if p.introTick < 90 then -- 536
					self:triggerOnce("p0_shadow_call", {"D32"}, true) -- 538
				else -- 538
					self:triggerOnce("p0_shadow_raider", {"D33"}, true) -- 539
				end -- 539
			elseif p.phase == "prologue-escape" then -- 539
				self:triggerOnce("p0_shadow_raider", {"D33"}) -- 541
				self:triggerOnce("p0_escape_cry", {"D34"}) -- 542
			elseif p.phase == "prologue-hide" then -- 542
				self.queuedLines = {} -- 544
				if self.activeLine ~= nil and self.activeLine.id ~= "D34" then -- 544
					self:setActiveLine(nil) -- 546
				elseif self.activeLine ~= nil and self.activeLineT > 0.65 then -- 546
					self.activeLineT = 0.65 -- 548
				end -- 548
			elseif p.phase == "prologue-wait" then -- 548
				self:triggerOnce("p1_call", {"D35", "D36"}, true) -- 551
			elseif p.phase == "prologue-give" then -- 551
				self:triggerOnce("p2_give", {"D01"}, true) -- 553
			elseif p.phase == "prologue-follow" then -- 553
				if interactPressed and px <= ox + 175 and math.abs(p.player.y) < 20 then -- 553
					self:triggerOnce("opt_pinwheel", {"OPT_PINWHEEL"}, true) -- 556
				end -- 556
			end -- 556
			return -- 559
		end -- 559
		if p.phase == "city-explore" then -- 559
			if px >= 660 and px < 940 then -- 559
				self:showZoneWatermark("周家后院 · 院门", "第壹幕 · 出院入市") -- 563
				self:triggerOnce("cn_out_yard", {"CITY_OUT_01"}) -- 564
				if interactPressed and px >= 700 and px <= 800 and math.abs(p.player.y) < 20 then -- 564
					self:triggerOnce("p3_well", {"D21", "D22"}, true) -- 566
				end -- 566
			elseif px >= 940 and px < 2740 then -- 566
				self:showZoneWatermark("城西集市 · 布行", "第壹幕 · 避战穿城") -- 569
				if px >= 1180 and px < 1460 then -- 569
					self:triggerOnce("cn_s1_standoff", {"D23", "D24"}) -- 571
				end -- 571
				local boardOpen = false -- 573
				local bi = 0 -- 574
				do -- 574
					bi = 0 -- 575
					while bi < #p.boxes do -- 575
						if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then -- 575
							boardOpen = true -- 577
							break -- 578
						end -- 578
						bi = bi + 1 -- 575
					end -- 575
				end -- 575
				if not boardOpen and px >= 1780 and px <= 1980 then -- 575
					self:triggerOnce("cn_s2_hint", {"D05"}) -- 582
				end -- 582
				if boardOpen and not self.lastS2BoardOpen then -- 582
					self:showMuteCaption("boardDrop", 2) -- 585
					self:triggerOnce("cn_s2_drop", {"D42"}, true) -- 586
				end -- 586
				self.lastS2BoardOpen = boardOpen -- 588
				if px >= 2340 then -- 588
					self:triggerOnce("cn_s1_after", {"D40", "D41"}) -- 590
				end -- 590
				if boardOpen and interactPressed and px >= 1910 and px <= 2040 and math.abs(p.player.y) < 20 then -- 590
					self:triggerOnce("opt_shadowdisc", {"OPT_SHADOWDISC"}, true) -- 593
				end -- 593
				if interactPressed and px >= 2360 and px <= 2520 and math.abs(p.player.y) < 20 then -- 593
					self:triggerOnce("opt_needlebox", {"OPT_NEEDLEBOX"}, true) -- 596
				end -- 596
			elseif px >= 2740 and px < 3880 then -- 596
				self:showZoneWatermark("石牌楼 · 候检院", "第壹幕 · 潜入粮棚") -- 599
				if px >= 2960 and px < 3420 then -- 599
					self:triggerOnce("cn_c1_enter", {"C1A", "C1B"}) -- 601
				end -- 601
				local latchRaised = p.run.c1Latch == true -- 603
				if latchRaised and not self.lastC1LatchRaised then -- 603
					self:showMuteCaption("latchOpen", 2) -- 605
					self:triggerOnce("cn_c1_latch", {"C1C"}, true) -- 606
				end -- 606
				self.lastC1LatchRaised = latchRaised -- 608
			elseif px >= 3880 and px < 5340 then -- 608
				self:showZoneWatermark("军粮棚 · 暗道", "第壹幕 · 推车抬闩") -- 610
				if not p.cartDocked and px >= 4400 then -- 610
					self:triggerOnce("cn_c2_groove", {"D07", "D43"}) -- 612
				end -- 612
				if p.cartDocked and not self.lastCartDocked then -- 612
					self:showMuteCaption("latchOpen", 2) -- 615
					self:triggerOnce("cn_c2_docked", {"D08"}, true) -- 616
				end -- 616
				self.lastCartDocked = p.cartDocked -- 618
			else -- 618
				self:showZoneWatermark("北城门 · 死守突围", "第壹幕终 · 双线分岔") -- 620
			end -- 620
			return -- 622
		end -- 622
		if (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 622
			self:showZoneWatermark("北城门 · 死守突围", "第壹幕终 · 双线分岔") -- 625
			if p.phase == "gate-idle" then -- 625
				self.gateHoldCleared = false -- 627
				self:triggerOnce("g1_winch", {"D59", "D60"}) -- 628
			elseif p.phase == "gate-hold" then -- 628
				if not self.gateHoldCleared then -- 628
					self.gateHoldCleared = true -- 631
					self:setActiveLine(nil) -- 632
					self.queuedLines = {} -- 633
				end -- 633
				if p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp then -- 633
					self:triggerOnce("g2_wound", {"GATE_WOUND", "GATE_WOUND_XM", "GATE_WOUND_ZS"}, true) -- 636
				end -- 636
			elseif p.phase == "gate-send" then -- 636
				local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 639
				self:triggerOnce("g3_farewell", gateWounded and ({"D10", "GATE_SEND_CHILD_XM", "GATE_SEND_CHILD_ZS"}) or ({"D10", "D45"}), true) -- 640
			elseif p.phase == "gate-farewell" or p.phase == "gate-count" then -- 640
				if self.activeLine ~= nil then -- 640
					self:setActiveLine(nil) -- 647
					self.queuedLines = {} -- 648
				end -- 648
			elseif p.phase == "gate-wait" then -- 648
				self:triggerOnce("g4_reunion_call", {"D48", "D49"}, true) -- 651
			elseif p.phase == "gate-hand" then -- 651
				if self.activeLine ~= nil then -- 651
					self:setActiveLine(nil) -- 654
					self.queuedLines = {} -- 655
				end -- 655
			end -- 655
			return -- 658
		end -- 658
	end -- 658
	if key == "north_road" then -- 658
		if px < 1900 then -- 658
			self:showZoneWatermark("城外残坊 · 北山道", "第贰幕 · 背负突围") -- 664
			self:triggerOnce("nr_start", {"G06A", "G06B"}) -- 665
			if p.carryOn and not self.lastGatepathCarry then -- 665
				self:triggerOnce("nr_carry", {"G06C", "D51"}, true) -- 667
			end -- 667
			self.lastGatepathCarry = p.carryOn -- 669
		elseif px < 3500 then -- 669
			self:showZoneWatermark("山腰避风棚 · 改制工台", "第贰幕 · 歇脚备械") -- 671
			if px >= 2460 and px <= 2780 then -- 671
				self:triggerOnce("nr_bench_hint", {"E3A", "E3B"}) -- 673
			end -- 673
			if events ~= nil and events.benchCrafted then -- 673
				local lineId = p.run.story.craftedWeapon == "lantern_gun" and "E3C_LANTERN" or "E3C" -- 676
				self:triggerOnce("nr_bench_crafted", {lineId}, true) -- 677
			end -- 677
		else -- 677
			self:showZoneWatermark("危崖破晓 · 赴北塔", "第贰幕终 · 最后冲刺") -- 680
			if px >= 3800 and px <= 4300 then -- 680
				self:triggerOnce("nr_cliff", {"E4A", "E4B"}) -- 682
			elseif px >= 4800 then -- 682
				self:triggerOnce("nr_dawn", {"E5A", "E5B"}) -- 684
			end -- 684
		end -- 684
		return -- 687
	end -- 687
	if key == "prologue" then -- 687
		if p.phase == "prologue-wake" then -- 687
			if p.introTick < 120 then -- 687
				self:triggerOnce("p0_wake_father", {"D30"}, true) -- 693
			else -- 693
				self:triggerOnce("p0_wake_mother", {"D31"}, true) -- 695
			end -- 695
		elseif p.phase == "prologue-shadow" then -- 695
			if p.introTick < 90 then -- 695
				self:triggerOnce("p0_shadow_call", {"D32"}, true) -- 699
			else -- 699
				self:triggerOnce("p0_shadow_raider", {"D33"}, true) -- 701
			end -- 701
		elseif p.phase == "prologue-escape" then -- 701
			self:triggerOnce("p0_shadow_raider", {"D33"}) -- 704
			self:triggerOnce("p0_escape_cry", {"D34"}) -- 705
		elseif p.phase == "prologue-hide" then -- 705
			self.queuedLines = {} -- 708
			if self.activeLine ~= nil and self.activeLine.id ~= "D34" then -- 708
				self:setActiveLine(nil) -- 710
			elseif self.activeLine ~= nil and self.activeLineT > 0.65 then -- 710
				self.activeLineT = 0.65 -- 712
			end -- 712
		elseif p.phase == "prologue-wait" then -- 712
			self:triggerOnce("p1_call", {"D35", "D36"}, true) -- 715
		elseif p.phase == "prologue-give" then -- 715
			self:triggerOnce("p2_give", {"D01", "D02", "D03"}, true) -- 718
		elseif p.phase == "prologue-follow" then -- 718
			if interactPressed and px >= ox + 420 and px <= ox + 560 and math.abs(p.player.y) < 20 then -- 718
				self:triggerOnce("p3_well", {"D21", "D22"}, true) -- 722
			end -- 722
			if interactPressed and px <= ox + 175 and math.abs(p.player.y) < 20 then -- 722
				if self:triggerOnce("opt_pinwheel", {"OPT_PINWHEEL"}, true) then -- 722
					if audio ~= nil then -- 722
						audio:playDiscoveryCue( -- 727
							"opt_pinwheel", -- 727
							"assets/audio/discover/opt_pinwheel.wav", -- 727
							0.82, -- 727
							audio:panForWorldX(px) -- 727
						) -- 727
					end -- 727
				end -- 727
			end -- 727
		end -- 727
		return -- 731
	end -- 731
	if key == "s1-crossroad" then -- 731
		if px < ox + 260 then -- 731
			self:triggerOnce("s1_standoff", {"D23", "D24"}) -- 736
		elseif px >= ox + 380 and self.activeLine ~= nil and self.activeLine.id == "D23" then -- 736
			self:setActiveLine(nil) -- 739
			self.queuedLines = {} -- 740
		end -- 740
		if px >= ox + 920 then -- 740
			self:triggerOnce("s1_after_fight", {"D40", "D41"}) -- 743
		end -- 743
		return -- 745
	end -- 745
	if key == "s2-drygoods" then -- 745
		local boardOpen = false -- 749
		local bi = 0 -- 750
		do -- 750
			bi = 0 -- 751
			while bi < #p.boxes do -- 751
				if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then -- 751
					boardOpen = true -- 753
					break -- 754
				end -- 754
				bi = bi + 1 -- 751
			end -- 751
		end -- 751
		if not boardOpen and px >= ox + 290 and px <= ox + 520 then -- 751
			self:triggerOnce("s2_hint_board", {"D05"}) -- 758
		end -- 758
		if boardOpen and not self.lastS2BoardOpen then -- 758
			self:showMuteCaption("boardDrop", 2) -- 761
			self:triggerOnce("s2_board_drop", {"D42"}, true) -- 762
		end -- 762
		if boardOpen and interactPressed and px >= ox + 470 and px <= ox + 640 and math.abs(p.player.y) < 20 then -- 762
			if self:triggerOnce("opt_shadowdisc", {"OPT_SHADOWDISC"}, true) then -- 762
				if audio ~= nil then -- 762
					audio:playDiscoveryCue( -- 767
						"opt_shadowdisc", -- 767
						"assets/audio/discover/opt_shadowdisc.wav", -- 767
						0.82, -- 767
						audio:panForWorldX(px) -- 767
					) -- 767
				end -- 767
			end -- 767
		end -- 767
		if interactPressed and px >= ox + 1280 and px <= ox + 1440 and math.abs(p.player.y) < 20 then -- 767
			if self:triggerOnce("opt_needlebox", {"OPT_NEEDLEBOX"}, true) then -- 767
				if audio ~= nil then -- 767
					audio:playDiscoveryCue( -- 773
						"opt_needlebox", -- 773
						"assets/audio/discover/opt_needlebox.wav", -- 773
						0.84, -- 773
						audio:panForWorldX(px) -- 773
					) -- 773
				end -- 773
			end -- 773
		end -- 773
		self.lastS2BoardOpen = boardOpen -- 776
		return -- 777
	end -- 777
	if key == "s3-archway" then -- 777
		if px >= ox + 660 and p.partner.alive and math.abs(p.partner.x - px) <= 150 then -- 777
			self:triggerOnce("s3_rejoin", {"D06"}) -- 782
		end -- 782
		return -- 784
	end -- 784
	if key == "c1-yard" then -- 784
		if px >= ox + 220 and px <= ox + 640 then -- 784
			self:triggerOnce("c1_enter", {"C1A", "C1B"}) -- 789
		end -- 789
		local latchRaised = p.run.c1Latch == true -- 791
		if latchRaised and not self.lastC1LatchRaised then -- 791
			self:showMuteCaption("latchOpen", 2) -- 793
			self:triggerOnce("c1_latch", {"C1C"}, true) -- 794
		end -- 794
		self.lastC1LatchRaised = latchRaised -- 796
		return -- 797
	end -- 797
	if key == "c2-granary" then -- 797
		if not p.cartDocked and px >= ox + 260 then -- 797
			self:triggerOnce("c2_groove", {"D07", "D43"}) -- 802
		end -- 802
		if p.cartDocked and not self.lastCartDocked then -- 802
			self:showMuteCaption("latchOpen", 2) -- 805
			self:triggerOnce("c2_docked", {"D08"}, true) -- 806
		end -- 806
		self.lastCartDocked = p.cartDocked -- 808
		return -- 809
	end -- 809
	if key == "gate" then -- 809
		if p.phase == "gate-idle" then -- 809
			self.gateHoldCleared = false -- 814
			self:triggerOnce("g1_winch", {"D59", "D60"}) -- 816
		elseif p.phase == "gate-hold" then -- 816
			if not self.gateHoldCleared then -- 816
				self.gateHoldCleared = true -- 820
				self:setActiveLine(nil) -- 821
				self.queuedLines = {} -- 822
			end -- 822
			if p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp then -- 822
				self:triggerOnce("g2_wound", {"GATE_WOUND", "GATE_WOUND_XM", "GATE_WOUND_ZS"}, true) -- 825
			end -- 825
		elseif p.phase == "gate-send" then -- 825
			local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 829
			self:triggerOnce("g3_farewell", gateWounded and ({"D10", "GATE_SEND_CHILD_XM", "GATE_SEND_CHILD_ZS"}) or ({"D10", "D45"}), true) -- 830
		elseif p.phase == "gate-farewell" or p.phase == "gate-count" then -- 830
			if self.activeLine ~= nil then -- 830
				self:setActiveLine(nil) -- 838
				self.queuedLines = {} -- 839
			end -- 839
		elseif p.phase == "gate-wait" then -- 839
			self:triggerOnce("g4_reunion_call", {"D48", "D49"}, true) -- 842
		elseif p.phase == "gate-hand" then -- 842
			if self.activeLine ~= nil then -- 842
				self:setActiveLine(nil) -- 845
				self.queuedLines = {} -- 846
			end -- 846
		end -- 846
		return -- 849
	end -- 849
	if key == "gatepath" then -- 849
		self:triggerOnce("g06_north", {"G06A", "G06B"}) -- 853
		local carryingNow = p.phase == "gatepath-carry" or p.carryOn -- 854
		if carryingNow and not self.lastGatepathCarry then -- 854
			self:triggerOnce("g06_carry", {"G06C", "D51", "D52"}, true) -- 856
		end -- 856
		self.lastGatepathCarry = carryingNow -- 858
		return -- 859
	end -- 859
	if key == "escort1" then -- 859
		if px >= ox + 170 and px <= ox + 460 then -- 859
			self:triggerOnce("e1_start", {"E1A", "E1B"}) -- 865
		end -- 865
		return -- 867
	end -- 867
	if key == "escort2" then -- 867
		if px >= ox + 220 and px <= ox + 520 then -- 867
			self:triggerOnce("e2_granary", {"E2A", "E2B"}) -- 872
		end -- 872
		return -- 874
	end -- 874
	if key == "escort3" then -- 874
		if px >= ox + 440 and px <= ox + 710 then -- 874
			self:triggerOnce("e3_bench_rest", {"E3A", "E3B"}) -- 879
		end -- 879
		if events ~= nil and events.benchCrafted then -- 879
			local lineId = p.run.story.craftedWeapon == "lantern_gun" and "E3C_LANTERN" or "E3C" -- 882
			self:triggerOnce("e3_bench_crafted", {lineId}, true) -- 883
		end -- 883
		return -- 885
	end -- 885
	if key == "escort4" then -- 885
		if px >= ox + 190 and px <= ox + 460 then -- 885
			self:triggerOnce("e4_cliff", {"E4A", "E4B"}) -- 890
		end -- 890
		return -- 892
	end -- 892
	if key == "escort5" then -- 892
		if px >= ox + 180 and px <= ox + 420 then -- 892
			self:triggerOnce("e5_dawn", {"E5A", "E5B"}) -- 897
		end -- 897
		return -- 899
	end -- 899
	if key == "outside" then -- 899
		if not p.cartDocked and px >= ox + 170 and px <= ox + 280 then -- 899
			self:triggerOnce("o1_gate_silent", {"O1_GATE_SILENT"}) -- 905
		end -- 905
		local redClothBeat = events ~= nil and __TS__ArraySome( -- 907
			events.storyBeats, -- 907
			function(____, b) return b.beat == "red_cart_memory" end -- 907
		) -- 907
		if redClothBeat then -- 907
			self:triggerOnce("o2_red_cloth", {"O2_RED_CLOTH"}, true) -- 909
		end -- 909
		if px >= ox + 760 and px <= ox + 1020 then -- 909
			self:triggerOnce("o3_salt_wind", {"O3_WIND"}) -- 912
		end -- 912
		if interactPressed and px >= ox + 830 and px <= ox + 950 and math.abs(p.player.y) < 20 then -- 912
			if self:triggerOnce("opt_shell", {"OPT_SHELL"}, true) then -- 912
				if audio ~= nil then -- 912
					audio:playDiscoveryCue( -- 916
						"opt_shell", -- 916
						"assets/audio/discover/opt_shell_chime.wav", -- 916
						0.86, -- 916
						audio:panForWorldX(px) -- 916
					) -- 916
				end -- 916
			end -- 916
		end -- 916
		return -- 919
	end -- 919
	if key == "village" then -- 919
		if not p.passed and px >= ox + 170 and px <= ox + 420 then -- 919
			self:triggerOnce("v1_scav_motives", {"V1_SCAV"}) -- 925
		end -- 925
		if not p.passed and p.player.crouch and px >= ox + 296 and px <= ox + 420 then -- 925
			if not self.triggeredBeats.v2_undertable_fear then -- 925
				self:showMuteCaption("knockTwo", 1.8) -- 930
			end -- 930
			self:triggerOnce("v2_undertable_fear", {"V2_UNDERTABLE"}) -- 932
		end -- 932
		if p.passed and px >= ox + 550 and px <= ox + 690 then -- 932
			self:triggerOnce("v3_grate_ask", {"D27", "D28", "D29", "V3_DENIAL"}, true) -- 936
		end -- 936
		return -- 938
	end -- 938
	if key == "forest" then -- 938
		if px >= ox + 680 and px <= ox + 1080 then -- 938
			self:triggerOnce("f2_forest_lonely", {"F2_LONELY"}) -- 944
		end -- 944
		local waterBeat = events ~= nil and __TS__ArraySome( -- 947
			events.storyBeats, -- 947
			function(____, b) return b.beat == "water_lantern" end -- 947
		) -- 947
		if waterBeat or px >= ox + 1190 then -- 947
			self:triggerOnce("f4_creek_lamp", {"F4_CREEK"}) -- 949
		end -- 949
		if interactPressed and px >= ox + 300 and px <= ox + 400 and p.player.crouch then -- 949
			if self:triggerOnce("opt_hollow", {"OPT_HOLLOW"}, true) then -- 949
				if audio ~= nil then -- 949
					audio:playDiscoveryCue( -- 953
						"opt_hollow", -- 953
						"assets/audio/discover/opt_hollow_leaves.wav", -- 953
						0.82, -- 953
						audio:panForWorldX(px) -- 953
					) -- 953
				end -- 953
			end -- 953
		end -- 953
		return -- 956
	end -- 956
	if key == "tower" then -- 956
		if p.phase == "tower-wait" and interactPressed and px >= ox + 300 and px <= ox + 385 then -- 956
			if self:triggerOnce("opt_lantern", {"OPT_LANTERN"}, true) then -- 956
				if audio ~= nil then -- 956
					audio:playDiscoveryCue( -- 963
						"opt_lantern", -- 963
						"assets/audio/discover/opt_lantern_steady.wav", -- 963
						0.84, -- 963
						audio:panForWorldX(px) -- 963
					) -- 963
				end -- 963
			end -- 963
		elseif p.phase == "tower-enter" then -- 963
			self:triggerOnce("t2_knock", {"D14", "D15"}, true) -- 967
		elseif p.phase == "tower-desk" then -- 967
			if p.storyRoute == "soldier" then -- 967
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
		elseif p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 then -- 973
			self:triggerOnce("t3_reunion_end", {"D55", "D56", "D65"}, true) -- 977
		end -- 977
	end -- 977
end -- 486
function NarrativeRenderer.prototype.speakerWorldX(self, p, line) -- 982
	local sp = speakerIdOf(line) -- 983
	if sp == "zhoushu" then -- 983
		if not p.childMode then -- 983
			return p.player.x -- 985
		end -- 985
		return p.partner.alive and p.partner.x or nil -- 986
	end -- 986
	if sp == "xiaoman" then -- 986
		if p.childMode then -- 986
			return p.player.x -- 989
		end -- 989
		if p.carryOn then -- 989
			return p.player.x -- 990
		end -- 990
		return p.partner.alive and p.partner.x or p.player.x -- 991
	end -- 991
	if sp == "raider" then -- 991
		local bestX -- 994
		local bestDist = 1000000000 -- 995
		local i = 0 -- 996
		do -- 996
			i = 0 -- 997
			while i < #p.enemies do -- 997
				local e = p.enemies[i + 1] -- 998
				if e.alive then -- 998
					local d = math.abs(e.x - p.player.x) -- 1000
					if d < bestDist then -- 1000
						bestDist = d -- 1002
						bestX = e.x -- 1003
					end -- 1003
				end -- 1003
				i = i + 1 -- 997
			end -- 997
		end -- 997
		return bestX -- 1007
	end -- 1007
	if sp == "scavenger" then -- 1007
		return p.scavX > 0 and p.scavX or p.ox + 520 -- 1010
	end -- 1010
	if sp == "guard" then -- 1010
		return p.ox + 600 -- 1013
	end -- 1013
	return nil -- 1015
end -- 982
function NarrativeRenderer.prototype.update(self, dt, p, events, interactPressed, audio) -- 1018
	if interactPressed == nil then -- 1018
		interactPressed = false -- 1018
	end -- 1018
	self.time = self.time + dt -- 1019
	if self.lastRoomKey ~= p.room.key then -- 1019
		self:onEnterRoom(p.room.key) -- 1021
	end -- 1021
	if self.muteCaptionT > 0 then -- 1021
		self.muteCaptionT = math.max(0, self.muteCaptionT - dt) -- 1024
	end -- 1024
	if events ~= nil and (events.shotFired or events.playerHit) then -- 1024
		self.recentShotT = 1.6 -- 1027
	elseif self.recentShotT > 0 then -- 1027
		self.recentShotT = math.max(0, self.recentShotT - dt) -- 1029
	end -- 1029
	if p:isStoryDialogActive() then -- 1029
		local curId = p:getCurrentStoryDialogId() -- 1034
		local d = dialogueById(curId) -- 1035
		self.storyDialogLine = d -- 1036
		local cueTag = (((p.storyDialogKey .. "#") .. tostring(p.storyDialogIdx)) .. ":") .. curId -- 1037
		if audio ~= nil and cueTag ~= self.lastStoryDialogCueKey then -- 1037
			self.lastStoryDialogCueKey = cueTag -- 1039
			if d ~= nil and d.voiced ~= true then -- 1039
				audio:playDialogueCue( -- 1041
					speakerIdOf(d), -- 1041
					self:speakerWorldX(p, d), -- 1041
					d.urgent == true -- 1041
				) -- 1041
			end -- 1041
		end -- 1041
		local target = 0.65 -- 1044
		self.letterbox = self.letterbox + (target - self.letterbox) * math.min(1, dt * 5) -- 1045
		if self.bannerT > 0 then -- 1045
			self.bannerT = math.max(0, self.bannerT - dt) -- 1047
		end -- 1047
		if self.wipeT > 0 then -- 1047
			self.wipeT = math.max(0, self.wipeT - dt * 2.4) -- 1050
		end -- 1050
		return -- 1052
	end -- 1052
	self.lastStoryDialogCueKey = "" -- 1054
	self.storyDialogLine = nil -- 1055
	local hadActiveLine = self.activeLine ~= nil -- 1057
	if self.activeLine ~= nil then -- 1057
		local holdBark = dialogueTierOf(self.activeLine) == "bark" and self.activeLine.urgent ~= true and self:isCombatHot(p) -- 1059
		if not holdBark then -- 1059
			self.activeLineElapsed = self.activeLineElapsed + dt -- 1063
			self.activeLineT = self.activeLineT - dt -- 1064
			if self.activeLineT <= 0 then -- 1064
				local next = table.remove(self.queuedLines, 1) -- 1066
				self:setActiveLine(next) -- 1067
			end -- 1067
		end -- 1067
	end -- 1067
	self:stepScriptedBeats(p, events, interactPressed, audio) -- 1071
	if p.room.key == "tower" and p.phase == "tower-desk" and not p.towerHanded then -- 1071
		local deskTalkStarted = self.triggeredBeats.t3_child_talk == true or self.triggeredBeats.t3_soldier_talk == true -- 1075
		if deskTalkStarted and hadActiveLine and self.activeLine == nil and #self.queuedLines == 0 and not self.towerDeskTalkFinished then -- 1075
			self.towerDeskTalkFinished = true -- 1077
			self.guideChangeT = 0.45 -- 1078
		end -- 1078
	else -- 1078
		self.towerDeskTalkFinished = false -- 1081
	end -- 1081
	if audio ~= nil and self.activeLine ~= nil and self.activeLineSeq ~= self.lastCuedSeq then -- 1081
		self.lastCuedSeq = self.activeLineSeq -- 1086
		if self.activeLine.voiced ~= true then -- 1086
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
	if p.room.key == "tower" and p.phase ~= "tower-wait" then -- 1104
		self.bannerT = 0 -- 1108
	end -- 1108
	if p.room.key == "prologue" or p.room.key == "city_night" then -- 1108
		if self.lastProloguePhase == "prologue-give" and p.phase == "prologue-follow" then -- 1108
			self.notePeekT = 2.8 -- 1113
		end -- 1113
		self.lastProloguePhase = p.phase -- 1115
	end -- 1115
	if self.notePeekT > 0 then -- 1115
		self.notePeekT = math.max(0, self.notePeekT - dt) -- 1118
	end -- 1118
	if self.bannerT > 0 then -- 1118
		self.bannerT = math.max(0, self.bannerT - dt) -- 1121
	end -- 1121
	if self.wipeT > 0 then -- 1121
		self.wipeT = math.max(0, self.wipeT - dt * 2.4) -- 1124
	end -- 1124
	if self.guideChangeT > 0 then -- 1124
		self.guideChangeT = math.max(0, self.guideChangeT - dt) -- 1127
	end -- 1127
	if self.roleSwitchT > 0 then -- 1127
		self.roleSwitchT = math.max(0, self.roleSwitchT - dt) -- 1130
	end -- 1130
end -- 1018
function NarrativeRenderer.prototype.drawPortraitBandGuidance(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, hasRouteTrackTop, precomputedGuide) -- 1138
	if hasRouteTrackTop == nil then -- 1138
		hasRouteTrackTop = false -- 1151
	end -- 1151
	if p.paused or p.craftBench.active or p.reloadOpen and p.room.key ~= "tutorial" then -- 1151
		return -- 1155
	end -- 1155
	local bandCy = math.max(112, h * 0.44) -- 1158
	self:drawGuidanceStrip( -- 1159
		uiDraw, -- 1160
		uiInkDraw, -- 1161
		uiGlow, -- 1162
		art, -- 1163
		texts, -- 1164
		p, -- 1165
		w, -- 1166
		h, -- 1167
		assistHintsEnabled, -- 1168
		inputMode, -- 1169
		gamepadLayout, -- 1170
		safe, -- 1171
		hasRouteTrackTop, -- 1172
		precomputedGuide, -- 1173
		true, -- 1174
		bandCy, -- 1175
		w - 64 - safe.left - safe.right -- 1176
	) -- 1176
end -- 1138
function NarrativeRenderer.prototype.drawPortraitBandDialogue(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe) -- 1184
	if p.paused then -- 1184
		return -- 1198
	end -- 1198
	if p:isStoryDialogActive() then -- 1198
		self:drawInteractiveStoryDialog( -- 1201
			uiDraw, -- 1201
			uiInkDraw, -- 1201
			uiGlow, -- 1201
			art, -- 1201
			texts, -- 1201
			p, -- 1201
			w, -- 1201
			h, -- 1201
			inputMode, -- 1201
			gamepadLayout, -- 1201
			safe, -- 1201
			math.max(50, h * 0.18) -- 1201
		) -- 1201
		return -- 1202
	end -- 1202
	if self.activeLine == nil then -- 1202
		return -- 1205
	end -- 1205
	local sp = speakerIdOf(self.activeLine) -- 1207
	local tier = dialogueTierOf(self.activeLine) -- 1208
	if tier == "bark" and self.activeLine.urgent ~= true and self:isCombatHot(p) then -- 1208
		return -- 1210
	end -- 1210
	local cx = w * 0.5 -- 1212
	local cy = math.max( -- 1213
		44, -- 1213
		math.min(70, h * 0.16) -- 1213
	) -- 1213
	____exports.drawCinematicDialoguePanel( -- 1214
		uiDraw, -- 1214
		uiInkDraw, -- 1214
		uiGlow, -- 1214
		art, -- 1214
		texts, -- 1214
		{ -- 1214
			speaker = sp, -- 1215
			who = self.activeLine.who, -- 1216
			text = self.activeLine.text, -- 1217
			alpha = 0.98, -- 1218
			elapsed = self.activeLineElapsed, -- 1219
			cx = cx, -- 1220
			cy = cy, -- 1221
			maxW = w - 56 - safe.left - safe.right, -- 1222
			slotPrefix = "band_dlg", -- 1223
			pulsePhase = self.time -- 1224
		} -- 1224
	) -- 1224
end -- 1184
function NarrativeRenderer.prototype.draw(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, cam, uiScale, worldPromptActive, in3D, hasRouteTrackTop, precomputedGuide, skipDialogForBand) -- 1228
	if assistHintsEnabled == nil then -- 1228
		assistHintsEnabled = true -- 1237
	end -- 1237
	if inputMode == nil then -- 1237
		inputMode = "kbm" -- 1238
	end -- 1238
	if gamepadLayout == nil then -- 1238
		gamepadLayout = "xbox" -- 1239
	end -- 1239
	if safe == nil then -- 1239
		safe = ZERO_SAFE_INSETS -- 1240
	end -- 1240
	if uiScale == nil then -- 1240
		uiScale = 1 -- 1242
	end -- 1242
	if worldPromptActive == nil then -- 1242
		worldPromptActive = false -- 1243
	end -- 1243
	if in3D == nil then -- 1243
		in3D = false -- 1244
	end -- 1244
	if hasRouteTrackTop == nil then -- 1244
		hasRouteTrackTop = false -- 1245
	end -- 1245
	if skipDialogForBand == nil then -- 1245
		skipDialogForBand = false -- 1248
	end -- 1248
	if self.letterbox > 0.01 then -- 1248
		local barH = math.floor(70 * self.letterbox + 0.5) -- 1252
		uiDraw:drawRect( -- 1253
			Rect(0, h - barH, w, barH), -- 1253
			Color(8, 10, 16, 242) -- 1253
		) -- 1253
		uiDraw:drawRect( -- 1254
			Rect(0, 0, w, barH), -- 1254
			Color(8, 10, 16, 242) -- 1254
		) -- 1254
		uiInkDraw:drawSegment( -- 1255
			Vec2(0, h - barH), -- 1255
			Vec2(w, h - barH), -- 1255
			0.7, -- 1255
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 1255
		) -- 1255
		uiInkDraw:drawSegment( -- 1256
			Vec2(0, barH), -- 1256
			Vec2(w, barH), -- 1256
			0.7, -- 1256
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 1256
		) -- 1256
	end -- 1256
	if not in3D and (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-count" then -- 1256
		self:drawGateCountOverlay( -- 1261
			uiDraw, -- 1261
			uiInkDraw, -- 1261
			art, -- 1261
			texts, -- 1261
			p, -- 1261
			w, -- 1261
			h -- 1261
		) -- 1261
	end -- 1261
	local showRegistry = not in3D and p.room.key == "tower" and (p.phase == "tower-end" or p.phase == "tower-given" and p.phaseTick >= 120) -- 1265
	if showRegistry then -- 1265
		self:drawTowerRegistryCard( -- 1267
			uiDraw, -- 1267
			uiInkDraw, -- 1267
			uiGlow, -- 1267
			art, -- 1267
			texts, -- 1267
			p, -- 1267
			w, -- 1267
			h, -- 1267
			assistHintsEnabled, -- 1267
			inputMode, -- 1267
			gamepadLayout -- 1267
		) -- 1267
	end -- 1267
	if not p.paused and not showRegistry then -- 1267
		if p:isStoryDialogActive() then -- 1267
			if not skipDialogForBand then -- 1267
				self:drawInteractiveStoryDialog( -- 1274
					uiDraw, -- 1274
					uiInkDraw, -- 1274
					uiGlow, -- 1274
					art, -- 1274
					texts, -- 1274
					p, -- 1274
					w, -- 1274
					h, -- 1274
					inputMode, -- 1274
					gamepadLayout, -- 1274
					safe -- 1274
				) -- 1274
			end -- 1274
		else -- 1274
			if cam ~= nil and self.letterbox < 0.35 then -- 1274
				self:drawDiscoveryMarkers( -- 1278
					uiDraw, -- 1278
					uiInkDraw, -- 1278
					uiGlow, -- 1278
					art, -- 1278
					texts, -- 1278
					p, -- 1278
					cam, -- 1278
					uiScale, -- 1278
					assistHintsEnabled, -- 1278
					inputMode, -- 1278
					gamepadLayout, -- 1278
					w, -- 1278
					h, -- 1278
					safe -- 1278
				) -- 1278
			end -- 1278
			if not skipDialogForBand then -- 1278
				self:drawGuidanceStrip( -- 1281
					uiDraw, -- 1281
					uiInkDraw, -- 1281
					uiGlow, -- 1281
					art, -- 1281
					texts, -- 1281
					p, -- 1281
					w, -- 1281
					h, -- 1281
					assistHintsEnabled, -- 1281
					inputMode, -- 1281
					gamepadLayout, -- 1281
					safe, -- 1281
					hasRouteTrackTop, -- 1281
					precomputedGuide -- 1281
				) -- 1281
				self:drawDialogueStrip( -- 1282
					uiDraw, -- 1282
					uiInkDraw, -- 1282
					uiGlow, -- 1282
					art, -- 1282
					texts, -- 1282
					p, -- 1282
					w, -- 1282
					h, -- 1282
					inputMode, -- 1282
					safe, -- 1282
					cam, -- 1282
					uiScale, -- 1282
					worldPromptActive -- 1282
				) -- 1282
			end -- 1282
			if self.notePeekT > 0 and (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-follow" then -- 1282
				self:drawNeedleNotePeek( -- 1285
					uiDraw, -- 1285
					uiInkDraw, -- 1285
					art, -- 1285
					texts, -- 1285
					w, -- 1285
					h, -- 1285
					safe -- 1285
				) -- 1285
			end -- 1285
		end -- 1285
	end -- 1285
	if self.bannerT > 0 and not p.paused and not p:isStoryDialogActive() then -- 1285
		self:drawAreaBanner( -- 1292
			uiDraw, -- 1292
			uiInkDraw, -- 1292
			art, -- 1292
			texts, -- 1292
			p.room.key, -- 1292
			w, -- 1292
			h, -- 1292
			safe -- 1292
		) -- 1292
	end -- 1292
	if self.wipeT > 0.01 then -- 1292
		local k = math.min(1, self.wipeT * (in3D and 0.95 or 1.15)) -- 1297
		local a = math.floor((in3D and 196 or 255) * k * k + 0.5) -- 1298
		uiDraw:drawRect( -- 1299
			Rect(0, 0, w, h), -- 1299
			Color(9, 11, 17, a) -- 1299
		) -- 1299
		if not in3D then -- 1299
			art:tryPlace( -- 1301
				"ink_petal_mist", -- 1301
				"wipe_mist", -- 1301
				w * 0.5, -- 1301
				h * 0.5, -- 1301
				w * 0.65, -- 1301
				h * 0.65, -- 1301
				{ -- 1301
					color = toColor(PALETTE.inkMist), -- 1302
					opacity = 0.2 * self.wipeT, -- 1302
					layer = 5 -- 1302
				} -- 1302
			) -- 1302
		end -- 1302
	end -- 1302
end -- 1228
function NarrativeRenderer.prototype.drawCutsceneDialogue(self, uiDraw, uiInkDraw, art, texts, p, w, h, safe, uiGlow) -- 1313
	if safe == nil then -- 1313
		safe = ZERO_SAFE_INSETS -- 1321
	end -- 1321
	if p.paused then -- 1321
		return -- 1325
	end -- 1325
	local key = p.room.key -- 1327
	local allowDialogue = (key == "prologue" or key == "city_night") and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide" and self.activeLine ~= nil and self.activeLine.id == "D34" or p.phase == "prologue-give") or (key == "gate" or key == "city_night") and p.phase == "gate-wait" or key == "tower" and p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 -- 1328
	local cx = w * 0.5 -- 1338
	local cy = ((key == "gate" or key == "city_night") and p.phase == "gate-wait" and 78 or 54) + safe.bottom * 0.5 -- 1339
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 1339
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 1342
		local capY = cy + 52 -- 1343
		drawSilkVeil( -- 1344
			uiDraw, -- 1344
			art, -- 1344
			"cut_mute_veil", -- 1344
			cx, -- 1344
			capY, -- 1344
			172, -- 1344
			26, -- 1344
			PALETTE.inkWarm, -- 1344
			0.76 * capAlpha, -- 1344
			0 -- 1344
		) -- 1344
		texts:put( -- 1345
			"xs", -- 1345
			self.muteCaption, -- 1345
			cx, -- 1345
			capY, -- 1345
			toColor(PALETTE.amberCore), -- 1345
			0.5, -- 1345
			0.5, -- 1345
			"Center", -- 1345
			1.4, -- 1345
			0.94 * capAlpha, -- 1345
			0.08 -- 1345
		) -- 1345
	end -- 1345
	if not allowDialogue or self.activeLine == nil then -- 1345
		return -- 1349
	end -- 1349
	self.lastRenderMode = "cinematic" -- 1351
	local sp = speakerIdOf(self.activeLine) -- 1352
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1353
	____exports.drawCinematicDialoguePanel( -- 1354
		uiDraw, -- 1354
		uiInkDraw, -- 1354
		uiGlow, -- 1354
		art, -- 1354
		texts, -- 1354
		{ -- 1354
			speaker = sp, -- 1355
			who = self.activeLine.who, -- 1356
			text = self.activeLine.text, -- 1357
			urgent = self.activeLine.urgent == true, -- 1358
			alpha = fadeOut, -- 1359
			elapsed = self.activeLineElapsed, -- 1360
			cx = cx, -- 1361
			cy = cy, -- 1362
			maxW = w - 56 - safe.left - safe.right, -- 1363
			slotPrefix = "cut_dlg", -- 1364
			pulsePhase = self.time -- 1365
		} -- 1365
	) -- 1365
end -- 1313
function NarrativeRenderer.prototype.isCombatNoiseFlash(self, fl) -- 1370
	return fl == "命中" or fl == "打空" or fl == "翻滚" or fl == "翻滚结束" or (string.find(fl, "敌兵出现", nil, true) or 0) - 1 == 0 or (string.find(fl, "盾面挡下", nil, true) or 0) - 1 == 0 -- 1371
end -- 1370
function NarrativeRenderer.prototype.isKeyHintSegment(self, seg) -- 1379
	return (string.find(seg, "按 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "点 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Shift", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Ctrl", nil, true) or 0) - 1 >= 0 or (string.find(seg, "A/D", nil, true) or 0) - 1 >= 0 or (string.find(seg, "限时", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 再玩", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拉开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 敲", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 递", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 送", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 交", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拿", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 选", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 1", nil, true) or 0) - 1 >= 0 -- 1380
end -- 1379
function NarrativeRenderer.prototype.stripKeyHintClause(self, fl) -- 1402
	if not self:isKeyHintSegment(fl) then -- 1402
		return fl -- 1404
	end -- 1404
	local parts = __TS__StringSplit(fl, " · ") -- 1406
	if #parts <= 1 then -- 1406
		return "" -- 1408
	end -- 1408
	local kept = {} -- 1410
	local i = 0 -- 1411
	do -- 1411
		i = 0 -- 1412
		while i < #parts do -- 1412
			local seg = __TS__StringTrim(parts[i + 1]) -- 1413
			if seg ~= "" and not self:isKeyHintSegment(seg) then -- 1413
				kept[#kept + 1] = seg -- 1415
			end -- 1415
			i = i + 1 -- 1412
		end -- 1412
	end -- 1412
	return table.concat(kept, " · ") -- 1418
end -- 1402
function NarrativeRenderer.prototype.splitInlineKeySegments(self, text) -- 1421
	local out = {} -- 1422
	local cursor = 0 -- 1423
	while cursor < #text do -- 1423
		local lb = (string.find( -- 1425
			text, -- 1425
			"[", -- 1425
			math.max(cursor + 1, 1), -- 1425
			true -- 1425
		) or 0) - 1 -- 1425
		if lb < 0 then -- 1425
			out[#out + 1] = { -- 1427
				isKey = false, -- 1427
				value = __TS__StringSlice(text, cursor) -- 1427
			} -- 1427
			break -- 1428
		end -- 1428
		local rb = (string.find( -- 1430
			text, -- 1430
			"]", -- 1430
			math.max(lb + 1 + 1, 1), -- 1430
			true -- 1430
		) or 0) - 1 -- 1430
		if rb < 0 or rb - lb - 1 <= 0 or rb - lb - 1 > 16 then -- 1430
			out[#out + 1] = { -- 1432
				isKey = false, -- 1432
				value = __TS__StringSlice(text, cursor) -- 1432
			} -- 1432
			break -- 1433
		end -- 1433
		if lb > cursor then -- 1433
			out[#out + 1] = { -- 1436
				isKey = false, -- 1436
				value = __TS__StringSlice(text, cursor, lb) -- 1436
			} -- 1436
		end -- 1436
		out[#out + 1] = { -- 1438
			isKey = true, -- 1438
			value = __TS__StringSlice(text, lb + 1, rb) -- 1438
		} -- 1438
		cursor = rb + 1 -- 1439
	end -- 1439
	return out -- 1441
end -- 1421
function NarrativeRenderer.prototype.measureInlineSegments(self, segs, fontSize) -- 1444
	local total = 0 -- 1445
	local i = 0 -- 1446
	do -- 1446
		i = 0 -- 1447
		while i < #segs do -- 1447
			local seg = segs[i + 1] -- 1448
			if seg.isKey then -- 1448
				total = total + (math.max( -- 1450
					24, -- 1450
					visualTextWidth(seg.value, 14) + 14 -- 1450
				) + 6) -- 1450
			else -- 1450
				total = total + visualTextWidth(seg.value, fontSize) -- 1452
			end -- 1452
			i = i + 1 -- 1447
		end -- 1447
	end -- 1447
	return total -- 1455
end -- 1444
function NarrativeRenderer.prototype.drawInlineSegments(self, uiInkDraw, texts, segs, startX, cy, bucket, fontSize, accent, textCol, alpha, urgent) -- 1458
	local x = startX -- 1471
	local i = 0 -- 1472
	do -- 1472
		i = 0 -- 1473
		while i < #segs do -- 1473
			local seg = segs[i + 1] -- 1474
			if seg.isKey then -- 1474
				local kw = math.max( -- 1476
					24, -- 1476
					visualTextWidth(seg.value, 14) + 14 -- 1476
				) -- 1476
				drawSilkKeycap( -- 1477
					uiInkDraw, -- 1477
					texts, -- 1477
					x + 3, -- 1477
					cy - 10, -- 1477
					kw, -- 1477
					20, -- 1477
					seg.value, -- 1477
					accent, -- 1477
					alpha, -- 1477
					urgent -- 1477
				) -- 1477
				x = x + (kw + 6) -- 1478
			elseif seg.value ~= "" then -- 1478
				texts:put( -- 1480
					bucket, -- 1480
					seg.value, -- 1480
					x, -- 1480
					cy, -- 1480
					toColor(textCol), -- 1480
					0, -- 1480
					0.5, -- 1480
					"Left", -- 1480
					0.4, -- 1480
					0.98 * alpha, -- 1480
					0.12 -- 1480
				) -- 1480
				x = x + visualTextWidth(seg.value, fontSize) -- 1481
			end -- 1481
			i = i + 1 -- 1473
		end -- 1473
	end -- 1473
end -- 1458
function NarrativeRenderer.prototype.drawPrologueEscapeGuide(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe, guide) -- 1487
	self:drawGuidanceStrip( -- 1501
		uiDraw, -- 1501
		uiInkDraw, -- 1501
		uiGlow, -- 1501
		art, -- 1501
		texts, -- 1501
		p, -- 1501
		w, -- 1501
		h, -- 1501
		true, -- 1501
		inputMode, -- 1501
		gamepadLayout, -- 1501
		safe, -- 1501
		false, -- 1501
		guide, -- 1501
		true -- 1501
	) -- 1501
end -- 1487
function NarrativeRenderer.prototype.drawGuidanceStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, hasRouteTrackTop, precomputedGuide, ignoreLetterbox, bandCyOverride, cardMaxWOverride) -- 1511
	if hasRouteTrackTop == nil then -- 1511
		hasRouteTrackTop = false -- 1524
	end -- 1524
	if ignoreLetterbox == nil then -- 1524
		ignoreLetterbox = false -- 1526
	end -- 1526
	if not ignoreLetterbox and self.letterbox > 0.45 then -- 1526
		return -- 1531
	end -- 1531
	if p.craftBench.active or p.reloadOpen and p.room.key ~= "tutorial" then -- 1531
		return -- 1534
	end -- 1534
	local rawGuide = self:resolveGuideWithFlash(p, assistHintsEnabled, precomputedGuide) -- 1536
	local guide = p.room.key == "tower" and p.phase == "tower-desk" and self.towerDeskTalkFinished and __TS__ObjectAssign({}, rawGuide, {urgent = true}) or rawGuide -- 1537
	if guide.headline == "" then -- 1537
		return -- 1541
	end -- 1541
	local text = assistHintsEnabled and getActiveTarget():adaptHintSentence(guide.headline, inputMode, gamepadLayout) or guide.headline -- 1543
	local hasGateTopHud = (p.room.key == "gate" or p.room.key == "city_night") and (p.phase == "gate-idle" or p.phase == "gate-hold" or p.phase == "gate-wait" or p.phase == "gate-hand") -- 1547
	local hasTalentTopHud = #p:getStoryTalentOffers() > 0 and not p.craftBench.active and not p.reloadOpen -- 1549
	if hasTalentTopHud and not guide.urgent then -- 1549
		return -- 1551
	end -- 1551
	local cx = w * 0.5 -- 1554
	local topOffset = hasGateTopHud and 114 or (hasRouteTrackTop and 74 or 46) -- 1555
	local alpha = self.bannerT > 1.8 and not guide.urgent and 0.58 or 0.96 -- 1556
	if not assistHintsEnabled then -- 1556
		local cy = h - topOffset - safe.top -- 1560
		local hasCue = guide.cue ~= "" -- 1561
		local textW = visualTextWidth(text, 15) -- 1562
		local contentW = textW + (hasCue and 36 or 0) -- 1563
		local stripW = math.min( -- 1564
			w - 360 - safe.left - safe.right, -- 1564
			math.max(240, contentW + 76) -- 1564
		) -- 1564
		drawSilkVeil( -- 1565
			uiDraw, -- 1565
			art, -- 1565
			"guide_top_veil", -- 1565
			cx, -- 1565
			cy, -- 1565
			stripW, -- 1565
			30, -- 1565
			guide.urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 1565
			0.68 * alpha, -- 1565
			-1 -- 1565
		) -- 1565
		drawHairline( -- 1566
			uiInkDraw, -- 1566
			art, -- 1566
			"guide_top_line", -- 1566
			cx, -- 1566
			cy + 13, -- 1566
			stripW * 0.56, -- 1566
			guide.urgent and PALETTE.rouge or PALETTE.silkDim, -- 1566
			(guide.urgent and 0.64 or 0.34) * alpha, -- 1566
			false, -- 1566
			2 -- 1566
		) -- 1566
		if hasCue then -- 1566
			local startX = cx - contentW * 0.5 -- 1568
			local cueCol = guide.urgent and PALETTE.rouge or (p.childMode and PALETTE.amber or PALETTE.cyan) -- 1569
			drawBlossomDot( -- 1570
				uiInkDraw, -- 1570
				art, -- 1570
				"guide_cue_dot", -- 1570
				startX + 4, -- 1570
				cy, -- 1570
				8, -- 1570
				cueCol, -- 1570
				0.88 * alpha, -- 1570
				4 -- 1570
			) -- 1570
			texts:put( -- 1571
				"xs", -- 1571
				guide.cue, -- 1571
				startX + 18, -- 1571
				cy, -- 1571
				toColor(guide.urgent and PALETTE.crimsonCore or cueCol), -- 1571
				0.5, -- 1571
				0.5, -- 1571
				"Center", -- 1571
				0, -- 1571
				0.94 * alpha, -- 1571
				0.08 -- 1571
			) -- 1571
			uiInkDraw:drawSegment( -- 1572
				Vec2(startX + 29, cy - 6), -- 1572
				Vec2(startX + 29, cy + 6), -- 1572
				0.65, -- 1572
				toColor(PALETTE.silkDim, 95 * alpha) -- 1572
			) -- 1572
			texts:put( -- 1573
				"xs", -- 1573
				text, -- 1573
				startX + 36, -- 1573
				cy, -- 1573
				toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1573
				0, -- 1573
				0.5, -- 1573
				"Left", -- 1573
				0.6, -- 1573
				0.94 * alpha, -- 1573
				0.08 -- 1573
			) -- 1573
		else -- 1573
			texts:put( -- 1575
				"xs", -- 1575
				text, -- 1575
				cx, -- 1575
				cy, -- 1575
				toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1575
				0.5, -- 1575
				0.5, -- 1575
				"Center", -- 1575
				0.6, -- 1575
				0.92 * alpha, -- 1575
				0.08 -- 1575
			) -- 1575
		end -- 1575
		return -- 1577
	end -- 1577
	if text ~= self.lastGuideText then -- 1577
		if self.lastGuideText ~= "" then -- 1577
			self.guideChangeT = 0.45 -- 1583
		end -- 1583
		self.lastGuideText = text -- 1585
	end -- 1585
	if self.lastActorRole ~= "" and self.lastActorRole ~= guide.actorRole then -- 1585
		self.roleSwitchT = 1.4 -- 1588
	end -- 1588
	self.lastActorRole = guide.actorRole -- 1590
	local changePop = self.guideChangeT > 0 and math.sin(self.guideChangeT / 0.45 * math.pi) or 0 -- 1592
	local cy = bandCyOverride ~= nil and bandCyOverride - changePop * 3.5 or h - topOffset - safe.top - changePop * 3.5 -- 1593
	local isChild = guide.actorRole == "xiaoman" -- 1597
	local roleLabel = isChild and "满 · 小满" or "戍 · 周戍" -- 1598
	local roleAccent = isChild and PALETTE.amber or PALETTE.cyan -- 1599
	local cardAccent = guide.urgent and PALETTE.rouge or roleAccent -- 1600
	local roleW = 84 -- 1601
	local cueW = guide.cue ~= "" and 30 or 0 -- 1602
	local hasSteps = guide.stepProgress ~= nil and guide.stepProgress.total > 1 -- 1603
	local stepCount = hasSteps and math.min(6, guide.stepProgress.total) or 0 -- 1604
	local stepW = hasSteps and stepCount * 12 + 38 or 0 -- 1605
	local maxCardW = cardMaxWOverride ~= nil and math.max(320, cardMaxWOverride) or math.max(360, w - 410 - safe.left - safe.right) -- 1607
	local segs = self:splitInlineKeySegments(text) -- 1610
	local bucket = "sm" -- 1611
	local fontSize = 18 -- 1612
	local textW = self:measureInlineSegments(segs, fontSize) -- 1613
	local chromeW = 16 + roleW + 10 + cueW + (hasSteps and stepW + 14 or 0) + 18 -- 1614
	if chromeW + textW > maxCardW then -- 1614
		bucket = "xs" -- 1616
		fontSize = 15 -- 1617
		textW = self:measureInlineSegments(segs, fontSize) -- 1618
	end -- 1618
	local cardW = math.min( -- 1620
		maxCardW, -- 1620
		math.max(310, chromeW + textW) -- 1620
	) -- 1620
	local cardH = 40 -- 1621
	local badgeReserve = 300 + math.max(0, safe.right) -- 1623
	local edgeMargin = 24 + math.max(0, safe.left) -- 1624
	local leftBound = math.max(edgeMargin, w - badgeReserve - cardW) -- 1625
	local leftX = math.max( -- 1626
		edgeMargin, -- 1626
		math.min(cx - cardW * 0.5, leftBound) -- 1626
	) -- 1626
	local botY = cy - cardH * 0.5 -- 1627
	local fillCol = guide.urgent and Color( -- 1630
		36, -- 1631
		16, -- 1631
		20, -- 1631
		math.floor(234 * alpha + 0.5) -- 1631
	) or Color( -- 1631
		12, -- 1632
		16, -- 1632
		24, -- 1632
		math.floor(226 * alpha + 0.5) -- 1632
	) -- 1632
	local borderCol = toColor(cardAccent, (guide.urgent and 215 or 155) * alpha) -- 1633
	uiDraw:drawRect( -- 1634
		Rect(leftX, botY, cardW, cardH), -- 1634
		fillCol, -- 1634
		1, -- 1634
		borderCol -- 1634
	) -- 1634
	uiInkDraw:drawSegment( -- 1635
		Vec2(leftX + 6, botY + cardH - 1), -- 1635
		Vec2(leftX + cardW - 6, botY + cardH - 1), -- 1635
		0.9, -- 1635
		toColor(PALETTE.moonPale, 70 * alpha) -- 1635
	) -- 1635
	uiDraw:drawRect( -- 1638
		Rect(leftX, botY, 3.5, cardH), -- 1638
		toColor(cardAccent, 242 * alpha) -- 1638
	) -- 1638
	if changePop > 0.02 then -- 1638
		fillRadialGlow( -- 1640
			uiGlow, -- 1640
			leftX + 24, -- 1640
			cy, -- 1640
			56, -- 1640
			24, -- 1640
			toColor(cardAccent, 115 * changePop * alpha), -- 1640
			Color(cardAccent.r, cardAccent.g, cardAccent.b, 0), -- 1640
			12 -- 1640
		) -- 1640
	end -- 1640
	local cursorX = leftX + 12 -- 1644
	local switchPulse = self.roleSwitchT > 0 and 0.5 + 0.5 * math.sin(self.time * 10.5) or 0 -- 1645
	local roleBoxH = 24 -- 1646
	local roleBoxY = cy - roleBoxH * 0.5 -- 1647
	local roleBg = self.roleSwitchT > 0 and toColor(roleAccent, (92 + 68 * switchPulse) * alpha) or Color( -- 1648
		20, -- 1650
		26, -- 1650
		36, -- 1650
		math.floor(218 * alpha + 0.5) -- 1650
	) -- 1650
	uiDraw:drawRect( -- 1651
		Rect(cursorX, roleBoxY, roleW, roleBoxH), -- 1651
		roleBg, -- 1651
		self.roleSwitchT > 0 and 1.5 or 0.9, -- 1651
		toColor(roleAccent, (self.roleSwitchT > 0 and 250 or 195) * alpha) -- 1651
	) -- 1651
	if self.roleSwitchT > 0 then -- 1651
		fillRadialGlow( -- 1653
			uiGlow, -- 1653
			cursorX + roleW * 0.5, -- 1653
			cy, -- 1653
			52, -- 1653
			22, -- 1653
			toColor(roleAccent, 95 * switchPulse * alpha), -- 1653
			Color(roleAccent.r, roleAccent.g, roleAccent.b, 0), -- 1653
			12 -- 1653
		) -- 1653
	end -- 1653
	texts:put( -- 1655
		"xs", -- 1655
		roleLabel, -- 1655
		cursorX + roleW * 0.5, -- 1655
		cy, -- 1655
		toColor(isChild and PALETTE.amberCore or PALETTE.cyanCore), -- 1655
		0.5, -- 1655
		0.5, -- 1655
		"Center", -- 1655
		0.6, -- 1655
		0.98 * alpha, -- 1655
		0.08 -- 1655
	) -- 1655
	cursorX = cursorX + (roleW + 10) -- 1656
	if guide.cue ~= "" then -- 1656
		drawDiamond( -- 1660
			uiInkDraw, -- 1660
			cursorX + 9, -- 1660
			cy, -- 1660
			9.5, -- 1660
			9.5, -- 1660
			Color( -- 1660
				16, -- 1660
				20, -- 1660
				30, -- 1660
				math.floor(215 * alpha + 0.5) -- 1660
			), -- 1660
			1, -- 1660
			toColor(cardAccent, 210 * alpha) -- 1660
		) -- 1660
		texts:put( -- 1661
			"xs", -- 1661
			guide.cue, -- 1661
			cursorX + 9, -- 1661
			cy, -- 1661
			toColor(guide.urgent and PALETTE.crimsonCore or cardAccent), -- 1661
			0.5, -- 1661
			0.5, -- 1661
			"Center", -- 1661
			0, -- 1661
			0.98 * alpha, -- 1661
			0.08 -- 1661
		) -- 1661
		cursorX = cursorX + cueW -- 1662
	end -- 1662
	local textCol = guide.urgent and PALETTE.crimsonCore or PALETTE.textBright -- 1666
	self:drawInlineSegments( -- 1667
		uiInkDraw, -- 1667
		texts, -- 1667
		segs, -- 1667
		cursorX, -- 1667
		cy, -- 1667
		bucket, -- 1667
		fontSize, -- 1667
		cardAccent, -- 1667
		textCol, -- 1667
		alpha, -- 1667
		guide.urgent -- 1667
	) -- 1667
	if hasSteps and guide.stepProgress ~= nil then -- 1667
		local sp = guide.stepProgress -- 1671
		local rightEnd = leftX + cardW - 12 -- 1672
		local stepStr = (tostring(sp.current) .. "/") .. tostring(sp.total) -- 1673
		texts:put( -- 1674
			"xs", -- 1674
			stepStr, -- 1674
			rightEnd, -- 1674
			cy, -- 1674
			toColor(cardAccent), -- 1674
			1, -- 1674
			0.5, -- 1674
			"Right", -- 1674
			0.4, -- 1674
			0.92 * alpha, -- 1674
			0.08 -- 1674
		) -- 1674
		local dotsRight = rightEnd - 28 -- 1675
		local k = 0 -- 1676
		do -- 1676
			k = 0 -- 1677
			while k < stepCount do -- 1677
				local dx = dotsRight - (stepCount - 1 - k) * 12 -- 1678
				local filled = k < sp.current -- 1679
				local current = k == sp.current - 1 -- 1680
				if filled then -- 1680
					drawDiamond( -- 1682
						uiInkDraw, -- 1682
						dx, -- 1682
						cy, -- 1682
						current and 4.2 or 3.4, -- 1682
						current and 4.2 or 3.4, -- 1682
						toColor(cardAccent, 240 * alpha) -- 1682
					) -- 1682
				else -- 1682
					drawDiamond( -- 1684
						uiInkDraw, -- 1684
						dx, -- 1684
						cy, -- 1684
						3.2, -- 1684
						3.2, -- 1684
						Color(0, 0, 0, 0), -- 1684
						0.9, -- 1684
						toColor(PALETTE.silkDim, 145 * alpha) -- 1684
					) -- 1684
				end -- 1684
				k = k + 1 -- 1677
			end -- 1677
		end -- 1677
	end -- 1677
end -- 1511
function NarrativeRenderer.prototype.resolveSpeakerAnchor(self, p, sp) -- 1691
	if sp == "zhoushu" then -- 1691
		if not p.childMode then -- 1691
			return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1694
		end -- 1694
		if p.partner.alive then -- 1694
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 24, depth = p.partner.depth} -- 1697
		end -- 1697
		return nil -- 1699
	end -- 1699
	if sp == "xiaoman" then -- 1699
		if p.childMode then -- 1699
			return {x = p.player.x, y = p.player.y + p.player.h + 22, depth = p.player.depth} -- 1703
		end -- 1703
		if p.carryOn then -- 1703
			return {x = p.player.x - p.player.facing * 10, y = p.player.y + p.player.h + 30, depth = p.player.depth} -- 1706
		end -- 1706
		if p.partner.alive then -- 1706
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 22, depth = p.partner.depth} -- 1713
		end -- 1713
		return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1715
	end -- 1715
	if sp == "raider" then -- 1715
		local best -- 1718
		local bestDist = 1000000000 -- 1719
		local i = 0 -- 1720
		do -- 1720
			i = 0 -- 1721
			while i < #p.enemies do -- 1721
				local e = p.enemies[i + 1] -- 1722
				if e.alive then -- 1722
					local d = math.abs(e.x - p.player.x) -- 1724
					if d < bestDist then -- 1724
						bestDist = d -- 1726
						best = {x = e.x, y = e.y + e.h + 22, depth = e.depth or 0} -- 1727
					end -- 1727
				end -- 1727
				i = i + 1 -- 1721
			end -- 1721
		end -- 1721
		return best -- 1731
	end -- 1731
	if sp == "scavenger" then -- 1731
		local sx = p.scavX > 0 and p.scavX or p.ox + 520 -- 1734
		return {x = sx, y = 84, depth = 0} -- 1735
	end -- 1735
	if sp == "guard" and p.room.key == "tower" then -- 1735
		local gx = p.phase == "tower-enter" and p.ox + 490 or p.ox + 605 -- 1738
		return {x = gx, y = 112, depth = 0} -- 1739
	end -- 1739
	return nil -- 1741
end -- 1691
function NarrativeRenderer.prototype.drawBarkBubble(self, uiDraw, uiInkDraw, uiGlow, art, texts, line, anchor, cam, uiScale, w, h, safe, worldPromptActive) -- 1749
	local sp = speakerIdOf(line) -- 1764
	local urgent = line.urgent == true -- 1765
	local accent = ____exports.speakerAccentOf(sp, urgent) -- 1766
	local enterK = math.max( -- 1767
		0, -- 1767
		math.min(1, self.activeLineElapsed / 0.14) -- 1767
	) -- 1767
	local ease = 1 - (1 - enterK) * (1 - enterK) -- 1768
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1769
	local alpha = (0.28 + 0.72 * ease) * fadeOut -- 1770
	local pt = cam:worldToScreen(anchor.x, anchor.y, anchor.depth) -- 1772
	local scale = math.max(0.25, uiScale) -- 1773
	local rawX = pt.x / scale -- 1774
	local rawY = pt.y / scale + (worldPromptActive and 42 or 0) + (1 - ease) * -6 -- 1775
	local nameLabel = line.who ~= "" and line.who or ____exports.speakerSealOf(sp) -- 1777
	local nameW = visualTextWidth(nameLabel, 15) -- 1778
	local maxBubW = math.min(w - 64 - safe.left - safe.right, 520) -- 1779
	local bodySmW = visualTextWidth(line.text, 18) -- 1780
	local useXs = nameW + bodySmW + 46 > maxBubW -- 1781
	local bodyW = useXs and visualTextWidth(line.text, 15) or bodySmW -- 1782
	local bubW = math.min( -- 1783
		maxBubW, -- 1783
		math.max(180, nameW + bodyW + 48) -- 1783
	) -- 1783
	local bubH = 42 -- 1784
	local minX = bubW * 0.5 + 22 + safe.left -- 1786
	local maxX = w - bubW * 0.5 - 22 - safe.right -- 1787
	local bx = math.max( -- 1788
		minX, -- 1788
		math.min(maxX, rawX) -- 1788
	) -- 1788
	local minY = 98 + safe.bottom -- 1789
	local maxY = h - 118 - safe.top -- 1790
	local by = math.max( -- 1791
		minY, -- 1791
		math.min(maxY, rawY + bubH * 0.5 + 12) -- 1791
	) -- 1791
	self.lastRenderMode = "bark" -- 1793
	self.lastBubbleX = bx -- 1794
	self.lastBubbleY = by -- 1795
	local leftX = bx - bubW * 0.5 -- 1797
	local botY = by - bubH * 0.5 -- 1798
	local topY = by + bubH * 0.5 -- 1799
	fillRadialGlow( -- 1802
		uiGlow, -- 1803
		bx, -- 1804
		by, -- 1805
		bubW * 0.52, -- 1806
		bubH * 0.95, -- 1807
		toColor( -- 1808
			accent, -- 1808
			math.floor(32 * alpha + 0.5) -- 1808
		), -- 1808
		toColor(accent, 0), -- 1809
		10 -- 1810
	) -- 1810
	uiDraw:drawRect( -- 1812
		Rect(leftX, botY, bubW, bubH), -- 1813
		Color( -- 1814
			10, -- 1814
			14, -- 1814
			22, -- 1814
			math.floor(234 * alpha + 0.5) -- 1814
		), -- 1814
		1.15, -- 1815
		toColor( -- 1816
			accent, -- 1816
			math.floor((urgent and 220 or 175) * alpha + 0.5) -- 1816
		) -- 1816
	) -- 1816
	drawHairline( -- 1818
		uiInkDraw, -- 1818
		art, -- 1818
		"bark_top_line", -- 1818
		bx, -- 1818
		topY, -- 1818
		bubW * 0.72, -- 1818
		accent, -- 1818
		0.72 * alpha, -- 1818
		false, -- 1818
		3 -- 1818
	) -- 1818
	local tipX = math.max( -- 1821
		leftX + 18, -- 1821
		math.min(leftX + bubW - 18, rawX) -- 1821
	) -- 1821
	uiDraw:drawPolygon( -- 1822
		{ -- 1823
			Vec2(tipX - 7, botY + 0.5), -- 1823
			Vec2(tipX + 7, botY + 0.5), -- 1823
			Vec2(tipX, botY - 8) -- 1823
		}, -- 1823
		Color( -- 1824
			10, -- 1824
			14, -- 1824
			22, -- 1824
			math.floor(234 * alpha + 0.5) -- 1824
		), -- 1824
		0.9, -- 1825
		toColor( -- 1826
			accent, -- 1826
			math.floor(175 * alpha + 0.5) -- 1826
		) -- 1826
	) -- 1826
	local padX = 14 -- 1830
	local nameX = leftX + padX -- 1831
	local divX = nameX + nameW + 9 -- 1832
	local textX = divX + 10 -- 1833
	texts:put( -- 1834
		"xs", -- 1834
		nameLabel, -- 1834
		nameX, -- 1834
		by, -- 1834
		toColor(urgent and PALETTE.crimsonCore or accent), -- 1834
		0, -- 1834
		0.5, -- 1834
		"Left", -- 1834
		0.8, -- 1834
		0.96 * alpha, -- 1834
		0.08 -- 1834
	) -- 1834
	uiInkDraw:drawSegment( -- 1835
		Vec2(divX, by - 9), -- 1835
		Vec2(divX, by + 9), -- 1835
		0.8, -- 1835
		toColor( -- 1835
			accent, -- 1835
			math.floor(115 * alpha + 0.5) -- 1835
		) -- 1835
	) -- 1835
	texts:put( -- 1836
		useXs and "xs" or "sm", -- 1837
		line.text, -- 1838
		textX, -- 1839
		by, -- 1840
		toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 1841
		0, -- 1842
		0.5, -- 1843
		"Left", -- 1844
		useXs and 0.5 or 0.7, -- 1845
		0.99 * alpha, -- 1846
		0.08 -- 1847
	) -- 1847
end -- 1749
function NarrativeRenderer.prototype.drawNeedleNotePeek(self, uiDraw, uiInkDraw, art, texts, w, h, safe) -- 1854
	local fadeIn = math.min(1, (2.8 - self.notePeekT) / 0.28) -- 1863
	local fadeOut = math.min(1, self.notePeekT / 0.55) -- 1864
	local alpha = math.max( -- 1865
		0, -- 1865
		math.min(1, fadeIn * fadeOut) -- 1865
	) -- 1865
	if alpha <= 0.02 then -- 1865
		return -- 1867
	end -- 1867
	local cardW = 276 -- 1869
	local cardH = 86 -- 1870
	local cx = w - cardW * 0.5 - 28 - safe.right -- 1871
	local cy = h - 134 - safe.top -- 1872
	local lx = cx - cardW * 0.5 -- 1873
	local by = cy - cardH * 0.5 -- 1874
	if not art:tryPlace( -- 1874
		"ink_song_paper", -- 1876
		"note_peek_paper", -- 1876
		cx, -- 1876
		cy, -- 1876
		cardW, -- 1876
		cardH, -- 1876
		{opacity = 0.94 * alpha, layer = 1} -- 1876
	) then -- 1876
		uiDraw:drawRect( -- 1877
			Rect(lx, by, cardW, cardH), -- 1877
			toColor( -- 1877
				PALETTE.xuanPaper, -- 1877
				math.floor(240 * alpha + 0.5) -- 1877
			), -- 1877
			1, -- 1877
			toColor( -- 1877
				PALETTE.rouge, -- 1877
				math.floor(145 * alpha + 0.5) -- 1877
			) -- 1877
		) -- 1877
	end -- 1877
	uiInkDraw:drawRect( -- 1879
		Rect(lx + 6, by + 6, cardW - 12, cardH - 12), -- 1879
		Color(0, 0, 0, 0), -- 1879
		0.8, -- 1879
		toColor( -- 1879
			PALETTE.rouge, -- 1879
			math.floor(118 * alpha + 0.5) -- 1879
		) -- 1879
	) -- 1879
	art:tryPlacePath( -- 1880
		"assets/art/sprites_fe.clip|tower_pouch_note", -- 1880
		"note_peek_pouch", -- 1880
		lx + 34, -- 1880
		cy, -- 1880
		42, -- 1880
		34, -- 1880
		{ -- 1880
			anchorX = 0.5, -- 1881
			anchorY = 0.5, -- 1881
			preserveAspect = true, -- 1881
			smooth = false, -- 1881
			opacity = 0.95 * alpha, -- 1881
			layer = 3 -- 1881
		} -- 1881
	) -- 1881
	local tx = lx + 64 -- 1883
	texts:put( -- 1884
		"xs", -- 1884
		"红布袋 · 托孤手书", -- 1884
		tx, -- 1884
		cy + 22, -- 1884
		toColor(PALETTE.rouge), -- 1884
		0, -- 1884
		0.5, -- 1884
		"Left", -- 1884
		1.2, -- 1884
		0.9 * alpha, -- 1884
		0 -- 1884
	) -- 1884
	texts:put( -- 1885
		"sm", -- 1885
		NEEDLE_NOTE_LINES[1], -- 1885
		tx, -- 1885
		cy - 2, -- 1885
		toColor(PALETTE.xuanInk), -- 1885
		0, -- 1885
		0.5, -- 1885
		"Left", -- 1885
		0.6, -- 1885
		0.96 * alpha, -- 1885
		0 -- 1885
	) -- 1885
	texts:put( -- 1886
		"xs", -- 1886
		"—— " .. NEEDLE_NOTE_LINES[2], -- 1886
		lx + cardW - 16, -- 1886
		cy - 24, -- 1886
		toColor(PALETTE.xuanInkSub), -- 1886
		1, -- 1886
		0.5, -- 1886
		"Right", -- 1886
		1, -- 1886
		0.88 * alpha, -- 1886
		0 -- 1886
	) -- 1886
end -- 1854
function NarrativeRenderer.prototype.drawInteractiveStoryDialog(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe, bandCy) -- 1892
	local curId = p:getCurrentStoryDialogId() -- 1906
	local line = dialogueById(curId) -- 1907
	if line == nil then -- 1907
		return -- 1909
	end -- 1909
	self.lastRenderMode = "cinematic" -- 1911
	local cx = w * 0.5 -- 1912
	local touchLift = bandCy ~= nil and 0 or (inputMode == "touch" and 28 or 0) -- 1913
	local cy = bandCy ~= nil and bandCy or 62 + touchLift + safe.bottom * 0.5 -- 1914
	local stepNum = p.storyDialogIdx + 1 -- 1915
	local totalNum = #p.storyDialogIds -- 1916
	local ready = p.storyDialogElapsed >= 0.3 -- 1917
	local rawPrompt = inputMode == "touch" and ((("轻触继续  (" .. tostring(stepNum)) .. "/") .. tostring(totalNum)) .. ")" or ((("按 E / 空格 / 左键 继续  (" .. tostring(stepNum)) .. "/") .. tostring(totalNum)) .. ")" -- 1918
	local promptText = getActiveTarget():adaptHintSentence(rawPrompt, inputMode, gamepadLayout) -- 1921
	local subPulse = ready and 0.7 + 0.3 * math.sin(self.time * 4.2) or 0.35 -- 1922
	____exports.drawCinematicDialoguePanel( -- 1924
		uiDraw, -- 1924
		uiInkDraw, -- 1924
		uiGlow, -- 1924
		art, -- 1924
		texts, -- 1924
		{ -- 1924
			speaker = speakerIdOf(line), -- 1925
			who = line.who, -- 1926
			text = line.text, -- 1927
			subText = promptText, -- 1928
			subAlpha = subPulse, -- 1929
			urgent = line.urgent == true, -- 1930
			alpha = 0.99, -- 1931
			elapsed = p.storyDialogElapsed, -- 1932
			cx = cx, -- 1933
			cy = cy, -- 1934
			maxW = w - 56 - safe.left - safe.right, -- 1935
			slotPrefix = "story_dlg", -- 1936
			pulsePhase = self.time -- 1937
		} -- 1937
	) -- 1937
end -- 1892
function NarrativeRenderer.prototype.drawDiscoveryMarkers(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, cam, uiScale, assistHintsEnabled, inputMode, gamepadLayout, w, h, safe) -- 1944
	local key = p.room.key -- 1960
	local ox = p.ox -- 1961
	local px = p.player.x -- 1962
	local target -- 1963
	if key == "prologue" and p.phase == "prologue-follow" then -- 1963
		if not self.triggeredBeats.opt_pinwheel and math.abs(px - (ox + 125)) <= 165 then -- 1963
			target = {beat = "opt_pinwheel", wx = ox + 125, wy = 76, label = "纸风车"} -- 1967
		elseif not self.triggeredBeats.p3_well and math.abs(px - (ox + 485)) <= 150 then -- 1967
			target = {beat = "p3_well", wx = ox + 485, wy = 68, label = "红绳木桶"} -- 1969
		end -- 1969
	elseif key == "s2-drygoods" then -- 1969
		if self.lastS2BoardOpen and not self.triggeredBeats.opt_shadowdisc and math.abs(px - (ox + 555)) <= 155 then -- 1969
			target = {beat = "opt_shadowdisc", wx = ox + 555, wy = 74, label = "影戏盘"} -- 1973
		elseif not self.triggeredBeats.opt_needlebox and math.abs(px - (ox + 1360)) <= 165 then -- 1973
			target = {beat = "opt_needlebox", wx = ox + 1360, wy = 72, label = "旧针线匣"} -- 1975
		end -- 1975
	elseif key == "outside" and not self.triggeredBeats.opt_shell and math.abs(px - (ox + 890)) <= 160 then -- 1975
		target = {beat = "opt_shell", wx = ox + 890, wy = 78, label = "贝壳风铃"} -- 1978
	elseif key == "forest" and not self.triggeredBeats.opt_hollow and math.abs(px - (ox + 350)) <= 145 then -- 1978
		target = {beat = "opt_hollow", wx = ox + 350, wy = 56, label = "老松树洞"} -- 1980
	elseif key == "tower" and p.phase == "tower-wait" and not self.triggeredBeats.opt_lantern and math.abs(px - (ox + 345)) <= 135 then -- 1980
		target = {beat = "opt_lantern", wx = ox + 345, wy = 74, label = "晓风旧灯"} -- 1982
	end -- 1982
	if target == nil then -- 1982
		return -- 1986
	end -- 1986
	local scale = math.max(0.25, uiScale) -- 1988
	local pt = cam:worldToScreen(target.wx, target.wy, 0) -- 1989
	local sx = math.max( -- 1990
		72 + safe.left, -- 1990
		math.min(w - 72 - safe.right, pt.x / scale) -- 1990
	) -- 1990
	local sy = math.max( -- 1991
		96 + safe.bottom, -- 1991
		math.min( -- 1991
			h - 110 - safe.top, -- 1991
			pt.y / scale + math.sin(self.time * 3) * 3 -- 1991
		) -- 1991
	) -- 1991
	local pulse = 0.65 + 0.35 * math.sin(self.time * 4) -- 1992
	fillRadialGlow( -- 1994
		uiGlow, -- 1994
		sx, -- 1994
		sy, -- 1994
		26, -- 1994
		26, -- 1994
		Color( -- 1994
			246, -- 1994
			208, -- 1994
			134, -- 1994
			math.floor(74 * pulse + 0.5) -- 1994
		), -- 1994
		Color(246, 208, 134, 0), -- 1994
		10 -- 1994
	) -- 1994
	drawBlossomDot( -- 1995
		uiInkDraw, -- 1995
		art, -- 1995
		"disc_glint", -- 1995
		sx, -- 1995
		sy, -- 1995
		10, -- 1995
		PALETTE.amberCore, -- 1995
		0.92 * pulse, -- 1995
		4 -- 1995
	) -- 1995
	local nearEnough = math.abs(px - target.wx) <= 95 -- 1997
	if nearEnough then -- 1997
		local rawTag = assistHintsEnabled and (getActiveTarget():adaptWorldKeyTag("E", inputMode, gamepadLayout) .. " 细看 · ") .. target.label or "细看 · " .. target.label -- 1999
		local tw = visualTextWidth(rawTag, 15) + 28 -- 2002
		drawSilkVeil( -- 2003
			uiDraw, -- 2003
			art, -- 2003
			"disc_tag_veil", -- 2003
			sx, -- 2003
			sy + 24, -- 2003
			tw, -- 2003
			24, -- 2003
			PALETTE.inkWash, -- 2003
			0.78, -- 2003
			1 -- 2003
		) -- 2003
		texts:put( -- 2004
			"xs", -- 2004
			rawTag, -- 2004
			sx, -- 2004
			sy + 24, -- 2004
			toColor(PALETTE.amberCore), -- 2004
			0.5, -- 2004
			0.5, -- 2004
			"Center", -- 2004
			0.6, -- 2004
			0.94, -- 2004
			0.08 -- 2004
		) -- 2004
	end -- 2004
end -- 1944
function NarrativeRenderer.prototype.drawDialogueStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, safe, cam, uiScale, worldPromptActive) -- 2014
	if uiScale == nil then -- 2014
		uiScale = 1 -- 2026
	end -- 2026
	if worldPromptActive == nil then -- 2026
		worldPromptActive = false -- 2027
	end -- 2027
	self.lastRenderMode = "none" -- 2029
	local cx = w * 0.5 -- 2030
	local touchLift = inputMode == "touch" and self.letterbox <= 0.4 and 22 or 0 -- 2031
	local cy = (self.letterbox > 0.4 and 46 or 54) + touchLift + safe.bottom * 0.5 -- 2032
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 2032
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 2036
		local capY = cy + 52 -- 2037
		drawSilkVeil( -- 2038
			uiDraw, -- 2038
			art, -- 2038
			"mute_sfx_veil", -- 2038
			cx, -- 2038
			capY, -- 2038
			172, -- 2038
			26, -- 2038
			PALETTE.inkWarm, -- 2038
			0.76 * capAlpha, -- 2038
			0 -- 2038
		) -- 2038
		texts:put( -- 2039
			"xs", -- 2039
			self.muteCaption, -- 2039
			cx, -- 2039
			capY, -- 2039
			toColor(PALETTE.amberCore), -- 2039
			0.5, -- 2039
			0.5, -- 2039
			"Center", -- 2039
			1.4, -- 2039
			0.94 * capAlpha, -- 2039
			0.08 -- 2039
		) -- 2039
	end -- 2039
	if (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-count" then -- 2039
		local done = p.countTick >= GATE_COUNT_END -- 2043
		self.lastRenderMode = "cinematic" -- 2044
		____exports.drawCinematicDialoguePanel( -- 2045
			uiDraw, -- 2045
			uiInkDraw, -- 2045
			uiGlow, -- 2045
			art, -- 2045
			texts, -- 2045
			{ -- 2045
				speaker = done and "xiaoman" or "narrator", -- 2046
				who = done and "小满" or "", -- 2047
				text = done and "……二十了。我往北去了。" or "铁门合拢了。她在门外安静地数着数，等里面的人出来……", -- 2048
				alpha = 0.98, -- 2049
				elapsed = 0.5, -- 2050
				cx = cx, -- 2051
				cy = cy, -- 2052
				maxW = w - 56 - safe.left - safe.right, -- 2053
				slotPrefix = "gate_cnt_dlg", -- 2054
				pulsePhase = self.time -- 2055
			} -- 2055
		) -- 2055
		return -- 2057
	end -- 2057
	if self.activeLine == nil then -- 2057
		return -- 2061
	end -- 2061
	local sp = speakerIdOf(self.activeLine) -- 2064
	local tier = dialogueTierOf(self.activeLine) -- 2065
	if tier == "bark" and self.activeLine.urgent ~= true and self:isCombatHot(p) then -- 2065
		return -- 2069
	end -- 2069
	if tier == "bark" and cam ~= nil then -- 2069
		local anchor = self:resolveSpeakerAnchor(p, sp) -- 2074
		if anchor ~= nil then -- 2074
			self:drawBarkBubble( -- 2076
				uiDraw, -- 2077
				uiInkDraw, -- 2078
				uiGlow, -- 2079
				art, -- 2080
				texts, -- 2081
				self.activeLine, -- 2082
				anchor, -- 2083
				cam, -- 2084
				uiScale, -- 2085
				w, -- 2086
				h, -- 2087
				safe, -- 2088
				worldPromptActive -- 2089
			) -- 2089
			return -- 2091
		end -- 2091
	end -- 2091
	self.lastRenderMode = "cinematic" -- 2096
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 2097
	____exports.drawCinematicDialoguePanel( -- 2098
		uiDraw, -- 2098
		uiInkDraw, -- 2098
		uiGlow, -- 2098
		art, -- 2098
		texts, -- 2098
		{ -- 2098
			speaker = sp, -- 2099
			who = self.activeLine.who, -- 2100
			text = self.activeLine.text, -- 2101
			urgent = self.activeLine.urgent == true, -- 2102
			alpha = fadeOut, -- 2103
			elapsed = self.activeLineElapsed, -- 2104
			cx = cx, -- 2105
			cy = cy, -- 2106
			maxW = w - 56 - safe.left - safe.right, -- 2107
			slotPrefix = "main_dlg", -- 2108
			pulsePhase = self.time -- 2109
		} -- 2109
	) -- 2109
end -- 2014
function NarrativeRenderer.prototype.resolveGuideWithFlash(self, p, assistHintsEnabled, precomputed) -- 2114
	local base = precomputed or resolveObjectiveGuide(p, assistHintsEnabled) -- 2119
	if p.room.key == "tutorial" then -- 2119
		return base -- 2121
	end -- 2121
	if p.flash ~= "" and p.flashT > 0 and not self:isCombatNoiseFlash(p.flash) then -- 2121
		if not assistHintsEnabled then -- 2121
			local cleanFlash = self:stripKeyHintClause(p.flash) -- 2125
			if cleanFlash ~= "" then -- 2125
				local isDanger = (string.find(cleanFlash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "追", nil, true) or 0) - 1 >= 0 -- 2127
				local cue = isDanger and "危" or ((p.room.key == "tower" or p.room.key == "prologue") and "" or (p.childMode and "潜" or "")) -- 2128
				return __TS__ObjectAssign({}, base, {cue = cue, headline = cleanFlash, urgent = isDanger}) -- 2129
			end -- 2129
		elseif not base.urgent then -- 2129
			local isDanger = (string.find(p.flash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "追", nil, true) or 0) - 1 >= 0 -- 2132
			if isDanger or (string.find(p.flash, "受惊", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "缺料", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "改制", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "退回", nil, true) or 0) - 1 >= 0 then -- 2132
				return __TS__ObjectAssign({}, base, {cue = isDanger and "危" or base.cue, headline = p.flash, urgent = isDanger}) -- 2134
			end -- 2134
		end -- 2134
	end -- 2134
	return base -- 2138
end -- 2114
function NarrativeRenderer.prototype.composeGuidanceLine(self, p, assistHintsEnabled) -- 2142
	local g = self:resolveGuideWithFlash(p, assistHintsEnabled) -- 2143
	return {cue = g.cue, text = g.headline, urgent = g.urgent} -- 2144
end -- 2142
function NarrativeRenderer.prototype.composeNarrativeLine(self, p, assistHintsEnabled) -- 2148
	if self.activeLine ~= nil then -- 2148
		local spoken = self.activeLine.who ~= "" and ((self.activeLine.who .. "：「") .. self.activeLine.text) .. "」" or self.activeLine.text -- 2150
		local cue = self.activeLine.who == "周戍" and "兄" or (self.activeLine.who == "小满" and "妹" or "") -- 2153
		return {cue = cue, text = spoken, urgent = self.activeLine.urgent == true} -- 2155
	end -- 2155
	return self:composeGuidanceLine(p, assistHintsEnabled) -- 2157
end -- 2148
function NarrativeRenderer.prototype.drawGateCountOverlay(self, uiDraw, uiInkDraw, art, texts, p, w, h) -- 2160
	local frac = math.min(1, p.countTick / GATE_COUNT_END) -- 2169
	local countNum = gateCountAtTick(p.countTick) -- 2170
	uiDraw:drawRect( -- 2171
		Rect(0, 0, w, h), -- 2171
		Color( -- 2171
			7, -- 2171
			9, -- 2171
			15, -- 2171
			math.floor(78 + frac * 116 + 0.5) -- 2171
		) -- 2171
	) -- 2171
	local cy = h * 0.56 -- 2173
	art:tryPlace( -- 2174
		"ink_petal_mist", -- 2174
		"gate_count_mist", -- 2174
		w * 0.5, -- 2174
		cy, -- 2174
		290, -- 2174
		220, -- 2174
		{ -- 2174
			color = toColor(PALETTE.inkMist), -- 2175
			opacity = 0.34 + frac * 0.2, -- 2175
			layer = 0 -- 2175
		} -- 2175
	) -- 2175
	drawMistCurve( -- 2177
		art, -- 2177
		"gate_count_wisp", -- 2177
		w * 0.5, -- 2177
		cy - 8, -- 2177
		420, -- 2177
		76, -- 2177
		PALETTE.jadeMist, -- 2177
		0.22, -- 2177
		0 -- 2177
	) -- 2177
	local numZh = toChineseUpper(countNum) -- 2179
	texts:put( -- 2180
		"title", -- 2180
		numZh, -- 2180
		w * 0.5, -- 2180
		cy + 8, -- 2180
		toColor(PALETTE.textBright), -- 2180
		0.5, -- 2180
		0.5, -- 2180
		"Center", -- 2180
		12, -- 2180
		0.42 + frac * 0.56, -- 2180
		0.1 -- 2180
	) -- 2180
	drawHairline( -- 2181
		uiInkDraw, -- 2181
		art, -- 2181
		"gate_count_div", -- 2181
		w * 0.5, -- 2181
		cy - 34, -- 2181
		240, -- 2181
		PALETTE.silkDim, -- 2181
		0.62, -- 2181
		true, -- 2181
		2 -- 2181
	) -- 2181
	texts:put( -- 2182
		"sm", -- 2182
		"城外静候 · 默数至二十", -- 2182
		w * 0.5, -- 2182
		cy - 58, -- 2182
		toColor(PALETTE.textMid), -- 2182
		0.5, -- 2182
		0.5, -- 2182
		"Center", -- 2182
		3.4, -- 2182
		0.84, -- 2182
		0.08 -- 2182
	) -- 2182
end -- 2160
function NarrativeRenderer.prototype.drawTowerRegistryCard(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout) -- 2192
	local cardW = 588 -- 2205
	local cardH = 382 -- 2206
	local cx = (w - cardW) * 0.5 -- 2207
	local cy = (h - cardH) * 0.5 + 10 -- 2208
	local midX = w * 0.5 -- 2209
	local midY = cy + cardH * 0.5 -- 2210
	uiDraw:drawRect( -- 2213
		Rect(0, 0, w, h), -- 2213
		Color(7, 9, 15, 174) -- 2213
	) -- 2213
	art:tryPlace( -- 2214
		"ink_frame_mask", -- 2214
		"reg_shadow", -- 2214
		midX, -- 2214
		midY - 6, -- 2214
		cardW + 58, -- 2214
		cardH + 50, -- 2214
		{ -- 2214
			color = toColor(PALETTE.voidDark), -- 2215
			opacity = 0.82, -- 2215
			layer = -1 -- 2215
		} -- 2215
	) -- 2215
	if not art:tryPlace( -- 2215
		"ink_song_paper", -- 2219
		"registry_song_paper", -- 2219
		midX, -- 2219
		midY, -- 2219
		cardW, -- 2219
		cardH, -- 2219
		{opacity = 0.98, layer = 1} -- 2219
	) then -- 2219
		uiDraw:drawRect( -- 2220
			Rect(cx, cy, cardW, cardH), -- 2220
			toColor(PALETTE.xuanPaper, 246), -- 2220
			1, -- 2220
			toColor(PALETTE.silkDim, 180) -- 2220
		) -- 2220
	end -- 2220
	fillRadialGlow( -- 2222
		uiGlow, -- 2222
		midX, -- 2222
		midY + 46, -- 2222
		240, -- 2222
		130, -- 2222
		Color(235, 224, 202, 14), -- 2222
		Color(235, 224, 202, 0), -- 2222
		14 -- 2222
	) -- 2222
	local padX = 46 -- 2225
	local padY = 36 -- 2226
	local inX = cx + padX -- 2227
	local inY = cy + padY -- 2228
	local inW = cardW - padX * 2 -- 2229
	local inH = cardH - padY * 2 -- 2230
	local redSilk = toColor(PALETTE.rouge, 118) -- 2231
	local redSilkFaint = toColor(PALETTE.rouge, 64) -- 2232
	uiInkDraw:drawRect( -- 2234
		Rect(inX, inY, inW, inH), -- 2234
		Color(0, 0, 0, 0), -- 2234
		0.9, -- 2234
		redSilk -- 2234
	) -- 2234
	uiInkDraw:drawRect( -- 2235
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 2235
		Color(0, 0, 0, 0), -- 2235
		0.55, -- 2235
		redSilkFaint -- 2235
	) -- 2235
	local headY = inY + inH - 28 -- 2238
	texts:put( -- 2239
		"md", -- 2239
		"北塔入塔登记簿 · 末页", -- 2239
		inX + 20, -- 2239
		headY, -- 2239
		toColor(PALETTE.xuanInk), -- 2239
		0, -- 2239
		0.5, -- 2239
		"Left", -- 2239
		2.4, -- 2239
		0.94, -- 2239
		0 -- 2239
	) -- 2239
	texts:put( -- 2240
		"xs", -- 2240
		"守望行记", -- 2240
		inX + inW - 20, -- 2240
		headY, -- 2240
		toColor(PALETTE.xuanInkSub), -- 2240
		1, -- 2240
		0.5, -- 2240
		"Right", -- 2240
		2, -- 2240
		0.78, -- 2240
		0 -- 2240
	) -- 2240
	uiInkDraw:drawSegment( -- 2241
		Vec2(inX + 14, headY - 22), -- 2241
		Vec2(inX + inW - 14, headY - 22), -- 2241
		0.85, -- 2241
		redSilk -- 2241
	) -- 2241
	local reunion = #p.endingLines >= 2 and p.endingLines[2] ~= "" or p.storyRoute == "soldier" -- 2244
	local row1Y = headY - 56 -- 2245
	texts:put( -- 2246
		"sm", -- 2246
		"肆拾壹   小满 · 持宁村所铜腰牌与手书 · 已入塔", -- 2246
		inX + 20, -- 2246
		row1Y, -- 2246
		toColor(PALETTE.xuanInk), -- 2246
		0, -- 2246
		0.5, -- 2246
		"Left", -- 2246
		0.8, -- 2246
		0.94, -- 2246
		0 -- 2246
	) -- 2246
	texts:put( -- 2247
		"xs", -- 2248
		reunion and "附注：兄妹并肩抵塔；怀铜腰牌、手书一纸。" or (("附注：" .. NEEDLE_NOTE_LINES[1]) .. " —— ") .. NEEDLE_NOTE_LINES[2], -- 2249
		inX + 20, -- 2250
		row1Y - 28, -- 2251
		toColor(PALETTE.xuanInkSub), -- 2252
		0, -- 2253
		0.5, -- 2254
		"Left", -- 2255
		0.6, -- 2256
		0.88, -- 2257
		0 -- 2258
	) -- 2258
	uiInkDraw:drawSegment( -- 2260
		Vec2(inX + 16, row1Y - 48), -- 2260
		Vec2(inX + inW - 16, row1Y - 48), -- 2260
		0.65, -- 2260
		redSilkFaint -- 2260
	) -- 2260
	local blankY = row1Y - 80 -- 2263
	local pulse = 0.66 + 0.34 * math.sin(self.time * 2.2) -- 2264
	if reunion then -- 2264
		texts:put( -- 2266
			"sm", -- 2266
			"肆拾贰   周戍 · 兄妹同行 · 已入塔", -- 2266
			inX + 20, -- 2266
			blankY, -- 2266
			toColor(PALETTE.xuanInk), -- 2266
			0, -- 2266
			0.5, -- 2266
			"Left", -- 2266
			0.8, -- 2266
			0.94, -- 2266
			0 -- 2266
		) -- 2266
		texts:put( -- 2267
			"xs", -- 2267
			"附注：门内断后脱身，同抵北塔值夜室。", -- 2267
			inX + 20, -- 2267
			blankY - 26, -- 2267
			toColor(PALETTE.xuanInkSub), -- 2267
			0, -- 2267
			0.5, -- 2267
			"Left", -- 2267
			0.6, -- 2267
			0.86, -- 2267
			0 -- 2267
		) -- 2267
	else -- 2267
		texts:put( -- 2269
			"sm", -- 2269
			"肆拾贰", -- 2269
			inX + 20, -- 2269
			blankY, -- 2269
			toColor(PALETTE.rouge), -- 2269
			0, -- 2269
			0.5, -- 2269
			"Left", -- 2269
			1, -- 2269
			0.92, -- 2269
			0 -- 2269
		) -- 2269
		uiInkDraw:drawSegment( -- 2270
			Vec2(inX + 94, blankY - 7), -- 2270
			Vec2(inX + inW - 116, blankY - 7), -- 2270
			0.95, -- 2270
			toColor(PALETTE.xuanInkSub, 155 * pulse) -- 2270
		) -- 2270
		texts:put( -- 2271
			"xs", -- 2271
			"（空行留待）", -- 2271
			inX + inW - 104, -- 2271
			blankY, -- 2271
			toColor(PALETTE.xuanInkSub), -- 2271
			0, -- 2271
			0.5, -- 2271
			"Left", -- 2271
			1, -- 2271
			0.82 * pulse, -- 2271
			0 -- 2271
		) -- 2271
	end -- 2271
	if p.phase == "tower-end" then -- 2271
		local signY = inY + 46 -- 2276
		texts:put( -- 2277
			"banner", -- 2277
			"向西守望", -- 2277
			midX - 18, -- 2277
			signY, -- 2277
			toColor(PALETTE.xuanInk), -- 2277
			0.5, -- 2277
			0.5, -- 2277
			"Center", -- 2277
			6.5, -- 2277
			0.92, -- 2277
			0 -- 2277
		) -- 2277
		drawLoneSeal( -- 2278
			uiInkDraw, -- 2278
			art, -- 2278
			texts, -- 2278
			"reg_lone_seal", -- 2278
			midX + 86, -- 2278
			signY, -- 2278
			22, -- 2278
			42, -- 2278
			"守", -- 2278
			"望", -- 2278
			PALETTE.sealRed, -- 2278
			PALETTE.sealText, -- 2278
			0.92, -- 2278
			4 -- 2278
		) -- 2278
		drawSilkVeil( -- 2280
			uiDraw, -- 2280
			art, -- 2280
			"reg_hint_veil", -- 2280
			midX, -- 2280
			cy - 28, -- 2280
			390, -- 2280
			32, -- 2280
			PALETTE.inkWash, -- 2280
			0.72, -- 2280
			0 -- 2280
		) -- 2280
		local rawEndHint = assistHintsEnabled and (inputMode == "kbm" and "按 E / 左键继续     ·     Esc 暂歇" or "按 E 再次启程     ·     Esc 暂歇") or "Esc 暂歇" -- 2281
		local endHint = getActiveTarget():adaptHintSentence(rawEndHint, inputMode, gamepadLayout) -- 2284
		texts:put( -- 2285
			"xs", -- 2285
			endHint, -- 2285
			midX, -- 2285
			cy - 28, -- 2285
			toColor(PALETTE.textMid), -- 2285
			0.5, -- 2285
			0.5, -- 2285
			"Center", -- 2285
			1.6, -- 2285
			0.92, -- 2285
			0.08 -- 2285
		) -- 2285
	end -- 2285
end -- 2192
function NarrativeRenderer.prototype.drawAreaBanner(self, uiDraw, uiInkDraw, art, texts, roomKey, w, h, safe) -- 2289
	if safe == nil then -- 2289
		safe = ZERO_SAFE_INSETS -- 2297
	end -- 2297
	local theme = themeOf(roomKey) -- 2299
	local t = self.bannerT / math.max(0.1, self.bannerMax) -- 2300
	local alpha = 1 -- 2301
	if t > 0.82 then -- 2301
		alpha = (1 - t) / 0.18 -- 2303
	elseif t < 0.3 then -- 2303
		alpha = t / 0.3 -- 2305
	end -- 2305
	alpha = math.max( -- 2307
		0, -- 2307
		math.min(1, alpha) -- 2307
	) -- 2307
	if alpha <= 0.02 then -- 2307
		return -- 2309
	end -- 2309
	local titleStr = self.customWatermarkTitle ~= "" and self.customWatermarkTitle or theme.titleZh -- 2312
	local subStr = self.customWatermarkSub ~= "" and self.customWatermarkSub or (theme.actCode .. " · ") .. theme.volumeTagZh -- 2313
	local rx = w - 26 - safe.right -- 2314
	local ty = h - 114 - safe.top -- 2315
	local tw = math.max( -- 2316
		visualTextWidth(titleStr, 20), -- 2316
		visualTextWidth(subStr, 14) -- 2316
	) + 34 -- 2316
	local cx = rx - tw * 0.5 + 8 -- 2317
	drawSilkVeil( -- 2319
		uiDraw, -- 2319
		art, -- 2319
		"banner_veil", -- 2319
		cx, -- 2319
		ty - 8, -- 2319
		tw + 16, -- 2319
		48, -- 2319
		PALETTE.inkWash, -- 2319
		0.62 * alpha, -- 2319
		-1 -- 2319
	) -- 2319
	drawHairline( -- 2320
		uiInkDraw, -- 2320
		art, -- 2320
		"banner_line", -- 2320
		cx, -- 2320
		ty - 10, -- 2320
		tw - 12, -- 2320
		PALETTE.silkDim, -- 2320
		0.52 * alpha, -- 2320
		false, -- 2320
		2 -- 2320
	) -- 2320
	local dotCol = (roomKey == "gate" or (string.find(titleStr, "北城门", nil, true) or 0) - 1 >= 0) and PALETTE.rouge or PALETTE.silkLine -- 2321
	drawBlossomDot( -- 2322
		uiInkDraw, -- 2322
		art, -- 2322
		"banner_mid_dot", -- 2322
		rx - tw + 22, -- 2322
		ty + 2, -- 2322
		7, -- 2322
		dotCol, -- 2322
		0.84 * alpha, -- 2322
		4 -- 2322
	) -- 2322
	texts:put( -- 2323
		"sm", -- 2323
		titleStr, -- 2323
		rx, -- 2323
		ty + 2, -- 2323
		toColor(PALETTE.textBright), -- 2323
		1, -- 2323
		0.5, -- 2323
		"Right", -- 2323
		1.4, -- 2323
		0.92 * alpha, -- 2323
		0.08 -- 2323
	) -- 2323
	texts:put( -- 2324
		"xs", -- 2324
		subStr, -- 2324
		rx, -- 2324
		ty - 20, -- 2324
		toColor(PALETTE.textMid), -- 2324
		1, -- 2324
		0.5, -- 2324
		"Right", -- 2324
		1.2, -- 2324
		0.78 * alpha, -- 2324
		0.06 -- 2324
	) -- 2324
end -- 2289
return ____exports -- 2289
