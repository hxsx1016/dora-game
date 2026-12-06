-- [ts]: anim_controller.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__ArraySetLength = ____lualib.__TS__ArraySetLength -- 1
local ____exports = {} -- 1
local ____clock = require("Script.watch.clock") -- 14
local STEP = ____clock.STEP -- 14
____exports.IDENTITY_JUICE = { -- 64
	offsetX = 0, -- 65
	offsetY = 0, -- 66
	scaleXMul = 1, -- 67
	scaleYMul = 1, -- 68
	angleOffset = 0, -- 69
	hitFlash = 0 -- 70
} -- 70
local TURN_DURATION = 0.088 -- 73
local TURN_SKID_DURATION = 0.115 -- 74
local BRAKE_DURATION = 0.125 -- 75
local JUMP_DURATION = 0.125 -- 76
local LAND_IDLE_DURATION = 0.135 -- 77
local LAND_RUN_DURATION = 0.09 -- 78
local RECOIL_DURATION = 0.165 -- 79
local HIT_DURATION = 0.24 -- 80
local AIM_HOLD_DURATION = 0.52 -- 81
local function clamp(v, lo, hi) -- 83
	return v <= lo and lo or (v >= hi and hi or v) -- 84
end -- 83
local function clamp01(v) -- 87
	return clamp(v, 0, 1) -- 88
end -- 87
____exports.ActorMotionState = __TS__Class() -- 91
local ActorMotionState = ____exports.ActorMotionState -- 91
ActorMotionState.name = "ActorMotionState" -- 91
function ActorMotionState.prototype.____constructor(self) -- 91
	self.facing = 1 -- 92
	self.turnTimer = 0 -- 93
	self.turnSkidTimer = 0 -- 94
	self.brakeTimer = 0 -- 95
	self.wasOnGround = true -- 96
	self.prevVy = 0 -- 97
	self.jumpTimer = 0 -- 98
	self.landTimer = 0 -- 99
	self.landDuration = LAND_IDLE_DURATION -- 100
	self.landStrength = 1 -- 101
	self.landMoving = false -- 102
	self.airTime = 0 -- 103
	self.recoilTimer = 0 -- 104
	self.recoilDir = 1 -- 105
	self.hitTimer = 0 -- 106
	self.hitDir = 1 -- 107
	self.hitJitterPhase = 0 -- 108
	self.aimHoldTimer = 0 -- 111
	self.aimAngleDeg = 0 -- 112
	self.aimFacing = 1 -- 113
	self.recoilSpring = 0 -- 114
	self.backpedaling = false -- 115
	self.locoState = "idle" -- 118
	self.idleTime = 0 -- 119
	self.coverTime = 0 -- 120
	self.stateKey = "" -- 121
	self.stateTime = 0 -- 122
	self.lastStrideHalf = -1 -- 125
	self.wasMoving = false -- 126
	self.prevSpeed = 0 -- 127
	self.prevMoveSign = 0 -- 128
	self.crouchCycle = 0 -- 129
	self.pushCycle = 0 -- 130
	self.prevX = 0 -- 131
	self.prevDepth = 0 -- 132
end -- 91
function ActorMotionState.prototype.reset(self, a) -- 134
	self.facing = a.facing >= 0 and 1 or -1 -- 135
	self.turnTimer = 0 -- 136
	self.turnSkidTimer = 0 -- 137
	self.brakeTimer = 0 -- 138
	self.wasOnGround = a.onGround -- 139
	self.prevVy = a.vy -- 140
	self.jumpTimer = 0 -- 141
	self.landTimer = 0 -- 142
	self.landDuration = LAND_IDLE_DURATION -- 143
	self.landStrength = 1 -- 144
	self.landMoving = false -- 145
	self.airTime = 0 -- 146
	self.recoilTimer = 0 -- 147
	self.recoilDir = self.facing -- 148
	self.hitTimer = 0 -- 149
	self.hitDir = self.facing -- 150
	self.hitJitterPhase = 0 -- 151
	self.aimHoldTimer = 0 -- 152
	self.aimAngleDeg = 0 -- 153
	self.aimFacing = self.facing -- 154
	self.recoilSpring = 0 -- 155
	self.backpedaling = false -- 156
	self.locoState = "idle" -- 157
	self.idleTime = 0 -- 158
	self.coverTime = 0 -- 159
	self.stateKey = "" -- 160
	self.stateTime = 0 -- 161
	self.lastStrideHalf = -1 -- 162
	self.wasMoving = false -- 163
	self.prevSpeed = 0 -- 164
	self.prevMoveSign = 0 -- 165
	self.crouchCycle = 0 -- 166
	self.pushCycle = 0 -- 167
	self.prevX = a.x -- 168
	self.prevDepth = a.depth -- 169
end -- 134
function ActorMotionState.prototype.triggerRecoil(self, dir) -- 172
	self.recoilTimer = RECOIL_DURATION -- 173
	self.recoilDir = dir >= 0 and 1 or -1 -- 174
	self.recoilSpring = 1 -- 175
end -- 172
function ActorMotionState.prototype.triggerShot(self, aimAngleDeg, aimFacing) -- 179
	local f = aimFacing >= 0 and 1 or -1 -- 180
	self.aimFacing = f -- 181
	self.aimAngleDeg = clamp(aimAngleDeg, -45, 55) -- 182
	self.aimHoldTimer = AIM_HOLD_DURATION -- 183
	self:triggerRecoil(f) -- 184
end -- 179
function ActorMotionState.prototype.trackAimAngle(self, targetDeg, aimFacing, dt) -- 188
	if dt <= 0 then -- 188
		return -- 190
	end -- 190
	local f = aimFacing >= 0 and 1 or -1 -- 192
	self.aimFacing = f -- 193
	local clamped = clamp(targetDeg, -45, 55) -- 194
	local k = math.min(1, dt * 24) -- 195
	self.aimAngleDeg = self.aimAngleDeg + (clamped - self.aimAngleDeg) * k -- 196
end -- 188
function ActorMotionState.prototype.triggerHit(self, dir) -- 199
	self.hitTimer = HIT_DURATION -- 200
	self.hitDir = dir >= 0 and 1 or -1 -- 201
	self.hitJitterPhase = 0 -- 202
end -- 199
function ActorMotionState.prototype.update(self, dt, a, strideCycle, strideSpeed, strideEffort, isCovering, outCues) -- 205
	if dt <= 0 then -- 205
		return -- 215
	end -- 215
	local f = a.facing >= 0 and 1 or -1 -- 217
	local dx = a.x - self.prevX -- 218
	local dd = a.depth - self.prevDepth -- 219
	local stepDist = math.sqrt(dx * dx + dd * dd) -- 220
	local moveSign = math.abs(dx) > 0.2 and (dx > 0 and 1 or -1) or (math.abs(a.vx) > 10 and (a.vx > 0 and 1 or -1) or 0) -- 221
	self.prevX = a.x -- 222
	self.prevDepth = a.depth -- 223
	if f ~= self.facing then -- 223
		local wasFastGround = a.onGround and not a.crouch and not isCovering and a.rollT <= 0 and (self.prevSpeed > 120 or strideEffort > 0.65) -- 227
		self.facing = f -- 229
		self.turnTimer = TURN_DURATION -- 230
		if wasFastGround then -- 230
			self.turnSkidTimer = TURN_SKID_DURATION -- 232
			outCues[#outCues + 1] = { -- 233
				x = a.x - f * a.w * 0.2, -- 234
				y = a.y, -- 235
				depth = a.depth, -- 236
				facing = -f, -- 237
				kind = "brake", -- 238
				strength = 0.95 -- 239
			} -- 239
		end -- 239
	end -- 239
	self.backpedaling = self.aimHoldTimer > 0 and a.onGround and not a.crouch and a.rollT <= 0 and moveSign ~= 0 and moveSign ~= self.aimFacing and strideSpeed > 18 -- 245
	if a.crouch and a.onGround and stepDist > 0.05 then -- 245
		self.crouchCycle = (self.crouchCycle + stepDist / math.max(24, a.h * 1.05)) % 1 -- 249
	end -- 249
	if a.onGround and stepDist > 0.05 then -- 249
		self.pushCycle = (self.pushCycle + stepDist / math.max(30, a.h * 0.92)) % 1 -- 252
	end -- 252
	if self.wasOnGround and not a.onGround then -- 252
		self.airTime = 0 -- 257
		if a.vy > 30 then -- 257
			self.jumpTimer = JUMP_DURATION -- 259
			outCues[#outCues + 1] = { -- 260
				x = a.x, -- 261
				y = a.y, -- 262
				depth = a.depth, -- 263
				facing = f, -- 264
				kind = "jump", -- 265
				strength = 0.95 -- 266
			} -- 266
		end -- 266
	elseif not self.wasOnGround and a.onGround then -- 266
		self.landMoving = strideSpeed > 26 or math.abs(a.vx) > 26 -- 270
		self.landDuration = self.landMoving and LAND_RUN_DURATION or LAND_IDLE_DURATION -- 271
		self.landTimer = self.landDuration -- 272
		self.landStrength = clamp01(math.abs(self.prevVy) / 340) -- 273
		if self.landStrength < 0.38 then -- 273
			self.landStrength = 0.38 -- 275
		end -- 275
		self.airTime = 0 -- 277
		outCues[#outCues + 1] = { -- 278
			x = a.x, -- 279
			y = a.y, -- 280
			depth = a.depth, -- 281
			facing = f, -- 282
			kind = "land", -- 283
			strength = self.landStrength -- 284
		} -- 284
	elseif not a.onGround then -- 284
		self.airTime = self.airTime + dt -- 287
	end -- 287
	self.wasOnGround = a.onGround -- 289
	self.prevVy = a.vy -- 290
	local movingFast = a.alive and a.onGround and not a.crouch and not a.covered and a.rollT <= 0 and strideSpeed > 18 -- 293
	if movingFast and strideEffort > 0.35 then -- 293
		local shifted = (strideCycle + 0.97) % 1 -- 295
		local half = shifted < 0.5 and 0 or 1 -- 296
		if self.lastStrideHalf ~= -1 and half ~= self.lastStrideHalf then -- 296
			outCues[#outCues + 1] = { -- 298
				x = a.x - f * a.w * 0.16, -- 299
				y = a.y, -- 300
				depth = a.depth, -- 301
				facing = f, -- 302
				kind = "step", -- 303
				strength = clamp01(strideSpeed / 230) -- 304
			} -- 304
		end -- 304
		self.lastStrideHalf = half -- 307
		self.brakeTimer = 0 -- 308
	else -- 308
		if self.wasMoving and a.onGround and a.rollT <= 0 and strideSpeed <= 14 then -- 308
			self.brakeTimer = BRAKE_DURATION -- 311
			outCues[#outCues + 1] = { -- 312
				x = a.x + f * a.w * 0.24, -- 313
				y = a.y, -- 314
				depth = a.depth, -- 315
				facing = f, -- 316
				kind = "brake", -- 317
				strength = clamp(self.prevSpeed / 220, 0.55, 1) -- 318
			} -- 318
		end -- 318
		self.lastStrideHalf = -1 -- 321
	end -- 321
	self.wasMoving = movingFast and strideEffort > 0.45 -- 323
	self.prevSpeed = strideSpeed -- 324
	self.prevMoveSign = moveSign -- 325
	if a.alive and a.onGround and not a.crouch and not isCovering and a.rollT <= 0 and strideSpeed <= 8 and strideEffort <= 0.001 then -- 325
		self.idleTime = self.idleTime + dt -- 329
	else -- 329
		self.idleTime = 0 -- 331
	end -- 331
	if isCovering and a.alive then -- 331
		self.coverTime = self.coverTime + dt -- 334
	else -- 334
		self.coverTime = 0 -- 336
	end -- 336
	if self.turnTimer > 0 then -- 336
		self.turnTimer = math.max(0, self.turnTimer - dt) -- 340
	end -- 340
	if self.turnSkidTimer > 0 then -- 340
		self.turnSkidTimer = math.max(0, self.turnSkidTimer - dt) -- 341
	end -- 341
	if self.brakeTimer > 0 then -- 341
		self.brakeTimer = math.max(0, self.brakeTimer - dt) -- 342
	end -- 342
	if self.jumpTimer > 0 then -- 342
		self.jumpTimer = math.max(0, self.jumpTimer - dt) -- 343
	end -- 343
	if self.landTimer > 0 then -- 343
		self.landTimer = math.max(0, self.landTimer - dt) -- 344
	end -- 344
	if self.recoilTimer > 0 then -- 344
		self.recoilTimer = math.max(0, self.recoilTimer - dt) -- 345
	end -- 345
	if self.recoilSpring > 0 then -- 345
		self.recoilSpring = math.max(0, self.recoilSpring - dt / 0.14) -- 346
	end -- 346
	if self.aimHoldTimer > 0 then -- 346
		self.aimHoldTimer = math.max(0, self.aimHoldTimer - dt) -- 347
	end -- 347
	if self.hitTimer > 0 then -- 347
		self.hitTimer = math.max(0, self.hitTimer - dt) -- 349
		self.hitJitterPhase = self.hitJitterPhase + dt * 58 -- 350
	end -- 350
	if self.hitTimer > 0.08 then -- 350
		self.locoState = "hit" -- 355
	elseif a.rollT > 0 then -- 355
		self.locoState = "slide" -- 357
	elseif isCovering then -- 357
		self.locoState = "cover" -- 359
	elseif a.crouch then -- 359
		self.locoState = "crouch" -- 361
	elseif not a.onGround then -- 361
		if a.vy > 75 then -- 361
			self.locoState = "jump_rise" -- 364
		elseif a.vy > -75 then -- 364
			self.locoState = "jump_apex" -- 366
		else -- 366
			self.locoState = "fall" -- 368
		end -- 368
	elseif self.landTimer > 0.03 then -- 368
		self.locoState = self.landMoving and "land_run" or "land_idle" -- 371
	elseif self.turnSkidTimer > 0 then -- 371
		self.locoState = "turn_skid" -- 373
	elseif self.brakeTimer > 0 and strideSpeed <= 12 then -- 373
		self.locoState = "brake" -- 375
	elseif strideSpeed > 8 then -- 375
		self.locoState = strideEffort < 0.85 and "run_start" or "run" -- 377
	else -- 377
		self.locoState = "idle" -- 379
	end -- 379
end -- 205
function ActorMotionState.prototype.trackState(self, key, dt) -- 383
	if self.stateKey ~= key then -- 383
		self.stateKey = key -- 385
		self.stateTime = 0 -- 386
	else -- 386
		self.stateTime = self.stateTime + dt -- 388
	end -- 388
	return self.stateTime -- 390
end -- 383
function ActorMotionState.prototype.sampleJuice(self, ppu) -- 394
	local offsetX = 0 -- 395
	local offsetY = 0 -- 396
	local scaleXMul = 1 -- 397
	local scaleYMul = 1 -- 398
	local angleOffset = 0 -- 399
	local hitFlash = 0 -- 400
	if self.turnTimer > 0 then -- 400
		local k = self.turnTimer / TURN_DURATION -- 404
		local s = math.sin(k * math.pi * 0.5) -- 405
		scaleXMul = scaleXMul * (1 - 0.18 * s) -- 406
		scaleYMul = scaleYMul * (1 + 0.07 * s) -- 407
	end -- 407
	if self.turnSkidTimer > 0 then -- 407
		local k = self.turnSkidTimer / TURN_SKID_DURATION -- 410
		local s = math.sin(k * math.pi) -- 411
		angleOffset = angleOffset - self.facing * 5.8 * s -- 412
		scaleXMul = scaleXMul * (1 + 0.05 * s) -- 413
		scaleYMul = scaleYMul * (1 - 0.05 * s) -- 414
	end -- 414
	if self.brakeTimer > 0 then -- 414
		local k = self.brakeTimer / BRAKE_DURATION -- 418
		local s = math.sin(k * math.pi * 0.85) -- 419
		angleOffset = angleOffset - self.facing * 4.4 * s -- 420
		scaleXMul = scaleXMul * (1 + 0.04 * s) -- 421
		scaleYMul = scaleYMul * (1 - 0.04 * s) -- 422
	end -- 422
	if self.jumpTimer > 0 then -- 422
		local k = self.jumpTimer / JUMP_DURATION -- 426
		local s = math.sin(k * math.pi) -- 427
		scaleXMul = scaleXMul * (1 - 0.1 * s) -- 428
		scaleYMul = scaleYMul * (1 + 0.11 * s) -- 429
	end -- 429
	if self.landTimer > 0 then -- 429
		local k = self.landTimer / math.max(0.01, self.landDuration) -- 433
		local s = math.sin(k * math.pi) -- 434
		local str = self.landStrength -- 435
		local mag = self.landMoving and 0.1 or 0.15 -- 436
		scaleXMul = scaleXMul * (1 + mag * s * str) -- 437
		scaleYMul = scaleYMul * (1 - mag * 0.92 * s * str) -- 438
		if self.landMoving then -- 438
			angleOffset = angleOffset + self.facing * 3.8 * s * str -- 440
		end -- 440
	end -- 440
	if self.recoilTimer > 0 then -- 440
		local k = self.recoilTimer / RECOIL_DURATION -- 445
		local punch = k * k -- 446
		offsetX = offsetX - self.recoilDir * 3.6 * punch * ppu -- 447
		angleOffset = angleOffset - self.recoilDir * 2.8 * punch -- 448
		scaleXMul = scaleXMul * (1 - 0.035 * punch) -- 449
		scaleYMul = scaleYMul * (1 + 0.035 * punch) -- 450
	end -- 450
	if self.hitTimer > 0 then -- 450
		local k = self.hitTimer / HIT_DURATION -- 454
		hitFlash = k > 0.58 and 1 or k / 0.58 -- 455
		local jitter = k > 0.52 and math.sin(self.hitJitterPhase) * 2 * ppu or 0 -- 456
		offsetX = offsetX + (-self.hitDir * 4.2 * k * ppu + jitter) -- 457
		angleOffset = angleOffset - self.hitDir * 7.2 * math.sin(k * math.pi) -- 458
		scaleXMul = scaleXMul * (1 - 0.06 * k) -- 459
		scaleYMul = scaleYMul * (1 + 0.06 * k) -- 460
	end -- 460
	return { -- 462
		offsetX = offsetX, -- 462
		offsetY = offsetY, -- 462
		scaleXMul = scaleXMul, -- 462
		scaleYMul = scaleYMul, -- 462
		angleOffset = angleOffset, -- 462
		hitFlash = hitFlash -- 462
	} -- 462
end -- 394
____exports.EnemyAnimState = __TS__Class() -- 466
local EnemyAnimState = ____exports.EnemyAnimState -- 466
EnemyAnimState.name = "EnemyAnimState" -- 466
function EnemyAnimState.prototype.____constructor(self, e, index, playerX) -- 489
	self.facing = -1 -- 468
	self.prevX = 0 -- 469
	self.prevDepth = 0 -- 470
	self.speed = 0 -- 471
	self.moving = false -- 472
	self.walkCycle = 0 -- 473
	self.alive = true -- 474
	self.deathTime = 0 -- 475
	self.deathSlideX = 0 -- 476
	self.deathDir = 1 -- 477
	self.corpseLanded = false -- 478
	self.warnTime = 0 -- 479
	self.warnMax = 36 -- 480
	self.wasWarn = false -- 481
	self.swingTime = 0 -- 482
	self.wasSwing = false -- 483
	self.hitTime = 0 -- 484
	self.hitFlash = 0 -- 485
	self.hitJitterPhase = 0 -- 486
	self.idlePhase = 0 -- 487
	self.enemy = e -- 490
	self.prevX = e.x -- 491
	self.prevDepth = e.depth or 0 -- 492
	self.alive = e.alive -- 493
	self.facing = e.facing ~= nil and e.facing ~= 0 and (e.facing >= 0 and 1 or -1) or (playerX ~= nil and (playerX >= e.x and 1 or -1) or -1) -- 494
	self.idlePhase = index * 1.37 % 6.283 -- 497
	if not e.alive then -- 497
		self.deathTime = 1 -- 500
		self.corpseLanded = true -- 501
	end -- 501
end -- 489
function EnemyAnimState.prototype.update(self, dt, steps, e, playerX, outCues) -- 505
	if dt <= 0 then -- 505
		return -- 507
	end -- 507
	local depth = e.depth or 0 -- 509
	if steps > 0 then -- 509
		local dx = e.x - self.prevX -- 511
		local dd = depth - self.prevDepth -- 512
		local dist = math.sqrt(dx * dx + dd * dd) -- 513
		local simDt = steps * STEP -- 514
		local measuredSpeed = dist / math.max(STEP, simDt) -- 515
		self.prevX = e.x -- 516
		self.prevDepth = depth -- 517
		local hasBackendVel = e.vx ~= nil or e.depthSpeed ~= nil -- 518
		local backendSpeed = hasBackendVel and math.sqrt((e.vx or 0) * (e.vx or 0) + (e.depthSpeed or 0) * (e.depthSpeed or 0)) or measuredSpeed -- 519
		local knocking = e.knockVx ~= nil and math.abs(e.knockVx) > 20 -- 522
		if not e.alive or measuredSpeed > 260 or knocking then -- 522
			self.speed = 0 -- 525
			self.moving = false -- 526
		else -- 526
			local rawSpeed = hasBackendVel and math.min(backendSpeed, measuredSpeed * 1.25 + 6) or measuredSpeed -- 528
			self.speed = self.speed + (rawSpeed - self.speed) * math.min(1, simDt * 18) -- 529
			if self.speed > 12 then -- 529
				self.moving = true -- 531
			elseif self.speed < 5 then -- 531
				self.moving = false -- 533
			end -- 533
		end -- 533
	end -- 533
	if e.alive then -- 533
		if e.facing ~= nil and e.facing ~= 0 then -- 533
			self.facing = e.facing >= 0 and 1 or -1 -- 540
		elseif math.abs(playerX - e.x) > 10 then -- 540
			self.facing = playerX >= e.x and 1 or -1 -- 542
		end -- 542
		if self.moving and self.speed > 0 and e.warnT <= 0 and (e.swingT or 0) <= 0 then -- 542
			self.walkCycle = (self.walkCycle + self.speed * dt / math.max(36, e.h * 0.95)) % 1 -- 545
		end -- 545
	else -- 545
		self.speed = 0 -- 548
		self.moving = false -- 549
	end -- 549
	if not e.alive then -- 549
		if self.alive then -- 549
			self.alive = false -- 554
			self.deathTime = 0 -- 555
			self.deathSlideX = 0 -- 556
			self.deathDir = e.x >= playerX and 1 or -1 -- 557
			self.corpseLanded = false -- 558
			self.hitFlash = 1 -- 559
			self.hitJitterPhase = 0 -- 560
		else -- 560
			self.deathTime = self.deathTime + dt -- 562
			if self.deathTime < 0.3 then -- 562
				local decay = 1 - self.deathTime / 0.3 -- 565
				self.deathSlideX = self.deathSlideX + self.deathDir * 82 * decay * dt -- 566
				self.hitJitterPhase = self.hitJitterPhase + dt * 62 -- 567
			elseif not self.corpseLanded then -- 567
				self.corpseLanded = true -- 569
				outCues[#outCues + 1] = { -- 570
					x = e.x + self.deathSlideX, -- 571
					y = e.y, -- 572
					depth = depth, -- 573
					facing = self.deathDir, -- 574
					kind = "land", -- 575
					strength = 0.72 -- 576
				} -- 576
			end -- 576
		end -- 576
	else -- 576
		self.alive = true -- 581
		self.deathTime = 0 -- 582
		self.deathSlideX = 0 -- 583
		self.corpseLanded = false -- 584
	end -- 584
	if e.warnT > 0 then -- 584
		if not self.wasWarn then -- 584
			self.warnTime = 0 -- 589
			self.warnMax = math.max(12, e.warnT) -- 590
			self.wasWarn = true -- 591
		else -- 591
			self.warnTime = self.warnTime + dt -- 593
		end -- 593
	else -- 593
		self.wasWarn = false -- 596
		self.warnTime = 0 -- 597
	end -- 597
	local swinging = (e.swingT or 0) > 0 -- 600
	if swinging then -- 600
		if not self.wasSwing then -- 600
			self.swingTime = 0 -- 603
			self.wasSwing = true -- 604
		else -- 604
			self.swingTime = self.swingTime + dt -- 606
		end -- 606
	else -- 606
		self.wasSwing = false -- 609
		self.swingTime = 0 -- 610
	end -- 610
	if e.hitT > 0 then -- 610
		self.hitTime = self.hitTime + dt -- 614
		self.hitFlash = math.min(1, e.hitT * 2.8) -- 615
		self.hitJitterPhase = self.hitJitterPhase + dt * 64 -- 616
	else -- 616
		self.hitTime = 0 -- 618
		self.hitFlash = math.max(0, self.hitFlash - dt * 5.2) -- 619
	end -- 619
end -- 505
____exports.ActorAnimController = __TS__Class() -- 624
local ActorAnimController = ____exports.ActorAnimController -- 624
ActorAnimController.name = "ActorAnimController" -- 624
function ActorAnimController.prototype.____constructor(self) -- 624
	self.player = __TS__New(____exports.ActorMotionState) -- 625
	self.partner = __TS__New(____exports.ActorMotionState) -- 626
	self.enemies = {} -- 627
	self.footstepCues = {} -- 628
	self.slideGhosts = {} -- 629
	self.ghostSpawnCd = 0 -- 630
	self.scavCycle = 0 -- 631
	self.prevScavX = 0 -- 632
	self.prevScavDepth = 0 -- 633
	self.scavSpeed = 0 -- 634
	self.scavMoving = false -- 635
	self.dogCycle = 0 -- 636
	self.prevDogX = 0 -- 637
	self.prevDogDepth = 0 -- 638
	self.dogSpeed = 0 -- 639
	self.dogMoving = false -- 640
end -- 624
function ActorAnimController.prototype.reset(self, p) -- 642
	self.player:reset(p.player) -- 643
	self.partner:reset(p.partner) -- 644
	self.enemies = {} -- 645
	do -- 645
		local i = 0 -- 646
		while i < #p.enemies do -- 646
			local ____self_enemies_0 = self.enemies -- 646
			____self_enemies_0[#____self_enemies_0 + 1] = __TS__New(____exports.EnemyAnimState, p.enemies[i + 1], i, p.player.x) -- 647
			i = i + 1 -- 646
		end -- 646
	end -- 646
	self.footstepCues = {} -- 649
	self.slideGhosts = {} -- 650
	self.ghostSpawnCd = 0 -- 651
	self.scavCycle = 0 -- 652
	self.prevScavX = p.scavX -- 653
	self.prevScavDepth = p.scavDepth -- 654
	self.scavSpeed = 0 -- 655
	self.scavMoving = false -- 656
	self.dogCycle = 0 -- 657
	self.prevDogX = p.dogX -- 658
	self.prevDogDepth = p.dogDepth -- 659
	self.dogSpeed = 0 -- 660
	self.dogMoving = false -- 661
end -- 642
function ActorAnimController.prototype.drainFootsteps(self) -- 664
	local out = self.footstepCues -- 665
	self.footstepCues = {} -- 666
	return out -- 667
end -- 664
function ActorAnimController.prototype.updateSlideGhosts(self, dt, a, active, progress) -- 671
	if dt <= 0 then -- 671
		return -- 673
	end -- 673
	if active and progress >= 0.08 and progress <= 0.78 then -- 673
		self.ghostSpawnCd = self.ghostSpawnCd - dt -- 676
		if self.ghostSpawnCd <= 0 then -- 676
			if #self.slideGhosts >= 4 then -- 676
				table.remove(self.slideGhosts, 1) -- 679
			end -- 679
			local ____self_slideGhosts_1 = self.slideGhosts -- 679
			____self_slideGhosts_1[#____self_slideGhosts_1 + 1] = { -- 681
				x = a.x, -- 682
				y = a.y, -- 683
				depth = a.depth, -- 684
				facing = a.facing >= 0 and 1 or -1, -- 685
				progress = progress, -- 686
				life = 0.16, -- 687
				maxLife = 0.16 -- 688
			} -- 688
			self.ghostSpawnCd = 0.04 -- 690
		end -- 690
	else -- 690
		self.ghostSpawnCd = 0 -- 693
	end -- 693
	local w = 0 -- 695
	do -- 695
		local i = 0 -- 696
		while i < #self.slideGhosts do -- 696
			local g = self.slideGhosts[i + 1] -- 697
			g.life = g.life - dt -- 698
			if g.life > 0 then -- 698
				self.slideGhosts[w + 1] = g -- 700
				w = w + 1 -- 701
			end -- 701
			i = i + 1 -- 696
		end -- 696
	end -- 696
	__TS__ArraySetLength(self.slideGhosts, w) -- 696
end -- 671
function ActorAnimController.prototype.updateEnemiesAndNpcs(self, dt, steps, p) -- 707
	local needsSync = #self.enemies ~= #p.enemies -- 710
	if not needsSync then -- 710
		do -- 710
			local i = 0 -- 712
			while i < #p.enemies do -- 712
				if self.enemies[i + 1].enemy ~= p.enemies[i + 1] then -- 712
					needsSync = true -- 714
					break -- 715
				end -- 715
				i = i + 1 -- 712
			end -- 712
		end -- 712
	end -- 712
	if needsSync then -- 712
		local next = {} -- 720
		do -- 720
			local i = 0 -- 721
			while i < #p.enemies do -- 721
				local target = p.enemies[i + 1] -- 722
				local existing -- 723
				if i < #self.enemies and self.enemies[i + 1].enemy == target then -- 723
					existing = self.enemies[i + 1] -- 725
				else -- 725
					do -- 725
						local j = 0 -- 727
						while j < #self.enemies do -- 727
							if self.enemies[j + 1].enemy == target then -- 727
								existing = self.enemies[j + 1] -- 729
								break -- 730
							end -- 730
							j = j + 1 -- 727
						end -- 727
					end -- 727
				end -- 727
				next[#next + 1] = existing or __TS__New(____exports.EnemyAnimState, target, i, p.player.x) -- 734
				i = i + 1 -- 721
			end -- 721
		end -- 721
		self.enemies = next -- 736
	end -- 736
	if dt <= 0 then -- 736
		return -- 739
	end -- 739
	do -- 739
		local i = 0 -- 741
		while i < #p.enemies do -- 741
			self.enemies[i + 1]:update( -- 742
				dt, -- 742
				steps, -- 742
				p.enemies[i + 1], -- 742
				p.player.x, -- 742
				self.footstepCues -- 742
			) -- 742
			i = i + 1 -- 741
		end -- 741
	end -- 741
	if steps > 0 then -- 741
		local simDt = steps * STEP -- 746
		local sdx = p.scavX - self.prevScavX -- 747
		local sdd = p.scavDepth - self.prevScavDepth -- 748
		local scavDist = math.sqrt(sdx * sdx + sdd * sdd) -- 749
		local scavMeasured = scavDist / math.max(STEP, simDt) -- 750
		self.prevScavX = p.scavX -- 751
		self.prevScavDepth = p.scavDepth -- 752
		local scavBackend = math.sqrt(p.scavVx * p.scavVx + p.scavDepthSpeed * p.scavDepthSpeed) -- 753
		if scavMeasured > 280 then -- 753
			self.scavSpeed = 0 -- 755
			self.scavMoving = false -- 756
		else -- 756
			local raw = math.min(scavBackend, scavMeasured * 1.25 + 6) -- 758
			self.scavSpeed = self.scavSpeed + (raw - self.scavSpeed) * math.min(1, simDt * 18) -- 759
			if self.scavSpeed > 10 then -- 759
				self.scavMoving = true -- 761
			elseif self.scavSpeed < 4 then -- 761
				self.scavMoving = false -- 763
			end -- 763
		end -- 763
		local ddx = p.dogX - self.prevDogX -- 767
		local ddd = p.dogDepth - self.prevDogDepth -- 768
		local dogDist = math.sqrt(ddx * ddx + ddd * ddd) -- 769
		local dogMeasured = dogDist / math.max(STEP, simDt) -- 770
		self.prevDogX = p.dogX -- 771
		self.prevDogDepth = p.dogDepth -- 772
		local dogBackend = math.sqrt(p.dogVx * p.dogVx + p.dogDepthSpeed * p.dogDepthSpeed) -- 773
		if dogMeasured > 340 then -- 773
			self.dogSpeed = 0 -- 775
			self.dogMoving = false -- 776
		else -- 776
			local raw = math.min(dogBackend, dogMeasured * 1.25 + 6) -- 778
			self.dogSpeed = self.dogSpeed + (raw - self.dogSpeed) * math.min(1, simDt * 18) -- 779
			if self.dogSpeed > 10 then -- 779
				self.dogMoving = true -- 781
			elseif self.dogSpeed < 4 then -- 781
				self.dogMoving = false -- 783
			end -- 783
		end -- 783
	end -- 783
	if self.scavMoving and self.scavSpeed > 0 then -- 783
		local stride = p.scavState == "chase" and 56 or 44 -- 788
		self.scavCycle = (self.scavCycle + self.scavSpeed * dt / stride) % 1 -- 789
	end -- 789
	if self.dogMoving and self.dogSpeed > 0 then -- 789
		local stride = p.dogState == "chase" and 54 or 36 -- 792
		self.dogCycle = (self.dogCycle + self.dogSpeed * dt / stride) % 1 -- 793
	end -- 793
end -- 707
return ____exports -- 707