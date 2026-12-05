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
	if amount > self.shakeAmp then -- 97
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
	if self.anchorLock ~= nil then -- 112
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
	if p.room.key == "prologue" and p.phase == "prologue-give" then -- 123
		desiredZoom = 1.24 -- 127
	elseif not p.childMode and p.escort.state == "calming" then -- 127
		desiredZoom = 1.2 -- 129
	elseif p.room.key == "gate" then -- 129
		if p.phase == "gate-hold" then -- 129
			desiredZoom = 0.88 -- 132
		elseif p.phase == "gate-count" then -- 132
			desiredZoom = 1.15 -- 134
		elseif p.phase == "gate-wait" then -- 134
			desiredZoom = 1.12 -- 137
		elseif p.phase == "gate-hand" then -- 137
			desiredZoom = 1.22 -- 139
		elseif p.phase == "gate-send" or p.phase == "gate-farewell" then -- 139
			desiredZoom = 1.06 -- 141
		end -- 141
	elseif p.room.key == "museum" then -- 141
		desiredZoom = p.phase == "museum-cabinet" and 1.14 or 1.06 -- 145
	elseif p.room.key == "outside" then -- 145
		desiredZoom = p.player.x < 560 and 0.94 or 1.02 -- 148
	elseif p.room.key == "forest" and p.player.x >= p.ox + 1160 and p.player.x <= p.ox + 1350 then -- 148
		desiredZoom = p.player.x < p.ox + 1280 and 1.12 or 0.98 -- 151
	elseif p.room.key == "tower" and p.phase ~= "tower-wait" then -- 151
		desiredZoom = 1.22 -- 153
	end -- 153
	local zk = math.min(1, dt * 3.8) -- 156
	if p.reloadOpen then -- 156
		desiredZoom = math.max(desiredZoom, 1.16) -- 159
	end -- 159
	self.zoom = self.zoom + (desiredZoom - self.zoom) * zk -- 161
	local lookAhead = p.player.facing * 48 -- 164
	if not p.childMode and p.aimX > 0 and w > 0 then -- 164
		local normMouse = (p.aimX / w - 0.5) * 2 -- 166
		lookAhead = lookAhead + normMouse * 36 -- 167
	end -- 167
	if p.room.key == "outside" and p.player.x < 520 then -- 167
		lookAhead = p.player.x < 280 and 96 or 18 -- 171
	end -- 171
	if p.room.key == "gate" and p.phase == "gate-hold" then -- 171
		lookAhead = 120 -- 174
	end -- 174
	if p.room.key == "prologue" and p.phase == "prologue-give" then -- 174
		lookAhead = (p.partner.x - p.player.x) * 0.5 -- 177
	end -- 177
	local tx = p.player.x + lookAhead -- 180
	local ty = self:targetCamY(p) -- 181
	local followK = math.min(1, dt * 6.5) -- 182
	self.x = self.x + (tx - self.x) * followK -- 183
	self.y = self.y + (ty - self.y) * math.min(1, dt * 5) -- 184
	local kickDecay = math.max(0, 1 - dt * 16.5) -- 187
	self.kickX = self.kickX * kickDecay -- 188
	self.kickY = self.kickY * kickDecay -- 189
	if math.abs(self.kickX) < 0.05 then -- 189
		self.kickX = 0 -- 190
	end -- 190
	if math.abs(self.kickY) < 0.05 then -- 190
		self.kickY = 0 -- 191
	end -- 191
	if self.shakeAmp > 0.08 then -- 191
		self.shakePhase = self.shakePhase + dt * 68 -- 194
		self.shakeX = math.sin(self.shakePhase * 1.3) * self.shakeAmp + self.kickX -- 195
		self.shakeY = math.cos(self.shakePhase * 1.7) * self.shakeAmp * 0.72 + self.kickY -- 196
		self.shakeAmp = self.shakeAmp * math.max(0, 1 - dt * 11.5) -- 197
	else -- 197
		self.shakeAmp = 0 -- 199
		self.shakeX = self.kickX -- 200
		self.shakeY = self.kickY -- 201
	end -- 201
	self:recomputeMetrics(p, w, h) -- 204
end -- 112
function CameraDirector.prototype.targetCamY(self, p) -- 207
	if p.room.key == "outside" and p.player.y >= 60 then -- 207
		return 102 -- 209
	end -- 209
	return 82 + math.max(0, p.player.y - 36) * 0.35 -- 211
end -- 207
function CameraDirector.prototype.recomputeMetrics(self, p, w, h) -- 214
	self.viewW = math.max(320, w) -- 215
	self.viewH = math.max(180, h) -- 216
	self.groundScreenY = self.viewH * GROUND_SCREEN_FRAC -- 217
	local aspect = self.viewW / math.max(1, self.viewH) -- 221
	local aspectComp = aspect < 16 / 9 and math.max( -- 222
		0.82, -- 223
		math.min(1, aspect / (16 / 9)) -- 223
	) or 1 -- 223
	local wideComp = aspect > 16 / 9 and math.min( -- 225
		1.16, -- 226
		math.sqrt(aspect / (16 / 9)) -- 226
	) or 1 -- 226
	self.aspectComp = aspectComp -- 228
	self.wideComp = wideComp -- 229
	local lock = self.anchorLock -- 231
	if lock ~= nil then -- 231
		local basePpu = self.viewH / BASE_VIEW_UNITS_H * aspectComp * wideComp -- 233
		local worldSpan = lock.thresholdWorldX - lock.footWorldX -- 234
		if lock.screenThresholdFracX ~= nil and math.abs(worldSpan) > 0.0001 then -- 234
			local effW = math.min(self.viewW, self.viewH * (16 / 9) * wideComp) -- 236
			local screenSpan = (lock.screenThresholdFracX - lock.screenFootFracX) * effW -- 237
			local solvedPpu = screenSpan / worldSpan -- 238
			if solvedPpu > 0.05 then -- 238
				self.ppu = solvedPpu -- 240
				self.zoom = solvedPpu / basePpu -- 241
			else -- 241
				if lock.zoomOverride ~= nil and lock.zoomOverride > 0.05 then -- 241
					self.zoom = lock.zoomOverride -- 244
				end -- 244
				self.ppu = basePpu * self.zoom -- 246
			end -- 246
		else -- 246
			if lock.zoomOverride ~= nil and lock.zoomOverride > 0.05 then -- 246
				self.zoom = lock.zoomOverride -- 250
			end -- 250
			self.ppu = basePpu * self.zoom -- 252
		end -- 252
		local footDepth = lock.footDepth or 0 -- 254
		self.x = lock.footWorldX - (lock.screenFootFracX - 0.5) * self.viewW / self.ppu -- 255
		local desiredYOffset = lock.footWorldY + footDepth * DEPTH_Y_SCALE - (lock.screenFootFracY * self.viewH - self.groundScreenY) / self.ppu -- 256
		self.y = 82 + desiredYOffset / 0.45 -- 257
		return -- 258
	end -- 258
	self.ppu = self.viewH / BASE_VIEW_UNITS_H * self.zoom * aspectComp * wideComp -- 261
	local halfWorldW = self.viewW * 0.5 / self.ppu -- 264
	local spanX = p.room.maxX - p.room.minX -- 265
	if spanX <= halfWorldW * 2 then -- 265
		self.x = (p.room.minX + p.room.maxX) * 0.5 -- 267
	else -- 267
		local minCam = p.room.minX + halfWorldW -- 269
		local maxCam = p.room.maxX - halfWorldW -- 270
		if self.x < minCam then -- 270
			self.x = minCam -- 272
		end -- 272
		if self.x > maxCam then -- 272
			self.x = maxCam -- 275
		end -- 275
	end -- 275
end -- 214
function CameraDirector.prototype.sx(self, wx) -- 281
	return self.viewW * 0.5 + (wx - self.x) * self.ppu + self.shakeX -- 282
end -- 281
function CameraDirector.prototype.sy(self, wy, depth) -- 286
	if depth == nil then -- 286
		depth = 0 -- 286
	end -- 286
	local yOffset = (self.y - 82) * 0.45 -- 287
	return self.groundScreenY + (wy + depth * DEPTH_Y_SCALE - yOffset) * self.ppu + self.shakeY -- 288
end -- 286
function CameraDirector.prototype.len(self, worldLen) -- 292
	return worldLen * self.ppu -- 293
end -- 292
function CameraDirector.prototype.depthScale(self, depth, enabled) -- 301
	if enabled == nil then -- 301
		enabled = true -- 301
	end -- 301
	if not enabled then -- 301
		return 1 -- 303
	end -- 303
	local s = 1 - depth / 44 * 0.08 -- 305
	return math.max( -- 306
		0.88, -- 306
		math.min(1.08, s) -- 306
	) -- 306
end -- 301
function CameraDirector.prototype.depthShade(self, depth, enabled) -- 313
	if enabled == nil then -- 313
		enabled = true -- 313
	end -- 313
	if not enabled then -- 313
		return 1 -- 315
	end -- 315
	local t = math.max( -- 317
		0, -- 317
		math.min(1, (depth + 44) / 88) -- 317
	) -- 317
	return 1 - t * 0.19 -- 318
end -- 313
function CameraDirector.prototype.perspectiveX(self, screenX, depth, enabled) -- 325
	if enabled == nil then -- 325
		enabled = true -- 325
	end -- 325
	if not enabled then -- 325
		return screenX -- 327
	end -- 327
	local cx = self.viewW * 0.5 -- 329
	local scale = self:depthScale(depth, true) -- 330
	return cx + (screenX - cx) * scale -- 331
end -- 325
function CameraDirector.prototype.worldToScreen(self, wx, wy, depth) -- 335
	if depth == nil then -- 335
		depth = 0 -- 335
	end -- 335
	if self.projection ~= nil then -- 335
		return self.projection:worldToScreen(wx, wy, depth) -- 337
	end -- 337
	return { -- 339
		x = self:sx(wx), -- 340
		y = self:sy(wy, depth) -- 341
	} -- 341
end -- 335
function CameraDirector.prototype.worldToScreenEx(self, wx, wy, depth) -- 346
	if depth == nil then -- 346
		depth = 0 -- 346
	end -- 346
	if self.projection ~= nil and self.projection.worldToScreenEx ~= nil then -- 346
		return self.projection:worldToScreenEx(wx, wy, depth) -- 348
	end -- 348
	local pt = self:worldToScreen(wx, wy, depth) -- 350
	return { -- 351
		x = pt.x, -- 352
		y = pt.y, -- 353
		inFront = true, -- 354
		dirX = pt.x - self.viewW * 0.5, -- 355
		dirY = pt.y - self.viewH * 0.5 -- 356
	} -- 356
end -- 346
function CameraDirector.prototype.screenToWorld(self, screenX, screenY) -- 361
	if self.projection ~= nil then -- 361
		return self.projection:screenToWorld(screenX, screenY) -- 363
	end -- 363
	local yOffset = (self.y - 82) * 0.45 -- 365
	return {x = self.x + (screenX - self.shakeX - self.viewW * 0.5) / self.ppu, y = yOffset + (screenY - self.shakeY - self.groundScreenY) / self.ppu} -- 366
end -- 361
return ____exports -- 361