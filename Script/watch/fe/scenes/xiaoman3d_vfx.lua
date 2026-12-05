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
	if m.parent ~= nil then -- 72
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
	if mat ~= nil then -- 82
		mat.baseColor = Color(r, g, b, a) -- 83
		mat.emissive = Color3(r, g, b) -- 84
	end -- 84
end -- 80
local function clamp01(v) -- 88
	if v <= 0 then -- 89
		return 0 -- 89
	end -- 89
	if v >= 1 then -- 90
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
	if self.aimRing ~= nil then -- 122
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
	if kind == "iron" then -- 134
		local ____self_rings_0 = self.rings -- 135
		____self_rings_0[#____self_rings_0 + 1] = { -- 135
			x = x, -- 135
			y = y, -- 135
			depth = depth, -- 135
			age = 0, -- 135
			duration = 1.05, -- 135
			maxRadius = 96, -- 135
			kind = kind -- 135
		} -- 135
		local ____self_rings_1 = self.rings -- 136
		____self_rings_1[#____self_rings_1 + 1] = { -- 136
			x = x, -- 136
			y = y, -- 136
			depth = depth, -- 136
			age = -0.22, -- 136
			duration = 1.15, -- 136
			maxRadius = 122, -- 136
			kind = kind -- 136
		} -- 136
	elseif kind == "brick" then -- 137
		local ____self_rings_2 = self.rings -- 138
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
		local ____self_rings_3 = self.rings -- 140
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
			local ____self_shards_4 = self.shards -- 151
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
			local ____self_shards_5 = self.shards -- 178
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
function Xiaoman3DVfx.prototype.spawnKnockDust(self, worldX, worldY, worldZ) -- 201
	local k = 0 -- 202
	do -- 202
		k = 0 -- 203
		while k < 5 do -- 203
			local f = k / 5 - 0.5 -- 204
			local ____self_shards_6 = self.shards -- 205
			____self_shards_6[#____self_shards_6 + 1] = { -- 205
				x = worldX * 100 - 4, -- 206
				y = worldY * 100 + f * 26, -- 207
				depth = -worldZ * 100 + f * 18, -- 208
				vx = -28 - k % 3 * 14, -- 209
				vy = 16 + k % 2 * 18, -- 210
				vz = f * 28, -- 211
				rx = k * 20, -- 212
				ry = k * 45, -- 213
				rz = 0, -- 214
				vrx = 160, -- 215
				vry = 200, -- 216
				vrz = 140, -- 217
				life = 0, -- 218
				maxLife = 0.55, -- 219
				scale = 0.52, -- 220
				r = 176, -- 221
				g = 158, -- 222
				b = 130 -- 223
			} -- 223
			k = k + 1 -- 203
		end -- 203
	end -- 203
end -- 201
function Xiaoman3DVfx.prototype.spawnWisp(self, x, y, z, vx, vy, vz, scale, r, g, b, maxLife) -- 229
	if maxLife == nil then -- 229
		maxLife = 1.4 -- 229
	end -- 229
	if #self.wisps >= MAX_WISPS then -- 230
		return -- 231
	end -- 231
	local ____self_wisps_7 = self.wisps -- 233
	____self_wisps_7[#____self_wisps_7 + 1] = { -- 233
		x = x, -- 233
		y = y, -- 233
		z = z, -- 233
		vx = vx, -- 233
		vy = vy, -- 233
		vz = vz, -- 233
		life = 0, -- 233
		maxLife = maxLife, -- 233
		baseScale = scale, -- 233
		r = r, -- 233
		g = g, -- 233
		b = b -- 233
	} -- 233
end -- 229
function Xiaoman3DVfx.prototype.update(self, p, dt, centerWorldX) -- 236
	local paused = p.paused or dt <= 0 -- 237
	local safeDt = paused and 0 or math.min(0.05, dt) -- 238
	if not paused then -- 239
		self.time = self.time + safeDt -- 240
	end -- 240
	self:updateBottleAim3D(p) -- 244
	self:updateRings3D(safeDt) -- 247
	self:updateShards3D(safeDt) -- 250
	self:updateWisps3D(safeDt) -- 253
	self:updateAmbientMotes3D(p, centerWorldX) -- 256
end -- 236
function Xiaoman3DVfx.prototype.updateBottleAim3D(self, p) -- 259
	local showAim = p.hasBottle and p.aimHold > 0 and p.bottleAimX >= 0 -- 260
	if not showAim then -- 261
		local i = 0 -- 262
		do -- 262
			i = 0 -- 263
			while i < #self.aimBeads do -- 263
				self.aimBeads[i + 1].visible = false -- 263
				i = i + 1 -- 263
			end -- 263
		end -- 263
		if self.aimRing ~= nil then -- 264
			self.aimRing.visible = false -- 264
		end -- 264
		return -- 265
	end -- 265
	if #self.aimBeads == 0 then -- 268
		local i = 0 -- 269
		do -- 269
			i = 0 -- 270
			while i < AIM_BEAD_COUNT do -- 270
				local m = mountPoolModel(self.container, PATH_ORB) -- 271
				tintModel( -- 272
					m, -- 272
					246, -- 272
					218, -- 272
					148, -- 272
					230 -- 272
				) -- 272
				local ____self_aimBeads_8 = self.aimBeads -- 273
				____self_aimBeads_8[#____self_aimBeads_8 + 1] = m -- 273
				i = i + 1 -- 270
			end -- 270
		end -- 270
	end -- 270
	if self.aimRing == nil then -- 276
		self.aimRing = mountPoolModel(self.container, PATH_RING) -- 277
		tintModel( -- 278
			self.aimRing, -- 278
			246, -- 278
			220, -- 278
			152, -- 278
			220 -- 278
		) -- 278
	end -- 278
	local endX = p.bottleAimX -- 281
	local endY = p.bottleAimY -- 282
	local x0 = p.player.x + (endX >= p.player.x and 10 or -10) -- 283
	local y0 = p.player.y + p.player.h * 0.7 -- 284
	local duration = BOTTLE_FLY_TIME -- 285
	local vx = (endX - x0) / duration -- 286
	local vy = (endY - y0 + 0.5 * GRAVITY * duration * duration) / duration -- 287
	local i = 0 -- 289
	do -- 289
		i = 0 -- 290
		while i < AIM_BEAD_COUNT do -- 290
			local frac = (i + 1) / AIM_BEAD_COUNT -- 291
			local t = frac * duration -- 292
			local depth = p.player.depth + (p.bottleAimDepth - p.player.depth) * frac -- 293
			local x = x0 + vx * t -- 294
			local y = y0 + vy * t - 0.5 * GRAVITY * t * t -- 295
			local m = self.aimBeads[i + 1] -- 296
			m.visible = true -- 297
			m.position = Vec3(x / 100, y / 100, -depth / 100) -- 298
			local pulse = 0.62 + 0.28 * math.sin(self.time * 6 - i * 0.45) -- 299
			m.scale = Vec3(pulse, pulse, pulse) -- 300
			i = i + 1 -- 290
		end -- 290
	end -- 290
	local ringPulse = 0.088 + 0.012 * math.sin(self.time * 5.2) -- 303
	self.aimRing.visible = true -- 304
	self.aimRing.position = Vec3(endX / 100, endY / 100 + 0.008, -p.bottleAimDepth / 100) -- 305
	self.aimRing.scale = Vec3(ringPulse, 1, ringPulse) -- 306
end -- 259
function Xiaoman3DVfx.prototype.updateRings3D(self, dt) -- 309
	local alive = {} -- 310
	local i = 0 -- 311
	do -- 311
		i = 0 -- 312
		while i < #self.rings do -- 312
			local r = self.rings[i + 1] -- 313
			r.age = r.age + dt -- 314
			if r.age < r.duration then -- 315
				alive[#alive + 1] = r -- 316
			end -- 316
			i = i + 1 -- 312
		end -- 312
	end -- 312
	self.rings = alive -- 319
	while #self.ringPool < math.min(MAX_RINGS, #self.rings) do -- 321
		local ____self_ringPool_9 = self.ringPool -- 322
		____self_ringPool_9[#____self_ringPool_9 + 1] = mountPoolModel(self.container, PATH_RING) -- 322
	end -- 322
	local used = 0 -- 325
	do -- 325
		i = 0 -- 326
		while i < #self.rings and used < MAX_RINGS do -- 326
			do -- 326
				local r = self.rings[i + 1] -- 327
				if r.age < 0 then -- 328
					goto __continue57 -- 328
				end -- 328
				local prog = clamp01(r.age / r.duration) -- 329
				local radM = (8 + prog * r.maxRadius) / 100 -- 330
				local fade = 1 - prog -- 331
				local m = self.ringPool[used + 1] -- 332
				used = used + 1 -- 333
				m.visible = true -- 334
				m.position = Vec3(r.x / 100, r.y / 100 + 0.01, -r.depth / 100) -- 335
				m.scale = Vec3(radM, 1, radM) -- 336
				if r.kind == "iron" then -- 337
					tintModel( -- 338
						m, -- 338
						math.floor(212 * fade + 0.5), -- 338
						math.floor(230 * fade + 0.5), -- 338
						math.floor(248 * fade + 0.5), -- 338
						math.floor(220 * fade + 0.5) -- 338
					) -- 338
				elseif r.kind == "brick" then -- 339
					tintModel( -- 340
						m, -- 340
						math.floor(224 * fade + 0.5), -- 340
						math.floor(196 * fade + 0.5), -- 340
						math.floor(148 * fade + 0.5), -- 340
						math.floor(190 * fade + 0.5) -- 340
					) -- 340
				else -- 340
					tintModel( -- 342
						m, -- 342
						math.floor(138 * fade + 0.5), -- 342
						math.floor(122 * fade + 0.5), -- 342
						math.floor(100 * fade + 0.5), -- 342
						math.floor(135 * fade + 0.5) -- 342
					) -- 342
				end -- 342
			end -- 342
			::__continue57:: -- 342
			i = i + 1 -- 326
		end -- 326
	end -- 326
	do -- 326
		i = used -- 345
		while i < #self.ringPool do -- 345
			self.ringPool[i + 1].visible = false -- 346
			i = i + 1 -- 345
		end -- 345
	end -- 345
end -- 309
function Xiaoman3DVfx.prototype.updateShards3D(self, dt) -- 350
	local alive = {} -- 351
	local i = 0 -- 352
	do -- 352
		i = 0 -- 353
		while i < #self.shards do -- 353
			local s = self.shards[i + 1] -- 354
			s.life = s.life + dt -- 355
			if s.life < s.maxLife then -- 356
				s.x = s.x + s.vx * dt -- 357
				s.y = math.max(0, s.y + s.vy * dt) -- 358
				s.depth = s.depth + s.vz * dt -- 359
				s.vy = s.vy - 480 * dt -- 360
				s.rx = s.rx + s.vrx * dt -- 361
				s.ry = s.ry + s.vry * dt -- 362
				s.rz = s.rz + s.vrz * dt -- 363
				alive[#alive + 1] = s -- 364
			end -- 364
			i = i + 1 -- 353
		end -- 353
	end -- 353
	self.shards = alive -- 367
	while #self.shardPool < math.min(MAX_SHARDS, #self.shards) do -- 369
		local ____self_shardPool_10 = self.shardPool -- 370
		____self_shardPool_10[#____self_shardPool_10 + 1] = mountPoolModel(self.container, PATH_SHARD) -- 370
	end -- 370
	local used = 0 -- 373
	do -- 373
		i = 0 -- 374
		while i < #self.shards and used < MAX_SHARDS do -- 374
			local s = self.shards[i + 1] -- 375
			local fade = clamp01(1 - s.life / s.maxLife) -- 376
			local m = self.shardPool[used + 1] -- 377
			used = used + 1 -- 378
			m.visible = true -- 379
			m.position = Vec3(s.x / 100, s.y / 100, -s.depth / 100) -- 380
			m.angles = Vec3(s.rx, s.ry, s.rz) -- 381
			local sc = s.scale * (0.45 + 0.55 * fade) -- 382
			m.scale = Vec3(sc, sc, sc) -- 383
			tintModel( -- 384
				m, -- 384
				s.r, -- 384
				s.g, -- 384
				s.b, -- 384
				math.floor(235 * fade + 0.5) -- 384
			) -- 384
			i = i + 1 -- 374
		end -- 374
	end -- 374
	do -- 374
		i = used -- 386
		while i < #self.shardPool do -- 386
			self.shardPool[i + 1].visible = false -- 387
			i = i + 1 -- 386
		end -- 386
	end -- 386
end -- 350
function Xiaoman3DVfx.prototype.updateWisps3D(self, dt) -- 391
	local alive = {} -- 392
	local i = 0 -- 393
	do -- 393
		i = 0 -- 394
		while i < #self.wisps do -- 394
			local w = self.wisps[i + 1] -- 395
			w.life = w.life + dt -- 396
			if w.life < w.maxLife then -- 397
				w.x = w.x + (w.vx * dt + math.sin(self.time * 3.1 + i * 1.7) * 0.015 * dt) -- 398
				w.y = w.y + w.vy * dt -- 399
				w.z = w.z + w.vz * dt -- 400
				alive[#alive + 1] = w -- 401
			end -- 401
			i = i + 1 -- 394
		end -- 394
	end -- 394
	self.wisps = alive -- 404
	while #self.wispPool < math.min(MAX_WISPS, #self.wisps) do -- 406
		local ____self_wispPool_11 = self.wispPool -- 407
		____self_wispPool_11[#____self_wispPool_11 + 1] = mountPoolModel(self.container, PATH_ORB) -- 407
	end -- 407
	local used = 0 -- 410
	do -- 410
		i = 0 -- 411
		while i < #self.wisps and used < MAX_WISPS do -- 411
			local w = self.wisps[i + 1] -- 412
			local u = clamp01(w.life / w.maxLife) -- 413
			local env = math.sin(u * math.pi) -- 414
			local m = self.wispPool[used + 1] -- 415
			used = used + 1 -- 416
			m.visible = true -- 417
			m.position = Vec3(w.x, w.y, w.z) -- 418
			local sc = w.baseScale * (0.45 + 0.85 * u) * (0.55 + 0.45 * env) -- 419
			m.scale = Vec3(sc, sc * 1.35, sc) -- 420
			tintModel( -- 421
				m, -- 422
				math.floor(w.r * (0.45 + 0.55 * env) + 0.5), -- 423
				math.floor(w.g * (0.45 + 0.55 * env) + 0.5), -- 424
				math.floor(w.b * (0.45 + 0.55 * env) + 0.5), -- 425
				math.floor(145 * env + 0.5) -- 426
			) -- 426
			i = i + 1 -- 411
		end -- 411
	end -- 411
	do -- 411
		i = used -- 429
		while i < #self.wispPool do -- 429
			self.wispPool[i + 1].visible = false -- 430
			i = i + 1 -- 429
		end -- 429
	end -- 429
end -- 391
function Xiaoman3DVfx.prototype.updateAmbientMotes3D(self, p, centerWorldX) -- 434
	if #self.motePool == 0 then -- 435
		local i = 0 -- 436
		do -- 436
			i = 0 -- 437
			while i < MAX_MOTES do -- 437
				local ____self_motePool_12 = self.motePool -- 438
				____self_motePool_12[#____self_motePool_12 + 1] = mountPoolModel(self.container, PATH_ORB) -- 438
				i = i + 1 -- 437
			end -- 437
		end -- 437
	end -- 437
	local room = p.room.key -- 442
	local warm = room == "tower" -- 443
	local forest = room == "forest" -- 444
	local gate = room == "gate" or room == "city_night" -- 445
	local i = 0 -- 447
	do -- 447
		i = 0 -- 448
		while i < MAX_MOTES do -- 448
			local m = self.motePool[i + 1] -- 449
			local seed = i * 2.39996 -- 450
			local spanX = room == "tower" and 3.2 or 5.6 -- 451
			local localX = ((i * 0.713 + self.time * (gate and 0.14 or 0.045) * (0.5 + i % 3 * 0.25)) % 1 - 0.5) * spanX -- 452
			local baseY = 0.28 + i * 0.37 % 1.35 + math.sin(self.time * 0.85 + seed) * 0.14 -- 453
			local baseZ = -0.85 + i * 0.43 % 1.85 -- 454
			local twinkle = 0.45 + 0.55 * math.sin(self.time * 2.1 + seed * 1.7) -- 455
			local sc = (warm and 0.34 or 0.28) * (0.65 + 0.35 * twinkle) -- 456
			m.visible = true -- 458
			m.position = Vec3(centerWorldX + localX, baseY, baseZ) -- 459
			m.scale = Vec3(sc, sc, sc) -- 460
			if warm then -- 461
				tintModel( -- 462
					m, -- 462
					math.floor(235 * twinkle + 0.5), -- 462
					math.floor(188 * twinkle + 0.5), -- 462
					math.floor(108 * twinkle + 0.5), -- 462
					165 -- 462
				) -- 462
			elseif forest then -- 463
				tintModel( -- 464
					m, -- 464
					math.floor(148 * twinkle + 0.5), -- 464
					math.floor(196 * twinkle + 0.5), -- 464
					math.floor(176 * twinkle + 0.5), -- 464
					145 -- 464
				) -- 464
			else -- 464
				tintModel( -- 466
					m, -- 466
					math.floor(154 * twinkle + 0.5), -- 466
					math.floor(184 * twinkle + 0.5), -- 466
					math.floor(218 * twinkle + 0.5), -- 466
					140 -- 466
				) -- 466
			end -- 466
			i = i + 1 -- 448
		end -- 448
	end -- 448
end -- 434
return ____exports -- 434
