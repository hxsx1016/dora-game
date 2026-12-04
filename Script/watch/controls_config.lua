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
local DEFAULT_CONTROLS_FILE = "watch-save/controls.txt" -- 34
local PORTABLE_SETTINGS_FILE = "settings.ini" -- 35
local LEGACY_TOUCH_FILE = "watch-save/touch.txt" -- 36
local LEGACY_GAMEPAD_FILE = "watch-save/gamepad.txt" -- 37
local customControlsFile = "" -- 39
local function isPortableLayout() -- 41
	local cfg = getReleaseConfig() -- 42
	return cfg ~= nil and cfg.saveLayout == "portable" -- 43
end -- 41
function ____exports.setControlSettingsFile(path) -- 46
	customControlsFile = path -- 47
end -- 46
function ____exports.getControlSettingsFile() -- 50
	if customControlsFile ~= "" then -- 50
		return customControlsFile -- 52
	end -- 52
	return isPortableLayout() and PORTABLE_SETTINGS_FILE or DEFAULT_CONTROLS_FILE -- 54
end -- 50
local function isAbsolutePath(p) -- 57
	if #p == 0 then -- 57
		return false -- 58
	end -- 58
	if string.sub(p, 1, 1) == "/" or string.sub(p, 1, 1) == "\\" then -- 58
		return true -- 59
	end -- 59
	return #p >= 2 and string.sub(p, 2, 2) == ":" -- 60
end -- 57
local function resolvePath(rel) -- 63
	if isAbsolutePath(rel) then -- 63
		return rel -- 65
	end -- 65
	local base = Content.writablePath -- 67
	local sep = (string.find(base, "\\", nil, true) or 0) - 1 >= 0 and (string.find(base, "/", nil, true) or 0) - 1 < 0 and "\\" or "/" -- 68
	local normRel = sep == "\\" and table.concat( -- 69
		__TS__StringSplit(rel, "/"), -- 69
		"\\" -- 69
	) or rel -- 69
	local trimmed = (__TS__StringEndsWith(base, "/") or __TS__StringEndsWith(base, "\\")) and string.sub(base, 1, -2) or base -- 70
	return (trimmed .. sep) .. normRel -- 71
end -- 63
local function parentDirOf(p) -- 74
	local i = #p - 1 -- 75
	do -- 75
		while i >= 0 do -- 75
			local ch = __TS__StringCharAt(p, i) -- 77
			if ch == "/" or ch == "\\" then -- 77
				return __TS__StringSlice(p, 0, i) -- 79
			end -- 79
			i = i - 1 -- 76
		end -- 76
	end -- 76
	return "" -- 82
end -- 74
function ____exports.defaultControlSettings() -- 85
	return { -- 86
		modePref = "auto", -- 87
		aimAssist = true, -- 88
		crouchToggle = false, -- 89
		gamepadLayout = "xbox", -- 90
		deadzoneLeft = 0.22, -- 91
		deadzoneRight = 0.18, -- 92
		touchOpacity = 0.78, -- 93
		touchScale = 1, -- 94
		haptics = true, -- 95
		masterVol = 1, -- 96
		bgmVol = 0.8, -- 97
		sfxVol = 0.9, -- 98
		voiceVol = 1, -- 99
		fullscreen = false, -- 100
		winWidth = 0, -- 101
		winHeight = 0, -- 102
		muted = false, -- 103
		assistHints = true, -- 104
		aspectMode = "standard16x9" -- 105
	} -- 105
end -- 85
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
	local i = 0 -- 117
	do -- 117
		i = 0 -- 118
		while i < #lines do -- 118
			do -- 118
				local line = __TS__StringTrim(lines[i + 1]) -- 119
				if line == "" or string.sub(line, 1, 1) == "#" or string.sub(line, 1, 1) == ";" then -- 119
					goto __continue21 -- 120
				end -- 120
				local eq = (string.find(line, "=", nil, true) or 0) - 1 -- 121
				if eq <= 0 then -- 121
					goto __continue21 -- 122
				end -- 122
				local k = __TS__StringTrim(__TS__StringSlice(line, 0, eq)) -- 123
				local v = __TS__StringTrim(__TS__StringSlice(line, eq + 1)) -- 124
				if v == "" then -- 124
					goto __continue21 -- 125
				end -- 125
				if k == "modePref" then -- 125
					if v == "auto" or v == "kbm" or v == "touch" or v == "gamepad" then -- 125
						out.modePref = v -- 128
					end -- 128
				elseif k == "aimAssist" then -- 128
					out.aimAssist = readBool(v, out.aimAssist) -- 131
				elseif k == "crouchToggle" then -- 131
					out.crouchToggle = readBool(v, out.crouchToggle) -- 133
				elseif k == "gamepadLayout" or k == "layout" then -- 133
					if v == "xbox" or v == "nintendo" then -- 133
						out.gamepadLayout = v -- 135
					end -- 135
				elseif k == "deadzoneLeft" then -- 135
					local n = __TS__Number(v) -- 137
					if n >= 0.08 and n <= 0.45 then -- 137
						out.deadzoneLeft = n -- 138
					end -- 138
				elseif k == "deadzoneRight" then -- 138
					local n = __TS__Number(v) -- 140
					if n >= 0.08 and n <= 0.45 then -- 140
						out.deadzoneRight = n -- 141
					end -- 141
				elseif k == "touchOpacity" or k == "opacity" then -- 141
					local n = __TS__Number(v) -- 143
					if n >= 0.3 and n <= 1 then -- 143
						out.touchOpacity = n -- 144
					end -- 144
				elseif k == "touchScale" or k == "scale" then -- 144
					local n = __TS__Number(v) -- 146
					if n >= 0.75 and n <= 1.35 then -- 146
						out.touchScale = n -- 147
					end -- 147
				elseif k == "haptics" then -- 147
					out.haptics = readBool(v, out.haptics) -- 149
				elseif k == "masterVol" then -- 149
					local n = __TS__Number(v) -- 151
					if n >= 0 and n <= 1 then -- 151
						out.masterVol = n -- 152
					end -- 152
				elseif k == "bgmVol" then -- 152
					local n = __TS__Number(v) -- 154
					if n >= 0 and n <= 1 then -- 154
						out.bgmVol = n -- 155
					end -- 155
				elseif k == "sfxVol" then -- 155
					local n = __TS__Number(v) -- 157
					if n >= 0 and n <= 1 then -- 157
						out.sfxVol = n -- 158
					end -- 158
				elseif k == "voiceVol" then -- 158
					local n = __TS__Number(v) -- 160
					if n >= 0 and n <= 1 then -- 160
						out.voiceVol = n -- 161
					end -- 161
				elseif k == "fullscreen" then -- 161
					out.fullscreen = readBool(v, out.fullscreen) -- 163
				elseif k == "winWidth" then -- 163
					local n = math.floor(__TS__Number(v) + 0.5) -- 165
					if n >= 640 and n <= 7680 then -- 165
						out.winWidth = n -- 166
					end -- 166
				elseif k == "winHeight" then -- 166
					local n = math.floor(__TS__Number(v) + 0.5) -- 168
					if n >= 360 and n <= 4320 then -- 168
						out.winHeight = n -- 169
					end -- 169
				elseif k == "muted" then -- 169
					out.muted = readBool(v, out.muted) -- 171
				elseif k == "assistHints" then -- 171
					out.assistHints = readBool(v, out.assistHints) -- 173
				elseif k == "aspectMode" then -- 173
					if v == "standard16x9" or v == "fill" then -- 173
						out.aspectMode = v -- 175
					end -- 175
				end -- 175
			end -- 175
			::__continue21:: -- 175
			i = i + 1 -- 118
		end -- 118
	end -- 118
end -- 115
local function readSettingsText(path) -- 180
	if not Content:exist(path) or Content:isdir(path) then -- 180
		return nil -- 181
	end -- 181
	local raw = Content:load(path) -- 182
	return raw ~= nil and __TS__StringTrim(raw) ~= "" and raw or nil -- 183
end -- 180
function ____exports.loadControlSettings() -- 186
	local out = ____exports.defaultControlSettings() -- 187
	do -- 187
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 187
			local mainPath = resolvePath(____exports.getControlSettingsFile()) -- 189
			local raw = readSettingsText(mainPath) or readSettingsText(mainPath .. ".tmp") -- 190
			if raw ~= nil then -- 190
				applyKvLines(raw, out) -- 192
				return true, out -- 193
			end -- 193
			if customControlsFile == "" then -- 193
				if isPortableLayout() then -- 193
					local legacy = readSettingsText(resolvePath(DEFAULT_CONTROLS_FILE)) -- 197
					if legacy ~= nil then -- 197
						applyKvLines(legacy, out) -- 199
						return true, out -- 200
					end -- 200
				end -- 200
				for ____, file in ipairs({LEGACY_TOUCH_FILE, LEGACY_GAMEPAD_FILE}) do -- 203
					local legacy = readSettingsText(resolvePath(file)) -- 204
					if legacy ~= nil then -- 204
						applyKvLines(legacy, out) -- 205
					end -- 205
				end -- 205
			end -- 205
		end) -- 205
		if ____try and ____hasReturned then -- 205
			return ____returnValue -- 188
		end -- 188
	end -- 188
	return out -- 211
end -- 186
function ____exports.saveControlSettings(s) -- 214
	do -- 214
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 214
			local target = resolvePath(____exports.getControlSettingsFile()) -- 216
			local dir = parentDirOf(target) -- 217
			if dir ~= "" and not Content:exist(dir) then -- 217
				Content:mkdir(dir) -- 219
			end -- 219
			local text = ((((((((((((((((((((((((((((((((((((((((((((((((((((((("modePref=" .. s.modePref) .. "\n") .. "aimAssist=") .. (s.aimAssist and "1" or "0")) .. "\n") .. "crouchToggle=") .. (s.crouchToggle and "1" or "0")) .. "\n") .. "gamepadLayout=") .. s.gamepadLayout) .. "\n") .. "deadzoneLeft=") .. __TS__NumberToFixed(s.deadzoneLeft, 2)) .. "\n") .. "deadzoneRight=") .. __TS__NumberToFixed(s.deadzoneRight, 2)) .. "\n") .. "touchOpacity=") .. __TS__NumberToFixed(s.touchOpacity, 2)) .. "\n") .. "touchScale=") .. __TS__NumberToFixed(s.touchScale, 2)) .. "\n") .. "haptics=") .. (s.haptics and "1" or "0")) .. "\n") .. "masterVol=") .. __TS__NumberToFixed(s.masterVol, 2)) .. "\n") .. "bgmVol=") .. __TS__NumberToFixed(s.bgmVol, 2)) .. "\n") .. "sfxVol=") .. __TS__NumberToFixed(s.sfxVol, 2)) .. "\n") .. "voiceVol=") .. __TS__NumberToFixed(s.voiceVol, 2)) .. "\n") .. "fullscreen=") .. (s.fullscreen and "1" or "0")) .. "\n") .. "winWidth=") .. tostring(math.floor(s.winWidth + 0.5))) .. "\n") .. "winHeight=") .. tostring(math.floor(s.winHeight + 0.5))) .. "\n") .. "muted=") .. (s.muted and "1" or "0")) .. "\n") .. "assistHints=") .. (s.assistHints and "1" or "0")) .. "\n") .. "aspectMode=") .. s.aspectMode) .. "\n" -- 221
			local tmp = target .. ".tmp" -- 241
			if Content:isdir(tmp) or Content:isdir(target) then -- 241
				return true -- 242
			end -- 242
			if Content:exist(tmp) and readSettingsText(target) == nil then -- 242
				local previous = readSettingsText(tmp) -- 245
				if previous ~= nil and (not Content:copy(tmp, target) or Content:load(target) ~= previous) then -- 245
					return true -- 246
				end -- 246
			end -- 246
			if not Content:save(tmp, text) then -- 246
				return true -- 248
			end -- 248
			local readBack = Content:load(tmp) -- 249
			if readBack ~= nil and table.concat( -- 249
				__TS__StringSplit(readBack, "\r\n"), -- 250
				"\n" -- 250
			) == text then -- 250
				Content:move(tmp, target) -- 251
			end -- 251
		end) -- 251
		if ____try and ____hasReturned then -- 251
			return ____returnValue -- 215
		end -- 215
	end -- 215
end -- 214
function ____exports.nextPrefInList(cur, list, delta) -- 258
	if delta == nil then -- 258
		delta = 1 -- 258
	end -- 258
	if #list == 0 then -- 258
		return "auto" -- 259
	end -- 259
	local idx = __TS__ArrayIndexOf(list, cur) -- 260
	local base = idx >= 0 and idx or 0 -- 261
	local len = #list -- 262
	return list[(base + delta + len) % len + 1] -- 263
end -- 258
function ____exports.nextModePref(cur, delta) -- 266
	if delta == nil then -- 266
		delta = 1 -- 266
	end -- 266
	return ____exports.nextPrefInList(cur, ____exports.MODE_PREF_ORDER, delta) -- 267
end -- 266
function ____exports.nextStepValue(cur, steps, delta) -- 270
	if delta == nil then -- 270
		delta = 1 -- 270
	end -- 270
	local bestIdx = 0 -- 271
	local bestDist = 999 -- 272
	local i = 0 -- 273
	do -- 273
		i = 0 -- 274
		while i < #steps do -- 274
			local d = math.abs(steps[i + 1] - cur) -- 275
			if d < bestDist then -- 275
				bestDist = d -- 277
				bestIdx = i -- 278
			end -- 278
			i = i + 1 -- 274
		end -- 274
	end -- 274
	local len = #steps -- 281
	return steps[(bestIdx + delta + len) % len + 1] -- 282
end -- 270
function ____exports.modePrefLabelOf(pref) -- 285
	if pref == "kbm" then -- 285
		return "键鼠" -- 286
	end -- 286
	if pref == "touch" then -- 286
		return "触屏" -- 287
	end -- 287
	if pref == "gamepad" then -- 287
		return "手柄" -- 288
	end -- 288
	return "自动" -- 289
end -- 285
function ____exports.inputModeLabelOf(mode) -- 292
	if mode == "touch" then -- 292
		return "触屏" -- 293
	end -- 293
	if mode == "gamepad" then -- 293
		return "手柄" -- 294
	end -- 294
	return "键鼠" -- 295
end -- 292
function ____exports.layoutLabelOf(layout) -- 298
	return layout == "nintendo" and "日系 B确认" or "标准 A确认" -- 299
end -- 298
function ____exports.aspectModeLabelOf(mode) -- 302
	return mode == "fill" and "铺满全屏" or "标准 16:9" -- 303
end -- 302
function ____exports.opacityLabelOf(opacity) -- 306
	if opacity <= 0.62 then -- 306
		return "轻" -- 307
	end -- 307
	if opacity >= 0.88 then -- 307
		return "浓" -- 308
	end -- 308
	return "中" -- 309
end -- 306
function ____exports.scaleLabelOf(scale) -- 312
	if scale <= 0.93 then -- 312
		return "小" -- 313
	end -- 313
	if scale >= 1.07 then -- 313
		return "大" -- 314
	end -- 314
	return "中" -- 315
end -- 312
function ____exports.volumeLabelOf(vol) -- 318
	local pct = math.floor(math.max( -- 319
		0, -- 319
		math.min(1, vol) -- 319
	) * 100 + 0.5) -- 319
	return pct <= 0 and "静音" or tostring(pct) .. "%" -- 320
end -- 318
function ____exports.nextClampedStepValue(cur, steps, delta) -- 323
	if delta == nil then -- 323
		delta = 1 -- 323
	end -- 323
	local bestIdx = 0 -- 324
	local bestDist = 999 -- 325
	local i = 0 -- 326
	do -- 326
		i = 0 -- 327
		while i < #steps do -- 327
			local d = math.abs(steps[i + 1] - cur) -- 328
			if d < bestDist then -- 328
				bestDist = d -- 330
				bestIdx = i -- 331
			end -- 331
			i = i + 1 -- 327
		end -- 327
	end -- 327
	local clamped = math.max( -- 334
		0, -- 334
		math.min(#steps - 1, bestIdx + delta) -- 334
	) -- 334
	return steps[clamped + 1] -- 335
end -- 323
function ____exports.applyVolumeSetting(rowId, delta, s, wrap) -- 338
	if wrap == nil then -- 338
		wrap = false -- 342
	end -- 342
	local stepFn = wrap and ____exports.nextStepValue or ____exports.nextClampedStepValue -- 344
	if rowId == "masterVol" then -- 344
		s.masterVol = stepFn(s.masterVol, VOLUME_STEPS, delta) -- 346
		____exports.saveControlSettings(s) -- 347
		return true -- 348
	end -- 348
	if rowId == "bgmVol" then -- 348
		s.bgmVol = stepFn(s.bgmVol, VOLUME_STEPS, delta) -- 351
		____exports.saveControlSettings(s) -- 352
		return true -- 353
	end -- 353
	if rowId == "sfxVol" then -- 353
		s.sfxVol = stepFn(s.sfxVol, VOLUME_STEPS, delta) -- 356
		____exports.saveControlSettings(s) -- 357
		return true -- 358
	end -- 358
	if rowId == "voiceVol" then -- 358
		s.voiceVol = stepFn(s.voiceVol, VOLUME_STEPS, delta) -- 361
		____exports.saveControlSettings(s) -- 362
		return true -- 363
	end -- 363
	return false -- 365
end -- 338
function ____exports.volumeSettingText(rowId, s) -- 368
	if rowId == "masterVol" then -- 368
		return ____exports.volumeLabelOf(s.masterVol) -- 369
	end -- 369
	if rowId == "bgmVol" then -- 369
		return ____exports.volumeLabelOf(s.bgmVol) -- 370
	end -- 370
	if rowId == "sfxVol" then -- 370
		return ____exports.volumeLabelOf(s.sfxVol) -- 371
	end -- 371
	if rowId == "voiceVol" then -- 371
		return ____exports.volumeLabelOf(s.voiceVol) -- 372
	end -- 372
	return "" -- 373
end -- 368
return ____exports -- 368