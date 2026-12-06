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
		local reunion = clamp01(cue and cue.gate.reunionProgress or 0) -- 246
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
	if key == "city_night" and p.phase == "prologue-escape" then -- 330
		local pulse = 0.5 + 0.5 * math.sin(self.time * 13.5) -- 334
		local vig = math.floor(135 + pulse * 58 + 0.5) -- 335
		self:drawVignette( -- 336
			overlayDraw, -- 336
			w, -- 336
			h, -- 336
			86, -- 336
			14, -- 336
			18, -- 336
			vig, -- 336
			0.24, -- 336
			0.22 -- 336
		) -- 336
		self.lastVignette = clamp01(vig / 200) -- 337
		return -- 338
	end -- 338
	if (key == "gate" or key == "city_night") and (p.phase == "gate-hold" or p.phase == "gate-send") then -- 338
		local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 341
		if not gateWounded then -- 341
			self:drawVignette( -- 343
				overlayDraw, -- 343
				w, -- 343
				h, -- 343
				8, -- 343
				12, -- 343
				20, -- 343
				74, -- 343
				0.16, -- 343
				0.14 -- 343
			) -- 343
			return -- 344
		end -- 344
		local sendBoost = p.phase == "gate-send" and 1.18 or 1 -- 346
		local firePulse = 0.76 + 0.24 * math.sin(self.time * 11.5 + math.sin(self.time * 4.3)) -- 347
		local breath = 0.84 + 0.16 * math.sin(self.time * 2.6) -- 348
		fillRadialGlow( -- 350
			glowDraw, -- 351
			w * 0.08, -- 352
			h * 0.52, -- 353
			w * 0.44, -- 354
			h * 0.62, -- 355
			Color( -- 356
				218, -- 356
				76, -- 356
				38, -- 356
				math.floor(78 * firePulse * sendBoost + 0.5) -- 356
			), -- 356
			Color(148, 32, 22, 0), -- 357
			16 -- 358
		) -- 358
		local coldReveal = p.phase == "gate-send" and 1 or smoothstep(1000, 1950, p.gateTick) -- 360
		if coldReveal > 0.02 then -- 360
			fillRadialGlow( -- 362
				glowDraw, -- 363
				w * 0.9, -- 364
				h * 0.36, -- 365
				w * 0.34, -- 366
				h * 0.56, -- 367
				Color( -- 368
					142, -- 368
					188, -- 368
					226, -- 368
					math.floor(66 * coldReveal + 0.5) -- 368
				), -- 368
				Color(42, 74, 114, 0), -- 369
				16 -- 370
			) -- 370
		end -- 370
		local vig = math.floor(96 * breath * sendBoost + 0.5) -- 373
		self.lastVignette = clamp01(vig / 160) -- 374
		self.lastWashAlpha = 0.07 -- 375
		overlayDraw:drawRect( -- 376
			Rect(0, 0, w, h), -- 376
			Color(20, 14, 18, 18) -- 376
		) -- 376
		self:drawVignette( -- 377
			overlayDraw, -- 377
			w, -- 377
			h, -- 377
			42, -- 377
			12, -- 377
			16, -- 377
			vig, -- 377
			0.18, -- 377
			0.17 -- 377
		) -- 377
		return -- 378
	end -- 378
	if key == "north_road" then -- 378
		local dawn = smoothstep(p.ox + 3500, p.ox + 5300, p.player.x) -- 381
		if dawn > 0.05 then -- 381
			fillRadialGlow( -- 383
				glowDraw, -- 384
				w * 0.82, -- 385
				h * 0.78, -- 386
				w * 0.56, -- 387
				h * 0.42, -- 388
				Color( -- 389
					246, -- 389
					186, -- 389
					112, -- 389
					math.floor(48 * dawn + 0.5) -- 389
				), -- 389
				Color(200, 124, 62, 0), -- 390
				16 -- 391
			) -- 391
		end -- 391
		if p.reloadOpen then -- 391
			self:drawVignette( -- 395
				overlayDraw, -- 395
				w, -- 395
				h, -- 395
				8, -- 395
				14, -- 395
				24, -- 395
				148, -- 395
				0.24, -- 395
				0.22 -- 395
			) -- 395
		else -- 395
			self:drawVignette( -- 397
				overlayDraw, -- 397
				w, -- 397
				h, -- 397
				10, -- 397
				12, -- 397
				18, -- 397
				math.floor(lerp(92, 68, dawn) + 0.5), -- 397
				0.16, -- 397
				0.14 -- 397
			) -- 397
		end -- 397
		return -- 399
	end -- 399
	if key == "museum" then -- 399
		local lt = clamp01(cue and cue.museum.lampTurnT or 0) -- 402
		if lt > 0.04 then -- 402
			fillRadialGlow( -- 404
				glowDraw, -- 405
				w * 0.84, -- 406
				h * 0.56, -- 407
				w * 0.55, -- 408
				h * 0.55, -- 409
				Color( -- 410
					252, -- 410
					206, -- 410
					134, -- 410
					math.floor(74 * lt + 0.5) -- 410
				), -- 410
				Color(218, 152, 74, 0), -- 411
				16 -- 412
			) -- 412
		end -- 412
		self:drawVignette( -- 415
			overlayDraw, -- 415
			w, -- 415
			h, -- 415
			8, -- 415
			10, -- 415
			16, -- 415
			math.floor(lerp(110, 62, lt) + 0.5), -- 415
			0.18, -- 415
			0.16 -- 415
		) -- 415
		return -- 416
	end -- 416
	if not use3D then -- 416
		return -- 420
	end -- 420
	local washR = 14 -- 424
	local washG = 22 -- 425
	local washB = 36 -- 426
	local washA = 0 -- 427
	local vigR = 7 -- 428
	local vigG = 11 -- 429
	local vigB = 20 -- 430
	local vigA = 95 -- 431
	local vigSpanX = 0.18 -- 432
	local vigSpanY = 0.16 -- 433
	local rainAlpha = 0 -- 434
	if key == "gate" or key == "city_night" then -- 434
		local m = clamp01(cue and cue.gate.effectiveMorph or 0) -- 437
		local silent = (cue and cue.gate.behindGateSilent) == true -- 438
		local imp = clamp01(cue and cue.gate.behindGateImpulse or 0) -- 439
		local reunion = clamp01(cue and cue.gate.reunionProgress or 0) -- 440
		washR = 14 -- 442
		washG = 22 -- 443
		washB = 38 -- 444
		washA = math.floor(lerp(10, silent and 34 or 24, m) * (1 - reunion) + 0.5) -- 445
		vigA = math.floor(lerp(82, silent and 148 or 126, m) * (1 - reunion * 0.6) + 0.5) -- 446
		rainAlpha = smoothstep(0.45, 0.98, m) * 0.52 * (1 - reunion) -- 447
		if imp > 0.04 and reunion < 0.1 then -- 447
			fillRadialGlow( -- 451
				glowDraw, -- 452
				w * 0.16, -- 453
				h * 0.48, -- 454
				w * 0.36, -- 455
				h * 0.54, -- 456
				Color( -- 457
					218, -- 457
					86, -- 457
					44, -- 457
					math.floor(92 * imp + 0.5) -- 457
				), -- 457
				Color(124, 34, 24, 0), -- 458
				14 -- 459
			) -- 459
		end -- 459
	elseif key == "outside" then -- 459
		local memW = math.sin(clamp01(cue and cue.outside.clothMemoryT or 0) * math.pi) -- 463
		washR = math.floor(lerp(14, 168, memW) + 0.5) -- 464
		washG = math.floor(lerp(24, 118, memW) + 0.5) -- 465
		washB = math.floor(lerp(42, 62, memW) + 0.5) -- 466
		washA = math.floor(lerp(28, 32, memW) + 0.5) -- 467
		vigR = math.floor(lerp(8, 28, memW) + 0.5) -- 468
		vigG = math.floor(lerp(13, 20, memW) + 0.5) -- 469
		vigB = math.floor(lerp(24, 14, memW) + 0.5) -- 470
		vigA = math.floor(lerp(134, 96, memW) + 0.5) -- 471
		rainAlpha = (1 - memW * 0.72) * 0.85 -- 472
		if memW > 0.04 then -- 472
			fillRadialGlow( -- 476
				glowDraw, -- 477
				w * 0.5, -- 478
				h * 0.52, -- 479
				w * 0.55, -- 480
				h * 0.52, -- 481
				Color( -- 482
					246, -- 482
					194, -- 482
					118, -- 482
					math.floor(52 * memW + 0.5) -- 482
				), -- 482
				Color(212, 144, 68, 0), -- 483
				16 -- 484
			) -- 484
		end -- 484
	elseif key == "village" then -- 484
		local underTable = p.player.crouch and p.player.x >= p.ox + 286 and p.player.x <= p.ox + 432 -- 488
		local scavDist = math.abs(p.scavX - p.player.x) -- 489
		local scavNear = p.room.scavenger ~= nil and clamp01(1 - scavDist / 260) * ((p.scavState == "chase" or p.scavState == "turn") and 1 or 0.65) or 0 -- 490
		local pulse = underTable and scavNear > 0.1 and (0.5 + 0.5 * math.sin(self.time * (5.2 + scavNear * 3.8))) * scavNear or 0 -- 493
		washR = 10 -- 497
		washG = 18 -- 498
		washB = 30 -- 499
		washA = math.floor(30 + (underTable and 12 or 0) + 0.5) -- 500
		vigR = math.floor(6 + pulse * 20 + 0.5) -- 501
		vigG = 10 -- 502
		vigB = math.floor(18 - pulse * 4 + 0.5) -- 503
		vigA = math.floor(142 + (underTable and 34 or 0) + pulse * 26 + 0.5) -- 504
		vigSpanX = 0.2 + (underTable and 0.06 or 0) + pulse * 0.03 -- 505
		vigSpanY = 0.18 + (underTable and 0.06 or 0) + pulse * 0.025 -- 506
	elseif key == "forest" then -- 506
		local creekDawn = smoothstep(p.ox + 1140, p.ox + 1450, p.player.x) -- 508
		washR = math.floor(lerp(10, 42, creekDawn) + 0.5) -- 509
		washG = math.floor(lerp(24, 34, creekDawn) + 0.5) -- 510
		washB = math.floor(lerp(28, 48, creekDawn) + 0.5) -- 511
		washA = math.floor(lerp(26, 14, creekDawn) + 0.5) -- 512
		vigR = math.floor(lerp(7, 14, creekDawn) + 0.5) -- 513
		vigG = math.floor(lerp(14, 15, creekDawn) + 0.5) -- 514
		vigB = math.floor(lerp(18, 22, creekDawn) + 0.5) -- 515
		vigA = math.floor(lerp(140, 102, creekDawn) + 0.5) -- 516
		local shaftVis = 1 - creekDawn * 0.85 -- 519
		if shaftVis > 0.04 then -- 519
			local sway = math.sin(self.time * 0.45) * 18 * fxScale -- 521
			local aTop = math.floor(24 * shaftVis + 0.5) -- 522
			local cTop = Color(148, 192, 214, aTop) -- 523
			local cBot = Color(120, 168, 194, 0) -- 524
			fillGradQuad( -- 525
				glowDraw, -- 525
				w * 0.24 + sway, -- 526
				h, -- 526
				cTop, -- 526
				w * 0.34 + sway, -- 527
				h, -- 527
				cTop, -- 527
				w * 0.2 + sway, -- 528
				h * 0.12, -- 528
				cBot, -- 528
				w * 0.06 + sway, -- 529
				h * 0.12, -- 529
				cBot -- 529
			) -- 529
			fillGradQuad( -- 530
				glowDraw, -- 530
				w * 0.66 - sway * 0.7, -- 531
				h, -- 531
				cTop, -- 531
				w * 0.75 - sway * 0.7, -- 532
				h, -- 532
				cTop, -- 532
				w * 0.6 - sway * 0.7, -- 533
				h * 0.14, -- 533
				cBot, -- 533
				w * 0.47 - sway * 0.7, -- 534
				h * 0.14, -- 534
				cBot -- 534
			) -- 534
		end -- 534
		if creekDawn > 0.04 then -- 534
			fillRadialGlow( -- 539
				glowDraw, -- 540
				w * 0.76, -- 541
				h * 0.72, -- 542
				w * 0.48, -- 543
				h * 0.34, -- 544
				Color( -- 545
					238, -- 545
					198, -- 545
					146, -- 545
					math.floor(54 * creekDawn + 0.5) -- 545
				), -- 545
				Color(148, 162, 198, 0), -- 546
				16 -- 547
			) -- 547
		end -- 547
	elseif key == "tower" then -- 547
		local indoors = p.towerDoorOpen or p.phase == "tower-desk" or p.phase == "tower-given" or p.phase == "tower-end" -- 551
		local warmT = indoors and ((p.phase == "tower-given" or p.phase == "tower-end") and 1 or smoothstep(p.ox + 455, p.ox + 560, p.player.x)) or 0 -- 552
		washR = math.floor(lerp(16, 196, warmT) + 0.5) -- 555
		washG = math.floor(lerp(24, 144, warmT) + 0.5) -- 556
		washB = math.floor(lerp(38, 76, warmT) + 0.5) -- 557
		washA = math.floor(lerp(18, 16, warmT) + 0.5) -- 558
		vigR = math.floor(lerp(8, 22, warmT) + 0.5) -- 559
		vigG = math.floor(lerp(12, 14, warmT) + 0.5) -- 560
		vigB = math.floor(lerp(22, 10, warmT) + 0.5) -- 561
		vigA = math.floor(lerp(116, 86, warmT) + 0.5) -- 562
		if warmT > 0.1 then -- 562
			local flick = 0.93 + 0.07 * math.sin(self.time * 3.2) -- 565
			fillRadialGlow( -- 566
				glowDraw, -- 567
				w * 0.68, -- 568
				h * 0.56, -- 569
				w * 0.48, -- 570
				h * 0.46, -- 571
				Color( -- 572
					248, -- 572
					196, -- 572
					114, -- 572
					math.floor(36 * warmT * flick + 0.5) -- 572
				), -- 572
				Color(218, 142, 64, 0), -- 573
				16 -- 574
			) -- 574
		end -- 574
	end -- 574
	if washA > 1 then -- 574
		overlayDraw:drawRect( -- 581
			Rect(0, 0, w, h), -- 581
			Color(washR, washG, washB, washA) -- 581
		) -- 581
	end -- 581
	if rainAlpha > 0.04 then -- 581
		local ri = 0 -- 586
		do -- 586
			ri = 0 -- 587
			while ri < #self.rainPool do -- 587
				local drop = self.rainPool[ri + 1] -- 588
				local rx = drop.fx * w -- 589
				local ry = drop.fy * h -- 590
				local rLen = drop.len * fxScale -- 591
				local ra = math.floor(68 * drop.alpha * rainAlpha + 0.5) -- 592
				glowDraw:drawSegment( -- 593
					Vec2(rx, ry), -- 594
					Vec2(rx + rLen * 0.22, ry + rLen), -- 595
					0.85 * fxScale, -- 596
					Color(168, 194, 222, ra) -- 597
				) -- 597
				ri = ri + 1 -- 587
			end -- 587
		end -- 587
	end -- 587
	if vigA > 2 then -- 587
		self:drawVignette( -- 604
			overlayDraw, -- 604
			w, -- 604
			h, -- 604
			vigR, -- 604
			vigG, -- 604
			vigB, -- 604
			vigA, -- 604
			vigSpanX, -- 604
			vigSpanY -- 604
		) -- 604
	end -- 604
	self.lastVignette = clamp01(vigA / 200) -- 607
	self.lastWashAlpha = clamp01(washA / 255) -- 608
	self.lastRainIntensity = clamp01(rainAlpha) -- 609
end -- 313
function AtmosphereGradeSystem.prototype.drawVignette(self, draw, w, h, r, g, b, alpha, spanXFrac, spanYFrac) -- 612
	local edgeX = w * spanXFrac -- 623
	local edgeY = h * spanYFrac -- 624
	local cEdge = Color( -- 625
		r, -- 625
		g, -- 625
		b, -- 625
		math.min(220, alpha) -- 625
	) -- 625
	local cZero = Color(r, g, b, 0) -- 626
	fillHGradRect( -- 627
		draw, -- 627
		0, -- 627
		0, -- 627
		edgeX, -- 627
		h, -- 627
		cEdge, -- 627
		cZero -- 627
	) -- 627
	fillHGradRect( -- 628
		draw, -- 628
		w - edgeX, -- 628
		0, -- 628
		edgeX, -- 628
		h, -- 628
		cZero, -- 628
		cEdge -- 628
	) -- 628
	fillVGradRect( -- 629
		draw, -- 629
		0, -- 629
		0, -- 629
		w, -- 629
		edgeY, -- 629
		cEdge, -- 629
		cZero -- 629
	) -- 629
	fillVGradRect( -- 630
		draw, -- 630
		0, -- 630
		h - edgeY, -- 630
		w, -- 630
		edgeY, -- 630
		cZero, -- 630
		cEdge -- 630
	) -- 630
end -- 612
function AtmosphereGradeSystem.prototype.getDebugState(self) -- 633
	return { -- 634
		saturation = self.currentSat, -- 635
		targetSaturation = self.targetSat, -- 636
		postEffectActive = self.postEffectMounted, -- 637
		shaderSupported = self.shaderSupported, -- 638
		postEffectMode = self.postFxMode, -- 639
		vignetteStrength = self.lastVignette, -- 640
		washAlpha = self.lastWashAlpha, -- 641
		rainIntensity = self.lastRainIntensity, -- 642
		modeTag = self.modeTag -- 643
	} -- 643
end -- 633
return ____exports -- 633