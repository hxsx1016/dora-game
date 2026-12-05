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
local ____rooms = require("Script.watch.rooms") -- 18
local FOREST_BUSH_ZONES = ____rooms.FOREST_BUSH_ZONES -- 18
local ____xiaoman3d_tower = require("Script.watch.fe.scenes.xiaoman3d_tower") -- 21
local Xiaoman3DTowerController = ____xiaoman3d_tower.Xiaoman3DTowerController -- 21
local PATH_SKY = "assets/xiaoman3d/sky_backdrop.glb" -- 23
local PATH_DISTANT_TOWER = "assets/xiaoman3d/distant_tower.glb" -- 24
local PATH_SCAV = "assets/xiaoman3d/scavenger.glb" -- 25
local PATH_DOG = "assets/xiaoman3d/dog.glb" -- 26
local PATH_CART = "assets/xiaoman3d/cart.glb" -- 27
local PATH_BOTTLE = "assets/xiaoman3d/bottle.glb" -- 28
local PATH_BASIN = "assets/xiaoman3d/basin.glb" -- 29
local PATH_LANTERN = "assets/xiaoman3d/lantern.glb" -- 30
local PATH_LATCH = "assets/xiaoman3d/latch.glb" -- 31
local PATH_GRASS = "assets/xiaoman3d/grass.glb" -- 32
local PATH_TWIG = "assets/xiaoman3d/twig.glb" -- 33
local PATH_BOUGH = "assets/xiaoman3d/bough.glb" -- 34
local PATH_GATE_DOOR = "assets/xiaoman3d/gate_door.glb" -- 35
local PATH_GATE_CLOTH = "assets/xiaoman3d/gate_cloth.glb" -- 36
____exports.BASIN_DEPTH = 18 -- 38
____exports.BASIN_BASE_HEIGHT = 9.5 -- 39
local TWIG_OFFSETS = {235, 455, 865, 1115} -- 41
--- 根据 FOREST_BUSH_ZONES 单一真源生成分层立体隐蔽高草丛（后排 0.52–0.56m 高密包覆、前缘 0.26–0.30m 压低不挡头肩）+ 少量路边矮装饰草。
local function buildForestGrassClumps() -- 54
	local out = {} -- 55
	local zi = 0 -- 56
	do -- 56
		zi = 0 -- 57
		while zi < #FOREST_BUSH_ZONES do -- 57
			local z = FOREST_BUSH_ZONES[zi + 1] -- 58
			local w = z.x1 - z.x0 -- 59
			local cx = (z.x0 + z.x1) * 0.5 -- 60
			local zBack = -(z.depth.max / 100) + 0.16 -- 61
			local zMid = -0.15 -- 62
			local zFront = -(z.depth.min / 100) - 0.1 -- 63
			local wide = w >= 75 -- 64
			local dx = wide and w * 0.25 or w * 0.22 -- 65
			local sxBack = wide and 0.94 or 0.78 -- 66
			local sxCore = wide and 1.02 or 0.82 -- 67
			local sxFront = wide and 0.84 or 0.8 -- 68
			out[#out + 1] = { -- 71
				x = cx - dx, -- 71
				z = zBack, -- 71
				yaw = 14 + zi * 19, -- 71
				scaleX = sxBack, -- 71
				scaleY = 1.16, -- 71
				zoneIdx = zi -- 71
			} -- 71
			out[#out + 1] = { -- 72
				x = cx + dx, -- 72
				z = zBack + 0.03, -- 72
				yaw = 162 - zi * 17, -- 72
				scaleX = sxBack, -- 72
				scaleY = 1.12, -- 72
				zoneIdx = zi -- 72
			} -- 72
			out[#out + 1] = { -- 74
				x = cx, -- 74
				z = zMid, -- 74
				yaw = -12 + zi * 23, -- 74
				scaleX = sxCore, -- 74
				scaleY = 0.96, -- 74
				zoneIdx = zi -- 74
			} -- 74
			if wide then -- 76
				out[#out + 1] = { -- 77
					x = cx - dx * 0.92, -- 77
					z = zFront, -- 77
					yaw = -20 + zi * 15, -- 77
					scaleX = sxFront, -- 77
					scaleY = 0.58, -- 77
					zoneIdx = zi -- 77
				} -- 77
				out[#out + 1] = { -- 78
					x = cx + dx * 0.92, -- 78
					z = zFront + 0.02, -- 78
					yaw = 24 - zi * 13, -- 78
					scaleX = sxFront, -- 78
					scaleY = 0.56, -- 78
					zoneIdx = zi -- 78
				} -- 78
			else -- 78
				out[#out + 1] = { -- 80
					x = cx, -- 80
					z = zFront, -- 80
					yaw = 18, -- 80
					scaleX = sxFront, -- 80
					scaleY = 0.6, -- 80
					zoneIdx = zi -- 80
				} -- 80
			end -- 80
			zi = zi + 1 -- 57
		end -- 57
	end -- 57
	out[#out + 1] = { -- 84
		x = 170, -- 84
		z = 0.64, -- 84
		yaw = 18, -- 84
		scaleX = 0.74, -- 84
		scaleY = 0.44, -- 84
		zoneIdx = -1 -- 84
	} -- 84
	out[#out + 1] = { -- 85
		x = 258, -- 85
		z = -0.68, -- 85
		yaw = 12, -- 85
		scaleX = 0.82, -- 85
		scaleY = 0.5, -- 85
		zoneIdx = -1 -- 85
	} -- 85
	out[#out + 1] = { -- 86
		x = 672, -- 86
		z = -0.66, -- 86
		yaw = 155, -- 86
		scaleX = 0.8, -- 86
		scaleY = 0.48, -- 86
		zoneIdx = -1 -- 86
	} -- 86
	out[#out + 1] = { -- 87
		x = 1295, -- 87
		z = 0.58, -- 87
		yaw = -22, -- 87
		scaleX = 0.76, -- 87
		scaleY = 0.44, -- 87
		zoneIdx = -1 -- 87
	} -- 87
	out[#out + 1] = { -- 88
		x = 1492, -- 88
		z = -0.74, -- 88
		yaw = 140, -- 88
		scaleX = 0.84, -- 88
		scaleY = 0.5, -- 88
		zoneIdx = -1 -- 88
	} -- 88
	return out -- 89
end -- 54
local FOREST_GRASS_CLUMPS = buildForestGrassClumps() -- 92
local function mountModel(parent, path) -- 109
	local m = Model3D(path) -- 110
	if m.parent ~= nil then -- 111
		m:removeFromParent(false) -- 112
	end -- 112
	parent:addChild(m) -- 114
	m.visible = false -- 115
	return m -- 116
end -- 109
local function clamp01(v) -- 119
	if v <= 0 then -- 120
		return 0 -- 120
	end -- 120
	if v >= 1 then -- 121
		return 1 -- 121
	end -- 121
	return v -- 122
end -- 119
local function smoothstep(e0, e1, x) -- 125
	local t = clamp01((x - e0) / math.max(0.0001, e1 - e0)) -- 126
	return t * t * (3 - 2 * t) -- 127
end -- 125
local function wrapYawDeg(deg) -- 130
	local a = deg % 360 -- 131
	if a > 180 then -- 132
		a = a - 360 -- 133
	elseif a < -180 then -- 134
		a = a + 360 -- 135
	end -- 135
	return a -- 137
end -- 130
local function shortestYawDelta(fromDeg, toDeg) -- 140
	return wrapYawDeg(toDeg - fromDeg) -- 141
end -- 140
local function lerp(a, b, t) -- 144
	return a + (b - a) * t -- 145
end -- 144
____exports.Xiaoman3DEntities = __TS__Class() -- 148
local Xiaoman3DEntities = ____exports.Xiaoman3DEntities -- 148
Xiaoman3DEntities.name = "Xiaoman3DEntities" -- 148
function Xiaoman3DEntities.prototype.____constructor(self, root) -- 229
	self.container = Node3D() -- 149
	self.moonLight = DirectionalLight3D() -- 152
	self.fillLight = DirectionalLight3D() -- 153
	self.roomLightA = PointLight3D() -- 154
	self.roomLightB = PointLight3D() -- 155
	self.gateClothPlaying = false -- 164
	self.gateDoorCloseFrac = 0 -- 165
	self.gateBreathTimer = 0 -- 166
	self.prevBehindGateImpulse = 0 -- 167
	self.cartAnim = "" -- 173
	self.prevCartAxle = 0 -- 174
	self.latchLiftFrac = 0 -- 175
	self.latchLastX = 320 -- 176
	self.latchLastY = 0 -- 177
	self.latchLastW = 48 -- 178
	self.clothWispTimer = 0 -- 179
	self.scavAnim = "" -- 186
	self.scavYaw = -80 -- 187
	self.prevScavX = 0 -- 188
	self.prevScavDepth = 0 -- 189
	self.basinShakeTimer = 0 -- 190
	self.prevBottleLandT = 0 -- 191
	self.culvertMistTimer = 0 -- 192
	self.dogAnim = "" -- 196
	self.dogYaw = -84 -- 197
	self.prevDogX = 0 -- 198
	self.prevDogDepth = 0 -- 199
	self.grasses = {} -- 201
	self.twigs = {} -- 202
	self.creekReveal = 0 -- 205
	self.lastSnappedTwig = -1 -- 206
	self.prevBushZone = -1 -- 207
	self.bushLeafTimer = 0 -- 208
	self.lastTowerState = { -- 212
		doorOpenFrac = 0, -- 213
		guardAnim = "", -- 214
		doorAnim = "", -- 215
		paperVisible = false, -- 216
		brushVisible = false, -- 217
		bowlVisible = false, -- 218
		lampAtWindow = false, -- 219
		row1CharsShown = 0 -- 220
	} -- 220
	self.lastRoom = "" -- 224
	self.time = 0 -- 225
	self.animatedModels = {} -- 226
	root:addChild(self.container) -- 230
	self.towerCtrl = __TS__New(Xiaoman3DTowerController, self.container) -- 231
	self.moonLight.color = Color3(135, 168, 214) -- 234
	self.moonLight.intensity = 1.35 -- 235
	self.moonLight.angles = Vec3(-44, -28, 0) -- 236
	self.moonLight.castShadow = true -- 237
	self.moonLight.shadowBias = 0.0018 -- 238
	self.moonLight.shadowNormalBias = 0.028 -- 239
	self.moonLight.shadowSoftness = 1.6 -- 240
	self.container:addChild(self.moonLight) -- 241
	self.fillLight.color = Color3(62, 82, 112) -- 244
	self.fillLight.intensity = 0.42 -- 245
	self.fillLight.angles = Vec3(28, 146, 0) -- 246
	self.fillLight.castShadow = false -- 247
	self.container:addChild(self.fillLight) -- 248
	self.roomLightA.color = Color3(255, 198, 112) -- 251
	self.roomLightA.intensity = 0 -- 252
	self.roomLightA.range = 4 -- 253
	self.container:addChild(self.roomLightA) -- 254
	self.roomLightB.color = Color3(156, 186, 224) -- 256
	self.roomLightB.intensity = 0 -- 257
	self.roomLightB.range = 3 -- 258
	self.container:addChild(self.roomLightB) -- 259
end -- 229
function Xiaoman3DEntities.prototype.registerAnimated(self, m) -- 262
	local ____self_animatedModels_0 = self.animatedModels -- 263
	____self_animatedModels_0[#____self_animatedModels_0 + 1] = m -- 263
	return m -- 264
end -- 262
function Xiaoman3DEntities.prototype.hideAllEntities(self) -- 267
	if self.distantTower ~= nil then -- 268
		self.distantTower.visible = false -- 268
	end -- 268
	if self.gateDoor ~= nil then -- 269
		self.gateDoor.visible = false -- 269
	end -- 269
	if self.gateCloth ~= nil then -- 270
		self.gateCloth.visible = false -- 270
	end -- 270
	if self.cart ~= nil then -- 272
		self.cart.visible = false -- 272
	end -- 272
	if self.latch ~= nil then -- 273
		self.latch.visible = false -- 273
	end -- 273
	if self.outsideLantern ~= nil then -- 274
		self.outsideLantern.visible = false -- 274
	end -- 274
	if self.scav ~= nil then -- 276
		self.scav.visible = false -- 276
	end -- 276
	if self.shelfBottle ~= nil then -- 277
		self.shelfBottle.visible = false -- 277
	end -- 277
	if self.airBottle ~= nil then -- 278
		self.airBottle.visible = false -- 278
	end -- 278
	if self.basin ~= nil then -- 279
		self.basin.visible = false -- 279
	end -- 279
	if self.dog ~= nil then -- 281
		self.dog.visible = false -- 281
	end -- 281
	if self.creekLantern ~= nil then -- 282
		self.creekLantern.visible = false -- 282
	end -- 282
	local i = 0 -- 283
	do -- 283
		i = 0 -- 284
		while i < #self.grasses do -- 284
			self.grasses[i + 1].visible = false -- 284
			i = i + 1 -- 284
		end -- 284
	end -- 284
	do -- 284
		i = 0 -- 285
		while i < #self.twigs do -- 285
			self.twigs[i + 1].visible = false -- 285
			i = i + 1 -- 285
		end -- 285
	end -- 285
	if self.boughL ~= nil then -- 286
		self.boughL.visible = false -- 286
	end -- 286
	if self.boughR ~= nil then -- 287
		self.boughR.visible = false -- 287
	end -- 287
	self.towerCtrl:hide() -- 289
end -- 267
function Xiaoman3DEntities.prototype.hide(self) -- 292
	self:setPaused(true) -- 293
end -- 292
function Xiaoman3DEntities.prototype.setPaused(self, paused) -- 296
	local i = 0 -- 297
	do -- 297
		i = 0 -- 298
		while i < #self.animatedModels do -- 298
			local m = self.animatedModels[i + 1] -- 299
			if paused then -- 300
				if not m.paused then -- 301
					m:pause() -- 301
				end -- 301
			elseif m.paused then -- 302
				m:resume() -- 303
			end -- 303
			i = i + 1 -- 298
		end -- 298
	end -- 298
	self.towerCtrl:setPaused(paused) -- 306
end -- 296
function Xiaoman3DEntities.prototype.getLatchLiftFrac(self) -- 309
	return self.latchLiftFrac -- 310
end -- 309
function Xiaoman3DEntities.prototype.getTowerDoorOpenFrac(self) -- 313
	return self.lastTowerState.doorOpenFrac -- 314
end -- 313
function Xiaoman3DEntities.prototype.update(self, p, dt, camEyeX, camEyeZ, glow, groundFx, vfx, cue, onShake) -- 317
	self.vfxRef = vfx -- 328
	local paused = p.paused or dt <= 0 -- 329
	local safeDt = paused and 0 or math.min(0.05, dt) -- 330
	self:setPaused(paused) -- 331
	if not paused then -- 332
		self.time = self.time + safeDt -- 333
	end -- 333
	if self.lastRoom ~= p.room.key then -- 336
		self.lastRoom = p.room.key -- 337
		self:hideAllEntities() -- 338
		vfx:clear() -- 339
		self.basinShakeTimer = 0 -- 340
		self.prevBottleLandT = 0 -- 341
		self.prevCartAxle = p.cartAxle -- 342
		self.prevScavX = p.scavX -- 343
		self.prevScavDepth = p.scavDepth -- 344
		self.prevDogX = p.dogX -- 345
		self.prevDogDepth = p.dogDepth -- 346
		self.creekReveal = 0 -- 347
		self.lastSnappedTwig = -1 -- 348
		self.latchLiftFrac = p:cartLatchBounds() == nil and 1 or 0 -- 349
		self.gateDoorCloseFrac = p.countTick >= 360 and 1 or 0 -- 350
		self.gateBreathTimer = 0 -- 351
		self.prevBehindGateImpulse = 0 -- 352
		self.clothWispTimer = 0 -- 353
		self.culvertMistTimer = 0 -- 354
		if p.room.key == "tower" then -- 355
			self.towerCtrl:resetRoom(p) -- 356
		end -- 356
	end -- 356
	if self.sky == nil then -- 361
		self.sky = mountModel(self.container, PATH_SKY) -- 362
	end -- 362
	self.sky.visible = true -- 364
	self.sky.position = Vec3( -- 365
		camEyeX, -- 365
		-0.35, -- 365
		math.min(0, camEyeZ * 0.15) -- 365
	) -- 365
	self.sky.scale = Vec3(1, 1, 1) -- 366
	if self.distantTower == nil then -- 369
		self.distantTower = mountModel(self.container, PATH_DISTANT_TOWER) -- 370
	end -- 370
	if p.room.key == "tower" then -- 372
		self.distantTower.visible = false -- 373
	elseif p.room.key == "forest" then -- 374
		self.distantTower.visible = true -- 375
		self.distantTower.position = Vec3(p.ox / 100 + 16.15, -0.15, -12.2) -- 376
		self.distantTower.angles = Vec3(0, -14, 0) -- 377
		self.distantTower.scale = Vec3(1.12, 1.12, 1.12) -- 378
	else -- 378
		self.distantTower.visible = true -- 380
		self.distantTower.position = Vec3( -- 381
			camEyeX + 5.85, -- 381
			0.55, -- 381
			math.min(0, camEyeZ * 0.15) - 13.4 -- 381
		) -- 381
		self.distantTower.angles = Vec3(0, -22, 0) -- 382
		self.distantTower.scale = Vec3(1, 1, 1) -- 383
	end -- 383
	if p.room.key == "gate" or p.room.key == "city_night" then -- 386
		self:updateGate( -- 387
			p, -- 387
			safeDt, -- 387
			vfx, -- 387
			cue, -- 387
			onShake -- 387
		) -- 387
	elseif p.room.key == "outside" then -- 388
		self:updateOutside( -- 389
			p, -- 389
			safeDt, -- 389
			vfx, -- 389
			cue, -- 389
			onShake -- 389
		) -- 389
	elseif p.room.key == "village" then -- 390
		self:updateVillage( -- 391
			p, -- 391
			safeDt, -- 391
			groundFx, -- 391
			vfx, -- 391
			onShake -- 391
		) -- 391
	elseif p.room.key == "forest" then -- 392
		self:updateForest( -- 393
			p, -- 393
			safeDt, -- 393
			glow, -- 393
			groundFx, -- 393
			vfx -- 393
		) -- 393
	elseif p.room.key == "tower" then -- 394
		self.lastTowerState = self.towerCtrl:update( -- 395
			p, -- 396
			safeDt, -- 397
			cue.tower.seqElapsed, -- 398
			self.moonLight, -- 399
			self.fillLight, -- 400
			self.roomLightA, -- 401
			self.roomLightB, -- 402
			vfx, -- 403
			onShake -- 404
		) -- 404
	end -- 404
end -- 317
function Xiaoman3DEntities.prototype.updateGate(self, p, dt, vfx, cue, onShake) -- 411
	local ox = p.ox / 100 -- 418
	local ____opt_3 = p.room.story -- 419
	local ____opt_1 = ____opt_3 and ____opt_3.gate -- 419
	local doorX = (____opt_1 and ____opt_1.doorX or p.ox + 860) / 100 -- 419
	local m = clamp01(cue.gate.effectiveMorph) -- 420
	local tick = cue.gate.countTick -- 421
	local imp = clamp01(cue.gate.behindGateImpulse or 0) -- 422
	local silent = cue.gate.behindGateSilent == true -- 423
	if dt > 0 and imp > self.prevBehindGateImpulse + 0.15 then -- 426
		onShake(math.min(0.32, 0.1 + imp * 0.22)) -- 427
		vfx:spawnWoodSplinters(doorX * 100 + 8, 92, 0) -- 428
	end -- 428
	self.prevBehindGateImpulse = imp -- 430
	local coldShift = silent and math.min(1, m + 0.18) or m -- 433
	self.moonLight.color = Color3( -- 434
		math.floor(lerp(158, 108, coldShift) + 0.5), -- 435
		math.floor(lerp(170, 148, coldShift) + 0.5), -- 436
		math.floor(lerp(194, 212, coldShift) + 0.5) -- 437
	) -- 437
	self.moonLight.intensity = lerp(1.36, 1.56, m) -- 439
	self.moonLight.angles = Vec3( -- 440
		-42, -- 440
		lerp(-18, -32, m), -- 440
		0 -- 440
	) -- 440
	self.fillLight.color = Color3(54, 76, 110) -- 442
	self.fillLight.intensity = lerp(0.54, 0.38, coldShift) -- 443
	if self.gateDoor == nil then -- 446
		self.gateDoor = mountModel(self.container, PATH_GATE_DOOR) -- 447
	end -- 447
	local targetClose = p.phase == "gate-count" and smoothstep(0, 340, tick) or 1 -- 449
	self.gateDoorCloseFrac = targetClose -- 452
	self.gateDoor.visible = true -- 453
	local rattle = imp > 0.05 and math.sin(self.time * 58) * 0.012 * imp or 0 -- 454
	self.gateDoor.position = Vec3(doorX + 0.04 + rattle, 0, -0.5) -- 455
	self.gateDoor.angles = Vec3(0, -(1 - self.gateDoorCloseFrac) * 54 + rattle * 45, 0) -- 457
	local fireFlick = 0.84 + math.sin(self.time * 13.5) * 0.16 -- 460
	local innerWarm = 1 - self.gateDoorCloseFrac * 0.86 + imp * 0.95 -- 461
	if silent and p.phase ~= "gate-wait" then -- 462
		innerWarm = math.max(0.02, imp * 0.55) -- 463
	elseif p.phase == "gate-wait" then -- 464
		innerWarm = innerWarm + 0.28 -- 465
	end -- 465
	self.roomLightA.color = Color3( -- 467
		math.floor(lerp(248, 224, imp) + 0.5), -- 468
		math.floor(lerp(176, 98, imp) + 0.5), -- 469
		math.floor(lerp(92, 48, imp) + 0.5) -- 470
	) -- 470
	self.roomLightA.intensity = math.max(0.04, 2.35 * innerWarm) * (imp > 0.1 and fireFlick or 0.94 + math.sin(self.time * 3.1) * 0.06) -- 472
	self.roomLightA.range = 4.6 -- 473
	self.roomLightA.position = Vec3(doorX - 0.35, 0.82, 0.05) -- 474
	self.roomLightB.color = Color3(144, 182, 226) -- 477
	self.roomLightB.intensity = lerp(0.68, 1.38, m) -- 478
	self.roomLightB.range = 5 -- 479
	self.roomLightB.position = Vec3(ox + 10.65, 1.32, 0.42) -- 480
	if self.gateCloth == nil then -- 483
		self.gateCloth = self:registerAnimated(mountModel(self.container, PATH_GATE_CLOTH)) -- 484
	end -- 484
	self.gateCloth.visible = true -- 486
	self.gateCloth.position = Vec3(ox + 10.4, 0.64, -0.34) -- 487
	self.gateCloth.angles = Vec3(0, 12, 0) -- 488
	if not self.gateClothPlaying then -- 489
		self.gateClothPlaying = true -- 490
		self.gateCloth:play("flutter", true) -- 491
	end -- 491
	self.gateCloth.speed = 0.85 + m * 0.45 -- 493
	if dt > 0 and p.phase == "gate-count" and tick >= 1255 and tick < 1438 then -- 496
		self.gateBreathTimer = self.gateBreathTimer + dt -- 497
		if self.gateBreathTimer >= 0.48 then -- 498
			self.gateBreathTimer = 0 -- 499
			local px = p.player.x / 100 -- 500
			local py = p.player.y / 100 + 0.5 -- 501
			local pz = -p.player.depth / 100 + 0.04 -- 502
			vfx:spawnWisp( -- 503
				px - 0.08, -- 503
				py, -- 503
				pz, -- 503
				-0.06, -- 503
				0.055, -- 503
				0.03, -- 503
				0.72, -- 503
				214, -- 503
				228, -- 503
				242, -- 503
				1.25 -- 503
			) -- 503
		end -- 503
	end -- 503
end -- 411
function Xiaoman3DEntities.prototype.updateOutside(self, p, dt, vfx, cue, onShake) -- 510
	local ox = p.ox / 100 -- 517
	local memW = math.sin(clamp01(cue.outside.clothMemoryT) * math.pi) -- 520
	self.moonLight.color = Color3( -- 521
		math.floor(lerp(126, 174, memW) + 0.5), -- 522
		math.floor(lerp(164, 182, memW) + 0.5), -- 523
		math.floor(lerp(218, 206, memW) + 0.5) -- 524
	) -- 524
	self.moonLight.intensity = lerp(1.56, 1.7, memW) -- 526
	self.moonLight.angles = Vec3(-44, -26, 0) -- 527
	self.fillLight.color = Color3( -- 528
		math.floor(lerp(56, 92, memW) + 0.5), -- 529
		math.floor(lerp(78, 92, memW) + 0.5), -- 530
		math.floor(lerp(116, 102, memW) + 0.5) -- 531
	) -- 531
	self.fillLight.intensity = lerp(0.44, 0.56, memW) -- 533
	local pulse = 0.92 + math.sin(self.time * 2.4) * 0.08 -- 536
	self.roomLightA.color = Color3(255, 196, 108) -- 537
	self.roomLightA.intensity = 2.6 * pulse -- 538
	self.roomLightA.range = 5.2 -- 539
	self.roomLightA.position = Vec3(ox + 11.2, 1.55, -0.75) -- 540
	self.roomLightB.color = Color3( -- 543
		math.floor(lerp(166, 255, memW) + 0.5), -- 544
		math.floor(lerp(192, 192, memW) + 0.5), -- 545
		math.floor(lerp(224, 108, memW) + 0.5) -- 546
	) -- 546
	self.roomLightB.intensity = lerp(1.05, 2.55, memW) -- 548
	self.roomLightB.range = lerp(3.2, 4, memW) -- 549
	self.roomLightB.position = Vec3( -- 550
		p.cartAxle / 100 - 0.25 * memW, -- 550
		lerp(1.65, 1.38, memW), -- 550
		0.72 -- 550
	) -- 550
	if dt > 0 and memW > 0.25 then -- 552
		self.clothWispTimer = self.clothWispTimer + dt -- 553
		if self.clothWispTimer >= 0.14 then -- 554
			self.clothWispTimer = 0 -- 555
			local cx = p.cartAxle / 100 - 0.26 -- 556
			local cy = (p.room.cart.baseY + 26) / 100 -- 557
			vfx:spawnWisp( -- 558
				cx + math.sin(self.time * 7) * 0.08, -- 559
				cy, -- 560
				0.06, -- 561
				0.02, -- 562
				0.16, -- 563
				0.02, -- 564
				0.44, -- 565
				255, -- 566
				206, -- 567
				124, -- 568
				0.85 -- 569
			) -- 569
		end -- 569
	end -- 569
	local c = p.room.cart -- 575
	if c.bodyW > 0 then -- 576
		if self.cart == nil then -- 577
			self.cart = self:registerAnimated(mountModel(self.container, PATH_CART)) -- 578
		end -- 578
		self.cart.visible = true -- 580
		self.cart.position = Vec3(p.cartAxle / 100, c.baseY / 100, -(c.depth or 0) / 100) -- 581
		self.cart.angles = Vec3(0, 0, 0) -- 582
		local rolling = math.abs(p.cartAxle - self.prevCartAxle) > 0.04 -- 584
		self.prevCartAxle = p.cartAxle -- 585
		local nextAnim = rolling and "roll" or "idle" -- 586
		if self.cartAnim ~= nextAnim then -- 587
			self.cartAnim = nextAnim -- 588
			self.cart:play(nextAnim, true) -- 589
		end -- 589
		self.cart.speed = rolling and 1.15 or 0.75 -- 591
	end -- 591
	local latchBounds = p:cartLatchBounds() -- 595
	if self.latch == nil then -- 596
		self.latch = mountModel(self.container, PATH_LATCH) -- 597
	end -- 597
	if latchBounds ~= nil then -- 599
		self.latchLastX = latchBounds.x + latchBounds.width * 0.5 -- 600
		self.latchLastY = latchBounds.y -- 601
		self.latchLastW = latchBounds.width -- 602
		self.latchLiftFrac = 0 -- 603
		self.latch.visible = true -- 604
		self.latch.position = Vec3(self.latchLastX / 100, self.latchLastY / 100, 0.18) -- 605
		self.latch.scale = Vec3( -- 606
			math.max(0.7, self.latchLastW / 48), -- 606
			1, -- 606
			1.35 -- 606
		) -- 606
	elseif self.latchLiftFrac < 1 then -- 607
		local justDocked = self.latchLiftFrac == 0 -- 608
		if justDocked then -- 609
			onShake(0.28) -- 610
			vfx:spawnWoodSplinters(self.latchLastX, self.latchLastY + 34, 0) -- 611
		end -- 611
		if dt > 0 then -- 613
			self.latchLiftFrac = math.min(1, self.latchLiftFrac + dt * 1.65) -- 614
		end -- 614
		local eased = smoothstep(0, 1, self.latchLiftFrac) -- 616
		self.latch.visible = self.latchLiftFrac < 0.98 -- 617
		self.latch.position = Vec3(self.latchLastX / 100, self.latchLastY / 100 + eased * 0.46, 0.18) -- 618
		self.latch.scale = Vec3( -- 619
			math.max(0.7, self.latchLastW / 48), -- 619
			math.max(0.05, 1 - eased * 0.65), -- 619
			1.35 -- 619
		) -- 619
	else -- 619
		self.latch.visible = false -- 621
	end -- 621
	if self.outsideLantern == nil then -- 625
		self.outsideLantern = mountModel(self.container, PATH_LANTERN) -- 626
	end -- 626
	self.outsideLantern.visible = true -- 628
	self.outsideLantern.position = Vec3(ox + 11.2, 1.48, -0.95) -- 629
	self.outsideLantern.angles = Vec3( -- 630
		0, -- 630
		0, -- 630
		math.sin(self.time * 1.9) * 3.5 -- 630
	) -- 630
end -- 510
function Xiaoman3DEntities.prototype.updateVillage(self, p, dt, groundFx, vfx, onShake) -- 635
	local ox = p.ox / 100 -- 642
	self.moonLight.color = Color3(118, 152, 204) -- 645
	self.moonLight.intensity = 1.46 -- 646
	self.moonLight.angles = Vec3(-52, -32, 0) -- 647
	self.fillLight.color = Color3(48, 66, 96) -- 648
	self.fillLight.intensity = 0.36 -- 649
	local culvertPulse = p.passed and 0.85 + 0.15 * math.sin(self.time * 2.2) or 1 -- 652
	self.roomLightA.color = Color3(162, 198, 236) -- 653
	self.roomLightA.intensity = (p.passed and 2.25 or 1.95) * culvertPulse -- 654
	self.roomLightA.range = 4.2 -- 655
	self.roomLightA.position = Vec3(ox + (p.passed and 5.95 or 5.75), 1.32, p.passed and -0.1 or 0.45) -- 656
	self.roomLightB.color = Color3(212, 178, 134) -- 659
	self.roomLightB.intensity = 1.05 -- 660
	self.roomLightB.range = 2.5 -- 661
	self.roomLightB.position = Vec3(ox + 1.12, 0.85, 0.36) -- 662
	if self.shelfBottle == nil then -- 665
		self.shelfBottle = mountModel(self.container, PATH_BOTTLE) -- 666
	end -- 666
	local showShelfBottle = p:bottleOnShelf() -- 668
	self.shelfBottle.visible = showShelfBottle -- 669
	if showShelfBottle and p.room.bottle ~= nil then -- 670
		self.shelfBottle.position = Vec3(p.room.bottle.x / 100, p.room.bottle.y / 100, 0) -- 671
	end -- 671
	if self.airBottle == nil then -- 675
		self.airBottle = mountModel(self.container, PATH_BOTTLE) -- 676
	end -- 676
	if p.bottleFly ~= nil then -- 678
		self.airBottle.visible = true -- 679
		local prog = clamp01(p.bottleFly.t / BOTTLE_FLY_TIME) -- 680
		local z = -(p.bottleFly.startDepth + (p.bottleFly.target.depth - p.bottleFly.startDepth) * prog) / 100 -- 681
		self.airBottle.position = Vec3(p.bottleFly.x / 100, p.bottleFly.y / 100, z) -- 682
		self.airBottle.angles = Vec3(self.time * 240, 0, -self.time * 540) -- 683
	else -- 683
		self.airBottle.visible = false -- 685
	end -- 685
	if p.bottleLandT > self.prevBottleLandT + 0.1 and p.bottleLandX >= 0 then -- 689
		local lx = p.bottleLandX -- 690
		local kind = p.bottleLandSurface -- 691
		vfx:spawnBottleImpact(lx, p.bottleLandY, p.bottleLandDepth, kind) -- 692
		if kind == "iron" then -- 693
			self.basinShakeTimer = 1.15 -- 694
			onShake(0.36) -- 695
		elseif kind == "brick" then -- 696
			onShake(0.18) -- 697
		end -- 697
	end -- 697
	self.prevBottleLandT = p.bottleLandT -- 700
	if self.basin == nil then -- 703
		self.basin = mountModel(self.container, PATH_BASIN) -- 704
	end -- 704
	local basinX = (p.room.basinX ~= nil and p.room.basinX or p.ox + 548) / 100 -- 706
	self.basin.visible = true -- 707
	self.basin.position = Vec3(basinX, ____exports.BASIN_BASE_HEIGHT / 100, -____exports.BASIN_DEPTH / 100) -- 708
	if self.basinShakeTimer > 0 then -- 709
		self.basinShakeTimer = math.max(0, self.basinShakeTimer - dt) -- 710
		local amp = self.basinShakeTimer / 1.15 -- 711
		local wobble = amp * amp -- 712
		self.basin.angles = Vec3( -- 713
			math.sin(self.time * 48) * 14 * wobble, -- 714
			math.sin(self.time * 24) * 6 * wobble, -- 715
			math.cos(self.time * 42) * 16 * wobble -- 716
		) -- 716
	else -- 716
		self.basin.angles = Vec3(0, 0, 0) -- 719
	end -- 719
	if p.room.scavenger ~= nil then -- 723
		if self.scav == nil then -- 724
			self.scav = self:registerAnimated(mountModel(self.container, PATH_SCAV)) -- 725
		end -- 725
		self.scav.visible = true -- 727
		self.scav.position = Vec3(p.scavX / 100, p.room.scavenger.y / 100, -p.scavDepth / 100) -- 728
		local dx = p.scavX - self.prevScavX -- 730
		local dDepth = p.scavDepth - self.prevScavDepth -- 731
		self.prevScavX = p.scavX -- 732
		self.prevScavDepth = p.scavDepth -- 733
		local stepMove = math.sqrt(dx * dx + dDepth * dDepth) -- 734
		local targetYaw = p.scavDir >= 0 and 80 or -80 -- 736
		if p.scavState == "chase" then -- 737
			local vx = p.player.x - p.scavX -- 738
			local vz = -(p.player.depth - p.scavDepth) -- 739
			if vx * vx + vz * vz > 1 then -- 740
				targetYaw = wrapYawDeg(math.atan(vx, vz) * (180 / math.pi)) -- 741
			end -- 741
		elseif p.scavState == "turn" or p.scavState == "walk" then -- 743
			local vx = p.scavTargetX - p.scavX -- 744
			local vz = -(p.scavTargetDepth - p.scavDepth) -- 745
			if vx * vx + vz * vz > 1 then -- 746
				targetYaw = wrapYawDeg(math.atan(vx, vz) * (180 / math.pi)) -- 747
			end -- 747
		elseif stepMove > 0.02 then -- 749
			targetYaw = wrapYawDeg(math.atan(dx, -dDepth) * (180 / math.pi)) -- 750
		end -- 750
		self.scavYaw = wrapYawDeg(self.scavYaw + shortestYawDelta(self.scavYaw, targetYaw) * math.min(1, dt * 10)) -- 752
		self.scav.angles = Vec3(0, self.scavYaw, 0) -- 753
		local nextAnim = "idle" -- 755
		if p.scavState == "chase" then -- 756
			nextAnim = "chase" -- 757
		elseif p.scavState == "turn" then -- 758
			nextAnim = "turn" -- 759
		elseif p.scavState == "walk" or p.scavState == "back" or p.scavState == "patrol" and stepMove > 0.01 then -- 760
			nextAnim = "walk" -- 761
		else -- 761
			nextAnim = "idle" -- 763
		end -- 763
		if self.scavAnim ~= nextAnim then -- 765
			self.scavAnim = nextAnim -- 766
			self.scav:play(nextAnim, true) -- 767
		end -- 767
		local alert = p.scavState == "chase" or p.scavState == "turn" -- 771
		local coneCol = alert and Color(188, 72, 54, 48) or Color(128, 152, 184, 26) -- 772
		local edgeCol = alert and Color(214, 96, 68, 86) or Color(156, 182, 212, 48) -- 773
		local sx = p.scavX -- 774
		local sy = -p.scavDepth -- 775
		local rad = self.scavYaw * (math.pi / 180) -- 776
		local fx = math.sin(rad) -- 777
		local fy = math.cos(rad) -- 778
		local px = -fy -- 779
		local py = fx -- 780
		local coneLen = alert and 115 or 88 -- 781
		local halfSpread = 34 -- 782
		groundFx:drawPolygon( -- 783
			{ -- 783
				Vec2(sx, sy), -- 784
				Vec2(sx + fx * coneLen + px * halfSpread, sy + fy * coneLen + py * halfSpread), -- 785
				Vec2(sx + fx * coneLen - px * halfSpread, sy + fy * coneLen - py * halfSpread) -- 786
			}, -- 786
			coneCol, -- 787
			0.8, -- 787
			edgeCol -- 787
		) -- 787
	end -- 787
	if dt > 0 and p.passed then -- 791
		self.culvertMistTimer = self.culvertMistTimer + dt -- 792
		if self.culvertMistTimer >= 0.36 then -- 793
			self.culvertMistTimer = 0 -- 794
			local mx = ox + 5.75 + self.time * 0.37 % 0.5 -- 795
			vfx:spawnWisp( -- 796
				mx, -- 796
				0.08, -- 796
				-0.45, -- 796
				0.01, -- 796
				0.14, -- 796
				0.06, -- 796
				0.72, -- 796
				148, -- 796
				198, -- 796
				224, -- 796
				1.35 -- 796
			) -- 796
		end -- 796
	end -- 796
end -- 635
function Xiaoman3DEntities.prototype.updateForest(self, p, dt, glow, groundFx, vfx) -- 803
	local ox = p.ox / 100 -- 810
	local creekDawn = smoothstep(p.ox + 1140, p.ox + 1450, p.player.x) -- 813
	self.moonLight.color = Color3( -- 814
		math.floor(lerp(120, 166, creekDawn) + 0.5), -- 815
		math.floor(lerp(164, 178, creekDawn) + 0.5), -- 816
		math.floor(lerp(198, 212, creekDawn) + 0.5) -- 817
	) -- 817
	self.moonLight.intensity = lerp(1.52, 1.74, creekDawn) -- 819
	self.moonLight.angles = Vec3(-46, -24, 0) -- 820
	self.fillLight.color = Color3( -- 821
		math.floor(lerp(52, 82, creekDawn) + 0.5), -- 822
		math.floor(lerp(76, 94, creekDawn) + 0.5), -- 823
		math.floor(lerp(96, 116, creekDawn) + 0.5) -- 824
	) -- 824
	self.fillLight.intensity = lerp(0.46, 0.64, creekDawn) -- 826
	local flick = 0.9 + math.sin(self.time * 3.6) * 0.06 + math.cos(self.time * 6.1) * 0.04 -- 829
	self.roomLightA.color = Color3(255, 198, 112) -- 830
	self.roomLightA.intensity = 3 * flick -- 831
	self.roomLightA.range = 5.8 -- 832
	self.roomLightA.position = Vec3(ox + 12.24, 0.72, -0.62) -- 833
	self.roomLightB.color = Color3(154, 194, 224) -- 836
	self.roomLightB.intensity = 1.35 -- 837
	self.roomLightB.range = 6.2 -- 838
	self.roomLightB.position = Vec3(ox + 7.45, 1.85, 0.65) -- 839
	if self.dog == nil then -- 842
		self.dog = self:registerAnimated(mountModel(self.container, PATH_DOG)) -- 843
	end -- 843
	self.dog.visible = true -- 845
	self.dog.position = Vec3(p.dogX / 100, 0, -p.dogDepth / 100) -- 846
	local ddx = p.dogX - self.prevDogX -- 848
	local ddDepth = p.dogDepth - self.prevDogDepth -- 849
	self.prevDogX = p.dogX -- 850
	self.prevDogDepth = p.dogDepth -- 851
	local dogMove = math.sqrt(ddx * ddx + ddDepth * ddDepth) -- 852
	local targetDogYaw = self.dogYaw >= 0 and 84 or -84 -- 854
	if p.dogState == "chase" or p.dogState == "ear" then -- 855
		local vx = p.player.x - p.dogX -- 856
		local vz = -(p.player.depth - p.dogDepth) -- 857
		if vx * vx + vz * vz > 1 then -- 858
			targetDogYaw = wrapYawDeg(math.atan(vx, vz) * (180 / math.pi)) -- 859
		end -- 859
	elseif dogMove > 0.02 then -- 861
		targetDogYaw = wrapYawDeg(math.atan(ddx, -ddDepth) * (180 / math.pi)) -- 862
	end -- 862
	self.dogYaw = wrapYawDeg(self.dogYaw + shortestYawDelta(self.dogYaw, targetDogYaw) * math.min(1, dt * 12)) -- 864
	self.dog.angles = Vec3(0, self.dogYaw, 0) -- 865
	local nextDogAnim = "walk" -- 867
	if p.dogState == "ear" then -- 868
		nextDogAnim = "ear" -- 869
	elseif p.dogState == "chase" then -- 870
		nextDogAnim = "chase" -- 871
	elseif p.dogState == "sniff" then -- 872
		nextDogAnim = "sniff" -- 873
	elseif dogMove > 0.01 then -- 874
		nextDogAnim = "walk" -- 875
	else -- 875
		nextDogAnim = "idle" -- 877
	end -- 877
	if self.dogAnim ~= nextDogAnim then -- 879
		self.dogAnim = nextDogAnim -- 880
		self.dog:play(nextDogAnim, true) -- 881
	end -- 881
	if #self.grasses == 0 then -- 885
		local gIdx = 0 -- 886
		do -- 886
			gIdx = 0 -- 887
			while gIdx < #FOREST_GRASS_CLUMPS do -- 887
				local ____self_grasses_5 = self.grasses -- 888
				____self_grasses_5[#____self_grasses_5 + 1] = mountModel(self.container, PATH_GRASS) -- 888
				gIdx = gIdx + 1 -- 887
			end -- 887
		end -- 887
	end -- 887
	local playerLx = p.player.x - p.ox -- 891
	local activeBushZone = -1 -- 892
	local zi = 0 -- 893
	do -- 893
		zi = 0 -- 894
		while zi < #FOREST_BUSH_ZONES do -- 894
			local bz = FOREST_BUSH_ZONES[zi + 1] -- 895
			local insideZone = playerLx >= bz.x0 and playerLx <= bz.x1 and p.player.depth >= bz.depth.min and p.player.depth <= bz.depth.max and p.player.y <= 14 -- 896
			if insideZone then -- 898
				activeBushZone = zi -- 899
			end -- 899
			local cx = p.ox + (bz.x0 + bz.x1) * 0.5 -- 901
			local cy = -(bz.depth.min + bz.depth.max) * 0.5 -- 902
			local rx = (bz.x1 - bz.x0) * 0.54 -- 903
			local ry = (bz.depth.max - bz.depth.min) * 0.48 -- 904
			local shelteredHere = insideZone and p.inBrushCover -- 905
			groundFx:drawEllipse( -- 906
				Vec2(cx, cy), -- 907
				rx + (shelteredHere and 4 or 2), -- 908
				ry + (shelteredHere and 4 or 2), -- 909
				shelteredHere and Color(124, 198, 160, 120) or Color(76, 132, 104, 58) -- 910
			) -- 910
			groundFx:drawEllipse( -- 912
				Vec2(cx, cy), -- 913
				rx, -- 914
				ry, -- 915
				shelteredHere and Color(48, 96, 74, 132) or Color(30, 62, 48, 98) -- 916
			) -- 916
			zi = zi + 1 -- 894
		end -- 894
	end -- 894
	local movingInBush = activeBushZone >= 0 and (math.abs(p.player.vx) > 8 or math.abs(p.player.depthSpeed) > 8) -- 919
	if dt > 0 then -- 920
		if activeBushZone >= 0 and activeBushZone ~= self.prevBushZone then -- 921
			vfx:spawnBushLeaves(p.player.x, p.player.y, p.player.depth) -- 922
			self.bushLeafTimer = 0 -- 923
		elseif movingInBush then -- 924
			self.bushLeafTimer = self.bushLeafTimer + dt -- 925
			if self.bushLeafTimer >= 0.42 then -- 926
				self.bushLeafTimer = 0 -- 927
				vfx:spawnBushLeaves(p.player.x, p.player.y, p.player.depth) -- 928
			end -- 928
		else -- 928
			self.bushLeafTimer = 0 -- 931
		end -- 931
	end -- 931
	self.prevBushZone = activeBushZone -- 934
	local gi = 0 -- 936
	do -- 936
		gi = 0 -- 937
		while gi < #FOREST_GRASS_CLUMPS do -- 937
			local c = FOREST_GRASS_CLUMPS[gi + 1] -- 938
			local distToPlayer = math.abs(playerLx - c.x) + math.abs(-p.player.depth / 100 - c.z) * 100 -- 939
			local rustle = c.zoneIdx >= 0 and c.zoneIdx == activeBushZone and distToPlayer < 85 and math.sin(self.time * 11.5 + gi * 1.7) * (movingInBush and 6.8 or 3.2) or 0 -- 940
			local sway = math.sin(self.time * 1.8 + gi * 1.1) * 2.4 + rustle -- 943
			local clump = self.grasses[gi + 1] -- 944
			clump.visible = true -- 945
			clump.position = Vec3(ox + c.x / 100, 0, c.z) -- 946
			clump.angles = Vec3(0, c.yaw, sway) -- 947
			clump.scale = Vec3(c.scaleX, c.scaleY, 1) -- 948
			gi = gi + 1 -- 937
		end -- 937
	end -- 937
	if #self.twigs == 0 then -- 952
		local ti = 0 -- 953
		do -- 953
			ti = 0 -- 954
			while ti < #TWIG_OFFSETS do -- 954
				local ____self_twigs_6 = self.twigs -- 955
				____self_twigs_6[#____self_twigs_6 + 1] = mountModel(self.container, PATH_TWIG) -- 955
				ti = ti + 1 -- 954
			end -- 954
		end -- 954
	end -- 954
	local curTwig = -1 -- 958
	local ti = 0 -- 959
	do -- 959
		ti = 0 -- 960
		while ti < #TWIG_OFFSETS do -- 960
			local tx = p.ox + TWIG_OFFSETS[ti + 1] -- 961
			local m = self.twigs[ti + 1] -- 962
			m.visible = true -- 963
			m.position = Vec3(tx / 100, 0.005, 0.06) -- 964
			m.angles = Vec3(0, ti * 35, 0) -- 965
			if not p.player.crouch and p.player.y <= 8 and math.abs(p.player.x - tx) <= 18 and math.abs(p.player.depth + 6) <= 24 and (math.abs(p.player.vx) > 10 or math.abs(p.player.depthSpeed) > 10) then -- 966
				curTwig = ti -- 969
			end -- 969
			ti = ti + 1 -- 960
		end -- 960
	end -- 960
	if curTwig >= 0 and curTwig ~= self.lastSnappedTwig then -- 972
		local tx = p.ox + TWIG_OFFSETS[curTwig + 1] -- 973
		vfx:spawnWoodSplinters(tx, 4, p.player.depth) -- 974
	end -- 974
	self.lastSnappedTwig = curTwig -- 976
	if self.creekLantern == nil then -- 979
		self.creekLantern = mountModel(self.container, PATH_LANTERN) -- 980
	end -- 980
	self.creekLantern.visible = true -- 982
	self.creekLantern.position = Vec3(ox + 12.24, 0.48, -0.74) -- 983
	self.creekLantern.angles = Vec3( -- 984
		0, -- 984
		0, -- 984
		math.sin(self.time * 1.6) * 2.8 -- 984
	) -- 984
	local lampX = p.ox + 1224 -- 986
	local ri = 0 -- 987
	do -- 987
		ri = 0 -- 988
		while ri < 4 do -- 988
			local phase = self.time * 2.1 + ri * 1.3 -- 989
			local sx = math.sin(phase) * (4 + ri * 2.5) -- 990
			local w = 22 - ri * 3.5 -- 991
			local a = math.floor(135 - ri * 26 + 0.5) -- 992
			groundFx:drawEllipse( -- 993
				Vec2(lampX + sx, -26 + ri * 14), -- 993
				w, -- 993
				2.2, -- 993
				Color(246, 214, 146, a) -- 993
			) -- 993
			ri = ri + 1 -- 988
		end -- 988
	end -- 988
	glow:drawEllipse( -- 995
		Vec2( -- 995
			lampX + math.sin(self.time * 1.7) * 3, -- 995
			2 -- 995
		), -- 995
		20, -- 995
		2.6, -- 995
		Color(242, 214, 148, 128) -- 995
	) -- 995
	if self.boughL == nil then -- 998
		self.boughL = mountModel(self.container, PATH_BOUGH) -- 999
		self.boughR = mountModel(self.container, PATH_BOUGH) -- 1000
	end -- 1000
	local targetReveal = smoothstep(p.ox + 1310, p.ox + 1435, p.player.x) -- 1002
	self.creekReveal = self.creekReveal + (targetReveal - self.creekReveal) * math.min(1, dt * 4.5) -- 1003
	local swayB = math.sin(self.time * 1.4) * 1.8 -- 1004
	self.boughL.visible = true -- 1005
	self.boughL.position = Vec3(ox + 12.7, 1.62 + self.creekReveal * 0.14, -1.32) -- 1006
	self.boughL.angles = Vec3(0, 8 + self.creekReveal * 58, -4 + self.creekReveal * 26 + swayB) -- 1007
	self.boughL.scale = Vec3(1.18, 1, 1) -- 1008
	if self.boughR ~= nil then -- 1010
		self.boughR.visible = true -- 1011
		self.boughR.position = Vec3(ox + 15.7, 1.58 + self.creekReveal * 0.14, -1.32) -- 1012
		self.boughR.angles = Vec3(0, 172 - self.creekReveal * 58, 4 - self.creekReveal * 26 - swayB) -- 1013
		self.boughR.scale = Vec3(1.18, 1, 1) -- 1014
	end -- 1014
end -- 803
function Xiaoman3DEntities.prototype.getDebugState(self) -- 1018
	return { -- 1019
		room = self.lastRoom, -- 1020
		doorOpenFrac = self.lastTowerState.doorOpenFrac, -- 1021
		basinShakeTimer = self.basinShakeTimer, -- 1022
		creekReveal = self.creekReveal, -- 1023
		scavAnim = self.scavAnim, -- 1024
		dogAnim = self.dogAnim, -- 1025
		guardAnim = self.lastTowerState.guardAnim, -- 1026
		cartAnim = self.cartAnim, -- 1027
		activeRings = self.vfxRef ~= nil and self.vfxRef:getActiveRingCount() or 0, -- 1028
		latchLiftFrac = self.latchLiftFrac, -- 1029
		gateDoorCloseFrac = self.gateDoorCloseFrac, -- 1030
		tower = self.lastTowerState -- 1031
	} -- 1031
end -- 1018
return ____exports -- 1018
