-- [ts]: xiaoman3d_actor.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 12
local Color3 = ____Dora.Color3 -- 12
local Model3D = ____Dora.Model3D -- 12
local Node3D = ____Dora.Node3D -- 12
local PointLight3D = ____Dora.PointLight3D -- 12
local Vec3 = ____Dora.Vec3 -- 12
local ____rooms = require("Script.watch.rooms") -- 14
local XIAOMAN_WORLD = ____rooms.XIAOMAN_WORLD -- 14
local XIAOMAN_WORLD_TWIG_XS = ____rooms.XIAOMAN_WORLD_TWIG_XS -- 14
local XIAOMAN_MODEL_PATH = "assets/xiaoman3d/xiaoman.glb" -- 17
local BOTTLE_MODEL_PATH = "assets/xiaoman3d/bottle.glb" -- 18
local TWIG_OFFSETS = {235, 455, 865, 1115} -- 19
--- 朝向符号（glTF +Z 正面，绕 +Y 逆时针旋转 +90° 朝 +X 右侧）。
local YAW_SIGN = 1 -- 22
local function mountModel(parent, path) -- 38
	local m = Model3D(path) -- 39
	if m.parent ~= nil then -- 39
		m:removeFromParent(false) -- 41
	end -- 41
	parent:addChild(m) -- 43
	return m -- 44
end -- 38
local function wrapAngleDeg(deg) -- 47
	local a = deg % 360 -- 48
	if a > 180 then -- 48
		a = a - 360 -- 50
	elseif a < -180 then -- 50
		a = a + 360 -- 52
	end -- 52
	return a -- 54
end -- 47
local function shortestDeltaDeg(fromDeg, toDeg) -- 57
	return wrapAngleDeg(toDeg - fromDeg) -- 58
end -- 57
____exports.Xiaoman3DActor = __TS__Class() -- 61
local Xiaoman3DActor = ____exports.Xiaoman3DActor -- 61
Xiaoman3DActor.name = "Xiaoman3DActor" -- 61
function Xiaoman3DActor.prototype.____constructor(self, root) -- 91
	self.pivot = Node3D() -- 62
	self.personalLight = PointLight3D() -- 65
	self.hasSocket = false -- 66
	self.yawDeg = 58 -- 68
	self.targetYawDeg = 58 -- 69
	self.rollDeg = 0 -- 70
	self.pitchDeg = 0 -- 71
	self.scaleY = 1 -- 72
	self.scaleVel = 0 -- 73
	self.wasOnGround = true -- 74
	self.prevHorizSpeed = 0 -- 75
	self.currentAnim = "" -- 76
	self.animLoop = true -- 77
	self.lastRoomKey = "" -- 78
	self.throwTimer = 0 -- 80
	self.listenTimer = 0 -- 81
	self.prevBottleFly = false -- 82
	self.prevDogState = "" -- 83
	self.prevCartAxle = 0 -- 84
	self.lastTwigIdx = -1 -- 85
	self.animClock = 0 -- 86
	self.idleStillTimer = 0 -- 87
	self.gateWalkTimer = 0 -- 88
	self.prevPhase = "" -- 89
	root:addChild(self.pivot) -- 92
	self.pivot.visible = false -- 93
	self.personalLight.color = Color3(255, 232, 196) -- 96
	self.personalLight.intensity = 0.92 -- 97
	self.personalLight.range = 1.25 -- 98
	self.personalLight.position = Vec3(0, 0.42, 0.36) -- 99
	self.pivot:addChild(self.personalLight) -- 100
end -- 91
function Xiaoman3DActor.prototype.ensureLoaded(self) -- 103
	if self.model ~= nil then -- 103
		return -- 105
	end -- 105
	local m = mountModel(self.pivot, XIAOMAN_MODEL_PATH) -- 107
	self.model = m -- 108
	self.hasSocket = m:hasNode("hand_R_socket") -- 109
	if self.hasSocket then -- 109
		local bottle = Model3D(BOTTLE_MODEL_PATH) -- 112
		if bottle.parent ~= nil then -- 112
			bottle:removeFromParent(false) -- 114
		end -- 114
		bottle.position = Vec3(0, -0.02, 0.025) -- 116
		bottle.scale = Vec3(0.92, 0.92, 0.92) -- 117
		bottle.visible = false -- 118
		m:attachToNode("hand_R_socket", bottle) -- 119
		self.heldBottle = bottle -- 120
	end -- 120
	self:playAnim("idle", true, 1) -- 122
end -- 103
function Xiaoman3DActor.prototype.hide(self) -- 125
	self.pivot.visible = false -- 126
	if self.model ~= nil and not self.model.paused then -- 126
		self.model:pause() -- 128
	end -- 128
end -- 125
function Xiaoman3DActor.prototype.update(self, p, dt, cue) -- 132
	self:ensureLoaded() -- 133
	local a = p.player -- 134
	if not a.alive then -- 134
		self.pivot.visible = false -- 136
		return -- 137
	end -- 137
	self.pivot.visible = true -- 139
	if self.lastRoomKey ~= p.room.key then -- 139
		self.lastRoomKey = p.room.key -- 143
		self.throwTimer = 0 -- 144
		self.listenTimer = 0 -- 145
		self.prevBottleFly = p.bottleFly ~= nil -- 146
		self.prevDogState = p.dogState -- 147
		self.prevCartAxle = p.cartAxle -- 148
		self.lastTwigIdx = -1 -- 149
		self.idleStillTimer = 0 -- 150
		self.gateWalkTimer = 0 -- 151
		self.prevPhase = p.phase -- 152
		self.yawDeg = a.facing >= 0 and 58 or -58 -- 154
		self.targetYawDeg = self.yawDeg -- 155
		self.rollDeg = 0 -- 156
		self.pitchDeg = 0 -- 157
		self.scaleY = 1 -- 158
		self.scaleVel = 0 -- 159
		self.wasOnGround = a.onGround -- 160
		self.prevHorizSpeed = 0 -- 161
	end -- 161
	local paused = p.paused or dt <= 0 -- 164
	local safeDt = paused and 0 or math.min(0.05, dt) -- 165
	if not paused then -- 165
		self.animClock = self.animClock + safeDt -- 167
		local isGate = p.room.key == "gate" or p.room.key == "city_night" -- 168
		if isGate and p.phase == "gate-walk" then -- 168
			if self.prevPhase ~= "gate-walk" then -- 168
				self.gateWalkTimer = 0 -- 171
			end -- 171
			self.gateWalkTimer = self.gateWalkTimer + safeDt -- 173
		else -- 173
			self.gateWalkTimer = 0 -- 175
		end -- 175
		self.prevPhase = p.phase -- 177
	end -- 177
	if self.model ~= nil then -- 177
		if paused then -- 177
			if not self.model.paused then -- 177
				self.model:pause() -- 183
			end -- 183
		elseif self.model.paused then -- 183
			self.model:resume() -- 186
		end -- 186
	end -- 186
	local flying = p.bottleFly ~= nil -- 191
	if flying and not self.prevBottleFly then -- 191
		self.throwTimer = 0.44 -- 193
	end -- 193
	self.prevBottleFly = flying -- 195
	if not paused then -- 195
		if self.throwTimer > 0 then -- 195
			self.throwTimer = math.max(0, self.throwTimer - safeDt) -- 199
		end -- 199
		if self.listenTimer > 0 then -- 199
			self.listenTimer = math.max(0, self.listenTimer - safeDt) -- 202
		end -- 202
	end -- 202
	local horizSpeed = math.sqrt(a.vx * a.vx + a.depthSpeed * a.depthSpeed) -- 206
	local isWorld = p.room.key == "xiaoman_journey" -- 207
	if p.room.key == "forest" or isWorld then -- 207
		if p.dogState == "ear" and self.prevDogState ~= "ear" then -- 207
			self.listenTimer = 0.72 -- 210
		end -- 210
		local curTwig = -1 -- 212
		if not a.crouch and a.y <= 8 and horizSpeed > 12 then -- 212
			local i = 0 -- 214
			if isWorld then -- 214
				do -- 214
					i = 0 -- 216
					while i < #XIAOMAN_WORLD_TWIG_XS do -- 216
						if math.abs(a.x - XIAOMAN_WORLD_TWIG_XS[i + 1]) <= 18 then -- 216
							curTwig = i -- 218
							break -- 219
						end -- 219
						i = i + 1 -- 216
					end -- 216
				end -- 216
			else -- 216
				do -- 216
					i = 0 -- 223
					while i < #TWIG_OFFSETS do -- 223
						if math.abs(a.x - (p.ox + TWIG_OFFSETS[i + 1])) <= 18 then -- 223
							curTwig = i -- 225
							break -- 226
						end -- 226
						i = i + 1 -- 223
					end -- 223
				end -- 223
			end -- 223
		end -- 223
		if curTwig >= 0 and curTwig ~= self.lastTwigIdx then -- 223
			self.listenTimer = 0.65 -- 232
		end -- 232
		self.lastTwigIdx = curTwig -- 234
	end -- 234
	self.prevDogState = p.dogState -- 236
	local movingNow = horizSpeed > 2.5 or not a.onGround or p.gripping or p.aimHold > 0 or a.crouch -- 239
	local inTowerPhase = p.room.key == "tower" or isWorld and (string.find(p.phase, "tower-", nil, true) or 0) - 1 == 0 -- 240
	if not paused then -- 240
		if movingNow or p.room.key == "gate" or inTowerPhase then -- 240
			self.idleStillTimer = 0 -- 243
		else -- 243
			self.idleStillTimer = self.idleStillTimer + safeDt -- 245
		end -- 245
	end -- 245
	local behindImpulse = cue and cue.gate.behindGateImpulse or 0 -- 248
	local clothMem = cue and cue.outside.clothMemoryT or 0 -- 249
	local underTableFear = (p.room.key == "village" and a.x >= p.ox + 286 and a.x <= p.ox + 432 or isWorld and a.x >= XIAOMAN_WORLD.villageTableX0 - 18 and a.x <= XIAOMAN_WORLD.villageTableX1 + 16) and a.crouch and (p.scavState == "chase" or p.scavState == "turn" or math.abs(p.scavX - a.x) <= 220) -- 250
	local emotionPitch = 0 -- 256
	if a.onGround and not p.gripping and not a.crouch then -- 256
		if isWorld then -- 256
			if a.x < XIAOMAN_WORLD.outsideEndX then -- 256
				emotionPitch = 4.2 * (1 - math.sin(math.max( -- 260
					0, -- 260
					math.min(1, clothMem) -- 260
				) * math.pi) * 0.8) -- 260
			elseif a.x < XIAOMAN_WORLD.culvertX1 then -- 260
				emotionPitch = 5.8 -- 262
			elseif a.x < XIAOMAN_WORLD.towerApproachX then -- 262
				local creekFade = math.max( -- 264
					0, -- 264
					math.min(1, (a.x - (XIAOMAN_WORLD.forestOffset + 1140)) / 260) -- 264
				) -- 264
				emotionPitch = 6.6 * (1 - creekFade) -- 265
			end -- 265
		elseif p.room.key == "outside" then -- 265
			emotionPitch = 4.2 * (1 - math.sin(math.max( -- 268
				0, -- 268
				math.min(1, clothMem) -- 268
			) * math.pi) * 0.8) -- 268
		elseif p.room.key == "village" then -- 268
			emotionPitch = 5.8 -- 270
		elseif p.room.key == "forest" then -- 270
			local creekFade = math.max( -- 272
				0, -- 272
				math.min(1, (a.x - (p.ox + 1140)) / 260) -- 272
			) -- 272
			emotionPitch = 6.6 * (1 - creekFade) -- 273
		elseif p.room.key == "gate" and p.phase == "gate-count" and p.countTick >= 652 then -- 273
			emotionPitch = 4.8 -- 275
		end -- 275
	end -- 275
	self.targetYawDeg = self:computeTargetYaw(p, horizSpeed) -- 279
	if not paused then -- 279
		local diff = shortestDeltaDeg(self.yawDeg, self.targetYawDeg) -- 281
		local turnRate = math.min(1, safeDt * 13.5) -- 282
		local stepYaw = diff * turnRate -- 283
		self.yawDeg = wrapAngleDeg(self.yawDeg + stepYaw) -- 284
		local yawVel = safeDt > 0.0005 and stepYaw / safeDt or 0 -- 287
		local speedGain = math.min(1, horizSpeed / 120) -- 288
		local targetRoll = math.max( -- 289
			-9, -- 289
			math.min(9, -yawVel * 0.032 * speedGain) -- 289
		) -- 289
		if underTableFear then -- 289
			targetRoll = targetRoll + math.sin(self.animClock * 42) * 1.9 -- 291
		elseif p.room.key == "gate" and behindImpulse > 0.12 then -- 291
			targetRoll = targetRoll + math.sin(self.animClock * 46) * (3.2 * behindImpulse) -- 293
		end -- 293
		self.rollDeg = self.rollDeg + (targetRoll - self.rollDeg) * math.min(1, safeDt * 14) -- 295
		local accel = safeDt > 0.0005 and (horizSpeed - self.prevHorizSpeed) / safeDt or 0 -- 298
		local targetPitch = a.onGround and not p.gripping and not a.crouch and math.max( -- 299
			-6, -- 299
			math.min(10, accel * 0.008 + emotionPitch) -- 300
		) or 0 -- 300
		self.pitchDeg = self.pitchDeg + (targetPitch - self.pitchDeg) * math.min(1, safeDt * 12) -- 302
		self.prevHorizSpeed = horizSpeed -- 303
		if self.wasOnGround and not a.onGround and a.vy > 30 then -- 303
			self.scaleY = 1.12 -- 307
			self.scaleVel = 0.6 -- 308
		elseif not self.wasOnGround and a.onGround then -- 308
			self.scaleY = 0.86 -- 310
			self.scaleVel = -1.2 -- 311
		elseif p.room.key == "gate" and behindImpulse > 0.75 and self.scaleY > 0.94 then -- 311
			self.scaleY = 0.91 -- 313
			self.scaleVel = -0.6 -- 314
		end -- 314
		self.wasOnGround = a.onGround -- 316
		local spForce = (1 - self.scaleY) * 190 - self.scaleVel * 22 -- 317
		self.scaleVel = self.scaleVel + spForce * safeDt -- 318
		self.scaleY = math.max( -- 319
			0.82, -- 319
			math.min(1.16, self.scaleY + self.scaleVel * safeDt) -- 319
		) -- 319
		if math.abs(self.scaleY - 1) < 0.002 and math.abs(self.scaleVel) < 0.01 then -- 319
			self.scaleY = 1 -- 321
			self.scaleVel = 0 -- 322
		end -- 322
	end -- 322
	local visX = a.x / 100 -- 327
	local visY = a.y / 100 -- 328
	local visZ = -a.depth / 100 -- 329
	local towerOx = isWorld and XIAOMAN_WORLD.towerOffset / 100 or p.ox / 100 -- 330
	if inTowerPhase and (p.phase == "tower-given" or p.phase == "tower-end") then -- 330
		visX = towerOx + 5.36 -- 332
		visY = 0 -- 333
		visZ = 0.26 -- 334
	elseif inTowerPhase and p.phase == "tower-desk" and p.deskHold > 0 and visX > towerOx + 5.42 and math.abs(visZ) < 0.46 then -- 334
		visX = towerOx + 5.42 -- 336
		visZ = 0.24 -- 337
	end -- 337
	self.pivot.position = Vec3(visX, visY, visZ) -- 339
	if self.model ~= nil then -- 339
		self.model.angles = Vec3(self.pitchDeg, self.yawDeg * YAW_SIGN, self.rollDeg) -- 341
		local xzScale = 1 / math.sqrt(math.max(0.75, self.scaleY)) -- 342
		self.model.scale = Vec3(xzScale, self.scaleY, xzScale) -- 343
	end -- 343
	local inShadowCover = a.crouch or p.room.key == "village" and a.x >= p.ox + 290 and a.x <= p.ox + 430 or p.room.key == "outside" and a.y < 60 and a.x >= p.ox + 250 and a.x <= p.ox + 400 or isWorld and (a.y < 60 and a.x >= XIAOMAN_WORLD.outsideArchX0 - 30 and a.x <= XIAOMAN_WORLD.outsideArchX1 + 40 or a.x >= XIAOMAN_WORLD.villageTableX0 - 14 and a.x <= XIAOMAN_WORLD.villageTableX1 + 14 or a.x >= XIAOMAN_WORLD.culvertX0 - 10 and a.x <= XIAOMAN_WORLD.culvertX1 + 10 or a.x >= XIAOMAN_WORLD.forestBurrowX0 - 10 and a.x <= XIAOMAN_WORLD.forestBurrowX1 + 10) -- 347
	local lightR = 204 -- 356
	local lightG = 216 -- 357
	local lightB = 234 -- 358
	local lightInt = inShadowCover and 0.86 or 0.62 -- 359
	if p.room.key == "gate" or p.room.key == "city_night" then -- 359
		local m = math.max( -- 361
			0, -- 361
			math.min(1, cue and cue.gate.effectiveMorph or 0) -- 361
		) -- 361
		lightR = math.floor(240 + (196 - 240) * m + 0.5) -- 362
		lightG = math.floor(218 + (212 - 218) * m + 0.5) -- 363
		lightB = math.floor(188 + (236 - 188) * m + 0.5) -- 364
		lightInt = 0.76 - 0.2 * m + behindImpulse * 0.14 -- 365
	elseif isWorld then -- 365
		if inTowerPhase then -- 365
			local indoors = p.towerDoorOpen or p.phase == "tower-desk" or p.phase == "tower-given" or p.phase == "tower-end" -- 368
			lightR = indoors and 255 or 212 -- 369
			lightG = indoors and 224 or 218 -- 370
			lightB = indoors and 176 or 230 -- 371
			lightInt = indoors and 0.96 or 0.7 -- 372
		elseif a.x >= XIAOMAN_WORLD.culvertX1 then -- 372
			local creekWarm = math.max( -- 374
				0, -- 374
				math.min(1, (a.x - (XIAOMAN_WORLD.forestOffset + 1140)) / 280) -- 374
			) -- 374
			lightR = math.floor(188 + (242 - 188) * creekWarm + 0.5) -- 375
			lightG = math.floor(212 + (214 - 212) * creekWarm + 0.5) -- 376
			lightB = math.floor(218 + (174 - 218) * creekWarm + 0.5) -- 377
			lightInt = (inShadowCover and 0.8 or 0.58) + creekWarm * 0.2 -- 378
		elseif a.x >= XIAOMAN_WORLD.outsideEndX then -- 378
			lightR = 186 -- 380
			lightG = 204 -- 381
			lightB = 228 -- 382
			lightInt = inShadowCover and 0.82 or 0.56 -- 383
		else -- 383
			local memW = math.sin(math.max( -- 385
				0, -- 385
				math.min(1, clothMem) -- 385
			) * math.pi) -- 385
			lightR = math.floor(198 + (255 - 198) * memW + 0.5) -- 386
			lightG = math.floor(214 + (216 - 214) * memW + 0.5) -- 387
			lightB = math.floor(236 + (152 - 236) * memW + 0.5) -- 388
			lightInt = (inShadowCover and 0.84 or 0.62) + memW * 0.34 -- 389
		end -- 389
	elseif p.room.key == "outside" then -- 389
		local memW = math.sin(math.max( -- 392
			0, -- 392
			math.min(1, clothMem) -- 392
		) * math.pi) -- 392
		lightR = math.floor(198 + (255 - 198) * memW + 0.5) -- 393
		lightG = math.floor(214 + (216 - 214) * memW + 0.5) -- 394
		lightB = math.floor(236 + (152 - 236) * memW + 0.5) -- 395
		lightInt = (inShadowCover and 0.84 or 0.62) + memW * 0.34 -- 396
	elseif p.room.key == "village" then -- 396
		lightR = 186 -- 398
		lightG = 204 -- 399
		lightB = 228 -- 400
		lightInt = inShadowCover and 0.82 or 0.56 -- 401
	elseif p.room.key == "forest" then -- 401
		local creekWarm = math.max( -- 403
			0, -- 403
			math.min(1, (a.x - (p.ox + 1140)) / 280) -- 403
		) -- 403
		lightR = math.floor(188 + (242 - 188) * creekWarm + 0.5) -- 404
		lightG = math.floor(212 + (214 - 212) * creekWarm + 0.5) -- 405
		lightB = math.floor(218 + (174 - 218) * creekWarm + 0.5) -- 406
		lightInt = (inShadowCover and 0.8 or 0.58) + creekWarm * 0.2 -- 407
	elseif p.room.key == "tower" then -- 407
		local indoors = p.towerDoorOpen or p.phase == "tower-desk" or p.phase == "tower-given" or p.phase == "tower-end" -- 409
		lightR = indoors and 255 or 212 -- 410
		lightG = indoors and 224 or 218 -- 411
		lightB = indoors and 176 or 230 -- 412
		lightInt = indoors and 0.96 or 0.7 -- 413
	end -- 413
	self.personalLight.color = Color3(lightR, lightG, lightB) -- 415
	self.personalLight.intensity = lightInt -- 416
	self.personalLight.position = Vec3(0, a.crouch and 0.28 or 0.42, 0.34) -- 417
	if self.heldBottle ~= nil then -- 417
		self.heldBottle.visible = (p.room.key == "village" or isWorld) and p.hasBottle and not flying -- 421
	end -- 421
	local cartDelta = math.abs(p.cartAxle - self.prevCartAxle) -- 425
	if not paused then -- 425
		self.prevCartAxle = p.cartAxle -- 427
	end -- 427
	self:selectAnimation(p, horizSpeed, cartDelta) -- 429
end -- 132
function Xiaoman3DActor.prototype.computeTargetYaw(self, p, horizSpeed) -- 432
	local a = p.player -- 433
	if p.room.key == "gate" or p.room.key == "city_night" then -- 433
		if p.phase == "gate-count" then -- 433
			if p.countTick >= 1080 and p.countTick < 1440 then -- 433
				return -86 -- 438
			end -- 438
			if p.countTick >= 1440 then -- 438
				return 62 -- 441
			end -- 441
			return -74 -- 443
		end -- 443
		if p.phase == "gate-walk" and self.gateWalkTimer > 0.2 and self.gateWalkTimer < 0.95 then -- 443
			return -36 -- 446
		end -- 446
		if p.phase == "gate-wait" or p.phase == "gate-hand" then -- 446
			return -78 -- 449
		end -- 449
	end -- 449
	if p.room.key == "tower" or p.room.key == "xiaoman_journey" and (string.find(p.phase, "tower-", nil, true) or 0) - 1 == 0 then -- 449
		if p.phase == "tower-knock" or p.phase == "tower-open" then -- 449
			return 104 -- 454
		end -- 454
		if p.deskHold > 0 or p.phase == "tower-given" then -- 454
			return 82 -- 457
		end -- 457
		if p.phase == "tower-end" then -- 457
			return 128 -- 460
		end -- 460
	end -- 460
	if p.gripping then -- 460
		local axleX = p.cartAxle -- 464
		return axleX <= a.x and -76 or 76 -- 465
	end -- 465
	if p.hasBottle and p.aimHold > 0 and p.bottleAimX >= 0 then -- 465
		local dx = p.bottleAimX - a.x -- 468
		local dz = a.depth - p.bottleAimDepth -- 469
		return wrapAngleDeg(math.atan(dx, dz) * (180 / math.pi)) -- 470
	end -- 470
	if self.throwTimer > 0 and p.bottleFly ~= nil then -- 470
		local flight = p.bottleFly -- 473
		return wrapAngleDeg(math.atan(flight.target.x - flight.x0, flight.startDepth - flight.target.depth) * (180 / math.pi)) -- 474
	end -- 474
	if horizSpeed > 2.5 then -- 474
		local velX = a.vx -- 480
		local velZ = -a.depthSpeed -- 481
		return wrapAngleDeg(math.atan(velX, velZ) * (180 / math.pi)) -- 482
	end -- 482
	if self.idleStillTimer >= 2.6 and (p.room.key == "outside" or p.room.key == "village" or p.room.key == "forest" or p.room.key == "xiaoman_journey" and p.phase == "journey") then -- 482
		return -64 -- 490
	end -- 490
	return self.targetYawDeg -- 493
end -- 432
function Xiaoman3DActor.prototype.selectAnimation(self, p, horizSpeed, cartDelta) -- 496
	local a = p.player -- 497
	local next = "idle" -- 498
	local loop = true -- 499
	local speed = 1 -- 500
	if (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-count" and p.countTick >= 738 and p.countTick < 1440 then -- 500
		next = "listen" -- 503
		loop = true -- 504
		speed = p.countTick >= 1080 and 0.85 or 0.72 -- 505
	elseif (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-wait" then -- 505
		next = "listen" -- 507
		loop = true -- 508
		speed = 0.78 -- 509
	elseif (p.room.key == "tower" or p.room.key == "xiaoman_journey") and p.phase == "tower-knock" then -- 509
		next = "knock" -- 511
		loop = true -- 512
		speed = 1.05 -- 513
	elseif (p.room.key == "tower" or p.room.key == "xiaoman_journey") and (p.deskHold > 0 or p.phase == "tower-given") then -- 513
		next = "offer" -- 515
		loop = true -- 516
		speed = 0.95 -- 517
	elseif self.throwTimer > 0 then -- 517
		next = "throw" -- 519
		loop = false -- 520
		speed = 1.15 -- 521
	elseif p.hasBottle and p.aimHold > 0 then -- 521
		next = "aim" -- 523
		loop = true -- 524
		speed = 1 -- 525
	elseif p.gripping then -- 525
		next = cartDelta > 0.05 and "pull_walk" or "pull_idle" -- 527
		loop = true -- 528
		speed = cartDelta > 0.05 and 1.05 or 0.9 -- 529
	elseif not a.onGround then -- 529
		next = "jump" -- 531
		loop = true -- 532
		speed = 1 -- 533
	elseif a.crouch then -- 533
		next = horizSpeed > 8 and "crouch_walk" or "crouch_idle" -- 535
		loop = true -- 536
		speed = horizSpeed > 8 and math.max( -- 537
			0.75, -- 537
			math.min(1.25, horizSpeed / 78) -- 537
		) or 1 -- 537
	elseif (self.listenTimer > 0 or self.idleStillTimer >= 3) and horizSpeed <= 8 then -- 537
		next = "listen" -- 539
		loop = true -- 540
		speed = self.listenTimer > 0 and 1 or 0.78 -- 541
	elseif horizSpeed > 135 then -- 541
		next = "run" -- 543
		loop = true -- 544
		speed = math.max( -- 545
			0.95, -- 545
			math.min(1.3, horizSpeed / 160) -- 545
		) -- 545
	elseif horizSpeed > 8 then -- 545
		next = "walk" -- 547
		loop = true -- 548
		local gateEase = (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-walk" and math.max( -- 549
			0.62, -- 550
			math.min(1, 0.62 + self.gateWalkTimer * 0.28) -- 550
		) or 1 -- 550
		speed = math.max( -- 552
			0.62, -- 552
			math.min(1.18, horizSpeed / 112 * gateEase) -- 552
		) -- 552
	else -- 552
		next = "idle" -- 554
		loop = true -- 555
		speed = 1 -- 556
	end -- 556
	self:playAnim(next, loop, speed) -- 559
end -- 496
function Xiaoman3DActor.prototype.playAnim(self, name, loop, speed) -- 562
	local m = self.model -- 563
	if m == nil then -- 563
		return -- 565
	end -- 565
	m.speed = speed -- 567
	if self.currentAnim ~= name or self.animLoop ~= loop then -- 567
		self.currentAnim = name -- 569
		self.animLoop = loop -- 570
		m:play(name, loop) -- 571
	end -- 571
end -- 562
function Xiaoman3DActor.prototype.getDebugState(self, p) -- 575
	local pos = self.pivot.position -- 576
	return { -- 577
		loaded = self.model ~= nil, -- 578
		visible = self.pivot.visible, -- 579
		yawDeg = self.yawDeg, -- 580
		targetYawDeg = self.targetYawDeg, -- 581
		animName = self.currentAnim, -- 582
		animCount = self.model ~= nil and self.model.animationCount or 0, -- 583
		hasHandSocket = self.hasSocket, -- 584
		bottleInHand = self.heldBottle ~= nil and self.heldBottle.visible, -- 585
		worldX = p ~= nil and p.player.x or pos.x * 100, -- 586
		worldY = p ~= nil and p.player.y or pos.y * 100, -- 587
		worldZ = p ~= nil and -p.player.depth or pos.z * 100 -- 588
	} -- 588
end -- 575
return ____exports -- 575