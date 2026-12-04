-- [ts]: platform_mobile.ts
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 7
local App = ____Dora.App -- 7
local View = ____Dora.View -- 7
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
		safeUi = safeUi -- 116
	} -- 116
end -- 70
--- 仅横屏安全区视口计算（用于安卓掌机等锁定横屏设备，零竖屏分支）。
function ____exports.computeLandscapeSafeViewport(fullW, fullH, aspectMode) -- 121
	if aspectMode == nil then -- 121
		aspectMode = "standard16x9" -- 124
	end -- 124
	local w = math.max(320, fullW > 0 and fullW or View.size.width) -- 126
	local h = math.max(180, fullH > 0 and fullH or View.size.height) -- 127
	local safe = ____exports.readSafeInsets(w, h) -- 128
	return buildLandscapeViewport(w, h, safe, aspectMode) -- 129
end -- 121
--- 计算竖屏覆盖层逻辑缩放：高 DPI 安卓全屏按 devicePixelRatio 放大，低 DPR 桌面/Web 平滑连续过渡（消除 w=720 断崖）。
local function computePortraitScale(w) -- 133
	local dpr = 1 -- 134
	do -- 134
		local function ____catch() -- 134
			dpr = 1 -- 141
		end -- 141
		local ____try = pcall(function() -- 141
			local rawDpr = App.devicePixelRatio -- 136
			if type(rawDpr) == "number" and rawDpr > 1.05 then -- 136
				dpr = math.max( -- 138
					1, -- 138
					math.min(4, rawDpr) -- 138
				) -- 138
			end -- 138
		end) -- 138
		if not ____try then -- 138
			____catch() -- 138
		end -- 138
	end -- 138
	local viewMatchesBuffer = false -- 143
	do -- 143
		local function ____catch() -- 143
			viewMatchesBuffer = false -- 150
		end -- 150
		local ____try = pcall(function() -- 150
			local bufW = App.bufferSize.width -- 145
			if bufW > 0 and math.abs(w - bufW) <= 8 then -- 145
				viewMatchesBuffer = true -- 147
			end -- 147
		end) -- 147
		if not ____try then -- 147
			____catch() -- 147
		end -- 147
	end -- 147
	if dpr > 1.05 and (viewMatchesBuffer or w >= 640) then -- 147
		return dpr -- 153
	end -- 153
	if w > 480 then -- 153
		return math.max( -- 156
			1, -- 156
			math.min(3.5, w / 480) -- 156
		) -- 156
	end -- 156
	return 1 -- 158
end -- 133
--- 支持横竖屏自适应的视口计算（用于安卓手机/平板与 Web）。
function ____exports.computeAdaptiveViewport(fullW, fullH, aspectMode) -- 162
	if aspectMode == nil then -- 162
		aspectMode = "standard16x9" -- 165
	end -- 165
	local w = math.max(320, fullW > 0 and fullW or View.size.width) -- 167
	local h = math.max(180, fullH > 0 and fullH or View.size.height) -- 168
	local safe = ____exports.readSafeInsets(w, h) -- 169
	local isPortrait = h > w -- 171
	if not isPortrait then -- 171
		return buildLandscapeViewport(w, h, safe, aspectMode) -- 174
	end -- 174
	local portraitScale = computePortraitScale(w) -- 177
	local availAfterSafe = math.max(120, h - safe.top - safe.bottom) -- 178
	local topBarContentDp = math.max( -- 179
		40, -- 179
		math.min( -- 179
			52, -- 179
			math.floor(h / portraitScale * 0.055 + 0.5) -- 179
		) -- 179
	) -- 179
	local topBarContentH = math.min( -- 180
		math.floor(topBarContentDp * portraitScale + 0.5), -- 181
		math.max( -- 182
			math.floor(32 * portraitScale + 0.5), -- 182
			math.floor(availAfterSafe * 0.14 + 0.5) -- 182
		) -- 182
	) -- 182
	local topBarH = math.min( -- 184
		math.floor(h * 0.3 + 0.5), -- 184
		math.floor(safe.top + topBarContentH + 0.5) -- 184
	) -- 184
	local availH = math.max(100, h - topBarH) -- 185
	local desiredDeckH = math.max( -- 186
		math.floor(safe.bottom + 148 * portraitScale + 0.5), -- 186
		math.floor(h * 0.34 + 0.5) -- 186
	) -- 186
	local minDeckH = math.min( -- 187
		desiredDeckH, -- 187
		math.floor(availH * 0.54 + 0.5) -- 187
	) -- 187
	local maxStageH = math.max(80, availH - minDeckH) -- 188
	local ideal16x9H = math.floor(w * 9 / 16 + 0.5) -- 189
	local stageH = math.min(ideal16x9H, maxStageH) -- 190
	local stageW = stageH < ideal16x9H and math.min( -- 191
		w, -- 191
		math.floor(stageH * 16 / 9 + 0.5) -- 191
	) or w -- 191
	local stageX = math.floor((w - stageW) * 0.5 + 0.5) -- 192
	local stageY = math.max(0, h - topBarH - stageH) -- 193
	local uiScale = math.max( -- 194
		0.25, -- 194
		math.min(stageW / 1280, stageH / 720) -- 194
	) -- 194
	local rightMargin = w - (stageX + stageW) -- 195
	local safeUi = { -- 196
		left = math.min( -- 197
			140, -- 197
			math.max(0, safe.left - stageX) / uiScale -- 197
		), -- 197
		right = math.min( -- 198
			140, -- 198
			math.max(0, safe.right - rightMargin) / uiScale -- 198
		), -- 198
		top = 0, -- 199
		bottom = 0 -- 200
	} -- 200
	return { -- 203
		fullW = w, -- 204
		fullH = h, -- 205
		stageX = stageX, -- 206
		stageY = stageY, -- 207
		stageW = stageW, -- 208
		stageH = stageH, -- 209
		deckH = stageY, -- 210
		topBarH = topBarH, -- 211
		isPortrait = true, -- 212
		portraitScale = portraitScale, -- 213
		uiScale = uiScale, -- 214
		uiW = stageW / uiScale, -- 215
		uiH = stageH / uiScale, -- 216
		safe = safe, -- 217
		safeUi = safeUi -- 218
	} -- 218
end -- 162
--- 将全屏 View 坐标（左下原点）换算为主舞台局部坐标。
function ____exports.viewToStage(viewX, viewY, vp) -- 223
	local x = viewX - vp.stageX -- 228
	local y = viewY - vp.stageY -- 229
	return {x = x, y = y, inside = x >= 0 and x <= vp.stageW and y >= 0 and y <= vp.stageH} -- 230
end -- 223
return ____exports -- 223
