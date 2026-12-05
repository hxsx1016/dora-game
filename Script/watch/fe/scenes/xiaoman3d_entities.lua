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
	if m.parent ~= nil then -- 79
		m:removeFromParent(false) -- 80
	end -- 80
	parent:addChild(m) -- 82
	m.visible = false -- 83
	return m -- 84
end -- 77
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
local function wrapYawDeg(deg) -- 98
	local a = deg % 360 -- 99
	if a > 180 then -- 100
		a = a - 360 -- 101
	elseif a < -180 then -- 102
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
function Xiaoman3DEntities.prototype.____constructor(self, root) -- 195
	self.container = Node3D() -- 117
	self.moonLight = DirectionalLight3D() -- 120
	self.fillLight = DirectionalLight3D() -- 121
	self.roomLightA = PointLight3D() -- 122
	self.roomLightB = PointLight3D() -- 123
	self.gateClothPlaying = false -- 132
	self.gateDoorCloseFrac = 0 -- 133
	self.gateBreathTimer = 0 -- 134
	self.prevBehindGateImpulse = 0 -- 135
	self.cartAnim = "" -- 141
	self.prevCartAxle = 0 -- 142
	self.latchLiftFrac = 0 -- 143
	self.latchLastX = 320 -- 144
	self.latchLastY = 0 -- 145
	self.latchLastW = 48 -- 146
	self.clothWispTimer = 0 -- 147
	self.scavAnim = "" -- 154
	self.scavYaw = -80 -- 155
	self.prevScavX = 0 -- 156
	self.prevScavDepth = 0 -- 157
	self.basinShakeTimer = 0 -- 158
	self.prevBottleLandT = 0 -- 159
	self.culvertMistTimer = 0 -- 160
	self.dogAnim = "" -- 164
	self.dogYaw = -84 -- 165
	self.prevDogX = 0 -- 166
	self.prevDogDepth = 0 -- 167
	self.grasses = {} -- 169
	self.twigs = {} -- 170
	self.creekReveal = 0 -- 173
	self.lastSnappedTwig = -1 -- 174
	self.lastTowerState = { -- 178
		doorOpenFrac = 0, -- 179
		guardAnim = "", -- 180
		doorAnim = "", -- 181
		paperVisible = false, -- 182
		brushVisible = false, -- 183
		bowlVisible = false, -- 184
		lampAtWindow = false, -- 185
		row1CharsShown = 0 -- 186
	} -- 186
	self.lastRoom = "" -- 190
	self.time = 0 -- 191
	self.animatedModels = {} -- 192
	root:addChild(self.container) -- 196
	self.towerCtrl = __TS__New(Xiaoman3DTowerController, self.container) -- 197
	self.moonLight.color = Color3(135, 168, 214) -- 200
	self.moonLight.intensity = 1.35 -- 201
	self.moonLight.angles = Vec3(-44, -28, 0) -- 202
	self.moonLight.castShadow = true -- 203
	self.moonLight.shadowBias = 0.0018 -- 204
	self.moonLight.shadowNormalBias = 0.028 -- 205
	self.moonLight.shadowSoftness = 1.6 -- 206
	self.container:addChild(self.moonLight) -- 207
	self.fillLight.color = Color3(62, 82, 112) -- 210
	self.fillLight.intensity = 0.42 -- 211
	self.fillLight.angles = Vec3(28, 146, 0) -- 212
	self.fillLight.castShadow = false -- 213
	self.container:addChild(self.fillLight) -- 214
	self.roomLightA.color = Color3(255, 198, 112) -- 217
	self.roomLightA.intensity = 0 -- 218
	self.roomLightA.range = 4 -- 219
	self.container:addChild(self.roomLightA) -- 220
	self.roomLightB.color = Color3(156, 186, 224) -- 222
	self.roomLightB.intensity = 0 -- 223
	self.roomLightB.range = 3 -- 224
	self.container:addChild(self.roomLightB) -- 225
end -- 195
function Xiaoman3DEntities.prototype.registerAnimated(self, m) -- 228
	local ____self_animatedModels_0 = self.animatedModels -- 229
	____self_animatedModels_0[#____self_animatedModels_0 + 1] = m -- 229
	return m -- 230
end -- 228
function Xiaoman3DEntities.prototype.hideAllEntities(self) -- 233
	if self.distantTower ~= nil then -- 234
		self.distantTower.visible = false -- 234
	end -- 234
	if self.gateDoor ~= nil then -- 235
		self.gateDoor.visible = false -- 235
	end -- 235
	if self.gateCloth ~= nil then -- 236
		self.gateCloth.visible = false -- 236
	end -- 236
	if self.cart ~= nil then -- 238
		self.cart.visible = false -- 238
	end -- 238
	if self.latch ~= nil then -- 239
		self.latch.visible = false -- 239
	end -- 239
	if self.outsideLantern ~= nil then -- 240
		self.outsideLantern.visible = false -- 240
	end -- 240
	if self.scav ~= nil then -- 242
		self.scav.visible = false -- 242
	end -- 242
	if self.shelfBottle ~= nil then -- 243
		self.shelfBottle.visible = false -- 243
	end -- 243
	if self.airBottle ~= nil then -- 244
		self.airBottle.visible = false -- 244
	end -- 244
	if self.basin ~= nil then -- 245
		self.basin.visible = false -- 245
	end -- 245
	if self.dog ~= nil then -- 247
		self.dog.visible = false -- 247
	end -- 247
	if self.creekLantern ~= nil then -- 248
		self.creekLantern.visible = false -- 248
	end -- 248
	local i = 0 -- 249
	do -- 249
		i = 0 -- 250
		while i < #self.grasses do -- 250
			self.grasses[i + 1].visible = false -- 250
			i = i + 1 -- 250
		end -- 250
	end -- 250
	do -- 250
		i = 0 -- 251
		while i < #self.twigs do -- 251
			self.twigs[i + 1].visible = false -- 251
			i = i + 1 -- 251
		end -- 251
	end -- 251
	if self.boughL ~= nil then -- 252
		self.boughL.visible = false -- 252
	end -- 252
	if self.boughR ~= nil then -- 253
		self.boughR.visible = false -- 253
	end -- 253
	self.towerCtrl:hide() -- 255
end -- 233
function Xiaoman3DEntities.prototype.hide(self) -- 258
	self:setPaused(true) -- 259
end -- 258
function Xiaoman3DEntities.prototype.setPaused(self, paused) -- 262
	local i = 0 -- 263
	do -- 263
		i = 0 -- 264
		while i < #self.animatedModels do -- 264
			local m = self.animatedModels[i + 1] -- 265
			if paused then -- 266
				if not m.paused then -- 267
					m:pause() -- 267
				end -- 267
			elseif m.paused then -- 268
				m:resume() -- 269
			end -- 269
			i = i + 1 -- 264
		end -- 264
	end -- 264
	self.towerCtrl:setPaused(paused) -- 272
end -- 262
function Xiaoman3DEntities.prototype.getLatchLiftFrac(self) -- 275
	return self.latchLiftFrac -- 276
end -- 275
function Xiaoman3DEntities.prototype.getTowerDoorOpenFrac(self) -- 279
	return self.lastTowerState.doorOpenFrac -- 280
end -- 279
function Xiaoman3DEntities.prototype.update(self, p, dt, camEyeX, camEyeZ, glow, groundFx, vfx, cue, onShake) -- 283
	self.vfxRef = vfx -- 294
	local paused = p.paused or dt <= 0 -- 295
	local safeDt = paused and 0 or math.min(0.05, dt) -- 296
	self:setPaused(paused) -- 297
	if not paused then -- 298
		self.time = self.time + safeDt -- 299
	end -- 299
	if self.lastRoom ~= p.room.key then -- 302
		self.lastRoom = p.room.key -- 303
		self:hideAllEntities() -- 304
		vfx:clear() -- 305
		self.basinShakeTimer = 0 -- 306
		self.prevBottleLandT = 0 -- 307
		self.prevCartAxle = p.cartAxle -- 308
		self.prevScavX = p.scavX -- 309
		self.prevScavDepth = p.scavDepth -- 310
		self.prevDogX = p.dogX -- 311
		self.prevDogDepth = p.dogDepth -- 312
		self.creekReveal = 0 -- 313
		self.lastSnappedTwig = -1 -- 314
		self.latchLiftFrac = p:cartLatchBounds() == nil and 1 or 0 -- 315
		self.gateDoorCloseFrac = p.countTick >= 360 and 1 or 0 -- 316
		self.gateBreathTimer = 0 -- 317
		self.prevBehindGateImpulse = 0 -- 318
		self.clothWispTimer = 0 -- 319
		self.culvertMistTimer = 0 -- 320
		if p.room.key == "tower" then -- 321
			self.towerCtrl:resetRoom(p) -- 322
		end -- 322
	end -- 322
	if self.sky == nil then -- 327
		self.sky = mountModel(self.container, PATH_SKY) -- 328
	end -- 328
	self.sky.visible = true -- 330
	self.sky.position = Vec3( -- 331
		camEyeX, -- 331
		-0.35, -- 331
		math.min(0, camEyeZ * 0.15) -- 331
	) -- 331
	self.sky.scale = Vec3(1, 1, 1) -- 332
	if self.distantTower == nil then -- 335
		self.distantTower = mountModel(self.container, PATH_DISTANT_TOWER) -- 336
	end -- 336
	if p.room.key == "tower" then -- 338
		self.distantTower.visible = false -- 339
	elseif p.room.key == "forest" then -- 340
		self.distantTower.visible = true -- 341
		self.distantTower.position = Vec3(p.ox / 100 + 16.15, -0.15, -12.2) -- 342
		self.distantTower.angles = Vec3(0, -14, 0) -- 343
		self.distantTower.scale = Vec3(1.12, 1.12, 1.12) -- 344
	else -- 344
		self.distantTower.visible = true -- 346
		self.distantTower.position = Vec3( -- 347
			camEyeX + 5.85, -- 347
			0.55, -- 347
			math.min(0, camEyeZ * 0.15) - 13.4 -- 347
		) -- 347
		self.distantTower.angles = Vec3(0, -22, 0) -- 348
		self.distantTower.scale = Vec3(1, 1, 1) -- 349
	end -- 349
	if p.room.key == "gate" or p.room.key == "city_night" then -- 352
		self:updateGate( -- 353
			p, -- 353
			safeDt, -- 353
			vfx, -- 353
			cue, -- 353
			onShake -- 353
		) -- 353
	elseif p.room.key == "outside" then -- 354
		self:updateOutside( -- 355
			p, -- 355
			safeDt, -- 355
			vfx, -- 355
			cue, -- 355
			onShake -- 355
		) -- 355
	elseif p.room.key == "village" then -- 356
		self:updateVillage( -- 357
			p, -- 357
			safeDt, -- 357
			groundFx, -- 357
			vfx, -- 357
			onShake -- 357
		) -- 357
	elseif p.room.key == "forest" then -- 358
		self:updateForest( -- 359
			p, -- 359
			safeDt, -- 359
			glow, -- 359
			groundFx, -- 359
			vfx -- 359
		) -- 359
	elseif p.room.key == "tower" then -- 360
		self.lastTowerState = self.towerCtrl:update( -- 361
			p, -- 362
			safeDt, -- 363
			cue.tower.seqElapsed, -- 364
			self.moonLight, -- 365
			self.fillLight, -- 366
			self.roomLightA, -- 367
			self.roomLightB, -- 368
			vfx, -- 369
			onShake -- 370
		) -- 370
	end -- 370
end -- 283
function Xiaoman3DEntities.prototype.updateGate(self, p, dt, vfx, cue, onShake) -- 377
	local ox = p.ox / 100 -- 384
	local ____opt_3 = p.room.story -- 385
	local ____opt_1 = ____opt_3 and ____opt_3.gate -- 385
	local doorX = (____opt_1 and ____opt_1.doorX or p.ox + 860) / 100 -- 385
	local m = clamp01(cue.gate.effectiveMorph) -- 386
	local tick = cue.gate.countTick -- 387
	local imp = clamp01(cue.gate.behindGateImpulse or 0) -- 388
	local silent = cue.gate.behindGateSilent == true -- 389
	if dt > 0 and imp > self.prevBehindGateImpulse + 0.15 then -- 392
		onShake(math.min(0.32, 0.1 + imp * 0.22)) -- 393
		vfx:spawnWoodSplinters(doorX * 100 + 8, 92, 0) -- 394
	end -- 394
	self.prevBehindGateImpulse = imp -- 396
	local coldShift = silent and math.min(1, m + 0.18) or m -- 399
	self.moonLight.color = Color3( -- 400
		math.floor(lerp(158, 108, coldShift) + 0.5), -- 401
		math.floor(lerp(170, 148, coldShift) + 0.5), -- 402
		math.floor(lerp(194, 212, coldShift) + 0.5) -- 403
	) -- 403
	self.moonLight.intensity = lerp(1.36, 1.56, m) -- 405
	self.moonLight.angles = Vec3( -- 406
		-42, -- 406
		lerp(-18, -32, m), -- 406
		0 -- 406
	) -- 406
	self.fillLight.color = Color3(54, 76, 110) -- 408
	self.fillLight.intensity = lerp(0.54, 0.38, coldShift) -- 409
	if self.gateDoor == nil then -- 412
		self.gateDoor = mountModel(self.container, PATH_GATE_DOOR) -- 413
	end -- 413
	local targetClose = p.phase == "gate-count" and smoothstep(0, 340, tick) or 1 -- 415
	self.gateDoorCloseFrac = targetClose -- 418
	self.gateDoor.visible = true -- 419
	local rattle = imp > 0.05 and math.sin(self.time * 58) * 0.012 * imp or 0 -- 420
	self.gateDoor.position = Vec3(doorX + 0.04 + rattle, 0, -0.5) -- 421
	self.gateDoor.angles = Vec3(0, -(1 - self.gateDoorCloseFrac) * 54 + rattle * 45, 0) -- 423
	local fireFlick = 0.84 + math.sin(self.time * 13.5) * 0.16 -- 426
	local innerWarm = 1 - self.gateDoorCloseFrac * 0.86 + imp * 0.95 -- 427
	if silent and p.phase ~= "gate-wait" then -- 428
		innerWarm = math.max(0.02, imp * 0.55) -- 429
	elseif p.phase == "gate-wait" then -- 430
		innerWarm = innerWarm + 0.28 -- 431
	end -- 431
	self.roomLightA.color = Color3( -- 433
		math.floor(lerp(248, 224, imp) + 0.5), -- 434
		math.floor(lerp(176, 98, imp) + 0.5), -- 435
		math.floor(lerp(92, 48, imp) + 0.5) -- 436
	) -- 436
	self.roomLightA.intensity = math.max(0.04, 2.35 * innerWarm) * (imp > 0.1 and fireFlick or 0.94 + math.sin(self.time * 3.1) * 0.06) -- 438
	self.roomLightA.range = 4.6 -- 439
	self.roomLightA.position = Vec3(doorX - 0.35, 0.82, 0.05) -- 440
	self.roomLightB.color = Color3(144, 182, 226) -- 443
	self.roomLightB.intensity = lerp(0.68, 1.38, m) -- 444
	self.roomLightB.range = 5 -- 445
	self.roomLightB.position = Vec3(ox + 10.65, 1.32, 0.42) -- 446
	if self.gateCloth == nil then -- 449
		self.gateCloth = self:registerAnimated(mountModel(self.container, PATH_GATE_CLOTH)) -- 450
	end -- 450
	self.gateCloth.visible = true -- 452
	self.gateCloth.position = Vec3(ox + 10.4, 0.64, -0.34) -- 453
	self.gateCloth.angles = Vec3(0, 12, 0) -- 454
	if not self.gateClothPlaying then -- 455
		self.gateClothPlaying = true -- 456
		self.gateCloth:play("flutter", true) -- 457
	end -- 457
	self.gateCloth.speed = 0.85 + m * 0.45 -- 459
	if dt > 0 and p.phase == "gate-count" and tick >= 1255 and tick < 1438 then -- 462
		self.gateBreathTimer = self.gateBreathTimer + dt -- 463
		if self.gateBreathTimer >= 0.48 then -- 464
			self.gateBreathTimer = 0 -- 465
			local px = p.player.x / 100 -- 466
			local py = p.player.y / 100 + 0.5 -- 467
			local pz = -p.player.depth / 100 + 0.04 -- 468
			vfx:spawnWisp( -- 469
				px - 0.08, -- 469
				py, -- 469
				pz, -- 469
				-0.06, -- 469
				0.055, -- 469
				0.03, -- 469
				0.72, -- 469
				214, -- 469
				228, -- 469
				242, -- 469
				1.25 -- 469
			) -- 469
		end -- 469
	end -- 469
end -- 377
function Xiaoman3DEntities.prototype.updateOutside(self, p, dt, vfx, cue, onShake) -- 476
	local ox = p.ox / 100 -- 483
	local memW = math.sin(clamp01(cue.outside.clothMemoryT) * math.pi) -- 486
	self.moonLight.color = Color3( -- 487
		math.floor(lerp(126, 174, memW) + 0.5), -- 488
		math.floor(lerp(164, 182, memW) + 0.5), -- 489
		math.floor(lerp(218, 206, memW) + 0.5) -- 490
	) -- 490
	self.moonLight.intensity = lerp(1.56, 1.7, memW) -- 492
	self.moonLight.angles = Vec3(-44, -26, 0) -- 493
	self.fillLight.color = Color3( -- 494
		math.floor(lerp(56, 92, memW) + 0.5), -- 495
		math.floor(lerp(78, 92, memW) + 0.5), -- 496
		math.floor(lerp(116, 102, memW) + 0.5) -- 497
	) -- 497
	self.fillLight.intensity = lerp(0.44, 0.56, memW) -- 499
	local pulse = 0.92 + math.sin(self.time * 2.4) * 0.08 -- 502
	self.roomLightA.color = Color3(255, 196, 108) -- 503
	self.roomLightA.intensity = 2.6 * pulse -- 504
	self.roomLightA.range = 5.2 -- 505
	self.roomLightA.position = Vec3(ox + 11.2, 1.55, -0.75) -- 506
	self.roomLightB.color = Color3( -- 509
		math.floor(lerp(166, 255, memW) + 0.5), -- 510
		math.floor(lerp(192, 192, memW) + 0.5), -- 511
		math.floor(lerp(224, 108, memW) + 0.5) -- 512
	) -- 512
	self.roomLightB.intensity = lerp(1.05, 2.55, memW) -- 514
	self.roomLightB.range = lerp(3.2, 4, memW) -- 515
	self.roomLightB.position = Vec3( -- 516
		p.cartAxle / 100 - 0.25 * memW, -- 516
		lerp(1.65, 1.38, memW), -- 516
		0.72 -- 516
	) -- 516
	if dt > 0 and memW > 0.25 then -- 518
		self.clothWispTimer = self.clothWispTimer + dt -- 519
		if self.clothWispTimer >= 0.14 then -- 520
			self.clothWispTimer = 0 -- 521
			local cx = p.cartAxle / 100 - 0.26 -- 522
			local cy = (p.room.cart.baseY + 26) / 100 -- 523
			vfx:spawnWisp( -- 524
				cx + math.sin(self.time * 7) * 0.08, -- 525
				cy, -- 526
				0.06, -- 527
				0.02, -- 528
				0.16, -- 529
				0.02, -- 530
				0.44, -- 531
				255, -- 532
				206, -- 533
				124, -- 534
				0.85 -- 535
			) -- 535
		end -- 535
	end -- 535
	local c = p.room.cart -- 541
	if c.bodyW > 0 then -- 542
		if self.cart == nil then -- 543
			self.cart = self:registerAnimated(mountModel(self.container, PATH_CART)) -- 544
		end -- 544
		self.cart.visible = true -- 546
		self.cart.position = Vec3(p.cartAxle / 100, c.baseY / 100, -(c.depth or 0) / 100) -- 547
		self.cart.angles = Vec3(0, 0, 0) -- 548
		local rolling = math.abs(p.cartAxle - self.prevCartAxle) > 0.04 -- 550
		self.prevCartAxle = p.cartAxle -- 551
		local nextAnim = rolling and "roll" or "idle" -- 552
		if self.cartAnim ~= nextAnim then -- 553
			self.cartAnim = nextAnim -- 554
			self.cart:play(nextAnim, true) -- 555
		end -- 555
		self.cart.speed = rolling and 1.15 or 0.75 -- 557
	end -- 557
	local latchBounds = p:cartLatchBounds() -- 561
	if self.latch == nil then -- 562
		self.latch = mountModel(self.container, PATH_LATCH) -- 563
	end -- 563
	if latchBounds ~= nil then -- 565
		self.latchLastX = latchBounds.x + latchBounds.width * 0.5 -- 566
		self.latchLastY = latchBounds.y -- 567
		self.latchLastW = latchBounds.width -- 568
		self.latchLiftFrac = 0 -- 569
		self.latch.visible = true -- 570
		self.latch.position = Vec3(self.latchLastX / 100, self.latchLastY / 100, 0.18) -- 571
		self.latch.scale = Vec3( -- 572
			math.max(0.7, self.latchLastW / 48), -- 572
			1, -- 572
			1.35 -- 572
		) -- 572
	elseif self.latchLiftFrac < 1 then -- 573
		local justDocked = self.latchLiftFrac == 0 -- 574
		if justDocked then -- 575
			onShake(0.28) -- 576
			vfx:spawnWoodSplinters(self.latchLastX, self.latchLastY + 34, 0) -- 577
		end -- 577
		if dt > 0 then -- 579
			self.latchLiftFrac = math.min(1, self.latchLiftFrac + dt * 1.65) -- 580
		end -- 580
		local eased = smoothstep(0, 1, self.latchLiftFrac) -- 582
		self.latch.visible = self.latchLiftFrac < 0.98 -- 583
		self.latch.position = Vec3(self.latchLastX / 100, self.latchLastY / 100 + eased * 0.46, 0.18) -- 584
		self.latch.scale = Vec3( -- 585
			math.max(0.7, self.latchLastW / 48), -- 585
			math.max(0.05, 1 - eased * 0.65), -- 585
			1.35 -- 585
		) -- 585
	else -- 585
		self.latch.visible = false -- 587
	end -- 587
	if self.outsideLantern == nil then -- 591
		self.outsideLantern = mountModel(self.container, PATH_LANTERN) -- 592
	end -- 592
	self.outsideLantern.visible = true -- 594
	self.outsideLantern.position = Vec3(ox + 11.2, 1.48, -0.95) -- 595
	self.outsideLantern.angles = Vec3( -- 596
		0, -- 596
		0, -- 596
		math.sin(self.time * 1.9) * 3.5 -- 596
	) -- 596
end -- 476
function Xiaoman3DEntities.prototype.updateVillage(self, p, dt, groundFx, vfx, onShake) -- 601
	local ox = p.ox / 100 -- 608
	self.moonLight.color = Color3(118, 152, 204) -- 611
	self.moonLight.intensity = 1.46 -- 612
	self.moonLight.angles = Vec3(-52, -32, 0) -- 613
	self.fillLight.color = Color3(48, 66, 96) -- 614
	self.fillLight.intensity = 0.36 -- 615
	local culvertPulse = p.passed and 0.85 + 0.15 * math.sin(self.time * 2.2) or 1 -- 618
	self.roomLightA.color = Color3(162, 198, 236) -- 619
	self.roomLightA.intensity = (p.passed and 2.25 or 1.95) * culvertPulse -- 620
	self.roomLightA.range = 4.2 -- 621
	self.roomLightA.position = Vec3(ox + (p.passed and 5.95 or 5.75), 1.32, p.passed and -0.1 or 0.45) -- 622
	self.roomLightB.color = Color3(212, 178, 134) -- 625
	self.roomLightB.intensity = 1.05 -- 626
	self.roomLightB.range = 2.5 -- 627
	self.roomLightB.position = Vec3(ox + 1.12, 0.85, 0.36) -- 628
	if self.shelfBottle == nil then -- 631
		self.shelfBottle = mountModel(self.container, PATH_BOTTLE) -- 632
	end -- 632
	local showShelfBottle = p:bottleOnShelf() -- 634
	self.shelfBottle.visible = showShelfBottle -- 635
	if showShelfBottle and p.room.bottle ~= nil then -- 636
		self.shelfBottle.position = Vec3(p.room.bottle.x / 100, p.room.bottle.y / 100, 0) -- 637
	end -- 637
	if self.airBottle == nil then -- 641
		self.airBottle = mountModel(self.container, PATH_BOTTLE) -- 642
	end -- 642
	if p.bottleFly ~= nil then -- 644
		self.airBottle.visible = true -- 645
		local prog = clamp01(p.bottleFly.t / BOTTLE_FLY_TIME) -- 646
		local z = -(p.bottleFly.startDepth + (p.bottleFly.target.depth - p.bottleFly.startDepth) * prog) / 100 -- 647
		self.airBottle.position = Vec3(p.bottleFly.x / 100, p.bottleFly.y / 100, z) -- 648
		self.airBottle.angles = Vec3(self.time * 240, 0, -self.time * 540) -- 649
	else -- 649
		self.airBottle.visible = false -- 651
	end -- 651
	if p.bottleLandT > self.prevBottleLandT + 0.1 and p.bottleLandX >= 0 then -- 655
		local lx = p.bottleLandX -- 656
		local kind = p.bottleLandSurface -- 657
		vfx:spawnBottleImpact(lx, p.bottleLandY, p.bottleLandDepth, kind) -- 658
		if kind == "iron" then -- 659
			self.basinShakeTimer = 1.15 -- 660
			onShake(0.36) -- 661
		elseif kind == "brick" then -- 662
			onShake(0.18) -- 663
		end -- 663
	end -- 663
	self.prevBottleLandT = p.bottleLandT -- 666
	if self.basin == nil then -- 669
		self.basin = mountModel(self.container, PATH_BASIN) -- 670
	end -- 670
	local basinX = (p.room.basinX ~= nil and p.room.basinX or p.ox + 548) / 100 -- 672
	self.basin.visible = true -- 673
	self.basin.position = Vec3(basinX, ____exports.BASIN_BASE_HEIGHT / 100, -____exports.BASIN_DEPTH / 100) -- 674
	if self.basinShakeTimer > 0 then -- 675
		self.basinShakeTimer = math.max(0, self.basinShakeTimer - dt) -- 676
		local amp = self.basinShakeTimer / 1.15 -- 677
		local wobble = amp * amp -- 678
		self.basin.angles = Vec3( -- 679
			math.sin(self.time * 48) * 14 * wobble, -- 680
			math.sin(self.time * 24) * 6 * wobble, -- 681
			math.cos(self.time * 42) * 16 * wobble -- 682
		) -- 682
	else -- 682
		self.basin.angles = Vec3(0, 0, 0) -- 685
	end -- 685
	if p.room.scavenger ~= nil then -- 689
		if self.scav == nil then -- 690
			self.scav = self:registerAnimated(mountModel(self.container, PATH_SCAV)) -- 691
		end -- 691
		self.scav.visible = true -- 693
		self.scav.position = Vec3(p.scavX / 100, p.room.scavenger.y / 100, -p.scavDepth / 100) -- 694
		local dx = p.scavX - self.prevScavX -- 696
		local dDepth = p.scavDepth - self.prevScavDepth -- 697
		self.prevScavX = p.scavX -- 698
		self.prevScavDepth = p.scavDepth -- 699
		local stepMove = math.sqrt(dx * dx + dDepth * dDepth) -- 700
		local targetYaw = p.scavDir >= 0 and 80 or -80 -- 702
		if p.scavState == "chase" then -- 703
			local vx = p.player.x - p.scavX -- 704
			local vz = -(p.player.depth - p.scavDepth) -- 705
			if vx * vx + vz * vz > 1 then -- 706
				targetYaw = wrapYawDeg(math.atan(vx, vz) * (180 / math.pi)) -- 707
			end -- 707
		elseif p.scavState == "turn" or p.scavState == "walk" then -- 709
			local vx = p.scavTargetX - p.scavX -- 710
			local vz = -(p.scavTargetDepth - p.scavDepth) -- 711
			if vx * vx + vz * vz > 1 then -- 712
				targetYaw = wrapYawDeg(math.atan(vx, vz) * (180 / math.pi)) -- 713
			end -- 713
		elseif stepMove > 0.02 then -- 715
			targetYaw = wrapYawDeg(math.atan(dx, -dDepth) * (180 / math.pi)) -- 716
		end -- 716
		self.scavYaw = wrapYawDeg(self.scavYaw + shortestYawDelta(self.scavYaw, targetYaw) * math.min(1, dt * 10)) -- 718
		self.scav.angles = Vec3(0, self.scavYaw, 0) -- 719
		local nextAnim = "idle" -- 721
		if p.scavState == "chase" then -- 722
			nextAnim = "chase" -- 723
		elseif p.scavState == "turn" then -- 724
			nextAnim = "turn" -- 725
		elseif p.scavState == "walk" or p.scavState == "back" or p.scavState == "patrol" and stepMove > 0.01 then -- 726
			nextAnim = "walk" -- 727
		else -- 727
			nextAnim = "idle" -- 729
		end -- 729
		if self.scavAnim ~= nextAnim then -- 731
			self.scavAnim = nextAnim -- 732
			self.scav:play(nextAnim, true) -- 733
		end -- 733
		local alert = p.scavState == "chase" or p.scavState == "turn" -- 737
		local coneCol = alert and Color(188, 72, 54, 48) or Color(128, 152, 184, 26) -- 738
		local edgeCol = alert and Color(214, 96, 68, 86) or Color(156, 182, 212, 48) -- 739
		local sx = p.scavX -- 740
		local sy = -p.scavDepth -- 741
		local rad = self.scavYaw * (math.pi / 180) -- 742
		local fx = math.sin(rad) -- 743
		local fy = math.cos(rad) -- 744
		local px = -fy -- 745
		local py = fx -- 746
		local coneLen = alert and 115 or 88 -- 747
		local halfSpread = 34 -- 748
		groundFx:drawPolygon( -- 749
			{ -- 749
				Vec2(sx, sy), -- 750
				Vec2(sx + fx * coneLen + px * halfSpread, sy + fy * coneLen + py * halfSpread), -- 751
				Vec2(sx + fx * coneLen - px * halfSpread, sy + fy * coneLen - py * halfSpread) -- 752
			}, -- 752
			coneCol, -- 753
			0.8, -- 753
			edgeCol -- 753
		) -- 753
	end -- 753
	if dt > 0 and p.passed then -- 757
		self.culvertMistTimer = self.culvertMistTimer + dt -- 758
		if self.culvertMistTimer >= 0.36 then -- 759
			self.culvertMistTimer = 0 -- 760
			local mx = ox + 5.75 + self.time * 0.37 % 0.5 -- 761
			vfx:spawnWisp( -- 762
				mx, -- 762
				0.08, -- 762
				-0.45, -- 762
				0.01, -- 762
				0.14, -- 762
				0.06, -- 762
				0.72, -- 762
				148, -- 762
				198, -- 762
				224, -- 762
				1.35 -- 762
			) -- 762
		end -- 762
	end -- 762
end -- 601
function Xiaoman3DEntities.prototype.updateForest(self, p, dt, glow, groundFx, vfx) -- 769
	local ox = p.ox / 100 -- 776
	local creekDawn = smoothstep(p.ox + 1140, p.ox + 1450, p.player.x) -- 779
	self.moonLight.color = Color3( -- 780
		math.floor(lerp(120, 166, creekDawn) + 0.5), -- 781
		math.floor(lerp(164, 178, creekDawn) + 0.5), -- 782
		math.floor(lerp(198, 212, creekDawn) + 0.5) -- 783
	) -- 783
	self.moonLight.intensity = lerp(1.52, 1.74, creekDawn) -- 785
	self.moonLight.angles = Vec3(-46, -24, 0) -- 786
	self.fillLight.color = Color3( -- 787
		math.floor(lerp(52, 82, creekDawn) + 0.5), -- 788
		math.floor(lerp(76, 94, creekDawn) + 0.5), -- 789
		math.floor(lerp(96, 116, creekDawn) + 0.5) -- 790
	) -- 790
	self.fillLight.intensity = lerp(0.46, 0.64, creekDawn) -- 792
	local flick = 0.9 + math.sin(self.time * 3.6) * 0.06 + math.cos(self.time * 6.1) * 0.04 -- 795
	self.roomLightA.color = Color3(255, 198, 112) -- 796
	self.roomLightA.intensity = 3 * flick -- 797
	self.roomLightA.range = 5.8 -- 798
	self.roomLightA.position = Vec3(ox + 12.24, 0.72, -0.62) -- 799
	self.roomLightB.color = Color3(154, 194, 224) -- 802
	self.roomLightB.intensity = 1.35 -- 803
	self.roomLightB.range = 6.2 -- 804
	self.roomLightB.position = Vec3(ox + 7.45, 1.85, 0.65) -- 805
	if self.dog == nil then -- 808
		self.dog = self:registerAnimated(mountModel(self.container, PATH_DOG)) -- 809
	end -- 809
	self.dog.visible = true -- 811
	self.dog.position = Vec3(p.dogX / 100, 0, -p.dogDepth / 100) -- 812
	local ddx = p.dogX - self.prevDogX -- 814
	local ddDepth = p.dogDepth - self.prevDogDepth -- 815
	self.prevDogX = p.dogX -- 816
	self.prevDogDepth = p.dogDepth -- 817
	local dogMove = math.sqrt(ddx * ddx + ddDepth * ddDepth) -- 818
	local targetDogYaw = self.dogYaw >= 0 and 84 or -84 -- 820
	if p.dogState == "chase" or p.dogState == "ear" then -- 821
		local vx = p.player.x - p.dogX -- 822
		local vz = -(p.player.depth - p.dogDepth) -- 823
		if vx * vx + vz * vz > 1 then -- 824
			targetDogYaw = wrapYawDeg(math.atan(vx, vz) * (180 / math.pi)) -- 825
		end -- 825
	elseif dogMove > 0.02 then -- 827
		targetDogYaw = wrapYawDeg(math.atan(ddx, -ddDepth) * (180 / math.pi)) -- 828
	end -- 828
	self.dogYaw = wrapYawDeg(self.dogYaw + shortestYawDelta(self.dogYaw, targetDogYaw) * math.min(1, dt * 12)) -- 830
	self.dog.angles = Vec3(0, self.dogYaw, 0) -- 831
	local nextDogAnim = "walk" -- 833
	if p.dogState == "ear" then -- 834
		nextDogAnim = "ear" -- 835
	elseif p.dogState == "chase" then -- 836
		nextDogAnim = "chase" -- 837
	elseif p.dogState == "sniff" then -- 838
		nextDogAnim = "sniff" -- 839
	elseif dogMove > 0.01 then -- 840
		nextDogAnim = "walk" -- 841
	else -- 841
		nextDogAnim = "idle" -- 843
	end -- 843
	if self.dogAnim ~= nextDogAnim then -- 845
		self.dogAnim = nextDogAnim -- 846
		self.dog:play(nextDogAnim, true) -- 847
	end -- 847
	if #self.grasses == 0 then -- 851
		local gIdx = 0 -- 852
		do -- 852
			gIdx = 0 -- 853
			while gIdx < #FOREST_GRASS_CLUMPS do -- 853
				local ____self_grasses_5 = self.grasses -- 854
				____self_grasses_5[#____self_grasses_5 + 1] = mountModel(self.container, PATH_GRASS) -- 854
				gIdx = gIdx + 1 -- 853
			end -- 853
		end -- 853
	end -- 853
	local gi = 0 -- 857
	do -- 857
		gi = 0 -- 858
		while gi < #FOREST_GRASS_CLUMPS do -- 858
			local c = FOREST_GRASS_CLUMPS[gi + 1] -- 859
			local sway = math.sin(self.time * 1.8 + gi * 1.1) * 2.2 -- 860
			local clump = self.grasses[gi + 1] -- 861
			clump.visible = true -- 862
			clump.position = Vec3(ox + c.x / 100, 0, c.z) -- 863
			clump.angles = Vec3(0, c.yaw, sway) -- 864
			clump.scale = Vec3(c.scaleX, c.scaleY, 1) -- 865
			gi = gi + 1 -- 858
		end -- 858
	end -- 858
	if #self.twigs == 0 then -- 869
		local ti = 0 -- 870
		do -- 870
			ti = 0 -- 871
			while ti < #TWIG_OFFSETS do -- 871
				local ____self_twigs_6 = self.twigs -- 872
				____self_twigs_6[#____self_twigs_6 + 1] = mountModel(self.container, PATH_TWIG) -- 872
				ti = ti + 1 -- 871
			end -- 871
		end -- 871
	end -- 871
	local curTwig = -1 -- 875
	local ti = 0 -- 876
	do -- 876
		ti = 0 -- 877
		while ti < #TWIG_OFFSETS do -- 877
			local tx = p.ox + TWIG_OFFSETS[ti + 1] -- 878
			local m = self.twigs[ti + 1] -- 879
			m.visible = true -- 880
			m.position = Vec3(tx / 100, 0.005, 0.06) -- 881
			m.angles = Vec3(0, ti * 35, 0) -- 882
			if not p.player.crouch and p.player.y <= 8 and math.abs(p.player.x - tx) <= 18 and math.abs(p.player.depth + 6) <= 24 and (math.abs(p.player.vx) > 10 or math.abs(p.player.depthSpeed) > 10) then -- 883
				curTwig = ti -- 886
			end -- 886
			ti = ti + 1 -- 877
		end -- 877
	end -- 877
	if curTwig >= 0 and curTwig ~= self.lastSnappedTwig then -- 889
		local tx = p.ox + TWIG_OFFSETS[curTwig + 1] -- 890
		vfx:spawnWoodSplinters(tx, 4, p.player.depth) -- 891
	end -- 891
	self.lastSnappedTwig = curTwig -- 893
	if self.creekLantern == nil then -- 896
		self.creekLantern = mountModel(self.container, PATH_LANTERN) -- 897
	end -- 897
	self.creekLantern.visible = true -- 899
	self.creekLantern.position = Vec3(ox + 12.24, 0.48, -0.74) -- 900
	self.creekLantern.angles = Vec3( -- 901
		0, -- 901
		0, -- 901
		math.sin(self.time * 1.6) * 2.8 -- 901
	) -- 901
	local lampX = p.ox + 1224 -- 903
	local ri = 0 -- 904
	do -- 904
		ri = 0 -- 905
		while ri < 4 do -- 905
			local phase = self.time * 2.1 + ri * 1.3 -- 906
			local sx = math.sin(phase) * (4 + ri * 2.5) -- 907
			local w = 22 - ri * 3.5 -- 908
			local a = math.floor(135 - ri * 26 + 0.5) -- 909
			groundFx:drawEllipse( -- 910
				Vec2(lampX + sx, -26 + ri * 14), -- 910
				w, -- 910
				2.2, -- 910
				Color(246, 214, 146, a) -- 910
			) -- 910
			ri = ri + 1 -- 905
		end -- 905
	end -- 905
	glow:drawEllipse( -- 912
		Vec2( -- 912
			lampX + math.sin(self.time * 1.7) * 3, -- 912
			2 -- 912
		), -- 912
		20, -- 912
		2.6, -- 912
		Color(242, 214, 148, 128) -- 912
	) -- 912
	if self.boughL == nil then -- 915
		self.boughL = mountModel(self.container, PATH_BOUGH) -- 916
		self.boughR = mountModel(self.container, PATH_BOUGH) -- 917
	end -- 917
	local targetReveal = smoothstep(p.ox + 1310, p.ox + 1435, p.player.x) -- 919
	self.creekReveal = self.creekReveal + (targetReveal - self.creekReveal) * math.min(1, dt * 4.5) -- 920
	local swayB = math.sin(self.time * 1.4) * 1.8 -- 921
	self.boughL.visible = true -- 922
	self.boughL.position = Vec3(ox + 12.7, 1.62 + self.creekReveal * 0.14, -1.32) -- 923
	self.boughL.angles = Vec3(0, 8 + self.creekReveal * 58, -4 + self.creekReveal * 26 + swayB) -- 924
	self.boughL.scale = Vec3(1.18, 1, 1) -- 925
	if self.boughR ~= nil then -- 927
		self.boughR.visible = true -- 928
		self.boughR.position = Vec3(ox + 15.7, 1.58 + self.creekReveal * 0.14, -1.32) -- 929
		self.boughR.angles = Vec3(0, 172 - self.creekReveal * 58, 4 - self.creekReveal * 26 - swayB) -- 930
		self.boughR.scale = Vec3(1.18, 1, 1) -- 931
	end -- 931
end -- 769
function Xiaoman3DEntities.prototype.getDebugState(self) -- 935
	return { -- 936
		room = self.lastRoom, -- 937
		doorOpenFrac = self.lastTowerState.doorOpenFrac, -- 938
		basinShakeTimer = self.basinShakeTimer, -- 939
		creekReveal = self.creekReveal, -- 940
		scavAnim = self.scavAnim, -- 941
		dogAnim = self.dogAnim, -- 942
		guardAnim = self.lastTowerState.guardAnim, -- 943
		cartAnim = self.cartAnim, -- 944
		activeRings = self.vfxRef ~= nil and self.vfxRef:getActiveRingCount() or 0, -- 945
		latchLiftFrac = self.latchLiftFrac, -- 946
		gateDoorCloseFrac = self.gateDoorCloseFrac, -- 947
		tower = self.lastTowerState -- 948
	} -- 948
end -- 935
return ____exports -- 935
