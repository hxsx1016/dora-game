-- [ts]: vfx3d.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 13
local Color = ____Dora.Color -- 13
local Color3 = ____Dora.Color3 -- 13
local Content = ____Dora.Content -- 13
local Model3D = ____Dora.Model3D -- 13
local Node3D = ____Dora.Node3D -- 13
local Vec3 = ____Dora.Vec3 -- 13
local ____play = require("Script.watch.play") -- 14
local BOTTLE_FLY_TIME = ____play.BOTTLE_FLY_TIME -- 14
local GRAVITY = ____play.GRAVITY -- 14
local ____depth = require("Script.watch.depth") -- 15
local U2M = ____depth.U2M -- 15
local VFX_ORB_PATHS = {"assets/models3d/props/vfx_orb.glb"} -- 18
local VFX_RING_PATHS = {"assets/models3d/props/vfx_ring.glb"} -- 19
local VFX_SHARD_PATHS = {"assets/models3d/props/vfx_shard.glb"} -- 20
local VFX_TRACER_PATHS = {"assets/models3d/props/vfx_tracer.glb", "assets/models3d/props/vfx_orb.glb"} -- 21
local VFX_SMOKE_PATHS = {"assets/models3d/props/vfx_smoke.glb", "assets/models3d/props/vfx_orb.glb"} -- 22
local function resolveFirstPath(paths) -- 24
	for ____, p in ipairs(paths) do -- 25
		if Content:exist(p) then -- 25
			return p -- 26
		end -- 26
	end -- 26
	return paths[#paths] -- 28
end -- 24
local function safeMount(parent, path) -- 31
	if not Content:exist(path) then -- 31
		return nil -- 32
	end -- 32
	do -- 32
		local function ____catch() -- 32
			return true, nil -- 43
		end -- 43
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 43
			local m = Model3D(path) -- 34
			if m == nil then -- 34
				return true, nil -- 35
			end -- 35
			if m.parent ~= nil then -- 35
				m:removeFromParent(false) -- 37
			end -- 37
			parent:addChild(m) -- 39
			m.visible = false -- 40
			return true, m -- 41
		end) -- 41
		if not ____try then -- 41
			____hasReturned, ____returnValue = ____catch() -- 41
		end -- 41
		if ____hasReturned then -- 41
			return ____returnValue -- 33
		end -- 33
	end -- 33
end -- 31
local function tintModel(m, r, g, b, a, er, eg, eb) -- 47
	if m == nil then -- 47
		return -- 48
	end -- 48
	local mat = m:getMaterial(0) -- 49
	if mat == nil then -- 49
		return -- 50
	end -- 50
	mat.baseColor = Color( -- 51
		r, -- 51
		g, -- 51
		b, -- 51
		math.max( -- 51
			0, -- 51
			math.min( -- 51
				255, -- 51
				math.floor(a * 255 + 0.5) -- 51
			) -- 51
		) -- 51
	) -- 51
	mat.emissive = Color3(er << 16 | eg << 8 | eb) -- 52
end -- 47
____exports.World3DVfxPool = __TS__Class() -- 98
local World3DVfxPool = ____exports.World3DVfxPool -- 98
World3DVfxPool.name = "World3DVfxPool" -- 98
function World3DVfxPool.prototype.____constructor(self, root) -- 111
	self.container = Node3D() -- 99
	self.initialized = false -- 100
	self.rings = {} -- 102
	self.shards = {} -- 103
	self.smokes = {} -- 104
	self.tracers = {} -- 105
	self.projOrbs = {} -- 106
	self.aimArcOrbs = {} -- 107
	self.dustOrbs = {} -- 108
	self.time = 0 -- 109
	root:addChild(self.container) -- 112
end -- 111
function World3DVfxPool.prototype.ensurePool(self) -- 115
	if self.initialized then -- 115
		return -- 116
	end -- 116
	self.initialized = true -- 117
	local orbPath = resolveFirstPath(VFX_ORB_PATHS) -- 119
	local ringPath = resolveFirstPath(VFX_RING_PATHS) -- 120
	local shardPath = resolveFirstPath(VFX_SHARD_PATHS) -- 121
	local tracerPath = resolveFirstPath(VFX_TRACER_PATHS) -- 122
	local smokePath = resolveFirstPath(VFX_SMOKE_PATHS) -- 123
	local i = 0 -- 125
	do -- 125
		i = 0 -- 126
		while i < 8 do -- 126
			local ____self_rings_0 = self.rings -- 126
			____self_rings_0[#____self_rings_0 + 1] = { -- 127
				m = safeMount(self.container, ringPath), -- 127
				active = false, -- 127
				x = 0, -- 127
				y = 0, -- 127
				z = 0, -- 127
				t = 0, -- 127
				dur = 0.5, -- 127
				r0 = 0.2, -- 127
				r1 = 2, -- 127
				r = 240, -- 127
				g = 200, -- 127
				b = 140 -- 127
			} -- 127
			i = i + 1 -- 126
		end -- 126
	end -- 126
	do -- 126
		i = 0 -- 129
		while i < 24 do -- 129
			local ____self_shards_1 = self.shards -- 129
			____self_shards_1[#____self_shards_1 + 1] = { -- 130
				m = safeMount(self.container, shardPath), -- 130
				active = false, -- 130
				x = 0, -- 130
				y = 0, -- 130
				z = 0, -- 130
				vx = 0, -- 130
				vy = 0, -- 130
				vz = 0, -- 130
				t = 0, -- 130
				dur = 0.6, -- 130
				spinX = 0, -- 130
				spinY = 0, -- 130
				scale = 0.08, -- 130
				r = 220, -- 130
				g = 180, -- 130
				b = 120, -- 130
				emissive = false, -- 130
				grav = 9.2 -- 130
			} -- 130
			i = i + 1 -- 129
		end -- 129
	end -- 129
	do -- 129
		i = 0 -- 132
		while i < 16 do -- 132
			local ____self_smokes_2 = self.smokes -- 132
			____self_smokes_2[#____self_smokes_2 + 1] = { -- 133
				m = safeMount(self.container, smokePath), -- 133
				active = false, -- 133
				x = 0, -- 133
				y = 0, -- 133
				z = 0, -- 133
				vx = 0, -- 133
				vy = 0, -- 133
				vz = 0, -- 133
				t = 0, -- 133
				dur = 0.6, -- 133
				s0 = 0.1, -- 133
				s1 = 0.5, -- 133
				r = 210, -- 133
				g = 210, -- 133
				b = 215, -- 133
				emissive = false -- 133
			} -- 133
			i = i + 1 -- 132
		end -- 132
	end -- 132
	do -- 132
		i = 0 -- 135
		while i < 6 do -- 135
			local ____self_tracers_3 = self.tracers -- 135
			____self_tracers_3[#____self_tracers_3 + 1] = { -- 136
				m = safeMount(self.container, tracerPath), -- 136
				active = false, -- 136
				t = 0, -- 136
				dur = 0.1, -- 136
				x = 0, -- 136
				y = 0, -- 136
				z = 0, -- 136
				yaw = 0, -- 136
				pitch = 0, -- 136
				len = 1, -- 136
				r = 255, -- 136
				g = 210, -- 136
				b = 120 -- 136
			} -- 136
			i = i + 1 -- 135
		end -- 135
	end -- 135
	do -- 135
		i = 0 -- 138
		while i < 10 do -- 138
			local ____self_projOrbs_4 = self.projOrbs -- 138
			____self_projOrbs_4[#____self_projOrbs_4 + 1] = {m = safeMount(self.container, orbPath)} -- 139
			i = i + 1 -- 138
		end -- 138
	end -- 138
	do -- 138
		i = 0 -- 141
		while i < 10 do -- 141
			local ____self_aimArcOrbs_5 = self.aimArcOrbs -- 141
			____self_aimArcOrbs_5[#____self_aimArcOrbs_5 + 1] = {m = safeMount(self.container, orbPath)} -- 142
			i = i + 1 -- 141
		end -- 141
	end -- 141
	do -- 141
		i = 0 -- 144
		while i < 12 do -- 144
			local ____self_dustOrbs_6 = self.dustOrbs -- 144
			____self_dustOrbs_6[#____self_dustOrbs_6 + 1] = { -- 145
				m = safeMount(self.container, orbPath), -- 146
				phase = i * 1.73, -- 147
				ox = i * 7 % 11 - 5.5, -- 148
				oy = 0.4 + i * 3 % 5 * 0.55, -- 149
				oz = (i * 5 % 7 - 3) * 0.65 -- 150
			} -- 150
			i = i + 1 -- 144
		end -- 144
	end -- 144
end -- 115
function World3DVfxPool.prototype.hideAll(self) -- 155
	for ____, r in ipairs(self.rings) do -- 156
		r.active = false -- 156
		if r.m ~= nil then -- 156
			r.m.visible = false -- 156
		end -- 156
	end -- 156
	for ____, s in ipairs(self.shards) do -- 157
		s.active = false -- 157
		if s.m ~= nil then -- 157
			s.m.visible = false -- 157
		end -- 157
	end -- 157
	for ____, sm in ipairs(self.smokes) do -- 158
		sm.active = false -- 158
		if sm.m ~= nil then -- 158
			sm.m.visible = false -- 158
		end -- 158
	end -- 158
	for ____, tr in ipairs(self.tracers) do -- 159
		tr.active = false -- 159
		if tr.m ~= nil then -- 159
			tr.m.visible = false -- 159
		end -- 159
	end -- 159
	for ____, po in ipairs(self.projOrbs) do -- 160
		if po.m ~= nil then -- 160
			po.m.visible = false -- 160
		end -- 160
	end -- 160
	for ____, ao in ipairs(self.aimArcOrbs) do -- 161
		if ao.m ~= nil then -- 161
			ao.m.visible = false -- 161
		end -- 161
	end -- 161
	for ____, d in ipairs(self.dustOrbs) do -- 162
		if d.m ~= nil then -- 162
			d.m.visible = false -- 162
		end -- 162
	end -- 162
end -- 155
function World3DVfxPool.prototype.spawnRing(self, gx, gy, gDepth, r0, r1, dur, r, g, b) -- 165
	self:ensurePool() -- 166
	for ____, it in ipairs(self.rings) do -- 167
		if not it.active then -- 167
			it.active = true -- 169
			it.x = gx * U2M -- 170
			it.y = gy * U2M + 0.04 -- 171
			it.z = -gDepth * U2M -- 172
			it.t = 0 -- 173
			it.dur = dur -- 174
			it.r0 = r0 -- 175
			it.r1 = r1 -- 176
			it.r = r -- 177
			it.g = g -- 177
			it.b = b -- 177
			return -- 178
		end -- 178
	end -- 178
end -- 165
function World3DVfxPool.prototype.spawnBurst(self, gx, gy, gDepth, count, speed, scale, r, g, b, emissive) -- 183
	if emissive == nil then -- 183
		emissive = false -- 186
	end -- 186
	self:ensurePool() -- 188
	local wx = gx * U2M -- 189
	local wy = gy * U2M -- 190
	local wz = -gDepth * U2M -- 191
	local spawned = 0 -- 192
	for ____, it in ipairs(self.shards) do -- 193
		if not it.active then -- 193
			local ang = spawned / math.max(1, count) * math.pi * 2 + self.time * 3.7 -- 195
			local spd = speed * (0.55 + spawned * 37 % 10 * 0.08) -- 196
			it.active = true -- 197
			it.x = wx -- 198
			it.y = wy -- 199
			it.z = wz -- 200
			it.vx = math.cos(ang) * spd -- 201
			it.vy = speed * (0.45 + spawned * 19 % 10 * 0.07) -- 202
			it.vz = math.sin(ang) * spd * 0.65 -- 203
			it.t = 0 -- 204
			it.dur = 0.42 + spawned * 13 % 5 * 0.08 -- 205
			it.spinX = 240 + spawned * 45 -- 206
			it.spinY = 180 + spawned * 60 -- 207
			it.scale = scale -- 208
			it.r = r -- 209
			it.g = g -- 209
			it.b = b -- 209
			it.emissive = emissive -- 210
			it.grav = 9.8 -- 211
			spawned = spawned + 1 -- 212
			if spawned >= count then -- 212
				break -- 213
			end -- 213
		end -- 213
	end -- 213
end -- 183
function World3DVfxPool.prototype.spawnSmoke(self, gx, gy, gDepth, vx, vy, s0, s1, dur, r, g, b, emissive) -- 218
	if emissive == nil then -- 218
		emissive = false -- 218
	end -- 218
	self:ensurePool() -- 219
	for ____, it in ipairs(self.smokes) do -- 220
		if not it.active then -- 220
			it.active = true -- 222
			it.x = gx * U2M -- 223
			it.y = gy * U2M -- 224
			it.z = -gDepth * U2M -- 225
			it.vx = vx -- 226
			it.vy = vy -- 227
			it.vz = math.sin(self.time * 19.3) * 0.25 -- 228
			it.t = 0 -- 229
			it.dur = dur -- 230
			it.s0 = s0 -- 231
			it.s1 = s1 -- 232
			it.r = r -- 233
			it.g = g -- 233
			it.b = b -- 233
			it.emissive = emissive -- 234
			return -- 235
		end -- 235
	end -- 235
end -- 218
function World3DVfxPool.prototype.spawnTracer(self, x0, y0, d0, x1, y1, d1, hit) -- 240
	self:ensurePool() -- 241
	local wx0 = x0 * U2M -- 242
	local wy0 = y0 * U2M -- 242
	local wz0 = -d0 * U2M -- 242
	local wx1 = x1 * U2M -- 243
	local wy1 = y1 * U2M -- 243
	local wz1 = -d1 * U2M -- 243
	local dx = wx1 - wx0 -- 244
	local dy = wy1 - wy0 -- 244
	local dz = wz1 - wz0 -- 244
	local len = math.max( -- 245
		0.2, -- 245
		math.sqrt(dx * dx + dy * dy + dz * dz) -- 245
	) -- 245
	local yaw = math.atan(dx, dz) * 180 / math.pi -- 246
	local hLen = math.max( -- 247
		0.001, -- 247
		math.sqrt(dx * dx + dz * dz) -- 247
	) -- 247
	local pitch = -math.atan(dy, hLen) * 180 / math.pi -- 248
	for ____, it in ipairs(self.tracers) do -- 249
		if not it.active then -- 249
			it.active = true -- 251
			it.t = 0 -- 252
			it.dur = hit and 0.11 or 0.085 -- 253
			it.x = (wx0 + wx1) * 0.5 -- 254
			it.y = (wy0 + wy1) * 0.5 -- 255
			it.z = (wz0 + wz1) * 0.5 -- 256
			it.yaw = yaw -- 257
			it.pitch = pitch -- 258
			it.len = len -- 259
			it.r = 255 -- 260
			it.g = hit and 178 or 226 -- 261
			it.b = hit and 94 or 158 -- 262
			return -- 263
		end -- 263
	end -- 263
end -- 240
function World3DVfxPool.prototype.ingestEvents(self, ev, p) -- 268
	if ev.shotFired and ev.shotTrace ~= nil then -- 268
		local tr = ev.shotTrace -- 270
		local d0 = tr.z0 or p.player.depth -- 271
		local d1 = tr.z1 or p.player.depth -- 272
		self:spawnTracer( -- 273
			tr.x0, -- 273
			tr.y0, -- 273
			d0, -- 273
			tr.x1, -- 273
			tr.y1, -- 273
			d1, -- 273
			ev.shotHit -- 273
		) -- 273
		self:spawnSmoke( -- 275
			tr.x0, -- 275
			tr.y0, -- 275
			d0, -- 275
			p.player.facing * 0.9, -- 275
			0.35, -- 275
			0.16, -- 275
			0.34, -- 275
			0.1, -- 275
			255, -- 275
			192, -- 275
			92, -- 275
			true -- 275
		) -- 275
		self:spawnSmoke( -- 276
			tr.x0 + p.player.facing * 8, -- 276
			tr.y0 + 3, -- 276
			d0, -- 276
			p.player.facing * 0.55, -- 276
			0.55, -- 276
			0.12, -- 276
			0.62, -- 276
			0.58, -- 276
			188, -- 276
			192, -- 276
			198, -- 276
			false -- 276
		) -- 276
		self:spawnSmoke( -- 277
			tr.x0 + p.player.facing * 14, -- 277
			tr.y0 + 6, -- 277
			d0, -- 277
			p.player.facing * 0.32, -- 277
			0.72, -- 277
			0.1, -- 277
			0.5, -- 277
			0.72, -- 277
			152, -- 277
			156, -- 277
			162, -- 277
			false -- 277
		) -- 277
		if ev.shotHit then -- 277
			self:spawnBurst( -- 280
				tr.x1, -- 280
				tr.y1, -- 280
				d1, -- 280
				8, -- 280
				3.2, -- 280
				0.065, -- 280
				200, -- 280
				62, -- 280
				48, -- 280
				true -- 280
			) -- 280
			self:spawnRing( -- 281
				tr.x1, -- 281
				math.max(4, tr.y1 - 36), -- 281
				d1, -- 281
				0.18, -- 281
				1.05, -- 281
				0.32, -- 281
				232, -- 281
				118, -- 281
				72 -- 281
			) -- 281
		else -- 281
			self:spawnBurst( -- 284
				tr.x1, -- 284
				tr.y1, -- 284
				d1, -- 284
				5, -- 284
				2.4, -- 284
				0.055, -- 284
				194, -- 284
				178, -- 284
				148, -- 284
				false -- 284
			) -- 284
			self:spawnSmoke( -- 285
				tr.x1, -- 285
				tr.y1, -- 285
				d1, -- 285
				0, -- 285
				0.4, -- 285
				0.08, -- 285
				0.36, -- 285
				0.42, -- 285
				165, -- 285
				160, -- 285
				152, -- 285
				false -- 285
			) -- 285
		end -- 285
	end -- 285
	if ev.kegExploded then -- 285
		self:spawnSmoke( -- 290
			ev.kegExplodeX, -- 290
			ev.kegExplodeY + 18, -- 290
			ev.kegExplodeDepth, -- 290
			0, -- 290
			1.2, -- 290
			0.45, -- 290
			2.65, -- 290
			0.42, -- 290
			255, -- 290
			148, -- 290
			48, -- 290
			true -- 290
		) -- 290
		self:spawnSmoke( -- 291
			ev.kegExplodeX, -- 291
			ev.kegExplodeY + 26, -- 291
			ev.kegExplodeDepth, -- 291
			0.2, -- 291
			1.8, -- 291
			0.55, -- 291
			3.1, -- 291
			0.95, -- 291
			76, -- 291
			70, -- 291
			66, -- 291
			false -- 291
		) -- 291
		self:spawnRing( -- 292
			ev.kegExplodeX, -- 292
			ev.kegExplodeY + 8, -- 292
			ev.kegExplodeDepth, -- 292
			0.35, -- 292
			3.8, -- 292
			0.48, -- 292
			255, -- 292
			162, -- 292
			64 -- 292
		) -- 292
		self:spawnBurst( -- 293
			ev.kegExplodeX, -- 293
			ev.kegExplodeY + 22, -- 293
			ev.kegExplodeDepth, -- 293
			16, -- 293
			5.4, -- 293
			0.095, -- 293
			255, -- 293
			138, -- 293
			46, -- 293
			true -- 293
		) -- 293
	end -- 293
	if ev.coverDeflect then -- 293
		self:spawnBurst( -- 297
			p.player.x + p.player.facing * 20, -- 297
			p.player.y + 42, -- 297
			p.player.depth, -- 297
			6, -- 297
			2.8, -- 297
			0.055, -- 297
			212, -- 297
			194, -- 297
			158, -- 297
			false -- 297
		) -- 297
	end -- 297
	if ev.grazeDodge then -- 297
		self:spawnRing( -- 301
			p.player.x, -- 301
			p.player.y + 18, -- 301
			p.player.depth, -- 301
			0.25, -- 301
			1.35, -- 301
			0.28, -- 301
			136, -- 301
			224, -- 301
			232 -- 301
		) -- 301
	end -- 301
	if ev.knockPulse then -- 301
		self:spawnRing( -- 305
			ev.knockX, -- 305
			math.max(8, ev.knockY), -- 305
			p.player.depth, -- 305
			0.14, -- 305
			1.15, -- 305
			0.45, -- 305
			238, -- 305
			208, -- 305
			154 -- 305
		) -- 305
	end -- 305
	if ev.bottleLanded then -- 305
		self:spawnRing( -- 309
			ev.bottleLandX, -- 309
			math.max(4, ev.bottleLandY), -- 309
			p.bottleLandDepth or 0, -- 309
			0.22, -- 309
			2.45, -- 309
			0.65, -- 309
			230, -- 309
			196, -- 309
			136 -- 309
		) -- 309
		self:spawnBurst( -- 310
			ev.bottleLandX, -- 310
			math.max(8, ev.bottleLandY + 6), -- 310
			p.bottleLandDepth or 0, -- 310
			7, -- 310
			2.4, -- 310
			0.055, -- 310
			176, -- 310
			138, -- 310
			102, -- 310
			false -- 310
		) -- 310
	end -- 310
	if ev.reloadApplied then -- 310
		local ef = ev.reloadAppliedEffect -- 314
		if ef == "light" then -- 314
			self:spawnRing( -- 316
				p.player.x, -- 316
				p.player.y + 44, -- 316
				p.player.depth, -- 316
				0.25, -- 316
				2.8, -- 316
				0.42, -- 316
				255, -- 316
				216, -- 316
				118 -- 316
			) -- 316
		elseif ef == "echo" then -- 316
			self:spawnRing( -- 318
				p.player.x, -- 318
				p.player.y + 44, -- 318
				p.player.depth, -- 318
				0.25, -- 318
				3.2, -- 318
				0.52, -- 318
				138, -- 318
				214, -- 318
				232 -- 318
			) -- 318
		elseif ef == "knockback" or ef == "push" then -- 318
			self:spawnRing( -- 320
				p.player.x + p.player.facing * 32, -- 320
				p.player.y + 38, -- 320
				p.player.depth, -- 320
				0.22, -- 320
				2.1, -- 320
				0.34, -- 320
				240, -- 320
				156, -- 320
				86 -- 320
			) -- 320
		end -- 320
	end -- 320
end -- 268
function World3DVfxPool.prototype.spawnSteam(self, gx, gy, gDepth) -- 325
	self:spawnSmoke( -- 326
		gx, -- 326
		gy, -- 326
		gDepth, -- 326
		0.04, -- 326
		0.38, -- 326
		0.045, -- 326
		0.18, -- 326
		1.35, -- 326
		240, -- 326
		236, -- 326
		226, -- 326
		false -- 326
	) -- 326
end -- 325
function World3DVfxPool.prototype.update(self, p, dt, camEyeX, isTitle) -- 329
	if isTitle == nil then -- 329
		isTitle = false -- 329
	end -- 329
	self:ensurePool() -- 330
	local paused = p ~= nil and p.paused -- 331
	local safeDt = paused and 0 or math.min( -- 332
		0.05, -- 332
		math.max(0, dt) -- 332
	) -- 332
	self.time = self.time + safeDt -- 333
	for ____, it in ipairs(self.rings) do -- 336
		do -- 336
			if not it.active then -- 336
				goto __continue86 -- 337
			end -- 337
			it.t = it.t + safeDt -- 338
			local u = it.t / math.max(0.01, it.dur) -- 339
			if u >= 1 then -- 339
				it.active = false -- 341
				if it.m ~= nil then -- 341
					it.m.visible = false -- 342
				end -- 342
				goto __continue86 -- 343
			end -- 343
			if it.m ~= nil then -- 343
				local rad = it.r0 + (it.r1 - it.r0) * (1 - (1 - u) * (1 - u)) -- 346
				it.m.visible = true -- 347
				it.m.position = Vec3(it.x, it.y, it.z) -- 348
				it.m.scale = Vec3(rad, 1, rad) -- 349
				tintModel( -- 350
					it.m, -- 350
					it.r, -- 350
					it.g, -- 350
					it.b, -- 350
					(1 - u) * 0.85, -- 350
					math.floor(it.r * 0.5 + 0.5), -- 350
					math.floor(it.g * 0.5 + 0.5), -- 350
					math.floor(it.b * 0.5 + 0.5) -- 350
				) -- 350
			end -- 350
		end -- 350
		::__continue86:: -- 350
	end -- 350
	for ____, it in ipairs(self.shards) do -- 355
		do -- 355
			if not it.active then -- 355
				goto __continue92 -- 356
			end -- 356
			it.t = it.t + safeDt -- 357
			local u = it.t / math.max(0.01, it.dur) -- 358
			if u >= 1 then -- 358
				it.active = false -- 360
				if it.m ~= nil then -- 360
					it.m.visible = false -- 361
				end -- 361
				goto __continue92 -- 362
			end -- 362
			it.vy = it.vy - it.grav * safeDt -- 364
			it.x = it.x + it.vx * safeDt -- 365
			it.y = math.max(0.02, it.y + it.vy * safeDt) -- 366
			it.z = it.z + it.vz * safeDt -- 367
			if it.m ~= nil then -- 367
				local s = it.scale * (1 - u * 0.55) -- 369
				it.m.visible = true -- 370
				it.m.position = Vec3(it.x, it.y, it.z) -- 371
				it.m.angles = Vec3(it.t * it.spinX, it.t * it.spinY, 0) -- 372
				it.m.scale = Vec3(s, s, s) -- 373
				tintModel( -- 374
					it.m, -- 374
					it.r, -- 374
					it.g, -- 374
					it.b, -- 374
					1 - u, -- 374
					it.emissive and it.r or 0, -- 374
					it.emissive and it.g or 0, -- 374
					it.emissive and it.b or 0 -- 374
				) -- 374
			end -- 374
		end -- 374
		::__continue92:: -- 374
	end -- 374
	for ____, it in ipairs(self.smokes) do -- 379
		do -- 379
			if not it.active then -- 379
				goto __continue98 -- 380
			end -- 380
			it.t = it.t + safeDt -- 381
			local u = it.t / math.max(0.01, it.dur) -- 382
			if u >= 1 then -- 382
				it.active = false -- 384
				if it.m ~= nil then -- 384
					it.m.visible = false -- 385
				end -- 385
				goto __continue98 -- 386
			end -- 386
			it.x = it.x + it.vx * safeDt -- 388
			it.y = it.y + it.vy * safeDt -- 389
			it.z = it.z + it.vz * safeDt -- 390
			if it.m ~= nil then -- 390
				local s = it.s0 + (it.s1 - it.s0) * math.sqrt(u) -- 392
				it.m.visible = true -- 393
				it.m.position = Vec3(it.x, it.y, it.z) -- 394
				it.m.scale = Vec3(s, s, s) -- 395
				local alpha = (1 - u) * (it.emissive and 0.92 or 0.45) -- 396
				tintModel( -- 397
					it.m, -- 397
					it.r, -- 397
					it.g, -- 397
					it.b, -- 397
					alpha, -- 397
					it.emissive and it.r or 0, -- 397
					it.emissive and it.g or 0, -- 397
					it.emissive and it.b or 0 -- 397
				) -- 397
			end -- 397
		end -- 397
		::__continue98:: -- 397
	end -- 397
	for ____, it in ipairs(self.tracers) do -- 402
		do -- 402
			if not it.active then -- 402
				goto __continue104 -- 403
			end -- 403
			it.t = it.t + safeDt -- 404
			local u = it.t / math.max(0.01, it.dur) -- 405
			if u >= 1 then -- 405
				it.active = false -- 407
				if it.m ~= nil then -- 407
					it.m.visible = false -- 408
				end -- 408
				goto __continue104 -- 409
			end -- 409
			if it.m ~= nil then -- 409
				it.m.visible = true -- 412
				it.m.position = Vec3(it.x, it.y, it.z) -- 413
				it.m.angles = Vec3(it.pitch, it.yaw, 0) -- 414
				it.m.scale = Vec3(0.025 * (1 - u * 0.5), 0.025 * (1 - u * 0.5), it.len * 0.5) -- 415
				tintModel( -- 416
					it.m, -- 416
					it.r, -- 416
					it.g, -- 416
					it.b, -- 416
					1 - u, -- 416
					it.r, -- 416
					it.g, -- 416
					it.b -- 416
				) -- 416
			end -- 416
		end -- 416
		::__continue104:: -- 416
	end -- 416
	local projs = p ~= nil and p.projectiles ~= nil and p.projectiles or ({}) -- 421
	local pi = 0 -- 422
	do -- 422
		pi = 0 -- 423
		while pi < #self.projOrbs do -- 423
			do -- 423
				local m = self.projOrbs[pi + 1].m -- 424
				if m == nil then -- 424
					goto __continue111 -- 425
				end -- 425
				local pr = projs[pi + 1] -- 426
				if pr ~= nil and pr.alive then -- 426
					m.visible = true -- 428
					m.position = Vec3(pr.x * U2M, pr.y * U2M, -pr.depth * U2M) -- 429
					m.scale = Vec3(0.075, 0.055, 0.14) -- 430
					tintModel( -- 431
						m, -- 431
						255, -- 431
						130, -- 431
						58, -- 431
						0.96, -- 431
						255, -- 431
						96, -- 431
						36 -- 431
					) -- 431
				else -- 431
					m.visible = false -- 433
				end -- 433
			end -- 433
			::__continue111:: -- 433
			pi = pi + 1 -- 423
		end -- 423
	end -- 423
	local showAim = p ~= nil and p.room.key == "village" and p.hasBottle and p.aimHold > 0 -- 438
	local ai = 0 -- 439
	do -- 439
		ai = 0 -- 440
		while ai < #self.aimArcOrbs do -- 440
			do -- 440
				local m = self.aimArcOrbs[ai + 1].m -- 441
				if m == nil then -- 441
					goto __continue116 -- 442
				end -- 442
				if not showAim or p == nil then -- 442
					m.visible = false -- 444
					goto __continue116 -- 445
				end -- 445
				local frac = (ai + 1) / (#self.aimArcOrbs + 1) -- 447
				local t = frac * BOTTLE_FLY_TIME -- 448
				local bx0 = p.player.x -- 449
				local by0 = p.player.y + 34 -- 450
				local bd0 = p.player.depth -- 451
				local tx = p.bottleAimX >= 0 and p.bottleAimX or p.aimX -- 452
				local ty = p.bottleAimX >= 0 and p.bottleAimY or 0 -- 453
				local td = p.bottleAimDepth -- 454
				local vx = (tx - bx0) / BOTTLE_FLY_TIME -- 455
				local vd = (td - bd0) / BOTTLE_FLY_TIME -- 456
				local vy = (ty - by0 + 0.5 * GRAVITY * BOTTLE_FLY_TIME * BOTTLE_FLY_TIME) / BOTTLE_FLY_TIME -- 457
				local ax = bx0 + vx * t -- 458
				local ay = math.max(2, by0 + vy * t - 0.5 * GRAVITY * t * t) -- 459
				local ad = bd0 + vd * t -- 460
				m.visible = true -- 461
				m.position = Vec3(ax * U2M, ay * U2M, -ad * U2M) -- 462
				local s = 0.042 -- 463
				m.scale = Vec3(s, s, s) -- 464
				tintModel( -- 465
					m, -- 465
					245, -- 465
					214, -- 465
					146, -- 465
					0.78, -- 465
					220, -- 465
					176, -- 465
					98 -- 465
				) -- 465
			end -- 465
			::__continue116:: -- 465
			ai = ai + 1 -- 440
		end -- 440
	end -- 440
	local roomKey = p ~= nil and p.room.key or "title" -- 469
	local isEmber = isTitle or roomKey == "city_night" -- 470
	local isWarmDust = roomKey == "tower" or roomKey == "north_road" -- 471
	local baseX = isTitle and 0 or camEyeX -- 472
	for ____, d in ipairs(self.dustOrbs) do -- 473
		do -- 473
			if d.m == nil then -- 473
				goto __continue119 -- 474
			end -- 474
			if roomKey == "museum" then -- 474
				d.m.visible = false -- 476
				goto __continue119 -- 477
			end -- 477
			d.m.visible = true -- 479
			local tt = self.time * (isEmber and 0.85 or 0.45) + d.phase -- 480
			local x = baseX + d.ox + math.sin(tt * 1.1) * 0.55 -- 481
			local y = (d.oy + (isEmber and tt * 0.55 or math.sin(tt * 0.8) * 0.25)) % 3.6 + 0.25 -- 482
			local z = d.oz + math.cos(tt * 0.7) * 0.35 -- 483
			d.m.position = Vec3(x, y, z) -- 484
			local s = isEmber and 0.024 or 0.018 -- 485
			d.m.scale = Vec3(s, s, s) -- 486
			if isEmber then -- 486
				tintModel( -- 488
					d.m, -- 488
					255, -- 488
					142, -- 488
					64, -- 488
					0.75, -- 488
					255, -- 488
					118, -- 488
					38 -- 488
				) -- 488
			elseif isWarmDust then -- 488
				tintModel( -- 490
					d.m, -- 490
					246, -- 490
					218, -- 490
					162, -- 490
					0.48, -- 490
					198, -- 490
					160, -- 490
					96 -- 490
				) -- 490
			else -- 490
				tintModel( -- 492
					d.m, -- 492
					162, -- 492
					194, -- 492
					228, -- 492
					0.38, -- 492
					86, -- 492
					128, -- 492
					176 -- 492
				) -- 492
			end -- 492
		end -- 492
		::__continue119:: -- 492
	end -- 492
end -- 329
return ____exports -- 329