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
function VfxSystem.prototype.____constructor(self) -- 138
	self.sparks = {} -- 117
	self.rings = {} -- 118
	self.tracers = {} -- 119
	self.plumes = {} -- 121
	self.bursts = {} -- 122
	self.stepDusts = {} -- 123
	self.motes = {} -- 124
	self.hitVignette = 0 -- 127
	self.deflectFlash = 0 -- 129
	self.deflectX = 0 -- 130
	self.deflectY = 0 -- 131
	self.visualHitstop = 0 -- 133
	self.crosshairKick = 0 -- 135
	self.rngState = 1337 -- 136
	self:initAmbient() -- 139
end -- 138
function VfxSystem.prototype.rand(self) -- 142
	self.rngState = (self.rngState * 1664525 + 1013904223) % 4294967296 -- 143
	return self.rngState / 4294967296 -- 144
end -- 142
function VfxSystem.prototype.initAmbient(self) -- 147
	self.motes = {} -- 148
	local i = 0 -- 149
	do -- 149
		i = 0 -- 150
		while i < AMBIENT_COUNT do -- 150
			local ____self_motes_0 = self.motes -- 150
			____self_motes_0[#____self_motes_0 + 1] = { -- 151
				fx = self:rand(), -- 152
				fy = self:rand(), -- 153
				vx = (self:rand() - 0.5) * 0.04, -- 154
				vy = 0.02 + self:rand() * 0.05, -- 155
				size = 1.2 + self:rand() * 2.2, -- 156
				phase = self:rand() * math.pi * 2 -- 157
			} -- 157
			i = i + 1 -- 150
		end -- 150
	end -- 150
end -- 147
function VfxSystem.prototype.reset(self) -- 162
	self.pendingShot = nil -- 163
	self.sparks = {} -- 164
	self.rings = {} -- 165
	self.tracers = {} -- 166
	self.plumes = {} -- 167
	self.bursts = {} -- 168
	self.stepDusts = {} -- 169
	self.hitVignette = 0 -- 170
	self.deflectFlash = 0 -- 171
	self.visualHitstop = 0 -- 172
	self.crosshairKick = 0 -- 173
end -- 162
function VfxSystem.prototype.ingestFootsteps(self, cues) -- 177
	do -- 177
		local i = 0 -- 178
		while i < #cues do -- 178
			local c = cues[i + 1] -- 179
			if #self.stepDusts >= 26 then -- 179
				table.remove(self.stepDusts, 1) -- 181
			end -- 181
			local wide = c.kind == "land" or c.kind == "brake" -- 183
			local maxLife = c.kind == "land" and 0.34 or (c.kind == "brake" and 0.28 or 0.22) -- 184
			local ____self_stepDusts_1 = self.stepDusts -- 184
			____self_stepDusts_1[#____self_stepDusts_1 + 1] = { -- 185
				x = c.x, -- 186
				y = c.y, -- 187
				depth = c.depth, -- 188
				facing = c.facing, -- 189
				life = maxLife, -- 190
				maxLife = maxLife, -- 191
				scale = (wide and 1.15 or 0.78) * math.max(0.6, c.strength), -- 192
				wide = wide -- 193
			} -- 193
			if c.kind == "land" then -- 193
				local ____self_stepDusts_2 = self.stepDusts -- 193
				____self_stepDusts_2[#____self_stepDusts_2 + 1] = { -- 196
					x = c.x + c.facing * 8, -- 197
					y = c.y, -- 198
					depth = c.depth, -- 199
					facing = -c.facing, -- 200
					life = maxLife * 0.9, -- 201
					maxLife = maxLife * 0.9, -- 202
					scale = 0.92 * math.max(0.6, c.strength), -- 203
					wide = true -- 204
				} -- 204
			end -- 204
			i = i + 1 -- 178
		end -- 178
	end -- 178
end -- 177
function VfxSystem.prototype.isHitstopped(self) -- 211
	return self.visualHitstop > 0 -- 212
end -- 211
function VfxSystem.prototype.ingest(self, ev, p, cam, muzzleOverride) -- 216
	self.pendingShot = nil -- 217
	if ev.roomChanged then -- 217
		self:reset() -- 219
	end -- 219
	if ev.shotFired and ev.shotTrace ~= nil then -- 219
		if muzzleOverride ~= nil then -- 219
			self.pendingShot = {trace = ev.shotTrace, origin = muzzleOverride} -- 224
		else -- 224
			self:spawnShot(ev.shotTrace) -- 226
		end -- 226
		self.crosshairKick = 12 -- 228
		local sdx = ev.shotTrace.x1 - ev.shotTrace.x0 -- 229
		local sdy = ev.shotTrace.y1 - ev.shotTrace.y0 -- 230
		local slen = math.max( -- 231
			1, -- 231
			math.sqrt(sdx * sdx + sdy * sdy) -- 231
		) -- 231
		local ux = sdx / slen -- 232
		local uy = sdy / slen -- 233
		cam:addShake(ev.shotHit and 5.8 or 2.8) -- 234
		cam:addKick(-ux * (ev.shotHit and 5.5 or 3.4), -uy * (ev.shotHit and 3 or 1.6)) -- 235
		if ev.shotHit then -- 235
			self.visualHitstop = math.max(self.visualHitstop, 0.036) -- 237
		end -- 237
	end -- 237
	if ev.enemyKilledX > -5000 then -- 237
		self:spawnBurst( -- 242
			ev.enemyKilledX, -- 242
			ev.enemyKilledY, -- 242
			14, -- 242
			PALETTE.sealRedBright, -- 242
			175 -- 242
		) -- 242
		self:spawnBurst( -- 243
			ev.enemyKilledX, -- 243
			ev.enemyKilledY, -- 243
			7, -- 243
			PALETTE.amberDim, -- 243
			130 -- 243
		) -- 243
		local ____self_rings_3 = self.rings -- 243
		____self_rings_3[#____self_rings_3 + 1] = { -- 244
			x = ev.enemyKilledX, -- 244
			y = ev.enemyKilledY, -- 244
			maxR = 40, -- 244
			life = 0.34, -- 244
			maxLife = 0.34, -- 244
			color = PALETTE.sealRed -- 244
		} -- 244
		local kdir = ev.enemyKilledX >= p.player.x and 1 or -1 -- 245
		cam:addKick(kdir * 5.2, 1.4) -- 246
		self.visualHitstop = math.max(self.visualHitstop, 0.048) -- 247
	end -- 247
	if ev.coverDeflect then -- 247
		self.deflectFlash = 1 -- 251
		self.deflectX = p.player.x + p.player.facing * 16 -- 252
		self.deflectY = p.player.y + p.player.depth * DEPTH_Y_SCALE + p.player.h * 0.48 -- 253
		local nearest = 48 -- 254
		for ____, solid in ipairs(p.room.solids) do -- 255
			local edge = p.player.x < solid.x and solid.x or solid.x + solid.w -- 256
			local gap = math.abs(p.player.x - edge) -- 257
			if not solid.passable and not solid.decorative and solid.y <= p.player.y + 2 and solid.h <= 64 and gap < nearest and overlapsDepth(p.player.depth, solid.depth, ACTOR_DEPTH_HALF) then -- 257
				nearest = gap -- 260
				self.deflectX = edge -- 261
				local ____solid_y_6 = solid.y -- 262
				local ____opt_4 = solid.depth -- 262
				self.deflectY = ____solid_y_6 + (____opt_4 and ____opt_4.min or 0) * DEPTH_Y_SCALE + solid.h * 0.86 -- 262
			end -- 262
		end -- 262
		self:spawnBurst( -- 265
			self.deflectX, -- 265
			self.deflectY, -- 265
			8, -- 265
			PALETTE.amberDim, -- 265
			115 -- 265
		) -- 265
		cam:addShake(2.6) -- 266
		cam:addKick(-p.player.facing * 2.2, 1) -- 267
	end -- 267
	if ev.playerHit then -- 267
		self.hitVignette = 1 -- 271
		self:spawnBurst( -- 272
			p.player.x, -- 272
			p.player.y + p.player.depth * DEPTH_Y_SCALE + p.player.h * 0.55, -- 272
			14, -- 272
			PALETTE.sealRedBright, -- 272
			185 -- 272
		) -- 272
		cam:addShake(9.2) -- 273
		cam:addKick(-p.player.facing * 7.5, -2.5) -- 274
		self.visualHitstop = math.max(self.visualHitstop, 0.05) -- 275
	end -- 275
	if ev.rollStarted then -- 275
		self:spawnBurst( -- 279
			p.player.x, -- 279
			p.player.y + p.player.depth * DEPTH_Y_SCALE + 4, -- 279
			7, -- 279
			PALETTE.textDim, -- 279
			82 -- 279
		) -- 279
	end -- 279
	if ev.knockPulse then -- 279
		local ____self_rings_7 = self.rings -- 279
		____self_rings_7[#____self_rings_7 + 1] = { -- 283
			x = ev.knockX, -- 283
			y = ev.knockY, -- 283
			maxR = 52, -- 283
			life = 0.55, -- 283
			maxLife = 0.55, -- 283
			color = PALETTE.amber -- 283
		} -- 283
		local ____self_rings_8 = self.rings -- 283
		____self_rings_8[#____self_rings_8 + 1] = { -- 284
			x = ev.knockX, -- 284
			y = ev.knockY, -- 284
			maxR = 32, -- 284
			life = 0.38, -- 284
			maxLife = 0.38, -- 284
			color = PALETTE.xuanWarm -- 284
		} -- 284
	end -- 284
	if ev.bottleLanded then -- 284
		local ly = ev.bottleLandY -- 288
		local isBrick = p.room.brickX ~= nil and math.abs(ev.bottleLandX - p.room.brickX) <= 36 -- 289
		local ringCol = isBrick and PALETTE.amber or PALETTE.emerald -- 290
		local ____self_rings_9 = self.rings -- 290
		____self_rings_9[#____self_rings_9 + 1] = { -- 291
			x = ev.bottleLandX, -- 291
			y = ly + 4, -- 291
			maxR = isBrick and 96 or 38, -- 291
			life = 0.85, -- 291
			maxLife = 0.85, -- 291
			color = ringCol -- 291
		} -- 291
		local ____self_rings_10 = self.rings -- 291
		____self_rings_10[#____self_rings_10 + 1] = { -- 292
			x = ev.bottleLandX, -- 292
			y = ly + 4, -- 292
			maxR = isBrick and 62 or 22, -- 292
			life = 0.52, -- 292
			maxLife = 0.52, -- 292
			color = PALETTE.xuanWarm -- 292
		} -- 292
		self:spawnBurst( -- 293
			ev.bottleLandX, -- 293
			ly + 6, -- 293
			10, -- 293
			PALETTE.amberDim, -- 293
			120 -- 293
		) -- 293
		cam:addShake(isBrick and 3.5 or 1.5) -- 294
	end -- 294
	if ev.cartJustDocked then -- 294
		local cx = p.cartAxle -- 298
		local cy = p.room.cart.baseY + (p.room.cart.depth or 0) * DEPTH_Y_SCALE + 8 -- 299
		local ____self_rings_11 = self.rings -- 299
		____self_rings_11[#____self_rings_11 + 1] = { -- 300
			x = cx, -- 300
			y = cy, -- 300
			maxR = 58, -- 300
			life = 0.55, -- 300
			maxLife = 0.55, -- 300
			color = PALETTE.emerald -- 300
		} -- 300
		self:spawnBurst( -- 301
			cx, -- 301
			cy, -- 301
			12, -- 301
			PALETTE.amber, -- 301
			115 -- 301
		) -- 301
		cam:addShake(4.8) -- 302
	end -- 302
	if ev.caughtTriggered then -- 302
		self.hitVignette = 0.9 -- 306
		cam:addShake(9) -- 307
	end -- 307
end -- 216
function VfxSystem.prototype.spawnShot(self, t, muzzleOverride) -- 311
	local mx = muzzleOverride ~= nil and muzzleOverride.x or t.x0 -- 312
	local my = muzzleOverride ~= nil and muzzleOverride.y or t.y0 -- 313
	local ____self_tracers_12 = self.tracers -- 313
	____self_tracers_12[#____self_tracers_12 + 1] = { -- 314
		x0 = mx, -- 315
		y0 = my, -- 315
		x1 = t.x1, -- 315
		y1 = t.y1, -- 315
		hit = t.hit, -- 316
		life = 0.16, -- 316
		maxLife = 0.16 -- 316
	} -- 316
	local ____self_plumes_13 = self.plumes -- 316
	____self_plumes_13[#____self_plumes_13 + 1] = { -- 318
		x = mx, -- 319
		y = my, -- 319
		dir = t.x1 >= mx and 1 or -1, -- 319
		life = 0.44, -- 320
		maxLife = 0.44 -- 320
	} -- 320
	local ____self_bursts_14 = self.bursts -- 320
	____self_bursts_14[#____self_bursts_14 + 1] = { -- 322
		x = t.x1, -- 323
		y = t.y1, -- 323
		hit = t.hit, -- 323
		life = 0.28, -- 324
		maxLife = 0.28 -- 324
	} -- 324
	self:spawnBurst( -- 327
		mx, -- 327
		my, -- 327
		5, -- 327
		PALETTE.amberCore, -- 327
		105 -- 327
	) -- 327
	self:spawnBurst( -- 328
		t.x1, -- 328
		t.y1, -- 328
		t.hit and 9 or 6, -- 328
		t.hit and PALETTE.sealRedBright or PALETTE.amberDim, -- 328
		130 -- 328
	) -- 328
end -- 311
function VfxSystem.prototype.spawnBurst(self, wx, wy, count, color, speed) -- 331
	local i = 0 -- 332
	do -- 332
		i = 0 -- 333
		while i < count do -- 333
			local a = self:rand() * math.pi * 2 -- 334
			local s = speed * (0.35 + self:rand() * 0.85) -- 335
			local life = 0.22 + self:rand() * 0.26 -- 336
			local ____self_sparks_15 = self.sparks -- 336
			____self_sparks_15[#____self_sparks_15 + 1] = { -- 337
				x = wx, -- 338
				y = wy, -- 338
				vx = math.cos(a) * s, -- 339
				vy = math.sin(a) * s + 35, -- 340
				life = life, -- 341
				maxLife = life, -- 341
				size = 1.8 + self:rand() * 2.4, -- 342
				color = color -- 343
			} -- 343
			i = i + 1 -- 333
		end -- 333
	end -- 333
end -- 331
function VfxSystem.prototype.update(self, dt, ambient) -- 348
	if self.visualHitstop > 0 then -- 348
		self.visualHitstop = math.max(0, self.visualHitstop - dt) -- 350
		return -- 351
	end -- 351
	self.hitVignette = math.max(0, self.hitVignette - dt * 2.2) -- 353
	self.deflectFlash = math.max(0, self.deflectFlash - dt * 3.2) -- 354
	self.crosshairKick = math.max(0, self.crosshairKick - dt * 48) -- 355
	local w = 0 -- 358
	local i = 0 -- 359
	do -- 359
		i = 0 -- 360
		while i < #self.tracers do -- 360
			local tr = self.tracers[i + 1] -- 361
			tr.life = tr.life - dt -- 362
			if tr.life > 0 then -- 362
				self.tracers[w + 1] = tr -- 364
				w = w + 1 -- 365
			end -- 365
			i = i + 1 -- 360
		end -- 360
	end -- 360
	__TS__ArraySetLength(self.tracers, w) -- 360
	w = 0 -- 371
	do -- 371
		i = 0 -- 372
		while i < #self.plumes do -- 372
			local pl = self.plumes[i + 1] -- 373
			pl.life = pl.life - dt -- 374
			if pl.life > 0 then -- 374
				pl.x = pl.x + pl.dir * 24 * dt * (pl.life / pl.maxLife) -- 376
				pl.y = pl.y + 18 * dt -- 377
				self.plumes[w + 1] = pl -- 378
				w = w + 1 -- 379
			end -- 379
			i = i + 1 -- 372
		end -- 372
	end -- 372
	__TS__ArraySetLength(self.plumes, w) -- 372
	w = 0 -- 385
	do -- 385
		i = 0 -- 386
		while i < #self.bursts do -- 386
			local bu = self.bursts[i + 1] -- 387
			bu.life = bu.life - dt -- 388
			if bu.life > 0 then -- 388
				self.bursts[w + 1] = bu -- 390
				w = w + 1 -- 391
			end -- 391
			i = i + 1 -- 386
		end -- 386
	end -- 386
	__TS__ArraySetLength(self.bursts, w) -- 386
	w = 0 -- 397
	do -- 397
		i = 0 -- 398
		while i < #self.sparks do -- 398
			local sp = self.sparks[i + 1] -- 399
			sp.life = sp.life - dt -- 400
			if sp.life > 0 then -- 400
				sp.vy = sp.vy - 420 * dt -- 402
				sp.x = sp.x + sp.vx * dt -- 403
				sp.y = sp.y + sp.vy * dt -- 404
				if sp.y < 0 then -- 404
					sp.y = 0 -- 406
					sp.vy = -sp.vy * 0.35 -- 407
					sp.vx = sp.vx * 0.7 -- 408
				end -- 408
				self.sparks[w + 1] = sp -- 410
				w = w + 1 -- 411
			end -- 411
			i = i + 1 -- 398
		end -- 398
	end -- 398
	__TS__ArraySetLength(self.sparks, w) -- 398
	w = 0 -- 417
	do -- 417
		i = 0 -- 418
		while i < #self.rings do -- 418
			local rg = self.rings[i + 1] -- 419
			rg.life = rg.life - dt -- 420
			if rg.life > 0 then -- 420
				self.rings[w + 1] = rg -- 422
				w = w + 1 -- 423
			end -- 423
			i = i + 1 -- 418
		end -- 418
	end -- 418
	__TS__ArraySetLength(self.rings, w) -- 418
	w = 0 -- 429
	do -- 429
		i = 0 -- 430
		while i < #self.stepDusts do -- 430
			local sd = self.stepDusts[i + 1] -- 431
			sd.life = sd.life - dt -- 432
			if sd.life > 0 then -- 432
				self.stepDusts[w + 1] = sd -- 434
				w = w + 1 -- 435
			end -- 435
			i = i + 1 -- 430
		end -- 430
	end -- 430
	__TS__ArraySetLength(self.stepDusts, w) -- 430
	do -- 430
		i = 0 -- 441
		while i < #self.motes do -- 441
			local m = self.motes[i + 1] -- 442
			m.phase = m.phase + dt * 2 -- 443
			if ambient == "drizzle" then -- 443
				m.fx = m.fx - dt * 0.14 -- 445
				m.fy = m.fy - dt * 0.72 -- 446
			elseif ambient == "ash" then -- 446
				m.fx = m.fx + (m.vx - 0.035) * dt -- 448
				m.fy = m.fy + m.vy * 0.55 * dt -- 449
			elseif ambient == "spores" then -- 449
				m.fx = m.fx + math.sin(m.phase) * 0.015 * dt -- 451
				m.fy = m.fy + math.cos(m.phase * 0.7) * 0.018 * dt -- 452
			else -- 452
				m.fx = m.fx + math.sin(m.phase * 0.6) * 0.01 * dt -- 454
				m.fy = m.fy + 0.018 * dt -- 455
			end -- 455
			if m.fx < 0 then -- 455
				m.fx = m.fx + 1 -- 457
			end -- 457
			if m.fx > 1 then -- 457
				m.fx = m.fx - 1 -- 458
			end -- 458
			if m.fy < 0 then -- 458
				m.fy = m.fy + 1 -- 459
			end -- 459
			if m.fy > 1 then -- 459
				m.fy = m.fy - 1 -- 460
			end -- 460
			i = i + 1 -- 441
		end -- 441
	end -- 441
end -- 348
function VfxSystem.prototype.drawWorldVfx(self, fgGlow, assets, cam, depthEnabled) -- 465
	if depthEnabled == nil then -- 465
		depthEnabled = false -- 469
	end -- 469
	if self.pendingShot ~= nil then -- 469
		self:spawnShot(self.pendingShot.trace, self.pendingShot.origin) -- 472
		self.pendingShot = nil -- 473
	end -- 473
	local muzzleLayer = depthEnabled and 5100 or 9 -- 475
	local smokeLayer = depthEnabled and 5090 or 8 -- 476
	local impactLayer = depthEnabled and 5100 or 9 -- 477
	local deflectLayer = depthEnabled and 5090 or 8 -- 478
	local ringLayer = depthEnabled and 5085 or 7 -- 479
	local i = 0 -- 482
	do -- 482
		i = 0 -- 483
		while i < #self.tracers do -- 483
			local tr = self.tracers[i + 1] -- 484
			local k = tr.life / tr.maxLife -- 485
			local x0 = cam:sx(tr.x0) -- 486
			local y0 = cam:sy(tr.y0) -- 487
			local x1 = cam:sx(tr.x1) -- 488
			local y1 = cam:sy(tr.y1) -- 489
			local outerCol = tr.hit and PALETTE.sealRedBright or PALETTE.amber -- 490
			fgGlow:drawSegment( -- 493
				Vec2(x0, y0), -- 493
				Vec2(x1, y1), -- 493
				3.2 * k, -- 493
				toColor(outerCol, 88 * k) -- 493
			) -- 493
			fgGlow:drawSegment( -- 494
				Vec2(x0, y0), -- 494
				Vec2(x1, y1), -- 494
				1.3 * k, -- 494
				toColor(PALETTE.amberCore, 195 * k) -- 494
			) -- 494
			if k > 0.4 then -- 494
				local mk = (k - 0.4) / 0.6 -- 498
				local mIdx = math.min( -- 499
					3, -- 499
					math.floor((1 - mk) * 4) -- 499
				) -- 499
				local shotAngle = -math.atan(y1 - y0, x1 - x0) * 180 / math.pi -- 500
				local blastH = math.max( -- 501
					20, -- 501
					cam:len(26 * (0.82 + 0.34 * mk)) -- 501
				) -- 501
				fillRadialGlow( -- 502
					fgGlow, -- 502
					x0, -- 502
					y0, -- 502
					22 * mk, -- 502
					18 * mk, -- 502
					toColor(PALETTE.amberCore, 136 * mk), -- 502
					Color(186, 126, 62, 0), -- 502
					12 -- 502
				) -- 502
				if not assets:tryPlacePath( -- 502
					MUZZLE_CLIPS[mIdx + 1], -- 503
					"vfx_muzzle_" .. tostring(i), -- 503
					x0, -- 503
					y0, -- 503
					blastH * 1.6, -- 503
					blastH, -- 503
					{ -- 503
						anchorX = 0.14, -- 504
						anchorY = 0.48, -- 505
						preserveAspect = true, -- 506
						angle = shotAngle, -- 507
						opacity = math.min(1, mk * 1.2), -- 508
						layer = muzzleLayer -- 509
					} -- 509
				) and not assets:tryPlacePath( -- 509
					"assets/art/vfx_craft_art.clip|vfx_muzzle_blast", -- 510
					"vfx_muzzle_" .. tostring(i), -- 510
					x0, -- 510
					y0, -- 510
					blastH * 1.7, -- 510
					blastH, -- 510
					{ -- 510
						anchorX = 0.14, -- 511
						anchorY = 0.42, -- 512
						preserveAspect = true, -- 513
						angle = shotAngle, -- 514
						opacity = math.min(1, mk * 1.15), -- 515
						smooth = true, -- 516
						layer = muzzleLayer -- 517
					} -- 517
				) then -- 517
					fgGlow:drawSegment( -- 519
						Vec2(x0 - 10 * mk, y0), -- 519
						Vec2(x0 + 10 * mk, y0), -- 519
						1.2, -- 519
						toColor(PALETTE.amberCore, 165 * mk) -- 519
					) -- 519
					fgGlow:drawSegment( -- 520
						Vec2(x0, y0 - 7 * mk), -- 520
						Vec2(x0, y0 + 7 * mk), -- 520
						1, -- 520
						toColor(PALETTE.amber, 145 * mk) -- 520
					) -- 520
				end -- 520
			end -- 520
			if tr.hit then -- 520
				local s = 16 * (1.15 - k * 0.45) -- 525
				fillRadialGlow( -- 526
					fgGlow, -- 526
					x1, -- 526
					y1, -- 526
					s * 1.15, -- 526
					s * 0.9, -- 526
					toColor(PALETTE.sealRedBright, 130 * k), -- 526
					Color(168, 46, 44, 0), -- 526
					12 -- 526
				) -- 526
				fgGlow:drawSegment( -- 527
					Vec2(x1 - s, y1 - s * 0.55), -- 527
					Vec2(x1 + s, y1 + s * 0.55), -- 527
					1.6 * k, -- 527
					toColor(PALETTE.crimsonCore, 185 * k) -- 527
				) -- 527
				fgGlow:drawSegment( -- 528
					Vec2(x1 - s * 0.45, y1 + s * 0.7), -- 528
					Vec2(x1 + s * 0.45, y1 - s * 0.7), -- 528
					1.2 * k, -- 528
					toColor(PALETTE.sealRedBright, 160 * k) -- 528
				) -- 528
			end -- 528
			i = i + 1 -- 483
		end -- 483
	end -- 483
	do -- 483
		i = 0 -- 533
		while i < #self.plumes do -- 533
			local pl = self.plumes[i + 1] -- 534
			local k = pl.life / pl.maxLife -- 535
			local grow = 1 - k -- 536
			local sIdx = math.min( -- 537
				3, -- 537
				math.floor(grow * 4) -- 537
			) -- 537
			local size = cam:len(18 + grow * 30) -- 538
			if not assets:tryPlacePath( -- 538
				SMOKE_CLIPS[sIdx + 1], -- 539
				"vfx_smoke_" .. tostring(i), -- 539
				cam:sx(pl.x), -- 539
				cam:sy(pl.y), -- 539
				size, -- 539
				size, -- 539
				{ -- 539
					anchorX = 0.5, -- 540
					anchorY = 0.5, -- 541
					preserveAspect = true, -- 542
					facing = pl.dir, -- 543
					opacity = k * 0.72, -- 544
					layer = smokeLayer -- 545
				} -- 545
			) then -- 545
				assets:tryPlacePath( -- 547
					"assets/art/vfx_craft_art.clip|vfx_smoke_plume", -- 547
					"vfx_smoke_" .. tostring(i), -- 547
					cam:sx(pl.x), -- 547
					cam:sy(pl.y), -- 547
					size, -- 547
					size, -- 547
					{ -- 547
						anchorX = 0.5, -- 548
						anchorY = 0.5, -- 549
						preserveAspect = true, -- 550
						facing = pl.dir, -- 551
						opacity = k * 0.68, -- 552
						smooth = true, -- 553
						layer = smokeLayer -- 554
					} -- 554
				) -- 554
			end -- 554
			i = i + 1 -- 533
		end -- 533
	end -- 533
	do -- 533
		i = 0 -- 560
		while i < #self.bursts do -- 560
			local bu = self.bursts[i + 1] -- 561
			local k = bu.life / bu.maxLife -- 562
			local size = cam:len(18 + (1 - k) * 22) -- 563
			local clip = bu.hit and HIT_SPARK_CLIP or DEBRIS_CLIP -- 564
			if not assets:tryPlacePath( -- 564
				clip, -- 565
				"vfx_impact_" .. tostring(i), -- 565
				cam:sx(bu.x), -- 565
				cam:sy(bu.y), -- 565
				size, -- 565
				size, -- 565
				{ -- 565
					anchorX = 0.5, -- 566
					anchorY = 0.5, -- 567
					preserveAspect = true, -- 568
					opacity = k * 0.92, -- 569
					layer = impactLayer -- 570
				} -- 570
			) then -- 570
				assets:tryPlacePath( -- 572
					"assets/art/vfx_craft_art.clip|vfx_debris_burst", -- 572
					"vfx_impact_" .. tostring(i), -- 572
					cam:sx(bu.x), -- 572
					cam:sy(bu.y), -- 572
					size, -- 572
					size, -- 572
					{ -- 572
						anchorX = 0.5, -- 573
						anchorY = 0.5, -- 574
						preserveAspect = true, -- 575
						color = bu.hit and Color(246, 174, 152, 255) or Color(235, 224, 206, 255), -- 576
						opacity = k * 0.88, -- 577
						smooth = true, -- 578
						layer = impactLayer -- 579
					} -- 579
				) -- 579
			end -- 579
			i = i + 1 -- 560
		end -- 560
	end -- 560
	if self.deflectFlash > 0 then -- 560
		local k = self.deflectFlash -- 585
		local dy = cam:sy(self.deflectY + (1 - k) * 11) -- 586
		local height = cam:len(22 + (1 - k) * 18) -- 587
		if not assets:tryPlacePath( -- 587
			DEBRIS_CLIP, -- 588
			"blocked", -- 588
			cam:sx(self.deflectX), -- 588
			dy, -- 588
			height, -- 588
			height, -- 588
			{ -- 588
				anchorX = 0.5, -- 589
				anchorY = 0.5, -- 590
				preserveAspect = true, -- 591
				opacity = k * 0.94, -- 592
				layer = deflectLayer -- 593
			} -- 593
		) then -- 593
			assets:tryPlace( -- 595
				"stone_chips", -- 595
				"blocked", -- 595
				cam:sx(self.deflectX), -- 595
				dy, -- 595
				height, -- 595
				height, -- 595
				{opacity = k, layer = deflectLayer} -- 595
			) -- 595
		end -- 595
	end -- 595
	do -- 595
		i = 0 -- 602
		while i < #self.stepDusts do -- 602
			local sd = self.stepDusts[i + 1] -- 603
			local k = sd.life / sd.maxLife -- 604
			local prog = 1 - k -- 605
			local dScale = cam:depthScale(sd.depth, depthEnabled) -- 606
			local sx = cam:sx(sd.x - sd.facing * prog * 9) -- 607
			local sy = cam:sy(sd.y + prog * 1.5, sd.depth) -- 608
			local size = cam:len((11 + prog * 14) * sd.scale) * dScale -- 609
			local clip = STEP_DUST_CLIPS[((sd.wide or prog > 0.45) and 1 or 0) + 1] -- 610
			if not assets:tryPlacePath( -- 610
				clip, -- 611
				"vfx_step_dust_" .. tostring(i), -- 611
				sx, -- 611
				sy, -- 611
				size * 1.3, -- 611
				size, -- 611
				{ -- 611
					anchorX = 0.5, -- 612
					anchorY = 0, -- 613
					preserveAspect = true, -- 614
					facing = sd.facing, -- 615
					opacity = k * 0.72, -- 616
					layer = depthEnabled and depthOrder(sd.depth, 5) or 6 -- 617
				} -- 617
			) then -- 617
				fgGlow:drawEllipse( -- 619
					Vec2(sx, sy + 1), -- 619
					size * 0.42, -- 619
					size * 0.14, -- 619
					Color( -- 619
						166, -- 619
						154, -- 619
						138, -- 619
						math.floor(110 * k + 0.5) -- 619
					) -- 619
				) -- 619
			end -- 619
			i = i + 1 -- 602
		end -- 602
	end -- 602
	do -- 602
		i = 0 -- 624
		while i < #self.rings do -- 624
			local rg = self.rings[i + 1] -- 625
			local prog = 1 - rg.life / rg.maxLife -- 626
			local r = math.max( -- 627
				4, -- 627
				cam:len(rg.maxR) * prog -- 627
			) -- 627
			local alpha = (1 - prog) * 0.8 -- 628
			local rx = cam:sx(rg.x) -- 629
			local ry = cam:sy(rg.y) -- 630
			if not assets:tryPlace( -- 630
				"ink_enso_fine", -- 631
				"vfx_ring_" .. tostring(i), -- 631
				rx, -- 631
				ry, -- 631
				r * 2.35, -- 631
				r * 2.35, -- 631
				{ -- 631
					color = toColor(rg.color), -- 632
					opacity = alpha, -- 632
					angle = prog * 24, -- 632
					layer = ringLayer -- 632
				} -- 632
			) then -- 632
				fgGlow:drawRing( -- 634
					Vec2(rx, ry), -- 634
					math.max(1, r - 1.8), -- 634
					r, -- 634
					Color(0, 0, 0, 0), -- 634
					1.2, -- 634
					toColor(rg.color, alpha * 230) -- 634
				) -- 634
			end -- 634
			i = i + 1 -- 624
		end -- 624
	end -- 624
	do -- 624
		i = 0 -- 639
		while i < #self.sparks do -- 639
			local sp = self.sparks[i + 1] -- 640
			local k = sp.life / sp.maxLife -- 641
			local sx = cam:sx(sp.x) -- 642
			local sy = cam:sy(sp.y) -- 643
			local tx = sx - sp.vx * 0.02 * cam.ppu -- 644
			local ty = sy - sp.vy * 0.02 * cam.ppu -- 645
			fgGlow:drawSegment( -- 646
				Vec2(tx, ty), -- 646
				Vec2(sx, sy), -- 646
				sp.size * k * 0.9, -- 646
				toColor(sp.color, 210 * k) -- 646
			) -- 646
			i = i + 1 -- 639
		end -- 639
	end -- 639
end -- 465
function VfxSystem.prototype.drawScreenVfx(self, fgGlow, w, h, roomKey, drawAmbient) -- 651
	if drawAmbient == nil then -- 651
		drawAmbient = true -- 651
	end -- 651
	local fxScale = math.max( -- 652
		0.45, -- 652
		math.min( -- 652
			2.5, -- 652
			math.min(w / 1280, h / 720) -- 652
		) -- 652
	) -- 652
	if drawAmbient then -- 652
		local theme = themeOf(roomKey) -- 654
		local kind = theme.ambient -- 655
		local i = 0 -- 656
		do -- 656
			i = 0 -- 657
			while i < #self.motes do -- 657
				local m = self.motes[i + 1] -- 658
				local x = m.fx * w -- 659
				local y = m.fy * h -- 660
				local tw = 0.55 + 0.45 * math.sin(m.phase) -- 661
				if kind == "drizzle" then -- 661
					fgGlow:drawSegment( -- 663
						Vec2(x, y), -- 663
						Vec2(x + 4 * fxScale, y + 18 * fxScale), -- 663
						0.85 * fxScale, -- 663
						Color( -- 663
							156, -- 663
							174, -- 663
							188, -- 663
							math.floor(44 * tw + 0.5) -- 663
						) -- 663
					) -- 663
				elseif kind == "ash" then -- 663
					local c = roomKey == "gate" and PALETTE.sealRedBright or PALETTE.amberDim -- 665
					fgGlow:drawDot( -- 666
						Vec2(x, y), -- 666
						m.size * 0.82 * fxScale, -- 666
						toColor(c, 78 * tw) -- 666
					) -- 666
				elseif kind == "spores" then -- 666
					fgGlow:drawDot( -- 668
						Vec2(x, y), -- 668
						m.size * 0.9 * fxScale, -- 668
						toColor(PALETTE.emerald, 82 * tw) -- 668
					) -- 668
				else -- 668
					fgGlow:drawDot( -- 670
						Vec2(x, y), -- 670
						m.size * 0.95 * fxScale, -- 670
						toColor(PALETTE.amberCore, 94 * tw) -- 670
					) -- 670
				end -- 670
				i = i + 1 -- 657
			end -- 657
		end -- 657
	end -- 657
	if self.hitVignette > 0.01 then -- 657
		local a = math.floor(120 * self.hitVignette + 0.5) -- 677
		local edge = math.min(w * 0.14, h * 0.18, 72 * fxScale) -- 678
		fillHGradRect( -- 679
			fgGlow, -- 679
			0, -- 679
			0, -- 679
			edge, -- 679
			h, -- 679
			Color(148, 36, 32, a), -- 679
			Color(148, 36, 32, 0) -- 679
		) -- 679
		fillHGradRect( -- 680
			fgGlow, -- 680
			w - edge, -- 680
			0, -- 680
			edge, -- 680
			h, -- 680
			Color(148, 36, 32, 0), -- 680
			Color(148, 36, 32, a) -- 680
		) -- 680
		fillVGradRect( -- 681
			fgGlow, -- 681
			0, -- 681
			0, -- 681
			w, -- 681
			edge * 0.8, -- 681
			Color(148, 36, 32, a), -- 681
			Color(148, 36, 32, 0) -- 681
		) -- 681
		fillVGradRect( -- 682
			fgGlow, -- 682
			0, -- 682
			h - edge * 0.8, -- 682
			w, -- 682
			edge * 0.8, -- 682
			Color(148, 36, 32, 0), -- 682
			Color(148, 36, 32, a) -- 682
		) -- 682
	end -- 682
end -- 651
return ____exports -- 651