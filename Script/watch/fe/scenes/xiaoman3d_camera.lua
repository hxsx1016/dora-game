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
local function clamp(v, lo, hi) -- 43
	if v < lo then -- 43
		return lo -- 44
	end -- 44
	if v > hi then -- 44
		return hi -- 45
	end -- 45
	return v -- 46
end -- 43
local function clamp01(v) -- 49
	return clamp(v, 0, 1) -- 50
end -- 49
local function smoothstep(e0, e1, x) -- 53
	local t = clamp01((x - e0) / math.max(0.0001, e1 - e0)) -- 54
	return t * t * (3 - 2 * t) -- 55
end -- 53
local function lerp(a, b, t) -- 58
	return a + (b - a) * t -- 59
end -- 58
____exports.Xiaoman3DCamera = __TS__Class() -- 62
local Xiaoman3DCamera = ____exports.Xiaoman3DCamera -- 62
Xiaoman3DCamera.name = "Xiaoman3DCamera" -- 62
function Xiaoman3DCamera.prototype.____constructor(self, name) -- 105
	if name == nil then -- 105
		name = "xiaoman-cinematic" -- 105
	end -- 105
	self.eyeX = 0 -- 66
	self.eyeY = 1.6 -- 67
	self.eyeZ = 4.2 -- 68
	self.targetX = 0 -- 69
	self.targetY = 0.8 -- 70
	self.targetZ = 0 -- 71
	self.initialized = false -- 74
	self.lastRoom = "" -- 75
	self.lastViewW = 0 -- 76
	self.lastViewH = 0 -- 77
	self.lastStageX = -1 -- 78
	self.lastStageY = -1 -- 79
	self.lastFullW = 0 -- 80
	self.lastFullH = 0 -- 81
	self.time = 0 -- 82
	self.shakeTrauma = 0 -- 85
	self.fwdX = 0 -- 88
	self.fwdY = 0 -- 89
	self.fwdZ = -1 -- 90
	self.rightX = 1 -- 91
	self.rightY = 0 -- 92
	self.rightZ = 0 -- 93
	self.upX = 0 -- 94
	self.upY = 1 -- 95
	self.upZ = 0 -- 96
	self.focal = 1 -- 98
	self.stageX = 0 -- 99
	self.stageY = 0 -- 100
	self.fullW = 1280 -- 101
	self.fullH = 720 -- 102
	self.activeShotName = "follow" -- 103
	self.appliedEyeX = 0 -- 537
	self.appliedEyeY = 1.6 -- 538
	self.appliedEyeZ = 4.2 -- 539
	self.camera = Camera3D(name) -- 106
end -- 105
function Xiaoman3DCamera.prototype.reset(self) -- 109
	self.initialized = false -- 110
	self.lastRoom = "" -- 111
	self.shakeTrauma = 0 -- 112
end -- 109
function Xiaoman3DCamera.prototype.addShake(self, amount) -- 115
	self.shakeTrauma = math.min(1, self.shakeTrauma + amount) -- 116
end -- 115
function Xiaoman3DCamera.prototype.getEye(self) -- 119
	return {x = self.eyeX, y = self.eyeY, z = self.eyeZ} -- 120
end -- 119
function Xiaoman3DCamera.prototype.getTarget(self) -- 123
	return {x = self.targetX, y = self.targetY, z = self.targetZ} -- 124
end -- 123
function Xiaoman3DCamera.prototype.getShotName(self) -- 127
	return self.activeShotName -- 128
end -- 127
function Xiaoman3DCamera.prototype.update(self, p, cam, dt, w, h, vp, cue) -- 131
	local paused = p.paused or dt <= 0 -- 140
	local safeDt = paused and 0 or math.min(0.05, dt) -- 141
	if not paused then -- 141
		self.time = self.time + safeDt -- 143
		self.shakeTrauma = math.max(0, self.shakeTrauma - safeDt * 2.6) -- 144
	end -- 144
	self.fullW = vp.fullW > 0 and vp.fullW or View.size.width -- 147
	self.fullH = vp.fullH > 0 and vp.fullH or View.size.height -- 148
	self.stageX = vp.stageX -- 149
	self.stageY = vp.stageY -- 150
	self.focal = self.fullH / (2 * math.tan(View.fieldOfView * math.pi / 360)) -- 151
	local stageAspect = w / math.max(1, h) -- 153
	local aspectComp = stageAspect < 16 / 9 and clamp(stageAspect / (16 / 9), 0.82, 1) or 1 -- 154
	local viewScale = self.fullH / math.max(1, h) -- 157
	local roomKey = p.room.key -- 160
	local ox = p.ox / 100 -- 161
	local px = p.player.x / 100 -- 162
	local py = p.player.y / 100 -- 163
	local pz = -p.player.depth / 100 -- 164
	local baseDist = roomKey == "village" and 3.85 or (roomKey == "tower" and 4 or 4.22) -- 166
	local riseRatio = roomKey == "village" and 0.16 or 0.21 -- 167
	local baseTargetY = roomKey == "village" and 0.66 or 0.82 -- 168
	local baseDistScaled = baseDist / (math.max(0.5, cam.zoom) * aspectComp) -- 169
	local baseRise = baseDistScaled * riseRatio -- 170
	local desTx = cam.x / 100 -- 172
	local desTy = baseTargetY + (cam.y - 82) * 0.0045 -- 173
	local desTz = pz * 0.12 -- 175
	local desEx = desTx -- 176
	local desEy = desTy + baseRise -- 177
	local desEz = desTz + baseDistScaled -- 178
	local smoothRate = 6.5 -- 179
	local breathAmp = 0.008 -- 180
	self.activeShotName = "follow" -- 181
	if roomKey == "outside" then -- 181
		local mem = clamp01(cue.outside.clothMemoryT) -- 186
		if mem > 0.01 then -- 186
			local memW = math.sin(mem * math.pi) -- 188
			local clothX = p.cartAxle / 100 - 0.28 -- 189
			local clothY = (p.room.cart.baseY + 26) / 100 -- 190
			desTx = lerp(desTx, clothX, memW * 0.42) -- 191
			desTy = lerp(desTy, clothY + 0.16, memW * 0.38) -- 192
			desEx = lerp(desEx, clothX - 0.35, memW * 0.35) -- 193
			desEy = lerp(desEy, clothY + 0.56, memW * 0.35) -- 194
			desEz = lerp(desEz, 2.85, memW * 0.4) -- 195
			self.activeShotName = "outside-cloth" -- 196
		elseif cue.outside.latchOpenT > 0.01 and cue.outside.latchOpenT < 1 then -- 196
			local lw = math.sin(cue.outside.latchOpenT * math.pi) -- 198
			desTx = lerp(desTx, ox + 3.2, lw * 0.45) -- 199
			desTy = lerp(desTy, 0.58, lw * 0.35) -- 200
			desEz = lerp(desEz, 3.65, lw * 0.25) -- 201
			self.activeShotName = "outside-latch" -- 202
		end -- 202
	elseif roomKey == "village" then -- 202
		local underTable = p.player.crouch and p.player.x >= p.ox + 286 and p.player.x <= p.ox + 432 -- 207
		breathAmp = 0 -- 208
		if underTable then -- 208
			local lookAhead = p.scavX > p.player.x and 0.42 or -0.22 -- 210
			desTx = px + lookAhead -- 211
			desTy = 0.42 -- 212
			desTz = lerp(pz, -0.06, 0.45) -- 213
			desEx = desTx -- 214
			desEy = 0.62 -- 215
			desEz = 3.15 -- 216
			smoothRate = 4.6 -- 217
			self.activeShotName = "village-undertable" -- 218
		elseif p.hasBottle and p.aimHold > 0 then -- 218
			desEx = desTx -- 220
			smoothRate = 6 -- 221
			self.activeShotName = "village-aim" -- 222
		end -- 222
	elseif roomKey == "forest" then -- 222
		local creekSpot = smoothstep(p.ox + 1140, p.ox + 1235, p.player.x) * (1 - smoothstep(p.ox + 1280, p.ox + 1350, p.player.x)) -- 226
		local bankReveal = smoothstep(p.ox + 1300, p.ox + 1465, p.player.x) -- 228
		if bankReveal > 0.02 then -- 228
			local revealDist = 4.65 / aspectComp -- 230
			desTx = lerp(desTx, ox + 14.3, bankReveal * 0.72) -- 231
			desTy = lerp(desTy, 1.48, bankReveal * 0.82) -- 232
			desTz = lerp(desTz, -0.95, bankReveal * 0.65) -- 233
			desEx = lerp(desEx, ox + 13.05, bankReveal * 0.7) -- 234
			desEy = lerp(desEy, 0.74, bankReveal * 0.75) -- 235
			desEz = lerp(desEz, revealDist, bankReveal * 0.72) -- 236
			smoothRate = 3.2 -- 237
			self.activeShotName = "forest-tower-reveal" -- 238
		elseif creekSpot > 0.02 then -- 238
			desTx = lerp(desTx, ox + 12.2, creekSpot * 0.45) -- 240
			desTy = lerp(desTy, 0.56, creekSpot * 0.45) -- 241
			desEy = lerp(desEy, 1.48, creekSpot * 0.35) -- 242
			desEz = lerp(desEz, 3.65, creekSpot * 0.38) -- 243
			smoothRate = 4 -- 244
			self.activeShotName = "forest-creek" -- 245
		end -- 245
	elseif roomKey == "tower" then -- 245
		local ____opt_2 = p.room.story -- 245
		local ____opt_0 = ____opt_2 and ____opt_2.tower -- 245
		local doorX = (____opt_0 and ____opt_0.doorX or p.ox + 445) / 100 -- 248
		local phase = p.phase -- 249
		local openF = clamp01(cue.tower.doorOpenFrac) -- 250
		local seq = cue.tower.seqElapsed -- 251
		if phase == "tower-wait" and not p.towerDoorOpen then -- 251
			local nearDoor = smoothstep(doorX - 0.9, doorX - 0.15, px) -- 255
			desTx = lerp((px + doorX) * 0.5, doorX + 0.08, nearDoor * 0.55) -- 256
			desTy = lerp(0.76, 0.64, nearDoor) -- 257
			desTz = lerp(0, -0.05, nearDoor) -- 258
			desEx = desTx -- 259
			desEy = lerp(1.42, 1.08, nearDoor) -- 260
			desEz = lerp(3.85, 3.1, nearDoor) -- 261
			smoothRate = 4.8 -- 262
			breathAmp = 0 -- 263
			self.activeShotName = "tower-porch" -- 264
		elseif phase == "tower-knock" then -- 264
			desTx = doorX - 0.02 -- 267
			desTy = 0.48 -- 268
			desTz = -0.02 -- 269
			desEx = doorX - 0.78 -- 270
			desEy = 0.84 -- 271
			desEz = 1.68 -- 272
			smoothRate = 5.4 -- 273
			breathAmp = 0.004 -- 274
			self.activeShotName = "tower-knock-ots" -- 275
		elseif phase == "tower-enter" then -- 275
			local across = smoothstep(doorX - 0.1, doorX + 1.15, px) -- 278
			local sweep = math.max(openF * 0.55, across) -- 279
			desTx = lerp(doorX + 0.35, ox + 5.72, sweep) -- 280
			desTy = lerp(0.58, 0.64, sweep) -- 281
			desTz = lerp(-0.08, -0.14, sweep) -- 282
			desEx = lerp(doorX - 0.72, ox + 5.42, sweep) -- 283
			desEy = lerp(0.96, 1.18, sweep) -- 284
			desEz = lerp(2.15, 3.1, sweep) -- 285
			smoothRate = 3.8 -- 286
			self.activeShotName = "tower-enter" -- 287
		elseif phase == "tower-desk" then -- 287
			local holdF = clamp01(p.deskHold / 36) -- 290
			desTx = lerp(ox + 5.95, ox + 6.02, holdF) -- 291
			desTy = lerp(0.54, 0.44, holdF) -- 292
			desTz = lerp(-0.06, -0.02, holdF) -- 293
			desEx = lerp(ox + 5.62, ox + 5.76, holdF) -- 294
			desEy = lerp(1.06, 0.96, holdF) -- 295
			desEz = lerp(2.45, 1.78, holdF) -- 296
			smoothRate = 4.2 -- 297
			self.activeShotName = "tower-desk" -- 298
		elseif phase == "tower-given" or phase == "tower-end" then -- 298
			local diveT = smoothstep(0.6, 2.25, seq) -- 304
			local bowlPan = smoothstep(4.25, 5.1, seq) -- 305
			local windowTilt = smoothstep(5.15, 7.25, seq) -- 306
			local ax = ox + 5.76 -- 309
			local ay = 0.96 -- 309
			local az = 1.78 -- 309
			local atx = ox + 6.02 -- 310
			local aty = 0.44 -- 310
			local atz = -0.02 -- 310
			local bx = ox + 6.02 + bowlPan * 0.14 -- 313
			local by = 0.88 -- 314
			local bz = 0.46 -- 315
			local btx = ox + 6.02 + bowlPan * 0.08 -- 316
			local bty = 0.34 -- 317
			local btz = -0.03 -- 318
			local cx = ox + 5.44 -- 321
			local cy = 0.78 -- 322
			local cz = 1.54 -- 323
			local ctx = ox + 6.3 -- 324
			local cty = 0.78 -- 325
			local ctz = -0.66 -- 326
			local midEx = lerp(ax, bx, diveT) -- 328
			local midEy = lerp(ay, by, diveT) -- 329
			local midEz = lerp(az, bz, diveT) -- 330
			local midTx = lerp(atx, btx, diveT) -- 331
			local midTy = lerp(aty, bty, diveT) -- 332
			local midTz = lerp(atz, btz, diveT) -- 333
			desEx = lerp(midEx, cx, windowTilt) -- 335
			desEy = lerp(midEy, cy, windowTilt) -- 336
			desEz = lerp(midEz, cz, windowTilt) -- 337
			desTx = lerp(midTx, ctx, windowTilt) -- 338
			desTy = lerp(midTy, cty, windowTilt) -- 339
			desTz = lerp(midTz, ctz, windowTilt) -- 340
			smoothRate = 3 -- 342
			breathAmp = 0.003 -- 343
			self.activeShotName = windowTilt > 0.25 and "tower-west-window" or (diveT > 0.25 and "tower-desk-write" or "tower-handover") -- 344
		end -- 344
	elseif roomKey == "gate" then -- 344
		local ____opt_6 = p.room.story -- 344
		local ____opt_4 = ____opt_6 and ____opt_6.gate -- 344
		local doorX = (____opt_4 and ____opt_4.doorX or p.ox + 860) / 100 -- 350
		local m = clamp01(cue.gate.effectiveMorph) -- 351
		local tick = cue.gate.countTick -- 352
		if p.phase == "gate-walk" then -- 352
			desTx = math.max(doorX + 0.75, px + 0.55) -- 356
			desTy = 0.78 -- 357
			desTz = pz * 0.35 -- 358
			desEx = desTx - 0.25 -- 359
			desEy = 1.56 -- 360
			desEz = 4.05 / aspectComp -- 361
			smoothRate = 3.4 -- 362
			self.activeShotName = "gate-walk" -- 363
		else -- 363
			local reveal = smoothstep(0, 1, m) -- 365
			local earPush = p.phase == "gate-count" and smoothstep(1020, 1140, tick) * (1 - smoothstep(1320, GATE_COUNT_END, tick)) or 0 -- 366
			local reunionLift = clamp01(cue.gate.reunionPixelReturn) -- 369
			local flatDist = 6.8 / aspectComp -- 372
			local deepDist = 3.85 / aspectComp -- 373
			desTx = lerp(doorX + 0.52, doorX + 1.08, reveal) - earPush * 0.42 - reunionLift * 0.35 -- 375
			desTy = lerp(0.76, 0.72, reveal) - earPush * 0.14 + reunionLift * 0.22 -- 376
			desTz = lerp(0, -0.22, reveal) + earPush * 0.14 -- 377
			desEx = lerp(doorX + 0.52, doorX + 0.22, reveal) - earPush * 0.22 -- 379
			desEy = lerp(0.92, 1.38, reveal) - earPush * 0.36 + reunionLift * 0.16 -- 380
			desEz = lerp(flatDist, deepDist, reveal) - earPush * 1.15 + reunionLift * 1.85 -- 381
			smoothRate = p.phase == "gate-count" and 3.2 or 4.5 -- 383
			breathAmp = (1 - reunionLift) * 0.008 -- 384
			self.activeShotName = earPush > 0.25 and "gate-ear-listen" or "gate-24s-morph" -- 385
		end -- 385
	end -- 385
	local dxPx = vp.stageX + w * 0.5 - self.fullW * 0.5 -- 393
	local dyPx = vp.stageY + h * 0.5 - self.fullH * 0.5 -- 394
	local uOff = dxPx / math.max(1, self.focal) -- 395
	local vOff = dyPx / math.max(1, self.focal) -- 396
	local tiltNorm = math.sqrt(1 + uOff * uOff + vOff * vOff) -- 397
	local rayScale = viewScale * tiltNorm -- 398
	local baseEyeY = desEy -- 399
	if math.abs(rayScale - 1) > 0.0001 then -- 399
		desEx = desTx + (desEx - desTx) * rayScale -- 401
		desEy = desTy + (desEy - desTy) * rayScale -- 402
		desEz = desTz + (desEz - desTz) * rayScale -- 403
		local minEyeY = math.min(baseEyeY, 0.24) -- 405
		if desEy < minEyeY then -- 405
			desEy = minEyeY -- 407
		end -- 407
	end -- 407
	if math.abs(uOff) > 0.00001 or math.abs(vOff) > 0.00001 then -- 407
		local vx = desTx - desEx -- 412
		local vy = desTy - desEy -- 413
		local vz = desTz - desEz -- 414
		local distLen = math.max( -- 415
			0.1, -- 415
			math.sqrt(vx * vx + vy * vy + vz * vz) -- 415
		) -- 415
		local f0x = vx / distLen -- 416
		local f0y = vy / distLen -- 417
		local f0z = vz / distLen -- 418
		local hLen = math.sqrt(f0x * f0x + f0z * f0z) -- 419
		local h0x = hLen < 0.0001 and 0 or f0x / hLen -- 420
		local h0z = hLen < 0.0001 and -1 or f0z / hLen -- 421
		local r0x = -h0z -- 422
		local r0z = h0x -- 423
		local vNorm = math.sqrt(1 + vOff * vOff) -- 425
		local sinP0 = clamp(f0y, -0.98, 0.98) -- 426
		local rhs = clamp(sinP0 * tiltNorm / vNorm, -0.98, 0.98) -- 427
		local phiP = math.asin(rhs) - math.atan(vOff) -- 428
		local cosP = math.cos(phiP) -- 429
		local sinP = math.sin(phiP) -- 430
		local aCoef = cosP - vOff * sinP -- 432
		local bCoef = uOff -- 433
		local abLen = math.max( -- 434
			0.0001, -- 434
			math.sqrt(aCoef * aCoef + bCoef * bCoef) -- 434
		) -- 434
		local hpx = (aCoef * h0x - bCoef * r0x) / abLen -- 435
		local hpz = (aCoef * h0z - bCoef * r0z) / abLen -- 436
		desTx = desEx + cosP * hpx * distLen -- 438
		desTy = desEy + sinP * distLen -- 439
		desTz = desEz + cosP * hpz * distLen -- 440
	end -- 440
	local viewChanged = w ~= self.lastViewW or h ~= self.lastViewH or vp.stageX ~= self.lastStageX or vp.stageY ~= self.lastStageY or self.fullW ~= self.lastFullW or self.fullH ~= self.lastFullH -- 444
	local roomChanged = not self.initialized or self.lastRoom ~= roomKey or viewChanged -- 450
	if roomChanged then -- 450
		self.eyeX = desEx -- 452
		self.eyeY = desEy -- 453
		self.eyeZ = desEz -- 454
		self.targetX = desTx -- 455
		self.targetY = desTy -- 456
		self.targetZ = desTz -- 457
		self.initialized = true -- 458
		self.lastRoom = roomKey -- 459
		self.lastViewW = w -- 460
		self.lastViewH = h -- 461
		self.lastStageX = vp.stageX -- 462
		self.lastStageY = vp.stageY -- 463
		self.lastFullW = self.fullW -- 464
		self.lastFullH = self.fullH -- 465
	elseif not paused then -- 465
		local alpha = 1 - math.exp(-smoothRate * safeDt) -- 467
		self.eyeX = lerp(self.eyeX, desEx, alpha) -- 468
		self.eyeY = lerp(self.eyeY, desEy, alpha) -- 469
		self.eyeZ = lerp(self.eyeZ, desEz, alpha) -- 470
		self.targetX = lerp(self.targetX, desTx, alpha) -- 471
		self.targetY = lerp(self.targetY, desTy, alpha) -- 472
		self.targetZ = lerp(self.targetZ, desTz, alpha) -- 473
	end -- 473
	local activeBreath = (paused or p.aimHold > 0) and 0 or breathAmp -- 477
	local shakeMag = self.shakeTrauma * self.shakeTrauma * 0.045 -- 478
	local sx = (shakeMag > 0.0001 and math.sin(self.time * 57) * shakeMag or 0) + math.sin(self.time * 0.95) * activeBreath -- 479
	local sy = (shakeMag > 0.0001 and math.cos(self.time * 63) * shakeMag * 0.8 or 0) + math.cos(self.time * 1.35) * activeBreath * 0.7 -- 481
	local finalEx = self.eyeX + sx -- 484
	local finalEy = self.eyeY + sy -- 485
	local finalEz = self.eyeZ -- 486
	local finalTx = self.targetX + sx -- 487
	local finalTy = self.targetY + sy * 0.65 -- 488
	local finalTz = self.targetZ -- 489
	local fx = finalTx - finalEx -- 492
	local fy = finalTy - finalEy -- 493
	local fz = finalTz - finalEz -- 494
	local fl = math.max( -- 495
		0.0001, -- 495
		math.sqrt(fx * fx + fy * fy + fz * fz) -- 495
	) -- 495
	fx = fx / fl -- 496
	fy = fy / fl -- 497
	fz = fz / fl -- 498
	local rx = -fz -- 501
	local ry = 0 -- 502
	local rz = fx -- 503
	local rl = math.sqrt(rx * rx + rz * rz) -- 504
	if rl < 0.0001 then -- 504
		rx = 1 -- 506
		ry = 0 -- 507
		rz = 0 -- 508
	else -- 508
		rx = rx / rl -- 510
		rz = rz / rl -- 511
	end -- 511
	local ux = ry * fz - rz * fy -- 515
	local uy = rz * fx - rx * fz -- 516
	local uz = rx * fy - ry * fx -- 517
	self.fwdX = fx -- 519
	self.fwdY = fy -- 520
	self.fwdZ = fz -- 521
	self.rightX = rx -- 522
	self.rightY = ry -- 523
	self.rightZ = rz -- 524
	self.upX = ux -- 525
	self.upY = uy -- 526
	self.upZ = uz -- 527
	self.appliedEyeX = finalEx -- 530
	self.appliedEyeY = finalEy -- 531
	self.appliedEyeZ = finalEz -- 532
	self.camera:lookAt( -- 534
		Vec3(finalEx, finalEy, finalEz), -- 534
		Vec3(finalTx, finalTy, finalTz) -- 534
	) -- 534
end -- 131
function Xiaoman3DCamera.prototype.worldToScreen(self, x, y, depth) -- 541
	if depth == nil then -- 541
		depth = 0 -- 541
	end -- 541
	local dx = x / 100 - self.appliedEyeX -- 542
	local dy = y / 100 - self.appliedEyeY -- 543
	local dz = -depth / 100 - self.appliedEyeZ -- 544
	local zCam = math.max(0.05, dx * self.fwdX + dy * self.fwdY + dz * self.fwdZ) -- 545
	local xCam = dx * self.rightX + dy * self.rightY + dz * self.rightZ -- 546
	local yCam = dx * self.upX + dy * self.upY + dz * self.upZ -- 547
	return {x = self.fullW / 2 + xCam * self.focal / zCam - self.stageX, y = self.fullH / 2 + yCam * self.focal / zCam - self.stageY} -- 548
end -- 541
function Xiaoman3DCamera.prototype.screenToWorld(self, x, y, depth) -- 554
	if depth == nil then -- 554
		depth = 0 -- 554
	end -- 554
	local u = (x + self.stageX - self.fullW / 2) / self.focal -- 555
	local v = (y + self.stageY - self.fullH / 2) / self.focal -- 556
	local dirX = self.fwdX + u * self.rightX + v * self.upX -- 557
	local dirY = self.fwdY + u * self.rightY + v * self.upY -- 558
	local dirZ = self.fwdZ + u * self.rightZ + v * self.upZ -- 559
	local z = -depth / 100 -- 560
	local denom = math.abs(dirZ) < 0.000001 and -0.000001 or dirZ -- 561
	local t = (z - self.appliedEyeZ) / denom -- 562
	return {x = (self.appliedEyeX + dirX * t) * 100, y = (self.appliedEyeY + dirY * t) * 100} -- 563
end -- 554
return ____exports -- 554