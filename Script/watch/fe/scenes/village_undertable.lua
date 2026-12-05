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
local SCAV_STEPS = {"assets/audio/foley/step_scavenger_1.wav", "assets/audio/foley/step_scavenger_2.wav"} -- 49
local NPC_AUDIO_ROOT = "assets/audio/npc/" -- 53
--- 空村铁盆世界坐标（位于拾荒者巡逻右侧、与硬砖 brickX=608 ± 34 清晰分离、完全在听觉半径 480 内）
____exports.VILLAGE_BASIN_OFFSET_X = 548 -- 56
____exports.VILLAGE_BASIN_HIT_RADIUS = 24 -- 57
____exports.VILLAGE_SURFACE_HIT_RADIUS = 34 -- 58
local MAT_CLAY_STOVE = { -- 101
	base = rgba(74, 68, 62, 255), -- 102
	edge = rgba(128, 120, 110, 110), -- 103
	minShade = 0.26, -- 104
	rimBoost = 0.16, -- 105
	bottomAo = 0.34, -- 106
	texture = DIORAMA_TEX_CLIP .. "ming_plaster", -- 107
	textureTint = rgba(168, 160, 148, 255), -- 108
	subdivX = 2, -- 109
	subdivY = 2 -- 110
} -- 110
local MAT_SOFT_EARTH = { -- 113
	base = rgba(66, 54, 43, 255), -- 114
	edge = rgba(96, 80, 64, 85), -- 115
	minShade = 0.32, -- 116
	rimBoost = 0.08, -- 117
	bottomAo = 0.24, -- 118
	texture = DIORAMA_TEX_CLIP .. "ming_plaster", -- 119
	textureTint = rgba(132, 112, 92, 255), -- 120
	subdivX = 2, -- 121
	subdivY = 2 -- 122
} -- 122
local MAT_HARD_BRICK = { -- 125
	base = rgba(126, 132, 142, 255), -- 126
	edge = rgba(220, 226, 234, 165), -- 127
	minShade = 0.36, -- 128
	rimBoost = 0.3, -- 129
	bottomAo = 0.22, -- 130
	texture = DIORAMA_TEX_CLIP .. "ming_brick", -- 131
	textureTint = rgba(228, 234, 242, 255), -- 132
	subdivX = 2, -- 133
	subdivY = 2 -- 134
} -- 134
local MAT_IRON_BASIN = { -- 137
	base = rgba(58, 66, 78, 255), -- 138
	edge = rgba(214, 224, 238, 185), -- 139
	minShade = 0.28, -- 140
	rimBoost = 0.38, -- 141
	bottomAo = 0.26, -- 142
	texture = DIORAMA_TEX_CLIP .. "ming_iron", -- 143
	textureTint = rgba(188, 198, 212, 255), -- 144
	subdivX = 2, -- 145
	subdivY = 2 -- 146
} -- 146
local MAT_TABLE_WOOD = { -- 149
	base = rgba(78, 56, 40, 255), -- 150
	edge = rgba(142, 110, 82, 120), -- 151
	minShade = 0.24, -- 152
	rimBoost = 0.18, -- 153
	bottomAo = 0.38, -- 154
	texture = DIORAMA_TEX_CLIP .. "ming_timber", -- 155
	textureTint = rgba(164, 140, 120, 255), -- 156
	subdivX = 3, -- 157
	subdivY = 2 -- 158
} -- 158
local MAT_CULVERT_STONE = { -- 161
	base = rgba(76, 84, 96, 255), -- 162
	edge = rgba(178, 194, 210, 155), -- 163
	minShade = 0.3, -- 164
	rimBoost = 0.28, -- 165
	bottomAo = 0.3, -- 166
	texture = DIORAMA_TEX_CLIP .. "ming_stone", -- 167
	textureTint = rgba(188, 198, 212, 255), -- 168
	subdivX = 2, -- 169
	subdivY = 2 -- 170
} -- 170
local function drawEllipseRing(draw, cx, cy, rx, ry, lineW, col, segs) -- 173
	if segs == nil then -- 181
		segs = 22 -- 181
	end -- 181
	local pts = {} -- 183
	local i = 0 -- 184
	do -- 184
		i = 0 -- 185
		while i < segs do -- 185
			local a = i / segs * math.pi * 2 -- 186
			pts[#pts + 1] = Vec2( -- 187
				cx + math.cos(a) * rx, -- 187
				cy + math.sin(a) * ry -- 187
			) -- 187
			i = i + 1 -- 185
		end -- 185
	end -- 185
	draw:drawPolygon( -- 189
		pts, -- 189
		Color(0, 0, 0, 0), -- 189
		lineW, -- 189
		col -- 189
	) -- 189
end -- 173
local function drawUiQuad(uiDraw, p0, p1, p2, p3, cBot, cTop, invScale, edgeCol, edgeW) -- 192
	if edgeW == nil then -- 202
		edgeW = 0 -- 202
	end -- 202
	local v0 = Vec2(p0.x * invScale, p0.y * invScale) -- 204
	local v1 = Vec2(p1.x * invScale, p1.y * invScale) -- 205
	local v2 = Vec2(p2.x * invScale, p2.y * invScale) -- 206
	local v3 = Vec2(p3.x * invScale, p3.y * invScale) -- 207
	uiDraw:drawVertices({{v0, cBot}, {v1, cBot}, {v2, cTop}}) -- 208
	uiDraw:drawVertices({{v0, cBot}, {v2, cTop}, {v3, cTop}}) -- 213
	if edgeCol ~= nil and edgeW > 0 then -- 218
		local half = edgeW * 0.5 -- 219
		uiDraw:drawSegment(v0, v1, half, edgeCol) -- 220
		uiDraw:drawSegment(v1, v2, half, edgeCol) -- 221
		uiDraw:drawSegment(v2, v3, half, edgeCol) -- 222
		uiDraw:drawSegment(v3, v0, half, edgeCol) -- 223
	end -- 223
end -- 192
____exports.VillageUndertableScene = __TS__Class() -- 227
local VillageUndertableScene = ____exports.VillageUndertableScene -- 227
VillageUndertableScene.name = "VillageUndertableScene" -- 227
function VillageUndertableScene.prototype.____constructor(self) -- 227
	self.animTime = 0 -- 228
	self.active = false -- 229
	self.underTableFocus = 0 -- 230
	self.lastSurface = "" -- 231
	self.lastLandX = -1 -- 232
	self.brickHits = 0 -- 233
	self.ironHits = 0 -- 234
	self.softHits = 0 -- 235
	self.basinShakeTimer = 0 -- 238
	self.basinShakeMax = 1.15 -- 239
	self.basinShakeAngle = 0 -- 240
	self.shoeToePauseTimer = 0 -- 243
	self.shoeTurnBlend = 1 -- 244
	self.shoeFacing = -1 -- 245
	self.prevScavState = "patrol" -- 246
	self.prevScavX = 0 -- 247
	self.scavStridePhase = 0 -- 248
	self.shards = {} -- 250
	self.rings = {} -- 251
	self.rng = 7321 -- 252
	self.proj = { -- 254
		morph = 1, -- 255
		focal = 390, -- 256
		vpFracX = 0.54, -- 257
		vpFracY = 0.44, -- 258
		vpOffsetX = 0, -- 259
		vpOffsetY = 0, -- 260
		baseDepth = 0 -- 261
	} -- 261
end -- 227
function VillageUndertableScene.prototype.reset(self) -- 264
	self.animTime = 0 -- 265
	self.active = false -- 266
	self.underTableFocus = 0 -- 267
	self.lastSurface = "" -- 268
	self.lastLandX = -1 -- 269
	self.brickHits = 0 -- 270
	self.ironHits = 0 -- 271
	self.softHits = 0 -- 272
	self.basinShakeTimer = 0 -- 273
	self.basinShakeAngle = 0 -- 274
	self.shoeToePauseTimer = 0 -- 275
	self.shoeTurnBlend = 1 -- 276
	self.shoeFacing = -1 -- 277
	self.prevScavState = "patrol" -- 278
	self.prevScavX = 0 -- 279
	self.scavStridePhase = 0 -- 280
	self.shards = {} -- 281
	self.rings = {} -- 282
end -- 264
function VillageUndertableScene.prototype.rand(self) -- 285
	self.rng = (self.rng * 1664525 + 1013904223) % 4294967296 -- 286
	return self.rng / 4294967296 -- 287
end -- 285
function VillageUndertableScene.prototype.getProjection(self) -- 290
	return self.proj -- 291
end -- 290
function VillageUndertableScene.prototype.getBasinWorldX(self, p) -- 294
	return p.ox + ____exports.VILLAGE_BASIN_OFFSET_X -- 295
end -- 294
function VillageUndertableScene.prototype.getBrickWorldX(self, p) -- 298
	return p.room.brickX or p.ox + 608 -- 299
end -- 298
function VillageUndertableScene.prototype.getSoftWorldX(self, p) -- 302
	return p.room.softX or p.ox + 272 -- 303
end -- 302
function VillageUndertableScene.prototype.getCulvertWorldX(self, p) -- 306
	return p.ox + 600 -- 308
end -- 306
function VillageUndertableScene.prototype.classifyLandingSurface(self, p, x, explicitSurface) -- 312
	if explicitSurface == "iron" or explicitSurface == "basin" then -- 313
		return "iron" -- 314
	end -- 314
	if explicitSurface == "soft" or explicitSurface == "dirt" then -- 316
		return "soft" -- 317
	end -- 317
	if explicitSurface == "brick" then -- 319
		return "brick" -- 320
	end -- 320
	local basinX = self:getBasinWorldX(p) -- 322
	if math.abs(x - basinX) <= ____exports.VILLAGE_BASIN_HIT_RADIUS then -- 323
		return "iron" -- 324
	end -- 324
	local softX = self:getSoftWorldX(p) -- 326
	if math.abs(x - softX) <= ____exports.VILLAGE_SURFACE_HIT_RADIUS then -- 327
		return "soft" -- 328
	end -- 328
	return "brick" -- 330
end -- 312
function VillageUndertableScene.prototype.getDebugState(self, p) -- 333
	return { -- 334
		active = self.active, -- 335
		basinWorldX = p ~= nil and self:getBasinWorldX(p) or ____exports.VILLAGE_BASIN_OFFSET_X, -- 336
		brickWorldX = p ~= nil and self:getBrickWorldX(p) or 608, -- 337
		softWorldX = p ~= nil and self:getSoftWorldX(p) or 272, -- 338
		culvertWorldX = p ~= nil and self:getCulvertWorldX(p) or 440, -- 339
		lastSurface = self.lastSurface, -- 340
		brickHits = self.brickHits, -- 341
		ironHits = self.ironHits, -- 342
		softHits = self.softHits, -- 343
		basinShakeTimer = self.basinShakeTimer, -- 344
		basinShakeAngle = self.basinShakeAngle, -- 345
		shoeToePauseTimer = self.shoeToePauseTimer, -- 346
		shoeFacing = self.shoeFacing, -- 347
		scavTargetX = p ~= nil and p.scavTargetX or 0, -- 348
		underTableFocus = self.underTableFocus, -- 349
		lastLandX = self.lastLandX -- 350
	} -- 350
end -- 333
function VillageUndertableScene.prototype.update(self, ctx) -- 354
	local p = ctx.p -- 355
	self.active = true -- 356
	local arch = p.room.arch -- 359
	local nearTable = p.player.x >= arch.x0 - 80 and p.player.x <= arch.x1 + 30 -- 360
	local targetFocus = (p.player.crouch or nearTable) and 1 or 0.72 -- 361
	if not ctx.paused and ctx.worldDt > 0 then -- 362
		local dt = ctx.worldDt -- 363
		self.animTime = self.animTime + dt -- 364
		self.underTableFocus = self.underTableFocus + (targetFocus - self.underTableFocus) * math.min(1, dt * 4.5) -- 365
		if self.basinShakeTimer > 0 then -- 368
			self.basinShakeTimer = math.max(0, self.basinShakeTimer - dt) -- 369
			local elapsed = self.basinShakeMax - self.basinShakeTimer -- 370
			self.basinShakeAngle = math.sin(elapsed * 38) * math.exp(-elapsed * 3.1) * 0.24 -- 371
		else -- 371
			self.basinShakeAngle = 0 -- 373
		end -- 373
		if self.shoeToePauseTimer > 0 then -- 377
			self.shoeToePauseTimer = math.max(0, self.shoeToePauseTimer - dt) -- 378
		end -- 378
		local scavDx = p.scavX - self.prevScavX -- 380
		local prevStrideBeat = math.floor(self.scavStridePhase / math.pi) -- 381
		local scavMoving = math.abs(scavDx) > 0.02 or p.scavState == "patrol" or p.scavState == "walk" or p.scavState == "back" or p.scavState == "chase" -- 382
		if math.abs(scavDx) > 0.02 then -- 387
			self.scavStridePhase = self.scavStridePhase + math.abs(scavDx) * 0.16 -- 388
		elseif scavMoving then -- 389
			self.scavStridePhase = self.scavStridePhase + dt * (p.scavState == "chase" and 11.5 or 6.2) -- 390
		end -- 390
		local currStrideBeat = math.floor(self.scavStridePhase / math.pi) -- 392
		if scavMoving and currStrideBeat > prevStrideBeat and self.shoeToePauseTimer <= 0 then -- 393
			local dist = math.abs(p.player.x - p.scavX) -- 394
			if dist < 520 then -- 395
				local atten = clamp01(1 - dist / 520) -- 396
				local inDitchMuffle = p.player.x >= p.ox + 540 and p.player.crouch and 0.55 or 1 -- 397
				local chaseBoost = p.scavState == "chase" and 1.25 or 1 -- 398
				local stepVol = clamp01((0.24 + 0.5 * atten) * inDitchMuffle * chaseBoost) -- 399
				local stepPath = ctx.audio:pickVariant("village:scav_step", SCAV_STEPS) -- 400
				ctx.audio:playFoley( -- 401
					"village:scav_step", -- 401
					stepPath, -- 401
					stepVol, -- 401
					ctx.audio:panForWorldX(p.scavX), -- 401
					p.scavState == "chase" and 140 or 220 -- 401
				) -- 401
			end -- 401
		end -- 401
		self.prevScavX = p.scavX -- 404
		local desiredFacing = self:computeDesiredShoeFacing(p) -- 407
		if self.shoeToePauseTimer <= 0 then -- 408
			self.shoeFacing = desiredFacing -- 409
			self.shoeTurnBlend = math.min(1, self.shoeTurnBlend + dt * 6) -- 410
		end -- 410
		local i = 0 -- 414
		do -- 414
			i = 0 -- 415
			while i < #ctx.events.rawEvents do -- 415
				local ev = ctx.events.rawEvents[i + 1] -- 416
				if ev.name == "bottleLanded" then -- 417
					self:onBottleLanded(ctx, ev) -- 418
				end -- 418
				i = i + 1 -- 415
			end -- 415
		end -- 415
		if p.scavState ~= self.prevScavState then -- 423
			local scavPan = ctx.audio:panForWorldX(p.scavX) -- 424
			if p.scavState == "turn" then -- 425
				if self.lastSurface == "brick" and self.shoeToePauseTimer <= 0 then -- 426
					self.shoeToePauseTimer = 0.14 -- 427
				end -- 427
				ctx.audio:playNpcCue( -- 429
					"village:scav_alert", -- 429
					NPC_AUDIO_ROOT .. "scavenger_alert.wav", -- 429
					0.72, -- 429
					scavPan, -- 429
					400, -- 429
					"voice" -- 429
				) -- 429
			elseif p.scavState == "stall" then -- 430
				ctx.audio:playNpcCue( -- 431
					"village:scav_search", -- 431
					NPC_AUDIO_ROOT .. "scavenger_search.wav", -- 431
					0.64, -- 431
					scavPan, -- 431
					600, -- 431
					"voice" -- 431
				) -- 431
			elseif p.scavState == "chase" then -- 432
				ctx.audio:playNpcCue( -- 433
					"village:scav_shout", -- 433
					NPC_AUDIO_ROOT .. "scavenger_shout.wav", -- 433
					0.82, -- 433
					scavPan, -- 433
					500, -- 433
					"voice" -- 433
				) -- 433
			end -- 433
		end -- 433
		self.prevScavState = p.scavState -- 436
		local w = 0 -- 439
		do -- 439
			i = 0 -- 440
			while i < #self.shards do -- 440
				local sp = self.shards[i + 1] -- 441
				sp.life = sp.life - dt -- 442
				if sp.life > 0 then -- 443
					sp.vy = sp.vy - (sp.kind == "soft" and 180 or 420) * dt -- 444
					sp.x = sp.x + sp.vx * dt -- 445
					sp.y = sp.y + sp.vy * dt -- 446
					if sp.y < 0 then -- 447
						sp.y = 0 -- 448
						sp.vy = -sp.vy * 0.28 -- 449
						sp.vx = sp.vx * 0.62 -- 450
					end -- 450
					self.shards[w + 1] = sp -- 452
					w = w + 1 -- 453
				end -- 453
				i = i + 1 -- 440
			end -- 440
		end -- 440
		__TS__ArraySetLength(self.shards, w) -- 456
		w = 0 -- 459
		do -- 459
			i = 0 -- 460
			while i < #self.rings do -- 460
				local rg = self.rings[i + 1] -- 461
				rg.age = rg.age + dt -- 462
				if rg.age < rg.duration then -- 463
					self.rings[w + 1] = rg -- 464
					w = w + 1 -- 465
				end -- 465
				i = i + 1 -- 460
			end -- 460
		end -- 460
		__TS__ArraySetLength(self.rings, w) -- 468
		ctx.audio:playLoop( -- 471
			"fe04_village_night", -- 471
			"ambience", -- 471
			CHILD_AUDIO_ROOT .. "village_night_loop.ogg", -- 471
			0.24, -- 471
			p.ticks -- 471
		) -- 471
	elseif self.underTableFocus == 0 then -- 472
		self.underTableFocus = targetFocus -- 473
	end -- 473
	if ctx.cam.projection == nil then -- 477
		local focusAnchorX = math.max( -- 478
			p.ox + 305, -- 478
			math.min(p.ox + 455, p.ox + 355 + (p.player.x - (p.ox + 320)) * 0.28) -- 478
		) -- 478
		local zoom = 1.04 + (1 - self.underTableFocus) * 0.04 -- 479
		ctx.cam:setAnchorLock({ -- 480
			footWorldX = focusAnchorX, -- 481
			footWorldY = 0, -- 482
			footDepth = 0, -- 483
			thresholdWorldX = p.ox + 440, -- 484
			screenFootFracX = 0.5, -- 485
			screenFootFracY = 0.235, -- 486
			zoomOverride = zoom -- 487
		}) -- 487
	else -- 487
		ctx.cam:setAnchorLock(nil) -- 490
	end -- 490
	self.proj = { -- 493
		morph = 1, -- 494
		focal = 390, -- 495
		vpFracX = 0.54, -- 496
		vpFracY = 0.43 - self.underTableFocus * 0.03, -- 497
		vpOffsetX = math.sin(self.animTime * 0.65) * 1.4, -- 498
		vpOffsetY = math.cos(self.animTime * 0.85) * 1, -- 499
		baseDepth = 0 -- 500
	} -- 500
end -- 354
function VillageUndertableScene.prototype.computeDesiredShoeFacing(self, p) -- 504
	if p.scavState == "chase" then -- 505
		return p.player.x >= p.scavX and 1 or -1 -- 506
	end -- 506
	if p.scavState == "turn" or p.scavState == "walk" or p.scavState == "stall" then -- 508
		if math.abs(p.scavTargetX - p.scavX) > 2 then -- 509
			return p.scavTargetX >= p.scavX and 1 or -1 -- 510
		end -- 510
	end -- 510
	if p.scavState == "back" and p.room.scavenger ~= nil then -- 513
		local home = math.max( -- 514
			p.room.scavenger.x0, -- 514
			math.min(p.room.scavenger.x1, p.scavX) -- 514
		) -- 514
		if math.abs(home - p.scavX) > 2 then -- 515
			return home > p.scavX and 1 or -1 -- 516
		end -- 516
	end -- 516
	return p.scavDir >= 0 and 1 or -1 -- 519
end -- 504
function VillageUndertableScene.prototype.onBottleLanded(self, ctx, ev) -- 522
	local p = ctx.p -- 523
	local x = type(ev.data.x) == "number" and ev.data.x or p.bottleLandX -- 524
	local y = type(ev.data.y) == "number" and ev.data.y or math.max(0, p.bottleLandY) -- 525
	local explicitSurface = type(ev.data.surface) == "string" and ev.data.surface or nil -- 526
	local surface = self:classifyLandingSurface(p, x, explicitSurface) -- 527
	self.lastSurface = surface -- 529
	self.lastLandX = x -- 530
	if surface == "iron" then -- 532
		self.ironHits = self.ironHits + 1 -- 533
		self.basinShakeTimer = self.basinShakeMax -- 534
		self.shoeToePauseTimer = 0 -- 535
		self.shoeTurnBlend = 0.25 -- 536
		local bx = self:getBasinWorldX(p) -- 537
		local ____self_rings_0 = self.rings -- 539
		____self_rings_0[#____self_rings_0 + 1] = { -- 539
			x = bx, -- 539
			y = 12, -- 539
			age = 0, -- 539
			duration = 1.05, -- 539
			maxRadius = 84, -- 539
			kind = "iron" -- 539
		} -- 539
		local ____self_rings_1 = self.rings -- 540
		____self_rings_1[#____self_rings_1 + 1] = { -- 540
			x = bx, -- 540
			y = 12, -- 540
			age = -0.14, -- 540
			duration = 1.2, -- 540
			maxRadius = 112, -- 540
			kind = "iron" -- 540
		} -- 540
		local ____self_rings_2 = self.rings -- 541
		____self_rings_2[#____self_rings_2 + 1] = { -- 541
			x = bx, -- 541
			y = 12, -- 541
			age = -0.28, -- 541
			duration = 1.32, -- 541
			maxRadius = 136, -- 541
			kind = "iron" -- 541
		} -- 541
		self:spawnShards(bx, 12, "iron", 7) -- 542
		local key = (((("fe04:village:iron_ring:" .. tostring(ctx.events.roomSessionId)) .. ":") .. tostring(ev.tick)) .. ":") .. tostring(ev.seq) -- 545
		ctx.audio:playOnce( -- 546
			key, -- 547
			"sfx", -- 548
			CHILD_AUDIO_ROOT .. "bottle_iron_ring.wav", -- 549
			0.82, -- 550
			"fe04:bottle:iron_ring", -- 551
			ev.tick, -- 552
			ev.seq -- 553
		) -- 553
	elseif surface == "brick" then -- 555
		self.brickHits = self.brickHits + 1 -- 556
		self.shoeToePauseTimer = 0.14 -- 558
		local ____self_rings_3 = self.rings -- 559
		____self_rings_3[#____self_rings_3 + 1] = { -- 559
			x = x, -- 559
			y = math.max(2, y), -- 559
			age = 0, -- 559
			duration = 0.44, -- 559
			maxRadius = 58, -- 559
			kind = "brick" -- 559
		} -- 559
		self:spawnShards( -- 560
			x, -- 560
			math.max(2, y), -- 560
			"brick", -- 560
			9 -- 560
		) -- 560
	else -- 560
		self.softHits = self.softHits + 1 -- 562
		local ____self_rings_4 = self.rings -- 563
		____self_rings_4[#____self_rings_4 + 1] = { -- 563
			x = x, -- 563
			y = math.max(2, y), -- 563
			age = 0, -- 563
			duration = 0.36, -- 563
			maxRadius = 24, -- 563
			kind = "soft" -- 563
		} -- 563
		self:spawnShards( -- 564
			x, -- 564
			math.max(2, y), -- 564
			"soft", -- 564
			6 -- 564
		) -- 564
		local audioKey = ((((((("r" .. tostring(ctx.events.roomSessionId)) .. ":cp") .. tostring(ctx.events.checkpoint)) .. ":t") .. tostring(ev.tick)) .. ":s") .. tostring(ev.seq)) .. ":bottleLanded" -- 567
		if not ctx.audio:hasPlayed(audioKey) then -- 568
			local key = (((("fe04:village:soft_thud:" .. tostring(ctx.events.roomSessionId)) .. ":") .. tostring(ev.tick)) .. ":") .. tostring(ev.seq) -- 569
			ctx.audio:playOnce( -- 570
				key, -- 571
				"sfx", -- 572
				CHILD_AUDIO_ROOT .. "bottle_soft.wav", -- 573
				0.76, -- 574
				"fe04:bottle:soft_thud", -- 575
				ev.tick, -- 576
				ev.seq -- 577
			) -- 577
		end -- 577
	end -- 577
end -- 522
function VillageUndertableScene.prototype.spawnShards(self, x, y, kind, count) -- 583
	local i = 0 -- 584
	do -- 584
		i = 0 -- 585
		while i < count do -- 585
			local ang = (0.18 + self:rand() * 0.64) * math.pi -- 586
			local spd = (kind == "soft" and 28 or 65) + self:rand() * (kind == "soft" and 36 or 95) -- 587
			local ____self_shards_5 = self.shards -- 588
			____self_shards_5[#____self_shards_5 + 1] = { -- 588
				x = x + (self:rand() - 0.5) * 10, -- 589
				y = y + 2, -- 590
				vx = math.cos(ang) * spd * (self:rand() > 0.5 and 1 or -1), -- 591
				vy = math.sin(ang) * spd, -- 592
				size = kind == "soft" and 2.2 + self:rand() * 2.4 or 1.8 + self:rand() * 2.2, -- 593
				life = (kind == "soft" and 0.34 or 0.48) + self:rand() * 0.22, -- 594
				maxLife = 0.65, -- 595
				kind = kind -- 596
			} -- 596
			i = i + 1 -- 585
		end -- 585
	end -- 585
end -- 583
function VillageUndertableScene.prototype.triggerRehearsalImpact(self, ctx, surface) -- 602
	local p = ctx.p -- 603
	local x = surface == "iron" and self:getBasinWorldX(p) or (surface == "soft" and self:getSoftWorldX(p) or self:getBrickWorldX(p)) -- 604
	self:onBottleLanded(ctx, {seq = 9000 + self.brickHits + self.ironHits + self.softHits, tick = p.ticks, name = "bottleLanded", data = {x = x, y = 0, surface = surface, heard = true}}) -- 607
end -- 602
function VillageUndertableScene.prototype.drawBackdrop(self, bgDraw, bgGlow, _backdropArt, ctx) -- 615
	local p = ctx.p -- 621
	local cam = ctx.cam -- 622
	local w = cam.viewW -- 623
	local h = cam.viewH -- 624
	local splitY = h * 0.5 -- 627
	fillVGradRect( -- 628
		bgDraw, -- 628
		0, -- 628
		splitY, -- 628
		w, -- 628
		h - splitY, -- 628
		Color(14, 18, 26, 255), -- 628
		Color(7, 9, 15, 255) -- 628
	) -- 628
	fillVGradRect( -- 629
		bgDraw, -- 629
		0, -- 629
		0, -- 629
		w, -- 629
		splitY, -- 629
		Color(24, 28, 38, 255), -- 629
		Color(14, 18, 26, 255) -- 629
	) -- 629
	local scene = __TS__New(LowpolyScene, cam, self.proj, VILLAGE_UNDERTABLE_LIGHT) -- 631
	local ox = p.ox -- 632
	scene:addDistantRidge( -- 635
		{ -- 636
			{x = ox - 140, y = 120}, -- 637
			{x = ox + 120, y = 162}, -- 638
			{x = ox + 360, y = 138}, -- 639
			{x = ox + 590, y = 176}, -- 640
			{x = ox + 860, y = 132} -- 641
		}, -- 641
		-20, -- 643
		420, -- 644
		MING_MATERIALS.distantHill, -- 645
		{bucket = LP_BUCKET.BACKDROP} -- 646
	) -- 646
	scene:addCutout3D( -- 650
		"assets/art/diorama_cutouts.clip|ming_eave_ruin", -- 651
		ox + 575, -- 652
		18, -- 653
		218, -- 654
		238, -- 655
		156, -- 656
		{ -- 657
			bucket = LP_BUCKET.BACKDROP, -- 658
			anchorX = 0.5, -- 659
			anchorY = 0, -- 660
			color = rgba(112, 126, 144, 255), -- 661
			opacity = 0.9, -- 662
			sortBias = 0.04 -- 663
		} -- 663
	) -- 663
	scene:addCutout3D( -- 666
		"assets/art/diorama_cutouts.clip|north_tower_distant", -- 667
		ox + 668, -- 668
		46, -- 669
		405, -- 670
		108, -- 671
		138, -- 672
		{ -- 673
			bucket = LP_BUCKET.BACKDROP, -- 674
			anchorX = 0.5, -- 675
			anchorY = 0, -- 676
			color = rgba(132, 146, 168, 255), -- 677
			opacity = 0.88, -- 678
			sortBias = 0.06 -- 679
		} -- 679
	) -- 679
	scene:addBox({ -- 684
		x0 = ox - 60, -- 685
		x1 = ox + 436, -- 686
		y0 = 0, -- 687
		y1 = 196, -- 688
		z0 = 112, -- 689
		z1 = 152, -- 690
		material = MING_MATERIALS.mingBrickDark, -- 691
		bucket = LP_BUCKET.BACKDROP, -- 692
		edgeWidth = 0.6 -- 693
	}) -- 693
	scene:addBox({ -- 697
		x0 = ox + 150, -- 698
		x1 = ox + 258, -- 699
		y0 = 0, -- 700
		y1 = 42, -- 701
		z0 = 76, -- 702
		z1 = 112, -- 703
		material = MAT_CLAY_STOVE, -- 704
		bucket = LP_BUCKET.MIDGROUND, -- 705
		highlightTopEdge = true -- 706
	}) -- 706
	scene:addBox({ -- 708
		x0 = ox + 178, -- 709
		x1 = ox + 228, -- 710
		y0 = 42, -- 711
		y1 = 156, -- 712
		z0 = 94, -- 713
		z1 = 114, -- 714
		material = MAT_CLAY_STOVE, -- 715
		bucket = LP_BUCKET.MIDGROUND, -- 716
		edgeWidth = 0.5 -- 717
	}) -- 717
	scene:addBox({ -- 721
		x0 = ox + 486, -- 722
		x1 = ox + 536, -- 723
		y0 = 0, -- 724
		y1 = 34, -- 725
		z0 = 126, -- 726
		z1 = 162, -- 727
		material = MING_MATERIALS.mingStoneStep, -- 728
		bucket = LP_BUCKET.MIDGROUND, -- 729
		highlightTopEdge = true -- 730
	}) -- 730
	scene:addFogBand( -- 734
		ox - 120, -- 734
		ox + 840, -- 734
		-10, -- 734
		140, -- 734
		260, -- 734
		rgba(24, 30, 42, 255), -- 734
		0.62, -- 734
		0.05, -- 734
		{bucket = LP_BUCKET.BACKDROP} -- 734
	) -- 734
	scene:flush(bgDraw, bgGlow, ctx.dioramaBg) -- 738
	local mx = w * 0.8 -- 741
	local my = h * 0.84 -- 742
	fillRadialGlow( -- 743
		bgGlow, -- 743
		mx, -- 743
		my, -- 743
		96, -- 743
		96, -- 743
		Color(188, 206, 224, 24), -- 743
		Color(24, 32, 46, 0), -- 743
		16 -- 743
	) -- 743
	bgDraw:drawCircle( -- 744
		Vec2(mx, my), -- 744
		14, -- 744
		Color(214, 224, 236, 130) -- 744
	) -- 744
	local towerPt = projectWorld3D( -- 747
		ox + 668, -- 747
		152, -- 747
		410, -- 747
		cam, -- 747
		self.proj -- 747
	) -- 747
	fillRadialGlow( -- 748
		bgGlow, -- 748
		towerPt.x, -- 748
		towerPt.y, -- 748
		20, -- 748
		20, -- 748
		Color(238, 198, 132, 54), -- 748
		Color(238, 198, 132, 0), -- 748
		12 -- 748
	) -- 748
	bgGlow:drawDot( -- 749
		Vec2(towerPt.x, towerPt.y), -- 749
		2, -- 749
		Color(252, 232, 186, 185) -- 749
	) -- 749
	return true -- 751
end -- 615
function VillageUndertableScene.prototype.drawWorld(self, fgDraw, fgGlow, _worldArt, ctx) -- 754
	local p = ctx.p -- 760
	local cam = ctx.cam -- 761
	local ox = p.ox -- 762
	local scene = __TS__New(LowpolyScene, cam, self.proj, VILLAGE_UNDERTABLE_LIGHT) -- 763
	scene:addBox({ -- 766
		x0 = ox - 40, -- 767
		x1 = ox + 436, -- 768
		y0 = -52, -- 769
		y1 = 0, -- 770
		z0 = -32, -- 771
		z1 = 112, -- 772
		material = MING_MATERIALS.mingTimberDark, -- 773
		bucket = LP_BUCKET.MIDGROUND, -- 774
		highlightTopEdge = true, -- 775
		edgeWidth = 0.7 -- 776
	}) -- 776
	scene:addBox({ -- 778
		x0 = ox + 436, -- 779
		x1 = ox + 760, -- 780
		y0 = -52, -- 781
		y1 = 0, -- 782
		z0 = -32, -- 783
		z1 = 126, -- 784
		material = MING_MATERIALS.mingBrickDark, -- 785
		bucket = LP_BUCKET.MIDGROUND, -- 786
		highlightTopEdge = true, -- 787
		edgeWidth = 0.8 -- 788
	}) -- 788
	scene:addBeveledFrame( -- 792
		ox + 416, -- 792
		ox + 462, -- 792
		0, -- 792
		128, -- 792
		16, -- 792
		22, -- 792
		16, -- 792
		112, -- 792
		MING_MATERIALS.mingTimberDark, -- 792
		{ -- 792
			bucket = LP_BUCKET.MIDGROUND, -- 793
			innerRimLight = rgba(206, 214, 222, 255), -- 794
			innerRimStrength = 0.42 -- 795
		} -- 795
	) -- 795
	scene:addBox({ -- 799
		x0 = ox + 96, -- 800
		x1 = ox + 101, -- 801
		y0 = 0, -- 802
		y1 = 52, -- 803
		z0 = -6, -- 804
		z1 = 24, -- 805
		material = MAT_TABLE_WOOD, -- 806
		bucket = LP_BUCKET.WALK_DECK, -- 807
		edgeWidth = 0.8 -- 808
	}) -- 808
	scene:addBox({ -- 810
		x0 = ox + 123, -- 811
		x1 = ox + 128, -- 812
		y0 = 0, -- 813
		y1 = 52, -- 814
		z0 = -6, -- 815
		z1 = 24, -- 816
		material = MAT_TABLE_WOOD, -- 817
		bucket = LP_BUCKET.WALK_DECK, -- 818
		edgeWidth = 0.8 -- 819
	}) -- 819
	scene:addBox({ -- 821
		x0 = ox + 95, -- 822
		x1 = ox + 129, -- 823
		y0 = 24, -- 824
		y1 = 28, -- 825
		z0 = -8, -- 826
		z1 = 26, -- 827
		material = MING_MATERIALS.mingTimber, -- 828
		bucket = LP_BUCKET.WALK_DECK, -- 829
		sortBias = 0.05 -- 830
	}) -- 830
	scene:addBox({ -- 832
		x0 = ox + 94, -- 833
		x1 = ox + 130, -- 834
		y0 = 48, -- 835
		y1 = 52, -- 836
		z0 = -8, -- 837
		z1 = 26, -- 838
		material = MING_MATERIALS.mingTimber, -- 839
		bucket = LP_BUCKET.WALK_DECK, -- 840
		highlightTopEdge = true, -- 841
		sortBias = 0.06 -- 842
	}) -- 842
	scene:addBox({ -- 845
		x0 = ox + 672, -- 846
		x1 = ox + 720, -- 847
		y0 = 0, -- 848
		y1 = 96, -- 849
		z0 = -14, -- 850
		z1 = 96, -- 851
		material = MING_MATERIALS.mingBrick, -- 852
		bucket = LP_BUCKET.MIDGROUND, -- 853
		highlightTopEdge = true, -- 854
		edgeWidth = 0.9 -- 855
	}) -- 855
	scene:addBox({ -- 857
		x0 = ox + 666, -- 858
		x1 = ox + 726, -- 859
		y0 = 96, -- 860
		y1 = 106, -- 861
		z0 = -18, -- 862
		z1 = 100, -- 863
		material = MING_MATERIALS.mingTile, -- 864
		bucket = LP_BUCKET.MIDGROUND, -- 865
		sortBias = 0.08 -- 866
	}) -- 866
	local arch = p.room.arch -- 871
	scene:addBox({ -- 873
		x0 = arch.x0 - 1, -- 874
		x1 = arch.x0 + 7, -- 875
		y0 = 0, -- 876
		y1 = arch.h, -- 877
		z0 = 12, -- 878
		z1 = 22, -- 879
		material = MAT_TABLE_WOOD, -- 880
		bucket = LP_BUCKET.MIDGROUND, -- 881
		edgeWidth = 0.8 -- 882
	}) -- 882
	scene:addBox({ -- 884
		x0 = arch.x1 - 7, -- 885
		x1 = arch.x1 + 1, -- 886
		y0 = 0, -- 887
		y1 = arch.h, -- 888
		z0 = 12, -- 889
		z1 = 22, -- 890
		material = MAT_TABLE_WOOD, -- 891
		bucket = LP_BUCKET.MIDGROUND, -- 892
		edgeWidth = 0.8 -- 893
	}) -- 893
	scene:addBox({ -- 896
		x0 = arch.x0 + 7, -- 897
		x1 = arch.x1 - 7, -- 898
		y0 = arch.h - 5, -- 899
		y1 = arch.h, -- 900
		z0 = 14, -- 901
		z1 = 20, -- 902
		material = MAT_TABLE_WOOD, -- 903
		bucket = LP_BUCKET.MIDGROUND, -- 904
		edgeWidth = 0.6 -- 905
	}) -- 905
	scene:addBox({ -- 908
		x0 = arch.x0 - 8, -- 909
		x1 = arch.x1 + 8, -- 910
		y0 = arch.h, -- 911
		y1 = arch.h + 8, -- 912
		z0 = 4, -- 913
		z1 = 28, -- 914
		material = MAT_TABLE_WOOD, -- 915
		bucket = LP_BUCKET.WALK_DECK, -- 916
		highlightTopEdge = true, -- 917
		edgeWidth = 0.8 -- 918
	}) -- 918
	local culvertX = self:getCulvertWorldX(p) -- 922
	self:buildCulvertEntrance(scene, culvertX) -- 923
	local softX = self:getSoftWorldX(p) -- 927
	self:buildSoftDirtPatch(scene, softX) -- 928
	local brickX = self:getBrickWorldX(p) -- 931
	self:buildHardBrickPatch(scene, brickX) -- 932
	local basinX = self:getBasinWorldX(p) -- 935
	self:buildIronBasin(scene, basinX) -- 936
	scene:addLightShaft( -- 939
		ox + 570, -- 940
		ox + 710, -- 940
		290, -- 940
		ox + 446, -- 941
		ox + 642, -- 941
		0, -- 941
		24, -- 942
		rgba(218, 226, 218, 255), -- 943
		0.13, -- 944
		0.04 -- 945
	) -- 945
	scene:addContactShadow( -- 949
		p.player.x, -- 949
		p.player.y, -- 949
		14, -- 949
		10, -- 949
		0.8, -- 949
		{bucket = LP_BUCKET.PROP, sortBias = 0.4} -- 949
	) -- 949
	if p.room.scavenger ~= nil then -- 950
		scene:addContactShadow( -- 951
			p.scavX, -- 951
			p.room.scavenger.y, -- 951
			19, -- 951
			13, -- 951
			0.84, -- 951
			{bucket = LP_BUCKET.PROP, sortBias = 0.42} -- 951
		) -- 951
	end -- 951
	scene:flush(fgDraw, fgGlow, ctx.dioramaWorld) -- 954
	self:drawSurfaceReadabilityDetails( -- 957
		fgDraw, -- 957
		fgGlow, -- 957
		p, -- 957
		cam, -- 957
		softX, -- 957
		culvertX, -- 957
		basinX, -- 957
		brickX -- 957
	) -- 957
	return true -- 959
end -- 754
function VillageUndertableScene.prototype.buildCulvertEntrance(self, scene, cx) -- 962
	scene:addBox({ -- 964
		x0 = cx - 18, -- 965
		x1 = cx + 18, -- 966
		y0 = -12, -- 967
		y1 = 2, -- 968
		z0 = -6, -- 969
		z1 = 42, -- 970
		material = MAT_CULVERT_STONE, -- 971
		bucket = LP_BUCKET.WALK_DECK, -- 972
		highlightTopEdge = true, -- 973
		edgeWidth = 0.8 -- 974
	}) -- 974
	scene:addCutout3D( -- 977
		"assets/art/diorama_cutouts.clip|culvert_arch", -- 978
		cx, -- 979
		0, -- 980
		20, -- 981
		46, -- 982
		33, -- 983
		{ -- 984
			bucket = LP_BUCKET.MIDGROUND, -- 985
			anchorX = 0.5, -- 986
			anchorY = 0, -- 987
			color = rgba(182, 198, 214, 255), -- 988
			opacity = 0.98, -- 989
			sortBias = 0.32 -- 990
		} -- 990
	) -- 990
end -- 962
function VillageUndertableScene.prototype.buildSoftDirtPatch(self, scene, softX) -- 995
	scene:addBox({ -- 996
		x0 = softX - 24, -- 997
		x1 = softX + 24, -- 998
		y0 = -4, -- 999
		y1 = 1.5, -- 1000
		z0 = -16, -- 1001
		z1 = 28, -- 1002
		material = MAT_SOFT_EARTH, -- 1003
		bucket = LP_BUCKET.WALK_DECK, -- 1004
		sortBias = 0.15, -- 1005
		edgeWidth = 0.4 -- 1006
	}) -- 1006
end -- 995
function VillageUndertableScene.prototype.buildHardBrickPatch(self, scene, brickX) -- 1010
	local col = 0 -- 1012
	do -- 1012
		col = 0 -- 1013
		while col < 3 do -- 1013
			local bx0 = brickX - 24 + col * 16 -- 1014
			local bx1 = bx0 + 14.5 -- 1015
			scene:addBox({ -- 1016
				x0 = bx0, -- 1017
				x1 = bx1, -- 1018
				y0 = -4, -- 1019
				y1 = 3.2, -- 1020
				z0 = -14, -- 1021
				z1 = 6, -- 1022
				material = MAT_HARD_BRICK, -- 1023
				bucket = LP_BUCKET.WALK_DECK, -- 1024
				sortBias = 0.2 + col * 0.01, -- 1025
				highlightTopEdge = true, -- 1026
				edgeWidth = 1 -- 1027
			}) -- 1027
			scene:addBox({ -- 1029
				x0 = bx0 + 4, -- 1030
				x1 = bx1 + 4, -- 1031
				y0 = -4, -- 1032
				y1 = 2.8, -- 1033
				z0 = 8, -- 1034
				z1 = 26, -- 1035
				material = MAT_HARD_BRICK, -- 1036
				bucket = LP_BUCKET.WALK_DECK, -- 1037
				sortBias = 0.18 + col * 0.01, -- 1038
				highlightTopEdge = true, -- 1039
				edgeWidth = 0.9 -- 1040
			}) -- 1040
			col = col + 1 -- 1013
		end -- 1013
	end -- 1013
end -- 1010
function VillageUndertableScene.prototype.buildIronBasin(self, scene, basinX) -- 1045
	scene:addBox({ -- 1047
		x0 = basinX - 14, -- 1048
		x1 = basinX + 14, -- 1049
		y0 = -2, -- 1050
		y1 = 3, -- 1051
		z0 = -10, -- 1052
		z1 = 14, -- 1053
		material = MING_MATERIALS.mingBrickDark, -- 1054
		bucket = LP_BUCKET.PROP, -- 1055
		sortBias = 0.02 -- 1056
	}) -- 1056
	local tilt = self.basinShakeAngle -- 1059
	local shiftX = math.sin(tilt * 1.4) * 2.5 -- 1060
	local bx = basinX + shiftX -- 1061
	scene:addCutout3D( -- 1062
		"assets/art/diorama_cutouts.clip|iron_basin", -- 1063
		bx, -- 1064
		2, -- 1065
		-8, -- 1066
		38, -- 1067
		17.5, -- 1068
		{ -- 1069
			bucket = LP_BUCKET.PROP, -- 1070
			anchorX = 0.5, -- 1071
			anchorY = 0, -- 1072
			angle = -(tilt * 180) / math.pi, -- 1073
			color = rgba(214, 224, 236, 255), -- 1074
			opacity = 0.99, -- 1075
			sortBias = 0.28 -- 1076
		} -- 1076
	) -- 1076
end -- 1045
function VillageUndertableScene.prototype.drawSurfaceReadabilityDetails(self, fgDraw, fgGlow, p, cam, softX, culvertX, basinX, brickX) -- 1081
	local y0 = cam:sy(0) -- 1091
	local sx0 = cam:sx(softX - 20) -- 1094
	local sx1 = cam:sx(softX + 20) -- 1095
	local d = 0 -- 1096
	do -- 1096
		d = 0 -- 1097
		while d < 9 do -- 1097
			local dx = sx0 + (sx1 - sx0) * (d + 0.5) / 9 -- 1098
			local dy = y0 - 2.5 + (d % 3 - 1) * 1.8 -- 1099
			fgDraw:drawDot( -- 1100
				Vec2(dx, dy), -- 1100
				1.3, -- 1100
				Color(116, 98, 78, 175) -- 1100
			) -- 1100
			d = d + 1 -- 1097
		end -- 1097
	end -- 1097
	fgDraw:drawEllipse( -- 1102
		Vec2( -- 1102
			cam:sx(softX - 7), -- 1102
			y0 - 1.5 -- 1102
		), -- 1102
		cam:len(4.2), -- 1102
		1.6, -- 1102
		Color(38, 30, 24, 185) -- 1102
	) -- 1102
	fgDraw:drawEllipse( -- 1103
		Vec2( -- 1103
			cam:sx(softX + 8), -- 1103
			y0 - 2 -- 1103
		), -- 1103
		cam:len(4.2), -- 1103
		1.6, -- 1103
		Color(38, 30, 24, 185) -- 1103
	) -- 1103
	local cL = cam:sx(culvertX - 11) -- 1106
	local cR = cam:sx(culvertX + 11) -- 1107
	local cTop = cam:sy(25) -- 1108
	fgDraw:drawSegment( -- 1109
		Vec2(cL, cTop), -- 1109
		Vec2(cR, cTop), -- 1109
		1.6, -- 1109
		Color(196, 210, 224, 210) -- 1109
	) -- 1109
	local rippleShift = math.sin(self.animTime * 2.3) * 3 -- 1110
	fgGlow:drawSegment( -- 1111
		Vec2(cL + 3 + rippleShift, y0 + 2), -- 1111
		Vec2(cR - 4 + rippleShift, y0 + 2), -- 1111
		1.1, -- 1111
		Color(164, 192, 214, 105) -- 1111
	) -- 1111
	local bPtL = projectWorld3D( -- 1114
		basinX - 16, -- 1114
		14.5 + math.sin(self.basinShakeAngle) * 14, -- 1114
		-12, -- 1114
		cam, -- 1114
		self.proj -- 1114
	) -- 1114
	local bPtR = projectWorld3D( -- 1115
		basinX + 16, -- 1115
		14.5 - math.sin(self.basinShakeAngle) * 14, -- 1115
		-12, -- 1115
		cam, -- 1115
		self.proj -- 1115
	) -- 1115
	local shakeBoost = self.basinShakeTimer > 0 and clamp01(self.basinShakeTimer / self.basinShakeMax) or 0 -- 1116
	local rimAlpha = math.floor(205 + 48 * shakeBoost + 0.5) -- 1117
	fgDraw:drawSegment( -- 1118
		Vec2(bPtL.x, bPtL.y), -- 1118
		Vec2(bPtR.x, bPtR.y), -- 1118
		2.1 + shakeBoost * 1.1, -- 1118
		Color(230, 236, 242, rimAlpha) -- 1118
	) -- 1118
	fillRadialGlow( -- 1119
		fgGlow, -- 1120
		(bPtL.x + bPtR.x) * 0.5, -- 1121
		(bPtL.y + bPtR.y) * 0.5, -- 1122
		cam:len(22 + shakeBoost * 18), -- 1123
		cam:len(10 + shakeBoost * 8), -- 1124
		Color( -- 1125
			216, -- 1125
			226, -- 1125
			236, -- 1125
			math.floor(48 + 95 * shakeBoost + 0.5) -- 1125
		), -- 1125
		Color(186, 202, 220, 0), -- 1126
		14 -- 1127
	) -- 1127
	local brL = cam:sx(brickX - 24) -- 1131
	local brR = cam:sx(brickX + 24) -- 1132
	local brTop = cam:sy(3.2) -- 1133
	fgDraw:drawSegment( -- 1134
		Vec2(brL, brTop), -- 1134
		Vec2(brR, brTop), -- 1134
		1.8, -- 1134
		Color(224, 228, 234, 225) -- 1134
	) -- 1134
	local k = 1 -- 1135
	do -- 1135
		k = 1 -- 1136
		while k <= 2 do -- 1136
			local seamX = brL + (brR - brL) * k / 3 -- 1137
			fgDraw:drawSegment( -- 1138
				Vec2(seamX, y0 - 3), -- 1138
				Vec2(seamX, brTop + 1), -- 1138
				1.5, -- 1138
				Color(20, 24, 32, 240) -- 1138
			) -- 1138
			fgDraw:drawSegment( -- 1139
				Vec2(seamX + 1.8, y0 - 2), -- 1139
				Vec2(seamX + 1.8, brTop), -- 1139
				0.9, -- 1139
				Color(214, 218, 224, 175) -- 1139
			) -- 1139
			k = k + 1 -- 1136
		end -- 1136
	end -- 1136
	local i = 0 -- 1143
	do -- 1143
		i = 0 -- 1144
		while i < #self.rings do -- 1144
			do -- 1144
				local rg = self.rings[i + 1] -- 1145
				if rg.age < 0 then -- 1146
					goto __continue80 -- 1147
				end -- 1147
				local t = clamp01(rg.age / rg.duration) -- 1149
				local r = math.max( -- 1150
					4, -- 1150
					cam:len(rg.maxRadius) * (0.14 + 0.86 * t) -- 1150
				) -- 1150
				local alpha = (1 - t) * (rg.kind == "iron" and 0.88 or (rg.kind == "brick" and 0.82 or 0.4)) -- 1151
				local rx = cam:sx(rg.x) -- 1152
				local ry = cam:sy(rg.y) -- 1153
				local ringCol = rg.kind == "iron" and Color( -- 1154
					220, -- 1155
					234, -- 1155
					246, -- 1155
					math.floor(235 * alpha + 0.5) -- 1155
				) or (rg.kind == "brick" and Color( -- 1156
					236, -- 1157
					216, -- 1157
					178, -- 1157
					math.floor(225 * alpha + 0.5) -- 1157
				) or Color( -- 1158
					148, -- 1158
					134, -- 1158
					114, -- 1158
					math.floor(165 * alpha + 0.5) -- 1158
				)) -- 1158
				drawEllipseRing( -- 1159
					fgGlow, -- 1159
					rx, -- 1159
					ry, -- 1159
					r, -- 1159
					r * 0.34, -- 1159
					rg.kind == "iron" and 1.8 or 1.4, -- 1159
					ringCol, -- 1159
					22 -- 1159
				) -- 1159
				if rg.kind == "iron" then -- 1160
					drawEllipseRing( -- 1161
						fgDraw, -- 1161
						rx, -- 1161
						ry, -- 1161
						r * 0.96, -- 1161
						r * 0.32, -- 1161
						1.1, -- 1161
						Color( -- 1161
							214, -- 1161
							224, -- 1161
							236, -- 1161
							math.floor(150 * alpha + 0.5) -- 1161
						), -- 1161
						22 -- 1161
					) -- 1161
				end -- 1161
			end -- 1161
			::__continue80:: -- 1161
			i = i + 1 -- 1144
		end -- 1144
	end -- 1144
	do -- 1144
		i = 0 -- 1164
		while i < #self.shards do -- 1164
			local sp = self.shards[i + 1] -- 1165
			local a = clamp01(sp.life / sp.maxLife) -- 1166
			local col = sp.kind == "soft" and Color( -- 1167
				138, -- 1168
				120, -- 1168
				98, -- 1168
				math.floor(170 * a + 0.5) -- 1168
			) or (sp.kind == "iron" and Color( -- 1169
				224, -- 1170
				232, -- 1170
				242, -- 1170
				math.floor(225 * a + 0.5) -- 1170
			) or Color( -- 1171
				216, -- 1171
				198, -- 1171
				174, -- 1171
				math.floor(220 * a + 0.5) -- 1171
			)) -- 1171
			fgDraw:drawDot( -- 1172
				Vec2( -- 1172
					cam:sx(sp.x), -- 1172
					cam:sy(sp.y) -- 1172
				), -- 1172
				sp.size, -- 1172
				col -- 1172
			) -- 1172
			i = i + 1 -- 1164
		end -- 1164
	end -- 1164
	if p.bottleLandT > 0 and p.bottleLandX >= 0 and #self.rings == 0 then -- 1176
		local rx = cam:sx(p.bottleLandX) -- 1177
		local ry = cam:sy(math.max(1, p.bottleLandY)) -- 1178
		fgDraw:drawDot( -- 1179
			Vec2(rx, ry), -- 1179
			2.5, -- 1179
			Color(216, 206, 186, 150) -- 1179
		) -- 1179
	end -- 1179
end -- 1081
function VillageUndertableScene.prototype.drawPropsOverlay(self, fgDraw, fgGlow, worldArt, ctx) -- 1184
	local p = ctx.p -- 1190
	local cam = ctx.cam -- 1191
	local bottle = p.room.bottle -- 1194
	if bottle ~= nil and p:bottleOnShelf() then -- 1195
		self:drawCeramicBottle( -- 1196
			fgDraw, -- 1196
			fgGlow, -- 1196
			worldArt, -- 1196
			"fe04_bottle_shelf", -- 1196
			cam:sx(bottle.x), -- 1196
			cam:sy(56), -- 1196
			cam.ppu, -- 1196
			0, -- 1196
			true -- 1196
		) -- 1196
	end -- 1196
	if p.hasBottle and p.aimHold <= 0 then -- 1200
		local pl = p.player -- 1201
		self:drawCeramicBottle( -- 1202
			fgDraw, -- 1203
			fgGlow, -- 1204
			worldArt, -- 1205
			"fe04_bottle_held", -- 1206
			cam:sx(pl.x + pl.facing * 10), -- 1207
			cam:sy(pl.y + pl.h * 0.52), -- 1208
			cam.ppu, -- 1209
			pl.facing * 0.22, -- 1210
			false -- 1211
		) -- 1211
	end -- 1211
	if p.bottleFly ~= nil then -- 1214
		self:drawCeramicBottle( -- 1215
			fgDraw, -- 1216
			fgGlow, -- 1217
			worldArt, -- 1218
			"fe04_bottle_air", -- 1219
			cam:sx(p.bottleFly.x), -- 1220
			cam:sy(p.bottleFly.y), -- 1221
			cam.ppu, -- 1222
			self.animTime * 13.5, -- 1223
			false -- 1224
		) -- 1224
	end -- 1224
	if p.hasBottle and p.aimHold > 0 then -- 1229
		local pl = p.player -- 1230
		local endX = p.bottleAimX -- 1231
		local endY = p.bottleAimY -- 1232
		if endX < 0 then -- 1233
			local wAim = cam:screenToWorld(p.aimX, p.aimY) -- 1234
			endX = wAim.x -- 1235
			endY = 0 -- 1236
		end -- 1236
		local dir = endX >= pl.x and 1 or -1 -- 1238
		local x0 = pl.x + dir * 10 -- 1239
		local y0 = pl.y + pl.h * 0.7 -- 1240
		local vx = (endX - x0) / BOTTLE_FLY_T -- 1241
		local vy = (endY - y0 + 0.5 * GRAVITY * BOTTLE_FLY_T * BOTTLE_FLY_T) / BOTTLE_FLY_T -- 1242
		local previewSurface = self:classifyLandingSurface(p, endX) -- 1244
		local arcRgb = previewSurface == "iron" and rgba(214, 228, 242, 255) or (previewSurface == "brick" and rgba(232, 206, 152, 255) or rgba(154, 142, 126, 255)) -- 1245
		local steps = 18 -- 1251
		local k = 1 -- 1252
		do -- 1252
			k = 1 -- 1253
			while k <= steps do -- 1253
				local tt = k / steps * BOTTLE_FLY_T -- 1254
				local wx = x0 + vx * tt -- 1255
				local wy = y0 + vy * tt - 0.5 * GRAVITY * tt * tt -- 1256
				local alpha = 195 * (0.4 + 0.6 * (k / steps)) -- 1257
				fgDraw:drawDot( -- 1258
					Vec2( -- 1258
						cam:sx(wx), -- 1258
						cam:sy(wy) -- 1258
					), -- 1258
					2.5, -- 1258
					toColor(arcRgb, alpha) -- 1258
				) -- 1258
				fgGlow:drawDot( -- 1259
					Vec2( -- 1259
						cam:sx(wx), -- 1259
						cam:sy(wy) -- 1259
					), -- 1259
					3.2, -- 1259
					toColor(arcRgb, alpha * 0.55) -- 1259
				) -- 1259
				k = k + 1 -- 1253
			end -- 1253
		end -- 1253
		local lx = cam:sx(endX) -- 1262
		local ly = cam:sy(endY + 2) -- 1263
		local pulse = 0.88 + 0.12 * math.sin(self.animTime * 5.2) -- 1264
		drawEllipseRing( -- 1265
			fgDraw, -- 1265
			lx, -- 1265
			ly, -- 1265
			11 * pulse, -- 1265
			4.2 * pulse, -- 1265
			1.6, -- 1265
			toColor(arcRgb, 235), -- 1265
			20 -- 1265
		) -- 1265
		if previewSurface == "iron" then -- 1266
			drawEllipseRing( -- 1267
				fgGlow, -- 1267
				lx, -- 1267
				ly, -- 1267
				24 * pulse, -- 1267
				9.2 * pulse, -- 1267
				1.3, -- 1267
				toColor(arcRgb, 195), -- 1267
				22 -- 1267
			) -- 1267
		elseif previewSurface == "brick" then -- 1268
			drawEllipseRing( -- 1269
				fgGlow, -- 1269
				lx, -- 1269
				ly, -- 1269
				18 * pulse, -- 1269
				7 * pulse, -- 1269
				1.2, -- 1269
				toColor(arcRgb, 165), -- 1269
				20 -- 1269
			) -- 1269
		end -- 1269
	end -- 1269
	return true -- 1273
end -- 1184
function VillageUndertableScene.prototype.drawCeramicBottle(self, fgDraw, fgGlow, worldArt, id, cx, cy, ppu, tilt, shelfGlint) -- 1276
	local size = math.max(10, ppu * 10.5) -- 1287
	if not worldArt:tryPlace( -- 1288
		"prop_bottle", -- 1288
		id, -- 1288
		cx, -- 1288
		cy, -- 1288
		size, -- 1288
		size, -- 1288
		{angle = tilt * 180 / math.pi, layer = 8} -- 1288
	) then -- 1288
		fgDraw:drawCircle( -- 1292
			Vec2(cx, cy), -- 1292
			size * 0.36, -- 1292
			Color(172, 138, 102, 245) -- 1292
		) -- 1292
	end -- 1292
	if shelfGlint then -- 1294
		local p = 0.72 + 0.28 * math.sin(self.animTime * 3) -- 1295
		fillRadialGlow( -- 1296
			fgGlow, -- 1296
			cx, -- 1296
			cy + 2, -- 1296
			14 * p, -- 1296
			14 * p, -- 1296
			Color( -- 1296
				224, -- 1296
				214, -- 1296
				190, -- 1296
				math.floor(62 * p + 0.5) -- 1296
			), -- 1296
			Color(224, 214, 190, 0), -- 1296
			12 -- 1296
		) -- 1296
	end -- 1296
end -- 1276
function VillageUndertableScene.prototype.drawActorsOverlay(self, fgDraw, fgGlow, worldArt, ctx) -- 1301
	local p = ctx.p -- 1307
	local cam = ctx.cam -- 1308
	if p.room.scavenger ~= nil then -- 1309
		self:drawScavengerShoeOverlay( -- 1310
			fgDraw, -- 1310
			fgGlow, -- 1310
			worldArt, -- 1310
			p, -- 1310
			cam -- 1310
		) -- 1310
	end -- 1310
	if ctx.paused then -- 1314
		local arch = p.room.arch -- 1315
		local pTopBL = projectWorld3D( -- 1316
			arch.x0 - 8, -- 1316
			arch.h, -- 1316
			-15, -- 1316
			cam, -- 1316
			self.proj -- 1316
		) -- 1316
		local pTopTR = projectWorld3D( -- 1317
			arch.x1 + 8, -- 1317
			arch.h + 8, -- 1317
			-15, -- 1317
			cam, -- 1317
			self.proj -- 1317
		) -- 1317
		worldArt:tryPlace( -- 1318
			"cover_wood", -- 1319
			"fe04_pause_table_top", -- 1320
			(pTopBL.x + pTopTR.x) * 0.5, -- 1321
			pTopBL.y, -- 1322
			math.max( -- 1323
				20, -- 1323
				math.abs(pTopTR.x - pTopBL.x) -- 1323
			), -- 1323
			math.max( -- 1324
				8, -- 1324
				math.abs(pTopTR.y - pTopBL.y) -- 1324
			), -- 1324
			{ -- 1325
				color = Color(46, 35, 27, 255), -- 1325
				opacity = 0.96, -- 1325
				layer = 5300 -- 1325
			} -- 1325
		) -- 1325
		local legBL = projectWorld3D( -- 1327
			arch.x1 - 6, -- 1327
			0, -- 1327
			-15, -- 1327
			cam, -- 1327
			self.proj -- 1327
		) -- 1327
		local legTR = projectWorld3D( -- 1328
			arch.x1 + 1, -- 1328
			arch.h, -- 1328
			-15, -- 1328
			cam, -- 1328
			self.proj -- 1328
		) -- 1328
		worldArt:tryPlace( -- 1329
			"cover_wood", -- 1330
			"fe04_pause_table_leg", -- 1331
			(legBL.x + legTR.x) * 0.5, -- 1332
			legBL.y, -- 1333
			math.max( -- 1334
				6, -- 1334
				math.abs(legTR.x - legBL.x) -- 1334
			), -- 1334
			math.max( -- 1335
				16, -- 1335
				math.abs(legTR.y - legBL.y) -- 1335
			), -- 1335
			{ -- 1336
				color = Color(34, 25, 19, 255), -- 1336
				opacity = 0.96, -- 1336
				layer = 5310 -- 1336
			} -- 1336
		) -- 1336
	end -- 1336
end -- 1301
function VillageUndertableScene.prototype.drawScavengerShoeOverlay(self, fgDraw, fgGlow, worldArt, p, cam) -- 1341
	local cx = cam:sx(p.scavX) -- 1348
	local by = cam:sy(p.room.scavenger ~= nil and p.room.scavenger.y or 0) -- 1349
	local f = self.shoeFacing >= 0 and 1 or -1 -- 1350
	local moving = p.scavState == "patrol" or p.scavState == "walk" or p.scavState == "back" or p.scavState == "chase" -- 1351
	local pausedToe = self.shoeToePauseTimer > 0 -- 1352
	fillRadialGlow( -- 1355
		fgGlow, -- 1355
		cx + f * cam:len(4), -- 1355
		by + 2, -- 1355
		cam:len(34), -- 1355
		cam:len(9), -- 1355
		Color(196, 208, 220, 52), -- 1355
		Color(156, 172, 190, 0), -- 1355
		14 -- 1355
	) -- 1355
	fgDraw:drawEllipse( -- 1356
		Vec2( -- 1356
			cx + f * cam:len(2), -- 1356
			by + 1 -- 1356
		), -- 1356
		cam:len(19), -- 1356
		cam:len(3.4), -- 1356
		Color(74, 82, 92, 68) -- 1356
	) -- 1356
	local stepB = moving and math.sin(self.scavStridePhase) < 0 -- 1359
	local framePath = stepB and "assets/art/diorama_cutouts.clip|scav_legs_b" or "assets/art/diorama_cutouts.clip|scav_legs_a" -- 1360
	local bobY = moving and math.abs(math.sin(self.scavStridePhase)) * cam:len(1.8) or 0 -- 1363
	local tiltDeg = moving and math.sin(self.scavStridePhase) * 3.5 * f or 0 -- 1364
	local legsH = cam:len(23) -- 1365
	local legsW = legsH * (394 / 342) -- 1366
	worldArt:tryPlacePath( -- 1367
		framePath, -- 1367
		"fe04_scav_painted_legs", -- 1367
		cx, -- 1367
		by - 1 + bobY, -- 1367
		legsW, -- 1367
		legsH, -- 1367
		{ -- 1367
			anchorX = 0.5, -- 1368
			anchorY = 0, -- 1369
			facing = f, -- 1370
			angle = tiltDeg, -- 1371
			color = Color(204, 212, 224, 255), -- 1372
			opacity = 0.94, -- 1373
			smooth = true, -- 1374
			layer = 4650 -- 1375
		} -- 1375
	) -- 1375
	if pausedToe then -- 1377
		fgGlow:drawDot( -- 1378
			Vec2( -- 1378
				cx + f * cam:len(10), -- 1378
				by + 2 -- 1378
			), -- 1378
			3.4, -- 1378
			Color(236, 218, 178, 165) -- 1378
		) -- 1378
	end -- 1378
end -- 1341
function VillageUndertableScene.prototype.drawForegroundOverlay(self, uiDraw, _uiInkDraw, uiArt, _uiGlow, ctx) -- 1389
	local p = ctx.p -- 1396
	local cam = ctx.cam -- 1397
	local inv = 1 / math.max(0.25, ctx.uiScale) -- 1398
	local arch = p.room.arch -- 1399
	local xLeft = arch.x0 - 8 -- 1401
	local xRight = arch.x1 + 8 -- 1402
	local tableBotY = arch.h -- 1403
	local tableTopY = arch.h + 8 -- 1404
	local zFront = -15 -- 1405
	local zMid = 4 -- 1406
	local fTopL = projectWorld3D( -- 1409
		xLeft, -- 1409
		tableTopY, -- 1409
		zFront, -- 1409
		cam, -- 1409
		self.proj -- 1409
	) -- 1409
	local fTopR = projectWorld3D( -- 1410
		xRight, -- 1410
		tableTopY, -- 1410
		zFront, -- 1410
		cam, -- 1410
		self.proj -- 1410
	) -- 1410
	local topBackL = projectWorld3D( -- 1411
		xLeft, -- 1411
		tableTopY, -- 1411
		zMid, -- 1411
		cam, -- 1411
		self.proj -- 1411
	) -- 1411
	local topBackR = projectWorld3D( -- 1412
		xRight, -- 1412
		tableTopY, -- 1412
		zMid, -- 1412
		cam, -- 1412
		self.proj -- 1412
	) -- 1412
	drawUiQuad( -- 1413
		uiDraw, -- 1413
		fTopL, -- 1413
		fTopR, -- 1413
		topBackR, -- 1413
		topBackL, -- 1413
		Color(46, 35, 26, 240), -- 1413
		Color(28, 21, 16, 232), -- 1413
		inv, -- 1413
		Color(118, 98, 78, 115), -- 1413
		0.7 -- 1413
	) -- 1413
	local pBL = projectWorld3D( -- 1416
		xLeft, -- 1416
		0, -- 1416
		zFront, -- 1416
		cam, -- 1416
		self.proj -- 1416
	) -- 1416
	local pBR = projectWorld3D( -- 1417
		xRight, -- 1417
		0, -- 1417
		zFront, -- 1417
		cam, -- 1417
		self.proj -- 1417
	) -- 1417
	local tblW = math.max(24, (pBR.x - pBL.x) * inv) -- 1418
	local tblH = math.max(18, (fTopL.y - pBL.y) * inv) -- 1419
	local tblCx = (pBL.x + pBR.x) * 0.5 * inv -- 1420
	local tblBot = pBL.y * inv -- 1421
	local placedTable = uiArt:tryPlacePath( -- 1422
		"assets/art/diorama_cutouts.clip|table_apron_frame", -- 1423
		"fe04_village_fg_table_frame", -- 1424
		tblCx, -- 1425
		tblBot, -- 1426
		tblW * 1.03, -- 1427
		tblH * 1.04, -- 1428
		{ -- 1429
			anchorX = 0.5, -- 1430
			anchorY = 0, -- 1431
			color = Color(172, 158, 146, 255), -- 1432
			opacity = 0.98, -- 1433
			smooth = true, -- 1434
			layer = 1 -- 1435
		} -- 1435
	) -- 1435
	if not placedTable then -- 1438
		local bNearL = projectWorld3D( -- 1439
			xLeft, -- 1439
			tableBotY, -- 1439
			zFront, -- 1439
			cam, -- 1439
			self.proj -- 1439
		) -- 1439
		local bNearR = projectWorld3D( -- 1440
			xRight, -- 1440
			tableBotY, -- 1440
			zFront, -- 1440
			cam, -- 1440
			self.proj -- 1440
		) -- 1440
		drawUiQuad( -- 1441
			uiDraw, -- 1441
			bNearL, -- 1441
			bNearR, -- 1441
			fTopR, -- 1441
			fTopL, -- 1441
			Color(38, 28, 21, 252), -- 1441
			Color(56, 42, 32, 254), -- 1441
			inv -- 1441
		) -- 1441
	end -- 1441
	uiArt:tryPlacePath( -- 1445
		"assets/art/diorama_cutouts.clip|hemp_tablecloth", -- 1446
		"fe04_village_fg_tablecloth", -- 1447
		pBL.x * inv + tblW * 0.08, -- 1448
		fTopL.y * inv + 2, -- 1449
		tblW * 0.24, -- 1450
		tblH * 0.42, -- 1451
		{ -- 1452
			anchorX = 0.5, -- 1453
			anchorY = 1, -- 1454
			color = Color(136, 132, 126, 255), -- 1455
			opacity = 0.9, -- 1456
			smooth = true, -- 1457
			layer = 2 -- 1458
		} -- 1458
	) -- 1458
	local bowlPt = projectWorld3D( -- 1463
		arch.x0 + 31, -- 1463
		tableTopY, -- 1463
		-5, -- 1463
		cam, -- 1463
		self.proj -- 1463
	) -- 1463
	local bowlW = cam:len(17) * inv -- 1464
	local bowlH = bowlW * (248 / 326) -- 1465
	uiArt:tryPlacePath( -- 1466
		"assets/art/cutscene_story_parts.clip|porridge_bowl", -- 1467
		"fe04_village_table_bowl", -- 1468
		bowlPt.x * inv, -- 1469
		bowlPt.y * inv - 2, -- 1470
		bowlW, -- 1471
		bowlH, -- 1472
		{ -- 1473
			anchorX = 0.5, -- 1474
			anchorY = 0, -- 1475
			color = Color(152, 158, 166, 255), -- 1476
			opacity = 0.94, -- 1477
			smooth = true, -- 1478
			layer = 2 -- 1479
		} -- 1479
	) -- 1479
	if p.player.crouch and p.player.x >= arch.x0 - 16 and p.player.x <= arch.x1 + 16 then -- 1484
		local topBandH = ctx.uiH * 0.14 -- 1485
		fillVGradRect( -- 1486
			uiDraw, -- 1487
			0, -- 1488
			ctx.uiH - topBandH, -- 1489
			ctx.uiW, -- 1490
			topBandH, -- 1491
			Color(12, 10, 9, 0), -- 1492
			Color(12, 10, 9, 138) -- 1493
		) -- 1493
	end -- 1493
	return false -- 1498
end -- 1389
return ____exports -- 1389
