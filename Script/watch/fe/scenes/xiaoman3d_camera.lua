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
	self.appliedEyeX = 0 -- 553
	self.appliedEyeY = 1.6 -- 554
	self.appliedEyeZ = 4.2 -- 555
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
	local riseRatio = roomKey == "village" and 0.22 or (roomKey == "tower" and 0.22 or 0.27) -- 167
	local baseTargetY = roomKey == "village" and 0.66 or 0.82 -- 168
	if roomKey == "outside" then -- 168
		local lowerArchZone = (1 - smoothstep(0.3, 0.72, py)) * smoothstep(ox + 1.85, ox + 2.45, px) * (1 - smoothstep(ox + 3.95, ox + 4.55, px)) -- 171
		local onUpper = smoothstep(0.35, 0.8, py) -- 174
		riseRatio = lerp( -- 175
			lerp(0.25, 0.16, lowerArchZone), -- 175
			0.27, -- 175
			onUpper -- 175
		) -- 175
		baseTargetY = lerp( -- 176
			lerp(0.8, 0.66, lowerArchZone), -- 176
			0.82, -- 176
			onUpper -- 176
		) -- 176
	elseif roomKey == "forest" and p.player.crouch then -- 176
		local burrowZone = smoothstep(ox + 2.4, ox + 2.95, px) * (1 - smoothstep(ox + 3.85, ox + 4.4, px)) -- 179
		riseRatio = lerp(0.27, 0.17, burrowZone) -- 181
		baseTargetY = lerp(0.82, 0.66, burrowZone) -- 182
	end -- 182
	local baseDistScaled = baseDist / (math.max(0.5, cam.zoom) * aspectComp) -- 184
	local baseRise = baseDistScaled * riseRatio -- 185
	local desTx = cam.x / 100 -- 187
	local desTy = baseTargetY + (cam.y - 82) * 0.0045 -- 188
	local desTz = pz * 0.12 -- 190
	local desEx = desTx -- 191
	local desEy = desTy + baseRise -- 192
	local desEz = desTz + baseDistScaled -- 193
	local smoothRate = 6.5 -- 194
	local breathAmp = 0.008 -- 195
	self.activeShotName = "follow" -- 196
	if roomKey == "outside" then -- 196
		local mem = clamp01(cue.outside.clothMemoryT) -- 201
		if mem > 0.01 then -- 201
			local memW = math.sin(mem * math.pi) -- 203
			local clothX = p.cartAxle / 100 - 0.28 -- 204
			local clothY = (p.room.cart.baseY + 26) / 100 -- 205
			desTx = lerp(desTx, clothX, memW * 0.42) -- 206
			desTy = lerp(desTy, clothY + 0.16, memW * 0.38) -- 207
			desEx = lerp(desEx, clothX - 0.35, memW * 0.35) -- 208
			desEy = lerp(desEy, clothY + 0.56, memW * 0.35) -- 209
			desEz = lerp(desEz, 2.85, memW * 0.4) -- 210
			self.activeShotName = "outside-cloth" -- 211
		elseif cue.outside.latchOpenT > 0.01 and cue.outside.latchOpenT < 1 then -- 211
			local lw = math.sin(cue.outside.latchOpenT * math.pi) -- 213
			desTx = lerp(desTx, ox + 3.2, lw * 0.45) -- 214
			desTy = lerp(desTy, 0.56, lw * 0.35) -- 215
			desEy = lerp(desEy, 1.28, lw * 0.45) -- 216
			desEz = lerp(desEz, 3.65, lw * 0.25) -- 217
			self.activeShotName = "outside-latch" -- 218
		end -- 218
	elseif roomKey == "village" then -- 218
		local underTable = p.player.crouch and p.player.x >= p.ox + 286 and p.player.x <= p.ox + 432 -- 223
		breathAmp = 0 -- 224
		if underTable then -- 224
			local lookAhead = p.scavX > p.player.x and 0.42 or -0.22 -- 226
			desTx = px + lookAhead -- 227
			desTy = 0.42 -- 228
			desTz = lerp(pz, -0.06, 0.45) -- 229
			desEx = desTx -- 230
			desEy = 0.62 -- 231
			desEz = 3.15 -- 232
			smoothRate = 4.6 -- 233
			self.activeShotName = "village-undertable" -- 234
		elseif p.hasBottle and p.aimHold > 0 then -- 234
			desEx = desTx -- 236
			smoothRate = 6 -- 237
			self.activeShotName = "village-aim" -- 238
		end -- 238
	elseif roomKey == "forest" then -- 238
		local creekSpot = smoothstep(p.ox + 1140, p.ox + 1235, p.player.x) * (1 - smoothstep(p.ox + 1280, p.ox + 1350, p.player.x)) -- 242
		local bankReveal = smoothstep(p.ox + 1300, p.ox + 1465, p.player.x) -- 244
		if bankReveal > 0.02 then -- 244
			local revealDist = 4.65 / aspectComp -- 246
			desTx = lerp(desTx, ox + 14.3, bankReveal * 0.72) -- 247
			desTy = lerp(desTy, 1.48, bankReveal * 0.82) -- 248
			desTz = lerp(desTz, -0.95, bankReveal * 0.65) -- 249
			desEx = lerp(desEx, ox + 13.05, bankReveal * 0.7) -- 250
			desEy = lerp(desEy, 0.78, bankReveal * 0.75) -- 251
			desEz = lerp(desEz, revealDist, bankReveal * 0.72) -- 252
			smoothRate = 3.2 -- 253
			self.activeShotName = "forest-tower-reveal" -- 254
		elseif creekSpot > 0.02 then -- 254
			desTx = lerp(desTx, ox + 12.2, creekSpot * 0.45) -- 256
			desTy = lerp(desTy, 0.56, creekSpot * 0.45) -- 257
			desEy = lerp(desEy, 1.62, creekSpot * 0.35) -- 258
			desEz = lerp(desEz, 3.65, creekSpot * 0.38) -- 259
			smoothRate = 4 -- 260
			self.activeShotName = "forest-creek" -- 261
		end -- 261
	elseif roomKey == "tower" then -- 261
		local ____opt_2 = p.room.story -- 261
		local ____opt_0 = ____opt_2 and ____opt_2.tower -- 261
		local doorX = (____opt_0 and ____opt_0.doorX or p.ox + 445) / 100 -- 264
		local phase = p.phase -- 265
		local openF = clamp01(cue.tower.doorOpenFrac) -- 266
		local seq = cue.tower.seqElapsed -- 267
		if phase == "tower-wait" and not p.towerDoorOpen then -- 267
			local nearDoor = smoothstep(doorX - 0.9, doorX - 0.15, px) -- 271
			desTx = lerp((px + doorX) * 0.5, doorX + 0.08, nearDoor * 0.55) -- 272
			desTy = lerp(0.76, 0.64, nearDoor) -- 273
			desTz = lerp(0, -0.05, nearDoor) -- 274
			desEx = desTx -- 275
			desEy = lerp(1.42, 1.08, nearDoor) -- 276
			desEz = lerp(3.85, 3.1, nearDoor) -- 277
			smoothRate = 4.8 -- 278
			breathAmp = 0 -- 279
			self.activeShotName = "tower-porch" -- 280
		elseif phase == "tower-knock" then -- 280
			desTx = doorX - 0.02 -- 283
			desTy = 0.48 -- 284
			desTz = -0.02 -- 285
			desEx = doorX - 0.78 -- 286
			desEy = 0.84 -- 287
			desEz = 1.68 -- 288
			smoothRate = 5.4 -- 289
			breathAmp = 0.004 -- 290
			self.activeShotName = "tower-knock-ots" -- 291
		elseif phase == "tower-enter" then -- 291
			local across = smoothstep(doorX - 0.1, doorX + 1.15, px) -- 294
			local sweep = math.max(openF * 0.55, across) -- 295
			desTx = lerp(doorX + 0.35, ox + 5.72, sweep) -- 296
			desTy = lerp(0.58, 0.64, sweep) -- 297
			desTz = lerp(-0.08, -0.14, sweep) -- 298
			desEx = lerp(doorX - 0.72, ox + 5.42, sweep) -- 299
			desEy = lerp(1.04, 1.32, sweep) -- 300
			desEz = lerp(2.15, 3.1, sweep) -- 301
			smoothRate = 3.8 -- 302
			self.activeShotName = "tower-enter" -- 303
		elseif phase == "tower-desk" then -- 303
			local holdF = clamp01(p.deskHold / 36) -- 306
			desTx = lerp(ox + 5.95, ox + 6.02, holdF) -- 307
			desTy = lerp(0.54, 0.44, holdF) -- 308
			desTz = lerp(-0.06, -0.02, holdF) -- 309
			desEx = lerp(ox + 5.62, ox + 5.76, holdF) -- 310
			desEy = lerp(1.06, 0.96, holdF) -- 311
			desEz = lerp(2.45, 1.78, holdF) -- 312
			smoothRate = 4.2 -- 313
			self.activeShotName = "tower-desk" -- 314
		elseif phase == "tower-given" or phase == "tower-end" then -- 314
			local diveT = smoothstep(0.6, 2.25, seq) -- 320
			local bowlPan = smoothstep(4.25, 5.1, seq) -- 321
			local windowTilt = smoothstep(5.15, 7.25, seq) -- 322
			local ax = ox + 5.76 -- 325
			local ay = 0.96 -- 325
			local az = 1.78 -- 325
			local atx = ox + 6.02 -- 326
			local aty = 0.44 -- 326
			local atz = -0.02 -- 326
			local bx = ox + 6.02 + bowlPan * 0.14 -- 329
			local by = 0.88 -- 330
			local bz = 0.46 -- 331
			local btx = ox + 6.02 + bowlPan * 0.08 -- 332
			local bty = 0.34 -- 333
			local btz = -0.03 -- 334
			local cx = ox + 5.44 -- 337
			local cy = 0.78 -- 338
			local cz = 1.54 -- 339
			local ctx = ox + 6.3 -- 340
			local cty = 0.78 -- 341
			local ctz = -0.66 -- 342
			local midEx = lerp(ax, bx, diveT) -- 344
			local midEy = lerp(ay, by, diveT) -- 345
			local midEz = lerp(az, bz, diveT) -- 346
			local midTx = lerp(atx, btx, diveT) -- 347
			local midTy = lerp(aty, bty, diveT) -- 348
			local midTz = lerp(atz, btz, diveT) -- 349
			desEx = lerp(midEx, cx, windowTilt) -- 351
			desEy = lerp(midEy, cy, windowTilt) -- 352
			desEz = lerp(midEz, cz, windowTilt) -- 353
			desTx = lerp(midTx, ctx, windowTilt) -- 354
			desTy = lerp(midTy, cty, windowTilt) -- 355
			desTz = lerp(midTz, ctz, windowTilt) -- 356
			smoothRate = 3 -- 358
			breathAmp = 0.003 -- 359
			self.activeShotName = windowTilt > 0.25 and "tower-west-window" or (diveT > 0.25 and "tower-desk-write" or "tower-handover") -- 360
		end -- 360
	elseif roomKey == "gate" then -- 360
		local ____opt_6 = p.room.story -- 360
		local ____opt_4 = ____opt_6 and ____opt_6.gate -- 360
		local doorX = (____opt_4 and ____opt_4.doorX or p.ox + 860) / 100 -- 366
		local m = clamp01(cue.gate.effectiveMorph) -- 367
		local tick = cue.gate.countTick -- 368
		if p.phase == "gate-walk" then -- 368
			desTx = math.max(doorX + 0.75, px + 0.55) -- 372
			desTy = 0.78 -- 373
			desTz = pz * 0.35 -- 374
			desEx = desTx - 0.25 -- 375
			desEy = 1.56 -- 376
			desEz = 4.05 / aspectComp -- 377
			smoothRate = 3.4 -- 378
			self.activeShotName = "gate-walk" -- 379
		else -- 379
			local reveal = smoothstep(0, 1, m) -- 381
			local earPush = p.phase == "gate-count" and smoothstep(1020, 1140, tick) * (1 - smoothstep(1320, GATE_COUNT_END, tick)) or 0 -- 382
			local reunionLift = clamp01(cue.gate.reunionPixelReturn) -- 385
			local flatDist = 6.8 / aspectComp -- 388
			local deepDist = 3.85 / aspectComp -- 389
			desTx = lerp(doorX + 0.52, doorX + 1.08, reveal) - earPush * 0.42 - reunionLift * 0.35 -- 391
			desTy = lerp(0.76, 0.72, reveal) - earPush * 0.14 + reunionLift * 0.22 -- 392
			desTz = lerp(0, -0.22, reveal) + earPush * 0.14 -- 393
			desEx = lerp(doorX + 0.52, doorX + 0.22, reveal) - earPush * 0.22 -- 395
			desEy = lerp(0.92, 1.38, reveal) - earPush * 0.36 + reunionLift * 0.16 -- 396
			desEz = lerp(flatDist, deepDist, reveal) - earPush * 1.15 + reunionLift * 1.85 -- 397
			smoothRate = p.phase == "gate-count" and 3.2 or 4.5 -- 399
			breathAmp = (1 - reunionLift) * 0.008 -- 400
			self.activeShotName = earPush > 0.25 and "gate-ear-listen" or "gate-24s-morph" -- 401
		end -- 401
	end -- 401
	local dxPx = vp.stageX + w * 0.5 - self.fullW * 0.5 -- 409
	local dyPx = vp.stageY + h * 0.5 - self.fullH * 0.5 -- 410
	local uOff = dxPx / math.max(1, self.focal) -- 411
	local vOff = dyPx / math.max(1, self.focal) -- 412
	local tiltNorm = math.sqrt(1 + uOff * uOff + vOff * vOff) -- 413
	local rayScale = viewScale * tiltNorm -- 414
	local baseEyeY = desEy -- 415
	if math.abs(rayScale - 1) > 0.0001 then -- 415
		desEx = desTx + (desEx - desTx) * rayScale -- 417
		desEy = desTy + (desEy - desTy) * rayScale -- 418
		desEz = desTz + (desEz - desTz) * rayScale -- 419
		local minEyeY = math.min(baseEyeY, 0.24) -- 421
		if desEy < minEyeY then -- 421
			desEy = minEyeY -- 423
		end -- 423
	end -- 423
	if math.abs(uOff) > 0.00001 or math.abs(vOff) > 0.00001 then -- 423
		local vx = desTx - desEx -- 428
		local vy = desTy - desEy -- 429
		local vz = desTz - desEz -- 430
		local distLen = math.max( -- 431
			0.1, -- 431
			math.sqrt(vx * vx + vy * vy + vz * vz) -- 431
		) -- 431
		local f0x = vx / distLen -- 432
		local f0y = vy / distLen -- 433
		local f0z = vz / distLen -- 434
		local hLen = math.sqrt(f0x * f0x + f0z * f0z) -- 435
		local h0x = hLen < 0.0001 and 0 or f0x / hLen -- 436
		local h0z = hLen < 0.0001 and -1 or f0z / hLen -- 437
		local r0x = -h0z -- 438
		local r0z = h0x -- 439
		local vNorm = math.sqrt(1 + vOff * vOff) -- 441
		local sinP0 = clamp(f0y, -0.98, 0.98) -- 442
		local rhs = clamp(sinP0 * tiltNorm / vNorm, -0.98, 0.98) -- 443
		local phiP = math.asin(rhs) - math.atan(vOff) -- 444
		local cosP = math.cos(phiP) -- 445
		local sinP = math.sin(phiP) -- 446
		local aCoef = cosP - vOff * sinP -- 448
		local bCoef = uOff -- 449
		local abLen = math.max( -- 450
			0.0001, -- 450
			math.sqrt(aCoef * aCoef + bCoef * bCoef) -- 450
		) -- 450
		local hpx = (aCoef * h0x - bCoef * r0x) / abLen -- 451
		local hpz = (aCoef * h0z - bCoef * r0z) / abLen -- 452
		desTx = desEx + cosP * hpx * distLen -- 454
		desTy = desEy + sinP * distLen -- 455
		desTz = desEz + cosP * hpz * distLen -- 456
	end -- 456
	local viewChanged = w ~= self.lastViewW or h ~= self.lastViewH or vp.stageX ~= self.lastStageX or vp.stageY ~= self.lastStageY or self.fullW ~= self.lastFullW or self.fullH ~= self.lastFullH -- 460
	local roomChanged = not self.initialized or self.lastRoom ~= roomKey or viewChanged -- 466
	if roomChanged then -- 466
		self.eyeX = desEx -- 468
		self.eyeY = desEy -- 469
		self.eyeZ = desEz -- 470
		self.targetX = desTx -- 471
		self.targetY = desTy -- 472
		self.targetZ = desTz -- 473
		self.initialized = true -- 474
		self.lastRoom = roomKey -- 475
		self.lastViewW = w -- 476
		self.lastViewH = h -- 477
		self.lastStageX = vp.stageX -- 478
		self.lastStageY = vp.stageY -- 479
		self.lastFullW = self.fullW -- 480
		self.lastFullH = self.fullH -- 481
	elseif not paused then -- 481
		local alpha = 1 - math.exp(-smoothRate * safeDt) -- 483
		self.eyeX = lerp(self.eyeX, desEx, alpha) -- 484
		self.eyeY = lerp(self.eyeY, desEy, alpha) -- 485
		self.eyeZ = lerp(self.eyeZ, desEz, alpha) -- 486
		self.targetX = lerp(self.targetX, desTx, alpha) -- 487
		self.targetY = lerp(self.targetY, desTy, alpha) -- 488
		self.targetZ = lerp(self.targetZ, desTz, alpha) -- 489
	end -- 489
	local activeBreath = (paused or p.aimHold > 0) and 0 or breathAmp -- 493
	local shakeMag = self.shakeTrauma * self.shakeTrauma * 0.045 -- 494
	local sx = (shakeMag > 0.0001 and math.sin(self.time * 57) * shakeMag or 0) + math.sin(self.time * 0.95) * activeBreath -- 495
	local sy = (shakeMag > 0.0001 and math.cos(self.time * 63) * shakeMag * 0.8 or 0) + math.cos(self.time * 1.35) * activeBreath * 0.7 -- 497
	local finalEx = self.eyeX + sx -- 500
	local finalEy = self.eyeY + sy -- 501
	local finalEz = self.eyeZ -- 502
	local finalTx = self.targetX + sx -- 503
	local finalTy = self.targetY + sy * 0.65 -- 504
	local finalTz = self.targetZ -- 505
	local fx = finalTx - finalEx -- 508
	local fy = finalTy - finalEy -- 509
	local fz = finalTz - finalEz -- 510
	local fl = math.max( -- 511
		0.0001, -- 511
		math.sqrt(fx * fx + fy * fy + fz * fz) -- 511
	) -- 511
	fx = fx / fl -- 512
	fy = fy / fl -- 513
	fz = fz / fl -- 514
	local rx = -fz -- 517
	local ry = 0 -- 518
	local rz = fx -- 519
	local rl = math.sqrt(rx * rx + rz * rz) -- 520
	if rl < 0.0001 then -- 520
		rx = 1 -- 522
		ry = 0 -- 523
		rz = 0 -- 524
	else -- 524
		rx = rx / rl -- 526
		rz = rz / rl -- 527
	end -- 527
	local ux = ry * fz - rz * fy -- 531
	local uy = rz * fx - rx * fz -- 532
	local uz = rx * fy - ry * fx -- 533
	self.fwdX = fx -- 535
	self.fwdY = fy -- 536
	self.fwdZ = fz -- 537
	self.rightX = rx -- 538
	self.rightY = ry -- 539
	self.rightZ = rz -- 540
	self.upX = ux -- 541
	self.upY = uy -- 542
	self.upZ = uz -- 543
	self.appliedEyeX = finalEx -- 546
	self.appliedEyeY = finalEy -- 547
	self.appliedEyeZ = finalEz -- 548
	self.camera:lookAt( -- 550
		Vec3(finalEx, finalEy, finalEz), -- 550
		Vec3(finalTx, finalTy, finalTz) -- 550
	) -- 550
end -- 131
function Xiaoman3DCamera.prototype.worldToScreen(self, x, y, depth) -- 557
	if depth == nil then -- 557
		depth = 0 -- 557
	end -- 557
	local dx = x / 100 - self.appliedEyeX -- 558
	local dy = y / 100 - self.appliedEyeY -- 559
	local dz = -depth / 100 - self.appliedEyeZ -- 560
	local zCam = math.max(0.05, dx * self.fwdX + dy * self.fwdY + dz * self.fwdZ) -- 561
	local xCam = dx * self.rightX + dy * self.rightY + dz * self.rightZ -- 562
	local yCam = dx * self.upX + dy * self.upY + dz * self.upZ -- 563
	return {x = self.fullW / 2 + xCam * self.focal / zCam - self.stageX, y = self.fullH / 2 + yCam * self.focal / zCam - self.stageY} -- 564
end -- 557
function Xiaoman3DCamera.prototype.worldToScreenEx(self, x, y, depth) -- 570
	if depth == nil then -- 570
		depth = 0 -- 570
	end -- 570
	local dx = x / 100 - self.appliedEyeX -- 571
	local dy = y / 100 - self.appliedEyeY -- 572
	local dz = -depth / 100 - self.appliedEyeZ -- 573
	local rawZ = dx * self.fwdX + dy * self.fwdY + dz * self.fwdZ -- 574
	local inFront = rawZ > 0.05 -- 575
	local zCam = math.max(0.05, rawZ) -- 576
	local xCam = dx * self.rightX + dy * self.rightY + dz * self.rightZ -- 577
	local yCam = dx * self.upX + dy * self.upY + dz * self.upZ -- 578
	local sx = self.fullW / 2 + xCam * self.focal / zCam - self.stageX -- 579
	local sy = self.fullH / 2 + yCam * self.focal / zCam - self.stageY -- 580
	local dirX = inFront and sx - (self.lastViewW > 0 and self.lastViewW or self.fullW) * 0.5 or xCam -- 581
	local dirY = inFront and sy - (self.lastViewH > 0 and self.lastViewH or self.fullH) * 0.5 or yCam -- 582
	if math.abs(dirX) < 0.0001 and math.abs(dirY) < 0.0001 then -- 582
		dirX = 0 -- 584
		dirY = -1 -- 585
	end -- 585
	return { -- 587
		x = sx, -- 587
		y = sy, -- 587
		inFront = inFront, -- 587
		dirX = dirX, -- 587
		dirY = dirY -- 587
	} -- 587
end -- 570
function Xiaoman3DCamera.prototype.screenToWorld(self, x, y, depth) -- 590
	if depth == nil then -- 590
		depth = 0 -- 590
	end -- 590
	local u = (x + self.stageX - self.fullW / 2) / self.focal -- 591
	local v = (y + self.stageY - self.fullH / 2) / self.focal -- 592
	local dirX = self.fwdX + u * self.rightX + v * self.upX -- 593
	local dirY = self.fwdY + u * self.rightY + v * self.upY -- 594
	local dirZ = self.fwdZ + u * self.rightZ + v * self.upZ -- 595
	local z = -depth / 100 -- 596
	local denom = math.abs(dirZ) < 0.000001 and -0.000001 or dirZ -- 597
	local t = (z - self.appliedEyeZ) / denom -- 598
	return {x = (self.appliedEyeX + dirX * t) * 100, y = (self.appliedEyeY + dirY * t) * 100} -- 599
end -- 590
return ____exports -- 590