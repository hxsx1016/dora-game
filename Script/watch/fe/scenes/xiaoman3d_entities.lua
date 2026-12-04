-- [ts]: xiaoman3d_entities.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 16
local Color = ____Dora.Color -- 16
local Color3 = ____Dora.Color3 -- 16
local DirectionalLight3D = ____Dora.DirectionalLight3D -- 16
local Model3D = ____Dora.Model3D -- 16
local Node3D = ____Dora.Node3D -- 16
local PointLight3D = ____Dora.PointLight3D -- 16
local Vec2 = ____Dora.Vec2 -- 16
local Vec3 = ____Dora.Vec3 -- 16
local ____play = require("Script.watch.play") -- 17
local BOTTLE_FLY_TIME = ____play.BOTTLE_FLY_TIME -- 17
local ____xiaoman3d_tower = require("Script.watch.fe.scenes.xiaoman3d_tower") -- 20
local Xiaoman3DTowerController = ____xiaoman3d_tower.Xiaoman3DTowerController -- 20
local PATH_SKY = "assets/xiaoman3d/sky_backdrop.glb" -- 22
local PATH_SCAV = "assets/xiaoman3d/scavenger.glb" -- 23
local PATH_DOG = "assets/xiaoman3d/dog.glb" -- 24
local PATH_CART = "assets/xiaoman3d/cart.glb" -- 25
local PATH_BOTTLE = "assets/xiaoman3d/bottle.glb" -- 26
local PATH_BASIN = "assets/xiaoman3d/basin.glb" -- 27
local PATH_LANTERN = "assets/xiaoman3d/lantern.glb" -- 28
local PATH_LATCH = "assets/xiaoman3d/latch.glb" -- 29
local PATH_GRASS = "assets/xiaoman3d/grass.glb" -- 30
local PATH_TWIG = "assets/xiaoman3d/twig.glb" -- 31
local PATH_BOUGH = "assets/xiaoman3d/bough.glb" -- 32
local PATH_GATE_DOOR = "assets/xiaoman3d/gate_door.glb" -- 33
local PATH_GATE_CLOTH = "assets/xiaoman3d/gate_cloth.glb" -- 34
____exports.BASIN_DEPTH = 18 -- 36
____exports.BASIN_BASE_HEIGHT = 9.5 -- 37
local TWIG_OFFSETS = {235, 455, 865, 1115} -- 39
local GRASS_CENTERS = {340, 745, 1195} -- 40
local function mountModel(parent, path) -- 57
	local m = Model3D(path) -- 58
	if m.parent ~= nil then -- 58
		m:removeFromParent(false) -- 60
	end -- 60
	parent:addChild(m) -- 62
	m.visible = false -- 63
	return m -- 64
end -- 57
local function clamp01(v) -- 67
	if v <= 0 then -- 67
		return 0 -- 68
	end -- 68
	if v >= 1 then -- 68
		return 1 -- 69
	end -- 69
	return v -- 70
end -- 67
local function smoothstep(e0, e1, x) -- 73
	local t = clamp01((x - e0) / math.max(0.0001, e1 - e0)) -- 74
	return t * t * (3 - 2 * t) -- 75
end -- 73
local function wrapYawDeg(deg) -- 78
	local a = deg % 360 -- 79
	if a > 180 then -- 79
		a = a - 360 -- 81
	elseif a < -180 then -- 81
		a = a + 360 -- 83
	end -- 83
	return a -- 85
end -- 78
local function shortestYawDelta(fromDeg, toDeg) -- 88
	return wrapYawDeg(toDeg - fromDeg) -- 89
end -- 88
local function lerp(a, b, t) -- 92
	return a + (b - a) * t -- 93
end -- 92
____exports.Xiaoman3DEntities = __TS__Class() -- 96
local Xiaoman3DEntities = ____exports.Xiaoman3DEntities -- 96
Xiaoman3DEntities.name = "Xiaoman3DEntities" -- 96
function Xiaoman3DEntities.prototype.____constructor(self, root) -- 173
	self.container = Node3D() -- 97
	self.moonLight = DirectionalLight3D() -- 100
	self.fillLight = DirectionalLight3D() -- 101
	self.roomLightA = PointLight3D() -- 102
	self.roomLightB = PointLight3D() -- 103
	self.gateClothPlaying = false -- 111
	self.gateDoorCloseFrac = 0 -- 112
	self.gateBreathTimer = 0 -- 113
	self.cartAnim = "" -- 119
	self.prevCartAxle = 0 -- 120
	self.latchLiftFrac = 0 -- 121
	self.latchLastX = 320 -- 122
	self.latchLastY = 0 -- 123
	self.latchLastW = 48 -- 124
	self.clothWispTimer = 0 -- 125
	self.scavAnim = "" -- 132
	self.scavYaw = -80 -- 133
	self.prevScavX = 0 -- 134
	self.prevScavDepth = 0 -- 135
	self.basinShakeTimer = 0 -- 136
	self.prevBottleLandT = 0 -- 137
	self.culvertMistTimer = 0 -- 138
	self.dogAnim = "" -- 142
	self.dogYaw = -84 -- 143
	self.prevDogX = 0 -- 144
	self.prevDogDepth = 0 -- 145
	self.grasses = {} -- 147
	self.twigs = {} -- 148
	self.creekReveal = 0 -- 151
	self.lastSnappedTwig = -1 -- 152
	self.lastTowerState = { -- 156
		doorOpenFrac = 0, -- 157
		guardAnim = "", -- 158
		doorAnim = "", -- 159
		paperVisible = false, -- 160
		brushVisible = false, -- 161
		bowlVisible = false, -- 162
		lampAtWindow = false, -- 163
		row1CharsShown = 0 -- 164
	} -- 164
	self.lastRoom = "" -- 168
	self.time = 0 -- 169
	self.animatedModels = {} -- 170
	root:addChild(self.container) -- 174
	self.towerCtrl = __TS__New(Xiaoman3DTowerController, self.container) -- 175
	self.moonLight.color = Color3(135, 168, 214) -- 178
	self.moonLight.intensity = 1.35 -- 179
	self.moonLight.angles = Vec3(-44, -28, 0) -- 180
	self.moonLight.castShadow = true -- 181
	self.moonLight.shadowBias = 0.0018 -- 182
	self.moonLight.shadowNormalBias = 0.028 -- 183
	self.moonLight.shadowSoftness = 1.6 -- 184
	self.container:addChild(self.moonLight) -- 185
	self.fillLight.color = Color3(62, 82, 112) -- 188
	self.fillLight.intensity = 0.42 -- 189
	self.fillLight.angles = Vec3(28, 146, 0) -- 190
	self.fillLight.castShadow = false -- 191
	self.container:addChild(self.fillLight) -- 192
	self.roomLightA.color = Color3(255, 198, 112) -- 195
	self.roomLightA.intensity = 0 -- 196
	self.roomLightA.range = 4 -- 197
	self.container:addChild(self.roomLightA) -- 198
	self.roomLightB.color = Color3(156, 186, 224) -- 200
	self.roomLightB.intensity = 0 -- 201
	self.roomLightB.range = 3 -- 202
	self.container:addChild(self.roomLightB) -- 203
end -- 173
function Xiaoman3DEntities.prototype.registerAnimated(self, m) -- 206
	local ____self_animatedModels_0 = self.animatedModels -- 206
	____self_animatedModels_0[#____self_animatedModels_0 + 1] = m -- 207
	return m -- 208
end -- 206
function Xiaoman3DEntities.prototype.hideAllEntities(self) -- 211
	if self.gateDoor ~= nil then -- 211
		self.gateDoor.visible = false -- 212
	end -- 212
	if self.gateCloth ~= nil then -- 212
		self.gateCloth.visible = false -- 213
	end -- 213
	if self.cart ~= nil then -- 213
		self.cart.visible = false -- 215
	end -- 215
	if self.latch ~= nil then -- 215
		self.latch.visible = false -- 216
	end -- 216
	if self.outsideLantern ~= nil then -- 216
		self.outsideLantern.visible = false -- 217
	end -- 217
	if self.scav ~= nil then -- 217
		self.scav.visible = false -- 219
	end -- 219
	if self.shelfBottle ~= nil then -- 219
		self.shelfBottle.visible = false -- 220
	end -- 220
	if self.airBottle ~= nil then -- 220
		self.airBottle.visible = false -- 221
	end -- 221
	if self.basin ~= nil then -- 221
		self.basin.visible = false -- 222
	end -- 222
	if self.dog ~= nil then -- 222
		self.dog.visible = false -- 224
	end -- 224
	if self.creekLantern ~= nil then -- 224
		self.creekLantern.visible = false -- 225
	end -- 225
	local i = 0 -- 226
	do -- 226
		i = 0 -- 227
		while i < #self.grasses do -- 227
			self.grasses[i + 1].visible = false -- 227
			i = i + 1 -- 227
		end -- 227
	end -- 227
	do -- 227
		i = 0 -- 228
		while i < #self.twigs do -- 228
			self.twigs[i + 1].visible = false -- 228
			i = i + 1 -- 228
		end -- 228
	end -- 228
	if self.boughL ~= nil then -- 228
		self.boughL.visible = false -- 229
	end -- 229
	if self.boughR ~= nil then -- 229
		self.boughR.visible = false -- 230
	end -- 230
	self.towerCtrl:hide() -- 232
end -- 211
function Xiaoman3DEntities.prototype.hide(self) -- 235
	self:setPaused(true) -- 236
end -- 235
function Xiaoman3DEntities.prototype.setPaused(self, paused) -- 239
	local i = 0 -- 240
	do -- 240
		i = 0 -- 241
		while i < #self.animatedModels do -- 241
			local m = self.animatedModels[i + 1] -- 242
			if paused then -- 242
				if not m.paused then -- 242
					m:pause() -- 244
				end -- 244
			elseif m.paused then -- 244
				m:resume() -- 246
			end -- 246
			i = i + 1 -- 241
		end -- 241
	end -- 241
	self.towerCtrl:setPaused(paused) -- 249
end -- 239
function Xiaoman3DEntities.prototype.getLatchLiftFrac(self) -- 252
	return self.latchLiftFrac -- 253
end -- 252
function Xiaoman3DEntities.prototype.getTowerDoorOpenFrac(self) -- 256
	return self.lastTowerState.doorOpenFrac -- 257
end -- 256
function Xiaoman3DEntities.prototype.update(self, p, dt, camEyeX, camEyeZ, glow, groundFx, vfx, cue, onShake) -- 260
	self.vfxRef = vfx -- 271
	local paused = p.paused or dt <= 0 -- 272
	local safeDt = paused and 0 or math.min(0.05, dt) -- 273
	self:setPaused(paused) -- 274
	if not paused then -- 274
		self.time = self.time + safeDt -- 276
	end -- 276
	if self.lastRoom ~= p.room.key then -- 276
		self.lastRoom = p.room.key -- 280
		self:hideAllEntities() -- 281
		vfx:clear() -- 282
		self.basinShakeTimer = 0 -- 283
		self.prevBottleLandT = 0 -- 284
		self.prevCartAxle = p.cartAxle -- 285
		self.prevScavX = p.scavX -- 286
		self.prevScavDepth = p.scavDepth -- 287
		self.prevDogX = p.dogX -- 288
		self.prevDogDepth = p.dogDepth -- 289
		self.creekReveal = 0 -- 290
		self.lastSnappedTwig = -1 -- 291
		self.latchLiftFrac = p:cartLatchBounds() == nil and 1 or 0 -- 292
		self.gateDoorCloseFrac = p.countTick >= 360 and 1 or 0 -- 293
		self.gateBreathTimer = 0 -- 294
		self.clothWispTimer = 0 -- 295
		self.culvertMistTimer = 0 -- 296
		if p.room.key == "tower" then -- 296
			self.towerCtrl:resetRoom(p) -- 298
		end -- 298
	end -- 298
	if self.sky == nil then -- 298
		self.sky = mountModel(self.container, PATH_SKY) -- 304
	end -- 304
	self.sky.visible = true -- 306
	self.sky.position = Vec3( -- 307
		camEyeX, -- 307
		-0.35, -- 307
		math.min(0, camEyeZ * 0.15) -- 307
	) -- 307
	self.sky.scale = Vec3(1, 1, 1) -- 308
	if p.room.key == "gate" then -- 308
		self:updateGate(p, safeDt, vfx, cue) -- 311
	elseif p.room.key == "outside" then -- 311
		self:updateOutside( -- 313
			p, -- 313
			safeDt, -- 313
			vfx, -- 313
			cue, -- 313
			onShake -- 313
		) -- 313
	elseif p.room.key == "village" then -- 313
		self:updateVillage( -- 315
			p, -- 315
			safeDt, -- 315
			groundFx, -- 315
			vfx, -- 315
			onShake -- 315
		) -- 315
	elseif p.room.key == "forest" then -- 315
		self:updateForest( -- 317
			p, -- 317
			safeDt, -- 317
			glow, -- 317
			groundFx, -- 317
			vfx -- 317
		) -- 317
	elseif p.room.key == "tower" then -- 317
		self.lastTowerState = self.towerCtrl:update( -- 319
			p, -- 320
			safeDt, -- 321
			cue.tower.seqElapsed, -- 322
			self.moonLight, -- 323
			self.fillLight, -- 324
			self.roomLightA, -- 325
			self.roomLightB, -- 326
			vfx, -- 327
			onShake -- 328
		) -- 328
	end -- 328
end -- 260
function Xiaoman3DEntities.prototype.updateGate(self, p, dt, vfx, cue) -- 335
	local ox = p.ox / 100 -- 336
	local ____opt_3 = p.room.story -- 336
	local ____opt_1 = ____opt_3 and ____opt_3.gate -- 336
	local doorX = (____opt_1 and ____opt_1.doorX or p.ox + 860) / 100 -- 337
	local m = clamp01(cue.gate.effectiveMorph) -- 338
	local tick = cue.gate.countTick -- 339
	self.moonLight.color = Color3( -- 342
		math.floor(lerp(160, 128, m) + 0.5), -- 343
		math.floor(lerp(172, 166, m) + 0.5), -- 344
		math.floor(lerp(196, 222, m) + 0.5) -- 345
	) -- 345
	self.moonLight.intensity = lerp(1.25, 1.62, m) -- 347
	self.moonLight.angles = Vec3( -- 348
		-42, -- 348
		lerp(-18, -32, m), -- 348
		0 -- 348
	) -- 348
	self.fillLight.color = Color3(58, 80, 114) -- 350
	self.fillLight.intensity = 0.5 -- 351
	if self.gateDoor == nil then -- 351
		self.gateDoor = mountModel(self.container, PATH_GATE_DOOR) -- 355
	end -- 355
	local targetClose = p.phase == "gate-count" and smoothstep(0, 340, tick) or 1 -- 357
	self.gateDoorCloseFrac = targetClose -- 360
	self.gateDoor.visible = true -- 361
	self.gateDoor.position = Vec3(doorX + 0.04, 0, -0.5) -- 362
	self.gateDoor.angles = Vec3(0, -(1 - self.gateDoorCloseFrac) * 54, 0) -- 364
	local innerWarm = 1 - self.gateDoorCloseFrac * 0.86 + (p.phase == "gate-wait" and 0.25 or 0) -- 367
	self.roomLightA.color = Color3(248, 178, 92) -- 368
	self.roomLightA.intensity = math.max(0.25, 2.35 * innerWarm) * (0.94 + math.sin(self.time * 3.1) * 0.06) -- 369
	self.roomLightA.range = 4.6 -- 370
	self.roomLightA.position = Vec3(doorX - 0.35, 0.82, 0.05) -- 371
	self.roomLightB.color = Color3(156, 192, 232) -- 374
	self.roomLightB.intensity = lerp(0.7, 1.55, m) -- 375
	self.roomLightB.range = 5 -- 376
	self.roomLightB.position = Vec3(ox + 10.65, 1.32, 0.42) -- 377
	if self.gateCloth == nil then -- 377
		self.gateCloth = self:registerAnimated(mountModel(self.container, PATH_GATE_CLOTH)) -- 381
	end -- 381
	self.gateCloth.visible = true -- 383
	self.gateCloth.position = Vec3(ox + 10.35, 0.64, 0.58) -- 384
	self.gateCloth.angles = Vec3(0, 12, 0) -- 385
	if not self.gateClothPlaying then -- 385
		self.gateClothPlaying = true -- 387
		self.gateCloth:play("flutter", true) -- 388
	end -- 388
	self.gateCloth.speed = 0.85 + m * 0.45 -- 390
	if dt > 0 and p.phase == "gate-count" and tick >= 1255 and tick < 1438 then -- 390
		self.gateBreathTimer = self.gateBreathTimer + dt -- 394
		if self.gateBreathTimer >= 0.48 then -- 394
			self.gateBreathTimer = 0 -- 396
			local px = p.player.x / 100 -- 397
			local py = p.player.y / 100 + 0.5 -- 398
			local pz = -p.player.depth / 100 + 0.04 -- 399
			vfx:spawnWisp( -- 400
				px - 0.08, -- 400
				py, -- 400
				pz, -- 400
				-0.06, -- 400
				0.055, -- 400
				0.03, -- 400
				0.72, -- 400
				214, -- 400
				228, -- 400
				242, -- 400
				1.25 -- 400
			) -- 400
		end -- 400
	end -- 400
end -- 335
function Xiaoman3DEntities.prototype.updateOutside(self, p, dt, vfx, cue, onShake) -- 407
	local ox = p.ox / 100 -- 414
	self.moonLight.color = Color3(144, 178, 224) -- 416
	self.moonLight.intensity = 1.68 -- 417
	self.moonLight.angles = Vec3(-44, -26, 0) -- 418
	self.fillLight.color = Color3(68, 92, 126) -- 419
	self.fillLight.intensity = 0.54 -- 420
	local pulse = 0.92 + math.sin(self.time * 2.4) * 0.08 -- 423
	self.roomLightA.color = Color3(255, 196, 108) -- 424
	self.roomLightA.intensity = 2.6 * pulse -- 425
	self.roomLightA.range = 5.2 -- 426
	self.roomLightA.position = Vec3(ox + 11.2, 1.55, -0.75) -- 427
	local memW = math.sin(clamp01(cue.outside.clothMemoryT) * math.pi) -- 430
	self.roomLightB.color = Color3( -- 431
		math.floor(lerp(166, 255, memW) + 0.5), -- 432
		math.floor(lerp(192, 192, memW) + 0.5), -- 433
		math.floor(lerp(224, 108, memW) + 0.5) -- 434
	) -- 434
	self.roomLightB.intensity = lerp(1.05, 2.55, memW) -- 436
	self.roomLightB.range = lerp(3.2, 4, memW) -- 437
	self.roomLightB.position = Vec3( -- 438
		p.cartAxle / 100 - 0.25 * memW, -- 438
		lerp(1.65, 1.38, memW), -- 438
		0.72 -- 438
	) -- 438
	if dt > 0 and memW > 0.25 then -- 438
		self.clothWispTimer = self.clothWispTimer + dt -- 441
		if self.clothWispTimer >= 0.14 then -- 441
			self.clothWispTimer = 0 -- 443
			local cx = p.cartAxle / 100 - 0.26 -- 444
			local cy = (p.room.cart.baseY + 26) / 100 -- 445
			vfx:spawnWisp( -- 446
				cx + math.sin(self.time * 7) * 0.08, -- 447
				cy, -- 448
				0.06, -- 449
				0.02, -- 450
				0.16, -- 451
				0.02, -- 452
				0.44, -- 453
				255, -- 454
				206, -- 455
				124, -- 456
				0.85 -- 457
			) -- 457
		end -- 457
	end -- 457
	local c = p.room.cart -- 463
	if c.bodyW > 0 then -- 463
		if self.cart == nil then -- 463
			self.cart = self:registerAnimated(mountModel(self.container, PATH_CART)) -- 466
		end -- 466
		self.cart.visible = true -- 468
		self.cart.position = Vec3(p.cartAxle / 100, c.baseY / 100, -(c.depth or 0) / 100) -- 469
		self.cart.angles = Vec3(0, 0, 0) -- 470
		local rolling = math.abs(p.cartAxle - self.prevCartAxle) > 0.04 -- 472
		self.prevCartAxle = p.cartAxle -- 473
		local nextAnim = rolling and "roll" or "idle" -- 474
		if self.cartAnim ~= nextAnim then -- 474
			self.cartAnim = nextAnim -- 476
			self.cart:play(nextAnim, true) -- 477
		end -- 477
		self.cart.speed = rolling and 1.15 or 0.75 -- 479
	end -- 479
	local latchBounds = p:cartLatchBounds() -- 483
	if self.latch == nil then -- 483
		self.latch = mountModel(self.container, PATH_LATCH) -- 485
	end -- 485
	if latchBounds ~= nil then -- 485
		self.latchLastX = latchBounds.x + latchBounds.width * 0.5 -- 488
		self.latchLastY = latchBounds.y -- 489
		self.latchLastW = latchBounds.width -- 490
		self.latchLiftFrac = 0 -- 491
		self.latch.visible = true -- 492
		self.latch.position = Vec3(self.latchLastX / 100, self.latchLastY / 100, 0.02) -- 493
		self.latch.scale = Vec3( -- 494
			math.max(0.7, self.latchLastW / 48), -- 494
			1, -- 494
			1.35 -- 494
		) -- 494
	elseif self.latchLiftFrac < 1 then -- 494
		local justDocked = self.latchLiftFrac == 0 -- 496
		if justDocked then -- 496
			onShake(0.28) -- 498
			vfx:spawnWoodSplinters(self.latchLastX, self.latchLastY + 34, 0) -- 499
		end -- 499
		if dt > 0 then -- 499
			self.latchLiftFrac = math.min(1, self.latchLiftFrac + dt * 1.65) -- 502
		end -- 502
		local eased = smoothstep(0, 1, self.latchLiftFrac) -- 504
		self.latch.visible = self.latchLiftFrac < 0.98 -- 505
		self.latch.position = Vec3(self.latchLastX / 100, self.latchLastY / 100 + eased * 0.46, 0.02) -- 506
		self.latch.scale = Vec3( -- 507
			math.max(0.7, self.latchLastW / 48), -- 507
			math.max(0.05, 1 - eased * 0.65), -- 507
			1.35 -- 507
		) -- 507
	else -- 507
		self.latch.visible = false -- 509
	end -- 509
	if self.outsideLantern == nil then -- 509
		self.outsideLantern = mountModel(self.container, PATH_LANTERN) -- 514
	end -- 514
	self.outsideLantern.visible = true -- 516
	self.outsideLantern.position = Vec3(ox + 11.2, 1.48, -0.95) -- 517
	self.outsideLantern.angles = Vec3( -- 518
		0, -- 518
		0, -- 518
		math.sin(self.time * 1.9) * 3.5 -- 518
	) -- 518
end -- 407
function Xiaoman3DEntities.prototype.updateVillage(self, p, dt, groundFx, vfx, onShake) -- 523
	local ox = p.ox / 100 -- 530
	self.moonLight.color = Color3(132, 166, 214) -- 532
	self.moonLight.intensity = 1.48 -- 533
	self.moonLight.angles = Vec3(-52, -32, 0) -- 534
	self.fillLight.color = Color3(62, 80, 110) -- 535
	self.fillLight.intensity = 0.5 -- 536
	local culvertPulse = p.passed and 0.85 + 0.15 * math.sin(self.time * 2.2) or 1 -- 539
	self.roomLightA.color = Color3(162, 198, 236) -- 540
	self.roomLightA.intensity = (p.passed and 2.25 or 1.95) * culvertPulse -- 541
	self.roomLightA.range = 4.2 -- 542
	self.roomLightA.position = Vec3(ox + (p.passed and 5.95 or 5.75), 1.32, p.passed and -0.1 or 0.45) -- 543
	self.roomLightB.color = Color3(212, 178, 134) -- 546
	self.roomLightB.intensity = 1.05 -- 547
	self.roomLightB.range = 2.5 -- 548
	self.roomLightB.position = Vec3(ox + 1.12, 0.85, 0.36) -- 549
	if self.shelfBottle == nil then -- 549
		self.shelfBottle = mountModel(self.container, PATH_BOTTLE) -- 553
	end -- 553
	local showShelfBottle = p:bottleOnShelf() -- 555
	self.shelfBottle.visible = showShelfBottle -- 556
	if showShelfBottle and p.room.bottle ~= nil then -- 556
		self.shelfBottle.position = Vec3(p.room.bottle.x / 100, p.room.bottle.y / 100, 0) -- 558
	end -- 558
	if self.airBottle == nil then -- 558
		self.airBottle = mountModel(self.container, PATH_BOTTLE) -- 563
	end -- 563
	if p.bottleFly ~= nil then -- 563
		self.airBottle.visible = true -- 566
		local prog = clamp01(p.bottleFly.t / BOTTLE_FLY_TIME) -- 567
		local z = -(p.bottleFly.startDepth + (p.bottleFly.target.depth - p.bottleFly.startDepth) * prog) / 100 -- 568
		self.airBottle.position = Vec3(p.bottleFly.x / 100, p.bottleFly.y / 100, z) -- 569
		self.airBottle.angles = Vec3(self.time * 240, 0, -self.time * 540) -- 570
	else -- 570
		self.airBottle.visible = false -- 572
	end -- 572
	if p.bottleLandT > self.prevBottleLandT + 0.1 and p.bottleLandX >= 0 then -- 572
		local lx = p.bottleLandX -- 577
		local kind = p.bottleLandSurface -- 578
		vfx:spawnBottleImpact(lx, p.bottleLandY, p.bottleLandDepth, kind) -- 579
		if kind == "iron" then -- 579
			self.basinShakeTimer = 1.15 -- 581
			onShake(0.36) -- 582
		elseif kind == "brick" then -- 582
			onShake(0.18) -- 584
		end -- 584
	end -- 584
	self.prevBottleLandT = p.bottleLandT -- 587
	if self.basin == nil then -- 587
		self.basin = mountModel(self.container, PATH_BASIN) -- 591
	end -- 591
	local basinX = (p.room.basinX ~= nil and p.room.basinX or p.ox + 548) / 100 -- 593
	self.basin.visible = true -- 594
	self.basin.position = Vec3(basinX, ____exports.BASIN_BASE_HEIGHT / 100, -____exports.BASIN_DEPTH / 100) -- 595
	if self.basinShakeTimer > 0 then -- 595
		self.basinShakeTimer = math.max(0, self.basinShakeTimer - dt) -- 597
		local amp = self.basinShakeTimer / 1.15 -- 598
		local wobble = amp * amp -- 599
		self.basin.angles = Vec3( -- 600
			math.sin(self.time * 48) * 14 * wobble, -- 601
			math.sin(self.time * 24) * 6 * wobble, -- 602
			math.cos(self.time * 42) * 16 * wobble -- 603
		) -- 603
	else -- 603
		self.basin.angles = Vec3(0, 0, 0) -- 606
	end -- 606
	if p.room.scavenger ~= nil then -- 606
		if self.scav == nil then -- 606
			self.scav = self:registerAnimated(mountModel(self.container, PATH_SCAV)) -- 612
		end -- 612
		self.scav.visible = true -- 614
		self.scav.position = Vec3(p.scavX / 100, p.room.scavenger.y / 100, -p.scavDepth / 100) -- 615
		local dx = p.scavX - self.prevScavX -- 617
		local dDepth = p.scavDepth - self.prevScavDepth -- 618
		self.prevScavX = p.scavX -- 619
		self.prevScavDepth = p.scavDepth -- 620
		local stepMove = math.sqrt(dx * dx + dDepth * dDepth) -- 621
		local targetYaw = p.scavDir >= 0 and 80 or -80 -- 623
		if p.scavState == "chase" then -- 623
			local vx = p.player.x - p.scavX -- 625
			local vz = -(p.player.depth - p.scavDepth) -- 626
			if vx * vx + vz * vz > 1 then -- 626
				targetYaw = wrapYawDeg(math.atan(vx, vz) * (180 / math.pi)) -- 628
			end -- 628
		elseif p.scavState == "turn" or p.scavState == "walk" then -- 628
			local vx = p.scavTargetX - p.scavX -- 631
			local vz = -(p.scavTargetDepth - p.scavDepth) -- 632
			if vx * vx + vz * vz > 1 then -- 632
				targetYaw = wrapYawDeg(math.atan(vx, vz) * (180 / math.pi)) -- 634
			end -- 634
		elseif stepMove > 0.02 then -- 634
			targetYaw = wrapYawDeg(math.atan(dx, -dDepth) * (180 / math.pi)) -- 637
		end -- 637
		self.scavYaw = wrapYawDeg(self.scavYaw + shortestYawDelta(self.scavYaw, targetYaw) * math.min(1, dt * 10)) -- 639
		self.scav.angles = Vec3(0, self.scavYaw, 0) -- 640
		local nextAnim = "idle" -- 642
		if p.scavState == "chase" then -- 642
			nextAnim = "chase" -- 644
		elseif p.scavState == "turn" then -- 644
			nextAnim = "turn" -- 646
		elseif p.scavState == "walk" or p.scavState == "back" or p.scavState == "patrol" and stepMove > 0.01 then -- 646
			nextAnim = "walk" -- 648
		else -- 648
			nextAnim = "idle" -- 650
		end -- 650
		if self.scavAnim ~= nextAnim then -- 650
			self.scavAnim = nextAnim -- 653
			self.scav:play(nextAnim, true) -- 654
		end -- 654
		local alert = p.scavState == "chase" or p.scavState == "turn" -- 658
		local coneCol = alert and Color(188, 72, 54, 48) or Color(128, 152, 184, 26) -- 659
		local edgeCol = alert and Color(214, 96, 68, 86) or Color(156, 182, 212, 48) -- 660
		local sx = p.scavX -- 661
		local sy = -p.scavDepth -- 662
		local rad = self.scavYaw * (math.pi / 180) -- 663
		local fx = math.sin(rad) -- 664
		local fy = math.cos(rad) -- 665
		local px = -fy -- 666
		local py = fx -- 667
		local coneLen = alert and 115 or 88 -- 668
		local halfSpread = 34 -- 669
		groundFx:drawPolygon( -- 670
			{ -- 670
				Vec2(sx, sy), -- 671
				Vec2(sx + fx * coneLen + px * halfSpread, sy + fy * coneLen + py * halfSpread), -- 672
				Vec2(sx + fx * coneLen - px * halfSpread, sy + fy * coneLen - py * halfSpread) -- 673
			}, -- 673
			coneCol, -- 674
			0.8, -- 674
			edgeCol -- 674
		) -- 674
	end -- 674
	if dt > 0 and p.passed then -- 674
		self.culvertMistTimer = self.culvertMistTimer + dt -- 679
		if self.culvertMistTimer >= 0.36 then -- 679
			self.culvertMistTimer = 0 -- 681
			local mx = ox + 5.75 + self.time * 0.37 % 0.5 -- 682
			vfx:spawnWisp( -- 683
				mx, -- 683
				0.08, -- 683
				-0.45, -- 683
				0.01, -- 683
				0.14, -- 683
				0.06, -- 683
				0.72, -- 683
				148, -- 683
				198, -- 683
				224, -- 683
				1.35 -- 683
			) -- 683
		end -- 683
	end -- 683
end -- 523
function Xiaoman3DEntities.prototype.updateForest(self, p, dt, glow, groundFx, vfx) -- 690
	local ox = p.ox / 100 -- 697
	self.moonLight.color = Color3(126, 168, 198) -- 699
	self.moonLight.intensity = 1.52 -- 700
	self.moonLight.angles = Vec3(-46, -24, 0) -- 701
	self.fillLight.color = Color3(56, 84, 98) -- 702
	self.fillLight.intensity = 0.52 -- 703
	local flick = 0.9 + math.sin(self.time * 3.6) * 0.06 + math.cos(self.time * 6.1) * 0.04 -- 706
	self.roomLightA.color = Color3(255, 198, 112) -- 707
	self.roomLightA.intensity = 2.9 * flick -- 708
	self.roomLightA.range = 5.4 -- 709
	self.roomLightA.position = Vec3(ox + 12.24, 0.72, -0.62) -- 710
	self.roomLightB.color = Color3(144, 184, 214) -- 713
	self.roomLightB.intensity = 1.15 -- 714
	self.roomLightB.range = 4.6 -- 715
	self.roomLightB.position = Vec3(ox + 7.45, 1.85, 0.65) -- 716
	if self.dog == nil then -- 716
		self.dog = self:registerAnimated(mountModel(self.container, PATH_DOG)) -- 720
	end -- 720
	self.dog.visible = true -- 722
	self.dog.position = Vec3(p.dogX / 100, 0, -p.dogDepth / 100) -- 723
	local ddx = p.dogX - self.prevDogX -- 725
	local ddDepth = p.dogDepth - self.prevDogDepth -- 726
	self.prevDogX = p.dogX -- 727
	self.prevDogDepth = p.dogDepth -- 728
	local dogMove = math.sqrt(ddx * ddx + ddDepth * ddDepth) -- 729
	local targetDogYaw = self.dogYaw >= 0 and 84 or -84 -- 731
	if p.dogState == "chase" or p.dogState == "ear" then -- 731
		local vx = p.player.x - p.dogX -- 733
		local vz = -(p.player.depth - p.dogDepth) -- 734
		if vx * vx + vz * vz > 1 then -- 734
			targetDogYaw = wrapYawDeg(math.atan(vx, vz) * (180 / math.pi)) -- 736
		end -- 736
	elseif dogMove > 0.02 then -- 736
		targetDogYaw = wrapYawDeg(math.atan(ddx, -ddDepth) * (180 / math.pi)) -- 739
	end -- 739
	self.dogYaw = wrapYawDeg(self.dogYaw + shortestYawDelta(self.dogYaw, targetDogYaw) * math.min(1, dt * 12)) -- 741
	self.dog.angles = Vec3(0, self.dogYaw, 0) -- 742
	local nextDogAnim = "walk" -- 744
	if p.dogState == "ear" then -- 744
		nextDogAnim = "ear" -- 746
	elseif p.dogState == "chase" then -- 746
		nextDogAnim = "chase" -- 748
	elseif p.dogState == "sniff" then -- 748
		nextDogAnim = "sniff" -- 750
	elseif dogMove > 0.01 then -- 750
		nextDogAnim = "walk" -- 752
	else -- 752
		nextDogAnim = "idle" -- 754
	end -- 754
	if self.dogAnim ~= nextDogAnim then -- 754
		self.dogAnim = nextDogAnim -- 757
		self.dog:play(nextDogAnim, true) -- 758
	end -- 758
	if #self.grasses == 0 then -- 758
		local gIdx = 0 -- 763
		do -- 763
			gIdx = 0 -- 764
			while gIdx < #GRASS_CENTERS * 2 do -- 764
				local ____self_grasses_5 = self.grasses -- 764
				____self_grasses_5[#____self_grasses_5 + 1] = mountModel(self.container, PATH_GRASS) -- 765
				gIdx = gIdx + 1 -- 764
			end -- 764
		end -- 764
	end -- 764
	local gi = 0 -- 768
	do -- 768
		gi = 0 -- 769
		while gi < #GRASS_CENTERS do -- 769
			local gx = ox + GRASS_CENTERS[gi + 1] / 100 -- 770
			local sway = math.sin(self.time * 1.8 + gi * 1.4) * 2.5 -- 771
			local fgGrass = self.grasses[gi * 2 + 1] -- 772
			fgGrass.visible = true -- 773
			fgGrass.position = Vec3(gx, 0, 0.36) -- 774
			fgGrass.angles = Vec3(0, 0, sway) -- 775
			fgGrass.scale = Vec3(1.12, 1, 1) -- 776
			local bgGrass = self.grasses[gi * 2 + 1 + 1] -- 778
			bgGrass.visible = true -- 779
			bgGrass.position = Vec3(gx + 0.08, 0, -0.48) -- 780
			bgGrass.angles = Vec3(0, 180, -sway * 0.7) -- 781
			bgGrass.scale = Vec3(1.18, 1.15, 1) -- 782
			gi = gi + 1 -- 769
		end -- 769
	end -- 769
	if #self.twigs == 0 then -- 769
		local ti = 0 -- 787
		do -- 787
			ti = 0 -- 788
			while ti < #TWIG_OFFSETS do -- 788
				local ____self_twigs_6 = self.twigs -- 788
				____self_twigs_6[#____self_twigs_6 + 1] = mountModel(self.container, PATH_TWIG) -- 789
				ti = ti + 1 -- 788
			end -- 788
		end -- 788
	end -- 788
	local curTwig = -1 -- 792
	local ti = 0 -- 793
	do -- 793
		ti = 0 -- 794
		while ti < #TWIG_OFFSETS do -- 794
			local tx = p.ox + TWIG_OFFSETS[ti + 1] -- 795
			local m = self.twigs[ti + 1] -- 796
			m.visible = true -- 797
			m.position = Vec3(tx / 100, 0.005, 0.06) -- 798
			m.angles = Vec3(0, ti * 35, 0) -- 799
			if not p.player.crouch and p.player.y <= 8 and math.abs(p.player.x - tx) <= 18 and math.abs(p.player.depth + 6) <= 24 and (math.abs(p.player.vx) > 10 or math.abs(p.player.depthSpeed) > 10) then -- 799
				curTwig = ti -- 803
			end -- 803
			ti = ti + 1 -- 794
		end -- 794
	end -- 794
	if curTwig >= 0 and curTwig ~= self.lastSnappedTwig then -- 794
		local tx = p.ox + TWIG_OFFSETS[curTwig + 1] -- 807
		vfx:spawnWoodSplinters(tx, 4, p.player.depth) -- 808
	end -- 808
	self.lastSnappedTwig = curTwig -- 810
	if self.creekLantern == nil then -- 810
		self.creekLantern = mountModel(self.container, PATH_LANTERN) -- 814
	end -- 814
	self.creekLantern.visible = true -- 816
	self.creekLantern.position = Vec3(ox + 12.24, 0.48, -0.74) -- 817
	self.creekLantern.angles = Vec3( -- 818
		0, -- 818
		0, -- 818
		math.sin(self.time * 1.6) * 2.8 -- 818
	) -- 818
	local lampX = p.ox + 1224 -- 820
	local ri = 0 -- 821
	do -- 821
		ri = 0 -- 822
		while ri < 4 do -- 822
			local phase = self.time * 2.1 + ri * 1.3 -- 823
			local sx = math.sin(phase) * (4 + ri * 2.5) -- 824
			local w = 22 - ri * 3.5 -- 825
			local a = math.floor(135 - ri * 26 + 0.5) -- 826
			groundFx:drawEllipse( -- 827
				Vec2(lampX + sx, -26 + ri * 14), -- 827
				w, -- 827
				2.2, -- 827
				Color(246, 214, 146, a) -- 827
			) -- 827
			ri = ri + 1 -- 822
		end -- 822
	end -- 822
	glow:drawEllipse( -- 829
		Vec2( -- 829
			lampX + math.sin(self.time * 1.7) * 3, -- 829
			2 -- 829
		), -- 829
		20, -- 829
		2.6, -- 829
		Color(242, 214, 148, 128) -- 829
	) -- 829
	if self.boughL == nil then -- 829
		self.boughL = mountModel(self.container, PATH_BOUGH) -- 833
		self.boughR = mountModel(self.container, PATH_BOUGH) -- 834
	end -- 834
	local targetReveal = smoothstep(p.ox + 1310, p.ox + 1435, p.player.x) -- 836
	self.creekReveal = self.creekReveal + (targetReveal - self.creekReveal) * math.min(1, dt * 4.5) -- 837
	local swayB = math.sin(self.time * 1.4) * 2.2 -- 838
	self.boughL.visible = true -- 839
	self.boughL.position = Vec3(ox + 13.15 - self.creekReveal * 1.15, 1.56 + self.creekReveal * 0.36, 1.15) -- 840
	self.boughL.angles = Vec3(0, 8, -8 + self.creekReveal * 16 + swayB) -- 841
	if self.boughR ~= nil then -- 841
		self.boughR.visible = true -- 844
		self.boughR.position = Vec3(ox + 14.35 + self.creekReveal * 1.15, 1.48 + self.creekReveal * 0.4, 1.08) -- 845
		self.boughR.angles = Vec3(0, 172, 10 - self.creekReveal * 18 - swayB) -- 846
	end -- 846
end -- 690
function Xiaoman3DEntities.prototype.getDebugState(self) -- 850
	return { -- 851
		room = self.lastRoom, -- 852
		doorOpenFrac = self.lastTowerState.doorOpenFrac, -- 853
		basinShakeTimer = self.basinShakeTimer, -- 854
		creekReveal = self.creekReveal, -- 855
		scavAnim = self.scavAnim, -- 856
		dogAnim = self.dogAnim, -- 857
		guardAnim = self.lastTowerState.guardAnim, -- 858
		cartAnim = self.cartAnim, -- 859
		activeRings = self.vfxRef ~= nil and self.vfxRef:getActiveRingCount() or 0, -- 860
		latchLiftFrac = self.latchLiftFrac, -- 861
		gateDoorCloseFrac = self.gateDoorCloseFrac, -- 862
		tower = self.lastTowerState -- 863
	} -- 863
end -- 850
return ____exports -- 850