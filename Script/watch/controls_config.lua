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
	if customControlsFile ~= "" then -- 52
		return customControlsFile -- 53
	end -- 53
	return isPortableLayout() and PORTABLE_SETTINGS_FILE or DEFAULT_CONTROLS_FILE -- 55
end -- 51
local function isAbsolutePath(p) -- 58
	if #p == 0 then -- 59
		return false -- 59
	end -- 59
	if string.sub(p, 1, 1) == "/" or string.sub(p, 1, 1) == "\\" then -- 60
		return true -- 60
	end -- 60
	return #p >= 2 and string.sub(p, 2, 2) == ":" -- 61
end -- 58
local function resolvePath(rel) -- 64
	if isAbsolutePath(rel) then -- 65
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
		while i >= 0 do -- 77
			local ch = __TS__StringCharAt(p, i) -- 78
			if ch == "/" or ch == "\\" then -- 79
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
		tutorialPrompted = false, -- 107
		reloadTipSeen = false, -- 108
		craftTipSeen = false -- 109
	} -- 109
end -- 86
local function readBool(value, fallback) -- 113
	if value == "1" or value == "true" then -- 114
		return true -- 114
	end -- 114
	if value == "0" or value == "false" then -- 115
		return false -- 115
	end -- 115
	return fallback -- 116
end -- 113
local function applyKvLines(raw, out) -- 119
	local lines = __TS__StringSplit(raw, "\n") -- 120
	local i = 0 -- 121
	do -- 121
		i = 0 -- 122
		while i < #lines do -- 122
			do -- 122
				local line = __TS__StringTrim(lines[i + 1]) -- 123
				if line == "" or string.sub(line, 1, 1) == "#" or string.sub(line, 1, 1) == ";" then -- 124
					goto __continue21 -- 124
				end -- 124
				local eq = (string.find(line, "=", nil, true) or 0) - 1 -- 125
				if eq <= 0 then -- 126
					goto __continue21 -- 126
				end -- 126
				local k = __TS__StringTrim(__TS__StringSlice(line, 0, eq)) -- 127
				local v = __TS__StringTrim(__TS__StringSlice(line, eq + 1)) -- 128
				if v == "" then -- 129
					goto __continue21 -- 129
				end -- 129
				if k == "modePref" then -- 130
					if v == "auto" or v == "kbm" or v == "touch" or v == "gamepad" then -- 131
						out.modePref = v -- 132
					end -- 132
				elseif k == "aimAssist" then -- 134
					out.aimAssist = readBool(v, out.aimAssist) -- 135
				elseif k == "crouchToggle" then -- 136
					out.crouchToggle = readBool(v, out.crouchToggle) -- 137
				elseif k == "gamepadLayout" or k == "layout" then -- 138
					if v == "xbox" or v == "nintendo" then -- 139
						out.gamepadLayout = v -- 139
					end -- 139
				elseif k == "deadzoneLeft" then -- 140
					local n = __TS__Number(v) -- 141
					if n >= 0.08 and n <= 0.45 then -- 142
						out.deadzoneLeft = n -- 142
					end -- 142
				elseif k == "deadzoneRight" then -- 143
					local n = __TS__Number(v) -- 144
					if n >= 0.08 and n <= 0.45 then -- 145
						out.deadzoneRight = n -- 145
					end -- 145
				elseif k == "touchOpacity" or k == "opacity" then -- 146
					local n = __TS__Number(v) -- 147
					if n >= 0.3 and n <= 1 then -- 148
						out.touchOpacity = n -- 148
					end -- 148
				elseif k == "touchScale" or k == "scale" then -- 149
					local n = __TS__Number(v) -- 150
					if n >= 0.75 and n <= 1.35 then -- 151
						out.touchScale = n -- 151
					end -- 151
				elseif k == "haptics" then -- 152
					out.haptics = readBool(v, out.haptics) -- 153
				elseif k == "masterVol" then -- 154
					local n = __TS__Number(v) -- 155
					if n >= 0 and n <= 1 then -- 156
						out.masterVol = n -- 156
					end -- 156
				elseif k == "bgmVol" then -- 157
					local n = __TS__Number(v) -- 158
					if n >= 0 and n <= 1 then -- 159
						out.bgmVol = n -- 159
					end -- 159
				elseif k == "sfxVol" then -- 160
					local n = __TS__Number(v) -- 161
					if n >= 0 and n <= 1 then -- 162
						out.sfxVol = n -- 162
					end -- 162
				elseif k == "voiceVol" then -- 163
					local n = __TS__Number(v) -- 164
					if n >= 0 and n <= 1 then -- 165
						out.voiceVol = n -- 165
					end -- 165
				elseif k == "fullscreen" then -- 166
					out.fullscreen = readBool(v, out.fullscreen) -- 167
				elseif k == "winWidth" then -- 168
					local n = math.floor(__TS__Number(v) + 0.5) -- 169
					if n >= 640 and n <= 7680 then -- 170
						out.winWidth = n -- 170
					end -- 170
				elseif k == "winHeight" then -- 171
					local n = math.floor(__TS__Number(v) + 0.5) -- 172
					if n >= 360 and n <= 4320 then -- 173
						out.winHeight = n -- 173
					end -- 173
				elseif k == "muted" then -- 174
					out.muted = readBool(v, out.muted) -- 175
				elseif k == "assistHints" then -- 176
					out.assistHints = readBool(v, out.assistHints) -- 177
				elseif k == "aspectMode" then -- 178
					if v == "standard16x9" or v == "fill" then -- 179
						out.aspectMode = v -- 179
					end -- 179
				elseif k == "tutorialPrompted" then -- 180
					out.tutorialPrompted = readBool(v, out.tutorialPrompted) -- 181
				elseif k == "reloadTipSeen" then -- 182
					out.reloadTipSeen = readBool(v, out.reloadTipSeen) -- 183
				elseif k == "craftTipSeen" then -- 184
					out.craftTipSeen = readBool(v, out.craftTipSeen) -- 185
				end -- 185
			end -- 185
			::__continue21:: -- 185
			i = i + 1 -- 122
		end -- 122
	end -- 122
end -- 119
local function readSettingsText(path) -- 190
	if not Content:exist(path) or Content:isdir(path) then -- 191
		return nil -- 191
	end -- 191
	local raw = Content:load(path) -- 192
	return raw ~= nil and __TS__StringTrim(raw) ~= "" and raw or nil -- 193
end -- 190
function ____exports.loadControlSettings() -- 196
	local out = ____exports.defaultControlSettings() -- 197
	do -- 197
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 197
			local mainPath = resolvePath(____exports.getControlSettingsFile()) -- 199
			local raw = readSettingsText(mainPath) or readSettingsText(mainPath .. ".tmp") -- 200
			if raw ~= nil then -- 201
				applyKvLines(raw, out) -- 202
				return true, out -- 203
			end -- 203
			if customControlsFile == "" then -- 205
				if isPortableLayout() then -- 206
					local legacy = readSettingsText(resolvePath(DEFAULT_CONTROLS_FILE)) -- 207
					if legacy ~= nil then -- 208
						applyKvLines(legacy, out) -- 209
						return true, out -- 210
					end -- 210
				end -- 210
				for ____, file in ipairs({LEGACY_TOUCH_FILE, LEGACY_GAMEPAD_FILE}) do -- 213
					local legacy = readSettingsText(resolvePath(file)) -- 214
					if legacy ~= nil then -- 215
						applyKvLines(legacy, out) -- 215
					end -- 215
				end -- 215
			end -- 215
		end) -- 215
		if ____try and ____hasReturned then -- 215
			return ____returnValue -- 198
		end -- 198
	end -- 198
	return out -- 221
end -- 196
function ____exports.saveControlSettings(s) -- 224
	do -- 224
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 224
			local target = resolvePath(____exports.getControlSettingsFile()) -- 226
			local dir = parentDirOf(target) -- 227
			if dir ~= "" and not Content:exist(dir) then -- 228
				Content:mkdir(dir) -- 229
			end -- 229
			local text = (((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((("modePref=" .. s.modePref) .. "\n") .. "aimAssist=") .. (s.aimAssist and "1" or "0")) .. "\n") .. "crouchToggle=") .. (s.crouchToggle and "1" or "0")) .. "\n") .. "gamepadLayout=") .. s.gamepadLayout) .. "\n") .. "deadzoneLeft=") .. __TS__NumberToFixed(s.deadzoneLeft, 2)) .. "\n") .. "deadzoneRight=") .. __TS__NumberToFixed(s.deadzoneRight, 2)) .. "\n") .. "touchOpacity=") .. __TS__NumberToFixed(s.touchOpacity, 2)) .. "\n") .. "touchScale=") .. __TS__NumberToFixed(s.touchScale, 2)) .. "\n") .. "haptics=") .. (s.haptics and "1" or "0")) .. "\n") .. "masterVol=") .. __TS__NumberToFixed(s.masterVol, 2)) .. "\n") .. "bgmVol=") .. __TS__NumberToFixed(s.bgmVol, 2)) .. "\n") .. "sfxVol=") .. __TS__NumberToFixed(s.sfxVol, 2)) .. "\n") .. "voiceVol=") .. __TS__NumberToFixed(s.voiceVol, 2)) .. "\n") .. "fullscreen=") .. (s.fullscreen and "1" or "0")) .. "\n") .. "winWidth=") .. tostring(math.floor(s.winWidth + 0.5))) .. "\n") .. "winHeight=") .. tostring(math.floor(s.winHeight + 0.5))) .. "\n") .. "muted=") .. (s.muted and "1" or "0")) .. "\n") .. "assistHints=") .. (s.assistHints and "1" or "0")) .. "\n") .. "aspectMode=") .. s.aspectMode) .. "\n") .. "tutorialPrompted=") .. (s.tutorialPrompted and "1" or "0")) .. "\n") .. "reloadTipSeen=") .. (s.reloadTipSeen and "1" or "0")) .. "\n") .. "craftTipSeen=") .. (s.craftTipSeen and "1" or "0")) .. "\n" -- 231
			local tmp = target .. ".tmp" -- 254
			if Content:isdir(tmp) or Content:isdir(target) then -- 255
				return true -- 255
			end -- 255
			if Content:exist(tmp) and readSettingsText(target) == nil then -- 257
				local previous = readSettingsText(tmp) -- 258
				if previous ~= nil and (not Content:copy(tmp, target) or Content:load(target) ~= previous) then -- 259
					return true -- 259
				end -- 259
			end -- 259
			if not Content:save(tmp, text) then -- 261
				return true -- 261
			end -- 261
			local readBack = Content:load(tmp) -- 262
			if readBack ~= nil and table.concat( -- 263
				__TS__StringSplit(readBack, "\r\n"), -- 263
				"\n" -- 263
			) == text then -- 263
				Content:move(tmp, target) -- 264
			end -- 264
		end) -- 264
		if ____try and ____hasReturned then -- 264
			return ____returnValue -- 225
		end -- 225
	end -- 225
end -- 224
function ____exports.nextPrefInList(cur, list, delta) -- 271
	if delta == nil then -- 271
		delta = 1 -- 271
	end -- 271
	if #list == 0 then -- 272
		return "auto" -- 272
	end -- 272
	local idx = __TS__ArrayIndexOf(list, cur) -- 273
	local base = idx >= 0 and idx or 0 -- 274
	local len = #list -- 275
	return list[(base + delta + len) % len + 1] -- 276
end -- 271
function ____exports.nextModePref(cur, delta) -- 279
	if delta == nil then -- 279
		delta = 1 -- 279
	end -- 279
	return ____exports.nextPrefInList(cur, ____exports.MODE_PREF_ORDER, delta) -- 280
end -- 279
function ____exports.nextStepValue(cur, steps, delta) -- 283
	if delta == nil then -- 283
		delta = 1 -- 283
	end -- 283
	local bestIdx = 0 -- 284
	local bestDist = 999 -- 285
	local i = 0 -- 286
	do -- 286
		i = 0 -- 287
		while i < #steps do -- 287
			local d = math.abs(steps[i + 1] - cur) -- 288
			if d < bestDist then -- 289
				bestDist = d -- 290
				bestIdx = i -- 291
			end -- 291
			i = i + 1 -- 287
		end -- 287
	end -- 287
	local len = #steps -- 294
	return steps[(bestIdx + delta + len) % len + 1] -- 295
end -- 283
function ____exports.modePrefLabelOf(pref) -- 298
	if pref == "kbm" then -- 299
		return "键鼠" -- 299
	end -- 299
	if pref == "touch" then -- 300
		return "触屏" -- 300
	end -- 300
	if pref == "gamepad" then -- 301
		return "手柄" -- 301
	end -- 301
	return "自动" -- 302
end -- 298
function ____exports.modeLockLabelOf(pref) -- 305
	return pref == "auto" and "关（自动切换）" or "开（已锁定）" -- 306
end -- 305
function ____exports.modePauseBadgeOf(pref) -- 309
	return pref == "auto" and "自动" or "锁定" .. ____exports.modePrefLabelOf(pref) -- 310
end -- 309
function ____exports.inputModeLabelOf(mode) -- 313
	if mode == "touch" then -- 314
		return "触屏" -- 314
	end -- 314
	if mode == "gamepad" then -- 315
		return "手柄" -- 315
	end -- 315
	return "键鼠" -- 316
end -- 313
function ____exports.layoutLabelOf(layout) -- 319
	return layout == "nintendo" and "日系 B确认" or "标准 A确认" -- 320
end -- 319
function ____exports.aspectModeLabelOf(mode) -- 323
	return mode == "fill" and "铺满全屏" or "标准 16:9" -- 324
end -- 323
function ____exports.opacityLabelOf(opacity) -- 327
	if opacity <= 0.62 then -- 328
		return "轻" -- 328
	end -- 328
	if opacity >= 0.88 then -- 329
		return "浓" -- 329
	end -- 329
	return "中" -- 330
end -- 327
function ____exports.scaleLabelOf(scale) -- 333
	if scale <= 0.93 then -- 334
		return "小" -- 334
	end -- 334
	if scale >= 1.07 then -- 335
		return "大" -- 335
	end -- 335
	return "中" -- 336
end -- 333
function ____exports.volumeLabelOf(vol) -- 339
	local pct = math.floor(math.max( -- 340
		0, -- 340
		math.min(1, vol) -- 340
	) * 100 + 0.5) -- 340
	return pct <= 0 and "静音" or tostring(pct) .. "%" -- 341
end -- 339
function ____exports.nextClampedStepValue(cur, steps, delta) -- 344
	if delta == nil then -- 344
		delta = 1 -- 344
	end -- 344
	local bestIdx = 0 -- 345
	local bestDist = 999 -- 346
	local i = 0 -- 347
	do -- 347
		i = 0 -- 348
		while i < #steps do -- 348
			local d = math.abs(steps[i + 1] - cur) -- 349
			if d < bestDist then -- 350
				bestDist = d -- 351
				bestIdx = i -- 352
			end -- 352
			i = i + 1 -- 348
		end -- 348
	end -- 348
	local clamped = math.max( -- 355
		0, -- 355
		math.min(#steps - 1, bestIdx + delta) -- 355
	) -- 355
	return steps[clamped + 1] -- 356
end -- 344
function ____exports.applyVolumeSetting(rowId, delta, s, wrap) -- 359
	if wrap == nil then -- 363
		wrap = false -- 363
	end -- 363
	local stepFn = wrap and ____exports.nextStepValue or ____exports.nextClampedStepValue -- 365
	if rowId == "masterVol" then -- 366
		s.masterVol = stepFn(s.masterVol, VOLUME_STEPS, delta) -- 367
		____exports.saveControlSettings(s) -- 368
		return true -- 369
	end -- 369
	if rowId == "bgmVol" then -- 371
		s.bgmVol = stepFn(s.bgmVol, VOLUME_STEPS, delta) -- 372
		____exports.saveControlSettings(s) -- 373
		return true -- 374
	end -- 374
	if rowId == "sfxVol" then -- 376
		s.sfxVol = stepFn(s.sfxVol, VOLUME_STEPS, delta) -- 377
		____exports.saveControlSettings(s) -- 378
		return true -- 379
	end -- 379
	if rowId == "voiceVol" then -- 381
		s.voiceVol = stepFn(s.voiceVol, VOLUME_STEPS, delta) -- 382
		____exports.saveControlSettings(s) -- 383
		return true -- 384
	end -- 384
	return false -- 386
end -- 359
function ____exports.volumeSettingText(rowId, s) -- 389
	if rowId == "masterVol" then -- 390
		return ____exports.volumeLabelOf(s.masterVol) -- 390
	end -- 390
	if rowId == "bgmVol" then -- 391
		return ____exports.volumeLabelOf(s.bgmVol) -- 391
	end -- 391
	if rowId == "sfxVol" then -- 392
		return ____exports.volumeLabelOf(s.sfxVol) -- 392
	end -- 392
	if rowId == "voiceVol" then -- 393
		return ____exports.volumeLabelOf(s.voiceVol) -- 393
	end -- 393
	return "" -- 394
end -- 389
return ____exports -- 389
