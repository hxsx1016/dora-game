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
function Xiaoman3DCamera.prototype.____constructor(self, name) -- 101
	if name == nil then -- 101
		name = "xiaoman-cinematic" -- 101
	end -- 101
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
	self.time = 0 -- 78
	self.shakeTrauma = 0 -- 81
	self.fwdX = 0 -- 84
	self.fwdY = 0 -- 85
	self.fwdZ = -1 -- 86
	self.rightX = 1 -- 87
	self.rightY = 0 -- 88
	self.rightZ = 0 -- 89
	self.upX = 0 -- 90
	self.upY = 1 -- 91
	self.upZ = 0 -- 92
	self.focal = 1 -- 94
	self.stageX = 0 -- 95
	self.stageY = 0 -- 96
	self.fullW = 1280 -- 97
	self.fullH = 720 -- 98
	self.activeShotName = "follow" -- 99
	self.appliedEyeX = 0 -- 498
	self.appliedEyeY = 1.6 -- 499
	self.appliedEyeZ = 4.2 -- 500
	self.camera = Camera3D(name) -- 102
end -- 101
function Xiaoman3DCamera.prototype.reset(self) -- 105
	self.initialized = false -- 106
	self.lastRoom = "" -- 107
	self.shakeTrauma = 0 -- 108
end -- 105
function Xiaoman3DCamera.prototype.addShake(self, amount) -- 111
	self.shakeTrauma = math.min(1, self.shakeTrauma + amount) -- 112
end -- 111
function Xiaoman3DCamera.prototype.getEye(self) -- 115
	return {x = self.eyeX, y = self.eyeY, z = self.eyeZ} -- 116
end -- 115
function Xiaoman3DCamera.prototype.getTarget(self) -- 119
	return {x = self.targetX, y = self.targetY, z = self.targetZ} -- 120
end -- 119
function Xiaoman3DCamera.prototype.getShotName(self) -- 123
	return self.activeShotName -- 124
end -- 123
function Xiaoman3DCamera.prototype.update(self, p, cam, dt, w, h, vp, cue) -- 127
	local paused = p.paused or dt <= 0 -- 136
	local safeDt = paused and 0 or math.min(0.05, dt) -- 137
	if not paused then -- 137
		self.time = self.time + safeDt -- 139
		self.shakeTrauma = math.max(0, self.shakeTrauma - safeDt * 2.6) -- 140
	end -- 140
	self.fullW = View.size.width -- 143
	self.fullH = View.size.height -- 144
	self.stageX = vp.stageX -- 145
	self.stageY = vp.stageY -- 146
	self.focal = self.fullH / (2 * math.tan(View.fieldOfView * math.pi / 360)) -- 147
	local stageAspect = w / math.max(1, h) -- 149
	local aspectComp = stageAspect < 16 / 9 and clamp(stageAspect / (16 / 9), 0.82, 1) or 1 -- 150
	local viewScale = self.fullH / math.max(1, h) -- 153
	local roomKey = p.room.key -- 156
	local ox = p.ox / 100 -- 157
	local px = p.player.x / 100 -- 158
	local py = p.player.y / 100 -- 159
	local pz = -p.player.depth / 100 -- 160
	local baseDist = roomKey == "village" and 3.85 or (roomKey == "tower" and 4 or 4.22) -- 162
	local riseRatio = roomKey == "village" and 0.22 or (roomKey == "tower" and 0.22 or 0.27) -- 163
	local baseTargetY = roomKey == "village" and 0.66 or 0.82 -- 164
	if roomKey == "outside" then -- 164
		local lowerArchZone = (1 - smoothstep(0.3, 0.72, py)) * smoothstep(ox + 1.85, ox + 2.45, px) * (1 - smoothstep(ox + 3.95, ox + 4.55, px)) -- 167
		local onUpper = smoothstep(0.35, 0.8, py) -- 170
		riseRatio = lerp( -- 171
			lerp(0.25, 0.16, lowerArchZone), -- 171
			0.27, -- 171
			onUpper -- 171
		) -- 171
		baseTargetY = lerp( -- 172
			lerp(0.8, 0.66, lowerArchZone), -- 172
			0.82, -- 172
			onUpper -- 172
		) -- 172
	elseif roomKey == "forest" and p.player.crouch then -- 172
		local burrowZone = smoothstep(ox + 2.4, ox + 2.95, px) * (1 - smoothstep(ox + 3.85, ox + 4.4, px)) -- 175
		riseRatio = lerp(0.27, 0.17, burrowZone) -- 177
		baseTargetY = lerp(0.82, 0.66, burrowZone) -- 178
	end -- 178
	local baseDistScaled = baseDist / (math.max(0.5, cam.zoom) * aspectComp) * viewScale -- 180
	local baseRise = baseDistScaled * riseRatio -- 181
	local desTx = cam.x / 100 -- 183
	local desTy = baseTargetY + (cam.y - 82) * 0.0045 -- 184
	local desTz = pz * 0.12 -- 186
	local desEx = desTx -- 187
	local desEy = desTy + baseRise -- 188
	local desEz = desTz + baseDistScaled -- 189
	local smoothRate = 6.5 -- 190
	local breathAmp = 0.008 -- 191
	self.activeShotName = "follow" -- 192
	if roomKey == "outside" then -- 192
		local mem = clamp01(cue.outside.clothMemoryT) -- 197
		if mem > 0.01 then -- 197
			local memW = math.sin(mem * math.pi) -- 199
			local clothX = p.cartAxle / 100 - 0.28 -- 200
			local clothY = (p.room.cart.baseY + 26) / 100 -- 201
			desTx = lerp(desTx, clothX, memW * 0.42) -- 202
			desTy = lerp(desTy, clothY + 0.16, memW * 0.38) -- 203
			desEx = lerp(desEx, clothX - 0.35, memW * 0.35) -- 204
			desEy = lerp(desEy, clothY + 0.56, memW * 0.35) -- 205
			desEz = lerp(desEz, 2.85 * viewScale, memW * 0.4) -- 206
			self.activeShotName = "outside-cloth" -- 207
		elseif cue.outside.latchOpenT > 0.01 and cue.outside.latchOpenT < 1 then -- 207
			local lw = math.sin(cue.outside.latchOpenT * math.pi) -- 209
			desTx = lerp(desTx, ox + 3.2, lw * 0.45) -- 210
			desTy = lerp(desTy, 0.56, lw * 0.35) -- 211
			desEy = lerp(desEy, 1.28, lw * 0.45) -- 212
			desEz = lerp(desEz, 3.65 * viewScale, lw * 0.25) -- 213
			self.activeShotName = "outside-latch" -- 214
		end -- 214
	elseif roomKey == "village" then -- 214
		local underTable = p.player.crouch and p.player.x >= p.ox + 286 and p.player.x <= p.ox + 432 -- 219
		breathAmp = 0 -- 220
		if underTable then -- 220
			local lookAhead = p.scavX > p.player.x and 0.42 or -0.22 -- 222
			desTx = px + lookAhead -- 223
			desTy = 0.42 -- 224
			desTz = lerp(pz, -0.06, 0.45) -- 225
			desEx = desTx -- 226
			desEy = 0.62 -- 227
			desEz = 3.15 * viewScale -- 228
			smoothRate = 4.6 -- 229
			self.activeShotName = "village-undertable" -- 230
		elseif p.hasBottle and p.aimHold > 0 then -- 230
			desEx = desTx -- 232
			smoothRate = 6 -- 233
			self.activeShotName = "village-aim" -- 234
		end -- 234
	elseif roomKey == "forest" then -- 234
		local creekSpot = smoothstep(p.ox + 1140, p.ox + 1235, p.player.x) * (1 - smoothstep(p.ox + 1280, p.ox + 1350, p.player.x)) -- 238
		local bankReveal = smoothstep(p.ox + 1300, p.ox + 1465, p.player.x) -- 240
		if bankReveal > 0.02 then -- 240
			local revealDist = 4.65 / aspectComp * viewScale -- 242
			desTx = lerp(desTx, ox + 14.3, bankReveal * 0.72) -- 243
			desTy = lerp(desTy, 1.48, bankReveal * 0.82) -- 244
			desTz = lerp(desTz, -0.95, bankReveal * 0.65) -- 245
			desEx = lerp(desEx, ox + 13.05, bankReveal * 0.7) -- 246
			desEy = lerp(desEy, 0.78, bankReveal * 0.75) -- 247
			desEz = lerp(desEz, revealDist, bankReveal * 0.72) -- 248
			smoothRate = 3.2 -- 249
			self.activeShotName = "forest-tower-reveal" -- 250
		elseif creekSpot > 0.02 then -- 250
			desTx = lerp(desTx, ox + 12.2, creekSpot * 0.45) -- 252
			desTy = lerp(desTy, 0.56, creekSpot * 0.45) -- 253
			desEy = lerp(desEy, 1.62, creekSpot * 0.35) -- 254
			desEz = lerp(desEz, 3.65 * viewScale, creekSpot * 0.38) -- 255
			smoothRate = 4 -- 256
			self.activeShotName = "forest-creek" -- 257
		end -- 257
	elseif roomKey == "tower" then -- 257
		local ____opt_2 = p.room.story -- 257
		local ____opt_0 = ____opt_2 and ____opt_2.tower -- 257
		local doorX = (____opt_0 and ____opt_0.doorX or p.ox + 445) / 100 -- 260
		local phase = p.phase -- 261
		local openF = clamp01(cue.tower.doorOpenFrac) -- 262
		local seq = cue.tower.seqElapsed -- 263
		if phase == "tower-wait" and not p.towerDoorOpen then -- 263
			local nearDoor = smoothstep(doorX - 0.9, doorX - 0.15, px) -- 267
			desTx = lerp((px + doorX) * 0.5, doorX + 0.08, nearDoor * 0.55) -- 268
			desTy = lerp(0.76, 0.64, nearDoor) -- 269
			desTz = lerp(0, -0.05, nearDoor) -- 270
			desEx = desTx -- 271
			desEy = lerp(1.42, 1.08, nearDoor) -- 272
			desEz = lerp(3.85, 3.1, nearDoor) * viewScale -- 273
			smoothRate = 4.8 -- 274
			breathAmp = 0 -- 275
			self.activeShotName = "tower-porch" -- 276
		elseif phase == "tower-knock" then -- 276
			desTx = doorX - 0.02 -- 279
			desTy = 0.48 -- 280
			desTz = -0.02 -- 281
			desEx = doorX - 0.78 -- 282
			desEy = 0.84 -- 283
			desEz = 1.68 * viewScale -- 284
			smoothRate = 5.4 -- 285
			breathAmp = 0.004 -- 286
			self.activeShotName = "tower-knock-ots" -- 287
		elseif phase == "tower-enter" then -- 287
			local across = smoothstep(doorX - 0.1, doorX + 1.15, px) -- 290
			local sweep = math.max(openF * 0.55, across) -- 291
			desTx = lerp(doorX + 0.35, ox + 5.72, sweep) -- 292
			desTy = lerp(0.58, 0.64, sweep) -- 293
			desTz = lerp(-0.08, -0.14, sweep) -- 294
			desEx = lerp(doorX - 0.72, ox + 5.42, sweep) -- 295
			desEy = lerp(1.04, 1.32, sweep) -- 296
			desEz = lerp(2.15, 3.1, sweep) * viewScale -- 297
			smoothRate = 3.8 -- 298
			self.activeShotName = "tower-enter" -- 299
		elseif phase == "tower-desk" then -- 299
			local holdF = clamp01(p.deskHold / 36) -- 302
			desTx = lerp(ox + 5.95, ox + 6.02, holdF) -- 303
			desTy = lerp(0.54, 0.44, holdF) -- 304
			desTz = lerp(-0.06, -0.02, holdF) -- 305
			desEx = lerp(ox + 5.62, ox + 5.76, holdF) -- 306
			desEy = lerp(1.06, 0.96, holdF) -- 307
			desEz = lerp(2.45, 1.78, holdF) * viewScale -- 308
			smoothRate = 4.2 -- 309
			self.activeShotName = "tower-desk" -- 310
		elseif phase == "tower-given" or phase == "tower-end" then -- 310
			local diveT = smoothstep(0.6, 2.25, seq) -- 316
			local bowlPan = smoothstep(4.25, 5.1, seq) -- 317
			local windowTilt = smoothstep(5.15, 7.25, seq) -- 318
			local ax = ox + 5.76 -- 321
			local ay = 0.96 -- 321
			local az = 1.78 * viewScale -- 321
			local atx = ox + 6.02 -- 322
			local aty = 0.44 -- 322
			local atz = -0.02 -- 322
			local bx = ox + 6.02 + bowlPan * 0.14 -- 325
			local by = 0.88 -- 326
			local bz = 0.46 * viewScale -- 327
			local btx = ox + 6.02 + bowlPan * 0.08 -- 328
			local bty = 0.34 -- 329
			local btz = -0.03 -- 330
			local cx = ox + 5.44 -- 333
			local cy = 0.78 -- 334
			local cz = 1.54 * viewScale -- 335
			local ctx = ox + 6.3 -- 336
			local cty = 0.78 -- 337
			local ctz = -0.66 -- 338
			local midEx = lerp(ax, bx, diveT) -- 340
			local midEy = lerp(ay, by, diveT) -- 341
			local midEz = lerp(az, bz, diveT) -- 342
			local midTx = lerp(atx, btx, diveT) -- 343
			local midTy = lerp(aty, bty, diveT) -- 344
			local midTz = lerp(atz, btz, diveT) -- 345
			desEx = lerp(midEx, cx, windowTilt) -- 347
			desEy = lerp(midEy, cy, windowTilt) -- 348
			desEz = lerp(midEz, cz, windowTilt) -- 349
			desTx = lerp(midTx, ctx, windowTilt) -- 350
			desTy = lerp(midTy, cty, windowTilt) -- 351
			desTz = lerp(midTz, ctz, windowTilt) -- 352
			smoothRate = 3 -- 354
			breathAmp = 0.003 -- 355
			self.activeShotName = windowTilt > 0.25 and "tower-west-window" or (diveT > 0.25 and "tower-desk-write" or "tower-handover") -- 356
		end -- 356
	elseif roomKey == "gate" then -- 356
		local ____opt_6 = p.room.story -- 356
		local ____opt_4 = ____opt_6 and ____opt_6.gate -- 356
		local doorX = (____opt_4 and ____opt_4.doorX or p.ox + 860) / 100 -- 362
		local m = clamp01(cue.gate.effectiveMorph) -- 363
		local tick = cue.gate.countTick -- 364
		if p.phase == "gate-walk" then -- 364
			desTx = math.max(doorX + 0.75, px + 0.55) -- 368
			desTy = 0.78 -- 369
			desTz = pz * 0.35 -- 370
			desEx = desTx - 0.25 -- 371
			desEy = 1.56 -- 372
			desEz = 4.05 / aspectComp * viewScale -- 373
			smoothRate = 3.4 -- 374
			self.activeShotName = "gate-walk" -- 375
		else -- 375
			local reveal = smoothstep(0, 1, m) -- 377
			local earPush = p.phase == "gate-count" and smoothstep(1020, 1140, tick) * (1 - smoothstep(1320, GATE_COUNT_END, tick)) or 0 -- 378
			local reunionLift = clamp01(cue.gate.reunionPixelReturn) -- 381
			local flatDist = 6.8 / aspectComp * viewScale -- 384
			local deepDist = 3.85 / aspectComp * viewScale -- 385
			desTx = lerp(doorX + 0.52, doorX + 1.08, reveal) - earPush * 0.42 - reunionLift * 0.35 -- 387
			desTy = lerp(0.76, 0.72, reveal) - earPush * 0.14 + reunionLift * 0.22 -- 388
			desTz = lerp(0, -0.22, reveal) + earPush * 0.14 -- 389
			desEx = lerp(doorX + 0.52, doorX + 0.22, reveal) - earPush * 0.22 -- 391
			desEy = lerp(0.92, 1.38, reveal) - earPush * 0.36 + reunionLift * 0.16 -- 392
			desEz = lerp(flatDist, deepDist, reveal) - earPush * 1.15 + reunionLift * 1.85 -- 393
			smoothRate = p.phase == "gate-count" and 3.2 or 4.5 -- 395
			breathAmp = (1 - reunionLift) * 0.008 -- 396
			self.activeShotName = earPush > 0.25 and "gate-ear-listen" or "gate-24s-morph" -- 397
		end -- 397
	end -- 397
	local ddx = desTx - desEx -- 402
	local ddy = desTy - desEy -- 403
	local ddz = desTz - desEz -- 404
	local distLen = math.max( -- 405
		0.1, -- 405
		math.sqrt(ddx * ddx + ddy * ddy + ddz * ddz) -- 405
	) -- 405
	local vpOffsetX = (vp.stageX + w / 2 - self.fullW / 2) * distLen / self.focal -- 406
	local vpOffsetY = (vp.stageY + h / 2 - self.fullH / 2) * distLen / self.focal -- 407
	desTx = desTx - vpOffsetX -- 408
	desEx = desEx - vpOffsetX -- 409
	desTy = desTy - vpOffsetY -- 410
	desEy = desEy - vpOffsetY -- 411
	local viewChanged = w ~= self.lastViewW or h ~= self.lastViewH -- 414
	local roomChanged = not self.initialized or self.lastRoom ~= roomKey or viewChanged -- 415
	if roomChanged then -- 415
		self.eyeX = desEx -- 417
		self.eyeY = desEy -- 418
		self.eyeZ = desEz -- 419
		self.targetX = desTx -- 420
		self.targetY = desTy -- 421
		self.targetZ = desTz -- 422
		self.initialized = true -- 423
		self.lastRoom = roomKey -- 424
		self.lastViewW = w -- 425
		self.lastViewH = h -- 426
	elseif not paused then -- 426
		local alpha = 1 - math.exp(-smoothRate * safeDt) -- 428
		self.eyeX = lerp(self.eyeX, desEx, alpha) -- 429
		self.eyeY = lerp(self.eyeY, desEy, alpha) -- 430
		self.eyeZ = lerp(self.eyeZ, desEz, alpha) -- 431
		self.targetX = lerp(self.targetX, desTx, alpha) -- 432
		self.targetY = lerp(self.targetY, desTy, alpha) -- 433
		self.targetZ = lerp(self.targetZ, desTz, alpha) -- 434
	end -- 434
	local activeBreath = (paused or p.aimHold > 0) and 0 or breathAmp -- 438
	local shakeMag = self.shakeTrauma * self.shakeTrauma * 0.045 -- 439
	local sx = (shakeMag > 0.0001 and math.sin(self.time * 57) * shakeMag or 0) + math.sin(self.time * 0.95) * activeBreath -- 440
	local sy = (shakeMag > 0.0001 and math.cos(self.time * 63) * shakeMag * 0.8 or 0) + math.cos(self.time * 1.35) * activeBreath * 0.7 -- 442
	local finalEx = self.eyeX + sx -- 445
	local finalEy = self.eyeY + sy -- 446
	local finalEz = self.eyeZ -- 447
	local finalTx = self.targetX + sx -- 448
	local finalTy = self.targetY + sy * 0.65 -- 449
	local finalTz = self.targetZ -- 450
	local fx = finalTx - finalEx -- 453
	local fy = finalTy - finalEy -- 454
	local fz = finalTz - finalEz -- 455
	local fl = math.max( -- 456
		0.0001, -- 456
		math.sqrt(fx * fx + fy * fy + fz * fz) -- 456
	) -- 456
	fx = fx / fl -- 457
	fy = fy / fl -- 458
	fz = fz / fl -- 459
	local rx = -fz -- 462
	local ry = 0 -- 463
	local rz = fx -- 464
	local rl = math.sqrt(rx * rx + rz * rz) -- 465
	if rl < 0.0001 then -- 465
		rx = 1 -- 467
		ry = 0 -- 468
		rz = 0 -- 469
	else -- 469
		rx = rx / rl -- 471
		rz = rz / rl -- 472
	end -- 472
	local ux = ry * fz - rz * fy -- 476
	local uy = rz * fx - rx * fz -- 477
	local uz = rx * fy - ry * fx -- 478
	self.fwdX = fx -- 480
	self.fwdY = fy -- 481
	self.fwdZ = fz -- 482
	self.rightX = rx -- 483
	self.rightY = ry -- 484
	self.rightZ = rz -- 485
	self.upX = ux -- 486
	self.upY = uy -- 487
	self.upZ = uz -- 488
	self.appliedEyeX = finalEx -- 491
	self.appliedEyeY = finalEy -- 492
	self.appliedEyeZ = finalEz -- 493
	self.camera:lookAt( -- 495
		Vec3(finalEx, finalEy, finalEz), -- 495
		Vec3(finalTx, finalTy, finalTz) -- 495
	) -- 495
end -- 127
function Xiaoman3DCamera.prototype.worldToScreen(self, x, y, depth) -- 502
	if depth == nil then -- 502
		depth = 0 -- 502
	end -- 502
	local dx = x / 100 - self.appliedEyeX -- 503
	local dy = y / 100 - self.appliedEyeY -- 504
	local dz = -depth / 100 - self.appliedEyeZ -- 505
	local zCam = math.max(0.05, dx * self.fwdX + dy * self.fwdY + dz * self.fwdZ) -- 506
	local xCam = dx * self.rightX + dy * self.rightY + dz * self.rightZ -- 507
	local yCam = dx * self.upX + dy * self.upY + dz * self.upZ -- 508
	return {x = self.fullW / 2 + xCam * self.focal / zCam - self.stageX, y = self.fullH / 2 + yCam * self.focal / zCam - self.stageY} -- 509
end -- 502
function Xiaoman3DCamera.prototype.worldToScreenEx(self, x, y, depth) -- 515
	if depth == nil then -- 515
		depth = 0 -- 515
	end -- 515
	local dx = x / 100 - self.appliedEyeX -- 516
	local dy = y / 100 - self.appliedEyeY -- 517
	local dz = -depth / 100 - self.appliedEyeZ -- 518
	local rawZ = dx * self.fwdX + dy * self.fwdY + dz * self.fwdZ -- 519
	local inFront = rawZ > 0.05 -- 520
	local zCam = math.max(0.05, rawZ) -- 521
	local xCam = dx * self.rightX + dy * self.rightY + dz * self.rightZ -- 522
	local yCam = dx * self.upX + dy * self.upY + dz * self.upZ -- 523
	local sx = self.fullW / 2 + xCam * self.focal / zCam - self.stageX -- 524
	local sy = self.fullH / 2 + yCam * self.focal / zCam - self.stageY -- 525
	local dirX = inFront and sx - (self.lastViewW > 0 and self.lastViewW or self.fullW) * 0.5 or xCam -- 526
	local dirY = inFront and sy - (self.lastViewH > 0 and self.lastViewH or self.fullH) * 0.5 or yCam -- 527
	if math.abs(dirX) < 0.0001 and math.abs(dirY) < 0.0001 then -- 527
		dirX = 0 -- 529
		dirY = -1 -- 530
	end -- 530
	return { -- 532
		x = sx, -- 532
		y = sy, -- 532
		inFront = inFront, -- 532
		dirX = dirX, -- 532
		dirY = dirY -- 532
	} -- 532
end -- 515
function Xiaoman3DCamera.prototype.screenToWorld(self, x, y, depth) -- 535
	if depth == nil then -- 535
		depth = 0 -- 535
	end -- 535
	local u = (x + self.stageX - self.fullW / 2) / self.focal -- 536
	local v = (y + self.stageY - self.fullH / 2) / self.focal -- 537
	local dirX = self.fwdX + u * self.rightX + v * self.upX -- 538
	local dirY = self.fwdY + u * self.rightY + v * self.upY -- 539
	local dirZ = self.fwdZ + u * self.rightZ + v * self.upZ -- 540
	local z = -depth / 100 -- 541
	local denom = math.abs(dirZ) < 0.000001 and -0.000001 or dirZ -- 542
	local t = (z - self.appliedEyeZ) / denom -- 543
	return {x = (self.appliedEyeX + dirX * t) * 100, y = (self.appliedEyeY + dirY * t) * 100} -- 544
end -- 535
return ____exports -- 535