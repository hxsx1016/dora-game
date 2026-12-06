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
	local isTower = p.room.key == "tower" -- 631
	local alreadyCutscenePhase = isTower and (p.phase == "tower-given" or p.phase == "tower-end") -- 632
	local alreadyIndoorPhase = isTower and (p.phase == "tower-enter" or p.phase == "tower-desk" or alreadyCutscenePhase) -- 633
	local sameRunIndoorRetry = isTower and self.lastRoomKey == "tower" and self.doorOpened and p.run == self.lastRunRef and route == self.activeRoute and (p.checkpoint > 0 or alreadyIndoorPhase) -- 638
	self.activeRoute = route -- 645
	self.lastRoomKey = p.room.key -- 646
	self.lastRunRef = p.run -- 647
	if not isTower then -- 647
		self:clearSequenceState(false) -- 650
		self.indoorRetryCount = 0 -- 651
		self.doorClosedAfterRetry = false -- 652
		return -- 653
	end -- 653
	if sameRunIndoorRetry or alreadyCutscenePhase then -- 653
		self.indoorRetryCount = self.indoorRetryCount + 1 -- 658
		self.doorClosedAfterRetry = false -- 659
		self:clearSequenceState(true) -- 660
		if p.phase == "tower-end" then -- 660
			self.seqElapsed = ____exports.TOWER_ENDING_TIMINGS.divergeEndSec -- 662
			self:syncDerivedMilestones(self.seqElapsed, route) -- 663
		end -- 663
		return -- 665
	end -- 665
	if p.phase == "tower-enter" or p.phase == "tower-desk" then -- 665
		self:clearSequenceState(false) -- 670
		self.doorOpened = true -- 671
		self.replyKnockCount = 2 -- 672
		self.active = false -- 673
		return -- 674
	end -- 674
	self:clearSequenceState(false) -- 678
	self.indoorRetryCount = 0 -- 679
	self.doorClosedAfterRetry = false -- 680
end -- 620
function TowerEndingsPlugin.prototype.update(self, ctx) -- 683
	self:syncRuntimeHook() -- 684
	self.lastUiW = ctx.uiW -- 685
	self.lastUiH = ctx.uiH -- 686
	local p = ctx.p -- 687
	if not self.rehearsalActive and p.room.key ~= "tower" then -- 687
		if self.loopsActive then -- 687
			ctx.audio:stopLoop("tower_wind_cold", 0.15) -- 691
			ctx.audio:stopLoop("tower_room_warm", 0.15) -- 692
			self.loopsActive = false -- 693
		end -- 693
		self.active = false -- 695
		return -- 696
	end -- 696
	local route = self:resolveRoute(p, ctx.view) -- 699
	self.activeRoute = route -- 700
	if not self.rehearsalActive then -- 700
		self:stepLiveSync(ctx, route) -- 703
	else -- 703
		self:stepRehearsal(ctx, route) -- 705
	end -- 705
	if not self.active then -- 705
		local inInteractiveHall = not self.rehearsalActive and p.room.key == "tower" and (p.phase == "tower-enter" or p.phase == "tower-desk") -- 709
		if self.loopsActive and not inInteractiveHall then -- 709
			ctx.audio:stopLoop("tower_wind_cold", 0.15) -- 712
			ctx.audio:stopLoop("tower_room_warm", 0.15) -- 713
			self.loopsActive = false -- 714
		end -- 714
		return -- 716
	end -- 716
	if not ctx.paused and ctx.worldDt > 0 then -- 716
		self.animTime = self.animTime + ctx.worldDt -- 721
		self:syncDerivedMilestones(self.seqElapsed, route) -- 722
		self:syncAudioCues(ctx.audio, ctx, route) -- 723
		self:stepInputGuard(ctx.input) -- 724
	elseif not ctx.paused then -- 724
		self:syncDerivedMilestones(self.seqElapsed, route) -- 727
		self:stepInputGuard(ctx.input) -- 728
	end -- 728
	self.lastSubtitle = self:composeSubtitle(route) -- 731
end -- 683
function TowerEndingsPlugin.prototype.stepLiveSync(self, ctx, route) -- 734
	local p = ctx.p -- 735
	local phase = p.phase -- 736
	local cameFromKnock = self.prevPhase == "tower-knock" -- 737
	local justEnteredKnock = self.prevPhase ~= "tower-knock" and phase == "tower-knock" -- 738
	local justEnteredEnter = self.prevPhase ~= "tower-enter" and phase == "tower-enter" -- 739
	local justEnteredGiven = self.prevPhase ~= "tower-given" and phase == "tower-given" -- 740
	local justEnteredEnd = self.prevPhase ~= "tower-end" and phase == "tower-end" -- 741
	self.prevPhase = phase -- 742
	if phase == "tower-wait" then -- 742
		self.doorOpenOverlayElapsed = -1 -- 746
		self.active = false -- 747
		return -- 748
	end -- 748
	if phase == "tower-enter" then -- 748
		self.doorOpened = true -- 753
		self.replyKnockCount = math.max(2, self.replyKnockCount) -- 754
		if justEnteredEnter and self.indoorRetryCount == 0 and not ctx.paused then -- 754
			local tick = p.ticks -- 756
			self:playTowerOnce( -- 757
				ctx.audio, -- 757
				"reply1", -- 757
				"sfx", -- 757
				____exports.TOWER_AUDIO_FILES.reply1, -- 757
				0.78, -- 757
				"tower:reply:1", -- 757
				tick -- 757
			) -- 757
			self:playTowerOnce( -- 758
				ctx.audio, -- 758
				"reply2", -- 758
				"sfx", -- 758
				____exports.TOWER_AUDIO_FILES.reply2, -- 758
				0.8, -- 758
				"tower:reply:2", -- 758
				tick -- 758
			) -- 758
			self:playTowerOnce( -- 759
				ctx.audio, -- 759
				"door_open", -- 759
				"sfx", -- 759
				____exports.TOWER_AUDIO_FILES.doorOpen, -- 759
				0.84, -- 759
				"tower:door_open", -- 759
				tick -- 759
			) -- 759
			ctx.audio:playLoop( -- 760
				"tower_room_warm", -- 760
				"ambience", -- 760
				____exports.TOWER_AUDIO_FILES.roomWarm, -- 760
				0.28, -- 760
				tick -- 760
			) -- 760
			self.loopsActive = true -- 761
			if cameFromKnock and (ctx.cam.projection == nil or route ~= "child") then -- 761
				self.doorOpenOverlayElapsed = 0 -- 763
			end -- 763
		end -- 763
		if self.doorOpenOverlayElapsed >= 0 then -- 763
			if p.player.x >= p.ox + 520 then -- 763
				self.doorOpenOverlayElapsed = -1 -- 768
			elseif not ctx.paused and ctx.worldDt > 0 then -- 768
				self.doorOpenOverlayElapsed = self.doorOpenOverlayElapsed + ctx.worldDt -- 770
				if self.doorOpenOverlayElapsed >= 0.9 then -- 770
					self.doorOpenOverlayElapsed = -1 -- 772
				end -- 772
			end -- 772
		end -- 772
		self.seqElapsed = math.max(self.seqElapsed, ____exports.TOWER_ENDING_TIMINGS.doorOpenSec) -- 776
		self.active = false -- 777
		self:syncDerivedMilestones(self.seqElapsed, route) -- 778
		return -- 779
	end -- 779
	if phase == "tower-desk" then -- 779
		self.doorOpenOverlayElapsed = -1 -- 784
		self.doorOpened = true -- 785
		self.replyKnockCount = math.max(2, self.replyKnockCount) -- 786
		self.seqElapsed = math.max(self.seqElapsed, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec) -- 787
		self.active = false -- 788
		self:syncDerivedMilestones(self.seqElapsed, route) -- 789
		return -- 790
	end -- 790
	if not self.active then -- 790
		self.active = true -- 794
		self.staleInputMustRelease = ctx.input.interact.held or ctx.input.retry.held or ctx.input.interact.pressed -- 795
		self.confirmReady = false -- 796
	end -- 796
	if justEnteredKnock then -- 796
		self.seqElapsed = p.phaseTick / 60 -- 800
		self.holdElapsed = 0 -- 801
		self.staleInputMustRelease = true -- 802
		self.confirmReady = false -- 803
	elseif justEnteredGiven then -- 803
		self.doorOpened = true -- 805
		self.seqElapsed = math.max(self.seqElapsed, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec) -- 806
	elseif justEnteredEnd then -- 806
		self.doorOpened = true -- 808
		self.seqElapsed = math.max(self.seqElapsed, 3.6 + p.phaseTick / 60) -- 810
	end -- 810
	if not ctx.paused and #ctx.events.rawEvents > 0 then -- 810
		local i = 0 -- 815
		do -- 815
			i = 0 -- 816
			while i < #ctx.events.rawEvents do -- 816
				local ev = ctx.events.rawEvents[i + 1] -- 817
				if ev.name == "knock" then -- 817
					local cnt = type(ev.data.count) == "number" and ev.data.count or self.knockCount + 1 -- 819
					if cnt >= 1 and self.knockCount < 1 then -- 819
						self.knockCount = 1 -- 821
						self:playTowerOnce( -- 822
							ctx.audio, -- 822
							"knock1", -- 822
							"sfx", -- 822
							____exports.TOWER_AUDIO_FILES.knock1, -- 822
							0.88, -- 822
							"tower:knock:1", -- 822
							ev.tick, -- 822
							ev.seq -- 822
						) -- 822
					end -- 822
					if cnt >= 2 and self.knockCount < 2 then -- 822
						self.knockCount = 2 -- 825
						self:playTowerOnce( -- 826
							ctx.audio, -- 826
							"knock2", -- 826
							"sfx", -- 826
							____exports.TOWER_AUDIO_FILES.knock2, -- 826
							0.9, -- 826
							"tower:knock:2", -- 826
							ev.tick, -- 826
							ev.seq -- 826
						) -- 826
					end -- 826
				end -- 826
				i = i + 1 -- 816
			end -- 816
		end -- 816
	end -- 816
	if not ctx.paused and ctx.worldDt > 0 then -- 816
		if phase == "tower-knock" then -- 816
			local ____opt_11 = p.room.story -- 816
			local ____opt_9 = ____opt_11 and ____opt_11.tower -- 816
			local knockTicks = math.max(1, ____opt_9 and ____opt_9.knockTicks or 90) -- 835
			local frac = clamp01(p.phaseTick / knockTicks) -- 836
			local backendSec = math.min(____exports.TOWER_ENDING_TIMINGS.doorOpenSec - 0.001, frac * ____exports.TOWER_ENDING_TIMINGS.doorOpenSec) -- 837
			self.seqElapsed = math.max(self.seqElapsed, backendSec) -- 838
			if self.seqElapsed > ____exports.TOWER_ENDING_TIMINGS.doorOpenSec - 0.001 then -- 838
				self.seqElapsed = ____exports.TOWER_ENDING_TIMINGS.doorOpenSec - 0.001 -- 840
			end -- 840
		else -- 840
			self.seqElapsed = self.seqElapsed + ctx.worldDt -- 843
			if self.seqElapsed >= ____exports.TOWER_ENDING_TIMINGS.divergeEndSec then -- 843
				self.holdElapsed = self.holdElapsed + ctx.worldDt -- 845
			end -- 845
		end -- 845
	end -- 845
	if self.indoorRetryCount > 0 and not self.doorOpened then -- 845
		self.doorClosedAfterRetry = true -- 851
	end -- 851
	self:syncDerivedMilestones(self.seqElapsed, route) -- 853
end -- 734
function TowerEndingsPlugin.prototype.stepRehearsal(self, ctx, route) -- 856
	self.active = true -- 857
	if not ctx.paused and ctx.worldDt > 0 then -- 857
		self.seqElapsed = self.seqElapsed + ctx.worldDt -- 859
		if self.seqElapsed >= ____exports.TOWER_ENDING_TIMINGS.divergeEndSec then -- 859
			self.holdElapsed = self.holdElapsed + ctx.worldDt -- 861
		end -- 861
	end -- 861
	if self.indoorRetryCount > 0 and not self.doorOpened then -- 861
		self.doorClosedAfterRetry = true -- 865
	end -- 865
	self:syncDerivedMilestones(self.seqElapsed, route) -- 867
end -- 856
function TowerEndingsPlugin.prototype.syncDerivedMilestones(self, t, route) -- 870
	if t >= ____exports.TOWER_ENDING_TIMINGS.knock1Sec and self.knockCount < 1 then -- 870
		self.knockCount = 1 -- 872
	end -- 872
	if t >= ____exports.TOWER_ENDING_TIMINGS.knock2Sec and self.knockCount < 2 then -- 872
		self.knockCount = 2 -- 875
	end -- 875
	if t >= ____exports.TOWER_ENDING_TIMINGS.reply1Sec and self.replyKnockCount < 1 then -- 875
		self.replyKnockCount = 1 -- 878
	end -- 878
	if t >= ____exports.TOWER_ENDING_TIMINGS.reply2Sec and self.replyKnockCount < 2 then -- 878
		self.replyKnockCount = 2 -- 881
	end -- 881
	if t >= ____exports.TOWER_ENDING_TIMINGS.doorOpenSec then -- 881
		self.doorOpened = true -- 884
	end -- 884
	if t >= ____exports.TOWER_ENDING_TIMINGS.row1StartSec and not self.row1Written then -- 884
		self.row1Written = true -- 888
		self.registryAppendCount = self.registryAppendCount + 1 -- 889
	end -- 889
	if route == "soldier" and t >= 4.6 and not self.row2Written then -- 889
		self.row2Written = true -- 892
		self.registryAppendCount = self.registryAppendCount + 1 -- 893
	end -- 893
	if route == "child" and self.row2Written then -- 893
		self.row2Written = false -- 897
		self.registryAppendCount = self.row1Written and 1 or 0 -- 898
	end -- 898
end -- 870
function TowerEndingsPlugin.prototype.stepInputGuard(self, input) -- 902
	local keyHeld = input.interact.held or input.retry.held -- 903
	local keyPressed = input.interact.pressed or input.retry.pressed -- 904
	local readyTime = self.seqElapsed >= ____exports.TOWER_ENDING_TIMINGS.holdReadySec -- 905
	if self.staleInputMustRelease then -- 905
		if not keyHeld then -- 905
			self.staleInputMustRelease = false -- 909
		elseif keyPressed then -- 909
			self.earlyInputBlockedCount = self.earlyInputBlockedCount + 1 -- 911
		end -- 911
		self.confirmReady = false -- 913
		return -- 914
	end -- 914
	if not readyTime then -- 914
		if keyPressed then -- 914
			self.earlyInputBlockedCount = self.earlyInputBlockedCount + 1 -- 919
			self.staleInputMustRelease = keyHeld -- 920
		end -- 920
		self.confirmReady = false -- 922
		return -- 923
	end -- 923
	self.confirmReady = true -- 926
	if self.rehearsalActive and keyPressed then -- 926
		self.rehearsalAcknowledged = true -- 928
	end -- 928
end -- 902
function TowerEndingsPlugin.prototype.playTowerOnce(self, audio, tag, track, path, volume, cueId, tick, seq) -- 932
	if seq == nil then -- 932
		seq = -1 -- 940
	end -- 940
	local dedupeKey = (("tower:s" .. tostring(self.sessionId)) .. ":") .. tag -- 942
	audio:playOnce( -- 943
		dedupeKey, -- 943
		track, -- 943
		path, -- 943
		volume, -- 943
		cueId, -- 943
		tick, -- 943
		seq -- 943
	) -- 943
end -- 932
function TowerEndingsPlugin.prototype.syncAudioCues(self, audio, ctx, route) -- 946
	local t = self.seqElapsed -- 947
	local tick = ctx.p.ticks -- 948
	local indoorK = smoothstep(____exports.TOWER_ENDING_TIMINGS.doorOpenSec, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec + 0.5, t) -- 949
	self.loopsActive = true -- 952
	audio:playLoop( -- 953
		"tower_wind_cold", -- 953
		"wind", -- 953
		____exports.TOWER_AUDIO_FILES.windCold, -- 953
		lerp(0.36, 0.14, indoorK), -- 953
		tick -- 953
	) -- 953
	if indoorK > 0.05 then -- 953
		audio:playLoop( -- 955
			"tower_room_warm", -- 955
			"ambience", -- 955
			____exports.TOWER_AUDIO_FILES.roomWarm, -- 955
			lerp(0.06, 0.34, indoorK), -- 955
			tick -- 955
		) -- 955
	end -- 955
	if self.indoorRetryCount == 0 then -- 955
		if t >= ____exports.TOWER_ENDING_TIMINGS.knock1Sec then -- 955
			self:playTowerOnce( -- 961
				audio, -- 961
				"knock1", -- 961
				"sfx", -- 961
				____exports.TOWER_AUDIO_FILES.knock1, -- 961
				0.88, -- 961
				"tower:knock:1", -- 961
				tick -- 961
			) -- 961
		end -- 961
		if t >= ____exports.TOWER_ENDING_TIMINGS.knock2Sec then -- 961
			self:playTowerOnce( -- 964
				audio, -- 964
				"knock2", -- 964
				"sfx", -- 964
				____exports.TOWER_AUDIO_FILES.knock2, -- 964
				0.9, -- 964
				"tower:knock:2", -- 964
				tick -- 964
			) -- 964
		end -- 964
		if t >= ____exports.TOWER_ENDING_TIMINGS.reply1Sec then -- 964
			self:playTowerOnce( -- 967
				audio, -- 967
				"reply1", -- 967
				"sfx", -- 967
				____exports.TOWER_AUDIO_FILES.reply1, -- 967
				0.78, -- 967
				"tower:reply:1", -- 967
				tick -- 967
			) -- 967
		end -- 967
		if t >= 0.5 and not self.npcCuesPlayed.guard_step then -- 967
			self.npcCuesPlayed.guard_step = true -- 970
			audio:playNpcCue( -- 971
				"tower:guard_step", -- 971
				"assets/audio/npc/guard_step.ogg", -- 971
				0.64, -- 971
				0.14, -- 971
				500, -- 971
				"sfx" -- 971
			) -- 971
		end -- 971
		if t >= ____exports.TOWER_ENDING_TIMINGS.reply2Sec then -- 971
			self:playTowerOnce( -- 974
				audio, -- 974
				"reply2", -- 974
				"sfx", -- 974
				____exports.TOWER_AUDIO_FILES.reply2, -- 974
				0.8, -- 974
				"tower:reply:2", -- 974
				tick -- 974
			) -- 974
		end -- 974
		if t >= ____exports.TOWER_ENDING_TIMINGS.doorOpenSec then -- 974
			self:playTowerOnce( -- 977
				audio, -- 977
				"door_open", -- 977
				"sfx", -- 977
				____exports.TOWER_AUDIO_FILES.doorOpen, -- 977
				0.84, -- 977
				"tower:door_open", -- 977
				tick -- 977
			) -- 977
		end -- 977
	end -- 977
	if t >= 1.5 then -- 977
		self:playTowerOnce( -- 982
			audio, -- 982
			"book_open", -- 982
			"sfx", -- 982
			____exports.TOWER_AUDIO_FILES.bookOpen, -- 982
			0.82, -- 982
			"tower:book_open", -- 982
			tick -- 982
		) -- 982
	end -- 982
	if t >= ____exports.TOWER_ENDING_TIMINGS.row1StartSec then -- 982
		self:playTowerOnce( -- 985
			audio, -- 985
			"brush1", -- 985
			"sfx", -- 985
			____exports.TOWER_AUDIO_FILES.brush1, -- 985
			0.8, -- 985
			"tower:brush:row1", -- 985
			tick -- 985
		) -- 985
	end -- 985
	if t >= 4.05 and not self.npcCuesPlayed.pour_bowl then -- 985
		self.npcCuesPlayed.pour_bowl = true -- 988
		audio:playNpcCue( -- 989
			"tower:pour_bowl", -- 989
			"assets/audio/npc/tower_pour_bowl.ogg", -- 989
			0.58, -- 989
			0.24, -- 989
			500, -- 989
			"sfx" -- 989
		) -- 989
	end -- 989
	if route == "child" then -- 989
		if t >= 4.35 then -- 989
			self:playTowerOnce( -- 994
				audio, -- 994
				"f03_line", -- 994
				"voice", -- 994
				____exports.TOWER_AUDIO_FILES.lineXiaomanLamp, -- 994
				0.86, -- 994
				"tower:f03:line_lamp", -- 994
				tick -- 994
			) -- 994
		end -- 994
		if t >= 4.45 then -- 994
			self:playTowerOnce( -- 997
				audio, -- 997
				"f03_bowl", -- 997
				"sfx", -- 997
				____exports.TOWER_AUDIO_FILES.bowlSet, -- 997
				0.8, -- 997
				"tower:bowl_set", -- 997
				tick -- 997
			) -- 997
		end -- 997
		if t >= 5.05 and not self.npcCuesPlayed.window_open then -- 997
			self.npcCuesPlayed.window_open = true -- 1000
			audio:playNpcCue( -- 1001
				"tower:window_open", -- 1001
				"assets/audio/npc/tower_window_open.ogg", -- 1001
				0.62, -- 1001
				-0.32, -- 1001
				500, -- 1001
				"sfx" -- 1001
			) -- 1001
		end -- 1001
		if t >= 5.2 then -- 1001
			self:playTowerOnce( -- 1004
				audio, -- 1004
				"f03_lamp", -- 1004
				"sfx", -- 1004
				____exports.TOWER_AUDIO_FILES.lampMove, -- 1004
				0.82, -- 1004
				"tower:f03:lamp_move", -- 1004
				tick -- 1004
			) -- 1004
		end -- 1004
	else -- 1004
		if t >= 4.28 then -- 1004
			self:playTowerOnce( -- 1008
				audio, -- 1008
				"m03_line", -- 1008
				"voice", -- 1008
				____exports.TOWER_AUDIO_FILES.lineZhoushuName, -- 1008
				0.9, -- 1008
				"tower:m03:line_name", -- 1008
				tick -- 1008
			) -- 1008
		end -- 1008
		if t >= 4.62 then -- 1008
			self:playTowerOnce( -- 1011
				audio, -- 1011
				"brush2", -- 1011
				"sfx", -- 1011
				____exports.TOWER_AUDIO_FILES.brush2, -- 1011
				0.82, -- 1011
				"tower:brush:row2", -- 1011
				tick -- 1011
			) -- 1011
		end -- 1011
		if t >= 5.55 then -- 1011
			self:playTowerOnce( -- 1014
				audio, -- 1014
				"m03_needle", -- 1014
				"sfx", -- 1014
				____exports.TOWER_AUDIO_FILES.needlePlace, -- 1014
				0.8, -- 1014
				"tower:m03:needle_place", -- 1014
				tick -- 1014
			) -- 1014
		end -- 1014
		if t >= 6.02 then -- 1014
			self:playTowerOnce( -- 1017
				audio, -- 1017
				"m03_bowl", -- 1017
				"sfx", -- 1017
				____exports.TOWER_AUDIO_FILES.bowlSet, -- 1017
				0.82, -- 1017
				"tower:bowl_set", -- 1017
				tick -- 1017
			) -- 1017
		end -- 1017
	end -- 1017
end -- 946
function TowerEndingsPlugin.prototype.composeSubtitle(self, route) -- 1022
	local t = self.seqElapsed -- 1023
	if t < ____exports.TOWER_ENDING_TIMINGS.reply1Sec then -- 1023
		return "[两下轻敲]  门外厚木上传来两声轻敲。" -- 1025
	end -- 1025
	if t < ____exports.TOWER_ENDING_TIMINGS.doorOpenSec then -- 1025
		return "[门内回敲]  静默一息，门后轻轻回敲两声。" -- 1028
	end -- 1028
	if t < ____exports.TOWER_ENDING_TIMINGS.indoorCutSec then -- 1028
		return route == "child" and "守卒推门提灯，暖光先照见她怀里的红布袋与铜腰牌。" or "守卒推门提灯，周戍牵小满一同跨过门槛。" -- 1031
	end -- 1031
	if t < ____exports.TOWER_ENDING_TIMINGS.row1StartSec then -- 1031
		return route == "child" and "她把红布袋、铜腰牌与纸条摊在案前，守卒展开收籍末页。" or "两人站在值夜室内，守卒摊开收籍末页。" -- 1036
	end -- 1036
	if t < ____exports.TOWER_ENDING_TIMINGS.pivotStartSec then -- 1036
		if route == "child" then -- 1036
			return t < 2.55 and F03_ASK_BROTHER or F03_ANSWER_BROTHER -- 1042
		end -- 1042
		return "守卒蘸墨提笔，在第一行写下「小满」。" -- 1044
	end -- 1044
	if t < ____exports.TOWER_ENDING_TIMINGS.pivotEndSec then -- 1044
		return route == "child" and F03_ANSWER_BROTHER or "笔尖停在第二行上方。" -- 1047
	end -- 1047
	if route == "child" then -- 1047
		if t < 6.7 then -- 1047
			return F03_DIALOGUE -- 1051
		end -- 1051
		return "" -- 1053
	end -- 1053
	if t < 5.45 then -- 1053
		return M03_DIALOGUE -- 1056
	end -- 1056
	if t < 6.85 then -- 1056
		return "守卒写满第二行。小满取下红布袋轻放案上，两只手端起热碗。" -- 1059
	end -- 1059
	return "" -- 1061
end -- 1022
function TowerEndingsPlugin.prototype.drawCutsceneOverlay(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 1066
	local live3D = not self.rehearsalActive and ctx.cam.projection ~= nil and self.activeRoute == "child" -- 1073
	if not self.active then -- 1073
		if not live3D and not self.rehearsalActive and ctx.p.room.key == "tower" and ctx.p.phase == "tower-enter" and self.doorOpenOverlayElapsed >= 0 then -- 1073
			local u = clamp01(self.doorOpenOverlayElapsed / 0.9) -- 1077
			local fade = 1 - smoothstep(0.28, 1, u) -- 1078
			if fade > 0.02 then -- 1078
				local route = self.activeRoute -- 1080
				local openK = smoothstep(0, 0.55, u) -- 1081
				local cx = ctx.uiW * 0.5 -- 1082
				local cy = ctx.uiH * 0.46 -- 1083
				uiDraw:drawRect( -- 1084
					Rect(0, 0, ctx.uiW, ctx.uiH), -- 1084
					Color( -- 1084
						8, -- 1084
						10, -- 1084
						16, -- 1084
						math.floor(145 * fade + 0.5) -- 1084
					) -- 1084
				) -- 1084
				fillRadialGlow( -- 1085
					uiGlow, -- 1086
					cx + 42 * (1 - openK), -- 1087
					cy + 16, -- 1088
					ctx.uiW * (0.26 + 0.18 * openK), -- 1089
					ctx.uiH * (0.34 + 0.16 * openK), -- 1090
					Color( -- 1091
						248, -- 1091
						212, -- 1091
						144, -- 1091
						math.floor(128 * fade + 0.5) -- 1091
					), -- 1091
					Color(220, 154, 72, 0), -- 1092
					18 -- 1093
				) -- 1093
				self:drawMingLantern( -- 1095
					uiInkDraw, -- 1095
					uiGlow, -- 1095
					cx + 66 - openK * 24, -- 1095
					cy + 28, -- 1095
					1.05, -- 1095
					fade * (0.45 + 0.55 * openK), -- 1095
					1 -- 1095
				) -- 1095
				local cap = route == "child" and "守卒推门提灯，探身望向门外。" or "守卒推门提灯，暖光洒向门槛前的兄妹。" -- 1096
				drawSilkVeil( -- 1099
					uiDraw, -- 1099
					uiArt, -- 1099
					"tower_door_open_veil", -- 1099
					cx, -- 1099
					ctx.uiH - 86, -- 1099
					560, -- 1099
					38, -- 1099
					PALETTE.inkWarm, -- 1099
					0.78 * fade, -- 1099
					2 -- 1099
				) -- 1099
				ctx.texts:put( -- 1100
					"sm", -- 1100
					cap, -- 1100
					cx, -- 1100
					ctx.uiH - 86, -- 1100
					toColor(PALETTE.amberCore), -- 1100
					0.5, -- 1100
					0.5, -- 1100
					"Center", -- 1100
					1, -- 1100
					fade, -- 1100
					0.08 -- 1100
				) -- 1100
			end -- 1100
		end -- 1100
		return false -- 1103
	end -- 1103
	local route = self.activeRoute -- 1106
	local t = self.seqElapsed -- 1107
	local lampProg = route == "child" and smoothstep(5.2, 6.75, t) or 0 -- 1108
	local scaled = computeScaledAnchors(ctx.uiW, ctx.uiH, lampProg) -- 1109
	local s = scaled.s -- 1110
	local ox = scaled.ox -- 1111
	local oy = scaled.oy -- 1112
	if live3D then -- 1112
		local barH = math.floor(52 * s + 0.5) -- 1116
		uiInkDraw:drawRect( -- 1117
			Rect(0, ctx.uiH - barH, ctx.uiW, barH), -- 1117
			Color(7, 9, 14, 232) -- 1117
		) -- 1117
		uiInkDraw:drawRect( -- 1118
			Rect(0, 0, ctx.uiW, barH), -- 1118
			Color(7, 9, 14, 232) -- 1118
		) -- 1118
		uiInkDraw:drawSegment( -- 1119
			Vec2(0, ctx.uiH - barH), -- 1119
			Vec2(ctx.uiW, ctx.uiH - barH), -- 1119
			0.8, -- 1119
			toColor(PALETTE.silkDim, 74) -- 1119
		) -- 1119
		uiInkDraw:drawSegment( -- 1120
			Vec2(0, barH), -- 1120
			Vec2(ctx.uiW, barH), -- 1120
			0.8, -- 1120
			toColor(PALETTE.silkDim, 74) -- 1120
		) -- 1120
		self:drawDialogueSubtitle( -- 1121
			uiDraw, -- 1121
			uiInkDraw, -- 1121
			uiArt, -- 1121
			ctx, -- 1121
			route, -- 1121
			s, -- 1121
			barH -- 1121
		) -- 1121
		return true -- 1122
	end -- 1122
	uiDraw:drawRect( -- 1126
		Rect(0, 0, ctx.uiW, ctx.uiH), -- 1126
		Color(8, 10, 16, 255) -- 1126
	) -- 1126
	if t < ____exports.TOWER_ENDING_TIMINGS.indoorCutSec then -- 1126
		self:drawAct1PorchAndDoor( -- 1130
			uiDraw, -- 1130
			uiInkDraw, -- 1130
			uiArt, -- 1130
			uiGlow, -- 1130
			ctx, -- 1130
			route, -- 1130
			s, -- 1130
			ox, -- 1130
			oy -- 1130
		) -- 1130
		local fadeOut = smoothstep(1.22, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec, t) -- 1132
		if fadeOut > 0.01 then -- 1132
			uiInkDraw:drawRect( -- 1134
				Rect(0, 0, ctx.uiW, ctx.uiH), -- 1134
				Color( -- 1134
					8, -- 1134
					10, -- 1134
					16, -- 1134
					math.floor(230 * fadeOut + 0.5) -- 1134
				) -- 1134
			) -- 1134
		end -- 1134
	else -- 1134
		self:drawAct2And3Guardroom( -- 1138
			uiDraw, -- 1138
			uiInkDraw, -- 1138
			uiArt, -- 1138
			uiGlow, -- 1138
			ctx, -- 1138
			route, -- 1138
			lampProg, -- 1138
			s, -- 1138
			ox, -- 1138
			oy -- 1138
		) -- 1138
		local fadeIn = 1 - smoothstep(____exports.TOWER_ENDING_TIMINGS.indoorCutSec, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec + 0.24, t) -- 1139
		if fadeIn > 0.01 then -- 1139
			uiInkDraw:drawRect( -- 1141
				Rect(0, 0, ctx.uiW, ctx.uiH), -- 1141
				Color( -- 1141
					8, -- 1141
					10, -- 1141
					16, -- 1141
					math.floor(220 * fadeIn + 0.5) -- 1141
				) -- 1141
			) -- 1141
		end -- 1141
	end -- 1141
	local barH = math.floor(____exports.TOWER_SHOT_LAYOUT.letterboxH * s + 0.5) -- 1146
	uiInkDraw:drawRect( -- 1147
		Rect(0, ctx.uiH - barH, ctx.uiW, barH), -- 1147
		Color(7, 9, 14, 248) -- 1147
	) -- 1147
	uiInkDraw:drawRect( -- 1148
		Rect(0, 0, ctx.uiW, barH), -- 1148
		Color(7, 9, 14, 248) -- 1148
	) -- 1148
	uiInkDraw:drawSegment( -- 1149
		Vec2(0, ctx.uiH - barH), -- 1149
		Vec2(ctx.uiW, ctx.uiH - barH), -- 1149
		0.9, -- 1149
		toColor(PALETTE.silkDim, 82) -- 1149
	) -- 1149
	uiInkDraw:drawSegment( -- 1150
		Vec2(0, barH), -- 1150
		Vec2(ctx.uiW, barH), -- 1150
		0.9, -- 1150
		toColor(PALETTE.silkDim, 82) -- 1150
	) -- 1150
	self:drawDialogueSubtitle( -- 1153
		uiDraw, -- 1153
		uiInkDraw, -- 1153
		uiArt, -- 1153
		ctx, -- 1153
		route, -- 1153
		s, -- 1153
		barH -- 1153
	) -- 1153
	return true -- 1155
end -- 1066
function TowerEndingsPlugin.prototype.drawAct1PorchAndDoor(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, route, s, ox, oy) -- 1160
	local t = self.seqElapsed -- 1171
	local isLowpoly = route == "child" -- 1172
	local openK = smoothstep(____exports.TOWER_ENDING_TIMINGS.doorOpenSec, 1.24, t) -- 1173
	local doorCx = ox + ____exports.TOWER_SHOT_LAYOUT.doorCenterX * s -- 1174
	local threshY = oy + ____exports.TOWER_SHOT_LAYOUT.thresholdY * s -- 1175
	local doorW = ____exports.TOWER_SHOT_LAYOUT.doorW * s -- 1176
	local doorH = ____exports.TOWER_SHOT_LAYOUT.doorH * s -- 1177
	local doorL = doorCx - doorW * 0.5 -- 1178
	local doorR = doorCx + doorW * 0.5 -- 1179
	local k1Pulse = math.exp(-((t - ____exports.TOWER_ENDING_TIMINGS.knock1Sec) / 0.055) ^ 2) -- 1182
	local k2Pulse = math.exp(-((t - ____exports.TOWER_ENDING_TIMINGS.knock2Sec) / 0.055) ^ 2) -- 1183
	local r1Pulse = math.exp(-((t - ____exports.TOWER_ENDING_TIMINGS.reply1Sec) / 0.06) ^ 2) -- 1184
	local r2Pulse = math.exp(-((t - ____exports.TOWER_ENDING_TIMINGS.reply2Sec) / 0.06) ^ 2) -- 1185
	local doorShakeX = (k1Pulse + k2Pulse) * 2.4 * s * math.sin(t * 95) + (r1Pulse + r2Pulse) * 1.4 * s * math.sin(t * 80) -- 1186
	if isLowpoly then -- 1186
		local light = lerpLightRig(TOWER_COLD_DAWN_LIGHT, TOWER_WEST_LAMP_LIGHT, openK * 0.62) -- 1191
		fillVGradRect( -- 1192
			uiDraw, -- 1193
			0, -- 1193
			0, -- 1193
			ctx.uiW, -- 1193
			ctx.uiH, -- 1193
			Color(12, 16, 26, 255), -- 1194
			Color(20, 28, 44, 255) -- 1195
		) -- 1195
		local wallCol = shadeSurface( -- 1198
			MING_MATERIALS.mingBrickDark.base, -- 1198
			vec3(0, 0, -1), -- 1198
			24, -- 1198
			1, -- 1198
			light, -- 1198
			MING_MATERIALS.mingBrickDark -- 1198
		) -- 1198
		local jambCol = shadeSurface( -- 1199
			MING_MATERIALS.mingBrick.base, -- 1199
			vec3(0.75, 0.15, -0.64), -- 1199
			10, -- 1199
			1, -- 1199
			light, -- 1199
			MING_MATERIALS.mingBrick -- 1199
		) -- 1199
		local jambRCol = shadeSurface( -- 1200
			MING_MATERIALS.mingBrick.base, -- 1200
			vec3(-0.75, 0.15, -0.64), -- 1200
			10, -- 1200
			1, -- 1200
			light, -- 1200
			MING_MATERIALS.mingBrick -- 1200
		) -- 1200
		local lintelCol = shadeSurface( -- 1201
			MING_MATERIALS.mingStoneStep.base, -- 1201
			vec3(0, -0.55, -0.83), -- 1201
			6, -- 1201
			1, -- 1201
			light, -- 1201
			MING_MATERIALS.mingStoneStep -- 1201
		) -- 1201
		local stepCol = shadeSurface( -- 1202
			MING_MATERIALS.mingStoneStep.base, -- 1202
			vec3(0, 0.92, -0.39), -- 1202
			0, -- 1202
			1, -- 1202
			light, -- 1202
			MING_MATERIALS.mingStoneStep -- 1202
		) -- 1202
		uiDraw:drawRect( -- 1204
			Rect(0, threshY, doorL - 26 * s, ctx.uiH - threshY), -- 1204
			toColor(wallCol) -- 1204
		) -- 1204
		uiDraw:drawRect( -- 1205
			Rect(doorR + 26 * s, threshY, ctx.uiW - (doorR + 26 * s), ctx.uiH - threshY), -- 1205
			toColor(wallCol) -- 1205
		) -- 1205
		uiDraw:drawPolygon( -- 1207
			{ -- 1207
				Vec2(doorL - 26 * s, threshY), -- 1208
				Vec2(doorL, threshY + 12 * s), -- 1209
				Vec2(doorL, threshY + doorH - 8 * s), -- 1210
				Vec2(doorL - 26 * s, threshY + doorH + 18 * s) -- 1211
			}, -- 1211
			toColor(jambCol), -- 1212
			1, -- 1212
			toColor(PALETTE.silkDim, 68) -- 1212
		) -- 1212
		uiDraw:drawPolygon( -- 1213
			{ -- 1213
				Vec2(doorR + 26 * s, threshY), -- 1214
				Vec2(doorR, threshY + 12 * s), -- 1215
				Vec2(doorR, threshY + doorH - 8 * s), -- 1216
				Vec2(doorR + 26 * s, threshY + doorH + 18 * s) -- 1217
			}, -- 1217
			toColor(jambRCol), -- 1218
			1, -- 1218
			toColor(PALETTE.silkDim, 68) -- 1218
		) -- 1218
		uiDraw:drawPolygon( -- 1220
			{ -- 1220
				Vec2(doorL - 44 * s, threshY + doorH + 18 * s), -- 1221
				Vec2(doorR + 44 * s, threshY + doorH + 18 * s), -- 1222
				Vec2(doorR + 58 * s, threshY + doorH + 92 * s), -- 1223
				Vec2(doorL - 58 * s, threshY + doorH + 92 * s) -- 1224
			}, -- 1224
			toColor(lintelCol), -- 1225
			1.1, -- 1225
			toColor(STONE_EDGE_FALLBACK, 130) -- 1225
		) -- 1225
		uiDraw:drawRect( -- 1227
			Rect(0, 0, ctx.uiW, threshY), -- 1227
			Color(16, 20, 30, 255) -- 1227
		) -- 1227
		uiDraw:drawPolygon( -- 1228
			{ -- 1228
				Vec2(doorL - 58 * s, threshY - 20 * s), -- 1229
				Vec2(doorR + 58 * s, threshY - 20 * s), -- 1230
				Vec2(doorR + 28 * s, threshY + 12 * s), -- 1231
				Vec2(doorL - 28 * s, threshY + 12 * s) -- 1232
			}, -- 1232
			toColor(stepCol), -- 1233
			1, -- 1233
			toColor(STONE_EDGE_FALLBACK, 150) -- 1233
		) -- 1233
		uiDraw:drawPolygon( -- 1235
			{ -- 1235
				Vec2(0, 0), -- 1236
				Vec2(142 * s, 0), -- 1237
				Vec2(114 * s, ctx.uiH), -- 1238
				Vec2(0, ctx.uiH) -- 1239
			}, -- 1239
			Color(10, 14, 22, 220) -- 1240
		) -- 1240
		uiDraw:drawPolygon( -- 1241
			{ -- 1241
				Vec2(ctx.uiW - 142 * s, 0), -- 1242
				Vec2(ctx.uiW, 0), -- 1243
				Vec2(ctx.uiW, ctx.uiH), -- 1244
				Vec2(ctx.uiW - 114 * s, ctx.uiH) -- 1245
			}, -- 1245
			Color(10, 14, 22, 220) -- 1246
		) -- 1246
	else -- 1246
		fillVGradRect( -- 1249
			uiDraw, -- 1250
			0, -- 1250
			0, -- 1250
			ctx.uiW, -- 1250
			ctx.uiH, -- 1250
			Color(18, 22, 32, 255), -- 1251
			Color(32, 38, 52, 255) -- 1252
		) -- 1252
		uiDraw:drawPolygon( -- 1255
			{ -- 1255
				Vec2(0, threshY), -- 1256
				Vec2(doorL, threshY), -- 1257
				Vec2(doorL, threshY + 188 * s), -- 1258
				Vec2(doorL * 0.55, threshY + 230 * s), -- 1259
				Vec2(doorL * 0.22, threshY + 172 * s), -- 1260
				Vec2(0, threshY + 196 * s) -- 1261
			}, -- 1261
			Color(26, 30, 40, 235) -- 1262
		) -- 1262
		uiDraw:drawPolygon( -- 1263
			{ -- 1263
				Vec2(doorR, threshY), -- 1264
				Vec2(ctx.uiW, threshY), -- 1265
				Vec2(ctx.uiW, threshY + 218 * s), -- 1266
				Vec2(doorR + (ctx.uiW - doorR) * 0.56, threshY + 248 * s), -- 1267
				Vec2(doorR, threshY + 178 * s) -- 1268
			}, -- 1268
			Color(26, 30, 40, 235) -- 1269
		) -- 1269
		uiDraw:drawRect( -- 1271
			Rect(0, threshY, doorL, ctx.uiH - threshY), -- 1271
			Color(54, 56, 62, 255), -- 1271
			1, -- 1271
			Color(88, 90, 96, 155) -- 1271
		) -- 1271
		uiDraw:drawRect( -- 1272
			Rect(doorR, threshY, ctx.uiW - doorR, ctx.uiH - threshY), -- 1272
			Color(54, 56, 62, 255), -- 1272
			1, -- 1272
			Color(88, 90, 96, 155) -- 1272
		) -- 1272
		uiDraw:drawRect( -- 1273
			Rect(doorL - 28 * s, threshY + doorH, doorW + 56 * s, 68 * s), -- 1273
			Color(72, 68, 62, 255), -- 1273
			1, -- 1273
			Color(124, 114, 100, 175) -- 1273
		) -- 1273
		local row = 0 -- 1274
		do -- 1274
			row = 0 -- 1275
			while row < 10 do -- 1275
				local by = threshY + row * 46 * s -- 1276
				uiDraw:drawSegment( -- 1277
					Vec2(0, by), -- 1277
					Vec2(doorL, by), -- 1277
					1, -- 1277
					Color(34, 36, 42, 175) -- 1277
				) -- 1277
				uiDraw:drawSegment( -- 1278
					Vec2(doorR, by), -- 1278
					Vec2(ctx.uiW, by), -- 1278
					1, -- 1278
					Color(34, 36, 42, 175) -- 1278
				) -- 1278
				local stag = row % 2 * 34 * s -- 1279
				local col = 0 -- 1280
				do -- 1280
					col = 0 -- 1281
					while col < 7 do -- 1281
						local lx = stag + col * 68 * s -- 1282
						if lx > 4 * s and lx < doorL - 4 * s then -- 1282
							uiDraw:drawSegment( -- 1284
								Vec2(lx, by), -- 1284
								Vec2(lx, by + 46 * s), -- 1284
								0.9, -- 1284
								Color(36, 38, 44, 130) -- 1284
							) -- 1284
						end -- 1284
						local rx = doorR + stag + col * 68 * s -- 1286
						if rx > doorR + 4 * s and rx < ctx.uiW - 4 * s then -- 1286
							uiDraw:drawSegment( -- 1288
								Vec2(rx, by), -- 1288
								Vec2(rx, by + 46 * s), -- 1288
								0.9, -- 1288
								Color(36, 38, 44, 130) -- 1288
							) -- 1288
						end -- 1288
						col = col + 1 -- 1281
					end -- 1281
				end -- 1281
				row = row + 1 -- 1275
			end -- 1275
		end -- 1275
		uiDraw:drawRect( -- 1293
			Rect(0, 0, ctx.uiW, threshY), -- 1293
			Color(28, 26, 28, 255) -- 1293
		) -- 1293
		uiDraw:drawRect( -- 1294
			Rect(doorL - 36 * s, threshY - 12 * s, doorW + 72 * s, 22 * s), -- 1294
			Color(96, 94, 92, 255), -- 1294
			1, -- 1294
			Color(156, 152, 144, 175) -- 1294
		) -- 1294
	end -- 1294
	uiArt:tryPlacePath( -- 1298
		"assets/art/tex_diorama_ming.clip|ming_brick", -- 1298
		"fe05_porch_wall_l", -- 1298
		doorL * 0.5, -- 1298
		threshY + (ctx.uiH - threshY) * 0.5, -- 1298
		math.max(12, doorL), -- 1298
		math.max(12, ctx.uiH - threshY), -- 1298
		{ -- 1298
			color = isLowpoly and Color(86, 98, 114, 255) or Color(118, 114, 110, 255), -- 1299
			opacity = 0.42, -- 1300
			smooth = true, -- 1301
			layer = 0 -- 1302
		} -- 1302
	) -- 1302
	uiArt:tryPlacePath( -- 1304
		"assets/art/tex_diorama_ming.clip|ming_brick", -- 1304
		"fe05_porch_wall_r", -- 1304
		doorR + (ctx.uiW - doorR) * 0.5, -- 1304
		threshY + (ctx.uiH - threshY) * 0.5, -- 1304
		math.max(12, ctx.uiW - doorR), -- 1304
		math.max(12, ctx.uiH - threshY), -- 1304
		{ -- 1304
			color = isLowpoly and Color(86, 98, 114, 255) or Color(118, 114, 110, 255), -- 1305
			opacity = 0.42, -- 1306
			smooth = true, -- 1307
			layer = 0 -- 1308
		} -- 1308
	) -- 1308
	local innerWarm = 0.22 + openK * 0.78 + (r1Pulse + r2Pulse) * 0.14 -- 1312
	fillVGradRect( -- 1313
		uiDraw, -- 1314
		doorL, -- 1314
		threshY + 8 * s, -- 1314
		doorW, -- 1314
		doorH - 8 * s, -- 1314
		Color( -- 1315
			46, -- 1315
			32, -- 1315
			20, -- 1315
			math.floor(255 * math.min(1, innerWarm + 0.15) + 0.5) -- 1315
		), -- 1315
		Color( -- 1316
			118, -- 1316
			82, -- 1316
			42, -- 1316
			math.floor(255 * math.min(1, innerWarm) + 0.5) -- 1316
		) -- 1316
	) -- 1316
	local leafW = math.max(26 * s, doorW * (1 - openK * 0.76)) -- 1320
	local leafX = doorL + doorShakeX * (1 - openK) -- 1321
	if not uiArt:tryPlacePath( -- 1321
		"assets/art/cutscene_story_parts.clip|tower_porch_door", -- 1323
		"fe05_porch_door_leaf", -- 1324
		leafX + leafW * 0.5, -- 1325
		threshY + 10 * s, -- 1326
		leafW, -- 1327
		doorH - 12 * s, -- 1328
		{ -- 1329
			anchorX = 0.5, -- 1330
			anchorY = 0, -- 1331
			color = isLowpoly and Color(204, 212, 224, 255) or Color(238, 228, 214, 255), -- 1332
			opacity = 0.98, -- 1333
			smooth = true, -- 1334
			layer = 1 -- 1335
		} -- 1335
	) then -- 1335
		local woodCol = isLowpoly and toColor(shadeSurface( -- 1338
			MING_MATERIALS.mingTimberDark.base, -- 1339
			vec3(-0.2, 0.25, -0.95), -- 1339
			4, -- 1339
			1, -- 1339
			TOWER_WEST_LAMP_LIGHT, -- 1339
			MING_MATERIALS.mingTimberDark -- 1339
		)) or Color(76, 54, 38, 255) -- 1339
		uiDraw:drawRect( -- 1341
			Rect(leafX, threshY + 12 * s, leafW, doorH - 14 * s), -- 1342
			woodCol, -- 1343
			1.4, -- 1344
			Color(138, 106, 74, 185) -- 1345
		) -- 1345
	end -- 1345
	local seamGlowA = math.floor(92 + openK * 145 + (r1Pulse + r2Pulse) * 48 + 0.5) -- 1350
	fillRadialGlow( -- 1351
		uiGlow, -- 1352
		doorCx + openK * 24 * s, -- 1352
		threshY + 14 * s, -- 1352
		(92 + openK * 120) * s, -- 1353
		(26 + openK * 58) * s, -- 1353
		Color( -- 1354
			246, -- 1354
			204, -- 1354
			134, -- 1354
			math.min(220, seamGlowA) -- 1354
		), -- 1354
		Color(220, 156, 72, 0), -- 1355
		18 -- 1356
	) -- 1356
	local kx = ox + ____exports.TOWER_SHOT_LAYOUT.knockHandX * s -- 1360
	local ky = oy + ____exports.TOWER_SHOT_LAYOUT.knockHandY * s -- 1361
	if k1Pulse > 0.08 or k2Pulse > 0.08 then -- 1361
		local amp = math.max(k1Pulse, k2Pulse) -- 1363
		local r = (18 + (1 - amp) * 34) * s -- 1364
		strokeEllipse( -- 1365
			uiInkDraw, -- 1365
			kx + 24 * s, -- 1365
			ky, -- 1365
			r, -- 1365
			r * 0.85, -- 1365
			1.8 * s, -- 1365
			toColor( -- 1365
				PALETTE.amberCore, -- 1365
				math.floor(210 * amp + 0.5) -- 1365
			), -- 1365
			24 -- 1365
		) -- 1365
	end -- 1365
	if r1Pulse > 0.08 or r2Pulse > 0.08 then -- 1365
		local amp = math.max(r1Pulse, r2Pulse) -- 1368
		local r = (24 + (1 - amp) * 42) * s -- 1369
		strokeEllipse( -- 1370
			uiInkDraw, -- 1370
			doorCx + 30 * s, -- 1370
			ky + 16 * s, -- 1370
			r, -- 1370
			r * 0.9, -- 1370
			1.6 * s, -- 1370
			toColor( -- 1370
				PALETTE.amber, -- 1370
				math.floor(185 * amp + 0.5) -- 1370
			), -- 1370
			24 -- 1370
		) -- 1370
	end -- 1370
	if openK > 0.05 then -- 1370
		local lanX = ox + ____exports.TOWER_SHOT_LAYOUT.doorLanternX * s + (1 - openK) * 42 * s -- 1375
		local lanY = oy + ____exports.TOWER_SHOT_LAYOUT.doorLanternY * s -- 1376
		uiInkDraw:drawPolygon( -- 1378
			{ -- 1378
				Vec2(lanX + 76 * s, lanY + 42 * s), -- 1379
				Vec2(lanX + 12 * s, lanY + 34 * s), -- 1380
				Vec2(lanX + 8 * s, lanY + 12 * s), -- 1381
				Vec2(lanX + 78 * s, lanY + 12 * s) -- 1382
			}, -- 1382
			Color( -- 1383
				54, -- 1383
				48, -- 1383
				44, -- 1383
				math.floor(240 * openK + 0.5) -- 1383
			), -- 1383
			1, -- 1383
			Color( -- 1383
				98, -- 1383
				86, -- 1383
				74, -- 1383
				math.floor(180 * openK + 0.5) -- 1383
			) -- 1383
		) -- 1383
		self:drawMingLantern( -- 1384
			uiInkDraw, -- 1384
			uiGlow, -- 1384
			lanX, -- 1384
			lanY - 14 * s, -- 1384
			1.08 * s, -- 1384
			openK, -- 1384
			1 -- 1384
		) -- 1384
		fillRadialGlow( -- 1386
			uiGlow, -- 1387
			kx + 12 * s, -- 1387
			ky - 14 * s, -- 1387
			148 * s, -- 1388
			128 * s, -- 1388
			Color( -- 1389
				246, -- 1389
				208, -- 1389
				142, -- 1389
				math.floor(98 * openK + 0.5) -- 1389
			), -- 1389
			Color(232, 174, 92, 0), -- 1390
			18 -- 1391
		) -- 1391
	end -- 1391
	local stepInX = openK * 44 * s -- 1396
	local xiaomanX = doorCx - 66 * s + stepInX -- 1397
	local xiaomanY = threshY - 2 * s -- 1398
	uiDraw:drawEllipse( -- 1400
		Vec2(xiaomanX, xiaomanY + 2 * s), -- 1400
		34 * s, -- 1400
		8 * s, -- 1400
		Color(4, 6, 12, 190) -- 1400
	) -- 1400
	local childSlot = (k1Pulse > 0.25 or k2Pulse > 0.25) and "child_knock" or (openK > 0.45 and "child_offer" or "child_idle") -- 1401
	uiArt:tryPlace( -- 1402
		childSlot, -- 1402
		"fe05_porch_child", -- 1402
		xiaomanX, -- 1402
		xiaomanY, -- 1402
		96 * s, -- 1402
		131 * s, -- 1402
		{facing = 1, opacity = 0.98, layer = 2} -- 1402
	) -- 1402
	if openK > 0.15 then -- 1402
		local wristX = xiaomanX + 22 * s -- 1407
		local wristY = xiaomanY + 76 * s -- 1408
		uiInkDraw:drawRect( -- 1409
			Rect(wristX - 7 * s, wristY - 5 * s, 14 * s, 11 * s), -- 1410
			Color( -- 1411
				142, -- 1411
				118, -- 1411
				84, -- 1411
				math.floor(245 * openK + 0.5) -- 1411
			), -- 1411
			1, -- 1412
			Color( -- 1413
				222, -- 1413
				192, -- 1413
				128, -- 1413
				math.floor(235 * openK + 0.5) -- 1413
			) -- 1413
		) -- 1413
		uiInkDraw:drawSegment( -- 1415
			Vec2(wristX - 8 * s, wristY), -- 1416
			Vec2(wristX + 8 * s, wristY + 2 * s), -- 1417
			2 * s, -- 1418
			toColor( -- 1419
				CUFF_PALETTE.childCord, -- 1419
				math.floor(240 * openK + 0.5) -- 1419
			) -- 1419
		) -- 1419
	end -- 1419
	if route == "soldier" then -- 1419
		local zhouX = xiaomanX - 72 * s -- 1425
		local zhouY = threshY - 2 * s -- 1426
		uiDraw:drawEllipse( -- 1427
			Vec2(zhouX, zhouY + 2 * s), -- 1427
			42 * s, -- 1427
			9 * s, -- 1427
			Color(4, 6, 12, 190) -- 1427
		) -- 1427
		uiArt:tryPlace( -- 1428
			"soldier_idle", -- 1428
			"fe05_porch_soldier", -- 1428
			zhouX, -- 1428
			zhouY, -- 1428
			146 * s, -- 1428
			206 * s, -- 1428
			{facing = 1, opacity = 0.98, layer = 2} -- 1428
		) -- 1428
		local handMidX = (zhouX + xiaomanX) * 0.5 + 4 * s -- 1432
		local handMidY = threshY + 66 * s -- 1433
		uiInkDraw:drawSegment( -- 1434
			Vec2(zhouX + 20 * s, threshY + 106 * s), -- 1435
			Vec2(handMidX - 2 * s, handMidY), -- 1436
			6.2 * s, -- 1437
			toColor(CUFF_PALETTE.indigoBase, 245) -- 1438
		) -- 1438
		uiInkDraw:drawSegment( -- 1440
			Vec2(handMidX - 9 * s, handMidY + 9 * s), -- 1441
			Vec2(handMidX - 3 * s, handMidY + 13 * s), -- 1442
			1.9 * s, -- 1443
			toColor(CUFF_PALETTE.stitchThread, 240) -- 1444
		) -- 1444
		uiInkDraw:drawSegment( -- 1446
			Vec2(xiaomanX - 14 * s, threshY + 78 * s), -- 1447
			Vec2(handMidX + 2 * s, handMidY), -- 1448
			4.8 * s, -- 1449
			toColor(CUFF_PALETTE.childSleeve, 245) -- 1450
		) -- 1450
		uiInkDraw:drawDot( -- 1452
			Vec2(handMidX, handMidY), -- 1452
			4.8 * s, -- 1452
			toColor(CUFF_PALETTE.skinLight, 245) -- 1452
		) -- 1452
	end -- 1452
end -- 1160
function TowerEndingsPlugin.prototype.drawAct2And3Guardroom(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, route, lampProg, s, ox, oy) -- 1458
	local t = self.seqElapsed -- 1470
	local isLowpoly = route == "child" -- 1471
	local deskY = oy + ____exports.TOWER_SHOT_LAYOUT.deskTopY * s -- 1472
	local ____isLowpoly_13 -- 1475
	if isLowpoly then -- 1475
		____isLowpoly_13 = self:drawF03LowpolyRoomAndWindow( -- 1476
			uiDraw, -- 1476
			uiArt, -- 1476
			uiGlow, -- 1476
			ctx, -- 1476
			lampProg, -- 1476
			s, -- 1476
			ox, -- 1476
			oy -- 1476
		) -- 1476
	else -- 1476
		____isLowpoly_13 = self:drawM03PixelRoomAndWindow( -- 1477
			uiDraw, -- 1477
			uiArt, -- 1477
			uiGlow, -- 1477
			ctx, -- 1477
			s, -- 1477
			ox, -- 1477
			oy -- 1477
		) -- 1477
	end -- 1477
	local paintedRoomOk = ____isLowpoly_13 -- 1475
	if not paintedRoomOk then -- 1475
		local deskTopCol = isLowpoly and toColor(shadeSurface( -- 1481
			MING_MATERIALS.mingTimber.base, -- 1483
			vec3(-0.25, 0.9, -0.35), -- 1484
			0, -- 1485
			1, -- 1486
			lerpLightRig(TOWER_COLD_DAWN_LIGHT, TOWER_WEST_LAMP_LIGHT, lampProg), -- 1487
			MING_MATERIALS.mingTimber -- 1488
		)) or Color(86, 60, 42, 255) -- 1488
		local deskFrontCol = isLowpoly and toColor(shadeSurface( -- 1491
			MING_MATERIALS.mingTimberDark.base, -- 1493
			vec3(0, 0.1, -0.99), -- 1494
			-4, -- 1494
			1, -- 1496
			lerpLightRig(TOWER_COLD_DAWN_LIGHT, TOWER_WEST_LAMP_LIGHT, lampProg), -- 1497
			MING_MATERIALS.mingTimberDark -- 1498
		)) or Color(52, 36, 26, 255) -- 1498
		uiDraw:drawPolygon( -- 1501
			{ -- 1501
				Vec2(0, deskY - 120 * s), -- 1502
				Vec2(ctx.uiW, deskY - 120 * s), -- 1503
				Vec2(ctx.uiW, deskY + 42 * s), -- 1504
				Vec2(0, deskY + 42 * s) -- 1505
			}, -- 1505
			deskTopCol -- 1506
		) -- 1506
		uiDraw:drawRect( -- 1507
			Rect(0, 0, ctx.uiW, deskY - 118 * s), -- 1507
			deskFrontCol -- 1507
		) -- 1507
		local inkX = ox + ____exports.TOWER_SHOT_LAYOUT.inkstoneX * s -- 1508
		local inkY = oy + ____exports.TOWER_SHOT_LAYOUT.inkstoneY * s -- 1509
		uiDraw:drawPolygon( -- 1510
			{ -- 1510
				Vec2(inkX - 38 * s, inkY - 18 * s), -- 1511
				Vec2(inkX + 38 * s, inkY - 18 * s), -- 1512
				Vec2(inkX + 32 * s, inkY + 18 * s), -- 1513
				Vec2(inkX - 32 * s, inkY + 18 * s) -- 1514
			}, -- 1514
			Color(38, 44, 52, 255), -- 1515
			1.2, -- 1515
			Color(96, 106, 118, 185) -- 1515
		) -- 1515
	end -- 1515
	local lx = isLowpoly and ox + lerp(____exports.TOWER_SHOT_LAYOUT.lampDeskX, ____exports.TOWER_SHOT_LAYOUT.lampWindowX, lampProg) * s or ox + ____exports.TOWER_SHOT_LAYOUT.lampDeskX * s -- 1519
	local ly = isLowpoly and oy + (lerp(____exports.TOWER_SHOT_LAYOUT.lampDeskY, ____exports.TOWER_SHOT_LAYOUT.lampWindowY, lampProg) + math.sin(math.pi * lampProg) * 34) * s or oy + ____exports.TOWER_SHOT_LAYOUT.lampDeskY * s -- 1522
	local lampWarmth = isLowpoly and 0.45 + 0.55 * lampProg or 0.92 -- 1525
	if not paintedRoomOk then -- 1525
		self:drawMingLantern( -- 1527
			uiInkDraw, -- 1527
			uiGlow, -- 1527
			lx, -- 1527
			ly, -- 1527
			1.02 * s, -- 1527
			1, -- 1527
			lampWarmth -- 1527
		) -- 1527
	elseif isLowpoly then -- 1527
		local moveVis = lampProg < 0.92 and 1 - smoothstep(0.75, 0.96, lampProg) or 0 -- 1530
		if moveVis > 0.03 then -- 1530
			self:drawMingLantern( -- 1532
				uiInkDraw, -- 1532
				uiGlow, -- 1532
				lx, -- 1532
				ly, -- 1532
				0.92 * s, -- 1532
				moveVis * 0.92, -- 1532
				lampWarmth -- 1532
			) -- 1532
		end -- 1532
		local flicker = 0.92 + 0.08 * math.sin(self.animTime * 7.2) -- 1534
		fillRadialGlow( -- 1535
			uiGlow, -- 1536
			lx, -- 1537
			ly + 4 * s, -- 1538
			118 * s * flicker * (0.65 + 0.45 * lampProg), -- 1539
			118 * s * flicker * (0.65 + 0.45 * lampProg), -- 1540
			Color( -- 1541
				250, -- 1541
				208, -- 1541
				132, -- 1541
				math.floor((78 + 56 * lampProg) * flicker + 0.5) -- 1541
			), -- 1541
			Color(228, 162, 74, 0), -- 1542
			16 -- 1543
		) -- 1543
	else -- 1543
		local flicker = 0.92 + 0.08 * math.sin(self.animTime * 6.8) -- 1547
		fillRadialGlow( -- 1548
			uiGlow, -- 1549
			ox + 266 * s, -- 1550
			oy + 272 * s, -- 1551
			148 * s * flicker, -- 1552
			138 * s * flicker, -- 1553
			Color( -- 1554
				252, -- 1554
				212, -- 1554
				138, -- 1554
				math.floor(88 * flicker + 0.5) -- 1554
			), -- 1554
			Color(232, 168, 76, 0), -- 1555
			16 -- 1556
		) -- 1556
	end -- 1556
	if isLowpoly and lampProg > 0.04 then -- 1556
		local beamA = math.floor(62 * lampProg + 0.5) -- 1562
		fillGradQuad( -- 1563
			uiGlow, -- 1564
			lx + 10 * s, -- 1565
			ly + 30 * s, -- 1565
			Color(248, 206, 134, beamA), -- 1565
			lx + 10 * s, -- 1566
			ly - 32 * s, -- 1566
			Color( -- 1566
				248, -- 1566
				206, -- 1566
				134, -- 1566
				math.floor(beamA * 0.72 + 0.5) -- 1566
			), -- 1566
			ox + (____exports.TOWER_SHOT_LAYOUT.bookX + ____exports.TOWER_SHOT_LAYOUT.bookW * 0.92) * s, -- 1567
			oy + (____exports.TOWER_SHOT_LAYOUT.row2Y - 58) * s, -- 1567
			Color(242, 198, 124, 0), -- 1567
			ox + (____exports.TOWER_SHOT_LAYOUT.bookX + ____exports.TOWER_SHOT_LAYOUT.bookW * 0.85) * s, -- 1568
			oy + (____exports.TOWER_SHOT_LAYOUT.row1Y + 48) * s, -- 1568
			Color(242, 198, 124, 0) -- 1568
		) -- 1568
	end -- 1568
	local bookReveal = smoothstep(____exports.TOWER_ENDING_TIMINGS.indoorCutSec, 1.85, t) -- 1573
	if bookReveal > 0.02 then -- 1573
		self:drawRegisterBook( -- 1575
			uiDraw, -- 1575
			uiInkDraw, -- 1575
			uiArt, -- 1575
			uiGlow, -- 1575
			ctx, -- 1575
			route, -- 1575
			bookReveal, -- 1575
			lampProg, -- 1575
			s, -- 1575
			ox, -- 1575
			oy -- 1575
		) -- 1575
	end -- 1575
	self:drawDeskPropsAndBowl( -- 1579
		uiDraw, -- 1579
		uiInkDraw, -- 1579
		uiArt, -- 1579
		uiGlow, -- 1579
		ctx, -- 1579
		route, -- 1579
		s, -- 1579
		ox, -- 1579
		oy -- 1579
	) -- 1579
end -- 1458
function TowerEndingsPlugin.prototype.drawF03LowpolyRoomAndWindow(self, uiDraw, uiArt, uiGlow, ctx, lampProg, s, ox, oy) -- 1582
	local scaleCover = math.max(ctx.uiW / 960, ctx.uiH / 540) -- 1592
	local imgW = 960 * scaleCover -- 1593
	local imgH = 540 * scaleCover -- 1594
	local placedCold = uiArt:tryPlacePath( -- 1595
		"assets/art/cg_tower_desk_cold.png", -- 1596
		"fe05_f03_bg_cold", -- 1597
		ctx.uiW * 0.5, -- 1598
		ctx.uiH * 0.5, -- 1599
		imgW, -- 1600
		imgH, -- 1601
		{ -- 1602
			anchorX = 0.5, -- 1603
			anchorY = 0.5, -- 1604
			color = Color( -- 1605
				math.floor(212 + 43 * lampProg + 0.5), -- 1606
				math.floor(220 + 22 * lampProg + 0.5), -- 1607
				math.floor(238 - 36 * lampProg + 0.5), -- 1608
				255 -- 1609
			), -- 1609
			opacity = 1, -- 1611
			smooth = true, -- 1612
			layer = -8 -- 1613
		} -- 1613
	) -- 1613
	if placedCold then -- 1613
		if lampProg > 0.02 then -- 1613
			local wx = ox + ____exports.TOWER_SHOT_LAYOUT.westWindowX * s -- 1619
			local wy = oy + ____exports.TOWER_SHOT_LAYOUT.westWindowY * s -- 1620
			local ww = ____exports.TOWER_SHOT_LAYOUT.westWindowW * s -- 1621
			fillRadialGlow( -- 1622
				uiGlow, -- 1623
				wx + ww * 0.58, -- 1623
				wy + 22 * s, -- 1623
				580 * s, -- 1624
				420 * s, -- 1624
				Color( -- 1625
					248, -- 1625
					198, -- 1625
					122, -- 1625
					math.floor(92 * lampProg + 0.5) -- 1625
				), -- 1625
				Color(216, 152, 68, 0), -- 1626
				20 -- 1627
			) -- 1627
		end -- 1627
		return true -- 1630
	end -- 1630
	local light = lerpLightRig(TOWER_COLD_DAWN_LIGHT, TOWER_WEST_LAMP_LIGHT, lampProg) -- 1634
	local wallTop = lerpRGBA( -- 1635
		rgba(18, 24, 38, 255), -- 1635
		rgba(46, 36, 28, 255), -- 1635
		lampProg -- 1635
	) -- 1635
	local wallBot = lerpRGBA( -- 1636
		rgba(12, 16, 26, 255), -- 1636
		rgba(28, 22, 20, 255), -- 1636
		lampProg -- 1636
	) -- 1636
	fillVGradRect( -- 1637
		uiDraw, -- 1637
		0, -- 1637
		0, -- 1637
		ctx.uiW, -- 1637
		ctx.uiH, -- 1637
		toColor(wallBot), -- 1637
		toColor(wallTop) -- 1637
	) -- 1637
	local wx = ox + ____exports.TOWER_SHOT_LAYOUT.westWindowX * s -- 1638
	local wy = oy + ____exports.TOWER_SHOT_LAYOUT.westWindowY * s -- 1639
	local ww = ____exports.TOWER_SHOT_LAYOUT.westWindowW * s -- 1640
	local wh = ____exports.TOWER_SHOT_LAYOUT.westWindowH * s -- 1641
	fillVGradRect( -- 1642
		uiDraw, -- 1642
		wx, -- 1642
		wy, -- 1642
		ww, -- 1642
		wh, -- 1642
		Color(34, 44, 62, 255), -- 1642
		Color(16, 24, 40, 255) -- 1642
	) -- 1642
	local sillCol = shadeSurface( -- 1643
		MING_MATERIALS.mingStoneStep.base, -- 1643
		vec3(0, 0.94, -0.34), -- 1643
		6, -- 1643
		1, -- 1643
		light, -- 1643
		MING_MATERIALS.mingStoneStep -- 1643
	) -- 1643
	uiDraw:drawRect( -- 1644
		Rect(wx - 12 * s, wy - 14 * s, ww + 24 * s, 18 * s), -- 1644
		toColor(sillCol) -- 1644
	) -- 1644
	return false -- 1645
end -- 1582
function TowerEndingsPlugin.prototype.drawM03PixelRoomAndWindow(self, uiDraw, uiArt, uiGlow, ctx, s, ox, oy) -- 1648
	local scaleCover = math.max(ctx.uiW / 960, ctx.uiH / 540) -- 1657
	local imgW = 960 * scaleCover -- 1658
	local imgH = 540 * scaleCover -- 1659
	local placedWarm = uiArt:tryPlacePath( -- 1660
		"assets/art/cg_tower_desk_warm.png", -- 1661
		"fe05_m03_bg_warm", -- 1662
		ctx.uiW * 0.5, -- 1663
		ctx.uiH * 0.5, -- 1664
		imgW, -- 1665
		imgH, -- 1666
		{ -- 1667
			anchorX = 0.5, -- 1668
			anchorY = 0.5, -- 1669
			opacity = 1, -- 1670
			smooth = true, -- 1671
			layer = -8 -- 1672
		} -- 1672
	) -- 1672
	if placedWarm then -- 1672
		fillRadialGlow( -- 1676
			uiGlow, -- 1677
			ox + 260 * s, -- 1677
			oy + 416 * s, -- 1677
			520 * s, -- 1678
			360 * s, -- 1678
			Color(246, 202, 134, 62), -- 1679
			Color(220, 158, 76, 0), -- 1680
			20 -- 1681
		) -- 1681
		return true -- 1683
	end -- 1683
	fillVGradRect( -- 1686
		uiDraw, -- 1687
		0, -- 1687
		0, -- 1687
		ctx.uiW, -- 1687
		ctx.uiH, -- 1687
		Color(26, 21, 20, 255), -- 1688
		Color(46, 36, 30, 255) -- 1689
	) -- 1689
	local groupX = ox + 210 * s -- 1691
	local groupY = oy + 300 * s -- 1692
	uiArt:tryPlace( -- 1693
		"soldier_idle", -- 1693
		"fe05_m03_room_soldier", -- 1693
		groupX - 38 * s, -- 1693
		groupY, -- 1693
		118 * s, -- 1693
		166 * s, -- 1693
		{facing = 1, opacity = 0.9, layer = 1} -- 1693
	) -- 1693
	uiArt:tryPlace( -- 1696
		"child_idle", -- 1696
		"fe05_m03_room_child", -- 1696
		groupX + 42 * s, -- 1696
		groupY, -- 1696
		78 * s, -- 1696
		106 * s, -- 1696
		{facing = 1, opacity = 0.92, layer = 1} -- 1696
	) -- 1696
	return false -- 1699
end -- 1648
function TowerEndingsPlugin.prototype.drawRegisterBook(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, route, reveal, lampProg, s, ox, oy) -- 1702
	local t = self.seqElapsed -- 1715
	local bx = ox + ____exports.TOWER_SHOT_LAYOUT.bookX * s -- 1716
	local by = oy + ____exports.TOWER_SHOT_LAYOUT.bookY * s -- 1717
	local bw = ____exports.TOWER_SHOT_LAYOUT.bookW * s -- 1718
	local bh = ____exports.TOWER_SHOT_LAYOUT.bookH * s -- 1719
	local midX = bx + bw * 0.5 -- 1720
	local midY = by + bh * 0.5 -- 1721
	uiDraw:drawRect( -- 1724
		Rect(bx - 6 * s, by - 8 * s, bw + 14 * s, bh + 10 * s), -- 1724
		Color( -- 1724
			10, -- 1724
			11, -- 1724
			16, -- 1724
			math.floor(108 * reveal + 0.5) -- 1724
		) -- 1724
	) -- 1724
	uiDraw:drawRect( -- 1725
		Rect(bx - 12 * s, by + 12 * s, 15 * s, bh - 24 * s), -- 1725
		Color( -- 1725
			32, -- 1725
			46, -- 1725
			62, -- 1725
			math.floor(235 * reveal + 0.5) -- 1725
		), -- 1725
		1, -- 1725
		Color( -- 1725
			86, -- 1725
			104, -- 1725
			124, -- 1725
			math.floor(165 * reveal + 0.5) -- 1725
		) -- 1725
	) -- 1725
	if not uiArt:tryPlace( -- 1725
		"ink_song_paper", -- 1728
		"fe05_registry_paper", -- 1728
		midX, -- 1728
		midY, -- 1728
		bw, -- 1728
		bh, -- 1728
		{opacity = 0.98 * reveal, layer = 1} -- 1728
	) then -- 1728
		uiDraw:drawRect( -- 1729
			Rect(bx, by, bw, bh), -- 1730
			toColor( -- 1731
				PALETTE.xuanPaper, -- 1731
				math.floor(248 * reveal + 0.5) -- 1731
			), -- 1731
			1, -- 1732
			toColor( -- 1733
				PALETTE.silkDim, -- 1733
				math.floor(180 * reveal + 0.5) -- 1733
			) -- 1733
		) -- 1733
	end -- 1733
	local paperWarm = route == "child" and 0.18 + 0.82 * lampProg or 0.72 -- 1738
	fillRadialGlow( -- 1739
		uiGlow, -- 1740
		bx + bw * 0.34, -- 1740
		by + bh * 0.48, -- 1740
		bw * 0.58, -- 1741
		bh * 0.52, -- 1741
		Color( -- 1742
			246, -- 1742
			214, -- 1742
			156, -- 1742
			math.floor(44 * paperWarm * reveal + 0.5) -- 1742
		), -- 1742
		Color(238, 198, 128, 0), -- 1743
		16 -- 1744
	) -- 1744
	local padX = 44 * s -- 1748
	local padY = 32 * s -- 1749
	local inX = bx + padX -- 1750
	local inY = by + padY -- 1751
	local inW = bw - padX * 2 -- 1752
	local inH = bh - padY * 2 -- 1753
	local redSilk = toColor( -- 1754
		PALETTE.rouge, -- 1754
		math.floor(132 * reveal + 0.5) -- 1754
	) -- 1754
	local redFaint = toColor( -- 1755
		PALETTE.rouge, -- 1755
		math.floor(70 * reveal + 0.5) -- 1755
	) -- 1755
	uiInkDraw:drawRect( -- 1756
		Rect(inX, inY, inW, inH), -- 1756
		Color(0, 0, 0, 0), -- 1756
		1, -- 1756
		redSilk -- 1756
	) -- 1756
	uiInkDraw:drawRect( -- 1757
		Rect(inX + 4 * s, inY + 4 * s, inW - 8 * s, inH - 8 * s), -- 1757
		Color(0, 0, 0, 0), -- 1757
		0.6, -- 1757
		redFaint -- 1757
	) -- 1757
	local headY = inY + inH - 28 * s -- 1760
	ctx.texts:put( -- 1761
		"md", -- 1761
		"北塔值夜收籍 · 末页", -- 1761
		inX + 18 * s, -- 1761
		headY, -- 1761
		toColor(PALETTE.xuanInk), -- 1761
		0, -- 1761
		0.5, -- 1761
		"Left", -- 1761
		2.2, -- 1761
		0.96 * reveal, -- 1761
		0 -- 1761
	) -- 1761
	ctx.texts:put( -- 1762
		"xs", -- 1762
		"宁村北塔", -- 1762
		inX + inW - 18 * s, -- 1762
		headY, -- 1762
		toColor(PALETTE.xuanInkSub), -- 1762
		1, -- 1762
		0.5, -- 1762
		"Right", -- 1762
		1.8, -- 1762
		0.8 * reveal, -- 1762
		0 -- 1762
	) -- 1762
	uiInkDraw:drawSegment( -- 1763
		Vec2(inX + 14 * s, headY - 22 * s), -- 1763
		Vec2(inX + inW - 14 * s, headY - 22 * s), -- 1763
		0.9, -- 1763
		redSilk -- 1763
	) -- 1763
	local row1Y = oy + ____exports.TOWER_SHOT_LAYOUT.row1Y * s -- 1766
	local row1SubY = oy + ____exports.TOWER_SHOT_LAYOUT.row1SubY * s -- 1767
	local r1Prog = smoothstep(____exports.TOWER_ENDING_TIMINGS.row1StartSec, ____exports.TOWER_ENDING_TIMINGS.row1EndSec, t) -- 1768
	ctx.texts:put( -- 1769
		"sm", -- 1769
		"肆拾壹", -- 1769
		inX + 18 * s, -- 1769
		row1Y, -- 1769
		toColor(PALETTE.rouge), -- 1769
		0, -- 1769
		0.5, -- 1769
		"Left", -- 1769
		1, -- 1769
		0.94 * reveal, -- 1769
		0 -- 1769
	) -- 1769
	if r1Prog > 0.02 then -- 1769
		ctx.texts:put( -- 1771
			"md", -- 1771
			joinPrefixTokens(ROW1_TOKENS, r1Prog), -- 1771
			inX + 96 * s, -- 1771
			row1Y, -- 1771
			toColor(PALETTE.xuanInk), -- 1771
			0, -- 1771
			0.5, -- 1771
			"Left", -- 1771
			1.6, -- 1771
			0.96 * math.min(1, r1Prog * 1.4), -- 1771
			0 -- 1771
		) -- 1771
	end -- 1771
	if r1Prog > 0.65 then -- 1771
		local subA = smoothstep(0.65, 1, r1Prog) * reveal -- 1774
		local subText = route == "child" and "怀宁村所铜腰牌、手书一纸；守城戍卒周戍所托。" or "与守城戍卒同行抵塔，安然入室。" -- 1775
		ctx.texts:put( -- 1778
			"xs", -- 1778
			subText, -- 1778
			inX + 96 * s, -- 1778
			row1SubY, -- 1778
			toColor(PALETTE.xuanInkSub), -- 1778
			0, -- 1778
			0.5, -- 1778
			"Left", -- 1778
			0.6, -- 1778
			0.88 * subA, -- 1778
			0 -- 1778
		) -- 1778
	end -- 1778
	uiInkDraw:drawSegment( -- 1780
		Vec2(inX + 16 * s, row1SubY - 24 * s), -- 1780
		Vec2(inX + inW - 16 * s, row1SubY - 24 * s), -- 1780
		0.7, -- 1780
		redFaint -- 1780
	) -- 1780
	local row2Y = oy + ____exports.TOWER_SHOT_LAYOUT.row2Y * s -- 1783
	local row2SubY = oy + ____exports.TOWER_SHOT_LAYOUT.row2SubY * s -- 1784
	ctx.texts:put( -- 1785
		"sm", -- 1785
		"肆拾贰", -- 1785
		inX + 18 * s, -- 1785
		row2Y, -- 1785
		toColor(PALETTE.rouge), -- 1785
		0, -- 1785
		0.5, -- 1785
		"Left", -- 1785
		1, -- 1785
		0.94 * reveal, -- 1785
		0 -- 1785
	) -- 1785
	if route == "child" then -- 1785
		local lineA = math.floor((105 + 55 * lampProg) * reveal + 0.5) -- 1789
		uiInkDraw:drawSegment( -- 1790
			Vec2(inX + 96 * s, row2Y - 9 * s), -- 1791
			Vec2(inX + inW - 26 * s, row2Y - 9 * s), -- 1792
			1, -- 1793
			toColor(PALETTE.xuanInkSub, lineA) -- 1794
		) -- 1794
	else -- 1794
		local r2Prog = smoothstep(4.6, 5.55, t) -- 1798
		if r2Prog <= 0.02 then -- 1798
			uiInkDraw:drawSegment( -- 1800
				Vec2(inX + 96 * s, row2Y - 9 * s), -- 1801
				Vec2(inX + inW - 26 * s, row2Y - 9 * s), -- 1802
				0.9, -- 1803
				toColor( -- 1804
					PALETTE.xuanInkSub, -- 1804
					math.floor(105 * reveal + 0.5) -- 1804
				) -- 1804
			) -- 1804
		else -- 1804
			ctx.texts:put( -- 1807
				"md", -- 1807
				joinPrefixTokens(ROW2_SOLDIER_TOKENS, r2Prog), -- 1807
				inX + 96 * s, -- 1807
				row2Y, -- 1807
				toColor(PALETTE.xuanInk), -- 1807
				0, -- 1807
				0.5, -- 1807
				"Left", -- 1807
				1.6, -- 1807
				0.96 * math.min(1, r2Prog * 1.4), -- 1807
				0 -- 1807
			) -- 1807
			if r2Prog > 0.65 then -- 1807
				local subA = smoothstep(0.65, 1, r2Prog) * reveal -- 1809
				ctx.texts:put( -- 1810
					"xs", -- 1810
					"守城戍卒亲口报出姓名，两人俱安。", -- 1810
					inX + 96 * s, -- 1810
					row2SubY, -- 1810
					toColor(PALETTE.xuanInkSub), -- 1810
					0, -- 1810
					0.5, -- 1810
					"Left", -- 1810
					0.6, -- 1810
					0.88 * subA, -- 1810
					0 -- 1810
				) -- 1810
			end -- 1810
		end -- 1810
	end -- 1810
	uiInkDraw:drawSegment( -- 1814
		Vec2(inX + 16 * s, row2SubY - 24 * s), -- 1814
		Vec2(inX + inW - 16 * s, row2SubY - 24 * s), -- 1814
		0.7, -- 1814
		redFaint -- 1814
	) -- 1814
	local colophonA = smoothstep(6.7, 7.6, t) * reveal -- 1817
	if colophonA > 0.02 then -- 1817
		local signY = inY + 34 * s -- 1819
		ctx.texts:put( -- 1820
			"banner", -- 1820
			"向西守望", -- 1820
			midX - 24 * s, -- 1820
			signY, -- 1820
			toColor(PALETTE.xuanInk), -- 1820
			0.5, -- 1820
			0.5, -- 1820
			"Center", -- 1820
			6, -- 1820
			0.88 * colophonA, -- 1820
			0 -- 1820
		) -- 1820
	end -- 1820
	self:drawGuardBrushHand( -- 1824
		uiInkDraw, -- 1824
		uiArt, -- 1824
		route, -- 1824
		s, -- 1824
		ox, -- 1824
		oy -- 1824
	) -- 1824
end -- 1702
function TowerEndingsPlugin.prototype.drawGuardBrushHand(self, uiInkDraw, uiArt, route, s, ox, oy) -- 1827
	local t = self.seqElapsed -- 1835
	local hoverX = ox + ____exports.TOWER_SHOT_LAYOUT.brushHoverTipX * s -- 1836
	local hoverY = oy + ____exports.TOWER_SHOT_LAYOUT.brushHoverTipY * s -- 1837
	local row1X0 = hoverX -- 1838
	local row1X1 = hoverX + 142 * s -- 1839
	local row1Y = oy + ____exports.TOWER_SHOT_LAYOUT.row1Y * s -- 1840
	local tipX = hoverX -- 1842
	local tipY = hoverY -- 1843
	local alpha = 0 -- 1844
	local lifted = 0 -- 1845
	if t >= 2 and t < ____exports.TOWER_ENDING_TIMINGS.row1EndSec then -- 1845
		local k = smoothstep(____exports.TOWER_ENDING_TIMINGS.row1StartSec, ____exports.TOWER_ENDING_TIMINGS.row1EndSec, t) -- 1849
		tipX = lerp(row1X0, row1X1, k) -- 1850
		tipY = row1Y + math.sin(k * math.pi * 6) * 3.5 * s -- 1851
		alpha = smoothstep(2, 2.2, t) -- 1852
		lifted = (1 - smoothstep(2.12, 2.22, t)) * 12 * s -- 1853
	elseif t >= ____exports.TOWER_ENDING_TIMINGS.row1EndSec and t < ____exports.TOWER_ENDING_TIMINGS.pivotEndSec then -- 1853
		local moveK = smoothstep(____exports.TOWER_ENDING_TIMINGS.row1EndSec, 3.6, t) -- 1856
		tipX = lerp(row1X1, hoverX, moveK) -- 1857
		tipY = lerp(row1Y, hoverY, moveK) -- 1858
		alpha = 1 -- 1859
		lifted = 9 * s + math.sin(self.animTime * 2.4) * 1.2 * s -- 1860
	elseif route == "child" and t >= ____exports.TOWER_ENDING_TIMINGS.pivotEndSec and t < 4.95 then -- 1860
		local outK = smoothstep(____exports.TOWER_ENDING_TIMINGS.pivotEndSec, 4.95, t) -- 1863
		tipX = hoverX + outK * 140 * s -- 1864
		tipY = hoverY + outK * 46 * s -- 1865
		lifted = (9 + outK * 28) * s -- 1866
		alpha = 1 - outK -- 1867
	elseif route == "soldier" and t >= ____exports.TOWER_ENDING_TIMINGS.pivotEndSec and t < 6.05 then -- 1867
		if t < 4.6 then -- 1867
			local dipK = smoothstep(____exports.TOWER_ENDING_TIMINGS.pivotEndSec, 4.6, t) -- 1871
			tipX = hoverX -- 1872
			tipY = hoverY -- 1873
			lifted = lerp(9 * s, 0, dipK) -- 1874
			alpha = 1 -- 1875
		elseif t < 5.55 then -- 1875
			local wK = smoothstep(4.6, 5.55, t) -- 1877
			tipX = lerp(hoverX, hoverX + 216 * s, wK) -- 1878
			tipY = hoverY - 2 * s + math.sin(wK * math.pi * 8) * 3.2 * s -- 1879
			lifted = 0 -- 1880
			alpha = 1 -- 1881
		else -- 1881
			local outK = smoothstep(5.55, 6.05, t) -- 1883
			tipX = hoverX + 216 * s + outK * 115 * s -- 1884
			tipY = hoverY + outK * 52 * s -- 1885
			lifted = outK * 24 * s -- 1886
			alpha = 1 - outK -- 1887
		end -- 1887
	end -- 1887
	if alpha <= 0.02 then -- 1887
		return -- 1892
	end -- 1892
	local a = math.floor(255 * clamp01(alpha) + 0.5) -- 1895
	local bx = tipX -- 1896
	local by = tipY + lifted -- 1897
	uiInkDraw:drawEllipse( -- 1899
		Vec2(tipX + 4 * s, tipY - 3 * s), -- 1899
		(5 + lifted * 0.22) * s, -- 1899
		2.8 * s, -- 1899
		Color( -- 1899
			20, -- 1899
			18, -- 1899
			16, -- 1899
			math.floor(78 * alpha + 0.5) -- 1899
		) -- 1899
	) -- 1899
	if uiArt:tryPlacePath( -- 1899
		"assets/art/cutscene_story_parts.clip|guard_brush_hand", -- 1902
		"fe05_guard_brush_hand", -- 1903
		bx, -- 1904
		by, -- 1905
		344 * s, -- 1906
		268 * s, -- 1907
		{ -- 1908
			anchorX = 0.03, -- 1909
			anchorY = 0.03, -- 1910
			opacity = clamp01(alpha), -- 1911
			smooth = true, -- 1912
			layer = 6 -- 1913
		} -- 1913
	) then -- 1913
		return -- 1916
	end -- 1916
	uiInkDraw:drawPolygon( -- 1919
		{ -- 1919
			Vec2(bx, by), -- 1920
			Vec2(bx + 15 * s, by - 4 * s), -- 1921
			Vec2(bx + 10 * s, by + 8 * s) -- 1922
		}, -- 1922
		Color(22, 22, 26, a) -- 1923
	) -- 1923
	uiInkDraw:drawSegment( -- 1924
		Vec2(bx + 12 * s, by + 2 * s), -- 1924
		Vec2(bx + 122 * s, by + 34 * s), -- 1924
		6.8 * s, -- 1924
		Color(142, 110, 74, a) -- 1924
	) -- 1924
end -- 1827
function TowerEndingsPlugin.prototype.drawDeskPropsAndBowl(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, route, s, ox, oy) -- 1927
	local t = self.seqElapsed -- 1938
	local ncX = ox + ____exports.TOWER_SHOT_LAYOUT.needleCaseDeskX * s -- 1939
	local ncY = oy + ____exports.TOWER_SHOT_LAYOUT.needleCaseDeskY * s -- 1940
	local bowlX = ox + ____exports.TOWER_SHOT_LAYOUT.bowlRimX * s -- 1941
	local bowlY = oy + ____exports.TOWER_SHOT_LAYOUT.bowlRimY * s -- 1942
	if route == "child" then -- 1942
		local propA = smoothstep(1.55, 2.05, t) -- 1945
		if propA > 0.02 then -- 1945
			self:drawNeedleCaseOnDesk( -- 1947
				uiDraw, -- 1947
				uiInkDraw, -- 1947
				uiArt, -- 1947
				ncX + 42 * s, -- 1947
				ncY - 22 * s, -- 1947
				s, -- 1947
				propA, -- 1947
				true -- 1947
			) -- 1947
		end -- 1947
		local noteReadA = smoothstep(1.65, 2.1, t) * (1 - smoothstep(3.65, 4.15, t)) -- 1949
		if noteReadA > 0.02 then -- 1949
			local cardX = ncX + 52 * s -- 1951
			local cardY = ncY + 72 * s -- 1952
			local cardW = math.max(210, 236 * s) -- 1953
			local note = wrapBlock(NEEDLE_NOTE_LINES[1], cardW - 24, 15, 0.6) -- 1954
			local lineStep = math.max(16, 16 * s) -- 1955
			local cardH = math.max(60 * s, 32 + #note.lines * lineStep) -- 1956
			uiInkDraw:drawRect( -- 1957
				Rect(cardX - cardW * 0.5, cardY - cardH * 0.5, cardW, cardH), -- 1958
				toColor( -- 1959
					PALETTE.xuanPaper, -- 1959
					math.floor(238 * noteReadA + 0.5) -- 1959
				), -- 1959
				1, -- 1960
				toColor( -- 1961
					PALETTE.rouge, -- 1961
					math.floor(110 * noteReadA + 0.5) -- 1961
				) -- 1961
			) -- 1961
			local firstLineY = cardY + cardH * 0.5 - 15 -- 1963
			local ni = 0 -- 1964
			do -- 1964
				ni = 0 -- 1965
				while ni < #note.lines do -- 1965
					ctx.texts:put( -- 1966
						"xs", -- 1966
						note.lines[ni + 1], -- 1966
						cardX, -- 1966
						firstLineY - ni * lineStep, -- 1966
						toColor(PALETTE.xuanInk), -- 1966
						0.5, -- 1966
						0.5, -- 1966
						"Center", -- 1966
						0.6, -- 1966
						0.94 * noteReadA, -- 1966
						0 -- 1966
					) -- 1966
					ni = ni + 1 -- 1965
				end -- 1965
			end -- 1965
			local signY = cardY - cardH * 0.5 + 11 -- 1968
			ctx.texts:put( -- 1969
				"xs", -- 1969
				"—— " .. NEEDLE_NOTE_LINES[2], -- 1969
				cardX + cardW * 0.5 - 14, -- 1969
				signY, -- 1969
				toColor(PALETTE.xuanInkSub), -- 1969
				1, -- 1969
				0.5, -- 1969
				"Right", -- 1969
				0.8, -- 1969
				0.88 * noteReadA, -- 1969
				0 -- 1969
			) -- 1969
		end -- 1969
		local bowlK = smoothstep(4.35, 5.15, t) -- 1971
		if bowlK > 0.02 then -- 1971
			local bx = lerp(bowlX + 135 * s, bowlX, bowlK) -- 1973
			self:drawWarmPorcelainBowl( -- 1974
				uiDraw, -- 1974
				uiInkDraw, -- 1974
				uiArt, -- 1974
				uiGlow, -- 1974
				bx, -- 1974
				bowlY, -- 1974
				s, -- 1974
				bowlK, -- 1974
				false, -- 1974
				0 -- 1974
			) -- 1974
		end -- 1974
	else -- 1974
		local needleK = smoothstep(5.45, 6.15, t) -- 1977
		if needleK > 0.02 then -- 1977
			local ny = lerp(ncY + 26 * s, ncY - 22 * s, needleK) -- 1979
			self:drawNeedleCaseOnDesk( -- 1980
				uiDraw, -- 1980
				uiInkDraw, -- 1980
				uiArt, -- 1980
				ncX + 64 * s, -- 1980
				ny, -- 1980
				s, -- 1980
				needleK, -- 1980
				false -- 1980
			) -- 1980
		end -- 1980
		local bowlK = smoothstep(5.8, 6.65, t) -- 1982
		if bowlK > 0.02 then -- 1982
			local by = lerp(bowlY - 54 * s, bowlY, bowlK) -- 1984
			local handsK = smoothstep(5.95, 6.75, t) -- 1985
			self:drawWarmPorcelainBowl( -- 1986
				uiDraw, -- 1986
				uiInkDraw, -- 1986
				uiArt, -- 1986
				uiGlow, -- 1986
				bowlX, -- 1986
				by, -- 1986
				s, -- 1986
				bowlK, -- 1986
				true, -- 1986
				handsK -- 1986
			) -- 1986
		end -- 1986
		local cuffK = smoothstep(4.25, 4.85, t) -- 1989
		if cuffK > 0.02 then -- 1989
			drawPatchedCuff(uiInkDraw, uiGlow, { -- 1991
				wristX = ox + 116 * s, -- 1992
				wristY = oy + 168 * s, -- 1993
				angleRad = 0.06, -- 1994
				scale = 0.74 * s, -- 1995
				pose = "open", -- 1996
				opacity = 0.94 * cuffK, -- 1997
				stitchHighlight = 0.34, -- 1998
				warmth = 0.72, -- 1999
				uiArt = uiArt, -- 2000
				instanceKey = "fe05_m03_desk_cuff", -- 2001
				layer = 5 -- 2002
			}) -- 2002
		end -- 2002
	end -- 2002
end -- 1927
function TowerEndingsPlugin.prototype.drawNeedleCaseOnDesk(self, bgDraw, inkDraw, uiArt, cx, cy, s, alpha, withNote) -- 2009
	local a = math.floor(255 * clamp01(alpha) + 0.5) -- 2019
	bgDraw:drawEllipse( -- 2020
		Vec2(cx + 4 * s, cy - 32 * s), -- 2020
		44 * s, -- 2020
		12 * s, -- 2020
		Color( -- 2020
			10, -- 2020
			10, -- 2020
			14, -- 2020
			math.floor(130 * alpha + 0.5) -- 2020
		) -- 2020
	) -- 2020
	if not uiArt:tryPlacePath( -- 2020
		"assets/art/cutscene_cuff_rig.clip|needle_pouch_compass", -- 2022
		"fe05_desk_needle_pouch", -- 2023
		cx, -- 2024
		cy + 4 * s, -- 2025
		100 * s, -- 2026
		102 * s, -- 2027
		{ -- 2028
			anchorX = 0.5, -- 2029
			anchorY = 0.5, -- 2030
			angle = -10, -- 2031
			opacity = clamp01(alpha), -- 2032
			smooth = true, -- 2033
			layer = 5 -- 2034
		} -- 2034
	) then -- 2034
		inkDraw:drawPolygon( -- 2037
			{ -- 2037
				Vec2(cx - 32 * s, cy - 12 * s), -- 2038
				Vec2(cx + 26 * s, cy - 15 * s), -- 2039
				Vec2(cx + 30 * s, cy + 16 * s), -- 2040
				Vec2(cx - 28 * s, cy + 18 * s) -- 2041
			}, -- 2041
			Color(148, 124, 92, a), -- 2042
			1.3, -- 2042
			Color(88, 70, 50, a) -- 2042
		) -- 2042
	end -- 2042
	if withNote then -- 2042
		inkDraw:drawPolygon( -- 2046
			{ -- 2046
				Vec2(cx + 42 * s, cy - 18 * s), -- 2047
				Vec2(cx + 100 * s, cy - 12 * s), -- 2048
				Vec2(cx + 94 * s, cy + 24 * s), -- 2049
				Vec2(cx + 38 * s, cy + 18 * s) -- 2050
			}, -- 2050
			toColor(PALETTE.xuanPaper, a), -- 2051
			1, -- 2051
			toColor( -- 2051
				PALETTE.xuanInkSub, -- 2051
				math.floor(160 * alpha + 0.5) -- 2051
			) -- 2051
		) -- 2051
		inkDraw:drawSegment( -- 2052
			Vec2(cx + 50 * s, cy + 8 * s), -- 2052
			Vec2(cx + 84 * s, cy + 11 * s), -- 2052
			1.2 * s, -- 2052
			toColor( -- 2052
				PALETTE.xuanInk, -- 2052
				math.floor(170 * alpha + 0.5) -- 2052
			) -- 2052
		) -- 2052
		inkDraw:drawSegment( -- 2053
			Vec2(cx + 50 * s, cy - 2 * s), -- 2053
			Vec2(cx + 80 * s, cy + 1 * s), -- 2053
			1.2 * s, -- 2053
			toColor( -- 2053
				PALETTE.xuanInk, -- 2053
				math.floor(160 * alpha + 0.5) -- 2053
			) -- 2053
		) -- 2053
	end -- 2053
end -- 2009
function TowerEndingsPlugin.prototype.drawWarmPorcelainBowl(self, bgDraw, inkDraw, uiArt, glow, cx, cy, s, alpha, heldByTwoHands, handsK) -- 2058
	local op = clamp01(alpha) -- 2070
	bgDraw:drawEllipse( -- 2071
		Vec2(cx, cy - 46 * s), -- 2071
		64 * s, -- 2071
		14 * s, -- 2071
		Color( -- 2071
			8, -- 2071
			9, -- 2071
			14, -- 2071
			math.floor(138 * op + 0.5) -- 2071
		) -- 2071
	) -- 2071
	if not uiArt:tryPlacePath( -- 2071
		"assets/art/cutscene_story_parts.clip|porridge_bowl", -- 2073
		"fe05_desk_porridge_bowl", -- 2074
		cx, -- 2075
		cy - 4 * s, -- 2076
		162 * s, -- 2077
		124 * s, -- 2078
		{ -- 2079
			anchorX = 0.5, -- 2080
			anchorY = 0.5, -- 2081
			opacity = op, -- 2082
			smooth = true, -- 2083
			layer = 5 -- 2084
		} -- 2084
	) then -- 2084
		local a = math.floor(255 * op + 0.5) -- 2087
		inkDraw:drawEllipse( -- 2088
			Vec2(cx, cy + 8 * s), -- 2088
			64 * s, -- 2088
			21 * s, -- 2088
			Color(224, 218, 206, a) -- 2088
		) -- 2088
	end -- 2088
	local wi = 0 -- 2092
	do -- 2092
		wi = 0 -- 2093
		while wi < 4 do -- 2093
			local cyc = (self.animTime * 0.36 + wi * 0.25) % 1 -- 2094
			local sx = cx + (wi - 1.5) * 20 * s + math.sin(self.animTime * 1.4 + wi * 2.1) * (8 + cyc * 10) * s -- 2095
			local sy = cy + (24 + cyc * 58) * s -- 2096
			local sr = (18 + cyc * 24) * s -- 2097
			local wa = math.floor(math.sin(cyc * math.pi) * 34 * op + 0.5) -- 2098
			if wa > 2 then -- 2098
				fillRadialGlow( -- 2100
					glow, -- 2100
					sx, -- 2100
					sy, -- 2100
					sr, -- 2100
					sr * 1.35, -- 2100
					Color(246, 238, 224, wa), -- 2100
					Color(246, 238, 224, 0), -- 2100
					12 -- 2100
				) -- 2100
			end -- 2100
			wi = wi + 1 -- 2093
		end -- 2093
	end -- 2093
	if heldByTwoHands and handsK > 0.02 then -- 2093
		local liftY = (1 - handsK) * 36 * s -- 2106
		local handOp = clamp01(handsK * op) -- 2107
		uiArt:tryPlacePath( -- 2108
			"assets/art/cutscene_story_parts.clip|xiaoman_cup_hands", -- 2109
			"fe05_m03_xiaoman_cup_hands", -- 2110
			cx, -- 2111
			cy - 34 * s - liftY, -- 2112
			258 * s, -- 2113
			186 * s, -- 2114
			{ -- 2115
				anchorX = 0.5, -- 2116
				anchorY = 0.5, -- 2117
				opacity = handOp, -- 2118
				smooth = true, -- 2119
				layer = 6 -- 2120
			} -- 2120
		) -- 2120
	end -- 2120
end -- 2058
function TowerEndingsPlugin.prototype.drawMingLantern(self, draw, glow, cx, cy, scale, alpha, warmth) -- 2127
	local a = math.floor(255 * clamp01(alpha) + 0.5) -- 2136
	local flicker = 0.92 + 0.08 * math.sin(self.animTime * 7.2) -- 2137
	draw:drawSegment( -- 2139
		Vec2(cx - 10 * scale, cy + 28 * scale), -- 2139
		Vec2(cx, cy + 40 * scale), -- 2139
		1.8 * scale, -- 2139
		Color(88, 86, 82, a) -- 2139
	) -- 2139
	draw:drawSegment( -- 2140
		Vec2(cx + 10 * scale, cy + 28 * scale), -- 2140
		Vec2(cx, cy + 40 * scale), -- 2140
		1.8 * scale, -- 2140
		Color(88, 86, 82, a) -- 2140
	) -- 2140
	draw:drawRect( -- 2142
		Rect(cx - 17 * scale, cy + 22 * scale, 34 * scale, 7 * scale), -- 2142
		Color(62, 46, 34, a), -- 2142
		1, -- 2142
		Color(118, 92, 66, a) -- 2142
	) -- 2142
	draw:drawRect( -- 2143
		Rect(cx - 18 * scale, cy - 26 * scale, 36 * scale, 8 * scale), -- 2143
		Color(62, 46, 34, a), -- 2143
		1, -- 2143
		Color(118, 92, 66, a) -- 2143
	) -- 2143
	draw:drawRect( -- 2145
		Rect(cx - 14 * scale, cy - 18 * scale, 28 * scale, 40 * scale), -- 2146
		Color( -- 2147
			238, -- 2147
			198, -- 2147
			132, -- 2147
			math.floor(230 * alpha * (0.75 + 0.25 * warmth) + 0.5) -- 2147
		), -- 2147
		1.4 * scale, -- 2148
		Color(94, 70, 48, a) -- 2149
	) -- 2149
	draw:drawSegment( -- 2151
		Vec2(cx, cy - 18 * scale), -- 2151
		Vec2(cx, cy + 22 * scale), -- 2151
		1.1 * scale, -- 2151
		Color( -- 2151
			94, -- 2151
			70, -- 2151
			48, -- 2151
			math.floor(150 * alpha + 0.5) -- 2151
		) -- 2151
	) -- 2151
	draw:drawEllipse( -- 2152
		Vec2(cx, cy + 2 * scale), -- 2152
		4.6 * scale * flicker, -- 2152
		8.5 * scale * flicker, -- 2152
		Color(255, 244, 212, a) -- 2152
	) -- 2152
	fillRadialGlow( -- 2154
		glow, -- 2155
		cx, -- 2155
		cy + 2 * scale, -- 2155
		94 * scale * flicker * (0.75 + 0.35 * warmth), -- 2156
		94 * scale * flicker * (0.75 + 0.35 * warmth), -- 2157
		Color( -- 2158
			250, -- 2158
			208, -- 2158
			132, -- 2158
			math.floor(128 * alpha * warmth + 0.5) -- 2158
		), -- 2158
		Color(228, 162, 74, 0), -- 2159
		16 -- 2160
	) -- 2160
end -- 2127
function TowerEndingsPlugin.prototype.drawDialogueSubtitle(self, uiDraw, uiInkDraw, uiArt, ctx, route, s, barH) -- 2164
	local line = self.lastSubtitle -- 2173
	if line ~= "" then -- 2173
		local cy = barH + 42 * s -- 2175
		local isSpoken = line == F03_DIALOGUE or line == M03_DIALOGUE or line == F03_ASK_BROTHER or line == F03_ANSWER_BROTHER -- 2176
		if isSpoken then -- 2176
			local sp = line == M03_DIALOGUE and "zhoushu" or (line == F03_ASK_BROTHER and "guard" or "xiaoman") -- 2179
			local who = line == M03_DIALOGUE and "周戍" or (line == F03_ASK_BROTHER and "守卒" or "小满") -- 2182
			drawCinematicDialoguePanel( -- 2185
				uiDraw, -- 2185
				uiInkDraw, -- 2185
				nil, -- 2185
				uiArt, -- 2185
				ctx.texts, -- 2185
				{ -- 2185
					speaker = sp, -- 2186
					who = who, -- 2187
					text = line, -- 2188
					alpha = 0.98, -- 2189
					elapsed = 0.4, -- 2190
					cx = ctx.uiW * 0.5, -- 2191
					cy = cy, -- 2192
					maxW = math.min(ctx.uiW - 80 * s, 780 * s), -- 2193
					slotPrefix = "fe05_spoken", -- 2194
					pulsePhase = self.animTime -- 2195
				} -- 2195
			) -- 2195
		else -- 2195
			local stripW = math.min(ctx.uiW - 120 * s, 720 * s) -- 2198
			local sub = wrapBlock(line, stripW - 28, 18, 1) -- 2199
			local stripH = 44 * s + (#sub.lines - 1) * 22 -- 2200
			drawSilkVeil( -- 2201
				uiDraw, -- 2201
				uiArt, -- 2201
				"fe05_sub_veil", -- 2201
				ctx.uiW * 0.5, -- 2201
				cy, -- 2201
				stripW, -- 2201
				stripH, -- 2201
				PALETTE.inkWash, -- 2201
				0.8, -- 2201
				3 -- 2201
			) -- 2201
			drawHairline( -- 2202
				uiInkDraw, -- 2202
				uiArt, -- 2202
				"fe05_sub_hair", -- 2202
				ctx.uiW * 0.5, -- 2202
				cy + stripH * 0.5 - 3 * s, -- 2202
				stripW * 0.68, -- 2202
				PALETTE.silkDim, -- 2202
				0.5, -- 2202
				true, -- 2202
				4 -- 2202
			) -- 2202
			local si = 0 -- 2203
			do -- 2203
				si = 0 -- 2204
				while si < #sub.lines do -- 2204
					ctx.texts:put( -- 2205
						"sm", -- 2206
						sub.lines[si + 1], -- 2207
						ctx.uiW * 0.5, -- 2208
						cy - 1 * s + (#sub.lines - 1) * 11 - si * 22, -- 2209
						toColor(PALETTE.textBright), -- 2210
						0.5, -- 2211
						0.5, -- 2212
						"Center", -- 2213
						1, -- 2214
						0.96, -- 2215
						0.08 -- 2216
					) -- 2216
					si = si + 1 -- 2204
				end -- 2204
			end -- 2204
		end -- 2204
	end -- 2204
	if ctx.view.assistHintsEnabled and self.confirmReady then -- 2204
		local rawHint = route == "child" and "按 E 收页 · 尾声与史话   ·   Esc 暂歇" or "团圆尾声   ·   按 E 收页与史话   ·   Esc 暂歇" -- 2224
		local hint = getActiveTarget():adaptHintSentence(rawHint, ctx.input.inputMode, ctx.input.gamepadLayout) -- 2227
		ctx.texts:put( -- 2228
			"xs", -- 2228
			hint, -- 2228
			ctx.uiW * 0.5, -- 2228
			barH * 0.5, -- 2228
			toColor(PALETTE.textMid), -- 2228
			0.5, -- 2228
			0.5, -- 2228
			"Center", -- 2228
			1.4, -- 2228
			0.88, -- 2228
			0.08 -- 2228
		) -- 2228
	end -- 2228
end -- 2164
function ____exports.createTowerEndingsPlugin() -- 2233
	return __TS__New(____exports.TowerEndingsPlugin) -- 2234
end -- 2233
--- 供 M2 接线或独立验收脚本一键挂载（按 id 幂等覆盖）
function ____exports.attachTowerEndingsPlugin(fe) -- 2238
	local plugin = __TS__New(____exports.TowerEndingsPlugin) -- 2239
	fe:registerPlugin(plugin) -- 2240
	return plugin -- 2241
end -- 2238
return ____exports -- 2238