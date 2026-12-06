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
local XIAOMAN_WORLD = ____rooms.XIAOMAN_WORLD -- 18
local XIAOMAN_WORLD_BUSH_ZONES = ____rooms.XIAOMAN_WORLD_BUSH_ZONES -- 18
local XIAOMAN_WORLD_TWIG_XS = ____rooms.XIAOMAN_WORLD_TWIG_XS -- 18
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
		if p.room.key == "tower" or p.room.key == "xiaoman_journey" then -- 364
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
	elseif p.room.key == "xiaoman_journey" then -- 383
		if camEyeX >= 40.5 then -- 383
			self.distantTower.visible = false -- 386
		else -- 386
			local fadeScale = 1 - smoothstep(35.5, 40.5, camEyeX) -- 388
			self.distantTower.visible = fadeScale > 0.04 -- 389
			self.distantTower.position = Vec3( -- 390
				camEyeX + 8.85, -- 390
				0.52, -- 390
				math.min(0, camEyeZ * 0.15) - 13.4 -- 390
			) -- 390
			self.distantTower.angles = Vec3(0, -20, 0) -- 391
			self.distantTower.scale = Vec3(fadeScale, fadeScale, fadeScale) -- 392
		end -- 392
	elseif p.room.key == "forest" then -- 392
		self.distantTower.visible = true -- 395
		self.distantTower.position = Vec3(p.ox / 100 + 16.15, -0.15, -12.2) -- 396
		self.distantTower.angles = Vec3(0, -14, 0) -- 397
		self.distantTower.scale = Vec3(1.12, 1.12, 1.12) -- 398
	else -- 398
		self.distantTower.visible = true -- 400
		self.distantTower.position = Vec3( -- 401
			camEyeX + 5.85, -- 401
			0.55, -- 401
			math.min(0, camEyeZ * 0.15) - 13.4 -- 401
		) -- 401
		self.distantTower.angles = Vec3(0, -22, 0) -- 402
		self.distantTower.scale = Vec3(1, 1, 1) -- 403
	end -- 403
	local simSteps = self.lastSimTick < 0 and 0 or math.max(0, p.ticks - self.lastSimTick) -- 406
	self.lastSimTick = p.ticks -- 407
	if p.room.key == "xiaoman_journey" then -- 407
		self:updateXiaomanJourney( -- 410
			p, -- 410
			safeDt, -- 410
			simSteps, -- 410
			camEyeX, -- 410
			glow, -- 410
			groundFx, -- 410
			vfx, -- 410
			cue, -- 410
			onShake -- 410
		) -- 410
	elseif p.room.key == "gate" or p.room.key == "city_night" then -- 410
		self:updateGate( -- 412
			p, -- 412
			safeDt, -- 412
			vfx, -- 412
			cue, -- 412
			onShake -- 412
		) -- 412
	elseif p.room.key == "outside" then -- 412
		self:updateOutside( -- 414
			p, -- 414
			safeDt, -- 414
			vfx, -- 414
			cue, -- 414
			onShake -- 414
		) -- 414
	elseif p.room.key == "village" then -- 414
		self:updateVillage( -- 416
			p, -- 416
			safeDt, -- 416
			simSteps, -- 416
			groundFx, -- 416
			vfx, -- 416
			onShake -- 416
		) -- 416
	elseif p.room.key == "forest" then -- 416
		self:updateForest( -- 418
			p, -- 418
			safeDt, -- 418
			simSteps, -- 418
			glow, -- 418
			groundFx, -- 418
			vfx -- 418
		) -- 418
	elseif p.room.key == "tower" then -- 418
		self.lastTowerState = self.towerCtrl:update( -- 420
			p, -- 421
			safeDt, -- 422
			cue.tower.seqElapsed, -- 423
			self.moonLight, -- 424
			self.fillLight, -- 425
			self.roomLightA, -- 426
			self.roomLightB, -- 427
			vfx, -- 428
			onShake -- 429
		) -- 429
	end -- 429
end -- 322
function Xiaoman3DEntities.prototype.updateXiaomanJourney(self, p, dt, simSteps, camEyeX, glow, groundFx, vfx, cue, onShake) -- 436
	local memW = math.sin(clamp01(cue.outside.clothMemoryT) * math.pi) -- 447
	local pulse = 0.92 + math.sin(self.time * 2.4) * 0.08 -- 448
	local flick = 0.9 + math.sin(self.time * 3.6) * 0.06 + math.cos(self.time * 6.1) * 0.04 -- 449
	local showGate = camEyeX < 18 -- 452
	if showGate then -- 452
		if self.gateDoor == nil then -- 452
			self.gateDoor = mountModel(self.container, PATH_GATE_DOOR) -- 454
		end -- 454
		self.gateDoor.visible = true -- 455
		self.gateDoor.position = Vec3(XIAOMAN_WORLD.gateDoorX / 100 + 0.04, 0, -0.5) -- 456
		self.gateDoor.angles = Vec3(0, 0, 0) -- 457
		self.gateDoorCloseFrac = 1 -- 458
		if self.gateCloth == nil then -- 458
			self.gateCloth = self:registerAnimated(mountModel(self.container, PATH_GATE_CLOTH)) -- 461
		end -- 461
		self.gateCloth.visible = true -- 463
		self.gateCloth.position = Vec3(XIAOMAN_WORLD.gateClothX / 100, 0.64, -0.34) -- 464
		self.gateCloth.angles = Vec3(0, 12, 0) -- 465
		if not self.gateClothPlaying then -- 465
			self.gateClothPlaying = true -- 467
			self.gateCloth:play("flutter", true) -- 468
		end -- 468
		self.gateCloth.speed = 1.15 -- 470
	else -- 470
		if self.gateDoor ~= nil then -- 470
			self.gateDoor.visible = false -- 472
		end -- 472
		if self.gateCloth ~= nil then -- 472
			self.gateCloth.visible = false -- 473
		end -- 473
	end -- 473
	local showOutside = camEyeX < 26 -- 477
	if showOutside then -- 477
		if dt > 0 and memW > 0.25 then -- 477
			self.clothWispTimer = self.clothWispTimer + dt -- 480
			if self.clothWispTimer >= 0.14 then -- 480
				self.clothWispTimer = 0 -- 482
				local cx = p.cartAxle / 100 - 0.26 -- 483
				local cy = (p.room.cart.baseY + 26) / 100 -- 484
				vfx:spawnWisp( -- 485
					cx + math.sin(self.time * 7) * 0.08, -- 485
					cy, -- 485
					0.06, -- 485
					0.02, -- 485
					0.16, -- 485
					0.02, -- 485
					0.44, -- 485
					255, -- 485
					206, -- 485
					124, -- 485
					0.85 -- 485
				) -- 485
			end -- 485
		end -- 485
		local c = p.room.cart -- 488
		if c.bodyW > 0 then -- 488
			if self.cart == nil then -- 488
				self.cart = self:registerAnimated(mountModel(self.container, PATH_CART)) -- 490
			end -- 490
			self.cart.visible = true -- 491
			self.cart.position = Vec3(p.cartAxle / 100, c.baseY / 100, -(c.depth or 0) / 100) -- 492
			self.cart.angles = Vec3(0, 0, 0) -- 493
			local rolling = math.abs(p.cartAxle - self.prevCartAxle) > 0.04 -- 494
			self.prevCartAxle = p.cartAxle -- 495
			local nextAnim = rolling and "roll" or "idle" -- 496
			if self.cartAnim ~= nextAnim then -- 496
				self.cartAnim = nextAnim -- 498
				self.cart:play(nextAnim, true) -- 499
			end -- 499
			self.cart.speed = rolling and 1.15 or 0.75 -- 501
		end -- 501
		local latchBounds = p:cartLatchBounds() -- 503
		if self.latch == nil then -- 503
			self.latch = mountModel(self.container, PATH_LATCH) -- 504
		end -- 504
		if latchBounds ~= nil then -- 504
			self.latchLastX = latchBounds.x + latchBounds.width * 0.5 -- 506
			self.latchLastY = latchBounds.y -- 507
			self.latchLastW = latchBounds.width -- 508
			self.latchLiftFrac = 0 -- 509
			self.latch.visible = true -- 510
			self.latch.position = Vec3(self.latchLastX / 100, self.latchLastY / 100, 0.18) -- 511
			self.latch.scale = Vec3( -- 512
				math.max(0.7, self.latchLastW / 48), -- 512
				1, -- 512
				1.35 -- 512
			) -- 512
		elseif self.latchLiftFrac < 1 then -- 512
			local justDocked = self.latchLiftFrac == 0 -- 514
			if justDocked then -- 514
				onShake(0.28) -- 516
				vfx:spawnWoodSplinters(self.latchLastX, self.latchLastY + 34, 0) -- 517
			end -- 517
			if dt > 0 then -- 517
				self.latchLiftFrac = math.min(1, self.latchLiftFrac + dt * 1.65) -- 519
			end -- 519
			local eased = smoothstep(0, 1, self.latchLiftFrac) -- 520
			self.latch.visible = self.latchLiftFrac < 0.98 -- 521
			self.latch.position = Vec3(self.latchLastX / 100, self.latchLastY / 100 + eased * 0.46, 0.18) -- 522
			self.latch.scale = Vec3( -- 523
				math.max(0.7, self.latchLastW / 48), -- 523
				math.max(0.05, 1 - eased * 0.65), -- 523
				1.35 -- 523
			) -- 523
		else -- 523
			self.latch.visible = false -- 525
		end -- 525
		if self.outsideLantern == nil then -- 525
			self.outsideLantern = mountModel(self.container, PATH_LANTERN) -- 527
		end -- 527
		self.outsideLantern.visible = true -- 528
		self.outsideLantern.position = Vec3(XIAOMAN_WORLD.outsideLanternX / 100, 1.48, -0.95) -- 529
		self.outsideLantern.angles = Vec3( -- 530
			0, -- 530
			0, -- 530
			math.sin(self.time * 1.9) * 3.5 -- 530
		) -- 530
	else -- 530
		if self.cart ~= nil then -- 530
			self.cart.visible = false -- 532
		end -- 532
		if self.latch ~= nil then -- 532
			self.latch.visible = false -- 533
		end -- 533
		if self.outsideLantern ~= nil then -- 533
			self.outsideLantern.visible = false -- 534
		end -- 534
	end -- 534
	local showVillage = camEyeX >= 10 and camEyeX <= 39 -- 538
	if showVillage then -- 538
		if self.shelfBottle == nil then -- 538
			self.shelfBottle = mountModel(self.container, PATH_BOTTLE) -- 540
		end -- 540
		local showShelf = p:bottleOnShelf() -- 541
		self.shelfBottle.visible = showShelf -- 542
		if showShelf and p.room.bottle ~= nil then -- 542
			self.shelfBottle.position = Vec3(p.room.bottle.x / 100, p.room.bottle.y / 100, 0) -- 544
		end -- 544
		if self.airBottle == nil then -- 544
			self.airBottle = mountModel(self.container, PATH_BOTTLE) -- 546
		end -- 546
		if p.bottleFly ~= nil then -- 546
			self.airBottle.visible = true -- 548
			local prog = clamp01(p.bottleFly.t / BOTTLE_FLY_TIME) -- 549
			local z = -(p.bottleFly.startDepth + (p.bottleFly.target.depth - p.bottleFly.startDepth) * prog) / 100 -- 550
			self.airBottle.position = Vec3(p.bottleFly.x / 100, p.bottleFly.y / 100, z) -- 551
			self.airBottle.angles = Vec3(self.time * 240, 0, -self.time * 540) -- 552
		else -- 552
			self.airBottle.visible = false -- 554
		end -- 554
		if p.bottleLandT > self.prevBottleLandT + 0.1 and p.bottleLandX >= 0 then -- 554
			local kind = p.bottleLandSurface -- 557
			vfx:spawnBottleImpact(p.bottleLandX, p.bottleLandY, p.bottleLandDepth, kind) -- 558
			if kind == "iron" then -- 558
				self.basinShakeTimer = 1.15 -- 560
				onShake(0.36) -- 561
			elseif kind == "brick" then -- 561
				onShake(0.18) -- 563
			end -- 563
		end -- 563
		self.prevBottleLandT = p.bottleLandT -- 566
		if self.basin == nil then -- 566
			self.basin = mountModel(self.container, PATH_BASIN) -- 568
		end -- 568
		self.basin.visible = true -- 569
		self.basin.position = Vec3(XIAOMAN_WORLD.villageBasinX / 100, ____exports.BASIN_BASE_HEIGHT / 100, -____exports.BASIN_DEPTH / 100) -- 570
		if self.basinShakeTimer > 0 then -- 570
			self.basinShakeTimer = math.max(0, self.basinShakeTimer - dt) -- 572
			local amp = self.basinShakeTimer / 1.15 -- 573
			local wobble = amp * amp -- 574
			self.basin.angles = Vec3( -- 575
				math.sin(self.time * 48) * 14 * wobble, -- 575
				math.sin(self.time * 24) * 6 * wobble, -- 575
				math.cos(self.time * 42) * 16 * wobble -- 575
			) -- 575
		else -- 575
			self.basin.angles = Vec3(0, 0, 0) -- 577
		end -- 577
		if p.room.scavenger ~= nil then -- 577
			if self.scav == nil then -- 577
				self.scav = self:registerAnimated(mountModel(self.container, PATH_SCAV)) -- 581
			end -- 581
			self.scav.visible = true -- 582
			self.scav.position = Vec3(p.scavX / 100, p.room.scavenger.y / 100, -p.scavDepth / 100) -- 583
			if simSteps > 0 then -- 583
				local dx = p.scavX - self.prevScavX -- 585
				local dDepth = p.scavDepth - self.prevScavDepth -- 586
				self.prevScavX = p.scavX -- 587
				self.prevScavDepth = p.scavDepth -- 588
				local simDt = simSteps * (1 / 60) -- 589
				local measured = math.sqrt(dx * dx + dDepth * dDepth) / math.max(1 / 60, simDt) -- 590
				local backend = math.sqrt(p.scavVx * p.scavVx + p.scavDepthSpeed * p.scavDepthSpeed) -- 591
				if measured > 280 then -- 591
					self.scavSpeed = 0 -- 593
					self.scavMoving = false -- 594
				else -- 594
					local raw = math.min(backend, measured * 1.25 + 6) -- 596
					self.scavSpeed = self.scavSpeed + (raw - self.scavSpeed) * math.min(1, simDt * 18) -- 597
					if self.scavSpeed > 8 then -- 597
						self.scavMoving = true -- 598
					elseif self.scavSpeed < 3 then -- 598
						self.scavMoving = false -- 599
					end -- 599
				end -- 599
			end -- 599
			local targetYaw = p.scavDir >= 0 and 80 or -80 -- 602
			if p.scavState == "chase" or p.scavState == "disengage" then -- 602
				local vx = p.player.x - p.scavX -- 604
				local vz = -(p.player.depth - p.scavDepth) -- 605
				if vx * vx + vz * vz > 1 then -- 605
					targetYaw = wrapYawDeg(math.atan(vx, vz) * (180 / math.pi)) -- 606
				end -- 606
			elseif p.scavState == "turn" or p.scavState == "walk" then -- 606
				local vx = p.scavTargetX - p.scavX -- 608
				local vz = -(p.scavTargetDepth - p.scavDepth) -- 609
				if vx * vx + vz * vz > 1 then -- 609
					targetYaw = wrapYawDeg(math.atan(vx, vz) * (180 / math.pi)) -- 610
				end -- 610
			elseif self.scavMoving and p.scavVx * p.scavVx + p.scavDepthSpeed * p.scavDepthSpeed > 4 then -- 610
				targetYaw = wrapYawDeg(math.atan(p.scavVx, -p.scavDepthSpeed) * (180 / math.pi)) -- 612
			end -- 612
			self.scavYaw = wrapYawDeg(self.scavYaw + shortestYawDelta(self.scavYaw, targetYaw) * math.min(1, dt * 10)) -- 614
			self.scav.angles = Vec3(0, self.scavYaw, 0) -- 615
			local nextAnim = "idle" -- 617
			local animSpeed = 1 -- 618
			if p.scavState == "chase" then -- 618
				nextAnim = self.scavMoving and "chase" or "turn" -- 620
				animSpeed = 1.05 -- 621
			elseif p.scavState == "turn" or p.scavState == "disengage" then -- 621
				nextAnim = "turn" -- 623
				animSpeed = p.scavState == "disengage" and 0.85 or 1 -- 624
			elseif self.scavMoving and (p.scavState == "walk" or p.scavState == "back" or p.scavState == "patrol") then -- 624
				nextAnim = "walk" -- 626
				animSpeed = math.max( -- 627
					0.82, -- 627
					math.min(1.55, self.scavSpeed / 48) -- 627
				) -- 627
			end -- 627
			if self.scavAnim ~= nextAnim then -- 627
				self.scavAnim = nextAnim -- 630
				self.scav:play(nextAnim, true) -- 631
			end -- 631
			self.scav.speed = animSpeed -- 633
			if math.abs(p.scavX / 100 - camEyeX) < 9.5 then -- 633
				local alert = p.scavState == "chase" or p.scavState == "turn" or p.scavState == "disengage" -- 636
				local coneCol = alert and Color(188, 72, 54, 48) or Color(128, 152, 184, 26) -- 637
				local edgeCol = alert and Color(214, 96, 68, 86) or Color(156, 182, 212, 48) -- 638
				local sx = p.scavX -- 639
				local sy = -p.scavDepth -- 640
				local rad = self.scavYaw * (math.pi / 180) -- 641
				local fx = math.sin(rad) -- 642
				local fy = math.cos(rad) -- 643
				local pxv = -fy -- 644
				local pyv = fx -- 645
				local coneLen = alert and 115 or 88 -- 646
				local halfSpread = 34 -- 647
				groundFx:drawPolygon( -- 648
					{ -- 648
						Vec2(sx, sy), -- 649
						Vec2(sx + fx * coneLen + pxv * halfSpread, sy + fy * coneLen + pyv * halfSpread), -- 650
						Vec2(sx + fx * coneLen - pxv * halfSpread, sy + fy * coneLen - pyv * halfSpread) -- 651
					}, -- 651
					coneCol, -- 652
					0.8, -- 652
					edgeCol -- 652
				) -- 652
			end -- 652
		end -- 652
		if dt > 0 and math.abs(28 - camEyeX) < 10 then -- 652
			self.culvertMistTimer = self.culvertMistTimer + dt -- 658
			if self.culvertMistTimer >= 0.34 then -- 658
				self.culvertMistTimer = 0 -- 660
				local mx = 27.25 + self.time * 0.48 % 1.65 -- 661
				vfx:spawnWisp( -- 662
					mx, -- 662
					0.08, -- 662
					-0.05 + math.sin(self.time * 1.7) * 0.14, -- 662
					0.04, -- 662
					0.13, -- 662
					0.02, -- 662
					0.7, -- 662
					148, -- 662
					198, -- 662
					224, -- 662
					1.35 -- 662
				) -- 662
			end -- 662
		end -- 662
	else -- 662
		if self.shelfBottle ~= nil then -- 662
			self.shelfBottle.visible = false -- 666
		end -- 666
		if self.airBottle ~= nil then -- 666
			self.airBottle.visible = false -- 667
		end -- 667
		if self.basin ~= nil then -- 667
			self.basin.visible = false -- 668
		end -- 668
		if self.scav ~= nil then -- 668
			self.scav.visible = false -- 669
		end -- 669
	end -- 669
	local showForest = camEyeX >= 22 and camEyeX <= 54 -- 673
	local forOx = XIAOMAN_WORLD.forestOffset / 100 -- 674
	if showForest then -- 674
		if self.dog == nil then -- 674
			self.dog = self:registerAnimated(mountModel(self.container, PATH_DOG)) -- 676
		end -- 676
		self.dog.visible = true -- 677
		local dogGround = 0 -- 678
		for ____, st in ipairs(p.room.stairs) do -- 679
			if st.y0 == st.y1 and st.y0 > 0 and st.y0 <= 32 then -- 679
				local dOk = st.depth == nil or p.dogDepth >= st.depth.min - 18 and p.dogDepth <= st.depth.max + 18 -- 681
				if dOk and p.dogX >= st.x0 - 24 and p.dogX <= st.x1 + 24 then -- 681
					local rampL = p.dogX < st.x0 and math.max(0, (p.dogX - (st.x0 - 24)) / 24) or 1 -- 683
					local rampR = p.dogX > st.x1 and math.max(0, (st.x1 + 24 - p.dogX) / 24) or 1 -- 684
					local gy = st.y0 * math.min(rampL, rampR) -- 685
					if gy > dogGround then -- 685
						dogGround = gy -- 686
					end -- 686
				end -- 686
			end -- 686
		end -- 686
		self.dog.position = Vec3(p.dogX / 100, dogGround / 100, -p.dogDepth / 100) -- 690
		if simSteps > 0 then -- 690
			local ddx = p.dogX - self.prevDogX -- 692
			local ddDepth = p.dogDepth - self.prevDogDepth -- 693
			self.prevDogX = p.dogX -- 694
			self.prevDogDepth = p.dogDepth -- 695
			local simDt = simSteps * (1 / 60) -- 696
			local measured = math.sqrt(ddx * ddx + ddDepth * ddDepth) / math.max(1 / 60, simDt) -- 697
			local backend = math.sqrt(p.dogVx * p.dogVx + p.dogDepthSpeed * p.dogDepthSpeed) -- 698
			if measured > 340 then -- 698
				self.dogSpeed = 0 -- 700
				self.dogMoving = false -- 701
			else -- 701
				local raw = math.min(backend, measured * 1.25 + 6) -- 703
				self.dogSpeed = self.dogSpeed + (raw - self.dogSpeed) * math.min(1, simDt * 18) -- 704
				if self.dogSpeed > 8 then -- 704
					self.dogMoving = true -- 705
				elseif self.dogSpeed < 3 then -- 705
					self.dogMoving = false -- 706
				end -- 706
			end -- 706
		end -- 706
		local targetDogYaw = self.dogYaw >= 0 and 84 or -84 -- 709
		if p.dogState == "chase" or p.dogState == "ear" then -- 709
			local vx = p.player.x - p.dogX -- 711
			local vz = -(p.player.depth - p.dogDepth) -- 712
			if vx * vx + vz * vz > 1 then -- 712
				targetDogYaw = wrapYawDeg(math.atan(vx, vz) * (180 / math.pi)) -- 713
			end -- 713
		elseif self.dogMoving and p.dogVx * p.dogVx + p.dogDepthSpeed * p.dogDepthSpeed > 4 then -- 713
			targetDogYaw = wrapYawDeg(math.atan(p.dogVx, -p.dogDepthSpeed) * (180 / math.pi)) -- 715
		end -- 715
		self.dogYaw = wrapYawDeg(self.dogYaw + shortestYawDelta(self.dogYaw, targetDogYaw) * math.min(1, dt * 12)) -- 717
		self.dog.angles = Vec3(0, self.dogYaw, 0) -- 718
		local nextDogAnim = "walk" -- 720
		local dogAnimSpeed = 1 -- 721
		if p.dogState == "ear" then -- 721
			nextDogAnim = "ear" -- 723
		elseif p.dogState == "chase" then -- 723
			nextDogAnim = self.dogMoving and "chase" or "ear" -- 725
			dogAnimSpeed = 1.15 -- 726
		elseif p.dogState == "sniff" then -- 726
			nextDogAnim = "sniff" -- 728
		elseif p.dogState == "back" and self.dogMoving then -- 728
			if self.dogSpeed > 62 then -- 728
				nextDogAnim = "chase" -- 732
				dogAnimSpeed = math.max( -- 733
					0.75, -- 733
					math.min(1.12, self.dogSpeed / 76) -- 733
				) -- 733
			else -- 733
				nextDogAnim = "walk" -- 735
				dogAnimSpeed = math.max( -- 736
					0.82, -- 736
					math.min(1.25, self.dogSpeed / 54) -- 736
				) -- 736
			end -- 736
		elseif self.dogMoving then -- 736
			nextDogAnim = "walk" -- 739
			dogAnimSpeed = math.max( -- 740
				0.8, -- 740
				math.min(1.15, self.dogSpeed / 56) -- 740
			) -- 740
		else -- 740
			nextDogAnim = "idle" -- 742
		end -- 742
		if self.dogAnim ~= nextDogAnim then -- 742
			self.dogAnim = nextDogAnim -- 745
			self.dog:play(nextDogAnim, true) -- 746
		end -- 746
		self.dog.speed = dogAnimSpeed -- 748
		if #self.grasses == 0 then -- 748
			local gIdx = 0 -- 751
			do -- 751
				gIdx = 0 -- 752
				while gIdx < #FOREST_GRASS_CLUMPS do -- 752
					local ____self_grasses_1 = self.grasses -- 752
					____self_grasses_1[#____self_grasses_1 + 1] = mountModel(self.container, PATH_GRASS) -- 753
					gIdx = gIdx + 1 -- 752
				end -- 752
			end -- 752
		end -- 752
		local playerLx = p.player.x - XIAOMAN_WORLD.forestOffset -- 756
		local activeBushZone = -1 -- 757
		local zi = 0 -- 758
		do -- 758
			zi = 0 -- 759
			while zi < #XIAOMAN_WORLD_BUSH_ZONES do -- 759
				local bz = XIAOMAN_WORLD_BUSH_ZONES[zi + 1] -- 760
				local insideZone = p.player.x >= bz.x0 and p.player.x <= bz.x1 and p.player.depth >= bz.depth.min and p.player.depth <= bz.depth.max and p.player.y <= 14 -- 761
				if insideZone then -- 761
					activeBushZone = zi -- 763
				end -- 763
				local cx = (bz.x0 + bz.x1) * 0.5 -- 764
				if math.abs(cx / 100 - camEyeX) < 9.5 then -- 764
					local cy = -(bz.depth.min + bz.depth.max) * 0.5 -- 766
					local rx = (bz.x1 - bz.x0) * 0.54 -- 767
					local ry = (bz.depth.max - bz.depth.min) * 0.48 -- 768
					local shelteredHere = insideZone and p.inBrushCover -- 769
					groundFx:drawEllipse( -- 770
						Vec2(cx, cy), -- 770
						rx + (shelteredHere and 4 or 2), -- 770
						ry + (shelteredHere and 4 or 2), -- 770
						shelteredHere and Color(124, 198, 160, 120) or Color(76, 132, 104, 58) -- 770
					) -- 770
					groundFx:drawEllipse( -- 771
						Vec2(cx, cy), -- 771
						rx, -- 771
						ry, -- 771
						shelteredHere and Color(48, 96, 74, 132) or Color(30, 62, 48, 98) -- 771
					) -- 771
				end -- 771
				zi = zi + 1 -- 759
			end -- 759
		end -- 759
		local movingInBush = activeBushZone >= 0 and (math.abs(p.player.vx) > 8 or math.abs(p.player.depthSpeed) > 8) -- 774
		if dt > 0 then -- 774
			if activeBushZone >= 0 and activeBushZone ~= self.prevBushZone then -- 774
				vfx:spawnBushLeaves(p.player.x, p.player.y, p.player.depth) -- 777
				self.bushLeafTimer = 0 -- 778
			elseif movingInBush then -- 778
				self.bushLeafTimer = self.bushLeafTimer + dt -- 780
				if self.bushLeafTimer >= 0.42 then -- 780
					self.bushLeafTimer = 0 -- 782
					vfx:spawnBushLeaves(p.player.x, p.player.y, p.player.depth) -- 783
				end -- 783
			else -- 783
				self.bushLeafTimer = 0 -- 786
			end -- 786
		end -- 786
		self.prevBushZone = activeBushZone -- 789
		local gi = 0 -- 791
		do -- 791
			gi = 0 -- 792
			while gi < #FOREST_GRASS_CLUMPS do -- 792
				do -- 792
					local c = FOREST_GRASS_CLUMPS[gi + 1] -- 793
					local worldX = forOx + c.x / 100 -- 794
					local clump = self.grasses[gi + 1] -- 795
					if math.abs(worldX - camEyeX) > 15 then -- 795
						clump.visible = false -- 797
						goto __continue164 -- 798
					end -- 798
					local distToPlayer = math.abs(playerLx - c.x) + math.abs(-p.player.depth / 100 - c.z) * 100 -- 800
					local rustle = c.zoneIdx >= 0 and c.zoneIdx == activeBushZone and distToPlayer < 85 and math.sin(self.time * 11.5 + gi * 1.7) * (movingInBush and 6.8 or 3.2) or 0 -- 801
					local sway = math.sin(self.time * 1.8 + gi * 1.1) * 2.4 + rustle -- 804
					clump.visible = true -- 805
					clump.position = Vec3(worldX, 0, c.z) -- 806
					clump.angles = Vec3(0, c.yaw, sway) -- 807
					clump.scale = Vec3(c.scaleX, c.scaleY, 1) -- 808
				end -- 808
				::__continue164:: -- 808
				gi = gi + 1 -- 792
			end -- 792
		end -- 792
		if #self.twigs == 0 then -- 792
			local ti = 0 -- 812
			do -- 812
				ti = 0 -- 813
				while ti < #XIAOMAN_WORLD_TWIG_XS do -- 813
					local ____self_twigs_2 = self.twigs -- 813
					____self_twigs_2[#____self_twigs_2 + 1] = mountModel(self.container, PATH_TWIG) -- 814
					ti = ti + 1 -- 813
				end -- 813
			end -- 813
		end -- 813
		local curTwig = -1 -- 817
		local ti = 0 -- 818
		do -- 818
			ti = 0 -- 819
			while ti < #XIAOMAN_WORLD_TWIG_XS do -- 819
				local tx = XIAOMAN_WORLD_TWIG_XS[ti + 1] -- 820
				local m = self.twigs[ti + 1] -- 821
				m.visible = math.abs(tx / 100 - camEyeX) < 14 -- 822
				m.position = Vec3(tx / 100, 0.005, 0.06) -- 823
				m.angles = Vec3(0, ti * 35, 0) -- 824
				if not p.player.crouch and p.player.y <= 8 and math.abs(p.player.x - tx) <= 18 and math.abs(p.player.depth + 6) <= 24 and (math.abs(p.player.vx) > 10 or math.abs(p.player.depthSpeed) > 10) then -- 824
					curTwig = ti -- 828
				end -- 828
				ti = ti + 1 -- 819
			end -- 819
		end -- 819
		if curTwig >= 0 and curTwig ~= self.lastSnappedTwig then -- 819
			vfx:spawnWoodSplinters(XIAOMAN_WORLD_TWIG_XS[curTwig + 1], 4, p.player.depth) -- 832
		end -- 832
		self.lastSnappedTwig = curTwig -- 834
		if self.creekLantern == nil then -- 834
			self.creekLantern = mountModel(self.container, PATH_LANTERN) -- 836
		end -- 836
		self.creekLantern.visible = true -- 837
		self.creekLantern.position = Vec3(XIAOMAN_WORLD.forestLanternX / 100, 0.48, -0.74) -- 838
		self.creekLantern.angles = Vec3( -- 839
			0, -- 839
			0, -- 839
			math.sin(self.time * 1.6) * 2.8 -- 839
		) -- 839
		local lampX = XIAOMAN_WORLD.forestLanternX -- 841
		if math.abs(lampX / 100 - camEyeX) < 9.5 then -- 841
			local ri = 0 -- 843
			do -- 843
				ri = 0 -- 844
				while ri < 4 do -- 844
					local phase = self.time * 2.1 + ri * 1.3 -- 845
					local sx = math.sin(phase) * (4 + ri * 2.5) -- 846
					local w = 22 - ri * 3.5 -- 847
					local a = math.floor(135 - ri * 26 + 0.5) -- 848
					groundFx:drawEllipse( -- 849
						Vec2(lampX + sx, -26 + ri * 14), -- 849
						w, -- 849
						2.2, -- 849
						Color(246, 214, 146, a) -- 849
					) -- 849
					ri = ri + 1 -- 844
				end -- 844
			end -- 844
			glow:drawEllipse( -- 851
				Vec2( -- 851
					lampX + math.sin(self.time * 1.7) * 3, -- 851
					2 -- 851
				), -- 851
				20, -- 851
				2.6, -- 851
				Color(242, 214, 148, 128) -- 851
			) -- 851
		end -- 851
		if self.boughL == nil then -- 851
			self.boughL = mountModel(self.container, PATH_BOUGH) -- 855
			self.boughR = mountModel(self.container, PATH_BOUGH) -- 856
		end -- 856
		local targetReveal = smoothstep(XIAOMAN_WORLD.forestOffset + 1310, XIAOMAN_WORLD.forestOffset + 1435, p.player.x) -- 858
		self.creekReveal = self.creekReveal + (targetReveal - self.creekReveal) * math.min(1, dt * 4.5) -- 859
		local swayB = math.sin(self.time * 1.4) * 1.8 -- 860
		self.boughL.visible = true -- 861
		self.boughL.position = Vec3(forOx + 12.7, 1.62 + self.creekReveal * 0.14, -1.32) -- 862
		self.boughL.angles = Vec3(0, 8 + self.creekReveal * 58, -4 + self.creekReveal * 26 + swayB) -- 863
		self.boughL.scale = Vec3(1.18, 1, 1) -- 864
		if self.boughR ~= nil then -- 864
			self.boughR.visible = true -- 866
			self.boughR.position = Vec3(forOx + 15.7, 1.58 + self.creekReveal * 0.14, -1.32) -- 867
			self.boughR.angles = Vec3(0, 172 - self.creekReveal * 58, 4 - self.creekReveal * 26 - swayB) -- 868
			self.boughR.scale = Vec3(1.18, 1, 1) -- 869
		end -- 869
	else -- 869
		if self.dog ~= nil then -- 869
			self.dog.visible = false -- 872
		end -- 872
		local i = 0 -- 873
		do -- 873
			i = 0 -- 874
			while i < #self.grasses do -- 874
				self.grasses[i + 1].visible = false -- 874
				i = i + 1 -- 874
			end -- 874
		end -- 874
		do -- 874
			i = 0 -- 875
			while i < #self.twigs do -- 875
				self.twigs[i + 1].visible = false -- 875
				i = i + 1 -- 875
			end -- 875
		end -- 875
		if self.creekLantern ~= nil then -- 875
			self.creekLantern.visible = false -- 876
		end -- 876
		if self.boughL ~= nil then -- 876
			self.boughL.visible = false -- 877
		end -- 877
		if self.boughR ~= nil then -- 877
			self.boughR.visible = false -- 878
		end -- 878
	end -- 878
	local towerOwnsLights = p.player.x >= XIAOMAN_WORLD.towerApproachX or (string.find(p.phase, "tower-", nil, true) or 0) - 1 == 0 -- 882
	if camEyeX >= 41 or towerOwnsLights then -- 882
		self.lastTowerState = self.towerCtrl:update( -- 884
			p, -- 885
			dt, -- 886
			cue.tower.seqElapsed, -- 887
			self.moonLight, -- 888
			self.fillLight, -- 889
			self.roomLightA, -- 890
			self.roomLightB, -- 891
			vfx, -- 892
			onShake, -- 893
			towerOwnsLights -- 894
		) -- 894
	else -- 894
		self.towerCtrl:hide() -- 897
	end -- 897
	if not towerOwnsLights then -- 897
		local x = camEyeX -- 902
		local wVil = smoothstep(16.5, 20.5, x) * (1 - smoothstep(27.5, 31, x)) -- 903
		local wFor = smoothstep(27.5, 31, x) -- 904
		local wDawn = smoothstep(42.2, 45.8, x) -- 905
		local wTow = smoothstep(47.8, 51, x) -- 906
		local mR = lerp(126, 174, memW) -- 908
		local mG = lerp(164, 182, memW) -- 909
		local mB = lerp(218, 206, memW) -- 910
		local mInt = lerp(1.56, 1.7, memW) -- 911
		local mPitch = -44 -- 912
		local mYaw = -26 -- 913
		local fR = lerp(56, 92, memW) -- 915
		local fG = lerp(78, 92, memW) -- 916
		local fB = lerp(116, 102, memW) -- 917
		local fInt = lerp(0.44, 0.56, memW) -- 918
		mR = lerp(mR, 118, wVil) -- 921
		mG = lerp(mG, 152, wVil) -- 921
		mB = lerp(mB, 204, wVil) -- 921
		mInt = lerp(mInt, 1.46, wVil) -- 921
		mPitch = lerp(mPitch, -52, wVil) -- 922
		mYaw = lerp(mYaw, -32, wVil) -- 922
		fR = lerp(fR, 48, wVil) -- 923
		fG = lerp(fG, 66, wVil) -- 923
		fB = lerp(fB, 96, wVil) -- 923
		fInt = lerp(fInt, 0.36, wVil) -- 923
		local forMR = lerp(120, 166, wDawn) -- 926
		local forMG = lerp(164, 178, wDawn) -- 926
		local forMB = lerp(198, 212, wDawn) -- 926
		local forMI = lerp(1.52, 1.74, wDawn) -- 926
		local forFR = lerp(52, 82, wDawn) -- 927
		local forFG = lerp(76, 94, wDawn) -- 927
		local forFB = lerp(96, 116, wDawn) -- 927
		local forFI = lerp(0.46, 0.64, wDawn) -- 927
		mR = lerp(mR, forMR, wFor) -- 928
		mG = lerp(mG, forMG, wFor) -- 928
		mB = lerp(mB, forMB, wFor) -- 928
		mInt = lerp(mInt, forMI, wFor) -- 928
		mPitch = lerp(mPitch, -46, wFor) -- 929
		mYaw = lerp(mYaw, -24, wFor) -- 929
		fR = lerp(fR, forFR, wFor) -- 930
		fG = lerp(fG, forFG, wFor) -- 930
		fB = lerp(fB, forFB, wFor) -- 930
		fInt = lerp(fInt, forFI, wFor) -- 930
		mR = lerp(mR, 126, wTow) -- 932
		mG = lerp(mG, 158, wTow) -- 932
		mB = lerp(mB, 208, wTow) -- 932
		mInt = lerp(mInt, 1.32, wTow) -- 932
		mPitch = lerp(mPitch, -42, wTow) -- 933
		mYaw = lerp(mYaw, -34, wTow) -- 933
		fR = lerp(fR, 62, wTow) -- 934
		fG = lerp(fG, 80, wTow) -- 934
		fB = lerp(fB, 108, wTow) -- 934
		fInt = lerp(fInt, 0.48, wTow) -- 934
		self.moonLight.color = Color3( -- 936
			math.floor(mR + 0.5), -- 936
			math.floor(mG + 0.5), -- 936
			math.floor(mB + 0.5) -- 936
		) -- 936
		self.moonLight.intensity = mInt -- 937
		self.moonLight.angles = Vec3(mPitch, mYaw, 0) -- 938
		self.fillLight.color = Color3( -- 939
			math.floor(fR + 0.5), -- 939
			math.floor(fG + 0.5), -- 939
			math.floor(fB + 0.5) -- 939
		) -- 939
		self.fillLight.intensity = fInt -- 940
		local candidates = { -- 943
			{ -- 944
				x = 2.45, -- 944
				y = 1.32, -- 944
				z = 0.42, -- 944
				r = 144, -- 944
				g = 182, -- 944
				b = 226, -- 944
				intensity = 1.25, -- 944
				range = 5 -- 944
			}, -- 944
			{ -- 945
				x = p.cartAxle / 100 - 0.25 * memW, -- 946
				y = lerp(1.65, 1.38, memW), -- 947
				z = 0.72, -- 948
				r = math.floor(lerp(166, 255, memW) + 0.5), -- 949
				g = math.floor(lerp(192, 192, memW) + 0.5), -- 950
				b = math.floor(lerp(224, 108, memW) + 0.5), -- 951
				intensity = lerp(1.05, 2.55, memW), -- 952
				range = lerp(3.4, 4.2, memW) -- 953
			}, -- 953
			{ -- 955
				x = 15.4, -- 955
				y = 1.55, -- 955
				z = -0.75, -- 955
				r = 255, -- 955
				g = 196, -- 955
				b = 108, -- 955
				intensity = 2.6 * pulse, -- 955
				range = 5.2 -- 955
			}, -- 955
			{ -- 956
				x = 21.12, -- 956
				y = 0.85, -- 956
				z = 0.36, -- 956
				r = 212, -- 956
				g = 178, -- 956
				b = 134, -- 956
				intensity = 1.05, -- 956
				range = 2.8 -- 956
			}, -- 956
			{ -- 957
				x = p.passed and 27.6 or 25.75, -- 957
				y = 1.32, -- 957
				z = 0.2, -- 957
				r = 162, -- 957
				g = 198, -- 957
				b = 236, -- 957
				intensity = p.passed and 2.25 or 1.95, -- 957
				range = 4.8 -- 957
			}, -- 957
			{ -- 958
				x = 38.25, -- 958
				y = 1.85, -- 958
				z = 0.65, -- 958
				r = 154, -- 958
				g = 194, -- 958
				b = 224, -- 958
				intensity = 1.35, -- 958
				range = 6.2 -- 958
			}, -- 958
			{ -- 959
				x = 43.04, -- 959
				y = 0.72, -- 959
				z = -0.62, -- 959
				r = 255, -- 959
				g = 198, -- 959
				b = 112, -- 959
				intensity = 3 * flick, -- 959
				range = 5.8 -- 959
			}, -- 959
			{ -- 960
				x = 47.55, -- 960
				y = 1.1, -- 960
				z = -0.72, -- 960
				r = 255, -- 960
				g = 196, -- 960
				b = 118, -- 960
				intensity = 2.3 * pulse, -- 960
				range = 5.2 -- 960
			}, -- 960
			{ -- 961
				x = 53.97, -- 961
				y = 0.72, -- 961
				z = 0.25, -- 961
				r = 255, -- 961
				g = 204, -- 961
				b = 122, -- 961
				intensity = 1.55 * pulse, -- 961
				range = 4.2 -- 961
			} -- 961
		} -- 961
		local bestA = -1 -- 963
		local scoreA = 0 -- 963
		local wA = 0 -- 963
		local bestB = -1 -- 964
		local scoreB = 0 -- 964
		local wB = 0 -- 964
		local ci = 0 -- 965
		do -- 965
			ci = 0 -- 966
			while ci < #candidates do -- 966
				local c = candidates[ci + 1] -- 967
				local d = math.abs(c.x - x) -- 968
				local w = smoothstep(c.range + 7.5, c.range + 0.8, d) -- 969
				local sc = w * c.intensity -- 970
				if sc > scoreA then -- 970
					bestB = bestA -- 972
					scoreB = scoreA -- 972
					wB = wA -- 972
					bestA = ci -- 973
					scoreA = sc -- 973
					wA = w -- 973
				elseif sc > scoreB then -- 973
					bestB = ci -- 975
					scoreB = sc -- 975
					wB = w -- 975
				end -- 975
				ci = ci + 1 -- 966
			end -- 966
		end -- 966
		if bestA >= 0 then -- 966
			local a = candidates[bestA + 1] -- 979
			self.roomLightA.color = Color3(a.r, a.g, a.b) -- 980
			self.roomLightA.intensity = a.intensity * wA -- 981
			self.roomLightA.range = a.range -- 982
			self.roomLightA.position = Vec3(a.x, a.y, a.z) -- 983
		else -- 983
			self.roomLightA.intensity = 0 -- 985
		end -- 985
		if bestB >= 0 then -- 985
			local b = candidates[bestB + 1] -- 988
			self.roomLightB.color = Color3(b.r, b.g, b.b) -- 989
			self.roomLightB.intensity = b.intensity * wB -- 990
			self.roomLightB.range = b.range -- 991
			self.roomLightB.position = Vec3(b.x, b.y, b.z) -- 992
		else -- 992
			self.roomLightB.intensity = 0 -- 994
		end -- 994
	end -- 994
end -- 436
function Xiaoman3DEntities.prototype.updateGate(self, p, dt, vfx, cue, onShake) -- 1001
	local ox = p.ox / 100 -- 1008
	local ____opt_5 = p.room.story -- 1008
	local ____opt_3 = ____opt_5 and ____opt_5.gate -- 1008
	local doorX = (____opt_3 and ____opt_3.doorX or p.ox + 860) / 100 -- 1009
	local m = clamp01(cue.gate.effectiveMorph) -- 1010
	local tick = cue.gate.countTick -- 1011
	local imp = clamp01(cue.gate.behindGateImpulse or 0) -- 1012
	local silent = cue.gate.behindGateSilent == true -- 1013
	if dt > 0 and imp > self.prevBehindGateImpulse + 0.15 then -- 1013
		onShake(math.min(0.32, 0.1 + imp * 0.22)) -- 1017
		vfx:spawnWoodSplinters(doorX * 100 + 8, 92, 0) -- 1018
	end -- 1018
	self.prevBehindGateImpulse = imp -- 1020
	local coldShift = silent and math.min(1, m + 0.18) or m -- 1023
	self.moonLight.color = Color3( -- 1024
		math.floor(lerp(158, 108, coldShift) + 0.5), -- 1025
		math.floor(lerp(170, 148, coldShift) + 0.5), -- 1026
		math.floor(lerp(194, 212, coldShift) + 0.5) -- 1027
	) -- 1027
	self.moonLight.intensity = lerp(1.36, 1.56, m) -- 1029
	self.moonLight.angles = Vec3( -- 1030
		-42, -- 1030
		lerp(-18, -32, m), -- 1030
		0 -- 1030
	) -- 1030
	self.fillLight.color = Color3(54, 76, 110) -- 1032
	self.fillLight.intensity = lerp(0.54, 0.38, coldShift) -- 1033
	if self.gateDoor == nil then -- 1033
		self.gateDoor = mountModel(self.container, PATH_GATE_DOOR) -- 1037
	end -- 1037
	local targetClose = p.phase == "gate-count" and smoothstep(0, 340, tick) or 1 -- 1039
	self.gateDoorCloseFrac = targetClose -- 1042
	self.gateDoor.visible = true -- 1043
	local rattle = imp > 0.05 and math.sin(self.time * 58) * 0.012 * imp or 0 -- 1044
	self.gateDoor.position = Vec3(doorX + 0.04 + rattle, 0, -0.5) -- 1045
	self.gateDoor.angles = Vec3(0, -(1 - self.gateDoorCloseFrac) * 54 + rattle * 45, 0) -- 1047
	local fireFlick = 0.84 + math.sin(self.time * 13.5) * 0.16 -- 1050
	local innerWarm = 1 - self.gateDoorCloseFrac * 0.86 + imp * 0.95 -- 1051
	if silent and p.phase ~= "gate-wait" then -- 1051
		innerWarm = math.max(0.02, imp * 0.55) -- 1053
	elseif p.phase == "gate-wait" then -- 1053
		innerWarm = innerWarm + 0.28 -- 1055
	end -- 1055
	self.roomLightA.color = Color3( -- 1057
		math.floor(lerp(248, 224, imp) + 0.5), -- 1058
		math.floor(lerp(176, 98, imp) + 0.5), -- 1059
		math.floor(lerp(92, 48, imp) + 0.5) -- 1060
	) -- 1060
	self.roomLightA.intensity = math.max(0.04, 2.35 * innerWarm) * (imp > 0.1 and fireFlick or 0.94 + math.sin(self.time * 3.1) * 0.06) -- 1062
	self.roomLightA.range = 4.6 -- 1063
	self.roomLightA.position = Vec3(doorX - 0.35, 0.82, 0.05) -- 1064
	self.roomLightB.color = Color3(144, 182, 226) -- 1067
	self.roomLightB.intensity = lerp(0.68, 1.38, m) -- 1068
	self.roomLightB.range = 5 -- 1069
	self.roomLightB.position = Vec3(ox + 10.65, 1.32, 0.42) -- 1070
	if self.gateCloth == nil then -- 1070
		self.gateCloth = self:registerAnimated(mountModel(self.container, PATH_GATE_CLOTH)) -- 1074
	end -- 1074
	self.gateCloth.visible = true -- 1076
	self.gateCloth.position = Vec3(ox + 10.4, 0.64, -0.34) -- 1077
	self.gateCloth.angles = Vec3(0, 12, 0) -- 1078
	if not self.gateClothPlaying then -- 1078
		self.gateClothPlaying = true -- 1080
		self.gateCloth:play("flutter", true) -- 1081
	end -- 1081
	self.gateCloth.speed = 0.85 + m * 0.45 -- 1083
	if dt > 0 and p.phase == "gate-count" and tick >= 1255 and tick < 1438 then -- 1083
		self.gateBreathTimer = self.gateBreathTimer + dt -- 1087
		if self.gateBreathTimer >= 0.48 then -- 1087
			self.gateBreathTimer = 0 -- 1089
			local px = p.player.x / 100 -- 1090
			local py = p.player.y / 100 + 0.5 -- 1091
			local pz = -p.player.depth / 100 + 0.04 -- 1092
			vfx:spawnWisp( -- 1093
				px - 0.08, -- 1093
				py, -- 1093
				pz, -- 1093
				-0.06, -- 1093
				0.055, -- 1093
				0.03, -- 1093
				0.72, -- 1093
				214, -- 1093
				228, -- 1093
				242, -- 1093
				1.25 -- 1093
			) -- 1093
		end -- 1093
	end -- 1093
end -- 1001
function Xiaoman3DEntities.prototype.updateOutside(self, p, dt, vfx, cue, onShake) -- 1100
	local ox = p.ox / 100 -- 1107
	local memW = math.sin(clamp01(cue.outside.clothMemoryT) * math.pi) -- 1110
	self.moonLight.color = Color3( -- 1111
		math.floor(lerp(126, 174, memW) + 0.5), -- 1112
		math.floor(lerp(164, 182, memW) + 0.5), -- 1113
		math.floor(lerp(218, 206, memW) + 0.5) -- 1114
	) -- 1114
	self.moonLight.intensity = lerp(1.56, 1.7, memW) -- 1116
	self.moonLight.angles = Vec3(-44, -26, 0) -- 1117
	self.fillLight.color = Color3( -- 1118
		math.floor(lerp(56, 92, memW) + 0.5), -- 1119
		math.floor(lerp(78, 92, memW) + 0.5), -- 1120
		math.floor(lerp(116, 102, memW) + 0.5) -- 1121
	) -- 1121
	self.fillLight.intensity = lerp(0.44, 0.56, memW) -- 1123
	local pulse = 0.92 + math.sin(self.time * 2.4) * 0.08 -- 1126
	self.roomLightA.color = Color3(255, 196, 108) -- 1127
	self.roomLightA.intensity = 2.6 * pulse -- 1128
	self.roomLightA.range = 5.2 -- 1129
	self.roomLightA.position = Vec3(ox + 11.2, 1.55, -0.75) -- 1130
	self.roomLightB.color = Color3( -- 1133
		math.floor(lerp(166, 255, memW) + 0.5), -- 1134
		math.floor(lerp(192, 192, memW) + 0.5), -- 1135
		math.floor(lerp(224, 108, memW) + 0.5) -- 1136
	) -- 1136
	self.roomLightB.intensity = lerp(1.05, 2.55, memW) -- 1138
	self.roomLightB.range = lerp(3.2, 4, memW) -- 1139
	self.roomLightB.position = Vec3( -- 1140
		p.cartAxle / 100 - 0.25 * memW, -- 1140
		lerp(1.65, 1.38, memW), -- 1140
		0.72 -- 1140
	) -- 1140
	if dt > 0 and memW > 0.25 then -- 1140
		self.clothWispTimer = self.clothWispTimer + dt -- 1143
		if self.clothWispTimer >= 0.14 then -- 1143
			self.clothWispTimer = 0 -- 1145
			local cx = p.cartAxle / 100 - 0.26 -- 1146
			local cy = (p.room.cart.baseY + 26) / 100 -- 1147
			vfx:spawnWisp( -- 1148
				cx + math.sin(self.time * 7) * 0.08, -- 1149
				cy, -- 1150
				0.06, -- 1151
				0.02, -- 1152
				0.16, -- 1153
				0.02, -- 1154
				0.44, -- 1155
				255, -- 1156
				206, -- 1157
				124, -- 1158
				0.85 -- 1159
			) -- 1159
		end -- 1159
	end -- 1159
	local c = p.room.cart -- 1165
	if c.bodyW > 0 then -- 1165
		if self.cart == nil then -- 1165
			self.cart = self:registerAnimated(mountModel(self.container, PATH_CART)) -- 1168
		end -- 1168
		self.cart.visible = true -- 1170
		self.cart.position = Vec3(p.cartAxle / 100, c.baseY / 100, -(c.depth or 0) / 100) -- 1171
		self.cart.angles = Vec3(0, 0, 0) -- 1172
		local rolling = math.abs(p.cartAxle - self.prevCartAxle) > 0.04 -- 1174
		self.prevCartAxle = p.cartAxle -- 1175
		local nextAnim = rolling and "roll" or "idle" -- 1176
		if self.cartAnim ~= nextAnim then -- 1176
			self.cartAnim = nextAnim -- 1178
			self.cart:play(nextAnim, true) -- 1179
		end -- 1179
		self.cart.speed = rolling and 1.15 or 0.75 -- 1181
	end -- 1181
	local latchBounds = p:cartLatchBounds() -- 1185
	if self.latch == nil then -- 1185
		self.latch = mountModel(self.container, PATH_LATCH) -- 1187
	end -- 1187
	if latchBounds ~= nil then -- 1187
		self.latchLastX = latchBounds.x + latchBounds.width * 0.5 -- 1190
		self.latchLastY = latchBounds.y -- 1191
		self.latchLastW = latchBounds.width -- 1192
		self.latchLiftFrac = 0 -- 1193
		self.latch.visible = true -- 1194
		self.latch.position = Vec3(self.latchLastX / 100, self.latchLastY / 100, 0.18) -- 1195
		self.latch.scale = Vec3( -- 1196
			math.max(0.7, self.latchLastW / 48), -- 1196
			1, -- 1196
			1.35 -- 1196
		) -- 1196
	elseif self.latchLiftFrac < 1 then -- 1196
		local justDocked = self.latchLiftFrac == 0 -- 1198
		if justDocked then -- 1198
			onShake(0.28) -- 1200
			vfx:spawnWoodSplinters(self.latchLastX, self.latchLastY + 34, 0) -- 1201
		end -- 1201
		if dt > 0 then -- 1201
			self.latchLiftFrac = math.min(1, self.latchLiftFrac + dt * 1.65) -- 1204
		end -- 1204
		local eased = smoothstep(0, 1, self.latchLiftFrac) -- 1206
		self.latch.visible = self.latchLiftFrac < 0.98 -- 1207
		self.latch.position = Vec3(self.latchLastX / 100, self.latchLastY / 100 + eased * 0.46, 0.18) -- 1208
		self.latch.scale = Vec3( -- 1209
			math.max(0.7, self.latchLastW / 48), -- 1209
			math.max(0.05, 1 - eased * 0.65), -- 1209
			1.35 -- 1209
		) -- 1209
	else -- 1209
		self.latch.visible = false -- 1211
	end -- 1211
	if self.outsideLantern == nil then -- 1211
		self.outsideLantern = mountModel(self.container, PATH_LANTERN) -- 1216
	end -- 1216
	self.outsideLantern.visible = true -- 1218
	self.outsideLantern.position = Vec3(ox + 11.2, 1.48, -0.95) -- 1219
	self.outsideLantern.angles = Vec3( -- 1220
		0, -- 1220
		0, -- 1220
		math.sin(self.time * 1.9) * 3.5 -- 1220
	) -- 1220
end -- 1100
function Xiaoman3DEntities.prototype.updateVillage(self, p, dt, simSteps, groundFx, vfx, onShake) -- 1225
	local ox = p.ox / 100 -- 1233
	self.moonLight.color = Color3(118, 152, 204) -- 1236
	self.moonLight.intensity = 1.46 -- 1237
	self.moonLight.angles = Vec3(-52, -32, 0) -- 1238
	self.fillLight.color = Color3(48, 66, 96) -- 1239
	self.fillLight.intensity = 0.36 -- 1240
	local culvertPulse = p.passed and 0.85 + 0.15 * math.sin(self.time * 2.2) or 1 -- 1243
	self.roomLightA.color = Color3(162, 198, 236) -- 1244
	self.roomLightA.intensity = (p.passed and 2.25 or 1.95) * culvertPulse -- 1245
	self.roomLightA.range = 4.2 -- 1246
	self.roomLightA.position = Vec3(ox + (p.passed and 5.95 or 5.75), 1.32, p.passed and -0.1 or 0.45) -- 1247
	self.roomLightB.color = Color3(212, 178, 134) -- 1250
	self.roomLightB.intensity = 1.05 -- 1251
	self.roomLightB.range = 2.5 -- 1252
	self.roomLightB.position = Vec3(ox + 1.12, 0.85, 0.36) -- 1253
	if self.shelfBottle == nil then -- 1253
		self.shelfBottle = mountModel(self.container, PATH_BOTTLE) -- 1257
	end -- 1257
	local showShelfBottle = p:bottleOnShelf() -- 1259
	self.shelfBottle.visible = showShelfBottle -- 1260
	if showShelfBottle and p.room.bottle ~= nil then -- 1260
		self.shelfBottle.position = Vec3(p.room.bottle.x / 100, p.room.bottle.y / 100, 0) -- 1262
	end -- 1262
	if self.airBottle == nil then -- 1262
		self.airBottle = mountModel(self.container, PATH_BOTTLE) -- 1267
	end -- 1267
	if p.bottleFly ~= nil then -- 1267
		self.airBottle.visible = true -- 1270
		local prog = clamp01(p.bottleFly.t / BOTTLE_FLY_TIME) -- 1271
		local z = -(p.bottleFly.startDepth + (p.bottleFly.target.depth - p.bottleFly.startDepth) * prog) / 100 -- 1272
		self.airBottle.position = Vec3(p.bottleFly.x / 100, p.bottleFly.y / 100, z) -- 1273
		self.airBottle.angles = Vec3(self.time * 240, 0, -self.time * 540) -- 1274
	else -- 1274
		self.airBottle.visible = false -- 1276
	end -- 1276
	if p.bottleLandT > self.prevBottleLandT + 0.1 and p.bottleLandX >= 0 then -- 1276
		local lx = p.bottleLandX -- 1281
		local kind = p.bottleLandSurface -- 1282
		vfx:spawnBottleImpact(lx, p.bottleLandY, p.bottleLandDepth, kind) -- 1283
		if kind == "iron" then -- 1283
			self.basinShakeTimer = 1.15 -- 1285
			onShake(0.36) -- 1286
		elseif kind == "brick" then -- 1286
			onShake(0.18) -- 1288
		end -- 1288
	end -- 1288
	self.prevBottleLandT = p.bottleLandT -- 1291
	if self.basin == nil then -- 1291
		self.basin = mountModel(self.container, PATH_BASIN) -- 1295
	end -- 1295
	local basinX = (p.room.basinX ~= nil and p.room.basinX or p.ox + 548) / 100 -- 1297
	self.basin.visible = true -- 1298
	self.basin.position = Vec3(basinX, ____exports.BASIN_BASE_HEIGHT / 100, -____exports.BASIN_DEPTH / 100) -- 1299
	if self.basinShakeTimer > 0 then -- 1299
		self.basinShakeTimer = math.max(0, self.basinShakeTimer - dt) -- 1301
		local amp = self.basinShakeTimer / 1.15 -- 1302
		local wobble = amp * amp -- 1303
		self.basin.angles = Vec3( -- 1304
			math.sin(self.time * 48) * 14 * wobble, -- 1305
			math.sin(self.time * 24) * 6 * wobble, -- 1306
			math.cos(self.time * 42) * 16 * wobble -- 1307
		) -- 1307
	else -- 1307
		self.basin.angles = Vec3(0, 0, 0) -- 1310
	end -- 1310
	if p.room.scavenger ~= nil then -- 1310
		if self.scav == nil then -- 1310
			self.scav = self:registerAnimated(mountModel(self.container, PATH_SCAV)) -- 1316
		end -- 1316
		self.scav.visible = true -- 1318
		self.scav.position = Vec3(p.scavX / 100, p.room.scavenger.y / 100, -p.scavDepth / 100) -- 1319
		if simSteps > 0 then -- 1319
			local dx = p.scavX - self.prevScavX -- 1322
			local dDepth = p.scavDepth - self.prevScavDepth -- 1323
			self.prevScavX = p.scavX -- 1324
			self.prevScavDepth = p.scavDepth -- 1325
			local stepMove = math.sqrt(dx * dx + dDepth * dDepth) -- 1326
			local simDt = simSteps * (1 / 60) -- 1327
			local measured = stepMove / math.max(1 / 60, simDt) -- 1328
			local backend = math.sqrt(p.scavVx * p.scavVx + p.scavDepthSpeed * p.scavDepthSpeed) -- 1329
			if measured > 280 then -- 1329
				self.scavSpeed = 0 -- 1331
				self.scavMoving = false -- 1332
			else -- 1332
				local raw = math.min(backend, measured * 1.25 + 6) -- 1334
				self.scavSpeed = self.scavSpeed + (raw - self.scavSpeed) * math.min(1, simDt * 18) -- 1335
				if self.scavSpeed > 8 then -- 1335
					self.scavMoving = true -- 1337
				elseif self.scavSpeed < 3 then -- 1337
					self.scavMoving = false -- 1339
				end -- 1339
			end -- 1339
		end -- 1339
		local targetYaw = p.scavDir >= 0 and 80 or -80 -- 1344
		if p.scavState == "chase" then -- 1344
			local vx = p.player.x - p.scavX -- 1346
			local vz = -(p.player.depth - p.scavDepth) -- 1347
			if vx * vx + vz * vz > 1 then -- 1347
				targetYaw = wrapYawDeg(math.atan(vx, vz) * (180 / math.pi)) -- 1349
			end -- 1349
		elseif p.scavState == "turn" or p.scavState == "walk" then -- 1349
			local vx = p.scavTargetX - p.scavX -- 1352
			local vz = -(p.scavTargetDepth - p.scavDepth) -- 1353
			if vx * vx + vz * vz > 1 then -- 1353
				targetYaw = wrapYawDeg(math.atan(vx, vz) * (180 / math.pi)) -- 1355
			end -- 1355
		elseif self.scavMoving and p.scavVx * p.scavVx + p.scavDepthSpeed * p.scavDepthSpeed > 4 then -- 1355
			targetYaw = wrapYawDeg(math.atan(p.scavVx, -p.scavDepthSpeed) * (180 / math.pi)) -- 1358
		end -- 1358
		self.scavYaw = wrapYawDeg(self.scavYaw + shortestYawDelta(self.scavYaw, targetYaw) * math.min(1, dt * 10)) -- 1360
		self.scav.angles = Vec3(0, self.scavYaw, 0) -- 1361
		local nextAnim = "idle" -- 1363
		if p.scavState == "chase" then -- 1363
			nextAnim = self.scavMoving and "chase" or "turn" -- 1365
		elseif p.scavState == "turn" then -- 1365
			nextAnim = "turn" -- 1367
		elseif self.scavMoving and (p.scavState == "walk" or p.scavState == "back" or p.scavState == "patrol") then -- 1367
			nextAnim = "walk" -- 1369
		else -- 1369
			nextAnim = "idle" -- 1371
		end -- 1371
		if self.scavAnim ~= nextAnim then -- 1371
			self.scavAnim = nextAnim -- 1374
			self.scav:play(nextAnim, true) -- 1375
		end -- 1375
		local alert = p.scavState == "chase" or p.scavState == "turn" -- 1379
		local coneCol = alert and Color(188, 72, 54, 48) or Color(128, 152, 184, 26) -- 1380
		local edgeCol = alert and Color(214, 96, 68, 86) or Color(156, 182, 212, 48) -- 1381
		local sx = p.scavX -- 1382
		local sy = -p.scavDepth -- 1383
		local rad = self.scavYaw * (math.pi / 180) -- 1384
		local fx = math.sin(rad) -- 1385
		local fy = math.cos(rad) -- 1386
		local px = -fy -- 1387
		local py = fx -- 1388
		local coneLen = alert and 115 or 88 -- 1389
		local halfSpread = 34 -- 1390
		groundFx:drawPolygon( -- 1391
			{ -- 1391
				Vec2(sx, sy), -- 1392
				Vec2(sx + fx * coneLen + px * halfSpread, sy + fy * coneLen + py * halfSpread), -- 1393
				Vec2(sx + fx * coneLen - px * halfSpread, sy + fy * coneLen - py * halfSpread) -- 1394
			}, -- 1394
			coneCol, -- 1395
			0.8, -- 1395
			edgeCol -- 1395
		) -- 1395
	end -- 1395
	if dt > 0 and p.passed then -- 1395
		self.culvertMistTimer = self.culvertMistTimer + dt -- 1400
		if self.culvertMistTimer >= 0.36 then -- 1400
			self.culvertMistTimer = 0 -- 1402
			local mx = ox + 5.75 + self.time * 0.37 % 0.5 -- 1403
			vfx:spawnWisp( -- 1404
				mx, -- 1404
				0.08, -- 1404
				-0.45, -- 1404
				0.01, -- 1404
				0.14, -- 1404
				0.06, -- 1404
				0.72, -- 1404
				148, -- 1404
				198, -- 1404
				224, -- 1404
				1.35 -- 1404
			) -- 1404
		end -- 1404
	end -- 1404
end -- 1225
function Xiaoman3DEntities.prototype.updateForest(self, p, dt, simSteps, glow, groundFx, vfx) -- 1411
	local ox = p.ox / 100 -- 1419
	local creekDawn = smoothstep(p.ox + 1140, p.ox + 1450, p.player.x) -- 1422
	self.moonLight.color = Color3( -- 1423
		math.floor(lerp(120, 166, creekDawn) + 0.5), -- 1424
		math.floor(lerp(164, 178, creekDawn) + 0.5), -- 1425
		math.floor(lerp(198, 212, creekDawn) + 0.5) -- 1426
	) -- 1426
	self.moonLight.intensity = lerp(1.52, 1.74, creekDawn) -- 1428
	self.moonLight.angles = Vec3(-46, -24, 0) -- 1429
	self.fillLight.color = Color3( -- 1430
		math.floor(lerp(52, 82, creekDawn) + 0.5), -- 1431
		math.floor(lerp(76, 94, creekDawn) + 0.5), -- 1432
		math.floor(lerp(96, 116, creekDawn) + 0.5) -- 1433
	) -- 1433
	self.fillLight.intensity = lerp(0.46, 0.64, creekDawn) -- 1435
	local flick = 0.9 + math.sin(self.time * 3.6) * 0.06 + math.cos(self.time * 6.1) * 0.04 -- 1438
	self.roomLightA.color = Color3(255, 198, 112) -- 1439
	self.roomLightA.intensity = 3 * flick -- 1440
	self.roomLightA.range = 5.8 -- 1441
	self.roomLightA.position = Vec3(ox + 12.24, 0.72, -0.62) -- 1442
	self.roomLightB.color = Color3(154, 194, 224) -- 1445
	self.roomLightB.intensity = 1.35 -- 1446
	self.roomLightB.range = 6.2 -- 1447
	self.roomLightB.position = Vec3(ox + 7.45, 1.85, 0.65) -- 1448
	if self.dog == nil then -- 1448
		self.dog = self:registerAnimated(mountModel(self.container, PATH_DOG)) -- 1452
	end -- 1452
	self.dog.visible = true -- 1454
	local dogGround = 0 -- 1455
	for ____, st in ipairs(p.room.stairs) do -- 1456
		if st.y0 == st.y1 and st.y0 > 0 and st.y0 <= 32 then -- 1456
			local dOk = st.depth == nil or p.dogDepth >= st.depth.min - 18 and p.dogDepth <= st.depth.max + 18 -- 1458
			if dOk and p.dogX >= st.x0 - 24 and p.dogX <= st.x1 + 24 then -- 1458
				local rampL = p.dogX < st.x0 and math.max(0, (p.dogX - (st.x0 - 24)) / 24) or 1 -- 1460
				local rampR = p.dogX > st.x1 and math.max(0, (st.x1 + 24 - p.dogX) / 24) or 1 -- 1461
				local gy = st.y0 * math.min(rampL, rampR) -- 1462
				if gy > dogGround then -- 1462
					dogGround = gy -- 1463
				end -- 1463
			end -- 1463
		end -- 1463
	end -- 1463
	self.dog.position = Vec3(p.dogX / 100, dogGround / 100, -p.dogDepth / 100) -- 1467
	if simSteps > 0 then -- 1467
		local ddx = p.dogX - self.prevDogX -- 1470
		local ddDepth = p.dogDepth - self.prevDogDepth -- 1471
		self.prevDogX = p.dogX -- 1472
		self.prevDogDepth = p.dogDepth -- 1473
		local dogMove = math.sqrt(ddx * ddx + ddDepth * ddDepth) -- 1474
		local simDt = simSteps * (1 / 60) -- 1475
		local measured = dogMove / math.max(1 / 60, simDt) -- 1476
		local backend = math.sqrt(p.dogVx * p.dogVx + p.dogDepthSpeed * p.dogDepthSpeed) -- 1477
		if measured > 340 then -- 1477
			self.dogSpeed = 0 -- 1479
			self.dogMoving = false -- 1480
		else -- 1480
			local raw = math.min(backend, measured * 1.25 + 6) -- 1482
			self.dogSpeed = self.dogSpeed + (raw - self.dogSpeed) * math.min(1, simDt * 18) -- 1483
			if self.dogSpeed > 8 then -- 1483
				self.dogMoving = true -- 1485
			elseif self.dogSpeed < 3 then -- 1485
				self.dogMoving = false -- 1487
			end -- 1487
		end -- 1487
	end -- 1487
	local targetDogYaw = self.dogYaw >= 0 and 84 or -84 -- 1492
	if p.dogState == "chase" or p.dogState == "ear" then -- 1492
		local vx = p.player.x - p.dogX -- 1494
		local vz = -(p.player.depth - p.dogDepth) -- 1495
		if vx * vx + vz * vz > 1 then -- 1495
			targetDogYaw = wrapYawDeg(math.atan(vx, vz) * (180 / math.pi)) -- 1497
		end -- 1497
	elseif self.dogMoving and p.dogVx * p.dogVx + p.dogDepthSpeed * p.dogDepthSpeed > 4 then -- 1497
		targetDogYaw = wrapYawDeg(math.atan(p.dogVx, -p.dogDepthSpeed) * (180 / math.pi)) -- 1500
	end -- 1500
	self.dogYaw = wrapYawDeg(self.dogYaw + shortestYawDelta(self.dogYaw, targetDogYaw) * math.min(1, dt * 12)) -- 1502
	self.dog.angles = Vec3(0, self.dogYaw, 0) -- 1503
	local nextDogAnim = "walk" -- 1505
	if p.dogState == "ear" then -- 1505
		nextDogAnim = "ear" -- 1507
	elseif p.dogState == "chase" then -- 1507
		nextDogAnim = self.dogMoving and "chase" or "ear" -- 1509
	elseif p.dogState == "sniff" then -- 1509
		nextDogAnim = "sniff" -- 1511
	elseif self.dogMoving then -- 1511
		nextDogAnim = "walk" -- 1513
	else -- 1513
		nextDogAnim = "idle" -- 1515
	end -- 1515
	if self.dogAnim ~= nextDogAnim then -- 1515
		self.dogAnim = nextDogAnim -- 1518
		self.dog:play(nextDogAnim, true) -- 1519
	end -- 1519
	if #self.grasses == 0 then -- 1519
		local gIdx = 0 -- 1524
		do -- 1524
			gIdx = 0 -- 1525
			while gIdx < #FOREST_GRASS_CLUMPS do -- 1525
				local ____self_grasses_7 = self.grasses -- 1525
				____self_grasses_7[#____self_grasses_7 + 1] = mountModel(self.container, PATH_GRASS) -- 1526
				gIdx = gIdx + 1 -- 1525
			end -- 1525
		end -- 1525
	end -- 1525
	local playerLx = p.player.x - p.ox -- 1529
	local activeBushZone = -1 -- 1530
	local zi = 0 -- 1531
	do -- 1531
		zi = 0 -- 1532
		while zi < #FOREST_BUSH_ZONES do -- 1532
			local bz = FOREST_BUSH_ZONES[zi + 1] -- 1533
			local insideZone = playerLx >= bz.x0 and playerLx <= bz.x1 and p.player.depth >= bz.depth.min and p.player.depth <= bz.depth.max and p.player.y <= 14 -- 1534
			if insideZone then -- 1534
				activeBushZone = zi -- 1537
			end -- 1537
			local cx = p.ox + (bz.x0 + bz.x1) * 0.5 -- 1539
			local cy = -(bz.depth.min + bz.depth.max) * 0.5 -- 1540
			local rx = (bz.x1 - bz.x0) * 0.54 -- 1541
			local ry = (bz.depth.max - bz.depth.min) * 0.48 -- 1542
			local shelteredHere = insideZone and p.inBrushCover -- 1543
			groundFx:drawEllipse( -- 1544
				Vec2(cx, cy), -- 1545
				rx + (shelteredHere and 4 or 2), -- 1546
				ry + (shelteredHere and 4 or 2), -- 1547
				shelteredHere and Color(124, 198, 160, 120) or Color(76, 132, 104, 58) -- 1548
			) -- 1548
			groundFx:drawEllipse( -- 1550
				Vec2(cx, cy), -- 1551
				rx, -- 1552
				ry, -- 1553
				shelteredHere and Color(48, 96, 74, 132) or Color(30, 62, 48, 98) -- 1554
			) -- 1554
			zi = zi + 1 -- 1532
		end -- 1532
	end -- 1532
	local movingInBush = activeBushZone >= 0 and (math.abs(p.player.vx) > 8 or math.abs(p.player.depthSpeed) > 8) -- 1557
	if dt > 0 then -- 1557
		if activeBushZone >= 0 and activeBushZone ~= self.prevBushZone then -- 1557
			vfx:spawnBushLeaves(p.player.x, p.player.y, p.player.depth) -- 1560
			self.bushLeafTimer = 0 -- 1561
		elseif movingInBush then -- 1561
			self.bushLeafTimer = self.bushLeafTimer + dt -- 1563
			if self.bushLeafTimer >= 0.42 then -- 1563
				self.bushLeafTimer = 0 -- 1565
				vfx:spawnBushLeaves(p.player.x, p.player.y, p.player.depth) -- 1566
			end -- 1566
		else -- 1566
			self.bushLeafTimer = 0 -- 1569
		end -- 1569
	end -- 1569
	self.prevBushZone = activeBushZone -- 1572
	local gi = 0 -- 1574
	do -- 1574
		gi = 0 -- 1575
		while gi < #FOREST_GRASS_CLUMPS do -- 1575
			local c = FOREST_GRASS_CLUMPS[gi + 1] -- 1576
			local distToPlayer = math.abs(playerLx - c.x) + math.abs(-p.player.depth / 100 - c.z) * 100 -- 1577
			local rustle = c.zoneIdx >= 0 and c.zoneIdx == activeBushZone and distToPlayer < 85 and math.sin(self.time * 11.5 + gi * 1.7) * (movingInBush and 6.8 or 3.2) or 0 -- 1578
			local sway = math.sin(self.time * 1.8 + gi * 1.1) * 2.4 + rustle -- 1581
			local clump = self.grasses[gi + 1] -- 1582
			clump.visible = true -- 1583
			clump.position = Vec3(ox + c.x / 100, 0, c.z) -- 1584
			clump.angles = Vec3(0, c.yaw, sway) -- 1585
			clump.scale = Vec3(c.scaleX, c.scaleY, 1) -- 1586
			gi = gi + 1 -- 1575
		end -- 1575
	end -- 1575
	if #self.twigs == 0 then -- 1575
		local ti = 0 -- 1591
		do -- 1591
			ti = 0 -- 1592
			while ti < #TWIG_OFFSETS do -- 1592
				local ____self_twigs_8 = self.twigs -- 1592
				____self_twigs_8[#____self_twigs_8 + 1] = mountModel(self.container, PATH_TWIG) -- 1593
				ti = ti + 1 -- 1592
			end -- 1592
		end -- 1592
	end -- 1592
	local curTwig = -1 -- 1596
	local ti = 0 -- 1597
	do -- 1597
		ti = 0 -- 1598
		while ti < #TWIG_OFFSETS do -- 1598
			local tx = p.ox + TWIG_OFFSETS[ti + 1] -- 1599
			local m = self.twigs[ti + 1] -- 1600
			m.visible = true -- 1601
			m.position = Vec3(tx / 100, 0.005, 0.06) -- 1602
			m.angles = Vec3(0, ti * 35, 0) -- 1603
			if not p.player.crouch and p.player.y <= 8 and math.abs(p.player.x - tx) <= 18 and math.abs(p.player.depth + 6) <= 24 and (math.abs(p.player.vx) > 10 or math.abs(p.player.depthSpeed) > 10) then -- 1603
				curTwig = ti -- 1607
			end -- 1607
			ti = ti + 1 -- 1598
		end -- 1598
	end -- 1598
	if curTwig >= 0 and curTwig ~= self.lastSnappedTwig then -- 1598
		local tx = p.ox + TWIG_OFFSETS[curTwig + 1] -- 1611
		vfx:spawnWoodSplinters(tx, 4, p.player.depth) -- 1612
	end -- 1612
	self.lastSnappedTwig = curTwig -- 1614
	if self.creekLantern == nil then -- 1614
		self.creekLantern = mountModel(self.container, PATH_LANTERN) -- 1618
	end -- 1618
	self.creekLantern.visible = true -- 1620
	self.creekLantern.position = Vec3(ox + 12.24, 0.48, -0.74) -- 1621
	self.creekLantern.angles = Vec3( -- 1622
		0, -- 1622
		0, -- 1622
		math.sin(self.time * 1.6) * 2.8 -- 1622
	) -- 1622
	local lampX = p.ox + 1224 -- 1624
	local ri = 0 -- 1625
	do -- 1625
		ri = 0 -- 1626
		while ri < 4 do -- 1626
			local phase = self.time * 2.1 + ri * 1.3 -- 1627
			local sx = math.sin(phase) * (4 + ri * 2.5) -- 1628
			local w = 22 - ri * 3.5 -- 1629
			local a = math.floor(135 - ri * 26 + 0.5) -- 1630
			groundFx:drawEllipse( -- 1631
				Vec2(lampX + sx, -26 + ri * 14), -- 1631
				w, -- 1631
				2.2, -- 1631
				Color(246, 214, 146, a) -- 1631
			) -- 1631
			ri = ri + 1 -- 1626
		end -- 1626
	end -- 1626
	glow:drawEllipse( -- 1633
		Vec2( -- 1633
			lampX + math.sin(self.time * 1.7) * 3, -- 1633
			2 -- 1633
		), -- 1633
		20, -- 1633
		2.6, -- 1633
		Color(242, 214, 148, 128) -- 1633
	) -- 1633
	if self.boughL == nil then -- 1633
		self.boughL = mountModel(self.container, PATH_BOUGH) -- 1637
		self.boughR = mountModel(self.container, PATH_BOUGH) -- 1638
	end -- 1638
	local targetReveal = smoothstep(p.ox + 1310, p.ox + 1435, p.player.x) -- 1640
	self.creekReveal = self.creekReveal + (targetReveal - self.creekReveal) * math.min(1, dt * 4.5) -- 1641
	local swayB = math.sin(self.time * 1.4) * 1.8 -- 1642
	self.boughL.visible = true -- 1643
	self.boughL.position = Vec3(ox + 12.7, 1.62 + self.creekReveal * 0.14, -1.32) -- 1644
	self.boughL.angles = Vec3(0, 8 + self.creekReveal * 58, -4 + self.creekReveal * 26 + swayB) -- 1645
	self.boughL.scale = Vec3(1.18, 1, 1) -- 1646
	if self.boughR ~= nil then -- 1646
		self.boughR.visible = true -- 1649
		self.boughR.position = Vec3(ox + 15.7, 1.58 + self.creekReveal * 0.14, -1.32) -- 1650
		self.boughR.angles = Vec3(0, 172 - self.creekReveal * 58, 4 - self.creekReveal * 26 - swayB) -- 1651
		self.boughR.scale = Vec3(1.18, 1, 1) -- 1652
	end -- 1652
end -- 1411
function Xiaoman3DEntities.prototype.getDebugState(self) -- 1656
	return { -- 1657
		room = self.lastRoom, -- 1658
		doorOpenFrac = self.lastTowerState.doorOpenFrac, -- 1659
		basinShakeTimer = self.basinShakeTimer, -- 1660
		creekReveal = self.creekReveal, -- 1661
		scavAnim = self.scavAnim, -- 1662
		dogAnim = self.dogAnim, -- 1663
		guardAnim = self.lastTowerState.guardAnim, -- 1664
		cartAnim = self.cartAnim, -- 1665
		activeRings = self.vfxRef ~= nil and self.vfxRef:getActiveRingCount() or 0, -- 1666
		latchLiftFrac = self.latchLiftFrac, -- 1667
		gateDoorCloseFrac = self.gateDoorCloseFrac, -- 1668
		tower = self.lastTowerState -- 1669
	} -- 1669
end -- 1656
return ____exports -- 1656