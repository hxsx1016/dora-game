-- [ts]: impact_state.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 9
local Color = ____Dora.Color -- 9
local Rect = ____Dora.Rect -- 9
local ____theme = require("Script.watch.fe.theme") -- 13
local PALETTE = ____theme.PALETTE -- 13
local fillHGradRect = ____theme.fillHGradRect -- 13
local fillVGradRect = ____theme.fillVGradRect -- 13
local toColor = ____theme.toColor -- 13
____exports.ImpactState = __TS__Class() -- 15
local ImpactState = ____exports.ImpactState -- 15
ImpactState.name = "ImpactState" -- 15
function ImpactState.prototype.____constructor(self) -- 15
	self.hitVignette = 0 -- 17
	self.deflectFlash = 0 -- 19
	self.deflectX = 0 -- 20
	self.deflectY = 0 -- 21
	self.deflectDepth = 0 -- 22
	self.grazeFlash = 0 -- 24
	self.kegFlash = 0 -- 26
	self.crosshairKick = 0 -- 28
	self.hitstopTimer = 0 -- 30
	self.muzzleFlashT = 0 -- 32
	self.muzzleX = 0 -- 33
	self.muzzleY = 0 -- 34
	self.muzzleDepth = 0 -- 35
	self.kegLightT = 0 -- 36
	self.kegLightX = 0 -- 37
	self.kegLightY = 0 -- 38
	self.kegLightDepth = 0 -- 39
end -- 15
function ImpactState.prototype.reset(self) -- 41
	self.hitVignette = 0 -- 42
	self.deflectFlash = 0 -- 43
	self.grazeFlash = 0 -- 44
	self.kegFlash = 0 -- 45
	self.crosshairKick = 0 -- 46
	self.hitstopTimer = 0 -- 47
	self.muzzleFlashT = 0 -- 48
	self.kegLightT = 0 -- 49
end -- 41
function ImpactState.prototype.isHitstopped(self) -- 52
	return self.hitstopTimer > 0 -- 53
end -- 52
function ImpactState.prototype.ingest(self, ev, p, cam) -- 56
	if ev.shotFired then -- 56
		self.crosshairKick = math.min(18, self.crosshairKick + 12.5) -- 58
		self.muzzleFlashT = 0.085 -- 59
		self.muzzleX = p.player.x + p.player.facing * 26 -- 60
		self.muzzleY = p.player.y + (p.player.crouch and 38 or 62) -- 61
		self.muzzleDepth = p.player.depth -- 62
		local kickDir = -p.player.facing -- 64
		if ev.shotTrace ~= nil then -- 64
			local dx = ev.shotTrace.x1 - ev.shotTrace.x0 -- 66
			if math.abs(dx) > 4 then -- 66
				kickDir = dx >= 0 and -1 or 1 -- 68
			end -- 68
		end -- 68
		if ev.shotHit then -- 68
			cam:addShake(6.2) -- 72
			cam:addKick(kickDir * 6, 1.8, 0.95) -- 73
			self.hitstopTimer = math.max(self.hitstopTimer, 0.042) -- 74
		else -- 74
			cam:addShake(3.2) -- 76
			cam:addKick(kickDir * 3.8, 1, 0.55) -- 77
		end -- 77
	end -- 77
	if ev.enemyKilledX > -9000 then -- 77
		cam:addShake(7) -- 82
		cam:addKick(-p.player.facing * 5.6, 2, 1.15) -- 83
		self.hitstopTimer = math.max(self.hitstopTimer, 0.055) -- 84
	end -- 84
	if ev.playerHit then -- 84
		self.hitVignette = 1 -- 88
		cam:addShake(9.8) -- 89
		cam:addKick(-p.player.facing * 7.8, -2.6, -1.2) -- 90
		self.hitstopTimer = math.max(self.hitstopTimer, 0.052) -- 91
	end -- 91
	if ev.coverDeflect then -- 91
		self.deflectFlash = 1 -- 95
		self.deflectX = p.player.x + p.player.facing * 22 -- 96
		self.deflectY = p.player.y + 44 -- 97
		self.deflectDepth = p.player.depth -- 98
		cam:addShake(3) -- 99
		cam:addKick(-p.player.facing * 2.4, 0.8, 0.3) -- 100
	end -- 100
	if ev.grazeDodge then -- 100
		self.grazeFlash = 1 -- 104
		cam:addShake(2.4) -- 105
		cam:addKick(p.player.facing * 2, 0, -0.65) -- 106
		self.hitstopTimer = math.max(self.hitstopTimer, 0.03) -- 107
	end -- 107
	if ev.kegExploded then -- 107
		self.kegFlash = 1 -- 111
		self.kegLightT = 0.24 -- 112
		self.kegLightX = ev.kegExplodeX -- 113
		self.kegLightY = ev.kegExplodeY + 26 -- 114
		self.kegLightDepth = ev.kegExplodeDepth -- 115
		cam:addShake(14) -- 116
		cam:addKick(0, -4.5, -1.8) -- 117
		self.hitstopTimer = math.max(self.hitstopTimer, 0.065) -- 118
	end -- 118
end -- 56
function ImpactState.prototype.update(self, dt) -- 122
	local safeDt = math.max( -- 123
		0, -- 123
		math.min(0.05, dt) -- 123
	) -- 123
	if self.hitstopTimer > 0 then -- 123
		self.hitstopTimer = math.max(0, self.hitstopTimer - safeDt) -- 125
	end -- 125
	self.hitVignette = math.max(0, self.hitVignette - safeDt * 2.4) -- 127
	self.deflectFlash = math.max(0, self.deflectFlash - safeDt * 4.2) -- 128
	self.grazeFlash = math.max(0, self.grazeFlash - safeDt * 4.8) -- 129
	self.kegFlash = math.max(0, self.kegFlash - safeDt * 4) -- 130
	self.muzzleFlashT = math.max(0, self.muzzleFlashT - safeDt) -- 131
	self.kegLightT = math.max(0, self.kegLightT - safeDt) -- 132
	self.crosshairKick = self.crosshairKick * math.exp(-15 * safeDt) -- 133
	if self.crosshairKick < 0.05 then -- 133
		self.crosshairKick = 0 -- 135
	end -- 135
end -- 122
function ImpactState.prototype.drawScreenFeedback(self, overlay, glow, w, h) -- 140
	if self.hitVignette > 0.01 then -- 140
		local a = math.floor(135 * self.hitVignette + 0.5) -- 142
		local band = math.floor(math.min(w, h) * 0.16 + 0.5) -- 143
		fillVGradRect( -- 144
			overlay, -- 144
			0, -- 144
			h - band, -- 144
			w, -- 144
			band, -- 144
			Color(148, 28, 26, 0), -- 144
			Color(148, 28, 26, a) -- 144
		) -- 144
		fillVGradRect( -- 145
			overlay, -- 145
			0, -- 145
			0, -- 145
			w, -- 145
			band, -- 145
			Color(148, 28, 26, a), -- 145
			Color(148, 28, 26, 0) -- 145
		) -- 145
		fillHGradRect( -- 146
			overlay, -- 146
			0, -- 146
			0, -- 146
			band, -- 146
			h, -- 146
			Color(148, 28, 26, a), -- 146
			Color(148, 28, 26, 0) -- 146
		) -- 146
		fillHGradRect( -- 147
			overlay, -- 147
			w - band, -- 147
			0, -- 147
			band, -- 147
			h, -- 147
			Color(148, 28, 26, 0), -- 147
			Color(148, 28, 26, a) -- 147
		) -- 147
	end -- 147
	if self.grazeFlash > 0.01 then -- 147
		local a = math.floor(68 * self.grazeFlash + 0.5) -- 151
		local band = math.floor(math.min(w, h) * 0.09 + 0.5) -- 152
		fillHGradRect( -- 153
			glow, -- 153
			0, -- 153
			0, -- 153
			band, -- 153
			h, -- 153
			toColor(PALETTE.cyanCore, a), -- 153
			Color(120, 210, 224, 0) -- 153
		) -- 153
		fillHGradRect( -- 154
			glow, -- 154
			w - band, -- 154
			0, -- 154
			band, -- 154
			h, -- 154
			Color(120, 210, 224, 0), -- 154
			toColor(PALETTE.cyanCore, a) -- 154
		) -- 154
	end -- 154
	if self.kegFlash > 0.01 then -- 154
		local a = math.floor(72 * self.kegFlash * self.kegFlash + 0.5) -- 158
		glow:drawRect( -- 159
			Rect(0, 0, w, h), -- 159
			Color(255, 178, 92, a) -- 159
		) -- 159
	end -- 159
end -- 140
return ____exports -- 140