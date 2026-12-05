-- [ts]: atmosphere_grade.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 23
local App = ____Dora.App -- 23
local Color = ____Dora.Color -- 23
local Rect = ____Dora.Rect -- 23
local SpriteEffect = ____Dora.SpriteEffect -- 23
local Vec2 = ____Dora.Vec2 -- 23
local View = ____Dora.View -- 23
local ____play = require("Script.watch.play") -- 24
local GATE_ROUTE_PERCENT = ____play.GATE_ROUTE_PERCENT -- 24
local ____theme = require("Script.watch.fe.theme") -- 27
local fillGradQuad = ____theme.fillGradQuad -- 27
local fillHGradRect = ____theme.fillHGradRect -- 27
local fillRadialGlow = ____theme.fillRadialGlow -- 27
local fillVGradRect = ____theme.fillVGradRect -- 27
--- GL 系后端当前采用的原生后处理策略：
-- v0.2.13 热修阶段先 `off`（只保留 2D 图层），随后由 V 翻转自定义着色器接管。
local GL_VIEW_POST_FX_MODE = "off" -- 61
--- GL 系后端当前原生后处理策略（验收脚本据此断言平台表；不改热修开关）。
function ____exports.glViewPostFxMode() -- 64
	return GL_VIEW_POST_FX_MODE -- 65
end -- 64
--- 按引擎平台决定原生后处理策略（独立可测；GL 系后端共用 GL_VIEW_POST_FX_MODE）。
function ____exports.viewPostFxModeForPlatform(platform) -- 69
	if platform == "Windows" or platform == "macOS" or platform == "iOS" then -- 70
		return "builtin" -- 71
	end -- 71
	return GL_VIEW_POST_FX_MODE -- 73
end -- 69
--- 当前运行平台的原生后处理策略；任何读取异常都退回 off，绝不冒险挂载会翻转画面的着色器。
function ____exports.resolveViewPostFxMode() -- 77
	do -- 77
		local function ____catch() -- 77
			return true, "off" -- 81
		end -- 81
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 81
			return true, ____exports.viewPostFxModeForPlatform(App.platform) -- 79
		end) -- 79
		if not ____try then -- 79
			____hasReturned, ____returnValue = ____catch() -- 79
		end -- 79
		if ____hasReturned then -- 79
			return ____returnValue -- 78
		end -- 78
	end -- 78
end -- 77
local RAIN_POOL_SIZE = 48 -- 85
local function clamp01(v) -- 87
	if v <= 0 then -- 88
		return 0 -- 88
	end -- 88
	if v >= 1 then -- 89
		return 1 -- 89
	end -- 89
	return v -- 90
end -- 87
local function smoothstep(e0, e1, x) -- 93
	local t = clamp01((x - e0) / math.max(0.0001, e1 - e0)) -- 94
	return t * t * (3 - 2 * t) -- 95
end -- 93
local function lerp(a, b, t) -- 98
	return a + (b - a) * t -- 99
end -- 98
local function hash01(seed) -- 102
	local x = math.sin(seed * 127.1 + 311.7) * 43758.5453 -- 103
	return x - math.floor(x) -- 104
end -- 102
____exports.AtmosphereGradeSystem = __TS__Class() -- 107
local AtmosphereGradeSystem = ____exports.AtmosphereGradeSystem -- 107
AtmosphereGradeSystem.name = "AtmosphereGradeSystem" -- 107
function AtmosphereGradeSystem.prototype.____constructor(self) -- 124
	self.shaderInitTried = false -- 109
	self.shaderSupported = false -- 110
	self.postEffectMounted = false -- 111
	self.postFxMode = "off" -- 112
	self.time = 0 -- 114
	self.currentSat = 1 -- 115
	self.targetSat = 1 -- 116
	self.lastVignette = 0 -- 117
	self.lastWashAlpha = 0 -- 118
	self.lastRainIntensity = 0 -- 119
	self.modeTag = "neutral" -- 120
	self.rainPool = {} -- 122
	local i = 0 -- 125
	do -- 125
		i = 0 -- 126
		while i < RAIN_POOL_SIZE do -- 126
			local ____self_rainPool_0 = self.rainPool -- 127
			____self_rainPool_0[#____self_rainPool_0 + 1] = { -- 127
				fx = hash01(i * 19.3 + 1.1), -- 128
				fy = hash01(i * 37.7 + 4.3), -- 129
				speed = 0.72 + hash01(i * 11.9) * 0.55, -- 130
				len = 16 + hash01(i * 23.1) * 18, -- 131
				alpha = 0.35 + hash01(i * 29.7) * 0.5 -- 132
			} -- 132
			i = i + 1 -- 126
		end -- 126
	end -- 126
end -- 124
function AtmosphereGradeSystem.prototype.reset(self) -- 137
	self.currentSat = 1 -- 138
	self.targetSat = 1 -- 139
	self.lastVignette = 0 -- 140
	self.lastWashAlpha = 0 -- 141
	self.lastRainIntensity = 0 -- 142
	self.modeTag = "neutral" -- 143
	self:clearPostEffect() -- 144
end -- 137
function AtmosphereGradeSystem.prototype.clearPostEffect(self) -- 147
	if self.postEffectMounted then -- 148
		do -- 148
			pcall(function() -- 148
				View.postEffect = nil -- 150
			end) -- 150
		end -- 150
		self.postEffectMounted = false -- 154
	end -- 154
end -- 147
function AtmosphereGradeSystem.prototype.ensureShader(self) -- 158
	if self.shaderInitTried then -- 159
		return self.shaderSupported -- 160
	end -- 160
	self.shaderInitTried = true -- 162
	self.postFxMode = ____exports.resolveViewPostFxMode() -- 163
	if self.postFxMode == "off" then -- 164
		self.satEffect = nil -- 166
		self.shaderSupported = false -- 167
		return false -- 168
	end -- 168
	do -- 168
		local function ____catch() -- 168
			self.satEffect = nil -- 182
			self.shaderSupported = false -- 183
		end -- 183
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 183
			local eff = SpriteEffect("builtin:vs_sprite", "builtin:fs_spritesaturation") -- 171
			if eff ~= nil then -- 172
				local pass = eff:get(1) -- 173
				if pass ~= nil then -- 174
					pass:set( -- 175
						"u_adjustment", -- 175
						1, -- 175
						0, -- 175
						0, -- 175
						0 -- 175
					) -- 175
					self.satEffect = eff -- 176
					self.shaderSupported = true -- 177
					return true, true -- 178
				end -- 178
			end -- 178
		end) -- 178
		if not ____try then -- 178
			____hasReturned, ____returnValue = ____catch() -- 178
		end -- 178
		if ____hasReturned then -- 178
			return ____returnValue -- 170
		end -- 170
	end -- 170
	return false -- 185
end -- 158
function AtmosphereGradeSystem.prototype.applyPostSaturation(self, sat, allowMount) -- 188
	local clamped = math.max( -- 189
		0.45, -- 189
		math.min(1.12, sat) -- 189
	) -- 189
	if not allowMount or math.abs(clamped - 1) < 0.012 then -- 190
		self:clearPostEffect() -- 191
		return -- 192
	end -- 192
	if not self:ensureShader() or self.satEffect == nil then -- 194
		self:clearPostEffect() -- 195
		return -- 196
	end -- 196
	do -- 196
		local function ____catch() -- 196
			self.shaderSupported = false -- 208
			self:clearPostEffect() -- 209
		end -- 209
		local ____try = pcall(function() -- 209
			local pass = self.satEffect:get(1) -- 199
			if pass ~= nil then -- 200
				pass:set( -- 201
					"u_adjustment", -- 201
					clamped, -- 201
					0, -- 201
					0, -- 201
					0 -- 201
				) -- 201
			end -- 201
			if not self.postEffectMounted then -- 203
				View.postEffect = self.satEffect -- 204
				self.postEffectMounted = true -- 205
			end -- 205
		end) -- 205
		if not ____try then -- 205
			____catch() -- 205
		end -- 205
	end -- 205
end -- 188
function AtmosphereGradeSystem.prototype.computeTargetSaturation(self, p, view, use3D, cue) -- 213
	local key = p.room.key -- 214
	if view.visualMode == "museum" or key == "museum" then -- 215
		self.modeTag = "neutral" -- 216
		return 1 -- 217
	end -- 217
	local isGateRoom = key == "gate" or key == "city_night" and (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0 -- 221
	if isGateRoom and not use3D then -- 222
		local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 223
		if p.phase == "gate-farewell" and (view.storyRoute == "child" or gateWounded) then -- 224
			self.modeTag = "gate-2d-farewell" -- 225
			return 0.78 -- 226
		end -- 226
		if (p.phase == "gate-hold" or p.phase == "gate-send") and gateWounded then -- 228
			self.modeTag = "gate-2d-wounded" -- 229
			return p.phase == "gate-send" and 0.8 or 0.85 -- 230
		end -- 230
		self.modeTag = "neutral" -- 232
		return 1 -- 233
	end -- 233
	if not use3D then -- 236
		self.modeTag = "neutral" -- 237
		return 1 -- 238
	end -- 238
	if isGateRoom then -- 242
		local m = clamp01(cue and cue.gate.effectiveMorph or 0) -- 243
		local silent = (cue and cue.gate.behindGateSilent) == true -- 244
		local reunion = clamp01(cue and cue.gate.reunionPixelReturn or 0) -- 245
		if reunion > 0.05 then -- 246
			self.modeTag = "gate-3d-reunion" -- 247
			return lerp(0.76, 1, reunion) -- 248
		end -- 248
		self.modeTag = silent and "gate-3d-silent" or "gate-3d-count" -- 250
		return lerp(0.86, silent and 0.62 or 0.7, m) -- 251
	end -- 251
	if key == "outside" then -- 253
		local memW = math.sin(clamp01(cue and cue.outside.clothMemoryT or 0) * math.pi) -- 254
		self.modeTag = memW > 0.08 and "outside-3d-memory" or "outside-3d-cold" -- 255
		return lerp(0.66, 0.94, memW) -- 256
	end -- 256
	if key == "village" then -- 258
		local underTable = p.player.crouch and p.player.x >= p.ox + 286 and p.player.x <= p.ox + 432 -- 259
		self.modeTag = underTable and "village-3d-undertable" or "village-3d-cold" -- 260
		return underTable and 0.52 or 0.58 -- 261
	end -- 261
	if key == "forest" then -- 263
		local creekDawn = smoothstep(p.ox + 1140, p.ox + 1450, p.player.x) -- 264
		self.modeTag = creekDawn > 0.15 and "forest-3d-dawn" or "forest-3d-cold" -- 265
		return lerp(0.62, 0.86, creekDawn) -- 266
	end -- 266
	if key == "tower" then -- 268
		local indoors = p.towerDoorOpen or p.phase == "tower-desk" or p.phase == "tower-given" or p.phase == "tower-end" -- 269
		local warmT = indoors and smoothstep(p.ox + 455, p.ox + 560, p.player.x) or 0 -- 270
		local endWarm = (p.phase == "tower-given" or p.phase == "tower-end") and 1 or warmT -- 271
		self.modeTag = endWarm > 0.35 and "tower-3d-warm" or "tower-3d-porch" -- 272
		return lerp(0.8, 1, endWarm) -- 273
	end -- 273
	self.modeTag = "neutral" -- 276
	return 1 -- 277
end -- 213
function AtmosphereGradeSystem.prototype.update(self, dt, p, view, use3D, cue) -- 280
	if p.paused then -- 281
		self:clearPostEffect() -- 282
		return -- 283
	end -- 283
	local safeDt = math.min( -- 285
		0.05, -- 285
		math.max(0, dt) -- 285
	) -- 285
	self.time = self.time + safeDt -- 286
	self.targetSat = self:computeTargetSaturation(p, view, use3D, cue) -- 288
	local rate = math.min(1, safeDt * 3.8) -- 289
	self.currentSat = self.currentSat + (self.targetSat - self.currentSat) * (safeDt > 0 and rate or 1) -- 290
	self:applyPostSaturation(self.currentSat, true) -- 291
	if use3D and (p.room.key == "outside" or p.room.key == "gate" or p.room.key == "city_night") then -- 294
		local i = 0 -- 295
		do -- 295
			i = 0 -- 296
			while i < #self.rainPool do -- 296
				local r = self.rainPool[i + 1] -- 297
				r.fy = r.fy - r.speed * safeDt * 1.15 -- 298
				r.fx = r.fx - r.speed * safeDt * 0.24 -- 299
				if r.fy < -0.05 then -- 300
					r.fy = r.fy + 1.1 -- 301
					r.fx = (r.fx + 1.37) % 1 -- 302
				end -- 302
				if r.fx < -0.05 then -- 304
					r.fx = r.fx + 1.1 -- 305
				end -- 305
				i = i + 1 -- 296
			end -- 296
		end -- 296
	end -- 296
end -- 280
function AtmosphereGradeSystem.prototype.drawOverlay(self, overlayDraw, glowDraw, p, view, w, h, use3D, cue) -- 312
	self.lastVignette = 0 -- 322
	self.lastWashAlpha = 0 -- 323
	self.lastRainIntensity = 0 -- 324
	if w <= 0 or h <= 0 then -- 325
		return -- 326
	end -- 326
	local key = p.room.key -- 328
	local fxScale = math.max( -- 329
		0.5, -- 329
		math.min( -- 329
			2.2, -- 329
			math.min(w / 1280, h / 720) -- 329
		) -- 329
	) -- 329
	if not use3D and (key == "gate" or key == "city_night") and (p.phase == "gate-hold" or p.phase == "gate-send") then -- 332
		local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 333
		if not gateWounded then -- 334
			return -- 335
		end -- 335
		local sendBoost = p.phase == "gate-send" and 1.18 or 1 -- 337
		local firePulse = 0.76 + 0.24 * math.sin(self.time * 11.5 + math.sin(self.time * 4.3)) -- 338
		local breath = 0.84 + 0.16 * math.sin(self.time * 2.6) -- 339
		fillRadialGlow( -- 342
			glowDraw, -- 343
			w * 0.08, -- 344
			h * 0.52, -- 345
			w * 0.44, -- 346
			h * 0.62, -- 347
			Color( -- 348
				218, -- 348
				76, -- 348
				38, -- 348
				math.floor(78 * firePulse * sendBoost + 0.5) -- 348
			), -- 348
			Color(148, 32, 22, 0), -- 349
			16 -- 350
		) -- 350
		if p.phase == "gate-send" then -- 353
			local ei = 0 -- 354
			do -- 354
				ei = 0 -- 355
				while ei < 14 do -- 355
					local ph = (self.time * (0.34 + ei % 4 * 0.11) + ei * 0.19) % 1 -- 356
					local ex = w * (0.03 + ei * 0.033 % 0.4) + math.sin(self.time * 2.8 + ei) * 16 * fxScale -- 357
					local ey = h * (0.08 + ph * 0.78) -- 358
					local ea = math.floor(145 * math.sin(ph * math.pi) + 0.5) -- 359
					glowDraw:drawDot( -- 360
						Vec2(ex, ey), -- 360
						(1.4 + ei % 3 * 0.6) * fxScale, -- 360
						Color(246, 142, 66, ea) -- 360
					) -- 360
					ei = ei + 1 -- 355
				end -- 355
			end -- 355
		end -- 355
		local coldReveal = p.phase == "gate-send" and 1 or smoothstep(1600, 2500, p.gateTick) -- 365
		if coldReveal > 0.02 then -- 366
			fillRadialGlow( -- 367
				glowDraw, -- 368
				w * 0.9, -- 369
				h * 0.36, -- 370
				w * 0.34, -- 371
				h * 0.56, -- 372
				Color( -- 373
					142, -- 373
					188, -- 373
					226, -- 373
					math.floor(66 * coldReveal + 0.5) -- 373
				), -- 373
				Color(42, 74, 114, 0), -- 374
				16 -- 375
			) -- 375
		end -- 375
		local vig = math.floor(92 * breath * sendBoost + 0.5) -- 380
		self.lastVignette = clamp01(vig / 160) -- 381
		self.lastWashAlpha = 0.07 -- 382
		overlayDraw:drawRect( -- 383
			Rect(0, 0, w, h), -- 383
			Color(20, 14, 18, 18) -- 383
		) -- 383
		self:drawVignette( -- 384
			overlayDraw, -- 384
			w, -- 384
			h, -- 384
			34, -- 384
			12, -- 384
			16, -- 384
			vig, -- 384
			0.17, -- 384
			0.16 -- 384
		) -- 384
		return -- 385
	end -- 385
	if not use3D then -- 388
		return -- 389
	end -- 389
	local washR = 14 -- 393
	local washG = 22 -- 394
	local washB = 36 -- 395
	local washA = 0 -- 396
	local vigR = 7 -- 397
	local vigG = 11 -- 398
	local vigB = 20 -- 399
	local vigA = 95 -- 400
	local vigSpanX = 0.18 -- 401
	local vigSpanY = 0.16 -- 402
	local rainAlpha = 0 -- 403
	if key == "gate" or key == "city_night" then -- 405
		local m = clamp01(cue and cue.gate.effectiveMorph or 0) -- 406
		local silent = (cue and cue.gate.behindGateSilent) == true -- 407
		local imp = clamp01(cue and cue.gate.behindGateImpulse or 0) -- 408
		local reunion = clamp01(cue and cue.gate.reunionPixelReturn or 0) -- 409
		washR = 14 -- 411
		washG = 22 -- 412
		washB = 38 -- 413
		washA = math.floor(lerp(10, silent and 34 or 24, m) * (1 - reunion) + 0.5) -- 414
		vigA = math.floor(lerp(82, silent and 148 or 126, m) * (1 - reunion * 0.6) + 0.5) -- 415
		rainAlpha = smoothstep(0.45, 0.98, m) * 0.52 * (1 - reunion) -- 416
		if imp > 0.04 and reunion < 0.1 then -- 419
			fillRadialGlow( -- 420
				glowDraw, -- 421
				w * 0.16, -- 422
				h * 0.48, -- 423
				w * 0.36, -- 424
				h * 0.54, -- 425
				Color( -- 426
					218, -- 426
					86, -- 426
					44, -- 426
					math.floor(92 * imp + 0.5) -- 426
				), -- 426
				Color(124, 34, 24, 0), -- 427
				14 -- 428
			) -- 428
		end -- 428
	elseif key == "outside" then -- 431
		local memW = math.sin(clamp01(cue and cue.outside.clothMemoryT or 0) * math.pi) -- 432
		washR = math.floor(lerp(14, 168, memW) + 0.5) -- 433
		washG = math.floor(lerp(24, 118, memW) + 0.5) -- 434
		washB = math.floor(lerp(42, 62, memW) + 0.5) -- 435
		washA = math.floor(lerp(28, 32, memW) + 0.5) -- 436
		vigR = math.floor(lerp(8, 28, memW) + 0.5) -- 437
		vigG = math.floor(lerp(13, 20, memW) + 0.5) -- 438
		vigB = math.floor(lerp(24, 14, memW) + 0.5) -- 439
		vigA = math.floor(lerp(134, 96, memW) + 0.5) -- 440
		rainAlpha = (1 - memW * 0.72) * 0.85 -- 441
		if memW > 0.04 then -- 443
			fillRadialGlow( -- 445
				glowDraw, -- 446
				w * 0.5, -- 447
				h * 0.52, -- 448
				w * 0.55, -- 449
				h * 0.52, -- 450
				Color( -- 451
					246, -- 451
					194, -- 451
					118, -- 451
					math.floor(52 * memW + 0.5) -- 451
				), -- 451
				Color(212, 144, 68, 0), -- 452
				16 -- 453
			) -- 453
		end -- 453
	elseif key == "village" then -- 456
		local underTable = p.player.crouch and p.player.x >= p.ox + 286 and p.player.x <= p.ox + 432 -- 457
		local scavDist = math.abs(p.scavX - p.player.x) -- 458
		local scavNear = p.room.scavenger ~= nil and clamp01(1 - scavDist / 260) * ((p.scavState == "chase" or p.scavState == "turn") and 1 or 0.65) or 0 -- 459
		local pulse = underTable and scavNear > 0.1 and (0.5 + 0.5 * math.sin(self.time * (5.2 + scavNear * 3.8))) * scavNear or 0 -- 462
		washR = 10 -- 466
		washG = 18 -- 467
		washB = 30 -- 468
		washA = math.floor(30 + (underTable and 12 or 0) + 0.5) -- 469
		vigR = math.floor(6 + pulse * 20 + 0.5) -- 470
		vigG = 10 -- 471
		vigB = math.floor(18 - pulse * 4 + 0.5) -- 472
		vigA = math.floor(142 + (underTable and 34 or 0) + pulse * 26 + 0.5) -- 473
		vigSpanX = 0.2 + (underTable and 0.06 or 0) + pulse * 0.03 -- 474
		vigSpanY = 0.18 + (underTable and 0.06 or 0) + pulse * 0.025 -- 475
	elseif key == "forest" then -- 476
		local creekDawn = smoothstep(p.ox + 1140, p.ox + 1450, p.player.x) -- 477
		washR = math.floor(lerp(10, 42, creekDawn) + 0.5) -- 478
		washG = math.floor(lerp(24, 34, creekDawn) + 0.5) -- 479
		washB = math.floor(lerp(28, 48, creekDawn) + 0.5) -- 480
		washA = math.floor(lerp(26, 14, creekDawn) + 0.5) -- 481
		vigR = math.floor(lerp(7, 14, creekDawn) + 0.5) -- 482
		vigG = math.floor(lerp(14, 15, creekDawn) + 0.5) -- 483
		vigB = math.floor(lerp(18, 22, creekDawn) + 0.5) -- 484
		vigA = math.floor(lerp(140, 102, creekDawn) + 0.5) -- 485
		local shaftVis = 1 - creekDawn * 0.85 -- 488
		if shaftVis > 0.04 then -- 489
			local sway = math.sin(self.time * 0.45) * 18 * fxScale -- 490
			local aTop = math.floor(24 * shaftVis + 0.5) -- 491
			local cTop = Color(148, 192, 214, aTop) -- 492
			local cBot = Color(120, 168, 194, 0) -- 493
			fillGradQuad( -- 494
				glowDraw, -- 494
				w * 0.24 + sway, -- 495
				h, -- 495
				cTop, -- 495
				w * 0.34 + sway, -- 496
				h, -- 496
				cTop, -- 496
				w * 0.2 + sway, -- 497
				h * 0.12, -- 497
				cBot, -- 497
				w * 0.06 + sway, -- 498
				h * 0.12, -- 498
				cBot -- 498
			) -- 498
			fillGradQuad( -- 499
				glowDraw, -- 499
				w * 0.66 - sway * 0.7, -- 500
				h, -- 500
				cTop, -- 500
				w * 0.75 - sway * 0.7, -- 501
				h, -- 501
				cTop, -- 501
				w * 0.6 - sway * 0.7, -- 502
				h * 0.14, -- 502
				cBot, -- 502
				w * 0.47 - sway * 0.7, -- 503
				h * 0.14, -- 503
				cBot -- 503
			) -- 503
		end -- 503
		if creekDawn > 0.04 then -- 507
			fillRadialGlow( -- 508
				glowDraw, -- 509
				w * 0.76, -- 510
				h * 0.72, -- 511
				w * 0.48, -- 512
				h * 0.34, -- 513
				Color( -- 514
					238, -- 514
					198, -- 514
					146, -- 514
					math.floor(54 * creekDawn + 0.5) -- 514
				), -- 514
				Color(148, 162, 198, 0), -- 515
				16 -- 516
			) -- 516
		end -- 516
	elseif key == "tower" then -- 519
		local indoors = p.towerDoorOpen or p.phase == "tower-desk" or p.phase == "tower-given" or p.phase == "tower-end" -- 520
		local warmT = indoors and ((p.phase == "tower-given" or p.phase == "tower-end") and 1 or smoothstep(p.ox + 455, p.ox + 560, p.player.x)) or 0 -- 521
		washR = math.floor(lerp(16, 196, warmT) + 0.5) -- 524
		washG = math.floor(lerp(24, 144, warmT) + 0.5) -- 525
		washB = math.floor(lerp(38, 76, warmT) + 0.5) -- 526
		washA = math.floor(lerp(18, 16, warmT) + 0.5) -- 527
		vigR = math.floor(lerp(8, 22, warmT) + 0.5) -- 528
		vigG = math.floor(lerp(12, 14, warmT) + 0.5) -- 529
		vigB = math.floor(lerp(22, 10, warmT) + 0.5) -- 530
		vigA = math.floor(lerp(116, 86, warmT) + 0.5) -- 531
		if warmT > 0.1 then -- 533
			local flick = 0.93 + 0.07 * math.sin(self.time * 3.2) -- 534
			fillRadialGlow( -- 535
				glowDraw, -- 536
				w * 0.68, -- 537
				h * 0.56, -- 538
				w * 0.48, -- 539
				h * 0.46, -- 540
				Color( -- 541
					248, -- 541
					196, -- 541
					114, -- 541
					math.floor(36 * warmT * flick + 0.5) -- 541
				), -- 541
				Color(218, 142, 64, 0), -- 542
				16 -- 543
			) -- 543
		end -- 543
	end -- 543
	if washA > 1 then -- 549
		overlayDraw:drawRect( -- 550
			Rect(0, 0, w, h), -- 550
			Color(washR, washG, washB, washA) -- 550
		) -- 550
	end -- 550
	if rainAlpha > 0.04 then -- 554
		local ri = 0 -- 555
		do -- 555
			ri = 0 -- 556
			while ri < #self.rainPool do -- 556
				local drop = self.rainPool[ri + 1] -- 557
				local rx = drop.fx * w -- 558
				local ry = drop.fy * h -- 559
				local rLen = drop.len * fxScale -- 560
				local ra = math.floor(68 * drop.alpha * rainAlpha + 0.5) -- 561
				glowDraw:drawSegment( -- 562
					Vec2(rx, ry), -- 563
					Vec2(rx + rLen * 0.22, ry + rLen), -- 564
					0.85 * fxScale, -- 565
					Color(168, 194, 222, ra) -- 566
				) -- 566
				ri = ri + 1 -- 556
			end -- 556
		end -- 556
	end -- 556
	if vigA > 2 then -- 572
		self:drawVignette( -- 573
			overlayDraw, -- 573
			w, -- 573
			h, -- 573
			vigR, -- 573
			vigG, -- 573
			vigB, -- 573
			vigA, -- 573
			vigSpanX, -- 573
			vigSpanY -- 573
		) -- 573
	end -- 573
	self.lastVignette = clamp01(vigA / 200) -- 576
	self.lastWashAlpha = clamp01(washA / 255) -- 577
	self.lastRainIntensity = clamp01(rainAlpha) -- 578
end -- 312
function AtmosphereGradeSystem.prototype.drawVignette(self, draw, w, h, r, g, b, alpha, spanXFrac, spanYFrac) -- 581
	local edgeX = w * spanXFrac -- 592
	local edgeY = h * spanYFrac -- 593
	local cEdge = Color( -- 594
		r, -- 594
		g, -- 594
		b, -- 594
		math.min(220, alpha) -- 594
	) -- 594
	local cZero = Color(r, g, b, 0) -- 595
	fillHGradRect( -- 596
		draw, -- 596
		0, -- 596
		0, -- 596
		edgeX, -- 596
		h, -- 596
		cEdge, -- 596
		cZero -- 596
	) -- 596
	fillHGradRect( -- 597
		draw, -- 597
		w - edgeX, -- 597
		0, -- 597
		edgeX, -- 597
		h, -- 597
		cZero, -- 597
		cEdge -- 597
	) -- 597
	fillVGradRect( -- 598
		draw, -- 598
		0, -- 598
		0, -- 598
		w, -- 598
		edgeY, -- 598
		cEdge, -- 598
		cZero -- 598
	) -- 598
	fillVGradRect( -- 599
		draw, -- 599
		0, -- 599
		h - edgeY, -- 599
		w, -- 599
		edgeY, -- 599
		cZero, -- 599
		cEdge -- 599
	) -- 599
end -- 581
function AtmosphereGradeSystem.prototype.getDebugState(self) -- 602
	return { -- 603
		saturation = self.currentSat, -- 604
		targetSaturation = self.targetSat, -- 605
		postEffectActive = self.postEffectMounted, -- 606
		shaderSupported = self.shaderSupported, -- 607
		postEffectMode = self.postFxMode, -- 608
		vignetteStrength = self.lastVignette, -- 609
		washAlpha = self.lastWashAlpha, -- 610
		rainIntensity = self.lastRainIntensity, -- 611
		modeTag = self.modeTag -- 612
	} -- 612
end -- 602
return ____exports -- 602
