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
	local sx = fullW / vis.width -- 51
	local sy = fullH / vis.height -- 52
	local left = math.max( -- 53
		0, -- 53
		math.min(fullW * 0.12, safe.x * sx) -- 53
	) -- 53
	local right = math.max( -- 54
		0, -- 54
		math.min(fullW * 0.12, (vis.width - (safe.x + safe.width)) * sx) -- 54
	) -- 54
	local bottom = math.max( -- 55
		0, -- 55
		math.min(fullH * 0.12, safe.y * sy) -- 55
	) -- 55
	local top = math.max( -- 56
		0, -- 56
		math.min(fullH * 0.12, (vis.height - (safe.y + safe.height)) * sy) -- 56
	) -- 56
	return { -- 57
		left = math.floor(left + 0.5), -- 58
		right = math.floor(right + 0.5), -- 59
		top = math.floor(top + 0.5), -- 60
		bottom = math.floor(bottom + 0.5) -- 61
	} -- 61
end -- 38
local function buildLandscapeViewport(w, h, safe, aspectMode) -- 65
	if aspectMode == nil then -- 65
		aspectMode = "standard16x9" -- 69
	end -- 69
	local stageX = 0 -- 71
	local stageY = 0 -- 72
	local stageW = w -- 73
	local stageH = h -- 74
	if aspectMode ~= "fill" then -- 74
		local aspect = w / h -- 76
		if aspect > TARGET_ASPECT + ASPECT_EPS then -- 76
			stageH = h -- 78
			stageW = math.min( -- 79
				w, -- 79
				math.floor(h * TARGET_ASPECT + 0.5) -- 79
			) -- 79
			stageX = math.floor((w - stageW) * 0.5 + 0.5) -- 80
		elseif aspect < TARGET_ASPECT - ASPECT_EPS then -- 80
			stageW = w -- 82
			stageH = math.min( -- 83
				h, -- 83
				math.floor(w / TARGET_ASPECT + 0.5) -- 83
			) -- 83
			stageY = math.floor((h - stageH) * 0.5 + 0.5) -- 84
		end -- 84
	end -- 84
	local uiScale = math.max( -- 87
		0.25, -- 87
		math.min(stageW / 1280, stageH / 720) -- 87
	) -- 87
	local rightMargin = w - (stageX + stageW) -- 88
	local topMargin = h - (stageY + stageH) -- 89
	local safeUi = { -- 90
		left = math.min( -- 91
			140, -- 91
			math.max(0, safe.left - stageX) / uiScale -- 91
		), -- 91
		right = math.min( -- 92
			140, -- 92
			math.max(0, safe.right - rightMargin) / uiScale -- 92
		), -- 92
		top = math.min( -- 93
			90, -- 93
			math.max(0, safe.top - topMargin) / uiScale -- 93
		), -- 93
		bottom = math.min( -- 94
			90, -- 94
			math.max(0, safe.bottom - stageY) / uiScale -- 94
		) -- 94
	} -- 94
	return { -- 96
		fullW = w, -- 97
		fullH = h, -- 98
		stageX = stageX, -- 99
		stageY = stageY, -- 100
		stageW = stageW, -- 101
		stageH = stageH, -- 102
		deckH = 0, -- 103
		topBarH = 0, -- 104
		isPortrait = false, -- 105
		portraitScale = 1, -- 106
		uiScale = uiScale, -- 107
		uiW = stageW / uiScale, -- 108
		uiH = stageH / uiScale, -- 109
		safe = safe, -- 110
		safeUi = safeUi -- 111
	} -- 111
end -- 65
--- 仅横屏安全区视口计算（用于安卓掌机等锁定横屏设备，零竖屏分支）。
function ____exports.computeLandscapeSafeViewport(fullW, fullH, aspectMode) -- 116
	if aspectMode == nil then -- 116
		aspectMode = "standard16x9" -- 119
	end -- 119
	local w = math.max(320, fullW > 0 and fullW or View.size.width) -- 121
	local h = math.max(180, fullH > 0 and fullH or View.size.height) -- 122
	local safe = ____exports.readSafeInsets(w, h) -- 123
	return buildLandscapeViewport(w, h, safe, aspectMode) -- 124
end -- 116
--- 计算竖屏覆盖层逻辑缩放：高 DPI 安卓全屏按 devicePixelRatio 放大，桌面/Web 逻辑像素环境保持 1。
local function computePortraitScale(w) -- 128
	local dpr = 1 -- 129
	do -- 129
		local function ____catch() -- 129
			dpr = 1 -- 136
		end -- 136
		local ____try = pcall(function() -- 136
			local rawDpr = App.devicePixelRatio -- 131
			if type(rawDpr) == "number" and rawDpr > 1.05 then -- 131
				dpr = math.max( -- 133
					1, -- 133
					math.min(4, rawDpr) -- 133
				) -- 133
			end -- 133
		end) -- 133
		if not ____try then -- 133
			____catch() -- 133
		end -- 133
	end -- 133
	local viewMatchesBuffer = false -- 138
	do -- 138
		local function ____catch() -- 138
			viewMatchesBuffer = false -- 145
		end -- 145
		local ____try = pcall(function() -- 145
			local bufW = App.bufferSize.width -- 140
			if bufW > 0 and math.abs(w - bufW) <= 8 then -- 140
				viewMatchesBuffer = true -- 142
			end -- 142
		end) -- 142
		if not ____try then -- 142
			____catch() -- 142
		end -- 142
	end -- 142
	if dpr > 1.05 and (viewMatchesBuffer or w >= 720) then -- 142
		return dpr -- 148
	end -- 148
	if w >= 720 then -- 148
		return math.max( -- 151
			1, -- 151
			math.min(3.5, w / 390) -- 151
		) -- 151
	end -- 151
	return 1 -- 153
end -- 128
--- 支持横竖屏自适应的视口计算（用于安卓手机/平板与 Web）。
function ____exports.computeAdaptiveViewport(fullW, fullH, aspectMode) -- 157
	if aspectMode == nil then -- 157
		aspectMode = "standard16x9" -- 160
	end -- 160
	local w = math.max(320, fullW > 0 and fullW or View.size.width) -- 162
	local h = math.max(180, fullH > 0 and fullH or View.size.height) -- 163
	local safe = ____exports.readSafeInsets(w, h) -- 164
	local isPortrait = h > w * 1.05 -- 165
	if not isPortrait then -- 165
		return buildLandscapeViewport(w, h, safe, aspectMode) -- 168
	end -- 168
	local portraitScale = computePortraitScale(w) -- 171
	local topBarContentDp = math.max( -- 172
		40, -- 172
		math.min( -- 172
			52, -- 172
			math.floor(h / portraitScale * 0.055 + 0.5) -- 172
		) -- 172
	) -- 172
	local topBarH = math.floor(safe.top + topBarContentDp * portraitScale + 0.5) -- 173
	local minDeckH = math.max( -- 174
		math.floor(168 * portraitScale + 0.5), -- 174
		math.floor(h * 0.34 + 0.5) -- 174
	) -- 174
	local maxStageH = math.max( -- 175
		math.floor(160 * portraitScale + 0.5), -- 175
		h - topBarH - minDeckH -- 175
	) -- 175
	local ideal16x9H = math.floor(w * 9 / 16 + 0.5) -- 176
	local stageH = math.min(ideal16x9H, maxStageH) -- 177
	local stageW = stageH < ideal16x9H and math.min( -- 178
		w, -- 178
		math.floor(stageH * 16 / 9 + 0.5) -- 178
	) or w -- 178
	local stageX = math.floor((w - stageW) * 0.5 + 0.5) -- 179
	local stageY = math.max(minDeckH, h - topBarH - stageH) -- 180
	local uiScale = math.max( -- 181
		0.25, -- 181
		math.min(stageW / 1280, stageH / 720) -- 181
	) -- 181
	local rightMargin = w - (stageX + stageW) -- 182
	local safeUi = { -- 183
		left = math.min( -- 184
			140, -- 184
			math.max(0, safe.left - stageX) / uiScale -- 184
		), -- 184
		right = math.min( -- 185
			140, -- 185
			math.max(0, safe.right - rightMargin) / uiScale -- 185
		), -- 185
		top = 0, -- 186
		bottom = 0 -- 187
	} -- 187
	return { -- 190
		fullW = w, -- 191
		fullH = h, -- 192
		stageX = stageX, -- 193
		stageY = stageY, -- 194
		stageW = stageW, -- 195
		stageH = stageH, -- 196
		deckH = stageY, -- 197
		topBarH = topBarH, -- 198
		isPortrait = true, -- 199
		portraitScale = portraitScale, -- 200
		uiScale = uiScale, -- 201
		uiW = stageW / uiScale, -- 202
		uiH = stageH / uiScale, -- 203
		safe = safe, -- 204
		safeUi = safeUi -- 205
	} -- 205
end -- 157
--- 将全屏 View 坐标（左下原点）换算为主舞台局部坐标。
function ____exports.viewToStage(viewX, viewY, vp) -- 210
	local x = viewX - vp.stageX -- 215
	local y = viewY - vp.stageY -- 216
	return {x = x, y = y, inside = x >= 0 and x <= vp.stageW and y >= 0 and y <= vp.stageH} -- 217
end -- 210
return ____exports -- 210