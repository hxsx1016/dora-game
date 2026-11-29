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
____exports.CameraDirector = __TS__Class() -- 35
local CameraDirector = ____exports.CameraDirector -- 35
CameraDirector.name = "CameraDirector" -- 35
function CameraDirector.prototype.____constructor(self) -- 35
	self.x = 0 -- 38
	self.y = 85 -- 39
	self.zoom = 1 -- 41
	self.shakeAmp = 0 -- 43
	self.shakeX = 0 -- 44
	self.shakeY = 0 -- 45
	self.shakePhase = 0 -- 46
	self.kickX = 0 -- 48
	self.kickY = 0 -- 49
	self.viewW = 1280 -- 54
	self.viewH = 720 -- 55
	self.ppu = 2.37 -- 56
	self.groundScreenY = 162 -- 57
end -- 35
function CameraDirector.prototype.setAnchorLock(self, lock) -- 60
	self.anchorLock = lock -- 61
end -- 60
function CameraDirector.prototype.getAnchorLock(self) -- 64
	return self.anchorLock -- 65
end -- 64
function CameraDirector.prototype.snap(self, p, w, h) -- 69
	self.anchorLock = nil -- 70
	local theme = themeOf(p.room.key) -- 71
	self.zoom = theme.defaultZoom -- 72
	self.shakeAmp = 0 -- 73
	self.shakeX = 0 -- 74
	self.shakeY = 0 -- 75
	self.kickX = 0 -- 76
	self.kickY = 0 -- 77
	self.x = p.player.x + p.player.facing * 42 -- 78
	self.y = self:targetCamY(p) -- 79
	self:recomputeMetrics(p, w, h) -- 80
end -- 69
function CameraDirector.prototype.addShake(self, amount) -- 84
	if amount > self.shakeAmp then -- 84
		self.shakeAmp = math.min(18, amount) -- 86
	else -- 86
		self.shakeAmp = math.min(18, self.shakeAmp + amount * 0.45) -- 88
	end -- 88
end -- 84
function CameraDirector.prototype.addKick(self, dx, dy) -- 93
	self.kickX = math.max( -- 94
		-14, -- 94
		math.min(14, self.kickX + dx) -- 94
	) -- 94
	self.kickY = math.max( -- 95
		-10, -- 95
		math.min(10, self.kickY + dy) -- 95
	) -- 95
end -- 93
function CameraDirector.prototype.update(self, dt, p, w, h) -- 99
	if self.anchorLock ~= nil then -- 99
		self.shakeAmp = 0 -- 101
		self.shakeX = 0 -- 102
		self.shakeY = 0 -- 103
		self.kickX = 0 -- 104
		self.kickY = 0 -- 105
		self:recomputeMetrics(p, w, h) -- 106
		return -- 107
	end -- 107
	local theme = themeOf(p.room.key) -- 109
	local desiredZoom = theme.defaultZoom -- 110
	if p.room.key == "prologue" and p.phase == "prologue-give" then -- 110
		desiredZoom = 1.24 -- 114
	elseif not p.childMode and p.escort.state == "calming" then -- 114
		desiredZoom = 1.2 -- 116
	elseif p.room.key == "gate" then -- 116
		if p.phase == "gate-hold" then -- 116
			desiredZoom = 0.88 -- 119
		elseif p.phase == "gate-count" then -- 119
			desiredZoom = 1.15 -- 121
		elseif p.phase == "gate-wait" then -- 121
			desiredZoom = 1.12 -- 124
		elseif p.phase == "gate-hand" then -- 124
			desiredZoom = 1.22 -- 126
		elseif p.phase == "gate-send" or p.phase == "gate-farewell" then -- 126
			desiredZoom = 1.06 -- 128
		end -- 128
	elseif p.room.key == "museum" then -- 128
		desiredZoom = p.phase == "museum-cabinet" and 1.14 or 1.06 -- 132
	elseif p.room.key == "outside" then -- 132
		desiredZoom = p.player.x < 560 and 0.94 or 1.02 -- 135
	elseif p.room.key == "forest" and p.player.x >= p.ox + 1160 and p.player.x <= p.ox + 1350 then -- 135
		desiredZoom = p.player.x < p.ox + 1280 and 1.12 or 0.98 -- 138
	elseif p.room.key == "tower" and p.phase ~= "tower-wait" then -- 138
		desiredZoom = 1.22 -- 140
	end -- 140
	local zk = math.min(1, dt * 3.8) -- 143
	if p.reloadOpen then -- 143
		desiredZoom = math.max(desiredZoom, 1.16) -- 146
	end -- 146
	self.zoom = self.zoom + (desiredZoom - self.zoom) * zk -- 148
	local lookAhead = p.player.facing * 48 -- 151
	if not p.childMode and p.aimX > 0 and w > 0 then -- 151
		local normMouse = (p.aimX / w - 0.5) * 2 -- 153
		lookAhead = lookAhead + normMouse * 36 -- 154
	end -- 154
	if p.room.key == "outside" and p.player.x < 520 then -- 154
		lookAhead = p.player.x < 280 and 96 or 18 -- 158
	end -- 158
	if p.room.key == "gate" and p.phase == "gate-hold" then -- 158
		lookAhead = 120 -- 161
	end -- 161
	if p.room.key == "prologue" and p.phase == "prologue-give" then -- 161
		lookAhead = (p.partner.x - p.player.x) * 0.5 -- 164
	end -- 164
	local tx = p.player.x + lookAhead -- 167
	local ty = self:targetCamY(p) -- 168
	local followK = math.min(1, dt * 6.5) -- 169
	self.x = self.x + (tx - self.x) * followK -- 170
	self.y = self.y + (ty - self.y) * math.min(1, dt * 5) -- 171
	local kickDecay = math.max(0, 1 - dt * 16.5) -- 174
	self.kickX = self.kickX * kickDecay -- 175
	self.kickY = self.kickY * kickDecay -- 176
	if math.abs(self.kickX) < 0.05 then -- 176
		self.kickX = 0 -- 177
	end -- 177
	if math.abs(self.kickY) < 0.05 then -- 177
		self.kickY = 0 -- 178
	end -- 178
	if self.shakeAmp > 0.08 then -- 178
		self.shakePhase = self.shakePhase + dt * 68 -- 181
		self.shakeX = math.sin(self.shakePhase * 1.3) * self.shakeAmp + self.kickX -- 182
		self.shakeY = math.cos(self.shakePhase * 1.7) * self.shakeAmp * 0.72 + self.kickY -- 183
		self.shakeAmp = self.shakeAmp * math.max(0, 1 - dt * 11.5) -- 184
	else -- 184
		self.shakeAmp = 0 -- 186
		self.shakeX = self.kickX -- 187
		self.shakeY = self.kickY -- 188
	end -- 188
	self:recomputeMetrics(p, w, h) -- 191
end -- 99
function CameraDirector.prototype.targetCamY(self, p) -- 194
	if p.room.key == "outside" and p.player.y >= 60 then -- 194
		return 102 -- 196
	end -- 196
	return 82 + math.max(0, p.player.y - 36) * 0.35 -- 198
end -- 194
function CameraDirector.prototype.recomputeMetrics(self, p, w, h) -- 201
	self.viewW = math.max(320, w) -- 202
	self.viewH = math.max(180, h) -- 203
	self.groundScreenY = self.viewH * GROUND_SCREEN_FRAC -- 204
	local lock = self.anchorLock -- 206
	if lock ~= nil then -- 206
		local basePpu = self.viewH / BASE_VIEW_UNITS_H -- 208
		local worldSpan = lock.thresholdWorldX - lock.footWorldX -- 209
		if lock.screenThresholdFracX ~= nil and math.abs(worldSpan) > 0.0001 then -- 209
			local screenSpan = (lock.screenThresholdFracX - lock.screenFootFracX) * self.viewW -- 211
			local solvedPpu = screenSpan / worldSpan -- 212
			if solvedPpu > 0.05 then -- 212
				self.ppu = solvedPpu -- 214
				self.zoom = solvedPpu / basePpu -- 215
			else -- 215
				if lock.zoomOverride ~= nil and lock.zoomOverride > 0.05 then -- 215
					self.zoom = lock.zoomOverride -- 218
				end -- 218
				self.ppu = basePpu * self.zoom -- 220
			end -- 220
		else -- 220
			if lock.zoomOverride ~= nil and lock.zoomOverride > 0.05 then -- 220
				self.zoom = lock.zoomOverride -- 224
			end -- 224
			self.ppu = basePpu * self.zoom -- 226
		end -- 226
		local footDepth = lock.footDepth or 0 -- 228
		self.x = lock.footWorldX - (lock.screenFootFracX - 0.5) * self.viewW / self.ppu -- 229
		local desiredYOffset = lock.footWorldY + footDepth * DEPTH_Y_SCALE - (lock.screenFootFracY * self.viewH - self.groundScreenY) / self.ppu -- 230
		self.y = 82 + desiredYOffset / 0.45 -- 231
		return -- 232
	end -- 232
	local aspect = self.viewW / self.viewH -- 237
	local aspectComp = aspect < 16 / 9 and math.max( -- 238
		0.82, -- 239
		math.min(1, aspect / (16 / 9)) -- 239
	) or 1 -- 239
	self.ppu = self.viewH / BASE_VIEW_UNITS_H * self.zoom * aspectComp -- 241
	local halfWorldW = self.viewW * 0.5 / self.ppu -- 244
	local spanX = p.room.maxX - p.room.minX -- 245
	if spanX <= halfWorldW * 2 then -- 245
		self.x = (p.room.minX + p.room.maxX) * 0.5 -- 247
	else -- 247
		local minCam = p.room.minX + halfWorldW -- 249
		local maxCam = p.room.maxX - halfWorldW -- 250
		if self.x < minCam then -- 250
			self.x = minCam -- 252
		end -- 252
		if self.x > maxCam then -- 252
			self.x = maxCam -- 255
		end -- 255
	end -- 255
end -- 201
function CameraDirector.prototype.sx(self, wx) -- 261
	return self.viewW * 0.5 + (wx - self.x) * self.ppu + self.shakeX -- 262
end -- 261
function CameraDirector.prototype.sy(self, wy, depth) -- 266
	if depth == nil then -- 266
		depth = 0 -- 266
	end -- 266
	local yOffset = (self.y - 82) * 0.45 -- 267
	return self.groundScreenY + (wy + depth * DEPTH_Y_SCALE - yOffset) * self.ppu + self.shakeY -- 268
end -- 266
function CameraDirector.prototype.len(self, worldLen) -- 272
	return worldLen * self.ppu -- 273
end -- 272
function CameraDirector.prototype.depthScale(self, depth, enabled) -- 281
	if enabled == nil then -- 281
		enabled = true -- 281
	end -- 281
	if not enabled then -- 281
		return 1 -- 283
	end -- 283
	local s = 1 - depth / 44 * 0.08 -- 285
	return math.max( -- 286
		0.88, -- 286
		math.min(1.08, s) -- 286
	) -- 286
end -- 281
function CameraDirector.prototype.depthShade(self, depth, enabled) -- 293
	if enabled == nil then -- 293
		enabled = true -- 293
	end -- 293
	if not enabled then -- 293
		return 1 -- 295
	end -- 295
	local t = math.max( -- 297
		0, -- 297
		math.min(1, (depth + 44) / 88) -- 297
	) -- 297
	return 1 - t * 0.19 -- 298
end -- 293
function CameraDirector.prototype.perspectiveX(self, screenX, depth, enabled) -- 305
	if enabled == nil then -- 305
		enabled = true -- 305
	end -- 305
	if not enabled then -- 305
		return screenX -- 307
	end -- 307
	local cx = self.viewW * 0.5 -- 309
	local scale = self:depthScale(depth, true) -- 310
	return cx + (screenX - cx) * scale -- 311
end -- 305
function CameraDirector.prototype.worldToScreen(self, wx, wy, depth) -- 315
	if depth == nil then -- 315
		depth = 0 -- 315
	end -- 315
	if self.projection ~= nil then -- 315
		return self.projection:worldToScreen(wx, wy, depth) -- 317
	end -- 317
	return { -- 319
		x = self:sx(wx), -- 320
		y = self:sy(wy, depth) -- 321
	} -- 321
end -- 315
function CameraDirector.prototype.screenToWorld(self, screenX, screenY) -- 326
	if self.projection ~= nil then -- 326
		return self.projection:screenToWorld(screenX, screenY) -- 328
	end -- 328
	local yOffset = (self.y - 82) * 0.45 -- 330
	return {x = self.x + (screenX - self.shakeX - self.viewW * 0.5) / self.ppu, y = yOffset + (screenY - self.shakeY - self.groundScreenY) / self.ppu} -- 331
end -- 326
return ____exports -- 326