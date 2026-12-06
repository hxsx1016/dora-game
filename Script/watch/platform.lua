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
--- 把竖屏舞台视口换算为「全屏菜单/暂停」UI 视口（舞台覆盖整个 View、deck 归零、指针按全屏画布换算）。
function ____exports.computeMenuViewport(vp) -- 86
	local scale = math.max(0.25, vp.uiFullScale) -- 87
	local safe = vp.safe -- 88
	return { -- 89
		fullW = vp.fullW, -- 90
		fullH = vp.fullH, -- 91
		stageX = 0, -- 92
		stageY = 0, -- 93
		stageW = vp.fullW, -- 94
		stageH = vp.fullH, -- 95
		deckH = 0, -- 96
		topBarH = 0, -- 97
		isPortrait = vp.isPortrait, -- 98
		portraitScale = vp.portraitScale, -- 99
		uiScale = scale, -- 100
		uiW = vp.uiFullW, -- 101
		uiH = vp.uiFullH, -- 102
		safe = safe, -- 103
		safeUi = { -- 104
			left = math.min( -- 105
				160, -- 105
				math.max(0, safe.left) / scale -- 105
			), -- 105
			right = math.min( -- 106
				160, -- 106
				math.max(0, safe.right) / scale -- 106
			), -- 106
			top = math.min( -- 107
				160, -- 107
				math.max(0, safe.top) / scale -- 107
			), -- 107
			bottom = math.min( -- 108
				160, -- 108
				math.max(0, safe.bottom) / scale -- 108
			) -- 108
		}, -- 108
		portraitUi = false, -- 110
		uiFullScale = scale, -- 111
		uiFullW = vp.uiFullW, -- 112
		uiFullH = vp.uiFullH, -- 113
		infoBandY0 = 0, -- 114
		infoBandY1 = 0, -- 115
		controlDeckTop = 0 -- 116
	} -- 116
end -- 86
function ____exports.viewToStage(viewX, viewY, vp) -- 120
	local x = viewX - vp.stageX -- 125
	local y = viewY - vp.stageY -- 126
	return {x = x, y = y, inside = x >= 0 and x <= vp.stageW and y >= 0 and y <= vp.stageH} -- 127
end -- 120
return ____exports -- 120