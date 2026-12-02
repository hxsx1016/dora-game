-- [ts]: platform_mobile.ts
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 7
local App = ____Dora.App -- 7
local View = ____Dora.View -- 7
--- 判断舞台是否接近 KTR1/KTR2 等紧凑非 16:9 掌机屏（3:2 或 4:3）。
function ____exports.isCompactAspect(stageW, stageH) -- 11
	if stageW <= 0 or stageH <= 0 then -- 11
		return false -- 12
	end -- 12
	return stageW / stageH < 1.62 -- 13
end -- 11
--- 触发短促触觉微震动反馈（仅移动设备支持且用户开启震动时生效）。
function ____exports.triggerMobileHaptics(seconds, enabled) -- 17
	if not enabled then -- 17
		return -- 19
	end -- 19
	local plat = App.platform -- 21
	if plat ~= "Android" and plat ~= "iOS" then -- 21
		return -- 23
	end -- 23
	if type(App.vibrate) == "function" then -- 23
		do -- 23
			pcall(function() -- 23
				App:vibrate(seconds) -- 27
			end) -- 27
		end -- 27
	end -- 27
end -- 17
--- 读取安全区内缩（容错无 safeArea 的旧引擎/测试环境，换算为 View 逻辑像素）。
function ____exports.readSafeInsets(fullW, fullH) -- 35
	if fullW <= 0 or fullH <= 0 then -- 35
		return {left = 0, right = 0, top = 0, bottom = 0} -- 37
	end -- 37
	local appObj = App -- 39
	local safe = appObj.safeArea -- 40
	local vis = appObj.visualSize -- 41
	if safe == nil or vis == nil or vis.width <= 0 or vis.height <= 0 then -- 41
		return {left = 0, right = 0, top = 0, bottom = 0} -- 43
	end -- 43
	if safe.width <= 0 or safe.height <= 0 then -- 43
		return {left = 0, right = 0, top = 0, bottom = 0} -- 46
	end -- 46
	local sx = fullW / vis.width -- 48
	local sy = fullH / vis.height -- 49
	local left = math.max( -- 50
		0, -- 50
		math.min(fullW * 0.12, safe.x * sx) -- 50
	) -- 50
	local right = math.max( -- 51
		0, -- 51
		math.min(fullW * 0.12, (vis.width - (safe.x + safe.width)) * sx) -- 51
	) -- 51
	local bottom = math.max( -- 52
		0, -- 52
		math.min(fullH * 0.12, safe.y * sy) -- 52
	) -- 52
	local top = math.max( -- 53
		0, -- 53
		math.min(fullH * 0.12, (vis.height - (safe.y + safe.height)) * sy) -- 53
	) -- 53
	return { -- 54
		left = math.floor(left + 0.5), -- 55
		right = math.floor(right + 0.5), -- 56
		top = math.floor(top + 0.5), -- 57
		bottom = math.floor(bottom + 0.5) -- 58
	} -- 58
end -- 35
--- 仅横屏安全区视口计算（用于安卓掌机等锁定横屏设备，零竖屏分支）。
function ____exports.computeLandscapeSafeViewport(fullW, fullH) -- 63
	local w = math.max(320, fullW > 0 and fullW or View.size.width) -- 64
	local h = math.max(180, fullH > 0 and fullH or View.size.height) -- 65
	local safe = ____exports.readSafeInsets(w, h) -- 66
	local uiScale = math.max( -- 67
		0.25, -- 67
		math.min(w / 1280, h / 720) -- 67
	) -- 67
	local safeUi = { -- 68
		left = math.min(140, safe.left / uiScale), -- 69
		right = math.min(140, safe.right / uiScale), -- 70
		top = math.min(90, safe.top / uiScale), -- 71
		bottom = math.min(90, safe.bottom / uiScale) -- 72
	} -- 72
	return { -- 74
		fullW = w, -- 75
		fullH = h, -- 76
		stageX = 0, -- 77
		stageY = 0, -- 78
		stageW = w, -- 79
		stageH = h, -- 80
		deckH = 0, -- 81
		topBarH = 0, -- 82
		isPortrait = false, -- 83
		portraitScale = 1, -- 84
		uiScale = uiScale, -- 85
		uiW = w / uiScale, -- 86
		uiH = h / uiScale, -- 87
		safe = safe, -- 88
		safeUi = safeUi -- 89
	} -- 89
end -- 63
--- 计算竖屏覆盖层逻辑缩放：高 DPI 安卓全屏按 devicePixelRatio 放大，桌面/Web 逻辑像素环境保持 1。
local function computePortraitScale(w) -- 94
	local dpr = 1 -- 95
	do -- 95
		local function ____catch() -- 95
			dpr = 1 -- 102
		end -- 102
		local ____try = pcall(function() -- 102
			local rawDpr = App.devicePixelRatio -- 97
			if type(rawDpr) == "number" and rawDpr > 1.05 then -- 97
				dpr = math.max( -- 99
					1, -- 99
					math.min(4, rawDpr) -- 99
				) -- 99
			end -- 99
		end) -- 99
		if not ____try then -- 99
			____catch() -- 99
		end -- 99
	end -- 99
	local viewMatchesBuffer = false -- 104
	do -- 104
		local function ____catch() -- 104
			viewMatchesBuffer = false -- 111
		end -- 111
		local ____try = pcall(function() -- 111
			local bufW = App.bufferSize.width -- 106
			if bufW > 0 and math.abs(w - bufW) <= 8 then -- 106
				viewMatchesBuffer = true -- 108
			end -- 108
		end) -- 108
		if not ____try then -- 108
			____catch() -- 108
		end -- 108
	end -- 108
	if dpr > 1.05 and (viewMatchesBuffer or w >= 720) then -- 108
		return dpr -- 114
	end -- 114
	if w >= 720 then -- 114
		return math.max( -- 117
			1, -- 117
			math.min(3.5, w / 390) -- 117
		) -- 117
	end -- 117
	return 1 -- 119
end -- 94
--- 支持横竖屏自适应的视口计算（用于安卓手机/平板与 Web）。
function ____exports.computeAdaptiveViewport(fullW, fullH) -- 123
	local w = math.max(320, fullW > 0 and fullW or View.size.width) -- 124
	local h = math.max(180, fullH > 0 and fullH or View.size.height) -- 125
	local safe = ____exports.readSafeInsets(w, h) -- 126
	local isPortrait = h > w * 1.05 -- 127
	if not isPortrait then -- 127
		local uiScale = math.max( -- 130
			0.25, -- 130
			math.min(w / 1280, h / 720) -- 130
		) -- 130
		local safeUi = { -- 131
			left = math.min(140, safe.left / uiScale), -- 132
			right = math.min(140, safe.right / uiScale), -- 133
			top = math.min(90, safe.top / uiScale), -- 134
			bottom = math.min(90, safe.bottom / uiScale) -- 135
		} -- 135
		return { -- 137
			fullW = w, -- 138
			fullH = h, -- 139
			stageX = 0, -- 140
			stageY = 0, -- 141
			stageW = w, -- 142
			stageH = h, -- 143
			deckH = 0, -- 144
			topBarH = 0, -- 145
			isPortrait = false, -- 146
			portraitScale = 1, -- 147
			uiScale = uiScale, -- 148
			uiW = w / uiScale, -- 149
			uiH = h / uiScale, -- 150
			safe = safe, -- 151
			safeUi = safeUi -- 152
		} -- 152
	end -- 152
	local portraitScale = computePortraitScale(w) -- 156
	local topBarContentDp = math.max( -- 157
		40, -- 157
		math.min( -- 157
			52, -- 157
			math.floor(h / portraitScale * 0.055 + 0.5) -- 157
		) -- 157
	) -- 157
	local topBarH = math.floor(safe.top + topBarContentDp * portraitScale + 0.5) -- 158
	local minDeckH = math.max( -- 159
		math.floor(168 * portraitScale + 0.5), -- 159
		math.floor(h * 0.34 + 0.5) -- 159
	) -- 159
	local maxStageH = math.max( -- 160
		math.floor(160 * portraitScale + 0.5), -- 160
		h - topBarH - minDeckH -- 160
	) -- 160
	local ideal16x9H = math.floor(w * 9 / 16 + 0.5) -- 161
	local stageH = math.min(ideal16x9H, maxStageH) -- 162
	local stageW = stageH < ideal16x9H and math.min( -- 163
		w, -- 163
		math.floor(stageH * 16 / 9 + 0.5) -- 163
	) or w -- 163
	local stageX = math.floor((w - stageW) * 0.5 + 0.5) -- 164
	local stageY = math.max(minDeckH, h - topBarH - stageH) -- 165
	local uiScale = math.max( -- 166
		0.25, -- 166
		math.min(stageW / 1280, stageH / 720) -- 166
	) -- 166
	local rightMargin = w - (stageX + stageW) -- 167
	local safeUi = { -- 168
		left = math.min( -- 169
			140, -- 169
			math.max(0, safe.left - stageX) / uiScale -- 169
		), -- 169
		right = math.min( -- 170
			140, -- 170
			math.max(0, safe.right - rightMargin) / uiScale -- 170
		), -- 170
		top = 0, -- 171
		bottom = 0 -- 172
	} -- 172
	return { -- 175
		fullW = w, -- 176
		fullH = h, -- 177
		stageX = stageX, -- 178
		stageY = stageY, -- 179
		stageW = stageW, -- 180
		stageH = stageH, -- 181
		deckH = stageY, -- 182
		topBarH = topBarH, -- 183
		isPortrait = true, -- 184
		portraitScale = portraitScale, -- 185
		uiScale = uiScale, -- 186
		uiW = stageW / uiScale, -- 187
		uiH = stageH / uiScale, -- 188
		safe = safe, -- 189
		safeUi = safeUi -- 190
	} -- 190
end -- 123
--- 将全屏 View 坐标（左下原点）换算为主舞台局部坐标。
function ____exports.viewToStage(viewX, viewY, vp) -- 195
	local x = viewX - vp.stageX -- 200
	local y = viewY - vp.stageY -- 201
	return {x = x, y = y, inside = x >= 0 and x <= vp.stageW and y >= 0 and y <= vp.stageH} -- 202
end -- 195
return ____exports -- 195