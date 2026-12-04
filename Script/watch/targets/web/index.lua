-- [ts]: index.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__New = ____lualib.__TS__New -- 1
local ____exports = {} -- 1
local ____tri_mode_driver = require("Script.watch.input.tri_mode_driver") -- 8
local TriModeInputDriver = ____tri_mode_driver.TriModeInputDriver -- 9
local TRI_MODE_SETTINGS_ROWS_WEB = ____tri_mode_driver.TRI_MODE_SETTINGS_ROWS_WEB -- 10
local triAdaptHintSentence = ____tri_mode_driver.triAdaptHintSentence -- 11
local triAdaptWorldKeyTag = ____tri_mode_driver.triAdaptWorldKeyTag -- 12
local triApplySettingsDelta = ____tri_mode_driver.triApplySettingsDelta -- 13
local triControlsGuideRows = ____tri_mode_driver.triControlsGuideRows -- 14
local triKeyTagFor = ____tri_mode_driver.triKeyTagFor -- 15
local triSettingsHeaderSummary = ____tri_mode_driver.triSettingsHeaderSummary -- 16
local triSettingsValueText = ____tri_mode_driver.triSettingsValueText -- 17
local ____platform_mobile = require("Script.watch.platform_mobile") -- 19
local computeAdaptiveViewport = ____platform_mobile.computeAdaptiveViewport -- 19
local triggerMobileHaptics = ____platform_mobile.triggerMobileHaptics -- 19
local ____controls_config = require("Script.watch.controls_config") -- 20
local MODE_PREF_ORDER = ____controls_config.MODE_PREF_ORDER -- 20
local modePauseBadgeOf = ____controls_config.modePauseBadgeOf -- 20
local ____target_types = require("Script.watch.target_types") -- 22
local getReleaseConfig = ____target_types.getReleaseConfig -- 34
____exports.TARGET = { -- 37
	id = "web", -- 38
	supportsKbm = true, -- 39
	supportsTouch = true, -- 40
	supportsGamepad = true, -- 41
	supportsPortrait = true, -- 42
	defaultInputMode = "kbm", -- 43
	supportedModes = {"kbm", "touch", "gamepad"}, -- 44
	modePrefOrder = MODE_PREF_ORDER, -- 45
	controlsGuideTabs = {{mode = "kbm", label = "键鼠"}, {mode = "gamepad", label = "手柄"}, {mode = "touch", label = "触屏"}}, -- 46
	getPlatformCaps = function(self) -- 52
		local cfg = getReleaseConfig() -- 53
		return { -- 54
			kind = "web", -- 55
			target = "web", -- 56
			isDesktop = false, -- 57
			isMobile = false, -- 58
			isWeb = true, -- 59
			isStandaloneAndroidApk = false, -- 60
			canToggleFullscreen = true, -- 61
			canQuit = false, -- 62
			hasBackButton = false, -- 63
			supportsHaptics = false, -- 64
			needsAudioUnlock = true, -- 65
			isRelease = cfg ~= nil and cfg.isRelease == true, -- 66
			defaultInputMode = "kbm" -- 67
		} -- 67
	end, -- 52
	canToggleFullscreen = function(self) -- 71
		return true -- 72
	end, -- 71
	canQuitApp = function(self) -- 75
		return false -- 76
	end, -- 75
	isReleaseMode = function(self) -- 79
		local cfg = getReleaseConfig() -- 80
		return cfg ~= nil and cfg.isRelease == true -- 81
	end, -- 79
	computeStageViewport = function(self, fullW, fullH, aspectMode) -- 84
		return computeAdaptiveViewport(fullW, fullH, aspectMode) -- 85
	end, -- 84
	triggerHaptics = function(self, seconds, enabled) -- 88
		triggerMobileHaptics(seconds, enabled) -- 89
	end, -- 88
	keyTagFor = function(self, action, mode, layout) -- 92
		return triKeyTagFor(action, mode, layout) -- 93
	end, -- 92
	adaptWorldKeyTag = function(self, rawKeyTag, mode, _layout) -- 96
		return triAdaptWorldKeyTag(rawKeyTag, mode) -- 97
	end, -- 96
	adaptHintSentence = function(self, text, mode, layout) -- 100
		return triAdaptHintSentence(text, mode, layout) -- 101
	end, -- 100
	controlsGuideRows = function(self, tab) -- 104
		return triControlsGuideRows(tab) -- 105
	end, -- 104
	splashSkipHint = function(self, mode, layout) -- 108
		if mode == "touch" then -- 108
			return "轻触跳过" -- 109
		end -- 109
		if mode == "gamepad" then -- 109
			return triKeyTagFor("confirm", "gamepad", layout) .. " / START  跳过" -- 110
		end -- 110
		return "点击 / ESC / SPACE  跳过" -- 111
	end, -- 108
	titleFooterHint = function(self, mode, layout) -- 114
		if mode == "gamepad" then -- 114
			return ("左摇杆 / 十字键择项   ·   " .. triKeyTagFor("confirm", "gamepad", layout)) .. " 或点选启程" -- 116
		end -- 116
		if mode == "touch" then -- 116
			return "轻触择项启程   ·   支持键鼠与手柄" -- 118
		end -- 118
		return "上下/滚轮择项   ·   回车或左键启程" -- 119
	end, -- 114
	chapterFooterHint = function(self, mode, confirmTag) -- 122
		if mode == "gamepad" then -- 122
			return ("摇杆/十字键选择   ·   " .. confirmTag) .. " 或点选进入" -- 123
		end -- 123
		if mode == "touch" then -- 123
			return "轻触驿站预览   ·   再点或轻触入此卷章" -- 124
		end -- 124
		return "方向键/滚轮选择   ·   回车或左键进入   ·   Esc/右键返回" -- 125
	end, -- 122
	pauseFooterHint = function(self, mode, layout) -- 128
		if mode == "gamepad" then -- 128
			return ((triKeyTagFor("back", "gamepad", layout) .. " / START 续行   ·   ") .. triKeyTagFor("confirm", "gamepad", layout)) .. " 确认" -- 130
		end -- 130
		if mode == "touch" then -- 130
			return "轻触确认   ·   点「继续游戏」续行" -- 132
		end -- 132
		return "Esc 续行   ·   滚轮/上下择项   ·   Enter 或左键确认" -- 133
	end, -- 128
	settingsFooterHint = function(self, mode, layout) -- 136
		if mode == "gamepad" then -- 136
			return ((("左右或 " .. triKeyTagFor("confirm", "gamepad", layout)) .. " 切换   ·   ") .. triKeyTagFor("back", "gamepad", layout)) .. " 返回暂停" -- 138
		end -- 138
		if mode == "touch" then -- 138
			return "轻触任意条目切换   ·   设置自动保存" -- 140
		end -- 140
		return "←/→ · 滚轮 · 点击 ‹/› 调节   ·   Esc / 右键返回   ·   自动保存" -- 141
	end, -- 136
	controlsFooterRightHint = function(self, mode) -- 144
		if mode == "gamepad" then -- 144
			return "LB / RB 或左右切换键位图" -- 145
		end -- 145
		if mode == "touch" then -- 145
			return "轻触右上页签切图 · 暂歇菜单可调操控设置" -- 146
		end -- 146
		return "←/→ 切页   ·   F11 / Alt+Enter 全屏 · 鼠标右键返回" -- 147
	end, -- 144
	epilogueFooterHint = function(self, mode, layout) -- 150
		if mode == "gamepad" then -- 150
			return ((triKeyTagFor("confirm", "gamepad", layout) .. " 确认   ·   ") .. triKeyTagFor("back", "gamepad", layout)) .. " 返回标题" -- 152
		end -- 152
		if mode == "touch" then -- 152
			return "轻触任一入口继续" -- 154
		end -- 154
		return "↑/↓ 或滚轮选择   ·   Enter / 左键确认   ·   Esc / 右键返回标题" -- 155
	end, -- 150
	settingsRows = function(self) -- 158
		return TRI_MODE_SETTINGS_ROWS_WEB -- 159
	end, -- 158
	settingsPauseLabel = function(self, settings) -- 162
		return "操控设置 · " .. modePauseBadgeOf(settings.modePref) -- 163
	end, -- 162
	settingsHeaderTitle = function(self) -- 166
		return "操控与声音" -- 167
	end, -- 166
	settingsHeaderSummary = function(self, activeMode, settings) -- 170
		return triSettingsHeaderSummary(activeMode, settings) -- 171
	end, -- 170
	settingsValueText = function(self, rowId, settings, activeMode) -- 174
		return triSettingsValueText(rowId, settings, activeMode, "开（仅移动端生效）") -- 175
	end, -- 174
	applySettingsDelta = function(self, rowId, delta, settings, input) -- 178
		return triApplySettingsDelta( -- 184
			rowId, -- 184
			delta, -- 184
			settings, -- 184
			input, -- 184
			false -- 184
		) -- 184
	end, -- 178
	createDriver = function(self, settings) -- 187
		return __TS__New(TriModeInputDriver, settings, {defaultMode = "kbm", showWebTopPills = true, canToggleFullscreen = true}) -- 188
	end -- 187
} -- 187
return ____exports -- 187