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
local ____rooms = require("Script.watch.rooms") -- 28
local XIAOMAN_WORLD = ____rooms.XIAOMAN_WORLD -- 28
local ____theme = require("Script.watch.fe.theme") -- 31
local fillGradQuad = ____theme.fillGradQuad -- 31
local fillHGradRect = ____theme.fillHGradRect -- 31
local fillRadialGlow = ____theme.fillRadialGlow -- 31
local fillVGradRect = ____theme.fillVGradRect -- 31
--- 全平台当前原生后处理策略：在 Dora 1.10.2 引擎视图排序与 GL 抓帧翻转修复前统一关闭。
local VIEW_POST_FX_MODE = "off" -- 66
--- GL 系后端当前原生后处理策略（兼容既有验收脚本接口）。
function ____exports.glViewPostFxMode() -- 69
	return VIEW_POST_FX_MODE -- 70
end -- 69
--- 按引擎平台决定原生后处理策略（全平台统一返回 `off`，杜绝 3D/Surface3D 盖死 Director.ui）。
function ____exports.viewPostFxModeForPlatform(_platform) -- 74
	return VIEW_POST_FX_MODE -- 75
end -- 74
--- 当前运行平台的原生后处理策略；任何读取异常都退回 off，绝不冒险挂载会翻转画面的着色器。
function ____exports.resolveViewPostFxMode() -- 79
	do -- 79
		local function ____catch() -- 79
			return true, "off" -- 83
		end -- 83
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 83
			return true, ____exports.viewPostFxModeForPlatform(App.platform) -- 81
		end) -- 81
		if not ____try then -- 81
			____hasReturned, ____returnValue = ____catch() -- 81
		end -- 81
		if ____hasReturned then -- 81
			return ____returnValue -- 80
		end -- 80
	end -- 80
end -- 79
local RAIN_POOL_SIZE = 48 -- 87
local function clamp01(v) -- 89
	if v <= 0 then -- 89
		return 0 -- 90
	end -- 90
	if v >= 1 then -- 90
		return 1 -- 91
	end -- 91
	return v -- 92
end -- 89
local function smoothstep(e0, e1, x) -- 95
	local t = clamp01((x - e0) / math.max(0.0001, e1 - e0)) -- 96
	return t * t * (3 - 2 * t) -- 97
end -- 95
local function lerp(a, b, t) -- 100
	return a + (b - a) * t -- 101
end -- 100
local function hash01(seed) -- 104
	local x = math.sin(seed * 127.1 + 311.7) * 43758.5453 -- 105
	return x - math.floor(x) -- 106
end -- 104
____exports.AtmosphereGradeSystem = __TS__Class() -- 109
local AtmosphereGradeSystem = ____exports.AtmosphereGradeSystem -- 109
AtmosphereGradeSystem.name = "AtmosphereGradeSystem" -- 109
function AtmosphereGradeSystem.prototype.____constructor(self) -- 126
	self.shaderInitTried = false -- 111
	self.shaderSupported = false -- 112
	self.postEffectMounted = false -- 113
	self.postFxMode = "off" -- 114
	self.time = 0 -- 116
	self.currentSat = 1 -- 117
	self.targetSat = 1 -- 118
	self.lastVignette = 0 -- 119
	self.lastWashAlpha = 0 -- 120
	self.lastRainIntensity = 0 -- 121
	self.modeTag = "neutral" -- 122
	self.rainPool = {} -- 124
	local i = 0 -- 127
	do -- 127
		i = 0 -- 128
		while i < RAIN_POOL_SIZE do -- 128
			local ____self_rainPool_0 = self.rainPool -- 128
			____self_rainPool_0[#____self_rainPool_0 + 1] = { -- 129
				fx = hash01(i * 19.3 + 1.1), -- 130
				fy = hash01(i * 37.7 + 4.3), -- 131
				speed = 0.72 + hash01(i * 11.9) * 0.55, -- 132
				len = 16 + hash01(i * 23.1) * 18, -- 133
				alpha = 0.35 + hash01(i * 29.7) * 0.5 -- 134
			} -- 134
			i = i + 1 -- 128
		end -- 128
	end -- 128
end -- 126
function AtmosphereGradeSystem.prototype.reset(self) -- 139
	self.currentSat = 1 -- 140
	self.targetSat = 1 -- 141
	self.lastVignette = 0 -- 142
	self.lastWashAlpha = 0 -- 143
	self.lastRainIntensity = 0 -- 144
	self.modeTag = "neutral" -- 145
	self:clearPostEffect() -- 146
end -- 139
function AtmosphereGradeSystem.prototype.clearPostEffect(self) -- 149
	if self.postEffectMounted then -- 149
		do -- 149
			pcall(function() -- 149
				View.postEffect = nil -- 152
			end) -- 152
		end -- 152
		self.postEffectMounted = false -- 156
	end -- 156
end -- 149
function AtmosphereGradeSystem.prototype.ensureShader(self) -- 160
	if self.shaderInitTried then -- 160
		return self.shaderSupported -- 162
	end -- 162
	self.shaderInitTried = true -- 164
	self.postFxMode = ____exports.resolveViewPostFxMode() -- 165
	if self.postFxMode == "off" then -- 165
		self.satEffect = nil -- 168
		self.shaderSupported = false -- 169
		return false -- 170
	end -- 170
	do -- 170
		local function ____catch() -- 170
			self.satEffect = nil -- 184
			self.shaderSupported = false -- 185
		end -- 185
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 185
			local eff = SpriteEffect("builtin:vs_sprite", "builtin:fs_spritesaturation") -- 173
			if eff ~= nil then -- 173
				local pass = eff:get(1) -- 175
				if pass ~= nil then -- 175
					pass:set( -- 177
						"u_adjustment", -- 177
						1, -- 177
						0, -- 177
						0, -- 177
						0 -- 177
					) -- 177
					self.satEffect = eff -- 178
					self.shaderSupported = true -- 179
					return true, true -- 180
				end -- 180
			end -- 180
		end) -- 180
		if not ____try then -- 180
			____hasReturned, ____returnValue = ____catch() -- 180
		end -- 180
		if ____hasReturned then -- 180
			return ____returnValue -- 172
		end -- 172
	end -- 172
	return false -- 187
end -- 160
function AtmosphereGradeSystem.prototype.applyPostSaturation(self, sat, allowMount) -- 190
	local clamped = math.max( -- 191
		0.45, -- 191
		math.min(1.12, sat) -- 191
	) -- 191
	if not allowMount or math.abs(clamped - 1) < 0.012 then -- 191
		self:clearPostEffect() -- 193
		return -- 194
	end -- 194
	if not self:ensureShader() or self.satEffect == nil then -- 194
		self:clearPostEffect() -- 197
		return -- 198
	end -- 198
	do -- 198
		local function ____catch() -- 198
			self.shaderSupported = false -- 210
			self:clearPostEffect() -- 211
		end -- 211
		local ____try = pcall(function() -- 211
			local pass = self.satEffect:get(1) -- 201
			if pass ~= nil then -- 201
				pass:set( -- 203
					"u_adjustment", -- 203
					clamped, -- 203
					0, -- 203
					0, -- 203
					0 -- 203
				) -- 203
			end -- 203
			if not self.postEffectMounted then -- 203
				View.postEffect = self.satEffect -- 206
				self.postEffectMounted = true -- 207
			end -- 207
		end) -- 207
		if not ____try then -- 207
			____catch() -- 207
		end -- 207
	end -- 207
end -- 190
function AtmosphereGradeSystem.prototype.computeTargetSaturation(self, p, view, use3D, cue) -- 215
	local key = p.room.key -- 216
	if view.visualMode == "museum" or key == "museum" then -- 216
		self.modeTag = "neutral" -- 218
		return 1 -- 219
	end -- 219
	local isGateRoom = key == "gate" or key == "city_night" and (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0 -- 223
	if isGateRoom and not use3D then -- 223
		local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 225
		if p.phase == "gate-farewell" and (view.storyRoute == "child" or gateWounded) then -- 225
			self.modeTag = "gate-2d-farewell" -- 227
			return 0.78 -- 228
		end -- 228
		if (p.phase == "gate-hold" or p.phase == "gate-send") and gateWounded then -- 228
			self.modeTag = "gate-2d-wounded" -- 231
			return p.phase == "gate-send" and 0.8 or 0.85 -- 232
		end -- 232
		self.modeTag = "neutral" -- 234
		return 1 -- 235
	end -- 235
	if not use3D then -- 235
		self.modeTag = "neutral" -- 239
		return 1 -- 240
	end -- 240
	if isGateRoom then -- 240
		local m = clamp01(cue and cue.gate.effectiveMorph or 0) -- 245
		local silent = (cue and cue.gate.behindGateSilent) == true -- 246
		local reunion = clamp01(cue and cue.gate.reunionPixelReturn or 0) -- 247
		if reunion > 0.05 then -- 247
			self.modeTag = "gate-3d-reunion" -- 249
			return lerp(0.76, 1, reunion) -- 250
		end -- 250
		self.modeTag = silent and "gate-3d-silent" or "gate-3d-count" -- 252
		return lerp(0.86, silent and 0.62 or 0.7, m) -- 253
	end -- 253
	if key == "xiaoman_journey" then -- 253
		local px = p.player.x -- 256
		if px >= XIAOMAN_WORLD.towerApproachX or (string.find(p.phase, "tower-", nil, true) or 0) - 1 == 0 then -- 256
			local indoors = p.towerDoorOpen or p.phase == "tower-desk" or p.phase == "tower-given" or p.phase == "tower-end" -- 258
			local warmT = indoors and smoothstep(XIAOMAN_WORLD.towerOffset + 455, XIAOMAN_WORLD.towerOffset + 560, px) or 0 -- 259
			local endWarm = (p.phase == "tower-given" or p.phase == "tower-end") and 1 or warmT -- 260
			self.modeTag = endWarm > 0.35 and "tower-3d-warm" or "tower-3d-porch" -- 261
			return lerp(0.8, 1, endWarm) -- 262
		end -- 262
		if px >= XIAOMAN_WORLD.culvertX1 then -- 262
			local creekDawn = smoothstep(XIAOMAN_WORLD.forestOffset + 1140, XIAOMAN_WORLD.forestOffset + 1450, px) -- 265
			self.modeTag = creekDawn > 0.15 and "forest-3d-dawn" or "forest-3d-cold" -- 266
			return lerp(0.62, 0.86, creekDawn) -- 267
		end -- 267
		if px >= XIAOMAN_WORLD.outsideEndX then -- 267
			local underTable = p.player.crouch and px >= XIAOMAN_WORLD.villageTableX0 - 18 and px <= XIAOMAN_WORLD.villageTableX1 + 16 -- 270
			self.modeTag = underTable and "village-3d-undertable" or "village-3d-cold" -- 271
			return underTable and 0.52 or 0.58 -- 272
		end -- 272
		local memW = math.sin(clamp01(cue and cue.outside.clothMemoryT or 0) * math.pi) -- 274
		self.modeTag = memW > 0.08 and "outside-3d-memory" or "outside-3d-cold" -- 275
		return lerp(0.66, 0.94, memW) -- 276
	end -- 276
	if key == "outside" then -- 276
		local memW = math.sin(clamp01(cue and cue.outside.clothMemoryT or 0) * math.pi) -- 279
		self.modeTag = memW > 0.08 and "outside-3d-memory" or "outside-3d-cold" -- 280
		return lerp(0.66, 0.94, memW) -- 281
	end -- 281
	if key == "village" then -- 281
		local underTable = p.player.crouch and p.player.x >= p.ox + 286 and p.player.x <= p.ox + 432 -- 284
		self.modeTag = underTable and "village-3d-undertable" or "village-3d-cold" -- 285
		return underTable and 0.52 or 0.58 -- 286
	end -- 286
	if key == "forest" then -- 286
		local creekDawn = smoothstep(p.ox + 1140, p.ox + 1450, p.player.x) -- 289
		self.modeTag = creekDawn > 0.15 and "forest-3d-dawn" or "forest-3d-cold" -- 290
		return lerp(0.62, 0.86, creekDawn) -- 291
	end -- 291
	if key == "tower" then -- 291
		local indoors = p.towerDoorOpen or p.phase == "tower-desk" or p.phase == "tower-given" or p.phase == "tower-end" -- 294
		local warmT = indoors and smoothstep(p.ox + 455, p.ox + 560, p.player.x) or 0 -- 295
		local endWarm = (p.phase == "tower-given" or p.phase == "tower-end") and 1 or warmT -- 296
		self.modeTag = endWarm > 0.35 and "tower-3d-warm" or "tower-3d-porch" -- 297
		return lerp(0.8, 1, endWarm) -- 298
	end -- 298
	self.modeTag = "neutral" -- 301
	return 1 -- 302
end -- 215
function AtmosphereGradeSystem.prototype.update(self, dt, p, view, use3D, cue) -- 305
	if p.paused then -- 305
		self:clearPostEffect() -- 307
		return -- 308
	end -- 308
	local safeDt = math.min( -- 310
		0.05, -- 310
		math.max(0, dt) -- 310
	) -- 310
	self.time = self.time + safeDt -- 311
	self.targetSat = self:computeTargetSaturation(p, view, use3D, cue) -- 313
	local rate = math.min(1, safeDt * 3.8) -- 314
	self.currentSat = self.currentSat + (self.targetSat - self.currentSat) * (safeDt > 0 and rate or 1) -- 315
	self:applyPostSaturation(self.currentSat, true) -- 316
	if use3D and (p.room.key == "outside" or p.room.key == "gate" or p.room.key == "city_night" or p.room.key == "xiaoman_journey" and p.player.x < XIAOMAN_WORLD.villageStartX) then -- 316
		local i = 0 -- 321
		do -- 321
			i = 0 -- 322
			while i < #self.rainPool do -- 322
				local r = self.rainPool[i + 1] -- 323
				r.fy = r.fy - r.speed * safeDt * 1.15 -- 324
				r.fx = r.fx - r.speed * safeDt * 0.24 -- 325
				if r.fy < -0.05 then -- 325
					r.fy = r.fy + 1.1 -- 327
					r.fx = (r.fx + 1.37) % 1 -- 328
				end -- 328
				if r.fx < -0.05 then -- 328
					r.fx = r.fx + 1.1 -- 331
				end -- 331
				i = i + 1 -- 322
			end -- 322
		end -- 322
	end -- 322
end -- 305
function AtmosphereGradeSystem.prototype.drawOverlay(self, overlayDraw, glowDraw, p, view, w, h, use3D, cue) -- 338
	self.lastVignette = 0 -- 348
	self.lastWashAlpha = 0 -- 349
	self.lastRainIntensity = 0 -- 350
	if w <= 0 or h <= 0 then -- 350
		return -- 352
	end -- 352
	local key = p.room.key -- 354
	local fxScale = math.max( -- 355
		0.5, -- 355
		math.min( -- 355
			2.2, -- 355
			math.min(w / 1280, h / 720) -- 355
		) -- 355
	) -- 355
	if not use3D and (key == "gate" or key == "city_night") and (p.phase == "gate-hold" or p.phase == "gate-send") then -- 355
		local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 359
		if not gateWounded then -- 359
			return -- 361
		end -- 361
		local sendBoost = p.phase == "gate-send" and 1.18 or 1 -- 363
		local firePulse = 0.76 + 0.24 * math.sin(self.time * 11.5 + math.sin(self.time * 4.3)) -- 364
		local breath = 0.84 + 0.16 * math.sin(self.time * 2.6) -- 365
		fillRadialGlow( -- 368
			glowDraw, -- 369
			w * 0.08, -- 370
			h * 0.52, -- 371
			w * 0.44, -- 372
			h * 0.62, -- 373
			Color( -- 374
				218, -- 374
				76, -- 374
				38, -- 374
				math.floor(78 * firePulse * sendBoost + 0.5) -- 374
			), -- 374
			Color(148, 32, 22, 0), -- 375
			16 -- 376
		) -- 376
		if p.phase == "gate-send" then -- 376
			local ei = 0 -- 380
			do -- 380
				ei = 0 -- 381
				while ei < 14 do -- 381
					local ph = (self.time * (0.34 + ei % 4 * 0.11) + ei * 0.19) % 1 -- 382
					local ex = w * (0.03 + ei * 0.033 % 0.4) + math.sin(self.time * 2.8 + ei) * 16 * fxScale -- 383
					local ey = h * (0.08 + ph * 0.78) -- 384
					local ea = math.floor(145 * math.sin(ph * math.pi) + 0.5) -- 385
					glowDraw:drawDot( -- 386
						Vec2(ex, ey), -- 386
						(1.4 + ei % 3 * 0.6) * fxScale, -- 386
						Color(246, 142, 66, ea) -- 386
					) -- 386
					ei = ei + 1 -- 381
				end -- 381
			end -- 381
		end -- 381
		local coldReveal = p.phase == "gate-send" and 1 or smoothstep(1600, 2500, p.gateTick) -- 391
		if coldReveal > 0.02 then -- 391
			fillRadialGlow( -- 393
				glowDraw, -- 394
				w * 0.9, -- 395
				h * 0.36, -- 396
				w * 0.34, -- 397
				h * 0.56, -- 398
				Color( -- 399
					142, -- 399
					188, -- 399
					226, -- 399
					math.floor(66 * coldReveal + 0.5) -- 399
				), -- 399
				Color(42, 74, 114, 0), -- 400
				16 -- 401
			) -- 401
		end -- 401
		local vig = math.floor(92 * breath * sendBoost + 0.5) -- 406
		self.lastVignette = clamp01(vig / 160) -- 407
		self.lastWashAlpha = 0.07 -- 408
		overlayDraw:drawRect( -- 409
			Rect(0, 0, w, h), -- 409
			Color(20, 14, 18, 18) -- 409
		) -- 409
		self:drawVignette( -- 410
			overlayDraw, -- 410
			w, -- 410
			h, -- 410
			34, -- 410
			12, -- 410
			16, -- 410
			vig, -- 410
			0.17, -- 410
			0.16 -- 410
		) -- 410
		return -- 411
	end -- 411
	if not use3D then -- 411
		return -- 415
	end -- 415
	local washR = 14 -- 419
	local washG = 22 -- 420
	local washB = 36 -- 421
	local washA = 0 -- 422
	local vigR = 7 -- 423
	local vigG = 11 -- 424
	local vigB = 20 -- 425
	local vigA = 95 -- 426
	local vigSpanX = 0.18 -- 427
	local vigSpanY = 0.16 -- 428
	local rainAlpha = 0 -- 429
	if key == "gate" or key == "city_night" then -- 429
		local m = clamp01(cue and cue.gate.effectiveMorph or 0) -- 432
		local silent = (cue and cue.gate.behindGateSilent) == true -- 433
		local imp = clamp01(cue and cue.gate.behindGateImpulse or 0) -- 434
		local reunion = clamp01(cue and cue.gate.reunionPixelReturn or 0) -- 435
		washR = 14 -- 437
		washG = 22 -- 438
		washB = 38 -- 439
		washA = math.floor(lerp(10, silent and 34 or 24, m) * (1 - reunion) + 0.5) -- 440
		vigA = math.floor(lerp(82, silent and 148 or 126, m) * (1 - reunion * 0.6) + 0.5) -- 441
		rainAlpha = smoothstep(0.45, 0.98, m) * 0.52 * (1 - reunion) -- 442
		if imp > 0.04 and reunion < 0.1 then -- 442
			fillRadialGlow( -- 446
				glowDraw, -- 447
				w * 0.16, -- 448
				h * 0.48, -- 449
				w * 0.36, -- 450
				h * 0.54, -- 451
				Color( -- 452
					218, -- 452
					86, -- 452
					44, -- 452
					math.floor(92 * imp + 0.5) -- 452
				), -- 452
				Color(124, 34, 24, 0), -- 453
				14 -- 454
			) -- 454
		end -- 454
	elseif key == "xiaoman_journey" then -- 454
		local px = p.player.x -- 458
		if px >= XIAOMAN_WORLD.towerApproachX or (string.find(p.phase, "tower-", nil, true) or 0) - 1 == 0 then -- 458
			local indoors = p.towerDoorOpen or p.phase == "tower-desk" or p.phase == "tower-given" or p.phase == "tower-end" -- 460
			local warmT = indoors and ((p.phase == "tower-given" or p.phase == "tower-end") and 1 or smoothstep(XIAOMAN_WORLD.towerOffset + 455, XIAOMAN_WORLD.towerOffset + 560, px)) or 0 -- 461
			washR = math.floor(lerp(16, 196, warmT) + 0.5) -- 464
			washG = math.floor(lerp(24, 144, warmT) + 0.5) -- 465
			washB = math.floor(lerp(38, 76, warmT) + 0.5) -- 466
			washA = math.floor(lerp(18, 16, warmT) + 0.5) -- 467
			vigR = math.floor(lerp(8, 22, warmT) + 0.5) -- 468
			vigG = math.floor(lerp(12, 14, warmT) + 0.5) -- 469
			vigB = math.floor(lerp(22, 10, warmT) + 0.5) -- 470
			vigA = math.floor(lerp(116, 86, warmT) + 0.5) -- 471
			if warmT > 0.1 then -- 471
				local flick = 0.93 + 0.07 * math.sin(self.time * 3.2) -- 473
				fillRadialGlow( -- 474
					glowDraw, -- 474
					w * 0.68, -- 474
					h * 0.56, -- 474
					w * 0.48, -- 474
					h * 0.46, -- 474
					Color( -- 474
						248, -- 474
						196, -- 474
						114, -- 474
						math.floor(36 * warmT * flick + 0.5) -- 474
					), -- 474
					Color(218, 142, 64, 0), -- 474
					16 -- 474
				) -- 474
			end -- 474
		elseif px >= XIAOMAN_WORLD.culvertX1 then -- 474
			local creekDawn = smoothstep(XIAOMAN_WORLD.forestOffset + 1140, XIAOMAN_WORLD.forestOffset + 1450, px) -- 477
			washR = math.floor(lerp(10, 42, creekDawn) + 0.5) -- 478
			washG = math.floor(lerp(24, 34, creekDawn) + 0.5) -- 479
			washB = math.floor(lerp(28, 48, creekDawn) + 0.5) -- 480
			washA = math.floor(lerp(26, 14, creekDawn) + 0.5) -- 481
			vigR = math.floor(lerp(7, 14, creekDawn) + 0.5) -- 482
			vigG = math.floor(lerp(14, 15, creekDawn) + 0.5) -- 483
			vigB = math.floor(lerp(18, 22, creekDawn) + 0.5) -- 484
			vigA = math.floor(lerp(140, 102, creekDawn) + 0.5) -- 485
			local shaftVis = (1 - creekDawn * 0.85) * smoothstep(2920, 3160, px) -- 486
			if shaftVis > 0.04 then -- 486
				local sway = math.sin(self.time * 0.45) * 18 * fxScale -- 488
				local aTop = math.floor(24 * shaftVis + 0.5) -- 489
				local cTop = Color(148, 192, 214, aTop) -- 490
				local cBot = Color(120, 168, 194, 0) -- 491
				fillGradQuad( -- 492
					glowDraw, -- 492
					w * 0.24 + sway, -- 492
					h, -- 492
					cTop, -- 492
					w * 0.34 + sway, -- 492
					h, -- 492
					cTop, -- 492
					w * 0.2 + sway, -- 492
					h * 0.12, -- 492
					cBot, -- 492
					w * 0.06 + sway, -- 492
					h * 0.12, -- 492
					cBot -- 492
				) -- 492
				fillGradQuad( -- 493
					glowDraw, -- 493
					w * 0.66 - sway * 0.7, -- 493
					h, -- 493
					cTop, -- 493
					w * 0.75 - sway * 0.7, -- 493
					h, -- 493
					cTop, -- 493
					w * 0.6 - sway * 0.7, -- 493
					h * 0.14, -- 493
					cBot, -- 493
					w * 0.47 - sway * 0.7, -- 493
					h * 0.14, -- 493
					cBot -- 493
				) -- 493
			end -- 493
			if creekDawn > 0.04 then -- 493
				fillRadialGlow( -- 496
					glowDraw, -- 496
					w * 0.76, -- 496
					h * 0.72, -- 496
					w * 0.48, -- 496
					h * 0.34, -- 496
					Color( -- 496
						238, -- 496
						198, -- 496
						146, -- 496
						math.floor(54 * creekDawn + 0.5) -- 496
					), -- 496
					Color(148, 162, 198, 0), -- 496
					16 -- 496
				) -- 496
			end -- 496
		elseif px >= XIAOMAN_WORLD.outsideEndX then -- 496
			local underTable = p.player.crouch and px >= XIAOMAN_WORLD.villageTableX0 - 18 and px <= XIAOMAN_WORLD.villageTableX1 + 16 -- 499
			local scavDist = math.abs(p.scavX - px) -- 500
			local scavNear = p.room.scavenger ~= nil and clamp01(1 - scavDist / 260) * ((p.scavState == "chase" or p.scavState == "turn") and 1 or 0.65) or 0 -- 501
			local pulse = underTable and scavNear > 0.1 and (0.5 + 0.5 * math.sin(self.time * (5.2 + scavNear * 3.8))) * scavNear or 0 -- 504
			washR = 10 -- 507
			washG = 18 -- 507
			washB = 30 -- 507
			washA = math.floor(30 + (underTable and 12 or 0) + 0.5) -- 508
			vigR = math.floor(6 + pulse * 20 + 0.5) -- 509
			vigG = 10 -- 509
			vigB = math.floor(18 - pulse * 4 + 0.5) -- 509
			vigA = math.floor(142 + (underTable and 34 or 0) + pulse * 26 + 0.5) -- 510
			vigSpanX = 0.2 + (underTable and 0.06 or 0) + pulse * 0.03 -- 511
			vigSpanY = 0.18 + (underTable and 0.06 or 0) + pulse * 0.025 -- 512
		else -- 512
			local memW = math.sin(clamp01(cue and cue.outside.clothMemoryT or 0) * math.pi) -- 514
			local rainFade = 1 - smoothstep(1480, 1720, px) -- 515
			washR = math.floor(lerp(14, 168, memW) + 0.5) -- 516
			washG = math.floor(lerp(24, 118, memW) + 0.5) -- 517
			washB = math.floor(lerp(42, 62, memW) + 0.5) -- 518
			washA = math.floor(lerp(28, 32, memW) + 0.5) -- 519
			vigR = math.floor(lerp(8, 28, memW) + 0.5) -- 520
			vigG = math.floor(lerp(13, 20, memW) + 0.5) -- 521
			vigB = math.floor(lerp(24, 14, memW) + 0.5) -- 522
			vigA = math.floor(lerp(134, 96, memW) + 0.5) -- 523
			rainAlpha = (1 - memW * 0.72) * 0.85 * rainFade -- 524
			if memW > 0.04 then -- 524
				fillRadialGlow( -- 526
					glowDraw, -- 526
					w * 0.5, -- 526
					h * 0.52, -- 526
					w * 0.55, -- 526
					h * 0.52, -- 526
					Color( -- 526
						246, -- 526
						194, -- 526
						118, -- 526
						math.floor(52 * memW + 0.5) -- 526
					), -- 526
					Color(212, 144, 68, 0), -- 526
					16 -- 526
				) -- 526
			end -- 526
		end -- 526
	elseif key == "outside" then -- 526
		local memW = math.sin(clamp01(cue and cue.outside.clothMemoryT or 0) * math.pi) -- 530
		washR = math.floor(lerp(14, 168, memW) + 0.5) -- 531
		washG = math.floor(lerp(24, 118, memW) + 0.5) -- 532
		washB = math.floor(lerp(42, 62, memW) + 0.5) -- 533
		washA = math.floor(lerp(28, 32, memW) + 0.5) -- 534
		vigR = math.floor(lerp(8, 28, memW) + 0.5) -- 535
		vigG = math.floor(lerp(13, 20, memW) + 0.5) -- 536
		vigB = math.floor(lerp(24, 14, memW) + 0.5) -- 537
		vigA = math.floor(lerp(134, 96, memW) + 0.5) -- 538
		rainAlpha = (1 - memW * 0.72) * 0.85 -- 539
		if memW > 0.04 then -- 539
			fillRadialGlow( -- 543
				glowDraw, -- 544
				w * 0.5, -- 545
				h * 0.52, -- 546
				w * 0.55, -- 547
				h * 0.52, -- 548
				Color( -- 549
					246, -- 549
					194, -- 549
					118, -- 549
					math.floor(52 * memW + 0.5) -- 549
				), -- 549
				Color(212, 144, 68, 0), -- 550
				16 -- 551
			) -- 551
		end -- 551
	elseif key == "village" then -- 551
		local underTable = p.player.crouch and p.player.x >= p.ox + 286 and p.player.x <= p.ox + 432 -- 555
		local scavDist = math.abs(p.scavX - p.player.x) -- 556
		local scavNear = p.room.scavenger ~= nil and clamp01(1 - scavDist / 260) * ((p.scavState == "chase" or p.scavState == "turn") and 1 or 0.65) or 0 -- 557
		local pulse = underTable and scavNear > 0.1 and (0.5 + 0.5 * math.sin(self.time * (5.2 + scavNear * 3.8))) * scavNear or 0 -- 560
		washR = 10 -- 564
		washG = 18 -- 565
		washB = 30 -- 566
		washA = math.floor(30 + (underTable and 12 or 0) + 0.5) -- 567
		vigR = math.floor(6 + pulse * 20 + 0.5) -- 568
		vigG = 10 -- 569
		vigB = math.floor(18 - pulse * 4 + 0.5) -- 570
		vigA = math.floor(142 + (underTable and 34 or 0) + pulse * 26 + 0.5) -- 571
		vigSpanX = 0.2 + (underTable and 0.06 or 0) + pulse * 0.03 -- 572
		vigSpanY = 0.18 + (underTable and 0.06 or 0) + pulse * 0.025 -- 573
	elseif key == "forest" then -- 573
		local creekDawn = smoothstep(p.ox + 1140, p.ox + 1450, p.player.x) -- 575
		washR = math.floor(lerp(10, 42, creekDawn) + 0.5) -- 576
		washG = math.floor(lerp(24, 34, creekDawn) + 0.5) -- 577
		washB = math.floor(lerp(28, 48, creekDawn) + 0.5) -- 578
		washA = math.floor(lerp(26, 14, creekDawn) + 0.5) -- 579
		vigR = math.floor(lerp(7, 14, creekDawn) + 0.5) -- 580
		vigG = math.floor(lerp(14, 15, creekDawn) + 0.5) -- 581
		vigB = math.floor(lerp(18, 22, creekDawn) + 0.5) -- 582
		vigA = math.floor(lerp(140, 102, creekDawn) + 0.5) -- 583
		local shaftVis = 1 - creekDawn * 0.85 -- 586
		if shaftVis > 0.04 then -- 586
			local sway = math.sin(self.time * 0.45) * 18 * fxScale -- 588
			local aTop = math.floor(24 * shaftVis + 0.5) -- 589
			local cTop = Color(148, 192, 214, aTop) -- 590
			local cBot = Color(120, 168, 194, 0) -- 591
			fillGradQuad( -- 592
				glowDraw, -- 592
				w * 0.24 + sway, -- 593
				h, -- 593
				cTop, -- 593
				w * 0.34 + sway, -- 594
				h, -- 594
				cTop, -- 594
				w * 0.2 + sway, -- 595
				h * 0.12, -- 595
				cBot, -- 595
				w * 0.06 + sway, -- 596
				h * 0.12, -- 596
				cBot -- 596
			) -- 596
			fillGradQuad( -- 597
				glowDraw, -- 597
				w * 0.66 - sway * 0.7, -- 598
				h, -- 598
				cTop, -- 598
				w * 0.75 - sway * 0.7, -- 599
				h, -- 599
				cTop, -- 599
				w * 0.6 - sway * 0.7, -- 600
				h * 0.14, -- 600
				cBot, -- 600
				w * 0.47 - sway * 0.7, -- 601
				h * 0.14, -- 601
				cBot -- 601
			) -- 601
		end -- 601
		if creekDawn > 0.04 then -- 601
			fillRadialGlow( -- 606
				glowDraw, -- 607
				w * 0.76, -- 608
				h * 0.72, -- 609
				w * 0.48, -- 610
				h * 0.34, -- 611
				Color( -- 612
					238, -- 612
					198, -- 612
					146, -- 612
					math.floor(54 * creekDawn + 0.5) -- 612
				), -- 612
				Color(148, 162, 198, 0), -- 613
				16 -- 614
			) -- 614
		end -- 614
	elseif key == "tower" then -- 614
		local indoors = p.towerDoorOpen or p.phase == "tower-desk" or p.phase == "tower-given" or p.phase == "tower-end" -- 618
		local warmT = indoors and ((p.phase == "tower-given" or p.phase == "tower-end") and 1 or smoothstep(p.ox + 455, p.ox + 560, p.player.x)) or 0 -- 619
		washR = math.floor(lerp(16, 196, warmT) + 0.5) -- 622
		washG = math.floor(lerp(24, 144, warmT) + 0.5) -- 623
		washB = math.floor(lerp(38, 76, warmT) + 0.5) -- 624
		washA = math.floor(lerp(18, 16, warmT) + 0.5) -- 625
		vigR = math.floor(lerp(8, 22, warmT) + 0.5) -- 626
		vigG = math.floor(lerp(12, 14, warmT) + 0.5) -- 627
		vigB = math.floor(lerp(22, 10, warmT) + 0.5) -- 628
		vigA = math.floor(lerp(116, 86, warmT) + 0.5) -- 629
		if warmT > 0.1 then -- 629
			local flick = 0.93 + 0.07 * math.sin(self.time * 3.2) -- 632
			fillRadialGlow( -- 633
				glowDraw, -- 634
				w * 0.68, -- 635
				h * 0.56, -- 636
				w * 0.48, -- 637
				h * 0.46, -- 638
				Color( -- 639
					248, -- 639
					196, -- 639
					114, -- 639
					math.floor(36 * warmT * flick + 0.5) -- 639
				), -- 639
				Color(218, 142, 64, 0), -- 640
				16 -- 641
			) -- 641
		end -- 641
	end -- 641
	if washA > 1 then -- 641
		overlayDraw:drawRect( -- 648
			Rect(0, 0, w, h), -- 648
			Color(washR, washG, washB, washA) -- 648
		) -- 648
	end -- 648
	if rainAlpha > 0.04 then -- 648
		local ri = 0 -- 653
		do -- 653
			ri = 0 -- 654
			while ri < #self.rainPool do -- 654
				local drop = self.rainPool[ri + 1] -- 655
				local rx = drop.fx * w -- 656
				local ry = drop.fy * h -- 657
				local rLen = drop.len * fxScale -- 658
				local ra = math.floor(68 * drop.alpha * rainAlpha + 0.5) -- 659
				glowDraw:drawSegment( -- 660
					Vec2(rx, ry), -- 661
					Vec2(rx + rLen * 0.22, ry + rLen), -- 662
					0.85 * fxScale, -- 663
					Color(168, 194, 222, ra) -- 664
				) -- 664
				ri = ri + 1 -- 654
			end -- 654
		end -- 654
	end -- 654
	if vigA > 2 then -- 654
		self:drawVignette( -- 671
			overlayDraw, -- 671
			w, -- 671
			h, -- 671
			vigR, -- 671
			vigG, -- 671
			vigB, -- 671
			vigA, -- 671
			vigSpanX, -- 671
			vigSpanY -- 671
		) -- 671
	end -- 671
	self.lastVignette = clamp01(vigA / 200) -- 674
	self.lastWashAlpha = clamp01(washA / 255) -- 675
	self.lastRainIntensity = clamp01(rainAlpha) -- 676
end -- 338
function AtmosphereGradeSystem.prototype.drawVignette(self, draw, w, h, r, g, b, alpha, spanXFrac, spanYFrac) -- 679
	local edgeX = w * spanXFrac -- 690
	local edgeY = h * spanYFrac -- 691
	local cEdge = Color( -- 692
		r, -- 692
		g, -- 692
		b, -- 692
		math.min(220, alpha) -- 692
	) -- 692
	local cZero = Color(r, g, b, 0) -- 693
	fillHGradRect( -- 694
		draw, -- 694
		0, -- 694
		0, -- 694
		edgeX, -- 694
		h, -- 694
		cEdge, -- 694
		cZero -- 694
	) -- 694
	fillHGradRect( -- 695
		draw, -- 695
		w - edgeX, -- 695
		0, -- 695
		edgeX, -- 695
		h, -- 695
		cZero, -- 695
		cEdge -- 695
	) -- 695
	fillVGradRect( -- 696
		draw, -- 696
		0, -- 696
		0, -- 696
		w, -- 696
		edgeY, -- 696
		cEdge, -- 696
		cZero -- 696
	) -- 696
	fillVGradRect( -- 697
		draw, -- 697
		0, -- 697
		h - edgeY, -- 697
		w, -- 697
		edgeY, -- 697
		cZero, -- 697
		cEdge -- 697
	) -- 697
end -- 679
function AtmosphereGradeSystem.prototype.getDebugState(self) -- 700
	return { -- 701
		saturation = self.currentSat, -- 702
		targetSaturation = self.targetSat, -- 703
		postEffectActive = self.postEffectMounted, -- 704
		shaderSupported = self.shaderSupported, -- 705
		postEffectMode = self.postFxMode, -- 706
		vignetteStrength = self.lastVignette, -- 707
		washAlpha = self.lastWashAlpha, -- 708
		rainIntensity = self.lastRainIntensity, -- 709
		modeTag = self.modeTag -- 710
	} -- 710
end -- 700
return ____exports -- 700