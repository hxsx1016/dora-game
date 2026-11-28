-- [ts]: vfx.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__ArraySetLength = ____lualib.__TS__ArraySetLength -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 10
local Color = ____Dora.Color -- 10
local Vec2 = ____Dora.Vec2 -- 10
local ____depth = require("Script.watch.depth") -- 12
local ACTOR_DEPTH_HALF = ____depth.ACTOR_DEPTH_HALF -- 12
local DEPTH_Y_SCALE = ____depth.DEPTH_Y_SCALE -- 12
local overlapsDepth = ____depth.overlapsDepth -- 12
local ____occlusion = require("Script.watch.fe.occlusion") -- 16
local depthOrder = ____occlusion.depthOrder -- 16
local ____theme = require("Script.watch.fe.theme") -- 18
local PALETTE = ____theme.PALETTE -- 20
local fillHGradRect = ____theme.fillHGradRect -- 22
local fillRadialGlow = ____theme.fillRadialGlow -- 23
local fillVGradRect = ____theme.fillVGradRect -- 24
local themeOf = ____theme.themeOf -- 25
local toColor = ____theme.toColor -- 26
local AMBIENT_COUNT = 34 -- 95
local MUZZLE_CLIPS = {"assets/art/vfx_ming_fx.clip|muzzle_0", "assets/art/vfx_ming_fx.clip|muzzle_1", "assets/art/vfx_ming_fx.clip|muzzle_2", "assets/art/vfx_ming_fx.clip|muzzle_3"} -- 97
local SMOKE_CLIPS = {"assets/art/vfx_ming_fx.clip|smoke_0", "assets/art/vfx_ming_fx.clip|smoke_1", "assets/art/vfx_ming_fx.clip|smoke_2", "assets/art/vfx_ming_fx.clip|smoke_3"} -- 103
local HIT_SPARK_CLIP = "assets/art/vfx_ming_fx.clip|hit_spark_0" -- 109
local DEBRIS_CLIP = "assets/art/vfx_ming_fx.clip|debris_0" -- 110
local STEP_DUST_CLIPS = {"assets/art/vfx_ming_fx.clip|dust_0", "assets/art/vfx_ming_fx.clip|dust_1"} -- 111
____exports.VfxSystem = __TS__Class() -- 116
local VfxSystem = ____exports.VfxSystem -- 116
VfxSystem.name = "VfxSystem" -- 116
function VfxSystem.prototype.____constructor(self) -- 137
	self.sparks = {} -- 117
	self.rings = {} -- 118
	self.tracers = {} -- 119
	self.plumes = {} -- 120
	self.bursts = {} -- 121
	self.stepDusts = {} -- 122
	self.motes = {} -- 123
	self.hitVignette = 0 -- 126
	self.deflectFlash = 0 -- 128
	self.deflectX = 0 -- 129
	self.deflectY = 0 -- 130
	self.visualHitstop = 0 -- 132
	self.crosshairKick = 0 -- 134
	self.rngState = 1337 -- 135
	self:initAmbient() -- 138
end -- 137
function VfxSystem.prototype.rand(self) -- 141
	self.rngState = (self.rngState * 1664525 + 1013904223) % 4294967296 -- 142
	return self.rngState / 4294967296 -- 143
end -- 141
function VfxSystem.prototype.initAmbient(self) -- 146
	self.motes = {} -- 147
	local i = 0 -- 148
	do -- 148
		i = 0 -- 149
		while i < AMBIENT_COUNT do -- 149
			local ____self_motes_0 = self.motes -- 149
			____self_motes_0[#____self_motes_0 + 1] = { -- 150
				fx = self:rand(), -- 151
				fy = self:rand(), -- 152
				vx = (self:rand() - 0.5) * 0.04, -- 153
				vy = 0.02 + self:rand() * 0.05, -- 154
				size = 1.2 + self:rand() * 2.2, -- 155
				phase = self:rand() * math.pi * 2 -- 156
			} -- 156
			i = i + 1 -- 149
		end -- 149
	end -- 149
end -- 146
function VfxSystem.prototype.reset(self) -- 161
	self.sparks = {} -- 162
	self.rings = {} -- 163
	self.tracers = {} -- 164
	self.plumes = {} -- 165
	self.bursts = {} -- 166
	self.stepDusts = {} -- 167
	self.hitVignette = 0 -- 168
	self.deflectFlash = 0 -- 169
	self.visualHitstop = 0 -- 170
	self.crosshairKick = 0 -- 171
end -- 161
function VfxSystem.prototype.ingestFootsteps(self, cues) -- 175
	do -- 175
		local i = 0 -- 176
		while i < #cues do -- 176
			local c = cues[i + 1] -- 177
			if #self.stepDusts >= 26 then -- 177
				table.remove(self.stepDusts, 1) -- 179
			end -- 179
			local wide = c.kind == "land" or c.kind == "brake" -- 181
			local maxLife = c.kind == "land" and 0.34 or (c.kind == "brake" and 0.28 or 0.22) -- 182
			local ____self_stepDusts_1 = self.stepDusts -- 182
			____self_stepDusts_1[#____self_stepDusts_1 + 1] = { -- 183
				x = c.x, -- 184
				y = c.y, -- 185
				depth = c.depth, -- 186
				facing = c.facing, -- 187
				life = maxLife, -- 188
				maxLife = maxLife, -- 189
				scale = (wide and 1.15 or 0.78) * math.max(0.6, c.strength), -- 190
				wide = wide -- 191
			} -- 191
			if c.kind == "land" then -- 191
				local ____self_stepDusts_2 = self.stepDusts -- 191
				____self_stepDusts_2[#____self_stepDusts_2 + 1] = { -- 194
					x = c.x + c.facing * 8, -- 195
					y = c.y, -- 196
					depth = c.depth, -- 197
					facing = -c.facing, -- 198
					life = maxLife * 0.9, -- 199
					maxLife = maxLife * 0.9, -- 200
					scale = 0.92 * math.max(0.6, c.strength), -- 201
					wide = true -- 202
				} -- 202
			end -- 202
			i = i + 1 -- 176
		end -- 176
	end -- 176
end -- 175
function VfxSystem.prototype.isHitstopped(self) -- 209
	return self.visualHitstop > 0 -- 210
end -- 209
function VfxSystem.prototype.ingest(self, ev, p, cam, muzzleOverride) -- 214
	if ev.roomChanged then -- 214
		self:reset() -- 216
	end -- 216
	if ev.shotFired and ev.shotTrace ~= nil then -- 216
		self:spawnShot(ev.shotTrace, muzzleOverride) -- 220
		self.crosshairKick = 12 -- 221
		local sdx = ev.shotTrace.x1 - ev.shotTrace.x0 -- 222
		local sdy = ev.shotTrace.y1 - ev.shotTrace.y0 -- 223
		local slen = math.max( -- 224
			1, -- 224
			math.sqrt(sdx * sdx + sdy * sdy) -- 224
		) -- 224
		local ux = sdx / slen -- 225
		local uy = sdy / slen -- 226
		cam:addShake(ev.shotHit and 5.8 or 2.8) -- 227
		cam:addKick(-ux * (ev.shotHit and 5.5 or 3.4), -uy * (ev.shotHit and 3 or 1.6)) -- 228
		if ev.shotHit then -- 228
			self.visualHitstop = math.max(self.visualHitstop, 0.036) -- 230
		end -- 230
	end -- 230
	if ev.enemyKilledX > -5000 then -- 230
		self:spawnBurst( -- 235
			ev.enemyKilledX, -- 235
			ev.enemyKilledY, -- 235
			14, -- 235
			PALETTE.sealRedBright, -- 235
			175 -- 235
		) -- 235
		self:spawnBurst( -- 236
			ev.enemyKilledX, -- 236
			ev.enemyKilledY, -- 236
			7, -- 236
			PALETTE.amberDim, -- 236
			130 -- 236
		) -- 236
		local ____self_rings_3 = self.rings -- 236
		____self_rings_3[#____self_rings_3 + 1] = { -- 237
			x = ev.enemyKilledX, -- 237
			y = ev.enemyKilledY, -- 237
			maxR = 40, -- 237
			life = 0.34, -- 237
			maxLife = 0.34, -- 237
			color = PALETTE.sealRed -- 237
		} -- 237
		local kdir = ev.enemyKilledX >= p.player.x and 1 or -1 -- 238
		cam:addKick(kdir * 5.2, 1.4) -- 239
		self.visualHitstop = math.max(self.visualHitstop, 0.048) -- 240
	end -- 240
	if ev.coverDeflect then -- 240
		self.deflectFlash = 1 -- 244
		self.deflectX = p.player.x + p.player.facing * 16 -- 245
		self.deflectY = p.player.y + p.player.depth * DEPTH_Y_SCALE + p.player.h * 0.48 -- 246
		local nearest = 48 -- 247
		for ____, solid in ipairs(p.room.solids) do -- 248
			local edge = p.player.x < solid.x and solid.x or solid.x + solid.w -- 249
			local gap = math.abs(p.player.x - edge) -- 250
			if not solid.passable and not solid.decorative and solid.y <= p.player.y + 2 and solid.h <= 64 and gap < nearest and overlapsDepth(p.player.depth, solid.depth, ACTOR_DEPTH_HALF) then -- 250
				nearest = gap -- 253
				self.deflectX = edge -- 254
				local ____solid_y_6 = solid.y -- 255
				local ____opt_4 = solid.depth -- 255
				self.deflectY = ____solid_y_6 + (____opt_4 and ____opt_4.min or 0) * DEPTH_Y_SCALE + solid.h * 0.86 -- 255
			end -- 255
		end -- 255
		self:spawnBurst( -- 258
			self.deflectX, -- 258
			self.deflectY, -- 258
			8, -- 258
			PALETTE.amberDim, -- 258
			115 -- 258
		) -- 258
		cam:addShake(2.6) -- 259
		cam:addKick(-p.player.facing * 2.2, 1) -- 260
	end -- 260
	if ev.playerHit then -- 260
		self.hitVignette = 1 -- 264
		self:spawnBurst( -- 265
			p.player.x, -- 265
			p.player.y + p.player.depth * DEPTH_Y_SCALE + p.player.h * 0.55, -- 265
			14, -- 265
			PALETTE.sealRedBright, -- 265
			185 -- 265
		) -- 265
		cam:addShake(9.2) -- 266
		cam:addKick(-p.player.facing * 7.5, -2.5) -- 267
		self.visualHitstop = math.max(self.visualHitstop, 0.05) -- 268
	end -- 268
	if ev.rollStarted then -- 268
		self:spawnBurst( -- 272
			p.player.x, -- 272
			p.player.y + p.player.depth * DEPTH_Y_SCALE + 4, -- 272
			7, -- 272
			PALETTE.textDim, -- 272
			82 -- 272
		) -- 272
	end -- 272
	if ev.knockPulse then -- 272
		local ____self_rings_7 = self.rings -- 272
		____self_rings_7[#____self_rings_7 + 1] = { -- 276
			x = ev.knockX, -- 276
			y = ev.knockY, -- 276
			maxR = 52, -- 276
			life = 0.55, -- 276
			maxLife = 0.55, -- 276
			color = PALETTE.amber -- 276
		} -- 276
		local ____self_rings_8 = self.rings -- 276
		____self_rings_8[#____self_rings_8 + 1] = { -- 277
			x = ev.knockX, -- 277
			y = ev.knockY, -- 277
			maxR = 32, -- 277
			life = 0.38, -- 277
			maxLife = 0.38, -- 277
			color = PALETTE.xuanWarm -- 277
		} -- 277
	end -- 277
	if ev.bottleLanded then -- 277
		local ly = ev.bottleLandY -- 281
		local isBrick = p.room.brickX ~= nil and math.abs(ev.bottleLandX - p.room.brickX) <= 36 -- 282
		local ringCol = isBrick and PALETTE.amber or PALETTE.emerald -- 283
		local ____self_rings_9 = self.rings -- 283
		____self_rings_9[#____self_rings_9 + 1] = { -- 284
			x = ev.bottleLandX, -- 284
			y = ly + 4, -- 284
			maxR = isBrick and 96 or 38, -- 284
			life = 0.85, -- 284
			maxLife = 0.85, -- 284
			color = ringCol -- 284
		} -- 284
		local ____self_rings_10 = self.rings -- 284
		____self_rings_10[#____self_rings_10 + 1] = { -- 285
			x = ev.bottleLandX, -- 285
			y = ly + 4, -- 285
			maxR = isBrick and 62 or 22, -- 285
			life = 0.52, -- 285
			maxLife = 0.52, -- 285
			color = PALETTE.xuanWarm -- 285
		} -- 285
		self:spawnBurst( -- 286
			ev.bottleLandX, -- 286
			ly + 6, -- 286
			10, -- 286
			PALETTE.amberDim, -- 286
			120 -- 286
		) -- 286
		cam:addShake(isBrick and 3.5 or 1.5) -- 287
	end -- 287
	if ev.cartJustDocked then -- 287
		local cx = p.cartAxle -- 291
		local cy = p.room.cart.baseY + (p.room.cart.depth or 0) * DEPTH_Y_SCALE + 8 -- 292
		local ____self_rings_11 = self.rings -- 292
		____self_rings_11[#____self_rings_11 + 1] = { -- 293
			x = cx, -- 293
			y = cy, -- 293
			maxR = 58, -- 293
			life = 0.55, -- 293
			maxLife = 0.55, -- 293
			color = PALETTE.emerald -- 293
		} -- 293
		self:spawnBurst( -- 294
			cx, -- 294
			cy, -- 294
			12, -- 294
			PALETTE.amber, -- 294
			115 -- 294
		) -- 294
		cam:addShake(4.8) -- 295
	end -- 295
	if ev.caughtTriggered then -- 295
		self.hitVignette = 0.9 -- 299
		cam:addShake(9) -- 300
	end -- 300
end -- 214
function VfxSystem.prototype.spawnShot(self, t, muzzleOverride) -- 304
	local mx = muzzleOverride ~= nil and muzzleOverride.x or t.x0 -- 305
	local my = muzzleOverride ~= nil and muzzleOverride.y or t.y0 -- 306
	local ____self_tracers_12 = self.tracers -- 306
	____self_tracers_12[#____self_tracers_12 + 1] = { -- 307
		x0 = mx, -- 308
		y0 = my, -- 308
		x1 = t.x1, -- 308
		y1 = t.y1, -- 308
		hit = t.hit, -- 309
		life = 0.16, -- 309
		maxLife = 0.16 -- 309
	} -- 309
	local ____self_plumes_13 = self.plumes -- 309
	____self_plumes_13[#____self_plumes_13 + 1] = { -- 311
		x = mx, -- 312
		y = my, -- 312
		dir = t.x1 >= mx and 1 or -1, -- 312
		life = 0.44, -- 313
		maxLife = 0.44 -- 313
	} -- 313
	local ____self_bursts_14 = self.bursts -- 313
	____self_bursts_14[#____self_bursts_14 + 1] = { -- 315
		x = t.x1, -- 316
		y = t.y1, -- 316
		hit = t.hit, -- 316
		life = 0.28, -- 317
		maxLife = 0.28 -- 317
	} -- 317
	self:spawnBurst( -- 320
		mx, -- 320
		my, -- 320
		5, -- 320
		PALETTE.amberCore, -- 320
		105 -- 320
	) -- 320
	self:spawnBurst( -- 321
		t.x1, -- 321
		t.y1, -- 321
		t.hit and 9 or 6, -- 321
		t.hit and PALETTE.sealRedBright or PALETTE.amberDim, -- 321
		130 -- 321
	) -- 321
end -- 304
function VfxSystem.prototype.spawnBurst(self, wx, wy, count, color, speed) -- 324
	local i = 0 -- 325
	do -- 325
		i = 0 -- 326
		while i < count do -- 326
			local a = self:rand() * math.pi * 2 -- 327
			local s = speed * (0.35 + self:rand() * 0.85) -- 328
			local life = 0.22 + self:rand() * 0.26 -- 329
			local ____self_sparks_15 = self.sparks -- 329
			____self_sparks_15[#____self_sparks_15 + 1] = { -- 330
				x = wx, -- 331
				y = wy, -- 331
				vx = math.cos(a) * s, -- 332
				vy = math.sin(a) * s + 35, -- 333
				life = life, -- 334
				maxLife = life, -- 334
				size = 1.8 + self:rand() * 2.4, -- 335
				color = color -- 336
			} -- 336
			i = i + 1 -- 326
		end -- 326
	end -- 326
end -- 324
function VfxSystem.prototype.update(self, dt, ambient) -- 341
	if self.visualHitstop > 0 then -- 341
		self.visualHitstop = math.max(0, self.visualHitstop - dt) -- 343
		return -- 344
	end -- 344
	self.hitVignette = math.max(0, self.hitVignette - dt * 2.2) -- 346
	self.deflectFlash = math.max(0, self.deflectFlash - dt * 3.2) -- 347
	self.crosshairKick = math.max(0, self.crosshairKick - dt * 48) -- 348
	local w = 0 -- 351
	local i = 0 -- 352
	do -- 352
		i = 0 -- 353
		while i < #self.tracers do -- 353
			local tr = self.tracers[i + 1] -- 354
			tr.life = tr.life - dt -- 355
			if tr.life > 0 then -- 355
				self.tracers[w + 1] = tr -- 357
				w = w + 1 -- 358
			end -- 358
			i = i + 1 -- 353
		end -- 353
	end -- 353
	__TS__ArraySetLength(self.tracers, w) -- 353
	w = 0 -- 364
	do -- 364
		i = 0 -- 365
		while i < #self.plumes do -- 365
			local pl = self.plumes[i + 1] -- 366
			pl.life = pl.life - dt -- 367
			if pl.life > 0 then -- 367
				pl.x = pl.x + pl.dir * 24 * dt * (pl.life / pl.maxLife) -- 369
				pl.y = pl.y + 18 * dt -- 370
				self.plumes[w + 1] = pl -- 371
				w = w + 1 -- 372
			end -- 372
			i = i + 1 -- 365
		end -- 365
	end -- 365
	__TS__ArraySetLength(self.plumes, w) -- 365
	w = 0 -- 378
	do -- 378
		i = 0 -- 379
		while i < #self.bursts do -- 379
			local bu = self.bursts[i + 1] -- 380
			bu.life = bu.life - dt -- 381
			if bu.life > 0 then -- 381
				self.bursts[w + 1] = bu -- 383
				w = w + 1 -- 384
			end -- 384
			i = i + 1 -- 379
		end -- 379
	end -- 379
	__TS__ArraySetLength(self.bursts, w) -- 379
	w = 0 -- 390
	do -- 390
		i = 0 -- 391
		while i < #self.sparks do -- 391
			local sp = self.sparks[i + 1] -- 392
			sp.life = sp.life - dt -- 393
			if sp.life > 0 then -- 393
				sp.vy = sp.vy - 420 * dt -- 395
				sp.x = sp.x + sp.vx * dt -- 396
				sp.y = sp.y + sp.vy * dt -- 397
				if sp.y < 0 then -- 397
					sp.y = 0 -- 399
					sp.vy = -sp.vy * 0.35 -- 400
					sp.vx = sp.vx * 0.7 -- 401
				end -- 401
				self.sparks[w + 1] = sp -- 403
				w = w + 1 -- 404
			end -- 404
			i = i + 1 -- 391
		end -- 391
	end -- 391
	__TS__ArraySetLength(self.sparks, w) -- 391
	w = 0 -- 410
	do -- 410
		i = 0 -- 411
		while i < #self.rings do -- 411
			local rg = self.rings[i + 1] -- 412
			rg.life = rg.life - dt -- 413
			if rg.life > 0 then -- 413
				self.rings[w + 1] = rg -- 415
				w = w + 1 -- 416
			end -- 416
			i = i + 1 -- 411
		end -- 411
	end -- 411
	__TS__ArraySetLength(self.rings, w) -- 411
	w = 0 -- 422
	do -- 422
		i = 0 -- 423
		while i < #self.stepDusts do -- 423
			local sd = self.stepDusts[i + 1] -- 424
			sd.life = sd.life - dt -- 425
			if sd.life > 0 then -- 425
				self.stepDusts[w + 1] = sd -- 427
				w = w + 1 -- 428
			end -- 428
			i = i + 1 -- 423
		end -- 423
	end -- 423
	__TS__ArraySetLength(self.stepDusts, w) -- 423
	do -- 423
		i = 0 -- 434
		while i < #self.motes do -- 434
			local m = self.motes[i + 1] -- 435
			m.phase = m.phase + dt * 2 -- 436
			if ambient == "drizzle" then -- 436
				m.fx = m.fx - dt * 0.14 -- 438
				m.fy = m.fy - dt * 0.72 -- 439
			elseif ambient == "ash" then -- 439
				m.fx = m.fx + (m.vx - 0.035) * dt -- 441
				m.fy = m.fy + m.vy * 0.55 * dt -- 442
			elseif ambient == "spores" then -- 442
				m.fx = m.fx + math.sin(m.phase) * 0.015 * dt -- 444
				m.fy = m.fy + math.cos(m.phase * 0.7) * 0.018 * dt -- 445
			else -- 445
				m.fx = m.fx + math.sin(m.phase * 0.6) * 0.01 * dt -- 447
				m.fy = m.fy + 0.018 * dt -- 448
			end -- 448
			if m.fx < 0 then -- 448
				m.fx = m.fx + 1 -- 450
			end -- 450
			if m.fx > 1 then -- 450
				m.fx = m.fx - 1 -- 451
			end -- 451
			if m.fy < 0 then -- 451
				m.fy = m.fy + 1 -- 452
			end -- 452
			if m.fy > 1 then -- 452
				m.fy = m.fy - 1 -- 453
			end -- 453
			i = i + 1 -- 434
		end -- 434
	end -- 434
end -- 341
function VfxSystem.prototype.drawWorldVfx(self, fgGlow, assets, cam, depthEnabled) -- 458
	if depthEnabled == nil then -- 458
		depthEnabled = false -- 462
	end -- 462
	local muzzleLayer = depthEnabled and 5100 or 9 -- 464
	local smokeLayer = depthEnabled and 5090 or 8 -- 465
	local impactLayer = depthEnabled and 5100 or 9 -- 466
	local deflectLayer = depthEnabled and 5090 or 8 -- 467
	local ringLayer = depthEnabled and 5085 or 7 -- 468
	local i = 0 -- 471
	do -- 471
		i = 0 -- 472
		while i < #self.tracers do -- 472
			local tr = self.tracers[i + 1] -- 473
			local k = tr.life / tr.maxLife -- 474
			local x0 = cam:sx(tr.x0) -- 475
			local y0 = cam:sy(tr.y0) -- 476
			local x1 = cam:sx(tr.x1) -- 477
			local y1 = cam:sy(tr.y1) -- 478
			local outerCol = tr.hit and PALETTE.sealRedBright or PALETTE.amber -- 479
			fgGlow:drawSegment( -- 482
				Vec2(x0, y0), -- 482
				Vec2(x1, y1), -- 482
				3.2 * k, -- 482
				toColor(outerCol, 88 * k) -- 482
			) -- 482
			fgGlow:drawSegment( -- 483
				Vec2(x0, y0), -- 483
				Vec2(x1, y1), -- 483
				1.3 * k, -- 483
				toColor(PALETTE.amberCore, 195 * k) -- 483
			) -- 483
			if k > 0.4 then -- 483
				local mk = (k - 0.4) / 0.6 -- 487
				local mIdx = math.min( -- 488
					3, -- 488
					math.floor((1 - mk) * 4) -- 488
				) -- 488
				local shotAngle = -math.atan(y1 - y0, x1 - x0) * 180 / math.pi -- 489
				local blastH = math.max( -- 490
					20, -- 490
					cam:len(26 * (0.82 + 0.34 * mk)) -- 490
				) -- 490
				fillRadialGlow( -- 491
					fgGlow, -- 491
					x0, -- 491
					y0, -- 491
					22 * mk, -- 491
					18 * mk, -- 491
					toColor(PALETTE.amberCore, 136 * mk), -- 491
					Color(186, 126, 62, 0), -- 491
					12 -- 491
				) -- 491
				if not assets:tryPlacePath( -- 491
					MUZZLE_CLIPS[mIdx + 1], -- 492
					"vfx_muzzle_" .. tostring(i), -- 492
					x0, -- 492
					y0, -- 492
					blastH * 1.6, -- 492
					blastH, -- 492
					{ -- 492
						anchorX = 0.14, -- 493
						anchorY = 0.48, -- 494
						preserveAspect = true, -- 495
						angle = shotAngle, -- 496
						opacity = math.min(1, mk * 1.2), -- 497
						layer = muzzleLayer -- 498
					} -- 498
				) and not assets:tryPlacePath( -- 498
					"assets/art/vfx_craft_art.clip|vfx_muzzle_blast", -- 499
					"vfx_muzzle_" .. tostring(i), -- 499
					x0, -- 499
					y0, -- 499
					blastH * 1.7, -- 499
					blastH, -- 499
					{ -- 499
						anchorX = 0.14, -- 500
						anchorY = 0.42, -- 501
						preserveAspect = true, -- 502
						angle = shotAngle, -- 503
						opacity = math.min(1, mk * 1.15), -- 504
						smooth = true, -- 505
						layer = muzzleLayer -- 506
					} -- 506
				) then -- 506
					fgGlow:drawSegment( -- 508
						Vec2(x0 - 10 * mk, y0), -- 508
						Vec2(x0 + 10 * mk, y0), -- 508
						1.2, -- 508
						toColor(PALETTE.amberCore, 165 * mk) -- 508
					) -- 508
					fgGlow:drawSegment( -- 509
						Vec2(x0, y0 - 7 * mk), -- 509
						Vec2(x0, y0 + 7 * mk), -- 509
						1, -- 509
						toColor(PALETTE.amber, 145 * mk) -- 509
					) -- 509
				end -- 509
			end -- 509
			if tr.hit then -- 509
				local s = 16 * (1.15 - k * 0.45) -- 514
				fillRadialGlow( -- 515
					fgGlow, -- 515
					x1, -- 515
					y1, -- 515
					s * 1.15, -- 515
					s * 0.9, -- 515
					toColor(PALETTE.sealRedBright, 130 * k), -- 515
					Color(168, 46, 44, 0), -- 515
					12 -- 515
				) -- 515
				fgGlow:drawSegment( -- 516
					Vec2(x1 - s, y1 - s * 0.55), -- 516
					Vec2(x1 + s, y1 + s * 0.55), -- 516
					1.6 * k, -- 516
					toColor(PALETTE.crimsonCore, 185 * k) -- 516
				) -- 516
				fgGlow:drawSegment( -- 517
					Vec2(x1 - s * 0.45, y1 + s * 0.7), -- 517
					Vec2(x1 + s * 0.45, y1 - s * 0.7), -- 517
					1.2 * k, -- 517
					toColor(PALETTE.sealRedBright, 160 * k) -- 517
				) -- 517
			end -- 517
			i = i + 1 -- 472
		end -- 472
	end -- 472
	do -- 472
		i = 0 -- 522
		while i < #self.plumes do -- 522
			local pl = self.plumes[i + 1] -- 523
			local k = pl.life / pl.maxLife -- 524
			local grow = 1 - k -- 525
			local sIdx = math.min( -- 526
				3, -- 526
				math.floor(grow * 4) -- 526
			) -- 526
			local size = cam:len(18 + grow * 30) -- 527
			if not assets:tryPlacePath( -- 527
				SMOKE_CLIPS[sIdx + 1], -- 528
				"vfx_smoke_" .. tostring(i), -- 528
				cam:sx(pl.x), -- 528
				cam:sy(pl.y), -- 528
				size, -- 528
				size, -- 528
				{ -- 528
					anchorX = 0.5, -- 529
					anchorY = 0.5, -- 530
					preserveAspect = true, -- 531
					facing = pl.dir, -- 532
					opacity = k * 0.72, -- 533
					layer = smokeLayer -- 534
				} -- 534
			) then -- 534
				assets:tryPlacePath( -- 536
					"assets/art/vfx_craft_art.clip|vfx_smoke_plume", -- 536
					"vfx_smoke_" .. tostring(i), -- 536
					cam:sx(pl.x), -- 536
					cam:sy(pl.y), -- 536
					size, -- 536
					size, -- 536
					{ -- 536
						anchorX = 0.5, -- 537
						anchorY = 0.5, -- 538
						preserveAspect = true, -- 539
						facing = pl.dir, -- 540
						opacity = k * 0.68, -- 541
						smooth = true, -- 542
						layer = smokeLayer -- 543
					} -- 543
				) -- 543
			end -- 543
			i = i + 1 -- 522
		end -- 522
	end -- 522
	do -- 522
		i = 0 -- 549
		while i < #self.bursts do -- 549
			local bu = self.bursts[i + 1] -- 550
			local k = bu.life / bu.maxLife -- 551
			local size = cam:len(18 + (1 - k) * 22) -- 552
			local clip = bu.hit and HIT_SPARK_CLIP or DEBRIS_CLIP -- 553
			if not assets:tryPlacePath( -- 553
				clip, -- 554
				"vfx_impact_" .. tostring(i), -- 554
				cam:sx(bu.x), -- 554
				cam:sy(bu.y), -- 554
				size, -- 554
				size, -- 554
				{ -- 554
					anchorX = 0.5, -- 555
					anchorY = 0.5, -- 556
					preserveAspect = true, -- 557
					opacity = k * 0.92, -- 558
					layer = impactLayer -- 559
				} -- 559
			) then -- 559
				assets:tryPlacePath( -- 561
					"assets/art/vfx_craft_art.clip|vfx_debris_burst", -- 561
					"vfx_impact_" .. tostring(i), -- 561
					cam:sx(bu.x), -- 561
					cam:sy(bu.y), -- 561
					size, -- 561
					size, -- 561
					{ -- 561
						anchorX = 0.5, -- 562
						anchorY = 0.5, -- 563
						preserveAspect = true, -- 564
						color = bu.hit and Color(246, 174, 152, 255) or Color(235, 224, 206, 255), -- 565
						opacity = k * 0.88, -- 566
						smooth = true, -- 567
						layer = impactLayer -- 568
					} -- 568
				) -- 568
			end -- 568
			i = i + 1 -- 549
		end -- 549
	end -- 549
	if self.deflectFlash > 0 then -- 549
		local k = self.deflectFlash -- 574
		local dy = cam:sy(self.deflectY + (1 - k) * 11) -- 575
		local height = cam:len(22 + (1 - k) * 18) -- 576
		if not assets:tryPlacePath( -- 576
			DEBRIS_CLIP, -- 577
			"blocked", -- 577
			cam:sx(self.deflectX), -- 577
			dy, -- 577
			height, -- 577
			height, -- 577
			{ -- 577
				anchorX = 0.5, -- 578
				anchorY = 0.5, -- 579
				preserveAspect = true, -- 580
				opacity = k * 0.94, -- 581
				layer = deflectLayer -- 582
			} -- 582
		) then -- 582
			assets:tryPlace( -- 584
				"stone_chips", -- 584
				"blocked", -- 584
				cam:sx(self.deflectX), -- 584
				dy, -- 584
				height, -- 584
				height, -- 584
				{opacity = k, layer = deflectLayer} -- 584
			) -- 584
		end -- 584
	end -- 584
	do -- 584
		i = 0 -- 591
		while i < #self.stepDusts do -- 591
			local sd = self.stepDusts[i + 1] -- 592
			local k = sd.life / sd.maxLife -- 593
			local prog = 1 - k -- 594
			local dScale = cam:depthScale(sd.depth, depthEnabled) -- 595
			local sx = cam:sx(sd.x - sd.facing * prog * 9) -- 596
			local sy = cam:sy(sd.y + prog * 1.5, sd.depth) -- 597
			local size = cam:len((11 + prog * 14) * sd.scale) * dScale -- 598
			local clip = STEP_DUST_CLIPS[((sd.wide or prog > 0.45) and 1 or 0) + 1] -- 599
			if not assets:tryPlacePath( -- 599
				clip, -- 600
				"vfx_step_dust_" .. tostring(i), -- 600
				sx, -- 600
				sy, -- 600
				size * 1.3, -- 600
				size, -- 600
				{ -- 600
					anchorX = 0.5, -- 601
					anchorY = 0, -- 602
					preserveAspect = true, -- 603
					facing = sd.facing, -- 604
					opacity = k * 0.72, -- 605
					layer = depthEnabled and depthOrder(sd.depth, 5) or 6 -- 606
				} -- 606
			) then -- 606
				fgGlow:drawEllipse( -- 608
					Vec2(sx, sy + 1), -- 608
					size * 0.42, -- 608
					size * 0.14, -- 608
					Color( -- 608
						166, -- 608
						154, -- 608
						138, -- 608
						math.floor(110 * k + 0.5) -- 608
					) -- 608
				) -- 608
			end -- 608
			i = i + 1 -- 591
		end -- 591
	end -- 591
	do -- 591
		i = 0 -- 613
		while i < #self.rings do -- 613
			local rg = self.rings[i + 1] -- 614
			local prog = 1 - rg.life / rg.maxLife -- 615
			local r = math.max( -- 616
				4, -- 616
				cam:len(rg.maxR) * prog -- 616
			) -- 616
			local alpha = (1 - prog) * 0.8 -- 617
			local rx = cam:sx(rg.x) -- 618
			local ry = cam:sy(rg.y) -- 619
			if not assets:tryPlace( -- 619
				"ink_enso_fine", -- 620
				"vfx_ring_" .. tostring(i), -- 620
				rx, -- 620
				ry, -- 620
				r * 2.35, -- 620
				r * 2.35, -- 620
				{ -- 620
					color = toColor(rg.color), -- 621
					opacity = alpha, -- 621
					angle = prog * 24, -- 621
					layer = ringLayer -- 621
				} -- 621
			) then -- 621
				fgGlow:drawRing( -- 623
					Vec2(rx, ry), -- 623
					math.max(1, r - 1.8), -- 623
					r, -- 623
					Color(0, 0, 0, 0), -- 623
					1.2, -- 623
					toColor(rg.color, alpha * 230) -- 623
				) -- 623
			end -- 623
			i = i + 1 -- 613
		end -- 613
	end -- 613
	do -- 613
		i = 0 -- 628
		while i < #self.sparks do -- 628
			local sp = self.sparks[i + 1] -- 629
			local k = sp.life / sp.maxLife -- 630
			local sx = cam:sx(sp.x) -- 631
			local sy = cam:sy(sp.y) -- 632
			local tx = sx - sp.vx * 0.02 * cam.ppu -- 633
			local ty = sy - sp.vy * 0.02 * cam.ppu -- 634
			fgGlow:drawSegment( -- 635
				Vec2(tx, ty), -- 635
				Vec2(sx, sy), -- 635
				sp.size * k * 0.9, -- 635
				toColor(sp.color, 210 * k) -- 635
			) -- 635
			i = i + 1 -- 628
		end -- 628
	end -- 628
end -- 458
function VfxSystem.prototype.drawScreenVfx(self, fgGlow, w, h, roomKey, drawAmbient) -- 640
	if drawAmbient == nil then -- 640
		drawAmbient = true -- 640
	end -- 640
	if drawAmbient then -- 640
		local theme = themeOf(roomKey) -- 642
		local kind = theme.ambient -- 643
		local i = 0 -- 644
		do -- 644
			i = 0 -- 645
			while i < #self.motes do -- 645
				local m = self.motes[i + 1] -- 646
				local x = m.fx * w -- 647
				local y = m.fy * h -- 648
				local tw = 0.55 + 0.45 * math.sin(m.phase) -- 649
				if kind == "drizzle" then -- 649
					fgGlow:drawSegment( -- 651
						Vec2(x, y), -- 651
						Vec2(x + 4, y + 18), -- 651
						0.85, -- 651
						Color( -- 651
							156, -- 651
							174, -- 651
							188, -- 651
							math.floor(44 * tw + 0.5) -- 651
						) -- 651
					) -- 651
				elseif kind == "ash" then -- 651
					local c = roomKey == "gate" and PALETTE.sealRedBright or PALETTE.amberDim -- 653
					fgGlow:drawDot( -- 654
						Vec2(x, y), -- 654
						m.size * 0.82, -- 654
						toColor(c, 78 * tw) -- 654
					) -- 654
				elseif kind == "spores" then -- 654
					fgGlow:drawDot( -- 656
						Vec2(x, y), -- 656
						m.size * 0.9, -- 656
						toColor(PALETTE.emerald, 82 * tw) -- 656
					) -- 656
				else -- 656
					fgGlow:drawDot( -- 658
						Vec2(x, y), -- 658
						m.size * 0.95, -- 658
						toColor(PALETTE.amberCore, 94 * tw) -- 658
					) -- 658
				end -- 658
				i = i + 1 -- 645
			end -- 645
		end -- 645
	end -- 645
	if self.hitVignette > 0.01 then -- 645
		local a = math.floor(120 * self.hitVignette + 0.5) -- 665
		local edge = 72 -- 666
		fillHGradRect( -- 667
			fgGlow, -- 667
			0, -- 667
			0, -- 667
			edge, -- 667
			h, -- 667
			Color(148, 36, 32, a), -- 667
			Color(148, 36, 32, 0) -- 667
		) -- 667
		fillHGradRect( -- 668
			fgGlow, -- 668
			w - edge, -- 668
			0, -- 668
			edge, -- 668
			h, -- 668
			Color(148, 36, 32, 0), -- 668
			Color(148, 36, 32, a) -- 668
		) -- 668
		fillVGradRect( -- 669
			fgGlow, -- 669
			0, -- 669
			0, -- 669
			w, -- 669
			edge * 0.8, -- 669
			Color(148, 36, 32, a), -- 669
			Color(148, 36, 32, 0) -- 669
		) -- 669
		fillVGradRect( -- 670
			fgGlow, -- 670
			0, -- 670
			h - edge * 0.8, -- 670
			w, -- 670
			edge * 0.8, -- 670
			Color(148, 36, 32, 0), -- 670
			Color(148, 36, 32, a) -- 670
		) -- 670
	end -- 670
end -- 640
return ____exports -- 640