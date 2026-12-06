-- [ts]: xiaoman3d_vfx.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 11
local Color = ____Dora.Color -- 11
local Color3 = ____Dora.Color3 -- 11
local Model3D = ____Dora.Model3D -- 11
local Node3D = ____Dora.Node3D -- 11
local Vec3 = ____Dora.Vec3 -- 11
local ____play = require("Script.watch.play") -- 12
local BOTTLE_FLY_TIME = ____play.BOTTLE_FLY_TIME -- 12
local GRAVITY = ____play.GRAVITY -- 12
local PATH_ORB = "assets/xiaoman3d/vfx_orb.glb" -- 14
local PATH_RING = "assets/xiaoman3d/vfx_ring.glb" -- 15
local PATH_SHARD = "assets/xiaoman3d/vfx_shard.glb" -- 16
local AIM_BEAD_COUNT = 18 -- 18
local MAX_RINGS = 6 -- 19
local MAX_SHARDS = 28 -- 20
local MAX_MOTES = 16 -- 21
local MAX_WISPS = 14 -- 22
local function mountPoolModel(parent, path) -- 70
	local m = Model3D(path) -- 71
	if m.parent ~= nil then -- 71
		m:removeFromParent(false) -- 73
	end -- 73
	parent:addChild(m) -- 75
	m.visible = false -- 76
	return m -- 77
end -- 70
local function tintModel(m, r, g, b, a) -- 80
	if a == nil then -- 80
		a = 255 -- 80
	end -- 80
	local mat = m:getMaterial(0) -- 81
	if mat ~= nil then -- 81
		mat.baseColor = Color(r, g, b, a) -- 83
		mat.emissive = Color3(r, g, b) -- 84
	end -- 84
end -- 80
local function clamp01(v) -- 88
	if v <= 0 then -- 88
		return 0 -- 89
	end -- 89
	if v >= 1 then -- 89
		return 1 -- 90
	end -- 90
	return v -- 91
end -- 88
____exports.Xiaoman3DVfx = __TS__Class() -- 94
local Xiaoman3DVfx = ____exports.Xiaoman3DVfx -- 94
Xiaoman3DVfx.name = "Xiaoman3DVfx" -- 94
function Xiaoman3DVfx.prototype.____constructor(self, root) -- 108
	self.container = Node3D() -- 95
	self.aimBeads = {} -- 96
	self.ringPool = {} -- 98
	self.shardPool = {} -- 99
	self.motePool = {} -- 100
	self.wispPool = {} -- 101
	self.rings = {} -- 103
	self.shards = {} -- 104
	self.wisps = {} -- 105
	self.time = 0 -- 106
	root:addChild(self.container) -- 109
end -- 108
function Xiaoman3DVfx.prototype.clear(self) -- 112
	self.rings = {} -- 113
	self.shards = {} -- 114
	self.wisps = {} -- 115
	self:hideAll() -- 116
end -- 112
function Xiaoman3DVfx.prototype.hideAll(self) -- 119
	local i = 0 -- 120
	do -- 120
		i = 0 -- 121
		while i < #self.aimBeads do -- 121
			self.aimBeads[i + 1].visible = false -- 121
			i = i + 1 -- 121
		end -- 121
	end -- 121
	if self.aimRing ~= nil then -- 121
		self.aimRing.visible = false -- 122
	end -- 122
	do -- 122
		i = 0 -- 123
		while i < #self.ringPool do -- 123
			self.ringPool[i + 1].visible = false -- 123
			i = i + 1 -- 123
		end -- 123
	end -- 123
	do -- 123
		i = 0 -- 124
		while i < #self.shardPool do -- 124
			self.shardPool[i + 1].visible = false -- 124
			i = i + 1 -- 124
		end -- 124
	end -- 124
	do -- 124
		i = 0 -- 125
		while i < #self.motePool do -- 125
			self.motePool[i + 1].visible = false -- 125
			i = i + 1 -- 125
		end -- 125
	end -- 125
	do -- 125
		i = 0 -- 126
		while i < #self.wispPool do -- 126
			self.wispPool[i + 1].visible = false -- 126
			i = i + 1 -- 126
		end -- 126
	end -- 126
end -- 119
function Xiaoman3DVfx.prototype.getActiveRingCount(self) -- 129
	return #self.rings -- 130
end -- 129
function Xiaoman3DVfx.prototype.spawnBottleImpact(self, x, y, depth, kind) -- 133
	if kind == "iron" then -- 133
		local ____self_rings_0 = self.rings -- 133
		____self_rings_0[#____self_rings_0 + 1] = { -- 135
			x = x, -- 135
			y = y, -- 135
			depth = depth, -- 135
			age = 0, -- 135
			duration = 1.05, -- 135
			maxRadius = 96, -- 135
			kind = kind -- 135
		} -- 135
		local ____self_rings_1 = self.rings -- 135
		____self_rings_1[#____self_rings_1 + 1] = { -- 136
			x = x, -- 136
			y = y, -- 136
			depth = depth, -- 136
			age = -0.22, -- 136
			duration = 1.15, -- 136
			maxRadius = 122, -- 136
			kind = kind -- 136
		} -- 136
	elseif kind == "brick" then -- 136
		local ____self_rings_2 = self.rings -- 136
		____self_rings_2[#____self_rings_2 + 1] = { -- 138
			x = x, -- 138
			y = y, -- 138
			depth = depth, -- 138
			age = 0, -- 138
			duration = 0.62, -- 138
			maxRadius = 68, -- 138
			kind = kind -- 138
		} -- 138
	else -- 138
		local ____self_rings_3 = self.rings -- 138
		____self_rings_3[#____self_rings_3 + 1] = { -- 140
			x = x, -- 140
			y = y, -- 140
			depth = depth, -- 140
			age = 0, -- 140
			duration = 0.45, -- 140
			maxRadius = 26, -- 140
			kind = kind -- 140
		} -- 140
	end -- 140
	local count = kind == "soft" and 5 or 10 -- 143
	local colR = kind == "iron" and 216 or (kind == "brick" and 204 or 118) -- 144
	local colG = kind == "iron" and 230 or (kind == "brick" and 154 or 98) -- 145
	local colB = kind == "iron" and 246 or (kind == "brick" and 108 or 76) -- 146
	local i = 0 -- 147
	do -- 147
		i = 0 -- 148
		while i < count do -- 148
			local frac = i / count - 0.5 -- 149
			local zSign = (i % 2 == 0 and 1 or -1) * (0.4 + i % 3 * 0.25) -- 150
			local ____self_shards_4 = self.shards -- 150
			____self_shards_4[#____self_shards_4 + 1] = { -- 151
				x = x + frac * 10, -- 152
				y = y + 4, -- 153
				depth = depth, -- 154
				vx = frac * (kind == "soft" and 45 or 145), -- 155
				vy = (kind == "soft" and 52 or 122) + i % 3 * 28, -- 156
				vz = zSign * (kind == "soft" and 25 or 68), -- 157
				rx = i * 37, -- 158
				ry = i * 53, -- 159
				rz = i * 29, -- 160
				vrx = 340 * (i % 2 == 0 and 1 or -1), -- 161
				vry = 280, -- 162
				vrz = 420 * (i % 3 == 0 and -1 or 1), -- 163
				life = 0, -- 164
				maxLife = kind == "soft" and 0.36 or 0.52, -- 165
				scale = kind == "soft" and 0.72 or 1, -- 166
				r = colR, -- 167
				g = colG, -- 168
				b = colB -- 169
			} -- 169
			i = i + 1 -- 148
		end -- 148
	end -- 148
end -- 133
function Xiaoman3DVfx.prototype.spawnWoodSplinters(self, x, y, depth) -- 174
	local k = 0 -- 175
	do -- 175
		k = 0 -- 176
		while k < 6 do -- 176
			local f = k / 6 - 0.5 -- 177
			local ____self_shards_5 = self.shards -- 177
			____self_shards_5[#____self_shards_5 + 1] = { -- 178
				x = x + f * 12, -- 179
				y = y + 3, -- 180
				depth = depth, -- 181
				vx = f * 95, -- 182
				vy = 70 + k % 3 * 24, -- 183
				vz = (k % 2 == 0 and 1 or -1) * 42, -- 184
				rx = k * 41, -- 185
				ry = k * 23, -- 186
				rz = k * 67, -- 187
				vrx = 360, -- 188
				vry = -280, -- 189
				vrz = 450, -- 190
				life = 0, -- 191
				maxLife = 0.44, -- 192
				scale = 0.82, -- 193
				r = 162, -- 194
				g = 134, -- 195
				b = 98 -- 196
			} -- 196
			k = k + 1 -- 176
		end -- 176
	end -- 176
end -- 174
function Xiaoman3DVfx.prototype.spawnBushLeaves(self, x, y, depth) -- 202
	local k = 0 -- 203
	do -- 203
		k = 0 -- 204
		while k < 4 do -- 204
			local f = k / 4 - 0.375 -- 205
			local ____self_shards_6 = self.shards -- 205
			____self_shards_6[#____self_shards_6 + 1] = { -- 206
				x = x + f * 16, -- 207
				y = y + 18 + k % 2 * 10, -- 208
				depth = depth + (k % 2 == 0 and 8 or -8), -- 209
				vx = f * 48, -- 210
				vy = 42 + k % 3 * 14, -- 211
				vz = (k % 2 == 0 and 1 or -1) * 26, -- 212
				rx = k * 33, -- 213
				ry = k * 57, -- 214
				rz = k * 19, -- 215
				vrx = 180, -- 216
				vry = -210, -- 217
				vrz = 240, -- 218
				life = 0, -- 219
				maxLife = 0.58, -- 220
				scale = 0.62, -- 221
				r = 108, -- 222
				g = 172, -- 223
				b = 138 -- 224
			} -- 224
			k = k + 1 -- 204
		end -- 204
	end -- 204
end -- 202
function Xiaoman3DVfx.prototype.spawnKnockDust(self, worldX, worldY, worldZ) -- 229
	local k = 0 -- 230
	do -- 230
		k = 0 -- 231
		while k < 5 do -- 231
			local f = k / 5 - 0.5 -- 232
			local ____self_shards_7 = self.shards -- 232
			____self_shards_7[#____self_shards_7 + 1] = { -- 233
				x = worldX * 100 - 4, -- 234
				y = worldY * 100 + f * 26, -- 235
				depth = -worldZ * 100 + f * 18, -- 236
				vx = -28 - k % 3 * 14, -- 237
				vy = 16 + k % 2 * 18, -- 238
				vz = f * 28, -- 239
				rx = k * 20, -- 240
				ry = k * 45, -- 241
				rz = 0, -- 242
				vrx = 160, -- 243
				vry = 200, -- 244
				vrz = 140, -- 245
				life = 0, -- 246
				maxLife = 0.55, -- 247
				scale = 0.52, -- 248
				r = 176, -- 249
				g = 158, -- 250
				b = 130 -- 251
			} -- 251
			k = k + 1 -- 231
		end -- 231
	end -- 231
end -- 229
function Xiaoman3DVfx.prototype.spawnWisp(self, x, y, z, vx, vy, vz, scale, r, g, b, maxLife) -- 257
	if maxLife == nil then -- 257
		maxLife = 1.4 -- 257
	end -- 257
	if #self.wisps >= MAX_WISPS then -- 257
		return -- 259
	end -- 259
	local ____self_wisps_8 = self.wisps -- 259
	____self_wisps_8[#____self_wisps_8 + 1] = { -- 261
		x = x, -- 261
		y = y, -- 261
		z = z, -- 261
		vx = vx, -- 261
		vy = vy, -- 261
		vz = vz, -- 261
		life = 0, -- 261
		maxLife = maxLife, -- 261
		baseScale = scale, -- 261
		r = r, -- 261
		g = g, -- 261
		b = b -- 261
	} -- 261
end -- 257
function Xiaoman3DVfx.prototype.update(self, p, dt, centerWorldX) -- 264
	local paused = p.paused or dt <= 0 -- 265
	local safeDt = paused and 0 or math.min(0.05, dt) -- 266
	if not paused then -- 266
		self.time = self.time + safeDt -- 268
	end -- 268
	self:updateBottleAim3D(p) -- 272
	self:updateRings3D(safeDt) -- 275
	self:updateShards3D(safeDt) -- 278
	self:updateWisps3D(safeDt) -- 281
	self:updateAmbientMotes3D(p, centerWorldX) -- 284
end -- 264
function Xiaoman3DVfx.prototype.updateBottleAim3D(self, p) -- 287
	local showAim = p.hasBottle and p.aimHold > 0 and p.bottleAimX >= 0 -- 288
	if not showAim then -- 288
		local i = 0 -- 290
		do -- 290
			i = 0 -- 291
			while i < #self.aimBeads do -- 291
				self.aimBeads[i + 1].visible = false -- 291
				i = i + 1 -- 291
			end -- 291
		end -- 291
		if self.aimRing ~= nil then -- 291
			self.aimRing.visible = false -- 292
		end -- 292
		return -- 293
	end -- 293
	if #self.aimBeads == 0 then -- 293
		local i = 0 -- 297
		do -- 297
			i = 0 -- 298
			while i < AIM_BEAD_COUNT do -- 298
				local m = mountPoolModel(self.container, PATH_ORB) -- 299
				tintModel( -- 300
					m, -- 300
					246, -- 300
					218, -- 300
					148, -- 300
					230 -- 300
				) -- 300
				local ____self_aimBeads_9 = self.aimBeads -- 300
				____self_aimBeads_9[#____self_aimBeads_9 + 1] = m -- 301
				i = i + 1 -- 298
			end -- 298
		end -- 298
	end -- 298
	if self.aimRing == nil then -- 298
		self.aimRing = mountPoolModel(self.container, PATH_RING) -- 305
		tintModel( -- 306
			self.aimRing, -- 306
			246, -- 306
			220, -- 306
			152, -- 306
			220 -- 306
		) -- 306
	end -- 306
	local endX = p.bottleAimX -- 309
	local endY = p.bottleAimY -- 310
	local x0 = p.player.x + (endX >= p.player.x and 10 or -10) -- 311
	local y0 = p.player.y + p.player.h * 0.7 -- 312
	local duration = BOTTLE_FLY_TIME -- 313
	local vx = (endX - x0) / duration -- 314
	local vy = (endY - y0 + 0.5 * GRAVITY * duration * duration) / duration -- 315
	local i = 0 -- 317
	do -- 317
		i = 0 -- 318
		while i < AIM_BEAD_COUNT do -- 318
			local frac = (i + 1) / AIM_BEAD_COUNT -- 319
			local t = frac * duration -- 320
			local depth = p.player.depth + (p.bottleAimDepth - p.player.depth) * frac -- 321
			local x = x0 + vx * t -- 322
			local y = y0 + vy * t - 0.5 * GRAVITY * t * t -- 323
			local m = self.aimBeads[i + 1] -- 324
			m.visible = true -- 325
			m.position = Vec3(x / 100, y / 100, -depth / 100) -- 326
			local pulse = 0.62 + 0.28 * math.sin(self.time * 6 - i * 0.45) -- 327
			m.scale = Vec3(pulse, pulse, pulse) -- 328
			i = i + 1 -- 318
		end -- 318
	end -- 318
	local ringPulse = 0.088 + 0.012 * math.sin(self.time * 5.2) -- 331
	self.aimRing.visible = true -- 332
	self.aimRing.position = Vec3(endX / 100, endY / 100 + 0.008, -p.bottleAimDepth / 100) -- 333
	self.aimRing.scale = Vec3(ringPulse, 1, ringPulse) -- 334
end -- 287
function Xiaoman3DVfx.prototype.updateRings3D(self, dt) -- 337
	local alive = {} -- 338
	local i = 0 -- 339
	do -- 339
		i = 0 -- 340
		while i < #self.rings do -- 340
			local r = self.rings[i + 1] -- 341
			r.age = r.age + dt -- 342
			if r.age < r.duration then -- 342
				alive[#alive + 1] = r -- 344
			end -- 344
			i = i + 1 -- 340
		end -- 340
	end -- 340
	self.rings = alive -- 347
	while #self.ringPool < math.min(MAX_RINGS, #self.rings) do -- 347
		local ____self_ringPool_10 = self.ringPool -- 347
		____self_ringPool_10[#____self_ringPool_10 + 1] = mountPoolModel(self.container, PATH_RING) -- 350
	end -- 350
	local used = 0 -- 353
	do -- 353
		i = 0 -- 354
		while i < #self.rings and used < MAX_RINGS do -- 354
			do -- 354
				local r = self.rings[i + 1] -- 355
				if r.age < 0 then -- 355
					goto __continue60 -- 356
				end -- 356
				local prog = clamp01(r.age / r.duration) -- 357
				local radM = (8 + prog * r.maxRadius) / 100 -- 358
				local fade = 1 - prog -- 359
				local m = self.ringPool[used + 1] -- 360
				used = used + 1 -- 361
				m.visible = true -- 362
				m.position = Vec3(r.x / 100, r.y / 100 + 0.01, -r.depth / 100) -- 363
				m.scale = Vec3(radM, 1, radM) -- 364
				if r.kind == "iron" then -- 364
					tintModel( -- 366
						m, -- 366
						math.floor(212 * fade + 0.5), -- 366
						math.floor(230 * fade + 0.5), -- 366
						math.floor(248 * fade + 0.5), -- 366
						math.floor(220 * fade + 0.5) -- 366
					) -- 366
				elseif r.kind == "brick" then -- 366
					tintModel( -- 368
						m, -- 368
						math.floor(224 * fade + 0.5), -- 368
						math.floor(196 * fade + 0.5), -- 368
						math.floor(148 * fade + 0.5), -- 368
						math.floor(190 * fade + 0.5) -- 368
					) -- 368
				else -- 368
					tintModel( -- 370
						m, -- 370
						math.floor(138 * fade + 0.5), -- 370
						math.floor(122 * fade + 0.5), -- 370
						math.floor(100 * fade + 0.5), -- 370
						math.floor(135 * fade + 0.5) -- 370
					) -- 370
				end -- 370
			end -- 370
			::__continue60:: -- 370
			i = i + 1 -- 354
		end -- 354
	end -- 354
	do -- 354
		i = used -- 373
		while i < #self.ringPool do -- 373
			self.ringPool[i + 1].visible = false -- 374
			i = i + 1 -- 373
		end -- 373
	end -- 373
end -- 337
function Xiaoman3DVfx.prototype.updateShards3D(self, dt) -- 378
	local alive = {} -- 379
	local i = 0 -- 380
	do -- 380
		i = 0 -- 381
		while i < #self.shards do -- 381
			local s = self.shards[i + 1] -- 382
			s.life = s.life + dt -- 383
			if s.life < s.maxLife then -- 383
				s.x = s.x + s.vx * dt -- 385
				s.y = math.max(0, s.y + s.vy * dt) -- 386
				s.depth = s.depth + s.vz * dt -- 387
				s.vy = s.vy - 480 * dt -- 388
				s.rx = s.rx + s.vrx * dt -- 389
				s.ry = s.ry + s.vry * dt -- 390
				s.rz = s.rz + s.vrz * dt -- 391
				alive[#alive + 1] = s -- 392
			end -- 392
			i = i + 1 -- 381
		end -- 381
	end -- 381
	self.shards = alive -- 395
	while #self.shardPool < math.min(MAX_SHARDS, #self.shards) do -- 395
		local ____self_shardPool_11 = self.shardPool -- 395
		____self_shardPool_11[#____self_shardPool_11 + 1] = mountPoolModel(self.container, PATH_SHARD) -- 398
	end -- 398
	local used = 0 -- 401
	do -- 401
		i = 0 -- 402
		while i < #self.shards and used < MAX_SHARDS do -- 402
			local s = self.shards[i + 1] -- 403
			local fade = clamp01(1 - s.life / s.maxLife) -- 404
			local m = self.shardPool[used + 1] -- 405
			used = used + 1 -- 406
			m.visible = true -- 407
			m.position = Vec3(s.x / 100, s.y / 100, -s.depth / 100) -- 408
			m.angles = Vec3(s.rx, s.ry, s.rz) -- 409
			local sc = s.scale * (0.45 + 0.55 * fade) -- 410
			m.scale = Vec3(sc, sc, sc) -- 411
			tintModel( -- 412
				m, -- 412
				s.r, -- 412
				s.g, -- 412
				s.b, -- 412
				math.floor(235 * fade + 0.5) -- 412
			) -- 412
			i = i + 1 -- 402
		end -- 402
	end -- 402
	do -- 402
		i = used -- 414
		while i < #self.shardPool do -- 414
			self.shardPool[i + 1].visible = false -- 415
			i = i + 1 -- 414
		end -- 414
	end -- 414
end -- 378
function Xiaoman3DVfx.prototype.updateWisps3D(self, dt) -- 419
	local alive = {} -- 420
	local i = 0 -- 421
	do -- 421
		i = 0 -- 422
		while i < #self.wisps do -- 422
			local w = self.wisps[i + 1] -- 423
			w.life = w.life + dt -- 424
			if w.life < w.maxLife then -- 424
				w.x = w.x + (w.vx * dt + math.sin(self.time * 3.1 + i * 1.7) * 0.015 * dt) -- 426
				w.y = w.y + w.vy * dt -- 427
				w.z = w.z + w.vz * dt -- 428
				alive[#alive + 1] = w -- 429
			end -- 429
			i = i + 1 -- 422
		end -- 422
	end -- 422
	self.wisps = alive -- 432
	while #self.wispPool < math.min(MAX_WISPS, #self.wisps) do -- 432
		local ____self_wispPool_12 = self.wispPool -- 432
		____self_wispPool_12[#____self_wispPool_12 + 1] = mountPoolModel(self.container, PATH_ORB) -- 435
	end -- 435
	local used = 0 -- 438
	do -- 438
		i = 0 -- 439
		while i < #self.wisps and used < MAX_WISPS do -- 439
			local w = self.wisps[i + 1] -- 440
			local u = clamp01(w.life / w.maxLife) -- 441
			local env = math.sin(u * math.pi) -- 442
			local m = self.wispPool[used + 1] -- 443
			used = used + 1 -- 444
			m.visible = true -- 445
			m.position = Vec3(w.x, w.y, w.z) -- 446
			local sc = w.baseScale * (0.45 + 0.85 * u) * (0.55 + 0.45 * env) -- 447
			m.scale = Vec3(sc, sc * 1.35, sc) -- 448
			tintModel( -- 449
				m, -- 450
				math.floor(w.r * (0.45 + 0.55 * env) + 0.5), -- 451
				math.floor(w.g * (0.45 + 0.55 * env) + 0.5), -- 452
				math.floor(w.b * (0.45 + 0.55 * env) + 0.5), -- 453
				math.floor(145 * env + 0.5) -- 454
			) -- 454
			i = i + 1 -- 439
		end -- 439
	end -- 439
	do -- 439
		i = used -- 457
		while i < #self.wispPool do -- 457
			self.wispPool[i + 1].visible = false -- 458
			i = i + 1 -- 457
		end -- 457
	end -- 457
end -- 419
function Xiaoman3DVfx.prototype.updateAmbientMotes3D(self, p, centerWorldX) -- 462
	if #self.motePool == 0 then -- 462
		local i = 0 -- 464
		do -- 464
			i = 0 -- 465
			while i < MAX_MOTES do -- 465
				local ____self_motePool_13 = self.motePool -- 465
				____self_motePool_13[#____self_motePool_13 + 1] = mountPoolModel(self.container, PATH_ORB) -- 466
				i = i + 1 -- 465
			end -- 465
		end -- 465
	end -- 465
	local room = p.room.key -- 470
	local isWorld = room == "xiaoman_journey" -- 471
	local warm = room == "tower" or isWorld and (centerWorldX >= 49.5 or (string.find(p.phase, "tower-", nil, true) or 0) - 1 == 0) -- 472
	local forest = room == "forest" or isWorld and centerWorldX >= 29 and centerWorldX < 49.5 -- 473
	local gate = room == "gate" or room == "city_night" or isWorld and centerWorldX < 5 -- 474
	local i = 0 -- 476
	do -- 476
		i = 0 -- 477
		while i < MAX_MOTES do -- 477
			local m = self.motePool[i + 1] -- 478
			local seed = i * 2.39996 -- 479
			local spanX = warm and 3.2 or 5.6 -- 480
			local localX = ((i * 0.713 + self.time * (gate and 0.14 or 0.045) * (0.5 + i % 3 * 0.25)) % 1 - 0.5) * spanX -- 481
			local baseY = 0.28 + i * 0.37 % 1.35 + math.sin(self.time * 0.85 + seed) * 0.14 -- 482
			local baseZ = -0.85 + i * 0.43 % 1.85 -- 483
			local twinkle = 0.45 + 0.55 * math.sin(self.time * 2.1 + seed * 1.7) -- 484
			local sc = (warm and 0.34 or 0.28) * (0.65 + 0.35 * twinkle) -- 485
			m.visible = true -- 487
			m.position = Vec3(centerWorldX + localX, baseY, baseZ) -- 488
			m.scale = Vec3(sc, sc, sc) -- 489
			if warm then -- 489
				tintModel( -- 491
					m, -- 491
					math.floor(235 * twinkle + 0.5), -- 491
					math.floor(188 * twinkle + 0.5), -- 491
					math.floor(108 * twinkle + 0.5), -- 491
					165 -- 491
				) -- 491
			elseif forest then -- 491
				tintModel( -- 493
					m, -- 493
					math.floor(148 * twinkle + 0.5), -- 493
					math.floor(196 * twinkle + 0.5), -- 493
					math.floor(176 * twinkle + 0.5), -- 493
					145 -- 493
				) -- 493
			else -- 493
				tintModel( -- 495
					m, -- 495
					math.floor(154 * twinkle + 0.5), -- 495
					math.floor(184 * twinkle + 0.5), -- 495
					math.floor(218 * twinkle + 0.5), -- 495
					140 -- 495
				) -- 495
			end -- 495
			i = i + 1 -- 477
		end -- 477
	end -- 477
end -- 462
return ____exports -- 462