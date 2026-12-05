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
	knock1 = TOWER_AUDIO_ROOT .. "door_knock_1.ogg", -- 108
	knock2 = TOWER_AUDIO_ROOT .. "door_knock_2.ogg", -- 109
	reply1 = TOWER_AUDIO_ROOT .. "door_reply_1.ogg", -- 110
	reply2 = TOWER_AUDIO_ROOT .. "door_reply_2.ogg", -- 111
	doorOpen = TOWER_AUDIO_ROOT .. "door_open.ogg", -- 112
	bookOpen = TOWER_AUDIO_ROOT .. "book_open.ogg", -- 113
	brush1 = TOWER_AUDIO_ROOT .. "brush_write_1.ogg", -- 114
	brush2 = TOWER_AUDIO_ROOT .. "brush_write_2.ogg", -- 115
	lampMove = TOWER_AUDIO_ROOT .. "lamp_move.ogg", -- 116
	needlePlace = TOWER_AUDIO_ROOT .. "needle_case_place.ogg", -- 117
	bowlSet = TOWER_AUDIO_ROOT .. "bowl_set.ogg", -- 118
	windCold = TOWER_AUDIO_ROOT .. "tower_wind_cold.ogg", -- 119
	roomWarm = TOWER_AUDIO_ROOT .. "tower_room_warm.ogg", -- 120
	lineXiaomanLamp = TOWER_AUDIO_ROOT .. "line_xiaoman_lamp.ogg", -- 121
	lineZhoushuName = TOWER_AUDIO_ROOT .. "line_zhoushu_name.ogg" -- 122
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
	self.npcCuesPlayed = {} -- 432
	self.doorOpenOverlayElapsed = -1 -- 434
end -- 393
function TowerEndingsPlugin.prototype.resolveRoute(self, p, view) -- 437
	if self.rehearsalActive then -- 438
		return self.rehearsalRoute -- 439
	end -- 439
	if view.storyRoute == "soldier" then -- 441
		return "soldier" -- 442
	end -- 442
	if view.storyRoute == "child" then -- 444
		return "child" -- 445
	end -- 445
	local runRec = asRecord(p.run) -- 448
	local ____asRecord_1 = asRecord -- 449
	local ____temp_0 -- 449
	if runRec ~= nil then -- 449
		____temp_0 = runRec.story -- 449
	else -- 449
		____temp_0 = nil -- 449
	end -- 449
	local storyRec = ____asRecord_1(____temp_0) -- 449
	if storyRec ~= nil and storyRec.ending == "reunion" then -- 450
		return "soldier" -- 451
	end -- 451
	return p.childMode and "child" or "soldier" -- 454
end -- 437
function TowerEndingsPlugin.prototype.clearSequenceState(self, keepIndoorDoorOpen) -- 457
	self.active = keepIndoorDoorOpen -- 458
	self.seqElapsed = keepIndoorDoorOpen and ____exports.TOWER_ENDING_TIMINGS.indoorCutSec or 0 -- 459
	self.holdElapsed = 0 -- 460
	self.doorOpened = keepIndoorDoorOpen -- 461
	self.knockCount = keepIndoorDoorOpen and 2 or 0 -- 462
	self.replyKnockCount = keepIndoorDoorOpen and 2 or 0 -- 463
	if not keepIndoorDoorOpen then -- 464
		self.row1Written = false -- 465
		self.row2Written = false -- 466
		self.registryAppendCount = 0 -- 467
	end -- 467
	self.staleInputMustRelease = true -- 469
	self.confirmReady = false -- 470
	self.earlyInputBlockedCount = 0 -- 471
	self.rehearsalAcknowledged = false -- 472
	self.lastSubtitle = "" -- 473
	self.doorOpenOverlayElapsed = -1 -- 474
	self.npcCuesPlayed = {} -- 475
end -- 457
function TowerEndingsPlugin.prototype.startRehearsal(self, route, contract, opts) -- 481
	self.rehearsalActive = true -- 486
	self.rehearsalRoute = route -- 487
	self.activeRoute = route -- 488
	local tag = opts and opts.tag or (route == "child" and "fe05-F03" or "fe05-M03") -- 489
	if contract ~= nil then -- 490
		contract:enterRehearsal(tag) -- 491
		contract:setMockRoute(route) -- 492
	end -- 492
	local isIndoor = (opts and opts.indoorRetry) == true -- 494
	self.sessionId = self.sessionId + 1 -- 495
	self:clearSequenceState(isIndoor) -- 496
	self.active = true -- 497
	self.doorClosedAfterRetry = false -- 498
	if isIndoor then -- 499
		self.indoorRetryCount = self.indoorRetryCount + 1 -- 500
	end -- 500
	if (opts and opts.seekTime) ~= nil then -- 502
		self:seekRehearsal(opts.seekTime) -- 503
	end -- 503
end -- 481
function TowerEndingsPlugin.prototype.seekRehearsal(self, seconds) -- 508
	if not self.rehearsalActive then -- 509
		return -- 510
	end -- 510
	local t = math.max(0, seconds) -- 512
	self.seqElapsed = t -- 513
	self.holdElapsed = math.max(0, t - ____exports.TOWER_ENDING_TIMINGS.divergeEndSec) -- 514
	self.active = true -- 515
	self:syncDerivedMilestones(t, self.activeRoute) -- 516
	self.confirmReady = not self.staleInputMustRelease and t >= ____exports.TOWER_ENDING_TIMINGS.holdReadySec -- 517
end -- 508
function TowerEndingsPlugin.prototype.triggerIndoorRetry(self) -- 521
	if not self.doorOpened and self.seqElapsed < ____exports.TOWER_ENDING_TIMINGS.doorOpenSec then -- 522
		self.doorOpened = true -- 523
	end -- 523
	self.indoorRetryCount = self.indoorRetryCount + 1 -- 525
	self.doorClosedAfterRetry = false -- 526
	self.doorOpened = true -- 527
	self.active = true -- 528
	self.seqElapsed = math.max( -- 529
		____exports.TOWER_ENDING_TIMINGS.indoorCutSec, -- 529
		math.min(self.seqElapsed, ____exports.TOWER_ENDING_TIMINGS.row1StartSec) -- 529
	) -- 529
	self.holdElapsed = 0 -- 530
	self.knockCount = math.max(2, self.knockCount) -- 531
	self.replyKnockCount = math.max(2, self.replyKnockCount) -- 532
	self.staleInputMustRelease = true -- 534
	self.confirmReady = false -- 535
end -- 521
function TowerEndingsPlugin.prototype.stopRehearsal(self, contract) -- 539
	self.rehearsalActive = false -- 540
	self:clearSequenceState(false) -- 541
	self.indoorRetryCount = 0 -- 542
	self.doorClosedAfterRetry = false -- 543
	if contract ~= nil then -- 544
		contract:exitRehearsal() -- 545
	end -- 545
end -- 539
function TowerEndingsPlugin.prototype.getLiveState(self) -- 549
	return {active = self.active, seqElapsed = self.seqElapsed, route = self.activeRoute, confirmReady = self.confirmReady} -- 550
end -- 549
function TowerEndingsPlugin.prototype.getDebugState(self) -- 558
	local route = self.activeRoute -- 559
	local lampProg = route == "child" and smoothstep(5.2, 6.75, self.seqElapsed) or 0 -- 560
	local scaled = computeScaledAnchors(self.lastUiW, self.lastUiH, lampProg) -- 563
	local visualStyle = route == "child" and "lowpoly" or "pixel" -- 564
	local needleOnDesk = route == "soldier" and self.seqElapsed >= 5.55 -- 565
	local twoHandsBowl = route == "soldier" and self.seqElapsed >= 5.95 -- 566
	return { -- 568
		active = self.active, -- 569
		isRehearsal = self.rehearsalActive, -- 570
		route = route, -- 571
		visualStyle = visualStyle, -- 572
		stage = deriveStage(self.seqElapsed, self.active), -- 573
		seqElapsed = self.seqElapsed, -- 574
		holdElapsed = self.holdElapsed, -- 575
		doorOpened = self.doorOpened, -- 576
		knockCount = self.knockCount, -- 577
		replyKnockCount = self.replyKnockCount, -- 578
		row1Written = self.row1Written, -- 579
		row1Name = self.row1Written and "小满" or "", -- 580
		row2Written = self.row2Written, -- 581
		row2Name = self.row2Written and "周戍" or "", -- 582
		row2Blank = not self.row2Written, -- 583
		hasCompletionStamp = false, -- 584
		registryRowCapacity = 2, -- 585
		registryAppendCount = self.registryAppendCount, -- 586
		lampProgress = lampProg, -- 587
		lampAtWestWindow = route == "child" and lampProg >= 0.99, -- 588
		needleCaseOnDesk = needleOnDesk, -- 589
		twoHandsHoldingBowl = twoHandsBowl, -- 590
		staleInputMustRelease = self.staleInputMustRelease, -- 591
		confirmReady = self.confirmReady, -- 592
		earlyInputBlockedCount = self.earlyInputBlockedCount, -- 593
		rehearsalAcknowledged = self.rehearsalAcknowledged, -- 594
		indoorRetryCount = self.indoorRetryCount, -- 595
		doorClosedAfterRetry = self.doorClosedAfterRetry, -- 596
		subtitleText = self.lastSubtitle, -- 597
		anchors = scaled.anchors -- 598
	} -- 598
end -- 558
function TowerEndingsPlugin.prototype.syncRuntimeHook(self) -- 602
	local g = _G -- 603
	local ____temp_8 -- 604
	if g.package ~= nil then -- 604
		____temp_8 = g.package.loaded -- 604
	else -- 604
		____temp_8 = nil -- 604
	end -- 604
	local loaded = ____temp_8 -- 604
	if loaded == nil then -- 605
		return -- 606
	end -- 606
	local rawFe = loaded["watch.fe"] -- 608
	if rawFe ~= nil and type(rawFe) == "table" then -- 609
		local watchFe = rawFe -- 610
		if watchFe.towerEndings ~= self then -- 611
			watchFe.towerEndings = self -- 612
		end -- 612
	end -- 612
end -- 602
function TowerEndingsPlugin.prototype.onBindPlay(self, p, view) -- 619
	self:syncRuntimeHook() -- 620
	self.sessionId = self.sessionId + 1 -- 621
	self.loopsActive = false -- 622
	self.prevPhase = p.phase -- 623
	if self.rehearsalActive then -- 625
		return -- 626
	end -- 626
	local route = self:resolveRoute(p, view) -- 629
	local isTower = p.room.key == "tower" -- 630
	local alreadyCutscenePhase = isTower and (p.phase == "tower-given" or p.phase == "tower-end") -- 631
	local alreadyIndoorPhase = isTower and (p.phase == "tower-enter" or p.phase == "tower-desk" or alreadyCutscenePhase) -- 632
	local sameRunIndoorRetry = isTower and self.lastRoomKey == "tower" and self.doorOpened and p.run == self.lastRunRef and route == self.activeRoute and (p.checkpoint > 0 or alreadyIndoorPhase) -- 637
	self.activeRoute = route -- 644
	self.lastRoomKey = p.room.key -- 645
	self.lastRunRef = p.run -- 646
	if not isTower then -- 648
		self:clearSequenceState(false) -- 649
		self.indoorRetryCount = 0 -- 650
		self.doorClosedAfterRetry = false -- 651
		return -- 652
	end -- 652
	if sameRunIndoorRetry or alreadyCutscenePhase then -- 655
		self.indoorRetryCount = self.indoorRetryCount + 1 -- 657
		self.doorClosedAfterRetry = false -- 658
		self:clearSequenceState(true) -- 659
		if p.phase == "tower-end" then -- 660
			self.seqElapsed = ____exports.TOWER_ENDING_TIMINGS.divergeEndSec -- 661
			self:syncDerivedMilestones(self.seqElapsed, route) -- 662
		end -- 662
		return -- 664
	end -- 664
	if p.phase == "tower-enter" or p.phase == "tower-desk" then -- 667
		self:clearSequenceState(false) -- 669
		self.doorOpened = true -- 670
		self.replyKnockCount = 2 -- 671
		self.active = false -- 672
		return -- 673
	end -- 673
	self:clearSequenceState(false) -- 677
	self.indoorRetryCount = 0 -- 678
	self.doorClosedAfterRetry = false -- 679
end -- 619
function TowerEndingsPlugin.prototype.update(self, ctx) -- 682
	self:syncRuntimeHook() -- 683
	self.lastUiW = ctx.uiW -- 684
	self.lastUiH = ctx.uiH -- 685
	local p = ctx.p -- 686
	if not self.rehearsalActive and p.room.key ~= "tower" then -- 688
		if self.loopsActive then -- 689
			ctx.audio:stopLoop("tower_wind_cold", 0.15) -- 690
			ctx.audio:stopLoop("tower_room_warm", 0.15) -- 691
			self.loopsActive = false -- 692
		end -- 692
		self.active = false -- 694
		return -- 695
	end -- 695
	local route = self:resolveRoute(p, ctx.view) -- 698
	self.activeRoute = route -- 699
	if not self.rehearsalActive then -- 701
		self:stepLiveSync(ctx, route) -- 702
	else -- 702
		self:stepRehearsal(ctx, route) -- 704
	end -- 704
	if not self.active then -- 707
		local inInteractiveHall = not self.rehearsalActive and p.room.key == "tower" and (p.phase == "tower-enter" or p.phase == "tower-desk") -- 708
		if self.loopsActive and not inInteractiveHall then -- 710
			ctx.audio:stopLoop("tower_wind_cold", 0.15) -- 711
			ctx.audio:stopLoop("tower_room_warm", 0.15) -- 712
			self.loopsActive = false -- 713
		end -- 713
		return -- 715
	end -- 715
	if not ctx.paused and ctx.worldDt > 0 then -- 719
		self.animTime = self.animTime + ctx.worldDt -- 720
		self:syncDerivedMilestones(self.seqElapsed, route) -- 721
		self:syncAudioCues(ctx.audio, ctx, route) -- 722
		self:stepInputGuard(ctx.input) -- 723
	elseif not ctx.paused then -- 724
		self:syncDerivedMilestones(self.seqElapsed, route) -- 726
		self:stepInputGuard(ctx.input) -- 727
	end -- 727
	self.lastSubtitle = self:composeSubtitle(route) -- 730
end -- 682
function TowerEndingsPlugin.prototype.stepLiveSync(self, ctx, route) -- 733
	local p = ctx.p -- 734
	local phase = p.phase -- 735
	local cameFromKnock = self.prevPhase == "tower-knock" -- 736
	local justEnteredKnock = self.prevPhase ~= "tower-knock" and phase == "tower-knock" -- 737
	local justEnteredEnter = self.prevPhase ~= "tower-enter" and phase == "tower-enter" -- 738
	local justEnteredGiven = self.prevPhase ~= "tower-given" and phase == "tower-given" -- 739
	local justEnteredEnd = self.prevPhase ~= "tower-end" and phase == "tower-end" -- 740
	self.prevPhase = phase -- 741
	if phase == "tower-wait" then -- 743
		self.doorOpenOverlayElapsed = -1 -- 745
		self.active = false -- 746
		return -- 747
	end -- 747
	if phase == "tower-enter" then -- 750
		self.doorOpened = true -- 752
		self.replyKnockCount = math.max(2, self.replyKnockCount) -- 753
		if justEnteredEnter and self.indoorRetryCount == 0 and not ctx.paused then -- 754
			local tick = p.ticks -- 755
			self:playTowerOnce( -- 756
				ctx.audio, -- 756
				"reply1", -- 756
				"sfx", -- 756
				____exports.TOWER_AUDIO_FILES.reply1, -- 756
				0.78, -- 756
				"tower:reply:1", -- 756
				tick -- 756
			) -- 756
			self:playTowerOnce( -- 757
				ctx.audio, -- 757
				"reply2", -- 757
				"sfx", -- 757
				____exports.TOWER_AUDIO_FILES.reply2, -- 757
				0.8, -- 757
				"tower:reply:2", -- 757
				tick -- 757
			) -- 757
			self:playTowerOnce( -- 758
				ctx.audio, -- 758
				"door_open", -- 758
				"sfx", -- 758
				____exports.TOWER_AUDIO_FILES.doorOpen, -- 758
				0.84, -- 758
				"tower:door_open", -- 758
				tick -- 758
			) -- 758
			ctx.audio:playLoop( -- 759
				"tower_room_warm", -- 759
				"ambience", -- 759
				____exports.TOWER_AUDIO_FILES.roomWarm, -- 759
				0.28, -- 759
				tick -- 759
			) -- 759
			self.loopsActive = true -- 760
			if cameFromKnock and (ctx.cam.projection == nil or route ~= "child") then -- 761
				self.doorOpenOverlayElapsed = 0 -- 762
			end -- 762
		end -- 762
		if self.doorOpenOverlayElapsed >= 0 then -- 765
			if p.player.x >= p.ox + 520 then -- 766
				self.doorOpenOverlayElapsed = -1 -- 767
			elseif not ctx.paused and ctx.worldDt > 0 then -- 768
				self.doorOpenOverlayElapsed = self.doorOpenOverlayElapsed + ctx.worldDt -- 769
				if self.doorOpenOverlayElapsed >= 0.9 then -- 770
					self.doorOpenOverlayElapsed = -1 -- 771
				end -- 771
			end -- 771
		end -- 771
		self.seqElapsed = math.max(self.seqElapsed, ____exports.TOWER_ENDING_TIMINGS.doorOpenSec) -- 775
		self.active = false -- 776
		self:syncDerivedMilestones(self.seqElapsed, route) -- 777
		return -- 778
	end -- 778
	if phase == "tower-desk" then -- 781
		self.doorOpenOverlayElapsed = -1 -- 783
		self.doorOpened = true -- 784
		self.replyKnockCount = math.max(2, self.replyKnockCount) -- 785
		self.seqElapsed = math.max(self.seqElapsed, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec) -- 786
		self.active = false -- 787
		self:syncDerivedMilestones(self.seqElapsed, route) -- 788
		return -- 789
	end -- 789
	if not self.active then -- 792
		self.active = true -- 793
		self.staleInputMustRelease = ctx.input.interact.held or ctx.input.retry.held or ctx.input.interact.pressed -- 794
		self.confirmReady = false -- 795
	end -- 795
	if justEnteredKnock then -- 798
		self.seqElapsed = p.phaseTick / 60 -- 799
		self.holdElapsed = 0 -- 800
		self.staleInputMustRelease = true -- 801
		self.confirmReady = false -- 802
	elseif justEnteredGiven then -- 803
		self.doorOpened = true -- 804
		self.seqElapsed = math.max(self.seqElapsed, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec) -- 805
	elseif justEnteredEnd then -- 806
		self.doorOpened = true -- 807
		self.seqElapsed = math.max(self.seqElapsed, 3.6 + p.phaseTick / 60) -- 809
	end -- 809
	if not ctx.paused and #ctx.events.rawEvents > 0 then -- 813
		local i = 0 -- 814
		do -- 814
			i = 0 -- 815
			while i < #ctx.events.rawEvents do -- 815
				local ev = ctx.events.rawEvents[i + 1] -- 816
				if ev.name == "knock" then -- 817
					local cnt = type(ev.data.count) == "number" and ev.data.count or self.knockCount + 1 -- 818
					if cnt >= 1 and self.knockCount < 1 then -- 819
						self.knockCount = 1 -- 820
						self:playTowerOnce( -- 821
							ctx.audio, -- 821
							"knock1", -- 821
							"sfx", -- 821
							____exports.TOWER_AUDIO_FILES.knock1, -- 821
							0.88, -- 821
							"tower:knock:1", -- 821
							ev.tick, -- 821
							ev.seq -- 821
						) -- 821
					end -- 821
					if cnt >= 2 and self.knockCount < 2 then -- 823
						self.knockCount = 2 -- 824
						self:playTowerOnce( -- 825
							ctx.audio, -- 825
							"knock2", -- 825
							"sfx", -- 825
							____exports.TOWER_AUDIO_FILES.knock2, -- 825
							0.9, -- 825
							"tower:knock:2", -- 825
							ev.tick, -- 825
							ev.seq -- 825
						) -- 825
					end -- 825
				end -- 825
				i = i + 1 -- 815
			end -- 815
		end -- 815
	end -- 815
	if not ctx.paused and ctx.worldDt > 0 then -- 831
		if phase == "tower-knock" then -- 832
			local ____opt_11 = p.room.story -- 834
			local ____opt_9 = ____opt_11 and ____opt_11.tower -- 834
			local knockTicks = math.max(1, ____opt_9 and ____opt_9.knockTicks or 90) -- 834
			local frac = clamp01(p.phaseTick / knockTicks) -- 835
			local backendSec = math.min(____exports.TOWER_ENDING_TIMINGS.doorOpenSec - 0.001, frac * ____exports.TOWER_ENDING_TIMINGS.doorOpenSec) -- 836
			self.seqElapsed = math.max(self.seqElapsed, backendSec) -- 837
			if self.seqElapsed > ____exports.TOWER_ENDING_TIMINGS.doorOpenSec - 0.001 then -- 838
				self.seqElapsed = ____exports.TOWER_ENDING_TIMINGS.doorOpenSec - 0.001 -- 839
			end -- 839
		else -- 839
			self.seqElapsed = self.seqElapsed + ctx.worldDt -- 842
			if self.seqElapsed >= ____exports.TOWER_ENDING_TIMINGS.divergeEndSec then -- 843
				self.holdElapsed = self.holdElapsed + ctx.worldDt -- 844
			end -- 844
		end -- 844
	end -- 844
	if self.indoorRetryCount > 0 and not self.doorOpened then -- 849
		self.doorClosedAfterRetry = true -- 850
	end -- 850
	self:syncDerivedMilestones(self.seqElapsed, route) -- 852
end -- 733
function TowerEndingsPlugin.prototype.stepRehearsal(self, ctx, route) -- 855
	self.active = true -- 856
	if not ctx.paused and ctx.worldDt > 0 then -- 857
		self.seqElapsed = self.seqElapsed + ctx.worldDt -- 858
		if self.seqElapsed >= ____exports.TOWER_ENDING_TIMINGS.divergeEndSec then -- 859
			self.holdElapsed = self.holdElapsed + ctx.worldDt -- 860
		end -- 860
	end -- 860
	if self.indoorRetryCount > 0 and not self.doorOpened then -- 863
		self.doorClosedAfterRetry = true -- 864
	end -- 864
	self:syncDerivedMilestones(self.seqElapsed, route) -- 866
end -- 855
function TowerEndingsPlugin.prototype.syncDerivedMilestones(self, t, route) -- 869
	if t >= ____exports.TOWER_ENDING_TIMINGS.knock1Sec and self.knockCount < 1 then -- 870
		self.knockCount = 1 -- 871
	end -- 871
	if t >= ____exports.TOWER_ENDING_TIMINGS.knock2Sec and self.knockCount < 2 then -- 873
		self.knockCount = 2 -- 874
	end -- 874
	if t >= ____exports.TOWER_ENDING_TIMINGS.reply1Sec and self.replyKnockCount < 1 then -- 876
		self.replyKnockCount = 1 -- 877
	end -- 877
	if t >= ____exports.TOWER_ENDING_TIMINGS.reply2Sec and self.replyKnockCount < 2 then -- 879
		self.replyKnockCount = 2 -- 880
	end -- 880
	if t >= ____exports.TOWER_ENDING_TIMINGS.doorOpenSec then -- 882
		self.doorOpened = true -- 883
	end -- 883
	if t >= ____exports.TOWER_ENDING_TIMINGS.row1StartSec and not self.row1Written then -- 886
		self.row1Written = true -- 887
		self.registryAppendCount = self.registryAppendCount + 1 -- 888
	end -- 888
	if route == "soldier" and t >= 4.6 and not self.row2Written then -- 890
		self.row2Written = true -- 891
		self.registryAppendCount = self.registryAppendCount + 1 -- 892
	end -- 892
	if route == "child" and self.row2Written then -- 894
		self.row2Written = false -- 896
		self.registryAppendCount = self.row1Written and 1 or 0 -- 897
	end -- 897
end -- 869
function TowerEndingsPlugin.prototype.stepInputGuard(self, input) -- 901
	local keyHeld = input.interact.held or input.retry.held -- 902
	local keyPressed = input.interact.pressed or input.retry.pressed -- 903
	local readyTime = self.seqElapsed >= ____exports.TOWER_ENDING_TIMINGS.holdReadySec -- 904
	if self.staleInputMustRelease then -- 906
		if not keyHeld then -- 907
			self.staleInputMustRelease = false -- 908
		elseif keyPressed then -- 909
			self.earlyInputBlockedCount = self.earlyInputBlockedCount + 1 -- 910
		end -- 910
		self.confirmReady = false -- 912
		return -- 913
	end -- 913
	if not readyTime then -- 916
		if keyPressed then -- 917
			self.earlyInputBlockedCount = self.earlyInputBlockedCount + 1 -- 918
			self.staleInputMustRelease = keyHeld -- 919
		end -- 919
		self.confirmReady = false -- 921
		return -- 922
	end -- 922
	self.confirmReady = true -- 925
	if self.rehearsalActive and keyPressed then -- 926
		self.rehearsalAcknowledged = true -- 927
	end -- 927
end -- 901
function TowerEndingsPlugin.prototype.playTowerOnce(self, audio, tag, track, path, volume, cueId, tick, seq) -- 931
	if seq == nil then -- 939
		seq = -1 -- 939
	end -- 939
	local dedupeKey = (("tower:s" .. tostring(self.sessionId)) .. ":") .. tag -- 941
	audio:playOnce( -- 942
		dedupeKey, -- 942
		track, -- 942
		path, -- 942
		volume, -- 942
		cueId, -- 942
		tick, -- 942
		seq -- 942
	) -- 942
end -- 931
function TowerEndingsPlugin.prototype.syncAudioCues(self, audio, ctx, route) -- 945
	local t = self.seqElapsed -- 946
	local tick = ctx.p.ticks -- 947
	local indoorK = smoothstep(____exports.TOWER_ENDING_TIMINGS.doorOpenSec, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec + 0.5, t) -- 948
	self.loopsActive = true -- 951
	audio:playLoop( -- 952
		"tower_wind_cold", -- 952
		"wind", -- 952
		____exports.TOWER_AUDIO_FILES.windCold, -- 952
		lerp(0.36, 0.14, indoorK), -- 952
		tick -- 952
	) -- 952
	if indoorK > 0.05 then -- 953
		audio:playLoop( -- 954
			"tower_room_warm", -- 954
			"ambience", -- 954
			____exports.TOWER_AUDIO_FILES.roomWarm, -- 954
			lerp(0.06, 0.34, indoorK), -- 954
			tick -- 954
		) -- 954
	end -- 954
	if self.indoorRetryCount == 0 then -- 958
		if t >= ____exports.TOWER_ENDING_TIMINGS.knock1Sec then -- 959
			self:playTowerOnce( -- 960
				audio, -- 960
				"knock1", -- 960
				"sfx", -- 960
				____exports.TOWER_AUDIO_FILES.knock1, -- 960
				0.88, -- 960
				"tower:knock:1", -- 960
				tick -- 960
			) -- 960
		end -- 960
		if t >= ____exports.TOWER_ENDING_TIMINGS.knock2Sec then -- 962
			self:playTowerOnce( -- 963
				audio, -- 963
				"knock2", -- 963
				"sfx", -- 963
				____exports.TOWER_AUDIO_FILES.knock2, -- 963
				0.9, -- 963
				"tower:knock:2", -- 963
				tick -- 963
			) -- 963
		end -- 963
		if t >= ____exports.TOWER_ENDING_TIMINGS.reply1Sec then -- 965
			self:playTowerOnce( -- 966
				audio, -- 966
				"reply1", -- 966
				"sfx", -- 966
				____exports.TOWER_AUDIO_FILES.reply1, -- 966
				0.78, -- 966
				"tower:reply:1", -- 966
				tick -- 966
			) -- 966
		end -- 966
		if t >= 0.5 and not self.npcCuesPlayed.guard_step then -- 968
			self.npcCuesPlayed.guard_step = true -- 969
			audio:playNpcCue( -- 970
				"tower:guard_step", -- 970
				"assets/audio/npc/guard_step.ogg", -- 970
				0.64, -- 970
				0.14, -- 970
				500, -- 970
				"sfx" -- 970
			) -- 970
		end -- 970
		if t >= ____exports.TOWER_ENDING_TIMINGS.reply2Sec then -- 972
			self:playTowerOnce( -- 973
				audio, -- 973
				"reply2", -- 973
				"sfx", -- 973
				____exports.TOWER_AUDIO_FILES.reply2, -- 973
				0.8, -- 973
				"tower:reply:2", -- 973
				tick -- 973
			) -- 973
		end -- 973
		if t >= ____exports.TOWER_ENDING_TIMINGS.doorOpenSec then -- 975
			self:playTowerOnce( -- 976
				audio, -- 976
				"door_open", -- 976
				"sfx", -- 976
				____exports.TOWER_AUDIO_FILES.doorOpen, -- 976
				0.84, -- 976
				"tower:door_open", -- 976
				tick -- 976
			) -- 976
		end -- 976
	end -- 976
	if t >= 1.5 then -- 980
		self:playTowerOnce( -- 981
			audio, -- 981
			"book_open", -- 981
			"sfx", -- 981
			____exports.TOWER_AUDIO_FILES.bookOpen, -- 981
			0.82, -- 981
			"tower:book_open", -- 981
			tick -- 981
		) -- 981
	end -- 981
	if t >= ____exports.TOWER_ENDING_TIMINGS.row1StartSec then -- 983
		self:playTowerOnce( -- 984
			audio, -- 984
			"brush1", -- 984
			"sfx", -- 984
			____exports.TOWER_AUDIO_FILES.brush1, -- 984
			0.8, -- 984
			"tower:brush:row1", -- 984
			tick -- 984
		) -- 984
	end -- 984
	if t >= 4.05 and not self.npcCuesPlayed.pour_bowl then -- 986
		self.npcCuesPlayed.pour_bowl = true -- 987
		audio:playNpcCue( -- 988
			"tower:pour_bowl", -- 988
			"assets/audio/npc/tower_pour_bowl.ogg", -- 988
			0.58, -- 988
			0.24, -- 988
			500, -- 988
			"sfx" -- 988
		) -- 988
	end -- 988
	if route == "child" then -- 991
		if t >= 4.35 then -- 992
			self:playTowerOnce( -- 993
				audio, -- 993
				"f03_line", -- 993
				"voice", -- 993
				____exports.TOWER_AUDIO_FILES.lineXiaomanLamp, -- 993
				0.86, -- 993
				"tower:f03:line_lamp", -- 993
				tick -- 993
			) -- 993
		end -- 993
		if t >= 4.45 then -- 995
			self:playTowerOnce( -- 996
				audio, -- 996
				"f03_bowl", -- 996
				"sfx", -- 996
				____exports.TOWER_AUDIO_FILES.bowlSet, -- 996
				0.8, -- 996
				"tower:bowl_set", -- 996
				tick -- 996
			) -- 996
		end -- 996
		if t >= 5.05 and not self.npcCuesPlayed.window_open then -- 998
			self.npcCuesPlayed.window_open = true -- 999
			audio:playNpcCue( -- 1000
				"tower:window_open", -- 1000
				"assets/audio/npc/tower_window_open.ogg", -- 1000
				0.62, -- 1000
				-0.32, -- 1000
				500, -- 1000
				"sfx" -- 1000
			) -- 1000
		end -- 1000
		if t >= 5.2 then -- 1002
			self:playTowerOnce( -- 1003
				audio, -- 1003
				"f03_lamp", -- 1003
				"sfx", -- 1003
				____exports.TOWER_AUDIO_FILES.lampMove, -- 1003
				0.82, -- 1003
				"tower:f03:lamp_move", -- 1003
				tick -- 1003
			) -- 1003
		end -- 1003
	else -- 1003
		if t >= 4.28 then -- 1006
			self:playTowerOnce( -- 1007
				audio, -- 1007
				"m03_line", -- 1007
				"voice", -- 1007
				____exports.TOWER_AUDIO_FILES.lineZhoushuName, -- 1007
				0.9, -- 1007
				"tower:m03:line_name", -- 1007
				tick -- 1007
			) -- 1007
		end -- 1007
		if t >= 4.62 then -- 1009
			self:playTowerOnce( -- 1010
				audio, -- 1010
				"brush2", -- 1010
				"sfx", -- 1010
				____exports.TOWER_AUDIO_FILES.brush2, -- 1010
				0.82, -- 1010
				"tower:brush:row2", -- 1010
				tick -- 1010
			) -- 1010
		end -- 1010
		if t >= 5.55 then -- 1012
			self:playTowerOnce( -- 1013
				audio, -- 1013
				"m03_needle", -- 1013
				"sfx", -- 1013
				____exports.TOWER_AUDIO_FILES.needlePlace, -- 1013
				0.8, -- 1013
				"tower:m03:needle_place", -- 1013
				tick -- 1013
			) -- 1013
		end -- 1013
		if t >= 6.02 then -- 1015
			self:playTowerOnce( -- 1016
				audio, -- 1016
				"m03_bowl", -- 1016
				"sfx", -- 1016
				____exports.TOWER_AUDIO_FILES.bowlSet, -- 1016
				0.82, -- 1016
				"tower:bowl_set", -- 1016
				tick -- 1016
			) -- 1016
		end -- 1016
	end -- 1016
end -- 945
function TowerEndingsPlugin.prototype.composeSubtitle(self, route) -- 1021
	local t = self.seqElapsed -- 1022
	if t < ____exports.TOWER_ENDING_TIMINGS.reply1Sec then -- 1023
		return "[两下轻敲]  门外厚木上传来两声轻敲。" -- 1024
	end -- 1024
	if t < ____exports.TOWER_ENDING_TIMINGS.doorOpenSec then -- 1026
		return "[门内回敲]  静默一息，门后轻轻回敲两声。" -- 1027
	end -- 1027
	if t < ____exports.TOWER_ENDING_TIMINGS.indoorCutSec then -- 1029
		return route == "child" and "守卒推门提灯，暖光先照见她怀里的红布袋与铜腰牌。" or "守卒推门提灯，周戍牵小满一同跨过门槛。" -- 1030
	end -- 1030
	if t < ____exports.TOWER_ENDING_TIMINGS.row1StartSec then -- 1034
		return route == "child" and "她把红布袋、铜腰牌与纸条摊在案前，守卒展开收籍末页。" or "两人站在值夜室内，守卒摊开收籍末页。" -- 1035
	end -- 1035
	if t < ____exports.TOWER_ENDING_TIMINGS.pivotStartSec then -- 1039
		if route == "child" then -- 1040
			return t < 2.55 and F03_ASK_BROTHER or F03_ANSWER_BROTHER -- 1041
		end -- 1041
		return "守卒蘸墨提笔，在第一行写下「小满」。" -- 1043
	end -- 1043
	if t < ____exports.TOWER_ENDING_TIMINGS.pivotEndSec then -- 1045
		return route == "child" and F03_ANSWER_BROTHER or "笔尖停在第二行上方。" -- 1046
	end -- 1046
	if route == "child" then -- 1048
		if t < 6.7 then -- 1049
			return F03_DIALOGUE -- 1050
		end -- 1050
		return "" -- 1052
	end -- 1052
	if t < 5.45 then -- 1054
		return M03_DIALOGUE -- 1055
	end -- 1055
	if t < 6.85 then -- 1057
		return "守卒写满第二行。小满取下红布袋轻放案上，两只手端起热碗。" -- 1058
	end -- 1058
	return "" -- 1060
end -- 1021
function TowerEndingsPlugin.prototype.drawCutsceneOverlay(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 1065
	local live3D = not self.rehearsalActive and ctx.cam.projection ~= nil and self.activeRoute == "child" -- 1072
	if not self.active then -- 1073
		if not live3D and not self.rehearsalActive and ctx.p.room.key == "tower" and ctx.p.phase == "tower-enter" and self.doorOpenOverlayElapsed >= 0 then -- 1074
			local u = clamp01(self.doorOpenOverlayElapsed / 0.9) -- 1076
			local fade = 1 - smoothstep(0.28, 1, u) -- 1077
			if fade > 0.02 then -- 1078
				local route = self.activeRoute -- 1079
				local openK = smoothstep(0, 0.55, u) -- 1080
				local cx = ctx.uiW * 0.5 -- 1081
				local cy = ctx.uiH * 0.46 -- 1082
				uiDraw:drawRect( -- 1083
					Rect(0, 0, ctx.uiW, ctx.uiH), -- 1083
					Color( -- 1083
						8, -- 1083
						10, -- 1083
						16, -- 1083
						math.floor(145 * fade + 0.5) -- 1083
					) -- 1083
				) -- 1083
				fillRadialGlow( -- 1084
					uiGlow, -- 1085
					cx + 42 * (1 - openK), -- 1086
					cy + 16, -- 1087
					ctx.uiW * (0.26 + 0.18 * openK), -- 1088
					ctx.uiH * (0.34 + 0.16 * openK), -- 1089
					Color( -- 1090
						248, -- 1090
						212, -- 1090
						144, -- 1090
						math.floor(128 * fade + 0.5) -- 1090
					), -- 1090
					Color(220, 154, 72, 0), -- 1091
					18 -- 1092
				) -- 1092
				self:drawMingLantern( -- 1094
					uiInkDraw, -- 1094
					uiGlow, -- 1094
					cx + 66 - openK * 24, -- 1094
					cy + 28, -- 1094
					1.05, -- 1094
					fade * (0.45 + 0.55 * openK), -- 1094
					1 -- 1094
				) -- 1094
				local cap = route == "child" and "守卒推门提灯，探身望向门外。" or "守卒推门提灯，暖光洒向门槛前的兄妹。" -- 1095
				drawSilkVeil( -- 1098
					uiDraw, -- 1098
					uiArt, -- 1098
					"tower_door_open_veil", -- 1098
					cx, -- 1098
					ctx.uiH - 86, -- 1098
					560, -- 1098
					38, -- 1098
					PALETTE.inkWarm, -- 1098
					0.78 * fade, -- 1098
					2 -- 1098
				) -- 1098
				ctx.texts:put( -- 1099
					"sm", -- 1099
					cap, -- 1099
					cx, -- 1099
					ctx.uiH - 86, -- 1099
					toColor(PALETTE.amberCore), -- 1099
					0.5, -- 1099
					0.5, -- 1099
					"Center", -- 1099
					1, -- 1099
					fade, -- 1099
					0.08 -- 1099
				) -- 1099
			end -- 1099
		end -- 1099
		return false -- 1102
	end -- 1102
	local route = self.activeRoute -- 1105
	local t = self.seqElapsed -- 1106
	local lampProg = route == "child" and smoothstep(5.2, 6.75, t) or 0 -- 1107
	local scaled = computeScaledAnchors(ctx.uiW, ctx.uiH, lampProg) -- 1108
	local s = scaled.s -- 1109
	local ox = scaled.ox -- 1110
	local oy = scaled.oy -- 1111
	if live3D then -- 1114
		local barH = math.floor(52 * s + 0.5) -- 1115
		uiInkDraw:drawRect( -- 1116
			Rect(0, ctx.uiH - barH, ctx.uiW, barH), -- 1116
			Color(7, 9, 14, 232) -- 1116
		) -- 1116
		uiInkDraw:drawRect( -- 1117
			Rect(0, 0, ctx.uiW, barH), -- 1117
			Color(7, 9, 14, 232) -- 1117
		) -- 1117
		uiInkDraw:drawSegment( -- 1118
			Vec2(0, ctx.uiH - barH), -- 1118
			Vec2(ctx.uiW, ctx.uiH - barH), -- 1118
			0.8, -- 1118
			toColor(PALETTE.silkDim, 74) -- 1118
		) -- 1118
		uiInkDraw:drawSegment( -- 1119
			Vec2(0, barH), -- 1119
			Vec2(ctx.uiW, barH), -- 1119
			0.8, -- 1119
			toColor(PALETTE.silkDim, 74) -- 1119
		) -- 1119
		self:drawDialogueSubtitle( -- 1120
			uiDraw, -- 1120
			uiInkDraw, -- 1120
			uiArt, -- 1120
			ctx, -- 1120
			route, -- 1120
			s, -- 1120
			barH -- 1120
		) -- 1120
		return true -- 1121
	end -- 1121
	uiDraw:drawRect( -- 1125
		Rect(0, 0, ctx.uiW, ctx.uiH), -- 1125
		Color(8, 10, 16, 255) -- 1125
	) -- 1125
	if t < ____exports.TOWER_ENDING_TIMINGS.indoorCutSec then -- 1127
		self:drawAct1PorchAndDoor( -- 1129
			uiDraw, -- 1129
			uiInkDraw, -- 1129
			uiArt, -- 1129
			uiGlow, -- 1129
			ctx, -- 1129
			route, -- 1129
			s, -- 1129
			ox, -- 1129
			oy -- 1129
		) -- 1129
		local fadeOut = smoothstep(1.22, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec, t) -- 1131
		if fadeOut > 0.01 then -- 1132
			uiInkDraw:drawRect( -- 1133
				Rect(0, 0, ctx.uiW, ctx.uiH), -- 1133
				Color( -- 1133
					8, -- 1133
					10, -- 1133
					16, -- 1133
					math.floor(230 * fadeOut + 0.5) -- 1133
				) -- 1133
			) -- 1133
		end -- 1133
	else -- 1133
		self:drawAct2And3Guardroom( -- 1137
			uiDraw, -- 1137
			uiInkDraw, -- 1137
			uiArt, -- 1137
			uiGlow, -- 1137
			ctx, -- 1137
			route, -- 1137
			lampProg, -- 1137
			s, -- 1137
			ox, -- 1137
			oy -- 1137
		) -- 1137
		local fadeIn = 1 - smoothstep(____exports.TOWER_ENDING_TIMINGS.indoorCutSec, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec + 0.24, t) -- 1138
		if fadeIn > 0.01 then -- 1139
			uiInkDraw:drawRect( -- 1140
				Rect(0, 0, ctx.uiW, ctx.uiH), -- 1140
				Color( -- 1140
					8, -- 1140
					10, -- 1140
					16, -- 1140
					math.floor(220 * fadeIn + 0.5) -- 1140
				) -- 1140
			) -- 1140
		end -- 1140
	end -- 1140
	local barH = math.floor(____exports.TOWER_SHOT_LAYOUT.letterboxH * s + 0.5) -- 1145
	uiInkDraw:drawRect( -- 1146
		Rect(0, ctx.uiH - barH, ctx.uiW, barH), -- 1146
		Color(7, 9, 14, 248) -- 1146
	) -- 1146
	uiInkDraw:drawRect( -- 1147
		Rect(0, 0, ctx.uiW, barH), -- 1147
		Color(7, 9, 14, 248) -- 1147
	) -- 1147
	uiInkDraw:drawSegment( -- 1148
		Vec2(0, ctx.uiH - barH), -- 1148
		Vec2(ctx.uiW, ctx.uiH - barH), -- 1148
		0.9, -- 1148
		toColor(PALETTE.silkDim, 82) -- 1148
	) -- 1148
	uiInkDraw:drawSegment( -- 1149
		Vec2(0, barH), -- 1149
		Vec2(ctx.uiW, barH), -- 1149
		0.9, -- 1149
		toColor(PALETTE.silkDim, 82) -- 1149
	) -- 1149
	self:drawDialogueSubtitle( -- 1152
		uiDraw, -- 1152
		uiInkDraw, -- 1152
		uiArt, -- 1152
		ctx, -- 1152
		route, -- 1152
		s, -- 1152
		barH -- 1152
	) -- 1152
	return true -- 1154
end -- 1065
function TowerEndingsPlugin.prototype.drawAct1PorchAndDoor(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, route, s, ox, oy) -- 1159
	local t = self.seqElapsed -- 1170
	local isLowpoly = route == "child" -- 1171
	local openK = smoothstep(____exports.TOWER_ENDING_TIMINGS.doorOpenSec, 1.24, t) -- 1172
	local doorCx = ox + ____exports.TOWER_SHOT_LAYOUT.doorCenterX * s -- 1173
	local threshY = oy + ____exports.TOWER_SHOT_LAYOUT.thresholdY * s -- 1174
	local doorW = ____exports.TOWER_SHOT_LAYOUT.doorW * s -- 1175
	local doorH = ____exports.TOWER_SHOT_LAYOUT.doorH * s -- 1176
	local doorL = doorCx - doorW * 0.5 -- 1177
	local doorR = doorCx + doorW * 0.5 -- 1178
	local k1Pulse = math.exp(-((t - ____exports.TOWER_ENDING_TIMINGS.knock1Sec) / 0.055) ^ 2) -- 1181
	local k2Pulse = math.exp(-((t - ____exports.TOWER_ENDING_TIMINGS.knock2Sec) / 0.055) ^ 2) -- 1182
	local r1Pulse = math.exp(-((t - ____exports.TOWER_ENDING_TIMINGS.reply1Sec) / 0.06) ^ 2) -- 1183
	local r2Pulse = math.exp(-((t - ____exports.TOWER_ENDING_TIMINGS.reply2Sec) / 0.06) ^ 2) -- 1184
	local doorShakeX = (k1Pulse + k2Pulse) * 2.4 * s * math.sin(t * 95) + (r1Pulse + r2Pulse) * 1.4 * s * math.sin(t * 80) -- 1185
	if isLowpoly then -- 1188
		local light = lerpLightRig(TOWER_COLD_DAWN_LIGHT, TOWER_WEST_LAMP_LIGHT, openK * 0.62) -- 1190
		fillVGradRect( -- 1191
			uiDraw, -- 1192
			0, -- 1192
			0, -- 1192
			ctx.uiW, -- 1192
			ctx.uiH, -- 1192
			Color(12, 16, 26, 255), -- 1193
			Color(20, 28, 44, 255) -- 1194
		) -- 1194
		local wallCol = shadeSurface( -- 1197
			MING_MATERIALS.mingBrickDark.base, -- 1197
			vec3(0, 0, -1), -- 1197
			24, -- 1197
			1, -- 1197
			light, -- 1197
			MING_MATERIALS.mingBrickDark -- 1197
		) -- 1197
		local jambCol = shadeSurface( -- 1198
			MING_MATERIALS.mingBrick.base, -- 1198
			vec3(0.75, 0.15, -0.64), -- 1198
			10, -- 1198
			1, -- 1198
			light, -- 1198
			MING_MATERIALS.mingBrick -- 1198
		) -- 1198
		local jambRCol = shadeSurface( -- 1199
			MING_MATERIALS.mingBrick.base, -- 1199
			vec3(-0.75, 0.15, -0.64), -- 1199
			10, -- 1199
			1, -- 1199
			light, -- 1199
			MING_MATERIALS.mingBrick -- 1199
		) -- 1199
		local lintelCol = shadeSurface( -- 1200
			MING_MATERIALS.mingStoneStep.base, -- 1200
			vec3(0, -0.55, -0.83), -- 1200
			6, -- 1200
			1, -- 1200
			light, -- 1200
			MING_MATERIALS.mingStoneStep -- 1200
		) -- 1200
		local stepCol = shadeSurface( -- 1201
			MING_MATERIALS.mingStoneStep.base, -- 1201
			vec3(0, 0.92, -0.39), -- 1201
			0, -- 1201
			1, -- 1201
			light, -- 1201
			MING_MATERIALS.mingStoneStep -- 1201
		) -- 1201
		uiDraw:drawRect( -- 1203
			Rect(0, threshY, doorL - 26 * s, ctx.uiH - threshY), -- 1203
			toColor(wallCol) -- 1203
		) -- 1203
		uiDraw:drawRect( -- 1204
			Rect(doorR + 26 * s, threshY, ctx.uiW - (doorR + 26 * s), ctx.uiH - threshY), -- 1204
			toColor(wallCol) -- 1204
		) -- 1204
		uiDraw:drawPolygon( -- 1206
			{ -- 1206
				Vec2(doorL - 26 * s, threshY), -- 1207
				Vec2(doorL, threshY + 12 * s), -- 1208
				Vec2(doorL, threshY + doorH - 8 * s), -- 1209
				Vec2(doorL - 26 * s, threshY + doorH + 18 * s) -- 1210
			}, -- 1210
			toColor(jambCol), -- 1211
			1, -- 1211
			toColor(PALETTE.silkDim, 68) -- 1211
		) -- 1211
		uiDraw:drawPolygon( -- 1212
			{ -- 1212
				Vec2(doorR + 26 * s, threshY), -- 1213
				Vec2(doorR, threshY + 12 * s), -- 1214
				Vec2(doorR, threshY + doorH - 8 * s), -- 1215
				Vec2(doorR + 26 * s, threshY + doorH + 18 * s) -- 1216
			}, -- 1216
			toColor(jambRCol), -- 1217
			1, -- 1217
			toColor(PALETTE.silkDim, 68) -- 1217
		) -- 1217
		uiDraw:drawPolygon( -- 1219
			{ -- 1219
				Vec2(doorL - 44 * s, threshY + doorH + 18 * s), -- 1220
				Vec2(doorR + 44 * s, threshY + doorH + 18 * s), -- 1221
				Vec2(doorR + 58 * s, threshY + doorH + 92 * s), -- 1222
				Vec2(doorL - 58 * s, threshY + doorH + 92 * s) -- 1223
			}, -- 1223
			toColor(lintelCol), -- 1224
			1.1, -- 1224
			toColor(STONE_EDGE_FALLBACK, 130) -- 1224
		) -- 1224
		uiDraw:drawRect( -- 1226
			Rect(0, 0, ctx.uiW, threshY), -- 1226
			Color(16, 20, 30, 255) -- 1226
		) -- 1226
		uiDraw:drawPolygon( -- 1227
			{ -- 1227
				Vec2(doorL - 58 * s, threshY - 20 * s), -- 1228
				Vec2(doorR + 58 * s, threshY - 20 * s), -- 1229
				Vec2(doorR + 28 * s, threshY + 12 * s), -- 1230
				Vec2(doorL - 28 * s, threshY + 12 * s) -- 1231
			}, -- 1231
			toColor(stepCol), -- 1232
			1, -- 1232
			toColor(STONE_EDGE_FALLBACK, 150) -- 1232
		) -- 1232
		uiDraw:drawPolygon( -- 1234
			{ -- 1234
				Vec2(0, 0), -- 1235
				Vec2(142 * s, 0), -- 1236
				Vec2(114 * s, ctx.uiH), -- 1237
				Vec2(0, ctx.uiH) -- 1238
			}, -- 1238
			Color(10, 14, 22, 220) -- 1239
		) -- 1239
		uiDraw:drawPolygon( -- 1240
			{ -- 1240
				Vec2(ctx.uiW - 142 * s, 0), -- 1241
				Vec2(ctx.uiW, 0), -- 1242
				Vec2(ctx.uiW, ctx.uiH), -- 1243
				Vec2(ctx.uiW - 114 * s, ctx.uiH) -- 1244
			}, -- 1244
			Color(10, 14, 22, 220) -- 1245
		) -- 1245
	else -- 1245
		fillVGradRect( -- 1248
			uiDraw, -- 1249
			0, -- 1249
			0, -- 1249
			ctx.uiW, -- 1249
			ctx.uiH, -- 1249
			Color(18, 22, 32, 255), -- 1250
			Color(32, 38, 52, 255) -- 1251
		) -- 1251
		uiDraw:drawPolygon( -- 1254
			{ -- 1254
				Vec2(0, threshY), -- 1255
				Vec2(doorL, threshY), -- 1256
				Vec2(doorL, threshY + 188 * s), -- 1257
				Vec2(doorL * 0.55, threshY + 230 * s), -- 1258
				Vec2(doorL * 0.22, threshY + 172 * s), -- 1259
				Vec2(0, threshY + 196 * s) -- 1260
			}, -- 1260
			Color(26, 30, 40, 235) -- 1261
		) -- 1261
		uiDraw:drawPolygon( -- 1262
			{ -- 1262
				Vec2(doorR, threshY), -- 1263
				Vec2(ctx.uiW, threshY), -- 1264
				Vec2(ctx.uiW, threshY + 218 * s), -- 1265
				Vec2(doorR + (ctx.uiW - doorR) * 0.56, threshY + 248 * s), -- 1266
				Vec2(doorR, threshY + 178 * s) -- 1267
			}, -- 1267
			Color(26, 30, 40, 235) -- 1268
		) -- 1268
		uiDraw:drawRect( -- 1270
			Rect(0, threshY, doorL, ctx.uiH - threshY), -- 1270
			Color(54, 56, 62, 255), -- 1270
			1, -- 1270
			Color(88, 90, 96, 155) -- 1270
		) -- 1270
		uiDraw:drawRect( -- 1271
			Rect(doorR, threshY, ctx.uiW - doorR, ctx.uiH - threshY), -- 1271
			Color(54, 56, 62, 255), -- 1271
			1, -- 1271
			Color(88, 90, 96, 155) -- 1271
		) -- 1271
		uiDraw:drawRect( -- 1272
			Rect(doorL - 28 * s, threshY + doorH, doorW + 56 * s, 68 * s), -- 1272
			Color(72, 68, 62, 255), -- 1272
			1, -- 1272
			Color(124, 114, 100, 175) -- 1272
		) -- 1272
		local row = 0 -- 1273
		do -- 1273
			row = 0 -- 1274
			while row < 10 do -- 1274
				local by = threshY + row * 46 * s -- 1275
				uiDraw:drawSegment( -- 1276
					Vec2(0, by), -- 1276
					Vec2(doorL, by), -- 1276
					1, -- 1276
					Color(34, 36, 42, 175) -- 1276
				) -- 1276
				uiDraw:drawSegment( -- 1277
					Vec2(doorR, by), -- 1277
					Vec2(ctx.uiW, by), -- 1277
					1, -- 1277
					Color(34, 36, 42, 175) -- 1277
				) -- 1277
				local stag = row % 2 * 34 * s -- 1278
				local col = 0 -- 1279
				do -- 1279
					col = 0 -- 1280
					while col < 7 do -- 1280
						local lx = stag + col * 68 * s -- 1281
						if lx > 4 * s and lx < doorL - 4 * s then -- 1282
							uiDraw:drawSegment( -- 1283
								Vec2(lx, by), -- 1283
								Vec2(lx, by + 46 * s), -- 1283
								0.9, -- 1283
								Color(36, 38, 44, 130) -- 1283
							) -- 1283
						end -- 1283
						local rx = doorR + stag + col * 68 * s -- 1285
						if rx > doorR + 4 * s and rx < ctx.uiW - 4 * s then -- 1286
							uiDraw:drawSegment( -- 1287
								Vec2(rx, by), -- 1287
								Vec2(rx, by + 46 * s), -- 1287
								0.9, -- 1287
								Color(36, 38, 44, 130) -- 1287
							) -- 1287
						end -- 1287
						col = col + 1 -- 1280
					end -- 1280
				end -- 1280
				row = row + 1 -- 1274
			end -- 1274
		end -- 1274
		uiDraw:drawRect( -- 1292
			Rect(0, 0, ctx.uiW, threshY), -- 1292
			Color(28, 26, 28, 255) -- 1292
		) -- 1292
		uiDraw:drawRect( -- 1293
			Rect(doorL - 36 * s, threshY - 12 * s, doorW + 72 * s, 22 * s), -- 1293
			Color(96, 94, 92, 255), -- 1293
			1, -- 1293
			Color(156, 152, 144, 175) -- 1293
		) -- 1293
	end -- 1293
	uiArt:tryPlacePath( -- 1297
		"assets/art/tex_diorama_ming.clip|ming_brick", -- 1297
		"fe05_porch_wall_l", -- 1297
		doorL * 0.5, -- 1297
		threshY + (ctx.uiH - threshY) * 0.5, -- 1297
		math.max(12, doorL), -- 1297
		math.max(12, ctx.uiH - threshY), -- 1297
		{ -- 1297
			color = isLowpoly and Color(86, 98, 114, 255) or Color(118, 114, 110, 255), -- 1298
			opacity = 0.42, -- 1299
			smooth = true, -- 1300
			layer = 0 -- 1301
		} -- 1301
	) -- 1301
	uiArt:tryPlacePath( -- 1303
		"assets/art/tex_diorama_ming.clip|ming_brick", -- 1303
		"fe05_porch_wall_r", -- 1303
		doorR + (ctx.uiW - doorR) * 0.5, -- 1303
		threshY + (ctx.uiH - threshY) * 0.5, -- 1303
		math.max(12, ctx.uiW - doorR), -- 1303
		math.max(12, ctx.uiH - threshY), -- 1303
		{ -- 1303
			color = isLowpoly and Color(86, 98, 114, 255) or Color(118, 114, 110, 255), -- 1304
			opacity = 0.42, -- 1305
			smooth = true, -- 1306
			layer = 0 -- 1307
		} -- 1307
	) -- 1307
	local innerWarm = 0.22 + openK * 0.78 + (r1Pulse + r2Pulse) * 0.14 -- 1311
	fillVGradRect( -- 1312
		uiDraw, -- 1313
		doorL, -- 1313
		threshY + 8 * s, -- 1313
		doorW, -- 1313
		doorH - 8 * s, -- 1313
		Color( -- 1314
			46, -- 1314
			32, -- 1314
			20, -- 1314
			math.floor(255 * math.min(1, innerWarm + 0.15) + 0.5) -- 1314
		), -- 1314
		Color( -- 1315
			118, -- 1315
			82, -- 1315
			42, -- 1315
			math.floor(255 * math.min(1, innerWarm) + 0.5) -- 1315
		) -- 1315
	) -- 1315
	local leafW = math.max(26 * s, doorW * (1 - openK * 0.76)) -- 1319
	local leafX = doorL + doorShakeX * (1 - openK) -- 1320
	if not uiArt:tryPlacePath( -- 1321
		"assets/art/cutscene_story_parts.clip|tower_porch_door", -- 1322
		"fe05_porch_door_leaf", -- 1323
		leafX + leafW * 0.5, -- 1324
		threshY + 10 * s, -- 1325
		leafW, -- 1326
		doorH - 12 * s, -- 1327
		{ -- 1328
			anchorX = 0.5, -- 1329
			anchorY = 0, -- 1330
			color = isLowpoly and Color(204, 212, 224, 255) or Color(238, 228, 214, 255), -- 1331
			opacity = 0.98, -- 1332
			smooth = true, -- 1333
			layer = 1 -- 1334
		} -- 1334
	) then -- 1334
		local woodCol = isLowpoly and toColor(shadeSurface( -- 1337
			MING_MATERIALS.mingTimberDark.base, -- 1338
			vec3(-0.2, 0.25, -0.95), -- 1338
			4, -- 1338
			1, -- 1338
			TOWER_WEST_LAMP_LIGHT, -- 1338
			MING_MATERIALS.mingTimberDark -- 1338
		)) or Color(76, 54, 38, 255) -- 1339
		uiDraw:drawRect( -- 1340
			Rect(leafX, threshY + 12 * s, leafW, doorH - 14 * s), -- 1341
			woodCol, -- 1342
			1.4, -- 1343
			Color(138, 106, 74, 185) -- 1344
		) -- 1344
	end -- 1344
	local seamGlowA = math.floor(92 + openK * 145 + (r1Pulse + r2Pulse) * 48 + 0.5) -- 1349
	fillRadialGlow( -- 1350
		uiGlow, -- 1351
		doorCx + openK * 24 * s, -- 1351
		threshY + 14 * s, -- 1351
		(92 + openK * 120) * s, -- 1352
		(26 + openK * 58) * s, -- 1352
		Color( -- 1353
			246, -- 1353
			204, -- 1353
			134, -- 1353
			math.min(220, seamGlowA) -- 1353
		), -- 1353
		Color(220, 156, 72, 0), -- 1354
		18 -- 1355
	) -- 1355
	local kx = ox + ____exports.TOWER_SHOT_LAYOUT.knockHandX * s -- 1359
	local ky = oy + ____exports.TOWER_SHOT_LAYOUT.knockHandY * s -- 1360
	if k1Pulse > 0.08 or k2Pulse > 0.08 then -- 1361
		local amp = math.max(k1Pulse, k2Pulse) -- 1362
		local r = (18 + (1 - amp) * 34) * s -- 1363
		strokeEllipse( -- 1364
			uiInkDraw, -- 1364
			kx + 24 * s, -- 1364
			ky, -- 1364
			r, -- 1364
			r * 0.85, -- 1364
			1.8 * s, -- 1364
			toColor( -- 1364
				PALETTE.amberCore, -- 1364
				math.floor(210 * amp + 0.5) -- 1364
			), -- 1364
			24 -- 1364
		) -- 1364
	end -- 1364
	if r1Pulse > 0.08 or r2Pulse > 0.08 then -- 1366
		local amp = math.max(r1Pulse, r2Pulse) -- 1367
		local r = (24 + (1 - amp) * 42) * s -- 1368
		strokeEllipse( -- 1369
			uiInkDraw, -- 1369
			doorCx + 30 * s, -- 1369
			ky + 16 * s, -- 1369
			r, -- 1369
			r * 0.9, -- 1369
			1.6 * s, -- 1369
			toColor( -- 1369
				PALETTE.amber, -- 1369
				math.floor(185 * amp + 0.5) -- 1369
			), -- 1369
			24 -- 1369
		) -- 1369
	end -- 1369
	if openK > 0.05 then -- 1373
		local lanX = ox + ____exports.TOWER_SHOT_LAYOUT.doorLanternX * s + (1 - openK) * 42 * s -- 1374
		local lanY = oy + ____exports.TOWER_SHOT_LAYOUT.doorLanternY * s -- 1375
		uiInkDraw:drawPolygon( -- 1377
			{ -- 1377
				Vec2(lanX + 76 * s, lanY + 42 * s), -- 1378
				Vec2(lanX + 12 * s, lanY + 34 * s), -- 1379
				Vec2(lanX + 8 * s, lanY + 12 * s), -- 1380
				Vec2(lanX + 78 * s, lanY + 12 * s) -- 1381
			}, -- 1381
			Color( -- 1382
				54, -- 1382
				48, -- 1382
				44, -- 1382
				math.floor(240 * openK + 0.5) -- 1382
			), -- 1382
			1, -- 1382
			Color( -- 1382
				98, -- 1382
				86, -- 1382
				74, -- 1382
				math.floor(180 * openK + 0.5) -- 1382
			) -- 1382
		) -- 1382
		self:drawMingLantern( -- 1383
			uiInkDraw, -- 1383
			uiGlow, -- 1383
			lanX, -- 1383
			lanY - 14 * s, -- 1383
			1.08 * s, -- 1383
			openK, -- 1383
			1 -- 1383
		) -- 1383
		fillRadialGlow( -- 1385
			uiGlow, -- 1386
			kx + 12 * s, -- 1386
			ky - 14 * s, -- 1386
			148 * s, -- 1387
			128 * s, -- 1387
			Color( -- 1388
				246, -- 1388
				208, -- 1388
				142, -- 1388
				math.floor(98 * openK + 0.5) -- 1388
			), -- 1388
			Color(232, 174, 92, 0), -- 1389
			18 -- 1390
		) -- 1390
	end -- 1390
	local stepInX = openK * 44 * s -- 1395
	local xiaomanX = doorCx - 66 * s + stepInX -- 1396
	local xiaomanY = threshY - 2 * s -- 1397
	uiDraw:drawEllipse( -- 1399
		Vec2(xiaomanX, xiaomanY + 2 * s), -- 1399
		34 * s, -- 1399
		8 * s, -- 1399
		Color(4, 6, 12, 190) -- 1399
	) -- 1399
	local childSlot = (k1Pulse > 0.25 or k2Pulse > 0.25) and "child_knock" or (openK > 0.45 and "child_offer" or "child_idle") -- 1400
	uiArt:tryPlace( -- 1401
		childSlot, -- 1401
		"fe05_porch_child", -- 1401
		xiaomanX, -- 1401
		xiaomanY, -- 1401
		96 * s, -- 1401
		131 * s, -- 1401
		{facing = 1, opacity = 0.98, layer = 2} -- 1401
	) -- 1401
	if openK > 0.15 then -- 1405
		local wristX = xiaomanX + 22 * s -- 1406
		local wristY = xiaomanY + 76 * s -- 1407
		uiInkDraw:drawRect( -- 1408
			Rect(wristX - 7 * s, wristY - 5 * s, 14 * s, 11 * s), -- 1409
			Color( -- 1410
				142, -- 1410
				118, -- 1410
				84, -- 1410
				math.floor(245 * openK + 0.5) -- 1410
			), -- 1410
			1, -- 1411
			Color( -- 1412
				222, -- 1412
				192, -- 1412
				128, -- 1412
				math.floor(235 * openK + 0.5) -- 1412
			) -- 1412
		) -- 1412
		uiInkDraw:drawSegment( -- 1414
			Vec2(wristX - 8 * s, wristY), -- 1415
			Vec2(wristX + 8 * s, wristY + 2 * s), -- 1416
			2 * s, -- 1417
			toColor( -- 1418
				CUFF_PALETTE.childCord, -- 1418
				math.floor(240 * openK + 0.5) -- 1418
			) -- 1418
		) -- 1418
	end -- 1418
	if route == "soldier" then -- 1422
		local zhouX = xiaomanX - 72 * s -- 1424
		local zhouY = threshY - 2 * s -- 1425
		uiDraw:drawEllipse( -- 1426
			Vec2(zhouX, zhouY + 2 * s), -- 1426
			42 * s, -- 1426
			9 * s, -- 1426
			Color(4, 6, 12, 190) -- 1426
		) -- 1426
		uiArt:tryPlace( -- 1427
			"soldier_idle", -- 1427
			"fe05_porch_soldier", -- 1427
			zhouX, -- 1427
			zhouY, -- 1427
			146 * s, -- 1427
			206 * s, -- 1427
			{facing = 1, opacity = 0.98, layer = 2} -- 1427
		) -- 1427
		local handMidX = (zhouX + xiaomanX) * 0.5 + 4 * s -- 1431
		local handMidY = threshY + 66 * s -- 1432
		uiInkDraw:drawSegment( -- 1433
			Vec2(zhouX + 20 * s, threshY + 106 * s), -- 1434
			Vec2(handMidX - 2 * s, handMidY), -- 1435
			6.2 * s, -- 1436
			toColor(CUFF_PALETTE.indigoBase, 245) -- 1437
		) -- 1437
		uiInkDraw:drawSegment( -- 1439
			Vec2(handMidX - 9 * s, handMidY + 9 * s), -- 1440
			Vec2(handMidX - 3 * s, handMidY + 13 * s), -- 1441
			1.9 * s, -- 1442
			toColor(CUFF_PALETTE.stitchThread, 240) -- 1443
		) -- 1443
		uiInkDraw:drawSegment( -- 1445
			Vec2(xiaomanX - 14 * s, threshY + 78 * s), -- 1446
			Vec2(handMidX + 2 * s, handMidY), -- 1447
			4.8 * s, -- 1448
			toColor(CUFF_PALETTE.childSleeve, 245) -- 1449
		) -- 1449
		uiInkDraw:drawDot( -- 1451
			Vec2(handMidX, handMidY), -- 1451
			4.8 * s, -- 1451
			toColor(CUFF_PALETTE.skinLight, 245) -- 1451
		) -- 1451
	end -- 1451
end -- 1159
function TowerEndingsPlugin.prototype.drawAct2And3Guardroom(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, route, lampProg, s, ox, oy) -- 1457
	local t = self.seqElapsed -- 1469
	local isLowpoly = route == "child" -- 1470
	local deskY = oy + ____exports.TOWER_SHOT_LAYOUT.deskTopY * s -- 1471
	local ____isLowpoly_13 -- 1474
	if isLowpoly then -- 1474
		____isLowpoly_13 = self:drawF03LowpolyRoomAndWindow( -- 1475
			uiDraw, -- 1475
			uiArt, -- 1475
			uiGlow, -- 1475
			ctx, -- 1475
			lampProg, -- 1475
			s, -- 1475
			ox, -- 1475
			oy -- 1475
		) -- 1475
	else -- 1475
		____isLowpoly_13 = self:drawM03PixelRoomAndWindow( -- 1476
			uiDraw, -- 1476
			uiArt, -- 1476
			uiGlow, -- 1476
			ctx, -- 1476
			s, -- 1476
			ox, -- 1476
			oy -- 1476
		) -- 1476
	end -- 1476
	local paintedRoomOk = ____isLowpoly_13 -- 1474
	if not paintedRoomOk then -- 1479
		local deskTopCol = isLowpoly and toColor(shadeSurface( -- 1480
			MING_MATERIALS.mingTimber.base, -- 1482
			vec3(-0.25, 0.9, -0.35), -- 1483
			0, -- 1484
			1, -- 1485
			lerpLightRig(TOWER_COLD_DAWN_LIGHT, TOWER_WEST_LAMP_LIGHT, lampProg), -- 1486
			MING_MATERIALS.mingTimber -- 1487
		)) or Color(86, 60, 42, 255) -- 1489
		local deskFrontCol = isLowpoly and toColor(shadeSurface( -- 1490
			MING_MATERIALS.mingTimberDark.base, -- 1492
			vec3(0, 0.1, -0.99), -- 1493
			-4, -- 1494
			1, -- 1495
			lerpLightRig(TOWER_COLD_DAWN_LIGHT, TOWER_WEST_LAMP_LIGHT, lampProg), -- 1496
			MING_MATERIALS.mingTimberDark -- 1497
		)) or Color(52, 36, 26, 255) -- 1499
		uiDraw:drawPolygon( -- 1500
			{ -- 1500
				Vec2(0, deskY - 120 * s), -- 1501
				Vec2(ctx.uiW, deskY - 120 * s), -- 1502
				Vec2(ctx.uiW, deskY + 42 * s), -- 1503
				Vec2(0, deskY + 42 * s) -- 1504
			}, -- 1504
			deskTopCol -- 1505
		) -- 1505
		uiDraw:drawRect( -- 1506
			Rect(0, 0, ctx.uiW, deskY - 118 * s), -- 1506
			deskFrontCol -- 1506
		) -- 1506
		local inkX = ox + ____exports.TOWER_SHOT_LAYOUT.inkstoneX * s -- 1507
		local inkY = oy + ____exports.TOWER_SHOT_LAYOUT.inkstoneY * s -- 1508
		uiDraw:drawPolygon( -- 1509
			{ -- 1509
				Vec2(inkX - 38 * s, inkY - 18 * s), -- 1510
				Vec2(inkX + 38 * s, inkY - 18 * s), -- 1511
				Vec2(inkX + 32 * s, inkY + 18 * s), -- 1512
				Vec2(inkX - 32 * s, inkY + 18 * s) -- 1513
			}, -- 1513
			Color(38, 44, 52, 255), -- 1514
			1.2, -- 1514
			Color(96, 106, 118, 185) -- 1514
		) -- 1514
	end -- 1514
	local lx = isLowpoly and ox + lerp(____exports.TOWER_SHOT_LAYOUT.lampDeskX, ____exports.TOWER_SHOT_LAYOUT.lampWindowX, lampProg) * s or ox + ____exports.TOWER_SHOT_LAYOUT.lampDeskX * s -- 1518
	local ly = isLowpoly and oy + (lerp(____exports.TOWER_SHOT_LAYOUT.lampDeskY, ____exports.TOWER_SHOT_LAYOUT.lampWindowY, lampProg) + math.sin(math.pi * lampProg) * 34) * s or oy + ____exports.TOWER_SHOT_LAYOUT.lampDeskY * s -- 1521
	local lampWarmth = isLowpoly and 0.45 + 0.55 * lampProg or 0.92 -- 1524
	if not paintedRoomOk then -- 1525
		self:drawMingLantern( -- 1526
			uiInkDraw, -- 1526
			uiGlow, -- 1526
			lx, -- 1526
			ly, -- 1526
			1.02 * s, -- 1526
			1, -- 1526
			lampWarmth -- 1526
		) -- 1526
	elseif isLowpoly then -- 1527
		local moveVis = lampProg < 0.92 and 1 - smoothstep(0.75, 0.96, lampProg) or 0 -- 1529
		if moveVis > 0.03 then -- 1530
			self:drawMingLantern( -- 1531
				uiInkDraw, -- 1531
				uiGlow, -- 1531
				lx, -- 1531
				ly, -- 1531
				0.92 * s, -- 1531
				moveVis * 0.92, -- 1531
				lampWarmth -- 1531
			) -- 1531
		end -- 1531
		local flicker = 0.92 + 0.08 * math.sin(self.animTime * 7.2) -- 1533
		fillRadialGlow( -- 1534
			uiGlow, -- 1535
			lx, -- 1536
			ly + 4 * s, -- 1537
			118 * s * flicker * (0.65 + 0.45 * lampProg), -- 1538
			118 * s * flicker * (0.65 + 0.45 * lampProg), -- 1539
			Color( -- 1540
				250, -- 1540
				208, -- 1540
				132, -- 1540
				math.floor((78 + 56 * lampProg) * flicker + 0.5) -- 1540
			), -- 1540
			Color(228, 162, 74, 0), -- 1541
			16 -- 1542
		) -- 1542
	else -- 1542
		local flicker = 0.92 + 0.08 * math.sin(self.animTime * 6.8) -- 1546
		fillRadialGlow( -- 1547
			uiGlow, -- 1548
			ox + 266 * s, -- 1549
			oy + 272 * s, -- 1550
			148 * s * flicker, -- 1551
			138 * s * flicker, -- 1552
			Color( -- 1553
				252, -- 1553
				212, -- 1553
				138, -- 1553
				math.floor(88 * flicker + 0.5) -- 1553
			), -- 1553
			Color(232, 168, 76, 0), -- 1554
			16 -- 1555
		) -- 1555
	end -- 1555
	if isLowpoly and lampProg > 0.04 then -- 1560
		local beamA = math.floor(62 * lampProg + 0.5) -- 1561
		fillGradQuad( -- 1562
			uiGlow, -- 1563
			lx + 10 * s, -- 1564
			ly + 30 * s, -- 1564
			Color(248, 206, 134, beamA), -- 1564
			lx + 10 * s, -- 1565
			ly - 32 * s, -- 1565
			Color( -- 1565
				248, -- 1565
				206, -- 1565
				134, -- 1565
				math.floor(beamA * 0.72 + 0.5) -- 1565
			), -- 1565
			ox + (____exports.TOWER_SHOT_LAYOUT.bookX + ____exports.TOWER_SHOT_LAYOUT.bookW * 0.92) * s, -- 1566
			oy + (____exports.TOWER_SHOT_LAYOUT.row2Y - 58) * s, -- 1566
			Color(242, 198, 124, 0), -- 1566
			ox + (____exports.TOWER_SHOT_LAYOUT.bookX + ____exports.TOWER_SHOT_LAYOUT.bookW * 0.85) * s, -- 1567
			oy + (____exports.TOWER_SHOT_LAYOUT.row1Y + 48) * s, -- 1567
			Color(242, 198, 124, 0) -- 1567
		) -- 1567
	end -- 1567
	local bookReveal = smoothstep(____exports.TOWER_ENDING_TIMINGS.indoorCutSec, 1.85, t) -- 1572
	if bookReveal > 0.02 then -- 1573
		self:drawRegisterBook( -- 1574
			uiDraw, -- 1574
			uiInkDraw, -- 1574
			uiArt, -- 1574
			uiGlow, -- 1574
			ctx, -- 1574
			route, -- 1574
			bookReveal, -- 1574
			lampProg, -- 1574
			s, -- 1574
			ox, -- 1574
			oy -- 1574
		) -- 1574
	end -- 1574
	self:drawDeskPropsAndBowl( -- 1578
		uiDraw, -- 1578
		uiInkDraw, -- 1578
		uiArt, -- 1578
		uiGlow, -- 1578
		ctx, -- 1578
		route, -- 1578
		s, -- 1578
		ox, -- 1578
		oy -- 1578
	) -- 1578
end -- 1457
function TowerEndingsPlugin.prototype.drawF03LowpolyRoomAndWindow(self, uiDraw, uiArt, uiGlow, ctx, lampProg, s, ox, oy) -- 1581
	local scaleCover = math.max(ctx.uiW / 960, ctx.uiH / 540) -- 1591
	local imgW = 960 * scaleCover -- 1592
	local imgH = 540 * scaleCover -- 1593
	local placedCold = uiArt:tryPlacePath( -- 1594
		"assets/art/cg_tower_desk_cold.png", -- 1595
		"fe05_f03_bg_cold", -- 1596
		ctx.uiW * 0.5, -- 1597
		ctx.uiH * 0.5, -- 1598
		imgW, -- 1599
		imgH, -- 1600
		{ -- 1601
			anchorX = 0.5, -- 1602
			anchorY = 0.5, -- 1603
			color = Color( -- 1604
				math.floor(212 + 43 * lampProg + 0.5), -- 1605
				math.floor(220 + 22 * lampProg + 0.5), -- 1606
				math.floor(238 - 36 * lampProg + 0.5), -- 1607
				255 -- 1608
			), -- 1608
			opacity = 1, -- 1610
			smooth = true, -- 1611
			layer = -8 -- 1612
		} -- 1612
	) -- 1612
	if placedCold then -- 1615
		if lampProg > 0.02 then -- 1617
			local wx = ox + ____exports.TOWER_SHOT_LAYOUT.westWindowX * s -- 1618
			local wy = oy + ____exports.TOWER_SHOT_LAYOUT.westWindowY * s -- 1619
			local ww = ____exports.TOWER_SHOT_LAYOUT.westWindowW * s -- 1620
			fillRadialGlow( -- 1621
				uiGlow, -- 1622
				wx + ww * 0.58, -- 1622
				wy + 22 * s, -- 1622
				580 * s, -- 1623
				420 * s, -- 1623
				Color( -- 1624
					248, -- 1624
					198, -- 1624
					122, -- 1624
					math.floor(92 * lampProg + 0.5) -- 1624
				), -- 1624
				Color(216, 152, 68, 0), -- 1625
				20 -- 1626
			) -- 1626
		end -- 1626
		return true -- 1629
	end -- 1629
	local light = lerpLightRig(TOWER_COLD_DAWN_LIGHT, TOWER_WEST_LAMP_LIGHT, lampProg) -- 1633
	local wallTop = lerpRGBA( -- 1634
		rgba(18, 24, 38, 255), -- 1634
		rgba(46, 36, 28, 255), -- 1634
		lampProg -- 1634
	) -- 1634
	local wallBot = lerpRGBA( -- 1635
		rgba(12, 16, 26, 255), -- 1635
		rgba(28, 22, 20, 255), -- 1635
		lampProg -- 1635
	) -- 1635
	fillVGradRect( -- 1636
		uiDraw, -- 1636
		0, -- 1636
		0, -- 1636
		ctx.uiW, -- 1636
		ctx.uiH, -- 1636
		toColor(wallBot), -- 1636
		toColor(wallTop) -- 1636
	) -- 1636
	local wx = ox + ____exports.TOWER_SHOT_LAYOUT.westWindowX * s -- 1637
	local wy = oy + ____exports.TOWER_SHOT_LAYOUT.westWindowY * s -- 1638
	local ww = ____exports.TOWER_SHOT_LAYOUT.westWindowW * s -- 1639
	local wh = ____exports.TOWER_SHOT_LAYOUT.westWindowH * s -- 1640
	fillVGradRect( -- 1641
		uiDraw, -- 1641
		wx, -- 1641
		wy, -- 1641
		ww, -- 1641
		wh, -- 1641
		Color(34, 44, 62, 255), -- 1641
		Color(16, 24, 40, 255) -- 1641
	) -- 1641
	local sillCol = shadeSurface( -- 1642
		MING_MATERIALS.mingStoneStep.base, -- 1642
		vec3(0, 0.94, -0.34), -- 1642
		6, -- 1642
		1, -- 1642
		light, -- 1642
		MING_MATERIALS.mingStoneStep -- 1642
	) -- 1642
	uiDraw:drawRect( -- 1643
		Rect(wx - 12 * s, wy - 14 * s, ww + 24 * s, 18 * s), -- 1643
		toColor(sillCol) -- 1643
	) -- 1643
	return false -- 1644
end -- 1581
function TowerEndingsPlugin.prototype.drawM03PixelRoomAndWindow(self, uiDraw, uiArt, uiGlow, ctx, s, ox, oy) -- 1647
	local scaleCover = math.max(ctx.uiW / 960, ctx.uiH / 540) -- 1656
	local imgW = 960 * scaleCover -- 1657
	local imgH = 540 * scaleCover -- 1658
	local placedWarm = uiArt:tryPlacePath( -- 1659
		"assets/art/cg_tower_desk_warm.png", -- 1660
		"fe05_m03_bg_warm", -- 1661
		ctx.uiW * 0.5, -- 1662
		ctx.uiH * 0.5, -- 1663
		imgW, -- 1664
		imgH, -- 1665
		{ -- 1666
			anchorX = 0.5, -- 1667
			anchorY = 0.5, -- 1668
			opacity = 1, -- 1669
			smooth = true, -- 1670
			layer = -8 -- 1671
		} -- 1671
	) -- 1671
	if placedWarm then -- 1674
		fillRadialGlow( -- 1675
			uiGlow, -- 1676
			ox + 260 * s, -- 1676
			oy + 416 * s, -- 1676
			520 * s, -- 1677
			360 * s, -- 1677
			Color(246, 202, 134, 62), -- 1678
			Color(220, 158, 76, 0), -- 1679
			20 -- 1680
		) -- 1680
		return true -- 1682
	end -- 1682
	fillVGradRect( -- 1685
		uiDraw, -- 1686
		0, -- 1686
		0, -- 1686
		ctx.uiW, -- 1686
		ctx.uiH, -- 1686
		Color(26, 21, 20, 255), -- 1687
		Color(46, 36, 30, 255) -- 1688
	) -- 1688
	local groupX = ox + 210 * s -- 1690
	local groupY = oy + 300 * s -- 1691
	uiArt:tryPlace( -- 1692
		"soldier_idle", -- 1692
		"fe05_m03_room_soldier", -- 1692
		groupX - 38 * s, -- 1692
		groupY, -- 1692
		118 * s, -- 1692
		166 * s, -- 1692
		{facing = 1, opacity = 0.9, layer = 1} -- 1692
	) -- 1692
	uiArt:tryPlace( -- 1695
		"child_idle", -- 1695
		"fe05_m03_room_child", -- 1695
		groupX + 42 * s, -- 1695
		groupY, -- 1695
		78 * s, -- 1695
		106 * s, -- 1695
		{facing = 1, opacity = 0.92, layer = 1} -- 1695
	) -- 1695
	return false -- 1698
end -- 1647
function TowerEndingsPlugin.prototype.drawRegisterBook(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, route, reveal, lampProg, s, ox, oy) -- 1701
	local t = self.seqElapsed -- 1714
	local bx = ox + ____exports.TOWER_SHOT_LAYOUT.bookX * s -- 1715
	local by = oy + ____exports.TOWER_SHOT_LAYOUT.bookY * s -- 1716
	local bw = ____exports.TOWER_SHOT_LAYOUT.bookW * s -- 1717
	local bh = ____exports.TOWER_SHOT_LAYOUT.bookH * s -- 1718
	local midX = bx + bw * 0.5 -- 1719
	local midY = by + bh * 0.5 -- 1720
	uiDraw:drawRect( -- 1723
		Rect(bx - 6 * s, by - 8 * s, bw + 14 * s, bh + 10 * s), -- 1723
		Color( -- 1723
			10, -- 1723
			11, -- 1723
			16, -- 1723
			math.floor(108 * reveal + 0.5) -- 1723
		) -- 1723
	) -- 1723
	uiDraw:drawRect( -- 1724
		Rect(bx - 12 * s, by + 12 * s, 15 * s, bh - 24 * s), -- 1724
		Color( -- 1724
			32, -- 1724
			46, -- 1724
			62, -- 1724
			math.floor(235 * reveal + 0.5) -- 1724
		), -- 1724
		1, -- 1724
		Color( -- 1724
			86, -- 1724
			104, -- 1724
			124, -- 1724
			math.floor(165 * reveal + 0.5) -- 1724
		) -- 1724
	) -- 1724
	if not uiArt:tryPlace( -- 1727
		"ink_song_paper", -- 1727
		"fe05_registry_paper", -- 1727
		midX, -- 1727
		midY, -- 1727
		bw, -- 1727
		bh, -- 1727
		{opacity = 0.98 * reveal, layer = 1} -- 1727
	) then -- 1727
		uiDraw:drawRect( -- 1728
			Rect(bx, by, bw, bh), -- 1729
			toColor( -- 1730
				PALETTE.xuanPaper, -- 1730
				math.floor(248 * reveal + 0.5) -- 1730
			), -- 1730
			1, -- 1731
			toColor( -- 1732
				PALETTE.silkDim, -- 1732
				math.floor(180 * reveal + 0.5) -- 1732
			) -- 1732
		) -- 1732
	end -- 1732
	local paperWarm = route == "child" and 0.18 + 0.82 * lampProg or 0.72 -- 1737
	fillRadialGlow( -- 1738
		uiGlow, -- 1739
		bx + bw * 0.34, -- 1739
		by + bh * 0.48, -- 1739
		bw * 0.58, -- 1740
		bh * 0.52, -- 1740
		Color( -- 1741
			246, -- 1741
			214, -- 1741
			156, -- 1741
			math.floor(44 * paperWarm * reveal + 0.5) -- 1741
		), -- 1741
		Color(238, 198, 128, 0), -- 1742
		16 -- 1743
	) -- 1743
	local padX = 44 * s -- 1747
	local padY = 32 * s -- 1748
	local inX = bx + padX -- 1749
	local inY = by + padY -- 1750
	local inW = bw - padX * 2 -- 1751
	local inH = bh - padY * 2 -- 1752
	local redSilk = toColor( -- 1753
		PALETTE.rouge, -- 1753
		math.floor(132 * reveal + 0.5) -- 1753
	) -- 1753
	local redFaint = toColor( -- 1754
		PALETTE.rouge, -- 1754
		math.floor(70 * reveal + 0.5) -- 1754
	) -- 1754
	uiInkDraw:drawRect( -- 1755
		Rect(inX, inY, inW, inH), -- 1755
		Color(0, 0, 0, 0), -- 1755
		1, -- 1755
		redSilk -- 1755
	) -- 1755
	uiInkDraw:drawRect( -- 1756
		Rect(inX + 4 * s, inY + 4 * s, inW - 8 * s, inH - 8 * s), -- 1756
		Color(0, 0, 0, 0), -- 1756
		0.6, -- 1756
		redFaint -- 1756
	) -- 1756
	local headY = inY + inH - 28 * s -- 1759
	ctx.texts:put( -- 1760
		"md", -- 1760
		"北塔值夜收籍 · 末页", -- 1760
		inX + 18 * s, -- 1760
		headY, -- 1760
		toColor(PALETTE.xuanInk), -- 1760
		0, -- 1760
		0.5, -- 1760
		"Left", -- 1760
		2.2, -- 1760
		0.96 * reveal, -- 1760
		0 -- 1760
	) -- 1760
	ctx.texts:put( -- 1761
		"xs", -- 1761
		"宁村北塔", -- 1761
		inX + inW - 18 * s, -- 1761
		headY, -- 1761
		toColor(PALETTE.xuanInkSub), -- 1761
		1, -- 1761
		0.5, -- 1761
		"Right", -- 1761
		1.8, -- 1761
		0.8 * reveal, -- 1761
		0 -- 1761
	) -- 1761
	uiInkDraw:drawSegment( -- 1762
		Vec2(inX + 14 * s, headY - 22 * s), -- 1762
		Vec2(inX + inW - 14 * s, headY - 22 * s), -- 1762
		0.9, -- 1762
		redSilk -- 1762
	) -- 1762
	local row1Y = oy + ____exports.TOWER_SHOT_LAYOUT.row1Y * s -- 1765
	local row1SubY = oy + ____exports.TOWER_SHOT_LAYOUT.row1SubY * s -- 1766
	local r1Prog = smoothstep(____exports.TOWER_ENDING_TIMINGS.row1StartSec, ____exports.TOWER_ENDING_TIMINGS.row1EndSec, t) -- 1767
	ctx.texts:put( -- 1768
		"sm", -- 1768
		"肆拾壹", -- 1768
		inX + 18 * s, -- 1768
		row1Y, -- 1768
		toColor(PALETTE.rouge), -- 1768
		0, -- 1768
		0.5, -- 1768
		"Left", -- 1768
		1, -- 1768
		0.94 * reveal, -- 1768
		0 -- 1768
	) -- 1768
	if r1Prog > 0.02 then -- 1769
		ctx.texts:put( -- 1770
			"md", -- 1770
			joinPrefixTokens(ROW1_TOKENS, r1Prog), -- 1770
			inX + 96 * s, -- 1770
			row1Y, -- 1770
			toColor(PALETTE.xuanInk), -- 1770
			0, -- 1770
			0.5, -- 1770
			"Left", -- 1770
			1.6, -- 1770
			0.96 * math.min(1, r1Prog * 1.4), -- 1770
			0 -- 1770
		) -- 1770
	end -- 1770
	if r1Prog > 0.65 then -- 1772
		local subA = smoothstep(0.65, 1, r1Prog) * reveal -- 1773
		local subText = route == "child" and "怀宁村所铜腰牌、手书一纸；守城戍卒周戍所托。" or "与守城戍卒同行抵塔，安然入室。" -- 1774
		ctx.texts:put( -- 1777
			"xs", -- 1777
			subText, -- 1777
			inX + 96 * s, -- 1777
			row1SubY, -- 1777
			toColor(PALETTE.xuanInkSub), -- 1777
			0, -- 1777
			0.5, -- 1777
			"Left", -- 1777
			0.6, -- 1777
			0.88 * subA, -- 1777
			0 -- 1777
		) -- 1777
	end -- 1777
	uiInkDraw:drawSegment( -- 1779
		Vec2(inX + 16 * s, row1SubY - 24 * s), -- 1779
		Vec2(inX + inW - 16 * s, row1SubY - 24 * s), -- 1779
		0.7, -- 1779
		redFaint -- 1779
	) -- 1779
	local row2Y = oy + ____exports.TOWER_SHOT_LAYOUT.row2Y * s -- 1782
	local row2SubY = oy + ____exports.TOWER_SHOT_LAYOUT.row2SubY * s -- 1783
	ctx.texts:put( -- 1784
		"sm", -- 1784
		"肆拾贰", -- 1784
		inX + 18 * s, -- 1784
		row2Y, -- 1784
		toColor(PALETTE.rouge), -- 1784
		0, -- 1784
		0.5, -- 1784
		"Left", -- 1784
		1, -- 1784
		0.94 * reveal, -- 1784
		0 -- 1784
	) -- 1784
	if route == "child" then -- 1786
		local lineA = math.floor((105 + 55 * lampProg) * reveal + 0.5) -- 1788
		uiInkDraw:drawSegment( -- 1789
			Vec2(inX + 96 * s, row2Y - 9 * s), -- 1790
			Vec2(inX + inW - 26 * s, row2Y - 9 * s), -- 1791
			1, -- 1792
			toColor(PALETTE.xuanInkSub, lineA) -- 1793
		) -- 1793
	else -- 1793
		local r2Prog = smoothstep(4.6, 5.55, t) -- 1797
		if r2Prog <= 0.02 then -- 1798
			uiInkDraw:drawSegment( -- 1799
				Vec2(inX + 96 * s, row2Y - 9 * s), -- 1800
				Vec2(inX + inW - 26 * s, row2Y - 9 * s), -- 1801
				0.9, -- 1802
				toColor( -- 1803
					PALETTE.xuanInkSub, -- 1803
					math.floor(105 * reveal + 0.5) -- 1803
				) -- 1803
			) -- 1803
		else -- 1803
			ctx.texts:put( -- 1806
				"md", -- 1806
				joinPrefixTokens(ROW2_SOLDIER_TOKENS, r2Prog), -- 1806
				inX + 96 * s, -- 1806
				row2Y, -- 1806
				toColor(PALETTE.xuanInk), -- 1806
				0, -- 1806
				0.5, -- 1806
				"Left", -- 1806
				1.6, -- 1806
				0.96 * math.min(1, r2Prog * 1.4), -- 1806
				0 -- 1806
			) -- 1806
			if r2Prog > 0.65 then -- 1807
				local subA = smoothstep(0.65, 1, r2Prog) * reveal -- 1808
				ctx.texts:put( -- 1809
					"xs", -- 1809
					"守城戍卒亲口报出姓名，两人俱安。", -- 1809
					inX + 96 * s, -- 1809
					row2SubY, -- 1809
					toColor(PALETTE.xuanInkSub), -- 1809
					0, -- 1809
					0.5, -- 1809
					"Left", -- 1809
					0.6, -- 1809
					0.88 * subA, -- 1809
					0 -- 1809
				) -- 1809
			end -- 1809
		end -- 1809
	end -- 1809
	uiInkDraw:drawSegment( -- 1813
		Vec2(inX + 16 * s, row2SubY - 24 * s), -- 1813
		Vec2(inX + inW - 16 * s, row2SubY - 24 * s), -- 1813
		0.7, -- 1813
		redFaint -- 1813
	) -- 1813
	local colophonA = smoothstep(6.7, 7.6, t) * reveal -- 1816
	if colophonA > 0.02 then -- 1817
		local signY = inY + 34 * s -- 1818
		ctx.texts:put( -- 1819
			"banner", -- 1819
			"向西守望", -- 1819
			midX - 24 * s, -- 1819
			signY, -- 1819
			toColor(PALETTE.xuanInk), -- 1819
			0.5, -- 1819
			0.5, -- 1819
			"Center", -- 1819
			6, -- 1819
			0.88 * colophonA, -- 1819
			0 -- 1819
		) -- 1819
	end -- 1819
	self:drawGuardBrushHand( -- 1823
		uiInkDraw, -- 1823
		uiArt, -- 1823
		route, -- 1823
		s, -- 1823
		ox, -- 1823
		oy -- 1823
	) -- 1823
end -- 1701
function TowerEndingsPlugin.prototype.drawGuardBrushHand(self, uiInkDraw, uiArt, route, s, ox, oy) -- 1826
	local t = self.seqElapsed -- 1834
	local hoverX = ox + ____exports.TOWER_SHOT_LAYOUT.brushHoverTipX * s -- 1835
	local hoverY = oy + ____exports.TOWER_SHOT_LAYOUT.brushHoverTipY * s -- 1836
	local row1X0 = hoverX -- 1837
	local row1X1 = hoverX + 142 * s -- 1838
	local row1Y = oy + ____exports.TOWER_SHOT_LAYOUT.row1Y * s -- 1839
	local tipX = hoverX -- 1841
	local tipY = hoverY -- 1842
	local alpha = 0 -- 1843
	local lifted = 0 -- 1844
	if t >= 2 and t < ____exports.TOWER_ENDING_TIMINGS.row1EndSec then -- 1846
		local k = smoothstep(____exports.TOWER_ENDING_TIMINGS.row1StartSec, ____exports.TOWER_ENDING_TIMINGS.row1EndSec, t) -- 1848
		tipX = lerp(row1X0, row1X1, k) -- 1849
		tipY = row1Y + math.sin(k * math.pi * 6) * 3.5 * s -- 1850
		alpha = smoothstep(2, 2.2, t) -- 1851
		lifted = (1 - smoothstep(2.12, 2.22, t)) * 12 * s -- 1852
	elseif t >= ____exports.TOWER_ENDING_TIMINGS.row1EndSec and t < ____exports.TOWER_ENDING_TIMINGS.pivotEndSec then -- 1853
		local moveK = smoothstep(____exports.TOWER_ENDING_TIMINGS.row1EndSec, 3.6, t) -- 1855
		tipX = lerp(row1X1, hoverX, moveK) -- 1856
		tipY = lerp(row1Y, hoverY, moveK) -- 1857
		alpha = 1 -- 1858
		lifted = 9 * s + math.sin(self.animTime * 2.4) * 1.2 * s -- 1859
	elseif route == "child" and t >= ____exports.TOWER_ENDING_TIMINGS.pivotEndSec and t < 4.95 then -- 1860
		local outK = smoothstep(____exports.TOWER_ENDING_TIMINGS.pivotEndSec, 4.95, t) -- 1862
		tipX = hoverX + outK * 140 * s -- 1863
		tipY = hoverY + outK * 46 * s -- 1864
		lifted = (9 + outK * 28) * s -- 1865
		alpha = 1 - outK -- 1866
	elseif route == "soldier" and t >= ____exports.TOWER_ENDING_TIMINGS.pivotEndSec and t < 6.05 then -- 1867
		if t < 4.6 then -- 1869
			local dipK = smoothstep(____exports.TOWER_ENDING_TIMINGS.pivotEndSec, 4.6, t) -- 1870
			tipX = hoverX -- 1871
			tipY = hoverY -- 1872
			lifted = lerp(9 * s, 0, dipK) -- 1873
			alpha = 1 -- 1874
		elseif t < 5.55 then -- 1875
			local wK = smoothstep(4.6, 5.55, t) -- 1876
			tipX = lerp(hoverX, hoverX + 216 * s, wK) -- 1877
			tipY = hoverY - 2 * s + math.sin(wK * math.pi * 8) * 3.2 * s -- 1878
			lifted = 0 -- 1879
			alpha = 1 -- 1880
		else -- 1880
			local outK = smoothstep(5.55, 6.05, t) -- 1882
			tipX = hoverX + 216 * s + outK * 115 * s -- 1883
			tipY = hoverY + outK * 52 * s -- 1884
			lifted = outK * 24 * s -- 1885
			alpha = 1 - outK -- 1886
		end -- 1886
	end -- 1886
	if alpha <= 0.02 then -- 1890
		return -- 1891
	end -- 1891
	local a = math.floor(255 * clamp01(alpha) + 0.5) -- 1894
	local bx = tipX -- 1895
	local by = tipY + lifted -- 1896
	uiInkDraw:drawEllipse( -- 1898
		Vec2(tipX + 4 * s, tipY - 3 * s), -- 1898
		(5 + lifted * 0.22) * s, -- 1898
		2.8 * s, -- 1898
		Color( -- 1898
			20, -- 1898
			18, -- 1898
			16, -- 1898
			math.floor(78 * alpha + 0.5) -- 1898
		) -- 1898
	) -- 1898
	if uiArt:tryPlacePath( -- 1900
		"assets/art/cutscene_story_parts.clip|guard_brush_hand", -- 1901
		"fe05_guard_brush_hand", -- 1902
		bx, -- 1903
		by, -- 1904
		344 * s, -- 1905
		268 * s, -- 1906
		{ -- 1907
			anchorX = 0.03, -- 1908
			anchorY = 0.03, -- 1909
			opacity = clamp01(alpha), -- 1910
			smooth = true, -- 1911
			layer = 6 -- 1912
		} -- 1912
	) then -- 1912
		return -- 1915
	end -- 1915
	uiInkDraw:drawPolygon( -- 1918
		{ -- 1918
			Vec2(bx, by), -- 1919
			Vec2(bx + 15 * s, by - 4 * s), -- 1920
			Vec2(bx + 10 * s, by + 8 * s) -- 1921
		}, -- 1921
		Color(22, 22, 26, a) -- 1922
	) -- 1922
	uiInkDraw:drawSegment( -- 1923
		Vec2(bx + 12 * s, by + 2 * s), -- 1923
		Vec2(bx + 122 * s, by + 34 * s), -- 1923
		6.8 * s, -- 1923
		Color(142, 110, 74, a) -- 1923
	) -- 1923
end -- 1826
function TowerEndingsPlugin.prototype.drawDeskPropsAndBowl(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, route, s, ox, oy) -- 1926
	local t = self.seqElapsed -- 1937
	local ncX = ox + ____exports.TOWER_SHOT_LAYOUT.needleCaseDeskX * s -- 1938
	local ncY = oy + ____exports.TOWER_SHOT_LAYOUT.needleCaseDeskY * s -- 1939
	local bowlX = ox + ____exports.TOWER_SHOT_LAYOUT.bowlRimX * s -- 1940
	local bowlY = oy + ____exports.TOWER_SHOT_LAYOUT.bowlRimY * s -- 1941
	if route == "child" then -- 1943
		local propA = smoothstep(1.55, 2.05, t) -- 1944
		if propA > 0.02 then -- 1945
			self:drawNeedleCaseOnDesk( -- 1946
				uiDraw, -- 1946
				uiInkDraw, -- 1946
				uiArt, -- 1946
				ncX + 42 * s, -- 1946
				ncY - 22 * s, -- 1946
				s, -- 1946
				propA, -- 1946
				true -- 1946
			) -- 1946
		end -- 1946
		local noteReadA = smoothstep(1.65, 2.1, t) * (1 - smoothstep(3.65, 4.15, t)) -- 1948
		if noteReadA > 0.02 then -- 1949
			local cardX = ncX + 52 * s -- 1950
			local cardY = ncY + 72 * s -- 1951
			uiInkDraw:drawRect( -- 1952
				Rect(cardX - 118 * s, cardY - 30 * s, 236 * s, 60 * s), -- 1953
				toColor( -- 1954
					PALETTE.xuanPaper, -- 1954
					math.floor(238 * noteReadA + 0.5) -- 1954
				), -- 1954
				1, -- 1955
				toColor( -- 1956
					PALETTE.rouge, -- 1956
					math.floor(110 * noteReadA + 0.5) -- 1956
				) -- 1956
			) -- 1956
			ctx.texts:put( -- 1958
				"xs", -- 1958
				NEEDLE_NOTE_LINES[1], -- 1958
				cardX, -- 1958
				cardY + 10 * s, -- 1958
				toColor(PALETTE.xuanInk), -- 1958
				0.5, -- 1958
				0.5, -- 1958
				"Center", -- 1958
				0.6, -- 1958
				0.94 * noteReadA, -- 1958
				0 -- 1958
			) -- 1958
			ctx.texts:put( -- 1959
				"xs", -- 1959
				"—— " .. NEEDLE_NOTE_LINES[2], -- 1959
				cardX + 74 * s, -- 1959
				cardY - 12 * s, -- 1959
				toColor(PALETTE.xuanInkSub), -- 1959
				1, -- 1959
				0.5, -- 1959
				"Right", -- 1959
				0.8, -- 1959
				0.88 * noteReadA, -- 1959
				0 -- 1959
			) -- 1959
		end -- 1959
		local bowlK = smoothstep(4.35, 5.15, t) -- 1961
		if bowlK > 0.02 then -- 1962
			local bx = lerp(bowlX + 135 * s, bowlX, bowlK) -- 1963
			self:drawWarmPorcelainBowl( -- 1964
				uiDraw, -- 1964
				uiInkDraw, -- 1964
				uiArt, -- 1964
				uiGlow, -- 1964
				bx, -- 1964
				bowlY, -- 1964
				s, -- 1964
				bowlK, -- 1964
				false, -- 1964
				0 -- 1964
			) -- 1964
		end -- 1964
	else -- 1964
		local needleK = smoothstep(5.45, 6.15, t) -- 1967
		if needleK > 0.02 then -- 1968
			local ny = lerp(ncY + 26 * s, ncY - 22 * s, needleK) -- 1969
			self:drawNeedleCaseOnDesk( -- 1970
				uiDraw, -- 1970
				uiInkDraw, -- 1970
				uiArt, -- 1970
				ncX + 64 * s, -- 1970
				ny, -- 1970
				s, -- 1970
				needleK, -- 1970
				false -- 1970
			) -- 1970
		end -- 1970
		local bowlK = smoothstep(5.8, 6.65, t) -- 1972
		if bowlK > 0.02 then -- 1973
			local by = lerp(bowlY - 54 * s, bowlY, bowlK) -- 1974
			local handsK = smoothstep(5.95, 6.75, t) -- 1975
			self:drawWarmPorcelainBowl( -- 1976
				uiDraw, -- 1976
				uiInkDraw, -- 1976
				uiArt, -- 1976
				uiGlow, -- 1976
				bowlX, -- 1976
				by, -- 1976
				s, -- 1976
				bowlK, -- 1976
				true, -- 1976
				handsK -- 1976
			) -- 1976
		end -- 1976
		local cuffK = smoothstep(4.25, 4.85, t) -- 1979
		if cuffK > 0.02 then -- 1980
			drawPatchedCuff(uiInkDraw, uiGlow, { -- 1981
				wristX = ox + 116 * s, -- 1982
				wristY = oy + 168 * s, -- 1983
				angleRad = 0.06, -- 1984
				scale = 0.74 * s, -- 1985
				pose = "open", -- 1986
				opacity = 0.94 * cuffK, -- 1987
				stitchHighlight = 0.34, -- 1988
				warmth = 0.72, -- 1989
				uiArt = uiArt, -- 1990
				instanceKey = "fe05_m03_desk_cuff", -- 1991
				layer = 5 -- 1992
			}) -- 1992
		end -- 1992
	end -- 1992
end -- 1926
function TowerEndingsPlugin.prototype.drawNeedleCaseOnDesk(self, bgDraw, inkDraw, uiArt, cx, cy, s, alpha, withNote) -- 1999
	local a = math.floor(255 * clamp01(alpha) + 0.5) -- 2009
	bgDraw:drawEllipse( -- 2010
		Vec2(cx + 4 * s, cy - 32 * s), -- 2010
		44 * s, -- 2010
		12 * s, -- 2010
		Color( -- 2010
			10, -- 2010
			10, -- 2010
			14, -- 2010
			math.floor(130 * alpha + 0.5) -- 2010
		) -- 2010
	) -- 2010
	if not uiArt:tryPlacePath( -- 2011
		"assets/art/cutscene_cuff_rig.clip|needle_pouch_compass", -- 2012
		"fe05_desk_needle_pouch", -- 2013
		cx, -- 2014
		cy + 4 * s, -- 2015
		100 * s, -- 2016
		102 * s, -- 2017
		{ -- 2018
			anchorX = 0.5, -- 2019
			anchorY = 0.5, -- 2020
			angle = -10, -- 2021
			opacity = clamp01(alpha), -- 2022
			smooth = true, -- 2023
			layer = 5 -- 2024
		} -- 2024
	) then -- 2024
		inkDraw:drawPolygon( -- 2027
			{ -- 2027
				Vec2(cx - 32 * s, cy - 12 * s), -- 2028
				Vec2(cx + 26 * s, cy - 15 * s), -- 2029
				Vec2(cx + 30 * s, cy + 16 * s), -- 2030
				Vec2(cx - 28 * s, cy + 18 * s) -- 2031
			}, -- 2031
			Color(148, 124, 92, a), -- 2032
			1.3, -- 2032
			Color(88, 70, 50, a) -- 2032
		) -- 2032
	end -- 2032
	if withNote then -- 2035
		inkDraw:drawPolygon( -- 2036
			{ -- 2036
				Vec2(cx + 42 * s, cy - 18 * s), -- 2037
				Vec2(cx + 100 * s, cy - 12 * s), -- 2038
				Vec2(cx + 94 * s, cy + 24 * s), -- 2039
				Vec2(cx + 38 * s, cy + 18 * s) -- 2040
			}, -- 2040
			toColor(PALETTE.xuanPaper, a), -- 2041
			1, -- 2041
			toColor( -- 2041
				PALETTE.xuanInkSub, -- 2041
				math.floor(160 * alpha + 0.5) -- 2041
			) -- 2041
		) -- 2041
		inkDraw:drawSegment( -- 2042
			Vec2(cx + 50 * s, cy + 8 * s), -- 2042
			Vec2(cx + 84 * s, cy + 11 * s), -- 2042
			1.2 * s, -- 2042
			toColor( -- 2042
				PALETTE.xuanInk, -- 2042
				math.floor(170 * alpha + 0.5) -- 2042
			) -- 2042
		) -- 2042
		inkDraw:drawSegment( -- 2043
			Vec2(cx + 50 * s, cy - 2 * s), -- 2043
			Vec2(cx + 80 * s, cy + 1 * s), -- 2043
			1.2 * s, -- 2043
			toColor( -- 2043
				PALETTE.xuanInk, -- 2043
				math.floor(160 * alpha + 0.5) -- 2043
			) -- 2043
		) -- 2043
	end -- 2043
end -- 1999
function TowerEndingsPlugin.prototype.drawWarmPorcelainBowl(self, bgDraw, inkDraw, uiArt, glow, cx, cy, s, alpha, heldByTwoHands, handsK) -- 2048
	local op = clamp01(alpha) -- 2060
	bgDraw:drawEllipse( -- 2061
		Vec2(cx, cy - 46 * s), -- 2061
		64 * s, -- 2061
		14 * s, -- 2061
		Color( -- 2061
			8, -- 2061
			9, -- 2061
			14, -- 2061
			math.floor(138 * op + 0.5) -- 2061
		) -- 2061
	) -- 2061
	if not uiArt:tryPlacePath( -- 2062
		"assets/art/cutscene_story_parts.clip|porridge_bowl", -- 2063
		"fe05_desk_porridge_bowl", -- 2064
		cx, -- 2065
		cy - 4 * s, -- 2066
		162 * s, -- 2067
		124 * s, -- 2068
		{ -- 2069
			anchorX = 0.5, -- 2070
			anchorY = 0.5, -- 2071
			opacity = op, -- 2072
			smooth = true, -- 2073
			layer = 5 -- 2074
		} -- 2074
	) then -- 2074
		local a = math.floor(255 * op + 0.5) -- 2077
		inkDraw:drawEllipse( -- 2078
			Vec2(cx, cy + 8 * s), -- 2078
			64 * s, -- 2078
			21 * s, -- 2078
			Color(224, 218, 206, a) -- 2078
		) -- 2078
	end -- 2078
	local wi = 0 -- 2082
	do -- 2082
		wi = 0 -- 2083
		while wi < 4 do -- 2083
			local cyc = (self.animTime * 0.36 + wi * 0.25) % 1 -- 2084
			local sx = cx + (wi - 1.5) * 20 * s + math.sin(self.animTime * 1.4 + wi * 2.1) * (8 + cyc * 10) * s -- 2085
			local sy = cy + (24 + cyc * 58) * s -- 2086
			local sr = (18 + cyc * 24) * s -- 2087
			local wa = math.floor(math.sin(cyc * math.pi) * 34 * op + 0.5) -- 2088
			if wa > 2 then -- 2089
				fillRadialGlow( -- 2090
					glow, -- 2090
					sx, -- 2090
					sy, -- 2090
					sr, -- 2090
					sr * 1.35, -- 2090
					Color(246, 238, 224, wa), -- 2090
					Color(246, 238, 224, 0), -- 2090
					12 -- 2090
				) -- 2090
			end -- 2090
			wi = wi + 1 -- 2083
		end -- 2083
	end -- 2083
	if heldByTwoHands and handsK > 0.02 then -- 2095
		local liftY = (1 - handsK) * 36 * s -- 2096
		local handOp = clamp01(handsK * op) -- 2097
		uiArt:tryPlacePath( -- 2098
			"assets/art/cutscene_story_parts.clip|xiaoman_cup_hands", -- 2099
			"fe05_m03_xiaoman_cup_hands", -- 2100
			cx, -- 2101
			cy - 34 * s - liftY, -- 2102
			258 * s, -- 2103
			186 * s, -- 2104
			{ -- 2105
				anchorX = 0.5, -- 2106
				anchorY = 0.5, -- 2107
				opacity = handOp, -- 2108
				smooth = true, -- 2109
				layer = 6 -- 2110
			} -- 2110
		) -- 2110
	end -- 2110
end -- 2048
function TowerEndingsPlugin.prototype.drawMingLantern(self, draw, glow, cx, cy, scale, alpha, warmth) -- 2117
	local a = math.floor(255 * clamp01(alpha) + 0.5) -- 2126
	local flicker = 0.92 + 0.08 * math.sin(self.animTime * 7.2) -- 2127
	draw:drawSegment( -- 2129
		Vec2(cx - 10 * scale, cy + 28 * scale), -- 2129
		Vec2(cx, cy + 40 * scale), -- 2129
		1.8 * scale, -- 2129
		Color(88, 86, 82, a) -- 2129
	) -- 2129
	draw:drawSegment( -- 2130
		Vec2(cx + 10 * scale, cy + 28 * scale), -- 2130
		Vec2(cx, cy + 40 * scale), -- 2130
		1.8 * scale, -- 2130
		Color(88, 86, 82, a) -- 2130
	) -- 2130
	draw:drawRect( -- 2132
		Rect(cx - 17 * scale, cy + 22 * scale, 34 * scale, 7 * scale), -- 2132
		Color(62, 46, 34, a), -- 2132
		1, -- 2132
		Color(118, 92, 66, a) -- 2132
	) -- 2132
	draw:drawRect( -- 2133
		Rect(cx - 18 * scale, cy - 26 * scale, 36 * scale, 8 * scale), -- 2133
		Color(62, 46, 34, a), -- 2133
		1, -- 2133
		Color(118, 92, 66, a) -- 2133
	) -- 2133
	draw:drawRect( -- 2135
		Rect(cx - 14 * scale, cy - 18 * scale, 28 * scale, 40 * scale), -- 2136
		Color( -- 2137
			238, -- 2137
			198, -- 2137
			132, -- 2137
			math.floor(230 * alpha * (0.75 + 0.25 * warmth) + 0.5) -- 2137
		), -- 2137
		1.4 * scale, -- 2138
		Color(94, 70, 48, a) -- 2139
	) -- 2139
	draw:drawSegment( -- 2141
		Vec2(cx, cy - 18 * scale), -- 2141
		Vec2(cx, cy + 22 * scale), -- 2141
		1.1 * scale, -- 2141
		Color( -- 2141
			94, -- 2141
			70, -- 2141
			48, -- 2141
			math.floor(150 * alpha + 0.5) -- 2141
		) -- 2141
	) -- 2141
	draw:drawEllipse( -- 2142
		Vec2(cx, cy + 2 * scale), -- 2142
		4.6 * scale * flicker, -- 2142
		8.5 * scale * flicker, -- 2142
		Color(255, 244, 212, a) -- 2142
	) -- 2142
	fillRadialGlow( -- 2144
		glow, -- 2145
		cx, -- 2145
		cy + 2 * scale, -- 2145
		94 * scale * flicker * (0.75 + 0.35 * warmth), -- 2146
		94 * scale * flicker * (0.75 + 0.35 * warmth), -- 2147
		Color( -- 2148
			250, -- 2148
			208, -- 2148
			132, -- 2148
			math.floor(128 * alpha * warmth + 0.5) -- 2148
		), -- 2148
		Color(228, 162, 74, 0), -- 2149
		16 -- 2150
	) -- 2150
end -- 2117
function TowerEndingsPlugin.prototype.drawDialogueSubtitle(self, uiDraw, uiInkDraw, uiArt, ctx, route, s, barH) -- 2154
	local line = self.lastSubtitle -- 2163
	if line ~= "" then -- 2164
		local cy = barH + 42 * s -- 2165
		local isSpoken = line == F03_DIALOGUE or line == M03_DIALOGUE or line == F03_ASK_BROTHER or line == F03_ANSWER_BROTHER -- 2166
		if isSpoken then -- 2168
			local sp = line == M03_DIALOGUE and "zhoushu" or (line == F03_ASK_BROTHER and "guard" or "xiaoman") -- 2169
			local who = line == M03_DIALOGUE and "周戍" or (line == F03_ASK_BROTHER and "守卒" or "小满") -- 2172
			drawCinematicDialoguePanel( -- 2175
				uiDraw, -- 2175
				uiInkDraw, -- 2175
				nil, -- 2175
				uiArt, -- 2175
				ctx.texts, -- 2175
				{ -- 2175
					speaker = sp, -- 2176
					who = who, -- 2177
					text = line, -- 2178
					alpha = 0.98, -- 2179
					elapsed = 0.4, -- 2180
					cx = ctx.uiW * 0.5, -- 2181
					cy = cy, -- 2182
					maxW = math.min(ctx.uiW - 80 * s, 780 * s), -- 2183
					slotPrefix = "fe05_spoken", -- 2184
					pulsePhase = self.animTime -- 2185
				} -- 2185
			) -- 2185
		else -- 2185
			local stripW = math.min(ctx.uiW - 120 * s, 720 * s) -- 2188
			drawSilkVeil( -- 2189
				uiDraw, -- 2189
				uiArt, -- 2189
				"fe05_sub_veil", -- 2189
				ctx.uiW * 0.5, -- 2189
				cy, -- 2189
				stripW, -- 2189
				44 * s, -- 2189
				PALETTE.inkWash, -- 2189
				0.8, -- 2189
				3 -- 2189
			) -- 2189
			drawHairline( -- 2190
				uiInkDraw, -- 2190
				uiArt, -- 2190
				"fe05_sub_hair", -- 2190
				ctx.uiW * 0.5, -- 2190
				cy + 19 * s, -- 2190
				stripW * 0.68, -- 2190
				PALETTE.silkDim, -- 2190
				0.5, -- 2190
				true, -- 2190
				4 -- 2190
			) -- 2190
			ctx.texts:put( -- 2191
				"sm", -- 2192
				line, -- 2193
				ctx.uiW * 0.5, -- 2194
				cy - 1 * s, -- 2195
				toColor(PALETTE.textBright), -- 2196
				0.5, -- 2197
				0.5, -- 2198
				"Center", -- 2199
				1, -- 2200
				0.96, -- 2201
				0.08 -- 2202
			) -- 2202
		end -- 2202
	end -- 2202
	if ctx.view.assistHintsEnabled and self.confirmReady then -- 2208
		local rawHint = route == "child" and "按 E 收页 · 尾声与史话   ·   Esc 暂歇" or "团圆尾声   ·   按 E 收页与史话   ·   Esc 暂歇" -- 2209
		local hint = getActiveTarget():adaptHintSentence(rawHint, ctx.input.inputMode, ctx.input.gamepadLayout) -- 2212
		ctx.texts:put( -- 2213
			"xs", -- 2213
			hint, -- 2213
			ctx.uiW * 0.5, -- 2213
			barH * 0.5, -- 2213
			toColor(PALETTE.textMid), -- 2213
			0.5, -- 2213
			0.5, -- 2213
			"Center", -- 2213
			1.4, -- 2213
			0.88, -- 2213
			0.08 -- 2213
		) -- 2213
	end -- 2213
end -- 2154
function ____exports.createTowerEndingsPlugin() -- 2218
	return __TS__New(____exports.TowerEndingsPlugin) -- 2219
end -- 2218
--- 供 M2 接线或独立验收脚本一键挂载（按 id 幂等覆盖）
function ____exports.attachTowerEndingsPlugin(fe) -- 2223
	local plugin = __TS__New(____exports.TowerEndingsPlugin) -- 2224
	fe:registerPlugin(plugin) -- 2225
	return plugin -- 2226
end -- 2223
return ____exports -- 2223
