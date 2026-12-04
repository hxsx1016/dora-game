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
	if not active then -- 315
		return "idle" -- 317
	end -- 317
	if seqElapsed < ____exports.TOWER_ENDING_TIMINGS.doorOpenSec then -- 317
		return "porch_knock" -- 320
	end -- 320
	if seqElapsed < ____exports.TOWER_ENDING_TIMINGS.indoorCutSec then -- 320
		return "door_open" -- 323
	end -- 323
	if seqElapsed < ____exports.TOWER_ENDING_TIMINGS.pivotStartSec then -- 323
		return "book_row1" -- 326
	end -- 326
	if seqElapsed < ____exports.TOWER_ENDING_TIMINGS.pivotEndSec then -- 326
		return "pivot_hover" -- 329
	end -- 329
	if seqElapsed < ____exports.TOWER_ENDING_TIMINGS.divergeEndSec then -- 329
		return "diverge_action" -- 332
	end -- 332
	return "ending_hold" -- 334
end -- 315
--- 将字符切片数组按进度拼接为前 n 段（避免 Lua 字节切片截断 UTF-8 汉字）
local function joinPrefixTokens(tokens, progress) -- 338
	if progress <= 0 or #tokens == 0 then -- 338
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
	if v ~= nil and type(v) == "table" then -- 354
		return v -- 356
	end -- 356
	return nil -- 358
end -- 354
--- 描边椭圆（Dora DrawNode.drawEllipse 仅支持填充，描边用等分折线保证锐利清晰）
local function strokeEllipse(draw, cx, cy, rx, ry, width, color, segments) -- 362
	if segments == nil then -- 362
		segments = 24 -- 370
	end -- 370
	if rx <= 0.5 or ry <= 0.5 or width <= 0.05 then -- 370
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
	if self.rehearsalActive then -- 434
		return self.rehearsalRoute -- 436
	end -- 436
	if view.storyRoute == "soldier" then -- 436
		return "soldier" -- 439
	end -- 439
	if view.storyRoute == "child" then -- 439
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
	if storyRec ~= nil and storyRec.ending == "reunion" then -- 446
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
	if not keepIndoorDoorOpen then -- 460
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
	if contract ~= nil then -- 485
		contract:enterRehearsal(tag) -- 487
		contract:setMockRoute(route) -- 488
	end -- 488
	local isIndoor = (opts and opts.indoorRetry) == true -- 490
	self.sessionId = self.sessionId + 1 -- 491
	self:clearSequenceState(isIndoor) -- 492
	self.active = true -- 493
	self.doorClosedAfterRetry = false -- 494
	if isIndoor then -- 494
		self.indoorRetryCount = self.indoorRetryCount + 1 -- 496
	end -- 496
	if (opts and opts.seekTime) ~= nil then -- 496
		self:seekRehearsal(opts.seekTime) -- 499
	end -- 499
end -- 477
function TowerEndingsPlugin.prototype.seekRehearsal(self, seconds) -- 504
	if not self.rehearsalActive then -- 504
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
	if not self.doorOpened and self.seqElapsed < ____exports.TOWER_ENDING_TIMINGS.doorOpenSec then -- 517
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
	if contract ~= nil then -- 539
		contract:exitRehearsal() -- 541
	end -- 541
end -- 535
function TowerEndingsPlugin.prototype.getLiveState(self) -- 545
	return {active = self.active, seqElapsed = self.seqElapsed, route = self.activeRoute, confirmReady = self.confirmReady} -- 546
end -- 545
function TowerEndingsPlugin.prototype.getDebugState(self) -- 554
	local route = self.activeRoute -- 555
	local lampProg = route == "child" and smoothstep(5.2, 6.75, self.seqElapsed) or 0 -- 556
	local scaled = computeScaledAnchors(self.lastUiW, self.lastUiH, lampProg) -- 559
	local visualStyle = route == "child" and "lowpoly" or "pixel" -- 560
	local needleOnDesk = route == "soldier" and self.seqElapsed >= 5.55 -- 561
	local twoHandsBowl = route == "soldier" and self.seqElapsed >= 5.95 -- 562
	return { -- 564
		active = self.active, -- 565
		isRehearsal = self.rehearsalActive, -- 566
		route = route, -- 567
		visualStyle = visualStyle, -- 568
		stage = deriveStage(self.seqElapsed, self.active), -- 569
		seqElapsed = self.seqElapsed, -- 570
		holdElapsed = self.holdElapsed, -- 571
		doorOpened = self.doorOpened, -- 572
		knockCount = self.knockCount, -- 573
		replyKnockCount = self.replyKnockCount, -- 574
		row1Written = self.row1Written, -- 575
		row1Name = self.row1Written and "小满" or "", -- 576
		row2Written = self.row2Written, -- 577
		row2Name = self.row2Written and "周戍" or "", -- 578
		row2Blank = not self.row2Written, -- 579
		hasCompletionStamp = false, -- 580
		registryRowCapacity = 2, -- 581
		registryAppendCount = self.registryAppendCount, -- 582
		lampProgress = lampProg, -- 583
		lampAtWestWindow = route == "child" and lampProg >= 0.99, -- 584
		needleCaseOnDesk = needleOnDesk, -- 585
		twoHandsHoldingBowl = twoHandsBowl, -- 586
		staleInputMustRelease = self.staleInputMustRelease, -- 587
		confirmReady = self.confirmReady, -- 588
		earlyInputBlockedCount = self.earlyInputBlockedCount, -- 589
		rehearsalAcknowledged = self.rehearsalAcknowledged, -- 590
		indoorRetryCount = self.indoorRetryCount, -- 591
		doorClosedAfterRetry = self.doorClosedAfterRetry, -- 592
		subtitleText = self.lastSubtitle, -- 593
		anchors = scaled.anchors -- 594
	} -- 594
end -- 554
function TowerEndingsPlugin.prototype.syncRuntimeHook(self) -- 598
	local g = _G -- 599
	local ____temp_8 -- 600
	if g.package ~= nil then -- 600
		____temp_8 = g.package.loaded -- 600
	else -- 600
		____temp_8 = nil -- 600
	end -- 600
	local loaded = ____temp_8 -- 600
	if loaded == nil then -- 600
		return -- 602
	end -- 602
	local rawFe = loaded["watch.fe"] -- 604
	if rawFe ~= nil and type(rawFe) == "table" then -- 604
		local watchFe = rawFe -- 606
		if watchFe.towerEndings ~= self then -- 606
			watchFe.towerEndings = self -- 608
		end -- 608
	end -- 608
end -- 598
function TowerEndingsPlugin.prototype.onBindPlay(self, p, view) -- 615
	self:syncRuntimeHook() -- 616
	self.sessionId = self.sessionId + 1 -- 617
	self.loopsActive = false -- 618
	self.prevPhase = p.phase -- 619
	if self.rehearsalActive then -- 619
		return -- 622
	end -- 622
	local route = self:resolveRoute(p, view) -- 625
	local isTower = p.room.key == "tower" -- 626
	local alreadyCutscenePhase = isTower and (p.phase == "tower-given" or p.phase == "tower-end") -- 627
	local alreadyIndoorPhase = isTower and (p.phase == "tower-enter" or p.phase == "tower-desk" or alreadyCutscenePhase) -- 628
	local sameRunIndoorRetry = isTower and self.lastRoomKey == "tower" and self.doorOpened and p.run == self.lastRunRef and route == self.activeRoute and (p.checkpoint > 0 or alreadyIndoorPhase) -- 633
	self.activeRoute = route -- 640
	self.lastRoomKey = p.room.key -- 641
	self.lastRunRef = p.run -- 642
	if not isTower then -- 642
		self:clearSequenceState(false) -- 645
		self.indoorRetryCount = 0 -- 646
		self.doorClosedAfterRetry = false -- 647
		return -- 648
	end -- 648
	if sameRunIndoorRetry or alreadyCutscenePhase then -- 648
		self.indoorRetryCount = self.indoorRetryCount + 1 -- 653
		self.doorClosedAfterRetry = false -- 654
		self:clearSequenceState(true) -- 655
		if p.phase == "tower-end" then -- 655
			self.seqElapsed = ____exports.TOWER_ENDING_TIMINGS.divergeEndSec -- 657
			self:syncDerivedMilestones(self.seqElapsed, route) -- 658
		end -- 658
		return -- 660
	end -- 660
	if p.phase == "tower-enter" or p.phase == "tower-desk" then -- 660
		self:clearSequenceState(false) -- 665
		self.doorOpened = true -- 666
		self.replyKnockCount = 2 -- 667
		self.active = false -- 668
		return -- 669
	end -- 669
	self:clearSequenceState(false) -- 673
	self.indoorRetryCount = 0 -- 674
	self.doorClosedAfterRetry = false -- 675
end -- 615
function TowerEndingsPlugin.prototype.update(self, ctx) -- 678
	self:syncRuntimeHook() -- 679
	self.lastUiW = ctx.uiW -- 680
	self.lastUiH = ctx.uiH -- 681
	local p = ctx.p -- 682
	if not self.rehearsalActive and p.room.key ~= "tower" then -- 682
		if self.loopsActive then -- 682
			ctx.audio:stopLoop("tower_wind_cold", 0.15) -- 686
			ctx.audio:stopLoop("tower_room_warm", 0.15) -- 687
			self.loopsActive = false -- 688
		end -- 688
		self.active = false -- 690
		return -- 691
	end -- 691
	local route = self:resolveRoute(p, ctx.view) -- 694
	self.activeRoute = route -- 695
	if not self.rehearsalActive then -- 695
		self:stepLiveSync(ctx, route) -- 698
	else -- 698
		self:stepRehearsal(ctx, route) -- 700
	end -- 700
	if not self.active then -- 700
		local inInteractiveHall = not self.rehearsalActive and p.room.key == "tower" and (p.phase == "tower-enter" or p.phase == "tower-desk") -- 704
		if self.loopsActive and not inInteractiveHall then -- 704
			ctx.audio:stopLoop("tower_wind_cold", 0.15) -- 707
			ctx.audio:stopLoop("tower_room_warm", 0.15) -- 708
			self.loopsActive = false -- 709
		end -- 709
		return -- 711
	end -- 711
	if not ctx.paused and ctx.worldDt > 0 then -- 711
		self.animTime = self.animTime + ctx.worldDt -- 716
		self:syncDerivedMilestones(self.seqElapsed, route) -- 717
		self:syncAudioCues(ctx.audio, ctx, route) -- 718
		self:stepInputGuard(ctx.input) -- 719
	elseif not ctx.paused then -- 719
		self:syncDerivedMilestones(self.seqElapsed, route) -- 722
		self:stepInputGuard(ctx.input) -- 723
	end -- 723
	self.lastSubtitle = self:composeSubtitle(route) -- 726
end -- 678
function TowerEndingsPlugin.prototype.stepLiveSync(self, ctx, route) -- 729
	local p = ctx.p -- 730
	local phase = p.phase -- 731
	local cameFromKnock = self.prevPhase == "tower-knock" -- 732
	local justEnteredKnock = self.prevPhase ~= "tower-knock" and phase == "tower-knock" -- 733
	local justEnteredEnter = self.prevPhase ~= "tower-enter" and phase == "tower-enter" -- 734
	local justEnteredGiven = self.prevPhase ~= "tower-given" and phase == "tower-given" -- 735
	local justEnteredEnd = self.prevPhase ~= "tower-end" and phase == "tower-end" -- 736
	self.prevPhase = phase -- 737
	if phase == "tower-wait" then -- 737
		self.doorOpenOverlayElapsed = -1 -- 741
		self.active = false -- 742
		return -- 743
	end -- 743
	if phase == "tower-enter" then -- 743
		self.doorOpened = true -- 748
		self.replyKnockCount = math.max(2, self.replyKnockCount) -- 749
		if justEnteredEnter and self.indoorRetryCount == 0 and not ctx.paused then -- 749
			local tick = p.ticks -- 751
			self:playTowerOnce( -- 752
				ctx.audio, -- 752
				"reply1", -- 752
				"sfx", -- 752
				____exports.TOWER_AUDIO_FILES.reply1, -- 752
				0.78, -- 752
				"tower:reply:1", -- 752
				tick -- 752
			) -- 752
			self:playTowerOnce( -- 753
				ctx.audio, -- 753
				"reply2", -- 753
				"sfx", -- 753
				____exports.TOWER_AUDIO_FILES.reply2, -- 753
				0.8, -- 753
				"tower:reply:2", -- 753
				tick -- 753
			) -- 753
			self:playTowerOnce( -- 754
				ctx.audio, -- 754
				"door_open", -- 754
				"sfx", -- 754
				____exports.TOWER_AUDIO_FILES.doorOpen, -- 754
				0.84, -- 754
				"tower:door_open", -- 754
				tick -- 754
			) -- 754
			ctx.audio:playLoop( -- 755
				"tower_room_warm", -- 755
				"ambience", -- 755
				____exports.TOWER_AUDIO_FILES.roomWarm, -- 755
				0.28, -- 755
				tick -- 755
			) -- 755
			self.loopsActive = true -- 756
			if cameFromKnock and (ctx.cam.projection == nil or route ~= "child") then -- 756
				self.doorOpenOverlayElapsed = 0 -- 758
			end -- 758
		end -- 758
		if self.doorOpenOverlayElapsed >= 0 then -- 758
			if p.player.x >= p.ox + 520 then -- 758
				self.doorOpenOverlayElapsed = -1 -- 763
			elseif not ctx.paused and ctx.worldDt > 0 then -- 763
				self.doorOpenOverlayElapsed = self.doorOpenOverlayElapsed + ctx.worldDt -- 765
				if self.doorOpenOverlayElapsed >= 0.9 then -- 765
					self.doorOpenOverlayElapsed = -1 -- 767
				end -- 767
			end -- 767
		end -- 767
		self.seqElapsed = math.max(self.seqElapsed, ____exports.TOWER_ENDING_TIMINGS.doorOpenSec) -- 771
		self.active = false -- 772
		self:syncDerivedMilestones(self.seqElapsed, route) -- 773
		return -- 774
	end -- 774
	if phase == "tower-desk" then -- 774
		self.doorOpenOverlayElapsed = -1 -- 779
		self.doorOpened = true -- 780
		self.replyKnockCount = math.max(2, self.replyKnockCount) -- 781
		self.seqElapsed = math.max(self.seqElapsed, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec) -- 782
		self.active = false -- 783
		self:syncDerivedMilestones(self.seqElapsed, route) -- 784
		return -- 785
	end -- 785
	if not self.active then -- 785
		self.active = true -- 789
		self.staleInputMustRelease = ctx.input.interact.held or ctx.input.retry.held or ctx.input.interact.pressed -- 790
		self.confirmReady = false -- 791
	end -- 791
	if justEnteredKnock then -- 791
		self.seqElapsed = p.phaseTick / 60 -- 795
		self.holdElapsed = 0 -- 796
		self.staleInputMustRelease = true -- 797
		self.confirmReady = false -- 798
	elseif justEnteredGiven then -- 798
		self.doorOpened = true -- 800
		self.seqElapsed = math.max(self.seqElapsed, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec) -- 801
	elseif justEnteredEnd then -- 801
		self.doorOpened = true -- 803
		self.seqElapsed = math.max(self.seqElapsed, 3.6 + p.phaseTick / 60) -- 805
	end -- 805
	if not ctx.paused and #ctx.events.rawEvents > 0 then -- 805
		local i = 0 -- 810
		do -- 810
			i = 0 -- 811
			while i < #ctx.events.rawEvents do -- 811
				local ev = ctx.events.rawEvents[i + 1] -- 812
				if ev.name == "knock" then -- 812
					local cnt = type(ev.data.count) == "number" and ev.data.count or self.knockCount + 1 -- 814
					if cnt >= 1 and self.knockCount < 1 then -- 814
						self.knockCount = 1 -- 816
						self:playTowerOnce( -- 817
							ctx.audio, -- 817
							"knock1", -- 817
							"sfx", -- 817
							____exports.TOWER_AUDIO_FILES.knock1, -- 817
							0.88, -- 817
							"tower:knock:1", -- 817
							ev.tick, -- 817
							ev.seq -- 817
						) -- 817
					end -- 817
					if cnt >= 2 and self.knockCount < 2 then -- 817
						self.knockCount = 2 -- 820
						self:playTowerOnce( -- 821
							ctx.audio, -- 821
							"knock2", -- 821
							"sfx", -- 821
							____exports.TOWER_AUDIO_FILES.knock2, -- 821
							0.9, -- 821
							"tower:knock:2", -- 821
							ev.tick, -- 821
							ev.seq -- 821
						) -- 821
					end -- 821
				end -- 821
				i = i + 1 -- 811
			end -- 811
		end -- 811
	end -- 811
	if not ctx.paused and ctx.worldDt > 0 then -- 811
		if phase == "tower-knock" then -- 811
			local ____opt_11 = p.room.story -- 811
			local ____opt_9 = ____opt_11 and ____opt_11.tower -- 811
			local knockTicks = math.max(1, ____opt_9 and ____opt_9.knockTicks or 90) -- 830
			local frac = clamp01(p.phaseTick / knockTicks) -- 831
			local backendSec = math.min(____exports.TOWER_ENDING_TIMINGS.doorOpenSec - 0.001, frac * ____exports.TOWER_ENDING_TIMINGS.doorOpenSec) -- 832
			self.seqElapsed = math.max(self.seqElapsed, backendSec) -- 833
			if self.seqElapsed > ____exports.TOWER_ENDING_TIMINGS.doorOpenSec - 0.001 then -- 833
				self.seqElapsed = ____exports.TOWER_ENDING_TIMINGS.doorOpenSec - 0.001 -- 835
			end -- 835
		else -- 835
			self.seqElapsed = self.seqElapsed + ctx.worldDt -- 838
			if self.seqElapsed >= ____exports.TOWER_ENDING_TIMINGS.divergeEndSec then -- 838
				self.holdElapsed = self.holdElapsed + ctx.worldDt -- 840
			end -- 840
		end -- 840
	end -- 840
	if self.indoorRetryCount > 0 and not self.doorOpened then -- 840
		self.doorClosedAfterRetry = true -- 846
	end -- 846
	self:syncDerivedMilestones(self.seqElapsed, route) -- 848
end -- 729
function TowerEndingsPlugin.prototype.stepRehearsal(self, ctx, route) -- 851
	self.active = true -- 852
	if not ctx.paused and ctx.worldDt > 0 then -- 852
		self.seqElapsed = self.seqElapsed + ctx.worldDt -- 854
		if self.seqElapsed >= ____exports.TOWER_ENDING_TIMINGS.divergeEndSec then -- 854
			self.holdElapsed = self.holdElapsed + ctx.worldDt -- 856
		end -- 856
	end -- 856
	if self.indoorRetryCount > 0 and not self.doorOpened then -- 856
		self.doorClosedAfterRetry = true -- 860
	end -- 860
	self:syncDerivedMilestones(self.seqElapsed, route) -- 862
end -- 851
function TowerEndingsPlugin.prototype.syncDerivedMilestones(self, t, route) -- 865
	if t >= ____exports.TOWER_ENDING_TIMINGS.knock1Sec and self.knockCount < 1 then -- 865
		self.knockCount = 1 -- 867
	end -- 867
	if t >= ____exports.TOWER_ENDING_TIMINGS.knock2Sec and self.knockCount < 2 then -- 867
		self.knockCount = 2 -- 870
	end -- 870
	if t >= ____exports.TOWER_ENDING_TIMINGS.reply1Sec and self.replyKnockCount < 1 then -- 870
		self.replyKnockCount = 1 -- 873
	end -- 873
	if t >= ____exports.TOWER_ENDING_TIMINGS.reply2Sec and self.replyKnockCount < 2 then -- 873
		self.replyKnockCount = 2 -- 876
	end -- 876
	if t >= ____exports.TOWER_ENDING_TIMINGS.doorOpenSec then -- 876
		self.doorOpened = true -- 879
	end -- 879
	if t >= ____exports.TOWER_ENDING_TIMINGS.row1StartSec and not self.row1Written then -- 879
		self.row1Written = true -- 883
		self.registryAppendCount = self.registryAppendCount + 1 -- 884
	end -- 884
	if route == "soldier" and t >= 4.6 and not self.row2Written then -- 884
		self.row2Written = true -- 887
		self.registryAppendCount = self.registryAppendCount + 1 -- 888
	end -- 888
	if route == "child" and self.row2Written then -- 888
		self.row2Written = false -- 892
		self.registryAppendCount = self.row1Written and 1 or 0 -- 893
	end -- 893
end -- 865
function TowerEndingsPlugin.prototype.stepInputGuard(self, input) -- 897
	local keyHeld = input.interact.held or input.retry.held -- 898
	local keyPressed = input.interact.pressed or input.retry.pressed -- 899
	local readyTime = self.seqElapsed >= ____exports.TOWER_ENDING_TIMINGS.holdReadySec -- 900
	if self.staleInputMustRelease then -- 900
		if not keyHeld then -- 900
			self.staleInputMustRelease = false -- 904
		elseif keyPressed then -- 904
			self.earlyInputBlockedCount = self.earlyInputBlockedCount + 1 -- 906
		end -- 906
		self.confirmReady = false -- 908
		return -- 909
	end -- 909
	if not readyTime then -- 909
		if keyPressed then -- 909
			self.earlyInputBlockedCount = self.earlyInputBlockedCount + 1 -- 914
			self.staleInputMustRelease = keyHeld -- 915
		end -- 915
		self.confirmReady = false -- 917
		return -- 918
	end -- 918
	self.confirmReady = true -- 921
	if self.rehearsalActive and keyPressed then -- 921
		self.rehearsalAcknowledged = true -- 923
	end -- 923
end -- 897
function TowerEndingsPlugin.prototype.playTowerOnce(self, audio, tag, track, path, volume, cueId, tick, seq) -- 927
	if seq == nil then -- 927
		seq = -1 -- 935
	end -- 935
	local dedupeKey = (("tower:s" .. tostring(self.sessionId)) .. ":") .. tag -- 937
	audio:playOnce( -- 938
		dedupeKey, -- 938
		track, -- 938
		path, -- 938
		volume, -- 938
		cueId, -- 938
		tick, -- 938
		seq -- 938
	) -- 938
end -- 927
function TowerEndingsPlugin.prototype.syncAudioCues(self, audio, ctx, route) -- 941
	local t = self.seqElapsed -- 942
	local tick = ctx.p.ticks -- 943
	local indoorK = smoothstep(____exports.TOWER_ENDING_TIMINGS.doorOpenSec, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec + 0.5, t) -- 944
	self.loopsActive = true -- 947
	audio:playLoop( -- 948
		"tower_wind_cold", -- 948
		"wind", -- 948
		____exports.TOWER_AUDIO_FILES.windCold, -- 948
		lerp(0.36, 0.14, indoorK), -- 948
		tick -- 948
	) -- 948
	if indoorK > 0.05 then -- 948
		audio:playLoop( -- 950
			"tower_room_warm", -- 950
			"ambience", -- 950
			____exports.TOWER_AUDIO_FILES.roomWarm, -- 950
			lerp(0.06, 0.34, indoorK), -- 950
			tick -- 950
		) -- 950
	end -- 950
	if self.indoorRetryCount == 0 then -- 950
		if t >= ____exports.TOWER_ENDING_TIMINGS.knock1Sec then -- 950
			self:playTowerOnce( -- 956
				audio, -- 956
				"knock1", -- 956
				"sfx", -- 956
				____exports.TOWER_AUDIO_FILES.knock1, -- 956
				0.88, -- 956
				"tower:knock:1", -- 956
				tick -- 956
			) -- 956
		end -- 956
		if t >= ____exports.TOWER_ENDING_TIMINGS.knock2Sec then -- 956
			self:playTowerOnce( -- 959
				audio, -- 959
				"knock2", -- 959
				"sfx", -- 959
				____exports.TOWER_AUDIO_FILES.knock2, -- 959
				0.9, -- 959
				"tower:knock:2", -- 959
				tick -- 959
			) -- 959
		end -- 959
		if t >= ____exports.TOWER_ENDING_TIMINGS.reply1Sec then -- 959
			self:playTowerOnce( -- 962
				audio, -- 962
				"reply1", -- 962
				"sfx", -- 962
				____exports.TOWER_AUDIO_FILES.reply1, -- 962
				0.78, -- 962
				"tower:reply:1", -- 962
				tick -- 962
			) -- 962
		end -- 962
		if t >= ____exports.TOWER_ENDING_TIMINGS.reply2Sec then -- 962
			self:playTowerOnce( -- 965
				audio, -- 965
				"reply2", -- 965
				"sfx", -- 965
				____exports.TOWER_AUDIO_FILES.reply2, -- 965
				0.8, -- 965
				"tower:reply:2", -- 965
				tick -- 965
			) -- 965
		end -- 965
		if t >= ____exports.TOWER_ENDING_TIMINGS.doorOpenSec then -- 965
			self:playTowerOnce( -- 968
				audio, -- 968
				"door_open", -- 968
				"sfx", -- 968
				____exports.TOWER_AUDIO_FILES.doorOpen, -- 968
				0.84, -- 968
				"tower:door_open", -- 968
				tick -- 968
			) -- 968
		end -- 968
	end -- 968
	if t >= 1.5 then -- 968
		self:playTowerOnce( -- 973
			audio, -- 973
			"book_open", -- 973
			"sfx", -- 973
			____exports.TOWER_AUDIO_FILES.bookOpen, -- 973
			0.82, -- 973
			"tower:book_open", -- 973
			tick -- 973
		) -- 973
	end -- 973
	if t >= ____exports.TOWER_ENDING_TIMINGS.row1StartSec then -- 973
		self:playTowerOnce( -- 976
			audio, -- 976
			"brush1", -- 976
			"sfx", -- 976
			____exports.TOWER_AUDIO_FILES.brush1, -- 976
			0.8, -- 976
			"tower:brush:row1", -- 976
			tick -- 976
		) -- 976
	end -- 976
	if route == "child" then -- 976
		if t >= 4.35 then -- 976
			self:playTowerOnce( -- 981
				audio, -- 981
				"f03_line", -- 981
				"voice", -- 981
				____exports.TOWER_AUDIO_FILES.lineXiaomanLamp, -- 981
				0.86, -- 981
				"tower:f03:line_lamp", -- 981
				tick -- 981
			) -- 981
		end -- 981
		if t >= 4.45 then -- 981
			self:playTowerOnce( -- 984
				audio, -- 984
				"f03_bowl", -- 984
				"sfx", -- 984
				____exports.TOWER_AUDIO_FILES.bowlSet, -- 984
				0.8, -- 984
				"tower:bowl_set", -- 984
				tick -- 984
			) -- 984
		end -- 984
		if t >= 5.2 then -- 984
			self:playTowerOnce( -- 987
				audio, -- 987
				"f03_lamp", -- 987
				"sfx", -- 987
				____exports.TOWER_AUDIO_FILES.lampMove, -- 987
				0.82, -- 987
				"tower:f03:lamp_move", -- 987
				tick -- 987
			) -- 987
		end -- 987
	else -- 987
		if t >= 4.28 then -- 987
			self:playTowerOnce( -- 991
				audio, -- 991
				"m03_line", -- 991
				"voice", -- 991
				____exports.TOWER_AUDIO_FILES.lineZhoushuName, -- 991
				0.9, -- 991
				"tower:m03:line_name", -- 991
				tick -- 991
			) -- 991
		end -- 991
		if t >= 4.62 then -- 991
			self:playTowerOnce( -- 994
				audio, -- 994
				"brush2", -- 994
				"sfx", -- 994
				____exports.TOWER_AUDIO_FILES.brush2, -- 994
				0.82, -- 994
				"tower:brush:row2", -- 994
				tick -- 994
			) -- 994
		end -- 994
		if t >= 5.55 then -- 994
			self:playTowerOnce( -- 997
				audio, -- 997
				"m03_needle", -- 997
				"sfx", -- 997
				____exports.TOWER_AUDIO_FILES.needlePlace, -- 997
				0.8, -- 997
				"tower:m03:needle_place", -- 997
				tick -- 997
			) -- 997
		end -- 997
		if t >= 6.02 then -- 997
			self:playTowerOnce( -- 1000
				audio, -- 1000
				"m03_bowl", -- 1000
				"sfx", -- 1000
				____exports.TOWER_AUDIO_FILES.bowlSet, -- 1000
				0.82, -- 1000
				"tower:bowl_set", -- 1000
				tick -- 1000
			) -- 1000
		end -- 1000
	end -- 1000
end -- 941
function TowerEndingsPlugin.prototype.composeSubtitle(self, route) -- 1005
	local t = self.seqElapsed -- 1006
	if t < ____exports.TOWER_ENDING_TIMINGS.reply1Sec then -- 1006
		return "[两下轻敲]  门外厚木上传来两声轻敲。" -- 1008
	end -- 1008
	if t < ____exports.TOWER_ENDING_TIMINGS.doorOpenSec then -- 1008
		return "[门内回敲]  静默一息，门后轻轻回敲两声。" -- 1011
	end -- 1011
	if t < ____exports.TOWER_ENDING_TIMINGS.indoorCutSec then -- 1011
		return route == "child" and "守卒推门提灯，暖光先照见她腕上的针套。" or "守卒推门提灯，周戍牵小满一同跨过门槛。" -- 1014
	end -- 1014
	if t < ____exports.TOWER_ENDING_TIMINGS.row1StartSec then -- 1014
		return route == "child" and "她把针套与纸条摊在案前，守卒展开收籍末页。" or "两人站在值夜室内，守卒摊开收籍末页。" -- 1019
	end -- 1019
	if t < ____exports.TOWER_ENDING_TIMINGS.pivotStartSec then -- 1019
		return "守卒蘸墨提笔，在第一行写下「小满」。" -- 1024
	end -- 1024
	if t < ____exports.TOWER_ENDING_TIMINGS.pivotEndSec then -- 1024
		return "笔尖停在第二行上方。" -- 1027
	end -- 1027
	if route == "child" then -- 1027
		if t < 6.7 then -- 1027
			return F03_DIALOGUE -- 1031
		end -- 1031
		return "" -- 1033
	end -- 1033
	if t < 5.45 then -- 1033
		return M03_DIALOGUE -- 1036
	end -- 1036
	if t < 6.85 then -- 1036
		return "守卒写满第二行。小满解下针套轻放案上，两只手端起热碗。" -- 1039
	end -- 1039
	return "" -- 1041
end -- 1005
function TowerEndingsPlugin.prototype.drawCutsceneOverlay(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 1046
	local live3D = not self.rehearsalActive and ctx.cam.projection ~= nil and self.activeRoute == "child" -- 1053
	if not self.active then -- 1053
		if not live3D and not self.rehearsalActive and ctx.p.room.key == "tower" and ctx.p.phase == "tower-enter" and self.doorOpenOverlayElapsed >= 0 then -- 1053
			local u = clamp01(self.doorOpenOverlayElapsed / 0.9) -- 1057
			local fade = 1 - smoothstep(0.28, 1, u) -- 1058
			if fade > 0.02 then -- 1058
				local route = self.activeRoute -- 1060
				local openK = smoothstep(0, 0.55, u) -- 1061
				local cx = ctx.uiW * 0.5 -- 1062
				local cy = ctx.uiH * 0.46 -- 1063
				uiDraw:drawRect( -- 1064
					Rect(0, 0, ctx.uiW, ctx.uiH), -- 1064
					Color( -- 1064
						8, -- 1064
						10, -- 1064
						16, -- 1064
						math.floor(145 * fade + 0.5) -- 1064
					) -- 1064
				) -- 1064
				fillRadialGlow( -- 1065
					uiGlow, -- 1066
					cx + 42 * (1 - openK), -- 1067
					cy + 16, -- 1068
					ctx.uiW * (0.26 + 0.18 * openK), -- 1069
					ctx.uiH * (0.34 + 0.16 * openK), -- 1070
					Color( -- 1071
						248, -- 1071
						212, -- 1071
						144, -- 1071
						math.floor(128 * fade + 0.5) -- 1071
					), -- 1071
					Color(220, 154, 72, 0), -- 1072
					18 -- 1073
				) -- 1073
				self:drawMingLantern( -- 1075
					uiInkDraw, -- 1075
					uiGlow, -- 1075
					cx + 66 - openK * 24, -- 1075
					cy + 28, -- 1075
					1.05, -- 1075
					fade * (0.45 + 0.55 * openK), -- 1075
					1 -- 1075
				) -- 1075
				local cap = route == "child" and "守卒推门提灯，探身望向门外。" or "守卒推门提灯，暖光洒向门槛前的兄妹。" -- 1076
				drawSilkVeil( -- 1079
					uiDraw, -- 1079
					uiArt, -- 1079
					"tower_door_open_veil", -- 1079
					cx, -- 1079
					ctx.uiH - 86, -- 1079
					560, -- 1079
					38, -- 1079
					PALETTE.inkWarm, -- 1079
					0.78 * fade, -- 1079
					2 -- 1079
				) -- 1079
				ctx.texts:put( -- 1080
					"sm", -- 1080
					cap, -- 1080
					cx, -- 1080
					ctx.uiH - 86, -- 1080
					toColor(PALETTE.amberCore), -- 1080
					0.5, -- 1080
					0.5, -- 1080
					"Center", -- 1080
					1, -- 1080
					fade, -- 1080
					0.08 -- 1080
				) -- 1080
			end -- 1080
		end -- 1080
		return false -- 1083
	end -- 1083
	local route = self.activeRoute -- 1086
	local t = self.seqElapsed -- 1087
	local lampProg = route == "child" and smoothstep(5.2, 6.75, t) or 0 -- 1088
	local scaled = computeScaledAnchors(ctx.uiW, ctx.uiH, lampProg) -- 1089
	local s = scaled.s -- 1090
	local ox = scaled.ox -- 1091
	local oy = scaled.oy -- 1092
	if live3D then -- 1092
		local barH = math.floor(52 * s + 0.5) -- 1096
		uiInkDraw:drawRect( -- 1097
			Rect(0, ctx.uiH - barH, ctx.uiW, barH), -- 1097
			Color(7, 9, 14, 232) -- 1097
		) -- 1097
		uiInkDraw:drawRect( -- 1098
			Rect(0, 0, ctx.uiW, barH), -- 1098
			Color(7, 9, 14, 232) -- 1098
		) -- 1098
		uiInkDraw:drawSegment( -- 1099
			Vec2(0, ctx.uiH - barH), -- 1099
			Vec2(ctx.uiW, ctx.uiH - barH), -- 1099
			0.8, -- 1099
			toColor(PALETTE.silkDim, 74) -- 1099
		) -- 1099
		uiInkDraw:drawSegment( -- 1100
			Vec2(0, barH), -- 1100
			Vec2(ctx.uiW, barH), -- 1100
			0.8, -- 1100
			toColor(PALETTE.silkDim, 74) -- 1100
		) -- 1100
		self:drawDialogueSubtitle( -- 1101
			uiDraw, -- 1101
			uiInkDraw, -- 1101
			uiArt, -- 1101
			ctx, -- 1101
			route, -- 1101
			s, -- 1101
			barH -- 1101
		) -- 1101
		return true -- 1102
	end -- 1102
	uiDraw:drawRect( -- 1106
		Rect(0, 0, ctx.uiW, ctx.uiH), -- 1106
		Color(8, 10, 16, 255) -- 1106
	) -- 1106
	if t < ____exports.TOWER_ENDING_TIMINGS.indoorCutSec then -- 1106
		self:drawAct1PorchAndDoor( -- 1110
			uiDraw, -- 1110
			uiInkDraw, -- 1110
			uiArt, -- 1110
			uiGlow, -- 1110
			ctx, -- 1110
			route, -- 1110
			s, -- 1110
			ox, -- 1110
			oy -- 1110
		) -- 1110
		local fadeOut = smoothstep(1.22, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec, t) -- 1112
		if fadeOut > 0.01 then -- 1112
			uiInkDraw:drawRect( -- 1114
				Rect(0, 0, ctx.uiW, ctx.uiH), -- 1114
				Color( -- 1114
					8, -- 1114
					10, -- 1114
					16, -- 1114
					math.floor(230 * fadeOut + 0.5) -- 1114
				) -- 1114
			) -- 1114
		end -- 1114
	else -- 1114
		self:drawAct2And3Guardroom( -- 1118
			uiDraw, -- 1118
			uiInkDraw, -- 1118
			uiArt, -- 1118
			uiGlow, -- 1118
			ctx, -- 1118
			route, -- 1118
			lampProg, -- 1118
			s, -- 1118
			ox, -- 1118
			oy -- 1118
		) -- 1118
		local fadeIn = 1 - smoothstep(____exports.TOWER_ENDING_TIMINGS.indoorCutSec, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec + 0.24, t) -- 1119
		if fadeIn > 0.01 then -- 1119
			uiInkDraw:drawRect( -- 1121
				Rect(0, 0, ctx.uiW, ctx.uiH), -- 1121
				Color( -- 1121
					8, -- 1121
					10, -- 1121
					16, -- 1121
					math.floor(220 * fadeIn + 0.5) -- 1121
				) -- 1121
			) -- 1121
		end -- 1121
	end -- 1121
	local barH = math.floor(____exports.TOWER_SHOT_LAYOUT.letterboxH * s + 0.5) -- 1126
	uiInkDraw:drawRect( -- 1127
		Rect(0, ctx.uiH - barH, ctx.uiW, barH), -- 1127
		Color(7, 9, 14, 248) -- 1127
	) -- 1127
	uiInkDraw:drawRect( -- 1128
		Rect(0, 0, ctx.uiW, barH), -- 1128
		Color(7, 9, 14, 248) -- 1128
	) -- 1128
	uiInkDraw:drawSegment( -- 1129
		Vec2(0, ctx.uiH - barH), -- 1129
		Vec2(ctx.uiW, ctx.uiH - barH), -- 1129
		0.9, -- 1129
		toColor(PALETTE.silkDim, 82) -- 1129
	) -- 1129
	uiInkDraw:drawSegment( -- 1130
		Vec2(0, barH), -- 1130
		Vec2(ctx.uiW, barH), -- 1130
		0.9, -- 1130
		toColor(PALETTE.silkDim, 82) -- 1130
	) -- 1130
	self:drawDialogueSubtitle( -- 1133
		uiDraw, -- 1133
		uiInkDraw, -- 1133
		uiArt, -- 1133
		ctx, -- 1133
		route, -- 1133
		s, -- 1133
		barH -- 1133
	) -- 1133
	return true -- 1135
end -- 1046
function TowerEndingsPlugin.prototype.drawAct1PorchAndDoor(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, route, s, ox, oy) -- 1140
	local t = self.seqElapsed -- 1151
	local isLowpoly = route == "child" -- 1152
	local openK = smoothstep(____exports.TOWER_ENDING_TIMINGS.doorOpenSec, 1.24, t) -- 1153
	local doorCx = ox + ____exports.TOWER_SHOT_LAYOUT.doorCenterX * s -- 1154
	local threshY = oy + ____exports.TOWER_SHOT_LAYOUT.thresholdY * s -- 1155
	local doorW = ____exports.TOWER_SHOT_LAYOUT.doorW * s -- 1156
	local doorH = ____exports.TOWER_SHOT_LAYOUT.doorH * s -- 1157
	local doorL = doorCx - doorW * 0.5 -- 1158
	local doorR = doorCx + doorW * 0.5 -- 1159
	local k1Pulse = math.exp(-((t - ____exports.TOWER_ENDING_TIMINGS.knock1Sec) / 0.055) ^ 2) -- 1162
	local k2Pulse = math.exp(-((t - ____exports.TOWER_ENDING_TIMINGS.knock2Sec) / 0.055) ^ 2) -- 1163
	local r1Pulse = math.exp(-((t - ____exports.TOWER_ENDING_TIMINGS.reply1Sec) / 0.06) ^ 2) -- 1164
	local r2Pulse = math.exp(-((t - ____exports.TOWER_ENDING_TIMINGS.reply2Sec) / 0.06) ^ 2) -- 1165
	local doorShakeX = (k1Pulse + k2Pulse) * 2.4 * s * math.sin(t * 95) + (r1Pulse + r2Pulse) * 1.4 * s * math.sin(t * 80) -- 1166
	if isLowpoly then -- 1166
		local light = lerpLightRig(TOWER_COLD_DAWN_LIGHT, TOWER_WEST_LAMP_LIGHT, openK * 0.62) -- 1171
		fillVGradRect( -- 1172
			uiDraw, -- 1173
			0, -- 1173
			0, -- 1173
			ctx.uiW, -- 1173
			ctx.uiH, -- 1173
			Color(12, 16, 26, 255), -- 1174
			Color(20, 28, 44, 255) -- 1175
		) -- 1175
		local wallCol = shadeSurface( -- 1178
			MING_MATERIALS.mingBrickDark.base, -- 1178
			vec3(0, 0, -1), -- 1178
			24, -- 1178
			1, -- 1178
			light, -- 1178
			MING_MATERIALS.mingBrickDark -- 1178
		) -- 1178
		local jambCol = shadeSurface( -- 1179
			MING_MATERIALS.mingBrick.base, -- 1179
			vec3(0.75, 0.15, -0.64), -- 1179
			10, -- 1179
			1, -- 1179
			light, -- 1179
			MING_MATERIALS.mingBrick -- 1179
		) -- 1179
		local jambRCol = shadeSurface( -- 1180
			MING_MATERIALS.mingBrick.base, -- 1180
			vec3(-0.75, 0.15, -0.64), -- 1180
			10, -- 1180
			1, -- 1180
			light, -- 1180
			MING_MATERIALS.mingBrick -- 1180
		) -- 1180
		local lintelCol = shadeSurface( -- 1181
			MING_MATERIALS.mingStoneStep.base, -- 1181
			vec3(0, -0.55, -0.83), -- 1181
			6, -- 1181
			1, -- 1181
			light, -- 1181
			MING_MATERIALS.mingStoneStep -- 1181
		) -- 1181
		local stepCol = shadeSurface( -- 1182
			MING_MATERIALS.mingStoneStep.base, -- 1182
			vec3(0, 0.92, -0.39), -- 1182
			0, -- 1182
			1, -- 1182
			light, -- 1182
			MING_MATERIALS.mingStoneStep -- 1182
		) -- 1182
		uiDraw:drawRect( -- 1184
			Rect(0, threshY, doorL - 26 * s, ctx.uiH - threshY), -- 1184
			toColor(wallCol) -- 1184
		) -- 1184
		uiDraw:drawRect( -- 1185
			Rect(doorR + 26 * s, threshY, ctx.uiW - (doorR + 26 * s), ctx.uiH - threshY), -- 1185
			toColor(wallCol) -- 1185
		) -- 1185
		uiDraw:drawPolygon( -- 1187
			{ -- 1187
				Vec2(doorL - 26 * s, threshY), -- 1188
				Vec2(doorL, threshY + 12 * s), -- 1189
				Vec2(doorL, threshY + doorH - 8 * s), -- 1190
				Vec2(doorL - 26 * s, threshY + doorH + 18 * s) -- 1191
			}, -- 1191
			toColor(jambCol), -- 1192
			1, -- 1192
			toColor(PALETTE.silkDim, 68) -- 1192
		) -- 1192
		uiDraw:drawPolygon( -- 1193
			{ -- 1193
				Vec2(doorR + 26 * s, threshY), -- 1194
				Vec2(doorR, threshY + 12 * s), -- 1195
				Vec2(doorR, threshY + doorH - 8 * s), -- 1196
				Vec2(doorR + 26 * s, threshY + doorH + 18 * s) -- 1197
			}, -- 1197
			toColor(jambRCol), -- 1198
			1, -- 1198
			toColor(PALETTE.silkDim, 68) -- 1198
		) -- 1198
		uiDraw:drawPolygon( -- 1200
			{ -- 1200
				Vec2(doorL - 44 * s, threshY + doorH + 18 * s), -- 1201
				Vec2(doorR + 44 * s, threshY + doorH + 18 * s), -- 1202
				Vec2(doorR + 58 * s, threshY + doorH + 92 * s), -- 1203
				Vec2(doorL - 58 * s, threshY + doorH + 92 * s) -- 1204
			}, -- 1204
			toColor(lintelCol), -- 1205
			1.1, -- 1205
			toColor(STONE_EDGE_FALLBACK, 130) -- 1205
		) -- 1205
		uiDraw:drawRect( -- 1207
			Rect(0, 0, ctx.uiW, threshY), -- 1207
			Color(16, 20, 30, 255) -- 1207
		) -- 1207
		uiDraw:drawPolygon( -- 1208
			{ -- 1208
				Vec2(doorL - 58 * s, threshY - 20 * s), -- 1209
				Vec2(doorR + 58 * s, threshY - 20 * s), -- 1210
				Vec2(doorR + 28 * s, threshY + 12 * s), -- 1211
				Vec2(doorL - 28 * s, threshY + 12 * s) -- 1212
			}, -- 1212
			toColor(stepCol), -- 1213
			1, -- 1213
			toColor(STONE_EDGE_FALLBACK, 150) -- 1213
		) -- 1213
		uiDraw:drawPolygon( -- 1215
			{ -- 1215
				Vec2(0, 0), -- 1216
				Vec2(142 * s, 0), -- 1217
				Vec2(114 * s, ctx.uiH), -- 1218
				Vec2(0, ctx.uiH) -- 1219
			}, -- 1219
			Color(10, 14, 22, 220) -- 1220
		) -- 1220
		uiDraw:drawPolygon( -- 1221
			{ -- 1221
				Vec2(ctx.uiW - 142 * s, 0), -- 1222
				Vec2(ctx.uiW, 0), -- 1223
				Vec2(ctx.uiW, ctx.uiH), -- 1224
				Vec2(ctx.uiW - 114 * s, ctx.uiH) -- 1225
			}, -- 1225
			Color(10, 14, 22, 220) -- 1226
		) -- 1226
	else -- 1226
		fillVGradRect( -- 1229
			uiDraw, -- 1230
			0, -- 1230
			0, -- 1230
			ctx.uiW, -- 1230
			ctx.uiH, -- 1230
			Color(18, 22, 32, 255), -- 1231
			Color(32, 38, 52, 255) -- 1232
		) -- 1232
		uiDraw:drawPolygon( -- 1235
			{ -- 1235
				Vec2(0, threshY), -- 1236
				Vec2(doorL, threshY), -- 1237
				Vec2(doorL, threshY + 188 * s), -- 1238
				Vec2(doorL * 0.55, threshY + 230 * s), -- 1239
				Vec2(doorL * 0.22, threshY + 172 * s), -- 1240
				Vec2(0, threshY + 196 * s) -- 1241
			}, -- 1241
			Color(26, 30, 40, 235) -- 1242
		) -- 1242
		uiDraw:drawPolygon( -- 1243
			{ -- 1243
				Vec2(doorR, threshY), -- 1244
				Vec2(ctx.uiW, threshY), -- 1245
				Vec2(ctx.uiW, threshY + 218 * s), -- 1246
				Vec2(doorR + (ctx.uiW - doorR) * 0.56, threshY + 248 * s), -- 1247
				Vec2(doorR, threshY + 178 * s) -- 1248
			}, -- 1248
			Color(26, 30, 40, 235) -- 1249
		) -- 1249
		uiDraw:drawRect( -- 1251
			Rect(0, threshY, doorL, ctx.uiH - threshY), -- 1251
			Color(54, 56, 62, 255), -- 1251
			1, -- 1251
			Color(88, 90, 96, 155) -- 1251
		) -- 1251
		uiDraw:drawRect( -- 1252
			Rect(doorR, threshY, ctx.uiW - doorR, ctx.uiH - threshY), -- 1252
			Color(54, 56, 62, 255), -- 1252
			1, -- 1252
			Color(88, 90, 96, 155) -- 1252
		) -- 1252
		uiDraw:drawRect( -- 1253
			Rect(doorL - 28 * s, threshY + doorH, doorW + 56 * s, 68 * s), -- 1253
			Color(72, 68, 62, 255), -- 1253
			1, -- 1253
			Color(124, 114, 100, 175) -- 1253
		) -- 1253
		local row = 0 -- 1254
		do -- 1254
			row = 0 -- 1255
			while row < 10 do -- 1255
				local by = threshY + row * 46 * s -- 1256
				uiDraw:drawSegment( -- 1257
					Vec2(0, by), -- 1257
					Vec2(doorL, by), -- 1257
					1, -- 1257
					Color(34, 36, 42, 175) -- 1257
				) -- 1257
				uiDraw:drawSegment( -- 1258
					Vec2(doorR, by), -- 1258
					Vec2(ctx.uiW, by), -- 1258
					1, -- 1258
					Color(34, 36, 42, 175) -- 1258
				) -- 1258
				local stag = row % 2 * 34 * s -- 1259
				local col = 0 -- 1260
				do -- 1260
					col = 0 -- 1261
					while col < 7 do -- 1261
						local lx = stag + col * 68 * s -- 1262
						if lx > 4 * s and lx < doorL - 4 * s then -- 1262
							uiDraw:drawSegment( -- 1264
								Vec2(lx, by), -- 1264
								Vec2(lx, by + 46 * s), -- 1264
								0.9, -- 1264
								Color(36, 38, 44, 130) -- 1264
							) -- 1264
						end -- 1264
						local rx = doorR + stag + col * 68 * s -- 1266
						if rx > doorR + 4 * s and rx < ctx.uiW - 4 * s then -- 1266
							uiDraw:drawSegment( -- 1268
								Vec2(rx, by), -- 1268
								Vec2(rx, by + 46 * s), -- 1268
								0.9, -- 1268
								Color(36, 38, 44, 130) -- 1268
							) -- 1268
						end -- 1268
						col = col + 1 -- 1261
					end -- 1261
				end -- 1261
				row = row + 1 -- 1255
			end -- 1255
		end -- 1255
		uiDraw:drawRect( -- 1273
			Rect(0, 0, ctx.uiW, threshY), -- 1273
			Color(28, 26, 28, 255) -- 1273
		) -- 1273
		uiDraw:drawRect( -- 1274
			Rect(doorL - 36 * s, threshY - 12 * s, doorW + 72 * s, 22 * s), -- 1274
			Color(96, 94, 92, 255), -- 1274
			1, -- 1274
			Color(156, 152, 144, 175) -- 1274
		) -- 1274
	end -- 1274
	uiArt:tryPlacePath( -- 1278
		"assets/art/tex_diorama_ming.clip|ming_brick", -- 1278
		"fe05_porch_wall_l", -- 1278
		doorL * 0.5, -- 1278
		threshY + (ctx.uiH - threshY) * 0.5, -- 1278
		math.max(12, doorL), -- 1278
		math.max(12, ctx.uiH - threshY), -- 1278
		{ -- 1278
			color = isLowpoly and Color(86, 98, 114, 255) or Color(118, 114, 110, 255), -- 1279
			opacity = 0.42, -- 1280
			smooth = true, -- 1281
			layer = 0 -- 1282
		} -- 1282
	) -- 1282
	uiArt:tryPlacePath( -- 1284
		"assets/art/tex_diorama_ming.clip|ming_brick", -- 1284
		"fe05_porch_wall_r", -- 1284
		doorR + (ctx.uiW - doorR) * 0.5, -- 1284
		threshY + (ctx.uiH - threshY) * 0.5, -- 1284
		math.max(12, ctx.uiW - doorR), -- 1284
		math.max(12, ctx.uiH - threshY), -- 1284
		{ -- 1284
			color = isLowpoly and Color(86, 98, 114, 255) or Color(118, 114, 110, 255), -- 1285
			opacity = 0.42, -- 1286
			smooth = true, -- 1287
			layer = 0 -- 1288
		} -- 1288
	) -- 1288
	local innerWarm = 0.22 + openK * 0.78 + (r1Pulse + r2Pulse) * 0.14 -- 1292
	fillVGradRect( -- 1293
		uiDraw, -- 1294
		doorL, -- 1294
		threshY + 8 * s, -- 1294
		doorW, -- 1294
		doorH - 8 * s, -- 1294
		Color( -- 1295
			46, -- 1295
			32, -- 1295
			20, -- 1295
			math.floor(255 * math.min(1, innerWarm + 0.15) + 0.5) -- 1295
		), -- 1295
		Color( -- 1296
			118, -- 1296
			82, -- 1296
			42, -- 1296
			math.floor(255 * math.min(1, innerWarm) + 0.5) -- 1296
		) -- 1296
	) -- 1296
	local leafW = math.max(26 * s, doorW * (1 - openK * 0.76)) -- 1300
	local leafX = doorL + doorShakeX * (1 - openK) -- 1301
	if not uiArt:tryPlacePath( -- 1301
		"assets/art/cutscene_story_parts.clip|tower_porch_door", -- 1303
		"fe05_porch_door_leaf", -- 1304
		leafX + leafW * 0.5, -- 1305
		threshY + 10 * s, -- 1306
		leafW, -- 1307
		doorH - 12 * s, -- 1308
		{ -- 1309
			anchorX = 0.5, -- 1310
			anchorY = 0, -- 1311
			color = isLowpoly and Color(204, 212, 224, 255) or Color(238, 228, 214, 255), -- 1312
			opacity = 0.98, -- 1313
			smooth = true, -- 1314
			layer = 1 -- 1315
		} -- 1315
	) then -- 1315
		local woodCol = isLowpoly and toColor(shadeSurface( -- 1318
			MING_MATERIALS.mingTimberDark.base, -- 1319
			vec3(-0.2, 0.25, -0.95), -- 1319
			4, -- 1319
			1, -- 1319
			TOWER_WEST_LAMP_LIGHT, -- 1319
			MING_MATERIALS.mingTimberDark -- 1319
		)) or Color(76, 54, 38, 255) -- 1319
		uiDraw:drawRect( -- 1321
			Rect(leafX, threshY + 12 * s, leafW, doorH - 14 * s), -- 1322
			woodCol, -- 1323
			1.4, -- 1324
			Color(138, 106, 74, 185) -- 1325
		) -- 1325
	end -- 1325
	local seamGlowA = math.floor(92 + openK * 145 + (r1Pulse + r2Pulse) * 48 + 0.5) -- 1330
	fillRadialGlow( -- 1331
		uiGlow, -- 1332
		doorCx + openK * 24 * s, -- 1332
		threshY + 14 * s, -- 1332
		(92 + openK * 120) * s, -- 1333
		(26 + openK * 58) * s, -- 1333
		Color( -- 1334
			246, -- 1334
			204, -- 1334
			134, -- 1334
			math.min(220, seamGlowA) -- 1334
		), -- 1334
		Color(220, 156, 72, 0), -- 1335
		18 -- 1336
	) -- 1336
	local kx = ox + ____exports.TOWER_SHOT_LAYOUT.knockHandX * s -- 1340
	local ky = oy + ____exports.TOWER_SHOT_LAYOUT.knockHandY * s -- 1341
	if k1Pulse > 0.08 or k2Pulse > 0.08 then -- 1341
		local amp = math.max(k1Pulse, k2Pulse) -- 1343
		local r = (18 + (1 - amp) * 34) * s -- 1344
		strokeEllipse( -- 1345
			uiInkDraw, -- 1345
			kx + 24 * s, -- 1345
			ky, -- 1345
			r, -- 1345
			r * 0.85, -- 1345
			1.8 * s, -- 1345
			toColor( -- 1345
				PALETTE.amberCore, -- 1345
				math.floor(210 * amp + 0.5) -- 1345
			), -- 1345
			24 -- 1345
		) -- 1345
	end -- 1345
	if r1Pulse > 0.08 or r2Pulse > 0.08 then -- 1345
		local amp = math.max(r1Pulse, r2Pulse) -- 1348
		local r = (24 + (1 - amp) * 42) * s -- 1349
		strokeEllipse( -- 1350
			uiInkDraw, -- 1350
			doorCx + 30 * s, -- 1350
			ky + 16 * s, -- 1350
			r, -- 1350
			r * 0.9, -- 1350
			1.6 * s, -- 1350
			toColor( -- 1350
				PALETTE.amber, -- 1350
				math.floor(185 * amp + 0.5) -- 1350
			), -- 1350
			24 -- 1350
		) -- 1350
	end -- 1350
	if openK > 0.05 then -- 1350
		local lanX = ox + ____exports.TOWER_SHOT_LAYOUT.doorLanternX * s + (1 - openK) * 42 * s -- 1355
		local lanY = oy + ____exports.TOWER_SHOT_LAYOUT.doorLanternY * s -- 1356
		uiInkDraw:drawPolygon( -- 1358
			{ -- 1358
				Vec2(lanX + 76 * s, lanY + 42 * s), -- 1359
				Vec2(lanX + 12 * s, lanY + 34 * s), -- 1360
				Vec2(lanX + 8 * s, lanY + 12 * s), -- 1361
				Vec2(lanX + 78 * s, lanY + 12 * s) -- 1362
			}, -- 1362
			Color( -- 1363
				54, -- 1363
				48, -- 1363
				44, -- 1363
				math.floor(240 * openK + 0.5) -- 1363
			), -- 1363
			1, -- 1363
			Color( -- 1363
				98, -- 1363
				86, -- 1363
				74, -- 1363
				math.floor(180 * openK + 0.5) -- 1363
			) -- 1363
		) -- 1363
		self:drawMingLantern( -- 1364
			uiInkDraw, -- 1364
			uiGlow, -- 1364
			lanX, -- 1364
			lanY - 14 * s, -- 1364
			1.08 * s, -- 1364
			openK, -- 1364
			1 -- 1364
		) -- 1364
		fillRadialGlow( -- 1366
			uiGlow, -- 1367
			kx + 12 * s, -- 1367
			ky - 14 * s, -- 1367
			148 * s, -- 1368
			128 * s, -- 1368
			Color( -- 1369
				246, -- 1369
				208, -- 1369
				142, -- 1369
				math.floor(98 * openK + 0.5) -- 1369
			), -- 1369
			Color(232, 174, 92, 0), -- 1370
			18 -- 1371
		) -- 1371
	end -- 1371
	local stepInX = openK * 44 * s -- 1376
	local xiaomanX = doorCx - 66 * s + stepInX -- 1377
	local xiaomanY = threshY - 2 * s -- 1378
	uiDraw:drawEllipse( -- 1380
		Vec2(xiaomanX, xiaomanY + 2 * s), -- 1380
		34 * s, -- 1380
		8 * s, -- 1380
		Color(4, 6, 12, 190) -- 1380
	) -- 1380
	local childSlot = (k1Pulse > 0.25 or k2Pulse > 0.25) and "child_knock" or (openK > 0.45 and "child_offer" or "child_idle") -- 1381
	uiArt:tryPlace( -- 1382
		childSlot, -- 1382
		"fe05_porch_child", -- 1382
		xiaomanX, -- 1382
		xiaomanY, -- 1382
		108 * s, -- 1382
		148 * s, -- 1382
		{facing = 1, opacity = 0.98, layer = 2} -- 1382
	) -- 1382
	if openK > 0.15 then -- 1382
		local wristX = xiaomanX + 22 * s -- 1387
		local wristY = xiaomanY + 76 * s -- 1388
		uiInkDraw:drawRect( -- 1389
			Rect(wristX - 7 * s, wristY - 5 * s, 14 * s, 11 * s), -- 1390
			Color( -- 1391
				142, -- 1391
				118, -- 1391
				84, -- 1391
				math.floor(245 * openK + 0.5) -- 1391
			), -- 1391
			1, -- 1392
			Color( -- 1393
				222, -- 1393
				192, -- 1393
				128, -- 1393
				math.floor(235 * openK + 0.5) -- 1393
			) -- 1393
		) -- 1393
		uiInkDraw:drawSegment( -- 1395
			Vec2(wristX - 8 * s, wristY), -- 1396
			Vec2(wristX + 8 * s, wristY + 2 * s), -- 1397
			2 * s, -- 1398
			toColor( -- 1399
				CUFF_PALETTE.childCord, -- 1399
				math.floor(240 * openK + 0.5) -- 1399
			) -- 1399
		) -- 1399
	end -- 1399
	if route == "soldier" then -- 1399
		local zhouX = xiaomanX - 72 * s -- 1405
		local zhouY = threshY - 2 * s -- 1406
		uiDraw:drawEllipse( -- 1407
			Vec2(zhouX, zhouY + 2 * s), -- 1407
			42 * s, -- 1407
			9 * s, -- 1407
			Color(4, 6, 12, 190) -- 1407
		) -- 1407
		uiArt:tryPlace( -- 1408
			"soldier_idle", -- 1408
			"fe05_porch_soldier", -- 1408
			zhouX, -- 1408
			zhouY, -- 1408
			146 * s, -- 1408
			206 * s, -- 1408
			{facing = 1, opacity = 0.98, layer = 2} -- 1408
		) -- 1408
		local handMidX = (zhouX + xiaomanX) * 0.5 + 4 * s -- 1412
		local handMidY = threshY + 66 * s -- 1413
		uiInkDraw:drawSegment( -- 1414
			Vec2(zhouX + 20 * s, threshY + 106 * s), -- 1415
			Vec2(handMidX - 2 * s, handMidY), -- 1416
			6.2 * s, -- 1417
			toColor(CUFF_PALETTE.indigoBase, 245) -- 1418
		) -- 1418
		uiInkDraw:drawSegment( -- 1420
			Vec2(handMidX - 9 * s, handMidY + 9 * s), -- 1421
			Vec2(handMidX - 3 * s, handMidY + 13 * s), -- 1422
			1.9 * s, -- 1423
			toColor(CUFF_PALETTE.stitchThread, 240) -- 1424
		) -- 1424
		uiInkDraw:drawSegment( -- 1426
			Vec2(xiaomanX - 14 * s, threshY + 78 * s), -- 1427
			Vec2(handMidX + 2 * s, handMidY), -- 1428
			4.8 * s, -- 1429
			toColor(CUFF_PALETTE.childSleeve, 245) -- 1430
		) -- 1430
		uiInkDraw:drawDot( -- 1432
			Vec2(handMidX, handMidY), -- 1432
			4.8 * s, -- 1432
			toColor(CUFF_PALETTE.skinLight, 245) -- 1432
		) -- 1432
	end -- 1432
end -- 1140
function TowerEndingsPlugin.prototype.drawAct2And3Guardroom(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, route, lampProg, s, ox, oy) -- 1438
	local t = self.seqElapsed -- 1450
	local isLowpoly = route == "child" -- 1451
	local deskY = oy + ____exports.TOWER_SHOT_LAYOUT.deskTopY * s -- 1452
	local ____isLowpoly_13 -- 1455
	if isLowpoly then -- 1455
		____isLowpoly_13 = self:drawF03LowpolyRoomAndWindow( -- 1456
			uiDraw, -- 1456
			uiArt, -- 1456
			uiGlow, -- 1456
			ctx, -- 1456
			lampProg, -- 1456
			s, -- 1456
			ox, -- 1456
			oy -- 1456
		) -- 1456
	else -- 1456
		____isLowpoly_13 = self:drawM03PixelRoomAndWindow( -- 1457
			uiDraw, -- 1457
			uiArt, -- 1457
			uiGlow, -- 1457
			ctx, -- 1457
			s, -- 1457
			ox, -- 1457
			oy -- 1457
		) -- 1457
	end -- 1457
	local paintedRoomOk = ____isLowpoly_13 -- 1455
	if not paintedRoomOk then -- 1455
		local deskTopCol = isLowpoly and toColor(shadeSurface( -- 1461
			MING_MATERIALS.mingTimber.base, -- 1463
			vec3(-0.25, 0.9, -0.35), -- 1464
			0, -- 1465
			1, -- 1466
			lerpLightRig(TOWER_COLD_DAWN_LIGHT, TOWER_WEST_LAMP_LIGHT, lampProg), -- 1467
			MING_MATERIALS.mingTimber -- 1468
		)) or Color(86, 60, 42, 255) -- 1468
		local deskFrontCol = isLowpoly and toColor(shadeSurface( -- 1471
			MING_MATERIALS.mingTimberDark.base, -- 1473
			vec3(0, 0.1, -0.99), -- 1474
			-4, -- 1474
			1, -- 1476
			lerpLightRig(TOWER_COLD_DAWN_LIGHT, TOWER_WEST_LAMP_LIGHT, lampProg), -- 1477
			MING_MATERIALS.mingTimberDark -- 1478
		)) or Color(52, 36, 26, 255) -- 1478
		uiDraw:drawPolygon( -- 1481
			{ -- 1481
				Vec2(0, deskY - 120 * s), -- 1482
				Vec2(ctx.uiW, deskY - 120 * s), -- 1483
				Vec2(ctx.uiW, deskY + 42 * s), -- 1484
				Vec2(0, deskY + 42 * s) -- 1485
			}, -- 1485
			deskTopCol -- 1486
		) -- 1486
		uiDraw:drawRect( -- 1487
			Rect(0, 0, ctx.uiW, deskY - 118 * s), -- 1487
			deskFrontCol -- 1487
		) -- 1487
		local inkX = ox + ____exports.TOWER_SHOT_LAYOUT.inkstoneX * s -- 1488
		local inkY = oy + ____exports.TOWER_SHOT_LAYOUT.inkstoneY * s -- 1489
		uiDraw:drawPolygon( -- 1490
			{ -- 1490
				Vec2(inkX - 38 * s, inkY - 18 * s), -- 1491
				Vec2(inkX + 38 * s, inkY - 18 * s), -- 1492
				Vec2(inkX + 32 * s, inkY + 18 * s), -- 1493
				Vec2(inkX - 32 * s, inkY + 18 * s) -- 1494
			}, -- 1494
			Color(38, 44, 52, 255), -- 1495
			1.2, -- 1495
			Color(96, 106, 118, 185) -- 1495
		) -- 1495
	end -- 1495
	local lx = isLowpoly and ox + lerp(____exports.TOWER_SHOT_LAYOUT.lampDeskX, ____exports.TOWER_SHOT_LAYOUT.lampWindowX, lampProg) * s or ox + ____exports.TOWER_SHOT_LAYOUT.lampDeskX * s -- 1499
	local ly = isLowpoly and oy + (lerp(____exports.TOWER_SHOT_LAYOUT.lampDeskY, ____exports.TOWER_SHOT_LAYOUT.lampWindowY, lampProg) + math.sin(math.pi * lampProg) * 34) * s or oy + ____exports.TOWER_SHOT_LAYOUT.lampDeskY * s -- 1502
	local lampWarmth = isLowpoly and 0.45 + 0.55 * lampProg or 0.92 -- 1505
	if not paintedRoomOk then -- 1505
		self:drawMingLantern( -- 1507
			uiInkDraw, -- 1507
			uiGlow, -- 1507
			lx, -- 1507
			ly, -- 1507
			1.02 * s, -- 1507
			1, -- 1507
			lampWarmth -- 1507
		) -- 1507
	elseif isLowpoly then -- 1507
		local moveVis = lampProg < 0.92 and 1 - smoothstep(0.75, 0.96, lampProg) or 0 -- 1510
		if moveVis > 0.03 then -- 1510
			self:drawMingLantern( -- 1512
				uiInkDraw, -- 1512
				uiGlow, -- 1512
				lx, -- 1512
				ly, -- 1512
				0.92 * s, -- 1512
				moveVis * 0.92, -- 1512
				lampWarmth -- 1512
			) -- 1512
		end -- 1512
		local flicker = 0.92 + 0.08 * math.sin(self.animTime * 7.2) -- 1514
		fillRadialGlow( -- 1515
			uiGlow, -- 1516
			lx, -- 1517
			ly + 4 * s, -- 1518
			118 * s * flicker * (0.65 + 0.45 * lampProg), -- 1519
			118 * s * flicker * (0.65 + 0.45 * lampProg), -- 1520
			Color( -- 1521
				250, -- 1521
				208, -- 1521
				132, -- 1521
				math.floor((78 + 56 * lampProg) * flicker + 0.5) -- 1521
			), -- 1521
			Color(228, 162, 74, 0), -- 1522
			16 -- 1523
		) -- 1523
	else -- 1523
		local flicker = 0.92 + 0.08 * math.sin(self.animTime * 6.8) -- 1527
		fillRadialGlow( -- 1528
			uiGlow, -- 1529
			ox + 266 * s, -- 1530
			oy + 272 * s, -- 1531
			148 * s * flicker, -- 1532
			138 * s * flicker, -- 1533
			Color( -- 1534
				252, -- 1534
				212, -- 1534
				138, -- 1534
				math.floor(88 * flicker + 0.5) -- 1534
			), -- 1534
			Color(232, 168, 76, 0), -- 1535
			16 -- 1536
		) -- 1536
	end -- 1536
	if isLowpoly and lampProg > 0.04 then -- 1536
		local beamA = math.floor(62 * lampProg + 0.5) -- 1542
		fillGradQuad( -- 1543
			uiGlow, -- 1544
			lx + 10 * s, -- 1545
			ly + 30 * s, -- 1545
			Color(248, 206, 134, beamA), -- 1545
			lx + 10 * s, -- 1546
			ly - 32 * s, -- 1546
			Color( -- 1546
				248, -- 1546
				206, -- 1546
				134, -- 1546
				math.floor(beamA * 0.72 + 0.5) -- 1546
			), -- 1546
			ox + (____exports.TOWER_SHOT_LAYOUT.bookX + ____exports.TOWER_SHOT_LAYOUT.bookW * 0.92) * s, -- 1547
			oy + (____exports.TOWER_SHOT_LAYOUT.row2Y - 58) * s, -- 1547
			Color(242, 198, 124, 0), -- 1547
			ox + (____exports.TOWER_SHOT_LAYOUT.bookX + ____exports.TOWER_SHOT_LAYOUT.bookW * 0.85) * s, -- 1548
			oy + (____exports.TOWER_SHOT_LAYOUT.row1Y + 48) * s, -- 1548
			Color(242, 198, 124, 0) -- 1548
		) -- 1548
	end -- 1548
	local bookReveal = smoothstep(____exports.TOWER_ENDING_TIMINGS.indoorCutSec, 1.85, t) -- 1553
	if bookReveal > 0.02 then -- 1553
		self:drawRegisterBook( -- 1555
			uiDraw, -- 1555
			uiInkDraw, -- 1555
			uiArt, -- 1555
			uiGlow, -- 1555
			ctx, -- 1555
			route, -- 1555
			bookReveal, -- 1555
			lampProg, -- 1555
			s, -- 1555
			ox, -- 1555
			oy -- 1555
		) -- 1555
	end -- 1555
	self:drawDeskPropsAndBowl( -- 1559
		uiDraw, -- 1559
		uiInkDraw, -- 1559
		uiArt, -- 1559
		uiGlow, -- 1559
		ctx, -- 1559
		route, -- 1559
		s, -- 1559
		ox, -- 1559
		oy -- 1559
	) -- 1559
end -- 1438
function TowerEndingsPlugin.prototype.drawF03LowpolyRoomAndWindow(self, uiDraw, uiArt, uiGlow, ctx, lampProg, s, ox, oy) -- 1562
	local scaleCover = math.max(ctx.uiW / 960, ctx.uiH / 540) -- 1572
	local imgW = 960 * scaleCover -- 1573
	local imgH = 540 * scaleCover -- 1574
	local placedCold = uiArt:tryPlacePath( -- 1575
		"assets/art/cg_tower_desk_cold.png", -- 1576
		"fe05_f03_bg_cold", -- 1577
		ctx.uiW * 0.5, -- 1578
		ctx.uiH * 0.5, -- 1579
		imgW, -- 1580
		imgH, -- 1581
		{ -- 1582
			anchorX = 0.5, -- 1583
			anchorY = 0.5, -- 1584
			color = Color( -- 1585
				math.floor(212 + 43 * lampProg + 0.5), -- 1586
				math.floor(220 + 22 * lampProg + 0.5), -- 1587
				math.floor(238 - 36 * lampProg + 0.5), -- 1588
				255 -- 1589
			), -- 1589
			opacity = 1, -- 1591
			smooth = true, -- 1592
			layer = -8 -- 1593
		} -- 1593
	) -- 1593
	if placedCold then -- 1593
		if lampProg > 0.02 then -- 1593
			local wx = ox + ____exports.TOWER_SHOT_LAYOUT.westWindowX * s -- 1599
			local wy = oy + ____exports.TOWER_SHOT_LAYOUT.westWindowY * s -- 1600
			local ww = ____exports.TOWER_SHOT_LAYOUT.westWindowW * s -- 1601
			fillRadialGlow( -- 1602
				uiGlow, -- 1603
				wx + ww * 0.58, -- 1603
				wy + 22 * s, -- 1603
				580 * s, -- 1604
				420 * s, -- 1604
				Color( -- 1605
					248, -- 1605
					198, -- 1605
					122, -- 1605
					math.floor(92 * lampProg + 0.5) -- 1605
				), -- 1605
				Color(216, 152, 68, 0), -- 1606
				20 -- 1607
			) -- 1607
		end -- 1607
		return true -- 1610
	end -- 1610
	local light = lerpLightRig(TOWER_COLD_DAWN_LIGHT, TOWER_WEST_LAMP_LIGHT, lampProg) -- 1614
	local wallTop = lerpRGBA( -- 1615
		rgba(18, 24, 38, 255), -- 1615
		rgba(46, 36, 28, 255), -- 1615
		lampProg -- 1615
	) -- 1615
	local wallBot = lerpRGBA( -- 1616
		rgba(12, 16, 26, 255), -- 1616
		rgba(28, 22, 20, 255), -- 1616
		lampProg -- 1616
	) -- 1616
	fillVGradRect( -- 1617
		uiDraw, -- 1617
		0, -- 1617
		0, -- 1617
		ctx.uiW, -- 1617
		ctx.uiH, -- 1617
		toColor(wallBot), -- 1617
		toColor(wallTop) -- 1617
	) -- 1617
	local wx = ox + ____exports.TOWER_SHOT_LAYOUT.westWindowX * s -- 1618
	local wy = oy + ____exports.TOWER_SHOT_LAYOUT.westWindowY * s -- 1619
	local ww = ____exports.TOWER_SHOT_LAYOUT.westWindowW * s -- 1620
	local wh = ____exports.TOWER_SHOT_LAYOUT.westWindowH * s -- 1621
	fillVGradRect( -- 1622
		uiDraw, -- 1622
		wx, -- 1622
		wy, -- 1622
		ww, -- 1622
		wh, -- 1622
		Color(34, 44, 62, 255), -- 1622
		Color(16, 24, 40, 255) -- 1622
	) -- 1622
	local sillCol = shadeSurface( -- 1623
		MING_MATERIALS.mingStoneStep.base, -- 1623
		vec3(0, 0.94, -0.34), -- 1623
		6, -- 1623
		1, -- 1623
		light, -- 1623
		MING_MATERIALS.mingStoneStep -- 1623
	) -- 1623
	uiDraw:drawRect( -- 1624
		Rect(wx - 12 * s, wy - 14 * s, ww + 24 * s, 18 * s), -- 1624
		toColor(sillCol) -- 1624
	) -- 1624
	return false -- 1625
end -- 1562
function TowerEndingsPlugin.prototype.drawM03PixelRoomAndWindow(self, uiDraw, uiArt, uiGlow, ctx, s, ox, oy) -- 1628
	local scaleCover = math.max(ctx.uiW / 960, ctx.uiH / 540) -- 1637
	local imgW = 960 * scaleCover -- 1638
	local imgH = 540 * scaleCover -- 1639
	local placedWarm = uiArt:tryPlacePath( -- 1640
		"assets/art/cg_tower_desk_warm.png", -- 1641
		"fe05_m03_bg_warm", -- 1642
		ctx.uiW * 0.5, -- 1643
		ctx.uiH * 0.5, -- 1644
		imgW, -- 1645
		imgH, -- 1646
		{ -- 1647
			anchorX = 0.5, -- 1648
			anchorY = 0.5, -- 1649
			opacity = 1, -- 1650
			smooth = true, -- 1651
			layer = -8 -- 1652
		} -- 1652
	) -- 1652
	if placedWarm then -- 1652
		fillRadialGlow( -- 1656
			uiGlow, -- 1657
			ox + 260 * s, -- 1657
			oy + 416 * s, -- 1657
			520 * s, -- 1658
			360 * s, -- 1658
			Color(246, 202, 134, 62), -- 1659
			Color(220, 158, 76, 0), -- 1660
			20 -- 1661
		) -- 1661
		return true -- 1663
	end -- 1663
	fillVGradRect( -- 1666
		uiDraw, -- 1667
		0, -- 1667
		0, -- 1667
		ctx.uiW, -- 1667
		ctx.uiH, -- 1667
		Color(26, 21, 20, 255), -- 1668
		Color(46, 36, 30, 255) -- 1669
	) -- 1669
	local groupX = ox + 210 * s -- 1671
	local groupY = oy + 300 * s -- 1672
	uiArt:tryPlace( -- 1673
		"soldier_idle", -- 1673
		"fe05_m03_room_soldier", -- 1673
		groupX - 38 * s, -- 1673
		groupY, -- 1673
		118 * s, -- 1673
		166 * s, -- 1673
		{facing = 1, opacity = 0.9, layer = 1} -- 1673
	) -- 1673
	uiArt:tryPlace( -- 1676
		"child_idle", -- 1676
		"fe05_m03_room_child", -- 1676
		groupX + 42 * s, -- 1676
		groupY, -- 1676
		86 * s, -- 1676
		116 * s, -- 1676
		{facing = 1, opacity = 0.92, layer = 1} -- 1676
	) -- 1676
	return false -- 1679
end -- 1628
function TowerEndingsPlugin.prototype.drawRegisterBook(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, route, reveal, lampProg, s, ox, oy) -- 1682
	local t = self.seqElapsed -- 1695
	local bx = ox + ____exports.TOWER_SHOT_LAYOUT.bookX * s -- 1696
	local by = oy + ____exports.TOWER_SHOT_LAYOUT.bookY * s -- 1697
	local bw = ____exports.TOWER_SHOT_LAYOUT.bookW * s -- 1698
	local bh = ____exports.TOWER_SHOT_LAYOUT.bookH * s -- 1699
	local midX = bx + bw * 0.5 -- 1700
	local midY = by + bh * 0.5 -- 1701
	uiDraw:drawRect( -- 1704
		Rect(bx - 6 * s, by - 8 * s, bw + 14 * s, bh + 10 * s), -- 1704
		Color( -- 1704
			10, -- 1704
			11, -- 1704
			16, -- 1704
			math.floor(108 * reveal + 0.5) -- 1704
		) -- 1704
	) -- 1704
	uiDraw:drawRect( -- 1705
		Rect(bx - 12 * s, by + 12 * s, 15 * s, bh - 24 * s), -- 1705
		Color( -- 1705
			32, -- 1705
			46, -- 1705
			62, -- 1705
			math.floor(235 * reveal + 0.5) -- 1705
		), -- 1705
		1, -- 1705
		Color( -- 1705
			86, -- 1705
			104, -- 1705
			124, -- 1705
			math.floor(165 * reveal + 0.5) -- 1705
		) -- 1705
	) -- 1705
	if not uiArt:tryPlace( -- 1705
		"ink_song_paper", -- 1708
		"fe05_registry_paper", -- 1708
		midX, -- 1708
		midY, -- 1708
		bw, -- 1708
		bh, -- 1708
		{opacity = 0.98 * reveal, layer = 1} -- 1708
	) then -- 1708
		uiDraw:drawRect( -- 1709
			Rect(bx, by, bw, bh), -- 1710
			toColor( -- 1711
				PALETTE.xuanPaper, -- 1711
				math.floor(248 * reveal + 0.5) -- 1711
			), -- 1711
			1, -- 1712
			toColor( -- 1713
				PALETTE.silkDim, -- 1713
				math.floor(180 * reveal + 0.5) -- 1713
			) -- 1713
		) -- 1713
	end -- 1713
	local paperWarm = route == "child" and 0.18 + 0.82 * lampProg or 0.72 -- 1718
	fillRadialGlow( -- 1719
		uiGlow, -- 1720
		bx + bw * 0.34, -- 1720
		by + bh * 0.48, -- 1720
		bw * 0.58, -- 1721
		bh * 0.52, -- 1721
		Color( -- 1722
			246, -- 1722
			214, -- 1722
			156, -- 1722
			math.floor(44 * paperWarm * reveal + 0.5) -- 1722
		), -- 1722
		Color(238, 198, 128, 0), -- 1723
		16 -- 1724
	) -- 1724
	local padX = 44 * s -- 1728
	local padY = 32 * s -- 1729
	local inX = bx + padX -- 1730
	local inY = by + padY -- 1731
	local inW = bw - padX * 2 -- 1732
	local inH = bh - padY * 2 -- 1733
	local redSilk = toColor( -- 1734
		PALETTE.rouge, -- 1734
		math.floor(132 * reveal + 0.5) -- 1734
	) -- 1734
	local redFaint = toColor( -- 1735
		PALETTE.rouge, -- 1735
		math.floor(70 * reveal + 0.5) -- 1735
	) -- 1735
	uiInkDraw:drawRect( -- 1736
		Rect(inX, inY, inW, inH), -- 1736
		Color(0, 0, 0, 0), -- 1736
		1, -- 1736
		redSilk -- 1736
	) -- 1736
	uiInkDraw:drawRect( -- 1737
		Rect(inX + 4 * s, inY + 4 * s, inW - 8 * s, inH - 8 * s), -- 1737
		Color(0, 0, 0, 0), -- 1737
		0.6, -- 1737
		redFaint -- 1737
	) -- 1737
	local headY = inY + inH - 28 * s -- 1740
	ctx.texts:put( -- 1741
		"md", -- 1741
		"北塔值夜收籍 · 末页", -- 1741
		inX + 18 * s, -- 1741
		headY, -- 1741
		toColor(PALETTE.xuanInk), -- 1741
		0, -- 1741
		0.5, -- 1741
		"Left", -- 1741
		2.2, -- 1741
		0.96 * reveal, -- 1741
		0 -- 1741
	) -- 1741
	ctx.texts:put( -- 1742
		"xs", -- 1742
		"宁村北塔", -- 1742
		inX + inW - 18 * s, -- 1742
		headY, -- 1742
		toColor(PALETTE.xuanInkSub), -- 1742
		1, -- 1742
		0.5, -- 1742
		"Right", -- 1742
		1.8, -- 1742
		0.8 * reveal, -- 1742
		0 -- 1742
	) -- 1742
	uiInkDraw:drawSegment( -- 1743
		Vec2(inX + 14 * s, headY - 22 * s), -- 1743
		Vec2(inX + inW - 14 * s, headY - 22 * s), -- 1743
		0.9, -- 1743
		redSilk -- 1743
	) -- 1743
	local row1Y = oy + ____exports.TOWER_SHOT_LAYOUT.row1Y * s -- 1746
	local row1SubY = oy + ____exports.TOWER_SHOT_LAYOUT.row1SubY * s -- 1747
	local r1Prog = smoothstep(____exports.TOWER_ENDING_TIMINGS.row1StartSec, ____exports.TOWER_ENDING_TIMINGS.row1EndSec, t) -- 1748
	ctx.texts:put( -- 1749
		"sm", -- 1749
		"肆拾壹", -- 1749
		inX + 18 * s, -- 1749
		row1Y, -- 1749
		toColor(PALETTE.rouge), -- 1749
		0, -- 1749
		0.5, -- 1749
		"Left", -- 1749
		1, -- 1749
		0.94 * reveal, -- 1749
		0 -- 1749
	) -- 1749
	if r1Prog > 0.02 then -- 1749
		ctx.texts:put( -- 1751
			"md", -- 1751
			joinPrefixTokens(ROW1_TOKENS, r1Prog), -- 1751
			inX + 96 * s, -- 1751
			row1Y, -- 1751
			toColor(PALETTE.xuanInk), -- 1751
			0, -- 1751
			0.5, -- 1751
			"Left", -- 1751
			1.6, -- 1751
			0.96 * math.min(1, r1Prog * 1.4), -- 1751
			0 -- 1751
		) -- 1751
	end -- 1751
	if r1Prog > 0.65 then -- 1751
		local subA = smoothstep(0.65, 1, r1Prog) * reveal -- 1754
		local subText = route == "child" and "怀黄铜指南针、手书一纸；守城戍卒周戍所托。" or "与守城戍卒同行抵塔，安然入室。" -- 1755
		ctx.texts:put( -- 1758
			"xs", -- 1758
			subText, -- 1758
			inX + 96 * s, -- 1758
			row1SubY, -- 1758
			toColor(PALETTE.xuanInkSub), -- 1758
			0, -- 1758
			0.5, -- 1758
			"Left", -- 1758
			0.6, -- 1758
			0.88 * subA, -- 1758
			0 -- 1758
		) -- 1758
	end -- 1758
	uiInkDraw:drawSegment( -- 1760
		Vec2(inX + 16 * s, row1SubY - 24 * s), -- 1760
		Vec2(inX + inW - 16 * s, row1SubY - 24 * s), -- 1760
		0.7, -- 1760
		redFaint -- 1760
	) -- 1760
	local row2Y = oy + ____exports.TOWER_SHOT_LAYOUT.row2Y * s -- 1763
	local row2SubY = oy + ____exports.TOWER_SHOT_LAYOUT.row2SubY * s -- 1764
	ctx.texts:put( -- 1765
		"sm", -- 1765
		"肆拾贰", -- 1765
		inX + 18 * s, -- 1765
		row2Y, -- 1765
		toColor(PALETTE.rouge), -- 1765
		0, -- 1765
		0.5, -- 1765
		"Left", -- 1765
		1, -- 1765
		0.94 * reveal, -- 1765
		0 -- 1765
	) -- 1765
	if route == "child" then -- 1765
		local lineA = math.floor((105 + 55 * lampProg) * reveal + 0.5) -- 1769
		uiInkDraw:drawSegment( -- 1770
			Vec2(inX + 96 * s, row2Y - 9 * s), -- 1771
			Vec2(inX + inW - 26 * s, row2Y - 9 * s), -- 1772
			1, -- 1773
			toColor(PALETTE.xuanInkSub, lineA) -- 1774
		) -- 1774
	else -- 1774
		local r2Prog = smoothstep(4.6, 5.55, t) -- 1778
		if r2Prog <= 0.02 then -- 1778
			uiInkDraw:drawSegment( -- 1780
				Vec2(inX + 96 * s, row2Y - 9 * s), -- 1781
				Vec2(inX + inW - 26 * s, row2Y - 9 * s), -- 1782
				0.9, -- 1783
				toColor( -- 1784
					PALETTE.xuanInkSub, -- 1784
					math.floor(105 * reveal + 0.5) -- 1784
				) -- 1784
			) -- 1784
		else -- 1784
			ctx.texts:put( -- 1787
				"md", -- 1787
				joinPrefixTokens(ROW2_SOLDIER_TOKENS, r2Prog), -- 1787
				inX + 96 * s, -- 1787
				row2Y, -- 1787
				toColor(PALETTE.xuanInk), -- 1787
				0, -- 1787
				0.5, -- 1787
				"Left", -- 1787
				1.6, -- 1787
				0.96 * math.min(1, r2Prog * 1.4), -- 1787
				0 -- 1787
			) -- 1787
			if r2Prog > 0.65 then -- 1787
				local subA = smoothstep(0.65, 1, r2Prog) * reveal -- 1789
				ctx.texts:put( -- 1790
					"xs", -- 1790
					"守城戍卒亲口报出姓名，两人俱安。", -- 1790
					inX + 96 * s, -- 1790
					row2SubY, -- 1790
					toColor(PALETTE.xuanInkSub), -- 1790
					0, -- 1790
					0.5, -- 1790
					"Left", -- 1790
					0.6, -- 1790
					0.88 * subA, -- 1790
					0 -- 1790
				) -- 1790
			end -- 1790
		end -- 1790
	end -- 1790
	uiInkDraw:drawSegment( -- 1794
		Vec2(inX + 16 * s, row2SubY - 24 * s), -- 1794
		Vec2(inX + inW - 16 * s, row2SubY - 24 * s), -- 1794
		0.7, -- 1794
		redFaint -- 1794
	) -- 1794
	local colophonA = smoothstep(6.7, 7.6, t) * reveal -- 1797
	if colophonA > 0.02 then -- 1797
		local signY = inY + 34 * s -- 1799
		ctx.texts:put( -- 1800
			"banner", -- 1800
			"向西守望", -- 1800
			midX - 24 * s, -- 1800
			signY, -- 1800
			toColor(PALETTE.xuanInk), -- 1800
			0.5, -- 1800
			0.5, -- 1800
			"Center", -- 1800
			6, -- 1800
			0.88 * colophonA, -- 1800
			0 -- 1800
		) -- 1800
	end -- 1800
	self:drawGuardBrushHand( -- 1804
		uiInkDraw, -- 1804
		uiArt, -- 1804
		route, -- 1804
		s, -- 1804
		ox, -- 1804
		oy -- 1804
	) -- 1804
end -- 1682
function TowerEndingsPlugin.prototype.drawGuardBrushHand(self, uiInkDraw, uiArt, route, s, ox, oy) -- 1807
	local t = self.seqElapsed -- 1815
	local hoverX = ox + ____exports.TOWER_SHOT_LAYOUT.brushHoverTipX * s -- 1816
	local hoverY = oy + ____exports.TOWER_SHOT_LAYOUT.brushHoverTipY * s -- 1817
	local row1X0 = hoverX -- 1818
	local row1X1 = hoverX + 142 * s -- 1819
	local row1Y = oy + ____exports.TOWER_SHOT_LAYOUT.row1Y * s -- 1820
	local tipX = hoverX -- 1822
	local tipY = hoverY -- 1823
	local alpha = 0 -- 1824
	local lifted = 0 -- 1825
	if t >= 2 and t < ____exports.TOWER_ENDING_TIMINGS.row1EndSec then -- 1825
		local k = smoothstep(____exports.TOWER_ENDING_TIMINGS.row1StartSec, ____exports.TOWER_ENDING_TIMINGS.row1EndSec, t) -- 1829
		tipX = lerp(row1X0, row1X1, k) -- 1830
		tipY = row1Y + math.sin(k * math.pi * 6) * 3.5 * s -- 1831
		alpha = smoothstep(2, 2.2, t) -- 1832
		lifted = (1 - smoothstep(2.12, 2.22, t)) * 12 * s -- 1833
	elseif t >= ____exports.TOWER_ENDING_TIMINGS.row1EndSec and t < ____exports.TOWER_ENDING_TIMINGS.pivotEndSec then -- 1833
		local moveK = smoothstep(____exports.TOWER_ENDING_TIMINGS.row1EndSec, 3.6, t) -- 1836
		tipX = lerp(row1X1, hoverX, moveK) -- 1837
		tipY = lerp(row1Y, hoverY, moveK) -- 1838
		alpha = 1 -- 1839
		lifted = 9 * s + math.sin(self.animTime * 2.4) * 1.2 * s -- 1840
	elseif route == "child" and t >= ____exports.TOWER_ENDING_TIMINGS.pivotEndSec and t < 4.95 then -- 1840
		local outK = smoothstep(____exports.TOWER_ENDING_TIMINGS.pivotEndSec, 4.95, t) -- 1843
		tipX = hoverX + outK * 140 * s -- 1844
		tipY = hoverY + outK * 46 * s -- 1845
		lifted = (9 + outK * 28) * s -- 1846
		alpha = 1 - outK -- 1847
	elseif route == "soldier" and t >= ____exports.TOWER_ENDING_TIMINGS.pivotEndSec and t < 6.05 then -- 1847
		if t < 4.6 then -- 1847
			local dipK = smoothstep(____exports.TOWER_ENDING_TIMINGS.pivotEndSec, 4.6, t) -- 1851
			tipX = hoverX -- 1852
			tipY = hoverY -- 1853
			lifted = lerp(9 * s, 0, dipK) -- 1854
			alpha = 1 -- 1855
		elseif t < 5.55 then -- 1855
			local wK = smoothstep(4.6, 5.55, t) -- 1857
			tipX = lerp(hoverX, hoverX + 216 * s, wK) -- 1858
			tipY = hoverY - 2 * s + math.sin(wK * math.pi * 8) * 3.2 * s -- 1859
			lifted = 0 -- 1860
			alpha = 1 -- 1861
		else -- 1861
			local outK = smoothstep(5.55, 6.05, t) -- 1863
			tipX = hoverX + 216 * s + outK * 115 * s -- 1864
			tipY = hoverY + outK * 52 * s -- 1865
			lifted = outK * 24 * s -- 1866
			alpha = 1 - outK -- 1867
		end -- 1867
	end -- 1867
	if alpha <= 0.02 then -- 1867
		return -- 1872
	end -- 1872
	local a = math.floor(255 * clamp01(alpha) + 0.5) -- 1875
	local bx = tipX -- 1876
	local by = tipY + lifted -- 1877
	uiInkDraw:drawEllipse( -- 1879
		Vec2(tipX + 4 * s, tipY - 3 * s), -- 1879
		(5 + lifted * 0.22) * s, -- 1879
		2.8 * s, -- 1879
		Color( -- 1879
			20, -- 1879
			18, -- 1879
			16, -- 1879
			math.floor(78 * alpha + 0.5) -- 1879
		) -- 1879
	) -- 1879
	if uiArt:tryPlacePath( -- 1879
		"assets/art/cutscene_story_parts.clip|guard_brush_hand", -- 1882
		"fe05_guard_brush_hand", -- 1883
		bx, -- 1884
		by, -- 1885
		344 * s, -- 1886
		268 * s, -- 1887
		{ -- 1888
			anchorX = 0.03, -- 1889
			anchorY = 0.03, -- 1890
			opacity = clamp01(alpha), -- 1891
			smooth = true, -- 1892
			layer = 6 -- 1893
		} -- 1893
	) then -- 1893
		return -- 1896
	end -- 1896
	uiInkDraw:drawPolygon( -- 1899
		{ -- 1899
			Vec2(bx, by), -- 1900
			Vec2(bx + 15 * s, by - 4 * s), -- 1901
			Vec2(bx + 10 * s, by + 8 * s) -- 1902
		}, -- 1902
		Color(22, 22, 26, a) -- 1903
	) -- 1903
	uiInkDraw:drawSegment( -- 1904
		Vec2(bx + 12 * s, by + 2 * s), -- 1904
		Vec2(bx + 122 * s, by + 34 * s), -- 1904
		6.8 * s, -- 1904
		Color(142, 110, 74, a) -- 1904
	) -- 1904
end -- 1807
function TowerEndingsPlugin.prototype.drawDeskPropsAndBowl(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, route, s, ox, oy) -- 1907
	local t = self.seqElapsed -- 1918
	local ncX = ox + ____exports.TOWER_SHOT_LAYOUT.needleCaseDeskX * s -- 1919
	local ncY = oy + ____exports.TOWER_SHOT_LAYOUT.needleCaseDeskY * s -- 1920
	local bowlX = ox + ____exports.TOWER_SHOT_LAYOUT.bowlRimX * s -- 1921
	local bowlY = oy + ____exports.TOWER_SHOT_LAYOUT.bowlRimY * s -- 1922
	if route == "child" then -- 1922
		local propA = smoothstep(1.55, 2.05, t) -- 1925
		if propA > 0.02 then -- 1925
			self:drawNeedleCaseOnDesk( -- 1927
				uiDraw, -- 1927
				uiInkDraw, -- 1927
				uiArt, -- 1927
				ncX + 42 * s, -- 1927
				ncY - 22 * s, -- 1927
				s, -- 1927
				propA, -- 1927
				true -- 1927
			) -- 1927
		end -- 1927
		local noteReadA = smoothstep(1.65, 2.1, t) * (1 - smoothstep(3.65, 4.15, t)) -- 1929
		if noteReadA > 0.02 then -- 1929
			local cardX = ncX + 52 * s -- 1931
			local cardY = ncY + 72 * s -- 1932
			uiInkDraw:drawRect( -- 1933
				Rect(cardX - 118 * s, cardY - 30 * s, 236 * s, 60 * s), -- 1934
				toColor( -- 1935
					PALETTE.xuanPaper, -- 1935
					math.floor(238 * noteReadA + 0.5) -- 1935
				), -- 1935
				1, -- 1936
				toColor( -- 1937
					PALETTE.rouge, -- 1937
					math.floor(110 * noteReadA + 0.5) -- 1937
				) -- 1937
			) -- 1937
			ctx.texts:put( -- 1939
				"xs", -- 1939
				NEEDLE_NOTE_LINES[1], -- 1939
				cardX, -- 1939
				cardY + 10 * s, -- 1939
				toColor(PALETTE.xuanInk), -- 1939
				0.5, -- 1939
				0.5, -- 1939
				"Center", -- 1939
				0.6, -- 1939
				0.94 * noteReadA, -- 1939
				0 -- 1939
			) -- 1939
			ctx.texts:put( -- 1940
				"xs", -- 1940
				"—— " .. NEEDLE_NOTE_LINES[2], -- 1940
				cardX + 74 * s, -- 1940
				cardY - 12 * s, -- 1940
				toColor(PALETTE.xuanInkSub), -- 1940
				1, -- 1940
				0.5, -- 1940
				"Right", -- 1940
				0.8, -- 1940
				0.88 * noteReadA, -- 1940
				0 -- 1940
			) -- 1940
		end -- 1940
		local bowlK = smoothstep(4.35, 5.15, t) -- 1942
		if bowlK > 0.02 then -- 1942
			local bx = lerp(bowlX + 135 * s, bowlX, bowlK) -- 1944
			self:drawWarmPorcelainBowl( -- 1945
				uiDraw, -- 1945
				uiInkDraw, -- 1945
				uiArt, -- 1945
				uiGlow, -- 1945
				bx, -- 1945
				bowlY, -- 1945
				s, -- 1945
				bowlK, -- 1945
				false, -- 1945
				0 -- 1945
			) -- 1945
		end -- 1945
	else -- 1945
		local needleK = smoothstep(5.45, 6.15, t) -- 1948
		if needleK > 0.02 then -- 1948
			local ny = lerp(ncY + 26 * s, ncY - 22 * s, needleK) -- 1950
			self:drawNeedleCaseOnDesk( -- 1951
				uiDraw, -- 1951
				uiInkDraw, -- 1951
				uiArt, -- 1951
				ncX + 64 * s, -- 1951
				ny, -- 1951
				s, -- 1951
				needleK, -- 1951
				false -- 1951
			) -- 1951
		end -- 1951
		local bowlK = smoothstep(5.8, 6.65, t) -- 1953
		if bowlK > 0.02 then -- 1953
			local by = lerp(bowlY - 54 * s, bowlY, bowlK) -- 1955
			local handsK = smoothstep(5.95, 6.75, t) -- 1956
			self:drawWarmPorcelainBowl( -- 1957
				uiDraw, -- 1957
				uiInkDraw, -- 1957
				uiArt, -- 1957
				uiGlow, -- 1957
				bowlX, -- 1957
				by, -- 1957
				s, -- 1957
				bowlK, -- 1957
				true, -- 1957
				handsK -- 1957
			) -- 1957
		end -- 1957
		local cuffK = smoothstep(4.25, 4.85, t) -- 1960
		if cuffK > 0.02 then -- 1960
			drawPatchedCuff(uiInkDraw, uiGlow, { -- 1962
				wristX = ox + 116 * s, -- 1963
				wristY = oy + 168 * s, -- 1964
				angleRad = 0.06, -- 1965
				scale = 0.74 * s, -- 1966
				pose = "open", -- 1967
				opacity = 0.94 * cuffK, -- 1968
				stitchHighlight = 0.34, -- 1969
				warmth = 0.72, -- 1970
				uiArt = uiArt, -- 1971
				instanceKey = "fe05_m03_desk_cuff", -- 1972
				layer = 5 -- 1973
			}) -- 1973
		end -- 1973
	end -- 1973
end -- 1907
function TowerEndingsPlugin.prototype.drawNeedleCaseOnDesk(self, bgDraw, inkDraw, uiArt, cx, cy, s, alpha, withNote) -- 1980
	local a = math.floor(255 * clamp01(alpha) + 0.5) -- 1990
	bgDraw:drawEllipse( -- 1991
		Vec2(cx + 4 * s, cy - 32 * s), -- 1991
		44 * s, -- 1991
		12 * s, -- 1991
		Color( -- 1991
			10, -- 1991
			10, -- 1991
			14, -- 1991
			math.floor(130 * alpha + 0.5) -- 1991
		) -- 1991
	) -- 1991
	if not uiArt:tryPlacePath( -- 1991
		"assets/art/cutscene_cuff_rig.clip|needle_pouch_compass", -- 1993
		"fe05_desk_needle_pouch", -- 1994
		cx, -- 1995
		cy + 4 * s, -- 1996
		100 * s, -- 1997
		102 * s, -- 1998
		{ -- 1999
			anchorX = 0.5, -- 2000
			anchorY = 0.5, -- 2001
			angle = -10, -- 2002
			opacity = clamp01(alpha), -- 2003
			smooth = true, -- 2004
			layer = 5 -- 2005
		} -- 2005
	) then -- 2005
		inkDraw:drawPolygon( -- 2008
			{ -- 2008
				Vec2(cx - 32 * s, cy - 12 * s), -- 2009
				Vec2(cx + 26 * s, cy - 15 * s), -- 2010
				Vec2(cx + 30 * s, cy + 16 * s), -- 2011
				Vec2(cx - 28 * s, cy + 18 * s) -- 2012
			}, -- 2012
			Color(148, 124, 92, a), -- 2013
			1.3, -- 2013
			Color(88, 70, 50, a) -- 2013
		) -- 2013
	end -- 2013
	if withNote then -- 2013
		inkDraw:drawPolygon( -- 2017
			{ -- 2017
				Vec2(cx + 42 * s, cy - 18 * s), -- 2018
				Vec2(cx + 100 * s, cy - 12 * s), -- 2019
				Vec2(cx + 94 * s, cy + 24 * s), -- 2020
				Vec2(cx + 38 * s, cy + 18 * s) -- 2021
			}, -- 2021
			toColor(PALETTE.xuanPaper, a), -- 2022
			1, -- 2022
			toColor( -- 2022
				PALETTE.xuanInkSub, -- 2022
				math.floor(160 * alpha + 0.5) -- 2022
			) -- 2022
		) -- 2022
		inkDraw:drawSegment( -- 2023
			Vec2(cx + 50 * s, cy + 8 * s), -- 2023
			Vec2(cx + 84 * s, cy + 11 * s), -- 2023
			1.2 * s, -- 2023
			toColor( -- 2023
				PALETTE.xuanInk, -- 2023
				math.floor(170 * alpha + 0.5) -- 2023
			) -- 2023
		) -- 2023
		inkDraw:drawSegment( -- 2024
			Vec2(cx + 50 * s, cy - 2 * s), -- 2024
			Vec2(cx + 80 * s, cy + 1 * s), -- 2024
			1.2 * s, -- 2024
			toColor( -- 2024
				PALETTE.xuanInk, -- 2024
				math.floor(160 * alpha + 0.5) -- 2024
			) -- 2024
		) -- 2024
	end -- 2024
end -- 1980
function TowerEndingsPlugin.prototype.drawWarmPorcelainBowl(self, bgDraw, inkDraw, uiArt, glow, cx, cy, s, alpha, heldByTwoHands, handsK) -- 2029
	local op = clamp01(alpha) -- 2041
	bgDraw:drawEllipse( -- 2042
		Vec2(cx, cy - 46 * s), -- 2042
		64 * s, -- 2042
		14 * s, -- 2042
		Color( -- 2042
			8, -- 2042
			9, -- 2042
			14, -- 2042
			math.floor(138 * op + 0.5) -- 2042
		) -- 2042
	) -- 2042
	if not uiArt:tryPlacePath( -- 2042
		"assets/art/cutscene_story_parts.clip|porridge_bowl", -- 2044
		"fe05_desk_porridge_bowl", -- 2045
		cx, -- 2046
		cy - 4 * s, -- 2047
		162 * s, -- 2048
		124 * s, -- 2049
		{ -- 2050
			anchorX = 0.5, -- 2051
			anchorY = 0.5, -- 2052
			opacity = op, -- 2053
			smooth = true, -- 2054
			layer = 5 -- 2055
		} -- 2055
	) then -- 2055
		local a = math.floor(255 * op + 0.5) -- 2058
		inkDraw:drawEllipse( -- 2059
			Vec2(cx, cy + 8 * s), -- 2059
			64 * s, -- 2059
			21 * s, -- 2059
			Color(224, 218, 206, a) -- 2059
		) -- 2059
	end -- 2059
	local wi = 0 -- 2063
	do -- 2063
		wi = 0 -- 2064
		while wi < 4 do -- 2064
			local cyc = (self.animTime * 0.36 + wi * 0.25) % 1 -- 2065
			local sx = cx + (wi - 1.5) * 20 * s + math.sin(self.animTime * 1.4 + wi * 2.1) * (8 + cyc * 10) * s -- 2066
			local sy = cy + (24 + cyc * 58) * s -- 2067
			local sr = (18 + cyc * 24) * s -- 2068
			local wa = math.floor(math.sin(cyc * math.pi) * 34 * op + 0.5) -- 2069
			if wa > 2 then -- 2069
				fillRadialGlow( -- 2071
					glow, -- 2071
					sx, -- 2071
					sy, -- 2071
					sr, -- 2071
					sr * 1.35, -- 2071
					Color(246, 238, 224, wa), -- 2071
					Color(246, 238, 224, 0), -- 2071
					12 -- 2071
				) -- 2071
			end -- 2071
			wi = wi + 1 -- 2064
		end -- 2064
	end -- 2064
	if heldByTwoHands and handsK > 0.02 then -- 2064
		local liftY = (1 - handsK) * 36 * s -- 2077
		local handOp = clamp01(handsK * op) -- 2078
		uiArt:tryPlacePath( -- 2079
			"assets/art/cutscene_story_parts.clip|xiaoman_cup_hands", -- 2080
			"fe05_m03_xiaoman_cup_hands", -- 2081
			cx, -- 2082
			cy - 34 * s - liftY, -- 2083
			258 * s, -- 2084
			186 * s, -- 2085
			{ -- 2086
				anchorX = 0.5, -- 2087
				anchorY = 0.5, -- 2088
				opacity = handOp, -- 2089
				smooth = true, -- 2090
				layer = 6 -- 2091
			} -- 2091
		) -- 2091
	end -- 2091
end -- 2029
function TowerEndingsPlugin.prototype.drawMingLantern(self, draw, glow, cx, cy, scale, alpha, warmth) -- 2098
	local a = math.floor(255 * clamp01(alpha) + 0.5) -- 2107
	local flicker = 0.92 + 0.08 * math.sin(self.animTime * 7.2) -- 2108
	draw:drawSegment( -- 2110
		Vec2(cx - 10 * scale, cy + 28 * scale), -- 2110
		Vec2(cx, cy + 40 * scale), -- 2110
		1.8 * scale, -- 2110
		Color(88, 86, 82, a) -- 2110
	) -- 2110
	draw:drawSegment( -- 2111
		Vec2(cx + 10 * scale, cy + 28 * scale), -- 2111
		Vec2(cx, cy + 40 * scale), -- 2111
		1.8 * scale, -- 2111
		Color(88, 86, 82, a) -- 2111
	) -- 2111
	draw:drawRect( -- 2113
		Rect(cx - 17 * scale, cy + 22 * scale, 34 * scale, 7 * scale), -- 2113
		Color(62, 46, 34, a), -- 2113
		1, -- 2113
		Color(118, 92, 66, a) -- 2113
	) -- 2113
	draw:drawRect( -- 2114
		Rect(cx - 18 * scale, cy - 26 * scale, 36 * scale, 8 * scale), -- 2114
		Color(62, 46, 34, a), -- 2114
		1, -- 2114
		Color(118, 92, 66, a) -- 2114
	) -- 2114
	draw:drawRect( -- 2116
		Rect(cx - 14 * scale, cy - 18 * scale, 28 * scale, 40 * scale), -- 2117
		Color( -- 2118
			238, -- 2118
			198, -- 2118
			132, -- 2118
			math.floor(230 * alpha * (0.75 + 0.25 * warmth) + 0.5) -- 2118
		), -- 2118
		1.4 * scale, -- 2119
		Color(94, 70, 48, a) -- 2120
	) -- 2120
	draw:drawSegment( -- 2122
		Vec2(cx, cy - 18 * scale), -- 2122
		Vec2(cx, cy + 22 * scale), -- 2122
		1.1 * scale, -- 2122
		Color( -- 2122
			94, -- 2122
			70, -- 2122
			48, -- 2122
			math.floor(150 * alpha + 0.5) -- 2122
		) -- 2122
	) -- 2122
	draw:drawEllipse( -- 2123
		Vec2(cx, cy + 2 * scale), -- 2123
		4.6 * scale * flicker, -- 2123
		8.5 * scale * flicker, -- 2123
		Color(255, 244, 212, a) -- 2123
	) -- 2123
	fillRadialGlow( -- 2125
		glow, -- 2126
		cx, -- 2126
		cy + 2 * scale, -- 2126
		94 * scale * flicker * (0.75 + 0.35 * warmth), -- 2127
		94 * scale * flicker * (0.75 + 0.35 * warmth), -- 2128
		Color( -- 2129
			250, -- 2129
			208, -- 2129
			132, -- 2129
			math.floor(128 * alpha * warmth + 0.5) -- 2129
		), -- 2129
		Color(228, 162, 74, 0), -- 2130
		16 -- 2131
	) -- 2131
end -- 2098
function TowerEndingsPlugin.prototype.drawDialogueSubtitle(self, uiDraw, uiInkDraw, uiArt, ctx, route, s, barH) -- 2135
	local line = self.lastSubtitle -- 2144
	if line ~= "" then -- 2144
		local cy = barH + 42 * s -- 2146
		local isSpoken = line == F03_DIALOGUE or line == M03_DIALOGUE -- 2147
		if isSpoken then -- 2147
			local sp = line == F03_DIALOGUE and "xiaoman" or "zhoushu" -- 2149
			local who = line == F03_DIALOGUE and "小满" or "周戍" -- 2150
			drawCinematicDialoguePanel( -- 2151
				uiDraw, -- 2151
				uiInkDraw, -- 2151
				nil, -- 2151
				uiArt, -- 2151
				ctx.texts, -- 2151
				{ -- 2151
					speaker = sp, -- 2152
					who = who, -- 2153
					text = line, -- 2154
					alpha = 0.98, -- 2155
					elapsed = 0.4, -- 2156
					cx = ctx.uiW * 0.5, -- 2157
					cy = cy, -- 2158
					maxW = math.min(ctx.uiW - 80 * s, 720 * s), -- 2159
					slotPrefix = "fe05_spoken", -- 2160
					pulsePhase = self.animTime -- 2161
				} -- 2161
			) -- 2161
		else -- 2161
			local stripW = math.min(ctx.uiW - 120 * s, 720 * s) -- 2164
			drawSilkVeil( -- 2165
				uiDraw, -- 2165
				uiArt, -- 2165
				"fe05_sub_veil", -- 2165
				ctx.uiW * 0.5, -- 2165
				cy, -- 2165
				stripW, -- 2165
				44 * s, -- 2165
				PALETTE.inkWash, -- 2165
				0.8, -- 2165
				3 -- 2165
			) -- 2165
			drawHairline( -- 2166
				uiInkDraw, -- 2166
				uiArt, -- 2166
				"fe05_sub_hair", -- 2166
				ctx.uiW * 0.5, -- 2166
				cy + 19 * s, -- 2166
				stripW * 0.68, -- 2166
				PALETTE.silkDim, -- 2166
				0.5, -- 2166
				true, -- 2166
				4 -- 2166
			) -- 2166
			ctx.texts:put( -- 2167
				"sm", -- 2168
				line, -- 2169
				ctx.uiW * 0.5, -- 2170
				cy - 1 * s, -- 2171
				toColor(PALETTE.textBright), -- 2172
				0.5, -- 2173
				0.5, -- 2174
				"Center", -- 2175
				1, -- 2176
				0.96, -- 2177
				0.08 -- 2178
			) -- 2178
		end -- 2178
	end -- 2178
	if ctx.view.assistHintsEnabled and self.confirmReady then -- 2178
		local rawHint = route == "child" and "按 E 收页 · 尾声与史话   ·   Esc 暂歇" or "团圆尾声   ·   按 E 收页与史话   ·   Esc 暂歇" -- 2185
		local hint = getActiveTarget():adaptHintSentence(rawHint, ctx.input.inputMode, ctx.input.gamepadLayout) -- 2188
		ctx.texts:put( -- 2189
			"xs", -- 2189
			hint, -- 2189
			ctx.uiW * 0.5, -- 2189
			barH * 0.5, -- 2189
			toColor(PALETTE.textMid), -- 2189
			0.5, -- 2189
			0.5, -- 2189
			"Center", -- 2189
			1.4, -- 2189
			0.88, -- 2189
			0.08 -- 2189
		) -- 2189
	end -- 2189
end -- 2135
function ____exports.createTowerEndingsPlugin() -- 2194
	return __TS__New(____exports.TowerEndingsPlugin) -- 2195
end -- 2194
--- 供 M2 接线或独立验收脚本一键挂载（按 id 幂等覆盖）
function ____exports.attachTowerEndingsPlugin(fe) -- 2199
	local plugin = __TS__New(____exports.TowerEndingsPlugin) -- 2200
	fe:registerPlugin(plugin) -- 2201
	return plugin -- 2202
end -- 2199
return ____exports -- 2199