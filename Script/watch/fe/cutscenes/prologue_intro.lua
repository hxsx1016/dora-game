-- [ts]: prologue_intro.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 18
local Color = ____Dora.Color -- 18
local Rect = ____Dora.Rect -- 18
local Vec2 = ____Dora.Vec2 -- 18
local ____dialogues = require("Script.watch.dialogues") -- 19
local dialogueById = ____dialogues.dialogueById -- 19
local ____play = require("Script.watch.play") -- 20
local PROLOGUE_CABINET_X = ____play.PROLOGUE_CABINET_X -- 20
local ____cuff_shots = require("Script.watch.fe.cutscenes.cuff_shots") -- 23
local CUFF_PALETTE = ____cuff_shots.CUFF_PALETTE -- 23
local ____theme = require("Script.watch.fe.theme") -- 25
local PALETTE = ____theme.PALETTE -- 26
local fillGradQuad = ____theme.fillGradQuad -- 27
local fillHGradRect = ____theme.fillHGradRect -- 28
local fillRadialGlow = ____theme.fillRadialGlow -- 29
local fillVGradRect = ____theme.fillVGradRect -- 30
local toColor = ____theme.toColor -- 31
--- 与 fe-01（P03/P05/G05）同源的明代青布补线袖口配色口径（直接取自 cuff_shots.CUFF_PALETTE，确保四镜视觉严格一致）
____exports.CUFF_SHARED_SPEC = { -- 50
	indigoCloth = CUFF_PALETTE.indigoBase, -- 51
	indigoTrim = CUFF_PALETTE.hemEdge, -- 52
	mendStitch = CUFF_PALETTE.stitchThread, -- 53
	armWrapCloth = CUFF_PALETTE.armWrapLinen, -- 54
	stitchCount = 6 -- 55
} -- 55
____exports.PROLOGUE_TIMINGS = { -- 58
	p01Duration = 4, -- 59
	p02ShadowDuration = 2, -- 60
	p02EscapeDuration = 7.5, -- 61
	p02HiddenFadeOut = 0.28, -- 62
	p02HiddenLinger = 0.85, -- 63
	p04FlashDuration = 1, -- 64
	heartbeatMinHz = 1.15, -- 65
	heartbeatMaxHz = 2.75 -- 66
} -- 66
local PROLOGUE_AUDIO = { -- 69
	nightFire = "assets/audio/prologue/night_distant_fire.wav", -- 70
	bedCreak = "assets/audio/prologue/bed_creak.wav", -- 71
	doorCommotion = "assets/audio/prologue/door_commotion.wav", -- 72
	shadowStrike = "assets/audio/prologue/shadow_strike.wav", -- 73
	bowlRoll = "assets/audio/prologue/bowl_roll.wav", -- 74
	bowlHit = "assets/audio/prologue/bowl_hit.wav", -- 75
	heartbeat = "assets/audio/prologue/heartbeat.wav", -- 76
	cabinetShut = "assets/audio/prologue/cabinet_shut.wav", -- 77
	footstepsFade = "assets/audio/prologue/footsteps_fade.wav", -- 78
	distantGunflash = "assets/audio/prologue/distant_gunflash.wav" -- 79
} -- 79
local OPENING_ART = { -- 82
	curtain = "assets/art/slides/p01_01_curtain.png", -- 83
	bedside = "assets/art/slides/p01_02_hand.png", -- 84
	doorway = "assets/art/slides/p01_03_door.png", -- 85
	parents = "assets/art/slides/p02_01_shadows.png", -- 86
	raid = "assets/art/slides/p02_02_cut.png", -- 87
	bowlRoom = "assets/art/slides/p02_bowl_room.png", -- 88
	bowl = "assets/art/slides/p02_bowl_sprite.png", -- 89
	bowlContact = "assets/art/slides/p02_bowl_contact.png", -- 90
	bowlStop = "assets/art/slides/p02_04_bowl_stop.png" -- 91
} -- 91
local SHOT = { -- 94
	bedside = 1.2, -- 95
	bedPress = 1.44, -- 96
	doorway = 2, -- 97
	shadowCut = 0.65, -- 98
	floorCut = 0.99, -- 99
	bowlRoll = 1.02, -- 100
	bowlHit = 1.85, -- 101
	bowlStill = 1.96 -- 102
} -- 102
local function clamp01(v) -- 129
	return math.max( -- 130
		0, -- 130
		math.min(1, v) -- 130
	) -- 130
end -- 129
local function smoothstep(edge0, edge1, x) -- 133
	if edge1 <= edge0 then -- 133
		return x >= edge1 and 1 or 0 -- 135
	end -- 135
	local t = clamp01((x - edge0) / (edge1 - edge0)) -- 137
	return t * t * (3 - 2 * t) -- 138
end -- 133
local function asRecord(value) -- 141
	if value ~= nil and type(value) == "table" then -- 141
		return value -- 143
	end -- 143
	return nil -- 145
end -- 141
local function readNum(rec, key) -- 148
	if rec == nil then -- 148
		return nil -- 150
	end -- 150
	local v = rec[key] -- 152
	return type(v) == "number" and v or nil -- 153
end -- 148
____exports.PrologueIntroPlugin = __TS__Class() -- 156
local PrologueIntroPlugin = ____exports.PrologueIntroPlugin -- 156
PrologueIntroPlugin.name = "PrologueIntroPlugin" -- 156
function PrologueIntroPlugin.prototype.____constructor(self) -- 156
	self.id = "fe03-prologue-intro" -- 157
	self.stage = "idle" -- 159
	self.rehearsalActive = false -- 160
	self.rehearsalSequence = false -- 161
	self.stageElapsed = 0 -- 162
	self.stageDuration = 0 -- 163
	self.escapeDuration = ____exports.PROLOGUE_TIMINGS.p02EscapeDuration -- 166
	self.escapeRemaining = 0 -- 167
	self.escapePlayerX = 0 -- 168
	self.vignetteAlpha = 0 -- 169
	self.hiddenStartVignette = 0 -- 170
	self.heartbeatHz = 0 -- 171
	self.heartbeatPhase = 0 -- 172
	self.heartbeatBeatCount = 0 -- 173
	self.heartbeatPulse = 0 -- 174
	self.escapeRetryCount = 0 -- 175
	self.attemptSeq = 0 -- 176
	self.p04Active = false -- 179
	self.p04Elapsed = 0 -- 180
	self.p04FlashIntensity = 0 -- 181
	self.p04PostHintAlpha = 0 -- 182
	self.p04TriggeredOnce = false -- 183
	self.p04AnchorWorldX = 0 -- 184
	self.p04AnchorWorldY = 0 -- 185
	self.roomSessionId = 0 -- 187
	self.fireLoopActive = false -- 188
	self.lastRoomKey = "" -- 189
	self.enteredContractRehearsal = false -- 192
end -- 156
function PrologueIntroPlugin.prototype.onBindPlay(self, p, _view) -- 194
	self.roomSessionId = self.roomSessionId + 1 -- 195
	self.lastRoomKey = p.room.key -- 196
	self:clearTransientState(true) -- 197
	self:syncRuntimeHook() -- 198
end -- 194
function PrologueIntroPlugin.prototype.clearTransientState(self, clearRehearsal) -- 202
	if self.fireLoopActive and self.lastAudio ~= nil then -- 202
		self.lastAudio:stopLoop("fe03_night_fire", 0) -- 204
	end -- 204
	if clearRehearsal then -- 204
		self.rehearsalActive = false -- 207
		self.rehearsalSequence = false -- 208
		if self.enteredContractRehearsal and self.boundContract ~= nil then -- 208
			self.boundContract:exitRehearsal() -- 210
		end -- 210
		self.enteredContractRehearsal = false -- 212
	end -- 212
	self.stage = "idle" -- 214
	self.stageElapsed = 0 -- 215
	self.stageDuration = 0 -- 216
	self.escapeRemaining = 0 -- 217
	self.escapePlayerX = 0 -- 218
	self.vignetteAlpha = 0 -- 219
	self.hiddenStartVignette = 0 -- 220
	self.heartbeatHz = 0 -- 221
	self.heartbeatPhase = 0 -- 222
	self.heartbeatBeatCount = 0 -- 223
	self.heartbeatPulse = 0 -- 224
	self.escapeRetryCount = 0 -- 225
	self.p04Active = false -- 226
	self.p04Elapsed = 0 -- 227
	self.p04FlashIntensity = 0 -- 228
	self.p04PostHintAlpha = 0 -- 229
	self.p04TriggeredOnce = false -- 230
	self.fireLoopActive = false -- 231
	self.attemptSeq = self.attemptSeq + 1 -- 232
end -- 202
function PrologueIntroPlugin.prototype.syncRuntimeHook(self) -- 236
	local g = _G -- 237
	local ____temp_0 -- 238
	if g.package ~= nil then -- 238
		____temp_0 = g.package.loaded -- 238
	else -- 238
		____temp_0 = nil -- 238
	end -- 238
	local loaded = ____temp_0 -- 238
	if loaded == nil then -- 238
		return -- 240
	end -- 240
	local rawFe = loaded["watch.fe"] -- 242
	if rawFe ~= nil and type(rawFe) == "table" then -- 242
		local watchFe = rawFe -- 244
		if watchFe.prologue ~= self then -- 244
			watchFe.prologue = self -- 246
		end -- 246
		if self.boundContract == nil and watchFe.contract ~= nil and type(watchFe.contract) == "table" then -- 246
			self.boundContract = watchFe.contract -- 249
		end -- 249
	end -- 249
end -- 236
function PrologueIntroPlugin.prototype.startRehearsal(self, mode, escapeDuration, contract) -- 255
	self:clearTransientState(false) -- 256
	self.rehearsalActive = true -- 257
	self.rehearsalSequence = mode == "sequence" -- 258
	if contract ~= nil then -- 258
		self.boundContract = contract -- 260
	else -- 260
		self:syncRuntimeHook() -- 262
	end -- 262
	if self.boundContract ~= nil and not self.boundContract:isRehearsal() then -- 262
		self.boundContract:enterRehearsal("fe03-prologue") -- 265
		self.enteredContractRehearsal = true -- 266
	end -- 266
	self.escapeDuration = escapeDuration ~= nil and escapeDuration > 0.5 and escapeDuration or ____exports.PROLOGUE_TIMINGS.p02EscapeDuration -- 268
	if mode == "p01" or mode == "sequence" then -- 268
		self:enterStage("p01_wake", ____exports.PROLOGUE_TIMINGS.p01Duration) -- 273
	elseif mode == "p02" then -- 273
		self:enterStage("p02_shadow", ____exports.PROLOGUE_TIMINGS.p02ShadowDuration) -- 275
	elseif mode == "p02_escape" then -- 275
		self:enterEscapeFromDoorway(false) -- 277
	elseif mode == "p04" then -- 277
		self:triggerP04(0, 0) -- 279
	end -- 279
end -- 255
function PrologueIntroPlugin.prototype.stopRehearsal(self) -- 284
	self:clearTransientState(true) -- 285
end -- 284
function PrologueIntroPlugin.prototype.seekRehearsal(self, stage, seconds) -- 289
	local t = math.max(0, seconds) -- 290
	self.rehearsalActive = true -- 291
	self.rehearsalSequence = false -- 292
	if stage == "p01_wake" then -- 292
		self:enterStage("p01_wake", ____exports.PROLOGUE_TIMINGS.p01Duration) -- 294
		self.stageElapsed = math.min(____exports.PROLOGUE_TIMINGS.p01Duration, t) -- 295
		return -- 296
	end -- 296
	if stage == "p02_shadow" then -- 296
		self:enterStage("p02_shadow", ____exports.PROLOGUE_TIMINGS.p02ShadowDuration) -- 299
		self.stageElapsed = math.min(____exports.PROLOGUE_TIMINGS.p02ShadowDuration, t) -- 300
		return -- 301
	end -- 301
	if stage == "p02_escape" then -- 301
		self:enterEscapeFromDoorway(false) -- 304
		local clamped = math.min(self.escapeDuration, t) -- 305
		self.stageElapsed = clamped -- 306
		self.escapeRemaining = math.max(0, self.escapeDuration - clamped) -- 307
		local u = clamp01(1 - self.escapeRemaining / math.max(0.01, self.escapeDuration)) -- 308
		self.heartbeatHz = ____exports.PROLOGUE_TIMINGS.heartbeatMinHz + u * (____exports.PROLOGUE_TIMINGS.heartbeatMaxHz - ____exports.PROLOGUE_TIMINGS.heartbeatMinHz) -- 309
		self.vignetteAlpha = clamp01(0.14 + u * 0.56) -- 311
		return -- 312
	end -- 312
	if stage == "p02_hidden" then -- 312
		self:enterHiddenCabinet() -- 315
		self.stageElapsed = math.min(____exports.PROLOGUE_TIMINGS.p02HiddenLinger, t) -- 316
		local fadeK = clamp01(1 - self.stageElapsed / ____exports.PROLOGUE_TIMINGS.p02HiddenFadeOut) -- 317
		self.vignetteAlpha = self.stageElapsed >= ____exports.PROLOGUE_TIMINGS.p02HiddenFadeOut and 0 or self.hiddenStartVignette * fadeK -- 318
		return -- 321
	end -- 321
	if stage == "p04_flash" then -- 321
		self.stage = "idle" -- 324
		self:triggerP04(220, 0) -- 325
		self.p04Elapsed = math.min(____exports.PROLOGUE_TIMINGS.p04FlashDuration, t) -- 326
		self:recomputeP04Weights() -- 327
		return -- 328
	end -- 328
	self:clearTransientState(false) -- 330
end -- 289
function PrologueIntroPlugin.prototype.triggerCabinetEnter(self) -- 334
	if self.stage == "p02_escape" or self.stage == "p02_shadow" then -- 334
		self:enterHiddenCabinet() -- 336
	end -- 336
end -- 334
function PrologueIntroPlugin.prototype.retryEscape(self) -- 341
	self:enterEscapeFromDoorway(true) -- 342
end -- 341
function PrologueIntroPlugin.prototype.getSnapshot(self) -- 346
	local blocks = self.stage == "p01_wake" or self.stage == "p02_shadow" -- 347
	return { -- 348
		stage = self.stage, -- 349
		active = self.stage ~= "idle" or self.p04Active or self.p04PostHintAlpha > 0.01, -- 350
		isRehearsal = self.rehearsalActive, -- 351
		stageElapsed = self.stageElapsed, -- 352
		stageDuration = self.stageDuration, -- 353
		escapeRemaining = self.escapeRemaining, -- 354
		escapeDuration = self.escapeDuration, -- 355
		escapePlayerX = self.escapePlayerX, -- 356
		vignetteAlpha = self.vignetteAlpha, -- 357
		heartbeatHz = self.heartbeatHz, -- 358
		heartbeatBeatCount = self.heartbeatBeatCount, -- 359
		heartbeatPulse = self.heartbeatPulse, -- 360
		escapeRetryCount = self.escapeRetryCount, -- 361
		p04Active = self.p04Active, -- 362
		p04Elapsed = self.p04Elapsed, -- 363
		p04FlashIntensity = self.p04FlashIntensity, -- 364
		p04PostHintAlpha = self.p04PostHintAlpha, -- 365
		p04TriggeredOnce = self.p04TriggeredOnce, -- 366
		blocksPlayerControl = blocks, -- 367
		roomSessionId = self.roomSessionId -- 368
	} -- 368
end -- 346
function PrologueIntroPlugin.prototype.enterStage(self, next, duration) -- 372
	self.stage = next -- 373
	self.stageElapsed = 0 -- 374
	self.stageDuration = duration -- 375
	if next ~= "p02_escape" and next ~= "p02_hidden" then -- 375
		self.vignetteAlpha = 0 -- 377
		self.heartbeatHz = 0 -- 378
		self.heartbeatPulse = 0 -- 379
		self.heartbeatPhase = 0 -- 380
	end -- 380
end -- 372
function PrologueIntroPlugin.prototype.enterEscapeFromDoorway(self, isRetry) -- 384
	self.attemptSeq = self.attemptSeq + 1 -- 385
	self.stage = "p02_escape" -- 386
	self.stageElapsed = 0 -- 387
	self.stageDuration = self.escapeDuration -- 388
	self.escapeRemaining = self.escapeDuration -- 389
	self.escapePlayerX = 0 -- 390
	self.vignetteAlpha = 0 -- 392
	self.hiddenStartVignette = 0 -- 393
	self.heartbeatHz = 0 -- 394
	self.heartbeatPhase = 0 -- 395
	self.heartbeatBeatCount = 0 -- 396
	self.heartbeatPulse = 0 -- 397
	if isRetry then -- 397
		self.escapeRetryCount = self.escapeRetryCount + 1 -- 399
	end -- 399
end -- 384
function PrologueIntroPlugin.prototype.enterHiddenCabinet(self) -- 403
	self.hiddenStartVignette = self.vignetteAlpha > 0.01 and self.vignetteAlpha or 0.35 -- 404
	self.stage = "p02_hidden" -- 405
	self.stageElapsed = 0 -- 406
	self.stageDuration = ____exports.PROLOGUE_TIMINGS.p02HiddenLinger -- 407
	self.escapeRemaining = 0 -- 408
	self.escapePlayerX = 1 -- 409
	self.heartbeatHz = 0 -- 410
	self.heartbeatPulse = 0 -- 411
	self.heartbeatPhase = 0 -- 412
end -- 403
function PrologueIntroPlugin.prototype.triggerP04(self, anchorX, anchorY) -- 415
	self.p04Active = true -- 416
	self.p04Elapsed = 0 -- 417
	self.p04TriggeredOnce = true -- 418
	self.p04AnchorWorldX = anchorX -- 419
	self.p04AnchorWorldY = anchorY -- 420
	self:recomputeP04Weights() -- 421
end -- 415
function PrologueIntroPlugin.prototype.recomputeP04Weights(self) -- 424
	local t = self.p04Elapsed -- 425
	if t < 0.08 then -- 425
		self.p04FlashIntensity = clamp01(t / 0.08) -- 427
	elseif t < 0.55 then -- 427
		local k = (t - 0.08) / 0.47 -- 429
		local flicker = 0.86 + 0.14 * math.sin(t * 46) -- 430
		self.p04FlashIntensity = clamp01((1 - k * k) * flicker) -- 431
	else -- 431
		self.p04FlashIntensity = 0 -- 433
	end -- 433
	if t >= 0.18 then -- 433
		local reveal = smoothstep(0.18, 0.42, t) -- 436
		local settle = t > 0.55 and 0.42 + 0.43 * (1 - smoothstep(0.55, 0.95, t)) or 0.85 -- 437
		self.p04PostHintAlpha = math.max(self.p04PostHintAlpha, reveal * settle) -- 438
		if t > 0.55 then -- 438
			self.p04PostHintAlpha = 0.42 + 0.43 * (1 - smoothstep(0.55, 0.95, t)) -- 440
		end -- 440
	end -- 440
end -- 424
function PrologueIntroPlugin.prototype.cueKey(self, name) -- 445
	return (((("fe03:r" .. tostring(self.roomSessionId)) .. ":a") .. tostring(self.attemptSeq)) .. ":") .. name -- 446
end -- 445
function PrologueIntroPlugin.prototype.update(self, ctx) -- 449
	self.lastAudio = ctx.audio -- 450
	self:syncRuntimeHook() -- 451
	local p = ctx.p -- 452
	if self.lastRoomKey ~= "" and self.lastRoomKey ~= p.room.key then -- 452
		self:onBindPlay(p, ctx.view) -- 455
	end -- 455
	if ctx.paused or ctx.worldDt <= 0 then -- 455
		return -- 460
	end -- 460
	local dt = ctx.worldDt -- 463
	if not self.rehearsalActive then -- 463
		self:syncLiveBackendTriggers(ctx) -- 467
	end -- 467
	if self.stage == "p01_wake" then -- 467
		self:stepP01(ctx, dt) -- 472
	elseif self.stage == "p02_shadow" then -- 472
		self:stepP02Shadow(ctx, dt) -- 474
	elseif self.stage == "p02_escape" then -- 474
		self:stepP02Escape(ctx, dt) -- 476
	elseif self.stage == "p02_hidden" then -- 476
		self:stepP02Hidden(ctx, dt) -- 478
	end -- 478
	if self.p04Active then -- 478
		self:stepP04(ctx, dt) -- 483
	end -- 483
end -- 449
function PrologueIntroPlugin.prototype.syncLiveBackendTriggers(self, ctx) -- 487
	local p = ctx.p -- 488
	local pRec = asRecord(p) -- 489
	if p.room.key == "prologue" then -- 489
		local phase = p.phase -- 493
		if phase == "prologue-wake" and self.stage ~= "p01_wake" then -- 493
			self:enterStage("p01_wake", ____exports.PROLOGUE_TIMINGS.p01Duration) -- 495
		elseif phase == "prologue-shadow" and self.stage ~= "p02_shadow" then -- 495
			self:enterStage("p02_shadow", ____exports.PROLOGUE_TIMINGS.p02ShadowDuration) -- 497
		elseif phase == "prologue-escape" and self.stage ~= "p02_escape" then -- 497
			local dur = readNum(pRec, "escapeDuration") or ____exports.PROLOGUE_TIMINGS.p02EscapeDuration -- 499
			self.escapeDuration = math.max(0.5, dur) -- 500
			self:enterEscapeFromDoorway(false) -- 501
		elseif phase == "prologue-hide" and self.stage ~= "p02_hidden" then -- 501
			self:enterHiddenCabinet() -- 503
		elseif (phase == "prologue-wait" or phase == "prologue-give" or phase == "prologue-follow") and (self.stage == "p01_wake" or self.stage == "p02_shadow" or self.stage == "p02_escape" or self.stage == "p02_hidden") then -- 503
			self.stage = "idle" -- 511
			self.vignetteAlpha = 0 -- 512
			self.heartbeatHz = 0 -- 513
			self.heartbeatPulse = 0 -- 514
		end -- 514
	end -- 514
	local i = 0 -- 519
	do -- 519
		i = 0 -- 520
		while i < #ctx.events.rawEvents do -- 520
			local ev = ctx.events.rawEvents[i + 1] -- 521
			local ename = ev.name -- 522
			if ename == "prologueBeat" and ev.data.beat == "escapeRetry" and self.stage == "p02_escape" then -- 522
				self:retryEscape() -- 524
			elseif ename == "p04WallFlash" or ename == "wallPeekFlash" then -- 524
				if not self.p04TriggeredOnce and p.run.story.segments.p04_wall_flash ~= true then -- 524
					p.run.story.segments.p04_wall_flash = true -- 527
					self:triggerP04(p.player.x, p.player.y) -- 528
				end -- 528
			end -- 528
			i = i + 1 -- 520
		end -- 520
	end -- 520
	if not self.p04TriggeredOnce and p.run.story.segments.p04_wall_flash ~= true and not p.childMode and p.player.alive and p.partner.alive then -- 520
		local inPrologueCourtyard = p.room.key == "prologue" and p.phase == "prologue-follow" and p.player.x >= p.ox + 470 and p.player.x <= p.ox + 635 -- 535
		local inStreetWallRoot = p.room.key == "street" and p.player.x >= p.ox + 115 and p.player.x <= p.ox + 265 and self:hasAliveEnemy(p) -- 538
		local inS1WellRoot = p.room.key == "s1-crossroad" and p.player.x >= p.ox + 185 and p.player.x <= p.ox + 320 -- 541
		if inPrologueCourtyard or inStreetWallRoot or inS1WellRoot then -- 541
			p.run.story.segments.p04_wall_flash = true -- 544
			self:triggerP04(p.player.x, p.player.y) -- 545
		end -- 545
	end -- 545
end -- 487
function PrologueIntroPlugin.prototype.hasAliveEnemy(self, p) -- 550
	local i = 0 -- 551
	do -- 551
		i = 0 -- 552
		while i < #p.enemies do -- 552
			if p.enemies[i + 1].alive then -- 552
				return true -- 554
			end -- 554
			i = i + 1 -- 552
		end -- 552
	end -- 552
	return false -- 557
end -- 550
function PrologueIntroPlugin.prototype.stepP01(self, ctx, dt) -- 560
	self.stageElapsed = self.stageElapsed + dt -- 561
	local tick = ctx.p.ticks -- 562
	if not self.fireLoopActive then -- 562
		self.fireLoopActive = true -- 565
		ctx.audio:playLoop( -- 566
			"fe03_night_fire", -- 566
			"ambience", -- 566
			PROLOGUE_AUDIO.nightFire, -- 566
			0.34, -- 566
			tick -- 566
		) -- 566
	end -- 566
	if self.stageElapsed >= SHOT.bedPress then -- 566
		ctx.audio:playOnce( -- 570
			self:cueKey("p01_bed_press"), -- 571
			"sfx", -- 572
			PROLOGUE_AUDIO.bedCreak, -- 573
			0.68, -- 574
			"prologue:p01_bed_press", -- 575
			tick -- 576
		) -- 576
	end -- 576
	if self.stageElapsed >= ____exports.PROLOGUE_TIMINGS.p01Duration then -- 576
		if self.rehearsalSequence then -- 576
			self:enterStage("p02_shadow", ____exports.PROLOGUE_TIMINGS.p02ShadowDuration) -- 582
		elseif self.rehearsalActive then -- 582
			self.stageElapsed = ____exports.PROLOGUE_TIMINGS.p01Duration -- 584
			self.stage = "idle" -- 585
		else -- 585
			self.stageElapsed = ____exports.PROLOGUE_TIMINGS.p01Duration -- 588
		end -- 588
	end -- 588
end -- 560
function PrologueIntroPlugin.prototype.stepP02Shadow(self, ctx, dt) -- 593
	self.stageElapsed = self.stageElapsed + dt -- 594
	local tick = ctx.p.ticks -- 595
	if self.stageElapsed >= 0.08 then -- 595
		ctx.audio:playOnce( -- 598
			self:cueKey("p02_door_commotion"), -- 599
			"ambience", -- 600
			PROLOGUE_AUDIO.doorCommotion, -- 601
			0.62, -- 602
			"prologue:p02_commotion", -- 603
			tick -- 604
		) -- 604
	end -- 604
	if self.stageElapsed >= SHOT.shadowCut then -- 604
		ctx.audio:playOnce( -- 608
			self:cueKey("p02_shadow_strike"), -- 609
			"sfx", -- 610
			PROLOGUE_AUDIO.shadowStrike, -- 611
			0.85, -- 612
			"prologue:p02_shadow_cut", -- 613
			tick -- 614
		) -- 614
	end -- 614
	if self.stageElapsed >= SHOT.bowlRoll then -- 614
		ctx.audio:playOnce( -- 618
			self:cueKey("p02_bowl_roll"), -- 619
			"sfx", -- 620
			PROLOGUE_AUDIO.bowlRoll, -- 621
			0.76, -- 622
			"prologue:p02_bowl_roll", -- 623
			tick -- 624
		) -- 624
	end -- 624
	if self.stageElapsed >= SHOT.bowlHit then -- 624
		ctx.audio:playOnce( -- 628
			self:cueKey("p02_bowl_hit"), -- 629
			"sfx", -- 630
			PROLOGUE_AUDIO.bowlHit, -- 631
			0.9, -- 632
			"prologue:p02_bowl_hit", -- 633
			tick -- 634
		) -- 634
	end -- 634
	if self.stageElapsed >= ____exports.PROLOGUE_TIMINGS.p02ShadowDuration then -- 634
		if self.rehearsalActive then -- 634
			self:enterEscapeFromDoorway(false) -- 641
		else -- 641
			self.stageElapsed = ____exports.PROLOGUE_TIMINGS.p02ShadowDuration -- 644
		end -- 644
	end -- 644
end -- 593
function PrologueIntroPlugin.prototype.stepP02Escape(self, ctx, dt) -- 649
	self.stageElapsed = self.stageElapsed + dt -- 650
	local pRec = asRecord(ctx.p) -- 653
	local liveRemain = readNum(pRec, "escapeRemaining") -- 654
	if not self.rehearsalActive and liveRemain ~= nil then -- 654
		self.escapeRemaining = math.max(0, liveRemain) -- 656
	else -- 656
		self.escapeRemaining = math.max(0, self.escapeRemaining - dt) -- 658
	end -- 658
	if self.rehearsalActive then -- 658
		if ctx.input.moveX ~= 0 then -- 658
			self.escapePlayerX = clamp01(self.escapePlayerX + ctx.input.moveX * dt * 0.34) -- 664
		end -- 664
		if self.escapePlayerX >= 0.85 and ctx.input.interact.pressed or self.escapePlayerX >= 0.98 then -- 664
			self:enterHiddenCabinet() -- 667
			return -- 668
		end -- 668
	end -- 668
	if self.escapeRemaining <= 0 and (self.rehearsalActive or liveRemain == nil) then -- 668
		self:retryEscape() -- 674
		return -- 675
	end -- 675
	local urgency = clamp01(1 - self.escapeRemaining / math.max(0.01, self.escapeDuration)) -- 678
	self.heartbeatHz = ____exports.PROLOGUE_TIMINGS.heartbeatMinHz + urgency * (____exports.PROLOGUE_TIMINGS.heartbeatMaxHz - ____exports.PROLOGUE_TIMINGS.heartbeatMinHz) -- 679
	local prevCycle = math.floor(self.heartbeatPhase) -- 682
	self.heartbeatPhase = self.heartbeatPhase + dt * self.heartbeatHz -- 683
	local currCycle = math.floor(self.heartbeatPhase) -- 684
	if currCycle > prevCycle then -- 684
		self.heartbeatBeatCount = self.heartbeatBeatCount + 1 -- 686
		self.heartbeatPulse = 1 -- 687
		ctx.audio:playOnce( -- 688
			self:cueKey("p02_hb_" .. tostring(self.heartbeatBeatCount)), -- 689
			"sfx", -- 690
			PROLOGUE_AUDIO.heartbeat, -- 691
			0.44 + 0.48 * urgency, -- 692
			"prologue:p02_heartbeat:" .. tostring(self.heartbeatBeatCount), -- 693
			ctx.p.ticks -- 694
		) -- 694
	else -- 694
		local frac = self.heartbeatPhase - currCycle -- 698
		if frac >= 0.2 and frac <= 0.28 then -- 698
			self.heartbeatPulse = math.max(self.heartbeatPulse, 0.56) -- 700
		end -- 700
		self.heartbeatPulse = math.max(0, self.heartbeatPulse - dt * 3.8) -- 702
	end -- 702
	self.vignetteAlpha = clamp01(0.14 + urgency * 0.54 + self.heartbeatPulse * 0.16) -- 706
end -- 649
function PrologueIntroPlugin.prototype.stepP02Hidden(self, ctx, dt) -- 709
	self.stageElapsed = self.stageElapsed + dt -- 710
	local tick = ctx.p.ticks -- 711
	ctx.audio:playOnce( -- 713
		self:cueKey("p02_cabinet_shut"), -- 714
		"sfx", -- 715
		PROLOGUE_AUDIO.cabinetShut, -- 716
		0.78, -- 717
		"prologue:p02_cabinet_shut", -- 718
		tick -- 719
	) -- 719
	if self.stageElapsed >= ____exports.PROLOGUE_TIMINGS.p02HiddenFadeOut then -- 719
		self.vignetteAlpha = 0 -- 724
	else -- 724
		self.vignetteAlpha = self.hiddenStartVignette * (1 - self.stageElapsed / ____exports.PROLOGUE_TIMINGS.p02HiddenFadeOut) -- 726
	end -- 726
	self.heartbeatHz = 0 -- 729
	self.heartbeatPulse = 0 -- 730
	if self.stageElapsed >= 0.3 then -- 730
		ctx.audio:playOnce( -- 734
			self:cueKey("p02_footsteps_fade"), -- 735
			"sfx", -- 736
			PROLOGUE_AUDIO.footstepsFade, -- 737
			0.65, -- 738
			"prologue:p02_footsteps_fade", -- 739
			tick -- 740
		) -- 740
	end -- 740
	if self.stageElapsed >= ____exports.PROLOGUE_TIMINGS.p02HiddenLinger then -- 740
		self.stageElapsed = ____exports.PROLOGUE_TIMINGS.p02HiddenLinger -- 745
		self.vignetteAlpha = 0 -- 746
	end -- 746
end -- 709
function PrologueIntroPlugin.prototype.stepP04(self, ctx, dt) -- 750
	if self.p04Elapsed == 0 then -- 750
		ctx.audio:playOnce( -- 752
			self:cueKey("p04_gunflash"), -- 753
			"sfx", -- 754
			PROLOGUE_AUDIO.distantGunflash, -- 755
			0.78, -- 756
			"prologue:p04_gunflash", -- 757
			ctx.p.ticks -- 758
		) -- 758
	end -- 758
	self.p04Elapsed = self.p04Elapsed + dt -- 761
	self:recomputeP04Weights() -- 762
	if self.p04Elapsed >= ____exports.PROLOGUE_TIMINGS.p04FlashDuration then -- 762
		self.p04Elapsed = ____exports.PROLOGUE_TIMINGS.p04FlashDuration -- 764
		self.p04FlashIntensity = 0 -- 765
		self.p04Active = false -- 766
		self.p04PostHintAlpha = 0.42 -- 768
	end -- 768
end -- 750
function PrologueIntroPlugin.prototype.drawActorsOverlay(self, fgDraw, fgGlow, _worldArt, ctx) -- 773
	if self.stage == "p02_escape" and not self.rehearsalActive and ctx.p.room.key == "prologue" then -- 773
		local cam = ctx.cam -- 780
		local cabX = cam:sx(ctx.p.ox + PROLOGUE_CABINET_X + 18) -- 781
		local cabY = cam:sy(0, 0) -- 782
		local pulse = 0.65 + 0.35 * math.sin(self.stageElapsed * 6.5) -- 783
		local sway = math.sin(self.stageElapsed * 9) * cam:len(2.5) -- 784
		fillRadialGlow( -- 786
			fgGlow, -- 787
			cabX + sway, -- 788
			cabY + cam:len(34), -- 789
			cam:len(38), -- 790
			cam:len(46), -- 791
			Color( -- 792
				232, -- 792
				178, -- 792
				104, -- 792
				math.floor(68 * pulse + 0.5) -- 792
			), -- 792
			Color(186, 118, 56, 0), -- 793
			14 -- 794
		) -- 794
		fgDraw:drawSegment( -- 796
			Vec2( -- 797
				cabX + sway, -- 797
				cabY + cam:len(4) -- 797
			), -- 797
			Vec2( -- 798
				cabX + sway, -- 798
				cabY + cam:len(54) -- 798
			), -- 798
			2, -- 799
			Color( -- 800
				238, -- 800
				198, -- 800
				134, -- 800
				math.floor(165 * pulse + 0.5) -- 800
			) -- 800
		) -- 800
	end -- 800
	if not self.p04Active and self.p04PostHintAlpha <= 0.01 then -- 800
		return -- 804
	end -- 804
	self:drawP04WorldAction(fgDraw, fgGlow, ctx) -- 806
end -- 773
function PrologueIntroPlugin.prototype.drawCutsceneOverlay(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 810
	if self.stage == "p01_wake" then -- 810
		self:drawP01Wake(uiDraw, uiArt, ctx) -- 818
		return true -- 819
	end -- 819
	if self.stage == "p02_shadow" then -- 819
		self:drawP02ShadowAndBowl(uiDraw, uiArt, ctx) -- 822
		return true -- 823
	end -- 823
	if self.stage == "p02_escape" then -- 823
		self:drawP02EscapeVignette(uiDraw, uiInkDraw, uiGlow, ctx) -- 826
		return true -- 828
	end -- 828
	if self.stage == "p02_hidden" then -- 828
		self:drawP02HiddenCabinet(uiDraw, uiInkDraw, uiArt, ctx) -- 831
		return true -- 832
	end -- 832
	return false -- 834
end -- 810
function PrologueIntroPlugin.prototype.openingScale(self, w, h) -- 838
	return math.max((w + 2) / 480, (h + 2) / 270) -- 839
end -- 838
function PrologueIntroPlugin.prototype.placeOpeningPlate(self, art, path, key, w, h, zoom, panX, panY) -- 842
	if panX == nil then -- 842
		panX = 0 -- 844
	end -- 844
	if panY == nil then -- 844
		panY = 0 -- 844
	end -- 844
	local scale = self:openingScale(w, h) * zoom -- 846
	local pw = 480 * scale -- 847
	local ph = 270 * scale -- 848
	local xPad = (pw - w) * 0.5 - 1 -- 849
	local yPad = (ph - h) * 0.5 - 1 -- 850
	art:tryPlacePath( -- 851
		path, -- 851
		key, -- 851
		w * 0.5 + math.max( -- 852
			-xPad, -- 852
			math.min(xPad, panX) -- 852
		), -- 852
		h * 0.5 + math.max( -- 853
			-yPad, -- 853
			math.min(yPad, panY) -- 853
		), -- 853
		pw, -- 854
		ph -- 854
	) -- 854
end -- 842
function PrologueIntroPlugin.prototype.drawP01Wake(self, uiDraw, uiArt, ctx) -- 859
	local w = ctx.uiW -- 860
	local h = ctx.uiH -- 861
	local t = self.stageElapsed -- 862
	local ink = Color(4, 5, 8, 255) -- 863
	uiDraw:drawRect( -- 864
		Rect(0, 0, w, h), -- 864
		ink -- 864
	) -- 864
	local open = smoothstep(0.29, 0.86, t) -- 866
	local blink = smoothstep(1.08, SHOT.bedside, t) * (1 - smoothstep(SHOT.bedside, 1.36, t)) -- 868
	if open > 0 then -- 868
		if t < SHOT.bedside then -- 868
			self:placeOpeningPlate( -- 871
				uiArt, -- 871
				OPENING_ART.curtain, -- 871
				"p01_curtain", -- 871
				w, -- 871
				h, -- 871
				1.05 + 0.03 * open, -- 871
				math.sin(t * 2) * w * 0.006, -- 872
				-open * h * 0.012 -- 872
			) -- 872
		elseif t < SHOT.doorway then -- 872
			local weight = smoothstep(1.37, 1.53, t) - 0.25 * smoothstep(1.53, 1.81, t) -- 874
			self:placeOpeningPlate( -- 875
				uiArt, -- 875
				OPENING_ART.bedside, -- 875
				"p01_bedside", -- 875
				w, -- 875
				h, -- 875
				1.08 + 0.035 * weight, -- 875
				-w * 0.012 * weight, -- 876
				-h * 0.024 * weight -- 876
			) -- 876
		else -- 876
			local turn = smoothstep(SHOT.doorway, 2.56, t) -- 878
			local settle = smoothstep(2.42, 3.82, t) -- 879
			self:placeOpeningPlate( -- 880
				uiArt, -- 880
				OPENING_ART.doorway, -- 880
				"p01_doorway", -- 880
				w, -- 880
				h, -- 880
				1.12 - 0.05 * turn + 0.027 * settle, -- 880
				w * 0.048 * (1 - turn) - w * 0.012 * settle, -- 881
				h * 0.034 * (1 - turn) -- 881
			) -- 881
		end -- 881
	end -- 881
	local lid = (1 - open * (1 - blink)) * h * 0.5 -- 885
	local feather = math.min(h * 0.09, h * 0.5 - lid) -- 886
	if lid > 0.5 then -- 886
		ctx.uiMask:drawRect( -- 888
			Rect(0, 0, w, lid), -- 888
			ink -- 888
		) -- 888
		ctx.uiMask:drawRect( -- 889
			Rect(0, h - lid, w, lid), -- 889
			ink -- 889
		) -- 889
		if feather > 0.5 then -- 889
			local clear = Color(4, 5, 8, 0) -- 891
			fillVGradRect( -- 892
				ctx.uiMask, -- 892
				0, -- 892
				lid, -- 892
				w, -- 892
				feather, -- 892
				ink, -- 892
				clear -- 892
			) -- 892
			fillVGradRect( -- 893
				ctx.uiMask, -- 893
				0, -- 893
				h - lid - feather, -- 893
				w, -- 893
				feather, -- 893
				clear, -- 893
				ink -- 893
			) -- 893
		end -- 893
	end -- 893
	if self.rehearsalActive and ctx.p.phase ~= "prologue-wake" then -- 893
		local line = dialogueById(t < SHOT.doorway and "D30" or "D31") -- 898
		if line ~= nil then -- 898
			local ____opt_1 = ctx.safeUi -- 898
			local cy = 42 + (____opt_1 and ____opt_1.bottom or 0) * 0.5 -- 900
			ctx.texts:put( -- 901
				"sm", -- 901
				((line.who .. "：「") .. line.text) .. "」", -- 901
				w * 0.5, -- 901
				cy, -- 901
				toColor(PALETTE.textBright), -- 902
				0.5, -- 902
				0.5, -- 902
				"Center", -- 902
				2, -- 902
				1, -- 902
				0.08 -- 902
			) -- 902
		end -- 902
	end -- 902
end -- 859
function PrologueIntroPlugin.prototype.drawP02ShadowAndBowl(self, uiDraw, uiArt, ctx) -- 909
	local w = ctx.uiW -- 910
	local h = ctx.uiH -- 911
	local t = self.stageElapsed -- 912
	uiDraw:drawRect( -- 913
		Rect(0, 0, w, h), -- 913
		Color(7, 8, 11, 255) -- 913
	) -- 913
	if t < SHOT.shadowCut then -- 913
		self:placeOpeningPlate( -- 915
			uiArt, -- 915
			OPENING_ART.parents, -- 915
			"p02_parents", -- 915
			w, -- 915
			h, -- 915
			1.025 + 0.025 * smoothstep(0, SHOT.shadowCut, t) -- 916
		) -- 916
	elseif t < SHOT.floorCut then -- 916
		local jolt = 1 - smoothstep(SHOT.shadowCut, SHOT.shadowCut + 0.19, t) -- 919
		self:placeOpeningPlate( -- 920
			uiArt, -- 920
			OPENING_ART.raid, -- 920
			"p02_raid", -- 920
			w, -- 920
			h, -- 920
			1.05 + 0.03 * jolt, -- 920
			-w * 0.01 * jolt, -- 921
			h * 0.013 * jolt -- 921
		) -- 921
	elseif t >= SHOT.bowlStill then -- 921
		self:placeOpeningPlate( -- 923
			uiArt, -- 923
			OPENING_ART.bowlStop, -- 923
			"p02_bowl_stop", -- 923
			w, -- 923
			h, -- 923
			1 -- 923
		) -- 923
	else -- 923
		self:placeOpeningPlate( -- 925
			uiArt, -- 925
			OPENING_ART.bowlRoom, -- 925
			"p02_bowl_room", -- 925
			w, -- 925
			h, -- 925
			1 -- 925
		) -- 925
		local scale = self:openingScale(w, h) -- 926
		local u = clamp01((t - SHOT.bowlRoll) / (SHOT.bowlHit - SHOT.bowlRoll)) -- 927
		local travel = 1 - (1 - u) ^ 1.4 -- 928
		local settle = clamp01((t - SHOT.bowlHit) / (SHOT.bowlStill - SHOT.bowlHit)) -- 929
		local rebound = math.sin(settle * math.pi) -- 931
		local angle = 360 - 325 * (1 - travel) + 9 * rebound -- 932
		local x = math.floor(w * 0.5 + 0.5) + (302 - 240 - 192 * (1 - travel) - 4 * rebound) * scale -- 933
		local ground = math.floor(h * 0.5 + 0.5) + (135 - 228 + 32 * (1 - travel)) * scale -- 934
		local bounce = math.abs(math.sin(u * math.pi * 2)) * (1 - u) * 7 + 2 * rebound -- 935
		local size = (0.67 + 0.33 * travel) * scale -- 936
		uiArt:tryPlacePath( -- 937
			OPENING_ART.bowlContact, -- 937
			"p02_bowl_contact", -- 937
			x - 4 * size, -- 937
			ground + size, -- 937
			92 * size, -- 938
			22 * size, -- 938
			{opacity = 1 - bounce * 0.07, layer = 1} -- 938
		) -- 938
		local theta = angle * math.pi / 180 -- 940
		local support = math.sqrt((43 * math.sin(theta)) ^ 2 + (35 * math.cos(theta)) ^ 2) -- 941
		uiArt:tryPlacePath( -- 942
			OPENING_ART.bowl, -- 942
			"p02_rolling_bowl", -- 942
			x, -- 942
			ground + support * size + bounce * scale, -- 942
			94 * size, -- 943
			74 * size, -- 943
			{angle = angle, layer = 2} -- 943
		) -- 943
	end -- 943
end -- 909
function PrologueIntroPlugin.prototype.drawP02EscapeVignette(self, uiDraw, uiInkDraw, uiGlow, ctx) -- 949
	local w = ctx.uiW -- 955
	local h = ctx.uiH -- 956
	local a = clamp01(self.vignetteAlpha) -- 957
	if a > 0.005 then -- 957
		local edgeX = w * (0.09 + 0.06 * a) -- 960
		local edgeY = h * (0.11 + 0.07 * a) -- 961
		local peakA = math.floor(168 * a + 0.5) -- 962
		local deep = PALETTE.crimsonDeep -- 963
		local rouge = PALETTE.rouge -- 964
		local cEdge = Color(deep.r, deep.g, deep.b, peakA) -- 965
		local cZero = Color(deep.r, deep.g, deep.b, 0) -- 966
		fillHGradRect( -- 968
			uiDraw, -- 968
			0, -- 968
			0, -- 968
			edgeX, -- 968
			h, -- 968
			cEdge, -- 968
			cZero -- 968
		) -- 968
		fillHGradRect( -- 969
			uiDraw, -- 969
			w - edgeX, -- 969
			0, -- 969
			edgeX, -- 969
			h, -- 969
			cZero, -- 969
			cEdge -- 969
		) -- 969
		fillVGradRect( -- 970
			uiDraw, -- 970
			0, -- 970
			0, -- 970
			w, -- 970
			edgeY, -- 970
			cEdge, -- 970
			cZero -- 970
		) -- 970
		fillVGradRect( -- 971
			uiDraw, -- 971
			0, -- 971
			h - edgeY, -- 971
			w, -- 971
			edgeY, -- 971
			cZero, -- 971
			cEdge -- 971
		) -- 971
		if self.heartbeatPulse > 0.02 then -- 971
			local pa = math.floor(62 * self.heartbeatPulse * a + 0.5) -- 975
			local cPulse = Color(rouge.r, rouge.g, rouge.b, pa) -- 976
			local cPulseZero = Color(rouge.r, rouge.g, rouge.b, 0) -- 977
			fillHGradRect( -- 978
				uiGlow, -- 978
				0, -- 978
				0, -- 978
				edgeX * 0.72, -- 978
				h, -- 978
				cPulse, -- 978
				cPulseZero -- 978
			) -- 978
			fillHGradRect( -- 979
				uiGlow, -- 979
				w - edgeX * 0.72, -- 979
				0, -- 979
				edgeX * 0.72, -- 979
				h, -- 979
				cPulseZero, -- 979
				cPulse -- 979
			) -- 979
		end -- 979
	end -- 979
	if self.rehearsalActive then -- 979
		local groundY = h * 0.24 -- 985
		local doorX = w * 0.14 -- 986
		local cabX = w * 0.8 -- 987
		local childX = doorX + (cabX - doorX) * self.escapePlayerX -- 988
		local wobble = math.sin(self.stageElapsed * 9.5) * 4 -- 989
		uiInkDraw:drawRect( -- 992
			Rect(doorX - 18, groundY, 16, 130), -- 992
			Color(48, 36, 28, 220) -- 992
		) -- 992
		uiDraw:drawCircle( -- 993
			Vec2(doorX + 18, groundY + 8), -- 993
			8, -- 993
			Color(168, 164, 152, 220) -- 993
		) -- 993
		uiDraw:drawRect( -- 995
			Rect(cabX, groundY, 74, 108), -- 995
			Color(42, 31, 24, 240), -- 995
			1.2, -- 995
			Color(118, 92, 68, 195) -- 995
		) -- 995
		uiInkDraw:drawSegment( -- 996
			Vec2(cabX + 8 + wobble * 0.5, groundY + 6), -- 996
			Vec2(cabX + 8 + wobble * 0.5, groundY + 100), -- 996
			2.2, -- 996
			Color(176, 144, 106, 210) -- 996
		) -- 996
		local childPlaced = ctx.uiArt:tryPlaceRun( -- 998
			"child", -- 998
			"p02_escape_child", -- 998
			childX, -- 998
			groundY, -- 998
			46, -- 998
			74, -- 998
			self.stageElapsed * 1.8, -- 999
			{facing = 1, layer = 3} -- 999
		) or ctx.uiArt:tryPlace( -- 999
			"child_run", -- 1000
			"p02_escape_child", -- 1000
			childX, -- 1000
			groundY, -- 1000
			46, -- 1000
			74, -- 1000
			{ -- 1000
				facing = 1, -- 1001
				layer = 3, -- 1002
				frame = math.floor(self.stageElapsed * 10) % 2 -- 1003
			} -- 1003
		) -- 1003
		if not childPlaced then -- 1003
			uiDraw:drawRect( -- 1006
				Rect(childX - 12, groundY, 24, 54), -- 1006
				Color(168, 72, 54, 235) -- 1006
			) -- 1006
		end -- 1006
	end -- 1006
end -- 949
function PrologueIntroPlugin.prototype.drawP02HiddenCabinet(self, uiDraw, uiInkDraw, uiArt, ctx) -- 1013
	local w = ctx.uiW -- 1019
	local h = ctx.uiH -- 1020
	local t = self.stageElapsed -- 1021
	local closeK = smoothstep(0, 0.26, t) -- 1022
	uiDraw:drawRect( -- 1025
		Rect(0, 0, w, h), -- 1025
		Color(7, 8, 11, 255) -- 1025
	) -- 1025
	self:placeOpeningPlate( -- 1026
		uiArt, -- 1026
		OPENING_ART.bowlStop, -- 1026
		"p02_bowl_stop", -- 1026
		w, -- 1026
		h, -- 1026
		1 -- 1026
	) -- 1026
	local halfSlit = w * (0.057 - 0.045 * closeK) -- 1029
	local left = math.floor(w * 0.5 - halfSlit + 0.5) -- 1030
	local right = math.floor(w * 0.5 + halfSlit + 0.5) -- 1031
	local panelScale = math.max((w * 0.5 + 2) / 125, (h + 4) / 273) -- 1032
	local panelH = 273 * panelScale -- 1033
	local doorTint = Color(171, 152, 135, 255) -- 1034
	local doorFallback = Color(37, 27, 22, 255) -- 1035
	if not uiArt:tryPlacePath( -- 1035
		"assets/art/cutscene_well_museum.clip|prologue_cabinet_left", -- 1036
		"p02_hidden_door_l", -- 1036
		left, -- 1037
		h * 0.5, -- 1037
		125 * panelScale, -- 1037
		panelH, -- 1037
		{anchorX = 1, color = doorTint, smooth = true, layer = 3} -- 1037
	) then -- 1037
		uiInkDraw:drawRect( -- 1038
			Rect(0, 0, left, h), -- 1038
			doorFallback -- 1038
		) -- 1038
	end -- 1038
	if not uiArt:tryPlacePath( -- 1038
		"assets/art/cutscene_well_museum.clip|prologue_cabinet_right", -- 1040
		"p02_hidden_door_r", -- 1040
		right, -- 1041
		h * 0.5, -- 1041
		128 * panelScale, -- 1041
		panelH, -- 1041
		{anchorX = 0, color = doorTint, smooth = true, layer = 3} -- 1041
	) then -- 1041
		uiInkDraw:drawRect( -- 1042
			Rect(right, 0, w - right, h), -- 1042
			doorFallback -- 1042
		) -- 1042
	end -- 1042
	local sillH = h * 0.06 -- 1046
	local lintelH = h * 0.055 -- 1047
	local dark = Color(9, 8, 9, 255) -- 1048
	local woodRim = Color(31, 23, 19, 255) -- 1049
	fillVGradRect( -- 1050
		uiInkDraw, -- 1050
		0, -- 1050
		0, -- 1050
		w, -- 1050
		sillH, -- 1050
		dark, -- 1050
		woodRim -- 1050
	) -- 1050
	fillVGradRect( -- 1051
		uiInkDraw, -- 1051
		0, -- 1051
		h - lintelH, -- 1051
		w, -- 1051
		lintelH, -- 1051
		woodRim, -- 1051
		dark -- 1051
	) -- 1051
	local shade = Color(5, 6, 9, 210) -- 1052
	local clear = Color(5, 6, 9, 0) -- 1053
	local shadeW = w * 0.31 -- 1054
	fillHGradRect( -- 1055
		uiInkDraw, -- 1055
		0, -- 1055
		0, -- 1055
		shadeW, -- 1055
		h, -- 1055
		shade, -- 1055
		clear -- 1055
	) -- 1055
	fillHGradRect( -- 1056
		uiInkDraw, -- 1056
		w - shadeW, -- 1056
		0, -- 1056
		shadeW, -- 1056
		h, -- 1056
		clear, -- 1056
		shade -- 1056
	) -- 1056
	if self.vignetteAlpha > 0.005 then -- 1056
		local a = math.floor(140 * self.vignetteAlpha + 0.5) -- 1060
		local edge = w * 0.08 -- 1061
		fillHGradRect( -- 1062
			uiInkDraw, -- 1062
			0, -- 1062
			0, -- 1062
			edge, -- 1062
			h, -- 1062
			Color(124, 38, 42, a), -- 1062
			Color(124, 38, 42, 0) -- 1062
		) -- 1062
		fillHGradRect( -- 1063
			uiInkDraw, -- 1063
			w - edge, -- 1063
			0, -- 1063
			edge, -- 1063
			h, -- 1063
			Color(124, 38, 42, 0), -- 1063
			Color(124, 38, 42, a) -- 1063
		) -- 1063
	end -- 1063
end -- 1013
function PrologueIntroPlugin.prototype.drawP04WorldAction(self, fgDraw, fgGlow, ctx) -- 1069
	local p = ctx.p -- 1074
	local cam = ctx.cam -- 1075
	local flash = self.p04FlashIntensity -- 1076
	local hintAlpha = self.p04PostHintAlpha -- 1077
	local zhou = p.childMode and p.partner or p.player -- 1079
	local xiao = p.childMode and p.player or p.partner -- 1080
	local zX = cam:sx(zhou.x) -- 1081
	local zY = cam:sy(zhou.y, zhou.depth) -- 1082
	local zH = cam:len(zhou.h) -- 1083
	local xX = cam:sx(xiao.x) -- 1084
	local xY = cam:sy(xiao.y, xiao.depth) -- 1085
	local xH = cam:len(xiao.h) -- 1086
	if flash > 0.01 then -- 1086
		fillGradQuad( -- 1091
			fgGlow, -- 1092
			cam.viewW, -- 1093
			cam.groundScreenY + cam:len(18), -- 1093
			Color( -- 1093
				238, -- 1093
				178, -- 1093
				108, -- 1093
				math.floor(96 * flash + 0.5) -- 1093
			), -- 1093
			cam.viewW, -- 1094
			cam.groundScreenY + cam:len(195), -- 1094
			Color( -- 1094
				224, -- 1094
				148, -- 1094
				82, -- 1094
				math.floor(72 * flash + 0.5) -- 1094
			), -- 1094
			zX - cam:len(140), -- 1095
			cam.groundScreenY + cam:len(140), -- 1095
			Color(200, 120, 62, 0), -- 1095
			zX - cam:len(140), -- 1096
			cam.groundScreenY, -- 1096
			Color(200, 120, 62, 0) -- 1096
		) -- 1096
		local wallBaseY = cam.groundScreenY + cam:len(14) -- 1100
		local shAlpha = math.floor(148 * flash + 0.5) -- 1101
		local shCol = Color(8, 10, 14, shAlpha) -- 1102
		fgDraw:drawPolygon( -- 1104
			{ -- 1104
				Vec2( -- 1105
					zX - cam:len(14), -- 1105
					wallBaseY -- 1105
				), -- 1105
				Vec2( -- 1106
					zX + cam:len(6), -- 1106
					wallBaseY -- 1106
				), -- 1106
				Vec2( -- 1107
					zX - cam:len(38), -- 1107
					wallBaseY + zH * 1.18 -- 1107
				), -- 1107
				Vec2( -- 1108
					zX - cam:len(64), -- 1108
					wallBaseY + zH * 1.12 -- 1108
				) -- 1108
			}, -- 1108
			shCol -- 1109
		) -- 1109
		fgDraw:drawPolygon( -- 1111
			{ -- 1111
				Vec2( -- 1112
					xX - cam:len(10), -- 1112
					wallBaseY -- 1112
				), -- 1112
				Vec2( -- 1113
					xX + cam:len(6), -- 1113
					wallBaseY -- 1113
				), -- 1113
				Vec2( -- 1114
					xX - cam:len(26), -- 1114
					wallBaseY + xH * 1.12 -- 1114
				), -- 1114
				Vec2( -- 1115
					xX - cam:len(44), -- 1115
					wallBaseY + xH * 1.06 -- 1115
				) -- 1115
			}, -- 1115
			shCol -- 1116
		) -- 1116
		local shieldK = smoothstep(0.1, 0.24, self.p04Elapsed) * (1 - smoothstep(0.5, 0.78, self.p04Elapsed)) -- 1119
		if shieldK > 0.02 then -- 1119
			local armX = zX + cam:len(10) -- 1121
			local armY = zY + zH * 0.66 -- 1122
			local cuffW = cam:len(13) -- 1123
			local cuffH = cam:len(7) -- 1124
			local sa = math.floor(235 * shieldK + 0.5) -- 1125
			fgDraw:drawPolygon( -- 1126
				{ -- 1126
					Vec2( -- 1127
						zX + cam:len(2), -- 1127
						armY - cuffH * 0.4 -- 1127
					), -- 1127
					Vec2(armX + cuffW, armY + cuffH * 0.9), -- 1128
					Vec2(armX + cuffW * 0.72, armY + cuffH * 1.75), -- 1129
					Vec2( -- 1130
						zX - cam:len(2), -- 1130
						armY + cuffH * 0.5 -- 1130
					) -- 1130
				}, -- 1130
				toColor(____exports.CUFF_SHARED_SPEC.indigoCloth, sa) -- 1131
			) -- 1131
			fgDraw:drawSegment( -- 1133
				Vec2(armX + cuffW * 0.45, armY + cuffH * 0.75), -- 1134
				Vec2(armX + cuffW * 0.82, armY + cuffH * 1.25), -- 1135
				1.3, -- 1136
				toColor( -- 1137
					____exports.CUFF_SHARED_SPEC.mendStitch, -- 1137
					math.floor(210 * shieldK + 0.5) -- 1137
				) -- 1137
			) -- 1137
			fillGradQuad( -- 1140
				fgDraw, -- 1141
				zX + cam:len(4), -- 1142
				zY + zH * 0.85, -- 1142
				Color( -- 1142
					10, -- 1142
					12, -- 1142
					18, -- 1142
					math.floor(92 * shieldK + 0.5) -- 1142
				), -- 1142
				zX + cam:len(4), -- 1143
				zY, -- 1143
				Color( -- 1143
					10, -- 1143
					12, -- 1143
					18, -- 1143
					math.floor(62 * shieldK + 0.5) -- 1143
				), -- 1143
				xX - cam:len(18), -- 1144
				xY, -- 1144
				Color(10, 12, 18, 0), -- 1144
				xX - cam:len(18), -- 1145
				xY + xH, -- 1145
				Color(10, 12, 18, 0) -- 1145
			) -- 1145
		end -- 1145
	end -- 1145
	if hintAlpha > 0.02 then -- 1145
		local baseWx = self.p04AnchorWorldX > 0 and self.p04AnchorWorldX or zhou.x -- 1152
		local hintCenterX = cam:sx(baseWx + 74 + 62 * 0.52) -- 1153
		local groundY = cam:sy(0, 0) -- 1154
		local sheenBoost = flash * 0.55 -- 1155
		local aNorm = clamp01(hintAlpha + sheenBoost) -- 1156
		fillRadialGlow( -- 1157
			fgGlow, -- 1158
			hintCenterX, -- 1159
			groundY + cam:len(8), -- 1160
			cam:len(62 * 0.55), -- 1161
			cam:len(12), -- 1162
			Color( -- 1163
				232, -- 1163
				214, -- 1163
				178, -- 1163
				math.floor((46 + 84 * flash) * aNorm + 0.5) -- 1163
			), -- 1163
			Color(214, 186, 142, 0), -- 1164
			12 -- 1165
		) -- 1165
	end -- 1165
end -- 1069
return ____exports -- 1069