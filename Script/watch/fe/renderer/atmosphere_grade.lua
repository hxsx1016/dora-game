-- [ts]: atmosphere_grade.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 26
local App = ____Dora.App -- 26
local Color = ____Dora.Color -- 26
local Rect = ____Dora.Rect -- 26
local SpriteEffect = ____Dora.SpriteEffect -- 26
local Vec2 = ____Dora.Vec2 -- 26
local View = ____Dora.View -- 26
local ____play = require("Script.watch.play") -- 27
local GATE_ROUTE_PERCENT = ____play.GATE_ROUTE_PERCENT -- 27
local ____theme = require("Script.watch.fe.theme") -- 30
local fillGradQuad = ____theme.fillGradQuad -- 30
local fillHGradRect = ____theme.fillHGradRect -- 30
local fillRadialGlow = ____theme.fillRadialGlow -- 30
local fillVGradRect = ____theme.fillVGradRect -- 30
--- GL 系后端采用的原生后处理策略：抓帧通道会翻转 3D 场景层，必须关闭。
local GL_VIEW_POST_FX_MODE = "off" -- 64
--- GL 系后端当前原生后处理策略（验收脚本据此断言平台表；不改热修开关）。
function ____exports.glViewPostFxMode() -- 67
	return GL_VIEW_POST_FX_MODE -- 68
end -- 67
--- 按引擎平台决定原生后处理策略（独立可测；GL 系后端共用 GL_VIEW_POST_FX_MODE）。
function ____exports.viewPostFxModeForPlatform(platform) -- 72
	if platform == "Windows" or platform == "macOS" or platform == "iOS" then -- 73
		return "builtin" -- 74
	end -- 74
	return GL_VIEW_POST_FX_MODE -- 76
end -- 72
--- 当前运行平台的原生后处理策略；任何读取异常都退回 off，绝不冒险挂载会翻转画面的着色器。
function ____exports.resolveViewPostFxMode() -- 80
	do -- 80
		local function ____catch() -- 80
			return true, "off" -- 84
		end -- 84
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 84
			return true, ____exports.viewPostFxModeForPlatform(App.platform) -- 82
		end) -- 82
		if not ____try then -- 82
			____hasReturned, ____returnValue = ____catch() -- 82
		end -- 82
		if ____hasReturned then -- 82
			return ____returnValue -- 81
		end -- 81
	end -- 81
end -- 80
local RAIN_POOL_SIZE = 48 -- 88
local function clamp01(v) -- 90
	if v <= 0 then -- 91
		return 0 -- 91
	end -- 91
	if v >= 1 then -- 92
		return 1 -- 92
	end -- 92
	return v -- 93
end -- 90
local function smoothstep(e0, e1, x) -- 96
	local t = clamp01((x - e0) / math.max(0.0001, e1 - e0)) -- 97
	return t * t * (3 - 2 * t) -- 98
end -- 96
local function lerp(a, b, t) -- 101
	return a + (b - a) * t -- 102
end -- 101
local function hash01(seed) -- 105
	local x = math.sin(seed * 127.1 + 311.7) * 43758.5453 -- 106
	return x - math.floor(x) -- 107
end -- 105
____exports.AtmosphereGradeSystem = __TS__Class() -- 110
local AtmosphereGradeSystem = ____exports.AtmosphereGradeSystem -- 110
AtmosphereGradeSystem.name = "AtmosphereGradeSystem" -- 110
function AtmosphereGradeSystem.prototype.____constructor(self) -- 127
	self.shaderInitTried = false -- 112
	self.shaderSupported = false -- 113
	self.postEffectMounted = false -- 114
	self.postFxMode = "off" -- 115
	self.time = 0 -- 117
	self.currentSat = 1 -- 118
	self.targetSat = 1 -- 119
	self.lastVignette = 0 -- 120
	self.lastWashAlpha = 0 -- 121
	self.lastRainIntensity = 0 -- 122
	self.modeTag = "neutral" -- 123
	self.rainPool = {} -- 125
	local i = 0 -- 128
	do -- 128
		i = 0 -- 129
		while i < RAIN_POOL_SIZE do -- 129
			local ____self_rainPool_0 = self.rainPool -- 130
			____self_rainPool_0[#____self_rainPool_0 + 1] = { -- 130
				fx = hash01(i * 19.3 + 1.1), -- 131
				fy = hash01(i * 37.7 + 4.3), -- 132
				speed = 0.72 + hash01(i * 11.9) * 0.55, -- 133
				len = 16 + hash01(i * 23.1) * 18, -- 134
				alpha = 0.35 + hash01(i * 29.7) * 0.5 -- 135
			} -- 135
			i = i + 1 -- 129
		end -- 129
	end -- 129
end -- 127
function AtmosphereGradeSystem.prototype.reset(self) -- 140
	self.currentSat = 1 -- 141
	self.targetSat = 1 -- 142
	self.lastVignette = 0 -- 143
	self.lastWashAlpha = 0 -- 144
	self.lastRainIntensity = 0 -- 145
	self.modeTag = "neutral" -- 146
	self:clearPostEffect() -- 147
end -- 140
function AtmosphereGradeSystem.prototype.clearPostEffect(self) -- 150
	if self.postEffectMounted then -- 151
		do -- 151
			pcall(function() -- 151
				View.postEffect = nil -- 153
			end) -- 153
		end -- 153
		self.postEffectMounted = false -- 157
	end -- 157
end -- 150
function AtmosphereGradeSystem.prototype.ensureShader(self) -- 161
	if self.shaderInitTried then -- 162
		return self.shaderSupported -- 163
	end -- 163
	self.shaderInitTried = true -- 165
	self.postFxMode = ____exports.resolveViewPostFxMode() -- 166
	if self.postFxMode == "off" then -- 167
		self.satEffect = nil -- 169
		self.shaderSupported = false -- 170
		return false -- 171
	end -- 171
	do -- 171
		local function ____catch() -- 171
			self.satEffect = nil -- 185
			self.shaderSupported = false -- 186
		end -- 186
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 186
			local eff = SpriteEffect("builtin:vs_sprite", "builtin:fs_spritesaturation") -- 174
			if eff ~= nil then -- 175
				local pass = eff:get(1) -- 176
				if pass ~= nil then -- 177
					pass:set( -- 178
						"u_adjustment", -- 178
						1, -- 178
						0, -- 178
						0, -- 178
						0 -- 178
					) -- 178
					self.satEffect = eff -- 179
					self.shaderSupported = true -- 180
					return true, true -- 181
				end -- 181
			end -- 181
		end) -- 181
		if not ____try then -- 181
			____hasReturned, ____returnValue = ____catch() -- 181
		end -- 181
		if ____hasReturned then -- 181
			return ____returnValue -- 173
		end -- 173
	end -- 173
	return false -- 188
end -- 161
function AtmosphereGradeSystem.prototype.applyPostSaturation(self, sat, allowMount) -- 191
	local clamped = math.max( -- 192
		0.45, -- 192
		math.min(1.12, sat) -- 192
	) -- 192
	if not allowMount or math.abs(clamped - 1) < 0.012 then -- 193
		self:clearPostEffect() -- 194
		return -- 195
	end -- 195
	if not self:ensureShader() or self.satEffect == nil then -- 197
		self:clearPostEffect() -- 198
		return -- 199
	end -- 199
	do -- 199
		local function ____catch() -- 199
			self.shaderSupported = false -- 211
			self:clearPostEffect() -- 212
		end -- 212
		local ____try = pcall(function() -- 212
			local pass = self.satEffect:get(1) -- 202
			if pass ~= nil then -- 203
				pass:set( -- 204
					"u_adjustment", -- 204
					clamped, -- 204
					0, -- 204
					0, -- 204
					0 -- 204
				) -- 204
			end -- 204
			if not self.postEffectMounted then -- 206
				View.postEffect = self.satEffect -- 207
				self.postEffectMounted = true -- 208
			end -- 208
		end) -- 208
		if not ____try then -- 208
			____catch() -- 208
		end -- 208
	end -- 208
end -- 191
function AtmosphereGradeSystem.prototype.computeTargetSaturation(self, p, view, use3D, cue) -- 216
	local key = p.room.key -- 217
	if view.visualMode == "museum" or key == "museum" then -- 218
		self.modeTag = "neutral" -- 219
		return 1 -- 220
	end -- 220
	local isGateRoom = key == "gate" or key == "city_night" and (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0 -- 224
	if isGateRoom and not use3D then -- 225
		local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 226
		if p.phase == "gate-farewell" and (view.storyRoute == "child" or gateWounded) then -- 227
			self.modeTag = "gate-2d-farewell" -- 228
			return 0.78 -- 229
		end -- 229
		if (p.phase == "gate-hold" or p.phase == "gate-send") and gateWounded then -- 231
			self.modeTag = "gate-2d-wounded" -- 232
			return p.phase == "gate-send" and 0.8 or 0.85 -- 233
		end -- 233
		self.modeTag = "neutral" -- 235
		return 1 -- 236
	end -- 236
	if not use3D then -- 239
		self.modeTag = "neutral" -- 240
		return 1 -- 241
	end -- 241
	if isGateRoom then -- 245
		local m = clamp01(cue and cue.gate.effectiveMorph or 0) -- 246
		local silent = (cue and cue.gate.behindGateSilent) == true -- 247
		local reunion = clamp01(cue and cue.gate.reunionPixelReturn or 0) -- 248
		if reunion > 0.05 then -- 249
			self.modeTag = "gate-3d-reunion" -- 250
			return lerp(0.76, 1, reunion) -- 251
		end -- 251
		self.modeTag = silent and "gate-3d-silent" or "gate-3d-count" -- 253
		return lerp(0.86, silent and 0.62 or 0.7, m) -- 254
	end -- 254
	if key == "outside" then -- 256
		local memW = math.sin(clamp01(cue and cue.outside.clothMemoryT or 0) * math.pi) -- 257
		self.modeTag = memW > 0.08 and "outside-3d-memory" or "outside-3d-cold" -- 258
		return lerp(0.66, 0.94, memW) -- 259
	end -- 259
	if key == "village" then -- 261
		local underTable = p.player.crouch and p.player.x >= p.ox + 286 and p.player.x <= p.ox + 432 -- 262
		self.modeTag = underTable and "village-3d-undertable" or "village-3d-cold" -- 263
		return underTable and 0.52 or 0.58 -- 264
	end -- 264
	if key == "forest" then -- 266
		local creekDawn = smoothstep(p.ox + 1140, p.ox + 1450, p.player.x) -- 267
		self.modeTag = creekDawn > 0.15 and "forest-3d-dawn" or "forest-3d-cold" -- 268
		return lerp(0.62, 0.86, creekDawn) -- 269
	end -- 269
	if key == "tower" then -- 271
		local indoors = p.towerDoorOpen or p.phase == "tower-desk" or p.phase == "tower-given" or p.phase == "tower-end" -- 272
		local warmT = indoors and smoothstep(p.ox + 455, p.ox + 560, p.player.x) or 0 -- 273
		local endWarm = (p.phase == "tower-given" or p.phase == "tower-end") and 1 or warmT -- 274
		self.modeTag = endWarm > 0.35 and "tower-3d-warm" or "tower-3d-porch" -- 275
		return lerp(0.8, 1, endWarm) -- 276
	end -- 276
	self.modeTag = "neutral" -- 279
	return 1 -- 280
end -- 216
function AtmosphereGradeSystem.prototype.update(self, dt, p, view, use3D, cue) -- 283
	if p.paused then -- 284
		self:clearPostEffect() -- 285
		return -- 286
	end -- 286
	local safeDt = math.min( -- 288
		0.05, -- 288
		math.max(0, dt) -- 288
	) -- 288
	self.time = self.time + safeDt -- 289
	self.targetSat = self:computeTargetSaturation(p, view, use3D, cue) -- 291
	local rate = math.min(1, safeDt * 3.8) -- 292
	self.currentSat = self.currentSat + (self.targetSat - self.currentSat) * (safeDt > 0 and rate or 1) -- 293
	self:applyPostSaturation(self.currentSat, true) -- 294
	if use3D and (p.room.key == "outside" or p.room.key == "gate" or p.room.key == "city_night") then -- 297
		local i = 0 -- 298
		do -- 298
			i = 0 -- 299
			while i < #self.rainPool do -- 299
				local r = self.rainPool[i + 1] -- 300
				r.fy = r.fy - r.speed * safeDt * 1.15 -- 301
				r.fx = r.fx - r.speed * safeDt * 0.24 -- 302
				if r.fy < -0.05 then -- 303
					r.fy = r.fy + 1.1 -- 304
					r.fx = (r.fx + 1.37) % 1 -- 305
				end -- 305
				if r.fx < -0.05 then -- 307
					r.fx = r.fx + 1.1 -- 308
				end -- 308
				i = i + 1 -- 299
			end -- 299
		end -- 299
	end -- 299
end -- 283
function AtmosphereGradeSystem.prototype.drawOverlay(self, overlayDraw, glowDraw, p, view, w, h, use3D, cue) -- 315
	self.lastVignette = 0 -- 325
	self.lastWashAlpha = 0 -- 326
	self.lastRainIntensity = 0 -- 327
	if w <= 0 or h <= 0 then -- 328
		return -- 329
	end -- 329
	local key = p.room.key -- 331
	local fxScale = math.max( -- 332
		0.5, -- 332
		math.min( -- 332
			2.2, -- 332
			math.min(w / 1280, h / 720) -- 332
		) -- 332
	) -- 332
	if not use3D and (key == "gate" or key == "city_night") and (p.phase == "gate-hold" or p.phase == "gate-send") then -- 335
		local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 336
		if not gateWounded then -- 337
			return -- 338
		end -- 338
		local sendBoost = p.phase == "gate-send" and 1.18 or 1 -- 340
		local firePulse = 0.76 + 0.24 * math.sin(self.time * 11.5 + math.sin(self.time * 4.3)) -- 341
		local breath = 0.84 + 0.16 * math.sin(self.time * 2.6) -- 342
		fillRadialGlow( -- 345
			glowDraw, -- 346
			w * 0.08, -- 347
			h * 0.52, -- 348
			w * 0.44, -- 349
			h * 0.62, -- 350
			Color( -- 351
				218, -- 351
				76, -- 351
				38, -- 351
				math.floor(78 * firePulse * sendBoost + 0.5) -- 351
			), -- 351
			Color(148, 32, 22, 0), -- 352
			16 -- 353
		) -- 353
		if p.phase == "gate-send" then -- 356
			local ei = 0 -- 357
			do -- 357
				ei = 0 -- 358
				while ei < 14 do -- 358
					local ph = (self.time * (0.34 + ei % 4 * 0.11) + ei * 0.19) % 1 -- 359
					local ex = w * (0.03 + ei * 0.033 % 0.4) + math.sin(self.time * 2.8 + ei) * 16 * fxScale -- 360
					local ey = h * (0.08 + ph * 0.78) -- 361
					local ea = math.floor(145 * math.sin(ph * math.pi) + 0.5) -- 362
					glowDraw:drawDot( -- 363
						Vec2(ex, ey), -- 363
						(1.4 + ei % 3 * 0.6) * fxScale, -- 363
						Color(246, 142, 66, ea) -- 363
					) -- 363
					ei = ei + 1 -- 358
				end -- 358
			end -- 358
		end -- 358
		local coldReveal = p.phase == "gate-send" and 1 or smoothstep(1600, 2500, p.gateTick) -- 368
		if coldReveal > 0.02 then -- 369
			fillRadialGlow( -- 370
				glowDraw, -- 371
				w * 0.9, -- 372
				h * 0.36, -- 373
				w * 0.34, -- 374
				h * 0.56, -- 375
				Color( -- 376
					142, -- 376
					188, -- 376
					226, -- 376
					math.floor(66 * coldReveal + 0.5) -- 376
				), -- 376
				Color(42, 74, 114, 0), -- 377
				16 -- 378
			) -- 378
		end -- 378
		local vig = math.floor(92 * breath * sendBoost + 0.5) -- 383
		self.lastVignette = clamp01(vig / 160) -- 384
		self.lastWashAlpha = 0.07 -- 385
		overlayDraw:drawRect( -- 386
			Rect(0, 0, w, h), -- 386
			Color(20, 14, 18, 18) -- 386
		) -- 386
		self:drawVignette( -- 387
			overlayDraw, -- 387
			w, -- 387
			h, -- 387
			34, -- 387
			12, -- 387
			16, -- 387
			vig, -- 387
			0.17, -- 387
			0.16 -- 387
		) -- 387
		return -- 388
	end -- 388
	if not use3D then -- 391
		return -- 392
	end -- 392
	local washR = 14 -- 396
	local washG = 22 -- 397
	local washB = 36 -- 398
	local washA = 0 -- 399
	local vigR = 7 -- 400
	local vigG = 11 -- 401
	local vigB = 20 -- 402
	local vigA = 95 -- 403
	local vigSpanX = 0.18 -- 404
	local vigSpanY = 0.16 -- 405
	local rainAlpha = 0 -- 406
	if key == "gate" or key == "city_night" then -- 408
		local m = clamp01(cue and cue.gate.effectiveMorph or 0) -- 409
		local silent = (cue and cue.gate.behindGateSilent) == true -- 410
		local imp = clamp01(cue and cue.gate.behindGateImpulse or 0) -- 411
		local reunion = clamp01(cue and cue.gate.reunionPixelReturn or 0) -- 412
		washR = 14 -- 414
		washG = 22 -- 415
		washB = 38 -- 416
		washA = math.floor(lerp(10, silent and 34 or 24, m) * (1 - reunion) + 0.5) -- 417
		vigA = math.floor(lerp(82, silent and 148 or 126, m) * (1 - reunion * 0.6) + 0.5) -- 418
		rainAlpha = smoothstep(0.45, 0.98, m) * 0.52 * (1 - reunion) -- 419
		if imp > 0.04 and reunion < 0.1 then -- 422
			fillRadialGlow( -- 423
				glowDraw, -- 424
				w * 0.16, -- 425
				h * 0.48, -- 426
				w * 0.36, -- 427
				h * 0.54, -- 428
				Color( -- 429
					218, -- 429
					86, -- 429
					44, -- 429
					math.floor(92 * imp + 0.5) -- 429
				), -- 429
				Color(124, 34, 24, 0), -- 430
				14 -- 431
			) -- 431
		end -- 431
	elseif key == "outside" then -- 434
		local memW = math.sin(clamp01(cue and cue.outside.clothMemoryT or 0) * math.pi) -- 435
		washR = math.floor(lerp(14, 168, memW) + 0.5) -- 436
		washG = math.floor(lerp(24, 118, memW) + 0.5) -- 437
		washB = math.floor(lerp(42, 62, memW) + 0.5) -- 438
		washA = math.floor(lerp(28, 32, memW) + 0.5) -- 439
		vigR = math.floor(lerp(8, 28, memW) + 0.5) -- 440
		vigG = math.floor(lerp(13, 20, memW) + 0.5) -- 441
		vigB = math.floor(lerp(24, 14, memW) + 0.5) -- 442
		vigA = math.floor(lerp(134, 96, memW) + 0.5) -- 443
		rainAlpha = (1 - memW * 0.72) * 0.85 -- 444
		if memW > 0.04 then -- 446
			fillRadialGlow( -- 448
				glowDraw, -- 449
				w * 0.5, -- 450
				h * 0.52, -- 451
				w * 0.55, -- 452
				h * 0.52, -- 453
				Color( -- 454
					246, -- 454
					194, -- 454
					118, -- 454
					math.floor(52 * memW + 0.5) -- 454
				), -- 454
				Color(212, 144, 68, 0), -- 455
				16 -- 456
			) -- 456
		end -- 456
	elseif key == "village" then -- 459
		local underTable = p.player.crouch and p.player.x >= p.ox + 286 and p.player.x <= p.ox + 432 -- 460
		local scavDist = math.abs(p.scavX - p.player.x) -- 461
		local scavNear = p.room.scavenger ~= nil and clamp01(1 - scavDist / 260) * ((p.scavState == "chase" or p.scavState == "turn") and 1 or 0.65) or 0 -- 462
		local pulse = underTable and scavNear > 0.1 and (0.5 + 0.5 * math.sin(self.time * (5.2 + scavNear * 3.8))) * scavNear or 0 -- 465
		washR = 10 -- 469
		washG = 18 -- 470
		washB = 30 -- 471
		washA = math.floor(30 + (underTable and 12 or 0) + 0.5) -- 472
		vigR = math.floor(6 + pulse * 20 + 0.5) -- 473
		vigG = 10 -- 474
		vigB = math.floor(18 - pulse * 4 + 0.5) -- 475
		vigA = math.floor(142 + (underTable and 34 or 0) + pulse * 26 + 0.5) -- 476
		vigSpanX = 0.2 + (underTable and 0.06 or 0) + pulse * 0.03 -- 477
		vigSpanY = 0.18 + (underTable and 0.06 or 0) + pulse * 0.025 -- 478
	elseif key == "forest" then -- 479
		local creekDawn = smoothstep(p.ox + 1140, p.ox + 1450, p.player.x) -- 480
		washR = math.floor(lerp(10, 42, creekDawn) + 0.5) -- 481
		washG = math.floor(lerp(24, 34, creekDawn) + 0.5) -- 482
		washB = math.floor(lerp(28, 48, creekDawn) + 0.5) -- 483
		washA = math.floor(lerp(26, 14, creekDawn) + 0.5) -- 484
		vigR = math.floor(lerp(7, 14, creekDawn) + 0.5) -- 485
		vigG = math.floor(lerp(14, 15, creekDawn) + 0.5) -- 486
		vigB = math.floor(lerp(18, 22, creekDawn) + 0.5) -- 487
		vigA = math.floor(lerp(140, 102, creekDawn) + 0.5) -- 488
		local shaftVis = 1 - creekDawn * 0.85 -- 491
		if shaftVis > 0.04 then -- 492
			local sway = math.sin(self.time * 0.45) * 18 * fxScale -- 493
			local aTop = math.floor(24 * shaftVis + 0.5) -- 494
			local cTop = Color(148, 192, 214, aTop) -- 495
			local cBot = Color(120, 168, 194, 0) -- 496
			fillGradQuad( -- 497
				glowDraw, -- 497
				w * 0.24 + sway, -- 498
				h, -- 498
				cTop, -- 498
				w * 0.34 + sway, -- 499
				h, -- 499
				cTop, -- 499
				w * 0.2 + sway, -- 500
				h * 0.12, -- 500
				cBot, -- 500
				w * 0.06 + sway, -- 501
				h * 0.12, -- 501
				cBot -- 501
			) -- 501
			fillGradQuad( -- 502
				glowDraw, -- 502
				w * 0.66 - sway * 0.7, -- 503
				h, -- 503
				cTop, -- 503
				w * 0.75 - sway * 0.7, -- 504
				h, -- 504
				cTop, -- 504
				w * 0.6 - sway * 0.7, -- 505
				h * 0.14, -- 505
				cBot, -- 505
				w * 0.47 - sway * 0.7, -- 506
				h * 0.14, -- 506
				cBot -- 506
			) -- 506
		end -- 506
		if creekDawn > 0.04 then -- 510
			fillRadialGlow( -- 511
				glowDraw, -- 512
				w * 0.76, -- 513
				h * 0.72, -- 514
				w * 0.48, -- 515
				h * 0.34, -- 516
				Color( -- 517
					238, -- 517
					198, -- 517
					146, -- 517
					math.floor(54 * creekDawn + 0.5) -- 517
				), -- 517
				Color(148, 162, 198, 0), -- 518
				16 -- 519
			) -- 519
		end -- 519
	elseif key == "tower" then -- 522
		local indoors = p.towerDoorOpen or p.phase == "tower-desk" or p.phase == "tower-given" or p.phase == "tower-end" -- 523
		local warmT = indoors and ((p.phase == "tower-given" or p.phase == "tower-end") and 1 or smoothstep(p.ox + 455, p.ox + 560, p.player.x)) or 0 -- 524
		washR = math.floor(lerp(16, 196, warmT) + 0.5) -- 527
		washG = math.floor(lerp(24, 144, warmT) + 0.5) -- 528
		washB = math.floor(lerp(38, 76, warmT) + 0.5) -- 529
		washA = math.floor(lerp(18, 16, warmT) + 0.5) -- 530
		vigR = math.floor(lerp(8, 22, warmT) + 0.5) -- 531
		vigG = math.floor(lerp(12, 14, warmT) + 0.5) -- 532
		vigB = math.floor(lerp(22, 10, warmT) + 0.5) -- 533
		vigA = math.floor(lerp(116, 86, warmT) + 0.5) -- 534
		if warmT > 0.1 then -- 536
			local flick = 0.93 + 0.07 * math.sin(self.time * 3.2) -- 537
			fillRadialGlow( -- 538
				glowDraw, -- 539
				w * 0.68, -- 540
				h * 0.56, -- 541
				w * 0.48, -- 542
				h * 0.46, -- 543
				Color( -- 544
					248, -- 544
					196, -- 544
					114, -- 544
					math.floor(36 * warmT * flick + 0.5) -- 544
				), -- 544
				Color(218, 142, 64, 0), -- 545
				16 -- 546
			) -- 546
		end -- 546
	end -- 546
	if washA > 1 then -- 552
		overlayDraw:drawRect( -- 553
			Rect(0, 0, w, h), -- 553
			Color(washR, washG, washB, washA) -- 553
		) -- 553
	end -- 553
	if rainAlpha > 0.04 then -- 557
		local ri = 0 -- 558
		do -- 558
			ri = 0 -- 559
			while ri < #self.rainPool do -- 559
				local drop = self.rainPool[ri + 1] -- 560
				local rx = drop.fx * w -- 561
				local ry = drop.fy * h -- 562
				local rLen = drop.len * fxScale -- 563
				local ra = math.floor(68 * drop.alpha * rainAlpha + 0.5) -- 564
				glowDraw:drawSegment( -- 565
					Vec2(rx, ry), -- 566
					Vec2(rx + rLen * 0.22, ry + rLen), -- 567
					0.85 * fxScale, -- 568
					Color(168, 194, 222, ra) -- 569
				) -- 569
				ri = ri + 1 -- 559
			end -- 559
		end -- 559
	end -- 559
	if vigA > 2 then -- 575
		self:drawVignette( -- 576
			overlayDraw, -- 576
			w, -- 576
			h, -- 576
			vigR, -- 576
			vigG, -- 576
			vigB, -- 576
			vigA, -- 576
			vigSpanX, -- 576
			vigSpanY -- 576
		) -- 576
	end -- 576
	self.lastVignette = clamp01(vigA / 200) -- 579
	self.lastWashAlpha = clamp01(washA / 255) -- 580
	self.lastRainIntensity = clamp01(rainAlpha) -- 581
end -- 315
function AtmosphereGradeSystem.prototype.drawVignette(self, draw, w, h, r, g, b, alpha, spanXFrac, spanYFrac) -- 584
	local edgeX = w * spanXFrac -- 595
	local edgeY = h * spanYFrac -- 596
	local cEdge = Color( -- 597
		r, -- 597
		g, -- 597
		b, -- 597
		math.min(220, alpha) -- 597
	) -- 597
	local cZero = Color(r, g, b, 0) -- 598
	fillHGradRect( -- 599
		draw, -- 599
		0, -- 599
		0, -- 599
		edgeX, -- 599
		h, -- 599
		cEdge, -- 599
		cZero -- 599
	) -- 599
	fillHGradRect( -- 600
		draw, -- 600
		w - edgeX, -- 600
		0, -- 600
		edgeX, -- 600
		h, -- 600
		cZero, -- 600
		cEdge -- 600
	) -- 600
	fillVGradRect( -- 601
		draw, -- 601
		0, -- 601
		0, -- 601
		w, -- 601
		edgeY, -- 601
		cEdge, -- 601
		cZero -- 601
	) -- 601
	fillVGradRect( -- 602
		draw, -- 602
		0, -- 602
		h - edgeY, -- 602
		w, -- 602
		edgeY, -- 602
		cZero, -- 602
		cEdge -- 602
	) -- 602
end -- 584
function AtmosphereGradeSystem.prototype.getDebugState(self) -- 605
	return { -- 606
		saturation = self.currentSat, -- 607
		targetSaturation = self.targetSat, -- 608
		postEffectActive = self.postEffectMounted, -- 609
		shaderSupported = self.shaderSupported, -- 610
		postEffectMode = self.postFxMode, -- 611
		vignetteStrength = self.lastVignette, -- 612
		washAlpha = self.lastWashAlpha, -- 613
		rainIntensity = self.lastRainIntensity, -- 614
		modeTag = self.modeTag -- 615
	} -- 615
end -- 605
return ____exports -- 605
