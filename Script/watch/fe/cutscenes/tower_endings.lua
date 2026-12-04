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
local F03_DIALOGUE = "「朝西那盏灯，能留着吗？」" -- 229
local M03_DIALOGUE = "「周戍。」" -- 230
--- F03 拂晓冷室灯光预设（挪灯前），向 TOWER_WEST_LAMP_LIGHT（西窗暖灯）平滑插值
local TOWER_COLD_DAWN_LIGHT = { -- 233
	keyDir = normalize3(vec3(-0.34, 0.72, -0.6)), -- 234
	keyColor = rgba(146, 174, 206, 255), -- 235
	keyStrength = 0.74, -- 236
	rimDir = normalize3(vec3(0.68, 0.44, -0.58)), -- 237
	rimColor = rgba(182, 166, 140, 255), -- 238
	rimStrength = 0.24, -- 239
	ambientColor = rgba(18, 24, 38, 255), -- 240
	fogColor = rgba(16, 22, 34, 255), -- 241
	fogStartZ = 50, -- 242
	fogEndZ = 460, -- 243
	fogMaxAlpha = 0.78, -- 244
	shadowContrast = 0.78 -- 245
} -- 245
local function lerp(a, b, t) -- 248
	return a + (b - a) * t -- 249
end -- 248
local function lerpLightRig(a, b, t) -- 252
	local k = clamp01(t) -- 253
	return { -- 254
		keyDir = normalize3(vec3( -- 255
			lerp(a.keyDir.x, b.keyDir.x, k), -- 256
			lerp(a.keyDir.y, b.keyDir.y, k), -- 257
			lerp(a.keyDir.z, b.keyDir.z, k) -- 258
		)), -- 258
		keyColor = lerpRGBA(a.keyColor, b.keyColor, k), -- 260
		keyStrength = lerp(a.keyStrength, b.keyStrength, k), -- 261
		rimDir = normalize3(vec3( -- 262
			lerp(a.rimDir.x, b.rimDir.x, k), -- 263
			lerp(a.rimDir.y, b.rimDir.y, k), -- 264
			lerp(a.rimDir.z, b.rimDir.z, k) -- 265
		)), -- 265
		rimColor = lerpRGBA(a.rimColor, b.rimColor, k), -- 267
		rimStrength = lerp(a.rimStrength, b.rimStrength, k), -- 268
		ambientColor = lerpRGBA(a.ambientColor, b.ambientColor, k), -- 269
		fogColor = lerpRGBA(a.fogColor, b.fogColor, k), -- 270
		fogStartZ = lerp(a.fogStartZ, b.fogStartZ, k), -- 271
		fogEndZ = lerp(a.fogEndZ, b.fogEndZ, k), -- 272
		fogMaxAlpha = lerp(a.fogMaxAlpha, b.fogMaxAlpha, k), -- 273
		shadowContrast = lerp(a.shadowContrast, b.shadowContrast, k) -- 274
	} -- 274
end -- 252
local function computeScaledAnchors(uiW, uiH, lampProg) -- 278
	local s = math.min(uiW / ____exports.TOWER_SHOT_LAYOUT.refW, uiH / ____exports.TOWER_SHOT_LAYOUT.refH) -- 284
	local ox = (uiW - ____exports.TOWER_SHOT_LAYOUT.refW * s) * 0.5 -- 285
	local oy = (uiH - ____exports.TOWER_SHOT_LAYOUT.refH * s) * 0.5 -- 286
	local lx = lerp(____exports.TOWER_SHOT_LAYOUT.lampDeskX, ____exports.TOWER_SHOT_LAYOUT.lampWindowX, lampProg) -- 287
	local ly = lerp(____exports.TOWER_SHOT_LAYOUT.lampDeskY, ____exports.TOWER_SHOT_LAYOUT.lampWindowY, lampProg) + math.sin(math.pi * lampProg) * 34 -- 288
	return {s = s, ox = ox, oy = oy, anchors = { -- 290
		doorCenterX = ox + ____exports.TOWER_SHOT_LAYOUT.doorCenterX * s, -- 295
		thresholdY = oy + ____exports.TOWER_SHOT_LAYOUT.thresholdY * s, -- 296
		knockHandX = ox + ____exports.TOWER_SHOT_LAYOUT.knockHandX * s, -- 297
		knockHandY = oy + ____exports.TOWER_SHOT_LAYOUT.knockHandY * s, -- 298
		bookX = ox + ____exports.TOWER_SHOT_LAYOUT.bookX * s, -- 299
		bookY = oy + ____exports.TOWER_SHOT_LAYOUT.bookY * s, -- 300
		bookW = ____exports.TOWER_SHOT_LAYOUT.bookW * s, -- 301
		bookH = ____exports.TOWER_SHOT_LAYOUT.bookH * s, -- 302
		row1Y = oy + ____exports.TOWER_SHOT_LAYOUT.row1Y * s, -- 303
		row2Y = oy + ____exports.TOWER_SHOT_LAYOUT.row2Y * s, -- 304
		brushHoverTipX = ox + ____exports.TOWER_SHOT_LAYOUT.brushHoverTipX * s, -- 305
		brushHoverTipY = oy + ____exports.TOWER_SHOT_LAYOUT.brushHoverTipY * s, -- 306
		bowlRimX = ox + ____exports.TOWER_SHOT_LAYOUT.bowlRimX * s, -- 307
		bowlRimY = oy + ____exports.TOWER_SHOT_LAYOUT.bowlRimY * s, -- 308
		lampCurX = ox + lx * s, -- 309
		lampCurY = oy + ly * s -- 310
	}} -- 310
end -- 278
local function deriveStage(seqElapsed, active) -- 315
	if not active then -- 316
		return "idle" -- 317
	end -- 317
	if seqElapsed < ____exports.TOWER_ENDING_TIMINGS.doorOpenSec then -- 319
		return "porch_knock" -- 320
	end -- 320
	if seqElapsed < ____exports.TOWER_ENDING_TIMINGS.indoorCutSec then -- 322
		return "door_open" -- 323
	end -- 323
	if seqElapsed < ____exports.TOWER_ENDING_TIMINGS.pivotStartSec then -- 325
		return "book_row1" -- 326
	end -- 326
	if seqElapsed < ____exports.TOWER_ENDING_TIMINGS.pivotEndSec then -- 328
		return "pivot_hover" -- 329
	end -- 329
	if seqElapsed < ____exports.TOWER_ENDING_TIMINGS.divergeEndSec then -- 331
		return "diverge_action" -- 332
	end -- 332
	return "ending_hold" -- 334
end -- 315
--- 将字符切片数组按进度拼接为前 n 段（避免 Lua 字节切片截断 UTF-8 汉字）
local function joinPrefixTokens(tokens, progress) -- 338
	if progress <= 0 or #tokens == 0 then -- 339
		return "" -- 340
	end -- 340
	local count = math.max( -- 342
		1, -- 342
		math.min( -- 342
			#tokens, -- 342
			math.ceil(progress * #tokens) -- 342
		) -- 342
	) -- 342
	local out = "" -- 343
	local i = 0 -- 344
	do -- 344
		i = 0 -- 345
		while i < count do -- 345
			out = out .. tokens[i + 1] -- 346
			i = i + 1 -- 345
		end -- 345
	end -- 345
	return out -- 348
end -- 338
local ROW1_TOKENS = { -- 351
	"小", -- 351
	"满", -- 351
	"  ", -- 351
	"·", -- 351
	"  ", -- 351
	"已", -- 351
	"收" -- 351
} -- 351
local ROW2_SOLDIER_TOKENS = { -- 352
	"周", -- 352
	"戍", -- 352
	"  ", -- 352
	"·", -- 352
	"  ", -- 352
	"兄", -- 352
	"妹", -- 352
	"同", -- 352
	"行", -- 352
	"  ", -- 352
	"·", -- 352
	"  ", -- 352
	"已", -- 352
	"收" -- 352
} -- 352
local function asRecord(v) -- 354
	if v ~= nil and type(v) == "table" then -- 355
		return v -- 356
	end -- 356
	return nil -- 358
end -- 354
--- 描边椭圆（Dora DrawNode.drawEllipse 仅支持填充，描边用等分折线保证锐利清晰）
local function strokeEllipse(draw, cx, cy, rx, ry, width, color, segments) -- 362
	if segments == nil then -- 370
		segments = 24 -- 370
	end -- 370
	if rx <= 0.5 or ry <= 0.5 or width <= 0.05 then -- 372
		return -- 373
	end -- 373
	local step = math.pi * 2 / segments -- 375
	local prevX = cx + rx -- 376
	local prevY = cy -- 377
	local i = 1 -- 378
	do -- 378
		i = 1 -- 379
		while i <= segments do -- 379
			local ang = i * step -- 380
			local nx = cx + math.cos(ang) * rx -- 381
			local ny = cy + math.sin(ang) * ry -- 382
			draw:drawSegment( -- 383
				Vec2(prevX, prevY), -- 383
				Vec2(nx, ny), -- 383
				width, -- 383
				color -- 383
			) -- 383
			prevX = nx -- 384
			prevY = ny -- 385
			i = i + 1 -- 379
		end -- 379
	end -- 379
end -- 362
local STONE_EDGE_FALLBACK = MING_MATERIALS.mingStoneStep.edge or PALETTE.silkDim -- 389
____exports.TowerEndingsPlugin = __TS__Class() -- 391
local TowerEndingsPlugin = ____exports.TowerEndingsPlugin -- 391
TowerEndingsPlugin.name = "TowerEndingsPlugin" -- 391
function TowerEndingsPlugin.prototype.____constructor(self) -- 391
	self.id = "fe-05-tower-endings" -- 392
	self.active = false -- 394
	self.rehearsalActive = false -- 395
	self.rehearsalRoute = "child" -- 396
	self.activeRoute = "child" -- 397
	self.seqElapsed = 0 -- 399
	self.holdElapsed = 0 -- 400
	self.animTime = 0 -- 401
	self.doorOpened = false -- 404
	self.knockCount = 0 -- 405
	self.replyKnockCount = 0 -- 406
	self.row1Written = false -- 407
	self.row2Written = false -- 408
	self.registryAppendCount = 0 -- 409
	self.staleInputMustRelease = false -- 412
	self.confirmReady = false -- 413
	self.earlyInputBlockedCount = 0 -- 414
	self.rehearsalAcknowledged = false -- 415
	self.lastRoomKey = "" -- 418
	self.indoorRetryCount = 0 -- 420
	self.doorClosedAfterRetry = false -- 421
	self.sessionId = 0 -- 422
	self.lastUiW = 1280 -- 425
	self.lastUiH = 720 -- 426
	self.lastSubtitle = "" -- 427
	self.prevPhase = "" -- 428
	self.loopsActive = false -- 429
	self.doorOpenOverlayElapsed = -1 -- 431
end -- 391
function TowerEndingsPlugin.prototype.resolveRoute(self, p, view) -- 434
	if self.rehearsalActive then -- 435
		return self.rehearsalRoute -- 436
	end -- 436
	if view.storyRoute == "soldier" then -- 438
		return "soldier" -- 439
	end -- 439
	if view.storyRoute == "child" then -- 441
		return "child" -- 442
	end -- 442
	local runRec = asRecord(p.run) -- 445
	local ____asRecord_1 = asRecord -- 446
	local ____temp_0 -- 446
	if runRec ~= nil then -- 446
		____temp_0 = runRec.story -- 446
	else -- 446
		____temp_0 = nil -- 446
	end -- 446
	local storyRec = ____asRecord_1(____temp_0) -- 446
	if storyRec ~= nil and storyRec.ending == "reunion" then -- 447
		return "soldier" -- 448
	end -- 448
	return p.childMode and "child" or "soldier" -- 451
end -- 434
function TowerEndingsPlugin.prototype.clearSequenceState(self, keepIndoorDoorOpen) -- 454
	self.active = keepIndoorDoorOpen -- 455
	self.seqElapsed = keepIndoorDoorOpen and ____exports.TOWER_ENDING_TIMINGS.indoorCutSec or 0 -- 456
	self.holdElapsed = 0 -- 457
	self.doorOpened = keepIndoorDoorOpen -- 458
	self.knockCount = keepIndoorDoorOpen and 2 or 0 -- 459
	self.replyKnockCount = keepIndoorDoorOpen and 2 or 0 -- 460
	if not keepIndoorDoorOpen then -- 461
		self.row1Written = false -- 462
		self.row2Written = false -- 463
		self.registryAppendCount = 0 -- 464
	end -- 464
	self.staleInputMustRelease = true -- 466
	self.confirmReady = false -- 467
	self.earlyInputBlockedCount = 0 -- 468
	self.rehearsalAcknowledged = false -- 469
	self.lastSubtitle = "" -- 470
	self.doorOpenOverlayElapsed = -1 -- 471
end -- 454
function TowerEndingsPlugin.prototype.startRehearsal(self, route, contract, opts) -- 477
	self.rehearsalActive = true -- 482
	self.rehearsalRoute = route -- 483
	self.activeRoute = route -- 484
	local tag = opts and opts.tag or (route == "child" and "fe05-F03" or "fe05-M03") -- 485
	if contract ~= nil then -- 486
		contract:enterRehearsal(tag) -- 487
		contract:setMockRoute(route) -- 488
	end -- 488
	local isIndoor = (opts and opts.indoorRetry) == true -- 490
	self.sessionId = self.sessionId + 1 -- 491
	self:clearSequenceState(isIndoor) -- 492
	self.active = true -- 493
	self.doorClosedAfterRetry = false -- 494
	if isIndoor then -- 495
		self.indoorRetryCount = self.indoorRetryCount + 1 -- 496
	end -- 496
	if (opts and opts.seekTime) ~= nil then -- 498
		self:seekRehearsal(opts.seekTime) -- 499
	end -- 499
end -- 477
function TowerEndingsPlugin.prototype.seekRehearsal(self, seconds) -- 504
	if not self.rehearsalActive then -- 505
		return -- 506
	end -- 506
	local t = math.max(0, seconds) -- 508
	self.seqElapsed = t -- 509
	self.holdElapsed = math.max(0, t - ____exports.TOWER_ENDING_TIMINGS.divergeEndSec) -- 510
	self.active = true -- 511
	self:syncDerivedMilestones(t, self.activeRoute) -- 512
	self.confirmReady = not self.staleInputMustRelease and t >= ____exports.TOWER_ENDING_TIMINGS.holdReadySec -- 513
end -- 504
function TowerEndingsPlugin.prototype.triggerIndoorRetry(self) -- 517
	if not self.doorOpened and self.seqElapsed < ____exports.TOWER_ENDING_TIMINGS.doorOpenSec then -- 518
		self.doorOpened = true -- 519
	end -- 519
	self.indoorRetryCount = self.indoorRetryCount + 1 -- 521
	self.doorClosedAfterRetry = false -- 522
	self.doorOpened = true -- 523
	self.active = true -- 524
	self.seqElapsed = math.max( -- 525
		____exports.TOWER_ENDING_TIMINGS.indoorCutSec, -- 525
		math.min(self.seqElapsed, ____exports.TOWER_ENDING_TIMINGS.row1StartSec) -- 525
	) -- 525
	self.holdElapsed = 0 -- 526
	self.knockCount = math.max(2, self.knockCount) -- 527
	self.replyKnockCount = math.max(2, self.replyKnockCount) -- 528
	self.staleInputMustRelease = true -- 530
	self.confirmReady = false -- 531
end -- 517
function TowerEndingsPlugin.prototype.stopRehearsal(self, contract) -- 535
	self.rehearsalActive = false -- 536
	self:clearSequenceState(false) -- 537
	self.indoorRetryCount = 0 -- 538
	self.doorClosedAfterRetry = false -- 539
	if contract ~= nil then -- 540
		contract:exitRehearsal() -- 541
	end -- 541
end -- 535
function TowerEndingsPlugin.prototype.getDebugState(self) -- 545
	local route = self.activeRoute -- 546
	local lampProg = route == "child" and smoothstep(5.2, 6.75, self.seqElapsed) or 0 -- 547
	local scaled = computeScaledAnchors(self.lastUiW, self.lastUiH, lampProg) -- 550
	local visualStyle = route == "child" and "lowpoly" or "pixel" -- 551
	local needleOnDesk = route == "soldier" and self.seqElapsed >= 5.55 -- 552
	local twoHandsBowl = route == "soldier" and self.seqElapsed >= 5.95 -- 553
	return { -- 555
		active = self.active, -- 556
		isRehearsal = self.rehearsalActive, -- 557
		route = route, -- 558
		visualStyle = visualStyle, -- 559
		stage = deriveStage(self.seqElapsed, self.active), -- 560
		seqElapsed = self.seqElapsed, -- 561
		holdElapsed = self.holdElapsed, -- 562
		doorOpened = self.doorOpened, -- 563
		knockCount = self.knockCount, -- 564
		replyKnockCount = self.replyKnockCount, -- 565
		row1Written = self.row1Written, -- 566
		row1Name = self.row1Written and "小满" or "", -- 567
		row2Written = self.row2Written, -- 568
		row2Name = self.row2Written and "周戍" or "", -- 569
		row2Blank = not self.row2Written, -- 570
		hasCompletionStamp = false, -- 571
		registryRowCapacity = 2, -- 572
		registryAppendCount = self.registryAppendCount, -- 573
		lampProgress = lampProg, -- 574
		lampAtWestWindow = route == "child" and lampProg >= 0.99, -- 575
		needleCaseOnDesk = needleOnDesk, -- 576
		twoHandsHoldingBowl = twoHandsBowl, -- 577
		staleInputMustRelease = self.staleInputMustRelease, -- 578
		confirmReady = self.confirmReady, -- 579
		earlyInputBlockedCount = self.earlyInputBlockedCount, -- 580
		rehearsalAcknowledged = self.rehearsalAcknowledged, -- 581
		indoorRetryCount = self.indoorRetryCount, -- 582
		doorClosedAfterRetry = self.doorClosedAfterRetry, -- 583
		subtitleText = self.lastSubtitle, -- 584
		anchors = scaled.anchors -- 585
	} -- 585
end -- 545
function TowerEndingsPlugin.prototype.syncRuntimeHook(self) -- 589
	local g = _G -- 590
	local ____temp_8 -- 591
	if g.package ~= nil then -- 591
		____temp_8 = g.package.loaded -- 591
	else -- 591
		____temp_8 = nil -- 591
	end -- 591
	local loaded = ____temp_8 -- 591
	if loaded == nil then -- 592
		return -- 593
	end -- 593
	local rawFe = loaded["watch.fe"] -- 595
	if rawFe ~= nil and type(rawFe) == "table" then -- 596
		local watchFe = rawFe -- 597
		if watchFe.towerEndings ~= self then -- 598
			watchFe.towerEndings = self -- 599
		end -- 599
	end -- 599
end -- 589
function TowerEndingsPlugin.prototype.onBindPlay(self, p, view) -- 606
	self:syncRuntimeHook() -- 607
	self.sessionId = self.sessionId + 1 -- 608
	self.loopsActive = false -- 609
	self.prevPhase = p.phase -- 610
	if self.rehearsalActive then -- 612
		return -- 613
	end -- 613
	local route = self:resolveRoute(p, view) -- 616
	local isTower = p.room.key == "tower" -- 617
	local alreadyCutscenePhase = isTower and (p.phase == "tower-given" or p.phase == "tower-end") -- 618
	local alreadyIndoorPhase = isTower and (p.phase == "tower-enter" or p.phase == "tower-desk" or alreadyCutscenePhase) -- 619
	local sameRunIndoorRetry = isTower and self.lastRoomKey == "tower" and self.doorOpened and p.run == self.lastRunRef and route == self.activeRoute and (p.checkpoint > 0 or alreadyIndoorPhase) -- 624
	self.activeRoute = route -- 631
	self.lastRoomKey = p.room.key -- 632
	self.lastRunRef = p.run -- 633
	if not isTower then -- 635
		self:clearSequenceState(false) -- 636
		self.indoorRetryCount = 0 -- 637
		self.doorClosedAfterRetry = false -- 638
		return -- 639
	end -- 639
	if sameRunIndoorRetry or alreadyCutscenePhase then -- 642
		self.indoorRetryCount = self.indoorRetryCount + 1 -- 644
		self.doorClosedAfterRetry = false -- 645
		self:clearSequenceState(true) -- 646
		if p.phase == "tower-end" then -- 647
			self.seqElapsed = ____exports.TOWER_ENDING_TIMINGS.divergeEndSec -- 648
			self:syncDerivedMilestones(self.seqElapsed, route) -- 649
		end -- 649
		return -- 651
	end -- 651
	if p.phase == "tower-enter" or p.phase == "tower-desk" then -- 654
		self:clearSequenceState(false) -- 656
		self.doorOpened = true -- 657
		self.replyKnockCount = 2 -- 658
		self.active = false -- 659
		return -- 660
	end -- 660
	self:clearSequenceState(false) -- 664
	self.indoorRetryCount = 0 -- 665
	self.doorClosedAfterRetry = false -- 666
end -- 606
function TowerEndingsPlugin.prototype.update(self, ctx) -- 669
	self:syncRuntimeHook() -- 670
	self.lastUiW = ctx.uiW -- 671
	self.lastUiH = ctx.uiH -- 672
	local p = ctx.p -- 673
	if not self.rehearsalActive and p.room.key ~= "tower" then -- 675
		if self.loopsActive then -- 676
			ctx.audio:stopLoop("tower_wind_cold", 0.15) -- 677
			ctx.audio:stopLoop("tower_room_warm", 0.15) -- 678
			self.loopsActive = false -- 679
		end -- 679
		self.active = false -- 681
		return -- 682
	end -- 682
	local route = self:resolveRoute(p, ctx.view) -- 685
	self.activeRoute = route -- 686
	if not self.rehearsalActive then -- 688
		self:stepLiveSync(ctx, route) -- 689
	else -- 689
		self:stepRehearsal(ctx, route) -- 691
	end -- 691
	if not self.active then -- 694
		local inInteractiveHall = not self.rehearsalActive and p.room.key == "tower" and (p.phase == "tower-enter" or p.phase == "tower-desk") -- 695
		if self.loopsActive and not inInteractiveHall then -- 697
			ctx.audio:stopLoop("tower_wind_cold", 0.15) -- 698
			ctx.audio:stopLoop("tower_room_warm", 0.15) -- 699
			self.loopsActive = false -- 700
		end -- 700
		return -- 702
	end -- 702
	if not ctx.paused and ctx.worldDt > 0 then -- 706
		self.animTime = self.animTime + ctx.worldDt -- 707
		self:syncDerivedMilestones(self.seqElapsed, route) -- 708
		self:syncAudioCues(ctx.audio, ctx, route) -- 709
		self:stepInputGuard(ctx.input) -- 710
	elseif not ctx.paused then -- 711
		self:syncDerivedMilestones(self.seqElapsed, route) -- 713
		self:stepInputGuard(ctx.input) -- 714
	end -- 714
	self.lastSubtitle = self:composeSubtitle(route) -- 717
end -- 669
function TowerEndingsPlugin.prototype.stepLiveSync(self, ctx, route) -- 720
	local p = ctx.p -- 721
	local phase = p.phase -- 722
	local cameFromKnock = self.prevPhase == "tower-knock" -- 723
	local justEnteredKnock = self.prevPhase ~= "tower-knock" and phase == "tower-knock" -- 724
	local justEnteredEnter = self.prevPhase ~= "tower-enter" and phase == "tower-enter" -- 725
	local justEnteredGiven = self.prevPhase ~= "tower-given" and phase == "tower-given" -- 726
	local justEnteredEnd = self.prevPhase ~= "tower-end" and phase == "tower-end" -- 727
	self.prevPhase = phase -- 728
	if phase == "tower-wait" then -- 730
		self.doorOpenOverlayElapsed = -1 -- 732
		self.active = false -- 733
		return -- 734
	end -- 734
	if phase == "tower-enter" then -- 737
		self.doorOpened = true -- 739
		self.replyKnockCount = math.max(2, self.replyKnockCount) -- 740
		if justEnteredEnter and self.indoorRetryCount == 0 and not ctx.paused then -- 741
			local tick = p.ticks -- 742
			self:playTowerOnce( -- 743
				ctx.audio, -- 743
				"reply1", -- 743
				"sfx", -- 743
				____exports.TOWER_AUDIO_FILES.reply1, -- 743
				0.78, -- 743
				"tower:reply:1", -- 743
				tick -- 743
			) -- 743
			self:playTowerOnce( -- 744
				ctx.audio, -- 744
				"reply2", -- 744
				"sfx", -- 744
				____exports.TOWER_AUDIO_FILES.reply2, -- 744
				0.8, -- 744
				"tower:reply:2", -- 744
				tick -- 744
			) -- 744
			self:playTowerOnce( -- 745
				ctx.audio, -- 745
				"door_open", -- 745
				"sfx", -- 745
				____exports.TOWER_AUDIO_FILES.doorOpen, -- 745
				0.84, -- 745
				"tower:door_open", -- 745
				tick -- 745
			) -- 745
			ctx.audio:playLoop( -- 746
				"tower_room_warm", -- 746
				"ambience", -- 746
				____exports.TOWER_AUDIO_FILES.roomWarm, -- 746
				0.28, -- 746
				tick -- 746
			) -- 746
			self.loopsActive = true -- 747
			if cameFromKnock then -- 748
				self.doorOpenOverlayElapsed = 0 -- 749
			end -- 749
		end -- 749
		if self.doorOpenOverlayElapsed >= 0 then -- 752
			if p.player.x >= p.ox + 520 then -- 753
				self.doorOpenOverlayElapsed = -1 -- 754
			elseif not ctx.paused and ctx.worldDt > 0 then -- 755
				self.doorOpenOverlayElapsed = self.doorOpenOverlayElapsed + ctx.worldDt -- 756
				if self.doorOpenOverlayElapsed >= 0.9 then -- 757
					self.doorOpenOverlayElapsed = -1 -- 758
				end -- 758
			end -- 758
		end -- 758
		self.seqElapsed = math.max(self.seqElapsed, ____exports.TOWER_ENDING_TIMINGS.doorOpenSec) -- 762
		self.active = false -- 763
		self:syncDerivedMilestones(self.seqElapsed, route) -- 764
		return -- 765
	end -- 765
	if phase == "tower-desk" then -- 768
		self.doorOpenOverlayElapsed = -1 -- 770
		self.doorOpened = true -- 771
		self.replyKnockCount = math.max(2, self.replyKnockCount) -- 772
		self.seqElapsed = math.max(self.seqElapsed, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec) -- 773
		self.active = false -- 774
		self:syncDerivedMilestones(self.seqElapsed, route) -- 775
		return -- 776
	end -- 776
	if not self.active then -- 779
		self.active = true -- 780
		self.staleInputMustRelease = ctx.input.interact.held or ctx.input.retry.held or ctx.input.interact.pressed -- 781
		self.confirmReady = false -- 782
	end -- 782
	if justEnteredKnock then -- 785
		self.seqElapsed = p.phaseTick / 60 -- 786
		self.holdElapsed = 0 -- 787
		self.staleInputMustRelease = true -- 788
		self.confirmReady = false -- 789
	elseif justEnteredGiven then -- 790
		self.doorOpened = true -- 791
		self.seqElapsed = math.max(self.seqElapsed, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec) -- 792
	elseif justEnteredEnd then -- 793
		self.doorOpened = true -- 794
		self.seqElapsed = math.max(self.seqElapsed, 3.6 + p.phaseTick / 60) -- 796
	end -- 796
	if not ctx.paused and #ctx.events.rawEvents > 0 then -- 800
		local i = 0 -- 801
		do -- 801
			i = 0 -- 802
			while i < #ctx.events.rawEvents do -- 802
				local ev = ctx.events.rawEvents[i + 1] -- 803
				if ev.name == "knock" then -- 804
					local cnt = type(ev.data.count) == "number" and ev.data.count or self.knockCount + 1 -- 805
					if cnt >= 1 and self.knockCount < 1 then -- 806
						self.knockCount = 1 -- 807
						self:playTowerOnce( -- 808
							ctx.audio, -- 808
							"knock1", -- 808
							"sfx", -- 808
							____exports.TOWER_AUDIO_FILES.knock1, -- 808
							0.88, -- 808
							"tower:knock:1", -- 808
							ev.tick, -- 808
							ev.seq -- 808
						) -- 808
					end -- 808
					if cnt >= 2 and self.knockCount < 2 then -- 810
						self.knockCount = 2 -- 811
						self:playTowerOnce( -- 812
							ctx.audio, -- 812
							"knock2", -- 812
							"sfx", -- 812
							____exports.TOWER_AUDIO_FILES.knock2, -- 812
							0.9, -- 812
							"tower:knock:2", -- 812
							ev.tick, -- 812
							ev.seq -- 812
						) -- 812
					end -- 812
				end -- 812
				i = i + 1 -- 802
			end -- 802
		end -- 802
	end -- 802
	if not ctx.paused and ctx.worldDt > 0 then -- 818
		if phase == "tower-knock" then -- 819
			local backendSec = math.min(____exports.TOWER_ENDING_TIMINGS.doorOpenSec - 0.001, p.phaseTick / 60) -- 821
			self.seqElapsed = math.max(self.seqElapsed + ctx.worldDt, backendSec) -- 822
			if self.seqElapsed > ____exports.TOWER_ENDING_TIMINGS.doorOpenSec - 0.001 then -- 823
				self.seqElapsed = ____exports.TOWER_ENDING_TIMINGS.doorOpenSec - 0.001 -- 824
			end -- 824
		else -- 824
			self.seqElapsed = self.seqElapsed + ctx.worldDt -- 827
			if self.seqElapsed >= ____exports.TOWER_ENDING_TIMINGS.divergeEndSec then -- 828
				self.holdElapsed = self.holdElapsed + ctx.worldDt -- 829
			end -- 829
		end -- 829
	end -- 829
	if self.indoorRetryCount > 0 and not self.doorOpened then -- 834
		self.doorClosedAfterRetry = true -- 835
	end -- 835
	self:syncDerivedMilestones(self.seqElapsed, route) -- 837
end -- 720
function TowerEndingsPlugin.prototype.stepRehearsal(self, ctx, route) -- 840
	self.active = true -- 841
	if not ctx.paused and ctx.worldDt > 0 then -- 842
		self.seqElapsed = self.seqElapsed + ctx.worldDt -- 843
		if self.seqElapsed >= ____exports.TOWER_ENDING_TIMINGS.divergeEndSec then -- 844
			self.holdElapsed = self.holdElapsed + ctx.worldDt -- 845
		end -- 845
	end -- 845
	if self.indoorRetryCount > 0 and not self.doorOpened then -- 848
		self.doorClosedAfterRetry = true -- 849
	end -- 849
	self:syncDerivedMilestones(self.seqElapsed, route) -- 851
end -- 840
function TowerEndingsPlugin.prototype.syncDerivedMilestones(self, t, route) -- 854
	if t >= ____exports.TOWER_ENDING_TIMINGS.knock1Sec and self.knockCount < 1 then -- 855
		self.knockCount = 1 -- 856
	end -- 856
	if t >= ____exports.TOWER_ENDING_TIMINGS.knock2Sec and self.knockCount < 2 then -- 858
		self.knockCount = 2 -- 859
	end -- 859
	if t >= ____exports.TOWER_ENDING_TIMINGS.reply1Sec and self.replyKnockCount < 1 then -- 861
		self.replyKnockCount = 1 -- 862
	end -- 862
	if t >= ____exports.TOWER_ENDING_TIMINGS.reply2Sec and self.replyKnockCount < 2 then -- 864
		self.replyKnockCount = 2 -- 865
	end -- 865
	if t >= ____exports.TOWER_ENDING_TIMINGS.doorOpenSec then -- 867
		self.doorOpened = true -- 868
	end -- 868
	if t >= ____exports.TOWER_ENDING_TIMINGS.row1StartSec and not self.row1Written then -- 871
		self.row1Written = true -- 872
		self.registryAppendCount = self.registryAppendCount + 1 -- 873
	end -- 873
	if route == "soldier" and t >= 4.6 and not self.row2Written then -- 875
		self.row2Written = true -- 876
		self.registryAppendCount = self.registryAppendCount + 1 -- 877
	end -- 877
	if route == "child" and self.row2Written then -- 879
		self.row2Written = false -- 881
		self.registryAppendCount = self.row1Written and 1 or 0 -- 882
	end -- 882
end -- 854
function TowerEndingsPlugin.prototype.stepInputGuard(self, input) -- 886
	local keyHeld = input.interact.held or input.retry.held -- 887
	local keyPressed = input.interact.pressed or input.retry.pressed -- 888
	local readyTime = self.seqElapsed >= ____exports.TOWER_ENDING_TIMINGS.holdReadySec -- 889
	if self.staleInputMustRelease then -- 891
		if not keyHeld then -- 892
			self.staleInputMustRelease = false -- 893
		elseif keyPressed then -- 894
			self.earlyInputBlockedCount = self.earlyInputBlockedCount + 1 -- 895
		end -- 895
		self.confirmReady = false -- 897
		return -- 898
	end -- 898
	if not readyTime then -- 901
		if keyPressed then -- 902
			self.earlyInputBlockedCount = self.earlyInputBlockedCount + 1 -- 903
			self.staleInputMustRelease = keyHeld -- 904
		end -- 904
		self.confirmReady = false -- 906
		return -- 907
	end -- 907
	self.confirmReady = true -- 910
	if self.rehearsalActive and keyPressed then -- 911
		self.rehearsalAcknowledged = true -- 912
	end -- 912
end -- 886
function TowerEndingsPlugin.prototype.playTowerOnce(self, audio, tag, track, path, volume, cueId, tick, seq) -- 916
	if seq == nil then -- 924
		seq = -1 -- 924
	end -- 924
	local dedupeKey = (("tower:s" .. tostring(self.sessionId)) .. ":") .. tag -- 926
	audio:playOnce( -- 927
		dedupeKey, -- 927
		track, -- 927
		path, -- 927
		volume, -- 927
		cueId, -- 927
		tick, -- 927
		seq -- 927
	) -- 927
end -- 916
function TowerEndingsPlugin.prototype.syncAudioCues(self, audio, ctx, route) -- 930
	local t = self.seqElapsed -- 931
	local tick = ctx.p.ticks -- 932
	local indoorK = smoothstep(____exports.TOWER_ENDING_TIMINGS.doorOpenSec, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec + 0.5, t) -- 933
	self.loopsActive = true -- 936
	audio:playLoop( -- 937
		"tower_wind_cold", -- 937
		"wind", -- 937
		____exports.TOWER_AUDIO_FILES.windCold, -- 937
		lerp(0.36, 0.14, indoorK), -- 937
		tick -- 937
	) -- 937
	if indoorK > 0.05 then -- 938
		audio:playLoop( -- 939
			"tower_room_warm", -- 939
			"ambience", -- 939
			____exports.TOWER_AUDIO_FILES.roomWarm, -- 939
			lerp(0.06, 0.34, indoorK), -- 939
			tick -- 939
		) -- 939
	end -- 939
	if self.indoorRetryCount == 0 then -- 943
		if t >= ____exports.TOWER_ENDING_TIMINGS.knock1Sec then -- 944
			self:playTowerOnce( -- 945
				audio, -- 945
				"knock1", -- 945
				"sfx", -- 945
				____exports.TOWER_AUDIO_FILES.knock1, -- 945
				0.88, -- 945
				"tower:knock:1", -- 945
				tick -- 945
			) -- 945
		end -- 945
		if t >= ____exports.TOWER_ENDING_TIMINGS.knock2Sec then -- 947
			self:playTowerOnce( -- 948
				audio, -- 948
				"knock2", -- 948
				"sfx", -- 948
				____exports.TOWER_AUDIO_FILES.knock2, -- 948
				0.9, -- 948
				"tower:knock:2", -- 948
				tick -- 948
			) -- 948
		end -- 948
		if t >= ____exports.TOWER_ENDING_TIMINGS.reply1Sec then -- 950
			self:playTowerOnce( -- 951
				audio, -- 951
				"reply1", -- 951
				"sfx", -- 951
				____exports.TOWER_AUDIO_FILES.reply1, -- 951
				0.78, -- 951
				"tower:reply:1", -- 951
				tick -- 951
			) -- 951
		end -- 951
		if t >= ____exports.TOWER_ENDING_TIMINGS.reply2Sec then -- 953
			self:playTowerOnce( -- 954
				audio, -- 954
				"reply2", -- 954
				"sfx", -- 954
				____exports.TOWER_AUDIO_FILES.reply2, -- 954
				0.8, -- 954
				"tower:reply:2", -- 954
				tick -- 954
			) -- 954
		end -- 954
		if t >= ____exports.TOWER_ENDING_TIMINGS.doorOpenSec then -- 956
			self:playTowerOnce( -- 957
				audio, -- 957
				"door_open", -- 957
				"sfx", -- 957
				____exports.TOWER_AUDIO_FILES.doorOpen, -- 957
				0.84, -- 957
				"tower:door_open", -- 957
				tick -- 957
			) -- 957
		end -- 957
	end -- 957
	if t >= 1.5 then -- 961
		self:playTowerOnce( -- 962
			audio, -- 962
			"book_open", -- 962
			"sfx", -- 962
			____exports.TOWER_AUDIO_FILES.bookOpen, -- 962
			0.82, -- 962
			"tower:book_open", -- 962
			tick -- 962
		) -- 962
	end -- 962
	if t >= ____exports.TOWER_ENDING_TIMINGS.row1StartSec then -- 964
		self:playTowerOnce( -- 965
			audio, -- 965
			"brush1", -- 965
			"sfx", -- 965
			____exports.TOWER_AUDIO_FILES.brush1, -- 965
			0.8, -- 965
			"tower:brush:row1", -- 965
			tick -- 965
		) -- 965
	end -- 965
	if route == "child" then -- 968
		if t >= 4.35 then -- 969
			self:playTowerOnce( -- 970
				audio, -- 970
				"f03_line", -- 970
				"voice", -- 970
				____exports.TOWER_AUDIO_FILES.lineXiaomanLamp, -- 970
				0.86, -- 970
				"tower:f03:line_lamp", -- 970
				tick -- 970
			) -- 970
		end -- 970
		if t >= 4.45 then -- 972
			self:playTowerOnce( -- 973
				audio, -- 973
				"f03_bowl", -- 973
				"sfx", -- 973
				____exports.TOWER_AUDIO_FILES.bowlSet, -- 973
				0.8, -- 973
				"tower:bowl_set", -- 973
				tick -- 973
			) -- 973
		end -- 973
		if t >= 5.2 then -- 975
			self:playTowerOnce( -- 976
				audio, -- 976
				"f03_lamp", -- 976
				"sfx", -- 976
				____exports.TOWER_AUDIO_FILES.lampMove, -- 976
				0.82, -- 976
				"tower:f03:lamp_move", -- 976
				tick -- 976
			) -- 976
		end -- 976
	else -- 976
		if t >= 4.28 then -- 979
			self:playTowerOnce( -- 980
				audio, -- 980
				"m03_line", -- 980
				"voice", -- 980
				____exports.TOWER_AUDIO_FILES.lineZhoushuName, -- 980
				0.9, -- 980
				"tower:m03:line_name", -- 980
				tick -- 980
			) -- 980
		end -- 980
		if t >= 4.62 then -- 982
			self:playTowerOnce( -- 983
				audio, -- 983
				"brush2", -- 983
				"sfx", -- 983
				____exports.TOWER_AUDIO_FILES.brush2, -- 983
				0.82, -- 983
				"tower:brush:row2", -- 983
				tick -- 983
			) -- 983
		end -- 983
		if t >= 5.55 then -- 985
			self:playTowerOnce( -- 986
				audio, -- 986
				"m03_needle", -- 986
				"sfx", -- 986
				____exports.TOWER_AUDIO_FILES.needlePlace, -- 986
				0.8, -- 986
				"tower:m03:needle_place", -- 986
				tick -- 986
			) -- 986
		end -- 986
		if t >= 6.02 then -- 988
			self:playTowerOnce( -- 989
				audio, -- 989
				"m03_bowl", -- 989
				"sfx", -- 989
				____exports.TOWER_AUDIO_FILES.bowlSet, -- 989
				0.82, -- 989
				"tower:bowl_set", -- 989
				tick -- 989
			) -- 989
		end -- 989
	end -- 989
end -- 930
function TowerEndingsPlugin.prototype.composeSubtitle(self, route) -- 994
	local t = self.seqElapsed -- 995
	if t < ____exports.TOWER_ENDING_TIMINGS.reply1Sec then -- 996
		return "[两下轻敲]  门外厚木上传来两声轻敲。" -- 997
	end -- 997
	if t < ____exports.TOWER_ENDING_TIMINGS.doorOpenSec then -- 999
		return "[门内回敲]  静默一息，门后轻轻回敲两声。" -- 1000
	end -- 1000
	if t < ____exports.TOWER_ENDING_TIMINGS.indoorCutSec then -- 1002
		return route == "child" and "守卒推门提灯，暖光先照见她腕上的针套。" or "守卒推门提灯，周戍牵小满一同跨过门槛。" -- 1003
	end -- 1003
	if t < ____exports.TOWER_ENDING_TIMINGS.row1StartSec then -- 1007
		return route == "child" and "她把针套与纸条摊在案前，守卒展开收籍末页。" or "两人站在值夜室内，守卒摊开收籍末页。" -- 1008
	end -- 1008
	if t < ____exports.TOWER_ENDING_TIMINGS.pivotStartSec then -- 1012
		return "守卒蘸墨提笔，在第一行写下「小满」。" -- 1013
	end -- 1013
	if t < ____exports.TOWER_ENDING_TIMINGS.pivotEndSec then -- 1015
		return "笔尖停在第二行上方。" -- 1016
	end -- 1016
	if route == "child" then -- 1018
		if t < 6.7 then -- 1019
			return F03_DIALOGUE -- 1020
		end -- 1020
		return "" -- 1022
	end -- 1022
	if t < 5.45 then -- 1024
		return M03_DIALOGUE -- 1025
	end -- 1025
	if t < 6.85 then -- 1027
		return "守卒写满第二行。小满解下针套轻放案上，两只手端起热碗。" -- 1028
	end -- 1028
	return "" -- 1030
end -- 994
function TowerEndingsPlugin.prototype.drawCutsceneOverlay(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 1035
	if not self.active then -- 1042
		if not self.rehearsalActive and ctx.p.room.key == "tower" and ctx.p.phase == "tower-enter" and self.doorOpenOverlayElapsed >= 0 then -- 1043
			local u = clamp01(self.doorOpenOverlayElapsed / 0.9) -- 1045
			local fade = 1 - smoothstep(0.28, 1, u) -- 1046
			if fade > 0.02 then -- 1047
				local route = self.activeRoute -- 1048
				local openK = smoothstep(0, 0.55, u) -- 1049
				local cx = ctx.uiW * 0.5 -- 1050
				local cy = ctx.uiH * 0.46 -- 1051
				uiDraw:drawRect( -- 1052
					Rect(0, 0, ctx.uiW, ctx.uiH), -- 1052
					Color( -- 1052
						8, -- 1052
						10, -- 1052
						16, -- 1052
						math.floor(145 * fade + 0.5) -- 1052
					) -- 1052
				) -- 1052
				fillRadialGlow( -- 1053
					uiGlow, -- 1054
					cx + 42 * (1 - openK), -- 1055
					cy + 16, -- 1056
					ctx.uiW * (0.26 + 0.18 * openK), -- 1057
					ctx.uiH * (0.34 + 0.16 * openK), -- 1058
					Color( -- 1059
						248, -- 1059
						212, -- 1059
						144, -- 1059
						math.floor(128 * fade + 0.5) -- 1059
					), -- 1059
					Color(220, 154, 72, 0), -- 1060
					18 -- 1061
				) -- 1061
				self:drawMingLantern( -- 1063
					uiInkDraw, -- 1063
					uiGlow, -- 1063
					cx + 66 - openK * 24, -- 1063
					cy + 28, -- 1063
					1.05, -- 1063
					fade * (0.45 + 0.55 * openK), -- 1063
					1 -- 1063
				) -- 1063
				local cap = route == "child" and "守卒推门提灯，探身望向门外。" or "守卒推门提灯，暖光洒向门槛前的兄妹。" -- 1064
				drawSilkVeil( -- 1067
					uiDraw, -- 1067
					uiArt, -- 1067
					"tower_door_open_veil", -- 1067
					cx, -- 1067
					ctx.uiH - 86, -- 1067
					560, -- 1067
					38, -- 1067
					PALETTE.inkWarm, -- 1067
					0.78 * fade, -- 1067
					2 -- 1067
				) -- 1067
				ctx.texts:put( -- 1068
					"sm", -- 1068
					cap, -- 1068
					cx, -- 1068
					ctx.uiH - 86, -- 1068
					toColor(PALETTE.amberCore), -- 1068
					0.5, -- 1068
					0.5, -- 1068
					"Center", -- 1068
					1, -- 1068
					fade, -- 1068
					0.08 -- 1068
				) -- 1068
			end -- 1068
		end -- 1068
		return false -- 1071
	end -- 1071
	local route = self.activeRoute -- 1074
	local t = self.seqElapsed -- 1075
	local lampProg = route == "child" and smoothstep(5.2, 6.75, t) or 0 -- 1076
	local scaled = computeScaledAnchors(ctx.uiW, ctx.uiH, lampProg) -- 1077
	local s = scaled.s -- 1078
	local ox = scaled.ox -- 1079
	local oy = scaled.oy -- 1080
	uiDraw:drawRect( -- 1083
		Rect(0, 0, ctx.uiW, ctx.uiH), -- 1083
		Color(8, 10, 16, 255) -- 1083
	) -- 1083
	if t < ____exports.TOWER_ENDING_TIMINGS.indoorCutSec then -- 1085
		self:drawAct1PorchAndDoor( -- 1087
			uiDraw, -- 1087
			uiInkDraw, -- 1087
			uiArt, -- 1087
			uiGlow, -- 1087
			ctx, -- 1087
			route, -- 1087
			s, -- 1087
			ox, -- 1087
			oy -- 1087
		) -- 1087
		local fadeOut = smoothstep(1.22, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec, t) -- 1089
		if fadeOut > 0.01 then -- 1090
			uiInkDraw:drawRect( -- 1091
				Rect(0, 0, ctx.uiW, ctx.uiH), -- 1091
				Color( -- 1091
					8, -- 1091
					10, -- 1091
					16, -- 1091
					math.floor(230 * fadeOut + 0.5) -- 1091
				) -- 1091
			) -- 1091
		end -- 1091
	else -- 1091
		self:drawAct2And3Guardroom( -- 1095
			uiDraw, -- 1095
			uiInkDraw, -- 1095
			uiArt, -- 1095
			uiGlow, -- 1095
			ctx, -- 1095
			route, -- 1095
			lampProg, -- 1095
			s, -- 1095
			ox, -- 1095
			oy -- 1095
		) -- 1095
		local fadeIn = 1 - smoothstep(____exports.TOWER_ENDING_TIMINGS.indoorCutSec, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec + 0.24, t) -- 1096
		if fadeIn > 0.01 then -- 1097
			uiInkDraw:drawRect( -- 1098
				Rect(0, 0, ctx.uiW, ctx.uiH), -- 1098
				Color( -- 1098
					8, -- 1098
					10, -- 1098
					16, -- 1098
					math.floor(220 * fadeIn + 0.5) -- 1098
				) -- 1098
			) -- 1098
		end -- 1098
	end -- 1098
	local barH = math.floor(____exports.TOWER_SHOT_LAYOUT.letterboxH * s + 0.5) -- 1103
	uiInkDraw:drawRect( -- 1104
		Rect(0, ctx.uiH - barH, ctx.uiW, barH), -- 1104
		Color(7, 9, 14, 248) -- 1104
	) -- 1104
	uiInkDraw:drawRect( -- 1105
		Rect(0, 0, ctx.uiW, barH), -- 1105
		Color(7, 9, 14, 248) -- 1105
	) -- 1105
	uiInkDraw:drawSegment( -- 1106
		Vec2(0, ctx.uiH - barH), -- 1106
		Vec2(ctx.uiW, ctx.uiH - barH), -- 1106
		0.9, -- 1106
		toColor(PALETTE.silkDim, 82) -- 1106
	) -- 1106
	uiInkDraw:drawSegment( -- 1107
		Vec2(0, barH), -- 1107
		Vec2(ctx.uiW, barH), -- 1107
		0.9, -- 1107
		toColor(PALETTE.silkDim, 82) -- 1107
	) -- 1107
	self:drawDialogueSubtitle( -- 1110
		uiDraw, -- 1110
		uiInkDraw, -- 1110
		uiArt, -- 1110
		ctx, -- 1110
		route, -- 1110
		s, -- 1110
		barH -- 1110
	) -- 1110
	return true -- 1112
end -- 1035
function TowerEndingsPlugin.prototype.drawAct1PorchAndDoor(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, route, s, ox, oy) -- 1117
	local t = self.seqElapsed -- 1128
	local isLowpoly = route == "child" -- 1129
	local openK = smoothstep(____exports.TOWER_ENDING_TIMINGS.doorOpenSec, 1.24, t) -- 1130
	local doorCx = ox + ____exports.TOWER_SHOT_LAYOUT.doorCenterX * s -- 1131
	local threshY = oy + ____exports.TOWER_SHOT_LAYOUT.thresholdY * s -- 1132
	local doorW = ____exports.TOWER_SHOT_LAYOUT.doorW * s -- 1133
	local doorH = ____exports.TOWER_SHOT_LAYOUT.doorH * s -- 1134
	local doorL = doorCx - doorW * 0.5 -- 1135
	local doorR = doorCx + doorW * 0.5 -- 1136
	local k1Pulse = math.exp(-((t - ____exports.TOWER_ENDING_TIMINGS.knock1Sec) / 0.055) ^ 2) -- 1139
	local k2Pulse = math.exp(-((t - ____exports.TOWER_ENDING_TIMINGS.knock2Sec) / 0.055) ^ 2) -- 1140
	local r1Pulse = math.exp(-((t - ____exports.TOWER_ENDING_TIMINGS.reply1Sec) / 0.06) ^ 2) -- 1141
	local r2Pulse = math.exp(-((t - ____exports.TOWER_ENDING_TIMINGS.reply2Sec) / 0.06) ^ 2) -- 1142
	local doorShakeX = (k1Pulse + k2Pulse) * 2.4 * s * math.sin(t * 95) + (r1Pulse + r2Pulse) * 1.4 * s * math.sin(t * 80) -- 1143
	if isLowpoly then -- 1146
		local light = lerpLightRig(TOWER_COLD_DAWN_LIGHT, TOWER_WEST_LAMP_LIGHT, openK * 0.62) -- 1148
		fillVGradRect( -- 1149
			uiDraw, -- 1150
			0, -- 1150
			0, -- 1150
			ctx.uiW, -- 1150
			ctx.uiH, -- 1150
			Color(12, 16, 26, 255), -- 1151
			Color(20, 28, 44, 255) -- 1152
		) -- 1152
		local wallCol = shadeSurface( -- 1155
			MING_MATERIALS.mingBrickDark.base, -- 1155
			vec3(0, 0, -1), -- 1155
			24, -- 1155
			1, -- 1155
			light, -- 1155
			MING_MATERIALS.mingBrickDark -- 1155
		) -- 1155
		local jambCol = shadeSurface( -- 1156
			MING_MATERIALS.mingBrick.base, -- 1156
			vec3(0.75, 0.15, -0.64), -- 1156
			10, -- 1156
			1, -- 1156
			light, -- 1156
			MING_MATERIALS.mingBrick -- 1156
		) -- 1156
		local jambRCol = shadeSurface( -- 1157
			MING_MATERIALS.mingBrick.base, -- 1157
			vec3(-0.75, 0.15, -0.64), -- 1157
			10, -- 1157
			1, -- 1157
			light, -- 1157
			MING_MATERIALS.mingBrick -- 1157
		) -- 1157
		local lintelCol = shadeSurface( -- 1158
			MING_MATERIALS.mingStoneStep.base, -- 1158
			vec3(0, -0.55, -0.83), -- 1158
			6, -- 1158
			1, -- 1158
			light, -- 1158
			MING_MATERIALS.mingStoneStep -- 1158
		) -- 1158
		local stepCol = shadeSurface( -- 1159
			MING_MATERIALS.mingStoneStep.base, -- 1159
			vec3(0, 0.92, -0.39), -- 1159
			0, -- 1159
			1, -- 1159
			light, -- 1159
			MING_MATERIALS.mingStoneStep -- 1159
		) -- 1159
		uiDraw:drawRect( -- 1161
			Rect(0, threshY, doorL - 26 * s, ctx.uiH - threshY), -- 1161
			toColor(wallCol) -- 1161
		) -- 1161
		uiDraw:drawRect( -- 1162
			Rect(doorR + 26 * s, threshY, ctx.uiW - (doorR + 26 * s), ctx.uiH - threshY), -- 1162
			toColor(wallCol) -- 1162
		) -- 1162
		uiDraw:drawPolygon( -- 1164
			{ -- 1164
				Vec2(doorL - 26 * s, threshY), -- 1165
				Vec2(doorL, threshY + 12 * s), -- 1166
				Vec2(doorL, threshY + doorH - 8 * s), -- 1167
				Vec2(doorL - 26 * s, threshY + doorH + 18 * s) -- 1168
			}, -- 1168
			toColor(jambCol), -- 1169
			1, -- 1169
			toColor(PALETTE.silkDim, 68) -- 1169
		) -- 1169
		uiDraw:drawPolygon( -- 1170
			{ -- 1170
				Vec2(doorR + 26 * s, threshY), -- 1171
				Vec2(doorR, threshY + 12 * s), -- 1172
				Vec2(doorR, threshY + doorH - 8 * s), -- 1173
				Vec2(doorR + 26 * s, threshY + doorH + 18 * s) -- 1174
			}, -- 1174
			toColor(jambRCol), -- 1175
			1, -- 1175
			toColor(PALETTE.silkDim, 68) -- 1175
		) -- 1175
		uiDraw:drawPolygon( -- 1177
			{ -- 1177
				Vec2(doorL - 44 * s, threshY + doorH + 18 * s), -- 1178
				Vec2(doorR + 44 * s, threshY + doorH + 18 * s), -- 1179
				Vec2(doorR + 58 * s, threshY + doorH + 92 * s), -- 1180
				Vec2(doorL - 58 * s, threshY + doorH + 92 * s) -- 1181
			}, -- 1181
			toColor(lintelCol), -- 1182
			1.1, -- 1182
			toColor(STONE_EDGE_FALLBACK, 130) -- 1182
		) -- 1182
		uiDraw:drawRect( -- 1184
			Rect(0, 0, ctx.uiW, threshY), -- 1184
			Color(16, 20, 30, 255) -- 1184
		) -- 1184
		uiDraw:drawPolygon( -- 1185
			{ -- 1185
				Vec2(doorL - 58 * s, threshY - 20 * s), -- 1186
				Vec2(doorR + 58 * s, threshY - 20 * s), -- 1187
				Vec2(doorR + 28 * s, threshY + 12 * s), -- 1188
				Vec2(doorL - 28 * s, threshY + 12 * s) -- 1189
			}, -- 1189
			toColor(stepCol), -- 1190
			1, -- 1190
			toColor(STONE_EDGE_FALLBACK, 150) -- 1190
		) -- 1190
		uiDraw:drawPolygon( -- 1192
			{ -- 1192
				Vec2(0, 0), -- 1193
				Vec2(142 * s, 0), -- 1194
				Vec2(114 * s, ctx.uiH), -- 1195
				Vec2(0, ctx.uiH) -- 1196
			}, -- 1196
			Color(10, 14, 22, 220) -- 1197
		) -- 1197
		uiDraw:drawPolygon( -- 1198
			{ -- 1198
				Vec2(ctx.uiW - 142 * s, 0), -- 1199
				Vec2(ctx.uiW, 0), -- 1200
				Vec2(ctx.uiW, ctx.uiH), -- 1201
				Vec2(ctx.uiW - 114 * s, ctx.uiH) -- 1202
			}, -- 1202
			Color(10, 14, 22, 220) -- 1203
		) -- 1203
	else -- 1203
		fillVGradRect( -- 1206
			uiDraw, -- 1207
			0, -- 1207
			0, -- 1207
			ctx.uiW, -- 1207
			ctx.uiH, -- 1207
			Color(18, 22, 32, 255), -- 1208
			Color(32, 38, 52, 255) -- 1209
		) -- 1209
		uiDraw:drawPolygon( -- 1212
			{ -- 1212
				Vec2(0, threshY), -- 1213
				Vec2(doorL, threshY), -- 1214
				Vec2(doorL, threshY + 188 * s), -- 1215
				Vec2(doorL * 0.55, threshY + 230 * s), -- 1216
				Vec2(doorL * 0.22, threshY + 172 * s), -- 1217
				Vec2(0, threshY + 196 * s) -- 1218
			}, -- 1218
			Color(26, 30, 40, 235) -- 1219
		) -- 1219
		uiDraw:drawPolygon( -- 1220
			{ -- 1220
				Vec2(doorR, threshY), -- 1221
				Vec2(ctx.uiW, threshY), -- 1222
				Vec2(ctx.uiW, threshY + 218 * s), -- 1223
				Vec2(doorR + (ctx.uiW - doorR) * 0.56, threshY + 248 * s), -- 1224
				Vec2(doorR, threshY + 178 * s) -- 1225
			}, -- 1225
			Color(26, 30, 40, 235) -- 1226
		) -- 1226
		uiDraw:drawRect( -- 1228
			Rect(0, threshY, doorL, ctx.uiH - threshY), -- 1228
			Color(54, 56, 62, 255), -- 1228
			1, -- 1228
			Color(88, 90, 96, 155) -- 1228
		) -- 1228
		uiDraw:drawRect( -- 1229
			Rect(doorR, threshY, ctx.uiW - doorR, ctx.uiH - threshY), -- 1229
			Color(54, 56, 62, 255), -- 1229
			1, -- 1229
			Color(88, 90, 96, 155) -- 1229
		) -- 1229
		uiDraw:drawRect( -- 1230
			Rect(doorL - 28 * s, threshY + doorH, doorW + 56 * s, 68 * s), -- 1230
			Color(72, 68, 62, 255), -- 1230
			1, -- 1230
			Color(124, 114, 100, 175) -- 1230
		) -- 1230
		local row = 0 -- 1231
		do -- 1231
			row = 0 -- 1232
			while row < 10 do -- 1232
				local by = threshY + row * 46 * s -- 1233
				uiDraw:drawSegment( -- 1234
					Vec2(0, by), -- 1234
					Vec2(doorL, by), -- 1234
					1, -- 1234
					Color(34, 36, 42, 175) -- 1234
				) -- 1234
				uiDraw:drawSegment( -- 1235
					Vec2(doorR, by), -- 1235
					Vec2(ctx.uiW, by), -- 1235
					1, -- 1235
					Color(34, 36, 42, 175) -- 1235
				) -- 1235
				local stag = row % 2 * 34 * s -- 1236
				local col = 0 -- 1237
				do -- 1237
					col = 0 -- 1238
					while col < 7 do -- 1238
						local lx = stag + col * 68 * s -- 1239
						if lx > 4 * s and lx < doorL - 4 * s then -- 1240
							uiDraw:drawSegment( -- 1241
								Vec2(lx, by), -- 1241
								Vec2(lx, by + 46 * s), -- 1241
								0.9, -- 1241
								Color(36, 38, 44, 130) -- 1241
							) -- 1241
						end -- 1241
						local rx = doorR + stag + col * 68 * s -- 1243
						if rx > doorR + 4 * s and rx < ctx.uiW - 4 * s then -- 1244
							uiDraw:drawSegment( -- 1245
								Vec2(rx, by), -- 1245
								Vec2(rx, by + 46 * s), -- 1245
								0.9, -- 1245
								Color(36, 38, 44, 130) -- 1245
							) -- 1245
						end -- 1245
						col = col + 1 -- 1238
					end -- 1238
				end -- 1238
				row = row + 1 -- 1232
			end -- 1232
		end -- 1232
		uiDraw:drawRect( -- 1250
			Rect(0, 0, ctx.uiW, threshY), -- 1250
			Color(28, 26, 28, 255) -- 1250
		) -- 1250
		uiDraw:drawRect( -- 1251
			Rect(doorL - 36 * s, threshY - 12 * s, doorW + 72 * s, 22 * s), -- 1251
			Color(96, 94, 92, 255), -- 1251
			1, -- 1251
			Color(156, 152, 144, 175) -- 1251
		) -- 1251
	end -- 1251
	uiArt:tryPlacePath( -- 1255
		"assets/art/tex_diorama_ming.clip|ming_brick", -- 1255
		"fe05_porch_wall_l", -- 1255
		doorL * 0.5, -- 1255
		threshY + (ctx.uiH - threshY) * 0.5, -- 1255
		math.max(12, doorL), -- 1255
		math.max(12, ctx.uiH - threshY), -- 1255
		{ -- 1255
			color = isLowpoly and Color(86, 98, 114, 255) or Color(118, 114, 110, 255), -- 1256
			opacity = 0.42, -- 1257
			smooth = true, -- 1258
			layer = 0 -- 1259
		} -- 1259
	) -- 1259
	uiArt:tryPlacePath( -- 1261
		"assets/art/tex_diorama_ming.clip|ming_brick", -- 1261
		"fe05_porch_wall_r", -- 1261
		doorR + (ctx.uiW - doorR) * 0.5, -- 1261
		threshY + (ctx.uiH - threshY) * 0.5, -- 1261
		math.max(12, ctx.uiW - doorR), -- 1261
		math.max(12, ctx.uiH - threshY), -- 1261
		{ -- 1261
			color = isLowpoly and Color(86, 98, 114, 255) or Color(118, 114, 110, 255), -- 1262
			opacity = 0.42, -- 1263
			smooth = true, -- 1264
			layer = 0 -- 1265
		} -- 1265
	) -- 1265
	local innerWarm = 0.22 + openK * 0.78 + (r1Pulse + r2Pulse) * 0.14 -- 1269
	fillVGradRect( -- 1270
		uiDraw, -- 1271
		doorL, -- 1271
		threshY + 8 * s, -- 1271
		doorW, -- 1271
		doorH - 8 * s, -- 1271
		Color( -- 1272
			46, -- 1272
			32, -- 1272
			20, -- 1272
			math.floor(255 * math.min(1, innerWarm + 0.15) + 0.5) -- 1272
		), -- 1272
		Color( -- 1273
			118, -- 1273
			82, -- 1273
			42, -- 1273
			math.floor(255 * math.min(1, innerWarm) + 0.5) -- 1273
		) -- 1273
	) -- 1273
	local leafW = math.max(26 * s, doorW * (1 - openK * 0.76)) -- 1277
	local leafX = doorL + doorShakeX * (1 - openK) -- 1278
	if not uiArt:tryPlacePath( -- 1279
		"assets/art/cutscene_story_parts.clip|tower_porch_door", -- 1280
		"fe05_porch_door_leaf", -- 1281
		leafX + leafW * 0.5, -- 1282
		threshY + 10 * s, -- 1283
		leafW, -- 1284
		doorH - 12 * s, -- 1285
		{ -- 1286
			anchorX = 0.5, -- 1287
			anchorY = 0, -- 1288
			color = isLowpoly and Color(204, 212, 224, 255) or Color(238, 228, 214, 255), -- 1289
			opacity = 0.98, -- 1290
			smooth = true, -- 1291
			layer = 1 -- 1292
		} -- 1292
	) then -- 1292
		local woodCol = isLowpoly and toColor(shadeSurface( -- 1295
			MING_MATERIALS.mingTimberDark.base, -- 1296
			vec3(-0.2, 0.25, -0.95), -- 1296
			4, -- 1296
			1, -- 1296
			TOWER_WEST_LAMP_LIGHT, -- 1296
			MING_MATERIALS.mingTimberDark -- 1296
		)) or Color(76, 54, 38, 255) -- 1297
		uiDraw:drawRect( -- 1298
			Rect(leafX, threshY + 12 * s, leafW, doorH - 14 * s), -- 1299
			woodCol, -- 1300
			1.4, -- 1301
			Color(138, 106, 74, 185) -- 1302
		) -- 1302
	end -- 1302
	local seamGlowA = math.floor(92 + openK * 145 + (r1Pulse + r2Pulse) * 48 + 0.5) -- 1307
	fillRadialGlow( -- 1308
		uiGlow, -- 1309
		doorCx + openK * 24 * s, -- 1309
		threshY + 14 * s, -- 1309
		(92 + openK * 120) * s, -- 1310
		(26 + openK * 58) * s, -- 1310
		Color( -- 1311
			246, -- 1311
			204, -- 1311
			134, -- 1311
			math.min(220, seamGlowA) -- 1311
		), -- 1311
		Color(220, 156, 72, 0), -- 1312
		18 -- 1313
	) -- 1313
	local kx = ox + ____exports.TOWER_SHOT_LAYOUT.knockHandX * s -- 1317
	local ky = oy + ____exports.TOWER_SHOT_LAYOUT.knockHandY * s -- 1318
	if k1Pulse > 0.08 or k2Pulse > 0.08 then -- 1319
		local amp = math.max(k1Pulse, k2Pulse) -- 1320
		local r = (18 + (1 - amp) * 34) * s -- 1321
		strokeEllipse( -- 1322
			uiInkDraw, -- 1322
			kx + 24 * s, -- 1322
			ky, -- 1322
			r, -- 1322
			r * 0.85, -- 1322
			1.8 * s, -- 1322
			toColor( -- 1322
				PALETTE.amberCore, -- 1322
				math.floor(210 * amp + 0.5) -- 1322
			), -- 1322
			24 -- 1322
		) -- 1322
	end -- 1322
	if r1Pulse > 0.08 or r2Pulse > 0.08 then -- 1324
		local amp = math.max(r1Pulse, r2Pulse) -- 1325
		local r = (24 + (1 - amp) * 42) * s -- 1326
		strokeEllipse( -- 1327
			uiInkDraw, -- 1327
			doorCx + 30 * s, -- 1327
			ky + 16 * s, -- 1327
			r, -- 1327
			r * 0.9, -- 1327
			1.6 * s, -- 1327
			toColor( -- 1327
				PALETTE.amber, -- 1327
				math.floor(185 * amp + 0.5) -- 1327
			), -- 1327
			24 -- 1327
		) -- 1327
	end -- 1327
	if openK > 0.05 then -- 1331
		local lanX = ox + ____exports.TOWER_SHOT_LAYOUT.doorLanternX * s + (1 - openK) * 42 * s -- 1332
		local lanY = oy + ____exports.TOWER_SHOT_LAYOUT.doorLanternY * s -- 1333
		uiInkDraw:drawPolygon( -- 1335
			{ -- 1335
				Vec2(lanX + 76 * s, lanY + 42 * s), -- 1336
				Vec2(lanX + 12 * s, lanY + 34 * s), -- 1337
				Vec2(lanX + 8 * s, lanY + 12 * s), -- 1338
				Vec2(lanX + 78 * s, lanY + 12 * s) -- 1339
			}, -- 1339
			Color( -- 1340
				54, -- 1340
				48, -- 1340
				44, -- 1340
				math.floor(240 * openK + 0.5) -- 1340
			), -- 1340
			1, -- 1340
			Color( -- 1340
				98, -- 1340
				86, -- 1340
				74, -- 1340
				math.floor(180 * openK + 0.5) -- 1340
			) -- 1340
		) -- 1340
		self:drawMingLantern( -- 1341
			uiInkDraw, -- 1341
			uiGlow, -- 1341
			lanX, -- 1341
			lanY - 14 * s, -- 1341
			1.08 * s, -- 1341
			openK, -- 1341
			1 -- 1341
		) -- 1341
		fillRadialGlow( -- 1343
			uiGlow, -- 1344
			kx + 12 * s, -- 1344
			ky - 14 * s, -- 1344
			148 * s, -- 1345
			128 * s, -- 1345
			Color( -- 1346
				246, -- 1346
				208, -- 1346
				142, -- 1346
				math.floor(98 * openK + 0.5) -- 1346
			), -- 1346
			Color(232, 174, 92, 0), -- 1347
			18 -- 1348
		) -- 1348
	end -- 1348
	local stepInX = openK * 44 * s -- 1353
	local xiaomanX = doorCx - 66 * s + stepInX -- 1354
	local xiaomanY = threshY - 2 * s -- 1355
	uiDraw:drawEllipse( -- 1357
		Vec2(xiaomanX, xiaomanY + 2 * s), -- 1357
		34 * s, -- 1357
		8 * s, -- 1357
		Color(4, 6, 12, 190) -- 1357
	) -- 1357
	local childSlot = (k1Pulse > 0.25 or k2Pulse > 0.25) and "child_knock" or (openK > 0.45 and "child_offer" or "child_idle") -- 1358
	uiArt:tryPlace( -- 1359
		childSlot, -- 1359
		"fe05_porch_child", -- 1359
		xiaomanX, -- 1359
		xiaomanY, -- 1359
		108 * s, -- 1359
		148 * s, -- 1359
		{facing = 1, opacity = 0.98, layer = 2} -- 1359
	) -- 1359
	if openK > 0.15 then -- 1363
		local wristX = xiaomanX + 22 * s -- 1364
		local wristY = xiaomanY + 76 * s -- 1365
		uiInkDraw:drawRect( -- 1366
			Rect(wristX - 7 * s, wristY - 5 * s, 14 * s, 11 * s), -- 1367
			Color( -- 1368
				142, -- 1368
				118, -- 1368
				84, -- 1368
				math.floor(245 * openK + 0.5) -- 1368
			), -- 1368
			1, -- 1369
			Color( -- 1370
				222, -- 1370
				192, -- 1370
				128, -- 1370
				math.floor(235 * openK + 0.5) -- 1370
			) -- 1370
		) -- 1370
		uiInkDraw:drawSegment( -- 1372
			Vec2(wristX - 8 * s, wristY), -- 1373
			Vec2(wristX + 8 * s, wristY + 2 * s), -- 1374
			2 * s, -- 1375
			toColor( -- 1376
				CUFF_PALETTE.childCord, -- 1376
				math.floor(240 * openK + 0.5) -- 1376
			) -- 1376
		) -- 1376
	end -- 1376
	if route == "soldier" then -- 1380
		local zhouX = xiaomanX - 72 * s -- 1382
		local zhouY = threshY - 2 * s -- 1383
		uiDraw:drawEllipse( -- 1384
			Vec2(zhouX, zhouY + 2 * s), -- 1384
			42 * s, -- 1384
			9 * s, -- 1384
			Color(4, 6, 12, 190) -- 1384
		) -- 1384
		uiArt:tryPlace( -- 1385
			"soldier_idle", -- 1385
			"fe05_porch_soldier", -- 1385
			zhouX, -- 1385
			zhouY, -- 1385
			146 * s, -- 1385
			206 * s, -- 1385
			{facing = 1, opacity = 0.98, layer = 2} -- 1385
		) -- 1385
		local handMidX = (zhouX + xiaomanX) * 0.5 + 4 * s -- 1389
		local handMidY = threshY + 66 * s -- 1390
		uiInkDraw:drawSegment( -- 1391
			Vec2(zhouX + 20 * s, threshY + 106 * s), -- 1392
			Vec2(handMidX - 2 * s, handMidY), -- 1393
			6.2 * s, -- 1394
			toColor(CUFF_PALETTE.indigoBase, 245) -- 1395
		) -- 1395
		uiInkDraw:drawSegment( -- 1397
			Vec2(handMidX - 9 * s, handMidY + 9 * s), -- 1398
			Vec2(handMidX - 3 * s, handMidY + 13 * s), -- 1399
			1.9 * s, -- 1400
			toColor(CUFF_PALETTE.stitchThread, 240) -- 1401
		) -- 1401
		uiInkDraw:drawSegment( -- 1403
			Vec2(xiaomanX - 14 * s, threshY + 78 * s), -- 1404
			Vec2(handMidX + 2 * s, handMidY), -- 1405
			4.8 * s, -- 1406
			toColor(CUFF_PALETTE.childSleeve, 245) -- 1407
		) -- 1407
		uiInkDraw:drawDot( -- 1409
			Vec2(handMidX, handMidY), -- 1409
			4.8 * s, -- 1409
			toColor(CUFF_PALETTE.skinLight, 245) -- 1409
		) -- 1409
	end -- 1409
end -- 1117
function TowerEndingsPlugin.prototype.drawAct2And3Guardroom(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, route, lampProg, s, ox, oy) -- 1415
	local t = self.seqElapsed -- 1427
	local isLowpoly = route == "child" -- 1428
	local deskY = oy + ____exports.TOWER_SHOT_LAYOUT.deskTopY * s -- 1429
	local ____isLowpoly_9 -- 1432
	if isLowpoly then -- 1432
		____isLowpoly_9 = self:drawF03LowpolyRoomAndWindow( -- 1433
			uiDraw, -- 1433
			uiArt, -- 1433
			uiGlow, -- 1433
			ctx, -- 1433
			lampProg, -- 1433
			s, -- 1433
			ox, -- 1433
			oy -- 1433
		) -- 1433
	else -- 1433
		____isLowpoly_9 = self:drawM03PixelRoomAndWindow( -- 1434
			uiDraw, -- 1434
			uiArt, -- 1434
			uiGlow, -- 1434
			ctx, -- 1434
			s, -- 1434
			ox, -- 1434
			oy -- 1434
		) -- 1434
	end -- 1434
	local paintedRoomOk = ____isLowpoly_9 -- 1432
	if not paintedRoomOk then -- 1437
		local deskTopCol = isLowpoly and toColor(shadeSurface( -- 1438
			MING_MATERIALS.mingTimber.base, -- 1440
			vec3(-0.25, 0.9, -0.35), -- 1441
			0, -- 1442
			1, -- 1443
			lerpLightRig(TOWER_COLD_DAWN_LIGHT, TOWER_WEST_LAMP_LIGHT, lampProg), -- 1444
			MING_MATERIALS.mingTimber -- 1445
		)) or Color(86, 60, 42, 255) -- 1447
		local deskFrontCol = isLowpoly and toColor(shadeSurface( -- 1448
			MING_MATERIALS.mingTimberDark.base, -- 1450
			vec3(0, 0.1, -0.99), -- 1451
			-4, -- 1452
			1, -- 1453
			lerpLightRig(TOWER_COLD_DAWN_LIGHT, TOWER_WEST_LAMP_LIGHT, lampProg), -- 1454
			MING_MATERIALS.mingTimberDark -- 1455
		)) or Color(52, 36, 26, 255) -- 1457
		uiDraw:drawPolygon( -- 1458
			{ -- 1458
				Vec2(0, deskY - 120 * s), -- 1459
				Vec2(ctx.uiW, deskY - 120 * s), -- 1460
				Vec2(ctx.uiW, deskY + 42 * s), -- 1461
				Vec2(0, deskY + 42 * s) -- 1462
			}, -- 1462
			deskTopCol -- 1463
		) -- 1463
		uiDraw:drawRect( -- 1464
			Rect(0, 0, ctx.uiW, deskY - 118 * s), -- 1464
			deskFrontCol -- 1464
		) -- 1464
		local inkX = ox + ____exports.TOWER_SHOT_LAYOUT.inkstoneX * s -- 1465
		local inkY = oy + ____exports.TOWER_SHOT_LAYOUT.inkstoneY * s -- 1466
		uiDraw:drawPolygon( -- 1467
			{ -- 1467
				Vec2(inkX - 38 * s, inkY - 18 * s), -- 1468
				Vec2(inkX + 38 * s, inkY - 18 * s), -- 1469
				Vec2(inkX + 32 * s, inkY + 18 * s), -- 1470
				Vec2(inkX - 32 * s, inkY + 18 * s) -- 1471
			}, -- 1471
			Color(38, 44, 52, 255), -- 1472
			1.2, -- 1472
			Color(96, 106, 118, 185) -- 1472
		) -- 1472
	end -- 1472
	local lx = isLowpoly and ox + lerp(____exports.TOWER_SHOT_LAYOUT.lampDeskX, ____exports.TOWER_SHOT_LAYOUT.lampWindowX, lampProg) * s or ox + ____exports.TOWER_SHOT_LAYOUT.lampDeskX * s -- 1476
	local ly = isLowpoly and oy + (lerp(____exports.TOWER_SHOT_LAYOUT.lampDeskY, ____exports.TOWER_SHOT_LAYOUT.lampWindowY, lampProg) + math.sin(math.pi * lampProg) * 34) * s or oy + ____exports.TOWER_SHOT_LAYOUT.lampDeskY * s -- 1479
	local lampWarmth = isLowpoly and 0.45 + 0.55 * lampProg or 0.92 -- 1482
	if not paintedRoomOk then -- 1483
		self:drawMingLantern( -- 1484
			uiInkDraw, -- 1484
			uiGlow, -- 1484
			lx, -- 1484
			ly, -- 1484
			1.02 * s, -- 1484
			1, -- 1484
			lampWarmth -- 1484
		) -- 1484
	elseif isLowpoly then -- 1485
		local moveVis = lampProg < 0.92 and 1 - smoothstep(0.75, 0.96, lampProg) or 0 -- 1487
		if moveVis > 0.03 then -- 1488
			self:drawMingLantern( -- 1489
				uiInkDraw, -- 1489
				uiGlow, -- 1489
				lx, -- 1489
				ly, -- 1489
				0.92 * s, -- 1489
				moveVis * 0.92, -- 1489
				lampWarmth -- 1489
			) -- 1489
		end -- 1489
		local flicker = 0.92 + 0.08 * math.sin(self.animTime * 7.2) -- 1491
		fillRadialGlow( -- 1492
			uiGlow, -- 1493
			lx, -- 1494
			ly + 4 * s, -- 1495
			118 * s * flicker * (0.65 + 0.45 * lampProg), -- 1496
			118 * s * flicker * (0.65 + 0.45 * lampProg), -- 1497
			Color( -- 1498
				250, -- 1498
				208, -- 1498
				132, -- 1498
				math.floor((78 + 56 * lampProg) * flicker + 0.5) -- 1498
			), -- 1498
			Color(228, 162, 74, 0), -- 1499
			16 -- 1500
		) -- 1500
	else -- 1500
		local flicker = 0.92 + 0.08 * math.sin(self.animTime * 6.8) -- 1504
		fillRadialGlow( -- 1505
			uiGlow, -- 1506
			ox + 266 * s, -- 1507
			oy + 272 * s, -- 1508
			148 * s * flicker, -- 1509
			138 * s * flicker, -- 1510
			Color( -- 1511
				252, -- 1511
				212, -- 1511
				138, -- 1511
				math.floor(88 * flicker + 0.5) -- 1511
			), -- 1511
			Color(232, 168, 76, 0), -- 1512
			16 -- 1513
		) -- 1513
	end -- 1513
	if isLowpoly and lampProg > 0.04 then -- 1518
		local beamA = math.floor(62 * lampProg + 0.5) -- 1519
		fillGradQuad( -- 1520
			uiGlow, -- 1521
			lx + 10 * s, -- 1522
			ly + 30 * s, -- 1522
			Color(248, 206, 134, beamA), -- 1522
			lx + 10 * s, -- 1523
			ly - 32 * s, -- 1523
			Color( -- 1523
				248, -- 1523
				206, -- 1523
				134, -- 1523
				math.floor(beamA * 0.72 + 0.5) -- 1523
			), -- 1523
			ox + (____exports.TOWER_SHOT_LAYOUT.bookX + ____exports.TOWER_SHOT_LAYOUT.bookW * 0.92) * s, -- 1524
			oy + (____exports.TOWER_SHOT_LAYOUT.row2Y - 58) * s, -- 1524
			Color(242, 198, 124, 0), -- 1524
			ox + (____exports.TOWER_SHOT_LAYOUT.bookX + ____exports.TOWER_SHOT_LAYOUT.bookW * 0.85) * s, -- 1525
			oy + (____exports.TOWER_SHOT_LAYOUT.row1Y + 48) * s, -- 1525
			Color(242, 198, 124, 0) -- 1525
		) -- 1525
	end -- 1525
	local bookReveal = smoothstep(____exports.TOWER_ENDING_TIMINGS.indoorCutSec, 1.85, t) -- 1530
	if bookReveal > 0.02 then -- 1531
		self:drawRegisterBook( -- 1532
			uiDraw, -- 1532
			uiInkDraw, -- 1532
			uiArt, -- 1532
			uiGlow, -- 1532
			ctx, -- 1532
			route, -- 1532
			bookReveal, -- 1532
			lampProg, -- 1532
			s, -- 1532
			ox, -- 1532
			oy -- 1532
		) -- 1532
	end -- 1532
	self:drawDeskPropsAndBowl( -- 1536
		uiDraw, -- 1536
		uiInkDraw, -- 1536
		uiArt, -- 1536
		uiGlow, -- 1536
		ctx, -- 1536
		route, -- 1536
		s, -- 1536
		ox, -- 1536
		oy -- 1536
	) -- 1536
end -- 1415
function TowerEndingsPlugin.prototype.drawF03LowpolyRoomAndWindow(self, uiDraw, uiArt, uiGlow, ctx, lampProg, s, ox, oy) -- 1539
	local scaleCover = math.max(ctx.uiW / 960, ctx.uiH / 540) -- 1549
	local imgW = 960 * scaleCover -- 1550
	local imgH = 540 * scaleCover -- 1551
	local placedCold = uiArt:tryPlacePath( -- 1552
		"assets/art/cg_tower_desk_cold.png", -- 1553
		"fe05_f03_bg_cold", -- 1554
		ctx.uiW * 0.5, -- 1555
		ctx.uiH * 0.5, -- 1556
		imgW, -- 1557
		imgH, -- 1558
		{ -- 1559
			anchorX = 0.5, -- 1560
			anchorY = 0.5, -- 1561
			color = Color( -- 1562
				math.floor(212 + 43 * lampProg + 0.5), -- 1563
				math.floor(220 + 22 * lampProg + 0.5), -- 1564
				math.floor(238 - 36 * lampProg + 0.5), -- 1565
				255 -- 1566
			), -- 1566
			opacity = 1, -- 1568
			smooth = true, -- 1569
			layer = -8 -- 1570
		} -- 1570
	) -- 1570
	if placedCold then -- 1573
		if lampProg > 0.02 then -- 1575
			local wx = ox + ____exports.TOWER_SHOT_LAYOUT.westWindowX * s -- 1576
			local wy = oy + ____exports.TOWER_SHOT_LAYOUT.westWindowY * s -- 1577
			local ww = ____exports.TOWER_SHOT_LAYOUT.westWindowW * s -- 1578
			fillRadialGlow( -- 1579
				uiGlow, -- 1580
				wx + ww * 0.58, -- 1580
				wy + 22 * s, -- 1580
				580 * s, -- 1581
				420 * s, -- 1581
				Color( -- 1582
					248, -- 1582
					198, -- 1582
					122, -- 1582
					math.floor(92 * lampProg + 0.5) -- 1582
				), -- 1582
				Color(216, 152, 68, 0), -- 1583
				20 -- 1584
			) -- 1584
		end -- 1584
		return true -- 1587
	end -- 1587
	local light = lerpLightRig(TOWER_COLD_DAWN_LIGHT, TOWER_WEST_LAMP_LIGHT, lampProg) -- 1591
	local wallTop = lerpRGBA( -- 1592
		rgba(18, 24, 38, 255), -- 1592
		rgba(46, 36, 28, 255), -- 1592
		lampProg -- 1592
	) -- 1592
	local wallBot = lerpRGBA( -- 1593
		rgba(12, 16, 26, 255), -- 1593
		rgba(28, 22, 20, 255), -- 1593
		lampProg -- 1593
	) -- 1593
	fillVGradRect( -- 1594
		uiDraw, -- 1594
		0, -- 1594
		0, -- 1594
		ctx.uiW, -- 1594
		ctx.uiH, -- 1594
		toColor(wallBot), -- 1594
		toColor(wallTop) -- 1594
	) -- 1594
	local wx = ox + ____exports.TOWER_SHOT_LAYOUT.westWindowX * s -- 1595
	local wy = oy + ____exports.TOWER_SHOT_LAYOUT.westWindowY * s -- 1596
	local ww = ____exports.TOWER_SHOT_LAYOUT.westWindowW * s -- 1597
	local wh = ____exports.TOWER_SHOT_LAYOUT.westWindowH * s -- 1598
	fillVGradRect( -- 1599
		uiDraw, -- 1599
		wx, -- 1599
		wy, -- 1599
		ww, -- 1599
		wh, -- 1599
		Color(34, 44, 62, 255), -- 1599
		Color(16, 24, 40, 255) -- 1599
	) -- 1599
	local sillCol = shadeSurface( -- 1600
		MING_MATERIALS.mingStoneStep.base, -- 1600
		vec3(0, 0.94, -0.34), -- 1600
		6, -- 1600
		1, -- 1600
		light, -- 1600
		MING_MATERIALS.mingStoneStep -- 1600
	) -- 1600
	uiDraw:drawRect( -- 1601
		Rect(wx - 12 * s, wy - 14 * s, ww + 24 * s, 18 * s), -- 1601
		toColor(sillCol) -- 1601
	) -- 1601
	return false -- 1602
end -- 1539
function TowerEndingsPlugin.prototype.drawM03PixelRoomAndWindow(self, uiDraw, uiArt, uiGlow, ctx, s, ox, oy) -- 1605
	local scaleCover = math.max(ctx.uiW / 960, ctx.uiH / 540) -- 1614
	local imgW = 960 * scaleCover -- 1615
	local imgH = 540 * scaleCover -- 1616
	local placedWarm = uiArt:tryPlacePath( -- 1617
		"assets/art/cg_tower_desk_warm.png", -- 1618
		"fe05_m03_bg_warm", -- 1619
		ctx.uiW * 0.5, -- 1620
		ctx.uiH * 0.5, -- 1621
		imgW, -- 1622
		imgH, -- 1623
		{ -- 1624
			anchorX = 0.5, -- 1625
			anchorY = 0.5, -- 1626
			opacity = 1, -- 1627
			smooth = true, -- 1628
			layer = -8 -- 1629
		} -- 1629
	) -- 1629
	if placedWarm then -- 1632
		fillRadialGlow( -- 1633
			uiGlow, -- 1634
			ox + 260 * s, -- 1634
			oy + 416 * s, -- 1634
			520 * s, -- 1635
			360 * s, -- 1635
			Color(246, 202, 134, 62), -- 1636
			Color(220, 158, 76, 0), -- 1637
			20 -- 1638
		) -- 1638
		return true -- 1640
	end -- 1640
	fillVGradRect( -- 1643
		uiDraw, -- 1644
		0, -- 1644
		0, -- 1644
		ctx.uiW, -- 1644
		ctx.uiH, -- 1644
		Color(26, 21, 20, 255), -- 1645
		Color(46, 36, 30, 255) -- 1646
	) -- 1646
	local groupX = ox + 210 * s -- 1648
	local groupY = oy + 300 * s -- 1649
	uiArt:tryPlace( -- 1650
		"soldier_idle", -- 1650
		"fe05_m03_room_soldier", -- 1650
		groupX - 38 * s, -- 1650
		groupY, -- 1650
		118 * s, -- 1650
		166 * s, -- 1650
		{facing = 1, opacity = 0.9, layer = 1} -- 1650
	) -- 1650
	uiArt:tryPlace( -- 1653
		"child_idle", -- 1653
		"fe05_m03_room_child", -- 1653
		groupX + 42 * s, -- 1653
		groupY, -- 1653
		86 * s, -- 1653
		116 * s, -- 1653
		{facing = 1, opacity = 0.92, layer = 1} -- 1653
	) -- 1653
	return false -- 1656
end -- 1605
function TowerEndingsPlugin.prototype.drawRegisterBook(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, route, reveal, lampProg, s, ox, oy) -- 1659
	local t = self.seqElapsed -- 1672
	local bx = ox + ____exports.TOWER_SHOT_LAYOUT.bookX * s -- 1673
	local by = oy + ____exports.TOWER_SHOT_LAYOUT.bookY * s -- 1674
	local bw = ____exports.TOWER_SHOT_LAYOUT.bookW * s -- 1675
	local bh = ____exports.TOWER_SHOT_LAYOUT.bookH * s -- 1676
	local midX = bx + bw * 0.5 -- 1677
	local midY = by + bh * 0.5 -- 1678
	uiDraw:drawRect( -- 1681
		Rect(bx - 6 * s, by - 8 * s, bw + 14 * s, bh + 10 * s), -- 1681
		Color( -- 1681
			10, -- 1681
			11, -- 1681
			16, -- 1681
			math.floor(108 * reveal + 0.5) -- 1681
		) -- 1681
	) -- 1681
	uiDraw:drawRect( -- 1682
		Rect(bx - 12 * s, by + 12 * s, 15 * s, bh - 24 * s), -- 1682
		Color( -- 1682
			32, -- 1682
			46, -- 1682
			62, -- 1682
			math.floor(235 * reveal + 0.5) -- 1682
		), -- 1682
		1, -- 1682
		Color( -- 1682
			86, -- 1682
			104, -- 1682
			124, -- 1682
			math.floor(165 * reveal + 0.5) -- 1682
		) -- 1682
	) -- 1682
	if not uiArt:tryPlace( -- 1685
		"ink_song_paper", -- 1685
		"fe05_registry_paper", -- 1685
		midX, -- 1685
		midY, -- 1685
		bw, -- 1685
		bh, -- 1685
		{opacity = 0.98 * reveal, layer = 1} -- 1685
	) then -- 1685
		uiDraw:drawRect( -- 1686
			Rect(bx, by, bw, bh), -- 1687
			toColor( -- 1688
				PALETTE.xuanPaper, -- 1688
				math.floor(248 * reveal + 0.5) -- 1688
			), -- 1688
			1, -- 1689
			toColor( -- 1690
				PALETTE.silkDim, -- 1690
				math.floor(180 * reveal + 0.5) -- 1690
			) -- 1690
		) -- 1690
	end -- 1690
	local paperWarm = route == "child" and 0.18 + 0.82 * lampProg or 0.72 -- 1695
	fillRadialGlow( -- 1696
		uiGlow, -- 1697
		bx + bw * 0.34, -- 1697
		by + bh * 0.48, -- 1697
		bw * 0.58, -- 1698
		bh * 0.52, -- 1698
		Color( -- 1699
			246, -- 1699
			214, -- 1699
			156, -- 1699
			math.floor(44 * paperWarm * reveal + 0.5) -- 1699
		), -- 1699
		Color(238, 198, 128, 0), -- 1700
		16 -- 1701
	) -- 1701
	local padX = 44 * s -- 1705
	local padY = 32 * s -- 1706
	local inX = bx + padX -- 1707
	local inY = by + padY -- 1708
	local inW = bw - padX * 2 -- 1709
	local inH = bh - padY * 2 -- 1710
	local redSilk = toColor( -- 1711
		PALETTE.rouge, -- 1711
		math.floor(132 * reveal + 0.5) -- 1711
	) -- 1711
	local redFaint = toColor( -- 1712
		PALETTE.rouge, -- 1712
		math.floor(70 * reveal + 0.5) -- 1712
	) -- 1712
	uiInkDraw:drawRect( -- 1713
		Rect(inX, inY, inW, inH), -- 1713
		Color(0, 0, 0, 0), -- 1713
		1, -- 1713
		redSilk -- 1713
	) -- 1713
	uiInkDraw:drawRect( -- 1714
		Rect(inX + 4 * s, inY + 4 * s, inW - 8 * s, inH - 8 * s), -- 1714
		Color(0, 0, 0, 0), -- 1714
		0.6, -- 1714
		redFaint -- 1714
	) -- 1714
	local headY = inY + inH - 28 * s -- 1717
	ctx.texts:put( -- 1718
		"md", -- 1718
		"北塔值夜收籍 · 末页", -- 1718
		inX + 18 * s, -- 1718
		headY, -- 1718
		toColor(PALETTE.xuanInk), -- 1718
		0, -- 1718
		0.5, -- 1718
		"Left", -- 1718
		2.2, -- 1718
		0.96 * reveal, -- 1718
		0 -- 1718
	) -- 1718
	ctx.texts:put( -- 1719
		"xs", -- 1719
		"宁村北塔", -- 1719
		inX + inW - 18 * s, -- 1719
		headY, -- 1719
		toColor(PALETTE.xuanInkSub), -- 1719
		1, -- 1719
		0.5, -- 1719
		"Right", -- 1719
		1.8, -- 1719
		0.8 * reveal, -- 1719
		0 -- 1719
	) -- 1719
	uiInkDraw:drawSegment( -- 1720
		Vec2(inX + 14 * s, headY - 22 * s), -- 1720
		Vec2(inX + inW - 14 * s, headY - 22 * s), -- 1720
		0.9, -- 1720
		redSilk -- 1720
	) -- 1720
	local row1Y = oy + ____exports.TOWER_SHOT_LAYOUT.row1Y * s -- 1723
	local row1SubY = oy + ____exports.TOWER_SHOT_LAYOUT.row1SubY * s -- 1724
	local r1Prog = smoothstep(____exports.TOWER_ENDING_TIMINGS.row1StartSec, ____exports.TOWER_ENDING_TIMINGS.row1EndSec, t) -- 1725
	ctx.texts:put( -- 1726
		"sm", -- 1726
		"肆拾壹", -- 1726
		inX + 18 * s, -- 1726
		row1Y, -- 1726
		toColor(PALETTE.rouge), -- 1726
		0, -- 1726
		0.5, -- 1726
		"Left", -- 1726
		1, -- 1726
		0.94 * reveal, -- 1726
		0 -- 1726
	) -- 1726
	if r1Prog > 0.02 then -- 1727
		ctx.texts:put( -- 1728
			"md", -- 1728
			joinPrefixTokens(ROW1_TOKENS, r1Prog), -- 1728
			inX + 96 * s, -- 1728
			row1Y, -- 1728
			toColor(PALETTE.xuanInk), -- 1728
			0, -- 1728
			0.5, -- 1728
			"Left", -- 1728
			1.6, -- 1728
			0.96 * math.min(1, r1Prog * 1.4), -- 1728
			0 -- 1728
		) -- 1728
	end -- 1728
	if r1Prog > 0.65 then -- 1730
		local subA = smoothstep(0.65, 1, r1Prog) * reveal -- 1731
		local subText = route == "child" and "怀黄铜指南针、手书一纸；守城戍卒周戍所托。" or "与守城戍卒同行抵塔，安然入室。" -- 1732
		ctx.texts:put( -- 1735
			"xs", -- 1735
			subText, -- 1735
			inX + 96 * s, -- 1735
			row1SubY, -- 1735
			toColor(PALETTE.xuanInkSub), -- 1735
			0, -- 1735
			0.5, -- 1735
			"Left", -- 1735
			0.6, -- 1735
			0.88 * subA, -- 1735
			0 -- 1735
		) -- 1735
	end -- 1735
	uiInkDraw:drawSegment( -- 1737
		Vec2(inX + 16 * s, row1SubY - 24 * s), -- 1737
		Vec2(inX + inW - 16 * s, row1SubY - 24 * s), -- 1737
		0.7, -- 1737
		redFaint -- 1737
	) -- 1737
	local row2Y = oy + ____exports.TOWER_SHOT_LAYOUT.row2Y * s -- 1740
	local row2SubY = oy + ____exports.TOWER_SHOT_LAYOUT.row2SubY * s -- 1741
	ctx.texts:put( -- 1742
		"sm", -- 1742
		"肆拾贰", -- 1742
		inX + 18 * s, -- 1742
		row2Y, -- 1742
		toColor(PALETTE.rouge), -- 1742
		0, -- 1742
		0.5, -- 1742
		"Left", -- 1742
		1, -- 1742
		0.94 * reveal, -- 1742
		0 -- 1742
	) -- 1742
	if route == "child" then -- 1744
		local lineA = math.floor((105 + 55 * lampProg) * reveal + 0.5) -- 1746
		uiInkDraw:drawSegment( -- 1747
			Vec2(inX + 96 * s, row2Y - 9 * s), -- 1748
			Vec2(inX + inW - 26 * s, row2Y - 9 * s), -- 1749
			1, -- 1750
			toColor(PALETTE.xuanInkSub, lineA) -- 1751
		) -- 1751
	else -- 1751
		local r2Prog = smoothstep(4.6, 5.55, t) -- 1755
		if r2Prog <= 0.02 then -- 1756
			uiInkDraw:drawSegment( -- 1757
				Vec2(inX + 96 * s, row2Y - 9 * s), -- 1758
				Vec2(inX + inW - 26 * s, row2Y - 9 * s), -- 1759
				0.9, -- 1760
				toColor( -- 1761
					PALETTE.xuanInkSub, -- 1761
					math.floor(105 * reveal + 0.5) -- 1761
				) -- 1761
			) -- 1761
		else -- 1761
			ctx.texts:put( -- 1764
				"md", -- 1764
				joinPrefixTokens(ROW2_SOLDIER_TOKENS, r2Prog), -- 1764
				inX + 96 * s, -- 1764
				row2Y, -- 1764
				toColor(PALETTE.xuanInk), -- 1764
				0, -- 1764
				0.5, -- 1764
				"Left", -- 1764
				1.6, -- 1764
				0.96 * math.min(1, r2Prog * 1.4), -- 1764
				0 -- 1764
			) -- 1764
			if r2Prog > 0.65 then -- 1765
				local subA = smoothstep(0.65, 1, r2Prog) * reveal -- 1766
				ctx.texts:put( -- 1767
					"xs", -- 1767
					"守城戍卒亲口报出姓名，两人俱安。", -- 1767
					inX + 96 * s, -- 1767
					row2SubY, -- 1767
					toColor(PALETTE.xuanInkSub), -- 1767
					0, -- 1767
					0.5, -- 1767
					"Left", -- 1767
					0.6, -- 1767
					0.88 * subA, -- 1767
					0 -- 1767
				) -- 1767
			end -- 1767
		end -- 1767
	end -- 1767
	uiInkDraw:drawSegment( -- 1771
		Vec2(inX + 16 * s, row2SubY - 24 * s), -- 1771
		Vec2(inX + inW - 16 * s, row2SubY - 24 * s), -- 1771
		0.7, -- 1771
		redFaint -- 1771
	) -- 1771
	local colophonA = smoothstep(6.7, 7.6, t) * reveal -- 1774
	if colophonA > 0.02 then -- 1775
		local signY = inY + 34 * s -- 1776
		ctx.texts:put( -- 1777
			"banner", -- 1777
			"向西守望", -- 1777
			midX - 24 * s, -- 1777
			signY, -- 1777
			toColor(PALETTE.xuanInk), -- 1777
			0.5, -- 1777
			0.5, -- 1777
			"Center", -- 1777
			6, -- 1777
			0.88 * colophonA, -- 1777
			0 -- 1777
		) -- 1777
	end -- 1777
	self:drawGuardBrushHand( -- 1781
		uiInkDraw, -- 1781
		uiArt, -- 1781
		route, -- 1781
		s, -- 1781
		ox, -- 1781
		oy -- 1781
	) -- 1781
end -- 1659
function TowerEndingsPlugin.prototype.drawGuardBrushHand(self, uiInkDraw, uiArt, route, s, ox, oy) -- 1784
	local t = self.seqElapsed -- 1792
	local hoverX = ox + ____exports.TOWER_SHOT_LAYOUT.brushHoverTipX * s -- 1793
	local hoverY = oy + ____exports.TOWER_SHOT_LAYOUT.brushHoverTipY * s -- 1794
	local row1X0 = hoverX -- 1795
	local row1X1 = hoverX + 142 * s -- 1796
	local row1Y = oy + ____exports.TOWER_SHOT_LAYOUT.row1Y * s -- 1797
	local tipX = hoverX -- 1799
	local tipY = hoverY -- 1800
	local alpha = 0 -- 1801
	local lifted = 0 -- 1802
	if t >= 2 and t < ____exports.TOWER_ENDING_TIMINGS.row1EndSec then -- 1804
		local k = smoothstep(____exports.TOWER_ENDING_TIMINGS.row1StartSec, ____exports.TOWER_ENDING_TIMINGS.row1EndSec, t) -- 1806
		tipX = lerp(row1X0, row1X1, k) -- 1807
		tipY = row1Y + math.sin(k * math.pi * 6) * 3.5 * s -- 1808
		alpha = smoothstep(2, 2.2, t) -- 1809
		lifted = (1 - smoothstep(2.12, 2.22, t)) * 12 * s -- 1810
	elseif t >= ____exports.TOWER_ENDING_TIMINGS.row1EndSec and t < ____exports.TOWER_ENDING_TIMINGS.pivotEndSec then -- 1811
		local moveK = smoothstep(____exports.TOWER_ENDING_TIMINGS.row1EndSec, 3.6, t) -- 1813
		tipX = lerp(row1X1, hoverX, moveK) -- 1814
		tipY = lerp(row1Y, hoverY, moveK) -- 1815
		alpha = 1 -- 1816
		lifted = 9 * s + math.sin(self.animTime * 2.4) * 1.2 * s -- 1817
	elseif route == "child" and t >= ____exports.TOWER_ENDING_TIMINGS.pivotEndSec and t < 4.95 then -- 1818
		local outK = smoothstep(____exports.TOWER_ENDING_TIMINGS.pivotEndSec, 4.95, t) -- 1820
		tipX = hoverX + outK * 140 * s -- 1821
		tipY = hoverY + outK * 46 * s -- 1822
		lifted = (9 + outK * 28) * s -- 1823
		alpha = 1 - outK -- 1824
	elseif route == "soldier" and t >= ____exports.TOWER_ENDING_TIMINGS.pivotEndSec and t < 6.05 then -- 1825
		if t < 4.6 then -- 1827
			local dipK = smoothstep(____exports.TOWER_ENDING_TIMINGS.pivotEndSec, 4.6, t) -- 1828
			tipX = hoverX -- 1829
			tipY = hoverY -- 1830
			lifted = lerp(9 * s, 0, dipK) -- 1831
			alpha = 1 -- 1832
		elseif t < 5.55 then -- 1833
			local wK = smoothstep(4.6, 5.55, t) -- 1834
			tipX = lerp(hoverX, hoverX + 216 * s, wK) -- 1835
			tipY = hoverY - 2 * s + math.sin(wK * math.pi * 8) * 3.2 * s -- 1836
			lifted = 0 -- 1837
			alpha = 1 -- 1838
		else -- 1838
			local outK = smoothstep(5.55, 6.05, t) -- 1840
			tipX = hoverX + 216 * s + outK * 115 * s -- 1841
			tipY = hoverY + outK * 52 * s -- 1842
			lifted = outK * 24 * s -- 1843
			alpha = 1 - outK -- 1844
		end -- 1844
	end -- 1844
	if alpha <= 0.02 then -- 1848
		return -- 1849
	end -- 1849
	local a = math.floor(255 * clamp01(alpha) + 0.5) -- 1852
	local bx = tipX -- 1853
	local by = tipY + lifted -- 1854
	uiInkDraw:drawEllipse( -- 1856
		Vec2(tipX + 4 * s, tipY - 3 * s), -- 1856
		(5 + lifted * 0.22) * s, -- 1856
		2.8 * s, -- 1856
		Color( -- 1856
			20, -- 1856
			18, -- 1856
			16, -- 1856
			math.floor(78 * alpha + 0.5) -- 1856
		) -- 1856
	) -- 1856
	if uiArt:tryPlacePath( -- 1858
		"assets/art/cutscene_story_parts.clip|guard_brush_hand", -- 1859
		"fe05_guard_brush_hand", -- 1860
		bx, -- 1861
		by, -- 1862
		344 * s, -- 1863
		268 * s, -- 1864
		{ -- 1865
			anchorX = 0.03, -- 1866
			anchorY = 0.03, -- 1867
			opacity = clamp01(alpha), -- 1868
			smooth = true, -- 1869
			layer = 6 -- 1870
		} -- 1870
	) then -- 1870
		return -- 1873
	end -- 1873
	uiInkDraw:drawPolygon( -- 1876
		{ -- 1876
			Vec2(bx, by), -- 1877
			Vec2(bx + 15 * s, by - 4 * s), -- 1878
			Vec2(bx + 10 * s, by + 8 * s) -- 1879
		}, -- 1879
		Color(22, 22, 26, a) -- 1880
	) -- 1880
	uiInkDraw:drawSegment( -- 1881
		Vec2(bx + 12 * s, by + 2 * s), -- 1881
		Vec2(bx + 122 * s, by + 34 * s), -- 1881
		6.8 * s, -- 1881
		Color(142, 110, 74, a) -- 1881
	) -- 1881
end -- 1784
function TowerEndingsPlugin.prototype.drawDeskPropsAndBowl(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, route, s, ox, oy) -- 1884
	local t = self.seqElapsed -- 1895
	local ncX = ox + ____exports.TOWER_SHOT_LAYOUT.needleCaseDeskX * s -- 1896
	local ncY = oy + ____exports.TOWER_SHOT_LAYOUT.needleCaseDeskY * s -- 1897
	local bowlX = ox + ____exports.TOWER_SHOT_LAYOUT.bowlRimX * s -- 1898
	local bowlY = oy + ____exports.TOWER_SHOT_LAYOUT.bowlRimY * s -- 1899
	if route == "child" then -- 1901
		local propA = smoothstep(1.55, 2.05, t) -- 1902
		if propA > 0.02 then -- 1903
			self:drawNeedleCaseOnDesk( -- 1904
				uiDraw, -- 1904
				uiInkDraw, -- 1904
				uiArt, -- 1904
				ncX + 42 * s, -- 1904
				ncY - 22 * s, -- 1904
				s, -- 1904
				propA, -- 1904
				true -- 1904
			) -- 1904
		end -- 1904
		local noteReadA = smoothstep(1.65, 2.1, t) * (1 - smoothstep(3.65, 4.15, t)) -- 1906
		if noteReadA > 0.02 then -- 1907
			local cardX = ncX + 52 * s -- 1908
			local cardY = ncY + 72 * s -- 1909
			uiInkDraw:drawRect( -- 1910
				Rect(cardX - 118 * s, cardY - 30 * s, 236 * s, 60 * s), -- 1911
				toColor( -- 1912
					PALETTE.xuanPaper, -- 1912
					math.floor(238 * noteReadA + 0.5) -- 1912
				), -- 1912
				1, -- 1913
				toColor( -- 1914
					PALETTE.rouge, -- 1914
					math.floor(110 * noteReadA + 0.5) -- 1914
				) -- 1914
			) -- 1914
			ctx.texts:put( -- 1916
				"xs", -- 1916
				NEEDLE_NOTE_LINES[1], -- 1916
				cardX, -- 1916
				cardY + 10 * s, -- 1916
				toColor(PALETTE.xuanInk), -- 1916
				0.5, -- 1916
				0.5, -- 1916
				"Center", -- 1916
				0.6, -- 1916
				0.94 * noteReadA, -- 1916
				0 -- 1916
			) -- 1916
			ctx.texts:put( -- 1917
				"xs", -- 1917
				"—— " .. NEEDLE_NOTE_LINES[2], -- 1917
				cardX + 74 * s, -- 1917
				cardY - 12 * s, -- 1917
				toColor(PALETTE.xuanInkSub), -- 1917
				1, -- 1917
				0.5, -- 1917
				"Right", -- 1917
				0.8, -- 1917
				0.88 * noteReadA, -- 1917
				0 -- 1917
			) -- 1917
		end -- 1917
		local bowlK = smoothstep(4.35, 5.15, t) -- 1919
		if bowlK > 0.02 then -- 1920
			local bx = lerp(bowlX + 135 * s, bowlX, bowlK) -- 1921
			self:drawWarmPorcelainBowl( -- 1922
				uiDraw, -- 1922
				uiInkDraw, -- 1922
				uiArt, -- 1922
				uiGlow, -- 1922
				bx, -- 1922
				bowlY, -- 1922
				s, -- 1922
				bowlK, -- 1922
				false, -- 1922
				0 -- 1922
			) -- 1922
		end -- 1922
	else -- 1922
		local needleK = smoothstep(5.45, 6.15, t) -- 1925
		if needleK > 0.02 then -- 1926
			local ny = lerp(ncY + 26 * s, ncY - 22 * s, needleK) -- 1927
			self:drawNeedleCaseOnDesk( -- 1928
				uiDraw, -- 1928
				uiInkDraw, -- 1928
				uiArt, -- 1928
				ncX + 64 * s, -- 1928
				ny, -- 1928
				s, -- 1928
				needleK, -- 1928
				false -- 1928
			) -- 1928
		end -- 1928
		local bowlK = smoothstep(5.8, 6.65, t) -- 1930
		if bowlK > 0.02 then -- 1931
			local by = lerp(bowlY - 54 * s, bowlY, bowlK) -- 1932
			local handsK = smoothstep(5.95, 6.75, t) -- 1933
			self:drawWarmPorcelainBowl( -- 1934
				uiDraw, -- 1934
				uiInkDraw, -- 1934
				uiArt, -- 1934
				uiGlow, -- 1934
				bowlX, -- 1934
				by, -- 1934
				s, -- 1934
				bowlK, -- 1934
				true, -- 1934
				handsK -- 1934
			) -- 1934
		end -- 1934
		local cuffK = smoothstep(4.25, 4.85, t) -- 1937
		if cuffK > 0.02 then -- 1938
			drawPatchedCuff(uiInkDraw, uiGlow, { -- 1939
				wristX = ox + 116 * s, -- 1940
				wristY = oy + 168 * s, -- 1941
				angleRad = 0.06, -- 1942
				scale = 0.74 * s, -- 1943
				pose = "open", -- 1944
				opacity = 0.94 * cuffK, -- 1945
				stitchHighlight = 0.34, -- 1946
				warmth = 0.72, -- 1947
				uiArt = uiArt, -- 1948
				instanceKey = "fe05_m03_desk_cuff", -- 1949
				layer = 5 -- 1950
			}) -- 1950
		end -- 1950
	end -- 1950
end -- 1884
function TowerEndingsPlugin.prototype.drawNeedleCaseOnDesk(self, bgDraw, inkDraw, uiArt, cx, cy, s, alpha, withNote) -- 1957
	local a = math.floor(255 * clamp01(alpha) + 0.5) -- 1967
	bgDraw:drawEllipse( -- 1968
		Vec2(cx + 4 * s, cy - 32 * s), -- 1968
		44 * s, -- 1968
		12 * s, -- 1968
		Color( -- 1968
			10, -- 1968
			10, -- 1968
			14, -- 1968
			math.floor(130 * alpha + 0.5) -- 1968
		) -- 1968
	) -- 1968
	if not uiArt:tryPlacePath( -- 1969
		"assets/art/cutscene_cuff_rig.clip|needle_pouch_compass", -- 1970
		"fe05_desk_needle_pouch", -- 1971
		cx, -- 1972
		cy + 4 * s, -- 1973
		100 * s, -- 1974
		102 * s, -- 1975
		{ -- 1976
			anchorX = 0.5, -- 1977
			anchorY = 0.5, -- 1978
			angle = -10, -- 1979
			opacity = clamp01(alpha), -- 1980
			smooth = true, -- 1981
			layer = 5 -- 1982
		} -- 1982
	) then -- 1982
		inkDraw:drawPolygon( -- 1985
			{ -- 1985
				Vec2(cx - 32 * s, cy - 12 * s), -- 1986
				Vec2(cx + 26 * s, cy - 15 * s), -- 1987
				Vec2(cx + 30 * s, cy + 16 * s), -- 1988
				Vec2(cx - 28 * s, cy + 18 * s) -- 1989
			}, -- 1989
			Color(148, 124, 92, a), -- 1990
			1.3, -- 1990
			Color(88, 70, 50, a) -- 1990
		) -- 1990
	end -- 1990
	if withNote then -- 1993
		inkDraw:drawPolygon( -- 1994
			{ -- 1994
				Vec2(cx + 42 * s, cy - 18 * s), -- 1995
				Vec2(cx + 100 * s, cy - 12 * s), -- 1996
				Vec2(cx + 94 * s, cy + 24 * s), -- 1997
				Vec2(cx + 38 * s, cy + 18 * s) -- 1998
			}, -- 1998
			toColor(PALETTE.xuanPaper, a), -- 1999
			1, -- 1999
			toColor( -- 1999
				PALETTE.xuanInkSub, -- 1999
				math.floor(160 * alpha + 0.5) -- 1999
			) -- 1999
		) -- 1999
		inkDraw:drawSegment( -- 2000
			Vec2(cx + 50 * s, cy + 8 * s), -- 2000
			Vec2(cx + 84 * s, cy + 11 * s), -- 2000
			1.2 * s, -- 2000
			toColor( -- 2000
				PALETTE.xuanInk, -- 2000
				math.floor(170 * alpha + 0.5) -- 2000
			) -- 2000
		) -- 2000
		inkDraw:drawSegment( -- 2001
			Vec2(cx + 50 * s, cy - 2 * s), -- 2001
			Vec2(cx + 80 * s, cy + 1 * s), -- 2001
			1.2 * s, -- 2001
			toColor( -- 2001
				PALETTE.xuanInk, -- 2001
				math.floor(160 * alpha + 0.5) -- 2001
			) -- 2001
		) -- 2001
	end -- 2001
end -- 1957
function TowerEndingsPlugin.prototype.drawWarmPorcelainBowl(self, bgDraw, inkDraw, uiArt, glow, cx, cy, s, alpha, heldByTwoHands, handsK) -- 2006
	local op = clamp01(alpha) -- 2018
	bgDraw:drawEllipse( -- 2019
		Vec2(cx, cy - 46 * s), -- 2019
		64 * s, -- 2019
		14 * s, -- 2019
		Color( -- 2019
			8, -- 2019
			9, -- 2019
			14, -- 2019
			math.floor(138 * op + 0.5) -- 2019
		) -- 2019
	) -- 2019
	if not uiArt:tryPlacePath( -- 2020
		"assets/art/cutscene_story_parts.clip|porridge_bowl", -- 2021
		"fe05_desk_porridge_bowl", -- 2022
		cx, -- 2023
		cy - 4 * s, -- 2024
		162 * s, -- 2025
		124 * s, -- 2026
		{ -- 2027
			anchorX = 0.5, -- 2028
			anchorY = 0.5, -- 2029
			opacity = op, -- 2030
			smooth = true, -- 2031
			layer = 5 -- 2032
		} -- 2032
	) then -- 2032
		local a = math.floor(255 * op + 0.5) -- 2035
		inkDraw:drawEllipse( -- 2036
			Vec2(cx, cy + 8 * s), -- 2036
			64 * s, -- 2036
			21 * s, -- 2036
			Color(224, 218, 206, a) -- 2036
		) -- 2036
	end -- 2036
	local wi = 0 -- 2040
	do -- 2040
		wi = 0 -- 2041
		while wi < 4 do -- 2041
			local cyc = (self.animTime * 0.36 + wi * 0.25) % 1 -- 2042
			local sx = cx + (wi - 1.5) * 20 * s + math.sin(self.animTime * 1.4 + wi * 2.1) * (8 + cyc * 10) * s -- 2043
			local sy = cy + (24 + cyc * 58) * s -- 2044
			local sr = (18 + cyc * 24) * s -- 2045
			local wa = math.floor(math.sin(cyc * math.pi) * 34 * op + 0.5) -- 2046
			if wa > 2 then -- 2047
				fillRadialGlow( -- 2048
					glow, -- 2048
					sx, -- 2048
					sy, -- 2048
					sr, -- 2048
					sr * 1.35, -- 2048
					Color(246, 238, 224, wa), -- 2048
					Color(246, 238, 224, 0), -- 2048
					12 -- 2048
				) -- 2048
			end -- 2048
			wi = wi + 1 -- 2041
		end -- 2041
	end -- 2041
	if heldByTwoHands and handsK > 0.02 then -- 2053
		local liftY = (1 - handsK) * 36 * s -- 2054
		local handOp = clamp01(handsK * op) -- 2055
		uiArt:tryPlacePath( -- 2056
			"assets/art/cutscene_story_parts.clip|xiaoman_cup_hands", -- 2057
			"fe05_m03_xiaoman_cup_hands", -- 2058
			cx, -- 2059
			cy - 34 * s - liftY, -- 2060
			258 * s, -- 2061
			186 * s, -- 2062
			{ -- 2063
				anchorX = 0.5, -- 2064
				anchorY = 0.5, -- 2065
				opacity = handOp, -- 2066
				smooth = true, -- 2067
				layer = 6 -- 2068
			} -- 2068
		) -- 2068
	end -- 2068
end -- 2006
function TowerEndingsPlugin.prototype.drawMingLantern(self, draw, glow, cx, cy, scale, alpha, warmth) -- 2075
	local a = math.floor(255 * clamp01(alpha) + 0.5) -- 2084
	local flicker = 0.92 + 0.08 * math.sin(self.animTime * 7.2) -- 2085
	draw:drawSegment( -- 2087
		Vec2(cx - 10 * scale, cy + 28 * scale), -- 2087
		Vec2(cx, cy + 40 * scale), -- 2087
		1.8 * scale, -- 2087
		Color(88, 86, 82, a) -- 2087
	) -- 2087
	draw:drawSegment( -- 2088
		Vec2(cx + 10 * scale, cy + 28 * scale), -- 2088
		Vec2(cx, cy + 40 * scale), -- 2088
		1.8 * scale, -- 2088
		Color(88, 86, 82, a) -- 2088
	) -- 2088
	draw:drawRect( -- 2090
		Rect(cx - 17 * scale, cy + 22 * scale, 34 * scale, 7 * scale), -- 2090
		Color(62, 46, 34, a), -- 2090
		1, -- 2090
		Color(118, 92, 66, a) -- 2090
	) -- 2090
	draw:drawRect( -- 2091
		Rect(cx - 18 * scale, cy - 26 * scale, 36 * scale, 8 * scale), -- 2091
		Color(62, 46, 34, a), -- 2091
		1, -- 2091
		Color(118, 92, 66, a) -- 2091
	) -- 2091
	draw:drawRect( -- 2093
		Rect(cx - 14 * scale, cy - 18 * scale, 28 * scale, 40 * scale), -- 2094
		Color( -- 2095
			238, -- 2095
			198, -- 2095
			132, -- 2095
			math.floor(230 * alpha * (0.75 + 0.25 * warmth) + 0.5) -- 2095
		), -- 2095
		1.4 * scale, -- 2096
		Color(94, 70, 48, a) -- 2097
	) -- 2097
	draw:drawSegment( -- 2099
		Vec2(cx, cy - 18 * scale), -- 2099
		Vec2(cx, cy + 22 * scale), -- 2099
		1.1 * scale, -- 2099
		Color( -- 2099
			94, -- 2099
			70, -- 2099
			48, -- 2099
			math.floor(150 * alpha + 0.5) -- 2099
		) -- 2099
	) -- 2099
	draw:drawEllipse( -- 2100
		Vec2(cx, cy + 2 * scale), -- 2100
		4.6 * scale * flicker, -- 2100
		8.5 * scale * flicker, -- 2100
		Color(255, 244, 212, a) -- 2100
	) -- 2100
	fillRadialGlow( -- 2102
		glow, -- 2103
		cx, -- 2103
		cy + 2 * scale, -- 2103
		94 * scale * flicker * (0.75 + 0.35 * warmth), -- 2104
		94 * scale * flicker * (0.75 + 0.35 * warmth), -- 2105
		Color( -- 2106
			250, -- 2106
			208, -- 2106
			132, -- 2106
			math.floor(128 * alpha * warmth + 0.5) -- 2106
		), -- 2106
		Color(228, 162, 74, 0), -- 2107
		16 -- 2108
	) -- 2108
end -- 2075
function TowerEndingsPlugin.prototype.drawDialogueSubtitle(self, uiDraw, uiInkDraw, uiArt, ctx, route, s, barH) -- 2112
	local line = self.lastSubtitle -- 2121
	if line ~= "" then -- 2122
		local cy = barH + 42 * s -- 2123
		local isSpoken = line == F03_DIALOGUE or line == M03_DIALOGUE -- 2124
		if isSpoken then -- 2125
			local sp = line == F03_DIALOGUE and "xiaoman" or "zhoushu" -- 2126
			local who = line == F03_DIALOGUE and "小满" or "周戍" -- 2127
			drawCinematicDialoguePanel( -- 2128
				uiDraw, -- 2128
				uiInkDraw, -- 2128
				nil, -- 2128
				uiArt, -- 2128
				ctx.texts, -- 2128
				{ -- 2128
					speaker = sp, -- 2129
					who = who, -- 2130
					text = line, -- 2131
					alpha = 0.98, -- 2132
					elapsed = 0.4, -- 2133
					cx = ctx.uiW * 0.5, -- 2134
					cy = cy, -- 2135
					maxW = math.min(ctx.uiW - 80 * s, 720 * s), -- 2136
					slotPrefix = "fe05_spoken", -- 2137
					pulsePhase = self.animTime -- 2138
				} -- 2138
			) -- 2138
		else -- 2138
			local stripW = math.min(ctx.uiW - 120 * s, 720 * s) -- 2141
			drawSilkVeil( -- 2142
				uiDraw, -- 2142
				uiArt, -- 2142
				"fe05_sub_veil", -- 2142
				ctx.uiW * 0.5, -- 2142
				cy, -- 2142
				stripW, -- 2142
				44 * s, -- 2142
				PALETTE.inkWash, -- 2142
				0.8, -- 2142
				3 -- 2142
			) -- 2142
			drawHairline( -- 2143
				uiInkDraw, -- 2143
				uiArt, -- 2143
				"fe05_sub_hair", -- 2143
				ctx.uiW * 0.5, -- 2143
				cy + 19 * s, -- 2143
				stripW * 0.68, -- 2143
				PALETTE.silkDim, -- 2143
				0.5, -- 2143
				true, -- 2143
				4 -- 2143
			) -- 2143
			ctx.texts:put( -- 2144
				"sm", -- 2145
				line, -- 2146
				ctx.uiW * 0.5, -- 2147
				cy - 1 * s, -- 2148
				toColor(PALETTE.textBright), -- 2149
				0.5, -- 2150
				0.5, -- 2151
				"Center", -- 2152
				1, -- 2153
				0.96, -- 2154
				0.08 -- 2155
			) -- 2155
		end -- 2155
	end -- 2155
	if ctx.view.assistHintsEnabled and self.confirmReady then -- 2161
		local rawHint = route == "child" and "按 E 收页 · 尾声与史话   ·   Esc 暂歇" or "团圆尾声   ·   按 E 收页与史话   ·   Esc 暂歇" -- 2162
		local hint = getActiveTarget():adaptHintSentence(rawHint, ctx.input.inputMode, ctx.input.gamepadLayout) -- 2165
		ctx.texts:put( -- 2166
			"xs", -- 2166
			hint, -- 2166
			ctx.uiW * 0.5, -- 2166
			barH * 0.5, -- 2166
			toColor(PALETTE.textMid), -- 2166
			0.5, -- 2166
			0.5, -- 2166
			"Center", -- 2166
			1.4, -- 2166
			0.88, -- 2166
			0.08 -- 2166
		) -- 2166
	end -- 2166
end -- 2112
function ____exports.createTowerEndingsPlugin() -- 2171
	return __TS__New(____exports.TowerEndingsPlugin) -- 2172
end -- 2171
--- 供 M2 接线或独立验收脚本一键挂载（按 id 幂等覆盖）
function ____exports.attachTowerEndingsPlugin(fe) -- 2176
	local plugin = __TS__New(____exports.TowerEndingsPlugin) -- 2177
	fe:registerPlugin(plugin) -- 2178
	return plugin -- 2179
end -- 2176
return ____exports -- 2176
