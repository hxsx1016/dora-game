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
function ____exports.resolveDefaultTargetForPlatform(plat, _width, _height) -- 19
	if plat == "Web" then -- 19
		return "web" -- 24
	end -- 24
	if plat == "Android" or plat == "iOS" then -- 24
		return "android" -- 26
	end -- 26
	return "windows" -- 28
end -- 19
function ____exports.resolveTargetId() -- 31
	local ____opt_0 = _G.package -- 31
	local reg = ____opt_0 and ____opt_0.loaded -- 32
	if reg ~= nil then -- 32
		local forced = reg["watch.target"] -- 34
		if isValidTargetId(forced) then -- 34
			return forced -- 36
		end -- 36
	end -- 36
	local cfg = getReleaseConfig() -- 39
	if cfg ~= nil and isValidTargetId(cfg.target) then -- 39
		return cfg.target -- 41
	end -- 41
	local size = View.size -- 43
	return ____exports.resolveDefaultTargetForPlatform(App.platform, size.width, size.height) -- 44
end -- 31
local cachedId -- 47
local cachedTarget -- 48
function ____exports.resetActiveTarget() -- 50
	cachedId = nil -- 51
	cachedTarget = nil -- 52
end -- 50
function ____exports.getActiveTarget() -- 55
	local id = ____exports.resolveTargetId() -- 56
	if cachedTarget ~= nil and cachedId == id then -- 56
		return cachedTarget -- 58
	end -- 58
	local luaRequire = _G.require -- 60
	local modName = ("Script.watch.targets." .. id) .. ".index" -- 61
	local mod = luaRequire(modName) -- 62
	cachedId = id -- 63
	cachedTarget = mod.TARGET -- 64
	return cachedTarget -- 65
end -- 55
return ____exports -- 55
