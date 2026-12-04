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
function ____exports.getReleaseConfig() -- 249
	local ____opt_0 = _G.package -- 249
	local reg = ____opt_0 and ____opt_0.loaded -- 250
	local ____temp_2 -- 251
	if reg ~= nil then -- 251
		____temp_2 = reg["watch.release"] -- 251
	else -- 251
		____temp_2 = nil -- 251
	end -- 251
	local cfg = ____temp_2 -- 251
	if cfg ~= nil and type(cfg) == "table" then -- 251
		return cfg -- 253
	end -- 253
	return nil -- 255
end -- 249
return ____exports -- 249
