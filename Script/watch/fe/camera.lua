-- [ts]: camera.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local ____exports = {} -- 1
local ____theme = require("Script.watch.fe.theme") -- 8
local themeOf = ____theme.themeOf -- 8
local BASE_VIEW_UNITS_H = 304 -- 10
local GROUND_SCREEN_FRAC = 0.225 -- 11
____exports.CameraDirector = __TS__Class() -- 37
local CameraDirector = ____exports.CameraDirector -- 37
CameraDirector.name = "CameraDirector" -- 37
function CameraDirector.prototype.____constructor(self) -- 37
	self.x = 0 -- 39
	self.y = 85 -- 40
	self.zoom = 1 -- 41
	self.shakeAmp = 0 -- 43
	self.shakeX = 0 -- 44
	self.shakeY = 0 -- 45
	self.shakePhase = 0 -- 46
	self.kickX = 0 -- 47
	self.kickY = 0 -- 48
	self.fovKick = 0 -- 50
	self.viewW = 1280 -- 52
	self.viewH = 720 -- 53
	self.ppu = 2.37 -- 54
	self.aspectComp = 1 -- 55
	self.wideComp = 1 -- 56
	self.groundScreenY = 162 -- 57
end -- 37
function CameraDirector.prototype.snap(self, p, w, h) -- 59
	local theme = themeOf(p.room.key) -- 60
	self.zoom = theme.defaultZoom -- 61
	self.shakeAmp = 0 -- 62
	self.shakeX = 0 -- 63
	self.shakeY = 0 -- 64
	self.kickX = 0 -- 65
	self.kickY = 0 -- 66
	self.fovKick = 0 -- 67
	self.x = p.player.x + p.player.facing * 42 -- 68
	self.y = self:targetCamY(p) -- 69
	self:recomputeMetrics(p, w, h) -- 70
end -- 59
function CameraDirector.prototype.addShake(self, amount) -- 73
	if amount > self.shakeAmp then -- 73
		self.shakeAmp = math.min(20, amount) -- 75
	else -- 75
		self.shakeAmp = math.min(20, self.shakeAmp + amount * 0.45) -- 77
	end -- 77
end -- 73
function CameraDirector.prototype.addKick(self, dx, dy, fovDelta) -- 81
	if fovDelta == nil then -- 81
		fovDelta = 0 -- 81
	end -- 81
	self.kickX = math.max( -- 82
		-16, -- 82
		math.min(16, self.kickX + dx) -- 82
	) -- 82
	self.kickY = math.max( -- 83
		-12, -- 83
		math.min(12, self.kickY + dy) -- 83
	) -- 83
	if fovDelta ~= 0 then -- 83
		self.fovKick = math.max( -- 85
			-3.5, -- 85
			math.min(3.5, self.fovKick + fovDelta) -- 85
		) -- 85
	end -- 85
end -- 81
function CameraDirector.prototype.getKick(self) -- 89
	return {x = self.kickX, y = self.kickY, fov = self.fovKick} -- 90
end -- 89
function CameraDirector.prototype.update(self, dt, p, w, h) -- 93
	local theme = themeOf(p.room.key) -- 94
	local desiredZoom = theme.defaultZoom -- 95
	if p.room.key == "city_night" and p.phase == "prologue-give" then -- 95
		desiredZoom = 1.24 -- 98
	elseif not p.childMode and p.escort.state == "calming" then -- 98
		desiredZoom = 1.18 -- 100
	elseif p.room.key == "city_night" then -- 100
		if p.phase == "gate-hold" then -- 100
			desiredZoom = 0.88 -- 103
		elseif p.phase == "gate-count" then -- 103
			desiredZoom = 1.16 -- 105
		elseif p.phase == "gate-wait" then -- 105
			desiredZoom = 1.12 -- 107
		elseif p.phase == "gate-hand" then -- 107
			desiredZoom = 1.24 -- 109
		elseif p.phase == "gate-send" or p.phase == "gate-farewell" then -- 109
			desiredZoom = 1.06 -- 111
		elseif p.player.x < p.ox + 660 then -- 111
			desiredZoom = 1.08 -- 113
		elseif p.player.x >= p.ox + 3860 and p.player.x <= p.ox + 5340 then -- 113
			desiredZoom = 1.04 -- 115
		end -- 115
	elseif p.room.key == "north_road" then -- 115
		if p.player.x >= p.ox + 2420 and p.player.x <= p.ox + 3120 then -- 115
			desiredZoom = 1.12 -- 119
		elseif p.player.x >= p.ox + 4900 then -- 119
			desiredZoom = 0.94 -- 121
		end -- 121
	elseif p.room.key == "village" and p.player.crouch and p.player.x > p.ox + 280 and p.player.x < p.ox + 440 then -- 121
		desiredZoom = 1.14 -- 124
	elseif p.room.key == "tower" and (p.phase == "tower-desk" or p.phase == "tower-given" or p.phase == "tower-end") then -- 124
		desiredZoom = 1.14 -- 126
	elseif p.room.key == "museum" then -- 126
		desiredZoom = 1.04 -- 128
	elseif p.reloadOpen then -- 128
		desiredZoom = desiredZoom * 1.07 -- 130
	elseif p.hasBottle and p.aimHold > 0 then -- 130
		desiredZoom = desiredZoom * 0.94 -- 132
	end -- 132
	local safeDt = math.min( -- 135
		0.05, -- 135
		math.max(0, dt) -- 135
	) -- 135
	local zoomLerp = 1 - math.exp(-4.5 * safeDt) -- 136
	self.zoom = self.zoom + (desiredZoom - self.zoom) * zoomLerp -- 137
	local lead = p.player.facing * (p.childMode and 38 or 66) -- 139
	if p.hasBottle and p.aimHold > 0 then -- 139
		lead = p.player.facing * 92 -- 141
	else -- 141
		local ____temp_2 = p.phase == "gate-hold" -- 142
		if ____temp_2 then -- 142
			local ____opt_0 = p.room.story -- 142
			____temp_2 = (____opt_0 and ____opt_0.gate) ~= nil -- 142
		end -- 142
		if ____temp_2 then -- 142
			local gateCenter = p.room.story.gate.winchX + 360 -- 143
			lead = (gateCenter - p.player.x) * 0.42 -- 144
		end -- 144
	end -- 144
	local targetX = p.player.x + lead -- 147
	local targetY = self:targetCamY(p) -- 148
	local posLerp = 1 - math.exp(-6.2 * safeDt) -- 149
	self.x = self.x + (targetX - self.x) * posLerp -- 150
	self.y = self.y + (targetY - self.y) * posLerp -- 151
	if self.shakeAmp > 0.05 then -- 151
		self.shakePhase = self.shakePhase + safeDt * 46 -- 154
		self.shakeX = math.sin(self.shakePhase * 1.31) * self.shakeAmp -- 155
		self.shakeY = math.cos(self.shakePhase * 1.73) * self.shakeAmp * 0.72 -- 156
		self.shakeAmp = self.shakeAmp * math.exp(-12.5 * safeDt) -- 157
	else -- 157
		self.shakeAmp = 0 -- 159
		self.shakeX = 0 -- 160
		self.shakeY = 0 -- 161
	end -- 161
	local kickDecay = math.exp(-22 * safeDt) -- 164
	self.kickX = self.kickX * kickDecay -- 165
	self.kickY = self.kickY * kickDecay -- 166
	self.fovKick = self.fovKick * math.exp(-16 * safeDt) -- 167
	if math.abs(self.kickX) < 0.05 then -- 167
		self.kickX = 0 -- 168
	end -- 168
	if math.abs(self.kickY) < 0.05 then -- 168
		self.kickY = 0 -- 169
	end -- 169
	if math.abs(self.fovKick) < 0.01 then -- 169
		self.fovKick = 0 -- 170
	end -- 170
	self:recomputeMetrics(p, w, h) -- 172
end -- 93
function CameraDirector.prototype.targetCamY(self, p) -- 175
	local base = p.room.key == "outside" and math.max(84, p.player.y + 52) or 86 -- 176
	return base + math.max(0, p.player.y - 30) * 0.42 -- 177
end -- 175
function CameraDirector.prototype.recomputeMetrics(self, p, w, h) -- 180
	self.viewW = math.max(1, w) -- 181
	self.viewH = math.max(1, h) -- 182
	local aspect = self.viewW / self.viewH -- 183
	self.aspectComp = aspect < 16 / 9 and math.max(0.72, aspect / (16 / 9)) or 1 -- 184
	self.wideComp = aspect > 16 / 9 and math.min(1.18, aspect / (16 / 9)) or 1 -- 185
	self.ppu = self.viewH / BASE_VIEW_UNITS_H * self.zoom * self.aspectComp -- 186
	self.groundScreenY = self.viewH * GROUND_SCREEN_FRAC -- 187
	local halfWUnits = self.viewW * 0.5 / math.max(0.25, self.ppu) -- 189
	local minSpan = p.room.minX + halfWUnits -- 190
	local maxSpan = p.room.maxX - halfWUnits -- 191
	if minSpan >= maxSpan then -- 191
		self.x = (p.room.minX + p.room.maxX) * 0.5 -- 193
	else -- 193
		if self.x < minSpan then -- 193
			self.x = minSpan -- 195
		end -- 195
		if self.x > maxSpan then -- 195
			self.x = maxSpan -- 196
		end -- 196
	end -- 196
end -- 180
function CameraDirector.prototype.sx(self, worldX, depth) -- 200
	if depth == nil then -- 200
		depth = 0 -- 200
	end -- 200
	return self:worldToScreen(worldX, 0, depth).x -- 201
end -- 200
function CameraDirector.prototype.sy(self, worldY, depth) -- 204
	if depth == nil then -- 204
		depth = 0 -- 204
	end -- 204
	return self:worldToScreen(self.x, worldY, depth).y -- 205
end -- 204
function CameraDirector.prototype.len(self, worldLen) -- 208
	return worldLen * self.ppu -- 209
end -- 208
function CameraDirector.prototype.worldToScreen(self, x, y, depth) -- 212
	if depth == nil then -- 212
		depth = 0 -- 212
	end -- 212
	if self.projection ~= nil then -- 212
		return self.projection:worldToScreen(x, y, depth) -- 214
	end -- 214
	return {x = self.viewW * 0.5 + (x - self.x) * self.ppu + self.shakeX + self.kickX, y = self.groundScreenY + y * self.ppu + self.shakeY + self.kickY} -- 216
end -- 212
function CameraDirector.prototype.worldToScreenEx(self, x, y, depth) -- 222
	if depth == nil then -- 222
		depth = 0 -- 222
	end -- 222
	if self.projection ~= nil and self.projection.worldToScreenEx ~= nil then -- 222
		return self.projection:worldToScreenEx(x, y, depth) -- 224
	end -- 224
	local pt = self:worldToScreen(x, y, depth) -- 226
	return { -- 227
		x = pt.x, -- 228
		y = pt.y, -- 229
		inFront = true, -- 230
		dirX = pt.x - self.viewW * 0.5, -- 231
		dirY = pt.y - self.viewH * 0.5 -- 232
	} -- 232
end -- 222
function CameraDirector.prototype.screenToWorld(self, sx, sy, depth) -- 236
	if depth == nil then -- 236
		depth = 0 -- 236
	end -- 236
	if self.projection ~= nil then -- 236
		return self.projection:screenToWorld(sx, sy, depth) -- 238
	end -- 238
	return { -- 240
		x = self.x + (sx - self.viewW * 0.5 - self.shakeX - self.kickX) / math.max(0.25, self.ppu), -- 241
		y = (sy - self.groundScreenY - self.shakeY - self.kickY) / math.max(0.25, self.ppu) -- 242
	} -- 242
end -- 236
function CameraDirector.prototype.screenRay3D(self, sx, sy) -- 246
	if self.projection ~= nil and self.projection.screenRay3D ~= nil then -- 246
		return self.projection:screenRay3D(sx, sy) -- 248
	end -- 248
	return nil -- 250
end -- 246
function CameraDirector.prototype.visibleWorldWidth(self) -- 254
	return self.viewW / math.max(0.25, self.ppu) -- 255
end -- 254
return ____exports -- 254