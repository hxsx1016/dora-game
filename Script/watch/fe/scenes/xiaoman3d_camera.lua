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
local ____rooms = require("Script.watch.rooms") -- 14
local XIAOMAN_WORLD = ____rooms.XIAOMAN_WORLD -- 14
local function clamp(v, lo, hi) -- 48
	if v < lo then -- 48
		return lo -- 49
	end -- 49
	if v > hi then -- 49
		return hi -- 50
	end -- 50
	return v -- 51
end -- 48
local function clamp01(v) -- 54
	return clamp(v, 0, 1) -- 55
end -- 54
local function smoothstep(e0, e1, x) -- 58
	local t = clamp01((x - e0) / math.max(0.0001, e1 - e0)) -- 59
	return t * t * (3 - 2 * t) -- 60
end -- 58
local function lerp(a, b, t) -- 63
	return a + (b - a) * t -- 64
end -- 63
____exports.Xiaoman3DCamera = __TS__Class() -- 67
local Xiaoman3DCamera = ____exports.Xiaoman3DCamera -- 67
Xiaoman3DCamera.name = "Xiaoman3DCamera" -- 67
function Xiaoman3DCamera.prototype.____constructor(self, name) -- 110
	if name == nil then -- 110
		name = "xiaoman-cinematic" -- 110
	end -- 110
	self.eyeX = 0 -- 71
	self.eyeY = 1.6 -- 72
	self.eyeZ = 4.2 -- 73
	self.targetX = 0 -- 74
	self.targetY = 0.8 -- 75
	self.targetZ = 0 -- 76
	self.initialized = false -- 79
	self.lastRoom = "" -- 80
	self.lastViewW = 0 -- 81
	self.lastViewH = 0 -- 82
	self.lastStageX = -1 -- 83
	self.lastStageY = -1 -- 84
	self.lastFullW = 0 -- 85
	self.lastFullH = 0 -- 86
	self.time = 0 -- 87
	self.shakeTrauma = 0 -- 90
	self.fwdX = 0 -- 93
	self.fwdY = 0 -- 94
	self.fwdZ = -1 -- 95
	self.rightX = 1 -- 96
	self.rightY = 0 -- 97
	self.rightZ = 0 -- 98
	self.upX = 0 -- 99
	self.upY = 1 -- 100
	self.upZ = 0 -- 101
	self.focal = 1 -- 103
	self.stageX = 0 -- 104
	self.stageY = 0 -- 105
	self.fullW = 1280 -- 106
	self.fullH = 720 -- 107
	self.activeShotName = "follow" -- 108
	self.appliedEyeX = 0 -- 776
	self.appliedEyeY = 1.6 -- 777
	self.appliedEyeZ = 4.2 -- 778
	self.camera = Camera3D(name) -- 111
end -- 110
function Xiaoman3DCamera.prototype.reset(self) -- 114
	self.initialized = false -- 115
	self.lastRoom = "" -- 116
	self.shakeTrauma = 0 -- 117
end -- 114
function Xiaoman3DCamera.prototype.addShake(self, amount) -- 120
	self.shakeTrauma = math.min(1, self.shakeTrauma + amount) -- 121
end -- 120
function Xiaoman3DCamera.prototype.getEye(self) -- 124
	return {x = self.eyeX, y = self.eyeY, z = self.eyeZ} -- 125
end -- 124
function Xiaoman3DCamera.prototype.getTarget(self) -- 128
	return {x = self.targetX, y = self.targetY, z = self.targetZ} -- 129
end -- 128
function Xiaoman3DCamera.prototype.getShotName(self) -- 132
	return self.activeShotName -- 133
end -- 132
function Xiaoman3DCamera.prototype.update(self, p, cam, dt, w, h, vp, cue) -- 136
	local paused = p.paused or dt <= 0 -- 145
	local safeDt = paused and 0 or math.min(0.05, dt) -- 146
	if not paused then -- 146
		self.time = self.time + safeDt -- 148
		self.shakeTrauma = math.max(0, self.shakeTrauma - safeDt * 2.6) -- 149
	end -- 149
	self.fullW = vp.fullW > 0 and vp.fullW or View.size.width -- 152
	self.fullH = vp.fullH > 0 and vp.fullH or View.size.height -- 153
	self.stageX = vp.stageX -- 154
	self.stageY = vp.stageY -- 155
	self.focal = self.fullH / (2 * math.tan(View.fieldOfView * math.pi / 360)) -- 156
	local stageAspect = w / math.max(1, h) -- 158
	local aspectComp = stageAspect < 16 / 9 and clamp(stageAspect / (16 / 9), 0.82, 1) or 1 -- 159
	local gateDistComp = math.max(0.94, aspectComp) -- 164
	local viewScale = self.fullH / math.max(1, h) -- 165
	local roomKey = p.room.key -- 168
	local ox = p.ox / 100 -- 169
	local px = p.player.x / 100 -- 170
	local py = p.player.y / 100 -- 171
	local pz = -p.player.depth / 100 -- 172
	local baseDist = roomKey == "village" and 3.85 or (roomKey == "tower" and 4 or 4.22) -- 174
	local riseRatio = roomKey == "village" and 0.22 or (roomKey == "tower" and 0.22 or 0.27) -- 175
	local baseTargetY = roomKey == "village" and 0.66 or 0.82 -- 176
	if roomKey == "xiaoman_journey" then -- 176
		local wVillage = smoothstep(17.2, 20.4, px) * (1 - smoothstep(27.8, 30.4, px)) -- 179
		local wTower = smoothstep(49.2, 52, px) -- 180
		baseDist = lerp( -- 181
			lerp(4.22, 3.85, wVillage), -- 181
			4, -- 181
			wTower -- 181
		) -- 181
		riseRatio = lerp( -- 182
			lerp(0.27, 0.22, wVillage), -- 182
			0.22, -- 182
			wTower -- 182
		) -- 182
		baseTargetY = lerp( -- 183
			lerp(0.82, 0.66, wVillage), -- 183
			0.82, -- 183
			wTower -- 183
		) -- 183
		local outOx = XIAOMAN_WORLD.outsideOffset / 100 -- 186
		local lowerArchZone = (1 - smoothstep(0.3, 0.72, py)) * smoothstep(outOx + 1.85, outOx + 2.45, px) * (1 - smoothstep(outOx + 3.95, outOx + 4.55, px)) -- 187
		local onUpper = smoothstep(0.35, 0.8, py) * (1 - smoothstep(10, 11.2, px)) -- 190
		if lowerArchZone > 0.001 or onUpper > 0.001 then -- 190
			riseRatio = lerp( -- 192
				lerp(riseRatio, 0.16, lowerArchZone), -- 192
				0.27, -- 192
				onUpper -- 192
			) -- 192
			baseTargetY = lerp( -- 193
				lerp(baseTargetY, 0.66, lowerArchZone), -- 193
				0.82, -- 193
				onUpper -- 193
			) -- 193
		end -- 193
		local culvertZone = smoothstep(26.6, 27.15, px) * (1 - smoothstep(29.05, 29.65, px)) -- 196
		if culvertZone > 0.001 then -- 196
			baseDist = lerp(baseDist, 3.4, culvertZone) -- 198
			riseRatio = lerp(riseRatio, 0.15, culvertZone) -- 199
			baseTargetY = lerp(baseTargetY, 0.54, culvertZone) -- 200
		end -- 200
		if p.player.crouch then -- 200
			local forOx = XIAOMAN_WORLD.forestOffset / 100 -- 204
			local burrowZone = smoothstep(forOx + 2.4, forOx + 2.95, px) * (1 - smoothstep(forOx + 3.85, forOx + 4.4, px)) -- 205
			if burrowZone > 0.001 then -- 205
				riseRatio = lerp(riseRatio, 0.17, burrowZone) -- 208
				baseTargetY = lerp(baseTargetY, 0.66, burrowZone) -- 209
			end -- 209
		end -- 209
	elseif roomKey == "outside" then -- 209
		local lowerArchZone = (1 - smoothstep(0.3, 0.72, py)) * smoothstep(ox + 1.85, ox + 2.45, px) * (1 - smoothstep(ox + 3.95, ox + 4.55, px)) -- 214
		local onUpper = smoothstep(0.35, 0.8, py) -- 217
		riseRatio = lerp( -- 218
			lerp(0.25, 0.16, lowerArchZone), -- 218
			0.27, -- 218
			onUpper -- 218
		) -- 218
		baseTargetY = lerp( -- 219
			lerp(0.8, 0.66, lowerArchZone), -- 219
			0.82, -- 219
			onUpper -- 219
		) -- 219
	elseif roomKey == "forest" and p.player.crouch then -- 219
		local burrowZone = smoothstep(ox + 2.4, ox + 2.95, px) * (1 - smoothstep(ox + 3.85, ox + 4.4, px)) -- 222
		riseRatio = lerp(0.27, 0.17, burrowZone) -- 224
		baseTargetY = lerp(0.82, 0.66, burrowZone) -- 225
	end -- 225
	local baseDistScaled = baseDist / (math.max(0.5, cam.zoom) * aspectComp) -- 227
	local baseRise = baseDistScaled * riseRatio -- 228
	local desTx = cam.x / 100 -- 230
	local desTy = baseTargetY + (cam.y - 82) * 0.0045 -- 231
	local desTz = pz * 0.12 -- 233
	local desEx = desTx -- 234
	local desEy = desTy + baseRise -- 235
	local desEz = desTz + baseDistScaled -- 236
	local smoothRate = 6.5 -- 237
	local breathAmp = 0.008 -- 238
	self.activeShotName = "follow" -- 239
	if roomKey == "xiaoman_journey" then -- 239
		local outOx = XIAOMAN_WORLD.outsideOffset / 100 -- 243
		local forOx = XIAOMAN_WORLD.forestOffset / 100 -- 244
		local towOx = XIAOMAN_WORLD.towerOffset / 100 -- 245
		local doorX = XIAOMAN_WORLD.towerDoorX / 100 -- 246
		local phase = p.phase -- 247
		if px >= XIAOMAN_WORLD.towerApproachX / 100 or (string.find(phase, "tower-", nil, true) or 0) - 1 == 0 then -- 247
			local openF = clamp01(cue.tower.doorOpenFrac) -- 250
			local seq = cue.tower.seqElapsed -- 251
			if phase == "tower-wait" and not p.towerDoorOpen then -- 251
				local nearDoor = smoothstep(doorX - 1.4, doorX - 0.15, px) -- 253
				desTx = lerp(desTx, doorX + 0.08, nearDoor * 0.55) -- 254
				desTy = lerp(desTy, 0.64, nearDoor) -- 255
				desTz = lerp(desTz, -0.05, nearDoor) -- 256
				desEx = desTx -- 257
				desEy = lerp(desEy, 1.08, nearDoor) -- 258
				desEz = lerp(desEz, 3.1, nearDoor) -- 259
				smoothRate = 4.8 -- 260
				breathAmp = 0 -- 261
				self.activeShotName = "tower-porch" -- 262
			elseif phase == "tower-knock" then -- 262
				desTx = doorX - 0.02 -- 264
				desTy = 0.48 -- 265
				desTz = -0.02 -- 266
				desEx = doorX - 0.78 -- 267
				desEy = 0.84 -- 268
				desEz = 1.68 -- 269
				smoothRate = 5.4 -- 270
				breathAmp = 0.004 -- 271
				self.activeShotName = "tower-knock-ots" -- 272
			elseif phase == "tower-enter" then -- 272
				local across = smoothstep(doorX - 0.1, doorX + 1.15, px) -- 274
				local sweep = math.max(openF * 0.55, across) -- 275
				desTx = lerp(doorX + 0.35, towOx + 5.72, sweep) -- 276
				desTy = lerp(0.58, 0.64, sweep) -- 277
				desTz = lerp(-0.08, -0.14, sweep) -- 278
				desEx = lerp(doorX - 0.72, towOx + 5.42, sweep) -- 279
				desEy = lerp(1.04, 1.32, sweep) -- 280
				desEz = lerp(2.15, 3.1, sweep) -- 281
				smoothRate = 3.8 -- 282
				self.activeShotName = "tower-enter" -- 283
			elseif phase == "tower-desk" then -- 283
				local holdF = clamp01(p.deskHold / 36) -- 285
				desTx = lerp(towOx + 5.95, towOx + 6.02, holdF) -- 286
				desTy = lerp(0.54, 0.44, holdF) -- 287
				desTz = lerp(-0.06, -0.02, holdF) -- 288
				desEx = lerp(towOx + 5.62, towOx + 5.76, holdF) -- 289
				desEy = lerp(1.06, 0.96, holdF) -- 290
				desEz = lerp(2.45, 1.78, holdF) -- 291
				smoothRate = 4.2 -- 292
				self.activeShotName = "tower-desk" -- 293
			elseif phase == "tower-given" or phase == "tower-end" then -- 293
				local diveT = smoothstep(0.6, 2.25, seq) -- 295
				local bowlPan = smoothstep(4.25, 5.1, seq) -- 296
				local windowTilt = smoothstep(5.15, 7.25, seq) -- 297
				local ax = towOx + 5.76 -- 299
				local ay = 0.96 -- 299
				local az = 1.78 -- 299
				local atx = towOx + 6.02 -- 300
				local aty = 0.44 -- 300
				local atz = -0.02 -- 300
				local bx = towOx + 6.02 + bowlPan * 0.14 -- 302
				local by = 0.88 -- 303
				local bz = 0.46 -- 304
				local btx = towOx + 6.02 + bowlPan * 0.08 -- 305
				local bty = 0.34 -- 306
				local btz = -0.03 -- 307
				local cx = towOx + 5.44 -- 309
				local cy = 0.78 -- 310
				local cz = 1.54 -- 311
				local ctx = towOx + 6.3 -- 312
				local cty = 0.78 -- 313
				local ctz = -0.66 -- 314
				local midEx = lerp(ax, bx, diveT) -- 316
				local midEy = lerp(ay, by, diveT) -- 317
				local midEz = lerp(az, bz, diveT) -- 318
				local midTx = lerp(atx, btx, diveT) -- 319
				local midTy = lerp(aty, bty, diveT) -- 320
				local midTz = lerp(atz, btz, diveT) -- 321
				desEx = lerp(midEx, cx, windowTilt) -- 323
				desEy = lerp(midEy, cy, windowTilt) -- 324
				desEz = lerp(midEz, cz, windowTilt) -- 325
				desTx = lerp(midTx, ctx, windowTilt) -- 326
				desTy = lerp(midTy, cty, windowTilt) -- 327
				desTz = lerp(midTz, ctz, windowTilt) -- 328
				smoothRate = 3 -- 330
				breathAmp = 0.003 -- 331
				self.activeShotName = windowTilt > 0.25 and "tower-west-window" or (diveT > 0.25 and "tower-desk-write" or "tower-handover") -- 332
			end -- 332
		elseif px < 17 then -- 332
			local mem = clamp01(cue.outside.clothMemoryT) -- 335
			if mem > 0.01 then -- 335
				local memW = math.sin(mem * math.pi) -- 337
				local clothX = p.cartAxle / 100 - 0.28 -- 338
				local clothY = (p.room.cart.baseY + 26) / 100 -- 339
				desTx = lerp(desTx, clothX, memW * 0.42) -- 340
				desTy = lerp(desTy, clothY + 0.16, memW * 0.38) -- 341
				desEx = lerp(desEx, clothX - 0.35, memW * 0.35) -- 342
				desEy = lerp(desEy, clothY + 0.56, memW * 0.35) -- 343
				desEz = lerp(desEz, 2.85, memW * 0.4) -- 344
				self.activeShotName = "outside-cloth" -- 345
			elseif cue.outside.latchOpenT > 0.01 and cue.outside.latchOpenT < 1 then -- 345
				local lw = math.sin(cue.outside.latchOpenT * math.pi) -- 347
				desTx = lerp(desTx, outOx + 3.2, lw * 0.45) -- 348
				desTy = lerp(desTy, 0.56, lw * 0.35) -- 349
				desEy = lerp(desEy, 1.28, lw * 0.45) -- 350
				desEz = lerp(desEz, 3.65, lw * 0.25) -- 351
				self.activeShotName = "outside-latch" -- 352
			end -- 352
		elseif px >= 19 and px <= 29.45 then -- 352
			breathAmp = 0 -- 355
			local underTable = p.player.crouch and p.player.x >= XIAOMAN_WORLD.villageTableX0 - 18 and p.player.x <= XIAOMAN_WORLD.villageTableX1 + 16 -- 356
			local inCulvertCam = px >= 26.85 and px <= 29.35 and not (p.hasBottle and p.aimHold > 0) -- 359
			if underTable then -- 359
				local lookAhead = p.scavX > p.player.x and 0.42 or -0.22 -- 361
				desTx = px + lookAhead -- 362
				desTy = 0.42 -- 363
				desTz = lerp(pz, -0.06, 0.45) -- 364
				desEx = desTx -- 365
				desEy = 0.62 -- 366
				desEz = 3.15 -- 367
				smoothRate = 4.6 -- 368
				self.activeShotName = "village-undertable" -- 369
			elseif p.hasBottle and p.aimHold > 0 then -- 369
				desEx = desTx -- 371
				smoothRate = 6 -- 372
				self.activeShotName = "village-aim" -- 373
			elseif inCulvertCam then -- 373
				local cw = smoothstep(26.85, 27.3, px) * (1 - smoothstep(28.85, 29.35, px)) -- 375
				desTx = lerp(desTx, px + p.player.facing * 0.28, cw * 0.72) -- 376
				desTy = lerp(desTy, 0.46, cw * 0.75) -- 377
				desTz = lerp(desTz, -0.1, cw * 0.5) -- 378
				desEx = desTx -- 379
				desEy = lerp(desEy, 0.84, cw * 0.75) -- 380
				desEz = lerp(desEz, 3.18 / aspectComp, cw * 0.65) -- 381
				smoothRate = 5.2 -- 382
				self.activeShotName = "journey-culvert" -- 383
			end -- 383
		elseif px >= 41.8 and px <= 49 then -- 383
			local creekSpot = smoothstep(forOx + 11.4, forOx + 12.35, px) * (1 - smoothstep(forOx + 12.8, forOx + 13.5, px)) -- 386
			local bankReveal = smoothstep(forOx + 13, forOx + 14.55, px) * (1 - smoothstep(46.3, 48.6, px)) -- 389
			if bankReveal > 0.02 then -- 389
				local revealDist = 4.55 / aspectComp -- 392
				desTx = lerp(desTx, px + 2.65, bankReveal * 0.68) -- 393
				desTy = lerp(desTy, 1.56, bankReveal * 0.8) -- 394
				desTz = lerp(desTz, -0.75, bankReveal * 0.55) -- 395
				desEx = lerp(desEx, px - 0.55, bankReveal * 0.65) -- 396
				desEy = lerp(desEy, 0.86, bankReveal * 0.72) -- 397
				desEz = lerp(desEz, revealDist, bankReveal * 0.68) -- 398
				smoothRate = 3.2 -- 399
				self.activeShotName = "forest-tower-reveal" -- 400
			elseif creekSpot > 0.02 then -- 400
				desTx = lerp(desTx, forOx + 12.2, creekSpot * 0.45) -- 402
				desTy = lerp(desTy, 0.56, creekSpot * 0.45) -- 403
				desEy = lerp(desEy, 1.62, creekSpot * 0.35) -- 404
				desEz = lerp(desEz, 3.65, creekSpot * 0.38) -- 405
				smoothRate = 4 -- 406
				self.activeShotName = "forest-creek" -- 407
			end -- 407
		end -- 407
	elseif roomKey == "outside" then -- 407
		local mem = clamp01(cue.outside.clothMemoryT) -- 412
		if mem > 0.01 then -- 412
			local memW = math.sin(mem * math.pi) -- 414
			local clothX = p.cartAxle / 100 - 0.28 -- 415
			local clothY = (p.room.cart.baseY + 26) / 100 -- 416
			desTx = lerp(desTx, clothX, memW * 0.42) -- 417
			desTy = lerp(desTy, clothY + 0.16, memW * 0.38) -- 418
			desEx = lerp(desEx, clothX - 0.35, memW * 0.35) -- 419
			desEy = lerp(desEy, clothY + 0.56, memW * 0.35) -- 420
			desEz = lerp(desEz, 2.85, memW * 0.4) -- 421
			self.activeShotName = "outside-cloth" -- 422
		elseif cue.outside.latchOpenT > 0.01 and cue.outside.latchOpenT < 1 then -- 422
			local lw = math.sin(cue.outside.latchOpenT * math.pi) -- 424
			desTx = lerp(desTx, ox + 3.2, lw * 0.45) -- 425
			desTy = lerp(desTy, 0.56, lw * 0.35) -- 426
			desEy = lerp(desEy, 1.28, lw * 0.45) -- 427
			desEz = lerp(desEz, 3.65, lw * 0.25) -- 428
			self.activeShotName = "outside-latch" -- 429
		end -- 429
	elseif roomKey == "village" then -- 429
		local underTable = p.player.crouch and p.player.x >= p.ox + 286 and p.player.x <= p.ox + 432 -- 434
		breathAmp = 0 -- 435
		if underTable then -- 435
			local lookAhead = p.scavX > p.player.x and 0.42 or -0.22 -- 437
			desTx = px + lookAhead -- 438
			desTy = 0.42 -- 439
			desTz = lerp(pz, -0.06, 0.45) -- 440
			desEx = desTx -- 441
			desEy = 0.62 -- 442
			desEz = 3.15 -- 443
			smoothRate = 4.6 -- 444
			self.activeShotName = "village-undertable" -- 445
		elseif p.hasBottle and p.aimHold > 0 then -- 445
			desEx = desTx -- 447
			smoothRate = 6 -- 448
			self.activeShotName = "village-aim" -- 449
		end -- 449
	elseif roomKey == "forest" then -- 449
		local creekSpot = smoothstep(p.ox + 1140, p.ox + 1235, p.player.x) * (1 - smoothstep(p.ox + 1280, p.ox + 1350, p.player.x)) -- 453
		local bankReveal = smoothstep(p.ox + 1300, p.ox + 1465, p.player.x) -- 455
		if bankReveal > 0.02 then -- 455
			local revealDist = 4.65 / aspectComp -- 457
			desTx = lerp(desTx, ox + 14.3, bankReveal * 0.72) -- 458
			desTy = lerp(desTy, 1.48, bankReveal * 0.82) -- 459
			desTz = lerp(desTz, -0.95, bankReveal * 0.65) -- 460
			desEx = lerp(desEx, ox + 13.05, bankReveal * 0.7) -- 461
			desEy = lerp(desEy, 0.78, bankReveal * 0.75) -- 462
			desEz = lerp(desEz, revealDist, bankReveal * 0.72) -- 463
			smoothRate = 3.2 -- 464
			self.activeShotName = "forest-tower-reveal" -- 465
		elseif creekSpot > 0.02 then -- 465
			desTx = lerp(desTx, ox + 12.2, creekSpot * 0.45) -- 467
			desTy = lerp(desTy, 0.56, creekSpot * 0.45) -- 468
			desEy = lerp(desEy, 1.62, creekSpot * 0.35) -- 469
			desEz = lerp(desEz, 3.65, creekSpot * 0.38) -- 470
			smoothRate = 4 -- 471
			self.activeShotName = "forest-creek" -- 472
		end -- 472
	elseif roomKey == "tower" then -- 472
		local ____opt_2 = p.room.story -- 472
		local ____opt_0 = ____opt_2 and ____opt_2.tower -- 472
		local doorX = (____opt_0 and ____opt_0.doorX or p.ox + 445) / 100 -- 475
		local phase = p.phase -- 476
		local openF = clamp01(cue.tower.doorOpenFrac) -- 477
		local seq = cue.tower.seqElapsed -- 478
		if phase == "tower-wait" and not p.towerDoorOpen then -- 478
			local nearDoor = smoothstep(doorX - 0.9, doorX - 0.15, px) -- 482
			desTx = lerp((px + doorX) * 0.5, doorX + 0.08, nearDoor * 0.55) -- 483
			desTy = lerp(0.76, 0.64, nearDoor) -- 484
			desTz = lerp(0, -0.05, nearDoor) -- 485
			desEx = desTx -- 486
			desEy = lerp(1.42, 1.08, nearDoor) -- 487
			desEz = lerp(3.85, 3.1, nearDoor) -- 488
			smoothRate = 4.8 -- 489
			breathAmp = 0 -- 490
			self.activeShotName = "tower-porch" -- 491
		elseif phase == "tower-knock" then -- 491
			desTx = doorX - 0.02 -- 494
			desTy = 0.48 -- 495
			desTz = -0.02 -- 496
			desEx = doorX - 0.78 -- 497
			desEy = 0.84 -- 498
			desEz = 1.68 -- 499
			smoothRate = 5.4 -- 500
			breathAmp = 0.004 -- 501
			self.activeShotName = "tower-knock-ots" -- 502
		elseif phase == "tower-enter" then -- 502
			local across = smoothstep(doorX - 0.1, doorX + 1.15, px) -- 505
			local sweep = math.max(openF * 0.55, across) -- 506
			desTx = lerp(doorX + 0.35, ox + 5.72, sweep) -- 507
			desTy = lerp(0.58, 0.64, sweep) -- 508
			desTz = lerp(-0.08, -0.14, sweep) -- 509
			desEx = lerp(doorX - 0.72, ox + 5.42, sweep) -- 510
			desEy = lerp(1.04, 1.32, sweep) -- 511
			desEz = lerp(2.15, 3.1, sweep) -- 512
			smoothRate = 3.8 -- 513
			self.activeShotName = "tower-enter" -- 514
		elseif phase == "tower-desk" then -- 514
			local holdF = clamp01(p.deskHold / 36) -- 517
			desTx = lerp(ox + 5.95, ox + 6.02, holdF) -- 518
			desTy = lerp(0.54, 0.44, holdF) -- 519
			desTz = lerp(-0.06, -0.02, holdF) -- 520
			desEx = lerp(ox + 5.62, ox + 5.76, holdF) -- 521
			desEy = lerp(1.06, 0.96, holdF) -- 522
			desEz = lerp(2.45, 1.78, holdF) -- 523
			smoothRate = 4.2 -- 524
			self.activeShotName = "tower-desk" -- 525
		elseif phase == "tower-given" or phase == "tower-end" then -- 525
			local diveT = smoothstep(0.6, 2.25, seq) -- 531
			local bowlPan = smoothstep(4.25, 5.1, seq) -- 532
			local windowTilt = smoothstep(5.15, 7.25, seq) -- 533
			local ax = ox + 5.76 -- 536
			local ay = 0.96 -- 536
			local az = 1.78 -- 536
			local atx = ox + 6.02 -- 537
			local aty = 0.44 -- 537
			local atz = -0.02 -- 537
			local bx = ox + 6.02 + bowlPan * 0.14 -- 540
			local by = 0.88 -- 541
			local bz = 0.46 -- 542
			local btx = ox + 6.02 + bowlPan * 0.08 -- 543
			local bty = 0.34 -- 544
			local btz = -0.03 -- 545
			local cx = ox + 5.44 -- 548
			local cy = 0.78 -- 549
			local cz = 1.54 -- 550
			local ctx = ox + 6.3 -- 551
			local cty = 0.78 -- 552
			local ctz = -0.66 -- 553
			local midEx = lerp(ax, bx, diveT) -- 555
			local midEy = lerp(ay, by, diveT) -- 556
			local midEz = lerp(az, bz, diveT) -- 557
			local midTx = lerp(atx, btx, diveT) -- 558
			local midTy = lerp(aty, bty, diveT) -- 559
			local midTz = lerp(atz, btz, diveT) -- 560
			desEx = lerp(midEx, cx, windowTilt) -- 562
			desEy = lerp(midEy, cy, windowTilt) -- 563
			desEz = lerp(midEz, cz, windowTilt) -- 564
			desTx = lerp(midTx, ctx, windowTilt) -- 565
			desTy = lerp(midTy, cty, windowTilt) -- 566
			desTz = lerp(midTz, ctz, windowTilt) -- 567
			smoothRate = 3 -- 569
			breathAmp = 0.003 -- 570
			self.activeShotName = windowTilt > 0.25 and "tower-west-window" or (diveT > 0.25 and "tower-desk-write" or "tower-handover") -- 571
		end -- 571
	elseif roomKey == "gate" or roomKey == "city_night" then -- 571
		local ____opt_6 = p.room.story -- 571
		local ____opt_4 = ____opt_6 and ____opt_6.gate -- 571
		local doorX = (____opt_4 and ____opt_4.doorX or p.ox + 860) / 100 -- 577
		local m = clamp01(cue.gate.effectiveMorph) -- 578
		local tick = cue.gate.countTick -- 579
		if p.phase == "gate-walk" then -- 579
			desTx = math.max(doorX + 0.75, px + 0.55) -- 583
			desTy = 0.78 -- 584
			desTz = pz * 0.35 -- 585
			desEx = desTx - 0.25 -- 586
			desEy = 1.56 -- 587
			desEz = 4.05 / gateDistComp -- 588
			smoothRate = 3.4 -- 589
			self.activeShotName = "gate-walk" -- 590
		else -- 590
			local reveal = smoothstep(0, 1, m) -- 592
			local earPush = p.phase == "gate-count" and smoothstep(1020, 1140, tick) * (1 - smoothstep(1320, GATE_COUNT_END, tick)) or 0 -- 593
			local reunionLift = clamp01(cue.gate.reunionPixelReturn) -- 596
			local flatDist = 6.8 / gateDistComp -- 599
			local deepDist = 3.85 / gateDistComp -- 600
			desTx = lerp(doorX + 0.52, doorX + 1.08, reveal) - earPush * 0.42 - reunionLift * 0.35 -- 602
			desTy = lerp(0.76, 0.72, reveal) - earPush * 0.14 + reunionLift * 0.22 -- 603
			desTz = lerp(0, -0.22, reveal) + earPush * 0.14 -- 604
			desEx = lerp(doorX + 0.52, doorX + 0.22, reveal) - earPush * 0.22 -- 606
			desEy = lerp(0.92, 1.38, reveal) - earPush * 0.36 + reunionLift * 0.16 -- 607
			desEz = lerp(flatDist, deepDist, reveal) - earPush * 1.15 + reunionLift * 1.85 -- 608
			smoothRate = p.phase == "gate-count" and 3.2 or 4.5 -- 610
			breathAmp = (1 - reunionLift) * 0.008 -- 611
			self.activeShotName = earPush > 0.25 and "gate-ear-listen" or "gate-24s-morph" -- 612
		end -- 612
	end -- 612
	local dxPx = vp.stageX + w * 0.5 - self.fullW * 0.5 -- 620
	local dyPx = vp.stageY + h * 0.5 - self.fullH * 0.5 -- 621
	local uOff = dxPx / math.max(1, self.focal) -- 622
	local vOff = dyPx / math.max(1, self.focal) -- 623
	local tiltNorm = math.sqrt(1 + uOff * uOff + vOff * vOff) -- 624
	local rayScale = viewScale * tiltNorm -- 625
	local baseEyeY = desEy -- 626
	if math.abs(rayScale - 1) > 0.0001 then -- 626
		desEx = desTx + (desEx - desTx) * rayScale -- 628
		desEy = desTy + (desEy - desTy) * rayScale -- 629
		desEz = desTz + (desEz - desTz) * rayScale -- 630
		local minEyeY = math.min(baseEyeY, 0.24) -- 632
		if desEy < minEyeY then -- 632
			desEy = minEyeY -- 634
		end -- 634
	end -- 634
	if math.abs(uOff) > 0.00001 or math.abs(vOff) > 0.00001 then -- 634
		local vx = desTx - desEx -- 639
		local vy = desTy - desEy -- 640
		local vz = desTz - desEz -- 641
		local distLen = math.max( -- 642
			0.1, -- 642
			math.sqrt(vx * vx + vy * vy + vz * vz) -- 642
		) -- 642
		local f0x = vx / distLen -- 643
		local f0y = vy / distLen -- 644
		local f0z = vz / distLen -- 645
		local hLen = math.sqrt(f0x * f0x + f0z * f0z) -- 646
		local h0x = hLen < 0.0001 and 0 or f0x / hLen -- 647
		local h0z = hLen < 0.0001 and -1 or f0z / hLen -- 648
		local r0x = -h0z -- 649
		local r0z = h0x -- 650
		local vNorm = math.sqrt(1 + vOff * vOff) -- 652
		local sinP0 = clamp(f0y, -0.98, 0.98) -- 653
		local rhs = clamp(sinP0 * tiltNorm / vNorm, -0.98, 0.98) -- 654
		local phiP = math.asin(rhs) - math.atan(vOff) -- 655
		local cosP = math.cos(phiP) -- 656
		local sinP = math.sin(phiP) -- 657
		local aCoef = cosP - vOff * sinP -- 659
		local bCoef = uOff -- 660
		local abLen = math.max( -- 661
			0.0001, -- 661
			math.sqrt(aCoef * aCoef + bCoef * bCoef) -- 661
		) -- 661
		local hpx = (aCoef * h0x - bCoef * r0x) / abLen -- 662
		local hpz = (aCoef * h0z - bCoef * r0z) / abLen -- 663
		desTx = desEx + cosP * hpx * distLen -- 665
		desTy = desEy + sinP * distLen -- 666
		desTz = desEz + cosP * hpz * distLen -- 667
	end -- 667
	local viewChanged = w ~= self.lastViewW or h ~= self.lastViewH or vp.stageX ~= self.lastStageX or vp.stageY ~= self.lastStageY or self.fullW ~= self.lastFullW or self.fullH ~= self.lastFullH -- 672
	local seamlessGateHandoff = self.initialized and not viewChanged and self.lastRoom == "city_night" and roomKey == "xiaoman_journey" and px < 3.6 -- 678
	local roomChanged = not self.initialized or self.lastRoom ~= roomKey and not seamlessGateHandoff or viewChanged -- 683
	if seamlessGateHandoff then -- 683
		local shiftX = (6540 - XIAOMAN_WORLD.gateDoorX) / 100 -- 685
		self.eyeX = self.eyeX - shiftX -- 686
		self.targetX = self.targetX - shiftX -- 687
		self.lastRoom = roomKey -- 688
	end -- 688
	if roomChanged then -- 688
		self.eyeX = desEx -- 691
		self.eyeY = desEy -- 692
		self.eyeZ = desEz -- 693
		self.targetX = desTx -- 694
		self.targetY = desTy -- 695
		self.targetZ = desTz -- 696
		self.initialized = true -- 697
		self.lastRoom = roomKey -- 698
		self.lastViewW = w -- 699
		self.lastViewH = h -- 700
		self.lastStageX = vp.stageX -- 701
		self.lastStageY = vp.stageY -- 702
		self.lastFullW = self.fullW -- 703
		self.lastFullH = self.fullH -- 704
	elseif not paused then -- 704
		local alpha = 1 - math.exp(-smoothRate * safeDt) -- 706
		self.eyeX = lerp(self.eyeX, desEx, alpha) -- 707
		self.eyeY = lerp(self.eyeY, desEy, alpha) -- 708
		self.eyeZ = lerp(self.eyeZ, desEz, alpha) -- 709
		self.targetX = lerp(self.targetX, desTx, alpha) -- 710
		self.targetY = lerp(self.targetY, desTy, alpha) -- 711
		self.targetZ = lerp(self.targetZ, desTz, alpha) -- 712
	end -- 712
	local activeBreath = (paused or p.aimHold > 0) and 0 or breathAmp -- 716
	local shakeMag = self.shakeTrauma * self.shakeTrauma * 0.045 -- 717
	local sx = (shakeMag > 0.0001 and math.sin(self.time * 57) * shakeMag or 0) + math.sin(self.time * 0.95) * activeBreath -- 718
	local sy = (shakeMag > 0.0001 and math.cos(self.time * 63) * shakeMag * 0.8 or 0) + math.cos(self.time * 1.35) * activeBreath * 0.7 -- 720
	local finalEx = self.eyeX + sx -- 723
	local finalEy = self.eyeY + sy -- 724
	local finalEz = self.eyeZ -- 725
	local finalTx = self.targetX + sx -- 726
	local finalTy = self.targetY + sy * 0.65 -- 727
	local finalTz = self.targetZ -- 728
	local fx = finalTx - finalEx -- 731
	local fy = finalTy - finalEy -- 732
	local fz = finalTz - finalEz -- 733
	local fl = math.max( -- 734
		0.0001, -- 734
		math.sqrt(fx * fx + fy * fy + fz * fz) -- 734
	) -- 734
	fx = fx / fl -- 735
	fy = fy / fl -- 736
	fz = fz / fl -- 737
	local rx = -fz -- 740
	local ry = 0 -- 741
	local rz = fx -- 742
	local rl = math.sqrt(rx * rx + rz * rz) -- 743
	if rl < 0.0001 then -- 743
		rx = 1 -- 745
		ry = 0 -- 746
		rz = 0 -- 747
	else -- 747
		rx = rx / rl -- 749
		rz = rz / rl -- 750
	end -- 750
	local ux = ry * fz - rz * fy -- 754
	local uy = rz * fx - rx * fz -- 755
	local uz = rx * fy - ry * fx -- 756
	self.fwdX = fx -- 758
	self.fwdY = fy -- 759
	self.fwdZ = fz -- 760
	self.rightX = rx -- 761
	self.rightY = ry -- 762
	self.rightZ = rz -- 763
	self.upX = ux -- 764
	self.upY = uy -- 765
	self.upZ = uz -- 766
	self.appliedEyeX = finalEx -- 769
	self.appliedEyeY = finalEy -- 770
	self.appliedEyeZ = finalEz -- 771
	self.camera:lookAt( -- 773
		Vec3(finalEx, finalEy, finalEz), -- 773
		Vec3(finalTx, finalTy, finalTz) -- 773
	) -- 773
end -- 136
function Xiaoman3DCamera.prototype.worldToScreen(self, x, y, depth) -- 780
	if depth == nil then -- 780
		depth = 0 -- 780
	end -- 780
	local dx = x / 100 - self.appliedEyeX -- 781
	local dy = y / 100 - self.appliedEyeY -- 782
	local dz = -depth / 100 - self.appliedEyeZ -- 783
	local zCam = math.max(0.05, dx * self.fwdX + dy * self.fwdY + dz * self.fwdZ) -- 784
	local xCam = dx * self.rightX + dy * self.rightY + dz * self.rightZ -- 785
	local yCam = dx * self.upX + dy * self.upY + dz * self.upZ -- 786
	return {x = self.fullW / 2 + xCam * self.focal / zCam - self.stageX, y = self.fullH / 2 + yCam * self.focal / zCam - self.stageY} -- 787
end -- 780
function Xiaoman3DCamera.prototype.worldToScreenEx(self, x, y, depth) -- 793
	if depth == nil then -- 793
		depth = 0 -- 793
	end -- 793
	local dx = x / 100 - self.appliedEyeX -- 794
	local dy = y / 100 - self.appliedEyeY -- 795
	local dz = -depth / 100 - self.appliedEyeZ -- 796
	local rawZ = dx * self.fwdX + dy * self.fwdY + dz * self.fwdZ -- 797
	local inFront = rawZ > 0.05 -- 798
	local zCam = math.max(0.05, rawZ) -- 799
	local xCam = dx * self.rightX + dy * self.rightY + dz * self.rightZ -- 800
	local yCam = dx * self.upX + dy * self.upY + dz * self.upZ -- 801
	local sx = self.fullW / 2 + xCam * self.focal / zCam - self.stageX -- 802
	local sy = self.fullH / 2 + yCam * self.focal / zCam - self.stageY -- 803
	local dirX = inFront and sx - (self.lastViewW > 0 and self.lastViewW or self.fullW) * 0.5 or xCam -- 804
	local dirY = inFront and sy - (self.lastViewH > 0 and self.lastViewH or self.fullH) * 0.5 or yCam -- 805
	if math.abs(dirX) < 0.0001 and math.abs(dirY) < 0.0001 then -- 805
		dirX = 0 -- 807
		dirY = -1 -- 808
	end -- 808
	return { -- 810
		x = sx, -- 810
		y = sy, -- 810
		inFront = inFront, -- 810
		dirX = dirX, -- 810
		dirY = dirY -- 810
	} -- 810
end -- 793
function Xiaoman3DCamera.prototype.screenToWorld(self, x, y, depth) -- 813
	if depth == nil then -- 813
		depth = 0 -- 813
	end -- 813
	local u = (x + self.stageX - self.fullW / 2) / self.focal -- 814
	local v = (y + self.stageY - self.fullH / 2) / self.focal -- 815
	local dirX = self.fwdX + u * self.rightX + v * self.upX -- 816
	local dirY = self.fwdY + u * self.rightY + v * self.upY -- 817
	local dirZ = self.fwdZ + u * self.rightZ + v * self.upZ -- 818
	local z = -depth / 100 -- 819
	local denom = math.abs(dirZ) < 0.000001 and -0.000001 or dirZ -- 820
	local t = (z - self.appliedEyeZ) / denom -- 821
	return {x = (self.appliedEyeX + dirX * t) * 100, y = (self.appliedEyeY + dirY * t) * 100} -- 822
end -- 813
return ____exports -- 813