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
function EnemyAnimState.prototype.____constructor(self, e, index) -- 485
	self.prevX = 0 -- 466
	self.prevDepth = 0 -- 467
	self.speed = 0 -- 468
	self.walkCycle = 0 -- 469
	self.alive = true -- 470
	self.deathTime = 0 -- 471
	self.deathSlideX = 0 -- 472
	self.deathDir = 1 -- 473
	self.corpseLanded = false -- 474
	self.warnTime = 0 -- 475
	self.warnMax = 36 -- 476
	self.wasWarn = false -- 477
	self.swingTime = 0 -- 478
	self.wasSwing = false -- 479
	self.hitTime = 0 -- 480
	self.hitFlash = 0 -- 481
	self.hitJitterPhase = 0 -- 482
	self.idlePhase = 0 -- 483
	self.prevX = e.x -- 486
	self.prevDepth = e.depth or 0 -- 487
	self.alive = e.alive -- 488
	self.idlePhase = index * 1.37 % 6.283 -- 489
end -- 485
function EnemyAnimState.prototype.update(self, dt, e, playerX, outCues) -- 492
	if dt <= 0 then -- 492
		return -- 494
	end -- 494
	local depth = e.depth or 0 -- 496
	local dx = e.x - self.prevX -- 497
	local dd = depth - self.prevDepth -- 498
	local dist = math.sqrt(dx * dx + dd * dd) -- 499
	self.speed = dist / math.max(0.001, dt) -- 500
	self.prevX = e.x -- 501
	self.prevDepth = depth -- 502
	if e.alive and self.speed > 5 then -- 502
		self.walkCycle = (self.walkCycle + dist / math.max(36, e.h * 0.95)) % 1 -- 505
	end -- 505
	if not e.alive then -- 505
		if self.alive then -- 505
			self.alive = false -- 510
			self.deathTime = 0 -- 511
			self.deathSlideX = 0 -- 512
			self.deathDir = e.x >= playerX and 1 or -1 -- 513
			self.corpseLanded = false -- 514
			self.hitFlash = 1 -- 515
			self.hitJitterPhase = 0 -- 516
		else -- 516
			self.deathTime = self.deathTime + dt -- 518
			if self.deathTime < 0.3 then -- 518
				local decay = 1 - self.deathTime / 0.3 -- 521
				self.deathSlideX = self.deathSlideX + self.deathDir * 82 * decay * dt -- 522
				self.hitJitterPhase = self.hitJitterPhase + dt * 62 -- 523
			elseif not self.corpseLanded then -- 523
				self.corpseLanded = true -- 525
				outCues[#outCues + 1] = { -- 526
					x = e.x + self.deathSlideX, -- 527
					y = e.y, -- 528
					depth = depth, -- 529
					facing = self.deathDir, -- 530
					kind = "land", -- 531
					strength = 0.72 -- 532
				} -- 532
			end -- 532
		end -- 532
	else -- 532
		self.alive = true -- 537
		self.deathTime = 0 -- 538
		self.deathSlideX = 0 -- 539
		self.corpseLanded = false -- 540
	end -- 540
	if e.warnT > 0 then -- 540
		if not self.wasWarn then -- 540
			self.warnTime = 0 -- 545
			self.warnMax = math.max(12, e.warnT) -- 546
			self.wasWarn = true -- 547
		else -- 547
			self.warnTime = self.warnTime + dt -- 549
		end -- 549
	else -- 549
		self.wasWarn = false -- 552
		self.warnTime = 0 -- 553
	end -- 553
	local swinging = (e.swingT or 0) > 0 -- 556
	if swinging then -- 556
		if not self.wasSwing then -- 556
			self.swingTime = 0 -- 559
			self.wasSwing = true -- 560
		else -- 560
			self.swingTime = self.swingTime + dt -- 562
		end -- 562
	else -- 562
		self.wasSwing = false -- 565
		self.swingTime = 0 -- 566
	end -- 566
	if e.hitT > 0 then -- 566
		self.hitTime = self.hitTime + dt -- 570
		self.hitFlash = math.min(1, e.hitT * 2.8) -- 571
		self.hitJitterPhase = self.hitJitterPhase + dt * 64 -- 572
	else -- 572
		self.hitTime = 0 -- 574
		self.hitFlash = math.max(0, self.hitFlash - dt * 5.2) -- 575
	end -- 575
end -- 492
____exports.ActorAnimController = __TS__Class() -- 580
local ActorAnimController = ____exports.ActorAnimController -- 580
ActorAnimController.name = "ActorAnimController" -- 580
function ActorAnimController.prototype.____constructor(self) -- 580
	self.player = __TS__New(____exports.ActorMotionState) -- 581
	self.partner = __TS__New(____exports.ActorMotionState) -- 582
	self.enemies = {} -- 583
	self.footstepCues = {} -- 584
	self.slideGhosts = {} -- 585
	self.ghostSpawnCd = 0 -- 586
	self.scavCycle = 0 -- 587
	self.prevScavX = 0 -- 588
	self.dogCycle = 0 -- 589
	self.prevDogX = 0 -- 590
end -- 580
function ActorAnimController.prototype.reset(self, p) -- 592
	self.player:reset(p.player) -- 593
	self.partner:reset(p.partner) -- 594
	self.enemies = {} -- 595
	do -- 595
		local i = 0 -- 596
		while i < #p.enemies do -- 596
			local ____self_enemies_0 = self.enemies -- 596
			____self_enemies_0[#____self_enemies_0 + 1] = __TS__New(____exports.EnemyAnimState, p.enemies[i + 1], i) -- 597
			i = i + 1 -- 596
		end -- 596
	end -- 596
	self.footstepCues = {} -- 599
	self.slideGhosts = {} -- 600
	self.ghostSpawnCd = 0 -- 601
	self.scavCycle = 0 -- 602
	self.prevScavX = p.scavX -- 603
	self.dogCycle = 0 -- 604
	self.prevDogX = p.dogX -- 605
end -- 592
function ActorAnimController.prototype.drainFootsteps(self) -- 608
	local out = self.footstepCues -- 609
	self.footstepCues = {} -- 610
	return out -- 611
end -- 608
function ActorAnimController.prototype.updateSlideGhosts(self, dt, a, active, progress) -- 615
	if dt <= 0 then -- 615
		return -- 617
	end -- 617
	if active and progress >= 0.08 and progress <= 0.78 then -- 617
		self.ghostSpawnCd = self.ghostSpawnCd - dt -- 620
		if self.ghostSpawnCd <= 0 then -- 620
			if #self.slideGhosts >= 4 then -- 620
				table.remove(self.slideGhosts, 1) -- 623
			end -- 623
			local ____self_slideGhosts_1 = self.slideGhosts -- 623
			____self_slideGhosts_1[#____self_slideGhosts_1 + 1] = { -- 625
				x = a.x, -- 626
				y = a.y, -- 627
				depth = a.depth, -- 628
				facing = a.facing >= 0 and 1 or -1, -- 629
				progress = progress, -- 630
				life = 0.16, -- 631
				maxLife = 0.16 -- 632
			} -- 632
			self.ghostSpawnCd = 0.04 -- 634
		end -- 634
	else -- 634
		self.ghostSpawnCd = 0 -- 637
	end -- 637
	local w = 0 -- 639
	do -- 639
		local i = 0 -- 640
		while i < #self.slideGhosts do -- 640
			local g = self.slideGhosts[i + 1] -- 641
			g.life = g.life - dt -- 642
			if g.life > 0 then -- 642
				self.slideGhosts[w + 1] = g -- 644
				w = w + 1 -- 645
			end -- 645
			i = i + 1 -- 640
		end -- 640
	end -- 640
	__TS__ArraySetLength(self.slideGhosts, w) -- 640
end -- 615
function ActorAnimController.prototype.updateEnemiesAndNpcs(self, dt, p) -- 651
	if dt <= 0 then -- 651
		return -- 653
	end -- 653
	if #self.enemies ~= #p.enemies then -- 653
		self.enemies = {} -- 656
		do -- 656
			local i = 0 -- 657
			while i < #p.enemies do -- 657
				local ____self_enemies_2 = self.enemies -- 657
				____self_enemies_2[#____self_enemies_2 + 1] = __TS__New(____exports.EnemyAnimState, p.enemies[i + 1], i) -- 658
				i = i + 1 -- 657
			end -- 657
		end -- 657
	end -- 657
	do -- 657
		local i = 0 -- 661
		while i < #p.enemies do -- 661
			self.enemies[i + 1]:update(dt, p.enemies[i + 1], p.player.x, self.footstepCues) -- 662
			i = i + 1 -- 661
		end -- 661
	end -- 661
	local scavDist = math.abs(p.scavX - self.prevScavX) -- 665
	self.prevScavX = p.scavX -- 666
	if scavDist > 0.05 then -- 666
		local stride = p.scavState == "chase" and 56 or 44 -- 668
		self.scavCycle = (self.scavCycle + scavDist / stride) % 1 -- 669
	end -- 669
	local dogDist = math.abs(p.dogX - self.prevDogX) -- 672
	self.prevDogX = p.dogX -- 673
	if dogDist > 0.05 then -- 673
		local stride = p.dogState == "chase" and 54 or 36 -- 675
		self.dogCycle = (self.dogCycle + dogDist / stride) % 1 -- 676
	end -- 676
end -- 651
return ____exports -- 651