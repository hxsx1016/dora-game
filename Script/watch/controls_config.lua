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
		aspectModeExplicit = false, -- 102
		tutorialPrompted = false, -- 103
		reloadTipSeen = false, -- 104
		craftTipSeen = false -- 105
	} -- 105
end -- 81
local function readBool(value, fallback) -- 109
	if value == "1" or value == "true" then -- 109
		return true -- 110
	end -- 110
	if value == "0" or value == "false" then -- 110
		return false -- 111
	end -- 111
	return fallback -- 112
end -- 109
local function applyKvLines(raw, out) -- 115
	local lines = __TS__StringSplit(raw, "\n") -- 116
	local sawAspectMode = false -- 117
	local sawAspectModeExplicit = false -- 118
	local i = 0 -- 119
	do -- 119
		i = 0 -- 120
		while i < #lines do -- 120
			do -- 120
				local line = __TS__StringTrim(lines[i + 1]) -- 121
				if line == "" or string.sub(line, 1, 1) == "#" or string.sub(line, 1, 1) == ";" then -- 121
					goto __continue20 -- 122
				end -- 122
				local eq = (string.find(line, "=", nil, true) or 0) - 1 -- 123
				if eq <= 0 then -- 123
					goto __continue20 -- 124
				end -- 124
				local k = __TS__StringTrim(__TS__StringSlice(line, 0, eq)) -- 125
				local v = __TS__StringTrim(__TS__StringSlice(line, eq + 1)) -- 126
				if v == "" then -- 126
					goto __continue20 -- 127
				end -- 127
				if k == "modePref" then -- 127
					if v == "auto" or v == "kbm" or v == "touch" or v == "gamepad" then -- 127
						out.modePref = v -- 130
					end -- 130
				elseif k == "aimAssist" then -- 130
					out.aimAssist = readBool(v, out.aimAssist) -- 133
				elseif k == "crouchToggle" then -- 133
					out.crouchToggle = readBool(v, out.crouchToggle) -- 135
				elseif k == "gamepadLayout" or k == "layout" then -- 135
					if v == "xbox" or v == "nintendo" then -- 135
						out.gamepadLayout = v -- 137
					end -- 137
				elseif k == "deadzoneLeft" then -- 137
					local n = __TS__Number(v) -- 139
					if n >= 0.08 and n <= 0.45 then -- 139
						out.deadzoneLeft = n -- 140
					end -- 140
				elseif k == "deadzoneRight" then -- 140
					local n = __TS__Number(v) -- 142
					if n >= 0.08 and n <= 0.45 then -- 142
						out.deadzoneRight = n -- 143
					end -- 143
				elseif k == "touchOpacity" or k == "opacity" then -- 143
					local n = __TS__Number(v) -- 145
					if n >= 0.3 and n <= 1 then -- 145
						out.touchOpacity = n -- 146
					end -- 146
				elseif k == "touchScale" or k == "scale" then -- 146
					local n = __TS__Number(v) -- 148
					if n >= 0.75 and n <= 1.35 then -- 148
						out.touchScale = n -- 149
					end -- 149
				elseif k == "haptics" then -- 149
					out.haptics = readBool(v, out.haptics) -- 151
				elseif k == "masterVol" then -- 151
					local n = __TS__Number(v) -- 153
					if n >= 0 and n <= 1 then -- 153
						out.masterVol = n -- 154
					end -- 154
				elseif k == "bgmVol" then -- 154
					local n = __TS__Number(v) -- 156
					if n >= 0 and n <= 1 then -- 156
						out.bgmVol = n -- 157
					end -- 157
				elseif k == "sfxVol" then -- 157
					local n = __TS__Number(v) -- 159
					if n >= 0 and n <= 1 then -- 159
						out.sfxVol = n -- 160
					end -- 160
				elseif k == "voiceVol" then -- 160
					local n = __TS__Number(v) -- 162
					if n >= 0 and n <= 1 then -- 162
						out.voiceVol = n -- 163
					end -- 163
				elseif k == "fullscreen" then -- 163
					out.fullscreen = readBool(v, out.fullscreen) -- 165
				elseif k == "winWidth" then -- 165
					local n = math.floor(__TS__Number(v) + 0.5) -- 167
					if n >= 640 and n <= 7680 then -- 167
						out.winWidth = n -- 168
					end -- 168
				elseif k == "winHeight" then -- 168
					local n = math.floor(__TS__Number(v) + 0.5) -- 170
					if n >= 360 and n <= 4320 then -- 170
						out.winHeight = n -- 171
					end -- 171
				elseif k == "muted" then -- 171
					out.muted = readBool(v, out.muted) -- 173
				elseif k == "assistHints" then -- 173
					out.assistHints = readBool(v, out.assistHints) -- 175
				elseif k == "aspectMode" then -- 175
					if v == "standard16x9" or v == "fill" then -- 175
						out.aspectMode = v -- 178
						sawAspectMode = true -- 179
					end -- 179
				elseif k == "aspectModeExplicit" then -- 179
					out.aspectModeExplicit = readBool(v, out.aspectModeExplicit) -- 182
					sawAspectModeExplicit = true -- 183
				elseif k == "tutorialPrompted" then -- 183
					out.tutorialPrompted = readBool(v, out.tutorialPrompted) -- 185
				elseif k == "reloadTipSeen" then -- 185
					out.reloadTipSeen = readBool(v, out.reloadTipSeen) -- 187
				elseif k == "craftTipSeen" then -- 187
					out.craftTipSeen = readBool(v, out.craftTipSeen) -- 189
				end -- 189
			end -- 189
			::__continue20:: -- 189
			i = i + 1 -- 120
		end -- 120
	end -- 120
	if sawAspectMode and not sawAspectModeExplicit and out.aspectMode == "fill" then -- 120
		out.aspectModeExplicit = true -- 195
	end -- 195
end -- 115
local function readSettingsText(path) -- 199
	if not Content:exist(path) or Content:isdir(path) then -- 199
		return nil -- 200
	end -- 200
	local raw = Content:load(path) -- 201
	return raw ~= nil and __TS__StringTrim(raw) ~= "" and raw or nil -- 202
end -- 199
function ____exports.loadControlSettings() -- 205
	local out = ____exports.defaultControlSettings() -- 206
	do -- 206
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 206
			local mainPath = resolvePath(____exports.getControlSettingsFile()) -- 208
			local raw = readSettingsText(mainPath) or readSettingsText(mainPath .. ".tmp") -- 209
			if raw ~= nil then -- 209
				applyKvLines(raw, out) -- 211
				return true, out -- 212
			end -- 212
			if customControlsFile == "" then -- 212
				local legacy = readSettingsText(resolvePath(DEFAULT_CONTROLS_FILE)) -- 216
				if legacy ~= nil then -- 216
					applyKvLines(legacy, out) -- 218
					return true, out -- 219
				end -- 219
				for ____, file in ipairs({LEGACY_TOUCH_FILE, LEGACY_GAMEPAD_FILE}) do -- 221
					local legacy = readSettingsText(resolvePath(file)) -- 222
					if legacy ~= nil then -- 222
						applyKvLines(legacy, out) -- 223
					end -- 223
				end -- 223
			end -- 223
		end) -- 223
		if ____try and ____hasReturned then -- 223
			return ____returnValue -- 207
		end -- 207
	end -- 207
	return out -- 229
end -- 205
function ____exports.saveControlSettings(s) -- 232
	do -- 232
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 232
			local target = resolvePath(____exports.getControlSettingsFile()) -- 234
			local dir = parentDirOf(target) -- 235
			if dir ~= "" and not Content:exist(dir) then -- 235
				Content:mkdir(dir) -- 237
			end -- 237
			local text = ((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((("modePref=" .. s.modePref) .. "\n") .. "aimAssist=") .. (s.aimAssist and "1" or "0")) .. "\n") .. "crouchToggle=") .. (s.crouchToggle and "1" or "0")) .. "\n") .. "gamepadLayout=") .. s.gamepadLayout) .. "\n") .. "deadzoneLeft=") .. __TS__NumberToFixed(s.deadzoneLeft, 2)) .. "\n") .. "deadzoneRight=") .. __TS__NumberToFixed(s.deadzoneRight, 2)) .. "\n") .. "touchOpacity=") .. __TS__NumberToFixed(s.touchOpacity, 2)) .. "\n") .. "touchScale=") .. __TS__NumberToFixed(s.touchScale, 2)) .. "\n") .. "haptics=") .. (s.haptics and "1" or "0")) .. "\n") .. "masterVol=") .. __TS__NumberToFixed(s.masterVol, 2)) .. "\n") .. "bgmVol=") .. __TS__NumberToFixed(s.bgmVol, 2)) .. "\n") .. "sfxVol=") .. __TS__NumberToFixed(s.sfxVol, 2)) .. "\n") .. "voiceVol=") .. __TS__NumberToFixed(s.voiceVol, 2)) .. "\n") .. "fullscreen=") .. (s.fullscreen and "1" or "0")) .. "\n") .. "winWidth=") .. tostring(math.floor(s.winWidth + 0.5))) .. "\n") .. "winHeight=") .. tostring(math.floor(s.winHeight + 0.5))) .. "\n") .. "muted=") .. (s.muted and "1" or "0")) .. "\n") .. "assistHints=") .. (s.assistHints and "1" or "0")) .. "\n") .. "aspectMode=") .. s.aspectMode) .. "\n") .. "aspectModeExplicit=") .. (s.aspectModeExplicit and "1" or "0")) .. "\n") .. "tutorialPrompted=") .. (s.tutorialPrompted and "1" or "0")) .. "\n") .. "reloadTipSeen=") .. (s.reloadTipSeen and "1" or "0")) .. "\n") .. "craftTipSeen=") .. (s.craftTipSeen and "1" or "0")) .. "\n" -- 239
			local tmp = target .. ".tmp" -- 263
			if Content:isdir(tmp) or Content:isdir(target) then -- 263
				return true -- 264
			end -- 264
			if Content:exist(tmp) and readSettingsText(target) == nil then -- 264
				local previous = readSettingsText(tmp) -- 267
				if previous ~= nil and (not Content:copy(tmp, target) or Content:load(target) ~= previous) then -- 267
					return true -- 268
				end -- 268
			end -- 268
			if not Content:save(tmp, text) then -- 268
				return true -- 270
			end -- 270
			local readBack = Content:load(tmp) -- 271
			if readBack ~= nil and table.concat( -- 271
				__TS__StringSplit(readBack, "\r\n"), -- 272
				"\n" -- 272
			) == text then -- 272
				Content:move(tmp, target) -- 273
			end -- 273
		end) -- 273
		if ____try and ____hasReturned then -- 273
			return ____returnValue -- 233
		end -- 233
	end -- 233
end -- 232
function ____exports.nextPrefInList(cur, list, delta) -- 280
	if delta == nil then -- 280
		delta = 1 -- 280
	end -- 280
	if #list == 0 then -- 280
		return "auto" -- 281
	end -- 281
	local idx = __TS__ArrayIndexOf(list, cur) -- 282
	local base = idx >= 0 and idx or 0 -- 283
	local len = #list -- 284
	return list[(base + delta + len) % len + 1] -- 285
end -- 280
function ____exports.nextModePref(cur, delta) -- 288
	if delta == nil then -- 288
		delta = 1 -- 288
	end -- 288
	return ____exports.nextPrefInList(cur, ____exports.MODE_PREF_ORDER, delta) -- 289
end -- 288
function ____exports.nextStepValue(cur, steps, delta) -- 292
	if delta == nil then -- 292
		delta = 1 -- 292
	end -- 292
	local bestIdx = 0 -- 293
	local bestDist = 999 -- 294
	local i = 0 -- 295
	do -- 295
		i = 0 -- 296
		while i < #steps do -- 296
			local d = math.abs(steps[i + 1] - cur) -- 297
			if d < bestDist then -- 297
				bestDist = d -- 299
				bestIdx = i -- 300
			end -- 300
			i = i + 1 -- 296
		end -- 296
	end -- 296
	local len = #steps -- 303
	return steps[(bestIdx + delta + len) % len + 1] -- 304
end -- 292
function ____exports.modePrefLabelOf(pref) -- 307
	if pref == "kbm" then -- 307
		return "键鼠" -- 308
	end -- 308
	if pref == "touch" then -- 308
		return "触屏" -- 309
	end -- 309
	if pref == "gamepad" then -- 309
		return "手柄" -- 310
	end -- 310
	return "自动" -- 311
end -- 307
function ____exports.modeLockLabelOf(pref) -- 314
	return pref == "auto" and "关（自动切换）" or "开（已锁定）" -- 315
end -- 314
function ____exports.modePauseBadgeOf(pref) -- 318
	return pref == "auto" and "自动" or "锁定" .. ____exports.modePrefLabelOf(pref) -- 319
end -- 318
function ____exports.inputModeLabelOf(mode) -- 322
	if mode == "touch" then -- 322
		return "触屏" -- 323
	end -- 323
	if mode == "gamepad" then -- 323
		return "手柄" -- 324
	end -- 324
	return "键鼠" -- 325
end -- 322
function ____exports.layoutLabelOf(layout) -- 328
	return layout == "nintendo" and "日系 B确认" or "标准 A确认" -- 329
end -- 328
function ____exports.aspectModeLabelOf(mode) -- 332
	return mode == "fill" and "铺满全屏" or "标准 16:9" -- 333
end -- 332
function ____exports.opacityLabelOf(opacity) -- 336
	if opacity <= 0.62 then -- 336
		return "轻" -- 337
	end -- 337
	if opacity >= 0.88 then -- 337
		return "浓" -- 338
	end -- 338
	return "中" -- 339
end -- 336
function ____exports.scaleLabelOf(scale) -- 342
	if scale <= 0.93 then -- 342
		return "小" -- 343
	end -- 343
	if scale >= 1.07 then -- 343
		return "大" -- 344
	end -- 344
	return "中" -- 345
end -- 342
function ____exports.volumeLabelOf(vol) -- 348
	local pct = math.floor(math.max( -- 349
		0, -- 349
		math.min(1, vol) -- 349
	) * 100 + 0.5) -- 349
	return pct <= 0 and "静音" or tostring(pct) .. "%" -- 350
end -- 348
--- 手柄摇杆死区档位（仅左摇杆可调，右摇杆自动取左摇杆 -0.04，用于掌机漂移手柄自救）。
____exports.DEADZONE_STEPS = { -- 354
	0.1, -- 354
	0.14, -- 354
	0.18, -- 354
	0.22, -- 354
	0.28 -- 354
} -- 354
function ____exports.deadzoneLabelOf(value) -- 356
	local pct = math.floor(math.max( -- 357
		0, -- 357
		math.min(0.45, value) -- 357
	) * 100 + 0.5) -- 357
	if pct >= 26 then -- 357
		return tostring(pct) .. "% · 大" -- 358
	end -- 358
	if pct <= 12 then -- 358
		return tostring(pct) .. "% · 小" -- 359
	end -- 359
	return tostring(pct) .. "% · 标准" -- 360
end -- 356
function ____exports.nextClampedStepValue(cur, steps, delta) -- 363
	if delta == nil then -- 363
		delta = 1 -- 363
	end -- 363
	local bestIdx = 0 -- 364
	local bestDist = 999 -- 365
	local i = 0 -- 366
	do -- 366
		i = 0 -- 367
		while i < #steps do -- 367
			local d = math.abs(steps[i + 1] - cur) -- 368
			if d < bestDist then -- 368
				bestDist = d -- 370
				bestIdx = i -- 371
			end -- 371
			i = i + 1 -- 367
		end -- 367
	end -- 367
	local clamped = math.max( -- 374
		0, -- 374
		math.min(#steps - 1, bestIdx + delta) -- 374
	) -- 374
	return steps[clamped + 1] -- 375
end -- 363
function ____exports.applyVolumeSetting(rowId, delta, s, wrap) -- 378
	if wrap == nil then -- 378
		wrap = false -- 382
	end -- 382
	local stepFn = wrap and ____exports.nextStepValue or ____exports.nextClampedStepValue -- 384
	if rowId == "masterVol" then -- 384
		s.masterVol = stepFn(s.masterVol, VOLUME_STEPS, delta) -- 386
		____exports.saveControlSettings(s) -- 387
		return true -- 388
	end -- 388
	if rowId == "bgmVol" then -- 388
		s.bgmVol = stepFn(s.bgmVol, VOLUME_STEPS, delta) -- 391
		____exports.saveControlSettings(s) -- 392
		return true -- 393
	end -- 393
	if rowId == "sfxVol" then -- 393
		s.sfxVol = stepFn(s.sfxVol, VOLUME_STEPS, delta) -- 396
		____exports.saveControlSettings(s) -- 397
		return true -- 398
	end -- 398
	if rowId == "voiceVol" then -- 398
		s.voiceVol = stepFn(s.voiceVol, VOLUME_STEPS, delta) -- 401
		____exports.saveControlSettings(s) -- 402
		return true -- 403
	end -- 403
	return false -- 405
end -- 378
function ____exports.volumeSettingText(rowId, s) -- 408
	if rowId == "masterVol" then -- 408
		return ____exports.volumeLabelOf(s.masterVol) -- 409
	end -- 409
	if rowId == "bgmVol" then -- 409
		return ____exports.volumeLabelOf(s.bgmVol) -- 410
	end -- 410
	if rowId == "sfxVol" then -- 410
		return ____exports.volumeLabelOf(s.sfxVol) -- 411
	end -- 411
	if rowId == "voiceVol" then -- 411
		return ____exports.volumeLabelOf(s.voiceVol) -- 412
	end -- 412
	return "" -- 413
end -- 408
return ____exports -- 408