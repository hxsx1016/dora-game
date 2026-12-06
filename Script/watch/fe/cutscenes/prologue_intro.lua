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
	fatherWake = "assets/audio/prologue/father_wake.ogg", -- 73
	nightFire = "assets/audio/prologue/night_distant_fire.ogg", -- 74
	bedCreak = "assets/audio/prologue/bed_creak.ogg", -- 75
	doorCommotion = "assets/audio/prologue/door_commotion.ogg", -- 76
	shadowStrike = "assets/audio/prologue/shadow_strike.ogg", -- 77
	bowlRoll = "assets/audio/prologue/bowl_roll.ogg", -- 78
	bowlHit = "assets/audio/prologue/bowl_hit.ogg", -- 79
	heartbeat = "assets/audio/prologue/heartbeat.ogg", -- 80
	cabinetShut = "assets/audio/prologue/cabinet_shut.ogg", -- 81
	footstepsFade = "assets/audio/prologue/footsteps_fade.ogg", -- 82
	distantGunflash = "assets/audio/prologue/distant_gunflash.ogg" -- 83
} -- 83
local function clamp01(v) -- 110
	return math.max( -- 111
		0, -- 111
		math.min(1, v) -- 111
	) -- 111
end -- 110
local function smoothstep(edge0, edge1, x) -- 114
	if edge1 <= edge0 then -- 114
		return x >= edge1 and 1 or 0 -- 116
	end -- 116
	local t = clamp01((x - edge0) / (edge1 - edge0)) -- 118
	return t * t * (3 - 2 * t) -- 119
end -- 114
local function asRecord(value) -- 122
	if value ~= nil and type(value) == "table" then -- 122
		return value -- 124
	end -- 124
	return nil -- 126
end -- 122
local function readNum(rec, key) -- 129
	if rec == nil then -- 129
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
	if self.fireLoopActive and self.lastAudio ~= nil then -- 184
		self.lastAudio:stopLoop("fe03_night_fire", 0) -- 186
	end -- 186
	if clearRehearsal then -- 186
		self.rehearsalActive = false -- 189
		self.rehearsalSequence = false -- 190
		if self.enteredContractRehearsal and self.boundContract ~= nil then -- 190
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
	if loaded == nil then -- 221
		return -- 223
	end -- 223
	local rawFe = loaded["watch.fe"] -- 225
	if rawFe ~= nil and type(rawFe) == "table" then -- 225
		local watchFe = rawFe -- 227
		if watchFe.prologue ~= self then -- 227
			watchFe.prologue = self -- 229
		end -- 229
		if self.boundContract == nil and watchFe.contract ~= nil and type(watchFe.contract) == "table" then -- 229
			self.boundContract = watchFe.contract -- 232
		end -- 232
	end -- 232
end -- 219
function PrologueIntroPlugin.prototype.startRehearsal(self, mode, escapeDuration, contract) -- 238
	self:clearTransientState(false) -- 239
	self.rehearsalActive = true -- 240
	self.rehearsalSequence = mode == "sequence" -- 241
	if contract ~= nil then -- 241
		self.boundContract = contract -- 243
	else -- 243
		self:syncRuntimeHook() -- 245
	end -- 245
	if self.boundContract ~= nil and not self.boundContract:isRehearsal() then -- 245
		self.boundContract:enterRehearsal("fe03-prologue") -- 248
		self.enteredContractRehearsal = true -- 249
	end -- 249
	self.escapeDuration = escapeDuration ~= nil and escapeDuration > 0.5 and escapeDuration or ____exports.PROLOGUE_TIMINGS.p02EscapeDuration -- 251
	if mode == "p01" or mode == "sequence" then -- 251
		self:enterStage("p01_wake", ____exports.PROLOGUE_TIMINGS.p01Duration) -- 256
	elseif mode == "p02" then -- 256
		self:enterStage("p02_shadow", ____exports.PROLOGUE_TIMINGS.p02ShadowDuration) -- 258
	elseif mode == "p02_escape" then -- 258
		self:enterEscapeFromDoorway(false) -- 260
	elseif mode == "p04" then -- 260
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
	if stage == "p01_wake" then -- 275
		self:enterStage("p01_wake", ____exports.PROLOGUE_TIMINGS.p01Duration) -- 277
		self.stageElapsed = math.min(____exports.PROLOGUE_TIMINGS.p01Duration, t) -- 278
		return -- 279
	end -- 279
	if stage == "p02_shadow" then -- 279
		self:enterStage("p02_shadow", ____exports.PROLOGUE_TIMINGS.p02ShadowDuration) -- 282
		self.stageElapsed = math.min(____exports.PROLOGUE_TIMINGS.p02ShadowDuration, t) -- 283
		return -- 284
	end -- 284
	if stage == "p02_escape" then -- 284
		self:enterEscapeFromDoorway(false) -- 287
		local clamped = math.min(self.escapeDuration, t) -- 288
		self.stageElapsed = clamped -- 289
		self.escapeRemaining = math.max(0, self.escapeDuration - clamped) -- 290
		local u = clamp01(1 - self.escapeRemaining / math.max(0.01, self.escapeDuration)) -- 291
		self.heartbeatHz = ____exports.PROLOGUE_TIMINGS.heartbeatMinHz + u * (____exports.PROLOGUE_TIMINGS.heartbeatMaxHz - ____exports.PROLOGUE_TIMINGS.heartbeatMinHz) -- 292
		self.vignetteAlpha = clamp01(0.14 + u * 0.56) -- 294
		return -- 295
	end -- 295
	if stage == "p02_hidden" then -- 295
		self:enterHiddenCabinet() -- 298
		self.stageElapsed = math.min(____exports.PROLOGUE_TIMINGS.p02HiddenLinger, t) -- 299
		local fadeK = clamp01(1 - self.stageElapsed / ____exports.PROLOGUE_TIMINGS.p02HiddenFadeOut) -- 300
		self.vignetteAlpha = self.stageElapsed >= ____exports.PROLOGUE_TIMINGS.p02HiddenFadeOut and 0 or self.hiddenStartVignette * fadeK -- 301
		return -- 304
	end -- 304
	if stage == "p04_flash" then -- 304
		self.stage = "idle" -- 307
		self:triggerP04(220, 0) -- 308
		self.p04Elapsed = math.min(____exports.PROLOGUE_TIMINGS.p04FlashDuration, t) -- 309
		self:recomputeP04Weights() -- 310
		return -- 311
	end -- 311
	self:clearTransientState(false) -- 313
end -- 272
function PrologueIntroPlugin.prototype.triggerCabinetEnter(self) -- 317
	if self.stage == "p02_escape" or self.stage == "p02_shadow" then -- 317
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
	if next ~= "p02_escape" and next ~= "p02_hidden" then -- 359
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
	if isRetry then -- 381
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
	if t < 0.08 then -- 409
		self.p04FlashIntensity = clamp01(t / 0.08) -- 411
	elseif t < 0.55 then -- 411
		local k = (t - 0.08) / 0.47 -- 413
		local flicker = 0.86 + 0.14 * math.sin(t * 46) -- 414
		self.p04FlashIntensity = clamp01((1 - k * k) * flicker) -- 415
	else -- 415
		self.p04FlashIntensity = 0 -- 417
	end -- 417
	if t >= 0.18 then -- 417
		local reveal = smoothstep(0.18, 0.42, t) -- 420
		local settle = t > 0.55 and 0.42 + 0.43 * (1 - smoothstep(0.55, 0.95, t)) or 0.85 -- 421
		self.p04PostHintAlpha = math.max(self.p04PostHintAlpha, reveal * settle) -- 422
		if t > 0.55 then -- 422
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
	if self.lastRoomKey ~= "" and self.lastRoomKey ~= p.room.key then -- 436
		self:onBindPlay(p, ctx.view) -- 439
	end -- 439
	if ctx.paused or ctx.worldDt <= 0 then -- 439
		return -- 444
	end -- 444
	local dt = ctx.worldDt -- 447
	if not self.rehearsalActive then -- 447
		self:syncLiveBackendTriggers(ctx) -- 451
	end -- 451
	if self.stage == "p01_wake" then -- 451
		self:stepP01(ctx, dt) -- 456
	elseif self.stage == "p02_shadow" then -- 456
		self:stepP02Shadow(ctx, dt) -- 458
	elseif self.stage == "p02_escape" then -- 458
		self:stepP02Escape(ctx, dt) -- 460
	elseif self.stage == "p02_hidden" then -- 460
		self:stepP02Hidden(ctx, dt) -- 462
	end -- 462
	if self.p04Active then -- 462
		self:stepP04(ctx, dt) -- 467
	end -- 467
end -- 433
function PrologueIntroPlugin.prototype.syncLiveBackendTriggers(self, ctx) -- 471
	local p = ctx.p -- 472
	local pRec = asRecord(p) -- 473
	if p.room.key == "prologue" or p.room.key == "city_night" then -- 473
		local phase = p.phase -- 477
		if phase == "prologue-wake" and self.stage ~= "p01_wake" then -- 477
			self:enterStage("p01_wake", ____exports.PROLOGUE_TIMINGS.p01Duration) -- 479
		elseif phase == "prologue-shadow" and self.stage ~= "p02_shadow" then -- 479
			self:enterStage("p02_shadow", ____exports.PROLOGUE_TIMINGS.p02ShadowDuration) -- 481
		elseif phase == "prologue-escape" and self.stage ~= "p02_escape" then -- 481
			local dur = readNum(pRec, "escapeDuration") or ____exports.PROLOGUE_TIMINGS.p02EscapeDuration -- 483
			self.escapeDuration = math.max(0.5, dur) -- 484
			self:enterEscapeFromDoorway(false) -- 485
		elseif phase == "prologue-hide" and self.stage ~= "p02_hidden" then -- 485
			self:enterHiddenCabinet() -- 487
		elseif (phase == "prologue-wait" or phase == "prologue-give" or phase == "prologue-follow" or phase == "city-explore") and (self.stage == "p01_wake" or self.stage == "p02_shadow" or self.stage == "p02_escape" or self.stage == "p02_hidden") then -- 487
			self.stage = "idle" -- 495
			self.vignetteAlpha = 0 -- 496
			self.heartbeatHz = 0 -- 497
			self.heartbeatPulse = 0 -- 498
		end -- 498
		if self.fireLoopActive and phase ~= "prologue-wake" then -- 498
			self.fireLoopActive = false -- 503
			ctx.audio:stopLoop("fe03_night_fire", 0.35) -- 504
		end -- 504
	end -- 504
	local i = 0 -- 509
	do -- 509
		i = 0 -- 510
		while i < #ctx.events.rawEvents do -- 510
			local ev = ctx.events.rawEvents[i + 1] -- 511
			local ename = ev.name -- 512
			if ename == "prologueBeat" and ev.data.beat == "escapeRetry" and self.stage == "p02_escape" then -- 512
				self:retryEscape() -- 514
			elseif ename == "p04WallFlash" or ename == "wallPeekFlash" then -- 514
				if not self.p04TriggeredOnce and p.run.story.segments.p04_wall_flash ~= true then -- 514
					p.run.story.segments.p04_wall_flash = true -- 517
					self:triggerP04(p.player.x, p.player.y) -- 518
				end -- 518
			end -- 518
			i = i + 1 -- 510
		end -- 510
	end -- 510
	if not self.p04TriggeredOnce and p.run.story.segments.p04_wall_flash ~= true and not p.childMode and p.player.alive and p.partner.alive then -- 510
		local inPrologueCourtyard = (p.room.key == "prologue" or p.room.key == "city_night") and (p.phase == "prologue-follow" or p.phase == "city-explore") and p.player.x >= p.ox + 470 and p.player.x <= p.ox + 720 -- 525
		local inStreetWallRoot = p.room.key == "street" and p.player.x >= p.ox + 115 and p.player.x <= p.ox + 265 and self:hasAliveEnemy(p) -- 528
		local inS1WellRoot = p.room.key == "s1-crossroad" and p.player.x >= p.ox + 185 and p.player.x <= p.ox + 320 -- 531
		if inPrologueCourtyard or inStreetWallRoot or inS1WellRoot then -- 531
			p.run.story.segments.p04_wall_flash = true -- 534
			self:triggerP04(p.player.x, p.player.y) -- 535
		end -- 535
	end -- 535
end -- 471
function PrologueIntroPlugin.prototype.hasAliveEnemy(self, p) -- 540
	local i = 0 -- 541
	do -- 541
		i = 0 -- 542
		while i < #p.enemies do -- 542
			if p.enemies[i + 1].alive then -- 542
				return true -- 544
			end -- 544
			i = i + 1 -- 542
		end -- 542
	end -- 542
	return false -- 547
end -- 540
function PrologueIntroPlugin.prototype.stepP01(self, ctx, dt) -- 550
	self.stageElapsed = self.stageElapsed + dt -- 551
	local tick = ctx.p.ticks -- 552
	if not self.fireLoopActive then -- 552
		self.fireLoopActive = true -- 555
		ctx.audio:playLoop( -- 556
			"fe03_night_fire", -- 556
			"ambience", -- 556
			PROLOGUE_AUDIO.nightFire, -- 556
			0.34, -- 556
			tick -- 556
		) -- 556
	end -- 556
	if self.stageElapsed >= 0.12 then -- 556
		ctx.audio:playOnce( -- 559
			self:cueKey("p01_father_call"), -- 560
			"voice", -- 561
			PROLOGUE_AUDIO.fatherWake, -- 562
			0.92, -- 563
			"prologue:p01_call", -- 564
			tick -- 565
		) -- 565
	end -- 565
	if self.stageElapsed >= 1.9 then -- 565
		ctx.audio:playOnce( -- 569
			self:cueKey("p01_bed_press"), -- 570
			"sfx", -- 571
			PROLOGUE_AUDIO.bedCreak, -- 572
			0.68, -- 573
			"prologue:p01_bed_press", -- 574
			tick -- 575
		) -- 575
	end -- 575
	if self.stageElapsed >= ____exports.PROLOGUE_TIMINGS.p01Duration then -- 575
		if self.rehearsalSequence then -- 575
			self:enterStage("p02_shadow", ____exports.PROLOGUE_TIMINGS.p02ShadowDuration) -- 581
		elseif self.rehearsalActive then -- 581
			self.stageElapsed = ____exports.PROLOGUE_TIMINGS.p01Duration -- 583
			self.stage = "idle" -- 584
		else -- 584
			self.stageElapsed = ____exports.PROLOGUE_TIMINGS.p01Duration -- 587
		end -- 587
	end -- 587
end -- 550
function PrologueIntroPlugin.prototype.stepP02Shadow(self, ctx, dt) -- 592
	self.stageElapsed = self.stageElapsed + dt -- 593
	local tick = ctx.p.ticks -- 594
	if self.stageElapsed >= 0.08 then -- 594
		ctx.audio:playOnce( -- 597
			self:cueKey("p02_door_commotion"), -- 598
			"ambience", -- 599
			PROLOGUE_AUDIO.doorCommotion, -- 600
			0.62, -- 601
			"prologue:p02_commotion", -- 602
			tick -- 603
		) -- 603
	end -- 603
	if not self.motherBracePlayed and self.stageElapsed >= 0.32 then -- 603
		self.motherBracePlayed = true -- 607
		ctx.audio:playNpcCue( -- 608
			"fe03:mother_brace", -- 609
			"assets/audio/npc/mother_brace.ogg", -- 610
			0.76, -- 611
			0.22, -- 612
			800, -- 613
			"sfx" -- 614
		) -- 614
	end -- 614
	if self.stageElapsed >= 0.65 then -- 614
		ctx.audio:playOnce( -- 618
			self:cueKey("p02_shadow_strike"), -- 619
			"sfx", -- 620
			PROLOGUE_AUDIO.shadowStrike, -- 621
			0.85, -- 622
			"prologue:p02_shadow_cut", -- 623
			tick -- 624
		) -- 624
	end -- 624
	if self.stageElapsed >= 1.02 then -- 624
		ctx.audio:playOnce( -- 628
			self:cueKey("p02_bowl_roll"), -- 629
			"sfx", -- 630
			PROLOGUE_AUDIO.bowlRoll, -- 631
			0.76, -- 632
			"prologue:p02_bowl_roll", -- 633
			tick -- 634
		) -- 634
	end -- 634
	if self.stageElapsed >= 1.85 then -- 634
		ctx.audio:playOnce( -- 638
			self:cueKey("p02_bowl_hit"), -- 639
			"sfx", -- 640
			PROLOGUE_AUDIO.bowlHit, -- 641
			0.9, -- 642
			"prologue:p02_bowl_hit", -- 643
			tick -- 644
		) -- 644
	end -- 644
	if self.stageElapsed >= ____exports.PROLOGUE_TIMINGS.p02ShadowDuration then -- 644
		if self.rehearsalActive then -- 644
			self:enterEscapeFromDoorway(false) -- 651
		else -- 651
			self.stageElapsed = ____exports.PROLOGUE_TIMINGS.p02ShadowDuration -- 654
		end -- 654
	end -- 654
end -- 592
function PrologueIntroPlugin.prototype.stepP02Escape(self, ctx, dt) -- 659
	self.stageElapsed = self.stageElapsed + dt -- 660
	local pRec = asRecord(ctx.p) -- 663
	local liveRemain = readNum(pRec, "escapeRemaining") -- 664
	if not self.rehearsalActive and liveRemain ~= nil then -- 664
		self.escapeRemaining = math.max(0, liveRemain) -- 666
	else -- 666
		self.escapeRemaining = math.max(0, self.escapeRemaining - dt) -- 668
	end -- 668
	if self.rehearsalActive then -- 668
		if ctx.input.moveX ~= 0 then -- 668
			self.escapePlayerX = clamp01(self.escapePlayerX + ctx.input.moveX * dt * 0.34) -- 674
		end -- 674
		if self.escapePlayerX >= 0.85 and ctx.input.interact.pressed or self.escapePlayerX >= 0.98 then -- 674
			self:enterHiddenCabinet() -- 677
			return -- 678
		end -- 678
	end -- 678
	if self.escapeRemaining <= 0 and (self.rehearsalActive or liveRemain == nil) then -- 678
		self:retryEscape() -- 684
		return -- 685
	end -- 685
	local urgency = clamp01(1 - self.escapeRemaining / math.max(0.01, self.escapeDuration)) -- 688
	self.heartbeatHz = ____exports.PROLOGUE_TIMINGS.heartbeatMinHz + urgency * (____exports.PROLOGUE_TIMINGS.heartbeatMaxHz - ____exports.PROLOGUE_TIMINGS.heartbeatMinHz) -- 689
	local prevCycle = math.floor(self.heartbeatPhase) -- 692
	self.heartbeatPhase = self.heartbeatPhase + dt * self.heartbeatHz -- 693
	local currCycle = math.floor(self.heartbeatPhase) -- 694
	if currCycle > prevCycle then -- 694
		self.heartbeatBeatCount = self.heartbeatBeatCount + 1 -- 696
		self.heartbeatPulse = 1 -- 697
		ctx.audio:playOnce( -- 698
			self:cueKey("p02_hb_" .. tostring(self.heartbeatBeatCount)), -- 699
			"sfx", -- 700
			PROLOGUE_AUDIO.heartbeat, -- 701
			0.44 + 0.48 * urgency, -- 702
			"prologue:p02_heartbeat:" .. tostring(self.heartbeatBeatCount), -- 703
			ctx.p.ticks -- 704
		) -- 704
	else -- 704
		local frac = self.heartbeatPhase - currCycle -- 708
		if frac >= 0.2 and frac <= 0.28 then -- 708
			self.heartbeatPulse = math.max(self.heartbeatPulse, 0.56) -- 710
		end -- 710
		self.heartbeatPulse = math.max(0, self.heartbeatPulse - dt * 3.8) -- 712
	end -- 712
	self.vignetteAlpha = clamp01(0.14 + urgency * 0.54 + self.heartbeatPulse * 0.16) -- 716
end -- 659
function PrologueIntroPlugin.prototype.stepP02Hidden(self, ctx, dt) -- 719
	self.stageElapsed = self.stageElapsed + dt -- 720
	local tick = ctx.p.ticks -- 721
	ctx.audio:playOnce( -- 723
		self:cueKey("p02_cabinet_shut"), -- 724
		"sfx", -- 725
		PROLOGUE_AUDIO.cabinetShut, -- 726
		0.78, -- 727
		"prologue:p02_cabinet_shut", -- 728
		tick -- 729
	) -- 729
	if self.stageElapsed >= ____exports.PROLOGUE_TIMINGS.p02HiddenFadeOut then -- 729
		self.vignetteAlpha = 0 -- 734
	else -- 734
		self.vignetteAlpha = self.hiddenStartVignette * (1 - self.stageElapsed / ____exports.PROLOGUE_TIMINGS.p02HiddenFadeOut) -- 736
	end -- 736
	self.heartbeatHz = 0 -- 739
	self.heartbeatPulse = 0 -- 740
	if self.stageElapsed >= 0.3 then -- 740
		ctx.audio:playOnce( -- 744
			self:cueKey("p02_footsteps_fade"), -- 745
			"sfx", -- 746
			PROLOGUE_AUDIO.footstepsFade, -- 747
			0.65, -- 748
			"prologue:p02_footsteps_fade", -- 749
			tick -- 750
		) -- 750
	end -- 750
	if self.stageElapsed >= ____exports.PROLOGUE_TIMINGS.p02HiddenLinger then -- 750
		self.stageElapsed = ____exports.PROLOGUE_TIMINGS.p02HiddenLinger -- 755
		self.vignetteAlpha = 0 -- 756
	end -- 756
end -- 719
function PrologueIntroPlugin.prototype.stepP04(self, ctx, dt) -- 760
	if self.p04Elapsed == 0 then -- 760
		ctx.audio:playOnce( -- 762
			self:cueKey("p04_gunflash"), -- 763
			"sfx", -- 764
			PROLOGUE_AUDIO.distantGunflash, -- 765
			0.78, -- 766
			"prologue:p04_gunflash", -- 767
			ctx.p.ticks -- 768
		) -- 768
	end -- 768
	self.p04Elapsed = self.p04Elapsed + dt -- 771
	self:recomputeP04Weights() -- 772
	if self.p04Elapsed >= ____exports.PROLOGUE_TIMINGS.p04FlashDuration then -- 772
		self.p04Elapsed = ____exports.PROLOGUE_TIMINGS.p04FlashDuration -- 774
		self.p04FlashIntensity = 0 -- 775
		self.p04Active = false -- 776
		self.p04PostHintAlpha = 0.42 -- 778
	end -- 778
end -- 760
function PrologueIntroPlugin.prototype.drawActorsOverlay(self, fgDraw, fgGlow, worldArt, ctx) -- 783
	if self.stage == "p02_escape" and not self.rehearsalActive and (ctx.p.room.key == "prologue" or ctx.p.room.key == "city_night") then -- 783
		local cam = ctx.cam -- 790
		local cabX = cam:sx(ctx.p.ox + PROLOGUE_CABINET_X + 18) -- 791
		local cabY = cam:sy(0, 0) -- 792
		local pulse = 0.65 + 0.35 * math.sin(self.stageElapsed * 6.5) -- 793
		local sway = math.sin(self.stageElapsed * 9) * cam:len(2.5) -- 794
		fillRadialGlow( -- 796
			fgGlow, -- 797
			cabX + sway, -- 798
			cabY + cam:len(34), -- 799
			cam:len(38), -- 800
			cam:len(46), -- 801
			Color( -- 802
				232, -- 802
				178, -- 802
				104, -- 802
				math.floor(68 * pulse + 0.5) -- 802
			), -- 802
			Color(186, 118, 56, 0), -- 803
			14 -- 804
		) -- 804
		fgDraw:drawSegment( -- 806
			Vec2( -- 807
				cabX + sway, -- 807
				cabY + cam:len(4) -- 807
			), -- 807
			Vec2( -- 808
				cabX + sway, -- 808
				cabY + cam:len(54) -- 808
			), -- 808
			2, -- 809
			Color( -- 810
				238, -- 810
				198, -- 810
				134, -- 810
				math.floor(165 * pulse + 0.5) -- 810
			) -- 810
		) -- 810
	end -- 810
	if not self.p04Active and self.p04PostHintAlpha <= 0.01 then -- 810
		return -- 814
	end -- 814
	self:drawP04WorldAction(fgDraw, fgGlow, worldArt, ctx) -- 816
end -- 783
function PrologueIntroPlugin.prototype.drawCutsceneOverlay(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 820
	if self.stage == "p01_wake" then -- 820
		self:drawP01Wake( -- 828
			uiDraw, -- 828
			uiInkDraw, -- 828
			uiArt, -- 828
			uiGlow, -- 828
			ctx -- 828
		) -- 828
		return true -- 829
	end -- 829
	if self.stage == "p02_shadow" then -- 829
		self:drawP02ShadowAndBowl( -- 832
			uiDraw, -- 832
			uiInkDraw, -- 832
			uiArt, -- 832
			uiGlow, -- 832
			ctx -- 832
		) -- 832
		return true -- 833
	end -- 833
	if self.stage == "p02_escape" then -- 833
		self:drawP02EscapeVignette(uiDraw, uiInkDraw, uiGlow, ctx) -- 836
		return true -- 838
	end -- 838
	if self.stage == "p02_hidden" then -- 838
		self:drawP02HiddenCabinet( -- 841
			uiDraw, -- 841
			uiInkDraw, -- 841
			uiArt, -- 841
			uiGlow, -- 841
			ctx -- 841
		) -- 841
		return true -- 842
	end -- 842
	return false -- 844
end -- 820
function PrologueIntroPlugin.prototype.drawP01Wake(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 849
	local w = ctx.uiW -- 856
	local h = ctx.uiH -- 857
	local t = self.stageElapsed -- 858
	uiDraw:drawRect( -- 861
		Rect(0, 0, w, h), -- 861
		Color(6, 7, 11, 255) -- 861
	) -- 861
	local wakeOpen = smoothstep(0.75, 2.1, t) -- 864
	local blinkDip = t >= 1.25 and t <= 1.62 and math.sin((t - 1.25) / 0.37 * math.pi) * 0.24 or 0 -- 865
	local eyeOpen = clamp01(wakeOpen - blinkDip) -- 866
	local sitPan = smoothstep(2.65, 3.85, t) -- 867
	local handPress = smoothstep(1.75, 2.35, t) * (1 - smoothstep(3.15, 3.85, t) * 0.65) -- 868
	local fadeOut = 1 - smoothstep(3.72, 4, t) -- 869
	if eyeOpen > 0.01 then -- 869
		local panX = -sitPan * w * 0.16 -- 872
		local sitLiftY = sitPan * h * 0.06 -- 873
		local fireFlicker = 0.84 + 0.16 * math.sin(t * 9.5) * math.cos(t * 5.2) -- 874
		fillVGradRect( -- 877
			uiDraw, -- 878
			0, -- 879
			0, -- 880
			w, -- 881
			h, -- 882
			Color( -- 883
				16, -- 883
				14, -- 883
				18, -- 883
				math.floor(255 * eyeOpen * fadeOut + 0.5) -- 883
			), -- 883
			Color( -- 884
				34, -- 884
				24, -- 884
				24, -- 884
				math.floor(255 * eyeOpen * fadeOut + 0.5) -- 884
			) -- 884
		) -- 884
		uiArt:tryPlacePath( -- 886
			"assets/art/tex_diorama_ming.clip|ming_cloth", -- 887
			"p01_canopy_linen", -- 888
			w * 0.5 + panX * 0.45 + math.sin(t * 1.1) * 6, -- 889
			h * 0.62 - sitLiftY * 0.5, -- 890
			w * 1.32, -- 891
			h * 0.84, -- 892
			{ -- 893
				color = Color(74, 62, 54, 255), -- 894
				opacity = 0.44 * eyeOpen * fadeOut, -- 895
				smooth = true, -- 896
				layer = -2 -- 897
			} -- 897
		) -- 897
		fillRadialGlow( -- 901
			uiGlow, -- 902
			w * 0.34 + panX * 0.4, -- 903
			h * 0.62 - sitLiftY, -- 904
			w * 0.42, -- 905
			h * 0.36, -- 906
			Color( -- 907
				186, -- 907
				108, -- 907
				56, -- 907
				math.floor(68 * fireFlicker * eyeOpen * fadeOut + 0.5) -- 907
			), -- 907
			Color(120, 52, 28, 0), -- 908
			18 -- 909
		) -- 909
		local fold = 0 -- 912
		do -- 912
			fold = 0 -- 913
			while fold < 11 do -- 913
				local fx = w * (0.04 + fold * 0.095) + panX * 0.55 + math.sin(t * 1.4 + fold) * 4 -- 914
				local fw = 22 + fold % 3 * 10 -- 915
				local col = fold & 1 == 0 and Color( -- 916
					52, -- 917
					42, -- 917
					36, -- 917
					math.floor(48 * eyeOpen * fadeOut + 0.5) -- 917
				) or Color( -- 917
					24, -- 918
					20, -- 918
					22, -- 918
					math.floor(62 * eyeOpen * fadeOut + 0.5) -- 918
				) -- 918
				fillHGradRect( -- 919
					uiDraw, -- 919
					fx, -- 919
					h * 0.24, -- 919
					fw, -- 919
					h * 0.72, -- 919
					Color(col.r, col.g, col.b, 0), -- 919
					col -- 919
				) -- 919
				fold = fold + 1 -- 913
			end -- 913
		end -- 913
		local doorVis = smoothstep(2.25, 3.2, t) -- 923
		if doorVis > 0.01 then -- 923
			local doorX = w * 0.84 + panX * 0.95 -- 925
			local crackW = 14 + sitPan * 18 -- 926
			local doorBot = h * 0.14 - sitLiftY * 0.4 -- 927
			local doorH = h * 0.72 -- 928
			uiDraw:drawRect( -- 930
				Rect(doorX - 46, doorBot, 46, doorH), -- 930
				Color( -- 930
					14, -- 930
					12, -- 930
					14, -- 930
					math.floor(235 * doorVis * fadeOut + 0.5) -- 930
				) -- 930
			) -- 930
			uiDraw:drawRect( -- 931
				Rect(doorX + crackW, doorBot, 54, doorH), -- 931
				Color( -- 931
					14, -- 931
					12, -- 931
					14, -- 931
					math.floor(235 * doorVis * fadeOut + 0.5) -- 931
				) -- 931
			) -- 931
			fillVGradRect( -- 933
				uiDraw, -- 934
				doorX, -- 935
				doorBot, -- 936
				crackW, -- 937
				doorH, -- 938
				Color( -- 939
					142, -- 939
					168, -- 939
					186, -- 939
					math.floor(170 * doorVis * fadeOut + 0.5) -- 939
				), -- 939
				Color( -- 940
					214, -- 940
					168, -- 940
					118, -- 940
					math.floor(195 * doorVis * fireFlicker * fadeOut + 0.5) -- 940
				) -- 940
			) -- 940
			fillGradQuad( -- 942
				uiGlow, -- 943
				doorX, -- 944
				doorBot, -- 944
				Color( -- 944
					164, -- 944
					188, -- 944
					204, -- 944
					math.floor(64 * doorVis * fadeOut + 0.5) -- 944
				), -- 944
				doorX + crackW, -- 945
				doorBot, -- 945
				Color( -- 945
					214, -- 945
					164, -- 945
					108, -- 945
					math.floor(54 * doorVis * fadeOut + 0.5) -- 945
				), -- 945
				doorX - 135, -- 946
				doorBot - 40, -- 946
				Color(120, 148, 170, 0), -- 946
				doorX - 190, -- 947
				doorBot + doorH * 0.48, -- 947
				Color(180, 130, 82, 0) -- 947
			) -- 947
		end -- 947
		local bedTopY = h * 0.27 - sitLiftY -- 952
		local dipX = w * 0.52 + panX * 0.7 -- 953
		local pressDepth = 22 * handPress -- 954
		uiDraw:drawPolygon( -- 956
			{ -- 956
				Vec2(0, 0), -- 957
				Vec2(w, 0), -- 958
				Vec2(w, bedTopY + 10), -- 959
				Vec2(dipX + 110, bedTopY + 6), -- 960
				Vec2(dipX + 38, bedTopY - pressDepth * 0.85), -- 961
				Vec2(dipX - 34, bedTopY - pressDepth), -- 962
				Vec2(dipX - 108, bedTopY + 5), -- 963
				Vec2(0, bedTopY + 12) -- 964
			}, -- 964
			Color( -- 965
				30, -- 965
				27, -- 965
				32, -- 965
				math.floor(248 * eyeOpen * fadeOut + 0.5) -- 965
			) -- 965
		) -- 965
		uiInkDraw:drawSegment( -- 968
			Vec2(dipX - 96, bedTopY + 4), -- 969
			Vec2(dipX - 30, bedTopY - pressDepth + 2), -- 970
			1.6, -- 971
			Color( -- 972
				124, -- 972
				114, -- 972
				102, -- 972
				math.floor(145 * eyeOpen * fadeOut + 0.5) -- 972
			) -- 972
		) -- 972
		uiInkDraw:drawSegment( -- 974
			Vec2(dipX - 30, bedTopY - pressDepth + 2), -- 975
			Vec2(dipX + 38, bedTopY - pressDepth * 0.85 + 2), -- 976
			1.4, -- 977
			Color( -- 978
				92, -- 978
				82, -- 978
				74, -- 978
				math.floor(165 * eyeOpen * fadeOut + 0.5) -- 978
			) -- 978
		) -- 978
		uiInkDraw:drawSegment( -- 980
			Vec2(dipX + 38, bedTopY - pressDepth * 0.85 + 2), -- 981
			Vec2(dipX + 106, bedTopY + 5), -- 982
			1.5, -- 983
			Color( -- 984
				138, -- 984
				122, -- 984
				106, -- 984
				math.floor(140 * eyeOpen * fadeOut + 0.5) -- 984
			) -- 984
		) -- 984
		if handPress > 0.02 then -- 984
			local hx = dipX -- 989
			local hy = bedTopY - pressDepth + 12 -- 990
			local handOp = handPress * fadeOut -- 991
			local warmR = math.floor(218 + 26 * fireFlicker + 0.5) -- 992
			local warmG = math.floor(192 + 18 * fireFlicker + 0.5) -- 993
			local warmB = math.floor(172 + 10 * fireFlicker + 0.5) -- 994
			if not uiArt:tryPlacePath( -- 994
				"assets/art/cutscene_story_parts.clip|prologue_father_hand", -- 996
				"p01_father_hand", -- 997
				hx + 18, -- 998
				hy + 32, -- 999
				360, -- 1000
				295, -- 1001
				{ -- 1002
					anchorX = 0.48, -- 1003
					anchorY = 0.36, -- 1004
					color = Color(warmR, warmG, warmB, 255), -- 1005
					opacity = handOp, -- 1006
					smooth = true, -- 1007
					layer = 2 -- 1008
				} -- 1008
			) then -- 1008
				local ha = math.floor(245 * handOp + 0.5) -- 1011
				uiDraw:drawPolygon( -- 1012
					{ -- 1012
						Vec2(hx - 62, hy + 135), -- 1013
						Vec2(hx - 14, hy + 142), -- 1014
						Vec2(hx + 8, hy + 28), -- 1015
						Vec2(hx - 36, hy + 24) -- 1016
					}, -- 1016
					Color(42, 46, 54, ha) -- 1017
				) -- 1017
				uiDraw:drawPolygon( -- 1018
					{ -- 1018
						Vec2(hx - 38, hy + 26), -- 1019
						Vec2(hx + 16, hy + 28), -- 1020
						Vec2(hx + 34, hy + 2), -- 1021
						Vec2(hx + 22, hy - 14), -- 1022
						Vec2(hx - 26, hy - 12), -- 1023
						Vec2(hx - 42, hy + 4) -- 1024
					}, -- 1024
					Color(148, 112, 86, ha) -- 1025
				) -- 1025
			end -- 1025
		end -- 1025
	end -- 1025
	local lidH = h * 0.52 * (1 - eyeOpen) -- 1031
	if lidH > 1 then -- 1031
		ctx.uiMask:drawRect( -- 1033
			Rect(0, h - lidH, w, lidH), -- 1033
			Color(5, 6, 9, 255) -- 1033
		) -- 1033
		ctx.uiMask:drawRect( -- 1034
			Rect(0, 0, w, lidH), -- 1034
			Color(5, 6, 9, 255) -- 1034
		) -- 1034
		local feather = math.min(46, h * 0.08) -- 1035
		fillVGradRect( -- 1036
			ctx.uiMask, -- 1036
			0, -- 1036
			h - lidH - feather, -- 1036
			w, -- 1036
			feather, -- 1036
			Color(5, 6, 9, 0), -- 1036
			Color(5, 6, 9, 235) -- 1036
		) -- 1036
		fillVGradRect( -- 1037
			ctx.uiMask, -- 1037
			0, -- 1037
			lidH, -- 1037
			w, -- 1037
			feather, -- 1037
			Color(5, 6, 9, 235), -- 1037
			Color(5, 6, 9, 0) -- 1037
		) -- 1037
	end -- 1037
	if self.rehearsalActive then -- 1037
		local callAlpha = smoothstep(0.1, 0.32, t) * (1 - smoothstep(1.05, 1.55, t)) -- 1042
		if callAlpha > 0.02 then -- 1042
			drawSilkVeil( -- 1044
				uiDraw, -- 1044
				uiArt, -- 1044
				"p01_call_veil", -- 1044
				w * 0.5, -- 1044
				h * 0.14, -- 1044
				240, -- 1044
				44, -- 1044
				PALETTE.inkWash, -- 1044
				0.72 * callAlpha, -- 1044
				0 -- 1044
			) -- 1044
			ctx.texts:put( -- 1045
				"sm", -- 1046
				"「小满。」", -- 1047
				w * 0.5, -- 1048
				h * 0.14, -- 1049
				toColor(PALETTE.textBright), -- 1050
				0.5, -- 1051
				0.5, -- 1052
				"Center", -- 1053
				2, -- 1054
				callAlpha, -- 1055
				0.08 -- 1056
			) -- 1056
		end -- 1056
	end -- 1056
end -- 849
function PrologueIntroPlugin.prototype.drawP02ShadowAndBowl(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 1064
	local w = ctx.uiW -- 1071
	local h = ctx.uiH -- 1072
	local t = self.stageElapsed -- 1073
	local fireFlicker = 0.85 + 0.15 * math.sin(t * 14) -- 1074
	local floorY = h * 0.25 -- 1077
	fillVGradRect( -- 1078
		uiDraw, -- 1078
		0, -- 1078
		floorY, -- 1078
		w, -- 1078
		h - floorY, -- 1078
		Color(38, 30, 28, 255), -- 1078
		Color(20, 18, 24, 255) -- 1078
	) -- 1078
	fillVGradRect( -- 1079
		uiDraw, -- 1079
		0, -- 1079
		0, -- 1079
		w, -- 1079
		floorY, -- 1079
		Color(12, 12, 16, 255), -- 1079
		Color(28, 24, 24, 255) -- 1079
	) -- 1079
	uiArt:tryPlacePath( -- 1080
		"assets/art/tex_diorama_ming.clip|ming_brick", -- 1080
		"p02_wall_brick_l", -- 1080
		w * 0.25, -- 1080
		floorY + (h - floorY) * 0.5, -- 1080
		w * 0.52, -- 1080
		h - floorY, -- 1080
		{ -- 1080
			color = Color(72, 60, 54, 255), -- 1081
			opacity = 0.52, -- 1082
			smooth = true, -- 1083
			layer = -4 -- 1084
		} -- 1084
	) -- 1084
	uiArt:tryPlacePath( -- 1086
		"assets/art/tex_diorama_ming.clip|ming_brick", -- 1086
		"p02_wall_brick_r", -- 1086
		w * 0.75, -- 1086
		floorY + (h - floorY) * 0.5, -- 1086
		w * 0.52, -- 1086
		h - floorY, -- 1086
		{ -- 1086
			color = Color(64, 54, 50, 255), -- 1087
			opacity = 0.52, -- 1088
			smooth = true, -- 1089
			layer = -4 -- 1090
		} -- 1090
	) -- 1090
	uiArt:tryPlacePath( -- 1092
		"assets/art/tex_diorama_ming.clip|ming_stone", -- 1092
		"p02_floor_stone", -- 1092
		w * 0.5, -- 1092
		floorY * 0.5, -- 1092
		w, -- 1092
		floorY, -- 1092
		{ -- 1092
			color = Color(62, 58, 56, 255), -- 1093
			opacity = 0.48, -- 1094
			smooth = true, -- 1095
			layer = -3 -- 1096
		} -- 1096
	) -- 1096
	fillRadialGlow( -- 1100
		uiGlow, -- 1101
		w * 0.12, -- 1102
		floorY + h * 0.28, -- 1103
		w * 0.52, -- 1104
		h * 0.44, -- 1105
		Color( -- 1106
			198, -- 1106
			116, -- 1106
			56, -- 1106
			math.floor(78 * fireFlicker + 0.5) -- 1106
		), -- 1106
		Color(120, 50, 24, 0), -- 1107
		18 -- 1108
	) -- 1108
	local cutProg = smoothstep(0.62, 1.05, t) -- 1112
	local tremble = math.sin(t * 18) * 3 -- 1113
	local p1X = w * 0.42 + tremble -- 1114
	local p2X = w * 0.56 - tremble * 0.6 -- 1115
	local parentDrop = cutProg * 36 -- 1116
	uiInkDraw:drawPolygon( -- 1117
		{ -- 1117
			Vec2(p1X - 42, floorY), -- 1118
			Vec2(p1X + 34, floorY), -- 1119
			Vec2(p1X + 26 + cutProg * 26, floorY + 218 - parentDrop), -- 1120
			Vec2(p1X - 28 + cutProg * 14, floorY + 226 - parentDrop) -- 1121
		}, -- 1121
		Color(10, 9, 13, 212) -- 1122
	) -- 1122
	uiInkDraw:drawCircle( -- 1123
		Vec2(p1X + cutProg * 20, floorY + 248 - parentDrop), -- 1123
		24, -- 1123
		Color(10, 9, 13, 212) -- 1123
	) -- 1123
	uiInkDraw:drawPolygon( -- 1124
		{ -- 1124
			Vec2(p2X - 36, floorY), -- 1125
			Vec2(p2X + 32, floorY), -- 1126
			Vec2(p2X + 20 + cutProg * 32, floorY + 186 - parentDrop * 0.8), -- 1127
			Vec2(p2X - 24 + cutProg * 18, floorY + 194 - parentDrop * 0.8) -- 1128
		}, -- 1128
		Color(11, 10, 14, 202) -- 1129
	) -- 1129
	uiInkDraw:drawCircle( -- 1130
		Vec2(p2X - 2 + cutProg * 26, floorY + 214 - parentDrop * 0.8), -- 1130
		21, -- 1130
		Color(11, 10, 14, 202) -- 1130
	) -- 1130
	if cutProg > 0.01 then -- 1130
		local sx = w * (0.02 + cutProg * 0.46) -- 1134
		uiInkDraw:drawPolygon( -- 1135
			{ -- 1135
				Vec2(0, floorY), -- 1136
				Vec2(sx + 58, floorY), -- 1137
				Vec2(sx + 135, h), -- 1138
				Vec2(0, h) -- 1139
			}, -- 1139
			Color( -- 1140
				6, -- 1140
				6, -- 1140
				10, -- 1140
				math.floor(234 * cutProg + 0.5) -- 1140
			) -- 1140
		) -- 1140
		uiInkDraw:drawPolygon( -- 1141
			{ -- 1141
				Vec2(sx + 20, floorY + 160), -- 1142
				Vec2(sx + 275 * cutProg, floorY + 260), -- 1143
				Vec2(sx + 268 * cutProg, floorY + 276), -- 1144
				Vec2(sx + 14, floorY + 178) -- 1145
			}, -- 1145
			Color( -- 1146
				5, -- 1146
				5, -- 1146
				8, -- 1146
				math.floor(232 * cutProg + 0.5) -- 1146
			) -- 1146
		) -- 1146
	end -- 1146
	local threshX = w * 0.66 -- 1150
	uiDraw:drawRect( -- 1151
		Rect(threshX, floorY - 22, 26, 30), -- 1151
		Color(54, 38, 28, 255), -- 1151
		1.2, -- 1151
		Color(112, 86, 62, 210) -- 1151
	) -- 1151
	uiInkDraw:drawSegment( -- 1152
		Vec2(threshX, floorY + 8), -- 1152
		Vec2(threshX + 26, floorY + 8), -- 1152
		1.6, -- 1152
		Color(156, 128, 96, 200) -- 1152
	) -- 1152
	local rollK = smoothstep(0.98, 1.85, t) -- 1155
	if t >= 0.96 then -- 1155
		local startX = w * 0.14 -- 1157
		local stopX = threshX - 22 -- 1158
		local bx = startX + (stopX - startX) * rollK -- 1159
		local bounce = rollK < 1 and math.abs(math.sin(rollK * math.pi * 3.5)) * (1 - rollK) * 18 or 0 -- 1160
		local by = floorY + 14 + bounce -- 1161
		uiInkDraw:drawEllipse( -- 1163
			Vec2(bx, floorY + 2), -- 1163
			22, -- 1163
			5.2, -- 1163
			Color(6, 6, 10, 175) -- 1163
		) -- 1163
		if not uiArt:tryPlacePath( -- 1163
			"assets/art/cutscene_story_parts.clip|prologue_bowl_roll", -- 1165
			"p02_rolling_bowl", -- 1166
			bx, -- 1167
			by, -- 1168
			58, -- 1169
			46, -- 1170
			{ -- 1171
				anchorX = 0.5, -- 1172
				anchorY = 0.5, -- 1173
				angle = rollK * 580, -- 1174
				smooth = true, -- 1175
				layer = 5 -- 1176
			} -- 1176
		) then -- 1176
			uiInkDraw:drawCircle( -- 1179
				Vec2(bx, by), -- 1179
				16, -- 1179
				Color(168, 164, 152, 245) -- 1179
			) -- 1179
		end -- 1179
		if t >= 1.84 then -- 1179
			local impact = 1 - smoothstep(1.84, 2, t) -- 1182
			if impact > 0.02 then -- 1182
				uiInkDraw:drawSegment( -- 1184
					Vec2(threshX - 2, floorY + 8), -- 1185
					Vec2(threshX - 14 - (1 - impact) * 12, floorY + 18 + (1 - impact) * 8), -- 1186
					1.4, -- 1187
					Color( -- 1188
						220, -- 1188
						210, -- 1188
						194, -- 1188
						math.floor(210 * impact + 0.5) -- 1188
					) -- 1188
				) -- 1188
			end -- 1188
		end -- 1188
	end -- 1188
	local wobble = math.sin(t * 11) * 4 -- 1195
	if not uiArt:tryPlacePath( -- 1195
		"assets/art/cutscene_well_museum.clip|prologue_cabinet_doors", -- 1197
		"p02_shadow_cabinet_edge", -- 1198
		w + 22 + wobble * 0.4, -- 1199
		floorY + 88, -- 1200
		195, -- 1201
		198, -- 1202
		{ -- 1203
			anchorX = 0.5, -- 1204
			anchorY = 0.5, -- 1205
			color = Color(172, 152, 134, 255), -- 1206
			opacity = 0.96, -- 1207
			smooth = true, -- 1208
			layer = 3 -- 1209
		} -- 1209
	) then -- 1209
		uiDraw:drawRect( -- 1212
			Rect(w - 72 + wobble * 0.3, floorY, 64, 142), -- 1212
			Color(42, 30, 24, 250), -- 1212
			1.1, -- 1212
			Color(94, 72, 54, 180) -- 1212
		) -- 1212
	end -- 1212
	uiInkDraw:drawRect( -- 1216
		Rect(0, h - 46, w, 46), -- 1216
		Color(6, 8, 12, 244) -- 1216
	) -- 1216
	uiInkDraw:drawRect( -- 1217
		Rect(0, 0, w, 46), -- 1217
		Color(6, 8, 12, 244) -- 1217
	) -- 1217
end -- 1064
function PrologueIntroPlugin.prototype.drawP02EscapeVignette(self, uiDraw, uiInkDraw, uiGlow, ctx) -- 1222
	local w = ctx.uiW -- 1228
	local h = ctx.uiH -- 1229
	local a = clamp01(self.vignetteAlpha) -- 1230
	if a > 0.005 then -- 1230
		local edgeX = w * (0.09 + 0.06 * a) -- 1233
		local edgeY = h * (0.11 + 0.07 * a) -- 1234
		local peakA = math.floor(168 * a + 0.5) -- 1235
		local deep = PALETTE.crimsonDeep -- 1236
		local rouge = PALETTE.rouge -- 1237
		local cEdge = Color(deep.r, deep.g, deep.b, peakA) -- 1238
		local cZero = Color(deep.r, deep.g, deep.b, 0) -- 1239
		fillHGradRect( -- 1241
			uiDraw, -- 1241
			0, -- 1241
			0, -- 1241
			edgeX, -- 1241
			h, -- 1241
			cEdge, -- 1241
			cZero -- 1241
		) -- 1241
		fillHGradRect( -- 1242
			uiDraw, -- 1242
			w - edgeX, -- 1242
			0, -- 1242
			edgeX, -- 1242
			h, -- 1242
			cZero, -- 1242
			cEdge -- 1242
		) -- 1242
		fillVGradRect( -- 1243
			uiDraw, -- 1243
			0, -- 1243
			0, -- 1243
			w, -- 1243
			edgeY, -- 1243
			cEdge, -- 1243
			cZero -- 1243
		) -- 1243
		fillVGradRect( -- 1244
			uiDraw, -- 1244
			0, -- 1244
			h - edgeY, -- 1244
			w, -- 1244
			edgeY, -- 1244
			cZero, -- 1244
			cEdge -- 1244
		) -- 1244
		if self.heartbeatPulse > 0.02 then -- 1244
			local pa = math.floor(62 * self.heartbeatPulse * a + 0.5) -- 1248
			local cPulse = Color(rouge.r, rouge.g, rouge.b, pa) -- 1249
			local cPulseZero = Color(rouge.r, rouge.g, rouge.b, 0) -- 1250
			fillHGradRect( -- 1251
				uiGlow, -- 1251
				0, -- 1251
				0, -- 1251
				edgeX * 0.72, -- 1251
				h, -- 1251
				cPulse, -- 1251
				cPulseZero -- 1251
			) -- 1251
			fillHGradRect( -- 1252
				uiGlow, -- 1252
				w - edgeX * 0.72, -- 1252
				0, -- 1252
				edgeX * 0.72, -- 1252
				h, -- 1252
				cPulseZero, -- 1252
				cPulse -- 1252
			) -- 1252
		end -- 1252
	end -- 1252
	if self.rehearsalActive then -- 1252
		local groundY = h * 0.24 -- 1258
		local doorX = w * 0.14 -- 1259
		local cabX = w * 0.8 -- 1260
		local childX = doorX + (cabX - doorX) * self.escapePlayerX -- 1261
		local wobble = math.sin(self.stageElapsed * 9.5) * 4 -- 1262
		uiInkDraw:drawRect( -- 1265
			Rect(doorX - 18, groundY, 16, 130), -- 1265
			Color(48, 36, 28, 220) -- 1265
		) -- 1265
		uiDraw:drawCircle( -- 1266
			Vec2(doorX + 18, groundY + 8), -- 1266
			8, -- 1266
			Color(168, 164, 152, 220) -- 1266
		) -- 1266
		uiDraw:drawRect( -- 1268
			Rect(cabX, groundY, 74, 108), -- 1268
			Color(42, 31, 24, 240), -- 1268
			1.2, -- 1268
			Color(118, 92, 68, 195) -- 1268
		) -- 1268
		uiInkDraw:drawSegment( -- 1269
			Vec2(cabX + 8 + wobble * 0.5, groundY + 6), -- 1269
			Vec2(cabX + 8 + wobble * 0.5, groundY + 100), -- 1269
			2.2, -- 1269
			Color(176, 144, 106, 210) -- 1269
		) -- 1269
		if not ctx.uiArt:tryPlaceRun( -- 1269
			"child", -- 1271
			"p02_escape_child", -- 1271
			childX, -- 1271
			groundY, -- 1271
			46, -- 1271
			74, -- 1271
			self.stageElapsed * 1.8, -- 1271
			{facing = 1, layer = 3} -- 1271
		) then -- 1271
			uiDraw:drawRect( -- 1275
				Rect(childX - 12, groundY, 24, 54), -- 1275
				Color(168, 72, 54, 235) -- 1275
			) -- 1275
		end -- 1275
	end -- 1275
end -- 1222
function PrologueIntroPlugin.prototype.drawP02HiddenCabinet(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 1282
	local w = ctx.uiW -- 1289
	local h = ctx.uiH -- 1290
	local t = self.stageElapsed -- 1291
	local closeK = smoothstep(0, 0.26, t) -- 1292
	local doorW = w * (1.28 - 0.22 * closeK) -- 1295
	local doorH = h * 1.16 -- 1296
	local placedDoors = uiArt:tryPlacePath( -- 1297
		"assets/art/cutscene_well_museum.clip|prologue_cabinet_doors", -- 1298
		"p02_hidden_cabinet_doors", -- 1299
		w * 0.5, -- 1300
		h * 0.5, -- 1301
		doorW, -- 1302
		doorH, -- 1303
		{ -- 1304
			anchorX = 0.5, -- 1305
			anchorY = 0.5, -- 1306
			color = Color(78, 66, 56, 255), -- 1307
			opacity = 0.98, -- 1308
			smooth = true, -- 1309
			layer = 3 -- 1310
		} -- 1310
	) -- 1310
	if not placedDoors then -- 1310
		local slitW = w * (0.28 - 0.21 * closeK) -- 1314
		local leftW = (w - slitW) * 0.5 -- 1315
		uiDraw:drawRect( -- 1316
			Rect(0, 0, leftW, h), -- 1316
			Color(7, 7, 10, 248) -- 1316
		) -- 1316
		uiDraw:drawRect( -- 1317
			Rect(w - leftW, 0, leftW, h), -- 1317
			Color(7, 7, 10, 248) -- 1317
		) -- 1317
		uiInkDraw:drawSegment( -- 1318
			Vec2(leftW, 0), -- 1318
			Vec2(leftW, h), -- 1318
			1.4, -- 1318
			Color(66, 52, 40, 175) -- 1318
		) -- 1318
		uiInkDraw:drawSegment( -- 1319
			Vec2(w - leftW, 0), -- 1319
			Vec2(w - leftW, h), -- 1319
			1.4, -- 1319
			Color(66, 52, 40, 175) -- 1319
		) -- 1319
	else -- 1319
		local edgeW = w * 0.24 -- 1322
		fillHGradRect( -- 1323
			uiInkDraw, -- 1323
			0, -- 1323
			0, -- 1323
			edgeW, -- 1323
			h, -- 1323
			Color(5, 6, 9, 232), -- 1323
			Color(5, 6, 9, 0) -- 1323
		) -- 1323
		fillHGradRect( -- 1324
			uiInkDraw, -- 1324
			w - edgeW, -- 1324
			0, -- 1324
			edgeW, -- 1324
			h, -- 1324
			Color(5, 6, 9, 0), -- 1324
			Color(5, 6, 9, 232) -- 1324
		) -- 1324
	end -- 1324
	local footFade = 1 - smoothstep(0.3, 0.8, t) -- 1328
	if footFade > 0.02 then -- 1328
		local shadowX = w * 0.5 + (1 - footFade) * 38 -- 1330
		fillRadialGlow( -- 1331
			uiGlow, -- 1332
			shadowX, -- 1333
			h * 0.42, -- 1334
			32, -- 1335
			90, -- 1336
			Color( -- 1337
				148, -- 1337
				168, -- 1337
				184, -- 1337
				math.floor(32 * footFade + 0.5) -- 1337
			), -- 1337
			Color(90, 110, 130, 0), -- 1338
			12 -- 1339
		) -- 1339
	end -- 1339
	if self.vignetteAlpha > 0.005 then -- 1339
		local a = math.floor(140 * self.vignetteAlpha + 0.5) -- 1345
		local edge = w * 0.08 -- 1346
		fillHGradRect( -- 1347
			uiInkDraw, -- 1347
			0, -- 1347
			0, -- 1347
			edge, -- 1347
			h, -- 1347
			Color(124, 38, 42, a), -- 1347
			Color(124, 38, 42, 0) -- 1347
		) -- 1347
		fillHGradRect( -- 1348
			uiInkDraw, -- 1348
			w - edge, -- 1348
			0, -- 1348
			edge, -- 1348
			h, -- 1348
			Color(124, 38, 42, 0), -- 1348
			Color(124, 38, 42, a) -- 1348
		) -- 1348
	end -- 1348
end -- 1282
function PrologueIntroPlugin.prototype.drawP04WorldAction(self, fgDraw, fgGlow, worldArt, ctx) -- 1354
	local p = ctx.p -- 1360
	local cam = ctx.cam -- 1361
	local flash = self.p04FlashIntensity -- 1362
	local hintAlpha = self.p04PostHintAlpha -- 1363
	local zhou = p.childMode and p.partner or p.player -- 1365
	local xiao = p.childMode and p.player or p.partner -- 1366
	local zX = cam:sx(zhou.x) -- 1367
	local zY = cam:sy(zhou.y, zhou.depth) -- 1368
	local zH = cam:len(zhou.h) -- 1369
	local xX = cam:sx(xiao.x) -- 1370
	local xY = cam:sy(xiao.y, xiao.depth) -- 1371
	local xH = cam:len(xiao.h) -- 1372
	if flash > 0.01 then -- 1372
		fillGradQuad( -- 1377
			fgGlow, -- 1378
			cam.viewW, -- 1379
			cam.groundScreenY + cam:len(18), -- 1379
			Color( -- 1379
				238, -- 1379
				178, -- 1379
				108, -- 1379
				math.floor(96 * flash + 0.5) -- 1379
			), -- 1379
			cam.viewW, -- 1380
			cam.groundScreenY + cam:len(195), -- 1380
			Color( -- 1380
				224, -- 1380
				148, -- 1380
				82, -- 1380
				math.floor(72 * flash + 0.5) -- 1380
			), -- 1380
			zX - cam:len(140), -- 1381
			cam.groundScreenY + cam:len(140), -- 1381
			Color(200, 120, 62, 0), -- 1381
			zX - cam:len(140), -- 1382
			cam.groundScreenY, -- 1382
			Color(200, 120, 62, 0) -- 1382
		) -- 1382
		local wallBaseY = cam.groundScreenY + cam:len(14) -- 1386
		local shAlpha = math.floor(148 * flash + 0.5) -- 1387
		local shCol = Color(8, 10, 14, shAlpha) -- 1388
		fgDraw:drawPolygon( -- 1390
			{ -- 1390
				Vec2( -- 1391
					zX - cam:len(14), -- 1391
					wallBaseY -- 1391
				), -- 1391
				Vec2( -- 1392
					zX + cam:len(6), -- 1392
					wallBaseY -- 1392
				), -- 1392
				Vec2( -- 1393
					zX - cam:len(38), -- 1393
					wallBaseY + zH * 1.18 -- 1393
				), -- 1393
				Vec2( -- 1394
					zX - cam:len(64), -- 1394
					wallBaseY + zH * 1.12 -- 1394
				) -- 1394
			}, -- 1394
			shCol -- 1395
		) -- 1395
		fgDraw:drawPolygon( -- 1397
			{ -- 1397
				Vec2( -- 1398
					xX - cam:len(10), -- 1398
					wallBaseY -- 1398
				), -- 1398
				Vec2( -- 1399
					xX + cam:len(6), -- 1399
					wallBaseY -- 1399
				), -- 1399
				Vec2( -- 1400
					xX - cam:len(26), -- 1400
					wallBaseY + xH * 1.12 -- 1400
				), -- 1400
				Vec2( -- 1401
					xX - cam:len(44), -- 1401
					wallBaseY + xH * 1.06 -- 1401
				) -- 1401
			}, -- 1401
			shCol -- 1402
		) -- 1402
		local shieldK = smoothstep(0.1, 0.24, self.p04Elapsed) * (1 - smoothstep(0.5, 0.78, self.p04Elapsed)) -- 1405
		if shieldK > 0.02 then -- 1405
			local armX = zX + cam:len(10) -- 1407
			local armY = zY + zH * 0.66 -- 1408
			local cuffW = cam:len(13) -- 1409
			local cuffH = cam:len(7) -- 1410
			local sa = math.floor(235 * shieldK + 0.5) -- 1411
			fgDraw:drawPolygon( -- 1412
				{ -- 1412
					Vec2( -- 1413
						zX + cam:len(2), -- 1413
						armY - cuffH * 0.4 -- 1413
					), -- 1413
					Vec2(armX + cuffW, armY + cuffH * 0.9), -- 1414
					Vec2(armX + cuffW * 0.72, armY + cuffH * 1.75), -- 1415
					Vec2( -- 1416
						zX - cam:len(2), -- 1416
						armY + cuffH * 0.5 -- 1416
					) -- 1416
				}, -- 1416
				toColor(____exports.CUFF_SHARED_SPEC.indigoCloth, sa) -- 1417
			) -- 1417
			fgDraw:drawSegment( -- 1419
				Vec2(armX + cuffW * 0.45, armY + cuffH * 0.75), -- 1420
				Vec2(armX + cuffW * 0.82, armY + cuffH * 1.25), -- 1421
				1.3, -- 1422
				toColor( -- 1423
					____exports.CUFF_SHARED_SPEC.mendStitch, -- 1423
					math.floor(210 * shieldK + 0.5) -- 1423
				) -- 1423
			) -- 1423
			fillGradQuad( -- 1426
				fgDraw, -- 1427
				zX + cam:len(4), -- 1428
				zY + zH * 0.85, -- 1428
				Color( -- 1428
					10, -- 1428
					12, -- 1428
					18, -- 1428
					math.floor(92 * shieldK + 0.5) -- 1428
				), -- 1428
				zX + cam:len(4), -- 1429
				zY, -- 1429
				Color( -- 1429
					10, -- 1429
					12, -- 1429
					18, -- 1429
					math.floor(62 * shieldK + 0.5) -- 1429
				), -- 1429
				xX - cam:len(18), -- 1430
				xY, -- 1430
				Color(10, 12, 18, 0), -- 1430
				xX - cam:len(18), -- 1431
				xY + xH, -- 1431
				Color(10, 12, 18, 0) -- 1431
			) -- 1431
		end -- 1431
	end -- 1431
	if hintAlpha > 0.02 then -- 1431
		local baseWx = self.p04AnchorWorldX > 0 and self.p04AnchorWorldX or zhou.x -- 1438
		local hintBaseX = cam:sx(baseWx + 74) -- 1439
		local groundY = cam:sy(0, 0) -- 1440
		local boardW = cam:len(62) -- 1441
		local sheenBoost = flash * 0.55 -- 1442
		local aNorm = clamp01(hintAlpha + sheenBoost) -- 1443
		local placedBoard = worldArt:tryPlacePath( -- 1445
			"assets/art/cutscene_well_museum.clip|p04_window_board", -- 1446
			"p04_polished_window_board", -- 1447
			hintBaseX + boardW * 0.5, -- 1448
			groundY - 2, -- 1449
			boardW * 1.15, -- 1450
			cam:len(68), -- 1451
			{ -- 1452
				anchorX = 0.5, -- 1453
				anchorY = 0, -- 1454
				color = Color( -- 1455
					math.floor(188 + 64 * flash + 0.5), -- 1456
					math.floor(184 + 54 * flash + 0.5), -- 1457
					math.floor(176 + 34 * flash + 0.5), -- 1458
					255 -- 1459
				), -- 1459
				opacity = 0.88 * aNorm, -- 1461
				smooth = true, -- 1462
				layer = 4200 -- 1463
			} -- 1463
		) -- 1463
		if not placedBoard then -- 1463
			local boardY = groundY + cam:len(34) -- 1467
			fgDraw:drawRect( -- 1468
				Rect( -- 1469
					hintBaseX, -- 1469
					boardY, -- 1469
					boardW, -- 1469
					cam:len(12) -- 1469
				), -- 1469
				Color( -- 1470
					54, -- 1470
					42, -- 1470
					32, -- 1470
					math.floor(165 * aNorm + 0.5) -- 1470
				), -- 1470
				1, -- 1471
				Color( -- 1472
					126, -- 1472
					102, -- 1472
					76, -- 1472
					math.floor(150 * aNorm + 0.5) -- 1472
				) -- 1472
			) -- 1472
		end -- 1472
		fillRadialGlow( -- 1476
			fgGlow, -- 1477
			hintBaseX + boardW * 0.52, -- 1478
			groundY + cam:len(8), -- 1479
			boardW * 0.55, -- 1480
			cam:len(12), -- 1481
			Color( -- 1482
				232, -- 1482
				214, -- 1482
				178, -- 1482
				math.floor((46 + 84 * flash) * aNorm + 0.5) -- 1482
			), -- 1482
			Color(214, 186, 142, 0), -- 1483
			12 -- 1484
		) -- 1484
	end -- 1484
end -- 1354
return ____exports -- 1354