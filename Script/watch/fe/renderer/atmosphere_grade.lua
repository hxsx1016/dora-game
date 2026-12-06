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
--- 全平台当前原生后处理策略：在 Dora 1.10.2 引擎视图排序与 GL 抓帧翻转修复前统一关闭。
local VIEW_POST_FX_MODE = "off" -- 65
--- GL 系后端当前原生后处理策略（兼容既有验收脚本接口）。
function ____exports.glViewPostFxMode() -- 68
	return VIEW_POST_FX_MODE -- 69
end -- 68
--- 按引擎平台决定原生后处理策略（全平台统一返回 `off`，杜绝 3D/Surface3D 盖死 Director.ui）。
function ____exports.viewPostFxModeForPlatform(_platform) -- 73
	return VIEW_POST_FX_MODE -- 74
end -- 73
--- 当前运行平台的原生后处理策略；任何读取异常都退回 off，绝不冒险挂载会翻转画面的着色器。
function ____exports.resolveViewPostFxMode() -- 78
	do -- 78
		local function ____catch() -- 78
			return true, "off" -- 82
		end -- 82
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 82
			return true, ____exports.viewPostFxModeForPlatform(App.platform) -- 80
		end) -- 80
		if not ____try then -- 80
			____hasReturned, ____returnValue = ____catch() -- 80
		end -- 80
		if ____hasReturned then -- 80
			return ____returnValue -- 79
		end -- 79
	end -- 79
end -- 78
local RAIN_POOL_SIZE = 48 -- 86
local function clamp01(v) -- 88
	if v <= 0 then -- 88
		return 0 -- 89
	end -- 89
	if v >= 1 then -- 89
		return 1 -- 90
	end -- 90
	return v -- 91
end -- 88
local function smoothstep(e0, e1, x) -- 94
	local t = clamp01((x - e0) / math.max(0.0001, e1 - e0)) -- 95
	return t * t * (3 - 2 * t) -- 96
end -- 94
local function lerp(a, b, t) -- 99
	return a + (b - a) * t -- 100
end -- 99
local function hash01(seed) -- 103
	local x = math.sin(seed * 127.1 + 311.7) * 43758.5453 -- 104
	return x - math.floor(x) -- 105
end -- 103
____exports.AtmosphereGradeSystem = __TS__Class() -- 108
local AtmosphereGradeSystem = ____exports.AtmosphereGradeSystem -- 108
AtmosphereGradeSystem.name = "AtmosphereGradeSystem" -- 108
function AtmosphereGradeSystem.prototype.____constructor(self) -- 125
	self.shaderInitTried = false -- 110
	self.shaderSupported = false -- 111
	self.postEffectMounted = false -- 112
	self.postFxMode = "off" -- 113
	self.time = 0 -- 115
	self.currentSat = 1 -- 116
	self.targetSat = 1 -- 117
	self.lastVignette = 0 -- 118
	self.lastWashAlpha = 0 -- 119
	self.lastRainIntensity = 0 -- 120
	self.modeTag = "neutral" -- 121
	self.rainPool = {} -- 123
	local i = 0 -- 126
	do -- 126
		i = 0 -- 127
		while i < RAIN_POOL_SIZE do -- 127
			local ____self_rainPool_0 = self.rainPool -- 127
			____self_rainPool_0[#____self_rainPool_0 + 1] = { -- 128
				fx = hash01(i * 19.3 + 1.1), -- 129
				fy = hash01(i * 37.7 + 4.3), -- 130
				speed = 0.72 + hash01(i * 11.9) * 0.55, -- 131
				len = 16 + hash01(i * 23.1) * 18, -- 132
				alpha = 0.35 + hash01(i * 29.7) * 0.5 -- 133
			} -- 133
			i = i + 1 -- 127
		end -- 127
	end -- 127
end -- 125
function AtmosphereGradeSystem.prototype.reset(self) -- 138
	self.currentSat = 1 -- 139
	self.targetSat = 1 -- 140
	self.lastVignette = 0 -- 141
	self.lastWashAlpha = 0 -- 142
	self.lastRainIntensity = 0 -- 143
	self.modeTag = "neutral" -- 144
	self:clearPostEffect() -- 145
end -- 138
function AtmosphereGradeSystem.prototype.clearPostEffect(self) -- 148
	if self.postEffectMounted then -- 148
		do -- 148
			pcall(function() -- 148
				View.postEffect = nil -- 151
			end) -- 151
		end -- 151
		self.postEffectMounted = false -- 155
	end -- 155
end -- 148
function AtmosphereGradeSystem.prototype.ensureShader(self) -- 159
	if self.shaderInitTried then -- 159
		return self.shaderSupported -- 161
	end -- 161
	self.shaderInitTried = true -- 163
	self.postFxMode = ____exports.resolveViewPostFxMode() -- 164
	if self.postFxMode == "off" then -- 164
		self.satEffect = nil -- 167
		self.shaderSupported = false -- 168
		return false -- 169
	end -- 169
	do -- 169
		local function ____catch() -- 169
			self.satEffect = nil -- 183
			self.shaderSupported = false -- 184
		end -- 184
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 184
			local eff = SpriteEffect("builtin:vs_sprite", "builtin:fs_spritesaturation") -- 172
			if eff ~= nil then -- 172
				local pass = eff:get(1) -- 174
				if pass ~= nil then -- 174
					pass:set( -- 176
						"u_adjustment", -- 176
						1, -- 176
						0, -- 176
						0, -- 176
						0 -- 176
					) -- 176
					self.satEffect = eff -- 177
					self.shaderSupported = true -- 178
					return true, true -- 179
				end -- 179
			end -- 179
		end) -- 179
		if not ____try then -- 179
			____hasReturned, ____returnValue = ____catch() -- 179
		end -- 179
		if ____hasReturned then -- 179
			return ____returnValue -- 171
		end -- 171
	end -- 171
	return false -- 186
end -- 159
function AtmosphereGradeSystem.prototype.applyPostSaturation(self, sat, allowMount) -- 189
	local clamped = math.max( -- 190
		0.45, -- 190
		math.min(1.12, sat) -- 190
	) -- 190
	if not allowMount or math.abs(clamped - 1) < 0.012 then -- 190
		self:clearPostEffect() -- 192
		return -- 193
	end -- 193
	if not self:ensureShader() or self.satEffect == nil then -- 193
		self:clearPostEffect() -- 196
		return -- 197
	end -- 197
	do -- 197
		local function ____catch() -- 197
			self.shaderSupported = false -- 209
			self:clearPostEffect() -- 210
		end -- 210
		local ____try = pcall(function() -- 210
			local pass = self.satEffect:get(1) -- 200
			if pass ~= nil then -- 200
				pass:set( -- 202
					"u_adjustment", -- 202
					clamped, -- 202
					0, -- 202
					0, -- 202
					0 -- 202
				) -- 202
			end -- 202
			if not self.postEffectMounted then -- 202
				View.postEffect = self.satEffect -- 205
				self.postEffectMounted = true -- 206
			end -- 206
		end) -- 206
		if not ____try then -- 206
			____catch() -- 206
		end -- 206
	end -- 206
end -- 189
function AtmosphereGradeSystem.prototype.computeTargetSaturation(self, p, view, use3D, cue) -- 214
	local key = p.room.key -- 215
	if view.visualMode == "museum" or key == "museum" then -- 215
		self.modeTag = "neutral" -- 217
		return 1 -- 218
	end -- 218
	local isGateRoom = key == "gate" or key == "city_night" and (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0 -- 222
	if isGateRoom and not use3D then -- 222
		local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 224
		if p.phase == "gate-farewell" and (view.storyRoute == "child" or gateWounded) then -- 224
			self.modeTag = "gate-2d-farewell" -- 226
			return 0.78 -- 227
		end -- 227
		if (p.phase == "gate-hold" or p.phase == "gate-send") and gateWounded then -- 227
			self.modeTag = "gate-2d-wounded" -- 230
			return p.phase == "gate-send" and 0.8 or 0.85 -- 231
		end -- 231
		self.modeTag = "neutral" -- 233
		return 1 -- 234
	end -- 234
	if not use3D then -- 234
		self.modeTag = "neutral" -- 238
		return 1 -- 239
	end -- 239
	if isGateRoom then -- 239
		local m = clamp01(cue and cue.gate.effectiveMorph or 0) -- 244
		local silent = (cue and cue.gate.behindGateSilent) == true -- 245
		local reunion = clamp01(cue and cue.gate.reunionPixelReturn or 0) -- 246
		if reunion > 0.05 then -- 246
			self.modeTag = "gate-3d-reunion" -- 248
			return lerp(0.76, 1, reunion) -- 249
		end -- 249
		self.modeTag = silent and "gate-3d-silent" or "gate-3d-count" -- 251
		return lerp(0.86, silent and 0.62 or 0.7, m) -- 252
	end -- 252
	if key == "outside" then -- 252
		local memW = math.sin(clamp01(cue and cue.outside.clothMemoryT or 0) * math.pi) -- 255
		self.modeTag = memW > 0.08 and "outside-3d-memory" or "outside-3d-cold" -- 256
		return lerp(0.66, 0.94, memW) -- 257
	end -- 257
	if key == "village" then -- 257
		local underTable = p.player.crouch and p.player.x >= p.ox + 286 and p.player.x <= p.ox + 432 -- 260
		self.modeTag = underTable and "village-3d-undertable" or "village-3d-cold" -- 261
		return underTable and 0.52 or 0.58 -- 262
	end -- 262
	if key == "forest" then -- 262
		local creekDawn = smoothstep(p.ox + 1140, p.ox + 1450, p.player.x) -- 265
		self.modeTag = creekDawn > 0.15 and "forest-3d-dawn" or "forest-3d-cold" -- 266
		return lerp(0.62, 0.86, creekDawn) -- 267
	end -- 267
	if key == "tower" then -- 267
		local indoors = p.towerDoorOpen or p.phase == "tower-desk" or p.phase == "tower-given" or p.phase == "tower-end" -- 270
		local warmT = indoors and smoothstep(p.ox + 455, p.ox + 560, p.player.x) or 0 -- 271
		local endWarm = (p.phase == "tower-given" or p.phase == "tower-end") and 1 or warmT -- 272
		self.modeTag = endWarm > 0.35 and "tower-3d-warm" or "tower-3d-porch" -- 273
		return lerp(0.8, 1, endWarm) -- 274
	end -- 274
	self.modeTag = "neutral" -- 277
	return 1 -- 278
end -- 214
function AtmosphereGradeSystem.prototype.update(self, dt, p, view, use3D, cue) -- 281
	if p.paused then -- 281
		self:clearPostEffect() -- 283
		return -- 284
	end -- 284
	local safeDt = math.min( -- 286
		0.05, -- 286
		math.max(0, dt) -- 286
	) -- 286
	self.time = self.time + safeDt -- 287
	self.targetSat = self:computeTargetSaturation(p, view, use3D, cue) -- 289
	local rate = math.min(1, safeDt * 3.8) -- 290
	self.currentSat = self.currentSat + (self.targetSat - self.currentSat) * (safeDt > 0 and rate or 1) -- 291
	self:applyPostSaturation(self.currentSat, true) -- 292
	if use3D and (p.room.key == "outside" or p.room.key == "gate" or p.room.key == "city_night") then -- 292
		local i = 0 -- 296
		do -- 296
			i = 0 -- 297
			while i < #self.rainPool do -- 297
				local r = self.rainPool[i + 1] -- 298
				r.fy = r.fy - r.speed * safeDt * 1.15 -- 299
				r.fx = r.fx - r.speed * safeDt * 0.24 -- 300
				if r.fy < -0.05 then -- 300
					r.fy = r.fy + 1.1 -- 302
					r.fx = (r.fx + 1.37) % 1 -- 303
				end -- 303
				if r.fx < -0.05 then -- 303
					r.fx = r.fx + 1.1 -- 306
				end -- 306
				i = i + 1 -- 297
			end -- 297
		end -- 297
	end -- 297
end -- 281
function AtmosphereGradeSystem.prototype.drawOverlay(self, overlayDraw, glowDraw, p, view, w, h, use3D, cue) -- 313
	self.lastVignette = 0 -- 323
	self.lastWashAlpha = 0 -- 324
	self.lastRainIntensity = 0 -- 325
	if w <= 0 or h <= 0 then -- 325
		return -- 327
	end -- 327
	local key = p.room.key -- 329
	local fxScale = math.max( -- 330
		0.5, -- 330
		math.min( -- 330
			2.2, -- 330
			math.min(w / 1280, h / 720) -- 330
		) -- 330
	) -- 330
	if not use3D and (key == "gate" or key == "city_night") and (p.phase == "gate-hold" or p.phase == "gate-send") then -- 330
		local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 334
		if not gateWounded then -- 334
			return -- 336
		end -- 336
		local sendBoost = p.phase == "gate-send" and 1.18 or 1 -- 338
		local firePulse = 0.76 + 0.24 * math.sin(self.time * 11.5 + math.sin(self.time * 4.3)) -- 339
		local breath = 0.84 + 0.16 * math.sin(self.time * 2.6) -- 340
		fillRadialGlow( -- 343
			glowDraw, -- 344
			w * 0.08, -- 345
			h * 0.52, -- 346
			w * 0.44, -- 347
			h * 0.62, -- 348
			Color( -- 349
				218, -- 349
				76, -- 349
				38, -- 349
				math.floor(78 * firePulse * sendBoost + 0.5) -- 349
			), -- 349
			Color(148, 32, 22, 0), -- 350
			16 -- 351
		) -- 351
		if p.phase == "gate-send" then -- 351
			local ei = 0 -- 355
			do -- 355
				ei = 0 -- 356
				while ei < 14 do -- 356
					local ph = (self.time * (0.34 + ei % 4 * 0.11) + ei * 0.19) % 1 -- 357
					local ex = w * (0.03 + ei * 0.033 % 0.4) + math.sin(self.time * 2.8 + ei) * 16 * fxScale -- 358
					local ey = h * (0.08 + ph * 0.78) -- 359
					local ea = math.floor(145 * math.sin(ph * math.pi) + 0.5) -- 360
					glowDraw:drawDot( -- 361
						Vec2(ex, ey), -- 361
						(1.4 + ei % 3 * 0.6) * fxScale, -- 361
						Color(246, 142, 66, ea) -- 361
					) -- 361
					ei = ei + 1 -- 356
				end -- 356
			end -- 356
		end -- 356
		local coldReveal = p.phase == "gate-send" and 1 or smoothstep(1600, 2500, p.gateTick) -- 366
		if coldReveal > 0.02 then -- 366
			fillRadialGlow( -- 368
				glowDraw, -- 369
				w * 0.9, -- 370
				h * 0.36, -- 371
				w * 0.34, -- 372
				h * 0.56, -- 373
				Color( -- 374
					142, -- 374
					188, -- 374
					226, -- 374
					math.floor(66 * coldReveal + 0.5) -- 374
				), -- 374
				Color(42, 74, 114, 0), -- 375
				16 -- 376
			) -- 376
		end -- 376
		local vig = math.floor(92 * breath * sendBoost + 0.5) -- 381
		self.lastVignette = clamp01(vig / 160) -- 382
		self.lastWashAlpha = 0.07 -- 383
		overlayDraw:drawRect( -- 384
			Rect(0, 0, w, h), -- 384
			Color(20, 14, 18, 18) -- 384
		) -- 384
		self:drawVignette( -- 385
			overlayDraw, -- 385
			w, -- 385
			h, -- 385
			34, -- 385
			12, -- 385
			16, -- 385
			vig, -- 385
			0.17, -- 385
			0.16 -- 385
		) -- 385
		return -- 386
	end -- 386
	if not use3D then -- 386
		return -- 390
	end -- 390
	local washR = 14 -- 394
	local washG = 22 -- 395
	local washB = 36 -- 396
	local washA = 0 -- 397
	local vigR = 7 -- 398
	local vigG = 11 -- 399
	local vigB = 20 -- 400
	local vigA = 95 -- 401
	local vigSpanX = 0.18 -- 402
	local vigSpanY = 0.16 -- 403
	local rainAlpha = 0 -- 404
	if key == "gate" or key == "city_night" then -- 404
		local m = clamp01(cue and cue.gate.effectiveMorph or 0) -- 407
		local silent = (cue and cue.gate.behindGateSilent) == true -- 408
		local imp = clamp01(cue and cue.gate.behindGateImpulse or 0) -- 409
		local reunion = clamp01(cue and cue.gate.reunionPixelReturn or 0) -- 410
		washR = 14 -- 412
		washG = 22 -- 413
		washB = 38 -- 414
		washA = math.floor(lerp(10, silent and 34 or 24, m) * (1 - reunion) + 0.5) -- 415
		vigA = math.floor(lerp(82, silent and 148 or 126, m) * (1 - reunion * 0.6) + 0.5) -- 416
		rainAlpha = smoothstep(0.45, 0.98, m) * 0.52 * (1 - reunion) -- 417
		if imp > 0.04 and reunion < 0.1 then -- 417
			fillRadialGlow( -- 421
				glowDraw, -- 422
				w * 0.16, -- 423
				h * 0.48, -- 424
				w * 0.36, -- 425
				h * 0.54, -- 426
				Color( -- 427
					218, -- 427
					86, -- 427
					44, -- 427
					math.floor(92 * imp + 0.5) -- 427
				), -- 427
				Color(124, 34, 24, 0), -- 428
				14 -- 429
			) -- 429
		end -- 429
	elseif key == "outside" then -- 429
		local memW = math.sin(clamp01(cue and cue.outside.clothMemoryT or 0) * math.pi) -- 433
		washR = math.floor(lerp(14, 168, memW) + 0.5) -- 434
		washG = math.floor(lerp(24, 118, memW) + 0.5) -- 435
		washB = math.floor(lerp(42, 62, memW) + 0.5) -- 436
		washA = math.floor(lerp(28, 32, memW) + 0.5) -- 437
		vigR = math.floor(lerp(8, 28, memW) + 0.5) -- 438
		vigG = math.floor(lerp(13, 20, memW) + 0.5) -- 439
		vigB = math.floor(lerp(24, 14, memW) + 0.5) -- 440
		vigA = math.floor(lerp(134, 96, memW) + 0.5) -- 441
		rainAlpha = (1 - memW * 0.72) * 0.85 -- 442
		if memW > 0.04 then -- 442
			fillRadialGlow( -- 446
				glowDraw, -- 447
				w * 0.5, -- 448
				h * 0.52, -- 449
				w * 0.55, -- 450
				h * 0.52, -- 451
				Color( -- 452
					246, -- 452
					194, -- 452
					118, -- 452
					math.floor(52 * memW + 0.5) -- 452
				), -- 452
				Color(212, 144, 68, 0), -- 453
				16 -- 454
			) -- 454
		end -- 454
	elseif key == "village" then -- 454
		local underTable = p.player.crouch and p.player.x >= p.ox + 286 and p.player.x <= p.ox + 432 -- 458
		local scavDist = math.abs(p.scavX - p.player.x) -- 459
		local scavNear = p.room.scavenger ~= nil and clamp01(1 - scavDist / 260) * ((p.scavState == "chase" or p.scavState == "turn") and 1 or 0.65) or 0 -- 460
		local pulse = underTable and scavNear > 0.1 and (0.5 + 0.5 * math.sin(self.time * (5.2 + scavNear * 3.8))) * scavNear or 0 -- 463
		washR = 10 -- 467
		washG = 18 -- 468
		washB = 30 -- 469
		washA = math.floor(30 + (underTable and 12 or 0) + 0.5) -- 470
		vigR = math.floor(6 + pulse * 20 + 0.5) -- 471
		vigG = 10 -- 472
		vigB = math.floor(18 - pulse * 4 + 0.5) -- 473
		vigA = math.floor(142 + (underTable and 34 or 0) + pulse * 26 + 0.5) -- 474
		vigSpanX = 0.2 + (underTable and 0.06 or 0) + pulse * 0.03 -- 475
		vigSpanY = 0.18 + (underTable and 0.06 or 0) + pulse * 0.025 -- 476
	elseif key == "forest" then -- 476
		local creekDawn = smoothstep(p.ox + 1140, p.ox + 1450, p.player.x) -- 478
		washR = math.floor(lerp(10, 42, creekDawn) + 0.5) -- 479
		washG = math.floor(lerp(24, 34, creekDawn) + 0.5) -- 480
		washB = math.floor(lerp(28, 48, creekDawn) + 0.5) -- 481
		washA = math.floor(lerp(26, 14, creekDawn) + 0.5) -- 482
		vigR = math.floor(lerp(7, 14, creekDawn) + 0.5) -- 483
		vigG = math.floor(lerp(14, 15, creekDawn) + 0.5) -- 484
		vigB = math.floor(lerp(18, 22, creekDawn) + 0.5) -- 485
		vigA = math.floor(lerp(140, 102, creekDawn) + 0.5) -- 486
		local shaftVis = 1 - creekDawn * 0.85 -- 489
		if shaftVis > 0.04 then -- 489
			local sway = math.sin(self.time * 0.45) * 18 * fxScale -- 491
			local aTop = math.floor(24 * shaftVis + 0.5) -- 492
			local cTop = Color(148, 192, 214, aTop) -- 493
			local cBot = Color(120, 168, 194, 0) -- 494
			fillGradQuad( -- 495
				glowDraw, -- 495
				w * 0.24 + sway, -- 496
				h, -- 496
				cTop, -- 496
				w * 0.34 + sway, -- 497
				h, -- 497
				cTop, -- 497
				w * 0.2 + sway, -- 498
				h * 0.12, -- 498
				cBot, -- 498
				w * 0.06 + sway, -- 499
				h * 0.12, -- 499
				cBot -- 499
			) -- 499
			fillGradQuad( -- 500
				glowDraw, -- 500
				w * 0.66 - sway * 0.7, -- 501
				h, -- 501
				cTop, -- 501
				w * 0.75 - sway * 0.7, -- 502
				h, -- 502
				cTop, -- 502
				w * 0.6 - sway * 0.7, -- 503
				h * 0.14, -- 503
				cBot, -- 503
				w * 0.47 - sway * 0.7, -- 504
				h * 0.14, -- 504
				cBot -- 504
			) -- 504
		end -- 504
		if creekDawn > 0.04 then -- 504
			fillRadialGlow( -- 509
				glowDraw, -- 510
				w * 0.76, -- 511
				h * 0.72, -- 512
				w * 0.48, -- 513
				h * 0.34, -- 514
				Color( -- 515
					238, -- 515
					198, -- 515
					146, -- 515
					math.floor(54 * creekDawn + 0.5) -- 515
				), -- 515
				Color(148, 162, 198, 0), -- 516
				16 -- 517
			) -- 517
		end -- 517
	elseif key == "tower" then -- 517
		local indoors = p.towerDoorOpen or p.phase == "tower-desk" or p.phase == "tower-given" or p.phase == "tower-end" -- 521
		local warmT = indoors and ((p.phase == "tower-given" or p.phase == "tower-end") and 1 or smoothstep(p.ox + 455, p.ox + 560, p.player.x)) or 0 -- 522
		washR = math.floor(lerp(16, 196, warmT) + 0.5) -- 525
		washG = math.floor(lerp(24, 144, warmT) + 0.5) -- 526
		washB = math.floor(lerp(38, 76, warmT) + 0.5) -- 527
		washA = math.floor(lerp(18, 16, warmT) + 0.5) -- 528
		vigR = math.floor(lerp(8, 22, warmT) + 0.5) -- 529
		vigG = math.floor(lerp(12, 14, warmT) + 0.5) -- 530
		vigB = math.floor(lerp(22, 10, warmT) + 0.5) -- 531
		vigA = math.floor(lerp(116, 86, warmT) + 0.5) -- 532
		if warmT > 0.1 then -- 532
			local flick = 0.93 + 0.07 * math.sin(self.time * 3.2) -- 535
			fillRadialGlow( -- 536
				glowDraw, -- 537
				w * 0.68, -- 538
				h * 0.56, -- 539
				w * 0.48, -- 540
				h * 0.46, -- 541
				Color( -- 542
					248, -- 542
					196, -- 542
					114, -- 542
					math.floor(36 * warmT * flick + 0.5) -- 542
				), -- 542
				Color(218, 142, 64, 0), -- 543
				16 -- 544
			) -- 544
		end -- 544
	end -- 544
	if washA > 1 then -- 544
		overlayDraw:drawRect( -- 551
			Rect(0, 0, w, h), -- 551
			Color(washR, washG, washB, washA) -- 551
		) -- 551
	end -- 551
	if rainAlpha > 0.04 then -- 551
		local ri = 0 -- 556
		do -- 556
			ri = 0 -- 557
			while ri < #self.rainPool do -- 557
				local drop = self.rainPool[ri + 1] -- 558
				local rx = drop.fx * w -- 559
				local ry = drop.fy * h -- 560
				local rLen = drop.len * fxScale -- 561
				local ra = math.floor(68 * drop.alpha * rainAlpha + 0.5) -- 562
				glowDraw:drawSegment( -- 563
					Vec2(rx, ry), -- 564
					Vec2(rx + rLen * 0.22, ry + rLen), -- 565
					0.85 * fxScale, -- 566
					Color(168, 194, 222, ra) -- 567
				) -- 567
				ri = ri + 1 -- 557
			end -- 557
		end -- 557
	end -- 557
	if vigA > 2 then -- 557
		self:drawVignette( -- 574
			overlayDraw, -- 574
			w, -- 574
			h, -- 574
			vigR, -- 574
			vigG, -- 574
			vigB, -- 574
			vigA, -- 574
			vigSpanX, -- 574
			vigSpanY -- 574
		) -- 574
	end -- 574
	self.lastVignette = clamp01(vigA / 200) -- 577
	self.lastWashAlpha = clamp01(washA / 255) -- 578
	self.lastRainIntensity = clamp01(rainAlpha) -- 579
end -- 313
function AtmosphereGradeSystem.prototype.drawVignette(self, draw, w, h, r, g, b, alpha, spanXFrac, spanYFrac) -- 582
	local edgeX = w * spanXFrac -- 593
	local edgeY = h * spanYFrac -- 594
	local cEdge = Color( -- 595
		r, -- 595
		g, -- 595
		b, -- 595
		math.min(220, alpha) -- 595
	) -- 595
	local cZero = Color(r, g, b, 0) -- 596
	fillHGradRect( -- 597
		draw, -- 597
		0, -- 597
		0, -- 597
		edgeX, -- 597
		h, -- 597
		cEdge, -- 597
		cZero -- 597
	) -- 597
	fillHGradRect( -- 598
		draw, -- 598
		w - edgeX, -- 598
		0, -- 598
		edgeX, -- 598
		h, -- 598
		cZero, -- 598
		cEdge -- 598
	) -- 598
	fillVGradRect( -- 599
		draw, -- 599
		0, -- 599
		0, -- 599
		w, -- 599
		edgeY, -- 599
		cEdge, -- 599
		cZero -- 599
	) -- 599
	fillVGradRect( -- 600
		draw, -- 600
		0, -- 600
		h - edgeY, -- 600
		w, -- 600
		edgeY, -- 600
		cZero, -- 600
		cEdge -- 600
	) -- 600
end -- 582
function AtmosphereGradeSystem.prototype.getDebugState(self) -- 603
	return { -- 604
		saturation = self.currentSat, -- 605
		targetSaturation = self.targetSat, -- 606
		postEffectActive = self.postEffectMounted, -- 607
		shaderSupported = self.shaderSupported, -- 608
		postEffectMode = self.postFxMode, -- 609
		vignetteStrength = self.lastVignette, -- 610
		washAlpha = self.lastWashAlpha, -- 611
		rainIntensity = self.lastRainIntensity, -- 612
		modeTag = self.modeTag -- 613
	} -- 613
end -- 603
return ____exports -- 603