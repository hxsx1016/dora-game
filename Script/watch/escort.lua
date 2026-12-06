-- [ts]: escort.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__SetDescriptor = ____lualib.__TS__SetDescriptor -- 1
local ____exports = {} -- 1
--- 恐惧满格。
____exports.FEAR_MAX = 3 -- 16
--- 安抚总拍数：第 12 拍第一声、第 36 拍第二声、第 60 拍恢复移动。
____exports.CALM_TICKS = 60 -- 18
--- 周戍离她多近才能开始安抚。
____exports.CALM_REACH = 64 -- 20
--- 躲进掩体后停留的拍数。
local COVER_TICKS = 90 -- 22
--- 跟随时落在周戍身后多少单位。
local FOLLOW_GAP = 30 -- 24
--- 到这个距离内就不再挪脚，避免左右抖。
local STOP_GAP = 6 -- 26
____exports.Escort = __TS__Class() -- 28
local Escort = ____exports.Escort -- 28
Escort.name = "Escort" -- 28
function Escort.prototype.____constructor(self, safeX, followGap, safeDepth) -- 49
	if followGap == nil then -- 49
		followGap = FOLLOW_GAP -- 49
	end -- 49
	if safeDepth == nil then -- 49
		safeDepth = 0 -- 49
	end -- 49
	self.state = "follow" -- 29
	self.fear = 0 -- 30
	self.calmTick = 0 -- 32
	self.knock1 = false -- 34
	self.knock2 = false -- 35
	self.targetX = 0 -- 37
	self.targetDepth = 0 -- 39
	self.note = "" -- 41
	self.coverTick = 0 -- 43
	self.dangerIds = {} -- 44
	self.safeX = safeX -- 50
	self.safeDepth = safeDepth -- 51
	self.followGap = followGap -- 52
	self.targetX = safeX -- 53
	self.targetDepth = safeDepth -- 54
end -- 49
function Escort.prototype.setSafeAnchor(self, x, depth) -- 58
	if depth == nil then -- 58
		depth = 0 -- 58
	end -- 58
	self.safeX = x -- 59
	self.safeDepth = depth -- 60
	if self.state == "seekCover" then -- 60
		self.targetX = x -- 62
		self.targetDepth = depth -- 63
	end -- 63
end -- 58
function Escort.prototype.hasDanger(self, id) -- 78
	local i = 0 -- 79
	do -- 79
		i = 0 -- 80
		while i < #self.dangerIds do -- 80
			if self.dangerIds[i + 1] == id then -- 80
				return true -- 82
			end -- 82
			i = i + 1 -- 80
		end -- 80
	end -- 80
	return false -- 85
end -- 78
function Escort.prototype.applyDanger(self, id, exposed, childX, childDepth, coverAnchor) -- 93
	if childDepth == nil then -- 93
		childDepth = 0 -- 97
	end -- 97
	if not exposed then -- 97
		return self.fear -- 101
	end -- 101
	if self:hasDanger(id) then -- 101
		return self.fear -- 104
	end -- 104
	local ____self_dangerIds_0 = self.dangerIds -- 104
	____self_dangerIds_0[#____self_dangerIds_0 + 1] = id -- 106
	if self.fear < ____exports.FEAR_MAX then -- 106
		self.fear = self.fear + 1 -- 108
	end -- 108
	if self.fear >= ____exports.FEAR_MAX then -- 108
		self.state = "frozen" -- 112
		self.targetX = childX -- 113
		self.targetDepth = childDepth -- 114
		self.note = "三格 · 蹲下捂耳" -- 115
	else -- 115
		self.state = "seekCover" -- 117
		if coverAnchor ~= nil then -- 117
			self.safeX = coverAnchor.x -- 119
			self.safeDepth = coverAnchor.depth -- 120
		end -- 120
		self.targetX = self.safeX -- 122
		self.targetDepth = self.safeDepth -- 123
		self.note = "跑向掩体躲避" -- 124
	end -- 124
	return self.fear -- 126
end -- 93
function Escort.prototype.update(self, input, playerX, playerFacing, childX, distance, playerDepth, childDepth) -- 133
	if playerDepth == nil then -- 133
		playerDepth = 0 -- 139
	end -- 139
	if childDepth == nil then -- 139
		childDepth = 0 -- 140
	end -- 140
	if self.state == "frozen" then -- 140
		if input.interact.pressed and distance <= ____exports.CALM_REACH then -- 140
			self.state = "calming" -- 144
			self.calmTick = 0 -- 145
			self.knock1 = false -- 146
			self.knock2 = false -- 147
			self.note = "周戍蹲下，抬起手" -- 148
			return true -- 149
		end -- 149
		return false -- 151
	end -- 151
	if self.state == "calming" then -- 151
		self.calmTick = self.calmTick + 1 -- 155
		if self.calmTick == 12 then -- 155
			self.knock1 = true -- 157
			self.note = "第一声" -- 158
		end -- 158
		if self.calmTick == 36 then -- 158
			self.knock2 = true -- 161
			self.fear = 1 -- 162
			self.note = "第二声 · 我听见了" -- 163
		end -- 163
		if self.calmTick >= ____exports.CALM_TICKS then -- 163
			self.state = "follow" -- 166
			self.note = "小满站起来，重新跟上" -- 167
		end -- 167
		return false -- 169
	end -- 169
	if self.state == "sheltered" then -- 169
		self.coverTick = self.coverTick - 1 -- 173
		if self.coverTick <= 0 then -- 173
			self.state = "follow" -- 175
			self.note = "危险过去，继续跟随" -- 176
		end -- 176
		return false -- 178
	end -- 178
	if self.state == "seekCover" then -- 178
		self.targetX = self.safeX -- 182
		self.targetDepth = self.safeDepth -- 183
		local dx = self.safeX - childX -- 184
		local dz = self.safeDepth - childDepth -- 185
		if math.sqrt(dx * dx + dz * dz) < STOP_GAP + 6 then -- 185
			self.state = "sheltered" -- 187
			self.coverTick = COVER_TICKS -- 188
			self.note = "缩在掩体后，捂住耳朵" -- 189
		end -- 189
		return false -- 191
	end -- 191
	self.targetX = playerX - playerFacing * self.followGap -- 194
	self.targetDepth = playerDepth -- 195
	return false -- 196
end -- 133
function Escort.prototype.moveDir(self, childX) -- 200
	if self.stopped then -- 200
		return 0 -- 202
	end -- 202
	local dx = self.targetX - childX -- 204
	if dx > STOP_GAP then -- 204
		return 1 -- 206
	end -- 206
	if dx < -STOP_GAP then -- 206
		return -1 -- 209
	end -- 209
	return 0 -- 211
end -- 200
function Escort.prototype.moveDepthDir(self, childDepth) -- 215
	if self.stopped then -- 215
		return 0 -- 217
	end -- 217
	local dz = self.targetDepth - childDepth -- 219
	if dz > STOP_GAP then -- 219
		return 1 -- 221
	end -- 221
	if dz < -STOP_GAP then -- 221
		return -1 -- 224
	end -- 224
	return 0 -- 226
end -- 215
__TS__SetDescriptor( -- 215
	Escort.prototype, -- 215
	"stopped", -- 215
	{get = function(self) -- 215
		return self.state == "frozen" or self.state == "calming" -- 69
	end}, -- 69
	true -- 69
) -- 69
__TS__SetDescriptor( -- 69
	Escort.prototype, -- 69
	"crouchPose", -- 69
	{get = function(self) -- 69
		return self.state == "frozen" or self.state == "calming" or self.state == "sheltered" -- 74
	end}, -- 74
	true -- 74
) -- 74
--- 从房间标记里找第一个安全锚（kind 1）的 x；没有就返回 -1。
function ____exports.safeAnchorX(marks) -- 231
	local i = 0 -- 232
	do -- 232
		i = 0 -- 233
		while i < #marks do -- 233
			if marks[i + 1].kind == 1 then -- 233
				return marks[i + 1].x -- 235
			end -- 235
			i = i + 1 -- 233
		end -- 233
	end -- 233
	return -1 -- 238
end -- 231
return ____exports -- 231