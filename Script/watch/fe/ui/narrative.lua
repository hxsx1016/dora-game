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
function NarrativeRenderer.prototype.drawPortraitBandDialogue(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe) -- 1138
	if p.paused then -- 1138
		return -- 1152
	end -- 1152
	if p:isStoryDialogActive() then -- 1152
		self:drawInteractiveStoryDialog( -- 1155
			uiDraw, -- 1155
			uiInkDraw, -- 1155
			uiGlow, -- 1155
			art, -- 1155
			texts, -- 1155
			p, -- 1155
			w, -- 1155
			h, -- 1155
			inputMode, -- 1155
			gamepadLayout, -- 1155
			safe -- 1155
		) -- 1155
		return -- 1156
	end -- 1156
	if self.activeLine == nil then -- 1156
		return -- 1159
	end -- 1159
	local sp = speakerIdOf(self.activeLine) -- 1161
	local tier = dialogueTierOf(self.activeLine) -- 1162
	if tier == "bark" and self.activeLine.urgent ~= true and self:isCombatHot(p) then -- 1162
		return -- 1164
	end -- 1164
	local touchLift = inputMode == "touch" and 20 or 0 -- 1166
	local cx = w * 0.5 -- 1167
	local cy = math.max(46, safe.bottom * 0.5 + 40 + touchLift) -- 1168
	____exports.drawCinematicDialoguePanel( -- 1169
		uiDraw, -- 1169
		uiInkDraw, -- 1169
		uiGlow, -- 1169
		art, -- 1169
		texts, -- 1169
		{ -- 1169
			speaker = sp, -- 1170
			who = self.activeLine.who, -- 1171
			text = self.activeLine.text, -- 1172
			alpha = 0.98, -- 1173
			elapsed = self.activeLineElapsed, -- 1174
			cx = cx, -- 1175
			cy = cy, -- 1176
			maxW = w - 56 - safe.left - safe.right, -- 1177
			slotPrefix = "band_dlg", -- 1178
			pulsePhase = self.time -- 1179
		} -- 1179
	) -- 1179
end -- 1138
function NarrativeRenderer.prototype.draw(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, cam, uiScale, worldPromptActive, in3D, hasRouteTrackTop, precomputedGuide, skipDialogForBand) -- 1183
	if assistHintsEnabled == nil then -- 1183
		assistHintsEnabled = true -- 1192
	end -- 1192
	if inputMode == nil then -- 1192
		inputMode = "kbm" -- 1193
	end -- 1193
	if gamepadLayout == nil then -- 1193
		gamepadLayout = "xbox" -- 1194
	end -- 1194
	if safe == nil then -- 1194
		safe = ZERO_SAFE_INSETS -- 1195
	end -- 1195
	if uiScale == nil then -- 1195
		uiScale = 1 -- 1197
	end -- 1197
	if worldPromptActive == nil then -- 1197
		worldPromptActive = false -- 1198
	end -- 1198
	if in3D == nil then -- 1198
		in3D = false -- 1199
	end -- 1199
	if hasRouteTrackTop == nil then -- 1199
		hasRouteTrackTop = false -- 1200
	end -- 1200
	if skipDialogForBand == nil then -- 1200
		skipDialogForBand = false -- 1203
	end -- 1203
	if self.letterbox > 0.01 then -- 1203
		local barH = math.floor(70 * self.letterbox + 0.5) -- 1207
		uiDraw:drawRect( -- 1208
			Rect(0, h - barH, w, barH), -- 1208
			Color(8, 10, 16, 242) -- 1208
		) -- 1208
		uiDraw:drawRect( -- 1209
			Rect(0, 0, w, barH), -- 1209
			Color(8, 10, 16, 242) -- 1209
		) -- 1209
		uiInkDraw:drawSegment( -- 1210
			Vec2(0, h - barH), -- 1210
			Vec2(w, h - barH), -- 1210
			0.7, -- 1210
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 1210
		) -- 1210
		uiInkDraw:drawSegment( -- 1211
			Vec2(0, barH), -- 1211
			Vec2(w, barH), -- 1211
			0.7, -- 1211
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 1211
		) -- 1211
	end -- 1211
	if not in3D and (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-count" then -- 1211
		self:drawGateCountOverlay( -- 1216
			uiDraw, -- 1216
			uiInkDraw, -- 1216
			art, -- 1216
			texts, -- 1216
			p, -- 1216
			w, -- 1216
			h -- 1216
		) -- 1216
	end -- 1216
	local showRegistry = not in3D and p.room.key == "tower" and (p.phase == "tower-end" or p.phase == "tower-given" and p.phaseTick >= 120) -- 1220
	if showRegistry then -- 1220
		self:drawTowerRegistryCard( -- 1222
			uiDraw, -- 1222
			uiInkDraw, -- 1222
			uiGlow, -- 1222
			art, -- 1222
			texts, -- 1222
			p, -- 1222
			w, -- 1222
			h, -- 1222
			assistHintsEnabled, -- 1222
			inputMode, -- 1222
			gamepadLayout -- 1222
		) -- 1222
	end -- 1222
	if not p.paused and not showRegistry then -- 1222
		if p:isStoryDialogActive() then -- 1222
			if not skipDialogForBand then -- 1222
				self:drawInteractiveStoryDialog( -- 1229
					uiDraw, -- 1229
					uiInkDraw, -- 1229
					uiGlow, -- 1229
					art, -- 1229
					texts, -- 1229
					p, -- 1229
					w, -- 1229
					h, -- 1229
					inputMode, -- 1229
					gamepadLayout, -- 1229
					safe -- 1229
				) -- 1229
			end -- 1229
		else -- 1229
			if cam ~= nil and self.letterbox < 0.35 then -- 1229
				self:drawDiscoveryMarkers( -- 1233
					uiDraw, -- 1233
					uiInkDraw, -- 1233
					uiGlow, -- 1233
					art, -- 1233
					texts, -- 1233
					p, -- 1233
					cam, -- 1233
					uiScale, -- 1233
					assistHintsEnabled, -- 1233
					inputMode, -- 1233
					gamepadLayout, -- 1233
					w, -- 1233
					h, -- 1233
					safe -- 1233
				) -- 1233
			end -- 1233
			self:drawGuidanceStrip( -- 1235
				uiDraw, -- 1235
				uiInkDraw, -- 1235
				uiGlow, -- 1235
				art, -- 1235
				texts, -- 1235
				p, -- 1235
				w, -- 1235
				h, -- 1235
				assistHintsEnabled, -- 1235
				inputMode, -- 1235
				gamepadLayout, -- 1235
				safe, -- 1235
				hasRouteTrackTop, -- 1235
				precomputedGuide -- 1235
			) -- 1235
			if not skipDialogForBand then -- 1235
				self:drawDialogueStrip( -- 1237
					uiDraw, -- 1237
					uiInkDraw, -- 1237
					uiGlow, -- 1237
					art, -- 1237
					texts, -- 1237
					p, -- 1237
					w, -- 1237
					h, -- 1237
					inputMode, -- 1237
					safe, -- 1237
					cam, -- 1237
					uiScale, -- 1237
					worldPromptActive -- 1237
				) -- 1237
			end -- 1237
			if self.notePeekT > 0 and (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-follow" then -- 1237
				self:drawNeedleNotePeek( -- 1240
					uiDraw, -- 1240
					uiInkDraw, -- 1240
					art, -- 1240
					texts, -- 1240
					w, -- 1240
					h, -- 1240
					safe -- 1240
				) -- 1240
			end -- 1240
		end -- 1240
	end -- 1240
	if self.bannerT > 0 and not p.paused and not p:isStoryDialogActive() then -- 1240
		self:drawAreaBanner( -- 1247
			uiDraw, -- 1247
			uiInkDraw, -- 1247
			art, -- 1247
			texts, -- 1247
			p.room.key, -- 1247
			w, -- 1247
			h, -- 1247
			safe -- 1247
		) -- 1247
	end -- 1247
	if self.wipeT > 0.01 then -- 1247
		local k = math.min(1, self.wipeT * (in3D and 0.95 or 1.15)) -- 1252
		local a = math.floor((in3D and 196 or 255) * k * k + 0.5) -- 1253
		uiDraw:drawRect( -- 1254
			Rect(0, 0, w, h), -- 1254
			Color(9, 11, 17, a) -- 1254
		) -- 1254
		if not in3D then -- 1254
			art:tryPlace( -- 1256
				"ink_petal_mist", -- 1256
				"wipe_mist", -- 1256
				w * 0.5, -- 1256
				h * 0.5, -- 1256
				w * 0.65, -- 1256
				h * 0.65, -- 1256
				{ -- 1256
					color = toColor(PALETTE.inkMist), -- 1257
					opacity = 0.2 * self.wipeT, -- 1257
					layer = 5 -- 1257
				} -- 1257
			) -- 1257
		end -- 1257
	end -- 1257
end -- 1183
function NarrativeRenderer.prototype.drawCutsceneDialogue(self, uiDraw, uiInkDraw, art, texts, p, w, h, safe, uiGlow) -- 1268
	if safe == nil then -- 1268
		safe = ZERO_SAFE_INSETS -- 1276
	end -- 1276
	if p.paused then -- 1276
		return -- 1280
	end -- 1280
	local key = p.room.key -- 1282
	local allowDialogue = (key == "prologue" or key == "city_night") and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide" and self.activeLine ~= nil and self.activeLine.id == "D34" or p.phase == "prologue-give") or (key == "gate" or key == "city_night") and p.phase == "gate-wait" or key == "tower" and p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 -- 1283
	local cx = w * 0.5 -- 1293
	local cy = ((key == "gate" or key == "city_night") and p.phase == "gate-wait" and 78 or 54) + safe.bottom * 0.5 -- 1294
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 1294
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 1297
		local capY = cy + 52 -- 1298
		drawSilkVeil( -- 1299
			uiDraw, -- 1299
			art, -- 1299
			"cut_mute_veil", -- 1299
			cx, -- 1299
			capY, -- 1299
			172, -- 1299
			26, -- 1299
			PALETTE.inkWarm, -- 1299
			0.76 * capAlpha, -- 1299
			0 -- 1299
		) -- 1299
		texts:put( -- 1300
			"xs", -- 1300
			self.muteCaption, -- 1300
			cx, -- 1300
			capY, -- 1300
			toColor(PALETTE.amberCore), -- 1300
			0.5, -- 1300
			0.5, -- 1300
			"Center", -- 1300
			1.4, -- 1300
			0.94 * capAlpha, -- 1300
			0.08 -- 1300
		) -- 1300
	end -- 1300
	if not allowDialogue or self.activeLine == nil then -- 1300
		return -- 1304
	end -- 1304
	self.lastRenderMode = "cinematic" -- 1306
	local sp = speakerIdOf(self.activeLine) -- 1307
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1308
	____exports.drawCinematicDialoguePanel( -- 1309
		uiDraw, -- 1309
		uiInkDraw, -- 1309
		uiGlow, -- 1309
		art, -- 1309
		texts, -- 1309
		{ -- 1309
			speaker = sp, -- 1310
			who = self.activeLine.who, -- 1311
			text = self.activeLine.text, -- 1312
			urgent = self.activeLine.urgent == true, -- 1313
			alpha = fadeOut, -- 1314
			elapsed = self.activeLineElapsed, -- 1315
			cx = cx, -- 1316
			cy = cy, -- 1317
			maxW = w - 56 - safe.left - safe.right, -- 1318
			slotPrefix = "cut_dlg", -- 1319
			pulsePhase = self.time -- 1320
		} -- 1320
	) -- 1320
end -- 1268
function NarrativeRenderer.prototype.isCombatNoiseFlash(self, fl) -- 1325
	return fl == "命中" or fl == "打空" or fl == "翻滚" or fl == "翻滚结束" or (string.find(fl, "敌兵出现", nil, true) or 0) - 1 == 0 or (string.find(fl, "盾面挡下", nil, true) or 0) - 1 == 0 -- 1326
end -- 1325
function NarrativeRenderer.prototype.isKeyHintSegment(self, seg) -- 1334
	return (string.find(seg, "按 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "点 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Shift", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Ctrl", nil, true) or 0) - 1 >= 0 or (string.find(seg, "A/D", nil, true) or 0) - 1 >= 0 or (string.find(seg, "限时", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 再玩", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拉开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 敲", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 递", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 送", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 交", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拿", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 选", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 1", nil, true) or 0) - 1 >= 0 -- 1335
end -- 1334
function NarrativeRenderer.prototype.stripKeyHintClause(self, fl) -- 1357
	if not self:isKeyHintSegment(fl) then -- 1357
		return fl -- 1359
	end -- 1359
	local parts = __TS__StringSplit(fl, " · ") -- 1361
	if #parts <= 1 then -- 1361
		return "" -- 1363
	end -- 1363
	local kept = {} -- 1365
	local i = 0 -- 1366
	do -- 1366
		i = 0 -- 1367
		while i < #parts do -- 1367
			local seg = __TS__StringTrim(parts[i + 1]) -- 1368
			if seg ~= "" and not self:isKeyHintSegment(seg) then -- 1368
				kept[#kept + 1] = seg -- 1370
			end -- 1370
			i = i + 1 -- 1367
		end -- 1367
	end -- 1367
	return table.concat(kept, " · ") -- 1373
end -- 1357
function NarrativeRenderer.prototype.splitInlineKeySegments(self, text) -- 1376
	local out = {} -- 1377
	local cursor = 0 -- 1378
	while cursor < #text do -- 1378
		local lb = (string.find( -- 1380
			text, -- 1380
			"[", -- 1380
			math.max(cursor + 1, 1), -- 1380
			true -- 1380
		) or 0) - 1 -- 1380
		if lb < 0 then -- 1380
			out[#out + 1] = { -- 1382
				isKey = false, -- 1382
				value = __TS__StringSlice(text, cursor) -- 1382
			} -- 1382
			break -- 1383
		end -- 1383
		local rb = (string.find( -- 1385
			text, -- 1385
			"]", -- 1385
			math.max(lb + 1 + 1, 1), -- 1385
			true -- 1385
		) or 0) - 1 -- 1385
		if rb < 0 or rb - lb - 1 <= 0 or rb - lb - 1 > 16 then -- 1385
			out[#out + 1] = { -- 1387
				isKey = false, -- 1387
				value = __TS__StringSlice(text, cursor) -- 1387
			} -- 1387
			break -- 1388
		end -- 1388
		if lb > cursor then -- 1388
			out[#out + 1] = { -- 1391
				isKey = false, -- 1391
				value = __TS__StringSlice(text, cursor, lb) -- 1391
			} -- 1391
		end -- 1391
		out[#out + 1] = { -- 1393
			isKey = true, -- 1393
			value = __TS__StringSlice(text, lb + 1, rb) -- 1393
		} -- 1393
		cursor = rb + 1 -- 1394
	end -- 1394
	return out -- 1396
end -- 1376
function NarrativeRenderer.prototype.measureInlineSegments(self, segs, fontSize) -- 1399
	local total = 0 -- 1400
	local i = 0 -- 1401
	do -- 1401
		i = 0 -- 1402
		while i < #segs do -- 1402
			local seg = segs[i + 1] -- 1403
			if seg.isKey then -- 1403
				total = total + (math.max( -- 1405
					24, -- 1405
					visualTextWidth(seg.value, 14) + 14 -- 1405
				) + 6) -- 1405
			else -- 1405
				total = total + visualTextWidth(seg.value, fontSize) -- 1407
			end -- 1407
			i = i + 1 -- 1402
		end -- 1402
	end -- 1402
	return total -- 1410
end -- 1399
function NarrativeRenderer.prototype.drawInlineSegments(self, uiInkDraw, texts, segs, startX, cy, bucket, fontSize, accent, textCol, alpha, urgent) -- 1413
	local x = startX -- 1426
	local i = 0 -- 1427
	do -- 1427
		i = 0 -- 1428
		while i < #segs do -- 1428
			local seg = segs[i + 1] -- 1429
			if seg.isKey then -- 1429
				local kw = math.max( -- 1431
					24, -- 1431
					visualTextWidth(seg.value, 14) + 14 -- 1431
				) -- 1431
				drawSilkKeycap( -- 1432
					uiInkDraw, -- 1432
					texts, -- 1432
					x + 3, -- 1432
					cy - 10, -- 1432
					kw, -- 1432
					20, -- 1432
					seg.value, -- 1432
					accent, -- 1432
					alpha, -- 1432
					urgent -- 1432
				) -- 1432
				x = x + (kw + 6) -- 1433
			elseif seg.value ~= "" then -- 1433
				texts:put( -- 1435
					bucket, -- 1435
					seg.value, -- 1435
					x, -- 1435
					cy, -- 1435
					toColor(textCol), -- 1435
					0, -- 1435
					0.5, -- 1435
					"Left", -- 1435
					0.4, -- 1435
					0.98 * alpha, -- 1435
					0.12 -- 1435
				) -- 1435
				x = x + visualTextWidth(seg.value, fontSize) -- 1436
			end -- 1436
			i = i + 1 -- 1428
		end -- 1428
	end -- 1428
end -- 1413
function NarrativeRenderer.prototype.drawPrologueEscapeGuide(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe, guide) -- 1442
	self:drawGuidanceStrip( -- 1456
		uiDraw, -- 1456
		uiInkDraw, -- 1456
		uiGlow, -- 1456
		art, -- 1456
		texts, -- 1456
		p, -- 1456
		w, -- 1456
		h, -- 1456
		true, -- 1456
		inputMode, -- 1456
		gamepadLayout, -- 1456
		safe, -- 1456
		false, -- 1456
		guide, -- 1456
		true -- 1456
	) -- 1456
end -- 1442
function NarrativeRenderer.prototype.drawGuidanceStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, hasRouteTrackTop, precomputedGuide, ignoreLetterbox) -- 1466
	if hasRouteTrackTop == nil then -- 1466
		hasRouteTrackTop = false -- 1479
	end -- 1479
	if ignoreLetterbox == nil then -- 1479
		ignoreLetterbox = false -- 1481
	end -- 1481
	if not ignoreLetterbox and self.letterbox > 0.45 then -- 1481
		return -- 1484
	end -- 1484
	if p.craftBench.active or p.reloadOpen and p.room.key ~= "tutorial" then -- 1484
		return -- 1487
	end -- 1487
	local rawGuide = self:resolveGuideWithFlash(p, assistHintsEnabled, precomputedGuide) -- 1489
	local guide = p.room.key == "tower" and p.phase == "tower-desk" and self.towerDeskTalkFinished and __TS__ObjectAssign({}, rawGuide, {urgent = true}) or rawGuide -- 1490
	if guide.headline == "" then -- 1490
		return -- 1494
	end -- 1494
	local text = assistHintsEnabled and getActiveTarget():adaptHintSentence(guide.headline, inputMode, gamepadLayout) or guide.headline -- 1496
	local hasGateTopHud = (p.room.key == "gate" or p.room.key == "city_night") and (p.phase == "gate-idle" or p.phase == "gate-hold" or p.phase == "gate-wait" or p.phase == "gate-hand") -- 1500
	local hasTalentTopHud = #p:getStoryTalentOffers() > 0 and not p.craftBench.active and not p.reloadOpen -- 1502
	if hasTalentTopHud and not guide.urgent then -- 1502
		return -- 1504
	end -- 1504
	local cx = w * 0.5 -- 1507
	local topOffset = hasGateTopHud and 114 or (hasRouteTrackTop and 74 or 46) -- 1508
	local alpha = self.bannerT > 1.8 and not guide.urgent and 0.58 or 0.96 -- 1509
	if not assistHintsEnabled then -- 1509
		local cy = h - topOffset - safe.top -- 1513
		local hasCue = guide.cue ~= "" -- 1514
		local textW = visualTextWidth(text, 15) -- 1515
		local contentW = textW + (hasCue and 36 or 0) -- 1516
		local stripW = math.min( -- 1517
			w - 360 - safe.left - safe.right, -- 1517
			math.max(240, contentW + 76) -- 1517
		) -- 1517
		drawSilkVeil( -- 1518
			uiDraw, -- 1518
			art, -- 1518
			"guide_top_veil", -- 1518
			cx, -- 1518
			cy, -- 1518
			stripW, -- 1518
			30, -- 1518
			guide.urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 1518
			0.68 * alpha, -- 1518
			-1 -- 1518
		) -- 1518
		drawHairline( -- 1519
			uiInkDraw, -- 1519
			art, -- 1519
			"guide_top_line", -- 1519
			cx, -- 1519
			cy + 13, -- 1519
			stripW * 0.56, -- 1519
			guide.urgent and PALETTE.rouge or PALETTE.silkDim, -- 1519
			(guide.urgent and 0.64 or 0.34) * alpha, -- 1519
			false, -- 1519
			2 -- 1519
		) -- 1519
		if hasCue then -- 1519
			local startX = cx - contentW * 0.5 -- 1521
			local cueCol = guide.urgent and PALETTE.rouge or (p.childMode and PALETTE.amber or PALETTE.cyan) -- 1522
			drawBlossomDot( -- 1523
				uiInkDraw, -- 1523
				art, -- 1523
				"guide_cue_dot", -- 1523
				startX + 4, -- 1523
				cy, -- 1523
				8, -- 1523
				cueCol, -- 1523
				0.88 * alpha, -- 1523
				4 -- 1523
			) -- 1523
			texts:put( -- 1524
				"xs", -- 1524
				guide.cue, -- 1524
				startX + 18, -- 1524
				cy, -- 1524
				toColor(guide.urgent and PALETTE.crimsonCore or cueCol), -- 1524
				0.5, -- 1524
				0.5, -- 1524
				"Center", -- 1524
				0, -- 1524
				0.94 * alpha, -- 1524
				0.08 -- 1524
			) -- 1524
			uiInkDraw:drawSegment( -- 1525
				Vec2(startX + 29, cy - 6), -- 1525
				Vec2(startX + 29, cy + 6), -- 1525
				0.65, -- 1525
				toColor(PALETTE.silkDim, 95 * alpha) -- 1525
			) -- 1525
			texts:put( -- 1526
				"xs", -- 1526
				text, -- 1526
				startX + 36, -- 1526
				cy, -- 1526
				toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1526
				0, -- 1526
				0.5, -- 1526
				"Left", -- 1526
				0.6, -- 1526
				0.94 * alpha, -- 1526
				0.08 -- 1526
			) -- 1526
		else -- 1526
			texts:put( -- 1528
				"xs", -- 1528
				text, -- 1528
				cx, -- 1528
				cy, -- 1528
				toColor(guide.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 1528
				0.5, -- 1528
				0.5, -- 1528
				"Center", -- 1528
				0.6, -- 1528
				0.92 * alpha, -- 1528
				0.08 -- 1528
			) -- 1528
		end -- 1528
		return -- 1530
	end -- 1530
	if text ~= self.lastGuideText then -- 1530
		if self.lastGuideText ~= "" then -- 1530
			self.guideChangeT = 0.45 -- 1536
		end -- 1536
		self.lastGuideText = text -- 1538
	end -- 1538
	if self.lastActorRole ~= "" and self.lastActorRole ~= guide.actorRole then -- 1538
		self.roleSwitchT = 1.4 -- 1541
	end -- 1541
	self.lastActorRole = guide.actorRole -- 1543
	local changePop = self.guideChangeT > 0 and math.sin(self.guideChangeT / 0.45 * math.pi) or 0 -- 1545
	local cy = h - topOffset - safe.top - changePop * 3.5 -- 1546
	local isChild = guide.actorRole == "xiaoman" -- 1548
	local roleLabel = isChild and "满 · 小满" or "戍 · 周戍" -- 1549
	local roleAccent = isChild and PALETTE.amber or PALETTE.cyan -- 1550
	local cardAccent = guide.urgent and PALETTE.rouge or roleAccent -- 1551
	local roleW = 84 -- 1552
	local cueW = guide.cue ~= "" and 30 or 0 -- 1553
	local hasSteps = guide.stepProgress ~= nil and guide.stepProgress.total > 1 -- 1554
	local stepCount = hasSteps and math.min(6, guide.stepProgress.total) or 0 -- 1555
	local stepW = hasSteps and stepCount * 12 + 38 or 0 -- 1556
	local maxCardW = math.max(360, w - 410 - safe.left - safe.right) -- 1558
	local segs = self:splitInlineKeySegments(text) -- 1559
	local bucket = "sm" -- 1560
	local fontSize = 18 -- 1561
	local textW = self:measureInlineSegments(segs, fontSize) -- 1562
	local chromeW = 16 + roleW + 10 + cueW + (hasSteps and stepW + 14 or 0) + 18 -- 1563
	if chromeW + textW > maxCardW then -- 1563
		bucket = "xs" -- 1565
		fontSize = 15 -- 1566
		textW = self:measureInlineSegments(segs, fontSize) -- 1567
	end -- 1567
	local cardW = math.min( -- 1569
		maxCardW, -- 1569
		math.max(310, chromeW + textW) -- 1569
	) -- 1569
	local cardH = 40 -- 1570
	local leftX = cx - cardW * 0.5 -- 1571
	local botY = cy - cardH * 0.5 -- 1572
	local fillCol = guide.urgent and Color( -- 1575
		36, -- 1576
		16, -- 1576
		20, -- 1576
		math.floor(234 * alpha + 0.5) -- 1576
	) or Color( -- 1576
		12, -- 1577
		16, -- 1577
		24, -- 1577
		math.floor(226 * alpha + 0.5) -- 1577
	) -- 1577
	local borderCol = toColor(cardAccent, (guide.urgent and 215 or 155) * alpha) -- 1578
	uiDraw:drawRect( -- 1579
		Rect(leftX, botY, cardW, cardH), -- 1579
		fillCol, -- 1579
		1, -- 1579
		borderCol -- 1579
	) -- 1579
	uiInkDraw:drawSegment( -- 1580
		Vec2(leftX + 6, botY + cardH - 1), -- 1580
		Vec2(leftX + cardW - 6, botY + cardH - 1), -- 1580
		0.9, -- 1580
		toColor(PALETTE.moonPale, 70 * alpha) -- 1580
	) -- 1580
	uiDraw:drawRect( -- 1583
		Rect(leftX, botY, 3.5, cardH), -- 1583
		toColor(cardAccent, 242 * alpha) -- 1583
	) -- 1583
	if changePop > 0.02 then -- 1583
		fillRadialGlow( -- 1585
			uiGlow, -- 1585
			leftX + 24, -- 1585
			cy, -- 1585
			56, -- 1585
			24, -- 1585
			toColor(cardAccent, 115 * changePop * alpha), -- 1585
			Color(cardAccent.r, cardAccent.g, cardAccent.b, 0), -- 1585
			12 -- 1585
		) -- 1585
	end -- 1585
	local cursorX = leftX + 12 -- 1589
	local switchPulse = self.roleSwitchT > 0 and 0.5 + 0.5 * math.sin(self.time * 10.5) or 0 -- 1590
	local roleBoxH = 24 -- 1591
	local roleBoxY = cy - roleBoxH * 0.5 -- 1592
	local roleBg = self.roleSwitchT > 0 and toColor(roleAccent, (92 + 68 * switchPulse) * alpha) or Color( -- 1593
		20, -- 1595
		26, -- 1595
		36, -- 1595
		math.floor(218 * alpha + 0.5) -- 1595
	) -- 1595
	uiDraw:drawRect( -- 1596
		Rect(cursorX, roleBoxY, roleW, roleBoxH), -- 1596
		roleBg, -- 1596
		self.roleSwitchT > 0 and 1.5 or 0.9, -- 1596
		toColor(roleAccent, (self.roleSwitchT > 0 and 250 or 195) * alpha) -- 1596
	) -- 1596
	if self.roleSwitchT > 0 then -- 1596
		fillRadialGlow( -- 1598
			uiGlow, -- 1598
			cursorX + roleW * 0.5, -- 1598
			cy, -- 1598
			52, -- 1598
			22, -- 1598
			toColor(roleAccent, 95 * switchPulse * alpha), -- 1598
			Color(roleAccent.r, roleAccent.g, roleAccent.b, 0), -- 1598
			12 -- 1598
		) -- 1598
	end -- 1598
	texts:put( -- 1600
		"xs", -- 1600
		roleLabel, -- 1600
		cursorX + roleW * 0.5, -- 1600
		cy, -- 1600
		toColor(isChild and PALETTE.amberCore or PALETTE.cyanCore), -- 1600
		0.5, -- 1600
		0.5, -- 1600
		"Center", -- 1600
		0.6, -- 1600
		0.98 * alpha, -- 1600
		0.08 -- 1600
	) -- 1600
	cursorX = cursorX + (roleW + 10) -- 1601
	if guide.cue ~= "" then -- 1601
		drawDiamond( -- 1605
			uiInkDraw, -- 1605
			cursorX + 9, -- 1605
			cy, -- 1605
			9.5, -- 1605
			9.5, -- 1605
			Color( -- 1605
				16, -- 1605
				20, -- 1605
				30, -- 1605
				math.floor(215 * alpha + 0.5) -- 1605
			), -- 1605
			1, -- 1605
			toColor(cardAccent, 210 * alpha) -- 1605
		) -- 1605
		texts:put( -- 1606
			"xs", -- 1606
			guide.cue, -- 1606
			cursorX + 9, -- 1606
			cy, -- 1606
			toColor(guide.urgent and PALETTE.crimsonCore or cardAccent), -- 1606
			0.5, -- 1606
			0.5, -- 1606
			"Center", -- 1606
			0, -- 1606
			0.98 * alpha, -- 1606
			0.08 -- 1606
		) -- 1606
		cursorX = cursorX + cueW -- 1607
	end -- 1607
	local textCol = guide.urgent and PALETTE.crimsonCore or PALETTE.textBright -- 1611
	self:drawInlineSegments( -- 1612
		uiInkDraw, -- 1612
		texts, -- 1612
		segs, -- 1612
		cursorX, -- 1612
		cy, -- 1612
		bucket, -- 1612
		fontSize, -- 1612
		cardAccent, -- 1612
		textCol, -- 1612
		alpha, -- 1612
		guide.urgent -- 1612
	) -- 1612
	if hasSteps and guide.stepProgress ~= nil then -- 1612
		local sp = guide.stepProgress -- 1616
		local rightEnd = leftX + cardW - 12 -- 1617
		local stepStr = (tostring(sp.current) .. "/") .. tostring(sp.total) -- 1618
		texts:put( -- 1619
			"xs", -- 1619
			stepStr, -- 1619
			rightEnd, -- 1619
			cy, -- 1619
			toColor(cardAccent), -- 1619
			1, -- 1619
			0.5, -- 1619
			"Right", -- 1619
			0.4, -- 1619
			0.92 * alpha, -- 1619
			0.08 -- 1619
		) -- 1619
		local dotsRight = rightEnd - 28 -- 1620
		local k = 0 -- 1621
		do -- 1621
			k = 0 -- 1622
			while k < stepCount do -- 1622
				local dx = dotsRight - (stepCount - 1 - k) * 12 -- 1623
				local filled = k < sp.current -- 1624
				local current = k == sp.current - 1 -- 1625
				if filled then -- 1625
					drawDiamond( -- 1627
						uiInkDraw, -- 1627
						dx, -- 1627
						cy, -- 1627
						current and 4.2 or 3.4, -- 1627
						current and 4.2 or 3.4, -- 1627
						toColor(cardAccent, 240 * alpha) -- 1627
					) -- 1627
				else -- 1627
					drawDiamond( -- 1629
						uiInkDraw, -- 1629
						dx, -- 1629
						cy, -- 1629
						3.2, -- 1629
						3.2, -- 1629
						Color(0, 0, 0, 0), -- 1629
						0.9, -- 1629
						toColor(PALETTE.silkDim, 145 * alpha) -- 1629
					) -- 1629
				end -- 1629
				k = k + 1 -- 1622
			end -- 1622
		end -- 1622
	end -- 1622
end -- 1466
function NarrativeRenderer.prototype.resolveSpeakerAnchor(self, p, sp) -- 1636
	if sp == "zhoushu" then -- 1636
		if not p.childMode then -- 1636
			return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1639
		end -- 1639
		if p.partner.alive then -- 1639
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 24, depth = p.partner.depth} -- 1642
		end -- 1642
		return nil -- 1644
	end -- 1644
	if sp == "xiaoman" then -- 1644
		if p.childMode then -- 1644
			return {x = p.player.x, y = p.player.y + p.player.h + 22, depth = p.player.depth} -- 1648
		end -- 1648
		if p.carryOn then -- 1648
			return {x = p.player.x - p.player.facing * 10, y = p.player.y + p.player.h + 30, depth = p.player.depth} -- 1651
		end -- 1651
		if p.partner.alive then -- 1651
			return {x = p.partner.x, y = p.partner.y + p.partner.h + 22, depth = p.partner.depth} -- 1658
		end -- 1658
		return {x = p.player.x, y = p.player.y + p.player.h + 24, depth = p.player.depth} -- 1660
	end -- 1660
	if sp == "raider" then -- 1660
		local best -- 1663
		local bestDist = 1000000000 -- 1664
		local i = 0 -- 1665
		do -- 1665
			i = 0 -- 1666
			while i < #p.enemies do -- 1666
				local e = p.enemies[i + 1] -- 1667
				if e.alive then -- 1667
					local d = math.abs(e.x - p.player.x) -- 1669
					if d < bestDist then -- 1669
						bestDist = d -- 1671
						best = {x = e.x, y = e.y + e.h + 22, depth = e.depth or 0} -- 1672
					end -- 1672
				end -- 1672
				i = i + 1 -- 1666
			end -- 1666
		end -- 1666
		return best -- 1676
	end -- 1676
	if sp == "scavenger" then -- 1676
		local sx = p.scavX > 0 and p.scavX or p.ox + 520 -- 1679
		return {x = sx, y = 84, depth = 0} -- 1680
	end -- 1680
	if sp == "guard" and p.room.key == "tower" then -- 1680
		local gx = p.phase == "tower-enter" and p.ox + 490 or p.ox + 605 -- 1683
		return {x = gx, y = 112, depth = 0} -- 1684
	end -- 1684
	return nil -- 1686
end -- 1636
function NarrativeRenderer.prototype.drawBarkBubble(self, uiDraw, uiInkDraw, uiGlow, art, texts, line, anchor, cam, uiScale, w, h, safe, worldPromptActive) -- 1694
	local sp = speakerIdOf(line) -- 1709
	local urgent = line.urgent == true -- 1710
	local accent = ____exports.speakerAccentOf(sp, urgent) -- 1711
	local enterK = math.max( -- 1712
		0, -- 1712
		math.min(1, self.activeLineElapsed / 0.14) -- 1712
	) -- 1712
	local ease = 1 - (1 - enterK) * (1 - enterK) -- 1713
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 1714
	local alpha = (0.28 + 0.72 * ease) * fadeOut -- 1715
	local pt = cam:worldToScreen(anchor.x, anchor.y, anchor.depth) -- 1717
	local scale = math.max(0.25, uiScale) -- 1718
	local rawX = pt.x / scale -- 1719
	local rawY = pt.y / scale + (worldPromptActive and 42 or 0) + (1 - ease) * -6 -- 1720
	local nameLabel = line.who ~= "" and line.who or ____exports.speakerSealOf(sp) -- 1722
	local nameW = visualTextWidth(nameLabel, 15) -- 1723
	local maxBubW = math.min(w - 64 - safe.left - safe.right, 520) -- 1724
	local bodySmW = visualTextWidth(line.text, 18) -- 1725
	local useXs = nameW + bodySmW + 46 > maxBubW -- 1726
	local bodyW = useXs and visualTextWidth(line.text, 15) or bodySmW -- 1727
	local bubW = math.min( -- 1728
		maxBubW, -- 1728
		math.max(180, nameW + bodyW + 48) -- 1728
	) -- 1728
	local bubH = 42 -- 1729
	local minX = bubW * 0.5 + 22 + safe.left -- 1731
	local maxX = w - bubW * 0.5 - 22 - safe.right -- 1732
	local bx = math.max( -- 1733
		minX, -- 1733
		math.min(maxX, rawX) -- 1733
	) -- 1733
	local minY = 98 + safe.bottom -- 1734
	local maxY = h - 118 - safe.top -- 1735
	local by = math.max( -- 1736
		minY, -- 1736
		math.min(maxY, rawY + bubH * 0.5 + 12) -- 1736
	) -- 1736
	self.lastRenderMode = "bark" -- 1738
	self.lastBubbleX = bx -- 1739
	self.lastBubbleY = by -- 1740
	local leftX = bx - bubW * 0.5 -- 1742
	local botY = by - bubH * 0.5 -- 1743
	local topY = by + bubH * 0.5 -- 1744
	fillRadialGlow( -- 1747
		uiGlow, -- 1748
		bx, -- 1749
		by, -- 1750
		bubW * 0.52, -- 1751
		bubH * 0.95, -- 1752
		toColor( -- 1753
			accent, -- 1753
			math.floor(32 * alpha + 0.5) -- 1753
		), -- 1753
		toColor(accent, 0), -- 1754
		10 -- 1755
	) -- 1755
	uiDraw:drawRect( -- 1757
		Rect(leftX, botY, bubW, bubH), -- 1758
		Color( -- 1759
			10, -- 1759
			14, -- 1759
			22, -- 1759
			math.floor(234 * alpha + 0.5) -- 1759
		), -- 1759
		1.15, -- 1760
		toColor( -- 1761
			accent, -- 1761
			math.floor((urgent and 220 or 175) * alpha + 0.5) -- 1761
		) -- 1761
	) -- 1761
	drawHairline( -- 1763
		uiInkDraw, -- 1763
		art, -- 1763
		"bark_top_line", -- 1763
		bx, -- 1763
		topY, -- 1763
		bubW * 0.72, -- 1763
		accent, -- 1763
		0.72 * alpha, -- 1763
		false, -- 1763
		3 -- 1763
	) -- 1763
	local tipX = math.max( -- 1766
		leftX + 18, -- 1766
		math.min(leftX + bubW - 18, rawX) -- 1766
	) -- 1766
	uiDraw:drawPolygon( -- 1767
		{ -- 1768
			Vec2(tipX - 7, botY + 0.5), -- 1768
			Vec2(tipX + 7, botY + 0.5), -- 1768
			Vec2(tipX, botY - 8) -- 1768
		}, -- 1768
		Color( -- 1769
			10, -- 1769
			14, -- 1769
			22, -- 1769
			math.floor(234 * alpha + 0.5) -- 1769
		), -- 1769
		0.9, -- 1770
		toColor( -- 1771
			accent, -- 1771
			math.floor(175 * alpha + 0.5) -- 1771
		) -- 1771
	) -- 1771
	local padX = 14 -- 1775
	local nameX = leftX + padX -- 1776
	local divX = nameX + nameW + 9 -- 1777
	local textX = divX + 10 -- 1778
	texts:put( -- 1779
		"xs", -- 1779
		nameLabel, -- 1779
		nameX, -- 1779
		by, -- 1779
		toColor(urgent and PALETTE.crimsonCore or accent), -- 1779
		0, -- 1779
		0.5, -- 1779
		"Left", -- 1779
		0.8, -- 1779
		0.96 * alpha, -- 1779
		0.08 -- 1779
	) -- 1779
	uiInkDraw:drawSegment( -- 1780
		Vec2(divX, by - 9), -- 1780
		Vec2(divX, by + 9), -- 1780
		0.8, -- 1780
		toColor( -- 1780
			accent, -- 1780
			math.floor(115 * alpha + 0.5) -- 1780
		) -- 1780
	) -- 1780
	texts:put( -- 1781
		useXs and "xs" or "sm", -- 1782
		line.text, -- 1783
		textX, -- 1784
		by, -- 1785
		toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 1786
		0, -- 1787
		0.5, -- 1788
		"Left", -- 1789
		useXs and 0.5 or 0.7, -- 1790
		0.99 * alpha, -- 1791
		0.08 -- 1792
	) -- 1792
end -- 1694
function NarrativeRenderer.prototype.drawNeedleNotePeek(self, uiDraw, uiInkDraw, art, texts, w, h, safe) -- 1799
	local fadeIn = math.min(1, (2.8 - self.notePeekT) / 0.28) -- 1808
	local fadeOut = math.min(1, self.notePeekT / 0.55) -- 1809
	local alpha = math.max( -- 1810
		0, -- 1810
		math.min(1, fadeIn * fadeOut) -- 1810
	) -- 1810
	if alpha <= 0.02 then -- 1810
		return -- 1812
	end -- 1812
	local cardW = 276 -- 1814
	local cardH = 86 -- 1815
	local cx = w - cardW * 0.5 - 28 - safe.right -- 1816
	local cy = h - 134 - safe.top -- 1817
	local lx = cx - cardW * 0.5 -- 1818
	local by = cy - cardH * 0.5 -- 1819
	if not art:tryPlace( -- 1819
		"ink_song_paper", -- 1821
		"note_peek_paper", -- 1821
		cx, -- 1821
		cy, -- 1821
		cardW, -- 1821
		cardH, -- 1821
		{opacity = 0.94 * alpha, layer = 1} -- 1821
	) then -- 1821
		uiDraw:drawRect( -- 1822
			Rect(lx, by, cardW, cardH), -- 1822
			toColor( -- 1822
				PALETTE.xuanPaper, -- 1822
				math.floor(240 * alpha + 0.5) -- 1822
			), -- 1822
			1, -- 1822
			toColor( -- 1822
				PALETTE.rouge, -- 1822
				math.floor(145 * alpha + 0.5) -- 1822
			) -- 1822
		) -- 1822
	end -- 1822
	uiInkDraw:drawRect( -- 1824
		Rect(lx + 6, by + 6, cardW - 12, cardH - 12), -- 1824
		Color(0, 0, 0, 0), -- 1824
		0.8, -- 1824
		toColor( -- 1824
			PALETTE.rouge, -- 1824
			math.floor(118 * alpha + 0.5) -- 1824
		) -- 1824
	) -- 1824
	art:tryPlacePath( -- 1825
		"assets/art/sprites_fe.clip|tower_pouch_note", -- 1825
		"note_peek_pouch", -- 1825
		lx + 34, -- 1825
		cy, -- 1825
		42, -- 1825
		34, -- 1825
		{ -- 1825
			anchorX = 0.5, -- 1826
			anchorY = 0.5, -- 1826
			preserveAspect = true, -- 1826
			smooth = false, -- 1826
			opacity = 0.95 * alpha, -- 1826
			layer = 3 -- 1826
		} -- 1826
	) -- 1826
	local tx = lx + 64 -- 1828
	texts:put( -- 1829
		"xs", -- 1829
		"红布袋 · 托孤手书", -- 1829
		tx, -- 1829
		cy + 22, -- 1829
		toColor(PALETTE.rouge), -- 1829
		0, -- 1829
		0.5, -- 1829
		"Left", -- 1829
		1.2, -- 1829
		0.9 * alpha, -- 1829
		0 -- 1829
	) -- 1829
	texts:put( -- 1830
		"sm", -- 1830
		NEEDLE_NOTE_LINES[1], -- 1830
		tx, -- 1830
		cy - 2, -- 1830
		toColor(PALETTE.xuanInk), -- 1830
		0, -- 1830
		0.5, -- 1830
		"Left", -- 1830
		0.6, -- 1830
		0.96 * alpha, -- 1830
		0 -- 1830
	) -- 1830
	texts:put( -- 1831
		"xs", -- 1831
		"—— " .. NEEDLE_NOTE_LINES[2], -- 1831
		lx + cardW - 16, -- 1831
		cy - 24, -- 1831
		toColor(PALETTE.xuanInkSub), -- 1831
		1, -- 1831
		0.5, -- 1831
		"Right", -- 1831
		1, -- 1831
		0.88 * alpha, -- 1831
		0 -- 1831
	) -- 1831
end -- 1799
function NarrativeRenderer.prototype.drawInteractiveStoryDialog(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, gamepadLayout, safe) -- 1837
	local curId = p:getCurrentStoryDialogId() -- 1850
	local line = dialogueById(curId) -- 1851
	if line == nil then -- 1851
		return -- 1853
	end -- 1853
	self.lastRenderMode = "cinematic" -- 1855
	local cx = w * 0.5 -- 1856
	local touchLift = inputMode == "touch" and 28 or 0 -- 1857
	local cy = 62 + touchLift + safe.bottom * 0.5 -- 1858
	local stepNum = p.storyDialogIdx + 1 -- 1859
	local totalNum = #p.storyDialogIds -- 1860
	local ready = p.storyDialogElapsed >= 0.3 -- 1861
	local rawPrompt = inputMode == "touch" and ((("轻触继续  (" .. tostring(stepNum)) .. "/") .. tostring(totalNum)) .. ")" or ((("按 E / 空格 / 左键 继续  (" .. tostring(stepNum)) .. "/") .. tostring(totalNum)) .. ")" -- 1862
	local promptText = getActiveTarget():adaptHintSentence(rawPrompt, inputMode, gamepadLayout) -- 1865
	local subPulse = ready and 0.7 + 0.3 * math.sin(self.time * 4.2) or 0.35 -- 1866
	____exports.drawCinematicDialoguePanel( -- 1868
		uiDraw, -- 1868
		uiInkDraw, -- 1868
		uiGlow, -- 1868
		art, -- 1868
		texts, -- 1868
		{ -- 1868
			speaker = speakerIdOf(line), -- 1869
			who = line.who, -- 1870
			text = line.text, -- 1871
			subText = promptText, -- 1872
			subAlpha = subPulse, -- 1873
			urgent = line.urgent == true, -- 1874
			alpha = 0.99, -- 1875
			elapsed = p.storyDialogElapsed, -- 1876
			cx = cx, -- 1877
			cy = cy, -- 1878
			maxW = w - 56 - safe.left - safe.right, -- 1879
			slotPrefix = "story_dlg", -- 1880
			pulsePhase = self.time -- 1881
		} -- 1881
	) -- 1881
end -- 1837
function NarrativeRenderer.prototype.drawDiscoveryMarkers(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, cam, uiScale, assistHintsEnabled, inputMode, gamepadLayout, w, h, safe) -- 1888
	local key = p.room.key -- 1904
	local ox = p.ox -- 1905
	local px = p.player.x -- 1906
	local target -- 1907
	if key == "prologue" and p.phase == "prologue-follow" then -- 1907
		if not self.triggeredBeats.opt_pinwheel and math.abs(px - (ox + 125)) <= 165 then -- 1907
			target = {beat = "opt_pinwheel", wx = ox + 125, wy = 76, label = "纸风车"} -- 1911
		elseif not self.triggeredBeats.p3_well and math.abs(px - (ox + 485)) <= 150 then -- 1911
			target = {beat = "p3_well", wx = ox + 485, wy = 68, label = "红绳木桶"} -- 1913
		end -- 1913
	elseif key == "s2-drygoods" then -- 1913
		if self.lastS2BoardOpen and not self.triggeredBeats.opt_shadowdisc and math.abs(px - (ox + 555)) <= 155 then -- 1913
			target = {beat = "opt_shadowdisc", wx = ox + 555, wy = 74, label = "影戏盘"} -- 1917
		elseif not self.triggeredBeats.opt_needlebox and math.abs(px - (ox + 1360)) <= 165 then -- 1917
			target = {beat = "opt_needlebox", wx = ox + 1360, wy = 72, label = "旧针线匣"} -- 1919
		end -- 1919
	elseif key == "outside" and not self.triggeredBeats.opt_shell and math.abs(px - (ox + 890)) <= 160 then -- 1919
		target = {beat = "opt_shell", wx = ox + 890, wy = 78, label = "贝壳风铃"} -- 1922
	elseif key == "forest" and not self.triggeredBeats.opt_hollow and math.abs(px - (ox + 350)) <= 145 then -- 1922
		target = {beat = "opt_hollow", wx = ox + 350, wy = 56, label = "老松树洞"} -- 1924
	elseif key == "tower" and p.phase == "tower-wait" and not self.triggeredBeats.opt_lantern and math.abs(px - (ox + 345)) <= 135 then -- 1924
		target = {beat = "opt_lantern", wx = ox + 345, wy = 74, label = "晓风旧灯"} -- 1926
	end -- 1926
	if target == nil then -- 1926
		return -- 1930
	end -- 1930
	local scale = math.max(0.25, uiScale) -- 1932
	local pt = cam:worldToScreen(target.wx, target.wy, 0) -- 1933
	local sx = math.max( -- 1934
		72 + safe.left, -- 1934
		math.min(w - 72 - safe.right, pt.x / scale) -- 1934
	) -- 1934
	local sy = math.max( -- 1935
		96 + safe.bottom, -- 1935
		math.min( -- 1935
			h - 110 - safe.top, -- 1935
			pt.y / scale + math.sin(self.time * 3) * 3 -- 1935
		) -- 1935
	) -- 1935
	local pulse = 0.65 + 0.35 * math.sin(self.time * 4) -- 1936
	fillRadialGlow( -- 1938
		uiGlow, -- 1938
		sx, -- 1938
		sy, -- 1938
		26, -- 1938
		26, -- 1938
		Color( -- 1938
			246, -- 1938
			208, -- 1938
			134, -- 1938
			math.floor(74 * pulse + 0.5) -- 1938
		), -- 1938
		Color(246, 208, 134, 0), -- 1938
		10 -- 1938
	) -- 1938
	drawBlossomDot( -- 1939
		uiInkDraw, -- 1939
		art, -- 1939
		"disc_glint", -- 1939
		sx, -- 1939
		sy, -- 1939
		10, -- 1939
		PALETTE.amberCore, -- 1939
		0.92 * pulse, -- 1939
		4 -- 1939
	) -- 1939
	local nearEnough = math.abs(px - target.wx) <= 95 -- 1941
	if nearEnough then -- 1941
		local rawTag = assistHintsEnabled and (getActiveTarget():adaptWorldKeyTag("E", inputMode, gamepadLayout) .. " 细看 · ") .. target.label or "细看 · " .. target.label -- 1943
		local tw = visualTextWidth(rawTag, 15) + 28 -- 1946
		drawSilkVeil( -- 1947
			uiDraw, -- 1947
			art, -- 1947
			"disc_tag_veil", -- 1947
			sx, -- 1947
			sy + 24, -- 1947
			tw, -- 1947
			24, -- 1947
			PALETTE.inkWash, -- 1947
			0.78, -- 1947
			1 -- 1947
		) -- 1947
		texts:put( -- 1948
			"xs", -- 1948
			rawTag, -- 1948
			sx, -- 1948
			sy + 24, -- 1948
			toColor(PALETTE.amberCore), -- 1948
			0.5, -- 1948
			0.5, -- 1948
			"Center", -- 1948
			0.6, -- 1948
			0.94, -- 1948
			0.08 -- 1948
		) -- 1948
	end -- 1948
end -- 1888
function NarrativeRenderer.prototype.drawDialogueStrip(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, inputMode, safe, cam, uiScale, worldPromptActive) -- 1958
	if uiScale == nil then -- 1958
		uiScale = 1 -- 1970
	end -- 1970
	if worldPromptActive == nil then -- 1970
		worldPromptActive = false -- 1971
	end -- 1971
	self.lastRenderMode = "none" -- 1973
	local cx = w * 0.5 -- 1974
	local touchLift = inputMode == "touch" and self.letterbox <= 0.4 and 22 or 0 -- 1975
	local cy = (self.letterbox > 0.4 and 46 or 54) + touchLift + safe.bottom * 0.5 -- 1976
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 1976
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 1980
		local capY = cy + 52 -- 1981
		drawSilkVeil( -- 1982
			uiDraw, -- 1982
			art, -- 1982
			"mute_sfx_veil", -- 1982
			cx, -- 1982
			capY, -- 1982
			172, -- 1982
			26, -- 1982
			PALETTE.inkWarm, -- 1982
			0.76 * capAlpha, -- 1982
			0 -- 1982
		) -- 1982
		texts:put( -- 1983
			"xs", -- 1983
			self.muteCaption, -- 1983
			cx, -- 1983
			capY, -- 1983
			toColor(PALETTE.amberCore), -- 1983
			0.5, -- 1983
			0.5, -- 1983
			"Center", -- 1983
			1.4, -- 1983
			0.94 * capAlpha, -- 1983
			0.08 -- 1983
		) -- 1983
	end -- 1983
	if (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-count" then -- 1983
		local done = p.countTick >= GATE_COUNT_END -- 1987
		self.lastRenderMode = "cinematic" -- 1988
		____exports.drawCinematicDialoguePanel( -- 1989
			uiDraw, -- 1989
			uiInkDraw, -- 1989
			uiGlow, -- 1989
			art, -- 1989
			texts, -- 1989
			{ -- 1989
				speaker = done and "xiaoman" or "narrator", -- 1990
				who = done and "小满" or "", -- 1991
				text = done and "……二十了。我往北去了。" or "铁门合拢了。她在门外安静地数着数，等里面的人出来……", -- 1992
				alpha = 0.98, -- 1993
				elapsed = 0.5, -- 1994
				cx = cx, -- 1995
				cy = cy, -- 1996
				maxW = w - 56 - safe.left - safe.right, -- 1997
				slotPrefix = "gate_cnt_dlg", -- 1998
				pulsePhase = self.time -- 1999
			} -- 1999
		) -- 1999
		return -- 2001
	end -- 2001
	if self.activeLine == nil then -- 2001
		return -- 2005
	end -- 2005
	local sp = speakerIdOf(self.activeLine) -- 2008
	local tier = dialogueTierOf(self.activeLine) -- 2009
	if tier == "bark" and self.activeLine.urgent ~= true and self:isCombatHot(p) then -- 2009
		return -- 2013
	end -- 2013
	if tier == "bark" and cam ~= nil then -- 2013
		local anchor = self:resolveSpeakerAnchor(p, sp) -- 2018
		if anchor ~= nil then -- 2018
			self:drawBarkBubble( -- 2020
				uiDraw, -- 2021
				uiInkDraw, -- 2022
				uiGlow, -- 2023
				art, -- 2024
				texts, -- 2025
				self.activeLine, -- 2026
				anchor, -- 2027
				cam, -- 2028
				uiScale, -- 2029
				w, -- 2030
				h, -- 2031
				safe, -- 2032
				worldPromptActive -- 2033
			) -- 2033
			return -- 2035
		end -- 2035
	end -- 2035
	self.lastRenderMode = "cinematic" -- 2040
	local fadeOut = self.activeLineT < 0.18 and math.max(0.25, self.activeLineT / 0.18) or 1 -- 2041
	____exports.drawCinematicDialoguePanel( -- 2042
		uiDraw, -- 2042
		uiInkDraw, -- 2042
		uiGlow, -- 2042
		art, -- 2042
		texts, -- 2042
		{ -- 2042
			speaker = sp, -- 2043
			who = self.activeLine.who, -- 2044
			text = self.activeLine.text, -- 2045
			urgent = self.activeLine.urgent == true, -- 2046
			alpha = fadeOut, -- 2047
			elapsed = self.activeLineElapsed, -- 2048
			cx = cx, -- 2049
			cy = cy, -- 2050
			maxW = w - 56 - safe.left - safe.right, -- 2051
			slotPrefix = "main_dlg", -- 2052
			pulsePhase = self.time -- 2053
		} -- 2053
	) -- 2053
end -- 1958
function NarrativeRenderer.prototype.resolveGuideWithFlash(self, p, assistHintsEnabled, precomputed) -- 2058
	local base = precomputed or resolveObjectiveGuide(p, assistHintsEnabled) -- 2063
	if p.room.key == "tutorial" then -- 2063
		return base -- 2065
	end -- 2065
	if p.flash ~= "" and p.flashT > 0 and not self:isCombatNoiseFlash(p.flash) then -- 2065
		if not assistHintsEnabled then -- 2065
			local cleanFlash = self:stripKeyHintClause(p.flash) -- 2069
			if cleanFlash ~= "" then -- 2069
				local isDanger = (string.find(cleanFlash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "追", nil, true) or 0) - 1 >= 0 -- 2071
				local cue = isDanger and "危" or ((p.room.key == "tower" or p.room.key == "prologue") and "" or (p.childMode and "潜" or "")) -- 2072
				return __TS__ObjectAssign({}, base, {cue = cue, headline = cleanFlash, urgent = isDanger}) -- 2073
			end -- 2073
		elseif not base.urgent then -- 2073
			local isDanger = (string.find(p.flash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "追", nil, true) or 0) - 1 >= 0 -- 2076
			if isDanger or (string.find(p.flash, "受惊", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "缺料", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "改制", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "退回", nil, true) or 0) - 1 >= 0 then -- 2076
				return __TS__ObjectAssign({}, base, {cue = isDanger and "危" or base.cue, headline = p.flash, urgent = isDanger}) -- 2078
			end -- 2078
		end -- 2078
	end -- 2078
	return base -- 2082
end -- 2058
function NarrativeRenderer.prototype.composeGuidanceLine(self, p, assistHintsEnabled) -- 2086
	local g = self:resolveGuideWithFlash(p, assistHintsEnabled) -- 2087
	return {cue = g.cue, text = g.headline, urgent = g.urgent} -- 2088
end -- 2086
function NarrativeRenderer.prototype.composeNarrativeLine(self, p, assistHintsEnabled) -- 2092
	if self.activeLine ~= nil then -- 2092
		local spoken = self.activeLine.who ~= "" and ((self.activeLine.who .. "：「") .. self.activeLine.text) .. "」" or self.activeLine.text -- 2094
		local cue = self.activeLine.who == "周戍" and "兄" or (self.activeLine.who == "小满" and "妹" or "") -- 2097
		return {cue = cue, text = spoken, urgent = self.activeLine.urgent == true} -- 2099
	end -- 2099
	return self:composeGuidanceLine(p, assistHintsEnabled) -- 2101
end -- 2092
function NarrativeRenderer.prototype.drawGateCountOverlay(self, uiDraw, uiInkDraw, art, texts, p, w, h) -- 2104
	local frac = math.min(1, p.countTick / GATE_COUNT_END) -- 2113
	local countNum = gateCountAtTick(p.countTick) -- 2114
	uiDraw:drawRect( -- 2115
		Rect(0, 0, w, h), -- 2115
		Color( -- 2115
			7, -- 2115
			9, -- 2115
			15, -- 2115
			math.floor(78 + frac * 116 + 0.5) -- 2115
		) -- 2115
	) -- 2115
	local cy = h * 0.56 -- 2117
	art:tryPlace( -- 2118
		"ink_petal_mist", -- 2118
		"gate_count_mist", -- 2118
		w * 0.5, -- 2118
		cy, -- 2118
		290, -- 2118
		220, -- 2118
		{ -- 2118
			color = toColor(PALETTE.inkMist), -- 2119
			opacity = 0.34 + frac * 0.2, -- 2119
			layer = 0 -- 2119
		} -- 2119
	) -- 2119
	drawMistCurve( -- 2121
		art, -- 2121
		"gate_count_wisp", -- 2121
		w * 0.5, -- 2121
		cy - 8, -- 2121
		420, -- 2121
		76, -- 2121
		PALETTE.jadeMist, -- 2121
		0.22, -- 2121
		0 -- 2121
	) -- 2121
	local numZh = toChineseUpper(countNum) -- 2123
	texts:put( -- 2124
		"title", -- 2124
		numZh, -- 2124
		w * 0.5, -- 2124
		cy + 8, -- 2124
		toColor(PALETTE.textBright), -- 2124
		0.5, -- 2124
		0.5, -- 2124
		"Center", -- 2124
		12, -- 2124
		0.42 + frac * 0.56, -- 2124
		0.1 -- 2124
	) -- 2124
	drawHairline( -- 2125
		uiInkDraw, -- 2125
		art, -- 2125
		"gate_count_div", -- 2125
		w * 0.5, -- 2125
		cy - 34, -- 2125
		240, -- 2125
		PALETTE.silkDim, -- 2125
		0.62, -- 2125
		true, -- 2125
		2 -- 2125
	) -- 2125
	texts:put( -- 2126
		"sm", -- 2126
		"城外静候 · 默数至二十", -- 2126
		w * 0.5, -- 2126
		cy - 58, -- 2126
		toColor(PALETTE.textMid), -- 2126
		0.5, -- 2126
		0.5, -- 2126
		"Center", -- 2126
		3.4, -- 2126
		0.84, -- 2126
		0.08 -- 2126
	) -- 2126
end -- 2104
function NarrativeRenderer.prototype.drawTowerRegistryCard(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout) -- 2136
	local cardW = 588 -- 2149
	local cardH = 382 -- 2150
	local cx = (w - cardW) * 0.5 -- 2151
	local cy = (h - cardH) * 0.5 + 10 -- 2152
	local midX = w * 0.5 -- 2153
	local midY = cy + cardH * 0.5 -- 2154
	uiDraw:drawRect( -- 2157
		Rect(0, 0, w, h), -- 2157
		Color(7, 9, 15, 174) -- 2157
	) -- 2157
	art:tryPlace( -- 2158
		"ink_frame_mask", -- 2158
		"reg_shadow", -- 2158
		midX, -- 2158
		midY - 6, -- 2158
		cardW + 58, -- 2158
		cardH + 50, -- 2158
		{ -- 2158
			color = toColor(PALETTE.voidDark), -- 2159
			opacity = 0.82, -- 2159
			layer = -1 -- 2159
		} -- 2159
	) -- 2159
	if not art:tryPlace( -- 2159
		"ink_song_paper", -- 2163
		"registry_song_paper", -- 2163
		midX, -- 2163
		midY, -- 2163
		cardW, -- 2163
		cardH, -- 2163
		{opacity = 0.98, layer = 1} -- 2163
	) then -- 2163
		uiDraw:drawRect( -- 2164
			Rect(cx, cy, cardW, cardH), -- 2164
			toColor(PALETTE.xuanPaper, 246), -- 2164
			1, -- 2164
			toColor(PALETTE.silkDim, 180) -- 2164
		) -- 2164
	end -- 2164
	fillRadialGlow( -- 2166
		uiGlow, -- 2166
		midX, -- 2166
		midY + 46, -- 2166
		240, -- 2166
		130, -- 2166
		Color(235, 224, 202, 14), -- 2166
		Color(235, 224, 202, 0), -- 2166
		14 -- 2166
	) -- 2166
	local padX = 46 -- 2169
	local padY = 36 -- 2170
	local inX = cx + padX -- 2171
	local inY = cy + padY -- 2172
	local inW = cardW - padX * 2 -- 2173
	local inH = cardH - padY * 2 -- 2174
	local redSilk = toColor(PALETTE.rouge, 118) -- 2175
	local redSilkFaint = toColor(PALETTE.rouge, 64) -- 2176
	uiInkDraw:drawRect( -- 2178
		Rect(inX, inY, inW, inH), -- 2178
		Color(0, 0, 0, 0), -- 2178
		0.9, -- 2178
		redSilk -- 2178
	) -- 2178
	uiInkDraw:drawRect( -- 2179
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 2179
		Color(0, 0, 0, 0), -- 2179
		0.55, -- 2179
		redSilkFaint -- 2179
	) -- 2179
	local headY = inY + inH - 28 -- 2182
	texts:put( -- 2183
		"md", -- 2183
		"北塔入塔登记簿 · 末页", -- 2183
		inX + 20, -- 2183
		headY, -- 2183
		toColor(PALETTE.xuanInk), -- 2183
		0, -- 2183
		0.5, -- 2183
		"Left", -- 2183
		2.4, -- 2183
		0.94, -- 2183
		0 -- 2183
	) -- 2183
	texts:put( -- 2184
		"xs", -- 2184
		"守望行记", -- 2184
		inX + inW - 20, -- 2184
		headY, -- 2184
		toColor(PALETTE.xuanInkSub), -- 2184
		1, -- 2184
		0.5, -- 2184
		"Right", -- 2184
		2, -- 2184
		0.78, -- 2184
		0 -- 2184
	) -- 2184
	uiInkDraw:drawSegment( -- 2185
		Vec2(inX + 14, headY - 22), -- 2185
		Vec2(inX + inW - 14, headY - 22), -- 2185
		0.85, -- 2185
		redSilk -- 2185
	) -- 2185
	local reunion = #p.endingLines >= 2 and p.endingLines[2] ~= "" or p.storyRoute == "soldier" -- 2188
	local row1Y = headY - 56 -- 2189
	texts:put( -- 2190
		"sm", -- 2190
		"肆拾壹   小满 · 持宁村所铜腰牌与手书 · 已入塔", -- 2190
		inX + 20, -- 2190
		row1Y, -- 2190
		toColor(PALETTE.xuanInk), -- 2190
		0, -- 2190
		0.5, -- 2190
		"Left", -- 2190
		0.8, -- 2190
		0.94, -- 2190
		0 -- 2190
	) -- 2190
	texts:put( -- 2191
		"xs", -- 2192
		reunion and "附注：兄妹并肩抵塔；怀铜腰牌、手书一纸。" or (("附注：" .. NEEDLE_NOTE_LINES[1]) .. " —— ") .. NEEDLE_NOTE_LINES[2], -- 2193
		inX + 20, -- 2194
		row1Y - 28, -- 2195
		toColor(PALETTE.xuanInkSub), -- 2196
		0, -- 2197
		0.5, -- 2198
		"Left", -- 2199
		0.6, -- 2200
		0.88, -- 2201
		0 -- 2202
	) -- 2202
	uiInkDraw:drawSegment( -- 2204
		Vec2(inX + 16, row1Y - 48), -- 2204
		Vec2(inX + inW - 16, row1Y - 48), -- 2204
		0.65, -- 2204
		redSilkFaint -- 2204
	) -- 2204
	local blankY = row1Y - 80 -- 2207
	local pulse = 0.66 + 0.34 * math.sin(self.time * 2.2) -- 2208
	if reunion then -- 2208
		texts:put( -- 2210
			"sm", -- 2210
			"肆拾贰   周戍 · 兄妹同行 · 已入塔", -- 2210
			inX + 20, -- 2210
			blankY, -- 2210
			toColor(PALETTE.xuanInk), -- 2210
			0, -- 2210
			0.5, -- 2210
			"Left", -- 2210
			0.8, -- 2210
			0.94, -- 2210
			0 -- 2210
		) -- 2210
		texts:put( -- 2211
			"xs", -- 2211
			"附注：门内断后脱身，同抵北塔值夜室。", -- 2211
			inX + 20, -- 2211
			blankY - 26, -- 2211
			toColor(PALETTE.xuanInkSub), -- 2211
			0, -- 2211
			0.5, -- 2211
			"Left", -- 2211
			0.6, -- 2211
			0.86, -- 2211
			0 -- 2211
		) -- 2211
	else -- 2211
		texts:put( -- 2213
			"sm", -- 2213
			"肆拾贰", -- 2213
			inX + 20, -- 2213
			blankY, -- 2213
			toColor(PALETTE.rouge), -- 2213
			0, -- 2213
			0.5, -- 2213
			"Left", -- 2213
			1, -- 2213
			0.92, -- 2213
			0 -- 2213
		) -- 2213
		uiInkDraw:drawSegment( -- 2214
			Vec2(inX + 94, blankY - 7), -- 2214
			Vec2(inX + inW - 116, blankY - 7), -- 2214
			0.95, -- 2214
			toColor(PALETTE.xuanInkSub, 155 * pulse) -- 2214
		) -- 2214
		texts:put( -- 2215
			"xs", -- 2215
			"（空行留待）", -- 2215
			inX + inW - 104, -- 2215
			blankY, -- 2215
			toColor(PALETTE.xuanInkSub), -- 2215
			0, -- 2215
			0.5, -- 2215
			"Left", -- 2215
			1, -- 2215
			0.82 * pulse, -- 2215
			0 -- 2215
		) -- 2215
	end -- 2215
	if p.phase == "tower-end" then -- 2215
		local signY = inY + 46 -- 2220
		texts:put( -- 2221
			"banner", -- 2221
			"向西守望", -- 2221
			midX - 18, -- 2221
			signY, -- 2221
			toColor(PALETTE.xuanInk), -- 2221
			0.5, -- 2221
			0.5, -- 2221
			"Center", -- 2221
			6.5, -- 2221
			0.92, -- 2221
			0 -- 2221
		) -- 2221
		drawLoneSeal( -- 2222
			uiInkDraw, -- 2222
			art, -- 2222
			texts, -- 2222
			"reg_lone_seal", -- 2222
			midX + 86, -- 2222
			signY, -- 2222
			22, -- 2222
			42, -- 2222
			"守", -- 2222
			"望", -- 2222
			PALETTE.sealRed, -- 2222
			PALETTE.sealText, -- 2222
			0.92, -- 2222
			4 -- 2222
		) -- 2222
		drawSilkVeil( -- 2224
			uiDraw, -- 2224
			art, -- 2224
			"reg_hint_veil", -- 2224
			midX, -- 2224
			cy - 28, -- 2224
			390, -- 2224
			32, -- 2224
			PALETTE.inkWash, -- 2224
			0.72, -- 2224
			0 -- 2224
		) -- 2224
		local rawEndHint = assistHintsEnabled and (inputMode == "kbm" and "按 E / 左键继续     ·     Esc 暂歇" or "按 E 再次启程     ·     Esc 暂歇") or "Esc 暂歇" -- 2225
		local endHint = getActiveTarget():adaptHintSentence(rawEndHint, inputMode, gamepadLayout) -- 2228
		texts:put( -- 2229
			"xs", -- 2229
			endHint, -- 2229
			midX, -- 2229
			cy - 28, -- 2229
			toColor(PALETTE.textMid), -- 2229
			0.5, -- 2229
			0.5, -- 2229
			"Center", -- 2229
			1.6, -- 2229
			0.92, -- 2229
			0.08 -- 2229
		) -- 2229
	end -- 2229
end -- 2136
function NarrativeRenderer.prototype.drawAreaBanner(self, uiDraw, uiInkDraw, art, texts, roomKey, w, h, safe) -- 2233
	if safe == nil then -- 2233
		safe = ZERO_SAFE_INSETS -- 2241
	end -- 2241
	local theme = themeOf(roomKey) -- 2243
	local t = self.bannerT / math.max(0.1, self.bannerMax) -- 2244
	local alpha = 1 -- 2245
	if t > 0.82 then -- 2245
		alpha = (1 - t) / 0.18 -- 2247
	elseif t < 0.3 then -- 2247
		alpha = t / 0.3 -- 2249
	end -- 2249
	alpha = math.max( -- 2251
		0, -- 2251
		math.min(1, alpha) -- 2251
	) -- 2251
	if alpha <= 0.02 then -- 2251
		return -- 2253
	end -- 2253
	local titleStr = self.customWatermarkTitle ~= "" and self.customWatermarkTitle or theme.titleZh -- 2256
	local subStr = self.customWatermarkSub ~= "" and self.customWatermarkSub or (theme.actCode .. " · ") .. theme.volumeTagZh -- 2257
	local rx = w - 26 - safe.right -- 2258
	local ty = h - 114 - safe.top -- 2259
	local tw = math.max( -- 2260
		visualTextWidth(titleStr, 20), -- 2260
		visualTextWidth(subStr, 14) -- 2260
	) + 34 -- 2260
	local cx = rx - tw * 0.5 + 8 -- 2261
	drawSilkVeil( -- 2263
		uiDraw, -- 2263
		art, -- 2263
		"banner_veil", -- 2263
		cx, -- 2263
		ty - 8, -- 2263
		tw + 16, -- 2263
		48, -- 2263
		PALETTE.inkWash, -- 2263
		0.62 * alpha, -- 2263
		-1 -- 2263
	) -- 2263
	drawHairline( -- 2264
		uiInkDraw, -- 2264
		art, -- 2264
		"banner_line", -- 2264
		cx, -- 2264
		ty - 10, -- 2264
		tw - 12, -- 2264
		PALETTE.silkDim, -- 2264
		0.52 * alpha, -- 2264
		false, -- 2264
		2 -- 2264
	) -- 2264
	local dotCol = (roomKey == "gate" or (string.find(titleStr, "北城门", nil, true) or 0) - 1 >= 0) and PALETTE.rouge or PALETTE.silkLine -- 2265
	drawBlossomDot( -- 2266
		uiInkDraw, -- 2266
		art, -- 2266
		"banner_mid_dot", -- 2266
		rx - tw + 22, -- 2266
		ty + 2, -- 2266
		7, -- 2266
		dotCol, -- 2266
		0.84 * alpha, -- 2266
		4 -- 2266
	) -- 2266
	texts:put( -- 2267
		"sm", -- 2267
		titleStr, -- 2267
		rx, -- 2267
		ty + 2, -- 2267
		toColor(PALETTE.textBright), -- 2267
		1, -- 2267
		0.5, -- 2267
		"Right", -- 2267
		1.4, -- 2267
		0.92 * alpha, -- 2267
		0.08 -- 2267
	) -- 2267
	texts:put( -- 2268
		"xs", -- 2268
		subStr, -- 2268
		rx, -- 2268
		ty - 20, -- 2268
		toColor(PALETTE.textMid), -- 2268
		1, -- 2268
		0.5, -- 2268
		"Right", -- 2268
		1.2, -- 2268
		0.78 * alpha, -- 2268
		0.06 -- 2268
	) -- 2268
end -- 2233
return ____exports -- 2233
