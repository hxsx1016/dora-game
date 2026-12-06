-- [ts]: camera3d.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 11
local Camera3D = ____Dora.Camera3D -- 11
local Vec3 = ____Dora.Vec3 -- 11
local View = ____Dora.View -- 11
local ____depth = require("Script.watch.depth") -- 13
local U2M = ____depth.U2M -- 13
local UNITS_PER_METER = ____depth.UNITS_PER_METER -- 13
local BASE_FOV_DEG = 45 -- 18
local function clamp(v, lo, hi) -- 20
	if v < lo then -- 20
		return lo -- 21
	end -- 21
	if v > hi then -- 21
		return hi -- 22
	end -- 22
	return v -- 23
end -- 20
local function clamp01(v) -- 26
	return clamp(v, 0, 1) -- 27
end -- 26
local function smoothstep(e0, e1, x) -- 30
	local t = clamp01((x - e0) / math.max(0.0001, e1 - e0)) -- 31
	return t * t * (3 - 2 * t) -- 32
end -- 30
local function lerp(a, b, t) -- 35
	return a + (b - a) * t -- 36
end -- 35
____exports.UniversalCamera3D = __TS__Class() -- 39
local UniversalCamera3D = ____exports.UniversalCamera3D -- 39
UniversalCamera3D.name = "UniversalCamera3D" -- 39
function UniversalCamera3D.prototype.____constructor(self, name) -- 81
	if name == nil then -- 81
		name = "watch-3d-camera" -- 81
	end -- 81
	self.eyeX = 0 -- 42
	self.eyeY = 2.4 -- 43
	self.eyeZ = 8.2 -- 44
	self.targetX = 0 -- 45
	self.targetY = 1.2 -- 46
	self.targetZ = 0 -- 47
	self.appliedEyeX = 0 -- 49
	self.appliedEyeY = 2.4 -- 50
	self.appliedEyeZ = 8.2 -- 51
	self.initialized = false -- 53
	self.lastRoom = "" -- 54
	self.lastViewW = 0 -- 55
	self.lastViewH = 0 -- 56
	self.lastStageX = -1 -- 57
	self.lastStageY = -1 -- 58
	self.lastFullW = 0 -- 59
	self.lastFullH = 0 -- 60
	self.time = 0 -- 61
	self.shakeTrauma = 0 -- 62
	self.fwdX = 0 -- 64
	self.fwdY = 0 -- 65
	self.fwdZ = -1 -- 66
	self.rightX = 1 -- 67
	self.rightY = 0 -- 68
	self.rightZ = 0 -- 69
	self.upX = 0 -- 70
	self.upY = 1 -- 71
	self.upZ = 0 -- 72
	self.focal = 1 -- 74
	self.stageX = 0 -- 75
	self.stageY = 0 -- 76
	self.fullW = 1280 -- 77
	self.fullH = 720 -- 78
	self.activeShotName = "follow" -- 79
	self.camera = Camera3D(name) -- 82
end -- 81
function UniversalCamera3D.prototype.reset(self) -- 85
	self.initialized = false -- 86
	self.lastRoom = "" -- 87
	self.shakeTrauma = 0 -- 88
	View.fieldOfView = BASE_FOV_DEG -- 89
end -- 85
function UniversalCamera3D.prototype.addShake(self, amount) -- 92
	self.shakeTrauma = math.min(1, self.shakeTrauma + amount) -- 93
end -- 92
function UniversalCamera3D.prototype.getEye(self) -- 96
	return {x = self.appliedEyeX, y = self.appliedEyeY, z = self.appliedEyeZ} -- 97
end -- 96
function UniversalCamera3D.prototype.getTarget(self) -- 100
	return {x = self.targetX, y = self.targetY, z = self.targetZ} -- 101
end -- 100
function UniversalCamera3D.prototype.getShotName(self) -- 104
	return self.activeShotName -- 105
end -- 104
function UniversalCamera3D.prototype.updateTitle(self, dt, w, h, vp) -- 109
	local safeDt = math.min( -- 110
		0.05, -- 110
		math.max(0, dt) -- 110
	) -- 110
	self.time = self.time + safeDt -- 111
	self.activeShotName = "title-diorama" -- 112
	View.fieldOfView = 42 -- 113
	local swayX = math.sin(self.time * 0.19) * 0.85 -- 115
	local swayY = math.cos(self.time * 0.14) * 0.16 -- 116
	local desEx = -0.6 + swayX -- 117
	local desEy = 3.25 + swayY -- 118
	local desEz = 9.4 -- 119
	local desTx = 1.6 + swayX * 0.35 -- 120
	local desTy = 2.05 -- 121
	local desTz = -4.5 -- 122
	self:applyPose( -- 124
		desEx, -- 124
		desEy, -- 124
		desEz, -- 124
		desTx, -- 124
		desTy, -- 124
		desTz, -- 124
		w, -- 124
		h, -- 124
		vp, -- 124
		"title", -- 124
		true, -- 124
		3, -- 124
		safeDt, -- 124
		0, -- 124
		0, -- 124
		0 -- 124
	) -- 124
end -- 109
function UniversalCamera3D.prototype.updatePlay(self, p, cam, dt, w, h, vp, cue) -- 128
	local paused = p.paused or dt <= 0 -- 137
	local safeDt = paused and 0 or math.min(0.05, dt) -- 138
	if not paused then -- 138
		self.time = self.time + safeDt -- 140
		self.shakeTrauma = math.max(0, self.shakeTrauma - safeDt * 2.8) -- 141
	end -- 141
	local kick = cam:getKick() -- 144
	local desiredFov = clamp(BASE_FOV_DEG - kick.fov - (p.reloadOpen and 2.4 or 0), 36, 52) -- 145
	View.fieldOfView = desiredFov -- 146
	local stageAspect = w / math.max(1, h) -- 148
	local aspectComp = stageAspect < 16 / 9 and clamp(stageAspect / (16 / 9), 0.82, 1) or 1 -- 149
	local roomKey = p.room.key -- 151
	local ox = p.ox * U2M -- 152
	local px = p.player.x * U2M -- 153
	local py = p.player.y * U2M -- 154
	local pz = -p.player.depth * U2M -- 155
	local baseDist = 8.4 -- 158
	local riseRatio = 0.28 -- 159
	local baseTargetY = 1.48 -- 160
	if roomKey == "village" then -- 160
		baseDist = 7.4 -- 162
		riseRatio = 0.22 -- 163
		baseTargetY = 1.18 -- 164
	elseif roomKey == "tower" then -- 164
		baseDist = 7.6 -- 166
		riseRatio = 0.22 -- 167
		baseTargetY = 1.38 -- 168
	elseif roomKey == "outside" or roomKey == "forest" then -- 168
		baseDist = 8 -- 170
		riseRatio = 0.26 -- 171
		baseTargetY = 1.36 -- 172
	elseif roomKey == "museum" then -- 172
		baseDist = 7.8 -- 174
		riseRatio = 0.16 -- 175
		baseTargetY = 1.55 -- 176
	elseif roomKey == "city_night" or roomKey == "north_road" or roomKey == "tutorial" then -- 176
		baseDist = 9 -- 178
		riseRatio = 0.3 -- 179
		baseTargetY = 1.56 -- 180
	end -- 180
	if roomKey == "outside" then -- 180
		local lowerArchZone = (1 - smoothstep(0.55, 1.35, py)) * smoothstep(ox + 3.5, ox + 4.7, px) * (1 - smoothstep(ox + 7.4, ox + 8.6, px)) -- 184
		local onUpper = smoothstep(0.65, 1.55, py) -- 187
		riseRatio = lerp( -- 188
			lerp(0.25, 0.15, lowerArchZone), -- 188
			0.28, -- 188
			onUpper -- 188
		) -- 188
		baseTargetY = lerp( -- 189
			lerp(1.36, 1.05, lowerArchZone), -- 189
			1.46, -- 189
			onUpper -- 189
		) -- 189
	elseif roomKey == "forest" and p.player.crouch then -- 189
		local burrowZone = smoothstep(ox + 4.6, ox + 5.6, px) * (1 - smoothstep(ox + 7.4, ox + 8.4, px)) -- 191
		riseRatio = lerp(0.26, 0.16, burrowZone) -- 192
		baseTargetY = lerp(1.36, 1.02, burrowZone) -- 193
	end -- 193
	local baseDistScaled = baseDist / (math.max(0.55, cam.zoom) * aspectComp) -- 196
	local baseRise = baseDistScaled * riseRatio -- 197
	local desTx = cam.x * U2M -- 199
	local desTy = baseTargetY + (cam.y - 84) * U2M * 0.48 -- 200
	local desTz = pz * 0.18 -- 201
	local desEx = desTx -- 202
	local desEy = desTy + baseRise -- 203
	local desEz = desTz + baseDistScaled -- 204
	local smoothRate = 6.4 -- 205
	local breathAmp = 0.014 -- 206
	self.activeShotName = "follow" -- 207
	if roomKey == "city_night" then -- 207
		local ____opt_0 = p.room.story -- 207
		local gateStory = ____opt_0 and ____opt_0.gate -- 211
		local doorX = gateStory ~= nil and gateStory.doorX * U2M or 125.77 -- 212
		if p.phase == "prologue-escape" or p.phase == "prologue-hide" then -- 212
			desTx = px + 0.4 -- 214
			desTy = 1.02 -- 215
			desEx = desTx - 0.35 -- 216
			desEy = 1.95 -- 217
			desEz = 5.4 / aspectComp -- 218
			smoothRate = 5.2 -- 219
			self.activeShotName = "prologue-escape" -- 220
		elseif p.phase == "prologue-give" then -- 220
			desTx = ox + 4.15 -- 222
			desTy = 0.96 -- 223
			desTz = -0.1 -- 224
			desEx = ox + 3.6 -- 225
			desEy = 1.58 -- 226
			desEz = 3.9 / aspectComp -- 227
			smoothRate = 4.2 -- 228
			breathAmp = 0.004 -- 229
			self.activeShotName = "prologue-give" -- 230
		elseif p.phase == "gate-hold" then -- 230
			desTx = lerp(px, doorX - 3, 0.35) -- 232
			desTy = 1.95 -- 233
			desEx = desTx -- 234
			desEy = 4.65 -- 235
			desEz = 11.2 / aspectComp -- 236
			smoothRate = 4 -- 237
			self.activeShotName = "gate-hold-wide" -- 238
		elseif p.phase == "gate-farewell" then -- 238
			desTx = doorX + 0.25 -- 240
			desTy = 1.25 -- 241
			desEx = doorX + 0.95 -- 242
			desEy = 1.78 -- 243
			desEz = 4.6 / aspectComp -- 244
			smoothRate = 4 -- 245
			self.activeShotName = "gate-farewell" -- 246
		elseif cue.gate.active then -- 246
			local reveal = smoothstep(0, 1, cue.gate.effectiveMorph) -- 248
			local earPush = cue.gate.listeningDoor and 1 or smoothstep(0.68, 0.88, reveal) * (1 - smoothstep(0.95, 1, reveal)) -- 249
			local reunionLift = smoothstep(0.05, 0.95, cue.gate.reunionProgress) -- 252
			desTx = lerp(doorX + 1.2, doorX + 0.55, reveal) - earPush * 0.22 -- 254
			desTy = lerp(1.22, 1.48, reveal) - earPush * 0.16 + reunionLift * 0.35 -- 255
			desTz = lerp(0, -0.35, reveal) + earPush * 0.22 -- 256
			desEx = lerp(doorX + 0.85, doorX + 0.3, reveal) - earPush * 0.4 -- 258
			desEy = lerp(1.95, 2.55, reveal) - earPush * 0.62 + reunionLift * 0.3 -- 259
			desEz = lerp(7.8, 6.2, reveal) / math.max(0.92, aspectComp) - earPush * 1.45 + reunionLift * 1.6 -- 260
			smoothRate = 3.6 -- 261
			breathAmp = (1 - reunionLift) * 0.012 -- 262
			self.activeShotName = earPush > 0.3 and "gate-ear-listen" or "gate-count-3d" -- 263
		end -- 263
	elseif roomKey == "north_road" then -- 263
		if p.craftBench.active then -- 263
			local bx = ox + 50.38 -- 267
			desTx = bx -- 268
			desTy = 1.26 -- 269
			desTz = -0.35 -- 270
			desEx = bx - 0.85 -- 271
			desEy = 2.35 -- 272
			desEz = 4.2 / aspectComp -- 273
			smoothRate = 4.2 -- 274
			breathAmp = 0.004 -- 275
			self.activeShotName = "north-craft-bench" -- 276
		elseif p.player.x >= p.ox + 4850 then -- 276
			desTy = 2.15 -- 279
			desEy = 3.85 -- 280
			desEz = 10.6 / aspectComp -- 281
			smoothRate = 3.2 -- 282
			self.activeShotName = "north-cliff-dawn" -- 283
		end -- 283
	elseif roomKey == "outside" then -- 283
		local mem = clamp01(cue.outside.clothMemoryT) -- 286
		if mem > 0.01 then -- 286
			local memW = math.sin(mem * math.pi) -- 288
			local clothX = p.cartAxle * U2M - 0.52 -- 289
			local clothY = (p.room.cart.baseY + 26) * U2M -- 290
			desTx = lerp(desTx, clothX, memW * 0.48) -- 291
			desTy = lerp(desTy, clothY + 0.28, memW * 0.42) -- 292
			desEx = lerp(desEx, clothX - 0.65, memW * 0.42) -- 293
			desEy = lerp(desEy, clothY + 1.05, memW * 0.42) -- 294
			desEz = lerp(desEz, 5.1 / aspectComp, memW * 0.45) -- 295
			self.activeShotName = "outside-cloth" -- 296
		elseif cue.outside.latchOpenT > 0.01 and cue.outside.latchOpenT < 1 then -- 296
			local lw = math.sin(cue.outside.latchOpenT * math.pi) -- 298
			desTx = lerp(desTx, ox + 6.15, lw * 0.45) -- 299
			desTy = lerp(desTy, 0.98, lw * 0.38) -- 300
			desEy = lerp(desEy, 2.25, lw * 0.45) -- 301
			desEz = lerp(desEz, 6.6 / aspectComp, lw * 0.28) -- 302
			self.activeShotName = "outside-latch" -- 303
		end -- 303
	elseif roomKey == "village" then -- 303
		local underTable = p.player.crouch and p.player.x >= p.ox + 286 and p.player.x <= p.ox + 432 -- 306
		breathAmp = 0 -- 307
		if underTable then -- 307
			local lookAhead = p.scavX > p.player.x and 0.85 or -0.45 -- 309
			desTx = px + lookAhead -- 310
			desTy = 0.72 -- 311
			desTz = lerp(pz, -0.1, 0.45) -- 312
			desEx = desTx -- 313
			desEy = 1.08 -- 314
			desEz = 5.6 / aspectComp -- 315
			smoothRate = 4.6 -- 316
			self.activeShotName = "village-undertable" -- 317
		elseif p.hasBottle and p.aimHold > 0 then -- 317
			desEx = desTx -- 319
			smoothRate = 6 -- 320
			self.activeShotName = "village-aim" -- 321
		end -- 321
	elseif roomKey == "forest" then -- 321
		local creekSpot = smoothstep(p.ox + 1140, p.ox + 1235, p.player.x) * (1 - smoothstep(p.ox + 1280, p.ox + 1350, p.player.x)) -- 324
		local bankReveal = smoothstep(p.ox + 1300, p.ox + 1465, p.player.x) -- 326
		if bankReveal > 0.02 then -- 326
			local revealDist = 8.8 / aspectComp -- 328
			desTx = lerp(desTx, ox + 27.6, bankReveal * 0.72) -- 329
			desTy = lerp(desTy, 2.85, bankReveal * 0.82) -- 330
			desTz = lerp(desTz, -1.8, bankReveal * 0.65) -- 331
			desEx = lerp(desEx, ox + 25.1, bankReveal * 0.7) -- 332
			desEy = lerp(desEy, 1.48, bankReveal * 0.75) -- 333
			desEz = lerp(desEz, revealDist, bankReveal * 0.72) -- 334
			smoothRate = 3.2 -- 335
			self.activeShotName = "forest-tower-reveal" -- 336
		elseif creekSpot > 0.02 then -- 336
			desTx = lerp(desTx, ox + 24.4, creekSpot * 0.42) -- 338
			desTy = lerp(desTy, 0.92, creekSpot * 0.46) -- 339
			desEy = lerp(desEy, 2.25, creekSpot * 0.36) -- 340
			smoothRate = 4.4 -- 341
			self.activeShotName = "forest-creek" -- 342
		end -- 342
	elseif roomKey == "tower" then -- 342
		local porchX = ox + 8.62 -- 345
		local deskX = ox + 11.63 -- 346
		local deskY = 0.65 -- 347
		local seq = cue.tower.seqElapsed -- 348
		local isReunion = cue.tower.route == "soldier" -- 349
		if p.phase == "tower-wait" then -- 349
			local nearDoor = smoothstep(ox + 6.5, ox + 8.1, px) -- 352
			desTx = lerp(desTx, porchX - 0.15, nearDoor * 0.55) -- 353
			desTy = lerp(desTy, 1.48, nearDoor * 0.5) -- 354
			desEx = lerp(desEx, porchX - 1.55, nearDoor * 0.45) -- 355
			desEy = lerp(desEy, 2.38, nearDoor * 0.45) -- 356
			desEz = lerp(desEz, 7.1 / aspectComp, nearDoor * 0.45) -- 357
			smoothRate = 4.5 -- 358
			self.activeShotName = "tower-porch" -- 359
		elseif p.phase == "tower-knock" or p.phase == "tower-enter" and cue.tower.doorOpenFrac < 0.75 then -- 359
			desTx = porchX + 0.15 -- 361
			desTy = 1.42 -- 362
			desTz = -0.15 -- 363
			desEx = porchX - 2.35 -- 364
			desEy = 1.98 -- 365
			desEz = 4.8 / aspectComp -- 366
			smoothRate = 4.2 -- 367
			breathAmp = 0.008 -- 368
			self.activeShotName = "tower-knock-ots" -- 369
		elseif p.phase == "tower-enter" then -- 369
			local tIn = smoothstep(ox + 8.5, ox + 10.6, px) -- 371
			desTx = lerp(porchX + 1, deskX - 0.35, tIn) -- 372
			desTy = 1.42 -- 373
			desTz = -0.25 -- 374
			desEx = lerp(porchX - 0.9, deskX - 0.95, tIn) -- 375
			desEy = 2.32 -- 376
			desEz = lerp(6.6, 5.7, tIn) / aspectComp -- 377
			smoothRate = 4.2 -- 378
			self.activeShotName = "tower-enter" -- 379
		elseif p.phase == "tower-desk" then -- 379
			desTx = deskX - 0.25 -- 381
			desTy = 1.24 -- 382
			desTz = -0.18 -- 383
			desEx = deskX - 0.7 -- 384
			desEy = 2.08 -- 385
			desEz = 4.65 / aspectComp -- 386
			smoothRate = 4.4 -- 387
			breathAmp = 0.006 -- 388
			self.activeShotName = "tower-desk" -- 389
		elseif p.phase == "tower-given" or p.phase == "tower-end" then -- 389
			local handoverT = smoothstep(0, 1.35, seq) -- 391
			local diveT = smoothstep(1.2, 2.25, seq) -- 392
			local pullBackT = smoothstep(4.6, 7.1, seq) -- 393
			local tx = lerp(deskX - 0.15, deskX - 0.02, diveT) -- 396
			local ty = lerp(1.18, deskY + 0.04, diveT) -- 397
			local tz = lerp(-0.18, 0.05, diveT) -- 398
			local ex = lerp(deskX - 0.55, deskX - 0.04, diveT) -- 399
			local ey = lerp(1.98, deskY + 1.48, diveT) -- 400
			local ez = lerp(4.45, 0.96, diveT) / aspectComp -- 401
			if pullBackT > 0.01 then -- 401
				if isReunion then -- 401
					tx = lerp(tx, deskX - 0.32, pullBackT) -- 406
					ty = lerp(ty, 1.36, pullBackT) -- 407
					tz = lerp(tz, -0.35, pullBackT) -- 408
					ex = lerp(ex, deskX - 1.05, pullBackT) -- 409
					ey = lerp(ey, 2.28, pullBackT) -- 410
					ez = lerp(ez, 4.95 / aspectComp, pullBackT) -- 411
				else -- 411
					tx = lerp(tx, deskX - 0.1, pullBackT) -- 414
					ty = lerp(ty, 1.56, pullBackT) -- 415
					tz = lerp(tz, -0.78, pullBackT) -- 416
					ex = lerp(ex, deskX + 0.38, pullBackT) -- 417
					ey = lerp(ey, 1.72, pullBackT) -- 418
					ez = lerp(ez, 4.35 / aspectComp, pullBackT) -- 419
				end -- 419
			end -- 419
			desTx = tx -- 422
			desTy = ty -- 423
			desTz = tz -- 424
			desEx = ex -- 425
			desEy = ey -- 426
			desEz = ez -- 427
			smoothRate = handoverT < 0.99 and 3.8 or 2.8 -- 428
			breathAmp = 0.004 -- 429
			self.activeShotName = pullBackT > 0.35 and (isReunion and "tower-reunion-dawn" or "tower-west-window") or (diveT > 0.45 and "tower-desk-write" or "tower-handover") -- 430
		end -- 430
	elseif roomKey == "museum" then -- 430
		local vitrineX = ox + 12.6 -- 435
		local windowX = ox + 22.8 -- 436
		if p.phase == "museum-lamp" or p.phase == "museum-return" or p.phase == "museum-done" then -- 436
			local lt = cue.museum.lampTurnT -- 438
			desTx = lerp( -- 439
				px + 1.2, -- 439
				windowX, -- 439
				smoothstep(0.1, 0.85, lt) -- 439
			) -- 439
			desTy = lerp(1.55, 2.1, lt) -- 440
			desTz = lerp(-0.3, -1.2, lt) -- 441
			desEx = lerp( -- 442
				px - 0.6, -- 442
				windowX - 3.6, -- 442
				smoothstep(0.1, 0.85, lt) -- 442
			) -- 442
			desEy = lerp(2.3, 2.15, lt) -- 443
			desEz = lerp(7.2, 6.4, lt) / aspectComp -- 444
			smoothRate = 2.8 -- 445
			breathAmp = 0.005 -- 446
			self.activeShotName = "museum-west-window" -- 447
		elseif math.abs(px - vitrineX) < 3.4 then -- 447
			desTx = lerp(desTx, vitrineX, 0.55) -- 449
			desTy = 1.48 -- 450
			desEz = 5.9 / aspectComp -- 451
			smoothRate = 3.8 -- 452
			self.activeShotName = "museum-vitrine" -- 453
		end -- 453
	end -- 453
	local kickWorldX = kick.x * 0.008 -- 457
	local kickWorldY = kick.y * 0.006 -- 458
	local activeBreath = (paused or p.aimHold > 0) and 0 or breathAmp -- 459
	self:applyPose( -- 460
		desEx, -- 461
		desEy, -- 461
		desEz, -- 461
		desTx, -- 461
		desTy, -- 461
		desTz, -- 461
		w, -- 462
		h, -- 462
		vp, -- 462
		roomKey, -- 462
		paused, -- 462
		smoothRate, -- 462
		safeDt, -- 462
		activeBreath, -- 463
		kickWorldX, -- 463
		kickWorldY -- 463
	) -- 463
end -- 128
function UniversalCamera3D.prototype.applyPose(self, desEx, desEy, desEz, desTx, desTy, desTz, w, h, vp, roomKey, paused, smoothRate, safeDt, activeBreath, kickWorldX, kickWorldY) -- 467
	self.fullW = vp.fullW > 0 and vp.fullW or View.size.width -- 474
	self.fullH = vp.fullH > 0 and vp.fullH or View.size.height -- 475
	self.stageX = vp.stageX -- 476
	self.stageY = vp.stageY -- 477
	self.focal = self.fullH / (2 * math.tan(View.fieldOfView * math.pi / 360)) -- 478
	local viewScale = self.fullH / math.max(1, h) -- 479
	local dxPx = vp.stageX + w * 0.5 - self.fullW * 0.5 -- 482
	local dyPx = vp.stageY + h * 0.5 - self.fullH * 0.5 -- 483
	local uOff = dxPx / math.max(1, self.focal) -- 484
	local vOff = dyPx / math.max(1, self.focal) -- 485
	local tiltNorm = math.sqrt(1 + uOff * uOff + vOff * vOff) -- 486
	local rayScale = viewScale * tiltNorm -- 487
	local baseEyeY = desEy -- 488
	if math.abs(rayScale - 1) > 0.0001 then -- 488
		desEx = desTx + (desEx - desTx) * rayScale -- 490
		desEy = desTy + (desEy - desTy) * rayScale -- 491
		desEz = desTz + (desEz - desTz) * rayScale -- 492
		local minEyeY = math.min(baseEyeY, 0.36) -- 493
		if desEy < minEyeY then -- 493
			desEy = minEyeY -- 495
		end -- 495
	end -- 495
	if math.abs(uOff) > 0.00001 or math.abs(vOff) > 0.00001 then -- 495
		local vx = desTx - desEx -- 500
		local vy = desTy - desEy -- 501
		local vz = desTz - desEz -- 502
		local distLen = math.max( -- 503
			0.1, -- 503
			math.sqrt(vx * vx + vy * vy + vz * vz) -- 503
		) -- 503
		local f0x = vx / distLen -- 504
		local f0y = vy / distLen -- 505
		local f0z = vz / distLen -- 506
		local hLen = math.sqrt(f0x * f0x + f0z * f0z) -- 507
		local h0x = hLen < 0.0001 and 0 or f0x / hLen -- 508
		local h0z = hLen < 0.0001 and -1 or f0z / hLen -- 509
		local r0x = -h0z -- 510
		local r0z = h0x -- 511
		local vNorm = math.sqrt(1 + vOff * vOff) -- 513
		local sinP0 = clamp(f0y, -0.98, 0.98) -- 514
		local rhs = clamp(sinP0 * tiltNorm / vNorm, -0.98, 0.98) -- 515
		local phiP = math.asin(rhs) - math.atan(vOff) -- 516
		local cosP = math.cos(phiP) -- 517
		local sinP = math.sin(phiP) -- 518
		local aCoef = cosP - vOff * sinP -- 520
		local bCoef = uOff -- 521
		local abLen = math.max( -- 522
			0.0001, -- 522
			math.sqrt(aCoef * aCoef + bCoef * bCoef) -- 522
		) -- 522
		local hpx = (aCoef * h0x - bCoef * r0x) / abLen -- 523
		local hpz = (aCoef * h0z - bCoef * r0z) / abLen -- 524
		desTx = desEx + cosP * hpx * distLen -- 526
		desTy = desEy + sinP * distLen -- 527
		desTz = desEz + cosP * hpz * distLen -- 528
	end -- 528
	local viewChanged = w ~= self.lastViewW or h ~= self.lastViewH or vp.stageX ~= self.lastStageX or vp.stageY ~= self.lastStageY or self.fullW ~= self.lastFullW or self.fullH ~= self.lastFullH -- 531
	local roomChanged = not self.initialized or self.lastRoom ~= roomKey or viewChanged -- 537
	if roomChanged then -- 537
		self.eyeX = desEx -- 540
		self.eyeY = desEy -- 541
		self.eyeZ = desEz -- 542
		self.targetX = desTx -- 543
		self.targetY = desTy -- 544
		self.targetZ = desTz -- 545
		self.initialized = true -- 546
		self.lastRoom = roomKey -- 547
		self.lastViewW = w -- 548
		self.lastViewH = h -- 549
		self.lastStageX = vp.stageX -- 550
		self.lastStageY = vp.stageY -- 551
		self.lastFullW = self.fullW -- 552
		self.lastFullH = self.fullH -- 553
	elseif not paused then -- 553
		local alpha = 1 - math.exp(-smoothRate * safeDt) -- 555
		self.eyeX = lerp(self.eyeX, desEx, alpha) -- 556
		self.eyeY = lerp(self.eyeY, desEy, alpha) -- 557
		self.eyeZ = lerp(self.eyeZ, desEz, alpha) -- 558
		self.targetX = lerp(self.targetX, desTx, alpha) -- 559
		self.targetY = lerp(self.targetY, desTy, alpha) -- 560
		self.targetZ = lerp(self.targetZ, desTz, alpha) -- 561
	end -- 561
	local shakeMag = self.shakeTrauma * self.shakeTrauma * 0.085 -- 564
	local sx = (shakeMag > 0.0001 and math.sin(self.time * 58) * shakeMag or 0) + math.sin(self.time * 0.95) * activeBreath + kickWorldX -- 565
	local sy = (shakeMag > 0.0001 and math.cos(self.time * 64) * shakeMag * 0.8 or 0) + math.cos(self.time * 1.35) * activeBreath * 0.7 + kickWorldY -- 567
	local finalEx = self.eyeX + sx -- 570
	local finalEy = self.eyeY + sy -- 571
	local finalEz = self.eyeZ -- 572
	local finalTx = self.targetX + sx -- 573
	local finalTy = self.targetY + sy * 0.7 -- 574
	local finalTz = self.targetZ -- 575
	local fx = finalTx - finalEx -- 578
	local fy = finalTy - finalEy -- 579
	local fz = finalTz - finalEz -- 580
	local fl = math.max( -- 581
		0.0001, -- 581
		math.sqrt(fx * fx + fy * fy + fz * fz) -- 581
	) -- 581
	fx = fx / fl -- 582
	fy = fy / fl -- 583
	fz = fz / fl -- 584
	local rx = -fz -- 586
	local ry = 0 -- 587
	local rz = fx -- 588
	local rl = math.sqrt(rx * rx + rz * rz) -- 589
	if rl < 0.0001 then -- 589
		rx = 1 -- 591
		ry = 0 -- 592
		rz = 0 -- 593
	else -- 593
		rx = rx / rl -- 595
		rz = rz / rl -- 596
	end -- 596
	local ux = ry * fz - rz * fy -- 599
	local uy = rz * fx - rx * fz -- 600
	local uz = rx * fy - ry * fx -- 601
	self.fwdX = fx -- 603
	self.fwdY = fy -- 604
	self.fwdZ = fz -- 605
	self.rightX = rx -- 606
	self.rightY = ry -- 607
	self.rightZ = rz -- 608
	self.upX = ux -- 609
	self.upY = uy -- 610
	self.upZ = uz -- 611
	self.appliedEyeX = finalEx -- 613
	self.appliedEyeY = finalEy -- 614
	self.appliedEyeZ = finalEz -- 615
	self.camera:lookAt( -- 617
		Vec3(finalEx, finalEy, finalEz), -- 617
		Vec3(finalTx, finalTy, finalTz) -- 617
	) -- 617
end -- 467
function UniversalCamera3D.prototype.worldToScreen(self, x, y, depth) -- 620
	if depth == nil then -- 620
		depth = 0 -- 620
	end -- 620
	local dx = x * U2M - self.appliedEyeX -- 621
	local dy = y * U2M - self.appliedEyeY -- 622
	local dz = -depth * U2M - self.appliedEyeZ -- 623
	local zCam = math.max(0.05, dx * self.fwdX + dy * self.fwdY + dz * self.fwdZ) -- 624
	local xCam = dx * self.rightX + dy * self.rightY + dz * self.rightZ -- 625
	local yCam = dx * self.upX + dy * self.upY + dz * self.upZ -- 626
	return {x = self.fullW * 0.5 + xCam * self.focal / zCam - self.stageX, y = self.fullH * 0.5 + yCam * self.focal / zCam - self.stageY} -- 627
end -- 620
function UniversalCamera3D.prototype.worldToScreenEx(self, x, y, depth) -- 633
	if depth == nil then -- 633
		depth = 0 -- 633
	end -- 633
	local dx = x * U2M - self.appliedEyeX -- 634
	local dy = y * U2M - self.appliedEyeY -- 635
	local dz = -depth * U2M - self.appliedEyeZ -- 636
	local rawZ = dx * self.fwdX + dy * self.fwdY + dz * self.fwdZ -- 637
	local inFront = rawZ > 0.05 -- 638
	local zCam = math.max(0.05, rawZ) -- 639
	local xCam = dx * self.rightX + dy * self.rightY + dz * self.rightZ -- 640
	local yCam = dx * self.upX + dy * self.upY + dz * self.upZ -- 641
	local sx = self.fullW * 0.5 + xCam * self.focal / zCam - self.stageX -- 642
	local sy = self.fullH * 0.5 + yCam * self.focal / zCam - self.stageY -- 643
	local dirX = inFront and sx - (self.lastViewW > 0 and self.lastViewW or self.fullW) * 0.5 or xCam -- 644
	local dirY = inFront and sy - (self.lastViewH > 0 and self.lastViewH or self.fullH) * 0.5 or yCam -- 645
	if math.abs(dirX) < 0.0001 and math.abs(dirY) < 0.0001 then -- 645
		dirX = 0 -- 647
		dirY = -1 -- 648
	end -- 648
	return { -- 650
		x = sx, -- 650
		y = sy, -- 650
		inFront = inFront, -- 650
		dirX = dirX, -- 650
		dirY = dirY -- 650
	} -- 650
end -- 633
function UniversalCamera3D.prototype.screenToWorld(self, sx, sy, depth) -- 653
	if depth == nil then -- 653
		depth = 0 -- 653
	end -- 653
	local u = (sx + self.stageX - self.fullW * 0.5) / self.focal -- 654
	local v = (sy + self.stageY - self.fullH * 0.5) / self.focal -- 655
	local dirX = self.fwdX + u * self.rightX + v * self.upX -- 656
	local dirY = self.fwdY + u * self.rightY + v * self.upY -- 657
	local dirZ = self.fwdZ + u * self.rightZ + v * self.upZ -- 658
	local z = -depth * U2M -- 659
	local denom = math.abs(dirZ) < 0.000001 and -0.000001 or dirZ -- 660
	local t = (z - self.appliedEyeZ) / denom -- 661
	return {x = (self.appliedEyeX + dirX * t) * UNITS_PER_METER, y = (self.appliedEyeY + dirY * t) * UNITS_PER_METER} -- 662
end -- 653
function UniversalCamera3D.prototype.screenRay3D(self, sx, sy) -- 669
	local u = (sx + self.stageX - self.fullW * 0.5) / self.focal -- 670
	local v = (sy + self.stageY - self.fullH * 0.5) / self.focal -- 671
	local gx = self.fwdX + u * self.rightX + v * self.upX -- 672
	local gy = self.fwdY + u * self.rightY + v * self.upY -- 673
	local gz = self.fwdZ + u * self.rightZ + v * self.upZ -- 674
	local len = math.max( -- 675
		0.0001, -- 675
		math.sqrt(gx * gx + gy * gy + gz * gz) -- 675
	) -- 675
	gx = gx / len -- 676
	gy = gy / len -- 677
	gz = gz / len -- 678
	return { -- 679
		ox = self.appliedEyeX * UNITS_PER_METER, -- 680
		oy = self.appliedEyeY * UNITS_PER_METER, -- 681
		oz = -self.appliedEyeZ * UNITS_PER_METER, -- 682
		dx = gx, -- 683
		dy = gy, -- 684
		dz = -gz -- 685
	} -- 685
end -- 669
return ____exports -- 669