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
	local i = 0 -- 122
	do -- 122
		i = 0 -- 123
		while i < #lines do -- 123
			do -- 123
				local line = __TS__StringTrim(lines[i + 1]) -- 124
				if line == "" or string.sub(line, 1, 1) == "#" or string.sub(line, 1, 1) == ";" then -- 124
					goto __continue21 -- 125
				end -- 125
				local eq = (string.find(line, "=", nil, true) or 0) - 1 -- 126
				if eq <= 0 then -- 126
					goto __continue21 -- 127
				end -- 127
				local k = __TS__StringTrim(__TS__StringSlice(line, 0, eq)) -- 128
				local v = __TS__StringTrim(__TS__StringSlice(line, eq + 1)) -- 129
				if v == "" then -- 129
					goto __continue21 -- 130
				end -- 130
				if k == "modePref" then -- 130
					if v == "auto" or v == "kbm" or v == "touch" or v == "gamepad" then -- 130
						out.modePref = v -- 133
					end -- 133
				elseif k == "aimAssist" then -- 133
					out.aimAssist = readBool(v, out.aimAssist) -- 136
				elseif k == "crouchToggle" then -- 136
					out.crouchToggle = readBool(v, out.crouchToggle) -- 138
				elseif k == "gamepadLayout" or k == "layout" then -- 138
					if v == "xbox" or v == "nintendo" then -- 138
						out.gamepadLayout = v -- 140
					end -- 140
				elseif k == "deadzoneLeft" then -- 140
					local n = __TS__Number(v) -- 142
					if n >= 0.08 and n <= 0.45 then -- 142
						out.deadzoneLeft = n -- 143
					end -- 143
				elseif k == "deadzoneRight" then -- 143
					local n = __TS__Number(v) -- 145
					if n >= 0.08 and n <= 0.45 then -- 145
						out.deadzoneRight = n -- 146
					end -- 146
				elseif k == "touchOpacity" or k == "opacity" then -- 146
					local n = __TS__Number(v) -- 148
					if n >= 0.3 and n <= 1 then -- 148
						out.touchOpacity = n -- 149
					end -- 149
				elseif k == "touchScale" or k == "scale" then -- 149
					local n = __TS__Number(v) -- 151
					if n >= 0.75 and n <= 1.35 then -- 151
						out.touchScale = n -- 152
					end -- 152
				elseif k == "haptics" then -- 152
					out.haptics = readBool(v, out.haptics) -- 154
				elseif k == "masterVol" then -- 154
					local n = __TS__Number(v) -- 156
					if n >= 0 and n <= 1 then -- 156
						out.masterVol = n -- 157
					end -- 157
				elseif k == "bgmVol" then -- 157
					local n = __TS__Number(v) -- 159
					if n >= 0 and n <= 1 then -- 159
						out.bgmVol = n -- 160
					end -- 160
				elseif k == "sfxVol" then -- 160
					local n = __TS__Number(v) -- 162
					if n >= 0 and n <= 1 then -- 162
						out.sfxVol = n -- 163
					end -- 163
				elseif k == "voiceVol" then -- 163
					local n = __TS__Number(v) -- 165
					if n >= 0 and n <= 1 then -- 165
						out.voiceVol = n -- 166
					end -- 166
				elseif k == "fullscreen" then -- 166
					out.fullscreen = readBool(v, out.fullscreen) -- 168
				elseif k == "winWidth" then -- 168
					local n = math.floor(__TS__Number(v) + 0.5) -- 170
					if n >= 640 and n <= 7680 then -- 170
						out.winWidth = n -- 171
					end -- 171
				elseif k == "winHeight" then -- 171
					local n = math.floor(__TS__Number(v) + 0.5) -- 173
					if n >= 360 and n <= 4320 then -- 173
						out.winHeight = n -- 174
					end -- 174
				elseif k == "muted" then -- 174
					out.muted = readBool(v, out.muted) -- 176
				elseif k == "assistHints" then -- 176
					out.assistHints = readBool(v, out.assistHints) -- 178
				elseif k == "aspectMode" then -- 178
					if v == "standard16x9" or v == "fill" then -- 178
						out.aspectMode = v -- 180
					end -- 180
				elseif k == "aspectModeExplicit" then -- 180
					out.aspectModeExplicit = readBool(v, out.aspectModeExplicit) -- 182
				elseif k == "tutorialPrompted" then -- 182
					out.tutorialPrompted = readBool(v, out.tutorialPrompted) -- 184
				elseif k == "reloadTipSeen" then -- 184
					out.reloadTipSeen = readBool(v, out.reloadTipSeen) -- 186
				elseif k == "craftTipSeen" then -- 186
					out.craftTipSeen = readBool(v, out.craftTipSeen) -- 188
				end -- 188
			end -- 188
			::__continue21:: -- 188
			i = i + 1 -- 123
		end -- 123
	end -- 123
end -- 120
local function readSettingsText(path) -- 193
	if not Content:exist(path) or Content:isdir(path) then -- 193
		return nil -- 194
	end -- 194
	local raw = Content:load(path) -- 195
	return raw ~= nil and __TS__StringTrim(raw) ~= "" and raw or nil -- 196
end -- 193
function ____exports.loadControlSettings() -- 199
	local out = ____exports.defaultControlSettings() -- 200
	do -- 200
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 200
			local mainPath = resolvePath(____exports.getControlSettingsFile()) -- 202
			local raw = readSettingsText(mainPath) or readSettingsText(mainPath .. ".tmp") -- 203
			if raw ~= nil then -- 203
				applyKvLines(raw, out) -- 205
				return true, out -- 206
			end -- 206
			if customControlsFile == "" then -- 206
				if isPortableLayout() then -- 206
					local legacy = readSettingsText(resolvePath(DEFAULT_CONTROLS_FILE)) -- 210
					if legacy ~= nil then -- 210
						applyKvLines(legacy, out) -- 212
						return true, out -- 213
					end -- 213
				end -- 213
				for ____, file in ipairs({LEGACY_TOUCH_FILE, LEGACY_GAMEPAD_FILE}) do -- 216
					local legacy = readSettingsText(resolvePath(file)) -- 217
					if legacy ~= nil then -- 217
						applyKvLines(legacy, out) -- 218
					end -- 218
				end -- 218
			end -- 218
		end) -- 218
		if ____try and ____hasReturned then -- 218
			return ____returnValue -- 201
		end -- 201
	end -- 201
	return out -- 224
end -- 199
function ____exports.saveControlSettings(s) -- 227
	do -- 227
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 227
			local target = resolvePath(____exports.getControlSettingsFile()) -- 229
			local dir = parentDirOf(target) -- 230
			if dir ~= "" and not Content:exist(dir) then -- 230
				Content:mkdir(dir) -- 232
			end -- 232
			local text = ((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((("modePref=" .. s.modePref) .. "\n") .. "aimAssist=") .. (s.aimAssist and "1" or "0")) .. "\n") .. "crouchToggle=") .. (s.crouchToggle and "1" or "0")) .. "\n") .. "gamepadLayout=") .. s.gamepadLayout) .. "\n") .. "deadzoneLeft=") .. __TS__NumberToFixed(s.deadzoneLeft, 2)) .. "\n") .. "deadzoneRight=") .. __TS__NumberToFixed(s.deadzoneRight, 2)) .. "\n") .. "touchOpacity=") .. __TS__NumberToFixed(s.touchOpacity, 2)) .. "\n") .. "touchScale=") .. __TS__NumberToFixed(s.touchScale, 2)) .. "\n") .. "haptics=") .. (s.haptics and "1" or "0")) .. "\n") .. "masterVol=") .. __TS__NumberToFixed(s.masterVol, 2)) .. "\n") .. "bgmVol=") .. __TS__NumberToFixed(s.bgmVol, 2)) .. "\n") .. "sfxVol=") .. __TS__NumberToFixed(s.sfxVol, 2)) .. "\n") .. "voiceVol=") .. __TS__NumberToFixed(s.voiceVol, 2)) .. "\n") .. "fullscreen=") .. (s.fullscreen and "1" or "0")) .. "\n") .. "winWidth=") .. tostring(math.floor(s.winWidth + 0.5))) .. "\n") .. "winHeight=") .. tostring(math.floor(s.winHeight + 0.5))) .. "\n") .. "muted=") .. (s.muted and "1" or "0")) .. "\n") .. "assistHints=") .. (s.assistHints and "1" or "0")) .. "\n") .. "aspectMode=") .. s.aspectMode) .. "\n") .. "aspectModeExplicit=") .. (s.aspectModeExplicit and "1" or "0")) .. "\n") .. "tutorialPrompted=") .. (s.tutorialPrompted and "1" or "0")) .. "\n") .. "reloadTipSeen=") .. (s.reloadTipSeen and "1" or "0")) .. "\n") .. "craftTipSeen=") .. (s.craftTipSeen and "1" or "0")) .. "\n" -- 234
			local tmp = target .. ".tmp" -- 258
			if Content:isdir(tmp) or Content:isdir(target) then -- 258
				return true -- 259
			end -- 259
			if Content:exist(tmp) and readSettingsText(target) == nil then -- 259
				local previous = readSettingsText(tmp) -- 262
				if previous ~= nil and (not Content:copy(tmp, target) or Content:load(target) ~= previous) then -- 262
					return true -- 263
				end -- 263
			end -- 263
			if not Content:save(tmp, text) then -- 263
				return true -- 265
			end -- 265
			local readBack = Content:load(tmp) -- 266
			if readBack ~= nil and table.concat( -- 266
				__TS__StringSplit(readBack, "\r\n"), -- 267
				"\n" -- 267
			) == text then -- 267
				Content:move(tmp, target) -- 268
			end -- 268
		end) -- 268
		if ____try and ____hasReturned then -- 268
			return ____returnValue -- 228
		end -- 228
	end -- 228
end -- 227
function ____exports.nextPrefInList(cur, list, delta) -- 275
	if delta == nil then -- 275
		delta = 1 -- 275
	end -- 275
	if #list == 0 then -- 275
		return "auto" -- 276
	end -- 276
	local idx = __TS__ArrayIndexOf(list, cur) -- 277
	local base = idx >= 0 and idx or 0 -- 278
	local len = #list -- 279
	return list[(base + delta + len) % len + 1] -- 280
end -- 275
function ____exports.nextModePref(cur, delta) -- 283
	if delta == nil then -- 283
		delta = 1 -- 283
	end -- 283
	return ____exports.nextPrefInList(cur, ____exports.MODE_PREF_ORDER, delta) -- 284
end -- 283
function ____exports.nextStepValue(cur, steps, delta) -- 287
	if delta == nil then -- 287
		delta = 1 -- 287
	end -- 287
	local bestIdx = 0 -- 288
	local bestDist = 999 -- 289
	local i = 0 -- 290
	do -- 290
		i = 0 -- 291
		while i < #steps do -- 291
			local d = math.abs(steps[i + 1] - cur) -- 292
			if d < bestDist then -- 292
				bestDist = d -- 294
				bestIdx = i -- 295
			end -- 295
			i = i + 1 -- 291
		end -- 291
	end -- 291
	local len = #steps -- 298
	return steps[(bestIdx + delta + len) % len + 1] -- 299
end -- 287
function ____exports.modePrefLabelOf(pref) -- 302
	if pref == "kbm" then -- 302
		return "键鼠" -- 303
	end -- 303
	if pref == "touch" then -- 303
		return "触屏" -- 304
	end -- 304
	if pref == "gamepad" then -- 304
		return "手柄" -- 305
	end -- 305
	return "自动" -- 306
end -- 302
function ____exports.modeLockLabelOf(pref) -- 309
	return pref == "auto" and "关（自动切换）" or "开（已锁定）" -- 310
end -- 309
function ____exports.modePauseBadgeOf(pref) -- 313
	return pref == "auto" and "自动" or "锁定" .. ____exports.modePrefLabelOf(pref) -- 314
end -- 313
function ____exports.inputModeLabelOf(mode) -- 317
	if mode == "touch" then -- 317
		return "触屏" -- 318
	end -- 318
	if mode == "gamepad" then -- 318
		return "手柄" -- 319
	end -- 319
	return "键鼠" -- 320
end -- 317
function ____exports.layoutLabelOf(layout) -- 323
	return layout == "nintendo" and "日系 B确认" or "标准 A确认" -- 324
end -- 323
function ____exports.aspectModeLabelOf(mode) -- 327
	return mode == "fill" and "铺满全屏" or "标准 16:9" -- 328
end -- 327
function ____exports.opacityLabelOf(opacity) -- 331
	if opacity <= 0.62 then -- 331
		return "轻" -- 332
	end -- 332
	if opacity >= 0.88 then -- 332
		return "浓" -- 333
	end -- 333
	return "中" -- 334
end -- 331
function ____exports.scaleLabelOf(scale) -- 337
	if scale <= 0.93 then -- 337
		return "小" -- 338
	end -- 338
	if scale >= 1.07 then -- 338
		return "大" -- 339
	end -- 339
	return "中" -- 340
end -- 337
function ____exports.volumeLabelOf(vol) -- 343
	local pct = math.floor(math.max( -- 344
		0, -- 344
		math.min(1, vol) -- 344
	) * 100 + 0.5) -- 344
	return pct <= 0 and "静音" or tostring(pct) .. "%" -- 345
end -- 343
--- 手柄摇杆死区档位（仅左摇杆可调，右摇杆自动取左摇杆 -0.04，用于掌机漂移手柄自救）。
____exports.DEADZONE_STEPS = { -- 349
	0.1, -- 349
	0.14, -- 349
	0.18, -- 349
	0.22, -- 349
	0.28 -- 349
} -- 349
function ____exports.deadzoneLabelOf(value) -- 351
	local pct = math.floor(math.max( -- 352
		0, -- 352
		math.min(0.45, value) -- 352
	) * 100 + 0.5) -- 352
	if pct >= 26 then -- 352
		return tostring(pct) .. "% · 大" -- 353
	end -- 353
	if pct <= 12 then -- 353
		return tostring(pct) .. "% · 小" -- 354
	end -- 354
	return tostring(pct) .. "% · 标准" -- 355
end -- 351
function ____exports.nextClampedStepValue(cur, steps, delta) -- 358
	if delta == nil then -- 358
		delta = 1 -- 358
	end -- 358
	local bestIdx = 0 -- 359
	local bestDist = 999 -- 360
	local i = 0 -- 361
	do -- 361
		i = 0 -- 362
		while i < #steps do -- 362
			local d = math.abs(steps[i + 1] - cur) -- 363
			if d < bestDist then -- 363
				bestDist = d -- 365
				bestIdx = i -- 366
			end -- 366
			i = i + 1 -- 362
		end -- 362
	end -- 362
	local clamped = math.max( -- 369
		0, -- 369
		math.min(#steps - 1, bestIdx + delta) -- 369
	) -- 369
	return steps[clamped + 1] -- 370
end -- 358
function ____exports.applyVolumeSetting(rowId, delta, s, wrap) -- 373
	if wrap == nil then -- 373
		wrap = false -- 377
	end -- 377
	local stepFn = wrap and ____exports.nextStepValue or ____exports.nextClampedStepValue -- 379
	if rowId == "masterVol" then -- 379
		s.masterVol = stepFn(s.masterVol, VOLUME_STEPS, delta) -- 381
		____exports.saveControlSettings(s) -- 382
		return true -- 383
	end -- 383
	if rowId == "bgmVol" then -- 383
		s.bgmVol = stepFn(s.bgmVol, VOLUME_STEPS, delta) -- 386
		____exports.saveControlSettings(s) -- 387
		return true -- 388
	end -- 388
	if rowId == "sfxVol" then -- 388
		s.sfxVol = stepFn(s.sfxVol, VOLUME_STEPS, delta) -- 391
		____exports.saveControlSettings(s) -- 392
		return true -- 393
	end -- 393
	if rowId == "voiceVol" then -- 393
		s.voiceVol = stepFn(s.voiceVol, VOLUME_STEPS, delta) -- 396
		____exports.saveControlSettings(s) -- 397
		return true -- 398
	end -- 398
	return false -- 400
end -- 373
function ____exports.volumeSettingText(rowId, s) -- 403
	if rowId == "masterVol" then -- 403
		return ____exports.volumeLabelOf(s.masterVol) -- 404
	end -- 404
	if rowId == "bgmVol" then -- 404
		return ____exports.volumeLabelOf(s.bgmVol) -- 405
	end -- 405
	if rowId == "sfxVol" then -- 405
		return ____exports.volumeLabelOf(s.sfxVol) -- 406
	end -- 406
	if rowId == "voiceVol" then -- 406
		return ____exports.volumeLabelOf(s.voiceVol) -- 407
	end -- 407
	return "" -- 408
end -- 403
return ____exports -- 403
