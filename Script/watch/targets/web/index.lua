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
local triSettingsValueText = ____tri_mode_driver.triSettingsValueText -- 16
local ____platform_mobile = require("Script.watch.platform_mobile") -- 18
local computeAdaptiveViewport = ____platform_mobile.computeAdaptiveViewport -- 18
local triggerMobileHaptics = ____platform_mobile.triggerMobileHaptics -- 18
local ____controls_config = require("Script.watch.controls_config") -- 19
local MODE_PREF_ORDER = ____controls_config.MODE_PREF_ORDER -- 19
local inputModeLabelOf = ____controls_config.inputModeLabelOf -- 19
local modePrefLabelOf = ____controls_config.modePrefLabelOf -- 19
local ____target_types = require("Script.watch.target_types") -- 21
local getReleaseConfig = ____target_types.getReleaseConfig -- 33
____exports.TARGET = { -- 36
	id = "web", -- 37
	supportsKbm = true, -- 38
	supportsTouch = true, -- 39
	supportsGamepad = true, -- 40
	supportsPortrait = true, -- 41
	defaultInputMode = "kbm", -- 42
	supportedModes = {"kbm", "touch", "gamepad"}, -- 43
	modePrefOrder = MODE_PREF_ORDER, -- 44
	controlsGuideTabs = {{mode = "kbm", label = "键鼠"}, {mode = "gamepad", label = "手柄"}, {mode = "touch", label = "触屏"}}, -- 45
	getPlatformCaps = function(self) -- 51
		local cfg = getReleaseConfig() -- 52
		return { -- 53
			kind = "web", -- 54
			target = "web", -- 55
			isDesktop = false, -- 56
			isMobile = false, -- 57
			isWeb = true, -- 58
			isStandaloneAndroidApk = false, -- 59
			canToggleFullscreen = true, -- 60
			canQuit = false, -- 61
			hasBackButton = false, -- 62
			supportsHaptics = false, -- 63
			needsAudioUnlock = true, -- 64
			isRelease = cfg ~= nil and cfg.isRelease == true, -- 65
			defaultInputMode = "kbm" -- 66
		} -- 66
	end, -- 51
	canToggleFullscreen = function(self) -- 70
		return true -- 71
	end, -- 70
	canQuitApp = function(self) -- 74
		return false -- 75
	end, -- 74
	isReleaseMode = function(self) -- 78
		local cfg = getReleaseConfig() -- 79
		return cfg ~= nil and cfg.isRelease == true -- 80
	end, -- 78
	computeStageViewport = function(self, fullW, fullH, aspectMode) -- 83
		return computeAdaptiveViewport(fullW, fullH, aspectMode) -- 84
	end, -- 83
	triggerHaptics = function(self, seconds, enabled) -- 87
		triggerMobileHaptics(seconds, enabled) -- 88
	end, -- 87
	keyTagFor = function(self, action, mode, layout) -- 91
		return triKeyTagFor(action, mode, layout) -- 92
	end, -- 91
	adaptWorldKeyTag = function(self, rawKeyTag, mode, _layout) -- 95
		return triAdaptWorldKeyTag(rawKeyTag, mode) -- 96
	end, -- 95
	adaptHintSentence = function(self, text, mode, layout) -- 99
		return triAdaptHintSentence(text, mode, layout) -- 100
	end, -- 99
	controlsGuideRows = function(self, tab) -- 103
		return triControlsGuideRows(tab) -- 104
	end, -- 103
	splashSkipHint = function(self, mode, layout) -- 107
		if mode == "touch" then -- 107
			return "轻触跳过" -- 108
		end -- 108
		if mode == "gamepad" then -- 108
			return triKeyTagFor("confirm", "gamepad", layout) .. " / START  跳过" -- 109
		end -- 109
		return "点击 / ESC / SPACE  跳过" -- 110
	end, -- 107
	titleFooterHint = function(self, mode, layout) -- 113
		if mode == "gamepad" then -- 113
			return ("左摇杆 / 十字键择项   ·   " .. triKeyTagFor("confirm", "gamepad", layout)) .. " 或点选启程" -- 115
		end -- 115
		if mode == "touch" then -- 115
			return "轻触择项启程   ·   支持键鼠与手柄" -- 117
		end -- 117
		return "上下/滚轮择项   ·   回车或左键启程" -- 118
	end, -- 113
	chapterFooterHint = function(self, mode, confirmTag) -- 121
		if mode == "gamepad" then -- 121
			return ("摇杆/十字键选择   ·   " .. confirmTag) .. " 或点选进入" -- 122
		end -- 122
		if mode == "touch" then -- 122
			return "轻触驿站预览   ·   再点或轻触入此卷章" -- 123
		end -- 123
		return "方向键/滚轮选择   ·   回车或左键进入   ·   Esc/右键返回" -- 124
	end, -- 121
	pauseFooterHint = function(self, mode, layout) -- 127
		if mode == "gamepad" then -- 127
			return ((triKeyTagFor("back", "gamepad", layout) .. " / START 续行   ·   ") .. triKeyTagFor("confirm", "gamepad", layout)) .. " 确认" -- 129
		end -- 129
		if mode == "touch" then -- 129
			return "轻触确认   ·   点「继续游戏」续行" -- 131
		end -- 131
		return "Esc 续行   ·   滚轮/上下择项   ·   Enter 或左键确认" -- 132
	end, -- 127
	settingsFooterHint = function(self, mode, layout) -- 135
		if mode == "gamepad" then -- 135
			return ((("左右或 " .. triKeyTagFor("confirm", "gamepad", layout)) .. " 切换   ·   ") .. triKeyTagFor("back", "gamepad", layout)) .. " 返回暂停" -- 137
		end -- 137
		if mode == "touch" then -- 137
			return "轻触任意条目切换   ·   设置自动保存" -- 139
		end -- 139
		return "←/→ · 滚轮 · 点击 ‹/› 调节   ·   Esc / 右键返回   ·   自动保存" -- 140
	end, -- 135
	controlsFooterRightHint = function(self, mode) -- 143
		if mode == "gamepad" then -- 143
			return "LB / RB 或左右切换键位图" -- 144
		end -- 144
		if mode == "touch" then -- 144
			return "轻触右上页签切图 · 暂歇菜单可调操控设置" -- 145
		end -- 145
		return "←/→ 切页   ·   F11 / Alt+Enter 全屏 · 鼠标右键返回" -- 146
	end, -- 143
	epilogueFooterHint = function(self, mode, layout) -- 149
		if mode == "gamepad" then -- 149
			return ((triKeyTagFor("confirm", "gamepad", layout) .. " 确认   ·   ") .. triKeyTagFor("back", "gamepad", layout)) .. " 返回标题" -- 151
		end -- 151
		if mode == "touch" then -- 151
			return "轻触任一入口继续" -- 153
		end -- 153
		return "↑/↓ 或滚轮选择   ·   Enter / 左键确认   ·   Esc / 右键返回标题" -- 154
	end, -- 149
	settingsRows = function(self) -- 157
		return TRI_MODE_SETTINGS_ROWS_WEB -- 158
	end, -- 157
	settingsPauseLabel = function(self, settings) -- 161
		return "操控设置 · " .. modePrefLabelOf(settings.modePref) -- 162
	end, -- 161
	settingsHeaderTitle = function(self) -- 165
		return "操控与声音" -- 166
	end, -- 165
	settingsHeaderSummary = function(self, activeMode) -- 169
		return ("当前模式：" .. inputModeLabelOf(activeMode)) .. " · 操控与四通道音量实时生效" -- 170
	end, -- 169
	settingsValueText = function(self, rowId, settings, activeMode) -- 173
		return triSettingsValueText(rowId, settings, activeMode, "开（仅移动端生效）") -- 174
	end, -- 173
	applySettingsDelta = function(self, rowId, delta, settings, input) -- 177
		return triApplySettingsDelta( -- 183
			rowId, -- 183
			delta, -- 183
			settings, -- 183
			input, -- 183
			false -- 183
		) -- 183
	end, -- 177
	createDriver = function(self, settings) -- 186
		return __TS__New(TriModeInputDriver, settings, {defaultMode = "kbm", showWebTopPills = true, canToggleFullscreen = true}) -- 187
	end -- 186
} -- 186
return ____exports -- 186
