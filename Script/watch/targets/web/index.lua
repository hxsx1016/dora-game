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
			defaultInputMode = "kbm", -- 67
			defaultAspectMode = "standard16x9" -- 68
		} -- 68
	end, -- 52
	canToggleFullscreen = function(self) -- 72
		return true -- 73
	end, -- 72
	canQuitApp = function(self) -- 76
		return false -- 77
	end, -- 76
	isReleaseMode = function(self) -- 80
		local cfg = getReleaseConfig() -- 81
		return cfg ~= nil and cfg.isRelease == true -- 82
	end, -- 80
	computeStageViewport = function(self, fullW, fullH, aspectMode) -- 85
		return computeAdaptiveViewport(fullW, fullH, aspectMode) -- 86
	end, -- 85
	triggerHaptics = function(self, seconds, enabled) -- 89
		triggerMobileHaptics(seconds, enabled) -- 90
	end, -- 89
	keyTagFor = function(self, action, mode, layout) -- 93
		return triKeyTagFor(action, mode, layout) -- 94
	end, -- 93
	adaptWorldKeyTag = function(self, rawKeyTag, mode, _layout) -- 97
		return triAdaptWorldKeyTag(rawKeyTag, mode) -- 98
	end, -- 97
	adaptHintSentence = function(self, text, mode, layout) -- 101
		return triAdaptHintSentence(text, mode, layout) -- 102
	end, -- 101
	controlsGuideRows = function(self, tab) -- 105
		return triControlsGuideRows(tab) -- 106
	end, -- 105
	splashSkipHint = function(self, mode, layout) -- 109
		if mode == "touch" then -- 109
			return "轻触跳过" -- 110
		end -- 110
		if mode == "gamepad" then -- 110
			return triKeyTagFor("confirm", "gamepad", layout) .. " / START  跳过" -- 111
		end -- 111
		return "点击 / ESC / SPACE  跳过" -- 112
	end, -- 109
	titleFooterHint = function(self, mode, layout) -- 115
		if mode == "gamepad" then -- 115
			return ("左摇杆 / 十字键择项   ·   " .. triKeyTagFor("confirm", "gamepad", layout)) .. " 或点选启程" -- 117
		end -- 117
		if mode == "touch" then -- 117
			return "轻触择项启程   ·   支持键鼠与手柄" -- 119
		end -- 119
		return "上下/滚轮择项   ·   回车或左键启程" -- 120
	end, -- 115
	chapterFooterHint = function(self, mode, confirmTag) -- 123
		if mode == "gamepad" then -- 123
			return ("摇杆/十字键选择   ·   " .. confirmTag) .. " 或点选进入" -- 124
		end -- 124
		if mode == "touch" then -- 124
			return "轻触驿站预览   ·   再点或轻触入此卷章" -- 125
		end -- 125
		return "方向键/滚轮选择   ·   回车或左键进入   ·   Esc/右键返回" -- 126
	end, -- 123
	pauseFooterHint = function(self, mode, layout) -- 129
		if mode == "gamepad" then -- 129
			return ((triKeyTagFor("back", "gamepad", layout) .. " / START 续行   ·   ") .. triKeyTagFor("confirm", "gamepad", layout)) .. " 确认" -- 131
		end -- 131
		if mode == "touch" then -- 131
			return "轻触确认   ·   点「继续游戏」续行" -- 133
		end -- 133
		return "Esc 续行   ·   滚轮/上下择项   ·   Enter 或左键确认" -- 134
	end, -- 129
	settingsFooterHint = function(self, mode, layout) -- 137
		if mode == "gamepad" then -- 137
			return ((("左右或 " .. triKeyTagFor("confirm", "gamepad", layout)) .. " 切换   ·   ") .. triKeyTagFor("back", "gamepad", layout)) .. " 返回暂停" -- 139
		end -- 139
		if mode == "touch" then -- 139
			return "轻触任意条目切换   ·   设置自动保存" -- 141
		end -- 141
		return "←/→ · 滚轮 · 点击 ‹/› 调节   ·   Esc / 右键返回   ·   自动保存" -- 142
	end, -- 137
	controlsFooterRightHint = function(self, mode) -- 145
		if mode == "gamepad" then -- 145
			return "LB / RB 或左右切换键位图" -- 146
		end -- 146
		if mode == "touch" then -- 146
			return "轻触右上页签切图 · 暂歇菜单可调操控设置" -- 147
		end -- 147
		return "←/→ 切页   ·   F11 / Alt+Enter 全屏 · 鼠标右键返回" -- 148
	end, -- 145
	epilogueFooterHint = function(self, mode, layout) -- 151
		if mode == "gamepad" then -- 151
			return ((triKeyTagFor("confirm", "gamepad", layout) .. " 确认   ·   ") .. triKeyTagFor("back", "gamepad", layout)) .. " 返回标题" -- 153
		end -- 153
		if mode == "touch" then -- 153
			return "轻触任一入口继续" -- 155
		end -- 155
		return "↑/↓ 或滚轮选择   ·   Enter / 左键确认   ·   Esc / 右键返回标题" -- 156
	end, -- 151
	settingsRows = function(self) -- 159
		return TRI_MODE_SETTINGS_ROWS_WEB -- 160
	end, -- 159
	settingsPauseLabel = function(self, settings) -- 163
		return "操控设置 · " .. modePauseBadgeOf(settings.modePref) -- 164
	end, -- 163
	settingsHeaderTitle = function(self) -- 167
		return "操控与声音" -- 168
	end, -- 167
	settingsHeaderSummary = function(self, activeMode, settings) -- 171
		return triSettingsHeaderSummary(activeMode, settings) -- 172
	end, -- 171
	settingsValueText = function(self, rowId, settings, activeMode) -- 175
		return triSettingsValueText(rowId, settings, activeMode, "开（仅移动端生效）") -- 176
	end, -- 175
	applySettingsDelta = function(self, rowId, delta, settings, input) -- 179
		return triApplySettingsDelta( -- 185
			rowId, -- 185
			delta, -- 185
			settings, -- 185
			input, -- 185
			false -- 185
		) -- 185
	end, -- 179
	createDriver = function(self, settings) -- 188
		return __TS__New(TriModeInputDriver, settings, {defaultMode = "kbm", showWebTopPills = true, canToggleFullscreen = true}) -- 189
	end -- 188
} -- 188
return ____exports -- 188