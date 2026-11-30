-- [ts]: well_museum.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 29
local Color = ____Dora.Color -- 29
local Rect = ____Dora.Rect -- 29
local Vec2 = ____Dora.Vec2 -- 29
local ____rooms = require("Script.watch.rooms") -- 31
local PROLOGUE_FEATURES = ____rooms.PROLOGUE_FEATURES -- 31
local ____cuff_shots = require("Script.watch.fe.cutscenes.cuff_shots") -- 39
local CUFF_PALETTE = ____cuff_shots.CUFF_PALETTE -- 40
local drawPatchedCuff = ____cuff_shots.drawPatchedCuff -- 41
local ____target = require("Script.watch.target") -- 44
local getActiveTarget = ____target.getActiveTarget -- 44
local ____theme = require("Script.watch.fe.theme") -- 45
local PALETTE = ____theme.PALETTE -- 46
local drawHairline = ____theme.drawHairline -- 47
local drawInteractionDiamond = ____theme.drawInteractionDiamond -- 48
local drawSilkVeil = ____theme.drawSilkVeil -- 49
local fillGradQuad = ____theme.fillGradQuad -- 50
local fillHGradRect = ____theme.fillHGradRect -- 51
local fillRadialGlow = ____theme.fillRadialGlow -- 52
local fillVGradRect = ____theme.fillVGradRect -- 53
local toColor = ____theme.toColor -- 55
____exports.WELL_WORLD_X = PROLOGUE_FEATURES.well.x -- 58
____exports.WELL_INTERACT_REACH = 46 -- 59
____exports.MATCH_CUT_ANCHOR_NX = 0.5 -- 60
____exports.MATCH_CUT_ANCHOR_NY = 0.54 -- 61
____exports.MUSEUM_HALL_WIDTH = 1360 -- 62
____exports.MUSEUM_ENTRY_X = 180 -- 63
____exports.MUSEUM_CASE_X = 600 -- 64
____exports.MUSEUM_LAMP_X = 1140 -- 65
____exports.MUSEUM_WALK_SPEED = 156 -- 66
____exports.MUSEUM_LINE_DAWN = "「小满，外头天亮了。」" -- 67
____exports.MUSEUM_HALL_TITLE = "现代 · 宁村海防抗战纪念展厅" -- 68
____exports.MUSEUM_HALL_SUBTITLE = "山河安然，守望未绝" -- 69
____exports.MUSEUM_TIMINGS = { -- 71
	wellReflectDuration = 3.2, -- 72
	wellPickupAt = 1.1, -- 73
	wellMatchCutStart = 1.9, -- 74
	hallIntroFadeIn = 0.55, -- 75
	hallIntroHold = 3.4, -- 76
	hallIntroFadeOut = 0.85, -- 77
	childEchoDelay = 0.52, -- 78
	lampTurnDuration = 3.8, -- 79
	lampReflectStart = 0.65, -- 80
	lampLineAt = 1.45, -- 81
	lampKnock1At = 3.15, -- 82
	returnCabinetDuration = 2.6, -- 83
	returnKnock2At = 0.42, -- 84
	returnFadeOutAt = 2.2 -- 85
} -- 85
local MUSEUM_AUDIO_ROOT = "assets/audio/museum/" -- 88
____exports.MUSEUM_AUDIO = { -- 89
	wellDripLoop = MUSEUM_AUDIO_ROOT .. "well_drip_loop.wav", -- 90
	artifactPickup = MUSEUM_AUDIO_ROOT .. "artifact_pickup.wav", -- 91
	matchCutTransition = MUSEUM_AUDIO_ROOT .. "match_cut_transition.wav", -- 92
	hallAmbienceLoop = MUSEUM_AUDIO_ROOT .. "hall_ambience_loop.wav", -- 93
	hallFootstep = MUSEUM_AUDIO_ROOT .. "hall_footstep.wav", -- 94
	weaponHolster = MUSEUM_AUDIO_ROOT .. "weapon_holster.wav", -- 95
	childStepsEcho = MUSEUM_AUDIO_ROOT .. "child_steps_echo.wav", -- 96
	lampTurn = MUSEUM_AUDIO_ROOT .. "lamp_turn.wav", -- 97
	knockHallFirst = MUSEUM_AUDIO_ROOT .. "knock_hall_first.wav", -- 98
	knockCabinetSecond = MUSEUM_AUDIO_ROOT .. "knock_cabinet_second.wav", -- 99
	lineDawn = MUSEUM_AUDIO_ROOT .. "line_dawn.wav" -- 100
} -- 100
local LOOP_WELL_DRIP = "fe06_well_drip" -- 103
local LOOP_HALL_AMBIENCE = "fe06_hall_ambience" -- 104
local function clamp(v, lo, hi) -- 160
	return math.max( -- 161
		lo, -- 161
		math.min(hi, v) -- 161
	) -- 161
end -- 160
local function clamp01(v) -- 164
	return clamp(v, 0, 1) -- 165
end -- 164
local function smoothstep(edge0, edge1, x) -- 168
	if edge1 <= edge0 then -- 168
		return x >= edge1 and 1 or 0 -- 170
	end -- 170
	local t = clamp01((x - edge0) / (edge1 - edge0)) -- 172
	return t * t * (3 - 2 * t) -- 173
end -- 168
local function drawEllipseRing(draw, cx, cy, rx, ry, fillCol, borderWidth, borderCol, segments) -- 176
	if segments == nil then -- 176
		segments = 28 -- 185
	end -- 185
	if rx <= 0.5 or ry <= 0.5 then -- 185
		return -- 188
	end -- 188
	local pts = {} -- 190
	local step = math.pi * 2 / segments -- 191
	local i = 0 -- 192
	do -- 192
		i = 0 -- 193
		while i < segments do -- 193
			local a = i * step -- 194
			pts[#pts + 1] = Vec2( -- 195
				cx + math.cos(a) * rx, -- 195
				cy + math.sin(a) * ry -- 195
			) -- 195
			i = i + 1 -- 193
		end -- 193
	end -- 193
	draw:drawPolygon(pts, fillCol, borderWidth, borderCol) -- 197
end -- 176
local function drawCircleRing(draw, cx, cy, r, fillCol, borderWidth, borderCol, segments) -- 200
	if segments == nil then -- 200
		segments = 28 -- 208
	end -- 208
	drawEllipseRing( -- 210
		draw, -- 210
		cx, -- 210
		cy, -- 210
		r, -- 210
		r, -- 210
		fillCol, -- 210
		borderWidth, -- 210
		borderCol, -- 210
		segments -- 210
	) -- 210
end -- 200
local function asRecord(v) -- 213
	if v ~= nil and type(v) == "table" then -- 213
		return v -- 215
	end -- 215
	return nil -- 217
end -- 213
local function readNum(rec, key) -- 220
	if rec == nil then -- 220
		return nil -- 222
	end -- 222
	local val = rec[key] -- 224
	return type(val) == "number" and val or nil -- 225
end -- 220
local function readBool(rec, key) -- 228
	if rec == nil then -- 228
		return nil -- 230
	end -- 230
	local val = rec[key] -- 232
	local ____temp_0 -- 233
	if type(val) == "boolean" then -- 233
		____temp_0 = val -- 233
	else -- 233
		____temp_0 = nil -- 233
	end -- 233
	return ____temp_0 -- 233
end -- 228
local function resolveRuntimeContract(injected) -- 236
	if injected ~= nil then -- 236
		return injected -- 238
	end -- 238
	local g = _G -- 240
	local ____temp_1 -- 241
	if g.package ~= nil then -- 241
		____temp_1 = g.package.loaded -- 241
	else -- 241
		____temp_1 = nil -- 241
	end -- 241
	local loaded = ____temp_1 -- 241
	if loaded == nil then -- 241
		return nil -- 243
	end -- 243
	local rawFe = loaded["watch.fe"] -- 245
	if rawFe ~= nil and type(rawFe) == "table" then -- 245
		local c = rawFe.contract -- 247
		if c ~= nil and type(c) == "table" then -- 247
			return c -- 249
		end -- 249
	end -- 249
	return nil -- 252
end -- 236
local function isPrologueIntroBlocking() -- 255
	local g = _G -- 256
	local ____temp_2 -- 257
	if g.package ~= nil then -- 257
		____temp_2 = g.package.loaded -- 257
	else -- 257
		____temp_2 = nil -- 257
	end -- 257
	local loaded = ____temp_2 -- 257
	if loaded == nil then -- 257
		return false -- 259
	end -- 259
	local rawFe = loaded["watch.fe"] -- 261
	if rawFe == nil or type(rawFe) ~= "table" then -- 261
		return false -- 263
	end -- 263
	local prologue = rawFe.prologue -- 265
	if prologue == nil or type(prologue) ~= "table" then -- 265
		return false -- 267
	end -- 267
	local fn = prologue.getSnapshot -- 269
	if type(fn) ~= "function" then -- 269
		return false -- 271
	end -- 271
	local snap = asRecord(fn(prologue)) -- 273
	if readBool(snap, "blocksPlayerControl") == true then -- 273
		return true -- 275
	end -- 275
	local stage = snap ~= nil and type(snap.stage) == "string" and snap.stage or "idle" -- 278
	return stage == "p02_escape" or stage == "p02_hidden" -- 279
end -- 255
local function isActiveMuseumPhase(phase) -- 282
	return phase == "well_reflect" or phase == "hall_walk" or phase == "lamp_turn" or phase == "return_cabinet" -- 283
end -- 282
____exports.WellMuseumPlugin = __TS__Class() -- 289
local WellMuseumPlugin = ____exports.WellMuseumPlugin -- 289
WellMuseumPlugin.name = "WellMuseumPlugin" -- 289
function WellMuseumPlugin.prototype.____constructor(self, contract) -- 355
	self.id = "fe-06-well-museum" -- 290
	self.animTime = 0 -- 293
	self.prevPhase = "locked" -- 294
	self.roomSessionId = 0 -- 295
	self.rehearsal = false -- 296
	self.gateOpen = false -- 299
	self.gateBlockedReason = "locked" -- 300
	self.wellWorldX = ____exports.WELL_WORLD_X -- 301
	self.caseX = ____exports.MUSEUM_CASE_X -- 302
	self.lampX = ____exports.MUSEUM_LAMP_X -- 303
	self.nearWell = false -- 304
	self.revisitCalmTimer = 0 -- 305
	self.revisitCalmCount = 0 -- 306
	self.reflectElapsed = 0 -- 309
	self.wellAnchorX = 640 -- 310
	self.wellAnchorY = 388.8 -- 311
	self.glassAnchorX = 640 -- 312
	self.glassAnchorY = 388.8 -- 313
	self.enterHallSubmitted = false -- 314
	self.hallWalkX = ____exports.MUSEUM_ENTRY_X -- 317
	self.hallCamX = ____exports.MUSEUM_ENTRY_X -- 318
	self.hallFacing = 1 -- 319
	self.hallWalkAnim = 0 -- 320
	self.hallMoving = false -- 321
	self.hallFootstepTimer = 0 -- 322
	self.hallIntroElapsed = 0 -- 323
	self.holstered = false -- 324
	self.childEchoCountdown = -1 -- 325
	self.childEchoPlayed = false -- 326
	self.childEchoVisualT = 0 -- 327
	self.nearLamp = false -- 328
	self.lampElapsed = 0 -- 330
	self.lineDawnShown = false -- 331
	self.knock1Played = false -- 332
	self.knock1VisualT = 0 -- 333
	self.beginReturnSubmitted = false -- 334
	self.returnElapsed = 0 -- 337
	self.knock2Played = false -- 338
	self.knock2VisualT = 0 -- 339
	self.returnCompleteSubmitted = false -- 340
	self.artifactGrantCount = 0 -- 343
	self.resumeRestoreCount = 0 -- 345
	self.lastResumePhase = "locked" -- 346
	self.lastResumeWalkX = ____exports.MUSEUM_ENTRY_X -- 347
	self.lastVisualMode = "pixel" -- 348
	self.lastPaused = false -- 349
	self.wellDripPlaying = false -- 350
	self.hallAmbiencePlaying = false -- 351
	self.liveReflectDoneInMuseumRoom = false -- 352
	self.injectedContract = contract -- 356
end -- 355
function WellMuseumPlugin.prototype.syncRuntimeHook(self) -- 359
	local g = _G -- 360
	local ____temp_3 -- 361
	if g.package ~= nil then -- 361
		____temp_3 = g.package.loaded -- 361
	else -- 361
		____temp_3 = nil -- 361
	end -- 361
	local loaded = ____temp_3 -- 361
	if loaded == nil then -- 361
		return -- 363
	end -- 363
	local rawFe = loaded["watch.fe"] -- 365
	if rawFe ~= nil and type(rawFe) == "table" then -- 365
		local watchFe = rawFe -- 367
		if watchFe.wellMuseum ~= self then -- 367
			watchFe.wellMuseum = self -- 369
		end -- 369
	end -- 369
end -- 359
function WellMuseumPlugin.prototype.queueSimulatedInput(self, sim) -- 375
	self.simInput = {moveX = sim.moveX, interact = sim.interact} -- 376
end -- 375
function WellMuseumPlugin.prototype.exportResumeState(self) -- 383
	return { -- 384
		phase = self.prevPhase, -- 385
		hallWalkX = self.hallWalkX, -- 386
		hallCamX = self.hallCamX, -- 387
		hallFacing = self.hallFacing, -- 388
		holstered = self.holstered, -- 389
		childEchoPlayed = self.childEchoPlayed, -- 390
		reflectElapsed = self.reflectElapsed, -- 391
		lampElapsed = self.lampElapsed, -- 392
		returnElapsed = self.returnElapsed, -- 393
		artifactGrantCount = self.artifactGrantCount -- 394
	} -- 394
end -- 383
function WellMuseumPlugin.prototype.restoreResumeState(self, snap) -- 399
	if snap.phase ~= nil then -- 399
		self.prevPhase = snap.phase -- 401
		self.lastResumePhase = snap.phase -- 402
	end -- 402
	if snap.hallWalkX ~= nil then -- 402
		self.hallWalkX = clamp(snap.hallWalkX, 90, ____exports.MUSEUM_HALL_WIDTH - 90) -- 405
		self.lastResumeWalkX = self.hallWalkX -- 406
	end -- 406
	if snap.hallCamX ~= nil then -- 406
		self.hallCamX = snap.hallCamX -- 409
	else -- 409
		self.hallCamX = self.hallWalkX -- 411
	end -- 411
	if snap.hallFacing ~= nil then -- 411
		self.hallFacing = snap.hallFacing >= 0 and 1 or -1 -- 414
	end -- 414
	if snap.holstered ~= nil then -- 414
		self.holstered = snap.holstered -- 417
	end -- 417
	if snap.childEchoPlayed ~= nil then -- 417
		self.childEchoPlayed = snap.childEchoPlayed -- 420
	end -- 420
	if snap.reflectElapsed ~= nil then -- 420
		self.reflectElapsed = math.max(0, snap.reflectElapsed) -- 423
	end -- 423
	if snap.lampElapsed ~= nil then -- 423
		self.lampElapsed = math.max(0, snap.lampElapsed) -- 426
	end -- 426
	if snap.returnElapsed ~= nil then -- 426
		self.returnElapsed = math.max(0, snap.returnElapsed) -- 429
	end -- 429
	if snap.artifactGrantCount ~= nil then -- 429
		self.artifactGrantCount = math.max(0, snap.artifactGrantCount) -- 432
	end -- 432
	self.savedResume = self:exportResumeState() -- 434
	self.resumeRestoreCount = self.resumeRestoreCount + 1 -- 435
end -- 399
function WellMuseumPlugin.prototype.resetSessionCounters(self) -- 439
	self.artifactGrantCount = 0 -- 440
	self.revisitCalmCount = 0 -- 441
	self.revisitCalmTimer = 0 -- 442
	self.savedResume = nil -- 443
	self.resumeRestoreCount = 0 -- 444
	self.lastResumePhase = "locked" -- 445
	self.lastResumeWalkX = ____exports.MUSEUM_ENTRY_X -- 446
end -- 439
function WellMuseumPlugin.prototype.setHallWalkPosition(self, x, holstered) -- 450
	self.hallWalkX = clamp(x, 90, ____exports.MUSEUM_HALL_WIDTH - 90) -- 451
	self.hallCamX = self.hallWalkX -- 452
	if holstered ~= nil then -- 452
		self.holstered = holstered -- 454
	elseif self.hallWalkX >= self.caseX - 85 then -- 454
		self.holstered = true -- 456
	end -- 456
	self.savedResume = self:exportResumeState() -- 458
end -- 450
function WellMuseumPlugin.prototype.seekStageTime(self, stage, seconds) -- 462
	local s = math.max(0, seconds) -- 463
	if stage == "well_reflect" then -- 463
		self.reflectElapsed = math.min(____exports.MUSEUM_TIMINGS.wellReflectDuration, s) -- 465
	elseif stage == "lamp_turn" then -- 465
		self.lampElapsed = math.min(____exports.MUSEUM_TIMINGS.lampTurnDuration, s) -- 467
		self.lineDawnShown = self.lampElapsed >= ____exports.MUSEUM_TIMINGS.lampLineAt -- 468
	elseif stage == "return_cabinet" then -- 468
		self.returnElapsed = math.min(____exports.MUSEUM_TIMINGS.returnCabinetDuration, s) -- 470
	end -- 470
end -- 462
function WellMuseumPlugin.prototype.getDebugState(self) -- 474
	local reflectProg = clamp01(self.reflectElapsed / ____exports.MUSEUM_TIMINGS.wellReflectDuration) -- 475
	local matchStart = ____exports.MUSEUM_TIMINGS.wellMatchCutStart -- 476
	local matchSpan = math.max(0.01, ____exports.MUSEUM_TIMINGS.wellReflectDuration - matchStart) -- 477
	local matchProg = self.reflectElapsed <= matchStart and 0 or clamp01((self.reflectElapsed - matchStart) / matchSpan) -- 478
	local lampTurnProg = clamp01(self.lampElapsed / 1.15) -- 481
	local cuffStart = ____exports.MUSEUM_TIMINGS.returnKnock2At -- 482
	local cuffSpan = math.max(0.01, ____exports.MUSEUM_TIMINGS.returnFadeOutAt - cuffStart) -- 483
	local cuffProg = self.returnElapsed <= cuffStart and 0 or clamp01((self.returnElapsed - cuffStart) / cuffSpan) -- 484
	local dx = self.glassAnchorX - self.wellAnchorX -- 487
	local dy = self.glassAnchorY - self.wellAnchorY -- 488
	return { -- 489
		gateOpen = self.gateOpen, -- 490
		gateBlockedReason = self.gateBlockedReason, -- 491
		wellWorldX = self.wellWorldX, -- 492
		nearWell = self.nearWell, -- 493
		museumPhase = self.prevPhase, -- 494
		visualMode = self.lastVisualMode, -- 495
		reflectElapsed = self.reflectElapsed, -- 496
		reflectProgress = reflectProg, -- 497
		matchCutProgress = matchProg, -- 498
		wellAnchorX = self.wellAnchorX, -- 499
		wellAnchorY = self.wellAnchorY, -- 500
		glassAnchorX = self.glassAnchorX, -- 501
		glassAnchorY = self.glassAnchorY, -- 502
		matchCutAnchorDeltaPx = math.sqrt(dx * dx + dy * dy), -- 503
		hallWalkX = self.hallWalkX, -- 504
		hallCamX = self.hallCamX, -- 505
		holstered = self.holstered, -- 506
		childEchoPlayed = self.childEchoPlayed, -- 507
		nearLamp = self.nearLamp, -- 508
		lampElapsed = self.lampElapsed, -- 509
		lampTurnProgress = lampTurnProg, -- 510
		lineDawnShown = self.lineDawnShown, -- 511
		knock1Played = self.knock1Played, -- 512
		knock2Played = self.knock2Played, -- 513
		returnElapsed = self.returnElapsed, -- 514
		cuffReusedFromSharedPalette = true, -- 515
		cuffProgress = cuffProg, -- 516
		artifactGrantCount = self.artifactGrantCount, -- 517
		revisitCalmCount = self.revisitCalmCount, -- 518
		resumeRestoreCount = self.resumeRestoreCount, -- 519
		lastResumePhase = self.lastResumePhase, -- 520
		lastResumeWalkX = self.lastResumeWalkX, -- 521
		pausedFrozen = self.lastPaused -- 522
	} -- 522
end -- 474
function WellMuseumPlugin.prototype.onBindPlay(self, p, view) -- 526
	self:syncRuntimeHook() -- 527
	if view.isRehearsal ~= self.rehearsal then -- 527
		self.savedResume = nil -- 529
	end -- 529
	self.rehearsal = view.isRehearsal -- 531
	local ____view_isRehearsal_6 -- 532
	if view.isRehearsal then -- 532
		____view_isRehearsal_6 = nil -- 532
	else -- 532
		local ____opt_4 = p.room.story -- 532
		____view_isRehearsal_6 = ____opt_4 and ____opt_4.museum -- 532
	end -- 532
	local museum = ____view_isRehearsal_6 -- 532
	self.caseX = museum == nil and ____exports.MUSEUM_CASE_X or museum.cabinetX - p.ox -- 533
	self.lampX = museum == nil and ____exports.MUSEUM_LAMP_X or museum.lampX - p.ox -- 534
	self.animTime = 0 -- 535
	self.revisitCalmTimer = 0 -- 536
	self.childEchoVisualT = 0 -- 537
	self.knock1VisualT = 0 -- 538
	self.knock2VisualT = 0 -- 539
	self.wellDripPlaying = false -- 540
	self.hallAmbiencePlaying = false -- 541
	self.enterHallSubmitted = false -- 542
	self.beginReturnSubmitted = false -- 543
	self.returnCompleteSubmitted = false -- 544
	self.liveReflectDoneInMuseumRoom = false -- 545
	self.simInput = nil -- 546
	local phase = view.archive.museumPhase -- 548
	self.prevPhase = phase -- 549
	self.lastVisualMode = view.visualMode -- 550
	local pRec = asRecord(p) -- 554
	local backendWellX = readNum(pRec, "wellX") -- 555
	self.wellWorldX = backendWellX ~= nil and p.ox + backendWellX or p.ox + ____exports.WELL_WORLD_X -- 556
	self.hallMoving = false -- 557
	if view.archive.childCleared and view.archive.soldierCleared and view.archive.artifactOwned then -- 557
		if self.artifactGrantCount < 1 then -- 557
			self.artifactGrantCount = 1 -- 562
		end -- 562
	elseif not view.archive.artifactOwned then -- 562
		self.artifactGrantCount = 0 -- 565
	end -- 565
	if isActiveMuseumPhase(phase) then -- 565
		local ____view_isRehearsal_7 -- 570
		if view.isRehearsal then -- 570
			____view_isRehearsal_7 = nil -- 570
		else -- 570
			____view_isRehearsal_7 = asRecord(p.run) -- 570
		end -- 570
		local runRec = ____view_isRehearsal_7 -- 570
		local ____asRecord_9 = asRecord -- 571
		local ____temp_8 -- 571
		if pRec ~= nil then -- 571
			____temp_8 = pRec.archive -- 571
		else -- 571
			____temp_8 = nil -- 571
		end -- 571
		local ____asRecord_9_result_12 = ____asRecord_9(____temp_8) -- 571
		if ____asRecord_9_result_12 == nil then -- 571
			local ____asRecord_11 = asRecord -- 572
			local ____temp_10 -- 572
			if runRec ~= nil then -- 572
				____temp_10 = runRec.archive -- 572
			else -- 572
				____temp_10 = nil -- 572
			end -- 572
			____asRecord_9_result_12 = ____asRecord_11(____temp_10) -- 571
		end -- 571
		local archRec = ____asRecord_9_result_12 -- 571
		local backendWalkX = readNum(archRec, "museumWalkX") or readNum(pRec, "museumWalkX") -- 573
		local ____readBool_result_13 = readBool(archRec, "museumHolstered") -- 574
		if ____readBool_result_13 == nil then -- 574
			____readBool_result_13 = readBool(pRec, "museumHolstered") -- 574
		end -- 574
		local backendHolstered = ____readBool_result_13 -- 574
		local ____readBool_result_14 = readBool(archRec, "museumChildEchoPlayed") -- 575
		if ____readBool_result_14 == nil then -- 575
			____readBool_result_14 = readBool(pRec, "museumChildEchoPlayed") -- 575
		end -- 575
		local backendChildEcho = ____readBool_result_14 -- 575
		if self.savedResume ~= nil and self.savedResume.phase == phase then -- 575
			self.hallWalkX = backendWalkX ~= nil and clamp(backendWalkX, 90, ____exports.MUSEUM_HALL_WIDTH - 90) or self.savedResume.hallWalkX -- 578
			self.hallCamX = self.hallWalkX -- 579
			self.hallFacing = self.savedResume.hallFacing -- 580
			local ____backendHolstered_15 = backendHolstered -- 581
			if ____backendHolstered_15 == nil then -- 581
				____backendHolstered_15 = self.savedResume.holstered -- 581
			end -- 581
			self.holstered = ____backendHolstered_15 -- 581
			local ____backendChildEcho_16 = backendChildEcho -- 582
			if ____backendChildEcho_16 == nil then -- 582
				____backendChildEcho_16 = self.savedResume.childEchoPlayed -- 582
			end -- 582
			self.childEchoPlayed = ____backendChildEcho_16 -- 582
			self.reflectElapsed = self.savedResume.reflectElapsed -- 583
			self.lampElapsed = self.savedResume.lampElapsed -- 584
			self.returnElapsed = self.savedResume.returnElapsed -- 585
		else -- 585
			self:resetPhaseTimersForEntry(phase, backendWalkX, backendHolstered, backendChildEcho) -- 587
		end -- 587
		self.resumeRestoreCount = self.resumeRestoreCount + 1 -- 589
		self.lastResumePhase = phase -- 590
		self.lastResumeWalkX = self.hallWalkX -- 591
	else -- 591
		self.reflectElapsed = 0 -- 594
		self.lampElapsed = 0 -- 595
		self.returnElapsed = 0 -- 596
		self.hallIntroElapsed = 0 -- 597
		self.hallWalkX = ____exports.MUSEUM_ENTRY_X -- 598
		self.hallCamX = ____exports.MUSEUM_ENTRY_X -- 599
		self.hallFacing = 1 -- 600
		self.holstered = false -- 601
		self.childEchoCountdown = -1 -- 602
		self.childEchoPlayed = false -- 603
		self.lineDawnShown = false -- 604
		self.knock1Played = false -- 605
		self.knock2Played = false -- 606
		if phase == "locked" or phase == "well_open" then -- 606
			self.savedResume = nil -- 608
		end -- 608
	end -- 608
end -- 526
function WellMuseumPlugin.prototype.resetPhaseTimersForEntry(self, phase, backendWalkX, backendHolstered, backendChildEcho) -- 613
	if phase == "well_reflect" then -- 613
		self.reflectElapsed = 0 -- 620
		self.enterHallSubmitted = false -- 621
		return -- 622
	end -- 622
	if phase == "hall_walk" then -- 622
		self.hallWalkX = backendWalkX ~= nil and clamp(backendWalkX, 90, ____exports.MUSEUM_HALL_WIDTH - 90) or ____exports.MUSEUM_ENTRY_X -- 625
		self.hallCamX = self.hallWalkX -- 626
		self.hallFacing = 1 -- 627
		self.hallIntroElapsed = backendWalkX ~= nil and backendWalkX > 260 and 5 or 0 -- 628
		local ____backendHolstered_17 = backendHolstered -- 629
		if ____backendHolstered_17 == nil then -- 629
			____backendHolstered_17 = self.hallWalkX >= self.caseX - 85 -- 629
		end -- 629
		self.holstered = ____backendHolstered_17 -- 629
		local ____backendChildEcho_18 = backendChildEcho -- 630
		if ____backendChildEcho_18 == nil then -- 630
			____backendChildEcho_18 = self.hallWalkX >= self.caseX + 120 -- 630
		end -- 630
		self.childEchoPlayed = ____backendChildEcho_18 -- 630
		self.childEchoCountdown = -1 -- 631
		return -- 632
	end -- 632
	if phase == "lamp_turn" then -- 632
		self.hallWalkX = backendWalkX ~= nil and clamp(backendWalkX, 90, ____exports.MUSEUM_HALL_WIDTH - 90) or self.lampX - 36 -- 635
		self.hallCamX = self.hallWalkX -- 636
		self.hallFacing = 1 -- 637
		self.holstered = true -- 638
		self.childEchoPlayed = true -- 639
		self.lampElapsed = 0 -- 640
		self.lineDawnShown = false -- 641
		self.knock1Played = false -- 642
		self.beginReturnSubmitted = false -- 643
		return -- 644
	end -- 644
	if phase == "return_cabinet" then -- 644
		self.returnElapsed = 0 -- 647
		self.knock2Played = false -- 648
		self.returnCompleteSubmitted = false -- 649
	end -- 649
end -- 613
function WellMuseumPlugin.prototype.evaluateGate(self, p, view) -- 653
	if p.run.source == "chapter" then -- 653
		return {open = false, reason = "chapter_preview"} -- 655
	end -- 655
	if p.room.key ~= "prologue" then -- 655
		return {open = false, reason = "not_prologue"} -- 658
	end -- 658
	if p.phase ~= "prologue-wait" and p.phase ~= "prologue-well" then -- 658
		return {open = false, reason = "after_cabinet_window"} -- 661
	end -- 661
	if isPrologueIntroBlocking() then -- 661
		return {open = false, reason = "prologue_intro_active"} -- 664
	end -- 664
	if not view.archive.childCleared or not view.archive.soldierCleared then -- 664
		return {open = false, reason = "requires_both_clear"} -- 668
	end -- 668
	if view.archive.museumPhase == "locked" then -- 668
		return {open = false, reason = "phase_locked"} -- 671
	end -- 671
	return {open = true, reason = "ok"} -- 673
end -- 653
function WellMuseumPlugin.prototype.submitMuseumIntent(self, p, target) -- 676
	local contract = resolveRuntimeContract(self.injectedContract) -- 677
	if contract == nil then -- 677
		return false -- 679
	end -- 679
	local intent = {kind = "museumInteract", target = target} -- 681
	return contract:submitIntent(p, intent) -- 682
end -- 676
function WellMuseumPlugin.prototype.syncLoops(self, ctx, wantWellDrip, dripVolume, wantHallAmbience) -- 685
	if wantWellDrip then -- 685
		ctx.audio:playLoop( -- 687
			LOOP_WELL_DRIP, -- 687
			"water", -- 687
			____exports.MUSEUM_AUDIO.wellDripLoop, -- 687
			dripVolume, -- 687
			ctx.p.ticks -- 687
		) -- 687
		self.wellDripPlaying = true -- 688
	elseif self.wellDripPlaying then -- 688
		ctx.audio:stopLoop(LOOP_WELL_DRIP) -- 690
		self.wellDripPlaying = false -- 691
	end -- 691
	if wantHallAmbience then -- 691
		ctx.audio:playLoop( -- 695
			LOOP_HALL_AMBIENCE, -- 695
			"ambience", -- 695
			____exports.MUSEUM_AUDIO.hallAmbienceLoop, -- 695
			0.34, -- 695
			ctx.p.ticks -- 695
		) -- 695
		self.hallAmbiencePlaying = true -- 696
	elseif self.hallAmbiencePlaying then -- 696
		ctx.audio:stopLoop(LOOP_HALL_AMBIENCE) -- 698
		self.hallAmbiencePlaying = false -- 699
	end -- 699
end -- 685
function WellMuseumPlugin.prototype.update(self, ctx) -- 703
	self:syncRuntimeHook() -- 704
	local p = ctx.p -- 705
	local view = ctx.view -- 706
	local phase = view.archive.museumPhase -- 707
	if view.isRehearsal ~= self.rehearsal then -- 707
		self:syncLoops(ctx, false, 0, false) -- 709
		self:onBindPlay(p, view) -- 710
	end -- 710
	self.roomSessionId = ctx.events.roomSessionId -- 712
	self.lastVisualMode = view.visualMode -- 713
	self.lastPaused = ctx.paused -- 714
	self.wellAnchorX = ctx.uiW * ____exports.MATCH_CUT_ANCHOR_NX -- 717
	self.wellAnchorY = ctx.uiH * ____exports.MATCH_CUT_ANCHOR_NY -- 718
	self.glassAnchorX = ctx.uiW * ____exports.MATCH_CUT_ANCHOR_NX -- 719
	self.glassAnchorY = ctx.uiH * ____exports.MATCH_CUT_ANCHOR_NY -- 720
	local sim = self.simInput -- 723
	self.simInput = nil -- 724
	local interactPressed = ctx.input.interact.pressed or ctx.input.frameInteractPressed or sim ~= nil and sim.interact == true -- 725
	local moveX = sim ~= nil and sim.moveX ~= nil and sim.moveX or ctx.input.moveX -- 728
	if phase ~= self.prevPhase then -- 728
		local wasActive = isActiveMuseumPhase(self.prevPhase) -- 732
		self.prevPhase = phase -- 733
		if isActiveMuseumPhase(phase) then -- 733
			if phase == "well_reflect" then -- 733
				self:resetPhaseTimersForEntry("well_reflect") -- 736
				if view.archive.artifactOwned and self.artifactGrantCount < 1 then -- 736
					self.artifactGrantCount = 1 -- 738
				end -- 738
			elseif phase == "hall_walk" and not wasActive then -- 738
				self:resetPhaseTimersForEntry("hall_walk") -- 741
			elseif phase == "hall_walk" and wasActive then -- 741
				self.hallWalkX = ____exports.MUSEUM_ENTRY_X -- 743
				self.hallCamX = ____exports.MUSEUM_ENTRY_X -- 744
				self.hallFacing = 1 -- 745
				self.hallIntroElapsed = 0 -- 746
				self.holstered = false -- 747
				self.childEchoPlayed = false -- 748
				self.childEchoCountdown = -1 -- 749
			elseif phase == "lamp_turn" then -- 749
				self:resetPhaseTimersForEntry("lamp_turn", self.hallWalkX, true, self.childEchoPlayed) -- 751
			elseif phase == "return_cabinet" then -- 751
				self:resetPhaseTimersForEntry("return_cabinet") -- 753
			end -- 753
		elseif phase == "done" then -- 753
			self.savedResume = nil -- 756
		end -- 756
	end -- 756
	local gate = self:evaluateGate(p, view) -- 760
	self.gateOpen = gate.open -- 761
	self.gateBlockedReason = gate.reason -- 762
	self.nearWell = gate.open and math.abs(p.player.x - self.wellWorldX) <= ____exports.WELL_INTERACT_REACH -- 763
	if ctx.paused then -- 763
		return -- 767
	end -- 767
	local wdt = math.max(0, ctx.worldDt) -- 770
	local udt = math.max(0, ctx.uiDt) -- 771
	self.animTime = self.animTime + wdt -- 772
	if self.revisitCalmTimer > 0 then -- 772
		self.revisitCalmTimer = math.max(0, self.revisitCalmTimer - wdt) -- 775
	end -- 775
	if self.childEchoVisualT > 0 then -- 775
		self.childEchoVisualT = math.max(0, self.childEchoVisualT - udt) -- 778
	end -- 778
	if self.knock1VisualT > 0 then -- 778
		self.knock1VisualT = math.max(0, self.knock1VisualT - wdt) -- 781
	end -- 781
	if self.knock2VisualT > 0 then -- 781
		self.knock2VisualT = math.max(0, self.knock2VisualT - wdt) -- 784
	end -- 784
	if view.visualMode ~= "museum" then -- 784
		local wantDrip = gate.open and phase == "well_open" and not view.archive.museumSeen -- 789
		local dist = math.abs(p.player.x - self.wellWorldX) -- 790
		local dripVol = clamp(0.46 - dist * 0.0014, 0.08, 0.46) -- 791
		self:syncLoops(ctx, wantDrip, dripVol, false) -- 792
		if gate.open and self.nearWell and interactPressed then -- 792
			local liveNeedsSecondEnter = not view.isRehearsal and p.room.key == "prologue" and view.archive.artifactOwned and not view.archive.museumSeen -- 795
			local alreadyAwarded = not liveNeedsSecondEnter and (view.archive.museumSeen or phase == "done" or view.archive.artifactOwned and self.artifactGrantCount >= 1) -- 799
			if (phase == "well_open" or liveNeedsSecondEnter) and not alreadyAwarded then -- 799
				self:submitMuseumIntent(p, "well_pickup") -- 804
			else -- 804
				self.revisitCalmTimer = 1.4 -- 807
				self.revisitCalmCount = self.revisitCalmCount + 1 -- 808
			end -- 808
		end -- 808
		return -- 811
	end -- 811
	local effectivePhase = p.room.key == "museum" and phase == "well_reflect" and self.liveReflectDoneInMuseumRoom and "hall_walk" or phase -- 815
	if effectivePhase == "well_reflect" then -- 815
		local dripVol = clamp( -- 820
			0.44 * (1 - smoothstep(____exports.MUSEUM_TIMINGS.wellMatchCutStart, ____exports.MUSEUM_TIMINGS.wellReflectDuration, self.reflectElapsed)), -- 820
			0, -- 820
			0.44 -- 820
		) -- 820
		self:syncLoops(ctx, dripVol > 0.03, dripVol, false) -- 821
		if wdt > 0 then -- 821
			self.reflectElapsed = self.reflectElapsed + wdt -- 824
		end -- 824
		if self.reflectElapsed >= ____exports.MUSEUM_TIMINGS.wellPickupAt then -- 824
			if self.artifactGrantCount < 1 then -- 824
				self.artifactGrantCount = 1 -- 828
			end -- 828
			ctx.audio:playOnce( -- 830
				"fe06:e01:pickup:" .. tostring(self.roomSessionId), -- 831
				"sfx", -- 832
				____exports.MUSEUM_AUDIO.artifactPickup, -- 833
				0.86, -- 834
				"museum:e01:artifact_pickup", -- 835
				p.ticks -- 836
			) -- 836
		end -- 836
		if self.reflectElapsed >= ____exports.MUSEUM_TIMINGS.wellMatchCutStart then -- 836
			ctx.audio:playOnce( -- 840
				"fe06:e01:matchcut:" .. tostring(self.roomSessionId), -- 841
				"ambience", -- 842
				____exports.MUSEUM_AUDIO.matchCutTransition, -- 843
				0.78, -- 844
				"museum:e01:match_cut", -- 845
				p.ticks -- 846
			) -- 846
		end -- 846
		self.savedResume = self:exportResumeState() -- 849
		if self.reflectElapsed >= ____exports.MUSEUM_TIMINGS.wellReflectDuration and not self.enterHallSubmitted then -- 849
			self.enterHallSubmitted = true -- 851
			if p.room.key == "museum" then -- 851
				self.liveReflectDoneInMuseumRoom = true -- 853
			end -- 853
			self:submitMuseumIntent(p, "enter_hall") -- 855
			local contract = resolveRuntimeContract(self.injectedContract) -- 856
			if contract ~= nil and contract:isRehearsal() then -- 856
				contract:enterMockMuseum("hall_walk") -- 858
			end -- 858
		end -- 858
		return -- 861
	end -- 861
	if effectivePhase == "hall_walk" then -- 861
		self:syncLoops(ctx, false, 0, true) -- 866
		self.hallIntroElapsed = self.hallIntroElapsed + udt -- 867
		local ____view_isRehearsal_19 -- 871
		if view.isRehearsal then -- 871
			____view_isRehearsal_19 = nil -- 871
		else -- 871
			____view_isRehearsal_19 = asRecord(p) -- 871
		end -- 871
		local pRec = ____view_isRehearsal_19 -- 871
		local backendWalkX = readNum(pRec, "museumWalkX") or (not view.isRehearsal and p.room.key == "museum" and p.player.x - p.ox or nil) -- 872
		self.hallMoving = false -- 874
		local previousX = self.hallWalkX -- 875
		if backendWalkX ~= nil then -- 875
			self.hallWalkX = clamp(backendWalkX, 90, ____exports.MUSEUM_HALL_WIDTH - 90) -- 877
		elseif udt > 0 and math.abs(moveX) > 0.05 then -- 877
			self.hallWalkX = clamp(self.hallWalkX + moveX * ____exports.MUSEUM_WALK_SPEED * udt, 90, ____exports.MUSEUM_HALL_WIDTH - 90) -- 879
		end -- 879
		local delta = self.hallWalkX - previousX -- 881
		if math.abs(delta) > 0.01 then -- 881
			self.hallFacing = delta >= 0 and 1 or -1 -- 883
			self.hallWalkAnim = self.hallWalkAnim + udt * 8.5 -- 884
			self.hallMoving = true -- 885
			self.hallFootstepTimer = self.hallFootstepTimer + udt -- 886
			if self.hallFootstepTimer >= 0.46 then -- 886
				self.hallFootstepTimer = 0 -- 888
				ctx.audio:playOnce( -- 889
					(("fe06:e02:step:" .. tostring(self.roomSessionId)) .. ":") .. tostring(math.floor(self.hallWalkAnim * 2)), -- 890
					"sfx", -- 891
					____exports.MUSEUM_AUDIO.hallFootstep, -- 892
					0.46, -- 893
					"museum:e02:footstep", -- 894
					p.ticks -- 895
				) -- 895
			end -- 895
		else -- 895
			self.hallFootstepTimer = math.min(self.hallFootstepTimer, 0.22) -- 899
		end -- 899
		local camFollow = math.min(1, udt * 5.2) -- 903
		self.hallCamX = self.hallCamX + (self.hallWalkX - self.hallCamX) * camFollow -- 904
		local holsterThreshold = p.room.key == "museum" and self.caseX + 12 or self.caseX - 85 -- 907
		if not self.holstered and self.hallWalkX >= holsterThreshold then -- 907
			self.holstered = true -- 909
			ctx.audio:playOnce( -- 910
				"fe06:e02:holster:" .. tostring(self.roomSessionId), -- 911
				"sfx", -- 912
				____exports.MUSEUM_AUDIO.weaponHolster, -- 913
				0.76, -- 914
				"museum:e02:weapon_holster", -- 915
				p.ticks -- 916
			) -- 916
			if not self.childEchoPlayed then -- 916
				self.childEchoCountdown = ____exports.MUSEUM_TIMINGS.childEchoDelay -- 919
			end -- 919
		end -- 919
		if self.childEchoCountdown >= 0 and not self.childEchoPlayed then -- 919
			self.childEchoCountdown = self.childEchoCountdown - udt -- 924
			if self.childEchoCountdown <= 0 then -- 924
				self.childEchoCountdown = -1 -- 926
				self.childEchoPlayed = true -- 927
				self.childEchoVisualT = 2.1 -- 928
				ctx.audio:playOnce( -- 929
					"fe06:e02:child_echo:" .. tostring(self.roomSessionId), -- 930
					"sfx", -- 931
					____exports.MUSEUM_AUDIO.childStepsEcho, -- 932
					0.72, -- 933
					"museum:e02:child_steps_echo", -- 934
					p.ticks -- 935
				) -- 935
			end -- 935
		end -- 935
		local ____view_isRehearsal_20 -- 940
		if view.isRehearsal then -- 940
			____view_isRehearsal_20 = math.abs(self.hallWalkX - self.lampX) <= 72 -- 941
		else -- 941
			____view_isRehearsal_20 = (p.phase == "museum-hall" or p.phase == "museum-lamp") and math.abs(p.player.x - (self.lampX + p.ox)) <= 72 -- 942
		end -- 942
		self.nearLamp = ____view_isRehearsal_20 -- 940
		self.savedResume = self:exportResumeState() -- 944
		if self.nearLamp and interactPressed then -- 944
			self:submitMuseumIntent(p, "lamp_turn") -- 947
		end -- 947
		return -- 949
	end -- 949
	if effectivePhase == "lamp_turn" then -- 949
		self:syncLoops(ctx, false, 0, true) -- 954
		if wdt > 0 then -- 954
			self.lampElapsed = self.lampElapsed + wdt -- 956
		end -- 956
		if p.room.key == "museum" then -- 956
			local targetX = clamp(p.player.x - p.ox, 90, ____exports.MUSEUM_HALL_WIDTH - 90) -- 960
			local delta = targetX - self.hallWalkX -- 961
			self.hallMoving = math.abs(delta) > 0.25 -- 962
			if self.hallMoving then -- 962
				self.hallFacing = delta >= 0 and 1 or -1 -- 964
				self.hallWalkAnim = self.hallWalkAnim + udt * 8.5 -- 965
			end -- 965
			self.hallWalkX = targetX -- 967
			self.hallCamX = self.hallCamX + (self.hallWalkX - self.hallCamX) * math.min(1, udt * 5.2) -- 968
		end -- 968
		ctx.audio:playOnce( -- 970
			"fe06:e02:lamp_turn:" .. tostring(self.roomSessionId), -- 971
			"sfx", -- 972
			____exports.MUSEUM_AUDIO.lampTurn, -- 973
			0.82, -- 974
			"museum:e02:lamp_turn", -- 975
			p.ticks -- 976
		) -- 976
		if self.lampElapsed >= ____exports.MUSEUM_TIMINGS.lampLineAt then -- 976
			self.lineDawnShown = true -- 979
			ctx.audio:playOnce( -- 980
				"fe06:e02:line_dawn:" .. tostring(self.roomSessionId), -- 981
				"voice", -- 982
				____exports.MUSEUM_AUDIO.lineDawn, -- 983
				0.92, -- 984
				"museum:e02:line_dawn", -- 985
				p.ticks -- 986
			) -- 986
		end -- 986
		if self.lampElapsed >= ____exports.MUSEUM_TIMINGS.lampKnock1At and not self.knock1Played then -- 986
			self.knock1Played = true -- 990
			self.knock1VisualT = 0.85 -- 991
			ctx.audio:playOnce( -- 992
				"fe06:e02:knock1:" .. tostring(self.roomSessionId), -- 993
				"sfx", -- 994
				____exports.MUSEUM_AUDIO.knockHallFirst, -- 995
				0.88, -- 996
				"museum:knock:1", -- 997
				p.ticks -- 998
			) -- 998
		end -- 998
		self.savedResume = self:exportResumeState() -- 1001
		if self.lampElapsed >= ____exports.MUSEUM_TIMINGS.lampTurnDuration and not self.beginReturnSubmitted then -- 1001
			self.beginReturnSubmitted = true -- 1004
			self:submitMuseumIntent(p, "begin_return_cabinet") -- 1005
			local contract = resolveRuntimeContract(self.injectedContract) -- 1006
			if contract ~= nil and contract:isRehearsal() then -- 1006
				contract:enterMockMuseum("return_cabinet") -- 1008
			end -- 1008
		end -- 1008
		return -- 1011
	end -- 1011
	if phase == "return_cabinet" then -- 1011
		self:syncLoops(ctx, false, 0, false) -- 1016
		if wdt > 0 then -- 1016
			self.returnElapsed = self.returnElapsed + wdt -- 1018
		end -- 1018
		if self.returnElapsed >= ____exports.MUSEUM_TIMINGS.returnKnock2At and not self.knock2Played then -- 1018
			self.knock2Played = true -- 1021
			self.knock2VisualT = 0.9 -- 1022
			ctx.audio:playOnce( -- 1023
				"fe06:e02:knock2:" .. tostring(self.roomSessionId), -- 1024
				"sfx", -- 1025
				____exports.MUSEUM_AUDIO.knockCabinetSecond, -- 1026
				0.92, -- 1027
				"museum:knock:2", -- 1028
				p.ticks -- 1029
			) -- 1029
		end -- 1029
		self.savedResume = self:exportResumeState() -- 1032
		if self.returnElapsed >= ____exports.MUSEUM_TIMINGS.returnCabinetDuration and not self.returnCompleteSubmitted then -- 1032
			self.returnCompleteSubmitted = true -- 1035
			self:submitMuseumIntent(p, "return_cabinet") -- 1036
		end -- 1036
	end -- 1036
end -- 703
function WellMuseumPlugin.prototype.drawBackdrop(self, bgDraw, _bgGlow, _backdropArt, ctx) -- 1041
	if ctx.view.visualMode ~= "museum" then -- 1041
		return false -- 1048
	end -- 1048
	bgDraw:drawRect( -- 1051
		Rect(0, 0, ctx.w, ctx.h), -- 1051
		Color(11, 13, 18, 255) -- 1051
	) -- 1051
	return true -- 1052
end -- 1041
function WellMuseumPlugin.prototype.drawWorld(self, _fgDraw, _fgGlow, _worldArt, ctx) -- 1055
	return ctx.view.visualMode == "museum" -- 1061
end -- 1055
function WellMuseumPlugin.prototype.drawPropsOverlay(self, _fgDraw, _fgGlow, _worldArt, ctx) -- 1064
	return ctx.view.visualMode == "museum" -- 1070
end -- 1064
function WellMuseumPlugin.prototype.drawActorsOverlay(self, fgDraw, fgGlow, _worldArt, ctx) -- 1076
	if not self.gateOpen or ctx.view.visualMode == "museum" then -- 1076
		return -- 1083
	end -- 1083
	local cam = ctx.cam -- 1085
	local wellCx = cam:sx(self.wellWorldX) -- 1086
	local groundY = cam:sy(0, PROLOGUE_FEATURES.well.depth) -- 1087
	local phase = ctx.view.archive.museumPhase -- 1088
	local activeLure = phase == "well_open" and not ctx.view.archive.museumSeen -- 1089
	local rimH = cam:len(27) -- 1091
	local dripCycle = self.animTime * 0.58 % 1 -- 1094
	local rippleR = cam:len(3 + dripCycle * 11) -- 1095
	local rippleAlpha = math.floor((1 - dripCycle) * (activeLure and 155 or 42) + 0.5) -- 1096
	if activeLure then -- 1096
		local shimmer = 0.65 + 0.35 * math.sin(self.animTime * 2.9) -- 1098
		fgDraw:drawCircle( -- 1100
			Vec2(wellCx, groundY + rimH), -- 1100
			cam:len(2.8), -- 1100
			Color( -- 1100
				236, -- 1100
				244, -- 1100
				252, -- 1100
				math.floor(215 * shimmer + 0.5) -- 1100
			) -- 1100
		) -- 1100
		drawEllipseRing( -- 1101
			fgDraw, -- 1101
			wellCx, -- 1101
			groundY + rimH, -- 1101
			rippleR, -- 1101
			rippleR * 0.36, -- 1101
			Color(0, 0, 0, 0), -- 1101
			1.1, -- 1101
			Color(210, 226, 242, rippleAlpha), -- 1101
			24 -- 1101
		) -- 1101
		fillRadialGlow( -- 1102
			fgGlow, -- 1103
			wellCx, -- 1104
			groundY + rimH + cam:len(8), -- 1105
			cam:len(30), -- 1106
			cam:len(38), -- 1107
			Color( -- 1108
				206, -- 1108
				224, -- 1108
				244, -- 1108
				math.floor(52 * shimmer + 0.5) -- 1108
			), -- 1108
			Color(148, 178, 212, 0), -- 1109
			16 -- 1110
		) -- 1110
		if dripCycle < 0.24 then -- 1110
			local dropK = dripCycle / 0.24 -- 1114
			local dropY = groundY + cam:len(66) - dropK * (cam:len(66) - rimH) -- 1115
			fgDraw:drawSegment( -- 1116
				Vec2(wellCx, dropY), -- 1117
				Vec2( -- 1118
					wellCx, -- 1118
					dropY + cam:len(4.5) -- 1118
				), -- 1118
				1.4, -- 1119
				Color(214, 228, 244, 185) -- 1120
			) -- 1120
		end -- 1120
	elseif self.revisitCalmTimer > 0 then -- 1120
		local calmK = 1 - clamp01(self.revisitCalmTimer / 1.4) -- 1125
		local calmR = cam:len(3 + calmK * 10) -- 1126
		drawEllipseRing( -- 1127
			fgDraw, -- 1128
			wellCx, -- 1129
			groundY + rimH, -- 1130
			calmR, -- 1131
			calmR * 0.35, -- 1132
			Color(0, 0, 0, 0), -- 1133
			1, -- 1134
			Color( -- 1135
				148, -- 1135
				160, -- 1135
				172, -- 1135
				math.floor((1 - calmK) * 120 + 0.5) -- 1135
			), -- 1135
			24 -- 1136
		) -- 1136
	end -- 1136
end -- 1076
function WellMuseumPlugin.prototype.drawCutsceneOverlay(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 1146
	local view = ctx.view -- 1153
	local phase = view.archive.museumPhase -- 1154
	if view.visualMode ~= "museum" then -- 1154
		if view.isRehearsal and self.gateOpen and self.nearWell and view.assistHintsEnabled and phase == "well_open" and not view.archive.museumSeen then -- 1154
			local sx = ctx.cam:sx(self.wellWorldX) / ctx.uiScale -- 1159
			local sy = ctx.cam:sy(88, PROLOGUE_FEATURES.well.depth) / ctx.uiScale -- 1160
			drawSilkVeil( -- 1161
				uiDraw, -- 1161
				uiArt, -- 1161
				"fe06_well_hint_veil", -- 1161
				sx, -- 1161
				sy, -- 1161
				132, -- 1161
				26, -- 1161
				PALETTE.panelBg, -- 1161
				0.82, -- 1161
				1 -- 1161
			) -- 1161
			ctx.texts:put( -- 1162
				"xs", -- 1163
				getActiveTarget():adaptHintSentence("[E] 俯身看井", ctx.input.inputMode, ctx.input.gamepadLayout), -- 1164
				sx, -- 1165
				sy, -- 1166
				toColor(PALETTE.textBright), -- 1167
				0.5, -- 1168
				0.5, -- 1169
				"Center", -- 1170
				0.6, -- 1171
				0.92 -- 1172
			) -- 1172
		end -- 1172
		return false -- 1175
	end -- 1175
	local w = ctx.uiW -- 1178
	local h = ctx.uiH -- 1179
	local effectivePhase = ctx.p.room.key == "museum" and phase == "well_reflect" and self.liveReflectDoneInMuseumRoom and "hall_walk" or phase -- 1181
	if effectivePhase == "well_reflect" then -- 1181
		self:renderE01WellReflectMatchCut( -- 1186
			uiDraw, -- 1186
			uiInkDraw, -- 1186
			uiArt, -- 1186
			uiGlow, -- 1186
			ctx, -- 1186
			w, -- 1186
			h -- 1186
		) -- 1186
		return true -- 1187
	end -- 1187
	if effectivePhase == "hall_walk" then -- 1187
		self:renderE02MuseumHall( -- 1190
			uiDraw, -- 1190
			uiInkDraw, -- 1190
			uiArt, -- 1190
			uiGlow, -- 1190
			ctx, -- 1190
			w, -- 1190
			h, -- 1190
			0, -- 1190
			false -- 1190
		) -- 1190
		return true -- 1191
	end -- 1191
	if effectivePhase == "lamp_turn" then -- 1191
		local turnProg = smoothstep(0, 1.15, self.lampElapsed) -- 1194
		self:renderE02MuseumHall( -- 1195
			uiDraw, -- 1195
			uiInkDraw, -- 1195
			uiArt, -- 1195
			uiGlow, -- 1195
			ctx, -- 1195
			w, -- 1195
			h, -- 1195
			turnProg, -- 1195
			true -- 1195
		) -- 1195
		return true -- 1196
	end -- 1196
	if effectivePhase == "return_cabinet" then -- 1196
		self:renderE02ReturnCabinet( -- 1199
			uiDraw, -- 1199
			uiInkDraw, -- 1199
			uiArt, -- 1199
			uiGlow, -- 1199
			ctx, -- 1199
			w, -- 1199
			h -- 1199
		) -- 1199
		return true -- 1200
	end -- 1200
	return false -- 1202
end -- 1146
function WellMuseumPlugin.prototype.renderE01WellReflectMatchCut(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, w, h) -- 1208
	local t = self.reflectElapsed -- 1217
	local ax = self.wellAnchorX -- 1218
	local ay = self.wellAnchorY -- 1219
	local matchK = smoothstep(____exports.MUSEUM_TIMINGS.wellMatchCutStart, ____exports.MUSEUM_TIMINGS.wellReflectDuration, t) -- 1220
	local wellAlpha = 1 - matchK -- 1221
	fillVGradRect( -- 1224
		uiDraw, -- 1225
		0, -- 1226
		0, -- 1227
		w, -- 1228
		h, -- 1229
		Color( -- 1230
			math.floor(8 + 14 * matchK + 0.5), -- 1231
			math.floor(10 + 16 * matchK + 0.5), -- 1232
			math.floor(15 + 20 * matchK + 0.5), -- 1233
			255 -- 1234
		), -- 1234
		Color( -- 1236
			math.floor(14 + 22 * matchK + 0.5), -- 1237
			math.floor(18 + 26 * matchK + 0.5), -- 1238
			math.floor(26 + 30 * matchK + 0.5), -- 1239
			255 -- 1240
		) -- 1240
	) -- 1240
	if wellAlpha > 0.01 then -- 1240
		local wellR = math.min(w, h) * (0.31 + matchK * 0.24) -- 1246
		uiDraw:drawCircle( -- 1247
			Vec2(ax, ay), -- 1247
			wellR * 1.05, -- 1247
			Color( -- 1247
				7, -- 1247
				11, -- 1247
				17, -- 1247
				math.floor(255 * wellAlpha + 0.5) -- 1247
			) -- 1247
		) -- 1247
		uiArt:tryPlacePath( -- 1248
			"assets/art/tex_diorama_ming.clip|ming_water", -- 1249
			"fe06_well_water_tex", -- 1250
			ax + math.sin(t * 0.8) * 6, -- 1251
			ay + math.cos(t * 0.6) * 5, -- 1252
			wellR * 1.48, -- 1253
			wellR * 1.48, -- 1254
			{ -- 1255
				color = Color(74, 96, 122, 255), -- 1256
				opacity = 0.44 * wellAlpha, -- 1257
				smooth = true, -- 1258
				layer = 0 -- 1259
			} -- 1259
		) -- 1259
		local rimSize = wellR * 2.86 -- 1262
		if not uiArt:tryPlacePath( -- 1262
			"assets/art/cutscene_well_museum.clip|well_topdown_rim", -- 1264
			"fe06_well_topdown_rim", -- 1265
			ax, -- 1266
			ay, -- 1267
			rimSize, -- 1268
			rimSize * (361 / 369), -- 1269
			{ -- 1270
				anchorX = 0.5, -- 1271
				anchorY = 0.5, -- 1272
				color = Color(176, 188, 198, 255), -- 1273
				opacity = wellAlpha, -- 1274
				smooth = true, -- 1275
				layer = 2 -- 1276
			} -- 1276
		) then -- 1276
			uiDraw:drawCircle( -- 1279
				Vec2(ax, ay), -- 1279
				wellR + 36, -- 1279
				Color( -- 1279
					30, -- 1279
					35, -- 1279
					42, -- 1279
					math.floor(240 * wellAlpha + 0.5) -- 1279
				) -- 1279
			) -- 1279
			uiDraw:drawCircle( -- 1280
				Vec2(ax, ay), -- 1280
				wellR, -- 1280
				Color( -- 1280
					7, -- 1280
					11, -- 1280
					17, -- 1280
					math.floor(255 * wellAlpha + 0.5) -- 1280
				) -- 1280
			) -- 1280
		end -- 1280
		local ri = 0 -- 1284
		do -- 1284
			ri = 0 -- 1285
			while ri < 3 do -- 1285
				local cyc = (t * 0.42 + ri * 0.33) % 1 -- 1286
				local r = 20 + cyc * (wellR * 0.85) -- 1287
				local ra = math.floor((1 - cyc) * 88 * wellAlpha + 0.5) -- 1288
				drawCircleRing( -- 1289
					uiInkDraw, -- 1289
					ax, -- 1289
					ay, -- 1289
					r, -- 1289
					Color(0, 0, 0, 0), -- 1289
					1.1, -- 1289
					Color(176, 198, 222, ra), -- 1289
					32 -- 1289
				) -- 1289
				ri = ri + 1 -- 1285
			end -- 1285
		end -- 1285
		local compassSlide = smoothstep(0.15, 0.95, t) -- 1293
		local compX = ax + (1 - compassSlide) * 140 -- 1294
		local compY = ay - (1 - compassSlide) * 90 -- 1295
		local compR = 62 -- 1296
		uiArt:tryPlacePath( -- 1297
			"assets/art/cutscene_cuff_rig.clip|needle_pouch_compass", -- 1298
			"fe06_well_compass_pouch", -- 1299
			compX - 18, -- 1300
			compY - 22, -- 1301
			168, -- 1302
			172, -- 1303
			{ -- 1304
				anchorX = 0.5, -- 1305
				anchorY = 0.5, -- 1306
				angle = -18, -- 1307
				opacity = 0.86 * wellAlpha, -- 1308
				smooth = true, -- 1309
				layer = 3 -- 1310
			} -- 1310
		) -- 1310
		drawCircleRing( -- 1313
			uiInkDraw, -- 1314
			compX, -- 1315
			compY, -- 1316
			compR, -- 1317
			Color( -- 1318
				16, -- 1318
				24, -- 1318
				36, -- 1318
				math.floor(112 * wellAlpha + 0.5) -- 1318
			), -- 1318
			1.4, -- 1319
			Color( -- 1320
				218, -- 1320
				226, -- 1320
				236, -- 1320
				math.floor(175 * wellAlpha + 0.5) -- 1320
			), -- 1320
			32 -- 1321
		) -- 1321
		local needleAng = -0.35 + math.sin(t * 2.2) * 0.08 * (1 - matchK) -- 1323
		local nx = math.cos(needleAng) * 34 -- 1324
		local ny = math.sin(needleAng) * 34 -- 1325
		uiInkDraw:drawSegment( -- 1326
			Vec2(compX, compY), -- 1326
			Vec2(compX + nx, compY + ny), -- 1326
			2.2, -- 1326
			Color( -- 1326
				208, -- 1326
				92, -- 1326
				82, -- 1326
				math.floor(215 * wellAlpha + 0.5) -- 1326
			) -- 1326
		) -- 1326
		uiInkDraw:drawSegment( -- 1327
			Vec2(compX, compY), -- 1327
			Vec2(compX - nx * 0.85, compY - ny * 0.85), -- 1327
			1.8, -- 1327
			Color( -- 1327
				214, -- 1327
				222, -- 1327
				232, -- 1327
				math.floor(185 * wellAlpha + 0.5) -- 1327
			) -- 1327
		) -- 1327
		if t >= ____exports.MUSEUM_TIMINGS.wellPickupAt then -- 1327
			local pickK = smoothstep(____exports.MUSEUM_TIMINGS.wellPickupAt, ____exports.MUSEUM_TIMINGS.wellMatchCutStart, t) -- 1331
			local liftY = ay + pickK * 14 -- 1332
			drawCircleRing( -- 1333
				uiInkDraw, -- 1334
				ax, -- 1335
				liftY, -- 1336
				24 + pickK * 12, -- 1337
				Color(0, 0, 0, 0), -- 1338
				1.6, -- 1339
				Color( -- 1340
					226, -- 1340
					204, -- 1340
					152, -- 1340
					math.floor(215 * (1 - matchK * 0.65) + 0.5) -- 1340
				), -- 1340
				28 -- 1341
			) -- 1341
			local capA = smoothstep(____exports.MUSEUM_TIMINGS.wellPickupAt, ____exports.MUSEUM_TIMINGS.wellPickupAt + 0.35, t) * (1 - matchK) -- 1343
			if capA > 0.03 then -- 1343
				drawSilkVeil( -- 1345
					uiDraw, -- 1345
					uiArt, -- 1345
					"fe06_pickup_veil", -- 1345
					w * 0.5, -- 1345
					96, -- 1345
					300, -- 1345
					34, -- 1345
					PALETTE.inkVoid, -- 1345
					0.78 * capA, -- 1345
					5 -- 1345
				) -- 1345
				ctx.texts:put( -- 1346
					"sm", -- 1347
					"拾起「时间穿梭器」", -- 1348
					w * 0.5, -- 1349
					96, -- 1350
					toColor(PALETTE.amberCore), -- 1351
					0.5, -- 1352
					0.5, -- 1353
					"Center", -- 1354
					1.4, -- 1355
					capA -- 1356
				) -- 1356
			end -- 1356
		end -- 1356
	end -- 1356
	if matchK > 0.01 then -- 1356
		local cover = math.max(w / 960, h / 540) -- 1364
		uiArt:tryPlacePath( -- 1365
			"assets/art/bg_museum_hall.png", -- 1366
			"fe06_match_museum_bg", -- 1367
			w * 0.5 + (self.glassAnchorX - w * 0.47) * 0.4, -- 1368
			h * 0.5, -- 1369
			960 * cover, -- 1370
			540 * cover, -- 1371
			{ -- 1372
				anchorX = 0.5, -- 1373
				anchorY = 0.5, -- 1374
				opacity = matchK * 0.94, -- 1375
				smooth = true, -- 1376
				layer = 1 -- 1377
			} -- 1377
		) -- 1377
		local caseW = 240 -- 1380
		local caseH = 224 -- 1381
		local caseX = self.glassAnchorX - caseW * 0.5 -- 1382
		local caseY = self.glassAnchorY - caseH * 0.54 -- 1383
		fillGradQuad( -- 1384
			uiInkDraw, -- 1385
			self.glassAnchorX - 42, -- 1386
			caseY + caseH - 6, -- 1386
			Color( -- 1386
				224, -- 1386
				236, -- 1386
				248, -- 1386
				math.floor(44 * matchK + 0.5) -- 1386
			), -- 1386
			self.glassAnchorX + 24, -- 1387
			caseY + caseH - 6, -- 1387
			Color( -- 1387
				238, -- 1387
				246, -- 1387
				255, -- 1387
				math.floor(78 * matchK + 0.5) -- 1387
			), -- 1387
			self.glassAnchorX - 18, -- 1388
			caseY + 6, -- 1388
			Color( -- 1388
				224, -- 1388
				236, -- 1388
				248, -- 1388
				math.floor(24 * matchK + 0.5) -- 1388
			), -- 1388
			self.glassAnchorX - 82, -- 1389
			caseY + 6, -- 1389
			Color(224, 236, 248, 0) -- 1389
		) -- 1389
		uiArt:tryPlace( -- 1391
			"prop_compass", -- 1391
			"fe06_match_compass", -- 1391
			self.glassAnchorX, -- 1391
			caseY + 72, -- 1391
			46, -- 1391
			46, -- 1391
			{opacity = matchK * 0.9, layer = 4} -- 1391
		) -- 1391
	end -- 1391
	local flashPeak = math.sin(matchK * math.pi) -- 1398
	local coreR = 8 + flashPeak * 18 -- 1399
	uiInkDraw:drawCircle( -- 1400
		Vec2(ax, ay), -- 1400
		coreR * 0.55, -- 1400
		Color(248, 252, 255, 248) -- 1400
	) -- 1400
	fillRadialGlow( -- 1401
		uiGlow, -- 1402
		ax, -- 1403
		ay, -- 1404
		52 + flashPeak * 145, -- 1405
		46 + flashPeak * 115, -- 1406
		Color( -- 1407
			238, -- 1407
			246, -- 1407
			255, -- 1407
			math.floor(145 + flashPeak * 95 + 0.5) -- 1407
		), -- 1407
		Color(174, 204, 238, 0), -- 1408
		20 -- 1409
	) -- 1409
	if flashPeak > 0.05 then -- 1409
		local rayW = 70 + flashPeak * 260 -- 1413
		fillHGradRect( -- 1414
			uiGlow, -- 1414
			ax - rayW, -- 1414
			ay - 2, -- 1414
			rayW, -- 1414
			4, -- 1414
			Color(224, 238, 252, 0), -- 1414
			Color( -- 1414
				242, -- 1414
				248, -- 1414
				255, -- 1414
				math.floor(160 * flashPeak + 0.5) -- 1414
			) -- 1414
		) -- 1414
		fillHGradRect( -- 1415
			uiGlow, -- 1415
			ax, -- 1415
			ay - 2, -- 1415
			rayW, -- 1415
			4, -- 1415
			Color( -- 1415
				242, -- 1415
				248, -- 1415
				255, -- 1415
				math.floor(160 * flashPeak + 0.5) -- 1415
			), -- 1415
			Color(224, 238, 252, 0) -- 1415
		) -- 1415
	end -- 1415
	self:drawLetterbox( -- 1418
		uiInkDraw, -- 1418
		w, -- 1418
		h, -- 1418
		42, -- 1418
		0.92 -- 1418
	) -- 1418
end -- 1208
function WellMuseumPlugin.prototype.renderE02MuseumHall(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, w, h, lampTurnProg, inLampTurn) -- 1424
	local floorY = 148 -- 1435
	local wallTopY = h - 86 -- 1436
	local halfW = w * 0.5 -- 1437
	local camMin = math.min(____exports.MUSEUM_HALL_WIDTH * 0.5, halfW - 40) -- 1438
	local camMax = math.max(____exports.MUSEUM_HALL_WIDTH * 0.5, ____exports.MUSEUM_HALL_WIDTH - halfW + 40) -- 1439
	local camX = clamp(self.hallCamX, camMin, camMax) -- 1440
	local function toScreenX(hx) -- 1441
		return halfW + (hx - camX) -- 1441
	end -- 1441
	fillVGradRect( -- 1444
		uiDraw, -- 1444
		0, -- 1444
		floorY, -- 1444
		w, -- 1444
		h - floorY, -- 1444
		Color(26, 31, 38, 255), -- 1444
		Color(16, 20, 26, 255) -- 1444
	) -- 1444
	fillVGradRect( -- 1445
		uiDraw, -- 1445
		0, -- 1445
		0, -- 1445
		w, -- 1445
		floorY, -- 1445
		Color(14, 17, 22, 255), -- 1445
		Color(32, 37, 45, 255) -- 1445
	) -- 1445
	local bgW = math.max(w * 1.18, ____exports.MUSEUM_HALL_WIDTH + 200) -- 1446
	local bgH = h -- 1447
	local bgCenterX = toScreenX(____exports.MUSEUM_HALL_WIDTH * 0.5) -- 1448
	local paintedHall = uiArt:tryPlacePath( -- 1449
		"assets/art/bg_museum_hall.png", -- 1450
		"fe06_museum_hall_bg", -- 1451
		bgCenterX, -- 1452
		h * 0.5, -- 1453
		bgW, -- 1454
		bgH, -- 1455
		{ -- 1456
			anchorX = 0.5, -- 1457
			anchorY = 0.5, -- 1458
			opacity = 1, -- 1459
			smooth = true, -- 1460
			layer = -6 -- 1461
		} -- 1461
	) -- 1461
	if not paintedHall then -- 1461
		uiDraw:drawRect( -- 1465
			Rect(0, wallTopY, w, h - wallTopY), -- 1465
			Color(11, 14, 19, 255) -- 1465
		) -- 1465
		uiDraw:drawSegment( -- 1466
			Vec2(0, floorY), -- 1466
			Vec2(w, floorY), -- 1466
			2, -- 1466
			Color(76, 86, 98, 220) -- 1466
		) -- 1466
	end -- 1466
	local plaqueWorldX = self.caseX <= 260 and 108 or 180 -- 1470
	local plaqueX = toScreenX(plaqueWorldX) -- 1471
	if plaqueX > -240 and plaqueX < w + 240 then -- 1471
		local pw = 286 -- 1473
		local ph = 112 -- 1474
		local py = floorY + 146 -- 1475
		drawSilkVeil( -- 1476
			uiDraw, -- 1476
			uiArt, -- 1476
			"fe06_plaque_veil", -- 1476
			plaqueX, -- 1476
			py + ph * 0.5, -- 1476
			pw, -- 1476
			ph, -- 1476
			PALETTE.inkVoid, -- 1476
			0.62, -- 1476
			0 -- 1476
		) -- 1476
		fillRadialGlow( -- 1477
			uiGlow, -- 1477
			plaqueX, -- 1477
			wallTopY - 8, -- 1477
			150, -- 1477
			120, -- 1477
			Color(224, 232, 240, 38), -- 1477
			Color(180, 196, 214, 0), -- 1477
			14 -- 1477
		) -- 1477
		ctx.texts:put( -- 1478
			"sm", -- 1479
			"海防抗战纪念展厅", -- 1480
			plaqueX, -- 1481
			py + 72, -- 1482
			toColor(PALETTE.textBright), -- 1483
			0.5, -- 1484
			0.5, -- 1485
			"Center", -- 1486
			2, -- 1487
			0.9 -- 1488
		) -- 1488
		ctx.texts:put( -- 1490
			"xs", -- 1491
			"温州宁村 · 守望史迹陈列", -- 1492
			plaqueX, -- 1493
			py + 38, -- 1494
			toColor(PALETTE.textMid), -- 1495
			0.5, -- 1496
			0.5, -- 1497
			"Center", -- 1498
			1, -- 1499
			0.8 -- 1500
		) -- 1500
	end -- 1500
	local caseSx = toScreenX(self.caseX) -- 1505
	if caseSx > -260 and caseSx < w + 260 then -- 1505
		local pedW = 148 -- 1507
		local pedH = 92 -- 1508
		local glassH = 128 -- 1509
		if not paintedHall then -- 1509
			uiDraw:drawRect( -- 1511
				Rect(caseSx - pedW * 0.5, floorY, pedW, pedH), -- 1511
				Color(22, 26, 33, 252), -- 1511
				1.2, -- 1511
				Color(96, 106, 118, 185) -- 1511
			) -- 1511
			uiDraw:drawRect( -- 1512
				Rect(caseSx - pedW * 0.46, floorY + pedH, pedW * 0.92, glassH), -- 1512
				Color(16, 22, 30, 165), -- 1512
				1.4, -- 1512
				Color(180, 196, 214, 195) -- 1512
			) -- 1512
		end -- 1512
		uiArt:tryPlace( -- 1515
			"prop_compass", -- 1515
			"fe06_hall_compass", -- 1515
			caseSx - 6, -- 1515
			floorY + pedH + 18, -- 1515
			32, -- 1515
			32, -- 1515
			{opacity = 0.96, layer = 2} -- 1515
		) -- 1515
		uiArt:tryPlacePath( -- 1519
			"assets/art/cutscene_cuff_rig.clip|cuff_zhou_open", -- 1519
			"fe06_hall_cuff_relic", -- 1519
			caseSx + 14, -- 1519
			floorY + pedH + 14, -- 1519
			58, -- 1519
			26, -- 1519
			{ -- 1519
				anchorX = 0.5, -- 1520
				anchorY = 0.5, -- 1521
				angle = -8, -- 1522
				opacity = 0.34, -- 1523
				smooth = true, -- 1524
				layer = 1 -- 1525
			} -- 1525
		) -- 1525
		fillGradQuad( -- 1527
			uiInkDraw, -- 1528
			caseSx - 28, -- 1529
			floorY + pedH + glassH - 4, -- 1529
			Color(230, 240, 252, 36), -- 1529
			caseSx + 12, -- 1530
			floorY + pedH + glassH - 4, -- 1530
			Color(242, 248, 255, 62), -- 1530
			caseSx - 12, -- 1531
			floorY + pedH + 4, -- 1531
			Color(230, 240, 252, 14), -- 1531
			caseSx - 48, -- 1532
			floorY + pedH + 4, -- 1532
			Color(230, 240, 252, 0) -- 1532
		) -- 1532
		fillRadialGlow( -- 1534
			uiGlow, -- 1534
			caseSx, -- 1534
			floorY + pedH + glassH - 12, -- 1534
			86, -- 1534
			128, -- 1534
			Color(224, 236, 250, 52), -- 1534
			Color(168, 192, 220, 0), -- 1534
			16 -- 1534
		) -- 1534
	end -- 1534
	local lampSx = toScreenX(self.lampX) -- 1538
	local winSx = toScreenX(self.lampX + 108) -- 1539
	local reflectK = inLampTurn and smoothstep(____exports.MUSEUM_TIMINGS.lampReflectStart, 2.35, self.lampElapsed) or 0 -- 1540
	if winSx > -260 and winSx < w + 260 then -- 1540
		local winW = 204 -- 1545
		local winH = 312 -- 1546
		local winX = winSx - winW * 0.5 -- 1547
		local winY = floorY + 38 -- 1548
		if not paintedHall then -- 1548
			fillVGradRect( -- 1550
				uiDraw, -- 1550
				winX, -- 1550
				winY, -- 1550
				winW, -- 1550
				winH, -- 1550
				Color(54, 68, 92, 255), -- 1550
				Color(30, 44, 70, 255) -- 1550
			) -- 1550
			uiInkDraw:drawRect( -- 1551
				Rect(winX, winY, winW, winH), -- 1551
				Color(0, 0, 0, 0), -- 1551
				3, -- 1551
				Color(68, 76, 88, 245) -- 1551
			) -- 1551
		end -- 1551
		if reflectK > 0.02 then -- 1551
			uiArt:tryPlace( -- 1556
				"bgFar_prologue", -- 1556
				"fe06_window_courtyard", -- 1556
				winSx, -- 1556
				winY + 26, -- 1556
				winW - 8, -- 1556
				winH - 52, -- 1556
				{ -- 1556
					opacity = reflectK * 0.52, -- 1557
					color = Color(242, 222, 188, 255), -- 1558
					layer = 1 -- 1559
				} -- 1559
			) -- 1559
			fillRadialGlow( -- 1561
				uiGlow, -- 1561
				winSx, -- 1561
				winY + winH * 0.48, -- 1561
				136, -- 1561
				152, -- 1561
				Color( -- 1561
					248, -- 1561
					220, -- 1561
					170, -- 1561
					math.floor(98 * reflectK + 0.5) -- 1561
				), -- 1561
				Color(214, 174, 112, 0), -- 1561
				18 -- 1561
			) -- 1561
		end -- 1561
		local aimDir = -0.65 + lampTurnProg * 1.48 -- 1565
		local lampH = 192 -- 1566
		local lampW = lampH * (236 / 360) -- 1567
		local headX = lampSx + 18 + math.sin(aimDir) * 20 -- 1568
		local headY = floorY + lampH - 34 + math.cos(aimDir) * 10 -- 1569
		if not uiArt:tryPlacePath( -- 1569
			"assets/art/cutscene_well_museum.clip|museum_brass_lamp", -- 1571
			"fe06_museum_brass_lamp", -- 1572
			lampSx, -- 1573
			floorY, -- 1574
			lampW, -- 1575
			lampH, -- 1576
			{ -- 1577
				anchorX = 0.5, -- 1578
				anchorY = 0, -- 1579
				angle = 0, -- 1580
				opacity = 0.98, -- 1581
				smooth = true, -- 1582
				layer = 4 -- 1583
			} -- 1583
		) then -- 1583
			uiDraw:drawRect( -- 1586
				Rect(lampSx - 17, floorY, 34, 96), -- 1586
				Color(34, 39, 48, 250) -- 1586
			) -- 1586
		end -- 1586
		local beamLen = 138 + lampTurnProg * 86 -- 1590
		local bxEnd = headX + math.sin(aimDir) * beamLen -- 1591
		local byEnd = headY + math.cos(aimDir) * 28 -- 1592
		local perpX = -math.cos(aimDir) * 18 -- 1593
		local perpY = math.sin(aimDir) * 34 -- 1594
		fillGradQuad( -- 1595
			uiGlow, -- 1596
			headX, -- 1597
			headY - 4, -- 1597
			Color( -- 1597
				246, -- 1597
				224, -- 1597
				178, -- 1597
				math.floor(68 + 46 * lampTurnProg + 0.5) -- 1597
			), -- 1597
			headX, -- 1598
			headY + 4, -- 1598
			Color( -- 1598
				246, -- 1598
				224, -- 1598
				178, -- 1598
				math.floor(68 + 46 * lampTurnProg + 0.5) -- 1598
			), -- 1598
			bxEnd + perpX, -- 1599
			byEnd + perpY + 34, -- 1599
			Color(238, 206, 148, 0), -- 1599
			bxEnd - perpX, -- 1600
			byEnd - perpY - 22, -- 1600
			Color(238, 206, 148, 0) -- 1600
		) -- 1600
		fillRadialGlow( -- 1602
			uiGlow, -- 1602
			headX, -- 1602
			headY, -- 1602
			38, -- 1602
			38, -- 1602
			Color(248, 228, 186, 82), -- 1602
			Color(224, 194, 140, 0), -- 1602
			14 -- 1602
		) -- 1602
	end -- 1602
	local playerSx = toScreenX(self.hallWalkX) -- 1606
	local moving = not inLampTurn and self.hallMoving -- 1607
	local slot = moving and "soldier_run" or "soldier_idle" -- 1608
	local frame = moving and math.floor(self.hallWalkAnim) or 0 -- 1609
	local charH = math.floor(192 * math.max( -- 1610
		0.75, -- 1610
		math.min(1.25, h / 720) -- 1610
	) + 0.5) -- 1610
	local charW = math.floor(charH * 0.45 + 0.5) -- 1611
	uiDraw:drawEllipse( -- 1613
		Vec2(playerSx, floorY + 2), -- 1613
		34, -- 1613
		6.5, -- 1613
		Color(6, 8, 12, 178) -- 1613
	) -- 1613
	uiDraw:drawEllipse( -- 1614
		Vec2(playerSx, floorY - 14), -- 1614
		24, -- 1614
		4.5, -- 1614
		Color(16, 20, 28, 62) -- 1614
	) -- 1614
	local pose = {facing = self.hallFacing, frame = frame, layer = 3} -- 1615
	local running = moving and uiArt:tryPlaceRun( -- 1620
		"soldier", -- 1620
		"fe06_museum_zhoushu", -- 1620
		playerSx, -- 1620
		floorY + 2, -- 1620
		charW, -- 1621
		charH, -- 1621
		self.hallWalkAnim / 4, -- 1621
		pose -- 1621
	) -- 1621
	if not running and not uiArt:tryPlace( -- 1621
		slot, -- 1622
		"fe06_museum_zhoushu", -- 1622
		playerSx, -- 1622
		floorY + 2, -- 1622
		charW, -- 1622
		charH, -- 1622
		pose -- 1622
	) then -- 1622
		uiDraw:drawRect( -- 1624
			Rect(playerSx - 20, floorY + 2, 40, charH * 0.84), -- 1624
			toColor(CUFF_PALETTE.indigoBase) -- 1624
		) -- 1624
		uiDraw:drawCircle( -- 1625
			Vec2(playerSx, floorY + charH * 0.92), -- 1625
			16, -- 1625
			Color(66, 73, 76, 255) -- 1625
		) -- 1625
	end -- 1625
	if self.holstered and not inLampTurn and math.abs(self.hallWalkX - self.caseX) <= 130 then -- 1625
		local subA = clamp01(1 - math.abs(self.hallWalkX - self.caseX) / 145) * 0.86 -- 1630
		ctx.texts:put( -- 1631
			"xs", -- 1632
			"已收起随身器物", -- 1633
			caseSx, -- 1634
			floorY + 252, -- 1635
			toColor(PALETTE.textMid), -- 1636
			0.5, -- 1637
			0.5, -- 1638
			"Center", -- 1639
			0.9, -- 1640
			subA -- 1641
		) -- 1641
	end -- 1641
	if self.childEchoVisualT > 0 then -- 1641
		local echoK = 1 - clamp01(self.childEchoVisualT / 2.1) -- 1647
		local ex = math.min( -- 1648
			w - 110, -- 1648
			toScreenX(self.caseX + 310) -- 1648
		) -- 1648
		local ey = floorY + 32 -- 1649
		local ea = math.floor(math.sin(echoK * math.pi) * 165 + 0.5) -- 1650
		drawCircleRing( -- 1651
			uiInkDraw, -- 1651
			ex, -- 1651
			ey, -- 1651
			14 + echoK * 46, -- 1651
			Color(0, 0, 0, 0), -- 1651
			1.1, -- 1651
			Color(224, 214, 194, ea), -- 1651
			28 -- 1651
		) -- 1651
		drawCircleRing( -- 1652
			uiInkDraw, -- 1652
			ex, -- 1652
			ey, -- 1652
			8 + echoK * 28, -- 1652
			Color(0, 0, 0, 0), -- 1652
			0.9, -- 1652
			Color( -- 1652
				224, -- 1652
				214, -- 1652
				194, -- 1652
				math.floor(ea * 0.7 + 0.5) -- 1652
			), -- 1652
			24 -- 1652
		) -- 1652
		ctx.texts:put( -- 1653
			"xs", -- 1654
			"（远方传来轻快的孩童脚步声）", -- 1655
			w * 0.5, -- 1656
			84, -- 1657
			toColor(PALETTE.textMid), -- 1658
			0.5, -- 1659
			0.5, -- 1660
			"Center", -- 1661
			1, -- 1662
			math.sin(echoK * math.pi) * 0.85 -- 1663
		) -- 1663
	end -- 1663
	if not inLampTurn then -- 1663
		local fadeIn = smoothstep(0, ____exports.MUSEUM_TIMINGS.hallIntroFadeIn, self.hallIntroElapsed) -- 1669
		local fadeOut = 1 - smoothstep(____exports.MUSEUM_TIMINGS.hallIntroFadeIn + ____exports.MUSEUM_TIMINGS.hallIntroHold, ____exports.MUSEUM_TIMINGS.hallIntroFadeIn + ____exports.MUSEUM_TIMINGS.hallIntroHold + ____exports.MUSEUM_TIMINGS.hallIntroFadeOut, self.hallIntroElapsed) -- 1670
		local introA = fadeIn * fadeOut -- 1675
		if introA > 0.02 then -- 1675
			drawSilkVeil( -- 1677
				uiDraw, -- 1677
				uiArt, -- 1677
				"fe06_hall_intro_veil", -- 1677
				w * 0.5, -- 1677
				h - 104, -- 1677
				480, -- 1677
				74, -- 1677
				PALETTE.inkVoid, -- 1677
				0.78 * introA, -- 1677
				1 -- 1677
			) -- 1677
			drawHairline( -- 1678
				uiInkDraw, -- 1678
				uiArt, -- 1678
				"fe06_hall_intro_line", -- 1678
				w * 0.5, -- 1678
				h - 106, -- 1678
				260, -- 1678
				PALETTE.silkLine, -- 1678
				0.45 * introA, -- 1678
				false, -- 1678
				4 -- 1678
			) -- 1678
			ctx.texts:put( -- 1679
				"md", -- 1679
				____exports.MUSEUM_HALL_TITLE, -- 1679
				w * 0.5, -- 1679
				h - 88, -- 1679
				toColor(PALETTE.textBright), -- 1679
				0.5, -- 1679
				0.5, -- 1679
				"Center", -- 1679
				1.8, -- 1679
				introA -- 1679
			) -- 1679
			ctx.texts:put( -- 1680
				"xs", -- 1680
				____exports.MUSEUM_HALL_SUBTITLE, -- 1680
				w * 0.5, -- 1680
				h - 122, -- 1680
				toColor(PALETTE.amberCore), -- 1680
				0.5, -- 1680
				0.5, -- 1680
				"Center", -- 1680
				1.2, -- 1680
				introA * 0.88 -- 1680
			) -- 1680
		end -- 1680
	end -- 1680
	local p = ctx.p -- 1686
	local live = not ctx.view.isRehearsal and p.room.key == "museum" -- 1687
	local function putPoint(id, x, y, label, ready) -- 1688
		if x < 14 or x > w - 14 or y > h - 36 then -- 1688
			return -- 1689
		end -- 1689
		drawInteractionDiamond(uiInkDraw, x, y, ready) -- 1690
		if not ready then -- 1690
			return -- 1691
		end -- 1691
		local cx = math.max( -- 1692
			112, -- 1692
			math.min(w - 112, x) -- 1692
		) -- 1692
		drawSilkVeil( -- 1693
			uiDraw, -- 1693
			uiArt, -- 1693
			id, -- 1693
			cx, -- 1693
			y + 26, -- 1693
			200, -- 1693
			28, -- 1693
			PALETTE.panelBg, -- 1693
			0.84, -- 1693
			6 -- 1693
		) -- 1693
		local hint = getActiveTarget():adaptHintSentence("[E] " .. label, ctx.input.inputMode, ctx.input.gamepadLayout) -- 1694
		ctx.texts:put( -- 1695
			"xs", -- 1695
			hint, -- 1695
			cx, -- 1695
			y + 26, -- 1695
			toColor(PALETTE.textBright), -- 1695
			0.5, -- 1695
			0.5, -- 1695
			"Center", -- 1695
			0.9, -- 1695
			0.96 -- 1695
		) -- 1695
	end -- 1688
	if live and (p.phase == "museum-cabinet" or p.phase == "museum-return" and self.lampElapsed >= 1.15) then -- 1688
		putPoint( -- 1698
			"fe06_case_marker", -- 1698
			caseSx, -- 1698
			floorY + 229, -- 1698
			p.phase == "museum-return" and "轻敲两下" or "收起随身器物", -- 1698
			self.hallWalkX <= self.caseX + 60 -- 1699
		) -- 1699
	end -- 1699
	if not inLampTurn and (not live or p.phase == "museum-hall" or p.phase == "museum-lamp") then -- 1699
		local ____opt_23 = p.room.story -- 1699
		local ____opt_21 = ____opt_23 and ____opt_23.museum -- 1699
		local hallX = ____opt_21 and ____opt_21.hallX -- 1702
		if live and p.phase == "museum-hall" and hallX ~= nil and not self.nearLamp then -- 1702
			putPoint( -- 1704
				"fe06_hall_marker", -- 1704
				toScreenX(hallX), -- 1704
				floorY + 100, -- 1704
				"循着脚步去西窗", -- 1704
				p.player.x >= p.ox + hallX -- 1704
			) -- 1704
		end -- 1704
		putPoint( -- 1706
			"fe06_lamp_marker", -- 1706
			lampSx, -- 1706
			floorY + 205, -- 1706
			"转动西窗灯", -- 1706
			self.nearLamp -- 1706
		) -- 1706
	end -- 1706
	if inLampTurn and self.lampElapsed >= ____exports.MUSEUM_TIMINGS.lampLineAt then -- 1706
		local lineA = smoothstep(____exports.MUSEUM_TIMINGS.lampLineAt, ____exports.MUSEUM_TIMINGS.lampLineAt + 0.45, self.lampElapsed) * (1 - smoothstep(____exports.MUSEUM_TIMINGS.lampTurnDuration - 0.35, ____exports.MUSEUM_TIMINGS.lampTurnDuration, self.lampElapsed)) -- 1711
		if lineA > 0.02 then -- 1711
			drawSilkVeil( -- 1714
				uiDraw, -- 1714
				uiArt, -- 1714
				"fe06_dawn_line_veil", -- 1714
				w * 0.5, -- 1714
				86, -- 1714
				440, -- 1714
				50, -- 1714
				PALETTE.inkVoid, -- 1714
				0.84 * lineA, -- 1714
				1 -- 1714
			) -- 1714
			ctx.texts:put( -- 1715
				"md", -- 1716
				____exports.MUSEUM_LINE_DAWN, -- 1716
				w * 0.5, -- 1718
				86, -- 1719
				toColor(PALETTE.amberCore), -- 1720
				0.5, -- 1721
				0.5, -- 1722
				"Center", -- 1723
				1.6, -- 1724
				lineA -- 1725
			) -- 1725
		end -- 1725
	end -- 1725
	if self.knock1VisualT > 0 then -- 1725
		local k1 = 1 - clamp01(self.knock1VisualT / 0.85) -- 1731
		local k1A = math.floor((1 - k1) * 205 + 0.5) -- 1732
		drawCircleRing( -- 1733
			uiInkDraw, -- 1733
			winSx, -- 1733
			floorY + 148, -- 1733
			12 + k1 * 64, -- 1733
			Color(0, 0, 0, 0), -- 1733
			1.6, -- 1733
			Color(242, 232, 206, k1A), -- 1733
			28 -- 1733
		) -- 1733
		drawCircleRing( -- 1734
			uiInkDraw, -- 1734
			winSx, -- 1734
			floorY + 148, -- 1734
			6 + k1 * 34, -- 1734
			Color(0, 0, 0, 0), -- 1734
			1.1, -- 1734
			Color( -- 1734
				242, -- 1734
				232, -- 1734
				206, -- 1734
				math.floor(k1A * 0.72 + 0.5) -- 1734
			), -- 1734
			24 -- 1734
		) -- 1734
	end -- 1734
	self:drawLetterbox( -- 1737
		uiInkDraw, -- 1737
		w, -- 1737
		h, -- 1737
		38, -- 1737
		0.9 -- 1737
	) -- 1737
end -- 1424
function WellMuseumPlugin.prototype.renderE02ReturnCabinet(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, w, h) -- 1743
	local t = self.returnElapsed -- 1752
	local fadeOut = 1 - smoothstep(____exports.MUSEUM_TIMINGS.returnFadeOutAt, ____exports.MUSEUM_TIMINGS.returnCabinetDuration, t) -- 1753
	uiDraw:drawRect( -- 1756
		Rect(0, 0, w, h), -- 1756
		Color( -- 1756
			7, -- 1756
			9, -- 1756
			13, -- 1756
			math.floor(252 * fadeOut + 0.5) -- 1756
		) -- 1756
	) -- 1756
	if t < ____exports.MUSEUM_TIMINGS.returnKnock2At then -- 1756
		self:drawLetterbox( -- 1759
			uiInkDraw, -- 1759
			w, -- 1759
			h, -- 1759
			42, -- 1759
			0.95 * fadeOut -- 1759
		) -- 1759
		return -- 1760
	end -- 1760
	local revealK = smoothstep(____exports.MUSEUM_TIMINGS.returnKnock2At, ____exports.MUSEUM_TIMINGS.returnKnock2At + 0.34, t) * fadeOut -- 1764
	local barH = 42 -- 1765
	local by = barH -- 1766
	local boxH = math.max(120, h - barH * 2) -- 1767
	fillVGradRect( -- 1769
		uiDraw, -- 1770
		0, -- 1771
		by, -- 1772
		w, -- 1773
		boxH, -- 1774
		Color( -- 1775
			12, -- 1775
			11, -- 1775
			16, -- 1775
			math.floor(248 * revealK + 0.5) -- 1775
		), -- 1775
		Color( -- 1776
			22, -- 1776
			22, -- 1776
			28, -- 1776
			math.floor(248 * revealK + 0.5) -- 1776
		) -- 1776
	) -- 1776
	local cabEdgeX = w * 0.58 -- 1778
	uiArt:tryPlacePath( -- 1779
		"assets/art/tex_diorama_ming.clip|ming_timber", -- 1780
		"fe06_return_cab_wood", -- 1781
		cabEdgeX + (w - cabEdgeX) * 0.5, -- 1782
		by + boxH * 0.5, -- 1783
		math.max(12, w - cabEdgeX), -- 1784
		boxH, -- 1785
		{ -- 1786
			color = Color(110, 90, 74, 255), -- 1787
			opacity = 0.94 * revealK, -- 1788
			smooth = true, -- 1789
			layer = 1 -- 1790
		} -- 1790
	) -- 1790
	uiArt:tryPlacePath( -- 1793
		"assets/art/cutscene_well_museum.clip|prologue_cabinet_doors", -- 1794
		"fe06_return_cab_door", -- 1795
		cabEdgeX + 110, -- 1796
		by + boxH * 0.5, -- 1797
		340, -- 1798
		boxH * 0.92, -- 1799
		{ -- 1800
			anchorX = 0.5, -- 1801
			anchorY = 0.5, -- 1802
			color = Color(138, 120, 102, 255), -- 1803
			opacity = 0.85 * revealK, -- 1804
			smooth = true, -- 1805
			layer = 2 -- 1806
		} -- 1806
	) -- 1806
	uiDraw:drawSegment( -- 1809
		Vec2(cabEdgeX, by), -- 1809
		Vec2(cabEdgeX, by + boxH), -- 1809
		2.4, -- 1809
		Color( -- 1809
			128, -- 1809
			102, -- 1809
			76, -- 1809
			math.floor(210 * revealK + 0.5) -- 1809
		) -- 1809
	) -- 1809
	fillHGradRect( -- 1810
		uiGlow, -- 1811
		cabEdgeX - 68, -- 1812
		by + 24, -- 1813
		68, -- 1814
		boxH - 48, -- 1815
		Color(168, 188, 210, 0), -- 1816
		Color( -- 1817
			186, -- 1817
			206, -- 1817
			226, -- 1817
			math.floor(48 * revealK + 0.5) -- 1817
		) -- 1817
	) -- 1817
	if self.knock2VisualT > 0 then -- 1817
		local k2 = 1 - clamp01(self.knock2VisualT / 0.9) -- 1822
		local k2A = math.floor((1 - k2) * 185 * fadeOut + 0.5) -- 1823
		fillRadialGlow( -- 1824
			uiGlow, -- 1824
			cabEdgeX + 6, -- 1824
			by + boxH * 0.5, -- 1824
			26 + k2 * 52, -- 1824
			26 + k2 * 52, -- 1824
			Color( -- 1824
				238, -- 1824
				224, -- 1824
				194, -- 1824
				math.floor(k2A * 0.42 + 0.5) -- 1824
			), -- 1824
			Color(238, 224, 194, 0), -- 1824
			16 -- 1824
		) -- 1824
		drawCircleRing( -- 1825
			uiInkDraw, -- 1825
			cabEdgeX + 8, -- 1825
			by + boxH * 0.5, -- 1825
			12 + k2 * 54, -- 1825
			Color(0, 0, 0, 0), -- 1825
			1.3, -- 1825
			Color(232, 220, 196, k2A), -- 1825
			28 -- 1825
		) -- 1825
	end -- 1825
	local extendK = smoothstep(____exports.MUSEUM_TIMINGS.returnKnock2At + 0.08, ____exports.MUSEUM_TIMINGS.returnKnock2At + 1.05, t) -- 1829
	local wristX = w * 0.14 + extendK * (cabEdgeX - w * 0.24) -- 1830
	local wristY = by + boxH * 0.5 -- 1831
	drawPatchedCuff(uiInkDraw, uiGlow, { -- 1832
		wristX = wristX, -- 1833
		wristY = wristY, -- 1834
		angleRad = -0.04 * (1 - extendK), -- 1835
		scale = 1.18, -- 1836
		pose = "reach", -- 1837
		opacity = revealK, -- 1838
		stitchHighlight = 0.48 + 0.22 * extendK, -- 1839
		cuffPullBack = 0.06, -- 1840
		warmth = 0.16, -- 1841
		uiArt = uiArt, -- 1842
		instanceKey = "fe06_return_zhou_cuff", -- 1843
		layer = 4 -- 1844
	}) -- 1844
	local tipA = smoothstep(____exports.MUSEUM_TIMINGS.returnKnock2At + 0.45, ____exports.MUSEUM_TIMINGS.returnKnock2At + 0.95, t) * fadeOut -- 1847
	if tipA > 0.03 then -- 1847
		drawSilkVeil( -- 1849
			uiDraw, -- 1849
			uiArt, -- 1849
			"fe06_return_veil", -- 1849
			w * 0.5, -- 1849
			barH + 34, -- 1849
			320, -- 1849
			32, -- 1849
			PALETTE.inkVoid, -- 1849
			0.72 * tipA, -- 1849
			6 -- 1849
		) -- 1849
		ctx.texts:put( -- 1850
			"xs", -- 1851
			"两声轻敲落回柜板 · 寻回小满", -- 1852
			w * 0.5, -- 1853
			barH + 34, -- 1854
			toColor(PALETTE.textMid), -- 1855
			0.5, -- 1856
			0.5, -- 1857
			"Center", -- 1858
			1.2, -- 1859
			tipA * 0.9 -- 1860
		) -- 1860
	end -- 1860
	self:drawLetterbox( -- 1864
		uiInkDraw, -- 1864
		w, -- 1864
		h, -- 1864
		barH, -- 1864
		0.95 * fadeOut -- 1864
	) -- 1864
end -- 1743
function WellMuseumPlugin.prototype.drawLetterbox(self, draw, w, h, barH, opacity) -- 1867
	local a = math.floor(244 * clamp01(opacity) + 0.5) -- 1868
	if a <= 2 then -- 1868
		return -- 1870
	end -- 1870
	draw:drawRect( -- 1872
		Rect(0, 0, w, barH), -- 1872
		Color(6, 8, 12, a) -- 1872
	) -- 1872
	draw:drawRect( -- 1873
		Rect(0, h - barH, w, barH), -- 1873
		Color(6, 8, 12, a) -- 1873
	) -- 1873
end -- 1867
function ____exports.createWellMuseumPlugin(contract) -- 1877
	return __TS__New(____exports.WellMuseumPlugin, contract) -- 1878
end -- 1877
return ____exports -- 1877