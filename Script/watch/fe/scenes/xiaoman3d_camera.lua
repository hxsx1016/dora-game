-- [ts]: xiaoman3d_camera.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 12
local Camera3D = ____Dora.Camera3D -- 12
local Vec3 = ____Dora.Vec3 -- 12
local View = ____Dora.View -- 12
local ____play = require("Script.watch.play") -- 13
local GATE_COUNT_END = ____play.GATE_COUNT_END -- 13
local function clamp(v, lo, hi) -- 47
	if v < lo then -- 47
		return lo -- 48
	end -- 48
	if v > hi then -- 48
		return hi -- 49
	end -- 49
	return v -- 50
end -- 47
local function clamp01(v) -- 53
	return clamp(v, 0, 1) -- 54
end -- 53
local function smoothstep(e0, e1, x) -- 57
	local t = clamp01((x - e0) / math.max(0.0001, e1 - e0)) -- 58
	return t * t * (3 - 2 * t) -- 59
end -- 57
local function lerp(a, b, t) -- 62
	return a + (b - a) * t -- 63
end -- 62
____exports.Xiaoman3DCamera = __TS__Class() -- 66
local Xiaoman3DCamera = ____exports.Xiaoman3DCamera -- 66
Xiaoman3DCamera.name = "Xiaoman3DCamera" -- 66
function Xiaoman3DCamera.prototype.____constructor(self, name) -- 109
	if name == nil then -- 109
		name = "xiaoman-cinematic" -- 109
	end -- 109
	self.eyeX = 0 -- 70
	self.eyeY = 1.6 -- 71
	self.eyeZ = 4.2 -- 72
	self.targetX = 0 -- 73
	self.targetY = 0.8 -- 74
	self.targetZ = 0 -- 75
	self.initialized = false -- 78
	self.lastRoom = "" -- 79
	self.lastViewW = 0 -- 80
	self.lastViewH = 0 -- 81
	self.lastStageX = -1 -- 82
	self.lastStageY = -1 -- 83
	self.lastFullW = 0 -- 84
	self.lastFullH = 0 -- 85
	self.time = 0 -- 86
	self.shakeTrauma = 0 -- 89
	self.fwdX = 0 -- 92
	self.fwdY = 0 -- 93
	self.fwdZ = -1 -- 94
	self.rightX = 1 -- 95
	self.rightY = 0 -- 96
	self.rightZ = 0 -- 97
	self.upX = 0 -- 98
	self.upY = 1 -- 99
	self.upZ = 0 -- 100
	self.focal = 1 -- 102
	self.stageX = 0 -- 103
	self.stageY = 0 -- 104
	self.fullW = 1280 -- 105
	self.fullH = 720 -- 106
	self.activeShotName = "follow" -- 107
	self.appliedEyeX = 0 -- 560
	self.appliedEyeY = 1.6 -- 561
	self.appliedEyeZ = 4.2 -- 562
	self.camera = Camera3D(name) -- 110
end -- 109
function Xiaoman3DCamera.prototype.reset(self) -- 113
	self.initialized = false -- 114
	self.lastRoom = "" -- 115
	self.shakeTrauma = 0 -- 116
end -- 113
function Xiaoman3DCamera.prototype.addShake(self, amount) -- 119
	self.shakeTrauma = math.min(1, self.shakeTrauma + amount) -- 120
end -- 119
function Xiaoman3DCamera.prototype.getEye(self) -- 123
	return {x = self.eyeX, y = self.eyeY, z = self.eyeZ} -- 124
end -- 123
function Xiaoman3DCamera.prototype.getTarget(self) -- 127
	return {x = self.targetX, y = self.targetY, z = self.targetZ} -- 128
end -- 127
function Xiaoman3DCamera.prototype.getShotName(self) -- 131
	return self.activeShotName -- 132
end -- 131
function Xiaoman3DCamera.prototype.update(self, p, cam, dt, w, h, vp, cue) -- 135
	local paused = p.paused or dt <= 0 -- 144
	local safeDt = paused and 0 or math.min(0.05, dt) -- 145
	if not paused then -- 145
		self.time = self.time + safeDt -- 147
		self.shakeTrauma = math.max(0, self.shakeTrauma - safeDt * 2.6) -- 148
	end -- 148
	self.fullW = vp.fullW > 0 and vp.fullW or View.size.width -- 151
	self.fullH = vp.fullH > 0 and vp.fullH or View.size.height -- 152
	self.stageX = vp.stageX -- 153
	self.stageY = vp.stageY -- 154
	self.focal = self.fullH / (2 * math.tan(View.fieldOfView * math.pi / 360)) -- 155
	local stageAspect = w / math.max(1, h) -- 157
	local aspectComp = stageAspect < 16 / 9 and clamp(stageAspect / (16 / 9), 0.82, 1) or 1 -- 158
	local gateDistComp = math.max(0.94, aspectComp) -- 163
	local viewScale = self.fullH / math.max(1, h) -- 164
	local roomKey = p.room.key -- 167
	local ox = p.ox / 100 -- 168
	local px = p.player.x / 100 -- 169
	local py = p.player.y / 100 -- 170
	local pz = -p.player.depth / 100 -- 171
	local baseDist = roomKey == "village" and 3.85 or (roomKey == "tower" and 4 or 4.22) -- 173
	local riseRatio = roomKey == "village" and 0.22 or (roomKey == "tower" and 0.22 or 0.27) -- 174
	local baseTargetY = roomKey == "village" and 0.66 or 0.82 -- 175
	if roomKey == "outside" then -- 175
		local lowerArchZone = (1 - smoothstep(0.3, 0.72, py)) * smoothstep(ox + 1.85, ox + 2.45, px) * (1 - smoothstep(ox + 3.95, ox + 4.55, px)) -- 178
		local onUpper = smoothstep(0.35, 0.8, py) -- 181
		riseRatio = lerp( -- 182
			lerp(0.25, 0.16, lowerArchZone), -- 182
			0.27, -- 182
			onUpper -- 182
		) -- 182
		baseTargetY = lerp( -- 183
			lerp(0.8, 0.66, lowerArchZone), -- 183
			0.82, -- 183
			onUpper -- 183
		) -- 183
	elseif roomKey == "forest" and p.player.crouch then -- 183
		local burrowZone = smoothstep(ox + 2.4, ox + 2.95, px) * (1 - smoothstep(ox + 3.85, ox + 4.4, px)) -- 186
		riseRatio = lerp(0.27, 0.17, burrowZone) -- 188
		baseTargetY = lerp(0.82, 0.66, burrowZone) -- 189
	end -- 189
	local baseDistScaled = baseDist / (math.max(0.5, cam.zoom) * aspectComp) -- 191
	local baseRise = baseDistScaled * riseRatio -- 192
	local desTx = cam.x / 100 -- 194
	local desTy = baseTargetY + (cam.y - 82) * 0.0045 -- 195
	local desTz = pz * 0.12 -- 197
	local desEx = desTx -- 198
	local desEy = desTy + baseRise -- 199
	local desEz = desTz + baseDistScaled -- 200
	local smoothRate = 6.5 -- 201
	local breathAmp = 0.008 -- 202
	self.activeShotName = "follow" -- 203
	if roomKey == "outside" then -- 203
		local mem = clamp01(cue.outside.clothMemoryT) -- 208
		if mem > 0.01 then -- 208
			local memW = math.sin(mem * math.pi) -- 210
			local clothX = p.cartAxle / 100 - 0.28 -- 211
			local clothY = (p.room.cart.baseY + 26) / 100 -- 212
			desTx = lerp(desTx, clothX, memW * 0.42) -- 213
			desTy = lerp(desTy, clothY + 0.16, memW * 0.38) -- 214
			desEx = lerp(desEx, clothX - 0.35, memW * 0.35) -- 215
			desEy = lerp(desEy, clothY + 0.56, memW * 0.35) -- 216
			desEz = lerp(desEz, 2.85, memW * 0.4) -- 217
			self.activeShotName = "outside-cloth" -- 218
		elseif cue.outside.latchOpenT > 0.01 and cue.outside.latchOpenT < 1 then -- 218
			local lw = math.sin(cue.outside.latchOpenT * math.pi) -- 220
			desTx = lerp(desTx, ox + 3.2, lw * 0.45) -- 221
			desTy = lerp(desTy, 0.56, lw * 0.35) -- 222
			desEy = lerp(desEy, 1.28, lw * 0.45) -- 223
			desEz = lerp(desEz, 3.65, lw * 0.25) -- 224
			self.activeShotName = "outside-latch" -- 225
		end -- 225
	elseif roomKey == "village" then -- 225
		local underTable = p.player.crouch and p.player.x >= p.ox + 286 and p.player.x <= p.ox + 432 -- 230
		breathAmp = 0 -- 231
		if underTable then -- 231
			local lookAhead = p.scavX > p.player.x and 0.42 or -0.22 -- 233
			desTx = px + lookAhead -- 234
			desTy = 0.42 -- 235
			desTz = lerp(pz, -0.06, 0.45) -- 236
			desEx = desTx -- 237
			desEy = 0.62 -- 238
			desEz = 3.15 -- 239
			smoothRate = 4.6 -- 240
			self.activeShotName = "village-undertable" -- 241
		elseif p.hasBottle and p.aimHold > 0 then -- 241
			desEx = desTx -- 243
			smoothRate = 6 -- 244
			self.activeShotName = "village-aim" -- 245
		end -- 245
	elseif roomKey == "forest" then -- 245
		local creekSpot = smoothstep(p.ox + 1140, p.ox + 1235, p.player.x) * (1 - smoothstep(p.ox + 1280, p.ox + 1350, p.player.x)) -- 249
		local bankReveal = smoothstep(p.ox + 1300, p.ox + 1465, p.player.x) -- 251
		if bankReveal > 0.02 then -- 251
			local revealDist = 4.65 / aspectComp -- 253
			desTx = lerp(desTx, ox + 14.3, bankReveal * 0.72) -- 254
			desTy = lerp(desTy, 1.48, bankReveal * 0.82) -- 255
			desTz = lerp(desTz, -0.95, bankReveal * 0.65) -- 256
			desEx = lerp(desEx, ox + 13.05, bankReveal * 0.7) -- 257
			desEy = lerp(desEy, 0.78, bankReveal * 0.75) -- 258
			desEz = lerp(desEz, revealDist, bankReveal * 0.72) -- 259
			smoothRate = 3.2 -- 260
			self.activeShotName = "forest-tower-reveal" -- 261
		elseif creekSpot > 0.02 then -- 261
			desTx = lerp(desTx, ox + 12.2, creekSpot * 0.45) -- 263
			desTy = lerp(desTy, 0.56, creekSpot * 0.45) -- 264
			desEy = lerp(desEy, 1.62, creekSpot * 0.35) -- 265
			desEz = lerp(desEz, 3.65, creekSpot * 0.38) -- 266
			smoothRate = 4 -- 267
			self.activeShotName = "forest-creek" -- 268
		end -- 268
	elseif roomKey == "tower" then -- 268
		local ____opt_2 = p.room.story -- 268
		local ____opt_0 = ____opt_2 and ____opt_2.tower -- 268
		local doorX = (____opt_0 and ____opt_0.doorX or p.ox + 445) / 100 -- 271
		local phase = p.phase -- 272
		local openF = clamp01(cue.tower.doorOpenFrac) -- 273
		local seq = cue.tower.seqElapsed -- 274
		if phase == "tower-wait" and not p.towerDoorOpen then -- 274
			local nearDoor = smoothstep(doorX - 0.9, doorX - 0.15, px) -- 278
			desTx = lerp((px + doorX) * 0.5, doorX + 0.08, nearDoor * 0.55) -- 279
			desTy = lerp(0.76, 0.64, nearDoor) -- 280
			desTz = lerp(0, -0.05, nearDoor) -- 281
			desEx = desTx -- 282
			desEy = lerp(1.42, 1.08, nearDoor) -- 283
			desEz = lerp(3.85, 3.1, nearDoor) -- 284
			smoothRate = 4.8 -- 285
			breathAmp = 0 -- 286
			self.activeShotName = "tower-porch" -- 287
		elseif phase == "tower-knock" then -- 287
			desTx = doorX - 0.02 -- 290
			desTy = 0.48 -- 291
			desTz = -0.02 -- 292
			desEx = doorX - 0.78 -- 293
			desEy = 0.84 -- 294
			desEz = 1.68 -- 295
			smoothRate = 5.4 -- 296
			breathAmp = 0.004 -- 297
			self.activeShotName = "tower-knock-ots" -- 298
		elseif phase == "tower-enter" then -- 298
			local across = smoothstep(doorX - 0.1, doorX + 1.15, px) -- 301
			local sweep = math.max(openF * 0.55, across) -- 302
			desTx = lerp(doorX + 0.35, ox + 5.72, sweep) -- 303
			desTy = lerp(0.58, 0.64, sweep) -- 304
			desTz = lerp(-0.08, -0.14, sweep) -- 305
			desEx = lerp(doorX - 0.72, ox + 5.42, sweep) -- 306
			desEy = lerp(1.04, 1.32, sweep) -- 307
			desEz = lerp(2.15, 3.1, sweep) -- 308
			smoothRate = 3.8 -- 309
			self.activeShotName = "tower-enter" -- 310
		elseif phase == "tower-desk" then -- 310
			local holdF = clamp01(p.deskHold / 36) -- 313
			desTx = lerp(ox + 5.95, ox + 6.02, holdF) -- 314
			desTy = lerp(0.54, 0.44, holdF) -- 315
			desTz = lerp(-0.06, -0.02, holdF) -- 316
			desEx = lerp(ox + 5.62, ox + 5.76, holdF) -- 317
			desEy = lerp(1.06, 0.96, holdF) -- 318
			desEz = lerp(2.45, 1.78, holdF) -- 319
			smoothRate = 4.2 -- 320
			self.activeShotName = "tower-desk" -- 321
		elseif phase == "tower-given" or phase == "tower-end" then -- 321
			local diveT = smoothstep(0.6, 2.25, seq) -- 327
			local bowlPan = smoothstep(4.25, 5.1, seq) -- 328
			local windowTilt = smoothstep(5.15, 7.25, seq) -- 329
			local ax = ox + 5.76 -- 332
			local ay = 0.96 -- 332
			local az = 1.78 -- 332
			local atx = ox + 6.02 -- 333
			local aty = 0.44 -- 333
			local atz = -0.02 -- 333
			local bx = ox + 6.02 + bowlPan * 0.14 -- 336
			local by = 0.88 -- 337
			local bz = 0.46 -- 338
			local btx = ox + 6.02 + bowlPan * 0.08 -- 339
			local bty = 0.34 -- 340
			local btz = -0.03 -- 341
			local cx = ox + 5.44 -- 344
			local cy = 0.78 -- 345
			local cz = 1.54 -- 346
			local ctx = ox + 6.3 -- 347
			local cty = 0.78 -- 348
			local ctz = -0.66 -- 349
			local midEx = lerp(ax, bx, diveT) -- 351
			local midEy = lerp(ay, by, diveT) -- 352
			local midEz = lerp(az, bz, diveT) -- 353
			local midTx = lerp(atx, btx, diveT) -- 354
			local midTy = lerp(aty, bty, diveT) -- 355
			local midTz = lerp(atz, btz, diveT) -- 356
			desEx = lerp(midEx, cx, windowTilt) -- 358
			desEy = lerp(midEy, cy, windowTilt) -- 359
			desEz = lerp(midEz, cz, windowTilt) -- 360
			desTx = lerp(midTx, ctx, windowTilt) -- 361
			desTy = lerp(midTy, cty, windowTilt) -- 362
			desTz = lerp(midTz, ctz, windowTilt) -- 363
			smoothRate = 3 -- 365
			breathAmp = 0.003 -- 366
			self.activeShotName = windowTilt > 0.25 and "tower-west-window" or (diveT > 0.25 and "tower-desk-write" or "tower-handover") -- 367
		end -- 367
	elseif roomKey == "gate" or roomKey == "city_night" then -- 367
		local ____opt_6 = p.room.story -- 367
		local ____opt_4 = ____opt_6 and ____opt_6.gate -- 367
		local doorX = (____opt_4 and ____opt_4.doorX or p.ox + 860) / 100 -- 373
		local m = clamp01(cue.gate.effectiveMorph) -- 374
		local tick = cue.gate.countTick -- 375
		if p.phase == "gate-walk" then -- 375
			desTx = math.max(doorX + 0.75, px + 0.55) -- 379
			desTy = 0.78 -- 380
			desTz = pz * 0.35 -- 381
			desEx = desTx - 0.25 -- 382
			desEy = 1.56 -- 383
			desEz = 4.05 / gateDistComp -- 384
			smoothRate = 3.4 -- 385
			self.activeShotName = "gate-walk" -- 386
		else -- 386
			local reveal = smoothstep(0, 1, m) -- 388
			local earPush = p.phase == "gate-count" and smoothstep(1020, 1140, tick) * (1 - smoothstep(1320, GATE_COUNT_END, tick)) or 0 -- 389
			local reunionLift = clamp01(cue.gate.reunionPixelReturn) -- 392
			local flatDist = 6.8 / gateDistComp -- 395
			local deepDist = 3.85 / gateDistComp -- 396
			desTx = lerp(doorX + 0.52, doorX + 1.08, reveal) - earPush * 0.42 - reunionLift * 0.35 -- 398
			desTy = lerp(0.76, 0.72, reveal) - earPush * 0.14 + reunionLift * 0.22 -- 399
			desTz = lerp(0, -0.22, reveal) + earPush * 0.14 -- 400
			desEx = lerp(doorX + 0.52, doorX + 0.22, reveal) - earPush * 0.22 -- 402
			desEy = lerp(0.92, 1.38, reveal) - earPush * 0.36 + reunionLift * 0.16 -- 403
			desEz = lerp(flatDist, deepDist, reveal) - earPush * 1.15 + reunionLift * 1.85 -- 404
			smoothRate = p.phase == "gate-count" and 3.2 or 4.5 -- 406
			breathAmp = (1 - reunionLift) * 0.008 -- 407
			self.activeShotName = earPush > 0.25 and "gate-ear-listen" or "gate-24s-morph" -- 408
		end -- 408
	end -- 408
	local dxPx = vp.stageX + w * 0.5 - self.fullW * 0.5 -- 416
	local dyPx = vp.stageY + h * 0.5 - self.fullH * 0.5 -- 417
	local uOff = dxPx / math.max(1, self.focal) -- 418
	local vOff = dyPx / math.max(1, self.focal) -- 419
	local tiltNorm = math.sqrt(1 + uOff * uOff + vOff * vOff) -- 420
	local rayScale = viewScale * tiltNorm -- 421
	local baseEyeY = desEy -- 422
	if math.abs(rayScale - 1) > 0.0001 then -- 422
		desEx = desTx + (desEx - desTx) * rayScale -- 424
		desEy = desTy + (desEy - desTy) * rayScale -- 425
		desEz = desTz + (desEz - desTz) * rayScale -- 426
		local minEyeY = math.min(baseEyeY, 0.24) -- 428
		if desEy < minEyeY then -- 428
			desEy = minEyeY -- 430
		end -- 430
	end -- 430
	if math.abs(uOff) > 0.00001 or math.abs(vOff) > 0.00001 then -- 430
		local vx = desTx - desEx -- 435
		local vy = desTy - desEy -- 436
		local vz = desTz - desEz -- 437
		local distLen = math.max( -- 438
			0.1, -- 438
			math.sqrt(vx * vx + vy * vy + vz * vz) -- 438
		) -- 438
		local f0x = vx / distLen -- 439
		local f0y = vy / distLen -- 440
		local f0z = vz / distLen -- 441
		local hLen = math.sqrt(f0x * f0x + f0z * f0z) -- 442
		local h0x = hLen < 0.0001 and 0 or f0x / hLen -- 443
		local h0z = hLen < 0.0001 and -1 or f0z / hLen -- 444
		local r0x = -h0z -- 445
		local r0z = h0x -- 446
		local vNorm = math.sqrt(1 + vOff * vOff) -- 448
		local sinP0 = clamp(f0y, -0.98, 0.98) -- 449
		local rhs = clamp(sinP0 * tiltNorm / vNorm, -0.98, 0.98) -- 450
		local phiP = math.asin(rhs) - math.atan(vOff) -- 451
		local cosP = math.cos(phiP) -- 452
		local sinP = math.sin(phiP) -- 453
		local aCoef = cosP - vOff * sinP -- 455
		local bCoef = uOff -- 456
		local abLen = math.max( -- 457
			0.0001, -- 457
			math.sqrt(aCoef * aCoef + bCoef * bCoef) -- 457
		) -- 457
		local hpx = (aCoef * h0x - bCoef * r0x) / abLen -- 458
		local hpz = (aCoef * h0z - bCoef * r0z) / abLen -- 459
		desTx = desEx + cosP * hpx * distLen -- 461
		desTy = desEy + sinP * distLen -- 462
		desTz = desEz + cosP * hpz * distLen -- 463
	end -- 463
	local viewChanged = w ~= self.lastViewW or h ~= self.lastViewH or vp.stageX ~= self.lastStageX or vp.stageY ~= self.lastStageY or self.fullW ~= self.lastFullW or self.fullH ~= self.lastFullH -- 467
	local roomChanged = not self.initialized or self.lastRoom ~= roomKey or viewChanged -- 473
	if roomChanged then -- 473
		self.eyeX = desEx -- 475
		self.eyeY = desEy -- 476
		self.eyeZ = desEz -- 477
		self.targetX = desTx -- 478
		self.targetY = desTy -- 479
		self.targetZ = desTz -- 480
		self.initialized = true -- 481
		self.lastRoom = roomKey -- 482
		self.lastViewW = w -- 483
		self.lastViewH = h -- 484
		self.lastStageX = vp.stageX -- 485
		self.lastStageY = vp.stageY -- 486
		self.lastFullW = self.fullW -- 487
		self.lastFullH = self.fullH -- 488
	elseif not paused then -- 488
		local alpha = 1 - math.exp(-smoothRate * safeDt) -- 490
		self.eyeX = lerp(self.eyeX, desEx, alpha) -- 491
		self.eyeY = lerp(self.eyeY, desEy, alpha) -- 492
		self.eyeZ = lerp(self.eyeZ, desEz, alpha) -- 493
		self.targetX = lerp(self.targetX, desTx, alpha) -- 494
		self.targetY = lerp(self.targetY, desTy, alpha) -- 495
		self.targetZ = lerp(self.targetZ, desTz, alpha) -- 496
	end -- 496
	local activeBreath = (paused or p.aimHold > 0) and 0 or breathAmp -- 500
	local shakeMag = self.shakeTrauma * self.shakeTrauma * 0.045 -- 501
	local sx = (shakeMag > 0.0001 and math.sin(self.time * 57) * shakeMag or 0) + math.sin(self.time * 0.95) * activeBreath -- 502
	local sy = (shakeMag > 0.0001 and math.cos(self.time * 63) * shakeMag * 0.8 or 0) + math.cos(self.time * 1.35) * activeBreath * 0.7 -- 504
	local finalEx = self.eyeX + sx -- 507
	local finalEy = self.eyeY + sy -- 508
	local finalEz = self.eyeZ -- 509
	local finalTx = self.targetX + sx -- 510
	local finalTy = self.targetY + sy * 0.65 -- 511
	local finalTz = self.targetZ -- 512
	local fx = finalTx - finalEx -- 515
	local fy = finalTy - finalEy -- 516
	local fz = finalTz - finalEz -- 517
	local fl = math.max( -- 518
		0.0001, -- 518
		math.sqrt(fx * fx + fy * fy + fz * fz) -- 518
	) -- 518
	fx = fx / fl -- 519
	fy = fy / fl -- 520
	fz = fz / fl -- 521
	local rx = -fz -- 524
	local ry = 0 -- 525
	local rz = fx -- 526
	local rl = math.sqrt(rx * rx + rz * rz) -- 527
	if rl < 0.0001 then -- 527
		rx = 1 -- 529
		ry = 0 -- 530
		rz = 0 -- 531
	else -- 531
		rx = rx / rl -- 533
		rz = rz / rl -- 534
	end -- 534
	local ux = ry * fz - rz * fy -- 538
	local uy = rz * fx - rx * fz -- 539
	local uz = rx * fy - ry * fx -- 540
	self.fwdX = fx -- 542
	self.fwdY = fy -- 543
	self.fwdZ = fz -- 544
	self.rightX = rx -- 545
	self.rightY = ry -- 546
	self.rightZ = rz -- 547
	self.upX = ux -- 548
	self.upY = uy -- 549
	self.upZ = uz -- 550
	self.appliedEyeX = finalEx -- 553
	self.appliedEyeY = finalEy -- 554
	self.appliedEyeZ = finalEz -- 555
	self.camera:lookAt( -- 557
		Vec3(finalEx, finalEy, finalEz), -- 557
		Vec3(finalTx, finalTy, finalTz) -- 557
	) -- 557
end -- 135
function Xiaoman3DCamera.prototype.worldToScreen(self, x, y, depth) -- 564
	if depth == nil then -- 564
		depth = 0 -- 564
	end -- 564
	local dx = x / 100 - self.appliedEyeX -- 565
	local dy = y / 100 - self.appliedEyeY -- 566
	local dz = -depth / 100 - self.appliedEyeZ -- 567
	local zCam = math.max(0.05, dx * self.fwdX + dy * self.fwdY + dz * self.fwdZ) -- 568
	local xCam = dx * self.rightX + dy * self.rightY + dz * self.rightZ -- 569
	local yCam = dx * self.upX + dy * self.upY + dz * self.upZ -- 570
	return {x = self.fullW / 2 + xCam * self.focal / zCam - self.stageX, y = self.fullH / 2 + yCam * self.focal / zCam - self.stageY} -- 571
end -- 564
function Xiaoman3DCamera.prototype.worldToScreenEx(self, x, y, depth) -- 577
	if depth == nil then -- 577
		depth = 0 -- 577
	end -- 577
	local dx = x / 100 - self.appliedEyeX -- 578
	local dy = y / 100 - self.appliedEyeY -- 579
	local dz = -depth / 100 - self.appliedEyeZ -- 580
	local rawZ = dx * self.fwdX + dy * self.fwdY + dz * self.fwdZ -- 581
	local inFront = rawZ > 0.05 -- 582
	local zCam = math.max(0.05, rawZ) -- 583
	local xCam = dx * self.rightX + dy * self.rightY + dz * self.rightZ -- 584
	local yCam = dx * self.upX + dy * self.upY + dz * self.upZ -- 585
	local sx = self.fullW / 2 + xCam * self.focal / zCam - self.stageX -- 586
	local sy = self.fullH / 2 + yCam * self.focal / zCam - self.stageY -- 587
	local dirX = inFront and sx - (self.lastViewW > 0 and self.lastViewW or self.fullW) * 0.5 or xCam -- 588
	local dirY = inFront and sy - (self.lastViewH > 0 and self.lastViewH or self.fullH) * 0.5 or yCam -- 589
	if math.abs(dirX) < 0.0001 and math.abs(dirY) < 0.0001 then -- 589
		dirX = 0 -- 591
		dirY = -1 -- 592
	end -- 592
	return { -- 594
		x = sx, -- 594
		y = sy, -- 594
		inFront = inFront, -- 594
		dirX = dirX, -- 594
		dirY = dirY -- 594
	} -- 594
end -- 577
function Xiaoman3DCamera.prototype.screenToWorld(self, x, y, depth) -- 597
	if depth == nil then -- 597
		depth = 0 -- 597
	end -- 597
	local u = (x + self.stageX - self.fullW / 2) / self.focal -- 598
	local v = (y + self.stageY - self.fullH / 2) / self.focal -- 599
	local dirX = self.fwdX + u * self.rightX + v * self.upX -- 600
	local dirY = self.fwdY + u * self.rightY + v * self.upY -- 601
	local dirZ = self.fwdZ + u * self.rightZ + v * self.upZ -- 602
	local z = -depth / 100 -- 603
	local denom = math.abs(dirZ) < 0.000001 and -0.000001 or dirZ -- 604
	local t = (z - self.appliedEyeZ) / denom -- 605
	return {x = (self.appliedEyeX + dirX * t) * 100, y = (self.appliedEyeY + dirY * t) * 100} -- 606
end -- 597
return ____exports -- 597