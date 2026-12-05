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
local XIAOMAN_MODEL_PATH = "assets/xiaoman3d/xiaoman.glb" -- 16
local BOTTLE_MODEL_PATH = "assets/xiaoman3d/bottle.glb" -- 17
local TWIG_OFFSETS = {235, 455, 865, 1115} -- 18
--- 朝向符号（glTF +Z 正面，绕 +Y 逆时针旋转 +90° 朝 +X 右侧）。
local YAW_SIGN = 1 -- 21
local function mountModel(parent, path) -- 37
	local m = Model3D(path) -- 38
	if m.parent ~= nil then -- 39
		m:removeFromParent(false) -- 40
	end -- 40
	parent:addChild(m) -- 42
	return m -- 43
end -- 37
local function wrapAngleDeg(deg) -- 46
	local a = deg % 360 -- 47
	if a > 180 then -- 48
		a = a - 360 -- 49
	elseif a < -180 then -- 50
		a = a + 360 -- 51
	end -- 51
	return a -- 53
end -- 46
local function shortestDeltaDeg(fromDeg, toDeg) -- 56
	return wrapAngleDeg(toDeg - fromDeg) -- 57
end -- 56
____exports.Xiaoman3DActor = __TS__Class() -- 60
local Xiaoman3DActor = ____exports.Xiaoman3DActor -- 60
Xiaoman3DActor.name = "Xiaoman3DActor" -- 60
function Xiaoman3DActor.prototype.____constructor(self, root) -- 90
	self.pivot = Node3D() -- 61
	self.personalLight = PointLight3D() -- 64
	self.hasSocket = false -- 65
	self.yawDeg = 58 -- 67
	self.targetYawDeg = 58 -- 68
	self.rollDeg = 0 -- 69
	self.pitchDeg = 0 -- 70
	self.scaleY = 1 -- 71
	self.scaleVel = 0 -- 72
	self.wasOnGround = true -- 73
	self.prevHorizSpeed = 0 -- 74
	self.currentAnim = "" -- 75
	self.animLoop = true -- 76
	self.lastRoomKey = "" -- 77
	self.throwTimer = 0 -- 79
	self.listenTimer = 0 -- 80
	self.prevBottleFly = false -- 81
	self.prevDogState = "" -- 82
	self.prevCartAxle = 0 -- 83
	self.lastTwigIdx = -1 -- 84
	self.animClock = 0 -- 85
	self.idleStillTimer = 0 -- 86
	self.gateWalkTimer = 0 -- 87
	self.prevPhase = "" -- 88
	root:addChild(self.pivot) -- 91
	self.pivot.visible = false -- 92
	self.personalLight.color = Color3(255, 232, 196) -- 95
	self.personalLight.intensity = 0.92 -- 96
	self.personalLight.range = 1.25 -- 97
	self.personalLight.position = Vec3(0, 0.42, 0.36) -- 98
	self.pivot:addChild(self.personalLight) -- 99
end -- 90
function Xiaoman3DActor.prototype.ensureLoaded(self) -- 102
	if self.model ~= nil then -- 103
		return -- 104
	end -- 104
	local m = mountModel(self.pivot, XIAOMAN_MODEL_PATH) -- 106
	self.model = m -- 107
	self.hasSocket = m:hasNode("hand_R_socket") -- 108
	if self.hasSocket then -- 110
		local bottle = Model3D(BOTTLE_MODEL_PATH) -- 111
		if bottle.parent ~= nil then -- 112
			bottle:removeFromParent(false) -- 113
		end -- 113
		bottle.position = Vec3(0, -0.02, 0.025) -- 115
		bottle.scale = Vec3(0.92, 0.92, 0.92) -- 116
		bottle.visible = false -- 117
		m:attachToNode("hand_R_socket", bottle) -- 118
		self.heldBottle = bottle -- 119
	end -- 119
	self:playAnim("idle", true, 1) -- 121
end -- 102
function Xiaoman3DActor.prototype.hide(self) -- 124
	self.pivot.visible = false -- 125
	if self.model ~= nil and not self.model.paused then -- 126
		self.model:pause() -- 127
	end -- 127
end -- 124
function Xiaoman3DActor.prototype.update(self, p, dt, cue) -- 131
	self:ensureLoaded() -- 132
	local a = p.player -- 133
	if not a.alive then -- 134
		self.pivot.visible = false -- 135
		return -- 136
	end -- 136
	self.pivot.visible = true -- 138
	if self.lastRoomKey ~= p.room.key then -- 141
		self.lastRoomKey = p.room.key -- 142
		self.throwTimer = 0 -- 143
		self.listenTimer = 0 -- 144
		self.prevBottleFly = p.bottleFly ~= nil -- 145
		self.prevDogState = p.dogState -- 146
		self.prevCartAxle = p.cartAxle -- 147
		self.lastTwigIdx = -1 -- 148
		self.idleStillTimer = 0 -- 149
		self.gateWalkTimer = 0 -- 150
		self.prevPhase = p.phase -- 151
		self.yawDeg = a.facing >= 0 and 58 or -58 -- 153
		self.targetYawDeg = self.yawDeg -- 154
		self.rollDeg = 0 -- 155
		self.pitchDeg = 0 -- 156
		self.scaleY = 1 -- 157
		self.scaleVel = 0 -- 158
		self.wasOnGround = a.onGround -- 159
		self.prevHorizSpeed = 0 -- 160
	end -- 160
	local paused = p.paused or dt <= 0 -- 163
	local safeDt = paused and 0 or math.min(0.05, dt) -- 164
	if not paused then -- 165
		self.animClock = self.animClock + safeDt -- 166
		local isGate = p.room.key == "gate" or p.room.key == "city_night" -- 167
		if isGate and p.phase == "gate-walk" then -- 168
			if self.prevPhase ~= "gate-walk" then -- 169
				self.gateWalkTimer = 0 -- 170
			end -- 170
			self.gateWalkTimer = self.gateWalkTimer + safeDt -- 172
		else -- 172
			self.gateWalkTimer = 0 -- 174
		end -- 174
		self.prevPhase = p.phase -- 176
	end -- 176
	if self.model ~= nil then -- 179
		if paused then -- 180
			if not self.model.paused then -- 181
				self.model:pause() -- 182
			end -- 182
		elseif self.model.paused then -- 184
			self.model:resume() -- 185
		end -- 185
	end -- 185
	local flying = p.bottleFly ~= nil -- 190
	if flying and not self.prevBottleFly then -- 191
		self.throwTimer = 0.44 -- 192
	end -- 192
	self.prevBottleFly = flying -- 194
	if not paused then -- 196
		if self.throwTimer > 0 then -- 197
			self.throwTimer = math.max(0, self.throwTimer - safeDt) -- 198
		end -- 198
		if self.listenTimer > 0 then -- 200
			self.listenTimer = math.max(0, self.listenTimer - safeDt) -- 201
		end -- 201
	end -- 201
	local horizSpeed = math.sqrt(a.vx * a.vx + a.depthSpeed * a.depthSpeed) -- 205
	if p.room.key == "forest" then -- 206
		if p.dogState == "ear" and self.prevDogState ~= "ear" then -- 207
			self.listenTimer = 0.72 -- 208
		end -- 208
		local curTwig = -1 -- 210
		if not a.crouch and a.y <= 8 and horizSpeed > 12 then -- 211
			local i = 0 -- 212
			do -- 212
				i = 0 -- 213
				while i < #TWIG_OFFSETS do -- 213
					if math.abs(a.x - (p.ox + TWIG_OFFSETS[i + 1])) <= 18 then -- 214
						curTwig = i -- 215
						break -- 216
					end -- 216
					i = i + 1 -- 213
				end -- 213
			end -- 213
		end -- 213
		if curTwig >= 0 and curTwig ~= self.lastTwigIdx then -- 220
			self.listenTimer = 0.65 -- 221
		end -- 221
		self.lastTwigIdx = curTwig -- 223
	end -- 223
	self.prevDogState = p.dogState -- 225
	local movingNow = horizSpeed > 2.5 or not a.onGround or p.gripping or p.aimHold > 0 or a.crouch -- 228
	if not paused then -- 229
		if movingNow or p.room.key == "gate" or p.room.key == "tower" then -- 230
			self.idleStillTimer = 0 -- 231
		else -- 231
			self.idleStillTimer = self.idleStillTimer + safeDt -- 233
		end -- 233
	end -- 233
	local behindImpulse = cue and cue.gate.behindGateImpulse or 0 -- 236
	local clothMem = cue and cue.outside.clothMemoryT or 0 -- 237
	local underTableFear = p.room.key == "village" and a.crouch and a.x >= p.ox + 286 and a.x <= p.ox + 432 and (p.scavState == "chase" or p.scavState == "turn" or math.abs(p.scavX - a.x) <= 220) -- 238
	local emotionPitch = 0 -- 245
	if a.onGround and not p.gripping and not a.crouch then -- 246
		if p.room.key == "outside" then -- 247
			emotionPitch = 4.2 * (1 - math.sin(math.max( -- 248
				0, -- 248
				math.min(1, clothMem) -- 248
			) * math.pi) * 0.8) -- 248
		elseif p.room.key == "village" then -- 249
			emotionPitch = 5.8 -- 250
		elseif p.room.key == "forest" then -- 251
			local creekFade = math.max( -- 252
				0, -- 252
				math.min(1, (a.x - (p.ox + 1140)) / 260) -- 252
			) -- 252
			emotionPitch = 6.6 * (1 - creekFade) -- 253
		elseif p.room.key == "gate" and p.phase == "gate-count" and p.countTick >= 652 then -- 254
			emotionPitch = 4.8 -- 255
		end -- 255
	end -- 255
	self.targetYawDeg = self:computeTargetYaw(p, horizSpeed) -- 259
	if not paused then -- 260
		local diff = shortestDeltaDeg(self.yawDeg, self.targetYawDeg) -- 261
		local turnRate = math.min(1, safeDt * 13.5) -- 262
		local stepYaw = diff * turnRate -- 263
		self.yawDeg = wrapAngleDeg(self.yawDeg + stepYaw) -- 264
		local yawVel = safeDt > 0.0005 and stepYaw / safeDt or 0 -- 267
		local speedGain = math.min(1, horizSpeed / 120) -- 268
		local targetRoll = math.max( -- 269
			-9, -- 269
			math.min(9, -yawVel * 0.032 * speedGain) -- 269
		) -- 269
		if underTableFear then -- 270
			targetRoll = targetRoll + math.sin(self.animClock * 42) * 1.9 -- 271
		elseif p.room.key == "gate" and behindImpulse > 0.12 then -- 272
			targetRoll = targetRoll + math.sin(self.animClock * 46) * (3.2 * behindImpulse) -- 273
		end -- 273
		self.rollDeg = self.rollDeg + (targetRoll - self.rollDeg) * math.min(1, safeDt * 14) -- 275
		local accel = safeDt > 0.0005 and (horizSpeed - self.prevHorizSpeed) / safeDt or 0 -- 278
		local targetPitch = a.onGround and not p.gripping and not a.crouch and math.max( -- 279
			-6, -- 280
			math.min(10, accel * 0.008 + emotionPitch) -- 280
		) or 0 -- 281
		self.pitchDeg = self.pitchDeg + (targetPitch - self.pitchDeg) * math.min(1, safeDt * 12) -- 282
		self.prevHorizSpeed = horizSpeed -- 283
		if self.wasOnGround and not a.onGround and a.vy > 30 then -- 286
			self.scaleY = 1.12 -- 287
			self.scaleVel = 0.6 -- 288
		elseif not self.wasOnGround and a.onGround then -- 289
			self.scaleY = 0.86 -- 290
			self.scaleVel = -1.2 -- 291
		elseif p.room.key == "gate" and behindImpulse > 0.75 and self.scaleY > 0.94 then -- 292
			self.scaleY = 0.91 -- 293
			self.scaleVel = -0.6 -- 294
		end -- 294
		self.wasOnGround = a.onGround -- 296
		local spForce = (1 - self.scaleY) * 190 - self.scaleVel * 22 -- 297
		self.scaleVel = self.scaleVel + spForce * safeDt -- 298
		self.scaleY = math.max( -- 299
			0.82, -- 299
			math.min(1.16, self.scaleY + self.scaleVel * safeDt) -- 299
		) -- 299
		if math.abs(self.scaleY - 1) < 0.002 and math.abs(self.scaleVel) < 0.01 then -- 300
			self.scaleY = 1 -- 301
			self.scaleVel = 0 -- 302
		end -- 302
	end -- 302
	local visX = a.x / 100 -- 307
	local visY = a.y / 100 -- 308
	local visZ = -a.depth / 100 -- 309
	if p.room.key == "tower" and (p.phase == "tower-given" or p.phase == "tower-end") then -- 310
		visX = p.ox / 100 + 5.36 -- 311
		visY = 0 -- 312
		visZ = 0.26 -- 313
	elseif p.room.key == "tower" and p.phase == "tower-desk" and p.deskHold > 0 and visX > p.ox / 100 + 5.42 and math.abs(visZ) < 0.46 then -- 314
		visX = p.ox / 100 + 5.42 -- 315
		visZ = 0.24 -- 316
	end -- 316
	self.pivot.position = Vec3(visX, visY, visZ) -- 318
	if self.model ~= nil then -- 319
		self.model.angles = Vec3(self.pitchDeg, self.yawDeg * YAW_SIGN, self.rollDeg) -- 320
		local xzScale = 1 / math.sqrt(math.max(0.75, self.scaleY)) -- 321
		self.model.scale = Vec3(xzScale, self.scaleY, xzScale) -- 322
	end -- 322
	local inShadowCover = a.crouch or p.room.key == "village" and a.x >= p.ox + 290 and a.x <= p.ox + 430 or p.room.key == "outside" and a.y < 60 and a.x >= p.ox + 250 and a.x <= p.ox + 400 -- 326
	local lightR = 204 -- 329
	local lightG = 216 -- 330
	local lightB = 234 -- 331
	local lightInt = inShadowCover and 0.86 or 0.62 -- 332
	if p.room.key == "gate" or p.room.key == "city_night" then -- 333
		local m = math.max( -- 334
			0, -- 334
			math.min(1, cue and cue.gate.effectiveMorph or 0) -- 334
		) -- 334
		lightR = math.floor(240 + (196 - 240) * m + 0.5) -- 335
		lightG = math.floor(218 + (212 - 218) * m + 0.5) -- 336
		lightB = math.floor(188 + (236 - 188) * m + 0.5) -- 337
		lightInt = 0.76 - 0.2 * m + behindImpulse * 0.14 -- 338
	elseif p.room.key == "outside" then -- 339
		local memW = math.sin(math.max( -- 340
			0, -- 340
			math.min(1, clothMem) -- 340
		) * math.pi) -- 340
		lightR = math.floor(198 + (255 - 198) * memW + 0.5) -- 341
		lightG = math.floor(214 + (216 - 214) * memW + 0.5) -- 342
		lightB = math.floor(236 + (152 - 236) * memW + 0.5) -- 343
		lightInt = (inShadowCover and 0.84 or 0.62) + memW * 0.34 -- 344
	elseif p.room.key == "village" then -- 345
		lightR = 186 -- 346
		lightG = 204 -- 347
		lightB = 228 -- 348
		lightInt = inShadowCover and 0.82 or 0.56 -- 349
	elseif p.room.key == "forest" then -- 350
		local creekWarm = math.max( -- 351
			0, -- 351
			math.min(1, (a.x - (p.ox + 1140)) / 280) -- 351
		) -- 351
		lightR = math.floor(188 + (242 - 188) * creekWarm + 0.5) -- 352
		lightG = math.floor(212 + (214 - 212) * creekWarm + 0.5) -- 353
		lightB = math.floor(218 + (174 - 218) * creekWarm + 0.5) -- 354
		lightInt = (inShadowCover and 0.8 or 0.58) + creekWarm * 0.2 -- 355
	elseif p.room.key == "tower" then -- 356
		local indoors = p.towerDoorOpen or p.phase == "tower-desk" or p.phase == "tower-given" or p.phase == "tower-end" -- 357
		lightR = indoors and 255 or 212 -- 358
		lightG = indoors and 224 or 218 -- 359
		lightB = indoors and 176 or 230 -- 360
		lightInt = indoors and 0.96 or 0.7 -- 361
	end -- 361
	self.personalLight.color = Color3(lightR, lightG, lightB) -- 363
	self.personalLight.intensity = lightInt -- 364
	self.personalLight.position = Vec3(0, a.crouch and 0.28 or 0.42, 0.34) -- 365
	if self.heldBottle ~= nil then -- 368
		self.heldBottle.visible = p.room.key == "village" and p.hasBottle and not flying -- 369
	end -- 369
	local cartDelta = math.abs(p.cartAxle - self.prevCartAxle) -- 373
	if not paused then -- 374
		self.prevCartAxle = p.cartAxle -- 375
	end -- 375
	self:selectAnimation(p, horizSpeed, cartDelta) -- 377
end -- 131
function Xiaoman3DActor.prototype.computeTargetYaw(self, p, horizSpeed) -- 380
	local a = p.player -- 381
	if p.room.key == "gate" or p.room.key == "city_night" then -- 383
		if p.phase == "gate-count" then -- 384
			if p.countTick >= 1080 and p.countTick < 1440 then -- 385
				return -86 -- 386
			end -- 386
			if p.countTick >= 1440 then -- 388
				return 62 -- 389
			end -- 389
			return -74 -- 391
		end -- 391
		if p.phase == "gate-walk" and self.gateWalkTimer > 0.2 and self.gateWalkTimer < 0.95 then -- 393
			return -36 -- 394
		end -- 394
		if p.phase == "gate-wait" or p.phase == "gate-hand" then -- 396
			return -78 -- 397
		end -- 397
	end -- 397
	if p.room.key == "tower" then -- 400
		if p.phase == "tower-knock" or p.phase == "tower-open" then -- 401
			return 104 -- 402
		end -- 402
		if p.deskHold > 0 or p.phase == "tower-given" then -- 404
			return 82 -- 405
		end -- 405
		if p.phase == "tower-end" then -- 407
			return 128 -- 408
		end -- 408
	end -- 408
	if p.gripping then -- 411
		local axleX = p.cartAxle -- 412
		return axleX <= a.x and -76 or 76 -- 413
	end -- 413
	if p.hasBottle and p.aimHold > 0 and p.bottleAimX >= 0 then -- 415
		local dx = p.bottleAimX - a.x -- 416
		local dz = a.depth - p.bottleAimDepth -- 417
		return wrapAngleDeg(math.atan(dx, dz) * (180 / math.pi)) -- 418
	end -- 418
	if self.throwTimer > 0 and p.bottleFly ~= nil then -- 420
		local flight = p.bottleFly -- 421
		return wrapAngleDeg(math.atan(flight.target.x - flight.x0, flight.startDepth - flight.target.depth) * (180 / math.pi)) -- 422
	end -- 422
	if horizSpeed > 2.5 then -- 427
		local velX = a.vx -- 428
		local velZ = -a.depthSpeed -- 429
		return wrapAngleDeg(math.atan(velX, velZ) * (180 / math.pi)) -- 430
	end -- 430
	if self.idleStillTimer >= 2.6 and (p.room.key == "outside" or p.room.key == "village" or p.room.key == "forest") then -- 434
		return -64 -- 435
	end -- 435
	return self.targetYawDeg -- 438
end -- 380
function Xiaoman3DActor.prototype.selectAnimation(self, p, horizSpeed, cartDelta) -- 441
	local a = p.player -- 442
	local next = "idle" -- 443
	local loop = true -- 444
	local speed = 1 -- 445
	if (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-count" and p.countTick >= 738 and p.countTick < 1440 then -- 447
		next = "listen" -- 448
		loop = true -- 449
		speed = p.countTick >= 1080 and 0.85 or 0.72 -- 450
	elseif (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-wait" then -- 451
		next = "listen" -- 452
		loop = true -- 453
		speed = 0.78 -- 454
	elseif p.room.key == "tower" and p.phase == "tower-knock" then -- 455
		next = "knock" -- 456
		loop = true -- 457
		speed = 1.05 -- 458
	elseif p.room.key == "tower" and (p.deskHold > 0 or p.phase == "tower-given") then -- 459
		next = "offer" -- 460
		loop = true -- 461
		speed = 0.95 -- 462
	elseif self.throwTimer > 0 then -- 463
		next = "throw" -- 464
		loop = false -- 465
		speed = 1.15 -- 466
	elseif p.hasBottle and p.aimHold > 0 then -- 467
		next = "aim" -- 468
		loop = true -- 469
		speed = 1 -- 470
	elseif p.gripping then -- 471
		next = cartDelta > 0.05 and "pull_walk" or "pull_idle" -- 472
		loop = true -- 473
		speed = cartDelta > 0.05 and 1.05 or 0.9 -- 474
	elseif not a.onGround then -- 475
		next = "jump" -- 476
		loop = true -- 477
		speed = 1 -- 478
	elseif a.crouch then -- 479
		next = horizSpeed > 8 and "crouch_walk" or "crouch_idle" -- 480
		loop = true -- 481
		speed = horizSpeed > 8 and math.max( -- 482
			0.75, -- 482
			math.min(1.25, horizSpeed / 78) -- 482
		) or 1 -- 482
	elseif (self.listenTimer > 0 or self.idleStillTimer >= 3) and horizSpeed <= 8 then -- 483
		next = "listen" -- 484
		loop = true -- 485
		speed = self.listenTimer > 0 and 1 or 0.78 -- 486
	elseif horizSpeed > 135 then -- 487
		next = "run" -- 488
		loop = true -- 489
		speed = math.max( -- 490
			0.95, -- 490
			math.min(1.3, horizSpeed / 160) -- 490
		) -- 490
	elseif horizSpeed > 8 then -- 491
		next = "walk" -- 492
		loop = true -- 493
		local gateEase = (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-walk" and math.max( -- 494
			0.62, -- 495
			math.min(1, 0.62 + self.gateWalkTimer * 0.28) -- 495
		) or 1 -- 496
		speed = math.max( -- 497
			0.62, -- 497
			math.min(1.18, horizSpeed / 112 * gateEase) -- 497
		) -- 497
	else -- 497
		next = "idle" -- 499
		loop = true -- 500
		speed = 1 -- 501
	end -- 501
	self:playAnim(next, loop, speed) -- 504
end -- 441
function Xiaoman3DActor.prototype.playAnim(self, name, loop, speed) -- 507
	local m = self.model -- 508
	if m == nil then -- 509
		return -- 510
	end -- 510
	m.speed = speed -- 512
	if self.currentAnim ~= name or self.animLoop ~= loop then -- 513
		self.currentAnim = name -- 514
		self.animLoop = loop -- 515
		m:play(name, loop) -- 516
	end -- 516
end -- 507
function Xiaoman3DActor.prototype.getDebugState(self, p) -- 520
	local pos = self.pivot.position -- 521
	return { -- 522
		loaded = self.model ~= nil, -- 523
		visible = self.pivot.visible, -- 524
		yawDeg = self.yawDeg, -- 525
		targetYawDeg = self.targetYawDeg, -- 526
		animName = self.currentAnim, -- 527
		animCount = self.model ~= nil and self.model.animationCount or 0, -- 528
		hasHandSocket = self.hasSocket, -- 529
		bottleInHand = self.heldBottle ~= nil and self.heldBottle.visible, -- 530
		worldX = p ~= nil and p.player.x or pos.x * 100, -- 531
		worldY = p ~= nil and p.player.y or pos.y * 100, -- 532
		worldZ = p ~= nil and -p.player.depth or pos.z * 100 -- 533
	} -- 533
end -- 520
return ____exports -- 520
