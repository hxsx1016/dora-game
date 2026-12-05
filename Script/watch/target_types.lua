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
function ____exports.getReleaseConfig() -- 257
	local ____opt_0 = _G.package -- 257
	local reg = ____opt_0 and ____opt_0.loaded -- 258
	local ____temp_2 -- 259
	if reg ~= nil then -- 259
		____temp_2 = reg["watch.release"] -- 259
	else -- 259
		____temp_2 = nil -- 259
	end -- 259
	local cfg = ____temp_2 -- 259
	if cfg ~= nil and type(cfg) == "table" then -- 259
		return cfg -- 261
	end -- 261
	return nil -- 263
end -- 257
return ____exports -- 257