-- [ts]: camera.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local ____exports = {} -- 1
local ____depth = require("Script.watch.depth") -- 9
local DEPTH_Y_SCALE = ____depth.DEPTH_Y_SCALE -- 9
local ____theme = require("Script.watch.fe.theme") -- 10
local themeOf = ____theme.themeOf -- 10
--- 基础竖直世界视野高度（zoom=1 时屏幕纵向容纳约 304 世界单位，1280×720 下约 2.37 px/单位）
local BASE_VIEW_UNITS_H = 304 -- 13
--- 地面基准线落在屏幕从底往上的比例（约 22.5%，留出大气天际与底部叙事字幕带）
local GROUND_SCREEN_FRAC = 0.225 -- 15
____exports.CameraDirector = __TS__Class() -- 46
local CameraDirector = ____exports.CameraDirector -- 46
CameraDirector.name = "CameraDirector" -- 46
function CameraDirector.prototype.____constructor(self) -- 46
	self.x = 0 -- 49
	self.y = 85 -- 50
	self.zoom = 1 -- 52
	self.shakeAmp = 0 -- 54
	self.shakeX = 0 -- 55
	self.shakeY = 0 -- 56
	self.shakePhase = 0 -- 57
	self.kickX = 0 -- 59
	self.kickY = 0 -- 60
	self.viewW = 1280 -- 65
	self.viewH = 720 -- 66
	self.ppu = 2.37 -- 67
	self.aspectComp = 1 -- 68
	self.wideComp = 1 -- 69
	self.groundScreenY = 162 -- 70
end -- 46
function CameraDirector.prototype.setAnchorLock(self, lock) -- 73
	self.anchorLock = lock -- 74
end -- 73
function CameraDirector.prototype.getAnchorLock(self) -- 77
	return self.anchorLock -- 78
end -- 77
function CameraDirector.prototype.snap(self, p, w, h) -- 82
	self.anchorLock = nil -- 83
	local theme = themeOf(p.room.key) -- 84
	self.zoom = theme.defaultZoom -- 85
	self.shakeAmp = 0 -- 86
	self.shakeX = 0 -- 87
	self.shakeY = 0 -- 88
	self.kickX = 0 -- 89
	self.kickY = 0 -- 90
	self.x = p.player.x + p.player.facing * 42 -- 91
	self.y = self:targetCamY(p) -- 92
	self:recomputeMetrics(p, w, h) -- 93
end -- 82
function CameraDirector.prototype.addShake(self, amount) -- 97
	if amount > self.shakeAmp then -- 98
		self.shakeAmp = math.min(18, amount) -- 99
	else -- 99
		self.shakeAmp = math.min(18, self.shakeAmp + amount * 0.45) -- 101
	end -- 101
end -- 97
function CameraDirector.prototype.addKick(self, dx, dy) -- 106
	self.kickX = math.max( -- 107
		-14, -- 107
		math.min(14, self.kickX + dx) -- 107
	) -- 107
	self.kickY = math.max( -- 108
		-10, -- 108
		math.min(10, self.kickY + dy) -- 108
	) -- 108
end -- 106
function CameraDirector.prototype.update(self, dt, p, w, h) -- 112
	if self.anchorLock ~= nil then -- 113
		self.shakeAmp = 0 -- 114
		self.shakeX = 0 -- 115
		self.shakeY = 0 -- 116
		self.kickX = 0 -- 117
		self.kickY = 0 -- 118
		self:recomputeMetrics(p, w, h) -- 119
		return -- 120
	end -- 120
	local theme = themeOf(p.room.key) -- 122
	local desiredZoom = theme.defaultZoom -- 123
	if (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-give" then -- 126
		desiredZoom = 1.24 -- 127
	elseif not p.childMode and p.escort.state == "calming" then -- 128
		desiredZoom = 1.2 -- 129
	elseif p.room.key == "city_night" then -- 130
		if p.phase == "gate-hold" then -- 131
			desiredZoom = 0.88 -- 132
		elseif p.phase == "gate-count" then -- 133
			desiredZoom = 1.15 -- 134
		elseif p.phase == "gate-wait" then -- 135
			desiredZoom = 1.12 -- 136
		elseif p.phase == "gate-hand" then -- 137
			desiredZoom = 1.22 -- 138
		elseif p.phase == "gate-send" or p.phase == "gate-farewell" then -- 139
			desiredZoom = 1.06 -- 140
		elseif p.player.x < 650 then -- 141
			desiredZoom = 1.12 -- 142
		elseif p.player.x < 2740 then -- 143
			desiredZoom = 0.96 -- 144
		elseif p.player.x < 3880 then -- 145
			desiredZoom = 0.94 -- 146
		elseif p.player.x < 5340 then -- 147
			desiredZoom = 1.02 -- 148
		else -- 148
			desiredZoom = 0.88 -- 150
		end -- 150
	elseif p.room.key == "north_road" then -- 152
		if p.player.x >= 2420 and p.player.x <= 3080 then -- 153
			desiredZoom = 1.08 -- 154
		elseif p.player.x >= 3600 then -- 155
			desiredZoom = 0.9 -- 156
		else -- 156
			desiredZoom = 0.94 -- 158
		end -- 158
	elseif p.room.key == "gate" then -- 160
		if p.phase == "gate-hold" then -- 161
			desiredZoom = 0.88 -- 162
		elseif p.phase == "gate-count" then -- 163
			desiredZoom = 1.15 -- 164
		elseif p.phase == "gate-wait" then -- 165
			desiredZoom = 1.12 -- 167
		elseif p.phase == "gate-hand" then -- 168
			desiredZoom = 1.22 -- 169
		elseif p.phase == "gate-send" or p.phase == "gate-farewell" then -- 170
			desiredZoom = 1.06 -- 171
		end -- 171
	elseif p.room.key == "museum" then -- 173
		desiredZoom = p.phase == "museum-cabinet" and 1.14 or 1.06 -- 175
	elseif p.room.key == "outside" then -- 176
		desiredZoom = p.player.x < 560 and 0.94 or 1.02 -- 178
	elseif p.room.key == "forest" and p.player.x >= p.ox + 1160 and p.player.x <= p.ox + 1350 then -- 179
		desiredZoom = p.player.x < p.ox + 1280 and 1.12 or 0.98 -- 181
	elseif p.room.key == "tower" and p.phase ~= "tower-wait" then -- 182
		desiredZoom = 1.22 -- 183
	end -- 183
	local zk = math.min(1, dt * 3.8) -- 186
	if p.reloadOpen then -- 187
		desiredZoom = math.max(desiredZoom, 1.16) -- 189
	end -- 189
	self.zoom = self.zoom + (desiredZoom - self.zoom) * zk -- 191
	local lookAhead = p.player.facing * 48 -- 194
	if not p.childMode and p.aimX > 0 and w > 0 then -- 195
		local normMouse = (p.aimX / w - 0.5) * 2 -- 196
		lookAhead = lookAhead + normMouse * 36 -- 197
	end -- 197
	if p.room.key == "outside" and p.player.x < 520 then -- 199
		lookAhead = p.player.x < 280 and 96 or 18 -- 201
	end -- 201
	if (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-hold" then -- 203
		lookAhead = 120 -- 204
	end -- 204
	if (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-give" then -- 206
		lookAhead = (p.partner.x - p.player.x) * 0.5 -- 207
	end -- 207
	local tx = p.player.x + lookAhead -- 210
	local ty = self:targetCamY(p) -- 211
	local followK = math.min(1, dt * 6.5) -- 212
	self.x = self.x + (tx - self.x) * followK -- 213
	self.y = self.y + (ty - self.y) * math.min(1, dt * 5) -- 214
	local kickDecay = math.max(0, 1 - dt * 16.5) -- 217
	self.kickX = self.kickX * kickDecay -- 218
	self.kickY = self.kickY * kickDecay -- 219
	if math.abs(self.kickX) < 0.05 then -- 220
		self.kickX = 0 -- 220
	end -- 220
	if math.abs(self.kickY) < 0.05 then -- 221
		self.kickY = 0 -- 221
	end -- 221
	if self.shakeAmp > 0.08 then -- 223
		self.shakePhase = self.shakePhase + dt * 68 -- 224
		self.shakeX = math.sin(self.shakePhase * 1.3) * self.shakeAmp + self.kickX -- 225
		self.shakeY = math.cos(self.shakePhase * 1.7) * self.shakeAmp * 0.72 + self.kickY -- 226
		self.shakeAmp = self.shakeAmp * math.max(0, 1 - dt * 11.5) -- 227
	else -- 227
		self.shakeAmp = 0 -- 229
		self.shakeX = self.kickX -- 230
		self.shakeY = self.kickY -- 231
	end -- 231
	self:recomputeMetrics(p, w, h) -- 234
end -- 112
function CameraDirector.prototype.targetCamY(self, p) -- 237
	if p.room.key == "outside" and p.player.y >= 60 then -- 238
		return 102 -- 239
	end -- 239
	return 82 + math.max(0, p.player.y - 36) * 0.35 -- 241
end -- 237
function CameraDirector.prototype.recomputeMetrics(self, p, w, h) -- 244
	self.viewW = math.max(320, w) -- 245
	self.viewH = math.max(180, h) -- 246
	self.groundScreenY = self.viewH * GROUND_SCREEN_FRAC -- 247
	local aspect = self.viewW / math.max(1, self.viewH) -- 251
	local aspectComp = aspect < 16 / 9 and math.max( -- 252
		0.82, -- 253
		math.min(1, aspect / (16 / 9)) -- 253
	) or 1 -- 254
	local wideComp = aspect > 16 / 9 and math.min( -- 255
		1.16, -- 256
		math.sqrt(aspect / (16 / 9)) -- 256
	) or 1 -- 257
	self.aspectComp = aspectComp -- 258
	self.wideComp = wideComp -- 259
	local lock = self.anchorLock -- 261
	if lock ~= nil then -- 262
		local basePpu = self.viewH / BASE_VIEW_UNITS_H * aspectComp * wideComp -- 263
		local worldSpan = lock.thresholdWorldX - lock.footWorldX -- 264
		if lock.screenThresholdFracX ~= nil and math.abs(worldSpan) > 0.0001 then -- 265
			local effW = math.min(self.viewW, self.viewH * (16 / 9) * wideComp) -- 266
			local screenSpan = (lock.screenThresholdFracX - lock.screenFootFracX) * effW -- 267
			local solvedPpu = screenSpan / worldSpan -- 268
			if solvedPpu > 0.05 then -- 269
				self.ppu = solvedPpu -- 270
				self.zoom = solvedPpu / basePpu -- 271
			else -- 271
				if lock.zoomOverride ~= nil and lock.zoomOverride > 0.05 then -- 273
					self.zoom = lock.zoomOverride -- 274
				end -- 274
				self.ppu = basePpu * self.zoom -- 276
			end -- 276
		else -- 276
			if lock.zoomOverride ~= nil and lock.zoomOverride > 0.05 then -- 279
				self.zoom = lock.zoomOverride -- 280
			end -- 280
			self.ppu = basePpu * self.zoom -- 282
		end -- 282
		local footDepth = lock.footDepth or 0 -- 284
		self.x = lock.footWorldX - (lock.screenFootFracX - 0.5) * self.viewW / self.ppu -- 285
		local desiredYOffset = lock.footWorldY + footDepth * DEPTH_Y_SCALE - (lock.screenFootFracY * self.viewH - self.groundScreenY) / self.ppu -- 286
		self.y = 82 + desiredYOffset / 0.45 -- 287
		return -- 288
	end -- 288
	self.ppu = self.viewH / BASE_VIEW_UNITS_H * self.zoom * aspectComp * wideComp -- 291
	local halfWorldW = self.viewW * 0.5 / self.ppu -- 294
	local spanX = p.room.maxX - p.room.minX -- 295
	if spanX <= halfWorldW * 2 then -- 296
		self.x = (p.room.minX + p.room.maxX) * 0.5 -- 297
	else -- 297
		local minCam = p.room.minX + halfWorldW -- 299
		local maxCam = p.room.maxX - halfWorldW -- 300
		if self.x < minCam then -- 301
			self.x = minCam -- 302
		end -- 302
		if self.x > maxCam then -- 304
			self.x = maxCam -- 305
		end -- 305
	end -- 305
end -- 244
function CameraDirector.prototype.sx(self, wx) -- 311
	return self.viewW * 0.5 + (wx - self.x) * self.ppu + self.shakeX -- 312
end -- 311
function CameraDirector.prototype.sy(self, wy, depth) -- 316
	if depth == nil then -- 316
		depth = 0 -- 316
	end -- 316
	local yOffset = (self.y - 82) * 0.45 -- 317
	return self.groundScreenY + (wy + depth * DEPTH_Y_SCALE - yOffset) * self.ppu + self.shakeY -- 318
end -- 316
function CameraDirector.prototype.len(self, worldLen) -- 322
	return worldLen * self.ppu -- 323
end -- 322
function CameraDirector.prototype.depthScale(self, depth, enabled) -- 331
	if enabled == nil then -- 331
		enabled = true -- 331
	end -- 331
	if not enabled then -- 332
		return 1 -- 333
	end -- 333
	local s = 1 - depth / 44 * 0.08 -- 335
	return math.max( -- 336
		0.88, -- 336
		math.min(1.08, s) -- 336
	) -- 336
end -- 331
function CameraDirector.prototype.depthShade(self, depth, enabled) -- 343
	if enabled == nil then -- 343
		enabled = true -- 343
	end -- 343
	if not enabled then -- 344
		return 1 -- 345
	end -- 345
	local t = math.max( -- 347
		0, -- 347
		math.min(1, (depth + 44) / 88) -- 347
	) -- 347
	return 1 - t * 0.19 -- 348
end -- 343
function CameraDirector.prototype.perspectiveX(self, screenX, depth, enabled) -- 355
	if enabled == nil then -- 355
		enabled = true -- 355
	end -- 355
	if not enabled then -- 356
		return screenX -- 357
	end -- 357
	local cx = self.viewW * 0.5 -- 359
	local scale = self:depthScale(depth, true) -- 360
	return cx + (screenX - cx) * scale -- 361
end -- 355
function CameraDirector.prototype.worldToScreen(self, wx, wy, depth) -- 365
	if depth == nil then -- 365
		depth = 0 -- 365
	end -- 365
	if self.projection ~= nil then -- 366
		return self.projection:worldToScreen(wx, wy, depth) -- 367
	end -- 367
	return { -- 369
		x = self:sx(wx), -- 370
		y = self:sy(wy, depth) -- 371
	} -- 371
end -- 365
function CameraDirector.prototype.worldToScreenEx(self, wx, wy, depth) -- 376
	if depth == nil then -- 376
		depth = 0 -- 376
	end -- 376
	if self.projection ~= nil and self.projection.worldToScreenEx ~= nil then -- 377
		return self.projection:worldToScreenEx(wx, wy, depth) -- 378
	end -- 378
	local pt = self:worldToScreen(wx, wy, depth) -- 380
	return { -- 381
		x = pt.x, -- 382
		y = pt.y, -- 383
		inFront = true, -- 384
		dirX = pt.x - self.viewW * 0.5, -- 385
		dirY = pt.y - self.viewH * 0.5 -- 386
	} -- 386
end -- 376
function CameraDirector.prototype.screenToWorld(self, screenX, screenY) -- 391
	if self.projection ~= nil then -- 392
		return self.projection:screenToWorld(screenX, screenY) -- 393
	end -- 393
	local yOffset = (self.y - 82) * 0.45 -- 395
	return {x = self.x + (screenX - self.shakeX - self.viewW * 0.5) / self.ppu, y = yOffset + (screenY - self.shakeY - self.groundScreenY) / self.ppu} -- 396
end -- 391
return ____exports -- 391
