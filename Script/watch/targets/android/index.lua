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
			defaultInputMode = "touch", -- 77
			defaultAspectMode = "fill" -- 79
		} -- 79
	end, -- 61
	canToggleFullscreen = function(self) -- 83
		return false -- 84
	end, -- 83
	canQuitApp = function(self) -- 87
		return isStandaloneApk() -- 88
	end, -- 87
	isReleaseMode = function(self) -- 91
		local cfg = getReleaseConfig() -- 92
		return cfg ~= nil and cfg.isRelease == true -- 93
	end, -- 91
	computeStageViewport = function(self, fullW, fullH, aspectMode) -- 96
		return computeAdaptiveViewport(fullW, fullH, aspectMode) -- 97
	end, -- 96
	triggerHaptics = function(self, seconds, enabled) -- 100
		triggerMobileHaptics(seconds, enabled) -- 101
	end, -- 100
	keyTagFor = function(self, action, mode, layout) -- 104
		return triKeyTagFor(action, mode, layout) -- 105
	end, -- 104
	adaptWorldKeyTag = function(self, rawKeyTag, mode, _layout) -- 108
		return triAdaptWorldKeyTag(rawKeyTag, mode) -- 109
	end, -- 108
	adaptHintSentence = function(self, text, mode, layout) -- 112
		return triAdaptHintSentence(text, mode, layout) -- 113
	end, -- 112
	controlsGuideRows = function(self, tab) -- 116
		return triControlsGuideRows(tab) -- 117
	end, -- 116
	splashSkipHint = function(self, mode, layout) -- 120
		if mode == "gamepad" then -- 120
			return triKeyTagFor("confirm", "gamepad", layout) .. " / START  跳过" -- 122
		end -- 122
		if mode == "kbm" then -- 122
			return "点击 / ESC / SPACE  跳过" -- 125
		end -- 125
		return "轻触跳过" -- 127
	end, -- 120
	titleFooterHint = function(self, mode, layout) -- 130
		if mode == "gamepad" then -- 130
			return ("左摇杆 / 十字键择项   ·   " .. triKeyTagFor("confirm", "gamepad", layout)) .. " 或点选启程" -- 132
		end -- 132
		if mode == "kbm" then -- 132
			return "上下/滚轮择项   ·   回车或左键启程" -- 135
		end -- 135
		return isStandaloneApk() and "轻触择项启程   ·   双击返回键退出" or "轻触择项启程   ·   支持触屏、键鼠与手柄" -- 137
	end, -- 130
	chapterFooterHint = function(self, mode, confirmTag) -- 142
		if mode == "gamepad" then -- 142
			return ("摇杆/十字键选择   ·   " .. confirmTag) .. " 或点选进入" -- 144
		end -- 144
		if mode == "kbm" then -- 144
			return "方向键/滚轮选择   ·   回车或左键进入   ·   Esc/右键返回" -- 147
		end -- 147
		return "轻触驿站预览   ·   再点或轻触入此卷章" -- 149
	end, -- 142
	pauseFooterHint = function(self, mode, layout) -- 152
		if mode == "gamepad" then -- 152
			return ((triKeyTagFor("back", "gamepad", layout) .. " / START 续行   ·   ") .. triKeyTagFor("confirm", "gamepad", layout)) .. " 确认" -- 154
		end -- 154
		if mode == "kbm" then -- 154
			return "Esc 续行   ·   滚轮/上下择项   ·   Enter 或左键确认" -- 157
		end -- 157
		return "轻触确认   ·   点「继续游戏」续行" -- 159
	end, -- 152
	settingsFooterHint = function(self, mode, layout) -- 162
		if mode == "gamepad" then -- 162
			return ((("左右或 " .. triKeyTagFor("confirm", "gamepad", layout)) .. " 切换   ·   ") .. triKeyTagFor("back", "gamepad", layout)) .. " 返回暂停" -- 164
		end -- 164
		if mode == "kbm" then -- 164
			return "←/→ · 滚轮 · 点击 ‹/› 调节   ·   Esc / 右键返回   ·   自动保存" -- 167
		end -- 167
		return "轻触任意条目切换   ·   设置自动保存" -- 169
	end, -- 162
	controlsFooterRightHint = function(self, mode) -- 172
		if mode == "gamepad" then -- 172
			return "LB / RB 或左右切换键位图" -- 173
		end -- 173
		if mode == "kbm" then -- 173
			return "←/→ 切页   ·   外接键鼠实时热切 · 鼠标右键返回" -- 174
		end -- 174
		return "轻触右上页签切图 · 暂歇菜单可调操控设置" -- 175
	end, -- 172
	epilogueFooterHint = function(self, mode, layout) -- 178
		if mode == "gamepad" then -- 178
			return ((triKeyTagFor("confirm", "gamepad", layout) .. " 确认   ·   ") .. triKeyTagFor("back", "gamepad", layout)) .. " 返回标题" -- 180
		end -- 180
		if mode == "kbm" then -- 180
			return "↑/↓ 或滚轮选择   ·   Enter / 左键确认   ·   Esc / 右键返回标题" -- 183
		end -- 183
		return "轻触任一入口继续" -- 185
	end, -- 178
	settingsRows = function(self) -- 188
		return TRI_MODE_SETTINGS_ROWS_ANDROID -- 189
	end, -- 188
	settingsPauseLabel = function(self, settings) -- 192
		return "操控设置 · " .. modePauseBadgeOf(settings.modePref) -- 193
	end, -- 192
	settingsHeaderTitle = function(self) -- 196
		return "操控与声音" -- 197
	end, -- 196
	settingsHeaderSummary = function(self, activeMode, settings) -- 200
		return triSettingsHeaderSummary(activeMode, settings) -- 201
	end, -- 200
	settingsValueText = function(self, rowId, settings, activeMode) -- 204
		return triSettingsValueText(rowId, settings, activeMode, "开") -- 205
	end, -- 204
	applySettingsDelta = function(self, rowId, delta, settings, input) -- 208
		return triApplySettingsDelta( -- 214
			rowId, -- 214
			delta, -- 214
			settings, -- 214
			input, -- 214
			true -- 214
		) -- 214
	end, -- 208
	createDriver = function(self, settings) -- 217
		return __TS__New(TriModeInputDriver, settings, {defaultMode = "touch", showWebTopPills = false, canToggleFullscreen = false}) -- 218
	end -- 217
} -- 217
return ____exports -- 217