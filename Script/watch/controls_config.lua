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
		tutorialPrompted = false -- 107
	} -- 107
end -- 86
local function readBool(value, fallback) -- 111
	if value == "1" or value == "true" then -- 111
		return true -- 112
	end -- 112
	if value == "0" or value == "false" then -- 112
		return false -- 113
	end -- 113
	return fallback -- 114
end -- 111
local function applyKvLines(raw, out) -- 117
	local lines = __TS__StringSplit(raw, "\n") -- 118
	local i = 0 -- 119
	do -- 119
		i = 0 -- 120
		while i < #lines do -- 120
			do -- 120
				local line = __TS__StringTrim(lines[i + 1]) -- 121
				if line == "" or string.sub(line, 1, 1) == "#" or string.sub(line, 1, 1) == ";" then -- 121
					goto __continue21 -- 122
				end -- 122
				local eq = (string.find(line, "=", nil, true) or 0) - 1 -- 123
				if eq <= 0 then -- 123
					goto __continue21 -- 124
				end -- 124
				local k = __TS__StringTrim(__TS__StringSlice(line, 0, eq)) -- 125
				local v = __TS__StringTrim(__TS__StringSlice(line, eq + 1)) -- 126
				if v == "" then -- 126
					goto __continue21 -- 127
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
						out.aspectMode = v -- 177
					end -- 177
				elseif k == "tutorialPrompted" then -- 177
					out.tutorialPrompted = readBool(v, out.tutorialPrompted) -- 179
				end -- 179
			end -- 179
			::__continue21:: -- 179
			i = i + 1 -- 120
		end -- 120
	end -- 120
end -- 117
local function readSettingsText(path) -- 184
	if not Content:exist(path) or Content:isdir(path) then -- 184
		return nil -- 185
	end -- 185
	local raw = Content:load(path) -- 186
	return raw ~= nil and __TS__StringTrim(raw) ~= "" and raw or nil -- 187
end -- 184
function ____exports.loadControlSettings() -- 190
	local out = ____exports.defaultControlSettings() -- 191
	do -- 191
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 191
			local mainPath = resolvePath(____exports.getControlSettingsFile()) -- 193
			local raw = readSettingsText(mainPath) or readSettingsText(mainPath .. ".tmp") -- 194
			if raw ~= nil then -- 194
				applyKvLines(raw, out) -- 196
				return true, out -- 197
			end -- 197
			if customControlsFile == "" then -- 197
				if isPortableLayout() then -- 197
					local legacy = readSettingsText(resolvePath(DEFAULT_CONTROLS_FILE)) -- 201
					if legacy ~= nil then -- 201
						applyKvLines(legacy, out) -- 203
						return true, out -- 204
					end -- 204
				end -- 204
				for ____, file in ipairs({LEGACY_TOUCH_FILE, LEGACY_GAMEPAD_FILE}) do -- 207
					local legacy = readSettingsText(resolvePath(file)) -- 208
					if legacy ~= nil then -- 208
						applyKvLines(legacy, out) -- 209
					end -- 209
				end -- 209
			end -- 209
		end) -- 209
		if ____try and ____hasReturned then -- 209
			return ____returnValue -- 192
		end -- 192
	end -- 192
	return out -- 215
end -- 190
function ____exports.saveControlSettings(s) -- 218
	do -- 218
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 218
			local target = resolvePath(____exports.getControlSettingsFile()) -- 220
			local dir = parentDirOf(target) -- 221
			if dir ~= "" and not Content:exist(dir) then -- 221
				Content:mkdir(dir) -- 223
			end -- 223
			local text = (((((((((((((((((((((((((((((((((((((((((((((((((((((((((("modePref=" .. s.modePref) .. "\n") .. "aimAssist=") .. (s.aimAssist and "1" or "0")) .. "\n") .. "crouchToggle=") .. (s.crouchToggle and "1" or "0")) .. "\n") .. "gamepadLayout=") .. s.gamepadLayout) .. "\n") .. "deadzoneLeft=") .. __TS__NumberToFixed(s.deadzoneLeft, 2)) .. "\n") .. "deadzoneRight=") .. __TS__NumberToFixed(s.deadzoneRight, 2)) .. "\n") .. "touchOpacity=") .. __TS__NumberToFixed(s.touchOpacity, 2)) .. "\n") .. "touchScale=") .. __TS__NumberToFixed(s.touchScale, 2)) .. "\n") .. "haptics=") .. (s.haptics and "1" or "0")) .. "\n") .. "masterVol=") .. __TS__NumberToFixed(s.masterVol, 2)) .. "\n") .. "bgmVol=") .. __TS__NumberToFixed(s.bgmVol, 2)) .. "\n") .. "sfxVol=") .. __TS__NumberToFixed(s.sfxVol, 2)) .. "\n") .. "voiceVol=") .. __TS__NumberToFixed(s.voiceVol, 2)) .. "\n") .. "fullscreen=") .. (s.fullscreen and "1" or "0")) .. "\n") .. "winWidth=") .. tostring(math.floor(s.winWidth + 0.5))) .. "\n") .. "winHeight=") .. tostring(math.floor(s.winHeight + 0.5))) .. "\n") .. "muted=") .. (s.muted and "1" or "0")) .. "\n") .. "assistHints=") .. (s.assistHints and "1" or "0")) .. "\n") .. "aspectMode=") .. s.aspectMode) .. "\n") .. "tutorialPrompted=") .. (s.tutorialPrompted and "1" or "0")) .. "\n" -- 225
			local tmp = target .. ".tmp" -- 246
			if Content:isdir(tmp) or Content:isdir(target) then -- 246
				return true -- 247
			end -- 247
			if Content:exist(tmp) and readSettingsText(target) == nil then -- 247
				local previous = readSettingsText(tmp) -- 250
				if previous ~= nil and (not Content:copy(tmp, target) or Content:load(target) ~= previous) then -- 250
					return true -- 251
				end -- 251
			end -- 251
			if not Content:save(tmp, text) then -- 251
				return true -- 253
			end -- 253
			local readBack = Content:load(tmp) -- 254
			if readBack ~= nil and table.concat( -- 254
				__TS__StringSplit(readBack, "\r\n"), -- 255
				"\n" -- 255
			) == text then -- 255
				Content:move(tmp, target) -- 256
			end -- 256
		end) -- 256
		if ____try and ____hasReturned then -- 256
			return ____returnValue -- 219
		end -- 219
	end -- 219
end -- 218
function ____exports.nextPrefInList(cur, list, delta) -- 263
	if delta == nil then -- 263
		delta = 1 -- 263
	end -- 263
	if #list == 0 then -- 263
		return "auto" -- 264
	end -- 264
	local idx = __TS__ArrayIndexOf(list, cur) -- 265
	local base = idx >= 0 and idx or 0 -- 266
	local len = #list -- 267
	return list[(base + delta + len) % len + 1] -- 268
end -- 263
function ____exports.nextModePref(cur, delta) -- 271
	if delta == nil then -- 271
		delta = 1 -- 271
	end -- 271
	return ____exports.nextPrefInList(cur, ____exports.MODE_PREF_ORDER, delta) -- 272
end -- 271
function ____exports.nextStepValue(cur, steps, delta) -- 275
	if delta == nil then -- 275
		delta = 1 -- 275
	end -- 275
	local bestIdx = 0 -- 276
	local bestDist = 999 -- 277
	local i = 0 -- 278
	do -- 278
		i = 0 -- 279
		while i < #steps do -- 279
			local d = math.abs(steps[i + 1] - cur) -- 280
			if d < bestDist then -- 280
				bestDist = d -- 282
				bestIdx = i -- 283
			end -- 283
			i = i + 1 -- 279
		end -- 279
	end -- 279
	local len = #steps -- 286
	return steps[(bestIdx + delta + len) % len + 1] -- 287
end -- 275
function ____exports.modePrefLabelOf(pref) -- 290
	if pref == "kbm" then -- 290
		return "键鼠" -- 291
	end -- 291
	if pref == "touch" then -- 291
		return "触屏" -- 292
	end -- 292
	if pref == "gamepad" then -- 292
		return "手柄" -- 293
	end -- 293
	return "自动" -- 294
end -- 290
function ____exports.modeLockLabelOf(pref) -- 297
	return pref == "auto" and "关（自动切换）" or "开（已锁定）" -- 298
end -- 297
function ____exports.modePauseBadgeOf(pref) -- 301
	return pref == "auto" and "自动" or "锁定" .. ____exports.modePrefLabelOf(pref) -- 302
end -- 301
function ____exports.inputModeLabelOf(mode) -- 305
	if mode == "touch" then -- 305
		return "触屏" -- 306
	end -- 306
	if mode == "gamepad" then -- 306
		return "手柄" -- 307
	end -- 307
	return "键鼠" -- 308
end -- 305
function ____exports.layoutLabelOf(layout) -- 311
	return layout == "nintendo" and "日系 B确认" or "标准 A确认" -- 312
end -- 311
function ____exports.aspectModeLabelOf(mode) -- 315
	return mode == "fill" and "铺满全屏" or "标准 16:9" -- 316
end -- 315
function ____exports.opacityLabelOf(opacity) -- 319
	if opacity <= 0.62 then -- 319
		return "轻" -- 320
	end -- 320
	if opacity >= 0.88 then -- 320
		return "浓" -- 321
	end -- 321
	return "中" -- 322
end -- 319
function ____exports.scaleLabelOf(scale) -- 325
	if scale <= 0.93 then -- 325
		return "小" -- 326
	end -- 326
	if scale >= 1.07 then -- 326
		return "大" -- 327
	end -- 327
	return "中" -- 328
end -- 325
function ____exports.volumeLabelOf(vol) -- 331
	local pct = math.floor(math.max( -- 332
		0, -- 332
		math.min(1, vol) -- 332
	) * 100 + 0.5) -- 332
	return pct <= 0 and "静音" or tostring(pct) .. "%" -- 333
end -- 331
function ____exports.nextClampedStepValue(cur, steps, delta) -- 336
	if delta == nil then -- 336
		delta = 1 -- 336
	end -- 336
	local bestIdx = 0 -- 337
	local bestDist = 999 -- 338
	local i = 0 -- 339
	do -- 339
		i = 0 -- 340
		while i < #steps do -- 340
			local d = math.abs(steps[i + 1] - cur) -- 341
			if d < bestDist then -- 341
				bestDist = d -- 343
				bestIdx = i -- 344
			end -- 344
			i = i + 1 -- 340
		end -- 340
	end -- 340
	local clamped = math.max( -- 347
		0, -- 347
		math.min(#steps - 1, bestIdx + delta) -- 347
	) -- 347
	return steps[clamped + 1] -- 348
end -- 336
function ____exports.applyVolumeSetting(rowId, delta, s, wrap) -- 351
	if wrap == nil then -- 351
		wrap = false -- 355
	end -- 355
	local stepFn = wrap and ____exports.nextStepValue or ____exports.nextClampedStepValue -- 357
	if rowId == "masterVol" then -- 357
		s.masterVol = stepFn(s.masterVol, VOLUME_STEPS, delta) -- 359
		____exports.saveControlSettings(s) -- 360
		return true -- 361
	end -- 361
	if rowId == "bgmVol" then -- 361
		s.bgmVol = stepFn(s.bgmVol, VOLUME_STEPS, delta) -- 364
		____exports.saveControlSettings(s) -- 365
		return true -- 366
	end -- 366
	if rowId == "sfxVol" then -- 366
		s.sfxVol = stepFn(s.sfxVol, VOLUME_STEPS, delta) -- 369
		____exports.saveControlSettings(s) -- 370
		return true -- 371
	end -- 371
	if rowId == "voiceVol" then -- 371
		s.voiceVol = stepFn(s.voiceVol, VOLUME_STEPS, delta) -- 374
		____exports.saveControlSettings(s) -- 375
		return true -- 376
	end -- 376
	return false -- 378
end -- 351
function ____exports.volumeSettingText(rowId, s) -- 381
	if rowId == "masterVol" then -- 381
		return ____exports.volumeLabelOf(s.masterVol) -- 382
	end -- 382
	if rowId == "bgmVol" then -- 382
		return ____exports.volumeLabelOf(s.bgmVol) -- 383
	end -- 383
	if rowId == "sfxVol" then -- 383
		return ____exports.volumeLabelOf(s.sfxVol) -- 384
	end -- 384
	if rowId == "voiceVol" then -- 384
		return ____exports.volumeLabelOf(s.voiceVol) -- 385
	end -- 385
	return "" -- 386
end -- 381
return ____exports -- 381