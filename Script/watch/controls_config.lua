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
local TOUCH_OPACITY_STEPS = ____target_types.TOUCH_OPACITY_STEPS -- 14
local TOUCH_SCALE_STEPS = ____target_types.TOUCH_SCALE_STEPS -- 15
local VOLUME_STEPS = ____target_types.VOLUME_STEPS -- 16
local getReleaseConfig = ____target_types.getReleaseConfig -- 17
____exports.TOUCH_OPACITY_STEPS = TOUCH_OPACITY_STEPS -- 25
____exports.TOUCH_SCALE_STEPS = TOUCH_SCALE_STEPS -- 26
____exports.VOLUME_STEPS = VOLUME_STEPS -- 27
____exports.MODE_PREF_ORDER = {"auto", "kbm", "touch", "gamepad"} -- 30
local DEFAULT_CONTROLS_FILE = "watch-save/controls.txt" -- 32
local PORTABLE_SETTINGS_FILE = "settings.ini" -- 33
local LEGACY_TOUCH_FILE = "watch-save/touch.txt" -- 34
local LEGACY_GAMEPAD_FILE = "watch-save/gamepad.txt" -- 35
local customControlsFile = "" -- 37
local function isPortableLayout() -- 39
	local cfg = getReleaseConfig() -- 40
	return cfg ~= nil and cfg.saveLayout == "portable" -- 41
end -- 39
function ____exports.setControlSettingsFile(path) -- 44
	customControlsFile = path -- 45
end -- 44
function ____exports.getControlSettingsFile() -- 48
	if customControlsFile ~= "" then -- 48
		return customControlsFile -- 50
	end -- 50
	return isPortableLayout() and PORTABLE_SETTINGS_FILE or DEFAULT_CONTROLS_FILE -- 52
end -- 48
local function isAbsolutePath(p) -- 55
	if #p == 0 then -- 55
		return false -- 56
	end -- 56
	if string.sub(p, 1, 1) == "/" or string.sub(p, 1, 1) == "\\" then -- 56
		return true -- 57
	end -- 57
	return #p >= 2 and string.sub(p, 2, 2) == ":" -- 58
end -- 55
local function resolvePath(rel) -- 61
	if isAbsolutePath(rel) then -- 61
		return rel -- 63
	end -- 63
	local base = Content.writablePath -- 65
	local sep = (string.find(base, "\\", nil, true) or 0) - 1 >= 0 and (string.find(base, "/", nil, true) or 0) - 1 < 0 and "\\" or "/" -- 66
	local normRel = sep == "\\" and table.concat( -- 67
		__TS__StringSplit(rel, "/"), -- 67
		"\\" -- 67
	) or rel -- 67
	local trimmed = (__TS__StringEndsWith(base, "/") or __TS__StringEndsWith(base, "\\")) and string.sub(base, 1, -2) or base -- 68
	return (trimmed .. sep) .. normRel -- 69
end -- 61
local function parentDirOf(p) -- 72
	local i = #p - 1 -- 73
	do -- 73
		while i >= 0 do -- 73
			local ch = __TS__StringCharAt(p, i) -- 75
			if ch == "/" or ch == "\\" then -- 75
				return __TS__StringSlice(p, 0, i) -- 77
			end -- 77
			i = i - 1 -- 74
		end -- 74
	end -- 74
	return "" -- 80
end -- 72
function ____exports.defaultControlSettings() -- 83
	return { -- 84
		modePref = "auto", -- 85
		aimAssist = true, -- 86
		crouchToggle = false, -- 87
		gamepadLayout = "xbox", -- 88
		deadzoneLeft = 0.22, -- 89
		deadzoneRight = 0.18, -- 90
		touchOpacity = 0.78, -- 91
		touchScale = 1, -- 92
		haptics = true, -- 93
		masterVol = 1, -- 94
		bgmVol = 0.8, -- 95
		sfxVol = 0.9, -- 96
		voiceVol = 1, -- 97
		fullscreen = false, -- 98
		winWidth = 0, -- 99
		winHeight = 0, -- 100
		muted = false, -- 101
		assistHints = true -- 102
	} -- 102
end -- 83
local function readBool(value, fallback) -- 106
	if value == "1" or value == "true" then -- 106
		return true -- 107
	end -- 107
	if value == "0" or value == "false" then -- 107
		return false -- 108
	end -- 108
	return fallback -- 109
end -- 106
local function applyKvLines(raw, out) -- 112
	local lines = __TS__StringSplit(raw, "\n") -- 113
	local i = 0 -- 114
	do -- 114
		i = 0 -- 115
		while i < #lines do -- 115
			do -- 115
				local line = __TS__StringTrim(lines[i + 1]) -- 116
				if line == "" or string.sub(line, 1, 1) == "#" or string.sub(line, 1, 1) == ";" then -- 116
					goto __continue21 -- 117
				end -- 117
				local eq = (string.find(line, "=", nil, true) or 0) - 1 -- 118
				if eq <= 0 then -- 118
					goto __continue21 -- 119
				end -- 119
				local k = __TS__StringTrim(__TS__StringSlice(line, 0, eq)) -- 120
				local v = __TS__StringTrim(__TS__StringSlice(line, eq + 1)) -- 121
				if v == "" then -- 121
					goto __continue21 -- 122
				end -- 122
				if k == "modePref" then -- 122
					if v == "auto" or v == "kbm" or v == "touch" or v == "gamepad" then -- 122
						out.modePref = v -- 125
					end -- 125
				elseif k == "aimAssist" then -- 125
					out.aimAssist = readBool(v, out.aimAssist) -- 128
				elseif k == "crouchToggle" then -- 128
					out.crouchToggle = readBool(v, out.crouchToggle) -- 130
				elseif k == "gamepadLayout" or k == "layout" then -- 130
					if v == "xbox" or v == "nintendo" then -- 130
						out.gamepadLayout = v -- 132
					end -- 132
				elseif k == "deadzoneLeft" then -- 132
					local n = __TS__Number(v) -- 134
					if n >= 0.08 and n <= 0.45 then -- 134
						out.deadzoneLeft = n -- 135
					end -- 135
				elseif k == "deadzoneRight" then -- 135
					local n = __TS__Number(v) -- 137
					if n >= 0.08 and n <= 0.45 then -- 137
						out.deadzoneRight = n -- 138
					end -- 138
				elseif k == "touchOpacity" or k == "opacity" then -- 138
					local n = __TS__Number(v) -- 140
					if n >= 0.3 and n <= 1 then -- 140
						out.touchOpacity = n -- 141
					end -- 141
				elseif k == "touchScale" or k == "scale" then -- 141
					local n = __TS__Number(v) -- 143
					if n >= 0.75 and n <= 1.35 then -- 143
						out.touchScale = n -- 144
					end -- 144
				elseif k == "haptics" then -- 144
					out.haptics = readBool(v, out.haptics) -- 146
				elseif k == "masterVol" then -- 146
					local n = __TS__Number(v) -- 148
					if n >= 0 and n <= 1 then -- 148
						out.masterVol = n -- 149
					end -- 149
				elseif k == "bgmVol" then -- 149
					local n = __TS__Number(v) -- 151
					if n >= 0 and n <= 1 then -- 151
						out.bgmVol = n -- 152
					end -- 152
				elseif k == "sfxVol" then -- 152
					local n = __TS__Number(v) -- 154
					if n >= 0 and n <= 1 then -- 154
						out.sfxVol = n -- 155
					end -- 155
				elseif k == "voiceVol" then -- 155
					local n = __TS__Number(v) -- 157
					if n >= 0 and n <= 1 then -- 157
						out.voiceVol = n -- 158
					end -- 158
				elseif k == "fullscreen" then -- 158
					out.fullscreen = readBool(v, out.fullscreen) -- 160
				elseif k == "winWidth" then -- 160
					local n = math.floor(__TS__Number(v) + 0.5) -- 162
					if n >= 640 and n <= 7680 then -- 162
						out.winWidth = n -- 163
					end -- 163
				elseif k == "winHeight" then -- 163
					local n = math.floor(__TS__Number(v) + 0.5) -- 165
					if n >= 360 and n <= 4320 then -- 165
						out.winHeight = n -- 166
					end -- 166
				elseif k == "muted" then -- 166
					out.muted = readBool(v, out.muted) -- 168
				elseif k == "assistHints" then -- 168
					out.assistHints = readBool(v, out.assistHints) -- 170
				end -- 170
			end -- 170
			::__continue21:: -- 170
			i = i + 1 -- 115
		end -- 115
	end -- 115
end -- 112
local function readSettingsText(path) -- 175
	if not Content:exist(path) or Content:isdir(path) then -- 175
		return nil -- 176
	end -- 176
	local raw = Content:load(path) -- 177
	return raw ~= nil and __TS__StringTrim(raw) ~= "" and raw or nil -- 178
end -- 175
function ____exports.loadControlSettings() -- 181
	local out = ____exports.defaultControlSettings() -- 182
	do -- 182
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 182
			local mainPath = resolvePath(____exports.getControlSettingsFile()) -- 184
			local raw = readSettingsText(mainPath) or readSettingsText(mainPath .. ".tmp") -- 185
			if raw ~= nil then -- 185
				applyKvLines(raw, out) -- 187
				return true, out -- 188
			end -- 188
			if customControlsFile == "" then -- 188
				if isPortableLayout() then -- 188
					local legacy = readSettingsText(resolvePath(DEFAULT_CONTROLS_FILE)) -- 192
					if legacy ~= nil then -- 192
						applyKvLines(legacy, out) -- 194
						return true, out -- 195
					end -- 195
				end -- 195
				for ____, file in ipairs({LEGACY_TOUCH_FILE, LEGACY_GAMEPAD_FILE}) do -- 198
					local legacy = readSettingsText(resolvePath(file)) -- 199
					if legacy ~= nil then -- 199
						applyKvLines(legacy, out) -- 200
					end -- 200
				end -- 200
			end -- 200
		end) -- 200
		if ____try and ____hasReturned then -- 200
			return ____returnValue -- 183
		end -- 183
	end -- 183
	return out -- 206
end -- 181
function ____exports.saveControlSettings(s) -- 209
	do -- 209
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 209
			local target = resolvePath(____exports.getControlSettingsFile()) -- 211
			local dir = parentDirOf(target) -- 212
			if dir ~= "" and not Content:exist(dir) then -- 212
				Content:mkdir(dir) -- 214
			end -- 214
			local text = (((((((((((((((((((((((((((((((((((((((((((((((((((("modePref=" .. s.modePref) .. "\n") .. "aimAssist=") .. (s.aimAssist and "1" or "0")) .. "\n") .. "crouchToggle=") .. (s.crouchToggle and "1" or "0")) .. "\n") .. "gamepadLayout=") .. s.gamepadLayout) .. "\n") .. "deadzoneLeft=") .. __TS__NumberToFixed(s.deadzoneLeft, 2)) .. "\n") .. "deadzoneRight=") .. __TS__NumberToFixed(s.deadzoneRight, 2)) .. "\n") .. "touchOpacity=") .. __TS__NumberToFixed(s.touchOpacity, 2)) .. "\n") .. "touchScale=") .. __TS__NumberToFixed(s.touchScale, 2)) .. "\n") .. "haptics=") .. (s.haptics and "1" or "0")) .. "\n") .. "masterVol=") .. __TS__NumberToFixed(s.masterVol, 2)) .. "\n") .. "bgmVol=") .. __TS__NumberToFixed(s.bgmVol, 2)) .. "\n") .. "sfxVol=") .. __TS__NumberToFixed(s.sfxVol, 2)) .. "\n") .. "voiceVol=") .. __TS__NumberToFixed(s.voiceVol, 2)) .. "\n") .. "fullscreen=") .. (s.fullscreen and "1" or "0")) .. "\n") .. "winWidth=") .. tostring(math.floor(s.winWidth + 0.5))) .. "\n") .. "winHeight=") .. tostring(math.floor(s.winHeight + 0.5))) .. "\n") .. "muted=") .. (s.muted and "1" or "0")) .. "\n") .. "assistHints=") .. (s.assistHints and "1" or "0")) .. "\n" -- 216
			local tmp = target .. ".tmp" -- 235
			if Content:isdir(tmp) or Content:isdir(target) then -- 235
				return true -- 236
			end -- 236
			if Content:exist(tmp) and readSettingsText(target) == nil then -- 236
				local previous = readSettingsText(tmp) -- 239
				if previous ~= nil and (not Content:copy(tmp, target) or Content:load(target) ~= previous) then -- 239
					return true -- 240
				end -- 240
			end -- 240
			if not Content:save(tmp, text) then -- 240
				return true -- 242
			end -- 242
			local readBack = Content:load(tmp) -- 243
			if readBack ~= nil and table.concat( -- 243
				__TS__StringSplit(readBack, "\r\n"), -- 244
				"\n" -- 244
			) == text then -- 244
				Content:move(tmp, target) -- 245
			end -- 245
		end) -- 245
		if ____try and ____hasReturned then -- 245
			return ____returnValue -- 210
		end -- 210
	end -- 210
end -- 209
function ____exports.nextPrefInList(cur, list, delta) -- 252
	if delta == nil then -- 252
		delta = 1 -- 252
	end -- 252
	if #list == 0 then -- 252
		return "auto" -- 253
	end -- 253
	local idx = __TS__ArrayIndexOf(list, cur) -- 254
	local base = idx >= 0 and idx or 0 -- 255
	local len = #list -- 256
	return list[(base + delta + len) % len + 1] -- 257
end -- 252
function ____exports.nextModePref(cur, delta) -- 260
	if delta == nil then -- 260
		delta = 1 -- 260
	end -- 260
	return ____exports.nextPrefInList(cur, ____exports.MODE_PREF_ORDER, delta) -- 261
end -- 260
function ____exports.nextStepValue(cur, steps, delta) -- 264
	if delta == nil then -- 264
		delta = 1 -- 264
	end -- 264
	local bestIdx = 0 -- 265
	local bestDist = 999 -- 266
	local i = 0 -- 267
	do -- 267
		i = 0 -- 268
		while i < #steps do -- 268
			local d = math.abs(steps[i + 1] - cur) -- 269
			if d < bestDist then -- 269
				bestDist = d -- 271
				bestIdx = i -- 272
			end -- 272
			i = i + 1 -- 268
		end -- 268
	end -- 268
	local len = #steps -- 275
	return steps[(bestIdx + delta + len) % len + 1] -- 276
end -- 264
function ____exports.modePrefLabelOf(pref) -- 279
	if pref == "kbm" then -- 279
		return "键鼠" -- 280
	end -- 280
	if pref == "touch" then -- 280
		return "触屏" -- 281
	end -- 281
	if pref == "gamepad" then -- 281
		return "手柄" -- 282
	end -- 282
	return "自动" -- 283
end -- 279
function ____exports.inputModeLabelOf(mode) -- 286
	if mode == "touch" then -- 286
		return "触屏" -- 287
	end -- 287
	if mode == "gamepad" then -- 287
		return "手柄" -- 288
	end -- 288
	return "键鼠" -- 289
end -- 286
function ____exports.layoutLabelOf(layout) -- 292
	return layout == "nintendo" and "日系 B确认" or "标准 A确认" -- 293
end -- 292
function ____exports.opacityLabelOf(opacity) -- 296
	if opacity <= 0.62 then -- 296
		return "轻" -- 297
	end -- 297
	if opacity >= 0.88 then -- 297
		return "浓" -- 298
	end -- 298
	return "中" -- 299
end -- 296
function ____exports.scaleLabelOf(scale) -- 302
	if scale <= 0.93 then -- 302
		return "小" -- 303
	end -- 303
	if scale >= 1.07 then -- 303
		return "大" -- 304
	end -- 304
	return "中" -- 305
end -- 302
function ____exports.volumeLabelOf(vol) -- 308
	local pct = math.floor(math.max( -- 309
		0, -- 309
		math.min(1, vol) -- 309
	) * 100 + 0.5) -- 309
	return pct <= 0 and "静音" or tostring(pct) .. "%" -- 310
end -- 308
function ____exports.nextClampedStepValue(cur, steps, delta) -- 313
	if delta == nil then -- 313
		delta = 1 -- 313
	end -- 313
	local bestIdx = 0 -- 314
	local bestDist = 999 -- 315
	local i = 0 -- 316
	do -- 316
		i = 0 -- 317
		while i < #steps do -- 317
			local d = math.abs(steps[i + 1] - cur) -- 318
			if d < bestDist then -- 318
				bestDist = d -- 320
				bestIdx = i -- 321
			end -- 321
			i = i + 1 -- 317
		end -- 317
	end -- 317
	local clamped = math.max( -- 324
		0, -- 324
		math.min(#steps - 1, bestIdx + delta) -- 324
	) -- 324
	return steps[clamped + 1] -- 325
end -- 313
function ____exports.applyVolumeSetting(rowId, delta, s, wrap) -- 328
	if wrap == nil then -- 328
		wrap = false -- 332
	end -- 332
	local stepFn = wrap and ____exports.nextStepValue or ____exports.nextClampedStepValue -- 334
	if rowId == "masterVol" then -- 334
		s.masterVol = stepFn(s.masterVol, VOLUME_STEPS, delta) -- 336
		____exports.saveControlSettings(s) -- 337
		return true -- 338
	end -- 338
	if rowId == "bgmVol" then -- 338
		s.bgmVol = stepFn(s.bgmVol, VOLUME_STEPS, delta) -- 341
		____exports.saveControlSettings(s) -- 342
		return true -- 343
	end -- 343
	if rowId == "sfxVol" then -- 343
		s.sfxVol = stepFn(s.sfxVol, VOLUME_STEPS, delta) -- 346
		____exports.saveControlSettings(s) -- 347
		return true -- 348
	end -- 348
	if rowId == "voiceVol" then -- 348
		s.voiceVol = stepFn(s.voiceVol, VOLUME_STEPS, delta) -- 351
		____exports.saveControlSettings(s) -- 352
		return true -- 353
	end -- 353
	return false -- 355
end -- 328
function ____exports.volumeSettingText(rowId, s) -- 358
	if rowId == "masterVol" then -- 358
		return ____exports.volumeLabelOf(s.masterVol) -- 359
	end -- 359
	if rowId == "bgmVol" then -- 359
		return ____exports.volumeLabelOf(s.bgmVol) -- 360
	end -- 360
	if rowId == "sfxVol" then -- 360
		return ____exports.volumeLabelOf(s.sfxVol) -- 361
	end -- 361
	if rowId == "voiceVol" then -- 361
		return ____exports.volumeLabelOf(s.voiceVol) -- 362
	end -- 362
	return "" -- 363
end -- 358
return ____exports -- 358