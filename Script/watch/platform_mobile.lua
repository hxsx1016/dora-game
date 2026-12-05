-- [ts]: platform_mobile.ts
local ____exports = {} -- 1
local buildPortraitCompactViewport -- 1
local ____Dora = require("Dora") -- 7
local App = ____Dora.App -- 7
local View = ____Dora.View -- 7
function buildPortraitCompactViewport(w, h, safe, portraitScale) -- 244
	local availAfterSafe = math.max(120, h - safe.top - safe.bottom) -- 250
	local topBarContentDp = math.max( -- 251
		40, -- 251
		math.min( -- 251
			52, -- 251
			math.floor(h / portraitScale * 0.055 + 0.5) -- 251
		) -- 251
	) -- 251
	local topBarContentH = math.min( -- 252
		math.floor(topBarContentDp * portraitScale + 0.5), -- 253
		math.max( -- 254
			math.floor(32 * portraitScale + 0.5), -- 254
			math.floor(availAfterSafe * 0.14 + 0.5) -- 254
		) -- 254
	) -- 254
	local topBarH = math.min( -- 256
		math.floor(h * 0.3 + 0.5), -- 256
		math.floor(safe.top + topBarContentH + 0.5) -- 256
	) -- 256
	local availH = math.max(100, h - topBarH) -- 257
	local desiredDeckH = math.max( -- 258
		math.floor(safe.bottom + 148 * portraitScale + 0.5), -- 258
		math.floor(h * 0.34 + 0.5) -- 258
	) -- 258
	local minDeckH = math.min( -- 259
		desiredDeckH, -- 259
		math.floor(availH * 0.54 + 0.5) -- 259
	) -- 259
	local maxStageH = math.max(80, availH - minDeckH) -- 260
	local ideal16x9H = math.floor(w * 9 / 16 + 0.5) -- 261
	local stageH = math.min(ideal16x9H, maxStageH) -- 262
	local stageW = stageH < ideal16x9H and math.min( -- 263
		w, -- 263
		math.floor(stageH * 16 / 9 + 0.5) -- 263
	) or w -- 263
	local stageX = math.floor((w - stageW) * 0.5 + 0.5) -- 264
	local stageY = math.max(0, h - topBarH - stageH) -- 265
	local uiScale = math.max( -- 266
		0.25, -- 266
		math.min(stageW / 1280, stageH / 720) -- 266
	) -- 266
	local rightMargin = w - (stageX + stageW) -- 267
	local safeUi = { -- 268
		left = math.min( -- 269
			140, -- 269
			math.max(0, safe.left - stageX) / uiScale -- 269
		), -- 269
		right = math.min( -- 270
			140, -- 270
			math.max(0, safe.right - rightMargin) / uiScale -- 270
		), -- 270
		top = 0, -- 271
		bottom = 0 -- 272
	} -- 272
	return { -- 274
		fullW = w, -- 275
		fullH = h, -- 276
		stageX = stageX, -- 277
		stageY = stageY, -- 278
		stageW = stageW, -- 279
		stageH = stageH, -- 280
		deckH = stageY, -- 281
		topBarH = topBarH, -- 282
		isPortrait = true, -- 283
		portraitScale = portraitScale, -- 284
		uiScale = uiScale, -- 285
		uiW = stageW / uiScale, -- 286
		uiH = stageH / uiScale, -- 287
		safe = safe, -- 288
		safeUi = safeUi, -- 289
		portraitUi = false, -- 290
		uiFullScale = uiScale, -- 291
		uiFullW = stageW / uiScale, -- 292
		uiFullH = stageH / uiScale, -- 293
		infoBandY0 = 0, -- 294
		infoBandY1 = 0, -- 295
		controlDeckTop = 0 -- 296
	} -- 296
end -- 296
local TARGET_ASPECT = 16 / 9 -- 10
local ASPECT_EPS = 0.006 -- 11
--- 判断舞台是否接近 KTR1/KTR2 等紧凑非 16:9 掌机屏（3:2 或 4:3）。
function ____exports.isCompactAspect(stageW, stageH) -- 14
	if stageW <= 0 or stageH <= 0 then -- 14
		return false -- 15
	end -- 15
	return stageW / stageH < 1.62 -- 16
end -- 14
--- 触发短促触觉微震动反馈（仅移动设备支持且用户开启震动时生效）。
function ____exports.triggerMobileHaptics(seconds, enabled) -- 20
	if not enabled then -- 20
		return -- 22
	end -- 22
	local plat = App.platform -- 24
	if plat ~= "Android" and plat ~= "iOS" then -- 24
		return -- 26
	end -- 26
	if type(App.vibrate) == "function" then -- 26
		do -- 26
			pcall(function() -- 26
				App:vibrate(seconds) -- 30
			end) -- 30
		end -- 30
	end -- 30
end -- 20
--- 读取安全区内缩（容错无 safeArea 的旧引擎/测试环境，换算为 View 逻辑像素）。
function ____exports.readSafeInsets(fullW, fullH) -- 38
	if fullW <= 0 or fullH <= 0 then -- 38
		return {left = 0, right = 0, top = 0, bottom = 0} -- 40
	end -- 40
	local appObj = App -- 42
	local safe = appObj.safeArea -- 43
	local vis = appObj.visualSize -- 44
	if safe == nil or vis == nil or vis.width <= 0 or vis.height <= 0 then -- 44
		return {left = 0, right = 0, top = 0, bottom = 0} -- 46
	end -- 46
	if safe.width <= 0 or safe.height <= 0 then -- 46
		return {left = 0, right = 0, top = 0, bottom = 0} -- 49
	end -- 49
	if math.abs(fullW - fullH) > 32 and math.abs(vis.width - vis.height) > 32 and fullW > fullH ~= (vis.width > vis.height) then -- 49
		return {left = 0, right = 0, top = 0, bottom = 0} -- 54
	end -- 54
	local sx = fullW / vis.width -- 56
	local sy = fullH / vis.height -- 57
	local left = math.max( -- 58
		0, -- 58
		math.min(fullW * 0.12, safe.x * sx) -- 58
	) -- 58
	local right = math.max( -- 59
		0, -- 59
		math.min(fullW * 0.12, (vis.width - (safe.x + safe.width)) * sx) -- 59
	) -- 59
	local bottom = math.max( -- 60
		0, -- 60
		math.min(fullH * 0.12, safe.y * sy) -- 60
	) -- 60
	local top = math.max( -- 61
		0, -- 61
		math.min(fullH * 0.12, (vis.height - (safe.y + safe.height)) * sy) -- 61
	) -- 61
	return { -- 62
		left = math.floor(left + 0.5), -- 63
		right = math.floor(right + 0.5), -- 64
		top = math.floor(top + 0.5), -- 65
		bottom = math.floor(bottom + 0.5) -- 66
	} -- 66
end -- 38
local function buildLandscapeViewport(w, h, safe, aspectMode) -- 70
	if aspectMode == nil then -- 70
		aspectMode = "standard16x9" -- 74
	end -- 74
	local stageX = 0 -- 76
	local stageY = 0 -- 77
	local stageW = w -- 78
	local stageH = h -- 79
	if aspectMode ~= "fill" then -- 79
		local aspect = w / h -- 81
		if aspect > TARGET_ASPECT + ASPECT_EPS then -- 81
			stageH = h -- 83
			stageW = math.min( -- 84
				w, -- 84
				math.floor(h * TARGET_ASPECT + 0.5) -- 84
			) -- 84
			stageX = math.floor((w - stageW) * 0.5 + 0.5) -- 85
		elseif aspect < TARGET_ASPECT - ASPECT_EPS then -- 85
			stageW = w -- 87
			stageH = math.min( -- 88
				h, -- 88
				math.floor(w / TARGET_ASPECT + 0.5) -- 88
			) -- 88
			stageY = math.floor((h - stageH) * 0.5 + 0.5) -- 89
		end -- 89
	end -- 89
	local uiScale = math.max( -- 92
		0.25, -- 92
		math.min(stageW / 1280, stageH / 720) -- 92
	) -- 92
	local rightMargin = w - (stageX + stageW) -- 93
	local topMargin = h - (stageY + stageH) -- 94
	local safeUi = { -- 95
		left = math.min( -- 96
			140, -- 96
			math.max(0, safe.left - stageX) / uiScale -- 96
		), -- 96
		right = math.min( -- 97
			140, -- 97
			math.max(0, safe.right - rightMargin) / uiScale -- 97
		), -- 97
		top = math.min( -- 98
			90, -- 98
			math.max(0, safe.top - topMargin) / uiScale -- 98
		), -- 98
		bottom = math.min( -- 99
			90, -- 99
			math.max(0, safe.bottom - stageY) / uiScale -- 99
		) -- 99
	} -- 99
	return { -- 101
		fullW = w, -- 102
		fullH = h, -- 103
		stageX = stageX, -- 104
		stageY = stageY, -- 105
		stageW = stageW, -- 106
		stageH = stageH, -- 107
		deckH = 0, -- 108
		topBarH = 0, -- 109
		isPortrait = false, -- 110
		portraitScale = 1, -- 111
		uiScale = uiScale, -- 112
		uiW = stageW / uiScale, -- 113
		uiH = stageH / uiScale, -- 114
		safe = safe, -- 115
		safeUi = safeUi, -- 116
		portraitUi = false, -- 117
		uiFullScale = uiScale, -- 118
		uiFullW = stageW / uiScale, -- 119
		uiFullH = stageH / uiScale, -- 120
		infoBandY0 = 0, -- 121
		infoBandY1 = 0, -- 122
		controlDeckTop = 0 -- 123
	} -- 123
end -- 70
--- 仅横屏安全区视口计算（用于安卓掌机等锁定横屏设备，零竖屏分支）。
function ____exports.computeLandscapeSafeViewport(fullW, fullH, aspectMode) -- 128
	if aspectMode == nil then -- 128
		aspectMode = "standard16x9" -- 131
	end -- 131
	local w = math.max(320, fullW > 0 and fullW or View.size.width) -- 133
	local h = math.max(180, fullH > 0 and fullH or View.size.height) -- 134
	local safe = ____exports.readSafeInsets(w, h) -- 135
	return buildLandscapeViewport(w, h, safe, aspectMode) -- 136
end -- 128
--- 计算竖屏覆盖层逻辑缩放：高 DPI 安卓全屏按 devicePixelRatio 放大，低 DPR 桌面/Web 平滑连续过渡（消除 w=720 断崖）。
local function computePortraitScale(w) -- 140
	local dpr = 1 -- 141
	do -- 141
		local function ____catch() -- 141
			dpr = 1 -- 148
		end -- 148
		local ____try = pcall(function() -- 148
			local rawDpr = App.devicePixelRatio -- 143
			if type(rawDpr) == "number" and rawDpr > 1.05 then -- 143
				dpr = math.max( -- 145
					1, -- 145
					math.min(4, rawDpr) -- 145
				) -- 145
			end -- 145
		end) -- 145
		if not ____try then -- 145
			____catch() -- 145
		end -- 145
	end -- 145
	local viewMatchesBuffer = false -- 150
	do -- 150
		local function ____catch() -- 150
			viewMatchesBuffer = false -- 157
		end -- 157
		local ____try = pcall(function() -- 157
			local bufW = App.bufferSize.width -- 152
			if bufW > 0 and math.abs(w - bufW) <= 8 then -- 152
				viewMatchesBuffer = true -- 154
			end -- 154
		end) -- 154
		if not ____try then -- 154
			____catch() -- 154
		end -- 154
	end -- 154
	if dpr > 1.05 and (viewMatchesBuffer or w >= 640) then -- 154
		return dpr -- 160
	end -- 160
	if w > 480 then -- 160
		return math.max( -- 163
			1, -- 163
			math.min(3.5, w / 480) -- 163
		) -- 163
	end -- 163
	return 1 -- 165
end -- 140
--- 支持横竖屏自适应的视口计算（用于安卓手机/平板与 Web）。
function ____exports.computeAdaptiveViewport(fullW, fullH, aspectMode) -- 169
	if aspectMode == nil then -- 169
		aspectMode = "standard16x9" -- 172
	end -- 172
	local w = math.max(320, fullW > 0 and fullW or View.size.width) -- 174
	local h = math.max(180, fullH > 0 and fullH or View.size.height) -- 175
	local safe = ____exports.readSafeInsets(w, h) -- 176
	local isPortrait = h > w -- 178
	if not isPortrait then -- 178
		return buildLandscapeViewport(w, h, safe, aspectMode) -- 181
	end -- 181
	local portraitScale = computePortraitScale(w) -- 184
	local uiFullScale = math.max(0.5, portraitScale / 1.5) -- 185
	local uiFullW = w / uiFullScale -- 186
	local uiFullH = h / uiFullScale -- 187
	local portraitUi = h / w >= 1.35 and uiFullH >= 800 and uiFullW >= 480 -- 189
	if not portraitUi then -- 189
		return buildPortraitCompactViewport(w, h, safe, portraitScale) -- 191
	end -- 191
	local safeTop = math.max(0, safe.top) -- 194
	local safeBottom = math.max(0, safe.bottom) -- 195
	local stageW = w -- 197
	local stageH = math.min( -- 198
		math.floor(w * 9 / 16 + 0.5), -- 198
		math.max(120, h - safeTop - 40) -- 198
	) -- 198
	local stageY = math.max(0, h - safeTop - stageH) -- 199
	local dpH = h / portraitScale -- 201
	local availDp = math.max(0, dpH - safeTop / portraitScale - stageH / portraitScale) -- 202
	local controlDp = math.min( -- 203
		380, -- 203
		math.max( -- 203
			160, -- 203
			math.floor(availDp * 0.62 + 0.5) -- 203
		) -- 203
	) -- 203
	if controlDp > availDp then -- 203
		controlDp = availDp -- 205
	end -- 205
	local infoDp = math.max(0, availDp - controlDp) -- 207
	local controlDeckTop = math.max( -- 208
		safeBottom, -- 208
		stageY - math.floor(infoDp * portraitScale + 0.5) -- 208
	) -- 208
	local uiScale = math.max( -- 209
		0.25, -- 209
		math.min(stageW / 1280, stageH / 720) -- 209
	) -- 209
	local safeUi = { -- 210
		left = math.min( -- 211
			140, -- 211
			math.max(0, safe.left) / uiScale -- 211
		), -- 211
		right = math.min( -- 212
			140, -- 212
			math.max(0, safe.right) / uiScale -- 212
		), -- 212
		top = 0, -- 213
		bottom = 0 -- 214
	} -- 214
	return { -- 217
		fullW = w, -- 218
		fullH = h, -- 219
		stageX = 0, -- 220
		stageY = stageY, -- 221
		stageW = stageW, -- 222
		stageH = stageH, -- 223
		deckH = stageY, -- 224
		topBarH = 0, -- 225
		isPortrait = true, -- 226
		portraitScale = portraitScale, -- 227
		uiScale = uiScale, -- 228
		uiW = stageW / uiScale, -- 229
		uiH = stageH / uiScale, -- 230
		safe = safe, -- 231
		safeUi = safeUi, -- 232
		portraitUi = true, -- 233
		uiFullScale = uiFullScale, -- 234
		uiFullW = uiFullW, -- 235
		uiFullH = uiFullH, -- 236
		infoBandY0 = controlDeckTop, -- 237
		infoBandY1 = stageY, -- 238
		controlDeckTop = controlDeckTop -- 239
	} -- 239
end -- 169
--- 把竖屏舞台视口换算为「全屏菜单/暂停」UI 视口（stage 覆盖整个 View，deck 归零）。
function ____exports.computeMenuViewport(vp) -- 301
	local scale = math.max(0.25, vp.uiFullScale) -- 302
	local safe = vp.safe -- 303
	return { -- 304
		fullW = vp.fullW, -- 305
		fullH = vp.fullH, -- 306
		stageX = 0, -- 307
		stageY = 0, -- 308
		stageW = vp.fullW, -- 309
		stageH = vp.fullH, -- 310
		deckH = 0, -- 311
		topBarH = 0, -- 312
		isPortrait = vp.isPortrait, -- 313
		portraitScale = vp.portraitScale, -- 314
		uiScale = scale, -- 315
		uiW = vp.uiFullW, -- 316
		uiH = vp.uiFullH, -- 317
		safe = safe, -- 318
		safeUi = { -- 319
			left = math.min( -- 320
				160, -- 320
				math.max(0, safe.left) / scale -- 320
			), -- 320
			right = math.min( -- 321
				160, -- 321
				math.max(0, safe.right) / scale -- 321
			), -- 321
			top = math.min( -- 322
				160, -- 322
				math.max(0, safe.top) / scale -- 322
			), -- 322
			bottom = math.min( -- 323
				160, -- 323
				math.max(0, safe.bottom) / scale -- 323
			) -- 323
		}, -- 323
		portraitUi = false, -- 325
		uiFullScale = scale, -- 326
		uiFullW = vp.uiFullW, -- 327
		uiFullH = vp.uiFullH, -- 328
		infoBandY0 = 0, -- 329
		infoBandY1 = 0, -- 330
		controlDeckTop = 0 -- 331
	} -- 331
end -- 301
--- 将全屏 View 坐标（左下原点）换算为主舞台局部坐标。
function ____exports.viewToStage(viewX, viewY, vp) -- 336
	local x = viewX - vp.stageX -- 341
	local y = viewY - vp.stageY -- 342
	return {x = x, y = y, inside = x >= 0 and x <= vp.stageW and y >= 0 and y <= vp.stageH} -- 343
end -- 336
return ____exports -- 336
