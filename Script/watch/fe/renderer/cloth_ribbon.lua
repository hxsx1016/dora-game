-- [ts]: cloth_ribbon.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 11
local Color = ____Dora.Color -- 11
local Vec2 = ____Dora.Vec2 -- 11
local RibbonChain = __TS__Class() -- 22
RibbonChain.name = "RibbonChain" -- 22
function RibbonChain.prototype.____constructor(self, count, segLen, baseWidth, tipWidth, gravity, windMul, damping, colRoot, colTip, colOutline) -- 35
	self.nodes = {} -- 23
	self.initialized = false -- 24
	self.segLen = segLen -- 47
	self.baseWidth = baseWidth -- 48
	self.tipWidth = tipWidth -- 49
	self.gravity = gravity -- 50
	self.windMul = windMul -- 51
	self.damping = damping -- 52
	self.colRoot = colRoot -- 53
	self.colTip = colTip -- 54
	self.colOutline = colOutline -- 55
	do -- 55
		local i = 0 -- 56
		while i < count do -- 56
			local ____self_nodes_0 = self.nodes -- 56
			____self_nodes_0[#____self_nodes_0 + 1] = {x = 0, y = 0, px = 0, py = 0} -- 57
			i = i + 1 -- 56
		end -- 56
	end -- 56
end -- 35
function RibbonChain.prototype.reset(self) -- 61
	self.initialized = false -- 62
end -- 61
function RibbonChain.prototype.snap(self, ax, ay, facing) -- 65
	local f = facing >= 0 and 1 or -1 -- 66
	do -- 66
		local i = 0 -- 67
		while i < #self.nodes do -- 67
			local nx = ax - f * i * self.segLen * 0.88 -- 68
			local ny = ay - i * self.segLen * 0.25 -- 69
			self.nodes[i + 1].x = nx -- 70
			self.nodes[i + 1].y = ny -- 71
			self.nodes[i + 1].px = nx -- 72
			self.nodes[i + 1].py = ny -- 73
			i = i + 1 -- 67
		end -- 67
	end -- 67
	self.initialized = true -- 75
end -- 65
function RibbonChain.prototype.impulse(self, vx, vy) -- 78
	if not self.initialized then -- 78
		return -- 80
	end -- 80
	do -- 80
		local i = 1 -- 82
		while i < #self.nodes do -- 82
			local w = i / math.max(1, #self.nodes - 1) -- 83
			local ____self_nodes_index_1, ____px_2 = self.nodes[i + 1], "px" -- 83
			____self_nodes_index_1[____px_2] = ____self_nodes_index_1[____px_2] - vx * w * 0.016 -- 84
			local ____self_nodes_index_3, ____py_4 = self.nodes[i + 1], "py" -- 84
			____self_nodes_index_3[____py_4] = ____self_nodes_index_3[____py_4] - vy * w * 0.016 -- 85
			i = i + 1 -- 82
		end -- 82
	end -- 82
end -- 78
function RibbonChain.prototype.step(self, dt, ax, ay, facing, windX, windY, phaseTime, phaseOffset) -- 89
	local f = facing >= 0 and 1 or -1 -- 90
	if not self.initialized then -- 90
		self:snap(ax, ay, f) -- 92
		return -- 93
	end -- 93
	local jdx = ax - self.nodes[1].x -- 95
	local jdy = ay - self.nodes[1].y -- 96
	local jumpDist = math.sqrt(jdx * jdx + jdy * jdy) -- 97
	if jumpDist > 92 then -- 97
		self:snap(ax, ay, f) -- 99
		return -- 100
	end -- 100
	if dt <= 0 then -- 100
		return -- 103
	end -- 103
	local safeDt = math.min(0.033, dt) -- 105
	local dt2 = safeDt * safeDt -- 106
	self.nodes[1].x = ax -- 109
	self.nodes[1].y = ay -- 110
	self.nodes[1].px = ax -- 111
	self.nodes[1].py = ay -- 112
	local nLen = #self.nodes -- 115
	do -- 115
		local i = 1 -- 116
		while i < nLen do -- 116
			local n = self.nodes[i + 1] -- 117
			local frac = i / (nLen - 1) -- 118
			local vx = (n.x - n.px) * self.damping -- 119
			local vy = (n.y - n.py) * self.damping -- 120
			n.px = n.x -- 121
			n.py = n.y -- 122
			local flutter = math.sin(phaseTime * 7.5 - i * 1.15 + phaseOffset) * (10 + 16 * frac) -- 123
			local gustX = (windX - f * 10) * self.windMul -- 124
			local gustY = windY * self.windMul + flutter -- 125
			n.x = n.x + (vx + gustX * dt2) -- 126
			n.y = n.y + (vy + (self.gravity + gustY) * dt2) -- 127
			i = i + 1 -- 116
		end -- 116
	end -- 116
	do -- 116
		local iter = 0 -- 131
		while iter < 3 do -- 131
			self.nodes[1].x = ax -- 132
			self.nodes[1].y = ay -- 133
			do -- 133
				local i = 1 -- 134
				while i < nLen do -- 134
					local prev = self.nodes[i] -- 135
					local cur = self.nodes[i + 1] -- 136
					local dx = cur.x - prev.x -- 137
					local dy = cur.y - prev.y -- 138
					local dist = math.sqrt(dx * dx + dy * dy) -- 139
					if dist > 0.0001 then -- 139
						local diff = (dist - self.segLen) / dist -- 141
						if i == 1 then -- 141
							cur.x = cur.x - dx * diff -- 143
							cur.y = cur.y - dy * diff -- 144
						else -- 144
							prev.x = prev.x + dx * diff * 0.25 -- 146
							prev.y = prev.y + dy * diff * 0.25 -- 147
							cur.x = cur.x - dx * diff * 0.75 -- 148
							cur.y = cur.y - dy * diff * 0.75 -- 149
						end -- 149
					end -- 149
					i = i + 1 -- 134
				end -- 134
			end -- 134
			iter = iter + 1 -- 131
		end -- 131
	end -- 131
end -- 89
function RibbonChain.prototype.draw(self, draw, cam, depth, dScale, opacity, shadeMul) -- 156
	if not self.initialized or opacity <= 0.02 then -- 156
		return -- 158
	end -- 158
	local nLen = #self.nodes -- 160
	local pts = {} -- 161
	do -- 161
		local i = 0 -- 162
		while i < nLen do -- 162
			local n = self.nodes[i + 1] -- 163
			pts[#pts + 1] = Vec2( -- 164
				math.floor(cam:sx(n.x) + 0.5), -- 164
				math.floor(cam:sy(n.y, depth) + 0.5) -- 164
			) -- 164
			i = i + 1 -- 162
		end -- 162
	end -- 162
	local aOut = math.floor(220 * opacity + 0.5) -- 166
	local outCol = Color( -- 167
		math.floor(self.colOutline.r * shadeMul + 0.5), -- 168
		math.floor(self.colOutline.g * shadeMul + 0.5), -- 169
		math.floor(self.colOutline.b * shadeMul + 0.5), -- 170
		aOut -- 171
	) -- 171
	do -- 171
		local i = 0 -- 174
		while i < nLen - 1 do -- 174
			local t = i / math.max(1, nLen - 2) -- 175
			local w = math.max(0.95, (self.baseWidth + (self.tipWidth - self.baseWidth) * t) * dScale * (cam.ppu / 2.37)) -- 176
			draw:drawSegment(pts[i + 1], pts[i + 1 + 1], w + 0.9, outCol) -- 177
			i = i + 1 -- 174
		end -- 174
	end -- 174
	do -- 174
		local i = 0 -- 179
		while i < nLen - 1 do -- 179
			local t = i / math.max(1, nLen - 2) -- 180
			local w = math.max(0.85, (self.baseWidth + (self.tipWidth - self.baseWidth) * t) * dScale * (cam.ppu / 2.37)) -- 181
			local r = math.floor((self.colRoot.r + (self.colTip.r - self.colRoot.r) * t) * shadeMul + 0.5) -- 182
			local g = math.floor((self.colRoot.g + (self.colTip.g - self.colRoot.g) * t) * shadeMul + 0.5) -- 183
			local b = math.floor((self.colRoot.b + (self.colTip.b - self.colRoot.b) * t) * shadeMul + 0.5) -- 184
			draw:drawSegment( -- 185
				pts[i + 1], -- 185
				pts[i + 1 + 1], -- 185
				w, -- 185
				Color( -- 185
					r, -- 185
					g, -- 185
					b, -- 185
					math.floor(235 * opacity + 0.5) -- 185
				) -- 185
			) -- 185
			i = i + 1 -- 179
		end -- 179
	end -- 179
end -- 156
local PLUME_ROOT = {r = 176, g = 52, b = 44, a = 255} -- 190
local PLUME_TIP = {r = 132, g = 34, b = 30, a = 255} -- 191
local PLUME_OUT = {r = 34, g = 18, b = 18, a = 255} -- 192
local BAND_ROOT = {r = 66, g = 82, b = 112, a = 255} -- 194
local BAND_TIP = {r = 44, g = 58, b = 84, a = 255} -- 195
local BAND_OUT = {r = 20, g = 24, b = 34, a = 255} -- 196
local CHILD_RIB_ROOT = {r = 204, g = 68, b = 54, a = 255} -- 198
local CHILD_RIB_TIP = {r = 162, g = 46, b = 38, a = 255} -- 199
____exports.ClothRibbonSystem = __TS__Class() -- 201
local ClothRibbonSystem = ____exports.ClothRibbonSystem -- 201
ClothRibbonSystem.name = "ClothRibbonSystem" -- 201
function ClothRibbonSystem.prototype.____constructor(self) -- 209
	self.time = 0 -- 202
	self.zsPlume = __TS__New( -- 203
		RibbonChain, -- 203
		4, -- 203
		2.5, -- 203
		1.7, -- 203
		0.9, -- 203
		-220, -- 203
		0.9, -- 203
		0.82, -- 203
		PLUME_ROOT, -- 203
		PLUME_TIP, -- 203
		PLUME_OUT -- 203
	) -- 203
	self.zsBand = __TS__New( -- 204
		RibbonChain, -- 204
		5, -- 204
		2.4, -- 204
		1.5, -- 204
		0.8, -- 204
		-260, -- 204
		1, -- 204
		0.83, -- 204
		BAND_ROOT, -- 204
		BAND_TIP, -- 204
		BAND_OUT -- 204
	) -- 204
	self.xmRibbonA = __TS__New( -- 205
		RibbonChain, -- 205
		4, -- 205
		2.2, -- 205
		1.5, -- 205
		0.8, -- 205
		-245, -- 205
		0.95, -- 205
		0.82, -- 205
		CHILD_RIB_ROOT, -- 205
		CHILD_RIB_TIP, -- 205
		PLUME_OUT -- 205
	) -- 205
	self.xmRibbonB = __TS__New( -- 206
		RibbonChain, -- 206
		4, -- 206
		2, -- 206
		1.3, -- 206
		0.7, -- 206
		-265, -- 206
		1.05, -- 206
		0.81, -- 206
		CHILD_RIB_TIP, -- 206
		CHILD_RIB_ROOT, -- 206
		PLUME_OUT -- 206
	) -- 206
	self.leaderTassels = {} -- 207
	do -- 207
		local i = 0 -- 210
		while i < 4 do -- 210
			local ____self_leaderTassels_5 = self.leaderTassels -- 210
			____self_leaderTassels_5[#____self_leaderTassels_5 + 1] = __TS__New( -- 211
				RibbonChain, -- 212
				5, -- 212
				2.8, -- 212
				1.7, -- 212
				0.8, -- 212
				-230, -- 212
				1.05, -- 212
				0.83, -- 212
				PLUME_ROOT, -- 212
				PLUME_TIP, -- 212
				PLUME_OUT -- 212
			) -- 212
			i = i + 1 -- 210
		end -- 210
	end -- 210
end -- 209
function ClothRibbonSystem.prototype.reset(self) -- 217
	self.time = 0 -- 218
	self.zsPlume:reset() -- 219
	self.zsBand:reset() -- 220
	self.xmRibbonA:reset() -- 221
	self.xmRibbonB:reset() -- 222
	do -- 222
		local i = 0 -- 223
		while i < #self.leaderTassels do -- 223
			self.leaderTassels[i + 1]:reset() -- 224
			i = i + 1 -- 223
		end -- 223
	end -- 223
end -- 217
function ClothRibbonSystem.prototype.impulseSoldier(self, vx, vy) -- 228
	self.zsPlume:impulse(vx, vy) -- 229
	self.zsBand:impulse(vx * 1.1, vy * 0.9) -- 230
end -- 228
function ClothRibbonSystem.prototype.impulseChild(self, vx, vy) -- 233
	self.xmRibbonA:impulse(vx, vy) -- 234
	self.xmRibbonB:impulse(vx * 1.05, vy * 0.9) -- 235
end -- 233
function ClothRibbonSystem.prototype.advanceClock(self, dt) -- 238
	if dt > 0 then -- 238
		self.time = self.time + dt -- 240
	end -- 240
end -- 238
function ClothRibbonSystem.prototype.windAt(self) -- 244
	local wx = -10 + math.sin(self.time * 1.5) * 11 + math.sin(self.time * 3.8) * 5 -- 245
	local wy = math.cos(self.time * 2.2) * 7 -- 246
	return {wx = wx, wy = wy} -- 247
end -- 244
function ClothRibbonSystem.prototype.updateAndDrawSoldier(self, draw, cam, dt, wx, wy, h, depth, facing, dScale, shadeMul, crouchFactor, opacity) -- 250
	if opacity == nil then -- 250
		opacity = 1 -- 262
	end -- 262
	local f = facing >= 0 and 1 or -1 -- 264
	local wind = self:windAt() -- 265
	local effH = h * crouchFactor -- 266
	local plumeX = wx - f * 1 -- 268
	local plumeY = wy + effH * 0.905 -- 269
	local bandX = wx - f * 3.6 -- 270
	local bandY = wy + effH * 0.805 -- 271
	self.zsPlume:step( -- 273
		dt, -- 273
		plumeX, -- 273
		plumeY, -- 273
		f, -- 273
		wind.wx, -- 273
		wind.wy, -- 273
		self.time, -- 273
		0 -- 273
	) -- 273
	self.zsBand:step( -- 274
		dt, -- 274
		bandX, -- 274
		bandY, -- 274
		f, -- 274
		wind.wx, -- 274
		wind.wy, -- 274
		self.time, -- 274
		1.4 -- 274
	) -- 274
	if opacity <= 0.02 then -- 274
		return -- 276
	end -- 276
	self.zsBand:draw( -- 278
		draw, -- 278
		cam, -- 278
		depth, -- 278
		dScale, -- 278
		0.88 * opacity, -- 278
		shadeMul -- 278
	) -- 278
	self.zsPlume:draw( -- 279
		draw, -- 279
		cam, -- 279
		depth, -- 279
		dScale, -- 279
		0.94 * opacity, -- 279
		shadeMul -- 279
	) -- 279
end -- 250
function ClothRibbonSystem.prototype.updateAndDrawChild(self, draw, cam, dt, wx, wy, h, depth, facing, dScale, shadeMul, crouching) -- 282
	local f = facing >= 0 and 1 or -1 -- 295
	local wind = self:windAt() -- 296
	local anchorX = crouching and wx - f * 1.6 or wx - f * 2.6 -- 298
	local anchorY = crouching and wy + h * 0.72 or wy + h * 0.785 -- 299
	self.xmRibbonA:step( -- 301
		dt, -- 301
		anchorX, -- 301
		anchorY, -- 301
		f, -- 301
		wind.wx, -- 301
		wind.wy, -- 301
		self.time, -- 301
		0.7 -- 301
	) -- 301
	self.xmRibbonB:step( -- 302
		dt, -- 302
		anchorX - f * 0.9, -- 302
		anchorY - 1.1, -- 302
		f, -- 302
		wind.wx, -- 302
		wind.wy, -- 302
		self.time, -- 302
		2.3 -- 302
	) -- 302
	self.xmRibbonB:draw( -- 303
		draw, -- 303
		cam, -- 303
		depth, -- 303
		dScale, -- 303
		0.84, -- 303
		shadeMul -- 303
	) -- 303
	self.xmRibbonA:draw( -- 304
		draw, -- 304
		cam, -- 304
		depth, -- 304
		dScale, -- 304
		0.94, -- 304
		shadeMul -- 304
	) -- 304
end -- 282
function ClothRibbonSystem.prototype.updateAndDrawLeader(self, draw, cam, dt, slotIndex, wx, wy, h, depth, facing, dScale, shadeMul, opacity) -- 307
	local idx = math.abs(slotIndex) % #self.leaderTassels -- 321
	local chain = self.leaderTassels[idx + 1] -- 322
	local f = facing >= 0 and 1 or -1 -- 323
	local wind = self:windAt() -- 324
	chain:step( -- 325
		dt, -- 325
		wx - f * 1, -- 325
		wy + h * 0.99, -- 325
		f, -- 325
		wind.wx, -- 325
		wind.wy, -- 325
		self.time, -- 325
		idx * 1.7 -- 325
	) -- 325
	chain:draw( -- 326
		draw, -- 326
		cam, -- 326
		depth, -- 326
		dScale, -- 326
		opacity * 0.94, -- 326
		shadeMul -- 326
	) -- 326
end -- 307
return ____exports -- 307