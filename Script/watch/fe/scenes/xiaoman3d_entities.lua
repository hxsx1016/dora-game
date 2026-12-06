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
			if wide then -- 74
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
	if m.parent ~= nil then -- 110
		m:removeFromParent(false) -- 112
	end -- 112
	parent:addChild(m) -- 114
	m.visible = false -- 115
	return m -- 116
end -- 109
local function clamp01(v) -- 119
	if v <= 0 then -- 119
		return 0 -- 120
	end -- 120
	if v >= 1 then -- 120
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
	if a > 180 then -- 131
		a = a - 360 -- 133
	elseif a < -180 then -- 133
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
function Xiaoman3DEntities.prototype.____constructor(self, root) -- 234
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
	self.lastSimTick = -1 -- 225
	self.scavSpeed = 0 -- 226
	self.scavMoving = false -- 227
	self.dogSpeed = 0 -- 228
	self.dogMoving = false -- 229
	self.time = 0 -- 230
	self.animatedModels = {} -- 231
	root:addChild(self.container) -- 235
	self.towerCtrl = __TS__New(Xiaoman3DTowerController, self.container) -- 236
	self.moonLight.color = Color3(135, 168, 214) -- 239
	self.moonLight.intensity = 1.35 -- 240
	self.moonLight.angles = Vec3(-44, -28, 0) -- 241
	self.moonLight.castShadow = true -- 242
	self.moonLight.shadowBias = 0.0018 -- 243
	self.moonLight.shadowNormalBias = 0.028 -- 244
	self.moonLight.shadowSoftness = 1.6 -- 245
	self.container:addChild(self.moonLight) -- 246
	self.fillLight.color = Color3(62, 82, 112) -- 249
	self.fillLight.intensity = 0.42 -- 250
	self.fillLight.angles = Vec3(28, 146, 0) -- 251
	self.fillLight.castShadow = false -- 252
	self.container:addChild(self.fillLight) -- 253
	self.roomLightA.color = Color3(255, 198, 112) -- 256
	self.roomLightA.intensity = 0 -- 257
	self.roomLightA.range = 4 -- 258
	self.container:addChild(self.roomLightA) -- 259
	self.roomLightB.color = Color3(156, 186, 224) -- 261
	self.roomLightB.intensity = 0 -- 262
	self.roomLightB.range = 3 -- 263
	self.container:addChild(self.roomLightB) -- 264
end -- 234
function Xiaoman3DEntities.prototype.registerAnimated(self, m) -- 267
	local ____self_animatedModels_0 = self.animatedModels -- 267
	____self_animatedModels_0[#____self_animatedModels_0 + 1] = m -- 268
	return m -- 269
end -- 267
function Xiaoman3DEntities.prototype.hideAllEntities(self) -- 272
	if self.distantTower ~= nil then -- 272
		self.distantTower.visible = false -- 273
	end -- 273
	if self.gateDoor ~= nil then -- 273
		self.gateDoor.visible = false -- 274
	end -- 274
	if self.gateCloth ~= nil then -- 274
		self.gateCloth.visible = false -- 275
	end -- 275
	if self.cart ~= nil then -- 275
		self.cart.visible = false -- 277
	end -- 277
	if self.latch ~= nil then -- 277
		self.latch.visible = false -- 278
	end -- 278
	if self.outsideLantern ~= nil then -- 278
		self.outsideLantern.visible = false -- 279
	end -- 279
	if self.scav ~= nil then -- 279
		self.scav.visible = false -- 281
	end -- 281
	if self.shelfBottle ~= nil then -- 281
		self.shelfBottle.visible = false -- 282
	end -- 282
	if self.airBottle ~= nil then -- 282
		self.airBottle.visible = false -- 283
	end -- 283
	if self.basin ~= nil then -- 283
		self.basin.visible = false -- 284
	end -- 284
	if self.dog ~= nil then -- 284
		self.dog.visible = false -- 286
	end -- 286
	if self.creekLantern ~= nil then -- 286
		self.creekLantern.visible = false -- 287
	end -- 287
	local i = 0 -- 288
	do -- 288
		i = 0 -- 289
		while i < #self.grasses do -- 289
			self.grasses[i + 1].visible = false -- 289
			i = i + 1 -- 289
		end -- 289
	end -- 289
	do -- 289
		i = 0 -- 290
		while i < #self.twigs do -- 290
			self.twigs[i + 1].visible = false -- 290
			i = i + 1 -- 290
		end -- 290
	end -- 290
	if self.boughL ~= nil then -- 290
		self.boughL.visible = false -- 291
	end -- 291
	if self.boughR ~= nil then -- 291
		self.boughR.visible = false -- 292
	end -- 292
	self.towerCtrl:hide() -- 294
end -- 272
function Xiaoman3DEntities.prototype.hide(self) -- 297
	self:setPaused(true) -- 298
end -- 297
function Xiaoman3DEntities.prototype.setPaused(self, paused) -- 301
	local i = 0 -- 302
	do -- 302
		i = 0 -- 303
		while i < #self.animatedModels do -- 303
			local m = self.animatedModels[i + 1] -- 304
			if paused then -- 304
				if not m.paused then -- 304
					m:pause() -- 306
				end -- 306
			elseif m.paused then -- 306
				m:resume() -- 308
			end -- 308
			i = i + 1 -- 303
		end -- 303
	end -- 303
	self.towerCtrl:setPaused(paused) -- 311
end -- 301
function Xiaoman3DEntities.prototype.getLatchLiftFrac(self) -- 314
	return self.latchLiftFrac -- 315
end -- 314
function Xiaoman3DEntities.prototype.getTowerDoorOpenFrac(self) -- 318
	return self.lastTowerState.doorOpenFrac -- 319
end -- 318
function Xiaoman3DEntities.prototype.update(self, p, dt, camEyeX, camEyeZ, glow, groundFx, vfx, cue, onShake) -- 322
	self.vfxRef = vfx -- 333
	local paused = p.paused or dt <= 0 -- 334
	local safeDt = paused and 0 or math.min(0.05, dt) -- 335
	self:setPaused(paused) -- 336
	if not paused then -- 336
		self.time = self.time + safeDt -- 338
	end -- 338
	if self.lastRoom ~= p.room.key then -- 338
		self.lastRoom = p.room.key -- 342
		self:hideAllEntities() -- 343
		vfx:clear() -- 344
		self.basinShakeTimer = 0 -- 345
		self.prevBottleLandT = 0 -- 346
		self.prevCartAxle = p.cartAxle -- 347
		self.prevScavX = p.scavX -- 348
		self.prevScavDepth = p.scavDepth -- 349
		self.prevDogX = p.dogX -- 350
		self.prevDogDepth = p.dogDepth -- 351
		self.lastSimTick = p.ticks -- 352
		self.scavSpeed = 0 -- 353
		self.scavMoving = false -- 354
		self.dogSpeed = 0 -- 355
		self.dogMoving = false -- 356
		self.creekReveal = 0 -- 357
		self.lastSnappedTwig = -1 -- 358
		self.latchLiftFrac = p:cartLatchBounds() == nil and 1 or 0 -- 359
		self.gateDoorCloseFrac = p.countTick >= 360 and 1 or 0 -- 360
		self.gateBreathTimer = 0 -- 361
		self.prevBehindGateImpulse = 0 -- 362
		self.clothWispTimer = 0 -- 363
		self.culvertMistTimer = 0 -- 364
		if p.room.key == "tower" then -- 364
			self.towerCtrl:resetRoom(p) -- 366
		end -- 366
	end -- 366
	if self.sky == nil then -- 366
		self.sky = mountModel(self.container, PATH_SKY) -- 372
	end -- 372
	self.sky.visible = true -- 374
	self.sky.position = Vec3( -- 375
		camEyeX, -- 375
		-0.35, -- 375
		math.min(0, camEyeZ * 0.15) -- 375
	) -- 375
	self.sky.scale = Vec3(1, 1, 1) -- 376
	if self.distantTower == nil then -- 376
		self.distantTower = mountModel(self.container, PATH_DISTANT_TOWER) -- 380
	end -- 380
	if p.room.key == "tower" then -- 380
		self.distantTower.visible = false -- 383
	elseif p.room.key == "forest" then -- 383
		self.distantTower.visible = true -- 385
		self.distantTower.position = Vec3(p.ox / 100 + 16.15, -0.15, -12.2) -- 386
		self.distantTower.angles = Vec3(0, -14, 0) -- 387
		self.distantTower.scale = Vec3(1.12, 1.12, 1.12) -- 388
	else -- 388
		self.distantTower.visible = true -- 390
		self.distantTower.position = Vec3( -- 391
			camEyeX + 5.85, -- 391
			0.55, -- 391
			math.min(0, camEyeZ * 0.15) - 13.4 -- 391
		) -- 391
		self.distantTower.angles = Vec3(0, -22, 0) -- 392
		self.distantTower.scale = Vec3(1, 1, 1) -- 393
	end -- 393
	local simSteps = self.lastSimTick < 0 and 0 or math.max(0, p.ticks - self.lastSimTick) -- 396
	self.lastSimTick = p.ticks -- 397
	if p.room.key == "gate" or p.room.key == "city_night" then -- 397
		self:updateGate( -- 400
			p, -- 400
			safeDt, -- 400
			vfx, -- 400
			cue, -- 400
			onShake -- 400
		) -- 400
	elseif p.room.key == "outside" then -- 400
		self:updateOutside( -- 402
			p, -- 402
			safeDt, -- 402
			vfx, -- 402
			cue, -- 402
			onShake -- 402
		) -- 402
	elseif p.room.key == "village" then -- 402
		self:updateVillage( -- 404
			p, -- 404
			safeDt, -- 404
			simSteps, -- 404
			groundFx, -- 404
			vfx, -- 404
			onShake -- 404
		) -- 404
	elseif p.room.key == "forest" then -- 404
		self:updateForest( -- 406
			p, -- 406
			safeDt, -- 406
			simSteps, -- 406
			glow, -- 406
			groundFx, -- 406
			vfx -- 406
		) -- 406
	elseif p.room.key == "tower" then -- 406
		self.lastTowerState = self.towerCtrl:update( -- 408
			p, -- 409
			safeDt, -- 410
			cue.tower.seqElapsed, -- 411
			self.moonLight, -- 412
			self.fillLight, -- 413
			self.roomLightA, -- 414
			self.roomLightB, -- 415
			vfx, -- 416
			onShake -- 417
		) -- 417
	end -- 417
end -- 322
function Xiaoman3DEntities.prototype.updateGate(self, p, dt, vfx, cue, onShake) -- 424
	local ox = p.ox / 100 -- 431
	local ____opt_3 = p.room.story -- 431
	local ____opt_1 = ____opt_3 and ____opt_3.gate -- 431
	local doorX = (____opt_1 and ____opt_1.doorX or p.ox + 860) / 100 -- 432
	local m = clamp01(cue.gate.effectiveMorph) -- 433
	local tick = cue.gate.countTick -- 434
	local imp = clamp01(cue.gate.behindGateImpulse or 0) -- 435
	local silent = cue.gate.behindGateSilent == true -- 436
	if dt > 0 and imp > self.prevBehindGateImpulse + 0.15 then -- 436
		onShake(math.min(0.32, 0.1 + imp * 0.22)) -- 440
		vfx:spawnWoodSplinters(doorX * 100 + 8, 92, 0) -- 441
	end -- 441
	self.prevBehindGateImpulse = imp -- 443
	local coldShift = silent and math.min(1, m + 0.18) or m -- 446
	self.moonLight.color = Color3( -- 447
		math.floor(lerp(158, 108, coldShift) + 0.5), -- 448
		math.floor(lerp(170, 148, coldShift) + 0.5), -- 449
		math.floor(lerp(194, 212, coldShift) + 0.5) -- 450
	) -- 450
	self.moonLight.intensity = lerp(1.36, 1.56, m) -- 452
	self.moonLight.angles = Vec3( -- 453
		-42, -- 453
		lerp(-18, -32, m), -- 453
		0 -- 453
	) -- 453
	self.fillLight.color = Color3(54, 76, 110) -- 455
	self.fillLight.intensity = lerp(0.54, 0.38, coldShift) -- 456
	if self.gateDoor == nil then -- 456
		self.gateDoor = mountModel(self.container, PATH_GATE_DOOR) -- 460
	end -- 460
	local targetClose = p.phase == "gate-count" and smoothstep(0, 340, tick) or 1 -- 462
	self.gateDoorCloseFrac = targetClose -- 465
	self.gateDoor.visible = true -- 466
	local rattle = imp > 0.05 and math.sin(self.time * 58) * 0.012 * imp or 0 -- 467
	self.gateDoor.position = Vec3(doorX + 0.04 + rattle, 0, -0.5) -- 468
	self.gateDoor.angles = Vec3(0, -(1 - self.gateDoorCloseFrac) * 54 + rattle * 45, 0) -- 470
	local fireFlick = 0.84 + math.sin(self.time * 13.5) * 0.16 -- 473
	local innerWarm = 1 - self.gateDoorCloseFrac * 0.86 + imp * 0.95 -- 474
	if silent and p.phase ~= "gate-wait" then -- 474
		innerWarm = math.max(0.02, imp * 0.55) -- 476
	elseif p.phase == "gate-wait" then -- 476
		innerWarm = innerWarm + 0.28 -- 478
	end -- 478
	self.roomLightA.color = Color3( -- 480
		math.floor(lerp(248, 224, imp) + 0.5), -- 481
		math.floor(lerp(176, 98, imp) + 0.5), -- 482
		math.floor(lerp(92, 48, imp) + 0.5) -- 483
	) -- 483
	self.roomLightA.intensity = math.max(0.04, 2.35 * innerWarm) * (imp > 0.1 and fireFlick or 0.94 + math.sin(self.time * 3.1) * 0.06) -- 485
	self.roomLightA.range = 4.6 -- 486
	self.roomLightA.position = Vec3(doorX - 0.35, 0.82, 0.05) -- 487
	self.roomLightB.color = Color3(144, 182, 226) -- 490
	self.roomLightB.intensity = lerp(0.68, 1.38, m) -- 491
	self.roomLightB.range = 5 -- 492
	self.roomLightB.position = Vec3(ox + 10.65, 1.32, 0.42) -- 493
	if self.gateCloth == nil then -- 493
		self.gateCloth = self:registerAnimated(mountModel(self.container, PATH_GATE_CLOTH)) -- 497
	end -- 497
	self.gateCloth.visible = true -- 499
	self.gateCloth.position = Vec3(ox + 10.4, 0.64, -0.34) -- 500
	self.gateCloth.angles = Vec3(0, 12, 0) -- 501
	if not self.gateClothPlaying then -- 501
		self.gateClothPlaying = true -- 503
		self.gateCloth:play("flutter", true) -- 504
	end -- 504
	self.gateCloth.speed = 0.85 + m * 0.45 -- 506
	if dt > 0 and p.phase == "gate-count" and tick >= 1255 and tick < 1438 then -- 506
		self.gateBreathTimer = self.gateBreathTimer + dt -- 510
		if self.gateBreathTimer >= 0.48 then -- 510
			self.gateBreathTimer = 0 -- 512
			local px = p.player.x / 100 -- 513
			local py = p.player.y / 100 + 0.5 -- 514
			local pz = -p.player.depth / 100 + 0.04 -- 515
			vfx:spawnWisp( -- 516
				px - 0.08, -- 516
				py, -- 516
				pz, -- 516
				-0.06, -- 516
				0.055, -- 516
				0.03, -- 516
				0.72, -- 516
				214, -- 516
				228, -- 516
				242, -- 516
				1.25 -- 516
			) -- 516
		end -- 516
	end -- 516
end -- 424
function Xiaoman3DEntities.prototype.updateOutside(self, p, dt, vfx, cue, onShake) -- 523
	local ox = p.ox / 100 -- 530
	local memW = math.sin(clamp01(cue.outside.clothMemoryT) * math.pi) -- 533
	self.moonLight.color = Color3( -- 534
		math.floor(lerp(126, 174, memW) + 0.5), -- 535
		math.floor(lerp(164, 182, memW) + 0.5), -- 536
		math.floor(lerp(218, 206, memW) + 0.5) -- 537
	) -- 537
	self.moonLight.intensity = lerp(1.56, 1.7, memW) -- 539
	self.moonLight.angles = Vec3(-44, -26, 0) -- 540
	self.fillLight.color = Color3( -- 541
		math.floor(lerp(56, 92, memW) + 0.5), -- 542
		math.floor(lerp(78, 92, memW) + 0.5), -- 543
		math.floor(lerp(116, 102, memW) + 0.5) -- 544
	) -- 544
	self.fillLight.intensity = lerp(0.44, 0.56, memW) -- 546
	local pulse = 0.92 + math.sin(self.time * 2.4) * 0.08 -- 549
	self.roomLightA.color = Color3(255, 196, 108) -- 550
	self.roomLightA.intensity = 2.6 * pulse -- 551
	self.roomLightA.range = 5.2 -- 552
	self.roomLightA.position = Vec3(ox + 11.2, 1.55, -0.75) -- 553
	self.roomLightB.color = Color3( -- 556
		math.floor(lerp(166, 255, memW) + 0.5), -- 557
		math.floor(lerp(192, 192, memW) + 0.5), -- 558
		math.floor(lerp(224, 108, memW) + 0.5) -- 559
	) -- 559
	self.roomLightB.intensity = lerp(1.05, 2.55, memW) -- 561
	self.roomLightB.range = lerp(3.2, 4, memW) -- 562
	self.roomLightB.position = Vec3( -- 563
		p.cartAxle / 100 - 0.25 * memW, -- 563
		lerp(1.65, 1.38, memW), -- 563
		0.72 -- 563
	) -- 563
	if dt > 0 and memW > 0.25 then -- 563
		self.clothWispTimer = self.clothWispTimer + dt -- 566
		if self.clothWispTimer >= 0.14 then -- 566
			self.clothWispTimer = 0 -- 568
			local cx = p.cartAxle / 100 - 0.26 -- 569
			local cy = (p.room.cart.baseY + 26) / 100 -- 570
			vfx:spawnWisp( -- 571
				cx + math.sin(self.time * 7) * 0.08, -- 572
				cy, -- 573
				0.06, -- 574
				0.02, -- 575
				0.16, -- 576
				0.02, -- 577
				0.44, -- 578
				255, -- 579
				206, -- 580
				124, -- 581
				0.85 -- 582
			) -- 582
		end -- 582
	end -- 582
	local c = p.room.cart -- 588
	if c.bodyW > 0 then -- 588
		if self.cart == nil then -- 588
			self.cart = self:registerAnimated(mountModel(self.container, PATH_CART)) -- 591
		end -- 591
		self.cart.visible = true -- 593
		self.cart.position = Vec3(p.cartAxle / 100, c.baseY / 100, -(c.depth or 0) / 100) -- 594
		self.cart.angles = Vec3(0, 0, 0) -- 595
		local rolling = math.abs(p.cartAxle - self.prevCartAxle) > 0.04 -- 597
		self.prevCartAxle = p.cartAxle -- 598
		local nextAnim = rolling and "roll" or "idle" -- 599
		if self.cartAnim ~= nextAnim then -- 599
			self.cartAnim = nextAnim -- 601
			self.cart:play(nextAnim, true) -- 602
		end -- 602
		self.cart.speed = rolling and 1.15 or 0.75 -- 604
	end -- 604
	local latchBounds = p:cartLatchBounds() -- 608
	if self.latch == nil then -- 608
		self.latch = mountModel(self.container, PATH_LATCH) -- 610
	end -- 610
	if latchBounds ~= nil then -- 610
		self.latchLastX = latchBounds.x + latchBounds.width * 0.5 -- 613
		self.latchLastY = latchBounds.y -- 614
		self.latchLastW = latchBounds.width -- 615
		self.latchLiftFrac = 0 -- 616
		self.latch.visible = true -- 617
		self.latch.position = Vec3(self.latchLastX / 100, self.latchLastY / 100, 0.18) -- 618
		self.latch.scale = Vec3( -- 619
			math.max(0.7, self.latchLastW / 48), -- 619
			1, -- 619
			1.35 -- 619
		) -- 619
	elseif self.latchLiftFrac < 1 then -- 619
		local justDocked = self.latchLiftFrac == 0 -- 621
		if justDocked then -- 621
			onShake(0.28) -- 623
			vfx:spawnWoodSplinters(self.latchLastX, self.latchLastY + 34, 0) -- 624
		end -- 624
		if dt > 0 then -- 624
			self.latchLiftFrac = math.min(1, self.latchLiftFrac + dt * 1.65) -- 627
		end -- 627
		local eased = smoothstep(0, 1, self.latchLiftFrac) -- 629
		self.latch.visible = self.latchLiftFrac < 0.98 -- 630
		self.latch.position = Vec3(self.latchLastX / 100, self.latchLastY / 100 + eased * 0.46, 0.18) -- 631
		self.latch.scale = Vec3( -- 632
			math.max(0.7, self.latchLastW / 48), -- 632
			math.max(0.05, 1 - eased * 0.65), -- 632
			1.35 -- 632
		) -- 632
	else -- 632
		self.latch.visible = false -- 634
	end -- 634
	if self.outsideLantern == nil then -- 634
		self.outsideLantern = mountModel(self.container, PATH_LANTERN) -- 639
	end -- 639
	self.outsideLantern.visible = true -- 641
	self.outsideLantern.position = Vec3(ox + 11.2, 1.48, -0.95) -- 642
	self.outsideLantern.angles = Vec3( -- 643
		0, -- 643
		0, -- 643
		math.sin(self.time * 1.9) * 3.5 -- 643
	) -- 643
end -- 523
function Xiaoman3DEntities.prototype.updateVillage(self, p, dt, simSteps, groundFx, vfx, onShake) -- 648
	local ox = p.ox / 100 -- 656
	self.moonLight.color = Color3(118, 152, 204) -- 659
	self.moonLight.intensity = 1.46 -- 660
	self.moonLight.angles = Vec3(-52, -32, 0) -- 661
	self.fillLight.color = Color3(48, 66, 96) -- 662
	self.fillLight.intensity = 0.36 -- 663
	local culvertPulse = p.passed and 0.85 + 0.15 * math.sin(self.time * 2.2) or 1 -- 666
	self.roomLightA.color = Color3(162, 198, 236) -- 667
	self.roomLightA.intensity = (p.passed and 2.25 or 1.95) * culvertPulse -- 668
	self.roomLightA.range = 4.2 -- 669
	self.roomLightA.position = Vec3(ox + (p.passed and 5.95 or 5.75), 1.32, p.passed and -0.1 or 0.45) -- 670
	self.roomLightB.color = Color3(212, 178, 134) -- 673
	self.roomLightB.intensity = 1.05 -- 674
	self.roomLightB.range = 2.5 -- 675
	self.roomLightB.position = Vec3(ox + 1.12, 0.85, 0.36) -- 676
	if self.shelfBottle == nil then -- 676
		self.shelfBottle = mountModel(self.container, PATH_BOTTLE) -- 680
	end -- 680
	local showShelfBottle = p:bottleOnShelf() -- 682
	self.shelfBottle.visible = showShelfBottle -- 683
	if showShelfBottle and p.room.bottle ~= nil then -- 683
		self.shelfBottle.position = Vec3(p.room.bottle.x / 100, p.room.bottle.y / 100, 0) -- 685
	end -- 685
	if self.airBottle == nil then -- 685
		self.airBottle = mountModel(self.container, PATH_BOTTLE) -- 690
	end -- 690
	if p.bottleFly ~= nil then -- 690
		self.airBottle.visible = true -- 693
		local prog = clamp01(p.bottleFly.t / BOTTLE_FLY_TIME) -- 694
		local z = -(p.bottleFly.startDepth + (p.bottleFly.target.depth - p.bottleFly.startDepth) * prog) / 100 -- 695
		self.airBottle.position = Vec3(p.bottleFly.x / 100, p.bottleFly.y / 100, z) -- 696
		self.airBottle.angles = Vec3(self.time * 240, 0, -self.time * 540) -- 697
	else -- 697
		self.airBottle.visible = false -- 699
	end -- 699
	if p.bottleLandT > self.prevBottleLandT + 0.1 and p.bottleLandX >= 0 then -- 699
		local lx = p.bottleLandX -- 704
		local kind = p.bottleLandSurface -- 705
		vfx:spawnBottleImpact(lx, p.bottleLandY, p.bottleLandDepth, kind) -- 706
		if kind == "iron" then -- 706
			self.basinShakeTimer = 1.15 -- 708
			onShake(0.36) -- 709
		elseif kind == "brick" then -- 709
			onShake(0.18) -- 711
		end -- 711
	end -- 711
	self.prevBottleLandT = p.bottleLandT -- 714
	if self.basin == nil then -- 714
		self.basin = mountModel(self.container, PATH_BASIN) -- 718
	end -- 718
	local basinX = (p.room.basinX ~= nil and p.room.basinX or p.ox + 548) / 100 -- 720
	self.basin.visible = true -- 721
	self.basin.position = Vec3(basinX, ____exports.BASIN_BASE_HEIGHT / 100, -____exports.BASIN_DEPTH / 100) -- 722
	if self.basinShakeTimer > 0 then -- 722
		self.basinShakeTimer = math.max(0, self.basinShakeTimer - dt) -- 724
		local amp = self.basinShakeTimer / 1.15 -- 725
		local wobble = amp * amp -- 726
		self.basin.angles = Vec3( -- 727
			math.sin(self.time * 48) * 14 * wobble, -- 728
			math.sin(self.time * 24) * 6 * wobble, -- 729
			math.cos(self.time * 42) * 16 * wobble -- 730
		) -- 730
	else -- 730
		self.basin.angles = Vec3(0, 0, 0) -- 733
	end -- 733
	if p.room.scavenger ~= nil then -- 733
		if self.scav == nil then -- 733
			self.scav = self:registerAnimated(mountModel(self.container, PATH_SCAV)) -- 739
		end -- 739
		self.scav.visible = true -- 741
		self.scav.position = Vec3(p.scavX / 100, p.room.scavenger.y / 100, -p.scavDepth / 100) -- 742
		if simSteps > 0 then -- 742
			local dx = p.scavX - self.prevScavX -- 745
			local dDepth = p.scavDepth - self.prevScavDepth -- 746
			self.prevScavX = p.scavX -- 747
			self.prevScavDepth = p.scavDepth -- 748
			local stepMove = math.sqrt(dx * dx + dDepth * dDepth) -- 749
			local simDt = simSteps * (1 / 60) -- 750
			local measured = stepMove / math.max(1 / 60, simDt) -- 751
			local backend = math.sqrt(p.scavVx * p.scavVx + p.scavDepthSpeed * p.scavDepthSpeed) -- 752
			if measured > 280 then -- 752
				self.scavSpeed = 0 -- 754
				self.scavMoving = false -- 755
			else -- 755
				local raw = math.min(backend, measured * 1.25 + 6) -- 757
				self.scavSpeed = self.scavSpeed + (raw - self.scavSpeed) * math.min(1, simDt * 18) -- 758
				if self.scavSpeed > 8 then -- 758
					self.scavMoving = true -- 760
				elseif self.scavSpeed < 3 then -- 760
					self.scavMoving = false -- 762
				end -- 762
			end -- 762
		end -- 762
		local targetYaw = p.scavDir >= 0 and 80 or -80 -- 767
		if p.scavState == "chase" then -- 767
			local vx = p.player.x - p.scavX -- 769
			local vz = -(p.player.depth - p.scavDepth) -- 770
			if vx * vx + vz * vz > 1 then -- 770
				targetYaw = wrapYawDeg(math.atan(vx, vz) * (180 / math.pi)) -- 772
			end -- 772
		elseif p.scavState == "turn" or p.scavState == "walk" then -- 772
			local vx = p.scavTargetX - p.scavX -- 775
			local vz = -(p.scavTargetDepth - p.scavDepth) -- 776
			if vx * vx + vz * vz > 1 then -- 776
				targetYaw = wrapYawDeg(math.atan(vx, vz) * (180 / math.pi)) -- 778
			end -- 778
		elseif self.scavMoving and p.scavVx * p.scavVx + p.scavDepthSpeed * p.scavDepthSpeed > 4 then -- 778
			targetYaw = wrapYawDeg(math.atan(p.scavVx, -p.scavDepthSpeed) * (180 / math.pi)) -- 781
		end -- 781
		self.scavYaw = wrapYawDeg(self.scavYaw + shortestYawDelta(self.scavYaw, targetYaw) * math.min(1, dt * 10)) -- 783
		self.scav.angles = Vec3(0, self.scavYaw, 0) -- 784
		local nextAnim = "idle" -- 786
		if p.scavState == "chase" then -- 786
			nextAnim = self.scavMoving and "chase" or "turn" -- 788
		elseif p.scavState == "turn" then -- 788
			nextAnim = "turn" -- 790
		elseif self.scavMoving and (p.scavState == "walk" or p.scavState == "back" or p.scavState == "patrol") then -- 790
			nextAnim = "walk" -- 792
		else -- 792
			nextAnim = "idle" -- 794
		end -- 794
		if self.scavAnim ~= nextAnim then -- 794
			self.scavAnim = nextAnim -- 797
			self.scav:play(nextAnim, true) -- 798
		end -- 798
		local alert = p.scavState == "chase" or p.scavState == "turn" -- 802
		local coneCol = alert and Color(188, 72, 54, 48) or Color(128, 152, 184, 26) -- 803
		local edgeCol = alert and Color(214, 96, 68, 86) or Color(156, 182, 212, 48) -- 804
		local sx = p.scavX -- 805
		local sy = -p.scavDepth -- 806
		local rad = self.scavYaw * (math.pi / 180) -- 807
		local fx = math.sin(rad) -- 808
		local fy = math.cos(rad) -- 809
		local px = -fy -- 810
		local py = fx -- 811
		local coneLen = alert and 115 or 88 -- 812
		local halfSpread = 34 -- 813
		groundFx:drawPolygon( -- 814
			{ -- 814
				Vec2(sx, sy), -- 815
				Vec2(sx + fx * coneLen + px * halfSpread, sy + fy * coneLen + py * halfSpread), -- 816
				Vec2(sx + fx * coneLen - px * halfSpread, sy + fy * coneLen - py * halfSpread) -- 817
			}, -- 817
			coneCol, -- 818
			0.8, -- 818
			edgeCol -- 818
		) -- 818
	end -- 818
	if dt > 0 and p.passed then -- 818
		self.culvertMistTimer = self.culvertMistTimer + dt -- 823
		if self.culvertMistTimer >= 0.36 then -- 823
			self.culvertMistTimer = 0 -- 825
			local mx = ox + 5.75 + self.time * 0.37 % 0.5 -- 826
			vfx:spawnWisp( -- 827
				mx, -- 827
				0.08, -- 827
				-0.45, -- 827
				0.01, -- 827
				0.14, -- 827
				0.06, -- 827
				0.72, -- 827
				148, -- 827
				198, -- 827
				224, -- 827
				1.35 -- 827
			) -- 827
		end -- 827
	end -- 827
end -- 648
function Xiaoman3DEntities.prototype.updateForest(self, p, dt, simSteps, glow, groundFx, vfx) -- 834
	local ox = p.ox / 100 -- 842
	local creekDawn = smoothstep(p.ox + 1140, p.ox + 1450, p.player.x) -- 845
	self.moonLight.color = Color3( -- 846
		math.floor(lerp(120, 166, creekDawn) + 0.5), -- 847
		math.floor(lerp(164, 178, creekDawn) + 0.5), -- 848
		math.floor(lerp(198, 212, creekDawn) + 0.5) -- 849
	) -- 849
	self.moonLight.intensity = lerp(1.52, 1.74, creekDawn) -- 851
	self.moonLight.angles = Vec3(-46, -24, 0) -- 852
	self.fillLight.color = Color3( -- 853
		math.floor(lerp(52, 82, creekDawn) + 0.5), -- 854
		math.floor(lerp(76, 94, creekDawn) + 0.5), -- 855
		math.floor(lerp(96, 116, creekDawn) + 0.5) -- 856
	) -- 856
	self.fillLight.intensity = lerp(0.46, 0.64, creekDawn) -- 858
	local flick = 0.9 + math.sin(self.time * 3.6) * 0.06 + math.cos(self.time * 6.1) * 0.04 -- 861
	self.roomLightA.color = Color3(255, 198, 112) -- 862
	self.roomLightA.intensity = 3 * flick -- 863
	self.roomLightA.range = 5.8 -- 864
	self.roomLightA.position = Vec3(ox + 12.24, 0.72, -0.62) -- 865
	self.roomLightB.color = Color3(154, 194, 224) -- 868
	self.roomLightB.intensity = 1.35 -- 869
	self.roomLightB.range = 6.2 -- 870
	self.roomLightB.position = Vec3(ox + 7.45, 1.85, 0.65) -- 871
	if self.dog == nil then -- 871
		self.dog = self:registerAnimated(mountModel(self.container, PATH_DOG)) -- 875
	end -- 875
	self.dog.visible = true -- 877
	self.dog.position = Vec3(p.dogX / 100, 0, -p.dogDepth / 100) -- 878
	if simSteps > 0 then -- 878
		local ddx = p.dogX - self.prevDogX -- 881
		local ddDepth = p.dogDepth - self.prevDogDepth -- 882
		self.prevDogX = p.dogX -- 883
		self.prevDogDepth = p.dogDepth -- 884
		local dogMove = math.sqrt(ddx * ddx + ddDepth * ddDepth) -- 885
		local simDt = simSteps * (1 / 60) -- 886
		local measured = dogMove / math.max(1 / 60, simDt) -- 887
		local backend = math.sqrt(p.dogVx * p.dogVx + p.dogDepthSpeed * p.dogDepthSpeed) -- 888
		if measured > 340 then -- 888
			self.dogSpeed = 0 -- 890
			self.dogMoving = false -- 891
		else -- 891
			local raw = math.min(backend, measured * 1.25 + 6) -- 893
			self.dogSpeed = self.dogSpeed + (raw - self.dogSpeed) * math.min(1, simDt * 18) -- 894
			if self.dogSpeed > 8 then -- 894
				self.dogMoving = true -- 896
			elseif self.dogSpeed < 3 then -- 896
				self.dogMoving = false -- 898
			end -- 898
		end -- 898
	end -- 898
	local targetDogYaw = self.dogYaw >= 0 and 84 or -84 -- 903
	if p.dogState == "chase" or p.dogState == "ear" then -- 903
		local vx = p.player.x - p.dogX -- 905
		local vz = -(p.player.depth - p.dogDepth) -- 906
		if vx * vx + vz * vz > 1 then -- 906
			targetDogYaw = wrapYawDeg(math.atan(vx, vz) * (180 / math.pi)) -- 908
		end -- 908
	elseif self.dogMoving and p.dogVx * p.dogVx + p.dogDepthSpeed * p.dogDepthSpeed > 4 then -- 908
		targetDogYaw = wrapYawDeg(math.atan(p.dogVx, -p.dogDepthSpeed) * (180 / math.pi)) -- 911
	end -- 911
	self.dogYaw = wrapYawDeg(self.dogYaw + shortestYawDelta(self.dogYaw, targetDogYaw) * math.min(1, dt * 12)) -- 913
	self.dog.angles = Vec3(0, self.dogYaw, 0) -- 914
	local nextDogAnim = "walk" -- 916
	if p.dogState == "ear" then -- 916
		nextDogAnim = "ear" -- 918
	elseif p.dogState == "chase" then -- 918
		nextDogAnim = self.dogMoving and "chase" or "ear" -- 920
	elseif p.dogState == "sniff" then -- 920
		nextDogAnim = "sniff" -- 922
	elseif self.dogMoving then -- 922
		nextDogAnim = "walk" -- 924
	else -- 924
		nextDogAnim = "idle" -- 926
	end -- 926
	if self.dogAnim ~= nextDogAnim then -- 926
		self.dogAnim = nextDogAnim -- 929
		self.dog:play(nextDogAnim, true) -- 930
	end -- 930
	if #self.grasses == 0 then -- 930
		local gIdx = 0 -- 935
		do -- 935
			gIdx = 0 -- 936
			while gIdx < #FOREST_GRASS_CLUMPS do -- 936
				local ____self_grasses_5 = self.grasses -- 936
				____self_grasses_5[#____self_grasses_5 + 1] = mountModel(self.container, PATH_GRASS) -- 937
				gIdx = gIdx + 1 -- 936
			end -- 936
		end -- 936
	end -- 936
	local playerLx = p.player.x - p.ox -- 940
	local activeBushZone = -1 -- 941
	local zi = 0 -- 942
	do -- 942
		zi = 0 -- 943
		while zi < #FOREST_BUSH_ZONES do -- 943
			local bz = FOREST_BUSH_ZONES[zi + 1] -- 944
			local insideZone = playerLx >= bz.x0 and playerLx <= bz.x1 and p.player.depth >= bz.depth.min and p.player.depth <= bz.depth.max and p.player.y <= 14 -- 945
			if insideZone then -- 945
				activeBushZone = zi -- 948
			end -- 948
			local cx = p.ox + (bz.x0 + bz.x1) * 0.5 -- 950
			local cy = -(bz.depth.min + bz.depth.max) * 0.5 -- 951
			local rx = (bz.x1 - bz.x0) * 0.54 -- 952
			local ry = (bz.depth.max - bz.depth.min) * 0.48 -- 953
			local shelteredHere = insideZone and p.inBrushCover -- 954
			groundFx:drawEllipse( -- 955
				Vec2(cx, cy), -- 956
				rx + (shelteredHere and 4 or 2), -- 957
				ry + (shelteredHere and 4 or 2), -- 958
				shelteredHere and Color(124, 198, 160, 120) or Color(76, 132, 104, 58) -- 959
			) -- 959
			groundFx:drawEllipse( -- 961
				Vec2(cx, cy), -- 962
				rx, -- 963
				ry, -- 964
				shelteredHere and Color(48, 96, 74, 132) or Color(30, 62, 48, 98) -- 965
			) -- 965
			zi = zi + 1 -- 943
		end -- 943
	end -- 943
	local movingInBush = activeBushZone >= 0 and (math.abs(p.player.vx) > 8 or math.abs(p.player.depthSpeed) > 8) -- 968
	if dt > 0 then -- 968
		if activeBushZone >= 0 and activeBushZone ~= self.prevBushZone then -- 968
			vfx:spawnBushLeaves(p.player.x, p.player.y, p.player.depth) -- 971
			self.bushLeafTimer = 0 -- 972
		elseif movingInBush then -- 972
			self.bushLeafTimer = self.bushLeafTimer + dt -- 974
			if self.bushLeafTimer >= 0.42 then -- 974
				self.bushLeafTimer = 0 -- 976
				vfx:spawnBushLeaves(p.player.x, p.player.y, p.player.depth) -- 977
			end -- 977
		else -- 977
			self.bushLeafTimer = 0 -- 980
		end -- 980
	end -- 980
	self.prevBushZone = activeBushZone -- 983
	local gi = 0 -- 985
	do -- 985
		gi = 0 -- 986
		while gi < #FOREST_GRASS_CLUMPS do -- 986
			local c = FOREST_GRASS_CLUMPS[gi + 1] -- 987
			local distToPlayer = math.abs(playerLx - c.x) + math.abs(-p.player.depth / 100 - c.z) * 100 -- 988
			local rustle = c.zoneIdx >= 0 and c.zoneIdx == activeBushZone and distToPlayer < 85 and math.sin(self.time * 11.5 + gi * 1.7) * (movingInBush and 6.8 or 3.2) or 0 -- 989
			local sway = math.sin(self.time * 1.8 + gi * 1.1) * 2.4 + rustle -- 992
			local clump = self.grasses[gi + 1] -- 993
			clump.visible = true -- 994
			clump.position = Vec3(ox + c.x / 100, 0, c.z) -- 995
			clump.angles = Vec3(0, c.yaw, sway) -- 996
			clump.scale = Vec3(c.scaleX, c.scaleY, 1) -- 997
			gi = gi + 1 -- 986
		end -- 986
	end -- 986
	if #self.twigs == 0 then -- 986
		local ti = 0 -- 1002
		do -- 1002
			ti = 0 -- 1003
			while ti < #TWIG_OFFSETS do -- 1003
				local ____self_twigs_6 = self.twigs -- 1003
				____self_twigs_6[#____self_twigs_6 + 1] = mountModel(self.container, PATH_TWIG) -- 1004
				ti = ti + 1 -- 1003
			end -- 1003
		end -- 1003
	end -- 1003
	local curTwig = -1 -- 1007
	local ti = 0 -- 1008
	do -- 1008
		ti = 0 -- 1009
		while ti < #TWIG_OFFSETS do -- 1009
			local tx = p.ox + TWIG_OFFSETS[ti + 1] -- 1010
			local m = self.twigs[ti + 1] -- 1011
			m.visible = true -- 1012
			m.position = Vec3(tx / 100, 0.005, 0.06) -- 1013
			m.angles = Vec3(0, ti * 35, 0) -- 1014
			if not p.player.crouch and p.player.y <= 8 and math.abs(p.player.x - tx) <= 18 and math.abs(p.player.depth + 6) <= 24 and (math.abs(p.player.vx) > 10 or math.abs(p.player.depthSpeed) > 10) then -- 1014
				curTwig = ti -- 1018
			end -- 1018
			ti = ti + 1 -- 1009
		end -- 1009
	end -- 1009
	if curTwig >= 0 and curTwig ~= self.lastSnappedTwig then -- 1009
		local tx = p.ox + TWIG_OFFSETS[curTwig + 1] -- 1022
		vfx:spawnWoodSplinters(tx, 4, p.player.depth) -- 1023
	end -- 1023
	self.lastSnappedTwig = curTwig -- 1025
	if self.creekLantern == nil then -- 1025
		self.creekLantern = mountModel(self.container, PATH_LANTERN) -- 1029
	end -- 1029
	self.creekLantern.visible = true -- 1031
	self.creekLantern.position = Vec3(ox + 12.24, 0.48, -0.74) -- 1032
	self.creekLantern.angles = Vec3( -- 1033
		0, -- 1033
		0, -- 1033
		math.sin(self.time * 1.6) * 2.8 -- 1033
	) -- 1033
	local lampX = p.ox + 1224 -- 1035
	local ri = 0 -- 1036
	do -- 1036
		ri = 0 -- 1037
		while ri < 4 do -- 1037
			local phase = self.time * 2.1 + ri * 1.3 -- 1038
			local sx = math.sin(phase) * (4 + ri * 2.5) -- 1039
			local w = 22 - ri * 3.5 -- 1040
			local a = math.floor(135 - ri * 26 + 0.5) -- 1041
			groundFx:drawEllipse( -- 1042
				Vec2(lampX + sx, -26 + ri * 14), -- 1042
				w, -- 1042
				2.2, -- 1042
				Color(246, 214, 146, a) -- 1042
			) -- 1042
			ri = ri + 1 -- 1037
		end -- 1037
	end -- 1037
	glow:drawEllipse( -- 1044
		Vec2( -- 1044
			lampX + math.sin(self.time * 1.7) * 3, -- 1044
			2 -- 1044
		), -- 1044
		20, -- 1044
		2.6, -- 1044
		Color(242, 214, 148, 128) -- 1044
	) -- 1044
	if self.boughL == nil then -- 1044
		self.boughL = mountModel(self.container, PATH_BOUGH) -- 1048
		self.boughR = mountModel(self.container, PATH_BOUGH) -- 1049
	end -- 1049
	local targetReveal = smoothstep(p.ox + 1310, p.ox + 1435, p.player.x) -- 1051
	self.creekReveal = self.creekReveal + (targetReveal - self.creekReveal) * math.min(1, dt * 4.5) -- 1052
	local swayB = math.sin(self.time * 1.4) * 1.8 -- 1053
	self.boughL.visible = true -- 1054
	self.boughL.position = Vec3(ox + 12.7, 1.62 + self.creekReveal * 0.14, -1.32) -- 1055
	self.boughL.angles = Vec3(0, 8 + self.creekReveal * 58, -4 + self.creekReveal * 26 + swayB) -- 1056
	self.boughL.scale = Vec3(1.18, 1, 1) -- 1057
	if self.boughR ~= nil then -- 1057
		self.boughR.visible = true -- 1060
		self.boughR.position = Vec3(ox + 15.7, 1.58 + self.creekReveal * 0.14, -1.32) -- 1061
		self.boughR.angles = Vec3(0, 172 - self.creekReveal * 58, 4 - self.creekReveal * 26 - swayB) -- 1062
		self.boughR.scale = Vec3(1.18, 1, 1) -- 1063
	end -- 1063
end -- 834
function Xiaoman3DEntities.prototype.getDebugState(self) -- 1067
	return { -- 1068
		room = self.lastRoom, -- 1069
		doorOpenFrac = self.lastTowerState.doorOpenFrac, -- 1070
		basinShakeTimer = self.basinShakeTimer, -- 1071
		creekReveal = self.creekReveal, -- 1072
		scavAnim = self.scavAnim, -- 1073
		dogAnim = self.dogAnim, -- 1074
		guardAnim = self.lastTowerState.guardAnim, -- 1075
		cartAnim = self.cartAnim, -- 1076
		activeRings = self.vfxRef ~= nil and self.vfxRef:getActiveRingCount() or 0, -- 1077
		latchLiftFrac = self.latchLiftFrac, -- 1078
		gateDoorCloseFrac = self.gateDoorCloseFrac, -- 1079
		tower = self.lastTowerState -- 1080
	} -- 1080
end -- 1067
return ____exports -- 1067