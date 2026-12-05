-- [ts]: atmosphere_grade.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 20
local Color = ____Dora.Color -- 20
local Rect = ____Dora.Rect -- 20
local SpriteEffect = ____Dora.SpriteEffect -- 20
local Vec2 = ____Dora.Vec2 -- 20
local View = ____Dora.View -- 20
local ____play = require("Script.watch.play") -- 21
local GATE_ROUTE_PERCENT = ____play.GATE_ROUTE_PERCENT -- 21
local ____theme = require("Script.watch.fe.theme") -- 24
local fillGradQuad = ____theme.fillGradQuad -- 24
local fillHGradRect = ____theme.fillHGradRect -- 24
local fillRadialGlow = ____theme.fillRadialGlow -- 24
local fillVGradRect = ____theme.fillVGradRect -- 24
local RAIN_POOL_SIZE = 48 -- 45
local function clamp01(v) -- 47
	if v <= 0 then -- 48
		return 0 -- 48
	end -- 48
	if v >= 1 then -- 49
		return 1 -- 49
	end -- 49
	return v -- 50
end -- 47
local function smoothstep(e0, e1, x) -- 53
	local t = clamp01((x - e0) / math.max(0.0001, e1 - e0)) -- 54
	return t * t * (3 - 2 * t) -- 55
end -- 53
local function lerp(a, b, t) -- 58
	return a + (b - a) * t -- 59
end -- 58
local function hash01(seed) -- 62
	local x = math.sin(seed * 127.1 + 311.7) * 43758.5453 -- 63
	return x - math.floor(x) -- 64
end -- 62
____exports.AtmosphereGradeSystem = __TS__Class() -- 67
local AtmosphereGradeSystem = ____exports.AtmosphereGradeSystem -- 67
AtmosphereGradeSystem.name = "AtmosphereGradeSystem" -- 67
function AtmosphereGradeSystem.prototype.____constructor(self) -- 83
	self.shaderInitTried = false -- 69
	self.shaderSupported = false -- 70
	self.postEffectMounted = false -- 71
	self.time = 0 -- 73
	self.currentSat = 1 -- 74
	self.targetSat = 1 -- 75
	self.lastVignette = 0 -- 76
	self.lastWashAlpha = 0 -- 77
	self.lastRainIntensity = 0 -- 78
	self.modeTag = "neutral" -- 79
	self.rainPool = {} -- 81
	local i = 0 -- 84
	do -- 84
		i = 0 -- 85
		while i < RAIN_POOL_SIZE do -- 85
			local ____self_rainPool_0 = self.rainPool -- 86
			____self_rainPool_0[#____self_rainPool_0 + 1] = { -- 86
				fx = hash01(i * 19.3 + 1.1), -- 87
				fy = hash01(i * 37.7 + 4.3), -- 88
				speed = 0.72 + hash01(i * 11.9) * 0.55, -- 89
				len = 16 + hash01(i * 23.1) * 18, -- 90
				alpha = 0.35 + hash01(i * 29.7) * 0.5 -- 91
			} -- 91
			i = i + 1 -- 85
		end -- 85
	end -- 85
end -- 83
function AtmosphereGradeSystem.prototype.reset(self) -- 96
	self.currentSat = 1 -- 97
	self.targetSat = 1 -- 98
	self.lastVignette = 0 -- 99
	self.lastWashAlpha = 0 -- 100
	self.lastRainIntensity = 0 -- 101
	self.modeTag = "neutral" -- 102
	self:clearPostEffect() -- 103
end -- 96
function AtmosphereGradeSystem.prototype.clearPostEffect(self) -- 106
	if self.postEffectMounted then -- 107
		do -- 107
			pcall(function() -- 107
				View.postEffect = nil -- 109
			end) -- 109
		end -- 109
		self.postEffectMounted = false -- 113
	end -- 113
end -- 106
function AtmosphereGradeSystem.prototype.ensureShader(self) -- 117
	if self.shaderInitTried then -- 118
		return self.shaderSupported -- 119
	end -- 119
	self.shaderInitTried = true -- 121
	do -- 121
		local function ____catch() -- 121
			self.satEffect = nil -- 134
			self.shaderSupported = false -- 135
		end -- 135
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 135
			local eff = SpriteEffect("builtin:vs_sprite", "builtin:fs_spritesaturation") -- 123
			if eff ~= nil then -- 124
				local pass = eff:get(1) -- 125
				if pass ~= nil then -- 126
					pass:set( -- 127
						"u_adjustment", -- 127
						1, -- 127
						0, -- 127
						0, -- 127
						0 -- 127
					) -- 127
					self.satEffect = eff -- 128
					self.shaderSupported = true -- 129
					return true, true -- 130
				end -- 130
			end -- 130
		end) -- 130
		if not ____try then -- 130
			____hasReturned, ____returnValue = ____catch() -- 130
		end -- 130
		if ____hasReturned then -- 130
			return ____returnValue -- 122
		end -- 122
	end -- 122
	return false -- 137
end -- 117
function AtmosphereGradeSystem.prototype.applyPostSaturation(self, sat, allowMount) -- 140
	local clamped = math.max( -- 141
		0.45, -- 141
		math.min(1.12, sat) -- 141
	) -- 141
	if not allowMount or math.abs(clamped - 1) < 0.012 then -- 142
		self:clearPostEffect() -- 143
		return -- 144
	end -- 144
	if not self:ensureShader() or self.satEffect == nil then -- 146
		return -- 147
	end -- 147
	do -- 147
		local function ____catch() -- 147
			self.shaderSupported = false -- 159
			self:clearPostEffect() -- 160
		end -- 160
		local ____try = pcall(function() -- 160
			local pass = self.satEffect:get(1) -- 150
			if pass ~= nil then -- 151
				pass:set( -- 152
					"u_adjustment", -- 152
					clamped, -- 152
					0, -- 152
					0, -- 152
					0 -- 152
				) -- 152
			end -- 152
			if not self.postEffectMounted then -- 154
				View.postEffect = self.satEffect -- 155
				self.postEffectMounted = true -- 156
			end -- 156
		end) -- 156
		if not ____try then -- 156
			____catch() -- 156
		end -- 156
	end -- 156
end -- 140
function AtmosphereGradeSystem.prototype.computeTargetSaturation(self, p, view, use3D, cue) -- 164
	local key = p.room.key -- 165
	if view.visualMode == "museum" or key == "museum" then -- 166
		self.modeTag = "neutral" -- 167
		return 1 -- 168
	end -- 168
	if key == "gate" and not use3D then -- 172
		local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 173
		if p.phase == "gate-farewell" and (view.storyRoute == "child" or gateWounded) then -- 174
			self.modeTag = "gate-2d-farewell" -- 175
			return 0.78 -- 176
		end -- 176
		if (p.phase == "gate-hold" or p.phase == "gate-send") and gateWounded then -- 178
			self.modeTag = "gate-2d-wounded" -- 179
			return p.phase == "gate-send" and 0.8 or 0.85 -- 180
		end -- 180
		self.modeTag = "neutral" -- 182
		return 1 -- 183
	end -- 183
	if not use3D then -- 186
		self.modeTag = "neutral" -- 187
		return 1 -- 188
	end -- 188
	if key == "gate" then -- 192
		local m = clamp01(cue and cue.gate.effectiveMorph or 0) -- 193
		local silent = (cue and cue.gate.behindGateSilent) == true -- 194
		local reunion = clamp01(cue and cue.gate.reunionPixelReturn or 0) -- 195
		if reunion > 0.05 then -- 196
			self.modeTag = "gate-3d-reunion" -- 197
			return lerp(0.76, 1, reunion) -- 198
		end -- 198
		self.modeTag = silent and "gate-3d-silent" or "gate-3d-count" -- 200
		return lerp(0.86, silent and 0.62 or 0.7, m) -- 201
	end -- 201
	if key == "outside" then -- 203
		local memW = math.sin(clamp01(cue and cue.outside.clothMemoryT or 0) * math.pi) -- 204
		self.modeTag = memW > 0.08 and "outside-3d-memory" or "outside-3d-cold" -- 205
		return lerp(0.66, 0.94, memW) -- 206
	end -- 206
	if key == "village" then -- 208
		local underTable = p.player.crouch and p.player.x >= p.ox + 286 and p.player.x <= p.ox + 432 -- 209
		self.modeTag = underTable and "village-3d-undertable" or "village-3d-cold" -- 210
		return underTable and 0.52 or 0.58 -- 211
	end -- 211
	if key == "forest" then -- 213
		local creekDawn = smoothstep(p.ox + 1140, p.ox + 1450, p.player.x) -- 214
		self.modeTag = creekDawn > 0.15 and "forest-3d-dawn" or "forest-3d-cold" -- 215
		return lerp(0.62, 0.86, creekDawn) -- 216
	end -- 216
	if key == "tower" then -- 218
		local indoors = p.towerDoorOpen or p.phase == "tower-desk" or p.phase == "tower-given" or p.phase == "tower-end" -- 219
		local warmT = indoors and smoothstep(p.ox + 455, p.ox + 560, p.player.x) or 0 -- 220
		local endWarm = (p.phase == "tower-given" or p.phase == "tower-end") and 1 or warmT -- 221
		self.modeTag = endWarm > 0.35 and "tower-3d-warm" or "tower-3d-porch" -- 222
		return lerp(0.8, 1, endWarm) -- 223
	end -- 223
	self.modeTag = "neutral" -- 226
	return 1 -- 227
end -- 164
function AtmosphereGradeSystem.prototype.update(self, dt, p, view, use3D, cue) -- 230
	if p.paused then -- 231
		self:clearPostEffect() -- 232
		return -- 233
	end -- 233
	local safeDt = math.min( -- 235
		0.05, -- 235
		math.max(0, dt) -- 235
	) -- 235
	self.time = self.time + safeDt -- 236
	self.targetSat = self:computeTargetSaturation(p, view, use3D, cue) -- 238
	local rate = math.min(1, safeDt * 3.8) -- 239
	self.currentSat = self.currentSat + (self.targetSat - self.currentSat) * (safeDt > 0 and rate or 1) -- 240
	self:applyPostSaturation(self.currentSat, true) -- 241
	if use3D and (p.room.key == "outside" or p.room.key == "gate") then -- 244
		local i = 0 -- 245
		do -- 245
			i = 0 -- 246
			while i < #self.rainPool do -- 246
				local r = self.rainPool[i + 1] -- 247
				r.fy = r.fy - r.speed * safeDt * 1.15 -- 248
				r.fx = r.fx - r.speed * safeDt * 0.24 -- 249
				if r.fy < -0.05 then -- 250
					r.fy = r.fy + 1.1 -- 251
					r.fx = (r.fx + 1.37) % 1 -- 252
				end -- 252
				if r.fx < -0.05 then -- 254
					r.fx = r.fx + 1.1 -- 255
				end -- 255
				i = i + 1 -- 246
			end -- 246
		end -- 246
	end -- 246
end -- 230
function AtmosphereGradeSystem.prototype.drawOverlay(self, overlayDraw, glowDraw, p, view, w, h, use3D, cue) -- 262
	self.lastVignette = 0 -- 272
	self.lastWashAlpha = 0 -- 273
	self.lastRainIntensity = 0 -- 274
	if w <= 0 or h <= 0 then -- 275
		return -- 276
	end -- 276
	local key = p.room.key -- 278
	local fxScale = math.max( -- 279
		0.5, -- 279
		math.min( -- 279
			2.2, -- 279
			math.min(w / 1280, h / 720) -- 279
		) -- 279
	) -- 279
	if not use3D and key == "gate" and (p.phase == "gate-hold" or p.phase == "gate-send") then -- 282
		local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 283
		if not gateWounded then -- 284
			return -- 285
		end -- 285
		local sendBoost = p.phase == "gate-send" and 1.18 or 1 -- 287
		local firePulse = 0.76 + 0.24 * math.sin(self.time * 11.5 + math.sin(self.time * 4.3)) -- 288
		local breath = 0.84 + 0.16 * math.sin(self.time * 2.6) -- 289
		fillRadialGlow( -- 292
			glowDraw, -- 293
			w * 0.08, -- 294
			h * 0.52, -- 295
			w * 0.44, -- 296
			h * 0.62, -- 297
			Color( -- 298
				218, -- 298
				76, -- 298
				38, -- 298
				math.floor(78 * firePulse * sendBoost + 0.5) -- 298
			), -- 298
			Color(148, 32, 22, 0), -- 299
			16 -- 300
		) -- 300
		if p.phase == "gate-send" then -- 303
			local ei = 0 -- 304
			do -- 304
				ei = 0 -- 305
				while ei < 14 do -- 305
					local ph = (self.time * (0.34 + ei % 4 * 0.11) + ei * 0.19) % 1 -- 306
					local ex = w * (0.03 + ei * 0.033 % 0.4) + math.sin(self.time * 2.8 + ei) * 16 * fxScale -- 307
					local ey = h * (0.08 + ph * 0.78) -- 308
					local ea = math.floor(145 * math.sin(ph * math.pi) + 0.5) -- 309
					glowDraw:drawDot( -- 310
						Vec2(ex, ey), -- 310
						(1.4 + ei % 3 * 0.6) * fxScale, -- 310
						Color(246, 142, 66, ea) -- 310
					) -- 310
					ei = ei + 1 -- 305
				end -- 305
			end -- 305
		end -- 305
		local coldReveal = p.phase == "gate-send" and 1 or smoothstep(1600, 2500, p.gateTick) -- 315
		if coldReveal > 0.02 then -- 316
			fillRadialGlow( -- 317
				glowDraw, -- 318
				w * 0.9, -- 319
				h * 0.36, -- 320
				w * 0.34, -- 321
				h * 0.56, -- 322
				Color( -- 323
					142, -- 323
					188, -- 323
					226, -- 323
					math.floor(66 * coldReveal + 0.5) -- 323
				), -- 323
				Color(42, 74, 114, 0), -- 324
				16 -- 325
			) -- 325
		end -- 325
		local vig = math.floor(92 * breath * sendBoost + 0.5) -- 330
		self.lastVignette = clamp01(vig / 160) -- 331
		self.lastWashAlpha = 0.07 -- 332
		overlayDraw:drawRect( -- 333
			Rect(0, 0, w, h), -- 333
			Color(20, 14, 18, 18) -- 333
		) -- 333
		self:drawVignette( -- 334
			overlayDraw, -- 334
			w, -- 334
			h, -- 334
			34, -- 334
			12, -- 334
			16, -- 334
			vig, -- 334
			0.17, -- 334
			0.16 -- 334
		) -- 334
		return -- 335
	end -- 335
	if not use3D then -- 338
		return -- 339
	end -- 339
	local washR = 14 -- 343
	local washG = 22 -- 344
	local washB = 36 -- 345
	local washA = 0 -- 346
	local vigR = 7 -- 347
	local vigG = 11 -- 348
	local vigB = 20 -- 349
	local vigA = 95 -- 350
	local vigSpanX = 0.18 -- 351
	local vigSpanY = 0.16 -- 352
	local rainAlpha = 0 -- 353
	if key == "gate" then -- 355
		local m = clamp01(cue and cue.gate.effectiveMorph or 0) -- 356
		local silent = (cue and cue.gate.behindGateSilent) == true -- 357
		local imp = clamp01(cue and cue.gate.behindGateImpulse or 0) -- 358
		local reunion = clamp01(cue and cue.gate.reunionPixelReturn or 0) -- 359
		washR = 14 -- 361
		washG = 22 -- 362
		washB = 38 -- 363
		washA = math.floor(lerp(10, silent and 34 or 24, m) * (1 - reunion) + 0.5) -- 364
		vigA = math.floor(lerp(82, silent and 148 or 126, m) * (1 - reunion * 0.6) + 0.5) -- 365
		rainAlpha = smoothstep(0.45, 0.98, m) * 0.52 * (1 - reunion) -- 366
		if imp > 0.04 and reunion < 0.1 then -- 369
			fillRadialGlow( -- 370
				glowDraw, -- 371
				w * 0.16, -- 372
				h * 0.48, -- 373
				w * 0.36, -- 374
				h * 0.54, -- 375
				Color( -- 376
					218, -- 376
					86, -- 376
					44, -- 376
					math.floor(92 * imp + 0.5) -- 376
				), -- 376
				Color(124, 34, 24, 0), -- 377
				14 -- 378
			) -- 378
		end -- 378
	elseif key == "outside" then -- 381
		local memW = math.sin(clamp01(cue and cue.outside.clothMemoryT or 0) * math.pi) -- 382
		washR = math.floor(lerp(14, 168, memW) + 0.5) -- 383
		washG = math.floor(lerp(24, 118, memW) + 0.5) -- 384
		washB = math.floor(lerp(42, 62, memW) + 0.5) -- 385
		washA = math.floor(lerp(28, 32, memW) + 0.5) -- 386
		vigR = math.floor(lerp(8, 28, memW) + 0.5) -- 387
		vigG = math.floor(lerp(13, 20, memW) + 0.5) -- 388
		vigB = math.floor(lerp(24, 14, memW) + 0.5) -- 389
		vigA = math.floor(lerp(134, 96, memW) + 0.5) -- 390
		rainAlpha = (1 - memW * 0.72) * 0.85 -- 391
		if memW > 0.04 then -- 393
			fillRadialGlow( -- 395
				glowDraw, -- 396
				w * 0.5, -- 397
				h * 0.52, -- 398
				w * 0.55, -- 399
				h * 0.52, -- 400
				Color( -- 401
					246, -- 401
					194, -- 401
					118, -- 401
					math.floor(52 * memW + 0.5) -- 401
				), -- 401
				Color(212, 144, 68, 0), -- 402
				16 -- 403
			) -- 403
		end -- 403
	elseif key == "village" then -- 406
		local underTable = p.player.crouch and p.player.x >= p.ox + 286 and p.player.x <= p.ox + 432 -- 407
		local scavDist = math.abs(p.scavX - p.player.x) -- 408
		local scavNear = p.room.scavenger ~= nil and clamp01(1 - scavDist / 260) * ((p.scavState == "chase" or p.scavState == "turn") and 1 or 0.65) or 0 -- 409
		local pulse = underTable and scavNear > 0.1 and (0.5 + 0.5 * math.sin(self.time * (5.2 + scavNear * 3.8))) * scavNear or 0 -- 412
		washR = 10 -- 416
		washG = 18 -- 417
		washB = 30 -- 418
		washA = math.floor(30 + (underTable and 12 or 0) + 0.5) -- 419
		vigR = math.floor(6 + pulse * 20 + 0.5) -- 420
		vigG = 10 -- 421
		vigB = math.floor(18 - pulse * 4 + 0.5) -- 422
		vigA = math.floor(142 + (underTable and 34 or 0) + pulse * 26 + 0.5) -- 423
		vigSpanX = 0.2 + (underTable and 0.06 or 0) + pulse * 0.03 -- 424
		vigSpanY = 0.18 + (underTable and 0.06 or 0) + pulse * 0.025 -- 425
	elseif key == "forest" then -- 426
		local creekDawn = smoothstep(p.ox + 1140, p.ox + 1450, p.player.x) -- 427
		washR = math.floor(lerp(10, 42, creekDawn) + 0.5) -- 428
		washG = math.floor(lerp(24, 34, creekDawn) + 0.5) -- 429
		washB = math.floor(lerp(28, 48, creekDawn) + 0.5) -- 430
		washA = math.floor(lerp(26, 14, creekDawn) + 0.5) -- 431
		vigR = math.floor(lerp(7, 14, creekDawn) + 0.5) -- 432
		vigG = math.floor(lerp(14, 15, creekDawn) + 0.5) -- 433
		vigB = math.floor(lerp(18, 22, creekDawn) + 0.5) -- 434
		vigA = math.floor(lerp(140, 102, creekDawn) + 0.5) -- 435
		local shaftVis = 1 - creekDawn * 0.85 -- 438
		if shaftVis > 0.04 then -- 439
			local sway = math.sin(self.time * 0.45) * 18 * fxScale -- 440
			local aTop = math.floor(24 * shaftVis + 0.5) -- 441
			local cTop = Color(148, 192, 214, aTop) -- 442
			local cBot = Color(120, 168, 194, 0) -- 443
			fillGradQuad( -- 444
				glowDraw, -- 444
				w * 0.24 + sway, -- 445
				h, -- 445
				cTop, -- 445
				w * 0.34 + sway, -- 446
				h, -- 446
				cTop, -- 446
				w * 0.2 + sway, -- 447
				h * 0.12, -- 447
				cBot, -- 447
				w * 0.06 + sway, -- 448
				h * 0.12, -- 448
				cBot -- 448
			) -- 448
			fillGradQuad( -- 449
				glowDraw, -- 449
				w * 0.66 - sway * 0.7, -- 450
				h, -- 450
				cTop, -- 450
				w * 0.75 - sway * 0.7, -- 451
				h, -- 451
				cTop, -- 451
				w * 0.6 - sway * 0.7, -- 452
				h * 0.14, -- 452
				cBot, -- 452
				w * 0.47 - sway * 0.7, -- 453
				h * 0.14, -- 453
				cBot -- 453
			) -- 453
		end -- 453
		if creekDawn > 0.04 then -- 457
			fillRadialGlow( -- 458
				glowDraw, -- 459
				w * 0.76, -- 460
				h * 0.72, -- 461
				w * 0.48, -- 462
				h * 0.34, -- 463
				Color( -- 464
					238, -- 464
					198, -- 464
					146, -- 464
					math.floor(54 * creekDawn + 0.5) -- 464
				), -- 464
				Color(148, 162, 198, 0), -- 465
				16 -- 466
			) -- 466
		end -- 466
	elseif key == "tower" then -- 469
		local indoors = p.towerDoorOpen or p.phase == "tower-desk" or p.phase == "tower-given" or p.phase == "tower-end" -- 470
		local warmT = indoors and ((p.phase == "tower-given" or p.phase == "tower-end") and 1 or smoothstep(p.ox + 455, p.ox + 560, p.player.x)) or 0 -- 471
		washR = math.floor(lerp(16, 196, warmT) + 0.5) -- 474
		washG = math.floor(lerp(24, 144, warmT) + 0.5) -- 475
		washB = math.floor(lerp(38, 76, warmT) + 0.5) -- 476
		washA = math.floor(lerp(18, 16, warmT) + 0.5) -- 477
		vigR = math.floor(lerp(8, 22, warmT) + 0.5) -- 478
		vigG = math.floor(lerp(12, 14, warmT) + 0.5) -- 479
		vigB = math.floor(lerp(22, 10, warmT) + 0.5) -- 480
		vigA = math.floor(lerp(116, 86, warmT) + 0.5) -- 481
		if warmT > 0.1 then -- 483
			local flick = 0.93 + 0.07 * math.sin(self.time * 3.2) -- 484
			fillRadialGlow( -- 485
				glowDraw, -- 486
				w * 0.68, -- 487
				h * 0.56, -- 488
				w * 0.48, -- 489
				h * 0.46, -- 490
				Color( -- 491
					248, -- 491
					196, -- 491
					114, -- 491
					math.floor(36 * warmT * flick + 0.5) -- 491
				), -- 491
				Color(218, 142, 64, 0), -- 492
				16 -- 493
			) -- 493
		end -- 493
	end -- 493
	if washA > 1 then -- 499
		overlayDraw:drawRect( -- 500
			Rect(0, 0, w, h), -- 500
			Color(washR, washG, washB, washA) -- 500
		) -- 500
	end -- 500
	if rainAlpha > 0.04 then -- 504
		local ri = 0 -- 505
		do -- 505
			ri = 0 -- 506
			while ri < #self.rainPool do -- 506
				local drop = self.rainPool[ri + 1] -- 507
				local rx = drop.fx * w -- 508
				local ry = drop.fy * h -- 509
				local rLen = drop.len * fxScale -- 510
				local ra = math.floor(68 * drop.alpha * rainAlpha + 0.5) -- 511
				glowDraw:drawSegment( -- 512
					Vec2(rx, ry), -- 513
					Vec2(rx + rLen * 0.22, ry + rLen), -- 514
					0.85 * fxScale, -- 515
					Color(168, 194, 222, ra) -- 516
				) -- 516
				ri = ri + 1 -- 506
			end -- 506
		end -- 506
	end -- 506
	if vigA > 2 then -- 522
		self:drawVignette( -- 523
			overlayDraw, -- 523
			w, -- 523
			h, -- 523
			vigR, -- 523
			vigG, -- 523
			vigB, -- 523
			vigA, -- 523
			vigSpanX, -- 523
			vigSpanY -- 523
		) -- 523
	end -- 523
	self.lastVignette = clamp01(vigA / 200) -- 526
	self.lastWashAlpha = clamp01(washA / 255) -- 527
	self.lastRainIntensity = clamp01(rainAlpha) -- 528
end -- 262
function AtmosphereGradeSystem.prototype.drawVignette(self, draw, w, h, r, g, b, alpha, spanXFrac, spanYFrac) -- 531
	local edgeX = w * spanXFrac -- 542
	local edgeY = h * spanYFrac -- 543
	local cEdge = Color( -- 544
		r, -- 544
		g, -- 544
		b, -- 544
		math.min(220, alpha) -- 544
	) -- 544
	local cZero = Color(r, g, b, 0) -- 545
	fillHGradRect( -- 546
		draw, -- 546
		0, -- 546
		0, -- 546
		edgeX, -- 546
		h, -- 546
		cEdge, -- 546
		cZero -- 546
	) -- 546
	fillHGradRect( -- 547
		draw, -- 547
		w - edgeX, -- 547
		0, -- 547
		edgeX, -- 547
		h, -- 547
		cZero, -- 547
		cEdge -- 547
	) -- 547
	fillVGradRect( -- 548
		draw, -- 548
		0, -- 548
		0, -- 548
		w, -- 548
		edgeY, -- 548
		cEdge, -- 548
		cZero -- 548
	) -- 548
	fillVGradRect( -- 549
		draw, -- 549
		0, -- 549
		h - edgeY, -- 549
		w, -- 549
		edgeY, -- 549
		cZero, -- 549
		cEdge -- 549
	) -- 549
end -- 531
function AtmosphereGradeSystem.prototype.getDebugState(self) -- 552
	return { -- 553
		saturation = self.currentSat, -- 554
		targetSaturation = self.targetSat, -- 555
		postEffectActive = self.postEffectMounted, -- 556
		shaderSupported = self.shaderSupported, -- 557
		vignetteStrength = self.lastVignette, -- 558
		washAlpha = self.lastWashAlpha, -- 559
		rainIntensity = self.lastRainIntensity, -- 560
		modeTag = self.modeTag -- 561
	} -- 561
end -- 552
return ____exports -- 552
