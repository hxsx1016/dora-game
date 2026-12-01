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
local ____theme = require("Script.watch.fe.theme") -- 16
local PALETTE = ____theme.PALETTE -- 18
local fillHGradRect = ____theme.fillHGradRect -- 20
local fillRadialGlow = ____theme.fillRadialGlow -- 21
local fillVGradRect = ____theme.fillVGradRect -- 22
local themeOf = ____theme.themeOf -- 23
local toColor = ____theme.toColor -- 24
local AMBIENT_COUNT = 34 -- 82
____exports.VfxSystem = __TS__Class() -- 84
local VfxSystem = ____exports.VfxSystem -- 84
VfxSystem.name = "VfxSystem" -- 84
function VfxSystem.prototype.____constructor(self) -- 104
	self.sparks = {} -- 85
	self.rings = {} -- 86
	self.tracers = {} -- 87
	self.plumes = {} -- 88
	self.bursts = {} -- 89
	self.motes = {} -- 90
	self.hitVignette = 0 -- 93
	self.deflectFlash = 0 -- 95
	self.deflectX = 0 -- 96
	self.deflectY = 0 -- 97
	self.visualHitstop = 0 -- 99
	self.crosshairKick = 0 -- 101
	self.rngState = 1337 -- 102
	self:initAmbient() -- 105
end -- 104
function VfxSystem.prototype.rand(self) -- 108
	self.rngState = (self.rngState * 1664525 + 1013904223) % 4294967296 -- 109
	return self.rngState / 4294967296 -- 110
end -- 108
function VfxSystem.prototype.initAmbient(self) -- 113
	self.motes = {} -- 114
	local i = 0 -- 115
	do -- 115
		i = 0 -- 116
		while i < AMBIENT_COUNT do -- 116
			local ____self_motes_0 = self.motes -- 116
			____self_motes_0[#____self_motes_0 + 1] = { -- 117
				fx = self:rand(), -- 118
				fy = self:rand(), -- 119
				vx = (self:rand() - 0.5) * 0.04, -- 120
				vy = 0.02 + self:rand() * 0.05, -- 121
				size = 1.2 + self:rand() * 2.2, -- 122
				phase = self:rand() * math.pi * 2 -- 123
			} -- 123
			i = i + 1 -- 116
		end -- 116
	end -- 116
end -- 113
function VfxSystem.prototype.reset(self) -- 128
	self.sparks = {} -- 129
	self.rings = {} -- 130
	self.tracers = {} -- 131
	self.plumes = {} -- 132
	self.bursts = {} -- 133
	self.hitVignette = 0 -- 134
	self.deflectFlash = 0 -- 135
	self.visualHitstop = 0 -- 136
	self.crosshairKick = 0 -- 137
end -- 128
function VfxSystem.prototype.ingest(self, ev, p, cam) -- 141
	if ev.roomChanged then -- 141
		self:reset() -- 143
	end -- 143
	if ev.shotFired and ev.shotTrace ~= nil then -- 143
		self:spawnShot(ev.shotTrace) -- 147
		self.crosshairKick = 12 -- 148
		cam:addShake(ev.shotHit and 6.5 or 3.2) -- 149
		if ev.shotHit then -- 149
			self.visualHitstop = 0.045 -- 151
		end -- 151
	end -- 151
	if ev.enemyKilledX > -5000 then -- 151
		self:spawnBurst( -- 156
			ev.enemyKilledX, -- 156
			ev.enemyKilledY, -- 156
			4, -- 156
			PALETTE.amberDim, -- 156
			75 -- 156
		) -- 156
	end -- 156
	if ev.coverDeflect then -- 156
		self.deflectFlash = 1 -- 160
		self.deflectX = p.player.x + p.player.facing * 16 -- 161
		self.deflectY = p.player.y + p.player.depth * DEPTH_Y_SCALE + p.player.h * 0.48 -- 162
		local nearest = 48 -- 163
		for ____, solid in ipairs(p.room.solids) do -- 164
			local edge = p.player.x < solid.x and solid.x or solid.x + solid.w -- 165
			local gap = math.abs(p.player.x - edge) -- 166
			if not solid.passable and not solid.decorative and solid.y <= p.player.y + 2 and solid.h <= 64 and gap < nearest and overlapsDepth(p.player.depth, solid.depth, ACTOR_DEPTH_HALF) then -- 166
				nearest = gap -- 169
				self.deflectX = edge -- 170
				local ____solid_y_3 = solid.y -- 171
				local ____opt_1 = solid.depth -- 171
				self.deflectY = ____solid_y_3 + (____opt_1 and ____opt_1.min or 0) * DEPTH_Y_SCALE + solid.h * 0.86 -- 171
			end -- 171
		end -- 171
		self:spawnBurst( -- 174
			self.deflectX, -- 174
			self.deflectY, -- 174
			8, -- 174
			PALETTE.amberDim, -- 174
			115 -- 174
		) -- 174
		cam:addShake(2.6) -- 175
	end -- 175
	if ev.playerHit then -- 175
		self.hitVignette = 1 -- 179
		self:spawnBurst( -- 180
			p.player.x, -- 180
			p.player.y + p.player.depth * DEPTH_Y_SCALE + p.player.h * 0.55, -- 180
			14, -- 180
			PALETTE.sealRedBright, -- 180
			185 -- 180
		) -- 180
		cam:addShake(10) -- 181
		self.visualHitstop = 0.055 -- 182
	end -- 182
	if ev.rollStarted then -- 182
		self:spawnBurst( -- 186
			p.player.x, -- 186
			p.player.y + p.player.depth * DEPTH_Y_SCALE + 4, -- 186
			7, -- 186
			PALETTE.textDim, -- 186
			82 -- 186
		) -- 186
	end -- 186
	if ev.knockPulse then -- 186
		local ____self_rings_4 = self.rings -- 186
		____self_rings_4[#____self_rings_4 + 1] = { -- 190
			x = ev.knockX, -- 190
			y = ev.knockY, -- 190
			maxR = 52, -- 190
			life = 0.55, -- 190
			maxLife = 0.55, -- 190
			color = PALETTE.amber -- 190
		} -- 190
		local ____self_rings_5 = self.rings -- 190
		____self_rings_5[#____self_rings_5 + 1] = { -- 191
			x = ev.knockX, -- 191
			y = ev.knockY, -- 191
			maxR = 32, -- 191
			life = 0.38, -- 191
			maxLife = 0.38, -- 191
			color = PALETTE.xuanWarm -- 191
		} -- 191
	end -- 191
	if ev.bottleLanded then -- 191
		local ly = ev.bottleLandY -- 195
		local isBrick = p.room.brickX ~= nil and math.abs(ev.bottleLandX - p.room.brickX) <= 36 -- 196
		local ringCol = isBrick and PALETTE.amber or PALETTE.emerald -- 197
		local ____self_rings_6 = self.rings -- 197
		____self_rings_6[#____self_rings_6 + 1] = { -- 198
			x = ev.bottleLandX, -- 198
			y = ly + 4, -- 198
			maxR = isBrick and 96 or 38, -- 198
			life = 0.85, -- 198
			maxLife = 0.85, -- 198
			color = ringCol -- 198
		} -- 198
		local ____self_rings_7 = self.rings -- 198
		____self_rings_7[#____self_rings_7 + 1] = { -- 199
			x = ev.bottleLandX, -- 199
			y = ly + 4, -- 199
			maxR = isBrick and 62 or 22, -- 199
			life = 0.52, -- 199
			maxLife = 0.52, -- 199
			color = PALETTE.xuanWarm -- 199
		} -- 199
		self:spawnBurst( -- 200
			ev.bottleLandX, -- 200
			ly + 6, -- 200
			10, -- 200
			PALETTE.amberDim, -- 200
			120 -- 200
		) -- 200
		cam:addShake(isBrick and 3.5 or 1.5) -- 201
	end -- 201
	if ev.cartJustDocked then -- 201
		local cx = p.cartAxle -- 205
		local cy = p.room.cart.baseY + (p.room.cart.depth or 0) * DEPTH_Y_SCALE + 8 -- 206
		local ____self_rings_8 = self.rings -- 206
		____self_rings_8[#____self_rings_8 + 1] = { -- 207
			x = cx, -- 207
			y = cy, -- 207
			maxR = 58, -- 207
			life = 0.55, -- 207
			maxLife = 0.55, -- 207
			color = PALETTE.emerald -- 207
		} -- 207
		self:spawnBurst( -- 208
			cx, -- 208
			cy, -- 208
			12, -- 208
			PALETTE.amber, -- 208
			115 -- 208
		) -- 208
		cam:addShake(4.8) -- 209
	end -- 209
	if ev.caughtTriggered then -- 209
		self.hitVignette = 0.9 -- 213
		cam:addShake(9) -- 214
	end -- 214
end -- 141
function VfxSystem.prototype.spawnShot(self, t) -- 218
	local ____self_tracers_9 = self.tracers -- 218
	____self_tracers_9[#____self_tracers_9 + 1] = { -- 219
		x0 = t.x0, -- 220
		y0 = t.y0, -- 220
		x1 = t.x1, -- 220
		y1 = t.y1, -- 220
		hit = t.hit, -- 221
		life = 0.16, -- 221
		maxLife = 0.16 -- 221
	} -- 221
	local ____self_plumes_10 = self.plumes -- 221
	____self_plumes_10[#____self_plumes_10 + 1] = { -- 223
		x = t.x0, -- 224
		y = t.y0, -- 224
		dir = t.x1 >= t.x0 and 1 or -1, -- 224
		life = 0.44, -- 225
		maxLife = 0.44 -- 225
	} -- 225
	local ____self_bursts_11 = self.bursts -- 225
	____self_bursts_11[#____self_bursts_11 + 1] = { -- 227
		x = t.x1, -- 228
		y = t.y1, -- 228
		hit = t.hit, -- 228
		life = 0.28, -- 229
		maxLife = 0.28 -- 229
	} -- 229
	self:spawnBurst( -- 232
		t.x0, -- 232
		t.y0, -- 232
		5, -- 232
		PALETTE.amberCore, -- 232
		105 -- 232
	) -- 232
	self:spawnBurst( -- 233
		t.x1, -- 233
		t.y1, -- 233
		t.hit and 9 or 6, -- 233
		t.hit and PALETTE.sealRedBright or PALETTE.amberDim, -- 233
		130 -- 233
	) -- 233
end -- 218
function VfxSystem.prototype.spawnBurst(self, wx, wy, count, color, speed) -- 236
	local i = 0 -- 237
	do -- 237
		i = 0 -- 238
		while i < count do -- 238
			local a = self:rand() * math.pi * 2 -- 239
			local s = speed * (0.35 + self:rand() * 0.85) -- 240
			local life = 0.22 + self:rand() * 0.26 -- 241
			local ____self_sparks_12 = self.sparks -- 241
			____self_sparks_12[#____self_sparks_12 + 1] = { -- 242
				x = wx, -- 243
				y = wy, -- 243
				vx = math.cos(a) * s, -- 244
				vy = math.sin(a) * s + 35, -- 245
				life = life, -- 246
				maxLife = life, -- 246
				size = 1.8 + self:rand() * 2.4, -- 247
				color = color -- 248
			} -- 248
			i = i + 1 -- 238
		end -- 238
	end -- 238
end -- 236
function VfxSystem.prototype.update(self, dt, ambient) -- 253
	if self.visualHitstop > 0 then -- 253
		self.visualHitstop = math.max(0, self.visualHitstop - dt) -- 255
		return -- 256
	end -- 256
	self.hitVignette = math.max(0, self.hitVignette - dt * 2.2) -- 258
	self.deflectFlash = math.max(0, self.deflectFlash - dt * 3.2) -- 259
	self.crosshairKick = math.max(0, self.crosshairKick - dt * 48) -- 260
	local w = 0 -- 263
	local i = 0 -- 264
	do -- 264
		i = 0 -- 265
		while i < #self.tracers do -- 265
			local tr = self.tracers[i + 1] -- 266
			tr.life = tr.life - dt -- 267
			if tr.life > 0 then -- 267
				self.tracers[w + 1] = tr -- 269
				w = w + 1 -- 270
			end -- 270
			i = i + 1 -- 265
		end -- 265
	end -- 265
	__TS__ArraySetLength(self.tracers, w) -- 265
	w = 0 -- 276
	do -- 276
		i = 0 -- 277
		while i < #self.plumes do -- 277
			local pl = self.plumes[i + 1] -- 278
			pl.life = pl.life - dt -- 279
			if pl.life > 0 then -- 279
				pl.x = pl.x + pl.dir * 24 * dt * (pl.life / pl.maxLife) -- 281
				pl.y = pl.y + 18 * dt -- 282
				self.plumes[w + 1] = pl -- 283
				w = w + 1 -- 284
			end -- 284
			i = i + 1 -- 277
		end -- 277
	end -- 277
	__TS__ArraySetLength(self.plumes, w) -- 277
	w = 0 -- 290
	do -- 290
		i = 0 -- 291
		while i < #self.bursts do -- 291
			local bu = self.bursts[i + 1] -- 292
			bu.life = bu.life - dt -- 293
			if bu.life > 0 then -- 293
				self.bursts[w + 1] = bu -- 295
				w = w + 1 -- 296
			end -- 296
			i = i + 1 -- 291
		end -- 291
	end -- 291
	__TS__ArraySetLength(self.bursts, w) -- 291
	w = 0 -- 302
	do -- 302
		i = 0 -- 303
		while i < #self.sparks do -- 303
			local sp = self.sparks[i + 1] -- 304
			sp.life = sp.life - dt -- 305
			if sp.life > 0 then -- 305
				sp.vy = sp.vy - 420 * dt -- 307
				sp.x = sp.x + sp.vx * dt -- 308
				sp.y = sp.y + sp.vy * dt -- 309
				if sp.y < 0 then -- 309
					sp.y = 0 -- 311
					sp.vy = -sp.vy * 0.35 -- 312
					sp.vx = sp.vx * 0.7 -- 313
				end -- 313
				self.sparks[w + 1] = sp -- 315
				w = w + 1 -- 316
			end -- 316
			i = i + 1 -- 303
		end -- 303
	end -- 303
	__TS__ArraySetLength(self.sparks, w) -- 303
	w = 0 -- 322
	do -- 322
		i = 0 -- 323
		while i < #self.rings do -- 323
			local rg = self.rings[i + 1] -- 324
			rg.life = rg.life - dt -- 325
			if rg.life > 0 then -- 325
				self.rings[w + 1] = rg -- 327
				w = w + 1 -- 328
			end -- 328
			i = i + 1 -- 323
		end -- 323
	end -- 323
	__TS__ArraySetLength(self.rings, w) -- 323
	do -- 323
		i = 0 -- 334
		while i < #self.motes do -- 334
			local m = self.motes[i + 1] -- 335
			m.phase = m.phase + dt * 2 -- 336
			if ambient == "drizzle" then -- 336
				m.fx = m.fx - dt * 0.14 -- 338
				m.fy = m.fy - dt * 0.72 -- 339
			elseif ambient == "ash" then -- 339
				m.fx = m.fx + (m.vx - 0.035) * dt -- 341
				m.fy = m.fy + m.vy * 0.55 * dt -- 342
			elseif ambient == "spores" then -- 342
				m.fx = m.fx + math.sin(m.phase) * 0.015 * dt -- 344
				m.fy = m.fy + math.cos(m.phase * 0.7) * 0.018 * dt -- 345
			else -- 345
				m.fx = m.fx + math.sin(m.phase * 0.6) * 0.01 * dt -- 347
				m.fy = m.fy + 0.018 * dt -- 348
			end -- 348
			if m.fx < 0 then -- 348
				m.fx = m.fx + 1 -- 350
			end -- 350
			if m.fx > 1 then -- 350
				m.fx = m.fx - 1 -- 351
			end -- 351
			if m.fy < 0 then -- 351
				m.fy = m.fy + 1 -- 352
			end -- 352
			if m.fy > 1 then -- 352
				m.fy = m.fy - 1 -- 353
			end -- 353
			i = i + 1 -- 334
		end -- 334
	end -- 334
end -- 253
function VfxSystem.prototype.drawWorldVfx(self, fgGlow, assets, cam) -- 358
	local i = 0 -- 360
	do -- 360
		i = 0 -- 361
		while i < #self.tracers do -- 361
			local tr = self.tracers[i + 1] -- 362
			local k = tr.life / tr.maxLife -- 363
			local x0 = cam:sx(tr.x0) -- 364
			local y0 = cam:sy(tr.y0) -- 365
			local x1 = cam:sx(tr.x1) -- 366
			local y1 = cam:sy(tr.y1) -- 367
			local outerCol = tr.hit and PALETTE.sealRedBright or PALETTE.amber -- 368
			fgGlow:drawSegment( -- 371
				Vec2(x0, y0), -- 371
				Vec2(x1, y1), -- 371
				3.2 * k, -- 371
				toColor(outerCol, 88 * k) -- 371
			) -- 371
			fgGlow:drawSegment( -- 372
				Vec2(x0, y0), -- 372
				Vec2(x1, y1), -- 372
				1.3 * k, -- 372
				toColor(PALETTE.amberCore, 195 * k) -- 372
			) -- 372
			if k > 0.45 then -- 372
				local mk = (k - 0.45) / 0.55 -- 376
				local shotAngle = -math.atan(y1 - y0, x1 - x0) * 180 / math.pi -- 377
				local blastH = math.max( -- 378
					18, -- 378
					cam:len(22 * (0.78 + 0.32 * mk)) -- 378
				) -- 378
				fillRadialGlow( -- 379
					fgGlow, -- 379
					x0, -- 379
					y0, -- 379
					20 * mk, -- 379
					16 * mk, -- 379
					toColor(PALETTE.amberCore, 128 * mk), -- 379
					Color(186, 126, 62, 0), -- 379
					12 -- 379
				) -- 379
				if not assets:tryPlacePath( -- 379
					"assets/art/vfx_craft_art.clip|vfx_muzzle_blast", -- 380
					"vfx_muzzle_" .. tostring(i), -- 380
					x0, -- 380
					y0, -- 380
					blastH * 1.7, -- 380
					blastH, -- 380
					{ -- 380
						anchorX = 0.14, -- 381
						anchorY = 0.42, -- 382
						preserveAspect = true, -- 383
						angle = shotAngle, -- 384
						opacity = math.min(1, mk * 1.15), -- 385
						smooth = true, -- 386
						layer = 9 -- 387
					} -- 387
				) then -- 387
					fgGlow:drawSegment( -- 389
						Vec2(x0 - 10 * mk, y0), -- 389
						Vec2(x0 + 10 * mk, y0), -- 389
						1.2, -- 389
						toColor(PALETTE.amberCore, 165 * mk) -- 389
					) -- 389
					fgGlow:drawSegment( -- 390
						Vec2(x0, y0 - 7 * mk), -- 390
						Vec2(x0, y0 + 7 * mk), -- 390
						1, -- 390
						toColor(PALETTE.amber, 145 * mk) -- 390
					) -- 390
				end -- 390
			end -- 390
			if tr.hit then -- 390
				local s = 16 * (1.15 - k * 0.45) -- 395
				fillRadialGlow( -- 396
					fgGlow, -- 396
					x1, -- 396
					y1, -- 396
					s * 1.15, -- 396
					s * 0.9, -- 396
					toColor(PALETTE.sealRedBright, 130 * k), -- 396
					Color(168, 46, 44, 0), -- 396
					12 -- 396
				) -- 396
				fgGlow:drawSegment( -- 397
					Vec2(x1 - s, y1 - s * 0.55), -- 397
					Vec2(x1 + s, y1 + s * 0.55), -- 397
					1.6 * k, -- 397
					toColor(PALETTE.crimsonCore, 185 * k) -- 397
				) -- 397
				fgGlow:drawSegment( -- 398
					Vec2(x1 - s * 0.45, y1 + s * 0.7), -- 398
					Vec2(x1 + s * 0.45, y1 - s * 0.7), -- 398
					1.2 * k, -- 398
					toColor(PALETTE.sealRedBright, 160 * k) -- 398
				) -- 398
			end -- 398
			i = i + 1 -- 361
		end -- 361
	end -- 361
	do -- 361
		i = 0 -- 403
		while i < #self.plumes do -- 403
			local pl = self.plumes[i + 1] -- 404
			local k = pl.life / pl.maxLife -- 405
			local grow = 1 - k -- 406
			local size = cam:len(18 + grow * 28) -- 407
			assets:tryPlacePath( -- 408
				"assets/art/vfx_craft_art.clip|vfx_smoke_plume", -- 408
				"vfx_smoke_" .. tostring(i), -- 408
				cam:sx(pl.x), -- 408
				cam:sy(pl.y), -- 408
				size, -- 408
				size, -- 408
				{ -- 408
					anchorX = 0.5, -- 409
					anchorY = 0.5, -- 410
					preserveAspect = true, -- 411
					facing = pl.dir, -- 412
					opacity = k * 0.68, -- 413
					smooth = true, -- 414
					layer = 8 -- 415
				} -- 415
			) -- 415
			i = i + 1 -- 403
		end -- 403
	end -- 403
	do -- 403
		i = 0 -- 420
		while i < #self.bursts do -- 420
			local bu = self.bursts[i + 1] -- 421
			local k = bu.life / bu.maxLife -- 422
			local size = cam:len(16 + (1 - k) * 20) -- 423
			assets:tryPlacePath( -- 424
				"assets/art/vfx_craft_art.clip|vfx_debris_burst", -- 424
				"vfx_impact_" .. tostring(i), -- 424
				cam:sx(bu.x), -- 424
				cam:sy(bu.y), -- 424
				size, -- 424
				size, -- 424
				{ -- 424
					anchorX = 0.5, -- 425
					anchorY = 0.5, -- 426
					preserveAspect = true, -- 427
					color = bu.hit and Color(246, 174, 152, 255) or Color(235, 224, 206, 255), -- 428
					opacity = k * 0.88, -- 429
					smooth = true, -- 430
					layer = 9 -- 431
				} -- 431
			) -- 431
			i = i + 1 -- 420
		end -- 420
	end -- 420
	if self.deflectFlash > 0 then -- 420
		local k = self.deflectFlash -- 436
		local dy = cam:sy(self.deflectY + (1 - k) * 11) -- 437
		local height = cam:len(22 + (1 - k) * 16) -- 438
		if not assets:tryPlacePath( -- 438
			"assets/art/vfx_craft_art.clip|vfx_debris_burst", -- 439
			"blocked", -- 439
			cam:sx(self.deflectX), -- 439
			dy, -- 439
			height, -- 439
			height, -- 439
			{ -- 439
				anchorX = 0.5, -- 440
				anchorY = 0.5, -- 441
				preserveAspect = true, -- 442
				opacity = k * 0.92, -- 443
				smooth = true, -- 444
				layer = 8 -- 445
			} -- 445
		) then -- 445
			assets:tryPlace( -- 447
				"stone_chips", -- 447
				"blocked", -- 447
				cam:sx(self.deflectX), -- 447
				dy, -- 447
				height, -- 447
				height, -- 447
				{opacity = k, layer = 8} -- 447
			) -- 447
		end -- 447
	end -- 447
	do -- 447
		i = 0 -- 454
		while i < #self.rings do -- 454
			local rg = self.rings[i + 1] -- 455
			local prog = 1 - rg.life / rg.maxLife -- 456
			local r = math.max( -- 457
				4, -- 457
				cam:len(rg.maxR) * prog -- 457
			) -- 457
			local alpha = (1 - prog) * 0.8 -- 458
			local rx = cam:sx(rg.x) -- 459
			local ry = cam:sy(rg.y) -- 460
			if not assets:tryPlace( -- 460
				"ink_enso_fine", -- 461
				"vfx_ring_" .. tostring(i), -- 461
				rx, -- 461
				ry, -- 461
				r * 2.35, -- 461
				r * 2.35, -- 461
				{ -- 461
					color = toColor(rg.color), -- 462
					opacity = alpha, -- 462
					angle = prog * 24, -- 462
					layer = 7 -- 462
				} -- 462
			) then -- 462
				fgGlow:drawRing( -- 464
					Vec2(rx, ry), -- 464
					math.max(1, r - 1.8), -- 464
					r, -- 464
					Color(0, 0, 0, 0), -- 464
					1.2, -- 464
					toColor(rg.color, alpha * 230) -- 464
				) -- 464
			end -- 464
			i = i + 1 -- 454
		end -- 454
	end -- 454
	do -- 454
		i = 0 -- 469
		while i < #self.sparks do -- 469
			local sp = self.sparks[i + 1] -- 470
			local k = sp.life / sp.maxLife -- 471
			local sx = cam:sx(sp.x) -- 472
			local sy = cam:sy(sp.y) -- 473
			local tx = sx - sp.vx * 0.02 * cam.ppu -- 474
			local ty = sy - sp.vy * 0.02 * cam.ppu -- 475
			fgGlow:drawSegment( -- 476
				Vec2(tx, ty), -- 476
				Vec2(sx, sy), -- 476
				sp.size * k * 0.9, -- 476
				toColor(sp.color, 210 * k) -- 476
			) -- 476
			i = i + 1 -- 469
		end -- 469
	end -- 469
end -- 358
function VfxSystem.prototype.drawScreenVfx(self, fgGlow, w, h, roomKey) -- 481
	local theme = themeOf(roomKey) -- 482
	local kind = theme.ambient -- 483
	local i = 0 -- 484
	do -- 484
		i = 0 -- 485
		while i < #self.motes do -- 485
			local m = self.motes[i + 1] -- 486
			local x = m.fx * w -- 487
			local y = m.fy * h -- 488
			local tw = 0.55 + 0.45 * math.sin(m.phase) -- 489
			if kind == "drizzle" then -- 489
				fgGlow:drawSegment( -- 491
					Vec2(x, y), -- 491
					Vec2(x + 4, y + 18), -- 491
					0.85, -- 491
					Color( -- 491
						156, -- 491
						174, -- 491
						188, -- 491
						math.floor(44 * tw + 0.5) -- 491
					) -- 491
				) -- 491
			elseif kind == "ash" then -- 491
				local c = roomKey == "gate" and PALETTE.sealRedBright or PALETTE.amberDim -- 493
				fgGlow:drawDot( -- 494
					Vec2(x, y), -- 494
					m.size * 0.82, -- 494
					toColor(c, 78 * tw) -- 494
				) -- 494
			elseif kind == "spores" then -- 494
				fgGlow:drawDot( -- 496
					Vec2(x, y), -- 496
					m.size * 0.9, -- 496
					toColor(PALETTE.emerald, 82 * tw) -- 496
				) -- 496
			else -- 496
				fgGlow:drawDot( -- 498
					Vec2(x, y), -- 498
					m.size * 0.95, -- 498
					toColor(PALETTE.amberCore, 94 * tw) -- 498
				) -- 498
			end -- 498
			i = i + 1 -- 485
		end -- 485
	end -- 485
	if self.hitVignette > 0.01 then -- 485
		local a = math.floor(120 * self.hitVignette + 0.5) -- 504
		local edge = 72 -- 505
		fillHGradRect( -- 506
			fgGlow, -- 506
			0, -- 506
			0, -- 506
			edge, -- 506
			h, -- 506
			Color(148, 36, 32, a), -- 506
			Color(148, 36, 32, 0) -- 506
		) -- 506
		fillHGradRect( -- 507
			fgGlow, -- 507
			w - edge, -- 507
			0, -- 507
			edge, -- 507
			h, -- 507
			Color(148, 36, 32, 0), -- 507
			Color(148, 36, 32, a) -- 507
		) -- 507
		fillVGradRect( -- 508
			fgGlow, -- 508
			0, -- 508
			0, -- 508
			w, -- 508
			edge * 0.8, -- 508
			Color(148, 36, 32, a), -- 508
			Color(148, 36, 32, 0) -- 508
		) -- 508
		fillVGradRect( -- 509
			fgGlow, -- 509
			0, -- 509
			h - edge * 0.8, -- 509
			w, -- 509
			edge * 0.8, -- 509
			Color(148, 36, 32, 0), -- 509
			Color(148, 36, 32, a) -- 509
		) -- 509
	end -- 509
end -- 481
return ____exports -- 481