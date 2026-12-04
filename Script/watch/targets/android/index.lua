-- [ts]: index.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__New = ____lualib.__TS__New -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 11
local App = ____Dora.App -- 11
local ____tri_mode_driver = require("Script.watch.input.tri_mode_driver") -- 12
local TriModeInputDriver = ____tri_mode_driver.TriModeInputDriver -- 13
local TRI_MODE_SETTINGS_ROWS = ____tri_mode_driver.TRI_MODE_SETTINGS_ROWS -- 14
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
local getReleaseConfig = ____target_types.getReleaseConfig -- 36
local function isStandaloneApk() -- 39
	local cfg = getReleaseConfig() -- 40
	return cfg ~= nil and cfg.platform == "Android" -- 41
end -- 39
____exports.TARGET = { -- 44
	id = "android", -- 45
	supportsKbm = true, -- 46
	supportsTouch = true, -- 47
	supportsGamepad = true, -- 48
	supportsPortrait = true, -- 49
	defaultInputMode = "touch", -- 50
	supportedModes = {"kbm", "touch", "gamepad"}, -- 51
	modePrefOrder = MODE_PREF_ORDER, -- 52
	controlsGuideTabs = {{mode = "touch", label = "触屏"}, {mode = "kbm", label = "键鼠"}, {mode = "gamepad", label = "手柄"}}, -- 53
	getPlatformCaps = function(self) -- 59
		local standaloneApk = isStandaloneApk() -- 60
		local cfg = getReleaseConfig() -- 61
		return { -- 62
			kind = "android", -- 63
			target = "android", -- 64
			isDesktop = false, -- 65
			isMobile = true, -- 66
			isWeb = false, -- 67
			isStandaloneAndroidApk = standaloneApk, -- 68
			canToggleFullscreen = false, -- 69
			canQuit = standaloneApk, -- 70
			hasBackButton = true, -- 71
			supportsHaptics = type(App.vibrate) == "function", -- 72
			needsAudioUnlock = false, -- 73
			isRelease = cfg ~= nil and cfg.isRelease == true, -- 74
			defaultInputMode = "touch" -- 75
		} -- 75
	end, -- 59
	canToggleFullscreen = function(self) -- 79
		return false -- 80
	end, -- 79
	canQuitApp = function(self) -- 83
		return isStandaloneApk() -- 84
	end, -- 83
	isReleaseMode = function(self) -- 87
		local cfg = getReleaseConfig() -- 88
		return cfg ~= nil and cfg.isRelease == true -- 89
	end, -- 87
	computeStageViewport = function(self, fullW, fullH) -- 92
		return computeAdaptiveViewport(fullW, fullH) -- 93
	end, -- 92
	triggerHaptics = function(self, seconds, enabled) -- 96
		triggerMobileHaptics(seconds, enabled) -- 97
	end, -- 96
	keyTagFor = function(self, action, mode, layout) -- 100
		return triKeyTagFor(action, mode, layout) -- 101
	end, -- 100
	adaptWorldKeyTag = function(self, rawKeyTag, mode, _layout) -- 104
		return triAdaptWorldKeyTag(rawKeyTag, mode) -- 105
	end, -- 104
	adaptHintSentence = function(self, text, mode, layout) -- 108
		return triAdaptHintSentence(text, mode, layout) -- 109
	end, -- 108
	controlsGuideRows = function(self, tab) -- 112
		return triControlsGuideRows(tab) -- 113
	end, -- 112
	splashSkipHint = function(self, mode, layout) -- 116
		if mode == "gamepad" then -- 116
			return triKeyTagFor("confirm", "gamepad", layout) .. " / START  跳过" -- 118
		end -- 118
		if mode == "kbm" then -- 118
			return "点击 / ESC / SPACE  跳过" -- 121
		end -- 121
		return "轻触跳过" -- 123
	end, -- 116
	titleFooterHint = function(self, mode, layout) -- 126
		if mode == "gamepad" then -- 126
			return ("左摇杆 / 十字键择项   ·   " .. triKeyTagFor("confirm", "gamepad", layout)) .. " 或点选启程" -- 128
		end -- 128
		if mode == "kbm" then -- 128
			return "上下/滚轮择项   ·   回车或左键启程" -- 131
		end -- 131
		return isStandaloneApk() and "轻触择项启程   ·   双击返回键退出" or "轻触择项启程   ·   支持触屏、键鼠与手柄" -- 133
	end, -- 126
	chapterFooterHint = function(self, mode, confirmTag) -- 138
		if mode == "gamepad" then -- 138
			return ("摇杆/十字键选择   ·   " .. confirmTag) .. " 或点选进入" -- 140
		end -- 140
		if mode == "kbm" then -- 140
			return "方向键/滚轮选择   ·   回车或左键进入   ·   Esc/右键返回" -- 143
		end -- 143
		return "轻触驿站预览   ·   再点或轻触入此卷章" -- 145
	end, -- 138
	pauseFooterHint = function(self, mode, layout) -- 148
		if mode == "gamepad" then -- 148
			return ((triKeyTagFor("back", "gamepad", layout) .. " / START 续行   ·   ") .. triKeyTagFor("confirm", "gamepad", layout)) .. " 确认" -- 150
		end -- 150
		if mode == "kbm" then -- 150
			return "Esc 续行   ·   滚轮/上下择项   ·   Enter 或左键确认" -- 153
		end -- 153
		return "轻触确认   ·   点「继续游戏」续行" -- 155
	end, -- 148
	settingsFooterHint = function(self, mode, layout) -- 158
		if mode == "gamepad" then -- 158
			return ((("左右或 " .. triKeyTagFor("confirm", "gamepad", layout)) .. " 切换   ·   ") .. triKeyTagFor("back", "gamepad", layout)) .. " 返回暂停" -- 160
		end -- 160
		if mode == "kbm" then -- 160
			return "←/→ 或滚轮/点击切换   ·   Esc / 右键返回" -- 163
		end -- 163
		return "轻触任意条目切换   ·   设置自动保存" -- 165
	end, -- 158
	controlsFooterRightHint = function(self, mode) -- 168
		if mode == "gamepad" then -- 168
			return "LB / RB 或左右切换键位图" -- 169
		end -- 169
		if mode == "kbm" then -- 169
			return "←/→ 切页   ·   外接键鼠实时热切" -- 170
		end -- 170
		return "轻触右上页签切图 · 暂歇菜单可调操控设置" -- 171
	end, -- 168
	epilogueFooterHint = function(self, mode, layout) -- 174
		if mode == "gamepad" then -- 174
			return ((triKeyTagFor("confirm", "gamepad", layout) .. " 确认   ·   ") .. triKeyTagFor("back", "gamepad", layout)) .. " 返回标题" -- 176
		end -- 176
		if mode == "kbm" then -- 176
			return "↑/↓ 选择   ·   Enter / 左键确认   ·   Esc / 右键返回" -- 179
		end -- 179
		return "轻触任一入口继续" -- 181
	end, -- 174
	settingsRows = function(self) -- 184
		return TRI_MODE_SETTINGS_ROWS -- 185
	end, -- 184
	settingsPauseLabel = function(self, settings) -- 188
		return "操控设置 · " .. modePrefLabelOf(settings.modePref) -- 189
	end, -- 188
	settingsHeaderTitle = function(self) -- 192
		return "操控与声音" -- 193
	end, -- 192
	settingsHeaderSummary = function(self, activeMode) -- 196
		return ("当前模式：" .. inputModeLabelOf(activeMode)) .. " · 操控与四通道音量实时生效" -- 197
	end, -- 196
	settingsValueText = function(self, rowId, settings, activeMode) -- 200
		return triSettingsValueText(rowId, settings, activeMode, "开") -- 201
	end, -- 200
	applySettingsDelta = function(self, rowId, delta, settings, input) -- 204
		return triApplySettingsDelta( -- 205
			rowId, -- 205
			delta, -- 205
			settings, -- 205
			input, -- 205
			true -- 205
		) -- 205
	end, -- 204
	createDriver = function(self, settings) -- 208
		return __TS__New(TriModeInputDriver, settings, {defaultMode = "touch", showWebTopPills = false, canToggleFullscreen = false}) -- 209
	end -- 208
} -- 208
return ____exports -- 208
