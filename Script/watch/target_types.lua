-- [ts]: target_types.ts
local ____exports = {} -- 1
____exports.ZERO_SAFE_INSETS = {left = 0, right = 0, top = 0, bottom = 0} -- 33
____exports.TOUCH_OPACITY_STEPS = {0.52, 0.78, 0.96} -- 35
____exports.TOUCH_SCALE_STEPS = {0.88, 1, 1.14} -- 36
____exports.VOLUME_STEPS = { -- 37
	0, -- 37
	0.1, -- 37
	0.2, -- 37
	0.3, -- 37
	0.4, -- 37
	0.5, -- 37
	0.6, -- 37
	0.7, -- 37
	0.8, -- 37
	0.9, -- 37
	1 -- 37
} -- 37
function ____exports.getReleaseConfig() -- 266
	local ____opt_0 = _G.package -- 266
	local reg = ____opt_0 and ____opt_0.loaded -- 267
	local ____temp_2 -- 268
	if reg ~= nil then -- 268
		____temp_2 = reg["watch.release"] -- 268
	else -- 268
		____temp_2 = nil -- 268
	end -- 268
	local cfg = ____temp_2 -- 268
	if cfg ~= nil and type(cfg) == "table" then -- 268
		return cfg -- 270
	end -- 270
	return nil -- 272
end -- 266
return ____exports -- 266