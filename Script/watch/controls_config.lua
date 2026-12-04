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
		aspectMode = "standard16x9" -- 106
	} -- 106
end -- 86
local function readBool(value, fallback) -- 110
	if value == "1" or value == "true" then -- 110
		return true -- 111
	end -- 111
	if value == "0" or value == "false" then -- 111
		return false -- 112
	end -- 112
	return fallback -- 113
end -- 110
local function applyKvLines(raw, out) -- 116
	local lines = __TS__StringSplit(raw, "\n") -- 117
	local i = 0 -- 118
	do -- 118
		i = 0 -- 119
		while i < #lines do -- 119
			do -- 119
				local line = __TS__StringTrim(lines[i + 1]) -- 120
				if line == "" or string.sub(line, 1, 1) == "#" or string.sub(line, 1, 1) == ";" then -- 120
					goto __continue21 -- 121
				end -- 121
				local eq = (string.find(line, "=", nil, true) or 0) - 1 -- 122
				if eq <= 0 then -- 122
					goto __continue21 -- 123
				end -- 123
				local k = __TS__StringTrim(__TS__StringSlice(line, 0, eq)) -- 124
				local v = __TS__StringTrim(__TS__StringSlice(line, eq + 1)) -- 125
				if v == "" then -- 125
					goto __continue21 -- 126
				end -- 126
				if k == "modePref" then -- 126
					if v == "auto" or v == "kbm" or v == "touch" or v == "gamepad" then -- 126
						out.modePref = v -- 129
					end -- 129
				elseif k == "aimAssist" then -- 129
					out.aimAssist = readBool(v, out.aimAssist) -- 132
				elseif k == "crouchToggle" then -- 132
					out.crouchToggle = readBool(v, out.crouchToggle) -- 134
				elseif k == "gamepadLayout" or k == "layout" then -- 134
					if v == "xbox" or v == "nintendo" then -- 134
						out.gamepadLayout = v -- 136
					end -- 136
				elseif k == "deadzoneLeft" then -- 136
					local n = __TS__Number(v) -- 138
					if n >= 0.08 and n <= 0.45 then -- 138
						out.deadzoneLeft = n -- 139
					end -- 139
				elseif k == "deadzoneRight" then -- 139
					local n = __TS__Number(v) -- 141
					if n >= 0.08 and n <= 0.45 then -- 141
						out.deadzoneRight = n -- 142
					end -- 142
				elseif k == "touchOpacity" or k == "opacity" then -- 142
					local n = __TS__Number(v) -- 144
					if n >= 0.3 and n <= 1 then -- 144
						out.touchOpacity = n -- 145
					end -- 145
				elseif k == "touchScale" or k == "scale" then -- 145
					local n = __TS__Number(v) -- 147
					if n >= 0.75 and n <= 1.35 then -- 147
						out.touchScale = n -- 148
					end -- 148
				elseif k == "haptics" then -- 148
					out.haptics = readBool(v, out.haptics) -- 150
				elseif k == "masterVol" then -- 150
					local n = __TS__Number(v) -- 152
					if n >= 0 and n <= 1 then -- 152
						out.masterVol = n -- 153
					end -- 153
				elseif k == "bgmVol" then -- 153
					local n = __TS__Number(v) -- 155
					if n >= 0 and n <= 1 then -- 155
						out.bgmVol = n -- 156
					end -- 156
				elseif k == "sfxVol" then -- 156
					local n = __TS__Number(v) -- 158
					if n >= 0 and n <= 1 then -- 158
						out.sfxVol = n -- 159
					end -- 159
				elseif k == "voiceVol" then -- 159
					local n = __TS__Number(v) -- 161
					if n >= 0 and n <= 1 then -- 161
						out.voiceVol = n -- 162
					end -- 162
				elseif k == "fullscreen" then -- 162
					out.fullscreen = readBool(v, out.fullscreen) -- 164
				elseif k == "winWidth" then -- 164
					local n = math.floor(__TS__Number(v) + 0.5) -- 166
					if n >= 640 and n <= 7680 then -- 166
						out.winWidth = n -- 167
					end -- 167
				elseif k == "winHeight" then -- 167
					local n = math.floor(__TS__Number(v) + 0.5) -- 169
					if n >= 360 and n <= 4320 then -- 169
						out.winHeight = n -- 170
					end -- 170
				elseif k == "muted" then -- 170
					out.muted = readBool(v, out.muted) -- 172
				elseif k == "assistHints" then -- 172
					out.assistHints = readBool(v, out.assistHints) -- 174
				elseif k == "aspectMode" then -- 174
					if v == "standard16x9" or v == "fill" then -- 174
						out.aspectMode = v -- 176
					end -- 176
				end -- 176
			end -- 176
			::__continue21:: -- 176
			i = i + 1 -- 119
		end -- 119
	end -- 119
end -- 116
local function readSettingsText(path) -- 181
	if not Content:exist(path) or Content:isdir(path) then -- 181
		return nil -- 182
	end -- 182
	local raw = Content:load(path) -- 183
	return raw ~= nil and __TS__StringTrim(raw) ~= "" and raw or nil -- 184
end -- 181
function ____exports.loadControlSettings() -- 187
	local out = ____exports.defaultControlSettings() -- 188
	do -- 188
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 188
			local mainPath = resolvePath(____exports.getControlSettingsFile()) -- 190
			local raw = readSettingsText(mainPath) or readSettingsText(mainPath .. ".tmp") -- 191
			if raw ~= nil then -- 191
				applyKvLines(raw, out) -- 193
				return true, out -- 194
			end -- 194
			if customControlsFile == "" then -- 194
				if isPortableLayout() then -- 194
					local legacy = readSettingsText(resolvePath(DEFAULT_CONTROLS_FILE)) -- 198
					if legacy ~= nil then -- 198
						applyKvLines(legacy, out) -- 200
						return true, out -- 201
					end -- 201
				end -- 201
				for ____, file in ipairs({LEGACY_TOUCH_FILE, LEGACY_GAMEPAD_FILE}) do -- 204
					local legacy = readSettingsText(resolvePath(file)) -- 205
					if legacy ~= nil then -- 205
						applyKvLines(legacy, out) -- 206
					end -- 206
				end -- 206
			end -- 206
		end) -- 206
		if ____try and ____hasReturned then -- 206
			return ____returnValue -- 189
		end -- 189
	end -- 189
	return out -- 212
end -- 187
function ____exports.saveControlSettings(s) -- 215
	do -- 215
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 215
			local target = resolvePath(____exports.getControlSettingsFile()) -- 217
			local dir = parentDirOf(target) -- 218
			if dir ~= "" and not Content:exist(dir) then -- 218
				Content:mkdir(dir) -- 220
			end -- 220
			local text = ((((((((((((((((((((((((((((((((((((((((((((((((((((((("modePref=" .. s.modePref) .. "\n") .. "aimAssist=") .. (s.aimAssist and "1" or "0")) .. "\n") .. "crouchToggle=") .. (s.crouchToggle and "1" or "0")) .. "\n") .. "gamepadLayout=") .. s.gamepadLayout) .. "\n") .. "deadzoneLeft=") .. __TS__NumberToFixed(s.deadzoneLeft, 2)) .. "\n") .. "deadzoneRight=") .. __TS__NumberToFixed(s.deadzoneRight, 2)) .. "\n") .. "touchOpacity=") .. __TS__NumberToFixed(s.touchOpacity, 2)) .. "\n") .. "touchScale=") .. __TS__NumberToFixed(s.touchScale, 2)) .. "\n") .. "haptics=") .. (s.haptics and "1" or "0")) .. "\n") .. "masterVol=") .. __TS__NumberToFixed(s.masterVol, 2)) .. "\n") .. "bgmVol=") .. __TS__NumberToFixed(s.bgmVol, 2)) .. "\n") .. "sfxVol=") .. __TS__NumberToFixed(s.sfxVol, 2)) .. "\n") .. "voiceVol=") .. __TS__NumberToFixed(s.voiceVol, 2)) .. "\n") .. "fullscreen=") .. (s.fullscreen and "1" or "0")) .. "\n") .. "winWidth=") .. tostring(math.floor(s.winWidth + 0.5))) .. "\n") .. "winHeight=") .. tostring(math.floor(s.winHeight + 0.5))) .. "\n") .. "muted=") .. (s.muted and "1" or "0")) .. "\n") .. "assistHints=") .. (s.assistHints and "1" or "0")) .. "\n") .. "aspectMode=") .. s.aspectMode) .. "\n" -- 222
			local tmp = target .. ".tmp" -- 242
			if Content:isdir(tmp) or Content:isdir(target) then -- 242
				return true -- 243
			end -- 243
			if Content:exist(tmp) and readSettingsText(target) == nil then -- 243
				local previous = readSettingsText(tmp) -- 246
				if previous ~= nil and (not Content:copy(tmp, target) or Content:load(target) ~= previous) then -- 246
					return true -- 247
				end -- 247
			end -- 247
			if not Content:save(tmp, text) then -- 247
				return true -- 249
			end -- 249
			local readBack = Content:load(tmp) -- 250
			if readBack ~= nil and table.concat( -- 250
				__TS__StringSplit(readBack, "\r\n"), -- 251
				"\n" -- 251
			) == text then -- 251
				Content:move(tmp, target) -- 252
			end -- 252
		end) -- 252
		if ____try and ____hasReturned then -- 252
			return ____returnValue -- 216
		end -- 216
	end -- 216
end -- 215
function ____exports.nextPrefInList(cur, list, delta) -- 259
	if delta == nil then -- 259
		delta = 1 -- 259
	end -- 259
	if #list == 0 then -- 259
		return "auto" -- 260
	end -- 260
	local idx = __TS__ArrayIndexOf(list, cur) -- 261
	local base = idx >= 0 and idx or 0 -- 262
	local len = #list -- 263
	return list[(base + delta + len) % len + 1] -- 264
end -- 259
function ____exports.nextModePref(cur, delta) -- 267
	if delta == nil then -- 267
		delta = 1 -- 267
	end -- 267
	return ____exports.nextPrefInList(cur, ____exports.MODE_PREF_ORDER, delta) -- 268
end -- 267
function ____exports.nextStepValue(cur, steps, delta) -- 271
	if delta == nil then -- 271
		delta = 1 -- 271
	end -- 271
	local bestIdx = 0 -- 272
	local bestDist = 999 -- 273
	local i = 0 -- 274
	do -- 274
		i = 0 -- 275
		while i < #steps do -- 275
			local d = math.abs(steps[i + 1] - cur) -- 276
			if d < bestDist then -- 276
				bestDist = d -- 278
				bestIdx = i -- 279
			end -- 279
			i = i + 1 -- 275
		end -- 275
	end -- 275
	local len = #steps -- 282
	return steps[(bestIdx + delta + len) % len + 1] -- 283
end -- 271
function ____exports.modePrefLabelOf(pref) -- 286
	if pref == "kbm" then -- 286
		return "键鼠" -- 287
	end -- 287
	if pref == "touch" then -- 287
		return "触屏" -- 288
	end -- 288
	if pref == "gamepad" then -- 288
		return "手柄" -- 289
	end -- 289
	return "自动" -- 290
end -- 286
function ____exports.modeLockLabelOf(pref) -- 293
	return pref == "auto" and "关（自动切换）" or "开（已锁定）" -- 294
end -- 293
function ____exports.modePauseBadgeOf(pref) -- 297
	return pref == "auto" and "自动" or "锁定" .. ____exports.modePrefLabelOf(pref) -- 298
end -- 297
function ____exports.inputModeLabelOf(mode) -- 301
	if mode == "touch" then -- 301
		return "触屏" -- 302
	end -- 302
	if mode == "gamepad" then -- 302
		return "手柄" -- 303
	end -- 303
	return "键鼠" -- 304
end -- 301
function ____exports.layoutLabelOf(layout) -- 307
	return layout == "nintendo" and "日系 B确认" or "标准 A确认" -- 308
end -- 307
function ____exports.aspectModeLabelOf(mode) -- 311
	return mode == "fill" and "铺满全屏" or "标准 16:9" -- 312
end -- 311
function ____exports.opacityLabelOf(opacity) -- 315
	if opacity <= 0.62 then -- 315
		return "轻" -- 316
	end -- 316
	if opacity >= 0.88 then -- 316
		return "浓" -- 317
	end -- 317
	return "中" -- 318
end -- 315
function ____exports.scaleLabelOf(scale) -- 321
	if scale <= 0.93 then -- 321
		return "小" -- 322
	end -- 322
	if scale >= 1.07 then -- 322
		return "大" -- 323
	end -- 323
	return "中" -- 324
end -- 321
function ____exports.volumeLabelOf(vol) -- 327
	local pct = math.floor(math.max( -- 328
		0, -- 328
		math.min(1, vol) -- 328
	) * 100 + 0.5) -- 328
	return pct <= 0 and "静音" or tostring(pct) .. "%" -- 329
end -- 327
function ____exports.nextClampedStepValue(cur, steps, delta) -- 332
	if delta == nil then -- 332
		delta = 1 -- 332
	end -- 332
	local bestIdx = 0 -- 333
	local bestDist = 999 -- 334
	local i = 0 -- 335
	do -- 335
		i = 0 -- 336
		while i < #steps do -- 336
			local d = math.abs(steps[i + 1] - cur) -- 337
			if d < bestDist then -- 337
				bestDist = d -- 339
				bestIdx = i -- 340
			end -- 340
			i = i + 1 -- 336
		end -- 336
	end -- 336
	local clamped = math.max( -- 343
		0, -- 343
		math.min(#steps - 1, bestIdx + delta) -- 343
	) -- 343
	return steps[clamped + 1] -- 344
end -- 332
function ____exports.applyVolumeSetting(rowId, delta, s, wrap) -- 347
	if wrap == nil then -- 347
		wrap = false -- 351
	end -- 351
	local stepFn = wrap and ____exports.nextStepValue or ____exports.nextClampedStepValue -- 353
	if rowId == "masterVol" then -- 353
		s.masterVol = stepFn(s.masterVol, VOLUME_STEPS, delta) -- 355
		____exports.saveControlSettings(s) -- 356
		return true -- 357
	end -- 357
	if rowId == "bgmVol" then -- 357
		s.bgmVol = stepFn(s.bgmVol, VOLUME_STEPS, delta) -- 360
		____exports.saveControlSettings(s) -- 361
		return true -- 362
	end -- 362
	if rowId == "sfxVol" then -- 362
		s.sfxVol = stepFn(s.sfxVol, VOLUME_STEPS, delta) -- 365
		____exports.saveControlSettings(s) -- 366
		return true -- 367
	end -- 367
	if rowId == "voiceVol" then -- 367
		s.voiceVol = stepFn(s.voiceVol, VOLUME_STEPS, delta) -- 370
		____exports.saveControlSettings(s) -- 371
		return true -- 372
	end -- 372
	return false -- 374
end -- 347
function ____exports.volumeSettingText(rowId, s) -- 377
	if rowId == "masterVol" then -- 377
		return ____exports.volumeLabelOf(s.masterVol) -- 378
	end -- 378
	if rowId == "bgmVol" then -- 378
		return ____exports.volumeLabelOf(s.bgmVol) -- 379
	end -- 379
	if rowId == "sfxVol" then -- 379
		return ____exports.volumeLabelOf(s.sfxVol) -- 380
	end -- 380
	if rowId == "voiceVol" then -- 380
		return ____exports.volumeLabelOf(s.voiceVol) -- 381
	end -- 381
	return "" -- 382
end -- 377
return ____exports -- 377