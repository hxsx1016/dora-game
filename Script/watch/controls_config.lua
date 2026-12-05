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
____exports.TOUCH_OPACITY_STEPS = TOUCH_OPACITY_STEPS -- 26
____exports.TOUCH_SCALE_STEPS = TOUCH_SCALE_STEPS -- 27
____exports.VOLUME_STEPS = VOLUME_STEPS -- 28
____exports.MODE_PREF_ORDER = {"auto", "kbm", "touch", "gamepad"} -- 31
____exports.ANDROID_MODE_PREF_ORDER = {"auto", "touch", "kbm", "gamepad"} -- 32
--- 旧版设置路径（只读兼容；新档统一写 settings.ini）。
local DEFAULT_CONTROLS_FILE = "watch-save/controls.txt" -- 35
local SETTINGS_FILE = "settings.ini" -- 36
local LEGACY_TOUCH_FILE = "watch-save/touch.txt" -- 37
local LEGACY_GAMEPAD_FILE = "watch-save/gamepad.txt" -- 38
local customControlsFile = "" -- 40
function ____exports.setControlSettingsFile(path) -- 42
	customControlsFile = path -- 43
end -- 42
function ____exports.getControlSettingsFile() -- 46
	if customControlsFile ~= "" then -- 46
		return customControlsFile -- 48
	end -- 48
	return SETTINGS_FILE -- 50
end -- 46
local function isAbsolutePath(p) -- 53
	if #p == 0 then -- 53
		return false -- 54
	end -- 54
	if string.sub(p, 1, 1) == "/" or string.sub(p, 1, 1) == "\\" then -- 54
		return true -- 55
	end -- 55
	return #p >= 2 and string.sub(p, 2, 2) == ":" -- 56
end -- 53
local function resolvePath(rel) -- 59
	if isAbsolutePath(rel) then -- 59
		return rel -- 61
	end -- 61
	local base = Content.writablePath -- 63
	local sep = (string.find(base, "\\", nil, true) or 0) - 1 >= 0 and (string.find(base, "/", nil, true) or 0) - 1 < 0 and "\\" or "/" -- 64
	local normRel = sep == "\\" and table.concat( -- 65
		__TS__StringSplit(rel, "/"), -- 65
		"\\" -- 65
	) or rel -- 65
	local trimmed = (__TS__StringEndsWith(base, "/") or __TS__StringEndsWith(base, "\\")) and string.sub(base, 1, -2) or base -- 66
	return (trimmed .. sep) .. normRel -- 67
end -- 59
local function parentDirOf(p) -- 70
	local i = #p - 1 -- 71
	do -- 71
		while i >= 0 do -- 71
			local ch = __TS__StringCharAt(p, i) -- 73
			if ch == "/" or ch == "\\" then -- 73
				return __TS__StringSlice(p, 0, i) -- 75
			end -- 75
			i = i - 1 -- 72
		end -- 72
	end -- 72
	return "" -- 78
end -- 70
function ____exports.defaultControlSettings() -- 81
	return { -- 82
		modePref = "auto", -- 83
		aimAssist = true, -- 84
		crouchToggle = false, -- 85
		gamepadLayout = "xbox", -- 86
		deadzoneLeft = 0.22, -- 87
		deadzoneRight = 0.18, -- 88
		touchOpacity = 0.78, -- 89
		touchScale = 1, -- 90
		haptics = true, -- 91
		masterVol = 1, -- 92
		bgmVol = 0.8, -- 93
		sfxVol = 0.9, -- 94
		voiceVol = 1, -- 95
		fullscreen = false, -- 96
		winWidth = 0, -- 97
		winHeight = 0, -- 98
		muted = false, -- 99
		assistHints = true, -- 100
		aspectMode = "standard16x9", -- 101
		tutorialPrompted = false, -- 102
		reloadTipSeen = false, -- 103
		craftTipSeen = false -- 104
	} -- 104
end -- 81
local function readBool(value, fallback) -- 108
	if value == "1" or value == "true" then -- 108
		return true -- 109
	end -- 109
	if value == "0" or value == "false" then -- 109
		return false -- 110
	end -- 110
	return fallback -- 111
end -- 108
local function applyKvLines(raw, out) -- 114
	local lines = __TS__StringSplit(raw, "\n") -- 115
	local i = 0 -- 116
	do -- 116
		i = 0 -- 117
		while i < #lines do -- 117
			do -- 117
				local line = __TS__StringTrim(lines[i + 1]) -- 118
				if line == "" or string.sub(line, 1, 1) == "#" or string.sub(line, 1, 1) == ";" then -- 118
					goto __continue20 -- 119
				end -- 119
				local eq = (string.find(line, "=", nil, true) or 0) - 1 -- 120
				if eq <= 0 then -- 120
					goto __continue20 -- 121
				end -- 121
				local k = __TS__StringTrim(__TS__StringSlice(line, 0, eq)) -- 122
				local v = __TS__StringTrim(__TS__StringSlice(line, eq + 1)) -- 123
				if v == "" then -- 123
					goto __continue20 -- 124
				end -- 124
				if k == "modePref" then -- 124
					if v == "auto" or v == "kbm" or v == "touch" or v == "gamepad" then -- 124
						out.modePref = v -- 127
					end -- 127
				elseif k == "aimAssist" then -- 127
					out.aimAssist = readBool(v, out.aimAssist) -- 130
				elseif k == "crouchToggle" then -- 130
					out.crouchToggle = readBool(v, out.crouchToggle) -- 132
				elseif k == "gamepadLayout" or k == "layout" then -- 132
					if v == "xbox" or v == "nintendo" then -- 132
						out.gamepadLayout = v -- 134
					end -- 134
				elseif k == "deadzoneLeft" then -- 134
					local n = __TS__Number(v) -- 136
					if n >= 0.08 and n <= 0.45 then -- 136
						out.deadzoneLeft = n -- 137
					end -- 137
				elseif k == "deadzoneRight" then -- 137
					local n = __TS__Number(v) -- 139
					if n >= 0.08 and n <= 0.45 then -- 139
						out.deadzoneRight = n -- 140
					end -- 140
				elseif k == "touchOpacity" or k == "opacity" then -- 140
					local n = __TS__Number(v) -- 142
					if n >= 0.3 and n <= 1 then -- 142
						out.touchOpacity = n -- 143
					end -- 143
				elseif k == "touchScale" or k == "scale" then -- 143
					local n = __TS__Number(v) -- 145
					if n >= 0.75 and n <= 1.35 then -- 145
						out.touchScale = n -- 146
					end -- 146
				elseif k == "haptics" then -- 146
					out.haptics = readBool(v, out.haptics) -- 148
				elseif k == "masterVol" then -- 148
					local n = __TS__Number(v) -- 150
					if n >= 0 and n <= 1 then -- 150
						out.masterVol = n -- 151
					end -- 151
				elseif k == "bgmVol" then -- 151
					local n = __TS__Number(v) -- 153
					if n >= 0 and n <= 1 then -- 153
						out.bgmVol = n -- 154
					end -- 154
				elseif k == "sfxVol" then -- 154
					local n = __TS__Number(v) -- 156
					if n >= 0 and n <= 1 then -- 156
						out.sfxVol = n -- 157
					end -- 157
				elseif k == "voiceVol" then -- 157
					local n = __TS__Number(v) -- 159
					if n >= 0 and n <= 1 then -- 159
						out.voiceVol = n -- 160
					end -- 160
				elseif k == "fullscreen" then -- 160
					out.fullscreen = readBool(v, out.fullscreen) -- 162
				elseif k == "winWidth" then -- 162
					local n = math.floor(__TS__Number(v) + 0.5) -- 164
					if n >= 640 and n <= 7680 then -- 164
						out.winWidth = n -- 165
					end -- 165
				elseif k == "winHeight" then -- 165
					local n = math.floor(__TS__Number(v) + 0.5) -- 167
					if n >= 360 and n <= 4320 then -- 167
						out.winHeight = n -- 168
					end -- 168
				elseif k == "muted" then -- 168
					out.muted = readBool(v, out.muted) -- 170
				elseif k == "assistHints" then -- 170
					out.assistHints = readBool(v, out.assistHints) -- 172
				elseif k == "aspectMode" then -- 172
					if v == "standard16x9" or v == "fill" then -- 172
						out.aspectMode = v -- 174
					end -- 174
				elseif k == "tutorialPrompted" then -- 174
					out.tutorialPrompted = readBool(v, out.tutorialPrompted) -- 176
				elseif k == "reloadTipSeen" then -- 176
					out.reloadTipSeen = readBool(v, out.reloadTipSeen) -- 178
				elseif k == "craftTipSeen" then -- 178
					out.craftTipSeen = readBool(v, out.craftTipSeen) -- 180
				end -- 180
			end -- 180
			::__continue20:: -- 180
			i = i + 1 -- 117
		end -- 117
	end -- 117
end -- 114
local function readSettingsText(path) -- 185
	if not Content:exist(path) or Content:isdir(path) then -- 185
		return nil -- 186
	end -- 186
	local raw = Content:load(path) -- 187
	return raw ~= nil and __TS__StringTrim(raw) ~= "" and raw or nil -- 188
end -- 185
function ____exports.loadControlSettings() -- 191
	local out = ____exports.defaultControlSettings() -- 192
	do -- 192
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 192
			local mainPath = resolvePath(____exports.getControlSettingsFile()) -- 194
			local raw = readSettingsText(mainPath) or readSettingsText(mainPath .. ".tmp") -- 195
			if raw ~= nil then -- 195
				applyKvLines(raw, out) -- 197
				return true, out -- 198
			end -- 198
			if customControlsFile == "" then -- 198
				local legacy = readSettingsText(resolvePath(DEFAULT_CONTROLS_FILE)) -- 202
				if legacy ~= nil then -- 202
					applyKvLines(legacy, out) -- 204
					return true, out -- 205
				end -- 205
				for ____, file in ipairs({LEGACY_TOUCH_FILE, LEGACY_GAMEPAD_FILE}) do -- 207
					local legacy = readSettingsText(resolvePath(file)) -- 208
					if legacy ~= nil then -- 208
						applyKvLines(legacy, out) -- 209
					end -- 209
				end -- 209
			end -- 209
		end) -- 209
		if ____try and ____hasReturned then -- 209
			return ____returnValue -- 193
		end -- 193
	end -- 193
	return out -- 215
end -- 191
function ____exports.saveControlSettings(s) -- 218
	do -- 218
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 218
			local target = resolvePath(____exports.getControlSettingsFile()) -- 220
			local dir = parentDirOf(target) -- 221
			if dir ~= "" and not Content:exist(dir) then -- 221
				Content:mkdir(dir) -- 223
			end -- 223
			local text = (((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((("modePref=" .. s.modePref) .. "\n") .. "aimAssist=") .. (s.aimAssist and "1" or "0")) .. "\n") .. "crouchToggle=") .. (s.crouchToggle and "1" or "0")) .. "\n") .. "gamepadLayout=") .. s.gamepadLayout) .. "\n") .. "deadzoneLeft=") .. __TS__NumberToFixed(s.deadzoneLeft, 2)) .. "\n") .. "deadzoneRight=") .. __TS__NumberToFixed(s.deadzoneRight, 2)) .. "\n") .. "touchOpacity=") .. __TS__NumberToFixed(s.touchOpacity, 2)) .. "\n") .. "touchScale=") .. __TS__NumberToFixed(s.touchScale, 2)) .. "\n") .. "haptics=") .. (s.haptics and "1" or "0")) .. "\n") .. "masterVol=") .. __TS__NumberToFixed(s.masterVol, 2)) .. "\n") .. "bgmVol=") .. __TS__NumberToFixed(s.bgmVol, 2)) .. "\n") .. "sfxVol=") .. __TS__NumberToFixed(s.sfxVol, 2)) .. "\n") .. "voiceVol=") .. __TS__NumberToFixed(s.voiceVol, 2)) .. "\n") .. "fullscreen=") .. (s.fullscreen and "1" or "0")) .. "\n") .. "winWidth=") .. tostring(math.floor(s.winWidth + 0.5))) .. "\n") .. "winHeight=") .. tostring(math.floor(s.winHeight + 0.5))) .. "\n") .. "muted=") .. (s.muted and "1" or "0")) .. "\n") .. "assistHints=") .. (s.assistHints and "1" or "0")) .. "\n") .. "aspectMode=") .. s.aspectMode) .. "\n") .. "tutorialPrompted=") .. (s.tutorialPrompted and "1" or "0")) .. "\n") .. "reloadTipSeen=") .. (s.reloadTipSeen and "1" or "0")) .. "\n") .. "craftTipSeen=") .. (s.craftTipSeen and "1" or "0")) .. "\n" -- 225
			local tmp = target .. ".tmp" -- 248
			if Content:isdir(tmp) or Content:isdir(target) then -- 248
				return true -- 249
			end -- 249
			if Content:exist(tmp) and readSettingsText(target) == nil then -- 249
				local previous = readSettingsText(tmp) -- 252
				if previous ~= nil and (not Content:copy(tmp, target) or Content:load(target) ~= previous) then -- 252
					return true -- 253
				end -- 253
			end -- 253
			if not Content:save(tmp, text) then -- 253
				return true -- 255
			end -- 255
			local readBack = Content:load(tmp) -- 256
			if readBack ~= nil and table.concat( -- 256
				__TS__StringSplit(readBack, "\r\n"), -- 257
				"\n" -- 257
			) == text then -- 257
				Content:move(tmp, target) -- 258
			end -- 258
		end) -- 258
		if ____try and ____hasReturned then -- 258
			return ____returnValue -- 219
		end -- 219
	end -- 219
end -- 218
function ____exports.nextPrefInList(cur, list, delta) -- 265
	if delta == nil then -- 265
		delta = 1 -- 265
	end -- 265
	if #list == 0 then -- 265
		return "auto" -- 266
	end -- 266
	local idx = __TS__ArrayIndexOf(list, cur) -- 267
	local base = idx >= 0 and idx or 0 -- 268
	local len = #list -- 269
	return list[(base + delta + len) % len + 1] -- 270
end -- 265
function ____exports.nextModePref(cur, delta) -- 273
	if delta == nil then -- 273
		delta = 1 -- 273
	end -- 273
	return ____exports.nextPrefInList(cur, ____exports.MODE_PREF_ORDER, delta) -- 274
end -- 273
function ____exports.nextStepValue(cur, steps, delta) -- 277
	if delta == nil then -- 277
		delta = 1 -- 277
	end -- 277
	local bestIdx = 0 -- 278
	local bestDist = 999 -- 279
	local i = 0 -- 280
	do -- 280
		i = 0 -- 281
		while i < #steps do -- 281
			local d = math.abs(steps[i + 1] - cur) -- 282
			if d < bestDist then -- 282
				bestDist = d -- 284
				bestIdx = i -- 285
			end -- 285
			i = i + 1 -- 281
		end -- 281
	end -- 281
	local len = #steps -- 288
	return steps[(bestIdx + delta + len) % len + 1] -- 289
end -- 277
function ____exports.modePrefLabelOf(pref) -- 292
	if pref == "kbm" then -- 292
		return "键鼠" -- 293
	end -- 293
	if pref == "touch" then -- 293
		return "触屏" -- 294
	end -- 294
	if pref == "gamepad" then -- 294
		return "手柄" -- 295
	end -- 295
	return "自动" -- 296
end -- 292
function ____exports.modeLockLabelOf(pref) -- 299
	return pref == "auto" and "关（自动切换）" or "开（已锁定）" -- 300
end -- 299
function ____exports.modePauseBadgeOf(pref) -- 303
	return pref == "auto" and "自动" or "锁定" .. ____exports.modePrefLabelOf(pref) -- 304
end -- 303
function ____exports.inputModeLabelOf(mode) -- 307
	if mode == "touch" then -- 307
		return "触屏" -- 308
	end -- 308
	if mode == "gamepad" then -- 308
		return "手柄" -- 309
	end -- 309
	return "键鼠" -- 310
end -- 307
function ____exports.layoutLabelOf(layout) -- 313
	return layout == "nintendo" and "日系 B确认" or "标准 A确认" -- 314
end -- 313
function ____exports.aspectModeLabelOf(mode) -- 317
	return mode == "fill" and "铺满全屏" or "标准 16:9" -- 318
end -- 317
function ____exports.opacityLabelOf(opacity) -- 321
	if opacity <= 0.62 then -- 321
		return "轻" -- 322
	end -- 322
	if opacity >= 0.88 then -- 322
		return "浓" -- 323
	end -- 323
	return "中" -- 324
end -- 321
function ____exports.scaleLabelOf(scale) -- 327
	if scale <= 0.93 then -- 327
		return "小" -- 328
	end -- 328
	if scale >= 1.07 then -- 328
		return "大" -- 329
	end -- 329
	return "中" -- 330
end -- 327
function ____exports.volumeLabelOf(vol) -- 333
	local pct = math.floor(math.max( -- 334
		0, -- 334
		math.min(1, vol) -- 334
	) * 100 + 0.5) -- 334
	return pct <= 0 and "静音" or tostring(pct) .. "%" -- 335
end -- 333
--- 手柄摇杆死区档位（仅左摇杆可调，右摇杆自动取左摇杆 -0.04，用于掌机漂移手柄自救）。
____exports.DEADZONE_STEPS = { -- 339
	0.1, -- 339
	0.14, -- 339
	0.18, -- 339
	0.22, -- 339
	0.28 -- 339
} -- 339
function ____exports.deadzoneLabelOf(value) -- 341
	local pct = math.floor(math.max( -- 342
		0, -- 342
		math.min(0.45, value) -- 342
	) * 100 + 0.5) -- 342
	if pct >= 26 then -- 342
		return tostring(pct) .. "% · 大" -- 343
	end -- 343
	if pct <= 12 then -- 343
		return tostring(pct) .. "% · 小" -- 344
	end -- 344
	return tostring(pct) .. "% · 标准" -- 345
end -- 341
function ____exports.nextClampedStepValue(cur, steps, delta) -- 348
	if delta == nil then -- 348
		delta = 1 -- 348
	end -- 348
	local bestIdx = 0 -- 349
	local bestDist = 999 -- 350
	local i = 0 -- 351
	do -- 351
		i = 0 -- 352
		while i < #steps do -- 352
			local d = math.abs(steps[i + 1] - cur) -- 353
			if d < bestDist then -- 353
				bestDist = d -- 355
				bestIdx = i -- 356
			end -- 356
			i = i + 1 -- 352
		end -- 352
	end -- 352
	local clamped = math.max( -- 359
		0, -- 359
		math.min(#steps - 1, bestIdx + delta) -- 359
	) -- 359
	return steps[clamped + 1] -- 360
end -- 348
function ____exports.applyVolumeSetting(rowId, delta, s, wrap) -- 363
	if wrap == nil then -- 363
		wrap = false -- 367
	end -- 367
	local stepFn = wrap and ____exports.nextStepValue or ____exports.nextClampedStepValue -- 369
	if rowId == "masterVol" then -- 369
		s.masterVol = stepFn(s.masterVol, VOLUME_STEPS, delta) -- 371
		____exports.saveControlSettings(s) -- 372
		return true -- 373
	end -- 373
	if rowId == "bgmVol" then -- 373
		s.bgmVol = stepFn(s.bgmVol, VOLUME_STEPS, delta) -- 376
		____exports.saveControlSettings(s) -- 377
		return true -- 378
	end -- 378
	if rowId == "sfxVol" then -- 378
		s.sfxVol = stepFn(s.sfxVol, VOLUME_STEPS, delta) -- 381
		____exports.saveControlSettings(s) -- 382
		return true -- 383
	end -- 383
	if rowId == "voiceVol" then -- 383
		s.voiceVol = stepFn(s.voiceVol, VOLUME_STEPS, delta) -- 386
		____exports.saveControlSettings(s) -- 387
		return true -- 388
	end -- 388
	return false -- 390
end -- 363
function ____exports.volumeSettingText(rowId, s) -- 393
	if rowId == "masterVol" then -- 393
		return ____exports.volumeLabelOf(s.masterVol) -- 394
	end -- 394
	if rowId == "bgmVol" then -- 394
		return ____exports.volumeLabelOf(s.bgmVol) -- 395
	end -- 395
	if rowId == "sfxVol" then -- 395
		return ____exports.volumeLabelOf(s.sfxVol) -- 396
	end -- 396
	if rowId == "voiceVol" then -- 396
		return ____exports.volumeLabelOf(s.voiceVol) -- 397
	end -- 397
	return "" -- 398
end -- 393
return ____exports -- 393