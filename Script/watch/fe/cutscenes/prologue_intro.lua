-- [ts]: prologue_intro.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 19
local Color = ____Dora.Color -- 19
local Rect = ____Dora.Rect -- 19
local Vec2 = ____Dora.Vec2 -- 19
local ____play = require("Script.watch.play") -- 20
local PROLOGUE_CABINET_X = ____play.PROLOGUE_CABINET_X -- 20
local ____cuff_shots = require("Script.watch.fe.cutscenes.cuff_shots") -- 23
local CUFF_PALETTE = ____cuff_shots.CUFF_PALETTE -- 23
local ____theme = require("Script.watch.fe.theme") -- 25
local PALETTE = ____theme.PALETTE -- 26
local drawSilkVeil = ____theme.drawSilkVeil -- 28
local fillGradQuad = ____theme.fillGradQuad -- 29
local fillHGradRect = ____theme.fillHGradRect -- 30
local fillRadialGlow = ____theme.fillRadialGlow -- 31
local fillVGradRect = ____theme.fillVGradRect -- 32
local toColor = ____theme.toColor -- 34
--- 与 fe-01（P03/P05/G05）同源的明代青布补线袖口配色口径（直接取自 cuff_shots.CUFF_PALETTE，确保四镜视觉严格一致）
____exports.CUFF_SHARED_SPEC = { -- 53
	indigoCloth = CUFF_PALETTE.indigoBase, -- 54
	indigoTrim = CUFF_PALETTE.hemEdge, -- 55
	mendStitch = CUFF_PALETTE.stitchThread, -- 56
	armWrapCloth = CUFF_PALETTE.armWrapLinen, -- 57
	stitchCount = 6 -- 58
} -- 58
____exports.PROLOGUE_TIMINGS = { -- 61
	p01Duration = 4, -- 62
	p02ShadowDuration = 2, -- 63
	p02EscapeDuration = 7.5, -- 64
	p02HiddenFadeOut = 0.28, -- 65
	p02HiddenLinger = 0.85, -- 66
	p04FlashDuration = 1, -- 67
	heartbeatMinHz = 1.15, -- 68
	heartbeatMaxHz = 2.75 -- 69
} -- 69
local PROLOGUE_AUDIO = { -- 72
	fatherWake = "assets/audio/prologue/father_wake.wav", -- 73
	nightFire = "assets/audio/prologue/night_distant_fire.ogg", -- 74
	bedCreak = "assets/audio/prologue/bed_creak.wav", -- 75
	doorCommotion = "assets/audio/prologue/door_commotion.wav", -- 76
	shadowStrike = "assets/audio/prologue/shadow_strike.wav", -- 77
	bowlRoll = "assets/audio/prologue/bowl_roll.wav", -- 78
	bowlHit = "assets/audio/prologue/bowl_hit.wav", -- 79
	heartbeat = "assets/audio/prologue/heartbeat.wav", -- 80
	cabinetShut = "assets/audio/prologue/cabinet_shut.wav", -- 81
	footstepsFade = "assets/audio/prologue/footsteps_fade.wav", -- 82
	distantGunflash = "assets/audio/prologue/distant_gunflash.wav" -- 83
} -- 83
local function clamp01(v) -- 110
	return math.max( -- 111
		0, -- 111
		math.min(1, v) -- 111
	) -- 111
end -- 110
local function smoothstep(edge0, edge1, x) -- 114
	if edge1 <= edge0 then -- 115
		return x >= edge1 and 1 or 0 -- 116
	end -- 116
	local t = clamp01((x - edge0) / (edge1 - edge0)) -- 118
	return t * t * (3 - 2 * t) -- 119
end -- 114
local function asRecord(value) -- 122
	if value ~= nil and type(value) == "table" then -- 123
		return value -- 124
	end -- 124
	return nil -- 126
end -- 122
local function readNum(rec, key) -- 129
	if rec == nil then -- 130
		return nil -- 131
	end -- 131
	local v = rec[key] -- 133
	return type(v) == "number" and v or nil -- 134
end -- 129
____exports.PrologueIntroPlugin = __TS__Class() -- 137
local PrologueIntroPlugin = ____exports.PrologueIntroPlugin -- 137
PrologueIntroPlugin.name = "PrologueIntroPlugin" -- 137
function PrologueIntroPlugin.prototype.____constructor(self) -- 137
	self.id = "fe03-prologue-intro" -- 138
	self.stage = "idle" -- 140
	self.rehearsalActive = false -- 141
	self.rehearsalSequence = false -- 142
	self.stageElapsed = 0 -- 143
	self.stageDuration = 0 -- 144
	self.escapeDuration = ____exports.PROLOGUE_TIMINGS.p02EscapeDuration -- 147
	self.escapeRemaining = 0 -- 148
	self.escapePlayerX = 0 -- 149
	self.vignetteAlpha = 0 -- 150
	self.hiddenStartVignette = 0 -- 151
	self.heartbeatHz = 0 -- 152
	self.heartbeatPhase = 0 -- 153
	self.heartbeatBeatCount = 0 -- 154
	self.heartbeatPulse = 0 -- 155
	self.escapeRetryCount = 0 -- 156
	self.attemptSeq = 0 -- 157
	self.p04Active = false -- 160
	self.p04Elapsed = 0 -- 161
	self.p04FlashIntensity = 0 -- 162
	self.p04PostHintAlpha = 0 -- 163
	self.p04TriggeredOnce = false -- 164
	self.p04AnchorWorldX = 0 -- 165
	self.p04AnchorWorldY = 0 -- 166
	self.roomSessionId = 0 -- 168
	self.fireLoopActive = false -- 169
	self.motherBracePlayed = false -- 170
	self.lastRoomKey = "" -- 171
	self.enteredContractRehearsal = false -- 174
end -- 137
function PrologueIntroPlugin.prototype.onBindPlay(self, p, _view) -- 176
	self.roomSessionId = self.roomSessionId + 1 -- 177
	self.lastRoomKey = p.room.key -- 178
	self:clearTransientState(true) -- 179
	self:syncRuntimeHook() -- 180
end -- 176
function PrologueIntroPlugin.prototype.clearTransientState(self, clearRehearsal) -- 184
	if self.fireLoopActive and self.lastAudio ~= nil then -- 185
		self.lastAudio:stopLoop("fe03_night_fire", 0) -- 186
	end -- 186
	if clearRehearsal then -- 188
		self.rehearsalActive = false -- 189
		self.rehearsalSequence = false -- 190
		if self.enteredContractRehearsal and self.boundContract ~= nil then -- 191
			self.boundContract:exitRehearsal() -- 192
		end -- 192
		self.enteredContractRehearsal = false -- 194
	end -- 194
	self.stage = "idle" -- 196
	self.stageElapsed = 0 -- 197
	self.stageDuration = 0 -- 198
	self.escapeRemaining = 0 -- 199
	self.escapePlayerX = 0 -- 200
	self.vignetteAlpha = 0 -- 201
	self.hiddenStartVignette = 0 -- 202
	self.heartbeatHz = 0 -- 203
	self.heartbeatPhase = 0 -- 204
	self.heartbeatBeatCount = 0 -- 205
	self.heartbeatPulse = 0 -- 206
	self.escapeRetryCount = 0 -- 207
	self.p04Active = false -- 208
	self.p04Elapsed = 0 -- 209
	self.p04FlashIntensity = 0 -- 210
	self.p04PostHintAlpha = 0 -- 211
	self.p04TriggeredOnce = false -- 212
	self.fireLoopActive = false -- 213
	self.motherBracePlayed = false -- 214
	self.attemptSeq = self.attemptSeq + 1 -- 215
end -- 184
function PrologueIntroPlugin.prototype.syncRuntimeHook(self) -- 219
	local g = _G -- 220
	local ____temp_0 -- 221
	if g.package ~= nil then -- 221
		____temp_0 = g.package.loaded -- 221
	else -- 221
		____temp_0 = nil -- 221
	end -- 221
	local loaded = ____temp_0 -- 221
	if loaded == nil then -- 222
		return -- 223
	end -- 223
	local rawFe = loaded["watch.fe"] -- 225
	if rawFe ~= nil and type(rawFe) == "table" then -- 226
		local watchFe = rawFe -- 227
		if watchFe.prologue ~= self then -- 228
			watchFe.prologue = self -- 229
		end -- 229
		if self.boundContract == nil and watchFe.contract ~= nil and type(watchFe.contract) == "table" then -- 231
			self.boundContract = watchFe.contract -- 232
		end -- 232
	end -- 232
end -- 219
function PrologueIntroPlugin.prototype.startRehearsal(self, mode, escapeDuration, contract) -- 238
	self:clearTransientState(false) -- 239
	self.rehearsalActive = true -- 240
	self.rehearsalSequence = mode == "sequence" -- 241
	if contract ~= nil then -- 242
		self.boundContract = contract -- 243
	else -- 243
		self:syncRuntimeHook() -- 245
	end -- 245
	if self.boundContract ~= nil and not self.boundContract:isRehearsal() then -- 247
		self.boundContract:enterRehearsal("fe03-prologue") -- 248
		self.enteredContractRehearsal = true -- 249
	end -- 249
	self.escapeDuration = escapeDuration ~= nil and escapeDuration > 0.5 and escapeDuration or ____exports.PROLOGUE_TIMINGS.p02EscapeDuration -- 251
	if mode == "p01" or mode == "sequence" then -- 255
		self:enterStage("p01_wake", ____exports.PROLOGUE_TIMINGS.p01Duration) -- 256
	elseif mode == "p02" then -- 257
		self:enterStage("p02_shadow", ____exports.PROLOGUE_TIMINGS.p02ShadowDuration) -- 258
	elseif mode == "p02_escape" then -- 259
		self:enterEscapeFromDoorway(false) -- 260
	elseif mode == "p04" then -- 261
		self:triggerP04(0, 0) -- 262
	end -- 262
end -- 238
function PrologueIntroPlugin.prototype.stopRehearsal(self) -- 267
	self:clearTransientState(true) -- 268
end -- 267
function PrologueIntroPlugin.prototype.seekRehearsal(self, stage, seconds) -- 272
	local t = math.max(0, seconds) -- 273
	self.rehearsalActive = true -- 274
	self.rehearsalSequence = false -- 275
	if stage == "p01_wake" then -- 276
		self:enterStage("p01_wake", ____exports.PROLOGUE_TIMINGS.p01Duration) -- 277
		self.stageElapsed = math.min(____exports.PROLOGUE_TIMINGS.p01Duration, t) -- 278
		return -- 279
	end -- 279
	if stage == "p02_shadow" then -- 281
		self:enterStage("p02_shadow", ____exports.PROLOGUE_TIMINGS.p02ShadowDuration) -- 282
		self.stageElapsed = math.min(____exports.PROLOGUE_TIMINGS.p02ShadowDuration, t) -- 283
		return -- 284
	end -- 284
	if stage == "p02_escape" then -- 286
		self:enterEscapeFromDoorway(false) -- 287
		local clamped = math.min(self.escapeDuration, t) -- 288
		self.stageElapsed = clamped -- 289
		self.escapeRemaining = math.max(0, self.escapeDuration - clamped) -- 290
		local u = clamp01(1 - self.escapeRemaining / math.max(0.01, self.escapeDuration)) -- 291
		self.heartbeatHz = ____exports.PROLOGUE_TIMINGS.heartbeatMinHz + u * (____exports.PROLOGUE_TIMINGS.heartbeatMaxHz - ____exports.PROLOGUE_TIMINGS.heartbeatMinHz) -- 292
		self.vignetteAlpha = clamp01(0.14 + u * 0.56) -- 294
		return -- 295
	end -- 295
	if stage == "p02_hidden" then -- 297
		self:enterHiddenCabinet() -- 298
		self.stageElapsed = math.min(____exports.PROLOGUE_TIMINGS.p02HiddenLinger, t) -- 299
		local fadeK = clamp01(1 - self.stageElapsed / ____exports.PROLOGUE_TIMINGS.p02HiddenFadeOut) -- 300
		self.vignetteAlpha = self.stageElapsed >= ____exports.PROLOGUE_TIMINGS.p02HiddenFadeOut and 0 or self.hiddenStartVignette * fadeK -- 301
		return -- 304
	end -- 304
	if stage == "p04_flash" then -- 306
		self.stage = "idle" -- 307
		self:triggerP04(220, 0) -- 308
		self.p04Elapsed = math.min(____exports.PROLOGUE_TIMINGS.p04FlashDuration, t) -- 309
		self:recomputeP04Weights() -- 310
		return -- 311
	end -- 311
	self:clearTransientState(false) -- 313
end -- 272
function PrologueIntroPlugin.prototype.triggerCabinetEnter(self) -- 317
	if self.stage == "p02_escape" or self.stage == "p02_shadow" then -- 318
		self:enterHiddenCabinet() -- 319
	end -- 319
end -- 317
function PrologueIntroPlugin.prototype.retryEscape(self) -- 324
	self:enterEscapeFromDoorway(true) -- 325
end -- 324
function PrologueIntroPlugin.prototype.getSnapshot(self) -- 329
	local blocks = self.stage == "p01_wake" or self.stage == "p02_shadow" -- 330
	return { -- 331
		stage = self.stage, -- 332
		active = self.stage ~= "idle" or self.p04Active or self.p04PostHintAlpha > 0.01, -- 333
		isRehearsal = self.rehearsalActive, -- 334
		stageElapsed = self.stageElapsed, -- 335
		stageDuration = self.stageDuration, -- 336
		escapeRemaining = self.escapeRemaining, -- 337
		escapeDuration = self.escapeDuration, -- 338
		escapePlayerX = self.escapePlayerX, -- 339
		vignetteAlpha = self.vignetteAlpha, -- 340
		heartbeatHz = self.heartbeatHz, -- 341
		heartbeatBeatCount = self.heartbeatBeatCount, -- 342
		heartbeatPulse = self.heartbeatPulse, -- 343
		escapeRetryCount = self.escapeRetryCount, -- 344
		p04Active = self.p04Active, -- 345
		p04Elapsed = self.p04Elapsed, -- 346
		p04FlashIntensity = self.p04FlashIntensity, -- 347
		p04PostHintAlpha = self.p04PostHintAlpha, -- 348
		p04TriggeredOnce = self.p04TriggeredOnce, -- 349
		blocksPlayerControl = blocks, -- 350
		roomSessionId = self.roomSessionId -- 351
	} -- 351
end -- 329
function PrologueIntroPlugin.prototype.enterStage(self, next, duration) -- 355
	self.stage = next -- 356
	self.stageElapsed = 0 -- 357
	self.stageDuration = duration -- 358
	self.motherBracePlayed = false -- 359
	if next ~= "p02_escape" and next ~= "p02_hidden" then -- 360
		self.vignetteAlpha = 0 -- 361
		self.heartbeatHz = 0 -- 362
		self.heartbeatPulse = 0 -- 363
		self.heartbeatPhase = 0 -- 364
	end -- 364
end -- 355
function PrologueIntroPlugin.prototype.enterEscapeFromDoorway(self, isRetry) -- 368
	self.attemptSeq = self.attemptSeq + 1 -- 369
	self.stage = "p02_escape" -- 370
	self.stageElapsed = 0 -- 371
	self.stageDuration = self.escapeDuration -- 372
	self.escapeRemaining = self.escapeDuration -- 373
	self.escapePlayerX = 0 -- 374
	self.vignetteAlpha = 0 -- 376
	self.hiddenStartVignette = 0 -- 377
	self.heartbeatHz = 0 -- 378
	self.heartbeatPhase = 0 -- 379
	self.heartbeatBeatCount = 0 -- 380
	self.heartbeatPulse = 0 -- 381
	if isRetry then -- 382
		self.escapeRetryCount = self.escapeRetryCount + 1 -- 383
	end -- 383
end -- 368
function PrologueIntroPlugin.prototype.enterHiddenCabinet(self) -- 387
	self.hiddenStartVignette = self.vignetteAlpha > 0.01 and self.vignetteAlpha or 0.35 -- 388
	self.stage = "p02_hidden" -- 389
	self.stageElapsed = 0 -- 390
	self.stageDuration = ____exports.PROLOGUE_TIMINGS.p02HiddenLinger -- 391
	self.escapeRemaining = 0 -- 392
	self.escapePlayerX = 1 -- 393
	self.heartbeatHz = 0 -- 394
	self.heartbeatPulse = 0 -- 395
	self.heartbeatPhase = 0 -- 396
end -- 387
function PrologueIntroPlugin.prototype.triggerP04(self, anchorX, anchorY) -- 399
	self.p04Active = true -- 400
	self.p04Elapsed = 0 -- 401
	self.p04TriggeredOnce = true -- 402
	self.p04AnchorWorldX = anchorX -- 403
	self.p04AnchorWorldY = anchorY -- 404
	self:recomputeP04Weights() -- 405
end -- 399
function PrologueIntroPlugin.prototype.recomputeP04Weights(self) -- 408
	local t = self.p04Elapsed -- 409
	if t < 0.08 then -- 410
		self.p04FlashIntensity = clamp01(t / 0.08) -- 411
	elseif t < 0.55 then -- 412
		local k = (t - 0.08) / 0.47 -- 413
		local flicker = 0.86 + 0.14 * math.sin(t * 46) -- 414
		self.p04FlashIntensity = clamp01((1 - k * k) * flicker) -- 415
	else -- 415
		self.p04FlashIntensity = 0 -- 417
	end -- 417
	if t >= 0.18 then -- 419
		local reveal = smoothstep(0.18, 0.42, t) -- 420
		local settle = t > 0.55 and 0.42 + 0.43 * (1 - smoothstep(0.55, 0.95, t)) or 0.85 -- 421
		self.p04PostHintAlpha = math.max(self.p04PostHintAlpha, reveal * settle) -- 422
		if t > 0.55 then -- 423
			self.p04PostHintAlpha = 0.42 + 0.43 * (1 - smoothstep(0.55, 0.95, t)) -- 424
		end -- 424
	end -- 424
end -- 408
function PrologueIntroPlugin.prototype.cueKey(self, name) -- 429
	return (((("fe03:r" .. tostring(self.roomSessionId)) .. ":a") .. tostring(self.attemptSeq)) .. ":") .. name -- 430
end -- 429
function PrologueIntroPlugin.prototype.update(self, ctx) -- 433
	self.lastAudio = ctx.audio -- 434
	self:syncRuntimeHook() -- 435
	local p = ctx.p -- 436
	if self.lastRoomKey ~= "" and self.lastRoomKey ~= p.room.key then -- 438
		self:onBindPlay(p, ctx.view) -- 439
	end -- 439
	if ctx.paused or ctx.worldDt <= 0 then -- 443
		return -- 444
	end -- 444
	local dt = ctx.worldDt -- 447
	if not self.rehearsalActive then -- 450
		self:syncLiveBackendTriggers(ctx) -- 451
	end -- 451
	if self.stage == "p01_wake" then -- 455
		self:stepP01(ctx, dt) -- 456
	elseif self.stage == "p02_shadow" then -- 457
		self:stepP02Shadow(ctx, dt) -- 458
	elseif self.stage == "p02_escape" then -- 459
		self:stepP02Escape(ctx, dt) -- 460
	elseif self.stage == "p02_hidden" then -- 461
		self:stepP02Hidden(ctx, dt) -- 462
	end -- 462
	if self.p04Active then -- 466
		self:stepP04(ctx, dt) -- 467
	end -- 467
end -- 433
function PrologueIntroPlugin.prototype.syncLiveBackendTriggers(self, ctx) -- 471
	local p = ctx.p -- 472
	local pRec = asRecord(p) -- 473
	if p.room.key == "prologue" or p.room.key == "city_night" then -- 476
		local phase = p.phase -- 477
		if phase == "prologue-wake" and self.stage ~= "p01_wake" then -- 478
			self:enterStage("p01_wake", ____exports.PROLOGUE_TIMINGS.p01Duration) -- 479
		elseif phase == "prologue-shadow" and self.stage ~= "p02_shadow" then -- 480
			self:enterStage("p02_shadow", ____exports.PROLOGUE_TIMINGS.p02ShadowDuration) -- 481
		elseif phase == "prologue-escape" and self.stage ~= "p02_escape" then -- 482
			local dur = readNum(pRec, "escapeDuration") or ____exports.PROLOGUE_TIMINGS.p02EscapeDuration -- 483
			self.escapeDuration = math.max(0.5, dur) -- 484
			self:enterEscapeFromDoorway(false) -- 485
		elseif phase == "prologue-hide" and self.stage ~= "p02_hidden" then -- 486
			self:enterHiddenCabinet() -- 487
		elseif (phase == "prologue-wait" or phase == "prologue-give" or phase == "prologue-follow" or phase == "city-explore") and (self.stage == "p01_wake" or self.stage == "p02_shadow" or self.stage == "p02_escape" or self.stage == "p02_hidden") then -- 489
			self.stage = "idle" -- 495
			self.vignetteAlpha = 0 -- 496
			self.heartbeatHz = 0 -- 497
			self.heartbeatPulse = 0 -- 498
		end -- 498
	end -- 498
	local i = 0 -- 503
	do -- 503
		i = 0 -- 504
		while i < #ctx.events.rawEvents do -- 504
			local ev = ctx.events.rawEvents[i + 1] -- 505
			local ename = ev.name -- 506
			if ename == "prologueBeat" and ev.data.beat == "escapeRetry" and self.stage == "p02_escape" then -- 507
				self:retryEscape() -- 508
			elseif ename == "p04WallFlash" or ename == "wallPeekFlash" then -- 509
				if not self.p04TriggeredOnce and p.run.story.segments.p04_wall_flash ~= true then -- 510
					p.run.story.segments.p04_wall_flash = true -- 511
					self:triggerP04(p.player.x, p.player.y) -- 512
				end -- 512
			end -- 512
			i = i + 1 -- 504
		end -- 504
	end -- 504
	if not self.p04TriggeredOnce and p.run.story.segments.p04_wall_flash ~= true and not p.childMode and p.player.alive and p.partner.alive then -- 518
		local inPrologueCourtyard = (p.room.key == "prologue" or p.room.key == "city_night") and (p.phase == "prologue-follow" or p.phase == "city-explore") and p.player.x >= p.ox + 470 and p.player.x <= p.ox + 720 -- 519
		local inStreetWallRoot = p.room.key == "street" and p.player.x >= p.ox + 115 and p.player.x <= p.ox + 265 and self:hasAliveEnemy(p) -- 522
		local inS1WellRoot = p.room.key == "s1-crossroad" and p.player.x >= p.ox + 185 and p.player.x <= p.ox + 320 -- 525
		if inPrologueCourtyard or inStreetWallRoot or inS1WellRoot then -- 527
			p.run.story.segments.p04_wall_flash = true -- 528
			self:triggerP04(p.player.x, p.player.y) -- 529
		end -- 529
	end -- 529
end -- 471
function PrologueIntroPlugin.prototype.hasAliveEnemy(self, p) -- 534
	local i = 0 -- 535
	do -- 535
		i = 0 -- 536
		while i < #p.enemies do -- 536
			if p.enemies[i + 1].alive then -- 537
				return true -- 538
			end -- 538
			i = i + 1 -- 536
		end -- 536
	end -- 536
	return false -- 541
end -- 534
function PrologueIntroPlugin.prototype.stepP01(self, ctx, dt) -- 544
	self.stageElapsed = self.stageElapsed + dt -- 545
	local tick = ctx.p.ticks -- 546
	if not self.fireLoopActive then -- 548
		self.fireLoopActive = true -- 549
		ctx.audio:playLoop( -- 550
			"fe03_night_fire", -- 550
			"ambience", -- 550
			PROLOGUE_AUDIO.nightFire, -- 550
			0.34, -- 550
			tick -- 550
		) -- 550
	end -- 550
	if self.stageElapsed >= 0.12 then -- 552
		ctx.audio:playOnce( -- 553
			self:cueKey("p01_father_call"), -- 554
			"voice", -- 555
			PROLOGUE_AUDIO.fatherWake, -- 556
			0.92, -- 557
			"prologue:p01_call", -- 558
			tick -- 559
		) -- 559
	end -- 559
	if self.stageElapsed >= 1.9 then -- 562
		ctx.audio:playOnce( -- 563
			self:cueKey("p01_bed_press"), -- 564
			"sfx", -- 565
			PROLOGUE_AUDIO.bedCreak, -- 566
			0.68, -- 567
			"prologue:p01_bed_press", -- 568
			tick -- 569
		) -- 569
	end -- 569
	if self.stageElapsed >= ____exports.PROLOGUE_TIMINGS.p01Duration then -- 573
		if self.rehearsalSequence then -- 574
			self:enterStage("p02_shadow", ____exports.PROLOGUE_TIMINGS.p02ShadowDuration) -- 575
		elseif self.rehearsalActive then -- 576
			self.stageElapsed = ____exports.PROLOGUE_TIMINGS.p01Duration -- 577
			self.stage = "idle" -- 578
		else -- 578
			self.stageElapsed = ____exports.PROLOGUE_TIMINGS.p01Duration -- 581
		end -- 581
	end -- 581
end -- 544
function PrologueIntroPlugin.prototype.stepP02Shadow(self, ctx, dt) -- 586
	self.stageElapsed = self.stageElapsed + dt -- 587
	local tick = ctx.p.ticks -- 588
	if self.stageElapsed >= 0.08 then -- 590
		ctx.audio:playOnce( -- 591
			self:cueKey("p02_door_commotion"), -- 592
			"ambience", -- 593
			PROLOGUE_AUDIO.doorCommotion, -- 594
			0.62, -- 595
			"prologue:p02_commotion", -- 596
			tick -- 597
		) -- 597
	end -- 597
	if not self.motherBracePlayed and self.stageElapsed >= 0.32 then -- 600
		self.motherBracePlayed = true -- 601
		ctx.audio:playNpcCue( -- 602
			"fe03:mother_brace", -- 603
			"assets/audio/npc/mother_brace.wav", -- 604
			0.76, -- 605
			0.22, -- 606
			800, -- 607
			"sfx" -- 608
		) -- 608
	end -- 608
	if self.stageElapsed >= 0.65 then -- 611
		ctx.audio:playOnce( -- 612
			self:cueKey("p02_shadow_strike"), -- 613
			"sfx", -- 614
			PROLOGUE_AUDIO.shadowStrike, -- 615
			0.85, -- 616
			"prologue:p02_shadow_cut", -- 617
			tick -- 618
		) -- 618
	end -- 618
	if self.stageElapsed >= 1.02 then -- 621
		ctx.audio:playOnce( -- 622
			self:cueKey("p02_bowl_roll"), -- 623
			"sfx", -- 624
			PROLOGUE_AUDIO.bowlRoll, -- 625
			0.76, -- 626
			"prologue:p02_bowl_roll", -- 627
			tick -- 628
		) -- 628
	end -- 628
	if self.stageElapsed >= 1.85 then -- 631
		ctx.audio:playOnce( -- 632
			self:cueKey("p02_bowl_hit"), -- 633
			"sfx", -- 634
			PROLOGUE_AUDIO.bowlHit, -- 635
			0.9, -- 636
			"prologue:p02_bowl_hit", -- 637
			tick -- 638
		) -- 638
	end -- 638
	if self.stageElapsed >= ____exports.PROLOGUE_TIMINGS.p02ShadowDuration then -- 642
		if self.rehearsalActive then -- 643
			self:enterEscapeFromDoorway(false) -- 645
		else -- 645
			self.stageElapsed = ____exports.PROLOGUE_TIMINGS.p02ShadowDuration -- 648
		end -- 648
	end -- 648
end -- 586
function PrologueIntroPlugin.prototype.stepP02Escape(self, ctx, dt) -- 653
	self.stageElapsed = self.stageElapsed + dt -- 654
	local pRec = asRecord(ctx.p) -- 657
	local liveRemain = readNum(pRec, "escapeRemaining") -- 658
	if not self.rehearsalActive and liveRemain ~= nil then -- 659
		self.escapeRemaining = math.max(0, liveRemain) -- 660
	else -- 660
		self.escapeRemaining = math.max(0, self.escapeRemaining - dt) -- 662
	end -- 662
	if self.rehearsalActive then -- 666
		if ctx.input.moveX ~= 0 then -- 667
			self.escapePlayerX = clamp01(self.escapePlayerX + ctx.input.moveX * dt * 0.34) -- 668
		end -- 668
		if self.escapePlayerX >= 0.85 and ctx.input.interact.pressed or self.escapePlayerX >= 0.98 then -- 670
			self:enterHiddenCabinet() -- 671
			return -- 672
		end -- 672
	end -- 672
	if self.escapeRemaining <= 0 and (self.rehearsalActive or liveRemain == nil) then -- 677
		self:retryEscape() -- 678
		return -- 679
	end -- 679
	local urgency = clamp01(1 - self.escapeRemaining / math.max(0.01, self.escapeDuration)) -- 682
	self.heartbeatHz = ____exports.PROLOGUE_TIMINGS.heartbeatMinHz + urgency * (____exports.PROLOGUE_TIMINGS.heartbeatMaxHz - ____exports.PROLOGUE_TIMINGS.heartbeatMinHz) -- 683
	local prevCycle = math.floor(self.heartbeatPhase) -- 686
	self.heartbeatPhase = self.heartbeatPhase + dt * self.heartbeatHz -- 687
	local currCycle = math.floor(self.heartbeatPhase) -- 688
	if currCycle > prevCycle then -- 689
		self.heartbeatBeatCount = self.heartbeatBeatCount + 1 -- 690
		self.heartbeatPulse = 1 -- 691
		ctx.audio:playOnce( -- 692
			self:cueKey("p02_hb_" .. tostring(self.heartbeatBeatCount)), -- 693
			"sfx", -- 694
			PROLOGUE_AUDIO.heartbeat, -- 695
			0.44 + 0.48 * urgency, -- 696
			"prologue:p02_heartbeat:" .. tostring(self.heartbeatBeatCount), -- 697
			ctx.p.ticks -- 698
		) -- 698
	else -- 698
		local frac = self.heartbeatPhase - currCycle -- 702
		if frac >= 0.2 and frac <= 0.28 then -- 703
			self.heartbeatPulse = math.max(self.heartbeatPulse, 0.56) -- 704
		end -- 704
		self.heartbeatPulse = math.max(0, self.heartbeatPulse - dt * 3.8) -- 706
	end -- 706
	self.vignetteAlpha = clamp01(0.14 + urgency * 0.54 + self.heartbeatPulse * 0.16) -- 710
end -- 653
function PrologueIntroPlugin.prototype.stepP02Hidden(self, ctx, dt) -- 713
	self.stageElapsed = self.stageElapsed + dt -- 714
	local tick = ctx.p.ticks -- 715
	ctx.audio:playOnce( -- 717
		self:cueKey("p02_cabinet_shut"), -- 718
		"sfx", -- 719
		PROLOGUE_AUDIO.cabinetShut, -- 720
		0.78, -- 721
		"prologue:p02_cabinet_shut", -- 722
		tick -- 723
	) -- 723
	if self.stageElapsed >= ____exports.PROLOGUE_TIMINGS.p02HiddenFadeOut then -- 727
		self.vignetteAlpha = 0 -- 728
	else -- 728
		self.vignetteAlpha = self.hiddenStartVignette * (1 - self.stageElapsed / ____exports.PROLOGUE_TIMINGS.p02HiddenFadeOut) -- 730
	end -- 730
	self.heartbeatHz = 0 -- 733
	self.heartbeatPulse = 0 -- 734
	if self.stageElapsed >= 0.3 then -- 737
		ctx.audio:playOnce( -- 738
			self:cueKey("p02_footsteps_fade"), -- 739
			"sfx", -- 740
			PROLOGUE_AUDIO.footstepsFade, -- 741
			0.65, -- 742
			"prologue:p02_footsteps_fade", -- 743
			tick -- 744
		) -- 744
	end -- 744
	if self.stageElapsed >= ____exports.PROLOGUE_TIMINGS.p02HiddenLinger then -- 748
		self.stageElapsed = ____exports.PROLOGUE_TIMINGS.p02HiddenLinger -- 749
		self.vignetteAlpha = 0 -- 750
	end -- 750
end -- 713
function PrologueIntroPlugin.prototype.stepP04(self, ctx, dt) -- 754
	if self.p04Elapsed == 0 then -- 755
		ctx.audio:playOnce( -- 756
			self:cueKey("p04_gunflash"), -- 757
			"sfx", -- 758
			PROLOGUE_AUDIO.distantGunflash, -- 759
			0.78, -- 760
			"prologue:p04_gunflash", -- 761
			ctx.p.ticks -- 762
		) -- 762
	end -- 762
	self.p04Elapsed = self.p04Elapsed + dt -- 765
	self:recomputeP04Weights() -- 766
	if self.p04Elapsed >= ____exports.PROLOGUE_TIMINGS.p04FlashDuration then -- 767
		self.p04Elapsed = ____exports.PROLOGUE_TIMINGS.p04FlashDuration -- 768
		self.p04FlashIntensity = 0 -- 769
		self.p04Active = false -- 770
		self.p04PostHintAlpha = 0.42 -- 772
	end -- 772
end -- 754
function PrologueIntroPlugin.prototype.drawActorsOverlay(self, fgDraw, fgGlow, worldArt, ctx) -- 777
	if self.stage == "p02_escape" and not self.rehearsalActive and (ctx.p.room.key == "prologue" or ctx.p.room.key == "city_night") then -- 783
		local cam = ctx.cam -- 784
		local cabX = cam:sx(ctx.p.ox + PROLOGUE_CABINET_X + 18) -- 785
		local cabY = cam:sy(0, 0) -- 786
		local pulse = 0.65 + 0.35 * math.sin(self.stageElapsed * 6.5) -- 787
		local sway = math.sin(self.stageElapsed * 9) * cam:len(2.5) -- 788
		fillRadialGlow( -- 790
			fgGlow, -- 791
			cabX + sway, -- 792
			cabY + cam:len(34), -- 793
			cam:len(38), -- 794
			cam:len(46), -- 795
			Color( -- 796
				232, -- 796
				178, -- 796
				104, -- 796
				math.floor(68 * pulse + 0.5) -- 796
			), -- 796
			Color(186, 118, 56, 0), -- 797
			14 -- 798
		) -- 798
		fgDraw:drawSegment( -- 800
			Vec2( -- 801
				cabX + sway, -- 801
				cabY + cam:len(4) -- 801
			), -- 801
			Vec2( -- 802
				cabX + sway, -- 802
				cabY + cam:len(54) -- 802
			), -- 802
			2, -- 803
			Color( -- 804
				238, -- 804
				198, -- 804
				134, -- 804
				math.floor(165 * pulse + 0.5) -- 804
			) -- 804
		) -- 804
	end -- 804
	if not self.p04Active and self.p04PostHintAlpha <= 0.01 then -- 807
		return -- 808
	end -- 808
	self:drawP04WorldAction(fgDraw, fgGlow, worldArt, ctx) -- 810
end -- 777
function PrologueIntroPlugin.prototype.drawCutsceneOverlay(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 814
	if self.stage == "p01_wake" then -- 821
		self:drawP01Wake( -- 822
			uiDraw, -- 822
			uiInkDraw, -- 822
			uiArt, -- 822
			uiGlow, -- 822
			ctx -- 822
		) -- 822
		return true -- 823
	end -- 823
	if self.stage == "p02_shadow" then -- 825
		self:drawP02ShadowAndBowl( -- 826
			uiDraw, -- 826
			uiInkDraw, -- 826
			uiArt, -- 826
			uiGlow, -- 826
			ctx -- 826
		) -- 826
		return true -- 827
	end -- 827
	if self.stage == "p02_escape" then -- 829
		self:drawP02EscapeVignette(uiDraw, uiInkDraw, uiGlow, ctx) -- 830
		return true -- 832
	end -- 832
	if self.stage == "p02_hidden" then -- 834
		self:drawP02HiddenCabinet( -- 835
			uiDraw, -- 835
			uiInkDraw, -- 835
			uiArt, -- 835
			uiGlow, -- 835
			ctx -- 835
		) -- 835
		return true -- 836
	end -- 836
	return false -- 838
end -- 814
function PrologueIntroPlugin.prototype.drawP01Wake(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 843
	local w = ctx.uiW -- 850
	local h = ctx.uiH -- 851
	local t = self.stageElapsed -- 852
	uiDraw:drawRect( -- 855
		Rect(0, 0, w, h), -- 855
		Color(6, 7, 11, 255) -- 855
	) -- 855
	local wakeOpen = smoothstep(0.75, 2.1, t) -- 858
	local blinkDip = t >= 1.25 and t <= 1.62 and math.sin((t - 1.25) / 0.37 * math.pi) * 0.24 or 0 -- 859
	local eyeOpen = clamp01(wakeOpen - blinkDip) -- 860
	local sitPan = smoothstep(2.65, 3.85, t) -- 861
	local handPress = smoothstep(1.75, 2.35, t) * (1 - smoothstep(3.15, 3.85, t) * 0.65) -- 862
	local fadeOut = 1 - smoothstep(3.72, 4, t) -- 863
	if eyeOpen > 0.01 then -- 865
		local panX = -sitPan * w * 0.16 -- 866
		local sitLiftY = sitPan * h * 0.06 -- 867
		local fireFlicker = 0.84 + 0.16 * math.sin(t * 9.5) * math.cos(t * 5.2) -- 868
		fillVGradRect( -- 871
			uiDraw, -- 872
			0, -- 873
			0, -- 874
			w, -- 875
			h, -- 876
			Color( -- 877
				16, -- 877
				14, -- 877
				18, -- 877
				math.floor(255 * eyeOpen * fadeOut + 0.5) -- 877
			), -- 877
			Color( -- 878
				34, -- 878
				24, -- 878
				24, -- 878
				math.floor(255 * eyeOpen * fadeOut + 0.5) -- 878
			) -- 878
		) -- 878
		uiArt:tryPlacePath( -- 880
			"assets/art/tex_diorama_ming.clip|ming_cloth", -- 881
			"p01_canopy_linen", -- 882
			w * 0.5 + panX * 0.45 + math.sin(t * 1.1) * 6, -- 883
			h * 0.62 - sitLiftY * 0.5, -- 884
			w * 1.32, -- 885
			h * 0.84, -- 886
			{ -- 887
				color = Color(74, 62, 54, 255), -- 888
				opacity = 0.44 * eyeOpen * fadeOut, -- 889
				smooth = true, -- 890
				layer = -2 -- 891
			} -- 891
		) -- 891
		fillRadialGlow( -- 895
			uiGlow, -- 896
			w * 0.34 + panX * 0.4, -- 897
			h * 0.62 - sitLiftY, -- 898
			w * 0.42, -- 899
			h * 0.36, -- 900
			Color( -- 901
				186, -- 901
				108, -- 901
				56, -- 901
				math.floor(68 * fireFlicker * eyeOpen * fadeOut + 0.5) -- 901
			), -- 901
			Color(120, 52, 28, 0), -- 902
			18 -- 903
		) -- 903
		local fold = 0 -- 906
		do -- 906
			fold = 0 -- 907
			while fold < 11 do -- 907
				local fx = w * (0.04 + fold * 0.095) + panX * 0.55 + math.sin(t * 1.4 + fold) * 4 -- 908
				local fw = 22 + fold % 3 * 10 -- 909
				local col = fold & 1 == 0 and Color( -- 910
					52, -- 911
					42, -- 911
					36, -- 911
					math.floor(48 * eyeOpen * fadeOut + 0.5) -- 911
				) or Color( -- 912
					24, -- 912
					20, -- 912
					22, -- 912
					math.floor(62 * eyeOpen * fadeOut + 0.5) -- 912
				) -- 912
				fillHGradRect( -- 913
					uiDraw, -- 913
					fx, -- 913
					h * 0.24, -- 913
					fw, -- 913
					h * 0.72, -- 913
					Color(col.r, col.g, col.b, 0), -- 913
					col -- 913
				) -- 913
				fold = fold + 1 -- 907
			end -- 907
		end -- 907
		local doorVis = smoothstep(2.25, 3.2, t) -- 917
		if doorVis > 0.01 then -- 918
			local doorX = w * 0.84 + panX * 0.95 -- 919
			local crackW = 14 + sitPan * 18 -- 920
			local doorBot = h * 0.14 - sitLiftY * 0.4 -- 921
			local doorH = h * 0.72 -- 922
			uiDraw:drawRect( -- 924
				Rect(doorX - 46, doorBot, 46, doorH), -- 924
				Color( -- 924
					14, -- 924
					12, -- 924
					14, -- 924
					math.floor(235 * doorVis * fadeOut + 0.5) -- 924
				) -- 924
			) -- 924
			uiDraw:drawRect( -- 925
				Rect(doorX + crackW, doorBot, 54, doorH), -- 925
				Color( -- 925
					14, -- 925
					12, -- 925
					14, -- 925
					math.floor(235 * doorVis * fadeOut + 0.5) -- 925
				) -- 925
			) -- 925
			fillVGradRect( -- 927
				uiDraw, -- 928
				doorX, -- 929
				doorBot, -- 930
				crackW, -- 931
				doorH, -- 932
				Color( -- 933
					142, -- 933
					168, -- 933
					186, -- 933
					math.floor(170 * doorVis * fadeOut + 0.5) -- 933
				), -- 933
				Color( -- 934
					214, -- 934
					168, -- 934
					118, -- 934
					math.floor(195 * doorVis * fireFlicker * fadeOut + 0.5) -- 934
				) -- 934
			) -- 934
			fillGradQuad( -- 936
				uiGlow, -- 937
				doorX, -- 938
				doorBot, -- 938
				Color( -- 938
					164, -- 938
					188, -- 938
					204, -- 938
					math.floor(64 * doorVis * fadeOut + 0.5) -- 938
				), -- 938
				doorX + crackW, -- 939
				doorBot, -- 939
				Color( -- 939
					214, -- 939
					164, -- 939
					108, -- 939
					math.floor(54 * doorVis * fadeOut + 0.5) -- 939
				), -- 939
				doorX - 135, -- 940
				doorBot - 40, -- 940
				Color(120, 148, 170, 0), -- 940
				doorX - 190, -- 941
				doorBot + doorH * 0.48, -- 941
				Color(180, 130, 82, 0) -- 941
			) -- 941
		end -- 941
		local bedTopY = h * 0.27 - sitLiftY -- 946
		local dipX = w * 0.52 + panX * 0.7 -- 947
		local pressDepth = 22 * handPress -- 948
		uiDraw:drawPolygon( -- 950
			{ -- 950
				Vec2(0, 0), -- 951
				Vec2(w, 0), -- 952
				Vec2(w, bedTopY + 10), -- 953
				Vec2(dipX + 110, bedTopY + 6), -- 954
				Vec2(dipX + 38, bedTopY - pressDepth * 0.85), -- 955
				Vec2(dipX - 34, bedTopY - pressDepth), -- 956
				Vec2(dipX - 108, bedTopY + 5), -- 957
				Vec2(0, bedTopY + 12) -- 958
			}, -- 958
			Color( -- 959
				30, -- 959
				27, -- 959
				32, -- 959
				math.floor(248 * eyeOpen * fadeOut + 0.5) -- 959
			) -- 959
		) -- 959
		uiInkDraw:drawSegment( -- 962
			Vec2(dipX - 96, bedTopY + 4), -- 963
			Vec2(dipX - 30, bedTopY - pressDepth + 2), -- 964
			1.6, -- 965
			Color( -- 966
				124, -- 966
				114, -- 966
				102, -- 966
				math.floor(145 * eyeOpen * fadeOut + 0.5) -- 966
			) -- 966
		) -- 966
		uiInkDraw:drawSegment( -- 968
			Vec2(dipX - 30, bedTopY - pressDepth + 2), -- 969
			Vec2(dipX + 38, bedTopY - pressDepth * 0.85 + 2), -- 970
			1.4, -- 971
			Color( -- 972
				92, -- 972
				82, -- 972
				74, -- 972
				math.floor(165 * eyeOpen * fadeOut + 0.5) -- 972
			) -- 972
		) -- 972
		uiInkDraw:drawSegment( -- 974
			Vec2(dipX + 38, bedTopY - pressDepth * 0.85 + 2), -- 975
			Vec2(dipX + 106, bedTopY + 5), -- 976
			1.5, -- 977
			Color( -- 978
				138, -- 978
				122, -- 978
				106, -- 978
				math.floor(140 * eyeOpen * fadeOut + 0.5) -- 978
			) -- 978
		) -- 978
		if handPress > 0.02 then -- 982
			local hx = dipX -- 983
			local hy = bedTopY - pressDepth + 12 -- 984
			local handOp = handPress * fadeOut -- 985
			local warmR = math.floor(218 + 26 * fireFlicker + 0.5) -- 986
			local warmG = math.floor(192 + 18 * fireFlicker + 0.5) -- 987
			local warmB = math.floor(172 + 10 * fireFlicker + 0.5) -- 988
			if not uiArt:tryPlacePath( -- 989
				"assets/art/cutscene_story_parts.clip|prologue_father_hand", -- 990
				"p01_father_hand", -- 991
				hx + 18, -- 992
				hy + 32, -- 993
				360, -- 994
				295, -- 995
				{ -- 996
					anchorX = 0.48, -- 997
					anchorY = 0.36, -- 998
					color = Color(warmR, warmG, warmB, 255), -- 999
					opacity = handOp, -- 1000
					smooth = true, -- 1001
					layer = 2 -- 1002
				} -- 1002
			) then -- 1002
				local ha = math.floor(245 * handOp + 0.5) -- 1005
				uiDraw:drawPolygon( -- 1006
					{ -- 1006
						Vec2(hx - 62, hy + 135), -- 1007
						Vec2(hx - 14, hy + 142), -- 1008
						Vec2(hx + 8, hy + 28), -- 1009
						Vec2(hx - 36, hy + 24) -- 1010
					}, -- 1010
					Color(42, 46, 54, ha) -- 1011
				) -- 1011
				uiDraw:drawPolygon( -- 1012
					{ -- 1012
						Vec2(hx - 38, hy + 26), -- 1013
						Vec2(hx + 16, hy + 28), -- 1014
						Vec2(hx + 34, hy + 2), -- 1015
						Vec2(hx + 22, hy - 14), -- 1016
						Vec2(hx - 26, hy - 12), -- 1017
						Vec2(hx - 42, hy + 4) -- 1018
					}, -- 1018
					Color(148, 112, 86, ha) -- 1019
				) -- 1019
			end -- 1019
		end -- 1019
	end -- 1019
	local lidH = h * 0.52 * (1 - eyeOpen) -- 1025
	if lidH > 1 then -- 1026
		ctx.uiMask:drawRect( -- 1027
			Rect(0, h - lidH, w, lidH), -- 1027
			Color(5, 6, 9, 255) -- 1027
		) -- 1027
		ctx.uiMask:drawRect( -- 1028
			Rect(0, 0, w, lidH), -- 1028
			Color(5, 6, 9, 255) -- 1028
		) -- 1028
		local feather = math.min(46, h * 0.08) -- 1029
		fillVGradRect( -- 1030
			ctx.uiMask, -- 1030
			0, -- 1030
			h - lidH - feather, -- 1030
			w, -- 1030
			feather, -- 1030
			Color(5, 6, 9, 0), -- 1030
			Color(5, 6, 9, 235) -- 1030
		) -- 1030
		fillVGradRect( -- 1031
			ctx.uiMask, -- 1031
			0, -- 1031
			lidH, -- 1031
			w, -- 1031
			feather, -- 1031
			Color(5, 6, 9, 235), -- 1031
			Color(5, 6, 9, 0) -- 1031
		) -- 1031
	end -- 1031
	if self.rehearsalActive then -- 1035
		local callAlpha = smoothstep(0.1, 0.32, t) * (1 - smoothstep(1.05, 1.55, t)) -- 1036
		if callAlpha > 0.02 then -- 1037
			drawSilkVeil( -- 1038
				uiDraw, -- 1038
				uiArt, -- 1038
				"p01_call_veil", -- 1038
				w * 0.5, -- 1038
				h * 0.14, -- 1038
				240, -- 1038
				44, -- 1038
				PALETTE.inkWash, -- 1038
				0.72 * callAlpha, -- 1038
				0 -- 1038
			) -- 1038
			ctx.texts:put( -- 1039
				"sm", -- 1040
				"「小满。」", -- 1041
				w * 0.5, -- 1042
				h * 0.14, -- 1043
				toColor(PALETTE.textBright), -- 1044
				0.5, -- 1045
				0.5, -- 1046
				"Center", -- 1047
				2, -- 1048
				callAlpha, -- 1049
				0.08 -- 1050
			) -- 1050
		end -- 1050
	end -- 1050
end -- 843
function PrologueIntroPlugin.prototype.drawP02ShadowAndBowl(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 1058
	local w = ctx.uiW -- 1065
	local h = ctx.uiH -- 1066
	local t = self.stageElapsed -- 1067
	local fireFlicker = 0.85 + 0.15 * math.sin(t * 14) -- 1068
	local floorY = h * 0.25 -- 1071
	fillVGradRect( -- 1072
		uiDraw, -- 1072
		0, -- 1072
		floorY, -- 1072
		w, -- 1072
		h - floorY, -- 1072
		Color(38, 30, 28, 255), -- 1072
		Color(20, 18, 24, 255) -- 1072
	) -- 1072
	fillVGradRect( -- 1073
		uiDraw, -- 1073
		0, -- 1073
		0, -- 1073
		w, -- 1073
		floorY, -- 1073
		Color(12, 12, 16, 255), -- 1073
		Color(28, 24, 24, 255) -- 1073
	) -- 1073
	uiArt:tryPlacePath( -- 1074
		"assets/art/tex_diorama_ming.clip|ming_brick", -- 1074
		"p02_wall_brick_l", -- 1074
		w * 0.25, -- 1074
		floorY + (h - floorY) * 0.5, -- 1074
		w * 0.52, -- 1074
		h - floorY, -- 1074
		{ -- 1074
			color = Color(72, 60, 54, 255), -- 1075
			opacity = 0.52, -- 1076
			smooth = true, -- 1077
			layer = -4 -- 1078
		} -- 1078
	) -- 1078
	uiArt:tryPlacePath( -- 1080
		"assets/art/tex_diorama_ming.clip|ming_brick", -- 1080
		"p02_wall_brick_r", -- 1080
		w * 0.75, -- 1080
		floorY + (h - floorY) * 0.5, -- 1080
		w * 0.52, -- 1080
		h - floorY, -- 1080
		{ -- 1080
			color = Color(64, 54, 50, 255), -- 1081
			opacity = 0.52, -- 1082
			smooth = true, -- 1083
			layer = -4 -- 1084
		} -- 1084
	) -- 1084
	uiArt:tryPlacePath( -- 1086
		"assets/art/tex_diorama_ming.clip|ming_stone", -- 1086
		"p02_floor_stone", -- 1086
		w * 0.5, -- 1086
		floorY * 0.5, -- 1086
		w, -- 1086
		floorY, -- 1086
		{ -- 1086
			color = Color(62, 58, 56, 255), -- 1087
			opacity = 0.48, -- 1088
			smooth = true, -- 1089
			layer = -3 -- 1090
		} -- 1090
	) -- 1090
	fillRadialGlow( -- 1094
		uiGlow, -- 1095
		w * 0.12, -- 1096
		floorY + h * 0.28, -- 1097
		w * 0.52, -- 1098
		h * 0.44, -- 1099
		Color( -- 1100
			198, -- 1100
			116, -- 1100
			56, -- 1100
			math.floor(78 * fireFlicker + 0.5) -- 1100
		), -- 1100
		Color(120, 50, 24, 0), -- 1101
		18 -- 1102
	) -- 1102
	local cutProg = smoothstep(0.62, 1.05, t) -- 1106
	local tremble = math.sin(t * 18) * 3 -- 1107
	local p1X = w * 0.42 + tremble -- 1108
	local p2X = w * 0.56 - tremble * 0.6 -- 1109
	local parentDrop = cutProg * 36 -- 1110
	uiInkDraw:drawPolygon( -- 1111
		{ -- 1111
			Vec2(p1X - 42, floorY), -- 1112
			Vec2(p1X + 34, floorY), -- 1113
			Vec2(p1X + 26 + cutProg * 26, floorY + 218 - parentDrop), -- 1114
			Vec2(p1X - 28 + cutProg * 14, floorY + 226 - parentDrop) -- 1115
		}, -- 1115
		Color(10, 9, 13, 212) -- 1116
	) -- 1116
	uiInkDraw:drawCircle( -- 1117
		Vec2(p1X + cutProg * 20, floorY + 248 - parentDrop), -- 1117
		24, -- 1117
		Color(10, 9, 13, 212) -- 1117
	) -- 1117
	uiInkDraw:drawPolygon( -- 1118
		{ -- 1118
			Vec2(p2X - 36, floorY), -- 1119
			Vec2(p2X + 32, floorY), -- 1120
			Vec2(p2X + 20 + cutProg * 32, floorY + 186 - parentDrop * 0.8), -- 1121
			Vec2(p2X - 24 + cutProg * 18, floorY + 194 - parentDrop * 0.8) -- 1122
		}, -- 1122
		Color(11, 10, 14, 202) -- 1123
	) -- 1123
	uiInkDraw:drawCircle( -- 1124
		Vec2(p2X - 2 + cutProg * 26, floorY + 214 - parentDrop * 0.8), -- 1124
		21, -- 1124
		Color(11, 10, 14, 202) -- 1124
	) -- 1124
	if cutProg > 0.01 then -- 1127
		local sx = w * (0.02 + cutProg * 0.46) -- 1128
		uiInkDraw:drawPolygon( -- 1129
			{ -- 1129
				Vec2(0, floorY), -- 1130
				Vec2(sx + 58, floorY), -- 1131
				Vec2(sx + 135, h), -- 1132
				Vec2(0, h) -- 1133
			}, -- 1133
			Color( -- 1134
				6, -- 1134
				6, -- 1134
				10, -- 1134
				math.floor(234 * cutProg + 0.5) -- 1134
			) -- 1134
		) -- 1134
		uiInkDraw:drawPolygon( -- 1135
			{ -- 1135
				Vec2(sx + 20, floorY + 160), -- 1136
				Vec2(sx + 275 * cutProg, floorY + 260), -- 1137
				Vec2(sx + 268 * cutProg, floorY + 276), -- 1138
				Vec2(sx + 14, floorY + 178) -- 1139
			}, -- 1139
			Color( -- 1140
				5, -- 1140
				5, -- 1140
				8, -- 1140
				math.floor(232 * cutProg + 0.5) -- 1140
			) -- 1140
		) -- 1140
	end -- 1140
	local threshX = w * 0.66 -- 1144
	uiDraw:drawRect( -- 1145
		Rect(threshX, floorY - 22, 26, 30), -- 1145
		Color(54, 38, 28, 255), -- 1145
		1.2, -- 1145
		Color(112, 86, 62, 210) -- 1145
	) -- 1145
	uiInkDraw:drawSegment( -- 1146
		Vec2(threshX, floorY + 8), -- 1146
		Vec2(threshX + 26, floorY + 8), -- 1146
		1.6, -- 1146
		Color(156, 128, 96, 200) -- 1146
	) -- 1146
	local rollK = smoothstep(0.98, 1.85, t) -- 1149
	if t >= 0.96 then -- 1150
		local startX = w * 0.14 -- 1151
		local stopX = threshX - 22 -- 1152
		local bx = startX + (stopX - startX) * rollK -- 1153
		local bounce = rollK < 1 and math.abs(math.sin(rollK * math.pi * 3.5)) * (1 - rollK) * 18 or 0 -- 1154
		local by = floorY + 14 + bounce -- 1155
		uiInkDraw:drawEllipse( -- 1157
			Vec2(bx, floorY + 2), -- 1157
			22, -- 1157
			5.2, -- 1157
			Color(6, 6, 10, 175) -- 1157
		) -- 1157
		if not uiArt:tryPlacePath( -- 1158
			"assets/art/cutscene_story_parts.clip|prologue_bowl_roll", -- 1159
			"p02_rolling_bowl", -- 1160
			bx, -- 1161
			by, -- 1162
			58, -- 1163
			46, -- 1164
			{ -- 1165
				anchorX = 0.5, -- 1166
				anchorY = 0.5, -- 1167
				angle = rollK * 580, -- 1168
				smooth = true, -- 1169
				layer = 5 -- 1170
			} -- 1170
		) then -- 1170
			uiInkDraw:drawCircle( -- 1173
				Vec2(bx, by), -- 1173
				16, -- 1173
				Color(168, 164, 152, 245) -- 1173
			) -- 1173
		end -- 1173
		if t >= 1.84 then -- 1175
			local impact = 1 - smoothstep(1.84, 2, t) -- 1176
			if impact > 0.02 then -- 1177
				uiInkDraw:drawSegment( -- 1178
					Vec2(threshX - 2, floorY + 8), -- 1179
					Vec2(threshX - 14 - (1 - impact) * 12, floorY + 18 + (1 - impact) * 8), -- 1180
					1.4, -- 1181
					Color( -- 1182
						220, -- 1182
						210, -- 1182
						194, -- 1182
						math.floor(210 * impact + 0.5) -- 1182
					) -- 1182
				) -- 1182
			end -- 1182
		end -- 1182
	end -- 1182
	local wobble = math.sin(t * 11) * 4 -- 1189
	if not uiArt:tryPlacePath( -- 1190
		"assets/art/cutscene_well_museum.clip|prologue_cabinet_doors", -- 1191
		"p02_shadow_cabinet_edge", -- 1192
		w + 22 + wobble * 0.4, -- 1193
		floorY + 88, -- 1194
		195, -- 1195
		198, -- 1196
		{ -- 1197
			anchorX = 0.5, -- 1198
			anchorY = 0.5, -- 1199
			color = Color(172, 152, 134, 255), -- 1200
			opacity = 0.96, -- 1201
			smooth = true, -- 1202
			layer = 3 -- 1203
		} -- 1203
	) then -- 1203
		uiDraw:drawRect( -- 1206
			Rect(w - 72 + wobble * 0.3, floorY, 64, 142), -- 1206
			Color(42, 30, 24, 250), -- 1206
			1.1, -- 1206
			Color(94, 72, 54, 180) -- 1206
		) -- 1206
	end -- 1206
	uiInkDraw:drawRect( -- 1210
		Rect(0, h - 46, w, 46), -- 1210
		Color(6, 8, 12, 244) -- 1210
	) -- 1210
	uiInkDraw:drawRect( -- 1211
		Rect(0, 0, w, 46), -- 1211
		Color(6, 8, 12, 244) -- 1211
	) -- 1211
end -- 1058
function PrologueIntroPlugin.prototype.drawP02EscapeVignette(self, uiDraw, uiInkDraw, uiGlow, ctx) -- 1216
	local w = ctx.uiW -- 1222
	local h = ctx.uiH -- 1223
	local a = clamp01(self.vignetteAlpha) -- 1224
	if a > 0.005 then -- 1226
		local edgeX = w * (0.09 + 0.06 * a) -- 1227
		local edgeY = h * (0.11 + 0.07 * a) -- 1228
		local peakA = math.floor(168 * a + 0.5) -- 1229
		local deep = PALETTE.crimsonDeep -- 1230
		local rouge = PALETTE.rouge -- 1231
		local cEdge = Color(deep.r, deep.g, deep.b, peakA) -- 1232
		local cZero = Color(deep.r, deep.g, deep.b, 0) -- 1233
		fillHGradRect( -- 1235
			uiDraw, -- 1235
			0, -- 1235
			0, -- 1235
			edgeX, -- 1235
			h, -- 1235
			cEdge, -- 1235
			cZero -- 1235
		) -- 1235
		fillHGradRect( -- 1236
			uiDraw, -- 1236
			w - edgeX, -- 1236
			0, -- 1236
			edgeX, -- 1236
			h, -- 1236
			cZero, -- 1236
			cEdge -- 1236
		) -- 1236
		fillVGradRect( -- 1237
			uiDraw, -- 1237
			0, -- 1237
			0, -- 1237
			w, -- 1237
			edgeY, -- 1237
			cEdge, -- 1237
			cZero -- 1237
		) -- 1237
		fillVGradRect( -- 1238
			uiDraw, -- 1238
			0, -- 1238
			h - edgeY, -- 1238
			w, -- 1238
			edgeY, -- 1238
			cZero, -- 1238
			cEdge -- 1238
		) -- 1238
		if self.heartbeatPulse > 0.02 then -- 1241
			local pa = math.floor(62 * self.heartbeatPulse * a + 0.5) -- 1242
			local cPulse = Color(rouge.r, rouge.g, rouge.b, pa) -- 1243
			local cPulseZero = Color(rouge.r, rouge.g, rouge.b, 0) -- 1244
			fillHGradRect( -- 1245
				uiGlow, -- 1245
				0, -- 1245
				0, -- 1245
				edgeX * 0.72, -- 1245
				h, -- 1245
				cPulse, -- 1245
				cPulseZero -- 1245
			) -- 1245
			fillHGradRect( -- 1246
				uiGlow, -- 1246
				w - edgeX * 0.72, -- 1246
				0, -- 1246
				edgeX * 0.72, -- 1246
				h, -- 1246
				cPulseZero, -- 1246
				cPulse -- 1246
			) -- 1246
		end -- 1246
	end -- 1246
	if self.rehearsalActive then -- 1251
		local groundY = h * 0.24 -- 1252
		local doorX = w * 0.14 -- 1253
		local cabX = w * 0.8 -- 1254
		local childX = doorX + (cabX - doorX) * self.escapePlayerX -- 1255
		local wobble = math.sin(self.stageElapsed * 9.5) * 4 -- 1256
		uiInkDraw:drawRect( -- 1259
			Rect(doorX - 18, groundY, 16, 130), -- 1259
			Color(48, 36, 28, 220) -- 1259
		) -- 1259
		uiDraw:drawCircle( -- 1260
			Vec2(doorX + 18, groundY + 8), -- 1260
			8, -- 1260
			Color(168, 164, 152, 220) -- 1260
		) -- 1260
		uiDraw:drawRect( -- 1262
			Rect(cabX, groundY, 74, 108), -- 1262
			Color(42, 31, 24, 240), -- 1262
			1.2, -- 1262
			Color(118, 92, 68, 195) -- 1262
		) -- 1262
		uiInkDraw:drawSegment( -- 1263
			Vec2(cabX + 8 + wobble * 0.5, groundY + 6), -- 1263
			Vec2(cabX + 8 + wobble * 0.5, groundY + 100), -- 1263
			2.2, -- 1263
			Color(176, 144, 106, 210) -- 1263
		) -- 1263
		if not ctx.uiArt:tryPlaceRun( -- 1265
			"child", -- 1265
			"p02_escape_child", -- 1265
			childX, -- 1265
			groundY, -- 1265
			46, -- 1265
			74, -- 1265
			self.stageElapsed * 1.8, -- 1265
			{facing = 1, layer = 3} -- 1265
		) then -- 1265
			uiDraw:drawRect( -- 1269
				Rect(childX - 12, groundY, 24, 54), -- 1269
				Color(168, 72, 54, 235) -- 1269
			) -- 1269
		end -- 1269
	end -- 1269
end -- 1216
function PrologueIntroPlugin.prototype.drawP02HiddenCabinet(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 1276
	local w = ctx.uiW -- 1283
	local h = ctx.uiH -- 1284
	local t = self.stageElapsed -- 1285
	local closeK = smoothstep(0, 0.26, t) -- 1286
	local doorW = w * (1.28 - 0.22 * closeK) -- 1289
	local doorH = h * 1.16 -- 1290
	local placedDoors = uiArt:tryPlacePath( -- 1291
		"assets/art/cutscene_well_museum.clip|prologue_cabinet_doors", -- 1292
		"p02_hidden_cabinet_doors", -- 1293
		w * 0.5, -- 1294
		h * 0.5, -- 1295
		doorW, -- 1296
		doorH, -- 1297
		{ -- 1298
			anchorX = 0.5, -- 1299
			anchorY = 0.5, -- 1300
			color = Color(78, 66, 56, 255), -- 1301
			opacity = 0.98, -- 1302
			smooth = true, -- 1303
			layer = 3 -- 1304
		} -- 1304
	) -- 1304
	if not placedDoors then -- 1307
		local slitW = w * (0.28 - 0.21 * closeK) -- 1308
		local leftW = (w - slitW) * 0.5 -- 1309
		uiDraw:drawRect( -- 1310
			Rect(0, 0, leftW, h), -- 1310
			Color(7, 7, 10, 248) -- 1310
		) -- 1310
		uiDraw:drawRect( -- 1311
			Rect(w - leftW, 0, leftW, h), -- 1311
			Color(7, 7, 10, 248) -- 1311
		) -- 1311
		uiInkDraw:drawSegment( -- 1312
			Vec2(leftW, 0), -- 1312
			Vec2(leftW, h), -- 1312
			1.4, -- 1312
			Color(66, 52, 40, 175) -- 1312
		) -- 1312
		uiInkDraw:drawSegment( -- 1313
			Vec2(w - leftW, 0), -- 1313
			Vec2(w - leftW, h), -- 1313
			1.4, -- 1313
			Color(66, 52, 40, 175) -- 1313
		) -- 1313
	else -- 1313
		local edgeW = w * 0.24 -- 1316
		fillHGradRect( -- 1317
			uiInkDraw, -- 1317
			0, -- 1317
			0, -- 1317
			edgeW, -- 1317
			h, -- 1317
			Color(5, 6, 9, 232), -- 1317
			Color(5, 6, 9, 0) -- 1317
		) -- 1317
		fillHGradRect( -- 1318
			uiInkDraw, -- 1318
			w - edgeW, -- 1318
			0, -- 1318
			edgeW, -- 1318
			h, -- 1318
			Color(5, 6, 9, 0), -- 1318
			Color(5, 6, 9, 232) -- 1318
		) -- 1318
	end -- 1318
	local footFade = 1 - smoothstep(0.3, 0.8, t) -- 1322
	if footFade > 0.02 then -- 1323
		local shadowX = w * 0.5 + (1 - footFade) * 38 -- 1324
		fillRadialGlow( -- 1325
			uiGlow, -- 1326
			shadowX, -- 1327
			h * 0.42, -- 1328
			32, -- 1329
			90, -- 1330
			Color( -- 1331
				148, -- 1331
				168, -- 1331
				184, -- 1331
				math.floor(32 * footFade + 0.5) -- 1331
			), -- 1331
			Color(90, 110, 130, 0), -- 1332
			12 -- 1333
		) -- 1333
	end -- 1333
	if self.vignetteAlpha > 0.005 then -- 1338
		local a = math.floor(140 * self.vignetteAlpha + 0.5) -- 1339
		local edge = w * 0.08 -- 1340
		fillHGradRect( -- 1341
			uiInkDraw, -- 1341
			0, -- 1341
			0, -- 1341
			edge, -- 1341
			h, -- 1341
			Color(124, 38, 42, a), -- 1341
			Color(124, 38, 42, 0) -- 1341
		) -- 1341
		fillHGradRect( -- 1342
			uiInkDraw, -- 1342
			w - edge, -- 1342
			0, -- 1342
			edge, -- 1342
			h, -- 1342
			Color(124, 38, 42, 0), -- 1342
			Color(124, 38, 42, a) -- 1342
		) -- 1342
	end -- 1342
end -- 1276
function PrologueIntroPlugin.prototype.drawP04WorldAction(self, fgDraw, fgGlow, worldArt, ctx) -- 1348
	local p = ctx.p -- 1354
	local cam = ctx.cam -- 1355
	local flash = self.p04FlashIntensity -- 1356
	local hintAlpha = self.p04PostHintAlpha -- 1357
	local zhou = p.childMode and p.partner or p.player -- 1359
	local xiao = p.childMode and p.player or p.partner -- 1360
	local zX = cam:sx(zhou.x) -- 1361
	local zY = cam:sy(zhou.y, zhou.depth) -- 1362
	local zH = cam:len(zhou.h) -- 1363
	local xX = cam:sx(xiao.x) -- 1364
	local xY = cam:sy(xiao.y, xiao.depth) -- 1365
	local xH = cam:len(xiao.h) -- 1366
	if flash > 0.01 then -- 1369
		fillGradQuad( -- 1371
			fgGlow, -- 1372
			cam.viewW, -- 1373
			cam.groundScreenY + cam:len(18), -- 1373
			Color( -- 1373
				238, -- 1373
				178, -- 1373
				108, -- 1373
				math.floor(96 * flash + 0.5) -- 1373
			), -- 1373
			cam.viewW, -- 1374
			cam.groundScreenY + cam:len(195), -- 1374
			Color( -- 1374
				224, -- 1374
				148, -- 1374
				82, -- 1374
				math.floor(72 * flash + 0.5) -- 1374
			), -- 1374
			zX - cam:len(140), -- 1375
			cam.groundScreenY + cam:len(140), -- 1375
			Color(200, 120, 62, 0), -- 1375
			zX - cam:len(140), -- 1376
			cam.groundScreenY, -- 1376
			Color(200, 120, 62, 0) -- 1376
		) -- 1376
		local wallBaseY = cam.groundScreenY + cam:len(14) -- 1380
		local shAlpha = math.floor(148 * flash + 0.5) -- 1381
		local shCol = Color(8, 10, 14, shAlpha) -- 1382
		fgDraw:drawPolygon( -- 1384
			{ -- 1384
				Vec2( -- 1385
					zX - cam:len(14), -- 1385
					wallBaseY -- 1385
				), -- 1385
				Vec2( -- 1386
					zX + cam:len(6), -- 1386
					wallBaseY -- 1386
				), -- 1386
				Vec2( -- 1387
					zX - cam:len(38), -- 1387
					wallBaseY + zH * 1.18 -- 1387
				), -- 1387
				Vec2( -- 1388
					zX - cam:len(64), -- 1388
					wallBaseY + zH * 1.12 -- 1388
				) -- 1388
			}, -- 1388
			shCol -- 1389
		) -- 1389
		fgDraw:drawPolygon( -- 1391
			{ -- 1391
				Vec2( -- 1392
					xX - cam:len(10), -- 1392
					wallBaseY -- 1392
				), -- 1392
				Vec2( -- 1393
					xX + cam:len(6), -- 1393
					wallBaseY -- 1393
				), -- 1393
				Vec2( -- 1394
					xX - cam:len(26), -- 1394
					wallBaseY + xH * 1.12 -- 1394
				), -- 1394
				Vec2( -- 1395
					xX - cam:len(44), -- 1395
					wallBaseY + xH * 1.06 -- 1395
				) -- 1395
			}, -- 1395
			shCol -- 1396
		) -- 1396
		local shieldK = smoothstep(0.1, 0.24, self.p04Elapsed) * (1 - smoothstep(0.5, 0.78, self.p04Elapsed)) -- 1399
		if shieldK > 0.02 then -- 1400
			local armX = zX + cam:len(10) -- 1401
			local armY = zY + zH * 0.66 -- 1402
			local cuffW = cam:len(13) -- 1403
			local cuffH = cam:len(7) -- 1404
			local sa = math.floor(235 * shieldK + 0.5) -- 1405
			fgDraw:drawPolygon( -- 1406
				{ -- 1406
					Vec2( -- 1407
						zX + cam:len(2), -- 1407
						armY - cuffH * 0.4 -- 1407
					), -- 1407
					Vec2(armX + cuffW, armY + cuffH * 0.9), -- 1408
					Vec2(armX + cuffW * 0.72, armY + cuffH * 1.75), -- 1409
					Vec2( -- 1410
						zX - cam:len(2), -- 1410
						armY + cuffH * 0.5 -- 1410
					) -- 1410
				}, -- 1410
				toColor(____exports.CUFF_SHARED_SPEC.indigoCloth, sa) -- 1411
			) -- 1411
			fgDraw:drawSegment( -- 1413
				Vec2(armX + cuffW * 0.45, armY + cuffH * 0.75), -- 1414
				Vec2(armX + cuffW * 0.82, armY + cuffH * 1.25), -- 1415
				1.3, -- 1416
				toColor( -- 1417
					____exports.CUFF_SHARED_SPEC.mendStitch, -- 1417
					math.floor(210 * shieldK + 0.5) -- 1417
				) -- 1417
			) -- 1417
			fillGradQuad( -- 1420
				fgDraw, -- 1421
				zX + cam:len(4), -- 1422
				zY + zH * 0.85, -- 1422
				Color( -- 1422
					10, -- 1422
					12, -- 1422
					18, -- 1422
					math.floor(92 * shieldK + 0.5) -- 1422
				), -- 1422
				zX + cam:len(4), -- 1423
				zY, -- 1423
				Color( -- 1423
					10, -- 1423
					12, -- 1423
					18, -- 1423
					math.floor(62 * shieldK + 0.5) -- 1423
				), -- 1423
				xX - cam:len(18), -- 1424
				xY, -- 1424
				Color(10, 12, 18, 0), -- 1424
				xX - cam:len(18), -- 1425
				xY + xH, -- 1425
				Color(10, 12, 18, 0) -- 1425
			) -- 1425
		end -- 1425
	end -- 1425
	if hintAlpha > 0.02 then -- 1431
		local baseWx = self.p04AnchorWorldX > 0 and self.p04AnchorWorldX or zhou.x -- 1432
		local hintBaseX = cam:sx(baseWx + 74) -- 1433
		local groundY = cam:sy(0, 0) -- 1434
		local boardW = cam:len(62) -- 1435
		local sheenBoost = flash * 0.55 -- 1436
		local aNorm = clamp01(hintAlpha + sheenBoost) -- 1437
		local placedBoard = worldArt:tryPlacePath( -- 1439
			"assets/art/cutscene_well_museum.clip|p04_window_board", -- 1440
			"p04_polished_window_board", -- 1441
			hintBaseX + boardW * 0.5, -- 1442
			groundY - 2, -- 1443
			boardW * 1.15, -- 1444
			cam:len(68), -- 1445
			{ -- 1446
				anchorX = 0.5, -- 1447
				anchorY = 0, -- 1448
				color = Color( -- 1449
					math.floor(188 + 64 * flash + 0.5), -- 1450
					math.floor(184 + 54 * flash + 0.5), -- 1451
					math.floor(176 + 34 * flash + 0.5), -- 1452
					255 -- 1453
				), -- 1453
				opacity = 0.88 * aNorm, -- 1455
				smooth = true, -- 1456
				layer = 4200 -- 1457
			} -- 1457
		) -- 1457
		if not placedBoard then -- 1460
			local boardY = groundY + cam:len(34) -- 1461
			fgDraw:drawRect( -- 1462
				Rect( -- 1463
					hintBaseX, -- 1463
					boardY, -- 1463
					boardW, -- 1463
					cam:len(12) -- 1463
				), -- 1463
				Color( -- 1464
					54, -- 1464
					42, -- 1464
					32, -- 1464
					math.floor(165 * aNorm + 0.5) -- 1464
				), -- 1464
				1, -- 1465
				Color( -- 1466
					126, -- 1466
					102, -- 1466
					76, -- 1466
					math.floor(150 * aNorm + 0.5) -- 1466
				) -- 1466
			) -- 1466
		end -- 1466
		fillRadialGlow( -- 1470
			fgGlow, -- 1471
			hintBaseX + boardW * 0.52, -- 1472
			groundY + cam:len(8), -- 1473
			boardW * 0.55, -- 1474
			cam:len(12), -- 1475
			Color( -- 1476
				232, -- 1476
				214, -- 1476
				178, -- 1476
				math.floor((46 + 84 * flash) * aNorm + 0.5) -- 1476
			), -- 1476
			Color(214, 186, 142, 0), -- 1477
			12 -- 1478
		) -- 1478
	end -- 1478
end -- 1348
return ____exports -- 1348
