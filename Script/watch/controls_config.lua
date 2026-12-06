-- [ts]: controls_config.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__StringEndsWith = ____lualib.__TS__StringEndsWith -- 1
local __TS__StringCharAt = ____lualib.__TS__StringCharAt -- 1
local __TS__StringSlice = ____lualib.__TS__StringSlice -- 1
local __TS__StringTrim = ____lualib.__TS__StringTrim -- 1
local __TS__Number = ____lualib.__TS__Number -- 1
local __TS__NumberToFixed = ____lualib.__TS__NumberToFixed -- 1
local __TS__ArrayIndexOf = ____lualib.__TS__ArrayIndexOf -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 8
local Content = ____Dora.Content -- 8
local ____target_types = require("Script.watch.target_types") -- 9
local TOUCH_OPACITY_STEPS = ____target_types.TOUCH_OPACITY_STEPS -- 15
local TOUCH_SCALE_STEPS = ____target_types.TOUCH_SCALE_STEPS -- 16
local VOLUME_STEPS = ____target_types.VOLUME_STEPS -- 17
local getReleaseConfig = ____target_types.getReleaseConfig -- 18
____exports.TOUCH_OPACITY_STEPS = TOUCH_OPACITY_STEPS -- 27
____exports.TOUCH_SCALE_STEPS = TOUCH_SCALE_STEPS -- 28
____exports.VOLUME_STEPS = VOLUME_STEPS -- 29
____exports.MODE_PREF_ORDER = {"auto", "kbm", "touch", "gamepad"} -- 32
____exports.ANDROID_MODE_PREF_ORDER = {"auto", "touch", "kbm", "gamepad"} -- 33
local DEFAULT_CONTROLS_FILE = "watch-save/controls.txt" -- 35
local PORTABLE_SETTINGS_FILE = "settings.ini" -- 36
local LEGACY_TOUCH_FILE = "watch-save/touch.txt" -- 37
local LEGACY_GAMEPAD_FILE = "watch-save/gamepad.txt" -- 38
local customControlsFile = "" -- 40
local function isPortableLayout() -- 42
	local cfg = getReleaseConfig() -- 43
	return cfg ~= nil and cfg.saveLayout == "portable" -- 44
end -- 42
function ____exports.setControlSettingsFile(path) -- 47
	customControlsFile = path -- 48
end -- 47
function ____exports.getControlSettingsFile() -- 51
	if customControlsFile ~= "" then -- 51
		return customControlsFile -- 53
	end -- 53
	return isPortableLayout() and PORTABLE_SETTINGS_FILE or DEFAULT_CONTROLS_FILE -- 55
end -- 51
local function isAbsolutePath(p) -- 58
	if #p == 0 then -- 58
		return false -- 59
	end -- 59
	if string.sub(p, 1, 1) == "/" or string.sub(p, 1, 1) == "\\" then -- 59
		return true -- 60
	end -- 60
	return #p >= 2 and string.sub(p, 2, 2) == ":" -- 61
end -- 58
local function resolvePath(rel) -- 64
	if isAbsolutePath(rel) then -- 64
		return rel -- 66
	end -- 66
	local base = Content.writablePath -- 68
	local sep = (string.find(base, "\\", nil, true) or 0) - 1 >= 0 and (string.find(base, "/", nil, true) or 0) - 1 < 0 and "\\" or "/" -- 69
	local normRel = sep == "\\" and table.concat( -- 70
		__TS__StringSplit(rel, "/"), -- 70
		"\\" -- 70
	) or rel -- 70
	local trimmed = (__TS__StringEndsWith(base, "/") or __TS__StringEndsWith(base, "\\")) and string.sub(base, 1, -2) or base -- 71
	return (trimmed .. sep) .. normRel -- 72
end -- 64
local function parentDirOf(p) -- 75
	local i = #p - 1 -- 76
	do -- 76
		while i >= 0 do -- 76
			local ch = __TS__StringCharAt(p, i) -- 78
			if ch == "/" or ch == "\\" then -- 78
				return __TS__StringSlice(p, 0, i) -- 80
			end -- 80
			i = i - 1 -- 77
		end -- 77
	end -- 77
	return "" -- 83
end -- 75
function ____exports.defaultControlSettings() -- 86
	return { -- 87
		modePref = "auto", -- 88
		aimAssist = true, -- 89
		crouchToggle = false, -- 90
		gamepadLayout = "xbox", -- 91
		deadzoneLeft = 0.22, -- 92
		deadzoneRight = 0.18, -- 93
		touchOpacity = 0.78, -- 94
		touchScale = 1, -- 95
		haptics = true, -- 96
		masterVol = 1, -- 97
		bgmVol = 0.8, -- 98
		sfxVol = 0.9, -- 99
		voiceVol = 1, -- 100
		fullscreen = false, -- 101
		winWidth = 0, -- 102
		winHeight = 0, -- 103
		muted = false, -- 104
		assistHints = true, -- 105
		aspectMode = "standard16x9", -- 106
		aspectModeExplicit = false, -- 107
		tutorialPrompted = false, -- 108
		reloadTipSeen = false, -- 109
		craftTipSeen = false -- 110
	} -- 110
end -- 86
local function readBool(value, fallback) -- 114
	if value == "1" or value == "true" then -- 114
		return true -- 115
	end -- 115
	if value == "0" or value == "false" then -- 115
		return false -- 116
	end -- 116
	return fallback -- 117
end -- 114
local function applyKvLines(raw, out) -- 120
	local lines = __TS__StringSplit(raw, "\n") -- 121
	local sawAspectMode = false -- 122
	local sawAspectModeExplicit = false -- 123
	local i = 0 -- 124
	do -- 124
		i = 0 -- 125
		while i < #lines do -- 125
			do -- 125
				local line = __TS__StringTrim(lines[i + 1]) -- 126
				if line == "" or string.sub(line, 1, 1) == "#" or string.sub(line, 1, 1) == ";" then -- 126
					goto __continue21 -- 127
				end -- 127
				local eq = (string.find(line, "=", nil, true) or 0) - 1 -- 128
				if eq <= 0 then -- 128
					goto __continue21 -- 129
				end -- 129
				local k = __TS__StringTrim(__TS__StringSlice(line, 0, eq)) -- 130
				local v = __TS__StringTrim(__TS__StringSlice(line, eq + 1)) -- 131
				if v == "" then -- 131
					goto __continue21 -- 132
				end -- 132
				if k == "modePref" then -- 132
					if v == "auto" or v == "kbm" or v == "touch" or v == "gamepad" then -- 132
						out.modePref = v -- 135
					end -- 135
				elseif k == "aimAssist" then -- 135
					out.aimAssist = readBool(v, out.aimAssist) -- 138
				elseif k == "crouchToggle" then -- 138
					out.crouchToggle = readBool(v, out.crouchToggle) -- 140
				elseif k == "gamepadLayout" or k == "layout" then -- 140
					if v == "xbox" or v == "nintendo" then -- 140
						out.gamepadLayout = v -- 142
					end -- 142
				elseif k == "deadzoneLeft" then -- 142
					local n = __TS__Number(v) -- 144
					if n >= 0.08 and n <= 0.45 then -- 144
						out.deadzoneLeft = n -- 145
					end -- 145
				elseif k == "deadzoneRight" then -- 145
					local n = __TS__Number(v) -- 147
					if n >= 0.08 and n <= 0.45 then -- 147
						out.deadzoneRight = n -- 148
					end -- 148
				elseif k == "touchOpacity" or k == "opacity" then -- 148
					local n = __TS__Number(v) -- 150
					if n >= 0.3 and n <= 1 then -- 150
						out.touchOpacity = n -- 151
					end -- 151
				elseif k == "touchScale" or k == "scale" then -- 151
					local n = __TS__Number(v) -- 153
					if n >= 0.75 and n <= 1.35 then -- 153
						out.touchScale = n -- 154
					end -- 154
				elseif k == "haptics" then -- 154
					out.haptics = readBool(v, out.haptics) -- 156
				elseif k == "masterVol" then -- 156
					local n = __TS__Number(v) -- 158
					if n >= 0 and n <= 1 then -- 158
						out.masterVol = n -- 159
					end -- 159
				elseif k == "bgmVol" then -- 159
					local n = __TS__Number(v) -- 161
					if n >= 0 and n <= 1 then -- 161
						out.bgmVol = n -- 162
					end -- 162
				elseif k == "sfxVol" then -- 162
					local n = __TS__Number(v) -- 164
					if n >= 0 and n <= 1 then -- 164
						out.sfxVol = n -- 165
					end -- 165
				elseif k == "voiceVol" then -- 165
					local n = __TS__Number(v) -- 167
					if n >= 0 and n <= 1 then -- 167
						out.voiceVol = n -- 168
					end -- 168
				elseif k == "fullscreen" then -- 168
					out.fullscreen = readBool(v, out.fullscreen) -- 170
				elseif k == "winWidth" then -- 170
					local n = math.floor(__TS__Number(v) + 0.5) -- 172
					if n >= 640 and n <= 7680 then -- 172
						out.winWidth = n -- 173
					end -- 173
				elseif k == "winHeight" then -- 173
					local n = math.floor(__TS__Number(v) + 0.5) -- 175
					if n >= 360 and n <= 4320 then -- 175
						out.winHeight = n -- 176
					end -- 176
				elseif k == "muted" then -- 176
					out.muted = readBool(v, out.muted) -- 178
				elseif k == "assistHints" then -- 178
					out.assistHints = readBool(v, out.assistHints) -- 180
				elseif k == "aspectMode" then -- 180
					if v == "standard16x9" or v == "fill" then -- 180
						out.aspectMode = v -- 183
						sawAspectMode = true -- 184
					end -- 184
				elseif k == "aspectModeExplicit" then -- 184
					out.aspectModeExplicit = readBool(v, out.aspectModeExplicit) -- 187
					sawAspectModeExplicit = true -- 188
				elseif k == "tutorialPrompted" then -- 188
					out.tutorialPrompted = readBool(v, out.tutorialPrompted) -- 190
				elseif k == "reloadTipSeen" then -- 190
					out.reloadTipSeen = readBool(v, out.reloadTipSeen) -- 192
				elseif k == "craftTipSeen" then -- 192
					out.craftTipSeen = readBool(v, out.craftTipSeen) -- 194
				end -- 194
			end -- 194
			::__continue21:: -- 194
			i = i + 1 -- 125
		end -- 125
	end -- 125
	if sawAspectMode and not sawAspectModeExplicit and out.aspectMode == "fill" then -- 125
		out.aspectModeExplicit = true -- 200
	end -- 200
end -- 120
local function readSettingsText(path) -- 204
	if not Content:exist(path) or Content:isdir(path) then -- 204
		return nil -- 205
	end -- 205
	local raw = Content:load(path) -- 206
	return raw ~= nil and __TS__StringTrim(raw) ~= "" and raw or nil -- 207
end -- 204
function ____exports.loadControlSettings() -- 210
	local out = ____exports.defaultControlSettings() -- 211
	do -- 211
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 211
			local mainPath = resolvePath(____exports.getControlSettingsFile()) -- 213
			local raw = readSettingsText(mainPath) or readSettingsText(mainPath .. ".tmp") -- 214
			if raw ~= nil then -- 214
				applyKvLines(raw, out) -- 216
				return true, out -- 217
			end -- 217
			if customControlsFile == "" then -- 217
				if isPortableLayout() then -- 217
					local legacy = readSettingsText(resolvePath(DEFAULT_CONTROLS_FILE)) -- 221
					if legacy ~= nil then -- 221
						applyKvLines(legacy, out) -- 223
						return true, out -- 224
					end -- 224
				end -- 224
				for ____, file in ipairs({LEGACY_TOUCH_FILE, LEGACY_GAMEPAD_FILE}) do -- 227
					local legacy = readSettingsText(resolvePath(file)) -- 228
					if legacy ~= nil then -- 228
						applyKvLines(legacy, out) -- 229
					end -- 229
				end -- 229
			end -- 229
		end) -- 229
		if ____try and ____hasReturned then -- 229
			return ____returnValue -- 212
		end -- 212
	end -- 212
	return out -- 235
end -- 210
function ____exports.saveControlSettings(s) -- 238
	do -- 238
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 238
			local target = resolvePath(____exports.getControlSettingsFile()) -- 240
			local dir = parentDirOf(target) -- 241
			if dir ~= "" and not Content:exist(dir) then -- 241
				Content:mkdir(dir) -- 243
			end -- 243
			local text = ((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((("modePref=" .. s.modePref) .. "\n") .. "aimAssist=") .. (s.aimAssist and "1" or "0")) .. "\n") .. "crouchToggle=") .. (s.crouchToggle and "1" or "0")) .. "\n") .. "gamepadLayout=") .. s.gamepadLayout) .. "\n") .. "deadzoneLeft=") .. __TS__NumberToFixed(s.deadzoneLeft, 2)) .. "\n") .. "deadzoneRight=") .. __TS__NumberToFixed(s.deadzoneRight, 2)) .. "\n") .. "touchOpacity=") .. __TS__NumberToFixed(s.touchOpacity, 2)) .. "\n") .. "touchScale=") .. __TS__NumberToFixed(s.touchScale, 2)) .. "\n") .. "haptics=") .. (s.haptics and "1" or "0")) .. "\n") .. "masterVol=") .. __TS__NumberToFixed(s.masterVol, 2)) .. "\n") .. "bgmVol=") .. __TS__NumberToFixed(s.bgmVol, 2)) .. "\n") .. "sfxVol=") .. __TS__NumberToFixed(s.sfxVol, 2)) .. "\n") .. "voiceVol=") .. __TS__NumberToFixed(s.voiceVol, 2)) .. "\n") .. "fullscreen=") .. (s.fullscreen and "1" or "0")) .. "\n") .. "winWidth=") .. tostring(math.floor(s.winWidth + 0.5))) .. "\n") .. "winHeight=") .. tostring(math.floor(s.winHeight + 0.5))) .. "\n") .. "muted=") .. (s.muted and "1" or "0")) .. "\n") .. "assistHints=") .. (s.assistHints and "1" or "0")) .. "\n") .. "aspectMode=") .. s.aspectMode) .. "\n") .. "aspectModeExplicit=") .. (s.aspectModeExplicit and "1" or "0")) .. "\n") .. "tutorialPrompted=") .. (s.tutorialPrompted and "1" or "0")) .. "\n") .. "reloadTipSeen=") .. (s.reloadTipSeen and "1" or "0")) .. "\n") .. "craftTipSeen=") .. (s.craftTipSeen and "1" or "0")) .. "\n" -- 245
			local tmp = target .. ".tmp" -- 269
			if Content:isdir(tmp) or Content:isdir(target) then -- 269
				return true -- 270
			end -- 270
			if Content:exist(tmp) and readSettingsText(target) == nil then -- 270
				local previous = readSettingsText(tmp) -- 273
				if previous ~= nil and (not Content:copy(tmp, target) or Content:load(target) ~= previous) then -- 273
					return true -- 274
				end -- 274
			end -- 274
			if not Content:save(tmp, text) then -- 274
				return true -- 276
			end -- 276
			local readBack = Content:load(tmp) -- 277
			if readBack ~= nil and table.concat( -- 277
				__TS__StringSplit(readBack, "\r\n"), -- 278
				"\n" -- 278
			) == text then -- 278
				Content:move(tmp, target) -- 279
			end -- 279
		end) -- 279
		if ____try and ____hasReturned then -- 279
			return ____returnValue -- 239
		end -- 239
	end -- 239
end -- 238
function ____exports.nextPrefInList(cur, list, delta) -- 286
	if delta == nil then -- 286
		delta = 1 -- 286
	end -- 286
	if #list == 0 then -- 286
		return "auto" -- 287
	end -- 287
	local idx = __TS__ArrayIndexOf(list, cur) -- 288
	local base = idx >= 0 and idx or 0 -- 289
	local len = #list -- 290
	return list[(base + delta + len) % len + 1] -- 291
end -- 286
function ____exports.nextModePref(cur, delta) -- 294
	if delta == nil then -- 294
		delta = 1 -- 294
	end -- 294
	return ____exports.nextPrefInList(cur, ____exports.MODE_PREF_ORDER, delta) -- 295
end -- 294
function ____exports.nextStepValue(cur, steps, delta) -- 298
	if delta == nil then -- 298
		delta = 1 -- 298
	end -- 298
	local bestIdx = 0 -- 299
	local bestDist = 999 -- 300
	local i = 0 -- 301
	do -- 301
		i = 0 -- 302
		while i < #steps do -- 302
			local d = math.abs(steps[i + 1] - cur) -- 303
			if d < bestDist then -- 303
				bestDist = d -- 305
				bestIdx = i -- 306
			end -- 306
			i = i + 1 -- 302
		end -- 302
	end -- 302
	local len = #steps -- 309
	return steps[(bestIdx + delta + len) % len + 1] -- 310
end -- 298
function ____exports.modePrefLabelOf(pref) -- 313
	if pref == "kbm" then -- 313
		return "键鼠" -- 314
	end -- 314
	if pref == "touch" then -- 314
		return "触屏" -- 315
	end -- 315
	if pref == "gamepad" then -- 315
		return "手柄" -- 316
	end -- 316
	return "自动" -- 317
end -- 313
function ____exports.modeLockLabelOf(pref) -- 320
	return pref == "auto" and "关（自动切换）" or "开（已锁定）" -- 321
end -- 320
function ____exports.modePauseBadgeOf(pref) -- 324
	return pref == "auto" and "自动" or "锁定" .. ____exports.modePrefLabelOf(pref) -- 325
end -- 324
function ____exports.inputModeLabelOf(mode) -- 328
	if mode == "touch" then -- 328
		return "触屏" -- 329
	end -- 329
	if mode == "gamepad" then -- 329
		return "手柄" -- 330
	end -- 330
	return "键鼠" -- 331
end -- 328
function ____exports.layoutLabelOf(layout) -- 334
	return layout == "nintendo" and "日系 B确认" or "标准 A确认" -- 335
end -- 334
function ____exports.aspectModeLabelOf(mode) -- 338
	return mode == "fill" and "铺满全屏" or "标准 16:9" -- 339
end -- 338
function ____exports.opacityLabelOf(opacity) -- 342
	if opacity <= 0.62 then -- 342
		return "轻" -- 343
	end -- 343
	if opacity >= 0.88 then -- 343
		return "浓" -- 344
	end -- 344
	return "中" -- 345
end -- 342
function ____exports.scaleLabelOf(scale) -- 348
	if scale <= 0.93 then -- 348
		return "小" -- 349
	end -- 349
	if scale >= 1.07 then -- 349
		return "大" -- 350
	end -- 350
	return "中" -- 351
end -- 348
function ____exports.volumeLabelOf(vol) -- 354
	local pct = math.floor(math.max( -- 355
		0, -- 355
		math.min(1, vol) -- 355
	) * 100 + 0.5) -- 355
	return pct <= 0 and "静音" or tostring(pct) .. "%" -- 356
end -- 354
--- 手柄摇杆死区档位（仅左摇杆可调，右摇杆自动取左摇杆 -0.04，用于掌机漂移手柄自救）。
____exports.DEADZONE_STEPS = { -- 360
	0.1, -- 360
	0.14, -- 360
	0.18, -- 360
	0.22, -- 360
	0.28 -- 360
} -- 360
function ____exports.deadzoneLabelOf(value) -- 362
	local pct = math.floor(math.max( -- 363
		0, -- 363
		math.min(0.45, value) -- 363
	) * 100 + 0.5) -- 363
	if pct >= 26 then -- 363
		return tostring(pct) .. "% · 大" -- 364
	end -- 364
	if pct <= 12 then -- 364
		return tostring(pct) .. "% · 小" -- 365
	end -- 365
	return tostring(pct) .. "% · 标准" -- 366
end -- 362
function ____exports.nextClampedStepValue(cur, steps, delta) -- 369
	if delta == nil then -- 369
		delta = 1 -- 369
	end -- 369
	local bestIdx = 0 -- 370
	local bestDist = 999 -- 371
	local i = 0 -- 372
	do -- 372
		i = 0 -- 373
		while i < #steps do -- 373
			local d = math.abs(steps[i + 1] - cur) -- 374
			if d < bestDist then -- 374
				bestDist = d -- 376
				bestIdx = i -- 377
			end -- 377
			i = i + 1 -- 373
		end -- 373
	end -- 373
	local clamped = math.max( -- 380
		0, -- 380
		math.min(#steps - 1, bestIdx + delta) -- 380
	) -- 380
	return steps[clamped + 1] -- 381
end -- 369
function ____exports.applyVolumeSetting(rowId, delta, s, wrap) -- 384
	if wrap == nil then -- 384
		wrap = false -- 388
	end -- 388
	local stepFn = wrap and ____exports.nextStepValue or ____exports.nextClampedStepValue -- 390
	if rowId == "masterVol" then -- 390
		s.masterVol = stepFn(s.masterVol, VOLUME_STEPS, delta) -- 392
		____exports.saveControlSettings(s) -- 393
		return true -- 394
	end -- 394
	if rowId == "bgmVol" then -- 394
		s.bgmVol = stepFn(s.bgmVol, VOLUME_STEPS, delta) -- 397
		____exports.saveControlSettings(s) -- 398
		return true -- 399
	end -- 399
	if rowId == "sfxVol" then -- 399
		s.sfxVol = stepFn(s.sfxVol, VOLUME_STEPS, delta) -- 402
		____exports.saveControlSettings(s) -- 403
		return true -- 404
	end -- 404
	if rowId == "voiceVol" then -- 404
		s.voiceVol = stepFn(s.voiceVol, VOLUME_STEPS, delta) -- 407
		____exports.saveControlSettings(s) -- 408
		return true -- 409
	end -- 409
	return false -- 411
end -- 384
function ____exports.volumeSettingText(rowId, s) -- 414
	if rowId == "masterVol" then -- 414
		return ____exports.volumeLabelOf(s.masterVol) -- 415
	end -- 415
	if rowId == "bgmVol" then -- 415
		return ____exports.volumeLabelOf(s.bgmVol) -- 416
	end -- 416
	if rowId == "sfxVol" then -- 416
		return ____exports.volumeLabelOf(s.sfxVol) -- 417
	end -- 417
	if rowId == "voiceVol" then -- 417
		return ____exports.volumeLabelOf(s.voiceVol) -- 418
	end -- 418
	return "" -- 419
end -- 414
return ____exports -- 414