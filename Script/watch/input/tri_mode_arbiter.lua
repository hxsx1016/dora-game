-- [ts]: tri_mode_arbiter.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local ____exports = {} -- 1
local function isModeSupported(modes, mode) -- 35
	do -- 35
		local i = 0 -- 36
		while i < #modes do -- 36
			if modes[i + 1] == mode then -- 36
				return true -- 38
			end -- 38
			i = i + 1 -- 36
		end -- 36
	end -- 36
	return false -- 41
end -- 35
local function clampToSupported(modes, preferred, fallback) -- 44
	if isModeSupported(modes, preferred) then -- 44
		return preferred -- 46
	end -- 46
	if isModeSupported(modes, fallback) then -- 46
		return fallback -- 49
	end -- 49
	return modes[1] or fallback -- 51
end -- 44
--- 纯函数：基于三源单调事件序号执行单帧 Minecraft 基岩版式模式仲裁。
function ____exports.arbitrateInputMode(req) -- 55
	local prevMode = clampToSupported(req.supportedModes, req.currentMode, "kbm") -- 56
	if req.modePref ~= "auto" then -- 56
		local locked = clampToSupported(req.supportedModes, req.modePref, prevMode) -- 59
		return {nextMode = locked, switched = locked ~= prevMode, prevMode = prevMode, winningSource = locked ~= prevMode and locked or nil} -- 60
	end -- 60
	local bestActionSeq = 0 -- 69
	local bestActionMode -- 70
	if req.kbmActionSeq > bestActionSeq and isModeSupported(req.supportedModes, "kbm") then -- 70
		bestActionSeq = req.kbmActionSeq -- 73
		bestActionMode = "kbm" -- 74
	end -- 74
	if req.touchActionSeq > bestActionSeq and isModeSupported(req.supportedModes, "touch") then -- 74
		bestActionSeq = req.touchActionSeq -- 77
		bestActionMode = "touch" -- 78
	end -- 78
	if req.gamepadActionSeq > bestActionSeq and isModeSupported(req.supportedModes, "gamepad") then -- 78
		bestActionSeq = req.gamepadActionSeq -- 81
		bestActionMode = "gamepad" -- 82
	end -- 82
	if bestActionMode ~= nil then -- 82
		return {nextMode = bestActionMode, switched = bestActionMode ~= prevMode, prevMode = prevMode, winningSource = bestActionMode} -- 86
	end -- 86
	local bestMotionSeq = 0 -- 95
	local bestMotionMode -- 96
	if req.kbmMotionSeq > bestMotionSeq and isModeSupported(req.supportedModes, "kbm") then -- 96
		bestMotionSeq = req.kbmMotionSeq -- 99
		bestMotionMode = "kbm" -- 100
	end -- 100
	if req.gamepadMotionSeq > bestMotionSeq and isModeSupported(req.supportedModes, "gamepad") then -- 100
		bestMotionSeq = req.gamepadMotionSeq -- 103
		bestMotionMode = "gamepad" -- 104
	end -- 104
	if bestMotionMode ~= nil then -- 104
		return {nextMode = bestMotionMode, switched = bestMotionMode ~= prevMode, prevMode = prevMode, winningSource = bestMotionMode} -- 108
	end -- 108
	return {nextMode = prevMode, switched = false, prevMode = prevMode, winningSource = nil} -- 117
end -- 55
____exports.KBM_RETRY_HOLD_DEADZONE = 0.08 -- 125
____exports.KBM_RETRY_HOLD_DURATION = 0.65 -- 126
--- 跨端共享的键鼠辅助状态机：
-- - 长按 R（0.65s）防误触重试与进度条输出；
-- - 可选蹲伏切换模式（crouchToggle，跳跃自动起身）。
____exports.KbmAssistState = __TS__Class() -- 133
local KbmAssistState = ____exports.KbmAssistState -- 133
KbmAssistState.name = "KbmAssistState" -- 133
function KbmAssistState.prototype.____constructor(self) -- 133
	self.crouchLatched = false -- 134
	self.retryHoldSec = 0 -- 135
	self.retryFired = false -- 136
end -- 133
function KbmAssistState.prototype.reset(self, keepCrouchToggle) -- 138
	if keepCrouchToggle == nil then -- 138
		keepCrouchToggle = false -- 138
	end -- 138
	self.retryHoldSec = 0 -- 139
	self.retryFired = false -- 140
	if not keepCrouchToggle then -- 140
		self.crouchLatched = false -- 142
	end -- 142
end -- 138
function KbmAssistState.prototype.stepCrouch(self, rawCrouch, crouchPressed, jump, toggleEnabled) -- 146
	if not toggleEnabled then -- 146
		self.crouchLatched = false -- 148
		return rawCrouch -- 149
	end -- 149
	if crouchPressed then -- 149
		self.crouchLatched = not self.crouchLatched -- 152
	end -- 152
	if jump then -- 152
		self.crouchLatched = false -- 155
	end -- 155
	return self.crouchLatched -- 157
end -- 146
function KbmAssistState.prototype.stepRetryHold(self, retryHeld, dt) -- 160
	local safeDt = math.min( -- 161
		0.05, -- 161
		math.max(0.001, dt) -- 161
	) -- 161
	local triggered = false -- 162
	if retryHeld then -- 162
		self.retryHoldSec = self.retryHoldSec + safeDt -- 164
		if self.retryHoldSec >= ____exports.KBM_RETRY_HOLD_DURATION and not self.retryFired then -- 164
			self.retryFired = true -- 166
			triggered = true -- 167
		end -- 167
	else -- 167
		self.retryHoldSec = 0 -- 170
		self.retryFired = false -- 171
	end -- 171
	local progress = not self.retryFired and self.retryHoldSec > ____exports.KBM_RETRY_HOLD_DEADZONE and math.min(1, (self.retryHoldSec - ____exports.KBM_RETRY_HOLD_DEADZONE) / (____exports.KBM_RETRY_HOLD_DURATION - ____exports.KBM_RETRY_HOLD_DEADZONE)) or 0 -- 173
	return {triggered = triggered, progress = progress} -- 176
end -- 160
return ____exports -- 160
