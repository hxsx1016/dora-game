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
	self.appliedEyeX = 0 -- 482
	self.appliedEyeY = 1.6 -- 483
	self.appliedEyeZ = 4.2 -- 484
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
	local riseRatio = roomKey == "village" and 0.16 or 0.21 -- 163
	local baseTargetY = roomKey == "village" and 0.66 or 0.82 -- 164
	local baseDistScaled = baseDist / (math.max(0.5, cam.zoom) * aspectComp) * viewScale -- 165
	local baseRise = baseDistScaled * riseRatio -- 166
	local desTx = cam.x / 100 -- 168
	local desTy = baseTargetY + (cam.y - 82) * 0.0045 -- 169
	local desTz = pz * 0.12 -- 171
	local desEx = desTx -- 172
	local desEy = desTy + baseRise -- 173
	local desEz = desTz + baseDistScaled -- 174
	local smoothRate = 6.5 -- 175
	local breathAmp = 0.008 -- 176
	self.activeShotName = "follow" -- 177
	if roomKey == "outside" then -- 177
		local mem = clamp01(cue.outside.clothMemoryT) -- 182
		if mem > 0.01 then -- 182
			local memW = math.sin(mem * math.pi) -- 184
			local clothX = p.cartAxle / 100 - 0.28 -- 185
			local clothY = (p.room.cart.baseY + 26) / 100 -- 186
			desTx = lerp(desTx, clothX, memW * 0.42) -- 187
			desTy = lerp(desTy, clothY + 0.16, memW * 0.38) -- 188
			desEx = lerp(desEx, clothX - 0.35, memW * 0.35) -- 189
			desEy = lerp(desEy, clothY + 0.56, memW * 0.35) -- 190
			desEz = lerp(desEz, 2.85 * viewScale, memW * 0.4) -- 191
			self.activeShotName = "outside-cloth" -- 192
		elseif cue.outside.latchOpenT > 0.01 and cue.outside.latchOpenT < 1 then -- 192
			local lw = math.sin(cue.outside.latchOpenT * math.pi) -- 194
			desTx = lerp(desTx, ox + 3.2, lw * 0.45) -- 195
			desTy = lerp(desTy, 0.58, lw * 0.35) -- 196
			desEz = lerp(desEz, 3.65 * viewScale, lw * 0.25) -- 197
			self.activeShotName = "outside-latch" -- 198
		end -- 198
	elseif roomKey == "village" then -- 198
		local underTable = p.player.crouch and p.player.x >= p.ox + 286 and p.player.x <= p.ox + 432 -- 203
		breathAmp = 0 -- 204
		if underTable then -- 204
			local lookAhead = p.scavX > p.player.x and 0.42 or -0.22 -- 206
			desTx = px + lookAhead -- 207
			desTy = 0.42 -- 208
			desTz = lerp(pz, -0.06, 0.45) -- 209
			desEx = desTx -- 210
			desEy = 0.62 -- 211
			desEz = 3.15 * viewScale -- 212
			smoothRate = 4.6 -- 213
			self.activeShotName = "village-undertable" -- 214
		elseif p.hasBottle and p.aimHold > 0 then -- 214
			desEx = desTx -- 216
			smoothRate = 6 -- 217
			self.activeShotName = "village-aim" -- 218
		end -- 218
	elseif roomKey == "forest" then -- 218
		local creekSpot = smoothstep(p.ox + 1140, p.ox + 1235, p.player.x) * (1 - smoothstep(p.ox + 1280, p.ox + 1350, p.player.x)) -- 222
		local bankReveal = smoothstep(p.ox + 1300, p.ox + 1465, p.player.x) -- 224
		if bankReveal > 0.02 then -- 224
			local revealDist = 4.65 / aspectComp * viewScale -- 226
			desTx = lerp(desTx, ox + 14.3, bankReveal * 0.72) -- 227
			desTy = lerp(desTy, 1.48, bankReveal * 0.82) -- 228
			desTz = lerp(desTz, -0.95, bankReveal * 0.65) -- 229
			desEx = lerp(desEx, ox + 13.05, bankReveal * 0.7) -- 230
			desEy = lerp(desEy, 0.74, bankReveal * 0.75) -- 231
			desEz = lerp(desEz, revealDist, bankReveal * 0.72) -- 232
			smoothRate = 3.2 -- 233
			self.activeShotName = "forest-tower-reveal" -- 234
		elseif creekSpot > 0.02 then -- 234
			desTx = lerp(desTx, ox + 12.2, creekSpot * 0.45) -- 236
			desTy = lerp(desTy, 0.56, creekSpot * 0.45) -- 237
			desEy = lerp(desEy, 1.48, creekSpot * 0.35) -- 238
			desEz = lerp(desEz, 3.65 * viewScale, creekSpot * 0.38) -- 239
			smoothRate = 4 -- 240
			self.activeShotName = "forest-creek" -- 241
		end -- 241
	elseif roomKey == "tower" then -- 241
		local ____opt_2 = p.room.story -- 241
		local ____opt_0 = ____opt_2 and ____opt_2.tower -- 241
		local doorX = (____opt_0 and ____opt_0.doorX or p.ox + 445) / 100 -- 244
		local phase = p.phase -- 245
		local openF = clamp01(cue.tower.doorOpenFrac) -- 246
		local seq = cue.tower.seqElapsed -- 247
		if phase == "tower-wait" and not p.towerDoorOpen then -- 247
			local nearDoor = smoothstep(doorX - 0.9, doorX - 0.15, px) -- 251
			desTx = lerp((px + doorX) * 0.5, doorX + 0.08, nearDoor * 0.55) -- 252
			desTy = lerp(0.76, 0.64, nearDoor) -- 253
			desTz = lerp(0, -0.05, nearDoor) -- 254
			desEx = desTx -- 255
			desEy = lerp(1.42, 1.08, nearDoor) -- 256
			desEz = lerp(3.85, 3.1, nearDoor) * viewScale -- 257
			smoothRate = 4.8 -- 258
			breathAmp = 0 -- 259
			self.activeShotName = "tower-porch" -- 260
		elseif phase == "tower-knock" then -- 260
			desTx = doorX - 0.02 -- 263
			desTy = 0.48 -- 264
			desTz = -0.02 -- 265
			desEx = doorX - 0.78 -- 266
			desEy = 0.84 -- 267
			desEz = 1.68 * viewScale -- 268
			smoothRate = 5.4 -- 269
			breathAmp = 0.004 -- 270
			self.activeShotName = "tower-knock-ots" -- 271
		elseif phase == "tower-enter" then -- 271
			local across = smoothstep(doorX - 0.1, doorX + 1.15, px) -- 274
			local sweep = math.max(openF * 0.55, across) -- 275
			desTx = lerp(doorX + 0.35, ox + 5.72, sweep) -- 276
			desTy = lerp(0.58, 0.64, sweep) -- 277
			desTz = lerp(-0.08, -0.14, sweep) -- 278
			desEx = lerp(doorX - 0.72, ox + 5.42, sweep) -- 279
			desEy = lerp(0.96, 1.18, sweep) -- 280
			desEz = lerp(2.15, 3.1, sweep) * viewScale -- 281
			smoothRate = 3.8 -- 282
			self.activeShotName = "tower-enter" -- 283
		elseif phase == "tower-desk" then -- 283
			local holdF = clamp01(p.deskHold / 36) -- 286
			desTx = lerp(ox + 5.95, ox + 6.02, holdF) -- 287
			desTy = lerp(0.54, 0.44, holdF) -- 288
			desTz = lerp(-0.06, -0.02, holdF) -- 289
			desEx = lerp(ox + 5.62, ox + 5.76, holdF) -- 290
			desEy = lerp(1.06, 0.96, holdF) -- 291
			desEz = lerp(2.45, 1.78, holdF) * viewScale -- 292
			smoothRate = 4.2 -- 293
			self.activeShotName = "tower-desk" -- 294
		elseif phase == "tower-given" or phase == "tower-end" then -- 294
			local diveT = smoothstep(0.6, 2.25, seq) -- 300
			local bowlPan = smoothstep(4.25, 5.1, seq) -- 301
			local windowTilt = smoothstep(5.15, 7.25, seq) -- 302
			local ax = ox + 5.76 -- 305
			local ay = 0.96 -- 305
			local az = 1.78 * viewScale -- 305
			local atx = ox + 6.02 -- 306
			local aty = 0.44 -- 306
			local atz = -0.02 -- 306
			local bx = ox + 6.02 + bowlPan * 0.14 -- 309
			local by = 0.88 -- 310
			local bz = 0.46 * viewScale -- 311
			local btx = ox + 6.02 + bowlPan * 0.08 -- 312
			local bty = 0.34 -- 313
			local btz = -0.03 -- 314
			local cx = ox + 5.44 -- 317
			local cy = 0.78 -- 318
			local cz = 1.54 * viewScale -- 319
			local ctx = ox + 6.3 -- 320
			local cty = 0.78 -- 321
			local ctz = -0.66 -- 322
			local midEx = lerp(ax, bx, diveT) -- 324
			local midEy = lerp(ay, by, diveT) -- 325
			local midEz = lerp(az, bz, diveT) -- 326
			local midTx = lerp(atx, btx, diveT) -- 327
			local midTy = lerp(aty, bty, diveT) -- 328
			local midTz = lerp(atz, btz, diveT) -- 329
			desEx = lerp(midEx, cx, windowTilt) -- 331
			desEy = lerp(midEy, cy, windowTilt) -- 332
			desEz = lerp(midEz, cz, windowTilt) -- 333
			desTx = lerp(midTx, ctx, windowTilt) -- 334
			desTy = lerp(midTy, cty, windowTilt) -- 335
			desTz = lerp(midTz, ctz, windowTilt) -- 336
			smoothRate = 3 -- 338
			breathAmp = 0.003 -- 339
			self.activeShotName = windowTilt > 0.25 and "tower-west-window" or (diveT > 0.25 and "tower-desk-write" or "tower-handover") -- 340
		end -- 340
	elseif roomKey == "gate" then -- 340
		local ____opt_6 = p.room.story -- 340
		local ____opt_4 = ____opt_6 and ____opt_6.gate -- 340
		local doorX = (____opt_4 and ____opt_4.doorX or p.ox + 860) / 100 -- 346
		local m = clamp01(cue.gate.effectiveMorph) -- 347
		local tick = cue.gate.countTick -- 348
		if p.phase == "gate-walk" then -- 348
			desTx = math.max(doorX + 0.75, px + 0.55) -- 352
			desTy = 0.78 -- 353
			desTz = pz * 0.35 -- 354
			desEx = desTx - 0.25 -- 355
			desEy = 1.56 -- 356
			desEz = 4.05 / aspectComp * viewScale -- 357
			smoothRate = 3.4 -- 358
			self.activeShotName = "gate-walk" -- 359
		else -- 359
			local reveal = smoothstep(0, 1, m) -- 361
			local earPush = p.phase == "gate-count" and smoothstep(1020, 1140, tick) * (1 - smoothstep(1320, GATE_COUNT_END, tick)) or 0 -- 362
			local reunionLift = clamp01(cue.gate.reunionPixelReturn) -- 365
			local flatDist = 6.8 / aspectComp * viewScale -- 368
			local deepDist = 3.85 / aspectComp * viewScale -- 369
			desTx = lerp(doorX + 0.52, doorX + 1.08, reveal) - earPush * 0.42 - reunionLift * 0.35 -- 371
			desTy = lerp(0.76, 0.72, reveal) - earPush * 0.14 + reunionLift * 0.22 -- 372
			desTz = lerp(0, -0.22, reveal) + earPush * 0.14 -- 373
			desEx = lerp(doorX + 0.52, doorX + 0.22, reveal) - earPush * 0.22 -- 375
			desEy = lerp(0.92, 1.38, reveal) - earPush * 0.36 + reunionLift * 0.16 -- 376
			desEz = lerp(flatDist, deepDist, reveal) - earPush * 1.15 + reunionLift * 1.85 -- 377
			smoothRate = p.phase == "gate-count" and 3.2 or 4.5 -- 379
			breathAmp = (1 - reunionLift) * 0.008 -- 380
			self.activeShotName = earPush > 0.25 and "gate-ear-listen" or "gate-24s-morph" -- 381
		end -- 381
	end -- 381
	local ddx = desTx - desEx -- 386
	local ddy = desTy - desEy -- 387
	local ddz = desTz - desEz -- 388
	local distLen = math.max( -- 389
		0.1, -- 389
		math.sqrt(ddx * ddx + ddy * ddy + ddz * ddz) -- 389
	) -- 389
	local vpOffsetX = (vp.stageX + w / 2 - self.fullW / 2) * distLen / self.focal -- 390
	local vpOffsetY = (vp.stageY + h / 2 - self.fullH / 2) * distLen / self.focal -- 391
	desTx = desTx - vpOffsetX -- 392
	desEx = desEx - vpOffsetX -- 393
	desTy = desTy - vpOffsetY -- 394
	desEy = desEy - vpOffsetY -- 395
	local viewChanged = w ~= self.lastViewW or h ~= self.lastViewH -- 398
	local roomChanged = not self.initialized or self.lastRoom ~= roomKey or viewChanged -- 399
	if roomChanged then -- 399
		self.eyeX = desEx -- 401
		self.eyeY = desEy -- 402
		self.eyeZ = desEz -- 403
		self.targetX = desTx -- 404
		self.targetY = desTy -- 405
		self.targetZ = desTz -- 406
		self.initialized = true -- 407
		self.lastRoom = roomKey -- 408
		self.lastViewW = w -- 409
		self.lastViewH = h -- 410
	elseif not paused then -- 410
		local alpha = 1 - math.exp(-smoothRate * safeDt) -- 412
		self.eyeX = lerp(self.eyeX, desEx, alpha) -- 413
		self.eyeY = lerp(self.eyeY, desEy, alpha) -- 414
		self.eyeZ = lerp(self.eyeZ, desEz, alpha) -- 415
		self.targetX = lerp(self.targetX, desTx, alpha) -- 416
		self.targetY = lerp(self.targetY, desTy, alpha) -- 417
		self.targetZ = lerp(self.targetZ, desTz, alpha) -- 418
	end -- 418
	local activeBreath = (paused or p.aimHold > 0) and 0 or breathAmp -- 422
	local shakeMag = self.shakeTrauma * self.shakeTrauma * 0.045 -- 423
	local sx = (shakeMag > 0.0001 and math.sin(self.time * 57) * shakeMag or 0) + math.sin(self.time * 0.95) * activeBreath -- 424
	local sy = (shakeMag > 0.0001 and math.cos(self.time * 63) * shakeMag * 0.8 or 0) + math.cos(self.time * 1.35) * activeBreath * 0.7 -- 426
	local finalEx = self.eyeX + sx -- 429
	local finalEy = self.eyeY + sy -- 430
	local finalEz = self.eyeZ -- 431
	local finalTx = self.targetX + sx -- 432
	local finalTy = self.targetY + sy * 0.65 -- 433
	local finalTz = self.targetZ -- 434
	local fx = finalTx - finalEx -- 437
	local fy = finalTy - finalEy -- 438
	local fz = finalTz - finalEz -- 439
	local fl = math.max( -- 440
		0.0001, -- 440
		math.sqrt(fx * fx + fy * fy + fz * fz) -- 440
	) -- 440
	fx = fx / fl -- 441
	fy = fy / fl -- 442
	fz = fz / fl -- 443
	local rx = -fz -- 446
	local ry = 0 -- 447
	local rz = fx -- 448
	local rl = math.sqrt(rx * rx + rz * rz) -- 449
	if rl < 0.0001 then -- 449
		rx = 1 -- 451
		ry = 0 -- 452
		rz = 0 -- 453
	else -- 453
		rx = rx / rl -- 455
		rz = rz / rl -- 456
	end -- 456
	local ux = ry * fz - rz * fy -- 460
	local uy = rz * fx - rx * fz -- 461
	local uz = rx * fy - ry * fx -- 462
	self.fwdX = fx -- 464
	self.fwdY = fy -- 465
	self.fwdZ = fz -- 466
	self.rightX = rx -- 467
	self.rightY = ry -- 468
	self.rightZ = rz -- 469
	self.upX = ux -- 470
	self.upY = uy -- 471
	self.upZ = uz -- 472
	self.appliedEyeX = finalEx -- 475
	self.appliedEyeY = finalEy -- 476
	self.appliedEyeZ = finalEz -- 477
	self.camera:lookAt( -- 479
		Vec3(finalEx, finalEy, finalEz), -- 479
		Vec3(finalTx, finalTy, finalTz) -- 479
	) -- 479
end -- 127
function Xiaoman3DCamera.prototype.worldToScreen(self, x, y, depth) -- 486
	if depth == nil then -- 486
		depth = 0 -- 486
	end -- 486
	local dx = x / 100 - self.appliedEyeX -- 487
	local dy = y / 100 - self.appliedEyeY -- 488
	local dz = -depth / 100 - self.appliedEyeZ -- 489
	local zCam = math.max(0.05, dx * self.fwdX + dy * self.fwdY + dz * self.fwdZ) -- 490
	local xCam = dx * self.rightX + dy * self.rightY + dz * self.rightZ -- 491
	local yCam = dx * self.upX + dy * self.upY + dz * self.upZ -- 492
	return {x = self.fullW / 2 + xCam * self.focal / zCam - self.stageX, y = self.fullH / 2 + yCam * self.focal / zCam - self.stageY} -- 493
end -- 486
function Xiaoman3DCamera.prototype.screenToWorld(self, x, y, depth) -- 499
	if depth == nil then -- 499
		depth = 0 -- 499
	end -- 499
	local u = (x + self.stageX - self.fullW / 2) / self.focal -- 500
	local v = (y + self.stageY - self.fullH / 2) / self.focal -- 501
	local dirX = self.fwdX + u * self.rightX + v * self.upX -- 502
	local dirY = self.fwdY + u * self.rightY + v * self.upY -- 503
	local dirZ = self.fwdZ + u * self.rightZ + v * self.upZ -- 504
	local z = -depth / 100 -- 505
	local denom = math.abs(dirZ) < 0.000001 and -0.000001 or dirZ -- 506
	local t = (z - self.appliedEyeZ) / denom -- 507
	return {x = (self.appliedEyeX + dirX * t) * 100, y = (self.appliedEyeY + dirY * t) * 100} -- 508
end -- 499
return ____exports -- 499