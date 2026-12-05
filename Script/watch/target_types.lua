-- [ts]: target_types.ts
local ____exports = {}
____exports.ZERO_SAFE_INSETS = {left = 0, right = 0, top = 0, bottom = 0}
____exports.TOUCH_OPACITY_STEPS = {0.52, 0.78, 0.96}
____exports.TOUCH_SCALE_STEPS = {0.88, 1, 1.14}
____exports.VOLUME_STEPS = {
	0,
	0.1,
	0.2,
	0.3,
	0.4,
	0.5,
	0.6,
	0.7,
	0.8,
	0.9,
	1
}
function ____exports.getReleaseConfig()
	local ____opt_0 = _G.package
	local reg = ____opt_0 and ____opt_0.loaded
	local ____temp_2
	if reg ~= nil then
		____temp_2 = reg["watch.release"]
	else
		____temp_2 = nil
	end
	local cfg = ____temp_2
	if cfg ~= nil and type(cfg) == "table" then
		return cfg
	end
	return nil
end
return ____exports
