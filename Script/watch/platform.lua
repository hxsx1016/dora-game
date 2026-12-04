-- [ts]: platform.ts
local ____exports = {} -- 1
local ____target = require("Script.watch.target") -- 5
local getActiveTarget = ____target.getActiveTarget -- 5
local ____target_types = require("Script.watch.target_types") -- 6
local ZERO_SAFE_INSETS = ____target_types.ZERO_SAFE_INSETS -- 15
local getReleaseConfig = ____target_types.getReleaseConfig -- 16
____exports.ZERO_SAFE_INSETS = ZERO_SAFE_INSETS -- 28
____exports.getReleaseConfig = getReleaseConfig -- 29
function ____exports.getTargetProfileId() -- 32
	return getActiveTarget().id -- 33
end -- 32
function ____exports.getPlatformCaps() -- 36
	return getActiveTarget():getPlatformCaps() -- 37
end -- 36
function ____exports.getPlatformKind() -- 40
	return getActiveTarget():getPlatformCaps().kind -- 41
end -- 40
function ____exports.isWebPlatform() -- 44
	return getActiveTarget():getPlatformCaps().isWeb -- 45
end -- 44
function ____exports.isMobilePlatform() -- 48
	return getActiveTarget():getPlatformCaps().isMobile -- 49
end -- 48
function ____exports.isDesktopNative() -- 52
	return getActiveTarget():getPlatformCaps().isDesktop -- 53
end -- 52
function ____exports.isStandaloneAndroidApk() -- 56
	return getActiveTarget():getPlatformCaps().isStandaloneAndroidApk -- 57
end -- 56
function ____exports.canToggleFullscreen() -- 60
	return getActiveTarget():canToggleFullscreen() -- 61
end -- 60
function ____exports.canQuitApp() -- 64
	return getActiveTarget():canQuitApp() -- 65
end -- 64
function ____exports.isReleaseMode() -- 68
	return getActiveTarget():isReleaseMode() -- 69
end -- 68
function ____exports.triggerHaptics(seconds, enabled) -- 72
	getActiveTarget():triggerHaptics(seconds, enabled) -- 73
end -- 72
function ____exports.isCompactAspect(stageW, stageH) -- 76
	if stageW <= 0 or stageH <= 0 then -- 76
		return false -- 77
	end -- 77
	return stageW / stageH < 1.62 -- 78
end -- 76
function ____exports.computeStageViewport(fullW, fullH, aspectMode) -- 81
	return getActiveTarget():computeStageViewport(fullW, fullH, aspectMode) -- 82
end -- 81
function ____exports.viewToStage(viewX, viewY, vp) -- 85
	local x = viewX - vp.stageX -- 90
	local y = viewY - vp.stageY -- 91
	return {x = x, y = y, inside = x >= 0 and x <= vp.stageW and y >= 0 and y <= vp.stageH} -- 92
end -- 85
return ____exports -- 85