-- [ts]: xiaoman3d_entities.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 15
local Color = ____Dora.Color -- 15
local Color3 = ____Dora.Color3 -- 15
local DirectionalLight3D = ____Dora.DirectionalLight3D -- 15
local Model3D = ____Dora.Model3D -- 15
local Node3D = ____Dora.Node3D -- 15
local PointLight3D = ____Dora.PointLight3D -- 15
local Vec2 = ____Dora.Vec2 -- 15
local Vec3 = ____Dora.Vec3 -- 15
local ____play = require("Script.watch.play") -- 17
local BOTTLE_FLY_TIME = ____play.BOTTLE_FLY_TIME -- 17
local PATH_SKY = "assets/xiaoman3d/sky_backdrop.glb" -- 19
local PATH_SCAV = "assets/xiaoman3d/scavenger.glb" -- 20
local PATH_DOG = "assets/xiaoman3d/dog.glb" -- 21
local PATH_GUARD = "assets/xiaoman3d/guard.glb" -- 22
local PATH_CART = "assets/xiaoman3d/cart.glb" -- 23
local PATH_BOTTLE = "assets/xiaoman3d/bottle.glb" -- 24
local PATH_BASIN = "assets/xiaoman3d/basin.glb" -- 25
local PATH_DOOR = "assets/xiaoman3d/door.glb" -- 26
local PATH_LANTERN = "assets/xiaoman3d/lantern.glb" -- 27
local PATH_LEDGER = "assets/xiaoman3d/ledger.glb" -- 28
local PATH_POUCH = "assets/xiaoman3d/pouch.glb" -- 29
local PATH_LATCH = "assets/xiaoman3d/latch.glb" -- 30
local PATH_GRASS = "assets/xiaoman3d/grass.glb" -- 31
local PATH_TWIG = "assets/xiaoman3d/twig.glb" -- 32
local PATH_BOUGH = "assets/xiaoman3d/bough.glb" -- 33
____exports.BASIN_DEPTH = 18 -- 35
____exports.BASIN_BASE_HEIGHT = 9.5 -- 36
local TWIG_OFFSETS = {235, 455, 865, 1115} -- 38
local GRASS_CENTERS = {340, 745, 1195} -- 39
local function mountModel(parent, path) -- 74
	local m = Model3D(path) -- 75
	if m.parent ~= nil then -- 76
		m:removeFromParent(false) -- 77
	end -- 77
	parent:addChild(m) -- 79
	m.visible = false -- 80
	return m -- 81
end -- 74
local function clamp01(v) -- 84
	if v <= 0 then -- 85
		return 0 -- 85
	end -- 85
	if v >= 1 then -- 86
		return 1 -- 86
	end -- 86
	return v -- 87
end -- 84
local function smoothstep(e0, e1, x) -- 90
	local t = clamp01((x - e0) / math.max(0.0001, e1 - e0)) -- 91
	return t * t * (3 - 2 * t) -- 92
end -- 90
local function wrapYawDeg(deg) -- 95
	local a = deg % 360 -- 96
	if a > 180 then -- 97
		a = a - 360 -- 98
	elseif a < -180 then -- 99
		a = a + 360 -- 100
	end -- 100
	return a -- 102
end -- 95
local function shortestYawDelta(fromDeg, toDeg) -- 105
	return wrapYawDeg(toDeg - fromDeg) -- 106
end -- 105
local function drawGroundRing(draw, cam, ring, radius, col, segs) -- 109
	if segs == nil then -- 109
		segs = 28 -- 109
	end -- 109
	local pts = {} -- 110
	local i = 0 -- 111
	do -- 111
		i = 0 -- 112
		while i < segs do -- 112
			local a = i / segs * math.pi * 2 -- 113
			local pt = cam:worldToScreen( -- 114
				ring.x + math.cos(a) * radius, -- 114
				ring.y, -- 114
				ring.depth + math.sin(a) * radius -- 114
			) -- 114
			pts[#pts + 1] = Vec2(pt.x, pt.y) -- 115
			i = i + 1 -- 112
		end -- 112
	end -- 112
	draw:drawPolygon( -- 117
		pts, -- 117
		Color(0, 0, 0, 0), -- 117
		1.4, -- 117
		col -- 117
	) -- 117
end -- 109
____exports.Xiaoman3DEntities = __TS__Class() -- 120
local Xiaoman3DEntities = ____exports.Xiaoman3DEntities -- 120
Xiaoman3DEntities.name = "Xiaoman3DEntities" -- 120
function Xiaoman3DEntities.prototype.____constructor(self, root) -- 181
	self.container = Node3D() -- 121
	self.moonLight = DirectionalLight3D() -- 124
	self.fillLight = DirectionalLight3D() -- 125
	self.roomLightA = PointLight3D() -- 126
	self.roomLightB = PointLight3D() -- 127
	self.cartAnim = "" -- 136
	self.prevCartAxle = 0 -- 137
	self.scavAnim = "" -- 144
	self.scavYaw = -80 -- 145
	self.prevScavX = 0 -- 146
	self.prevScavDepth = 0 -- 147
	self.basinShakeTimer = 0 -- 148
	self.prevBottleLandT = 0 -- 149
	self.dogAnim = "" -- 153
	self.dogYaw = -84 -- 154
	self.prevDogX = 0 -- 155
	self.prevDogDepth = 0 -- 156
	self.grasses = {} -- 158
	self.twigs = {} -- 159
	self.creekReveal = 0 -- 162
	self.lastSnappedTwig = -1 -- 163
	self.guardAnim = "" -- 171
	self.doorOpenFrac = 0 -- 172
	self.lastRoom = "" -- 175
	self.time = 0 -- 176
	self.rings = {} -- 177
	self.shards = {} -- 178
	self.animatedModels = {} -- 179
	root:addChild(self.container) -- 182
	self.moonLight.color = Color3(135, 168, 214) -- 185
	self.moonLight.intensity = 1.35 -- 186
	self.moonLight.angles = Vec3(-44, -28, 0) -- 187
	self.moonLight.castShadow = true -- 188
	self.moonLight.shadowBias = 0.0018 -- 189
	self.moonLight.shadowNormalBias = 0.028 -- 190
	self.moonLight.shadowSoftness = 1.6 -- 191
	self.container:addChild(self.moonLight) -- 192
	self.fillLight.color = Color3(62, 82, 112) -- 195
	self.fillLight.intensity = 0.42 -- 196
	self.fillLight.angles = Vec3(28, 146, 0) -- 197
	self.fillLight.castShadow = false -- 198
	self.container:addChild(self.fillLight) -- 199
	self.roomLightA.color = Color3(255, 198, 112) -- 202
	self.roomLightA.intensity = 0 -- 203
	self.roomLightA.range = 4 -- 204
	self.container:addChild(self.roomLightA) -- 205
	self.roomLightB.color = Color3(156, 186, 224) -- 207
	self.roomLightB.intensity = 0 -- 208
	self.roomLightB.range = 3 -- 209
	self.container:addChild(self.roomLightB) -- 210
end -- 181
function Xiaoman3DEntities.prototype.registerAnimated(self, m) -- 213
	local ____self_animatedModels_0 = self.animatedModels -- 214
	____self_animatedModels_0[#____self_animatedModels_0 + 1] = m -- 214
	return m -- 215
end -- 213
function Xiaoman3DEntities.prototype.hideAllEntities(self) -- 218
	if self.cart ~= nil then -- 219
		self.cart.visible = false -- 219
	end -- 219
	if self.latch ~= nil then -- 220
		self.latch.visible = false -- 220
	end -- 220
	if self.outsideLantern ~= nil then -- 221
		self.outsideLantern.visible = false -- 221
	end -- 221
	if self.scav ~= nil then -- 223
		self.scav.visible = false -- 223
	end -- 223
	if self.shelfBottle ~= nil then -- 224
		self.shelfBottle.visible = false -- 224
	end -- 224
	if self.airBottle ~= nil then -- 225
		self.airBottle.visible = false -- 225
	end -- 225
	if self.basin ~= nil then -- 226
		self.basin.visible = false -- 226
	end -- 226
	if self.dog ~= nil then -- 228
		self.dog.visible = false -- 228
	end -- 228
	if self.creekLantern ~= nil then -- 229
		self.creekLantern.visible = false -- 229
	end -- 229
	local i = 0 -- 230
	do -- 230
		i = 0 -- 231
		while i < #self.grasses do -- 231
			self.grasses[i + 1].visible = false -- 231
			i = i + 1 -- 231
		end -- 231
	end -- 231
	do -- 231
		i = 0 -- 232
		while i < #self.twigs do -- 232
			self.twigs[i + 1].visible = false -- 232
			i = i + 1 -- 232
		end -- 232
	end -- 232
	if self.boughL ~= nil then -- 233
		self.boughL.visible = false -- 233
	end -- 233
	if self.boughR ~= nil then -- 234
		self.boughR.visible = false -- 234
	end -- 234
	if self.door ~= nil then -- 236
		self.door.visible = false -- 236
	end -- 236
	if self.guard ~= nil then -- 237
		self.guard.visible = false -- 237
	end -- 237
	if self.towerLantern ~= nil then -- 238
		self.towerLantern.visible = false -- 238
	end -- 238
	if self.ledger ~= nil then -- 239
		self.ledger.visible = false -- 239
	end -- 239
	if self.pouch ~= nil then -- 240
		self.pouch.visible = false -- 240
	end -- 240
end -- 218
function Xiaoman3DEntities.prototype.hide(self) -- 243
	self:setPaused(true) -- 244
end -- 243
function Xiaoman3DEntities.prototype.setPaused(self, paused) -- 247
	local i = 0 -- 248
	do -- 248
		i = 0 -- 249
		while i < #self.animatedModels do -- 249
			local m = self.animatedModels[i + 1] -- 250
			if paused then -- 251
				if not m.paused then -- 252
					m:pause() -- 252
				end -- 252
			elseif m.paused then -- 253
				m:resume() -- 254
			end -- 254
			i = i + 1 -- 249
		end -- 249
	end -- 249
end -- 247
function Xiaoman3DEntities.prototype.update(self, p, dt, camX, glow, groundFx, overlay, cam) -- 259
	local paused = p.paused or dt <= 0 -- 260
	local safeDt = paused and 0 or math.min(0.05, dt) -- 261
	self:setPaused(paused) -- 262
	if not paused then -- 263
		self.time = self.time + safeDt -- 264
	end -- 264
	if self.lastRoom ~= p.room.key then -- 267
		self.lastRoom = p.room.key -- 268
		self:hideAllEntities() -- 269
		self.rings = {} -- 270
		self.shards = {} -- 271
		self.basinShakeTimer = 0 -- 272
		self.prevBottleLandT = 0 -- 273
		self.prevCartAxle = p.cartAxle -- 274
		self.prevScavX = p.scavX -- 275
		self.prevScavDepth = p.scavDepth -- 276
		self.prevDogX = p.dogX -- 277
		self.prevDogDepth = p.dogDepth -- 278
		self.doorOpenFrac = p.towerDoorOpen and 1 or 0 -- 279
		self.creekReveal = 0 -- 280
		self.lastSnappedTwig = -1 -- 281
	end -- 281
	if self.sky == nil then -- 285
		self.sky = mountModel(self.container, PATH_SKY) -- 286
	end -- 286
	self.sky.visible = true -- 288
	self.sky.position = Vec3(camX / 100, -0.3, -4.5) -- 289
	self.sky.scale = Vec3(1.15, 1, 1) -- 290
	if p.room.key == "outside" then -- 293
		self:updateOutside(p, safeDt) -- 294
	elseif p.room.key == "village" then -- 295
		self:updateVillage(p, safeDt, groundFx) -- 296
	elseif p.room.key == "forest" then -- 297
		self:updateForest(p, safeDt, glow, groundFx) -- 298
	elseif p.room.key == "tower" then -- 299
		self:updateTower(p, safeDt) -- 300
	end -- 300
	self:stepAndDrawFx(safeDt, glow, overlay, cam) -- 304
end -- 259
function Xiaoman3DEntities.prototype.updateOutside(self, p, dt) -- 309
	local ox = p.ox / 100 -- 310
	self.moonLight.color = Color3(144, 178, 224) -- 313
	self.moonLight.intensity = 1.68 -- 314
	self.moonLight.angles = Vec3(-44, -26, 0) -- 315
	self.fillLight.color = Color3(68, 92, 126) -- 316
	self.fillLight.intensity = 0.54 -- 317
	local pulse = 0.92 + math.sin(self.time * 2.4) * 0.08 -- 320
	self.roomLightA.color = Color3(255, 196, 108) -- 321
	self.roomLightA.intensity = 2.6 * pulse -- 322
	self.roomLightA.range = 5.2 -- 323
	self.roomLightA.position = Vec3(ox + 11.2, 1.55, -0.75) -- 324
	self.roomLightB.color = Color3(166, 192, 224) -- 327
	self.roomLightB.intensity = 1.05 -- 328
	self.roomLightB.range = 3.2 -- 329
	self.roomLightB.position = Vec3(p.cartAxle / 100, 1.65, 0.85) -- 330
	local c = p.room.cart -- 333
	if c.bodyW > 0 then -- 334
		if self.cart == nil then -- 335
			self.cart = self:registerAnimated(mountModel(self.container, PATH_CART)) -- 336
		end -- 336
		self.cart.visible = true -- 338
		self.cart.position = Vec3(p.cartAxle / 100, c.baseY / 100, -(c.depth or 0) / 100) -- 339
		self.cart.angles = Vec3(0, 0, 0) -- 340
		local rolling = math.abs(p.cartAxle - self.prevCartAxle) > 0.04 -- 342
		self.prevCartAxle = p.cartAxle -- 343
		local nextAnim = rolling and "roll" or "idle" -- 344
		if self.cartAnim ~= nextAnim then -- 345
			self.cartAnim = nextAnim -- 346
			self.cart:play(nextAnim, true) -- 347
		end -- 347
		self.cart.speed = rolling and 1.15 or 0.75 -- 349
	end -- 349
	local latchBounds = p:cartLatchBounds() -- 353
	if latchBounds ~= nil then -- 354
		if self.latch == nil then -- 355
			self.latch = mountModel(self.container, PATH_LATCH) -- 356
		end -- 356
		self.latch.visible = true -- 358
		self.latch.position = Vec3((latchBounds.x + latchBounds.width * 0.5) / 100, latchBounds.y / 100, 0.02) -- 359
		self.latch.scale = Vec3( -- 360
			math.max(0.7, latchBounds.width / 48), -- 360
			1, -- 360
			1.35 -- 360
		) -- 360
	elseif self.latch ~= nil then -- 361
		self.latch.visible = false -- 362
	end -- 362
	if self.outsideLantern == nil then -- 366
		self.outsideLantern = mountModel(self.container, PATH_LANTERN) -- 367
	end -- 367
	self.outsideLantern.visible = true -- 369
	self.outsideLantern.position = Vec3(ox + 11.2, 1.48, -0.95) -- 370
	self.outsideLantern.angles = Vec3( -- 371
		0, -- 371
		0, -- 371
		math.sin(self.time * 1.9) * 3.5 -- 371
	) -- 371
end -- 309
function Xiaoman3DEntities.prototype.updateVillage(self, p, dt, groundFx) -- 376
	local ox = p.ox / 100 -- 377
	self.moonLight.color = Color3(132, 166, 214) -- 380
	self.moonLight.intensity = 1.48 -- 381
	self.moonLight.angles = Vec3(-52, -32, 0) -- 382
	self.fillLight.color = Color3(62, 80, 110) -- 383
	self.fillLight.intensity = 0.5 -- 384
	self.roomLightA.color = Color3(162, 194, 232) -- 387
	self.roomLightA.intensity = 1.95 -- 388
	self.roomLightA.range = 4 -- 389
	self.roomLightA.position = Vec3(ox + 5.75, 1.38, 0.45) -- 390
	self.roomLightB.color = Color3(212, 178, 134) -- 393
	self.roomLightB.intensity = 1.05 -- 394
	self.roomLightB.range = 2.5 -- 395
	self.roomLightB.position = Vec3(ox + 1.12, 0.85, 0.36) -- 396
	if self.shelfBottle == nil then -- 399
		self.shelfBottle = mountModel(self.container, PATH_BOTTLE) -- 400
	end -- 400
	local showShelfBottle = p:bottleOnShelf() -- 402
	self.shelfBottle.visible = showShelfBottle -- 403
	if showShelfBottle and p.room.bottle ~= nil then -- 404
		self.shelfBottle.position = Vec3(p.room.bottle.x / 100, p.room.bottle.y / 100, 0) -- 405
	end -- 405
	if self.airBottle == nil then -- 409
		self.airBottle = mountModel(self.container, PATH_BOTTLE) -- 410
	end -- 410
	if p.bottleFly ~= nil then -- 412
		self.airBottle.visible = true -- 413
		local prog = clamp01(p.bottleFly.t / BOTTLE_FLY_TIME) -- 414
		local z = -(p.bottleFly.startDepth + (p.bottleFly.target.depth - p.bottleFly.startDepth) * prog) / 100 -- 415
		self.airBottle.position = Vec3(p.bottleFly.x / 100, p.bottleFly.y / 100, z) -- 416
		self.airBottle.angles = Vec3(self.time * 240, 0, -self.time * 540) -- 417
	else -- 417
		self.airBottle.visible = false -- 419
	end -- 419
	if p.bottleLandT > self.prevBottleLandT + 0.1 and p.bottleLandX >= 0 then -- 423
		local lx = p.bottleLandX -- 424
		local kind = p.bottleLandSurface -- 425
		self:spawnBottleImpactFx(lx, p.bottleLandY, p.bottleLandDepth, kind) -- 426
		if kind == "iron" then -- 427
			self.basinShakeTimer = 1.15 -- 428
		end -- 428
	end -- 428
	self.prevBottleLandT = p.bottleLandT -- 431
	if self.basin == nil then -- 434
		self.basin = mountModel(self.container, PATH_BASIN) -- 435
	end -- 435
	local basinX = (p.room.basinX ~= nil and p.room.basinX or p.ox + 548) / 100 -- 437
	self.basin.visible = true -- 438
	self.basin.position = Vec3(basinX, ____exports.BASIN_BASE_HEIGHT / 100, -____exports.BASIN_DEPTH / 100) -- 439
	if self.basinShakeTimer > 0 then -- 440
		self.basinShakeTimer = math.max(0, self.basinShakeTimer - dt) -- 441
		local amp = self.basinShakeTimer / 1.15 -- 442
		local wobble = amp * amp -- 443
		self.basin.angles = Vec3( -- 444
			math.sin(self.time * 48) * 14 * wobble, -- 445
			math.sin(self.time * 24) * 6 * wobble, -- 446
			math.cos(self.time * 42) * 16 * wobble -- 447
		) -- 447
	else -- 447
		self.basin.angles = Vec3(0, 0, 0) -- 450
	end -- 450
	if p.room.scavenger ~= nil then -- 454
		if self.scav == nil then -- 455
			self.scav = self:registerAnimated(mountModel(self.container, PATH_SCAV)) -- 456
		end -- 456
		self.scav.visible = true -- 458
		self.scav.position = Vec3(p.scavX / 100, p.room.scavenger.y / 100, -p.scavDepth / 100) -- 459
		local dx = p.scavX - self.prevScavX -- 461
		local dDepth = p.scavDepth - self.prevScavDepth -- 462
		self.prevScavX = p.scavX -- 463
		self.prevScavDepth = p.scavDepth -- 464
		local stepMove = math.sqrt(dx * dx + dDepth * dDepth) -- 465
		local targetYaw = p.scavDir >= 0 and 80 or -80 -- 467
		if p.scavState == "chase" then -- 468
			local vx = p.player.x - p.scavX -- 469
			local vz = -(p.player.depth - p.scavDepth) -- 470
			if vx * vx + vz * vz > 1 then -- 471
				targetYaw = wrapYawDeg(math.atan(vx, vz) * (180 / math.pi)) -- 472
			end -- 472
		elseif p.scavState == "turn" or p.scavState == "walk" then -- 474
			local vx = p.scavTargetX - p.scavX -- 475
			local vz = -(p.scavTargetDepth - p.scavDepth) -- 476
			if vx * vx + vz * vz > 1 then -- 477
				targetYaw = wrapYawDeg(math.atan(vx, vz) * (180 / math.pi)) -- 478
			end -- 478
		elseif stepMove > 0.02 then -- 480
			targetYaw = wrapYawDeg(math.atan(dx, -dDepth) * (180 / math.pi)) -- 481
		end -- 481
		self.scavYaw = wrapYawDeg(self.scavYaw + shortestYawDelta(self.scavYaw, targetYaw) * math.min(1, dt * 10)) -- 483
		self.scav.angles = Vec3(0, self.scavYaw, 0) -- 484
		local nextAnim = "idle" -- 486
		if p.scavState == "chase" then -- 487
			nextAnim = "chase" -- 488
		elseif p.scavState == "turn" then -- 489
			nextAnim = "turn" -- 490
		elseif p.scavState == "walk" or p.scavState == "back" or p.scavState == "patrol" and stepMove > 0.01 then -- 491
			nextAnim = "walk" -- 492
		else -- 492
			nextAnim = "idle" -- 494
		end -- 494
		if self.scavAnim ~= nextAnim then -- 496
			self.scavAnim = nextAnim -- 497
			self.scav:play(nextAnim, true) -- 498
		end -- 498
		local alert = p.scavState == "chase" or p.scavState == "turn" -- 502
		local coneCol = alert and Color(188, 72, 54, 48) or Color(128, 152, 184, 28) -- 503
		local edgeCol = alert and Color(214, 96, 68, 86) or Color(156, 182, 212, 52) -- 504
		local sx = p.scavX -- 505
		local sy = -p.scavDepth -- 506
		local rad = self.scavYaw * (math.pi / 180) -- 507
		local fx = math.sin(rad) -- 508
		local fy = math.cos(rad) -- 509
		local px = -fy -- 510
		local py = fx -- 511
		local coneLen = alert and 115 or 88 -- 512
		local halfSpread = 34 -- 513
		groundFx:drawPolygon( -- 514
			{ -- 514
				Vec2(sx, sy), -- 515
				Vec2(sx + fx * coneLen + px * halfSpread, sy + fy * coneLen + py * halfSpread), -- 516
				Vec2(sx + fx * coneLen - px * halfSpread, sy + fy * coneLen - py * halfSpread) -- 517
			}, -- 517
			coneCol, -- 518
			0.8, -- 518
			edgeCol -- 518
		) -- 518
	end -- 518
	if p.passed then -- 522
		local pulse = 0.65 + 0.35 * math.sin(self.time * 2.2) -- 523
		groundFx:drawPolygon( -- 524
			{ -- 524
				Vec2(p.ox + 566, -34), -- 525
				Vec2(p.ox + 634, -34), -- 526
				Vec2(p.ox + 634, -18), -- 527
				Vec2(p.ox + 566, -18) -- 528
			}, -- 528
			Color( -- 529
				92, -- 529
				134, -- 529
				154, -- 529
				math.floor(42 * pulse + 0.5) -- 529
			), -- 529
			1, -- 529
			Color( -- 529
				164, -- 529
				206, -- 529
				224, -- 529
				math.floor(96 * pulse + 0.5) -- 529
			) -- 529
		) -- 529
	end -- 529
end -- 376
function Xiaoman3DEntities.prototype.spawnBottleImpactFx(self, x, y, depth, kind) -- 533
	if kind == "iron" then -- 534
		local ____self_rings_1 = self.rings -- 535
		____self_rings_1[#____self_rings_1 + 1] = { -- 535
			x = x, -- 535
			y = y, -- 535
			depth = depth, -- 535
			age = 0, -- 535
			duration = 1.05, -- 535
			maxRadius = 96, -- 535
			kind = kind -- 535
		} -- 535
		local ____self_rings_2 = self.rings -- 536
		____self_rings_2[#____self_rings_2 + 1] = { -- 536
			x = x, -- 536
			y = y, -- 536
			depth = depth, -- 536
			age = -0.22, -- 536
			duration = 1.15, -- 536
			maxRadius = 122, -- 536
			kind = kind -- 536
		} -- 536
	elseif kind == "brick" then -- 537
		local ____self_rings_3 = self.rings -- 538
		____self_rings_3[#____self_rings_3 + 1] = { -- 538
			x = x, -- 538
			y = y, -- 538
			depth = depth, -- 538
			age = 0, -- 538
			duration = 0.62, -- 538
			maxRadius = 68, -- 538
			kind = kind -- 538
		} -- 538
	else -- 538
		local ____self_rings_4 = self.rings -- 540
		____self_rings_4[#____self_rings_4 + 1] = { -- 540
			x = x, -- 540
			y = y, -- 540
			depth = depth, -- 540
			age = 0, -- 540
			duration = 0.45, -- 540
			maxRadius = 26, -- 540
			kind = kind -- 540
		} -- 540
	end -- 540
	local count = kind == "soft" and 5 or 9 -- 543
	local col = kind == "iron" and Color(224, 232, 244, 220) or (kind == "brick" and Color(204, 154, 108, 220) or Color(118, 98, 76, 170)) -- 544
	local i = 0 -- 547
	do -- 547
		i = 0 -- 548
		while i < count do -- 548
			local frac = i / count - 0.5 -- 549
			local ____self_shards_5 = self.shards -- 550
			____self_shards_5[#____self_shards_5 + 1] = { -- 550
				x = x + frac * 10, -- 551
				depth = depth, -- 552
				y = y + 4, -- 553
				vx = frac * (kind == "soft" and 45 or 135), -- 554
				vy = (kind == "soft" and 48 or 115) + i % 3 * 28, -- 555
				life = 0, -- 556
				maxLife = kind == "soft" and 0.35 or 0.48, -- 557
				color = col -- 558
			} -- 558
			i = i + 1 -- 548
		end -- 548
	end -- 548
end -- 533
function Xiaoman3DEntities.prototype.updateForest(self, p, dt, glow, groundFx) -- 565
	local ox = p.ox / 100 -- 566
	self.moonLight.color = Color3(126, 168, 198) -- 569
	self.moonLight.intensity = 1.52 -- 570
	self.moonLight.angles = Vec3(-46, -24, 0) -- 571
	self.fillLight.color = Color3(56, 84, 98) -- 572
	self.fillLight.intensity = 0.52 -- 573
	local flick = 0.9 + math.sin(self.time * 3.6) * 0.06 + math.cos(self.time * 6.1) * 0.04 -- 576
	self.roomLightA.color = Color3(255, 198, 112) -- 577
	self.roomLightA.intensity = 2.9 * flick -- 578
	self.roomLightA.range = 5.4 -- 579
	self.roomLightA.position = Vec3(ox + 12.24, 0.72, -0.62) -- 580
	self.roomLightB.color = Color3(144, 184, 214) -- 583
	self.roomLightB.intensity = 1.15 -- 584
	self.roomLightB.range = 4.6 -- 585
	self.roomLightB.position = Vec3(ox + 7.45, 1.85, 0.65) -- 586
	if self.dog == nil then -- 589
		self.dog = self:registerAnimated(mountModel(self.container, PATH_DOG)) -- 590
	end -- 590
	self.dog.visible = true -- 592
	self.dog.position = Vec3(p.dogX / 100, 0, -p.dogDepth / 100) -- 593
	local ddx = p.dogX - self.prevDogX -- 595
	local ddDepth = p.dogDepth - self.prevDogDepth -- 596
	self.prevDogX = p.dogX -- 597
	self.prevDogDepth = p.dogDepth -- 598
	local dogMove = math.sqrt(ddx * ddx + ddDepth * ddDepth) -- 599
	local targetDogYaw = self.dogYaw >= 0 and 84 or -84 -- 601
	if p.dogState == "chase" or p.dogState == "ear" then -- 602
		local vx = p.player.x - p.dogX -- 603
		local vz = -(p.player.depth - p.dogDepth) -- 604
		if vx * vx + vz * vz > 1 then -- 605
			targetDogYaw = wrapYawDeg(math.atan(vx, vz) * (180 / math.pi)) -- 606
		end -- 606
	elseif dogMove > 0.02 then -- 608
		targetDogYaw = wrapYawDeg(math.atan(ddx, -ddDepth) * (180 / math.pi)) -- 609
	end -- 609
	self.dogYaw = wrapYawDeg(self.dogYaw + shortestYawDelta(self.dogYaw, targetDogYaw) * math.min(1, dt * 12)) -- 611
	self.dog.angles = Vec3(0, self.dogYaw, 0) -- 612
	local nextDogAnim = "walk" -- 614
	if p.dogState == "ear" then -- 615
		nextDogAnim = "ear" -- 616
	elseif p.dogState == "chase" then -- 617
		nextDogAnim = "chase" -- 618
	elseif p.dogState == "sniff" then -- 619
		nextDogAnim = "sniff" -- 620
	elseif dogMove > 0.01 then -- 621
		nextDogAnim = "walk" -- 622
	else -- 622
		nextDogAnim = "idle" -- 624
	end -- 624
	if self.dogAnim ~= nextDogAnim then -- 626
		self.dogAnim = nextDogAnim -- 627
		self.dog:play(nextDogAnim, true) -- 628
	end -- 628
	if #self.grasses == 0 then -- 632
		local gIdx = 0 -- 633
		do -- 633
			gIdx = 0 -- 634
			while gIdx < #GRASS_CENTERS * 2 do -- 634
				local ____self_grasses_6 = self.grasses -- 635
				____self_grasses_6[#____self_grasses_6 + 1] = mountModel(self.container, PATH_GRASS) -- 635
				gIdx = gIdx + 1 -- 634
			end -- 634
		end -- 634
	end -- 634
	local gi = 0 -- 638
	do -- 638
		gi = 0 -- 639
		while gi < #GRASS_CENTERS do -- 639
			local gx = ox + GRASS_CENTERS[gi + 1] / 100 -- 640
			local sway = math.sin(self.time * 1.8 + gi * 1.4) * 2.5 -- 641
			local fgGrass = self.grasses[gi * 2 + 1] -- 642
			fgGrass.visible = true -- 643
			fgGrass.position = Vec3(gx, 0, 0.36) -- 644
			fgGrass.angles = Vec3(0, 0, sway) -- 645
			fgGrass.scale = Vec3(1.12, 1, 1) -- 646
			local bgGrass = self.grasses[gi * 2 + 1 + 1] -- 648
			bgGrass.visible = true -- 649
			bgGrass.position = Vec3(gx + 0.08, 0, -0.48) -- 650
			bgGrass.angles = Vec3(0, 180, -sway * 0.7) -- 651
			bgGrass.scale = Vec3(1.18, 1.15, 1) -- 652
			gi = gi + 1 -- 639
		end -- 639
	end -- 639
	if #self.twigs == 0 then -- 656
		local ti = 0 -- 657
		do -- 657
			ti = 0 -- 658
			while ti < #TWIG_OFFSETS do -- 658
				local ____self_twigs_7 = self.twigs -- 659
				____self_twigs_7[#____self_twigs_7 + 1] = mountModel(self.container, PATH_TWIG) -- 659
				ti = ti + 1 -- 658
			end -- 658
		end -- 658
	end -- 658
	local curTwig = -1 -- 662
	local ti = 0 -- 663
	do -- 663
		ti = 0 -- 664
		while ti < #TWIG_OFFSETS do -- 664
			local tx = p.ox + TWIG_OFFSETS[ti + 1] -- 665
			local m = self.twigs[ti + 1] -- 666
			m.visible = true -- 667
			m.position = Vec3(tx / 100, 0.005, 0.06) -- 668
			m.angles = Vec3(0, ti * 35, 0) -- 669
			if not p.player.crouch and p.player.y <= 8 and math.abs(p.player.x - tx) <= 18 and math.abs(p.player.depth + 6) <= 24 and (math.abs(p.player.vx) > 10 or math.abs(p.player.depthSpeed) > 10) then -- 670
				curTwig = ti -- 673
			end -- 673
			ti = ti + 1 -- 664
		end -- 664
	end -- 664
	if curTwig >= 0 and curTwig ~= self.lastSnappedTwig then -- 676
		local tx = p.ox + TWIG_OFFSETS[curTwig + 1] -- 677
		local k = 0 -- 678
		do -- 678
			k = 0 -- 679
			while k < 6 do -- 679
				local f = k / 6 - 0.5 -- 680
				local ____self_shards_8 = self.shards -- 681
				____self_shards_8[#____self_shards_8 + 1] = { -- 681
					x = tx + f * 12, -- 682
					y = 4, -- 683
					vx = f * 92, -- 684
					vy = 68 + k % 3 * 24, -- 685
					life = 0, -- 686
					maxLife = 0.42, -- 687
					color = Color(162, 134, 98, 220) -- 688
				} -- 688
				k = k + 1 -- 679
			end -- 679
		end -- 679
	end -- 679
	self.lastSnappedTwig = curTwig -- 692
	if self.creekLantern == nil then -- 695
		self.creekLantern = mountModel(self.container, PATH_LANTERN) -- 696
	end -- 696
	self.creekLantern.visible = true -- 698
	self.creekLantern.position = Vec3(ox + 12.24, 0.48, -0.74) -- 699
	self.creekLantern.angles = Vec3( -- 700
		0, -- 700
		0, -- 700
		math.sin(self.time * 1.6) * 2.8 -- 700
	) -- 700
	local lampX = p.ox + 1224 -- 702
	local ri = 0 -- 703
	do -- 703
		ri = 0 -- 704
		while ri < 4 do -- 704
			local phase = self.time * 2.1 + ri * 1.3 -- 705
			local sx = math.sin(phase) * (4 + ri * 2.5) -- 706
			local w = 22 - ri * 3.5 -- 707
			local a = math.floor(135 - ri * 26 + 0.5) -- 708
			groundFx:drawEllipse( -- 709
				Vec2(lampX + sx, -26 + ri * 14), -- 709
				w, -- 709
				2.2, -- 709
				Color(246, 214, 146, a) -- 709
			) -- 709
			ri = ri + 1 -- 704
		end -- 704
	end -- 704
	glow:drawEllipse( -- 711
		Vec2( -- 711
			lampX + math.sin(self.time * 1.7) * 3, -- 711
			2 -- 711
		), -- 711
		20, -- 711
		2.6, -- 711
		Color(242, 214, 148, 128) -- 711
	) -- 711
	if self.boughL == nil then -- 714
		self.boughL = mountModel(self.container, PATH_BOUGH) -- 715
		self.boughR = mountModel(self.container, PATH_BOUGH) -- 716
	end -- 716
	local targetReveal = smoothstep(p.ox + 1310, p.ox + 1435, p.player.x) -- 718
	self.creekReveal = self.creekReveal + (targetReveal - self.creekReveal) * math.min(1, dt * 4.5 + (dt == 0 and 0 or 0)) -- 719
	local swayB = math.sin(self.time * 1.4) * 2.2 -- 720
	self.boughL.visible = true -- 721
	self.boughL.position = Vec3(ox + 13.15 - self.creekReveal * 1.15, 1.56 + self.creekReveal * 0.36, 1.15) -- 722
	self.boughL.angles = Vec3(0, 8, -8 + self.creekReveal * 16 + swayB) -- 723
	if self.boughR ~= nil then -- 725
		self.boughR.visible = true -- 726
		self.boughR.position = Vec3(ox + 14.35 + self.creekReveal * 1.15, 1.48 + self.creekReveal * 0.4, 1.08) -- 727
		self.boughR.angles = Vec3(0, 172, 10 - self.creekReveal * 18 - swayB) -- 728
	end -- 728
end -- 565
function Xiaoman3DEntities.prototype.updateTower(self, p, dt) -- 734
	local ox = p.ox / 100 -- 735
	local ____opt_11 = p.room.story -- 736
	local ____opt_9 = ____opt_11 and ____opt_11.tower -- 736
	local doorX = (____opt_9 and ____opt_9.doorX or p.ox + 445) / 100 -- 736
	self.moonLight.color = Color3(126, 158, 208) -- 739
	self.moonLight.intensity = 1.32 -- 740
	self.moonLight.angles = Vec3(-42, -34, 0) -- 741
	self.fillLight.color = Color3(62, 80, 108) -- 742
	self.fillLight.intensity = 0.48 -- 743
	local targetOpen = p.towerDoorOpen and 1 or 0 -- 745
	self.doorOpenFrac = self.doorOpenFrac + (targetOpen - self.doorOpenFrac) * math.min(1, dt * 4.8) -- 746
	if math.abs(targetOpen - self.doorOpenFrac) < 0.005 then -- 747
		self.doorOpenFrac = targetOpen -- 748
	end -- 748
	local lampPulse = 0.94 + math.sin(self.time * 2.8) * 0.06 -- 751
	self.roomLightA.color = Color3(255, 196, 106) -- 753
	self.roomLightA.intensity = (1.55 + self.doorOpenFrac * 2.15) * lampPulse -- 754
	self.roomLightA.range = 5.4 -- 755
	self.roomLightA.position = Vec3(ox + 6.26, 0.72, -0.05) -- 756
	self.roomLightB.color = Color3(255, 204, 122) -- 759
	self.roomLightB.intensity = (1.35 + self.doorOpenFrac * 0.65) * lampPulse -- 760
	self.roomLightB.range = 3 -- 761
	self.roomLightB.position = Vec3(doorX, 1.05, 0.55) -- 762
	if self.door == nil then -- 765
		self.door = mountModel(self.container, PATH_DOOR) -- 766
	end -- 766
	self.door.visible = true -- 768
	self.door.position = Vec3(doorX - 0.1, 0, 0.12) -- 769
	self.door.scale = Vec3(0.9, 1, 1) -- 770
	local knockJitter = p.phase == "tower-knock" and math.sin(self.time * 36) * 2.2 or 0 -- 771
	self.door.angles = Vec3(0, -self.doorOpenFrac * 96 + knockJitter, 0) -- 772
	if self.towerLantern == nil then -- 775
		self.towerLantern = mountModel(self.container, PATH_LANTERN) -- 776
	end -- 776
	self.towerLantern.visible = true -- 778
	self.towerLantern.position = Vec3(ox + 6.38, 0.32, -0.18) -- 779
	if self.ledger == nil then -- 781
		self.ledger = mountModel(self.container, PATH_LEDGER) -- 782
	end -- 782
	self.ledger.visible = true -- 784
	self.ledger.position = Vec3(ox + 6.06, 0.32, -0.04) -- 785
	self.ledger.angles = Vec3(0, -10, 0) -- 786
	if self.pouch == nil then -- 788
		self.pouch = mountModel(self.container, PATH_POUCH) -- 789
	end -- 789
	self.pouch.visible = p.deskHold >= 12 or p.towerHanded -- 791
	self.pouch.position = Vec3(ox + 5.78, 0.32, 0.08) -- 792
	self.pouch.angles = Vec3(0, 14, 0) -- 793
	if self.guard == nil then -- 795
		self.guard = self:registerAnimated(mountModel(self.container, PATH_GUARD)) -- 796
	end -- 796
	self.guard.visible = self.doorOpenFrac > 0.08 or p.towerDoorOpen -- 798
	self.guard.position = Vec3(ox + 6.5, 0, -0.16) -- 799
	self.guard.angles = Vec3(0, -72, 0) -- 800
	local writing = p.deskHold >= 24 or p.towerHanded -- 802
	local nextGuardAnim = writing and "write" or "lantern" -- 803
	if self.guardAnim ~= nextGuardAnim then -- 804
		self.guardAnim = nextGuardAnim -- 805
		self.guard:play(nextGuardAnim, true) -- 806
	end -- 806
end -- 734
function Xiaoman3DEntities.prototype.stepAndDrawFx(self, dt, glow, overlay, cam) -- 812
	local aliveRings = {} -- 813
	local i = 0 -- 814
	do -- 814
		i = 0 -- 815
		while i < #self.rings do -- 815
			local r = self.rings[i + 1] -- 816
			r.age = r.age + dt -- 817
			if r.age < r.duration then -- 818
				aliveRings[#aliveRings + 1] = r -- 819
				if r.age >= 0 then -- 820
					local prog = clamp01(r.age / r.duration) -- 821
					local rad = 8 + prog * r.maxRadius -- 822
					local alpha = math.floor((1 - prog) * (r.kind == "iron" and 210 or (r.kind == "brick" and 170 or 95)) + 0.5) -- 823
					local col = r.kind == "iron" and Color(216, 232, 248, alpha) or (r.kind == "brick" and Color(224, 198, 152, alpha) or Color(138, 122, 100, alpha)) -- 824
					drawGroundRing( -- 827
						overlay, -- 827
						cam, -- 827
						r, -- 827
						rad, -- 827
						col, -- 827
						28 -- 827
					) -- 827
				end -- 827
			end -- 827
			i = i + 1 -- 815
		end -- 815
	end -- 815
	self.rings = aliveRings -- 831
	local aliveShards = {} -- 833
	do -- 833
		i = 0 -- 834
		while i < #self.shards do -- 834
			local s = self.shards[i + 1] -- 835
			s.life = s.life + dt -- 836
			if s.life < s.maxLife then -- 837
				s.x = s.x + s.vx * dt -- 838
				s.y = math.max(0, s.y + s.vy * dt) -- 839
				s.vy = s.vy - 480 * dt -- 840
				aliveShards[#aliveShards + 1] = s -- 841
				local sz = 2.2 * (1 - s.life / s.maxLife) -- 842
				if s.depth == nil then -- 843
					glow:drawDot( -- 844
						Vec2(s.x, s.y), -- 844
						math.max(0.8, sz), -- 844
						s.color -- 844
					) -- 844
				else -- 844
					local pt = cam:worldToScreen(s.x, s.y, s.depth) -- 846
					local edge = cam:worldToScreen( -- 847
						s.x + math.max(0.8, sz), -- 847
						s.y, -- 847
						s.depth -- 847
					) -- 847
					overlay:drawDot( -- 848
						Vec2(pt.x, pt.y), -- 848
						edge.x - pt.x, -- 848
						s.color -- 848
					) -- 848
				end -- 848
			end -- 848
			i = i + 1 -- 834
		end -- 834
	end -- 834
	self.shards = aliveShards -- 852
end -- 812
function Xiaoman3DEntities.prototype.getDebugState(self) -- 855
	return { -- 856
		room = self.lastRoom, -- 857
		doorOpenFrac = self.doorOpenFrac, -- 858
		basinShakeTimer = self.basinShakeTimer, -- 859
		creekReveal = self.creekReveal, -- 860
		scavAnim = self.scavAnim, -- 861
		dogAnim = self.dogAnim, -- 862
		guardAnim = self.guardAnim, -- 863
		cartAnim = self.cartAnim, -- 864
		activeRings = #self.rings -- 865
	} -- 865
end -- 855
return ____exports -- 855
