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
local function applyKvLines(raw, out) -- 106
	local lines = __TS__StringSplit(raw, "\n") -- 107
	local i = 0 -- 108
	do -- 108
		i = 0 -- 109
		while i < #lines do -- 109
			do -- 109
				local line = __TS__StringTrim(lines[i + 1]) -- 110
				if line == "" or string.sub(line, 1, 1) == "#" or string.sub(line, 1, 1) == ";" then -- 110
					goto __continue18 -- 111
				end -- 111
				local eq = (string.find(line, "=", nil, true) or 0) - 1 -- 112
				if eq <= 0 then -- 112
					goto __continue18 -- 113
				end -- 113
				local k = __TS__StringTrim(__TS__StringSlice(line, 0, eq)) -- 114
				local v = __TS__StringTrim(__TS__StringSlice(line, eq + 1)) -- 115
				if k == "modePref" then -- 115
					if v == "auto" or v == "kbm" or v == "touch" or v == "gamepad" then -- 115
						out.modePref = v -- 118
					end -- 118
				elseif k == "aimAssist" then -- 118
					out.aimAssist = v == "1" or v == "true" -- 121
				elseif k == "crouchToggle" then -- 121
					out.crouchToggle = v == "1" or v == "true" -- 123
				elseif k == "gamepadLayout" or k == "layout" then -- 123
					out.gamepadLayout = v == "nintendo" and "nintendo" or "xbox" -- 125
				elseif k == "deadzoneLeft" then -- 125
					local n = __TS__Number(v) -- 127
					if n >= 0.08 and n <= 0.45 then -- 127
						out.deadzoneLeft = n -- 128
					end -- 128
				elseif k == "deadzoneRight" then -- 128
					local n = __TS__Number(v) -- 130
					if n >= 0.08 and n <= 0.45 then -- 130
						out.deadzoneRight = n -- 131
					end -- 131
				elseif k == "touchOpacity" or k == "opacity" then -- 131
					local n = __TS__Number(v) -- 133
					if n >= 0.3 and n <= 1 then -- 133
						out.touchOpacity = n -- 134
					end -- 134
				elseif k == "touchScale" or k == "scale" then -- 134
					local n = __TS__Number(v) -- 136
					if n >= 0.75 and n <= 1.35 then -- 136
						out.touchScale = n -- 137
					end -- 137
				elseif k == "haptics" then -- 137
					out.haptics = v == "1" or v == "true" -- 139
				elseif k == "masterVol" then -- 139
					local n = __TS__Number(v) -- 141
					if n >= 0 and n <= 1 then -- 141
						out.masterVol = n -- 142
					end -- 142
				elseif k == "bgmVol" then -- 142
					local n = __TS__Number(v) -- 144
					if n >= 0 and n <= 1 then -- 144
						out.bgmVol = n -- 145
					end -- 145
				elseif k == "sfxVol" then -- 145
					local n = __TS__Number(v) -- 147
					if n >= 0 and n <= 1 then -- 147
						out.sfxVol = n -- 148
					end -- 148
				elseif k == "voiceVol" then -- 148
					local n = __TS__Number(v) -- 150
					if n >= 0 and n <= 1 then -- 150
						out.voiceVol = n -- 151
					end -- 151
				elseif k == "fullscreen" then -- 151
					out.fullscreen = v == "1" or v == "true" -- 153
				elseif k == "winWidth" then -- 153
					local n = math.floor(__TS__Number(v) + 0.5) -- 155
					if n >= 640 and n <= 7680 then -- 155
						out.winWidth = n -- 156
					end -- 156
				elseif k == "winHeight" then -- 156
					local n = math.floor(__TS__Number(v) + 0.5) -- 158
					if n >= 360 and n <= 4320 then -- 158
						out.winHeight = n -- 159
					end -- 159
				elseif k == "muted" then -- 159
					out.muted = v == "1" or v == "true" -- 161
				elseif k == "assistHints" then -- 161
					out.assistHints = v == "1" or v == "true" -- 163
				end -- 163
			end -- 163
			::__continue18:: -- 163
			i = i + 1 -- 109
		end -- 109
	end -- 109
end -- 106
local function readSettingsText(path) -- 168
	if not Content:exist(path) or Content:isdir(path) then -- 168
		return nil -- 169
	end -- 169
	local raw = Content:load(path) -- 170
	return raw ~= nil and __TS__StringTrim(raw) ~= "" and raw or nil -- 171
end -- 168
function ____exports.loadControlSettings() -- 174
	local out = ____exports.defaultControlSettings() -- 175
	do -- 175
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 175
			local mainPath = resolvePath(____exports.getControlSettingsFile()) -- 177
			local raw = readSettingsText(mainPath) or readSettingsText(mainPath .. ".tmp") -- 178
			if raw ~= nil then -- 178
				applyKvLines(raw, out) -- 180
				return true, out -- 181
			end -- 181
			if customControlsFile == "" then -- 181
				if isPortableLayout() then -- 181
					local legacy = readSettingsText(resolvePath(DEFAULT_CONTROLS_FILE)) -- 185
					if legacy ~= nil then -- 185
						applyKvLines(legacy, out) -- 187
						return true, out -- 188
					end -- 188
				end -- 188
				for ____, file in ipairs({LEGACY_TOUCH_FILE, LEGACY_GAMEPAD_FILE}) do -- 191
					local legacy = readSettingsText(resolvePath(file)) -- 192
					if legacy ~= nil then -- 192
						applyKvLines(legacy, out) -- 193
					end -- 193
				end -- 193
			end -- 193
		end) -- 193
		if ____try and ____hasReturned then -- 193
			return ____returnValue -- 176
		end -- 176
	end -- 176
	return out -- 199
end -- 174
function ____exports.saveControlSettings(s) -- 202
	do -- 202
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 202
			local target = resolvePath(____exports.getControlSettingsFile()) -- 204
			local dir = parentDirOf(target) -- 205
			if dir ~= "" and not Content:exist(dir) then -- 205
				Content:mkdir(dir) -- 207
			end -- 207
			local text = (((((((((((((((((((((((((((((((((((((((((((((((((((("modePref=" .. s.modePref) .. "\n") .. "aimAssist=") .. (s.aimAssist and "1" or "0")) .. "\n") .. "crouchToggle=") .. (s.crouchToggle and "1" or "0")) .. "\n") .. "gamepadLayout=") .. s.gamepadLayout) .. "\n") .. "deadzoneLeft=") .. __TS__NumberToFixed(s.deadzoneLeft, 2)) .. "\n") .. "deadzoneRight=") .. __TS__NumberToFixed(s.deadzoneRight, 2)) .. "\n") .. "touchOpacity=") .. __TS__NumberToFixed(s.touchOpacity, 2)) .. "\n") .. "touchScale=") .. __TS__NumberToFixed(s.touchScale, 2)) .. "\n") .. "haptics=") .. (s.haptics and "1" or "0")) .. "\n") .. "masterVol=") .. __TS__NumberToFixed(s.masterVol, 2)) .. "\n") .. "bgmVol=") .. __TS__NumberToFixed(s.bgmVol, 2)) .. "\n") .. "sfxVol=") .. __TS__NumberToFixed(s.sfxVol, 2)) .. "\n") .. "voiceVol=") .. __TS__NumberToFixed(s.voiceVol, 2)) .. "\n") .. "fullscreen=") .. (s.fullscreen and "1" or "0")) .. "\n") .. "winWidth=") .. tostring(math.floor(s.winWidth + 0.5))) .. "\n") .. "winHeight=") .. tostring(math.floor(s.winHeight + 0.5))) .. "\n") .. "muted=") .. (s.muted and "1" or "0")) .. "\n") .. "assistHints=") .. (s.assistHints and "1" or "0")) .. "\n" -- 209
			local tmp = target .. ".tmp" -- 228
			if Content:isdir(tmp) or Content:isdir(target) then -- 228
				return true -- 229
			end -- 229
			if Content:exist(tmp) and readSettingsText(target) == nil then -- 229
				local previous = readSettingsText(tmp) -- 232
				if previous ~= nil and (not Content:copy(tmp, target) or Content:load(target) ~= previous) then -- 232
					return true -- 233
				end -- 233
			end -- 233
			if not Content:save(tmp, text) then -- 233
				return true -- 235
			end -- 235
			local readBack = Content:load(tmp) -- 236
			if readBack ~= nil and table.concat( -- 236
				__TS__StringSplit(readBack, "\r\n"), -- 237
				"\n" -- 237
			) == text then -- 237
				Content:move(tmp, target) -- 238
			end -- 238
		end) -- 238
		if ____try and ____hasReturned then -- 238
			return ____returnValue -- 203
		end -- 203
	end -- 203
end -- 202
function ____exports.nextPrefInList(cur, list, delta) -- 245
	if delta == nil then -- 245
		delta = 1 -- 245
	end -- 245
	if #list == 0 then -- 245
		return "auto" -- 246
	end -- 246
	local idx = __TS__ArrayIndexOf(list, cur) -- 247
	local base = idx >= 0 and idx or 0 -- 248
	local len = #list -- 249
	return list[(base + delta + len) % len + 1] -- 250
end -- 245
function ____exports.nextModePref(cur, delta) -- 253
	if delta == nil then -- 253
		delta = 1 -- 253
	end -- 253
	return ____exports.nextPrefInList(cur, ____exports.MODE_PREF_ORDER, delta) -- 254
end -- 253
function ____exports.nextStepValue(cur, steps, delta) -- 257
	if delta == nil then -- 257
		delta = 1 -- 257
	end -- 257
	local bestIdx = 0 -- 258
	local bestDist = 999 -- 259
	local i = 0 -- 260
	do -- 260
		i = 0 -- 261
		while i < #steps do -- 261
			local d = math.abs(steps[i + 1] - cur) -- 262
			if d < bestDist then -- 262
				bestDist = d -- 264
				bestIdx = i -- 265
			end -- 265
			i = i + 1 -- 261
		end -- 261
	end -- 261
	local len = #steps -- 268
	return steps[(bestIdx + delta + len) % len + 1] -- 269
end -- 257
function ____exports.modePrefLabelOf(pref) -- 272
	if pref == "kbm" then -- 272
		return "键鼠" -- 273
	end -- 273
	if pref == "touch" then -- 273
		return "触屏" -- 274
	end -- 274
	if pref == "gamepad" then -- 274
		return "手柄" -- 275
	end -- 275
	return "自动" -- 276
end -- 272
function ____exports.inputModeLabelOf(mode) -- 279
	if mode == "touch" then -- 279
		return "触屏" -- 280
	end -- 280
	if mode == "gamepad" then -- 280
		return "手柄" -- 281
	end -- 281
	return "键鼠" -- 282
end -- 279
function ____exports.layoutLabelOf(layout) -- 285
	return layout == "nintendo" and "日系 B确认" or "标准 A确认" -- 286
end -- 285
function ____exports.opacityLabelOf(opacity) -- 289
	if opacity <= 0.62 then -- 289
		return "轻" -- 290
	end -- 290
	if opacity >= 0.88 then -- 290
		return "浓" -- 291
	end -- 291
	return "中" -- 292
end -- 289
function ____exports.scaleLabelOf(scale) -- 295
	if scale <= 0.93 then -- 295
		return "小" -- 296
	end -- 296
	if scale >= 1.07 then -- 296
		return "大" -- 297
	end -- 297
	return "中" -- 298
end -- 295
function ____exports.volumeLabelOf(vol) -- 301
	local pct = math.floor(math.max( -- 302
		0, -- 302
		math.min(1, vol) -- 302
	) * 100 + 0.5) -- 302
	return pct <= 0 and "静音" or tostring(pct) .. "%" -- 303
end -- 301
function ____exports.nextClampedStepValue(cur, steps, delta) -- 306
	if delta == nil then -- 306
		delta = 1 -- 306
	end -- 306
	local bestIdx = 0 -- 307
	local bestDist = 999 -- 308
	local i = 0 -- 309
	do -- 309
		i = 0 -- 310
		while i < #steps do -- 310
			local d = math.abs(steps[i + 1] - cur) -- 311
			if d < bestDist then -- 311
				bestDist = d -- 313
				bestIdx = i -- 314
			end -- 314
			i = i + 1 -- 310
		end -- 310
	end -- 310
	local clamped = math.max( -- 317
		0, -- 317
		math.min(#steps - 1, bestIdx + delta) -- 317
	) -- 317
	return steps[clamped + 1] -- 318
end -- 306
function ____exports.applyVolumeSetting(rowId, delta, s, wrap) -- 321
	if wrap == nil then -- 321
		wrap = false -- 325
	end -- 325
	local stepFn = wrap and ____exports.nextStepValue or ____exports.nextClampedStepValue -- 327
	if rowId == "masterVol" then -- 327
		s.masterVol = stepFn(s.masterVol, VOLUME_STEPS, delta) -- 329
		____exports.saveControlSettings(s) -- 330
		return true -- 331
	end -- 331
	if rowId == "bgmVol" then -- 331
		s.bgmVol = stepFn(s.bgmVol, VOLUME_STEPS, delta) -- 334
		____exports.saveControlSettings(s) -- 335
		return true -- 336
	end -- 336
	if rowId == "sfxVol" then -- 336
		s.sfxVol = stepFn(s.sfxVol, VOLUME_STEPS, delta) -- 339
		____exports.saveControlSettings(s) -- 340
		return true -- 341
	end -- 341
	if rowId == "voiceVol" then -- 341
		s.voiceVol = stepFn(s.voiceVol, VOLUME_STEPS, delta) -- 344
		____exports.saveControlSettings(s) -- 345
		return true -- 346
	end -- 346
	return false -- 348
end -- 321
function ____exports.volumeSettingText(rowId, s) -- 351
	if rowId == "masterVol" then -- 351
		return ____exports.volumeLabelOf(s.masterVol) -- 352
	end -- 352
	if rowId == "bgmVol" then -- 352
		return ____exports.volumeLabelOf(s.bgmVol) -- 353
	end -- 353
	if rowId == "sfxVol" then -- 353
		return ____exports.volumeLabelOf(s.sfxVol) -- 354
	end -- 354
	if rowId == "voiceVol" then -- 354
		return ____exports.volumeLabelOf(s.voiceVol) -- 355
	end -- 355
	return "" -- 356
end -- 351
return ____exports -- 351