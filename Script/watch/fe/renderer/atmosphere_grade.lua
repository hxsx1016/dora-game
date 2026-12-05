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
	local isGateRoom = key == "gate" or key == "city_night" and (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0 -- 172
	if isGateRoom and not use3D then -- 173
		local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 174
		if p.phase == "gate-farewell" and (view.storyRoute == "child" or gateWounded) then -- 175
			self.modeTag = "gate-2d-farewell" -- 176
			return 0.78 -- 177
		end -- 177
		if (p.phase == "gate-hold" or p.phase == "gate-send") and gateWounded then -- 179
			self.modeTag = "gate-2d-wounded" -- 180
			return p.phase == "gate-send" and 0.8 or 0.85 -- 181
		end -- 181
		self.modeTag = "neutral" -- 183
		return 1 -- 184
	end -- 184
	if not use3D then -- 187
		self.modeTag = "neutral" -- 188
		return 1 -- 189
	end -- 189
	if isGateRoom then -- 193
		local m = clamp01(cue and cue.gate.effectiveMorph or 0) -- 194
		local silent = (cue and cue.gate.behindGateSilent) == true -- 195
		local reunion = clamp01(cue and cue.gate.reunionPixelReturn or 0) -- 196
		if reunion > 0.05 then -- 197
			self.modeTag = "gate-3d-reunion" -- 198
			return lerp(0.76, 1, reunion) -- 199
		end -- 199
		self.modeTag = silent and "gate-3d-silent" or "gate-3d-count" -- 201
		return lerp(0.86, silent and 0.62 or 0.7, m) -- 202
	end -- 202
	if key == "outside" then -- 204
		local memW = math.sin(clamp01(cue and cue.outside.clothMemoryT or 0) * math.pi) -- 205
		self.modeTag = memW > 0.08 and "outside-3d-memory" or "outside-3d-cold" -- 206
		return lerp(0.66, 0.94, memW) -- 207
	end -- 207
	if key == "village" then -- 209
		local underTable = p.player.crouch and p.player.x >= p.ox + 286 and p.player.x <= p.ox + 432 -- 210
		self.modeTag = underTable and "village-3d-undertable" or "village-3d-cold" -- 211
		return underTable and 0.52 or 0.58 -- 212
	end -- 212
	if key == "forest" then -- 214
		local creekDawn = smoothstep(p.ox + 1140, p.ox + 1450, p.player.x) -- 215
		self.modeTag = creekDawn > 0.15 and "forest-3d-dawn" or "forest-3d-cold" -- 216
		return lerp(0.62, 0.86, creekDawn) -- 217
	end -- 217
	if key == "tower" then -- 219
		local indoors = p.towerDoorOpen or p.phase == "tower-desk" or p.phase == "tower-given" or p.phase == "tower-end" -- 220
		local warmT = indoors and smoothstep(p.ox + 455, p.ox + 560, p.player.x) or 0 -- 221
		local endWarm = (p.phase == "tower-given" or p.phase == "tower-end") and 1 or warmT -- 222
		self.modeTag = endWarm > 0.35 and "tower-3d-warm" or "tower-3d-porch" -- 223
		return lerp(0.8, 1, endWarm) -- 224
	end -- 224
	self.modeTag = "neutral" -- 227
	return 1 -- 228
end -- 164
function AtmosphereGradeSystem.prototype.update(self, dt, p, view, use3D, cue) -- 231
	if p.paused then -- 232
		self:clearPostEffect() -- 233
		return -- 234
	end -- 234
	local safeDt = math.min( -- 236
		0.05, -- 236
		math.max(0, dt) -- 236
	) -- 236
	self.time = self.time + safeDt -- 237
	self.targetSat = self:computeTargetSaturation(p, view, use3D, cue) -- 239
	local rate = math.min(1, safeDt * 3.8) -- 240
	self.currentSat = self.currentSat + (self.targetSat - self.currentSat) * (safeDt > 0 and rate or 1) -- 241
	self:applyPostSaturation(self.currentSat, true) -- 242
	if use3D and (p.room.key == "outside" or p.room.key == "gate" or p.room.key == "city_night") then -- 245
		local i = 0 -- 246
		do -- 246
			i = 0 -- 247
			while i < #self.rainPool do -- 247
				local r = self.rainPool[i + 1] -- 248
				r.fy = r.fy - r.speed * safeDt * 1.15 -- 249
				r.fx = r.fx - r.speed * safeDt * 0.24 -- 250
				if r.fy < -0.05 then -- 251
					r.fy = r.fy + 1.1 -- 252
					r.fx = (r.fx + 1.37) % 1 -- 253
				end -- 253
				if r.fx < -0.05 then -- 255
					r.fx = r.fx + 1.1 -- 256
				end -- 256
				i = i + 1 -- 247
			end -- 247
		end -- 247
	end -- 247
end -- 231
function AtmosphereGradeSystem.prototype.drawOverlay(self, overlayDraw, glowDraw, p, view, w, h, use3D, cue) -- 263
	self.lastVignette = 0 -- 273
	self.lastWashAlpha = 0 -- 274
	self.lastRainIntensity = 0 -- 275
	if w <= 0 or h <= 0 then -- 276
		return -- 277
	end -- 277
	local key = p.room.key -- 279
	local fxScale = math.max( -- 280
		0.5, -- 280
		math.min( -- 280
			2.2, -- 280
			math.min(w / 1280, h / 720) -- 280
		) -- 280
	) -- 280
	if not use3D and (key == "gate" or key == "city_night") and (p.phase == "gate-hold" or p.phase == "gate-send") then -- 283
		local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 284
		if not gateWounded then -- 285
			return -- 286
		end -- 286
		local sendBoost = p.phase == "gate-send" and 1.18 or 1 -- 288
		local firePulse = 0.76 + 0.24 * math.sin(self.time * 11.5 + math.sin(self.time * 4.3)) -- 289
		local breath = 0.84 + 0.16 * math.sin(self.time * 2.6) -- 290
		fillRadialGlow( -- 293
			glowDraw, -- 294
			w * 0.08, -- 295
			h * 0.52, -- 296
			w * 0.44, -- 297
			h * 0.62, -- 298
			Color( -- 299
				218, -- 299
				76, -- 299
				38, -- 299
				math.floor(78 * firePulse * sendBoost + 0.5) -- 299
			), -- 299
			Color(148, 32, 22, 0), -- 300
			16 -- 301
		) -- 301
		if p.phase == "gate-send" then -- 304
			local ei = 0 -- 305
			do -- 305
				ei = 0 -- 306
				while ei < 14 do -- 306
					local ph = (self.time * (0.34 + ei % 4 * 0.11) + ei * 0.19) % 1 -- 307
					local ex = w * (0.03 + ei * 0.033 % 0.4) + math.sin(self.time * 2.8 + ei) * 16 * fxScale -- 308
					local ey = h * (0.08 + ph * 0.78) -- 309
					local ea = math.floor(145 * math.sin(ph * math.pi) + 0.5) -- 310
					glowDraw:drawDot( -- 311
						Vec2(ex, ey), -- 311
						(1.4 + ei % 3 * 0.6) * fxScale, -- 311
						Color(246, 142, 66, ea) -- 311
					) -- 311
					ei = ei + 1 -- 306
				end -- 306
			end -- 306
		end -- 306
		local coldReveal = p.phase == "gate-send" and 1 or smoothstep(1600, 2500, p.gateTick) -- 316
		if coldReveal > 0.02 then -- 317
			fillRadialGlow( -- 318
				glowDraw, -- 319
				w * 0.9, -- 320
				h * 0.36, -- 321
				w * 0.34, -- 322
				h * 0.56, -- 323
				Color( -- 324
					142, -- 324
					188, -- 324
					226, -- 324
					math.floor(66 * coldReveal + 0.5) -- 324
				), -- 324
				Color(42, 74, 114, 0), -- 325
				16 -- 326
			) -- 326
		end -- 326
		local vig = math.floor(92 * breath * sendBoost + 0.5) -- 331
		self.lastVignette = clamp01(vig / 160) -- 332
		self.lastWashAlpha = 0.07 -- 333
		overlayDraw:drawRect( -- 334
			Rect(0, 0, w, h), -- 334
			Color(20, 14, 18, 18) -- 334
		) -- 334
		self:drawVignette( -- 335
			overlayDraw, -- 335
			w, -- 335
			h, -- 335
			34, -- 335
			12, -- 335
			16, -- 335
			vig, -- 335
			0.17, -- 335
			0.16 -- 335
		) -- 335
		return -- 336
	end -- 336
	if not use3D then -- 339
		return -- 340
	end -- 340
	local washR = 14 -- 344
	local washG = 22 -- 345
	local washB = 36 -- 346
	local washA = 0 -- 347
	local vigR = 7 -- 348
	local vigG = 11 -- 349
	local vigB = 20 -- 350
	local vigA = 95 -- 351
	local vigSpanX = 0.18 -- 352
	local vigSpanY = 0.16 -- 353
	local rainAlpha = 0 -- 354
	if key == "gate" or key == "city_night" then -- 356
		local m = clamp01(cue and cue.gate.effectiveMorph or 0) -- 357
		local silent = (cue and cue.gate.behindGateSilent) == true -- 358
		local imp = clamp01(cue and cue.gate.behindGateImpulse or 0) -- 359
		local reunion = clamp01(cue and cue.gate.reunionPixelReturn or 0) -- 360
		washR = 14 -- 362
		washG = 22 -- 363
		washB = 38 -- 364
		washA = math.floor(lerp(10, silent and 34 or 24, m) * (1 - reunion) + 0.5) -- 365
		vigA = math.floor(lerp(82, silent and 148 or 126, m) * (1 - reunion * 0.6) + 0.5) -- 366
		rainAlpha = smoothstep(0.45, 0.98, m) * 0.52 * (1 - reunion) -- 367
		if imp > 0.04 and reunion < 0.1 then -- 370
			fillRadialGlow( -- 371
				glowDraw, -- 372
				w * 0.16, -- 373
				h * 0.48, -- 374
				w * 0.36, -- 375
				h * 0.54, -- 376
				Color( -- 377
					218, -- 377
					86, -- 377
					44, -- 377
					math.floor(92 * imp + 0.5) -- 377
				), -- 377
				Color(124, 34, 24, 0), -- 378
				14 -- 379
			) -- 379
		end -- 379
	elseif key == "outside" then -- 382
		local memW = math.sin(clamp01(cue and cue.outside.clothMemoryT or 0) * math.pi) -- 383
		washR = math.floor(lerp(14, 168, memW) + 0.5) -- 384
		washG = math.floor(lerp(24, 118, memW) + 0.5) -- 385
		washB = math.floor(lerp(42, 62, memW) + 0.5) -- 386
		washA = math.floor(lerp(28, 32, memW) + 0.5) -- 387
		vigR = math.floor(lerp(8, 28, memW) + 0.5) -- 388
		vigG = math.floor(lerp(13, 20, memW) + 0.5) -- 389
		vigB = math.floor(lerp(24, 14, memW) + 0.5) -- 390
		vigA = math.floor(lerp(134, 96, memW) + 0.5) -- 391
		rainAlpha = (1 - memW * 0.72) * 0.85 -- 392
		if memW > 0.04 then -- 394
			fillRadialGlow( -- 396
				glowDraw, -- 397
				w * 0.5, -- 398
				h * 0.52, -- 399
				w * 0.55, -- 400
				h * 0.52, -- 401
				Color( -- 402
					246, -- 402
					194, -- 402
					118, -- 402
					math.floor(52 * memW + 0.5) -- 402
				), -- 402
				Color(212, 144, 68, 0), -- 403
				16 -- 404
			) -- 404
		end -- 404
	elseif key == "village" then -- 407
		local underTable = p.player.crouch and p.player.x >= p.ox + 286 and p.player.x <= p.ox + 432 -- 408
		local scavDist = math.abs(p.scavX - p.player.x) -- 409
		local scavNear = p.room.scavenger ~= nil and clamp01(1 - scavDist / 260) * ((p.scavState == "chase" or p.scavState == "turn") and 1 or 0.65) or 0 -- 410
		local pulse = underTable and scavNear > 0.1 and (0.5 + 0.5 * math.sin(self.time * (5.2 + scavNear * 3.8))) * scavNear or 0 -- 413
		washR = 10 -- 417
		washG = 18 -- 418
		washB = 30 -- 419
		washA = math.floor(30 + (underTable and 12 or 0) + 0.5) -- 420
		vigR = math.floor(6 + pulse * 20 + 0.5) -- 421
		vigG = 10 -- 422
		vigB = math.floor(18 - pulse * 4 + 0.5) -- 423
		vigA = math.floor(142 + (underTable and 34 or 0) + pulse * 26 + 0.5) -- 424
		vigSpanX = 0.2 + (underTable and 0.06 or 0) + pulse * 0.03 -- 425
		vigSpanY = 0.18 + (underTable and 0.06 or 0) + pulse * 0.025 -- 426
	elseif key == "forest" then -- 427
		local creekDawn = smoothstep(p.ox + 1140, p.ox + 1450, p.player.x) -- 428
		washR = math.floor(lerp(10, 42, creekDawn) + 0.5) -- 429
		washG = math.floor(lerp(24, 34, creekDawn) + 0.5) -- 430
		washB = math.floor(lerp(28, 48, creekDawn) + 0.5) -- 431
		washA = math.floor(lerp(26, 14, creekDawn) + 0.5) -- 432
		vigR = math.floor(lerp(7, 14, creekDawn) + 0.5) -- 433
		vigG = math.floor(lerp(14, 15, creekDawn) + 0.5) -- 434
		vigB = math.floor(lerp(18, 22, creekDawn) + 0.5) -- 435
		vigA = math.floor(lerp(140, 102, creekDawn) + 0.5) -- 436
		local shaftVis = 1 - creekDawn * 0.85 -- 439
		if shaftVis > 0.04 then -- 440
			local sway = math.sin(self.time * 0.45) * 18 * fxScale -- 441
			local aTop = math.floor(24 * shaftVis + 0.5) -- 442
			local cTop = Color(148, 192, 214, aTop) -- 443
			local cBot = Color(120, 168, 194, 0) -- 444
			fillGradQuad( -- 445
				glowDraw, -- 445
				w * 0.24 + sway, -- 446
				h, -- 446
				cTop, -- 446
				w * 0.34 + sway, -- 447
				h, -- 447
				cTop, -- 447
				w * 0.2 + sway, -- 448
				h * 0.12, -- 448
				cBot, -- 448
				w * 0.06 + sway, -- 449
				h * 0.12, -- 449
				cBot -- 449
			) -- 449
			fillGradQuad( -- 450
				glowDraw, -- 450
				w * 0.66 - sway * 0.7, -- 451
				h, -- 451
				cTop, -- 451
				w * 0.75 - sway * 0.7, -- 452
				h, -- 452
				cTop, -- 452
				w * 0.6 - sway * 0.7, -- 453
				h * 0.14, -- 453
				cBot, -- 453
				w * 0.47 - sway * 0.7, -- 454
				h * 0.14, -- 454
				cBot -- 454
			) -- 454
		end -- 454
		if creekDawn > 0.04 then -- 458
			fillRadialGlow( -- 459
				glowDraw, -- 460
				w * 0.76, -- 461
				h * 0.72, -- 462
				w * 0.48, -- 463
				h * 0.34, -- 464
				Color( -- 465
					238, -- 465
					198, -- 465
					146, -- 465
					math.floor(54 * creekDawn + 0.5) -- 465
				), -- 465
				Color(148, 162, 198, 0), -- 466
				16 -- 467
			) -- 467
		end -- 467
	elseif key == "tower" then -- 470
		local indoors = p.towerDoorOpen or p.phase == "tower-desk" or p.phase == "tower-given" or p.phase == "tower-end" -- 471
		local warmT = indoors and ((p.phase == "tower-given" or p.phase == "tower-end") and 1 or smoothstep(p.ox + 455, p.ox + 560, p.player.x)) or 0 -- 472
		washR = math.floor(lerp(16, 196, warmT) + 0.5) -- 475
		washG = math.floor(lerp(24, 144, warmT) + 0.5) -- 476
		washB = math.floor(lerp(38, 76, warmT) + 0.5) -- 477
		washA = math.floor(lerp(18, 16, warmT) + 0.5) -- 478
		vigR = math.floor(lerp(8, 22, warmT) + 0.5) -- 479
		vigG = math.floor(lerp(12, 14, warmT) + 0.5) -- 480
		vigB = math.floor(lerp(22, 10, warmT) + 0.5) -- 481
		vigA = math.floor(lerp(116, 86, warmT) + 0.5) -- 482
		if warmT > 0.1 then -- 484
			local flick = 0.93 + 0.07 * math.sin(self.time * 3.2) -- 485
			fillRadialGlow( -- 486
				glowDraw, -- 487
				w * 0.68, -- 488
				h * 0.56, -- 489
				w * 0.48, -- 490
				h * 0.46, -- 491
				Color( -- 492
					248, -- 492
					196, -- 492
					114, -- 492
					math.floor(36 * warmT * flick + 0.5) -- 492
				), -- 492
				Color(218, 142, 64, 0), -- 493
				16 -- 494
			) -- 494
		end -- 494
	end -- 494
	if washA > 1 then -- 500
		overlayDraw:drawRect( -- 501
			Rect(0, 0, w, h), -- 501
			Color(washR, washG, washB, washA) -- 501
		) -- 501
	end -- 501
	if rainAlpha > 0.04 then -- 505
		local ri = 0 -- 506
		do -- 506
			ri = 0 -- 507
			while ri < #self.rainPool do -- 507
				local drop = self.rainPool[ri + 1] -- 508
				local rx = drop.fx * w -- 509
				local ry = drop.fy * h -- 510
				local rLen = drop.len * fxScale -- 511
				local ra = math.floor(68 * drop.alpha * rainAlpha + 0.5) -- 512
				glowDraw:drawSegment( -- 513
					Vec2(rx, ry), -- 514
					Vec2(rx + rLen * 0.22, ry + rLen), -- 515
					0.85 * fxScale, -- 516
					Color(168, 194, 222, ra) -- 517
				) -- 517
				ri = ri + 1 -- 507
			end -- 507
		end -- 507
	end -- 507
	if vigA > 2 then -- 523
		self:drawVignette( -- 524
			overlayDraw, -- 524
			w, -- 524
			h, -- 524
			vigR, -- 524
			vigG, -- 524
			vigB, -- 524
			vigA, -- 524
			vigSpanX, -- 524
			vigSpanY -- 524
		) -- 524
	end -- 524
	self.lastVignette = clamp01(vigA / 200) -- 527
	self.lastWashAlpha = clamp01(washA / 255) -- 528
	self.lastRainIntensity = clamp01(rainAlpha) -- 529
end -- 263
function AtmosphereGradeSystem.prototype.drawVignette(self, draw, w, h, r, g, b, alpha, spanXFrac, spanYFrac) -- 532
	local edgeX = w * spanXFrac -- 543
	local edgeY = h * spanYFrac -- 544
	local cEdge = Color( -- 545
		r, -- 545
		g, -- 545
		b, -- 545
		math.min(220, alpha) -- 545
	) -- 545
	local cZero = Color(r, g, b, 0) -- 546
	fillHGradRect( -- 547
		draw, -- 547
		0, -- 547
		0, -- 547
		edgeX, -- 547
		h, -- 547
		cEdge, -- 547
		cZero -- 547
	) -- 547
	fillHGradRect( -- 548
		draw, -- 548
		w - edgeX, -- 548
		0, -- 548
		edgeX, -- 548
		h, -- 548
		cZero, -- 548
		cEdge -- 548
	) -- 548
	fillVGradRect( -- 549
		draw, -- 549
		0, -- 549
		0, -- 549
		w, -- 549
		edgeY, -- 549
		cEdge, -- 549
		cZero -- 549
	) -- 549
	fillVGradRect( -- 550
		draw, -- 550
		0, -- 550
		h - edgeY, -- 550
		w, -- 550
		edgeY, -- 550
		cZero, -- 550
		cEdge -- 550
	) -- 550
end -- 532
function AtmosphereGradeSystem.prototype.getDebugState(self) -- 553
	return { -- 554
		saturation = self.currentSat, -- 555
		targetSaturation = self.targetSat, -- 556
		postEffectActive = self.postEffectMounted, -- 557
		shaderSupported = self.shaderSupported, -- 558
		vignetteStrength = self.lastVignette, -- 559
		washAlpha = self.lastWashAlpha, -- 560
		rainIntensity = self.lastRainIntensity, -- 561
		modeTag = self.modeTag -- 562
	} -- 562
end -- 553
return ____exports -- 553
