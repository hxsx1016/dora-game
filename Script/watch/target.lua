-- [ts]: target.ts
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 12
local App = ____Dora.App -- 12
local View = ____Dora.View -- 12
local ____target_types = require("Script.watch.target_types") -- 13
local getReleaseConfig = ____target_types.getReleaseConfig -- 13
local function isValidTargetId(v) -- 15
	return v == "windows" or v == "android" or v == "handheld" or v == "web" -- 16
end -- 15
function ____exports.resolveDefaultTargetForPlatform(plat, width, height) -- 19
	if plat == "Web" then -- 24
		return "web" -- 24
	end -- 24
	if plat == "Android" or plat == "iOS" then -- 25
		if height > width * 1.05 then -- 26
			return "android" -- 27
		end -- 26
		return "handheld" -- 29
	end -- 25
	return "windows" -- 31
end -- 19
function ____exports.resolveTargetId() -- 34
	local ____opt_0 = _G.package -- 35
	local reg = ____opt_0 and ____opt_0.loaded -- 35
	if reg ~= nil then -- 36
		local forced = reg["watch.target"] -- 37
		if isValidTargetId(forced) then -- 38
			return forced -- 39
		end -- 38
	end -- 36
	local cfg = getReleaseConfig() -- 42
	if cfg ~= nil and isValidTargetId(cfg.target) then -- 43
		return cfg.target -- 44
	end -- 43
	local size = View.size -- 46
	return ____exports.resolveDefaultTargetForPlatform(App.platform, size.width, size.height) -- 47
end -- 34
local cachedId -- 50
local cachedTarget -- 51
function ____exports.resetActiveTarget() -- 53
	cachedId = nil -- 54
	cachedTarget = nil -- 55
end -- 53
function ____exports.getActiveTarget() -- 58
	local id = ____exports.resolveTargetId() -- 59
	if cachedTarget ~= nil and cachedId == id then -- 60
		return cachedTarget -- 61
	end -- 60
	local luaRequire = _G.require -- 63
	local modName = ("Script.watch.targets." .. id) .. ".index" -- 64
	local mod = luaRequire(modName) -- 65
	cachedId = id -- 66
	cachedTarget = mod.TARGET -- 67
	return cachedTarget -- 68
end -- 58
return ____exports -- 58
