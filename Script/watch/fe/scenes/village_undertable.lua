-- [ts]: village_undertable.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__ArraySetLength = ____lualib.__TS__ArraySetLength -- 1
local __TS__New = ____lualib.__TS__New -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 19
local Color = ____Dora.Color -- 19
local Vec2 = ____Dora.Vec2 -- 19
local ____lowpoly = require("Script.watch.fe.renderer.lowpoly") -- 24
local DIORAMA_TEX_CLIP = ____lowpoly.DIORAMA_TEX_CLIP -- 25
local LP_BUCKET = ____lowpoly.LP_BUCKET -- 26
local LowpolyScene = ____lowpoly.LowpolyScene -- 29
local MING_MATERIALS = ____lowpoly.MING_MATERIALS -- 30
local VILLAGE_UNDERTABLE_LIGHT = ____lowpoly.VILLAGE_UNDERTABLE_LIGHT -- 31
local clamp01 = ____lowpoly.clamp01 -- 32
local projectWorld3D = ____lowpoly.projectWorld3D -- 33
local ____theme = require("Script.watch.fe.theme") -- 37
local fillRadialGlow = ____theme.fillRadialGlow -- 40
local fillVGradRect = ____theme.fillVGradRect -- 41
local rgba = ____theme.rgba -- 42
local toColor = ____theme.toColor -- 43
local GRAVITY = 1000 -- 46
local BOTTLE_FLY_T = 0.62 -- 47
local CHILD_AUDIO_ROOT = "assets/audio/child/" -- 48
--- 空村铁盆世界坐标（位于拾荒者巡逻右侧、与硬砖 brickX=608 ± 34 清晰分离、完全在听觉半径 480 内）
____exports.VILLAGE_BASIN_OFFSET_X = 548 -- 51
____exports.VILLAGE_BASIN_HIT_RADIUS = 24 -- 52
____exports.VILLAGE_SURFACE_HIT_RADIUS = 34 -- 53
local MAT_CLAY_STOVE = { -- 96
	base = rgba(74, 68, 62, 255), -- 97
	edge = rgba(128, 120, 110, 110), -- 98
	minShade = 0.26, -- 99
	rimBoost = 0.16, -- 100
	bottomAo = 0.34, -- 101
	texture = DIORAMA_TEX_CLIP .. "ming_plaster", -- 102
	textureTint = rgba(168, 160, 148, 255), -- 103
	subdivX = 2, -- 104
	subdivY = 2 -- 105
} -- 105
local MAT_SOFT_EARTH = { -- 108
	base = rgba(66, 54, 43, 255), -- 109
	edge = rgba(96, 80, 64, 85), -- 110
	minShade = 0.32, -- 111
	rimBoost = 0.08, -- 112
	bottomAo = 0.24, -- 113
	texture = DIORAMA_TEX_CLIP .. "ming_plaster", -- 114
	textureTint = rgba(132, 112, 92, 255), -- 115
	subdivX = 2, -- 116
	subdivY = 2 -- 117
} -- 117
local MAT_HARD_BRICK = { -- 120
	base = rgba(126, 132, 142, 255), -- 121
	edge = rgba(220, 226, 234, 165), -- 122
	minShade = 0.36, -- 123
	rimBoost = 0.3, -- 124
	bottomAo = 0.22, -- 125
	texture = DIORAMA_TEX_CLIP .. "ming_brick", -- 126
	textureTint = rgba(228, 234, 242, 255), -- 127
	subdivX = 2, -- 128
	subdivY = 2 -- 129
} -- 129
local MAT_IRON_BASIN = { -- 132
	base = rgba(58, 66, 78, 255), -- 133
	edge = rgba(214, 224, 238, 185), -- 134
	minShade = 0.28, -- 135
	rimBoost = 0.38, -- 136
	bottomAo = 0.26, -- 137
	texture = DIORAMA_TEX_CLIP .. "ming_iron", -- 138
	textureTint = rgba(188, 198, 212, 255), -- 139
	subdivX = 2, -- 140
	subdivY = 2 -- 141
} -- 141
local MAT_TABLE_WOOD = { -- 144
	base = rgba(78, 56, 40, 255), -- 145
	edge = rgba(142, 110, 82, 120), -- 146
	minShade = 0.24, -- 147
	rimBoost = 0.18, -- 148
	bottomAo = 0.38, -- 149
	texture = DIORAMA_TEX_CLIP .. "ming_timber", -- 150
	textureTint = rgba(164, 140, 120, 255), -- 151
	subdivX = 3, -- 152
	subdivY = 2 -- 153
} -- 153
local MAT_CULVERT_STONE = { -- 156
	base = rgba(76, 84, 96, 255), -- 157
	edge = rgba(178, 194, 210, 155), -- 158
	minShade = 0.3, -- 159
	rimBoost = 0.28, -- 160
	bottomAo = 0.3, -- 161
	texture = DIORAMA_TEX_CLIP .. "ming_stone", -- 162
	textureTint = rgba(188, 198, 212, 255), -- 163
	subdivX = 2, -- 164
	subdivY = 2 -- 165
} -- 165
local function drawEllipseRing(draw, cx, cy, rx, ry, lineW, col, segs) -- 168
	if segs == nil then -- 168
		segs = 22 -- 176
	end -- 176
	local pts = {} -- 178
	local i = 0 -- 179
	do -- 179
		i = 0 -- 180
		while i < segs do -- 180
			local a = i / segs * math.pi * 2 -- 181
			pts[#pts + 1] = Vec2( -- 182
				cx + math.cos(a) * rx, -- 182
				cy + math.sin(a) * ry -- 182
			) -- 182
			i = i + 1 -- 180
		end -- 180
	end -- 180
	draw:drawPolygon( -- 184
		pts, -- 184
		Color(0, 0, 0, 0), -- 184
		lineW, -- 184
		col -- 184
	) -- 184
end -- 168
local function drawUiQuad(uiDraw, p0, p1, p2, p3, cBot, cTop, invScale, edgeCol, edgeW) -- 187
	if edgeW == nil then -- 187
		edgeW = 0 -- 197
	end -- 197
	local v0 = Vec2(p0.x * invScale, p0.y * invScale) -- 199
	local v1 = Vec2(p1.x * invScale, p1.y * invScale) -- 200
	local v2 = Vec2(p2.x * invScale, p2.y * invScale) -- 201
	local v3 = Vec2(p3.x * invScale, p3.y * invScale) -- 202
	uiDraw:drawVertices({{v0, cBot}, {v1, cBot}, {v2, cTop}}) -- 203
	uiDraw:drawVertices({{v0, cBot}, {v2, cTop}, {v3, cTop}}) -- 208
	if edgeCol ~= nil and edgeW > 0 then -- 208
		local half = edgeW * 0.5 -- 214
		uiDraw:drawSegment(v0, v1, half, edgeCol) -- 215
		uiDraw:drawSegment(v1, v2, half, edgeCol) -- 216
		uiDraw:drawSegment(v2, v3, half, edgeCol) -- 217
		uiDraw:drawSegment(v3, v0, half, edgeCol) -- 218
	end -- 218
end -- 187
____exports.VillageUndertableScene = __TS__Class() -- 222
local VillageUndertableScene = ____exports.VillageUndertableScene -- 222
VillageUndertableScene.name = "VillageUndertableScene" -- 222
function VillageUndertableScene.prototype.____constructor(self) -- 222
	self.animTime = 0 -- 223
	self.active = false -- 224
	self.underTableFocus = 0 -- 225
	self.lastSurface = "" -- 226
	self.lastLandX = -1 -- 227
	self.brickHits = 0 -- 228
	self.ironHits = 0 -- 229
	self.softHits = 0 -- 230
	self.basinShakeTimer = 0 -- 233
	self.basinShakeMax = 1.15 -- 234
	self.basinShakeAngle = 0 -- 235
	self.shoeToePauseTimer = 0 -- 238
	self.shoeTurnBlend = 1 -- 239
	self.shoeFacing = -1 -- 240
	self.prevScavState = "patrol" -- 241
	self.prevScavX = 0 -- 242
	self.scavStridePhase = 0 -- 243
	self.shards = {} -- 245
	self.rings = {} -- 246
	self.rng = 7321 -- 247
	self.proj = { -- 249
		morph = 1, -- 250
		focal = 390, -- 251
		vpFracX = 0.54, -- 252
		vpFracY = 0.44, -- 253
		vpOffsetX = 0, -- 254
		vpOffsetY = 0, -- 255
		baseDepth = 0 -- 256
	} -- 256
end -- 222
function VillageUndertableScene.prototype.reset(self) -- 259
	self.animTime = 0 -- 260
	self.active = false -- 261
	self.underTableFocus = 0 -- 262
	self.lastSurface = "" -- 263
	self.lastLandX = -1 -- 264
	self.brickHits = 0 -- 265
	self.ironHits = 0 -- 266
	self.softHits = 0 -- 267
	self.basinShakeTimer = 0 -- 268
	self.basinShakeAngle = 0 -- 269
	self.shoeToePauseTimer = 0 -- 270
	self.shoeTurnBlend = 1 -- 271
	self.shoeFacing = -1 -- 272
	self.prevScavState = "patrol" -- 273
	self.prevScavX = 0 -- 274
	self.scavStridePhase = 0 -- 275
	self.shards = {} -- 276
	self.rings = {} -- 277
end -- 259
function VillageUndertableScene.prototype.rand(self) -- 280
	self.rng = (self.rng * 1664525 + 1013904223) % 4294967296 -- 281
	return self.rng / 4294967296 -- 282
end -- 280
function VillageUndertableScene.prototype.getProjection(self) -- 285
	return self.proj -- 286
end -- 285
function VillageUndertableScene.prototype.getBasinWorldX(self, p) -- 289
	return p.ox + ____exports.VILLAGE_BASIN_OFFSET_X -- 290
end -- 289
function VillageUndertableScene.prototype.getBrickWorldX(self, p) -- 293
	return p.room.brickX or p.ox + 608 -- 294
end -- 293
function VillageUndertableScene.prototype.getSoftWorldX(self, p) -- 297
	return p.room.softX or p.ox + 272 -- 298
end -- 297
function VillageUndertableScene.prototype.getCulvertWorldX(self, p) -- 301
	return p.ox + 600 -- 303
end -- 301
function VillageUndertableScene.prototype.classifyLandingSurface(self, p, x, explicitSurface) -- 307
	if explicitSurface == "iron" or explicitSurface == "basin" then -- 307
		return "iron" -- 309
	end -- 309
	if explicitSurface == "soft" or explicitSurface == "dirt" then -- 309
		return "soft" -- 312
	end -- 312
	if explicitSurface == "brick" then -- 312
		return "brick" -- 315
	end -- 315
	local basinX = self:getBasinWorldX(p) -- 317
	if math.abs(x - basinX) <= ____exports.VILLAGE_BASIN_HIT_RADIUS then -- 317
		return "iron" -- 319
	end -- 319
	local softX = self:getSoftWorldX(p) -- 321
	if math.abs(x - softX) <= ____exports.VILLAGE_SURFACE_HIT_RADIUS then -- 321
		return "soft" -- 323
	end -- 323
	return "brick" -- 325
end -- 307
function VillageUndertableScene.prototype.getDebugState(self, p) -- 328
	return { -- 329
		active = self.active, -- 330
		basinWorldX = p ~= nil and self:getBasinWorldX(p) or ____exports.VILLAGE_BASIN_OFFSET_X, -- 331
		brickWorldX = p ~= nil and self:getBrickWorldX(p) or 608, -- 332
		softWorldX = p ~= nil and self:getSoftWorldX(p) or 272, -- 333
		culvertWorldX = p ~= nil and self:getCulvertWorldX(p) or 440, -- 334
		lastSurface = self.lastSurface, -- 335
		brickHits = self.brickHits, -- 336
		ironHits = self.ironHits, -- 337
		softHits = self.softHits, -- 338
		basinShakeTimer = self.basinShakeTimer, -- 339
		basinShakeAngle = self.basinShakeAngle, -- 340
		shoeToePauseTimer = self.shoeToePauseTimer, -- 341
		shoeFacing = self.shoeFacing, -- 342
		scavTargetX = p ~= nil and p.scavTargetX or 0, -- 343
		underTableFocus = self.underTableFocus, -- 344
		lastLandX = self.lastLandX -- 345
	} -- 345
end -- 328
function VillageUndertableScene.prototype.update(self, ctx) -- 349
	local p = ctx.p -- 350
	self.active = true -- 351
	local arch = p.room.arch -- 354
	local nearTable = p.player.x >= arch.x0 - 80 and p.player.x <= arch.x1 + 30 -- 355
	local targetFocus = (p.player.crouch or nearTable) and 1 or 0.72 -- 356
	if not ctx.paused and ctx.worldDt > 0 then -- 356
		local dt = ctx.worldDt -- 358
		self.animTime = self.animTime + dt -- 359
		self.underTableFocus = self.underTableFocus + (targetFocus - self.underTableFocus) * math.min(1, dt * 4.5) -- 360
		if self.basinShakeTimer > 0 then -- 360
			self.basinShakeTimer = math.max(0, self.basinShakeTimer - dt) -- 364
			local elapsed = self.basinShakeMax - self.basinShakeTimer -- 365
			self.basinShakeAngle = math.sin(elapsed * 38) * math.exp(-elapsed * 3.1) * 0.24 -- 366
		else -- 366
			self.basinShakeAngle = 0 -- 368
		end -- 368
		if self.shoeToePauseTimer > 0 then -- 368
			self.shoeToePauseTimer = math.max(0, self.shoeToePauseTimer - dt) -- 373
		end -- 373
		local scavDx = p.scavX - self.prevScavX -- 375
		if math.abs(scavDx) > 0.02 then -- 375
			self.scavStridePhase = self.scavStridePhase + math.abs(scavDx) * 0.16 -- 377
		elseif p.scavState == "patrol" or p.scavState == "walk" or p.scavState == "back" or p.scavState == "chase" then -- 377
			self.scavStridePhase = self.scavStridePhase + dt * (p.scavState == "chase" and 11.5 or 6.2) -- 379
		end -- 379
		self.prevScavX = p.scavX -- 381
		local desiredFacing = self:computeDesiredShoeFacing(p) -- 384
		if self.shoeToePauseTimer <= 0 then -- 384
			self.shoeFacing = desiredFacing -- 386
			self.shoeTurnBlend = math.min(1, self.shoeTurnBlend + dt * 6) -- 387
		end -- 387
		local i = 0 -- 391
		do -- 391
			i = 0 -- 392
			while i < #ctx.events.rawEvents do -- 392
				local ev = ctx.events.rawEvents[i + 1] -- 393
				if ev.name == "bottleLanded" then -- 393
					self:onBottleLanded(ctx, ev) -- 395
				end -- 395
				i = i + 1 -- 392
			end -- 392
		end -- 392
		if p.scavState == "turn" and self.prevScavState ~= "turn" then -- 392
			if self.lastSurface == "brick" and self.shoeToePauseTimer <= 0 then -- 392
				self.shoeToePauseTimer = 0.14 -- 402
			end -- 402
		end -- 402
		self.prevScavState = p.scavState -- 405
		local w = 0 -- 408
		do -- 408
			i = 0 -- 409
			while i < #self.shards do -- 409
				local sp = self.shards[i + 1] -- 410
				sp.life = sp.life - dt -- 411
				if sp.life > 0 then -- 411
					sp.vy = sp.vy - (sp.kind == "soft" and 180 or 420) * dt -- 413
					sp.x = sp.x + sp.vx * dt -- 414
					sp.y = sp.y + sp.vy * dt -- 415
					if sp.y < 0 then -- 415
						sp.y = 0 -- 417
						sp.vy = -sp.vy * 0.28 -- 418
						sp.vx = sp.vx * 0.62 -- 419
					end -- 419
					self.shards[w + 1] = sp -- 421
					w = w + 1 -- 422
				end -- 422
				i = i + 1 -- 409
			end -- 409
		end -- 409
		__TS__ArraySetLength(self.shards, w) -- 409
		w = 0 -- 428
		do -- 428
			i = 0 -- 429
			while i < #self.rings do -- 429
				local rg = self.rings[i + 1] -- 430
				rg.age = rg.age + dt -- 431
				if rg.age < rg.duration then -- 431
					self.rings[w + 1] = rg -- 433
					w = w + 1 -- 434
				end -- 434
				i = i + 1 -- 429
			end -- 429
		end -- 429
		__TS__ArraySetLength(self.rings, w) -- 429
		ctx.audio:playLoop( -- 440
			"fe04_village_night", -- 440
			"ambience", -- 440
			CHILD_AUDIO_ROOT .. "village_night_loop.ogg", -- 440
			0.24, -- 440
			p.ticks -- 440
		) -- 440
	elseif self.underTableFocus == 0 then -- 440
		self.underTableFocus = targetFocus -- 442
	end -- 442
	if ctx.cam.projection == nil then -- 442
		local focusAnchorX = math.max( -- 447
			p.ox + 305, -- 447
			math.min(p.ox + 455, p.ox + 355 + (p.player.x - (p.ox + 320)) * 0.28) -- 447
		) -- 447
		local zoom = 1.04 + (1 - self.underTableFocus) * 0.04 -- 448
		ctx.cam:setAnchorLock({ -- 449
			footWorldX = focusAnchorX, -- 450
			footWorldY = 0, -- 451
			footDepth = 0, -- 452
			thresholdWorldX = p.ox + 440, -- 453
			screenFootFracX = 0.5, -- 454
			screenFootFracY = 0.235, -- 455
			zoomOverride = zoom -- 456
		}) -- 456
	else -- 456
		ctx.cam:setAnchorLock(nil) -- 459
	end -- 459
	self.proj = { -- 462
		morph = 1, -- 463
		focal = 390, -- 464
		vpFracX = 0.54, -- 465
		vpFracY = 0.43 - self.underTableFocus * 0.03, -- 466
		vpOffsetX = math.sin(self.animTime * 0.65) * 1.4, -- 467
		vpOffsetY = math.cos(self.animTime * 0.85) * 1, -- 468
		baseDepth = 0 -- 469
	} -- 469
end -- 349
function VillageUndertableScene.prototype.computeDesiredShoeFacing(self, p) -- 473
	if p.scavState == "chase" then -- 473
		return p.player.x >= p.scavX and 1 or -1 -- 475
	end -- 475
	if p.scavState == "turn" or p.scavState == "walk" or p.scavState == "stall" then -- 475
		if math.abs(p.scavTargetX - p.scavX) > 2 then -- 475
			return p.scavTargetX >= p.scavX and 1 or -1 -- 479
		end -- 479
	end -- 479
	if p.scavState == "back" and p.room.scavenger ~= nil then -- 479
		local home = math.max( -- 483
			p.room.scavenger.x0, -- 483
			math.min(p.room.scavenger.x1, p.scavX) -- 483
		) -- 483
		if math.abs(home - p.scavX) > 2 then -- 483
			return home > p.scavX and 1 or -1 -- 485
		end -- 485
	end -- 485
	return p.scavDir >= 0 and 1 or -1 -- 488
end -- 473
function VillageUndertableScene.prototype.onBottleLanded(self, ctx, ev) -- 491
	local p = ctx.p -- 492
	local x = type(ev.data.x) == "number" and ev.data.x or p.bottleLandX -- 493
	local y = type(ev.data.y) == "number" and ev.data.y or math.max(0, p.bottleLandY) -- 494
	local explicitSurface = type(ev.data.surface) == "string" and ev.data.surface or nil -- 495
	local surface = self:classifyLandingSurface(p, x, explicitSurface) -- 496
	self.lastSurface = surface -- 498
	self.lastLandX = x -- 499
	if surface == "iron" then -- 499
		self.ironHits = self.ironHits + 1 -- 502
		self.basinShakeTimer = self.basinShakeMax -- 503
		self.shoeToePauseTimer = 0 -- 504
		self.shoeTurnBlend = 0.25 -- 505
		local bx = self:getBasinWorldX(p) -- 506
		local ____self_rings_0 = self.rings -- 506
		____self_rings_0[#____self_rings_0 + 1] = { -- 508
			x = bx, -- 508
			y = 12, -- 508
			age = 0, -- 508
			duration = 1.05, -- 508
			maxRadius = 84, -- 508
			kind = "iron" -- 508
		} -- 508
		local ____self_rings_1 = self.rings -- 508
		____self_rings_1[#____self_rings_1 + 1] = { -- 509
			x = bx, -- 509
			y = 12, -- 509
			age = -0.14, -- 509
			duration = 1.2, -- 509
			maxRadius = 112, -- 509
			kind = "iron" -- 509
		} -- 509
		local ____self_rings_2 = self.rings -- 509
		____self_rings_2[#____self_rings_2 + 1] = { -- 510
			x = bx, -- 510
			y = 12, -- 510
			age = -0.28, -- 510
			duration = 1.32, -- 510
			maxRadius = 136, -- 510
			kind = "iron" -- 510
		} -- 510
		self:spawnShards(bx, 12, "iron", 7) -- 511
		local key = (((("fe04:village:iron_ring:" .. tostring(ctx.events.roomSessionId)) .. ":") .. tostring(ev.tick)) .. ":") .. tostring(ev.seq) -- 514
		ctx.audio:playOnce( -- 515
			key, -- 516
			"sfx", -- 517
			CHILD_AUDIO_ROOT .. "bottle_iron_ring.wav", -- 518
			0.82, -- 519
			"fe04:bottle:iron_ring", -- 520
			ev.tick, -- 521
			ev.seq -- 522
		) -- 522
	elseif surface == "brick" then -- 522
		self.brickHits = self.brickHits + 1 -- 525
		self.shoeToePauseTimer = 0.14 -- 527
		local ____self_rings_3 = self.rings -- 527
		____self_rings_3[#____self_rings_3 + 1] = { -- 528
			x = x, -- 528
			y = math.max(2, y), -- 528
			age = 0, -- 528
			duration = 0.44, -- 528
			maxRadius = 58, -- 528
			kind = "brick" -- 528
		} -- 528
		self:spawnShards( -- 529
			x, -- 529
			math.max(2, y), -- 529
			"brick", -- 529
			9 -- 529
		) -- 529
	else -- 529
		self.softHits = self.softHits + 1 -- 531
		local ____self_rings_4 = self.rings -- 531
		____self_rings_4[#____self_rings_4 + 1] = { -- 532
			x = x, -- 532
			y = math.max(2, y), -- 532
			age = 0, -- 532
			duration = 0.36, -- 532
			maxRadius = 24, -- 532
			kind = "soft" -- 532
		} -- 532
		self:spawnShards( -- 533
			x, -- 533
			math.max(2, y), -- 533
			"soft", -- 533
			6 -- 533
		) -- 533
		local audioKey = ((((((("r" .. tostring(ctx.events.roomSessionId)) .. ":cp") .. tostring(ctx.events.checkpoint)) .. ":t") .. tostring(ev.tick)) .. ":s") .. tostring(ev.seq)) .. ":bottleLanded" -- 536
		if not ctx.audio:hasPlayed(audioKey) then -- 536
			local key = (((("fe04:village:soft_thud:" .. tostring(ctx.events.roomSessionId)) .. ":") .. tostring(ev.tick)) .. ":") .. tostring(ev.seq) -- 538
			ctx.audio:playOnce( -- 539
				key, -- 540
				"sfx", -- 541
				CHILD_AUDIO_ROOT .. "bottle_soft.wav", -- 542
				0.76, -- 543
				"fe04:bottle:soft_thud", -- 544
				ev.tick, -- 545
				ev.seq -- 546
			) -- 546
		end -- 546
	end -- 546
end -- 491
function VillageUndertableScene.prototype.spawnShards(self, x, y, kind, count) -- 552
	local i = 0 -- 553
	do -- 553
		i = 0 -- 554
		while i < count do -- 554
			local ang = (0.18 + self:rand() * 0.64) * math.pi -- 555
			local spd = (kind == "soft" and 28 or 65) + self:rand() * (kind == "soft" and 36 or 95) -- 556
			local ____self_shards_5 = self.shards -- 556
			____self_shards_5[#____self_shards_5 + 1] = { -- 557
				x = x + (self:rand() - 0.5) * 10, -- 558
				y = y + 2, -- 559
				vx = math.cos(ang) * spd * (self:rand() > 0.5 and 1 or -1), -- 560
				vy = math.sin(ang) * spd, -- 561
				size = kind == "soft" and 2.2 + self:rand() * 2.4 or 1.8 + self:rand() * 2.2, -- 562
				life = (kind == "soft" and 0.34 or 0.48) + self:rand() * 0.22, -- 563
				maxLife = 0.65, -- 564
				kind = kind -- 565
			} -- 565
			i = i + 1 -- 554
		end -- 554
	end -- 554
end -- 552
function VillageUndertableScene.prototype.triggerRehearsalImpact(self, ctx, surface) -- 571
	local p = ctx.p -- 572
	local x = surface == "iron" and self:getBasinWorldX(p) or (surface == "soft" and self:getSoftWorldX(p) or self:getBrickWorldX(p)) -- 573
	self:onBottleLanded(ctx, {seq = 9000 + self.brickHits + self.ironHits + self.softHits, tick = p.ticks, name = "bottleLanded", data = {x = x, y = 0, surface = surface, heard = true}}) -- 576
end -- 571
function VillageUndertableScene.prototype.drawBackdrop(self, bgDraw, bgGlow, _backdropArt, ctx) -- 584
	local p = ctx.p -- 590
	local cam = ctx.cam -- 591
	local w = cam.viewW -- 592
	local h = cam.viewH -- 593
	local splitY = h * 0.5 -- 596
	fillVGradRect( -- 597
		bgDraw, -- 597
		0, -- 597
		splitY, -- 597
		w, -- 597
		h - splitY, -- 597
		Color(14, 18, 26, 255), -- 597
		Color(7, 9, 15, 255) -- 597
	) -- 597
	fillVGradRect( -- 598
		bgDraw, -- 598
		0, -- 598
		0, -- 598
		w, -- 598
		splitY, -- 598
		Color(24, 28, 38, 255), -- 598
		Color(14, 18, 26, 255) -- 598
	) -- 598
	local scene = __TS__New(LowpolyScene, cam, self.proj, VILLAGE_UNDERTABLE_LIGHT) -- 600
	local ox = p.ox -- 601
	scene:addDistantRidge( -- 604
		{ -- 605
			{x = ox - 140, y = 120}, -- 606
			{x = ox + 120, y = 162}, -- 607
			{x = ox + 360, y = 138}, -- 608
			{x = ox + 590, y = 176}, -- 609
			{x = ox + 860, y = 132} -- 610
		}, -- 610
		-20, -- 610
		420, -- 613
		MING_MATERIALS.distantHill, -- 614
		{bucket = LP_BUCKET.BACKDROP} -- 615
	) -- 615
	scene:addCutout3D( -- 619
		"assets/art/diorama_cutouts.clip|ming_eave_ruin", -- 620
		ox + 575, -- 621
		18, -- 622
		218, -- 623
		238, -- 624
		156, -- 625
		{ -- 626
			bucket = LP_BUCKET.BACKDROP, -- 627
			anchorX = 0.5, -- 628
			anchorY = 0, -- 629
			color = rgba(112, 126, 144, 255), -- 630
			opacity = 0.9, -- 631
			sortBias = 0.04 -- 632
		} -- 632
	) -- 632
	scene:addCutout3D( -- 635
		"assets/art/diorama_cutouts.clip|north_tower_distant", -- 636
		ox + 668, -- 637
		46, -- 638
		405, -- 639
		108, -- 640
		138, -- 641
		{ -- 642
			bucket = LP_BUCKET.BACKDROP, -- 643
			anchorX = 0.5, -- 644
			anchorY = 0, -- 645
			color = rgba(132, 146, 168, 255), -- 646
			opacity = 0.88, -- 647
			sortBias = 0.06 -- 648
		} -- 648
	) -- 648
	scene:addBox({ -- 653
		x0 = ox - 60, -- 654
		x1 = ox + 436, -- 655
		y0 = 0, -- 656
		y1 = 196, -- 657
		z0 = 112, -- 658
		z1 = 152, -- 659
		material = MING_MATERIALS.mingBrickDark, -- 660
		bucket = LP_BUCKET.BACKDROP, -- 661
		edgeWidth = 0.6 -- 662
	}) -- 662
	scene:addBox({ -- 666
		x0 = ox + 150, -- 667
		x1 = ox + 258, -- 668
		y0 = 0, -- 669
		y1 = 42, -- 670
		z0 = 76, -- 671
		z1 = 112, -- 672
		material = MAT_CLAY_STOVE, -- 673
		bucket = LP_BUCKET.MIDGROUND, -- 674
		highlightTopEdge = true -- 675
	}) -- 675
	scene:addBox({ -- 677
		x0 = ox + 178, -- 678
		x1 = ox + 228, -- 679
		y0 = 42, -- 680
		y1 = 156, -- 681
		z0 = 94, -- 682
		z1 = 114, -- 683
		material = MAT_CLAY_STOVE, -- 684
		bucket = LP_BUCKET.MIDGROUND, -- 685
		edgeWidth = 0.5 -- 686
	}) -- 686
	scene:addBox({ -- 690
		x0 = ox + 486, -- 691
		x1 = ox + 536, -- 692
		y0 = 0, -- 693
		y1 = 34, -- 694
		z0 = 126, -- 695
		z1 = 162, -- 696
		material = MING_MATERIALS.mingStoneStep, -- 697
		bucket = LP_BUCKET.MIDGROUND, -- 698
		highlightTopEdge = true -- 699
	}) -- 699
	scene:addFogBand( -- 703
		ox - 120, -- 703
		ox + 840, -- 703
		-10, -- 703
		140, -- 703
		260, -- 703
		rgba(24, 30, 42, 255), -- 703
		0.62, -- 703
		0.05, -- 703
		{bucket = LP_BUCKET.BACKDROP} -- 703
	) -- 703
	scene:flush(bgDraw, bgGlow, ctx.dioramaBg) -- 707
	local mx = w * 0.8 -- 710
	local my = h * 0.84 -- 711
	fillRadialGlow( -- 712
		bgGlow, -- 712
		mx, -- 712
		my, -- 712
		96, -- 712
		96, -- 712
		Color(188, 206, 224, 24), -- 712
		Color(24, 32, 46, 0), -- 712
		16 -- 712
	) -- 712
	bgDraw:drawCircle( -- 713
		Vec2(mx, my), -- 713
		14, -- 713
		Color(214, 224, 236, 130) -- 713
	) -- 713
	local towerPt = projectWorld3D( -- 716
		ox + 668, -- 716
		152, -- 716
		410, -- 716
		cam, -- 716
		self.proj -- 716
	) -- 716
	fillRadialGlow( -- 717
		bgGlow, -- 717
		towerPt.x, -- 717
		towerPt.y, -- 717
		20, -- 717
		20, -- 717
		Color(238, 198, 132, 54), -- 717
		Color(238, 198, 132, 0), -- 717
		12 -- 717
	) -- 717
	bgGlow:drawDot( -- 718
		Vec2(towerPt.x, towerPt.y), -- 718
		2, -- 718
		Color(252, 232, 186, 185) -- 718
	) -- 718
	return true -- 720
end -- 584
function VillageUndertableScene.prototype.drawWorld(self, fgDraw, fgGlow, _worldArt, ctx) -- 723
	local p = ctx.p -- 729
	local cam = ctx.cam -- 730
	local ox = p.ox -- 731
	local scene = __TS__New(LowpolyScene, cam, self.proj, VILLAGE_UNDERTABLE_LIGHT) -- 732
	scene:addBox({ -- 735
		x0 = ox - 40, -- 736
		x1 = ox + 436, -- 737
		y0 = -52, -- 738
		y1 = 0, -- 739
		z0 = -32, -- 740
		z1 = 112, -- 741
		material = MING_MATERIALS.mingTimberDark, -- 742
		bucket = LP_BUCKET.MIDGROUND, -- 743
		highlightTopEdge = true, -- 744
		edgeWidth = 0.7 -- 745
	}) -- 745
	scene:addBox({ -- 747
		x0 = ox + 436, -- 748
		x1 = ox + 760, -- 749
		y0 = -52, -- 750
		y1 = 0, -- 751
		z0 = -32, -- 752
		z1 = 126, -- 753
		material = MING_MATERIALS.mingBrickDark, -- 754
		bucket = LP_BUCKET.MIDGROUND, -- 755
		highlightTopEdge = true, -- 756
		edgeWidth = 0.8 -- 757
	}) -- 757
	scene:addBeveledFrame( -- 761
		ox + 416, -- 761
		ox + 462, -- 761
		0, -- 761
		128, -- 761
		16, -- 761
		22, -- 761
		16, -- 761
		112, -- 761
		MING_MATERIALS.mingTimberDark, -- 761
		{ -- 761
			bucket = LP_BUCKET.MIDGROUND, -- 762
			innerRimLight = rgba(206, 214, 222, 255), -- 763
			innerRimStrength = 0.42 -- 764
		} -- 764
	) -- 764
	scene:addBox({ -- 768
		x0 = ox + 96, -- 769
		x1 = ox + 101, -- 770
		y0 = 0, -- 771
		y1 = 52, -- 772
		z0 = -6, -- 773
		z1 = 24, -- 774
		material = MAT_TABLE_WOOD, -- 775
		bucket = LP_BUCKET.WALK_DECK, -- 776
		edgeWidth = 0.8 -- 777
	}) -- 777
	scene:addBox({ -- 779
		x0 = ox + 123, -- 780
		x1 = ox + 128, -- 781
		y0 = 0, -- 782
		y1 = 52, -- 783
		z0 = -6, -- 784
		z1 = 24, -- 785
		material = MAT_TABLE_WOOD, -- 786
		bucket = LP_BUCKET.WALK_DECK, -- 787
		edgeWidth = 0.8 -- 788
	}) -- 788
	scene:addBox({ -- 790
		x0 = ox + 95, -- 791
		x1 = ox + 129, -- 792
		y0 = 24, -- 793
		y1 = 28, -- 794
		z0 = -8, -- 795
		z1 = 26, -- 796
		material = MING_MATERIALS.mingTimber, -- 797
		bucket = LP_BUCKET.WALK_DECK, -- 798
		sortBias = 0.05 -- 799
	}) -- 799
	scene:addBox({ -- 801
		x0 = ox + 94, -- 802
		x1 = ox + 130, -- 803
		y0 = 48, -- 804
		y1 = 52, -- 805
		z0 = -8, -- 806
		z1 = 26, -- 807
		material = MING_MATERIALS.mingTimber, -- 808
		bucket = LP_BUCKET.WALK_DECK, -- 809
		highlightTopEdge = true, -- 810
		sortBias = 0.06 -- 811
	}) -- 811
	scene:addBox({ -- 814
		x0 = ox + 672, -- 815
		x1 = ox + 720, -- 816
		y0 = 0, -- 817
		y1 = 96, -- 818
		z0 = -14, -- 819
		z1 = 96, -- 820
		material = MING_MATERIALS.mingBrick, -- 821
		bucket = LP_BUCKET.MIDGROUND, -- 822
		highlightTopEdge = true, -- 823
		edgeWidth = 0.9 -- 824
	}) -- 824
	scene:addBox({ -- 826
		x0 = ox + 666, -- 827
		x1 = ox + 726, -- 828
		y0 = 96, -- 829
		y1 = 106, -- 830
		z0 = -18, -- 831
		z1 = 100, -- 832
		material = MING_MATERIALS.mingTile, -- 833
		bucket = LP_BUCKET.MIDGROUND, -- 834
		sortBias = 0.08 -- 835
	}) -- 835
	local arch = p.room.arch -- 840
	scene:addBox({ -- 842
		x0 = arch.x0 - 1, -- 843
		x1 = arch.x0 + 7, -- 844
		y0 = 0, -- 845
		y1 = arch.h, -- 846
		z0 = 12, -- 847
		z1 = 22, -- 848
		material = MAT_TABLE_WOOD, -- 849
		bucket = LP_BUCKET.MIDGROUND, -- 850
		edgeWidth = 0.8 -- 851
	}) -- 851
	scene:addBox({ -- 853
		x0 = arch.x1 - 7, -- 854
		x1 = arch.x1 + 1, -- 855
		y0 = 0, -- 856
		y1 = arch.h, -- 857
		z0 = 12, -- 858
		z1 = 22, -- 859
		material = MAT_TABLE_WOOD, -- 860
		bucket = LP_BUCKET.MIDGROUND, -- 861
		edgeWidth = 0.8 -- 862
	}) -- 862
	scene:addBox({ -- 865
		x0 = arch.x0 + 7, -- 866
		x1 = arch.x1 - 7, -- 867
		y0 = arch.h - 5, -- 868
		y1 = arch.h, -- 869
		z0 = 14, -- 870
		z1 = 20, -- 871
		material = MAT_TABLE_WOOD, -- 872
		bucket = LP_BUCKET.MIDGROUND, -- 873
		edgeWidth = 0.6 -- 874
	}) -- 874
	scene:addBox({ -- 877
		x0 = arch.x0 - 8, -- 878
		x1 = arch.x1 + 8, -- 879
		y0 = arch.h, -- 880
		y1 = arch.h + 8, -- 881
		z0 = 4, -- 882
		z1 = 28, -- 883
		material = MAT_TABLE_WOOD, -- 884
		bucket = LP_BUCKET.WALK_DECK, -- 885
		highlightTopEdge = true, -- 886
		edgeWidth = 0.8 -- 887
	}) -- 887
	local culvertX = self:getCulvertWorldX(p) -- 891
	self:buildCulvertEntrance(scene, culvertX) -- 892
	local softX = self:getSoftWorldX(p) -- 896
	self:buildSoftDirtPatch(scene, softX) -- 897
	local brickX = self:getBrickWorldX(p) -- 900
	self:buildHardBrickPatch(scene, brickX) -- 901
	local basinX = self:getBasinWorldX(p) -- 904
	self:buildIronBasin(scene, basinX) -- 905
	scene:addLightShaft( -- 908
		ox + 570, -- 909
		ox + 710, -- 909
		290, -- 909
		ox + 446, -- 910
		ox + 642, -- 910
		0, -- 910
		24, -- 911
		rgba(218, 226, 218, 255), -- 912
		0.13, -- 913
		0.04 -- 914
	) -- 914
	scene:addContactShadow( -- 918
		p.player.x, -- 918
		p.player.y, -- 918
		14, -- 918
		10, -- 918
		0.8, -- 918
		{bucket = LP_BUCKET.PROP, sortBias = 0.4} -- 918
	) -- 918
	if p.room.scavenger ~= nil then -- 918
		scene:addContactShadow( -- 920
			p.scavX, -- 920
			p.room.scavenger.y, -- 920
			19, -- 920
			13, -- 920
			0.84, -- 920
			{bucket = LP_BUCKET.PROP, sortBias = 0.42} -- 920
		) -- 920
	end -- 920
	scene:flush(fgDraw, fgGlow, ctx.dioramaWorld) -- 923
	self:drawSurfaceReadabilityDetails( -- 926
		fgDraw, -- 926
		fgGlow, -- 926
		p, -- 926
		cam, -- 926
		softX, -- 926
		culvertX, -- 926
		basinX, -- 926
		brickX -- 926
	) -- 926
	return true -- 928
end -- 723
function VillageUndertableScene.prototype.buildCulvertEntrance(self, scene, cx) -- 931
	scene:addBox({ -- 933
		x0 = cx - 18, -- 934
		x1 = cx + 18, -- 935
		y0 = -12, -- 936
		y1 = 2, -- 937
		z0 = -6, -- 938
		z1 = 42, -- 939
		material = MAT_CULVERT_STONE, -- 940
		bucket = LP_BUCKET.WALK_DECK, -- 941
		highlightTopEdge = true, -- 942
		edgeWidth = 0.8 -- 943
	}) -- 943
	scene:addCutout3D( -- 946
		"assets/art/diorama_cutouts.clip|culvert_arch", -- 947
		cx, -- 948
		0, -- 949
		20, -- 950
		46, -- 951
		33, -- 952
		{ -- 953
			bucket = LP_BUCKET.MIDGROUND, -- 954
			anchorX = 0.5, -- 955
			anchorY = 0, -- 956
			color = rgba(182, 198, 214, 255), -- 957
			opacity = 0.98, -- 958
			sortBias = 0.32 -- 959
		} -- 959
	) -- 959
end -- 931
function VillageUndertableScene.prototype.buildSoftDirtPatch(self, scene, softX) -- 964
	scene:addBox({ -- 965
		x0 = softX - 24, -- 966
		x1 = softX + 24, -- 967
		y0 = -4, -- 968
		y1 = 1.5, -- 969
		z0 = -16, -- 970
		z1 = 28, -- 971
		material = MAT_SOFT_EARTH, -- 972
		bucket = LP_BUCKET.WALK_DECK, -- 973
		sortBias = 0.15, -- 974
		edgeWidth = 0.4 -- 975
	}) -- 975
end -- 964
function VillageUndertableScene.prototype.buildHardBrickPatch(self, scene, brickX) -- 979
	local col = 0 -- 981
	do -- 981
		col = 0 -- 982
		while col < 3 do -- 982
			local bx0 = brickX - 24 + col * 16 -- 983
			local bx1 = bx0 + 14.5 -- 984
			scene:addBox({ -- 985
				x0 = bx0, -- 986
				x1 = bx1, -- 987
				y0 = -4, -- 988
				y1 = 3.2, -- 989
				z0 = -14, -- 990
				z1 = 6, -- 991
				material = MAT_HARD_BRICK, -- 992
				bucket = LP_BUCKET.WALK_DECK, -- 993
				sortBias = 0.2 + col * 0.01, -- 994
				highlightTopEdge = true, -- 995
				edgeWidth = 1 -- 996
			}) -- 996
			scene:addBox({ -- 998
				x0 = bx0 + 4, -- 999
				x1 = bx1 + 4, -- 1000
				y0 = -4, -- 1001
				y1 = 2.8, -- 1002
				z0 = 8, -- 1003
				z1 = 26, -- 1004
				material = MAT_HARD_BRICK, -- 1005
				bucket = LP_BUCKET.WALK_DECK, -- 1006
				sortBias = 0.18 + col * 0.01, -- 1007
				highlightTopEdge = true, -- 1008
				edgeWidth = 0.9 -- 1009
			}) -- 1009
			col = col + 1 -- 982
		end -- 982
	end -- 982
end -- 979
function VillageUndertableScene.prototype.buildIronBasin(self, scene, basinX) -- 1014
	scene:addBox({ -- 1016
		x0 = basinX - 14, -- 1017
		x1 = basinX + 14, -- 1018
		y0 = -2, -- 1019
		y1 = 3, -- 1020
		z0 = -10, -- 1021
		z1 = 14, -- 1022
		material = MING_MATERIALS.mingBrickDark, -- 1023
		bucket = LP_BUCKET.PROP, -- 1024
		sortBias = 0.02 -- 1025
	}) -- 1025
	local tilt = self.basinShakeAngle -- 1028
	local shiftX = math.sin(tilt * 1.4) * 2.5 -- 1029
	local bx = basinX + shiftX -- 1030
	scene:addCutout3D( -- 1031
		"assets/art/diorama_cutouts.clip|iron_basin", -- 1032
		bx, -- 1033
		2, -- 1034
		-8, -- 1034
		38, -- 1036
		17.5, -- 1037
		{ -- 1038
			bucket = LP_BUCKET.PROP, -- 1039
			anchorX = 0.5, -- 1040
			anchorY = 0, -- 1041
			angle = -(tilt * 180) / math.pi, -- 1042
			color = rgba(214, 224, 236, 255), -- 1043
			opacity = 0.99, -- 1044
			sortBias = 0.28 -- 1045
		} -- 1045
	) -- 1045
end -- 1014
function VillageUndertableScene.prototype.drawSurfaceReadabilityDetails(self, fgDraw, fgGlow, p, cam, softX, culvertX, basinX, brickX) -- 1050
	local y0 = cam:sy(0) -- 1060
	local sx0 = cam:sx(softX - 20) -- 1063
	local sx1 = cam:sx(softX + 20) -- 1064
	local d = 0 -- 1065
	do -- 1065
		d = 0 -- 1066
		while d < 9 do -- 1066
			local dx = sx0 + (sx1 - sx0) * (d + 0.5) / 9 -- 1067
			local dy = y0 - 2.5 + (d % 3 - 1) * 1.8 -- 1068
			fgDraw:drawDot( -- 1069
				Vec2(dx, dy), -- 1069
				1.3, -- 1069
				Color(116, 98, 78, 175) -- 1069
			) -- 1069
			d = d + 1 -- 1066
		end -- 1066
	end -- 1066
	fgDraw:drawEllipse( -- 1071
		Vec2( -- 1071
			cam:sx(softX - 7), -- 1071
			y0 - 1.5 -- 1071
		), -- 1071
		cam:len(4.2), -- 1071
		1.6, -- 1071
		Color(38, 30, 24, 185) -- 1071
	) -- 1071
	fgDraw:drawEllipse( -- 1072
		Vec2( -- 1072
			cam:sx(softX + 8), -- 1072
			y0 - 2 -- 1072
		), -- 1072
		cam:len(4.2), -- 1072
		1.6, -- 1072
		Color(38, 30, 24, 185) -- 1072
	) -- 1072
	local cL = cam:sx(culvertX - 11) -- 1075
	local cR = cam:sx(culvertX + 11) -- 1076
	local cTop = cam:sy(25) -- 1077
	fgDraw:drawSegment( -- 1078
		Vec2(cL, cTop), -- 1078
		Vec2(cR, cTop), -- 1078
		1.6, -- 1078
		Color(196, 210, 224, 210) -- 1078
	) -- 1078
	local rippleShift = math.sin(self.animTime * 2.3) * 3 -- 1079
	fgGlow:drawSegment( -- 1080
		Vec2(cL + 3 + rippleShift, y0 + 2), -- 1080
		Vec2(cR - 4 + rippleShift, y0 + 2), -- 1080
		1.1, -- 1080
		Color(164, 192, 214, 105) -- 1080
	) -- 1080
	local bPtL = projectWorld3D( -- 1083
		basinX - 16, -- 1083
		14.5 + math.sin(self.basinShakeAngle) * 14, -- 1083
		-12, -- 1083
		cam, -- 1083
		self.proj -- 1083
	) -- 1083
	local bPtR = projectWorld3D( -- 1084
		basinX + 16, -- 1084
		14.5 - math.sin(self.basinShakeAngle) * 14, -- 1084
		-12, -- 1084
		cam, -- 1084
		self.proj -- 1084
	) -- 1084
	local shakeBoost = self.basinShakeTimer > 0 and clamp01(self.basinShakeTimer / self.basinShakeMax) or 0 -- 1085
	local rimAlpha = math.floor(205 + 48 * shakeBoost + 0.5) -- 1086
	fgDraw:drawSegment( -- 1087
		Vec2(bPtL.x, bPtL.y), -- 1087
		Vec2(bPtR.x, bPtR.y), -- 1087
		2.1 + shakeBoost * 1.1, -- 1087
		Color(230, 236, 242, rimAlpha) -- 1087
	) -- 1087
	fillRadialGlow( -- 1088
		fgGlow, -- 1089
		(bPtL.x + bPtR.x) * 0.5, -- 1090
		(bPtL.y + bPtR.y) * 0.5, -- 1091
		cam:len(22 + shakeBoost * 18), -- 1092
		cam:len(10 + shakeBoost * 8), -- 1093
		Color( -- 1094
			216, -- 1094
			226, -- 1094
			236, -- 1094
			math.floor(48 + 95 * shakeBoost + 0.5) -- 1094
		), -- 1094
		Color(186, 202, 220, 0), -- 1095
		14 -- 1096
	) -- 1096
	local brL = cam:sx(brickX - 24) -- 1100
	local brR = cam:sx(brickX + 24) -- 1101
	local brTop = cam:sy(3.2) -- 1102
	fgDraw:drawSegment( -- 1103
		Vec2(brL, brTop), -- 1103
		Vec2(brR, brTop), -- 1103
		1.8, -- 1103
		Color(224, 228, 234, 225) -- 1103
	) -- 1103
	local k = 1 -- 1104
	do -- 1104
		k = 1 -- 1105
		while k <= 2 do -- 1105
			local seamX = brL + (brR - brL) * k / 3 -- 1106
			fgDraw:drawSegment( -- 1107
				Vec2(seamX, y0 - 3), -- 1107
				Vec2(seamX, brTop + 1), -- 1107
				1.5, -- 1107
				Color(20, 24, 32, 240) -- 1107
			) -- 1107
			fgDraw:drawSegment( -- 1108
				Vec2(seamX + 1.8, y0 - 2), -- 1108
				Vec2(seamX + 1.8, brTop), -- 1108
				0.9, -- 1108
				Color(214, 218, 224, 175) -- 1108
			) -- 1108
			k = k + 1 -- 1105
		end -- 1105
	end -- 1105
	local i = 0 -- 1112
	do -- 1112
		i = 0 -- 1113
		while i < #self.rings do -- 1113
			do -- 1113
				local rg = self.rings[i + 1] -- 1114
				if rg.age < 0 then -- 1114
					goto __continue75 -- 1116
				end -- 1116
				local t = clamp01(rg.age / rg.duration) -- 1118
				local r = math.max( -- 1119
					4, -- 1119
					cam:len(rg.maxRadius) * (0.14 + 0.86 * t) -- 1119
				) -- 1119
				local alpha = (1 - t) * (rg.kind == "iron" and 0.88 or (rg.kind == "brick" and 0.82 or 0.4)) -- 1120
				local rx = cam:sx(rg.x) -- 1121
				local ry = cam:sy(rg.y) -- 1122
				local ringCol = rg.kind == "iron" and Color( -- 1123
					220, -- 1124
					234, -- 1124
					246, -- 1124
					math.floor(235 * alpha + 0.5) -- 1124
				) or (rg.kind == "brick" and Color( -- 1124
					236, -- 1126
					216, -- 1126
					178, -- 1126
					math.floor(225 * alpha + 0.5) -- 1126
				) or Color( -- 1126
					148, -- 1127
					134, -- 1127
					114, -- 1127
					math.floor(165 * alpha + 0.5) -- 1127
				)) -- 1127
				drawEllipseRing( -- 1128
					fgGlow, -- 1128
					rx, -- 1128
					ry, -- 1128
					r, -- 1128
					r * 0.34, -- 1128
					rg.kind == "iron" and 1.8 or 1.4, -- 1128
					ringCol, -- 1128
					22 -- 1128
				) -- 1128
				if rg.kind == "iron" then -- 1128
					drawEllipseRing( -- 1130
						fgDraw, -- 1130
						rx, -- 1130
						ry, -- 1130
						r * 0.96, -- 1130
						r * 0.32, -- 1130
						1.1, -- 1130
						Color( -- 1130
							214, -- 1130
							224, -- 1130
							236, -- 1130
							math.floor(150 * alpha + 0.5) -- 1130
						), -- 1130
						22 -- 1130
					) -- 1130
				end -- 1130
			end -- 1130
			::__continue75:: -- 1130
			i = i + 1 -- 1113
		end -- 1113
	end -- 1113
	do -- 1113
		i = 0 -- 1133
		while i < #self.shards do -- 1133
			local sp = self.shards[i + 1] -- 1134
			local a = clamp01(sp.life / sp.maxLife) -- 1135
			local col = sp.kind == "soft" and Color( -- 1136
				138, -- 1137
				120, -- 1137
				98, -- 1137
				math.floor(170 * a + 0.5) -- 1137
			) or (sp.kind == "iron" and Color( -- 1137
				224, -- 1139
				232, -- 1139
				242, -- 1139
				math.floor(225 * a + 0.5) -- 1139
			) or Color( -- 1139
				216, -- 1140
				198, -- 1140
				174, -- 1140
				math.floor(220 * a + 0.5) -- 1140
			)) -- 1140
			fgDraw:drawDot( -- 1141
				Vec2( -- 1141
					cam:sx(sp.x), -- 1141
					cam:sy(sp.y) -- 1141
				), -- 1141
				sp.size, -- 1141
				col -- 1141
			) -- 1141
			i = i + 1 -- 1133
		end -- 1133
	end -- 1133
	if p.bottleLandT > 0 and p.bottleLandX >= 0 and #self.rings == 0 then -- 1133
		local rx = cam:sx(p.bottleLandX) -- 1146
		local ry = cam:sy(math.max(1, p.bottleLandY)) -- 1147
		fgDraw:drawDot( -- 1148
			Vec2(rx, ry), -- 1148
			2.5, -- 1148
			Color(216, 206, 186, 150) -- 1148
		) -- 1148
	end -- 1148
end -- 1050
function VillageUndertableScene.prototype.drawPropsOverlay(self, fgDraw, fgGlow, worldArt, ctx) -- 1153
	local p = ctx.p -- 1159
	local cam = ctx.cam -- 1160
	local bottle = p.room.bottle -- 1163
	if bottle ~= nil and p:bottleOnShelf() then -- 1163
		self:drawCeramicBottle( -- 1165
			fgDraw, -- 1165
			fgGlow, -- 1165
			worldArt, -- 1165
			"fe04_bottle_shelf", -- 1165
			cam:sx(bottle.x), -- 1165
			cam:sy(56), -- 1165
			cam.ppu, -- 1165
			0, -- 1165
			true -- 1165
		) -- 1165
	end -- 1165
	if p.hasBottle and p.aimHold <= 0 then -- 1165
		local pl = p.player -- 1170
		self:drawCeramicBottle( -- 1171
			fgDraw, -- 1172
			fgGlow, -- 1173
			worldArt, -- 1174
			"fe04_bottle_held", -- 1175
			cam:sx(pl.x + pl.facing * 10), -- 1176
			cam:sy(pl.y + pl.h * 0.52), -- 1177
			cam.ppu, -- 1178
			pl.facing * 0.22, -- 1179
			false -- 1180
		) -- 1180
	end -- 1180
	if p.bottleFly ~= nil then -- 1180
		self:drawCeramicBottle( -- 1184
			fgDraw, -- 1185
			fgGlow, -- 1186
			worldArt, -- 1187
			"fe04_bottle_air", -- 1188
			cam:sx(p.bottleFly.x), -- 1189
			cam:sy(p.bottleFly.y), -- 1190
			cam.ppu, -- 1191
			self.animTime * 13.5, -- 1192
			false -- 1193
		) -- 1193
	end -- 1193
	if p.hasBottle and p.aimHold > 0 then -- 1193
		local pl = p.player -- 1199
		local endX = p.bottleAimX -- 1200
		local endY = p.bottleAimY -- 1201
		if endX < 0 then -- 1201
			local wAim = cam:screenToWorld(p.aimX, p.aimY) -- 1203
			endX = wAim.x -- 1204
			endY = 0 -- 1205
		end -- 1205
		local dir = endX >= pl.x and 1 or -1 -- 1207
		local x0 = pl.x + dir * 10 -- 1208
		local y0 = pl.y + pl.h * 0.7 -- 1209
		local vx = (endX - x0) / BOTTLE_FLY_T -- 1210
		local vy = (endY - y0 + 0.5 * GRAVITY * BOTTLE_FLY_T * BOTTLE_FLY_T) / BOTTLE_FLY_T -- 1211
		local previewSurface = self:classifyLandingSurface(p, endX) -- 1213
		local arcRgb = previewSurface == "iron" and rgba(214, 228, 242, 255) or (previewSurface == "brick" and rgba(232, 206, 152, 255) or rgba(154, 142, 126, 255)) -- 1214
		local steps = 18 -- 1220
		local k = 1 -- 1221
		do -- 1221
			k = 1 -- 1222
			while k <= steps do -- 1222
				local tt = k / steps * BOTTLE_FLY_T -- 1223
				local wx = x0 + vx * tt -- 1224
				local wy = y0 + vy * tt - 0.5 * GRAVITY * tt * tt -- 1225
				local alpha = 195 * (0.4 + 0.6 * (k / steps)) -- 1226
				fgDraw:drawDot( -- 1227
					Vec2( -- 1227
						cam:sx(wx), -- 1227
						cam:sy(wy) -- 1227
					), -- 1227
					2.5, -- 1227
					toColor(arcRgb, alpha) -- 1227
				) -- 1227
				fgGlow:drawDot( -- 1228
					Vec2( -- 1228
						cam:sx(wx), -- 1228
						cam:sy(wy) -- 1228
					), -- 1228
					3.2, -- 1228
					toColor(arcRgb, alpha * 0.55) -- 1228
				) -- 1228
				k = k + 1 -- 1222
			end -- 1222
		end -- 1222
		local lx = cam:sx(endX) -- 1231
		local ly = cam:sy(endY + 2) -- 1232
		local pulse = 0.88 + 0.12 * math.sin(self.animTime * 5.2) -- 1233
		drawEllipseRing( -- 1234
			fgDraw, -- 1234
			lx, -- 1234
			ly, -- 1234
			11 * pulse, -- 1234
			4.2 * pulse, -- 1234
			1.6, -- 1234
			toColor(arcRgb, 235), -- 1234
			20 -- 1234
		) -- 1234
		if previewSurface == "iron" then -- 1234
			drawEllipseRing( -- 1236
				fgGlow, -- 1236
				lx, -- 1236
				ly, -- 1236
				24 * pulse, -- 1236
				9.2 * pulse, -- 1236
				1.3, -- 1236
				toColor(arcRgb, 195), -- 1236
				22 -- 1236
			) -- 1236
		elseif previewSurface == "brick" then -- 1236
			drawEllipseRing( -- 1238
				fgGlow, -- 1238
				lx, -- 1238
				ly, -- 1238
				18 * pulse, -- 1238
				7 * pulse, -- 1238
				1.2, -- 1238
				toColor(arcRgb, 165), -- 1238
				20 -- 1238
			) -- 1238
		end -- 1238
	end -- 1238
	return true -- 1242
end -- 1153
function VillageUndertableScene.prototype.drawCeramicBottle(self, fgDraw, fgGlow, worldArt, id, cx, cy, ppu, tilt, shelfGlint) -- 1245
	local size = math.max(10, ppu * 10.5) -- 1256
	if not worldArt:tryPlace( -- 1256
		"prop_bottle", -- 1257
		id, -- 1257
		cx, -- 1257
		cy, -- 1257
		size, -- 1257
		size, -- 1257
		{angle = tilt * 180 / math.pi, layer = 8} -- 1257
	) then -- 1257
		fgDraw:drawCircle( -- 1261
			Vec2(cx, cy), -- 1261
			size * 0.36, -- 1261
			Color(172, 138, 102, 245) -- 1261
		) -- 1261
	end -- 1261
	if shelfGlint then -- 1261
		local p = 0.72 + 0.28 * math.sin(self.animTime * 3) -- 1264
		fillRadialGlow( -- 1265
			fgGlow, -- 1265
			cx, -- 1265
			cy + 2, -- 1265
			14 * p, -- 1265
			14 * p, -- 1265
			Color( -- 1265
				224, -- 1265
				214, -- 1265
				190, -- 1265
				math.floor(62 * p + 0.5) -- 1265
			), -- 1265
			Color(224, 214, 190, 0), -- 1265
			12 -- 1265
		) -- 1265
	end -- 1265
end -- 1245
function VillageUndertableScene.prototype.drawActorsOverlay(self, fgDraw, fgGlow, worldArt, ctx) -- 1270
	local p = ctx.p -- 1276
	local cam = ctx.cam -- 1277
	if p.room.scavenger ~= nil then -- 1277
		self:drawScavengerShoeOverlay( -- 1279
			fgDraw, -- 1279
			fgGlow, -- 1279
			worldArt, -- 1279
			p, -- 1279
			cam -- 1279
		) -- 1279
	end -- 1279
	if ctx.paused then -- 1279
		local arch = p.room.arch -- 1284
		local pTopBL = projectWorld3D( -- 1285
			arch.x0 - 8, -- 1285
			arch.h, -- 1285
			-15, -- 1285
			cam, -- 1285
			self.proj -- 1285
		) -- 1285
		local pTopTR = projectWorld3D( -- 1286
			arch.x1 + 8, -- 1286
			arch.h + 8, -- 1286
			-15, -- 1286
			cam, -- 1286
			self.proj -- 1286
		) -- 1286
		worldArt:tryPlace( -- 1287
			"cover_wood", -- 1288
			"fe04_pause_table_top", -- 1289
			(pTopBL.x + pTopTR.x) * 0.5, -- 1290
			pTopBL.y, -- 1291
			math.max( -- 1292
				20, -- 1292
				math.abs(pTopTR.x - pTopBL.x) -- 1292
			), -- 1292
			math.max( -- 1293
				8, -- 1293
				math.abs(pTopTR.y - pTopBL.y) -- 1293
			), -- 1293
			{ -- 1294
				color = Color(46, 35, 27, 255), -- 1294
				opacity = 0.96, -- 1294
				layer = 5300 -- 1294
			} -- 1294
		) -- 1294
		local legBL = projectWorld3D( -- 1296
			arch.x1 - 6, -- 1296
			0, -- 1296
			-15, -- 1296
			cam, -- 1296
			self.proj -- 1296
		) -- 1296
		local legTR = projectWorld3D( -- 1297
			arch.x1 + 1, -- 1297
			arch.h, -- 1297
			-15, -- 1297
			cam, -- 1297
			self.proj -- 1297
		) -- 1297
		worldArt:tryPlace( -- 1298
			"cover_wood", -- 1299
			"fe04_pause_table_leg", -- 1300
			(legBL.x + legTR.x) * 0.5, -- 1301
			legBL.y, -- 1302
			math.max( -- 1303
				6, -- 1303
				math.abs(legTR.x - legBL.x) -- 1303
			), -- 1303
			math.max( -- 1304
				16, -- 1304
				math.abs(legTR.y - legBL.y) -- 1304
			), -- 1304
			{ -- 1305
				color = Color(34, 25, 19, 255), -- 1305
				opacity = 0.96, -- 1305
				layer = 5310 -- 1305
			} -- 1305
		) -- 1305
	end -- 1305
end -- 1270
function VillageUndertableScene.prototype.drawScavengerShoeOverlay(self, fgDraw, fgGlow, worldArt, p, cam) -- 1310
	local cx = cam:sx(p.scavX) -- 1317
	local by = cam:sy(p.room.scavenger ~= nil and p.room.scavenger.y or 0) -- 1318
	local f = self.shoeFacing >= 0 and 1 or -1 -- 1319
	local moving = p.scavState == "patrol" or p.scavState == "walk" or p.scavState == "back" or p.scavState == "chase" -- 1320
	local pausedToe = self.shoeToePauseTimer > 0 -- 1321
	fillRadialGlow( -- 1324
		fgGlow, -- 1324
		cx + f * cam:len(4), -- 1324
		by + 2, -- 1324
		cam:len(34), -- 1324
		cam:len(9), -- 1324
		Color(196, 208, 220, 52), -- 1324
		Color(156, 172, 190, 0), -- 1324
		14 -- 1324
	) -- 1324
	fgDraw:drawEllipse( -- 1325
		Vec2( -- 1325
			cx + f * cam:len(2), -- 1325
			by + 1 -- 1325
		), -- 1325
		cam:len(19), -- 1325
		cam:len(3.4), -- 1325
		Color(74, 82, 92, 68) -- 1325
	) -- 1325
	local stepB = moving and math.sin(self.scavStridePhase) < 0 -- 1328
	local framePath = stepB and "assets/art/diorama_cutouts.clip|scav_legs_b" or "assets/art/diorama_cutouts.clip|scav_legs_a" -- 1329
	local bobY = moving and math.abs(math.sin(self.scavStridePhase)) * cam:len(1.8) or 0 -- 1332
	local tiltDeg = moving and math.sin(self.scavStridePhase) * 3.5 * f or 0 -- 1333
	local legsH = cam:len(23) -- 1334
	local legsW = legsH * (394 / 342) -- 1335
	worldArt:tryPlacePath( -- 1336
		framePath, -- 1336
		"fe04_scav_painted_legs", -- 1336
		cx, -- 1336
		by - 1 + bobY, -- 1336
		legsW, -- 1336
		legsH, -- 1336
		{ -- 1336
			anchorX = 0.5, -- 1337
			anchorY = 0, -- 1338
			facing = f, -- 1339
			angle = tiltDeg, -- 1340
			color = Color(204, 212, 224, 255), -- 1341
			opacity = 0.94, -- 1342
			smooth = true, -- 1343
			layer = 4650 -- 1344
		} -- 1344
	) -- 1344
	if pausedToe then -- 1344
		fgGlow:drawDot( -- 1347
			Vec2( -- 1347
				cx + f * cam:len(10), -- 1347
				by + 2 -- 1347
			), -- 1347
			3.4, -- 1347
			Color(236, 218, 178, 165) -- 1347
		) -- 1347
	end -- 1347
end -- 1310
function VillageUndertableScene.prototype.drawForegroundOverlay(self, uiDraw, _uiInkDraw, uiArt, _uiGlow, ctx) -- 1358
	local p = ctx.p -- 1365
	local cam = ctx.cam -- 1366
	local inv = 1 / math.max(0.25, ctx.uiScale) -- 1367
	local arch = p.room.arch -- 1368
	local xLeft = arch.x0 - 8 -- 1370
	local xRight = arch.x1 + 8 -- 1371
	local tableBotY = arch.h -- 1372
	local tableTopY = arch.h + 8 -- 1373
	local zFront = -15 -- 1374
	local zMid = 4 -- 1375
	local fTopL = projectWorld3D( -- 1378
		xLeft, -- 1378
		tableTopY, -- 1378
		zFront, -- 1378
		cam, -- 1378
		self.proj -- 1378
	) -- 1378
	local fTopR = projectWorld3D( -- 1379
		xRight, -- 1379
		tableTopY, -- 1379
		zFront, -- 1379
		cam, -- 1379
		self.proj -- 1379
	) -- 1379
	local topBackL = projectWorld3D( -- 1380
		xLeft, -- 1380
		tableTopY, -- 1380
		zMid, -- 1380
		cam, -- 1380
		self.proj -- 1380
	) -- 1380
	local topBackR = projectWorld3D( -- 1381
		xRight, -- 1381
		tableTopY, -- 1381
		zMid, -- 1381
		cam, -- 1381
		self.proj -- 1381
	) -- 1381
	drawUiQuad( -- 1382
		uiDraw, -- 1382
		fTopL, -- 1382
		fTopR, -- 1382
		topBackR, -- 1382
		topBackL, -- 1382
		Color(46, 35, 26, 240), -- 1382
		Color(28, 21, 16, 232), -- 1382
		inv, -- 1382
		Color(118, 98, 78, 115), -- 1382
		0.7 -- 1382
	) -- 1382
	local pBL = projectWorld3D( -- 1385
		xLeft, -- 1385
		0, -- 1385
		zFront, -- 1385
		cam, -- 1385
		self.proj -- 1385
	) -- 1385
	local pBR = projectWorld3D( -- 1386
		xRight, -- 1386
		0, -- 1386
		zFront, -- 1386
		cam, -- 1386
		self.proj -- 1386
	) -- 1386
	local tblW = math.max(24, (pBR.x - pBL.x) * inv) -- 1387
	local tblH = math.max(18, (fTopL.y - pBL.y) * inv) -- 1388
	local tblCx = (pBL.x + pBR.x) * 0.5 * inv -- 1389
	local tblBot = pBL.y * inv -- 1390
	local placedTable = uiArt:tryPlacePath( -- 1391
		"assets/art/diorama_cutouts.clip|table_apron_frame", -- 1392
		"fe04_village_fg_table_frame", -- 1393
		tblCx, -- 1394
		tblBot, -- 1395
		tblW * 1.03, -- 1396
		tblH * 1.04, -- 1397
		{ -- 1398
			anchorX = 0.5, -- 1399
			anchorY = 0, -- 1400
			color = Color(172, 158, 146, 255), -- 1401
			opacity = 0.98, -- 1402
			smooth = true, -- 1403
			layer = 1 -- 1404
		} -- 1404
	) -- 1404
	if not placedTable then -- 1404
		local bNearL = projectWorld3D( -- 1408
			xLeft, -- 1408
			tableBotY, -- 1408
			zFront, -- 1408
			cam, -- 1408
			self.proj -- 1408
		) -- 1408
		local bNearR = projectWorld3D( -- 1409
			xRight, -- 1409
			tableBotY, -- 1409
			zFront, -- 1409
			cam, -- 1409
			self.proj -- 1409
		) -- 1409
		drawUiQuad( -- 1410
			uiDraw, -- 1410
			bNearL, -- 1410
			bNearR, -- 1410
			fTopR, -- 1410
			fTopL, -- 1410
			Color(38, 28, 21, 252), -- 1410
			Color(56, 42, 32, 254), -- 1410
			inv -- 1410
		) -- 1410
	end -- 1410
	uiArt:tryPlacePath( -- 1414
		"assets/art/diorama_cutouts.clip|hemp_tablecloth", -- 1415
		"fe04_village_fg_tablecloth", -- 1416
		pBL.x * inv + tblW * 0.08, -- 1417
		fTopL.y * inv + 2, -- 1418
		tblW * 0.24, -- 1419
		tblH * 0.42, -- 1420
		{ -- 1421
			anchorX = 0.5, -- 1422
			anchorY = 1, -- 1423
			color = Color(136, 132, 126, 255), -- 1424
			opacity = 0.9, -- 1425
			smooth = true, -- 1426
			layer = 2 -- 1427
		} -- 1427
	) -- 1427
	local bowlPt = projectWorld3D( -- 1432
		arch.x0 + 31, -- 1432
		tableTopY, -- 1432
		-5, -- 1432
		cam, -- 1432
		self.proj -- 1432
	) -- 1432
	local bowlW = cam:len(17) * inv -- 1433
	local bowlH = bowlW * (248 / 326) -- 1434
	uiArt:tryPlacePath( -- 1435
		"assets/art/cutscene_story_parts.clip|porridge_bowl", -- 1436
		"fe04_village_table_bowl", -- 1437
		bowlPt.x * inv, -- 1438
		bowlPt.y * inv - 2, -- 1439
		bowlW, -- 1440
		bowlH, -- 1441
		{ -- 1442
			anchorX = 0.5, -- 1443
			anchorY = 0, -- 1444
			color = Color(152, 158, 166, 255), -- 1445
			opacity = 0.94, -- 1446
			smooth = true, -- 1447
			layer = 2 -- 1448
		} -- 1448
	) -- 1448
	if p.player.crouch and p.player.x >= arch.x0 - 16 and p.player.x <= arch.x1 + 16 then -- 1448
		local topBandH = ctx.uiH * 0.14 -- 1454
		fillVGradRect( -- 1455
			uiDraw, -- 1456
			0, -- 1457
			ctx.uiH - topBandH, -- 1458
			ctx.uiW, -- 1459
			topBandH, -- 1460
			Color(12, 10, 9, 0), -- 1461
			Color(12, 10, 9, 138) -- 1462
		) -- 1462
	end -- 1462
	return false -- 1467
end -- 1358
return ____exports -- 1358