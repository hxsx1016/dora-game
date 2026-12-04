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
local PATH_DISTANT_TOWER = "assets/xiaoman3d/distant_tower.glb" -- 23
local PATH_SCAV = "assets/xiaoman3d/scavenger.glb" -- 24
local PATH_DOG = "assets/xiaoman3d/dog.glb" -- 25
local PATH_CART = "assets/xiaoman3d/cart.glb" -- 26
local PATH_BOTTLE = "assets/xiaoman3d/bottle.glb" -- 27
local PATH_BASIN = "assets/xiaoman3d/basin.glb" -- 28
local PATH_LANTERN = "assets/xiaoman3d/lantern.glb" -- 29
local PATH_LATCH = "assets/xiaoman3d/latch.glb" -- 30
local PATH_GRASS = "assets/xiaoman3d/grass.glb" -- 31
local PATH_TWIG = "assets/xiaoman3d/twig.glb" -- 32
local PATH_BOUGH = "assets/xiaoman3d/bough.glb" -- 33
local PATH_GATE_DOOR = "assets/xiaoman3d/gate_door.glb" -- 34
local PATH_GATE_CLOTH = "assets/xiaoman3d/gate_cloth.glb" -- 35
____exports.BASIN_DEPTH = 18 -- 37
____exports.BASIN_BASE_HEIGHT = 9.5 -- 38
local TWIG_OFFSETS = {235, 455, 865, 1115} -- 40
--- 森林沿路边与溪岸自然野草丛（严格落在干岸草坪，避开旧渠 700..790 与溪湾 1150..1260 水面，且近侧压低零遮挡）
local FOREST_GRASS_CLUMPS = { -- 51
	{ -- 52
		x = 170, -- 52
		z = 0.54, -- 52
		yaw = 18, -- 52
		scaleX = 0.95, -- 52
		scaleY = 0.82 -- 52
	}, -- 52
	{ -- 53
		x = 258, -- 53
		z = -0.58, -- 53
		yaw = 12, -- 53
		scaleX = 1.08, -- 53
		scaleY = 1.02 -- 53
	}, -- 53
	{ -- 54
		x = 422, -- 54
		z = 0.52, -- 54
		yaw = -16, -- 54
		scaleX = 0.96, -- 54
		scaleY = 0.84 -- 54
	}, -- 54
	{ -- 55
		x = 676, -- 55
		z = -0.56, -- 55
		yaw = 155, -- 55
		scaleX = 1.12, -- 55
		scaleY = 1.05 -- 55
	}, -- 55
	{ -- 56
		x = 816, -- 56
		z = 0.48, -- 56
		yaw = 24, -- 56
		scaleX = 0.98, -- 56
		scaleY = 0.86 -- 56
	}, -- 56
	{ -- 57
		x = 1126, -- 57
		z = -0.62, -- 57
		yaw = 168, -- 57
		scaleX = 1.14, -- 57
		scaleY = 1.08 -- 57
	}, -- 57
	{ -- 58
		x = 1284, -- 58
		z = 0.46, -- 58
		yaw = -22, -- 58
		scaleX = 0.96, -- 58
		scaleY = 0.85 -- 58
	}, -- 58
	{ -- 59
		x = 1492, -- 59
		z = -0.72, -- 59
		yaw = 140, -- 59
		scaleX = 1.1, -- 59
		scaleY = 1 -- 59
	} -- 59
} -- 59
local function mountModel(parent, path) -- 77
	local m = Model3D(path) -- 78
	if m.parent ~= nil then -- 78
		m:removeFromParent(false) -- 80
	end -- 80
	parent:addChild(m) -- 82
	m.visible = false -- 83
	return m -- 84
end -- 77
local function clamp01(v) -- 87
	if v <= 0 then -- 87
		return 0 -- 88
	end -- 88
	if v >= 1 then -- 88
		return 1 -- 89
	end -- 89
	return v -- 90
end -- 87
local function smoothstep(e0, e1, x) -- 93
	local t = clamp01((x - e0) / math.max(0.0001, e1 - e0)) -- 94
	return t * t * (3 - 2 * t) -- 95
end -- 93
local function wrapYawDeg(deg) -- 98
	local a = deg % 360 -- 99
	if a > 180 then -- 99
		a = a - 360 -- 101
	elseif a < -180 then -- 101
		a = a + 360 -- 103
	end -- 103
	return a -- 105
end -- 98
local function shortestYawDelta(fromDeg, toDeg) -- 108
	return wrapYawDeg(toDeg - fromDeg) -- 109
end -- 108
local function lerp(a, b, t) -- 112
	return a + (b - a) * t -- 113
end -- 112
____exports.Xiaoman3DEntities = __TS__Class() -- 116
local Xiaoman3DEntities = ____exports.Xiaoman3DEntities -- 116
Xiaoman3DEntities.name = "Xiaoman3DEntities" -- 116
function Xiaoman3DEntities.prototype.____constructor(self, root) -- 194
	self.container = Node3D() -- 117
	self.moonLight = DirectionalLight3D() -- 120
	self.fillLight = DirectionalLight3D() -- 121
	self.roomLightA = PointLight3D() -- 122
	self.roomLightB = PointLight3D() -- 123
	self.gateClothPlaying = false -- 132
	self.gateDoorCloseFrac = 0 -- 133
	self.gateBreathTimer = 0 -- 134
	self.cartAnim = "" -- 140
	self.prevCartAxle = 0 -- 141
	self.latchLiftFrac = 0 -- 142
	self.latchLastX = 320 -- 143
	self.latchLastY = 0 -- 144
	self.latchLastW = 48 -- 145
	self.clothWispTimer = 0 -- 146
	self.scavAnim = "" -- 153
	self.scavYaw = -80 -- 154
	self.prevScavX = 0 -- 155
	self.prevScavDepth = 0 -- 156
	self.basinShakeTimer = 0 -- 157
	self.prevBottleLandT = 0 -- 158
	self.culvertMistTimer = 0 -- 159
	self.dogAnim = "" -- 163
	self.dogYaw = -84 -- 164
	self.prevDogX = 0 -- 165
	self.prevDogDepth = 0 -- 166
	self.grasses = {} -- 168
	self.twigs = {} -- 169
	self.creekReveal = 0 -- 172
	self.lastSnappedTwig = -1 -- 173
	self.lastTowerState = { -- 177
		doorOpenFrac = 0, -- 178
		guardAnim = "", -- 179
		doorAnim = "", -- 180
		paperVisible = false, -- 181
		brushVisible = false, -- 182
		bowlVisible = false, -- 183
		lampAtWindow = false, -- 184
		row1CharsShown = 0 -- 185
	} -- 185
	self.lastRoom = "" -- 189
	self.time = 0 -- 190
	self.animatedModels = {} -- 191
	root:addChild(self.container) -- 195
	self.towerCtrl = __TS__New(Xiaoman3DTowerController, self.container) -- 196
	self.moonLight.color = Color3(135, 168, 214) -- 199
	self.moonLight.intensity = 1.35 -- 200
	self.moonLight.angles = Vec3(-44, -28, 0) -- 201
	self.moonLight.castShadow = true -- 202
	self.moonLight.shadowBias = 0.0018 -- 203
	self.moonLight.shadowNormalBias = 0.028 -- 204
	self.moonLight.shadowSoftness = 1.6 -- 205
	self.container:addChild(self.moonLight) -- 206
	self.fillLight.color = Color3(62, 82, 112) -- 209
	self.fillLight.intensity = 0.42 -- 210
	self.fillLight.angles = Vec3(28, 146, 0) -- 211
	self.fillLight.castShadow = false -- 212
	self.container:addChild(self.fillLight) -- 213
	self.roomLightA.color = Color3(255, 198, 112) -- 216
	self.roomLightA.intensity = 0 -- 217
	self.roomLightA.range = 4 -- 218
	self.container:addChild(self.roomLightA) -- 219
	self.roomLightB.color = Color3(156, 186, 224) -- 221
	self.roomLightB.intensity = 0 -- 222
	self.roomLightB.range = 3 -- 223
	self.container:addChild(self.roomLightB) -- 224
end -- 194
function Xiaoman3DEntities.prototype.registerAnimated(self, m) -- 227
	local ____self_animatedModels_0 = self.animatedModels -- 227
	____self_animatedModels_0[#____self_animatedModels_0 + 1] = m -- 228
	return m -- 229
end -- 227
function Xiaoman3DEntities.prototype.hideAllEntities(self) -- 232
	if self.distantTower ~= nil then -- 232
		self.distantTower.visible = false -- 233
	end -- 233
	if self.gateDoor ~= nil then -- 233
		self.gateDoor.visible = false -- 234
	end -- 234
	if self.gateCloth ~= nil then -- 234
		self.gateCloth.visible = false -- 235
	end -- 235
	if self.cart ~= nil then -- 235
		self.cart.visible = false -- 237
	end -- 237
	if self.latch ~= nil then -- 237
		self.latch.visible = false -- 238
	end -- 238
	if self.outsideLantern ~= nil then -- 238
		self.outsideLantern.visible = false -- 239
	end -- 239
	if self.scav ~= nil then -- 239
		self.scav.visible = false -- 241
	end -- 241
	if self.shelfBottle ~= nil then -- 241
		self.shelfBottle.visible = false -- 242
	end -- 242
	if self.airBottle ~= nil then -- 242
		self.airBottle.visible = false -- 243
	end -- 243
	if self.basin ~= nil then -- 243
		self.basin.visible = false -- 244
	end -- 244
	if self.dog ~= nil then -- 244
		self.dog.visible = false -- 246
	end -- 246
	if self.creekLantern ~= nil then -- 246
		self.creekLantern.visible = false -- 247
	end -- 247
	local i = 0 -- 248
	do -- 248
		i = 0 -- 249
		while i < #self.grasses do -- 249
			self.grasses[i + 1].visible = false -- 249
			i = i + 1 -- 249
		end -- 249
	end -- 249
	do -- 249
		i = 0 -- 250
		while i < #self.twigs do -- 250
			self.twigs[i + 1].visible = false -- 250
			i = i + 1 -- 250
		end -- 250
	end -- 250
	if self.boughL ~= nil then -- 250
		self.boughL.visible = false -- 251
	end -- 251
	if self.boughR ~= nil then -- 251
		self.boughR.visible = false -- 252
	end -- 252
	self.towerCtrl:hide() -- 254
end -- 232
function Xiaoman3DEntities.prototype.hide(self) -- 257
	self:setPaused(true) -- 258
end -- 257
function Xiaoman3DEntities.prototype.setPaused(self, paused) -- 261
	local i = 0 -- 262
	do -- 262
		i = 0 -- 263
		while i < #self.animatedModels do -- 263
			local m = self.animatedModels[i + 1] -- 264
			if paused then -- 264
				if not m.paused then -- 264
					m:pause() -- 266
				end -- 266
			elseif m.paused then -- 266
				m:resume() -- 268
			end -- 268
			i = i + 1 -- 263
		end -- 263
	end -- 263
	self.towerCtrl:setPaused(paused) -- 271
end -- 261
function Xiaoman3DEntities.prototype.getLatchLiftFrac(self) -- 274
	return self.latchLiftFrac -- 275
end -- 274
function Xiaoman3DEntities.prototype.getTowerDoorOpenFrac(self) -- 278
	return self.lastTowerState.doorOpenFrac -- 279
end -- 278
function Xiaoman3DEntities.prototype.update(self, p, dt, camEyeX, camEyeZ, glow, groundFx, vfx, cue, onShake) -- 282
	self.vfxRef = vfx -- 293
	local paused = p.paused or dt <= 0 -- 294
	local safeDt = paused and 0 or math.min(0.05, dt) -- 295
	self:setPaused(paused) -- 296
	if not paused then -- 296
		self.time = self.time + safeDt -- 298
	end -- 298
	if self.lastRoom ~= p.room.key then -- 298
		self.lastRoom = p.room.key -- 302
		self:hideAllEntities() -- 303
		vfx:clear() -- 304
		self.basinShakeTimer = 0 -- 305
		self.prevBottleLandT = 0 -- 306
		self.prevCartAxle = p.cartAxle -- 307
		self.prevScavX = p.scavX -- 308
		self.prevScavDepth = p.scavDepth -- 309
		self.prevDogX = p.dogX -- 310
		self.prevDogDepth = p.dogDepth -- 311
		self.creekReveal = 0 -- 312
		self.lastSnappedTwig = -1 -- 313
		self.latchLiftFrac = p:cartLatchBounds() == nil and 1 or 0 -- 314
		self.gateDoorCloseFrac = p.countTick >= 360 and 1 or 0 -- 315
		self.gateBreathTimer = 0 -- 316
		self.clothWispTimer = 0 -- 317
		self.culvertMistTimer = 0 -- 318
		if p.room.key == "tower" then -- 318
			self.towerCtrl:resetRoom(p) -- 320
		end -- 320
	end -- 320
	if self.sky == nil then -- 320
		self.sky = mountModel(self.container, PATH_SKY) -- 326
	end -- 326
	self.sky.visible = true -- 328
	self.sky.position = Vec3( -- 329
		camEyeX, -- 329
		-0.35, -- 329
		math.min(0, camEyeZ * 0.15) -- 329
	) -- 329
	self.sky.scale = Vec3(1, 1, 1) -- 330
	if self.distantTower == nil then -- 330
		self.distantTower = mountModel(self.container, PATH_DISTANT_TOWER) -- 334
	end -- 334
	if p.room.key == "tower" then -- 334
		self.distantTower.visible = false -- 337
	elseif p.room.key == "forest" then -- 337
		self.distantTower.visible = true -- 339
		self.distantTower.position = Vec3(p.ox / 100 + 16.15, -0.15, -12.2) -- 340
		self.distantTower.angles = Vec3(0, -14, 0) -- 341
		self.distantTower.scale = Vec3(1.12, 1.12, 1.12) -- 342
	else -- 342
		self.distantTower.visible = true -- 344
		self.distantTower.position = Vec3( -- 345
			camEyeX + 5.85, -- 345
			0.55, -- 345
			math.min(0, camEyeZ * 0.15) - 13.4 -- 345
		) -- 345
		self.distantTower.angles = Vec3(0, -22, 0) -- 346
		self.distantTower.scale = Vec3(1, 1, 1) -- 347
	end -- 347
	if p.room.key == "gate" then -- 347
		self:updateGate(p, safeDt, vfx, cue) -- 351
	elseif p.room.key == "outside" then -- 351
		self:updateOutside( -- 353
			p, -- 353
			safeDt, -- 353
			vfx, -- 353
			cue, -- 353
			onShake -- 353
		) -- 353
	elseif p.room.key == "village" then -- 353
		self:updateVillage( -- 355
			p, -- 355
			safeDt, -- 355
			groundFx, -- 355
			vfx, -- 355
			onShake -- 355
		) -- 355
	elseif p.room.key == "forest" then -- 355
		self:updateForest( -- 357
			p, -- 357
			safeDt, -- 357
			glow, -- 357
			groundFx, -- 357
			vfx -- 357
		) -- 357
	elseif p.room.key == "tower" then -- 357
		self.lastTowerState = self.towerCtrl:update( -- 359
			p, -- 360
			safeDt, -- 361
			cue.tower.seqElapsed, -- 362
			self.moonLight, -- 363
			self.fillLight, -- 364
			self.roomLightA, -- 365
			self.roomLightB, -- 366
			vfx, -- 367
			onShake -- 368
		) -- 368
	end -- 368
end -- 282
function Xiaoman3DEntities.prototype.updateGate(self, p, dt, vfx, cue) -- 375
	local ox = p.ox / 100 -- 376
	local ____opt_3 = p.room.story -- 376
	local ____opt_1 = ____opt_3 and ____opt_3.gate -- 376
	local doorX = (____opt_1 and ____opt_1.doorX or p.ox + 860) / 100 -- 377
	local m = clamp01(cue.gate.effectiveMorph) -- 378
	local tick = cue.gate.countTick -- 379
	self.moonLight.color = Color3( -- 382
		math.floor(lerp(160, 128, m) + 0.5), -- 383
		math.floor(lerp(172, 166, m) + 0.5), -- 384
		math.floor(lerp(196, 222, m) + 0.5) -- 385
	) -- 385
	self.moonLight.intensity = lerp(1.38, 1.72, m) -- 387
	self.moonLight.angles = Vec3( -- 388
		-42, -- 388
		lerp(-18, -32, m), -- 388
		0 -- 388
	) -- 388
	self.fillLight.color = Color3(64, 88, 122) -- 390
	self.fillLight.intensity = 0.58 -- 391
	if self.gateDoor == nil then -- 391
		self.gateDoor = mountModel(self.container, PATH_GATE_DOOR) -- 395
	end -- 395
	local targetClose = p.phase == "gate-count" and smoothstep(0, 340, tick) or 1 -- 397
	self.gateDoorCloseFrac = targetClose -- 400
	self.gateDoor.visible = true -- 401
	self.gateDoor.position = Vec3(doorX + 0.04, 0, -0.5) -- 402
	self.gateDoor.angles = Vec3(0, -(1 - self.gateDoorCloseFrac) * 54, 0) -- 404
	local innerWarm = 1 - self.gateDoorCloseFrac * 0.86 + (p.phase == "gate-wait" and 0.25 or 0) -- 407
	self.roomLightA.color = Color3(248, 178, 92) -- 408
	self.roomLightA.intensity = math.max(0.25, 2.35 * innerWarm) * (0.94 + math.sin(self.time * 3.1) * 0.06) -- 409
	self.roomLightA.range = 4.6 -- 410
	self.roomLightA.position = Vec3(doorX - 0.35, 0.82, 0.05) -- 411
	self.roomLightB.color = Color3(156, 192, 232) -- 414
	self.roomLightB.intensity = lerp(0.7, 1.55, m) -- 415
	self.roomLightB.range = 5 -- 416
	self.roomLightB.position = Vec3(ox + 10.65, 1.32, 0.42) -- 417
	if self.gateCloth == nil then -- 417
		self.gateCloth = self:registerAnimated(mountModel(self.container, PATH_GATE_CLOTH)) -- 421
	end -- 421
	self.gateCloth.visible = true -- 423
	self.gateCloth.position = Vec3(ox + 10.4, 0.64, -0.34) -- 424
	self.gateCloth.angles = Vec3(0, 12, 0) -- 425
	if not self.gateClothPlaying then -- 425
		self.gateClothPlaying = true -- 427
		self.gateCloth:play("flutter", true) -- 428
	end -- 428
	self.gateCloth.speed = 0.85 + m * 0.45 -- 430
	if dt > 0 and p.phase == "gate-count" and tick >= 1255 and tick < 1438 then -- 430
		self.gateBreathTimer = self.gateBreathTimer + dt -- 434
		if self.gateBreathTimer >= 0.48 then -- 434
			self.gateBreathTimer = 0 -- 436
			local px = p.player.x / 100 -- 437
			local py = p.player.y / 100 + 0.5 -- 438
			local pz = -p.player.depth / 100 + 0.04 -- 439
			vfx:spawnWisp( -- 440
				px - 0.08, -- 440
				py, -- 440
				pz, -- 440
				-0.06, -- 440
				0.055, -- 440
				0.03, -- 440
				0.72, -- 440
				214, -- 440
				228, -- 440
				242, -- 440
				1.25 -- 440
			) -- 440
		end -- 440
	end -- 440
end -- 375
function Xiaoman3DEntities.prototype.updateOutside(self, p, dt, vfx, cue, onShake) -- 447
	local ox = p.ox / 100 -- 454
	self.moonLight.color = Color3(148, 182, 228) -- 456
	self.moonLight.intensity = 1.78 -- 457
	self.moonLight.angles = Vec3(-44, -26, 0) -- 458
	self.fillLight.color = Color3(74, 98, 134) -- 459
	self.fillLight.intensity = 0.62 -- 460
	local pulse = 0.92 + math.sin(self.time * 2.4) * 0.08 -- 463
	self.roomLightA.color = Color3(255, 196, 108) -- 464
	self.roomLightA.intensity = 2.6 * pulse -- 465
	self.roomLightA.range = 5.2 -- 466
	self.roomLightA.position = Vec3(ox + 11.2, 1.55, -0.75) -- 467
	local memW = math.sin(clamp01(cue.outside.clothMemoryT) * math.pi) -- 470
	self.roomLightB.color = Color3( -- 471
		math.floor(lerp(166, 255, memW) + 0.5), -- 472
		math.floor(lerp(192, 192, memW) + 0.5), -- 473
		math.floor(lerp(224, 108, memW) + 0.5) -- 474
	) -- 474
	self.roomLightB.intensity = lerp(1.05, 2.55, memW) -- 476
	self.roomLightB.range = lerp(3.2, 4, memW) -- 477
	self.roomLightB.position = Vec3( -- 478
		p.cartAxle / 100 - 0.25 * memW, -- 478
		lerp(1.65, 1.38, memW), -- 478
		0.72 -- 478
	) -- 478
	if dt > 0 and memW > 0.25 then -- 478
		self.clothWispTimer = self.clothWispTimer + dt -- 481
		if self.clothWispTimer >= 0.14 then -- 481
			self.clothWispTimer = 0 -- 483
			local cx = p.cartAxle / 100 - 0.26 -- 484
			local cy = (p.room.cart.baseY + 26) / 100 -- 485
			vfx:spawnWisp( -- 486
				cx + math.sin(self.time * 7) * 0.08, -- 487
				cy, -- 488
				0.06, -- 489
				0.02, -- 490
				0.16, -- 491
				0.02, -- 492
				0.44, -- 493
				255, -- 494
				206, -- 495
				124, -- 496
				0.85 -- 497
			) -- 497
		end -- 497
	end -- 497
	local c = p.room.cart -- 503
	if c.bodyW > 0 then -- 503
		if self.cart == nil then -- 503
			self.cart = self:registerAnimated(mountModel(self.container, PATH_CART)) -- 506
		end -- 506
		self.cart.visible = true -- 508
		self.cart.position = Vec3(p.cartAxle / 100, c.baseY / 100, -(c.depth or 0) / 100) -- 509
		self.cart.angles = Vec3(0, 0, 0) -- 510
		local rolling = math.abs(p.cartAxle - self.prevCartAxle) > 0.04 -- 512
		self.prevCartAxle = p.cartAxle -- 513
		local nextAnim = rolling and "roll" or "idle" -- 514
		if self.cartAnim ~= nextAnim then -- 514
			self.cartAnim = nextAnim -- 516
			self.cart:play(nextAnim, true) -- 517
		end -- 517
		self.cart.speed = rolling and 1.15 or 0.75 -- 519
	end -- 519
	local latchBounds = p:cartLatchBounds() -- 523
	if self.latch == nil then -- 523
		self.latch = mountModel(self.container, PATH_LATCH) -- 525
	end -- 525
	if latchBounds ~= nil then -- 525
		self.latchLastX = latchBounds.x + latchBounds.width * 0.5 -- 528
		self.latchLastY = latchBounds.y -- 529
		self.latchLastW = latchBounds.width -- 530
		self.latchLiftFrac = 0 -- 531
		self.latch.visible = true -- 532
		self.latch.position = Vec3(self.latchLastX / 100, self.latchLastY / 100, 0.18) -- 533
		self.latch.scale = Vec3( -- 534
			math.max(0.7, self.latchLastW / 48), -- 534
			1, -- 534
			1.35 -- 534
		) -- 534
	elseif self.latchLiftFrac < 1 then -- 534
		local justDocked = self.latchLiftFrac == 0 -- 536
		if justDocked then -- 536
			onShake(0.28) -- 538
			vfx:spawnWoodSplinters(self.latchLastX, self.latchLastY + 34, 0) -- 539
		end -- 539
		if dt > 0 then -- 539
			self.latchLiftFrac = math.min(1, self.latchLiftFrac + dt * 1.65) -- 542
		end -- 542
		local eased = smoothstep(0, 1, self.latchLiftFrac) -- 544
		self.latch.visible = self.latchLiftFrac < 0.98 -- 545
		self.latch.position = Vec3(self.latchLastX / 100, self.latchLastY / 100 + eased * 0.46, 0.18) -- 546
		self.latch.scale = Vec3( -- 547
			math.max(0.7, self.latchLastW / 48), -- 547
			math.max(0.05, 1 - eased * 0.65), -- 547
			1.35 -- 547
		) -- 547
	else -- 547
		self.latch.visible = false -- 549
	end -- 549
	if self.outsideLantern == nil then -- 549
		self.outsideLantern = mountModel(self.container, PATH_LANTERN) -- 554
	end -- 554
	self.outsideLantern.visible = true -- 556
	self.outsideLantern.position = Vec3(ox + 11.2, 1.48, -0.95) -- 557
	self.outsideLantern.angles = Vec3( -- 558
		0, -- 558
		0, -- 558
		math.sin(self.time * 1.9) * 3.5 -- 558
	) -- 558
end -- 447
function Xiaoman3DEntities.prototype.updateVillage(self, p, dt, groundFx, vfx, onShake) -- 563
	local ox = p.ox / 100 -- 570
	self.moonLight.color = Color3(138, 172, 220) -- 572
	self.moonLight.intensity = 1.62 -- 573
	self.moonLight.angles = Vec3(-52, -32, 0) -- 574
	self.fillLight.color = Color3(68, 88, 118) -- 575
	self.fillLight.intensity = 0.58 -- 576
	local culvertPulse = p.passed and 0.85 + 0.15 * math.sin(self.time * 2.2) or 1 -- 579
	self.roomLightA.color = Color3(162, 198, 236) -- 580
	self.roomLightA.intensity = (p.passed and 2.25 or 1.95) * culvertPulse -- 581
	self.roomLightA.range = 4.2 -- 582
	self.roomLightA.position = Vec3(ox + (p.passed and 5.95 or 5.75), 1.32, p.passed and -0.1 or 0.45) -- 583
	self.roomLightB.color = Color3(212, 178, 134) -- 586
	self.roomLightB.intensity = 1.05 -- 587
	self.roomLightB.range = 2.5 -- 588
	self.roomLightB.position = Vec3(ox + 1.12, 0.85, 0.36) -- 589
	if self.shelfBottle == nil then -- 589
		self.shelfBottle = mountModel(self.container, PATH_BOTTLE) -- 593
	end -- 593
	local showShelfBottle = p:bottleOnShelf() -- 595
	self.shelfBottle.visible = showShelfBottle -- 596
	if showShelfBottle and p.room.bottle ~= nil then -- 596
		self.shelfBottle.position = Vec3(p.room.bottle.x / 100, p.room.bottle.y / 100, 0) -- 598
	end -- 598
	if self.airBottle == nil then -- 598
		self.airBottle = mountModel(self.container, PATH_BOTTLE) -- 603
	end -- 603
	if p.bottleFly ~= nil then -- 603
		self.airBottle.visible = true -- 606
		local prog = clamp01(p.bottleFly.t / BOTTLE_FLY_TIME) -- 607
		local z = -(p.bottleFly.startDepth + (p.bottleFly.target.depth - p.bottleFly.startDepth) * prog) / 100 -- 608
		self.airBottle.position = Vec3(p.bottleFly.x / 100, p.bottleFly.y / 100, z) -- 609
		self.airBottle.angles = Vec3(self.time * 240, 0, -self.time * 540) -- 610
	else -- 610
		self.airBottle.visible = false -- 612
	end -- 612
	if p.bottleLandT > self.prevBottleLandT + 0.1 and p.bottleLandX >= 0 then -- 612
		local lx = p.bottleLandX -- 617
		local kind = p.bottleLandSurface -- 618
		vfx:spawnBottleImpact(lx, p.bottleLandY, p.bottleLandDepth, kind) -- 619
		if kind == "iron" then -- 619
			self.basinShakeTimer = 1.15 -- 621
			onShake(0.36) -- 622
		elseif kind == "brick" then -- 622
			onShake(0.18) -- 624
		end -- 624
	end -- 624
	self.prevBottleLandT = p.bottleLandT -- 627
	if self.basin == nil then -- 627
		self.basin = mountModel(self.container, PATH_BASIN) -- 631
	end -- 631
	local basinX = (p.room.basinX ~= nil and p.room.basinX or p.ox + 548) / 100 -- 633
	self.basin.visible = true -- 634
	self.basin.position = Vec3(basinX, ____exports.BASIN_BASE_HEIGHT / 100, -____exports.BASIN_DEPTH / 100) -- 635
	if self.basinShakeTimer > 0 then -- 635
		self.basinShakeTimer = math.max(0, self.basinShakeTimer - dt) -- 637
		local amp = self.basinShakeTimer / 1.15 -- 638
		local wobble = amp * amp -- 639
		self.basin.angles = Vec3( -- 640
			math.sin(self.time * 48) * 14 * wobble, -- 641
			math.sin(self.time * 24) * 6 * wobble, -- 642
			math.cos(self.time * 42) * 16 * wobble -- 643
		) -- 643
	else -- 643
		self.basin.angles = Vec3(0, 0, 0) -- 646
	end -- 646
	if p.room.scavenger ~= nil then -- 646
		if self.scav == nil then -- 646
			self.scav = self:registerAnimated(mountModel(self.container, PATH_SCAV)) -- 652
		end -- 652
		self.scav.visible = true -- 654
		self.scav.position = Vec3(p.scavX / 100, p.room.scavenger.y / 100, -p.scavDepth / 100) -- 655
		local dx = p.scavX - self.prevScavX -- 657
		local dDepth = p.scavDepth - self.prevScavDepth -- 658
		self.prevScavX = p.scavX -- 659
		self.prevScavDepth = p.scavDepth -- 660
		local stepMove = math.sqrt(dx * dx + dDepth * dDepth) -- 661
		local targetYaw = p.scavDir >= 0 and 80 or -80 -- 663
		if p.scavState == "chase" then -- 663
			local vx = p.player.x - p.scavX -- 665
			local vz = -(p.player.depth - p.scavDepth) -- 666
			if vx * vx + vz * vz > 1 then -- 666
				targetYaw = wrapYawDeg(math.atan(vx, vz) * (180 / math.pi)) -- 668
			end -- 668
		elseif p.scavState == "turn" or p.scavState == "walk" then -- 668
			local vx = p.scavTargetX - p.scavX -- 671
			local vz = -(p.scavTargetDepth - p.scavDepth) -- 672
			if vx * vx + vz * vz > 1 then -- 672
				targetYaw = wrapYawDeg(math.atan(vx, vz) * (180 / math.pi)) -- 674
			end -- 674
		elseif stepMove > 0.02 then -- 674
			targetYaw = wrapYawDeg(math.atan(dx, -dDepth) * (180 / math.pi)) -- 677
		end -- 677
		self.scavYaw = wrapYawDeg(self.scavYaw + shortestYawDelta(self.scavYaw, targetYaw) * math.min(1, dt * 10)) -- 679
		self.scav.angles = Vec3(0, self.scavYaw, 0) -- 680
		local nextAnim = "idle" -- 682
		if p.scavState == "chase" then -- 682
			nextAnim = "chase" -- 684
		elseif p.scavState == "turn" then -- 684
			nextAnim = "turn" -- 686
		elseif p.scavState == "walk" or p.scavState == "back" or p.scavState == "patrol" and stepMove > 0.01 then -- 686
			nextAnim = "walk" -- 688
		else -- 688
			nextAnim = "idle" -- 690
		end -- 690
		if self.scavAnim ~= nextAnim then -- 690
			self.scavAnim = nextAnim -- 693
			self.scav:play(nextAnim, true) -- 694
		end -- 694
		local alert = p.scavState == "chase" or p.scavState == "turn" -- 698
		local coneCol = alert and Color(188, 72, 54, 48) or Color(128, 152, 184, 26) -- 699
		local edgeCol = alert and Color(214, 96, 68, 86) or Color(156, 182, 212, 48) -- 700
		local sx = p.scavX -- 701
		local sy = -p.scavDepth -- 702
		local rad = self.scavYaw * (math.pi / 180) -- 703
		local fx = math.sin(rad) -- 704
		local fy = math.cos(rad) -- 705
		local px = -fy -- 706
		local py = fx -- 707
		local coneLen = alert and 115 or 88 -- 708
		local halfSpread = 34 -- 709
		groundFx:drawPolygon( -- 710
			{ -- 710
				Vec2(sx, sy), -- 711
				Vec2(sx + fx * coneLen + px * halfSpread, sy + fy * coneLen + py * halfSpread), -- 712
				Vec2(sx + fx * coneLen - px * halfSpread, sy + fy * coneLen - py * halfSpread) -- 713
			}, -- 713
			coneCol, -- 714
			0.8, -- 714
			edgeCol -- 714
		) -- 714
	end -- 714
	if dt > 0 and p.passed then -- 714
		self.culvertMistTimer = self.culvertMistTimer + dt -- 719
		if self.culvertMistTimer >= 0.36 then -- 719
			self.culvertMistTimer = 0 -- 721
			local mx = ox + 5.75 + self.time * 0.37 % 0.5 -- 722
			vfx:spawnWisp( -- 723
				mx, -- 723
				0.08, -- 723
				-0.45, -- 723
				0.01, -- 723
				0.14, -- 723
				0.06, -- 723
				0.72, -- 723
				148, -- 723
				198, -- 723
				224, -- 723
				1.35 -- 723
			) -- 723
		end -- 723
	end -- 723
end -- 563
function Xiaoman3DEntities.prototype.updateForest(self, p, dt, glow, groundFx, vfx) -- 730
	local ox = p.ox / 100 -- 737
	self.moonLight.color = Color3(138, 178, 212) -- 739
	self.moonLight.intensity = 1.76 -- 740
	self.moonLight.angles = Vec3(-46, -24, 0) -- 741
	self.fillLight.color = Color3(68, 96, 114) -- 742
	self.fillLight.intensity = 0.68 -- 743
	local flick = 0.9 + math.sin(self.time * 3.6) * 0.06 + math.cos(self.time * 6.1) * 0.04 -- 746
	self.roomLightA.color = Color3(255, 198, 112) -- 747
	self.roomLightA.intensity = 3 * flick -- 748
	self.roomLightA.range = 5.8 -- 749
	self.roomLightA.position = Vec3(ox + 12.24, 0.72, -0.62) -- 750
	self.roomLightB.color = Color3(154, 194, 224) -- 753
	self.roomLightB.intensity = 1.35 -- 754
	self.roomLightB.range = 6.2 -- 755
	self.roomLightB.position = Vec3(ox + 7.45, 1.85, 0.65) -- 756
	if self.dog == nil then -- 756
		self.dog = self:registerAnimated(mountModel(self.container, PATH_DOG)) -- 760
	end -- 760
	self.dog.visible = true -- 762
	self.dog.position = Vec3(p.dogX / 100, 0, -p.dogDepth / 100) -- 763
	local ddx = p.dogX - self.prevDogX -- 765
	local ddDepth = p.dogDepth - self.prevDogDepth -- 766
	self.prevDogX = p.dogX -- 767
	self.prevDogDepth = p.dogDepth -- 768
	local dogMove = math.sqrt(ddx * ddx + ddDepth * ddDepth) -- 769
	local targetDogYaw = self.dogYaw >= 0 and 84 or -84 -- 771
	if p.dogState == "chase" or p.dogState == "ear" then -- 771
		local vx = p.player.x - p.dogX -- 773
		local vz = -(p.player.depth - p.dogDepth) -- 774
		if vx * vx + vz * vz > 1 then -- 774
			targetDogYaw = wrapYawDeg(math.atan(vx, vz) * (180 / math.pi)) -- 776
		end -- 776
	elseif dogMove > 0.02 then -- 776
		targetDogYaw = wrapYawDeg(math.atan(ddx, -ddDepth) * (180 / math.pi)) -- 779
	end -- 779
	self.dogYaw = wrapYawDeg(self.dogYaw + shortestYawDelta(self.dogYaw, targetDogYaw) * math.min(1, dt * 12)) -- 781
	self.dog.angles = Vec3(0, self.dogYaw, 0) -- 782
	local nextDogAnim = "walk" -- 784
	if p.dogState == "ear" then -- 784
		nextDogAnim = "ear" -- 786
	elseif p.dogState == "chase" then -- 786
		nextDogAnim = "chase" -- 788
	elseif p.dogState == "sniff" then -- 788
		nextDogAnim = "sniff" -- 790
	elseif dogMove > 0.01 then -- 790
		nextDogAnim = "walk" -- 792
	else -- 792
		nextDogAnim = "idle" -- 794
	end -- 794
	if self.dogAnim ~= nextDogAnim then -- 794
		self.dogAnim = nextDogAnim -- 797
		self.dog:play(nextDogAnim, true) -- 798
	end -- 798
	if #self.grasses == 0 then -- 798
		local gIdx = 0 -- 803
		do -- 803
			gIdx = 0 -- 804
			while gIdx < #FOREST_GRASS_CLUMPS do -- 804
				local ____self_grasses_5 = self.grasses -- 804
				____self_grasses_5[#____self_grasses_5 + 1] = mountModel(self.container, PATH_GRASS) -- 805
				gIdx = gIdx + 1 -- 804
			end -- 804
		end -- 804
	end -- 804
	local gi = 0 -- 808
	do -- 808
		gi = 0 -- 809
		while gi < #FOREST_GRASS_CLUMPS do -- 809
			local c = FOREST_GRASS_CLUMPS[gi + 1] -- 810
			local sway = math.sin(self.time * 1.8 + gi * 1.1) * 2.2 -- 811
			local clump = self.grasses[gi + 1] -- 812
			clump.visible = true -- 813
			clump.position = Vec3(ox + c.x / 100, 0, c.z) -- 814
			clump.angles = Vec3(0, c.yaw, sway) -- 815
			clump.scale = Vec3(c.scaleX, c.scaleY, 1) -- 816
			gi = gi + 1 -- 809
		end -- 809
	end -- 809
	if #self.twigs == 0 then -- 809
		local ti = 0 -- 821
		do -- 821
			ti = 0 -- 822
			while ti < #TWIG_OFFSETS do -- 822
				local ____self_twigs_6 = self.twigs -- 822
				____self_twigs_6[#____self_twigs_6 + 1] = mountModel(self.container, PATH_TWIG) -- 823
				ti = ti + 1 -- 822
			end -- 822
		end -- 822
	end -- 822
	local curTwig = -1 -- 826
	local ti = 0 -- 827
	do -- 827
		ti = 0 -- 828
		while ti < #TWIG_OFFSETS do -- 828
			local tx = p.ox + TWIG_OFFSETS[ti + 1] -- 829
			local m = self.twigs[ti + 1] -- 830
			m.visible = true -- 831
			m.position = Vec3(tx / 100, 0.005, 0.06) -- 832
			m.angles = Vec3(0, ti * 35, 0) -- 833
			if not p.player.crouch and p.player.y <= 8 and math.abs(p.player.x - tx) <= 18 and math.abs(p.player.depth + 6) <= 24 and (math.abs(p.player.vx) > 10 or math.abs(p.player.depthSpeed) > 10) then -- 833
				curTwig = ti -- 837
			end -- 837
			ti = ti + 1 -- 828
		end -- 828
	end -- 828
	if curTwig >= 0 and curTwig ~= self.lastSnappedTwig then -- 828
		local tx = p.ox + TWIG_OFFSETS[curTwig + 1] -- 841
		vfx:spawnWoodSplinters(tx, 4, p.player.depth) -- 842
	end -- 842
	self.lastSnappedTwig = curTwig -- 844
	if self.creekLantern == nil then -- 844
		self.creekLantern = mountModel(self.container, PATH_LANTERN) -- 848
	end -- 848
	self.creekLantern.visible = true -- 850
	self.creekLantern.position = Vec3(ox + 12.24, 0.48, -0.74) -- 851
	self.creekLantern.angles = Vec3( -- 852
		0, -- 852
		0, -- 852
		math.sin(self.time * 1.6) * 2.8 -- 852
	) -- 852
	local lampX = p.ox + 1224 -- 854
	local ri = 0 -- 855
	do -- 855
		ri = 0 -- 856
		while ri < 4 do -- 856
			local phase = self.time * 2.1 + ri * 1.3 -- 857
			local sx = math.sin(phase) * (4 + ri * 2.5) -- 858
			local w = 22 - ri * 3.5 -- 859
			local a = math.floor(135 - ri * 26 + 0.5) -- 860
			groundFx:drawEllipse( -- 861
				Vec2(lampX + sx, -26 + ri * 14), -- 861
				w, -- 861
				2.2, -- 861
				Color(246, 214, 146, a) -- 861
			) -- 861
			ri = ri + 1 -- 856
		end -- 856
	end -- 856
	glow:drawEllipse( -- 863
		Vec2( -- 863
			lampX + math.sin(self.time * 1.7) * 3, -- 863
			2 -- 863
		), -- 863
		20, -- 863
		2.6, -- 863
		Color(242, 214, 148, 128) -- 863
	) -- 863
	if self.boughL == nil then -- 863
		self.boughL = mountModel(self.container, PATH_BOUGH) -- 867
		self.boughR = mountModel(self.container, PATH_BOUGH) -- 868
	end -- 868
	local targetReveal = smoothstep(p.ox + 1310, p.ox + 1435, p.player.x) -- 870
	self.creekReveal = self.creekReveal + (targetReveal - self.creekReveal) * math.min(1, dt * 4.5) -- 871
	local swayB = math.sin(self.time * 1.4) * 1.8 -- 872
	self.boughL.visible = true -- 873
	self.boughL.position = Vec3(ox + 12.7, 1.62 + self.creekReveal * 0.14, -1.32) -- 874
	self.boughL.angles = Vec3(0, 8 + self.creekReveal * 58, -4 + self.creekReveal * 26 + swayB) -- 875
	self.boughL.scale = Vec3(1.18, 1, 1) -- 876
	if self.boughR ~= nil then -- 876
		self.boughR.visible = true -- 879
		self.boughR.position = Vec3(ox + 15.7, 1.58 + self.creekReveal * 0.14, -1.32) -- 880
		self.boughR.angles = Vec3(0, 172 - self.creekReveal * 58, 4 - self.creekReveal * 26 - swayB) -- 881
		self.boughR.scale = Vec3(1.18, 1, 1) -- 882
	end -- 882
end -- 730
function Xiaoman3DEntities.prototype.getDebugState(self) -- 886
	return { -- 887
		room = self.lastRoom, -- 888
		doorOpenFrac = self.lastTowerState.doorOpenFrac, -- 889
		basinShakeTimer = self.basinShakeTimer, -- 890
		creekReveal = self.creekReveal, -- 891
		scavAnim = self.scavAnim, -- 892
		dogAnim = self.dogAnim, -- 893
		guardAnim = self.lastTowerState.guardAnim, -- 894
		cartAnim = self.cartAnim, -- 895
		activeRings = self.vfxRef ~= nil and self.vfxRef:getActiveRingCount() or 0, -- 896
		latchLiftFrac = self.latchLiftFrac, -- 897
		gateDoorCloseFrac = self.gateDoorCloseFrac, -- 898
		tower = self.lastTowerState -- 899
	} -- 899
end -- 886
return ____exports -- 886