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
local ____target = require("Script.watch.target") -- 38
local getActiveTarget = ____target.getActiveTarget -- 38
local ____lowpoly = require("Script.watch.fe.renderer.lowpoly") -- 40
local MING_MATERIALS = ____lowpoly.MING_MATERIALS -- 42
local TOWER_WEST_LAMP_LIGHT = ____lowpoly.TOWER_WEST_LAMP_LIGHT -- 43
local clamp01 = ____lowpoly.clamp01 -- 44
local normalize3 = ____lowpoly.normalize3 -- 45
local shadeSurface = ____lowpoly.shadeSurface -- 46
local smoothstep = ____lowpoly.smoothstep -- 47
local vec3 = ____lowpoly.vec3 -- 48
local ____theme = require("Script.watch.fe.theme") -- 50
local PALETTE = ____theme.PALETTE -- 51
local drawHairline = ____theme.drawHairline -- 53
local drawSilkVeil = ____theme.drawSilkVeil -- 54
local fillGradQuad = ____theme.fillGradQuad -- 55
local fillRadialGlow = ____theme.fillRadialGlow -- 56
local fillVGradRect = ____theme.fillVGradRect -- 57
local lerpRGBA = ____theme.lerpRGBA -- 58
local rgba = ____theme.rgba -- 59
local toColor = ____theme.toColor -- 60
--- 精确对齐后端 tower-knock(36 拍 = 0.6s, 第 0 / 12 拍敲门) 与 8.0 秒配对演出节拍
____exports.TOWER_ENDING_TIMINGS = { -- 90
	knock1Sec = 0, -- 91
	knock2Sec = 0.2, -- 92
	reply1Sec = 0.42, -- 93
	reply2Sec = 0.54, -- 94
	doorOpenSec = 0.6, -- 95
	indoorCutSec = 1.4, -- 96
	row1StartSec = 2.2, -- 97
	row1EndSec = 3.4, -- 98
	pivotStartSec = 3.4, -- 99
	pivotEndSec = 4.2, -- 100
	divergeEndSec = 6.8, -- 101
	holdReadySec = TOWER_CONFIRM_TICKS / 60 -- 102
} -- 102
local TOWER_AUDIO_ROOT = "assets/audio/tower/" -- 105
____exports.TOWER_AUDIO_FILES = { -- 107
	knock1 = TOWER_AUDIO_ROOT .. "door_knock_1.wav", -- 108
	knock2 = TOWER_AUDIO_ROOT .. "door_knock_2.wav", -- 109
	reply1 = TOWER_AUDIO_ROOT .. "door_reply_1.wav", -- 110
	reply2 = TOWER_AUDIO_ROOT .. "door_reply_2.wav", -- 111
	doorOpen = TOWER_AUDIO_ROOT .. "door_open.wav", -- 112
	bookOpen = TOWER_AUDIO_ROOT .. "book_open.wav", -- 113
	brush1 = TOWER_AUDIO_ROOT .. "brush_write_1.wav", -- 114
	brush2 = TOWER_AUDIO_ROOT .. "brush_write_2.wav", -- 115
	lampMove = TOWER_AUDIO_ROOT .. "lamp_move.wav", -- 116
	needlePlace = TOWER_AUDIO_ROOT .. "needle_case_place.wav", -- 117
	bowlSet = TOWER_AUDIO_ROOT .. "bowl_set.wav", -- 118
	windCold = TOWER_AUDIO_ROOT .. "tower_wind_cold.ogg", -- 119
	roomWarm = TOWER_AUDIO_ROOT .. "tower_room_warm.ogg", -- 120
	lineXiaomanLamp = TOWER_AUDIO_ROOT .. "line_xiaoman_lamp.wav", -- 121
	lineZhoushuName = TOWER_AUDIO_ROOT .. "line_zhoushu_name.wav" -- 122
} -- 122
--- 同机位配对布局真源（基准 1280×720 逻辑坐标系，F03 与 M03 100% 共享）：
-- 保证两版并排对照时门扇、门槛、提灯、西窗、簿页、一/二行基线、悬停笔尖、案沿热碗 0.00 px 偏差。
____exports.TOWER_SHOT_LAYOUT = { -- 129
	refW = 1280, -- 130
	refH = 720, -- 131
	letterboxH = 60, -- 132
	doorCenterX = 640, -- 134
	thresholdY = 168, -- 135
	doorW = 248, -- 136
	doorH = 374, -- 137
	knockHandX = 574, -- 138
	knockHandY = 312, -- 139
	doorLanternX = 710, -- 140
	doorLanternY = 344, -- 141
	westWindowX = 88, -- 143
	westWindowY = 382, -- 144
	westWindowW = 236, -- 145
	westWindowH = 224, -- 146
	deskTopY = 260, -- 147
	lampDeskX = 356, -- 148
	lampDeskY = 332, -- 149
	lampWindowX = 206, -- 150
	lampWindowY = 422, -- 151
	bookX = 416, -- 152
	bookY = 196, -- 153
	bookW = 588, -- 154
	bookH = 386, -- 155
	row1Y = 454, -- 156
	row1SubY = 424, -- 157
	row2Y = 354, -- 158
	row2SubY = 324, -- 159
	brushHoverTipX = 556, -- 160
	brushHoverTipY = 358, -- 161
	needleCaseDeskX = 294, -- 162
	needleCaseDeskY = 204, -- 163
	bowlRimX = 954, -- 164
	bowlRimY = 184, -- 165
	inkstoneX = 1112, -- 166
	inkstoneY = 256 -- 167
} -- 167
local F03_ASK_BROTHER = "「字条上写着周戍——送你出城那人呢？」" -- 229
local F03_ANSWER_BROTHER = "「哥腿伤了，还在城门那头落闩……我数得很慢了，数到二十，门里头就没声了……他会不会回不来了？」" -- 230
local F03_DIALOGUE = "「朝西那盏灯，能留着吗？」" -- 231
local M03_DIALOGUE = "「周戍。」" -- 232
--- F03 拂晓冷室灯光预设（挪灯前），向 TOWER_WEST_LAMP_LIGHT（西窗暖灯）平滑插值
local TOWER_COLD_DAWN_LIGHT = { -- 235
	keyDir = normalize3(vec3(-0.34, 0.72, -0.6)), -- 236
	keyColor = rgba(146, 174, 206, 255), -- 237
	keyStrength = 0.74, -- 238
	rimDir = normalize3(vec3(0.68, 0.44, -0.58)), -- 239
	rimColor = rgba(182, 166, 140, 255), -- 240
	rimStrength = 0.24, -- 241
	ambientColor = rgba(18, 24, 38, 255), -- 242
	fogColor = rgba(16, 22, 34, 255), -- 243
	fogStartZ = 50, -- 244
	fogEndZ = 460, -- 245
	fogMaxAlpha = 0.78, -- 246
	shadowContrast = 0.78 -- 247
} -- 247
local function lerp(a, b, t) -- 250
	return a + (b - a) * t -- 251
end -- 250
local function lerpLightRig(a, b, t) -- 254
	local k = clamp01(t) -- 255
	return { -- 256
		keyDir = normalize3(vec3( -- 257
			lerp(a.keyDir.x, b.keyDir.x, k), -- 258
			lerp(a.keyDir.y, b.keyDir.y, k), -- 259
			lerp(a.keyDir.z, b.keyDir.z, k) -- 260
		)), -- 260
		keyColor = lerpRGBA(a.keyColor, b.keyColor, k), -- 262
		keyStrength = lerp(a.keyStrength, b.keyStrength, k), -- 263
		rimDir = normalize3(vec3( -- 264
			lerp(a.rimDir.x, b.rimDir.x, k), -- 265
			lerp(a.rimDir.y, b.rimDir.y, k), -- 266
			lerp(a.rimDir.z, b.rimDir.z, k) -- 267
		)), -- 267
		rimColor = lerpRGBA(a.rimColor, b.rimColor, k), -- 269
		rimStrength = lerp(a.rimStrength, b.rimStrength, k), -- 270
		ambientColor = lerpRGBA(a.ambientColor, b.ambientColor, k), -- 271
		fogColor = lerpRGBA(a.fogColor, b.fogColor, k), -- 272
		fogStartZ = lerp(a.fogStartZ, b.fogStartZ, k), -- 273
		fogEndZ = lerp(a.fogEndZ, b.fogEndZ, k), -- 274
		fogMaxAlpha = lerp(a.fogMaxAlpha, b.fogMaxAlpha, k), -- 275
		shadowContrast = lerp(a.shadowContrast, b.shadowContrast, k) -- 276
	} -- 276
end -- 254
local function computeScaledAnchors(uiW, uiH, lampProg) -- 280
	local s = math.min(uiW / ____exports.TOWER_SHOT_LAYOUT.refW, uiH / ____exports.TOWER_SHOT_LAYOUT.refH) -- 286
	local ox = (uiW - ____exports.TOWER_SHOT_LAYOUT.refW * s) * 0.5 -- 287
	local oy = (uiH - ____exports.TOWER_SHOT_LAYOUT.refH * s) * 0.5 -- 288
	local lx = lerp(____exports.TOWER_SHOT_LAYOUT.lampDeskX, ____exports.TOWER_SHOT_LAYOUT.lampWindowX, lampProg) -- 289
	local ly = lerp(____exports.TOWER_SHOT_LAYOUT.lampDeskY, ____exports.TOWER_SHOT_LAYOUT.lampWindowY, lampProg) + math.sin(math.pi * lampProg) * 34 -- 290
	return {s = s, ox = ox, oy = oy, anchors = { -- 292
		doorCenterX = ox + ____exports.TOWER_SHOT_LAYOUT.doorCenterX * s, -- 297
		thresholdY = oy + ____exports.TOWER_SHOT_LAYOUT.thresholdY * s, -- 298
		knockHandX = ox + ____exports.TOWER_SHOT_LAYOUT.knockHandX * s, -- 299
		knockHandY = oy + ____exports.TOWER_SHOT_LAYOUT.knockHandY * s, -- 300
		bookX = ox + ____exports.TOWER_SHOT_LAYOUT.bookX * s, -- 301
		bookY = oy + ____exports.TOWER_SHOT_LAYOUT.bookY * s, -- 302
		bookW = ____exports.TOWER_SHOT_LAYOUT.bookW * s, -- 303
		bookH = ____exports.TOWER_SHOT_LAYOUT.bookH * s, -- 304
		row1Y = oy + ____exports.TOWER_SHOT_LAYOUT.row1Y * s, -- 305
		row2Y = oy + ____exports.TOWER_SHOT_LAYOUT.row2Y * s, -- 306
		brushHoverTipX = ox + ____exports.TOWER_SHOT_LAYOUT.brushHoverTipX * s, -- 307
		brushHoverTipY = oy + ____exports.TOWER_SHOT_LAYOUT.brushHoverTipY * s, -- 308
		bowlRimX = ox + ____exports.TOWER_SHOT_LAYOUT.bowlRimX * s, -- 309
		bowlRimY = oy + ____exports.TOWER_SHOT_LAYOUT.bowlRimY * s, -- 310
		lampCurX = ox + lx * s, -- 311
		lampCurY = oy + ly * s -- 312
	}} -- 312
end -- 280
local function deriveStage(seqElapsed, active) -- 317
	if not active then -- 318
		return "idle" -- 319
	end -- 319
	if seqElapsed < ____exports.TOWER_ENDING_TIMINGS.doorOpenSec then -- 321
		return "porch_knock" -- 322
	end -- 322
	if seqElapsed < ____exports.TOWER_ENDING_TIMINGS.indoorCutSec then -- 324
		return "door_open" -- 325
	end -- 325
	if seqElapsed < ____exports.TOWER_ENDING_TIMINGS.pivotStartSec then -- 327
		return "book_row1" -- 328
	end -- 328
	if seqElapsed < ____exports.TOWER_ENDING_TIMINGS.pivotEndSec then -- 330
		return "pivot_hover" -- 331
	end -- 331
	if seqElapsed < ____exports.TOWER_ENDING_TIMINGS.divergeEndSec then -- 333
		return "diverge_action" -- 334
	end -- 334
	return "ending_hold" -- 336
end -- 317
--- 将字符切片数组按进度拼接为前 n 段（避免 Lua 字节切片截断 UTF-8 汉字）
local function joinPrefixTokens(tokens, progress) -- 340
	if progress <= 0 or #tokens == 0 then -- 341
		return "" -- 342
	end -- 342
	local count = math.max( -- 344
		1, -- 344
		math.min( -- 344
			#tokens, -- 344
			math.ceil(progress * #tokens) -- 344
		) -- 344
	) -- 344
	local out = "" -- 345
	local i = 0 -- 346
	do -- 346
		i = 0 -- 347
		while i < count do -- 347
			out = out .. tokens[i + 1] -- 348
			i = i + 1 -- 347
		end -- 347
	end -- 347
	return out -- 350
end -- 340
local ROW1_TOKENS = { -- 353
	"小", -- 353
	"满", -- 353
	"  ", -- 353
	"·", -- 353
	"  ", -- 353
	"已", -- 353
	"收" -- 353
} -- 353
local ROW2_SOLDIER_TOKENS = { -- 354
	"周", -- 354
	"戍", -- 354
	"  ", -- 354
	"·", -- 354
	"  ", -- 354
	"兄", -- 354
	"妹", -- 354
	"同", -- 354
	"行", -- 354
	"  ", -- 354
	"·", -- 354
	"  ", -- 354
	"已", -- 354
	"收" -- 354
} -- 354
local function asRecord(v) -- 356
	if v ~= nil and type(v) == "table" then -- 357
		return v -- 358
	end -- 358
	return nil -- 360
end -- 356
--- 描边椭圆（Dora DrawNode.drawEllipse 仅支持填充，描边用等分折线保证锐利清晰）
local function strokeEllipse(draw, cx, cy, rx, ry, width, color, segments) -- 364
	if segments == nil then -- 372
		segments = 24 -- 372
	end -- 372
	if rx <= 0.5 or ry <= 0.5 or width <= 0.05 then -- 374
		return -- 375
	end -- 375
	local step = math.pi * 2 / segments -- 377
	local prevX = cx + rx -- 378
	local prevY = cy -- 379
	local i = 1 -- 380
	do -- 380
		i = 1 -- 381
		while i <= segments do -- 381
			local ang = i * step -- 382
			local nx = cx + math.cos(ang) * rx -- 383
			local ny = cy + math.sin(ang) * ry -- 384
			draw:drawSegment( -- 385
				Vec2(prevX, prevY), -- 385
				Vec2(nx, ny), -- 385
				width, -- 385
				color -- 385
			) -- 385
			prevX = nx -- 386
			prevY = ny -- 387
			i = i + 1 -- 381
		end -- 381
	end -- 381
end -- 364
local STONE_EDGE_FALLBACK = MING_MATERIALS.mingStoneStep.edge or PALETTE.silkDim -- 391
____exports.TowerEndingsPlugin = __TS__Class() -- 393
local TowerEndingsPlugin = ____exports.TowerEndingsPlugin -- 393
TowerEndingsPlugin.name = "TowerEndingsPlugin" -- 393
function TowerEndingsPlugin.prototype.____constructor(self) -- 393
	self.id = "fe-05-tower-endings" -- 394
	self.active = false -- 396
	self.rehearsalActive = false -- 397
	self.rehearsalRoute = "child" -- 398
	self.activeRoute = "child" -- 399
	self.seqElapsed = 0 -- 401
	self.holdElapsed = 0 -- 402
	self.animTime = 0 -- 403
	self.doorOpened = false -- 406
	self.knockCount = 0 -- 407
	self.replyKnockCount = 0 -- 408
	self.row1Written = false -- 409
	self.row2Written = false -- 410
	self.registryAppendCount = 0 -- 411
	self.staleInputMustRelease = false -- 414
	self.confirmReady = false -- 415
	self.earlyInputBlockedCount = 0 -- 416
	self.rehearsalAcknowledged = false -- 417
	self.lastRoomKey = "" -- 420
	self.indoorRetryCount = 0 -- 422
	self.doorClosedAfterRetry = false -- 423
	self.sessionId = 0 -- 424
	self.lastUiW = 1280 -- 427
	self.lastUiH = 720 -- 428
	self.lastSubtitle = "" -- 429
	self.prevPhase = "" -- 430
	self.loopsActive = false -- 431
	self.doorOpenOverlayElapsed = -1 -- 433
end -- 393
function TowerEndingsPlugin.prototype.resolveRoute(self, p, view) -- 436
	if self.rehearsalActive then -- 437
		return self.rehearsalRoute -- 438
	end -- 438
	if view.storyRoute == "soldier" then -- 440
		return "soldier" -- 441
	end -- 441
	if view.storyRoute == "child" then -- 443
		return "child" -- 444
	end -- 444
	local runRec = asRecord(p.run) -- 447
	local ____asRecord_1 = asRecord -- 448
	local ____temp_0 -- 448
	if runRec ~= nil then -- 448
		____temp_0 = runRec.story -- 448
	else -- 448
		____temp_0 = nil -- 448
	end -- 448
	local storyRec = ____asRecord_1(____temp_0) -- 448
	if storyRec ~= nil and storyRec.ending == "reunion" then -- 449
		return "soldier" -- 450
	end -- 450
	return p.childMode and "child" or "soldier" -- 453
end -- 436
function TowerEndingsPlugin.prototype.clearSequenceState(self, keepIndoorDoorOpen) -- 456
	self.active = keepIndoorDoorOpen -- 457
	self.seqElapsed = keepIndoorDoorOpen and ____exports.TOWER_ENDING_TIMINGS.indoorCutSec or 0 -- 458
	self.holdElapsed = 0 -- 459
	self.doorOpened = keepIndoorDoorOpen -- 460
	self.knockCount = keepIndoorDoorOpen and 2 or 0 -- 461
	self.replyKnockCount = keepIndoorDoorOpen and 2 or 0 -- 462
	if not keepIndoorDoorOpen then -- 463
		self.row1Written = false -- 464
		self.row2Written = false -- 465
		self.registryAppendCount = 0 -- 466
	end -- 466
	self.staleInputMustRelease = true -- 468
	self.confirmReady = false -- 469
	self.earlyInputBlockedCount = 0 -- 470
	self.rehearsalAcknowledged = false -- 471
	self.lastSubtitle = "" -- 472
	self.doorOpenOverlayElapsed = -1 -- 473
end -- 456
function TowerEndingsPlugin.prototype.startRehearsal(self, route, contract, opts) -- 479
	self.rehearsalActive = true -- 484
	self.rehearsalRoute = route -- 485
	self.activeRoute = route -- 486
	local tag = opts and opts.tag or (route == "child" and "fe05-F03" or "fe05-M03") -- 487
	if contract ~= nil then -- 488
		contract:enterRehearsal(tag) -- 489
		contract:setMockRoute(route) -- 490
	end -- 490
	local isIndoor = (opts and opts.indoorRetry) == true -- 492
	self.sessionId = self.sessionId + 1 -- 493
	self:clearSequenceState(isIndoor) -- 494
	self.active = true -- 495
	self.doorClosedAfterRetry = false -- 496
	if isIndoor then -- 497
		self.indoorRetryCount = self.indoorRetryCount + 1 -- 498
	end -- 498
	if (opts and opts.seekTime) ~= nil then -- 500
		self:seekRehearsal(opts.seekTime) -- 501
	end -- 501
end -- 479
function TowerEndingsPlugin.prototype.seekRehearsal(self, seconds) -- 506
	if not self.rehearsalActive then -- 507
		return -- 508
	end -- 508
	local t = math.max(0, seconds) -- 510
	self.seqElapsed = t -- 511
	self.holdElapsed = math.max(0, t - ____exports.TOWER_ENDING_TIMINGS.divergeEndSec) -- 512
	self.active = true -- 513
	self:syncDerivedMilestones(t, self.activeRoute) -- 514
	self.confirmReady = not self.staleInputMustRelease and t >= ____exports.TOWER_ENDING_TIMINGS.holdReadySec -- 515
end -- 506
function TowerEndingsPlugin.prototype.triggerIndoorRetry(self) -- 519
	if not self.doorOpened and self.seqElapsed < ____exports.TOWER_ENDING_TIMINGS.doorOpenSec then -- 520
		self.doorOpened = true -- 521
	end -- 521
	self.indoorRetryCount = self.indoorRetryCount + 1 -- 523
	self.doorClosedAfterRetry = false -- 524
	self.doorOpened = true -- 525
	self.active = true -- 526
	self.seqElapsed = math.max( -- 527
		____exports.TOWER_ENDING_TIMINGS.indoorCutSec, -- 527
		math.min(self.seqElapsed, ____exports.TOWER_ENDING_TIMINGS.row1StartSec) -- 527
	) -- 527
	self.holdElapsed = 0 -- 528
	self.knockCount = math.max(2, self.knockCount) -- 529
	self.replyKnockCount = math.max(2, self.replyKnockCount) -- 530
	self.staleInputMustRelease = true -- 532
	self.confirmReady = false -- 533
end -- 519
function TowerEndingsPlugin.prototype.stopRehearsal(self, contract) -- 537
	self.rehearsalActive = false -- 538
	self:clearSequenceState(false) -- 539
	self.indoorRetryCount = 0 -- 540
	self.doorClosedAfterRetry = false -- 541
	if contract ~= nil then -- 542
		contract:exitRehearsal() -- 543
	end -- 543
end -- 537
function TowerEndingsPlugin.prototype.getLiveState(self) -- 547
	return {active = self.active, seqElapsed = self.seqElapsed, route = self.activeRoute, confirmReady = self.confirmReady} -- 548
end -- 547
function TowerEndingsPlugin.prototype.getDebugState(self) -- 556
	local route = self.activeRoute -- 557
	local lampProg = route == "child" and smoothstep(5.2, 6.75, self.seqElapsed) or 0 -- 558
	local scaled = computeScaledAnchors(self.lastUiW, self.lastUiH, lampProg) -- 561
	local visualStyle = route == "child" and "lowpoly" or "pixel" -- 562
	local needleOnDesk = route == "soldier" and self.seqElapsed >= 5.55 -- 563
	local twoHandsBowl = route == "soldier" and self.seqElapsed >= 5.95 -- 564
	return { -- 566
		active = self.active, -- 567
		isRehearsal = self.rehearsalActive, -- 568
		route = route, -- 569
		visualStyle = visualStyle, -- 570
		stage = deriveStage(self.seqElapsed, self.active), -- 571
		seqElapsed = self.seqElapsed, -- 572
		holdElapsed = self.holdElapsed, -- 573
		doorOpened = self.doorOpened, -- 574
		knockCount = self.knockCount, -- 575
		replyKnockCount = self.replyKnockCount, -- 576
		row1Written = self.row1Written, -- 577
		row1Name = self.row1Written and "小满" or "", -- 578
		row2Written = self.row2Written, -- 579
		row2Name = self.row2Written and "周戍" or "", -- 580
		row2Blank = not self.row2Written, -- 581
		hasCompletionStamp = false, -- 582
		registryRowCapacity = 2, -- 583
		registryAppendCount = self.registryAppendCount, -- 584
		lampProgress = lampProg, -- 585
		lampAtWestWindow = route == "child" and lampProg >= 0.99, -- 586
		needleCaseOnDesk = needleOnDesk, -- 587
		twoHandsHoldingBowl = twoHandsBowl, -- 588
		staleInputMustRelease = self.staleInputMustRelease, -- 589
		confirmReady = self.confirmReady, -- 590
		earlyInputBlockedCount = self.earlyInputBlockedCount, -- 591
		rehearsalAcknowledged = self.rehearsalAcknowledged, -- 592
		indoorRetryCount = self.indoorRetryCount, -- 593
		doorClosedAfterRetry = self.doorClosedAfterRetry, -- 594
		subtitleText = self.lastSubtitle, -- 595
		anchors = scaled.anchors -- 596
	} -- 596
end -- 556
function TowerEndingsPlugin.prototype.syncRuntimeHook(self) -- 600
	local g = _G -- 601
	local ____temp_8 -- 602
	if g.package ~= nil then -- 602
		____temp_8 = g.package.loaded -- 602
	else -- 602
		____temp_8 = nil -- 602
	end -- 602
	local loaded = ____temp_8 -- 602
	if loaded == nil then -- 603
		return -- 604
	end -- 604
	local rawFe = loaded["watch.fe"] -- 606
	if rawFe ~= nil and type(rawFe) == "table" then -- 607
		local watchFe = rawFe -- 608
		if watchFe.towerEndings ~= self then -- 609
			watchFe.towerEndings = self -- 610
		end -- 610
	end -- 610
end -- 600
function TowerEndingsPlugin.prototype.onBindPlay(self, p, view) -- 617
	self:syncRuntimeHook() -- 618
	self.sessionId = self.sessionId + 1 -- 619
	self.loopsActive = false -- 620
	self.prevPhase = p.phase -- 621
	if self.rehearsalActive then -- 623
		return -- 624
	end -- 624
	local route = self:resolveRoute(p, view) -- 627
	local isTower = p.room.key == "tower" -- 628
	local alreadyCutscenePhase = isTower and (p.phase == "tower-given" or p.phase == "tower-end") -- 629
	local alreadyIndoorPhase = isTower and (p.phase == "tower-enter" or p.phase == "tower-desk" or alreadyCutscenePhase) -- 630
	local sameRunIndoorRetry = isTower and self.lastRoomKey == "tower" and self.doorOpened and p.run == self.lastRunRef and route == self.activeRoute and (p.checkpoint > 0 or alreadyIndoorPhase) -- 635
	self.activeRoute = route -- 642
	self.lastRoomKey = p.room.key -- 643
	self.lastRunRef = p.run -- 644
	if not isTower then -- 646
		self:clearSequenceState(false) -- 647
		self.indoorRetryCount = 0 -- 648
		self.doorClosedAfterRetry = false -- 649
		return -- 650
	end -- 650
	if sameRunIndoorRetry or alreadyCutscenePhase then -- 653
		self.indoorRetryCount = self.indoorRetryCount + 1 -- 655
		self.doorClosedAfterRetry = false -- 656
		self:clearSequenceState(true) -- 657
		if p.phase == "tower-end" then -- 658
			self.seqElapsed = ____exports.TOWER_ENDING_TIMINGS.divergeEndSec -- 659
			self:syncDerivedMilestones(self.seqElapsed, route) -- 660
		end -- 660
		return -- 662
	end -- 662
	if p.phase == "tower-enter" or p.phase == "tower-desk" then -- 665
		self:clearSequenceState(false) -- 667
		self.doorOpened = true -- 668
		self.replyKnockCount = 2 -- 669
		self.active = false -- 670
		return -- 671
	end -- 671
	self:clearSequenceState(false) -- 675
	self.indoorRetryCount = 0 -- 676
	self.doorClosedAfterRetry = false -- 677
end -- 617
function TowerEndingsPlugin.prototype.update(self, ctx) -- 680
	self:syncRuntimeHook() -- 681
	self.lastUiW = ctx.uiW -- 682
	self.lastUiH = ctx.uiH -- 683
	local p = ctx.p -- 684
	if not self.rehearsalActive and p.room.key ~= "tower" then -- 686
		if self.loopsActive then -- 687
			ctx.audio:stopLoop("tower_wind_cold", 0.15) -- 688
			ctx.audio:stopLoop("tower_room_warm", 0.15) -- 689
			self.loopsActive = false -- 690
		end -- 690
		self.active = false -- 692
		return -- 693
	end -- 693
	local route = self:resolveRoute(p, ctx.view) -- 696
	self.activeRoute = route -- 697
	if not self.rehearsalActive then -- 699
		self:stepLiveSync(ctx, route) -- 700
	else -- 700
		self:stepRehearsal(ctx, route) -- 702
	end -- 702
	if not self.active then -- 705
		local inInteractiveHall = not self.rehearsalActive and p.room.key == "tower" and (p.phase == "tower-enter" or p.phase == "tower-desk") -- 706
		if self.loopsActive and not inInteractiveHall then -- 708
			ctx.audio:stopLoop("tower_wind_cold", 0.15) -- 709
			ctx.audio:stopLoop("tower_room_warm", 0.15) -- 710
			self.loopsActive = false -- 711
		end -- 711
		return -- 713
	end -- 713
	if not ctx.paused and ctx.worldDt > 0 then -- 717
		self.animTime = self.animTime + ctx.worldDt -- 718
		self:syncDerivedMilestones(self.seqElapsed, route) -- 719
		self:syncAudioCues(ctx.audio, ctx, route) -- 720
		self:stepInputGuard(ctx.input) -- 721
	elseif not ctx.paused then -- 722
		self:syncDerivedMilestones(self.seqElapsed, route) -- 724
		self:stepInputGuard(ctx.input) -- 725
	end -- 725
	self.lastSubtitle = self:composeSubtitle(route) -- 728
end -- 680
function TowerEndingsPlugin.prototype.stepLiveSync(self, ctx, route) -- 731
	local p = ctx.p -- 732
	local phase = p.phase -- 733
	local cameFromKnock = self.prevPhase == "tower-knock" -- 734
	local justEnteredKnock = self.prevPhase ~= "tower-knock" and phase == "tower-knock" -- 735
	local justEnteredEnter = self.prevPhase ~= "tower-enter" and phase == "tower-enter" -- 736
	local justEnteredGiven = self.prevPhase ~= "tower-given" and phase == "tower-given" -- 737
	local justEnteredEnd = self.prevPhase ~= "tower-end" and phase == "tower-end" -- 738
	self.prevPhase = phase -- 739
	if phase == "tower-wait" then -- 741
		self.doorOpenOverlayElapsed = -1 -- 743
		self.active = false -- 744
		return -- 745
	end -- 745
	if phase == "tower-enter" then -- 748
		self.doorOpened = true -- 750
		self.replyKnockCount = math.max(2, self.replyKnockCount) -- 751
		if justEnteredEnter and self.indoorRetryCount == 0 and not ctx.paused then -- 752
			local tick = p.ticks -- 753
			self:playTowerOnce( -- 754
				ctx.audio, -- 754
				"reply1", -- 754
				"sfx", -- 754
				____exports.TOWER_AUDIO_FILES.reply1, -- 754
				0.78, -- 754
				"tower:reply:1", -- 754
				tick -- 754
			) -- 754
			self:playTowerOnce( -- 755
				ctx.audio, -- 755
				"reply2", -- 755
				"sfx", -- 755
				____exports.TOWER_AUDIO_FILES.reply2, -- 755
				0.8, -- 755
				"tower:reply:2", -- 755
				tick -- 755
			) -- 755
			self:playTowerOnce( -- 756
				ctx.audio, -- 756
				"door_open", -- 756
				"sfx", -- 756
				____exports.TOWER_AUDIO_FILES.doorOpen, -- 756
				0.84, -- 756
				"tower:door_open", -- 756
				tick -- 756
			) -- 756
			ctx.audio:playLoop( -- 757
				"tower_room_warm", -- 757
				"ambience", -- 757
				____exports.TOWER_AUDIO_FILES.roomWarm, -- 757
				0.28, -- 757
				tick -- 757
			) -- 757
			self.loopsActive = true -- 758
			if cameFromKnock and (ctx.cam.projection == nil or route ~= "child") then -- 759
				self.doorOpenOverlayElapsed = 0 -- 760
			end -- 760
		end -- 760
		if self.doorOpenOverlayElapsed >= 0 then -- 763
			if p.player.x >= p.ox + 520 then -- 764
				self.doorOpenOverlayElapsed = -1 -- 765
			elseif not ctx.paused and ctx.worldDt > 0 then -- 766
				self.doorOpenOverlayElapsed = self.doorOpenOverlayElapsed + ctx.worldDt -- 767
				if self.doorOpenOverlayElapsed >= 0.9 then -- 768
					self.doorOpenOverlayElapsed = -1 -- 769
				end -- 769
			end -- 769
		end -- 769
		self.seqElapsed = math.max(self.seqElapsed, ____exports.TOWER_ENDING_TIMINGS.doorOpenSec) -- 773
		self.active = false -- 774
		self:syncDerivedMilestones(self.seqElapsed, route) -- 775
		return -- 776
	end -- 776
	if phase == "tower-desk" then -- 779
		self.doorOpenOverlayElapsed = -1 -- 781
		self.doorOpened = true -- 782
		self.replyKnockCount = math.max(2, self.replyKnockCount) -- 783
		self.seqElapsed = math.max(self.seqElapsed, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec) -- 784
		self.active = false -- 785
		self:syncDerivedMilestones(self.seqElapsed, route) -- 786
		return -- 787
	end -- 787
	if not self.active then -- 790
		self.active = true -- 791
		self.staleInputMustRelease = ctx.input.interact.held or ctx.input.retry.held or ctx.input.interact.pressed -- 792
		self.confirmReady = false -- 793
	end -- 793
	if justEnteredKnock then -- 796
		self.seqElapsed = p.phaseTick / 60 -- 797
		self.holdElapsed = 0 -- 798
		self.staleInputMustRelease = true -- 799
		self.confirmReady = false -- 800
	elseif justEnteredGiven then -- 801
		self.doorOpened = true -- 802
		self.seqElapsed = math.max(self.seqElapsed, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec) -- 803
	elseif justEnteredEnd then -- 804
		self.doorOpened = true -- 805
		self.seqElapsed = math.max(self.seqElapsed, 3.6 + p.phaseTick / 60) -- 807
	end -- 807
	if not ctx.paused and #ctx.events.rawEvents > 0 then -- 811
		local i = 0 -- 812
		do -- 812
			i = 0 -- 813
			while i < #ctx.events.rawEvents do -- 813
				local ev = ctx.events.rawEvents[i + 1] -- 814
				if ev.name == "knock" then -- 815
					local cnt = type(ev.data.count) == "number" and ev.data.count or self.knockCount + 1 -- 816
					if cnt >= 1 and self.knockCount < 1 then -- 817
						self.knockCount = 1 -- 818
						self:playTowerOnce( -- 819
							ctx.audio, -- 819
							"knock1", -- 819
							"sfx", -- 819
							____exports.TOWER_AUDIO_FILES.knock1, -- 819
							0.88, -- 819
							"tower:knock:1", -- 819
							ev.tick, -- 819
							ev.seq -- 819
						) -- 819
					end -- 819
					if cnt >= 2 and self.knockCount < 2 then -- 821
						self.knockCount = 2 -- 822
						self:playTowerOnce( -- 823
							ctx.audio, -- 823
							"knock2", -- 823
							"sfx", -- 823
							____exports.TOWER_AUDIO_FILES.knock2, -- 823
							0.9, -- 823
							"tower:knock:2", -- 823
							ev.tick, -- 823
							ev.seq -- 823
						) -- 823
					end -- 823
				end -- 823
				i = i + 1 -- 813
			end -- 813
		end -- 813
	end -- 813
	if not ctx.paused and ctx.worldDt > 0 then -- 829
		if phase == "tower-knock" then -- 830
			local ____opt_11 = p.room.story -- 832
			local ____opt_9 = ____opt_11 and ____opt_11.tower -- 832
			local knockTicks = math.max(1, ____opt_9 and ____opt_9.knockTicks or 90) -- 832
			local frac = clamp01(p.phaseTick / knockTicks) -- 833
			local backendSec = math.min(____exports.TOWER_ENDING_TIMINGS.doorOpenSec - 0.001, frac * ____exports.TOWER_ENDING_TIMINGS.doorOpenSec) -- 834
			self.seqElapsed = math.max(self.seqElapsed, backendSec) -- 835
			if self.seqElapsed > ____exports.TOWER_ENDING_TIMINGS.doorOpenSec - 0.001 then -- 836
				self.seqElapsed = ____exports.TOWER_ENDING_TIMINGS.doorOpenSec - 0.001 -- 837
			end -- 837
		else -- 837
			self.seqElapsed = self.seqElapsed + ctx.worldDt -- 840
			if self.seqElapsed >= ____exports.TOWER_ENDING_TIMINGS.divergeEndSec then -- 841
				self.holdElapsed = self.holdElapsed + ctx.worldDt -- 842
			end -- 842
		end -- 842
	end -- 842
	if self.indoorRetryCount > 0 and not self.doorOpened then -- 847
		self.doorClosedAfterRetry = true -- 848
	end -- 848
	self:syncDerivedMilestones(self.seqElapsed, route) -- 850
end -- 731
function TowerEndingsPlugin.prototype.stepRehearsal(self, ctx, route) -- 853
	self.active = true -- 854
	if not ctx.paused and ctx.worldDt > 0 then -- 855
		self.seqElapsed = self.seqElapsed + ctx.worldDt -- 856
		if self.seqElapsed >= ____exports.TOWER_ENDING_TIMINGS.divergeEndSec then -- 857
			self.holdElapsed = self.holdElapsed + ctx.worldDt -- 858
		end -- 858
	end -- 858
	if self.indoorRetryCount > 0 and not self.doorOpened then -- 861
		self.doorClosedAfterRetry = true -- 862
	end -- 862
	self:syncDerivedMilestones(self.seqElapsed, route) -- 864
end -- 853
function TowerEndingsPlugin.prototype.syncDerivedMilestones(self, t, route) -- 867
	if t >= ____exports.TOWER_ENDING_TIMINGS.knock1Sec and self.knockCount < 1 then -- 868
		self.knockCount = 1 -- 869
	end -- 869
	if t >= ____exports.TOWER_ENDING_TIMINGS.knock2Sec and self.knockCount < 2 then -- 871
		self.knockCount = 2 -- 872
	end -- 872
	if t >= ____exports.TOWER_ENDING_TIMINGS.reply1Sec and self.replyKnockCount < 1 then -- 874
		self.replyKnockCount = 1 -- 875
	end -- 875
	if t >= ____exports.TOWER_ENDING_TIMINGS.reply2Sec and self.replyKnockCount < 2 then -- 877
		self.replyKnockCount = 2 -- 878
	end -- 878
	if t >= ____exports.TOWER_ENDING_TIMINGS.doorOpenSec then -- 880
		self.doorOpened = true -- 881
	end -- 881
	if t >= ____exports.TOWER_ENDING_TIMINGS.row1StartSec and not self.row1Written then -- 884
		self.row1Written = true -- 885
		self.registryAppendCount = self.registryAppendCount + 1 -- 886
	end -- 886
	if route == "soldier" and t >= 4.6 and not self.row2Written then -- 888
		self.row2Written = true -- 889
		self.registryAppendCount = self.registryAppendCount + 1 -- 890
	end -- 890
	if route == "child" and self.row2Written then -- 892
		self.row2Written = false -- 894
		self.registryAppendCount = self.row1Written and 1 or 0 -- 895
	end -- 895
end -- 867
function TowerEndingsPlugin.prototype.stepInputGuard(self, input) -- 899
	local keyHeld = input.interact.held or input.retry.held -- 900
	local keyPressed = input.interact.pressed or input.retry.pressed -- 901
	local readyTime = self.seqElapsed >= ____exports.TOWER_ENDING_TIMINGS.holdReadySec -- 902
	if self.staleInputMustRelease then -- 904
		if not keyHeld then -- 905
			self.staleInputMustRelease = false -- 906
		elseif keyPressed then -- 907
			self.earlyInputBlockedCount = self.earlyInputBlockedCount + 1 -- 908
		end -- 908
		self.confirmReady = false -- 910
		return -- 911
	end -- 911
	if not readyTime then -- 914
		if keyPressed then -- 915
			self.earlyInputBlockedCount = self.earlyInputBlockedCount + 1 -- 916
			self.staleInputMustRelease = keyHeld -- 917
		end -- 917
		self.confirmReady = false -- 919
		return -- 920
	end -- 920
	self.confirmReady = true -- 923
	if self.rehearsalActive and keyPressed then -- 924
		self.rehearsalAcknowledged = true -- 925
	end -- 925
end -- 899
function TowerEndingsPlugin.prototype.playTowerOnce(self, audio, tag, track, path, volume, cueId, tick, seq) -- 929
	if seq == nil then -- 937
		seq = -1 -- 937
	end -- 937
	local dedupeKey = (("tower:s" .. tostring(self.sessionId)) .. ":") .. tag -- 939
	audio:playOnce( -- 940
		dedupeKey, -- 940
		track, -- 940
		path, -- 940
		volume, -- 940
		cueId, -- 940
		tick, -- 940
		seq -- 940
	) -- 940
end -- 929
function TowerEndingsPlugin.prototype.syncAudioCues(self, audio, ctx, route) -- 943
	local t = self.seqElapsed -- 944
	local tick = ctx.p.ticks -- 945
	local indoorK = smoothstep(____exports.TOWER_ENDING_TIMINGS.doorOpenSec, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec + 0.5, t) -- 946
	self.loopsActive = true -- 949
	audio:playLoop( -- 950
		"tower_wind_cold", -- 950
		"wind", -- 950
		____exports.TOWER_AUDIO_FILES.windCold, -- 950
		lerp(0.36, 0.14, indoorK), -- 950
		tick -- 950
	) -- 950
	if indoorK > 0.05 then -- 951
		audio:playLoop( -- 952
			"tower_room_warm", -- 952
			"ambience", -- 952
			____exports.TOWER_AUDIO_FILES.roomWarm, -- 952
			lerp(0.06, 0.34, indoorK), -- 952
			tick -- 952
		) -- 952
	end -- 952
	if self.indoorRetryCount == 0 then -- 956
		if t >= ____exports.TOWER_ENDING_TIMINGS.knock1Sec then -- 957
			self:playTowerOnce( -- 958
				audio, -- 958
				"knock1", -- 958
				"sfx", -- 958
				____exports.TOWER_AUDIO_FILES.knock1, -- 958
				0.88, -- 958
				"tower:knock:1", -- 958
				tick -- 958
			) -- 958
		end -- 958
		if t >= ____exports.TOWER_ENDING_TIMINGS.knock2Sec then -- 960
			self:playTowerOnce( -- 961
				audio, -- 961
				"knock2", -- 961
				"sfx", -- 961
				____exports.TOWER_AUDIO_FILES.knock2, -- 961
				0.9, -- 961
				"tower:knock:2", -- 961
				tick -- 961
			) -- 961
		end -- 961
		if t >= ____exports.TOWER_ENDING_TIMINGS.reply1Sec then -- 963
			self:playTowerOnce( -- 964
				audio, -- 964
				"reply1", -- 964
				"sfx", -- 964
				____exports.TOWER_AUDIO_FILES.reply1, -- 964
				0.78, -- 964
				"tower:reply:1", -- 964
				tick -- 964
			) -- 964
		end -- 964
		if t >= ____exports.TOWER_ENDING_TIMINGS.reply2Sec then -- 966
			self:playTowerOnce( -- 967
				audio, -- 967
				"reply2", -- 967
				"sfx", -- 967
				____exports.TOWER_AUDIO_FILES.reply2, -- 967
				0.8, -- 967
				"tower:reply:2", -- 967
				tick -- 967
			) -- 967
		end -- 967
		if t >= ____exports.TOWER_ENDING_TIMINGS.doorOpenSec then -- 969
			self:playTowerOnce( -- 970
				audio, -- 970
				"door_open", -- 970
				"sfx", -- 970
				____exports.TOWER_AUDIO_FILES.doorOpen, -- 970
				0.84, -- 970
				"tower:door_open", -- 970
				tick -- 970
			) -- 970
		end -- 970
	end -- 970
	if t >= 1.5 then -- 974
		self:playTowerOnce( -- 975
			audio, -- 975
			"book_open", -- 975
			"sfx", -- 975
			____exports.TOWER_AUDIO_FILES.bookOpen, -- 975
			0.82, -- 975
			"tower:book_open", -- 975
			tick -- 975
		) -- 975
	end -- 975
	if t >= ____exports.TOWER_ENDING_TIMINGS.row1StartSec then -- 977
		self:playTowerOnce( -- 978
			audio, -- 978
			"brush1", -- 978
			"sfx", -- 978
			____exports.TOWER_AUDIO_FILES.brush1, -- 978
			0.8, -- 978
			"tower:brush:row1", -- 978
			tick -- 978
		) -- 978
	end -- 978
	if route == "child" then -- 981
		if t >= 4.35 then -- 982
			self:playTowerOnce( -- 983
				audio, -- 983
				"f03_line", -- 983
				"voice", -- 983
				____exports.TOWER_AUDIO_FILES.lineXiaomanLamp, -- 983
				0.86, -- 983
				"tower:f03:line_lamp", -- 983
				tick -- 983
			) -- 983
		end -- 983
		if t >= 4.45 then -- 985
			self:playTowerOnce( -- 986
				audio, -- 986
				"f03_bowl", -- 986
				"sfx", -- 986
				____exports.TOWER_AUDIO_FILES.bowlSet, -- 986
				0.8, -- 986
				"tower:bowl_set", -- 986
				tick -- 986
			) -- 986
		end -- 986
		if t >= 5.2 then -- 988
			self:playTowerOnce( -- 989
				audio, -- 989
				"f03_lamp", -- 989
				"sfx", -- 989
				____exports.TOWER_AUDIO_FILES.lampMove, -- 989
				0.82, -- 989
				"tower:f03:lamp_move", -- 989
				tick -- 989
			) -- 989
		end -- 989
	else -- 989
		if t >= 4.28 then -- 992
			self:playTowerOnce( -- 993
				audio, -- 993
				"m03_line", -- 993
				"voice", -- 993
				____exports.TOWER_AUDIO_FILES.lineZhoushuName, -- 993
				0.9, -- 993
				"tower:m03:line_name", -- 993
				tick -- 993
			) -- 993
		end -- 993
		if t >= 4.62 then -- 995
			self:playTowerOnce( -- 996
				audio, -- 996
				"brush2", -- 996
				"sfx", -- 996
				____exports.TOWER_AUDIO_FILES.brush2, -- 996
				0.82, -- 996
				"tower:brush:row2", -- 996
				tick -- 996
			) -- 996
		end -- 996
		if t >= 5.55 then -- 998
			self:playTowerOnce( -- 999
				audio, -- 999
				"m03_needle", -- 999
				"sfx", -- 999
				____exports.TOWER_AUDIO_FILES.needlePlace, -- 999
				0.8, -- 999
				"tower:m03:needle_place", -- 999
				tick -- 999
			) -- 999
		end -- 999
		if t >= 6.02 then -- 1001
			self:playTowerOnce( -- 1002
				audio, -- 1002
				"m03_bowl", -- 1002
				"sfx", -- 1002
				____exports.TOWER_AUDIO_FILES.bowlSet, -- 1002
				0.82, -- 1002
				"tower:bowl_set", -- 1002
				tick -- 1002
			) -- 1002
		end -- 1002
	end -- 1002
end -- 943
function TowerEndingsPlugin.prototype.composeSubtitle(self, route) -- 1007
	local t = self.seqElapsed -- 1008
	if t < ____exports.TOWER_ENDING_TIMINGS.reply1Sec then -- 1009
		return "[两下轻敲]  门外厚木上传来两声轻敲。" -- 1010
	end -- 1010
	if t < ____exports.TOWER_ENDING_TIMINGS.doorOpenSec then -- 1012
		return "[门内回敲]  静默一息，门后轻轻回敲两声。" -- 1013
	end -- 1013
	if t < ____exports.TOWER_ENDING_TIMINGS.indoorCutSec then -- 1015
		return route == "child" and "守卒推门提灯，暖光先照见她怀里的红布袋与铜腰牌。" or "守卒推门提灯，周戍牵小满一同跨过门槛。" -- 1016
	end -- 1016
	if t < ____exports.TOWER_ENDING_TIMINGS.row1StartSec then -- 1020
		return route == "child" and "她把红布袋、铜腰牌与纸条摊在案前，守卒展开收籍末页。" or "两人站在值夜室内，守卒摊开收籍末页。" -- 1021
	end -- 1021
	if t < ____exports.TOWER_ENDING_TIMINGS.pivotStartSec then -- 1025
		if route == "child" then -- 1026
			return t < 2.55 and F03_ASK_BROTHER or F03_ANSWER_BROTHER -- 1027
		end -- 1027
		return "守卒蘸墨提笔，在第一行写下「小满」。" -- 1029
	end -- 1029
	if t < ____exports.TOWER_ENDING_TIMINGS.pivotEndSec then -- 1031
		return route == "child" and F03_ANSWER_BROTHER or "笔尖停在第二行上方。" -- 1032
	end -- 1032
	if route == "child" then -- 1034
		if t < 6.7 then -- 1035
			return F03_DIALOGUE -- 1036
		end -- 1036
		return "" -- 1038
	end -- 1038
	if t < 5.45 then -- 1040
		return M03_DIALOGUE -- 1041
	end -- 1041
	if t < 6.85 then -- 1043
		return "守卒写满第二行。小满取下红布袋轻放案上，两只手端起热碗。" -- 1044
	end -- 1044
	return "" -- 1046
end -- 1007
function TowerEndingsPlugin.prototype.drawCutsceneOverlay(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 1051
	local live3D = not self.rehearsalActive and ctx.cam.projection ~= nil and self.activeRoute == "child" -- 1058
	if not self.active then -- 1059
		if not live3D and not self.rehearsalActive and ctx.p.room.key == "tower" and ctx.p.phase == "tower-enter" and self.doorOpenOverlayElapsed >= 0 then -- 1060
			local u = clamp01(self.doorOpenOverlayElapsed / 0.9) -- 1062
			local fade = 1 - smoothstep(0.28, 1, u) -- 1063
			if fade > 0.02 then -- 1064
				local route = self.activeRoute -- 1065
				local openK = smoothstep(0, 0.55, u) -- 1066
				local cx = ctx.uiW * 0.5 -- 1067
				local cy = ctx.uiH * 0.46 -- 1068
				uiDraw:drawRect( -- 1069
					Rect(0, 0, ctx.uiW, ctx.uiH), -- 1069
					Color( -- 1069
						8, -- 1069
						10, -- 1069
						16, -- 1069
						math.floor(145 * fade + 0.5) -- 1069
					) -- 1069
				) -- 1069
				fillRadialGlow( -- 1070
					uiGlow, -- 1071
					cx + 42 * (1 - openK), -- 1072
					cy + 16, -- 1073
					ctx.uiW * (0.26 + 0.18 * openK), -- 1074
					ctx.uiH * (0.34 + 0.16 * openK), -- 1075
					Color( -- 1076
						248, -- 1076
						212, -- 1076
						144, -- 1076
						math.floor(128 * fade + 0.5) -- 1076
					), -- 1076
					Color(220, 154, 72, 0), -- 1077
					18 -- 1078
				) -- 1078
				self:drawMingLantern( -- 1080
					uiInkDraw, -- 1080
					uiGlow, -- 1080
					cx + 66 - openK * 24, -- 1080
					cy + 28, -- 1080
					1.05, -- 1080
					fade * (0.45 + 0.55 * openK), -- 1080
					1 -- 1080
				) -- 1080
				local cap = route == "child" and "守卒推门提灯，探身望向门外。" or "守卒推门提灯，暖光洒向门槛前的兄妹。" -- 1081
				drawSilkVeil( -- 1084
					uiDraw, -- 1084
					uiArt, -- 1084
					"tower_door_open_veil", -- 1084
					cx, -- 1084
					ctx.uiH - 86, -- 1084
					560, -- 1084
					38, -- 1084
					PALETTE.inkWarm, -- 1084
					0.78 * fade, -- 1084
					2 -- 1084
				) -- 1084
				ctx.texts:put( -- 1085
					"sm", -- 1085
					cap, -- 1085
					cx, -- 1085
					ctx.uiH - 86, -- 1085
					toColor(PALETTE.amberCore), -- 1085
					0.5, -- 1085
					0.5, -- 1085
					"Center", -- 1085
					1, -- 1085
					fade, -- 1085
					0.08 -- 1085
				) -- 1085
			end -- 1085
		end -- 1085
		return false -- 1088
	end -- 1088
	local route = self.activeRoute -- 1091
	local t = self.seqElapsed -- 1092
	local lampProg = route == "child" and smoothstep(5.2, 6.75, t) or 0 -- 1093
	local scaled = computeScaledAnchors(ctx.uiW, ctx.uiH, lampProg) -- 1094
	local s = scaled.s -- 1095
	local ox = scaled.ox -- 1096
	local oy = scaled.oy -- 1097
	if live3D then -- 1100
		local barH = math.floor(52 * s + 0.5) -- 1101
		uiInkDraw:drawRect( -- 1102
			Rect(0, ctx.uiH - barH, ctx.uiW, barH), -- 1102
			Color(7, 9, 14, 232) -- 1102
		) -- 1102
		uiInkDraw:drawRect( -- 1103
			Rect(0, 0, ctx.uiW, barH), -- 1103
			Color(7, 9, 14, 232) -- 1103
		) -- 1103
		uiInkDraw:drawSegment( -- 1104
			Vec2(0, ctx.uiH - barH), -- 1104
			Vec2(ctx.uiW, ctx.uiH - barH), -- 1104
			0.8, -- 1104
			toColor(PALETTE.silkDim, 74) -- 1104
		) -- 1104
		uiInkDraw:drawSegment( -- 1105
			Vec2(0, barH), -- 1105
			Vec2(ctx.uiW, barH), -- 1105
			0.8, -- 1105
			toColor(PALETTE.silkDim, 74) -- 1105
		) -- 1105
		self:drawDialogueSubtitle( -- 1106
			uiDraw, -- 1106
			uiInkDraw, -- 1106
			uiArt, -- 1106
			ctx, -- 1106
			route, -- 1106
			s, -- 1106
			barH -- 1106
		) -- 1106
		return true -- 1107
	end -- 1107
	uiDraw:drawRect( -- 1111
		Rect(0, 0, ctx.uiW, ctx.uiH), -- 1111
		Color(8, 10, 16, 255) -- 1111
	) -- 1111
	if t < ____exports.TOWER_ENDING_TIMINGS.indoorCutSec then -- 1113
		self:drawAct1PorchAndDoor( -- 1115
			uiDraw, -- 1115
			uiInkDraw, -- 1115
			uiArt, -- 1115
			uiGlow, -- 1115
			ctx, -- 1115
			route, -- 1115
			s, -- 1115
			ox, -- 1115
			oy -- 1115
		) -- 1115
		local fadeOut = smoothstep(1.22, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec, t) -- 1117
		if fadeOut > 0.01 then -- 1118
			uiInkDraw:drawRect( -- 1119
				Rect(0, 0, ctx.uiW, ctx.uiH), -- 1119
				Color( -- 1119
					8, -- 1119
					10, -- 1119
					16, -- 1119
					math.floor(230 * fadeOut + 0.5) -- 1119
				) -- 1119
			) -- 1119
		end -- 1119
	else -- 1119
		self:drawAct2And3Guardroom( -- 1123
			uiDraw, -- 1123
			uiInkDraw, -- 1123
			uiArt, -- 1123
			uiGlow, -- 1123
			ctx, -- 1123
			route, -- 1123
			lampProg, -- 1123
			s, -- 1123
			ox, -- 1123
			oy -- 1123
		) -- 1123
		local fadeIn = 1 - smoothstep(____exports.TOWER_ENDING_TIMINGS.indoorCutSec, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec + 0.24, t) -- 1124
		if fadeIn > 0.01 then -- 1125
			uiInkDraw:drawRect( -- 1126
				Rect(0, 0, ctx.uiW, ctx.uiH), -- 1126
				Color( -- 1126
					8, -- 1126
					10, -- 1126
					16, -- 1126
					math.floor(220 * fadeIn + 0.5) -- 1126
				) -- 1126
			) -- 1126
		end -- 1126
	end -- 1126
	local barH = math.floor(____exports.TOWER_SHOT_LAYOUT.letterboxH * s + 0.5) -- 1131
	uiInkDraw:drawRect( -- 1132
		Rect(0, ctx.uiH - barH, ctx.uiW, barH), -- 1132
		Color(7, 9, 14, 248) -- 1132
	) -- 1132
	uiInkDraw:drawRect( -- 1133
		Rect(0, 0, ctx.uiW, barH), -- 1133
		Color(7, 9, 14, 248) -- 1133
	) -- 1133
	uiInkDraw:drawSegment( -- 1134
		Vec2(0, ctx.uiH - barH), -- 1134
		Vec2(ctx.uiW, ctx.uiH - barH), -- 1134
		0.9, -- 1134
		toColor(PALETTE.silkDim, 82) -- 1134
	) -- 1134
	uiInkDraw:drawSegment( -- 1135
		Vec2(0, barH), -- 1135
		Vec2(ctx.uiW, barH), -- 1135
		0.9, -- 1135
		toColor(PALETTE.silkDim, 82) -- 1135
	) -- 1135
	self:drawDialogueSubtitle( -- 1138
		uiDraw, -- 1138
		uiInkDraw, -- 1138
		uiArt, -- 1138
		ctx, -- 1138
		route, -- 1138
		s, -- 1138
		barH -- 1138
	) -- 1138
	return true -- 1140
end -- 1051
function TowerEndingsPlugin.prototype.drawAct1PorchAndDoor(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, route, s, ox, oy) -- 1145
	local t = self.seqElapsed -- 1156
	local isLowpoly = route == "child" -- 1157
	local openK = smoothstep(____exports.TOWER_ENDING_TIMINGS.doorOpenSec, 1.24, t) -- 1158
	local doorCx = ox + ____exports.TOWER_SHOT_LAYOUT.doorCenterX * s -- 1159
	local threshY = oy + ____exports.TOWER_SHOT_LAYOUT.thresholdY * s -- 1160
	local doorW = ____exports.TOWER_SHOT_LAYOUT.doorW * s -- 1161
	local doorH = ____exports.TOWER_SHOT_LAYOUT.doorH * s -- 1162
	local doorL = doorCx - doorW * 0.5 -- 1163
	local doorR = doorCx + doorW * 0.5 -- 1164
	local k1Pulse = math.exp(-((t - ____exports.TOWER_ENDING_TIMINGS.knock1Sec) / 0.055) ^ 2) -- 1167
	local k2Pulse = math.exp(-((t - ____exports.TOWER_ENDING_TIMINGS.knock2Sec) / 0.055) ^ 2) -- 1168
	local r1Pulse = math.exp(-((t - ____exports.TOWER_ENDING_TIMINGS.reply1Sec) / 0.06) ^ 2) -- 1169
	local r2Pulse = math.exp(-((t - ____exports.TOWER_ENDING_TIMINGS.reply2Sec) / 0.06) ^ 2) -- 1170
	local doorShakeX = (k1Pulse + k2Pulse) * 2.4 * s * math.sin(t * 95) + (r1Pulse + r2Pulse) * 1.4 * s * math.sin(t * 80) -- 1171
	if isLowpoly then -- 1174
		local light = lerpLightRig(TOWER_COLD_DAWN_LIGHT, TOWER_WEST_LAMP_LIGHT, openK * 0.62) -- 1176
		fillVGradRect( -- 1177
			uiDraw, -- 1178
			0, -- 1178
			0, -- 1178
			ctx.uiW, -- 1178
			ctx.uiH, -- 1178
			Color(12, 16, 26, 255), -- 1179
			Color(20, 28, 44, 255) -- 1180
		) -- 1180
		local wallCol = shadeSurface( -- 1183
			MING_MATERIALS.mingBrickDark.base, -- 1183
			vec3(0, 0, -1), -- 1183
			24, -- 1183
			1, -- 1183
			light, -- 1183
			MING_MATERIALS.mingBrickDark -- 1183
		) -- 1183
		local jambCol = shadeSurface( -- 1184
			MING_MATERIALS.mingBrick.base, -- 1184
			vec3(0.75, 0.15, -0.64), -- 1184
			10, -- 1184
			1, -- 1184
			light, -- 1184
			MING_MATERIALS.mingBrick -- 1184
		) -- 1184
		local jambRCol = shadeSurface( -- 1185
			MING_MATERIALS.mingBrick.base, -- 1185
			vec3(-0.75, 0.15, -0.64), -- 1185
			10, -- 1185
			1, -- 1185
			light, -- 1185
			MING_MATERIALS.mingBrick -- 1185
		) -- 1185
		local lintelCol = shadeSurface( -- 1186
			MING_MATERIALS.mingStoneStep.base, -- 1186
			vec3(0, -0.55, -0.83), -- 1186
			6, -- 1186
			1, -- 1186
			light, -- 1186
			MING_MATERIALS.mingStoneStep -- 1186
		) -- 1186
		local stepCol = shadeSurface( -- 1187
			MING_MATERIALS.mingStoneStep.base, -- 1187
			vec3(0, 0.92, -0.39), -- 1187
			0, -- 1187
			1, -- 1187
			light, -- 1187
			MING_MATERIALS.mingStoneStep -- 1187
		) -- 1187
		uiDraw:drawRect( -- 1189
			Rect(0, threshY, doorL - 26 * s, ctx.uiH - threshY), -- 1189
			toColor(wallCol) -- 1189
		) -- 1189
		uiDraw:drawRect( -- 1190
			Rect(doorR + 26 * s, threshY, ctx.uiW - (doorR + 26 * s), ctx.uiH - threshY), -- 1190
			toColor(wallCol) -- 1190
		) -- 1190
		uiDraw:drawPolygon( -- 1192
			{ -- 1192
				Vec2(doorL - 26 * s, threshY), -- 1193
				Vec2(doorL, threshY + 12 * s), -- 1194
				Vec2(doorL, threshY + doorH - 8 * s), -- 1195
				Vec2(doorL - 26 * s, threshY + doorH + 18 * s) -- 1196
			}, -- 1196
			toColor(jambCol), -- 1197
			1, -- 1197
			toColor(PALETTE.silkDim, 68) -- 1197
		) -- 1197
		uiDraw:drawPolygon( -- 1198
			{ -- 1198
				Vec2(doorR + 26 * s, threshY), -- 1199
				Vec2(doorR, threshY + 12 * s), -- 1200
				Vec2(doorR, threshY + doorH - 8 * s), -- 1201
				Vec2(doorR + 26 * s, threshY + doorH + 18 * s) -- 1202
			}, -- 1202
			toColor(jambRCol), -- 1203
			1, -- 1203
			toColor(PALETTE.silkDim, 68) -- 1203
		) -- 1203
		uiDraw:drawPolygon( -- 1205
			{ -- 1205
				Vec2(doorL - 44 * s, threshY + doorH + 18 * s), -- 1206
				Vec2(doorR + 44 * s, threshY + doorH + 18 * s), -- 1207
				Vec2(doorR + 58 * s, threshY + doorH + 92 * s), -- 1208
				Vec2(doorL - 58 * s, threshY + doorH + 92 * s) -- 1209
			}, -- 1209
			toColor(lintelCol), -- 1210
			1.1, -- 1210
			toColor(STONE_EDGE_FALLBACK, 130) -- 1210
		) -- 1210
		uiDraw:drawRect( -- 1212
			Rect(0, 0, ctx.uiW, threshY), -- 1212
			Color(16, 20, 30, 255) -- 1212
		) -- 1212
		uiDraw:drawPolygon( -- 1213
			{ -- 1213
				Vec2(doorL - 58 * s, threshY - 20 * s), -- 1214
				Vec2(doorR + 58 * s, threshY - 20 * s), -- 1215
				Vec2(doorR + 28 * s, threshY + 12 * s), -- 1216
				Vec2(doorL - 28 * s, threshY + 12 * s) -- 1217
			}, -- 1217
			toColor(stepCol), -- 1218
			1, -- 1218
			toColor(STONE_EDGE_FALLBACK, 150) -- 1218
		) -- 1218
		uiDraw:drawPolygon( -- 1220
			{ -- 1220
				Vec2(0, 0), -- 1221
				Vec2(142 * s, 0), -- 1222
				Vec2(114 * s, ctx.uiH), -- 1223
				Vec2(0, ctx.uiH) -- 1224
			}, -- 1224
			Color(10, 14, 22, 220) -- 1225
		) -- 1225
		uiDraw:drawPolygon( -- 1226
			{ -- 1226
				Vec2(ctx.uiW - 142 * s, 0), -- 1227
				Vec2(ctx.uiW, 0), -- 1228
				Vec2(ctx.uiW, ctx.uiH), -- 1229
				Vec2(ctx.uiW - 114 * s, ctx.uiH) -- 1230
			}, -- 1230
			Color(10, 14, 22, 220) -- 1231
		) -- 1231
	else -- 1231
		fillVGradRect( -- 1234
			uiDraw, -- 1235
			0, -- 1235
			0, -- 1235
			ctx.uiW, -- 1235
			ctx.uiH, -- 1235
			Color(18, 22, 32, 255), -- 1236
			Color(32, 38, 52, 255) -- 1237
		) -- 1237
		uiDraw:drawPolygon( -- 1240
			{ -- 1240
				Vec2(0, threshY), -- 1241
				Vec2(doorL, threshY), -- 1242
				Vec2(doorL, threshY + 188 * s), -- 1243
				Vec2(doorL * 0.55, threshY + 230 * s), -- 1244
				Vec2(doorL * 0.22, threshY + 172 * s), -- 1245
				Vec2(0, threshY + 196 * s) -- 1246
			}, -- 1246
			Color(26, 30, 40, 235) -- 1247
		) -- 1247
		uiDraw:drawPolygon( -- 1248
			{ -- 1248
				Vec2(doorR, threshY), -- 1249
				Vec2(ctx.uiW, threshY), -- 1250
				Vec2(ctx.uiW, threshY + 218 * s), -- 1251
				Vec2(doorR + (ctx.uiW - doorR) * 0.56, threshY + 248 * s), -- 1252
				Vec2(doorR, threshY + 178 * s) -- 1253
			}, -- 1253
			Color(26, 30, 40, 235) -- 1254
		) -- 1254
		uiDraw:drawRect( -- 1256
			Rect(0, threshY, doorL, ctx.uiH - threshY), -- 1256
			Color(54, 56, 62, 255), -- 1256
			1, -- 1256
			Color(88, 90, 96, 155) -- 1256
		) -- 1256
		uiDraw:drawRect( -- 1257
			Rect(doorR, threshY, ctx.uiW - doorR, ctx.uiH - threshY), -- 1257
			Color(54, 56, 62, 255), -- 1257
			1, -- 1257
			Color(88, 90, 96, 155) -- 1257
		) -- 1257
		uiDraw:drawRect( -- 1258
			Rect(doorL - 28 * s, threshY + doorH, doorW + 56 * s, 68 * s), -- 1258
			Color(72, 68, 62, 255), -- 1258
			1, -- 1258
			Color(124, 114, 100, 175) -- 1258
		) -- 1258
		local row = 0 -- 1259
		do -- 1259
			row = 0 -- 1260
			while row < 10 do -- 1260
				local by = threshY + row * 46 * s -- 1261
				uiDraw:drawSegment( -- 1262
					Vec2(0, by), -- 1262
					Vec2(doorL, by), -- 1262
					1, -- 1262
					Color(34, 36, 42, 175) -- 1262
				) -- 1262
				uiDraw:drawSegment( -- 1263
					Vec2(doorR, by), -- 1263
					Vec2(ctx.uiW, by), -- 1263
					1, -- 1263
					Color(34, 36, 42, 175) -- 1263
				) -- 1263
				local stag = row % 2 * 34 * s -- 1264
				local col = 0 -- 1265
				do -- 1265
					col = 0 -- 1266
					while col < 7 do -- 1266
						local lx = stag + col * 68 * s -- 1267
						if lx > 4 * s and lx < doorL - 4 * s then -- 1268
							uiDraw:drawSegment( -- 1269
								Vec2(lx, by), -- 1269
								Vec2(lx, by + 46 * s), -- 1269
								0.9, -- 1269
								Color(36, 38, 44, 130) -- 1269
							) -- 1269
						end -- 1269
						local rx = doorR + stag + col * 68 * s -- 1271
						if rx > doorR + 4 * s and rx < ctx.uiW - 4 * s then -- 1272
							uiDraw:drawSegment( -- 1273
								Vec2(rx, by), -- 1273
								Vec2(rx, by + 46 * s), -- 1273
								0.9, -- 1273
								Color(36, 38, 44, 130) -- 1273
							) -- 1273
						end -- 1273
						col = col + 1 -- 1266
					end -- 1266
				end -- 1266
				row = row + 1 -- 1260
			end -- 1260
		end -- 1260
		uiDraw:drawRect( -- 1278
			Rect(0, 0, ctx.uiW, threshY), -- 1278
			Color(28, 26, 28, 255) -- 1278
		) -- 1278
		uiDraw:drawRect( -- 1279
			Rect(doorL - 36 * s, threshY - 12 * s, doorW + 72 * s, 22 * s), -- 1279
			Color(96, 94, 92, 255), -- 1279
			1, -- 1279
			Color(156, 152, 144, 175) -- 1279
		) -- 1279
	end -- 1279
	uiArt:tryPlacePath( -- 1283
		"assets/art/tex_diorama_ming.clip|ming_brick", -- 1283
		"fe05_porch_wall_l", -- 1283
		doorL * 0.5, -- 1283
		threshY + (ctx.uiH - threshY) * 0.5, -- 1283
		math.max(12, doorL), -- 1283
		math.max(12, ctx.uiH - threshY), -- 1283
		{ -- 1283
			color = isLowpoly and Color(86, 98, 114, 255) or Color(118, 114, 110, 255), -- 1284
			opacity = 0.42, -- 1285
			smooth = true, -- 1286
			layer = 0 -- 1287
		} -- 1287
	) -- 1287
	uiArt:tryPlacePath( -- 1289
		"assets/art/tex_diorama_ming.clip|ming_brick", -- 1289
		"fe05_porch_wall_r", -- 1289
		doorR + (ctx.uiW - doorR) * 0.5, -- 1289
		threshY + (ctx.uiH - threshY) * 0.5, -- 1289
		math.max(12, ctx.uiW - doorR), -- 1289
		math.max(12, ctx.uiH - threshY), -- 1289
		{ -- 1289
			color = isLowpoly and Color(86, 98, 114, 255) or Color(118, 114, 110, 255), -- 1290
			opacity = 0.42, -- 1291
			smooth = true, -- 1292
			layer = 0 -- 1293
		} -- 1293
	) -- 1293
	local innerWarm = 0.22 + openK * 0.78 + (r1Pulse + r2Pulse) * 0.14 -- 1297
	fillVGradRect( -- 1298
		uiDraw, -- 1299
		doorL, -- 1299
		threshY + 8 * s, -- 1299
		doorW, -- 1299
		doorH - 8 * s, -- 1299
		Color( -- 1300
			46, -- 1300
			32, -- 1300
			20, -- 1300
			math.floor(255 * math.min(1, innerWarm + 0.15) + 0.5) -- 1300
		), -- 1300
		Color( -- 1301
			118, -- 1301
			82, -- 1301
			42, -- 1301
			math.floor(255 * math.min(1, innerWarm) + 0.5) -- 1301
		) -- 1301
	) -- 1301
	local leafW = math.max(26 * s, doorW * (1 - openK * 0.76)) -- 1305
	local leafX = doorL + doorShakeX * (1 - openK) -- 1306
	if not uiArt:tryPlacePath( -- 1307
		"assets/art/cutscene_story_parts.clip|tower_porch_door", -- 1308
		"fe05_porch_door_leaf", -- 1309
		leafX + leafW * 0.5, -- 1310
		threshY + 10 * s, -- 1311
		leafW, -- 1312
		doorH - 12 * s, -- 1313
		{ -- 1314
			anchorX = 0.5, -- 1315
			anchorY = 0, -- 1316
			color = isLowpoly and Color(204, 212, 224, 255) or Color(238, 228, 214, 255), -- 1317
			opacity = 0.98, -- 1318
			smooth = true, -- 1319
			layer = 1 -- 1320
		} -- 1320
	) then -- 1320
		local woodCol = isLowpoly and toColor(shadeSurface( -- 1323
			MING_MATERIALS.mingTimberDark.base, -- 1324
			vec3(-0.2, 0.25, -0.95), -- 1324
			4, -- 1324
			1, -- 1324
			TOWER_WEST_LAMP_LIGHT, -- 1324
			MING_MATERIALS.mingTimberDark -- 1324
		)) or Color(76, 54, 38, 255) -- 1325
		uiDraw:drawRect( -- 1326
			Rect(leafX, threshY + 12 * s, leafW, doorH - 14 * s), -- 1327
			woodCol, -- 1328
			1.4, -- 1329
			Color(138, 106, 74, 185) -- 1330
		) -- 1330
	end -- 1330
	local seamGlowA = math.floor(92 + openK * 145 + (r1Pulse + r2Pulse) * 48 + 0.5) -- 1335
	fillRadialGlow( -- 1336
		uiGlow, -- 1337
		doorCx + openK * 24 * s, -- 1337
		threshY + 14 * s, -- 1337
		(92 + openK * 120) * s, -- 1338
		(26 + openK * 58) * s, -- 1338
		Color( -- 1339
			246, -- 1339
			204, -- 1339
			134, -- 1339
			math.min(220, seamGlowA) -- 1339
		), -- 1339
		Color(220, 156, 72, 0), -- 1340
		18 -- 1341
	) -- 1341
	local kx = ox + ____exports.TOWER_SHOT_LAYOUT.knockHandX * s -- 1345
	local ky = oy + ____exports.TOWER_SHOT_LAYOUT.knockHandY * s -- 1346
	if k1Pulse > 0.08 or k2Pulse > 0.08 then -- 1347
		local amp = math.max(k1Pulse, k2Pulse) -- 1348
		local r = (18 + (1 - amp) * 34) * s -- 1349
		strokeEllipse( -- 1350
			uiInkDraw, -- 1350
			kx + 24 * s, -- 1350
			ky, -- 1350
			r, -- 1350
			r * 0.85, -- 1350
			1.8 * s, -- 1350
			toColor( -- 1350
				PALETTE.amberCore, -- 1350
				math.floor(210 * amp + 0.5) -- 1350
			), -- 1350
			24 -- 1350
		) -- 1350
	end -- 1350
	if r1Pulse > 0.08 or r2Pulse > 0.08 then -- 1352
		local amp = math.max(r1Pulse, r2Pulse) -- 1353
		local r = (24 + (1 - amp) * 42) * s -- 1354
		strokeEllipse( -- 1355
			uiInkDraw, -- 1355
			doorCx + 30 * s, -- 1355
			ky + 16 * s, -- 1355
			r, -- 1355
			r * 0.9, -- 1355
			1.6 * s, -- 1355
			toColor( -- 1355
				PALETTE.amber, -- 1355
				math.floor(185 * amp + 0.5) -- 1355
			), -- 1355
			24 -- 1355
		) -- 1355
	end -- 1355
	if openK > 0.05 then -- 1359
		local lanX = ox + ____exports.TOWER_SHOT_LAYOUT.doorLanternX * s + (1 - openK) * 42 * s -- 1360
		local lanY = oy + ____exports.TOWER_SHOT_LAYOUT.doorLanternY * s -- 1361
		uiInkDraw:drawPolygon( -- 1363
			{ -- 1363
				Vec2(lanX + 76 * s, lanY + 42 * s), -- 1364
				Vec2(lanX + 12 * s, lanY + 34 * s), -- 1365
				Vec2(lanX + 8 * s, lanY + 12 * s), -- 1366
				Vec2(lanX + 78 * s, lanY + 12 * s) -- 1367
			}, -- 1367
			Color( -- 1368
				54, -- 1368
				48, -- 1368
				44, -- 1368
				math.floor(240 * openK + 0.5) -- 1368
			), -- 1368
			1, -- 1368
			Color( -- 1368
				98, -- 1368
				86, -- 1368
				74, -- 1368
				math.floor(180 * openK + 0.5) -- 1368
			) -- 1368
		) -- 1368
		self:drawMingLantern( -- 1369
			uiInkDraw, -- 1369
			uiGlow, -- 1369
			lanX, -- 1369
			lanY - 14 * s, -- 1369
			1.08 * s, -- 1369
			openK, -- 1369
			1 -- 1369
		) -- 1369
		fillRadialGlow( -- 1371
			uiGlow, -- 1372
			kx + 12 * s, -- 1372
			ky - 14 * s, -- 1372
			148 * s, -- 1373
			128 * s, -- 1373
			Color( -- 1374
				246, -- 1374
				208, -- 1374
				142, -- 1374
				math.floor(98 * openK + 0.5) -- 1374
			), -- 1374
			Color(232, 174, 92, 0), -- 1375
			18 -- 1376
		) -- 1376
	end -- 1376
	local stepInX = openK * 44 * s -- 1381
	local xiaomanX = doorCx - 66 * s + stepInX -- 1382
	local xiaomanY = threshY - 2 * s -- 1383
	uiDraw:drawEllipse( -- 1385
		Vec2(xiaomanX, xiaomanY + 2 * s), -- 1385
		34 * s, -- 1385
		8 * s, -- 1385
		Color(4, 6, 12, 190) -- 1385
	) -- 1385
	local childSlot = (k1Pulse > 0.25 or k2Pulse > 0.25) and "child_knock" or (openK > 0.45 and "child_offer" or "child_idle") -- 1386
	uiArt:tryPlace( -- 1387
		childSlot, -- 1387
		"fe05_porch_child", -- 1387
		xiaomanX, -- 1387
		xiaomanY, -- 1387
		96 * s, -- 1387
		131 * s, -- 1387
		{facing = 1, opacity = 0.98, layer = 2} -- 1387
	) -- 1387
	if openK > 0.15 then -- 1391
		local wristX = xiaomanX + 22 * s -- 1392
		local wristY = xiaomanY + 76 * s -- 1393
		uiInkDraw:drawRect( -- 1394
			Rect(wristX - 7 * s, wristY - 5 * s, 14 * s, 11 * s), -- 1395
			Color( -- 1396
				142, -- 1396
				118, -- 1396
				84, -- 1396
				math.floor(245 * openK + 0.5) -- 1396
			), -- 1396
			1, -- 1397
			Color( -- 1398
				222, -- 1398
				192, -- 1398
				128, -- 1398
				math.floor(235 * openK + 0.5) -- 1398
			) -- 1398
		) -- 1398
		uiInkDraw:drawSegment( -- 1400
			Vec2(wristX - 8 * s, wristY), -- 1401
			Vec2(wristX + 8 * s, wristY + 2 * s), -- 1402
			2 * s, -- 1403
			toColor( -- 1404
				CUFF_PALETTE.childCord, -- 1404
				math.floor(240 * openK + 0.5) -- 1404
			) -- 1404
		) -- 1404
	end -- 1404
	if route == "soldier" then -- 1408
		local zhouX = xiaomanX - 72 * s -- 1410
		local zhouY = threshY - 2 * s -- 1411
		uiDraw:drawEllipse( -- 1412
			Vec2(zhouX, zhouY + 2 * s), -- 1412
			42 * s, -- 1412
			9 * s, -- 1412
			Color(4, 6, 12, 190) -- 1412
		) -- 1412
		uiArt:tryPlace( -- 1413
			"soldier_idle", -- 1413
			"fe05_porch_soldier", -- 1413
			zhouX, -- 1413
			zhouY, -- 1413
			146 * s, -- 1413
			206 * s, -- 1413
			{facing = 1, opacity = 0.98, layer = 2} -- 1413
		) -- 1413
		local handMidX = (zhouX + xiaomanX) * 0.5 + 4 * s -- 1417
		local handMidY = threshY + 66 * s -- 1418
		uiInkDraw:drawSegment( -- 1419
			Vec2(zhouX + 20 * s, threshY + 106 * s), -- 1420
			Vec2(handMidX - 2 * s, handMidY), -- 1421
			6.2 * s, -- 1422
			toColor(CUFF_PALETTE.indigoBase, 245) -- 1423
		) -- 1423
		uiInkDraw:drawSegment( -- 1425
			Vec2(handMidX - 9 * s, handMidY + 9 * s), -- 1426
			Vec2(handMidX - 3 * s, handMidY + 13 * s), -- 1427
			1.9 * s, -- 1428
			toColor(CUFF_PALETTE.stitchThread, 240) -- 1429
		) -- 1429
		uiInkDraw:drawSegment( -- 1431
			Vec2(xiaomanX - 14 * s, threshY + 78 * s), -- 1432
			Vec2(handMidX + 2 * s, handMidY), -- 1433
			4.8 * s, -- 1434
			toColor(CUFF_PALETTE.childSleeve, 245) -- 1435
		) -- 1435
		uiInkDraw:drawDot( -- 1437
			Vec2(handMidX, handMidY), -- 1437
			4.8 * s, -- 1437
			toColor(CUFF_PALETTE.skinLight, 245) -- 1437
		) -- 1437
	end -- 1437
end -- 1145
function TowerEndingsPlugin.prototype.drawAct2And3Guardroom(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, route, lampProg, s, ox, oy) -- 1443
	local t = self.seqElapsed -- 1455
	local isLowpoly = route == "child" -- 1456
	local deskY = oy + ____exports.TOWER_SHOT_LAYOUT.deskTopY * s -- 1457
	local ____isLowpoly_13 -- 1460
	if isLowpoly then -- 1460
		____isLowpoly_13 = self:drawF03LowpolyRoomAndWindow( -- 1461
			uiDraw, -- 1461
			uiArt, -- 1461
			uiGlow, -- 1461
			ctx, -- 1461
			lampProg, -- 1461
			s, -- 1461
			ox, -- 1461
			oy -- 1461
		) -- 1461
	else -- 1461
		____isLowpoly_13 = self:drawM03PixelRoomAndWindow( -- 1462
			uiDraw, -- 1462
			uiArt, -- 1462
			uiGlow, -- 1462
			ctx, -- 1462
			s, -- 1462
			ox, -- 1462
			oy -- 1462
		) -- 1462
	end -- 1462
	local paintedRoomOk = ____isLowpoly_13 -- 1460
	if not paintedRoomOk then -- 1465
		local deskTopCol = isLowpoly and toColor(shadeSurface( -- 1466
			MING_MATERIALS.mingTimber.base, -- 1468
			vec3(-0.25, 0.9, -0.35), -- 1469
			0, -- 1470
			1, -- 1471
			lerpLightRig(TOWER_COLD_DAWN_LIGHT, TOWER_WEST_LAMP_LIGHT, lampProg), -- 1472
			MING_MATERIALS.mingTimber -- 1473
		)) or Color(86, 60, 42, 255) -- 1475
		local deskFrontCol = isLowpoly and toColor(shadeSurface( -- 1476
			MING_MATERIALS.mingTimberDark.base, -- 1478
			vec3(0, 0.1, -0.99), -- 1479
			-4, -- 1480
			1, -- 1481
			lerpLightRig(TOWER_COLD_DAWN_LIGHT, TOWER_WEST_LAMP_LIGHT, lampProg), -- 1482
			MING_MATERIALS.mingTimberDark -- 1483
		)) or Color(52, 36, 26, 255) -- 1485
		uiDraw:drawPolygon( -- 1486
			{ -- 1486
				Vec2(0, deskY - 120 * s), -- 1487
				Vec2(ctx.uiW, deskY - 120 * s), -- 1488
				Vec2(ctx.uiW, deskY + 42 * s), -- 1489
				Vec2(0, deskY + 42 * s) -- 1490
			}, -- 1490
			deskTopCol -- 1491
		) -- 1491
		uiDraw:drawRect( -- 1492
			Rect(0, 0, ctx.uiW, deskY - 118 * s), -- 1492
			deskFrontCol -- 1492
		) -- 1492
		local inkX = ox + ____exports.TOWER_SHOT_LAYOUT.inkstoneX * s -- 1493
		local inkY = oy + ____exports.TOWER_SHOT_LAYOUT.inkstoneY * s -- 1494
		uiDraw:drawPolygon( -- 1495
			{ -- 1495
				Vec2(inkX - 38 * s, inkY - 18 * s), -- 1496
				Vec2(inkX + 38 * s, inkY - 18 * s), -- 1497
				Vec2(inkX + 32 * s, inkY + 18 * s), -- 1498
				Vec2(inkX - 32 * s, inkY + 18 * s) -- 1499
			}, -- 1499
			Color(38, 44, 52, 255), -- 1500
			1.2, -- 1500
			Color(96, 106, 118, 185) -- 1500
		) -- 1500
	end -- 1500
	local lx = isLowpoly and ox + lerp(____exports.TOWER_SHOT_LAYOUT.lampDeskX, ____exports.TOWER_SHOT_LAYOUT.lampWindowX, lampProg) * s or ox + ____exports.TOWER_SHOT_LAYOUT.lampDeskX * s -- 1504
	local ly = isLowpoly and oy + (lerp(____exports.TOWER_SHOT_LAYOUT.lampDeskY, ____exports.TOWER_SHOT_LAYOUT.lampWindowY, lampProg) + math.sin(math.pi * lampProg) * 34) * s or oy + ____exports.TOWER_SHOT_LAYOUT.lampDeskY * s -- 1507
	local lampWarmth = isLowpoly and 0.45 + 0.55 * lampProg or 0.92 -- 1510
	if not paintedRoomOk then -- 1511
		self:drawMingLantern( -- 1512
			uiInkDraw, -- 1512
			uiGlow, -- 1512
			lx, -- 1512
			ly, -- 1512
			1.02 * s, -- 1512
			1, -- 1512
			lampWarmth -- 1512
		) -- 1512
	elseif isLowpoly then -- 1513
		local moveVis = lampProg < 0.92 and 1 - smoothstep(0.75, 0.96, lampProg) or 0 -- 1515
		if moveVis > 0.03 then -- 1516
			self:drawMingLantern( -- 1517
				uiInkDraw, -- 1517
				uiGlow, -- 1517
				lx, -- 1517
				ly, -- 1517
				0.92 * s, -- 1517
				moveVis * 0.92, -- 1517
				lampWarmth -- 1517
			) -- 1517
		end -- 1517
		local flicker = 0.92 + 0.08 * math.sin(self.animTime * 7.2) -- 1519
		fillRadialGlow( -- 1520
			uiGlow, -- 1521
			lx, -- 1522
			ly + 4 * s, -- 1523
			118 * s * flicker * (0.65 + 0.45 * lampProg), -- 1524
			118 * s * flicker * (0.65 + 0.45 * lampProg), -- 1525
			Color( -- 1526
				250, -- 1526
				208, -- 1526
				132, -- 1526
				math.floor((78 + 56 * lampProg) * flicker + 0.5) -- 1526
			), -- 1526
			Color(228, 162, 74, 0), -- 1527
			16 -- 1528
		) -- 1528
	else -- 1528
		local flicker = 0.92 + 0.08 * math.sin(self.animTime * 6.8) -- 1532
		fillRadialGlow( -- 1533
			uiGlow, -- 1534
			ox + 266 * s, -- 1535
			oy + 272 * s, -- 1536
			148 * s * flicker, -- 1537
			138 * s * flicker, -- 1538
			Color( -- 1539
				252, -- 1539
				212, -- 1539
				138, -- 1539
				math.floor(88 * flicker + 0.5) -- 1539
			), -- 1539
			Color(232, 168, 76, 0), -- 1540
			16 -- 1541
		) -- 1541
	end -- 1541
	if isLowpoly and lampProg > 0.04 then -- 1546
		local beamA = math.floor(62 * lampProg + 0.5) -- 1547
		fillGradQuad( -- 1548
			uiGlow, -- 1549
			lx + 10 * s, -- 1550
			ly + 30 * s, -- 1550
			Color(248, 206, 134, beamA), -- 1550
			lx + 10 * s, -- 1551
			ly - 32 * s, -- 1551
			Color( -- 1551
				248, -- 1551
				206, -- 1551
				134, -- 1551
				math.floor(beamA * 0.72 + 0.5) -- 1551
			), -- 1551
			ox + (____exports.TOWER_SHOT_LAYOUT.bookX + ____exports.TOWER_SHOT_LAYOUT.bookW * 0.92) * s, -- 1552
			oy + (____exports.TOWER_SHOT_LAYOUT.row2Y - 58) * s, -- 1552
			Color(242, 198, 124, 0), -- 1552
			ox + (____exports.TOWER_SHOT_LAYOUT.bookX + ____exports.TOWER_SHOT_LAYOUT.bookW * 0.85) * s, -- 1553
			oy + (____exports.TOWER_SHOT_LAYOUT.row1Y + 48) * s, -- 1553
			Color(242, 198, 124, 0) -- 1553
		) -- 1553
	end -- 1553
	local bookReveal = smoothstep(____exports.TOWER_ENDING_TIMINGS.indoorCutSec, 1.85, t) -- 1558
	if bookReveal > 0.02 then -- 1559
		self:drawRegisterBook( -- 1560
			uiDraw, -- 1560
			uiInkDraw, -- 1560
			uiArt, -- 1560
			uiGlow, -- 1560
			ctx, -- 1560
			route, -- 1560
			bookReveal, -- 1560
			lampProg, -- 1560
			s, -- 1560
			ox, -- 1560
			oy -- 1560
		) -- 1560
	end -- 1560
	self:drawDeskPropsAndBowl( -- 1564
		uiDraw, -- 1564
		uiInkDraw, -- 1564
		uiArt, -- 1564
		uiGlow, -- 1564
		ctx, -- 1564
		route, -- 1564
		s, -- 1564
		ox, -- 1564
		oy -- 1564
	) -- 1564
end -- 1443
function TowerEndingsPlugin.prototype.drawF03LowpolyRoomAndWindow(self, uiDraw, uiArt, uiGlow, ctx, lampProg, s, ox, oy) -- 1567
	local scaleCover = math.max(ctx.uiW / 960, ctx.uiH / 540) -- 1577
	local imgW = 960 * scaleCover -- 1578
	local imgH = 540 * scaleCover -- 1579
	local placedCold = uiArt:tryPlacePath( -- 1580
		"assets/art/cg_tower_desk_cold.png", -- 1581
		"fe05_f03_bg_cold", -- 1582
		ctx.uiW * 0.5, -- 1583
		ctx.uiH * 0.5, -- 1584
		imgW, -- 1585
		imgH, -- 1586
		{ -- 1587
			anchorX = 0.5, -- 1588
			anchorY = 0.5, -- 1589
			color = Color( -- 1590
				math.floor(212 + 43 * lampProg + 0.5), -- 1591
				math.floor(220 + 22 * lampProg + 0.5), -- 1592
				math.floor(238 - 36 * lampProg + 0.5), -- 1593
				255 -- 1594
			), -- 1594
			opacity = 1, -- 1596
			smooth = true, -- 1597
			layer = -8 -- 1598
		} -- 1598
	) -- 1598
	if placedCold then -- 1601
		if lampProg > 0.02 then -- 1603
			local wx = ox + ____exports.TOWER_SHOT_LAYOUT.westWindowX * s -- 1604
			local wy = oy + ____exports.TOWER_SHOT_LAYOUT.westWindowY * s -- 1605
			local ww = ____exports.TOWER_SHOT_LAYOUT.westWindowW * s -- 1606
			fillRadialGlow( -- 1607
				uiGlow, -- 1608
				wx + ww * 0.58, -- 1608
				wy + 22 * s, -- 1608
				580 * s, -- 1609
				420 * s, -- 1609
				Color( -- 1610
					248, -- 1610
					198, -- 1610
					122, -- 1610
					math.floor(92 * lampProg + 0.5) -- 1610
				), -- 1610
				Color(216, 152, 68, 0), -- 1611
				20 -- 1612
			) -- 1612
		end -- 1612
		return true -- 1615
	end -- 1615
	local light = lerpLightRig(TOWER_COLD_DAWN_LIGHT, TOWER_WEST_LAMP_LIGHT, lampProg) -- 1619
	local wallTop = lerpRGBA( -- 1620
		rgba(18, 24, 38, 255), -- 1620
		rgba(46, 36, 28, 255), -- 1620
		lampProg -- 1620
	) -- 1620
	local wallBot = lerpRGBA( -- 1621
		rgba(12, 16, 26, 255), -- 1621
		rgba(28, 22, 20, 255), -- 1621
		lampProg -- 1621
	) -- 1621
	fillVGradRect( -- 1622
		uiDraw, -- 1622
		0, -- 1622
		0, -- 1622
		ctx.uiW, -- 1622
		ctx.uiH, -- 1622
		toColor(wallBot), -- 1622
		toColor(wallTop) -- 1622
	) -- 1622
	local wx = ox + ____exports.TOWER_SHOT_LAYOUT.westWindowX * s -- 1623
	local wy = oy + ____exports.TOWER_SHOT_LAYOUT.westWindowY * s -- 1624
	local ww = ____exports.TOWER_SHOT_LAYOUT.westWindowW * s -- 1625
	local wh = ____exports.TOWER_SHOT_LAYOUT.westWindowH * s -- 1626
	fillVGradRect( -- 1627
		uiDraw, -- 1627
		wx, -- 1627
		wy, -- 1627
		ww, -- 1627
		wh, -- 1627
		Color(34, 44, 62, 255), -- 1627
		Color(16, 24, 40, 255) -- 1627
	) -- 1627
	local sillCol = shadeSurface( -- 1628
		MING_MATERIALS.mingStoneStep.base, -- 1628
		vec3(0, 0.94, -0.34), -- 1628
		6, -- 1628
		1, -- 1628
		light, -- 1628
		MING_MATERIALS.mingStoneStep -- 1628
	) -- 1628
	uiDraw:drawRect( -- 1629
		Rect(wx - 12 * s, wy - 14 * s, ww + 24 * s, 18 * s), -- 1629
		toColor(sillCol) -- 1629
	) -- 1629
	return false -- 1630
end -- 1567
function TowerEndingsPlugin.prototype.drawM03PixelRoomAndWindow(self, uiDraw, uiArt, uiGlow, ctx, s, ox, oy) -- 1633
	local scaleCover = math.max(ctx.uiW / 960, ctx.uiH / 540) -- 1642
	local imgW = 960 * scaleCover -- 1643
	local imgH = 540 * scaleCover -- 1644
	local placedWarm = uiArt:tryPlacePath( -- 1645
		"assets/art/cg_tower_desk_warm.png", -- 1646
		"fe05_m03_bg_warm", -- 1647
		ctx.uiW * 0.5, -- 1648
		ctx.uiH * 0.5, -- 1649
		imgW, -- 1650
		imgH, -- 1651
		{ -- 1652
			anchorX = 0.5, -- 1653
			anchorY = 0.5, -- 1654
			opacity = 1, -- 1655
			smooth = true, -- 1656
			layer = -8 -- 1657
		} -- 1657
	) -- 1657
	if placedWarm then -- 1660
		fillRadialGlow( -- 1661
			uiGlow, -- 1662
			ox + 260 * s, -- 1662
			oy + 416 * s, -- 1662
			520 * s, -- 1663
			360 * s, -- 1663
			Color(246, 202, 134, 62), -- 1664
			Color(220, 158, 76, 0), -- 1665
			20 -- 1666
		) -- 1666
		return true -- 1668
	end -- 1668
	fillVGradRect( -- 1671
		uiDraw, -- 1672
		0, -- 1672
		0, -- 1672
		ctx.uiW, -- 1672
		ctx.uiH, -- 1672
		Color(26, 21, 20, 255), -- 1673
		Color(46, 36, 30, 255) -- 1674
	) -- 1674
	local groupX = ox + 210 * s -- 1676
	local groupY = oy + 300 * s -- 1677
	uiArt:tryPlace( -- 1678
		"soldier_idle", -- 1678
		"fe05_m03_room_soldier", -- 1678
		groupX - 38 * s, -- 1678
		groupY, -- 1678
		118 * s, -- 1678
		166 * s, -- 1678
		{facing = 1, opacity = 0.9, layer = 1} -- 1678
	) -- 1678
	uiArt:tryPlace( -- 1681
		"child_idle", -- 1681
		"fe05_m03_room_child", -- 1681
		groupX + 42 * s, -- 1681
		groupY, -- 1681
		78 * s, -- 1681
		106 * s, -- 1681
		{facing = 1, opacity = 0.92, layer = 1} -- 1681
	) -- 1681
	return false -- 1684
end -- 1633
function TowerEndingsPlugin.prototype.drawRegisterBook(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, route, reveal, lampProg, s, ox, oy) -- 1687
	local t = self.seqElapsed -- 1700
	local bx = ox + ____exports.TOWER_SHOT_LAYOUT.bookX * s -- 1701
	local by = oy + ____exports.TOWER_SHOT_LAYOUT.bookY * s -- 1702
	local bw = ____exports.TOWER_SHOT_LAYOUT.bookW * s -- 1703
	local bh = ____exports.TOWER_SHOT_LAYOUT.bookH * s -- 1704
	local midX = bx + bw * 0.5 -- 1705
	local midY = by + bh * 0.5 -- 1706
	uiDraw:drawRect( -- 1709
		Rect(bx - 6 * s, by - 8 * s, bw + 14 * s, bh + 10 * s), -- 1709
		Color( -- 1709
			10, -- 1709
			11, -- 1709
			16, -- 1709
			math.floor(108 * reveal + 0.5) -- 1709
		) -- 1709
	) -- 1709
	uiDraw:drawRect( -- 1710
		Rect(bx - 12 * s, by + 12 * s, 15 * s, bh - 24 * s), -- 1710
		Color( -- 1710
			32, -- 1710
			46, -- 1710
			62, -- 1710
			math.floor(235 * reveal + 0.5) -- 1710
		), -- 1710
		1, -- 1710
		Color( -- 1710
			86, -- 1710
			104, -- 1710
			124, -- 1710
			math.floor(165 * reveal + 0.5) -- 1710
		) -- 1710
	) -- 1710
	if not uiArt:tryPlace( -- 1713
		"ink_song_paper", -- 1713
		"fe05_registry_paper", -- 1713
		midX, -- 1713
		midY, -- 1713
		bw, -- 1713
		bh, -- 1713
		{opacity = 0.98 * reveal, layer = 1} -- 1713
	) then -- 1713
		uiDraw:drawRect( -- 1714
			Rect(bx, by, bw, bh), -- 1715
			toColor( -- 1716
				PALETTE.xuanPaper, -- 1716
				math.floor(248 * reveal + 0.5) -- 1716
			), -- 1716
			1, -- 1717
			toColor( -- 1718
				PALETTE.silkDim, -- 1718
				math.floor(180 * reveal + 0.5) -- 1718
			) -- 1718
		) -- 1718
	end -- 1718
	local paperWarm = route == "child" and 0.18 + 0.82 * lampProg or 0.72 -- 1723
	fillRadialGlow( -- 1724
		uiGlow, -- 1725
		bx + bw * 0.34, -- 1725
		by + bh * 0.48, -- 1725
		bw * 0.58, -- 1726
		bh * 0.52, -- 1726
		Color( -- 1727
			246, -- 1727
			214, -- 1727
			156, -- 1727
			math.floor(44 * paperWarm * reveal + 0.5) -- 1727
		), -- 1727
		Color(238, 198, 128, 0), -- 1728
		16 -- 1729
	) -- 1729
	local padX = 44 * s -- 1733
	local padY = 32 * s -- 1734
	local inX = bx + padX -- 1735
	local inY = by + padY -- 1736
	local inW = bw - padX * 2 -- 1737
	local inH = bh - padY * 2 -- 1738
	local redSilk = toColor( -- 1739
		PALETTE.rouge, -- 1739
		math.floor(132 * reveal + 0.5) -- 1739
	) -- 1739
	local redFaint = toColor( -- 1740
		PALETTE.rouge, -- 1740
		math.floor(70 * reveal + 0.5) -- 1740
	) -- 1740
	uiInkDraw:drawRect( -- 1741
		Rect(inX, inY, inW, inH), -- 1741
		Color(0, 0, 0, 0), -- 1741
		1, -- 1741
		redSilk -- 1741
	) -- 1741
	uiInkDraw:drawRect( -- 1742
		Rect(inX + 4 * s, inY + 4 * s, inW - 8 * s, inH - 8 * s), -- 1742
		Color(0, 0, 0, 0), -- 1742
		0.6, -- 1742
		redFaint -- 1742
	) -- 1742
	local headY = inY + inH - 28 * s -- 1745
	ctx.texts:put( -- 1746
		"md", -- 1746
		"北塔值夜收籍 · 末页", -- 1746
		inX + 18 * s, -- 1746
		headY, -- 1746
		toColor(PALETTE.xuanInk), -- 1746
		0, -- 1746
		0.5, -- 1746
		"Left", -- 1746
		2.2, -- 1746
		0.96 * reveal, -- 1746
		0 -- 1746
	) -- 1746
	ctx.texts:put( -- 1747
		"xs", -- 1747
		"宁村北塔", -- 1747
		inX + inW - 18 * s, -- 1747
		headY, -- 1747
		toColor(PALETTE.xuanInkSub), -- 1747
		1, -- 1747
		0.5, -- 1747
		"Right", -- 1747
		1.8, -- 1747
		0.8 * reveal, -- 1747
		0 -- 1747
	) -- 1747
	uiInkDraw:drawSegment( -- 1748
		Vec2(inX + 14 * s, headY - 22 * s), -- 1748
		Vec2(inX + inW - 14 * s, headY - 22 * s), -- 1748
		0.9, -- 1748
		redSilk -- 1748
	) -- 1748
	local row1Y = oy + ____exports.TOWER_SHOT_LAYOUT.row1Y * s -- 1751
	local row1SubY = oy + ____exports.TOWER_SHOT_LAYOUT.row1SubY * s -- 1752
	local r1Prog = smoothstep(____exports.TOWER_ENDING_TIMINGS.row1StartSec, ____exports.TOWER_ENDING_TIMINGS.row1EndSec, t) -- 1753
	ctx.texts:put( -- 1754
		"sm", -- 1754
		"肆拾壹", -- 1754
		inX + 18 * s, -- 1754
		row1Y, -- 1754
		toColor(PALETTE.rouge), -- 1754
		0, -- 1754
		0.5, -- 1754
		"Left", -- 1754
		1, -- 1754
		0.94 * reveal, -- 1754
		0 -- 1754
	) -- 1754
	if r1Prog > 0.02 then -- 1755
		ctx.texts:put( -- 1756
			"md", -- 1756
			joinPrefixTokens(ROW1_TOKENS, r1Prog), -- 1756
			inX + 96 * s, -- 1756
			row1Y, -- 1756
			toColor(PALETTE.xuanInk), -- 1756
			0, -- 1756
			0.5, -- 1756
			"Left", -- 1756
			1.6, -- 1756
			0.96 * math.min(1, r1Prog * 1.4), -- 1756
			0 -- 1756
		) -- 1756
	end -- 1756
	if r1Prog > 0.65 then -- 1758
		local subA = smoothstep(0.65, 1, r1Prog) * reveal -- 1759
		local subText = route == "child" and "怀宁村所铜腰牌、手书一纸；守城戍卒周戍所托。" or "与守城戍卒同行抵塔，安然入室。" -- 1760
		ctx.texts:put( -- 1763
			"xs", -- 1763
			subText, -- 1763
			inX + 96 * s, -- 1763
			row1SubY, -- 1763
			toColor(PALETTE.xuanInkSub), -- 1763
			0, -- 1763
			0.5, -- 1763
			"Left", -- 1763
			0.6, -- 1763
			0.88 * subA, -- 1763
			0 -- 1763
		) -- 1763
	end -- 1763
	uiInkDraw:drawSegment( -- 1765
		Vec2(inX + 16 * s, row1SubY - 24 * s), -- 1765
		Vec2(inX + inW - 16 * s, row1SubY - 24 * s), -- 1765
		0.7, -- 1765
		redFaint -- 1765
	) -- 1765
	local row2Y = oy + ____exports.TOWER_SHOT_LAYOUT.row2Y * s -- 1768
	local row2SubY = oy + ____exports.TOWER_SHOT_LAYOUT.row2SubY * s -- 1769
	ctx.texts:put( -- 1770
		"sm", -- 1770
		"肆拾贰", -- 1770
		inX + 18 * s, -- 1770
		row2Y, -- 1770
		toColor(PALETTE.rouge), -- 1770
		0, -- 1770
		0.5, -- 1770
		"Left", -- 1770
		1, -- 1770
		0.94 * reveal, -- 1770
		0 -- 1770
	) -- 1770
	if route == "child" then -- 1772
		local lineA = math.floor((105 + 55 * lampProg) * reveal + 0.5) -- 1774
		uiInkDraw:drawSegment( -- 1775
			Vec2(inX + 96 * s, row2Y - 9 * s), -- 1776
			Vec2(inX + inW - 26 * s, row2Y - 9 * s), -- 1777
			1, -- 1778
			toColor(PALETTE.xuanInkSub, lineA) -- 1779
		) -- 1779
	else -- 1779
		local r2Prog = smoothstep(4.6, 5.55, t) -- 1783
		if r2Prog <= 0.02 then -- 1784
			uiInkDraw:drawSegment( -- 1785
				Vec2(inX + 96 * s, row2Y - 9 * s), -- 1786
				Vec2(inX + inW - 26 * s, row2Y - 9 * s), -- 1787
				0.9, -- 1788
				toColor( -- 1789
					PALETTE.xuanInkSub, -- 1789
					math.floor(105 * reveal + 0.5) -- 1789
				) -- 1789
			) -- 1789
		else -- 1789
			ctx.texts:put( -- 1792
				"md", -- 1792
				joinPrefixTokens(ROW2_SOLDIER_TOKENS, r2Prog), -- 1792
				inX + 96 * s, -- 1792
				row2Y, -- 1792
				toColor(PALETTE.xuanInk), -- 1792
				0, -- 1792
				0.5, -- 1792
				"Left", -- 1792
				1.6, -- 1792
				0.96 * math.min(1, r2Prog * 1.4), -- 1792
				0 -- 1792
			) -- 1792
			if r2Prog > 0.65 then -- 1793
				local subA = smoothstep(0.65, 1, r2Prog) * reveal -- 1794
				ctx.texts:put( -- 1795
					"xs", -- 1795
					"守城戍卒亲口报出姓名，两人俱安。", -- 1795
					inX + 96 * s, -- 1795
					row2SubY, -- 1795
					toColor(PALETTE.xuanInkSub), -- 1795
					0, -- 1795
					0.5, -- 1795
					"Left", -- 1795
					0.6, -- 1795
					0.88 * subA, -- 1795
					0 -- 1795
				) -- 1795
			end -- 1795
		end -- 1795
	end -- 1795
	uiInkDraw:drawSegment( -- 1799
		Vec2(inX + 16 * s, row2SubY - 24 * s), -- 1799
		Vec2(inX + inW - 16 * s, row2SubY - 24 * s), -- 1799
		0.7, -- 1799
		redFaint -- 1799
	) -- 1799
	local colophonA = smoothstep(6.7, 7.6, t) * reveal -- 1802
	if colophonA > 0.02 then -- 1803
		local signY = inY + 34 * s -- 1804
		ctx.texts:put( -- 1805
			"banner", -- 1805
			"向西守望", -- 1805
			midX - 24 * s, -- 1805
			signY, -- 1805
			toColor(PALETTE.xuanInk), -- 1805
			0.5, -- 1805
			0.5, -- 1805
			"Center", -- 1805
			6, -- 1805
			0.88 * colophonA, -- 1805
			0 -- 1805
		) -- 1805
	end -- 1805
	self:drawGuardBrushHand( -- 1809
		uiInkDraw, -- 1809
		uiArt, -- 1809
		route, -- 1809
		s, -- 1809
		ox, -- 1809
		oy -- 1809
	) -- 1809
end -- 1687
function TowerEndingsPlugin.prototype.drawGuardBrushHand(self, uiInkDraw, uiArt, route, s, ox, oy) -- 1812
	local t = self.seqElapsed -- 1820
	local hoverX = ox + ____exports.TOWER_SHOT_LAYOUT.brushHoverTipX * s -- 1821
	local hoverY = oy + ____exports.TOWER_SHOT_LAYOUT.brushHoverTipY * s -- 1822
	local row1X0 = hoverX -- 1823
	local row1X1 = hoverX + 142 * s -- 1824
	local row1Y = oy + ____exports.TOWER_SHOT_LAYOUT.row1Y * s -- 1825
	local tipX = hoverX -- 1827
	local tipY = hoverY -- 1828
	local alpha = 0 -- 1829
	local lifted = 0 -- 1830
	if t >= 2 and t < ____exports.TOWER_ENDING_TIMINGS.row1EndSec then -- 1832
		local k = smoothstep(____exports.TOWER_ENDING_TIMINGS.row1StartSec, ____exports.TOWER_ENDING_TIMINGS.row1EndSec, t) -- 1834
		tipX = lerp(row1X0, row1X1, k) -- 1835
		tipY = row1Y + math.sin(k * math.pi * 6) * 3.5 * s -- 1836
		alpha = smoothstep(2, 2.2, t) -- 1837
		lifted = (1 - smoothstep(2.12, 2.22, t)) * 12 * s -- 1838
	elseif t >= ____exports.TOWER_ENDING_TIMINGS.row1EndSec and t < ____exports.TOWER_ENDING_TIMINGS.pivotEndSec then -- 1839
		local moveK = smoothstep(____exports.TOWER_ENDING_TIMINGS.row1EndSec, 3.6, t) -- 1841
		tipX = lerp(row1X1, hoverX, moveK) -- 1842
		tipY = lerp(row1Y, hoverY, moveK) -- 1843
		alpha = 1 -- 1844
		lifted = 9 * s + math.sin(self.animTime * 2.4) * 1.2 * s -- 1845
	elseif route == "child" and t >= ____exports.TOWER_ENDING_TIMINGS.pivotEndSec and t < 4.95 then -- 1846
		local outK = smoothstep(____exports.TOWER_ENDING_TIMINGS.pivotEndSec, 4.95, t) -- 1848
		tipX = hoverX + outK * 140 * s -- 1849
		tipY = hoverY + outK * 46 * s -- 1850
		lifted = (9 + outK * 28) * s -- 1851
		alpha = 1 - outK -- 1852
	elseif route == "soldier" and t >= ____exports.TOWER_ENDING_TIMINGS.pivotEndSec and t < 6.05 then -- 1853
		if t < 4.6 then -- 1855
			local dipK = smoothstep(____exports.TOWER_ENDING_TIMINGS.pivotEndSec, 4.6, t) -- 1856
			tipX = hoverX -- 1857
			tipY = hoverY -- 1858
			lifted = lerp(9 * s, 0, dipK) -- 1859
			alpha = 1 -- 1860
		elseif t < 5.55 then -- 1861
			local wK = smoothstep(4.6, 5.55, t) -- 1862
			tipX = lerp(hoverX, hoverX + 216 * s, wK) -- 1863
			tipY = hoverY - 2 * s + math.sin(wK * math.pi * 8) * 3.2 * s -- 1864
			lifted = 0 -- 1865
			alpha = 1 -- 1866
		else -- 1866
			local outK = smoothstep(5.55, 6.05, t) -- 1868
			tipX = hoverX + 216 * s + outK * 115 * s -- 1869
			tipY = hoverY + outK * 52 * s -- 1870
			lifted = outK * 24 * s -- 1871
			alpha = 1 - outK -- 1872
		end -- 1872
	end -- 1872
	if alpha <= 0.02 then -- 1876
		return -- 1877
	end -- 1877
	local a = math.floor(255 * clamp01(alpha) + 0.5) -- 1880
	local bx = tipX -- 1881
	local by = tipY + lifted -- 1882
	uiInkDraw:drawEllipse( -- 1884
		Vec2(tipX + 4 * s, tipY - 3 * s), -- 1884
		(5 + lifted * 0.22) * s, -- 1884
		2.8 * s, -- 1884
		Color( -- 1884
			20, -- 1884
			18, -- 1884
			16, -- 1884
			math.floor(78 * alpha + 0.5) -- 1884
		) -- 1884
	) -- 1884
	if uiArt:tryPlacePath( -- 1886
		"assets/art/cutscene_story_parts.clip|guard_brush_hand", -- 1887
		"fe05_guard_brush_hand", -- 1888
		bx, -- 1889
		by, -- 1890
		344 * s, -- 1891
		268 * s, -- 1892
		{ -- 1893
			anchorX = 0.03, -- 1894
			anchorY = 0.03, -- 1895
			opacity = clamp01(alpha), -- 1896
			smooth = true, -- 1897
			layer = 6 -- 1898
		} -- 1898
	) then -- 1898
		return -- 1901
	end -- 1901
	uiInkDraw:drawPolygon( -- 1904
		{ -- 1904
			Vec2(bx, by), -- 1905
			Vec2(bx + 15 * s, by - 4 * s), -- 1906
			Vec2(bx + 10 * s, by + 8 * s) -- 1907
		}, -- 1907
		Color(22, 22, 26, a) -- 1908
	) -- 1908
	uiInkDraw:drawSegment( -- 1909
		Vec2(bx + 12 * s, by + 2 * s), -- 1909
		Vec2(bx + 122 * s, by + 34 * s), -- 1909
		6.8 * s, -- 1909
		Color(142, 110, 74, a) -- 1909
	) -- 1909
end -- 1812
function TowerEndingsPlugin.prototype.drawDeskPropsAndBowl(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, route, s, ox, oy) -- 1912
	local t = self.seqElapsed -- 1923
	local ncX = ox + ____exports.TOWER_SHOT_LAYOUT.needleCaseDeskX * s -- 1924
	local ncY = oy + ____exports.TOWER_SHOT_LAYOUT.needleCaseDeskY * s -- 1925
	local bowlX = ox + ____exports.TOWER_SHOT_LAYOUT.bowlRimX * s -- 1926
	local bowlY = oy + ____exports.TOWER_SHOT_LAYOUT.bowlRimY * s -- 1927
	if route == "child" then -- 1929
		local propA = smoothstep(1.55, 2.05, t) -- 1930
		if propA > 0.02 then -- 1931
			self:drawNeedleCaseOnDesk( -- 1932
				uiDraw, -- 1932
				uiInkDraw, -- 1932
				uiArt, -- 1932
				ncX + 42 * s, -- 1932
				ncY - 22 * s, -- 1932
				s, -- 1932
				propA, -- 1932
				true -- 1932
			) -- 1932
		end -- 1932
		local noteReadA = smoothstep(1.65, 2.1, t) * (1 - smoothstep(3.65, 4.15, t)) -- 1934
		if noteReadA > 0.02 then -- 1935
			local cardX = ncX + 52 * s -- 1936
			local cardY = ncY + 72 * s -- 1937
			uiInkDraw:drawRect( -- 1938
				Rect(cardX - 118 * s, cardY - 30 * s, 236 * s, 60 * s), -- 1939
				toColor( -- 1940
					PALETTE.xuanPaper, -- 1940
					math.floor(238 * noteReadA + 0.5) -- 1940
				), -- 1940
				1, -- 1941
				toColor( -- 1942
					PALETTE.rouge, -- 1942
					math.floor(110 * noteReadA + 0.5) -- 1942
				) -- 1942
			) -- 1942
			ctx.texts:put( -- 1944
				"xs", -- 1944
				NEEDLE_NOTE_LINES[1], -- 1944
				cardX, -- 1944
				cardY + 10 * s, -- 1944
				toColor(PALETTE.xuanInk), -- 1944
				0.5, -- 1944
				0.5, -- 1944
				"Center", -- 1944
				0.6, -- 1944
				0.94 * noteReadA, -- 1944
				0 -- 1944
			) -- 1944
			ctx.texts:put( -- 1945
				"xs", -- 1945
				"—— " .. NEEDLE_NOTE_LINES[2], -- 1945
				cardX + 74 * s, -- 1945
				cardY - 12 * s, -- 1945
				toColor(PALETTE.xuanInkSub), -- 1945
				1, -- 1945
				0.5, -- 1945
				"Right", -- 1945
				0.8, -- 1945
				0.88 * noteReadA, -- 1945
				0 -- 1945
			) -- 1945
		end -- 1945
		local bowlK = smoothstep(4.35, 5.15, t) -- 1947
		if bowlK > 0.02 then -- 1948
			local bx = lerp(bowlX + 135 * s, bowlX, bowlK) -- 1949
			self:drawWarmPorcelainBowl( -- 1950
				uiDraw, -- 1950
				uiInkDraw, -- 1950
				uiArt, -- 1950
				uiGlow, -- 1950
				bx, -- 1950
				bowlY, -- 1950
				s, -- 1950
				bowlK, -- 1950
				false, -- 1950
				0 -- 1950
			) -- 1950
		end -- 1950
	else -- 1950
		local needleK = smoothstep(5.45, 6.15, t) -- 1953
		if needleK > 0.02 then -- 1954
			local ny = lerp(ncY + 26 * s, ncY - 22 * s, needleK) -- 1955
			self:drawNeedleCaseOnDesk( -- 1956
				uiDraw, -- 1956
				uiInkDraw, -- 1956
				uiArt, -- 1956
				ncX + 64 * s, -- 1956
				ny, -- 1956
				s, -- 1956
				needleK, -- 1956
				false -- 1956
			) -- 1956
		end -- 1956
		local bowlK = smoothstep(5.8, 6.65, t) -- 1958
		if bowlK > 0.02 then -- 1959
			local by = lerp(bowlY - 54 * s, bowlY, bowlK) -- 1960
			local handsK = smoothstep(5.95, 6.75, t) -- 1961
			self:drawWarmPorcelainBowl( -- 1962
				uiDraw, -- 1962
				uiInkDraw, -- 1962
				uiArt, -- 1962
				uiGlow, -- 1962
				bowlX, -- 1962
				by, -- 1962
				s, -- 1962
				bowlK, -- 1962
				true, -- 1962
				handsK -- 1962
			) -- 1962
		end -- 1962
		local cuffK = smoothstep(4.25, 4.85, t) -- 1965
		if cuffK > 0.02 then -- 1966
			drawPatchedCuff(uiInkDraw, uiGlow, { -- 1967
				wristX = ox + 116 * s, -- 1968
				wristY = oy + 168 * s, -- 1969
				angleRad = 0.06, -- 1970
				scale = 0.74 * s, -- 1971
				pose = "open", -- 1972
				opacity = 0.94 * cuffK, -- 1973
				stitchHighlight = 0.34, -- 1974
				warmth = 0.72, -- 1975
				uiArt = uiArt, -- 1976
				instanceKey = "fe05_m03_desk_cuff", -- 1977
				layer = 5 -- 1978
			}) -- 1978
		end -- 1978
	end -- 1978
end -- 1912
function TowerEndingsPlugin.prototype.drawNeedleCaseOnDesk(self, bgDraw, inkDraw, uiArt, cx, cy, s, alpha, withNote) -- 1985
	local a = math.floor(255 * clamp01(alpha) + 0.5) -- 1995
	bgDraw:drawEllipse( -- 1996
		Vec2(cx + 4 * s, cy - 32 * s), -- 1996
		44 * s, -- 1996
		12 * s, -- 1996
		Color( -- 1996
			10, -- 1996
			10, -- 1996
			14, -- 1996
			math.floor(130 * alpha + 0.5) -- 1996
		) -- 1996
	) -- 1996
	if not uiArt:tryPlacePath( -- 1997
		"assets/art/cutscene_cuff_rig.clip|needle_pouch_compass", -- 1998
		"fe05_desk_needle_pouch", -- 1999
		cx, -- 2000
		cy + 4 * s, -- 2001
		100 * s, -- 2002
		102 * s, -- 2003
		{ -- 2004
			anchorX = 0.5, -- 2005
			anchorY = 0.5, -- 2006
			angle = -10, -- 2007
			opacity = clamp01(alpha), -- 2008
			smooth = true, -- 2009
			layer = 5 -- 2010
		} -- 2010
	) then -- 2010
		inkDraw:drawPolygon( -- 2013
			{ -- 2013
				Vec2(cx - 32 * s, cy - 12 * s), -- 2014
				Vec2(cx + 26 * s, cy - 15 * s), -- 2015
				Vec2(cx + 30 * s, cy + 16 * s), -- 2016
				Vec2(cx - 28 * s, cy + 18 * s) -- 2017
			}, -- 2017
			Color(148, 124, 92, a), -- 2018
			1.3, -- 2018
			Color(88, 70, 50, a) -- 2018
		) -- 2018
	end -- 2018
	if withNote then -- 2021
		inkDraw:drawPolygon( -- 2022
			{ -- 2022
				Vec2(cx + 42 * s, cy - 18 * s), -- 2023
				Vec2(cx + 100 * s, cy - 12 * s), -- 2024
				Vec2(cx + 94 * s, cy + 24 * s), -- 2025
				Vec2(cx + 38 * s, cy + 18 * s) -- 2026
			}, -- 2026
			toColor(PALETTE.xuanPaper, a), -- 2027
			1, -- 2027
			toColor( -- 2027
				PALETTE.xuanInkSub, -- 2027
				math.floor(160 * alpha + 0.5) -- 2027
			) -- 2027
		) -- 2027
		inkDraw:drawSegment( -- 2028
			Vec2(cx + 50 * s, cy + 8 * s), -- 2028
			Vec2(cx + 84 * s, cy + 11 * s), -- 2028
			1.2 * s, -- 2028
			toColor( -- 2028
				PALETTE.xuanInk, -- 2028
				math.floor(170 * alpha + 0.5) -- 2028
			) -- 2028
		) -- 2028
		inkDraw:drawSegment( -- 2029
			Vec2(cx + 50 * s, cy - 2 * s), -- 2029
			Vec2(cx + 80 * s, cy + 1 * s), -- 2029
			1.2 * s, -- 2029
			toColor( -- 2029
				PALETTE.xuanInk, -- 2029
				math.floor(160 * alpha + 0.5) -- 2029
			) -- 2029
		) -- 2029
	end -- 2029
end -- 1985
function TowerEndingsPlugin.prototype.drawWarmPorcelainBowl(self, bgDraw, inkDraw, uiArt, glow, cx, cy, s, alpha, heldByTwoHands, handsK) -- 2034
	local op = clamp01(alpha) -- 2046
	bgDraw:drawEllipse( -- 2047
		Vec2(cx, cy - 46 * s), -- 2047
		64 * s, -- 2047
		14 * s, -- 2047
		Color( -- 2047
			8, -- 2047
			9, -- 2047
			14, -- 2047
			math.floor(138 * op + 0.5) -- 2047
		) -- 2047
	) -- 2047
	if not uiArt:tryPlacePath( -- 2048
		"assets/art/cutscene_story_parts.clip|porridge_bowl", -- 2049
		"fe05_desk_porridge_bowl", -- 2050
		cx, -- 2051
		cy - 4 * s, -- 2052
		162 * s, -- 2053
		124 * s, -- 2054
		{ -- 2055
			anchorX = 0.5, -- 2056
			anchorY = 0.5, -- 2057
			opacity = op, -- 2058
			smooth = true, -- 2059
			layer = 5 -- 2060
		} -- 2060
	) then -- 2060
		local a = math.floor(255 * op + 0.5) -- 2063
		inkDraw:drawEllipse( -- 2064
			Vec2(cx, cy + 8 * s), -- 2064
			64 * s, -- 2064
			21 * s, -- 2064
			Color(224, 218, 206, a) -- 2064
		) -- 2064
	end -- 2064
	local wi = 0 -- 2068
	do -- 2068
		wi = 0 -- 2069
		while wi < 4 do -- 2069
			local cyc = (self.animTime * 0.36 + wi * 0.25) % 1 -- 2070
			local sx = cx + (wi - 1.5) * 20 * s + math.sin(self.animTime * 1.4 + wi * 2.1) * (8 + cyc * 10) * s -- 2071
			local sy = cy + (24 + cyc * 58) * s -- 2072
			local sr = (18 + cyc * 24) * s -- 2073
			local wa = math.floor(math.sin(cyc * math.pi) * 34 * op + 0.5) -- 2074
			if wa > 2 then -- 2075
				fillRadialGlow( -- 2076
					glow, -- 2076
					sx, -- 2076
					sy, -- 2076
					sr, -- 2076
					sr * 1.35, -- 2076
					Color(246, 238, 224, wa), -- 2076
					Color(246, 238, 224, 0), -- 2076
					12 -- 2076
				) -- 2076
			end -- 2076
			wi = wi + 1 -- 2069
		end -- 2069
	end -- 2069
	if heldByTwoHands and handsK > 0.02 then -- 2081
		local liftY = (1 - handsK) * 36 * s -- 2082
		local handOp = clamp01(handsK * op) -- 2083
		uiArt:tryPlacePath( -- 2084
			"assets/art/cutscene_story_parts.clip|xiaoman_cup_hands", -- 2085
			"fe05_m03_xiaoman_cup_hands", -- 2086
			cx, -- 2087
			cy - 34 * s - liftY, -- 2088
			258 * s, -- 2089
			186 * s, -- 2090
			{ -- 2091
				anchorX = 0.5, -- 2092
				anchorY = 0.5, -- 2093
				opacity = handOp, -- 2094
				smooth = true, -- 2095
				layer = 6 -- 2096
			} -- 2096
		) -- 2096
	end -- 2096
end -- 2034
function TowerEndingsPlugin.prototype.drawMingLantern(self, draw, glow, cx, cy, scale, alpha, warmth) -- 2103
	local a = math.floor(255 * clamp01(alpha) + 0.5) -- 2112
	local flicker = 0.92 + 0.08 * math.sin(self.animTime * 7.2) -- 2113
	draw:drawSegment( -- 2115
		Vec2(cx - 10 * scale, cy + 28 * scale), -- 2115
		Vec2(cx, cy + 40 * scale), -- 2115
		1.8 * scale, -- 2115
		Color(88, 86, 82, a) -- 2115
	) -- 2115
	draw:drawSegment( -- 2116
		Vec2(cx + 10 * scale, cy + 28 * scale), -- 2116
		Vec2(cx, cy + 40 * scale), -- 2116
		1.8 * scale, -- 2116
		Color(88, 86, 82, a) -- 2116
	) -- 2116
	draw:drawRect( -- 2118
		Rect(cx - 17 * scale, cy + 22 * scale, 34 * scale, 7 * scale), -- 2118
		Color(62, 46, 34, a), -- 2118
		1, -- 2118
		Color(118, 92, 66, a) -- 2118
	) -- 2118
	draw:drawRect( -- 2119
		Rect(cx - 18 * scale, cy - 26 * scale, 36 * scale, 8 * scale), -- 2119
		Color(62, 46, 34, a), -- 2119
		1, -- 2119
		Color(118, 92, 66, a) -- 2119
	) -- 2119
	draw:drawRect( -- 2121
		Rect(cx - 14 * scale, cy - 18 * scale, 28 * scale, 40 * scale), -- 2122
		Color( -- 2123
			238, -- 2123
			198, -- 2123
			132, -- 2123
			math.floor(230 * alpha * (0.75 + 0.25 * warmth) + 0.5) -- 2123
		), -- 2123
		1.4 * scale, -- 2124
		Color(94, 70, 48, a) -- 2125
	) -- 2125
	draw:drawSegment( -- 2127
		Vec2(cx, cy - 18 * scale), -- 2127
		Vec2(cx, cy + 22 * scale), -- 2127
		1.1 * scale, -- 2127
		Color( -- 2127
			94, -- 2127
			70, -- 2127
			48, -- 2127
			math.floor(150 * alpha + 0.5) -- 2127
		) -- 2127
	) -- 2127
	draw:drawEllipse( -- 2128
		Vec2(cx, cy + 2 * scale), -- 2128
		4.6 * scale * flicker, -- 2128
		8.5 * scale * flicker, -- 2128
		Color(255, 244, 212, a) -- 2128
	) -- 2128
	fillRadialGlow( -- 2130
		glow, -- 2131
		cx, -- 2131
		cy + 2 * scale, -- 2131
		94 * scale * flicker * (0.75 + 0.35 * warmth), -- 2132
		94 * scale * flicker * (0.75 + 0.35 * warmth), -- 2133
		Color( -- 2134
			250, -- 2134
			208, -- 2134
			132, -- 2134
			math.floor(128 * alpha * warmth + 0.5) -- 2134
		), -- 2134
		Color(228, 162, 74, 0), -- 2135
		16 -- 2136
	) -- 2136
end -- 2103
function TowerEndingsPlugin.prototype.drawDialogueSubtitle(self, uiDraw, uiInkDraw, uiArt, ctx, route, s, barH) -- 2140
	local line = self.lastSubtitle -- 2149
	if line ~= "" then -- 2150
		local cy = barH + 42 * s -- 2151
		local isSpoken = line == F03_DIALOGUE or line == M03_DIALOGUE or line == F03_ASK_BROTHER or line == F03_ANSWER_BROTHER -- 2152
		if isSpoken then -- 2154
			local sp = line == M03_DIALOGUE and "zhoushu" or (line == F03_ASK_BROTHER and "guard" or "xiaoman") -- 2155
			local who = line == M03_DIALOGUE and "周戍" or (line == F03_ASK_BROTHER and "守卒" or "小满") -- 2158
			drawCinematicDialoguePanel( -- 2161
				uiDraw, -- 2161
				uiInkDraw, -- 2161
				nil, -- 2161
				uiArt, -- 2161
				ctx.texts, -- 2161
				{ -- 2161
					speaker = sp, -- 2162
					who = who, -- 2163
					text = line, -- 2164
					alpha = 0.98, -- 2165
					elapsed = 0.4, -- 2166
					cx = ctx.uiW * 0.5, -- 2167
					cy = cy, -- 2168
					maxW = math.min(ctx.uiW - 80 * s, 780 * s), -- 2169
					slotPrefix = "fe05_spoken", -- 2170
					pulsePhase = self.animTime -- 2171
				} -- 2171
			) -- 2171
		else -- 2171
			local stripW = math.min(ctx.uiW - 120 * s, 720 * s) -- 2174
			drawSilkVeil( -- 2175
				uiDraw, -- 2175
				uiArt, -- 2175
				"fe05_sub_veil", -- 2175
				ctx.uiW * 0.5, -- 2175
				cy, -- 2175
				stripW, -- 2175
				44 * s, -- 2175
				PALETTE.inkWash, -- 2175
				0.8, -- 2175
				3 -- 2175
			) -- 2175
			drawHairline( -- 2176
				uiInkDraw, -- 2176
				uiArt, -- 2176
				"fe05_sub_hair", -- 2176
				ctx.uiW * 0.5, -- 2176
				cy + 19 * s, -- 2176
				stripW * 0.68, -- 2176
				PALETTE.silkDim, -- 2176
				0.5, -- 2176
				true, -- 2176
				4 -- 2176
			) -- 2176
			ctx.texts:put( -- 2177
				"sm", -- 2178
				line, -- 2179
				ctx.uiW * 0.5, -- 2180
				cy - 1 * s, -- 2181
				toColor(PALETTE.textBright), -- 2182
				0.5, -- 2183
				0.5, -- 2184
				"Center", -- 2185
				1, -- 2186
				0.96, -- 2187
				0.08 -- 2188
			) -- 2188
		end -- 2188
	end -- 2188
	if ctx.view.assistHintsEnabled and self.confirmReady then -- 2194
		local rawHint = route == "child" and "按 E 收页 · 尾声与史话   ·   Esc 暂歇" or "团圆尾声   ·   按 E 收页与史话   ·   Esc 暂歇" -- 2195
		local hint = getActiveTarget():adaptHintSentence(rawHint, ctx.input.inputMode, ctx.input.gamepadLayout) -- 2198
		ctx.texts:put( -- 2199
			"xs", -- 2199
			hint, -- 2199
			ctx.uiW * 0.5, -- 2199
			barH * 0.5, -- 2199
			toColor(PALETTE.textMid), -- 2199
			0.5, -- 2199
			0.5, -- 2199
			"Center", -- 2199
			1.4, -- 2199
			0.88, -- 2199
			0.08 -- 2199
		) -- 2199
	end -- 2199
end -- 2140
function ____exports.createTowerEndingsPlugin() -- 2204
	return __TS__New(____exports.TowerEndingsPlugin) -- 2205
end -- 2204
--- 供 M2 接线或独立验收脚本一键挂载（按 id 幂等覆盖）
function ____exports.attachTowerEndingsPlugin(fe) -- 2209
	local plugin = __TS__New(____exports.TowerEndingsPlugin) -- 2210
	fe:registerPlugin(plugin) -- 2211
	return plugin -- 2212
end -- 2209
return ____exports -- 2209
