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
	self.npcCuesPlayed = {} -- 430
	self.doorOpenOverlayElapsed = -1 -- 432
end -- 391
function TowerEndingsPlugin.prototype.resolveRoute(self, p, view) -- 435
	if self.rehearsalActive then -- 436
		return self.rehearsalRoute -- 437
	end -- 437
	if view.storyRoute == "soldier" then -- 439
		return "soldier" -- 440
	end -- 440
	if view.storyRoute == "child" then -- 442
		return "child" -- 443
	end -- 443
	local runRec = asRecord(p.run) -- 446
	local ____asRecord_1 = asRecord -- 447
	local ____temp_0 -- 447
	if runRec ~= nil then -- 447
		____temp_0 = runRec.story -- 447
	else -- 447
		____temp_0 = nil -- 447
	end -- 447
	local storyRec = ____asRecord_1(____temp_0) -- 447
	if storyRec ~= nil and storyRec.ending == "reunion" then -- 448
		return "soldier" -- 449
	end -- 449
	return p.childMode and "child" or "soldier" -- 452
end -- 435
function TowerEndingsPlugin.prototype.clearSequenceState(self, keepIndoorDoorOpen) -- 455
	self.active = keepIndoorDoorOpen -- 456
	self.seqElapsed = keepIndoorDoorOpen and ____exports.TOWER_ENDING_TIMINGS.indoorCutSec or 0 -- 457
	self.holdElapsed = 0 -- 458
	self.doorOpened = keepIndoorDoorOpen -- 459
	self.knockCount = keepIndoorDoorOpen and 2 or 0 -- 460
	self.replyKnockCount = keepIndoorDoorOpen and 2 or 0 -- 461
	if not keepIndoorDoorOpen then -- 462
		self.row1Written = false -- 463
		self.row2Written = false -- 464
		self.registryAppendCount = 0 -- 465
	end -- 465
	self.staleInputMustRelease = true -- 467
	self.confirmReady = false -- 468
	self.earlyInputBlockedCount = 0 -- 469
	self.rehearsalAcknowledged = false -- 470
	self.lastSubtitle = "" -- 471
	self.doorOpenOverlayElapsed = -1 -- 472
	self.npcCuesPlayed = {} -- 473
end -- 455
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
		if t >= 0.5 and not self.npcCuesPlayed.guard_step then -- 966
			self.npcCuesPlayed.guard_step = true -- 967
			audio:playNpcCue( -- 968
				"tower:guard_step", -- 968
				"assets/audio/npc/guard_step.wav", -- 968
				0.64, -- 968
				0.14, -- 968
				500, -- 968
				"sfx" -- 968
			) -- 968
		end -- 968
		if t >= ____exports.TOWER_ENDING_TIMINGS.reply2Sec then -- 970
			self:playTowerOnce( -- 971
				audio, -- 971
				"reply2", -- 971
				"sfx", -- 971
				____exports.TOWER_AUDIO_FILES.reply2, -- 971
				0.8, -- 971
				"tower:reply:2", -- 971
				tick -- 971
			) -- 971
		end -- 971
		if t >= ____exports.TOWER_ENDING_TIMINGS.doorOpenSec then -- 973
			self:playTowerOnce( -- 974
				audio, -- 974
				"door_open", -- 974
				"sfx", -- 974
				____exports.TOWER_AUDIO_FILES.doorOpen, -- 974
				0.84, -- 974
				"tower:door_open", -- 974
				tick -- 974
			) -- 974
		end -- 974
	end -- 974
	if t >= 1.5 then -- 978
		self:playTowerOnce( -- 979
			audio, -- 979
			"book_open", -- 979
			"sfx", -- 979
			____exports.TOWER_AUDIO_FILES.bookOpen, -- 979
			0.82, -- 979
			"tower:book_open", -- 979
			tick -- 979
		) -- 979
	end -- 979
	if t >= ____exports.TOWER_ENDING_TIMINGS.row1StartSec then -- 981
		self:playTowerOnce( -- 982
			audio, -- 982
			"brush1", -- 982
			"sfx", -- 982
			____exports.TOWER_AUDIO_FILES.brush1, -- 982
			0.8, -- 982
			"tower:brush:row1", -- 982
			tick -- 982
		) -- 982
	end -- 982
	if t >= 4.05 and not self.npcCuesPlayed.pour_bowl then -- 984
		self.npcCuesPlayed.pour_bowl = true -- 985
		audio:playNpcCue( -- 986
			"tower:pour_bowl", -- 986
			"assets/audio/npc/tower_pour_bowl.wav", -- 986
			0.58, -- 986
			0.24, -- 986
			500, -- 986
			"sfx" -- 986
		) -- 986
	end -- 986
	if route == "child" then -- 989
		if t >= 4.35 then -- 990
			self:playTowerOnce( -- 991
				audio, -- 991
				"f03_line", -- 991
				"voice", -- 991
				____exports.TOWER_AUDIO_FILES.lineXiaomanLamp, -- 991
				0.86, -- 991
				"tower:f03:line_lamp", -- 991
				tick -- 991
			) -- 991
		end -- 991
		if t >= 4.45 then -- 993
			self:playTowerOnce( -- 994
				audio, -- 994
				"f03_bowl", -- 994
				"sfx", -- 994
				____exports.TOWER_AUDIO_FILES.bowlSet, -- 994
				0.8, -- 994
				"tower:bowl_set", -- 994
				tick -- 994
			) -- 994
		end -- 994
		if t >= 5.05 and not self.npcCuesPlayed.window_open then -- 996
			self.npcCuesPlayed.window_open = true -- 997
			audio:playNpcCue( -- 998
				"tower:window_open", -- 998
				"assets/audio/npc/tower_window_open.wav", -- 998
				0.62, -- 998
				-0.32, -- 998
				500, -- 998
				"sfx" -- 998
			) -- 998
		end -- 998
		if t >= 5.2 then -- 1000
			self:playTowerOnce( -- 1001
				audio, -- 1001
				"f03_lamp", -- 1001
				"sfx", -- 1001
				____exports.TOWER_AUDIO_FILES.lampMove, -- 1001
				0.82, -- 1001
				"tower:f03:lamp_move", -- 1001
				tick -- 1001
			) -- 1001
		end -- 1001
	else -- 1001
		if t >= 4.28 then -- 1004
			self:playTowerOnce( -- 1005
				audio, -- 1005
				"m03_line", -- 1005
				"voice", -- 1005
				____exports.TOWER_AUDIO_FILES.lineZhoushuName, -- 1005
				0.9, -- 1005
				"tower:m03:line_name", -- 1005
				tick -- 1005
			) -- 1005
		end -- 1005
		if t >= 4.62 then -- 1007
			self:playTowerOnce( -- 1008
				audio, -- 1008
				"brush2", -- 1008
				"sfx", -- 1008
				____exports.TOWER_AUDIO_FILES.brush2, -- 1008
				0.82, -- 1008
				"tower:brush:row2", -- 1008
				tick -- 1008
			) -- 1008
		end -- 1008
		if t >= 5.55 then -- 1010
			self:playTowerOnce( -- 1011
				audio, -- 1011
				"m03_needle", -- 1011
				"sfx", -- 1011
				____exports.TOWER_AUDIO_FILES.needlePlace, -- 1011
				0.8, -- 1011
				"tower:m03:needle_place", -- 1011
				tick -- 1011
			) -- 1011
		end -- 1011
		if t >= 6.02 then -- 1013
			self:playTowerOnce( -- 1014
				audio, -- 1014
				"m03_bowl", -- 1014
				"sfx", -- 1014
				____exports.TOWER_AUDIO_FILES.bowlSet, -- 1014
				0.82, -- 1014
				"tower:bowl_set", -- 1014
				tick -- 1014
			) -- 1014
		end -- 1014
	end -- 1014
end -- 943
function TowerEndingsPlugin.prototype.composeSubtitle(self, route) -- 1019
	local t = self.seqElapsed -- 1020
	if t < ____exports.TOWER_ENDING_TIMINGS.reply1Sec then -- 1021
		return "[两下轻敲]  门外厚木上传来两声轻敲。" -- 1022
	end -- 1022
	if t < ____exports.TOWER_ENDING_TIMINGS.doorOpenSec then -- 1024
		return "[门内回敲]  静默一息，门后轻轻回敲两声。" -- 1025
	end -- 1025
	if t < ____exports.TOWER_ENDING_TIMINGS.indoorCutSec then -- 1027
		return route == "child" and "守卒推门提灯，暖光先照见她腕上的针套。" or "守卒推门提灯，周戍牵小满一同跨过门槛。" -- 1028
	end -- 1028
	if t < ____exports.TOWER_ENDING_TIMINGS.row1StartSec then -- 1032
		return route == "child" and "她把针套与纸条摊在案前，守卒展开收籍末页。" or "两人站在值夜室内，守卒摊开收籍末页。" -- 1033
	end -- 1033
	if t < ____exports.TOWER_ENDING_TIMINGS.pivotStartSec then -- 1037
		return "守卒蘸墨提笔，在第一行写下「小满」。" -- 1038
	end -- 1038
	if t < ____exports.TOWER_ENDING_TIMINGS.pivotEndSec then -- 1040
		return "笔尖停在第二行上方。" -- 1041
	end -- 1041
	if route == "child" then -- 1043
		if t < 6.7 then -- 1044
			return F03_DIALOGUE -- 1045
		end -- 1045
		return "" -- 1047
	end -- 1047
	if t < 5.45 then -- 1049
		return M03_DIALOGUE -- 1050
	end -- 1050
	if t < 6.85 then -- 1052
		return "守卒写满第二行。小满解下针套轻放案上，两只手端起热碗。" -- 1053
	end -- 1053
	return "" -- 1055
end -- 1019
function TowerEndingsPlugin.prototype.drawCutsceneOverlay(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 1060
	local live3D = not self.rehearsalActive and ctx.cam.projection ~= nil and self.activeRoute == "child" -- 1067
	if not self.active then -- 1068
		if not live3D and not self.rehearsalActive and ctx.p.room.key == "tower" and ctx.p.phase == "tower-enter" and self.doorOpenOverlayElapsed >= 0 then -- 1069
			local u = clamp01(self.doorOpenOverlayElapsed / 0.9) -- 1071
			local fade = 1 - smoothstep(0.28, 1, u) -- 1072
			if fade > 0.02 then -- 1073
				local route = self.activeRoute -- 1074
				local openK = smoothstep(0, 0.55, u) -- 1075
				local cx = ctx.uiW * 0.5 -- 1076
				local cy = ctx.uiH * 0.46 -- 1077
				uiDraw:drawRect( -- 1078
					Rect(0, 0, ctx.uiW, ctx.uiH), -- 1078
					Color( -- 1078
						8, -- 1078
						10, -- 1078
						16, -- 1078
						math.floor(145 * fade + 0.5) -- 1078
					) -- 1078
				) -- 1078
				fillRadialGlow( -- 1079
					uiGlow, -- 1080
					cx + 42 * (1 - openK), -- 1081
					cy + 16, -- 1082
					ctx.uiW * (0.26 + 0.18 * openK), -- 1083
					ctx.uiH * (0.34 + 0.16 * openK), -- 1084
					Color( -- 1085
						248, -- 1085
						212, -- 1085
						144, -- 1085
						math.floor(128 * fade + 0.5) -- 1085
					), -- 1085
					Color(220, 154, 72, 0), -- 1086
					18 -- 1087
				) -- 1087
				self:drawMingLantern( -- 1089
					uiInkDraw, -- 1089
					uiGlow, -- 1089
					cx + 66 - openK * 24, -- 1089
					cy + 28, -- 1089
					1.05, -- 1089
					fade * (0.45 + 0.55 * openK), -- 1089
					1 -- 1089
				) -- 1089
				local cap = route == "child" and "守卒推门提灯，探身望向门外。" or "守卒推门提灯，暖光洒向门槛前的兄妹。" -- 1090
				drawSilkVeil( -- 1093
					uiDraw, -- 1093
					uiArt, -- 1093
					"tower_door_open_veil", -- 1093
					cx, -- 1093
					ctx.uiH - 86, -- 1093
					560, -- 1093
					38, -- 1093
					PALETTE.inkWarm, -- 1093
					0.78 * fade, -- 1093
					2 -- 1093
				) -- 1093
				ctx.texts:put( -- 1094
					"sm", -- 1094
					cap, -- 1094
					cx, -- 1094
					ctx.uiH - 86, -- 1094
					toColor(PALETTE.amberCore), -- 1094
					0.5, -- 1094
					0.5, -- 1094
					"Center", -- 1094
					1, -- 1094
					fade, -- 1094
					0.08 -- 1094
				) -- 1094
			end -- 1094
		end -- 1094
		return false -- 1097
	end -- 1097
	local route = self.activeRoute -- 1100
	local t = self.seqElapsed -- 1101
	local lampProg = route == "child" and smoothstep(5.2, 6.75, t) or 0 -- 1102
	local scaled = computeScaledAnchors(ctx.uiW, ctx.uiH, lampProg) -- 1103
	local s = scaled.s -- 1104
	local ox = scaled.ox -- 1105
	local oy = scaled.oy -- 1106
	if live3D then -- 1109
		local barH = math.floor(52 * s + 0.5) -- 1110
		uiInkDraw:drawRect( -- 1111
			Rect(0, ctx.uiH - barH, ctx.uiW, barH), -- 1111
			Color(7, 9, 14, 232) -- 1111
		) -- 1111
		uiInkDraw:drawRect( -- 1112
			Rect(0, 0, ctx.uiW, barH), -- 1112
			Color(7, 9, 14, 232) -- 1112
		) -- 1112
		uiInkDraw:drawSegment( -- 1113
			Vec2(0, ctx.uiH - barH), -- 1113
			Vec2(ctx.uiW, ctx.uiH - barH), -- 1113
			0.8, -- 1113
			toColor(PALETTE.silkDim, 74) -- 1113
		) -- 1113
		uiInkDraw:drawSegment( -- 1114
			Vec2(0, barH), -- 1114
			Vec2(ctx.uiW, barH), -- 1114
			0.8, -- 1114
			toColor(PALETTE.silkDim, 74) -- 1114
		) -- 1114
		self:drawDialogueSubtitle( -- 1115
			uiDraw, -- 1115
			uiInkDraw, -- 1115
			uiArt, -- 1115
			ctx, -- 1115
			route, -- 1115
			s, -- 1115
			barH -- 1115
		) -- 1115
		return true -- 1116
	end -- 1116
	uiDraw:drawRect( -- 1120
		Rect(0, 0, ctx.uiW, ctx.uiH), -- 1120
		Color(8, 10, 16, 255) -- 1120
	) -- 1120
	if t < ____exports.TOWER_ENDING_TIMINGS.indoorCutSec then -- 1122
		self:drawAct1PorchAndDoor( -- 1124
			uiDraw, -- 1124
			uiInkDraw, -- 1124
			uiArt, -- 1124
			uiGlow, -- 1124
			ctx, -- 1124
			route, -- 1124
			s, -- 1124
			ox, -- 1124
			oy -- 1124
		) -- 1124
		local fadeOut = smoothstep(1.22, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec, t) -- 1126
		if fadeOut > 0.01 then -- 1127
			uiInkDraw:drawRect( -- 1128
				Rect(0, 0, ctx.uiW, ctx.uiH), -- 1128
				Color( -- 1128
					8, -- 1128
					10, -- 1128
					16, -- 1128
					math.floor(230 * fadeOut + 0.5) -- 1128
				) -- 1128
			) -- 1128
		end -- 1128
	else -- 1128
		self:drawAct2And3Guardroom( -- 1132
			uiDraw, -- 1132
			uiInkDraw, -- 1132
			uiArt, -- 1132
			uiGlow, -- 1132
			ctx, -- 1132
			route, -- 1132
			lampProg, -- 1132
			s, -- 1132
			ox, -- 1132
			oy -- 1132
		) -- 1132
		local fadeIn = 1 - smoothstep(____exports.TOWER_ENDING_TIMINGS.indoorCutSec, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec + 0.24, t) -- 1133
		if fadeIn > 0.01 then -- 1134
			uiInkDraw:drawRect( -- 1135
				Rect(0, 0, ctx.uiW, ctx.uiH), -- 1135
				Color( -- 1135
					8, -- 1135
					10, -- 1135
					16, -- 1135
					math.floor(220 * fadeIn + 0.5) -- 1135
				) -- 1135
			) -- 1135
		end -- 1135
	end -- 1135
	local barH = math.floor(____exports.TOWER_SHOT_LAYOUT.letterboxH * s + 0.5) -- 1140
	uiInkDraw:drawRect( -- 1141
		Rect(0, ctx.uiH - barH, ctx.uiW, barH), -- 1141
		Color(7, 9, 14, 248) -- 1141
	) -- 1141
	uiInkDraw:drawRect( -- 1142
		Rect(0, 0, ctx.uiW, barH), -- 1142
		Color(7, 9, 14, 248) -- 1142
	) -- 1142
	uiInkDraw:drawSegment( -- 1143
		Vec2(0, ctx.uiH - barH), -- 1143
		Vec2(ctx.uiW, ctx.uiH - barH), -- 1143
		0.9, -- 1143
		toColor(PALETTE.silkDim, 82) -- 1143
	) -- 1143
	uiInkDraw:drawSegment( -- 1144
		Vec2(0, barH), -- 1144
		Vec2(ctx.uiW, barH), -- 1144
		0.9, -- 1144
		toColor(PALETTE.silkDim, 82) -- 1144
	) -- 1144
	self:drawDialogueSubtitle( -- 1147
		uiDraw, -- 1147
		uiInkDraw, -- 1147
		uiArt, -- 1147
		ctx, -- 1147
		route, -- 1147
		s, -- 1147
		barH -- 1147
	) -- 1147
	return true -- 1149
end -- 1060
function TowerEndingsPlugin.prototype.drawAct1PorchAndDoor(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, route, s, ox, oy) -- 1154
	local t = self.seqElapsed -- 1165
	local isLowpoly = route == "child" -- 1166
	local openK = smoothstep(____exports.TOWER_ENDING_TIMINGS.doorOpenSec, 1.24, t) -- 1167
	local doorCx = ox + ____exports.TOWER_SHOT_LAYOUT.doorCenterX * s -- 1168
	local threshY = oy + ____exports.TOWER_SHOT_LAYOUT.thresholdY * s -- 1169
	local doorW = ____exports.TOWER_SHOT_LAYOUT.doorW * s -- 1170
	local doorH = ____exports.TOWER_SHOT_LAYOUT.doorH * s -- 1171
	local doorL = doorCx - doorW * 0.5 -- 1172
	local doorR = doorCx + doorW * 0.5 -- 1173
	local k1Pulse = math.exp(-((t - ____exports.TOWER_ENDING_TIMINGS.knock1Sec) / 0.055) ^ 2) -- 1176
	local k2Pulse = math.exp(-((t - ____exports.TOWER_ENDING_TIMINGS.knock2Sec) / 0.055) ^ 2) -- 1177
	local r1Pulse = math.exp(-((t - ____exports.TOWER_ENDING_TIMINGS.reply1Sec) / 0.06) ^ 2) -- 1178
	local r2Pulse = math.exp(-((t - ____exports.TOWER_ENDING_TIMINGS.reply2Sec) / 0.06) ^ 2) -- 1179
	local doorShakeX = (k1Pulse + k2Pulse) * 2.4 * s * math.sin(t * 95) + (r1Pulse + r2Pulse) * 1.4 * s * math.sin(t * 80) -- 1180
	if isLowpoly then -- 1183
		local light = lerpLightRig(TOWER_COLD_DAWN_LIGHT, TOWER_WEST_LAMP_LIGHT, openK * 0.62) -- 1185
		fillVGradRect( -- 1186
			uiDraw, -- 1187
			0, -- 1187
			0, -- 1187
			ctx.uiW, -- 1187
			ctx.uiH, -- 1187
			Color(12, 16, 26, 255), -- 1188
			Color(20, 28, 44, 255) -- 1189
		) -- 1189
		local wallCol = shadeSurface( -- 1192
			MING_MATERIALS.mingBrickDark.base, -- 1192
			vec3(0, 0, -1), -- 1192
			24, -- 1192
			1, -- 1192
			light, -- 1192
			MING_MATERIALS.mingBrickDark -- 1192
		) -- 1192
		local jambCol = shadeSurface( -- 1193
			MING_MATERIALS.mingBrick.base, -- 1193
			vec3(0.75, 0.15, -0.64), -- 1193
			10, -- 1193
			1, -- 1193
			light, -- 1193
			MING_MATERIALS.mingBrick -- 1193
		) -- 1193
		local jambRCol = shadeSurface( -- 1194
			MING_MATERIALS.mingBrick.base, -- 1194
			vec3(-0.75, 0.15, -0.64), -- 1194
			10, -- 1194
			1, -- 1194
			light, -- 1194
			MING_MATERIALS.mingBrick -- 1194
		) -- 1194
		local lintelCol = shadeSurface( -- 1195
			MING_MATERIALS.mingStoneStep.base, -- 1195
			vec3(0, -0.55, -0.83), -- 1195
			6, -- 1195
			1, -- 1195
			light, -- 1195
			MING_MATERIALS.mingStoneStep -- 1195
		) -- 1195
		local stepCol = shadeSurface( -- 1196
			MING_MATERIALS.mingStoneStep.base, -- 1196
			vec3(0, 0.92, -0.39), -- 1196
			0, -- 1196
			1, -- 1196
			light, -- 1196
			MING_MATERIALS.mingStoneStep -- 1196
		) -- 1196
		uiDraw:drawRect( -- 1198
			Rect(0, threshY, doorL - 26 * s, ctx.uiH - threshY), -- 1198
			toColor(wallCol) -- 1198
		) -- 1198
		uiDraw:drawRect( -- 1199
			Rect(doorR + 26 * s, threshY, ctx.uiW - (doorR + 26 * s), ctx.uiH - threshY), -- 1199
			toColor(wallCol) -- 1199
		) -- 1199
		uiDraw:drawPolygon( -- 1201
			{ -- 1201
				Vec2(doorL - 26 * s, threshY), -- 1202
				Vec2(doorL, threshY + 12 * s), -- 1203
				Vec2(doorL, threshY + doorH - 8 * s), -- 1204
				Vec2(doorL - 26 * s, threshY + doorH + 18 * s) -- 1205
			}, -- 1205
			toColor(jambCol), -- 1206
			1, -- 1206
			toColor(PALETTE.silkDim, 68) -- 1206
		) -- 1206
		uiDraw:drawPolygon( -- 1207
			{ -- 1207
				Vec2(doorR + 26 * s, threshY), -- 1208
				Vec2(doorR, threshY + 12 * s), -- 1209
				Vec2(doorR, threshY + doorH - 8 * s), -- 1210
				Vec2(doorR + 26 * s, threshY + doorH + 18 * s) -- 1211
			}, -- 1211
			toColor(jambRCol), -- 1212
			1, -- 1212
			toColor(PALETTE.silkDim, 68) -- 1212
		) -- 1212
		uiDraw:drawPolygon( -- 1214
			{ -- 1214
				Vec2(doorL - 44 * s, threshY + doorH + 18 * s), -- 1215
				Vec2(doorR + 44 * s, threshY + doorH + 18 * s), -- 1216
				Vec2(doorR + 58 * s, threshY + doorH + 92 * s), -- 1217
				Vec2(doorL - 58 * s, threshY + doorH + 92 * s) -- 1218
			}, -- 1218
			toColor(lintelCol), -- 1219
			1.1, -- 1219
			toColor(STONE_EDGE_FALLBACK, 130) -- 1219
		) -- 1219
		uiDraw:drawRect( -- 1221
			Rect(0, 0, ctx.uiW, threshY), -- 1221
			Color(16, 20, 30, 255) -- 1221
		) -- 1221
		uiDraw:drawPolygon( -- 1222
			{ -- 1222
				Vec2(doorL - 58 * s, threshY - 20 * s), -- 1223
				Vec2(doorR + 58 * s, threshY - 20 * s), -- 1224
				Vec2(doorR + 28 * s, threshY + 12 * s), -- 1225
				Vec2(doorL - 28 * s, threshY + 12 * s) -- 1226
			}, -- 1226
			toColor(stepCol), -- 1227
			1, -- 1227
			toColor(STONE_EDGE_FALLBACK, 150) -- 1227
		) -- 1227
		uiDraw:drawPolygon( -- 1229
			{ -- 1229
				Vec2(0, 0), -- 1230
				Vec2(142 * s, 0), -- 1231
				Vec2(114 * s, ctx.uiH), -- 1232
				Vec2(0, ctx.uiH) -- 1233
			}, -- 1233
			Color(10, 14, 22, 220) -- 1234
		) -- 1234
		uiDraw:drawPolygon( -- 1235
			{ -- 1235
				Vec2(ctx.uiW - 142 * s, 0), -- 1236
				Vec2(ctx.uiW, 0), -- 1237
				Vec2(ctx.uiW, ctx.uiH), -- 1238
				Vec2(ctx.uiW - 114 * s, ctx.uiH) -- 1239
			}, -- 1239
			Color(10, 14, 22, 220) -- 1240
		) -- 1240
	else -- 1240
		fillVGradRect( -- 1243
			uiDraw, -- 1244
			0, -- 1244
			0, -- 1244
			ctx.uiW, -- 1244
			ctx.uiH, -- 1244
			Color(18, 22, 32, 255), -- 1245
			Color(32, 38, 52, 255) -- 1246
		) -- 1246
		uiDraw:drawPolygon( -- 1249
			{ -- 1249
				Vec2(0, threshY), -- 1250
				Vec2(doorL, threshY), -- 1251
				Vec2(doorL, threshY + 188 * s), -- 1252
				Vec2(doorL * 0.55, threshY + 230 * s), -- 1253
				Vec2(doorL * 0.22, threshY + 172 * s), -- 1254
				Vec2(0, threshY + 196 * s) -- 1255
			}, -- 1255
			Color(26, 30, 40, 235) -- 1256
		) -- 1256
		uiDraw:drawPolygon( -- 1257
			{ -- 1257
				Vec2(doorR, threshY), -- 1258
				Vec2(ctx.uiW, threshY), -- 1259
				Vec2(ctx.uiW, threshY + 218 * s), -- 1260
				Vec2(doorR + (ctx.uiW - doorR) * 0.56, threshY + 248 * s), -- 1261
				Vec2(doorR, threshY + 178 * s) -- 1262
			}, -- 1262
			Color(26, 30, 40, 235) -- 1263
		) -- 1263
		uiDraw:drawRect( -- 1265
			Rect(0, threshY, doorL, ctx.uiH - threshY), -- 1265
			Color(54, 56, 62, 255), -- 1265
			1, -- 1265
			Color(88, 90, 96, 155) -- 1265
		) -- 1265
		uiDraw:drawRect( -- 1266
			Rect(doorR, threshY, ctx.uiW - doorR, ctx.uiH - threshY), -- 1266
			Color(54, 56, 62, 255), -- 1266
			1, -- 1266
			Color(88, 90, 96, 155) -- 1266
		) -- 1266
		uiDraw:drawRect( -- 1267
			Rect(doorL - 28 * s, threshY + doorH, doorW + 56 * s, 68 * s), -- 1267
			Color(72, 68, 62, 255), -- 1267
			1, -- 1267
			Color(124, 114, 100, 175) -- 1267
		) -- 1267
		local row = 0 -- 1268
		do -- 1268
			row = 0 -- 1269
			while row < 10 do -- 1269
				local by = threshY + row * 46 * s -- 1270
				uiDraw:drawSegment( -- 1271
					Vec2(0, by), -- 1271
					Vec2(doorL, by), -- 1271
					1, -- 1271
					Color(34, 36, 42, 175) -- 1271
				) -- 1271
				uiDraw:drawSegment( -- 1272
					Vec2(doorR, by), -- 1272
					Vec2(ctx.uiW, by), -- 1272
					1, -- 1272
					Color(34, 36, 42, 175) -- 1272
				) -- 1272
				local stag = row % 2 * 34 * s -- 1273
				local col = 0 -- 1274
				do -- 1274
					col = 0 -- 1275
					while col < 7 do -- 1275
						local lx = stag + col * 68 * s -- 1276
						if lx > 4 * s and lx < doorL - 4 * s then -- 1277
							uiDraw:drawSegment( -- 1278
								Vec2(lx, by), -- 1278
								Vec2(lx, by + 46 * s), -- 1278
								0.9, -- 1278
								Color(36, 38, 44, 130) -- 1278
							) -- 1278
						end -- 1278
						local rx = doorR + stag + col * 68 * s -- 1280
						if rx > doorR + 4 * s and rx < ctx.uiW - 4 * s then -- 1281
							uiDraw:drawSegment( -- 1282
								Vec2(rx, by), -- 1282
								Vec2(rx, by + 46 * s), -- 1282
								0.9, -- 1282
								Color(36, 38, 44, 130) -- 1282
							) -- 1282
						end -- 1282
						col = col + 1 -- 1275
					end -- 1275
				end -- 1275
				row = row + 1 -- 1269
			end -- 1269
		end -- 1269
		uiDraw:drawRect( -- 1287
			Rect(0, 0, ctx.uiW, threshY), -- 1287
			Color(28, 26, 28, 255) -- 1287
		) -- 1287
		uiDraw:drawRect( -- 1288
			Rect(doorL - 36 * s, threshY - 12 * s, doorW + 72 * s, 22 * s), -- 1288
			Color(96, 94, 92, 255), -- 1288
			1, -- 1288
			Color(156, 152, 144, 175) -- 1288
		) -- 1288
	end -- 1288
	uiArt:tryPlacePath( -- 1292
		"assets/art/tex_diorama_ming.clip|ming_brick", -- 1292
		"fe05_porch_wall_l", -- 1292
		doorL * 0.5, -- 1292
		threshY + (ctx.uiH - threshY) * 0.5, -- 1292
		math.max(12, doorL), -- 1292
		math.max(12, ctx.uiH - threshY), -- 1292
		{ -- 1292
			color = isLowpoly and Color(86, 98, 114, 255) or Color(118, 114, 110, 255), -- 1293
			opacity = 0.42, -- 1294
			smooth = true, -- 1295
			layer = 0 -- 1296
		} -- 1296
	) -- 1296
	uiArt:tryPlacePath( -- 1298
		"assets/art/tex_diorama_ming.clip|ming_brick", -- 1298
		"fe05_porch_wall_r", -- 1298
		doorR + (ctx.uiW - doorR) * 0.5, -- 1298
		threshY + (ctx.uiH - threshY) * 0.5, -- 1298
		math.max(12, ctx.uiW - doorR), -- 1298
		math.max(12, ctx.uiH - threshY), -- 1298
		{ -- 1298
			color = isLowpoly and Color(86, 98, 114, 255) or Color(118, 114, 110, 255), -- 1299
			opacity = 0.42, -- 1300
			smooth = true, -- 1301
			layer = 0 -- 1302
		} -- 1302
	) -- 1302
	local innerWarm = 0.22 + openK * 0.78 + (r1Pulse + r2Pulse) * 0.14 -- 1306
	fillVGradRect( -- 1307
		uiDraw, -- 1308
		doorL, -- 1308
		threshY + 8 * s, -- 1308
		doorW, -- 1308
		doorH - 8 * s, -- 1308
		Color( -- 1309
			46, -- 1309
			32, -- 1309
			20, -- 1309
			math.floor(255 * math.min(1, innerWarm + 0.15) + 0.5) -- 1309
		), -- 1309
		Color( -- 1310
			118, -- 1310
			82, -- 1310
			42, -- 1310
			math.floor(255 * math.min(1, innerWarm) + 0.5) -- 1310
		) -- 1310
	) -- 1310
	local leafW = math.max(26 * s, doorW * (1 - openK * 0.76)) -- 1314
	local leafX = doorL + doorShakeX * (1 - openK) -- 1315
	if not uiArt:tryPlacePath( -- 1316
		"assets/art/cutscene_story_parts.clip|tower_porch_door", -- 1317
		"fe05_porch_door_leaf", -- 1318
		leafX + leafW * 0.5, -- 1319
		threshY + 10 * s, -- 1320
		leafW, -- 1321
		doorH - 12 * s, -- 1322
		{ -- 1323
			anchorX = 0.5, -- 1324
			anchorY = 0, -- 1325
			color = isLowpoly and Color(204, 212, 224, 255) or Color(238, 228, 214, 255), -- 1326
			opacity = 0.98, -- 1327
			smooth = true, -- 1328
			layer = 1 -- 1329
		} -- 1329
	) then -- 1329
		local woodCol = isLowpoly and toColor(shadeSurface( -- 1332
			MING_MATERIALS.mingTimberDark.base, -- 1333
			vec3(-0.2, 0.25, -0.95), -- 1333
			4, -- 1333
			1, -- 1333
			TOWER_WEST_LAMP_LIGHT, -- 1333
			MING_MATERIALS.mingTimberDark -- 1333
		)) or Color(76, 54, 38, 255) -- 1334
		uiDraw:drawRect( -- 1335
			Rect(leafX, threshY + 12 * s, leafW, doorH - 14 * s), -- 1336
			woodCol, -- 1337
			1.4, -- 1338
			Color(138, 106, 74, 185) -- 1339
		) -- 1339
	end -- 1339
	local seamGlowA = math.floor(92 + openK * 145 + (r1Pulse + r2Pulse) * 48 + 0.5) -- 1344
	fillRadialGlow( -- 1345
		uiGlow, -- 1346
		doorCx + openK * 24 * s, -- 1346
		threshY + 14 * s, -- 1346
		(92 + openK * 120) * s, -- 1347
		(26 + openK * 58) * s, -- 1347
		Color( -- 1348
			246, -- 1348
			204, -- 1348
			134, -- 1348
			math.min(220, seamGlowA) -- 1348
		), -- 1348
		Color(220, 156, 72, 0), -- 1349
		18 -- 1350
	) -- 1350
	local kx = ox + ____exports.TOWER_SHOT_LAYOUT.knockHandX * s -- 1354
	local ky = oy + ____exports.TOWER_SHOT_LAYOUT.knockHandY * s -- 1355
	if k1Pulse > 0.08 or k2Pulse > 0.08 then -- 1356
		local amp = math.max(k1Pulse, k2Pulse) -- 1357
		local r = (18 + (1 - amp) * 34) * s -- 1358
		strokeEllipse( -- 1359
			uiInkDraw, -- 1359
			kx + 24 * s, -- 1359
			ky, -- 1359
			r, -- 1359
			r * 0.85, -- 1359
			1.8 * s, -- 1359
			toColor( -- 1359
				PALETTE.amberCore, -- 1359
				math.floor(210 * amp + 0.5) -- 1359
			), -- 1359
			24 -- 1359
		) -- 1359
	end -- 1359
	if r1Pulse > 0.08 or r2Pulse > 0.08 then -- 1361
		local amp = math.max(r1Pulse, r2Pulse) -- 1362
		local r = (24 + (1 - amp) * 42) * s -- 1363
		strokeEllipse( -- 1364
			uiInkDraw, -- 1364
			doorCx + 30 * s, -- 1364
			ky + 16 * s, -- 1364
			r, -- 1364
			r * 0.9, -- 1364
			1.6 * s, -- 1364
			toColor( -- 1364
				PALETTE.amber, -- 1364
				math.floor(185 * amp + 0.5) -- 1364
			), -- 1364
			24 -- 1364
		) -- 1364
	end -- 1364
	if openK > 0.05 then -- 1368
		local lanX = ox + ____exports.TOWER_SHOT_LAYOUT.doorLanternX * s + (1 - openK) * 42 * s -- 1369
		local lanY = oy + ____exports.TOWER_SHOT_LAYOUT.doorLanternY * s -- 1370
		uiInkDraw:drawPolygon( -- 1372
			{ -- 1372
				Vec2(lanX + 76 * s, lanY + 42 * s), -- 1373
				Vec2(lanX + 12 * s, lanY + 34 * s), -- 1374
				Vec2(lanX + 8 * s, lanY + 12 * s), -- 1375
				Vec2(lanX + 78 * s, lanY + 12 * s) -- 1376
			}, -- 1376
			Color( -- 1377
				54, -- 1377
				48, -- 1377
				44, -- 1377
				math.floor(240 * openK + 0.5) -- 1377
			), -- 1377
			1, -- 1377
			Color( -- 1377
				98, -- 1377
				86, -- 1377
				74, -- 1377
				math.floor(180 * openK + 0.5) -- 1377
			) -- 1377
		) -- 1377
		self:drawMingLantern( -- 1378
			uiInkDraw, -- 1378
			uiGlow, -- 1378
			lanX, -- 1378
			lanY - 14 * s, -- 1378
			1.08 * s, -- 1378
			openK, -- 1378
			1 -- 1378
		) -- 1378
		fillRadialGlow( -- 1380
			uiGlow, -- 1381
			kx + 12 * s, -- 1381
			ky - 14 * s, -- 1381
			148 * s, -- 1382
			128 * s, -- 1382
			Color( -- 1383
				246, -- 1383
				208, -- 1383
				142, -- 1383
				math.floor(98 * openK + 0.5) -- 1383
			), -- 1383
			Color(232, 174, 92, 0), -- 1384
			18 -- 1385
		) -- 1385
	end -- 1385
	local stepInX = openK * 44 * s -- 1390
	local xiaomanX = doorCx - 66 * s + stepInX -- 1391
	local xiaomanY = threshY - 2 * s -- 1392
	uiDraw:drawEllipse( -- 1394
		Vec2(xiaomanX, xiaomanY + 2 * s), -- 1394
		34 * s, -- 1394
		8 * s, -- 1394
		Color(4, 6, 12, 190) -- 1394
	) -- 1394
	local childSlot = (k1Pulse > 0.25 or k2Pulse > 0.25) and "child_knock" or (openK > 0.45 and "child_offer" or "child_idle") -- 1395
	uiArt:tryPlace( -- 1396
		childSlot, -- 1396
		"fe05_porch_child", -- 1396
		xiaomanX, -- 1396
		xiaomanY, -- 1396
		96 * s, -- 1396
		131 * s, -- 1396
		{facing = 1, opacity = 0.98, layer = 2} -- 1396
	) -- 1396
	if openK > 0.15 then -- 1400
		local wristX = xiaomanX + 22 * s -- 1401
		local wristY = xiaomanY + 76 * s -- 1402
		uiInkDraw:drawRect( -- 1403
			Rect(wristX - 7 * s, wristY - 5 * s, 14 * s, 11 * s), -- 1404
			Color( -- 1405
				142, -- 1405
				118, -- 1405
				84, -- 1405
				math.floor(245 * openK + 0.5) -- 1405
			), -- 1405
			1, -- 1406
			Color( -- 1407
				222, -- 1407
				192, -- 1407
				128, -- 1407
				math.floor(235 * openK + 0.5) -- 1407
			) -- 1407
		) -- 1407
		uiInkDraw:drawSegment( -- 1409
			Vec2(wristX - 8 * s, wristY), -- 1410
			Vec2(wristX + 8 * s, wristY + 2 * s), -- 1411
			2 * s, -- 1412
			toColor( -- 1413
				CUFF_PALETTE.childCord, -- 1413
				math.floor(240 * openK + 0.5) -- 1413
			) -- 1413
		) -- 1413
	end -- 1413
	if route == "soldier" then -- 1417
		local zhouX = xiaomanX - 72 * s -- 1419
		local zhouY = threshY - 2 * s -- 1420
		uiDraw:drawEllipse( -- 1421
			Vec2(zhouX, zhouY + 2 * s), -- 1421
			42 * s, -- 1421
			9 * s, -- 1421
			Color(4, 6, 12, 190) -- 1421
		) -- 1421
		uiArt:tryPlace( -- 1422
			"soldier_idle", -- 1422
			"fe05_porch_soldier", -- 1422
			zhouX, -- 1422
			zhouY, -- 1422
			146 * s, -- 1422
			206 * s, -- 1422
			{facing = 1, opacity = 0.98, layer = 2} -- 1422
		) -- 1422
		local handMidX = (zhouX + xiaomanX) * 0.5 + 4 * s -- 1426
		local handMidY = threshY + 66 * s -- 1427
		uiInkDraw:drawSegment( -- 1428
			Vec2(zhouX + 20 * s, threshY + 106 * s), -- 1429
			Vec2(handMidX - 2 * s, handMidY), -- 1430
			6.2 * s, -- 1431
			toColor(CUFF_PALETTE.indigoBase, 245) -- 1432
		) -- 1432
		uiInkDraw:drawSegment( -- 1434
			Vec2(handMidX - 9 * s, handMidY + 9 * s), -- 1435
			Vec2(handMidX - 3 * s, handMidY + 13 * s), -- 1436
			1.9 * s, -- 1437
			toColor(CUFF_PALETTE.stitchThread, 240) -- 1438
		) -- 1438
		uiInkDraw:drawSegment( -- 1440
			Vec2(xiaomanX - 14 * s, threshY + 78 * s), -- 1441
			Vec2(handMidX + 2 * s, handMidY), -- 1442
			4.8 * s, -- 1443
			toColor(CUFF_PALETTE.childSleeve, 245) -- 1444
		) -- 1444
		uiInkDraw:drawDot( -- 1446
			Vec2(handMidX, handMidY), -- 1446
			4.8 * s, -- 1446
			toColor(CUFF_PALETTE.skinLight, 245) -- 1446
		) -- 1446
	end -- 1446
end -- 1154
function TowerEndingsPlugin.prototype.drawAct2And3Guardroom(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, route, lampProg, s, ox, oy) -- 1452
	local t = self.seqElapsed -- 1464
	local isLowpoly = route == "child" -- 1465
	local deskY = oy + ____exports.TOWER_SHOT_LAYOUT.deskTopY * s -- 1466
	local ____isLowpoly_13 -- 1469
	if isLowpoly then -- 1469
		____isLowpoly_13 = self:drawF03LowpolyRoomAndWindow( -- 1470
			uiDraw, -- 1470
			uiArt, -- 1470
			uiGlow, -- 1470
			ctx, -- 1470
			lampProg, -- 1470
			s, -- 1470
			ox, -- 1470
			oy -- 1470
		) -- 1470
	else -- 1470
		____isLowpoly_13 = self:drawM03PixelRoomAndWindow( -- 1471
			uiDraw, -- 1471
			uiArt, -- 1471
			uiGlow, -- 1471
			ctx, -- 1471
			s, -- 1471
			ox, -- 1471
			oy -- 1471
		) -- 1471
	end -- 1471
	local paintedRoomOk = ____isLowpoly_13 -- 1469
	if not paintedRoomOk then -- 1474
		local deskTopCol = isLowpoly and toColor(shadeSurface( -- 1475
			MING_MATERIALS.mingTimber.base, -- 1477
			vec3(-0.25, 0.9, -0.35), -- 1478
			0, -- 1479
			1, -- 1480
			lerpLightRig(TOWER_COLD_DAWN_LIGHT, TOWER_WEST_LAMP_LIGHT, lampProg), -- 1481
			MING_MATERIALS.mingTimber -- 1482
		)) or Color(86, 60, 42, 255) -- 1484
		local deskFrontCol = isLowpoly and toColor(shadeSurface( -- 1485
			MING_MATERIALS.mingTimberDark.base, -- 1487
			vec3(0, 0.1, -0.99), -- 1488
			-4, -- 1489
			1, -- 1490
			lerpLightRig(TOWER_COLD_DAWN_LIGHT, TOWER_WEST_LAMP_LIGHT, lampProg), -- 1491
			MING_MATERIALS.mingTimberDark -- 1492
		)) or Color(52, 36, 26, 255) -- 1494
		uiDraw:drawPolygon( -- 1495
			{ -- 1495
				Vec2(0, deskY - 120 * s), -- 1496
				Vec2(ctx.uiW, deskY - 120 * s), -- 1497
				Vec2(ctx.uiW, deskY + 42 * s), -- 1498
				Vec2(0, deskY + 42 * s) -- 1499
			}, -- 1499
			deskTopCol -- 1500
		) -- 1500
		uiDraw:drawRect( -- 1501
			Rect(0, 0, ctx.uiW, deskY - 118 * s), -- 1501
			deskFrontCol -- 1501
		) -- 1501
		local inkX = ox + ____exports.TOWER_SHOT_LAYOUT.inkstoneX * s -- 1502
		local inkY = oy + ____exports.TOWER_SHOT_LAYOUT.inkstoneY * s -- 1503
		uiDraw:drawPolygon( -- 1504
			{ -- 1504
				Vec2(inkX - 38 * s, inkY - 18 * s), -- 1505
				Vec2(inkX + 38 * s, inkY - 18 * s), -- 1506
				Vec2(inkX + 32 * s, inkY + 18 * s), -- 1507
				Vec2(inkX - 32 * s, inkY + 18 * s) -- 1508
			}, -- 1508
			Color(38, 44, 52, 255), -- 1509
			1.2, -- 1509
			Color(96, 106, 118, 185) -- 1509
		) -- 1509
	end -- 1509
	local lx = isLowpoly and ox + lerp(____exports.TOWER_SHOT_LAYOUT.lampDeskX, ____exports.TOWER_SHOT_LAYOUT.lampWindowX, lampProg) * s or ox + ____exports.TOWER_SHOT_LAYOUT.lampDeskX * s -- 1513
	local ly = isLowpoly and oy + (lerp(____exports.TOWER_SHOT_LAYOUT.lampDeskY, ____exports.TOWER_SHOT_LAYOUT.lampWindowY, lampProg) + math.sin(math.pi * lampProg) * 34) * s or oy + ____exports.TOWER_SHOT_LAYOUT.lampDeskY * s -- 1516
	local lampWarmth = isLowpoly and 0.45 + 0.55 * lampProg or 0.92 -- 1519
	if not paintedRoomOk then -- 1520
		self:drawMingLantern( -- 1521
			uiInkDraw, -- 1521
			uiGlow, -- 1521
			lx, -- 1521
			ly, -- 1521
			1.02 * s, -- 1521
			1, -- 1521
			lampWarmth -- 1521
		) -- 1521
	elseif isLowpoly then -- 1522
		local moveVis = lampProg < 0.92 and 1 - smoothstep(0.75, 0.96, lampProg) or 0 -- 1524
		if moveVis > 0.03 then -- 1525
			self:drawMingLantern( -- 1526
				uiInkDraw, -- 1526
				uiGlow, -- 1526
				lx, -- 1526
				ly, -- 1526
				0.92 * s, -- 1526
				moveVis * 0.92, -- 1526
				lampWarmth -- 1526
			) -- 1526
		end -- 1526
		local flicker = 0.92 + 0.08 * math.sin(self.animTime * 7.2) -- 1528
		fillRadialGlow( -- 1529
			uiGlow, -- 1530
			lx, -- 1531
			ly + 4 * s, -- 1532
			118 * s * flicker * (0.65 + 0.45 * lampProg), -- 1533
			118 * s * flicker * (0.65 + 0.45 * lampProg), -- 1534
			Color( -- 1535
				250, -- 1535
				208, -- 1535
				132, -- 1535
				math.floor((78 + 56 * lampProg) * flicker + 0.5) -- 1535
			), -- 1535
			Color(228, 162, 74, 0), -- 1536
			16 -- 1537
		) -- 1537
	else -- 1537
		local flicker = 0.92 + 0.08 * math.sin(self.animTime * 6.8) -- 1541
		fillRadialGlow( -- 1542
			uiGlow, -- 1543
			ox + 266 * s, -- 1544
			oy + 272 * s, -- 1545
			148 * s * flicker, -- 1546
			138 * s * flicker, -- 1547
			Color( -- 1548
				252, -- 1548
				212, -- 1548
				138, -- 1548
				math.floor(88 * flicker + 0.5) -- 1548
			), -- 1548
			Color(232, 168, 76, 0), -- 1549
			16 -- 1550
		) -- 1550
	end -- 1550
	if isLowpoly and lampProg > 0.04 then -- 1555
		local beamA = math.floor(62 * lampProg + 0.5) -- 1556
		fillGradQuad( -- 1557
			uiGlow, -- 1558
			lx + 10 * s, -- 1559
			ly + 30 * s, -- 1559
			Color(248, 206, 134, beamA), -- 1559
			lx + 10 * s, -- 1560
			ly - 32 * s, -- 1560
			Color( -- 1560
				248, -- 1560
				206, -- 1560
				134, -- 1560
				math.floor(beamA * 0.72 + 0.5) -- 1560
			), -- 1560
			ox + (____exports.TOWER_SHOT_LAYOUT.bookX + ____exports.TOWER_SHOT_LAYOUT.bookW * 0.92) * s, -- 1561
			oy + (____exports.TOWER_SHOT_LAYOUT.row2Y - 58) * s, -- 1561
			Color(242, 198, 124, 0), -- 1561
			ox + (____exports.TOWER_SHOT_LAYOUT.bookX + ____exports.TOWER_SHOT_LAYOUT.bookW * 0.85) * s, -- 1562
			oy + (____exports.TOWER_SHOT_LAYOUT.row1Y + 48) * s, -- 1562
			Color(242, 198, 124, 0) -- 1562
		) -- 1562
	end -- 1562
	local bookReveal = smoothstep(____exports.TOWER_ENDING_TIMINGS.indoorCutSec, 1.85, t) -- 1567
	if bookReveal > 0.02 then -- 1568
		self:drawRegisterBook( -- 1569
			uiDraw, -- 1569
			uiInkDraw, -- 1569
			uiArt, -- 1569
			uiGlow, -- 1569
			ctx, -- 1569
			route, -- 1569
			bookReveal, -- 1569
			lampProg, -- 1569
			s, -- 1569
			ox, -- 1569
			oy -- 1569
		) -- 1569
	end -- 1569
	self:drawDeskPropsAndBowl( -- 1573
		uiDraw, -- 1573
		uiInkDraw, -- 1573
		uiArt, -- 1573
		uiGlow, -- 1573
		ctx, -- 1573
		route, -- 1573
		s, -- 1573
		ox, -- 1573
		oy -- 1573
	) -- 1573
end -- 1452
function TowerEndingsPlugin.prototype.drawF03LowpolyRoomAndWindow(self, uiDraw, uiArt, uiGlow, ctx, lampProg, s, ox, oy) -- 1576
	local scaleCover = math.max(ctx.uiW / 960, ctx.uiH / 540) -- 1586
	local imgW = 960 * scaleCover -- 1587
	local imgH = 540 * scaleCover -- 1588
	local placedCold = uiArt:tryPlacePath( -- 1589
		"assets/art/cg_tower_desk_cold.png", -- 1590
		"fe05_f03_bg_cold", -- 1591
		ctx.uiW * 0.5, -- 1592
		ctx.uiH * 0.5, -- 1593
		imgW, -- 1594
		imgH, -- 1595
		{ -- 1596
			anchorX = 0.5, -- 1597
			anchorY = 0.5, -- 1598
			color = Color( -- 1599
				math.floor(212 + 43 * lampProg + 0.5), -- 1600
				math.floor(220 + 22 * lampProg + 0.5), -- 1601
				math.floor(238 - 36 * lampProg + 0.5), -- 1602
				255 -- 1603
			), -- 1603
			opacity = 1, -- 1605
			smooth = true, -- 1606
			layer = -8 -- 1607
		} -- 1607
	) -- 1607
	if placedCold then -- 1610
		if lampProg > 0.02 then -- 1612
			local wx = ox + ____exports.TOWER_SHOT_LAYOUT.westWindowX * s -- 1613
			local wy = oy + ____exports.TOWER_SHOT_LAYOUT.westWindowY * s -- 1614
			local ww = ____exports.TOWER_SHOT_LAYOUT.westWindowW * s -- 1615
			fillRadialGlow( -- 1616
				uiGlow, -- 1617
				wx + ww * 0.58, -- 1617
				wy + 22 * s, -- 1617
				580 * s, -- 1618
				420 * s, -- 1618
				Color( -- 1619
					248, -- 1619
					198, -- 1619
					122, -- 1619
					math.floor(92 * lampProg + 0.5) -- 1619
				), -- 1619
				Color(216, 152, 68, 0), -- 1620
				20 -- 1621
			) -- 1621
		end -- 1621
		return true -- 1624
	end -- 1624
	local light = lerpLightRig(TOWER_COLD_DAWN_LIGHT, TOWER_WEST_LAMP_LIGHT, lampProg) -- 1628
	local wallTop = lerpRGBA( -- 1629
		rgba(18, 24, 38, 255), -- 1629
		rgba(46, 36, 28, 255), -- 1629
		lampProg -- 1629
	) -- 1629
	local wallBot = lerpRGBA( -- 1630
		rgba(12, 16, 26, 255), -- 1630
		rgba(28, 22, 20, 255), -- 1630
		lampProg -- 1630
	) -- 1630
	fillVGradRect( -- 1631
		uiDraw, -- 1631
		0, -- 1631
		0, -- 1631
		ctx.uiW, -- 1631
		ctx.uiH, -- 1631
		toColor(wallBot), -- 1631
		toColor(wallTop) -- 1631
	) -- 1631
	local wx = ox + ____exports.TOWER_SHOT_LAYOUT.westWindowX * s -- 1632
	local wy = oy + ____exports.TOWER_SHOT_LAYOUT.westWindowY * s -- 1633
	local ww = ____exports.TOWER_SHOT_LAYOUT.westWindowW * s -- 1634
	local wh = ____exports.TOWER_SHOT_LAYOUT.westWindowH * s -- 1635
	fillVGradRect( -- 1636
		uiDraw, -- 1636
		wx, -- 1636
		wy, -- 1636
		ww, -- 1636
		wh, -- 1636
		Color(34, 44, 62, 255), -- 1636
		Color(16, 24, 40, 255) -- 1636
	) -- 1636
	local sillCol = shadeSurface( -- 1637
		MING_MATERIALS.mingStoneStep.base, -- 1637
		vec3(0, 0.94, -0.34), -- 1637
		6, -- 1637
		1, -- 1637
		light, -- 1637
		MING_MATERIALS.mingStoneStep -- 1637
	) -- 1637
	uiDraw:drawRect( -- 1638
		Rect(wx - 12 * s, wy - 14 * s, ww + 24 * s, 18 * s), -- 1638
		toColor(sillCol) -- 1638
	) -- 1638
	return false -- 1639
end -- 1576
function TowerEndingsPlugin.prototype.drawM03PixelRoomAndWindow(self, uiDraw, uiArt, uiGlow, ctx, s, ox, oy) -- 1642
	local scaleCover = math.max(ctx.uiW / 960, ctx.uiH / 540) -- 1651
	local imgW = 960 * scaleCover -- 1652
	local imgH = 540 * scaleCover -- 1653
	local placedWarm = uiArt:tryPlacePath( -- 1654
		"assets/art/cg_tower_desk_warm.png", -- 1655
		"fe05_m03_bg_warm", -- 1656
		ctx.uiW * 0.5, -- 1657
		ctx.uiH * 0.5, -- 1658
		imgW, -- 1659
		imgH, -- 1660
		{ -- 1661
			anchorX = 0.5, -- 1662
			anchorY = 0.5, -- 1663
			opacity = 1, -- 1664
			smooth = true, -- 1665
			layer = -8 -- 1666
		} -- 1666
	) -- 1666
	if placedWarm then -- 1669
		fillRadialGlow( -- 1670
			uiGlow, -- 1671
			ox + 260 * s, -- 1671
			oy + 416 * s, -- 1671
			520 * s, -- 1672
			360 * s, -- 1672
			Color(246, 202, 134, 62), -- 1673
			Color(220, 158, 76, 0), -- 1674
			20 -- 1675
		) -- 1675
		return true -- 1677
	end -- 1677
	fillVGradRect( -- 1680
		uiDraw, -- 1681
		0, -- 1681
		0, -- 1681
		ctx.uiW, -- 1681
		ctx.uiH, -- 1681
		Color(26, 21, 20, 255), -- 1682
		Color(46, 36, 30, 255) -- 1683
	) -- 1683
	local groupX = ox + 210 * s -- 1685
	local groupY = oy + 300 * s -- 1686
	uiArt:tryPlace( -- 1687
		"soldier_idle", -- 1687
		"fe05_m03_room_soldier", -- 1687
		groupX - 38 * s, -- 1687
		groupY, -- 1687
		118 * s, -- 1687
		166 * s, -- 1687
		{facing = 1, opacity = 0.9, layer = 1} -- 1687
	) -- 1687
	uiArt:tryPlace( -- 1690
		"child_idle", -- 1690
		"fe05_m03_room_child", -- 1690
		groupX + 42 * s, -- 1690
		groupY, -- 1690
		78 * s, -- 1690
		106 * s, -- 1690
		{facing = 1, opacity = 0.92, layer = 1} -- 1690
	) -- 1690
	return false -- 1693
end -- 1642
function TowerEndingsPlugin.prototype.drawRegisterBook(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, route, reveal, lampProg, s, ox, oy) -- 1696
	local t = self.seqElapsed -- 1709
	local bx = ox + ____exports.TOWER_SHOT_LAYOUT.bookX * s -- 1710
	local by = oy + ____exports.TOWER_SHOT_LAYOUT.bookY * s -- 1711
	local bw = ____exports.TOWER_SHOT_LAYOUT.bookW * s -- 1712
	local bh = ____exports.TOWER_SHOT_LAYOUT.bookH * s -- 1713
	local midX = bx + bw * 0.5 -- 1714
	local midY = by + bh * 0.5 -- 1715
	uiDraw:drawRect( -- 1718
		Rect(bx - 6 * s, by - 8 * s, bw + 14 * s, bh + 10 * s), -- 1718
		Color( -- 1718
			10, -- 1718
			11, -- 1718
			16, -- 1718
			math.floor(108 * reveal + 0.5) -- 1718
		) -- 1718
	) -- 1718
	uiDraw:drawRect( -- 1719
		Rect(bx - 12 * s, by + 12 * s, 15 * s, bh - 24 * s), -- 1719
		Color( -- 1719
			32, -- 1719
			46, -- 1719
			62, -- 1719
			math.floor(235 * reveal + 0.5) -- 1719
		), -- 1719
		1, -- 1719
		Color( -- 1719
			86, -- 1719
			104, -- 1719
			124, -- 1719
			math.floor(165 * reveal + 0.5) -- 1719
		) -- 1719
	) -- 1719
	if not uiArt:tryPlace( -- 1722
		"ink_song_paper", -- 1722
		"fe05_registry_paper", -- 1722
		midX, -- 1722
		midY, -- 1722
		bw, -- 1722
		bh, -- 1722
		{opacity = 0.98 * reveal, layer = 1} -- 1722
	) then -- 1722
		uiDraw:drawRect( -- 1723
			Rect(bx, by, bw, bh), -- 1724
			toColor( -- 1725
				PALETTE.xuanPaper, -- 1725
				math.floor(248 * reveal + 0.5) -- 1725
			), -- 1725
			1, -- 1726
			toColor( -- 1727
				PALETTE.silkDim, -- 1727
				math.floor(180 * reveal + 0.5) -- 1727
			) -- 1727
		) -- 1727
	end -- 1727
	local paperWarm = route == "child" and 0.18 + 0.82 * lampProg or 0.72 -- 1732
	fillRadialGlow( -- 1733
		uiGlow, -- 1734
		bx + bw * 0.34, -- 1734
		by + bh * 0.48, -- 1734
		bw * 0.58, -- 1735
		bh * 0.52, -- 1735
		Color( -- 1736
			246, -- 1736
			214, -- 1736
			156, -- 1736
			math.floor(44 * paperWarm * reveal + 0.5) -- 1736
		), -- 1736
		Color(238, 198, 128, 0), -- 1737
		16 -- 1738
	) -- 1738
	local padX = 44 * s -- 1742
	local padY = 32 * s -- 1743
	local inX = bx + padX -- 1744
	local inY = by + padY -- 1745
	local inW = bw - padX * 2 -- 1746
	local inH = bh - padY * 2 -- 1747
	local redSilk = toColor( -- 1748
		PALETTE.rouge, -- 1748
		math.floor(132 * reveal + 0.5) -- 1748
	) -- 1748
	local redFaint = toColor( -- 1749
		PALETTE.rouge, -- 1749
		math.floor(70 * reveal + 0.5) -- 1749
	) -- 1749
	uiInkDraw:drawRect( -- 1750
		Rect(inX, inY, inW, inH), -- 1750
		Color(0, 0, 0, 0), -- 1750
		1, -- 1750
		redSilk -- 1750
	) -- 1750
	uiInkDraw:drawRect( -- 1751
		Rect(inX + 4 * s, inY + 4 * s, inW - 8 * s, inH - 8 * s), -- 1751
		Color(0, 0, 0, 0), -- 1751
		0.6, -- 1751
		redFaint -- 1751
	) -- 1751
	local headY = inY + inH - 28 * s -- 1754
	ctx.texts:put( -- 1755
		"md", -- 1755
		"北塔值夜收籍 · 末页", -- 1755
		inX + 18 * s, -- 1755
		headY, -- 1755
		toColor(PALETTE.xuanInk), -- 1755
		0, -- 1755
		0.5, -- 1755
		"Left", -- 1755
		2.2, -- 1755
		0.96 * reveal, -- 1755
		0 -- 1755
	) -- 1755
	ctx.texts:put( -- 1756
		"xs", -- 1756
		"宁村北塔", -- 1756
		inX + inW - 18 * s, -- 1756
		headY, -- 1756
		toColor(PALETTE.xuanInkSub), -- 1756
		1, -- 1756
		0.5, -- 1756
		"Right", -- 1756
		1.8, -- 1756
		0.8 * reveal, -- 1756
		0 -- 1756
	) -- 1756
	uiInkDraw:drawSegment( -- 1757
		Vec2(inX + 14 * s, headY - 22 * s), -- 1757
		Vec2(inX + inW - 14 * s, headY - 22 * s), -- 1757
		0.9, -- 1757
		redSilk -- 1757
	) -- 1757
	local row1Y = oy + ____exports.TOWER_SHOT_LAYOUT.row1Y * s -- 1760
	local row1SubY = oy + ____exports.TOWER_SHOT_LAYOUT.row1SubY * s -- 1761
	local r1Prog = smoothstep(____exports.TOWER_ENDING_TIMINGS.row1StartSec, ____exports.TOWER_ENDING_TIMINGS.row1EndSec, t) -- 1762
	ctx.texts:put( -- 1763
		"sm", -- 1763
		"肆拾壹", -- 1763
		inX + 18 * s, -- 1763
		row1Y, -- 1763
		toColor(PALETTE.rouge), -- 1763
		0, -- 1763
		0.5, -- 1763
		"Left", -- 1763
		1, -- 1763
		0.94 * reveal, -- 1763
		0 -- 1763
	) -- 1763
	if r1Prog > 0.02 then -- 1764
		ctx.texts:put( -- 1765
			"md", -- 1765
			joinPrefixTokens(ROW1_TOKENS, r1Prog), -- 1765
			inX + 96 * s, -- 1765
			row1Y, -- 1765
			toColor(PALETTE.xuanInk), -- 1765
			0, -- 1765
			0.5, -- 1765
			"Left", -- 1765
			1.6, -- 1765
			0.96 * math.min(1, r1Prog * 1.4), -- 1765
			0 -- 1765
		) -- 1765
	end -- 1765
	if r1Prog > 0.65 then -- 1767
		local subA = smoothstep(0.65, 1, r1Prog) * reveal -- 1768
		local subText = route == "child" and "怀黄铜指南针、手书一纸；守城戍卒周戍所托。" or "与守城戍卒同行抵塔，安然入室。" -- 1769
		ctx.texts:put( -- 1772
			"xs", -- 1772
			subText, -- 1772
			inX + 96 * s, -- 1772
			row1SubY, -- 1772
			toColor(PALETTE.xuanInkSub), -- 1772
			0, -- 1772
			0.5, -- 1772
			"Left", -- 1772
			0.6, -- 1772
			0.88 * subA, -- 1772
			0 -- 1772
		) -- 1772
	end -- 1772
	uiInkDraw:drawSegment( -- 1774
		Vec2(inX + 16 * s, row1SubY - 24 * s), -- 1774
		Vec2(inX + inW - 16 * s, row1SubY - 24 * s), -- 1774
		0.7, -- 1774
		redFaint -- 1774
	) -- 1774
	local row2Y = oy + ____exports.TOWER_SHOT_LAYOUT.row2Y * s -- 1777
	local row2SubY = oy + ____exports.TOWER_SHOT_LAYOUT.row2SubY * s -- 1778
	ctx.texts:put( -- 1779
		"sm", -- 1779
		"肆拾贰", -- 1779
		inX + 18 * s, -- 1779
		row2Y, -- 1779
		toColor(PALETTE.rouge), -- 1779
		0, -- 1779
		0.5, -- 1779
		"Left", -- 1779
		1, -- 1779
		0.94 * reveal, -- 1779
		0 -- 1779
	) -- 1779
	if route == "child" then -- 1781
		local lineA = math.floor((105 + 55 * lampProg) * reveal + 0.5) -- 1783
		uiInkDraw:drawSegment( -- 1784
			Vec2(inX + 96 * s, row2Y - 9 * s), -- 1785
			Vec2(inX + inW - 26 * s, row2Y - 9 * s), -- 1786
			1, -- 1787
			toColor(PALETTE.xuanInkSub, lineA) -- 1788
		) -- 1788
	else -- 1788
		local r2Prog = smoothstep(4.6, 5.55, t) -- 1792
		if r2Prog <= 0.02 then -- 1793
			uiInkDraw:drawSegment( -- 1794
				Vec2(inX + 96 * s, row2Y - 9 * s), -- 1795
				Vec2(inX + inW - 26 * s, row2Y - 9 * s), -- 1796
				0.9, -- 1797
				toColor( -- 1798
					PALETTE.xuanInkSub, -- 1798
					math.floor(105 * reveal + 0.5) -- 1798
				) -- 1798
			) -- 1798
		else -- 1798
			ctx.texts:put( -- 1801
				"md", -- 1801
				joinPrefixTokens(ROW2_SOLDIER_TOKENS, r2Prog), -- 1801
				inX + 96 * s, -- 1801
				row2Y, -- 1801
				toColor(PALETTE.xuanInk), -- 1801
				0, -- 1801
				0.5, -- 1801
				"Left", -- 1801
				1.6, -- 1801
				0.96 * math.min(1, r2Prog * 1.4), -- 1801
				0 -- 1801
			) -- 1801
			if r2Prog > 0.65 then -- 1802
				local subA = smoothstep(0.65, 1, r2Prog) * reveal -- 1803
				ctx.texts:put( -- 1804
					"xs", -- 1804
					"守城戍卒亲口报出姓名，两人俱安。", -- 1804
					inX + 96 * s, -- 1804
					row2SubY, -- 1804
					toColor(PALETTE.xuanInkSub), -- 1804
					0, -- 1804
					0.5, -- 1804
					"Left", -- 1804
					0.6, -- 1804
					0.88 * subA, -- 1804
					0 -- 1804
				) -- 1804
			end -- 1804
		end -- 1804
	end -- 1804
	uiInkDraw:drawSegment( -- 1808
		Vec2(inX + 16 * s, row2SubY - 24 * s), -- 1808
		Vec2(inX + inW - 16 * s, row2SubY - 24 * s), -- 1808
		0.7, -- 1808
		redFaint -- 1808
	) -- 1808
	local colophonA = smoothstep(6.7, 7.6, t) * reveal -- 1811
	if colophonA > 0.02 then -- 1812
		local signY = inY + 34 * s -- 1813
		ctx.texts:put( -- 1814
			"banner", -- 1814
			"向西守望", -- 1814
			midX - 24 * s, -- 1814
			signY, -- 1814
			toColor(PALETTE.xuanInk), -- 1814
			0.5, -- 1814
			0.5, -- 1814
			"Center", -- 1814
			6, -- 1814
			0.88 * colophonA, -- 1814
			0 -- 1814
		) -- 1814
	end -- 1814
	self:drawGuardBrushHand( -- 1818
		uiInkDraw, -- 1818
		uiArt, -- 1818
		route, -- 1818
		s, -- 1818
		ox, -- 1818
		oy -- 1818
	) -- 1818
end -- 1696
function TowerEndingsPlugin.prototype.drawGuardBrushHand(self, uiInkDraw, uiArt, route, s, ox, oy) -- 1821
	local t = self.seqElapsed -- 1829
	local hoverX = ox + ____exports.TOWER_SHOT_LAYOUT.brushHoverTipX * s -- 1830
	local hoverY = oy + ____exports.TOWER_SHOT_LAYOUT.brushHoverTipY * s -- 1831
	local row1X0 = hoverX -- 1832
	local row1X1 = hoverX + 142 * s -- 1833
	local row1Y = oy + ____exports.TOWER_SHOT_LAYOUT.row1Y * s -- 1834
	local tipX = hoverX -- 1836
	local tipY = hoverY -- 1837
	local alpha = 0 -- 1838
	local lifted = 0 -- 1839
	if t >= 2 and t < ____exports.TOWER_ENDING_TIMINGS.row1EndSec then -- 1841
		local k = smoothstep(____exports.TOWER_ENDING_TIMINGS.row1StartSec, ____exports.TOWER_ENDING_TIMINGS.row1EndSec, t) -- 1843
		tipX = lerp(row1X0, row1X1, k) -- 1844
		tipY = row1Y + math.sin(k * math.pi * 6) * 3.5 * s -- 1845
		alpha = smoothstep(2, 2.2, t) -- 1846
		lifted = (1 - smoothstep(2.12, 2.22, t)) * 12 * s -- 1847
	elseif t >= ____exports.TOWER_ENDING_TIMINGS.row1EndSec and t < ____exports.TOWER_ENDING_TIMINGS.pivotEndSec then -- 1848
		local moveK = smoothstep(____exports.TOWER_ENDING_TIMINGS.row1EndSec, 3.6, t) -- 1850
		tipX = lerp(row1X1, hoverX, moveK) -- 1851
		tipY = lerp(row1Y, hoverY, moveK) -- 1852
		alpha = 1 -- 1853
		lifted = 9 * s + math.sin(self.animTime * 2.4) * 1.2 * s -- 1854
	elseif route == "child" and t >= ____exports.TOWER_ENDING_TIMINGS.pivotEndSec and t < 4.95 then -- 1855
		local outK = smoothstep(____exports.TOWER_ENDING_TIMINGS.pivotEndSec, 4.95, t) -- 1857
		tipX = hoverX + outK * 140 * s -- 1858
		tipY = hoverY + outK * 46 * s -- 1859
		lifted = (9 + outK * 28) * s -- 1860
		alpha = 1 - outK -- 1861
	elseif route == "soldier" and t >= ____exports.TOWER_ENDING_TIMINGS.pivotEndSec and t < 6.05 then -- 1862
		if t < 4.6 then -- 1864
			local dipK = smoothstep(____exports.TOWER_ENDING_TIMINGS.pivotEndSec, 4.6, t) -- 1865
			tipX = hoverX -- 1866
			tipY = hoverY -- 1867
			lifted = lerp(9 * s, 0, dipK) -- 1868
			alpha = 1 -- 1869
		elseif t < 5.55 then -- 1870
			local wK = smoothstep(4.6, 5.55, t) -- 1871
			tipX = lerp(hoverX, hoverX + 216 * s, wK) -- 1872
			tipY = hoverY - 2 * s + math.sin(wK * math.pi * 8) * 3.2 * s -- 1873
			lifted = 0 -- 1874
			alpha = 1 -- 1875
		else -- 1875
			local outK = smoothstep(5.55, 6.05, t) -- 1877
			tipX = hoverX + 216 * s + outK * 115 * s -- 1878
			tipY = hoverY + outK * 52 * s -- 1879
			lifted = outK * 24 * s -- 1880
			alpha = 1 - outK -- 1881
		end -- 1881
	end -- 1881
	if alpha <= 0.02 then -- 1885
		return -- 1886
	end -- 1886
	local a = math.floor(255 * clamp01(alpha) + 0.5) -- 1889
	local bx = tipX -- 1890
	local by = tipY + lifted -- 1891
	uiInkDraw:drawEllipse( -- 1893
		Vec2(tipX + 4 * s, tipY - 3 * s), -- 1893
		(5 + lifted * 0.22) * s, -- 1893
		2.8 * s, -- 1893
		Color( -- 1893
			20, -- 1893
			18, -- 1893
			16, -- 1893
			math.floor(78 * alpha + 0.5) -- 1893
		) -- 1893
	) -- 1893
	if uiArt:tryPlacePath( -- 1895
		"assets/art/cutscene_story_parts.clip|guard_brush_hand", -- 1896
		"fe05_guard_brush_hand", -- 1897
		bx, -- 1898
		by, -- 1899
		344 * s, -- 1900
		268 * s, -- 1901
		{ -- 1902
			anchorX = 0.03, -- 1903
			anchorY = 0.03, -- 1904
			opacity = clamp01(alpha), -- 1905
			smooth = true, -- 1906
			layer = 6 -- 1907
		} -- 1907
	) then -- 1907
		return -- 1910
	end -- 1910
	uiInkDraw:drawPolygon( -- 1913
		{ -- 1913
			Vec2(bx, by), -- 1914
			Vec2(bx + 15 * s, by - 4 * s), -- 1915
			Vec2(bx + 10 * s, by + 8 * s) -- 1916
		}, -- 1916
		Color(22, 22, 26, a) -- 1917
	) -- 1917
	uiInkDraw:drawSegment( -- 1918
		Vec2(bx + 12 * s, by + 2 * s), -- 1918
		Vec2(bx + 122 * s, by + 34 * s), -- 1918
		6.8 * s, -- 1918
		Color(142, 110, 74, a) -- 1918
	) -- 1918
end -- 1821
function TowerEndingsPlugin.prototype.drawDeskPropsAndBowl(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, route, s, ox, oy) -- 1921
	local t = self.seqElapsed -- 1932
	local ncX = ox + ____exports.TOWER_SHOT_LAYOUT.needleCaseDeskX * s -- 1933
	local ncY = oy + ____exports.TOWER_SHOT_LAYOUT.needleCaseDeskY * s -- 1934
	local bowlX = ox + ____exports.TOWER_SHOT_LAYOUT.bowlRimX * s -- 1935
	local bowlY = oy + ____exports.TOWER_SHOT_LAYOUT.bowlRimY * s -- 1936
	if route == "child" then -- 1938
		local propA = smoothstep(1.55, 2.05, t) -- 1939
		if propA > 0.02 then -- 1940
			self:drawNeedleCaseOnDesk( -- 1941
				uiDraw, -- 1941
				uiInkDraw, -- 1941
				uiArt, -- 1941
				ncX + 42 * s, -- 1941
				ncY - 22 * s, -- 1941
				s, -- 1941
				propA, -- 1941
				true -- 1941
			) -- 1941
		end -- 1941
		local noteReadA = smoothstep(1.65, 2.1, t) * (1 - smoothstep(3.65, 4.15, t)) -- 1943
		if noteReadA > 0.02 then -- 1944
			local cardX = ncX + 52 * s -- 1945
			local cardY = ncY + 72 * s -- 1946
			uiInkDraw:drawRect( -- 1947
				Rect(cardX - 118 * s, cardY - 30 * s, 236 * s, 60 * s), -- 1948
				toColor( -- 1949
					PALETTE.xuanPaper, -- 1949
					math.floor(238 * noteReadA + 0.5) -- 1949
				), -- 1949
				1, -- 1950
				toColor( -- 1951
					PALETTE.rouge, -- 1951
					math.floor(110 * noteReadA + 0.5) -- 1951
				) -- 1951
			) -- 1951
			ctx.texts:put( -- 1953
				"xs", -- 1953
				NEEDLE_NOTE_LINES[1], -- 1953
				cardX, -- 1953
				cardY + 10 * s, -- 1953
				toColor(PALETTE.xuanInk), -- 1953
				0.5, -- 1953
				0.5, -- 1953
				"Center", -- 1953
				0.6, -- 1953
				0.94 * noteReadA, -- 1953
				0 -- 1953
			) -- 1953
			ctx.texts:put( -- 1954
				"xs", -- 1954
				"—— " .. NEEDLE_NOTE_LINES[2], -- 1954
				cardX + 74 * s, -- 1954
				cardY - 12 * s, -- 1954
				toColor(PALETTE.xuanInkSub), -- 1954
				1, -- 1954
				0.5, -- 1954
				"Right", -- 1954
				0.8, -- 1954
				0.88 * noteReadA, -- 1954
				0 -- 1954
			) -- 1954
		end -- 1954
		local bowlK = smoothstep(4.35, 5.15, t) -- 1956
		if bowlK > 0.02 then -- 1957
			local bx = lerp(bowlX + 135 * s, bowlX, bowlK) -- 1958
			self:drawWarmPorcelainBowl( -- 1959
				uiDraw, -- 1959
				uiInkDraw, -- 1959
				uiArt, -- 1959
				uiGlow, -- 1959
				bx, -- 1959
				bowlY, -- 1959
				s, -- 1959
				bowlK, -- 1959
				false, -- 1959
				0 -- 1959
			) -- 1959
		end -- 1959
	else -- 1959
		local needleK = smoothstep(5.45, 6.15, t) -- 1962
		if needleK > 0.02 then -- 1963
			local ny = lerp(ncY + 26 * s, ncY - 22 * s, needleK) -- 1964
			self:drawNeedleCaseOnDesk( -- 1965
				uiDraw, -- 1965
				uiInkDraw, -- 1965
				uiArt, -- 1965
				ncX + 64 * s, -- 1965
				ny, -- 1965
				s, -- 1965
				needleK, -- 1965
				false -- 1965
			) -- 1965
		end -- 1965
		local bowlK = smoothstep(5.8, 6.65, t) -- 1967
		if bowlK > 0.02 then -- 1968
			local by = lerp(bowlY - 54 * s, bowlY, bowlK) -- 1969
			local handsK = smoothstep(5.95, 6.75, t) -- 1970
			self:drawWarmPorcelainBowl( -- 1971
				uiDraw, -- 1971
				uiInkDraw, -- 1971
				uiArt, -- 1971
				uiGlow, -- 1971
				bowlX, -- 1971
				by, -- 1971
				s, -- 1971
				bowlK, -- 1971
				true, -- 1971
				handsK -- 1971
			) -- 1971
		end -- 1971
		local cuffK = smoothstep(4.25, 4.85, t) -- 1974
		if cuffK > 0.02 then -- 1975
			drawPatchedCuff(uiInkDraw, uiGlow, { -- 1976
				wristX = ox + 116 * s, -- 1977
				wristY = oy + 168 * s, -- 1978
				angleRad = 0.06, -- 1979
				scale = 0.74 * s, -- 1980
				pose = "open", -- 1981
				opacity = 0.94 * cuffK, -- 1982
				stitchHighlight = 0.34, -- 1983
				warmth = 0.72, -- 1984
				uiArt = uiArt, -- 1985
				instanceKey = "fe05_m03_desk_cuff", -- 1986
				layer = 5 -- 1987
			}) -- 1987
		end -- 1987
	end -- 1987
end -- 1921
function TowerEndingsPlugin.prototype.drawNeedleCaseOnDesk(self, bgDraw, inkDraw, uiArt, cx, cy, s, alpha, withNote) -- 1994
	local a = math.floor(255 * clamp01(alpha) + 0.5) -- 2004
	bgDraw:drawEllipse( -- 2005
		Vec2(cx + 4 * s, cy - 32 * s), -- 2005
		44 * s, -- 2005
		12 * s, -- 2005
		Color( -- 2005
			10, -- 2005
			10, -- 2005
			14, -- 2005
			math.floor(130 * alpha + 0.5) -- 2005
		) -- 2005
	) -- 2005
	if not uiArt:tryPlacePath( -- 2006
		"assets/art/cutscene_cuff_rig.clip|needle_pouch_compass", -- 2007
		"fe05_desk_needle_pouch", -- 2008
		cx, -- 2009
		cy + 4 * s, -- 2010
		100 * s, -- 2011
		102 * s, -- 2012
		{ -- 2013
			anchorX = 0.5, -- 2014
			anchorY = 0.5, -- 2015
			angle = -10, -- 2016
			opacity = clamp01(alpha), -- 2017
			smooth = true, -- 2018
			layer = 5 -- 2019
		} -- 2019
	) then -- 2019
		inkDraw:drawPolygon( -- 2022
			{ -- 2022
				Vec2(cx - 32 * s, cy - 12 * s), -- 2023
				Vec2(cx + 26 * s, cy - 15 * s), -- 2024
				Vec2(cx + 30 * s, cy + 16 * s), -- 2025
				Vec2(cx - 28 * s, cy + 18 * s) -- 2026
			}, -- 2026
			Color(148, 124, 92, a), -- 2027
			1.3, -- 2027
			Color(88, 70, 50, a) -- 2027
		) -- 2027
	end -- 2027
	if withNote then -- 2030
		inkDraw:drawPolygon( -- 2031
			{ -- 2031
				Vec2(cx + 42 * s, cy - 18 * s), -- 2032
				Vec2(cx + 100 * s, cy - 12 * s), -- 2033
				Vec2(cx + 94 * s, cy + 24 * s), -- 2034
				Vec2(cx + 38 * s, cy + 18 * s) -- 2035
			}, -- 2035
			toColor(PALETTE.xuanPaper, a), -- 2036
			1, -- 2036
			toColor( -- 2036
				PALETTE.xuanInkSub, -- 2036
				math.floor(160 * alpha + 0.5) -- 2036
			) -- 2036
		) -- 2036
		inkDraw:drawSegment( -- 2037
			Vec2(cx + 50 * s, cy + 8 * s), -- 2037
			Vec2(cx + 84 * s, cy + 11 * s), -- 2037
			1.2 * s, -- 2037
			toColor( -- 2037
				PALETTE.xuanInk, -- 2037
				math.floor(170 * alpha + 0.5) -- 2037
			) -- 2037
		) -- 2037
		inkDraw:drawSegment( -- 2038
			Vec2(cx + 50 * s, cy - 2 * s), -- 2038
			Vec2(cx + 80 * s, cy + 1 * s), -- 2038
			1.2 * s, -- 2038
			toColor( -- 2038
				PALETTE.xuanInk, -- 2038
				math.floor(160 * alpha + 0.5) -- 2038
			) -- 2038
		) -- 2038
	end -- 2038
end -- 1994
function TowerEndingsPlugin.prototype.drawWarmPorcelainBowl(self, bgDraw, inkDraw, uiArt, glow, cx, cy, s, alpha, heldByTwoHands, handsK) -- 2043
	local op = clamp01(alpha) -- 2055
	bgDraw:drawEllipse( -- 2056
		Vec2(cx, cy - 46 * s), -- 2056
		64 * s, -- 2056
		14 * s, -- 2056
		Color( -- 2056
			8, -- 2056
			9, -- 2056
			14, -- 2056
			math.floor(138 * op + 0.5) -- 2056
		) -- 2056
	) -- 2056
	if not uiArt:tryPlacePath( -- 2057
		"assets/art/cutscene_story_parts.clip|porridge_bowl", -- 2058
		"fe05_desk_porridge_bowl", -- 2059
		cx, -- 2060
		cy - 4 * s, -- 2061
		162 * s, -- 2062
		124 * s, -- 2063
		{ -- 2064
			anchorX = 0.5, -- 2065
			anchorY = 0.5, -- 2066
			opacity = op, -- 2067
			smooth = true, -- 2068
			layer = 5 -- 2069
		} -- 2069
	) then -- 2069
		local a = math.floor(255 * op + 0.5) -- 2072
		inkDraw:drawEllipse( -- 2073
			Vec2(cx, cy + 8 * s), -- 2073
			64 * s, -- 2073
			21 * s, -- 2073
			Color(224, 218, 206, a) -- 2073
		) -- 2073
	end -- 2073
	local wi = 0 -- 2077
	do -- 2077
		wi = 0 -- 2078
		while wi < 4 do -- 2078
			local cyc = (self.animTime * 0.36 + wi * 0.25) % 1 -- 2079
			local sx = cx + (wi - 1.5) * 20 * s + math.sin(self.animTime * 1.4 + wi * 2.1) * (8 + cyc * 10) * s -- 2080
			local sy = cy + (24 + cyc * 58) * s -- 2081
			local sr = (18 + cyc * 24) * s -- 2082
			local wa = math.floor(math.sin(cyc * math.pi) * 34 * op + 0.5) -- 2083
			if wa > 2 then -- 2084
				fillRadialGlow( -- 2085
					glow, -- 2085
					sx, -- 2085
					sy, -- 2085
					sr, -- 2085
					sr * 1.35, -- 2085
					Color(246, 238, 224, wa), -- 2085
					Color(246, 238, 224, 0), -- 2085
					12 -- 2085
				) -- 2085
			end -- 2085
			wi = wi + 1 -- 2078
		end -- 2078
	end -- 2078
	if heldByTwoHands and handsK > 0.02 then -- 2090
		local liftY = (1 - handsK) * 36 * s -- 2091
		local handOp = clamp01(handsK * op) -- 2092
		uiArt:tryPlacePath( -- 2093
			"assets/art/cutscene_story_parts.clip|xiaoman_cup_hands", -- 2094
			"fe05_m03_xiaoman_cup_hands", -- 2095
			cx, -- 2096
			cy - 34 * s - liftY, -- 2097
			258 * s, -- 2098
			186 * s, -- 2099
			{ -- 2100
				anchorX = 0.5, -- 2101
				anchorY = 0.5, -- 2102
				opacity = handOp, -- 2103
				smooth = true, -- 2104
				layer = 6 -- 2105
			} -- 2105
		) -- 2105
	end -- 2105
end -- 2043
function TowerEndingsPlugin.prototype.drawMingLantern(self, draw, glow, cx, cy, scale, alpha, warmth) -- 2112
	local a = math.floor(255 * clamp01(alpha) + 0.5) -- 2121
	local flicker = 0.92 + 0.08 * math.sin(self.animTime * 7.2) -- 2122
	draw:drawSegment( -- 2124
		Vec2(cx - 10 * scale, cy + 28 * scale), -- 2124
		Vec2(cx, cy + 40 * scale), -- 2124
		1.8 * scale, -- 2124
		Color(88, 86, 82, a) -- 2124
	) -- 2124
	draw:drawSegment( -- 2125
		Vec2(cx + 10 * scale, cy + 28 * scale), -- 2125
		Vec2(cx, cy + 40 * scale), -- 2125
		1.8 * scale, -- 2125
		Color(88, 86, 82, a) -- 2125
	) -- 2125
	draw:drawRect( -- 2127
		Rect(cx - 17 * scale, cy + 22 * scale, 34 * scale, 7 * scale), -- 2127
		Color(62, 46, 34, a), -- 2127
		1, -- 2127
		Color(118, 92, 66, a) -- 2127
	) -- 2127
	draw:drawRect( -- 2128
		Rect(cx - 18 * scale, cy - 26 * scale, 36 * scale, 8 * scale), -- 2128
		Color(62, 46, 34, a), -- 2128
		1, -- 2128
		Color(118, 92, 66, a) -- 2128
	) -- 2128
	draw:drawRect( -- 2130
		Rect(cx - 14 * scale, cy - 18 * scale, 28 * scale, 40 * scale), -- 2131
		Color( -- 2132
			238, -- 2132
			198, -- 2132
			132, -- 2132
			math.floor(230 * alpha * (0.75 + 0.25 * warmth) + 0.5) -- 2132
		), -- 2132
		1.4 * scale, -- 2133
		Color(94, 70, 48, a) -- 2134
	) -- 2134
	draw:drawSegment( -- 2136
		Vec2(cx, cy - 18 * scale), -- 2136
		Vec2(cx, cy + 22 * scale), -- 2136
		1.1 * scale, -- 2136
		Color( -- 2136
			94, -- 2136
			70, -- 2136
			48, -- 2136
			math.floor(150 * alpha + 0.5) -- 2136
		) -- 2136
	) -- 2136
	draw:drawEllipse( -- 2137
		Vec2(cx, cy + 2 * scale), -- 2137
		4.6 * scale * flicker, -- 2137
		8.5 * scale * flicker, -- 2137
		Color(255, 244, 212, a) -- 2137
	) -- 2137
	fillRadialGlow( -- 2139
		glow, -- 2140
		cx, -- 2140
		cy + 2 * scale, -- 2140
		94 * scale * flicker * (0.75 + 0.35 * warmth), -- 2141
		94 * scale * flicker * (0.75 + 0.35 * warmth), -- 2142
		Color( -- 2143
			250, -- 2143
			208, -- 2143
			132, -- 2143
			math.floor(128 * alpha * warmth + 0.5) -- 2143
		), -- 2143
		Color(228, 162, 74, 0), -- 2144
		16 -- 2145
	) -- 2145
end -- 2112
function TowerEndingsPlugin.prototype.drawDialogueSubtitle(self, uiDraw, uiInkDraw, uiArt, ctx, route, s, barH) -- 2149
	local line = self.lastSubtitle -- 2158
	if line ~= "" then -- 2159
		local cy = barH + 42 * s -- 2160
		local isSpoken = line == F03_DIALOGUE or line == M03_DIALOGUE -- 2161
		if isSpoken then -- 2162
			local sp = line == F03_DIALOGUE and "xiaoman" or "zhoushu" -- 2163
			local who = line == F03_DIALOGUE and "小满" or "周戍" -- 2164
			drawCinematicDialoguePanel( -- 2165
				uiDraw, -- 2165
				uiInkDraw, -- 2165
				nil, -- 2165
				uiArt, -- 2165
				ctx.texts, -- 2165
				{ -- 2165
					speaker = sp, -- 2166
					who = who, -- 2167
					text = line, -- 2168
					alpha = 0.98, -- 2169
					elapsed = 0.4, -- 2170
					cx = ctx.uiW * 0.5, -- 2171
					cy = cy, -- 2172
					maxW = math.min(ctx.uiW - 80 * s, 720 * s), -- 2173
					slotPrefix = "fe05_spoken", -- 2174
					pulsePhase = self.animTime -- 2175
				} -- 2175
			) -- 2175
		else -- 2175
			local stripW = math.min(ctx.uiW - 120 * s, 720 * s) -- 2178
			drawSilkVeil( -- 2179
				uiDraw, -- 2179
				uiArt, -- 2179
				"fe05_sub_veil", -- 2179
				ctx.uiW * 0.5, -- 2179
				cy, -- 2179
				stripW, -- 2179
				44 * s, -- 2179
				PALETTE.inkWash, -- 2179
				0.8, -- 2179
				3 -- 2179
			) -- 2179
			drawHairline( -- 2180
				uiInkDraw, -- 2180
				uiArt, -- 2180
				"fe05_sub_hair", -- 2180
				ctx.uiW * 0.5, -- 2180
				cy + 19 * s, -- 2180
				stripW * 0.68, -- 2180
				PALETTE.silkDim, -- 2180
				0.5, -- 2180
				true, -- 2180
				4 -- 2180
			) -- 2180
			ctx.texts:put( -- 2181
				"sm", -- 2182
				line, -- 2183
				ctx.uiW * 0.5, -- 2184
				cy - 1 * s, -- 2185
				toColor(PALETTE.textBright), -- 2186
				0.5, -- 2187
				0.5, -- 2188
				"Center", -- 2189
				1, -- 2190
				0.96, -- 2191
				0.08 -- 2192
			) -- 2192
		end -- 2192
	end -- 2192
	if ctx.view.assistHintsEnabled and self.confirmReady then -- 2198
		local rawHint = route == "child" and "按 E 收页 · 尾声与史话   ·   Esc 暂歇" or "团圆尾声   ·   按 E 收页与史话   ·   Esc 暂歇" -- 2199
		local hint = getActiveTarget():adaptHintSentence(rawHint, ctx.input.inputMode, ctx.input.gamepadLayout) -- 2202
		ctx.texts:put( -- 2203
			"xs", -- 2203
			hint, -- 2203
			ctx.uiW * 0.5, -- 2203
			barH * 0.5, -- 2203
			toColor(PALETTE.textMid), -- 2203
			0.5, -- 2203
			0.5, -- 2203
			"Center", -- 2203
			1.4, -- 2203
			0.88, -- 2203
			0.08 -- 2203
		) -- 2203
	end -- 2203
end -- 2149
function ____exports.createTowerEndingsPlugin() -- 2208
	return __TS__New(____exports.TowerEndingsPlugin) -- 2209
end -- 2208
--- 供 M2 接线或独立验收脚本一键挂载（按 id 幂等覆盖）
function ____exports.attachTowerEndingsPlugin(fe) -- 2213
	local plugin = __TS__New(____exports.TowerEndingsPlugin) -- 2214
	fe:registerPlugin(plugin) -- 2215
	return plugin -- 2216
end -- 2213
return ____exports -- 2213
