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
		if p.room.key == "gate" and p.phase == "gate-walk" then -- 167
			if self.prevPhase ~= "gate-walk" then -- 168
				self.gateWalkTimer = 0 -- 169
			end -- 169
			self.gateWalkTimer = self.gateWalkTimer + safeDt -- 171
		else -- 171
			self.gateWalkTimer = 0 -- 173
		end -- 173
		self.prevPhase = p.phase -- 175
	end -- 175
	if self.model ~= nil then -- 178
		if paused then -- 179
			if not self.model.paused then -- 180
				self.model:pause() -- 181
			end -- 181
		elseif self.model.paused then -- 183
			self.model:resume() -- 184
		end -- 184
	end -- 184
	local flying = p.bottleFly ~= nil -- 189
	if flying and not self.prevBottleFly then -- 190
		self.throwTimer = 0.44 -- 191
	end -- 191
	self.prevBottleFly = flying -- 193
	if not paused then -- 195
		if self.throwTimer > 0 then -- 196
			self.throwTimer = math.max(0, self.throwTimer - safeDt) -- 197
		end -- 197
		if self.listenTimer > 0 then -- 199
			self.listenTimer = math.max(0, self.listenTimer - safeDt) -- 200
		end -- 200
	end -- 200
	local horizSpeed = math.sqrt(a.vx * a.vx + a.depthSpeed * a.depthSpeed) -- 204
	if p.room.key == "forest" then -- 205
		if p.dogState == "ear" and self.prevDogState ~= "ear" then -- 206
			self.listenTimer = 0.72 -- 207
		end -- 207
		local curTwig = -1 -- 209
		if not a.crouch and a.y <= 8 and horizSpeed > 12 then -- 210
			local i = 0 -- 211
			do -- 211
				i = 0 -- 212
				while i < #TWIG_OFFSETS do -- 212
					if math.abs(a.x - (p.ox + TWIG_OFFSETS[i + 1])) <= 18 then -- 213
						curTwig = i -- 214
						break -- 215
					end -- 215
					i = i + 1 -- 212
				end -- 212
			end -- 212
		end -- 212
		if curTwig >= 0 and curTwig ~= self.lastTwigIdx then -- 219
			self.listenTimer = 0.65 -- 220
		end -- 220
		self.lastTwigIdx = curTwig -- 222
	end -- 222
	self.prevDogState = p.dogState -- 224
	local movingNow = horizSpeed > 2.5 or not a.onGround or p.gripping or p.aimHold > 0 or a.crouch -- 227
	if not paused then -- 228
		if movingNow or p.room.key == "gate" or p.room.key == "tower" then -- 229
			self.idleStillTimer = 0 -- 230
		else -- 230
			self.idleStillTimer = self.idleStillTimer + safeDt -- 232
		end -- 232
	end -- 232
	local behindImpulse = cue and cue.gate.behindGateImpulse or 0 -- 235
	local clothMem = cue and cue.outside.clothMemoryT or 0 -- 236
	local underTableFear = p.room.key == "village" and a.crouch and a.x >= p.ox + 286 and a.x <= p.ox + 432 and (p.scavState == "chase" or p.scavState == "turn" or math.abs(p.scavX - a.x) <= 220) -- 237
	local emotionPitch = 0 -- 244
	if a.onGround and not p.gripping and not a.crouch then -- 245
		if p.room.key == "outside" then -- 246
			emotionPitch = 4.2 * (1 - math.sin(math.max( -- 247
				0, -- 247
				math.min(1, clothMem) -- 247
			) * math.pi) * 0.8) -- 247
		elseif p.room.key == "village" then -- 248
			emotionPitch = 5.8 -- 249
		elseif p.room.key == "forest" then -- 250
			local creekFade = math.max( -- 251
				0, -- 251
				math.min(1, (a.x - (p.ox + 1140)) / 260) -- 251
			) -- 251
			emotionPitch = 6.6 * (1 - creekFade) -- 252
		elseif p.room.key == "gate" and p.phase == "gate-count" and p.countTick >= 652 then -- 253
			emotionPitch = 4.8 -- 254
		end -- 254
	end -- 254
	self.targetYawDeg = self:computeTargetYaw(p, horizSpeed) -- 258
	if not paused then -- 259
		local diff = shortestDeltaDeg(self.yawDeg, self.targetYawDeg) -- 260
		local turnRate = math.min(1, safeDt * 13.5) -- 261
		local stepYaw = diff * turnRate -- 262
		self.yawDeg = wrapAngleDeg(self.yawDeg + stepYaw) -- 263
		local yawVel = safeDt > 0.0005 and stepYaw / safeDt or 0 -- 266
		local speedGain = math.min(1, horizSpeed / 120) -- 267
		local targetRoll = math.max( -- 268
			-9, -- 268
			math.min(9, -yawVel * 0.032 * speedGain) -- 268
		) -- 268
		if underTableFear then -- 269
			targetRoll = targetRoll + math.sin(self.animClock * 42) * 1.9 -- 270
		elseif p.room.key == "gate" and behindImpulse > 0.12 then -- 271
			targetRoll = targetRoll + math.sin(self.animClock * 46) * (3.2 * behindImpulse) -- 272
		end -- 272
		self.rollDeg = self.rollDeg + (targetRoll - self.rollDeg) * math.min(1, safeDt * 14) -- 274
		local accel = safeDt > 0.0005 and (horizSpeed - self.prevHorizSpeed) / safeDt or 0 -- 277
		local targetPitch = a.onGround and not p.gripping and not a.crouch and math.max( -- 278
			-6, -- 279
			math.min(10, accel * 0.008 + emotionPitch) -- 279
		) or 0 -- 280
		self.pitchDeg = self.pitchDeg + (targetPitch - self.pitchDeg) * math.min(1, safeDt * 12) -- 281
		self.prevHorizSpeed = horizSpeed -- 282
		if self.wasOnGround and not a.onGround and a.vy > 30 then -- 285
			self.scaleY = 1.12 -- 286
			self.scaleVel = 0.6 -- 287
		elseif not self.wasOnGround and a.onGround then -- 288
			self.scaleY = 0.86 -- 289
			self.scaleVel = -1.2 -- 290
		elseif p.room.key == "gate" and behindImpulse > 0.75 and self.scaleY > 0.94 then -- 291
			self.scaleY = 0.91 -- 292
			self.scaleVel = -0.6 -- 293
		end -- 293
		self.wasOnGround = a.onGround -- 295
		local spForce = (1 - self.scaleY) * 190 - self.scaleVel * 22 -- 296
		self.scaleVel = self.scaleVel + spForce * safeDt -- 297
		self.scaleY = math.max( -- 298
			0.82, -- 298
			math.min(1.16, self.scaleY + self.scaleVel * safeDt) -- 298
		) -- 298
		if math.abs(self.scaleY - 1) < 0.002 and math.abs(self.scaleVel) < 0.01 then -- 299
			self.scaleY = 1 -- 300
			self.scaleVel = 0 -- 301
		end -- 301
	end -- 301
	local visX = a.x / 100 -- 306
	local visY = a.y / 100 -- 307
	local visZ = -a.depth / 100 -- 308
	if p.room.key == "tower" and (p.phase == "tower-given" or p.phase == "tower-end") then -- 309
		visX = p.ox / 100 + 5.36 -- 310
		visY = 0 -- 311
		visZ = 0.26 -- 312
	elseif p.room.key == "tower" and p.phase == "tower-desk" and p.deskHold > 0 and visX > p.ox / 100 + 5.42 and math.abs(visZ) < 0.46 then -- 313
		visX = p.ox / 100 + 5.42 -- 314
		visZ = 0.24 -- 315
	end -- 315
	self.pivot.position = Vec3(visX, visY, visZ) -- 317
	if self.model ~= nil then -- 318
		self.model.angles = Vec3(self.pitchDeg, self.yawDeg * YAW_SIGN, self.rollDeg) -- 319
		local xzScale = 1 / math.sqrt(math.max(0.75, self.scaleY)) -- 320
		self.model.scale = Vec3(xzScale, self.scaleY, xzScale) -- 321
	end -- 321
	local inShadowCover = a.crouch or p.room.key == "village" and a.x >= p.ox + 290 and a.x <= p.ox + 430 or p.room.key == "outside" and a.y < 60 and a.x >= p.ox + 250 and a.x <= p.ox + 400 -- 325
	local lightR = 204 -- 328
	local lightG = 216 -- 329
	local lightB = 234 -- 330
	local lightInt = inShadowCover and 0.86 or 0.62 -- 331
	if p.room.key == "gate" then -- 332
		local m = math.max( -- 333
			0, -- 333
			math.min(1, cue and cue.gate.effectiveMorph or 0) -- 333
		) -- 333
		lightR = math.floor(240 + (196 - 240) * m + 0.5) -- 334
		lightG = math.floor(218 + (212 - 218) * m + 0.5) -- 335
		lightB = math.floor(188 + (236 - 188) * m + 0.5) -- 336
		lightInt = 0.76 - 0.2 * m + behindImpulse * 0.14 -- 337
	elseif p.room.key == "outside" then -- 338
		local memW = math.sin(math.max( -- 339
			0, -- 339
			math.min(1, clothMem) -- 339
		) * math.pi) -- 339
		lightR = math.floor(198 + (255 - 198) * memW + 0.5) -- 340
		lightG = math.floor(214 + (216 - 214) * memW + 0.5) -- 341
		lightB = math.floor(236 + (152 - 236) * memW + 0.5) -- 342
		lightInt = (inShadowCover and 0.84 or 0.62) + memW * 0.34 -- 343
	elseif p.room.key == "village" then -- 344
		lightR = 186 -- 345
		lightG = 204 -- 346
		lightB = 228 -- 347
		lightInt = inShadowCover and 0.82 or 0.56 -- 348
	elseif p.room.key == "forest" then -- 349
		local creekWarm = math.max( -- 350
			0, -- 350
			math.min(1, (a.x - (p.ox + 1140)) / 280) -- 350
		) -- 350
		lightR = math.floor(188 + (242 - 188) * creekWarm + 0.5) -- 351
		lightG = math.floor(212 + (214 - 212) * creekWarm + 0.5) -- 352
		lightB = math.floor(218 + (174 - 218) * creekWarm + 0.5) -- 353
		lightInt = (inShadowCover and 0.8 or 0.58) + creekWarm * 0.2 -- 354
	elseif p.room.key == "tower" then -- 355
		local indoors = p.towerDoorOpen or p.phase == "tower-desk" or p.phase == "tower-given" or p.phase == "tower-end" -- 356
		lightR = indoors and 255 or 212 -- 357
		lightG = indoors and 224 or 218 -- 358
		lightB = indoors and 176 or 230 -- 359
		lightInt = indoors and 0.96 or 0.7 -- 360
	end -- 360
	self.personalLight.color = Color3(lightR, lightG, lightB) -- 362
	self.personalLight.intensity = lightInt -- 363
	self.personalLight.position = Vec3(0, a.crouch and 0.28 or 0.42, 0.34) -- 364
	if self.heldBottle ~= nil then -- 367
		self.heldBottle.visible = p.room.key == "village" and p.hasBottle and not flying -- 368
	end -- 368
	local cartDelta = math.abs(p.cartAxle - self.prevCartAxle) -- 372
	if not paused then -- 373
		self.prevCartAxle = p.cartAxle -- 374
	end -- 374
	self:selectAnimation(p, horizSpeed, cartDelta) -- 376
end -- 131
function Xiaoman3DActor.prototype.computeTargetYaw(self, p, horizSpeed) -- 379
	local a = p.player -- 380
	if p.room.key == "gate" then -- 382
		if p.phase == "gate-count" then -- 383
			if p.countTick >= 1080 and p.countTick < 1440 then -- 384
				return -86 -- 385
			end -- 385
			if p.countTick >= 1440 then -- 387
				return 62 -- 388
			end -- 388
			return -74 -- 390
		end -- 390
		if p.phase == "gate-walk" and self.gateWalkTimer > 0.2 and self.gateWalkTimer < 0.95 then -- 392
			return -36 -- 393
		end -- 393
		if p.phase == "gate-wait" or p.phase == "gate-hand" then -- 395
			return -78 -- 396
		end -- 396
	end -- 396
	if p.room.key == "tower" then -- 399
		if p.phase == "tower-knock" or p.phase == "tower-open" then -- 400
			return 104 -- 401
		end -- 401
		if p.deskHold > 0 or p.phase == "tower-given" then -- 403
			return 82 -- 404
		end -- 404
		if p.phase == "tower-end" then -- 406
			return 128 -- 407
		end -- 407
	end -- 407
	if p.gripping then -- 410
		local axleX = p.cartAxle -- 411
		return axleX <= a.x and -76 or 76 -- 412
	end -- 412
	if p.hasBottle and p.aimHold > 0 and p.bottleAimX >= 0 then -- 414
		local dx = p.bottleAimX - a.x -- 415
		local dz = a.depth - p.bottleAimDepth -- 416
		return wrapAngleDeg(math.atan(dx, dz) * (180 / math.pi)) -- 417
	end -- 417
	if self.throwTimer > 0 and p.bottleFly ~= nil then -- 419
		local flight = p.bottleFly -- 420
		return wrapAngleDeg(math.atan(flight.target.x - flight.x0, flight.startDepth - flight.target.depth) * (180 / math.pi)) -- 421
	end -- 421
	if horizSpeed > 2.5 then -- 426
		local velX = a.vx -- 427
		local velZ = -a.depthSpeed -- 428
		return wrapAngleDeg(math.atan(velX, velZ) * (180 / math.pi)) -- 429
	end -- 429
	if self.idleStillTimer >= 2.6 and (p.room.key == "outside" or p.room.key == "village" or p.room.key == "forest") then -- 433
		return -64 -- 434
	end -- 434
	return self.targetYawDeg -- 437
end -- 379
function Xiaoman3DActor.prototype.selectAnimation(self, p, horizSpeed, cartDelta) -- 440
	local a = p.player -- 441
	local next = "idle" -- 442
	local loop = true -- 443
	local speed = 1 -- 444
	if p.room.key == "gate" and p.phase == "gate-count" and p.countTick >= 738 and p.countTick < 1440 then -- 446
		next = "listen" -- 447
		loop = true -- 448
		speed = p.countTick >= 1080 and 0.85 or 0.72 -- 449
	elseif p.room.key == "gate" and p.phase == "gate-wait" then -- 450
		next = "listen" -- 451
		loop = true -- 452
		speed = 0.78 -- 453
	elseif p.room.key == "tower" and p.phase == "tower-knock" then -- 454
		next = "knock" -- 455
		loop = true -- 456
		speed = 1.05 -- 457
	elseif p.room.key == "tower" and (p.deskHold > 0 or p.phase == "tower-given") then -- 458
		next = "offer" -- 459
		loop = true -- 460
		speed = 0.95 -- 461
	elseif self.throwTimer > 0 then -- 462
		next = "throw" -- 463
		loop = false -- 464
		speed = 1.15 -- 465
	elseif p.hasBottle and p.aimHold > 0 then -- 466
		next = "aim" -- 467
		loop = true -- 468
		speed = 1 -- 469
	elseif p.gripping then -- 470
		next = cartDelta > 0.05 and "pull_walk" or "pull_idle" -- 471
		loop = true -- 472
		speed = cartDelta > 0.05 and 1.05 or 0.9 -- 473
	elseif not a.onGround then -- 474
		next = "jump" -- 475
		loop = true -- 476
		speed = 1 -- 477
	elseif a.crouch then -- 478
		next = horizSpeed > 8 and "crouch_walk" or "crouch_idle" -- 479
		loop = true -- 480
		speed = horizSpeed > 8 and math.max( -- 481
			0.75, -- 481
			math.min(1.25, horizSpeed / 78) -- 481
		) or 1 -- 481
	elseif (self.listenTimer > 0 or self.idleStillTimer >= 3) and horizSpeed <= 8 then -- 482
		next = "listen" -- 483
		loop = true -- 484
		speed = self.listenTimer > 0 and 1 or 0.78 -- 485
	elseif horizSpeed > 135 then -- 486
		next = "run" -- 487
		loop = true -- 488
		speed = math.max( -- 489
			0.95, -- 489
			math.min(1.3, horizSpeed / 160) -- 489
		) -- 489
	elseif horizSpeed > 8 then -- 490
		next = "walk" -- 491
		loop = true -- 492
		local gateEase = p.room.key == "gate" and p.phase == "gate-walk" and math.max( -- 493
			0.62, -- 494
			math.min(1, 0.62 + self.gateWalkTimer * 0.28) -- 494
		) or 1 -- 495
		speed = math.max( -- 496
			0.62, -- 496
			math.min(1.18, horizSpeed / 112 * gateEase) -- 496
		) -- 496
	else -- 496
		next = "idle" -- 498
		loop = true -- 499
		speed = 1 -- 500
	end -- 500
	self:playAnim(next, loop, speed) -- 503
end -- 440
function Xiaoman3DActor.prototype.playAnim(self, name, loop, speed) -- 506
	local m = self.model -- 507
	if m == nil then -- 508
		return -- 509
	end -- 509
	m.speed = speed -- 511
	if self.currentAnim ~= name or self.animLoop ~= loop then -- 512
		self.currentAnim = name -- 513
		self.animLoop = loop -- 514
		m:play(name, loop) -- 515
	end -- 515
end -- 506
function Xiaoman3DActor.prototype.getDebugState(self, p) -- 519
	local pos = self.pivot.position -- 520
	return { -- 521
		loaded = self.model ~= nil, -- 522
		visible = self.pivot.visible, -- 523
		yawDeg = self.yawDeg, -- 524
		targetYawDeg = self.targetYawDeg, -- 525
		animName = self.currentAnim, -- 526
		animCount = self.model ~= nil and self.model.animationCount or 0, -- 527
		hasHandSocket = self.hasSocket, -- 528
		bottleInHand = self.heldBottle ~= nil and self.heldBottle.visible, -- 529
		worldX = p ~= nil and p.player.x or pos.x * 100, -- 530
		worldY = p ~= nil and p.player.y or pos.y * 100, -- 531
		worldZ = p ~= nil and -p.player.depth or pos.z * 100 -- 532
	} -- 532
end -- 519
return ____exports -- 519
