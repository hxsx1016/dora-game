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
local triSettingsValueText = ____tri_mode_driver.triSettingsValueText -- 20
local ____platform_mobile = require("Script.watch.platform_mobile") -- 22
local computeAdaptiveViewport = ____platform_mobile.computeAdaptiveViewport -- 22
local triggerMobileHaptics = ____platform_mobile.triggerMobileHaptics -- 22
local ____controls_config = require("Script.watch.controls_config") -- 23
local MODE_PREF_ORDER = ____controls_config.MODE_PREF_ORDER -- 23
local inputModeLabelOf = ____controls_config.inputModeLabelOf -- 23
local modePrefLabelOf = ____controls_config.modePrefLabelOf -- 23
local ____target_types = require("Script.watch.target_types") -- 25
local getReleaseConfig = ____target_types.getReleaseConfig -- 37
local function isStandaloneApk() -- 40
	local cfg = getReleaseConfig() -- 41
	return cfg ~= nil and cfg.platform == "Android" -- 42
end -- 40
____exports.TARGET = { -- 45
	id = "android", -- 46
	supportsKbm = true, -- 47
	supportsTouch = true, -- 48
	supportsGamepad = true, -- 49
	supportsPortrait = true, -- 50
	defaultInputMode = "touch", -- 51
	supportedModes = {"kbm", "touch", "gamepad"}, -- 52
	modePrefOrder = MODE_PREF_ORDER, -- 53
	controlsGuideTabs = {{mode = "touch", label = "触屏"}, {mode = "kbm", label = "键鼠"}, {mode = "gamepad", label = "手柄"}}, -- 54
	getPlatformCaps = function(self) -- 60
		local standaloneApk = isStandaloneApk() -- 61
		local cfg = getReleaseConfig() -- 62
		return { -- 63
			kind = "android", -- 64
			target = "android", -- 65
			isDesktop = false, -- 66
			isMobile = true, -- 67
			isWeb = false, -- 68
			isStandaloneAndroidApk = standaloneApk, -- 69
			canToggleFullscreen = false, -- 70
			canQuit = standaloneApk, -- 71
			hasBackButton = true, -- 72
			supportsHaptics = type(App.vibrate) == "function", -- 73
			needsAudioUnlock = false, -- 74
			isRelease = cfg ~= nil and cfg.isRelease == true, -- 75
			defaultInputMode = "touch" -- 76
		} -- 76
	end, -- 60
	canToggleFullscreen = function(self) -- 80
		return false -- 81
	end, -- 80
	canQuitApp = function(self) -- 84
		return isStandaloneApk() -- 85
	end, -- 84
	isReleaseMode = function(self) -- 88
		local cfg = getReleaseConfig() -- 89
		return cfg ~= nil and cfg.isRelease == true -- 90
	end, -- 88
	computeStageViewport = function(self, fullW, fullH, aspectMode) -- 93
		return computeAdaptiveViewport(fullW, fullH, aspectMode) -- 94
	end, -- 93
	triggerHaptics = function(self, seconds, enabled) -- 97
		triggerMobileHaptics(seconds, enabled) -- 98
	end, -- 97
	keyTagFor = function(self, action, mode, layout) -- 101
		return triKeyTagFor(action, mode, layout) -- 102
	end, -- 101
	adaptWorldKeyTag = function(self, rawKeyTag, mode, _layout) -- 105
		return triAdaptWorldKeyTag(rawKeyTag, mode) -- 106
	end, -- 105
	adaptHintSentence = function(self, text, mode, layout) -- 109
		return triAdaptHintSentence(text, mode, layout) -- 110
	end, -- 109
	controlsGuideRows = function(self, tab) -- 113
		return triControlsGuideRows(tab) -- 114
	end, -- 113
	splashSkipHint = function(self, mode, layout) -- 117
		if mode == "gamepad" then -- 117
			return triKeyTagFor("confirm", "gamepad", layout) .. " / START  跳过" -- 119
		end -- 119
		if mode == "kbm" then -- 119
			return "点击 / ESC / SPACE  跳过" -- 122
		end -- 122
		return "轻触跳过" -- 124
	end, -- 117
	titleFooterHint = function(self, mode, layout) -- 127
		if mode == "gamepad" then -- 127
			return ("左摇杆 / 十字键择项   ·   " .. triKeyTagFor("confirm", "gamepad", layout)) .. " 或点选启程" -- 129
		end -- 129
		if mode == "kbm" then -- 129
			return "上下/滚轮择项   ·   回车或左键启程" -- 132
		end -- 132
		return isStandaloneApk() and "轻触择项启程   ·   双击返回键退出" or "轻触择项启程   ·   支持触屏、键鼠与手柄" -- 134
	end, -- 127
	chapterFooterHint = function(self, mode, confirmTag) -- 139
		if mode == "gamepad" then -- 139
			return ("摇杆/十字键选择   ·   " .. confirmTag) .. " 或点选进入" -- 141
		end -- 141
		if mode == "kbm" then -- 141
			return "方向键/滚轮选择   ·   回车或左键进入   ·   Esc/右键返回" -- 144
		end -- 144
		return "轻触驿站预览   ·   再点或轻触入此卷章" -- 146
	end, -- 139
	pauseFooterHint = function(self, mode, layout) -- 149
		if mode == "gamepad" then -- 149
			return ((triKeyTagFor("back", "gamepad", layout) .. " / START 续行   ·   ") .. triKeyTagFor("confirm", "gamepad", layout)) .. " 确认" -- 151
		end -- 151
		if mode == "kbm" then -- 151
			return "Esc 续行   ·   滚轮/上下择项   ·   Enter 或左键确认" -- 154
		end -- 154
		return "轻触确认   ·   点「继续游戏」续行" -- 156
	end, -- 149
	settingsFooterHint = function(self, mode, layout) -- 159
		if mode == "gamepad" then -- 159
			return ((("左右或 " .. triKeyTagFor("confirm", "gamepad", layout)) .. " 切换   ·   ") .. triKeyTagFor("back", "gamepad", layout)) .. " 返回暂停" -- 161
		end -- 161
		if mode == "kbm" then -- 161
			return "←/→ · 滚轮 · 点击 ‹/› 调节   ·   Esc / 右键返回   ·   自动保存" -- 164
		end -- 164
		return "轻触任意条目切换   ·   设置自动保存" -- 166
	end, -- 159
	controlsFooterRightHint = function(self, mode) -- 169
		if mode == "gamepad" then -- 169
			return "LB / RB 或左右切换键位图" -- 170
		end -- 170
		if mode == "kbm" then -- 170
			return "←/→ 切页   ·   外接键鼠实时热切 · 鼠标右键返回" -- 171
		end -- 171
		return "轻触右上页签切图 · 暂歇菜单可调操控设置" -- 172
	end, -- 169
	epilogueFooterHint = function(self, mode, layout) -- 175
		if mode == "gamepad" then -- 175
			return ((triKeyTagFor("confirm", "gamepad", layout) .. " 确认   ·   ") .. triKeyTagFor("back", "gamepad", layout)) .. " 返回标题" -- 177
		end -- 177
		if mode == "kbm" then -- 177
			return "↑/↓ 或滚轮选择   ·   Enter / 左键确认   ·   Esc / 右键返回标题" -- 180
		end -- 180
		return "轻触任一入口继续" -- 182
	end, -- 175
	settingsRows = function(self) -- 185
		return TRI_MODE_SETTINGS_ROWS_ANDROID -- 186
	end, -- 185
	settingsPauseLabel = function(self, settings) -- 189
		return "操控设置 · " .. modePrefLabelOf(settings.modePref) -- 190
	end, -- 189
	settingsHeaderTitle = function(self) -- 193
		return "操控与声音" -- 194
	end, -- 193
	settingsHeaderSummary = function(self, activeMode) -- 197
		return ("当前模式：" .. inputModeLabelOf(activeMode)) .. " · 操控与四通道音量实时生效" -- 198
	end, -- 197
	settingsValueText = function(self, rowId, settings, activeMode) -- 201
		return triSettingsValueText(rowId, settings, activeMode, "开") -- 202
	end, -- 201
	applySettingsDelta = function(self, rowId, delta, settings, input) -- 205
		return triApplySettingsDelta( -- 211
			rowId, -- 211
			delta, -- 211
			settings, -- 211
			input, -- 211
			true -- 211
		) -- 211
	end, -- 205
	createDriver = function(self, settings) -- 214
		return __TS__New(TriModeInputDriver, settings, {defaultMode = "touch", showWebTopPills = false, canToggleFullscreen = false}) -- 215
	end -- 214
} -- 214
return ____exports -- 214
