-- [ts]: well_museum.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 29
local Color = ____Dora.Color -- 29
local Rect = ____Dora.Rect -- 29
local Vec2 = ____Dora.Vec2 -- 29
local ____cuff_shots = require("Script.watch.fe.cutscenes.cuff_shots") -- 38
local CUFF_PALETTE = ____cuff_shots.CUFF_PALETTE -- 39
local drawPatchedCuff = ____cuff_shots.drawPatchedCuff -- 40
local ____museum_exhibits = require("Script.watch.fe.scenes.museum_exhibits") -- 42
local MUSEUM_EXHIBITS = ____museum_exhibits.MUSEUM_EXHIBITS -- 43
local findNearestExhibit = ____museum_exhibits.findNearestExhibit -- 45
local renderMuseumExhibitModal = ____museum_exhibits.renderMuseumExhibitModal -- 46
local renderMuseumHallExhibits = ____museum_exhibits.renderMuseumHallExhibits -- 47
local ____target = require("Script.watch.target") -- 50
local getActiveTarget = ____target.getActiveTarget -- 50
local ____theme = require("Script.watch.fe.theme") -- 51
local PALETTE = ____theme.PALETTE -- 52
local drawHairline = ____theme.drawHairline -- 53
local drawSilkVeil = ____theme.drawSilkVeil -- 54
local fillGradQuad = ____theme.fillGradQuad -- 55
local fillHGradRect = ____theme.fillHGradRect -- 56
local fillRadialGlow = ____theme.fillRadialGlow -- 57
local fillVGradRect = ____theme.fillVGradRect -- 58
local toColor = ____theme.toColor -- 60
____exports.WELL_WORLD_X = 430 -- 63
____exports.WELL_INTERACT_REACH = 46 -- 64
____exports.MATCH_CUT_ANCHOR_NX = 0.5 -- 65
____exports.MATCH_CUT_ANCHOR_NY = 0.54 -- 66
____exports.MUSEUM_HALL_WIDTH = 1360 -- 67
____exports.MUSEUM_ENTRY_X = 180 -- 68
____exports.MUSEUM_CASE_X = 638 -- 69
____exports.MUSEUM_LAMP_X = 1140 -- 70
____exports.MUSEUM_WINDOW_CENTER_X = 1150.5 -- 71
____exports.MUSEUM_WINDOW_W = 356 -- 72
____exports.MUSEUM_WINDOW_H = 487 -- 73
____exports.MUSEUM_WINDOW_Y = 148 -- 74
____exports.MUSEUM_WALK_SPEED = 156 -- 75
____exports.MUSEUM_LINE_DAWN = "「小满，外头天亮了。」" -- 76
____exports.MUSEUM_HALL_TITLE = "现代 · 宁村海防抗战纪念展厅" -- 77
____exports.MUSEUM_HALL_SUBTITLE = "山河安然，守望未绝" -- 78
____exports.MUSEUM_TIMINGS = { -- 80
	wellReflectDuration = 3.2, -- 81
	wellPickupAt = 1.1, -- 82
	wellMatchCutStart = 1.9, -- 83
	hallIntroFadeIn = 0.55, -- 84
	hallIntroHold = 3.4, -- 85
	hallIntroFadeOut = 0.85, -- 86
	childEchoDelay = 0.52, -- 87
	lampTurnDuration = 3.8, -- 88
	lampReflectStart = 0.65, -- 89
	lampLineAt = 1.45, -- 90
	lampKnock1At = 3.15, -- 91
	returnCabinetDuration = 2.6, -- 92
	returnKnock2At = 0.42, -- 93
	returnFadeOutAt = 2.2 -- 94
} -- 94
local MUSEUM_AUDIO_ROOT = "assets/audio/museum/" -- 97
____exports.MUSEUM_AUDIO = { -- 98
	wellDripLoop = MUSEUM_AUDIO_ROOT .. "well_drip_loop.ogg", -- 99
	artifactPickup = MUSEUM_AUDIO_ROOT .. "artifact_pickup.ogg", -- 100
	matchCutTransition = MUSEUM_AUDIO_ROOT .. "match_cut_transition.ogg", -- 101
	hallAmbienceLoop = MUSEUM_AUDIO_ROOT .. "hall_ambience_loop.ogg", -- 102
	hallFootstep = MUSEUM_AUDIO_ROOT .. "hall_footstep.ogg", -- 103
	weaponHolster = MUSEUM_AUDIO_ROOT .. "weapon_holster.ogg", -- 104
	childStepsEcho = MUSEUM_AUDIO_ROOT .. "child_steps_echo.ogg", -- 105
	lampTurn = MUSEUM_AUDIO_ROOT .. "lamp_turn.ogg", -- 106
	knockHallFirst = MUSEUM_AUDIO_ROOT .. "knock_hall_first.ogg", -- 107
	knockCabinetSecond = MUSEUM_AUDIO_ROOT .. "knock_cabinet_second.ogg", -- 108
	lineDawn = MUSEUM_AUDIO_ROOT .. "line_dawn.ogg" -- 109
} -- 109
local LOOP_WELL_DRIP = "fe06_well_drip" -- 112
local LOOP_HALL_AMBIENCE = "fe06_hall_ambience" -- 113
local function clamp(v, lo, hi) -- 175
	return math.max( -- 176
		lo, -- 176
		math.min(hi, v) -- 176
	) -- 176
end -- 175
local function clamp01(v) -- 179
	return clamp(v, 0, 1) -- 180
end -- 179
local function smoothstep(edge0, edge1, x) -- 183
	if edge1 <= edge0 then -- 183
		return x >= edge1 and 1 or 0 -- 185
	end -- 185
	local t = clamp01((x - edge0) / (edge1 - edge0)) -- 187
	return t * t * (3 - 2 * t) -- 188
end -- 183
local function drawEllipseRing(draw, cx, cy, rx, ry, fillCol, borderWidth, borderCol, segments) -- 191
	if segments == nil then -- 191
		segments = 28 -- 200
	end -- 200
	if rx <= 0.5 or ry <= 0.5 then -- 200
		return -- 203
	end -- 203
	local pts = {} -- 205
	local step = math.pi * 2 / segments -- 206
	local i = 0 -- 207
	do -- 207
		i = 0 -- 208
		while i < segments do -- 208
			local a = i * step -- 209
			pts[#pts + 1] = Vec2( -- 210
				cx + math.cos(a) * rx, -- 210
				cy + math.sin(a) * ry -- 210
			) -- 210
			i = i + 1 -- 208
		end -- 208
	end -- 208
	draw:drawPolygon(pts, fillCol, borderWidth, borderCol) -- 212
end -- 191
local function drawCircleRing(draw, cx, cy, r, fillCol, borderWidth, borderCol, segments) -- 215
	if segments == nil then -- 215
		segments = 28 -- 223
	end -- 223
	drawEllipseRing( -- 225
		draw, -- 225
		cx, -- 225
		cy, -- 225
		r, -- 225
		r, -- 225
		fillCol, -- 225
		borderWidth, -- 225
		borderCol, -- 225
		segments -- 225
	) -- 225
end -- 215
local function asRecord(v) -- 228
	if v ~= nil and type(v) == "table" then -- 228
		return v -- 230
	end -- 230
	return nil -- 232
end -- 228
local function readNum(rec, key) -- 235
	if rec == nil then -- 235
		return nil -- 237
	end -- 237
	local val = rec[key] -- 239
	return type(val) == "number" and val or nil -- 240
end -- 235
local function readBool(rec, key) -- 243
	if rec == nil then -- 243
		return nil -- 245
	end -- 245
	local val = rec[key] -- 247
	local ____temp_0 -- 248
	if type(val) == "boolean" then -- 248
		____temp_0 = val -- 248
	else -- 248
		____temp_0 = nil -- 248
	end -- 248
	return ____temp_0 -- 248
end -- 243
local function resolveRuntimeContract(injected) -- 251
	if injected ~= nil then -- 251
		return injected -- 253
	end -- 253
	local g = _G -- 255
	local ____temp_1 -- 256
	if g.package ~= nil then -- 256
		____temp_1 = g.package.loaded -- 256
	else -- 256
		____temp_1 = nil -- 256
	end -- 256
	local loaded = ____temp_1 -- 256
	if loaded == nil then -- 256
		return nil -- 258
	end -- 258
	local rawFe = loaded["watch.fe"] -- 260
	if rawFe ~= nil and type(rawFe) == "table" then -- 260
		local c = rawFe.contract -- 262
		if c ~= nil and type(c) == "table" then -- 262
			return c -- 264
		end -- 264
	end -- 264
	return nil -- 267
end -- 251
local function isPrologueIntroBlocking() -- 270
	local g = _G -- 271
	local ____temp_2 -- 272
	if g.package ~= nil then -- 272
		____temp_2 = g.package.loaded -- 272
	else -- 272
		____temp_2 = nil -- 272
	end -- 272
	local loaded = ____temp_2 -- 272
	if loaded == nil then -- 272
		return false -- 274
	end -- 274
	local rawFe = loaded["watch.fe"] -- 276
	if rawFe == nil or type(rawFe) ~= "table" then -- 276
		return false -- 278
	end -- 278
	local prologue = rawFe.prologue -- 280
	if prologue == nil or type(prologue) ~= "table" then -- 280
		return false -- 282
	end -- 282
	local fn = prologue.getSnapshot -- 284
	if type(fn) ~= "function" then -- 284
		return false -- 286
	end -- 286
	local snap = asRecord(fn(prologue)) -- 288
	if readBool(snap, "blocksPlayerControl") == true then -- 288
		return true -- 290
	end -- 290
	local stage = snap ~= nil and type(snap.stage) == "string" and snap.stage or "idle" -- 293
	return stage == "p02_escape" or stage == "p02_hidden" -- 294
end -- 270
local function isActiveMuseumPhase(phase) -- 297
	return phase == "well_reflect" or phase == "hall_walk" or phase == "lamp_turn" or phase == "return_cabinet" -- 298
end -- 297
____exports.WellMuseumPlugin = __TS__Class() -- 304
local WellMuseumPlugin = ____exports.WellMuseumPlugin -- 304
WellMuseumPlugin.name = "WellMuseumPlugin" -- 304
function WellMuseumPlugin.prototype.____constructor(self, contract) -- 380
	self.id = "fe-06-well-museum" -- 305
	self.animTime = 0 -- 308
	self.prevPhase = "locked" -- 309
	self.roomSessionId = 0 -- 310
	self.rehearsal = false -- 311
	self.gateOpen = false -- 314
	self.gateBlockedReason = "locked" -- 315
	self.wellWorldX = ____exports.WELL_WORLD_X -- 316
	self.caseX = ____exports.MUSEUM_CASE_X -- 317
	self.lampX = ____exports.MUSEUM_LAMP_X -- 318
	self.nearWell = false -- 319
	self.revisitCalmTimer = 0 -- 320
	self.revisitCalmCount = 0 -- 321
	self.reflectElapsed = 0 -- 324
	self.wellAnchorX = 640 -- 325
	self.wellAnchorY = 388.8 -- 326
	self.glassAnchorX = 640 -- 327
	self.glassAnchorY = 388.8 -- 328
	self.enterHallSubmitted = false -- 329
	self.hallWalkX = ____exports.MUSEUM_ENTRY_X -- 332
	self.hallCamX = ____exports.MUSEUM_ENTRY_X -- 333
	self.hallFacing = 1 -- 334
	self.hallWalkAnim = 0 -- 335
	self.hallMoving = false -- 336
	self.hallFootstepTimer = 0 -- 337
	self.hallIntroElapsed = 0 -- 338
	self.holstered = false -- 339
	self.childEchoCountdown = -1 -- 340
	self.childEchoPlayed = false -- 341
	self.childEchoVisualT = 0 -- 342
	self.nearLamp = false -- 343
	self.lampElapsed = 0 -- 345
	self.lineDawnShown = false -- 346
	self.knock1Played = false -- 347
	self.knock1VisualT = 0 -- 348
	self.beginReturnSubmitted = false -- 349
	self.returnElapsed = 0 -- 352
	self.knock2Played = false -- 353
	self.knock2VisualT = 0 -- 354
	self.returnCompleteSubmitted = false -- 355
	self.artifactGrantCount = 0 -- 358
	self.resumeRestoreCount = 0 -- 360
	self.lastResumePhase = "locked" -- 361
	self.lastResumeWalkX = ____exports.MUSEUM_ENTRY_X -- 362
	self.lastVisualMode = "pixel" -- 363
	self.lastPaused = false -- 364
	self.wellDripPlaying = false -- 365
	self.hallAmbiencePlaying = false -- 366
	self.liveReflectDoneInMuseumRoom = false -- 367
	self.cabinetAutoSynced = false -- 368
	self.nearExhibitIdx = -1 -- 372
	self.activeExhibitIdx = -1 -- 373
	self.inspectedExhibits = {} -- 374
	self.exhibitHitBoxes = {} -- 375
	self.prevModalMoveDir = 0 -- 378
	self.injectedContract = contract -- 381
end -- 380
function WellMuseumPlugin.prototype.syncRuntimeHook(self) -- 384
	local g = _G -- 385
	local ____temp_3 -- 386
	if g.package ~= nil then -- 386
		____temp_3 = g.package.loaded -- 386
	else -- 386
		____temp_3 = nil -- 386
	end -- 386
	local loaded = ____temp_3 -- 386
	if loaded == nil then -- 386
		return -- 388
	end -- 388
	local rawFe = loaded["watch.fe"] -- 390
	if rawFe ~= nil and type(rawFe) == "table" then -- 390
		local watchFe = rawFe -- 392
		if watchFe.wellMuseum ~= self then -- 392
			watchFe.wellMuseum = self -- 394
		end -- 394
	end -- 394
end -- 384
function WellMuseumPlugin.prototype.queueSimulatedInput(self, sim) -- 400
	self.simInput = {moveX = sim.moveX, interact = sim.interact} -- 401
end -- 400
function WellMuseumPlugin.prototype.exportResumeState(self) -- 408
	return { -- 409
		phase = self.prevPhase, -- 410
		hallWalkX = self.hallWalkX, -- 411
		hallCamX = self.hallCamX, -- 412
		hallFacing = self.hallFacing, -- 413
		holstered = self.holstered, -- 414
		childEchoPlayed = self.childEchoPlayed, -- 415
		reflectElapsed = self.reflectElapsed, -- 416
		lampElapsed = self.lampElapsed, -- 417
		returnElapsed = self.returnElapsed, -- 418
		artifactGrantCount = self.artifactGrantCount -- 419
	} -- 419
end -- 408
function WellMuseumPlugin.prototype.restoreResumeState(self, snap) -- 424
	if snap.phase ~= nil then -- 424
		self.prevPhase = snap.phase -- 426
		self.lastResumePhase = snap.phase -- 427
	end -- 427
	if snap.hallWalkX ~= nil then -- 427
		self.hallWalkX = clamp(snap.hallWalkX, 90, ____exports.MUSEUM_HALL_WIDTH - 90) -- 430
		self.lastResumeWalkX = self.hallWalkX -- 431
	end -- 431
	if snap.hallCamX ~= nil then -- 431
		self.hallCamX = snap.hallCamX -- 434
	else -- 434
		self.hallCamX = self.hallWalkX -- 436
	end -- 436
	if snap.hallFacing ~= nil then -- 436
		self.hallFacing = snap.hallFacing >= 0 and 1 or -1 -- 439
	end -- 439
	if snap.holstered ~= nil then -- 439
		self.holstered = snap.holstered -- 442
	end -- 442
	if snap.childEchoPlayed ~= nil then -- 442
		self.childEchoPlayed = snap.childEchoPlayed -- 445
	end -- 445
	if snap.reflectElapsed ~= nil then -- 445
		self.reflectElapsed = math.max(0, snap.reflectElapsed) -- 448
	end -- 448
	if snap.lampElapsed ~= nil then -- 448
		self.lampElapsed = math.max(0, snap.lampElapsed) -- 451
	end -- 451
	if snap.returnElapsed ~= nil then -- 451
		self.returnElapsed = math.max(0, snap.returnElapsed) -- 454
	end -- 454
	if snap.artifactGrantCount ~= nil then -- 454
		self.artifactGrantCount = math.max(0, snap.artifactGrantCount) -- 457
	end -- 457
	self.savedResume = self:exportResumeState() -- 459
	self.resumeRestoreCount = self.resumeRestoreCount + 1 -- 460
end -- 424
function WellMuseumPlugin.prototype.isExhibitOpen(self) -- 464
	return self.activeExhibitIdx >= 0 -- 465
end -- 464
function WellMuseumPlugin.prototype.openExhibit(self, idx) -- 469
	if idx < 0 or idx >= #MUSEUM_EXHIBITS then -- 469
		return false -- 471
	end -- 471
	self.activeExhibitIdx = idx -- 473
	self.inspectedExhibits[MUSEUM_EXHIBITS[idx + 1].id] = true -- 474
	self.prevModalMoveDir = 0 -- 475
	return true -- 476
end -- 469
function WellMuseumPlugin.prototype.closeExhibit(self) -- 480
	self.activeExhibitIdx = -1 -- 481
	self.prevModalMoveDir = 0 -- 482
end -- 480
function WellMuseumPlugin.prototype.getInspectedCount(self) -- 486
	local cnt = 0 -- 487
	local i = 0 -- 488
	do -- 488
		i = 0 -- 489
		while i < #MUSEUM_EXHIBITS do -- 489
			if self.inspectedExhibits[MUSEUM_EXHIBITS[i + 1].id] then -- 489
				cnt = cnt + 1 -- 491
			end -- 491
			i = i + 1 -- 489
		end -- 489
	end -- 489
	return cnt -- 494
end -- 486
function WellMuseumPlugin.prototype.resetSessionCounters(self) -- 498
	self.artifactGrantCount = 0 -- 499
	self.revisitCalmCount = 0 -- 500
	self.revisitCalmTimer = 0 -- 501
	self.savedResume = nil -- 502
	self.resumeRestoreCount = 0 -- 503
	self.lastResumePhase = "locked" -- 504
	self.lastResumeWalkX = ____exports.MUSEUM_ENTRY_X -- 505
	self.activeExhibitIdx = -1 -- 506
	self.nearExhibitIdx = -1 -- 507
	self.inspectedExhibits = {} -- 508
end -- 498
function WellMuseumPlugin.prototype.setHallWalkPosition(self, x, holstered) -- 512
	self.hallWalkX = clamp(x, 90, ____exports.MUSEUM_HALL_WIDTH - 90) -- 513
	self.hallCamX = self.hallWalkX -- 514
	if holstered ~= nil then -- 514
		self.holstered = holstered -- 516
	elseif self.hallWalkX >= self.caseX - 85 then -- 516
		self.holstered = true -- 518
	end -- 518
	self.savedResume = self:exportResumeState() -- 520
end -- 512
function WellMuseumPlugin.prototype.seekStageTime(self, stage, seconds) -- 524
	local s = math.max(0, seconds) -- 525
	if stage == "well_reflect" then -- 525
		self.reflectElapsed = math.min(____exports.MUSEUM_TIMINGS.wellReflectDuration, s) -- 527
	elseif stage == "lamp_turn" then -- 527
		self.lampElapsed = math.min(____exports.MUSEUM_TIMINGS.lampTurnDuration, s) -- 529
		self.lineDawnShown = self.lampElapsed >= ____exports.MUSEUM_TIMINGS.lampLineAt -- 530
	elseif stage == "return_cabinet" then -- 530
		self.returnElapsed = math.min(____exports.MUSEUM_TIMINGS.returnCabinetDuration, s) -- 532
	end -- 532
end -- 524
function WellMuseumPlugin.prototype.getDebugState(self) -- 536
	local reflectProg = clamp01(self.reflectElapsed / ____exports.MUSEUM_TIMINGS.wellReflectDuration) -- 537
	local matchStart = ____exports.MUSEUM_TIMINGS.wellMatchCutStart -- 538
	local matchSpan = math.max(0.01, ____exports.MUSEUM_TIMINGS.wellReflectDuration - matchStart) -- 539
	local matchProg = self.reflectElapsed <= matchStart and 0 or clamp01((self.reflectElapsed - matchStart) / matchSpan) -- 540
	local lampTurnProg = clamp01(self.lampElapsed / 1.15) -- 543
	local cuffStart = ____exports.MUSEUM_TIMINGS.returnKnock2At -- 544
	local cuffSpan = math.max(0.01, ____exports.MUSEUM_TIMINGS.returnFadeOutAt - cuffStart) -- 545
	local cuffProg = self.returnElapsed <= cuffStart and 0 or clamp01((self.returnElapsed - cuffStart) / cuffSpan) -- 546
	local dx = self.glassAnchorX - self.wellAnchorX -- 549
	local dy = self.glassAnchorY - self.wellAnchorY -- 550
	return { -- 551
		gateOpen = self.gateOpen, -- 552
		gateBlockedReason = self.gateBlockedReason, -- 553
		wellWorldX = self.wellWorldX, -- 554
		nearWell = self.nearWell, -- 555
		museumPhase = self.prevPhase, -- 556
		visualMode = self.lastVisualMode, -- 557
		reflectElapsed = self.reflectElapsed, -- 558
		reflectProgress = reflectProg, -- 559
		matchCutProgress = matchProg, -- 560
		wellAnchorX = self.wellAnchorX, -- 561
		wellAnchorY = self.wellAnchorY, -- 562
		glassAnchorX = self.glassAnchorX, -- 563
		glassAnchorY = self.glassAnchorY, -- 564
		matchCutAnchorDeltaPx = math.sqrt(dx * dx + dy * dy), -- 565
		hallWalkX = self.hallWalkX, -- 566
		hallCamX = self.hallCamX, -- 567
		holstered = self.holstered, -- 568
		childEchoPlayed = self.childEchoPlayed, -- 569
		nearLamp = self.nearLamp, -- 570
		lampElapsed = self.lampElapsed, -- 571
		lampTurnProgress = lampTurnProg, -- 572
		lineDawnShown = self.lineDawnShown, -- 573
		knock1Played = self.knock1Played, -- 574
		knock2Played = self.knock2Played, -- 575
		returnElapsed = self.returnElapsed, -- 576
		cuffReusedFromSharedPalette = true, -- 577
		cuffProgress = cuffProg, -- 578
		artifactGrantCount = self.artifactGrantCount, -- 579
		revisitCalmCount = self.revisitCalmCount, -- 580
		resumeRestoreCount = self.resumeRestoreCount, -- 581
		lastResumePhase = self.lastResumePhase, -- 582
		lastResumeWalkX = self.lastResumeWalkX, -- 583
		pausedFrozen = self.lastPaused, -- 584
		caseX = self.caseX, -- 585
		lampX = self.lampX, -- 586
		nearExhibitId = self.nearExhibitIdx >= 0 and MUSEUM_EXHIBITS[self.nearExhibitIdx + 1] ~= nil and MUSEUM_EXHIBITS[self.nearExhibitIdx + 1].id or "", -- 587
		activeExhibitId = self.activeExhibitIdx >= 0 and MUSEUM_EXHIBITS[self.activeExhibitIdx + 1] ~= nil and MUSEUM_EXHIBITS[self.activeExhibitIdx + 1].id or "", -- 590
		inspectedCount = self:getInspectedCount(), -- 593
		exhibitCount = #MUSEUM_EXHIBITS -- 594
	} -- 594
end -- 536
function WellMuseumPlugin.prototype.onBindPlay(self, p, view) -- 598
	self:syncRuntimeHook() -- 599
	if view.isRehearsal ~= self.rehearsal then -- 599
		self.savedResume = nil -- 601
	end -- 601
	self.rehearsal = view.isRehearsal -- 603
	self.caseX = ____exports.MUSEUM_CASE_X -- 606
	self.lampX = ____exports.MUSEUM_LAMP_X -- 607
	self.animTime = 0 -- 608
	self.revisitCalmTimer = 0 -- 609
	self.childEchoVisualT = 0 -- 610
	self.knock1VisualT = 0 -- 611
	self.knock2VisualT = 0 -- 612
	self.wellDripPlaying = false -- 613
	self.hallAmbiencePlaying = false -- 614
	self.enterHallSubmitted = false -- 615
	self.beginReturnSubmitted = false -- 616
	self.returnCompleteSubmitted = false -- 617
	self.liveReflectDoneInMuseumRoom = false -- 618
	self.cabinetAutoSynced = false -- 619
	self.nearExhibitIdx = -1 -- 620
	self.activeExhibitIdx = -1 -- 621
	self.exhibitHitBoxes = {} -- 622
	self.modalHitRects = nil -- 623
	self.lampHitRect = nil -- 624
	self.prevModalMoveDir = 0 -- 625
	self.simInput = nil -- 626
	local phase = view.archive.museumPhase -- 628
	self.prevPhase = phase -- 629
	self.lastVisualMode = view.visualMode -- 630
	local pRec = asRecord(p) -- 634
	local backendWellX = readNum(pRec, "wellX") -- 635
	self.wellWorldX = backendWellX ~= nil and p.ox + backendWellX or p.ox + ____exports.WELL_WORLD_X -- 636
	self.hallMoving = false -- 637
	if view.archive.childCleared and view.archive.soldierCleared and view.archive.artifactOwned then -- 637
		if self.artifactGrantCount < 1 then -- 637
			self.artifactGrantCount = 1 -- 642
		end -- 642
	elseif not view.archive.artifactOwned then -- 642
		self.artifactGrantCount = 0 -- 645
	end -- 645
	if isActiveMuseumPhase(phase) then -- 645
		local ____view_isRehearsal_4 -- 650
		if view.isRehearsal then -- 650
			____view_isRehearsal_4 = nil -- 650
		else -- 650
			____view_isRehearsal_4 = asRecord(p.run) -- 650
		end -- 650
		local runRec = ____view_isRehearsal_4 -- 650
		local ____asRecord_6 = asRecord -- 651
		local ____temp_5 -- 651
		if pRec ~= nil then -- 651
			____temp_5 = pRec.archive -- 651
		else -- 651
			____temp_5 = nil -- 651
		end -- 651
		local ____asRecord_6_result_9 = ____asRecord_6(____temp_5) -- 651
		if ____asRecord_6_result_9 == nil then -- 651
			local ____asRecord_8 = asRecord -- 652
			local ____temp_7 -- 652
			if runRec ~= nil then -- 652
				____temp_7 = runRec.archive -- 652
			else -- 652
				____temp_7 = nil -- 652
			end -- 652
			____asRecord_6_result_9 = ____asRecord_8(____temp_7) -- 651
		end -- 651
		local archRec = ____asRecord_6_result_9 -- 651
		local backendWalkX = readNum(archRec, "museumWalkX") or readNum(pRec, "museumWalkX") -- 653
		local ____readBool_result_10 = readBool(archRec, "museumHolstered") -- 654
		if ____readBool_result_10 == nil then -- 654
			____readBool_result_10 = readBool(pRec, "museumHolstered") -- 654
		end -- 654
		local backendHolstered = ____readBool_result_10 -- 654
		local ____readBool_result_11 = readBool(archRec, "museumChildEchoPlayed") -- 655
		if ____readBool_result_11 == nil then -- 655
			____readBool_result_11 = readBool(pRec, "museumChildEchoPlayed") -- 655
		end -- 655
		local backendChildEcho = ____readBool_result_11 -- 655
		if self.savedResume ~= nil and self.savedResume.phase == phase then -- 655
			self.hallWalkX = backendWalkX ~= nil and clamp(backendWalkX, 90, ____exports.MUSEUM_HALL_WIDTH - 90) or self.savedResume.hallWalkX -- 658
			self.hallCamX = self.hallWalkX -- 659
			self.hallFacing = self.savedResume.hallFacing -- 660
			local ____backendHolstered_12 = backendHolstered -- 661
			if ____backendHolstered_12 == nil then -- 661
				____backendHolstered_12 = self.savedResume.holstered -- 661
			end -- 661
			self.holstered = ____backendHolstered_12 -- 661
			local ____backendChildEcho_13 = backendChildEcho -- 662
			if ____backendChildEcho_13 == nil then -- 662
				____backendChildEcho_13 = self.savedResume.childEchoPlayed -- 662
			end -- 662
			self.childEchoPlayed = ____backendChildEcho_13 -- 662
			self.reflectElapsed = self.savedResume.reflectElapsed -- 663
			self.lampElapsed = self.savedResume.lampElapsed -- 664
			self.returnElapsed = self.savedResume.returnElapsed -- 665
		else -- 665
			self:resetPhaseTimersForEntry(phase, backendWalkX, backendHolstered, backendChildEcho) -- 667
		end -- 667
		self.resumeRestoreCount = self.resumeRestoreCount + 1 -- 669
		self.lastResumePhase = phase -- 670
		self.lastResumeWalkX = self.hallWalkX -- 671
	else -- 671
		self.reflectElapsed = 0 -- 674
		self.lampElapsed = 0 -- 675
		self.returnElapsed = 0 -- 676
		self.hallIntroElapsed = 0 -- 677
		self.hallWalkX = ____exports.MUSEUM_ENTRY_X -- 678
		self.hallCamX = ____exports.MUSEUM_ENTRY_X -- 679
		self.hallFacing = 1 -- 680
		self.holstered = false -- 681
		self.childEchoCountdown = -1 -- 682
		self.childEchoPlayed = false -- 683
		self.lineDawnShown = false -- 684
		self.knock1Played = false -- 685
		self.knock2Played = false -- 686
		if phase == "locked" or phase == "well_open" then -- 686
			self.savedResume = nil -- 688
		end -- 688
	end -- 688
end -- 598
function WellMuseumPlugin.prototype.resetPhaseTimersForEntry(self, phase, backendWalkX, backendHolstered, backendChildEcho) -- 693
	if phase == "well_reflect" then -- 693
		self.reflectElapsed = 0 -- 700
		self.enterHallSubmitted = false -- 701
		return -- 702
	end -- 702
	if phase == "hall_walk" then -- 702
		self.hallWalkX = backendWalkX ~= nil and clamp(backendWalkX, 90, ____exports.MUSEUM_HALL_WIDTH - 90) or ____exports.MUSEUM_ENTRY_X -- 705
		self.hallCamX = self.hallWalkX -- 706
		self.hallFacing = 1 -- 707
		self.hallIntroElapsed = backendWalkX ~= nil and backendWalkX > 260 and 5 or 0 -- 708
		local ____backendHolstered_14 = backendHolstered -- 709
		if ____backendHolstered_14 == nil then -- 709
			____backendHolstered_14 = self.hallWalkX >= self.caseX - 85 -- 709
		end -- 709
		self.holstered = ____backendHolstered_14 -- 709
		local ____backendChildEcho_15 = backendChildEcho -- 710
		if ____backendChildEcho_15 == nil then -- 710
			____backendChildEcho_15 = self.hallWalkX >= self.caseX + 120 -- 710
		end -- 710
		self.childEchoPlayed = ____backendChildEcho_15 -- 710
		self.childEchoCountdown = -1 -- 711
		return -- 712
	end -- 712
	if phase == "lamp_turn" then -- 712
		self.hallWalkX = backendWalkX ~= nil and clamp(backendWalkX, 90, ____exports.MUSEUM_HALL_WIDTH - 90) or self.lampX - 36 -- 715
		self.hallCamX = self.hallWalkX -- 716
		self.hallFacing = 1 -- 717
		self.holstered = true -- 718
		self.childEchoPlayed = true -- 719
		self.lampElapsed = 0 -- 720
		self.lineDawnShown = false -- 721
		self.knock1Played = false -- 722
		self.beginReturnSubmitted = false -- 723
		return -- 724
	end -- 724
	if phase == "return_cabinet" then -- 724
		self.returnElapsed = 0 -- 727
		self.knock2Played = false -- 728
		self.returnCompleteSubmitted = false -- 729
	end -- 729
end -- 693
function WellMuseumPlugin.prototype.evaluateGate(self, p, view) -- 733
	if p.run.source == "chapter" then -- 733
		return {open = false, reason = "chapter_preview"} -- 735
	end -- 735
	if p.room.key ~= "prologue" and p.room.key ~= "city_night" then -- 735
		return {open = false, reason = "not_prologue"} -- 738
	end -- 738
	if p.phase ~= "prologue-wait" and p.phase ~= "prologue-well" then -- 738
		return {open = false, reason = "after_cabinet_window"} -- 741
	end -- 741
	if isPrologueIntroBlocking() then -- 741
		return {open = false, reason = "prologue_intro_active"} -- 744
	end -- 744
	if not view.archive.childCleared or not view.archive.soldierCleared then -- 744
		return {open = false, reason = "requires_both_clear"} -- 748
	end -- 748
	if view.archive.museumPhase == "locked" then -- 748
		return {open = false, reason = "phase_locked"} -- 751
	end -- 751
	return {open = true, reason = "ok"} -- 753
end -- 733
function WellMuseumPlugin.prototype.submitMuseumIntent(self, p, target) -- 756
	local contract = resolveRuntimeContract(self.injectedContract) -- 757
	if contract == nil then -- 757
		return false -- 759
	end -- 759
	local intent = {kind = "museumInteract", target = target} -- 761
	return contract:submitIntent(p, intent) -- 762
end -- 756
function WellMuseumPlugin.prototype.syncLoops(self, ctx, wantWellDrip, dripVolume, wantHallAmbience) -- 765
	if wantWellDrip then -- 765
		ctx.audio:playLoop( -- 767
			LOOP_WELL_DRIP, -- 767
			"water", -- 767
			____exports.MUSEUM_AUDIO.wellDripLoop, -- 767
			dripVolume, -- 767
			ctx.p.ticks -- 767
		) -- 767
		self.wellDripPlaying = true -- 768
	elseif self.wellDripPlaying then -- 768
		ctx.audio:stopLoop(LOOP_WELL_DRIP) -- 770
		self.wellDripPlaying = false -- 771
	end -- 771
	if wantHallAmbience then -- 771
		ctx.audio:playLoop( -- 775
			LOOP_HALL_AMBIENCE, -- 775
			"ambience", -- 775
			____exports.MUSEUM_AUDIO.hallAmbienceLoop, -- 775
			0.34, -- 775
			ctx.p.ticks -- 775
		) -- 775
		self.hallAmbiencePlaying = true -- 776
	elseif self.hallAmbiencePlaying then -- 776
		ctx.audio:stopLoop(LOOP_HALL_AMBIENCE) -- 778
		self.hallAmbiencePlaying = false -- 779
	end -- 779
end -- 765
function WellMuseumPlugin.prototype.update(self, ctx) -- 783
	self:syncRuntimeHook() -- 784
	local p = ctx.p -- 785
	local view = ctx.view -- 786
	local phase = view.archive.museumPhase -- 787
	if view.isRehearsal ~= self.rehearsal then -- 787
		self:syncLoops(ctx, false, 0, false) -- 789
		self:onBindPlay(p, view) -- 790
	end -- 790
	self.roomSessionId = ctx.events.roomSessionId -- 792
	self.lastVisualMode = view.visualMode -- 793
	self.lastPaused = ctx.paused -- 794
	self.wellAnchorX = ctx.uiW * ____exports.MATCH_CUT_ANCHOR_NX -- 797
	self.wellAnchorY = ctx.uiH * ____exports.MATCH_CUT_ANCHOR_NY -- 798
	self.glassAnchorX = ctx.uiW * ____exports.MATCH_CUT_ANCHOR_NX -- 799
	self.glassAnchorY = ctx.uiH * ____exports.MATCH_CUT_ANCHOR_NY -- 800
	local sim = self.simInput -- 803
	self.simInput = nil -- 804
	local interactPressed = ctx.input.interact.pressed or ctx.input.frameInteractPressed or sim ~= nil and sim.interact == true -- 805
	local moveX = sim ~= nil and sim.moveX ~= nil and sim.moveX or ctx.input.moveX -- 808
	if phase ~= self.prevPhase then -- 808
		local wasActive = isActiveMuseumPhase(self.prevPhase) -- 812
		self.prevPhase = phase -- 813
		if isActiveMuseumPhase(phase) then -- 813
			if phase == "well_reflect" then -- 813
				self:resetPhaseTimersForEntry("well_reflect") -- 816
				if view.archive.artifactOwned and self.artifactGrantCount < 1 then -- 816
					self.artifactGrantCount = 1 -- 818
				end -- 818
			elseif phase == "hall_walk" and not wasActive then -- 818
				self:resetPhaseTimersForEntry("hall_walk") -- 821
			elseif phase == "hall_walk" and wasActive then -- 821
				self.hallWalkX = ____exports.MUSEUM_ENTRY_X -- 823
				self.hallCamX = ____exports.MUSEUM_ENTRY_X -- 824
				self.hallFacing = 1 -- 825
				self.hallIntroElapsed = 0 -- 826
				self.holstered = false -- 827
				self.childEchoPlayed = false -- 828
				self.childEchoCountdown = -1 -- 829
			elseif phase == "lamp_turn" then -- 829
				self:resetPhaseTimersForEntry("lamp_turn", self.hallWalkX, true, self.childEchoPlayed) -- 831
			elseif phase == "return_cabinet" then -- 831
				self:resetPhaseTimersForEntry("return_cabinet") -- 833
			end -- 833
		elseif phase == "done" then -- 833
			self.savedResume = nil -- 836
		end -- 836
	end -- 836
	local gate = self:evaluateGate(p, view) -- 840
	self.gateOpen = gate.open -- 841
	self.gateBlockedReason = gate.reason -- 842
	self.nearWell = gate.open and math.abs(p.player.x - self.wellWorldX) <= ____exports.WELL_INTERACT_REACH -- 843
	if ctx.paused then -- 843
		return -- 847
	end -- 847
	local wdt = math.max(0, ctx.worldDt) -- 850
	local udt = math.max(0, ctx.uiDt) -- 851
	self.animTime = self.animTime + wdt -- 852
	if self.revisitCalmTimer > 0 then -- 852
		self.revisitCalmTimer = math.max(0, self.revisitCalmTimer - wdt) -- 855
	end -- 855
	if self.childEchoVisualT > 0 then -- 855
		self.childEchoVisualT = math.max(0, self.childEchoVisualT - udt) -- 858
	end -- 858
	if self.knock1VisualT > 0 then -- 858
		self.knock1VisualT = math.max(0, self.knock1VisualT - wdt) -- 861
	end -- 861
	if self.knock2VisualT > 0 then -- 861
		self.knock2VisualT = math.max(0, self.knock2VisualT - wdt) -- 864
	end -- 864
	if view.visualMode ~= "museum" then -- 864
		local wantDrip = gate.open and phase == "well_open" and not view.archive.museumSeen -- 869
		local dist = math.abs(p.player.x - self.wellWorldX) -- 870
		local dripVol = clamp(0.46 - dist * 0.0014, 0.08, 0.46) -- 871
		self:syncLoops(ctx, wantDrip, dripVol, false) -- 872
		if gate.open and self.nearWell and interactPressed then -- 872
			local liveNeedsSecondEnter = not view.isRehearsal and (p.room.key == "prologue" or p.room.key == "city_night") and view.archive.artifactOwned and not view.archive.museumSeen -- 875
			local alreadyAwarded = not liveNeedsSecondEnter and (view.archive.museumSeen or phase == "done" or view.archive.artifactOwned and self.artifactGrantCount >= 1) -- 879
			if (phase == "well_open" or liveNeedsSecondEnter) and not alreadyAwarded then -- 879
				self:submitMuseumIntent(p, "well_pickup") -- 884
			else -- 884
				self.revisitCalmTimer = 1.4 -- 887
				self.revisitCalmCount = self.revisitCalmCount + 1 -- 888
			end -- 888
		end -- 888
		return -- 891
	end -- 891
	local effectivePhase = p.room.key == "museum" and phase == "well_reflect" and self.liveReflectDoneInMuseumRoom and "hall_walk" or phase -- 895
	if effectivePhase == "well_reflect" then -- 895
		local dripVol = clamp( -- 900
			0.44 * (1 - smoothstep(____exports.MUSEUM_TIMINGS.wellMatchCutStart, ____exports.MUSEUM_TIMINGS.wellReflectDuration, self.reflectElapsed)), -- 900
			0, -- 900
			0.44 -- 900
		) -- 900
		self:syncLoops(ctx, dripVol > 0.03, dripVol, false) -- 901
		if wdt > 0 then -- 901
			self.reflectElapsed = self.reflectElapsed + wdt -- 904
		end -- 904
		if self.reflectElapsed >= ____exports.MUSEUM_TIMINGS.wellPickupAt then -- 904
			if self.artifactGrantCount < 1 then -- 904
				self.artifactGrantCount = 1 -- 908
			end -- 908
			ctx.audio:playOnce( -- 910
				"fe06:e01:pickup:" .. tostring(self.roomSessionId), -- 911
				"sfx", -- 912
				____exports.MUSEUM_AUDIO.artifactPickup, -- 913
				0.86, -- 914
				"museum:e01:artifact_pickup", -- 915
				p.ticks -- 916
			) -- 916
		end -- 916
		if self.reflectElapsed >= ____exports.MUSEUM_TIMINGS.wellMatchCutStart then -- 916
			ctx.audio:playOnce( -- 920
				"fe06:e01:matchcut:" .. tostring(self.roomSessionId), -- 921
				"ambience", -- 922
				____exports.MUSEUM_AUDIO.matchCutTransition, -- 923
				0.78, -- 924
				"museum:e01:match_cut", -- 925
				p.ticks -- 926
			) -- 926
		end -- 926
		self.savedResume = self:exportResumeState() -- 929
		if self.reflectElapsed >= ____exports.MUSEUM_TIMINGS.wellReflectDuration and not self.enterHallSubmitted then -- 929
			self.enterHallSubmitted = true -- 931
			if p.room.key == "museum" then -- 931
				self.liveReflectDoneInMuseumRoom = true -- 933
			end -- 933
			self:submitMuseumIntent(p, "enter_hall") -- 935
			local contract = resolveRuntimeContract(self.injectedContract) -- 936
			if contract ~= nil and contract:isRehearsal() then -- 936
				contract:enterMockMuseum("hall_walk") -- 938
			end -- 938
		end -- 938
		return -- 941
	end -- 941
	if effectivePhase == "hall_walk" then -- 941
		self:syncLoops(ctx, false, 0, true) -- 946
		self.hallIntroElapsed = self.hallIntroElapsed + udt -- 947
		local ____view_isRehearsal_16 -- 951
		if view.isRehearsal then -- 951
			____view_isRehearsal_16 = nil -- 951
		else -- 951
			____view_isRehearsal_16 = asRecord(p) -- 951
		end -- 951
		local pRec = ____view_isRehearsal_16 -- 951
		local backendWalkX = readNum(pRec, "museumWalkX") or (not view.isRehearsal and p.room.key == "museum" and p.player.x - p.ox or nil) -- 952
		self.hallMoving = false -- 954
		local previousX = self.hallWalkX -- 955
		if backendWalkX ~= nil then -- 955
			self.hallWalkX = clamp(backendWalkX, 90, ____exports.MUSEUM_HALL_WIDTH - 90) -- 957
		elseif udt > 0 and math.abs(moveX) > 0.05 then -- 957
			self.hallWalkX = clamp(self.hallWalkX + moveX * ____exports.MUSEUM_WALK_SPEED * udt, 90, ____exports.MUSEUM_HALL_WIDTH - 90) -- 959
		end -- 959
		local delta = self.hallWalkX - previousX -- 961
		if math.abs(delta) > 0.01 then -- 961
			self.hallFacing = delta >= 0 and 1 or -1 -- 963
			self.hallWalkAnim = self.hallWalkAnim + udt * 8.5 -- 964
			self.hallMoving = true -- 965
			self.hallFootstepTimer = self.hallFootstepTimer + udt -- 966
			if self.hallFootstepTimer >= 0.46 then -- 966
				self.hallFootstepTimer = 0 -- 968
				ctx.audio:playOnce( -- 969
					(("fe06:e02:step:" .. tostring(self.roomSessionId)) .. ":") .. tostring(math.floor(self.hallWalkAnim * 2)), -- 970
					"sfx", -- 971
					____exports.MUSEUM_AUDIO.hallFootstep, -- 972
					0.46, -- 973
					"museum:e02:footstep", -- 974
					p.ticks -- 975
				) -- 975
			end -- 975
		else -- 975
			self.hallFootstepTimer = math.min(self.hallFootstepTimer, 0.22) -- 979
		end -- 979
		local camFollow = math.min(1, udt * 5.2) -- 983
		self.hallCamX = self.hallCamX + (self.hallWalkX - self.hallCamX) * camFollow -- 984
		local holsterThreshold = self.caseX - 85 -- 987
		if not self.holstered and self.hallWalkX >= holsterThreshold then -- 987
			self.holstered = true -- 989
			ctx.audio:playOnce( -- 990
				"fe06:e02:holster:" .. tostring(self.roomSessionId), -- 991
				"sfx", -- 992
				____exports.MUSEUM_AUDIO.weaponHolster, -- 993
				0.76, -- 994
				"museum:e02:weapon_holster", -- 995
				p.ticks -- 996
			) -- 996
			if not self.childEchoPlayed then -- 996
				self.childEchoCountdown = ____exports.MUSEUM_TIMINGS.childEchoDelay -- 999
			end -- 999
		end -- 999
		if not view.isRehearsal and p.room.key == "museum" and p.phase == "museum-cabinet" and self.holstered and not self.cabinetAutoSynced then -- 999
			self.cabinetAutoSynced = true -- 1007
			self:submitMuseumIntent(p, "cabinet_auto") -- 1008
		end -- 1008
		if self.childEchoCountdown >= 0 and not self.childEchoPlayed then -- 1008
			self.childEchoCountdown = self.childEchoCountdown - udt -- 1012
			if self.childEchoCountdown <= 0 then -- 1012
				self.childEchoCountdown = -1 -- 1014
				self.childEchoPlayed = true -- 1015
				self.childEchoVisualT = 2.1 -- 1016
				ctx.audio:playOnce( -- 1017
					"fe06:e02:child_echo:" .. tostring(self.roomSessionId), -- 1018
					"sfx", -- 1019
					____exports.MUSEUM_AUDIO.childStepsEcho, -- 1020
					0.72, -- 1021
					"museum:e02:child_steps_echo", -- 1022
					p.ticks -- 1023
				) -- 1023
			end -- 1023
		end -- 1023
		self.nearLamp = math.abs(self.hallWalkX - self.lampX) <= 82 -- 1028
		self.nearExhibitIdx = self.nearLamp and -1 or findNearestExhibit(self.hallWalkX) -- 1029
		self.savedResume = self:exportResumeState() -- 1030
		local inp = ctx.input -- 1033
		local useUiPtr = inp.uiInside or inp.uiPressed or inp.uiHeld -- 1034
		local ____useUiPtr_17 -- 1035
		if useUiPtr then -- 1035
			____useUiPtr_17 = inp.uiInside -- 1035
		else -- 1035
			____useUiPtr_17 = inp.inside -- 1035
		end -- 1035
		local ptrInside = ____useUiPtr_17 -- 1035
		local ptrClick = inp.inputMode ~= "gamepad" and ptrInside and (inp.uiPressed or inp.fire.pressed) -- 1036
		local ptrUi = ptrInside and Vec2((useUiPtr and inp.uiX or inp.mx) / ctx.uiScale, (useUiPtr and inp.uiY or inp.my) / ctx.uiScale) or nil -- 1039
		if self.activeExhibitIdx >= 0 then -- 1039
			local moveDir = moveX < -0.5 and -1 or (moveX > 0.5 and 1 or 0) -- 1045
			local moveLeftEdge = moveDir == -1 and self.prevModalMoveDir ~= -1 -- 1046
			local moveRightEdge = moveDir == 1 and self.prevModalMoveDir ~= 1 -- 1047
			self.prevModalMoveDir = moveDir -- 1048
			local goPrev = inp.navLeft or inp.navPrevTab or moveLeftEdge or ptrClick and ptrUi ~= nil and self.modalHitRects ~= nil and self.modalHitRects.prevBtn:containsPoint(ptrUi) -- 1050
			local goNext = inp.navRight or inp.navNextTab or moveRightEdge or ptrClick and ptrUi ~= nil and self.modalHitRects ~= nil and self.modalHitRects.nextBtn:containsPoint(ptrUi) -- 1052
			local hitClose = ptrClick and ptrUi ~= nil and self.modalHitRects ~= nil and (self.modalHitRects.closeBtn:containsPoint(ptrUi) or not self.modalHitRects.panel:containsPoint(ptrUi)) -- 1054
			if goPrev then -- 1054
				local prevIdx = (self.activeExhibitIdx - 1 + #MUSEUM_EXHIBITS) % #MUSEUM_EXHIBITS -- 1058
				self:openExhibit(prevIdx) -- 1059
				ctx.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.5, 0.045) -- 1060
			elseif goNext then -- 1060
				local nextIdx = (self.activeExhibitIdx + 1) % #MUSEUM_EXHIBITS -- 1062
				self:openExhibit(nextIdx) -- 1063
				ctx.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.5, 0.045) -- 1064
			elseif interactPressed or inp.jump.pressed or inp.navBack or inp.pause.pressed or hitClose then -- 1064
				self:closeExhibit() -- 1066
				ctx.audio:playUi("ui:back", "assets/audio/ui/menu_back.ogg", 0.64, 0.05) -- 1067
			end -- 1067
			return -- 1069
		end -- 1069
		if self.nearLamp and (interactPressed or ptrClick and ptrUi ~= nil and self.lampHitRect ~= nil and self.lampHitRect:containsPoint(ptrUi)) then -- 1069
			self:closeExhibit() -- 1074
			self:submitMuseumIntent(p, "lamp_turn") -- 1075
			return -- 1076
		end -- 1076
		if self.nearExhibitIdx >= 0 and interactPressed then -- 1076
			self:openExhibit(self.nearExhibitIdx) -- 1079
			ctx.audio:playUi("ui:confirm", "assets/audio/ui/menu_confirm.ogg", 0.68, 0.05) -- 1080
			if self.nearExhibitIdx == 3 and not self.holstered then -- 1080
				self.holstered = true -- 1082
				ctx.audio:playOnce( -- 1083
					"fe06:e02:holster:" .. tostring(self.roomSessionId), -- 1084
					"sfx", -- 1085
					____exports.MUSEUM_AUDIO.weaponHolster, -- 1086
					0.76, -- 1087
					"museum:e02:weapon_holster", -- 1088
					p.ticks -- 1089
				) -- 1089
				if not self.childEchoPlayed then -- 1089
					self.childEchoCountdown = ____exports.MUSEUM_TIMINGS.childEchoDelay -- 1092
				end -- 1092
			end -- 1092
			return -- 1095
		end -- 1095
		if ptrClick and ptrUi ~= nil then -- 1095
			local hi = 0 -- 1098
			do -- 1098
				hi = 0 -- 1099
				while hi < #self.exhibitHitBoxes do -- 1099
					if self.exhibitHitBoxes[hi + 1].rect:containsPoint(ptrUi) then -- 1099
						self:openExhibit(self.exhibitHitBoxes[hi + 1].idx) -- 1101
						ctx.audio:playUi("ui:confirm", "assets/audio/ui/menu_confirm.ogg", 0.68, 0.05) -- 1102
						return -- 1103
					end -- 1103
					hi = hi + 1 -- 1099
				end -- 1099
			end -- 1099
		end -- 1099
		return -- 1107
	end -- 1107
	if effectivePhase == "lamp_turn" then -- 1107
		self.activeExhibitIdx = -1 -- 1112
		self:syncLoops(ctx, false, 0, true) -- 1113
		if wdt > 0 then -- 1113
			self.lampElapsed = self.lampElapsed + wdt -- 1115
		end -- 1115
		if p.room.key == "museum" then -- 1115
			local targetX = clamp(p.player.x - p.ox, 90, ____exports.MUSEUM_HALL_WIDTH - 90) -- 1119
			local delta = targetX - self.hallWalkX -- 1120
			self.hallMoving = math.abs(delta) > 0.25 -- 1121
			if self.hallMoving then -- 1121
				self.hallFacing = delta >= 0 and 1 or -1 -- 1123
				self.hallWalkAnim = self.hallWalkAnim + udt * 8.5 -- 1124
			end -- 1124
			self.hallWalkX = targetX -- 1126
			self.hallCamX = self.hallCamX + (self.hallWalkX - self.hallCamX) * math.min(1, udt * 5.2) -- 1127
		end -- 1127
		ctx.audio:playOnce( -- 1129
			"fe06:e02:lamp_turn:" .. tostring(self.roomSessionId), -- 1130
			"sfx", -- 1131
			____exports.MUSEUM_AUDIO.lampTurn, -- 1132
			0.82, -- 1133
			"museum:e02:lamp_turn", -- 1134
			p.ticks -- 1135
		) -- 1135
		if self.lampElapsed >= ____exports.MUSEUM_TIMINGS.lampLineAt then -- 1135
			self.lineDawnShown = true -- 1138
			ctx.audio:playOnce( -- 1139
				"fe06:e02:line_dawn:" .. tostring(self.roomSessionId), -- 1140
				"voice", -- 1141
				____exports.MUSEUM_AUDIO.lineDawn, -- 1142
				0.92, -- 1143
				"museum:e02:line_dawn", -- 1144
				p.ticks -- 1145
			) -- 1145
		end -- 1145
		if self.lampElapsed >= ____exports.MUSEUM_TIMINGS.lampKnock1At and not self.knock1Played then -- 1145
			self.knock1Played = true -- 1149
			self.knock1VisualT = 0.85 -- 1150
			ctx.audio:playOnce( -- 1151
				"fe06:e02:knock1:" .. tostring(self.roomSessionId), -- 1152
				"sfx", -- 1153
				____exports.MUSEUM_AUDIO.knockHallFirst, -- 1154
				0.88, -- 1155
				"museum:knock:1", -- 1156
				p.ticks -- 1157
			) -- 1157
		end -- 1157
		self.savedResume = self:exportResumeState() -- 1160
		if self.lampElapsed >= ____exports.MUSEUM_TIMINGS.lampTurnDuration and not self.beginReturnSubmitted then -- 1160
			self.beginReturnSubmitted = true -- 1163
			self:submitMuseumIntent(p, "begin_return_cabinet") -- 1164
			local contract = resolveRuntimeContract(self.injectedContract) -- 1165
			if contract ~= nil and contract:isRehearsal() then -- 1165
				contract:enterMockMuseum("return_cabinet") -- 1167
			end -- 1167
		end -- 1167
		return -- 1170
	end -- 1170
	if phase == "return_cabinet" then -- 1170
		self:syncLoops(ctx, false, 0, false) -- 1175
		if wdt > 0 then -- 1175
			self.returnElapsed = self.returnElapsed + wdt -- 1177
		end -- 1177
		if self.returnElapsed >= ____exports.MUSEUM_TIMINGS.returnKnock2At and not self.knock2Played then -- 1177
			self.knock2Played = true -- 1180
			self.knock2VisualT = 0.9 -- 1181
			ctx.audio:playOnce( -- 1182
				"fe06:e02:knock2:" .. tostring(self.roomSessionId), -- 1183
				"sfx", -- 1184
				____exports.MUSEUM_AUDIO.knockCabinetSecond, -- 1185
				0.92, -- 1186
				"museum:knock:2", -- 1187
				p.ticks -- 1188
			) -- 1188
		end -- 1188
		self.savedResume = self:exportResumeState() -- 1191
		if self.returnElapsed >= ____exports.MUSEUM_TIMINGS.returnCabinetDuration and not self.returnCompleteSubmitted then -- 1191
			self.returnCompleteSubmitted = true -- 1194
			self:submitMuseumIntent(p, "return_cabinet") -- 1195
		end -- 1195
	end -- 1195
end -- 783
function WellMuseumPlugin.prototype.drawBackdrop(self, bgDraw, _bgGlow, _backdropArt, ctx) -- 1200
	if ctx.view.visualMode ~= "museum" then -- 1200
		return false -- 1207
	end -- 1207
	bgDraw:drawRect( -- 1210
		Rect(0, 0, ctx.w, ctx.h), -- 1210
		Color(11, 13, 18, 255) -- 1210
	) -- 1210
	return true -- 1211
end -- 1200
function WellMuseumPlugin.prototype.drawWorld(self, _fgDraw, _fgGlow, _worldArt, ctx) -- 1214
	return ctx.view.visualMode == "museum" -- 1220
end -- 1214
function WellMuseumPlugin.prototype.drawPropsOverlay(self, _fgDraw, _fgGlow, _worldArt, ctx) -- 1223
	return ctx.view.visualMode == "museum" -- 1229
end -- 1223
function WellMuseumPlugin.prototype.drawActorsOverlay(self, fgDraw, fgGlow, _worldArt, ctx) -- 1235
	if not self.gateOpen or ctx.view.visualMode == "museum" then -- 1235
		return -- 1242
	end -- 1242
	local cam = ctx.cam -- 1244
	local wellCx = cam:sx(self.wellWorldX) -- 1245
	local groundY = cam:sy(0, 0) -- 1246
	local phase = ctx.view.archive.museumPhase -- 1247
	local activeLure = phase == "well_open" and not ctx.view.archive.museumSeen -- 1248
	local archW = cam:len(68) -- 1251
	local archH = cam:len(96) -- 1252
	local archX = wellCx - archW * 0.54 -- 1253
	fillVGradRect( -- 1254
		fgDraw, -- 1255
		archX, -- 1256
		groundY, -- 1257
		archW, -- 1258
		archH, -- 1259
		Color(12, 16, 22, 232), -- 1260
		Color(18, 24, 34, 212) -- 1261
	) -- 1261
	fgDraw:drawRect( -- 1264
		Rect(archX - 4, groundY, 6, archH), -- 1264
		Color(48, 54, 62, 240) -- 1264
	) -- 1264
	fgDraw:drawRect( -- 1265
		Rect(archX + archW - 2, groundY, 6, archH), -- 1265
		Color(48, 54, 62, 240) -- 1265
	) -- 1265
	fgDraw:drawRect( -- 1266
		Rect(archX - 6, groundY + archH - 8, archW + 12, 10), -- 1266
		Color(62, 68, 76, 245) -- 1266
	) -- 1266
	local rimW = cam:len(38) -- 1269
	local rimH = cam:len(22) -- 1270
	local rimX = wellCx - rimW * 0.5 -- 1271
	fgDraw:drawRect( -- 1272
		Rect(rimX, groundY, rimW, rimH), -- 1273
		Color(46, 52, 60, 250), -- 1274
		1.2, -- 1275
		Color(102, 110, 120, 215) -- 1276
	) -- 1276
	fgDraw:drawEllipse( -- 1279
		Vec2(wellCx, groundY + rimH), -- 1279
		rimW * 0.52, -- 1279
		cam:len(5.5), -- 1279
		Color(74, 82, 92, 250) -- 1279
	) -- 1279
	fgDraw:drawEllipse( -- 1280
		Vec2(wellCx, groundY + rimH), -- 1280
		rimW * 0.38, -- 1280
		cam:len(3.8), -- 1280
		Color(8, 12, 18, 255) -- 1280
	) -- 1280
	local dripCycle = self.animTime * 0.58 % 1 -- 1283
	local rippleR = cam:len(3 + dripCycle * 11) -- 1284
	local rippleAlpha = math.floor((1 - dripCycle) * (activeLure and 155 or 42) + 0.5) -- 1285
	if activeLure then -- 1285
		local shimmer = 0.65 + 0.35 * math.sin(self.animTime * 2.9) -- 1287
		fgDraw:drawCircle( -- 1289
			Vec2(wellCx, groundY + rimH), -- 1289
			cam:len(2.8), -- 1289
			Color( -- 1289
				236, -- 1289
				244, -- 1289
				252, -- 1289
				math.floor(215 * shimmer + 0.5) -- 1289
			) -- 1289
		) -- 1289
		drawEllipseRing( -- 1290
			fgDraw, -- 1290
			wellCx, -- 1290
			groundY + rimH, -- 1290
			rippleR, -- 1290
			rippleR * 0.36, -- 1290
			Color(0, 0, 0, 0), -- 1290
			1.1, -- 1290
			Color(210, 226, 242, rippleAlpha), -- 1290
			24 -- 1290
		) -- 1290
		fillRadialGlow( -- 1291
			fgGlow, -- 1292
			wellCx, -- 1293
			groundY + rimH + cam:len(8), -- 1294
			cam:len(30), -- 1295
			cam:len(38), -- 1296
			Color( -- 1297
				206, -- 1297
				224, -- 1297
				244, -- 1297
				math.floor(52 * shimmer + 0.5) -- 1297
			), -- 1297
			Color(148, 178, 212, 0), -- 1298
			16 -- 1299
		) -- 1299
		if dripCycle < 0.24 then -- 1299
			local dropK = dripCycle / 0.24 -- 1303
			local dropY = groundY + archH * 0.72 - dropK * (archH * 0.72 - rimH) -- 1304
			fgDraw:drawSegment( -- 1305
				Vec2(wellCx, dropY), -- 1306
				Vec2( -- 1307
					wellCx, -- 1307
					dropY + cam:len(4.5) -- 1307
				), -- 1307
				1.4, -- 1308
				Color(214, 228, 244, 185) -- 1309
			) -- 1309
		end -- 1309
	elseif self.revisitCalmTimer > 0 then -- 1309
		local calmK = 1 - clamp01(self.revisitCalmTimer / 1.4) -- 1314
		local calmR = cam:len(3 + calmK * 10) -- 1315
		drawEllipseRing( -- 1316
			fgDraw, -- 1317
			wellCx, -- 1318
			groundY + rimH, -- 1319
			calmR, -- 1320
			calmR * 0.35, -- 1321
			Color(0, 0, 0, 0), -- 1322
			1, -- 1323
			Color( -- 1324
				148, -- 1324
				160, -- 1324
				172, -- 1324
				math.floor((1 - calmK) * 120 + 0.5) -- 1324
			), -- 1324
			24 -- 1325
		) -- 1325
	end -- 1325
end -- 1235
function WellMuseumPlugin.prototype.drawCutsceneOverlay(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 1335
	local view = ctx.view -- 1342
	local phase = view.archive.museumPhase -- 1343
	if view.visualMode ~= "museum" then -- 1343
		if self.gateOpen and self.nearWell and view.assistHintsEnabled and phase == "well_open" and not view.archive.museumSeen then -- 1343
			local sx = ctx.cam:sx(self.wellWorldX) / ctx.uiScale -- 1348
			local sy = (ctx.cam:sy(0, 0) + ctx.cam:len(54)) / ctx.uiScale -- 1349
			drawSilkVeil( -- 1350
				uiDraw, -- 1350
				uiArt, -- 1350
				"fe06_well_hint_veil", -- 1350
				sx, -- 1350
				sy, -- 1350
				132, -- 1350
				26, -- 1350
				PALETTE.panelBg, -- 1350
				0.82, -- 1350
				1 -- 1350
			) -- 1350
			ctx.texts:put( -- 1351
				"xs", -- 1352
				getActiveTarget():adaptHintSentence("[E] 俯身看井", ctx.input.inputMode, ctx.input.gamepadLayout), -- 1353
				sx, -- 1354
				sy, -- 1355
				toColor(PALETTE.textBright), -- 1356
				0.5, -- 1357
				0.5, -- 1358
				"Center", -- 1359
				0.6, -- 1360
				0.92 -- 1361
			) -- 1361
		end -- 1361
		return false -- 1364
	end -- 1364
	local w = ctx.uiW -- 1367
	local h = ctx.uiH -- 1368
	local effectivePhase = ctx.p.room.key == "museum" and phase == "well_reflect" and self.liveReflectDoneInMuseumRoom and "hall_walk" or phase -- 1370
	if effectivePhase == "well_reflect" then -- 1370
		self:renderE01WellReflectMatchCut( -- 1375
			uiDraw, -- 1375
			uiInkDraw, -- 1375
			uiArt, -- 1375
			uiGlow, -- 1375
			ctx, -- 1375
			w, -- 1375
			h -- 1375
		) -- 1375
		return true -- 1376
	end -- 1376
	if effectivePhase == "hall_walk" then -- 1376
		self:renderE02MuseumHall( -- 1379
			uiDraw, -- 1379
			uiInkDraw, -- 1379
			uiArt, -- 1379
			uiGlow, -- 1379
			ctx, -- 1379
			w, -- 1379
			h, -- 1379
			0, -- 1379
			false -- 1379
		) -- 1379
		return true -- 1380
	end -- 1380
	if effectivePhase == "lamp_turn" then -- 1380
		local turnProg = smoothstep(0, 1.15, self.lampElapsed) -- 1383
		self:renderE02MuseumHall( -- 1384
			uiDraw, -- 1384
			uiInkDraw, -- 1384
			uiArt, -- 1384
			uiGlow, -- 1384
			ctx, -- 1384
			w, -- 1384
			h, -- 1384
			turnProg, -- 1384
			true -- 1384
		) -- 1384
		return true -- 1385
	end -- 1385
	if effectivePhase == "return_cabinet" then -- 1385
		self:renderE02ReturnCabinet( -- 1388
			uiDraw, -- 1388
			uiInkDraw, -- 1388
			uiArt, -- 1388
			uiGlow, -- 1388
			ctx, -- 1388
			w, -- 1388
			h -- 1388
		) -- 1388
		return true -- 1389
	end -- 1389
	return false -- 1391
end -- 1335
function WellMuseumPlugin.prototype.renderE01WellReflectMatchCut(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, w, h) -- 1397
	local t = self.reflectElapsed -- 1406
	local ax = self.wellAnchorX -- 1407
	local ay = self.wellAnchorY -- 1408
	local matchK = smoothstep(____exports.MUSEUM_TIMINGS.wellMatchCutStart, ____exports.MUSEUM_TIMINGS.wellReflectDuration, t) -- 1409
	local wellAlpha = 1 - matchK -- 1410
	fillVGradRect( -- 1413
		uiDraw, -- 1414
		0, -- 1415
		0, -- 1416
		w, -- 1417
		h, -- 1418
		Color( -- 1419
			math.floor(8 + 14 * matchK + 0.5), -- 1420
			math.floor(10 + 16 * matchK + 0.5), -- 1421
			math.floor(15 + 20 * matchK + 0.5), -- 1422
			255 -- 1423
		), -- 1423
		Color( -- 1425
			math.floor(14 + 22 * matchK + 0.5), -- 1426
			math.floor(18 + 26 * matchK + 0.5), -- 1427
			math.floor(26 + 30 * matchK + 0.5), -- 1428
			255 -- 1429
		) -- 1429
	) -- 1429
	if wellAlpha > 0.01 then -- 1429
		local wellR = math.min(w, h) * (0.31 + matchK * 0.24) -- 1435
		uiDraw:drawCircle( -- 1436
			Vec2(ax, ay), -- 1436
			wellR * 1.05, -- 1436
			Color( -- 1436
				7, -- 1436
				11, -- 1436
				17, -- 1436
				math.floor(255 * wellAlpha + 0.5) -- 1436
			) -- 1436
		) -- 1436
		uiArt:tryPlacePath( -- 1437
			"assets/art/tex_diorama_ming.clip|ming_water", -- 1438
			"fe06_well_water_tex", -- 1439
			ax + math.sin(t * 0.8) * 6, -- 1440
			ay + math.cos(t * 0.6) * 5, -- 1441
			wellR * 1.48, -- 1442
			wellR * 1.48, -- 1443
			{ -- 1444
				color = Color(74, 96, 122, 255), -- 1445
				opacity = 0.44 * wellAlpha, -- 1446
				smooth = true, -- 1447
				layer = 0 -- 1448
			} -- 1448
		) -- 1448
		local rimSize = wellR * 2.86 -- 1451
		if not uiArt:tryPlacePath( -- 1451
			"assets/art/cutscene_well_museum.clip|well_topdown_rim", -- 1453
			"fe06_well_topdown_rim", -- 1454
			ax, -- 1455
			ay, -- 1456
			rimSize, -- 1457
			rimSize * (361 / 369), -- 1458
			{ -- 1459
				anchorX = 0.5, -- 1460
				anchorY = 0.5, -- 1461
				color = Color(176, 188, 198, 255), -- 1462
				opacity = wellAlpha, -- 1463
				smooth = true, -- 1464
				layer = 2 -- 1465
			} -- 1465
		) then -- 1465
			uiDraw:drawCircle( -- 1468
				Vec2(ax, ay), -- 1468
				wellR + 36, -- 1468
				Color( -- 1468
					30, -- 1468
					35, -- 1468
					42, -- 1468
					math.floor(240 * wellAlpha + 0.5) -- 1468
				) -- 1468
			) -- 1468
			uiDraw:drawCircle( -- 1469
				Vec2(ax, ay), -- 1469
				wellR, -- 1469
				Color( -- 1469
					7, -- 1469
					11, -- 1469
					17, -- 1469
					math.floor(255 * wellAlpha + 0.5) -- 1469
				) -- 1469
			) -- 1469
		end -- 1469
		local ri = 0 -- 1473
		do -- 1473
			ri = 0 -- 1474
			while ri < 3 do -- 1474
				local cyc = (t * 0.42 + ri * 0.33) % 1 -- 1475
				local r = 20 + cyc * (wellR * 0.85) -- 1476
				local ra = math.floor((1 - cyc) * 88 * wellAlpha + 0.5) -- 1477
				drawCircleRing( -- 1478
					uiInkDraw, -- 1478
					ax, -- 1478
					ay, -- 1478
					r, -- 1478
					Color(0, 0, 0, 0), -- 1478
					1.1, -- 1478
					Color(176, 198, 222, ra), -- 1478
					32 -- 1478
				) -- 1478
				ri = ri + 1 -- 1474
			end -- 1474
		end -- 1474
		local compassSlide = smoothstep(0.15, 0.95, t) -- 1482
		local compX = ax + (1 - compassSlide) * 140 -- 1483
		local compY = ay - (1 - compassSlide) * 90 -- 1484
		uiArt:tryPlacePath( -- 1485
			"assets/art/cutscene_cuff_rig.clip|needle_pouch_compass", -- 1486
			"fe06_well_compass_pouch", -- 1487
			compX - 6, -- 1488
			compY - 10, -- 1489
			168, -- 1490
			172, -- 1491
			{ -- 1492
				anchorX = 0.5, -- 1493
				anchorY = 0.5, -- 1494
				angle = -10, -- 1495
				opacity = 0.92 * wellAlpha, -- 1496
				smooth = true, -- 1497
				layer = 3 -- 1498
			} -- 1498
		) -- 1498
		drawCircleRing( -- 1501
			uiInkDraw, -- 1502
			compX, -- 1503
			compY, -- 1504
			56, -- 1505
			Color(0, 0, 0, 0), -- 1506
			1.2, -- 1507
			Color( -- 1508
				224, -- 1508
				206, -- 1508
				166, -- 1508
				math.floor(115 * wellAlpha + 0.5) -- 1508
			), -- 1508
			32 -- 1509
		) -- 1509
		if t >= ____exports.MUSEUM_TIMINGS.wellPickupAt then -- 1509
			local pickK = smoothstep(____exports.MUSEUM_TIMINGS.wellPickupAt, ____exports.MUSEUM_TIMINGS.wellMatchCutStart, t) -- 1514
			local liftY = ay + pickK * 14 -- 1515
			drawCircleRing( -- 1516
				uiInkDraw, -- 1517
				ax, -- 1518
				liftY, -- 1519
				24 + pickK * 12, -- 1520
				Color(0, 0, 0, 0), -- 1521
				1.6, -- 1522
				Color( -- 1523
					226, -- 1523
					204, -- 1523
					152, -- 1523
					math.floor(215 * (1 - matchK * 0.65) + 0.5) -- 1523
				), -- 1523
				28 -- 1524
			) -- 1524
			local capA = smoothstep(____exports.MUSEUM_TIMINGS.wellPickupAt, ____exports.MUSEUM_TIMINGS.wellPickupAt + 0.35, t) * (1 - matchK) -- 1526
			if capA > 0.03 then -- 1526
				drawSilkVeil( -- 1528
					uiDraw, -- 1528
					uiArt, -- 1528
					"fe06_pickup_veil", -- 1528
					w * 0.5, -- 1528
					96, -- 1528
					300, -- 1528
					34, -- 1528
					PALETTE.inkVoid, -- 1528
					0.78 * capA, -- 1528
					5 -- 1528
				) -- 1528
				ctx.texts:put( -- 1529
					"sm", -- 1530
					"拾起「时间穿梭器」", -- 1531
					w * 0.5, -- 1532
					96, -- 1533
					toColor(PALETTE.amberCore), -- 1534
					0.5, -- 1535
					0.5, -- 1536
					"Center", -- 1537
					1.4, -- 1538
					capA -- 1539
				) -- 1539
			end -- 1539
		end -- 1539
	end -- 1539
	if matchK > 0.01 then -- 1539
		local cover = math.max(w / 960, h / 540) -- 1547
		uiArt:tryPlacePath( -- 1548
			"assets/art/bg_museum_hall.png", -- 1549
			"fe06_match_museum_bg", -- 1550
			w * 0.5 + (self.glassAnchorX - w * 0.47) * 0.4, -- 1551
			h * 0.5, -- 1552
			960 * cover, -- 1553
			540 * cover, -- 1554
			{ -- 1555
				anchorX = 0.5, -- 1556
				anchorY = 0.5, -- 1557
				opacity = matchK * 0.94, -- 1558
				smooth = true, -- 1559
				layer = 1 -- 1560
			} -- 1560
		) -- 1560
		local caseW = 240 -- 1563
		local caseH = 224 -- 1564
		local caseX = self.glassAnchorX - caseW * 0.5 -- 1565
		local caseY = self.glassAnchorY - caseH * 0.54 -- 1566
		fillGradQuad( -- 1567
			uiInkDraw, -- 1568
			self.glassAnchorX - 42, -- 1569
			caseY + caseH - 6, -- 1569
			Color( -- 1569
				224, -- 1569
				236, -- 1569
				248, -- 1569
				math.floor(44 * matchK + 0.5) -- 1569
			), -- 1569
			self.glassAnchorX + 24, -- 1570
			caseY + caseH - 6, -- 1570
			Color( -- 1570
				238, -- 1570
				246, -- 1570
				255, -- 1570
				math.floor(78 * matchK + 0.5) -- 1570
			), -- 1570
			self.glassAnchorX - 18, -- 1571
			caseY + 6, -- 1571
			Color( -- 1571
				224, -- 1571
				236, -- 1571
				248, -- 1571
				math.floor(24 * matchK + 0.5) -- 1571
			), -- 1571
			self.glassAnchorX - 82, -- 1572
			caseY + 6, -- 1572
			Color(224, 236, 248, 0) -- 1572
		) -- 1572
		uiArt:tryPlacePath( -- 1574
			"assets/art/cutscene_cuff_rig.clip|needle_pouch_compass", -- 1575
			"fe06_match_pouch_token", -- 1576
			self.glassAnchorX, -- 1577
			caseY + 86, -- 1578
			74, -- 1579
			76, -- 1580
			{ -- 1581
				anchorX = 0.5, -- 1582
				anchorY = 0.5, -- 1583
				opacity = matchK * 0.94, -- 1584
				smooth = true, -- 1585
				layer = 4 -- 1586
			} -- 1586
		) -- 1586
	end -- 1586
	local flashPeak = math.sin(matchK * math.pi) -- 1592
	local coreR = 8 + flashPeak * 18 -- 1593
	uiInkDraw:drawCircle( -- 1594
		Vec2(ax, ay), -- 1594
		coreR * 0.55, -- 1594
		Color(248, 252, 255, 248) -- 1594
	) -- 1594
	fillRadialGlow( -- 1595
		uiGlow, -- 1596
		ax, -- 1597
		ay, -- 1598
		52 + flashPeak * 145, -- 1599
		46 + flashPeak * 115, -- 1600
		Color( -- 1601
			238, -- 1601
			246, -- 1601
			255, -- 1601
			math.floor(145 + flashPeak * 95 + 0.5) -- 1601
		), -- 1601
		Color(174, 204, 238, 0), -- 1602
		20 -- 1603
	) -- 1603
	if flashPeak > 0.05 then -- 1603
		local rayW = 70 + flashPeak * 260 -- 1607
		fillHGradRect( -- 1608
			uiGlow, -- 1608
			ax - rayW, -- 1608
			ay - 2, -- 1608
			rayW, -- 1608
			4, -- 1608
			Color(224, 238, 252, 0), -- 1608
			Color( -- 1608
				242, -- 1608
				248, -- 1608
				255, -- 1608
				math.floor(160 * flashPeak + 0.5) -- 1608
			) -- 1608
		) -- 1608
		fillHGradRect( -- 1609
			uiGlow, -- 1609
			ax, -- 1609
			ay - 2, -- 1609
			rayW, -- 1609
			4, -- 1609
			Color( -- 1609
				242, -- 1609
				248, -- 1609
				255, -- 1609
				math.floor(160 * flashPeak + 0.5) -- 1609
			), -- 1609
			Color(224, 238, 252, 0) -- 1609
		) -- 1609
	end -- 1609
	self:drawLetterbox( -- 1612
		uiInkDraw, -- 1612
		w, -- 1612
		h, -- 1612
		42, -- 1612
		0.92 -- 1612
	) -- 1612
end -- 1397
function WellMuseumPlugin.prototype.renderE02MuseumHall(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, w, h, lampTurnProg, inLampTurn) -- 1618
	local floorY = 148 -- 1629
	local wallTopY = h - 86 -- 1630
	local halfW = w * 0.5 -- 1631
	local camMin = math.min(____exports.MUSEUM_HALL_WIDTH * 0.5, halfW - 40) -- 1632
	local camMax = math.max(____exports.MUSEUM_HALL_WIDTH * 0.5, ____exports.MUSEUM_HALL_WIDTH - halfW + 40) -- 1633
	local camX = clamp(self.hallCamX, camMin, camMax) -- 1634
	local function toScreenX(hx) -- 1635
		return halfW + (hx - camX) -- 1635
	end -- 1635
	fillVGradRect( -- 1638
		uiDraw, -- 1638
		0, -- 1638
		floorY, -- 1638
		w, -- 1638
		h - floorY, -- 1638
		Color(26, 31, 38, 255), -- 1638
		Color(16, 20, 26, 255) -- 1638
	) -- 1638
	fillVGradRect( -- 1639
		uiDraw, -- 1639
		0, -- 1639
		0, -- 1639
		w, -- 1639
		floorY, -- 1639
		Color(14, 17, 22, 255), -- 1639
		Color(32, 37, 45, 255) -- 1639
	) -- 1639
	local bgW = math.max(w * 1.18, ____exports.MUSEUM_HALL_WIDTH + 200) -- 1640
	local bgH = h -- 1641
	local bgCenterX = toScreenX(____exports.MUSEUM_HALL_WIDTH * 0.5) -- 1642
	local paintedHall = uiArt:tryPlacePath( -- 1643
		"assets/art/bg_museum_hall.png", -- 1644
		"fe06_museum_hall_bg", -- 1645
		bgCenterX, -- 1646
		h * 0.5, -- 1647
		bgW, -- 1648
		bgH, -- 1649
		{ -- 1650
			anchorX = 0.5, -- 1651
			anchorY = 0.5, -- 1652
			opacity = 1, -- 1653
			smooth = true, -- 1654
			layer = -6 -- 1655
		} -- 1655
	) -- 1655
	if not paintedHall then -- 1655
		uiDraw:drawRect( -- 1659
			Rect(0, wallTopY, w, h - wallTopY), -- 1659
			Color(11, 14, 19, 255) -- 1659
		) -- 1659
		uiDraw:drawSegment( -- 1660
			Vec2(0, floorY), -- 1660
			Vec2(w, floorY), -- 1660
			2, -- 1660
			Color(76, 86, 98, 220) -- 1660
		) -- 1660
	end -- 1660
	local modalOpen = not inLampTurn and self.activeExhibitIdx >= 0 -- 1664
	self.exhibitHitBoxes = renderMuseumHallExhibits( -- 1665
		uiDraw, -- 1666
		uiInkDraw, -- 1667
		uiArt, -- 1668
		uiGlow, -- 1669
		ctx.texts, -- 1670
		toScreenX, -- 1671
		floorY, -- 1672
		w, -- 1673
		h, -- 1674
		self.nearExhibitIdx, -- 1675
		self.inspectedExhibits, -- 1676
		inLampTurn, -- 1677
		self.animTime, -- 1678
		paintedHall, -- 1679
		modalOpen -- 1680
	) -- 1680
	local caseSx = toScreenX(self.caseX) -- 1682
	local lampSx = toScreenX(self.lampX + 40) -- 1686
	local winSx = toScreenX(____exports.MUSEUM_WINDOW_CENTER_X) -- 1687
	local reflectK = inLampTurn and smoothstep(____exports.MUSEUM_TIMINGS.lampReflectStart, 2.35, self.lampElapsed) or 0 -- 1688
	self.lampHitRect = nil -- 1692
	if winSx > -260 and winSx < w + 260 then -- 1692
		local winW = ____exports.MUSEUM_WINDOW_W -- 1694
		local winH = ____exports.MUSEUM_WINDOW_H -- 1695
		local winX = winSx - winW * 0.5 -- 1696
		local winY = ____exports.MUSEUM_WINDOW_Y -- 1697
		if not paintedHall then -- 1697
			fillVGradRect( -- 1699
				uiDraw, -- 1699
				winX, -- 1699
				winY, -- 1699
				winW, -- 1699
				winH, -- 1699
				Color(54, 68, 92, 255), -- 1699
				Color(30, 44, 70, 255) -- 1699
			) -- 1699
			uiInkDraw:drawRect( -- 1700
				Rect(winX, winY, winW, winH), -- 1700
				Color(0, 0, 0, 0), -- 1700
				3, -- 1700
				Color(68, 76, 88, 245) -- 1700
			) -- 1700
		end -- 1700
		if reflectK > 0.02 then -- 1700
			if not uiArt:tryPlace( -- 1700
				"slide_e02_window_dawn", -- 1705
				"fe06_window_courtyard", -- 1705
				winSx, -- 1705
				winY + 240, -- 1705
				winW - 8, -- 1705
				468, -- 1705
				{ -- 1705
					opacity = reflectK * 0.86, -- 1706
					color = Color(248, 234, 206, 255), -- 1707
					layer = -5 -- 1708
				} -- 1708
			) then -- 1708
				uiArt:tryPlace( -- 1710
					"bgFar_prologue", -- 1710
					"fe06_window_courtyard_fb", -- 1710
					winSx, -- 1710
					winY + 26, -- 1710
					winW - 8, -- 1710
					winH - 52, -- 1710
					{ -- 1710
						opacity = reflectK * 0.52, -- 1711
						color = Color(242, 222, 188, 255), -- 1712
						layer = -5 -- 1713
					} -- 1713
				) -- 1713
			end -- 1713
			fillRadialGlow( -- 1716
				uiGlow, -- 1716
				winSx, -- 1716
				winY + winH * 0.48, -- 1716
				178, -- 1716
				210, -- 1716
				Color( -- 1716
					248, -- 1716
					220, -- 1716
					170, -- 1716
					math.floor(112 * reflectK + 0.5) -- 1716
				), -- 1716
				Color(214, 174, 112, 0), -- 1716
				18 -- 1716
			) -- 1716
		end -- 1716
		local aimDir = -0.65 + lampTurnProg * 1.48 -- 1720
		local lampH = 192 -- 1721
		local lampW = lampH * (236 / 360) -- 1722
		local lampBaseY = floorY - 8 -- 1723
		local headX = lampSx + 18 + math.sin(aimDir) * 20 -- 1724
		local headY = lampBaseY + lampH - 34 + math.cos(aimDir) * 10 -- 1725
		uiArt:tryPlace( -- 1727
			"ink_frame_mask", -- 1727
			"fe06_lamp_shadow", -- 1727
			lampSx, -- 1727
			lampBaseY + 4, -- 1727
			62, -- 1727
			8, -- 1727
			{ -- 1727
				color = Color(6, 8, 12, 255), -- 1728
				opacity = 0.4, -- 1729
				layer = 3 -- 1730
			} -- 1730
		) -- 1730
		if not uiArt:tryPlacePath( -- 1730
			"assets/art/cutscene_well_museum.clip|museum_brass_lamp", -- 1733
			"fe06_museum_brass_lamp", -- 1734
			lampSx, -- 1735
			lampBaseY, -- 1736
			lampW, -- 1737
			lampH, -- 1738
			{ -- 1739
				anchorX = 0.5, -- 1740
				anchorY = 0, -- 1741
				angle = 0, -- 1742
				opacity = 0.98, -- 1743
				smooth = true, -- 1744
				layer = 4 -- 1745
			} -- 1745
		) then -- 1745
			uiDraw:drawRect( -- 1748
				Rect(lampSx - 17, lampBaseY, 34, 96), -- 1748
				Color(34, 39, 48, 250) -- 1748
			) -- 1748
		end -- 1748
		self.lampHitRect = Rect(lampSx - 68, lampBaseY - 8, 136, lampH + 40) -- 1750
		if not modalOpen then -- 1750
			local beamLen = 138 + lampTurnProg * 86 -- 1754
			local bxEnd = headX + math.sin(aimDir) * beamLen -- 1755
			local byEnd = headY + math.cos(aimDir) * 28 -- 1756
			local perpX = -math.cos(aimDir) * 18 -- 1757
			local perpY = math.sin(aimDir) * 34 -- 1758
			fillGradQuad( -- 1759
				uiGlow, -- 1760
				headX, -- 1761
				headY - 4, -- 1761
				Color( -- 1761
					246, -- 1761
					224, -- 1761
					178, -- 1761
					math.floor(68 + 46 * lampTurnProg + 0.5) -- 1761
				), -- 1761
				headX, -- 1762
				headY + 4, -- 1762
				Color( -- 1762
					246, -- 1762
					224, -- 1762
					178, -- 1762
					math.floor(68 + 46 * lampTurnProg + 0.5) -- 1762
				), -- 1762
				bxEnd + perpX, -- 1763
				byEnd + perpY + 34, -- 1763
				Color(238, 206, 148, 0), -- 1763
				bxEnd - perpX, -- 1764
				byEnd - perpY - 22, -- 1764
				Color(238, 206, 148, 0) -- 1764
			) -- 1764
			fillRadialGlow( -- 1766
				uiGlow, -- 1766
				headX, -- 1766
				headY, -- 1766
				38, -- 1766
				38, -- 1766
				Color(248, 228, 186, 82), -- 1766
				Color(224, 194, 140, 0), -- 1766
				14 -- 1766
			) -- 1766
		end -- 1766
	end -- 1766
	local aisleFeetY = floorY - 30 -- 1771
	local playerWorldX = inLampTurn and math.min(self.hallWalkX, self.lampX - 10) or self.hallWalkX -- 1772
	local playerSx = toScreenX(playerWorldX) -- 1773
	local moving = not inLampTurn and self.hallMoving -- 1774
	local slot = moving and "soldier_run" or "soldier_idle" -- 1775
	local frame = moving and math.floor(self.hallWalkAnim) or 0 -- 1776
	local charH = math.floor(192 * math.max( -- 1777
		0.75, -- 1777
		math.min(1.25, h / 720) -- 1777
	) + 0.5) -- 1777
	local charW = math.floor(charH * 0.45 + 0.5) -- 1778
	uiArt:tryPlace( -- 1780
		"ink_frame_mask", -- 1780
		"fe06_zhoushu_shadow", -- 1780
		playerSx, -- 1780
		aisleFeetY + 2, -- 1780
		66, -- 1780
		10, -- 1780
		{ -- 1780
			color = Color(6, 8, 12, 255), -- 1781
			opacity = 0.56, -- 1782
			layer = 2 -- 1783
		} -- 1783
	) -- 1783
	local pose = {facing = inLampTurn and 1 or self.hallFacing, frame = frame, layer = 3} -- 1785
	local running = moving and uiArt:tryPlaceRun( -- 1790
		"soldier", -- 1790
		"fe06_museum_zhoushu", -- 1790
		playerSx, -- 1790
		aisleFeetY + 2, -- 1790
		charW, -- 1791
		charH, -- 1791
		self.hallWalkAnim / 4, -- 1791
		pose -- 1791
	) -- 1791
	if not running and not uiArt:tryPlace( -- 1791
		slot, -- 1792
		"fe06_museum_zhoushu", -- 1792
		playerSx, -- 1792
		aisleFeetY + 2, -- 1792
		charW, -- 1792
		charH, -- 1792
		pose -- 1792
	) then -- 1792
		uiDraw:drawRect( -- 1794
			Rect(playerSx - 20, aisleFeetY + 2, 40, charH * 0.84), -- 1794
			toColor(CUFF_PALETTE.indigoBase) -- 1794
		) -- 1794
		uiDraw:drawCircle( -- 1795
			Vec2(playerSx, aisleFeetY + charH * 0.92), -- 1795
			16, -- 1795
			Color(66, 73, 76, 255) -- 1795
		) -- 1795
	end -- 1795
	if not modalOpen and self.holstered and not inLampTurn and math.abs(self.hallWalkX - self.caseX) <= 130 then -- 1795
		local subA = clamp01(1 - math.abs(self.hallWalkX - self.caseX) / 145) * 0.84 -- 1800
		ctx.texts:put( -- 1801
			"xs", -- 1802
			"已收起随身器物", -- 1803
			caseSx, -- 1804
			floorY + 282, -- 1805
			toColor(PALETTE.textMid), -- 1806
			0.5, -- 1807
			0.5, -- 1808
			"Center", -- 1809
			0.9, -- 1810
			subA -- 1811
		) -- 1811
	end -- 1811
	if not modalOpen and self.childEchoVisualT > 0 then -- 1811
		local echoK = 1 - clamp01(self.childEchoVisualT / 2.1) -- 1817
		local ex = math.min( -- 1818
			w - 110, -- 1818
			toScreenX(self.caseX + 310) -- 1818
		) -- 1818
		local ey = floorY + 32 -- 1819
		local ea = math.floor(math.sin(echoK * math.pi) * 165 + 0.5) -- 1820
		drawCircleRing( -- 1821
			uiInkDraw, -- 1821
			ex, -- 1821
			ey, -- 1821
			14 + echoK * 46, -- 1821
			Color(0, 0, 0, 0), -- 1821
			1.1, -- 1821
			Color(224, 214, 194, ea), -- 1821
			28 -- 1821
		) -- 1821
		drawCircleRing( -- 1822
			uiInkDraw, -- 1822
			ex, -- 1822
			ey, -- 1822
			8 + echoK * 28, -- 1822
			Color(0, 0, 0, 0), -- 1822
			0.9, -- 1822
			Color( -- 1822
				224, -- 1822
				214, -- 1822
				194, -- 1822
				math.floor(ea * 0.7 + 0.5) -- 1822
			), -- 1822
			24 -- 1822
		) -- 1822
		ctx.texts:put( -- 1823
			"xs", -- 1824
			"（远方传来轻快的孩童脚步声）", -- 1825
			w * 0.5, -- 1826
			62, -- 1827
			toColor(PALETTE.textMid), -- 1828
			0.5, -- 1829
			0.5, -- 1830
			"Center", -- 1831
			1, -- 1832
			math.sin(echoK * math.pi) * 0.85 -- 1833
		) -- 1833
	end -- 1833
	if not inLampTurn then -- 1833
		local fadeIn = smoothstep(0, ____exports.MUSEUM_TIMINGS.hallIntroFadeIn, self.hallIntroElapsed) -- 1839
		local fadeOut = 1 - smoothstep(____exports.MUSEUM_TIMINGS.hallIntroFadeIn + ____exports.MUSEUM_TIMINGS.hallIntroHold, ____exports.MUSEUM_TIMINGS.hallIntroFadeIn + ____exports.MUSEUM_TIMINGS.hallIntroHold + ____exports.MUSEUM_TIMINGS.hallIntroFadeOut, self.hallIntroElapsed) -- 1840
		local introA = modalOpen and 0 or fadeIn * fadeOut -- 1845
		if introA > 0.08 then -- 1845
			local outlineCol = Color( -- 1847
				6, -- 1847
				7, -- 1847
				10, -- 1847
				math.floor(160 * introA + 0.5) -- 1847
			) -- 1847
			drawSilkVeil( -- 1848
				uiDraw, -- 1848
				uiArt, -- 1848
				"fe06_hall_intro_veil", -- 1848
				w * 0.5, -- 1848
				h - 104, -- 1848
				480, -- 1848
				74, -- 1848
				PALETTE.inkVoid, -- 1848
				0.78 * introA, -- 1848
				8 -- 1848
			) -- 1848
			drawHairline( -- 1849
				uiInkDraw, -- 1849
				uiArt, -- 1849
				"fe06_hall_intro_line", -- 1849
				w * 0.5, -- 1849
				h - 106, -- 1849
				260, -- 1849
				PALETTE.silkLine, -- 1849
				0.45 * introA, -- 1849
				false, -- 1849
				9 -- 1849
			) -- 1849
			ctx.texts:put( -- 1850
				"md", -- 1850
				____exports.MUSEUM_HALL_TITLE, -- 1850
				w * 0.5, -- 1850
				h - 88, -- 1850
				toColor(PALETTE.textBright), -- 1850
				0.5, -- 1850
				0.5, -- 1850
				"Center", -- 1850
				1.8, -- 1850
				introA, -- 1850
				0.12, -- 1850
				outlineCol -- 1850
			) -- 1850
			ctx.texts:put( -- 1851
				"xs", -- 1851
				____exports.MUSEUM_HALL_SUBTITLE, -- 1851
				w * 0.5, -- 1851
				h - 122, -- 1851
				toColor(PALETTE.amberCore), -- 1851
				0.5, -- 1851
				0.5, -- 1851
				"Center", -- 1851
				1.2, -- 1851
				introA * 0.88, -- 1851
				0.08, -- 1851
				outlineCol -- 1851
			) -- 1851
		end -- 1851
		if not modalOpen and ctx.view.assistHintsEnabled then -- 1851
			local safe = ctx.safeUi -- 1856
			local topY = h - 44 - (safe and safe.top or 0) -- 1857
			local leftX = 28 + (safe and safe.left or 0) -- 1858
			local seen = self:getInspectedCount() -- 1859
			local guideW = w >= 1000 and 336 or 168 -- 1860
			local guideStr = w >= 1000 and ((("已观展 " .. tostring(seen)) .. " / ") .. tostring(#MUSEUM_EXHIBITS)) .. "  ·  按 [E] 细看馆藏，末厅西窗转灯" or (("观展 " .. tostring(seen)) .. " / ") .. tostring(#MUSEUM_EXHIBITS) -- 1861
			drawSilkVeil( -- 1864
				uiDraw, -- 1864
				uiArt, -- 1864
				"fe06_top_guide_veil", -- 1864
				leftX + guideW * 0.5, -- 1864
				topY, -- 1864
				guideW + 18, -- 1864
				30, -- 1864
				PALETTE.inkVoid, -- 1864
				0.68, -- 1864
				8 -- 1864
			) -- 1864
			ctx.texts:put( -- 1865
				"xs", -- 1866
				getActiveTarget():adaptHintSentence(guideStr, ctx.input.inputMode, ctx.input.gamepadLayout), -- 1867
				leftX + 10, -- 1868
				topY, -- 1869
				toColor(PALETTE.textMid), -- 1870
				0, -- 1871
				0.5, -- 1872
				"Left", -- 1873
				0.5, -- 1874
				0.88, -- 1875
				0.08 -- 1876
			) -- 1876
			if not ctx.input:shouldShowTouchControls() then -- 1876
				local rx = w - 32 - (safe and safe.right or 0) -- 1880
				drawSilkVeil( -- 1881
					uiDraw, -- 1881
					uiArt, -- 1881
					"fe06_top_pause_veil", -- 1881
					rx - 94, -- 1881
					topY, -- 1881
					198, -- 1881
					32, -- 1881
					PALETTE.inkVoid, -- 1881
					0.68, -- 1881
					8 -- 1881
				) -- 1881
				ctx.texts:put( -- 1882
					"xs", -- 1883
					getActiveTarget():adaptHintSentence("博物馆西厅 · [Esc] 暂歇", ctx.input.inputMode, ctx.input.gamepadLayout), -- 1884
					rx - 6, -- 1885
					topY, -- 1886
					toColor(PALETTE.textMid), -- 1887
					1, -- 1888
					0.5, -- 1889
					"Right", -- 1890
					0.6, -- 1891
					0.88, -- 1892
					0.08 -- 1893
				) -- 1893
			end -- 1893
		end -- 1893
		if not modalOpen and ctx.view.assistHintsEnabled then -- 1893
			if self.nearLamp then -- 1893
				local pillX = clamp(lampSx, 110, w - 110) -- 1901
				local pillY = floorY + 214 -- 1902
				drawSilkVeil( -- 1903
					uiDraw, -- 1903
					uiArt, -- 1903
					"fe06_lamp_hint_veil", -- 1903
					pillX, -- 1903
					pillY, -- 1903
					168, -- 1903
					30, -- 1903
					PALETTE.panelBg, -- 1903
					0.88, -- 1903
					8 -- 1903
				) -- 1903
				uiInkDraw:drawRect( -- 1904
					Rect(pillX - 82, pillY - 14, 164, 28), -- 1904
					Color(0, 0, 0, 0), -- 1904
					1, -- 1904
					toColor(PALETTE.amber, 195) -- 1904
				) -- 1904
				ctx.texts:put( -- 1905
					"xs", -- 1906
					getActiveTarget():adaptHintSentence("[E] 转动西窗灯", ctx.input.inputMode, ctx.input.gamepadLayout), -- 1907
					pillX, -- 1908
					pillY, -- 1909
					toColor(PALETTE.amberCore), -- 1910
					0.5, -- 1911
					0.5, -- 1912
					"Center", -- 1913
					0.6, -- 1914
					0.96 -- 1915
				) -- 1915
			elseif self.nearExhibitIdx >= 0 then -- 1915
				local nearEx = MUSEUM_EXHIBITS[self.nearExhibitIdx + 1] -- 1918
				local exSx = clamp( -- 1919
					toScreenX(nearEx.worldX), -- 1919
					116, -- 1919
					w - 116 -- 1919
				) -- 1919
				local pillY = floorY + 228 -- 1920
				local label = getActiveTarget():adaptHintSentence("[E] 观展 · " .. nearEx.shortName, ctx.input.inputMode, ctx.input.gamepadLayout) -- 1921
				drawSilkVeil( -- 1922
					uiDraw, -- 1922
					uiArt, -- 1922
					"fe06_exhibit_hint_veil", -- 1922
					exSx, -- 1922
					pillY, -- 1922
					198, -- 1922
					30, -- 1922
					PALETTE.panelBg, -- 1922
					0.86, -- 1922
					8 -- 1922
				) -- 1922
				uiInkDraw:drawRect( -- 1923
					Rect(exSx - 96, pillY - 14, 192, 28), -- 1923
					Color(0, 0, 0, 0), -- 1923
					0.9, -- 1923
					toColor(PALETTE.silkLine, 165) -- 1923
				) -- 1923
				ctx.texts:put( -- 1924
					"xs", -- 1925
					label, -- 1926
					exSx, -- 1927
					pillY, -- 1928
					toColor(PALETTE.textBright), -- 1929
					0.5, -- 1930
					0.5, -- 1931
					"Center", -- 1932
					0.6, -- 1933
					0.95 -- 1934
				) -- 1934
			end -- 1934
		end -- 1934
		if modalOpen then -- 1934
			local inp = ctx.input -- 1941
			local useUiPtr = inp.uiInside or inp.uiPressed or inp.uiHeld -- 1942
			local ____useUiPtr_18 -- 1943
			if useUiPtr then -- 1943
				____useUiPtr_18 = inp.uiInside -- 1943
			else -- 1943
				____useUiPtr_18 = inp.inside -- 1943
			end -- 1943
			local ptrInside = ____useUiPtr_18 -- 1943
			local ptrUi = ptrInside and Vec2((useUiPtr and inp.uiX or inp.mx) / ctx.uiScale, (useUiPtr and inp.uiY or inp.my) / ctx.uiScale) or nil -- 1944
			self.modalHitRects = renderMuseumExhibitModal( -- 1947
				uiDraw, -- 1948
				uiInkDraw, -- 1949
				uiArt, -- 1950
				uiGlow, -- 1951
				ctx.texts, -- 1952
				self.activeExhibitIdx, -- 1953
				ctx.view.archive, -- 1954
				self.inspectedExhibits, -- 1955
				w, -- 1956
				h, -- 1957
				ctx.input.inputMode, -- 1958
				ctx.input.gamepadLayout, -- 1959
				ptrUi, -- 1960
				ptrInside -- 1961
			) -- 1961
		else -- 1961
			self.modalHitRects = nil -- 1964
		end -- 1964
	end -- 1964
	if inLampTurn and self.lampElapsed >= ____exports.MUSEUM_TIMINGS.lampLineAt then -- 1964
		local lineA = smoothstep(____exports.MUSEUM_TIMINGS.lampLineAt, ____exports.MUSEUM_TIMINGS.lampLineAt + 0.45, self.lampElapsed) * (1 - smoothstep(____exports.MUSEUM_TIMINGS.lampTurnDuration - 0.35, ____exports.MUSEUM_TIMINGS.lampTurnDuration, self.lampElapsed)) -- 1970
		if lineA > 0.02 then -- 1970
			drawSilkVeil( -- 1973
				uiDraw, -- 1973
				uiArt, -- 1973
				"fe06_dawn_line_veil", -- 1973
				w * 0.5, -- 1973
				86, -- 1973
				440, -- 1973
				50, -- 1973
				PALETTE.inkVoid, -- 1973
				0.84 * lineA, -- 1973
				1 -- 1973
			) -- 1973
			ctx.texts:put( -- 1974
				"md", -- 1975
				____exports.MUSEUM_LINE_DAWN, -- 1975
				w * 0.5, -- 1977
				86, -- 1978
				toColor(PALETTE.amberCore), -- 1979
				0.5, -- 1980
				0.5, -- 1981
				"Center", -- 1982
				1.6, -- 1983
				lineA -- 1984
			) -- 1984
		end -- 1984
	end -- 1984
	if self.knock1VisualT > 0 then -- 1984
		local k1 = 1 - clamp01(self.knock1VisualT / 0.85) -- 1990
		local k1A = math.floor((1 - k1) * 205 + 0.5) -- 1991
		drawCircleRing( -- 1992
			uiInkDraw, -- 1992
			winSx, -- 1992
			floorY + 148, -- 1992
			12 + k1 * 64, -- 1992
			Color(0, 0, 0, 0), -- 1992
			1.6, -- 1992
			Color(242, 232, 206, k1A), -- 1992
			28 -- 1992
		) -- 1992
		drawCircleRing( -- 1993
			uiInkDraw, -- 1993
			winSx, -- 1993
			floorY + 148, -- 1993
			6 + k1 * 34, -- 1993
			Color(0, 0, 0, 0), -- 1993
			1.1, -- 1993
			Color( -- 1993
				242, -- 1993
				232, -- 1993
				206, -- 1993
				math.floor(k1A * 0.72 + 0.5) -- 1993
			), -- 1993
			24 -- 1993
		) -- 1993
	end -- 1993
	self:drawLetterbox( -- 1996
		uiInkDraw, -- 1996
		w, -- 1996
		h, -- 1996
		38, -- 1996
		0.9 -- 1996
	) -- 1996
end -- 1618
function WellMuseumPlugin.prototype.renderE02ReturnCabinet(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, w, h) -- 2002
	local t = self.returnElapsed -- 2011
	local fadeOut = 1 - smoothstep(____exports.MUSEUM_TIMINGS.returnFadeOutAt, ____exports.MUSEUM_TIMINGS.returnCabinetDuration, t) -- 2012
	uiDraw:drawRect( -- 2015
		Rect(0, 0, w, h), -- 2015
		Color( -- 2015
			7, -- 2015
			9, -- 2015
			13, -- 2015
			math.floor(252 * fadeOut + 0.5) -- 2015
		) -- 2015
	) -- 2015
	if t < ____exports.MUSEUM_TIMINGS.returnKnock2At then -- 2015
		self:drawLetterbox( -- 2018
			uiInkDraw, -- 2018
			w, -- 2018
			h, -- 2018
			42, -- 2018
			0.95 * fadeOut -- 2018
		) -- 2018
		return -- 2019
	end -- 2019
	local revealK = smoothstep(____exports.MUSEUM_TIMINGS.returnKnock2At, ____exports.MUSEUM_TIMINGS.returnKnock2At + 0.34, t) * fadeOut -- 2023
	local barH = 42 -- 2024
	local by = barH -- 2025
	local boxH = math.max(120, h - barH * 2) -- 2026
	fillVGradRect( -- 2028
		uiDraw, -- 2029
		0, -- 2030
		by, -- 2031
		w, -- 2032
		boxH, -- 2033
		Color( -- 2034
			12, -- 2034
			11, -- 2034
			16, -- 2034
			math.floor(248 * revealK + 0.5) -- 2034
		), -- 2034
		Color( -- 2035
			22, -- 2035
			22, -- 2035
			28, -- 2035
			math.floor(248 * revealK + 0.5) -- 2035
		) -- 2035
	) -- 2035
	local cabEdgeX = w * 0.58 -- 2037
	uiArt:tryPlacePath( -- 2038
		"assets/art/tex_diorama_ming.clip|ming_timber", -- 2039
		"fe06_return_cab_wood", -- 2040
		cabEdgeX + (w - cabEdgeX) * 0.5, -- 2041
		by + boxH * 0.5, -- 2042
		math.max(12, w - cabEdgeX), -- 2043
		boxH, -- 2044
		{ -- 2045
			color = Color(110, 90, 74, 255), -- 2046
			opacity = 0.94 * revealK, -- 2047
			smooth = true, -- 2048
			layer = 1 -- 2049
		} -- 2049
	) -- 2049
	uiArt:tryPlacePath( -- 2052
		"assets/art/cutscene_well_museum.clip|prologue_cabinet_doors", -- 2053
		"fe06_return_cab_door", -- 2054
		cabEdgeX + 110, -- 2055
		by + boxH * 0.5, -- 2056
		340, -- 2057
		boxH * 0.92, -- 2058
		{ -- 2059
			anchorX = 0.5, -- 2060
			anchorY = 0.5, -- 2061
			color = Color(138, 120, 102, 255), -- 2062
			opacity = 0.85 * revealK, -- 2063
			smooth = true, -- 2064
			layer = 2 -- 2065
		} -- 2065
	) -- 2065
	uiDraw:drawSegment( -- 2068
		Vec2(cabEdgeX, by), -- 2068
		Vec2(cabEdgeX, by + boxH), -- 2068
		2.4, -- 2068
		Color( -- 2068
			128, -- 2068
			102, -- 2068
			76, -- 2068
			math.floor(210 * revealK + 0.5) -- 2068
		) -- 2068
	) -- 2068
	fillHGradRect( -- 2069
		uiGlow, -- 2070
		cabEdgeX - 68, -- 2071
		by + 24, -- 2072
		68, -- 2073
		boxH - 48, -- 2074
		Color(168, 188, 210, 0), -- 2075
		Color( -- 2076
			186, -- 2076
			206, -- 2076
			226, -- 2076
			math.floor(48 * revealK + 0.5) -- 2076
		) -- 2076
	) -- 2076
	if self.knock2VisualT > 0 then -- 2076
		local k2 = 1 - clamp01(self.knock2VisualT / 0.9) -- 2081
		local k2A = math.floor((1 - k2) * 185 * fadeOut + 0.5) -- 2082
		fillRadialGlow( -- 2083
			uiGlow, -- 2083
			cabEdgeX + 6, -- 2083
			by + boxH * 0.5, -- 2083
			26 + k2 * 52, -- 2083
			26 + k2 * 52, -- 2083
			Color( -- 2083
				238, -- 2083
				224, -- 2083
				194, -- 2083
				math.floor(k2A * 0.42 + 0.5) -- 2083
			), -- 2083
			Color(238, 224, 194, 0), -- 2083
			16 -- 2083
		) -- 2083
		drawCircleRing( -- 2084
			uiInkDraw, -- 2084
			cabEdgeX + 8, -- 2084
			by + boxH * 0.5, -- 2084
			12 + k2 * 54, -- 2084
			Color(0, 0, 0, 0), -- 2084
			1.3, -- 2084
			Color(232, 220, 196, k2A), -- 2084
			28 -- 2084
		) -- 2084
	end -- 2084
	local extendK = smoothstep(____exports.MUSEUM_TIMINGS.returnKnock2At + 0.08, ____exports.MUSEUM_TIMINGS.returnKnock2At + 1.05, t) -- 2088
	local wristX = w * 0.14 + extendK * (cabEdgeX - w * 0.24) -- 2089
	local wristY = by + boxH * 0.5 -- 2090
	drawPatchedCuff(uiInkDraw, uiGlow, { -- 2091
		wristX = wristX, -- 2092
		wristY = wristY, -- 2093
		angleRad = -0.04 * (1 - extendK), -- 2094
		scale = 1.18, -- 2095
		pose = "reach", -- 2096
		opacity = revealK, -- 2097
		stitchHighlight = 0.48 + 0.22 * extendK, -- 2098
		cuffPullBack = 0.06, -- 2099
		warmth = 0.16, -- 2100
		uiArt = uiArt, -- 2101
		instanceKey = "fe06_return_zhou_cuff", -- 2102
		layer = 4 -- 2103
	}) -- 2103
	local tipA = smoothstep(____exports.MUSEUM_TIMINGS.returnKnock2At + 0.45, ____exports.MUSEUM_TIMINGS.returnKnock2At + 0.95, t) * fadeOut -- 2106
	if tipA > 0.03 then -- 2106
		drawSilkVeil( -- 2108
			uiDraw, -- 2108
			uiArt, -- 2108
			"fe06_return_veil", -- 2108
			w * 0.5, -- 2108
			barH + 34, -- 2108
			320, -- 2108
			32, -- 2108
			PALETTE.inkVoid, -- 2108
			0.72 * tipA, -- 2108
			6 -- 2108
		) -- 2108
		ctx.texts:put( -- 2109
			"xs", -- 2110
			"两声轻敲落回柜板 · 寻回小满", -- 2111
			w * 0.5, -- 2112
			barH + 34, -- 2113
			toColor(PALETTE.textMid), -- 2114
			0.5, -- 2115
			0.5, -- 2116
			"Center", -- 2117
			1.2, -- 2118
			tipA * 0.9 -- 2119
		) -- 2119
	end -- 2119
	self:drawLetterbox( -- 2123
		uiInkDraw, -- 2123
		w, -- 2123
		h, -- 2123
		barH, -- 2123
		0.95 * fadeOut -- 2123
	) -- 2123
end -- 2002
function WellMuseumPlugin.prototype.drawLetterbox(self, draw, w, h, barH, opacity) -- 2126
	local a = math.floor(244 * clamp01(opacity) + 0.5) -- 2127
	if a <= 2 then -- 2127
		return -- 2129
	end -- 2129
	draw:drawRect( -- 2131
		Rect(0, 0, w, barH), -- 2131
		Color(6, 8, 12, a) -- 2131
	) -- 2131
	draw:drawRect( -- 2132
		Rect(0, h - barH, w, barH), -- 2132
		Color(6, 8, 12, a) -- 2132
	) -- 2132
end -- 2126
function ____exports.createWellMuseumPlugin(contract) -- 2136
	return __TS__New(____exports.WellMuseumPlugin, contract) -- 2137
end -- 2136
return ____exports -- 2136