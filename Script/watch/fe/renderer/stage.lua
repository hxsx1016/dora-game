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
	self:drawSolids( -- 304
		fgDraw, -- 304
		fgGlow, -- 304
		assets, -- 304
		p, -- 304
		cam, -- 304
		theme, -- 304
		time, -- 304
		occlusion, -- 304
		fadeDt -- 304
	) -- 304
	if p.room.key == "s3-archway" then -- 304
		self:drawArchwayAlley( -- 306
			fgDraw, -- 306
			fgGlow, -- 306
			p, -- 306
			cam, -- 306
			time -- 306
		) -- 306
	end -- 306
	if p.room.key == "s2-drygoods" then -- 306
		self:drawDrygoodsWindow( -- 309
			fgDraw, -- 309
			assets, -- 309
			p, -- 309
			cam, -- 309
			occlusion, -- 309
			fadeDt -- 309
		) -- 309
	end -- 309
	if p.room.key == "gate" then -- 309
		self:drawGateShutter( -- 312
			fgDraw, -- 312
			fgGlow, -- 312
			assets, -- 312
			p, -- 312
			cam, -- 312
			time -- 312
		) -- 312
	end -- 312
	self:drawArch(fgDraw, assets, p, cam) -- 314
end -- 291
function StageRenderer.prototype.drawForegroundFraming(self, fgDraw, w, h, _p, _cam) -- 318
	fillVGradRect( -- 326
		fgDraw, -- 326
		0, -- 326
		h - h * 0.15, -- 326
		w, -- 326
		h * 0.15, -- 326
		Color(4, 6, 12, 0), -- 326
		Color(4, 6, 12, 126) -- 326
	) -- 326
	fillVGradRect( -- 327
		fgDraw, -- 327
		0, -- 327
		0, -- 327
		w, -- 327
		h * 0.12, -- 327
		Color(4, 6, 12, 165), -- 327
		Color(4, 6, 12, 0) -- 327
	) -- 327
end -- 318
function StageRenderer.prototype.drawFarMingTown(self, bgDraw, w, h, cam, theme, seed) -- 331
	local baseY = cam.groundScreenY - 8 -- 339
	local shift = -cam.x * 0.2 * cam.ppu -- 340
	local colW = 112 -- 341
	local first = math.floor((-shift - colW) / colW) -- 342
	local count = math.ceil(w / colW) + 3 -- 343
	local i = 0 -- 344
	do -- 344
		i = 0 -- 345
		while i < count do -- 345
			local idx = first + i -- 346
			local r1 = hash01(seed + idx * 13.7) -- 347
			local r2 = hash01(seed + idx * 29.3) -- 348
			local x = idx * colW + shift -- 349
			local bw = colW * (0.72 + r1 * 0.42) -- 350
			local bh = h * (0.14 + r2 * 0.24) -- 351
			local ridgeH = 14 + r1 * 18 -- 352
			bgDraw:drawPolygon( -- 353
				{ -- 353
					Vec2(x, baseY), -- 354
					Vec2(x + bw, baseY), -- 355
					Vec2(x + bw, baseY + bh), -- 356
					Vec2(x + bw * 0.5, baseY + bh + ridgeH), -- 357
					Vec2(x, baseY + bh) -- 358
				}, -- 358
				toColor(theme.farBuilding) -- 359
			) -- 359
			i = i + 1 -- 345
		end -- 345
	end -- 345
end -- 331
function StageRenderer.prototype.drawFarForest(self, bgDraw, w, h, cam, theme, seed) -- 363
	local baseY = cam.groundScreenY - 8 -- 371
	local shift = -cam.x * 0.22 * cam.ppu -- 372
	local step = 76 -- 373
	local first = math.floor((-shift - step) / step) -- 374
	local count = math.ceil(w / step) + 4 -- 375
	local i = 0 -- 376
	do -- 376
		i = 0 -- 377
		while i < count do -- 377
			local idx = first + i -- 378
			local r1 = hash01(seed + idx * 11.3) -- 379
			local r2 = hash01(seed + idx * 23.9) -- 380
			local cx = idx * step + shift -- 381
			local tw = 34 + r1 * 38 -- 382
			local th = h * (0.24 + r2 * 0.34) -- 383
			bgDraw:drawPolygon( -- 384
				{ -- 384
					Vec2(cx - tw, baseY), -- 385
					Vec2(cx + tw, baseY), -- 386
					Vec2(cx, baseY + th) -- 387
				}, -- 387
				toColor(theme.farBuilding) -- 388
			) -- 388
			bgDraw:drawPolygon( -- 389
				{ -- 389
					Vec2(cx - tw * 0.72, baseY + th * 0.32), -- 390
					Vec2(cx + tw * 0.72, baseY + th * 0.32), -- 391
					Vec2(cx, baseY + th * 1.12) -- 392
				}, -- 392
				toColor(theme.farBuilding) -- 393
			) -- 393
			i = i + 1 -- 377
		end -- 377
	end -- 377
end -- 363
function StageRenderer.prototype.drawMidForest(self, bgDraw, bgGlow, w, h, cam, theme, time, seed) -- 397
	local baseY = cam.groundScreenY - 4 -- 407
	local shift = -cam.x * 0.52 * cam.ppu -- 408
	local span = 156 -- 409
	local first = math.floor((-shift - span) / span) -- 410
	local count = math.ceil(w / span) + 3 -- 411
	local col = toColor(theme.midBuilding) -- 412
	local i = 0 -- 414
	do -- 414
		i = 0 -- 415
		while i < count do -- 415
			local idx = first + i -- 416
			local r = hash01(seed + idx * 19.7) -- 417
			local x = idx * span + shift -- 418
			local trunkW = 14 + r * 14 -- 419
			local sway = math.sin(time * 0.9 + idx) * 4 -- 420
			bgDraw:drawPolygon( -- 421
				{ -- 421
					Vec2(x - trunkW * 0.5, baseY), -- 422
					Vec2(x + trunkW * 0.5, baseY), -- 423
					Vec2(x + trunkW * 0.25 + sway, h), -- 424
					Vec2(x - trunkW * 0.3 + sway, h) -- 425
				}, -- 425
				col -- 426
			) -- 426
			if idx % 3 == 0 then -- 426
				bgGlow:drawVertices({ -- 429
					{ -- 430
						Vec2(x + 40, h), -- 430
						Color(110, 232, 200, 26) -- 430
					}, -- 430
					{ -- 431
						Vec2(x + 115, h), -- 431
						Color(110, 232, 200, 0) -- 431
					}, -- 431
					{ -- 432
						Vec2(x - 60, baseY), -- 432
						Color(110, 232, 200, 0) -- 432
					} -- 432
				}) -- 432
			end -- 432
			i = i + 1 -- 415
		end -- 415
	end -- 415
end -- 397
function StageRenderer.prototype.drawDistantNorthTower(self, bgDraw, bgGlow, w, h, cam, p, time) -- 438
	local scale = 0.55 -- 448
	if p.room.key == "village" then -- 448
		scale = 0.72 -- 450
	elseif p.room.key == "forest" then -- 450
		scale = 0.92 -- 452
	elseif p.room.key == "tower" then -- 452
		scale = 1.15 -- 454
	end -- 454
	local tx = w * 0.84 - (cam.x - p.room.minX) * 0.04 -- 456
	local baseY = cam.groundScreenY - 8 -- 457
	local towerH = h * 0.42 * scale -- 458
	local bw = 20 * scale -- 459
	bgDraw:drawPolygon( -- 460
		{ -- 460
			Vec2(tx - bw, baseY), -- 461
			Vec2(tx + bw, baseY), -- 462
			Vec2(tx + bw * 0.45, baseY + towerH), -- 463
			Vec2(tx - bw * 0.45, baseY + towerH) -- 464
		}, -- 464
		Color(14, 24, 38, 240) -- 465
	) -- 465
	bgDraw:drawSegment( -- 466
		Vec2(tx, baseY + towerH), -- 466
		Vec2(tx, baseY + towerH + 28 * scale), -- 466
		1.8, -- 466
		Color(180, 210, 238, 200) -- 466
	) -- 466
	local topY = baseY + towerH + 24 * scale -- 468
	local pulse = 0.78 + 0.22 * math.sin(time * 2.2) -- 469
	fillRadialGlow( -- 470
		bgGlow, -- 470
		tx, -- 470
		topY, -- 470
		56 * scale * pulse, -- 470
		56 * scale * pulse, -- 470
		Color(255, 224, 152, 118), -- 470
		Color(255, 190, 96, 0), -- 470
		18 -- 470
	) -- 470
	bgGlow:drawDot( -- 471
		Vec2(tx, topY), -- 471
		3.6 * scale, -- 471
		Color(255, 246, 220, 255) -- 471
	) -- 471
end -- 438
function StageRenderer.prototype.drawFloors(self, fgDraw, assets, p, cam, theme) -- 474
	local grass = p.room.key == "forest" or p.room.key == "outside" -- 481
	do -- 481
		local i = 0 -- 482
		while i < #p.room.floors do -- 482
			local floor = p.room.floors[i + 1] -- 483
			local left = cam:sx(floor.x0) -- 484
			local right = cam:sx(floor.x1) -- 485
			local isMain = floor.y <= 0.1 -- 486
			local ____isMain_0 -- 487
			if isMain then -- 487
				____isMain_0 = p.room.depth -- 487
			else -- 487
				____isMain_0 = nil -- 487
			end -- 487
			local road = ____isMain_0 -- 487
			local top = cam:sy(floor.y, road and road.min or 0) -- 488
			if road ~= nil then -- 488
				self:drawRoad( -- 490
					fgDraw, -- 490
					assets, -- 490
					i, -- 490
					left, -- 490
					right, -- 490
					top, -- 490
					cam:sy(floor.y, road.max), -- 490
					cam, -- 490
					theme -- 490
				) -- 490
			end -- 490
			local height = cam:len(isMain and 22 or 12) -- 492
			local bottom = top - height -- 493
			if isMain and bottom > 0 then -- 493
				fillVGradRect( -- 495
					fgDraw, -- 495
					left, -- 495
					0, -- 495
					right - left, -- 495
					bottom + 1, -- 495
					toColor(PALETTE.voidDark), -- 496
					toColor(theme.groundBody) -- 496
				) -- 496
			end -- 496
			fgDraw:drawRect( -- 498
				Rect(left, bottom, right - left, height), -- 498
				toColor(PALETTE.steelDark) -- 498
			) -- 498
			local step = cam:len(96) -- 499
			local start = math.max( -- 500
				0, -- 500
				math.floor(-left / step) -- 500
			) -- 500
			do -- 500
				local j = start -- 501
				while left + j * step < math.min(right, cam.viewW) do -- 501
					local x = left + j * step -- 502
					local width = math.min(step, right - x) -- 503
					assets:tryPlace( -- 504
						"slab", -- 504
						(("deck_" .. tostring(i)) .. "_") .. tostring(j), -- 504
						x + width * 0.5, -- 504
						bottom, -- 504
						width, -- 504
						height -- 504
					) -- 504
					if grass and isMain and j % 3 == 1 then -- 504
						assets:tryPlace( -- 506
							"grass_low", -- 506
							(("edge_" .. tostring(i)) .. "_") .. tostring(j), -- 506
							x + width * 0.5, -- 506
							top - cam:len(3), -- 507
							width * 0.74, -- 507
							cam:len(13), -- 507
							{opacity = 0.83, layer = 1} -- 507
						) -- 507
					end -- 507
					j = j + 1 -- 501
				end -- 501
			end -- 501
			fgDraw:drawSegment( -- 510
				Vec2(left, top), -- 510
				Vec2(right, top), -- 510
				1, -- 510
				toColor(theme.groundRim, 140) -- 510
			) -- 510
			i = i + 1 -- 482
		end -- 482
	end -- 482
end -- 474
function StageRenderer.prototype.drawRoad(self, draw, _assets, _floor, left, right, front, back, cam, theme) -- 514
	local width = right - left -- 519
	local height = back - front -- 520
	if width <= 1 or height <= 1 then -- 520
		return -- 522
	end -- 522
	local nearCol = lerpRGBA(theme.groundBody, PALETTE.steelMid, 0.42) -- 525
	local farCol = lerpRGBA(theme.groundBody, PALETTE.voidDark, 0.42) -- 526
	fillVGradRect( -- 527
		draw, -- 527
		left, -- 527
		front, -- 527
		width, -- 527
		height, -- 527
		toColor(nearCol), -- 527
		toColor(farCol) -- 527
	) -- 527
	local bands = { -- 529
		0, -- 529
		0.3, -- 529
		0.58, -- 529
		0.81, -- 529
		1 -- 529
	} -- 529
	local jointDark = Color(14, 17, 22, 115) -- 530
	local jointHi = toColor(theme.groundRim, 36) -- 531
	local visLeft = math.max(left, -40) -- 532
	local visRight = math.min(right, cam.viewW + 40) -- 533
	do -- 533
		local row = 0 -- 534
		while row < #bands - 1 do -- 534
			local y0 = front + bands[row + 1] * height -- 535
			local y1 = front + bands[row + 1 + 1] * height -- 536
			local rowH = y1 - y0 -- 537
			local slabWidth = math.max( -- 538
				24, -- 538
				cam:len(84 - row * 10) -- 538
			) -- 538
			local offset = left - row % 2 * slabWidth * 0.5 -- 539
			local start = math.max( -- 540
				0, -- 540
				math.floor((visLeft - offset) / slabWidth) -- 540
			) -- 540
			do -- 540
				local col = start -- 541
				while offset + col * slabWidth < visRight do -- 541
					do -- 541
						local sx0 = math.max(left, offset + col * slabWidth) -- 542
						local sx1 = math.min(right, offset + (col + 1) * slabWidth) -- 543
						local sw = sx1 - sx0 -- 544
						if sw <= 2 then -- 544
							goto __continue63 -- 546
						end -- 546
						local shade = (col * 7 + row * 13) % 3 * 0.04 -- 548
						local stoneCol = lerpRGBA(nearCol, farCol, bands[row + 1] * 0.85 + shade) -- 549
						draw:drawRect( -- 550
							Rect( -- 550
								sx0 + 0.5, -- 550
								y0 + 0.5, -- 550
								sw - 1, -- 550
								math.max(1, rowH - 1) -- 550
							), -- 550
							toColor(stoneCol, 195) -- 550
						) -- 550
						draw:drawSegment( -- 551
							Vec2(sx0, y0), -- 551
							Vec2(sx0, y1), -- 551
							0.8, -- 551
							jointDark -- 551
						) -- 551
					end -- 551
					::__continue63:: -- 551
					col = col + 1 -- 541
				end -- 541
			end -- 541
			draw:drawSegment( -- 553
				Vec2(left, y0), -- 553
				Vec2(right, y0), -- 553
				0.9, -- 553
				jointDark -- 553
			) -- 553
			draw:drawSegment( -- 554
				Vec2(left, y0 + 1), -- 554
				Vec2(right, y0 + 1), -- 554
				0.6, -- 554
				jointHi -- 554
			) -- 554
			row = row + 1 -- 534
		end -- 534
	end -- 534
	draw:drawSegment( -- 557
		Vec2(left, front), -- 557
		Vec2(right, front), -- 557
		1.4, -- 557
		toColor(theme.groundRim, 135) -- 557
	) -- 557
	draw:drawSegment( -- 558
		Vec2(left, back), -- 558
		Vec2(right, back), -- 558
		1.3, -- 558
		toColor(theme.groundRim, 92) -- 558
	) -- 558
	local texTileW = math.max( -- 561
		88, -- 561
		cam:len(128) -- 561
	) -- 561
	local texStart = math.max( -- 562
		0, -- 562
		math.floor((visLeft - left) / texTileW) -- 562
	) -- 562
	local stoneTint = toColor( -- 563
		lerpRGBA(theme.groundTop, PALETTE.rimSilver, 0.25), -- 563
		255 -- 563
	) -- 563
	do -- 563
		local tcol = texStart -- 564
		while left + tcol * texTileW < visRight do -- 564
			do -- 564
				local tx0 = left + tcol * texTileW -- 565
				local tw = math.min(texTileW, right - tx0) -- 566
				if tw <= 4 then -- 566
					goto __continue66 -- 568
				end -- 568
				_assets:tryPlacePath( -- 570
					"assets/art/tex_diorama_ming.clip|ming_stone", -- 571
					(("road_stone_" .. tostring(_floor)) .. "_") .. tostring(tcol), -- 572
					tx0 + tw * 0.5, -- 573
					front, -- 574
					tw + 0.5, -- 575
					height, -- 576
					{ -- 577
						anchorX = 0.5, -- 578
						anchorY = 0, -- 579
						opacity = 0.14, -- 580
						color = stoneTint, -- 581
						smooth = true, -- 582
						layer = -18 -- 583
					} -- 583
				) -- 583
			end -- 583
			::__continue66:: -- 583
			tcol = tcol + 1 -- 564
		end -- 564
	end -- 564
end -- 514
function StageRenderer.prototype.drawStairs(self, fgDraw, fgGlow, assets, p, cam, theme) -- 589
	local i = 0 -- 597
	do -- 597
		i = 0 -- 598
		while i < #p.room.stairs do -- 598
			do -- 598
				local st = p.room.stairs[i + 1] -- 599
				if p.room.key == "s3-archway" then -- 599
					goto __continue70 -- 602
				end -- 602
				local n = st.steps + 1 -- 604
				local stepW = (st.x1 - st.x0) / n -- 605
				local dMin = p.room.depth ~= nil and (st.depth ~= nil and st.depth.min or p.room.depth.min) or 0 -- 606
				local dMax = p.room.depth ~= nil and (st.depth ~= nil and st.depth.max or p.room.depth.max) or 0 -- 609
				local flatTop = math.abs(st.y1 - st.y0) < 0.01 -- 612
				local streetLanding = p.room.key == "s1-crossroad" -- 613
				local baseWorldY = (flatTop or streetLanding) and 0 or math.max(0, st.y0) -- 614
				local stairLayer = p.room.depth ~= nil and depthOrder(dMin, 0) or 0 -- 615
				local k = 0 -- 616
				do -- 616
					k = 0 -- 617
					while k < n do -- 617
						do -- 617
							local wy = n <= 1 and st.y1 or st.y0 + (st.y1 - st.y0) * k / (n - 1) -- 618
							local wx0 = st.x0 + stepW * k -- 619
							local wx1 = wx0 + stepW -- 620
							local x0 = cam:sx(wx0) -- 621
							local x1 = cam:sx(wx1) -- 622
							if x1 < 0 or x0 > cam.viewW then -- 622
								goto __continue73 -- 624
							end -- 624
							local y1 = cam:sy(wy, dMin) -- 626
							local y0 = cam:sy(baseWorldY, dMin) -- 627
							local yRear = cam:sy(wy, dMax) -- 628
							if streetLanding then -- 628
								local sw = x1 - x0 -- 631
								local center = (x0 + x1) * 0.5 -- 632
								local tint = Color(169, 171, 169, 255) -- 633
								if y1 > y0 + 2 then -- 633
									fgDraw:drawRect( -- 635
										Rect(x0, y0, sw, y1 - y0), -- 635
										Color(55, 59, 65, 255) -- 635
									) -- 635
									assets:tryPlace( -- 636
										"wall", -- 636
										(("s1_stone_riser_" .. tostring(i)) .. "_") .. tostring(k), -- 636
										center, -- 636
										y0, -- 636
										sw + 0.5, -- 637
										y1 - y0, -- 637
										{layer = stairLayer, color = tint} -- 637
									) -- 637
								end -- 637
								if yRear > y1 + 1 then -- 637
									fgDraw:drawRect( -- 640
										Rect(x0, y1, sw, yRear - y1), -- 640
										Color(84, 89, 94, 255) -- 640
									) -- 640
									assets:tryPlace( -- 641
										"fe_ground_brick", -- 641
										(("s1_stone_tread_" .. tostring(i)) .. "_") .. tostring(k), -- 641
										center, -- 641
										y1, -- 641
										sw + 0.5, -- 642
										yRear - y1, -- 642
										{ -- 642
											layer = stairLayer + 1, -- 642
											color = Color(150, 157, 161, 255) -- 642
										} -- 642
									) -- 642
								end -- 642
								if wy > 0 then -- 642
									assets:tryPlace( -- 645
										"slab", -- 645
										(("s1_stone_nosing_" .. tostring(i)) .. "_") .. tostring(k), -- 645
										center, -- 645
										y1 - cam:len(3), -- 645
										sw + 0.5, -- 646
										cam:len(4), -- 646
										{layer = stairLayer + 2, color = tint} -- 646
									) -- 646
								end -- 646
								goto __continue73 -- 648
							end -- 648
							if yRear > y1 + 1 then -- 648
								fgDraw:drawRect( -- 651
									Rect(x0, y1, x1 - x0, yRear - y1), -- 651
									toColor( -- 651
										lerpRGBA(theme.groundTop, PALETTE.steelMid, 0.35), -- 651
										235 -- 651
									), -- 651
									0.7, -- 651
									toColor(theme.groundRim, 95) -- 651
								) -- 651
							end -- 651
							if y1 > y0 + 2 then -- 651
								fgDraw:drawRect( -- 654
									Rect(x0, y0, x1 - x0, y1 - y0), -- 654
									toColor(PALETTE.steelDark, 235) -- 654
								) -- 654
								fgDraw:drawRect( -- 655
									Rect(x0, y1 - 4, x1 - x0, 4), -- 655
									toColor(theme.groundTop) -- 655
								) -- 655
								assets:tryPlace( -- 656
									"wall", -- 656
									(("stairs_" .. tostring(i)) .. "_") .. tostring(k), -- 656
									(x0 + x1) * 0.5, -- 656
									y0, -- 656
									x1 - x0, -- 657
									y1 - y0, -- 657
									{opacity = 0.76, layer = stairLayer} -- 657
								) -- 657
								assets:tryPlace( -- 658
									"slab", -- 658
									(("step_top_" .. tostring(i)) .. "_") .. tostring(k), -- 658
									(x0 + x1) * 0.5, -- 658
									y1 - cam:len(4), -- 658
									x1 - x0, -- 659
									cam:len(4), -- 659
									{layer = stairLayer + 1} -- 659
								) -- 659
							end -- 659
							fgDraw:drawSegment( -- 661
								Vec2(x0, y1), -- 661
								Vec2(x1, y1), -- 661
								1.6, -- 661
								toColor(theme.groundRim) -- 661
							) -- 661
							fgGlow:drawSegment( -- 662
								Vec2(x0, y1 + 1), -- 662
								Vec2(x1, y1 + 1), -- 662
								0.9, -- 662
								toColor(theme.accent, 50) -- 662
							) -- 662
						end -- 662
						::__continue73:: -- 662
						k = k + 1 -- 617
					end -- 617
				end -- 617
			end -- 617
			::__continue70:: -- 617
			i = i + 1 -- 598
		end -- 598
	end -- 598
end -- 589
function StageRenderer.prototype.drawDrygoodsWindow(self, draw, art, p, cam, occlusion, dt) -- 667
	local window = DRYGOODS_WINDOW -- 669
	local x0 = p.ox + window.x -- 670
	local x1 = x0 + window.width -- 671
	local left = cam:sx(x0) -- 672
	local right = cam:sx(x1) -- 673
	local n = cam:len(1) -- 674
	if right + n * 16 < 0 or left - n * 16 > cam.viewW then -- 674
		return -- 675
	end -- 675
	local ____opt_3 = __TS__ArrayFind( -- 675
		p.boxes, -- 677
		function(____, b) return b.id == "s2_board_cover" end -- 677
	) -- 677
	local depth = ____opt_3 and ____opt_3.depth -- 677
	if depth == nil then -- 677
		return -- 678
	end -- 678
	local foot = cam:sy(0, depth.min) -- 679
	local layer = depthOrder(depth.min, 0) -- 680
	local cx = (left + right) * 0.5 -- 681
	local width = right - left -- 682
	local head = window.sill + window.height + window.lift -- 683
	local boardBottom = window.sill + p:drygoodsBoardLift() -- 684
	local boardOpacity = occlusion:update("drygoods_shutter", { -- 686
		x0 = x0, -- 687
		x1 = x1, -- 687
		y0 = boardBottom, -- 687
		y1 = boardBottom + window.height, -- 687
		depth = depth -- 687
	}, p, dt) -- 687
	local tint = Color(188, 174, 154, 255) -- 689
	local masonry = Color(157, 165, 170, 255) -- 690
	local boardY = foot + boardBottom * n -- 691
	draw:drawEllipse( -- 693
		Vec2(cx, foot + 2 * n), -- 693
		width * 0.64, -- 693
		3 * n, -- 693
		Color(13, 14, 19, 126) -- 693
	) -- 693
	art:tryPlace( -- 694
		"wall", -- 694
		"s2_window_plinth", -- 694
		cx, -- 694
		foot, -- 694
		width + 2 * window.jamb * n, -- 694
		window.sill * n, -- 694
		{layer = layer, color = masonry} -- 695
	) -- 695
	art:tryPlace( -- 696
		"slab", -- 696
		"s2_window_sill", -- 696
		cx, -- 696
		foot + (window.sill - 5) * n, -- 696
		width + 18 * n, -- 696
		5 * n, -- 696
		{layer = layer + 3, color = masonry} -- 697
	) -- 697
	art:tryPlacePath( -- 698
		"assets/art/props_ming.clip|window_board", -- 698
		"s2_window_shutter", -- 698
		cx, -- 698
		boardY, -- 698
		width, -- 699
		window.height * n, -- 699
		{ -- 699
			anchorY = 0, -- 699
			layer = layer + 1, -- 699
			opacity = boardOpacity, -- 699
			color = occlusionTint(boardOpacity, tint) -- 699
		} -- 699
	) -- 699
	for ____, side in ipairs({-1, 1}) do -- 700
		local px = (side < 0 and left or right) + side * window.jamb * n * 0.5 -- 701
		local key = side < 0 and "s2_window_left" or "s2_window_right" -- 702
		do -- 702
			local segment = 0 -- 703
			while segment < 3 do -- 703
				local h = (head + 2) / 3 -- 704
				art:tryPlace( -- 705
					"fe_pillar_wood", -- 705
					(key .. "_") .. tostring(segment), -- 705
					px, -- 705
					foot + h * segment * n, -- 705
					window.jamb * n, -- 706
					h * n + 0.5, -- 706
					{layer = layer + 2, color = tint} -- 706
				) -- 706
				segment = segment + 1 -- 703
			end -- 703
		end -- 703
	end -- 703
	art:tryPlace( -- 709
		"fe_beam_wood", -- 709
		"s2_window_header", -- 709
		cx, -- 709
		foot + (head - 2) * n, -- 709
		width + 20 * n, -- 709
		10 * n, -- 709
		{layer = layer + 3, color = tint} -- 710
	) -- 710
	local ____opt_5 = p.run.props.s2_board -- 710
	if (____opt_5 and ____opt_5.broken) ~= true then -- 710
		local ropeX = right + 8 * n -- 712
		draw:drawSegment( -- 713
			Vec2(ropeX, foot + (head - 6) * n), -- 713
			Vec2(ropeX, foot + 53 * n), -- 713
			1.3 * n, -- 714
			Color(150, 121, 83, 235) -- 714
		) -- 714
		draw:drawEllipse( -- 715
			Vec2(ropeX, foot + 51 * n), -- 715
			2.2 * n, -- 715
			3.5 * n, -- 715
			Color(176, 149, 107, 255) -- 715
		) -- 715
	end -- 715
end -- 667
function StageRenderer.prototype.drawArchwayAlley(self, draw, glow, p, cam, time) -- 720
	local tiers = {} -- 727
	local dMin = LANE_DEPTH.upper - 12 -- 728
	local dMax = LANE_DEPTH.upper + 12 -- 729
	local i = 0 -- 730
	do -- 730
		i = 0 -- 731
		while i < #p.room.solids do -- 731
			do -- 731
				local s = p.room.solids[i + 1] -- 732
				if s.id ~= "s3_entry_platform" and s.id ~= "s3_dock" then -- 732
					goto __continue92 -- 734
				end -- 734
				if s.depth ~= nil then -- 734
					dMin = s.depth.min -- 737
					dMax = s.depth.max -- 738
				end -- 738
				tiers[#tiers + 1] = {x0 = s.x, x1 = s.x + s.w, level = s.h, timber = s.id == "s3_dock"} -- 740
			end -- 740
			::__continue92:: -- 740
			i = i + 1 -- 731
		end -- 731
	end -- 731
	do -- 731
		i = 0 -- 742
		while i < #p.room.stairs do -- 742
			local st = p.room.stairs[i + 1] -- 743
			local n = math.max(1, st.steps + 1) -- 744
			local stepW = (st.x1 - st.x0) / n -- 745
			local k = 0 -- 746
			do -- 746
				k = 0 -- 747
				while k < n do -- 747
					local level = n <= 1 and st.y1 or st.y0 + (st.y1 - st.y0) * k / (n - 1) -- 748
					tiers[#tiers + 1] = {x0 = st.x0 + stepW * k, x1 = st.x0 + stepW * (k + 1), level = level, timber = false} -- 749
					k = k + 1 -- 747
				end -- 747
			end -- 747
			i = i + 1 -- 742
		end -- 742
	end -- 742
	if #tiers == 0 then -- 742
		return -- 753
	end -- 753
	__TS__ArraySort( -- 755
		tiers, -- 755
		function(____, a, b) return a.x0 - b.x0 end -- 755
	) -- 755
	self:drawAlleyWharf( -- 756
		draw, -- 756
		cam, -- 756
		tiers, -- 756
		dMin, -- 756
		dMax -- 756
	) -- 756
	self:drawAlleyCanopy( -- 757
		draw, -- 757
		cam, -- 757
		tiers, -- 757
		dMin, -- 757
		dMax -- 757
	) -- 757
	self:drawAlleyYardWall( -- 758
		draw, -- 758
		glow, -- 758
		cam, -- 758
		p, -- 758
		time -- 758
	) -- 758
	self:drawAlleyGate( -- 759
		draw, -- 759
		glow, -- 759
		p, -- 759
		cam, -- 759
		time -- 759
	) -- 759
	self:drawAlleyDressing(draw, glow, cam, p) -- 760
end -- 720
function StageRenderer.prototype.drawAlleyWharf(self, draw, cam, tiers, dMin, dMax) -- 764
	local footY = cam:sy(0, dMin) -- 771
	local leftPx = cam:sx(tiers[1].x0) -- 772
	local rightPx = cam:sx(tiers[#tiers].x1) -- 773
	local shoeY = cam:sy(0, dMin - 18) -- 774
	if footY - shoeY > 1 then -- 774
		fillVGradRect( -- 776
			draw, -- 776
			leftPx, -- 776
			shoeY, -- 776
			rightPx - leftPx, -- 776
			footY - shoeY, -- 776
			Color(6, 8, 13, 0), -- 777
			Color(6, 8, 13, 168) -- 777
		) -- 777
	end -- 777
	local topLevel = 0 -- 780
	local i = 0 -- 781
	do -- 781
		i = 0 -- 782
		while i < #tiers do -- 782
			topLevel = math.max(topLevel, tiers[i + 1].level) -- 783
			i = i + 1 -- 782
		end -- 782
	end -- 782
	local faceTop = cam:sy(topLevel, dMin) -- 785
	local courseH = math.max( -- 786
		6, -- 786
		cam:len(8.5) -- 786
	) -- 786
	local rows = math.max( -- 787
		1, -- 787
		math.ceil((faceTop - footY) / courseH) + 1 -- 787
	) -- 787
	local endX = tiers[#tiers].x1 -- 788
	local tones = { -- 789
		0.74, -- 789
		0.82, -- 789
		0.89, -- 789
		0.96, -- 789
		1.03, -- 789
		1.1 -- 789
	} -- 789
	local row = 0 -- 790
	do -- 790
		row = 0 -- 791
		while row < rows do -- 791
			local yb = footY + row * courseH -- 792
			local yt = yb + courseH -- 793
			if yb > faceTop + 1 then -- 793
				break -- 795
			end -- 795
			local rowShade = 0.94 + hash01(row * 12.3) * 0.12 -- 798
			local bx = tiers[1].x0 - 12 - row % 2 * 15 -- 799
			local guard = 0 -- 800
			while bx < endX and guard < 110 do -- 800
				guard = guard + 1 -- 802
				local bw = 18 + hash01(row * 31.7 + bx * 0.21) * 22 -- 803
				local bLeft = bx -- 804
				bx = bLeft + bw -- 805
				local tone = tones[math.floor(hash01(row * 5.9 + bLeft * 0.13) * #tones) % #tones + 1] * rowShade -- 806
				local warm = hash01(row * 2.1 + bLeft * 0.37) > 0.8 and 9 or 0 -- 807
				local base = ALLEY_STONE.block -- 808
				local cr = math.min( -- 809
					255, -- 809
					math.floor(base.r * tone + 0.5) + warm -- 809
				) -- 809
				local cg = math.min( -- 810
					255, -- 810
					math.floor(base.g * tone + 0.5) + warm -- 810
				) -- 810
				local cb = math.min( -- 811
					255, -- 811
					math.floor(base.b * tone + 0.5) + math.floor(warm * 0.6 + 0.5) -- 811
				) -- 811
				local t = 0 -- 812
				do -- 812
					t = 0 -- 813
					while t < #tiers do -- 813
						do -- 813
							local tier = tiers[t + 1] -- 814
							local cx0 = math.max(bLeft, tier.x0) -- 815
							local cx1 = math.min(bx, tier.x1) -- 816
							if cx1 - cx0 < 0.8 then -- 816
								goto __continue110 -- 818
							end -- 818
							local tierTop = cam:sy(tier.level, dMin) -- 820
							if tierTop <= yb + 0.6 then -- 820
								goto __continue110 -- 822
							end -- 822
							local px0 = cam:sx(cx0) -- 824
							local px1 = cam:sx(cx1) -- 825
							if px1 < -4 or px0 > cam.viewW + 4 then -- 825
								goto __continue110 -- 827
							end -- 827
							local top = math.min(yt, tierTop) -- 829
							draw:drawRect( -- 830
								Rect(px0, yb, px1 - px0, top - yb), -- 830
								Color(cr, cg, cb, 255) -- 830
							) -- 830
							if hash01(row * 7.3 + bLeft * 0.61) > 0.16 then -- 830
								draw:drawSegment( -- 833
									Vec2(px0, yb + 0.5), -- 833
									Vec2(px1, yb + 0.5), -- 833
									0.6, -- 833
									Color(50, 55, 64, 110) -- 833
								) -- 833
							end -- 833
							if hash01(row * 9.1 + bLeft * 0.5) > 0.3 then -- 833
								draw:drawSegment( -- 836
									Vec2(px0 + 0.5, yb + 1.5), -- 836
									Vec2(px0 + 0.5, top - 1.5), -- 836
									0.6, -- 836
									Color(50, 55, 64, 100) -- 837
								) -- 837
							end -- 837
							if top - yb > 4 then -- 837
								draw:drawSegment( -- 840
									Vec2(px0 + 0.8, top - 1), -- 840
									Vec2(px1 - 0.8, top - 1), -- 840
									0.6, -- 840
									Color(122, 128, 136, 85) -- 841
								) -- 841
							end -- 841
							if top - yb > 7 and hash01(row * 3.3 + bLeft * 1.9) > 0.45 then -- 841
								local gy = yb + (top - yb) * (0.34 + hash01(bLeft * 2.2) * 0.42) -- 844
								draw:drawSegment( -- 845
									Vec2(px0 + 1.6, gy), -- 845
									Vec2(px1 - 2, gy), -- 845
									0.5, -- 845
									Color(40, 45, 54, 80) -- 845
								) -- 845
							end -- 845
						end -- 845
						::__continue110:: -- 845
						t = t + 1 -- 813
					end -- 813
				end -- 813
			end -- 813
			row = row + 1 -- 791
		end -- 791
	end -- 791
	do -- 791
		i = 0 -- 852
		while i < #tiers do -- 852
			do -- 852
				local tier = tiers[i + 1] -- 853
				if tier.level <= 0.5 then -- 853
					goto __continue119 -- 855
				end -- 855
				local px0 = cam:sx(tier.x0) -- 857
				local px1 = cam:sx(tier.x1) -- 858
				local tierTop = cam:sy(tier.level, dMin) -- 859
				local spanH = tierTop - footY -- 860
				if spanH < 10 or px1 - px0 < 14 then -- 860
					goto __continue119 -- 862
				end -- 862
				local count = math.max( -- 864
					1, -- 864
					math.min( -- 864
						4, -- 864
						math.floor((px1 - px0) / math.max( -- 864
							8, -- 864
							cam:len(64) -- 864
						) + 0.5) -- 864
					) -- 864
				) -- 864
				local q = 0 -- 865
				do -- 865
					q = 0 -- 866
					while q < count do -- 866
						local pw = math.min( -- 867
							px1 - px0, -- 867
							cam:len(14 + hash01(i * 3.1 + q * 5.7) * 28) -- 867
						) -- 867
						local ph = math.min( -- 868
							spanH, -- 868
							cam:len(9 + hash01(i * 7.3 + q * 2.1) * 26) -- 868
						) -- 868
						local patchX = px0 + (px1 - px0 - pw) * hash01(i * 1.7 + q * 9.1) -- 869
						local patchY = footY + (spanH - ph) * hash01(i * 4.9 + q * 3.3) -- 870
						if hash01(i * 8.1 + q * 6.5) > 0.45 then -- 870
							draw:drawRect( -- 872
								Rect(patchX, patchY, pw, ph), -- 872
								Color(30, 34, 42, 26) -- 872
							) -- 872
						else -- 872
							draw:drawRect( -- 874
								Rect(patchX, patchY, pw, ph), -- 874
								Color(132, 136, 140, 20) -- 874
							) -- 874
						end -- 874
						q = q + 1 -- 866
					end -- 866
				end -- 866
			end -- 866
			::__continue119:: -- 866
			i = i + 1 -- 852
		end -- 852
	end -- 852
	fillVGradRect( -- 880
		draw, -- 880
		leftPx, -- 880
		footY, -- 880
		rightPx - leftPx, -- 880
		math.max( -- 880
			2, -- 880
			cam:len(15) -- 880
		), -- 880
		Color(12, 16, 20, 92), -- 881
		Color(12, 16, 20, 0) -- 881
	) -- 881
	do -- 881
		i = 0 -- 882
		while i < #tiers do -- 882
			do -- 882
				local tier = tiers[i + 1] -- 883
				if tier.level <= 0.5 then -- 883
					goto __continue127 -- 885
				end -- 885
				local px0 = cam:sx(tier.x0) -- 887
				local px1 = cam:sx(tier.x1) -- 888
				draw:drawSegment( -- 889
					Vec2(px0, footY + 1), -- 889
					Vec2(px1, footY + 1), -- 889
					1.2, -- 889
					Color(18, 22, 22, 170) -- 889
				) -- 889
				local patches = math.max( -- 890
					1, -- 890
					math.floor((px1 - px0) / math.max( -- 890
						8, -- 890
						cam:len(28) -- 890
					) + 0.5) -- 890
				) -- 890
				local m = 0 -- 891
				do -- 891
					m = 0 -- 892
					while m < patches do -- 892
						do -- 892
							if hash01(tier.x0 * 0.9 + m * 3.7) < 0.34 then -- 892
								goto __continue130 -- 894
							end -- 894
							local mx = px0 + (px1 - px0) * hash01(tier.x0 * 0.3 + m * 5.3) -- 896
							local mw = cam:len(4 + hash01(m * 2.3) * 9) -- 897
							local mh = cam:len(1.6 + hash01(m * 5.1) * 3.2) -- 898
							draw:drawEllipse( -- 899
								Vec2(mx, footY + 2 + mh * 0.5), -- 899
								mw, -- 899
								mh, -- 899
								Color(58, 72, 56, 120) -- 899
							) -- 899
						end -- 899
						::__continue130:: -- 899
						m = m + 1 -- 892
					end -- 892
				end -- 892
			end -- 892
			::__continue127:: -- 892
			i = i + 1 -- 882
		end -- 882
	end -- 882
	do -- 882
		i = 0 -- 904
		while i < #tiers do -- 904
			do -- 904
				local tier = tiers[i + 1] -- 905
				if tier.level <= 0.5 then -- 905
					goto __continue133 -- 907
				end -- 907
				local yF = cam:sy(tier.level, dMin) -- 909
				local yB = cam:sy(tier.level, dMax) -- 910
				local capH = yB - yF -- 911
				if capH <= 1 then -- 911
					goto __continue133 -- 913
				end -- 913
				local px0 = cam:sx(tier.x0) -- 915
				local px1 = cam:sx(tier.x1) -- 916
				if px1 < -4 or px0 > cam.viewW + 4 then -- 916
					goto __continue133 -- 918
				end -- 918
				if tier.timber then -- 918
					fillVGradRect( -- 921
						draw, -- 921
						px0, -- 921
						yF, -- 921
						px1 - px0, -- 921
						capH, -- 921
						Color(64, 48, 36, 255), -- 922
						Color(44, 33, 25, 255) -- 922
					) -- 922
					local k = 1 -- 923
					do -- 923
						k = 1 -- 924
						while k < 3 do -- 924
							local y = yF + capH * k / 3 -- 925
							draw:drawSegment( -- 926
								Vec2(px0, y), -- 926
								Vec2(px1, y), -- 926
								1, -- 926
								Color(28, 21, 16, 190) -- 926
							) -- 926
							k = k + 1 -- 924
						end -- 924
					end -- 924
					local px = px0 + cam:len(9) -- 928
					while px < px1 - 2 do -- 928
						draw:drawSegment( -- 930
							Vec2(px, yF + 1), -- 930
							Vec2(px, yB - 1), -- 930
							0.7, -- 930
							Color(30, 22, 16, 160) -- 930
						) -- 930
						px = px + cam:len(13 + hash01(px) * 6) -- 931
					end -- 931
					draw:drawRect( -- 934
						Rect( -- 934
							px0, -- 934
							yF - cam:len(5), -- 934
							px1 - px0, -- 934
							cam:len(5) -- 934
						), -- 934
						Color(38, 28, 21, 255) -- 934
					) -- 934
					draw:drawSegment( -- 935
						Vec2( -- 935
							px0, -- 935
							yF - cam:len(5) -- 935
						), -- 935
						Vec2( -- 935
							px1, -- 935
							yF - cam:len(5) -- 935
						), -- 935
						1, -- 935
						Color(96, 76, 54, 225) -- 935
					) -- 935
				else -- 935
					draw:drawRect( -- 938
						Rect( -- 938
							px0, -- 938
							yF - cam:len(3), -- 938
							px1 - px0, -- 938
							cam:len(3) -- 938
						), -- 938
						Color(18, 22, 28, 95) -- 938
					) -- 938
					fillVGradRect( -- 939
						draw, -- 939
						px0, -- 939
						yF, -- 939
						px1 - px0, -- 939
						capH, -- 939
						Color(104, 110, 118, 255), -- 940
						Color(82, 88, 96, 255) -- 940
					) -- 940
					draw:drawSegment( -- 941
						Vec2(px0, yB + 0.5), -- 941
						Vec2(px1, yB + 0.5), -- 941
						1.2, -- 941
						Color(30, 34, 42, 225) -- 941
					) -- 941
					local k = 1 -- 942
					do -- 942
						k = 1 -- 943
						while k <= 2 do -- 943
							local y = yF + capH * k / 3 -- 944
							draw:drawSegment( -- 945
								Vec2(px0, y), -- 945
								Vec2(px1, y), -- 945
								0.9, -- 945
								Color(58, 63, 72, 170) -- 945
							) -- 945
							local px = px0 + cam:len(11 + k % 2 * 13) -- 946
							while px < px1 - 2 do -- 946
								draw:drawSegment( -- 948
									Vec2(px, y - (k == 1 and 0 or capH / 3)), -- 948
									Vec2(px, y), -- 948
									0.7, -- 948
									Color(58, 63, 72, 150) -- 949
								) -- 949
								px = px + cam:len(20 + hash01(px + k) * 9) -- 950
							end -- 950
							k = k + 1 -- 943
						end -- 943
					end -- 943
					draw:drawRect( -- 954
						Rect( -- 954
							px0, -- 954
							yF, -- 954
							px1 - px0, -- 954
							math.min( -- 954
								capH, -- 954
								cam:len(2) -- 954
							) -- 954
						), -- 954
						Color(120, 127, 135, 255) -- 954
					) -- 954
				end -- 954
				draw:drawSegment( -- 957
					Vec2(px0, yF - 0.8), -- 957
					Vec2(px1, yF - 0.8), -- 957
					1.2, -- 957
					Color(22, 26, 33, 200) -- 957
				) -- 957
				draw:drawSegment( -- 958
					Vec2(px0, yF + 0.4), -- 958
					Vec2(px1, yF + 0.4), -- 958
					1.2, -- 958
					ALLEY_STONE.lit -- 958
				) -- 958
			end -- 958
			::__continue133:: -- 958
			i = i + 1 -- 904
		end -- 904
	end -- 904
end -- 764
function StageRenderer.prototype.drawAlleyCanopy(self, draw, cam, tiers, dMin, dMax) -- 963
	local dock -- 970
	local i = 0 -- 971
	do -- 971
		i = 0 -- 972
		while i < #tiers do -- 972
			if tiers[i + 1].timber then -- 972
				dock = tiers[i + 1] -- 974
			end -- 974
			i = i + 1 -- 972
		end -- 972
	end -- 972
	if dock == nil or dock.level <= 1 then -- 972
		return -- 978
	end -- 978
	local baseY = dock.level -- 980
	local depth = dMax - 4 -- 981
	local beamY = baseY + 82 -- 982
	local px0 = cam:sx(dock.x0) -- 983
	local px1 = cam:sx(dock.x1) -- 984
	if px1 < -80 or px0 > cam.viewW + 80 then -- 984
		return -- 986
	end -- 986
	local postW = math.max( -- 989
		4, -- 989
		cam:len(10) -- 989
	) -- 989
	local posts = {dock.x0 + 16, dock.x1 - 16} -- 990
	local p = 0 -- 991
	do -- 991
		p = 0 -- 992
		while p < #posts do -- 992
			local cx = cam:sx(posts[p + 1]) -- 993
			local foot = cam:sy(baseY, depth) -- 994
			local head = cam:sy(beamY, depth) -- 995
			draw:drawRect( -- 996
				Rect( -- 996
					cx - postW * 0.9, -- 996
					foot, -- 996
					postW * 1.8, -- 996
					cam:len(6) -- 996
				), -- 996
				Color(74, 80, 88, 255) -- 996
			) -- 996
			draw:drawSegment( -- 997
				Vec2( -- 997
					cx - postW * 0.9, -- 997
					foot + cam:len(6) -- 997
				), -- 997
				Vec2( -- 997
					cx + postW * 0.9, -- 997
					foot + cam:len(6) -- 997
				), -- 997
				1, -- 997
				Color(32, 36, 43, 210) -- 998
			) -- 998
			fillVGradRect( -- 999
				draw, -- 999
				cx - postW * 0.5, -- 999
				foot + cam:len(5), -- 999
				postW, -- 999
				head - foot - cam:len(5), -- 999
				Color(36, 28, 22, 255), -- 1000
				Color(76, 58, 43, 255) -- 1000
			) -- 1000
			draw:drawSegment( -- 1001
				Vec2(cx - postW * 0.5, foot), -- 1001
				Vec2(cx - postW * 0.5, head), -- 1001
				0.9, -- 1001
				Color(22, 17, 13, 215) -- 1001
			) -- 1001
			draw:drawSegment( -- 1002
				Vec2(cx + postW * 0.5, foot), -- 1002
				Vec2(cx + postW * 0.5, head), -- 1002
				0.9, -- 1002
				Color(94, 73, 53, 190) -- 1002
			) -- 1002
			draw:drawSegment( -- 1003
				Vec2( -- 1003
					cx - postW * 0.1, -- 1003
					foot + cam:len(10) -- 1003
				), -- 1003
				Vec2( -- 1003
					cx - postW * 0.1, -- 1003
					head - cam:len(8) -- 1003
				), -- 1003
				0.6, -- 1003
				Color(28, 21, 16, 120) -- 1004
			) -- 1004
			draw:drawRect( -- 1005
				Rect( -- 1005
					cx - postW * 1.3, -- 1005
					head - cam:len(3), -- 1005
					postW * 2.6, -- 1005
					cam:len(3) -- 1005
				), -- 1005
				Color(52, 40, 30, 255) -- 1005
			) -- 1005
			local braceY = cam:sy(baseY + 62, depth) -- 1007
			local side = p == 0 and -1 or 1 -- 1008
			draw:drawSegment( -- 1009
				Vec2(cx, braceY), -- 1009
				Vec2( -- 1009
					cx + side * cam:len(18), -- 1009
					cam:sy(beamY - 3, depth) -- 1009
				), -- 1009
				2.4, -- 1009
				Color(48, 36, 28, 255) -- 1010
			) -- 1010
			p = p + 1 -- 992
		end -- 992
	end -- 992
	local beamBottom = cam:sy(beamY, depth) -- 1013
	local beamTop = cam:sy(beamY + 8, depth) -- 1014
	local beamX0 = px0 + cam:len(2) -- 1015
	local beamX1 = px1 - cam:len(2) -- 1016
	draw:drawRect( -- 1017
		Rect(beamX0, beamBottom, beamX1 - beamX0, beamTop - beamBottom), -- 1017
		Color(44, 34, 26, 255) -- 1017
	) -- 1017
	draw:drawSegment( -- 1018
		Vec2(beamX0, beamTop), -- 1018
		Vec2(beamX1, beamTop), -- 1018
		1.2, -- 1018
		Color(112, 92, 66, 235) -- 1018
	) -- 1018
	draw:drawSegment( -- 1019
		Vec2(beamX0, beamBottom + 0.5), -- 1019
		Vec2(beamX1, beamBottom + 0.5), -- 1019
		1, -- 1019
		Color(20, 15, 12, 200) -- 1019
	) -- 1019
	local pulleyX = cam:sx((dock.x0 + dock.x1) * 0.5) -- 1021
	draw:drawRect( -- 1022
		Rect( -- 1022
			pulleyX - cam:len(5), -- 1022
			beamBottom - cam:len(8), -- 1022
			cam:len(10), -- 1022
			cam:len(7) -- 1022
		), -- 1022
		Color(34, 28, 22, 255) -- 1022
	) -- 1022
	draw:drawEllipse( -- 1023
		Vec2( -- 1023
			pulleyX, -- 1023
			beamBottom - cam:len(4) -- 1023
		), -- 1023
		cam:len(3.4), -- 1023
		cam:len(3.4), -- 1023
		Color(88, 73, 54, 255) -- 1023
	) -- 1023
	local ropeTop = beamBottom - cam:len(6) -- 1024
	local ropeBottom = cam:sy(baseY + 30, depth) -- 1025
	draw:drawSegment( -- 1026
		Vec2(pulleyX, ropeTop), -- 1026
		Vec2(pulleyX, ropeBottom), -- 1026
		1.2, -- 1026
		Color(140, 116, 82, 225) -- 1026
	) -- 1026
	draw:drawEllipse( -- 1027
		Vec2(pulleyX, ropeBottom), -- 1027
		cam:len(3), -- 1027
		cam:len(5), -- 1027
		Color(118, 98, 70, 235) -- 1027
	) -- 1027
	local eaveY = cam:sy(beamY + 9, dMin + 2) -- 1030
	local ridgeY = cam:sy(beamY + 23, dMax + 8) -- 1031
	local over = cam:len(13) -- 1032
	local ex0 = px0 - over -- 1033
	local ex1 = px1 + over -- 1034
	local rx0 = px0 + cam:len(6) -- 1035
	local rx1 = px1 - cam:len(6) -- 1036
	local cols = math.max( -- 1037
		6, -- 1037
		math.min( -- 1037
			46, -- 1037
			math.floor((ex1 - ex0) / math.max( -- 1037
				6, -- 1037
				cam:len(7) -- 1037
			) + 0.5) -- 1037
		) -- 1037
	) -- 1037
	local m = 0 -- 1038
	do -- 1038
		m = 0 -- 1039
		while m < cols do -- 1039
			local f0 = m / cols -- 1040
			local f1 = (m + 1) / cols -- 1041
			local shade = m % 2 == 0 and 1.13 or 0.8 -- 1042
			draw:drawPolygon( -- 1043
				{ -- 1043
					Vec2(ex0 + (ex1 - ex0) * f0, eaveY), -- 1044
					Vec2(ex0 + (ex1 - ex0) * f1, eaveY), -- 1045
					Vec2(rx0 + (rx1 - rx0) * f1, ridgeY), -- 1046
					Vec2(rx0 + (rx1 - rx0) * f0, ridgeY) -- 1047
				}, -- 1047
				Color( -- 1048
					math.floor(46 * shade + 0.5), -- 1048
					math.floor(52 * shade + 0.5), -- 1048
					math.floor(63 * shade + 0.5), -- 1048
					255 -- 1048
				) -- 1048
			) -- 1048
			m = m + 1 -- 1039
		end -- 1039
	end -- 1039
	do -- 1039
		m = 1 -- 1050
		while m < 4 do -- 1050
			local f = m / 4 -- 1051
			draw:drawSegment( -- 1052
				Vec2(ex0 + (rx0 - ex0) * f, eaveY + (ridgeY - eaveY) * f), -- 1053
				Vec2(ex1 + (rx1 - ex1) * f, eaveY + (ridgeY - eaveY) * f), -- 1054
				0.7, -- 1055
				Color(26, 31, 39, 185) -- 1055
			) -- 1055
			m = m + 1 -- 1050
		end -- 1050
	end -- 1050
	draw:drawRect( -- 1058
		Rect( -- 1058
			ex0, -- 1058
			eaveY - cam:len(4), -- 1058
			ex1 - ex0, -- 1058
			cam:len(4) -- 1058
		), -- 1058
		Color(48, 36, 27, 255) -- 1058
	) -- 1058
	draw:drawSegment( -- 1059
		Vec2( -- 1059
			ex0, -- 1059
			eaveY - cam:len(4) -- 1059
		), -- 1059
		Vec2( -- 1059
			ex1, -- 1059
			eaveY - cam:len(4) -- 1059
		), -- 1059
		1, -- 1059
		Color(104, 84, 60, 210) -- 1059
	) -- 1059
	draw:drawSegment( -- 1060
		Vec2(ex0, eaveY), -- 1060
		Vec2(ex1, eaveY), -- 1060
		1.2, -- 1060
		Color(96, 104, 116, 210) -- 1060
	) -- 1060
	do -- 1060
		m = 0 -- 1062
		while m <= cols do -- 1062
			local f = m / cols -- 1063
			local wx = ex0 + (ex1 - ex0) * f -- 1064
			draw:drawEllipse( -- 1065
				Vec2( -- 1065
					wx, -- 1065
					eaveY - cam:len(1.1) -- 1065
				), -- 1065
				cam:len(2.1), -- 1065
				cam:len(1.9), -- 1065
				Color(72, 80, 91, 255) -- 1065
			) -- 1065
			draw:drawEllipse( -- 1066
				Vec2( -- 1066
					wx, -- 1066
					eaveY - cam:len(1.4) -- 1066
				), -- 1066
				cam:len(1), -- 1066
				cam:len(0.9), -- 1066
				Color(36, 42, 52, 255) -- 1066
			) -- 1066
			m = m + 2 -- 1062
		end -- 1062
	end -- 1062
	draw:drawRect( -- 1069
		Rect( -- 1069
			rx0 - cam:len(2), -- 1069
			ridgeY - cam:len(1), -- 1069
			rx1 - rx0 + cam:len(4), -- 1069
			cam:len(5) -- 1069
		), -- 1069
		Color(34, 39, 48, 255) -- 1070
	) -- 1070
	draw:drawSegment( -- 1071
		Vec2( -- 1071
			rx0 - cam:len(2), -- 1071
			ridgeY + cam:len(4) -- 1071
		), -- 1071
		Vec2( -- 1071
			rx1 + cam:len(2), -- 1071
			ridgeY + cam:len(4) -- 1071
		), -- 1071
		1.4, -- 1071
		Color(102, 110, 122, 225) -- 1072
	) -- 1072
end -- 963
function StageRenderer.prototype.drawAlleyYardWall(self, draw, glow, cam, p, time) -- 1076
	local gateLeft -- 1083
	local dock -- 1084
	local i = 0 -- 1085
	do -- 1085
		i = 0 -- 1086
		while i < #p.room.solids do -- 1086
			local s = p.room.solids[i + 1] -- 1087
			if s.id == "s3_gate_left" then -- 1087
				gateLeft = s -- 1089
			elseif s.id == "s3_dock" then -- 1089
				dock = s -- 1091
			end -- 1091
			i = i + 1 -- 1086
		end -- 1086
	end -- 1086
	if gateLeft == nil then -- 1086
		return -- 1095
	end -- 1095
	local depth = LANE_DEPTH.upper + 10 -- 1097
	local x1 = gateLeft.x - 6 -- 1098
	local x0 = (dock ~= nil and dock.x + dock.w or gateLeft.x - 520) + 48 -- 1099
	if x1 - x0 < 140 then -- 1099
		return -- 1101
	end -- 1101
	local base = cam:sy(0, depth) -- 1103
	local wallH = 86 -- 1104
	local top = cam:sy(wallH, depth) -- 1105
	local px0 = cam:sx(x0) -- 1106
	local px1 = cam:sx(x1) -- 1107
	if px1 < -40 or px0 > cam.viewW + 40 then -- 1107
		return -- 1109
	end -- 1109
	fillVGradRect( -- 1112
		draw, -- 1112
		px0, -- 1112
		base, -- 1112
		px1 - px0, -- 1112
		top - base, -- 1112
		Color(58, 54, 47, 255), -- 1113
		Color(92, 86, 74, 255) -- 1113
	) -- 1113
	local bandH = math.max( -- 1114
		3, -- 1114
		cam:len(7) -- 1114
	) -- 1114
	local band = 0 -- 1115
	while base + bandH * band < top do -- 1115
		local y = base + bandH * band -- 1117
		draw:drawSegment( -- 1118
			Vec2(px0, y), -- 1118
			Vec2(px1, y), -- 1118
			0.8, -- 1118
			Color(42, 38, 33, 70) -- 1118
		) -- 1118
		if band % 2 == 0 then -- 1118
			draw:drawSegment( -- 1120
				Vec2(px0, y + 1), -- 1120
				Vec2(px1, y + 1), -- 1120
				0.7, -- 1120
				Color(106, 99, 86, 42) -- 1120
			) -- 1120
		end -- 1120
		band = band + 1 -- 1122
	end -- 1122
	local plinthH = cam:len(18) -- 1125
	draw:drawRect( -- 1126
		Rect(px0, base, px1 - px0, plinthH), -- 1126
		Color(66, 70, 76, 255) -- 1126
	) -- 1126
	local x = px0 + cam:len(7) -- 1127
	while x < px1 - 3 do -- 1127
		draw:drawSegment( -- 1129
			Vec2(x, base), -- 1129
			Vec2(x, base + plinthH), -- 1129
			0.6, -- 1129
			Color(38, 42, 49, 160) -- 1129
		) -- 1129
		x = x + cam:len(14 + hash01(x) * 9) -- 1130
	end -- 1130
	draw:drawSegment( -- 1132
		Vec2(px0, base + plinthH), -- 1132
		Vec2(px1, base + plinthH), -- 1132
		1, -- 1132
		Color(96, 100, 106, 150) -- 1132
	) -- 1132
	local s = 0 -- 1134
	do -- 1134
		s = 0 -- 1135
		while s < 11 do -- 1135
			local wx = px0 + (px1 - px0) * hash01(s * 7.7 + 3) -- 1136
			local hh = cam:len(16 + hash01(s * 3.1) * 32) -- 1137
			draw:drawSegment( -- 1138
				Vec2(wx, top - 3), -- 1138
				Vec2( -- 1138
					wx + cam:len(1.6), -- 1138
					top - 3 - hh -- 1138
				), -- 1138
				1.4, -- 1138
				Color(38, 33, 27, 60) -- 1138
			) -- 1138
			if s % 3 == 0 then -- 1138
				draw:drawRect( -- 1140
					Rect( -- 1140
						wx - cam:len(3), -- 1140
						top - hh - cam:len(6), -- 1140
						cam:len(7), -- 1140
						cam:len(5) -- 1140
					), -- 1140
					Color(98, 90, 76, 90) -- 1141
				) -- 1141
			end -- 1141
			s = s + 1 -- 1135
		end -- 1135
	end -- 1135
	local wallHpx = top - base -- 1145
	local patch = 0 -- 1146
	local patchCount = math.max( -- 1147
		4, -- 1147
		math.floor((px1 - px0) / math.max( -- 1147
			10, -- 1147
			cam:len(90) -- 1147
		) + 0.5) -- 1147
	) -- 1147
	do -- 1147
		patch = 0 -- 1148
		while patch < patchCount do -- 1148
			local cx = px0 + (px1 - px0) * hash01(patch * 5.3 + 1.7) -- 1149
			local pw = cam:len(20 + hash01(patch * 2.9) * 46) -- 1150
			local ph = cam:len(12 + hash01(patch * 7.1) * 26) -- 1151
			local cy = base - wallHpx * (0.16 + hash01(patch * 3.7) * 0.62) -- 1152
			local jitter = cam:len(3) -- 1153
			local light = hash01(patch * 6.1) > 0.45 -- 1154
			draw:drawPolygon( -- 1155
				{ -- 1155
					Vec2( -- 1156
						cx - pw * 0.5 + jitter * hash01(patch + 1), -- 1156
						cy - ph * 0.5 -- 1156
					), -- 1156
					Vec2( -- 1157
						cx + pw * 0.5, -- 1157
						cy - ph * 0.5 + jitter * hash01(patch + 2) -- 1157
					), -- 1157
					Vec2( -- 1158
						cx + pw * 0.5 - jitter * hash01(patch + 3), -- 1158
						cy + ph * 0.5 -- 1158
					), -- 1158
					Vec2( -- 1159
						cx - pw * 0.5, -- 1159
						cy + ph * 0.5 - jitter * hash01(patch + 4) -- 1159
					) -- 1159
				}, -- 1159
				light and Color(116, 108, 94, 96) or Color(50, 45, 37, 92) -- 1160
			) -- 1160
			patch = patch + 1 -- 1148
		end -- 1148
	end -- 1148
	local pilaster = x0 + 110 -- 1163
	while pilaster < x1 - 100 do -- 1163
		local px = cam:sx(pilaster) -- 1165
		draw:drawRect( -- 1166
			Rect( -- 1166
				px - cam:len(7), -- 1166
				base, -- 1166
				cam:len(14), -- 1166
				top - base -- 1166
			), -- 1166
			Color(52, 48, 42, 255) -- 1166
		) -- 1166
		draw:drawSegment( -- 1167
			Vec2( -- 1167
				px - cam:len(7), -- 1167
				base -- 1167
			), -- 1167
			Vec2( -- 1167
				px - cam:len(7), -- 1167
				top -- 1167
			), -- 1167
			1, -- 1167
			Color(34, 31, 27, 190) -- 1167
		) -- 1167
		draw:drawSegment( -- 1168
			Vec2( -- 1168
				px + cam:len(7), -- 1168
				base -- 1168
			), -- 1168
			Vec2( -- 1168
				px + cam:len(7), -- 1168
				top -- 1168
			), -- 1168
			1, -- 1168
			Color(104, 97, 84, 120) -- 1168
		) -- 1168
		draw:drawRect( -- 1169
			Rect( -- 1169
				px - cam:len(9), -- 1169
				top - cam:len(3), -- 1169
				cam:len(18), -- 1169
				cam:len(4) -- 1169
			), -- 1169
			Color(48, 44, 39, 255) -- 1169
		) -- 1169
		pilaster = pilaster + 176 -- 1170
	end -- 1170
	local mossX2 = px0 + cam:len(6) -- 1173
	while mossX2 < px1 - cam:len(4) do -- 1173
		if hash01(mossX2 * 0.7) > 0.42 then -- 1173
			draw:drawEllipse( -- 1176
				Vec2( -- 1176
					mossX2, -- 1176
					base + cam:len(1.2) -- 1176
				), -- 1176
				cam:len(6 + hash01(mossX2) * 8), -- 1176
				cam:len(2.2), -- 1176
				Color(56, 66, 54, 118) -- 1177
			) -- 1177
		end -- 1177
		mossX2 = mossX2 + cam:len(13 + hash01(mossX2 * 1.9) * 14) -- 1179
	end -- 1179
	local capX0 = px0 - cam:len(9) -- 1182
	local capX1 = px1 + cam:len(9) -- 1183
	local capH = cam:len(9) -- 1184
	draw:drawRect( -- 1185
		Rect(capX0, top, capX1 - capX0, capH), -- 1185
		Color(38, 44, 54, 255) -- 1185
	) -- 1185
	local t = capX0 + cam:len(3) -- 1186
	while t < capX1 do -- 1186
		draw:drawSegment( -- 1188
			Vec2(t, top), -- 1188
			Vec2(t, top + capH), -- 1188
			0.6, -- 1188
			Color(22, 26, 33, 165) -- 1188
		) -- 1188
		if hash01(t * 0.37) > 0.3 then -- 1188
			draw:drawSegment( -- 1190
				Vec2( -- 1190
					t + cam:len(1.4), -- 1190
					top + cam:len(1) -- 1190
				), -- 1190
				Vec2( -- 1190
					t + cam:len(1.4), -- 1190
					top + capH - cam:len(1) -- 1190
				), -- 1190
				0.7, -- 1191
				Color(74, 84, 96, 105) -- 1191
			) -- 1191
		end -- 1191
		t = t + cam:len(6.5) -- 1193
	end -- 1193
	t = capX0 + cam:len(2) -- 1196
	while t < capX1 do -- 1196
		draw:drawEllipse( -- 1198
			Vec2(t, top + capH * 0.62), -- 1198
			cam:len(2.1), -- 1198
			cam:len(1.9), -- 1198
			Color(74, 82, 94, 255) -- 1198
		) -- 1198
		draw:drawEllipse( -- 1199
			Vec2(t, top + capH * 0.62), -- 1199
			cam:len(1), -- 1199
			cam:len(0.9), -- 1199
			Color(32, 38, 47, 255) -- 1199
		) -- 1199
		t = t + cam:len(8) -- 1200
	end -- 1200
	draw:drawSegment( -- 1202
		Vec2(capX0, top + capH), -- 1202
		Vec2(capX1, top + capH), -- 1202
		1.4, -- 1202
		Color(110, 118, 130, 225) -- 1202
	) -- 1202
	draw:drawSegment( -- 1203
		Vec2(capX0, top - 0.4), -- 1203
		Vec2(capX1, top - 0.4), -- 1203
		1.2, -- 1203
		Color(16, 19, 24, 210) -- 1203
	) -- 1203
	fillVGradRect( -- 1204
		draw, -- 1204
		capX0, -- 1204
		top + capH, -- 1204
		capX1 - capX0, -- 1204
		cam:len(9), -- 1204
		Color(10, 12, 16, 88), -- 1205
		Color(10, 12, 16, 0) -- 1205
	) -- 1205
	draw:drawRect( -- 1207
		Rect( -- 1207
			px0 - cam:len(13), -- 1207
			base, -- 1207
			cam:len(14), -- 1207
			top - base + cam:len(6) -- 1207
		), -- 1207
		Color(62, 56, 47, 255) -- 1208
	) -- 1208
	draw:drawSegment( -- 1209
		Vec2( -- 1209
			px0 - cam:len(13), -- 1209
			base -- 1209
		), -- 1209
		Vec2( -- 1209
			px0 - cam:len(13), -- 1209
			top + cam:len(6) -- 1209
		), -- 1209
		1.1, -- 1209
		Color(36, 32, 26, 190) -- 1210
	) -- 1210
	draw:drawSegment( -- 1211
		Vec2(px0, base), -- 1211
		Vec2( -- 1211
			px0, -- 1211
			top + cam:len(6) -- 1211
		), -- 1211
		1, -- 1211
		Color(94, 86, 72, 120) -- 1211
	) -- 1211
	draw:drawRect( -- 1212
		Rect( -- 1212
			px0 - cam:len(17), -- 1212
			top + cam:len(5), -- 1212
			cam:len(20), -- 1212
			cam:len(6) -- 1212
		), -- 1212
		Color(36, 42, 51, 255) -- 1213
	) -- 1213
	draw:drawSegment( -- 1214
		Vec2( -- 1214
			px0 - cam:len(17), -- 1214
			top + cam:len(11) -- 1214
		), -- 1214
		Vec2( -- 1214
			px0 + cam:len(3), -- 1214
			top + cam:len(11) -- 1214
		), -- 1214
		1.3, -- 1214
		Color(106, 114, 126, 215) -- 1215
	) -- 1215
	draw:drawSegment( -- 1216
		Vec2( -- 1216
			px0 - cam:len(17), -- 1216
			top + cam:len(5) -- 1216
		), -- 1216
		Vec2( -- 1216
			px0 - cam:len(17), -- 1216
			top + cam:len(11) -- 1216
		), -- 1216
		1, -- 1216
		Color(26, 30, 37, 200) -- 1217
	) -- 1217
	draw:drawRect( -- 1218
		Rect( -- 1218
			px1 - cam:len(2), -- 1218
			base, -- 1218
			cam:len(12), -- 1218
			top - base + cam:len(6) -- 1218
		), -- 1218
		Color(66, 60, 50, 255) -- 1219
	) -- 1219
	draw:drawSegment( -- 1220
		Vec2( -- 1220
			px1 - cam:len(2), -- 1220
			base -- 1220
		), -- 1220
		Vec2( -- 1220
			px1 - cam:len(2), -- 1220
			top + cam:len(6) -- 1220
		), -- 1220
		1, -- 1220
		Color(38, 34, 28, 170) -- 1221
	) -- 1221
	draw:drawRect( -- 1222
		Rect( -- 1222
			px1 + cam:len(6), -- 1222
			base, -- 1222
			cam:len(4), -- 1222
			top - base + cam:len(6) -- 1222
		), -- 1222
		Color(46, 41, 34, 255) -- 1223
	) -- 1223
	draw:drawRect( -- 1224
		Rect( -- 1224
			px1 - cam:len(6), -- 1224
			top + cam:len(5), -- 1224
			cam:len(20), -- 1224
			cam:len(6) -- 1224
		), -- 1224
		Color(36, 42, 51, 255) -- 1225
	) -- 1225
	draw:drawSegment( -- 1226
		Vec2( -- 1226
			px1 - cam:len(6), -- 1226
			top + cam:len(11) -- 1226
		), -- 1226
		Vec2( -- 1226
			px1 + cam:len(14), -- 1226
			top + cam:len(11) -- 1226
		), -- 1226
		1.3, -- 1226
		Color(106, 114, 126, 215) -- 1227
	) -- 1227
	draw:drawSegment( -- 1228
		Vec2( -- 1228
			px1 + cam:len(14), -- 1228
			top + cam:len(11) -- 1228
		), -- 1228
		Vec2( -- 1228
			px1 + cam:len(14), -- 1228
			top + cam:len(5) -- 1228
		), -- 1228
		1, -- 1228
		Color(26, 30, 37, 200) -- 1229
	) -- 1229
	local doorL = cam:sx(x0 + 158) -- 1231
	local doorR = cam:sx(x0 + 222) -- 1232
	local sill = base -- 1233
	local head = cam:sy(58, depth) -- 1234
	draw:drawRect( -- 1235
		Rect( -- 1235
			doorL - cam:len(5), -- 1235
			sill - cam:len(1), -- 1235
			doorR - doorL + cam:len(10), -- 1235
			head - sill + cam:len(12) -- 1235
		), -- 1235
		Color(30, 25, 21, 255) -- 1236
	) -- 1236
	fillVGradRect( -- 1237
		draw, -- 1237
		doorL, -- 1237
		sill, -- 1237
		doorR - doorL, -- 1237
		head - sill, -- 1237
		Color(42, 32, 24, 255), -- 1238
		Color(58, 45, 33, 255) -- 1238
	) -- 1238
	local dl = 1 -- 1239
	do -- 1239
		dl = 1 -- 1240
		while dl < 4 do -- 1240
			local dx = doorL + (doorR - doorL) * dl / 4 -- 1241
			draw:drawSegment( -- 1242
				Vec2(dx, sill + 1), -- 1242
				Vec2(dx, head - 1), -- 1242
				0.8, -- 1242
				Color(30, 23, 18, 150) -- 1242
			) -- 1242
			dl = dl + 1 -- 1240
		end -- 1240
	end -- 1240
	draw:drawSegment( -- 1244
		Vec2((doorL + doorR) * 0.5, sill), -- 1244
		Vec2((doorL + doorR) * 0.5, head), -- 1244
		1.4, -- 1244
		Color(22, 17, 14, 210) -- 1245
	) -- 1245
	draw:drawRect( -- 1246
		Rect( -- 1246
			(doorL + doorR) * 0.5 - cam:len(14), -- 1246
			head - cam:len(3), -- 1246
			cam:len(28), -- 1246
			cam:len(3) -- 1246
		), -- 1246
		Color(62, 48, 35, 255) -- 1247
	) -- 1247
	draw:drawEllipse( -- 1248
		Vec2(doorL + (doorR - doorL) * 0.28, sill + (head - sill) * 0.48), -- 1248
		cam:len(1.6), -- 1248
		cam:len(1.6), -- 1248
		Color(146, 118, 78, 235) -- 1249
	) -- 1249
	draw:drawEllipse( -- 1250
		Vec2(doorL + (doorR - doorL) * 0.72, sill + (head - sill) * 0.48), -- 1250
		cam:len(1.6), -- 1250
		cam:len(1.6), -- 1250
		Color(146, 118, 78, 235) -- 1251
	) -- 1251
	draw:drawRect( -- 1252
		Rect( -- 1252
			doorL - cam:len(3), -- 1252
			sill - cam:len(3), -- 1252
			doorR - doorL + cam:len(6), -- 1252
			cam:len(3) -- 1252
		), -- 1252
		Color(84, 88, 94, 255) -- 1253
	) -- 1253
	local eaveX0 = doorL - cam:len(9) -- 1255
	local eaveX1 = doorR + cam:len(9) -- 1256
	local eaveY = head + cam:len(8) -- 1257
	draw:drawRect( -- 1258
		Rect( -- 1258
			eaveX0, -- 1258
			eaveY, -- 1258
			eaveX1 - eaveX0, -- 1258
			cam:len(4) -- 1258
		), -- 1258
		Color(38, 44, 53, 255) -- 1258
	) -- 1258
	local r = eaveX0 + cam:len(3) -- 1259
	while r < eaveX1 do -- 1259
		draw:drawSegment( -- 1261
			Vec2(r, eaveY), -- 1261
			Vec2( -- 1261
				r, -- 1261
				eaveY + cam:len(4) -- 1261
			), -- 1261
			0.6, -- 1261
			Color(22, 26, 33, 150) -- 1261
		) -- 1261
		r = r + cam:len(7) -- 1262
	end -- 1262
	draw:drawSegment( -- 1264
		Vec2( -- 1264
			eaveX0, -- 1264
			eaveY + cam:len(4) -- 1264
		), -- 1264
		Vec2( -- 1264
			eaveX1, -- 1264
			eaveY + cam:len(4) -- 1264
		), -- 1264
		1.2, -- 1264
		Color(104, 112, 124, 210) -- 1265
	) -- 1265
	draw:drawRect( -- 1266
		Rect( -- 1266
			eaveX0 + cam:len(2), -- 1266
			eaveY - cam:len(3), -- 1266
			eaveX1 - eaveX0 - cam:len(4), -- 1266
			cam:len(3) -- 1266
		), -- 1266
		Color(50, 39, 29, 255) -- 1267
	) -- 1267
	local broomX = cam:sx(x0 + 146) -- 1269
	draw:drawSegment( -- 1270
		Vec2(broomX, base), -- 1270
		Vec2( -- 1270
			broomX + cam:len(4), -- 1270
			base + cam:len(30) -- 1270
		), -- 1270
		1.3, -- 1270
		Color(96, 74, 48, 240) -- 1271
	) -- 1271
	draw:drawSegment( -- 1272
		Vec2( -- 1272
			broomX + cam:len(1), -- 1272
			base + cam:len(6) -- 1272
		), -- 1272
		Vec2( -- 1272
			broomX + cam:len(9), -- 1272
			base + cam:len(2) -- 1272
		), -- 1272
		1.1, -- 1272
		Color(116, 92, 58, 220) -- 1273
	) -- 1273
	local jarX = cam:sx(x0 + 238) -- 1275
	draw:drawEllipse( -- 1276
		Vec2( -- 1276
			jarX, -- 1276
			base + cam:len(5) -- 1276
		), -- 1276
		cam:len(4.6), -- 1276
		cam:len(6), -- 1276
		Color(52, 48, 44, 255) -- 1276
	) -- 1276
	draw:drawEllipse( -- 1277
		Vec2( -- 1277
			jarX, -- 1277
			base + cam:len(11) -- 1277
		), -- 1277
		cam:len(2.2), -- 1277
		cam:len(1.2), -- 1277
		Color(26, 24, 22, 255) -- 1277
	) -- 1277
	local lx = cam:sx(x0 + 246) -- 1278
	local armY = cam:sy(64, depth) -- 1279
	local ly = cam:sy(54, depth) -- 1280
	draw:drawSegment( -- 1282
		Vec2( -- 1282
			lx - cam:len(14), -- 1282
			armY -- 1282
		), -- 1282
		Vec2(lx, armY), -- 1282
		1.5, -- 1282
		Color(52, 40, 30, 255) -- 1282
	) -- 1282
	draw:drawSegment( -- 1283
		Vec2( -- 1283
			lx - cam:len(14), -- 1283
			armY -- 1283
		), -- 1283
		Vec2( -- 1283
			lx - cam:len(14), -- 1283
			armY + cam:len(7) -- 1283
		), -- 1283
		1.1, -- 1283
		Color(56, 43, 32, 235) -- 1284
	) -- 1284
	draw:drawSegment( -- 1285
		Vec2(lx, armY), -- 1285
		Vec2( -- 1285
			lx, -- 1285
			ly + cam:len(8) -- 1285
		), -- 1285
		1, -- 1285
		Color(48, 38, 28, 255) -- 1285
	) -- 1285
	local flick = 0.84 + 0.16 * math.sin(time * 2.1 + 0.7) -- 1286
	fillRadialGlow( -- 1287
		glow, -- 1287
		lx, -- 1287
		ly, -- 1287
		cam:len(21) * flick, -- 1287
		cam:len(21) * flick, -- 1287
		Color(255, 202, 138, 44), -- 1288
		Color(255, 180, 96, 0), -- 1288
		10 -- 1288
	) -- 1288
	draw:drawPolygon( -- 1290
		{ -- 1290
			Vec2( -- 1291
				lx - cam:len(6), -- 1291
				ly + cam:len(7) -- 1291
			), -- 1291
			Vec2( -- 1291
				lx + cam:len(6), -- 1291
				ly + cam:len(7) -- 1291
			), -- 1291
			Vec2( -- 1292
				lx + cam:len(4), -- 1292
				ly + cam:len(10) -- 1292
			), -- 1292
			Vec2( -- 1292
				lx - cam:len(4), -- 1292
				ly + cam:len(10) -- 1292
			) -- 1292
		}, -- 1292
		Color(44, 36, 29, 255) -- 1293
	) -- 1293
	draw:drawRect( -- 1294
		Rect( -- 1294
			lx - cam:len(5), -- 1294
			ly - cam:len(2), -- 1294
			cam:len(10), -- 1294
			cam:len(9) -- 1294
		), -- 1294
		Color(226, 178, 114, 235) -- 1294
	) -- 1294
	draw:drawRect( -- 1295
		Rect( -- 1295
			lx - cam:len(3), -- 1295
			ly + cam:len(2), -- 1295
			cam:len(6), -- 1295
			cam:len(4) -- 1295
		), -- 1295
		Color(255, 228, 174, 245) -- 1295
	) -- 1295
	draw:drawSegment( -- 1296
		Vec2( -- 1296
			lx - cam:len(5), -- 1296
			ly - cam:len(2) -- 1296
		), -- 1296
		Vec2( -- 1296
			lx + cam:len(5), -- 1296
			ly - cam:len(2) -- 1296
		), -- 1296
		1, -- 1296
		Color(142, 102, 64, 225) -- 1297
	) -- 1297
	draw:drawSegment( -- 1298
		Vec2( -- 1298
			lx - cam:len(5), -- 1298
			ly - cam:len(2) -- 1298
		), -- 1298
		Vec2( -- 1298
			lx - cam:len(5), -- 1298
			ly + cam:len(6) -- 1298
		), -- 1298
		1, -- 1298
		Color(142, 102, 64, 205) -- 1299
	) -- 1299
	draw:drawSegment( -- 1300
		Vec2( -- 1300
			lx + cam:len(5), -- 1300
			ly - cam:len(2) -- 1300
		), -- 1300
		Vec2( -- 1300
			lx + cam:len(5), -- 1300
			ly + cam:len(6) -- 1300
		), -- 1300
		1, -- 1300
		Color(142, 102, 64, 205) -- 1301
	) -- 1301
	local shedA = x0 + 276 -- 1304
	local shedB = x0 + 396 -- 1305
	local shedX0 = cam:sx(shedA) -- 1306
	local shedX1 = cam:sx(shedB) -- 1307
	local shedEave = cam:sy(60, depth - 14) -- 1308
	local shedAttach = cam:sy(80, depth) -- 1309
	local shedL = cam:sx(shedA - 14) -- 1310
	local shedR = cam:sx(shedB + 14) -- 1311
	local shedBL = cam:sx(shedA + 5) -- 1312
	local shedBR = cam:sx(shedB - 5) -- 1313
	local postW = math.max( -- 1314
		3, -- 1314
		cam:len(7) -- 1314
	) -- 1314
	for ____, postX in ipairs({shedA + 1, shedB - 1}) do -- 1315
		local cx = cam:sx(postX) -- 1316
		fillVGradRect( -- 1317
			draw, -- 1317
			cx - postW * 0.5, -- 1317
			base, -- 1317
			postW, -- 1317
			shedEave - base, -- 1317
			Color(38, 30, 23, 255), -- 1318
			Color(78, 60, 44, 255) -- 1318
		) -- 1318
		draw:drawSegment( -- 1319
			Vec2(cx - postW * 0.5, base), -- 1319
			Vec2(cx - postW * 0.5, shedEave), -- 1319
			0.8, -- 1319
			Color(24, 18, 14, 215) -- 1320
		) -- 1320
		draw:drawSegment( -- 1321
			Vec2(cx + postW * 0.5, base), -- 1321
			Vec2(cx + postW * 0.5, shedEave), -- 1321
			0.8, -- 1321
			Color(92, 72, 52, 180) -- 1322
		) -- 1322
	end -- 1322
	local shedCols = math.max( -- 1325
		6, -- 1325
		math.min( -- 1325
			30, -- 1325
			math.floor((shedR - shedL) / math.max( -- 1325
				5, -- 1325
				cam:len(7) -- 1325
			) + 0.5) -- 1325
		) -- 1325
	) -- 1325
	local sc = 0 -- 1326
	do -- 1326
		sc = 0 -- 1327
		while sc < shedCols do -- 1327
			local f0 = sc / shedCols -- 1328
			local f1 = (sc + 1) / shedCols -- 1329
			local shade = sc % 2 == 0 and 1.14 or 0.82 -- 1330
			draw:drawPolygon( -- 1331
				{ -- 1331
					Vec2(shedL + (shedR - shedL) * f0, shedEave), -- 1332
					Vec2(shedL + (shedR - shedL) * f1, shedEave), -- 1333
					Vec2(shedBL + (shedBR - shedBL) * f1, shedAttach), -- 1334
					Vec2(shedBL + (shedBR - shedBL) * f0, shedAttach) -- 1335
				}, -- 1335
				Color( -- 1336
					math.floor(44 * shade + 0.5), -- 1336
					math.floor(50 * shade + 0.5), -- 1336
					math.floor(61 * shade + 0.5), -- 1336
					255 -- 1336
				) -- 1336
			) -- 1336
			sc = sc + 1 -- 1327
		end -- 1327
	end -- 1327
	draw:drawRect( -- 1339
		Rect( -- 1339
			shedL, -- 1339
			shedEave - cam:len(3.4), -- 1339
			shedR - shedL, -- 1339
			cam:len(3.4) -- 1339
		), -- 1339
		Color(50, 38, 28, 255) -- 1339
	) -- 1339
	draw:drawSegment( -- 1340
		Vec2(shedL, shedEave), -- 1340
		Vec2(shedR, shedEave), -- 1340
		1.2, -- 1340
		Color(104, 112, 124, 210) -- 1340
	) -- 1340
	draw:drawSegment( -- 1341
		Vec2( -- 1341
			shedL, -- 1341
			shedEave - cam:len(3.4) -- 1341
		), -- 1341
		Vec2( -- 1341
			shedR, -- 1341
			shedEave - cam:len(3.4) -- 1341
		), -- 1341
		0.9, -- 1341
		Color(26, 20, 16, 200) -- 1342
	) -- 1342
	local tile = shedL + cam:len(2) -- 1343
	while tile < shedR do -- 1343
		draw:drawEllipse( -- 1345
			Vec2( -- 1345
				tile, -- 1345
				shedEave - cam:len(0.8) -- 1345
			), -- 1345
			cam:len(1.7), -- 1345
			cam:len(1.4), -- 1345
			Color(74, 82, 93, 255) -- 1345
		) -- 1345
		tile = tile + cam:len(7) -- 1346
	end -- 1346
	draw:drawSegment( -- 1348
		Vec2(shedBL, shedAttach), -- 1348
		Vec2(shedBR, shedAttach), -- 1348
		1.1, -- 1348
		Color(24, 27, 33, 210) -- 1348
	) -- 1348
	local logRow = 0 -- 1350
	do -- 1350
		logRow = 0 -- 1351
		while logRow < 4 do -- 1351
			local logY = base + cam:len(4.2) + cam:len(6.4) * logRow -- 1352
			local count = 10 - logRow -- 1353
			local span = shedX1 - shedX0 - cam:len(24) -- 1354
			local n = 0 -- 1355
			do -- 1355
				n = 0 -- 1356
				while n < count do -- 1356
					local f = count <= 1 and 0.5 or n / (count - 1) -- 1357
					local cx = shedX0 + cam:len(12) + span * f + logRow % 2 * cam:len(2) -- 1358
					draw:drawEllipse( -- 1359
						Vec2(cx, logY), -- 1359
						cam:len(4.2), -- 1359
						cam:len(4), -- 1359
						Color(96, 75, 50, 255) -- 1359
					) -- 1359
					draw:drawEllipse( -- 1360
						Vec2(cx, logY), -- 1360
						cam:len(2.9), -- 1360
						cam:len(2.8), -- 1360
						Color(74, 56, 38, 255) -- 1360
					) -- 1360
					draw:drawEllipse( -- 1361
						Vec2(cx, logY), -- 1361
						cam:len(1.5), -- 1361
						cam:len(1.5), -- 1361
						Color(48, 36, 26, 255) -- 1361
					) -- 1361
					draw:drawEllipse( -- 1362
						Vec2( -- 1362
							cx + cam:len(0.9), -- 1362
							logY + cam:len(0.9) -- 1362
						), -- 1362
						cam:len(0.6), -- 1362
						cam:len(0.6), -- 1362
						Color(128, 104, 74, 190) -- 1363
					) -- 1363
					n = n + 1 -- 1356
				end -- 1356
			end -- 1356
			logRow = logRow + 1 -- 1351
		end -- 1351
	end -- 1351
	local basketX = cam:sx(x0 + 262) -- 1367
	draw:drawEllipse( -- 1368
		Vec2( -- 1368
			basketX, -- 1368
			base + cam:len(4) -- 1368
		), -- 1368
		cam:len(7), -- 1368
		cam:len(7), -- 1368
		Color(126, 104, 66, 255) -- 1368
	) -- 1368
	draw:drawEllipse( -- 1369
		Vec2( -- 1369
			basketX, -- 1369
			base + cam:len(9.5) -- 1369
		), -- 1369
		cam:len(5), -- 1369
		cam:len(2), -- 1369
		Color(58, 46, 30, 255) -- 1369
	) -- 1369
	draw:drawSegment( -- 1370
		Vec2( -- 1370
			basketX - cam:len(6), -- 1370
			base + cam:len(5.6) -- 1370
		), -- 1370
		Vec2( -- 1370
			basketX + cam:len(6), -- 1370
			base + cam:len(5.6) -- 1370
		), -- 1370
		0.8, -- 1371
		Color(92, 74, 46, 200) -- 1371
	) -- 1371
	local nicheX = cam:sx(x0 + 446) -- 1374
	local nicheW = cam:len(18) -- 1375
	draw:drawRect( -- 1376
		Rect( -- 1376
			nicheX - nicheW * 0.5, -- 1376
			cam:sy(30, depth), -- 1376
			nicheW, -- 1376
			cam:sy(52, depth) - cam:sy(30, depth) -- 1376
		), -- 1376
		Color(30, 25, 20, 255) -- 1377
	) -- 1377
	draw:drawRect( -- 1378
		Rect( -- 1378
			nicheX - nicheW * 0.5 - cam:len(2), -- 1378
			cam:sy(52, depth), -- 1378
			nicheW + cam:len(4), -- 1378
			cam:len(3) -- 1378
		), -- 1378
		Color(44, 46, 50, 255) -- 1379
	) -- 1379
	draw:drawRect( -- 1380
		Rect( -- 1380
			nicheX - cam:len(4), -- 1380
			cam:sy(36, depth), -- 1380
			cam:len(8), -- 1380
			cam:len(10) -- 1380
		), -- 1380
		Color(150, 60, 42, 225) -- 1380
	) -- 1380
	draw:drawEllipse( -- 1381
		Vec2( -- 1381
			nicheX, -- 1381
			cam:sy(31, depth) + cam:len(1) -- 1381
		), -- 1381
		cam:len(3.4), -- 1381
		cam:len(1.6), -- 1381
		Color(120, 108, 84, 255) -- 1381
	) -- 1381
end -- 1076
function StageRenderer.prototype.drawAlleyGate(self, draw, glow, p, cam, time) -- 1385
	local left -- 1392
	local right -- 1393
	local i = 0 -- 1394
	do -- 1394
		i = 0 -- 1395
		while i < #p.room.solids do -- 1395
			local s = p.room.solids[i + 1] -- 1396
			if s.id == "s3_gate_left" then -- 1396
				left = s -- 1398
			elseif s.id == "s3_gate_right" then -- 1398
				right = s -- 1400
			end -- 1400
			i = i + 1 -- 1395
		end -- 1395
	end -- 1395
	if left == nil or right == nil then -- 1395
		return -- 1404
	end -- 1404
	local d = left.depth ~= nil and (left.depth.min + left.depth.max) * 0.5 or LANE_DEPTH.upper -- 1406
	local lx0 = cam:sx(left.x) -- 1407
	local lx1 = cam:sx(left.x + left.w) -- 1408
	local rx0 = cam:sx(right.x) -- 1409
	local rx1 = cam:sx(right.x + right.w) -- 1410
	if rx1 < -40 or lx0 > cam.viewW + 40 then -- 1410
		return -- 1412
	end -- 1412
	local function py(h) -- 1414
		return cam:sy(h, d) -- 1414
	end -- 1414
	local flick = 0.86 + 0.14 * math.sin(time * 2.4) -- 1415
	local midX = (lx1 + rx0) * 0.5 -- 1416
	fillVGradRect( -- 1419
		draw, -- 1419
		lx1, -- 1419
		py(4), -- 1419
		rx0 - lx1, -- 1419
		py(112) - py(4), -- 1419
		Color(9, 9, 12, 255), -- 1420
		Color(28, 24, 22, 255) -- 1420
	) -- 1420
	draw:drawRect( -- 1421
		Rect( -- 1421
			lx1 + cam:len(3), -- 1421
			py(4), -- 1421
			rx0 - lx1 - cam:len(6), -- 1421
			cam:len(3) -- 1421
		), -- 1421
		Color(46, 37, 30, 255) -- 1422
	) -- 1422
	fillRadialGlow( -- 1423
		glow, -- 1423
		(lx1 + rx0) * 0.5, -- 1423
		py(44), -- 1423
		cam:len(38), -- 1423
		cam:len(52), -- 1423
		Color( -- 1424
			255, -- 1424
			198, -- 1424
			132, -- 1424
			math.floor(58 * flick + 0.5) -- 1424
		), -- 1424
		Color(255, 170, 92, 0), -- 1424
		12 -- 1424
	) -- 1424
	draw:drawRect( -- 1426
		Rect( -- 1426
			lx1 - cam:len(2), -- 1426
			py(0), -- 1426
			rx0 - lx1 + cam:len(4), -- 1426
			cam:len(5) -- 1426
		), -- 1426
		Color(64, 68, 74, 255) -- 1426
	) -- 1426
	draw:drawSegment( -- 1427
		Vec2( -- 1427
			lx1 - cam:len(2), -- 1427
			py(5) -- 1427
		), -- 1427
		Vec2( -- 1427
			rx0 + cam:len(2), -- 1427
			py(5) -- 1427
		), -- 1427
		1.2, -- 1427
		Color(122, 128, 134, 205) -- 1427
	) -- 1427
	draw:drawSegment( -- 1428
		Vec2( -- 1428
			lx1 - cam:len(2), -- 1428
			py(0) + 0.5 -- 1428
		), -- 1428
		Vec2( -- 1428
			rx0 + cam:len(2), -- 1428
			py(0) + 0.5 -- 1428
		), -- 1428
		1.2, -- 1428
		Color(20, 23, 28, 220) -- 1429
	) -- 1429
	for ____, post in ipairs({left, right}) do -- 1432
		local px0 = cam:sx(post.x) -- 1433
		local px1 = cam:sx(post.x + post.w) -- 1434
		local w = px1 - px0 -- 1435
		draw:drawRect( -- 1436
			Rect( -- 1436
				px0 - cam:len(3), -- 1436
				py(0), -- 1436
				w + cam:len(6), -- 1436
				cam:len(15) -- 1436
			), -- 1436
			Color(74, 80, 88, 255) -- 1436
		) -- 1436
		draw:drawRect( -- 1437
			Rect( -- 1437
				px0 - cam:len(1), -- 1437
				py(12), -- 1437
				w + cam:len(2), -- 1437
				cam:len(4) -- 1437
			), -- 1437
			Color(88, 94, 102, 255) -- 1437
		) -- 1437
		draw:drawSegment( -- 1438
			Vec2( -- 1438
				px0 - cam:len(3), -- 1438
				py(15) -- 1438
			), -- 1438
			Vec2( -- 1438
				px1 + cam:len(3), -- 1438
				py(15) -- 1438
			), -- 1438
			1.4, -- 1438
			Color(112, 118, 126, 230) -- 1439
		) -- 1439
		draw:drawSegment( -- 1440
			Vec2( -- 1440
				px0 - cam:len(3), -- 1440
				py(0) + 1 -- 1440
			), -- 1440
			Vec2( -- 1440
				px1 + cam:len(3), -- 1440
				py(0) + 1 -- 1440
			), -- 1440
			1.4, -- 1440
			Color(20, 23, 28, 220) -- 1441
		) -- 1441
		fillVGradRect( -- 1442
			draw, -- 1442
			px0, -- 1442
			py(14), -- 1442
			w, -- 1442
			py(110) - py(14), -- 1442
			Color(52, 32, 25, 255), -- 1443
			Color(94, 58, 43, 255) -- 1443
		) -- 1443
		draw:drawSegment( -- 1444
			Vec2( -- 1444
				px0, -- 1444
				py(14) -- 1444
			), -- 1444
			Vec2( -- 1444
				px0, -- 1444
				py(110) -- 1444
			), -- 1444
			1, -- 1444
			Color(26, 16, 12, 225) -- 1444
		) -- 1444
		draw:drawSegment( -- 1445
			Vec2( -- 1445
				px0 + 1.5, -- 1445
				py(14) -- 1445
			), -- 1445
			Vec2( -- 1445
				px0 + 1.5, -- 1445
				py(110) -- 1445
			), -- 1445
			1.4, -- 1445
			Color(120, 76, 55, 150) -- 1445
		) -- 1445
		draw:drawSegment( -- 1446
			Vec2( -- 1446
				px1, -- 1446
				py(14) -- 1446
			), -- 1446
			Vec2( -- 1446
				px1, -- 1446
				py(110) -- 1446
			), -- 1446
			1, -- 1446
			Color(30, 18, 13, 215) -- 1446
		) -- 1446
		for ____, band in ipairs({46, 78}) do -- 1447
			draw:drawRect( -- 1448
				Rect( -- 1448
					px0 - cam:len(1), -- 1448
					py(band), -- 1448
					w + cam:len(2), -- 1448
					cam:len(2.6) -- 1448
				), -- 1448
				Color(44, 42, 44, 255) -- 1448
			) -- 1448
			draw:drawSegment( -- 1449
				Vec2( -- 1449
					px0 - cam:len(1), -- 1449
					py(band) + 1 -- 1449
				), -- 1449
				Vec2( -- 1449
					px1 + cam:len(1), -- 1449
					py(band) + 1 -- 1449
				), -- 1449
				0.8, -- 1449
				Color(108, 104, 100, 160) -- 1450
			) -- 1450
		end -- 1450
		draw:drawRect( -- 1452
			Rect( -- 1452
				px0 - cam:len(5), -- 1452
				py(110), -- 1452
				w + cam:len(10), -- 1452
				cam:len(8) -- 1452
			), -- 1452
			Color(64, 47, 35, 255) -- 1452
		) -- 1452
		draw:drawSegment( -- 1453
			Vec2( -- 1453
				px0 - cam:len(5), -- 1453
				py(118) -- 1453
			), -- 1453
			Vec2( -- 1453
				px1 + cam:len(5), -- 1453
				py(118) -- 1453
			), -- 1453
			1.2, -- 1453
			Color(114, 90, 63, 235) -- 1454
		) -- 1454
		draw:drawSegment( -- 1455
			Vec2( -- 1455
				px0 - cam:len(5), -- 1455
				py(110) + 1 -- 1455
			), -- 1455
			Vec2( -- 1455
				px1 + cam:len(5), -- 1455
				py(110) + 1 -- 1455
			), -- 1455
			1, -- 1455
			Color(24, 16, 12, 200) -- 1456
		) -- 1456
	end -- 1456
	local beamL = lx0 - cam:len(7) -- 1460
	local beamR = rx1 + cam:len(7) -- 1461
	draw:drawRect( -- 1462
		Rect( -- 1462
			beamL, -- 1462
			py(118), -- 1462
			beamR - beamL, -- 1462
			cam:len(9) -- 1462
		), -- 1462
		Color(46, 32, 24, 255) -- 1462
	) -- 1462
	draw:drawSegment( -- 1463
		Vec2( -- 1463
			beamL, -- 1463
			py(127) -- 1463
		), -- 1463
		Vec2( -- 1463
			beamR, -- 1463
			py(127) -- 1463
		), -- 1463
		1.3, -- 1463
		Color(116, 88, 60, 235) -- 1463
	) -- 1463
	draw:drawSegment( -- 1464
		Vec2( -- 1464
			beamL, -- 1464
			py(118) + 1 -- 1464
		), -- 1464
		Vec2( -- 1464
			beamR, -- 1464
			py(118) + 1 -- 1464
		), -- 1464
		1, -- 1464
		Color(18, 12, 10, 215) -- 1464
	) -- 1464
	draw:drawRect( -- 1465
		Rect( -- 1465
			midX - cam:len(9), -- 1465
			py(104), -- 1465
			cam:len(18), -- 1465
			cam:len(4) -- 1465
		), -- 1465
		Color(58, 42, 30, 255) -- 1465
	) -- 1465
	local plaqueL = lx1 + cam:len(2) -- 1467
	local plaqueR = rx0 - cam:len(2) -- 1468
	if plaqueR - plaqueL > cam:len(10) then -- 1468
		draw:drawRect( -- 1470
			Rect( -- 1470
				plaqueL, -- 1470
				py(112), -- 1470
				plaqueR - plaqueL, -- 1470
				cam:len(15) -- 1470
			), -- 1470
			Color(32, 26, 22, 255) -- 1470
		) -- 1470
		draw:drawSegment( -- 1471
			Vec2( -- 1471
				plaqueL, -- 1471
				py(127) -- 1471
			), -- 1471
			Vec2( -- 1471
				plaqueR, -- 1471
				py(127) -- 1471
			), -- 1471
			1, -- 1471
			Color(146, 122, 88, 210) -- 1471
		) -- 1471
		draw:drawSegment( -- 1472
			Vec2( -- 1472
				plaqueL, -- 1472
				py(112) -- 1472
			), -- 1472
			Vec2( -- 1472
				plaqueR, -- 1472
				py(112) -- 1472
			), -- 1472
			0.8, -- 1472
			Color(14, 11, 9, 200) -- 1472
		) -- 1472
		local g = 0 -- 1473
		do -- 1473
			g = 0 -- 1474
			while g < 3 do -- 1474
				local gx = plaqueL + (plaqueR - plaqueL) * (g + 1) / 4 -- 1475
				draw:drawRect( -- 1476
					Rect( -- 1476
						gx - cam:len(1.6), -- 1476
						py(115.5), -- 1476
						cam:len(3.2), -- 1476
						cam:len(7) -- 1476
					), -- 1476
					Color(172, 140, 92, 165) -- 1477
				) -- 1477
				g = g + 1 -- 1474
			end -- 1474
		end -- 1474
	end -- 1474
	local eaveY = cam:sy(134, d - 7) -- 1482
	local ridgeY = cam:sy(166, d + 7) -- 1483
	local ex0 = lx0 - cam:len(22) -- 1484
	local ex1 = rx1 + cam:len(22) -- 1485
	local rx0w = lx0 + cam:len(6) -- 1486
	local rx1w = rx1 - cam:len(6) -- 1487
	draw:drawRect( -- 1488
		Rect( -- 1488
			lx0 - cam:len(4), -- 1488
			py(127), -- 1488
			rx1 - lx0 + cam:len(8), -- 1488
			eaveY - py(127) -- 1488
		), -- 1488
		Color(20, 16, 14, 205) -- 1489
	) -- 1489
	local cols = math.max( -- 1490
		8, -- 1490
		math.min( -- 1490
			40, -- 1490
			math.floor((ex1 - ex0) / math.max( -- 1490
				6, -- 1490
				cam:len(8) -- 1490
			) + 0.5) -- 1490
		) -- 1490
	) -- 1490
	local m = 0 -- 1491
	do -- 1491
		m = 0 -- 1492
		while m < cols do -- 1492
			local f0 = m / cols -- 1493
			local f1 = (m + 1) / cols -- 1494
			local shade = m % 2 == 0 and 1.12 or 0.8 -- 1495
			draw:drawPolygon( -- 1496
				{ -- 1496
					Vec2(ex0 + (ex1 - ex0) * f0, eaveY), -- 1497
					Vec2(ex0 + (ex1 - ex0) * f1, eaveY), -- 1498
					Vec2(rx0w + (rx1w - rx0w) * f1, ridgeY), -- 1499
					Vec2(rx0w + (rx1w - rx0w) * f0, ridgeY) -- 1500
				}, -- 1500
				Color( -- 1501
					math.floor(46 * shade + 0.5), -- 1501
					math.floor(52 * shade + 0.5), -- 1501
					math.floor(63 * shade + 0.5), -- 1501
					255 -- 1501
				) -- 1501
			) -- 1501
			m = m + 1 -- 1492
		end -- 1492
	end -- 1492
	do -- 1492
		m = 1 -- 1503
		while m < 4 do -- 1503
			local f = m / 4 -- 1504
			draw:drawSegment( -- 1505
				Vec2(ex0 + (rx0w - ex0) * f, eaveY + (ridgeY - eaveY) * f), -- 1506
				Vec2(ex1 + (rx1w - ex1) * f, eaveY + (ridgeY - eaveY) * f), -- 1507
				0.7, -- 1508
				Color(26, 31, 39, 185) -- 1508
			) -- 1508
			m = m + 1 -- 1503
		end -- 1503
	end -- 1503
	draw:drawRect( -- 1511
		Rect( -- 1511
			ex0, -- 1511
			eaveY - cam:len(4), -- 1511
			ex1 - ex0, -- 1511
			cam:len(4) -- 1511
		), -- 1511
		Color(48, 36, 27, 255) -- 1511
	) -- 1511
	draw:drawSegment( -- 1512
		Vec2( -- 1512
			ex0, -- 1512
			eaveY - cam:len(4) -- 1512
		), -- 1512
		Vec2( -- 1512
			ex1, -- 1512
			eaveY - cam:len(4) -- 1512
		), -- 1512
		1, -- 1512
		Color(104, 84, 60, 210) -- 1512
	) -- 1512
	draw:drawSegment( -- 1513
		Vec2(ex0, eaveY), -- 1513
		Vec2(ex1, eaveY), -- 1513
		1.3, -- 1513
		Color(98, 106, 118, 215) -- 1513
	) -- 1513
	do -- 1513
		m = 0 -- 1514
		while m <= cols do -- 1514
			local f = m / cols -- 1515
			local wx = ex0 + (ex1 - ex0) * f -- 1516
			draw:drawEllipse( -- 1517
				Vec2( -- 1517
					wx, -- 1517
					eaveY - cam:len(1.1) -- 1517
				), -- 1517
				cam:len(1.9), -- 1517
				cam:len(1.7), -- 1517
				Color(72, 80, 91, 255) -- 1517
			) -- 1517
			draw:drawEllipse( -- 1518
				Vec2( -- 1518
					wx, -- 1518
					eaveY - cam:len(1.4) -- 1518
				), -- 1518
				cam:len(0.9), -- 1518
				cam:len(0.8), -- 1518
				Color(36, 42, 52, 255) -- 1518
			) -- 1518
			m = m + 2 -- 1514
		end -- 1514
	end -- 1514
	draw:drawPolygon( -- 1521
		{ -- 1521
			Vec2(ex0, eaveY), -- 1522
			Vec2( -- 1522
				ex0 - cam:len(11), -- 1522
				eaveY + cam:len(10) -- 1522
			), -- 1522
			Vec2( -- 1522
				ex0 - cam:len(3), -- 1522
				eaveY + cam:len(6) -- 1522
			), -- 1522
			Vec2( -- 1523
				ex0 + cam:len(6), -- 1523
				eaveY + cam:len(1) -- 1523
			) -- 1523
		}, -- 1523
		Color(40, 46, 56, 255) -- 1524
	) -- 1524
	draw:drawPolygon( -- 1525
		{ -- 1525
			Vec2(ex1, eaveY), -- 1526
			Vec2( -- 1526
				ex1 + cam:len(11), -- 1526
				eaveY + cam:len(10) -- 1526
			), -- 1526
			Vec2( -- 1526
				ex1 + cam:len(3), -- 1526
				eaveY + cam:len(6) -- 1526
			), -- 1526
			Vec2( -- 1527
				ex1 - cam:len(6), -- 1527
				eaveY + cam:len(1) -- 1527
			) -- 1527
		}, -- 1527
		Color(40, 46, 56, 255) -- 1528
	) -- 1528
	draw:drawRect( -- 1530
		Rect( -- 1530
			rx0w - cam:len(2), -- 1530
			ridgeY - cam:len(1), -- 1530
			rx1w - rx0w + cam:len(4), -- 1530
			cam:len(5) -- 1530
		), -- 1530
		Color(34, 39, 48, 255) -- 1531
	) -- 1531
	draw:drawSegment( -- 1532
		Vec2( -- 1532
			rx0w - cam:len(2), -- 1532
			ridgeY + cam:len(4) -- 1532
		), -- 1532
		Vec2( -- 1532
			rx1w + cam:len(2), -- 1532
			ridgeY + cam:len(4) -- 1532
		), -- 1532
		1.5, -- 1532
		Color(104, 112, 124, 225) -- 1533
	) -- 1533
	local leafTopY = py(102) -- 1536
	local leafBotY = py(2) -- 1537
	draw:drawPolygon( -- 1539
		{ -- 1539
			Vec2( -- 1540
				lx1 + cam:len(1), -- 1540
				leafBotY -- 1540
			), -- 1540
			Vec2( -- 1540
				lx1 + cam:len(7), -- 1540
				leafBotY -- 1540
			), -- 1540
			Vec2( -- 1541
				lx1 + cam:len(5), -- 1541
				leafTopY -- 1541
			), -- 1541
			Vec2( -- 1541
				lx1 + cam:len(1), -- 1541
				leafTopY -- 1541
			) -- 1541
		}, -- 1541
		Color(38, 27, 21, 255) -- 1542
	) -- 1542
	draw:drawSegment( -- 1543
		Vec2( -- 1543
			lx1 + cam:len(1), -- 1543
			leafBotY -- 1543
		), -- 1543
		Vec2( -- 1543
			lx1 + cam:len(1), -- 1543
			leafTopY -- 1543
		), -- 1543
		0.9, -- 1543
		Color(22, 15, 11, 230) -- 1544
	) -- 1544
	draw:drawSegment( -- 1545
		Vec2( -- 1545
			lx1 + cam:len(7), -- 1545
			leafBotY -- 1545
		), -- 1545
		Vec2( -- 1545
			lx1 + cam:len(5), -- 1545
			leafTopY -- 1545
		), -- 1545
		0.8, -- 1545
		Color(84, 62, 44, 190) -- 1546
	) -- 1546
	draw:drawPolygon( -- 1548
		{ -- 1548
			Vec2( -- 1549
				rx0 - cam:len(12), -- 1549
				leafBotY -- 1549
			), -- 1549
			Vec2( -- 1549
				rx0 - cam:len(1), -- 1549
				leafBotY -- 1549
			), -- 1549
			Vec2( -- 1550
				rx0 - cam:len(3), -- 1550
				leafTopY -- 1550
			), -- 1550
			Vec2( -- 1550
				rx0 - cam:len(9), -- 1550
				leafTopY -- 1550
			) -- 1550
		}, -- 1550
		Color(54, 39, 29, 255) -- 1551
	) -- 1551
	draw:drawSegment( -- 1552
		Vec2( -- 1552
			rx0 - cam:len(12), -- 1552
			leafBotY -- 1552
		), -- 1552
		Vec2( -- 1552
			rx0 - cam:len(9), -- 1552
			leafTopY -- 1552
		), -- 1552
		0.9, -- 1552
		Color(26, 18, 13, 225) -- 1553
	) -- 1553
	draw:drawSegment( -- 1554
		Vec2( -- 1554
			rx0 - cam:len(1), -- 1554
			leafBotY -- 1554
		), -- 1554
		Vec2( -- 1554
			rx0 - cam:len(3), -- 1554
			leafTopY -- 1554
		), -- 1554
		0.9, -- 1554
		Color(112, 82, 58, 200) -- 1555
	) -- 1555
	local dr = 0 -- 1556
	do -- 1556
		dr = 1 -- 1557
		while dr < 3 do -- 1557
			local yy = leafBotY + (leafTopY - leafBotY) * dr / 3 -- 1558
			draw:drawSegment( -- 1559
				Vec2( -- 1559
					rx0 - cam:len(11), -- 1559
					yy -- 1559
				), -- 1559
				Vec2( -- 1559
					rx0 - cam:len(2), -- 1559
					yy -- 1559
				), -- 1559
				0.8, -- 1559
				Color(32, 23, 17, 200) -- 1560
			) -- 1560
			dr = dr + 1 -- 1557
		end -- 1557
	end -- 1557
	draw:drawEllipse( -- 1563
		Vec2( -- 1563
			rx0 - cam:len(6), -- 1563
			py(56) -- 1563
		), -- 1563
		cam:len(1.5), -- 1563
		cam:len(1.5), -- 1563
		Color(150, 124, 84, 240) -- 1563
	) -- 1563
	draw:drawEllipse( -- 1564
		Vec2( -- 1564
			rx0 - cam:len(6), -- 1564
			py(78) -- 1564
		), -- 1564
		cam:len(0.9), -- 1564
		cam:len(0.9), -- 1564
		Color(120, 98, 68, 200) -- 1564
	) -- 1564
	draw:drawEllipse( -- 1565
		Vec2( -- 1565
			rx0 - cam:len(6), -- 1565
			py(34) -- 1565
		), -- 1565
		cam:len(0.9), -- 1565
		cam:len(0.9), -- 1565
		Color(120, 98, 68, 200) -- 1565
	) -- 1565
	fillRadialGlow( -- 1568
		glow, -- 1568
		(lx1 + rx0) * 0.5, -- 1568
		py(7), -- 1568
		cam:len(48), -- 1568
		cam:len(13), -- 1568
		Color( -- 1569
			255, -- 1569
			200, -- 1569
			138, -- 1569
			math.floor(30 * flick + 0.5) -- 1569
		), -- 1569
		Color(255, 186, 104, 0), -- 1569
		10 -- 1569
	) -- 1569
	local lampX = lx1 - cam:len(4) -- 1571
	local lampY = py(96) -- 1572
	draw:drawSegment( -- 1573
		Vec2( -- 1573
			lampX, -- 1573
			py(118) -- 1573
		), -- 1573
		Vec2( -- 1573
			lampX, -- 1573
			lampY + cam:len(7) -- 1573
		), -- 1573
		1, -- 1573
		Color(40, 32, 26, 255) -- 1573
	) -- 1573
	fillRadialGlow( -- 1574
		glow, -- 1574
		lampX, -- 1574
		lampY, -- 1574
		cam:len(30) * flick, -- 1574
		cam:len(30) * flick, -- 1574
		Color(255, 200, 132, 58), -- 1575
		Color(255, 170, 88, 0), -- 1575
		10 -- 1575
	) -- 1575
	draw:drawEllipse( -- 1576
		Vec2(lampX, lampY), -- 1576
		cam:len(5), -- 1576
		cam:len(6.4), -- 1576
		Color(198, 80, 58, 245) -- 1576
	) -- 1576
	draw:drawRect( -- 1577
		Rect( -- 1577
			lampX - cam:len(2.4), -- 1577
			lampY + cam:len(5), -- 1577
			cam:len(4.8), -- 1577
			cam:len(1.8) -- 1577
		), -- 1577
		Color(200, 162, 94, 245) -- 1578
	) -- 1578
	draw:drawRect( -- 1579
		Rect( -- 1579
			lampX - cam:len(2.4), -- 1579
			lampY - cam:len(7), -- 1579
			cam:len(4.8), -- 1579
			cam:len(1.8) -- 1579
		), -- 1579
		Color(200, 162, 94, 245) -- 1580
	) -- 1580
	draw:drawSegment( -- 1581
		Vec2( -- 1581
			lampX, -- 1581
			lampY - cam:len(6) -- 1581
		), -- 1581
		Vec2( -- 1581
			lampX, -- 1581
			lampY + cam:len(7) -- 1581
		), -- 1581
		0.6, -- 1581
		Color(152, 54, 42, 200) -- 1581
	) -- 1581
	draw:drawSegment( -- 1582
		Vec2( -- 1582
			lampX - cam:len(4), -- 1582
			lampY + cam:len(2) -- 1582
		), -- 1582
		Vec2( -- 1582
			lampX - cam:len(4), -- 1582
			lampY - cam:len(4) -- 1582
		), -- 1582
		0.6, -- 1582
		Color(152, 54, 42, 170) -- 1583
	) -- 1583
	draw:drawSegment( -- 1584
		Vec2( -- 1584
			lampX + cam:len(4), -- 1584
			lampY + cam:len(2) -- 1584
		), -- 1584
		Vec2( -- 1584
			lampX + cam:len(4), -- 1584
			lampY - cam:len(4) -- 1584
		), -- 1584
		0.6, -- 1584
		Color(152, 54, 42, 170) -- 1585
	) -- 1585
end -- 1385
function StageRenderer.prototype.drawAlleyDressing(self, draw, glow, cam, p) -- 1589
	local ox = p.ox -- 1596
	local backY = cam:sy(0, p.room.depth ~= nil and p.room.depth.max or 44) -- 1597
	local bandX0 = cam:sx(ox + 540) -- 1598
	local bandX1 = cam:sx(ox + 1240) -- 1599
	if bandX1 > bandX0 then -- 1599
		fillVGradRect( -- 1601
			draw, -- 1601
			bandX0, -- 1601
			backY - cam:len(20), -- 1601
			bandX1 - bandX0, -- 1601
			cam:len(20), -- 1601
			Color(6, 8, 12, 132), -- 1602
			Color(6, 8, 12, 0) -- 1602
		) -- 1602
	end -- 1602
	local i = 0 -- 1606
	do -- 1606
		i = 0 -- 1607
		while i < 16 do -- 1607
			local wx = 540 + hash01(i * 4.3 + 1) * 200 -- 1608
			local dep = -40 + hash01(i * 9.1 + 2) * 26 -- 1609
			local sx = cam:sx(ox + wx) -- 1610
			local sy = cam:sy(1, dep) -- 1611
			local dir = hash01(i * 2.7) > 0.5 and 1 or -1 -- 1612
			draw:drawSegment( -- 1613
				Vec2(sx, sy), -- 1613
				Vec2( -- 1613
					sx + dir * cam:len(5 + hash01(i) * 4), -- 1613
					sy + cam:len(1.4) -- 1613
				), -- 1613
				0.9, -- 1614
				Color(146, 126, 88, 170) -- 1614
			) -- 1614
			i = i + 1 -- 1607
		end -- 1607
	end -- 1607
	local px = cam:sx(ox + 800) -- 1618
	local py = cam:sy(0, -12) -- 1619
	draw:drawEllipse( -- 1620
		Vec2(px, py), -- 1620
		cam:len(46), -- 1620
		cam:len(8), -- 1620
		Color(20, 28, 38, 200) -- 1620
	) -- 1620
	draw:drawSegment( -- 1621
		Vec2( -- 1621
			px - cam:len(30), -- 1621
			py + cam:len(1.5) -- 1621
		), -- 1621
		Vec2( -- 1621
			px + cam:len(16), -- 1621
			py + cam:len(1.5) -- 1621
		), -- 1621
		1, -- 1622
		Color(126, 150, 168, 90) -- 1622
	) -- 1622
	draw:drawSegment( -- 1623
		Vec2( -- 1623
			px - cam:len(8), -- 1623
			py + cam:len(3.4) -- 1623
		), -- 1623
		Vec2( -- 1623
			px + cam:len(30), -- 1623
			py + cam:len(3.4) -- 1623
		), -- 1623
		0.8, -- 1624
		Color(126, 150, 168, 54) -- 1624
	) -- 1624
	fillRadialGlow( -- 1625
		glow, -- 1625
		px, -- 1625
		py, -- 1625
		cam:len(30), -- 1625
		cam:len(9), -- 1625
		Color(120, 150, 178, 26), -- 1625
		Color(120, 150, 178, 0), -- 1625
		8 -- 1625
	) -- 1625
	local wx0 = ox + 524 -- 1628
	local cxp = cam:sx(wx0) -- 1629
	local cyp = cam:sy(17, 0) -- 1630
	draw:drawEllipse( -- 1631
		Vec2(cxp, cyp), -- 1631
		cam:len(19), -- 1631
		cam:len(19), -- 1631
		Color(44, 34, 26, 255) -- 1631
	) -- 1631
	draw:drawEllipse( -- 1632
		Vec2(cxp, cyp), -- 1632
		cam:len(14), -- 1632
		cam:len(14), -- 1632
		Color(19, 21, 28, 255) -- 1632
	) -- 1632
	local sp = 0 -- 1633
	do -- 1633
		sp = 0 -- 1634
		while sp < 6 do -- 1634
			local a = sp * math.pi / 3 + 0.3 -- 1635
			draw:drawSegment( -- 1636
				Vec2(cxp, cyp), -- 1636
				Vec2( -- 1637
					cxp + math.cos(a) * cam:len(16), -- 1637
					cyp + math.sin(a) * cam:len(16) -- 1637
				), -- 1637
				1.1, -- 1637
				Color(72, 56, 42, 255) -- 1638
			) -- 1638
			sp = sp + 1 -- 1634
		end -- 1634
	end -- 1634
	draw:drawRect( -- 1640
		Rect( -- 1640
			cxp - cam:len(3), -- 1640
			cyp - cam:len(3), -- 1640
			cam:len(6), -- 1640
			cam:len(6) -- 1640
		), -- 1640
		Color(88, 70, 50, 255) -- 1640
	) -- 1640
	local function barrel(wx, scale) -- 1643
		local cx = cam:sx(ox + wx) -- 1644
		local foot = cam:sy(0, 3) -- 1645
		local bw = cam:len(9 * scale) -- 1646
		local bh = cam:len(15 * scale) -- 1647
		fillVGradRect( -- 1648
			draw, -- 1648
			cx - bw * 0.5, -- 1648
			foot, -- 1648
			bw, -- 1648
			bh, -- 1648
			Color(42, 32, 25, 255), -- 1649
			Color(74, 55, 41, 255) -- 1649
		) -- 1649
		draw:drawEllipse( -- 1650
			Vec2(cx, foot + bh), -- 1650
			bw * 0.5, -- 1650
			cam:len(2.1), -- 1650
			Color(64, 49, 36, 255) -- 1650
		) -- 1650
		draw:drawEllipse( -- 1651
			Vec2(cx, foot), -- 1651
			bw * 0.52, -- 1651
			cam:len(1.8), -- 1651
			Color(30, 24, 19, 255) -- 1651
		) -- 1651
		draw:drawSegment( -- 1652
			Vec2(cx - bw * 0.5, foot + bh * 0.26), -- 1652
			Vec2(cx + bw * 0.5, foot + bh * 0.26), -- 1652
			math.max( -- 1653
				1.4, -- 1653
				cam:len(1.5) -- 1653
			), -- 1653
			Color(28, 22, 17, 235) -- 1653
		) -- 1653
		draw:drawSegment( -- 1654
			Vec2(cx - bw * 0.5, foot + bh * 0.7), -- 1654
			Vec2(cx + bw * 0.5, foot + bh * 0.7), -- 1654
			math.max( -- 1655
				1.4, -- 1655
				cam:len(1.5) -- 1655
			), -- 1655
			Color(28, 22, 17, 235) -- 1655
		) -- 1655
		draw:drawSegment( -- 1656
			Vec2(cx - bw * 0.5 + 1, foot + 1), -- 1656
			Vec2(cx - bw * 0.5 + 1, foot + bh - 1), -- 1656
			0.8, -- 1656
			Color(26, 20, 16, 210) -- 1657
		) -- 1657
	end -- 1643
	local function crate(wx, wy, ww, hh, dep) -- 1659
		local x0 = cam:sx(ox + wx) -- 1660
		local y0 = cam:sy(wy, dep) -- 1661
		local pw = cam:len(ww) -- 1662
		local ph = cam:len(hh) -- 1663
		fillVGradRect( -- 1664
			draw, -- 1664
			x0, -- 1664
			y0, -- 1664
			pw, -- 1664
			ph, -- 1664
			Color(56, 42, 30, 255), -- 1664
			Color(86, 65, 46, 255) -- 1664
		) -- 1664
		draw:drawRect( -- 1665
			Rect( -- 1665
				x0, -- 1665
				y0 + ph - cam:len(1.8), -- 1665
				pw, -- 1665
				cam:len(1.8) -- 1665
			), -- 1665
			Color(100, 77, 54, 255) -- 1665
		) -- 1665
		draw:drawSegment( -- 1666
			Vec2(x0, y0), -- 1666
			Vec2(x0, y0 + ph), -- 1666
			0.9, -- 1666
			Color(30, 23, 17, 225) -- 1666
		) -- 1666
		draw:drawSegment( -- 1667
			Vec2(x0 + pw, y0), -- 1667
			Vec2(x0 + pw, y0 + ph), -- 1667
			0.9, -- 1667
			Color(30, 23, 17, 225) -- 1667
		) -- 1667
		draw:drawSegment( -- 1668
			Vec2(x0, y0 + ph * 0.52), -- 1668
			Vec2(x0 + pw, y0 + ph * 0.52), -- 1668
			0.7, -- 1668
			Color(42, 31, 22, 175) -- 1668
		) -- 1668
		draw:drawSegment( -- 1669
			Vec2(x0 + 1, y0 + 1), -- 1669
			Vec2(x0 + pw - 1, y0 + ph - 1), -- 1669
			0.7, -- 1669
			Color(46, 34, 24, 130) -- 1669
		) -- 1669
	end -- 1659
	barrel(412, 1) -- 1671
	barrel(429, 0.9) -- 1672
	crate( -- 1673
		458, -- 1673
		0, -- 1673
		26, -- 1673
		19, -- 1673
		4 -- 1673
	) -- 1673
	crate( -- 1674
		463, -- 1674
		19, -- 1674
		21, -- 1674
		16, -- 1674
		4 -- 1674
	) -- 1674
	crate( -- 1675
		486, -- 1675
		64, -- 1675
		24, -- 1675
		17, -- 1675
		24 -- 1675
	) -- 1675
	crate( -- 1676
		492, -- 1676
		81, -- 1676
		19, -- 1676
		14, -- 1676
		24 -- 1676
	) -- 1676
	local rx = cam:sx(ox + 516) -- 1678
	local ry = cam:sy(0, 4) -- 1679
	draw:drawEllipse( -- 1680
		Vec2( -- 1680
			rx, -- 1680
			ry + cam:len(1.6) -- 1680
		), -- 1680
		cam:len(10), -- 1680
		cam:len(4.4), -- 1680
		Color(96, 77, 52, 255) -- 1680
	) -- 1680
	draw:drawEllipse( -- 1681
		Vec2( -- 1681
			rx, -- 1681
			ry + cam:len(2.4) -- 1681
		), -- 1681
		cam:len(7), -- 1681
		cam:len(2.8), -- 1681
		Color(30, 27, 25, 255) -- 1681
	) -- 1681
	draw:drawEllipse( -- 1682
		Vec2( -- 1682
			rx, -- 1682
			ry + cam:len(3.2) -- 1682
		), -- 1682
		cam:len(3.6), -- 1682
		cam:len(1.2), -- 1682
		Color(96, 77, 52, 255) -- 1682
	) -- 1682
	local jx = cam:sx(ox + 1150) -- 1685
	local jy = cam:sy(0, 34) -- 1686
	draw:drawEllipse( -- 1687
		Vec2( -- 1687
			jx, -- 1687
			jy + cam:len(1) -- 1687
		), -- 1687
		cam:len(13), -- 1687
		cam:len(16), -- 1687
		Color(54, 60, 68, 255) -- 1687
	) -- 1687
	draw:drawEllipse( -- 1688
		Vec2( -- 1688
			jx + cam:len(3), -- 1688
			jy + cam:len(1) -- 1688
		), -- 1688
		cam:len(9), -- 1688
		cam:len(13), -- 1688
		Color(40, 46, 54, 255) -- 1688
	) -- 1688
	draw:drawEllipse( -- 1689
		Vec2( -- 1689
			jx, -- 1689
			jy + cam:len(16) -- 1689
		), -- 1689
		cam:len(10.5), -- 1689
		cam:len(4.2), -- 1689
		Color(76, 82, 90, 255) -- 1689
	) -- 1689
	draw:drawEllipse( -- 1690
		Vec2( -- 1690
			jx, -- 1690
			jy + cam:len(16) -- 1690
		), -- 1690
		cam:len(8), -- 1690
		cam:len(3), -- 1690
		Color(24, 30, 37, 255) -- 1690
	) -- 1690
	draw:drawSegment( -- 1691
		Vec2( -- 1691
			jx - cam:len(9), -- 1691
			jy + cam:len(8) -- 1691
		), -- 1691
		Vec2( -- 1691
			jx - cam:len(4), -- 1691
			jy + cam:len(12) -- 1691
		), -- 1691
		1.4, -- 1691
		Color(98, 106, 114, 120) -- 1692
	) -- 1692
	draw:drawEllipse( -- 1693
		Vec2(jx, jy), -- 1693
		cam:len(13), -- 1693
		cam:len(3), -- 1693
		Color(30, 36, 44, 210) -- 1693
	) -- 1693
end -- 1589
function StageRenderer.prototype.isSolidActive(self, p, s) -- 1697
	local matched = false -- 1698
	local anyVisible = false -- 1699
	local i = 0 -- 1700
	do -- 1700
		i = 0 -- 1701
		while i < #p.boxes do -- 1701
			local b = p.boxes[i + 1] -- 1702
			local sameId = s.id ~= nil and b.id == s.id -- 1703
			local sameGeom = math.abs(b.x0 - s.x) < 0.5 and math.abs(b.y0 - s.y) < 0.5 and math.abs(b.x1 - b.x0 - s.w) < 0.5 and math.abs(b.y1 - b.y0 - s.h) < 0.5 and (s.depth == nil or b.depth ~= nil and math.abs(b.depth.min - s.depth.min) < 0.5) -- 1704
			if sameId or sameGeom then -- 1704
				matched = true -- 1708
				if b.broken ~= true and b.hidden ~= true then -- 1708
					anyVisible = true -- 1710
				end -- 1710
			end -- 1710
			i = i + 1 -- 1701
		end -- 1701
	end -- 1701
	return not matched or anyVisible -- 1714
end -- 1697
function StageRenderer.prototype.drawSolids(self, fgDraw, fgGlow, assets, p, cam, theme, time, occlusion, fadeDt) -- 1717
	local i = 0 -- 1728
	do -- 1728
		i = 0 -- 1729
		while i < #p.room.solids do -- 1729
			do -- 1729
				local s = p.room.solids[i + 1] -- 1730
				local ____temp_9 = s.decorative == true or s.id == "e3_bench" or s.id == "tower_desk" or s.id == "prologue_yard_well" or s.id == "s2_board" or s.id == "s2_board_cover" -- 1732
				if not ____temp_9 then -- 1732
					local ____opt_7 = s.id -- 1732
					____temp_9 = (____opt_7 and (string.find(s.id, "s2_window_", nil, true) or 0) - 1) == 0 -- 1732
				end -- 1732
				if ____temp_9 or s.id == "s3_entry_platform" or s.id == "s3_dock" or s.id == "s3_gate_left" or s.id == "s3_gate_right" then -- 1732
					goto __continue231 -- 1736
				end -- 1736
				if not self:isSolidActive(p, s) then -- 1736
					goto __continue231 -- 1740
				end -- 1740
				if p.room.key == "village" and (string.find(s.label, "瓶架", nil, true) or 0) - 1 >= 0 then -- 1740
					goto __continue231 -- 1744
				end -- 1744
				local x0 = cam:sx(s.x) -- 1746
				local x1 = cam:sx(s.x + s.w) -- 1747
				if p.room.depth ~= nil and s.depth ~= nil then -- 1747
					local opacity = occlusion:update( -- 1749
						"solid_" .. tostring(i), -- 1749
						{ -- 1749
							x0 = s.x, -- 1750
							x1 = s.x + s.w, -- 1750
							y0 = s.y, -- 1750
							y1 = s.y + s.h, -- 1750
							depth = s.depth, -- 1751
							passThrough = s.passable == true or s.soft == true -- 1751
						}, -- 1751
						p, -- 1752
						fadeDt -- 1752
					) -- 1752
					if x1 > 0 and x0 < cam.viewW then -- 1752
						self:drawDepthSolid( -- 1754
							fgDraw, -- 1754
							assets, -- 1754
							s, -- 1754
							s.depth, -- 1754
							x0, -- 1754
							x1, -- 1754
							cam, -- 1754
							theme, -- 1754
							opacity, -- 1754
							p -- 1754
						) -- 1754
					end -- 1754
					goto __continue231 -- 1756
				end -- 1756
				local y0 = cam:sy(s.y) -- 1758
				local y1 = cam:sy(s.y + s.h) -- 1759
				local sw = x1 - x0 -- 1760
				local sh = y1 - y0 -- 1761
				if sw <= 1 or sh <= 1 or x1 < 0 or x0 > cam.viewW then -- 1761
					goto __continue231 -- 1763
				end -- 1763
				if p.room.key == "outside" and s.y > 10 and s.id ~= "outside_red_cart" then -- 1763
					local groundY = cam:sy(0) -- 1768
					local pierW = cam:len(16) -- 1769
					fgDraw:drawRect( -- 1770
						Rect(x0, groundY, pierW, y0 - groundY), -- 1770
						Color(32, 37, 46, 215), -- 1770
						0.9, -- 1770
						Color(68, 76, 88, 140) -- 1770
					) -- 1770
					fgDraw:drawRect( -- 1771
						Rect(x1 - pierW, groundY, pierW, y0 - groundY), -- 1771
						Color(32, 37, 46, 215), -- 1771
						0.9, -- 1771
						Color(68, 76, 88, 140) -- 1771
					) -- 1771
				end -- 1771
				if s.passable == true then -- 1771
					if not assets:tryPlace( -- 1771
						"grass", -- 1776
						"hide_grass_" .. tostring(i), -- 1776
						(x0 + x1) * 0.5, -- 1776
						y0, -- 1776
						sw, -- 1776
						sh * 1.55, -- 1776
						{opacity = 0.79, layer = 7} -- 1777
					) then -- 1777
						self:drawGrassCluster( -- 1778
							fgDraw, -- 1778
							fgGlow, -- 1778
							x0, -- 1778
							y0, -- 1778
							sw, -- 1778
							sh, -- 1778
							p.player.x, -- 1778
							s.x + s.w * 0.5, -- 1778
							time -- 1778
						) -- 1778
					end -- 1778
					goto __continue231 -- 1780
				end -- 1780
				if (string.find(s.label, "绞盘", nil, true) or 0) - 1 >= 0 then -- 1780
					self:drawWinch( -- 1785
						fgDraw, -- 1785
						assets, -- 1785
						x0, -- 1785
						y0, -- 1785
						sw, -- 1785
						sh, -- 1785
						p, -- 1785
						2 -- 1785
					) -- 1785
					goto __continue231 -- 1786
				end -- 1786
				if p.room.key == "tower" then -- 1786
					self:drawTowerStructure( -- 1791
						fgDraw, -- 1791
						fgGlow, -- 1791
						assets, -- 1791
						x0, -- 1791
						y0, -- 1791
						sw, -- 1791
						sh, -- 1791
						s, -- 1791
						p, -- 1791
						cam, -- 1791
						time -- 1791
					) -- 1791
					goto __continue231 -- 1792
				end -- 1792
				if s.art == "red_cart" then -- 1792
					self:drawRedCartPixel( -- 1797
						fgDraw, -- 1797
						x0, -- 1797
						y0, -- 1797
						sw, -- 1797
						sh, -- 1797
						cam -- 1797
					) -- 1797
					goto __continue231 -- 1798
				end -- 1798
				if s.h <= 64 and s.y <= 2 then -- 1798
					self:drawCoverBlock( -- 1803
						fgDraw, -- 1803
						fgGlow, -- 1803
						assets, -- 1803
						x0, -- 1803
						y0, -- 1803
						sw, -- 1803
						sh, -- 1803
						s, -- 1803
						p, -- 1803
						theme -- 1803
					) -- 1803
					goto __continue231 -- 1804
				end -- 1804
				fillVGradRect( -- 1807
					fgDraw, -- 1807
					x0, -- 1807
					y0, -- 1807
					sw, -- 1807
					sh, -- 1807
					toColor(PALETTE.steelDark), -- 1807
					toColor(PALETTE.steelMid) -- 1807
				) -- 1807
				self:tileMasonry( -- 1808
					assets, -- 1808
					s, -- 1808
					x0, -- 1808
					y0, -- 1808
					sw, -- 1808
					sh -- 1808
				) -- 1808
			end -- 1808
			::__continue231:: -- 1808
			i = i + 1 -- 1729
		end -- 1729
	end -- 1729
end -- 1717
function StageRenderer.prototype.drawDepthSolid(self, draw, assets, solid, depth, left, right, cam, theme, opacity, p) -- 1812
	local width = right - left -- 1816
	local base = cam:sy(solid.y, depth.min) -- 1817
	local rearBase = cam:sy(solid.y, depth.max) -- 1818
	local top = cam:sy(solid.y + solid.h, depth.min) -- 1819
	local rear = cam:sy(solid.y + solid.h, depth.max) -- 1820
	local frontH = top - base -- 1821
	local slot = coverArt(solid) -- 1822
	local layer = depthOrder(depth.min, 1) -- 1823
	local key = (("depth_solid_" .. tostring(solid.x)) .. "_") .. tostring(depth.min) -- 1824
	local capHeight = rear - top -- 1825
	local center = (left + right) * 0.5 -- 1826
	if (string.find(solid.label, "绞盘", nil, true) or 0) - 1 >= 0 then -- 1826
		self:drawWinch( -- 1830
			draw, -- 1830
			assets, -- 1830
			left, -- 1830
			base, -- 1830
			width, -- 1830
			frontH, -- 1830
			p, -- 1830
			layer -- 1830
		) -- 1830
		return -- 1831
	end -- 1831
	if solid.art == "gate_post" and depth.min > LANE_DEPTH.middle then -- 1831
		assets:tryPlace( -- 1835
			"slab", -- 1835
			"gate_sill_" .. tostring(solid.x), -- 1835
			center, -- 1835
			cam:sy(solid.y, LANE_DEPTH.middle - 6), -- 1835
			width + cam:len(34), -- 1836
			cam:len(12), -- 1836
			{ -- 1836
				layer = 1, -- 1836
				color = Color(180, 169, 150, 255) -- 1836
			} -- 1836
		) -- 1836
	end -- 1836
	draw:drawEllipse( -- 1838
		Vec2( -- 1838
			center, -- 1838
			base + cam:len(2) -- 1838
		), -- 1838
		width * 0.5, -- 1838
		math.max( -- 1839
			2, -- 1839
			cam:len(2.5) -- 1839
		), -- 1839
		Color(10, 10, 14, 128 * opacity) -- 1839
	) -- 1839
	local propArt = dedicatedSolidProp(solid) -- 1842
	if propArt ~= nil then -- 1842
		local propPath = "assets/art/props_ming.clip|" .. propArt.clip -- 1844
		local drawH = frontH * propArt.heightMul -- 1845
		local cols = propArt.tileable and math.max( -- 1846
			1, -- 1847
			math.min( -- 1847
				6, -- 1847
				math.floor(solid.w / math.max(1, solid.h) / propArt.natAR + 0.5) -- 1847
			) -- 1847
		) or 1 -- 1847
		local colW = width / cols -- 1849
		local tint = occlusionTint(opacity) -- 1850
		local placedProp = false -- 1851
		do -- 1851
			local col = 0 -- 1852
			while col < cols do -- 1852
				local tileKey = col == 0 and key or (key .. "_c") .. tostring(col) -- 1853
				if assets:tryPlacePath( -- 1853
					propPath, -- 1854
					tileKey, -- 1854
					left + (col + 0.5) * colW, -- 1854
					base, -- 1854
					colW + 1, -- 1854
					drawH, -- 1854
					{ -- 1854
						anchorX = 0.5, -- 1855
						anchorY = 0, -- 1856
						preserveAspect = not propArt.tileable and cols == 1 and solid.art == "board", -- 1857
						opacity = opacity, -- 1858
						color = tint, -- 1859
						layer = layer -- 1860
					} -- 1860
				) then -- 1860
					placedProp = true -- 1862
				end -- 1862
				col = col + 1 -- 1852
			end -- 1852
		end -- 1852
		if placedProp then -- 1852
			return -- 1866
		end -- 1866
	end -- 1866
	local timber = slot == "cover_wood" or solid.art == "thin_wood" or solid.art == "board" or solid.art == "curtain" -- 1870
	if slot ~= "fence" and capHeight > 1 then -- 1870
		local capTop = top + capHeight -- 1874
		if not assets:tryPlace( -- 1874
			slot, -- 1875
			"cap_" .. tostring(solid.x), -- 1875
			center, -- 1875
			top, -- 1875
			width, -- 1875
			capHeight, -- 1875
			{ -- 1876
				opacity = math.min(1, opacity), -- 1876
				layer = layer -- 1876
			} -- 1876
		) then -- 1876
			local capFill = occlusionTint( -- 1877
				opacity, -- 1877
				timber and Color( -- 1877
					74, -- 1878
					56, -- 1878
					42, -- 1878
					math.floor(232 * opacity + 0.5) -- 1878
				) or Color( -- 1878
					74, -- 1879
					78, -- 1879
					86, -- 1879
					math.floor(232 * opacity + 0.5) -- 1879
				) -- 1879
			) -- 1879
			fillVGradRect( -- 1880
				draw, -- 1880
				left, -- 1880
				top, -- 1880
				width, -- 1880
				capHeight, -- 1880
				capFill, -- 1881
				occlusionTint( -- 1881
					opacity, -- 1881
					Color( -- 1881
						44, -- 1881
						46, -- 1881
						52, -- 1881
						math.floor(220 * opacity + 0.5) -- 1881
					) -- 1881
				) -- 1881
			) -- 1881
		end -- 1881
		draw:drawSegment( -- 1883
			Vec2(left + width * 0.04, capTop - 0.5), -- 1883
			Vec2(right - width * 0.04, capTop - 0.5), -- 1883
			0.9, -- 1884
			occlusionTint( -- 1884
				opacity, -- 1884
				timber and Color( -- 1884
					122, -- 1885
					96, -- 1885
					72, -- 1885
					math.floor(150 * opacity + 0.5) -- 1885
				) or Color( -- 1885
					118, -- 1886
					124, -- 1886
					132, -- 1886
					math.floor(140 * opacity + 0.5) -- 1886
				) -- 1886
			) -- 1886
		) -- 1886
	end -- 1886
	if timber and solid.h > solid.w * 1.6 then -- 1886
		local segs = math.max( -- 1891
			1, -- 1891
			math.min( -- 1891
				6, -- 1891
				math.floor(solid.h / math.max(24, solid.w * 3.5) + 0.5) -- 1891
			) -- 1891
		) -- 1891
		local segH = frontH / segs -- 1892
		local colTint = occlusionTint(opacity) -- 1893
		do -- 1893
			local pi = 0 -- 1894
			while pi < segs do -- 1894
				local tk = pi == 0 and key or (key .. "_p") .. tostring(pi) -- 1895
				assets:tryPlace( -- 1896
					"fe_pillar_wood", -- 1896
					tk, -- 1896
					center, -- 1896
					base + pi * segH, -- 1896
					width + 0.5, -- 1896
					segH + 0.5, -- 1896
					{layer = layer, opacity = opacity, color = colTint} -- 1896
				) -- 1896
				pi = pi + 1 -- 1894
			end -- 1894
		end -- 1894
		return -- 1900
	end -- 1900
	if solid.w > solid.h * 5 then -- 1900
		local segs = math.max( -- 1905
			2, -- 1905
			math.min( -- 1905
				12, -- 1905
				math.floor(solid.w / 64 + 0.5) -- 1905
			) -- 1905
		) -- 1905
		local segW = width / segs -- 1906
		local beamH = math.max(5, frontH) -- 1907
		local beamTint = occlusionTint(opacity) -- 1908
		do -- 1908
			local bi = 0 -- 1909
			while bi < segs do -- 1909
				local tk = bi == 0 and key or (key .. "_b") .. tostring(bi) -- 1910
				assets:tryPlace( -- 1911
					"fe_beam_wood", -- 1911
					tk, -- 1911
					left + (bi + 0.5) * segW, -- 1911
					base, -- 1911
					segW + 0.5, -- 1911
					beamH, -- 1911
					{layer = layer, opacity = opacity, color = beamTint} -- 1911
				) -- 1911
				bi = bi + 1 -- 1909
			end -- 1909
		end -- 1909
		return -- 1915
	end -- 1915
	local natAR = slot == "fence" and 3.53 or (slot == "cover_wood" and 2.52 or (slot == "cover_stone" and 2.29 or 1.52)) -- 1919
	local cols = slot == "wall" and math.max( -- 1920
		1, -- 1921
		math.min( -- 1921
			10, -- 1921
			math.floor(solid.w / 72 + 0.5) -- 1921
		) -- 1921
	) or math.max( -- 1921
		1, -- 1922
		math.min( -- 1922
			10, -- 1922
			math.floor(solid.w / math.max(1, solid.h) / natAR + 0.5) -- 1922
		) -- 1922
	) -- 1922
	local colW = width / cols -- 1923
	local rows = slot == "wall" and math.max( -- 1924
		1, -- 1925
		math.min( -- 1925
			10, -- 1925
			math.ceil(solid.h * 1.25 / math.max(1, solid.w / cols)) -- 1925
		) -- 1925
	) or math.max( -- 1925
		1, -- 1926
		math.min( -- 1926
			6, -- 1926
			math.floor(solid.h / math.max(1, solid.w / cols) * natAR + 0.5) -- 1926
		) -- 1926
	) -- 1926
	local rowHeight = frontH / rows -- 1927
	local masonryColor = slot == "wall" and Color(181, 176, 167, 255) or nil -- 1928
	local color = occlusionTint(opacity, masonryColor) -- 1929
	local placedAny = false -- 1930
	do -- 1930
		local row = 0 -- 1931
		while row < rows do -- 1931
			do -- 1931
				local col = 0 -- 1932
				while col < cols do -- 1932
					local tileKey = row == 0 and col == 0 and key or (((key .. "_r") .. tostring(row)) .. "_c") .. tostring(col) -- 1933
					if assets:tryPlace( -- 1933
						slot, -- 1934
						tileKey, -- 1934
						left + (col + 0.5) * colW, -- 1934
						base + row * rowHeight, -- 1934
						colW + 0.5, -- 1934
						rowHeight + 0.5, -- 1934
						{layer = layer, opacity = opacity, color = color, facing = (row + col) % 2 == 0 and 1 or -1} -- 1934
					) then -- 1934
						placedAny = true -- 1937
					end -- 1937
					col = col + 1 -- 1932
				end -- 1932
			end -- 1932
			row = row + 1 -- 1931
		end -- 1931
	end -- 1931
	if not placedAny then -- 1931
		draw:drawRect( -- 1942
			Rect(left, base, width, frontH), -- 1942
			occlusionTint( -- 1943
				opacity, -- 1943
				toColor(PALETTE.steelMid, 255 * opacity) -- 1943
			), -- 1943
			1, -- 1944
			toColor(theme.groundRim, 150 * opacity) -- 1944
		) -- 1944
	end -- 1944
end -- 1812
function StageRenderer.prototype.tileMasonry(self, assets, s, x, y, width, height) -- 1948
	local columns = math.max( -- 1953
		1, -- 1953
		math.min( -- 1953
			10, -- 1953
			math.floor(s.w / 58 + 0.5) -- 1953
		) -- 1953
	) -- 1953
	local cellWorldW = s.w / columns -- 1954
	local targetCellH = math.max( -- 1955
		24, -- 1955
		math.min(48, cellWorldW / 1.52) -- 1955
	) -- 1955
	local rows = math.max( -- 1956
		1, -- 1956
		math.min( -- 1956
			12, -- 1956
			math.floor(s.h / targetCellH + 0.5) -- 1956
		) -- 1956
	) -- 1956
	local tileW = width / columns -- 1957
	local tileH = height / rows -- 1958
	do -- 1958
		local row = 0 -- 1959
		while row < rows do -- 1959
			do -- 1959
				local column = 0 -- 1960
				while column < columns do -- 1960
					assets:tryPlace( -- 1961
						"wall", -- 1961
						(((((("masonry_" .. tostring(s.x)) .. "_") .. tostring(s.y)) .. "_") .. tostring(row)) .. "_") .. tostring(column), -- 1961
						x + (column + 0.5) * tileW, -- 1962
						y + row * tileH, -- 1962
						tileW + 0.5, -- 1962
						tileH + 0.5, -- 1962
						{opacity = 0.86, facing = (row + column) % 2 == 0 and 1 or -1} -- 1963
					) -- 1963
					column = column + 1 -- 1960
				end -- 1960
			end -- 1960
			row = row + 1 -- 1959
		end -- 1959
	end -- 1959
end -- 1948
function StageRenderer.prototype.drawCoverBlock(self, fgDraw, fgGlow, assets, x0, y0, sw, sh, s, p, theme) -- 1968
	local slot = coverArt(s) -- 1975
	local natAR = slot == "fence" and 3.53 or (slot == "cover_wood" and 2.52 or (slot == "cover_stone" and 2.29 or 1.52)) -- 1976
	local cols = math.max( -- 1977
		1, -- 1977
		math.min( -- 1977
			8, -- 1977
			math.floor(s.w / math.max(1, s.h) / natAR + 0.5) -- 1977
		) -- 1977
	) -- 1977
	local tileW = sw / cols -- 1978
	local placed = false -- 1979
	do -- 1979
		local c = 0 -- 1980
		while c < cols do -- 1980
			local k = c == 0 and "cover_" .. tostring(s.x) or (("cover_" .. tostring(s.x)) .. "_") .. tostring(c) -- 1981
			if assets:tryPlace( -- 1981
				slot, -- 1982
				k, -- 1982
				x0 + (c + 0.5) * tileW, -- 1982
				y0, -- 1982
				tileW + 0.5, -- 1982
				sh, -- 1982
				{layer = 1} -- 1982
			) then -- 1982
				placed = true -- 1983
			end -- 1983
			c = c + 1 -- 1980
		end -- 1980
	end -- 1980
	if not placed then -- 1980
		fillVGradRect( -- 1987
			fgDraw, -- 1987
			x0, -- 1987
			y0, -- 1987
			sw, -- 1987
			sh, -- 1987
			toColor(PALETTE.steelDark), -- 1987
			toColor(PALETTE.steelMid) -- 1987
		) -- 1987
		fgDraw:drawSegment( -- 1988
			Vec2(x0, y0 + sh), -- 1988
			Vec2(x0 + sw, y0 + sh), -- 1988
			1.4, -- 1988
			toColor(theme.groundRim) -- 1988
		) -- 1988
	end -- 1988
	if not p.childMode and (p.coverHug or p.coverNear) then -- 1988
		local plx = p.player.x -- 1993
		local nearLeft = math.abs(plx - s.x) < 42 -- 1994
		local nearRight = math.abs(plx - (s.x + s.w)) < 42 -- 1995
		if nearLeft or nearRight then -- 1995
			local edgeX = nearLeft and x0 - 1.5 or x0 + sw + 1.5 -- 1997
			local isWood = slot == "cover_wood" -- 1998
			local col = p.coverHug and (isWood and PALETTE.amberCore or PALETTE.moonPale) or PALETTE.silkDim -- 1999
			fgDraw:drawSegment( -- 2000
				Vec2(edgeX, y0 + 4), -- 2000
				Vec2(edgeX, y0 + sh + 2), -- 2000
				p.coverHug and 2 or 1.2, -- 2000
				toColor(col, p.coverHug and 205 or 120) -- 2000
			) -- 2000
		end -- 2000
	end -- 2000
end -- 1968
function StageRenderer.prototype.drawRedCartPixel(self, draw, x0, y0, sw, sh, cam) -- 2009
	local bodyH = math.max(6, sh * 0.62) -- 2012
	local bodyY = y0 + sh - bodyH -- 2013
	draw:drawRect( -- 2014
		Rect(x0, bodyY, sw, bodyH), -- 2014
		Color(92, 70, 52, 248), -- 2014
		1, -- 2014
		Color(150, 118, 86, 215) -- 2014
	) -- 2014
	draw:drawRect( -- 2015
		Rect( -- 2015
			x0 - cam:len(3), -- 2015
			bodyY + cam:len(1), -- 2015
			sw + cam:len(8), -- 2015
			bodyH * 0.92 -- 2015
		), -- 2015
		toColor(PALETTE.clothRed), -- 2016
		1, -- 2016
		toColor(PALETTE.clothRedHighlight) -- 2016
	) -- 2016
	draw:drawRect( -- 2017
		Rect(x0 + sw * 0.16, bodyY + bodyH * 0.36, sw * 0.24, bodyH * 0.32), -- 2017
		Color(214, 206, 188, 215) -- 2018
	) -- 2018
	draw:drawRect( -- 2019
		Rect(x0 + sw * 0.58, bodyY + bodyH * 0.52, sw * 0.18, bodyH * 0.22), -- 2019
		Color(196, 188, 172, 200) -- 2020
	) -- 2020
	draw:drawSegment( -- 2021
		Vec2( -- 2021
			x0 + sw - cam:len(2), -- 2021
			bodyY + bodyH * 0.72 -- 2021
		), -- 2021
		Vec2( -- 2022
			x0 + sw + cam:len(26), -- 2022
			bodyY + bodyH * 1.36 -- 2022
		), -- 2022
		math.max( -- 2023
			2, -- 2023
			cam:len(2.6) -- 2023
		), -- 2023
		Color(126, 98, 68, 240) -- 2023
	) -- 2023
	draw:drawEllipse( -- 2024
		Vec2( -- 2024
			x0 + sw * 0.26, -- 2024
			y0 + sh - cam:len(1) -- 2024
		), -- 2024
		cam:len(5.2), -- 2024
		cam:len(5.2), -- 2024
		Color(40, 34, 30, 235) -- 2025
	) -- 2025
	draw:drawEllipse( -- 2026
		Vec2( -- 2026
			x0 + sw * 0.26, -- 2026
			y0 + sh - cam:len(1) -- 2026
		), -- 2026
		cam:len(2.1), -- 2026
		cam:len(2.1), -- 2026
		Color(150, 126, 92, 220) -- 2027
	) -- 2027
end -- 2009
function StageRenderer.prototype.drawWinch(self, draw, assets, x0, y0, sw, sh, p, layer) -- 2030
	if layer == nil then -- 2030
		layer = 2 -- 2035
	end -- 2035
	local cx = x0 + sw * 0.5 -- 2037
	local cy = y0 + sh * 0.55 -- 2038
	local ropeWidth = math.max(1, sw * 0.023) -- 2039
	local ropeTop = Vec2(cx + sw * 0.16, y0 + sh * 2.45) -- 2040
	local drum = Vec2(cx + sw * 0.12, cy + sh * 0.18) -- 2041
	local slack = p.phase == "gate-idle" and sw * 0.09 or 0 -- 2042
	local bend = Vec2((drum.x + ropeTop.x) * 0.5 + slack, (drum.y + ropeTop.y) * 0.5) -- 2043
	draw:drawEllipse( -- 2044
		Vec2(cx, y0), -- 2044
		sw * 0.53, -- 2044
		sh * 0.07, -- 2044
		Color(10, 8, 9, 150) -- 2044
	) -- 2044
	draw:drawSegment( -- 2045
		drum, -- 2045
		bend, -- 2045
		ropeWidth, -- 2045
		Color(111, 86, 57, 239) -- 2045
	) -- 2045
	draw:drawSegment( -- 2046
		bend, -- 2046
		ropeTop, -- 2046
		ropeWidth, -- 2046
		Color(111, 86, 57, 239) -- 2046
	) -- 2046
	if assets:tryPlace( -- 2046
		"prop_winch", -- 2047
		"gate_winch", -- 2047
		cx, -- 2047
		y0 + sh * 0.5, -- 2047
		sw, -- 2047
		sh, -- 2047
		{layer = layer} -- 2047
	) then -- 2047
		return -- 2048
	end -- 2048
	local timber = Color(75, 51, 34, 255) -- 2050
	draw:drawSegment( -- 2051
		Vec2(x0 + sw * 0.15, y0 + sh * 0.07), -- 2051
		Vec2(cx, y0 + sh * 0.86), -- 2051
		sw * 0.06, -- 2051
		timber -- 2051
	) -- 2051
	draw:drawSegment( -- 2052
		Vec2(x0 + sw * 0.85, y0 + sh * 0.07), -- 2052
		Vec2(cx, y0 + sh * 0.86), -- 2052
		sw * 0.06, -- 2052
		timber -- 2052
	) -- 2052
	draw:drawRect( -- 2053
		Rect(x0, y0, sw, sh * 0.12), -- 2053
		timber -- 2053
	) -- 2053
	local radius = math.min(sw, sh) * 0.21 -- 2054
	draw:drawCircle( -- 2055
		Vec2(cx, cy), -- 2055
		radius, -- 2055
		Color(48, 41, 37, 255) -- 2055
	) -- 2055
	do -- 2055
		local i = -2 -- 2056
		while i <= 2 do -- 2056
			local x = cx + i * radius * 0.28 -- 2057
			draw:drawSegment( -- 2058
				Vec2(x, cy - radius * 0.62), -- 2058
				Vec2(x, cy + radius * 0.62), -- 2058
				ropeWidth, -- 2058
				Color(135, 103, 68, 240) -- 2059
			) -- 2059
			i = i + 1 -- 2056
		end -- 2056
	end -- 2056
end -- 2030
function StageRenderer.prototype.drawGateShutter(self, fgDraw, fgGlow, assets, p, cam, time) -- 2063
	local ____temp_10 -- 2071
	if p.room.story ~= nil then -- 2071
		____temp_10 = p.room.story.gate -- 2071
	else -- 2071
		____temp_10 = nil -- 2071
	end -- 2071
	local g = ____temp_10 -- 2071
	if g == nil then -- 2071
		return -- 2073
	end -- 2073
	local closeFrac = 0.08 -- 2076
	if p.phase == "gate-hold" then -- 2076
		closeFrac = 0.08 + 0.36 * math.min( -- 2078
			1, -- 2078
			p.gateTick / math.max(1, g.holdTicks) -- 2078
		) -- 2078
	elseif p.phase == "gate-send" then -- 2078
		closeFrac = 0.44 -- 2080
	elseif p.phase == "gate-count" then -- 2080
		closeFrac = 0.44 + 0.56 * math.min(1, p.countTick / 360) -- 2082
	elseif p.phase == "gate-walk" or p.phase == "gate-wait" or p.phase == "gate-hand" then -- 2082
		closeFrac = 1 -- 2084
	end -- 2084
	local gx0 = cam:sx(848) -- 2086
	local gx1 = cam:sx(1032) -- 2087
	local topY = cam:sy(160) -- 2088
	local botY = cam:sy(160 * (1 - closeFrac)) -- 2089
	local shutterW = gx1 - gx0 -- 2090
	local shutterH = topY - botY -- 2091
	if shutterH > 2 then -- 2091
		fillVGradRect( -- 2093
			fgDraw, -- 2093
			gx0, -- 2093
			botY, -- 2093
			shutterW, -- 2093
			shutterH, -- 2093
			toColor(PALETTE.steelDark), -- 2093
			toColor(PALETTE.steelMid) -- 2093
		) -- 2093
		local rows = math.max( -- 2095
			1, -- 2095
			math.min( -- 2095
				6, -- 2095
				math.ceil(shutterH / math.max(18, shutterW / 2.6)) -- 2095
			) -- 2095
		) -- 2095
		local rowH = shutterH / rows -- 2096
		do -- 2096
			local r = 0 -- 2097
			while r < rows do -- 2097
				assets:tryPlace( -- 2098
					"cover_wood", -- 2098
					"gate_shutter_" .. tostring(r), -- 2098
					(gx0 + gx1) * 0.5, -- 2098
					botY + r * rowH, -- 2098
					shutterW, -- 2099
					rowH + 0.5, -- 2099
					{layer = 6} -- 2099
				) -- 2099
				r = r + 1 -- 2097
			end -- 2097
		end -- 2097
	end -- 2097
	if closeFrac < 0.98 then -- 2097
		local gapH = math.max( -- 2104
			8, -- 2104
			botY - cam:sy(0) -- 2104
		) -- 2104
		local pulse = 0.8 + 0.2 * math.sin(time * 2.5) -- 2105
		fillVGradRect( -- 2106
			fgGlow, -- 2106
			gx0, -- 2106
			cam:sy(0), -- 2106
			gx1 - gx0, -- 2106
			gapH, -- 2106
			Color( -- 2106
				140, -- 2106
				210, -- 2106
				255, -- 2106
				math.floor(52 * pulse + 0.5) -- 2106
			), -- 2106
			Color(80, 160, 230, 0) -- 2106
		) -- 2106
	end -- 2106
end -- 2063
function StageRenderer.prototype.drawTowerStructure(self, fgDraw, fgGlow, assets, x0, y0, sw, sh, s, p, cam, time) -- 2110
	fillVGradRect( -- 2117
		fgDraw, -- 2117
		x0, -- 2117
		y0, -- 2117
		sw, -- 2117
		sh, -- 2117
		Color(15, 21, 34, 255), -- 2117
		Color(32, 44, 66, 255) -- 2117
	) -- 2117
	fgDraw:drawRect( -- 2118
		Rect(x0, y0, sw, sh), -- 2118
		Color(0, 0, 0, 0), -- 2118
		1.4, -- 2118
		toColor(PALETTE.rimSilver, 165) -- 2118
	) -- 2118
	if (string.find(s.label, "塔身", nil, true) or 0) - 1 >= 0 then -- 2118
		self:tileMasonry( -- 2121
			assets, -- 2121
			s, -- 2121
			x0, -- 2121
			y0, -- 2121
			sw, -- 2121
			sh -- 2121
		) -- 2121
		local ribs = 4 -- 2123
		local r = 1 -- 2124
		do -- 2124
			r = 1 -- 2125
			while r < ribs do -- 2125
				local rx = x0 + sw * r / ribs -- 2126
				fgDraw:drawSegment( -- 2127
					Vec2(rx, y0), -- 2127
					Vec2(rx, y0 + sh), -- 2127
					2, -- 2127
					Color(10, 15, 24, 210) -- 2127
				) -- 2127
				fgDraw:drawSegment( -- 2128
					Vec2(rx + 2, y0), -- 2128
					Vec2(rx + 2, y0 + sh), -- 2128
					1, -- 2128
					Color(68, 86, 114, 130) -- 2128
				) -- 2128
				r = r + 1 -- 2125
			end -- 2125
		end -- 2125
		local bands = 4 -- 2131
		local b = 1 -- 2132
		do -- 2132
			b = 1 -- 2133
			while b < bands do -- 2133
				local by = y0 + sh * b / bands -- 2134
				fgDraw:drawSegment( -- 2135
					Vec2(x0 + 4, by), -- 2135
					Vec2(x0 + sw - 4, by), -- 2135
					1.2, -- 2135
					Color(52, 68, 92, 135) -- 2135
				) -- 2135
				b = b + 1 -- 2133
			end -- 2133
		end -- 2133
		local slitX = s.x < 400 and x0 + sw * 0.62 or x0 + sw * 0.34 -- 2138
		local slitY = y0 + sh * 0.56 -- 2139
		local slitH = sh * 0.22 -- 2140
		fgDraw:drawRect( -- 2141
			Rect(slitX - 5, slitY, 10, slitH), -- 2141
			Color(8, 12, 20, 245), -- 2141
			1.2, -- 2141
			toColor(PALETTE.amberDim, 190) -- 2141
		) -- 2141
		fgGlow:drawRect( -- 2142
			Rect(slitX - 2, slitY + 4, 4, slitH - 8), -- 2142
			toColor(PALETTE.amber, 190) -- 2142
		) -- 2142
		fillRadialGlow( -- 2143
			fgGlow, -- 2143
			slitX, -- 2143
			slitY + slitH * 0.5, -- 2143
			44, -- 2143
			slitH * 0.7, -- 2143
			Color(255, 206, 128, 52), -- 2143
			Color(255, 180, 86, 0), -- 2143
			14 -- 2143
		) -- 2143
	end -- 2143
	if (string.find(s.label, "门楣", nil, true) or 0) - 1 >= 0 then -- 2143
		local opened = p.towerDoorOpen or p.phase == "tower-enter" or p.phase == "tower-desk" or p.phase == "tower-given" or p.phase == "tower-end" -- 2148
		local cx = x0 + sw * 0.5 -- 2153
		local lampY = y0 - 8 -- 2154
		local doorHeight = y0 - math.max(0, y0 - sh * 3.8) -- 2155
		if not opened then -- 2155
			assets:tryPlace( -- 2157
				"prop_tower_door", -- 2157
				"tower_door", -- 2157
				cx, -- 2157
				y0 - doorHeight, -- 2157
				sw, -- 2157
				doorHeight, -- 2157
				{layer = 2} -- 2157
			) -- 2157
		end -- 2157
		assets:tryPlace( -- 2159
			"prop_lantern", -- 2159
			"tower_lantern", -- 2159
			cx + sw * 0.43, -- 2159
			lampY - sh * 0.36, -- 2159
			sw * 0.17, -- 2160
			sh * 0.84, -- 2160
			{layer = 3} -- 2160
		) -- 2160
		local pulse = 0.85 + 0.15 * math.sin(time * 3) -- 2161
		local alpha = opened and 58 or 42 -- 2162
		fgDraw:drawSegment( -- 2164
			Vec2(x0 + 4, y0), -- 2164
			Vec2(x0 + 4, y0 - sh * 3.8), -- 2164
			4, -- 2164
			Color(42, 52, 70, 255) -- 2164
		) -- 2164
		fgDraw:drawSegment( -- 2165
			Vec2(x0 + sw - 4, y0), -- 2165
			Vec2(x0 + sw - 4, y0 - sh * 3.8), -- 2165
			4, -- 2165
			Color(42, 52, 70, 255) -- 2165
		) -- 2165
		fgDraw:drawSegment( -- 2166
			Vec2(x0, y0), -- 2166
			Vec2(x0 + sw, y0), -- 2166
			2.5, -- 2166
			toColor(PALETTE.amber, 210) -- 2166
		) -- 2166
		fillVGradRect( -- 2168
			fgGlow, -- 2169
			x0 + 6, -- 2170
			y0 - sh * 3.8, -- 2171
			sw - 12, -- 2172
			sh * 3.8, -- 2173
			Color( -- 2174
				246, -- 2174
				196, -- 2174
				118, -- 2174
				math.floor((opened and alpha or alpha * 0.35) * pulse + 0.5) -- 2174
			), -- 2174
			Color(246, 206, 142, opened and 74 or 38) -- 2175
		) -- 2175
		fillRadialGlow( -- 2177
			fgGlow, -- 2177
			cx, -- 2177
			lampY, -- 2177
			opened and 78 or 54, -- 2177
			opened and 72 or 52, -- 2177
			Color( -- 2177
				252, -- 2177
				218, -- 2177
				152, -- 2177
				math.floor(92 * pulse + 0.5) -- 2177
			), -- 2177
			Color(255, 180, 86, 0), -- 2177
			18 -- 2177
		) -- 2177
		fgDraw:drawCircle( -- 2178
			Vec2(cx, lampY), -- 2178
			4.5, -- 2178
			toColor(PALETTE.amberCore) -- 2178
		) -- 2178
		if opened then -- 2178
			local deskCx = cam:sx(p.ox + 605) -- 2182
			local groundY = cam:sy(0) -- 2183
			local deskW = cam:len(84) -- 2184
			local deskH = cam:len(34) -- 2185
			local deskTop = groundY + deskH -- 2186
			local writing = p.deskHold >= 24 or p.towerHanded -- 2187
			fillRadialGlow( -- 2189
				fgGlow, -- 2189
				deskCx, -- 2189
				deskTop + cam:len(26), -- 2189
				cam:len(96), -- 2189
				cam:len(74), -- 2189
				Color( -- 2190
					255, -- 2190
					198, -- 2190
					114, -- 2190
					math.floor(52 * pulse + 0.5) -- 2190
				), -- 2190
				Color(255, 168, 72, 0), -- 2190
				16 -- 2190
			) -- 2190
			local guardX = deskCx + cam:len(26) -- 2192
			local guardClip = writing and "assets/art/actors_extra.clip|tower_guard_write" or "assets/art/actors_extra.clip|tower_guard_lantern" -- 2193
			if not assets:tryPlacePath( -- 2193
				guardClip, -- 2196
				"tower_guard_npc", -- 2196
				guardX, -- 2196
				groundY, -- 2196
				cam:len(54), -- 2196
				cam:len(84), -- 2196
				{ -- 2196
					anchorX = 0.44, -- 2197
					anchorY = 0, -- 2198
					preserveAspect = true, -- 2199
					facing = -1, -- 2200
					opacity = 0.96, -- 2201
					layer = 3 -- 2202
				} -- 2202
			) then -- 2202
				fgDraw:drawRect( -- 2204
					Rect( -- 2204
						guardX - cam:len(11), -- 2204
						groundY, -- 2204
						cam:len(22), -- 2204
						cam:len(68) -- 2204
					), -- 2204
					Color(34, 42, 54, 240) -- 2204
				) -- 2204
				fgDraw:drawCircle( -- 2205
					Vec2( -- 2205
						guardX, -- 2205
						groundY + cam:len(76) -- 2205
					), -- 2205
					cam:len(9.5), -- 2205
					Color(42, 50, 62, 245) -- 2205
				) -- 2205
			end -- 2205
			if not assets:tryPlace( -- 2205
				"prop_table", -- 2208
				"tower_guard_desk", -- 2208
				deskCx, -- 2208
				groundY, -- 2208
				deskW * 1.06, -- 2208
				deskH * 1.04, -- 2208
				{ -- 2208
					color = Color(214, 188, 158, 255), -- 2209
					opacity = 0.98, -- 2210
					layer = 4 -- 2211
				} -- 2211
			) then -- 2211
				fgDraw:drawRect( -- 2213
					Rect( -- 2213
						deskCx - deskW * 0.5, -- 2213
						groundY, -- 2213
						cam:len(6), -- 2213
						deskH -- 2213
					), -- 2213
					Color(78, 52, 34, 255) -- 2213
				) -- 2213
				fgDraw:drawRect( -- 2214
					Rect( -- 2214
						deskCx + deskW * 0.5 - cam:len(6), -- 2214
						groundY, -- 2214
						cam:len(6), -- 2214
						deskH -- 2214
					), -- 2214
					Color(78, 52, 34, 255) -- 2214
				) -- 2214
				fgDraw:drawRect( -- 2215
					Rect( -- 2215
						deskCx - deskW * 0.52, -- 2215
						deskTop - cam:len(6), -- 2215
						deskW * 1.04, -- 2215
						cam:len(8) -- 2215
					), -- 2215
					Color(108, 74, 46, 255), -- 2215
					1, -- 2215
					Color(148, 108, 68, 220) -- 2215
				) -- 2215
			end -- 2215
			fgDraw:drawRect( -- 2218
				Rect( -- 2218
					deskCx + cam:len(4), -- 2218
					deskTop + cam:len(1), -- 2218
					cam:len(22), -- 2218
					cam:len(4.5) -- 2218
				), -- 2218
				Color(232, 222, 198, 245) -- 2218
			) -- 2218
			if writing then -- 2218
				assets:tryPlace( -- 2220
					"prop_lantern", -- 2220
					"tower_desk_lamp", -- 2220
					deskCx + cam:len(34), -- 2220
					deskTop + cam:len(10), -- 2220
					cam:len(14), -- 2220
					cam:len(20), -- 2220
					{layer = 5} -- 2220
				) -- 2220
				fillRadialGlow( -- 2221
					fgGlow, -- 2221
					deskCx + cam:len(34), -- 2221
					deskTop + cam:len(12), -- 2221
					cam:len(24), -- 2221
					cam:len(22), -- 2221
					Color( -- 2221
						255, -- 2221
						214, -- 2221
						134, -- 2221
						math.floor(88 * pulse + 0.5) -- 2221
					), -- 2221
					Color(255, 180, 86, 0), -- 2221
					12 -- 2221
				) -- 2221
			else -- 2221
				fillRadialGlow( -- 2223
					fgGlow, -- 2223
					deskCx + cam:len(3), -- 2223
					deskTop + cam:len(18), -- 2223
					cam:len(30), -- 2223
					cam:len(28), -- 2223
					Color( -- 2223
						255, -- 2223
						214, -- 2223
						134, -- 2223
						math.floor(78 * pulse + 0.5) -- 2223
					), -- 2223
					Color(255, 180, 86, 0), -- 2223
					12 -- 2223
				) -- 2223
			end -- 2223
			if p.deskHold >= 12 or p.towerHanded then -- 2223
				if not assets:tryPlacePath( -- 2223
					"assets/art/cutscene_cuff_rig.clip|needle_pouch_compass", -- 2227
					"tower_desk_pouch", -- 2227
					deskCx - cam:len(22), -- 2227
					deskTop + cam:len(8), -- 2227
					cam:len(18), -- 2227
					cam:len(18), -- 2227
					{anchorX = 0.5, anchorY = 0.5, smooth = true, layer = 5} -- 2227
				) then -- 2227
					fgDraw:drawRect( -- 2233
						Rect( -- 2233
							deskCx - cam:len(28), -- 2233
							deskTop + cam:len(2), -- 2233
							cam:len(14), -- 2233
							cam:len(6) -- 2233
						), -- 2233
						Color(156, 62, 48, 245) -- 2233
					) -- 2233
				end -- 2233
			end -- 2233
			if writing then -- 2233
				fgDraw:drawRect( -- 2237
					Rect( -- 2237
						deskCx - cam:len(6), -- 2237
						deskTop + cam:len(2), -- 2237
						cam:len(10), -- 2237
						cam:len(3) -- 2237
					), -- 2237
					Color(236, 228, 206, 240) -- 2237
				) -- 2237
			end -- 2237
		end -- 2237
	end -- 2237
end -- 2110
function StageRenderer.prototype.drawGrassCluster(self, fgDraw, fgGlow, x0, y0, sw, sh, playerX, centerWorldX, time) -- 2243
	local blades = math.max( -- 2250
		12, -- 2250
		math.floor(sw / 8) -- 2250
	) -- 2250
	local nearPlayer = math.abs(playerX - centerWorldX) < 62 -- 2251
	local k = 0 -- 2252
	do -- 2252
		k = 0 -- 2253
		while k < blades do -- 2253
			local t = (k + 0.5) / blades -- 2254
			local bx = x0 + sw * t -- 2255
			local hRatio = 0.78 + 0.52 * hash01(k * 17.3 + x0 * 0.01) -- 2256
			local bh = sh * hRatio * 1.95 -- 2257
			local sway = math.sin(time * 2.1 + k * 0.8) * 6 + (nearPlayer and (t < 0.5 and -9 or 9) or 0) -- 2258
			local col = k & 1 == 0 and Color(20, 58, 54, 235) or Color(34, 88, 76, 240) -- 2259
			fgDraw:drawPolygon( -- 2260
				{ -- 2260
					Vec2(bx - 7, y0), -- 2261
					Vec2(bx + 7, y0), -- 2262
					Vec2(bx + sway, y0 + bh) -- 2263
				}, -- 2263
				col -- 2264
			) -- 2264
			k = k + 1 -- 2253
		end -- 2253
	end -- 2253
	if nearPlayer then -- 2253
		fgGlow:drawSegment( -- 2267
			Vec2(x0, y0 + 2), -- 2267
			Vec2(x0 + sw, y0 + 2), -- 2267
			2, -- 2267
			toColor(PALETTE.emerald, 145) -- 2267
		) -- 2267
	end -- 2267
end -- 2243
function StageRenderer.prototype.drawArch(self, draw, assets, p, cam) -- 2271
	local a = p.room.arch -- 2277
	if p.room.key ~= "outside" or a.h <= 0 or a.x1 <= a.x0 then -- 2277
		return -- 2279
	end -- 2279
	local x0 = cam:sx(a.x0) -- 2281
	local x1 = cam:sx(a.x1) -- 2282
	local y0 = cam:sy(a.y) -- 2283
	local y1 = cam:sy(a.y + a.h) -- 2284
	local cx = (x0 + x1) * 0.5 -- 2285
	local aw = x1 - x0 -- 2286
	local ah = y1 - y0 -- 2287
	draw:drawRect( -- 2288
		Rect( -- 2288
			x0, -- 2288
			y0, -- 2288
			aw, -- 2288
			ah + cam:len(8) -- 2288
		), -- 2288
		Color(13, 15, 20, 242) -- 2288
	) -- 2288
	if not assets:tryPlace( -- 2288
		"fe_outside_arch", -- 2289
		"outside_arch_vault", -- 2289
		cx, -- 2289
		y0, -- 2289
		aw + cam:len(24), -- 2289
		ah + cam:len(22), -- 2289
		{layer = 2} -- 2289
	) then -- 2289
		draw:drawRect( -- 2290
			Rect( -- 2290
				x0 - cam:len(7), -- 2290
				y0, -- 2290
				cam:len(7), -- 2290
				ah -- 2290
			), -- 2290
			Color(62, 63, 67, 255) -- 2290
		) -- 2290
		draw:drawRect( -- 2291
			Rect( -- 2291
				x1, -- 2291
				y0, -- 2291
				cam:len(7), -- 2291
				ah -- 2291
			), -- 2291
			Color(72, 72, 74, 255) -- 2291
		) -- 2291
	end -- 2291
	if not p.cartDocked then -- 2291
		local bx0 = cam:sx(math.max(a.x0 + 4, p.cartAxle - 18)) -- 2295
		local bx1 = cam:sx(math.min(a.x1 - 4, p.cartAxle + 18)) -- 2296
		if bx1 > bx0 + 4 then -- 2296
			local deckY = cam:sy(p.room.cart.baseY) -- 2298
			assets:tryPlace( -- 2299
				"fe_pillar_wood", -- 2299
				"outside_arch_bolt", -- 2299
				(bx0 + bx1) * 0.5, -- 2299
				y0 + 2, -- 2299
				bx1 - bx0, -- 2299
				ah - 2, -- 2299
				{layer = 3} -- 2299
			) -- 2299
			draw:drawSegment( -- 2300
				Vec2((bx0 + bx1) * 0.5, y1), -- 2300
				Vec2((bx0 + bx1) * 0.5, deckY), -- 2300
				2.4, -- 2300
				Color(96, 102, 110, 220) -- 2300
			) -- 2300
		end -- 2300
	end -- 2300
end -- 2271
return ____exports -- 2271