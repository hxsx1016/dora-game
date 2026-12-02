-- [ts]: target_types.ts
local ____exports = {} -- 1
____exports.ZERO_SAFE_INSETS = {left = 0, right = 0, top = 0, bottom = 0} -- 32
____exports.TOUCH_OPACITY_STEPS = {0.52, 0.78, 0.96} -- 34
____exports.TOUCH_SCALE_STEPS = {0.88, 1, 1.14} -- 35
____exports.VOLUME_STEPS = { -- 36
	0, -- 36
	0.1, -- 36
	0.2, -- 36
	0.3, -- 36
	0.4, -- 36
	0.5, -- 36
	0.6, -- 36
	0.7, -- 36
	0.8, -- 36
	0.9, -- 36
	1 -- 36
} -- 36
function ____exports.getReleaseConfig() -- 244
	local ____opt_0 = _G.package -- 244
	local reg = ____opt_0 and ____opt_0.loaded -- 245
	local ____temp_2 -- 246
	if reg ~= nil then -- 246
		____temp_2 = reg["watch.release"] -- 246
	else -- 246
		____temp_2 = nil -- 246
	end -- 246
	local cfg = ____temp_2 -- 246
	if cfg ~= nil and type(cfg) == "table" then -- 246
		return cfg -- 248
	end -- 248
	return nil -- 250
end -- 244
return ____exports -- 244