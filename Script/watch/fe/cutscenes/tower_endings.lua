-- [ts]: tower_endings.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 28
local Color = ____Dora.Color -- 28
local Rect = ____Dora.Rect -- 28
local Vec2 = ____Dora.Vec2 -- 28
local ____play = require("Script.watch.play") -- 29
local TOWER_CONFIRM_TICKS = ____play.TOWER_CONFIRM_TICKS -- 29
local ____cuff_shots = require("Script.watch.fe.cutscenes.cuff_shots") -- 34
local CUFF_PALETTE = ____cuff_shots.CUFF_PALETTE -- 34
local drawPatchedCuff = ____cuff_shots.drawPatchedCuff -- 34
local ____dialogues = require("Script.watch.dialogues") -- 36
local NEEDLE_NOTE_LINES = ____dialogues.NEEDLE_NOTE_LINES -- 36
local ____narrative = require("Script.watch.fe.ui.narrative") -- 37
local drawCinematicDialoguePanel = ____narrative.drawCinematicDialoguePanel -- 37
local ____text_layout = require("Script.watch.fe.ui.text_layout") -- 38
local wrapBlock = ____text_layout.wrapBlock -- 38
local ____target = require("Script.watch.target") -- 39
local getActiveTarget = ____target.getActiveTarget -- 39
local ____lowpoly = require("Script.watch.fe.renderer.lowpoly") -- 41
local MING_MATERIALS = ____lowpoly.MING_MATERIALS -- 43
local TOWER_WEST_LAMP_LIGHT = ____lowpoly.TOWER_WEST_LAMP_LIGHT -- 44
local clamp01 = ____lowpoly.clamp01 -- 45
local normalize3 = ____lowpoly.normalize3 -- 46
local shadeSurface = ____lowpoly.shadeSurface -- 47
local smoothstep = ____lowpoly.smoothstep -- 48
local vec3 = ____lowpoly.vec3 -- 49
local ____theme = require("Script.watch.fe.theme") -- 51
local PALETTE = ____theme.PALETTE -- 52
local drawHairline = ____theme.drawHairline -- 54
local drawSilkVeil = ____theme.drawSilkVeil -- 55
local fillGradQuad = ____theme.fillGradQuad -- 56
local fillRadialGlow = ____theme.fillRadialGlow -- 57
local fillVGradRect = ____theme.fillVGradRect -- 58
local lerpRGBA = ____theme.lerpRGBA -- 59
local rgba = ____theme.rgba -- 60
local toColor = ____theme.toColor -- 61
--- 精确对齐后端 tower-knock(36 拍 = 0.6s, 第 0 / 12 拍敲门) 与 8.0 秒配对演出节拍
____exports.TOWER_ENDING_TIMINGS = { -- 91
	knock1Sec = 0, -- 92
	knock2Sec = 0.2, -- 93
	reply1Sec = 0.42, -- 94
	reply2Sec = 0.54, -- 95
	doorOpenSec = 0.6, -- 96
	indoorCutSec = 1.4, -- 97
	row1StartSec = 2.2, -- 98
	row1EndSec = 3.4, -- 99
	pivotStartSec = 3.4, -- 100
	pivotEndSec = 4.2, -- 101
	divergeEndSec = 6.8, -- 102
	holdReadySec = TOWER_CONFIRM_TICKS / 60 -- 103
} -- 103
local TOWER_AUDIO_ROOT = "assets/audio/tower/" -- 106
____exports.TOWER_AUDIO_FILES = { -- 108
	knock1 = TOWER_AUDIO_ROOT .. "door_knock_1.ogg", -- 109
	knock2 = TOWER_AUDIO_ROOT .. "door_knock_2.ogg", -- 110
	reply1 = TOWER_AUDIO_ROOT .. "door_reply_1.ogg", -- 111
	reply2 = TOWER_AUDIO_ROOT .. "door_reply_2.ogg", -- 112
	doorOpen = TOWER_AUDIO_ROOT .. "door_open.ogg", -- 113
	bookOpen = TOWER_AUDIO_ROOT .. "book_open.ogg", -- 114
	brush1 = TOWER_AUDIO_ROOT .. "brush_write_1.ogg", -- 115
	brush2 = TOWER_AUDIO_ROOT .. "brush_write_2.ogg", -- 116
	lampMove = TOWER_AUDIO_ROOT .. "lamp_move.ogg", -- 117
	needlePlace = TOWER_AUDIO_ROOT .. "needle_case_place.ogg", -- 118
	bowlSet = TOWER_AUDIO_ROOT .. "bowl_set.ogg", -- 119
	windCold = TOWER_AUDIO_ROOT .. "tower_wind_cold.ogg", -- 120
	roomWarm = TOWER_AUDIO_ROOT .. "tower_room_warm.ogg", -- 121
	lineXiaomanLamp = TOWER_AUDIO_ROOT .. "line_xiaoman_lamp.ogg", -- 122
	lineZhoushuName = TOWER_AUDIO_ROOT .. "line_zhoushu_name.ogg" -- 123
} -- 123
--- 同机位配对布局真源（基准 1280×720 逻辑坐标系，F03 与 M03 100% 共享）：
-- 保证两版并排对照时门扇、门槛、提灯、西窗、簿页、一/二行基线、悬停笔尖、案沿热碗 0.00 px 偏差。
____exports.TOWER_SHOT_LAYOUT = { -- 130
	refW = 1280, -- 131
	refH = 720, -- 132
	letterboxH = 60, -- 133
	doorCenterX = 640, -- 135
	thresholdY = 168, -- 136
	doorW = 248, -- 137
	doorH = 374, -- 138
	knockHandX = 574, -- 139
	knockHandY = 312, -- 140
	doorLanternX = 710, -- 141
	doorLanternY = 344, -- 142
	westWindowX = 88, -- 144
	westWindowY = 382, -- 145
	westWindowW = 236, -- 146
	westWindowH = 224, -- 147
	deskTopY = 260, -- 148
	lampDeskX = 356, -- 149
	lampDeskY = 332, -- 150
	lampWindowX = 206, -- 151
	lampWindowY = 422, -- 152
	bookX = 416, -- 153
	bookY = 196, -- 154
	bookW = 588, -- 155
	bookH = 386, -- 156
	row1Y = 454, -- 157
	row1SubY = 424, -- 158
	row2Y = 354, -- 159
	row2SubY = 324, -- 160
	brushHoverTipX = 556, -- 161
	brushHoverTipY = 358, -- 162
	needleCaseDeskX = 294, -- 163
	needleCaseDeskY = 204, -- 164
	bowlRimX = 954, -- 165
	bowlRimY = 184, -- 166
	inkstoneX = 1112, -- 167
	inkstoneY = 256 -- 168
} -- 168
local F03_ASK_BROTHER = "「字条上写着周戍——送你出城那人呢？」" -- 230
local F03_ANSWER_BROTHER = "「哥腿伤了，还在城门那头落闩……我数得很慢了，数到二十，门里头就没声了……他会不会回不来了？」" -- 231
local F03_DIALOGUE = "「朝西那盏灯，能留着吗？」" -- 232
local M03_DIALOGUE = "「周戍。」" -- 233
--- F03 拂晓冷室灯光预设（挪灯前），向 TOWER_WEST_LAMP_LIGHT（西窗暖灯）平滑插值
local TOWER_COLD_DAWN_LIGHT = { -- 236
	keyDir = normalize3(vec3(-0.34, 0.72, -0.6)), -- 237
	keyColor = rgba(146, 174, 206, 255), -- 238
	keyStrength = 0.74, -- 239
	rimDir = normalize3(vec3(0.68, 0.44, -0.58)), -- 240
	rimColor = rgba(182, 166, 140, 255), -- 241
	rimStrength = 0.24, -- 242
	ambientColor = rgba(18, 24, 38, 255), -- 243
	fogColor = rgba(16, 22, 34, 255), -- 244
	fogStartZ = 50, -- 245
	fogEndZ = 460, -- 246
	fogMaxAlpha = 0.78, -- 247
	shadowContrast = 0.78 -- 248
} -- 248
local function lerp(a, b, t) -- 251
	return a + (b - a) * t -- 252
end -- 251
local function lerpLightRig(a, b, t) -- 255
	local k = clamp01(t) -- 256
	return { -- 257
		keyDir = normalize3(vec3( -- 258
			lerp(a.keyDir.x, b.keyDir.x, k), -- 259
			lerp(a.keyDir.y, b.keyDir.y, k), -- 260
			lerp(a.keyDir.z, b.keyDir.z, k) -- 261
		)), -- 261
		keyColor = lerpRGBA(a.keyColor, b.keyColor, k), -- 263
		keyStrength = lerp(a.keyStrength, b.keyStrength, k), -- 264
		rimDir = normalize3(vec3( -- 265
			lerp(a.rimDir.x, b.rimDir.x, k), -- 266
			lerp(a.rimDir.y, b.rimDir.y, k), -- 267
			lerp(a.rimDir.z, b.rimDir.z, k) -- 268
		)), -- 268
		rimColor = lerpRGBA(a.rimColor, b.rimColor, k), -- 270
		rimStrength = lerp(a.rimStrength, b.rimStrength, k), -- 271
		ambientColor = lerpRGBA(a.ambientColor, b.ambientColor, k), -- 272
		fogColor = lerpRGBA(a.fogColor, b.fogColor, k), -- 273
		fogStartZ = lerp(a.fogStartZ, b.fogStartZ, k), -- 274
		fogEndZ = lerp(a.fogEndZ, b.fogEndZ, k), -- 275
		fogMaxAlpha = lerp(a.fogMaxAlpha, b.fogMaxAlpha, k), -- 276
		shadowContrast = lerp(a.shadowContrast, b.shadowContrast, k) -- 277
	} -- 277
end -- 255
local function computeScaledAnchors(uiW, uiH, lampProg) -- 281
	local s = math.min(uiW / ____exports.TOWER_SHOT_LAYOUT.refW, uiH / ____exports.TOWER_SHOT_LAYOUT.refH) -- 287
	local ox = (uiW - ____exports.TOWER_SHOT_LAYOUT.refW * s) * 0.5 -- 288
	local oy = (uiH - ____exports.TOWER_SHOT_LAYOUT.refH * s) * 0.5 -- 289
	local lx = lerp(____exports.TOWER_SHOT_LAYOUT.lampDeskX, ____exports.TOWER_SHOT_LAYOUT.lampWindowX, lampProg) -- 290
	local ly = lerp(____exports.TOWER_SHOT_LAYOUT.lampDeskY, ____exports.TOWER_SHOT_LAYOUT.lampWindowY, lampProg) + math.sin(math.pi * lampProg) * 34 -- 291
	return {s = s, ox = ox, oy = oy, anchors = { -- 293
		doorCenterX = ox + ____exports.TOWER_SHOT_LAYOUT.doorCenterX * s, -- 298
		thresholdY = oy + ____exports.TOWER_SHOT_LAYOUT.thresholdY * s, -- 299
		knockHandX = ox + ____exports.TOWER_SHOT_LAYOUT.knockHandX * s, -- 300
		knockHandY = oy + ____exports.TOWER_SHOT_LAYOUT.knockHandY * s, -- 301
		bookX = ox + ____exports.TOWER_SHOT_LAYOUT.bookX * s, -- 302
		bookY = oy + ____exports.TOWER_SHOT_LAYOUT.bookY * s, -- 303
		bookW = ____exports.TOWER_SHOT_LAYOUT.bookW * s, -- 304
		bookH = ____exports.TOWER_SHOT_LAYOUT.bookH * s, -- 305
		row1Y = oy + ____exports.TOWER_SHOT_LAYOUT.row1Y * s, -- 306
		row2Y = oy + ____exports.TOWER_SHOT_LAYOUT.row2Y * s, -- 307
		brushHoverTipX = ox + ____exports.TOWER_SHOT_LAYOUT.brushHoverTipX * s, -- 308
		brushHoverTipY = oy + ____exports.TOWER_SHOT_LAYOUT.brushHoverTipY * s, -- 309
		bowlRimX = ox + ____exports.TOWER_SHOT_LAYOUT.bowlRimX * s, -- 310
		bowlRimY = oy + ____exports.TOWER_SHOT_LAYOUT.bowlRimY * s, -- 311
		lampCurX = ox + lx * s, -- 312
		lampCurY = oy + ly * s -- 313
	}} -- 313
end -- 281
local function deriveStage(seqElapsed, active) -- 318
	if not active then -- 318
		return "idle" -- 320
	end -- 320
	if seqElapsed < ____exports.TOWER_ENDING_TIMINGS.doorOpenSec then -- 320
		return "porch_knock" -- 323
	end -- 323
	if seqElapsed < ____exports.TOWER_ENDING_TIMINGS.indoorCutSec then -- 323
		return "door_open" -- 326
	end -- 326
	if seqElapsed < ____exports.TOWER_ENDING_TIMINGS.pivotStartSec then -- 326
		return "book_row1" -- 329
	end -- 329
	if seqElapsed < ____exports.TOWER_ENDING_TIMINGS.pivotEndSec then -- 329
		return "pivot_hover" -- 332
	end -- 332
	if seqElapsed < ____exports.TOWER_ENDING_TIMINGS.divergeEndSec then -- 332
		return "diverge_action" -- 335
	end -- 335
	return "ending_hold" -- 337
end -- 318
--- 将字符切片数组按进度拼接为前 n 段（避免 Lua 字节切片截断 UTF-8 汉字）
local function joinPrefixTokens(tokens, progress) -- 341
	if progress <= 0 or #tokens == 0 then -- 341
		return "" -- 343
	end -- 343
	local count = math.max( -- 345
		1, -- 345
		math.min( -- 345
			#tokens, -- 345
			math.ceil(progress * #tokens) -- 345
		) -- 345
	) -- 345
	local out = "" -- 346
	local i = 0 -- 347
	do -- 347
		i = 0 -- 348
		while i < count do -- 348
			out = out .. tokens[i + 1] -- 349
			i = i + 1 -- 348
		end -- 348
	end -- 348
	return out -- 351
end -- 341
local ROW1_TOKENS = { -- 354
	"小", -- 354
	"满", -- 354
	"  ", -- 354
	"·", -- 354
	"  ", -- 354
	"已", -- 354
	"收" -- 354
} -- 354
local ROW2_SOLDIER_TOKENS = { -- 355
	"周", -- 355
	"戍", -- 355
	"  ", -- 355
	"·", -- 355
	"  ", -- 355
	"兄", -- 355
	"妹", -- 355
	"同", -- 355
	"行", -- 355
	"  ", -- 355
	"·", -- 355
	"  ", -- 355
	"已", -- 355
	"收" -- 355
} -- 355
local function asRecord(v) -- 357
	if v ~= nil and type(v) == "table" then -- 357
		return v -- 359
	end -- 359
	return nil -- 361
end -- 357
--- 描边椭圆（Dora DrawNode.drawEllipse 仅支持填充，描边用等分折线保证锐利清晰）
local function strokeEllipse(draw, cx, cy, rx, ry, width, color, segments) -- 365
	if segments == nil then -- 365
		segments = 24 -- 373
	end -- 373
	if rx <= 0.5 or ry <= 0.5 or width <= 0.05 then -- 373
		return -- 376
	end -- 376
	local step = math.pi * 2 / segments -- 378
	local prevX = cx + rx -- 379
	local prevY = cy -- 380
	local i = 1 -- 381
	do -- 381
		i = 1 -- 382
		while i <= segments do -- 382
			local ang = i * step -- 383
			local nx = cx + math.cos(ang) * rx -- 384
			local ny = cy + math.sin(ang) * ry -- 385
			draw:drawSegment( -- 386
				Vec2(prevX, prevY), -- 386
				Vec2(nx, ny), -- 386
				width, -- 386
				color -- 386
			) -- 386
			prevX = nx -- 387
			prevY = ny -- 388
			i = i + 1 -- 382
		end -- 382
	end -- 382
end -- 365
local STONE_EDGE_FALLBACK = MING_MATERIALS.mingStoneStep.edge or PALETTE.silkDim -- 392
____exports.TowerEndingsPlugin = __TS__Class() -- 394
local TowerEndingsPlugin = ____exports.TowerEndingsPlugin -- 394
TowerEndingsPlugin.name = "TowerEndingsPlugin" -- 394
function TowerEndingsPlugin.prototype.____constructor(self) -- 394
	self.id = "fe-05-tower-endings" -- 395
	self.active = false -- 397
	self.rehearsalActive = false -- 398
	self.rehearsalRoute = "child" -- 399
	self.activeRoute = "child" -- 400
	self.seqElapsed = 0 -- 402
	self.holdElapsed = 0 -- 403
	self.animTime = 0 -- 404
	self.doorOpened = false -- 407
	self.knockCount = 0 -- 408
	self.replyKnockCount = 0 -- 409
	self.row1Written = false -- 410
	self.row2Written = false -- 411
	self.registryAppendCount = 0 -- 412
	self.staleInputMustRelease = false -- 415
	self.confirmReady = false -- 416
	self.earlyInputBlockedCount = 0 -- 417
	self.rehearsalAcknowledged = false -- 418
	self.lastRoomKey = "" -- 421
	self.indoorRetryCount = 0 -- 423
	self.doorClosedAfterRetry = false -- 424
	self.sessionId = 0 -- 425
	self.lastUiW = 1280 -- 428
	self.lastUiH = 720 -- 429
	self.lastSubtitle = "" -- 430
	self.prevPhase = "" -- 431
	self.loopsActive = false -- 432
	self.npcCuesPlayed = {} -- 433
	self.doorOpenOverlayElapsed = -1 -- 435
end -- 394
function TowerEndingsPlugin.prototype.resolveRoute(self, p, view) -- 438
	if self.rehearsalActive then -- 438
		return self.rehearsalRoute -- 440
	end -- 440
	if view.storyRoute == "soldier" then -- 440
		return "soldier" -- 443
	end -- 443
	if view.storyRoute == "child" then -- 443
		return "child" -- 446
	end -- 446
	local runRec = asRecord(p.run) -- 449
	local ____asRecord_1 = asRecord -- 450
	local ____temp_0 -- 450
	if runRec ~= nil then -- 450
		____temp_0 = runRec.story -- 450
	else -- 450
		____temp_0 = nil -- 450
	end -- 450
	local storyRec = ____asRecord_1(____temp_0) -- 450
	if storyRec ~= nil and storyRec.ending == "reunion" then -- 450
		return "soldier" -- 452
	end -- 452
	return p.childMode and "child" or "soldier" -- 455
end -- 438
function TowerEndingsPlugin.prototype.clearSequenceState(self, keepIndoorDoorOpen) -- 458
	self.active = keepIndoorDoorOpen -- 459
	self.seqElapsed = keepIndoorDoorOpen and ____exports.TOWER_ENDING_TIMINGS.indoorCutSec or 0 -- 460
	self.holdElapsed = 0 -- 461
	self.doorOpened = keepIndoorDoorOpen -- 462
	self.knockCount = keepIndoorDoorOpen and 2 or 0 -- 463
	self.replyKnockCount = keepIndoorDoorOpen and 2 or 0 -- 464
	if not keepIndoorDoorOpen then -- 464
		self.row1Written = false -- 466
		self.row2Written = false -- 467
		self.registryAppendCount = 0 -- 468
	end -- 468
	self.staleInputMustRelease = true -- 470
	self.confirmReady = false -- 471
	self.earlyInputBlockedCount = 0 -- 472
	self.rehearsalAcknowledged = false -- 473
	self.lastSubtitle = "" -- 474
	self.doorOpenOverlayElapsed = -1 -- 475
	self.npcCuesPlayed = {} -- 476
end -- 458
function TowerEndingsPlugin.prototype.startRehearsal(self, route, contract, opts) -- 482
	self.rehearsalActive = true -- 487
	self.rehearsalRoute = route -- 488
	self.activeRoute = route -- 489
	local tag = opts and opts.tag or (route == "child" and "fe05-F03" or "fe05-M03") -- 490
	if contract ~= nil then -- 490
		contract:enterRehearsal(tag) -- 492
		contract:setMockRoute(route) -- 493
	end -- 493
	local isIndoor = (opts and opts.indoorRetry) == true -- 495
	self.sessionId = self.sessionId + 1 -- 496
	self:clearSequenceState(isIndoor) -- 497
	self.active = true -- 498
	self.doorClosedAfterRetry = false -- 499
	if isIndoor then -- 499
		self.indoorRetryCount = self.indoorRetryCount + 1 -- 501
	end -- 501
	if (opts and opts.seekTime) ~= nil then -- 501
		self:seekRehearsal(opts.seekTime) -- 504
	end -- 504
end -- 482
function TowerEndingsPlugin.prototype.seekRehearsal(self, seconds) -- 509
	if not self.rehearsalActive then -- 509
		return -- 511
	end -- 511
	local t = math.max(0, seconds) -- 513
	self.seqElapsed = t -- 514
	self.holdElapsed = math.max(0, t - ____exports.TOWER_ENDING_TIMINGS.divergeEndSec) -- 515
	self.active = true -- 516
	self:syncDerivedMilestones(t, self.activeRoute) -- 517
	self.confirmReady = not self.staleInputMustRelease and t >= ____exports.TOWER_ENDING_TIMINGS.holdReadySec -- 518
end -- 509
function TowerEndingsPlugin.prototype.triggerIndoorRetry(self) -- 522
	if not self.doorOpened and self.seqElapsed < ____exports.TOWER_ENDING_TIMINGS.doorOpenSec then -- 522
		self.doorOpened = true -- 524
	end -- 524
	self.indoorRetryCount = self.indoorRetryCount + 1 -- 526
	self.doorClosedAfterRetry = false -- 527
	self.doorOpened = true -- 528
	self.active = true -- 529
	self.seqElapsed = math.max( -- 530
		____exports.TOWER_ENDING_TIMINGS.indoorCutSec, -- 530
		math.min(self.seqElapsed, ____exports.TOWER_ENDING_TIMINGS.row1StartSec) -- 530
	) -- 530
	self.holdElapsed = 0 -- 531
	self.knockCount = math.max(2, self.knockCount) -- 532
	self.replyKnockCount = math.max(2, self.replyKnockCount) -- 533
	self.staleInputMustRelease = true -- 535
	self.confirmReady = false -- 536
end -- 522
function TowerEndingsPlugin.prototype.stopRehearsal(self, contract) -- 540
	self.rehearsalActive = false -- 541
	self:clearSequenceState(false) -- 542
	self.indoorRetryCount = 0 -- 543
	self.doorClosedAfterRetry = false -- 544
	if contract ~= nil then -- 544
		contract:exitRehearsal() -- 546
	end -- 546
end -- 540
function TowerEndingsPlugin.prototype.getLiveState(self) -- 550
	return {active = self.active, seqElapsed = self.seqElapsed, route = self.activeRoute, confirmReady = self.confirmReady} -- 551
end -- 550
function TowerEndingsPlugin.prototype.getDebugState(self) -- 559
	local route = self.activeRoute -- 560
	local lampProg = route == "child" and smoothstep(5.2, 6.75, self.seqElapsed) or 0 -- 561
	local scaled = computeScaledAnchors(self.lastUiW, self.lastUiH, lampProg) -- 564
	local visualStyle = route == "child" and "lowpoly" or "pixel" -- 565
	local needleOnDesk = route == "soldier" and self.seqElapsed >= 5.55 -- 566
	local twoHandsBowl = route == "soldier" and self.seqElapsed >= 5.95 -- 567
	return { -- 569
		active = self.active, -- 570
		isRehearsal = self.rehearsalActive, -- 571
		route = route, -- 572
		visualStyle = visualStyle, -- 573
		stage = deriveStage(self.seqElapsed, self.active), -- 574
		seqElapsed = self.seqElapsed, -- 575
		holdElapsed = self.holdElapsed, -- 576
		doorOpened = self.doorOpened, -- 577
		knockCount = self.knockCount, -- 578
		replyKnockCount = self.replyKnockCount, -- 579
		row1Written = self.row1Written, -- 580
		row1Name = self.row1Written and "小满" or "", -- 581
		row2Written = self.row2Written, -- 582
		row2Name = self.row2Written and "周戍" or "", -- 583
		row2Blank = not self.row2Written, -- 584
		hasCompletionStamp = false, -- 585
		registryRowCapacity = 2, -- 586
		registryAppendCount = self.registryAppendCount, -- 587
		lampProgress = lampProg, -- 588
		lampAtWestWindow = route == "child" and lampProg >= 0.99, -- 589
		needleCaseOnDesk = needleOnDesk, -- 590
		twoHandsHoldingBowl = twoHandsBowl, -- 591
		staleInputMustRelease = self.staleInputMustRelease, -- 592
		confirmReady = self.confirmReady, -- 593
		earlyInputBlockedCount = self.earlyInputBlockedCount, -- 594
		rehearsalAcknowledged = self.rehearsalAcknowledged, -- 595
		indoorRetryCount = self.indoorRetryCount, -- 596
		doorClosedAfterRetry = self.doorClosedAfterRetry, -- 597
		subtitleText = self.lastSubtitle, -- 598
		anchors = scaled.anchors -- 599
	} -- 599
end -- 559
function TowerEndingsPlugin.prototype.syncRuntimeHook(self) -- 603
	local g = _G -- 604
	local ____temp_8 -- 605
	if g.package ~= nil then -- 605
		____temp_8 = g.package.loaded -- 605
	else -- 605
		____temp_8 = nil -- 605
	end -- 605
	local loaded = ____temp_8 -- 605
	if loaded == nil then -- 605
		return -- 607
	end -- 607
	local rawFe = loaded["watch.fe"] -- 609
	if rawFe ~= nil and type(rawFe) == "table" then -- 609
		local watchFe = rawFe -- 611
		if watchFe.towerEndings ~= self then -- 611
			watchFe.towerEndings = self -- 613
		end -- 613
	end -- 613
end -- 603
function TowerEndingsPlugin.prototype.onBindPlay(self, p, view) -- 620
	self:syncRuntimeHook() -- 621
	self.sessionId = self.sessionId + 1 -- 622
	self.loopsActive = false -- 623
	self.prevPhase = p.phase -- 624
	if self.rehearsalActive then -- 624
		return -- 627
	end -- 627
	local route = self:resolveRoute(p, view) -- 630
	local isTower = p.room.key == "tower" or p.room.key == "xiaoman_journey" and ((string.find(p.phase, "tower-", nil, true) or 0) - 1 == 0 or p.player.x >= 5100) -- 631
	local alreadyCutscenePhase = isTower and (p.phase == "tower-given" or p.phase == "tower-end") -- 633
	local alreadyIndoorPhase = isTower and (p.phase == "tower-enter" or p.phase == "tower-desk" or alreadyCutscenePhase) -- 634
	local sameRunIndoorRetry = isTower and (self.lastRoomKey == "tower" or self.lastRoomKey == "xiaoman_journey") and self.doorOpened and p.run == self.lastRunRef and route == self.activeRoute and (p.checkpoint > 0 or alreadyIndoorPhase) -- 639
	self.activeRoute = route -- 646
	self.lastRoomKey = p.room.key -- 647
	self.lastRunRef = p.run -- 648
	if not isTower then -- 648
		self:clearSequenceState(false) -- 651
		self.indoorRetryCount = 0 -- 652
		self.doorClosedAfterRetry = false -- 653
		return -- 654
	end -- 654
	if sameRunIndoorRetry or alreadyCutscenePhase then -- 654
		self.indoorRetryCount = self.indoorRetryCount + 1 -- 659
		self.doorClosedAfterRetry = false -- 660
		self:clearSequenceState(true) -- 661
		if p.phase == "tower-end" then -- 661
			self.seqElapsed = ____exports.TOWER_ENDING_TIMINGS.divergeEndSec -- 663
			self:syncDerivedMilestones(self.seqElapsed, route) -- 664
		end -- 664
		return -- 666
	end -- 666
	if p.phase == "tower-enter" or p.phase == "tower-desk" then -- 666
		self:clearSequenceState(false) -- 671
		self.doorOpened = true -- 672
		self.replyKnockCount = 2 -- 673
		self.active = false -- 674
		return -- 675
	end -- 675
	self:clearSequenceState(false) -- 679
	self.indoorRetryCount = 0 -- 680
	self.doorClosedAfterRetry = false -- 681
end -- 620
function TowerEndingsPlugin.prototype.update(self, ctx) -- 684
	self:syncRuntimeHook() -- 685
	self.lastUiW = ctx.uiW -- 686
	self.lastUiH = ctx.uiH -- 687
	local p = ctx.p -- 688
	local isTowerLive = p.room.key == "tower" or p.room.key == "xiaoman_journey" and ((string.find(p.phase, "tower-", nil, true) or 0) - 1 == 0 or p.player.x >= 5100) -- 690
	if not self.rehearsalActive and not isTowerLive then -- 690
		if self.loopsActive then -- 690
			ctx.audio:stopLoop("tower_wind_cold", 0.15) -- 694
			ctx.audio:stopLoop("tower_room_warm", 0.15) -- 695
			self.loopsActive = false -- 696
		end -- 696
		self.active = false -- 698
		return -- 699
	end -- 699
	local route = self:resolveRoute(p, ctx.view) -- 702
	self.activeRoute = route -- 703
	if not self.rehearsalActive then -- 703
		self:stepLiveSync(ctx, route) -- 706
	else -- 706
		self:stepRehearsal(ctx, route) -- 708
	end -- 708
	if not self.active then -- 708
		local inInteractiveHall = not self.rehearsalActive and isTowerLive and (p.phase == "tower-enter" or p.phase == "tower-desk") -- 712
		if self.loopsActive and not inInteractiveHall then -- 712
			ctx.audio:stopLoop("tower_wind_cold", 0.15) -- 715
			ctx.audio:stopLoop("tower_room_warm", 0.15) -- 716
			self.loopsActive = false -- 717
		end -- 717
		return -- 719
	end -- 719
	if not ctx.paused and ctx.worldDt > 0 then -- 719
		self.animTime = self.animTime + ctx.worldDt -- 724
		self:syncDerivedMilestones(self.seqElapsed, route) -- 725
		self:syncAudioCues(ctx.audio, ctx, route) -- 726
		self:stepInputGuard(ctx.input) -- 727
	elseif not ctx.paused then -- 727
		self:syncDerivedMilestones(self.seqElapsed, route) -- 730
		self:stepInputGuard(ctx.input) -- 731
	end -- 731
	self.lastSubtitle = self:composeSubtitle(route) -- 734
end -- 684
function TowerEndingsPlugin.prototype.stepLiveSync(self, ctx, route) -- 737
	local p = ctx.p -- 738
	local phase = p.phase -- 739
	local cameFromKnock = self.prevPhase == "tower-knock" -- 740
	local justEnteredKnock = self.prevPhase ~= "tower-knock" and phase == "tower-knock" -- 741
	local justEnteredEnter = self.prevPhase ~= "tower-enter" and phase == "tower-enter" -- 742
	local justEnteredGiven = self.prevPhase ~= "tower-given" and phase == "tower-given" -- 743
	local justEnteredEnd = self.prevPhase ~= "tower-end" and phase == "tower-end" -- 744
	self.prevPhase = phase -- 745
	if phase == "tower-wait" then -- 745
		self.doorOpenOverlayElapsed = -1 -- 749
		self.active = false -- 750
		return -- 751
	end -- 751
	if phase == "tower-enter" then -- 751
		self.doorOpened = true -- 756
		self.replyKnockCount = math.max(2, self.replyKnockCount) -- 757
		if justEnteredEnter and self.indoorRetryCount == 0 and not ctx.paused then -- 757
			local tick = p.ticks -- 759
			self:playTowerOnce( -- 760
				ctx.audio, -- 760
				"reply1", -- 760
				"sfx", -- 760
				____exports.TOWER_AUDIO_FILES.reply1, -- 760
				0.78, -- 760
				"tower:reply:1", -- 760
				tick -- 760
			) -- 760
			self:playTowerOnce( -- 761
				ctx.audio, -- 761
				"reply2", -- 761
				"sfx", -- 761
				____exports.TOWER_AUDIO_FILES.reply2, -- 761
				0.8, -- 761
				"tower:reply:2", -- 761
				tick -- 761
			) -- 761
			self:playTowerOnce( -- 762
				ctx.audio, -- 762
				"door_open", -- 762
				"sfx", -- 762
				____exports.TOWER_AUDIO_FILES.doorOpen, -- 762
				0.84, -- 762
				"tower:door_open", -- 762
				tick -- 762
			) -- 762
			ctx.audio:playLoop( -- 763
				"tower_room_warm", -- 763
				"ambience", -- 763
				____exports.TOWER_AUDIO_FILES.roomWarm, -- 763
				0.28, -- 763
				tick -- 763
			) -- 763
			self.loopsActive = true -- 764
			if cameFromKnock and (ctx.cam.projection == nil or route ~= "child") then -- 764
				self.doorOpenOverlayElapsed = 0 -- 766
			end -- 766
		end -- 766
		if self.doorOpenOverlayElapsed >= 0 then -- 766
			if p.player.x >= p.ox + 520 then -- 766
				self.doorOpenOverlayElapsed = -1 -- 771
			elseif not ctx.paused and ctx.worldDt > 0 then -- 771
				self.doorOpenOverlayElapsed = self.doorOpenOverlayElapsed + ctx.worldDt -- 773
				if self.doorOpenOverlayElapsed >= 0.9 then -- 773
					self.doorOpenOverlayElapsed = -1 -- 775
				end -- 775
			end -- 775
		end -- 775
		self.seqElapsed = math.max(self.seqElapsed, ____exports.TOWER_ENDING_TIMINGS.doorOpenSec) -- 779
		self.active = false -- 780
		self:syncDerivedMilestones(self.seqElapsed, route) -- 781
		return -- 782
	end -- 782
	if phase == "tower-desk" then -- 782
		self.doorOpenOverlayElapsed = -1 -- 787
		self.doorOpened = true -- 788
		self.replyKnockCount = math.max(2, self.replyKnockCount) -- 789
		self.seqElapsed = math.max(self.seqElapsed, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec) -- 790
		self.active = false -- 791
		self:syncDerivedMilestones(self.seqElapsed, route) -- 792
		return -- 793
	end -- 793
	if not self.active then -- 793
		self.active = true -- 797
		self.staleInputMustRelease = ctx.input.interact.held or ctx.input.retry.held or ctx.input.interact.pressed -- 798
		self.confirmReady = false -- 799
	end -- 799
	if justEnteredKnock then -- 799
		self.seqElapsed = p.phaseTick / 60 -- 803
		self.holdElapsed = 0 -- 804
		self.staleInputMustRelease = true -- 805
		self.confirmReady = false -- 806
	elseif justEnteredGiven then -- 806
		self.doorOpened = true -- 808
		self.seqElapsed = math.max(self.seqElapsed, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec) -- 809
	elseif justEnteredEnd then -- 809
		self.doorOpened = true -- 811
		self.seqElapsed = math.max(self.seqElapsed, 3.6 + p.phaseTick / 60) -- 813
	end -- 813
	if not ctx.paused and #ctx.events.rawEvents > 0 then -- 813
		local i = 0 -- 818
		do -- 818
			i = 0 -- 819
			while i < #ctx.events.rawEvents do -- 819
				local ev = ctx.events.rawEvents[i + 1] -- 820
				if ev.name == "knock" then -- 820
					local cnt = type(ev.data.count) == "number" and ev.data.count or self.knockCount + 1 -- 822
					if cnt >= 1 and self.knockCount < 1 then -- 822
						self.knockCount = 1 -- 824
						self:playTowerOnce( -- 825
							ctx.audio, -- 825
							"knock1", -- 825
							"sfx", -- 825
							____exports.TOWER_AUDIO_FILES.knock1, -- 825
							0.88, -- 825
							"tower:knock:1", -- 825
							ev.tick, -- 825
							ev.seq -- 825
						) -- 825
					end -- 825
					if cnt >= 2 and self.knockCount < 2 then -- 825
						self.knockCount = 2 -- 828
						self:playTowerOnce( -- 829
							ctx.audio, -- 829
							"knock2", -- 829
							"sfx", -- 829
							____exports.TOWER_AUDIO_FILES.knock2, -- 829
							0.9, -- 829
							"tower:knock:2", -- 829
							ev.tick, -- 829
							ev.seq -- 829
						) -- 829
					end -- 829
				end -- 829
				i = i + 1 -- 819
			end -- 819
		end -- 819
	end -- 819
	if not ctx.paused and ctx.worldDt > 0 then -- 819
		if phase == "tower-knock" then -- 819
			local ____opt_11 = p.room.story -- 819
			local ____opt_9 = ____opt_11 and ____opt_11.tower -- 819
			local knockTicks = math.max(1, ____opt_9 and ____opt_9.knockTicks or 90) -- 838
			local frac = clamp01(p.phaseTick / knockTicks) -- 839
			local backendSec = math.min(____exports.TOWER_ENDING_TIMINGS.doorOpenSec - 0.001, frac * ____exports.TOWER_ENDING_TIMINGS.doorOpenSec) -- 840
			self.seqElapsed = math.max(self.seqElapsed, backendSec) -- 841
			if self.seqElapsed > ____exports.TOWER_ENDING_TIMINGS.doorOpenSec - 0.001 then -- 841
				self.seqElapsed = ____exports.TOWER_ENDING_TIMINGS.doorOpenSec - 0.001 -- 843
			end -- 843
		else -- 843
			self.seqElapsed = self.seqElapsed + ctx.worldDt -- 846
			if self.seqElapsed >= ____exports.TOWER_ENDING_TIMINGS.divergeEndSec then -- 846
				self.holdElapsed = self.holdElapsed + ctx.worldDt -- 848
			end -- 848
		end -- 848
	end -- 848
	if self.indoorRetryCount > 0 and not self.doorOpened then -- 848
		self.doorClosedAfterRetry = true -- 854
	end -- 854
	self:syncDerivedMilestones(self.seqElapsed, route) -- 856
end -- 737
function TowerEndingsPlugin.prototype.stepRehearsal(self, ctx, route) -- 859
	self.active = true -- 860
	if not ctx.paused and ctx.worldDt > 0 then -- 860
		self.seqElapsed = self.seqElapsed + ctx.worldDt -- 862
		if self.seqElapsed >= ____exports.TOWER_ENDING_TIMINGS.divergeEndSec then -- 862
			self.holdElapsed = self.holdElapsed + ctx.worldDt -- 864
		end -- 864
	end -- 864
	if self.indoorRetryCount > 0 and not self.doorOpened then -- 864
		self.doorClosedAfterRetry = true -- 868
	end -- 868
	self:syncDerivedMilestones(self.seqElapsed, route) -- 870
end -- 859
function TowerEndingsPlugin.prototype.syncDerivedMilestones(self, t, route) -- 873
	if t >= ____exports.TOWER_ENDING_TIMINGS.knock1Sec and self.knockCount < 1 then -- 873
		self.knockCount = 1 -- 875
	end -- 875
	if t >= ____exports.TOWER_ENDING_TIMINGS.knock2Sec and self.knockCount < 2 then -- 875
		self.knockCount = 2 -- 878
	end -- 878
	if t >= ____exports.TOWER_ENDING_TIMINGS.reply1Sec and self.replyKnockCount < 1 then -- 878
		self.replyKnockCount = 1 -- 881
	end -- 881
	if t >= ____exports.TOWER_ENDING_TIMINGS.reply2Sec and self.replyKnockCount < 2 then -- 881
		self.replyKnockCount = 2 -- 884
	end -- 884
	if t >= ____exports.TOWER_ENDING_TIMINGS.doorOpenSec then -- 884
		self.doorOpened = true -- 887
	end -- 887
	if t >= ____exports.TOWER_ENDING_TIMINGS.row1StartSec and not self.row1Written then -- 887
		self.row1Written = true -- 891
		self.registryAppendCount = self.registryAppendCount + 1 -- 892
	end -- 892
	if route == "soldier" and t >= 4.6 and not self.row2Written then -- 892
		self.row2Written = true -- 895
		self.registryAppendCount = self.registryAppendCount + 1 -- 896
	end -- 896
	if route == "child" and self.row2Written then -- 896
		self.row2Written = false -- 900
		self.registryAppendCount = self.row1Written and 1 or 0 -- 901
	end -- 901
end -- 873
function TowerEndingsPlugin.prototype.stepInputGuard(self, input) -- 905
	local keyHeld = input.interact.held or input.retry.held -- 906
	local keyPressed = input.interact.pressed or input.retry.pressed -- 907
	local readyTime = self.seqElapsed >= ____exports.TOWER_ENDING_TIMINGS.holdReadySec -- 908
	if self.staleInputMustRelease then -- 908
		if not keyHeld then -- 908
			self.staleInputMustRelease = false -- 912
		elseif keyPressed then -- 912
			self.earlyInputBlockedCount = self.earlyInputBlockedCount + 1 -- 914
		end -- 914
		self.confirmReady = false -- 916
		return -- 917
	end -- 917
	if not readyTime then -- 917
		if keyPressed then -- 917
			self.earlyInputBlockedCount = self.earlyInputBlockedCount + 1 -- 922
			self.staleInputMustRelease = keyHeld -- 923
		end -- 923
		self.confirmReady = false -- 925
		return -- 926
	end -- 926
	self.confirmReady = true -- 929
	if self.rehearsalActive and keyPressed then -- 929
		self.rehearsalAcknowledged = true -- 931
	end -- 931
end -- 905
function TowerEndingsPlugin.prototype.playTowerOnce(self, audio, tag, track, path, volume, cueId, tick, seq) -- 935
	if seq == nil then -- 935
		seq = -1 -- 943
	end -- 943
	local dedupeKey = (("tower:s" .. tostring(self.sessionId)) .. ":") .. tag -- 945
	audio:playOnce( -- 946
		dedupeKey, -- 946
		track, -- 946
		path, -- 946
		volume, -- 946
		cueId, -- 946
		tick, -- 946
		seq -- 946
	) -- 946
end -- 935
function TowerEndingsPlugin.prototype.syncAudioCues(self, audio, ctx, route) -- 949
	local t = self.seqElapsed -- 950
	local tick = ctx.p.ticks -- 951
	local indoorK = smoothstep(____exports.TOWER_ENDING_TIMINGS.doorOpenSec, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec + 0.5, t) -- 952
	self.loopsActive = true -- 955
	audio:playLoop( -- 956
		"tower_wind_cold", -- 956
		"wind", -- 956
		____exports.TOWER_AUDIO_FILES.windCold, -- 956
		lerp(0.36, 0.14, indoorK), -- 956
		tick -- 956
	) -- 956
	if indoorK > 0.05 then -- 956
		audio:playLoop( -- 958
			"tower_room_warm", -- 958
			"ambience", -- 958
			____exports.TOWER_AUDIO_FILES.roomWarm, -- 958
			lerp(0.06, 0.34, indoorK), -- 958
			tick -- 958
		) -- 958
	end -- 958
	if self.indoorRetryCount == 0 then -- 958
		if t >= ____exports.TOWER_ENDING_TIMINGS.knock1Sec then -- 958
			self:playTowerOnce( -- 964
				audio, -- 964
				"knock1", -- 964
				"sfx", -- 964
				____exports.TOWER_AUDIO_FILES.knock1, -- 964
				0.88, -- 964
				"tower:knock:1", -- 964
				tick -- 964
			) -- 964
		end -- 964
		if t >= ____exports.TOWER_ENDING_TIMINGS.knock2Sec then -- 964
			self:playTowerOnce( -- 967
				audio, -- 967
				"knock2", -- 967
				"sfx", -- 967
				____exports.TOWER_AUDIO_FILES.knock2, -- 967
				0.9, -- 967
				"tower:knock:2", -- 967
				tick -- 967
			) -- 967
		end -- 967
		if t >= ____exports.TOWER_ENDING_TIMINGS.reply1Sec then -- 967
			self:playTowerOnce( -- 970
				audio, -- 970
				"reply1", -- 970
				"sfx", -- 970
				____exports.TOWER_AUDIO_FILES.reply1, -- 970
				0.78, -- 970
				"tower:reply:1", -- 970
				tick -- 970
			) -- 970
		end -- 970
		if t >= 0.5 and not self.npcCuesPlayed.guard_step then -- 970
			self.npcCuesPlayed.guard_step = true -- 973
			audio:playNpcCue( -- 974
				"tower:guard_step", -- 974
				"assets/audio/npc/guard_step.ogg", -- 974
				0.64, -- 974
				0.14, -- 974
				500, -- 974
				"sfx" -- 974
			) -- 974
		end -- 974
		if t >= ____exports.TOWER_ENDING_TIMINGS.reply2Sec then -- 974
			self:playTowerOnce( -- 977
				audio, -- 977
				"reply2", -- 977
				"sfx", -- 977
				____exports.TOWER_AUDIO_FILES.reply2, -- 977
				0.8, -- 977
				"tower:reply:2", -- 977
				tick -- 977
			) -- 977
		end -- 977
		if t >= ____exports.TOWER_ENDING_TIMINGS.doorOpenSec then -- 977
			self:playTowerOnce( -- 980
				audio, -- 980
				"door_open", -- 980
				"sfx", -- 980
				____exports.TOWER_AUDIO_FILES.doorOpen, -- 980
				0.84, -- 980
				"tower:door_open", -- 980
				tick -- 980
			) -- 980
		end -- 980
	end -- 980
	if t >= 1.5 then -- 980
		self:playTowerOnce( -- 985
			audio, -- 985
			"book_open", -- 985
			"sfx", -- 985
			____exports.TOWER_AUDIO_FILES.bookOpen, -- 985
			0.82, -- 985
			"tower:book_open", -- 985
			tick -- 985
		) -- 985
	end -- 985
	if t >= ____exports.TOWER_ENDING_TIMINGS.row1StartSec then -- 985
		self:playTowerOnce( -- 988
			audio, -- 988
			"brush1", -- 988
			"sfx", -- 988
			____exports.TOWER_AUDIO_FILES.brush1, -- 988
			0.8, -- 988
			"tower:brush:row1", -- 988
			tick -- 988
		) -- 988
	end -- 988
	if t >= 4.05 and not self.npcCuesPlayed.pour_bowl then -- 988
		self.npcCuesPlayed.pour_bowl = true -- 991
		audio:playNpcCue( -- 992
			"tower:pour_bowl", -- 992
			"assets/audio/npc/tower_pour_bowl.ogg", -- 992
			0.58, -- 992
			0.24, -- 992
			500, -- 992
			"sfx" -- 992
		) -- 992
	end -- 992
	if route == "child" then -- 992
		if t >= 4.35 then -- 992
			self:playTowerOnce( -- 997
				audio, -- 997
				"f03_line", -- 997
				"voice", -- 997
				____exports.TOWER_AUDIO_FILES.lineXiaomanLamp, -- 997
				0.86, -- 997
				"tower:f03:line_lamp", -- 997
				tick -- 997
			) -- 997
		end -- 997
		if t >= 4.45 then -- 997
			self:playTowerOnce( -- 1000
				audio, -- 1000
				"f03_bowl", -- 1000
				"sfx", -- 1000
				____exports.TOWER_AUDIO_FILES.bowlSet, -- 1000
				0.8, -- 1000
				"tower:bowl_set", -- 1000
				tick -- 1000
			) -- 1000
		end -- 1000
		if t >= 5.05 and not self.npcCuesPlayed.window_open then -- 1000
			self.npcCuesPlayed.window_open = true -- 1003
			audio:playNpcCue( -- 1004
				"tower:window_open", -- 1004
				"assets/audio/npc/tower_window_open.ogg", -- 1004
				0.62, -- 1004
				-0.32, -- 1004
				500, -- 1004
				"sfx" -- 1004
			) -- 1004
		end -- 1004
		if t >= 5.2 then -- 1004
			self:playTowerOnce( -- 1007
				audio, -- 1007
				"f03_lamp", -- 1007
				"sfx", -- 1007
				____exports.TOWER_AUDIO_FILES.lampMove, -- 1007
				0.82, -- 1007
				"tower:f03:lamp_move", -- 1007
				tick -- 1007
			) -- 1007
		end -- 1007
	else -- 1007
		if t >= 4.28 then -- 1007
			self:playTowerOnce( -- 1011
				audio, -- 1011
				"m03_line", -- 1011
				"voice", -- 1011
				____exports.TOWER_AUDIO_FILES.lineZhoushuName, -- 1011
				0.9, -- 1011
				"tower:m03:line_name", -- 1011
				tick -- 1011
			) -- 1011
		end -- 1011
		if t >= 4.62 then -- 1011
			self:playTowerOnce( -- 1014
				audio, -- 1014
				"brush2", -- 1014
				"sfx", -- 1014
				____exports.TOWER_AUDIO_FILES.brush2, -- 1014
				0.82, -- 1014
				"tower:brush:row2", -- 1014
				tick -- 1014
			) -- 1014
		end -- 1014
		if t >= 5.55 then -- 1014
			self:playTowerOnce( -- 1017
				audio, -- 1017
				"m03_needle", -- 1017
				"sfx", -- 1017
				____exports.TOWER_AUDIO_FILES.needlePlace, -- 1017
				0.8, -- 1017
				"tower:m03:needle_place", -- 1017
				tick -- 1017
			) -- 1017
		end -- 1017
		if t >= 6.02 then -- 1017
			self:playTowerOnce( -- 1020
				audio, -- 1020
				"m03_bowl", -- 1020
				"sfx", -- 1020
				____exports.TOWER_AUDIO_FILES.bowlSet, -- 1020
				0.82, -- 1020
				"tower:bowl_set", -- 1020
				tick -- 1020
			) -- 1020
		end -- 1020
	end -- 1020
end -- 949
function TowerEndingsPlugin.prototype.composeSubtitle(self, route) -- 1025
	local t = self.seqElapsed -- 1026
	if t < ____exports.TOWER_ENDING_TIMINGS.reply1Sec then -- 1026
		return "[两下轻敲]  门外厚木上传来两声轻敲。" -- 1028
	end -- 1028
	if t < ____exports.TOWER_ENDING_TIMINGS.doorOpenSec then -- 1028
		return "[门内回敲]  静默一息，门后轻轻回敲两声。" -- 1031
	end -- 1031
	if t < ____exports.TOWER_ENDING_TIMINGS.indoorCutSec then -- 1031
		return route == "child" and "守卒推门提灯，暖光先照见她怀里的红布袋与铜腰牌。" or "守卒推门提灯，周戍牵小满一同跨过门槛。" -- 1034
	end -- 1034
	if t < ____exports.TOWER_ENDING_TIMINGS.row1StartSec then -- 1034
		return route == "child" and "她把红布袋、铜腰牌与纸条摊在案前，守卒展开收籍末页。" or "两人站在值夜室内，守卒摊开收籍末页。" -- 1039
	end -- 1039
	if t < ____exports.TOWER_ENDING_TIMINGS.pivotStartSec then -- 1039
		if route == "child" then -- 1039
			return t < 2.55 and F03_ASK_BROTHER or F03_ANSWER_BROTHER -- 1045
		end -- 1045
		return "守卒蘸墨提笔，在第一行写下「小满」。" -- 1047
	end -- 1047
	if t < ____exports.TOWER_ENDING_TIMINGS.pivotEndSec then -- 1047
		return route == "child" and F03_ANSWER_BROTHER or "笔尖停在第二行上方。" -- 1050
	end -- 1050
	if route == "child" then -- 1050
		if t < 6.7 then -- 1050
			return F03_DIALOGUE -- 1054
		end -- 1054
		return "" -- 1056
	end -- 1056
	if t < 5.45 then -- 1056
		return M03_DIALOGUE -- 1059
	end -- 1059
	if t < 6.85 then -- 1059
		return "守卒写满第二行。小满取下红布袋轻放案上，两只手端起热碗。" -- 1062
	end -- 1062
	return "" -- 1064
end -- 1025
function TowerEndingsPlugin.prototype.drawCutsceneOverlay(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 1069
	local live3D = not self.rehearsalActive and ctx.cam.projection ~= nil and self.activeRoute == "child" -- 1076
	if not self.active then -- 1076
		if not live3D and not self.rehearsalActive and (ctx.p.room.key == "tower" or ctx.p.room.key == "xiaoman_journey") and ctx.p.phase == "tower-enter" and self.doorOpenOverlayElapsed >= 0 then -- 1076
			local u = clamp01(self.doorOpenOverlayElapsed / 0.9) -- 1080
			local fade = 1 - smoothstep(0.28, 1, u) -- 1081
			if fade > 0.02 then -- 1081
				local route = self.activeRoute -- 1083
				local openK = smoothstep(0, 0.55, u) -- 1084
				local cx = ctx.uiW * 0.5 -- 1085
				local cy = ctx.uiH * 0.46 -- 1086
				uiDraw:drawRect( -- 1087
					Rect(0, 0, ctx.uiW, ctx.uiH), -- 1087
					Color( -- 1087
						8, -- 1087
						10, -- 1087
						16, -- 1087
						math.floor(145 * fade + 0.5) -- 1087
					) -- 1087
				) -- 1087
				fillRadialGlow( -- 1088
					uiGlow, -- 1089
					cx + 42 * (1 - openK), -- 1090
					cy + 16, -- 1091
					ctx.uiW * (0.26 + 0.18 * openK), -- 1092
					ctx.uiH * (0.34 + 0.16 * openK), -- 1093
					Color( -- 1094
						248, -- 1094
						212, -- 1094
						144, -- 1094
						math.floor(128 * fade + 0.5) -- 1094
					), -- 1094
					Color(220, 154, 72, 0), -- 1095
					18 -- 1096
				) -- 1096
				self:drawMingLantern( -- 1098
					uiInkDraw, -- 1098
					uiGlow, -- 1098
					cx + 66 - openK * 24, -- 1098
					cy + 28, -- 1098
					1.05, -- 1098
					fade * (0.45 + 0.55 * openK), -- 1098
					1 -- 1098
				) -- 1098
				local cap = route == "child" and "守卒推门提灯，探身望向门外。" or "守卒推门提灯，暖光洒向门槛前的兄妹。" -- 1099
				drawSilkVeil( -- 1102
					uiDraw, -- 1102
					uiArt, -- 1102
					"tower_door_open_veil", -- 1102
					cx, -- 1102
					ctx.uiH - 86, -- 1102
					560, -- 1102
					38, -- 1102
					PALETTE.inkWarm, -- 1102
					0.78 * fade, -- 1102
					2 -- 1102
				) -- 1102
				ctx.texts:put( -- 1103
					"sm", -- 1103
					cap, -- 1103
					cx, -- 1103
					ctx.uiH - 86, -- 1103
					toColor(PALETTE.amberCore), -- 1103
					0.5, -- 1103
					0.5, -- 1103
					"Center", -- 1103
					1, -- 1103
					fade, -- 1103
					0.08 -- 1103
				) -- 1103
			end -- 1103
		end -- 1103
		return false -- 1106
	end -- 1106
	local route = self.activeRoute -- 1109
	local t = self.seqElapsed -- 1110
	local lampProg = route == "child" and smoothstep(5.2, 6.75, t) or 0 -- 1111
	local scaled = computeScaledAnchors(ctx.uiW, ctx.uiH, lampProg) -- 1112
	local s = scaled.s -- 1113
	local ox = scaled.ox -- 1114
	local oy = scaled.oy -- 1115
	if live3D then -- 1115
		local barH = math.floor(52 * s + 0.5) -- 1119
		uiInkDraw:drawRect( -- 1120
			Rect(0, ctx.uiH - barH, ctx.uiW, barH), -- 1120
			Color(7, 9, 14, 232) -- 1120
		) -- 1120
		uiInkDraw:drawRect( -- 1121
			Rect(0, 0, ctx.uiW, barH), -- 1121
			Color(7, 9, 14, 232) -- 1121
		) -- 1121
		uiInkDraw:drawSegment( -- 1122
			Vec2(0, ctx.uiH - barH), -- 1122
			Vec2(ctx.uiW, ctx.uiH - barH), -- 1122
			0.8, -- 1122
			toColor(PALETTE.silkDim, 74) -- 1122
		) -- 1122
		uiInkDraw:drawSegment( -- 1123
			Vec2(0, barH), -- 1123
			Vec2(ctx.uiW, barH), -- 1123
			0.8, -- 1123
			toColor(PALETTE.silkDim, 74) -- 1123
		) -- 1123
		self:drawDialogueSubtitle( -- 1124
			uiDraw, -- 1124
			uiInkDraw, -- 1124
			uiArt, -- 1124
			ctx, -- 1124
			route, -- 1124
			s, -- 1124
			barH -- 1124
		) -- 1124
		return true -- 1125
	end -- 1125
	uiDraw:drawRect( -- 1129
		Rect(0, 0, ctx.uiW, ctx.uiH), -- 1129
		Color(8, 10, 16, 255) -- 1129
	) -- 1129
	if t < ____exports.TOWER_ENDING_TIMINGS.indoorCutSec then -- 1129
		self:drawAct1PorchAndDoor( -- 1133
			uiDraw, -- 1133
			uiInkDraw, -- 1133
			uiArt, -- 1133
			uiGlow, -- 1133
			ctx, -- 1133
			route, -- 1133
			s, -- 1133
			ox, -- 1133
			oy -- 1133
		) -- 1133
		local fadeOut = smoothstep(1.22, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec, t) -- 1135
		if fadeOut > 0.01 then -- 1135
			uiInkDraw:drawRect( -- 1137
				Rect(0, 0, ctx.uiW, ctx.uiH), -- 1137
				Color( -- 1137
					8, -- 1137
					10, -- 1137
					16, -- 1137
					math.floor(230 * fadeOut + 0.5) -- 1137
				) -- 1137
			) -- 1137
		end -- 1137
	else -- 1137
		self:drawAct2And3Guardroom( -- 1141
			uiDraw, -- 1141
			uiInkDraw, -- 1141
			uiArt, -- 1141
			uiGlow, -- 1141
			ctx, -- 1141
			route, -- 1141
			lampProg, -- 1141
			s, -- 1141
			ox, -- 1141
			oy -- 1141
		) -- 1141
		local fadeIn = 1 - smoothstep(____exports.TOWER_ENDING_TIMINGS.indoorCutSec, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec + 0.24, t) -- 1142
		if fadeIn > 0.01 then -- 1142
			uiInkDraw:drawRect( -- 1144
				Rect(0, 0, ctx.uiW, ctx.uiH), -- 1144
				Color( -- 1144
					8, -- 1144
					10, -- 1144
					16, -- 1144
					math.floor(220 * fadeIn + 0.5) -- 1144
				) -- 1144
			) -- 1144
		end -- 1144
	end -- 1144
	local barH = math.floor(____exports.TOWER_SHOT_LAYOUT.letterboxH * s + 0.5) -- 1149
	uiInkDraw:drawRect( -- 1150
		Rect(0, ctx.uiH - barH, ctx.uiW, barH), -- 1150
		Color(7, 9, 14, 248) -- 1150
	) -- 1150
	uiInkDraw:drawRect( -- 1151
		Rect(0, 0, ctx.uiW, barH), -- 1151
		Color(7, 9, 14, 248) -- 1151
	) -- 1151
	uiInkDraw:drawSegment( -- 1152
		Vec2(0, ctx.uiH - barH), -- 1152
		Vec2(ctx.uiW, ctx.uiH - barH), -- 1152
		0.9, -- 1152
		toColor(PALETTE.silkDim, 82) -- 1152
	) -- 1152
	uiInkDraw:drawSegment( -- 1153
		Vec2(0, barH), -- 1153
		Vec2(ctx.uiW, barH), -- 1153
		0.9, -- 1153
		toColor(PALETTE.silkDim, 82) -- 1153
	) -- 1153
	self:drawDialogueSubtitle( -- 1156
		uiDraw, -- 1156
		uiInkDraw, -- 1156
		uiArt, -- 1156
		ctx, -- 1156
		route, -- 1156
		s, -- 1156
		barH -- 1156
	) -- 1156
	return true -- 1158
end -- 1069
function TowerEndingsPlugin.prototype.drawAct1PorchAndDoor(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, route, s, ox, oy) -- 1163
	local t = self.seqElapsed -- 1174
	local isLowpoly = route == "child" -- 1175
	local openK = smoothstep(____exports.TOWER_ENDING_TIMINGS.doorOpenSec, 1.24, t) -- 1176
	local doorCx = ox + ____exports.TOWER_SHOT_LAYOUT.doorCenterX * s -- 1177
	local threshY = oy + ____exports.TOWER_SHOT_LAYOUT.thresholdY * s -- 1178
	local doorW = ____exports.TOWER_SHOT_LAYOUT.doorW * s -- 1179
	local doorH = ____exports.TOWER_SHOT_LAYOUT.doorH * s -- 1180
	local doorL = doorCx - doorW * 0.5 -- 1181
	local doorR = doorCx + doorW * 0.5 -- 1182
	local k1Pulse = math.exp(-((t - ____exports.TOWER_ENDING_TIMINGS.knock1Sec) / 0.055) ^ 2) -- 1185
	local k2Pulse = math.exp(-((t - ____exports.TOWER_ENDING_TIMINGS.knock2Sec) / 0.055) ^ 2) -- 1186
	local r1Pulse = math.exp(-((t - ____exports.TOWER_ENDING_TIMINGS.reply1Sec) / 0.06) ^ 2) -- 1187
	local r2Pulse = math.exp(-((t - ____exports.TOWER_ENDING_TIMINGS.reply2Sec) / 0.06) ^ 2) -- 1188
	local doorShakeX = (k1Pulse + k2Pulse) * 2.4 * s * math.sin(t * 95) + (r1Pulse + r2Pulse) * 1.4 * s * math.sin(t * 80) -- 1189
	if isLowpoly then -- 1189
		local light = lerpLightRig(TOWER_COLD_DAWN_LIGHT, TOWER_WEST_LAMP_LIGHT, openK * 0.62) -- 1194
		fillVGradRect( -- 1195
			uiDraw, -- 1196
			0, -- 1196
			0, -- 1196
			ctx.uiW, -- 1196
			ctx.uiH, -- 1196
			Color(12, 16, 26, 255), -- 1197
			Color(20, 28, 44, 255) -- 1198
		) -- 1198
		local wallCol = shadeSurface( -- 1201
			MING_MATERIALS.mingBrickDark.base, -- 1201
			vec3(0, 0, -1), -- 1201
			24, -- 1201
			1, -- 1201
			light, -- 1201
			MING_MATERIALS.mingBrickDark -- 1201
		) -- 1201
		local jambCol = shadeSurface( -- 1202
			MING_MATERIALS.mingBrick.base, -- 1202
			vec3(0.75, 0.15, -0.64), -- 1202
			10, -- 1202
			1, -- 1202
			light, -- 1202
			MING_MATERIALS.mingBrick -- 1202
		) -- 1202
		local jambRCol = shadeSurface( -- 1203
			MING_MATERIALS.mingBrick.base, -- 1203
			vec3(-0.75, 0.15, -0.64), -- 1203
			10, -- 1203
			1, -- 1203
			light, -- 1203
			MING_MATERIALS.mingBrick -- 1203
		) -- 1203
		local lintelCol = shadeSurface( -- 1204
			MING_MATERIALS.mingStoneStep.base, -- 1204
			vec3(0, -0.55, -0.83), -- 1204
			6, -- 1204
			1, -- 1204
			light, -- 1204
			MING_MATERIALS.mingStoneStep -- 1204
		) -- 1204
		local stepCol = shadeSurface( -- 1205
			MING_MATERIALS.mingStoneStep.base, -- 1205
			vec3(0, 0.92, -0.39), -- 1205
			0, -- 1205
			1, -- 1205
			light, -- 1205
			MING_MATERIALS.mingStoneStep -- 1205
		) -- 1205
		uiDraw:drawRect( -- 1207
			Rect(0, threshY, doorL - 26 * s, ctx.uiH - threshY), -- 1207
			toColor(wallCol) -- 1207
		) -- 1207
		uiDraw:drawRect( -- 1208
			Rect(doorR + 26 * s, threshY, ctx.uiW - (doorR + 26 * s), ctx.uiH - threshY), -- 1208
			toColor(wallCol) -- 1208
		) -- 1208
		uiDraw:drawPolygon( -- 1210
			{ -- 1210
				Vec2(doorL - 26 * s, threshY), -- 1211
				Vec2(doorL, threshY + 12 * s), -- 1212
				Vec2(doorL, threshY + doorH - 8 * s), -- 1213
				Vec2(doorL - 26 * s, threshY + doorH + 18 * s) -- 1214
			}, -- 1214
			toColor(jambCol), -- 1215
			1, -- 1215
			toColor(PALETTE.silkDim, 68) -- 1215
		) -- 1215
		uiDraw:drawPolygon( -- 1216
			{ -- 1216
				Vec2(doorR + 26 * s, threshY), -- 1217
				Vec2(doorR, threshY + 12 * s), -- 1218
				Vec2(doorR, threshY + doorH - 8 * s), -- 1219
				Vec2(doorR + 26 * s, threshY + doorH + 18 * s) -- 1220
			}, -- 1220
			toColor(jambRCol), -- 1221
			1, -- 1221
			toColor(PALETTE.silkDim, 68) -- 1221
		) -- 1221
		uiDraw:drawPolygon( -- 1223
			{ -- 1223
				Vec2(doorL - 44 * s, threshY + doorH + 18 * s), -- 1224
				Vec2(doorR + 44 * s, threshY + doorH + 18 * s), -- 1225
				Vec2(doorR + 58 * s, threshY + doorH + 92 * s), -- 1226
				Vec2(doorL - 58 * s, threshY + doorH + 92 * s) -- 1227
			}, -- 1227
			toColor(lintelCol), -- 1228
			1.1, -- 1228
			toColor(STONE_EDGE_FALLBACK, 130) -- 1228
		) -- 1228
		uiDraw:drawRect( -- 1230
			Rect(0, 0, ctx.uiW, threshY), -- 1230
			Color(16, 20, 30, 255) -- 1230
		) -- 1230
		uiDraw:drawPolygon( -- 1231
			{ -- 1231
				Vec2(doorL - 58 * s, threshY - 20 * s), -- 1232
				Vec2(doorR + 58 * s, threshY - 20 * s), -- 1233
				Vec2(doorR + 28 * s, threshY + 12 * s), -- 1234
				Vec2(doorL - 28 * s, threshY + 12 * s) -- 1235
			}, -- 1235
			toColor(stepCol), -- 1236
			1, -- 1236
			toColor(STONE_EDGE_FALLBACK, 150) -- 1236
		) -- 1236
		uiDraw:drawPolygon( -- 1238
			{ -- 1238
				Vec2(0, 0), -- 1239
				Vec2(142 * s, 0), -- 1240
				Vec2(114 * s, ctx.uiH), -- 1241
				Vec2(0, ctx.uiH) -- 1242
			}, -- 1242
			Color(10, 14, 22, 220) -- 1243
		) -- 1243
		uiDraw:drawPolygon( -- 1244
			{ -- 1244
				Vec2(ctx.uiW - 142 * s, 0), -- 1245
				Vec2(ctx.uiW, 0), -- 1246
				Vec2(ctx.uiW, ctx.uiH), -- 1247
				Vec2(ctx.uiW - 114 * s, ctx.uiH) -- 1248
			}, -- 1248
			Color(10, 14, 22, 220) -- 1249
		) -- 1249
	else -- 1249
		fillVGradRect( -- 1252
			uiDraw, -- 1253
			0, -- 1253
			0, -- 1253
			ctx.uiW, -- 1253
			ctx.uiH, -- 1253
			Color(18, 22, 32, 255), -- 1254
			Color(32, 38, 52, 255) -- 1255
		) -- 1255
		uiDraw:drawPolygon( -- 1258
			{ -- 1258
				Vec2(0, threshY), -- 1259
				Vec2(doorL, threshY), -- 1260
				Vec2(doorL, threshY + 188 * s), -- 1261
				Vec2(doorL * 0.55, threshY + 230 * s), -- 1262
				Vec2(doorL * 0.22, threshY + 172 * s), -- 1263
				Vec2(0, threshY + 196 * s) -- 1264
			}, -- 1264
			Color(26, 30, 40, 235) -- 1265
		) -- 1265
		uiDraw:drawPolygon( -- 1266
			{ -- 1266
				Vec2(doorR, threshY), -- 1267
				Vec2(ctx.uiW, threshY), -- 1268
				Vec2(ctx.uiW, threshY + 218 * s), -- 1269
				Vec2(doorR + (ctx.uiW - doorR) * 0.56, threshY + 248 * s), -- 1270
				Vec2(doorR, threshY + 178 * s) -- 1271
			}, -- 1271
			Color(26, 30, 40, 235) -- 1272
		) -- 1272
		uiDraw:drawRect( -- 1274
			Rect(0, threshY, doorL, ctx.uiH - threshY), -- 1274
			Color(54, 56, 62, 255), -- 1274
			1, -- 1274
			Color(88, 90, 96, 155) -- 1274
		) -- 1274
		uiDraw:drawRect( -- 1275
			Rect(doorR, threshY, ctx.uiW - doorR, ctx.uiH - threshY), -- 1275
			Color(54, 56, 62, 255), -- 1275
			1, -- 1275
			Color(88, 90, 96, 155) -- 1275
		) -- 1275
		uiDraw:drawRect( -- 1276
			Rect(doorL - 28 * s, threshY + doorH, doorW + 56 * s, 68 * s), -- 1276
			Color(72, 68, 62, 255), -- 1276
			1, -- 1276
			Color(124, 114, 100, 175) -- 1276
		) -- 1276
		local row = 0 -- 1277
		do -- 1277
			row = 0 -- 1278
			while row < 10 do -- 1278
				local by = threshY + row * 46 * s -- 1279
				uiDraw:drawSegment( -- 1280
					Vec2(0, by), -- 1280
					Vec2(doorL, by), -- 1280
					1, -- 1280
					Color(34, 36, 42, 175) -- 1280
				) -- 1280
				uiDraw:drawSegment( -- 1281
					Vec2(doorR, by), -- 1281
					Vec2(ctx.uiW, by), -- 1281
					1, -- 1281
					Color(34, 36, 42, 175) -- 1281
				) -- 1281
				local stag = row % 2 * 34 * s -- 1282
				local col = 0 -- 1283
				do -- 1283
					col = 0 -- 1284
					while col < 7 do -- 1284
						local lx = stag + col * 68 * s -- 1285
						if lx > 4 * s and lx < doorL - 4 * s then -- 1285
							uiDraw:drawSegment( -- 1287
								Vec2(lx, by), -- 1287
								Vec2(lx, by + 46 * s), -- 1287
								0.9, -- 1287
								Color(36, 38, 44, 130) -- 1287
							) -- 1287
						end -- 1287
						local rx = doorR + stag + col * 68 * s -- 1289
						if rx > doorR + 4 * s and rx < ctx.uiW - 4 * s then -- 1289
							uiDraw:drawSegment( -- 1291
								Vec2(rx, by), -- 1291
								Vec2(rx, by + 46 * s), -- 1291
								0.9, -- 1291
								Color(36, 38, 44, 130) -- 1291
							) -- 1291
						end -- 1291
						col = col + 1 -- 1284
					end -- 1284
				end -- 1284
				row = row + 1 -- 1278
			end -- 1278
		end -- 1278
		uiDraw:drawRect( -- 1296
			Rect(0, 0, ctx.uiW, threshY), -- 1296
			Color(28, 26, 28, 255) -- 1296
		) -- 1296
		uiDraw:drawRect( -- 1297
			Rect(doorL - 36 * s, threshY - 12 * s, doorW + 72 * s, 22 * s), -- 1297
			Color(96, 94, 92, 255), -- 1297
			1, -- 1297
			Color(156, 152, 144, 175) -- 1297
		) -- 1297
	end -- 1297
	uiArt:tryPlacePath( -- 1301
		"assets/art/tex_diorama_ming.clip|ming_brick", -- 1301
		"fe05_porch_wall_l", -- 1301
		doorL * 0.5, -- 1301
		threshY + (ctx.uiH - threshY) * 0.5, -- 1301
		math.max(12, doorL), -- 1301
		math.max(12, ctx.uiH - threshY), -- 1301
		{ -- 1301
			color = isLowpoly and Color(86, 98, 114, 255) or Color(118, 114, 110, 255), -- 1302
			opacity = 0.42, -- 1303
			smooth = true, -- 1304
			layer = 0 -- 1305
		} -- 1305
	) -- 1305
	uiArt:tryPlacePath( -- 1307
		"assets/art/tex_diorama_ming.clip|ming_brick", -- 1307
		"fe05_porch_wall_r", -- 1307
		doorR + (ctx.uiW - doorR) * 0.5, -- 1307
		threshY + (ctx.uiH - threshY) * 0.5, -- 1307
		math.max(12, ctx.uiW - doorR), -- 1307
		math.max(12, ctx.uiH - threshY), -- 1307
		{ -- 1307
			color = isLowpoly and Color(86, 98, 114, 255) or Color(118, 114, 110, 255), -- 1308
			opacity = 0.42, -- 1309
			smooth = true, -- 1310
			layer = 0 -- 1311
		} -- 1311
	) -- 1311
	local innerWarm = 0.22 + openK * 0.78 + (r1Pulse + r2Pulse) * 0.14 -- 1315
	fillVGradRect( -- 1316
		uiDraw, -- 1317
		doorL, -- 1317
		threshY + 8 * s, -- 1317
		doorW, -- 1317
		doorH - 8 * s, -- 1317
		Color( -- 1318
			46, -- 1318
			32, -- 1318
			20, -- 1318
			math.floor(255 * math.min(1, innerWarm + 0.15) + 0.5) -- 1318
		), -- 1318
		Color( -- 1319
			118, -- 1319
			82, -- 1319
			42, -- 1319
			math.floor(255 * math.min(1, innerWarm) + 0.5) -- 1319
		) -- 1319
	) -- 1319
	local leafW = math.max(26 * s, doorW * (1 - openK * 0.76)) -- 1323
	local leafX = doorL + doorShakeX * (1 - openK) -- 1324
	if not uiArt:tryPlacePath( -- 1324
		"assets/art/cutscene_story_parts.clip|tower_porch_door", -- 1326
		"fe05_porch_door_leaf", -- 1327
		leafX + leafW * 0.5, -- 1328
		threshY + 10 * s, -- 1329
		leafW, -- 1330
		doorH - 12 * s, -- 1331
		{ -- 1332
			anchorX = 0.5, -- 1333
			anchorY = 0, -- 1334
			color = isLowpoly and Color(204, 212, 224, 255) or Color(238, 228, 214, 255), -- 1335
			opacity = 0.98, -- 1336
			smooth = true, -- 1337
			layer = 1 -- 1338
		} -- 1338
	) then -- 1338
		local woodCol = isLowpoly and toColor(shadeSurface( -- 1341
			MING_MATERIALS.mingTimberDark.base, -- 1342
			vec3(-0.2, 0.25, -0.95), -- 1342
			4, -- 1342
			1, -- 1342
			TOWER_WEST_LAMP_LIGHT, -- 1342
			MING_MATERIALS.mingTimberDark -- 1342
		)) or Color(76, 54, 38, 255) -- 1342
		uiDraw:drawRect( -- 1344
			Rect(leafX, threshY + 12 * s, leafW, doorH - 14 * s), -- 1345
			woodCol, -- 1346
			1.4, -- 1347
			Color(138, 106, 74, 185) -- 1348
		) -- 1348
	end -- 1348
	local seamGlowA = math.floor(92 + openK * 145 + (r1Pulse + r2Pulse) * 48 + 0.5) -- 1353
	fillRadialGlow( -- 1354
		uiGlow, -- 1355
		doorCx + openK * 24 * s, -- 1355
		threshY + 14 * s, -- 1355
		(92 + openK * 120) * s, -- 1356
		(26 + openK * 58) * s, -- 1356
		Color( -- 1357
			246, -- 1357
			204, -- 1357
			134, -- 1357
			math.min(220, seamGlowA) -- 1357
		), -- 1357
		Color(220, 156, 72, 0), -- 1358
		18 -- 1359
	) -- 1359
	local kx = ox + ____exports.TOWER_SHOT_LAYOUT.knockHandX * s -- 1363
	local ky = oy + ____exports.TOWER_SHOT_LAYOUT.knockHandY * s -- 1364
	if k1Pulse > 0.08 or k2Pulse > 0.08 then -- 1364
		local amp = math.max(k1Pulse, k2Pulse) -- 1366
		local r = (18 + (1 - amp) * 34) * s -- 1367
		strokeEllipse( -- 1368
			uiInkDraw, -- 1368
			kx + 24 * s, -- 1368
			ky, -- 1368
			r, -- 1368
			r * 0.85, -- 1368
			1.8 * s, -- 1368
			toColor( -- 1368
				PALETTE.amberCore, -- 1368
				math.floor(210 * amp + 0.5) -- 1368
			), -- 1368
			24 -- 1368
		) -- 1368
	end -- 1368
	if r1Pulse > 0.08 or r2Pulse > 0.08 then -- 1368
		local amp = math.max(r1Pulse, r2Pulse) -- 1371
		local r = (24 + (1 - amp) * 42) * s -- 1372
		strokeEllipse( -- 1373
			uiInkDraw, -- 1373
			doorCx + 30 * s, -- 1373
			ky + 16 * s, -- 1373
			r, -- 1373
			r * 0.9, -- 1373
			1.6 * s, -- 1373
			toColor( -- 1373
				PALETTE.amber, -- 1373
				math.floor(185 * amp + 0.5) -- 1373
			), -- 1373
			24 -- 1373
		) -- 1373
	end -- 1373
	if openK > 0.05 then -- 1373
		local lanX = ox + ____exports.TOWER_SHOT_LAYOUT.doorLanternX * s + (1 - openK) * 42 * s -- 1378
		local lanY = oy + ____exports.TOWER_SHOT_LAYOUT.doorLanternY * s -- 1379
		uiInkDraw:drawPolygon( -- 1381
			{ -- 1381
				Vec2(lanX + 76 * s, lanY + 42 * s), -- 1382
				Vec2(lanX + 12 * s, lanY + 34 * s), -- 1383
				Vec2(lanX + 8 * s, lanY + 12 * s), -- 1384
				Vec2(lanX + 78 * s, lanY + 12 * s) -- 1385
			}, -- 1385
			Color( -- 1386
				54, -- 1386
				48, -- 1386
				44, -- 1386
				math.floor(240 * openK + 0.5) -- 1386
			), -- 1386
			1, -- 1386
			Color( -- 1386
				98, -- 1386
				86, -- 1386
				74, -- 1386
				math.floor(180 * openK + 0.5) -- 1386
			) -- 1386
		) -- 1386
		self:drawMingLantern( -- 1387
			uiInkDraw, -- 1387
			uiGlow, -- 1387
			lanX, -- 1387
			lanY - 14 * s, -- 1387
			1.08 * s, -- 1387
			openK, -- 1387
			1 -- 1387
		) -- 1387
		fillRadialGlow( -- 1389
			uiGlow, -- 1390
			kx + 12 * s, -- 1390
			ky - 14 * s, -- 1390
			148 * s, -- 1391
			128 * s, -- 1391
			Color( -- 1392
				246, -- 1392
				208, -- 1392
				142, -- 1392
				math.floor(98 * openK + 0.5) -- 1392
			), -- 1392
			Color(232, 174, 92, 0), -- 1393
			18 -- 1394
		) -- 1394
	end -- 1394
	local stepInX = openK * 44 * s -- 1399
	local xiaomanX = doorCx - 66 * s + stepInX -- 1400
	local xiaomanY = threshY - 2 * s -- 1401
	uiDraw:drawEllipse( -- 1403
		Vec2(xiaomanX, xiaomanY + 2 * s), -- 1403
		34 * s, -- 1403
		8 * s, -- 1403
		Color(4, 6, 12, 190) -- 1403
	) -- 1403
	local childSlot = (k1Pulse > 0.25 or k2Pulse > 0.25) and "child_knock" or (openK > 0.45 and "child_offer" or "child_idle") -- 1404
	uiArt:tryPlace( -- 1405
		childSlot, -- 1405
		"fe05_porch_child", -- 1405
		xiaomanX, -- 1405
		xiaomanY, -- 1405
		96 * s, -- 1405
		131 * s, -- 1405
		{facing = 1, opacity = 0.98, layer = 2} -- 1405
	) -- 1405
	if openK > 0.15 then -- 1405
		local wristX = xiaomanX + 22 * s -- 1410
		local wristY = xiaomanY + 76 * s -- 1411
		uiInkDraw:drawRect( -- 1412
			Rect(wristX - 7 * s, wristY - 5 * s, 14 * s, 11 * s), -- 1413
			Color( -- 1414
				142, -- 1414
				118, -- 1414
				84, -- 1414
				math.floor(245 * openK + 0.5) -- 1414
			), -- 1414
			1, -- 1415
			Color( -- 1416
				222, -- 1416
				192, -- 1416
				128, -- 1416
				math.floor(235 * openK + 0.5) -- 1416
			) -- 1416
		) -- 1416
		uiInkDraw:drawSegment( -- 1418
			Vec2(wristX - 8 * s, wristY), -- 1419
			Vec2(wristX + 8 * s, wristY + 2 * s), -- 1420
			2 * s, -- 1421
			toColor( -- 1422
				CUFF_PALETTE.childCord, -- 1422
				math.floor(240 * openK + 0.5) -- 1422
			) -- 1422
		) -- 1422
	end -- 1422
	if route == "soldier" then -- 1422
		local zhouX = xiaomanX - 72 * s -- 1428
		local zhouY = threshY - 2 * s -- 1429
		uiDraw:drawEllipse( -- 1430
			Vec2(zhouX, zhouY + 2 * s), -- 1430
			42 * s, -- 1430
			9 * s, -- 1430
			Color(4, 6, 12, 190) -- 1430
		) -- 1430
		uiArt:tryPlace( -- 1431
			"soldier_idle", -- 1431
			"fe05_porch_soldier", -- 1431
			zhouX, -- 1431
			zhouY, -- 1431
			146 * s, -- 1431
			206 * s, -- 1431
			{facing = 1, opacity = 0.98, layer = 2} -- 1431
		) -- 1431
		local handMidX = (zhouX + xiaomanX) * 0.5 + 4 * s -- 1435
		local handMidY = threshY + 66 * s -- 1436
		uiInkDraw:drawSegment( -- 1437
			Vec2(zhouX + 20 * s, threshY + 106 * s), -- 1438
			Vec2(handMidX - 2 * s, handMidY), -- 1439
			6.2 * s, -- 1440
			toColor(CUFF_PALETTE.indigoBase, 245) -- 1441
		) -- 1441
		uiInkDraw:drawSegment( -- 1443
			Vec2(handMidX - 9 * s, handMidY + 9 * s), -- 1444
			Vec2(handMidX - 3 * s, handMidY + 13 * s), -- 1445
			1.9 * s, -- 1446
			toColor(CUFF_PALETTE.stitchThread, 240) -- 1447
		) -- 1447
		uiInkDraw:drawSegment( -- 1449
			Vec2(xiaomanX - 14 * s, threshY + 78 * s), -- 1450
			Vec2(handMidX + 2 * s, handMidY), -- 1451
			4.8 * s, -- 1452
			toColor(CUFF_PALETTE.childSleeve, 245) -- 1453
		) -- 1453
		uiInkDraw:drawDot( -- 1455
			Vec2(handMidX, handMidY), -- 1455
			4.8 * s, -- 1455
			toColor(CUFF_PALETTE.skinLight, 245) -- 1455
		) -- 1455
	end -- 1455
end -- 1163
function TowerEndingsPlugin.prototype.drawAct2And3Guardroom(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, route, lampProg, s, ox, oy) -- 1461
	local t = self.seqElapsed -- 1473
	local isLowpoly = route == "child" -- 1474
	local deskY = oy + ____exports.TOWER_SHOT_LAYOUT.deskTopY * s -- 1475
	local ____isLowpoly_13 -- 1478
	if isLowpoly then -- 1478
		____isLowpoly_13 = self:drawF03LowpolyRoomAndWindow( -- 1479
			uiDraw, -- 1479
			uiArt, -- 1479
			uiGlow, -- 1479
			ctx, -- 1479
			lampProg, -- 1479
			s, -- 1479
			ox, -- 1479
			oy -- 1479
		) -- 1479
	else -- 1479
		____isLowpoly_13 = self:drawM03PixelRoomAndWindow( -- 1480
			uiDraw, -- 1480
			uiArt, -- 1480
			uiGlow, -- 1480
			ctx, -- 1480
			s, -- 1480
			ox, -- 1480
			oy -- 1480
		) -- 1480
	end -- 1480
	local paintedRoomOk = ____isLowpoly_13 -- 1478
	if not paintedRoomOk then -- 1478
		local deskTopCol = isLowpoly and toColor(shadeSurface( -- 1484
			MING_MATERIALS.mingTimber.base, -- 1486
			vec3(-0.25, 0.9, -0.35), -- 1487
			0, -- 1488
			1, -- 1489
			lerpLightRig(TOWER_COLD_DAWN_LIGHT, TOWER_WEST_LAMP_LIGHT, lampProg), -- 1490
			MING_MATERIALS.mingTimber -- 1491
		)) or Color(86, 60, 42, 255) -- 1491
		local deskFrontCol = isLowpoly and toColor(shadeSurface( -- 1494
			MING_MATERIALS.mingTimberDark.base, -- 1496
			vec3(0, 0.1, -0.99), -- 1497
			-4, -- 1497
			1, -- 1499
			lerpLightRig(TOWER_COLD_DAWN_LIGHT, TOWER_WEST_LAMP_LIGHT, lampProg), -- 1500
			MING_MATERIALS.mingTimberDark -- 1501
		)) or Color(52, 36, 26, 255) -- 1501
		uiDraw:drawPolygon( -- 1504
			{ -- 1504
				Vec2(0, deskY - 120 * s), -- 1505
				Vec2(ctx.uiW, deskY - 120 * s), -- 1506
				Vec2(ctx.uiW, deskY + 42 * s), -- 1507
				Vec2(0, deskY + 42 * s) -- 1508
			}, -- 1508
			deskTopCol -- 1509
		) -- 1509
		uiDraw:drawRect( -- 1510
			Rect(0, 0, ctx.uiW, deskY - 118 * s), -- 1510
			deskFrontCol -- 1510
		) -- 1510
		local inkX = ox + ____exports.TOWER_SHOT_LAYOUT.inkstoneX * s -- 1511
		local inkY = oy + ____exports.TOWER_SHOT_LAYOUT.inkstoneY * s -- 1512
		uiDraw:drawPolygon( -- 1513
			{ -- 1513
				Vec2(inkX - 38 * s, inkY - 18 * s), -- 1514
				Vec2(inkX + 38 * s, inkY - 18 * s), -- 1515
				Vec2(inkX + 32 * s, inkY + 18 * s), -- 1516
				Vec2(inkX - 32 * s, inkY + 18 * s) -- 1517
			}, -- 1517
			Color(38, 44, 52, 255), -- 1518
			1.2, -- 1518
			Color(96, 106, 118, 185) -- 1518
		) -- 1518
	end -- 1518
	local lx = isLowpoly and ox + lerp(____exports.TOWER_SHOT_LAYOUT.lampDeskX, ____exports.TOWER_SHOT_LAYOUT.lampWindowX, lampProg) * s or ox + ____exports.TOWER_SHOT_LAYOUT.lampDeskX * s -- 1522
	local ly = isLowpoly and oy + (lerp(____exports.TOWER_SHOT_LAYOUT.lampDeskY, ____exports.TOWER_SHOT_LAYOUT.lampWindowY, lampProg) + math.sin(math.pi * lampProg) * 34) * s or oy + ____exports.TOWER_SHOT_LAYOUT.lampDeskY * s -- 1525
	local lampWarmth = isLowpoly and 0.45 + 0.55 * lampProg or 0.92 -- 1528
	if not paintedRoomOk then -- 1528
		self:drawMingLantern( -- 1530
			uiInkDraw, -- 1530
			uiGlow, -- 1530
			lx, -- 1530
			ly, -- 1530
			1.02 * s, -- 1530
			1, -- 1530
			lampWarmth -- 1530
		) -- 1530
	elseif isLowpoly then -- 1530
		local moveVis = lampProg < 0.92 and 1 - smoothstep(0.75, 0.96, lampProg) or 0 -- 1533
		if moveVis > 0.03 then -- 1533
			self:drawMingLantern( -- 1535
				uiInkDraw, -- 1535
				uiGlow, -- 1535
				lx, -- 1535
				ly, -- 1535
				0.92 * s, -- 1535
				moveVis * 0.92, -- 1535
				lampWarmth -- 1535
			) -- 1535
		end -- 1535
		local flicker = 0.92 + 0.08 * math.sin(self.animTime * 7.2) -- 1537
		fillRadialGlow( -- 1538
			uiGlow, -- 1539
			lx, -- 1540
			ly + 4 * s, -- 1541
			118 * s * flicker * (0.65 + 0.45 * lampProg), -- 1542
			118 * s * flicker * (0.65 + 0.45 * lampProg), -- 1543
			Color( -- 1544
				250, -- 1544
				208, -- 1544
				132, -- 1544
				math.floor((78 + 56 * lampProg) * flicker + 0.5) -- 1544
			), -- 1544
			Color(228, 162, 74, 0), -- 1545
			16 -- 1546
		) -- 1546
	else -- 1546
		local flicker = 0.92 + 0.08 * math.sin(self.animTime * 6.8) -- 1550
		fillRadialGlow( -- 1551
			uiGlow, -- 1552
			ox + 266 * s, -- 1553
			oy + 272 * s, -- 1554
			148 * s * flicker, -- 1555
			138 * s * flicker, -- 1556
			Color( -- 1557
				252, -- 1557
				212, -- 1557
				138, -- 1557
				math.floor(88 * flicker + 0.5) -- 1557
			), -- 1557
			Color(232, 168, 76, 0), -- 1558
			16 -- 1559
		) -- 1559
	end -- 1559
	if isLowpoly and lampProg > 0.04 then -- 1559
		local beamA = math.floor(62 * lampProg + 0.5) -- 1565
		fillGradQuad( -- 1566
			uiGlow, -- 1567
			lx + 10 * s, -- 1568
			ly + 30 * s, -- 1568
			Color(248, 206, 134, beamA), -- 1568
			lx + 10 * s, -- 1569
			ly - 32 * s, -- 1569
			Color( -- 1569
				248, -- 1569
				206, -- 1569
				134, -- 1569
				math.floor(beamA * 0.72 + 0.5) -- 1569
			), -- 1569
			ox + (____exports.TOWER_SHOT_LAYOUT.bookX + ____exports.TOWER_SHOT_LAYOUT.bookW * 0.92) * s, -- 1570
			oy + (____exports.TOWER_SHOT_LAYOUT.row2Y - 58) * s, -- 1570
			Color(242, 198, 124, 0), -- 1570
			ox + (____exports.TOWER_SHOT_LAYOUT.bookX + ____exports.TOWER_SHOT_LAYOUT.bookW * 0.85) * s, -- 1571
			oy + (____exports.TOWER_SHOT_LAYOUT.row1Y + 48) * s, -- 1571
			Color(242, 198, 124, 0) -- 1571
		) -- 1571
	end -- 1571
	local bookReveal = smoothstep(____exports.TOWER_ENDING_TIMINGS.indoorCutSec, 1.85, t) -- 1576
	if bookReveal > 0.02 then -- 1576
		self:drawRegisterBook( -- 1578
			uiDraw, -- 1578
			uiInkDraw, -- 1578
			uiArt, -- 1578
			uiGlow, -- 1578
			ctx, -- 1578
			route, -- 1578
			bookReveal, -- 1578
			lampProg, -- 1578
			s, -- 1578
			ox, -- 1578
			oy -- 1578
		) -- 1578
	end -- 1578
	self:drawDeskPropsAndBowl( -- 1582
		uiDraw, -- 1582
		uiInkDraw, -- 1582
		uiArt, -- 1582
		uiGlow, -- 1582
		ctx, -- 1582
		route, -- 1582
		s, -- 1582
		ox, -- 1582
		oy -- 1582
	) -- 1582
end -- 1461
function TowerEndingsPlugin.prototype.drawF03LowpolyRoomAndWindow(self, uiDraw, uiArt, uiGlow, ctx, lampProg, s, ox, oy) -- 1585
	local scaleCover = math.max(ctx.uiW / 960, ctx.uiH / 540) -- 1595
	local imgW = 960 * scaleCover -- 1596
	local imgH = 540 * scaleCover -- 1597
	local placedCold = uiArt:tryPlacePath( -- 1598
		"assets/art/cg_tower_desk_cold.png", -- 1599
		"fe05_f03_bg_cold", -- 1600
		ctx.uiW * 0.5, -- 1601
		ctx.uiH * 0.5, -- 1602
		imgW, -- 1603
		imgH, -- 1604
		{ -- 1605
			anchorX = 0.5, -- 1606
			anchorY = 0.5, -- 1607
			color = Color( -- 1608
				math.floor(212 + 43 * lampProg + 0.5), -- 1609
				math.floor(220 + 22 * lampProg + 0.5), -- 1610
				math.floor(238 - 36 * lampProg + 0.5), -- 1611
				255 -- 1612
			), -- 1612
			opacity = 1, -- 1614
			smooth = true, -- 1615
			layer = -8 -- 1616
		} -- 1616
	) -- 1616
	if placedCold then -- 1616
		if lampProg > 0.02 then -- 1616
			local wx = ox + ____exports.TOWER_SHOT_LAYOUT.westWindowX * s -- 1622
			local wy = oy + ____exports.TOWER_SHOT_LAYOUT.westWindowY * s -- 1623
			local ww = ____exports.TOWER_SHOT_LAYOUT.westWindowW * s -- 1624
			fillRadialGlow( -- 1625
				uiGlow, -- 1626
				wx + ww * 0.58, -- 1626
				wy + 22 * s, -- 1626
				580 * s, -- 1627
				420 * s, -- 1627
				Color( -- 1628
					248, -- 1628
					198, -- 1628
					122, -- 1628
					math.floor(92 * lampProg + 0.5) -- 1628
				), -- 1628
				Color(216, 152, 68, 0), -- 1629
				20 -- 1630
			) -- 1630
		end -- 1630
		return true -- 1633
	end -- 1633
	local light = lerpLightRig(TOWER_COLD_DAWN_LIGHT, TOWER_WEST_LAMP_LIGHT, lampProg) -- 1637
	local wallTop = lerpRGBA( -- 1638
		rgba(18, 24, 38, 255), -- 1638
		rgba(46, 36, 28, 255), -- 1638
		lampProg -- 1638
	) -- 1638
	local wallBot = lerpRGBA( -- 1639
		rgba(12, 16, 26, 255), -- 1639
		rgba(28, 22, 20, 255), -- 1639
		lampProg -- 1639
	) -- 1639
	fillVGradRect( -- 1640
		uiDraw, -- 1640
		0, -- 1640
		0, -- 1640
		ctx.uiW, -- 1640
		ctx.uiH, -- 1640
		toColor(wallBot), -- 1640
		toColor(wallTop) -- 1640
	) -- 1640
	local wx = ox + ____exports.TOWER_SHOT_LAYOUT.westWindowX * s -- 1641
	local wy = oy + ____exports.TOWER_SHOT_LAYOUT.westWindowY * s -- 1642
	local ww = ____exports.TOWER_SHOT_LAYOUT.westWindowW * s -- 1643
	local wh = ____exports.TOWER_SHOT_LAYOUT.westWindowH * s -- 1644
	fillVGradRect( -- 1645
		uiDraw, -- 1645
		wx, -- 1645
		wy, -- 1645
		ww, -- 1645
		wh, -- 1645
		Color(34, 44, 62, 255), -- 1645
		Color(16, 24, 40, 255) -- 1645
	) -- 1645
	local sillCol = shadeSurface( -- 1646
		MING_MATERIALS.mingStoneStep.base, -- 1646
		vec3(0, 0.94, -0.34), -- 1646
		6, -- 1646
		1, -- 1646
		light, -- 1646
		MING_MATERIALS.mingStoneStep -- 1646
	) -- 1646
	uiDraw:drawRect( -- 1647
		Rect(wx - 12 * s, wy - 14 * s, ww + 24 * s, 18 * s), -- 1647
		toColor(sillCol) -- 1647
	) -- 1647
	return false -- 1648
end -- 1585
function TowerEndingsPlugin.prototype.drawM03PixelRoomAndWindow(self, uiDraw, uiArt, uiGlow, ctx, s, ox, oy) -- 1651
	local scaleCover = math.max(ctx.uiW / 960, ctx.uiH / 540) -- 1660
	local imgW = 960 * scaleCover -- 1661
	local imgH = 540 * scaleCover -- 1662
	local placedWarm = uiArt:tryPlacePath( -- 1663
		"assets/art/cg_tower_desk_warm.png", -- 1664
		"fe05_m03_bg_warm", -- 1665
		ctx.uiW * 0.5, -- 1666
		ctx.uiH * 0.5, -- 1667
		imgW, -- 1668
		imgH, -- 1669
		{ -- 1670
			anchorX = 0.5, -- 1671
			anchorY = 0.5, -- 1672
			opacity = 1, -- 1673
			smooth = true, -- 1674
			layer = -8 -- 1675
		} -- 1675
	) -- 1675
	if placedWarm then -- 1675
		fillRadialGlow( -- 1679
			uiGlow, -- 1680
			ox + 260 * s, -- 1680
			oy + 416 * s, -- 1680
			520 * s, -- 1681
			360 * s, -- 1681
			Color(246, 202, 134, 62), -- 1682
			Color(220, 158, 76, 0), -- 1683
			20 -- 1684
		) -- 1684
		return true -- 1686
	end -- 1686
	fillVGradRect( -- 1689
		uiDraw, -- 1690
		0, -- 1690
		0, -- 1690
		ctx.uiW, -- 1690
		ctx.uiH, -- 1690
		Color(26, 21, 20, 255), -- 1691
		Color(46, 36, 30, 255) -- 1692
	) -- 1692
	local groupX = ox + 210 * s -- 1694
	local groupY = oy + 300 * s -- 1695
	uiArt:tryPlace( -- 1696
		"soldier_idle", -- 1696
		"fe05_m03_room_soldier", -- 1696
		groupX - 38 * s, -- 1696
		groupY, -- 1696
		118 * s, -- 1696
		166 * s, -- 1696
		{facing = 1, opacity = 0.9, layer = 1} -- 1696
	) -- 1696
	uiArt:tryPlace( -- 1699
		"child_idle", -- 1699
		"fe05_m03_room_child", -- 1699
		groupX + 42 * s, -- 1699
		groupY, -- 1699
		78 * s, -- 1699
		106 * s, -- 1699
		{facing = 1, opacity = 0.92, layer = 1} -- 1699
	) -- 1699
	return false -- 1702
end -- 1651
function TowerEndingsPlugin.prototype.drawRegisterBook(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, route, reveal, lampProg, s, ox, oy) -- 1705
	local t = self.seqElapsed -- 1718
	local bx = ox + ____exports.TOWER_SHOT_LAYOUT.bookX * s -- 1719
	local by = oy + ____exports.TOWER_SHOT_LAYOUT.bookY * s -- 1720
	local bw = ____exports.TOWER_SHOT_LAYOUT.bookW * s -- 1721
	local bh = ____exports.TOWER_SHOT_LAYOUT.bookH * s -- 1722
	local midX = bx + bw * 0.5 -- 1723
	local midY = by + bh * 0.5 -- 1724
	uiDraw:drawRect( -- 1727
		Rect(bx - 6 * s, by - 8 * s, bw + 14 * s, bh + 10 * s), -- 1727
		Color( -- 1727
			10, -- 1727
			11, -- 1727
			16, -- 1727
			math.floor(108 * reveal + 0.5) -- 1727
		) -- 1727
	) -- 1727
	uiDraw:drawRect( -- 1728
		Rect(bx - 12 * s, by + 12 * s, 15 * s, bh - 24 * s), -- 1728
		Color( -- 1728
			32, -- 1728
			46, -- 1728
			62, -- 1728
			math.floor(235 * reveal + 0.5) -- 1728
		), -- 1728
		1, -- 1728
		Color( -- 1728
			86, -- 1728
			104, -- 1728
			124, -- 1728
			math.floor(165 * reveal + 0.5) -- 1728
		) -- 1728
	) -- 1728
	if not uiArt:tryPlace( -- 1728
		"ink_song_paper", -- 1731
		"fe05_registry_paper", -- 1731
		midX, -- 1731
		midY, -- 1731
		bw, -- 1731
		bh, -- 1731
		{opacity = 0.98 * reveal, layer = 1} -- 1731
	) then -- 1731
		uiDraw:drawRect( -- 1732
			Rect(bx, by, bw, bh), -- 1733
			toColor( -- 1734
				PALETTE.xuanPaper, -- 1734
				math.floor(248 * reveal + 0.5) -- 1734
			), -- 1734
			1, -- 1735
			toColor( -- 1736
				PALETTE.silkDim, -- 1736
				math.floor(180 * reveal + 0.5) -- 1736
			) -- 1736
		) -- 1736
	end -- 1736
	local paperWarm = route == "child" and 0.18 + 0.82 * lampProg or 0.72 -- 1741
	fillRadialGlow( -- 1742
		uiGlow, -- 1743
		bx + bw * 0.34, -- 1743
		by + bh * 0.48, -- 1743
		bw * 0.58, -- 1744
		bh * 0.52, -- 1744
		Color( -- 1745
			246, -- 1745
			214, -- 1745
			156, -- 1745
			math.floor(44 * paperWarm * reveal + 0.5) -- 1745
		), -- 1745
		Color(238, 198, 128, 0), -- 1746
		16 -- 1747
	) -- 1747
	local padX = 44 * s -- 1751
	local padY = 32 * s -- 1752
	local inX = bx + padX -- 1753
	local inY = by + padY -- 1754
	local inW = bw - padX * 2 -- 1755
	local inH = bh - padY * 2 -- 1756
	local redSilk = toColor( -- 1757
		PALETTE.rouge, -- 1757
		math.floor(132 * reveal + 0.5) -- 1757
	) -- 1757
	local redFaint = toColor( -- 1758
		PALETTE.rouge, -- 1758
		math.floor(70 * reveal + 0.5) -- 1758
	) -- 1758
	uiInkDraw:drawRect( -- 1759
		Rect(inX, inY, inW, inH), -- 1759
		Color(0, 0, 0, 0), -- 1759
		1, -- 1759
		redSilk -- 1759
	) -- 1759
	uiInkDraw:drawRect( -- 1760
		Rect(inX + 4 * s, inY + 4 * s, inW - 8 * s, inH - 8 * s), -- 1760
		Color(0, 0, 0, 0), -- 1760
		0.6, -- 1760
		redFaint -- 1760
	) -- 1760
	local headY = inY + inH - 28 * s -- 1763
	ctx.texts:put( -- 1764
		"md", -- 1764
		"北塔值夜收籍 · 末页", -- 1764
		inX + 18 * s, -- 1764
		headY, -- 1764
		toColor(PALETTE.xuanInk), -- 1764
		0, -- 1764
		0.5, -- 1764
		"Left", -- 1764
		2.2, -- 1764
		0.96 * reveal, -- 1764
		0 -- 1764
	) -- 1764
	ctx.texts:put( -- 1765
		"xs", -- 1765
		"宁村北塔", -- 1765
		inX + inW - 18 * s, -- 1765
		headY, -- 1765
		toColor(PALETTE.xuanInkSub), -- 1765
		1, -- 1765
		0.5, -- 1765
		"Right", -- 1765
		1.8, -- 1765
		0.8 * reveal, -- 1765
		0 -- 1765
	) -- 1765
	uiInkDraw:drawSegment( -- 1766
		Vec2(inX + 14 * s, headY - 22 * s), -- 1766
		Vec2(inX + inW - 14 * s, headY - 22 * s), -- 1766
		0.9, -- 1766
		redSilk -- 1766
	) -- 1766
	local row1Y = oy + ____exports.TOWER_SHOT_LAYOUT.row1Y * s -- 1769
	local row1SubY = oy + ____exports.TOWER_SHOT_LAYOUT.row1SubY * s -- 1770
	local r1Prog = smoothstep(____exports.TOWER_ENDING_TIMINGS.row1StartSec, ____exports.TOWER_ENDING_TIMINGS.row1EndSec, t) -- 1771
	ctx.texts:put( -- 1772
		"sm", -- 1772
		"肆拾壹", -- 1772
		inX + 18 * s, -- 1772
		row1Y, -- 1772
		toColor(PALETTE.rouge), -- 1772
		0, -- 1772
		0.5, -- 1772
		"Left", -- 1772
		1, -- 1772
		0.94 * reveal, -- 1772
		0 -- 1772
	) -- 1772
	if r1Prog > 0.02 then -- 1772
		ctx.texts:put( -- 1774
			"md", -- 1774
			joinPrefixTokens(ROW1_TOKENS, r1Prog), -- 1774
			inX + 96 * s, -- 1774
			row1Y, -- 1774
			toColor(PALETTE.xuanInk), -- 1774
			0, -- 1774
			0.5, -- 1774
			"Left", -- 1774
			1.6, -- 1774
			0.96 * math.min(1, r1Prog * 1.4), -- 1774
			0 -- 1774
		) -- 1774
	end -- 1774
	if r1Prog > 0.65 then -- 1774
		local subA = smoothstep(0.65, 1, r1Prog) * reveal -- 1777
		local subText = route == "child" and "怀宁村所铜腰牌、手书一纸；守城戍卒周戍所托。" or "与守城戍卒同行抵塔，安然入室。" -- 1778
		ctx.texts:put( -- 1781
			"xs", -- 1781
			subText, -- 1781
			inX + 96 * s, -- 1781
			row1SubY, -- 1781
			toColor(PALETTE.xuanInkSub), -- 1781
			0, -- 1781
			0.5, -- 1781
			"Left", -- 1781
			0.6, -- 1781
			0.88 * subA, -- 1781
			0 -- 1781
		) -- 1781
	end -- 1781
	uiInkDraw:drawSegment( -- 1783
		Vec2(inX + 16 * s, row1SubY - 24 * s), -- 1783
		Vec2(inX + inW - 16 * s, row1SubY - 24 * s), -- 1783
		0.7, -- 1783
		redFaint -- 1783
	) -- 1783
	local row2Y = oy + ____exports.TOWER_SHOT_LAYOUT.row2Y * s -- 1786
	local row2SubY = oy + ____exports.TOWER_SHOT_LAYOUT.row2SubY * s -- 1787
	ctx.texts:put( -- 1788
		"sm", -- 1788
		"肆拾贰", -- 1788
		inX + 18 * s, -- 1788
		row2Y, -- 1788
		toColor(PALETTE.rouge), -- 1788
		0, -- 1788
		0.5, -- 1788
		"Left", -- 1788
		1, -- 1788
		0.94 * reveal, -- 1788
		0 -- 1788
	) -- 1788
	if route == "child" then -- 1788
		local lineA = math.floor((105 + 55 * lampProg) * reveal + 0.5) -- 1792
		uiInkDraw:drawSegment( -- 1793
			Vec2(inX + 96 * s, row2Y - 9 * s), -- 1794
			Vec2(inX + inW - 26 * s, row2Y - 9 * s), -- 1795
			1, -- 1796
			toColor(PALETTE.xuanInkSub, lineA) -- 1797
		) -- 1797
	else -- 1797
		local r2Prog = smoothstep(4.6, 5.55, t) -- 1801
		if r2Prog <= 0.02 then -- 1801
			uiInkDraw:drawSegment( -- 1803
				Vec2(inX + 96 * s, row2Y - 9 * s), -- 1804
				Vec2(inX + inW - 26 * s, row2Y - 9 * s), -- 1805
				0.9, -- 1806
				toColor( -- 1807
					PALETTE.xuanInkSub, -- 1807
					math.floor(105 * reveal + 0.5) -- 1807
				) -- 1807
			) -- 1807
		else -- 1807
			ctx.texts:put( -- 1810
				"md", -- 1810
				joinPrefixTokens(ROW2_SOLDIER_TOKENS, r2Prog), -- 1810
				inX + 96 * s, -- 1810
				row2Y, -- 1810
				toColor(PALETTE.xuanInk), -- 1810
				0, -- 1810
				0.5, -- 1810
				"Left", -- 1810
				1.6, -- 1810
				0.96 * math.min(1, r2Prog * 1.4), -- 1810
				0 -- 1810
			) -- 1810
			if r2Prog > 0.65 then -- 1810
				local subA = smoothstep(0.65, 1, r2Prog) * reveal -- 1812
				ctx.texts:put( -- 1813
					"xs", -- 1813
					"守城戍卒亲口报出姓名，两人俱安。", -- 1813
					inX + 96 * s, -- 1813
					row2SubY, -- 1813
					toColor(PALETTE.xuanInkSub), -- 1813
					0, -- 1813
					0.5, -- 1813
					"Left", -- 1813
					0.6, -- 1813
					0.88 * subA, -- 1813
					0 -- 1813
				) -- 1813
			end -- 1813
		end -- 1813
	end -- 1813
	uiInkDraw:drawSegment( -- 1817
		Vec2(inX + 16 * s, row2SubY - 24 * s), -- 1817
		Vec2(inX + inW - 16 * s, row2SubY - 24 * s), -- 1817
		0.7, -- 1817
		redFaint -- 1817
	) -- 1817
	local colophonA = smoothstep(6.7, 7.6, t) * reveal -- 1820
	if colophonA > 0.02 then -- 1820
		local signY = inY + 34 * s -- 1822
		ctx.texts:put( -- 1823
			"banner", -- 1823
			"向西守望", -- 1823
			midX - 24 * s, -- 1823
			signY, -- 1823
			toColor(PALETTE.xuanInk), -- 1823
			0.5, -- 1823
			0.5, -- 1823
			"Center", -- 1823
			6, -- 1823
			0.88 * colophonA, -- 1823
			0 -- 1823
		) -- 1823
	end -- 1823
	self:drawGuardBrushHand( -- 1827
		uiInkDraw, -- 1827
		uiArt, -- 1827
		route, -- 1827
		s, -- 1827
		ox, -- 1827
		oy -- 1827
	) -- 1827
end -- 1705
function TowerEndingsPlugin.prototype.drawGuardBrushHand(self, uiInkDraw, uiArt, route, s, ox, oy) -- 1830
	local t = self.seqElapsed -- 1838
	local hoverX = ox + ____exports.TOWER_SHOT_LAYOUT.brushHoverTipX * s -- 1839
	local hoverY = oy + ____exports.TOWER_SHOT_LAYOUT.brushHoverTipY * s -- 1840
	local row1X0 = hoverX -- 1841
	local row1X1 = hoverX + 142 * s -- 1842
	local row1Y = oy + ____exports.TOWER_SHOT_LAYOUT.row1Y * s -- 1843
	local tipX = hoverX -- 1845
	local tipY = hoverY -- 1846
	local alpha = 0 -- 1847
	local lifted = 0 -- 1848
	if t >= 2 and t < ____exports.TOWER_ENDING_TIMINGS.row1EndSec then -- 1848
		local k = smoothstep(____exports.TOWER_ENDING_TIMINGS.row1StartSec, ____exports.TOWER_ENDING_TIMINGS.row1EndSec, t) -- 1852
		tipX = lerp(row1X0, row1X1, k) -- 1853
		tipY = row1Y + math.sin(k * math.pi * 6) * 3.5 * s -- 1854
		alpha = smoothstep(2, 2.2, t) -- 1855
		lifted = (1 - smoothstep(2.12, 2.22, t)) * 12 * s -- 1856
	elseif t >= ____exports.TOWER_ENDING_TIMINGS.row1EndSec and t < ____exports.TOWER_ENDING_TIMINGS.pivotEndSec then -- 1856
		local moveK = smoothstep(____exports.TOWER_ENDING_TIMINGS.row1EndSec, 3.6, t) -- 1859
		tipX = lerp(row1X1, hoverX, moveK) -- 1860
		tipY = lerp(row1Y, hoverY, moveK) -- 1861
		alpha = 1 -- 1862
		lifted = 9 * s + math.sin(self.animTime * 2.4) * 1.2 * s -- 1863
	elseif route == "child" and t >= ____exports.TOWER_ENDING_TIMINGS.pivotEndSec and t < 4.95 then -- 1863
		local outK = smoothstep(____exports.TOWER_ENDING_TIMINGS.pivotEndSec, 4.95, t) -- 1866
		tipX = hoverX + outK * 140 * s -- 1867
		tipY = hoverY + outK * 46 * s -- 1868
		lifted = (9 + outK * 28) * s -- 1869
		alpha = 1 - outK -- 1870
	elseif route == "soldier" and t >= ____exports.TOWER_ENDING_TIMINGS.pivotEndSec and t < 6.05 then -- 1870
		if t < 4.6 then -- 1870
			local dipK = smoothstep(____exports.TOWER_ENDING_TIMINGS.pivotEndSec, 4.6, t) -- 1874
			tipX = hoverX -- 1875
			tipY = hoverY -- 1876
			lifted = lerp(9 * s, 0, dipK) -- 1877
			alpha = 1 -- 1878
		elseif t < 5.55 then -- 1878
			local wK = smoothstep(4.6, 5.55, t) -- 1880
			tipX = lerp(hoverX, hoverX + 216 * s, wK) -- 1881
			tipY = hoverY - 2 * s + math.sin(wK * math.pi * 8) * 3.2 * s -- 1882
			lifted = 0 -- 1883
			alpha = 1 -- 1884
		else -- 1884
			local outK = smoothstep(5.55, 6.05, t) -- 1886
			tipX = hoverX + 216 * s + outK * 115 * s -- 1887
			tipY = hoverY + outK * 52 * s -- 1888
			lifted = outK * 24 * s -- 1889
			alpha = 1 - outK -- 1890
		end -- 1890
	end -- 1890
	if alpha <= 0.02 then -- 1890
		return -- 1895
	end -- 1895
	local a = math.floor(255 * clamp01(alpha) + 0.5) -- 1898
	local bx = tipX -- 1899
	local by = tipY + lifted -- 1900
	uiInkDraw:drawEllipse( -- 1902
		Vec2(tipX + 4 * s, tipY - 3 * s), -- 1902
		(5 + lifted * 0.22) * s, -- 1902
		2.8 * s, -- 1902
		Color( -- 1902
			20, -- 1902
			18, -- 1902
			16, -- 1902
			math.floor(78 * alpha + 0.5) -- 1902
		) -- 1902
	) -- 1902
	if uiArt:tryPlacePath( -- 1902
		"assets/art/cutscene_story_parts.clip|guard_brush_hand", -- 1905
		"fe05_guard_brush_hand", -- 1906
		bx, -- 1907
		by, -- 1908
		344 * s, -- 1909
		268 * s, -- 1910
		{ -- 1911
			anchorX = 0.03, -- 1912
			anchorY = 0.03, -- 1913
			opacity = clamp01(alpha), -- 1914
			smooth = true, -- 1915
			layer = 6 -- 1916
		} -- 1916
	) then -- 1916
		return -- 1919
	end -- 1919
	uiInkDraw:drawPolygon( -- 1922
		{ -- 1922
			Vec2(bx, by), -- 1923
			Vec2(bx + 15 * s, by - 4 * s), -- 1924
			Vec2(bx + 10 * s, by + 8 * s) -- 1925
		}, -- 1925
		Color(22, 22, 26, a) -- 1926
	) -- 1926
	uiInkDraw:drawSegment( -- 1927
		Vec2(bx + 12 * s, by + 2 * s), -- 1927
		Vec2(bx + 122 * s, by + 34 * s), -- 1927
		6.8 * s, -- 1927
		Color(142, 110, 74, a) -- 1927
	) -- 1927
end -- 1830
function TowerEndingsPlugin.prototype.drawDeskPropsAndBowl(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, route, s, ox, oy) -- 1930
	local t = self.seqElapsed -- 1941
	local ncX = ox + ____exports.TOWER_SHOT_LAYOUT.needleCaseDeskX * s -- 1942
	local ncY = oy + ____exports.TOWER_SHOT_LAYOUT.needleCaseDeskY * s -- 1943
	local bowlX = ox + ____exports.TOWER_SHOT_LAYOUT.bowlRimX * s -- 1944
	local bowlY = oy + ____exports.TOWER_SHOT_LAYOUT.bowlRimY * s -- 1945
	if route == "child" then -- 1945
		local propA = smoothstep(1.55, 2.05, t) -- 1948
		if propA > 0.02 then -- 1948
			self:drawNeedleCaseOnDesk( -- 1950
				uiDraw, -- 1950
				uiInkDraw, -- 1950
				uiArt, -- 1950
				ncX + 42 * s, -- 1950
				ncY - 22 * s, -- 1950
				s, -- 1950
				propA, -- 1950
				true -- 1950
			) -- 1950
		end -- 1950
		local noteReadA = smoothstep(1.65, 2.1, t) * (1 - smoothstep(3.65, 4.15, t)) -- 1952
		if noteReadA > 0.02 then -- 1952
			local cardX = ncX + 52 * s -- 1954
			local cardY = ncY + 72 * s -- 1955
			local cardW = math.max(210, 236 * s) -- 1956
			local note = wrapBlock(NEEDLE_NOTE_LINES[1], cardW - 24, 15, 0.6) -- 1957
			local lineStep = math.max(16, 16 * s) -- 1958
			local cardH = math.max(60 * s, 32 + #note.lines * lineStep) -- 1959
			uiInkDraw:drawRect( -- 1960
				Rect(cardX - cardW * 0.5, cardY - cardH * 0.5, cardW, cardH), -- 1961
				toColor( -- 1962
					PALETTE.xuanPaper, -- 1962
					math.floor(238 * noteReadA + 0.5) -- 1962
				), -- 1962
				1, -- 1963
				toColor( -- 1964
					PALETTE.rouge, -- 1964
					math.floor(110 * noteReadA + 0.5) -- 1964
				) -- 1964
			) -- 1964
			local firstLineY = cardY + cardH * 0.5 - 15 -- 1966
			local ni = 0 -- 1967
			do -- 1967
				ni = 0 -- 1968
				while ni < #note.lines do -- 1968
					ctx.texts:put( -- 1969
						"xs", -- 1969
						note.lines[ni + 1], -- 1969
						cardX, -- 1969
						firstLineY - ni * lineStep, -- 1969
						toColor(PALETTE.xuanInk), -- 1969
						0.5, -- 1969
						0.5, -- 1969
						"Center", -- 1969
						0.6, -- 1969
						0.94 * noteReadA, -- 1969
						0 -- 1969
					) -- 1969
					ni = ni + 1 -- 1968
				end -- 1968
			end -- 1968
			local signY = cardY - cardH * 0.5 + 11 -- 1971
			ctx.texts:put( -- 1972
				"xs", -- 1972
				"—— " .. NEEDLE_NOTE_LINES[2], -- 1972
				cardX + cardW * 0.5 - 14, -- 1972
				signY, -- 1972
				toColor(PALETTE.xuanInkSub), -- 1972
				1, -- 1972
				0.5, -- 1972
				"Right", -- 1972
				0.8, -- 1972
				0.88 * noteReadA, -- 1972
				0 -- 1972
			) -- 1972
		end -- 1972
		local bowlK = smoothstep(4.35, 5.15, t) -- 1974
		if bowlK > 0.02 then -- 1974
			local bx = lerp(bowlX + 135 * s, bowlX, bowlK) -- 1976
			self:drawWarmPorcelainBowl( -- 1977
				uiDraw, -- 1977
				uiInkDraw, -- 1977
				uiArt, -- 1977
				uiGlow, -- 1977
				bx, -- 1977
				bowlY, -- 1977
				s, -- 1977
				bowlK, -- 1977
				false, -- 1977
				0 -- 1977
			) -- 1977
		end -- 1977
	else -- 1977
		local needleK = smoothstep(5.45, 6.15, t) -- 1980
		if needleK > 0.02 then -- 1980
			local ny = lerp(ncY + 26 * s, ncY - 22 * s, needleK) -- 1982
			self:drawNeedleCaseOnDesk( -- 1983
				uiDraw, -- 1983
				uiInkDraw, -- 1983
				uiArt, -- 1983
				ncX + 64 * s, -- 1983
				ny, -- 1983
				s, -- 1983
				needleK, -- 1983
				false -- 1983
			) -- 1983
		end -- 1983
		local bowlK = smoothstep(5.8, 6.65, t) -- 1985
		if bowlK > 0.02 then -- 1985
			local by = lerp(bowlY - 54 * s, bowlY, bowlK) -- 1987
			local handsK = smoothstep(5.95, 6.75, t) -- 1988
			self:drawWarmPorcelainBowl( -- 1989
				uiDraw, -- 1989
				uiInkDraw, -- 1989
				uiArt, -- 1989
				uiGlow, -- 1989
				bowlX, -- 1989
				by, -- 1989
				s, -- 1989
				bowlK, -- 1989
				true, -- 1989
				handsK -- 1989
			) -- 1989
		end -- 1989
		local cuffK = smoothstep(4.25, 4.85, t) -- 1992
		if cuffK > 0.02 then -- 1992
			drawPatchedCuff(uiInkDraw, uiGlow, { -- 1994
				wristX = ox + 116 * s, -- 1995
				wristY = oy + 168 * s, -- 1996
				angleRad = 0.06, -- 1997
				scale = 0.74 * s, -- 1998
				pose = "open", -- 1999
				opacity = 0.94 * cuffK, -- 2000
				stitchHighlight = 0.34, -- 2001
				warmth = 0.72, -- 2002
				uiArt = uiArt, -- 2003
				instanceKey = "fe05_m03_desk_cuff", -- 2004
				layer = 5 -- 2005
			}) -- 2005
		end -- 2005
	end -- 2005
end -- 1930
function TowerEndingsPlugin.prototype.drawNeedleCaseOnDesk(self, bgDraw, inkDraw, uiArt, cx, cy, s, alpha, withNote) -- 2012
	local a = math.floor(255 * clamp01(alpha) + 0.5) -- 2022
	bgDraw:drawEllipse( -- 2023
		Vec2(cx + 4 * s, cy - 32 * s), -- 2023
		44 * s, -- 2023
		12 * s, -- 2023
		Color( -- 2023
			10, -- 2023
			10, -- 2023
			14, -- 2023
			math.floor(130 * alpha + 0.5) -- 2023
		) -- 2023
	) -- 2023
	if not uiArt:tryPlacePath( -- 2023
		"assets/art/cutscene_cuff_rig.clip|needle_pouch_compass", -- 2025
		"fe05_desk_needle_pouch", -- 2026
		cx, -- 2027
		cy + 4 * s, -- 2028
		100 * s, -- 2029
		102 * s, -- 2030
		{ -- 2031
			anchorX = 0.5, -- 2032
			anchorY = 0.5, -- 2033
			angle = -10, -- 2034
			opacity = clamp01(alpha), -- 2035
			smooth = true, -- 2036
			layer = 5 -- 2037
		} -- 2037
	) then -- 2037
		inkDraw:drawPolygon( -- 2040
			{ -- 2040
				Vec2(cx - 32 * s, cy - 12 * s), -- 2041
				Vec2(cx + 26 * s, cy - 15 * s), -- 2042
				Vec2(cx + 30 * s, cy + 16 * s), -- 2043
				Vec2(cx - 28 * s, cy + 18 * s) -- 2044
			}, -- 2044
			Color(148, 124, 92, a), -- 2045
			1.3, -- 2045
			Color(88, 70, 50, a) -- 2045
		) -- 2045
	end -- 2045
	if withNote then -- 2045
		inkDraw:drawPolygon( -- 2049
			{ -- 2049
				Vec2(cx + 42 * s, cy - 18 * s), -- 2050
				Vec2(cx + 100 * s, cy - 12 * s), -- 2051
				Vec2(cx + 94 * s, cy + 24 * s), -- 2052
				Vec2(cx + 38 * s, cy + 18 * s) -- 2053
			}, -- 2053
			toColor(PALETTE.xuanPaper, a), -- 2054
			1, -- 2054
			toColor( -- 2054
				PALETTE.xuanInkSub, -- 2054
				math.floor(160 * alpha + 0.5) -- 2054
			) -- 2054
		) -- 2054
		inkDraw:drawSegment( -- 2055
			Vec2(cx + 50 * s, cy + 8 * s), -- 2055
			Vec2(cx + 84 * s, cy + 11 * s), -- 2055
			1.2 * s, -- 2055
			toColor( -- 2055
				PALETTE.xuanInk, -- 2055
				math.floor(170 * alpha + 0.5) -- 2055
			) -- 2055
		) -- 2055
		inkDraw:drawSegment( -- 2056
			Vec2(cx + 50 * s, cy - 2 * s), -- 2056
			Vec2(cx + 80 * s, cy + 1 * s), -- 2056
			1.2 * s, -- 2056
			toColor( -- 2056
				PALETTE.xuanInk, -- 2056
				math.floor(160 * alpha + 0.5) -- 2056
			) -- 2056
		) -- 2056
	end -- 2056
end -- 2012
function TowerEndingsPlugin.prototype.drawWarmPorcelainBowl(self, bgDraw, inkDraw, uiArt, glow, cx, cy, s, alpha, heldByTwoHands, handsK) -- 2061
	local op = clamp01(alpha) -- 2073
	bgDraw:drawEllipse( -- 2074
		Vec2(cx, cy - 46 * s), -- 2074
		64 * s, -- 2074
		14 * s, -- 2074
		Color( -- 2074
			8, -- 2074
			9, -- 2074
			14, -- 2074
			math.floor(138 * op + 0.5) -- 2074
		) -- 2074
	) -- 2074
	if not uiArt:tryPlacePath( -- 2074
		"assets/art/cutscene_story_parts.clip|porridge_bowl", -- 2076
		"fe05_desk_porridge_bowl", -- 2077
		cx, -- 2078
		cy - 4 * s, -- 2079
		162 * s, -- 2080
		124 * s, -- 2081
		{ -- 2082
			anchorX = 0.5, -- 2083
			anchorY = 0.5, -- 2084
			opacity = op, -- 2085
			smooth = true, -- 2086
			layer = 5 -- 2087
		} -- 2087
	) then -- 2087
		local a = math.floor(255 * op + 0.5) -- 2090
		inkDraw:drawEllipse( -- 2091
			Vec2(cx, cy + 8 * s), -- 2091
			64 * s, -- 2091
			21 * s, -- 2091
			Color(224, 218, 206, a) -- 2091
		) -- 2091
	end -- 2091
	local wi = 0 -- 2095
	do -- 2095
		wi = 0 -- 2096
		while wi < 4 do -- 2096
			local cyc = (self.animTime * 0.36 + wi * 0.25) % 1 -- 2097
			local sx = cx + (wi - 1.5) * 20 * s + math.sin(self.animTime * 1.4 + wi * 2.1) * (8 + cyc * 10) * s -- 2098
			local sy = cy + (24 + cyc * 58) * s -- 2099
			local sr = (18 + cyc * 24) * s -- 2100
			local wa = math.floor(math.sin(cyc * math.pi) * 34 * op + 0.5) -- 2101
			if wa > 2 then -- 2101
				fillRadialGlow( -- 2103
					glow, -- 2103
					sx, -- 2103
					sy, -- 2103
					sr, -- 2103
					sr * 1.35, -- 2103
					Color(246, 238, 224, wa), -- 2103
					Color(246, 238, 224, 0), -- 2103
					12 -- 2103
				) -- 2103
			end -- 2103
			wi = wi + 1 -- 2096
		end -- 2096
	end -- 2096
	if heldByTwoHands and handsK > 0.02 then -- 2096
		local liftY = (1 - handsK) * 36 * s -- 2109
		local handOp = clamp01(handsK * op) -- 2110
		uiArt:tryPlacePath( -- 2111
			"assets/art/cutscene_story_parts.clip|xiaoman_cup_hands", -- 2112
			"fe05_m03_xiaoman_cup_hands", -- 2113
			cx, -- 2114
			cy - 34 * s - liftY, -- 2115
			258 * s, -- 2116
			186 * s, -- 2117
			{ -- 2118
				anchorX = 0.5, -- 2119
				anchorY = 0.5, -- 2120
				opacity = handOp, -- 2121
				smooth = true, -- 2122
				layer = 6 -- 2123
			} -- 2123
		) -- 2123
	end -- 2123
end -- 2061
function TowerEndingsPlugin.prototype.drawMingLantern(self, draw, glow, cx, cy, scale, alpha, warmth) -- 2130
	local a = math.floor(255 * clamp01(alpha) + 0.5) -- 2139
	local flicker = 0.92 + 0.08 * math.sin(self.animTime * 7.2) -- 2140
	draw:drawSegment( -- 2142
		Vec2(cx - 10 * scale, cy + 28 * scale), -- 2142
		Vec2(cx, cy + 40 * scale), -- 2142
		1.8 * scale, -- 2142
		Color(88, 86, 82, a) -- 2142
	) -- 2142
	draw:drawSegment( -- 2143
		Vec2(cx + 10 * scale, cy + 28 * scale), -- 2143
		Vec2(cx, cy + 40 * scale), -- 2143
		1.8 * scale, -- 2143
		Color(88, 86, 82, a) -- 2143
	) -- 2143
	draw:drawRect( -- 2145
		Rect(cx - 17 * scale, cy + 22 * scale, 34 * scale, 7 * scale), -- 2145
		Color(62, 46, 34, a), -- 2145
		1, -- 2145
		Color(118, 92, 66, a) -- 2145
	) -- 2145
	draw:drawRect( -- 2146
		Rect(cx - 18 * scale, cy - 26 * scale, 36 * scale, 8 * scale), -- 2146
		Color(62, 46, 34, a), -- 2146
		1, -- 2146
		Color(118, 92, 66, a) -- 2146
	) -- 2146
	draw:drawRect( -- 2148
		Rect(cx - 14 * scale, cy - 18 * scale, 28 * scale, 40 * scale), -- 2149
		Color( -- 2150
			238, -- 2150
			198, -- 2150
			132, -- 2150
			math.floor(230 * alpha * (0.75 + 0.25 * warmth) + 0.5) -- 2150
		), -- 2150
		1.4 * scale, -- 2151
		Color(94, 70, 48, a) -- 2152
	) -- 2152
	draw:drawSegment( -- 2154
		Vec2(cx, cy - 18 * scale), -- 2154
		Vec2(cx, cy + 22 * scale), -- 2154
		1.1 * scale, -- 2154
		Color( -- 2154
			94, -- 2154
			70, -- 2154
			48, -- 2154
			math.floor(150 * alpha + 0.5) -- 2154
		) -- 2154
	) -- 2154
	draw:drawEllipse( -- 2155
		Vec2(cx, cy + 2 * scale), -- 2155
		4.6 * scale * flicker, -- 2155
		8.5 * scale * flicker, -- 2155
		Color(255, 244, 212, a) -- 2155
	) -- 2155
	fillRadialGlow( -- 2157
		glow, -- 2158
		cx, -- 2158
		cy + 2 * scale, -- 2158
		94 * scale * flicker * (0.75 + 0.35 * warmth), -- 2159
		94 * scale * flicker * (0.75 + 0.35 * warmth), -- 2160
		Color( -- 2161
			250, -- 2161
			208, -- 2161
			132, -- 2161
			math.floor(128 * alpha * warmth + 0.5) -- 2161
		), -- 2161
		Color(228, 162, 74, 0), -- 2162
		16 -- 2163
	) -- 2163
end -- 2130
function TowerEndingsPlugin.prototype.drawDialogueSubtitle(self, uiDraw, uiInkDraw, uiArt, ctx, route, s, barH) -- 2167
	local line = self.lastSubtitle -- 2176
	if line ~= "" then -- 2176
		local cy = barH + 42 * s -- 2178
		local isSpoken = line == F03_DIALOGUE or line == M03_DIALOGUE or line == F03_ASK_BROTHER or line == F03_ANSWER_BROTHER -- 2179
		if isSpoken then -- 2179
			local sp = line == M03_DIALOGUE and "zhoushu" or (line == F03_ASK_BROTHER and "guard" or "xiaoman") -- 2182
			local who = line == M03_DIALOGUE and "周戍" or (line == F03_ASK_BROTHER and "守卒" or "小满") -- 2185
			drawCinematicDialoguePanel( -- 2188
				uiDraw, -- 2188
				uiInkDraw, -- 2188
				nil, -- 2188
				uiArt, -- 2188
				ctx.texts, -- 2188
				{ -- 2188
					speaker = sp, -- 2189
					who = who, -- 2190
					text = line, -- 2191
					alpha = 0.98, -- 2192
					elapsed = 0.4, -- 2193
					cx = ctx.uiW * 0.5, -- 2194
					cy = cy, -- 2195
					maxW = math.min(ctx.uiW - 80 * s, 780 * s), -- 2196
					slotPrefix = "fe05_spoken", -- 2197
					pulsePhase = self.animTime -- 2198
				} -- 2198
			) -- 2198
		else -- 2198
			local stripW = math.min(ctx.uiW - 120 * s, 720 * s) -- 2201
			local sub = wrapBlock(line, stripW - 28, 18, 1) -- 2202
			local stripH = 44 * s + (#sub.lines - 1) * 22 -- 2203
			drawSilkVeil( -- 2204
				uiDraw, -- 2204
				uiArt, -- 2204
				"fe05_sub_veil", -- 2204
				ctx.uiW * 0.5, -- 2204
				cy, -- 2204
				stripW, -- 2204
				stripH, -- 2204
				PALETTE.inkWash, -- 2204
				0.8, -- 2204
				3 -- 2204
			) -- 2204
			drawHairline( -- 2205
				uiInkDraw, -- 2205
				uiArt, -- 2205
				"fe05_sub_hair", -- 2205
				ctx.uiW * 0.5, -- 2205
				cy + stripH * 0.5 - 3 * s, -- 2205
				stripW * 0.68, -- 2205
				PALETTE.silkDim, -- 2205
				0.5, -- 2205
				true, -- 2205
				4 -- 2205
			) -- 2205
			local si = 0 -- 2206
			do -- 2206
				si = 0 -- 2207
				while si < #sub.lines do -- 2207
					ctx.texts:put( -- 2208
						"sm", -- 2209
						sub.lines[si + 1], -- 2210
						ctx.uiW * 0.5, -- 2211
						cy - 1 * s + (#sub.lines - 1) * 11 - si * 22, -- 2212
						toColor(PALETTE.textBright), -- 2213
						0.5, -- 2214
						0.5, -- 2215
						"Center", -- 2216
						1, -- 2217
						0.96, -- 2218
						0.08 -- 2219
					) -- 2219
					si = si + 1 -- 2207
				end -- 2207
			end -- 2207
		end -- 2207
	end -- 2207
	if ctx.view.assistHintsEnabled and self.confirmReady then -- 2207
		local rawHint = route == "child" and "按 E 收页 · 尾声与史话   ·   Esc 暂歇" or "团圆尾声   ·   按 E 收页与史话   ·   Esc 暂歇" -- 2227
		local hint = getActiveTarget():adaptHintSentence(rawHint, ctx.input.inputMode, ctx.input.gamepadLayout) -- 2230
		ctx.texts:put( -- 2231
			"xs", -- 2231
			hint, -- 2231
			ctx.uiW * 0.5, -- 2231
			barH * 0.5, -- 2231
			toColor(PALETTE.textMid), -- 2231
			0.5, -- 2231
			0.5, -- 2231
			"Center", -- 2231
			1.4, -- 2231
			0.88, -- 2231
			0.08 -- 2231
		) -- 2231
	end -- 2231
end -- 2167
function ____exports.createTowerEndingsPlugin() -- 2236
	return __TS__New(____exports.TowerEndingsPlugin) -- 2237
end -- 2236
--- 供 M2 接线或独立验收脚本一键挂载（按 id 幂等覆盖）
function ____exports.attachTowerEndingsPlugin(fe) -- 2241
	local plugin = __TS__New(____exports.TowerEndingsPlugin) -- 2242
	fe:registerPlugin(plugin) -- 2243
	return plugin -- 2244
end -- 2241
return ____exports -- 2241