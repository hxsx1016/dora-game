-- [ts]: cinematic_timings.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__ArraySome = ____lualib.__TS__ArraySome -- 1
local ____exports = {} -- 1
local ____play = require("Script.watch.play") -- 7
local GATE_COUNT_END = ____play.GATE_COUNT_END -- 7
local TOWER_CONFIRM_TICKS = ____play.TOWER_CONFIRM_TICKS -- 7
____exports.TOWER_ENDING_TIMINGS = { -- 27
	knock1Sec = 0, -- 28
	knock2Sec = 0.2, -- 29
	reply1Sec = 0.42, -- 30
	reply2Sec = 0.54, -- 31
	doorOpenSec = 0.6, -- 32
	indoorCutSec = 1.4, -- 33
	row1StartSec = 2.2, -- 34
	row1EndSec = 3.4, -- 35
	pivotStartSec = 3.4, -- 36
	pivotEndSec = 4.2, -- 37
	divergeEndSec = 6.8, -- 38
	holdReadySec = TOWER_CONFIRM_TICKS / 60 -- 39
} -- 39
function ____exports.createEmptyCamCue() -- 79
	return {tower = { -- 80
		active = false, -- 81
		seqElapsed = 0, -- 81
		doorOpenFrac = 0, -- 81
		knockFlash = 0, -- 81
		route = "child" -- 81
	}, gate = { -- 81
		active = false, -- 83
		morph = 0, -- 84
		effectiveMorph = 0, -- 85
		countTick = 0, -- 86
		reunionProgress = 0, -- 87
		behindGateImpulse = 0, -- 88
		behindGateSilent = false, -- 89
		listeningDoor = false -- 90
	}, outside = {clothMemoryT = 0, latchOpenT = 0}, museum = {active = false, lampTurnT = 0, returnT = 0}} -- 90
end -- 79
--- 门后断后 5 次战斗闷响触发点（按 1..20 计数值标定，复用真实战地/城门音效）
local BEHIND_GATE_IMPULSE_COUNTS = { -- 98
	{count = 2, amp = 0.55, sfx = "assets/audio/gate/gate_slam.ogg"}, -- 99
	{count = 5, amp = 0.72, sfx = "assets/audio/combat/shot.ogg"}, -- 100
	{count = 8, amp = 0.78, sfx = "assets/audio/combat/cover_block_wood.ogg"}, -- 101
	{count = 10, amp = 0.85, sfx = "assets/audio/combat/shot_enemy.ogg"}, -- 102
	{count = 12, amp = 1, sfx = "assets/audio/combat/prop_break.ogg"} -- 103
} -- 103
____exports.CinematicTimingController = __TS__Class() -- 106
local CinematicTimingController = ____exports.CinematicTimingController -- 106
CinematicTimingController.name = "CinematicTimingController" -- 106
function CinematicTimingController.prototype.____constructor(self) -- 106
	self.lastRoomKey = "" -- 107
	self.lastPhase = "" -- 108
	self.gateBehindImpulse = 0 -- 111
	self.gateFiredCounts = {} -- 112
	self.reunionHold = 0 -- 113
	self.outsideMemoryTimer = -1 -- 116
	self.outsideMemoryDone = false -- 117
	self.towerSeqElapsed = 0 -- 120
	self.towerKnockFlash = 0 -- 121
	self.towerActive = false -- 122
	self.museumLampT = 0 -- 125
	self.museumReturnT = 0 -- 126
end -- 106
function CinematicTimingController.prototype.reset(self, p) -- 128
	self.lastRoomKey = p ~= nil and p.room.key or "" -- 129
	self.lastPhase = p ~= nil and p.phase or "" -- 130
	self.gateBehindImpulse = 0 -- 131
	self.gateFiredCounts = {} -- 132
	self.reunionHold = 0 -- 133
	self.outsideMemoryTimer = -1 -- 134
	self.outsideMemoryDone = false -- 135
	self.towerSeqElapsed = 0 -- 136
	self.towerKnockFlash = 0 -- 137
	self.towerActive = false -- 138
	self.museumLampT = 0 -- 139
	self.museumReturnT = 0 -- 140
end -- 128
function CinematicTimingController.prototype.update(self, p, view, ev, worldDt, audio) -- 143
	if p.room.key ~= self.lastRoomKey then -- 143
		self:reset(p) -- 151
	end -- 151
	local safeDt = p.paused and 0 or math.max( -- 154
		0, -- 154
		math.min(0.05, worldDt) -- 154
	) -- 154
	local key = p.room.key -- 155
	local inGateSeq = key == "city_night" and (p.phase == "gate-count" or p.phase == "gate-wait" or p.phase == "gate-hand" or p.phase == "gate-walk") -- 158
	local gateMorph = 0 -- 164
	local behindSilent = false -- 165
	local countNum = view.countNumber -- 166
	if inGateSeq then -- 166
		local denom = math.max(1, GATE_COUNT_END) -- 168
		gateMorph = p.phase == "gate-count" and math.max( -- 169
			0, -- 169
			math.min(1, p.countTick / denom) -- 169
		) or 1 -- 169
		local isChildRoute = (view.storyRoute ~= "undecided" and view.storyRoute or p.storyRoute) ~= "soldier" -- 170
		if p.phase == "gate-count" and isChildRoute then -- 170
			behindSilent = countNum >= 13 -- 172
			for ____, beat in ipairs(BEHIND_GATE_IMPULSE_COUNTS) do -- 173
				if countNum >= beat.count and not self.gateFiredCounts[beat.count] then -- 173
					self.gateFiredCounts[beat.count] = true -- 175
					self.gateBehindImpulse = math.max(self.gateBehindImpulse, beat.amp) -- 176
					local listenBoost = p.listeningDoor and 1.25 or 0.9 -- 177
					audio:playFoley( -- 178
						"gate:behind_" .. tostring(beat.count), -- 178
						beat.sfx, -- 178
						0.72 * listenBoost, -- 178
						0, -- 178
						0.15 -- 178
					) -- 178
				end -- 178
			end -- 178
		else -- 178
			behindSilent = false -- 182
		end -- 182
		if p.phase == "gate-hand" or p.phase == "gate-walk" then -- 182
			if view.storyRoute == "soldier" then -- 182
				self.reunionHold = math.min(1, self.reunionHold + safeDt * 0.9) -- 186
			end -- 186
		else -- 186
			self.reunionHold = view.gateReunion.holdProgress -- 189
		end -- 189
	else -- 189
		self.gateFiredCounts = {} -- 192
		self.reunionHold = 0 -- 193
	end -- 193
	self.gateBehindImpulse = math.max(0, self.gateBehindImpulse - safeDt * 1.9) -- 195
	local clothMemT = 0 -- 198
	if key == "outside" then -- 198
		local beatTriggered = __TS__ArraySome( -- 200
			ev.storyBeats, -- 200
			function(____, b) return b.beat == "red_cart_memory" end -- 200
		) -- 200
		if not self.outsideMemoryDone and beatTriggered then -- 200
			self.outsideMemoryDone = true -- 202
			self.outsideMemoryTimer = 0 -- 203
		end -- 203
		if self.outsideMemoryTimer >= 0 then -- 203
			self.outsideMemoryTimer = self.outsideMemoryTimer + safeDt -- 206
			clothMemT = math.max( -- 207
				0, -- 207
				math.min(1, self.outsideMemoryTimer / 2.2) -- 207
			) -- 207
			if self.outsideMemoryTimer >= 2.2 then -- 207
				self.outsideMemoryTimer = -1 -- 209
				clothMemT = 0 -- 210
			end -- 210
		end -- 210
	end -- 210
	local towerRoute = (view.storyRoute == "soldier" or not p.childMode) and "soldier" or "child" -- 216
	if key == "tower" then -- 216
		if ev.knockPulse then -- 216
			self.towerKnockFlash = 1 -- 219
		end -- 219
		self.towerKnockFlash = math.max(0, self.towerKnockFlash - safeDt * 3.8) -- 221
		if p.phase == "tower-given" or p.phase == "tower-end" then -- 221
			if not self.towerActive then -- 221
				self.towerActive = true -- 224
				self.towerSeqElapsed = math.max(self.towerSeqElapsed, ____exports.TOWER_ENDING_TIMINGS.indoorCutSec) -- 225
			end -- 225
			self.towerSeqElapsed = self.towerSeqElapsed + safeDt -- 227
		elseif p.phase == "tower-knock" or p.phase == "tower-enter" or p.phase == "tower-desk" then -- 227
			self.towerActive = true -- 229
			if p.phase == "tower-knock" and self.lastPhase ~= "tower-knock" then -- 229
				self.towerSeqElapsed = 0 -- 231
			end -- 231
			self.towerSeqElapsed = math.min(____exports.TOWER_ENDING_TIMINGS.indoorCutSec, self.towerSeqElapsed + safeDt) -- 233
		else -- 233
			self.towerActive = false -- 235
			self.towerSeqElapsed = 0 -- 236
		end -- 236
	end -- 236
	local inMuseum = key == "museum" -- 241
	if inMuseum then -- 241
		if p.phase == "museum-lamp" or p.phase == "museum-return" or p.phase == "museum-done" then -- 241
			self.museumLampT = math.min(1, self.museumLampT + safeDt / 3.4) -- 244
		end -- 244
		if p.phase == "museum-return" or p.phase == "museum-done" then -- 244
			self.museumReturnT = math.min(1, self.museumReturnT + safeDt / 2.6) -- 247
		end -- 247
	end -- 247
	self.lastPhase = p.phase -- 251
	return {tower = { -- 252
		active = self.towerActive, -- 254
		seqElapsed = self.towerSeqElapsed, -- 255
		doorOpenFrac = 0, -- 256
		knockFlash = self.towerKnockFlash, -- 257
		route = towerRoute -- 258
	}, gate = { -- 258
		active = inGateSeq, -- 261
		morph = gateMorph, -- 262
		effectiveMorph = gateMorph, -- 263
		countTick = p.countTick, -- 264
		reunionProgress = self.reunionHold, -- 265
		behindGateImpulse = self.gateBehindImpulse, -- 266
		behindGateSilent = behindSilent, -- 267
		listeningDoor = p.listeningDoor == true -- 268
	}, outside = {clothMemoryT = clothMemT, latchOpenT = 0}, museum = {active = inMuseum, lampTurnT = self.museumLampT, returnT = self.museumReturnT}} -- 268
end -- 143
return ____exports -- 143