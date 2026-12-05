-- [ts]: controls_config.ts
local ____lualib = require("lualib_bundle")
local __TS__StringSplit = ____lualib.__TS__StringSplit
local __TS__StringEndsWith = ____lualib.__TS__StringEndsWith
local __TS__StringCharAt = ____lualib.__TS__StringCharAt
local __TS__StringSlice = ____lualib.__TS__StringSlice
local __TS__StringTrim = ____lualib.__TS__StringTrim
local __TS__Number = ____lualib.__TS__Number
local __TS__NumberToFixed = ____lualib.__TS__NumberToFixed
local __TS__ArrayIndexOf = ____lualib.__TS__ArrayIndexOf
local ____exports = {}
local ____Dora = require("Dora")
local Content = ____Dora.Content
local ____target_types = require("Script.watch.target_types")
local TOUCH_OPACITY_STEPS = ____target_types.TOUCH_OPACITY_STEPS
local TOUCH_SCALE_STEPS = ____target_types.TOUCH_SCALE_STEPS
local VOLUME_STEPS = ____target_types.VOLUME_STEPS
local getReleaseConfig = ____target_types.getReleaseConfig
____exports.TOUCH_OPACITY_STEPS = TOUCH_OPACITY_STEPS
____exports.TOUCH_SCALE_STEPS = TOUCH_SCALE_STEPS
____exports.VOLUME_STEPS = VOLUME_STEPS
____exports.MODE_PREF_ORDER = {"auto", "kbm", "touch", "gamepad"}
____exports.ANDROID_MODE_PREF_ORDER = {"auto", "touch", "kbm", "gamepad"}
local DEFAULT_CONTROLS_FILE = "watch-save/controls.txt"
local PORTABLE_SETTINGS_FILE = "settings.ini"
local LEGACY_TOUCH_FILE = "watch-save/touch.txt"
local LEGACY_GAMEPAD_FILE = "watch-save/gamepad.txt"
local customControlsFile = ""
local function isPortableLayout()
	local cfg = getReleaseConfig()
	return cfg ~= nil and cfg.saveLayout == "portable"
end
function ____exports.setControlSettingsFile(path)
	customControlsFile = path
end
function ____exports.getControlSettingsFile()
	if customControlsFile ~= "" then
		return customControlsFile
	end
	return isPortableLayout() and PORTABLE_SETTINGS_FILE or DEFAULT_CONTROLS_FILE
end
local function isAbsolutePath(p)
	if #p == 0 then
		return false
	end
	if string.sub(p, 1, 1) == "/" or string.sub(p, 1, 1) == "\\" then
		return true
	end
	return #p >= 2 and string.sub(p, 2, 2) == ":"
end
local function resolvePath(rel)
	if isAbsolutePath(rel) then
		return rel
	end
	local base = Content.writablePath
	local sep = (string.find(base, "\\", nil, true) or 0) - 1 >= 0 and (string.find(base, "/", nil, true) or 0) - 1 < 0 and "\\" or "/"
	local normRel = sep == "\\" and table.concat(
		__TS__StringSplit(rel, "/"),
		"\\"
	) or rel
	local trimmed = (__TS__StringEndsWith(base, "/") or __TS__StringEndsWith(base, "\\")) and string.sub(base, 1, -2) or base
	return (trimmed .. sep) .. normRel
end
local function parentDirOf(p)
	local i = #p - 1
	do
		while i >= 0 do
			local ch = __TS__StringCharAt(p, i)
			if ch == "/" or ch == "\\" then
				return __TS__StringSlice(p, 0, i)
			end
			i = i - 1
		end
	end
	return ""
end
function ____exports.defaultControlSettings()
	return {
		modePref = "auto",
		aimAssist = true,
		crouchToggle = false,
		gamepadLayout = "xbox",
		deadzoneLeft = 0.22,
		deadzoneRight = 0.18,
		touchOpacity = 0.78,
		touchScale = 1,
		haptics = true,
		masterVol = 1,
		bgmVol = 0.8,
		sfxVol = 0.9,
		voiceVol = 1,
		fullscreen = false,
		winWidth = 0,
		winHeight = 0,
		muted = false,
		assistHints = true,
		aspectMode = "standard16x9",
		tutorialPrompted = false,
		reloadTipSeen = false,
		craftTipSeen = false
	}
end
local function readBool(value, fallback)
	if value == "1" or value == "true" then
		return true
	end
	if value == "0" or value == "false" then
		return false
	end
	return fallback
end
local function applyKvLines(raw, out)
	local lines = __TS__StringSplit(raw, "\n")
	local i = 0
	do
		i = 0
		while i < #lines do
			do
				local line = __TS__StringTrim(lines[i + 1])
				if line == "" or string.sub(line, 1, 1) == "#" or string.sub(line, 1, 1) == ";" then
					goto __continue21
				end
				local eq = (string.find(line, "=", nil, true) or 0) - 1
				if eq <= 0 then
					goto __continue21
				end
				local k = __TS__StringTrim(__TS__StringSlice(line, 0, eq))
				local v = __TS__StringTrim(__TS__StringSlice(line, eq + 1))
				if v == "" then
					goto __continue21
				end
				if k == "modePref" then
					if v == "auto" or v == "kbm" or v == "touch" or v == "gamepad" then
						out.modePref = v
					end
				elseif k == "aimAssist" then
					out.aimAssist = readBool(v, out.aimAssist)
				elseif k == "crouchToggle" then
					out.crouchToggle = readBool(v, out.crouchToggle)
				elseif k == "gamepadLayout" or k == "layout" then
					if v == "xbox" or v == "nintendo" then
						out.gamepadLayout = v
					end
				elseif k == "deadzoneLeft" then
					local n = __TS__Number(v)
					if n >= 0.08 and n <= 0.45 then
						out.deadzoneLeft = n
					end
				elseif k == "deadzoneRight" then
					local n = __TS__Number(v)
					if n >= 0.08 and n <= 0.45 then
						out.deadzoneRight = n
					end
				elseif k == "touchOpacity" or k == "opacity" then
					local n = __TS__Number(v)
					if n >= 0.3 and n <= 1 then
						out.touchOpacity = n
					end
				elseif k == "touchScale" or k == "scale" then
					local n = __TS__Number(v)
					if n >= 0.75 and n <= 1.35 then
						out.touchScale = n
					end
				elseif k == "haptics" then
					out.haptics = readBool(v, out.haptics)
				elseif k == "masterVol" then
					local n = __TS__Number(v)
					if n >= 0 and n <= 1 then
						out.masterVol = n
					end
				elseif k == "bgmVol" then
					local n = __TS__Number(v)
					if n >= 0 and n <= 1 then
						out.bgmVol = n
					end
				elseif k == "sfxVol" then
					local n = __TS__Number(v)
					if n >= 0 and n <= 1 then
						out.sfxVol = n
					end
				elseif k == "voiceVol" then
					local n = __TS__Number(v)
					if n >= 0 and n <= 1 then
						out.voiceVol = n
					end
				elseif k == "fullscreen" then
					out.fullscreen = readBool(v, out.fullscreen)
				elseif k == "winWidth" then
					local n = math.floor(__TS__Number(v) + 0.5)
					if n >= 640 and n <= 7680 then
						out.winWidth = n
					end
				elseif k == "winHeight" then
					local n = math.floor(__TS__Number(v) + 0.5)
					if n >= 360 and n <= 4320 then
						out.winHeight = n
					end
				elseif k == "muted" then
					out.muted = readBool(v, out.muted)
				elseif k == "assistHints" then
					out.assistHints = readBool(v, out.assistHints)
				elseif k == "aspectMode" then
					if v == "standard16x9" or v == "fill" then
						out.aspectMode = v
					end
				elseif k == "tutorialPrompted" then
					out.tutorialPrompted = readBool(v, out.tutorialPrompted)
				elseif k == "reloadTipSeen" then
					out.reloadTipSeen = readBool(v, out.reloadTipSeen)
				elseif k == "craftTipSeen" then
					out.craftTipSeen = readBool(v, out.craftTipSeen)
				end
			end
			::__continue21::
			i = i + 1
		end
	end
end
local function readSettingsText(path)
	if not Content:exist(path) or Content:isdir(path) then
		return nil
	end
	local raw = Content:load(path)
	return raw ~= nil and __TS__StringTrim(raw) ~= "" and raw or nil
end
function ____exports.loadControlSettings()
	local out = ____exports.defaultControlSettings()
	do
		local ____try, ____hasReturned, ____returnValue = pcall(function()
			local mainPath = resolvePath(____exports.getControlSettingsFile())
			local raw = readSettingsText(mainPath) or readSettingsText(mainPath .. ".tmp")
			if raw ~= nil then
				applyKvLines(raw, out)
				return true, out
			end
			if customControlsFile == "" then
				if isPortableLayout() then
					local legacy = readSettingsText(resolvePath(DEFAULT_CONTROLS_FILE))
					if legacy ~= nil then
						applyKvLines(legacy, out)
						return true, out
					end
				end
				for ____, file in ipairs({LEGACY_TOUCH_FILE, LEGACY_GAMEPAD_FILE}) do
					local legacy = readSettingsText(resolvePath(file))
					if legacy ~= nil then
						applyKvLines(legacy, out)
					end
				end
			end
		end)
		if ____try and ____hasReturned then
			return ____returnValue
		end
	end
	return out
end
function ____exports.saveControlSettings(s)
	do
		local ____try, ____hasReturned, ____returnValue = pcall(function()
			local target = resolvePath(____exports.getControlSettingsFile())
			local dir = parentDirOf(target)
			if dir ~= "" and not Content:exist(dir) then
				Content:mkdir(dir)
			end
			local text = (((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((("modePref=" .. s.modePref) .. "\n") .. "aimAssist=") .. (s.aimAssist and "1" or "0")) .. "\n") .. "crouchToggle=") .. (s.crouchToggle and "1" or "0")) .. "\n") .. "gamepadLayout=") .. s.gamepadLayout) .. "\n") .. "deadzoneLeft=") .. __TS__NumberToFixed(s.deadzoneLeft, 2)) .. "\n") .. "deadzoneRight=") .. __TS__NumberToFixed(s.deadzoneRight, 2)) .. "\n") .. "touchOpacity=") .. __TS__NumberToFixed(s.touchOpacity, 2)) .. "\n") .. "touchScale=") .. __TS__NumberToFixed(s.touchScale, 2)) .. "\n") .. "haptics=") .. (s.haptics and "1" or "0")) .. "\n") .. "masterVol=") .. __TS__NumberToFixed(s.masterVol, 2)) .. "\n") .. "bgmVol=") .. __TS__NumberToFixed(s.bgmVol, 2)) .. "\n") .. "sfxVol=") .. __TS__NumberToFixed(s.sfxVol, 2)) .. "\n") .. "voiceVol=") .. __TS__NumberToFixed(s.voiceVol, 2)) .. "\n") .. "fullscreen=") .. (s.fullscreen and "1" or "0")) .. "\n") .. "winWidth=") .. tostring(math.floor(s.winWidth + 0.5))) .. "\n") .. "winHeight=") .. tostring(math.floor(s.winHeight + 0.5))) .. "\n") .. "muted=") .. (s.muted and "1" or "0")) .. "\n") .. "assistHints=") .. (s.assistHints and "1" or "0")) .. "\n") .. "aspectMode=") .. s.aspectMode) .. "\n") .. "tutorialPrompted=") .. (s.tutorialPrompted and "1" or "0")) .. "\n") .. "reloadTipSeen=") .. (s.reloadTipSeen and "1" or "0")) .. "\n") .. "craftTipSeen=") .. (s.craftTipSeen and "1" or "0")) .. "\n"
			local tmp = target .. ".tmp"
			if Content:isdir(tmp) or Content:isdir(target) then
				return true
			end
			if Content:exist(tmp) and readSettingsText(target) == nil then
				local previous = readSettingsText(tmp)
				if previous ~= nil and (not Content:copy(tmp, target) or Content:load(target) ~= previous) then
					return true
				end
			end
			if not Content:save(tmp, text) then
				return true
			end
			local readBack = Content:load(tmp)
			if readBack ~= nil and table.concat(
				__TS__StringSplit(readBack, "\r\n"),
				"\n"
			) == text then
				Content:move(tmp, target)
			end
		end)
		if ____try and ____hasReturned then
			return ____returnValue
		end
	end
end
function ____exports.nextPrefInList(cur, list, delta)
	if delta == nil then
		delta = 1
	end
	if #list == 0 then
		return "auto"
	end
	local idx = __TS__ArrayIndexOf(list, cur)
	local base = idx >= 0 and idx or 0
	local len = #list
	return list[(base + delta + len) % len + 1]
end
function ____exports.nextModePref(cur, delta)
	if delta == nil then
		delta = 1
	end
	return ____exports.nextPrefInList(cur, ____exports.MODE_PREF_ORDER, delta)
end
function ____exports.nextStepValue(cur, steps, delta)
	if delta == nil then
		delta = 1
	end
	local bestIdx = 0
	local bestDist = 999
	local i = 0
	do
		i = 0
		while i < #steps do
			local d = math.abs(steps[i + 1] - cur)
			if d < bestDist then
				bestDist = d
				bestIdx = i
			end
			i = i + 1
		end
	end
	local len = #steps
	return steps[(bestIdx + delta + len) % len + 1]
end
function ____exports.modePrefLabelOf(pref)
	if pref == "kbm" then
		return "键鼠"
	end
	if pref == "touch" then
		return "触屏"
	end
	if pref == "gamepad" then
		return "手柄"
	end
	return "自动"
end
function ____exports.modeLockLabelOf(pref)
	return pref == "auto" and "关（自动切换）" or "开（已锁定）"
end
function ____exports.modePauseBadgeOf(pref)
	return pref == "auto" and "自动" or "锁定" .. ____exports.modePrefLabelOf(pref)
end
function ____exports.inputModeLabelOf(mode)
	if mode == "touch" then
		return "触屏"
	end
	if mode == "gamepad" then
		return "手柄"
	end
	return "键鼠"
end
function ____exports.layoutLabelOf(layout)
	return layout == "nintendo" and "日系 B确认" or "标准 A确认"
end
function ____exports.aspectModeLabelOf(mode)
	return mode == "fill" and "铺满全屏" or "标准 16:9"
end
function ____exports.opacityLabelOf(opacity)
	if opacity <= 0.62 then
		return "轻"
	end
	if opacity >= 0.88 then
		return "浓"
	end
	return "中"
end
function ____exports.scaleLabelOf(scale)
	if scale <= 0.93 then
		return "小"
	end
	if scale >= 1.07 then
		return "大"
	end
	return "中"
end
function ____exports.volumeLabelOf(vol)
	local pct = math.floor(math.max(
		0,
		math.min(1, vol)
	) * 100 + 0.5)
	return pct <= 0 and "静音" or tostring(pct) .. "%"
end
--- 手柄摇杆死区档位（仅左摇杆可调，右摇杆自动取左摇杆 -0.04，用于掌机漂移手柄自救）。
____exports.DEADZONE_STEPS = {
	0.1,
	0.14,
	0.18,
	0.22,
	0.28
}
function ____exports.deadzoneLabelOf(value)
	local pct = math.floor(math.max(
		0,
		math.min(0.45, value)
	) * 100 + 0.5)
	if pct >= 26 then
		return tostring(pct) .. "% · 大"
	end
	if pct <= 12 then
		return tostring(pct) .. "% · 小"
	end
	return tostring(pct) .. "% · 标准"
end
function ____exports.nextClampedStepValue(cur, steps, delta)
	if delta == nil then
		delta = 1
	end
	local bestIdx = 0
	local bestDist = 999
	local i = 0
	do
		i = 0
		while i < #steps do
			local d = math.abs(steps[i + 1] - cur)
			if d < bestDist then
				bestDist = d
				bestIdx = i
			end
			i = i + 1
		end
	end
	local clamped = math.max(
		0,
		math.min(#steps - 1, bestIdx + delta)
	)
	return steps[clamped + 1]
end
function ____exports.applyVolumeSetting(rowId, delta, s, wrap)
	if wrap == nil then
		wrap = false
	end
	local stepFn = wrap and ____exports.nextStepValue or ____exports.nextClampedStepValue
	if rowId == "masterVol" then
		s.masterVol = stepFn(s.masterVol, VOLUME_STEPS, delta)
		____exports.saveControlSettings(s)
		return true
	end
	if rowId == "bgmVol" then
		s.bgmVol = stepFn(s.bgmVol, VOLUME_STEPS, delta)
		____exports.saveControlSettings(s)
		return true
	end
	if rowId == "sfxVol" then
		s.sfxVol = stepFn(s.sfxVol, VOLUME_STEPS, delta)
		____exports.saveControlSettings(s)
		return true
	end
	if rowId == "voiceVol" then
		s.voiceVol = stepFn(s.voiceVol, VOLUME_STEPS, delta)
		____exports.saveControlSettings(s)
		return true
	end
	return false
end
function ____exports.volumeSettingText(rowId, s)
	if rowId == "masterVol" then
		return ____exports.volumeLabelOf(s.masterVol)
	end
	if rowId == "bgmVol" then
		return ____exports.volumeLabelOf(s.bgmVol)
	end
	if rowId == "sfxVol" then
		return ____exports.volumeLabelOf(s.sfxVol)
	end
	if rowId == "voiceVol" then
		return ____exports.volumeLabelOf(s.voiceVol)
	end
	return ""
end
return ____exports
