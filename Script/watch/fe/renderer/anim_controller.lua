-- [ts]: anim_controller.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__ArraySetLength = ____lualib.__TS__ArraySetLength -- 1
local ____exports = {} -- 1
____exports.IDENTITY_JUICE = { -- 63
	offsetX = 0, -- 64
	offsetY = 0, -- 65
	scaleXMul = 1, -- 66
	scaleYMul = 1, -- 67
	angleOffset = 0, -- 68
	hitFlash = 0 -- 69
} -- 69
local TURN_DURATION = 0.088 -- 72
local TURN_SKID_DURATION = 0.115 -- 73
local BRAKE_DURATION = 0.125 -- 74
local JUMP_DURATION = 0.125 -- 75
local LAND_IDLE_DURATION = 0.135 -- 76
local LAND_RUN_DURATION = 0.09 -- 77
local RECOIL_DURATION = 0.165 -- 78
local HIT_DURATION = 0.24 -- 79
local AIM_HOLD_DURATION = 0.52 -- 80
local function clamp(v, lo, hi) -- 82
	return v <= lo and lo or (v >= hi and hi or v) -- 83
end -- 82
local function clamp01(v) -- 86
	return clamp(v, 0, 1) -- 87
end -- 86
____exports.ActorMotionState = __TS__Class() -- 90
local ActorMotionState = ____exports.ActorMotionState -- 90
ActorMotionState.name = "ActorMotionState" -- 90
function ActorMotionState.prototype.____constructor(self) -- 90
	self.facing = 1 -- 91
	self.turnTimer = 0 -- 92
	self.turnSkidTimer = 0 -- 93
	self.brakeTimer = 0 -- 94
	self.wasOnGround = true -- 95
	self.prevVy = 0 -- 96
	self.jumpTimer = 0 -- 97
	self.landTimer = 0 -- 98
	self.landDuration = LAND_IDLE_DURATION -- 99
	self.landStrength = 1 -- 100
	self.landMoving = false -- 101
	self.airTime = 0 -- 102
	self.recoilTimer = 0 -- 103
	self.recoilDir = 1 -- 104
	self.hitTimer = 0 -- 105
	self.hitDir = 1 -- 106
	self.hitJitterPhase = 0 -- 107
	self.aimHoldTimer = 0 -- 110
	self.aimAngleDeg = 0 -- 111
	self.aimFacing = 1 -- 112
	self.recoilSpring = 0 -- 113
	self.backpedaling = false -- 114
	self.locoState = "idle" -- 117
	self.idleTime = 0 -- 118
	self.coverTime = 0 -- 119
	self.stateKey = "" -- 120
	self.stateTime = 0 -- 121
	self.lastStrideHalf = -1 -- 124
	self.wasMoving = false -- 125
	self.prevSpeed = 0 -- 126
	self.prevMoveSign = 0 -- 127
	self.crouchCycle = 0 -- 128
	self.pushCycle = 0 -- 129
	self.prevX = 0 -- 130
	self.prevDepth = 0 -- 131
end -- 90
function ActorMotionState.prototype.reset(self, a) -- 133
	self.facing = a.facing >= 0 and 1 or -1 -- 134
	self.turnTimer = 0 -- 135
	self.turnSkidTimer = 0 -- 136
	self.brakeTimer = 0 -- 137
	self.wasOnGround = a.onGround -- 138
	self.prevVy = a.vy -- 139
	self.jumpTimer = 0 -- 140
	self.landTimer = 0 -- 141
	self.landDuration = LAND_IDLE_DURATION -- 142
	self.landStrength = 1 -- 143
	self.landMoving = false -- 144
	self.airTime = 0 -- 145
	self.recoilTimer = 0 -- 146
	self.recoilDir = self.facing -- 147
	self.hitTimer = 0 -- 148
	self.hitDir = self.facing -- 149
	self.hitJitterPhase = 0 -- 150
	self.aimHoldTimer = 0 -- 151
	self.aimAngleDeg = 0 -- 152
	self.aimFacing = self.facing -- 153
	self.recoilSpring = 0 -- 154
	self.backpedaling = false -- 155
	self.locoState = "idle" -- 156
	self.idleTime = 0 -- 157
	self.coverTime = 0 -- 158
	self.stateKey = "" -- 159
	self.stateTime = 0 -- 160
	self.lastStrideHalf = -1 -- 161
	self.wasMoving = false -- 162
	self.prevSpeed = 0 -- 163
	self.prevMoveSign = 0 -- 164
	self.crouchCycle = 0 -- 165
	self.pushCycle = 0 -- 166
	self.prevX = a.x -- 167
	self.prevDepth = a.depth -- 168
end -- 133
function ActorMotionState.prototype.triggerRecoil(self, dir) -- 171
	self.recoilTimer = RECOIL_DURATION -- 172
	self.recoilDir = dir >= 0 and 1 or -1 -- 173
	self.recoilSpring = 1 -- 174
end -- 171
function ActorMotionState.prototype.triggerShot(self, aimAngleDeg, aimFacing) -- 178
	local f = aimFacing >= 0 and 1 or -1 -- 179
	self.aimFacing = f -- 180
	self.aimAngleDeg = clamp(aimAngleDeg, -45, 55) -- 181
	self.aimHoldTimer = AIM_HOLD_DURATION -- 182
	self:triggerRecoil(f) -- 183
end -- 178
function ActorMotionState.prototype.trackAimAngle(self, targetDeg, aimFacing, dt) -- 187
	if dt <= 0 then -- 187
		return -- 189
	end -- 189
	local f = aimFacing >= 0 and 1 or -1 -- 191
	self.aimFacing = f -- 192
	local clamped = clamp(targetDeg, -45, 55) -- 193
	local k = math.min(1, dt * 24) -- 194
	self.aimAngleDeg = self.aimAngleDeg + (clamped - self.aimAngleDeg) * k -- 195
end -- 187
function ActorMotionState.prototype.triggerHit(self, dir) -- 198
	self.hitTimer = HIT_DURATION -- 199
	self.hitDir = dir >= 0 and 1 or -1 -- 200
	self.hitJitterPhase = 0 -- 201
end -- 198
function ActorMotionState.prototype.update(self, dt, a, strideCycle, strideSpeed, strideEffort, isCovering, outCues) -- 204
	if dt <= 0 then -- 204
		return -- 214
	end -- 214
	local f = a.facing >= 0 and 1 or -1 -- 216
	local dx = a.x - self.prevX -- 217
	local dd = a.depth - self.prevDepth -- 218
	local stepDist = math.sqrt(dx * dx + dd * dd) -- 219
	local moveSign = math.abs(dx) > 0.2 and (dx > 0 and 1 or -1) or (math.abs(a.vx) > 10 and (a.vx > 0 and 1 or -1) or 0) -- 220
	self.prevX = a.x -- 221
	self.prevDepth = a.depth -- 222
	if f ~= self.facing then -- 222
		local wasFastGround = a.onGround and not a.crouch and not isCovering and a.rollT <= 0 and (self.prevSpeed > 120 or strideEffort > 0.65) -- 226
		self.facing = f -- 228
		self.turnTimer = TURN_DURATION -- 229
		if wasFastGround then -- 229
			self.turnSkidTimer = TURN_SKID_DURATION -- 231
			outCues[#outCues + 1] = { -- 232
				x = a.x - f * a.w * 0.2, -- 233
				y = a.y, -- 234
				depth = a.depth, -- 235
				facing = -f, -- 236
				kind = "brake", -- 237
				strength = 0.95 -- 238
			} -- 238
		end -- 238
	end -- 238
	self.backpedaling = self.aimHoldTimer > 0 and a.onGround and not a.crouch and a.rollT <= 0 and moveSign ~= 0 and moveSign ~= self.aimFacing and strideSpeed > 18 -- 244
	if a.crouch and a.onGround and stepDist > 0.05 then -- 244
		self.crouchCycle = (self.crouchCycle + stepDist / math.max(24, a.h * 1.05)) % 1 -- 248
	end -- 248
	if a.onGround and stepDist > 0.05 then -- 248
		self.pushCycle = (self.pushCycle + stepDist / math.max(30, a.h * 0.92)) % 1 -- 251
	end -- 251
	if self.wasOnGround and not a.onGround then -- 251
		self.airTime = 0 -- 256
		if a.vy > 30 then -- 256
			self.jumpTimer = JUMP_DURATION -- 258
			outCues[#outCues + 1] = { -- 259
				x = a.x, -- 260
				y = a.y, -- 261
				depth = a.depth, -- 262
				facing = f, -- 263
				kind = "jump", -- 264
				strength = 0.95 -- 265
			} -- 265
		end -- 265
	elseif not self.wasOnGround and a.onGround then -- 265
		self.landMoving = strideSpeed > 26 or math.abs(a.vx) > 26 -- 269
		self.landDuration = self.landMoving and LAND_RUN_DURATION or LAND_IDLE_DURATION -- 270
		self.landTimer = self.landDuration -- 271
		self.landStrength = clamp01(math.abs(self.prevVy) / 340) -- 272
		if self.landStrength < 0.38 then -- 272
			self.landStrength = 0.38 -- 274
		end -- 274
		self.airTime = 0 -- 276
		outCues[#outCues + 1] = { -- 277
			x = a.x, -- 278
			y = a.y, -- 279
			depth = a.depth, -- 280
			facing = f, -- 281
			kind = "land", -- 282
			strength = self.landStrength -- 283
		} -- 283
	elseif not a.onGround then -- 283
		self.airTime = self.airTime + dt -- 286
	end -- 286
	self.wasOnGround = a.onGround -- 288
	self.prevVy = a.vy -- 289
	local movingFast = a.alive and a.onGround and not a.crouch and not a.covered and a.rollT <= 0 and strideSpeed > 18 -- 292
	if movingFast and strideEffort > 0.35 then -- 292
		local shifted = (strideCycle + 0.97) % 1 -- 294
		local half = shifted < 0.5 and 0 or 1 -- 295
		if self.lastStrideHalf ~= -1 and half ~= self.lastStrideHalf then -- 295
			outCues[#outCues + 1] = { -- 297
				x = a.x - f * a.w * 0.16, -- 298
				y = a.y, -- 299
				depth = a.depth, -- 300
				facing = f, -- 301
				kind = "step", -- 302
				strength = clamp01(strideSpeed / 230) -- 303
			} -- 303
		end -- 303
		self.lastStrideHalf = half -- 306
		self.brakeTimer = 0 -- 307
	else -- 307
		if self.wasMoving and a.onGround and a.rollT <= 0 and strideSpeed <= 14 then -- 307
			self.brakeTimer = BRAKE_DURATION -- 310
			outCues[#outCues + 1] = { -- 311
				x = a.x + f * a.w * 0.24, -- 312
				y = a.y, -- 313
				depth = a.depth, -- 314
				facing = f, -- 315
				kind = "brake", -- 316
				strength = clamp(self.prevSpeed / 220, 0.55, 1) -- 317
			} -- 317
		end -- 317
		self.lastStrideHalf = -1 -- 320
	end -- 320
	self.wasMoving = movingFast and strideEffort > 0.45 -- 322
	self.prevSpeed = strideSpeed -- 323
	self.prevMoveSign = moveSign -- 324
	if a.alive and a.onGround and not a.crouch and not isCovering and a.rollT <= 0 and strideSpeed <= 8 and strideEffort <= 0.001 then -- 324
		self.idleTime = self.idleTime + dt -- 328
	else -- 328
		self.idleTime = 0 -- 330
	end -- 330
	if isCovering and a.alive then -- 330
		self.coverTime = self.coverTime + dt -- 333
	else -- 333
		self.coverTime = 0 -- 335
	end -- 335
	if self.turnTimer > 0 then -- 335
		self.turnTimer = math.max(0, self.turnTimer - dt) -- 339
	end -- 339
	if self.turnSkidTimer > 0 then -- 339
		self.turnSkidTimer = math.max(0, self.turnSkidTimer - dt) -- 340
	end -- 340
	if self.brakeTimer > 0 then -- 340
		self.brakeTimer = math.max(0, self.brakeTimer - dt) -- 341
	end -- 341
	if self.jumpTimer > 0 then -- 341
		self.jumpTimer = math.max(0, self.jumpTimer - dt) -- 342
	end -- 342
	if self.landTimer > 0 then -- 342
		self.landTimer = math.max(0, self.landTimer - dt) -- 343
	end -- 343
	if self.recoilTimer > 0 then -- 343
		self.recoilTimer = math.max(0, self.recoilTimer - dt) -- 344
	end -- 344
	if self.recoilSpring > 0 then -- 344
		self.recoilSpring = math.max(0, self.recoilSpring - dt / 0.14) -- 345
	end -- 345
	if self.aimHoldTimer > 0 then -- 345
		self.aimHoldTimer = math.max(0, self.aimHoldTimer - dt) -- 346
	end -- 346
	if self.hitTimer > 0 then -- 346
		self.hitTimer = math.max(0, self.hitTimer - dt) -- 348
		self.hitJitterPhase = self.hitJitterPhase + dt * 58 -- 349
	end -- 349
	if self.hitTimer > 0.08 then -- 349
		self.locoState = "hit" -- 354
	elseif a.rollT > 0 then -- 354
		self.locoState = "slide" -- 356
	elseif isCovering then -- 356
		self.locoState = "cover" -- 358
	elseif a.crouch then -- 358
		self.locoState = "crouch" -- 360
	elseif not a.onGround then -- 360
		if a.vy > 75 then -- 360
			self.locoState = "jump_rise" -- 363
		elseif a.vy > -75 then -- 363
			self.locoState = "jump_apex" -- 365
		else -- 365
			self.locoState = "fall" -- 367
		end -- 367
	elseif self.landTimer > 0.03 then -- 367
		self.locoState = self.landMoving and "land_run" or "land_idle" -- 370
	elseif self.turnSkidTimer > 0 then -- 370
		self.locoState = "turn_skid" -- 372
	elseif self.brakeTimer > 0 and strideSpeed <= 12 then -- 372
		self.locoState = "brake" -- 374
	elseif strideSpeed > 8 then -- 374
		self.locoState = strideEffort < 0.85 and "run_start" or "run" -- 376
	else -- 376
		self.locoState = "idle" -- 378
	end -- 378
end -- 204
function ActorMotionState.prototype.trackState(self, key, dt) -- 382
	if self.stateKey ~= key then -- 382
		self.stateKey = key -- 384
		self.stateTime = 0 -- 385
	else -- 385
		self.stateTime = self.stateTime + dt -- 387
	end -- 387
	return self.stateTime -- 389
end -- 382
function ActorMotionState.prototype.sampleJuice(self, ppu) -- 393
	local offsetX = 0 -- 394
	local offsetY = 0 -- 395
	local scaleXMul = 1 -- 396
	local scaleYMul = 1 -- 397
	local angleOffset = 0 -- 398
	local hitFlash = 0 -- 399
	if self.turnTimer > 0 then -- 399
		local k = self.turnTimer / TURN_DURATION -- 403
		local s = math.sin(k * math.pi * 0.5) -- 404
		scaleXMul = scaleXMul * (1 - 0.18 * s) -- 405
		scaleYMul = scaleYMul * (1 + 0.07 * s) -- 406
	end -- 406
	if self.turnSkidTimer > 0 then -- 406
		local k = self.turnSkidTimer / TURN_SKID_DURATION -- 409
		local s = math.sin(k * math.pi) -- 410
		angleOffset = angleOffset - self.facing * 5.8 * s -- 411
		scaleXMul = scaleXMul * (1 + 0.05 * s) -- 412
		scaleYMul = scaleYMul * (1 - 0.05 * s) -- 413
	end -- 413
	if self.brakeTimer > 0 then -- 413
		local k = self.brakeTimer / BRAKE_DURATION -- 417
		local s = math.sin(k * math.pi * 0.85) -- 418
		angleOffset = angleOffset - self.facing * 4.4 * s -- 419
		scaleXMul = scaleXMul * (1 + 0.04 * s) -- 420
		scaleYMul = scaleYMul * (1 - 0.04 * s) -- 421
	end -- 421
	if self.jumpTimer > 0 then -- 421
		local k = self.jumpTimer / JUMP_DURATION -- 425
		local s = math.sin(k * math.pi) -- 426
		scaleXMul = scaleXMul * (1 - 0.1 * s) -- 427
		scaleYMul = scaleYMul * (1 + 0.11 * s) -- 428
	end -- 428
	if self.landTimer > 0 then -- 428
		local k = self.landTimer / math.max(0.01, self.landDuration) -- 432
		local s = math.sin(k * math.pi) -- 433
		local str = self.landStrength -- 434
		local mag = self.landMoving and 0.1 or 0.15 -- 435
		scaleXMul = scaleXMul * (1 + mag * s * str) -- 436
		scaleYMul = scaleYMul * (1 - mag * 0.92 * s * str) -- 437
		if self.landMoving then -- 437
			angleOffset = angleOffset + self.facing * 3.8 * s * str -- 439
		end -- 439
	end -- 439
	if self.recoilTimer > 0 then -- 439
		local k = self.recoilTimer / RECOIL_DURATION -- 444
		local punch = k * k -- 445
		offsetX = offsetX - self.recoilDir * 3.6 * punch * ppu -- 446
		angleOffset = angleOffset - self.recoilDir * 2.8 * punch -- 447
		scaleXMul = scaleXMul * (1 - 0.035 * punch) -- 448
		scaleYMul = scaleYMul * (1 + 0.035 * punch) -- 449
	end -- 449
	if self.hitTimer > 0 then -- 449
		local k = self.hitTimer / HIT_DURATION -- 453
		hitFlash = k > 0.58 and 1 or k / 0.58 -- 454
		local jitter = k > 0.52 and math.sin(self.hitJitterPhase) * 2 * ppu or 0 -- 455
		offsetX = offsetX + (-self.hitDir * 4.2 * k * ppu + jitter) -- 456
		angleOffset = angleOffset - self.hitDir * 7.2 * math.sin(k * math.pi) -- 457
		scaleXMul = scaleXMul * (1 - 0.06 * k) -- 458
		scaleYMul = scaleYMul * (1 + 0.06 * k) -- 459
	end -- 459
	return { -- 461
		offsetX = offsetX, -- 461
		offsetY = offsetY, -- 461
		scaleXMul = scaleXMul, -- 461
		scaleYMul = scaleYMul, -- 461
		angleOffset = angleOffset, -- 461
		hitFlash = hitFlash -- 461
	} -- 461
end -- 393
____exports.EnemyAnimState = __TS__Class() -- 465
local EnemyAnimState = ____exports.EnemyAnimState -- 465
EnemyAnimState.name = "EnemyAnimState" -- 465
function EnemyAnimState.prototype.____constructor(self, e, index, playerX) -- 487
	self.facing = -1 -- 467
	self.prevX = 0 -- 468
	self.prevDepth = 0 -- 469
	self.speed = 0 -- 470
	self.walkCycle = 0 -- 471
	self.alive = true -- 472
	self.deathTime = 0 -- 473
	self.deathSlideX = 0 -- 474
	self.deathDir = 1 -- 475
	self.corpseLanded = false -- 476
	self.warnTime = 0 -- 477
	self.warnMax = 36 -- 478
	self.wasWarn = false -- 479
	self.swingTime = 0 -- 480
	self.wasSwing = false -- 481
	self.hitTime = 0 -- 482
	self.hitFlash = 0 -- 483
	self.hitJitterPhase = 0 -- 484
	self.idlePhase = 0 -- 485
	self.enemy = e -- 488
	self.prevX = e.x -- 489
	self.prevDepth = e.depth or 0 -- 490
	self.alive = e.alive -- 491
	self.facing = playerX ~= nil and (playerX >= e.x and 1 or -1) or -1 -- 492
	self.idlePhase = index * 1.37 % 6.283 -- 493
	if not e.alive then -- 493
		self.deathTime = 1 -- 496
		self.corpseLanded = true -- 497
	end -- 497
end -- 487
function EnemyAnimState.prototype.update(self, dt, e, playerX, outCues) -- 501
	if dt <= 0 then -- 501
		return -- 503
	end -- 503
	local depth = e.depth or 0 -- 505
	local dx = e.x - self.prevX -- 506
	local dd = depth - self.prevDepth -- 507
	local dist = math.sqrt(dx * dx + dd * dd) -- 508
	self.speed = dist / math.max(0.001, dt) -- 509
	self.prevX = e.x -- 510
	self.prevDepth = depth -- 511
	if e.alive then -- 511
		self.facing = playerX >= e.x and 1 or -1 -- 514
		if self.speed > 5 then -- 514
			self.walkCycle = (self.walkCycle + dist / math.max(36, e.h * 0.95)) % 1 -- 516
		end -- 516
	end -- 516
	if not e.alive then -- 516
		if self.alive then -- 516
			self.alive = false -- 522
			self.deathTime = 0 -- 523
			self.deathSlideX = 0 -- 524
			self.deathDir = e.x >= playerX and 1 or -1 -- 525
			self.corpseLanded = false -- 526
			self.hitFlash = 1 -- 527
			self.hitJitterPhase = 0 -- 528
		else -- 528
			self.deathTime = self.deathTime + dt -- 530
			if self.deathTime < 0.3 then -- 530
				local decay = 1 - self.deathTime / 0.3 -- 533
				self.deathSlideX = self.deathSlideX + self.deathDir * 82 * decay * dt -- 534
				self.hitJitterPhase = self.hitJitterPhase + dt * 62 -- 535
			elseif not self.corpseLanded then -- 535
				self.corpseLanded = true -- 537
				outCues[#outCues + 1] = { -- 538
					x = e.x + self.deathSlideX, -- 539
					y = e.y, -- 540
					depth = depth, -- 541
					facing = self.deathDir, -- 542
					kind = "land", -- 543
					strength = 0.72 -- 544
				} -- 544
			end -- 544
		end -- 544
	else -- 544
		self.alive = true -- 549
		self.deathTime = 0 -- 550
		self.deathSlideX = 0 -- 551
		self.corpseLanded = false -- 552
	end -- 552
	if e.warnT > 0 then -- 552
		if not self.wasWarn then -- 552
			self.warnTime = 0 -- 557
			self.warnMax = math.max(12, e.warnT) -- 558
			self.wasWarn = true -- 559
		else -- 559
			self.warnTime = self.warnTime + dt -- 561
		end -- 561
	else -- 561
		self.wasWarn = false -- 564
		self.warnTime = 0 -- 565
	end -- 565
	local swinging = (e.swingT or 0) > 0 -- 568
	if swinging then -- 568
		if not self.wasSwing then -- 568
			self.swingTime = 0 -- 571
			self.wasSwing = true -- 572
		else -- 572
			self.swingTime = self.swingTime + dt -- 574
		end -- 574
	else -- 574
		self.wasSwing = false -- 577
		self.swingTime = 0 -- 578
	end -- 578
	if e.hitT > 0 then -- 578
		self.hitTime = self.hitTime + dt -- 582
		self.hitFlash = math.min(1, e.hitT * 2.8) -- 583
		self.hitJitterPhase = self.hitJitterPhase + dt * 64 -- 584
	else -- 584
		self.hitTime = 0 -- 586
		self.hitFlash = math.max(0, self.hitFlash - dt * 5.2) -- 587
	end -- 587
end -- 501
____exports.ActorAnimController = __TS__Class() -- 592
local ActorAnimController = ____exports.ActorAnimController -- 592
ActorAnimController.name = "ActorAnimController" -- 592
function ActorAnimController.prototype.____constructor(self) -- 592
	self.player = __TS__New(____exports.ActorMotionState) -- 593
	self.partner = __TS__New(____exports.ActorMotionState) -- 594
	self.enemies = {} -- 595
	self.footstepCues = {} -- 596
	self.slideGhosts = {} -- 597
	self.ghostSpawnCd = 0 -- 598
	self.scavCycle = 0 -- 599
	self.prevScavX = 0 -- 600
	self.dogCycle = 0 -- 601
	self.prevDogX = 0 -- 602
end -- 592
function ActorAnimController.prototype.reset(self, p) -- 604
	self.player:reset(p.player) -- 605
	self.partner:reset(p.partner) -- 606
	self.enemies = {} -- 607
	do -- 607
		local i = 0 -- 608
		while i < #p.enemies do -- 608
			local ____self_enemies_0 = self.enemies -- 608
			____self_enemies_0[#____self_enemies_0 + 1] = __TS__New(____exports.EnemyAnimState, p.enemies[i + 1], i, p.player.x) -- 609
			i = i + 1 -- 608
		end -- 608
	end -- 608
	self.footstepCues = {} -- 611
	self.slideGhosts = {} -- 612
	self.ghostSpawnCd = 0 -- 613
	self.scavCycle = 0 -- 614
	self.prevScavX = p.scavX -- 615
	self.dogCycle = 0 -- 616
	self.prevDogX = p.dogX -- 617
end -- 604
function ActorAnimController.prototype.drainFootsteps(self) -- 620
	local out = self.footstepCues -- 621
	self.footstepCues = {} -- 622
	return out -- 623
end -- 620
function ActorAnimController.prototype.updateSlideGhosts(self, dt, a, active, progress) -- 627
	if dt <= 0 then -- 627
		return -- 629
	end -- 629
	if active and progress >= 0.08 and progress <= 0.78 then -- 629
		self.ghostSpawnCd = self.ghostSpawnCd - dt -- 632
		if self.ghostSpawnCd <= 0 then -- 632
			if #self.slideGhosts >= 4 then -- 632
				table.remove(self.slideGhosts, 1) -- 635
			end -- 635
			local ____self_slideGhosts_1 = self.slideGhosts -- 635
			____self_slideGhosts_1[#____self_slideGhosts_1 + 1] = { -- 637
				x = a.x, -- 638
				y = a.y, -- 639
				depth = a.depth, -- 640
				facing = a.facing >= 0 and 1 or -1, -- 641
				progress = progress, -- 642
				life = 0.16, -- 643
				maxLife = 0.16 -- 644
			} -- 644
			self.ghostSpawnCd = 0.04 -- 646
		end -- 646
	else -- 646
		self.ghostSpawnCd = 0 -- 649
	end -- 649
	local w = 0 -- 651
	do -- 651
		local i = 0 -- 652
		while i < #self.slideGhosts do -- 652
			local g = self.slideGhosts[i + 1] -- 653
			g.life = g.life - dt -- 654
			if g.life > 0 then -- 654
				self.slideGhosts[w + 1] = g -- 656
				w = w + 1 -- 657
			end -- 657
			i = i + 1 -- 652
		end -- 652
	end -- 652
	__TS__ArraySetLength(self.slideGhosts, w) -- 652
end -- 627
function ActorAnimController.prototype.updateEnemiesAndNpcs(self, dt, p) -- 663
	local needsSync = #self.enemies ~= #p.enemies -- 666
	if not needsSync then -- 666
		do -- 666
			local i = 0 -- 668
			while i < #p.enemies do -- 668
				if self.enemies[i + 1].enemy ~= p.enemies[i + 1] then -- 668
					needsSync = true -- 670
					break -- 671
				end -- 671
				i = i + 1 -- 668
			end -- 668
		end -- 668
	end -- 668
	if needsSync then -- 668
		local next = {} -- 676
		do -- 676
			local i = 0 -- 677
			while i < #p.enemies do -- 677
				local target = p.enemies[i + 1] -- 678
				local existing -- 679
				if i < #self.enemies and self.enemies[i + 1].enemy == target then -- 679
					existing = self.enemies[i + 1] -- 681
				else -- 681
					do -- 681
						local j = 0 -- 683
						while j < #self.enemies do -- 683
							if self.enemies[j + 1].enemy == target then -- 683
								existing = self.enemies[j + 1] -- 685
								break -- 686
							end -- 686
							j = j + 1 -- 683
						end -- 683
					end -- 683
				end -- 683
				next[#next + 1] = existing or __TS__New(____exports.EnemyAnimState, target, i, p.player.x) -- 690
				i = i + 1 -- 677
			end -- 677
		end -- 677
		self.enemies = next -- 692
	end -- 692
	if dt <= 0 then -- 692
		return -- 695
	end -- 695
	do -- 695
		local i = 0 -- 697
		while i < #p.enemies do -- 697
			self.enemies[i + 1]:update(dt, p.enemies[i + 1], p.player.x, self.footstepCues) -- 698
			i = i + 1 -- 697
		end -- 697
	end -- 697
	local scavDist = math.abs(p.scavX - self.prevScavX) -- 701
	self.prevScavX = p.scavX -- 702
	if scavDist > 0.05 then -- 702
		local stride = p.scavState == "chase" and 56 or 44 -- 704
		self.scavCycle = (self.scavCycle + scavDist / stride) % 1 -- 705
	end -- 705
	local dogDist = math.abs(p.dogX - self.prevDogX) -- 708
	self.prevDogX = p.dogX -- 709
	if dogDist > 0.05 then -- 709
		local stride = p.dogState == "chase" and 54 or 36 -- 711
		self.dogCycle = (self.dogCycle + dogDist / stride) % 1 -- 712
	end -- 712
end -- 663
return ____exports -- 663