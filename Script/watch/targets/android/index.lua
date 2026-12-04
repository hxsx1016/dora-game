-- [ts]: index.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__New = ____lualib.__TS__New -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 11
local App = ____Dora.App -- 11
local ____tri_mode_driver = require("Script.watch.input.tri_mode_driver") -- 12
local TriModeInputDriver = ____tri_mode_driver.TriModeInputDriver -- 13
local TRI_MODE_SETTINGS_ROWS_ANDROID = ____tri_mode_driver.TRI_MODE_SETTINGS_ROWS_ANDROID -- 14
local triAdaptHintSentence = ____tri_mode_driver.triAdaptHintSentence -- 15
local triAdaptWorldKeyTag = ____tri_mode_driver.triAdaptWorldKeyTag -- 16
local triApplySettingsDelta = ____tri_mode_driver.triApplySettingsDelta -- 17
local triControlsGuideRows = ____tri_mode_driver.triControlsGuideRows -- 18
local triKeyTagFor = ____tri_mode_driver.triKeyTagFor -- 19
local triSettingsHeaderSummary = ____tri_mode_driver.triSettingsHeaderSummary -- 20
local triSettingsValueText = ____tri_mode_driver.triSettingsValueText -- 21
local ____platform_mobile = require("Script.watch.platform_mobile") -- 23
local computeAdaptiveViewport = ____platform_mobile.computeAdaptiveViewport -- 23
local triggerMobileHaptics = ____platform_mobile.triggerMobileHaptics -- 23
local ____controls_config = require("Script.watch.controls_config") -- 24
local ANDROID_MODE_PREF_ORDER = ____controls_config.ANDROID_MODE_PREF_ORDER -- 24
local modePauseBadgeOf = ____controls_config.modePauseBadgeOf -- 24
local ____target_types = require("Script.watch.target_types") -- 26
local getReleaseConfig = ____target_types.getReleaseConfig -- 38
local function isStandaloneApk() -- 41
	local cfg = getReleaseConfig() -- 42
	return cfg ~= nil and cfg.platform == "Android" -- 43
end -- 41
____exports.TARGET = { -- 46
	id = "android", -- 47
	supportsKbm = true, -- 48
	supportsTouch = true, -- 49
	supportsGamepad = true, -- 50
	supportsPortrait = true, -- 51
	defaultInputMode = "touch", -- 52
	supportedModes = {"touch", "kbm", "gamepad"}, -- 53
	modePrefOrder = ANDROID_MODE_PREF_ORDER, -- 54
	controlsGuideTabs = {{mode = "touch", label = "触屏"}, {mode = "kbm", label = "键鼠"}, {mode = "gamepad", label = "手柄"}}, -- 55
	getPlatformCaps = function(self) -- 61
		local standaloneApk = isStandaloneApk() -- 62
		local cfg = getReleaseConfig() -- 63
		return { -- 64
			kind = "android", -- 65
			target = "android", -- 66
			isDesktop = false, -- 67
			isMobile = true, -- 68
			isWeb = false, -- 69
			isStandaloneAndroidApk = standaloneApk, -- 70
			canToggleFullscreen = false, -- 71
			canQuit = standaloneApk, -- 72
			hasBackButton = true, -- 73
			supportsHaptics = type(App.vibrate) == "function", -- 74
			needsAudioUnlock = false, -- 75
			isRelease = cfg ~= nil and cfg.isRelease == true, -- 76
			defaultInputMode = "touch" -- 77
		} -- 77
	end, -- 61
	canToggleFullscreen = function(self) -- 81
		return false -- 82
	end, -- 81
	canQuitApp = function(self) -- 85
		return isStandaloneApk() -- 86
	end, -- 85
	isReleaseMode = function(self) -- 89
		local cfg = getReleaseConfig() -- 90
		return cfg ~= nil and cfg.isRelease == true -- 91
	end, -- 89
	computeStageViewport = function(self, fullW, fullH, aspectMode) -- 94
		return computeAdaptiveViewport(fullW, fullH, aspectMode) -- 95
	end, -- 94
	triggerHaptics = function(self, seconds, enabled) -- 98
		triggerMobileHaptics(seconds, enabled) -- 99
	end, -- 98
	keyTagFor = function(self, action, mode, layout) -- 102
		return triKeyTagFor(action, mode, layout) -- 103
	end, -- 102
	adaptWorldKeyTag = function(self, rawKeyTag, mode, _layout) -- 106
		return triAdaptWorldKeyTag(rawKeyTag, mode) -- 107
	end, -- 106
	adaptHintSentence = function(self, text, mode, layout) -- 110
		return triAdaptHintSentence(text, mode, layout) -- 111
	end, -- 110
	controlsGuideRows = function(self, tab) -- 114
		return triControlsGuideRows(tab) -- 115
	end, -- 114
	splashSkipHint = function(self, mode, layout) -- 118
		if mode == "gamepad" then -- 118
			return triKeyTagFor("confirm", "gamepad", layout) .. " / START  跳过" -- 120
		end -- 120
		if mode == "kbm" then -- 120
			return "点击 / ESC / SPACE  跳过" -- 123
		end -- 123
		return "轻触跳过" -- 125
	end, -- 118
	titleFooterHint = function(self, mode, layout) -- 128
		if mode == "gamepad" then -- 128
			return ("左摇杆 / 十字键择项   ·   " .. triKeyTagFor("confirm", "gamepad", layout)) .. " 或点选启程" -- 130
		end -- 130
		if mode == "kbm" then -- 130
			return "上下/滚轮择项   ·   回车或左键启程" -- 133
		end -- 133
		return isStandaloneApk() and "轻触择项启程   ·   双击返回键退出" or "轻触择项启程   ·   支持触屏、键鼠与手柄" -- 135
	end, -- 128
	chapterFooterHint = function(self, mode, confirmTag) -- 140
		if mode == "gamepad" then -- 140
			return ("摇杆/十字键选择   ·   " .. confirmTag) .. " 或点选进入" -- 142
		end -- 142
		if mode == "kbm" then -- 142
			return "方向键/滚轮选择   ·   回车或左键进入   ·   Esc/右键返回" -- 145
		end -- 145
		return "轻触驿站预览   ·   再点或轻触入此卷章" -- 147
	end, -- 140
	pauseFooterHint = function(self, mode, layout) -- 150
		if mode == "gamepad" then -- 150
			return ((triKeyTagFor("back", "gamepad", layout) .. " / START 续行   ·   ") .. triKeyTagFor("confirm", "gamepad", layout)) .. " 确认" -- 152
		end -- 152
		if mode == "kbm" then -- 152
			return "Esc 续行   ·   滚轮/上下择项   ·   Enter 或左键确认" -- 155
		end -- 155
		return "轻触确认   ·   点「继续游戏」续行" -- 157
	end, -- 150
	settingsFooterHint = function(self, mode, layout) -- 160
		if mode == "gamepad" then -- 160
			return ((("左右或 " .. triKeyTagFor("confirm", "gamepad", layout)) .. " 切换   ·   ") .. triKeyTagFor("back", "gamepad", layout)) .. " 返回暂停" -- 162
		end -- 162
		if mode == "kbm" then -- 162
			return "←/→ · 滚轮 · 点击 ‹/› 调节   ·   Esc / 右键返回   ·   自动保存" -- 165
		end -- 165
		return "轻触任意条目切换   ·   设置自动保存" -- 167
	end, -- 160
	controlsFooterRightHint = function(self, mode) -- 170
		if mode == "gamepad" then -- 170
			return "LB / RB 或左右切换键位图" -- 171
		end -- 171
		if mode == "kbm" then -- 171
			return "←/→ 切页   ·   外接键鼠实时热切 · 鼠标右键返回" -- 172
		end -- 172
		return "轻触右上页签切图 · 暂歇菜单可调操控设置" -- 173
	end, -- 170
	epilogueFooterHint = function(self, mode, layout) -- 176
		if mode == "gamepad" then -- 176
			return ((triKeyTagFor("confirm", "gamepad", layout) .. " 确认   ·   ") .. triKeyTagFor("back", "gamepad", layout)) .. " 返回标题" -- 178
		end -- 178
		if mode == "kbm" then -- 178
			return "↑/↓ 或滚轮选择   ·   Enter / 左键确认   ·   Esc / 右键返回标题" -- 181
		end -- 181
		return "轻触任一入口继续" -- 183
	end, -- 176
	settingsRows = function(self) -- 186
		return TRI_MODE_SETTINGS_ROWS_ANDROID -- 187
	end, -- 186
	settingsPauseLabel = function(self, settings) -- 190
		return "操控设置 · " .. modePauseBadgeOf(settings.modePref) -- 191
	end, -- 190
	settingsHeaderTitle = function(self) -- 194
		return "操控与声音" -- 195
	end, -- 194
	settingsHeaderSummary = function(self, activeMode, settings) -- 198
		return triSettingsHeaderSummary(activeMode, settings) -- 199
	end, -- 198
	settingsValueText = function(self, rowId, settings, activeMode) -- 202
		return triSettingsValueText(rowId, settings, activeMode, "开") -- 203
	end, -- 202
	applySettingsDelta = function(self, rowId, delta, settings, input) -- 206
		return triApplySettingsDelta( -- 212
			rowId, -- 212
			delta, -- 212
			settings, -- 212
			input, -- 212
			true -- 212
		) -- 212
	end, -- 206
	createDriver = function(self, settings) -- 215
		return __TS__New(TriModeInputDriver, settings, {defaultMode = "touch", showWebTopPills = false, canToggleFullscreen = false}) -- 216
	end -- 215
} -- 215
return ____exports -- 215