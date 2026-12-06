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
	if (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-give" then -- 123
		desiredZoom = 1.24 -- 127
	elseif not p.childMode and p.escort.state == "calming" then -- 127
		desiredZoom = 1.2 -- 129
	elseif p.room.key == "city_night" then -- 129
		if p.phase == "gate-hold" then -- 129
			desiredZoom = 0.88 -- 132
		elseif p.phase == "gate-count" then -- 132
			desiredZoom = 1.15 -- 134
		elseif p.phase == "gate-wait" then -- 134
			desiredZoom = 1.12 -- 136
		elseif p.phase == "gate-hand" then -- 136
			desiredZoom = 1.22 -- 138
		elseif p.phase == "gate-send" or p.phase == "gate-farewell" then -- 138
			desiredZoom = 1.06 -- 140
		elseif p.player.x < 650 then -- 140
			desiredZoom = 1.12 -- 142
		elseif p.player.x < 2740 then -- 142
			desiredZoom = 0.96 -- 144
		elseif p.player.x < 3880 then -- 144
			desiredZoom = 0.94 -- 146
		elseif p.player.x < 5340 then -- 146
			desiredZoom = 1.02 -- 148
		else -- 148
			desiredZoom = 0.88 -- 150
		end -- 150
	elseif p.room.key == "north_road" then -- 150
		if p.player.x >= 2420 and p.player.x <= 3080 then -- 150
			desiredZoom = 1.08 -- 154
		elseif p.player.x >= 3600 then -- 154
			desiredZoom = 0.9 -- 156
		else -- 156
			desiredZoom = 0.94 -- 158
		end -- 158
	elseif p.room.key == "gate" then -- 158
		if p.phase == "gate-hold" then -- 158
			desiredZoom = 0.88 -- 162
		elseif p.phase == "gate-count" then -- 162
			desiredZoom = 1.15 -- 164
		elseif p.phase == "gate-wait" then -- 164
			desiredZoom = 1.12 -- 167
		elseif p.phase == "gate-hand" then -- 167
			desiredZoom = 1.22 -- 169
		elseif p.phase == "gate-send" or p.phase == "gate-farewell" then -- 169
			desiredZoom = 1.06 -- 171
		end -- 171
	elseif p.room.key == "museum" then -- 171
		desiredZoom = p.phase == "museum-cabinet" and 1.14 or 1.06 -- 175
	elseif p.room.key == "xiaoman_journey" then -- 175
		local px = p.player.x -- 177
		if (string.find(p.phase, "tower-", nil, true) or 0) - 1 == 0 and p.phase ~= "tower-wait" then -- 177
			desiredZoom = 1.22 -- 179
		elseif px < 980 then -- 179
			desiredZoom = 0.94 -- 181
		elseif px < 1850 then -- 181
			desiredZoom = 1.02 -- 183
		elseif px >= 4240 and px <= 4430 then -- 183
			desiredZoom = px < 4360 and 1.12 or 0.98 -- 185
		else -- 185
			desiredZoom = 1 -- 187
		end -- 187
	elseif p.room.key == "outside" then -- 187
		desiredZoom = p.player.x < 560 and 0.94 or 1.02 -- 191
	elseif p.room.key == "forest" and p.player.x >= p.ox + 1160 and p.player.x <= p.ox + 1350 then -- 191
		desiredZoom = p.player.x < p.ox + 1280 and 1.12 or 0.98 -- 194
	elseif p.room.key == "tower" and p.phase ~= "tower-wait" then -- 194
		desiredZoom = 1.22 -- 196
	end -- 196
	local zk = math.min(1, dt * 3.8) -- 199
	if p.reloadOpen then -- 199
		desiredZoom = math.max(desiredZoom, 1.16) -- 202
	end -- 202
	self.zoom = self.zoom + (desiredZoom - self.zoom) * zk -- 204
	local lookAhead = p.player.facing * 48 -- 207
	if not p.childMode and p.aimX > 0 and w > 0 then -- 207
		local normMouse = (p.aimX / w - 0.5) * 2 -- 209
		lookAhead = lookAhead + normMouse * 36 -- 210
	end -- 210
	if p.room.key == "outside" and p.player.x < 520 then -- 210
		lookAhead = p.player.x < 280 and 96 or 18 -- 214
	elseif p.room.key == "xiaoman_journey" and p.player.x >= 420 and p.player.x < 940 then -- 214
		lookAhead = p.player.x < 700 and 72 or 18 -- 216
	end -- 216
	if (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-hold" then -- 216
		lookAhead = 120 -- 219
	end -- 219
	if (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-give" then -- 219
		lookAhead = (p.partner.x - p.player.x) * 0.5 -- 222
	end -- 222
	local tx = p.player.x + lookAhead -- 225
	local ty = self:targetCamY(p) -- 226
	local followK = math.min(1, dt * 6.5) -- 227
	self.x = self.x + (tx - self.x) * followK -- 228
	self.y = self.y + (ty - self.y) * math.min(1, dt * 5) -- 229
	local kickDecay = math.max(0, 1 - dt * 16.5) -- 232
	self.kickX = self.kickX * kickDecay -- 233
	self.kickY = self.kickY * kickDecay -- 234
	if math.abs(self.kickX) < 0.05 then -- 234
		self.kickX = 0 -- 235
	end -- 235
	if math.abs(self.kickY) < 0.05 then -- 235
		self.kickY = 0 -- 236
	end -- 236
	if self.shakeAmp > 0.08 then -- 236
		self.shakePhase = self.shakePhase + dt * 68 -- 239
		self.shakeX = math.sin(self.shakePhase * 1.3) * self.shakeAmp + self.kickX -- 240
		self.shakeY = math.cos(self.shakePhase * 1.7) * self.shakeAmp * 0.72 + self.kickY -- 241
		self.shakeAmp = self.shakeAmp * math.max(0, 1 - dt * 11.5) -- 242
	else -- 242
		self.shakeAmp = 0 -- 244
		self.shakeX = self.kickX -- 245
		self.shakeY = self.kickY -- 246
	end -- 246
	self:recomputeMetrics(p, w, h) -- 249
end -- 112
function CameraDirector.prototype.targetCamY(self, p) -- 252
	if (p.room.key == "outside" or p.room.key == "xiaoman_journey") and p.player.y >= 60 then -- 252
		return 102 -- 254
	end -- 254
	return 82 + math.max(0, p.player.y - 36) * 0.35 -- 256
end -- 252
function CameraDirector.prototype.recomputeMetrics(self, p, w, h) -- 259
	self.viewW = math.max(320, w) -- 260
	self.viewH = math.max(180, h) -- 261
	self.groundScreenY = self.viewH * GROUND_SCREEN_FRAC -- 262
	local aspect = self.viewW / math.max(1, self.viewH) -- 266
	local aspectComp = aspect < 16 / 9 and math.max( -- 267
		0.82, -- 268
		math.min(1, aspect / (16 / 9)) -- 268
	) or 1 -- 268
	local wideComp = aspect > 16 / 9 and math.min( -- 270
		1.16, -- 271
		math.sqrt(aspect / (16 / 9)) -- 271
	) or 1 -- 271
	self.aspectComp = aspectComp -- 273
	self.wideComp = wideComp -- 274
	local lock = self.anchorLock -- 276
	if lock ~= nil then -- 276
		local basePpu = self.viewH / BASE_VIEW_UNITS_H * aspectComp * wideComp -- 278
		local worldSpan = lock.thresholdWorldX - lock.footWorldX -- 279
		if lock.screenThresholdFracX ~= nil and math.abs(worldSpan) > 0.0001 then -- 279
			local effW = math.min(self.viewW, self.viewH * (16 / 9) * wideComp) -- 281
			local screenSpan = (lock.screenThresholdFracX - lock.screenFootFracX) * effW -- 282
			local solvedPpu = screenSpan / worldSpan -- 283
			if solvedPpu > 0.05 then -- 283
				self.ppu = solvedPpu -- 285
				self.zoom = solvedPpu / basePpu -- 286
			else -- 286
				if lock.zoomOverride ~= nil and lock.zoomOverride > 0.05 then -- 286
					self.zoom = lock.zoomOverride -- 289
				end -- 289
				self.ppu = basePpu * self.zoom -- 291
			end -- 291
		else -- 291
			if lock.zoomOverride ~= nil and lock.zoomOverride > 0.05 then -- 291
				self.zoom = lock.zoomOverride -- 295
			end -- 295
			self.ppu = basePpu * self.zoom -- 297
		end -- 297
		local footDepth = lock.footDepth or 0 -- 299
		self.x = lock.footWorldX - (lock.screenFootFracX - 0.5) * self.viewW / self.ppu -- 300
		local desiredYOffset = lock.footWorldY + footDepth * DEPTH_Y_SCALE - (lock.screenFootFracY * self.viewH - self.groundScreenY) / self.ppu -- 301
		self.y = 82 + desiredYOffset / 0.45 -- 302
		return -- 303
	end -- 303
	self.ppu = self.viewH / BASE_VIEW_UNITS_H * self.zoom * aspectComp * wideComp -- 306
	local halfWorldW = self.viewW * 0.5 / self.ppu -- 309
	local spanX = p.room.maxX - p.room.minX -- 310
	if spanX <= halfWorldW * 2 then -- 310
		self.x = (p.room.minX + p.room.maxX) * 0.5 -- 312
	else -- 312
		local minCam = p.room.minX + halfWorldW -- 314
		local maxCam = p.room.maxX - halfWorldW -- 315
		if self.x < minCam then -- 315
			self.x = minCam -- 317
		end -- 317
		if self.x > maxCam then -- 317
			self.x = maxCam -- 320
		end -- 320
	end -- 320
end -- 259
function CameraDirector.prototype.sx(self, wx) -- 326
	return self.viewW * 0.5 + (wx - self.x) * self.ppu + self.shakeX -- 327
end -- 326
function CameraDirector.prototype.sy(self, wy, depth) -- 331
	if depth == nil then -- 331
		depth = 0 -- 331
	end -- 331
	local yOffset = (self.y - 82) * 0.45 -- 332
	return self.groundScreenY + (wy + depth * DEPTH_Y_SCALE - yOffset) * self.ppu + self.shakeY -- 333
end -- 331
function CameraDirector.prototype.len(self, worldLen) -- 337
	return worldLen * self.ppu -- 338
end -- 337
function CameraDirector.prototype.depthScale(self, depth, enabled) -- 346
	if enabled == nil then -- 346
		enabled = true -- 346
	end -- 346
	if not enabled then -- 346
		return 1 -- 348
	end -- 348
	local s = 1 - depth / 44 * 0.08 -- 350
	return math.max( -- 351
		0.88, -- 351
		math.min(1.08, s) -- 351
	) -- 351
end -- 346
function CameraDirector.prototype.depthShade(self, depth, enabled) -- 358
	if enabled == nil then -- 358
		enabled = true -- 358
	end -- 358
	if not enabled then -- 358
		return 1 -- 360
	end -- 360
	local t = math.max( -- 362
		0, -- 362
		math.min(1, (depth + 44) / 88) -- 362
	) -- 362
	return 1 - t * 0.19 -- 363
end -- 358
function CameraDirector.prototype.perspectiveX(self, screenX, depth, enabled) -- 370
	if enabled == nil then -- 370
		enabled = true -- 370
	end -- 370
	if not enabled then -- 370
		return screenX -- 372
	end -- 372
	local cx = self.viewW * 0.5 -- 374
	local scale = self:depthScale(depth, true) -- 375
	return cx + (screenX - cx) * scale -- 376
end -- 370
function CameraDirector.prototype.worldToScreen(self, wx, wy, depth) -- 380
	if depth == nil then -- 380
		depth = 0 -- 380
	end -- 380
	if self.projection ~= nil then -- 380
		return self.projection:worldToScreen(wx, wy, depth) -- 382
	end -- 382
	return { -- 384
		x = self:sx(wx), -- 385
		y = self:sy(wy, depth) -- 386
	} -- 386
end -- 380
function CameraDirector.prototype.worldToScreenEx(self, wx, wy, depth) -- 391
	if depth == nil then -- 391
		depth = 0 -- 391
	end -- 391
	if self.projection ~= nil and self.projection.worldToScreenEx ~= nil then -- 391
		return self.projection:worldToScreenEx(wx, wy, depth) -- 393
	end -- 393
	local pt = self:worldToScreen(wx, wy, depth) -- 395
	return { -- 396
		x = pt.x, -- 397
		y = pt.y, -- 398
		inFront = true, -- 399
		dirX = pt.x - self.viewW * 0.5, -- 400
		dirY = pt.y - self.viewH * 0.5 -- 401
	} -- 401
end -- 391
function CameraDirector.prototype.screenToWorld(self, screenX, screenY) -- 406
	if self.projection ~= nil then -- 406
		return self.projection:screenToWorld(screenX, screenY) -- 408
	end -- 408
	local yOffset = (self.y - 82) * 0.45 -- 410
	return {x = self.x + (screenX - self.shakeX - self.viewW * 0.5) / self.ppu, y = yOffset + (screenY - self.shakeY - self.groundScreenY) / self.ppu} -- 411
end -- 406
return ____exports -- 406