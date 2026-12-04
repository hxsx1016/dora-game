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
	self.aspectComp = 1 -- 57
	self.wideComp = 1 -- 58
	self.groundScreenY = 162 -- 59
end -- 35
function CameraDirector.prototype.setAnchorLock(self, lock) -- 62
	self.anchorLock = lock -- 63
end -- 62
function CameraDirector.prototype.getAnchorLock(self) -- 66
	return self.anchorLock -- 67
end -- 66
function CameraDirector.prototype.snap(self, p, w, h) -- 71
	self.anchorLock = nil -- 72
	local theme = themeOf(p.room.key) -- 73
	self.zoom = theme.defaultZoom -- 74
	self.shakeAmp = 0 -- 75
	self.shakeX = 0 -- 76
	self.shakeY = 0 -- 77
	self.kickX = 0 -- 78
	self.kickY = 0 -- 79
	self.x = p.player.x + p.player.facing * 42 -- 80
	self.y = self:targetCamY(p) -- 81
	self:recomputeMetrics(p, w, h) -- 82
end -- 71
function CameraDirector.prototype.addShake(self, amount) -- 86
	if amount > self.shakeAmp then -- 86
		self.shakeAmp = math.min(18, amount) -- 88
	else -- 88
		self.shakeAmp = math.min(18, self.shakeAmp + amount * 0.45) -- 90
	end -- 90
end -- 86
function CameraDirector.prototype.addKick(self, dx, dy) -- 95
	self.kickX = math.max( -- 96
		-14, -- 96
		math.min(14, self.kickX + dx) -- 96
	) -- 96
	self.kickY = math.max( -- 97
		-10, -- 97
		math.min(10, self.kickY + dy) -- 97
	) -- 97
end -- 95
function CameraDirector.prototype.update(self, dt, p, w, h) -- 101
	if self.anchorLock ~= nil then -- 101
		self.shakeAmp = 0 -- 103
		self.shakeX = 0 -- 104
		self.shakeY = 0 -- 105
		self.kickX = 0 -- 106
		self.kickY = 0 -- 107
		self:recomputeMetrics(p, w, h) -- 108
		return -- 109
	end -- 109
	local theme = themeOf(p.room.key) -- 111
	local desiredZoom = theme.defaultZoom -- 112
	if p.room.key == "prologue" and p.phase == "prologue-give" then -- 112
		desiredZoom = 1.24 -- 116
	elseif not p.childMode and p.escort.state == "calming" then -- 116
		desiredZoom = 1.2 -- 118
	elseif p.room.key == "gate" then -- 118
		if p.phase == "gate-hold" then -- 118
			desiredZoom = 0.88 -- 121
		elseif p.phase == "gate-count" then -- 121
			desiredZoom = 1.15 -- 123
		elseif p.phase == "gate-wait" then -- 123
			desiredZoom = 1.12 -- 126
		elseif p.phase == "gate-hand" then -- 126
			desiredZoom = 1.22 -- 128
		elseif p.phase == "gate-send" or p.phase == "gate-farewell" then -- 128
			desiredZoom = 1.06 -- 130
		end -- 130
	elseif p.room.key == "museum" then -- 130
		desiredZoom = p.phase == "museum-cabinet" and 1.14 or 1.06 -- 134
	elseif p.room.key == "outside" then -- 134
		desiredZoom = p.player.x < 560 and 0.94 or 1.02 -- 137
	elseif p.room.key == "forest" and p.player.x >= p.ox + 1160 and p.player.x <= p.ox + 1350 then -- 137
		desiredZoom = p.player.x < p.ox + 1280 and 1.12 or 0.98 -- 140
	elseif p.room.key == "tower" and p.phase ~= "tower-wait" then -- 140
		desiredZoom = 1.22 -- 142
	end -- 142
	local zk = math.min(1, dt * 3.8) -- 145
	if p.reloadOpen then -- 145
		desiredZoom = math.max(desiredZoom, 1.16) -- 148
	end -- 148
	self.zoom = self.zoom + (desiredZoom - self.zoom) * zk -- 150
	local lookAhead = p.player.facing * 48 -- 153
	if not p.childMode and p.aimX > 0 and w > 0 then -- 153
		local normMouse = (p.aimX / w - 0.5) * 2 -- 155
		lookAhead = lookAhead + normMouse * 36 -- 156
	end -- 156
	if p.room.key == "outside" and p.player.x < 520 then -- 156
		lookAhead = p.player.x < 280 and 96 or 18 -- 160
	end -- 160
	if p.room.key == "gate" and p.phase == "gate-hold" then -- 160
		lookAhead = 120 -- 163
	end -- 163
	if p.room.key == "prologue" and p.phase == "prologue-give" then -- 163
		lookAhead = (p.partner.x - p.player.x) * 0.5 -- 166
	end -- 166
	local tx = p.player.x + lookAhead -- 169
	local ty = self:targetCamY(p) -- 170
	local followK = math.min(1, dt * 6.5) -- 171
	self.x = self.x + (tx - self.x) * followK -- 172
	self.y = self.y + (ty - self.y) * math.min(1, dt * 5) -- 173
	local kickDecay = math.max(0, 1 - dt * 16.5) -- 176
	self.kickX = self.kickX * kickDecay -- 177
	self.kickY = self.kickY * kickDecay -- 178
	if math.abs(self.kickX) < 0.05 then -- 178
		self.kickX = 0 -- 179
	end -- 179
	if math.abs(self.kickY) < 0.05 then -- 179
		self.kickY = 0 -- 180
	end -- 180
	if self.shakeAmp > 0.08 then -- 180
		self.shakePhase = self.shakePhase + dt * 68 -- 183
		self.shakeX = math.sin(self.shakePhase * 1.3) * self.shakeAmp + self.kickX -- 184
		self.shakeY = math.cos(self.shakePhase * 1.7) * self.shakeAmp * 0.72 + self.kickY -- 185
		self.shakeAmp = self.shakeAmp * math.max(0, 1 - dt * 11.5) -- 186
	else -- 186
		self.shakeAmp = 0 -- 188
		self.shakeX = self.kickX -- 189
		self.shakeY = self.kickY -- 190
	end -- 190
	self:recomputeMetrics(p, w, h) -- 193
end -- 101
function CameraDirector.prototype.targetCamY(self, p) -- 196
	if p.room.key == "outside" and p.player.y >= 60 then -- 196
		return 102 -- 198
	end -- 198
	return 82 + math.max(0, p.player.y - 36) * 0.35 -- 200
end -- 196
function CameraDirector.prototype.recomputeMetrics(self, p, w, h) -- 203
	self.viewW = math.max(320, w) -- 204
	self.viewH = math.max(180, h) -- 205
	self.groundScreenY = self.viewH * GROUND_SCREEN_FRAC -- 206
	local aspect = self.viewW / math.max(1, self.viewH) -- 210
	local aspectComp = aspect < 16 / 9 and math.max( -- 211
		0.82, -- 212
		math.min(1, aspect / (16 / 9)) -- 212
	) or 1 -- 212
	local wideComp = aspect > 16 / 9 and math.min( -- 214
		1.16, -- 215
		math.sqrt(aspect / (16 / 9)) -- 215
	) or 1 -- 215
	self.aspectComp = aspectComp -- 217
	self.wideComp = wideComp -- 218
	local lock = self.anchorLock -- 220
	if lock ~= nil then -- 220
		local basePpu = self.viewH / BASE_VIEW_UNITS_H * aspectComp * wideComp -- 222
		local worldSpan = lock.thresholdWorldX - lock.footWorldX -- 223
		if lock.screenThresholdFracX ~= nil and math.abs(worldSpan) > 0.0001 then -- 223
			local effW = math.min(self.viewW, self.viewH * (16 / 9) * wideComp) -- 225
			local screenSpan = (lock.screenThresholdFracX - lock.screenFootFracX) * effW -- 226
			local solvedPpu = screenSpan / worldSpan -- 227
			if solvedPpu > 0.05 then -- 227
				self.ppu = solvedPpu -- 229
				self.zoom = solvedPpu / basePpu -- 230
			else -- 230
				if lock.zoomOverride ~= nil and lock.zoomOverride > 0.05 then -- 230
					self.zoom = lock.zoomOverride -- 233
				end -- 233
				self.ppu = basePpu * self.zoom -- 235
			end -- 235
		else -- 235
			if lock.zoomOverride ~= nil and lock.zoomOverride > 0.05 then -- 235
				self.zoom = lock.zoomOverride -- 239
			end -- 239
			self.ppu = basePpu * self.zoom -- 241
		end -- 241
		local footDepth = lock.footDepth or 0 -- 243
		self.x = lock.footWorldX - (lock.screenFootFracX - 0.5) * self.viewW / self.ppu -- 244
		local desiredYOffset = lock.footWorldY + footDepth * DEPTH_Y_SCALE - (lock.screenFootFracY * self.viewH - self.groundScreenY) / self.ppu -- 245
		self.y = 82 + desiredYOffset / 0.45 -- 246
		return -- 247
	end -- 247
	self.ppu = self.viewH / BASE_VIEW_UNITS_H * self.zoom * aspectComp * wideComp -- 250
	local halfWorldW = self.viewW * 0.5 / self.ppu -- 253
	local spanX = p.room.maxX - p.room.minX -- 254
	if spanX <= halfWorldW * 2 then -- 254
		self.x = (p.room.minX + p.room.maxX) * 0.5 -- 256
	else -- 256
		local minCam = p.room.minX + halfWorldW -- 258
		local maxCam = p.room.maxX - halfWorldW -- 259
		if self.x < minCam then -- 259
			self.x = minCam -- 261
		end -- 261
		if self.x > maxCam then -- 261
			self.x = maxCam -- 264
		end -- 264
	end -- 264
end -- 203
function CameraDirector.prototype.sx(self, wx) -- 270
	return self.viewW * 0.5 + (wx - self.x) * self.ppu + self.shakeX -- 271
end -- 270
function CameraDirector.prototype.sy(self, wy, depth) -- 275
	if depth == nil then -- 275
		depth = 0 -- 275
	end -- 275
	local yOffset = (self.y - 82) * 0.45 -- 276
	return self.groundScreenY + (wy + depth * DEPTH_Y_SCALE - yOffset) * self.ppu + self.shakeY -- 277
end -- 275
function CameraDirector.prototype.len(self, worldLen) -- 281
	return worldLen * self.ppu -- 282
end -- 281
function CameraDirector.prototype.depthScale(self, depth, enabled) -- 290
	if enabled == nil then -- 290
		enabled = true -- 290
	end -- 290
	if not enabled then -- 290
		return 1 -- 292
	end -- 292
	local s = 1 - depth / 44 * 0.08 -- 294
	return math.max( -- 295
		0.88, -- 295
		math.min(1.08, s) -- 295
	) -- 295
end -- 290
function CameraDirector.prototype.depthShade(self, depth, enabled) -- 302
	if enabled == nil then -- 302
		enabled = true -- 302
	end -- 302
	if not enabled then -- 302
		return 1 -- 304
	end -- 304
	local t = math.max( -- 306
		0, -- 306
		math.min(1, (depth + 44) / 88) -- 306
	) -- 306
	return 1 - t * 0.19 -- 307
end -- 302
function CameraDirector.prototype.perspectiveX(self, screenX, depth, enabled) -- 314
	if enabled == nil then -- 314
		enabled = true -- 314
	end -- 314
	if not enabled then -- 314
		return screenX -- 316
	end -- 316
	local cx = self.viewW * 0.5 -- 318
	local scale = self:depthScale(depth, true) -- 319
	return cx + (screenX - cx) * scale -- 320
end -- 314
function CameraDirector.prototype.worldToScreen(self, wx, wy, depth) -- 324
	if depth == nil then -- 324
		depth = 0 -- 324
	end -- 324
	if self.projection ~= nil then -- 324
		return self.projection:worldToScreen(wx, wy, depth) -- 326
	end -- 326
	return { -- 328
		x = self:sx(wx), -- 329
		y = self:sy(wy, depth) -- 330
	} -- 330
end -- 324
function CameraDirector.prototype.screenToWorld(self, screenX, screenY) -- 335
	if self.projection ~= nil then -- 335
		return self.projection:screenToWorld(screenX, screenY) -- 337
	end -- 337
	local yOffset = (self.y - 82) * 0.45 -- 339
	return {x = self.x + (screenX - self.shakeX - self.viewW * 0.5) / self.ppu, y = yOffset + (screenY - self.shakeY - self.groundScreenY) / self.ppu} -- 340
end -- 335
return ____exports -- 335