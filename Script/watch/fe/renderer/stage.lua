-- [ts]: stage.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__StringCharCodeAt = ____lualib.__TS__StringCharCodeAt -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__ArrayFind = ____lualib.__TS__ArrayFind -- 1
local __TS__ArraySort = ____lualib.__TS__ArraySort -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 3
local Color = ____Dora.Color -- 3
local Rect = ____Dora.Rect -- 3
local Vec2 = ____Dora.Vec2 -- 3
local ____depth = require("Script.watch.depth") -- 5
local LANE_DEPTH = ____depth.LANE_DEPTH -- 5
local ____rooms = require("Script.watch.rooms") -- 6
local DRYGOODS_WINDOW = ____rooms.DRYGOODS_WINDOW -- 6
local ____occlusion = require("Script.watch.fe.occlusion") -- 9
local depthOrder = ____occlusion.depthOrder -- 9
local occlusionTint = ____occlusion.occlusionTint -- 9
local ____theme = require("Script.watch.fe.theme") -- 10
local PALETTE = ____theme.PALETTE -- 11
local fillRadialGlow = ____theme.fillRadialGlow -- 15
local fillVGradRect = ____theme.fillVGradRect -- 16
local lerpRGBA = ____theme.lerpRGBA -- 17
local themeOf = ____theme.themeOf -- 18
local toColor = ____theme.toColor -- 19
--- 确定性伪随机（避免跨帧闪烁）
local function hash01(seed) -- 23
	local x = math.sin(seed * 127.1 + 311.7) * 43758.5453 -- 24
	return x - math.floor(x) -- 25
end -- 23
--- 根据房间名取一个稳定数值种子
local function roomSeed(key) -- 29
	local h = 17 -- 30
	local i = 0 -- 31
	do -- 31
		i = 0 -- 32
		while i < #key do -- 32
			h = (h * 31 + __TS__StringCharCodeAt(key, i)) % 9973 -- 33
			i = i + 1 -- 32
		end -- 32
	end -- 32
	return h -- 35
end -- 29
--- 牌楼后巷的条石与旧木：只给 S3 的整段台基、装卸台和候检门用。
local ALLEY_STONE = { -- 39
	fill = Color(54, 59, 68, 255), -- 40
	block = Color(78, 85, 96, 255), -- 41
	lit = Color(112, 120, 130, 255), -- 42
	top = Color(120, 128, 136, 255), -- 43
	joint = Color(30, 34, 42, 255), -- 44
	moss = Color(60, 76, 58, 205), -- 45
	wood = Color(60, 45, 35, 255), -- 46
	woodLit = Color(104, 82, 60, 255), -- 47
	woodDark = Color(36, 28, 22, 255), -- 48
	roof = Color(38, 44, 54, 255), -- 49
	roofLit = Color(84, 94, 106, 255), -- 50
	straw = Color(150, 128, 88, 255) -- 51
} -- 51
--- 将特定明代场景道具（空筐墙/粮袋堆/木帘/窗板/石井栏）映射至专属 props_ming.clip 手绘精灵，避免退化为通用砖木块
local function dedicatedSolidProp(solid) -- 70
	if solid.art == "basket_wall" then -- 70
		return {clip = "basket_wall", natAR = 144 / 90, heightMul = 1.08, tileable = true} -- 72
	end -- 72
	if solid.art == "curtain" then -- 72
		return {clip = "curtain", natAR = 144 / 126, heightMul = 1.06, tileable = false} -- 75
	end -- 75
	if solid.art == "board" then -- 75
		return {clip = "window_board", natAR = 88 / 144, heightMul = 1.04, tileable = false} -- 78
	end -- 78
	if solid.id == "s1_well" or solid.art == "well" or (string.find(solid.label, "井背", nil, true) or 0) - 1 >= 0 then -- 78
		return {clip = "well_curb", natAR = 144 / 120, heightMul = 1.12, tileable = false} -- 81
	end -- 81
	if solid.art == "grain_sack" or (string.find(solid.label, "粮台", nil, true) or 0) - 1 >= 0 or (string.find(solid.label, "粮袋", nil, true) or 0) - 1 >= 0 then -- 81
		return {clip = "grain_sack", natAR = 144 / 74, heightMul = 1.12, tileable = true} -- 84
	end -- 84
	return nil -- 86
end -- 70
local function coverArt(solid) -- 89
	if solid.art == "gate_post" or solid.art == "wall" or solid.art == "latch" then -- 89
		return "wall" -- 91
	end -- 91
	if solid.art == "thin_wood" or solid.art == "board" or solid.art == "cover_wood" then -- 91
		return "cover_wood" -- 94
	end -- 94
	if solid.art == "fence" then -- 94
		return "fence" -- 97
	end -- 97
	return ((string.find(solid.label, "柜", nil, true) or 0) - 1 >= 0 or (string.find(solid.label, "货", nil, true) or 0) - 1 >= 0) and "cover_wood" or "cover_stone" -- 99
end -- 89
____exports.StageRenderer = __TS__Class() -- 102
local StageRenderer = ____exports.StageRenderer -- 102
StageRenderer.name = "StageRenderer" -- 102
function StageRenderer.prototype.____constructor(self) -- 102
end -- 102
function StageRenderer.prototype.drawBackdrop(self, bgDraw, bgGlow, assets, p, cam, time) -- 104
	local w = cam.viewW -- 112
	local h = cam.viewH -- 113
	local theme = themeOf(p.room.key) -- 114
	local seed = roomSeed(p.room.key) -- 115
	local span = math.max(1, p.room.maxX - p.room.minX) -- 117
	local progress = (cam.x - p.room.minX) / span - 0.5 -- 118
	local backdropKey = theme.backdropKey or p.room.key -- 119
	local farSlot = "bgFar_" .. backdropKey -- 120
	local artW = math.max(w, h * 16 / 9) * 1.24 -- 123
	local artH = artW * 9 / 16 -- 124
	local artY = math.min( -- 125
		0, -- 125
		math.max(h - artH, cam.groundScreenY - artH * 0.24) -- 125
	) -- 125
	if assets:tryPlace( -- 125
		farSlot, -- 126
		"scene", -- 126
		w * (0.5 - progress * 0.08), -- 126
		artY, -- 126
		artW, -- 126
		artH -- 126
	) then -- 126
		self:drawDressing(assets, backdropKey, cam, progress) -- 127
		local y = cam.groundScreenY -- 128
		fillVGradRect( -- 129
			bgDraw, -- 129
			0, -- 129
			0, -- 129
			w, -- 129
			h, -- 129
			toColor(PALETTE.voidDark), -- 129
			toColor(theme.skyMid) -- 129
		) -- 129
		fillVGradRect( -- 130
			bgGlow, -- 130
			0, -- 130
			y - 1, -- 130
			w, -- 130
			h * 0.14, -- 130
			Color(43, 49, 63, 15), -- 130
			Color(43, 49, 63, 0) -- 130
		) -- 130
		return -- 131
	end -- 131
	local splitY = h * 0.46 -- 135
	fillVGradRect( -- 136
		bgDraw, -- 136
		0, -- 136
		splitY, -- 136
		w, -- 136
		h - splitY, -- 136
		toColor(theme.skyMid), -- 136
		toColor(theme.skyTop) -- 136
	) -- 136
	fillVGradRect( -- 137
		bgDraw, -- 137
		0, -- 137
		0, -- 137
		w, -- 137
		splitY, -- 137
		toColor(theme.skyHorizon), -- 137
		toColor(theme.skyMid) -- 137
	) -- 137
	if theme.showMoon then -- 137
		local mx = w * theme.moonXFrac - (cam.x - p.room.minX) * 0.015 -- 141
		local my = h * theme.moonYFrac -- 142
		local mr = math.max(18, h * 0.044) -- 143
		fillRadialGlow( -- 144
			bgGlow, -- 144
			mx, -- 144
			my, -- 144
			mr * 5.2, -- 144
			mr * 5.2, -- 144
			Color(156, 186, 212, 26), -- 144
			Color(20, 32, 52, 0), -- 144
			20 -- 144
		) -- 144
		fillRadialGlow( -- 145
			bgGlow, -- 145
			mx, -- 145
			my, -- 145
			mr * 2.2, -- 145
			mr * 2.2, -- 145
			Color(210, 226, 238, 56), -- 145
			Color(64, 96, 134, 0), -- 145
			18 -- 145
		) -- 145
		bgDraw:drawCircle( -- 146
			Vec2(mx, my), -- 146
			mr, -- 146
			Color(224, 236, 244, 220) -- 146
		) -- 146
		bgDraw:drawCircle( -- 147
			Vec2(mx + mr * 0.28, my + mr * 0.16), -- 147
			mr * 0.84, -- 147
			toColor(theme.skyTop, 118) -- 147
		) -- 147
	end -- 147
	if p.room.key == "forest" then -- 147
		self:drawFarForest( -- 151
			bgDraw, -- 151
			w, -- 151
			h, -- 151
			cam, -- 151
			theme, -- 151
			seed -- 151
		) -- 151
		self:drawMidForest( -- 152
			bgDraw, -- 152
			bgGlow, -- 152
			w, -- 152
			h, -- 152
			cam, -- 152
			theme, -- 152
			time, -- 152
			seed -- 152
		) -- 152
	else -- 152
		self:drawFarMingTown( -- 154
			bgDraw, -- 154
			w, -- 154
			h, -- 154
			cam, -- 154
			theme, -- 154
			seed -- 154
		) -- 154
	end -- 154
	if theme.showTowerBeacon then -- 154
		self:drawDistantNorthTower( -- 157
			bgDraw, -- 157
			bgGlow, -- 157
			w, -- 157
			h, -- 157
			cam, -- 157
			p, -- 157
			time -- 157
		) -- 157
	end -- 157
	local fogH = h * 0.34 -- 161
	fillVGradRect( -- 162
		bgGlow, -- 163
		0, -- 164
		cam.groundScreenY - 10, -- 165
		w, -- 166
		fogH, -- 167
		toColor(theme.fogBottom), -- 168
		Color(theme.fogBottom.r, theme.fogBottom.g, theme.fogBottom.b, 0) -- 169
	) -- 169
end -- 104
function StageRenderer.prototype.drawDressing(self, assets, backdropKey, cam, progress) -- 173
	local w = cam.viewW -- 174
	local ground = cam.groundScreenY -- 175
	local x = w * (0.76 - progress * 0.22) -- 176
	if backdropKey == "forest" or backdropKey == "outside" or backdropKey == "tower" then -- 176
		assets:tryPlace( -- 179
			"pine", -- 179
			"mid_pine", -- 179
			x, -- 179
			ground - cam:len(6), -- 179
			cam:len(122), -- 179
			cam:len(107), -- 179
			{layer = 1, opacity = 0.5} -- 180
		) -- 180
	elseif backdropKey == "village" or backdropKey == "checkpoint" then -- 180
		assets:tryPlace( -- 182
			"eaves", -- 182
			"mid_eaves", -- 182
			x, -- 182
			ground - cam:len(4), -- 182
			cam:len(176), -- 182
			cam:len(96), -- 182
			{layer = 1, opacity = 0.44} -- 183
		) -- 183
	elseif backdropKey ~= "prologue" then -- 183
		assets:tryPlace( -- 185
			"cover_stone", -- 185
			"mid_ruin", -- 185
			x, -- 185
			ground - cam:len(4), -- 185
			cam:len(114), -- 185
			cam:len(50), -- 185
			{layer = 1, opacity = 0.44} -- 186
		) -- 186
	end -- 186
	if backdropKey == "street" or backdropKey == "checkpoint" or backdropKey == "prologue" then -- 186
		assets:tryPlace( -- 189
			"prop_lantern", -- 189
			"mid_lantern", -- 189
			w * (0.27 - progress * 0.18), -- 189
			ground + cam:len(96), -- 190
			cam:len(20), -- 190
			cam:len(28), -- 190
			{layer = 2, opacity = 0.82} -- 190
		) -- 190
	end -- 190
end -- 173
function StageRenderer.prototype.drawMenuBackdrop(self, bgDraw, bgGlow, w, h, time) -- 195
	local theme = themeOf("checkpoint") -- 202
	local splitY = h * 0.44 -- 203
	fillVGradRect( -- 204
		bgDraw, -- 204
		0, -- 204
		splitY, -- 204
		w, -- 204
		h - splitY, -- 204
		toColor(theme.skyMid), -- 204
		toColor(theme.skyTop) -- 204
	) -- 204
	fillVGradRect( -- 205
		bgDraw, -- 205
		0, -- 205
		0, -- 205
		w, -- 205
		splitY, -- 205
		toColor(theme.skyHorizon), -- 205
		toColor(theme.skyMid) -- 205
	) -- 205
	local mx = w * 0.61 -- 208
	local my = h * 0.74 -- 209
	local mr = h * 0.072 -- 210
	fillRadialGlow( -- 211
		bgGlow, -- 211
		mx, -- 211
		my, -- 211
		mr * 4.4, -- 211
		mr * 4.4, -- 211
		Color(164, 184, 198, 28), -- 211
		Color(16, 22, 34, 0), -- 211
		22 -- 211
	) -- 211
	fillRadialGlow( -- 212
		bgGlow, -- 212
		mx, -- 212
		my, -- 212
		mr * 1.9, -- 212
		mr * 1.9, -- 212
		Color(214, 224, 232, 62), -- 212
		Color(36, 48, 64, 0), -- 212
		18 -- 212
	) -- 212
	bgDraw:drawCircle( -- 213
		Vec2(mx, my), -- 213
		mr, -- 213
		Color(234, 238, 236, 225) -- 213
	) -- 213
	bgDraw:drawCircle( -- 214
		Vec2(mx + mr * 0.24, my + mr * 0.14), -- 214
		mr * 0.85, -- 214
		Color(14, 18, 28, 118) -- 214
	) -- 214
	local groundY = h * 0.19 -- 217
	local i = 0 -- 218
	do -- 218
		i = 0 -- 219
		while i < 14 do -- 219
			local bx = i * (w / 12) - 24 + math.sin(time * 0.06) * 4 -- 220
			local bw = 58 + hash01(i * 13 + 3) * 82 -- 221
			local bh = h * (0.14 + hash01(i * 29 + 7) * 0.22) -- 222
			local ridgeH = 14 + hash01(i * 19) * 18 -- 223
			bgDraw:drawPolygon( -- 224
				{ -- 224
					Vec2(bx, groundY), -- 225
					Vec2(bx + bw, groundY), -- 226
					Vec2(bx + bw, groundY + bh), -- 227
					Vec2(bx + bw * 0.5, groundY + bh + ridgeH), -- 228
					Vec2(bx, groundY + bh) -- 229
				}, -- 229
				Color(14, 18, 26, 255) -- 230
			) -- 230
			i = i + 1 -- 219
		end -- 219
	end -- 219
	local tx = w * 0.83 -- 234
	local ty0 = groundY -- 235
	local ty1 = h * 0.58 -- 236
	bgDraw:drawPolygon( -- 237
		{ -- 237
			Vec2(tx - 24, ty0), -- 238
			Vec2(tx + 24, ty0), -- 239
			Vec2(tx + 15, ty1), -- 240
			Vec2(tx - 15, ty1) -- 241
		}, -- 241
		Color(18, 23, 34, 255), -- 242
		1.1, -- 242
		Color(72, 84, 98, 130) -- 242
	) -- 242
	bgDraw:drawPolygon( -- 243
		{ -- 243
			Vec2(tx - 32, ty1), -- 244
			Vec2(tx + 32, ty1), -- 245
			Vec2(tx, ty1 + 26) -- 246
		}, -- 246
		Color(24, 30, 42, 255) -- 247
	) -- 247
	local pulse = 0.82 + 0.18 * math.sin(time * 2.2) -- 248
	local lampY = ty1 - 14 -- 249
	fillRadialGlow( -- 250
		bgGlow, -- 250
		tx, -- 250
		lampY, -- 250
		64 * pulse, -- 250
		64 * pulse, -- 250
		Color(238, 198, 128, 118), -- 250
		Color(214, 162, 86, 0), -- 250
		18 -- 250
	) -- 250
	bgGlow:drawDot( -- 251
		Vec2(tx, lampY), -- 251
		4.2, -- 251
		Color(252, 240, 206, 245) -- 251
	) -- 251
	fillVGradRect( -- 254
		bgDraw, -- 254
		0, -- 254
		0, -- 254
		w, -- 254
		groundY, -- 254
		Color(9, 11, 17, 255), -- 254
		Color(20, 24, 34, 255) -- 254
	) -- 254
	bgDraw:drawSegment( -- 255
		Vec2(0, groundY), -- 255
		Vec2(w, groundY), -- 255
		1.4, -- 255
		toColor(PALETTE.silkDim, 145) -- 255
	) -- 255
	fillVGradRect( -- 256
		bgGlow, -- 256
		0, -- 256
		groundY, -- 256
		w, -- 256
		h * 0.18, -- 256
		Color(46, 56, 72, 42), -- 256
		Color(20, 26, 38, 0) -- 256
	) -- 256
	local sx = w * 0.64 -- 259
	bgDraw:drawPolygon( -- 260
		{ -- 260
			Vec2(sx - 24, groundY + 14), -- 261
			Vec2(sx + 14, groundY + 18), -- 262
			Vec2(sx + 16, groundY + 116), -- 263
			Vec2(sx - 16, groundY + 116) -- 264
		}, -- 264
		Color(14, 18, 26, 255), -- 265
		1.1, -- 265
		Color(118, 132, 144, 125) -- 265
	) -- 265
	bgDraw:drawSegment( -- 266
		Vec2(sx - 5, groundY + 46), -- 266
		Vec2(sx - 10, groundY + 2), -- 266
		5.5, -- 266
		Color(12, 16, 24, 255) -- 266
	) -- 266
	bgDraw:drawSegment( -- 267
		Vec2(sx + 6, groundY + 46), -- 267
		Vec2(sx + 12, groundY + 2), -- 267
		5.5, -- 267
		Color(16, 20, 30, 255) -- 267
	) -- 267
	bgDraw:drawCircle( -- 268
		Vec2(sx + 1, groundY + 132), -- 268
		11, -- 268
		Color(18, 22, 32, 255) -- 268
	) -- 268
	bgDraw:drawPolygon( -- 269
		{ -- 269
			Vec2(sx - 18, groundY + 135), -- 270
			Vec2(sx + 20, groundY + 135), -- 271
			Vec2(sx + 1, groundY + 148) -- 272
		}, -- 272
		Color(44, 50, 58, 250) -- 273
	) -- 273
	bgDraw:drawSegment( -- 274
		Vec2(sx + 4, groundY + 96), -- 274
		Vec2(sx + 46, groundY + 88), -- 274
		3, -- 274
		Color(78, 56, 40, 255) -- 274
	) -- 274
	local cx = w * 0.725 -- 276
	bgDraw:drawPolygon( -- 277
		{ -- 277
			Vec2(cx - 18, groundY + 14), -- 278
			Vec2(cx + 16, groundY + 14), -- 279
			Vec2(cx + 11, groundY + 78), -- 280
			Vec2(cx - 11, groundY + 78) -- 281
		}, -- 281
		Color(148, 108, 66, 236), -- 282
		1.2, -- 282
		Color(214, 186, 146, 195) -- 282
	) -- 282
	bgDraw:drawSegment( -- 283
		Vec2(cx - 4, groundY + 22), -- 283
		Vec2(cx - 5, groundY + 2), -- 283
		3.8, -- 283
		Color(24, 20, 24, 255) -- 283
	) -- 283
	bgDraw:drawSegment( -- 284
		Vec2(cx + 4, groundY + 22), -- 284
		Vec2(cx + 5, groundY + 2), -- 284
		3.8, -- 284
		Color(30, 26, 30, 255) -- 284
	) -- 284
	bgDraw:drawCircle( -- 285
		Vec2(cx + 1, groundY + 88), -- 285
		10, -- 285
		Color(212, 192, 168, 240) -- 285
	) -- 285
	fillRadialGlow( -- 286
		bgGlow, -- 286
		cx + 10, -- 286
		groundY + 52, -- 286
		26, -- 286
		26, -- 286
		Color(238, 198, 128, 96), -- 286
		Color(214, 162, 86, 0), -- 286
		14 -- 286
	) -- 286
	bgGlow:drawDot( -- 287
		Vec2(cx + 10, groundY + 52), -- 287
		2.8, -- 287
		Color(252, 238, 202, 240) -- 287
	) -- 287
end -- 195
function StageRenderer.prototype.drawPlayableWorld(self, fgDraw, fgGlow, assets, p, cam, time, occlusion, fadeDt) -- 291
	local theme = themeOf(p.room.key) -- 301
	self:drawFloors( -- 302
		fgDraw, -- 302
		assets, -- 302
		p, -- 302
		cam, -- 302
		theme -- 302
	) -- 302
	self:drawStairs( -- 303
		fgDraw, -- 303
		fgGlow, -- 303
		assets, -- 303
		p, -- 303
		cam, -- 303
		theme -- 303
	) -- 303
	if p.room.key == "s2-drygoods" then -- 303
		self:drawShadowPlay(fgDraw, p, cam) -- 306
	end -- 306
	self:drawSolids( -- 308
		fgDraw, -- 308
		fgGlow, -- 308
		assets, -- 308
		p, -- 308
		cam, -- 308
		theme, -- 308
		time, -- 308
		occlusion, -- 308
		fadeDt -- 308
	) -- 308
	if p.room.key == "s3-archway" then -- 308
		self:drawArchwayAlley( -- 310
			fgDraw, -- 310
			fgGlow, -- 310
			p, -- 310
			cam, -- 310
			time -- 310
		) -- 310
	end -- 310
	if p.room.key == "s2-drygoods" then -- 310
		self:drawDrygoodsWindow( -- 313
			fgDraw, -- 313
			assets, -- 313
			p, -- 313
			cam, -- 313
			occlusion, -- 313
			fadeDt -- 313
		) -- 313
	end -- 313
	if p.room.key == "gate" then -- 313
		self:drawGateShutter( -- 316
			fgDraw, -- 316
			fgGlow, -- 316
			assets, -- 316
			p, -- 316
			cam, -- 316
			time -- 316
		) -- 316
	end -- 316
	self:drawArch(fgDraw, assets, p, cam) -- 318
end -- 291
function StageRenderer.prototype.drawForegroundFraming(self, fgDraw, w, h, _p, _cam) -- 322
	fillVGradRect( -- 330
		fgDraw, -- 330
		0, -- 330
		h - h * 0.15, -- 330
		w, -- 330
		h * 0.15, -- 330
		Color(4, 6, 12, 0), -- 330
		Color(4, 6, 12, 126) -- 330
	) -- 330
	fillVGradRect( -- 331
		fgDraw, -- 331
		0, -- 331
		0, -- 331
		w, -- 331
		h * 0.12, -- 331
		Color(4, 6, 12, 165), -- 331
		Color(4, 6, 12, 0) -- 331
	) -- 331
end -- 322
function StageRenderer.prototype.drawFarMingTown(self, bgDraw, w, h, cam, theme, seed) -- 335
	local baseY = cam.groundScreenY - 8 -- 343
	local shift = -cam.x * 0.2 * cam.ppu -- 344
	local colW = 112 -- 345
	local first = math.floor((-shift - colW) / colW) -- 346
	local count = math.ceil(w / colW) + 3 -- 347
	local i = 0 -- 348
	do -- 348
		i = 0 -- 349
		while i < count do -- 349
			local idx = first + i -- 350
			local r1 = hash01(seed + idx * 13.7) -- 351
			local r2 = hash01(seed + idx * 29.3) -- 352
			local x = idx * colW + shift -- 353
			local bw = colW * (0.72 + r1 * 0.42) -- 354
			local bh = h * (0.14 + r2 * 0.24) -- 355
			local ridgeH = 14 + r1 * 18 -- 356
			bgDraw:drawPolygon( -- 357
				{ -- 357
					Vec2(x, baseY), -- 358
					Vec2(x + bw, baseY), -- 359
					Vec2(x + bw, baseY + bh), -- 360
					Vec2(x + bw * 0.5, baseY + bh + ridgeH), -- 361
					Vec2(x, baseY + bh) -- 362
				}, -- 362
				toColor(theme.farBuilding) -- 363
			) -- 363
			i = i + 1 -- 349
		end -- 349
	end -- 349
end -- 335
function StageRenderer.prototype.drawFarForest(self, bgDraw, w, h, cam, theme, seed) -- 367
	local baseY = cam.groundScreenY - 8 -- 375
	local shift = -cam.x * 0.22 * cam.ppu -- 376
	local step = 76 -- 377
	local first = math.floor((-shift - step) / step) -- 378
	local count = math.ceil(w / step) + 4 -- 379
	local i = 0 -- 380
	do -- 380
		i = 0 -- 381
		while i < count do -- 381
			local idx = first + i -- 382
			local r1 = hash01(seed + idx * 11.3) -- 383
			local r2 = hash01(seed + idx * 23.9) -- 384
			local cx = idx * step + shift -- 385
			local tw = 34 + r1 * 38 -- 386
			local th = h * (0.24 + r2 * 0.34) -- 387
			bgDraw:drawPolygon( -- 388
				{ -- 388
					Vec2(cx - tw, baseY), -- 389
					Vec2(cx + tw, baseY), -- 390
					Vec2(cx, baseY + th) -- 391
				}, -- 391
				toColor(theme.farBuilding) -- 392
			) -- 392
			bgDraw:drawPolygon( -- 393
				{ -- 393
					Vec2(cx - tw * 0.72, baseY + th * 0.32), -- 394
					Vec2(cx + tw * 0.72, baseY + th * 0.32), -- 395
					Vec2(cx, baseY + th * 1.12) -- 396
				}, -- 396
				toColor(theme.farBuilding) -- 397
			) -- 397
			i = i + 1 -- 381
		end -- 381
	end -- 381
end -- 367
function StageRenderer.prototype.drawMidForest(self, bgDraw, bgGlow, w, h, cam, theme, time, seed) -- 401
	local baseY = cam.groundScreenY - 4 -- 411
	local shift = -cam.x * 0.52 * cam.ppu -- 412
	local span = 156 -- 413
	local first = math.floor((-shift - span) / span) -- 414
	local count = math.ceil(w / span) + 3 -- 415
	local col = toColor(theme.midBuilding) -- 416
	local i = 0 -- 418
	do -- 418
		i = 0 -- 419
		while i < count do -- 419
			local idx = first + i -- 420
			local r = hash01(seed + idx * 19.7) -- 421
			local x = idx * span + shift -- 422
			local trunkW = 14 + r * 14 -- 423
			local sway = math.sin(time * 0.9 + idx) * 4 -- 424
			bgDraw:drawPolygon( -- 425
				{ -- 425
					Vec2(x - trunkW * 0.5, baseY), -- 426
					Vec2(x + trunkW * 0.5, baseY), -- 427
					Vec2(x + trunkW * 0.25 + sway, h), -- 428
					Vec2(x - trunkW * 0.3 + sway, h) -- 429
				}, -- 429
				col -- 430
			) -- 430
			if idx % 3 == 0 then -- 430
				bgGlow:drawVertices({ -- 433
					{ -- 434
						Vec2(x + 40, h), -- 434
						Color(110, 232, 200, 26) -- 434
					}, -- 434
					{ -- 435
						Vec2(x + 115, h), -- 435
						Color(110, 232, 200, 0) -- 435
					}, -- 435
					{ -- 436
						Vec2(x - 60, baseY), -- 436
						Color(110, 232, 200, 0) -- 436
					} -- 436
				}) -- 436
			end -- 436
			i = i + 1 -- 419
		end -- 419
	end -- 419
end -- 401
function StageRenderer.prototype.drawDistantNorthTower(self, bgDraw, bgGlow, w, h, cam, p, time) -- 442
	local scale = 0.55 -- 452
	if p.room.key == "village" then -- 452
		scale = 0.72 -- 454
	elseif p.room.key == "forest" then -- 454
		scale = 0.92 -- 456
	elseif p.room.key == "tower" then -- 456
		scale = 1.15 -- 458
	end -- 458
	local tx = w * 0.84 - (cam.x - p.room.minX) * 0.04 -- 460
	local baseY = cam.groundScreenY - 8 -- 461
	local towerH = h * 0.42 * scale -- 462
	local bw = 20 * scale -- 463
	bgDraw:drawPolygon( -- 464
		{ -- 464
			Vec2(tx - bw, baseY), -- 465
			Vec2(tx + bw, baseY), -- 466
			Vec2(tx + bw * 0.45, baseY + towerH), -- 467
			Vec2(tx - bw * 0.45, baseY + towerH) -- 468
		}, -- 468
		Color(14, 24, 38, 240) -- 469
	) -- 469
	bgDraw:drawSegment( -- 470
		Vec2(tx, baseY + towerH), -- 470
		Vec2(tx, baseY + towerH + 28 * scale), -- 470
		1.8, -- 470
		Color(180, 210, 238, 200) -- 470
	) -- 470
	local topY = baseY + towerH + 24 * scale -- 472
	local pulse = 0.78 + 0.22 * math.sin(time * 2.2) -- 473
	fillRadialGlow( -- 474
		bgGlow, -- 474
		tx, -- 474
		topY, -- 474
		56 * scale * pulse, -- 474
		56 * scale * pulse, -- 474
		Color(255, 224, 152, 118), -- 474
		Color(255, 190, 96, 0), -- 474
		18 -- 474
	) -- 474
	bgGlow:drawDot( -- 475
		Vec2(tx, topY), -- 475
		3.6 * scale, -- 475
		Color(255, 246, 220, 255) -- 475
	) -- 475
end -- 442
function StageRenderer.prototype.drawFloors(self, fgDraw, assets, p, cam, theme) -- 478
	local grass = p.room.key == "forest" or p.room.key == "outside" -- 485
	do -- 485
		local i = 0 -- 486
		while i < #p.room.floors do -- 486
			local floor = p.room.floors[i + 1] -- 487
			local left = cam:sx(floor.x0) -- 488
			local right = cam:sx(floor.x1) -- 489
			local isMain = floor.y <= 0.1 -- 490
			local ____isMain_0 -- 491
			if isMain then -- 491
				____isMain_0 = p.room.depth -- 491
			else -- 491
				____isMain_0 = nil -- 491
			end -- 491
			local road = ____isMain_0 -- 491
			local top = cam:sy(floor.y, road and road.min or 0) -- 492
			if road ~= nil then -- 492
				self:drawRoad( -- 494
					fgDraw, -- 494
					assets, -- 494
					i, -- 494
					left, -- 494
					right, -- 494
					top, -- 494
					cam:sy(floor.y, road.max), -- 494
					cam, -- 494
					theme -- 494
				) -- 494
			end -- 494
			local height = cam:len(isMain and 22 or 12) -- 496
			local bottom = top - height -- 497
			if isMain and bottom > 0 then -- 497
				fillVGradRect( -- 499
					fgDraw, -- 499
					left, -- 499
					0, -- 499
					right - left, -- 499
					bottom + 1, -- 499
					toColor(PALETTE.voidDark), -- 500
					toColor(theme.groundBody) -- 500
				) -- 500
			end -- 500
			fgDraw:drawRect( -- 502
				Rect(left, bottom, right - left, height), -- 502
				toColor(PALETTE.steelDark) -- 502
			) -- 502
			local step = cam:len(96) -- 503
			local start = math.max( -- 504
				0, -- 504
				math.floor(-left / step) -- 504
			) -- 504
			do -- 504
				local j = start -- 505
				while left + j * step < math.min(right, cam.viewW) do -- 505
					local x = left + j * step -- 506
					local width = math.min(step, right - x) -- 507
					assets:tryPlace( -- 508
						"slab", -- 508
						(("deck_" .. tostring(i)) .. "_") .. tostring(j), -- 508
						x + width * 0.5, -- 508
						bottom, -- 508
						width, -- 508
						height -- 508
					) -- 508
					if grass and isMain and j % 3 == 1 then -- 508
						assets:tryPlace( -- 510
							"grass_low", -- 510
							(("edge_" .. tostring(i)) .. "_") .. tostring(j), -- 510
							x + width * 0.5, -- 510
							top - cam:len(3), -- 511
							width * 0.74, -- 511
							cam:len(13), -- 511
							{opacity = 0.83, layer = 1} -- 511
						) -- 511
					end -- 511
					j = j + 1 -- 505
				end -- 505
			end -- 505
			fgDraw:drawSegment( -- 514
				Vec2(left, top), -- 514
				Vec2(right, top), -- 514
				1, -- 514
				toColor(theme.groundRim, 140) -- 514
			) -- 514
			i = i + 1 -- 486
		end -- 486
	end -- 486
end -- 478
function StageRenderer.prototype.drawRoad(self, draw, _assets, _floor, left, right, front, back, cam, theme) -- 518
	local width = right - left -- 523
	local height = back - front -- 524
	if width <= 1 or height <= 1 then -- 524
		return -- 526
	end -- 526
	local nearCol = lerpRGBA(theme.groundBody, PALETTE.steelMid, 0.42) -- 529
	local farCol = lerpRGBA(theme.groundBody, PALETTE.voidDark, 0.42) -- 530
	fillVGradRect( -- 531
		draw, -- 531
		left, -- 531
		front, -- 531
		width, -- 531
		height, -- 531
		toColor(nearCol), -- 531
		toColor(farCol) -- 531
	) -- 531
	local bands = { -- 533
		0, -- 533
		0.3, -- 533
		0.58, -- 533
		0.81, -- 533
		1 -- 533
	} -- 533
	local jointDark = Color(14, 17, 22, 115) -- 534
	local jointHi = toColor(theme.groundRim, 36) -- 535
	local visLeft = math.max(left, -40) -- 536
	local visRight = math.min(right, cam.viewW + 40) -- 537
	do -- 537
		local row = 0 -- 538
		while row < #bands - 1 do -- 538
			local y0 = front + bands[row + 1] * height -- 539
			local y1 = front + bands[row + 1 + 1] * height -- 540
			local rowH = y1 - y0 -- 541
			local slabWidth = math.max( -- 542
				24, -- 542
				cam:len(84 - row * 10) -- 542
			) -- 542
			local offset = left - row % 2 * slabWidth * 0.5 -- 543
			local start = math.max( -- 544
				0, -- 544
				math.floor((visLeft - offset) / slabWidth) -- 544
			) -- 544
			do -- 544
				local col = start -- 545
				while offset + col * slabWidth < visRight do -- 545
					do -- 545
						local sx0 = math.max(left, offset + col * slabWidth) -- 546
						local sx1 = math.min(right, offset + (col + 1) * slabWidth) -- 547
						local sw = sx1 - sx0 -- 548
						if sw <= 2 then -- 548
							goto __continue64 -- 550
						end -- 550
						local shade = (col * 7 + row * 13) % 3 * 0.04 -- 552
						local stoneCol = lerpRGBA(nearCol, farCol, bands[row + 1] * 0.85 + shade) -- 553
						draw:drawRect( -- 554
							Rect( -- 554
								sx0 + 0.5, -- 554
								y0 + 0.5, -- 554
								sw - 1, -- 554
								math.max(1, rowH - 1) -- 554
							), -- 554
							toColor(stoneCol, 195) -- 554
						) -- 554
						draw:drawSegment( -- 555
							Vec2(sx0, y0), -- 555
							Vec2(sx0, y1), -- 555
							0.8, -- 555
							jointDark -- 555
						) -- 555
					end -- 555
					::__continue64:: -- 555
					col = col + 1 -- 545
				end -- 545
			end -- 545
			draw:drawSegment( -- 557
				Vec2(left, y0), -- 557
				Vec2(right, y0), -- 557
				0.9, -- 557
				jointDark -- 557
			) -- 557
			draw:drawSegment( -- 558
				Vec2(left, y0 + 1), -- 558
				Vec2(right, y0 + 1), -- 558
				0.6, -- 558
				jointHi -- 558
			) -- 558
			row = row + 1 -- 538
		end -- 538
	end -- 538
	draw:drawSegment( -- 561
		Vec2(left, front), -- 561
		Vec2(right, front), -- 561
		1.4, -- 561
		toColor(theme.groundRim, 135) -- 561
	) -- 561
	draw:drawSegment( -- 562
		Vec2(left, back), -- 562
		Vec2(right, back), -- 562
		1.3, -- 562
		toColor(theme.groundRim, 92) -- 562
	) -- 562
	local texTileW = math.max( -- 565
		88, -- 565
		cam:len(128) -- 565
	) -- 565
	local texStart = math.max( -- 566
		0, -- 566
		math.floor((visLeft - left) / texTileW) -- 566
	) -- 566
	local stoneTint = toColor( -- 567
		lerpRGBA(theme.groundTop, PALETTE.rimSilver, 0.25), -- 567
		255 -- 567
	) -- 567
	do -- 567
		local tcol = texStart -- 568
		while left + tcol * texTileW < visRight do -- 568
			do -- 568
				local tx0 = left + tcol * texTileW -- 569
				local tw = math.min(texTileW, right - tx0) -- 570
				if tw <= 4 then -- 570
					goto __continue67 -- 572
				end -- 572
				_assets:tryPlacePath( -- 574
					"assets/art/tex_diorama_ming.clip|ming_stone", -- 575
					(("road_stone_" .. tostring(_floor)) .. "_") .. tostring(tcol), -- 576
					tx0 + tw * 0.5, -- 577
					front, -- 578
					tw + 0.5, -- 579
					height, -- 580
					{ -- 581
						anchorX = 0.5, -- 582
						anchorY = 0, -- 583
						opacity = 0.14, -- 584
						color = stoneTint, -- 585
						smooth = true, -- 586
						layer = -18 -- 587
					} -- 587
				) -- 587
			end -- 587
			::__continue67:: -- 587
			tcol = tcol + 1 -- 568
		end -- 568
	end -- 568
end -- 518
function StageRenderer.prototype.drawStairs(self, fgDraw, fgGlow, assets, p, cam, theme) -- 593
	local i = 0 -- 601
	do -- 601
		i = 0 -- 602
		while i < #p.room.stairs do -- 602
			do -- 602
				local st = p.room.stairs[i + 1] -- 603
				if p.room.key == "s3-archway" then -- 603
					goto __continue71 -- 606
				end -- 606
				local n = st.steps + 1 -- 608
				local stepW = (st.x1 - st.x0) / n -- 609
				local dMin = p.room.depth ~= nil and (st.depth ~= nil and st.depth.min or p.room.depth.min) or 0 -- 610
				local dMax = p.room.depth ~= nil and (st.depth ~= nil and st.depth.max or p.room.depth.max) or 0 -- 613
				local flatTop = math.abs(st.y1 - st.y0) < 0.01 -- 616
				local streetLanding = p.room.key == "s1-crossroad" -- 617
				local baseWorldY = (flatTop or streetLanding) and 0 or math.max(0, st.y0) -- 618
				local stairLayer = p.room.depth ~= nil and depthOrder(dMin, 0) or 0 -- 619
				local k = 0 -- 620
				do -- 620
					k = 0 -- 621
					while k < n do -- 621
						do -- 621
							local wy = n <= 1 and st.y1 or st.y0 + (st.y1 - st.y0) * k / (n - 1) -- 622
							local wx0 = st.x0 + stepW * k -- 623
							local wx1 = wx0 + stepW -- 624
							local x0 = cam:sx(wx0) -- 625
							local x1 = cam:sx(wx1) -- 626
							if x1 < 0 or x0 > cam.viewW then -- 626
								goto __continue74 -- 628
							end -- 628
							local y1 = cam:sy(wy, dMin) -- 630
							local y0 = cam:sy(baseWorldY, dMin) -- 631
							local yRear = cam:sy(wy, dMax) -- 632
							if streetLanding then -- 632
								local sw = x1 - x0 -- 635
								local center = (x0 + x1) * 0.5 -- 636
								local tint = Color(169, 171, 169, 255) -- 637
								if y1 > y0 + 2 then -- 637
									fgDraw:drawRect( -- 639
										Rect(x0, y0, sw, y1 - y0), -- 639
										Color(55, 59, 65, 255) -- 639
									) -- 639
									assets:tryPlace( -- 640
										"wall", -- 640
										(("s1_stone_riser_" .. tostring(i)) .. "_") .. tostring(k), -- 640
										center, -- 640
										y0, -- 640
										sw + 0.5, -- 641
										y1 - y0, -- 641
										{layer = stairLayer, color = tint} -- 641
									) -- 641
								end -- 641
								if yRear > y1 + 1 then -- 641
									fgDraw:drawRect( -- 644
										Rect(x0, y1, sw, yRear - y1), -- 644
										Color(84, 89, 94, 255) -- 644
									) -- 644
									assets:tryPlace( -- 645
										"fe_ground_brick", -- 645
										(("s1_stone_tread_" .. tostring(i)) .. "_") .. tostring(k), -- 645
										center, -- 645
										y1, -- 645
										sw + 0.5, -- 646
										yRear - y1, -- 646
										{ -- 646
											layer = stairLayer + 1, -- 646
											color = Color(150, 157, 161, 255) -- 646
										} -- 646
									) -- 646
								end -- 646
								if wy > 0 then -- 646
									assets:tryPlace( -- 649
										"slab", -- 649
										(("s1_stone_nosing_" .. tostring(i)) .. "_") .. tostring(k), -- 649
										center, -- 649
										y1 - cam:len(3), -- 649
										sw + 0.5, -- 650
										cam:len(4), -- 650
										{layer = stairLayer + 2, color = tint} -- 650
									) -- 650
								end -- 650
								goto __continue74 -- 652
							end -- 652
							if yRear > y1 + 1 then -- 652
								fgDraw:drawRect( -- 655
									Rect(x0, y1, x1 - x0, yRear - y1), -- 655
									toColor( -- 655
										lerpRGBA(theme.groundTop, PALETTE.steelMid, 0.35), -- 655
										235 -- 655
									), -- 655
									0.7, -- 655
									toColor(theme.groundRim, 95) -- 655
								) -- 655
							end -- 655
							if y1 > y0 + 2 then -- 655
								fgDraw:drawRect( -- 658
									Rect(x0, y0, x1 - x0, y1 - y0), -- 658
									toColor(PALETTE.steelDark, 235) -- 658
								) -- 658
								fgDraw:drawRect( -- 659
									Rect(x0, y1 - 4, x1 - x0, 4), -- 659
									toColor(theme.groundTop) -- 659
								) -- 659
								assets:tryPlace( -- 660
									"wall", -- 660
									(("stairs_" .. tostring(i)) .. "_") .. tostring(k), -- 660
									(x0 + x1) * 0.5, -- 660
									y0, -- 660
									x1 - x0, -- 661
									y1 - y0, -- 661
									{opacity = 0.76, layer = stairLayer} -- 661
								) -- 661
								assets:tryPlace( -- 662
									"slab", -- 662
									(("step_top_" .. tostring(i)) .. "_") .. tostring(k), -- 662
									(x0 + x1) * 0.5, -- 662
									y1 - cam:len(4), -- 662
									x1 - x0, -- 663
									cam:len(4), -- 663
									{layer = stairLayer + 1} -- 663
								) -- 663
							end -- 663
							fgDraw:drawSegment( -- 665
								Vec2(x0, y1), -- 665
								Vec2(x1, y1), -- 665
								1.6, -- 665
								toColor(theme.groundRim) -- 665
							) -- 665
							fgGlow:drawSegment( -- 666
								Vec2(x0, y1 + 1), -- 666
								Vec2(x1, y1 + 1), -- 666
								0.9, -- 666
								toColor(theme.accent, 50) -- 666
							) -- 666
						end -- 666
						::__continue74:: -- 666
						k = k + 1 -- 621
					end -- 621
				end -- 621
			end -- 621
			::__continue71:: -- 621
			i = i + 1 -- 602
		end -- 602
	end -- 602
end -- 593
function StageRenderer.prototype.drawDrygoodsWindow(self, draw, art, p, cam, occlusion, dt) -- 672
	local gate = DRYGOODS_WINDOW -- 674
	local x0 = p.ox + gate.x -- 675
	local x1 = x0 + gate.width -- 676
	local left = cam:sx(x0) -- 677
	local right = cam:sx(x1) -- 678
	local n = cam:len(1) -- 679
	if right + n * 30 < 0 or left - n * 30 > cam.viewW then -- 679
		return -- 680
	end -- 680
	local box = __TS__ArrayFind( -- 681
		p.boxes, -- 681
		function(____, b) return b.id == "s2_board" end -- 681
	) -- 681
	local span = box and box.depth or p.room.depth -- 683
	if span == nil then -- 683
		return -- 684
	end -- 684
	local drawDepth = (span.min + span.max) * 0.5 -- 685
	local foot = cam:sy(0, drawDepth) -- 686
	local layer = depthOrder(drawDepth, 0) -- 687
	local cx = (left + right) * 0.5 -- 688
	local width = right - left -- 689
	local top = gate.sill + gate.height -- 690
	local ____opt_5 = p.run.props.s2_board -- 690
	local open = (____opt_5 and ____opt_5.broken) == true -- 691
	local progress = open and math.max( -- 692
		0, -- 692
		math.min( -- 692
			1, -- 692
			p:drygoodsBoardLift() / gate.lift -- 692
		) -- 692
	) or 0 -- 692
	local boardX = cx + width * progress * 1.12 -- 693
	local boardAlpha = 1 - progress * 0.86 -- 694
	local boardTop = foot + top * n -- 695
	local boardBottom = foot + gate.sill * n -- 696
	local boardH = boardTop - boardBottom -- 697
	local occlDepth = {min = drawDepth - 16, max = drawDepth + 16} -- 698
	local boardOpacity = open and boardAlpha * occlusion:update("drygoods_gate", { -- 699
		x0 = boardX - width * 0.5, -- 701
		x1 = boardX + width * 0.5, -- 701
		y0 = gate.sill, -- 702
		y1 = top, -- 702
		depth = occlDepth -- 702
	}, p, dt) or occlusion:update("drygoods_gate", { -- 702
		x0 = x0, -- 704
		x1 = x1, -- 704
		y0 = gate.sill, -- 704
		y1 = top, -- 704
		depth = occlDepth -- 704
	}, p, dt) -- 704
	local darkWood = Color(74, 56, 42, 255) -- 705
	draw:drawEllipse( -- 707
		Vec2(cx, foot + 2 * n), -- 707
		width * 0.7, -- 707
		3.4 * n, -- 707
		Color(11, 12, 16, 140) -- 707
	) -- 707
	art:tryPlace( -- 709
		"slab", -- 709
		"s2_gate_threshold", -- 709
		cx, -- 709
		foot - 1 * n, -- 709
		width + 24 * n, -- 709
		7 * n, -- 709
		{ -- 710
			layer = layer, -- 710
			color = Color(126, 130, 134, 255) -- 710
		} -- 710
	) -- 710
	draw:drawRect( -- 711
		Rect(left - gate.jamb * n, foot, gate.jamb * 1.4 * n, 9 * n), -- 711
		Color(74, 80, 86, 255) -- 711
	) -- 711
	draw:drawRect( -- 712
		Rect(right - gate.jamb * 0.4 * n, foot, gate.jamb * 1.4 * n, 9 * n), -- 712
		Color(70, 76, 82, 255) -- 712
	) -- 712
	if boardH > 2 then -- 712
		local doorLeft = boardX - width * 0.5 -- 716
		local planks = 5 -- 717
		local plankW = width / planks -- 718
		local alpha = math.floor(255 * boardOpacity + 0.5) -- 719
		do -- 719
			local i = 0 -- 720
			while i < planks do -- 720
				local shade = 0.9 + hash01(gate.x * 0.13 + i * 2.7) * 0.16 -- 721
				local px = doorLeft + plankW * i -- 722
				fillVGradRect( -- 723
					draw, -- 723
					px, -- 723
					boardBottom, -- 723
					plankW + 0.7, -- 723
					boardH, -- 723
					Color( -- 724
						math.floor(58 * shade + 0.5), -- 724
						math.floor(44 * shade + 0.5), -- 724
						math.floor(33 * shade + 0.5), -- 724
						alpha -- 724
					), -- 724
					Color( -- 725
						math.floor(132 * shade + 0.5), -- 725
						math.floor(108 * shade + 0.5), -- 725
						math.floor(82 * shade + 0.5), -- 725
						alpha -- 725
					) -- 725
				) -- 725
				if i > 0 then -- 725
					draw:drawSegment( -- 727
						Vec2(px, boardBottom + n), -- 727
						Vec2(px, boardTop - n), -- 727
						0.8, -- 727
						Color( -- 728
							46, -- 728
							35, -- 728
							27, -- 728
							math.floor(200 * boardOpacity + 0.5) -- 728
						) -- 728
					) -- 728
				end -- 728
				i = i + 1 -- 720
			end -- 720
		end -- 720
		for ____, t in ipairs({0.14, 0.8}) do -- 732
			local y = boardBottom + boardH * t -- 733
			local bh = math.max(2.2, n * 4.2) -- 734
			fillVGradRect( -- 735
				draw, -- 735
				doorLeft, -- 735
				y, -- 735
				width, -- 735
				bh, -- 735
				Color( -- 736
					60, -- 736
					46, -- 736
					35, -- 736
					math.floor(235 * boardOpacity + 0.5) -- 736
				), -- 736
				Color( -- 737
					104, -- 737
					83, -- 737
					62, -- 737
					math.floor(235 * boardOpacity + 0.5) -- 737
				) -- 737
			) -- 737
			draw:drawSegment( -- 738
				Vec2(doorLeft, y), -- 738
				Vec2(doorLeft + width, y), -- 738
				0.7, -- 738
				Color( -- 739
					150, -- 739
					124, -- 739
					92, -- 739
					math.floor(150 * boardOpacity + 0.5) -- 739
				) -- 739
			) -- 739
		end -- 739
		do -- 739
			local i = 0 -- 742
			while i < planks do -- 742
				local px = doorLeft + plankW * (i + 0.5) -- 743
				for ____, t in ipairs({0.24, 0.7}) do -- 744
					draw:drawCircle( -- 745
						Vec2(px, boardBottom + boardH * t), -- 745
						math.max(0.8, 1.3 * n), -- 745
						Color( -- 746
							40, -- 746
							34, -- 746
							30, -- 746
							math.floor(230 * boardOpacity + 0.5) -- 746
						) -- 746
					) -- 746
				end -- 746
				i = i + 1 -- 742
			end -- 742
		end -- 742
		draw:drawSegment( -- 749
			Vec2(doorLeft, boardBottom), -- 749
			Vec2(doorLeft + width, boardBottom), -- 749
			0.9, -- 749
			Color(38, 28, 21, alpha) -- 750
		) -- 750
		if progress < 0.02 then -- 750
			draw:drawSegment( -- 753
				Vec2(left + width * 0.06, boardBottom + boardH * 0.12), -- 753
				Vec2(right - width * 0.06, boardBottom + boardH * 0.12), -- 754
				1.2, -- 754
				Color(196, 190, 174, 150) -- 754
			) -- 754
		end -- 754
	end -- 754
	for ____, side in ipairs({-1, 1}) do -- 759
		local px = side < 0 and left or right -- 760
		local key = side < 0 and "s2_gate_post_l" or "s2_gate_post_r" -- 761
		do -- 761
			local segment = 0 -- 762
			while segment < 3 do -- 762
				local h = (top + 15) / 3 -- 763
				art:tryPlace( -- 764
					"fe_pillar_wood", -- 764
					(key .. "_") .. tostring(segment), -- 764
					px, -- 764
					foot + h * segment * n, -- 764
					gate.jamb * n, -- 765
					h * n + 0.5, -- 765
					{layer = layer + 2, color = darkWood} -- 765
				) -- 765
				segment = segment + 1 -- 762
			end -- 762
		end -- 762
	end -- 762
	art:tryPlace( -- 768
		"fe_beam_wood", -- 768
		"s2_gate_lintel", -- 768
		cx, -- 768
		foot + (top + 6) * n, -- 768
		width + 30 * n, -- 768
		12 * n, -- 768
		{layer = layer + 3, color = darkWood} -- 769
	) -- 769
	draw:drawSegment( -- 770
		Vec2(left, foot + (top + 6) * n), -- 770
		Vec2(right, foot + (top + 6) * n), -- 770
		1, -- 770
		Color(116, 96, 74, 230) -- 770
	) -- 770
	if progress < 0.02 then -- 770
		local ring = Vec2(cx + width * 0.28, boardTop - boardH * 0.58) -- 773
		draw:drawCircle( -- 774
			ring, -- 774
			math.max(1.6, 2.6 * n), -- 774
			Color(112, 100, 86, 220) -- 774
		) -- 774
		draw:drawCircle( -- 775
			ring, -- 775
			math.max(0.9, 1.4 * n), -- 775
			Color(38, 34, 33, 240) -- 775
		) -- 775
		draw:drawSegment( -- 776
			Vec2(cx + width * 0.28, boardTop - boardH * 0.58), -- 776
			Vec2(cx + width * 0.28, boardTop - boardH * 0.58 - 5 * n), -- 777
			1.2, -- 777
			Color(92, 82, 72, 220) -- 777
		) -- 777
	end -- 777
end -- 672
function StageRenderer.prototype.drawShadowPlay(self, draw, p, cam) -- 782
	local ____opt_7 = p.run.props.s2_board -- 782
	if (____opt_7 and ____opt_7.broken) ~= true then -- 782
		return -- 783
	end -- 783
	local n = cam:len(1) -- 784
	local ____p_shadowDiscOn_11 = p.shadowDiscOn -- 785
	if not ____p_shadowDiscOn_11 then -- 785
		local ____opt_9 = p.run.props.opt_shadowdisc -- 785
		____p_shadowDiscOn_11 = (____opt_9 and ____opt_9.broken) == true -- 785
	end -- 785
	local on = ____p_shadowDiscOn_11 -- 785
	local t = p.shadowDiscT -- 786
	local merge = on and math.max( -- 787
		0, -- 787
		math.min(1, t / 1.2) -- 787
	) or 0 -- 787
	local ease = merge * merge * (3 - 2 * merge) -- 788
	local wallX = cam:sx(p.ox + 860) -- 791
	local wallFoot = cam:sy(42, 20) -- 792
	local lit = on and 0.55 + 0.45 * math.min(1, t / 1.2) or 0.28 -- 793
	fillRadialGlow( -- 794
		draw, -- 794
		wallX, -- 794
		wallFoot - 34 * n, -- 794
		76 * n, -- 794
		58 * n, -- 794
		Color( -- 795
			255, -- 795
			210, -- 795
			152, -- 795
			math.floor(46 * lit + 0.5) -- 795
		), -- 795
		Color(255, 182, 116, 0), -- 795
		20 -- 795
	) -- 795
	fillRadialGlow( -- 796
		draw, -- 796
		wallX, -- 796
		wallFoot - 30 * n, -- 796
		42 * n, -- 796
		34 * n, -- 796
		Color( -- 797
			255, -- 797
			226, -- 797
			178, -- 797
			math.floor(62 * lit + 0.5) -- 797
		), -- 797
		Color(255, 198, 138, 0), -- 797
		16 -- 797
	) -- 797
	draw:drawEllipse( -- 800
		Vec2(wallX, wallFoot + 1.5 * n), -- 800
		62 * n, -- 800
		3 * n, -- 800
		Color(36, 26, 20, on and 70 or 46) -- 800
	) -- 800
	local tallX = wallX - (54 - 24 * ease) * n -- 803
	local smallX = wallX + (56 - 26 * ease) * n -- 804
	local shade = on and 142 or 116 -- 805
	self:drawShadowFigure( -- 806
		draw, -- 806
		tallX, -- 806
		wallFoot, -- 806
		78 * n, -- 806
		1, -- 806
		Color(36, 26, 21, shade) -- 806
	) -- 806
	self:drawShadowFigure( -- 807
		draw, -- 807
		smallX, -- 807
		wallFoot, -- 807
		54 * n, -- 807
		0.92, -- 807
		Color(36, 26, 21, shade) -- 807
	) -- 807
	local kidIn = 0 -- 810
	if on and t > 1.1 and t < 3.4 then -- 810
		local u = (t - 1.1) / 2.3 -- 812
		kidIn = u < 0.3 and u / 0.3 or (u > 0.7 and math.max(0, (1 - u) / 0.3) or 1) -- 813
	end -- 813
	if kidIn > 0.01 then -- 813
		local kidX = wallX + (28 - 22 * kidIn) * n -- 816
		self:drawShadowFigure( -- 817
			draw, -- 817
			kidX, -- 817
			wallFoot, -- 817
			44 * n, -- 817
			0.9, -- 817
			Color( -- 817
				44, -- 817
				29, -- 817
				23, -- 817
				math.floor(128 * kidIn + 0.5) -- 817
			) -- 817
		) -- 817
	end -- 817
	self:drawShadowDisc( -- 820
		draw, -- 820
		cam:sx(p.ox + 730), -- 820
		cam:sy(0, 12), -- 820
		n, -- 820
		on, -- 820
		t -- 820
	) -- 820
end -- 782
function StageRenderer.prototype.drawShadowFigure(self, draw, x, foot, h, scale, col) -- 824
	local headR = math.max(1.6, h * 0.105) -- 826
	local shoulderY = foot - h + headR * 2.1 -- 827
	local bodyW = math.max(2.4, h * 0.23 * scale) -- 828
	draw:drawCircle( -- 829
		Vec2(x, foot - h + headR), -- 829
		headR, -- 829
		col -- 829
	) -- 829
	draw:drawPolygon( -- 830
		{ -- 830
			Vec2(x - bodyW * 0.52, shoulderY), -- 831
			Vec2(x + bodyW * 0.52, shoulderY), -- 832
			Vec2(x + bodyW * 0.46, foot - h * 0.22), -- 833
			Vec2(x + bodyW * 0.34, foot), -- 834
			Vec2(x + bodyW * 0.06, foot), -- 835
			Vec2(x - bodyW * 0.12, foot - h * 0.2), -- 836
			Vec2(x - bodyW * 0.3, foot), -- 837
			Vec2(x - bodyW * 0.58, foot) -- 838
		}, -- 838
		col -- 839
	) -- 839
end -- 824
function StageRenderer.prototype.drawShadowDisc(self, draw, x, foot, n, on, t) -- 843
	draw:drawEllipse( -- 844
		Vec2(x, foot + 1 * n), -- 844
		15 * n, -- 844
		2.6 * n, -- 844
		Color(9, 9, 12, 125) -- 844
	) -- 844
	draw:drawRect( -- 845
		Rect(x - 9 * n, foot - 8 * n, 18 * n, 8 * n), -- 845
		Color(70, 52, 39, 245) -- 845
	) -- 845
	draw:drawSegment( -- 846
		Vec2(x - 9 * n, foot - 8 * n), -- 846
		Vec2(x + 9 * n, foot - 8 * n), -- 846
		1, -- 846
		Color(122, 98, 74, 225) -- 846
	) -- 846
	local cy = foot - 20 * n -- 847
	local r = 12 * n -- 848
	local spin = on and math.min(1, t / 1.2) or 0 -- 849
	draw:drawCircle( -- 850
		Vec2(x, cy), -- 850
		r, -- 850
		Color(226, 208, 172, on and 240 or 218) -- 850
	) -- 850
	draw:drawRing( -- 851
		Vec2(x, cy), -- 851
		r * 0.72, -- 851
		r * 0.98, -- 851
		Color(0, 0, 0, 0), -- 851
		1.4, -- 851
		Color(72, 56, 42, 232) -- 851
	) -- 851
	do -- 851
		local i = 0 -- 852
		while i < 6 do -- 852
			local ang = i / 6 * math.pi * 2 + spin * math.pi * 1.6 -- 853
			draw:drawCircle( -- 854
				Vec2( -- 854
					x + math.cos(ang) * r * 0.5, -- 854
					cy + math.sin(ang) * r * 0.5 -- 854
				), -- 854
				math.max(0.7, 1.1 * n), -- 855
				Color(88, 68, 50, 200) -- 855
			) -- 855
			i = i + 1 -- 852
		end -- 852
	end -- 852
	draw:drawSegment( -- 857
		Vec2(x + r * 0.92, cy), -- 857
		Vec2(x + r * 1.5, cy + 4 * n), -- 857
		1.4 * n, -- 857
		Color(94, 72, 52, 240) -- 857
	) -- 857
	draw:drawCircle( -- 858
		Vec2(x + r * 1.5, cy + 4 * n), -- 858
		math.max(1, 1.6 * n), -- 858
		Color(58, 44, 33, 245) -- 858
	) -- 858
	if on then -- 858
		fillRadialGlow( -- 860
			draw, -- 860
			x, -- 860
			cy, -- 860
			r * 1.9, -- 860
			r * 1.9, -- 860
			Color( -- 861
				255, -- 861
				214, -- 861
				156, -- 861
				math.floor(18 + 10 * math.min(1, t / 1.2) + 0.5) -- 861
			), -- 861
			Color(255, 192, 124, 0), -- 861
			16 -- 861
		) -- 861
	end -- 861
end -- 843
function StageRenderer.prototype.drawArchwayAlley(self, draw, glow, p, cam, time) -- 866
	local tiers = {} -- 873
	local dMin = LANE_DEPTH.upper - 12 -- 874
	local dMax = LANE_DEPTH.upper + 12 -- 875
	local i = 0 -- 876
	do -- 876
		i = 0 -- 877
		while i < #p.room.solids do -- 877
			do -- 877
				local s = p.room.solids[i + 1] -- 878
				if s.id ~= "s3_entry_platform" and s.id ~= "s3_dock" then -- 878
					goto __continue113 -- 880
				end -- 880
				if s.depth ~= nil then -- 880
					dMin = s.depth.min -- 883
					dMax = s.depth.max -- 884
				end -- 884
				tiers[#tiers + 1] = {x0 = s.x, x1 = s.x + s.w, level = s.h, timber = s.id == "s3_dock"} -- 886
			end -- 886
			::__continue113:: -- 886
			i = i + 1 -- 877
		end -- 877
	end -- 877
	do -- 877
		i = 0 -- 888
		while i < #p.room.stairs do -- 888
			local st = p.room.stairs[i + 1] -- 889
			local n = math.max(1, st.steps + 1) -- 890
			local stepW = (st.x1 - st.x0) / n -- 891
			local k = 0 -- 892
			do -- 892
				k = 0 -- 893
				while k < n do -- 893
					local level = n <= 1 and st.y1 or st.y0 + (st.y1 - st.y0) * k / (n - 1) -- 894
					tiers[#tiers + 1] = {x0 = st.x0 + stepW * k, x1 = st.x0 + stepW * (k + 1), level = level, timber = false} -- 895
					k = k + 1 -- 893
				end -- 893
			end -- 893
			i = i + 1 -- 888
		end -- 888
	end -- 888
	if #tiers == 0 then -- 888
		return -- 899
	end -- 899
	__TS__ArraySort( -- 901
		tiers, -- 901
		function(____, a, b) return a.x0 - b.x0 end -- 901
	) -- 901
	self:drawAlleyWharf( -- 902
		draw, -- 902
		cam, -- 902
		tiers, -- 902
		dMin, -- 902
		dMax -- 902
	) -- 902
	self:drawAlleyCanopy( -- 903
		draw, -- 903
		cam, -- 903
		tiers, -- 903
		dMin, -- 903
		dMax -- 903
	) -- 903
	self:drawAlleyYardWall( -- 904
		draw, -- 904
		glow, -- 904
		cam, -- 904
		p, -- 904
		time -- 904
	) -- 904
	self:drawAlleyGate( -- 905
		draw, -- 905
		glow, -- 905
		p, -- 905
		cam, -- 905
		time -- 905
	) -- 905
	self:drawAlleyDressing(draw, glow, cam, p) -- 906
end -- 866
function StageRenderer.prototype.drawAlleyWharf(self, draw, cam, tiers, dMin, dMax) -- 910
	local footY = cam:sy(0, dMin) -- 917
	local leftPx = cam:sx(tiers[1].x0) -- 918
	local rightPx = cam:sx(tiers[#tiers].x1) -- 919
	local shoeY = cam:sy(0, dMin - 18) -- 920
	if footY - shoeY > 1 then -- 920
		fillVGradRect( -- 922
			draw, -- 922
			leftPx, -- 922
			shoeY, -- 922
			rightPx - leftPx, -- 922
			footY - shoeY, -- 922
			Color(6, 8, 13, 0), -- 923
			Color(6, 8, 13, 168) -- 923
		) -- 923
	end -- 923
	local topLevel = 0 -- 926
	local i = 0 -- 927
	do -- 927
		i = 0 -- 928
		while i < #tiers do -- 928
			topLevel = math.max(topLevel, tiers[i + 1].level) -- 929
			i = i + 1 -- 928
		end -- 928
	end -- 928
	local faceTop = cam:sy(topLevel, dMin) -- 931
	local courseH = math.max( -- 932
		6, -- 932
		cam:len(8.5) -- 932
	) -- 932
	local rows = math.max( -- 933
		1, -- 933
		math.ceil((faceTop - footY) / courseH) + 1 -- 933
	) -- 933
	local endX = tiers[#tiers].x1 -- 934
	local tones = { -- 935
		0.74, -- 935
		0.82, -- 935
		0.89, -- 935
		0.96, -- 935
		1.03, -- 935
		1.1 -- 935
	} -- 935
	local row = 0 -- 936
	do -- 936
		row = 0 -- 937
		while row < rows do -- 937
			local yb = footY + row * courseH -- 938
			local yt = yb + courseH -- 939
			if yb > faceTop + 1 then -- 939
				break -- 941
			end -- 941
			local rowShade = 0.94 + hash01(row * 12.3) * 0.12 -- 944
			local bx = tiers[1].x0 - 12 - row % 2 * 15 -- 945
			local guard = 0 -- 946
			while bx < endX and guard < 110 do -- 946
				guard = guard + 1 -- 948
				local bw = 18 + hash01(row * 31.7 + bx * 0.21) * 22 -- 949
				local bLeft = bx -- 950
				bx = bLeft + bw -- 951
				local tone = tones[math.floor(hash01(row * 5.9 + bLeft * 0.13) * #tones) % #tones + 1] * rowShade -- 952
				local warm = hash01(row * 2.1 + bLeft * 0.37) > 0.8 and 9 or 0 -- 953
				local base = ALLEY_STONE.block -- 954
				local cr = math.min( -- 955
					255, -- 955
					math.floor(base.r * tone + 0.5) + warm -- 955
				) -- 955
				local cg = math.min( -- 956
					255, -- 956
					math.floor(base.g * tone + 0.5) + warm -- 956
				) -- 956
				local cb = math.min( -- 957
					255, -- 957
					math.floor(base.b * tone + 0.5) + math.floor(warm * 0.6 + 0.5) -- 957
				) -- 957
				local t = 0 -- 958
				do -- 958
					t = 0 -- 959
					while t < #tiers do -- 959
						do -- 959
							local tier = tiers[t + 1] -- 960
							local cx0 = math.max(bLeft, tier.x0) -- 961
							local cx1 = math.min(bx, tier.x1) -- 962
							if cx1 - cx0 < 0.8 then -- 962
								goto __continue131 -- 964
							end -- 964
							local tierTop = cam:sy(tier.level, dMin) -- 966
							if tierTop <= yb + 0.6 then -- 966
								goto __continue131 -- 968
							end -- 968
							local px0 = cam:sx(cx0) -- 970
							local px1 = cam:sx(cx1) -- 971
							if px1 < -4 or px0 > cam.viewW + 4 then -- 971
								goto __continue131 -- 973
							end -- 973
							local top = math.min(yt, tierTop) -- 975
							draw:drawRect( -- 976
								Rect(px0, yb, px1 - px0, top - yb), -- 976
								Color(cr, cg, cb, 255) -- 976
							) -- 976
							if hash01(row * 7.3 + bLeft * 0.61) > 0.16 then -- 976
								draw:drawSegment( -- 979
									Vec2(px0, yb + 0.5), -- 979
									Vec2(px1, yb + 0.5), -- 979
									0.6, -- 979
									Color(50, 55, 64, 110) -- 979
								) -- 979
							end -- 979
							if hash01(row * 9.1 + bLeft * 0.5) > 0.3 then -- 979
								draw:drawSegment( -- 982
									Vec2(px0 + 0.5, yb + 1.5), -- 982
									Vec2(px0 + 0.5, top - 1.5), -- 982
									0.6, -- 982
									Color(50, 55, 64, 100) -- 983
								) -- 983
							end -- 983
							if top - yb > 4 then -- 983
								draw:drawSegment( -- 986
									Vec2(px0 + 0.8, top - 1), -- 986
									Vec2(px1 - 0.8, top - 1), -- 986
									0.6, -- 986
									Color(122, 128, 136, 85) -- 987
								) -- 987
							end -- 987
							if top - yb > 7 and hash01(row * 3.3 + bLeft * 1.9) > 0.45 then -- 987
								local gy = yb + (top - yb) * (0.34 + hash01(bLeft * 2.2) * 0.42) -- 990
								draw:drawSegment( -- 991
									Vec2(px0 + 1.6, gy), -- 991
									Vec2(px1 - 2, gy), -- 991
									0.5, -- 991
									Color(40, 45, 54, 80) -- 991
								) -- 991
							end -- 991
						end -- 991
						::__continue131:: -- 991
						t = t + 1 -- 959
					end -- 959
				end -- 959
			end -- 959
			row = row + 1 -- 937
		end -- 937
	end -- 937
	do -- 937
		i = 0 -- 998
		while i < #tiers do -- 998
			do -- 998
				local tier = tiers[i + 1] -- 999
				if tier.level <= 0.5 then -- 999
					goto __continue140 -- 1001
				end -- 1001
				local px0 = cam:sx(tier.x0) -- 1003
				local px1 = cam:sx(tier.x1) -- 1004
				local tierTop = cam:sy(tier.level, dMin) -- 1005
				local spanH = tierTop - footY -- 1006
				if spanH < 10 or px1 - px0 < 14 then -- 1006
					goto __continue140 -- 1008
				end -- 1008
				local count = math.max( -- 1010
					1, -- 1010
					math.min( -- 1010
						4, -- 1010
						math.floor((px1 - px0) / math.max( -- 1010
							8, -- 1010
							cam:len(64) -- 1010
						) + 0.5) -- 1010
					) -- 1010
				) -- 1010
				local q = 0 -- 1011
				do -- 1011
					q = 0 -- 1012
					while q < count do -- 1012
						local pw = math.min( -- 1013
							px1 - px0, -- 1013
							cam:len(14 + hash01(i * 3.1 + q * 5.7) * 28) -- 1013
						) -- 1013
						local ph = math.min( -- 1014
							spanH, -- 1014
							cam:len(9 + hash01(i * 7.3 + q * 2.1) * 26) -- 1014
						) -- 1014
						local patchX = px0 + (px1 - px0 - pw) * hash01(i * 1.7 + q * 9.1) -- 1015
						local patchY = footY + (spanH - ph) * hash01(i * 4.9 + q * 3.3) -- 1016
						if hash01(i * 8.1 + q * 6.5) > 0.45 then -- 1016
							draw:drawRect( -- 1018
								Rect(patchX, patchY, pw, ph), -- 1018
								Color(30, 34, 42, 26) -- 1018
							) -- 1018
						else -- 1018
							draw:drawRect( -- 1020
								Rect(patchX, patchY, pw, ph), -- 1020
								Color(132, 136, 140, 20) -- 1020
							) -- 1020
						end -- 1020
						q = q + 1 -- 1012
					end -- 1012
				end -- 1012
			end -- 1012
			::__continue140:: -- 1012
			i = i + 1 -- 998
		end -- 998
	end -- 998
	fillVGradRect( -- 1026
		draw, -- 1026
		leftPx, -- 1026
		footY, -- 1026
		rightPx - leftPx, -- 1026
		math.max( -- 1026
			2, -- 1026
			cam:len(15) -- 1026
		), -- 1026
		Color(12, 16, 20, 92), -- 1027
		Color(12, 16, 20, 0) -- 1027
	) -- 1027
	do -- 1027
		i = 0 -- 1028
		while i < #tiers do -- 1028
			do -- 1028
				local tier = tiers[i + 1] -- 1029
				if tier.level <= 0.5 then -- 1029
					goto __continue148 -- 1031
				end -- 1031
				local px0 = cam:sx(tier.x0) -- 1033
				local px1 = cam:sx(tier.x1) -- 1034
				draw:drawSegment( -- 1035
					Vec2(px0, footY + 1), -- 1035
					Vec2(px1, footY + 1), -- 1035
					1.2, -- 1035
					Color(18, 22, 22, 170) -- 1035
				) -- 1035
				local patches = math.max( -- 1036
					1, -- 1036
					math.floor((px1 - px0) / math.max( -- 1036
						8, -- 1036
						cam:len(28) -- 1036
					) + 0.5) -- 1036
				) -- 1036
				local m = 0 -- 1037
				do -- 1037
					m = 0 -- 1038
					while m < patches do -- 1038
						do -- 1038
							if hash01(tier.x0 * 0.9 + m * 3.7) < 0.34 then -- 1038
								goto __continue151 -- 1040
							end -- 1040
							local mx = px0 + (px1 - px0) * hash01(tier.x0 * 0.3 + m * 5.3) -- 1042
							local mw = cam:len(4 + hash01(m * 2.3) * 9) -- 1043
							local mh = cam:len(1.6 + hash01(m * 5.1) * 3.2) -- 1044
							draw:drawEllipse( -- 1045
								Vec2(mx, footY + 2 + mh * 0.5), -- 1045
								mw, -- 1045
								mh, -- 1045
								Color(58, 72, 56, 120) -- 1045
							) -- 1045
						end -- 1045
						::__continue151:: -- 1045
						m = m + 1 -- 1038
					end -- 1038
				end -- 1038
			end -- 1038
			::__continue148:: -- 1038
			i = i + 1 -- 1028
		end -- 1028
	end -- 1028
	do -- 1028
		i = 0 -- 1050
		while i < #tiers do -- 1050
			do -- 1050
				local tier = tiers[i + 1] -- 1051
				if tier.level <= 0.5 then -- 1051
					goto __continue154 -- 1053
				end -- 1053
				local yF = cam:sy(tier.level, dMin) -- 1055
				local yB = cam:sy(tier.level, dMax) -- 1056
				local capH = yB - yF -- 1057
				if capH <= 1 then -- 1057
					goto __continue154 -- 1059
				end -- 1059
				local px0 = cam:sx(tier.x0) -- 1061
				local px1 = cam:sx(tier.x1) -- 1062
				if px1 < -4 or px0 > cam.viewW + 4 then -- 1062
					goto __continue154 -- 1064
				end -- 1064
				if tier.timber then -- 1064
					fillVGradRect( -- 1067
						draw, -- 1067
						px0, -- 1067
						yF, -- 1067
						px1 - px0, -- 1067
						capH, -- 1067
						Color(64, 48, 36, 255), -- 1068
						Color(44, 33, 25, 255) -- 1068
					) -- 1068
					local k = 1 -- 1069
					do -- 1069
						k = 1 -- 1070
						while k < 3 do -- 1070
							local y = yF + capH * k / 3 -- 1071
							draw:drawSegment( -- 1072
								Vec2(px0, y), -- 1072
								Vec2(px1, y), -- 1072
								1, -- 1072
								Color(28, 21, 16, 190) -- 1072
							) -- 1072
							k = k + 1 -- 1070
						end -- 1070
					end -- 1070
					local px = px0 + cam:len(9) -- 1074
					while px < px1 - 2 do -- 1074
						draw:drawSegment( -- 1076
							Vec2(px, yF + 1), -- 1076
							Vec2(px, yB - 1), -- 1076
							0.7, -- 1076
							Color(30, 22, 16, 160) -- 1076
						) -- 1076
						px = px + cam:len(13 + hash01(px) * 6) -- 1077
					end -- 1077
					draw:drawRect( -- 1080
						Rect( -- 1080
							px0, -- 1080
							yF - cam:len(5), -- 1080
							px1 - px0, -- 1080
							cam:len(5) -- 1080
						), -- 1080
						Color(38, 28, 21, 255) -- 1080
					) -- 1080
					draw:drawSegment( -- 1081
						Vec2( -- 1081
							px0, -- 1081
							yF - cam:len(5) -- 1081
						), -- 1081
						Vec2( -- 1081
							px1, -- 1081
							yF - cam:len(5) -- 1081
						), -- 1081
						1, -- 1081
						Color(96, 76, 54, 225) -- 1081
					) -- 1081
				else -- 1081
					draw:drawRect( -- 1084
						Rect( -- 1084
							px0, -- 1084
							yF - cam:len(3), -- 1084
							px1 - px0, -- 1084
							cam:len(3) -- 1084
						), -- 1084
						Color(18, 22, 28, 95) -- 1084
					) -- 1084
					fillVGradRect( -- 1085
						draw, -- 1085
						px0, -- 1085
						yF, -- 1085
						px1 - px0, -- 1085
						capH, -- 1085
						Color(104, 110, 118, 255), -- 1086
						Color(82, 88, 96, 255) -- 1086
					) -- 1086
					draw:drawSegment( -- 1087
						Vec2(px0, yB + 0.5), -- 1087
						Vec2(px1, yB + 0.5), -- 1087
						1.2, -- 1087
						Color(30, 34, 42, 225) -- 1087
					) -- 1087
					local k = 1 -- 1088
					do -- 1088
						k = 1 -- 1089
						while k <= 2 do -- 1089
							local y = yF + capH * k / 3 -- 1090
							draw:drawSegment( -- 1091
								Vec2(px0, y), -- 1091
								Vec2(px1, y), -- 1091
								0.9, -- 1091
								Color(58, 63, 72, 170) -- 1091
							) -- 1091
							local px = px0 + cam:len(11 + k % 2 * 13) -- 1092
							while px < px1 - 2 do -- 1092
								draw:drawSegment( -- 1094
									Vec2(px, y - (k == 1 and 0 or capH / 3)), -- 1094
									Vec2(px, y), -- 1094
									0.7, -- 1094
									Color(58, 63, 72, 150) -- 1095
								) -- 1095
								px = px + cam:len(20 + hash01(px + k) * 9) -- 1096
							end -- 1096
							k = k + 1 -- 1089
						end -- 1089
					end -- 1089
					draw:drawRect( -- 1100
						Rect( -- 1100
							px0, -- 1100
							yF, -- 1100
							px1 - px0, -- 1100
							math.min( -- 1100
								capH, -- 1100
								cam:len(2) -- 1100
							) -- 1100
						), -- 1100
						Color(120, 127, 135, 255) -- 1100
					) -- 1100
				end -- 1100
				draw:drawSegment( -- 1103
					Vec2(px0, yF - 0.8), -- 1103
					Vec2(px1, yF - 0.8), -- 1103
					1.2, -- 1103
					Color(22, 26, 33, 200) -- 1103
				) -- 1103
				draw:drawSegment( -- 1104
					Vec2(px0, yF + 0.4), -- 1104
					Vec2(px1, yF + 0.4), -- 1104
					1.2, -- 1104
					ALLEY_STONE.lit -- 1104
				) -- 1104
			end -- 1104
			::__continue154:: -- 1104
			i = i + 1 -- 1050
		end -- 1050
	end -- 1050
end -- 910
function StageRenderer.prototype.drawAlleyCanopy(self, draw, cam, tiers, dMin, dMax) -- 1109
	local dock -- 1116
	local i = 0 -- 1117
	do -- 1117
		i = 0 -- 1118
		while i < #tiers do -- 1118
			if tiers[i + 1].timber then -- 1118
				dock = tiers[i + 1] -- 1120
			end -- 1120
			i = i + 1 -- 1118
		end -- 1118
	end -- 1118
	if dock == nil or dock.level <= 1 then -- 1118
		return -- 1124
	end -- 1124
	local baseY = dock.level -- 1126
	local depth = dMax - 4 -- 1127
	local beamY = baseY + 82 -- 1128
	local px0 = cam:sx(dock.x0) -- 1129
	local px1 = cam:sx(dock.x1) -- 1130
	if px1 < -80 or px0 > cam.viewW + 80 then -- 1130
		return -- 1132
	end -- 1132
	local postW = math.max( -- 1135
		4, -- 1135
		cam:len(10) -- 1135
	) -- 1135
	local posts = {dock.x0 + 16, dock.x1 - 16} -- 1136
	local p = 0 -- 1137
	do -- 1137
		p = 0 -- 1138
		while p < #posts do -- 1138
			local cx = cam:sx(posts[p + 1]) -- 1139
			local foot = cam:sy(baseY, depth) -- 1140
			local head = cam:sy(beamY, depth) -- 1141
			draw:drawRect( -- 1142
				Rect( -- 1142
					cx - postW * 0.9, -- 1142
					foot, -- 1142
					postW * 1.8, -- 1142
					cam:len(6) -- 1142
				), -- 1142
				Color(74, 80, 88, 255) -- 1142
			) -- 1142
			draw:drawSegment( -- 1143
				Vec2( -- 1143
					cx - postW * 0.9, -- 1143
					foot + cam:len(6) -- 1143
				), -- 1143
				Vec2( -- 1143
					cx + postW * 0.9, -- 1143
					foot + cam:len(6) -- 1143
				), -- 1143
				1, -- 1143
				Color(32, 36, 43, 210) -- 1144
			) -- 1144
			fillVGradRect( -- 1145
				draw, -- 1145
				cx - postW * 0.5, -- 1145
				foot + cam:len(5), -- 1145
				postW, -- 1145
				head - foot - cam:len(5), -- 1145
				Color(36, 28, 22, 255), -- 1146
				Color(76, 58, 43, 255) -- 1146
			) -- 1146
			draw:drawSegment( -- 1147
				Vec2(cx - postW * 0.5, foot), -- 1147
				Vec2(cx - postW * 0.5, head), -- 1147
				0.9, -- 1147
				Color(22, 17, 13, 215) -- 1147
			) -- 1147
			draw:drawSegment( -- 1148
				Vec2(cx + postW * 0.5, foot), -- 1148
				Vec2(cx + postW * 0.5, head), -- 1148
				0.9, -- 1148
				Color(94, 73, 53, 190) -- 1148
			) -- 1148
			draw:drawSegment( -- 1149
				Vec2( -- 1149
					cx - postW * 0.1, -- 1149
					foot + cam:len(10) -- 1149
				), -- 1149
				Vec2( -- 1149
					cx - postW * 0.1, -- 1149
					head - cam:len(8) -- 1149
				), -- 1149
				0.6, -- 1149
				Color(28, 21, 16, 120) -- 1150
			) -- 1150
			draw:drawRect( -- 1151
				Rect( -- 1151
					cx - postW * 1.3, -- 1151
					head - cam:len(3), -- 1151
					postW * 2.6, -- 1151
					cam:len(3) -- 1151
				), -- 1151
				Color(52, 40, 30, 255) -- 1151
			) -- 1151
			local braceY = cam:sy(baseY + 62, depth) -- 1153
			local side = p == 0 and -1 or 1 -- 1154
			draw:drawSegment( -- 1155
				Vec2(cx, braceY), -- 1155
				Vec2( -- 1155
					cx + side * cam:len(18), -- 1155
					cam:sy(beamY - 3, depth) -- 1155
				), -- 1155
				2.4, -- 1155
				Color(48, 36, 28, 255) -- 1156
			) -- 1156
			p = p + 1 -- 1138
		end -- 1138
	end -- 1138
	local beamBottom = cam:sy(beamY, depth) -- 1159
	local beamTop = cam:sy(beamY + 8, depth) -- 1160
	local beamX0 = px0 + cam:len(2) -- 1161
	local beamX1 = px1 - cam:len(2) -- 1162
	draw:drawRect( -- 1163
		Rect(beamX0, beamBottom, beamX1 - beamX0, beamTop - beamBottom), -- 1163
		Color(44, 34, 26, 255) -- 1163
	) -- 1163
	draw:drawSegment( -- 1164
		Vec2(beamX0, beamTop), -- 1164
		Vec2(beamX1, beamTop), -- 1164
		1.2, -- 1164
		Color(112, 92, 66, 235) -- 1164
	) -- 1164
	draw:drawSegment( -- 1165
		Vec2(beamX0, beamBottom + 0.5), -- 1165
		Vec2(beamX1, beamBottom + 0.5), -- 1165
		1, -- 1165
		Color(20, 15, 12, 200) -- 1165
	) -- 1165
	local pulleyX = cam:sx((dock.x0 + dock.x1) * 0.5) -- 1167
	draw:drawRect( -- 1168
		Rect( -- 1168
			pulleyX - cam:len(5), -- 1168
			beamBottom - cam:len(8), -- 1168
			cam:len(10), -- 1168
			cam:len(7) -- 1168
		), -- 1168
		Color(34, 28, 22, 255) -- 1168
	) -- 1168
	draw:drawEllipse( -- 1169
		Vec2( -- 1169
			pulleyX, -- 1169
			beamBottom - cam:len(4) -- 1169
		), -- 1169
		cam:len(3.4), -- 1169
		cam:len(3.4), -- 1169
		Color(88, 73, 54, 255) -- 1169
	) -- 1169
	local ropeTop = beamBottom - cam:len(6) -- 1170
	local ropeBottom = cam:sy(baseY + 30, depth) -- 1171
	draw:drawSegment( -- 1172
		Vec2(pulleyX, ropeTop), -- 1172
		Vec2(pulleyX, ropeBottom), -- 1172
		1.2, -- 1172
		Color(140, 116, 82, 225) -- 1172
	) -- 1172
	draw:drawEllipse( -- 1173
		Vec2(pulleyX, ropeBottom), -- 1173
		cam:len(3), -- 1173
		cam:len(5), -- 1173
		Color(118, 98, 70, 235) -- 1173
	) -- 1173
	local eaveY = cam:sy(beamY + 9, dMin + 2) -- 1176
	local ridgeY = cam:sy(beamY + 23, dMax + 8) -- 1177
	local over = cam:len(13) -- 1178
	local ex0 = px0 - over -- 1179
	local ex1 = px1 + over -- 1180
	local rx0 = px0 + cam:len(6) -- 1181
	local rx1 = px1 - cam:len(6) -- 1182
	local cols = math.max( -- 1183
		6, -- 1183
		math.min( -- 1183
			46, -- 1183
			math.floor((ex1 - ex0) / math.max( -- 1183
				6, -- 1183
				cam:len(7) -- 1183
			) + 0.5) -- 1183
		) -- 1183
	) -- 1183
	local m = 0 -- 1184
	do -- 1184
		m = 0 -- 1185
		while m < cols do -- 1185
			local f0 = m / cols -- 1186
			local f1 = (m + 1) / cols -- 1187
			local shade = m % 2 == 0 and 1.13 or 0.8 -- 1188
			draw:drawPolygon( -- 1189
				{ -- 1189
					Vec2(ex0 + (ex1 - ex0) * f0, eaveY), -- 1190
					Vec2(ex0 + (ex1 - ex0) * f1, eaveY), -- 1191
					Vec2(rx0 + (rx1 - rx0) * f1, ridgeY), -- 1192
					Vec2(rx0 + (rx1 - rx0) * f0, ridgeY) -- 1193
				}, -- 1193
				Color( -- 1194
					math.floor(46 * shade + 0.5), -- 1194
					math.floor(52 * shade + 0.5), -- 1194
					math.floor(63 * shade + 0.5), -- 1194
					255 -- 1194
				) -- 1194
			) -- 1194
			m = m + 1 -- 1185
		end -- 1185
	end -- 1185
	do -- 1185
		m = 1 -- 1196
		while m < 4 do -- 1196
			local f = m / 4 -- 1197
			draw:drawSegment( -- 1198
				Vec2(ex0 + (rx0 - ex0) * f, eaveY + (ridgeY - eaveY) * f), -- 1199
				Vec2(ex1 + (rx1 - ex1) * f, eaveY + (ridgeY - eaveY) * f), -- 1200
				0.7, -- 1201
				Color(26, 31, 39, 185) -- 1201
			) -- 1201
			m = m + 1 -- 1196
		end -- 1196
	end -- 1196
	draw:drawRect( -- 1204
		Rect( -- 1204
			ex0, -- 1204
			eaveY - cam:len(4), -- 1204
			ex1 - ex0, -- 1204
			cam:len(4) -- 1204
		), -- 1204
		Color(48, 36, 27, 255) -- 1204
	) -- 1204
	draw:drawSegment( -- 1205
		Vec2( -- 1205
			ex0, -- 1205
			eaveY - cam:len(4) -- 1205
		), -- 1205
		Vec2( -- 1205
			ex1, -- 1205
			eaveY - cam:len(4) -- 1205
		), -- 1205
		1, -- 1205
		Color(104, 84, 60, 210) -- 1205
	) -- 1205
	draw:drawSegment( -- 1206
		Vec2(ex0, eaveY), -- 1206
		Vec2(ex1, eaveY), -- 1206
		1.2, -- 1206
		Color(96, 104, 116, 210) -- 1206
	) -- 1206
	do -- 1206
		m = 0 -- 1208
		while m <= cols do -- 1208
			local f = m / cols -- 1209
			local wx = ex0 + (ex1 - ex0) * f -- 1210
			draw:drawEllipse( -- 1211
				Vec2( -- 1211
					wx, -- 1211
					eaveY - cam:len(1.1) -- 1211
				), -- 1211
				cam:len(2.1), -- 1211
				cam:len(1.9), -- 1211
				Color(72, 80, 91, 255) -- 1211
			) -- 1211
			draw:drawEllipse( -- 1212
				Vec2( -- 1212
					wx, -- 1212
					eaveY - cam:len(1.4) -- 1212
				), -- 1212
				cam:len(1), -- 1212
				cam:len(0.9), -- 1212
				Color(36, 42, 52, 255) -- 1212
			) -- 1212
			m = m + 2 -- 1208
		end -- 1208
	end -- 1208
	draw:drawRect( -- 1215
		Rect( -- 1215
			rx0 - cam:len(2), -- 1215
			ridgeY - cam:len(1), -- 1215
			rx1 - rx0 + cam:len(4), -- 1215
			cam:len(5) -- 1215
		), -- 1215
		Color(34, 39, 48, 255) -- 1216
	) -- 1216
	draw:drawSegment( -- 1217
		Vec2( -- 1217
			rx0 - cam:len(2), -- 1217
			ridgeY + cam:len(4) -- 1217
		), -- 1217
		Vec2( -- 1217
			rx1 + cam:len(2), -- 1217
			ridgeY + cam:len(4) -- 1217
		), -- 1217
		1.4, -- 1217
		Color(102, 110, 122, 225) -- 1218
	) -- 1218
end -- 1109
function StageRenderer.prototype.drawAlleyYardWall(self, draw, glow, cam, p, time) -- 1222
	local gateLeft -- 1229
	local dock -- 1230
	local i = 0 -- 1231
	do -- 1231
		i = 0 -- 1232
		while i < #p.room.solids do -- 1232
			local s = p.room.solids[i + 1] -- 1233
			if s.id == "s3_gate_left" then -- 1233
				gateLeft = s -- 1235
			elseif s.id == "s3_dock" then -- 1235
				dock = s -- 1237
			end -- 1237
			i = i + 1 -- 1232
		end -- 1232
	end -- 1232
	if gateLeft == nil then -- 1232
		return -- 1241
	end -- 1241
	local depth = LANE_DEPTH.upper + 10 -- 1243
	local x1 = gateLeft.x - 6 -- 1244
	local x0 = (dock ~= nil and dock.x + dock.w or gateLeft.x - 520) + 48 -- 1245
	if x1 - x0 < 140 then -- 1245
		return -- 1247
	end -- 1247
	local base = cam:sy(0, depth) -- 1249
	local wallH = 86 -- 1250
	local top = cam:sy(wallH, depth) -- 1251
	local px0 = cam:sx(x0) -- 1252
	local px1 = cam:sx(x1) -- 1253
	if px1 < -40 or px0 > cam.viewW + 40 then -- 1253
		return -- 1255
	end -- 1255
	fillVGradRect( -- 1258
		draw, -- 1258
		px0, -- 1258
		base, -- 1258
		px1 - px0, -- 1258
		top - base, -- 1258
		Color(58, 54, 47, 255), -- 1259
		Color(92, 86, 74, 255) -- 1259
	) -- 1259
	local bandH = math.max( -- 1260
		3, -- 1260
		cam:len(7) -- 1260
	) -- 1260
	local band = 0 -- 1261
	while base + bandH * band < top do -- 1261
		local y = base + bandH * band -- 1263
		draw:drawSegment( -- 1264
			Vec2(px0, y), -- 1264
			Vec2(px1, y), -- 1264
			0.8, -- 1264
			Color(42, 38, 33, 70) -- 1264
		) -- 1264
		if band % 2 == 0 then -- 1264
			draw:drawSegment( -- 1266
				Vec2(px0, y + 1), -- 1266
				Vec2(px1, y + 1), -- 1266
				0.7, -- 1266
				Color(106, 99, 86, 42) -- 1266
			) -- 1266
		end -- 1266
		band = band + 1 -- 1268
	end -- 1268
	local plinthH = cam:len(18) -- 1271
	draw:drawRect( -- 1272
		Rect(px0, base, px1 - px0, plinthH), -- 1272
		Color(66, 70, 76, 255) -- 1272
	) -- 1272
	local x = px0 + cam:len(7) -- 1273
	while x < px1 - 3 do -- 1273
		draw:drawSegment( -- 1275
			Vec2(x, base), -- 1275
			Vec2(x, base + plinthH), -- 1275
			0.6, -- 1275
			Color(38, 42, 49, 160) -- 1275
		) -- 1275
		x = x + cam:len(14 + hash01(x) * 9) -- 1276
	end -- 1276
	draw:drawSegment( -- 1278
		Vec2(px0, base + plinthH), -- 1278
		Vec2(px1, base + plinthH), -- 1278
		1, -- 1278
		Color(96, 100, 106, 150) -- 1278
	) -- 1278
	local s = 0 -- 1280
	do -- 1280
		s = 0 -- 1281
		while s < 11 do -- 1281
			local wx = px0 + (px1 - px0) * hash01(s * 7.7 + 3) -- 1282
			local hh = cam:len(16 + hash01(s * 3.1) * 32) -- 1283
			draw:drawSegment( -- 1284
				Vec2(wx, top - 3), -- 1284
				Vec2( -- 1284
					wx + cam:len(1.6), -- 1284
					top - 3 - hh -- 1284
				), -- 1284
				1.4, -- 1284
				Color(38, 33, 27, 60) -- 1284
			) -- 1284
			if s % 3 == 0 then -- 1284
				draw:drawRect( -- 1286
					Rect( -- 1286
						wx - cam:len(3), -- 1286
						top - hh - cam:len(6), -- 1286
						cam:len(7), -- 1286
						cam:len(5) -- 1286
					), -- 1286
					Color(98, 90, 76, 90) -- 1287
				) -- 1287
			end -- 1287
			s = s + 1 -- 1281
		end -- 1281
	end -- 1281
	local wallHpx = top - base -- 1291
	local patch = 0 -- 1292
	local patchCount = math.max( -- 1293
		4, -- 1293
		math.floor((px1 - px0) / math.max( -- 1293
			10, -- 1293
			cam:len(90) -- 1293
		) + 0.5) -- 1293
	) -- 1293
	do -- 1293
		patch = 0 -- 1294
		while patch < patchCount do -- 1294
			local cx = px0 + (px1 - px0) * hash01(patch * 5.3 + 1.7) -- 1295
			local pw = cam:len(20 + hash01(patch * 2.9) * 46) -- 1296
			local ph = cam:len(12 + hash01(patch * 7.1) * 26) -- 1297
			local cy = base - wallHpx * (0.16 + hash01(patch * 3.7) * 0.62) -- 1298
			local jitter = cam:len(3) -- 1299
			local light = hash01(patch * 6.1) > 0.45 -- 1300
			draw:drawPolygon( -- 1301
				{ -- 1301
					Vec2( -- 1302
						cx - pw * 0.5 + jitter * hash01(patch + 1), -- 1302
						cy - ph * 0.5 -- 1302
					), -- 1302
					Vec2( -- 1303
						cx + pw * 0.5, -- 1303
						cy - ph * 0.5 + jitter * hash01(patch + 2) -- 1303
					), -- 1303
					Vec2( -- 1304
						cx + pw * 0.5 - jitter * hash01(patch + 3), -- 1304
						cy + ph * 0.5 -- 1304
					), -- 1304
					Vec2( -- 1305
						cx - pw * 0.5, -- 1305
						cy + ph * 0.5 - jitter * hash01(patch + 4) -- 1305
					) -- 1305
				}, -- 1305
				light and Color(116, 108, 94, 96) or Color(50, 45, 37, 92) -- 1306
			) -- 1306
			patch = patch + 1 -- 1294
		end -- 1294
	end -- 1294
	local pilaster = x0 + 110 -- 1309
	while pilaster < x1 - 100 do -- 1309
		local px = cam:sx(pilaster) -- 1311
		draw:drawRect( -- 1312
			Rect( -- 1312
				px - cam:len(7), -- 1312
				base, -- 1312
				cam:len(14), -- 1312
				top - base -- 1312
			), -- 1312
			Color(52, 48, 42, 255) -- 1312
		) -- 1312
		draw:drawSegment( -- 1313
			Vec2( -- 1313
				px - cam:len(7), -- 1313
				base -- 1313
			), -- 1313
			Vec2( -- 1313
				px - cam:len(7), -- 1313
				top -- 1313
			), -- 1313
			1, -- 1313
			Color(34, 31, 27, 190) -- 1313
		) -- 1313
		draw:drawSegment( -- 1314
			Vec2( -- 1314
				px + cam:len(7), -- 1314
				base -- 1314
			), -- 1314
			Vec2( -- 1314
				px + cam:len(7), -- 1314
				top -- 1314
			), -- 1314
			1, -- 1314
			Color(104, 97, 84, 120) -- 1314
		) -- 1314
		draw:drawRect( -- 1315
			Rect( -- 1315
				px - cam:len(9), -- 1315
				top - cam:len(3), -- 1315
				cam:len(18), -- 1315
				cam:len(4) -- 1315
			), -- 1315
			Color(48, 44, 39, 255) -- 1315
		) -- 1315
		pilaster = pilaster + 176 -- 1316
	end -- 1316
	local mossX2 = px0 + cam:len(6) -- 1319
	while mossX2 < px1 - cam:len(4) do -- 1319
		if hash01(mossX2 * 0.7) > 0.42 then -- 1319
			draw:drawEllipse( -- 1322
				Vec2( -- 1322
					mossX2, -- 1322
					base + cam:len(1.2) -- 1322
				), -- 1322
				cam:len(6 + hash01(mossX2) * 8), -- 1322
				cam:len(2.2), -- 1322
				Color(56, 66, 54, 118) -- 1323
			) -- 1323
		end -- 1323
		mossX2 = mossX2 + cam:len(13 + hash01(mossX2 * 1.9) * 14) -- 1325
	end -- 1325
	local capX0 = px0 - cam:len(9) -- 1328
	local capX1 = px1 + cam:len(9) -- 1329
	local capH = cam:len(9) -- 1330
	draw:drawRect( -- 1331
		Rect(capX0, top, capX1 - capX0, capH), -- 1331
		Color(38, 44, 54, 255) -- 1331
	) -- 1331
	local t = capX0 + cam:len(3) -- 1332
	while t < capX1 do -- 1332
		draw:drawSegment( -- 1334
			Vec2(t, top), -- 1334
			Vec2(t, top + capH), -- 1334
			0.6, -- 1334
			Color(22, 26, 33, 165) -- 1334
		) -- 1334
		if hash01(t * 0.37) > 0.3 then -- 1334
			draw:drawSegment( -- 1336
				Vec2( -- 1336
					t + cam:len(1.4), -- 1336
					top + cam:len(1) -- 1336
				), -- 1336
				Vec2( -- 1336
					t + cam:len(1.4), -- 1336
					top + capH - cam:len(1) -- 1336
				), -- 1336
				0.7, -- 1337
				Color(74, 84, 96, 105) -- 1337
			) -- 1337
		end -- 1337
		t = t + cam:len(6.5) -- 1339
	end -- 1339
	t = capX0 + cam:len(2) -- 1342
	while t < capX1 do -- 1342
		draw:drawEllipse( -- 1344
			Vec2(t, top + capH * 0.62), -- 1344
			cam:len(2.1), -- 1344
			cam:len(1.9), -- 1344
			Color(74, 82, 94, 255) -- 1344
		) -- 1344
		draw:drawEllipse( -- 1345
			Vec2(t, top + capH * 0.62), -- 1345
			cam:len(1), -- 1345
			cam:len(0.9), -- 1345
			Color(32, 38, 47, 255) -- 1345
		) -- 1345
		t = t + cam:len(8) -- 1346
	end -- 1346
	draw:drawSegment( -- 1348
		Vec2(capX0, top + capH), -- 1348
		Vec2(capX1, top + capH), -- 1348
		1.4, -- 1348
		Color(110, 118, 130, 225) -- 1348
	) -- 1348
	draw:drawSegment( -- 1349
		Vec2(capX0, top - 0.4), -- 1349
		Vec2(capX1, top - 0.4), -- 1349
		1.2, -- 1349
		Color(16, 19, 24, 210) -- 1349
	) -- 1349
	fillVGradRect( -- 1350
		draw, -- 1350
		capX0, -- 1350
		top + capH, -- 1350
		capX1 - capX0, -- 1350
		cam:len(9), -- 1350
		Color(10, 12, 16, 88), -- 1351
		Color(10, 12, 16, 0) -- 1351
	) -- 1351
	draw:drawRect( -- 1353
		Rect( -- 1353
			px0 - cam:len(13), -- 1353
			base, -- 1353
			cam:len(14), -- 1353
			top - base + cam:len(6) -- 1353
		), -- 1353
		Color(62, 56, 47, 255) -- 1354
	) -- 1354
	draw:drawSegment( -- 1355
		Vec2( -- 1355
			px0 - cam:len(13), -- 1355
			base -- 1355
		), -- 1355
		Vec2( -- 1355
			px0 - cam:len(13), -- 1355
			top + cam:len(6) -- 1355
		), -- 1355
		1.1, -- 1355
		Color(36, 32, 26, 190) -- 1356
	) -- 1356
	draw:drawSegment( -- 1357
		Vec2(px0, base), -- 1357
		Vec2( -- 1357
			px0, -- 1357
			top + cam:len(6) -- 1357
		), -- 1357
		1, -- 1357
		Color(94, 86, 72, 120) -- 1357
	) -- 1357
	draw:drawRect( -- 1358
		Rect( -- 1358
			px0 - cam:len(17), -- 1358
			top + cam:len(5), -- 1358
			cam:len(20), -- 1358
			cam:len(6) -- 1358
		), -- 1358
		Color(36, 42, 51, 255) -- 1359
	) -- 1359
	draw:drawSegment( -- 1360
		Vec2( -- 1360
			px0 - cam:len(17), -- 1360
			top + cam:len(11) -- 1360
		), -- 1360
		Vec2( -- 1360
			px0 + cam:len(3), -- 1360
			top + cam:len(11) -- 1360
		), -- 1360
		1.3, -- 1360
		Color(106, 114, 126, 215) -- 1361
	) -- 1361
	draw:drawSegment( -- 1362
		Vec2( -- 1362
			px0 - cam:len(17), -- 1362
			top + cam:len(5) -- 1362
		), -- 1362
		Vec2( -- 1362
			px0 - cam:len(17), -- 1362
			top + cam:len(11) -- 1362
		), -- 1362
		1, -- 1362
		Color(26, 30, 37, 200) -- 1363
	) -- 1363
	draw:drawRect( -- 1364
		Rect( -- 1364
			px1 - cam:len(2), -- 1364
			base, -- 1364
			cam:len(12), -- 1364
			top - base + cam:len(6) -- 1364
		), -- 1364
		Color(66, 60, 50, 255) -- 1365
	) -- 1365
	draw:drawSegment( -- 1366
		Vec2( -- 1366
			px1 - cam:len(2), -- 1366
			base -- 1366
		), -- 1366
		Vec2( -- 1366
			px1 - cam:len(2), -- 1366
			top + cam:len(6) -- 1366
		), -- 1366
		1, -- 1366
		Color(38, 34, 28, 170) -- 1367
	) -- 1367
	draw:drawRect( -- 1368
		Rect( -- 1368
			px1 + cam:len(6), -- 1368
			base, -- 1368
			cam:len(4), -- 1368
			top - base + cam:len(6) -- 1368
		), -- 1368
		Color(46, 41, 34, 255) -- 1369
	) -- 1369
	draw:drawRect( -- 1370
		Rect( -- 1370
			px1 - cam:len(6), -- 1370
			top + cam:len(5), -- 1370
			cam:len(20), -- 1370
			cam:len(6) -- 1370
		), -- 1370
		Color(36, 42, 51, 255) -- 1371
	) -- 1371
	draw:drawSegment( -- 1372
		Vec2( -- 1372
			px1 - cam:len(6), -- 1372
			top + cam:len(11) -- 1372
		), -- 1372
		Vec2( -- 1372
			px1 + cam:len(14), -- 1372
			top + cam:len(11) -- 1372
		), -- 1372
		1.3, -- 1372
		Color(106, 114, 126, 215) -- 1373
	) -- 1373
	draw:drawSegment( -- 1374
		Vec2( -- 1374
			px1 + cam:len(14), -- 1374
			top + cam:len(11) -- 1374
		), -- 1374
		Vec2( -- 1374
			px1 + cam:len(14), -- 1374
			top + cam:len(5) -- 1374
		), -- 1374
		1, -- 1374
		Color(26, 30, 37, 200) -- 1375
	) -- 1375
	local doorL = cam:sx(x0 + 158) -- 1377
	local doorR = cam:sx(x0 + 222) -- 1378
	local sill = base -- 1379
	local head = cam:sy(58, depth) -- 1380
	draw:drawRect( -- 1381
		Rect( -- 1381
			doorL - cam:len(5), -- 1381
			sill - cam:len(1), -- 1381
			doorR - doorL + cam:len(10), -- 1381
			head - sill + cam:len(12) -- 1381
		), -- 1381
		Color(30, 25, 21, 255) -- 1382
	) -- 1382
	fillVGradRect( -- 1383
		draw, -- 1383
		doorL, -- 1383
		sill, -- 1383
		doorR - doorL, -- 1383
		head - sill, -- 1383
		Color(42, 32, 24, 255), -- 1384
		Color(58, 45, 33, 255) -- 1384
	) -- 1384
	local dl = 1 -- 1385
	do -- 1385
		dl = 1 -- 1386
		while dl < 4 do -- 1386
			local dx = doorL + (doorR - doorL) * dl / 4 -- 1387
			draw:drawSegment( -- 1388
				Vec2(dx, sill + 1), -- 1388
				Vec2(dx, head - 1), -- 1388
				0.8, -- 1388
				Color(30, 23, 18, 150) -- 1388
			) -- 1388
			dl = dl + 1 -- 1386
		end -- 1386
	end -- 1386
	draw:drawSegment( -- 1390
		Vec2((doorL + doorR) * 0.5, sill), -- 1390
		Vec2((doorL + doorR) * 0.5, head), -- 1390
		1.4, -- 1390
		Color(22, 17, 14, 210) -- 1391
	) -- 1391
	draw:drawRect( -- 1392
		Rect( -- 1392
			(doorL + doorR) * 0.5 - cam:len(14), -- 1392
			head - cam:len(3), -- 1392
			cam:len(28), -- 1392
			cam:len(3) -- 1392
		), -- 1392
		Color(62, 48, 35, 255) -- 1393
	) -- 1393
	draw:drawEllipse( -- 1394
		Vec2(doorL + (doorR - doorL) * 0.28, sill + (head - sill) * 0.48), -- 1394
		cam:len(1.6), -- 1394
		cam:len(1.6), -- 1394
		Color(146, 118, 78, 235) -- 1395
	) -- 1395
	draw:drawEllipse( -- 1396
		Vec2(doorL + (doorR - doorL) * 0.72, sill + (head - sill) * 0.48), -- 1396
		cam:len(1.6), -- 1396
		cam:len(1.6), -- 1396
		Color(146, 118, 78, 235) -- 1397
	) -- 1397
	draw:drawRect( -- 1398
		Rect( -- 1398
			doorL - cam:len(3), -- 1398
			sill - cam:len(3), -- 1398
			doorR - doorL + cam:len(6), -- 1398
			cam:len(3) -- 1398
		), -- 1398
		Color(84, 88, 94, 255) -- 1399
	) -- 1399
	local eaveX0 = doorL - cam:len(9) -- 1401
	local eaveX1 = doorR + cam:len(9) -- 1402
	local eaveY = head + cam:len(8) -- 1403
	draw:drawRect( -- 1404
		Rect( -- 1404
			eaveX0, -- 1404
			eaveY, -- 1404
			eaveX1 - eaveX0, -- 1404
			cam:len(4) -- 1404
		), -- 1404
		Color(38, 44, 53, 255) -- 1404
	) -- 1404
	local r = eaveX0 + cam:len(3) -- 1405
	while r < eaveX1 do -- 1405
		draw:drawSegment( -- 1407
			Vec2(r, eaveY), -- 1407
			Vec2( -- 1407
				r, -- 1407
				eaveY + cam:len(4) -- 1407
			), -- 1407
			0.6, -- 1407
			Color(22, 26, 33, 150) -- 1407
		) -- 1407
		r = r + cam:len(7) -- 1408
	end -- 1408
	draw:drawSegment( -- 1410
		Vec2( -- 1410
			eaveX0, -- 1410
			eaveY + cam:len(4) -- 1410
		), -- 1410
		Vec2( -- 1410
			eaveX1, -- 1410
			eaveY + cam:len(4) -- 1410
		), -- 1410
		1.2, -- 1410
		Color(104, 112, 124, 210) -- 1411
	) -- 1411
	draw:drawRect( -- 1412
		Rect( -- 1412
			eaveX0 + cam:len(2), -- 1412
			eaveY - cam:len(3), -- 1412
			eaveX1 - eaveX0 - cam:len(4), -- 1412
			cam:len(3) -- 1412
		), -- 1412
		Color(50, 39, 29, 255) -- 1413
	) -- 1413
	local broomX = cam:sx(x0 + 146) -- 1415
	draw:drawSegment( -- 1416
		Vec2(broomX, base), -- 1416
		Vec2( -- 1416
			broomX + cam:len(4), -- 1416
			base + cam:len(30) -- 1416
		), -- 1416
		1.3, -- 1416
		Color(96, 74, 48, 240) -- 1417
	) -- 1417
	draw:drawSegment( -- 1418
		Vec2( -- 1418
			broomX + cam:len(1), -- 1418
			base + cam:len(6) -- 1418
		), -- 1418
		Vec2( -- 1418
			broomX + cam:len(9), -- 1418
			base + cam:len(2) -- 1418
		), -- 1418
		1.1, -- 1418
		Color(116, 92, 58, 220) -- 1419
	) -- 1419
	local jarX = cam:sx(x0 + 238) -- 1421
	draw:drawEllipse( -- 1422
		Vec2( -- 1422
			jarX, -- 1422
			base + cam:len(5) -- 1422
		), -- 1422
		cam:len(4.6), -- 1422
		cam:len(6), -- 1422
		Color(52, 48, 44, 255) -- 1422
	) -- 1422
	draw:drawEllipse( -- 1423
		Vec2( -- 1423
			jarX, -- 1423
			base + cam:len(11) -- 1423
		), -- 1423
		cam:len(2.2), -- 1423
		cam:len(1.2), -- 1423
		Color(26, 24, 22, 255) -- 1423
	) -- 1423
	local lx = cam:sx(x0 + 246) -- 1424
	local armY = cam:sy(64, depth) -- 1425
	local ly = cam:sy(54, depth) -- 1426
	draw:drawSegment( -- 1428
		Vec2( -- 1428
			lx - cam:len(14), -- 1428
			armY -- 1428
		), -- 1428
		Vec2(lx, armY), -- 1428
		1.5, -- 1428
		Color(52, 40, 30, 255) -- 1428
	) -- 1428
	draw:drawSegment( -- 1429
		Vec2( -- 1429
			lx - cam:len(14), -- 1429
			armY -- 1429
		), -- 1429
		Vec2( -- 1429
			lx - cam:len(14), -- 1429
			armY + cam:len(7) -- 1429
		), -- 1429
		1.1, -- 1429
		Color(56, 43, 32, 235) -- 1430
	) -- 1430
	draw:drawSegment( -- 1431
		Vec2(lx, armY), -- 1431
		Vec2( -- 1431
			lx, -- 1431
			ly + cam:len(8) -- 1431
		), -- 1431
		1, -- 1431
		Color(48, 38, 28, 255) -- 1431
	) -- 1431
	local flick = 0.84 + 0.16 * math.sin(time * 2.1 + 0.7) -- 1432
	fillRadialGlow( -- 1433
		glow, -- 1433
		lx, -- 1433
		ly, -- 1433
		cam:len(21) * flick, -- 1433
		cam:len(21) * flick, -- 1433
		Color(255, 202, 138, 44), -- 1434
		Color(255, 180, 96, 0), -- 1434
		10 -- 1434
	) -- 1434
	draw:drawPolygon( -- 1436
		{ -- 1436
			Vec2( -- 1437
				lx - cam:len(6), -- 1437
				ly + cam:len(7) -- 1437
			), -- 1437
			Vec2( -- 1437
				lx + cam:len(6), -- 1437
				ly + cam:len(7) -- 1437
			), -- 1437
			Vec2( -- 1438
				lx + cam:len(4), -- 1438
				ly + cam:len(10) -- 1438
			), -- 1438
			Vec2( -- 1438
				lx - cam:len(4), -- 1438
				ly + cam:len(10) -- 1438
			) -- 1438
		}, -- 1438
		Color(44, 36, 29, 255) -- 1439
	) -- 1439
	draw:drawRect( -- 1440
		Rect( -- 1440
			lx - cam:len(5), -- 1440
			ly - cam:len(2), -- 1440
			cam:len(10), -- 1440
			cam:len(9) -- 1440
		), -- 1440
		Color(226, 178, 114, 235) -- 1440
	) -- 1440
	draw:drawRect( -- 1441
		Rect( -- 1441
			lx - cam:len(3), -- 1441
			ly + cam:len(2), -- 1441
			cam:len(6), -- 1441
			cam:len(4) -- 1441
		), -- 1441
		Color(255, 228, 174, 245) -- 1441
	) -- 1441
	draw:drawSegment( -- 1442
		Vec2( -- 1442
			lx - cam:len(5), -- 1442
			ly - cam:len(2) -- 1442
		), -- 1442
		Vec2( -- 1442
			lx + cam:len(5), -- 1442
			ly - cam:len(2) -- 1442
		), -- 1442
		1, -- 1442
		Color(142, 102, 64, 225) -- 1443
	) -- 1443
	draw:drawSegment( -- 1444
		Vec2( -- 1444
			lx - cam:len(5), -- 1444
			ly - cam:len(2) -- 1444
		), -- 1444
		Vec2( -- 1444
			lx - cam:len(5), -- 1444
			ly + cam:len(6) -- 1444
		), -- 1444
		1, -- 1444
		Color(142, 102, 64, 205) -- 1445
	) -- 1445
	draw:drawSegment( -- 1446
		Vec2( -- 1446
			lx + cam:len(5), -- 1446
			ly - cam:len(2) -- 1446
		), -- 1446
		Vec2( -- 1446
			lx + cam:len(5), -- 1446
			ly + cam:len(6) -- 1446
		), -- 1446
		1, -- 1446
		Color(142, 102, 64, 205) -- 1447
	) -- 1447
	local shedA = x0 + 276 -- 1450
	local shedB = x0 + 396 -- 1451
	local shedX0 = cam:sx(shedA) -- 1452
	local shedX1 = cam:sx(shedB) -- 1453
	local shedEave = cam:sy(60, depth - 14) -- 1454
	local shedAttach = cam:sy(80, depth) -- 1455
	local shedL = cam:sx(shedA - 14) -- 1456
	local shedR = cam:sx(shedB + 14) -- 1457
	local shedBL = cam:sx(shedA + 5) -- 1458
	local shedBR = cam:sx(shedB - 5) -- 1459
	local postW = math.max( -- 1460
		3, -- 1460
		cam:len(7) -- 1460
	) -- 1460
	for ____, postX in ipairs({shedA + 1, shedB - 1}) do -- 1461
		local cx = cam:sx(postX) -- 1462
		fillVGradRect( -- 1463
			draw, -- 1463
			cx - postW * 0.5, -- 1463
			base, -- 1463
			postW, -- 1463
			shedEave - base, -- 1463
			Color(38, 30, 23, 255), -- 1464
			Color(78, 60, 44, 255) -- 1464
		) -- 1464
		draw:drawSegment( -- 1465
			Vec2(cx - postW * 0.5, base), -- 1465
			Vec2(cx - postW * 0.5, shedEave), -- 1465
			0.8, -- 1465
			Color(24, 18, 14, 215) -- 1466
		) -- 1466
		draw:drawSegment( -- 1467
			Vec2(cx + postW * 0.5, base), -- 1467
			Vec2(cx + postW * 0.5, shedEave), -- 1467
			0.8, -- 1467
			Color(92, 72, 52, 180) -- 1468
		) -- 1468
	end -- 1468
	local shedCols = math.max( -- 1471
		6, -- 1471
		math.min( -- 1471
			30, -- 1471
			math.floor((shedR - shedL) / math.max( -- 1471
				5, -- 1471
				cam:len(7) -- 1471
			) + 0.5) -- 1471
		) -- 1471
	) -- 1471
	local sc = 0 -- 1472
	do -- 1472
		sc = 0 -- 1473
		while sc < shedCols do -- 1473
			local f0 = sc / shedCols -- 1474
			local f1 = (sc + 1) / shedCols -- 1475
			local shade = sc % 2 == 0 and 1.14 or 0.82 -- 1476
			draw:drawPolygon( -- 1477
				{ -- 1477
					Vec2(shedL + (shedR - shedL) * f0, shedEave), -- 1478
					Vec2(shedL + (shedR - shedL) * f1, shedEave), -- 1479
					Vec2(shedBL + (shedBR - shedBL) * f1, shedAttach), -- 1480
					Vec2(shedBL + (shedBR - shedBL) * f0, shedAttach) -- 1481
				}, -- 1481
				Color( -- 1482
					math.floor(44 * shade + 0.5), -- 1482
					math.floor(50 * shade + 0.5), -- 1482
					math.floor(61 * shade + 0.5), -- 1482
					255 -- 1482
				) -- 1482
			) -- 1482
			sc = sc + 1 -- 1473
		end -- 1473
	end -- 1473
	draw:drawRect( -- 1485
		Rect( -- 1485
			shedL, -- 1485
			shedEave - cam:len(3.4), -- 1485
			shedR - shedL, -- 1485
			cam:len(3.4) -- 1485
		), -- 1485
		Color(50, 38, 28, 255) -- 1485
	) -- 1485
	draw:drawSegment( -- 1486
		Vec2(shedL, shedEave), -- 1486
		Vec2(shedR, shedEave), -- 1486
		1.2, -- 1486
		Color(104, 112, 124, 210) -- 1486
	) -- 1486
	draw:drawSegment( -- 1487
		Vec2( -- 1487
			shedL, -- 1487
			shedEave - cam:len(3.4) -- 1487
		), -- 1487
		Vec2( -- 1487
			shedR, -- 1487
			shedEave - cam:len(3.4) -- 1487
		), -- 1487
		0.9, -- 1487
		Color(26, 20, 16, 200) -- 1488
	) -- 1488
	local tile = shedL + cam:len(2) -- 1489
	while tile < shedR do -- 1489
		draw:drawEllipse( -- 1491
			Vec2( -- 1491
				tile, -- 1491
				shedEave - cam:len(0.8) -- 1491
			), -- 1491
			cam:len(1.7), -- 1491
			cam:len(1.4), -- 1491
			Color(74, 82, 93, 255) -- 1491
		) -- 1491
		tile = tile + cam:len(7) -- 1492
	end -- 1492
	draw:drawSegment( -- 1494
		Vec2(shedBL, shedAttach), -- 1494
		Vec2(shedBR, shedAttach), -- 1494
		1.1, -- 1494
		Color(24, 27, 33, 210) -- 1494
	) -- 1494
	local logRow = 0 -- 1496
	do -- 1496
		logRow = 0 -- 1497
		while logRow < 4 do -- 1497
			local logY = base + cam:len(4.2) + cam:len(6.4) * logRow -- 1498
			local count = 10 - logRow -- 1499
			local span = shedX1 - shedX0 - cam:len(24) -- 1500
			local n = 0 -- 1501
			do -- 1501
				n = 0 -- 1502
				while n < count do -- 1502
					local f = count <= 1 and 0.5 or n / (count - 1) -- 1503
					local cx = shedX0 + cam:len(12) + span * f + logRow % 2 * cam:len(2) -- 1504
					draw:drawEllipse( -- 1505
						Vec2(cx, logY), -- 1505
						cam:len(4.2), -- 1505
						cam:len(4), -- 1505
						Color(96, 75, 50, 255) -- 1505
					) -- 1505
					draw:drawEllipse( -- 1506
						Vec2(cx, logY), -- 1506
						cam:len(2.9), -- 1506
						cam:len(2.8), -- 1506
						Color(74, 56, 38, 255) -- 1506
					) -- 1506
					draw:drawEllipse( -- 1507
						Vec2(cx, logY), -- 1507
						cam:len(1.5), -- 1507
						cam:len(1.5), -- 1507
						Color(48, 36, 26, 255) -- 1507
					) -- 1507
					draw:drawEllipse( -- 1508
						Vec2( -- 1508
							cx + cam:len(0.9), -- 1508
							logY + cam:len(0.9) -- 1508
						), -- 1508
						cam:len(0.6), -- 1508
						cam:len(0.6), -- 1508
						Color(128, 104, 74, 190) -- 1509
					) -- 1509
					n = n + 1 -- 1502
				end -- 1502
			end -- 1502
			logRow = logRow + 1 -- 1497
		end -- 1497
	end -- 1497
	local basketX = cam:sx(x0 + 262) -- 1513
	draw:drawEllipse( -- 1514
		Vec2( -- 1514
			basketX, -- 1514
			base + cam:len(4) -- 1514
		), -- 1514
		cam:len(7), -- 1514
		cam:len(7), -- 1514
		Color(126, 104, 66, 255) -- 1514
	) -- 1514
	draw:drawEllipse( -- 1515
		Vec2( -- 1515
			basketX, -- 1515
			base + cam:len(9.5) -- 1515
		), -- 1515
		cam:len(5), -- 1515
		cam:len(2), -- 1515
		Color(58, 46, 30, 255) -- 1515
	) -- 1515
	draw:drawSegment( -- 1516
		Vec2( -- 1516
			basketX - cam:len(6), -- 1516
			base + cam:len(5.6) -- 1516
		), -- 1516
		Vec2( -- 1516
			basketX + cam:len(6), -- 1516
			base + cam:len(5.6) -- 1516
		), -- 1516
		0.8, -- 1517
		Color(92, 74, 46, 200) -- 1517
	) -- 1517
	local nicheX = cam:sx(x0 + 446) -- 1520
	local nicheW = cam:len(18) -- 1521
	draw:drawRect( -- 1522
		Rect( -- 1522
			nicheX - nicheW * 0.5, -- 1522
			cam:sy(30, depth), -- 1522
			nicheW, -- 1522
			cam:sy(52, depth) - cam:sy(30, depth) -- 1522
		), -- 1522
		Color(30, 25, 20, 255) -- 1523
	) -- 1523
	draw:drawRect( -- 1524
		Rect( -- 1524
			nicheX - nicheW * 0.5 - cam:len(2), -- 1524
			cam:sy(52, depth), -- 1524
			nicheW + cam:len(4), -- 1524
			cam:len(3) -- 1524
		), -- 1524
		Color(44, 46, 50, 255) -- 1525
	) -- 1525
	draw:drawRect( -- 1526
		Rect( -- 1526
			nicheX - cam:len(4), -- 1526
			cam:sy(36, depth), -- 1526
			cam:len(8), -- 1526
			cam:len(10) -- 1526
		), -- 1526
		Color(150, 60, 42, 225) -- 1526
	) -- 1526
	draw:drawEllipse( -- 1527
		Vec2( -- 1527
			nicheX, -- 1527
			cam:sy(31, depth) + cam:len(1) -- 1527
		), -- 1527
		cam:len(3.4), -- 1527
		cam:len(1.6), -- 1527
		Color(120, 108, 84, 255) -- 1527
	) -- 1527
end -- 1222
function StageRenderer.prototype.drawAlleyGate(self, draw, glow, p, cam, time) -- 1531
	local left -- 1538
	local right -- 1539
	local i = 0 -- 1540
	do -- 1540
		i = 0 -- 1541
		while i < #p.room.solids do -- 1541
			local s = p.room.solids[i + 1] -- 1542
			if s.id == "s3_gate_left" then -- 1542
				left = s -- 1544
			elseif s.id == "s3_gate_right" then -- 1544
				right = s -- 1546
			end -- 1546
			i = i + 1 -- 1541
		end -- 1541
	end -- 1541
	if left == nil or right == nil then -- 1541
		return -- 1550
	end -- 1550
	local d = left.depth ~= nil and (left.depth.min + left.depth.max) * 0.5 or LANE_DEPTH.upper -- 1552
	local lx0 = cam:sx(left.x) -- 1553
	local lx1 = cam:sx(left.x + left.w) -- 1554
	local rx0 = cam:sx(right.x) -- 1555
	local rx1 = cam:sx(right.x + right.w) -- 1556
	if rx1 < -40 or lx0 > cam.viewW + 40 then -- 1556
		return -- 1558
	end -- 1558
	local function py(h) -- 1560
		return cam:sy(h, d) -- 1560
	end -- 1560
	local flick = 0.86 + 0.14 * math.sin(time * 2.4) -- 1561
	local midX = (lx1 + rx0) * 0.5 -- 1562
	fillVGradRect( -- 1565
		draw, -- 1565
		lx1, -- 1565
		py(4), -- 1565
		rx0 - lx1, -- 1565
		py(112) - py(4), -- 1565
		Color(9, 9, 12, 255), -- 1566
		Color(28, 24, 22, 255) -- 1566
	) -- 1566
	draw:drawRect( -- 1567
		Rect( -- 1567
			lx1 + cam:len(3), -- 1567
			py(4), -- 1567
			rx0 - lx1 - cam:len(6), -- 1567
			cam:len(3) -- 1567
		), -- 1567
		Color(46, 37, 30, 255) -- 1568
	) -- 1568
	fillRadialGlow( -- 1569
		glow, -- 1569
		(lx1 + rx0) * 0.5, -- 1569
		py(44), -- 1569
		cam:len(38), -- 1569
		cam:len(52), -- 1569
		Color( -- 1570
			255, -- 1570
			198, -- 1570
			132, -- 1570
			math.floor(58 * flick + 0.5) -- 1570
		), -- 1570
		Color(255, 170, 92, 0), -- 1570
		12 -- 1570
	) -- 1570
	draw:drawRect( -- 1572
		Rect( -- 1572
			lx1 - cam:len(2), -- 1572
			py(0), -- 1572
			rx0 - lx1 + cam:len(4), -- 1572
			cam:len(5) -- 1572
		), -- 1572
		Color(64, 68, 74, 255) -- 1572
	) -- 1572
	draw:drawSegment( -- 1573
		Vec2( -- 1573
			lx1 - cam:len(2), -- 1573
			py(5) -- 1573
		), -- 1573
		Vec2( -- 1573
			rx0 + cam:len(2), -- 1573
			py(5) -- 1573
		), -- 1573
		1.2, -- 1573
		Color(122, 128, 134, 205) -- 1573
	) -- 1573
	draw:drawSegment( -- 1574
		Vec2( -- 1574
			lx1 - cam:len(2), -- 1574
			py(0) + 0.5 -- 1574
		), -- 1574
		Vec2( -- 1574
			rx0 + cam:len(2), -- 1574
			py(0) + 0.5 -- 1574
		), -- 1574
		1.2, -- 1574
		Color(20, 23, 28, 220) -- 1575
	) -- 1575
	for ____, post in ipairs({left, right}) do -- 1578
		local px0 = cam:sx(post.x) -- 1579
		local px1 = cam:sx(post.x + post.w) -- 1580
		local w = px1 - px0 -- 1581
		draw:drawRect( -- 1582
			Rect( -- 1582
				px0 - cam:len(3), -- 1582
				py(0), -- 1582
				w + cam:len(6), -- 1582
				cam:len(15) -- 1582
			), -- 1582
			Color(74, 80, 88, 255) -- 1582
		) -- 1582
		draw:drawRect( -- 1583
			Rect( -- 1583
				px0 - cam:len(1), -- 1583
				py(12), -- 1583
				w + cam:len(2), -- 1583
				cam:len(4) -- 1583
			), -- 1583
			Color(88, 94, 102, 255) -- 1583
		) -- 1583
		draw:drawSegment( -- 1584
			Vec2( -- 1584
				px0 - cam:len(3), -- 1584
				py(15) -- 1584
			), -- 1584
			Vec2( -- 1584
				px1 + cam:len(3), -- 1584
				py(15) -- 1584
			), -- 1584
			1.4, -- 1584
			Color(112, 118, 126, 230) -- 1585
		) -- 1585
		draw:drawSegment( -- 1586
			Vec2( -- 1586
				px0 - cam:len(3), -- 1586
				py(0) + 1 -- 1586
			), -- 1586
			Vec2( -- 1586
				px1 + cam:len(3), -- 1586
				py(0) + 1 -- 1586
			), -- 1586
			1.4, -- 1586
			Color(20, 23, 28, 220) -- 1587
		) -- 1587
		fillVGradRect( -- 1588
			draw, -- 1588
			px0, -- 1588
			py(14), -- 1588
			w, -- 1588
			py(110) - py(14), -- 1588
			Color(52, 32, 25, 255), -- 1589
			Color(94, 58, 43, 255) -- 1589
		) -- 1589
		draw:drawSegment( -- 1590
			Vec2( -- 1590
				px0, -- 1590
				py(14) -- 1590
			), -- 1590
			Vec2( -- 1590
				px0, -- 1590
				py(110) -- 1590
			), -- 1590
			1, -- 1590
			Color(26, 16, 12, 225) -- 1590
		) -- 1590
		draw:drawSegment( -- 1591
			Vec2( -- 1591
				px0 + 1.5, -- 1591
				py(14) -- 1591
			), -- 1591
			Vec2( -- 1591
				px0 + 1.5, -- 1591
				py(110) -- 1591
			), -- 1591
			1.4, -- 1591
			Color(120, 76, 55, 150) -- 1591
		) -- 1591
		draw:drawSegment( -- 1592
			Vec2( -- 1592
				px1, -- 1592
				py(14) -- 1592
			), -- 1592
			Vec2( -- 1592
				px1, -- 1592
				py(110) -- 1592
			), -- 1592
			1, -- 1592
			Color(30, 18, 13, 215) -- 1592
		) -- 1592
		for ____, band in ipairs({46, 78}) do -- 1593
			draw:drawRect( -- 1594
				Rect( -- 1594
					px0 - cam:len(1), -- 1594
					py(band), -- 1594
					w + cam:len(2), -- 1594
					cam:len(2.6) -- 1594
				), -- 1594
				Color(44, 42, 44, 255) -- 1594
			) -- 1594
			draw:drawSegment( -- 1595
				Vec2( -- 1595
					px0 - cam:len(1), -- 1595
					py(band) + 1 -- 1595
				), -- 1595
				Vec2( -- 1595
					px1 + cam:len(1), -- 1595
					py(band) + 1 -- 1595
				), -- 1595
				0.8, -- 1595
				Color(108, 104, 100, 160) -- 1596
			) -- 1596
		end -- 1596
		draw:drawRect( -- 1598
			Rect( -- 1598
				px0 - cam:len(5), -- 1598
				py(110), -- 1598
				w + cam:len(10), -- 1598
				cam:len(8) -- 1598
			), -- 1598
			Color(64, 47, 35, 255) -- 1598
		) -- 1598
		draw:drawSegment( -- 1599
			Vec2( -- 1599
				px0 - cam:len(5), -- 1599
				py(118) -- 1599
			), -- 1599
			Vec2( -- 1599
				px1 + cam:len(5), -- 1599
				py(118) -- 1599
			), -- 1599
			1.2, -- 1599
			Color(114, 90, 63, 235) -- 1600
		) -- 1600
		draw:drawSegment( -- 1601
			Vec2( -- 1601
				px0 - cam:len(5), -- 1601
				py(110) + 1 -- 1601
			), -- 1601
			Vec2( -- 1601
				px1 + cam:len(5), -- 1601
				py(110) + 1 -- 1601
			), -- 1601
			1, -- 1601
			Color(24, 16, 12, 200) -- 1602
		) -- 1602
	end -- 1602
	local beamL = lx0 - cam:len(7) -- 1606
	local beamR = rx1 + cam:len(7) -- 1607
	draw:drawRect( -- 1608
		Rect( -- 1608
			beamL, -- 1608
			py(118), -- 1608
			beamR - beamL, -- 1608
			cam:len(9) -- 1608
		), -- 1608
		Color(46, 32, 24, 255) -- 1608
	) -- 1608
	draw:drawSegment( -- 1609
		Vec2( -- 1609
			beamL, -- 1609
			py(127) -- 1609
		), -- 1609
		Vec2( -- 1609
			beamR, -- 1609
			py(127) -- 1609
		), -- 1609
		1.3, -- 1609
		Color(116, 88, 60, 235) -- 1609
	) -- 1609
	draw:drawSegment( -- 1610
		Vec2( -- 1610
			beamL, -- 1610
			py(118) + 1 -- 1610
		), -- 1610
		Vec2( -- 1610
			beamR, -- 1610
			py(118) + 1 -- 1610
		), -- 1610
		1, -- 1610
		Color(18, 12, 10, 215) -- 1610
	) -- 1610
	draw:drawRect( -- 1611
		Rect( -- 1611
			midX - cam:len(9), -- 1611
			py(104), -- 1611
			cam:len(18), -- 1611
			cam:len(4) -- 1611
		), -- 1611
		Color(58, 42, 30, 255) -- 1611
	) -- 1611
	local plaqueL = lx1 + cam:len(2) -- 1613
	local plaqueR = rx0 - cam:len(2) -- 1614
	if plaqueR - plaqueL > cam:len(10) then -- 1614
		draw:drawRect( -- 1616
			Rect( -- 1616
				plaqueL, -- 1616
				py(112), -- 1616
				plaqueR - plaqueL, -- 1616
				cam:len(15) -- 1616
			), -- 1616
			Color(32, 26, 22, 255) -- 1616
		) -- 1616
		draw:drawSegment( -- 1617
			Vec2( -- 1617
				plaqueL, -- 1617
				py(127) -- 1617
			), -- 1617
			Vec2( -- 1617
				plaqueR, -- 1617
				py(127) -- 1617
			), -- 1617
			1, -- 1617
			Color(146, 122, 88, 210) -- 1617
		) -- 1617
		draw:drawSegment( -- 1618
			Vec2( -- 1618
				plaqueL, -- 1618
				py(112) -- 1618
			), -- 1618
			Vec2( -- 1618
				plaqueR, -- 1618
				py(112) -- 1618
			), -- 1618
			0.8, -- 1618
			Color(14, 11, 9, 200) -- 1618
		) -- 1618
		local g = 0 -- 1619
		do -- 1619
			g = 0 -- 1620
			while g < 3 do -- 1620
				local gx = plaqueL + (plaqueR - plaqueL) * (g + 1) / 4 -- 1621
				draw:drawRect( -- 1622
					Rect( -- 1622
						gx - cam:len(1.6), -- 1622
						py(115.5), -- 1622
						cam:len(3.2), -- 1622
						cam:len(7) -- 1622
					), -- 1622
					Color(172, 140, 92, 165) -- 1623
				) -- 1623
				g = g + 1 -- 1620
			end -- 1620
		end -- 1620
	end -- 1620
	local eaveY = cam:sy(134, d - 7) -- 1628
	local ridgeY = cam:sy(166, d + 7) -- 1629
	local ex0 = lx0 - cam:len(22) -- 1630
	local ex1 = rx1 + cam:len(22) -- 1631
	local rx0w = lx0 + cam:len(6) -- 1632
	local rx1w = rx1 - cam:len(6) -- 1633
	draw:drawRect( -- 1634
		Rect( -- 1634
			lx0 - cam:len(4), -- 1634
			py(127), -- 1634
			rx1 - lx0 + cam:len(8), -- 1634
			eaveY - py(127) -- 1634
		), -- 1634
		Color(20, 16, 14, 205) -- 1635
	) -- 1635
	local cols = math.max( -- 1636
		8, -- 1636
		math.min( -- 1636
			40, -- 1636
			math.floor((ex1 - ex0) / math.max( -- 1636
				6, -- 1636
				cam:len(8) -- 1636
			) + 0.5) -- 1636
		) -- 1636
	) -- 1636
	local m = 0 -- 1637
	do -- 1637
		m = 0 -- 1638
		while m < cols do -- 1638
			local f0 = m / cols -- 1639
			local f1 = (m + 1) / cols -- 1640
			local shade = m % 2 == 0 and 1.12 or 0.8 -- 1641
			draw:drawPolygon( -- 1642
				{ -- 1642
					Vec2(ex0 + (ex1 - ex0) * f0, eaveY), -- 1643
					Vec2(ex0 + (ex1 - ex0) * f1, eaveY), -- 1644
					Vec2(rx0w + (rx1w - rx0w) * f1, ridgeY), -- 1645
					Vec2(rx0w + (rx1w - rx0w) * f0, ridgeY) -- 1646
				}, -- 1646
				Color( -- 1647
					math.floor(46 * shade + 0.5), -- 1647
					math.floor(52 * shade + 0.5), -- 1647
					math.floor(63 * shade + 0.5), -- 1647
					255 -- 1647
				) -- 1647
			) -- 1647
			m = m + 1 -- 1638
		end -- 1638
	end -- 1638
	do -- 1638
		m = 1 -- 1649
		while m < 4 do -- 1649
			local f = m / 4 -- 1650
			draw:drawSegment( -- 1651
				Vec2(ex0 + (rx0w - ex0) * f, eaveY + (ridgeY - eaveY) * f), -- 1652
				Vec2(ex1 + (rx1w - ex1) * f, eaveY + (ridgeY - eaveY) * f), -- 1653
				0.7, -- 1654
				Color(26, 31, 39, 185) -- 1654
			) -- 1654
			m = m + 1 -- 1649
		end -- 1649
	end -- 1649
	draw:drawRect( -- 1657
		Rect( -- 1657
			ex0, -- 1657
			eaveY - cam:len(4), -- 1657
			ex1 - ex0, -- 1657
			cam:len(4) -- 1657
		), -- 1657
		Color(48, 36, 27, 255) -- 1657
	) -- 1657
	draw:drawSegment( -- 1658
		Vec2( -- 1658
			ex0, -- 1658
			eaveY - cam:len(4) -- 1658
		), -- 1658
		Vec2( -- 1658
			ex1, -- 1658
			eaveY - cam:len(4) -- 1658
		), -- 1658
		1, -- 1658
		Color(104, 84, 60, 210) -- 1658
	) -- 1658
	draw:drawSegment( -- 1659
		Vec2(ex0, eaveY), -- 1659
		Vec2(ex1, eaveY), -- 1659
		1.3, -- 1659
		Color(98, 106, 118, 215) -- 1659
	) -- 1659
	do -- 1659
		m = 0 -- 1660
		while m <= cols do -- 1660
			local f = m / cols -- 1661
			local wx = ex0 + (ex1 - ex0) * f -- 1662
			draw:drawEllipse( -- 1663
				Vec2( -- 1663
					wx, -- 1663
					eaveY - cam:len(1.1) -- 1663
				), -- 1663
				cam:len(1.9), -- 1663
				cam:len(1.7), -- 1663
				Color(72, 80, 91, 255) -- 1663
			) -- 1663
			draw:drawEllipse( -- 1664
				Vec2( -- 1664
					wx, -- 1664
					eaveY - cam:len(1.4) -- 1664
				), -- 1664
				cam:len(0.9), -- 1664
				cam:len(0.8), -- 1664
				Color(36, 42, 52, 255) -- 1664
			) -- 1664
			m = m + 2 -- 1660
		end -- 1660
	end -- 1660
	draw:drawPolygon( -- 1667
		{ -- 1667
			Vec2(ex0, eaveY), -- 1668
			Vec2( -- 1668
				ex0 - cam:len(11), -- 1668
				eaveY + cam:len(10) -- 1668
			), -- 1668
			Vec2( -- 1668
				ex0 - cam:len(3), -- 1668
				eaveY + cam:len(6) -- 1668
			), -- 1668
			Vec2( -- 1669
				ex0 + cam:len(6), -- 1669
				eaveY + cam:len(1) -- 1669
			) -- 1669
		}, -- 1669
		Color(40, 46, 56, 255) -- 1670
	) -- 1670
	draw:drawPolygon( -- 1671
		{ -- 1671
			Vec2(ex1, eaveY), -- 1672
			Vec2( -- 1672
				ex1 + cam:len(11), -- 1672
				eaveY + cam:len(10) -- 1672
			), -- 1672
			Vec2( -- 1672
				ex1 + cam:len(3), -- 1672
				eaveY + cam:len(6) -- 1672
			), -- 1672
			Vec2( -- 1673
				ex1 - cam:len(6), -- 1673
				eaveY + cam:len(1) -- 1673
			) -- 1673
		}, -- 1673
		Color(40, 46, 56, 255) -- 1674
	) -- 1674
	draw:drawRect( -- 1676
		Rect( -- 1676
			rx0w - cam:len(2), -- 1676
			ridgeY - cam:len(1), -- 1676
			rx1w - rx0w + cam:len(4), -- 1676
			cam:len(5) -- 1676
		), -- 1676
		Color(34, 39, 48, 255) -- 1677
	) -- 1677
	draw:drawSegment( -- 1678
		Vec2( -- 1678
			rx0w - cam:len(2), -- 1678
			ridgeY + cam:len(4) -- 1678
		), -- 1678
		Vec2( -- 1678
			rx1w + cam:len(2), -- 1678
			ridgeY + cam:len(4) -- 1678
		), -- 1678
		1.5, -- 1678
		Color(104, 112, 124, 225) -- 1679
	) -- 1679
	local leafTopY = py(102) -- 1682
	local leafBotY = py(2) -- 1683
	draw:drawPolygon( -- 1685
		{ -- 1685
			Vec2( -- 1686
				lx1 + cam:len(1), -- 1686
				leafBotY -- 1686
			), -- 1686
			Vec2( -- 1686
				lx1 + cam:len(7), -- 1686
				leafBotY -- 1686
			), -- 1686
			Vec2( -- 1687
				lx1 + cam:len(5), -- 1687
				leafTopY -- 1687
			), -- 1687
			Vec2( -- 1687
				lx1 + cam:len(1), -- 1687
				leafTopY -- 1687
			) -- 1687
		}, -- 1687
		Color(38, 27, 21, 255) -- 1688
	) -- 1688
	draw:drawSegment( -- 1689
		Vec2( -- 1689
			lx1 + cam:len(1), -- 1689
			leafBotY -- 1689
		), -- 1689
		Vec2( -- 1689
			lx1 + cam:len(1), -- 1689
			leafTopY -- 1689
		), -- 1689
		0.9, -- 1689
		Color(22, 15, 11, 230) -- 1690
	) -- 1690
	draw:drawSegment( -- 1691
		Vec2( -- 1691
			lx1 + cam:len(7), -- 1691
			leafBotY -- 1691
		), -- 1691
		Vec2( -- 1691
			lx1 + cam:len(5), -- 1691
			leafTopY -- 1691
		), -- 1691
		0.8, -- 1691
		Color(84, 62, 44, 190) -- 1692
	) -- 1692
	draw:drawPolygon( -- 1694
		{ -- 1694
			Vec2( -- 1695
				rx0 - cam:len(12), -- 1695
				leafBotY -- 1695
			), -- 1695
			Vec2( -- 1695
				rx0 - cam:len(1), -- 1695
				leafBotY -- 1695
			), -- 1695
			Vec2( -- 1696
				rx0 - cam:len(3), -- 1696
				leafTopY -- 1696
			), -- 1696
			Vec2( -- 1696
				rx0 - cam:len(9), -- 1696
				leafTopY -- 1696
			) -- 1696
		}, -- 1696
		Color(54, 39, 29, 255) -- 1697
	) -- 1697
	draw:drawSegment( -- 1698
		Vec2( -- 1698
			rx0 - cam:len(12), -- 1698
			leafBotY -- 1698
		), -- 1698
		Vec2( -- 1698
			rx0 - cam:len(9), -- 1698
			leafTopY -- 1698
		), -- 1698
		0.9, -- 1698
		Color(26, 18, 13, 225) -- 1699
	) -- 1699
	draw:drawSegment( -- 1700
		Vec2( -- 1700
			rx0 - cam:len(1), -- 1700
			leafBotY -- 1700
		), -- 1700
		Vec2( -- 1700
			rx0 - cam:len(3), -- 1700
			leafTopY -- 1700
		), -- 1700
		0.9, -- 1700
		Color(112, 82, 58, 200) -- 1701
	) -- 1701
	local dr = 0 -- 1702
	do -- 1702
		dr = 1 -- 1703
		while dr < 3 do -- 1703
			local yy = leafBotY + (leafTopY - leafBotY) * dr / 3 -- 1704
			draw:drawSegment( -- 1705
				Vec2( -- 1705
					rx0 - cam:len(11), -- 1705
					yy -- 1705
				), -- 1705
				Vec2( -- 1705
					rx0 - cam:len(2), -- 1705
					yy -- 1705
				), -- 1705
				0.8, -- 1705
				Color(32, 23, 17, 200) -- 1706
			) -- 1706
			dr = dr + 1 -- 1703
		end -- 1703
	end -- 1703
	draw:drawEllipse( -- 1709
		Vec2( -- 1709
			rx0 - cam:len(6), -- 1709
			py(56) -- 1709
		), -- 1709
		cam:len(1.5), -- 1709
		cam:len(1.5), -- 1709
		Color(150, 124, 84, 240) -- 1709
	) -- 1709
	draw:drawEllipse( -- 1710
		Vec2( -- 1710
			rx0 - cam:len(6), -- 1710
			py(78) -- 1710
		), -- 1710
		cam:len(0.9), -- 1710
		cam:len(0.9), -- 1710
		Color(120, 98, 68, 200) -- 1710
	) -- 1710
	draw:drawEllipse( -- 1711
		Vec2( -- 1711
			rx0 - cam:len(6), -- 1711
			py(34) -- 1711
		), -- 1711
		cam:len(0.9), -- 1711
		cam:len(0.9), -- 1711
		Color(120, 98, 68, 200) -- 1711
	) -- 1711
	fillRadialGlow( -- 1714
		glow, -- 1714
		(lx1 + rx0) * 0.5, -- 1714
		py(7), -- 1714
		cam:len(48), -- 1714
		cam:len(13), -- 1714
		Color( -- 1715
			255, -- 1715
			200, -- 1715
			138, -- 1715
			math.floor(30 * flick + 0.5) -- 1715
		), -- 1715
		Color(255, 186, 104, 0), -- 1715
		10 -- 1715
	) -- 1715
	local lampX = lx1 - cam:len(4) -- 1717
	local lampY = py(96) -- 1718
	draw:drawSegment( -- 1719
		Vec2( -- 1719
			lampX, -- 1719
			py(118) -- 1719
		), -- 1719
		Vec2( -- 1719
			lampX, -- 1719
			lampY + cam:len(7) -- 1719
		), -- 1719
		1, -- 1719
		Color(40, 32, 26, 255) -- 1719
	) -- 1719
	fillRadialGlow( -- 1720
		glow, -- 1720
		lampX, -- 1720
		lampY, -- 1720
		cam:len(30) * flick, -- 1720
		cam:len(30) * flick, -- 1720
		Color(255, 200, 132, 58), -- 1721
		Color(255, 170, 88, 0), -- 1721
		10 -- 1721
	) -- 1721
	draw:drawEllipse( -- 1722
		Vec2(lampX, lampY), -- 1722
		cam:len(5), -- 1722
		cam:len(6.4), -- 1722
		Color(198, 80, 58, 245) -- 1722
	) -- 1722
	draw:drawRect( -- 1723
		Rect( -- 1723
			lampX - cam:len(2.4), -- 1723
			lampY + cam:len(5), -- 1723
			cam:len(4.8), -- 1723
			cam:len(1.8) -- 1723
		), -- 1723
		Color(200, 162, 94, 245) -- 1724
	) -- 1724
	draw:drawRect( -- 1725
		Rect( -- 1725
			lampX - cam:len(2.4), -- 1725
			lampY - cam:len(7), -- 1725
			cam:len(4.8), -- 1725
			cam:len(1.8) -- 1725
		), -- 1725
		Color(200, 162, 94, 245) -- 1726
	) -- 1726
	draw:drawSegment( -- 1727
		Vec2( -- 1727
			lampX, -- 1727
			lampY - cam:len(6) -- 1727
		), -- 1727
		Vec2( -- 1727
			lampX, -- 1727
			lampY + cam:len(7) -- 1727
		), -- 1727
		0.6, -- 1727
		Color(152, 54, 42, 200) -- 1727
	) -- 1727
	draw:drawSegment( -- 1728
		Vec2( -- 1728
			lampX - cam:len(4), -- 1728
			lampY + cam:len(2) -- 1728
		), -- 1728
		Vec2( -- 1728
			lampX - cam:len(4), -- 1728
			lampY - cam:len(4) -- 1728
		), -- 1728
		0.6, -- 1728
		Color(152, 54, 42, 170) -- 1729
	) -- 1729
	draw:drawSegment( -- 1730
		Vec2( -- 1730
			lampX + cam:len(4), -- 1730
			lampY + cam:len(2) -- 1730
		), -- 1730
		Vec2( -- 1730
			lampX + cam:len(4), -- 1730
			lampY - cam:len(4) -- 1730
		), -- 1730
		0.6, -- 1730
		Color(152, 54, 42, 170) -- 1731
	) -- 1731
end -- 1531
function StageRenderer.prototype.drawAlleyDressing(self, draw, glow, cam, p) -- 1735
	local ox = p.ox -- 1742
	local backY = cam:sy(0, p.room.depth ~= nil and p.room.depth.max or 44) -- 1743
	local bandX0 = cam:sx(ox + 540) -- 1744
	local bandX1 = cam:sx(ox + 1240) -- 1745
	if bandX1 > bandX0 then -- 1745
		fillVGradRect( -- 1747
			draw, -- 1747
			bandX0, -- 1747
			backY - cam:len(20), -- 1747
			bandX1 - bandX0, -- 1747
			cam:len(20), -- 1747
			Color(6, 8, 12, 132), -- 1748
			Color(6, 8, 12, 0) -- 1748
		) -- 1748
	end -- 1748
	local i = 0 -- 1752
	do -- 1752
		i = 0 -- 1753
		while i < 16 do -- 1753
			local wx = 540 + hash01(i * 4.3 + 1) * 200 -- 1754
			local dep = -40 + hash01(i * 9.1 + 2) * 26 -- 1755
			local sx = cam:sx(ox + wx) -- 1756
			local sy = cam:sy(1, dep) -- 1757
			local dir = hash01(i * 2.7) > 0.5 and 1 or -1 -- 1758
			draw:drawSegment( -- 1759
				Vec2(sx, sy), -- 1759
				Vec2( -- 1759
					sx + dir * cam:len(5 + hash01(i) * 4), -- 1759
					sy + cam:len(1.4) -- 1759
				), -- 1759
				0.9, -- 1760
				Color(146, 126, 88, 170) -- 1760
			) -- 1760
			i = i + 1 -- 1753
		end -- 1753
	end -- 1753
	local px = cam:sx(ox + 800) -- 1764
	local py = cam:sy(0, -12) -- 1765
	draw:drawEllipse( -- 1766
		Vec2(px, py), -- 1766
		cam:len(46), -- 1766
		cam:len(8), -- 1766
		Color(20, 28, 38, 200) -- 1766
	) -- 1766
	draw:drawSegment( -- 1767
		Vec2( -- 1767
			px - cam:len(30), -- 1767
			py + cam:len(1.5) -- 1767
		), -- 1767
		Vec2( -- 1767
			px + cam:len(16), -- 1767
			py + cam:len(1.5) -- 1767
		), -- 1767
		1, -- 1768
		Color(126, 150, 168, 90) -- 1768
	) -- 1768
	draw:drawSegment( -- 1769
		Vec2( -- 1769
			px - cam:len(8), -- 1769
			py + cam:len(3.4) -- 1769
		), -- 1769
		Vec2( -- 1769
			px + cam:len(30), -- 1769
			py + cam:len(3.4) -- 1769
		), -- 1769
		0.8, -- 1770
		Color(126, 150, 168, 54) -- 1770
	) -- 1770
	fillRadialGlow( -- 1771
		glow, -- 1771
		px, -- 1771
		py, -- 1771
		cam:len(30), -- 1771
		cam:len(9), -- 1771
		Color(120, 150, 178, 26), -- 1771
		Color(120, 150, 178, 0), -- 1771
		8 -- 1771
	) -- 1771
	local wx0 = ox + 524 -- 1774
	local cxp = cam:sx(wx0) -- 1775
	local cyp = cam:sy(17, 0) -- 1776
	draw:drawEllipse( -- 1777
		Vec2(cxp, cyp), -- 1777
		cam:len(19), -- 1777
		cam:len(19), -- 1777
		Color(44, 34, 26, 255) -- 1777
	) -- 1777
	draw:drawEllipse( -- 1778
		Vec2(cxp, cyp), -- 1778
		cam:len(14), -- 1778
		cam:len(14), -- 1778
		Color(19, 21, 28, 255) -- 1778
	) -- 1778
	local sp = 0 -- 1779
	do -- 1779
		sp = 0 -- 1780
		while sp < 6 do -- 1780
			local a = sp * math.pi / 3 + 0.3 -- 1781
			draw:drawSegment( -- 1782
				Vec2(cxp, cyp), -- 1782
				Vec2( -- 1783
					cxp + math.cos(a) * cam:len(16), -- 1783
					cyp + math.sin(a) * cam:len(16) -- 1783
				), -- 1783
				1.1, -- 1783
				Color(72, 56, 42, 255) -- 1784
			) -- 1784
			sp = sp + 1 -- 1780
		end -- 1780
	end -- 1780
	draw:drawRect( -- 1786
		Rect( -- 1786
			cxp - cam:len(3), -- 1786
			cyp - cam:len(3), -- 1786
			cam:len(6), -- 1786
			cam:len(6) -- 1786
		), -- 1786
		Color(88, 70, 50, 255) -- 1786
	) -- 1786
	local function barrel(wx, scale) -- 1789
		local cx = cam:sx(ox + wx) -- 1790
		local foot = cam:sy(0, 3) -- 1791
		local bw = cam:len(9 * scale) -- 1792
		local bh = cam:len(15 * scale) -- 1793
		fillVGradRect( -- 1794
			draw, -- 1794
			cx - bw * 0.5, -- 1794
			foot, -- 1794
			bw, -- 1794
			bh, -- 1794
			Color(42, 32, 25, 255), -- 1795
			Color(74, 55, 41, 255) -- 1795
		) -- 1795
		draw:drawEllipse( -- 1796
			Vec2(cx, foot + bh), -- 1796
			bw * 0.5, -- 1796
			cam:len(2.1), -- 1796
			Color(64, 49, 36, 255) -- 1796
		) -- 1796
		draw:drawEllipse( -- 1797
			Vec2(cx, foot), -- 1797
			bw * 0.52, -- 1797
			cam:len(1.8), -- 1797
			Color(30, 24, 19, 255) -- 1797
		) -- 1797
		draw:drawSegment( -- 1798
			Vec2(cx - bw * 0.5, foot + bh * 0.26), -- 1798
			Vec2(cx + bw * 0.5, foot + bh * 0.26), -- 1798
			math.max( -- 1799
				1.4, -- 1799
				cam:len(1.5) -- 1799
			), -- 1799
			Color(28, 22, 17, 235) -- 1799
		) -- 1799
		draw:drawSegment( -- 1800
			Vec2(cx - bw * 0.5, foot + bh * 0.7), -- 1800
			Vec2(cx + bw * 0.5, foot + bh * 0.7), -- 1800
			math.max( -- 1801
				1.4, -- 1801
				cam:len(1.5) -- 1801
			), -- 1801
			Color(28, 22, 17, 235) -- 1801
		) -- 1801
		draw:drawSegment( -- 1802
			Vec2(cx - bw * 0.5 + 1, foot + 1), -- 1802
			Vec2(cx - bw * 0.5 + 1, foot + bh - 1), -- 1802
			0.8, -- 1802
			Color(26, 20, 16, 210) -- 1803
		) -- 1803
	end -- 1789
	local function crate(wx, wy, ww, hh, dep) -- 1805
		local x0 = cam:sx(ox + wx) -- 1806
		local y0 = cam:sy(wy, dep) -- 1807
		local pw = cam:len(ww) -- 1808
		local ph = cam:len(hh) -- 1809
		fillVGradRect( -- 1810
			draw, -- 1810
			x0, -- 1810
			y0, -- 1810
			pw, -- 1810
			ph, -- 1810
			Color(56, 42, 30, 255), -- 1810
			Color(86, 65, 46, 255) -- 1810
		) -- 1810
		draw:drawRect( -- 1811
			Rect( -- 1811
				x0, -- 1811
				y0 + ph - cam:len(1.8), -- 1811
				pw, -- 1811
				cam:len(1.8) -- 1811
			), -- 1811
			Color(100, 77, 54, 255) -- 1811
		) -- 1811
		draw:drawSegment( -- 1812
			Vec2(x0, y0), -- 1812
			Vec2(x0, y0 + ph), -- 1812
			0.9, -- 1812
			Color(30, 23, 17, 225) -- 1812
		) -- 1812
		draw:drawSegment( -- 1813
			Vec2(x0 + pw, y0), -- 1813
			Vec2(x0 + pw, y0 + ph), -- 1813
			0.9, -- 1813
			Color(30, 23, 17, 225) -- 1813
		) -- 1813
		draw:drawSegment( -- 1814
			Vec2(x0, y0 + ph * 0.52), -- 1814
			Vec2(x0 + pw, y0 + ph * 0.52), -- 1814
			0.7, -- 1814
			Color(42, 31, 22, 175) -- 1814
		) -- 1814
		draw:drawSegment( -- 1815
			Vec2(x0 + 1, y0 + 1), -- 1815
			Vec2(x0 + pw - 1, y0 + ph - 1), -- 1815
			0.7, -- 1815
			Color(46, 34, 24, 130) -- 1815
		) -- 1815
	end -- 1805
	barrel(412, 1) -- 1817
	barrel(429, 0.9) -- 1818
	crate( -- 1819
		458, -- 1819
		0, -- 1819
		26, -- 1819
		19, -- 1819
		4 -- 1819
	) -- 1819
	crate( -- 1820
		463, -- 1820
		19, -- 1820
		21, -- 1820
		16, -- 1820
		4 -- 1820
	) -- 1820
	crate( -- 1821
		486, -- 1821
		64, -- 1821
		24, -- 1821
		17, -- 1821
		24 -- 1821
	) -- 1821
	crate( -- 1822
		492, -- 1822
		81, -- 1822
		19, -- 1822
		14, -- 1822
		24 -- 1822
	) -- 1822
	local rx = cam:sx(ox + 516) -- 1824
	local ry = cam:sy(0, 4) -- 1825
	draw:drawEllipse( -- 1826
		Vec2( -- 1826
			rx, -- 1826
			ry + cam:len(1.6) -- 1826
		), -- 1826
		cam:len(10), -- 1826
		cam:len(4.4), -- 1826
		Color(96, 77, 52, 255) -- 1826
	) -- 1826
	draw:drawEllipse( -- 1827
		Vec2( -- 1827
			rx, -- 1827
			ry + cam:len(2.4) -- 1827
		), -- 1827
		cam:len(7), -- 1827
		cam:len(2.8), -- 1827
		Color(30, 27, 25, 255) -- 1827
	) -- 1827
	draw:drawEllipse( -- 1828
		Vec2( -- 1828
			rx, -- 1828
			ry + cam:len(3.2) -- 1828
		), -- 1828
		cam:len(3.6), -- 1828
		cam:len(1.2), -- 1828
		Color(96, 77, 52, 255) -- 1828
	) -- 1828
	local jx = cam:sx(ox + 1150) -- 1831
	local jy = cam:sy(0, 34) -- 1832
	draw:drawEllipse( -- 1833
		Vec2( -- 1833
			jx, -- 1833
			jy + cam:len(1) -- 1833
		), -- 1833
		cam:len(13), -- 1833
		cam:len(16), -- 1833
		Color(54, 60, 68, 255) -- 1833
	) -- 1833
	draw:drawEllipse( -- 1834
		Vec2( -- 1834
			jx + cam:len(3), -- 1834
			jy + cam:len(1) -- 1834
		), -- 1834
		cam:len(9), -- 1834
		cam:len(13), -- 1834
		Color(40, 46, 54, 255) -- 1834
	) -- 1834
	draw:drawEllipse( -- 1835
		Vec2( -- 1835
			jx, -- 1835
			jy + cam:len(16) -- 1835
		), -- 1835
		cam:len(10.5), -- 1835
		cam:len(4.2), -- 1835
		Color(76, 82, 90, 255) -- 1835
	) -- 1835
	draw:drawEllipse( -- 1836
		Vec2( -- 1836
			jx, -- 1836
			jy + cam:len(16) -- 1836
		), -- 1836
		cam:len(8), -- 1836
		cam:len(3), -- 1836
		Color(24, 30, 37, 255) -- 1836
	) -- 1836
	draw:drawSegment( -- 1837
		Vec2( -- 1837
			jx - cam:len(9), -- 1837
			jy + cam:len(8) -- 1837
		), -- 1837
		Vec2( -- 1837
			jx - cam:len(4), -- 1837
			jy + cam:len(12) -- 1837
		), -- 1837
		1.4, -- 1837
		Color(98, 106, 114, 120) -- 1838
	) -- 1838
	draw:drawEllipse( -- 1839
		Vec2(jx, jy), -- 1839
		cam:len(13), -- 1839
		cam:len(3), -- 1839
		Color(30, 36, 44, 210) -- 1839
	) -- 1839
end -- 1735
function StageRenderer.prototype.isSolidActive(self, p, s) -- 1843
	local matched = false -- 1844
	local anyVisible = false -- 1845
	local i = 0 -- 1846
	do -- 1846
		i = 0 -- 1847
		while i < #p.boxes do -- 1847
			local b = p.boxes[i + 1] -- 1848
			local sameId = s.id ~= nil and b.id == s.id -- 1849
			local sameGeom = math.abs(b.x0 - s.x) < 0.5 and math.abs(b.y0 - s.y) < 0.5 and math.abs(b.x1 - b.x0 - s.w) < 0.5 and math.abs(b.y1 - b.y0 - s.h) < 0.5 and (s.depth == nil or b.depth ~= nil and math.abs(b.depth.min - s.depth.min) < 0.5) -- 1850
			if sameId or sameGeom then -- 1850
				matched = true -- 1854
				if b.broken ~= true and b.hidden ~= true then -- 1854
					anyVisible = true -- 1856
				end -- 1856
			end -- 1856
			i = i + 1 -- 1847
		end -- 1847
	end -- 1847
	return not matched or anyVisible -- 1860
end -- 1843
function StageRenderer.prototype.drawSolids(self, fgDraw, fgGlow, assets, p, cam, theme, time, occlusion, fadeDt) -- 1863
	local i = 0 -- 1874
	do -- 1874
		i = 0 -- 1875
		while i < #p.room.solids do -- 1875
			do -- 1875
				local s = p.room.solids[i + 1] -- 1876
				local ____temp_14 = s.decorative == true or s.id == "e3_bench" or s.id == "tower_desk" or s.id == "prologue_yard_well" or s.id == "s2_board" or s.id == "s2_board_cover" -- 1878
				if not ____temp_14 then -- 1878
					local ____opt_12 = s.id -- 1878
					____temp_14 = (____opt_12 and (string.find(s.id, "s2_window_", nil, true) or 0) - 1) == 0 -- 1878
				end -- 1878
				if ____temp_14 or s.id == "s3_entry_platform" or s.id == "s3_dock" or s.id == "s3_gate_left" or s.id == "s3_gate_right" then -- 1878
					goto __continue252 -- 1882
				end -- 1882
				if not self:isSolidActive(p, s) then -- 1882
					goto __continue252 -- 1886
				end -- 1886
				if p.room.key == "village" and (string.find(s.label, "瓶架", nil, true) or 0) - 1 >= 0 then -- 1886
					goto __continue252 -- 1890
				end -- 1890
				local x0 = cam:sx(s.x) -- 1892
				local x1 = cam:sx(s.x + s.w) -- 1893
				if p.room.depth ~= nil and s.depth ~= nil then -- 1893
					local opacity = occlusion:update( -- 1895
						"solid_" .. tostring(i), -- 1895
						{ -- 1895
							x0 = s.x, -- 1896
							x1 = s.x + s.w, -- 1896
							y0 = s.y, -- 1896
							y1 = s.y + s.h, -- 1896
							depth = s.depth, -- 1897
							passThrough = s.passable == true or s.soft == true -- 1897
						}, -- 1897
						p, -- 1898
						fadeDt -- 1898
					) -- 1898
					if x1 > 0 and x0 < cam.viewW then -- 1898
						self:drawDepthSolid( -- 1900
							fgDraw, -- 1900
							assets, -- 1900
							s, -- 1900
							s.depth, -- 1900
							x0, -- 1900
							x1, -- 1900
							cam, -- 1900
							theme, -- 1900
							opacity, -- 1900
							p -- 1900
						) -- 1900
					end -- 1900
					goto __continue252 -- 1902
				end -- 1902
				local y0 = cam:sy(s.y) -- 1904
				local y1 = cam:sy(s.y + s.h) -- 1905
				local sw = x1 - x0 -- 1906
				local sh = y1 - y0 -- 1907
				if sw <= 1 or sh <= 1 or x1 < 0 or x0 > cam.viewW then -- 1907
					goto __continue252 -- 1909
				end -- 1909
				if p.room.key == "outside" and s.y > 10 and s.id ~= "outside_red_cart" then -- 1909
					local groundY = cam:sy(0) -- 1914
					local pierW = cam:len(16) -- 1915
					fgDraw:drawRect( -- 1916
						Rect(x0, groundY, pierW, y0 - groundY), -- 1916
						Color(32, 37, 46, 215), -- 1916
						0.9, -- 1916
						Color(68, 76, 88, 140) -- 1916
					) -- 1916
					fgDraw:drawRect( -- 1917
						Rect(x1 - pierW, groundY, pierW, y0 - groundY), -- 1917
						Color(32, 37, 46, 215), -- 1917
						0.9, -- 1917
						Color(68, 76, 88, 140) -- 1917
					) -- 1917
				end -- 1917
				if s.passable == true then -- 1917
					if not assets:tryPlace( -- 1917
						"grass", -- 1922
						"hide_grass_" .. tostring(i), -- 1922
						(x0 + x1) * 0.5, -- 1922
						y0, -- 1922
						sw, -- 1922
						sh * 1.55, -- 1922
						{opacity = 0.79, layer = 7} -- 1923
					) then -- 1923
						self:drawGrassCluster( -- 1924
							fgDraw, -- 1924
							fgGlow, -- 1924
							x0, -- 1924
							y0, -- 1924
							sw, -- 1924
							sh, -- 1924
							p.player.x, -- 1924
							s.x + s.w * 0.5, -- 1924
							time -- 1924
						) -- 1924
					end -- 1924
					goto __continue252 -- 1926
				end -- 1926
				if (string.find(s.label, "绞盘", nil, true) or 0) - 1 >= 0 then -- 1926
					self:drawWinch( -- 1931
						fgDraw, -- 1931
						assets, -- 1931
						x0, -- 1931
						y0, -- 1931
						sw, -- 1931
						sh, -- 1931
						p, -- 1931
						2 -- 1931
					) -- 1931
					goto __continue252 -- 1932
				end -- 1932
				if p.room.key == "tower" then -- 1932
					self:drawTowerStructure( -- 1937
						fgDraw, -- 1937
						fgGlow, -- 1937
						assets, -- 1937
						x0, -- 1937
						y0, -- 1937
						sw, -- 1937
						sh, -- 1937
						s, -- 1937
						p, -- 1937
						cam, -- 1937
						time -- 1937
					) -- 1937
					goto __continue252 -- 1938
				end -- 1938
				if s.art == "red_cart" then -- 1938
					self:drawRedCartPixel( -- 1943
						fgDraw, -- 1943
						x0, -- 1943
						y0, -- 1943
						sw, -- 1943
						sh, -- 1943
						cam -- 1943
					) -- 1943
					goto __continue252 -- 1944
				end -- 1944
				if s.h <= 64 and s.y <= 2 then -- 1944
					self:drawCoverBlock( -- 1949
						fgDraw, -- 1949
						fgGlow, -- 1949
						assets, -- 1949
						x0, -- 1949
						y0, -- 1949
						sw, -- 1949
						sh, -- 1949
						s, -- 1949
						p, -- 1949
						theme -- 1949
					) -- 1949
					goto __continue252 -- 1950
				end -- 1950
				fillVGradRect( -- 1953
					fgDraw, -- 1953
					x0, -- 1953
					y0, -- 1953
					sw, -- 1953
					sh, -- 1953
					toColor(PALETTE.steelDark), -- 1953
					toColor(PALETTE.steelMid) -- 1953
				) -- 1953
				self:tileMasonry( -- 1954
					assets, -- 1954
					s, -- 1954
					x0, -- 1954
					y0, -- 1954
					sw, -- 1954
					sh -- 1954
				) -- 1954
			end -- 1954
			::__continue252:: -- 1954
			i = i + 1 -- 1875
		end -- 1875
	end -- 1875
end -- 1863
function StageRenderer.prototype.drawDepthSolid(self, draw, assets, solid, depth, left, right, cam, theme, opacity, p) -- 1958
	local width = right - left -- 1962
	local base = cam:sy(solid.y, depth.min) -- 1963
	local rearBase = cam:sy(solid.y, depth.max) -- 1964
	local top = cam:sy(solid.y + solid.h, depth.min) -- 1965
	local rear = cam:sy(solid.y + solid.h, depth.max) -- 1966
	local frontH = top - base -- 1967
	local slot = coverArt(solid) -- 1968
	local layer = depthOrder(depth.min, 1) -- 1969
	local key = (("depth_solid_" .. tostring(solid.x)) .. "_") .. tostring(depth.min) -- 1970
	local capHeight = rear - top -- 1971
	local center = (left + right) * 0.5 -- 1972
	if (string.find(solid.label, "绞盘", nil, true) or 0) - 1 >= 0 then -- 1972
		self:drawWinch( -- 1976
			draw, -- 1976
			assets, -- 1976
			left, -- 1976
			base, -- 1976
			width, -- 1976
			frontH, -- 1976
			p, -- 1976
			layer -- 1976
		) -- 1976
		return -- 1977
	end -- 1977
	if solid.art == "fence" then -- 1977
		self:drawWoodFence( -- 1982
			draw, -- 1982
			cam:len(1), -- 1982
			solid, -- 1982
			left, -- 1982
			right, -- 1982
			base, -- 1982
			top, -- 1982
			capHeight, -- 1982
			opacity -- 1982
		) -- 1982
		return -- 1983
	end -- 1983
	if solid.art == "gate_post" and depth.min > LANE_DEPTH.middle then -- 1983
		assets:tryPlace( -- 1987
			"slab", -- 1987
			"gate_sill_" .. tostring(solid.x), -- 1987
			center, -- 1987
			cam:sy(solid.y, LANE_DEPTH.middle - 6), -- 1987
			width + cam:len(34), -- 1988
			cam:len(12), -- 1988
			{ -- 1988
				layer = 1, -- 1988
				color = Color(180, 169, 150, 255) -- 1988
			} -- 1988
		) -- 1988
	end -- 1988
	draw:drawEllipse( -- 1990
		Vec2( -- 1990
			center, -- 1990
			base + cam:len(2) -- 1990
		), -- 1990
		width * 0.5, -- 1990
		math.max( -- 1991
			2, -- 1991
			cam:len(2.5) -- 1991
		), -- 1991
		Color(10, 10, 14, 128 * opacity) -- 1991
	) -- 1991
	local propArt = dedicatedSolidProp(solid) -- 1994
	if propArt ~= nil then -- 1994
		local propPath = "assets/art/props_ming.clip|" .. propArt.clip -- 1996
		local drawH = frontH * propArt.heightMul -- 1997
		local cols = propArt.tileable and math.max( -- 1998
			1, -- 1999
			math.min( -- 1999
				6, -- 1999
				math.floor(solid.w / math.max(1, solid.h) / propArt.natAR + 0.5) -- 1999
			) -- 1999
		) or 1 -- 1999
		local colW = width / cols -- 2001
		local tint = occlusionTint(opacity) -- 2002
		local placedProp = false -- 2003
		do -- 2003
			local col = 0 -- 2004
			while col < cols do -- 2004
				local tileKey = col == 0 and key or (key .. "_c") .. tostring(col) -- 2005
				if assets:tryPlacePath( -- 2005
					propPath, -- 2006
					tileKey, -- 2006
					left + (col + 0.5) * colW, -- 2006
					base, -- 2006
					colW + 1, -- 2006
					drawH, -- 2006
					{ -- 2006
						anchorX = 0.5, -- 2007
						anchorY = 0, -- 2008
						preserveAspect = not propArt.tileable and cols == 1 and solid.art == "board", -- 2009
						opacity = opacity, -- 2010
						color = tint, -- 2011
						layer = layer -- 2012
					} -- 2012
				) then -- 2012
					placedProp = true -- 2014
				end -- 2014
				col = col + 1 -- 2004
			end -- 2004
		end -- 2004
		if placedProp then -- 2004
			return -- 2018
		end -- 2018
	end -- 2018
	local timber = slot == "cover_wood" or solid.art == "thin_wood" or solid.art == "board" or solid.art == "curtain" -- 2022
	if slot ~= "fence" and capHeight > 1 then -- 2022
		local capTop = top + capHeight -- 2026
		if not assets:tryPlace( -- 2026
			slot, -- 2027
			"cap_" .. tostring(solid.x), -- 2027
			center, -- 2027
			top, -- 2027
			width, -- 2027
			capHeight, -- 2027
			{ -- 2028
				opacity = math.min(1, opacity), -- 2028
				layer = layer -- 2028
			} -- 2028
		) then -- 2028
			local capFill = occlusionTint( -- 2029
				opacity, -- 2029
				timber and Color( -- 2029
					74, -- 2030
					56, -- 2030
					42, -- 2030
					math.floor(232 * opacity + 0.5) -- 2030
				) or Color( -- 2030
					74, -- 2031
					78, -- 2031
					86, -- 2031
					math.floor(232 * opacity + 0.5) -- 2031
				) -- 2031
			) -- 2031
			fillVGradRect( -- 2032
				draw, -- 2032
				left, -- 2032
				top, -- 2032
				width, -- 2032
				capHeight, -- 2032
				capFill, -- 2033
				occlusionTint( -- 2033
					opacity, -- 2033
					Color( -- 2033
						44, -- 2033
						46, -- 2033
						52, -- 2033
						math.floor(220 * opacity + 0.5) -- 2033
					) -- 2033
				) -- 2033
			) -- 2033
		end -- 2033
		draw:drawSegment( -- 2035
			Vec2(left + width * 0.04, capTop - 0.5), -- 2035
			Vec2(right - width * 0.04, capTop - 0.5), -- 2035
			0.9, -- 2036
			occlusionTint( -- 2036
				opacity, -- 2036
				timber and Color( -- 2036
					122, -- 2037
					96, -- 2037
					72, -- 2037
					math.floor(150 * opacity + 0.5) -- 2037
				) or Color( -- 2037
					118, -- 2038
					124, -- 2038
					132, -- 2038
					math.floor(140 * opacity + 0.5) -- 2038
				) -- 2038
			) -- 2038
		) -- 2038
	end -- 2038
	if timber and solid.h > solid.w * 1.6 then -- 2038
		local segs = math.max( -- 2043
			1, -- 2043
			math.min( -- 2043
				6, -- 2043
				math.floor(solid.h / math.max(24, solid.w * 3.5) + 0.5) -- 2043
			) -- 2043
		) -- 2043
		local segH = frontH / segs -- 2044
		local colTint = occlusionTint(opacity) -- 2045
		do -- 2045
			local pi = 0 -- 2046
			while pi < segs do -- 2046
				local tk = pi == 0 and key or (key .. "_p") .. tostring(pi) -- 2047
				assets:tryPlace( -- 2048
					"fe_pillar_wood", -- 2048
					tk, -- 2048
					center, -- 2048
					base + pi * segH, -- 2048
					width + 0.5, -- 2048
					segH + 0.5, -- 2048
					{layer = layer, opacity = opacity, color = colTint} -- 2048
				) -- 2048
				pi = pi + 1 -- 2046
			end -- 2046
		end -- 2046
		return -- 2052
	end -- 2052
	if solid.w > solid.h * 5 then -- 2052
		local segs = math.max( -- 2057
			2, -- 2057
			math.min( -- 2057
				12, -- 2057
				math.floor(solid.w / 64 + 0.5) -- 2057
			) -- 2057
		) -- 2057
		local segW = width / segs -- 2058
		local beamH = math.max(5, frontH) -- 2059
		local beamTint = occlusionTint(opacity) -- 2060
		do -- 2060
			local bi = 0 -- 2061
			while bi < segs do -- 2061
				local tk = bi == 0 and key or (key .. "_b") .. tostring(bi) -- 2062
				assets:tryPlace( -- 2063
					"fe_beam_wood", -- 2063
					tk, -- 2063
					left + (bi + 0.5) * segW, -- 2063
					base, -- 2063
					segW + 0.5, -- 2063
					beamH, -- 2063
					{layer = layer, opacity = opacity, color = beamTint} -- 2063
				) -- 2063
				bi = bi + 1 -- 2061
			end -- 2061
		end -- 2061
		return -- 2067
	end -- 2067
	local natAR = slot == "cover_wood" and 2.52 or (slot == "cover_stone" and 2.29 or 1.52) -- 2071
	local cols = slot == "wall" and math.max( -- 2072
		1, -- 2073
		math.min( -- 2073
			10, -- 2073
			math.floor(solid.w / 72 + 0.5) -- 2073
		) -- 2073
	) or math.max( -- 2073
		1, -- 2074
		math.min( -- 2074
			10, -- 2074
			math.floor(solid.w / math.max(1, solid.h) / natAR + 0.5) -- 2074
		) -- 2074
	) -- 2074
	local colW = width / cols -- 2075
	local rows = slot == "wall" and math.max( -- 2076
		1, -- 2077
		math.min( -- 2077
			10, -- 2077
			math.ceil(solid.h * 1.25 / math.max(1, solid.w / cols)) -- 2077
		) -- 2077
	) or math.max( -- 2077
		1, -- 2078
		math.min( -- 2078
			6, -- 2078
			math.floor(solid.h / math.max(1, solid.w / cols) * natAR + 0.5) -- 2078
		) -- 2078
	) -- 2078
	local rowHeight = frontH / rows -- 2079
	local masonryColor = slot == "wall" and Color(181, 176, 167, 255) or nil -- 2080
	local color = occlusionTint(opacity, masonryColor) -- 2081
	local placedAny = false -- 2082
	do -- 2082
		local row = 0 -- 2083
		while row < rows do -- 2083
			do -- 2083
				local col = 0 -- 2084
				while col < cols do -- 2084
					local tileKey = row == 0 and col == 0 and key or (((key .. "_r") .. tostring(row)) .. "_c") .. tostring(col) -- 2085
					if assets:tryPlace( -- 2085
						slot, -- 2086
						tileKey, -- 2086
						left + (col + 0.5) * colW, -- 2086
						base + row * rowHeight, -- 2086
						colW + 0.5, -- 2086
						rowHeight + 0.5, -- 2086
						{layer = layer, opacity = opacity, color = color, facing = (row + col) % 2 == 0 and 1 or -1} -- 2086
					) then -- 2086
						placedAny = true -- 2089
					end -- 2089
					col = col + 1 -- 2084
				end -- 2084
			end -- 2084
			row = row + 1 -- 2083
		end -- 2083
	end -- 2083
	if not placedAny then -- 2083
		draw:drawRect( -- 2094
			Rect(left, base, width, frontH), -- 2094
			occlusionTint( -- 2095
				opacity, -- 2095
				toColor(PALETTE.steelMid, 255 * opacity) -- 2095
			), -- 2095
			1, -- 2096
			toColor(theme.groundRim, 150 * opacity) -- 2096
		) -- 2096
	end -- 2096
end -- 1958
function StageRenderer.prototype.tileMasonry(self, assets, s, x, y, width, height) -- 2100
	local columns = math.max( -- 2105
		1, -- 2105
		math.min( -- 2105
			10, -- 2105
			math.floor(s.w / 58 + 0.5) -- 2105
		) -- 2105
	) -- 2105
	local cellWorldW = s.w / columns -- 2106
	local targetCellH = math.max( -- 2107
		24, -- 2107
		math.min(48, cellWorldW / 1.52) -- 2107
	) -- 2107
	local rows = math.max( -- 2108
		1, -- 2108
		math.min( -- 2108
			12, -- 2108
			math.floor(s.h / targetCellH + 0.5) -- 2108
		) -- 2108
	) -- 2108
	local tileW = width / columns -- 2109
	local tileH = height / rows -- 2110
	do -- 2110
		local row = 0 -- 2111
		while row < rows do -- 2111
			do -- 2111
				local column = 0 -- 2112
				while column < columns do -- 2112
					assets:tryPlace( -- 2113
						"wall", -- 2113
						(((((("masonry_" .. tostring(s.x)) .. "_") .. tostring(s.y)) .. "_") .. tostring(row)) .. "_") .. tostring(column), -- 2113
						x + (column + 0.5) * tileW, -- 2114
						y + row * tileH, -- 2114
						tileW + 0.5, -- 2114
						tileH + 0.5, -- 2114
						{opacity = 0.86, facing = (row + column) % 2 == 0 and 1 or -1} -- 2115
					) -- 2115
					column = column + 1 -- 2112
				end -- 2112
			end -- 2112
			row = row + 1 -- 2111
		end -- 2111
	end -- 2111
end -- 2100
function StageRenderer.prototype.drawWoodFence(self, draw, unit, solid, left, right, base, top, capH, opacity) -- 2121
	local n = unit -- 2128
	local width = right - left -- 2129
	local h = math.max(6, top - base) -- 2130
	local railH = math.max(2, n * 6.2) -- 2131
	local postW = math.max(3, n * 5.6) -- 2132
	local posts = math.max( -- 2133
		2, -- 2133
		math.floor(width / math.max(10, n * 54) + 0.5) + 1 -- 2133
	) -- 2133
	local railA = base + h * 0.58 -- 2134
	local railB = base + h * 0.84 -- 2135
	local function dark(c, a) -- 2136
		if a == nil then -- 2136
			a = 1 -- 2136
		end -- 2136
		return Color( -- 2136
			math.floor(40 * c + 0.5), -- 2137
			math.floor(31 * c + 0.5), -- 2137
			math.floor(24 * c + 0.5), -- 2137
			math.floor(255 * a * opacity + 0.5) -- 2137
		) -- 2137
	end -- 2136
	local function light(c, a) -- 2138
		if a == nil then -- 2138
			a = 1 -- 2138
		end -- 2138
		return Color( -- 2138
			math.floor(78 * c + 0.5), -- 2139
			math.floor(61 * c + 0.5), -- 2139
			math.floor(46 * c + 0.5), -- 2139
			math.floor(255 * a * opacity + 0.5) -- 2139
		) -- 2139
	end -- 2138
	local function rim(c, a) -- 2140
		if a == nil then -- 2140
			a = 1 -- 2140
		end -- 2140
		return Color( -- 2140
			math.floor(110 * c + 0.5), -- 2141
			math.floor(90 * c + 0.5), -- 2141
			math.floor(68 * c + 0.5), -- 2141
			math.floor(255 * a * opacity + 0.5) -- 2141
		) -- 2141
	end -- 2140
	do -- 2140
		local i = 0 -- 2144
		while i < posts do -- 2144
			local px = posts == 1 and left + width * 0.5 or left + width * i / (posts - 1) -- 2145
			draw:drawEllipse( -- 2146
				Vec2(px, base + n * 1.4), -- 2146
				n * 7, -- 2146
				n * 2, -- 2146
				Color( -- 2146
					9, -- 2146
					10, -- 2146
					13, -- 2146
					math.floor(88 * opacity + 0.5) -- 2146
				) -- 2146
			) -- 2146
			i = i + 1 -- 2144
		end -- 2144
	end -- 2144
	local bays = posts - 1 -- 2150
	do -- 2150
		local i = 0 -- 2151
		while i < bays do -- 2151
			local x0 = left + width * i / bays -- 2152
			local x1 = left + width * (i + 1) / bays -- 2153
			for ____, ____value in ipairs({{railA, 1}, {railB, 0.94}}) do -- 2154
				local y = ____value[1] -- 2154
				local shade = ____value[2] -- 2154
				fillVGradRect( -- 2155
					draw, -- 2155
					x0, -- 2155
					y, -- 2155
					x1 - x0, -- 2155
					railH, -- 2155
					dark(shade * 0.92), -- 2156
					light(shade * 0.9) -- 2156
				) -- 2156
				draw:drawRect( -- 2157
					Rect(x0, y + railH * 0.62, x1 - x0, railH * 0.34), -- 2157
					light(shade, 0.55) -- 2157
				) -- 2157
				draw:drawSegment( -- 2158
					Vec2(x0, y), -- 2158
					Vec2(x1, y), -- 2158
					0.8, -- 2158
					rim(shade, 0.75) -- 2158
				) -- 2158
				draw:drawSegment( -- 2159
					Vec2(x0, y + railH * 0.98), -- 2159
					Vec2(x1, y + railH * 0.98), -- 2159
					0.7, -- 2159
					dark(shade * 0.8) -- 2159
				) -- 2159
				local gx = x0 + n * (7 + hash01(solid.x + i * 3.7 + y) * 10) -- 2161
				while gx < x1 - n * 5 do -- 2161
					if hash01(gx * 0.7 + i) > 0.55 then -- 2161
						draw:drawSegment( -- 2164
							Vec2(gx, y + railH * 0.2), -- 2164
							Vec2( -- 2164
								gx + n * (4 + hash01(gx) * 9), -- 2164
								y + railH * 0.24 -- 2164
							), -- 2164
							0.6, -- 2165
							dark(0.7, 0.7) -- 2165
						) -- 2165
					end -- 2165
					gx = gx + n * (16 + hash01(gx * 1.3) * 22) -- 2167
				end -- 2167
			end -- 2167
			i = i + 1 -- 2151
		end -- 2151
	end -- 2151
	do -- 2151
		local i = 0 -- 2173
		while i < posts do -- 2173
			local px = posts == 1 and left + width * 0.5 or left + width * i / (posts - 1) -- 2174
			local shade = 0.9 + hash01(solid.x * 0.11 + i * 2.3) * 0.18 -- 2175
			local leak = hash01(solid.x + i * 7.9) > 0.82 and 0.72 or 1 -- 2176
			local postTop = top + n * (4.2 + hash01(i * 5.1) * 1.6) -- 2177
			fillVGradRect( -- 2178
				draw, -- 2178
				px - postW * 0.5, -- 2178
				base, -- 2178
				postW, -- 2178
				postTop - base, -- 2178
				dark(shade * leak), -- 2179
				light(shade * leak) -- 2179
			) -- 2179
			draw:drawSegment( -- 2180
				Vec2(px - postW * 0.5, base), -- 2180
				Vec2(px - postW * 0.5, postTop), -- 2180
				0.7, -- 2180
				dark(0.65) -- 2180
			) -- 2180
			draw:drawSegment( -- 2181
				Vec2(px + postW * 0.5 - 0.5, base), -- 2181
				Vec2(px + postW * 0.5 - 0.5, postTop), -- 2181
				0.7, -- 2181
				rim(shade, 0.8) -- 2181
			) -- 2181
			draw:drawPolygon( -- 2183
				{ -- 2183
					Vec2(px - postW * 0.55, postTop), -- 2184
					Vec2(px + postW * 0.55, postTop), -- 2185
					Vec2(px + postW * 0.34, postTop + n * 2.2), -- 2186
					Vec2(px - postW * 0.34, postTop + n * 1.5) -- 2187
				}, -- 2187
				light(shade * 1.06) -- 2188
			) -- 2188
			draw:drawSegment( -- 2189
				Vec2(px - postW * 0.34, postTop + n * 1.5), -- 2189
				Vec2(px + postW * 0.34, postTop + n * 2.2), -- 2189
				0.7, -- 2190
				rim(shade, 0.7) -- 2190
			) -- 2190
			draw:drawRect( -- 2192
				Rect(px - postW * 0.78, base - n * 0.6, postW * 1.56, n * 2.4), -- 2192
				dark(0.66) -- 2192
			) -- 2192
			draw:drawSegment( -- 2193
				Vec2(px - postW * 0.78, base + n * 1.8), -- 2193
				Vec2(px + postW * 0.78, base + n * 1.8), -- 2193
				0.7, -- 2193
				rim(0.7, 0.55) -- 2193
			) -- 2193
			if hash01(i * 3.3 + solid.x) > 0.4 then -- 2193
				draw:drawEllipse( -- 2195
					Vec2(px + postW * 0.3, base + n * 0.8), -- 2195
					n * 2.4, -- 2195
					n * 1.1, -- 2195
					Color( -- 2196
						56, -- 2196
						72, -- 2196
						54, -- 2196
						math.floor(110 * opacity + 0.5) -- 2196
					) -- 2196
				) -- 2196
			end -- 2196
			draw:drawSegment( -- 2199
				Vec2(px - postW * 0.12, base + n * 3), -- 2199
				Vec2(px - postW * 0.18, postTop - n * 3), -- 2199
				0.6, -- 2200
				dark(0.62, 0.85) -- 2200
			) -- 2200
			i = i + 1 -- 2173
		end -- 2173
	end -- 2173
	draw:drawSegment( -- 2204
		Vec2(left, base), -- 2204
		Vec2(right, base), -- 2204
		1, -- 2204
		dark(0.55, 0.9) -- 2204
	) -- 2204
	if capH > 1 then -- 2204
		fillVGradRect( -- 2206
			draw, -- 2206
			left, -- 2206
			top, -- 2206
			width, -- 2206
			math.min(capH, n * 4), -- 2206
			light(0.9, 0.55), -- 2206
			light(1, 0.25) -- 2206
		) -- 2206
	end -- 2206
end -- 2121
function StageRenderer.prototype.drawCoverBlock(self, fgDraw, fgGlow, assets, x0, y0, sw, sh, s, p, theme) -- 2210
	if s.art == "fence" then -- 2210
		self:drawWoodFence( -- 2219
			fgDraw, -- 2219
			math.max(0.8, sh / 28), -- 2219
			s, -- 2219
			x0, -- 2219
			x0 + sw, -- 2219
			y0, -- 2219
			y0 + sh, -- 2219
			0, -- 2219
			1 -- 2219
		) -- 2219
		return -- 2220
	end -- 2220
	local slot = coverArt(s) -- 2222
	local natAR = slot == "cover_wood" and 2.52 or (slot == "cover_stone" and 2.29 or 1.52) -- 2223
	local cols = math.max( -- 2224
		1, -- 2224
		math.min( -- 2224
			8, -- 2224
			math.floor(s.w / math.max(1, s.h) / natAR + 0.5) -- 2224
		) -- 2224
	) -- 2224
	local tileW = sw / cols -- 2225
	local placed = false -- 2226
	do -- 2226
		local c = 0 -- 2227
		while c < cols do -- 2227
			local k = c == 0 and "cover_" .. tostring(s.x) or (("cover_" .. tostring(s.x)) .. "_") .. tostring(c) -- 2228
			if assets:tryPlace( -- 2228
				slot, -- 2229
				k, -- 2229
				x0 + (c + 0.5) * tileW, -- 2229
				y0, -- 2229
				tileW + 0.5, -- 2229
				sh, -- 2229
				{layer = 1} -- 2229
			) then -- 2229
				placed = true -- 2230
			end -- 2230
			c = c + 1 -- 2227
		end -- 2227
	end -- 2227
	if not placed then -- 2227
		fillVGradRect( -- 2234
			fgDraw, -- 2234
			x0, -- 2234
			y0, -- 2234
			sw, -- 2234
			sh, -- 2234
			toColor(PALETTE.steelDark), -- 2234
			toColor(PALETTE.steelMid) -- 2234
		) -- 2234
		fgDraw:drawSegment( -- 2235
			Vec2(x0, y0 + sh), -- 2235
			Vec2(x0 + sw, y0 + sh), -- 2235
			1.4, -- 2235
			toColor(theme.groundRim) -- 2235
		) -- 2235
	end -- 2235
	if not p.childMode and (p.coverHug or p.coverNear) then -- 2235
		local plx = p.player.x -- 2240
		local nearLeft = math.abs(plx - s.x) < 42 -- 2241
		local nearRight = math.abs(plx - (s.x + s.w)) < 42 -- 2242
		if nearLeft or nearRight then -- 2242
			local edgeX = nearLeft and x0 - 1.5 or x0 + sw + 1.5 -- 2244
			local isWood = slot == "cover_wood" -- 2245
			local col = p.coverHug and (isWood and PALETTE.amberCore or PALETTE.moonPale) or PALETTE.silkDim -- 2246
			fgDraw:drawSegment( -- 2247
				Vec2(edgeX, y0 + 4), -- 2247
				Vec2(edgeX, y0 + sh + 2), -- 2247
				p.coverHug and 2 or 1.2, -- 2247
				toColor(col, p.coverHug and 205 or 120) -- 2247
			) -- 2247
		end -- 2247
	end -- 2247
end -- 2210
function StageRenderer.prototype.drawRedCartPixel(self, draw, x0, y0, sw, sh, cam) -- 2256
	local bodyH = math.max(6, sh * 0.62) -- 2259
	local bodyY = y0 + sh - bodyH -- 2260
	draw:drawRect( -- 2261
		Rect(x0, bodyY, sw, bodyH), -- 2261
		Color(92, 70, 52, 248), -- 2261
		1, -- 2261
		Color(150, 118, 86, 215) -- 2261
	) -- 2261
	draw:drawRect( -- 2262
		Rect( -- 2262
			x0 - cam:len(3), -- 2262
			bodyY + cam:len(1), -- 2262
			sw + cam:len(8), -- 2262
			bodyH * 0.92 -- 2262
		), -- 2262
		toColor(PALETTE.clothRed), -- 2263
		1, -- 2263
		toColor(PALETTE.clothRedHighlight) -- 2263
	) -- 2263
	draw:drawRect( -- 2264
		Rect(x0 + sw * 0.16, bodyY + bodyH * 0.36, sw * 0.24, bodyH * 0.32), -- 2264
		Color(214, 206, 188, 215) -- 2265
	) -- 2265
	draw:drawRect( -- 2266
		Rect(x0 + sw * 0.58, bodyY + bodyH * 0.52, sw * 0.18, bodyH * 0.22), -- 2266
		Color(196, 188, 172, 200) -- 2267
	) -- 2267
	draw:drawSegment( -- 2268
		Vec2( -- 2268
			x0 + sw - cam:len(2), -- 2268
			bodyY + bodyH * 0.72 -- 2268
		), -- 2268
		Vec2( -- 2269
			x0 + sw + cam:len(26), -- 2269
			bodyY + bodyH * 1.36 -- 2269
		), -- 2269
		math.max( -- 2270
			2, -- 2270
			cam:len(2.6) -- 2270
		), -- 2270
		Color(126, 98, 68, 240) -- 2270
	) -- 2270
	draw:drawEllipse( -- 2271
		Vec2( -- 2271
			x0 + sw * 0.26, -- 2271
			y0 + sh - cam:len(1) -- 2271
		), -- 2271
		cam:len(5.2), -- 2271
		cam:len(5.2), -- 2271
		Color(40, 34, 30, 235) -- 2272
	) -- 2272
	draw:drawEllipse( -- 2273
		Vec2( -- 2273
			x0 + sw * 0.26, -- 2273
			y0 + sh - cam:len(1) -- 2273
		), -- 2273
		cam:len(2.1), -- 2273
		cam:len(2.1), -- 2273
		Color(150, 126, 92, 220) -- 2274
	) -- 2274
end -- 2256
function StageRenderer.prototype.drawWinch(self, draw, assets, x0, y0, sw, sh, p, layer) -- 2277
	if layer == nil then -- 2277
		layer = 2 -- 2282
	end -- 2282
	local cx = x0 + sw * 0.5 -- 2284
	local cy = y0 + sh * 0.55 -- 2285
	local ropeWidth = math.max(1, sw * 0.023) -- 2286
	local ropeTop = Vec2(cx + sw * 0.16, y0 + sh * 2.45) -- 2287
	local drum = Vec2(cx + sw * 0.12, cy + sh * 0.18) -- 2288
	local slack = p.phase == "gate-idle" and sw * 0.09 or 0 -- 2289
	local bend = Vec2((drum.x + ropeTop.x) * 0.5 + slack, (drum.y + ropeTop.y) * 0.5) -- 2290
	draw:drawEllipse( -- 2291
		Vec2(cx, y0), -- 2291
		sw * 0.53, -- 2291
		sh * 0.07, -- 2291
		Color(10, 8, 9, 150) -- 2291
	) -- 2291
	draw:drawSegment( -- 2292
		drum, -- 2292
		bend, -- 2292
		ropeWidth, -- 2292
		Color(111, 86, 57, 239) -- 2292
	) -- 2292
	draw:drawSegment( -- 2293
		bend, -- 2293
		ropeTop, -- 2293
		ropeWidth, -- 2293
		Color(111, 86, 57, 239) -- 2293
	) -- 2293
	if assets:tryPlace( -- 2293
		"prop_winch", -- 2294
		"gate_winch", -- 2294
		cx, -- 2294
		y0 + sh * 0.5, -- 2294
		sw, -- 2294
		sh, -- 2294
		{layer = layer} -- 2294
	) then -- 2294
		return -- 2295
	end -- 2295
	local timber = Color(75, 51, 34, 255) -- 2297
	draw:drawSegment( -- 2298
		Vec2(x0 + sw * 0.15, y0 + sh * 0.07), -- 2298
		Vec2(cx, y0 + sh * 0.86), -- 2298
		sw * 0.06, -- 2298
		timber -- 2298
	) -- 2298
	draw:drawSegment( -- 2299
		Vec2(x0 + sw * 0.85, y0 + sh * 0.07), -- 2299
		Vec2(cx, y0 + sh * 0.86), -- 2299
		sw * 0.06, -- 2299
		timber -- 2299
	) -- 2299
	draw:drawRect( -- 2300
		Rect(x0, y0, sw, sh * 0.12), -- 2300
		timber -- 2300
	) -- 2300
	local radius = math.min(sw, sh) * 0.21 -- 2301
	draw:drawCircle( -- 2302
		Vec2(cx, cy), -- 2302
		radius, -- 2302
		Color(48, 41, 37, 255) -- 2302
	) -- 2302
	do -- 2302
		local i = -2 -- 2303
		while i <= 2 do -- 2303
			local x = cx + i * radius * 0.28 -- 2304
			draw:drawSegment( -- 2305
				Vec2(x, cy - radius * 0.62), -- 2305
				Vec2(x, cy + radius * 0.62), -- 2305
				ropeWidth, -- 2305
				Color(135, 103, 68, 240) -- 2306
			) -- 2306
			i = i + 1 -- 2303
		end -- 2303
	end -- 2303
end -- 2277
function StageRenderer.prototype.drawGateShutter(self, fgDraw, fgGlow, assets, p, cam, time) -- 2310
	local ____temp_15 -- 2318
	if p.room.story ~= nil then -- 2318
		____temp_15 = p.room.story.gate -- 2318
	else -- 2318
		____temp_15 = nil -- 2318
	end -- 2318
	local g = ____temp_15 -- 2318
	if g == nil then -- 2318
		return -- 2320
	end -- 2320
	local closeFrac = 0.08 -- 2323
	if p.phase == "gate-hold" then -- 2323
		closeFrac = 0.08 + 0.36 * math.min( -- 2325
			1, -- 2325
			p.gateTick / math.max(1, g.holdTicks) -- 2325
		) -- 2325
	elseif p.phase == "gate-send" then -- 2325
		closeFrac = 0.44 -- 2327
	elseif p.phase == "gate-count" then -- 2327
		closeFrac = 0.44 + 0.56 * math.min(1, p.countTick / 360) -- 2329
	elseif p.phase == "gate-walk" or p.phase == "gate-wait" or p.phase == "gate-hand" then -- 2329
		closeFrac = 1 -- 2331
	end -- 2331
	local gx0 = cam:sx(848) -- 2333
	local gx1 = cam:sx(1032) -- 2334
	local topY = cam:sy(160) -- 2335
	local botY = cam:sy(160 * (1 - closeFrac)) -- 2336
	local shutterW = gx1 - gx0 -- 2337
	local shutterH = topY - botY -- 2338
	if shutterH > 2 then -- 2338
		fillVGradRect( -- 2340
			fgDraw, -- 2340
			gx0, -- 2340
			botY, -- 2340
			shutterW, -- 2340
			shutterH, -- 2340
			toColor(PALETTE.steelDark), -- 2340
			toColor(PALETTE.steelMid) -- 2340
		) -- 2340
		local rows = math.max( -- 2342
			1, -- 2342
			math.min( -- 2342
				6, -- 2342
				math.ceil(shutterH / math.max(18, shutterW / 2.6)) -- 2342
			) -- 2342
		) -- 2342
		local rowH = shutterH / rows -- 2343
		do -- 2343
			local r = 0 -- 2344
			while r < rows do -- 2344
				assets:tryPlace( -- 2345
					"cover_wood", -- 2345
					"gate_shutter_" .. tostring(r), -- 2345
					(gx0 + gx1) * 0.5, -- 2345
					botY + r * rowH, -- 2345
					shutterW, -- 2346
					rowH + 0.5, -- 2346
					{layer = 6} -- 2346
				) -- 2346
				r = r + 1 -- 2344
			end -- 2344
		end -- 2344
	end -- 2344
	if closeFrac < 0.98 then -- 2344
		local gapH = math.max( -- 2351
			8, -- 2351
			botY - cam:sy(0) -- 2351
		) -- 2351
		local pulse = 0.8 + 0.2 * math.sin(time * 2.5) -- 2352
		fillVGradRect( -- 2353
			fgGlow, -- 2353
			gx0, -- 2353
			cam:sy(0), -- 2353
			gx1 - gx0, -- 2353
			gapH, -- 2353
			Color( -- 2353
				140, -- 2353
				210, -- 2353
				255, -- 2353
				math.floor(52 * pulse + 0.5) -- 2353
			), -- 2353
			Color(80, 160, 230, 0) -- 2353
		) -- 2353
	end -- 2353
end -- 2310
function StageRenderer.prototype.drawTowerStructure(self, fgDraw, fgGlow, assets, x0, y0, sw, sh, s, p, cam, time) -- 2357
	fillVGradRect( -- 2364
		fgDraw, -- 2364
		x0, -- 2364
		y0, -- 2364
		sw, -- 2364
		sh, -- 2364
		Color(15, 21, 34, 255), -- 2364
		Color(32, 44, 66, 255) -- 2364
	) -- 2364
	fgDraw:drawRect( -- 2365
		Rect(x0, y0, sw, sh), -- 2365
		Color(0, 0, 0, 0), -- 2365
		1.4, -- 2365
		toColor(PALETTE.rimSilver, 165) -- 2365
	) -- 2365
	if (string.find(s.label, "塔身", nil, true) or 0) - 1 >= 0 then -- 2365
		self:tileMasonry( -- 2368
			assets, -- 2368
			s, -- 2368
			x0, -- 2368
			y0, -- 2368
			sw, -- 2368
			sh -- 2368
		) -- 2368
		local ribs = 4 -- 2370
		local r = 1 -- 2371
		do -- 2371
			r = 1 -- 2372
			while r < ribs do -- 2372
				local rx = x0 + sw * r / ribs -- 2373
				fgDraw:drawSegment( -- 2374
					Vec2(rx, y0), -- 2374
					Vec2(rx, y0 + sh), -- 2374
					2, -- 2374
					Color(10, 15, 24, 210) -- 2374
				) -- 2374
				fgDraw:drawSegment( -- 2375
					Vec2(rx + 2, y0), -- 2375
					Vec2(rx + 2, y0 + sh), -- 2375
					1, -- 2375
					Color(68, 86, 114, 130) -- 2375
				) -- 2375
				r = r + 1 -- 2372
			end -- 2372
		end -- 2372
		local bands = 4 -- 2378
		local b = 1 -- 2379
		do -- 2379
			b = 1 -- 2380
			while b < bands do -- 2380
				local by = y0 + sh * b / bands -- 2381
				fgDraw:drawSegment( -- 2382
					Vec2(x0 + 4, by), -- 2382
					Vec2(x0 + sw - 4, by), -- 2382
					1.2, -- 2382
					Color(52, 68, 92, 135) -- 2382
				) -- 2382
				b = b + 1 -- 2380
			end -- 2380
		end -- 2380
		local slitX = s.x < 400 and x0 + sw * 0.62 or x0 + sw * 0.34 -- 2385
		local slitY = y0 + sh * 0.56 -- 2386
		local slitH = sh * 0.22 -- 2387
		fgDraw:drawRect( -- 2388
			Rect(slitX - 5, slitY, 10, slitH), -- 2388
			Color(8, 12, 20, 245), -- 2388
			1.2, -- 2388
			toColor(PALETTE.amberDim, 190) -- 2388
		) -- 2388
		fgGlow:drawRect( -- 2389
			Rect(slitX - 2, slitY + 4, 4, slitH - 8), -- 2389
			toColor(PALETTE.amber, 190) -- 2389
		) -- 2389
		fillRadialGlow( -- 2390
			fgGlow, -- 2390
			slitX, -- 2390
			slitY + slitH * 0.5, -- 2390
			44, -- 2390
			slitH * 0.7, -- 2390
			Color(255, 206, 128, 52), -- 2390
			Color(255, 180, 86, 0), -- 2390
			14 -- 2390
		) -- 2390
	end -- 2390
	if (string.find(s.label, "门楣", nil, true) or 0) - 1 >= 0 then -- 2390
		local opened = p.towerDoorOpen or p.phase == "tower-enter" or p.phase == "tower-desk" or p.phase == "tower-given" or p.phase == "tower-end" -- 2395
		local cx = x0 + sw * 0.5 -- 2400
		local lampY = y0 - 8 -- 2401
		local doorHeight = y0 - math.max(0, y0 - sh * 3.8) -- 2402
		if not opened then -- 2402
			assets:tryPlace( -- 2404
				"prop_tower_door", -- 2404
				"tower_door", -- 2404
				cx, -- 2404
				y0 - doorHeight, -- 2404
				sw, -- 2404
				doorHeight, -- 2404
				{layer = 2} -- 2404
			) -- 2404
		end -- 2404
		assets:tryPlace( -- 2406
			"prop_lantern", -- 2406
			"tower_lantern", -- 2406
			cx + sw * 0.43, -- 2406
			lampY - sh * 0.36, -- 2406
			sw * 0.17, -- 2407
			sh * 0.84, -- 2407
			{layer = 3} -- 2407
		) -- 2407
		local pulse = 0.85 + 0.15 * math.sin(time * 3) -- 2408
		local alpha = opened and 58 or 42 -- 2409
		fgDraw:drawSegment( -- 2411
			Vec2(x0 + 4, y0), -- 2411
			Vec2(x0 + 4, y0 - sh * 3.8), -- 2411
			4, -- 2411
			Color(42, 52, 70, 255) -- 2411
		) -- 2411
		fgDraw:drawSegment( -- 2412
			Vec2(x0 + sw - 4, y0), -- 2412
			Vec2(x0 + sw - 4, y0 - sh * 3.8), -- 2412
			4, -- 2412
			Color(42, 52, 70, 255) -- 2412
		) -- 2412
		fgDraw:drawSegment( -- 2413
			Vec2(x0, y0), -- 2413
			Vec2(x0 + sw, y0), -- 2413
			2.5, -- 2413
			toColor(PALETTE.amber, 210) -- 2413
		) -- 2413
		fillVGradRect( -- 2415
			fgGlow, -- 2416
			x0 + 6, -- 2417
			y0 - sh * 3.8, -- 2418
			sw - 12, -- 2419
			sh * 3.8, -- 2420
			Color( -- 2421
				246, -- 2421
				196, -- 2421
				118, -- 2421
				math.floor((opened and alpha or alpha * 0.35) * pulse + 0.5) -- 2421
			), -- 2421
			Color(246, 206, 142, opened and 74 or 38) -- 2422
		) -- 2422
		fillRadialGlow( -- 2424
			fgGlow, -- 2424
			cx, -- 2424
			lampY, -- 2424
			opened and 78 or 54, -- 2424
			opened and 72 or 52, -- 2424
			Color( -- 2424
				252, -- 2424
				218, -- 2424
				152, -- 2424
				math.floor(92 * pulse + 0.5) -- 2424
			), -- 2424
			Color(255, 180, 86, 0), -- 2424
			18 -- 2424
		) -- 2424
		fgDraw:drawCircle( -- 2425
			Vec2(cx, lampY), -- 2425
			4.5, -- 2425
			toColor(PALETTE.amberCore) -- 2425
		) -- 2425
		if opened then -- 2425
			local deskCx = cam:sx(p.ox + 605) -- 2429
			local groundY = cam:sy(0) -- 2430
			local deskW = cam:len(84) -- 2431
			local deskH = cam:len(34) -- 2432
			local deskTop = groundY + deskH -- 2433
			local writing = p.deskHold >= 24 or p.towerHanded -- 2434
			fillRadialGlow( -- 2436
				fgGlow, -- 2436
				deskCx, -- 2436
				deskTop + cam:len(26), -- 2436
				cam:len(96), -- 2436
				cam:len(74), -- 2436
				Color( -- 2437
					255, -- 2437
					198, -- 2437
					114, -- 2437
					math.floor(52 * pulse + 0.5) -- 2437
				), -- 2437
				Color(255, 168, 72, 0), -- 2437
				16 -- 2437
			) -- 2437
			local guardX = deskCx + cam:len(26) -- 2439
			local guardClip = writing and "assets/art/actors_extra.clip|tower_guard_write" or "assets/art/actors_extra.clip|tower_guard_lantern" -- 2440
			if not assets:tryPlacePath( -- 2440
				guardClip, -- 2443
				"tower_guard_npc", -- 2443
				guardX, -- 2443
				groundY, -- 2443
				cam:len(54), -- 2443
				cam:len(84), -- 2443
				{ -- 2443
					anchorX = 0.44, -- 2444
					anchorY = 0, -- 2445
					preserveAspect = true, -- 2446
					facing = -1, -- 2447
					opacity = 0.96, -- 2448
					layer = 3 -- 2449
				} -- 2449
			) then -- 2449
				fgDraw:drawRect( -- 2451
					Rect( -- 2451
						guardX - cam:len(11), -- 2451
						groundY, -- 2451
						cam:len(22), -- 2451
						cam:len(68) -- 2451
					), -- 2451
					Color(34, 42, 54, 240) -- 2451
				) -- 2451
				fgDraw:drawCircle( -- 2452
					Vec2( -- 2452
						guardX, -- 2452
						groundY + cam:len(76) -- 2452
					), -- 2452
					cam:len(9.5), -- 2452
					Color(42, 50, 62, 245) -- 2452
				) -- 2452
			end -- 2452
			if not assets:tryPlace( -- 2452
				"prop_table", -- 2455
				"tower_guard_desk", -- 2455
				deskCx, -- 2455
				groundY, -- 2455
				deskW * 1.06, -- 2455
				deskH * 1.04, -- 2455
				{ -- 2455
					color = Color(214, 188, 158, 255), -- 2456
					opacity = 0.98, -- 2457
					layer = 4 -- 2458
				} -- 2458
			) then -- 2458
				fgDraw:drawRect( -- 2460
					Rect( -- 2460
						deskCx - deskW * 0.5, -- 2460
						groundY, -- 2460
						cam:len(6), -- 2460
						deskH -- 2460
					), -- 2460
					Color(78, 52, 34, 255) -- 2460
				) -- 2460
				fgDraw:drawRect( -- 2461
					Rect( -- 2461
						deskCx + deskW * 0.5 - cam:len(6), -- 2461
						groundY, -- 2461
						cam:len(6), -- 2461
						deskH -- 2461
					), -- 2461
					Color(78, 52, 34, 255) -- 2461
				) -- 2461
				fgDraw:drawRect( -- 2462
					Rect( -- 2462
						deskCx - deskW * 0.52, -- 2462
						deskTop - cam:len(6), -- 2462
						deskW * 1.04, -- 2462
						cam:len(8) -- 2462
					), -- 2462
					Color(108, 74, 46, 255), -- 2462
					1, -- 2462
					Color(148, 108, 68, 220) -- 2462
				) -- 2462
			end -- 2462
			fgDraw:drawRect( -- 2465
				Rect( -- 2465
					deskCx + cam:len(4), -- 2465
					deskTop + cam:len(1), -- 2465
					cam:len(22), -- 2465
					cam:len(4.5) -- 2465
				), -- 2465
				Color(232, 222, 198, 245) -- 2465
			) -- 2465
			if writing then -- 2465
				assets:tryPlace( -- 2467
					"prop_lantern", -- 2467
					"tower_desk_lamp", -- 2467
					deskCx + cam:len(34), -- 2467
					deskTop + cam:len(10), -- 2467
					cam:len(14), -- 2467
					cam:len(20), -- 2467
					{layer = 5} -- 2467
				) -- 2467
				fillRadialGlow( -- 2468
					fgGlow, -- 2468
					deskCx + cam:len(34), -- 2468
					deskTop + cam:len(12), -- 2468
					cam:len(24), -- 2468
					cam:len(22), -- 2468
					Color( -- 2468
						255, -- 2468
						214, -- 2468
						134, -- 2468
						math.floor(88 * pulse + 0.5) -- 2468
					), -- 2468
					Color(255, 180, 86, 0), -- 2468
					12 -- 2468
				) -- 2468
			else -- 2468
				fillRadialGlow( -- 2470
					fgGlow, -- 2470
					deskCx + cam:len(3), -- 2470
					deskTop + cam:len(18), -- 2470
					cam:len(30), -- 2470
					cam:len(28), -- 2470
					Color( -- 2470
						255, -- 2470
						214, -- 2470
						134, -- 2470
						math.floor(78 * pulse + 0.5) -- 2470
					), -- 2470
					Color(255, 180, 86, 0), -- 2470
					12 -- 2470
				) -- 2470
			end -- 2470
			if p.deskHold >= 12 or p.towerHanded then -- 2470
				if not assets:tryPlacePath( -- 2470
					"assets/art/cutscene_cuff_rig.clip|needle_pouch_compass", -- 2474
					"tower_desk_pouch", -- 2474
					deskCx - cam:len(22), -- 2474
					deskTop + cam:len(8), -- 2474
					cam:len(18), -- 2474
					cam:len(18), -- 2474
					{anchorX = 0.5, anchorY = 0.5, smooth = true, layer = 5} -- 2474
				) then -- 2474
					fgDraw:drawRect( -- 2480
						Rect( -- 2480
							deskCx - cam:len(28), -- 2480
							deskTop + cam:len(2), -- 2480
							cam:len(14), -- 2480
							cam:len(6) -- 2480
						), -- 2480
						Color(156, 62, 48, 245) -- 2480
					) -- 2480
				end -- 2480
			end -- 2480
			if writing then -- 2480
				fgDraw:drawRect( -- 2484
					Rect( -- 2484
						deskCx - cam:len(6), -- 2484
						deskTop + cam:len(2), -- 2484
						cam:len(10), -- 2484
						cam:len(3) -- 2484
					), -- 2484
					Color(236, 228, 206, 240) -- 2484
				) -- 2484
			end -- 2484
		end -- 2484
	end -- 2484
end -- 2357
function StageRenderer.prototype.drawGrassCluster(self, fgDraw, fgGlow, x0, y0, sw, sh, playerX, centerWorldX, time) -- 2490
	local blades = math.max( -- 2497
		12, -- 2497
		math.floor(sw / 8) -- 2497
	) -- 2497
	local nearPlayer = math.abs(playerX - centerWorldX) < 62 -- 2498
	local k = 0 -- 2499
	do -- 2499
		k = 0 -- 2500
		while k < blades do -- 2500
			local t = (k + 0.5) / blades -- 2501
			local bx = x0 + sw * t -- 2502
			local hRatio = 0.78 + 0.52 * hash01(k * 17.3 + x0 * 0.01) -- 2503
			local bh = sh * hRatio * 1.95 -- 2504
			local sway = math.sin(time * 2.1 + k * 0.8) * 6 + (nearPlayer and (t < 0.5 and -9 or 9) or 0) -- 2505
			local col = k & 1 == 0 and Color(20, 58, 54, 235) or Color(34, 88, 76, 240) -- 2506
			fgDraw:drawPolygon( -- 2507
				{ -- 2507
					Vec2(bx - 7, y0), -- 2508
					Vec2(bx + 7, y0), -- 2509
					Vec2(bx + sway, y0 + bh) -- 2510
				}, -- 2510
				col -- 2511
			) -- 2511
			k = k + 1 -- 2500
		end -- 2500
	end -- 2500
	if nearPlayer then -- 2500
		fgGlow:drawSegment( -- 2514
			Vec2(x0, y0 + 2), -- 2514
			Vec2(x0 + sw, y0 + 2), -- 2514
			2, -- 2514
			toColor(PALETTE.emerald, 145) -- 2514
		) -- 2514
	end -- 2514
end -- 2490
function StageRenderer.prototype.drawArch(self, draw, assets, p, cam) -- 2518
	local a = p.room.arch -- 2524
	if p.room.key ~= "outside" or a.h <= 0 or a.x1 <= a.x0 then -- 2524
		return -- 2526
	end -- 2526
	local x0 = cam:sx(a.x0) -- 2528
	local x1 = cam:sx(a.x1) -- 2529
	local y0 = cam:sy(a.y) -- 2530
	local y1 = cam:sy(a.y + a.h) -- 2531
	local cx = (x0 + x1) * 0.5 -- 2532
	local aw = x1 - x0 -- 2533
	local ah = y1 - y0 -- 2534
	draw:drawRect( -- 2535
		Rect( -- 2535
			x0, -- 2535
			y0, -- 2535
			aw, -- 2535
			ah + cam:len(8) -- 2535
		), -- 2535
		Color(13, 15, 20, 242) -- 2535
	) -- 2535
	if not assets:tryPlace( -- 2535
		"fe_outside_arch", -- 2536
		"outside_arch_vault", -- 2536
		cx, -- 2536
		y0, -- 2536
		aw + cam:len(24), -- 2536
		ah + cam:len(22), -- 2536
		{layer = 2} -- 2536
	) then -- 2536
		draw:drawRect( -- 2537
			Rect( -- 2537
				x0 - cam:len(7), -- 2537
				y0, -- 2537
				cam:len(7), -- 2537
				ah -- 2537
			), -- 2537
			Color(62, 63, 67, 255) -- 2537
		) -- 2537
		draw:drawRect( -- 2538
			Rect( -- 2538
				x1, -- 2538
				y0, -- 2538
				cam:len(7), -- 2538
				ah -- 2538
			), -- 2538
			Color(72, 72, 74, 255) -- 2538
		) -- 2538
	end -- 2538
	if not p.cartDocked then -- 2538
		local bx0 = cam:sx(math.max(a.x0 + 4, p.cartAxle - 18)) -- 2542
		local bx1 = cam:sx(math.min(a.x1 - 4, p.cartAxle + 18)) -- 2543
		if bx1 > bx0 + 4 then -- 2543
			local deckY = cam:sy(p.room.cart.baseY) -- 2545
			assets:tryPlace( -- 2546
				"fe_pillar_wood", -- 2546
				"outside_arch_bolt", -- 2546
				(bx0 + bx1) * 0.5, -- 2546
				y0 + 2, -- 2546
				bx1 - bx0, -- 2546
				ah - 2, -- 2546
				{layer = 3} -- 2546
			) -- 2546
			draw:drawSegment( -- 2547
				Vec2((bx0 + bx1) * 0.5, y1), -- 2547
				Vec2((bx0 + bx1) * 0.5, deckY), -- 2547
				2.4, -- 2547
				Color(96, 102, 110, 220) -- 2547
			) -- 2547
		end -- 2547
	end -- 2547
end -- 2518
return ____exports -- 2518